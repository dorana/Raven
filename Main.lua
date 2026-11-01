-- Raven is an addon to monitor auras and cooldowns, providing timer bars and icons plus helpful notifications.

-- Main.lua — Addon dispatcher.
-- Creates the shared Raven addon object, version detection flags, and the minimal shared tables
-- that Profile.lua and other shared modules require at file-load time.
--
-- The TOC file selects the engine:
--   Raven.toc        → Main.Modern.lua  (Interface 12.x+, WoW native AuraContainer API)
--   Raven-*.toc      → Main.Classic.lua (Classic era clients, Raven bar/icon engine)

Raven = LibStub("AceAddon-3.0"):NewAddon("Raven", "AceConsole-3.0", "AceEvent-3.0")
local MOD = Raven

-- Expansion version flags (set here so Profile.lua and engine files can read them)
MOD.isVanilla  = LE_EXPANSION_LEVEL_CURRENT == 0
MOD.isTBC      = LE_EXPANSION_LEVEL_CURRENT == LE_EXPANSION_BURNING_CRUSADE
MOD.isWrath    = LE_EXPANSION_LEVEL_CURRENT == LE_EXPANSION_WRATH_OF_THE_LICH_KING
MOD.isCata     = LE_EXPANSION_LEVEL_CURRENT == LE_EXPANSION_CATACLYSM
MOD.isMists    = LE_EXPANSION_LEVEL_CURRENT == LE_EXPANSION_MISTS_OF_PANDARIA
MOD.isClassic  = MOD.isWrath or MOD.isVanilla or MOD.isCata or MOD.isMists or MOD.isTBC
MOD.isModernUI = LE_EXPANSION_LEVEL_CURRENT >= LE_EXPANSION_DRAGONFLIGHT

function MOD.ExpansionIsOrAbove(exp)
	if exp == nil then return false end
	return LE_EXPANSION_LEVEL_CURRENT >= exp
end

function MOD.ExpansionIsOrBelow(exp)
	if exp == nil then return true end
	return LE_EXPANSION_LEVEL_CURRENT <= exp
end

-- Shared tables required by Profile.lua at file-load time.
-- SHIM is populated by Shims.lua; LocalSpellNames is populated by Profile.lua:SetSpellNameDefaults().
MOD.SHIM            = {}
MOD.LocalSpellNames = {}

-- Shared MOD properties required by Conditions.lua, Values.lua, Profile.lua, and the engine files.
-- The Classic engine (Main.Classic.lua) reinitializes these at file-load time too, which is harmless.
MOD.updateOptions     = false
MOD.frame             = nil
MOD.db                = nil
MOD.ldb               = nil
MOD.ldbi              = nil
MOD.LibLDB            = nil
MOD.myClass           = nil
MOD.localClass        = nil
MOD.myRace            = nil
MOD.localRace         = nil
MOD.lockoutSpells     = {}  -- spell school lockout tracking
MOD.classConditions   = {}  -- pre-defined conditions per class (populated by Conditions.lua)
MOD.talents           = {}  -- talent name → table location
MOD.talentList        = {}  -- ordered list of talent names
MOD.runeSlots         = {}  -- DK rune slot cache
MOD.runeCount         = 0   -- current available runes
MOD.runeSpells        = {}  -- DK rune spells
MOD.defaultColors     = {}  -- default spell colors
MOD.generalSpells     = {}  -- general purpose localized colors
MOD.internalCooldowns = {}  -- internal cooldown descriptors
MOD.spellEffects      = {}  -- spell effect descriptors
MOD.lockSpells        = {}  -- spell school lockout test spells
MOD.updateActions     = true
MOD.updateDispels     = true
MOD.knownBrokers      = {}
MOD.brokerList        = {}
MOD.cooldownSpells    = {}
MOD.spellOverrides    = {}
MOD.chargeSpells      = {}
MOD.petSpells         = {}
MOD.professionSpells  = {}
MOD.bookSpells        = {}
MOD.suppress          = true
MOD.combatTimer       = 0
MOD.status            = {}  -- global status cache updated by Conditions each tick

-- DebuffTypeColor was removed as a global in WoW 12.x; provide a fallback so Profile.lua
-- can reference it safely at file-load time on all client versions.
if not DebuffTypeColor then
	DebuffTypeColor = {
		none    = { r = 0.80, g = 0.00, b = 0.00 },
		Magic   = { r = 0.20, g = 0.60, b = 1.00 },
		Curse   = { r = 0.60, g = 0.00, b = 1.00 },
		Disease = { r = 0.60, g = 0.40, b = 0.00 },
		Poison  = { r = 0.00, g = 0.60, b = 0.00 },
		[""]    = { r = 0.80, g = 0.00, b = 0.00 },
	}
