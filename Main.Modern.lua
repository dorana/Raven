-- Raven Modern Engine (Main.Modern.lua)
-- Loaded on Interface 12.x+ clients via Raven.toc.
-- Implements aura monitoring using the WoW native AuraContainer API.
-- Based on the Crow addon by Dorana; ported to the Raven namespace and RavenDB profile.
-- All group settings are read from MOD.db.profile.BarGroups (RavenDB) via buildGroupSettings().

local MOD = Raven
local SHIM = MOD.SHIM
local L = LibStub("AceLocale-3.0"):GetLocale("Raven")
local MOD_Options = "Raven_Options"
local optionsLoaded = false -- set when the load-on-demand options panel module has been loaded
local optionsFailed = false -- set if loading the option panel module failed

MOD.containers = {}
MOD.anchors = {}
MOD.dummyFrames = {}
MOD.isMoving = false
MOD.isModernUI = true
MOD.isVanilla = false

function MOD:GetAssociatedSpellForBar(bar)
    local bt = bar.barType
    if bt == "Notification" then
        local sp = bar.notifySpell
        if not sp and not bar.unconditional and bar.action then
            sp = MOD:GetConditionSpell(bar.action)
        end
        return sp
    elseif bt == "Value" then
        return bar.spell
    end
    return bar.action
end

function MOD:GetIconForBar(bar)
    local sp = MOD:GetAssociatedSpellForBar(bar)
    if sp then return MOD:GetIcon(sp) end
    return nil
end

function MOD:GetSpellColorForBar(bar)
    local c = bar.color
    local sp = MOD:GetAssociatedSpellForBar(bar)
    local spc = sp and MOD:GetColor(sp, bar.spellID)
    if bar.barType == "Notification" then
        if bar.notColor then return c end
        return spc or c
    end
    return c or spc
end

function MOD:SetSpellColorForBar(bar, r, g, b, a)
    local c = bar.color
    if c then
        c.r, c.g, c.b, c.a = r, g, b, a
        return
    end
    local bt = bar.barType
    local typeCheck = (bt == "Buff") or (bt == "Debuff") or (bt == "Cooldown")
    if typeCheck and not bar.colorLink then
        local sp = MOD:GetAssociatedSpellForBar(bar)
        if sp then c = MOD:GetColor(sp, bar.spellID) end
        if c then
            c.r, c.g, c.b, c.a = r, g, b, a
            return
        end
        c = { r = r, g = g, b = b, a = a }
        if sp then
            MOD:SetColor(sp, c)
        else
            bar.color = c
        end
    else
        bar.color = { r = r, g = g, b = b, a = a }
    end
end

function MOD:ResetSpellColorForBar(bar)
    bar.color = nil
    local bt = bar.barType
    local typeCheck = (bt == "Buff") or (bt == "Debuff") or (bt == "Cooldown")
    if typeCheck and not bar.colorLink then
        local sp = MOD:GetAssociatedSpellForBar(bar)
        if sp then MOD:ResetColor(sp) end
    end
end

function MOD:LinkSpellColorForBar(bar)
    local c = MOD:GetSpellColorForBar(bar)
    if not bar.colorLink then
        if c and bar.color then
            local d = bar.color
            c.r, c.g, c.b, c.a = d.r, d.g, d.b, d.a
        end
        bar.color = nil
    elseif c then
        bar.color = { r = c.r, g = c.g, b = c.b, a = c.a }
    end
end

