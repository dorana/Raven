if not Raven.isModernUI then return end

RavenDatabaseDB = RavenDatabaseDB or {}
RavenDatabaseDB.AuraDataCache = RavenDatabaseDB.AuraDataCache or {}
RavenDatabaseDB.SpellIdCache = RavenDatabaseDB.SpellIdCache or {}
local auraDataCache = RavenDatabaseDB.AuraDataCache
local spellIdCache = RavenDatabaseDB.SpellIdCache
for name, ids in pairs(Raven.SpellIdCache or {}) do
    local saved = spellIdCache[name] or {}
    spellIdCache[name] = saved
    for _, id in ipairs(ids) do
        local found = false
        for _, savedID in ipairs(saved) do
            if savedID == id then found = true; break end
        end
        if not found then saved[#saved + 1] = id end
    end
end
Raven.AuraDataCache = auraDataCache
Raven.SpellIdCache = spellIdCache

if Raven.db then
    Raven:ResolveAllSpellLists()
    if Raven.UpdateContainers then Raven:UpdateContainers() end
end

local function containsSecret(value, seen)
    if issecretvalue and issecretvalue(value) then return true end
    if type(value) ~= "table" then return false end
    if seen[value] then return false end
    seen[value] = true
    for key, entry in pairs(value) do
        if containsSecret(key, seen) or containsSecret(entry, seen) then return true end
    end
    return false
end

local function cacheAura(aura)
    if containsSecret(aura, {}) or type(aura) ~= "table" then return end
    local spellID, name = aura.spellId, aura.name
    if type(spellID) ~= "number" or type(name) ~= "string" then return end

    auraDataCache[spellID] = aura
    local ids = spellIdCache[name]
    if not ids then
        spellIdCache[name] = { spellID }
        return
    end
    for _, id in ipairs(ids) do
        if id == spellID then return end
    end
    ids[#ids + 1] = spellID
end

local frame = CreateFrame("Frame")
frame:RegisterEvent("UNIT_AURA")
frame:SetScript("OnEvent", function(_, _, unit, updateInfo)
    if (issecretvalue and issecretvalue(updateInfo)) or type(updateInfo) ~= "table" then return end
    if (issecretvalue and issecretvalue(updateInfo.addedAuras)) or type(updateInfo.addedAuras) ~= "table" then return end
    for _, aura in ipairs(updateInfo.addedAuras) do
        cacheAura(aura)
    end
end)