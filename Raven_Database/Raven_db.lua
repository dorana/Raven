local _, database = ...
if not Raven.isModernUI then return end
Raven.SpellDatabase = database

local interface = select(4, GetBuildInfo())
database.expansion = interface >= 10000 and interface < 20000 and "Forever" or "Midnight"
local locale = GetLocale()
local localeAliases = { enGB = "enUS", ptPT = "ptBR" }
database.locale = localeAliases[locale] or locale

local seen = {}
database.spellDataParts = setmetatable({}, {
    __newindex = function(_, name, ids)
        Raven.SpellIdCache = Raven.SpellIdCache or {}
        local cached = Raven.SpellIdCache[name]
        if not cached then
            cached = {}
            Raven.SpellIdCache[name] = cached
        end
        local known = seen[name]
        if not known then
            known = {}
            seen[name] = known
            for _, id in ipairs(cached) do known[id] = true end
        end
        for _, id in ipairs(ids) do
            if not known[id] then
                cached[#cached + 1] = id
                known[id] = true
            end
        end
    end,
})

local loader = CreateFrame("Frame")
loader:RegisterEvent("ADDON_LOADED")
loader:SetScript("OnEvent", function(_, event, addon)
    if event == "ADDON_LOADED" and (addon == "Raven_Database" or addon == "Raven_Database_" .. database.locale) then
        seen = {}
        if Raven.db then
            Raven:ResolveAllSpellLists()
            if Raven.UpdateContainers then Raven:UpdateContainers() end
        end
    end
end)

function database:RegisterSpellData(spellIdCache)
    self.spellDataLoaded = true
    for name, ids in pairs(Raven.SpellIdCache or {}) do
        local cached = spellIdCache[name] or {}
        spellIdCache[name] = cached
        for _, id in ipairs(ids) do
            local found = false
            for _, cachedID in ipairs(cached) do
                if cachedID == id then found = true; break end
            end
            if not found then cached[#cached + 1] = id end
        end
    end
    Raven.SpellIdCache = spellIdCache

    if Raven.db then
        Raven:ResolveAllSpellLists()
        if Raven.UpdateContainers then Raven:UpdateContainers() end
    end
end