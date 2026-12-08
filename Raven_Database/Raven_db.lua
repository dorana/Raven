local _, database = ...
if not Raven.isModernUI then return end
Raven.SpellDatabase = database

local interface = select(4, GetBuildInfo())
database.expansion = interface >= 10000 and interface < 20000 and "Forever" or "Midnight"
local locale = GetLocale()
local localeAliases = { enGB = "enUS", ptPT = "ptBR" }
database.locale = localeAliases[locale] or locale

local function copyUniqueIDs(ids)
    local result, seen = {}, {}
    if type(ids) ~= "table" then return result end
    for _, id in ipairs(ids) do
        id = tonumber(id)
        if id and id > 0 and not seen[id] then
            seen[id] = true
            result[#result + 1] = id
        end
    end
    return result
end

-- Resolve a spell name to every known rank/variant ID in the load-on-demand database.
function database:ResolveSpellName(spellName)
    if type(spellName) == "number" then
        return spellName > 0 and { spellName } or {}
    end
    if type(spellName) ~= "string" or spellName == "" then
        return {}
    end

    if spellName:match("^#(%d+)$") then
        local id = tonumber(spellName:match("^#(%d+)$"))
        return id and id > 0 and { id } or {}
    end

    local numeric = tonumber(spellName)
    if numeric and numeric > 0 then
        return { numeric }
    end

    local ids = copyUniqueIDs((Raven.SpellIdCache or {})[spellName])
    if C_Spell and C_Spell.GetSpellInfo then
        local ok, info = pcall(C_Spell.GetSpellInfo, spellName)
        if ok and info then
            local id = tonumber(info.spellID)
            if id and id > 0 then
                local found = false
                for _, existingID in ipairs(ids) do
                    if existingID == id then found = true; break end
                end
                if not found then ids[#ids + 1] = id end
            end
        end
    end
    return ids
end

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