function MOD:ResolveSpellIDs(spell)
    local id = self:ResolveSpellID(spell)
    if type(spell) ~= "string" or spell:match("^#%d+$") or tonumber(spell) then
        return id and { id } or {}
    end

    self.SpellIdCache = self.SpellIdCache or {}
    local ids = self.SpellIdCache[spell]
    if not ids then
        ids = {}
        self.SpellIdCache[spell] = ids
    end
    if id then
        local found = false
        for _, cachedID in ipairs(ids) do
            if cachedID == id then found = true; break end
        end
        if not found then ids[#ids + 1] = id end
    end
    return ids
end

local function isAddonLoaded(addonName)
    if C_AddOns and C_AddOns.IsAddOnLoaded then
        return C_AddOns.IsAddOnLoaded(addonName)
    end
    return IsAddOnLoaded and IsAddOnLoaded(addonName)
end

local function loadAddon(addonName)
    if not addonName or isAddonLoaded(addonName) then return true end
    if C_AddOns and C_AddOns.LoadAddOn then
        local loaded = C_AddOns.LoadAddOn(addonName)
        return loaded == true
    end
    if LoadAddOn then
        local loaded = LoadAddOn(addonName)
        return loaded == true
    end
    return false
end

function MOD:EnsureSpellDatabaseLoaded()
    if not loadAddon("Raven_Database") then return false end

    local locale = GetLocale()
    local localeAliases = { enGB = "enUS", ptPT = "ptBR" }
    locale = localeAliases[locale] or locale
    if locale ~= "enUS" then
        loadAddon("Raven_Database_" .. locale)
    end
    return isAddonLoaded("Raven_Database")
end

function MOD:ResolveSpellName(spellName)
    if type(spellName) == "string" then
        local idText = spellName:match("^#(%d+)")
        if idText then
            local id = tonumber(idText)
            return id and id > 0 and { id } or {}
        end
    end

    self:EnsureSpellDatabaseLoaded()
    if Raven.SpellDatabase and Raven.SpellDatabase.ResolveSpellName then
        local ids = Raven.SpellDatabase:ResolveSpellName(spellName)
        if type(ids) == "table" and #ids > 0 then
            return ids
        end
    end

    local id = self:ResolveSpellID(spellName)
    return id and { id } or {}
end

function MOD:ResolveCustomBarSpellIDs(bar)
    local ids = self:ResolveSpellIDs(bar.action)
    bar.resolvedSpellIds = {}
    for _, id in ipairs(ids) do bar.resolvedSpellIds[#bar.resolvedSpellIds + 1] = id end
    bar.resolvedSpellId = self:ResolveSpellID(bar.action)
    return bar.resolvedSpellIds
end

local function getRuntimeSpellIDLists(self)
    if not self.runtimeSpellIDLists then
        self.runtimeSpellIDLists = {}
    end
    return self.runtimeSpellIDLists
end

local function rebuildSpellIDList(self, listName)
    local runtimeLists = getRuntimeSpellIDLists(self)
    local ids = runtimeLists[listName] or {}
    runtimeLists[listName] = ids
    for id in pairs(ids) do ids[id] = nil end
    local resolved = self.db.global and self.db.global.SpellListsResolved
                      and self.db.global.SpellListsResolved[listName]
    if type(resolved) == "table" then
        for id in pairs(resolved) do ids[id] = true end
        return
    end
    local list = self.db.global and self.db.global.SpellLists and self.db.global.SpellLists[listName]
    if type(list) ~= "table" then return end
    for spell, fallback in pairs(list) do
        local spellIds = self:ResolveSpellName(spell)
        for _, id in ipairs(spellIds) do ids[id] = true end
        if #spellIds == 0 and type(fallback) == "number" and fallback > 0 then ids[fallback] = true end
    end
end

function MOD:GetSpellIDList(listName)
    if not listName then return nil end
    local runtimeLists = getRuntimeSpellIDLists(self)
    if not runtimeLists[listName] then
        rebuildSpellIDList(self, listName)
    end
    return runtimeLists[listName]
end

function MOD:ResolveAllSpellLists()
    if not self.db then return end
    if self.resolvingSpellLists then return end
    self.resolvingSpellLists = true

    local global = self.db.global
    global.SpellLists = global.SpellLists or {}
    global.SpellListsResolved = global.SpellListsResolved or {}

    for listName in pairs(global.SpellListsResolved) do
        if not global.SpellLists[listName] then global.SpellListsResolved[listName] = nil end
    end

    self:EnsureSpellDatabaseLoaded()
    for listName, spellList in pairs(global.SpellLists) do
        local resolved = {}
        global.SpellListsResolved[listName] = resolved
        if type(spellList) == "table" then
            for spellName, fallback in pairs(spellList) do
                if type(spellName) == "string" then
                    local idText = spellName:match("^#(%d+)")
                    if idText then
                        local spellId = tonumber(idText)
                        if spellId and spellId > 0 then
                            resolved[spellId] = true
                        end
                    end
                end

                local spellIds = self:ResolveSpellName(spellName)
                for _, spellId in ipairs(spellIds) do
                    if type(spellId) == "number" and spellId > 0 then resolved[spellId] = true end
                end
                if next(spellIds) == nil and type(fallback) == "number" and fallback > 0 then
                    resolved[fallback] = true
                end
            end
        end
    end

    local runtimeLists = getRuntimeSpellIDLists(self)
    for k in pairs(runtimeLists) do runtimeLists[k] = nil end
    self.resolvingSpellLists = nil
end

function MOD:UpdateSpellIDList(listName, _spellKey, _added)
    if not self.db or not listName then return end
    self:ResolveAllSpellLists()
    local runtimeLists = getRuntimeSpellIDLists(self)
    runtimeLists[listName] = nil
    if self.UpdateContainers then self:UpdateContainers() end
end

function MOD:ResetSpellIDList(listName)
    if not listName then return end
    local runtimeLists = getRuntimeSpellIDLists(self)
    runtimeLists[listName] = nil
    if self.UpdateContainers then self:UpdateContainers() end
end

-- Safe wrapper for Hide() — protected frames cannot be hidden during combat,
-- so we swallow the error rather than letting it propagate.
local function safeHide(frame)
    if frame and frame.Hide then pcall(frame.Hide, frame) end
end

-- Preset files (DeathKnight.lua etc.) are not in the Modern TOC — initialize their tables
-- to empty so Profile.lua:InitializeProfile() can iterate them without errors.
MOD.defaultColors     = MOD.defaultColors     or {}
MOD.generalSpells     = MOD.generalSpells     or {}
MOD.internalCooldowns = MOD.internalCooldowns or {}
MOD.spellEffects      = MOD.spellEffects      or {}
MOD.lockSpells        = MOD.lockSpells        or {}

MOD.CustomAuraType = {
    WeaponEnchant = "WeaponEnchant",
    ItemEnchant   = "ItemEnchant",
    Custom        = "Custom",
}

MOD.CustomAuraRegistry = {
    [MOD.CustomAuraType.WeaponEnchant] = {
        name        = "Weapon Enchant",
        description = "Display a temporary weapon enchant as an aura.",
        defaultValues = {
            weaponSlot   = 0,
            enableCancel = true,
        },
        slotOptions = {
            [0] = L["MODERN_WEAPON_SLOT_MAIN_HAND"],
            [1] = L["MODERN_WEAPON_SLOT_OFF_HAND"],
            [2] = L["MODERN_WEAPON_SLOT_RANGED"],
        },
        CreateRuleSet = function(name, values)
            return {
                type = MOD.CustomAuraType.WeaponEnchant,
                name = tostring(name or "WeaponEnchant"),
                values = {
                    weaponSlot   = tonumber(values and values.weaponSlot) or 0,
                    enableCancel = (values and values.enableCancel ~= false),
                }
            }
        end,
    },
    [MOD.CustomAuraType.ItemEnchant] = {
        name        = "Item Enchant",
        description = "Display an item enchant as an aura.",
        defaultValues = {
            slotIndex = 0,
        },
        slotOptions = {
            [0] = L["MODERN_WEAPON_SLOT_MAIN_HAND"],
            [1] = L["MODERN_WEAPON_SLOT_OFF_HAND"],
            [2] = L["MODERN_WEAPON_SLOT_RANGED"],
        },
        CreateRuleSet = function(name, values)
            return {
                type = MOD.CustomAuraType.ItemEnchant,
                name = tostring(name or "ItemEnchant"),
                values = {
                    slotIndex = tonumber(values and values.slotIndex) or 0,
                }
            }
        end,
    },
    [MOD.CustomAuraType.Custom] = {
        name        = "Custom Aura",
        description = "Display a custom aura by spell ID.",
        defaultValues = {
            spellID      = "",
            showDuration = true,
        },
        CreateRuleSet = function(name, values)
            return {
                type = MOD.CustomAuraType.Custom,
                name = tostring(name or "Custom"),
                values = {
                    spellID      = (values and values.spellID) or "",
                    showDuration = (values and values.showDuration ~= false),
                }
            }
        end,
    }
}

MOD.DUMMY_AURAS = {
    HELPFUL = {},
    HARMFUL = {},
}

-- ---------------------------------------------------------------------------
-- Inlined AuraContainer mixins (from AuraContainer.lua, renamed to RavenModern)
-- ---------------------------------------------------------------------------

RavenModernAuraBarMixin = {}
MOD.Mixins = MOD.Mixins or {}
MOD.Mixins.RavenModernAuraBarMixin = RavenModernAuraBarMixin

function RavenModernAuraBarMixin:OnLoad()
    self:SetStatusBarTexture("Interface\\TargetingFrame\\UI-StatusBar")
    local tex = self:GetStatusBarTexture()
    if tex then
        tex:SetHorizTile(false)
    end
    if not self.bg then
        local bg = self:CreateTexture(nil, "BACKGROUND")
        bg:SetAllPoints(self)
        bg:SetColorTexture(0, 0, 0, 0.5)
        self.bg = bg
    end
    if not self.TimeText then
        local timeText = self:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        timeText:SetPoint("RIGHT", self, "RIGHT", -4, 0)
        timeText:SetJustifyH("RIGHT")
        self.TimeText = timeText
    end
    if not self.NameText then
        local nameText = self:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        nameText:SetPoint("LEFT",  self, "LEFT",  4, 0)
        nameText:SetPoint("RIGHT", self.TimeText, "LEFT", -4, 0)
        nameText:SetJustifyH("LEFT")
        self.NameText = nameText
    end
    if not self.Spark then
        local spark = self:CreateTexture(nil, "HIGHLIGHT", nil, 7)
        spark:SetTexture("Interface\\CastingBar\\UI-CastingBar-Spark")
        spark:SetBlendMode("ADD")
        spark:SetAlpha(0.9)
        spark:Hide()
        self.Spark = spark
    end
    self:SetMinMaxValues(0, 1)
    self:SetValue(1)
    self:SetStatusBarColor(0.25, 0.55, 0.95)
    self:Show()

    self:SetScript("OnUpdate", function(bar, elapsed)
        RavenModernAuraBarMixin.OnUpdate(bar, elapsed)
    end)
end

function RavenModernAuraBarMixin:OnUpdate(elapsed)
    local auraButton = self:GetParent()
    if not auraButton then return end

    local currentSettings = self.settings or auraButton.__ravenSettings
    local isDurationShown = not currentSettings or currentSettings.showDuration ~= false
    local filterType = (currentSettings and currentSettings.filter) or "HELPFUL"
    local isMiniBar = self.isMiniBar or (auraButton and auraButton.MiniBar == self)
    local alpha = currentSettings and currentSettings.fgAlpha or 1

    if not self.__ravenDispelTexture then
        local color = currentSettings and (filterType == "HARMFUL" and currentSettings.debuffColor or currentSettings.buffColor)
        if color then
            self:SetStatusBarColor(color.r, color.g, color.b, alpha)
        elseif filterType == "HARMFUL" then
            self:SetStatusBarColor(0.8, 0.2, 0.2, alpha)
        else
            self:SetStatusBarColor(0.25, 0.55, 0.95, alpha)
        end
    end

    if not self.__ravenDispelTexture and filterType == "HARMFUL" and currentSettings and currentSettings.dispelColorCurve
        and C_UnitAuras and C_UnitAuras.GetAuraDispelTypeColor then
        pcall(function()
            local container = auraButton:GetParent()
            local unit = (container and container.unit) or auraButton.unit or currentSettings.unit or "player"
            local id = auraButton.auraInstanceID or (auraButton.auraData and auraButton.auraData.auraInstanceID)
            if id then
                local dispelColor = C_UnitAuras.GetAuraDispelTypeColor(unit, id, currentSettings.dispelColorCurve)
                local r, g, b = dispelColor:GetRGB()
                self:SetStatusBarColor(r, g, b, alpha)
            end
        end)
    end

    -- Populate RavenNameText every tick so it works regardless of which hook path fired.
    local nameLabel = auraButton.RavenNameText
    local isLabelShown = not currentSettings or currentSettings.showLabel ~= false
    if nameLabel and isLabelShown and not isMiniBar then
        local name
        local ad = auraButton.auraData
        if ad and type(ad.name) == "string" and ad.name ~= "" then
            name = ad.name
        end
        if not name then
            pcall(function()
                local container = auraButton:GetParent()
                local unit = (container and container.unit) or auraButton.unit or "player"
                local iid = auraButton.auraInstanceID
                if iid then
                    local data = C_UnitAuras.GetAuraDataByAuraInstanceID(unit, iid)
                    if data and type(data.name) == "string" then name = data.name end
                end
            end)
        end
        if name then
            nameLabel:SetText(name)
            nameLabel:Show()
        end
    elseif nameLabel and not isLabelShown then
        nameLabel:Hide()
        nameLabel:SetText("")
    end

    -- If native fill is registered Blizzard drives bar value and TimeText automatically;
    -- fall back to manual updates only when SetDurationBar was unavailable.
    if not self.__ravenNativeFill then
        local cdStart    = self.cdStart
        local cdDuration = self.cdDuration
        if type(cdStart) == "number" and type(cdDuration) == "number" and cdDuration > 0 then
            local now       = GetTime and GetTime() or 0
            local remaining = math.max(0, (cdStart + cdDuration) - now)
            local elapsed   = math.max(0, math.min(cdDuration, now - cdStart))
            local isFill    = (currentSettings and currentSettings.fillBars == true)
            self:SetMinMaxValues(0, cdDuration)
            self:SetValue(isFill and elapsed or remaining)
            if self.TimeText and isDurationShown and not isMiniBar then
                if remaining >= 3600 then
                    self.TimeText:SetFormattedText("%dh", math.floor(remaining / 3600))
                elseif remaining >= 60 then
                    self.TimeText:SetFormattedText("%dm", math.floor(remaining / 60))
                else
                    self.TimeText:SetFormattedText("%.0fs", remaining)
                end
                self.TimeText:Show()
            elseif self.TimeText then
                self.TimeText:Hide()
            end
        elseif self.TimeText then
            self.TimeText:Hide()
        end
    end

    -- Spark: anchor to the fill texture's leading edge — WoW tracks it automatically.
    -- Skip on mini-bars (too small to be useful).
    local spark = self.Spark
    --if spark and not isMiniBar then
    --    local fillTex = self:GetStatusBarTexture()
    --    local min, max = self:GetMinMaxValues()
    --    local val      = self:GetValue()
    --    local range    = max - min
    --    local frac     = (range > 0) and ((val - min) / range) or 0
    --    if fillTex and frac > 0.002 and frac < 0.998 then
    --        local barH = self:GetHeight() or 20
    --        spark:SetSize(16, barH * 2)
    --        spark:ClearAllPoints()
    --        spark:SetPoint("CENTER", fillTex, "RIGHT", 0, 0)
    --        spark:Show()
    --    else
    --        spark:Hide()
    --    end
    --end
end

RavenModernAuraButtonMixin = {}
MOD.Mixins.RavenModernAuraButtonMixin = RavenModernAuraButtonMixin

function RavenModernAuraButtonMixin:OnLoad()
    self:SetupRegions()
end

function RavenModernAuraButtonMixin:SetupRegions()
    if not self.Icon then
        local icon = self:CreateTexture(nil, "BACKGROUND")
        self.Icon = icon
    end
    if self.SetIcon and self.Icon then
        pcall(self.SetIcon, self, self.Icon)
    end

    if not self.Cooldown then
        local cd = CreateFrame("Cooldown", nil, self, "CooldownFrameTemplate")
        cd:SetHideCountdownNumbers(true)
        cd:SetDrawBling(false)
        cd:EnableMouse(false)
        if cd.EnableMouseMotion then
            cd:EnableMouseMotion(false)
        end
        self.Cooldown = cd
    end
    if self.SetDurationCooldown and self.Cooldown then
        pcall(self.SetDurationCooldown, self, self.Cooldown)
    end

    if not self.DurationText then
        local durText = self:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        self.DurationText = durText
    end

    if not self.CountText then
        local countText = self:CreateFontString(nil, "OVERLAY", "GameFontHighlightOutline")
        countText:SetJustifyH("RIGHT")
        self.CountText = countText
    end
    if self.SetApplicationCount then
        pcall(self.SetApplicationCount, self, self.CountText, {})
    elseif self.SetApplicationsText then
        pcall(self.SetApplicationsText, self, self.CountText)
    elseif self.SetCountText then
        pcall(self.SetCountText, self, self.CountText)
    end

    if not self.Bar then
        local bar = CreateFrame("StatusBar", nil, self, "RavenModernAuraBarTemplate")
        Mixin(bar, RavenModernAuraBarMixin)
        if bar.OnLoad then
            bar:OnLoad()
        end
        self.Bar = bar
        self.Bar.__ravenNeedsTicker = true
    end
    if self.Bar and not self.Bar:GetPoint() then
        if self.Icon then
            self.Bar:SetPoint("LEFT",   self.Icon, "RIGHT", 2, 0)
            self.Bar:SetPoint("RIGHT",  self,      "RIGHT", 0, 0)
            self.Bar:SetPoint("TOP",    self,      "TOP",   0, 0)
            self.Bar:SetPoint("BOTTOM", self,      "BOTTOM", 0, 0)
        else
            self.Bar:SetAllPoints(self)
        end
    end
    if self.Bar then
        self.Bar:Show()
    end

    if self.SetNameText and self.Bar and self.Bar.NameText then
        pcall(self.SetNameText, self, self.Bar.NameText)
    elseif self.SetAuraName and self.Bar and self.Bar.NameText then
        pcall(self.SetAuraName, self, self.Bar.NameText)
    elseif self.SetSpellName and self.Bar and self.Bar.NameText then
        pcall(self.SetSpellName, self, self.Bar.NameText)
    end
end

function RavenModernAuraButtonMixin:Update(aura)
    if self.Bar and self.Bar:IsShown() then
        RavenModernAuraBarMixin.OnUpdate(self.Bar, 0)
    end
    if self.MiniBar and self.MiniBar:IsShown() then
        RavenModernAuraBarMixin.OnUpdate(self.MiniBar, 0)
    end
end

local function applyAuraToBar(btn, aura)
    btn.auraData = aura
    local settings = btn.__ravenSettings
    local showLabel = not settings or settings.showLabel ~= false
    if aura then
        local name = type(aura.name) == "string" and aura.name ~= "" and aura.name
        if name and showLabel then
            local nl = btn.RavenNameText
            if nl then
                nl:SetText(name)
                nl:Show()
            end
        elseif not showLabel then
            local nl = btn.RavenNameText
            if nl then
                nl:SetText("")
                nl:Hide()
            end
        end
    end
    if btn.Bar and btn.Bar:IsShown() then
        RavenModernAuraBarMixin.OnUpdate(btn.Bar, 0)
    end
    if btn.MiniBar and btn.MiniBar:IsShown() then
        RavenModernAuraBarMixin.OnUpdate(btn.MiniBar, 0)
    end
end

function RavenModernAuraButtonMixin:UpdateAura(aura)
    applyAuraToBar(self, aura)
end

function RavenModernAuraButtonMixin:SetAura(aura)
    applyAuraToBar(self, aura)
end

function RavenModernAuraButtonMixin:OnUpdate(elapsed)
    if self.Bar and self.Bar:IsShown() then
        RavenModernAuraBarMixin.OnUpdate(self.Bar, elapsed)
    end
    if self.MiniBar and self.MiniBar:IsShown() then
        RavenModernAuraBarMixin.OnUpdate(self.MiniBar, elapsed)
    end
end

-- ---------------------------------------------------------------------------
-- buildGroupSettings: translates a Raven BarGroup entry into an engine settings table.
-- This is a pure in-memory transform; nothing is written back to the profile here.
-- ---------------------------------------------------------------------------

local function buildGroupSettings(bg)
    local settings = {}
    if not bg or type(bg) ~= "table" then
        return { enabled = false, lists = {} }
    end

    settings.enabled = (bg.enabled ~= false and bg.enabled ~= 0)

    -- unit
    if bg.detectBuffs then
        settings.unit = bg.detectBuffsMonitor or "player"
    else
        settings.unit = bg.detectDebuffsMonitor or "player"
    end

    -- filter
    if bg.detectDebuffs and not bg.detectBuffs then
        settings.filter = "HARMFUL"
    else
        settings.filter = "HELPFUL"
    end

    settings.detectDebuffs          = (bg.detectDebuffs == true)
    settings.detectBuffs            = (bg.detectBuffs == true)
    settings.showWeaponEnchantments = (bg.showWeaponEnchantments == true)

    local groupDefaults = MOD.db and MOD.db.global and MOD.db.global.Defaults
    local fontSource = bg.useDefaultFontsAndTextures and groupDefaults or bg
    settings.fgAlpha = fontSource.fgAlpha
    local defaults = MOD.db and MOD.db.global or {}
    local function standardColor(name)
        return (not bg.useDefaultColors and bg[string.lower(name) .. "Color"]) or defaults["Default" .. name .. "Color"]
    end
    settings.buffColor = standardColor("Buff")
    settings.debuffColor = standardColor("Debuff")
    if settings.buffColor and C_CurveUtil and C_CurveUtil.CreateColorCurve and CreateColor
        and Enum and Enum.LuaCurveType then
        local ok, curve = pcall(function()
            local result = C_CurveUtil.CreateColorCurve()
            result:SetType(Enum.LuaCurveType.Step)
            local c = settings.buffColor
            for id = 0, 5 do
                result:AddPoint(id, CreateColor(c.r, c.g, c.b, settings.fgAlpha or 1))
            end
            return result
        end)
        if ok then settings.buffColorCurve = curve end
    end
    if settings.debuffColor and C_CurveUtil and C_CurveUtil.CreateColorCurve and CreateColor
        and Enum and Enum.LuaCurveType then
        local ok, curve = pcall(function()
            local result = C_CurveUtil.CreateColorCurve()
            result:SetType(Enum.LuaCurveType.Step)
            local colors = { settings.debuffColor, standardColor("Magic"), standardColor("Curse"),
                standardColor("Disease"), standardColor("Poison") }
            for id = 0, 4 do
                local c = colors[id + 1] or settings.debuffColor
                result:AddPoint(id, CreateColor(c.r, c.g, c.b, settings.fgAlpha or 1))
            end
            result:AddPoint(5, CreateColor(settings.debuffColor.r, settings.debuffColor.g, settings.debuffColor.b, settings.fgAlpha or 1))
            return result
        end)
        if ok then settings.dispelColorCurve = curve end
    end

    -- showAsBars / showMiniBar based on Raven configurations:
    -- Raven configurations 1-8 are bar-style; 9+ are icon-only
    -- Configurations 9-12 are icon layouts with mini-bars (rows/columns, r2l/l2r)
    -- Configurations 13-15 are timeline/stripe layouts without mini-bars
    local config = bg.configuration or 1
    local cfgDef = MOD.Nest_SupportedConfigurations and MOD.Nest_SupportedConfigurations[config]
    local iconOnly = (cfgDef and cfgDef.iconOnly) or (config >= 9)
    settings.showAsBars = not iconOnly
    settings.configuration = config
    settings.bars = (cfgDef and cfgDef.bars) or (settings.showAsBars and "r2l" or "r2l")
    settings.orientation = (cfgDef and cfgDef.orientation) or "horizontal"
    settings.barIconPosition = (cfgDef and cfgDef.icon) or "left"

    local dimensionSource = bg.useDefaultDimensions and groupDefaults or bg
    local dimensionPrefix = dimensionSource ~= bg and cfgDef and cfgDef.iconOnly and "i_" or ""
    local isMiniBarConfig = (config >= 9 and config <= 12) or (iconOnly and cfgDef and (cfgDef.bars == "r2l" or cfgDef.bars == "l2r"))
    local showBar = (dimensionSource[dimensionPrefix .. "hideBar"] ~= true)
    settings.showBar = showBar
    settings.showMiniBar = showBar and ((bg.showMiniBar == true) or (iconOnly and isMiniBarConfig))
    settings.miniBarPosition = bg.miniBarPosition or "BELOW"
    settings.miniBarDirection = (cfgDef and cfgDef.bars) or bg.miniBarDirection or "r2l"

    local resolvedBarHeight = dimensionSource[dimensionPrefix .. "barHeight"]
    if (bg.useDefaultDimensions or not resolvedBarHeight) and MOD.db and MOD.db.global and MOD.db.global.Defaults then
        resolvedBarHeight = resolvedBarHeight or (iconOnly and MOD.db.global.Defaults.i_barHeight) or MOD.db.global.Defaults.barHeight
    end
    resolvedBarHeight = resolvedBarHeight or bg.i_barHeight or 8

    settings.miniBarHeight = resolvedBarHeight
    settings.miniBarGap = 2

    settings.iconSize   = dimensionSource[dimensionPrefix .. "iconSize"] or 40
    settings.iconOffsetX = dimensionSource[dimensionPrefix .. "iconOffsetX"] or 0
    settings.iconOffsetY = dimensionSource[dimensionPrefix .. "iconOffsetY"] or 0
    settings.barWidth   = dimensionSource[dimensionPrefix .. "barWidth"] or 160
    settings.barHeight  = dimensionSource[dimensionPrefix .. "barHeight"] or 20
    local scale = tonumber(dimensionSource[dimensionPrefix .. "scale"])
    settings.scale      = (scale and scale > 0) and scale or 1
    settings.spacing    = dimensionSource[dimensionPrefix .. "spacingX"] or 4
    settings.rowSpacing = dimensionSource[dimensionPrefix .. "spacingY"] or dimensionSource[dimensionPrefix .. "spacingX"] or 4

    settings.aurasPerRow = (bg.wrap and bg.wrap > 0) and bg.wrap or 0
    settings.maxAuras    = (bg.maxBars and bg.maxBars > 0) and bg.maxBars or 10

    settings.fillBars          = (bg.fillBars == true)
    settings.showDuration      = dimensionSource[dimensionPrefix .. "hideValue"] ~= true
    settings.showCooldownClock = dimensionSource[dimensionPrefix .. "hideClock"] ~= true
    settings.showDummyAuras    = (bg.showDummyAuras == true)
    settings.testTimers        = bg.testTimers
    settings.showLabel         = dimensionSource[dimensionPrefix .. "hideLabel"] ~= true
    settings.showCount         = bg.hideCount ~= true
    settings.showBar           = showBar
    settings.showIcon          = dimensionSource[dimensionPrefix .. "hideIcon"] ~= true
    settings.fontSize          = fontSource.timeFSize or 12
    settings.durationOffset    = bg.timeOffset or 0

    settings.showDispelIcon = dimensionSource[dimensionPrefix .. "showDispelIcon"] == true
    settings.dispelIconAnchor = bg.dispelIconAnchor
    settings.dispelIconOffsetX = bg.dispelIconOffsetX
    settings.dispelIconOffsetY = bg.dispelIconOffsetY
    settings.dispelIconSize = bg.dispelIconSize
    settings.labelAlign   = bg.labelAlign or "MIDDLE"
    settings.labelOffset  = bg.labelOffset or 0
    settings.labelInset   = bg.labelInset or 0
    settings.labelFont    = fontSource.labelFont
    settings.labelFSize   = fontSource.labelFSize or bg.fontSize or 12
    settings.labelAlpha   = fontSource.labelAlpha or 1
    settings.labelColor   = fontSource.labelColor
    settings.labelOutline = fontSource.labelOutline
    settings.labelShadow  = fontSource.labelShadow
    settings.labelThick   = fontSource.labelThick
    settings.labelMono    = fontSource.labelMono
    settings.labelSpecial = fontSource.labelSpecial
    settings.labelWrap    = bg.labelWrap
    settings.labelCenter  = bg.labelCenter
    settings.labelAuto    = bg.labelAuto

    settings.timeAlign   = bg.timeAlign or "normal"
    settings.timeOffset  = bg.timeOffset or 0
    settings.timeInset   = bg.timeInset or 0
    settings.timeFont    = fontSource.timeFont
    settings.timeFSize   = fontSource.timeFSize or bg.fontSize or 12
    settings.timeAlpha   = fontSource.timeAlpha or 1
    settings.timeColor   = fontSource.timeColor
    settings.timeOutline = fontSource.timeOutline
    settings.timeShadow  = fontSource.timeShadow
    settings.timeThick   = fontSource.timeThick
    settings.timeMono    = fontSource.timeMono
    settings.timeSpecial = fontSource.timeSpecial
    settings.timeIcon    = bg.timeIcon

    settings.iconFont    = fontSource.iconFont
    settings.iconFSize   = fontSource.iconFSize or 10
    settings.iconAlpha   = fontSource.iconAlpha or 1
    settings.iconColor   = fontSource.iconColor
    settings.iconOutline = fontSource.iconOutline
    settings.iconShadow  = fontSource.iconShadow
    settings.iconThick   = fontSource.iconThick
    settings.iconMono    = fontSource.iconMono
    settings.iconSpecial = fontSource.iconSpecial
    settings.iconAlign   = bg.iconAlign or "CENTER"
    settings.iconInset   = bg.iconInset or 0
    settings.iconOffset  = bg.iconOffset or 0

    settings.texture     = fontSource.texture
    settings.bgtexture   = fontSource.bgtexture
    settings.bgAlpha = fontSource.bgAlpha
    settings.bgSaturation = fontSource.bgSaturation
    settings.bgBrightness = fontSource.bgBrightness
    settings.bgColor = bg.bgColors == "Custom" and bg.bgColor or nil

    -- sortMethod
    if bg.sor == "T" then
        settings.sortMethod = "EXPIRATION"
    elseif bg.sor == "S" then
        settings.sortMethod = "ADDED_TIME"
    else
        settings.sortMethod = "ADDED_TIME"
    end

    settings.sortDirection = bg.reverseSort and "DESCENDING" or "ASCENDING"

    -- flowDirection and anchor point based on growDirection and wrapDirection:
    --   Default: anchor at TOPLEFT, grow Right & Down (flowDirection = RIGHTDOWN / 1)
    --   Swapping Direction (growDirection = false): anchor moves to TOPRIGHT, grow Left & Down (flowDirection = LEFTDOWN / 3)
    --   Swapping Wrap-Direction (wrapDirection = true): anchor moves to BOTTOMLEFT, grow Right & Up (flowDirection = RIGHTUP / 2)
    --   Swapping both: anchor moves to BOTTOMRIGHT, grow Left & Up (flowDirection = LEFTUP / 4)
    local isGrowRight = (bg.growDirection ~= false)
    local isWrapUp    = (bg.wrapDirection == true)
    local anchorPoint = "TOPLEFT"
    local flowDir     = MOD.FlowDirection and MOD.FlowDirection.RIGHTDOWN or 1

    if isGrowRight and not isWrapUp then
        anchorPoint = "TOPLEFT"
        flowDir     = MOD.FlowDirection and MOD.FlowDirection.RIGHTDOWN or 1
    elseif not isGrowRight and not isWrapUp then
        anchorPoint = "TOPRIGHT"
        flowDir     = MOD.FlowDirection and MOD.FlowDirection.LEFTDOWN or 3
    elseif isGrowRight and isWrapUp then
        anchorPoint = "BOTTOMLEFT"
        flowDir     = MOD.FlowDirection and MOD.FlowDirection.RIGHTUP or 2
    else
        anchorPoint = "BOTTOMRIGHT"
        flowDir     = MOD.FlowDirection and MOD.FlowDirection.LEFTUP or 4
    end

    settings.growDirection = isGrowRight
    settings.wrapDirection = isWrapUp
    settings.flowDirection = flowDir
    settings.anchor        = anchorPoint
    settings.x             = bg.anchorX or 0
    settings.y             = bg.anchorY or 0
    
    settings.auto          = (bg.auto ~= false)
    settings.isCustom      = (bg.auto == false)
    settings.customBars    = bg.bars
    
    -- spell filter lists
        settings.lists = {}
        if bg.detectBuffs then
            local filterType = bg.showBuff and "whitelist" or "blacklist"
            if bg.filterBuffSpells or bg.filterBuffTable then
                if bg.filterBuffTable then table.insert(settings.lists, { name = bg.filterBuffTable, filterType = filterType }) end
                if bg.filterBuffSpells2 and bg.filterBuffTable2 then table.insert(settings.lists, { name = bg.filterBuffTable2, filterType = filterType }) end
                if bg.filterBuffSpells3 and bg.filterBuffTable3 then table.insert(settings.lists, { name = bg.filterBuffTable3, filterType = filterType }) end
                if bg.filterBuffSpells4 and bg.filterBuffTable4 then table.insert(settings.lists, { name = bg.filterBuffTable4, filterType = filterType }) end
                if bg.filterBuffSpells5 and bg.filterBuffTable5 then table.insert(settings.lists, { name = bg.filterBuffTable5, filterType = filterType }) end
            end
        end
        if bg.detectDebuffs then
            local filterType = bg.showDebuff and "whitelist" or "blacklist"
            if bg.filterDebuffSpells or bg.filterDebuffTable then
                if bg.filterDebuffTable then table.insert(settings.lists, { name = bg.filterDebuffTable, filterType = filterType }) end
                if bg.filterDebuffSpells2 and bg.filterDebuffTable2 then table.insert(settings.lists, { name = bg.filterDebuffTable2, filterType = filterType }) end
                if bg.filterDebuffSpells3 and bg.filterDebuffTable3 then table.insert(settings.lists, { name = bg.filterDebuffTable3, filterType = filterType }) end
                if bg.filterDebuffSpells4 and bg.filterDebuffTable4 then table.insert(settings.lists, { name = bg.filterDebuffTable4, filterType = filterType }) end
                if bg.filterDebuffSpells5 and bg.filterDebuffTable5 then table.insert(settings.lists, { name = bg.filterDebuffTable5, filterType = filterType }) end
            end
        end
        if type(bg.lists) == "table" then
            for _, l in ipairs(bg.lists) do
                table.insert(settings.lists, l)
            end
        end
        if #settings.lists == 0 and (bg.filterBuffTable or bg.filterDebuffTable) then
            local ft = bg.filterBuffTable or bg.filterDebuffTable
            table.insert(settings.lists, { name = ft, filterType = "whitelist" })
        end
    
    return settings
end

-- ---------------------------------------------------------------------------
-- Utility helpers
-- ---------------------------------------------------------------------------

function MOD:SafeGetAuraProperty(data, prop)
    if type(data) ~= "table" then return nil end
    local ok, val = pcall(function() return data[prop] end)
    if not ok then return nil end
    local okSafe = pcall(function()
        local _ = (val ~= nil)
        if type(val) == "string" then
            local _ = #val
        elseif type(val) == "number" then
            local _ = val + 0
        end
    end)
    if not okSafe then return nil end
    return val
end

function MOD:SafeRenderDummy(dummyButton, auraData, settings)
    if not dummyButton or type(auraData) ~= "table" then return false end

    local ok = pcall(function()
        local icon       = self:SafeGetAuraProperty(auraData, "icon")
        local count      = self:SafeGetAuraProperty(auraData, "count")
        local duration   = self:SafeGetAuraProperty(auraData, "duration")
        local expiration = self:SafeGetAuraProperty(auraData, "expiration")
        local name       = self:SafeGetAuraProperty(auraData, "name")

        if dummyButton.Icon and icon then
            dummyButton.Icon:SetTexture(icon)
            local iconPos = settings and settings.showAsBars and string.upper(settings.barIconPosition or "LEFT")
            if iconPos ~= "NONE" and not (settings and settings.showAsBars and settings.showIcon == false) then
                dummyButton.Icon:Show()
            else
                dummyButton.Icon:Hide()
            end
        end

        if dummyButton.CountText then
            if type(count) == "number" and count > 1 and (not settings or settings.showCount ~= false) and not (settings and settings.showAsBars and (settings.showIcon == false or settings.barIconPosition == "NONE")) then
                dummyButton.CountText:SetText(tostring(count))
                dummyButton.CountText:Show()
            else
                dummyButton.CountText:SetText("")
                dummyButton.CountText:Hide()
            end
        end

        local showDuration = not settings or settings.showDuration ~= false
        local durTextStr   = ""
        if showDuration and type(expiration) == "number" and expiration > 0 then
            if expiration >= 3600 then
                durTextStr = string.format("%dh", math.floor(expiration / 3600))
            elseif expiration >= 60 then
                durTextStr = string.format("%dm", math.floor(expiration / 60))
            else
                durTextStr = string.format("%ds", math.floor(expiration))
            end
        end

        if dummyButton.DurationText then
            if showDuration and durTextStr ~= "" then
                dummyButton.DurationText:SetText(durTextStr)
                dummyButton.DurationText:Show()
            else
                dummyButton.DurationText:SetText("")
                dummyButton.DurationText:Hide()
            end
        end

        local showLabel = not settings or settings.showLabel ~= false
        if dummyButton.RavenNameText then
            if showLabel and name then
                dummyButton.RavenNameText:SetText(tostring(name))
                dummyButton.RavenNameText:Show()
            else
                dummyButton.RavenNameText:SetText("")
                dummyButton.RavenNameText:Hide()
            end
        end

        local showCooldownClock = not settings or settings.showCooldownClock ~= false
        if dummyButton.Cooldown then
            if showCooldownClock and type(duration) == "number" and duration > 0 and type(expiration) == "number" then
                local now   = (GetTime and GetTime()) or 0
                local start = now - (duration - expiration)
                dummyButton.Cooldown:SetCooldown(start, duration)
                dummyButton.Cooldown:Show()
            else
                dummyButton.Cooldown:Clear()
                dummyButton.Cooldown:Hide()
            end
        end

        local isFill = (settings and settings.fillBars == true)
        local showBar = not settings or settings.showBar ~= false
        if dummyButton.Bar then
            if showBar then
                if dummyButton.Bar.TimeText then
                    if showDuration and durTextStr ~= "" then
                        dummyButton.Bar.TimeText:SetText(durTextStr)
                        dummyButton.Bar.TimeText:Show()
                    else
                        dummyButton.Bar.TimeText:SetText("")
                        dummyButton.Bar.TimeText:Hide()
                    end
                end
                if type(duration) == "number" and duration > 0 and type(expiration) == "number" then
                    local rem = math.min(duration, math.max(0, expiration))
                    local elp = duration - rem
                    dummyButton.Bar.cdStart = GetTime() - (duration - rem)
                    dummyButton.Bar.cdDuration = duration
                    dummyButton.Bar:SetMinMaxValues(0, duration)
                    dummyButton.Bar:SetValue(isFill and elp or rem)
                else
                    dummyButton.Bar:SetMinMaxValues(0, 1)
                    dummyButton.Bar:SetValue(isFill and 0 or 1)
                end
                dummyButton.Bar:Show()
            else
                dummyButton.Bar:Hide()
            end
        end

        local showMiniBar = (settings and settings.showMiniBar) and not (settings and settings.showAsBars)
        if dummyButton.MiniBar then
            if showMiniBar then
                if type(duration) == "number" and duration > 0 and type(expiration) == "number" then
                    local rem = math.min(duration, math.max(0, expiration))
                    local elp = duration - rem
                    dummyButton.MiniBar:SetMinMaxValues(0, duration)
                    dummyButton.MiniBar:SetValue(isFill and elp or rem)
                else
                    dummyButton.MiniBar:SetMinMaxValues(0, 1)
                    dummyButton.MiniBar:SetValue(isFill and 0 or 1)
                end
                dummyButton.MiniBar:Show()
            else
                dummyButton.MiniBar:Hide()
            end
        end

        dummyButton:Show()
    end)
    return ok
end

function MOD:HideDummyAuras(groupName)
    if self.dummyStartTimes then self.dummyStartTimes[groupName] = nil end
    if self.dummyTimerCounts then self.dummyTimerCounts[groupName] = nil end
    if self.dummySessions then self.dummySessions[groupName] = nil end
    if self.dummyParents and self.dummyParents[groupName] then self.dummyParents[groupName]:Hide() end
    local container = self.containers and self.containers[groupName]
    if container and container.__ravenPreviewAlpha ~= nil then
        container:SetAlpha(container.__ravenPreviewAlpha)
        container.__ravenPreviewAlpha = nil
    end
    if self.dummyFrames and self.dummyFrames[groupName] then
        for _, btn in ipairs(self.dummyFrames[groupName]) do
            btn:SetScript("OnUpdate", nil)
            btn:Hide()
            btn:ClearAllPoints()
        end
    end
end

function MOD:UpdateDummyAuras(groupName, container, settings)
    if not settings or not settings.showDummyAuras then
        self:HideDummyAuras(groupName)
        return
    end

    self.dummyFrames = self.dummyFrames or {}
    self.dummyFrames[groupName] = self.dummyFrames[groupName] or {}
    local groupDummyFrames = self.dummyFrames[groupName]
    local dataset = {}

    if settings.isCustom then
        if settings.customBars and type(settings.customBars) == "table" then
            local customList = {}
            for k, bar in pairs(settings.customBars) do
                if type(bar) == "table" and bar.enableBar ~= false then
                    table.insert(customList, { key = k, bar = bar })
                end
            end
            table.sort(customList, function(a, b)
                local sa = tonumber(a.bar.sorder) or 0
                local sb = tonumber(b.bar.sorder) or 0
                if sa ~= sb then return sa < sb end
                local ka = tonumber(a.key) or 0
                local kb = tonumber(b.key) or 0
                if ka ~= kb then return ka < kb end
                return tostring(a.key) < tostring(b.key)
            end)
            for _, item in ipairs(customList) do
                local bar = item.bar
                local spellId = bar.resolvedSpellId or (MOD.ResolveSpellID and MOD:ResolveSpellID(bar.action))
                if not spellId and bar.action then
                    if type(bar.action) == "number" then
                        spellId = (bar.action > 0) and bar.action or nil
                    elseif type(bar.action) == "string" then
                        local num = tonumber(string.match(bar.action, "^#?(%d+)"))
                        if num and num > 0 then
                            spellId = num
                        end
                    end
                end
                local sname = bar.barLabel or bar.action or L["MODERN_DUMMY_CUSTOM_AURA_NAME"]
                local sicon = 134400
                if spellId and spellId > 0 then
                    local name, icon
                    if SHIM and SHIM.GetSpellInfo then
                        name, icon = SHIM:GetSpellInfo(spellId)
                    elseif C_Spell and C_Spell.GetSpellInfo then
                        local info = C_Spell.GetSpellInfo(spellId)
                        if info then name, icon = info.name, info.iconID end
                    elseif GetSpellInfo then
                        name, _, icon = GetSpellInfo(spellId)
                    end
                    if name and name ~= "" then sname = name end
                    if icon then sicon = icon end
                end
                table.insert(dataset, {
                    name       = sname,
                    icon       = sicon,
                    duration   = 60,
                    expiration = 45,
                    count      = 0,
                })
            end
        end
    elseif settings.customAuras and #settings.customAuras > 0 then
        for _, ca in ipairs(settings.customAuras) do
            if ca.type == "WeaponEnchant" or ca.type == (MOD.CustomAuraType and MOD.CustomAuraType.WeaponEnchant) then
                local slot     = (ca.values and ca.values.weaponSlot) or 0
                slot           = tonumber(slot) or 0
                local slotNames = {
                    [0] = L["MODERN_WEAPON_SLOT_MAIN_HAND"],
                    [1] = L["MODERN_WEAPON_SLOT_OFF_HAND"],
                    [2] = L["MODERN_WEAPON_SLOT_RANGED"],
                }
                local icons = { [0] = 135274, [1] = 132333, [2] = 136085 }
                table.insert(dataset, {
                    name       = (ca.name and ca.name ~= "") and ca.name
                                 or (L["MODERN_DUMMY_ENCHANT_PREFIX"] .. (slotNames[slot] or L["MODERN_DUMMY_WEAPON_FALLBACK"])),
                    icon       = icons[slot] or 135274,
                    duration   = 3600,
                    expiration = 1800,
                    count      = 0,
                })
            else
                table.insert(dataset, {
                    name       = (ca.name and ca.name ~= "") and ca.name or L["MODERN_DUMMY_CUSTOM_AURA_NAME"],
                    icon       = 134400,
                    duration   = 60,
                    expiration = 45,
                    count      = 0,
                })
            end
        end
    else
        local defaultDataset = (settings.filter == "HARMFUL") and MOD.DUMMY_AURAS.HARMFUL or MOD.DUMMY_AURAS.HELPFUL
        if defaultDataset then
            for _, aura in ipairs(defaultDataset) do
                table.insert(dataset, aura)
            end
        end
    end

    if #dataset == 0 then
        dataset[1] = { name = L["MODERN_DUMMY_CUSTOM_AURA_NAME"], icon = 134400, count = 0 }
    end
    self.dummyStartTimes = self.dummyStartTimes or {}
    self.dummyTimerCounts = self.dummyTimerCounts or {}
    self.dummySessions = self.dummySessions or {}
    local numDummies = math.max(0, math.min(100, math.floor(tonumber(settings.testTimers) or 10)))
    local function finishPreview()
        local bp = self.db and self.db.profile and self.db.profile.BarGroups and self.db.profile.BarGroups[groupName]
        if bp then bp.showDummyAuras = false end
        self:HideDummyAuras(groupName)
    end
    if numDummies == 0 then
        finishPreview()
        return
    end
    if self.dummyTimerCounts[groupName] ~= numDummies then
        self.dummyStartTimes[groupName] = nil
        self.dummyTimerCounts[groupName] = numDummies
        local session = {}
        self.dummySessions[groupName] = session
        C_Timer.After(10, function()
            if self.dummySessions[groupName] == session then finishPreview() end
        end)
    end
    local startTime = self.dummyStartTimes[groupName] or GetTime()
    self.dummyStartTimes[groupName] = startTime
    if GetTime() >= startTime + 10 then
        finishPreview()
        return
    end
    local isBar       = settings.showAsBars
    local showMiniBar = (settings.showMiniBar == true) and not isBar
    local elemWidth   = isBar and (settings.barWidth or 160)  or (settings.iconSize or 40)
    local miniBarH    = tonumber(settings.miniBarHeight or settings.barHeight) or 8
    local miniBarGap  = tonumber(settings.miniBarGap) or 2
    local elemHeight  = isBar and (settings.barHeight or 20)  or ((settings.iconSize or 40) + (showMiniBar and (miniBarH + miniBarGap) or 0))
    local spacing    = settings.spacing    or 4
    local rowSpacing = settings.rowSpacing or 4
    local wrapCount  = tonumber(settings.aurasPerRow) or 0
    local aurasPerRow = (wrapCount > 0) and wrapCount or math.max(numDummies, 1)

    self.dummyParents = self.dummyParents or {}
    local previewFrame = self.dummyParents[groupName]
    if not previewFrame then
        previewFrame = CreateFrame("Frame", nil, UIParent)
        self.dummyParents[groupName] = previewFrame
    end
    previewFrame:SetScale(settings.scale)
    previewFrame:SetSize(elemWidth, elemHeight)
    previewFrame:ClearAllPoints()
    previewFrame:SetPoint(settings.anchor or "TOPLEFT", UIParent, "CENTER", (settings.x or 0) / settings.scale, (settings.y or 0) / settings.scale)
    previewFrame:Show()

    local isVertical   = (settings.orientation == "vertical")

    local flowDir = settings.flowDirection or MOD.FlowDirection.RIGHTDOWN
    local layoutAnchorPoint = settings.anchor or "TOPLEFT"
    local xMultiplier = 1
    local yMultiplier = -1

    if flowDir == MOD.FlowDirection.RIGHTDOWN or flowDir == "RIGHTDOWN" or flowDir == 1 then
        layoutAnchorPoint = "TOPLEFT";  xMultiplier =  1; yMultiplier = -1
    elseif flowDir == MOD.FlowDirection.RIGHTUP or flowDir == "RIGHTUP" or flowDir == 2 then
        layoutAnchorPoint = "BOTTOMLEFT"; xMultiplier =  1; yMultiplier = 1
    elseif flowDir == MOD.FlowDirection.LEFTDOWN or flowDir == "LEFTDOWN" or flowDir == 3 then
        layoutAnchorPoint = "TOPRIGHT";  xMultiplier = -1; yMultiplier = -1
    elseif flowDir == MOD.FlowDirection.LEFTUP or flowDir == "LEFTUP" or flowDir == 4 then
        layoutAnchorPoint = "BOTTOMRIGHT"; xMultiplier = -1; yMultiplier = 1
    end

    for i = 1, numDummies do
        local btn = groupDummyFrames[i]
        if not btn then
            local ok, frame = pcall(CreateFrame, "Button", nil, previewFrame, "RavenModernAuraButtonTemplate")
            if not (ok and frame) then
                frame = CreateFrame("Button", nil, previewFrame)
                Mixin(frame, RavenModernAuraButtonMixin)
                if frame.OnLoad then frame:OnLoad() end
            end
            btn = frame
            groupDummyFrames[i] = btn
        end

        btn:SetParent(previewFrame)
        if isBar then
            self:ConfigureAuraBar(btn, settings)
        else
            self:ConfigureAuraButton(btn, settings)
        end
        if btn.ClearDurationBar then
            pcall(btn.ClearDurationBar, btn)
        elseif btn.SetDurationBar then
            pcall(btn.SetDurationBar, btn, nil)
        end
        if btn.ClearDurationText then
            pcall(btn.ClearDurationText, btn)
        elseif btn.SetDurationText then
            pcall(btn.SetDurationText, btn, nil)
        end

        local col, row
        if isVertical then
            row = (i - 1) % aurasPerRow
            col = math.floor((i - 1) / aurasPerRow)
        else
            col = (i - 1) % aurasPerRow
            row = math.floor((i - 1) / aurasPerRow)
        end

        local xOffset = col * (elemWidth  + spacing)    * xMultiplier
        local yOffset = row * (elemHeight + rowSpacing) * yMultiplier

        btn:ClearAllPoints()
        btn:SetPoint(layoutAnchorPoint, previewFrame, layoutAnchorPoint, xOffset, yOffset)
        btn:SetSize(elemWidth, elemHeight)

        local sample = dataset[((i - 1) % #dataset) + 1]
        local duration = numDummies == 1 and 10 or 10 - 7 * (i - 1) / (numDummies - 1)
        local auraData = { name = "Test Aura", icon = "Interface\\AddOns\\Raven\\Art\\raven64.tga", count = sample.count, duration = duration }
        for _, bar in pairs({ btn.Bar, btn.MiniBar }) do
            bar.cdStart, bar.cdDuration = startTime, duration
            bar.__ravenNativeFill = false
        end
        local function updateDummy()
            local remaining = startTime + duration - GetTime()
            if remaining <= 0 then
                btn:SetScript("OnUpdate", nil)
                btn:Hide()
                btn:ClearAllPoints()
                if i == 1 then
                    finishPreview()
                end
                return
            end
            auraData.expiration = remaining
            self:SafeRenderDummy(btn, auraData, settings)
        end
        btn:SetScript("OnUpdate", updateDummy)
        updateDummy()
    end

    for i = numDummies + 1, #groupDummyFrames do
        if groupDummyFrames[i] then
            groupDummyFrames[i]:SetScript("OnUpdate", nil)
            groupDummyFrames[i]:Hide()
            groupDummyFrames[i]:ClearAllPoints()
        end
    end
    if container.__ravenPreviewAlpha == nil then
        container.__ravenPreviewAlpha = container:GetAlpha()
    end
    container:SetAlpha(0)
end

-- ---------------------------------------------------------------------------
-- Flow direction constants
-- ---------------------------------------------------------------------------

MOD.FlowDirection = {
    RIGHTDOWN = 1,
    RIGHTUP   = 2,
    LEFTDOWN  = 3,
    LEFTUP    = 4,
}

-- ---------------------------------------------------------------------------
-- Addon lifecycle
-- ---------------------------------------------------------------------------

-- Tie into LibDataBroker and LibDBIcon for minimap icon
function MOD:InitializeLDB()
    MOD.LibLDB = LibStub("LibDataBroker-1.1", true)
    if not MOD.LibLDB then return end

    MOD.ldb = MOD.LibLDB:NewDataObject("Raven", {
        type = "launcher",
        text = "Raven",
        icon = "Interface\\Addons\\Raven\\Art\\raven32",
        OnClick = function(_, button)
            if button == "RightButton" then
                MOD:ToggleBarGroupLocks()
            elseif button == "LeftButton" then
                MOD:OptionsPanel()
            end
        end,
        OnTooltipShow = function(tooltip)
            if not tooltip or not tooltip.AddLine then return end
            tooltip:AddLine(L["Raven"] or "Raven")
            tooltip:AddLine(L["Raven left click"] or "|cffffff00Left-click|r to open/close options menu")
            tooltip:AddLine(L["Raven right click"] or "|cffffff00Right-click|r to toggle locking all bar groups")
        end,
    })

    MOD.ldbi = LibStub("LibDBIcon-1.0", true)
    if MOD.ldbi and MOD.db and MOD.db.global and MOD.db.global.Minimap then
        MOD.ldbi:Register("Raven", MOD.ldb, MOD.db.global.Minimap)
    end
end

function MOD:OnInitialize()
    MOD:InitializeProfile()
    if MOD.db and MOD.db.profile then
        MOD.db.profile.SpellIDLists = nil
        MOD.db.profile.SpellLists = nil
        MOD.db.profile.SpellIDs = nil
    end
    if MOD.db and MOD.db.global then
        MOD.db.global.SpellListsResolved = MOD.db.global.SpellListsResolved or {}
        MOD:ResolveAllSpellLists()
    end
    MOD:InitializeLDB()
end

function MOD:OnEnable()
    --self:RegisterEvent("PLAYER_REGEN_DISABLED")
    self:RegisterEvent("LOADING_SCREEN_DISABLED")
    self:RegisterEvent("SPELL_UPDATE_COOLDOWN")
    self:RegisterEvent("SPELL_UPDATE_CHARGES")
    self:RegisterEvent("SPELLS_CHANGED")
    self:RegisterEvent("PLAYER_TARGET_CHANGED")
    self:RegisterEvent("UPDATE_MOUSEOVER_UNIT")
    self:RegisterEvent("PLAYER_FOCUS_CHANGED")
    self:RegisterEvent("UNIT_TARGET")
    self:ResolveAllSpellLists()
    self:InitializeBars()
    MOD:RegisterChatCommand("raven", function(input)
        input = input and input:trim():lower() or ""
        if input == "move" or input == "unlock" then
            MOD:LockBarGroups(false)
        elseif input == "lock" then
            MOD:LockBarGroups(true)
        elseif input == "toggle" then
            MOD:ToggleBarGroupLocks()
        elseif input == "test" then
            MOD:TestBarGroups()
        else
            MOD:OptionsPanel()
        end
    end)
    if BuffFrame then
        BuffFrame:HookScript("OnShow", function(f)
            if MOD.db and MOD.db.profile and MOD.db.profile.hideBlizz then safeHide(f) end
        end)
    end
    if DebuffFrame then
        DebuffFrame:HookScript("OnShow", function(f)
            if MOD.db and MOD.db.profile and MOD.db.profile.hideBlizz then safeHide(f) end
        end)
    end
    self:ApplyHideBlizzard()
end

-- Show or hide the Blizzard buff/debuff frames based on the hideBlizz profile flag.
function MOD:ApplyHideBlizzard()
    local shouldHide = self.db and self.db.profile and self.db.profile.hideBlizz
    if BuffFrame then
        if shouldHide then safeHide(BuffFrame) else pcall(BuffFrame.SetShown, BuffFrame, true) end
    end
    if DebuffFrame then
        if shouldHide then safeHide(DebuffFrame) else pcall(DebuffFrame.SetShown, DebuffFrame, true) end
    end
end

-- Show or hide all bar group containers based on the enabled profile flag.
function MOD:ApplyEnabledState()
    local isEnabled = not self.db or not self.db.profile or self.db.profile.enabled ~= false
    if isEnabled then
        self:UpdateContainers()
    else
        for name, container in pairs(self.containers) do
            self:HideDummyAuras(name)
            safeHide(container)
        end
        for _, anchor   in pairs(self.anchors)    do safeHide(anchor)    end
    end
end

function MOD:OnUnitAura(event, unit)
end

function MOD:LOADING_SCREEN_DISABLED()
    C_Timer.After(2, function()
        pcall(function() self:UpdateContainers() end)
    end)    
end

function MOD:SPELL_UPDATE_COOLDOWN(event)
    for _, container in pairs(self.containers) do
        for _, button in ipairs(container.cooldownButtons or {}) do
            button:UpdateCooldown(event == "SPELL_UPDATE_COOLDOWN")
        end
        if container.LayoutCooldownButtons then container:LayoutCooldownButtons() end
    end
end

MOD.SPELL_UPDATE_CHARGES = MOD.SPELL_UPDATE_COOLDOWN
MOD.SPELLS_CHANGED = MOD.SPELL_UPDATE_COOLDOWN

--function MOD:PLAYER_REGEN_DISABLED()
--    if self.isMoving then
--        self:SetMoveMode(false)
--    else
--        self:LockBarGroups(true)
--    end
--end

local function refreshContainersForUnit(self, unit)
    if not self.db or not self.db.profile or not self.db.profile.BarGroups or type(self.db.profile.BarGroups) ~= "table" then return end
    for name, bg in pairs(self.db.profile.BarGroups) do
        if type(bg) == "table" then
            local settings = buildGroupSettings(bg)
            if settings.enabled and settings.unit == unit then
                local container = self.containers and self.containers[name]
                if container then
                    if container.SetUnit then
                        pcall(container.SetUnit, container, unit)
                    end
                    if container.UpdateAllAuras then
                        pcall(container.UpdateAllAuras, container)
                    end
                end
            end
        end
    end
end

function MOD:PLAYER_FOCUS_CHANGED(event, unit)
    refreshContainersForUnit(self, "focus")
    refreshContainersForUnit(self, "focustarget")
end

-- Refresh groups whose unit is "mouseover" when the mouseover unit changes.
function MOD:UPDATE_MOUSEOVER_UNIT()
    refreshContainersForUnit(self, "mouseover")
end

-- Refresh groups whose unit is "target" when the player's target changes.
function MOD:PLAYER_TARGET_CHANGED()
    refreshContainersForUnit(self, "target")
    refreshContainersForUnit(self, "targettarget")
end

function MOD:UNIT_TARGET(event, unit)
    if(unit == 'focus') then
        refreshContainersForUnit(self, "focustarget")
    end
end

function MOD:OnProfileChanged(event, db, newProfile)
    if self.dummyFrames then
        for name, _ in pairs(self.dummyFrames) do
            self:HideDummyAuras(name)
        end
    end

    for name, container in pairs(self.containers) do
        if container then
            safeHide(container)
            container:ClearAllPoints()
            if container.ClearAuraGroups then
                pcall(container.ClearAuraGroups, container)
            elseif container.RemoveAuraGroup then
                pcall(container.RemoveAuraGroup, container, name)
            end
            if container.ClearItemEnchantments then
                pcall(container.ClearItemEnchantments, container)
            end
            for _, child in ipairs({ container:GetChildren() }) do
                if child.Hide then pcall(child.Hide, child) end
            end
        end
    end

    for name, anchor in pairs(self.anchors) do
        if anchor then
            safeHide(anchor)
            anchor:ClearAllPoints()
        end
    end

    self:UpdateContainers()

    if self.isMoving then
        self:ShowAnchors()
    end

    local acereg = LibStub("AceConfigRegistry-3.0", true)
    if acereg and acereg.NotifyChange then
        pcall(acereg.NotifyChange, acereg, "Raven")
    end
end

-- Check if the options panel is loaded, if not then get it loaded and ask it to toggle open/close status
function MOD:OptionsPanel()
	if not optionsLoaded then
		optionsLoaded = true
		local loaded, reason = C_AddOns.LoadAddOn(MOD_Options)

		if not loaded then
			print(L["Failed to load "] .. tostring(MOD_Options) .. ": " .. tostring(reason))
			optionsFailed = true
			optionsLoaded = false
		end
	end

	if not optionsFailed then
		if MOD.ToggleOptions then
			MOD:ToggleOptions()
		else
			print(L["Failed to load "] .. tostring(MOD_Options) .. ": ToggleOptions not defined")
			optionsFailed = true
		end
	end
end

-- If the options panel is loaded then update it so it reflects any changes made thru anchors, etc.
function MOD:UpdateOptionsPanel()
	if optionsLoaded and not optionsFailed and not IsMouseButtonDown("LeftButton") then
		MOD:UpdateOptions()
		MOD.updateOptions = false
	end
end

-- ---------------------------------------------------------------------------
-- Bar group management and lifecycle (Classic compatibility interface)
-- ---------------------------------------------------------------------------

function MOD:ForceUpdate()
    self:UpdateContainers()
end

function MOD:InitializeBars()
    if not self.db or not self.db.profile or not self.db.profile.BarGroups then return end
    if self.db.profile.enabled == false then return end
    for _, bg in pairs(self.db.profile.BarGroups) do
        if bg and type(bg) == "table" then
            if MOD.db and MOD.db.global and MOD.db.global.Defaults then
                for n, k in pairs(MOD.db.global.Defaults) do
                    if bg[n] == nil then
                        if type(k) == "table" and k.r then
                            bg[n] = MOD.CopyColor(k)
                        else
                            bg[n] = k
                        end
                    end
                end
            end
            if MOD.BarGroupTemplate then
                for n, k in pairs(MOD.BarGroupTemplate) do
                    if bg[n] == nil then
                        bg[n] = k
                    end
                end
            end
        end
    end
    self:UpdateContainers()
end

function MOD:UpdateAllBarGroups(groupName)
    if not self.db or not self.db.profile or not self.db.profile.BarGroups then return end
    for _, bg in pairs(self.db.profile.BarGroups) do
        if bg and type(bg) == "table" and MOD.BarGroupTemplate then
            for n, k in pairs(MOD.BarGroupTemplate) do
                if bg[n] == nil then
                    bg[n] = k
                end
            end
        end
    end
    self:UpdateContainers(groupName)
end

function MOD:UpdateBarGroup(bp)
    if bp and bp.name then
        self:UpdateContainers(bp.name)
    else
        self:UpdateContainers()
    end
end

function MOD:InitializeBarGroup(bp, offsetX, offsetY)
    if bp and bp.name then
        if MOD.BarGroupTemplate then
            for n, k in pairs(MOD.BarGroupTemplate) do
                if bp[n] == nil then
                    bp[n] = k
                end
            end
        end
        self:UpdateContainers(bp.name)
    end
end

function MOD:InitializeBarGroupSettings(bp)
    if bp and bp.name then
        self:UpdateContainers(bp.name)
    end
end

function MOD:ReleaseBarGroup(bp)
    if bp and bp.name then
        local name = bp.name
        self:HideDummyAuras(name)
        if self.containers and self.containers[name] then
            local container = self.containers[name]
            safeHide(container)
            container:ClearAllPoints()
            self.containers[name] = nil
        end
        if self.anchors and self.anchors[name] then
            local anchor = self.anchors[name]
            safeHide(anchor)
            anchor:ClearAllPoints()
            self.anchors[name] = nil
        end
    end
end

function MOD:LockBarGroups(lock)
    if not self.db or not self.db.profile or not self.db.profile.BarGroups then return end
    for _, bp in pairs(self.db.profile.BarGroups) do
        if bp and type(bp) == "table" and (bp.enabled ~= false and bp.enabled ~= 0) then
            bp.locked = lock
        end
    end
    self.isMoving = not lock
    self:UpdateContainers()
    local acereg = LibStub("AceConfigRegistry-3.0", true)
    if acereg and acereg.NotifyChange then
        pcall(acereg.NotifyChange, acereg, "Raven")
    end
end

function MOD:ToggleBarGroupLocks()
    local anyLocked = false
    if self.db and self.db.profile and self.db.profile.BarGroups then
        for _, bp in pairs(self.db.profile.BarGroups) do
            if bp and type(bp) == "table" and (bp.enabled ~= false and bp.enabled ~= 0) and bp.locked then
                anyLocked = true
                break
            end
        end
    end
    self:LockBarGroups(not anyLocked)
end

function MOD:TestBarGroup(bp)
    if bp and type(bp) == "table" then
        bp.showDummyAuras = not bp.showDummyAuras
        self:UpdateBarGroup(bp)
    end
end

function MOD:TestBarGroups()
    if not self.db or not self.db.profile or not self.db.profile.BarGroups then return end
    local anyTesting = false
    for _, bp in pairs(self.db.profile.BarGroups) do
        if bp and type(bp) == "table" and bp.showDummyAuras then
            anyTesting = true
            break
        end
    end
    for _, bp in pairs(self.db.profile.BarGroups) do
        if bp and type(bp) == "table" and (bp.enabled ~= false and bp.enabled ~= 0) then
            bp.showDummyAuras = not anyTesting
        end
    end
    self:UpdateContainers()
end

function MOD:UpdatePositions()
    if not self.db or not self.db.profile or not self.db.profile.BarGroups then return end
    for name, _ in pairs(self.db.profile.BarGroups) do
        self:UpdateAnchorPosition(name)
    end
end

function MOD:SetBarGroupPosition(bp)
    if bp and bp.name then
        self:UpdateAnchorPosition(bp.name)
    end
end

function MOD:InitializeFilterList(bp, listType)
    if bp and bp.name then
        self:UpdateContainers(bp.name)
    end
end

function MOD:RefreshCustomBars()
    self:UpdateContainers()
end

function MOD:CheckAnchorParents(bp)
end

function MOD:LoadBarGroupSettings(bp)
    if bp and bp.name then
        self:UpdateContainers(bp.name)
    end
end

function MOD:SaveBarGroupSettings(bp)
    if bp and bp.name then
        self:UpdateContainers(bp.name)
    end
end

-- ---------------------------------------------------------------------------
-- Container management
-- ---------------------------------------------------------------------------

function MOD:CreateAuraContainer(name)
    local container = CreateFrame("AuraContainer", nil, UIParent, "CustomAuraContainerTemplate")
    container.groupName = name
    container.buttons   = {}
    return container
end

function MOD:RecreateContainer(name, filter, maxCount)
    local oldContainer = self.containers[name]
    if oldContainer then
        safeHide(oldContainer)
        oldContainer:ClearAllPoints()
        local cleared = not oldContainer.AddAuraGroup
        if oldContainer.ClearAuraGroups then
            cleared = pcall(oldContainer.ClearAuraGroups, oldContainer)
        elseif oldContainer.RemoveAuraGroup then
            pcall(oldContainer.RemoveAuraGroup, oldContainer, name)
        end
        if oldContainer.ClearItemEnchantments then
            cleared = pcall(oldContainer.ClearItemEnchantments, oldContainer) and cleared
        elseif oldContainer.AddItemEnchantment then
            cleared = false
        end
        if cleared and (not oldContainer.AddAuraFilter or
            (oldContainer.__ravenFilter == filter and oldContainer.__ravenMaxCount == maxCount)) then
            return oldContainer
        end
        for _, child in ipairs({ oldContainer:GetChildren() }) do
            if child.Hide then pcall(child.Hide, child) end
        end
    end
    local container = self:CreateAuraContainer(name)
    self.containers[name] = container
    return container
end

function MOD:Debug(a, ...)
    if type(a) == "table" then
        for k, v in pairs(a) do
            print(tostring(k) .. " = " .. tostring(v))
        end
    else
        local s    = tostring(a)
        local parm = { ... }
        for i = 1, #parm do
            s = s .. " " .. tostring(parm[i])
        end
        print(s)
    end
end

-- ---------------------------------------------------------------------------
-- Button / bar configuration
-- ---------------------------------------------------------------------------

local backgroundColorSelect

local function ConfigureCountText(auraButton, icon, settings, iconVisible)
    if not auraButton.CountText then
        local countText = auraButton:CreateFontString(nil, "OVERLAY", "GameFontHighlightOutline")
        auraButton.CountText = countText
    end
    local countText = auraButton.CountText
    local align = (settings and settings.iconAlign) or "CENTER"
    if icon then
        local inset = (settings and settings.iconInset) or 0
        local offset = (settings and settings.iconOffset) or 0
        local anchor = align == "LEFT" and "BOTTOMLEFT" or align == "RIGHT" and "BOTTOMRIGHT" or "BOTTOM"
        local horizontalInset = align == "RIGHT" and -inset or inset
        countText:ClearAllPoints()
        countText:SetPoint(anchor, icon, anchor, horizontalInset, offset)
    end
    countText:SetJustifyH(align)
    countText:SetJustifyV("BOTTOM")
    local media = LibStub("LibSharedMedia-3.0", true)
    local fontFile = media and settings and settings.iconFont and media:Fetch("font", settings.iconFont)
    if not fontFile or fontFile == "" then
        fontFile = select(1, countText:GetFont()) or "Fonts\\FRIZQT__.TTF"
    end
    local flags = (settings and settings.iconThick and "THICKOUTLINE")
        or (settings and settings.iconOutline and "OUTLINE")
        or (settings and settings.iconMono and "MONOCHROME") or ""
    countText:SetFont(fontFile, (settings and settings.iconFSize) or 10, flags)
    if auraButton.SetApplicationCount then
        pcall(auraButton.SetApplicationCount, auraButton, countText, {})
    elseif auraButton.SetApplicationsText then
        pcall(auraButton.SetApplicationsText, auraButton, countText)
    elseif auraButton.SetCountText then
        pcall(auraButton.SetCountText, auraButton, countText)
    end
    local showCount = iconVisible and (not settings or settings.showCount ~= false)
    countText:SetAlpha(showCount and (settings and settings.iconAlpha or 1) or 0)
    countText:Show()
end

local function ConfigureBarTextures(bar, settings)
    local button = bar:GetParent()
    if bar.__ravenDispelTexture and button.RemoveDispelTypeTexture then
        button:RemoveDispelTypeTexture(bar.__ravenDispelTexture)
        bar.__ravenDispelTexture = nil
    end
    local media = LibStub("LibSharedMedia-3.0", true)
    local barTexture = (media and settings and settings.texture and media:Fetch("statusbar", settings.texture)) or "Interface\\TargetingFrame\\UI-StatusBar"
    local bgTexture = (media and settings and settings.bgtexture and media:Fetch("statusbar", settings.bgtexture)) or barTexture

    bar:SetStatusBarTexture(barTexture)
    local barTex = bar:GetStatusBarTexture()
    if barTex then
        barTex:SetHorizTile(false)
    end
    if not bar.bg then
        local bg = bar:CreateTexture(nil, "BACKGROUND")
        bg:SetAllPoints(bar)
        bar.bg = bg
    end
    bar.bg:SetTexture(bgTexture)
    local color = settings and (settings.bgColor or (settings.filter == "HARMFUL" and settings.debuffColor or settings.buffColor))
    local r, g, b = 0.5, 0.5, 0.5
    if color then r, g, b = color.r, color.g, color.b end
    local saturation = math.max(-1, math.min(1, settings and settings.bgSaturation or 0))
    local brightness = math.max(-1, math.min(1, settings and settings.bgBrightness or 0)) / 2
    if saturation ~= 0 or brightness ~= 0 then
        backgroundColorSelect = backgroundColorSelect or CreateFrame("ColorSelect")
        backgroundColorSelect:SetColorRGB(r, g, b)
        local h, s, v = backgroundColorSelect:GetColorHSV()
        s = saturation < 0 and s * (1 + saturation) or s + (1 - s) * saturation
        v = brightness < 0 and v * (1 + brightness) or v + (1 - v) * brightness
        backgroundColorSelect:SetColorHSV(h, s, v)
        r, g, b = backgroundColorSelect:GetColorRGB()
    end
    bar.bg:SetVertexColor(r, g, b, settings and settings.bgAlpha or 0.65)

    local isHarmful = settings and settings.filter == "HARMFUL"
    local colorCurve
    if settings then
        if isHarmful then colorCurve = settings.dispelColorCurve
        else colorCurve = settings.buffColorCurve end
    end
    if settings and settings.isItemEnchantment and settings.buffColor then
        local color = settings.buffColor
        bar:SetStatusBarColor(color.r, color.g, color.b, settings.fgAlpha or 1)
    end
    if barTex and colorCurve and not settings.isItemEnchantment
        and button.AddDispelTypeTexture and button.RemoveDispelTypeTexture
        and Enum and Enum.CustomAuraButtonDispelTypeTextureStyle then
        bar:SetStatusBarColor(1, 1, 1)
        local ok = pcall(button.AddDispelTypeTexture, button, barTex, {
            showAlways = not isHarmful,
            showWithoutDispelType = true,
            style = Enum.CustomAuraButtonDispelTypeTextureStyle.PreserveAsset,
            customDispelColorCurve = colorCurve,
        })
        if ok then bar.__ravenDispelTexture = barTex end
    end
end

local function GetConfigurableAuraIcon(auraButton)
    local icon = auraButton.Icon or auraButton.icon
    if not icon and auraButton.GetIcon then
        local ok, result = pcall(auraButton.GetIcon, auraButton)
        if not ok then return nil, false end
        icon = result
    end
    if icon and icon.IsForbidden and icon:IsForbidden() then return nil, false end
    return icon, true
end

local function ConfigureDispelOverlay(auraButton, settings)
    local overlay = auraButton.__ravenDispelOverlay
    if settings and settings.isItemEnchantment then
        if overlay then
            if auraButton.RemoveDispelTypeTexture then
                if auraButton.__ravenDispelIconRegistered then
                    auraButton:RemoveDispelTypeTexture(auraButton.__ravenDispelIcon)
                    auraButton.__ravenDispelIconRegistered = nil
                end
                if auraButton.__ravenDispelBorderRegistered then
                    auraButton:RemoveDispelTypeTexture(auraButton.__ravenDispelBorder)
                    auraButton.__ravenDispelBorderRegistered = nil
                end
            end
            overlay:Hide()
        end
        return nil, nil
    end
    if not overlay and auraButton.AddDispelTypeTexture and Enum and Enum.CustomAuraButtonDispelTypeTextureStyle then
        overlay = CreateFrame("Frame", nil, auraButton)
        overlay:SetAllPoints(auraButton)
        auraButton.__ravenDispelOverlay = overlay
        local border = overlay:CreateTexture(nil, "OVERLAY", nil, 1)
        local dispelIcon = overlay:CreateTexture(nil, "OVERLAY", nil, 2)
        auraButton.__ravenDispelBorder = border
        auraButton.__ravenDispelIcon = dispelIcon
        border:Hide()
    end
    if overlay then
        if not auraButton.__ravenDispelIconRegistered then
            auraButton:AddDispelTypeTexture(auraButton.__ravenDispelIcon, {
                style = Enum.CustomAuraButtonDispelTypeTextureStyle.Icon,
                showWhenHarmful = true,
                showWhenHelpful = true,
            })
            auraButton.__ravenDispelIconRegistered = true
        end
        local border = auraButton.__ravenDispelBorder
        if not settings or settings.showIcon ~= false then
            if not auraButton.__ravenDispelBorderRegistered then
                auraButton:AddDispelTypeTexture(border, {
                    style = Enum.CustomAuraButtonDispelTypeTextureStyle.Border,
                    showWhenHarmful = true,
                    showWhenHelpful = true,
                })
                auraButton.__ravenDispelBorderRegistered = true
            end
        elseif auraButton.__ravenDispelBorderRegistered and auraButton.RemoveDispelTypeTexture then
            auraButton:RemoveDispelTypeTexture(border)
            auraButton.__ravenDispelBorderRegistered = nil
            border:Hide()
        end
        if settings and settings.showDispelIcon == true then overlay:Show() else overlay:Hide() end
    end
    return auraButton.__ravenDispelBorder, auraButton.__ravenDispelIcon
end

function MOD:ConfigureAuraBar(auraButton, settings)
    if not auraButton or (auraButton.IsForbidden and auraButton:IsForbidden()) or auraButton.__ravenConfiguring then return end
    if auraButton.CountText and auraButton.CountText.IsForbidden and auraButton.CountText:IsForbidden() then return end
    local icon, canConfigure = GetConfigurableAuraIcon(auraButton)
    if not canConfigure then return end
    auraButton.__ravenConfiguring = true

    local barWidth          = (settings and settings.barWidth)  or 160
    local barHeight         = (settings and settings.barHeight) or 20
    local iconSize          = (settings and settings.iconSize)  or 40
    local iconInset         = (settings and settings.iconOffsetX) or 0
    local iconOffset        = (settings and settings.iconOffsetY) or 0
    local showDuration      = not settings or settings.showDuration ~= false
    local fontSize          = (settings and settings.fontSize)  or 12
    local showCooldownClock = not settings or settings.showCooldownClock ~= false
    local barIconPosition   = string.upper((settings and settings.barIconPosition) or "LEFT")
    if settings and settings.showIcon == false then barIconPosition = "NONE" end

    pcall(auraButton.SetSize, auraButton, barWidth, barHeight)
    auraButton.__ravenIsBar    = true
    auraButton.__ravenSettings = settings
    auraButton.__ravenSize     = iconSize

    if not icon then
        icon = auraButton:CreateTexture(nil, "BACKGROUND")
        auraButton.Icon = icon
    end

    if icon then
        icon:ClearAllPoints()
        pcall(icon.SetSize, icon, iconSize, iconSize)
        if barIconPosition == "NONE" then
            local point = (settings and settings.dispelIconAnchor) or "TOPLEFT"
            icon:SetPoint(point, auraButton, point, 0, 0)
            icon:Hide()
        else
            if barIconPosition == "RIGHT" then
                icon:SetPoint("BOTTOMRIGHT", auraButton, "BOTTOMRIGHT", iconInset - 2, iconOffset)
            else
                icon:SetPoint("BOTTOMLEFT", auraButton, "BOTTOMLEFT", iconInset + 2, iconOffset)
            end
            icon:Show()
        end
    end

    local border, dispelIcon = ConfigureDispelOverlay(auraButton, settings)
    if border then
        border:ClearAllPoints()
        border:SetPoint("CENTER", icon, "CENTER")
        border:SetSize(iconSize * 1.25, iconSize * 1.25)
        border:SetAlpha(0)
    end
    if dispelIcon then
        dispelIcon:ClearAllPoints()
        local dispelSize = iconSize * ((settings and settings.dispelIconSize) or 50) / 100
        dispelIcon:SetSize(dispelSize, dispelSize)
        local point = (settings and settings.dispelIconAnchor) or "TOPLEFT"
        dispelIcon:SetPoint(point, icon, point, (settings and settings.dispelIconOffsetX) or -2, (settings and settings.dispelIconOffsetY) or 2)
    end

    if auraButton.SetIcon and icon then
        pcall(auraButton.SetIcon, auraButton, icon)
    end

    local cd = auraButton.Cooldown or auraButton.cooldown
    if not cd then
        cd = CreateFrame("Cooldown", nil, auraButton, "CooldownFrameTemplate")
        auraButton.Cooldown = cd
    end
    cd:ClearAllPoints()
    if barIconPosition ~= "NONE" and icon then
        cd:SetAllPoints(icon)
    end
    cd:EnableMouse(false)
    if cd.EnableMouseMotion then
        cd:EnableMouseMotion(false)
    end
    cd:SetHideCountdownNumbers(true)
    cd:SetDrawBling(false)

    if not auraButton.Bar then
        local bar = CreateFrame("StatusBar", nil, auraButton, "RavenModernAuraBarTemplate")
        Mixin(bar, RavenModernAuraBarMixin)
        if bar.OnLoad then
            bar:OnLoad()
        end
        auraButton.Bar = bar
        auraButton.Bar.__ravenNeedsTicker = true
    end
    local bar = auraButton.Bar

    if not auraButton.__ravenUpdateAuraHooked and auraButton.UpdateAura then
        auraButton.__ravenUpdateAuraHooked = true
        hooksecurefunc(auraButton, "UpdateAura", function(btn, auraData)
            local b = btn.Bar
            if not b or not auraData then return end

            if b.NameText then
                local name = type(auraData.name) == "string" and auraData.name ~= "" and auraData.name
                if name then
                    b.NameText:SetText(name)
                end
            end

            local container = btn:GetParent()
            local unit = (container and container.unit) or "player"
            pcall(function()
                if not auraData.auraInstanceID then return end
                local cleanData = C_UnitAuras.GetAuraDataByAuraInstanceID(unit, auraData.auraInstanceID)
                if cleanData and type(cleanData.duration) == "number" and cleanData.duration > 0 then
                    b.cdDuration = cleanData.duration
                    b.cdStart    = cleanData.expirationTime - cleanData.duration
                end
            end)
        end)
    end
    bar.settings = settings
    ConfigureBarTextures(bar, settings)

    if not cd.__ravenHooked then
        cd.__ravenHooked = true
        hooksecurefunc(cd, "SetCooldown", function(self, start, duration, modRate)
            local b = auraButton.Bar
            if b then
                b.cdStart    = start
                b.cdDuration = duration
                RavenModernAuraBarMixin.OnUpdate(b, 0)
            end
        end)
        if cd.SetCooldownUNIX then
            hooksecurefunc(cd, "SetCooldownUNIX", function(self, start, duration, modRate)
                local b = auraButton.Bar
                if b then
                    b.cdStart    = start
                    b.cdDuration = duration
                    RavenModernAuraBarMixin.OnUpdate(b, 0)
                end
            end)
        end
        if cd.SetCooldownDuration then
            hooksecurefunc(cd, "SetCooldownDuration", function(self, duration, modRate)
                local b = auraButton.Bar
                if b then
                    b.cdStart    = GetTime()
                    b.cdDuration = duration
                    RavenModernAuraBarMixin.OnUpdate(b, 0)
                end
            end)
        end
        if cd.SetCooldownFromExpirationTime then
            hooksecurefunc(cd, "SetCooldownFromExpirationTime", function(self, expirationTime, duration, modRate)
                local b = auraButton.Bar
                if b then
                    b.cdDuration = duration
                    b.cdStart    = (expirationTime and duration) and (expirationTime - duration) or GetTime()
                    RavenModernAuraBarMixin.OnUpdate(b, 0)
                end
            end)
        end
        if cd.Clear then
            hooksecurefunc(cd, "Clear", function(self)
                local b = auraButton.Bar
                if b then
                    b.cdStart    = 0
                    b.cdDuration = 0
                    b:SetMinMaxValues(0, 1)
                    b:SetValue(1)
                end
            end)
        end
    end

    if barIconPosition == "NONE" then
        cd:SetDrawSwipe(false)
        cd:SetDrawEdge(false)
        cd:Show()
    elseif showCooldownClock then
        cd:SetDrawSwipe(true)
        cd:SetDrawEdge(true)
        cd:Show()
    else
        cd:SetDrawSwipe(false)
        cd:SetDrawEdge(false)
        cd:Show()
    end

    if auraButton.SetDurationCooldown then
        pcall(auraButton.SetDurationCooldown, auraButton, cd)
    end

    if auraButton.SetApplicationBar and auraButton.Bar then
        pcall(auraButton.SetApplicationBar, auraButton, auraButton.Bar)
    end

    local borderKeys = {
        "DebuffBorder", "debuffBorder",
        "TempEnchantBorder", "tempEnchantBorder",
        "Symbol", "symbol",
        "Stealable", "stealable",
        "IconBorder", "iconBorder",
        "BorderFrame", "BorderTexture",
        "Overlay", "overlay"
    }
    for _, key in ipairs(borderKeys) do
        local b = auraButton[key]
        if b and b ~= icon then
            b:ClearAllPoints()
            if barIconPosition == "NONE" then
                b:Hide()
            else
                b:SetAllPoints(icon)
                if b.SetSize then
                    pcall(b.SetSize, b, iconSize, iconSize)
                end
            end
        end
    end

    ConfigureCountText(auraButton, icon, settings, barIconPosition ~= "NONE")

    bar:ClearAllPoints()
    if barIconPosition == "NONE" then
        bar:SetAllPoints(auraButton)
        pcall(bar.SetSize, bar, barWidth, barHeight)
    elseif barIconPosition == "RIGHT" then
        bar:SetPoint("LEFT",   auraButton, "LEFT",   0,  0)
        bar:SetPoint("RIGHT",  auraButton, "RIGHT", -iconSize - 2,  0)
        bar:SetPoint("TOP",    auraButton, "TOP",    0,  0)
        bar:SetPoint("BOTTOM", auraButton, "BOTTOM", 0,  0)
        pcall(bar.SetSize, bar, math.max(10, barWidth - iconSize - 2), barHeight)
    else
        bar:SetPoint("LEFT",   auraButton, "LEFT",   iconSize + 2,  0)
        bar:SetPoint("RIGHT",  auraButton, "RIGHT",  0,  0)
        bar:SetPoint("TOP",    auraButton, "TOP",    0,  0)
        bar:SetPoint("BOTTOM", auraButton, "BOTTOM", 0,  0)
        pcall(bar.SetSize, bar, math.max(10, barWidth - iconSize - 2), barHeight)
    end
    local showBar = not settings or settings.showBar ~= false
    if showBar then
        bar:Show()
    else
        bar:Hide()
        if auraButton.SetDurationBar then
            pcall(auraButton.SetDurationBar, auraButton, nil)
        end
    end

    if bar.SetReverseFill then
        pcall(bar.SetReverseFill, bar, settings and settings.bars == "l2r" or false)
    end

    if auraButton.SetDurationBar then
        local timerDirection = (settings and settings.fillBars)
            and ((Enum and Enum.StatusBarTimerDirection and Enum.StatusBarTimerDirection.ElapsedTime) or 0)
            or ((Enum and Enum.StatusBarTimerDirection and Enum.StatusBarTimerDirection.RemainingTime) or 1)
        local barOptions = {
            direction     = timerDirection,
            interpolation = (Enum.StatusBarInterpolation and Enum.StatusBarInterpolation.Immediate)       or 0,
        }
        local ok = pcall(auraButton.SetDurationBar, auraButton, bar, barOptions)
        bar.__ravenNativeFill = ok
    end

    if bar.TimeText then
        if showDuration then
            local timeFontFile = (media and settings and settings.timeFont and media:Fetch("font", settings.timeFont))
            if not timeFontFile or timeFontFile == "" then
                timeFontFile = select(1, bar.TimeText:GetFont()) or "Fonts\\FRIZQT__.TTF"
            end
            local timeFontSize = (settings and settings.timeFSize) or fontSize
            local timeOutline = (settings and settings.timeThick and "THICKOUTLINE")
                or (settings and settings.timeOutline and "OUTLINE")
                or (settings and settings.timeMono and "MONOCHROME") or ""
            bar.TimeText:SetFont(timeFontFile, timeFontSize, timeOutline)

            local timeAlign  = (settings and settings.timeAlign) or "normal"
            local timeOffset = tonumber(settings and settings.timeOffset) or 0
            local timeInset  = tonumber(settings and settings.timeInset)  or 0
            local timeIcon   = (settings and settings.timeIcon == true)

            bar.TimeText:ClearAllPoints()
            if timeIcon and icon and barIconPosition ~= "NONE" then
                bar.TimeText:SetJustifyH(timeAlign == "normal" and "CENTER" or timeAlign)
                bar.TimeText:SetPoint("CENTER", icon, "CENTER", timeInset, timeOffset)
            else
                if timeAlign == "left" or timeAlign == "LEFT" then
                    bar.TimeText:SetJustifyH("LEFT")
                    bar.TimeText:SetPoint("LEFT", bar, "LEFT", 4 + timeInset, timeOffset)
                elseif timeAlign == "center" or timeAlign == "CENTER" then
                    bar.TimeText:SetJustifyH("CENTER")
                    bar.TimeText:SetPoint("CENTER", bar, "CENTER", timeInset, timeOffset)
                else
                    bar.TimeText:SetJustifyH("RIGHT")
                    bar.TimeText:SetPoint("RIGHT", bar, "RIGHT", -4 - timeInset, timeOffset)
                end
            end

            if settings and settings.timeColor then
                local c = settings.timeColor
                local alpha = settings.timeAlpha or c.a or 1
                bar.TimeText:SetTextColor(c.r or 1, c.g or 1, c.b or 1, alpha)
            end

            bar.TimeText:Show()
            if auraButton.SetDurationText then
                pcall(auraButton.SetDurationText, auraButton, bar.TimeText)
            end
        else
            bar.TimeText:Hide()
            bar.TimeText:SetText("")
            if auraButton.ClearDurationText then
                pcall(auraButton.ClearDurationText, auraButton)
            elseif auraButton.SetDurationText then
                pcall(auraButton.SetDurationText, auraButton, nil)
            end
        end
    end

    -- Spell name label above the bar fill texture.
    local showLabel = not settings or settings.showLabel ~= false
    if showLabel then
        if not auraButton.RavenNameText then
            auraButton.RavenNameText = bar:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        end
        local nameLabel = auraButton.RavenNameText
        local labelFontFile = (media and settings and settings.labelFont and media:Fetch("font", settings.labelFont))
        if not labelFontFile or labelFontFile == "" then
            labelFontFile = select(1, nameLabel:GetFont()) or "Fonts\\FRIZQT__.TTF"
        end
        local labelFontSize = (settings and settings.labelFSize) or fontSize
        local labelOutline = (settings and settings.labelThick and "THICKOUTLINE")
            or (settings and settings.labelOutline and "OUTLINE")
            or (settings and settings.labelMono and "MONOCHROME") or "OUTLINE"
        nameLabel:SetFont(labelFontFile, labelFontSize, labelOutline)

        if nameLabel.SetWordWrap then
            nameLabel:SetWordWrap(settings and settings.labelWrap == true)
        end

        local labelAlign  = (settings and settings.labelAlign) or "MIDDLE"
        local labelCenter = (settings and (settings.labelCenter or labelAlign == "CENTER" or labelAlign == "center"))
        local labelOffset = tonumber(settings and settings.labelOffset) or 0
        local labelInset  = tonumber(settings and settings.labelInset)  or 0
        local isTimeOnBar = showDuration and bar.TimeText and (barIconPosition == "NONE" or not (settings and settings.timeIcon))
        local timeAlign   = (settings and settings.timeAlign) or "normal"

        nameLabel:ClearAllPoints()
        if labelCenter then
            nameLabel:SetJustifyH("CENTER")
            if labelAlign == "TOP" or labelAlign == "top" then
                nameLabel:SetPoint("TOP", bar, "TOP", labelInset, labelOffset)
                nameLabel:SetPoint("LEFT", bar, "LEFT", 4, 0)
                nameLabel:SetPoint("RIGHT", bar, "RIGHT", -4, 0)
                nameLabel:SetJustifyV("TOP")
            elseif labelAlign == "BOTTOM" or labelAlign == "bottom" then
                nameLabel:SetPoint("BOTTOM", bar, "BOTTOM", labelInset, labelOffset)
                nameLabel:SetPoint("LEFT", bar, "LEFT", 4, 0)
                nameLabel:SetPoint("RIGHT", bar, "RIGHT", -4, 0)
                nameLabel:SetJustifyV("BOTTOM")
            else
                nameLabel:SetPoint("CENTER", bar, "CENTER", labelInset, labelOffset)
                nameLabel:SetPoint("TOP", bar, "TOP", 0, labelOffset)
                nameLabel:SetPoint("BOTTOM", bar, "BOTTOM", 0, labelOffset)
                nameLabel:SetPoint("LEFT", bar, "LEFT", 4, 0)
                nameLabel:SetPoint("RIGHT", bar, "RIGHT", -4, 0)
                nameLabel:SetJustifyV("MIDDLE")
            end
        elseif labelAlign == "RIGHT" or labelAlign == "right" then
            nameLabel:SetJustifyH("RIGHT")
            nameLabel:SetPoint("RIGHT", bar, "RIGHT", -4 - labelInset, labelOffset)
            if isTimeOnBar and (timeAlign == "left" or timeAlign == "LEFT") then
                nameLabel:SetPoint("LEFT", bar.TimeText, "RIGHT", 4, 0)
            else
                nameLabel:SetPoint("LEFT", bar, "LEFT", 4, 0)
            end
            if labelAlign == "TOP" or labelAlign == "top" then
                nameLabel:SetPoint("TOP", bar, "TOP", 0, labelOffset)
                nameLabel:SetJustifyV("TOP")
            elseif labelAlign == "BOTTOM" or labelAlign == "bottom" then
                nameLabel:SetPoint("BOTTOM", bar, "BOTTOM", 0, labelOffset)
                nameLabel:SetJustifyV("BOTTOM")
            else
                nameLabel:SetPoint("TOP", bar, "TOP", 0, labelOffset)
                nameLabel:SetPoint("BOTTOM", bar, "BOTTOM", 0, labelOffset)
                nameLabel:SetJustifyV("MIDDLE")
            end
        else
            nameLabel:SetJustifyH("LEFT")
            nameLabel:SetPoint("LEFT", bar, "LEFT", 4 + labelInset, labelOffset)
            if isTimeOnBar and (timeAlign ~= "left" and timeAlign ~= "LEFT") then
                nameLabel:SetPoint("RIGHT", bar.TimeText, "LEFT", -4, 0)
            else
                nameLabel:SetPoint("RIGHT", bar, "RIGHT", -4, 0)
            end
            if labelAlign == "TOP" or labelAlign == "top" then
                nameLabel:SetPoint("TOP", bar, "TOP", 0, labelOffset)
                nameLabel:SetJustifyV("TOP")
            elseif labelAlign == "BOTTOM" or labelAlign == "bottom" then
                nameLabel:SetPoint("BOTTOM", bar, "BOTTOM", 0, labelOffset)
                nameLabel:SetJustifyV("BOTTOM")
            else
                nameLabel:SetPoint("TOP", bar, "TOP", 0, labelOffset)
                nameLabel:SetPoint("BOTTOM", bar, "BOTTOM", 0, labelOffset)
                nameLabel:SetJustifyV("MIDDLE")
            end
        end

        if settings and settings.labelColor then
            local c = settings.labelColor
            local alpha = settings.labelAlpha or c.a or 1
            nameLabel:SetTextColor(c.r or 1, c.g or 1, c.b or 1, alpha)
        end

        nameLabel:Show()
        if auraButton.SetSpellName then
            pcall(auraButton.SetSpellName, auraButton, nameLabel)
        elseif auraButton.SetNameText then
            pcall(auraButton.SetNameText, auraButton, nameLabel)
        elseif auraButton.SetAuraName then
            pcall(auraButton.SetAuraName, auraButton, nameLabel)
        end
    else
        if auraButton.RavenNameText then
            auraButton.RavenNameText:Hide()
            auraButton.RavenNameText:SetText("")
        end
        if auraButton.ClearSpellName then
            pcall(auraButton.ClearSpellName, auraButton)
        elseif auraButton.SetSpellName then
            pcall(auraButton.SetSpellName, auraButton, nil)
        end
    end
    if bar.NameText then bar.NameText:Hide() end

    if auraButton.DurationText and auraButton.DurationText ~= bar.TimeText then
        auraButton.DurationText:Hide()
        auraButton.DurationText:SetText("")
    end

    auraButton.__ravenConfiguring = false
end

function MOD:ConfigureAuraButton(auraButton, sizeOrSettings, maybeSettings)
    if not auraButton or (auraButton.IsForbidden and auraButton:IsForbidden()) or auraButton.__ravenConfiguring then return end
    if auraButton.CountText and auraButton.CountText.IsForbidden and auraButton.CountText:IsForbidden() then return end
    local icon, canConfigure = GetConfigurableAuraIcon(auraButton)
    if not canConfigure then return end
    auraButton.__ravenConfiguring = true

    local size, settings
    if type(sizeOrSettings) == "table" then
        settings = sizeOrSettings
        size     = settings.iconSize or 40
    else
        size     = sizeOrSettings or 40
        settings = maybeSettings or auraButton.__ravenSettings or {}
    end

    local showDuration      = not settings or settings.showDuration ~= false
    local fontSize          = (settings and settings.fontSize) or 12
    local showCooldownClock = not settings or settings.showCooldownClock ~= false

    local showMiniBar = (settings and settings.showMiniBar) and not (settings and settings.showAsBars)
    local miniBarPos  = string.upper((settings and settings.miniBarPosition) or "BELOW")
    local miniBarGap  = tonumber(settings and settings.miniBarGap) or 2
    local miniBarH    = tonumber(settings and (settings.miniBarHeight or (settings.barHeight and settings.barHeight > 0 and settings.barHeight <= 40 and settings.barHeight))) or 8
    local totalHeight = showMiniBar and (size + miniBarGap + miniBarH) or size

    auraButton.__ravenIsBar    = false
    auraButton.__ravenSettings = settings
    auraButton.__ravenSize     = size
    pcall(auraButton.SetSize, auraButton, size, totalHeight)

    if auraButton.Bar then
        auraButton.Bar:Hide()
    end
    if auraButton.CountText then
        auraButton.CountText:Hide()
    end

    if not icon then
        icon = auraButton:CreateTexture(nil, "BACKGROUND")
        auraButton.Icon = icon
    end

    if icon then
        icon:ClearAllPoints()
        icon:Show()
        if showMiniBar then
            pcall(icon.SetSize, icon, size, size)
            if miniBarPos == "ABOVE" then
                icon:SetPoint("BOTTOM", auraButton, "BOTTOM", 0, 0)
            else
                icon:SetPoint("TOP", auraButton, "TOP", 0, 0)
            end
        else
            icon:SetAllPoints(auraButton)
            pcall(icon.SetSize, icon, size, size)
        end
    end

    local border, dispelIcon = ConfigureDispelOverlay(auraButton, settings)
    if border then
        border:ClearAllPoints()
        border:SetPoint("CENTER", icon, "CENTER")
        border:SetSize(size * 1.25, size * 1.25)
        border:SetAlpha(1)
    end
    if dispelIcon then
        dispelIcon:ClearAllPoints()
        local dispelSize = size * ((settings and settings.dispelIconSize) or 25) / 100
        dispelIcon:SetSize(dispelSize, dispelSize)
        local point = (settings and settings.dispelIconAnchor) or "TOPLEFT"
        dispelIcon:SetPoint(point, icon, point, (settings and settings.dispelIconOffsetX) or -2, (settings and settings.dispelIconOffsetY) or 2)
    end

    local iconRef = (showMiniBar and icon) or auraButton
    ConfigureCountText(auraButton, iconRef, settings, true)

    if auraButton.SetIcon and icon then
        pcall(auraButton.SetIcon, auraButton, icon)
    end

    local cd = auraButton.Cooldown or auraButton.cooldown
    if not cd then
        cd = CreateFrame("Cooldown", nil, auraButton, "CooldownFrameTemplate")
        auraButton.Cooldown = cd
    end
    cd:ClearAllPoints()
    cd:SetAllPoints(iconRef)
    cd:EnableMouse(false)
    if cd.EnableMouseMotion then
        cd:EnableMouseMotion(false)
    end
    cd:SetHideCountdownNumbers(true)
    cd:SetDrawBling(false)

    if showCooldownClock then
        cd:SetDrawSwipe(true)
        cd:SetDrawEdge(true)
        cd:Show()
    else
        cd:SetDrawSwipe(false)
        cd:SetDrawEdge(false)
        cd:Show()
    end

    if auraButton.SetDurationCooldown then
        pcall(auraButton.SetDurationCooldown, auraButton, cd)
    end

    if not cd.__ravenHooked then
        cd.__ravenHooked = true
        hooksecurefunc(cd, "SetCooldown", function(self, start, duration, modRate)
            local mb = auraButton.MiniBar
            if mb then
                mb.cdStart    = start
                mb.cdDuration = duration
                if not mb.__ravenNativeFill then
                    RavenModernAuraBarMixin.OnUpdate(mb, 0)
                end
            end
        end)
        if cd.SetCooldownUNIX then
            hooksecurefunc(cd, "SetCooldownUNIX", function(self, start, duration, modRate)
                local mb = auraButton.MiniBar
                if mb then
                    mb.cdStart    = start
                    mb.cdDuration = duration
                    if not mb.__ravenNativeFill then
                        RavenModernAuraBarMixin.OnUpdate(mb, 0)
                    end
                end
            end)
        end
        if cd.SetCooldownDuration then
            hooksecurefunc(cd, "SetCooldownDuration", function(self, duration, modRate)
                local mb = auraButton.MiniBar
                if mb then
                    mb.cdStart    = GetTime()
                    mb.cdDuration = duration
                    if not mb.__ravenNativeFill then
                        RavenModernAuraBarMixin.OnUpdate(mb, 0)
                    end
                end
            end)
        end
        if cd.SetCooldownFromExpirationTime then
            hooksecurefunc(cd, "SetCooldownFromExpirationTime", function(self, expirationTime, duration, modRate)
                local mb = auraButton.MiniBar
                if mb then
                    mb.cdDuration = duration
                    mb.cdStart    = (expirationTime and duration and (expirationTime - duration)) or GetTime()
                    if not mb.__ravenNativeFill then
                        RavenModernAuraBarMixin.OnUpdate(mb, 0)
                    end
                end
            end)
        end
        if cd.Clear then
            hooksecurefunc(cd, "Clear", function(self)
                local mb = auraButton.MiniBar
                if mb then
                    mb.cdStart    = 0
                    mb.cdDuration = 0
                    if not mb.__ravenNativeFill then
                        RavenModernAuraBarMixin.OnUpdate(mb, 0)
                    end
                end
            end)
        end
    end

    if not auraButton.__ravenUpdateAuraHooked and auraButton.UpdateAura then
        auraButton.__ravenUpdateAuraHooked = true
        hooksecurefunc(auraButton, "UpdateAura", function(self, aura)
            applyAuraToBar(self, aura)
        end)
    end

    local durText = auraButton.DurationText or auraButton.Duration or auraButton.TimerText or auraButton.Text
    if not durText then
        durText = auraButton:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        auraButton.DurationText = durText
    end

    local durationOffset = tonumber(settings and settings.durationOffset) or 0
    local timeOffset     = tonumber(settings and settings.timeOffset) or 0
    local timeInset      = tonumber(settings and settings.timeInset)  or 0
    local timeAlign      = (settings and settings.timeAlign) or "normal"
    local totalY         = durationOffset + timeOffset

    durText:ClearAllPoints()
    if timeAlign == "left" or timeAlign == "LEFT" then
        durText:SetJustifyH("LEFT")
        durText:SetPoint("LEFT", iconRef, "LEFT", 2 + timeInset, totalY)
    elseif timeAlign == "right" or timeAlign == "RIGHT" then
        durText:SetJustifyH("RIGHT")
        durText:SetPoint("RIGHT", iconRef, "RIGHT", -2 - timeInset, totalY)
    else
        durText:SetJustifyH("CENTER")
        durText:SetPoint("CENTER", iconRef, "CENTER", timeInset, totalY)
    end

    if showDuration then
        local media = LibStub("LibSharedMedia-3.0", true)
        local fontFile = (media and settings and settings.timeFont and media:Fetch("font", settings.timeFont))
        if not fontFile or fontFile == "" then
            fontFile = select(1, durText:GetFont()) or "Fonts\\FRIZQT__.TTF"
        end
        local timeFontSize = (settings and settings.timeFSize) or fontSize
        local flags = (settings and settings.timeThick and "THICKOUTLINE")
            or (settings and settings.timeOutline and "OUTLINE")
            or (settings and settings.timeMono and "MONOCHROME") or "OUTLINE"
        durText:SetFont(fontFile, timeFontSize, flags)

        if settings and settings.timeColor then
            local c = settings.timeColor
            local alpha = settings.timeAlpha or c.a or 1
            durText:SetTextColor(c.r or 1, c.g or 1, c.b or 1, alpha)
        end

        durText:Show()
        if auraButton.SetDurationText then
            pcall(auraButton.SetDurationText, auraButton, durText)
        end
    else
        durText:Hide()
        durText:SetText("")
        if auraButton.ClearDurationText then
            pcall(auraButton.ClearDurationText, auraButton)
        elseif auraButton.SetDurationText then
            pcall(auraButton.SetDurationText, auraButton, nil)
        end
    end

    local showLabel = not settings or settings.showLabel ~= false
    if showLabel then
        if not auraButton.RavenNameText then
            auraButton.RavenNameText = auraButton:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        end
        local nameLabel = auraButton.RavenNameText
        local media = LibStub("LibSharedMedia-3.0", true)
        local labelFontFile = (media and settings and settings.labelFont and media:Fetch("font", settings.labelFont))
        if not labelFontFile or labelFontFile == "" then
            labelFontFile = select(1, nameLabel:GetFont()) or "Fonts\\FRIZQT__.TTF"
        end
        local labelFontSize = (settings and settings.labelFSize) or fontSize
        local labelOutline = (settings and settings.labelThick and "THICKOUTLINE")
            or (settings and settings.labelOutline and "OUTLINE")
            or (settings and settings.labelMono and "MONOCHROME") or "OUTLINE"
        nameLabel:SetFont(labelFontFile, labelFontSize, labelOutline)

        if nameLabel.SetWordWrap then
            nameLabel:SetWordWrap(settings and settings.labelWrap == true)
        end

        local labelAlign  = (settings and settings.labelAlign) or "MIDDLE"
        local labelCenter = (settings and (settings.labelCenter or labelAlign == "CENTER" or labelAlign == "center"))
        local labelOffset = tonumber(settings and settings.labelOffset) or 0
        local labelInset  = tonumber(settings and settings.labelInset)  or 0

        nameLabel:ClearAllPoints()
        if labelAlign == "TOP" or labelAlign == "top" then
            nameLabel:SetJustifyV("TOP")
            nameLabel:SetPoint("TOP", iconRef, "TOP", labelInset, labelOffset)
        elseif labelAlign == "BOTTOM" or labelAlign == "bottom" then
            nameLabel:SetJustifyV("BOTTOM")
            nameLabel:SetPoint("BOTTOM", iconRef, "BOTTOM", labelInset, labelOffset)
        else
            nameLabel:SetJustifyV("MIDDLE")
            nameLabel:SetPoint("CENTER", iconRef, "CENTER", labelInset, labelOffset)
        end

        if labelCenter then
            nameLabel:SetJustifyH("CENTER")
        elseif labelAlign == "RIGHT" or labelAlign == "right" then
            nameLabel:SetJustifyH("RIGHT")
        elseif labelAlign == "LEFT" or labelAlign == "left" then
            nameLabel:SetJustifyH("LEFT")
        else
            nameLabel:SetJustifyH("CENTER")
        end

        if settings and settings.labelColor then
            local c = settings.labelColor
            local alpha = settings.labelAlpha or c.a or 1
            nameLabel:SetTextColor(c.r or 1, c.g or 1, c.b or 1, alpha)
        end

        nameLabel:Show()
        if auraButton.SetSpellName then
            pcall(auraButton.SetSpellName, auraButton, nameLabel)
        elseif auraButton.SetNameText then
            pcall(auraButton.SetNameText, auraButton, nameLabel)
        elseif auraButton.SetAuraName then
            pcall(auraButton.SetAuraName, auraButton, nameLabel)
        end
    else
        if auraButton.RavenNameText then
            auraButton.RavenNameText:Hide()
            auraButton.RavenNameText:SetText("")
        end
        if auraButton.ClearSpellName then
            pcall(auraButton.ClearSpellName, auraButton)
        elseif auraButton.SetSpellName then
            pcall(auraButton.SetSpellName, auraButton, nil)
        end
    end

    local borderKeys = {
        "Border", "border",
        "DebuffBorder", "debuffBorder",
        "TempEnchantBorder", "tempEnchantBorder",
        "Symbol", "symbol",
        "Stealable", "stealable",
        "IconBorder", "iconBorder",
        "BorderFrame", "BorderTexture",
        "Overlay", "overlay"
    }
    for _, key in ipairs(borderKeys) do
        local b = auraButton[key]
        if b and b ~= icon then
            b:ClearAllPoints()
            b:SetAllPoints(iconRef)
            if b.SetSize then
                pcall(b.SetSize, b, size, size)
            end
        end
    end

    if auraButton.GetRegions then
        for _, region in ipairs({ auraButton:GetRegions() }) do
            if region:IsObjectType("Texture") and region ~= icon and region ~= border and region ~= dispelIcon then
                region:ClearAllPoints()
                region:SetAllPoints(iconRef)
                if region.SetSize then
                    pcall(region.SetSize, region, size, size)
                end
            end
        end
    end

    if showMiniBar then
        if not auraButton.MiniBar then
            local mb = CreateFrame("StatusBar", nil, auraButton, "RavenModernAuraBarTemplate")
            Mixin(mb, RavenModernAuraBarMixin)
            if mb.OnLoad then mb:OnLoad() end
            auraButton.MiniBar = mb
            mb.__ravenNeedsTicker = true
        end
        local mb = auraButton.MiniBar
        mb.settings = settings
        mb.isMiniBar = true
        ConfigureBarTextures(mb, settings)
        mb:ClearAllPoints()
        mb:SetSize(size, miniBarH)
        if miniBarPos == "ABOVE" then
            mb:SetPoint("BOTTOM", icon, "TOP",    0,  miniBarGap)
        else
            mb:SetPoint("TOP",    icon, "BOTTOM", 0, -miniBarGap)
        end
        if mb.TimeText then mb.TimeText:Hide() end
        if mb.NameText then mb.NameText:Hide() end

        local isR2L = (settings and (settings.miniBarDirection == "r2l" or settings.bars == "r2l"))
        if mb.SetReverseFill then
            pcall(mb.SetReverseFill, mb, isR2L)
        end

        if auraButton.SetDurationBar then
            local timerDirection = (settings and settings.fillBars)
                and ((Enum and Enum.StatusBarTimerDirection and Enum.StatusBarTimerDirection.ElapsedTime) or 0)
                or ((Enum and Enum.StatusBarTimerDirection and Enum.StatusBarTimerDirection.RemainingTime) or 1)
            local mbOpts = {
                direction     = timerDirection,
                interpolation = (Enum.StatusBarInterpolation and Enum.StatusBarInterpolation.Immediate)       or 0,
            }
            local ok = pcall(auraButton.SetDurationBar, auraButton, mb, mbOpts)
            mb.__ravenNativeFill = ok
        end
        mb:Show()
        pcall(function()
            mb:SetFrameLevel(math.max(0, auraButton:GetFrameLevel() - 1))
        end)
    else
        if auraButton.MiniBar then
            auraButton.MiniBar:Hide()
            if auraButton.ClearDurationBar then
                pcall(auraButton.ClearDurationBar, auraButton)
            elseif auraButton.SetDurationBar then
                pcall(auraButton.SetDurationBar, auraButton, nil)
            end
        end
    end

    auraButton.__ravenConfiguring = false
end

-- ---------------------------------------------------------------------------
-- Sort method / direction resolvers
-- ---------------------------------------------------------------------------

local function ResolveSortMethod(method)
    local enumTable = (Enum and Enum.AuraContainerSortMethod) or _G.AuraContainerSortMethod
    if enumTable then
        if method == "EXPIRATION" or method == "TIME" or method == "REMAINING_TIME" then
            return enumTable.ExpirationOnly or enumTable.Expiration or enumTable.Time or 1
        elseif method == "NAME" or method == "ALPHABETICAL" then
            return enumTable.Name or enumTable.Alphabetical or 2
        elseif method == "ADDED_TIME" or method == "DEFAULT" or method == "INDEX" then
            return enumTable.Default or enumTable.AddedTime or enumTable.Index or 0
        end
    end
    if method == "EXPIRATION" or method == "TIME" or method == "REMAINING_TIME" then
        return 1
    elseif method == "NAME" or method == "ALPHABETICAL" then
        return 2
    end
    return 0
end

local function ResolveSortDirection(direction)
    local enumTable = (Enum and Enum.AuraContainerSortDirection) or _G.AuraContainerSortDirection
    if enumTable then
        if direction == "DESCENDING" or direction == "REVERSE" then
            return enumTable.Reverse or enumTable.Descending or 1
        else
            return enumTable.Normal or enumTable.Ascending or 0
        end
    end
    if direction == "DESCENDING" or direction == "REVERSE" then
        return 1
    end
    return 0
end

-- ---------------------------------------------------------------------------
-- Container button configuration
-- ---------------------------------------------------------------------------

function MOD:ConfigureContainerButtons(container, settings)
    if not container.buttons then container.buttons = {} end

    local filteredList = {}
    local lists = settings.lists
    if lists and #lists > 0 then
        local reversedLists = {}
        for idx = #lists, 1, -1 do
            table.insert(reversedLists, lists[idx])
        end
        for _, listInfo in ipairs(reversedLists) do
            local isWhitelist = (listInfo.filterType == "whitelist" or listInfo.type == "whitelist")
            local spellList = MOD.db and MOD.db.global and MOD.db.global.SpellListsResolved
                              and MOD.db.global.SpellListsResolved[listInfo.name]
            if type(spellList) ~= "table" then
                spellList = MOD.GetSpellIDList and MOD:GetSpellIDList(listInfo.name)
            end
            if spellList then
                for spellId in pairs(spellList) do
                    local id = tonumber(spellId)
                    if id and id > 0 then
                        filteredList[id] = isWhitelist
                    end
                end
            else
                local globalList = MOD.db and MOD.db.global and MOD.db.global.SpellLists
                                  and MOD.db.global.SpellLists[listInfo.name]
                if globalList then
                    for spellKey, spellVal in pairs(globalList) do
                        local id = (MOD.ResolveSpellID and MOD:ResolveSpellID(spellKey)) or (type(spellVal) == "number" and spellVal > 0 and spellVal)
                        if id and id > 0 then
                            filteredList[id] = isWhitelist
                        end
                    end
                end
            end
        end
    end

    local includeList = {}
    local excludeList = {}
    for spellId, isWhitelist in pairs(filteredList) do
        if isWhitelist then
            includeList[spellId] = true
        else
            excludeList[spellId] = true
        end
    end

    local candidateFilters = {}
    if next(includeList) ~= nil then
        candidateFilters.includeSpellIDs = includeList
    end
    if next(excludeList) ~= nil then
        candidateFilters.excludeSpellIDs = excludeList
    end

    local spacing     = settings.spacing    or 4
    local rowSpacing  = settings.rowSpacing or 4
    local iconSize    = settings.iconSize   or 40
    local isBar       = settings.showAsBars
    local miniBarH    = tonumber(settings.miniBarHeight or (settings.barHeight and settings.barHeight > 0 and settings.barHeight <= 40 and settings.barHeight)) or 8
    local miniBarGap  = tonumber(settings.miniBarGap) or 2
    local elemWidth   = isBar and (settings.barWidth  or 160) or iconSize
    local elemHeight  = isBar and (settings.barHeight or 20)  or (iconSize + (settings.showMiniBar and (miniBarH + miniBarGap) or 0))

    local function ConfigureGroupButton(auraButton, buttonSettings)
        if not auraButton or (auraButton.IsForbidden and auraButton:IsForbidden()) then return end
        
        if isBar then
            MOD:ConfigureAuraBar(auraButton, buttonSettings)
        else
            MOD:ConfigureAuraButton(auraButton, buttonSettings)
        end
        if auraButton.SetCancelAuraButtons then
            auraButton:SetCancelAuraButtons("RightButtonUp")
        end
    end

    local function GroupInitializer(filter, isItemEnchantment)
        local buttonSettings = setmetatable({ filter = filter, isItemEnchantment = isItemEnchantment or false }, { __index = settings })
        return function(auraButton)
            ConfigureGroupButton(auraButton, buttonSettings)
        end
    end

    local MyAuraButtonInitializer = GroupInitializer("HELPFUL", true)

    local layout = {
        elementWidth     = elemWidth,
        elementHeight    = elemHeight,
        elementSpacing   = spacing,
        lineSpacing      = rowSpacing,
        groupSpacing     = 0,
        groupLineSpacing = 0,
    }

    local itemOptions = {
        templateNames   = { "RavenModernAuraButtonTemplate" },
        initializeFrame = MyAuraButtonInitializer,
        layout          = layout,
    }

    if container.SetItemEnchantmentLayout then
        pcall(container.SetItemEnchantmentLayout, container, layout)
    end
    if container.SetFlowLayoutElementSpacing then
        pcall(container.SetFlowLayoutElementSpacing, container, spacing)
    end
    if container.SetFlowLayoutLineSpacing then
        pcall(container.SetFlowLayoutLineSpacing, container, rowSpacing)
    end
    if container.SetFlowLayoutSpacing then
        pcall(container.SetFlowLayoutSpacing, container, spacing, rowSpacing)
    end
    if container.SetElementSpacing then
        pcall(container.SetElementSpacing, container, spacing)
    end
    if container.SetLineSpacing then
        pcall(container.SetLineSpacing, container, rowSpacing)
    end
    if container.SetSpacing then
        pcall(container.SetSpacing, container, spacing)
    end
    if container.SetGroupSpacing then
        pcall(container.SetGroupSpacing, container, 0)
    end
    if container.SetFlowLayoutGroupSpacing then
        pcall(container.SetFlowLayoutGroupSpacing, container, 0)
    end

    local rawSortMethod    = (settings and settings.sortMethod)    or "ADDED_TIME"
    local rawSortDirection = (settings and settings.sortDirection) or "ASCENDING"
    local sortMethodVal    = ResolveSortMethod(rawSortMethod)
    local sortDirectionVal = ResolveSortDirection(rawSortDirection)

    local options = {
        templateNames   = { "RavenModernAuraButtonTemplate" },
        maxFrameCount   = settings.maxAuras,
        sortMethod      = sortMethodVal,
        sortDirection   = sortDirectionVal,
        sortType        = rawSortMethod,
        sortOrder       = rawSortDirection,
        initializeFrame = GroupInitializer(settings.filter),
        layout          = layout,
        candidateFilters = candidateFilters,
    }

    if container.RemoveAuraGroup then
        pcall(container.RemoveAuraGroup, container, container.groupName)
    end
    if container.ClearAuraGroups then
        pcall(container.ClearAuraGroups, container)
    end
    if container.ClearItemEnchantments then
        pcall(container.ClearItemEnchantments, container)
    end
    if container.UpdateAuraGroup then
        pcall(container.UpdateAuraGroup, container, container.groupName, settings.filter, options)
    end

    -- Weapon enchantment slots (Modern only, controlled by showWeaponEnchantments flag)
    if settings.showWeaponEnchantments and container.AddItemEnchantment then
        for slot = 0, 2 do
            pcall(container.AddItemEnchantment, container, slot, itemOptions)
        end
        if container.SetItemEnchantmentLayout then
            pcall(container.SetItemEnchantmentLayout, container, layout)
        end
    end

    if settings.customAuras and #settings.customAuras > 0 then
        local addedSlots = {}
        for _, ca in ipairs(settings.customAuras) do
            if ca.type == "WeaponEnchant" or ca.type == (MOD.CustomAuraType and MOD.CustomAuraType.WeaponEnchant)
               or ca.type == "ItemEnchant" or ca.type == (MOD.CustomAuraType and MOD.CustomAuraType.ItemEnchant) then
                local slot = (ca.values and (ca.values.weaponSlot or ca.values.slotIndex)) or 0
                slot       = tonumber(slot) or 0
                local alreadyExists = addedSlots[slot]
                    or (container.itemEnchantments and container.itemEnchantments[slot] ~= nil)
                    or (container.HasItemEnchantment and container:HasItemEnchantment(slot))
                    or (container.GetItemEnchantment and container:GetItemEnchantment(slot) ~= nil)
                if not alreadyExists then
                    addedSlots[slot] = true
                    local ok, we = pcall(container.AddItemEnchantment, container, slot, itemOptions)
                    if ok and we and we.SetCancelAuraButtons
                       and (not ca.values or ca.values.enableCancel ~= false) then
                        we:SetCancelAuraButtons("RightButtonUp")
                    end
                end
            end
        end
    end

    if settings.isCustom then
        -- Collect resolved spell IDs, split by aura type, then register one AuraGroup
        -- per type (HELPFUL / HARMFUL) on the same container — mirrors how auto bar groups
        -- handle the mixed buffs+debuffs case.
        local helpfulIDs = {}
        local harmfulIDs = {}

        if settings.customBars and type(settings.customBars) == "table" then
            for _, bar in pairs(settings.customBars) do
                if type(bar) == "table" and bar.enableBar ~= false and (bar.barType == "Buff" or bar.barType == "Debuff" or bar.barType == "HELPFUL" or bar.barType == "HARMFUL") then
                    local ids = MOD:ResolveCustomBarSpellIDs(bar)
                    for _, spellId in ipairs(ids) do
                        if bar.barType == "Debuff" or bar.barType == "HARMFUL" then
                            harmfulIDs[spellId] = true
                        else
                            helpfulIDs[spellId] = true
                        end
                    end
                end
            end
        end

        local customGroups = {}
        if next(helpfulIDs) then
            table.insert(customGroups, { key = container.groupName .. "_HELPFUL", filter = "HELPFUL", ids = helpfulIDs })
        end
        if next(harmfulIDs) then
            table.insert(customGroups, { key = container.groupName .. "_HARMFUL", filter = "HARMFUL", ids = harmfulIDs })
        end

        for _, entry in ipairs(customGroups) do
            local customOptions = {
                templateNames    = { "RavenModernAuraButtonTemplate" },
                maxFrameCount    = settings.maxAuras or 10,
                sortMethod       = sortMethodVal,
                sortDirection    = sortDirectionVal,
                sortType         = rawSortMethod,
                sortOrder        = rawSortDirection,
                initializeFrame  = GroupInitializer(entry.filter),
                layout           = layout,
                candidateFilters = { includeSpellIDs = entry.ids },
            }
            container:AddAuraGroup(entry.key, entry.filter, customOptions)
            if container.SetAuraGroupLayout then
                pcall(container.SetAuraGroupLayout, container, entry.key, layout)
            end
            if container.SetAuraGroupSortMethod then
                pcall(container.SetAuraGroupSortMethod, container, entry.key, sortMethodVal, sortDirectionVal)
            end
        end
    else
        -- Auto bar group: one AuraGroup per filter type needed.
        local groupsToAdd
                if settings.detectBuffs and settings.detectDebuffs then
                    groupsToAdd = {
                        { key = container.groupName .. "_HELPFUL", filter = "HELPFUL" },
                        { key = container.groupName .. "_HARMFUL", filter = "HARMFUL" },
                    }
                elseif settings.detectBuffs or settings.detectDebuffs then
                    groupsToAdd = {
                        { key = container.groupName, filter = settings.filter },
                    }
                else
                    groupsToAdd = {}
                end

        for _, entry in ipairs(groupsToAdd) do
            local groupOptions = {}
            for key, value in pairs(options) do groupOptions[key] = value end
            groupOptions.initializeFrame = GroupInitializer(entry.filter)
            container:AddAuraGroup(entry.key, entry.filter, groupOptions)
            if container.SetAuraGroupLayout then
                pcall(container.SetAuraGroupLayout, container, entry.key, layout)
            end
            if container.SetAuraGroupSortMethod then
                pcall(container.SetAuraGroupSortMethod, container, entry.key, sortMethodVal, sortDirectionVal)
            end
        end
        if container.SetItemEnchantmentLayout then
            pcall(container.SetItemEnchantmentLayout, container, layout)
        end
    end
    if container.UpdateAllAuras then
        pcall(container.UpdateAllAuras, container)
    end

    for _, child in ipairs({ container:GetChildren() }) do
        if not child.__ravenAuxiliary and (not child.IsForbidden or not child:IsForbidden()) then
            if isBar then
                MOD:ConfigureAuraBar(child, child.__ravenSettings or settings)
            else
                MOD:ConfigureAuraButton(child, child.__ravenSettings or settings)
            end
        end
    end
end

-- ---------------------------------------------------------------------------
-- UpdateContainers — iterates BarGroups and rebuilds all containers
-- ---------------------------------------------------------------------------

local function ConfigureCooldownButtons(container, settings, bg)
    local spells, seen = {}, {}
    local function addSpell(spell, label, order, fallback)
        local id = MOD:ResolveSpellID(spell)
        if not id and type(fallback) == "number" and fallback > 0 then id = fallback end
        if id and not seen[id] then
            seen[id] = true
            spells[#spells + 1] = { id = id, label = label, order = order or 0 }
        end
    end
    if settings.isCustom then
        for _, bar in pairs(settings.customBars or {}) do
            if type(bar) == "table" and bar.enableBar ~= false and bar.barType == "Cooldown" then
                addSpell(bar.action, bar.barLabel, tonumber(bar.sorder))
            end
        end
    elseif bg.detectCooldowns and bg.showCooldown then
        local function addList(list)
            for spell, value in pairs(list or {}) do
                if value then addSpell(spell, nil, nil, value) end
            end
        end
        addList(bg.filterCooldownList)
        for i = 1, 5 do
            local suffix = i == 1 and "" or tostring(i)
            local name = bg["filterCooldownTable" .. suffix]
            if bg["filterCooldownSpells" .. suffix] and name then
                addList(MOD.db.global.SpellLists and MOD.db.global.SpellLists[name])
            end
        end
    end
    table.sort(spells, function(a, b)
        if a.order ~= b.order then return a.order < b.order end
        return a.id < b.id
    end)

    local pool = container.cooldownButtonPool or {}
    container.cooldownButtonPool = pool
    container.cooldownButtons = {}
    for i = #spells + 1, #pool do
        pool[i]:Hide()
        pool[i]:ClearAllPoints()
    end
    local width = settings.showAsBars and settings.barWidth or settings.iconSize
    local height = settings.showAsBars and settings.barHeight or settings.iconSize
    local layoutHeight = height
    if not settings.showAsBars and settings.showMiniBar then
        layoutHeight = height + (tonumber(settings.miniBarHeight or (settings.barHeight and settings.barHeight > 0 and settings.barHeight <= 40 and settings.barHeight)) or 8) + (tonumber(settings.miniBarGap) or 2)
    end
    local wrap = settings.aurasPerRow > 0 and settings.aurasPerRow or math.max(#spells, 1)
    local vertical = settings.orientation == "vertical"
    local xSign = settings.growDirection and 1 or -1
    local ySign = settings.wrapDirection and 1 or -1
    local mixed = settings.detectBuffs or settings.detectDebuffs or settings.showWeaponEnchantments or (settings.customAuras and #settings.customAuras > 0)
    if settings.isCustom then
        for _, bar in pairs(settings.customBars or {}) do
            if type(bar) == "table" and bar.enableBar ~= false and (bar.barType == "Buff" or bar.barType == "Debuff" or bar.barType == "HELPFUL" or bar.barType == "HARMFUL") then mixed = true end
        end
    end
    local relativePoint = settings.anchor
    local offsetX, offsetY = 0, 0
    if mixed then
        if vertical then
            relativePoint = settings.anchor:gsub(settings.growDirection and "LEFT" or "RIGHT", settings.growDirection and "RIGHT" or "LEFT")
            offsetX = xSign * settings.spacing
        else
            relativePoint = settings.anchor:gsub(settings.wrapDirection and "BOTTOM" or "TOP", settings.wrapDirection and "TOP" or "BOTTOM")
            offsetY = ySign * settings.rowSpacing
        end
    end
    function container:LayoutCooldownButtons()
        local visible = 0
        for _, button in ipairs(self.cooldownButtons) do
            button:SetShown(button.cooldownActive)
            if button.cooldownActive then
                local primary, secondary = visible % wrap, math.floor(visible / wrap)
                local x = vertical and secondary or primary
                local y = vertical and primary or secondary
                button:ClearAllPoints()
                button:SetPoint(settings.anchor, self, relativePoint, offsetX + xSign * x * (width + settings.spacing), offsetY + ySign * y * (layoutHeight + settings.rowSpacing))
                visible = visible + 1
            end
        end
    end
    for i, spell in ipairs(spells) do
        local button = pool[i]
        if not button then
            button = CreateFrame("Frame", nil, container)
            button.__ravenAuxiliary = true
            button.Icon = button:CreateTexture(nil, "ARTWORK")
            pool[i] = button
        end
        button.cooldownOnGCD = nil
        local info = C_Spell and C_Spell.GetSpellInfo and C_Spell.GetSpellInfo(spell.id)
        button.Icon:SetTexture(info and info.iconID or 134400)
        if settings.showAsBars then
            if button.MiniBar then button.MiniBar:Hide() end
            MOD:ConfigureAuraBar(button, settings)
        else
            MOD:ConfigureAuraButton(button, settings)
        end
        if button.RavenNameText then
            button.RavenNameText:SetText(spell.label or (info and info.name) or tostring(spell.id))
        end
        button.cooldown = button.Cooldown
        button.cooldown:ClearAllPoints()
        button.cooldown:SetAllPoints(button.Icon)
        button.cooldown:SetHideCountdownNumbers(settings.showDuration == false)
        button.timerBar = settings.showAsBars and button.Bar or button.MiniBar
        if not settings.showAsBars and not settings.showMiniBar then button.timerBar = nil end
        if button.timerBar then button.timerBar.__ravenNativeFill = true end
        button.spellID = spell.id
        function button:UpdateCooldown(checkGCD)
            if not C_Spell or not C_Spell.GetSpellCooldownDuration or not C_Spell.GetSpellCooldown then
                self.cooldownActive = false
                return
            end
            local info = C_Spell.GetSpellCooldown(self.spellID)
            local duration = C_Spell.GetSpellCooldownDuration(self.spellID, true)
            if checkGCD then self.cooldownOnGCD = info and info.isOnGCD end
            self.cooldownActive = info and info.isActive and not self.cooldownOnGCD and duration ~= nil or false
            if duration then
                self.cooldown:SetCooldownFromDurationObject(duration, true)
                if self.timerBar and self.timerBar.SetTimerDuration then
                    local direction = settings.fillBars and Enum.StatusBarTimerDirection.ElapsedTime or Enum.StatusBarTimerDirection.RemainingTime
                    self.timerBar:SetTimerDuration(duration, Enum.StatusBarInterpolation.Immediate, direction)
                end
            else
                self.cooldown:Clear()
                if self.timerBar then self.timerBar:SetMinMaxValues(0, 1); self.timerBar:SetValue(0) end
            end
        end
        container.cooldownButtons[#container.cooldownButtons + 1] = button
        button:UpdateCooldown()
    end
    container:LayoutCooldownButtons()
    local watcher = container.cooldownWatcher
    if #spells > 0 then
        watcher = container.cooldownWatcher or CreateFrame("Frame", nil, container)
        container.cooldownWatcher = watcher
        watcher.__ravenAuxiliary = true
        watcher:Show()
        local elapsedTime = 0
        watcher:SetScript("OnUpdate", function(_, elapsed)
            elapsedTime = elapsedTime + elapsed
            if elapsedTime < 0.2 then return end
            elapsedTime = 0
            if not C_Spell or not C_Spell.GetSpellCooldown then return end
            local changed = false
            for _, button in ipairs(container.cooldownButtons) do
                if button.cooldownActive then
                    local info = C_Spell.GetSpellCooldown(button.spellID)
                    if not info or not info.isActive then
                        button.cooldownActive = false
                        changed = true
                    end
                end
            end
            if changed then container:LayoutCooldownButtons() end
        end)
    elseif watcher then
        watcher:SetScript("OnUpdate", nil)
        watcher:Hide()
    end
end

function MOD:UpdateContainers(groupName)
    if not self.db or not self.db.profile or not self.db.profile.BarGroups or type(self.db.profile.BarGroups) ~= "table" then
        return
    end
    if self.db.profile.enabled == false then
        self:ApplyEnabledState()
        return
    end

    -- Hide disabled or removed containers
    for name, c in pairs(self.containers) do
        if groupName == nil or groupName == name then
            local bg       = self.db.profile.BarGroups[name]
            local settings = bg and type(bg) == "table" and buildGroupSettings(bg) or nil
            if not settings or not settings.enabled then
                safeHide(c)
                c:ClearAllPoints()
                self:HideDummyAuras(name)
                if self.anchors[name] then
                    safeHide(self.anchors[name])
                end
            end
        end
    end

    for name, bg in pairs(self.db.profile.BarGroups) do
        if (groupName == nil or groupName == name) and type(bg) == "table" then
            local settings = buildGroupSettings(bg)
            if settings.enabled then
                local filter = settings.filter or "HELPFUL"
                local maxCount = settings.maxAuras or 10
                local container = self:RecreateContainer(name, filter, maxCount)
                container.dbSettings = settings
                container.groupName  = name
                container.unit       = settings.unit or "player"
                if container.SetUnit then
                    container:SetUnit(container.unit)
                end

                local isBar       = settings.showAsBars
                local showMiniBar = (settings.showMiniBar == true) and not isBar
                local miniBarH    = tonumber(settings.miniBarHeight or (settings.barHeight and settings.barHeight > 0 and settings.barHeight <= 40 and settings.barHeight)) or 8
                local miniBarGap  = tonumber(settings.miniBarGap) or 2
                local elemWidth   = isBar and (settings.barWidth  or 160) or (settings.iconSize or 40)
                local elemHeight  = isBar and (settings.barHeight or 20)  or ((settings.iconSize or 40) + (showMiniBar and (miniBarH + miniBarGap) or 0))
                local spacing     = settings.spacing    or 4
                local rowSpacing  = settings.rowSpacing or 4
                local wrapCount   = tonumber(settings.aurasPerRow) or 0

                local flowDir = settings.flowDirection or MOD.FlowDirection.RIGHTDOWN
                local hGrowth, vGrowth
                local layoutAnchorPoint = "TOPLEFT"
                local FlowDir = (AnchorUtil and AnchorUtil.FlowDirection) or {
                    Left  = 1,
                    Right = 2,
                    Up    = 3,
                    Down  = 4,
                }

                if flowDir == MOD.FlowDirection.RIGHTDOWN or flowDir == "RIGHTDOWN" or flowDir == 1 then
                    hGrowth = FlowDir.Right; vGrowth = FlowDir.Down; layoutAnchorPoint = "TOPLEFT"
                elseif flowDir == MOD.FlowDirection.RIGHTUP or flowDir == "RIGHTUP" or flowDir == 2 then
                    hGrowth = FlowDir.Right; vGrowth = FlowDir.Up;   layoutAnchorPoint = "BOTTOMLEFT"
                elseif flowDir == MOD.FlowDirection.LEFTDOWN or flowDir == "LEFTDOWN" or flowDir == 3 then
                    hGrowth = FlowDir.Left;  vGrowth = FlowDir.Down; layoutAnchorPoint = "TOPRIGHT"
                elseif flowDir == MOD.FlowDirection.LEFTUP or flowDir == "LEFTUP" or flowDir == 4 then
                    hGrowth = FlowDir.Left;  vGrowth = FlowDir.Up;   layoutAnchorPoint = "BOTTOMRIGHT"
                else
                    hGrowth = FlowDir.Right; vGrowth = FlowDir.Down; layoutAnchorPoint = "TOPLEFT"
                end

                if container.SetFlowLayoutAxis then
                    local isVertical = (settings.orientation == "vertical")
                    local axis = (AnchorUtil and AnchorUtil.FlowLayoutAxis and (isVertical and AnchorUtil.FlowLayoutAxis.Vertical or AnchorUtil.FlowLayoutAxis.Horizontal)) or (isVertical and 1 or 0)
                    container:SetFlowLayoutAxis(axis)
                end
                if container.SetFlowLayoutAnchorPoint then
                    container:SetFlowLayoutAnchorPoint(layoutAnchorPoint)
                end
                if container.SetFlowLayoutGrowthDirection and FlowDir then
                    container:SetFlowLayoutGrowthDirection(hGrowth, vGrowth)
                end

                if container.SetFlowLayoutMaximumLineSize then
                    local isVertical  = (settings.orientation == "vertical")
                    local elemSize    = isVertical and elemHeight or elemWidth
                    local elemSpacing = isVertical and rowSpacing or spacing
                    if wrapCount > 0 then
                        local maxLineSize = (wrapCount * elemSize) + ((wrapCount - 1) * elemSpacing)
                        container:SetFlowLayoutMaximumLineSize(maxLineSize)
                    else
                        local maxAuras = (settings.maxAuras and settings.maxAuras > 0) and settings.maxAuras or 100
                        local maxLineSize = math.max(100000, (maxAuras * elemSize) + ((maxAuras - 1) * elemSpacing))
                        container:SetFlowLayoutMaximumLineSize(maxLineSize)
                    end
                end
                if container.SetFlowLayoutElementSpacing then
                    pcall(container.SetFlowLayoutElementSpacing, container, spacing)
                end
                if container.SetFlowLayoutLineSpacing then
                    pcall(container.SetFlowLayoutLineSpacing, container, rowSpacing)
                end
                if container.SetFlowLayoutSpacing then
                    pcall(container.SetFlowLayoutSpacing, container, spacing, rowSpacing)
                end
                if container.SetElementSpacing then
                    pcall(container.SetElementSpacing, container, spacing)
                end
                if container.SetLineSpacing then
                    pcall(container.SetLineSpacing, container, rowSpacing)
                end
                if container.SetSpacing then
                    pcall(container.SetSpacing, container, spacing)
                end
                if container.SetGroupSpacing then
                    pcall(container.SetGroupSpacing, container, 0)
                end
                if container.SetFlowLayoutGroupSpacing then
                    pcall(container.SetFlowLayoutGroupSpacing, container, 0)
                end

                if container.AddAuraFilter and not container.__ravenFilter then
                    container:AddAuraFilter(filter, { maxFrameCount = maxCount })
                    container.__ravenFilter = filter
                    container.__ravenMaxCount = maxCount
                end
                if container.SetFilter then
                    container:SetFilter(filter)
                end

                local anchorPoint = settings.anchor or "TOPLEFT"
                container:ClearAllPoints()
                container:SetScale(settings.scale)
                container:SetSize(elemWidth, elemHeight)
                container:SetPoint(anchorPoint, UIParent, "CENTER", (settings.x or 0) / settings.scale, (settings.y or 0) / settings.scale)

                self:ConfigureContainerButtons(container, settings)
                ConfigureCooldownButtons(container, settings, bg)
                self:UpdateDummyAuras(name, container, settings)

                container:Show()
                if container.UpdateAllAuras then
                    container:UpdateAllAuras()
                end
                if container.Update then
                    container:Update()
                end

                local anchor = self:GetOrCreateAnchor(name)
                self:UpdateAnchorPosition(name)
                if bg.locked == false then
                    anchor:Show()
                else
                    safeHide(anchor)
                end
            end
        end
    end

    -- Initialize the central update ticker after secure frame creation is complete.
    local function tryInitTicker()
        local okTimer, timerMod = pcall(function() return C_Timer end)
        if not okTimer or type(timerMod) ~= "table" or type(timerMod.After) ~= "function" then
            return
        end
        if self._ravenTickerInitScheduled then return end
        self._ravenTickerInitScheduled = true
        timerMod.After(0, function()
            pcall(function()
                self._ravenTickerInitScheduled = nil
                MOD._activeBars = MOD._activeBars or setmetatable({}, { __mode = "k" })
                for _, container in pairs(self.containers) do
                    for _, child in ipairs({ container:GetChildren() }) do
                        local bar = child.Bar
                        if bar and bar.__ravenNeedsTicker then
                            MOD._activeBars[bar] = true
                            bar.__ravenNeedsTicker = nil
                        end
                        local mb = child.MiniBar
                        if mb and mb.__ravenNeedsTicker then
                            MOD._activeBars[mb] = true
                            mb.__ravenNeedsTicker = nil
                        end
                    end
                end
                local okNewTicker, NewTicker = pcall(function() return C_Timer and C_Timer.NewTicker end)
                if okNewTicker and type(NewTicker) == "function" then
                    pcall(function()
                        if not MOD._activeBarTicker then
                            MOD._activeBarTicker = NewTicker(0.2, function()
                                for b in pairs(MOD._activeBars) do
                                    if type(b) == "table" then
                                        pcall(RavenModernAuraBarMixin.OnUpdate, b, 0.2)
                                    end
                                end
                            end)
                        end
                    end)
                end
            end)
        end)
    end
    pcall(tryInitTicker)
end

-- ---------------------------------------------------------------------------
-- Anchor frames (move mode)
-- ---------------------------------------------------------------------------

function MOD:GetOrCreateAnchor(name)
    local anchor = self.anchors[name]
    if anchor then return anchor end

    local ok, frame = pcall(CreateFrame, "Button", "RavenModernAnchor_" .. name, UIParent, "BackdropTemplate")
    if not (ok and frame) then
        frame = CreateFrame("Button", "RavenModernAnchor_" .. name, UIParent)
    end
    anchor = frame
    self.anchors[name] = anchor
    anchor.groupName   = name

    anchor:SetSize(40, 40)
    anchor:SetFrameStrata("HIGH")
    anchor:SetAlpha(0.5)
    anchor:SetClampedToScreen(true)
    anchor:EnableMouse(true)
    anchor:SetMovable(true)
    anchor:RegisterForDrag("LeftButton")
    anchor:RegisterForClicks("AnyUp")

    local bg = anchor:CreateTexture(nil, "BACKGROUND")
    bg:SetAllPoints(anchor)
    bg:SetColorTexture(0.1, 0.1, 0.25, 0.85)
    anchor.bg = bg

    local border = anchor:CreateTexture(nil, "BORDER")
    border:SetPoint("TOPLEFT",     anchor, "TOPLEFT",      -1,  1)
    border:SetPoint("BOTTOMRIGHT", anchor, "BOTTOMRIGHT",   1, -1)
    border:SetColorTexture(0.3, 0.6, 1.0, 0.8)
    anchor.border = border

    bg:SetPoint("TOPLEFT",     anchor, "TOPLEFT",     1, -1)
    bg:SetPoint("BOTTOMRIGHT", anchor, "BOTTOMRIGHT", -1, 1)

    local text = anchor:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    text:SetPoint("CENTER", anchor, "CENTER", 0, 0)
    text:SetText(name)
    anchor.text = text

    local hArrow = anchor:CreateTexture(nil, "OVERLAY")
    hArrow:SetVertexColor(1, 0.82, 0, 0.95)
    anchor.hArrow = hArrow

    local vArrow = anchor:CreateTexture(nil, "OVERLAY")
    vArrow:SetVertexColor(1, 0.82, 0, 0.95)
    anchor.vArrow = vArrow

    anchor:SetScript("OnDragStart", function(self)
        self:StartMoving()
        self.isMoving = true
    end)

    anchor:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        self.isMoving = false
        MOD:UpdateGroupPositionFromAnchor(self.groupName, self, true)
    end)

    anchor:SetScript("OnUpdate", function(self)
        if self.isMoving then
            MOD:UpdateGroupPositionFromAnchor(self.groupName, self, false)
        end
    end)

    anchor:SetScript("OnClick", function(self, button)
        local bp = MOD.db and MOD.db.profile and MOD.db.profile.BarGroups and MOD.db.profile.BarGroups[self.groupName]
        if not bp then return end
        local shiftLeftClick = (button == "LeftButton") and IsShiftKeyDown()
        local shiftRightClick = (button == "RightButton") and IsShiftKeyDown()
        local altLeftClick = (button == "LeftButton") and IsAltKeyDown()
        local altRightClick = (button == "RightButton") and IsAltKeyDown()
        local rightClick = (button == "RightButton") and not IsModifierKeyDown()

        if shiftLeftClick then
            MOD:TestBarGroup(bp)
        elseif shiftRightClick then
            bp.growDirection = not (bp.growDirection ~= false)
            MOD:UpdateBarGroup(bp)
        elseif altRightClick then
            bp.wrapDirection = not (bp.wrapDirection == true)
            MOD:UpdateBarGroup(bp)
        elseif altLeftClick then
            MOD:OptionsPanel()
        elseif rightClick then
            bp.locked = true
            MOD:UpdateBarGroup(bp)
        end
    end)

    anchor:SetScript("OnEnter", function(self)
        local bg2 = MOD.db and MOD.db.profile and MOD.db.profile.BarGroups
                    and MOD.db.profile.BarGroups[self.groupName]
        local currentSettings = bg2 and buildGroupSettings(bg2) or nil
        local flowDirName = "Down & Right (Anchor: Top-Left)"
        if currentSettings then
            local fd = currentSettings.flowDirection
            if fd == 2 or fd == "RIGHTUP" then
                flowDirName = "Up & Right (Anchor: Bottom-Left)"
            elseif fd == 3 or fd == "LEFTDOWN" then
                flowDirName = "Down & Left (Anchor: Top-Right)"
            elseif fd == 4 or fd == "LEFTUP" then
                flowDirName = "Up & Left (Anchor: Bottom-Right)"
            end
        end
        GameTooltip:SetOwner(self, "ANCHOR_TOP")
        GameTooltip:AddLine(self.groupName, 1, 1, 1)
        GameTooltip:AddLine((L["MODERN_ANCHOR_GROWTH_PREFIX"] or "Growth: ") .. flowDirName, 1, 0.82, 0)
        GameTooltip:AddLine(L["Anchor left click 2"] or "Left-click and drag to move anchor", 0.8, 0.8, 0.8)
        GameTooltip:AddLine(L["Anchor right click"] or "Right-click to lock and hide anchor", 0.8, 0.8, 0.8)
        GameTooltip:AddLine(L["Anchor shift left click"] or "Shift-left-click to toggle test bars", 0.8, 0.8, 0.8)
        GameTooltip:AddLine(L["Anchor shift right click"] or "Shift-right-click to toggle grow direction", 0.8, 0.8, 0.8)
        GameTooltip:AddLine("Alt-right-click to toggle wrap direction", 0.8, 0.8, 0.8)
        GameTooltip:AddLine(L["Anchor alt left click"] or "Alt-left-click to open options panel", 0.8, 0.8, 0.8)
        GameTooltip:Show()
    end)

    anchor:SetScript("OnLeave", function()
        GameTooltip:Hide()
    end)

    return anchor
end

function MOD:UpdateAnchorPosition(name)
    local anchor = self.anchors[name]
    local bg     = self.db and self.db.profile and self.db.profile.BarGroups and self.db.profile.BarGroups[name]
    if not anchor or not bg or type(bg) ~= "table" then return end
    local settings = buildGroupSettings(bg)

    local isBar       = settings.showAsBars
    local showMiniBar = (settings.showMiniBar == true) and not isBar
    local miniBarH    = tonumber(settings.miniBarHeight or settings.barHeight) or 8
    local miniBarGap  = tonumber(settings.miniBarGap) or 2
    local elemWidth   = isBar and (settings.barWidth  or 160) or (settings.iconSize or 40)
    local elemHeight  = isBar and (settings.barHeight or 20)  or ((settings.iconSize or 40) + (showMiniBar and (miniBarH + miniBarGap) or 0))

    local anchorPoint = settings.anchor or "TOPLEFT"
    anchor:SetScale(settings.scale)
    anchor:SetSize(elemWidth, elemHeight)
    anchor:ClearAllPoints()
    anchor:SetPoint(anchorPoint, UIParent, "CENTER", (settings.x or 0) / settings.scale, (settings.y or 0) / settings.scale)

    if anchor.text then
        anchor.text:SetText(name)
        local fontFile, _, fontFlags = anchor.text:GetFont()
        if not fontFile or fontFile == "" then fontFile = "Fonts\\FRIZQT__.TTF" end
        local fontSize = math.min(12, math.max(8, math.floor(elemHeight * 0.3)))
        if not isBar and elemHeight <= 45 then
            fontSize = math.min(10, math.max(8, math.floor(elemHeight * 0.26)))
        end
        anchor.text:SetFont(fontFile, fontSize, "OUTLINE")
    end

    local flowDir = settings.flowDirection or MOD.FlowDirection.RIGHTDOWN
    local vTex = "Interface\\Buttons\\Arrow-Down-Up"
    local hRot = -math.pi / 2
    local vRot = 0

    if flowDir == MOD.FlowDirection.RIGHTDOWN or flowDir == "RIGHTDOWN" or flowDir == 1 then
        vTex = "Interface\\Buttons\\Arrow-Down-Up"; vRot = 0; hRot = -math.pi / 2
    elseif flowDir == MOD.FlowDirection.RIGHTUP or flowDir == "RIGHTUP" or flowDir == 2 then
        vTex = "Interface\\Buttons\\Arrow-Up-Up";   vRot = 0; hRot = -math.pi / 2
    elseif flowDir == MOD.FlowDirection.LEFTDOWN or flowDir == "LEFTDOWN" or flowDir == 3 then
        vTex = "Interface\\Buttons\\Arrow-Down-Up"; vRot = 0; hRot = math.pi / 2
    elseif flowDir == MOD.FlowDirection.LEFTUP or flowDir == "LEFTUP" or flowDir == 4 then
        vTex = "Interface\\Buttons\\Arrow-Up-Up";   vRot = 0; hRot = math.pi / 2
    end

    local arrowSize = math.min(16, math.max(9, math.floor(elemHeight * 0.42)))
    if anchor.hArrow then
        anchor.hArrow:SetTexture("Interface\\Buttons\\Arrow-Up-Up")
        anchor.hArrow:SetRotation(hRot)
        anchor.hArrow:SetSize(arrowSize, arrowSize)
        anchor.hArrow:Show()
    end
    if anchor.vArrow then
        anchor.vArrow:SetTexture(vTex)
        anchor.vArrow:SetRotation(vRot)
        anchor.vArrow:SetSize(arrowSize, arrowSize)
        anchor.vArrow:Show()
    end

    if isBar then
        if anchor.vArrow and anchor.hArrow then
            anchor.vArrow:ClearAllPoints()
            anchor.vArrow:SetPoint("RIGHT", anchor, "RIGHT", -4, 0)
            anchor.hArrow:ClearAllPoints()
            anchor.hArrow:SetPoint("RIGHT", anchor.vArrow, "LEFT", -2, 0)
        end
        if anchor.text then
            anchor.text:ClearAllPoints()
            anchor.text:SetPoint("LEFT", anchor, "LEFT", 6, 0)
            if anchor.hArrow then
                anchor.text:SetPoint("RIGHT", anchor.hArrow, "LEFT", -4, 0)
            else
                anchor.text:SetPoint("RIGHT", anchor, "RIGHT", -6, 0)
            end
            anchor.text:SetJustifyH("LEFT")
        end
    else
        if anchor.hArrow and anchor.vArrow then
            anchor.hArrow:ClearAllPoints()
            anchor.hArrow:SetPoint("BOTTOM", anchor, "BOTTOM", -arrowSize / 2 - 1, 2)
            anchor.vArrow:ClearAllPoints()
            anchor.vArrow:SetPoint("BOTTOM", anchor, "BOTTOM",  arrowSize / 2 + 1, 2)
        end
        if anchor.text then
            anchor.text:ClearAllPoints()
            anchor.text:SetPoint("TOP",   anchor, "TOP",   0, -3)
            anchor.text:SetPoint("LEFT",  anchor, "LEFT",  2,  0)
            anchor.text:SetPoint("RIGHT", anchor, "RIGHT", -2,  0)
            anchor.text:SetJustifyH("CENTER")
        end
    end
end

-- Save anchor position back to the profile (anchorX / anchorY on the BarGroup entry).
-- The anchor point is always CENTER relative to UIParent.
function MOD:UpdateGroupPositionFromAnchor(groupName, anchorFrame, isFinal)
    local bg = self.db and self.db.profile and self.db.profile.BarGroups and self.db.profile.BarGroups[groupName]
    if not bg or type(bg) ~= "table" then return end
    local settings = buildGroupSettings(bg)
    local anchorPoint = settings.anchor or "TOPLEFT"

    local uLeft    = UIParent:GetLeft()   or 0
    local uBottom  = UIParent:GetBottom() or 0
    local uWidth   = UIParent:GetWidth()  or 0
    local uHeight  = UIParent:GetHeight() or 0

    local aLeft    = anchorFrame:GetLeft()
    local aBottom  = anchorFrame:GetBottom()
    local aWidth   = anchorFrame:GetWidth()  or 0
    local aHeight  = anchorFrame:GetHeight() or 0

    if not aLeft or not aBottom then return end

    local anchorTargetX, anchorTargetY
    if anchorPoint == "TOPLEFT" then
        anchorTargetX = aLeft
        anchorTargetY = aBottom + aHeight
    elseif anchorPoint == "TOPRIGHT" then
        anchorTargetX = aLeft + aWidth
        anchorTargetY = aBottom + aHeight
    elseif anchorPoint == "BOTTOMLEFT" then
        anchorTargetX = aLeft
        anchorTargetY = aBottom
    elseif anchorPoint == "BOTTOMRIGHT" then
        anchorTargetX = aLeft + aWidth
        anchorTargetY = aBottom
    else
        anchorTargetX = aLeft
        anchorTargetY = aBottom + aHeight
    end

    local uCenterX = uLeft   + uWidth  / 2
    local uCenterY = uBottom + uHeight / 2

    local scale = anchorFrame:GetEffectiveScale() / UIParent:GetEffectiveScale()
    local x = math.floor((anchorTargetX * scale - uCenterX) + 0.5)
    local y = math.floor((anchorTargetY * scale - uCenterY) + 0.5)

    -- Persist to profile so position survives reloads.
    bg.anchorX = x
    bg.anchorY = y

    local container = self.containers[groupName]
    if container then
        container:ClearAllPoints()
        container:SetPoint(anchorPoint, UIParent, "CENTER", x / settings.scale, y / settings.scale)
    end
    local previewFrame = self.dummyParents and self.dummyParents[groupName]
    if previewFrame then
        previewFrame:ClearAllPoints()
        previewFrame:SetPoint(anchorPoint, UIParent, "CENTER", x / settings.scale, y / settings.scale)
    end

    local acereg = LibStub("AceConfigRegistry-3.0", true)
    if acereg and acereg:GetOptionsTable("Raven") then
        acereg:NotifyChange("Raven")
    end
end

-- ---------------------------------------------------------------------------
-- Soft refresh (update visuals without full frame recreation)
-- ---------------------------------------------------------------------------

function MOD:SoftRefreshGroup(groupName)
    local bg        = self.db and self.db.profile and self.db.profile.BarGroups
                      and self.db.profile.BarGroups[groupName]
    local container = self.containers and self.containers[groupName]
    if not bg or not container then return end
    if container.cooldownButtons and #container.cooldownButtons > 0 then
        self:UpdateContainers(groupName)
        return
    end
    local settings = buildGroupSettings(bg)
    local isBar    = settings.showAsBars
    container:ClearAllPoints()
    container:SetScale(settings.scale)
    container:SetPoint(settings.anchor or "TOPLEFT", UIParent, "CENTER", (settings.x or 0) / settings.scale, (settings.y or 0) / settings.scale)
    for _, child in ipairs({ container:GetChildren() }) do
        local previousSettings = child.__ravenSettings
        local childSettings = previousSettings and setmetatable({
            filter = previousSettings.filter,
            isItemEnchantment = previousSettings.isItemEnchantment,
        }, { __index = settings }) or settings
        if isBar then
            self:ConfigureAuraBar(child, childSettings)
        else
            self:ConfigureAuraButton(child, childSettings)
        end
    end
    if settings.showDummyAuras then
        self:UpdateDummyAuras(groupName, container, settings)
    end
    self:UpdateAnchorPosition(groupName)
end

function MOD:SoftReloadBarGroup(bg)
    local name = (type(bg) == "table" and bg.name) or bg
    if name then
        self:SoftRefreshGroup(name)
    end
end

function MOD:ReloadBarGroup(bg, isSoft)
    if isSoft then
        self:SoftReloadBarGroup(bg)
    else
        self:UpdateBarGroup(bg)
    end
end

-- ---------------------------------------------------------------------------
-- Move mode
-- ---------------------------------------------------------------------------

function MOD:ShowAnchors()
    self:LockBarGroups(false)
end

function MOD:HideAnchors()
    self:LockBarGroups(true)
end

function MOD:ToggleMoveMode()
    self:ToggleBarGroupLocks()
end

function MOD:SetMoveMode(enable)
    if enable and ((InCombatLockdown and InCombatLockdown()) or (UnitAffectingCombat and UnitAffectingCombat("player"))) then
        print(L["MODERN_MOVE_BLOCKED_COMBAT"] or "Cannot unlock anchors in combat.")
        return
    end
    self:LockBarGroups(not enable)
end

-- ---------------------------------------------------------------------------
-- Spell list membership check
-- ---------------------------------------------------------------------------

function MOD:ShouldShowAura(groupName, aura)
    local bg = self.db.profile.BarGroups[groupName]
    if not bg then return true end
    local settings = buildGroupSettings(bg)
    if not settings.lists or #settings.lists == 0 then return true end

    local auraSpellId = tonumber(aura.spellId or aura.spellID)
    if not auraSpellId then return true end

    for _, listInfo in ipairs(settings.lists) do
        local list = self.db and self.db.global and self.db.global.SpellListsResolved
                     and self.db.global.SpellListsResolved[listInfo.name]
        if type(list) ~= "table" then
            list = MOD.GetSpellIDList and MOD:GetSpellIDList(listInfo.name)
        end
        if list and list[auraSpellId] then
            return listInfo.filterType == "whitelist"
        elseif not list then
            local globalList = self.db.global and self.db.global.SpellLists and self.db.global.SpellLists[listInfo.name]
            if globalList then
                for k, v in pairs(globalList) do
                    local id = (MOD.ResolveSpellID and MOD:ResolveSpellID(k)) or (type(v) == "number" and v > 0 and v)
                    if id == auraSpellId then
                        return listInfo.filterType == "whitelist"
                    end
                end
            end
        end
    end

    local hasWhitelist = false
    for _, li in ipairs(settings.lists) do
        if li.filterType == "whitelist" then hasWhitelist = true; break end
    end
    return not hasWhitelist
end