end

local L = LibStub("AceLocale-3.0"):GetLocale("Raven")

MOD.defaultLabels = { 0, 1, 10, 30, "1m", "2m", "5m" }
function MOD:GetTimelineLabels()
	return MOD.defaultLabels
end

MOD.Nest_MaxBarConfiguration = 8

MOD.Nest_SupportedConfigurations = { -- table of configurations used in dialogs and layouts
	[1] = { name = L["Right-to-left bars, label left, icon left"], iconOnly = false, bars = "r2l", label = "left", icon = "left" },
	[2] = { name = L["Left-to-right bars, label left, icon left"], iconOnly = false, bars = "l2r", label = "left", icon = "left" },
	[3] = { name = L["Right-to-left bars, label right, icon left"], iconOnly = false, bars = "r2l", label = "right", icon = "left" },
	[4] = { name = L["Left-to-right bars, label right, icon left"], iconOnly = false, bars = "l2r", label = "right", icon = "left" },
	[5] = { name = L["Right-to-left bars, label left, icon right"], iconOnly = false, bars = "r2l", label = "left", icon = "right" },
	[6] = { name = L["Left-to-right bars, label left, icon right"], iconOnly = false, bars = "l2r", label = "left", icon = "right" },
	[7] = { name = L["Right-to-left bars, label right, icon right"], iconOnly = false, bars = "r2l", label = "right", icon = "right" },
	[8] = { name = L["Left-to-right bars, label right, icon right"], iconOnly = false, bars = "l2r", label = "right", icon = "right" },
	[9] = { name = L["Icons in rows, with right-to-left mini-bars"], iconOnly = true, bars = "r2l", orientation = "horizontal" },
	[10] = { name = L["Icons in rows, with left-to-right mini-bars"], iconOnly = true, bars = "l2r", orientation = "horizontal" },
	[11] = { name = L["Icons in columns, right-to-left mini-bars"], iconOnly = true, bars = "r2l", orientation = "vertical" },
	[12] = { name = L["Icons in columns, left-to-right mini-bars"], iconOnly = true, bars = "l2r", orientation = "vertical" },
	[13] = { name = L["Icons on horizontal timeline, no mini-bars"], iconOnly = true, bars = "timeline", orientation = "horizontal" },
	[14] = { name = L["Icons on vertical timeline, no mini-bars"], iconOnly = true, bars = "timeline", orientation = "vertical" },
	[15] = { name = L["Icons with variable width on horizontal stripe"], iconOnly = true, bars = "stripe", orientation = "horizontal" },
}

