local _, database = ...
if not Raven.isModernUI then return end
Raven.SpellDatabase = database

local interface = select(4, GetBuildInfo())
database.expansion = interface >= 10000 and interface < 20000 and "Forever" or "Midnight"
local locale = GetLocale()
database.locale = (locale == "enGB") and "enUS" or locale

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