if GetLocale() ~= "ruRU" then return end

local addonName = "Raven_Locale_ruRU"
if C_AddOns and C_AddOns.LoadAddOn then
	if C_AddOns.IsAddOnLoaded and C_AddOns.IsAddOnLoaded(addonName) then return end
	pcall(C_AddOns.LoadAddOn, addonName)
else
	if IsAddOnLoaded and IsAddOnLoaded(addonName) then return end
	pcall(LoadAddOn, addonName)
end