MOD.BarGroupTemplate = { -- default bar group settings
	enabled = true,
	locked = true,
	merged = false,
	linkSettings = false,
	linkBars = false,
	checkCondition = false,
	noMouse = false,
	iconMouse = true,
	barColors = "Spell",
	bgColors = "Normal",
	iconColors = "None",
	combatTips = true,
	casterTips = true,
	spellTips = false,
	casterLabels = false,
	spellLabels = false,
	anchorTips = "DEFAULT",
	useDefaultDimensions = true,
	useDefaultFontsAndTextures = true,
	useDefaultColors = true,
	useDefaultTimeFormat = false,
	strata = "MEDIUM",
	sor = "A",
	reverseSort = false,
	timeSort = true,
	playerSort = false,
	configuration = 1,
	anchor = false,
	anchorX = 0,
	anchorY = 0,
	anchorLastBar = false,
	anchorRow = false,
	anchorColumn = true,
	anchorEmpty = false,
	growDirection = true,
	fillBars = false,
	segmentBars = false,
	wrap = 0,
	wrapDirection = false,
	snapCenter = false,
	maxBars = 0,
	segmentCount = 10,
	segmentOverride = false,
	segmentSpacing = 1,
	segmentHideEmpty = false,
	segmentAdvanced = false,
	segmentCurve = 0,
	segmentRotate = 0,
	segmentTexture = false,
	segmentFadePartial = false,
	segmentShrinkWidth = false,
	segmentShrinkHeight = false,
	segmentGradient = false,
	segmentGradientAll = false,
	disableBGSFX = false,
	customizeSFX = false,
	shineColor = false,
	sparkleColor = false,
	glowColor = false,
	expireFGBG = false,
	flashPeriod = 1.2,
	flashPercent = 50,
	combatTextExcludesBG = false,
	shineStart = false,
	sparkleStart = false,
	pulseStart = false,
	glowStart = false,
	flashStart = false,
	desatStart = false,
	shineExpiring = false,
	sparkleExpiring = false,
	pulseExpiring = false,
	glowExpiring = false,
	flashExpiring = false,
	desatExpiring = false,
	startEffectTime = 5,
	endEffectTime = 5,
	delayTime = 0,
	combatStart = false,
	combatCriticalStart = false,
	expireMSBT = false,
	criticalMSBT = false,
	combatEnd = false,
	combatCriticalEnd = false,
	combatReady = false,
	combatCriticalReady = false,
	shineReady = false,
	sparkleReady = false,
	pulseReady = false,
	glowReady = false,
	flashReady = false,
	desaturateReadyIcon = false,
	shineEnd = false,
	sparkleEnd = false,
	pulseEnd = false,
	splash = false,
	ghost = false,
	hide = false,
	fade = false,
	bgNormalAlpha = 1,
	bgCombatAlpha = 1,
	mouseAlpha = 1,
	fadeAlpha = 1,
	testTimers = 10,
	testStatic = 0,
	testLoop = false,
	soundSpellStart = false,
	soundSpellEnd = false,
	soundSpellExpire = false,
	soundSpellReady = false,
	soundAltStart = "None",
	soundAltEnd = "None",
	soundAltExpire = "None",
	soundAltReady = "None",
	labelOffset = 0,
	labelInset = 0,
	labelWrap = false,
	labelCenter = false,
	labelAlign = "MIDDLE",
	labelAdjust = true,
	labelAuto = true,
	labelWidth = 100,
	timeOffset = 0,
	timeInset = 0,
	timeAlign = "normal",
	timeIcon = false,
	iconOffset = 0,
	iconInset = 0,
	iconHide = false,
	iconAlign = "CENTER",
	flashTime = 5,
	expirePercentage = 0,
	expireMinimum = 0,
	colorExpiring = false,
	clockReverse = true,
	expireColor = false,
	expireLabelColor = false,
	expireTimeColor = false,
	tickColor = false,
	combatColorStart = false,
	combatColorEnd = false,
	combatColorReady = false,
	colorMSBT = false,
	spellExpireTimes = false,
	spellExpireColors = false,
	desaturate = false,
	desaturateFriend = false,
	disableAlpha = false,
	timelineWidth = 225,
	timelineHeight = 25,
	timelineDuration = 300,
	timelineExp = 3,
	timelineHide = false,
	timelineAlternate = true,
	timelineSwitch = 2,
	timelineTexture = "Blizzard",
	timelineAlpha = 1,
	timelineColor = false,
	timelineLabels = false,
	timelineBorderTexture = "None",
	timelineBorderWidth = 4,
	timelineBorderOffset = 1,
	timelineBorderColor = false,
	timelineSplash = true,
	timelineSplashX = 0,
	timelineSplashY = 0,
	timelinePercent = 50,
	timelineOffset = 0,
	timelineDelta = 0,
	stripeFullWidth = false,
	stripeWidth = 500,
	stripeHeight = 30,
	stripeInset = 0,
	stripeOffset = 0,
	stripeTexture = "Blizzard",
	stripeBarInset = 4,
	stripeBarOffset = 0,
	stripeColor = false,
	stripeAltColor = false,
	stripeCheckCondition = false,
	stripeCondition = false,
	stripeBorderTexture = "None",
	stripeBorderWidth = 4,
	stripeBorderOffset = 1,
	stripeBorderColor = false,
	showSolo = true,
	showParty = true,
	showRaid = true,
	showCombat = true,
	showOOC = true,
	showStealth = true,
	showFocusTarget = true,
	showInstance = true,
	showNotInstance = true,
	showArena = true,
	showBattleground = true,
	showPetBattle = false,
	showOnTaxi = true,
	showSpecialization = "",
	showResting = true,
	showMounted = true,
	showVehicle = true,
	showFriend = true,
	showEnemy = true,
	showNeutral = true,
	showBlizz = true,
	showNotBlizz = true,
	detectBuffs = false,
	detectDebuffs = false,
	detectAllBuffs = false,
	detectAllDebuffs = false,
	filterDebuffTypes = false,
	detectDispellable = false,
	detectInflictable = false,
	detectNPCDebuffs = false,
	detectVehicleDebuffs = false,
	detectBossDebuffs = false,
	detectEffectDebuffs = false,
	detectAlertDebuffs = false,
	detectPoison = false,
	detectCurse = false,
	detectMagic = false,
	detectDisease = false,
	detectOtherDebuffs = false,
	excludeDebuffTypes = true,
	excludeDispellable = false,
	excludeInflictable = false,
	excludeNPCDebuffs = false,
	excludeVehicleDebuffs = false,
	excludeBossDebuffs = false,
	excludeEffectDebuffs = false,
	excludeAlertDebuffs = true,
	excludePoison = false,
	excludeCurse = false,
	excludeMagic = false,
	excludeDisease = false,
	excludeOtherDebuffs = false,
	noHeaders = false,
	noTargets = false,
	noLabels = false,
	headerGaps = false,
	targetFirst = false,
	targetAlpha = 1,
	replay = false,
	replayTime = 5,
	detectBuffTypes = false,
	detectCastable = false,
	detectStealable = false,
	detectMagicBuffs = false,
	detectEffectBuffs = false,
	detectAlertBuffs = false,
	detectWeaponBuffs = false,
	detectNPCBuffs = false,
	detectVehicleBuffs = false,
	detectBossBuffs = false,
	detectEnrageBuffs = false,
	detectTracking = false,
	detectResources = false,
	detectMountBuffs = false,
	detectTabardBuffs = false,
	detectMinionBuffs = false,
	detectOtherBuffs = false,
	excludeBuffTypes = true,
	excludeCastable = false,
	excludeStealable = false,
	excludeMagicBuffs = false,
	excludeEffectBuffs = false,
	excludeAlertBuffs = true,
	excludeWeaponBuffs = false,
	excludeNPCBuffs = false,
	excludeVehicleBuffs = false,
	excludeBossBuffs = false,
	excludeEnrageBuffs = false,
	excludeTracking = true,
	excludeResources = false,
	excludeMountBuffs = false,
	excludeTabardBuffs = false,
	excludeMinionBuffs = true,
	excludeOtherBuffs = false,
	detectCooldowns = false,
	detectBuffsMonitor = "player",
	detectBuffsCastBy = "player",
	detectDebuffsMonitor = "player",
	detectDebuffsCastBy = "player",
	detectCooldownsBy = "player",
	detectSpellCooldowns = true,
	detectTrinketCooldowns = true,
	detectInternalCooldowns = true,
	includeTotems = false,
	detectSpellEffectCooldowns = true,
	detectSpellAlertCooldowns = false,
	detectPotionCooldowns = true,
	detectOtherCooldowns = true,
	detectRuneCooldowns = false,
	detectGlobalCooldown = true,
	detectSharedGrimoires = true,
	detectSharedInfernals = true,
	setDuration = false,
	setOnlyLongDuration = false,
	uniformDuration = 120,
	checkDuration = false,
	minimumDuration = true,
	filterDuration = 120,
	checkTimeLeft = false,
	minimumTimeLeft = true,
	filterTimeLeft = 120,
	showNoDuration = false,
	showOnlyNoDuration = false,
	showNoDurationBackground = false,
	readyReverse = false,
	noDurationFirst = false,
	timeFormat = 6,
	timeSpaces = false,
	timeCase = false,
	filterBuff = true,
	filterBuffLink = true,
	filterBuffSpells = false,
	filterBuffTable = nil,
	filterBuffSpells2 = false,
	filterBuffTable2 = nil,
	filterBuffSpells3 = false,
	filterBuffTable3 = nil,
	filterBuffSpells4 = false,
	filterBuffTable4 = nil,
	filterBuffSpells5 = false,
	filterBuffTable5 = nil,
	filterDebuff = true,
	filterDebuffLink = true,
	filterDebuffSpells = false,
	filterDebuffTable = nil,
	filterDebuffSpells2 = false,
	filterDebuffTable2 = nil,
	filterDebuffSpells3 = false,
	filterDebuffTable3 = nil,
	filterDebuffSpells4 = false,
	filterDebuffTable4 = nil,
	filterDebuffSpells5 = false,
	filterDebuffTable5 = nil,
	filterCooldown = true,
	filterCooldownLink = true,
	filterCooldownSpells = false,
	filterCooldownTable = nil,
	filterCooldownSpells2 = false,
	filterCooldownTable2 = nil,
	filterCooldownSpells3 = false,
	filterCooldownTable3 = nil,
	filterCooldownSpells4 = false,
	filterCooldownTable4 = nil,
	filterCooldownSpells5 = false,
	filterCooldownTable5 = nil,
	showBuff = false,
	showDebuff = false,
	showCooldown = false,
	filterBuffBars = false,
	filterDebuffBars = false,
	filterCooldownBars = false,
	selectAll = true,
	selectPlayer = false,
	selectPet = false,
	selectBoss = false,
	selectDispel = false,
	selectSteal = false,
	selectPoison = false,
	selectCurse = false,
	selectMagic = false,
	selectDisease = false,
	selectEnrage = false,
}
