local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Nazjatar Rep Dude 2 - XP Bar"] = {
285065,
},
["Maintain Brann Summon"] = {
285076,
},
["Enhanced Deep Sea Breeches"] = {
285077,
},
["Enhanced Deep Sea Gloves"] = {
285078,
},
["Enhanced Mistscale Boots"] = {
285079,
},
["Enhanced Mistscale Greaves"] = {
285080,
},
["Enhanced Stormsteel Girdle"] = {
285081,
},
["Enhanced Stormsteel Legguards"] = {
285082,
},
["Enhanced Tempest Boots"] = {
285083,
},
["Enhanced Tempest Leggings"] = {
285084,
},
["Sea Swell"] = {
285118,
287900,
288258,
290692,
290694,
},
["Inky Blackness - Reset"] = {
285137,
},
["Foe Flipper"] = {
285150,
285152,
285153,
},
["Great Hall"] = {
285159,
},
["Stronghold"] = {
285160,
},
["Fortress"] = {
285161,
316605,
},
["Tidal Empowerment Dummy"] = {
285164,
285174,
},
["Objective Complete - Incursions"] = {
285170,
},
["Oblivion Tear"] = {
285180,
285210,
285225,
},
["Detachable Saw Blades"] = {
285191,
},
["Hurl Grasping Bramble"] = {
285219,
285220,
285870,
286149,
286172,
289329,
},
["Mine Layer"] = {
285199,
},
["Might of a Chieftain"] = {
285208,
285216,
},
["Summon Lyana"] = {
285211,
285238,
285262,
285337,
285338,
285935,
285936,
},
["Ride Ash'alah"] = {
285217,
},
["Soul Collected"] = {
285222,
},
["Kill Credit: Training Skill - Large Wildlife"] = {
285235,
},
["Sundering Slam"] = {
285250,
407125,
},
["Holding Orc head"] = {
285260,
},
["Kill Credit: Training Skill - Normal Naga"] = {
285263,
},
["Kill Credit: Training Skill - Large  Naga"] = {
285264,
},
["Kill Credit: Training Skill - Normal Ghost"] = {
285265,
},
["Clean me!"] = {
285273,
},
["Gift Removed"] = {
285278,
297664,
},
["Throw Orc Head"] = {
285282,
},
["Gallywix Getaway Pack"] = {
285283,
285284,
285286,
285287,
285288,
285289,
},
["Spawn Orc Head"] = {
285291,
},
["Frozen Tides"] = {
285302,
285305,
},
["Activating G.P.G."] = {
285293,
285294,
285312,
285313,
285314,
286180,
286181,
286182,
286183,
286184,
286185,
},
["Light the Way"] = {
285295,
285486,
285937,
460269,
},
["Ready to Use the Lantern"] = {
285296,
285487,
285938,
},
["Where He Fel"] = {
285298,
},
["Confronting Bwonsamdi"] = {
285300,
291583,
},
["Embassy Credit"] = {
285303,
285317,
},
["Order Army (DNT)"] = {
285304,
288863,
289217,
},
["Order Fleet (DNT)"] = {
285306,
},
["Launch Next Quest"] = {
285308,
285493,
286592,
287178,
},
["Rakera's Army"] = {
285309,
},
["Shroud of Whispers"] = {
285310,
292590,
292594,
},
["Cancel G.P.G. Aura"] = {
285315,
285316,
},
["Shocking Storm"] = {
285321,
},
["Order Flyers (DNT)"] = {
285320,
},
["Exhuming Remains"] = {
285327,
},
["Kali - Test Channel"] = {
285328,
},
["Zandalari Flyers"] = {
285336,
},
["Mysterious Fog"] = {
285341,
},
["Energizing Wake"] = {
285342,
285348,
},
["Humanizing Potion"] = {
285429,
287431,
290426,
290429,
290685,
},
["Lay Mine"] = {
285344,
285351,
},
["Maddening Eyes of N'Zoth"] = {
285932,
285951,
286110,
295737,
},
["Plague of Fire"] = {
285346,
285347,
285355,
290212,
},
["Storm's Wail"] = {
287144,
},
["Play RTC: [TNW] Tyrande's Darkening Event"] = {
285352,
},
["Play RTC: [TNW] Tyrande's Darkening"] = {
285354,
291099,
},
["Launch Mine"] = {
285356,
},
["Talanji's Aid"] = {
285358,
},
["White Lady's Zenith"] = {
285360,
},
["Talanji & Baine"] = {
285364,
287935,
},
["Summon Talanji Ride (DNT)"] = {
285365,
288348,
288354,
288668,
},
["White-out"] = {
285369,
},
["Electric Wake Freezing Tidepool Absorb Visual"] = {
285371,
},
["B.4.T.T.L.3. Mine"] = {
285377,
1215072,
1216432,
1216433,
},
["Primal Wrath"] = {
285381,
468881,
},
["Kelp Wrapping"] = {
285382,
},
["Dismiss Baine & Talanji"] = {
285387,
},
["Vent Jets"] = {
285388,
318587,
},
["Cancel Baine & Talanji"] = {
285389,
},
["Electromagnetic Field"] = {
285391,
285888,
291142,
291143,
291144,
291145,
},
["Confront the Val'kyr"] = {
285392,
285395,
},
["Cancel Vol'jin"] = {
285396,
},
["Voodoo Link"] = {
285397,
285401,
},
["Oblivion Sphere Exploit Stop"] = {
285398,
285399,
},
["[DNT] GY's test spell"] = {
285400,
},
["Energized Remnant Visual"] = {
285419,
},
["Bwondsamdi's Death Gate"] = {
285421,
285422,
285439,
285480,
},
["Summon Energized Remnant"] = {
285425,
},
["Fire from Mist"] = {
285428,
},
["Heroic Only Monk"] = {
285430,
},
["\"Hidden\" Flame Cannon"] = {
285437,
285440,
294977,
},
["Petrifying Starlight"] = {
285442,
},
["Gift of N'Zoth: Obscurity"] = {
285446,
285457,
285461,
285462,
285465,
285467,
},
["Ring of Ice"] = {
288213,
305501,
},
["Frozen Flow"] = {
285472,
},
["T-Shirt Launcher"] = {
285473,
285474,
},
["Kaja'mite Surge"] = {
285476,
},
["Ferocity of the Skrog"] = {
285483,
},
["Might of the Blackmaw"] = {
285490,
},
["Confronting the Lich King"] = {
285491,
285492,
287930,
},
["Moon Touched"] = {
285496,
},
["Gurubashi Pride"] = {
285500,
},
["Focusing Ruby Visual"] = {
285502,
},
["Arcane Amethyst Visual"] = {
285505,
},
["Abomination Leash"] = {
285510,
},
["Manning a Ballista"] = {
285511,
1234739,
1237386,
1238884,
1238885,
},
["\"Dead of Night\" Begin"] = {
285517,
},
["\"The Dead of Night\" Text Cooldown"] = {
285518,
},
["Vantus Rune: Champion of the Light"] = {
285535,
285553,
},
["Vantus Rune: Grong"] = {
285536,
285554,
},
["Vantus Rune: Jadefire Masters"] = {
285537,
285555,
289195,
289196,
},
["Vantus Rune: Opulence"] = {
285538,
285556,
},
["Vantus Rune: Conclave of the Chosen"] = {
285539,
285557,
},
["Vantus Rune: King Rastakhan"] = {
285540,
285558,
},
["Vantus Rune: High Tinker Mekkatorque"] = {
285541,
285559,
},
["Vantus Rune: Stormwall Blockade"] = {
285542,
285560,
},
["Vantus Rune: Lady Jaina Proudmoore"] = {
285543,
285561,
},
["Unknowable Terror"] = {
285713,
},
["Virmen"] = {
285568,
286187,
},
["Afterburner"] = {
285569,
},
["Withering Shot"] = {
285570,
285866,
},
["\"The Dead of Night\" Start"] = {
285571,
},
["Outline Enemies"] = {
285573,
285574,
},
["Rising Thump Kick"] = {
285579,
},
["Teleport to Zandalari Treasury"] = {
285580,
},
["Heroic Hop"] = {
285581,
},
["_JKL - Test Confirmation Prompt"] = {
285583,
},
["Vargul Male Shield"] = {
285589,
},
["Seal of Bwonsamdi"] = {
285590,
285592,
286664,
286669,
286695,
291156,
},
["Ghost Trap Stealth (DNT)"] = {
285593,
},
["Dark Awakening"] = {
285599,
285807,
286784,
},
["Invis Self"] = {
285601,
},
["Umbral Binding"] = {
285603,
285604,
285605,
285618,
285635,
285636,
286493,
286494,
286517,
},
["Embiggified"] = {
285622,
285841,
285999,
286179,
286230,
287425,
287430,
},
["Val'kyr Ritual"] = {
285625,
},
["Defending Val'kyr Ritual"] = {
285626,
285627,
},
["Cancel all Val'kyr Ritual"] = {
285633,
},
["Spirits of Xuen"] = {
285645,
285647,
286497,
287015,
287016,
},
["Cancel Auras Clean Up"] = {
285648,
291585,
299245,
},
["Dig Up"] = {
285655,
286242,
286244,
286245,
},
["Clear threat from other boat"] = {
285656,
},
["Apetagonizer Core"] = {
285658,
285661,
},
["Kill Credit: Val'kyr Ritual Defended"] = {
285664,
},
["Purning Blade"] = {
285673,
},
["Quizla Sitting On Post (Goblin Female)"] = {
285675,
},
["Purging Darkness"] = {
285677,
},
["Juvenile Daggercap Shark"] = {
285678,
},
["Heating Up!"] = {
285682,
},
["Kick Shark"] = {
285684,
},
["Periodic Energy Check"] = {
285692,
},
["Static Invisibility Matrix"] = {
285693,
285731,
},
["Acid Bomber Spells"] = {
285695,
},
["Ancient Drust Ash Visual (DNT)"] = {
285698,
},
["[DNT] Cosmetic Bruto Passengers"] = {
285705,
},
["Scarlet Herring Lure"] = {
285895,
},
["AI Buff Watcher"] = {
285707,
},
["[DNT] Crowd Scene"] = {
285710,
},
["Translocation Pedestal Visual (Arcane Orb)"] = {
285714,
},
["Cancel Acid Bomber Spells"] = {
285715,
},
["Grain Sack Visual"] = {
285723,
},
["Shard of Vesara"] = {
285729,
},
["Cosmetic - Lava Geyser"] = {
285733,
},
["Cosmetic - Lava Bubble"] = {
285735,
},
["Searing Eclipse"] = {
285738,
285812,
},
["Exit Iron Star (No Teleport)"] = {
285740,
},
["Activate Pedestal"] = {
285744,
},
["\"Dark Ranger Round-up\" Text Cooldown"] = {
285746,
},
["Shift Phase"] = {
285747,
287024,
287056,
291604,
292143,
292496,
303037,
305177,
305178,
305410,
305411,
306300,
306632,
309818,
313648,
317939,
321775,
350756,
413095,
417553,
1275542,
1275543,
},
["Talanji Dismount"] = {
285749,
},
["Fire Ship to Ship Cannons Checker"] = {
285751,
285754,
},
["Play IGC: [TOD] Terror of Darkshore"] = {
285752,
286006,
},
["Cosmetic - Boss Submerged"] = {
285753,
},
["Escape from Tol Dagor"] = {
285755,
290221,
},
["Stand-off"] = {
285758,
},
["Warden's Glaive"] = {
285765,
285766,
285791,
285794,
287048,
},
["8.0 Raid - Uldir - Reorigination Array - Boss Killed Credit"] = {
285767,
},
["Warn Players of Release Seal (Retribution) - Frida"] = {
285768,
},
["Warn Players of Release Seal (Reckoning) - Frida"] = {
285769,
},
["Warn Players of Blinding Faith"] = {
285771,
},
["Summon Usha Eyegouge"] = {
285772,
285778,
},
["Conversation: Megs and Morton's Plan"] = {
285781,
},
["Becoming Proudmoore"] = {
285783,
285796,
286083,
},
["Goblin Tracker"] = {
285784,
},
["Temp Kill Credit"] = {
285785,
},
["Gob Squad Detection"] = {
285786,
285787,
285788,
285789,
},
["Attack Orders"] = {
285790,
},
["Water Speed Control"] = {
285797,
},
["Avatar Slayer"] = {
285798,
},
["Target Flag"] = {
285800,
285801,
286098,
286099,
},
["Marker Flag Ping"] = {
285802,
},
["Azerite Extractor"] = {
285806,
285848,
},
["Goblin Poker"] = {
285809,
285824,
},
["Revealing"] = {
285810,
331999,
1220772,
},
["Deploy Extractor"] = {
285811,
285850,
},
["Call Undying Guardian"] = {
285820,
286165,
},
["Real Big Power: Cosmetic Phase"] = {
285830,
},
["Extract Azerite"] = {
285836,
285837,
285856,
},
["Leader's Morale"] = {
285838,
},
["Jump Starting"] = {
285839,
285845,
},
["Guards Near"] = {
285847,
285849,
285851,
285852,
285872,
},
["Extracting Azerite"] = {
285854,
},
["Debilitating Kick"] = {
285855,
286486,
},
["High Kick"] = {
285857,
},
["Grong's Grotto"] = {
285863,
},
["Ride AMMOD"] = {
285864,
285865,
285914,
288468,
288471,
288476,
288583,
288584,
288585,
288586,
288591,
},
["Maiev's Melee Range"] = {
285869,
},
["Grong is Near"] = {
285876,
},
["Mind Wipe"] = {
287931,
},
["Credit - Soul Absorbed"] = {
285886,
},
["Soul Energy Big Fill"] = {
285887,
},
["Wild Maul"] = {
285893,
285894,
289489,
},
["Xal'atath Fed"] = {
285896,
},
["Vantus Rune: The Restless Cabal"] = {
285897,
285900,
},
["Vantus Rune: Uu'nat, Harbinger of the Void"] = {
285898,
285901,
},
["Hide Boat Ride NPCs"] = {
285899,
},
["Teleport Pad"] = {
285905,
286160,
286162,
286200,
397264,
1213592,
1213609,
},
["[DNT] Ping"] = {
285906,
285908,
299183,
305775,
368423,
368561,
368562,
368873,
369027,
369315,
369430,
369464,
396946,
396947,
396949,
396950,
396951,
396952,
396953,
396955,
396956,
412039,
418511,
419080,
420352,
421477,
423553,
424971,
428989,
434746,
435212,
435463,
435542,
441719,
441787,
442203,
443647,
445953,
445954,
445956,
456615,
456917,
457350,
457647,
457649,
459661,
459862,
463757,
467845,
467846,
467847,
468505,
468533,
469581,
1214365,
1214366,
1214942,
1221924,
1222885,
1225659,
1227021,
1227067,
1237914,
1238927,
1250911,
1254045,
1254068,
1254069,
1254091,
1256538,
1256539,
1256797,
1258859,
1260238,
1266334,
1266672,
1279702,
1300522,
1300700,
1300726,
1302389,
1306078,
},
["Blessing of the Night Warrior"] = {
285907,
290834,
},
["Blight Visual"] = {
285909,
},
["Kill Credit + Teleport"] = {
285912,
},
["Telaamon Duel"] = {
285913,
},
["Tired Stance"] = {
285920,
285922,
},
["Overhead Curveball"] = {
285921,
},
["Water Channel Omni"] = {
285934,
},
["Placing Explosives"] = {
285943,
},
["Air Channel Omni"] = {
285946,
},
["Soul Missile (DNT)"] = {
285947,
},
["Fire Channel Omni"] = {
285952,
288781,
},
["Marker Flag"] = {
285955,
},
["Flag Taunt"] = {
285956,
},
["Horde Crate Visual"] = {
285957,
},
["Straight, No Chaser"] = {
285959,
290186,
},
["Summon Grong"] = {
285960,
287170,
},
["Exit (DNT)"] = {
285961,
285992,
290204,
290205,
290206,
},
["Dust Cloud Impact (Massive)"] = {
285967,
},
["WIP Trap Announce"] = {
285969,
},
["Zandalari Army"] = {
285970,
},
["Shattered Bark"] = {
285971,
},
["Spam Buster Cannon"] = {
285972,
},
["Boon of the Loas"] = {
285974,
},
["Earth Channel Omni"] = {
285977,
},
["Kill Credit: Hopper Phase Survived"] = {
285983,
},
["Shared - Arena - On Match End - Both Teams"] = {
285984,
},
["Shared - Arena - On Match End - Winning Team"] = {
285985,
},
["Shared - Arena - On Match End - Losing Team"] = {
285986,
},
["Worship Cosmetic"] = {
285987,
285988,
},
["Grong"] = {
285990,
286216,
286365,
},
["Finish Ride (DNT)"] = {
285991,
},
["Ferocious Roar"] = {
285994,
285996,
285998,
290574,
456146,
},
["Spirits of Gold"] = {
285995,
},
["Outpost Upgrade: Zul'jan Ruins"] = {
286005,
},
["Hit Me!"] = {
286023,
286553,
287398,
287406,
290477,
295586,
296337,
},
["Channel Gold"] = {
286026,
},
["Bursting Gold"] = {
286033,
286035,
286038,
286039,
},
["WIP Dire Bat Escape Emote"] = {
286036,
},
["Gold Burst"] = {
286040,
},
["Stun Bot High Energy Warning Visual"] = {
286041,
},
["Sanguinated Feast Bunny Cosmetic"] = {
286049,
},
["Sanguinated Feast"] = {
287108,
},
["A Painful Amount of Damage"] = {
286059,
},
["Speak"] = {
286065,
286140,
286247,
286249,
286250,
308215,
},
["Heroes Active Aura"] = {
286076,
},
["Proudmoore No More"] = {
286078,
286151,
},
["Manapoof Link: Gnomeregan"] = {
286079,
},
["Enter Tol Dagor"] = {
286080,
289923,
},
["WIP Stand and Defend Emote"] = {
286088,
},
["Summon Umbric"] = {
286093,
286096,
},
["Summon Kelsey in Tank"] = {
286095,
286097,
288448,
},
["Talk to Warden"] = {
286100,
},
["Marker Reached"] = {
286101,
},
["Waiting"] = {
286102,
286129,
289603,
299579,
299582,
299675,
302680,
308559,
310814,
310843,
310844,
312032,
312033,
312035,
410543,
418803,
431816,
442811,
446913,
446915,
449822,
449832,
449913,
451458,
1252862,
},
["Tampering!"] = {
286105,
},
["Summons Dismount (DNT)"] = {
286112,
},
["Quest Credit: Lornesta Mine Captured"] = {
286113,
288234,
},
["Conversation: Reach the Marker"] = {
286115,
},
["Orange Visual"] = {
286116,
},
["Conversation: Test Intelligence"] = {
286118,
},
["Purge Shadow"] = {
286119,
},
["Kill Credit: Marker Reached"] = {
286120,
},
["Replicating Shadows"] = {
286130,
382506,
},
["Conversation: Test Strength"] = {
286128,
},
["End Barrier"] = {
286132,
},
["Barrier Spawn Spell"] = {
286133,
286137,
287759,
},
["Battleground Bonus Roll"] = {
286134,
},
["Can Transform"] = {
286136,
290258,
},
["Update Abilities"] = {
286141,
},
["Touch of N'Zoth"] = {
286146,
},
["Can See Marker"] = {
286150,
},
["Orange Spanner"] = {
286152,
},
["Conversation: Testing Complete"] = {
286155,
},
["Holding Treasure Sack + Pirate Flag (Kul Tiran Skinny Male)"] = {
286173,
},
["Fogsail Freebooter Banner"] = {
286177,
},
["Calibrating"] = {
440722,
440726,
440727,
458102,
1232058,
1232059,
1232060,
},
["Kill Credit: Core Calibrated"] = {
286188,
},
["Purple Chicken"] = {
286192,
},
["Mega Stun"] = {
286194,
},
["Purple Visual"] = {
286195,
},
["Fogsail Frenzy"] = {
286196,
},
["Banner Aura"] = {
286197,
},
["Use GPG Target Mirror Image"] = {
286198,
286205,
286238,
286240,
},
["Use GPG 1 Target Mirror Image"] = {
286199,
286239,
286243,
},
["Use GPG Target Visual"] = {
286201,
286237,
286241,
},
["Floating Spirit"] = {
286202,
},
["Green Visual"] = {
286214,
},
["Green Spring"] = {
286215,
},
["Yellow Visual"] = {
286217,
},
["Yellow Screw"] = {
286219,
},
["Embiggify"] = {
286220,
286228,
286248,
},
["Blue Visual"] = {
286223,
},
["Blue Cog"] = {
286226,
},
["Light's Decree"] = {
286231,
395605,
},
["PvP Flag - Alliance Cosmetic"] = {
286233,
},
["PvP Flag - Horde Cosmetic"] = {
286234,
},
["Ghost Trap Activated (DNT)"] = {
286236,
},
["Conversation: Marker Reached"] = {
286246,
},
["Waiting: Not Recommended"] = {
286251,
},
["Conversation: Not Recommended"] = {
286252,
},
["Conversation: Noted"] = {
286253,
},
["Waiting: Noted"] = {
286254,
},
["Teleport: Sef Iwen's Sanctum"] = {
286255,
},
["Fogsail Freebooter for a Day"] = {
286257,
},
["Summon Fogsail Freebooter"] = {
286258,
},
["Shield Generator Spawn Visual"] = {
286259,
},
["Lantern Target Visual Mirror Image"] = {
286261,
286264,
286286,
},
["Lantern Target Visual"] = {
286265,
286266,
286287,
286288,
},
["Cap'n Crackers"] = {
286268,
},
["Conversation: He's Big!"] = {
286273,
},
["Fogsail Barrage"] = {
286280,
},
["Shield Generator Killed Debuff"] = {
286282,
},
["Shield Generator Killed Debuff Tester"] = {
286283,
},
["Kill Shield Generator"] = {
286285,
},
["Heavily Damaged"] = {
286289,
},
["Guardian Health Tracker"] = {
286291,
},
["AI Cast - Cannon Barrage"] = {
286293,
},
["Rocket Volley"] = {
286295,
},
["Convincing Blow"] = {
286305,
},
["Sylvanas Departs"] = {
286308,
},
["Summon Mole Machine 01"] = {
286311,
},
["Summon Mole Machine 02"] = {
286312,
},
["Riding a Prototype Bomber"] = {
286323,
},
["Signaling Cannoneers"] = {
286332,
},
["Gladiator's Safeguard"] = {
286342,
288756,
293809,
},
["Waiting: Enough for Now"] = {
286352,
},
["Afraid!"] = {
286363,
},
["Call from the Void"] = {
286371,
287124,
},
["Chill of Death"] = {
1252813,
},
["Scroll Visual"] = {
286376,
},
["Spear Dive"] = {
286377,
286386,
286389,
286391,
},
["Honey Potpie"] = {
286381,
},
["Empyrean Power"] = {
286392,
326732,
},
["Summon Harvester"] = {
286398,
},
["Jaina at 70% Health"] = {
286411,
287968,
},
["Ping Mortar"] = {
286413,
},
["Kill Shield Generator Instakill and Visual"] = {
286417,
},
["Cancel Personal Phase"] = {
286419,
286456,
},
["Starboard Boarding Party"] = {
286421,
},
["Driver Visual"] = {
286422,
},
["Necrotic Core"] = {
286431,
286433,
},
["Whirling Jade Storm"] = {
286436,
},
["Ocean"] = {
286442,
286444,
},
["Nature's Call"] = {
286445,
},
["Light's Fury"] = {
415731,
415735,
415736,
},
["Necrotic Combo"] = {
286450,
289568,
},
["Bot Scramber"] = {
286455,
},
["Conversation: Abort!"] = {
286460,
},
["Energize Bot"] = {
286462,
286463,
286720,
286722,
},
["Deploy Shield Generators"] = {
286465,
},
["Energized Strike"] = {
286473,
},
["Feathers"] = {
302954,
},
["Stun Bot Death Visual"] = {
286479,
},
["Conversation: Enough for Now"] = {
286485,
},
["Harmonious Spirits"] = {
286487,
},
["Summon Cannon Shot"] = {
286506,
},
["Grievous Axe Flurry"] = {
286509,
},
["Quest Accepted"] = {
286515,
},
["Fort Daelin Assassination Phasing"] = {
286522,
},
["Firing Cannon"] = {
286527,
},
["Check if quests accepted (DNT)"] = {
286530,
286933,
305995,
306109,
325586,
},
["Intelligence"] = {
286533,
},
["Conversation: My Choice"] = {
286535,
},
["Summon Tidepriest Soul"] = {
286544,
},
["Summon Tidepriestess Soul"] = {
286545,
},
["Razor Bite"] = {
286546,
},
["Transmute: Herbs to Anchors"] = {
286547,
},
["Light's Judgment (DNT)"] = {
286557,
},
["Talanji's Zephyr"] = {
286564,
286566,
},
["Shades of Disruption"] = {
286567,
},
["Talanji Banish"] = {
286568,
},
["Warsong Gulch Music Horde"] = {
286572,
},
["Nothing Personal"] = {
286579,
},
["Warsong Gulch Music Alliance"] = {
286575,
},
["Scepter Swapped Credit"] = {
286578,
},
["Running for your life!"] = {
286583,
},
["Preparation Music"] = {
286584,
},
["Dance of Chi-Ji"] = {
286586,
325201,
438439,
},
["Hold Spear"] = {
286590,
},
["Cancel Fog (DNT)"] = {
286591,
},
["Zuldazar Attack (DNT)"] = {
286594,
},
["Gigavolt Charge"] = {
286597,
},
["AI Cast - Gyrocopter Bomb"] = {
286598,
},
["Signaling Gyrocopter Pilots"] = {
286599,
},
["Hide Rakera (DNT)"] = {
286600,
288673,
},
["Hide Talanji (DNT)"] = {
286601,
},
["Hide Rokhan (DNT)"] = {
286602,
288670,
},
["Torrential Swell"] = {
286606,
286618,
286619,
286626,
286627,
286629,
287571,
},
["Cancel Hide Rakera (DNT)"] = {
286607,
},
["Cancel Hide Talanji (DNT)"] = {
286608,
},
["Cancel Hide Rokhan (DNT)"] = {
286609,
},
["Cancel Raptor Summon (DNT)"] = {
286610,
},
["Trigger Raal"] = {
286611,
},
["Mole Machine Cosmetics"] = {
286614,
},
["Ride Raal's Pterrordax (DNT)"] = {
286628,
286632,
},
["Sanguinated Dilution"] = {
286630,
},
["Sanguinated Reconstruction"] = {
286631,
},
["Cancel Pterrordax Summon (DNT)"] = {
286634,
},
["Exodar Portal Channel"] = {
286636,
},
["Relics of Power"] = {
286638,
286639,
286642,
286643,
},
["Send Event: Flying Machine Arrives"] = {
286640,
},
["Play Blood Moon Cinematic"] = {
286641,
},
["Sanguinated Invocation"] = {
286644,
},
["Sanguinated Thermo-Degradation"] = {
286647,
},
["Knock forward"] = {
286648,
},
["Sanguinated Chromotography"] = {
286649,
},
["Sanguinated Recalibration"] = {
286651,
},
["Sanguinated Reskinning"] = {
286652,
},
["Sanguinated Alteration"] = {
286654,
},
["Trainned Pterrordax - Exit at Target"] = {
286655,
290081,
},
["Toss Pumpkin"] = {
286661,
286681,
},
["Sanguinated Expulsion"] = {
286665,
},
["Toss Turnip"] = {
286682,
},
["Toss Squash"] = {
286683,
},
["Toss Carrot"] = {
286684,
},
["Invocation of Elune"] = {
286687,
286691,
},
["Spawn Energy Core"] = {
286702,
286712,
},
["Nature Channel Omni"] = {
286705,
},
["Pandaria Portal Channel"] = {
286709,
},
["X-52 Delevitator"] = {
286710,
286711,
286713,
},
["Ruby Visual"] = {
286715,
},
["Opal Visual"] = {
286716,
},
["Cosmetic - Gnome w/ Gun"] = {
286717,
},
["Emerald Visual"] = {
286721,
},
["Topaz Visual"] = {
286723,
},
["Arisen Spirit"] = {
286724,
},
["Mekkatorque Phase Token Dummy"] = {
286728,
},
["Cosmetic - Black Smoke + Fire"] = {
286730,
},
["Fake Attack"] = {
286734,
},
["Anti-Tampering Protocol"] = {
286735,
},
["Embers Fury"] = {
286737,
},
["Ride to Shore"] = {
286738,
},
["Blessing of the Order of Embers"] = {
286739,
},
["Moon Channeling"] = {
286743,
},
["Ping Dissenter: Reason"] = {
286759,
},
["Ping Dissenter: Threaten"] = {
286760,
},
["Ping Dissenter: Attack"] = {
286761,
},
["Kill Credit: Zocalo Dissenter"] = {
286762,
},
["Night Warrior's Wrath"] = {
286777,
289156,
289157,
289159,
},
["Periodic Box Throw"] = {
286781,
},
["Command Bwefya"] = {
286782,
},
["Azerite Munitions"] = {
286783,
286800,
286890,
286918,
},
["Cancel Conversation (DNT)"] = {
286787,
287458,
287479,
},
["Blighted Edge"] = {
286802,
286803,
},
["Brownpaw Heal"] = {
286804,
},
["Diamond Visual"] = {
286806,
},
["Queue for Darkbough"] = {
286808,
},
["Sapphire Visual"] = {
286812,
},
["Queue for Tormented Guardians"] = {
286813,
},
["Queue for Rift of Aln"] = {
286814,
},
["Queue for Arcing Aqueducts"] = {
286815,
},
["Queue for Royal Athenaeum"] = {
286816,
},
["Queue for Nightspire"] = {
286817,
},
["Queue for Betrayer's Rise"] = {
286818,
},
["Queue for Trial of Valor"] = {
286819,
},
["Queue for The Gates of Hell"] = {
286820,
},
["Queue for Wailing Halls"] = {
286822,
},
["Queue for Chamber of the Avatar"] = {
286823,
},
["Queue for Deceiver's Fall"] = {
286824,
},
["Cosmetic - Blue Smoke"] = {
286825,
},
["Queue for Light's Breach"] = {
286826,
},
["Queue for Forbidden Descent"] = {
286827,
},
["Queue for Hope's End"] = {
286828,
},
["Queue for Seat of the Pantheon"] = {
286829,
},
["Amethyst Visual"] = {
286831,
},
["Helchains"] = {
286834,
},
["Conversation: Complaining"] = {
286839,
},
["Queue for Battle for Darkshore"] = {
286850,
},
["Travel to Darkshore"] = {
286852,
},
["Interact (Summon Bon Voyage 6000)"] = {
286853,
286891,
},
["Goblin Rocket - Player (Reverse Cast)"] = {
286858,
},
["Cancel Conversation: Complaining"] = {
286859,
},
["Resonant Cascade"] = {
286861,
286888,
},
["Surging Bionic Bifocals"] = {
286864,
},
["Surging Gearspun Goggles"] = {
286867,
},
["Surging Orthogonal Optics"] = {
286870,
},
["Surging Synthetic Specs"] = {
286873,
},
["Cannonade"] = {
286876,
286885,
286892,
},
["Force React: Terrace of the Chosen"] = {
286879,
},
["Kill Credit: Prelate Kaj'ra"] = {
286893,
},
["Kill Credit: Terrace Priest"] = {
286895,
},
["Kill Credit: Terrace Dissenter"] = {
286896,
},
["Flame Vial"] = {
286898,
},
["Elemental Focus"] = {
286899,
},
["Volatile Geyser"] = {
286902,
286903,
},
["Trigger Weapon"] = {
286908,
},
["Void Channel Omni"] = {
286909,
286910,
},
["Interact (Summon Pozzik's Experimental Bomber)"] = {
286912,
287186,
},
["Drew Test"] = {
358608,
},
["Tidal Alchemist Stone"] = {
286921,
},
["Captain Hartford"] = {
286924,
},
["Pozzik's Bomber - Player (Reverse Cast)"] = {
286925,
},
["Dominate Elemental"] = {
286927,
290658,
},
["Rare"] = {
286928,
396396,
},
["Pterrordax Fly to String ID Point"] = {
286929,
},
["Lost Memory"] = {
286930,
286937,
286939,
286941,
287003,
},
["Rare Elite"] = {
286931,
},
["Warn Players of Release Seal (Retribution) - Ra'wani"] = {
286934,
},
["Warn Players of Release Seal (Reckoning) - Ra'wani"] = {
286935,
},
["Paladin Dummy Retribution Warning"] = {
286936,
},
["Paladin Dummy Reckoning Warning"] = {
286938,
},
["Warmachine Cosmetics"] = {
286940,
},
["Explosion Medium"] = {
286942,
},
["Heritage of the Bronzebeard"] = {
286946,
290845,
},
["Heritage of the Sin'dorei"] = {
286948,
290839,
},
["Tectonic Thunder"] = {
286967,
286976,
},
["Rp Start Credit"] = {
286950,
290135,
},
["Rp Done Credit"] = {
286951,
297056,
298340,
},
["Quill Spikes"] = {
286953,
290480,
},
["Titan Murloc"] = {
286955,
},
["Elemental Regeneration"] = {
286956,
},
["Teleport to Darkshore"] = {
286957,
286958,
286959,
286960,
286961,
286962,
433020,
},
["Command Water Elemental"] = {
286970,
},
["Gale Blast"] = {
286973,
323777,
},
["Lost Memory 1"] = {
286977,
},
["Omnibot Aura"] = {
286982,
},
["Water Gun Aura"] = {
286983,
},
["Lost Memory 2"] = {
286984,
},
["Lost Memory 3"] = {
286985,
},
["Lost Memory 4"] = {
286986,
},
["Army Leaves (DNT)"] = {
286990,
},
["Tidal Fist"] = {
286997,
},
["Cargo Bot Aura"] = {
287001,
},
["Failure!"] = {
287005,
},
["Finish Water Fight (DNT)"] = {
287006,
},
["Cancel Water Elemental Summon (DNT)"] = {
287007,
287219,
288903,
288912,
289946,
289947,
},
["Bomb Throw"] = {
287021,
},
["Spawn Shield Visual"] = {
287025,
},
["Feeling Sick"] = {
287027,
},
["Coin Sweep"] = {
287037,
405491,
},
["Guide the Void"] = {
287050,
},
["Tempestion Weather"] = {
287051,
},
["Fury of Xuen"] = {
287062,
287063,
396166,
396167,
396168,
440833,
},
["Black Arrows"] = {
287069,
},
["Tol Dagor Departure"] = {
287065,
1216229,
1217895,
},
["Hoard Power"] = {
287070,
},
["Hoarded Power"] = {
287071,
375796,
},
["Liquid Gold"] = {
1218155,
1303397,
},
["Xal'atath Command"] = {
287076,
},
["Citizens Brigade Member"] = {
287079,
},
["Frozen Fissure"] = {
287084,
},
["Placing Wood"] = {
287085,
},
["Ghost Trap Periodic Search (DNT)"] = {
287086,
},
["Placing Silk"] = {
287088,
},
["Placing Runic Power Core"] = {
287089,
},
["Control Battlebeast"] = {
287090,
287091,
305069,
},
["Inspire Wisp"] = {
287092,
},
["Dire Consequences"] = {
287097,
},
["Hunter Net"] = {
287094,
},
["Tame Bear"] = {
287095,
},
["Heart Strings"] = {
287104,
287105,
287106,
},
["Warn Players of Ire of the Deep - Laminaria"] = {
287107,
},
["Dread Reaping"] = {
287109,
287116,
},
["Miscalculated Teleport"] = {
287114,
},
["Emergency Repairs"] = {
287118,
362308,
432837,
1218295,
},
["[DNT] Visibility Aura - Talanji"] = {
287121,
},
["Golem Assembly FX (DNT)"] = {
287123,
},
["[DNT] Cancel Vis + Send eVent"] = {
287128,
},
["[DNT] Kill Credit, Despawn Clones, Cancel Conversation"] = {
287131,
},
["Vehicle Riding Aura"] = {
287132,
299263,
},
["Calling Reinforcements"] = {
287133,
332076,
},
["Diving Helmet Loaner"] = {
287137,
356076,
},
["Cannon Aura"] = {
287138,
},
["Mortal Combat"] = {
287143,
},
["Right of Safe Passage"] = {
287146,
},
["[DNT] Pa'ku Priest Blessing"] = {
287149,
},
["Prototype Bomber Gun"] = {
287150,
287157,
438302,
},
["Pilot Submarine"] = {
287151,
},
["[DNT] Akunda Priest Blessing"] = {
287153,
},
["[DNT] Bwonsamdi Priest Blessing"] = {
287154,
},
["[DNT] Krag'wa Priest Blessing"] = {
287155,
},
["[DNT] Kimbul Priest Blessing"] = {
287156,
},
["[DNT] Gonk Priest Blessing"] = {
287158,
},
["King Rastakhan P1 -> P2 Conversation"] = {
287165,
},
["Proudmore Gryphon - Exit at End"] = {
287166,
},
["Ammo Rack Explosion"] = {
287168,
},
["Infuse da Voodoo"] = {
287173,
287182,
},
["Finish Blood Gate Fight (DNT)"] = {
287176,
},
["Communing with the Wind"] = {
287177,
},
["Cancel Battlebeast (DNT)"] = {
287180,
},
["Shattrath Portal Channel"] = {
287187,
288540,
},
["Port Boarding Party"] = {
287188,
},
["Azsuna Portal Channel"] = {
287193,
288451,
},
["Absolution Combat Area"] = {
287195,
},
["Generic Pointer Arrow"] = {
287196,
},
["Footman Guardian"] = {
287197,
},
["Fire Torpedo"] = {
287201,
},
["Credit - Highborne Relic Destroyed"] = {
287206,
},
["Golem Assembled Event (DNT)"] = {
287211,
},
["Pollen-Coated Swarm Cosmetic"] = {
287212,
},
["The Hunt for Sylvanas: Tobias Mistmantle Guardian Aura"] = {
287217,
},
["A.M.O.D Artillery Fire"] = {
287228,
},
["Domination Helmet"] = {
287231,
},
["Aqueous Dilution"] = {
287234,
},
["Aqueous Reconstruction"] = {
287235,
},
["Prototype Weaponry"] = {
287246,
},
["Wavecrest Gryphon - Exit at End"] = {
287249,
},
["Bound Yeti"] = {
287252,
},
["Mana Font"] = {
287259,
287260,
},
["Glimmer of Light"] = {
287269,
414593,
},
["Aqueous Invocation"] = {
287270,
},
["Aqueous Chromotography"] = {
287271,
},
["Aqueous Recalibration"] = {
287272,
},
["Aqueous Reskinning"] = {
287273,
},
["Aqueous Alteration"] = {
287274,
},
["Cosmetic - Gnomish Mind Control Cap"] = {
287278,
},
["Aqueous Thermo-Degradation"] = {
287279,
},
["Frostwhelp's Indignation"] = {
287303,
287331,
287334,
377251,
},
["Vial of Obfuscation"] = {
287288,
},
["Clone Ping Nearby Clones - Cancel Ritual Beams"] = {
287290,
},
["Hunger for the End"] = {
287291,
287292,
},
["Wind Up"] = {
465120,
465127,
465128,
466715,
469675,
},
["N'Zoth's Realm"] = {
287298,
},
["Illuminate"] = {
287299,
292878,
294468,
294469,
294470,
417970,
417971,
},
["Turn of the Tide"] = {
287302,
},
["Play Blood Moon"] = {
287304,
},
["Clone Ping Nearby Clones - Despawn Bunny"] = {
287306,
},
["Illuminated"] = {
287307,
1273512,
},
["Twilight Reagent Visual"] = {
287311,
},
["Siege Player Monitor"] = {
287315,
},
["Cancel Horde cannoneers (DNT)"] = {
287317,
},
["Summon: Tiki Army (Bunny)"] = {
287318,
},
["Listen for Blood Lust"] = {
287323,
287324,
},
["Tiki Army - Reverse Cast Ride Aura (Ritual)"] = {
287327,
},
["Defense Rocket"] = {
287329,
287335,
},
["Inevitable End"] = {
287333,
288576,
454434,
},
["Blood Moon"] = {
287339,
355995,
360258,
},
["Teleport to Summoner"] = {
287344,
},
["Tiki Army"] = {
287346,
},
["Cancel Vehicle Auras + Teleport"] = {
287351,
290147,
},
["Summon: Tiki Army (Mask of Spirits)"] = {
287352,
},
["Examine"] = {
287354,
301174,
301187,
316350,
323998,
327321,
347872,
355104,
355105,
386618,
386644,
1214936,
1233653,
1260750,
},
["Infested Grunt"] = {
287358,
},
["Summon: Tiki Army (Mask of Shadows)"] = {
287359,
},
["Summon: Tiki Army (Mask of Power)"] = {
287361,
},
["Proctor"] = {
287364,
287366,
287367,
287495,
288317,
288323,
},
["Shadow Slice"] = {
361057,
362653,
362654,
},
["Oppressive Power"] = {
287370,
},
["Bastion of Might"] = {
287378,
287379,
},
["Summon Resources"] = {
287382,
287532,
287533,
287534,
},
["Summon Iron"] = {
287387,
287388,
287389,
287390,
},
["Vile Rune"] = {
287391,
},
["Placeholder RTC Announce"] = {
287399,
287407,
287416,
352290,
352291,
355478,
},
["AI - High Value Target"] = {
287400,
},
["Command Peon"] = {
287401,
287403,
},
["Armor-Penetrating Rocket Launcher"] = {
287408,
},
["Mask of Shadows"] = {
287409,
},
["Interrupt"] = {
287410,
324694,
},
["Boralus Portal Channel"] = {
287413,
},
["Purifying Rune"] = {
287414,
},
["Fallen Soldier Visual"] = {
287415,
},
["Void Tunnel"] = {
287423,
},
["Climb"] = {
287428,
288445,
291200,
299545,
311726,
311727,
311731,
334234,
334242,
337589,
347549,
398273,
449796,
449802,
465806,
465814,
466610,
466611,
466613,
468800,
1215418,
1297639,
},
["Mask of Spirits"] = {
287429,
},
["Silvermoon Portal Channel"] = {
287432,
},
["Frozen Beam"] = {
375573,
},
["Chaotic Displacement"] = {
287438,
290369,
291146,
},
["Potion of the Unveiling Eye"] = {
287447,
},
["Change Seats (DNT)"] = {
287451,
},
["Mask of Power"] = {
287462,
},
["Maintain Phase"] = {
287463,
},
["Command Mines"] = {
287464,
},
["Shadow of Elune"] = {
287468,
287471,
},
["Prayer for the Fallen"] = {
287469,
},
["Zandalar Portal Channel"] = {
287470,
},
["Supplies Turned In"] = {
287474,
287572,
},
["Supplies Dropped"] = {
287475,
287477,
287483,
},
["Horde Cannoneers Firing (DNT)"] = {
287488,
},
["Supplies 1"] = {
287491,
},
["Supplies 2"] = {
287492,
},
["Recipe: Iwen's Enchanting Rod"] = {
287499,
},
["Supplies 3"] = {
287500,
},
["Supplies 4"] = {
287501,
},
["Supplies 5"] = {
287502,
},
["Alpha Tiger"] = {
287503,
287504,
},
["Wind Waker"] = {
287506,
290500,
290501,
357633,
},
["Unnatural Surge"] = {
287511,
},
["Scorched Bark"] = {
287520,
},
["Explosives Pack"] = {
287530,
},
["Summon Tidal Fury"] = {
287536,
},
["Plagued Bog"] = {
287539,
288483,
},
["Hurl Blight"] = {
287541,
287542,
},
["Summon Plagueling"] = {
287551,
287552,
287553,
},
["Water FX"] = {
287567,
},
["[DNT] Despawn Personal Phase"] = {
287569,
321872,
350823,
362570,
397728,
},
["Test Reputation"] = {
287570,
},
["Goblin Landing"] = {
287574,
},
["Dismiss Peon"] = {
287578,
289253,
289275,
},
["Push Pages"] = {
287579,
},
["[DNT] Preload Personal Phase"] = {
287583,
},
["Blood Orb"] = {
287593,
},
["Summon V-1337 Sentry"] = {
287595,
},
["Command Deckhand"] = {
287596,
287597,
},
["Gyrocopter's Chains"] = {
287598,
},
["Pressure Points"] = {
287599,
450432,
457389,
},
["Driving a Spider Tank"] = {
287600,
},
["Rocket Launcher Self-Destruct"] = {
287601,
},
["Ancients' Bulwark"] = {
287605,
},
["Fists of Insane Fury"] = {
287606,
},
["Rocket Launcher Self-Destruct Targeting"] = {
287607,
},
["Uprooted"] = {
287608,
},
["Superior Gnomish Engineering"] = {
287614,
},
["Path of Niuzao"] = {
287615,
287616,
287623,
},
["Waiting for Niuzao"] = {
287617,
},
["Xal'atath Comment"] = {
287620,
},
["Summon Tamed Ravasaur"] = {
287621,
},
["Animate"] = {
287624,
287629,
307951,
307970,
307972,
309410,
318069,
327108,
328112,
328174,
347749,
1311855,
},
["Grasp of Frost"] = {
1292206,
1297953,
},
["Tree Regrowth Phase One"] = {
287627,
},
["Azerite Vacuumizer"] = {
287630,
287690,
},
["Apothecary's Concoctions"] = {
287633,
},
["Rail Shot"] = {
287632,
287666,
},
["Chaos Shards"] = {
287656,
287658,
287660,
387386,
387390,
},
["Ping Jaina to Start RP Leaving Docks"] = {
287641,
},
["Rp Depart Event Trigger for Okri and Taelia"] = {
287647,
},
["Echoing Blades"] = {
287650,
287653,
},
["Enter the Vision of N'Zoth"] = {
287655,
287991,
294620,
294651,
302608,
305200,
},
["Endless Hunger"] = {
287664,
287665,
287668,
287669,
287674,
297294,
362581,
362582,
},
["Turbo Fists"] = {
287681,
},
["Naga Form"] = {
287684,
},
["Summon Zekhan"] = {
287694,
287698,
},
["Credit - Fuel Full"] = {
287695,
},
["Superior Stratagem"] = {
287700,
287701,
},
["Rain Heavy"] = {
287702,
},
["Get in Smuggler's Boat"] = {
287704,
},
["Surging Shots"] = {
287711,
287715,
336869,
391559,
391561,
},
["Catching a Ride"] = {
287709,
},
["[DNT] Clear All"] = {
287716,
287726,
287728,
287738,
287753,
292340,
294506,
295562,
310671,
421184,
422663,
429470,
435279,
},
["Death Denied"] = {
287719,
287722,
287723,
352950,
352951,
352952,
354527,
},
["[DNT] Summon Prey of Krag'wa"] = {
287725,
},
["[DNT] Summon Talanji"] = {
287727,
},
["[DNT] Summon Spawn 01"] = {
287734,
},
["[DNT] Summon Spawn 02"] = {
287735,
},
["[DNT] Summon Spawn 03"] = {
287736,
},
["[DNT] Summon Spawn 04"] = {
287737,
},
["Cosmetic - Lamp Post Aura"] = {
287741,
287743,
287746,
},
["Sanity - Power Bar"] = {
287742,
319942,
321135,
321140,
321398,
},
["[DNT] Frog Tracker"] = {
287744,
},
["Force Orb"] = {
287747,
},
["[DNT] Completion Ping"] = {
287748,
287936,
294399,
339764,
1284362,
},
["[DNT] Summon Controller"] = {
287752,
1318237,
1318242,
1318252,
1318253,
1318254,
1318273,
1318274,
1318275,
},
["[DNT] Summon Start"] = {
287754,
},
["Rider Visual"] = {
287755,
},
["Trogg Transform"] = {
287756,
287758,
290530,
},
["Thunderaan's Fury"] = {
287801,
287802,
},
["N'Zoth's Awareness"] = {
287769,
301125,
},
["Reverse Harm"] = {
342928,
372163,
372204,
372215,
},
["Get out!"] = {
287772,
},
["Arcanic Pulsar"] = {
287784,
287790,
305179,
},
["Ancient Ankh Talisman"] = {
287777,
287778,
287786,
},
["Cosmetic Sparks"] = {
287776,
288139,
288154,
292560,
339898,
},
["Lightning Ritual"] = {
287779,
287783,
},
["Ice Bridge Crossing"] = {
287782,
},
["Objective Complete - Incursions (Update Auras/Phase)"] = {
287785,
},
["Goblin Fuel Pump"] = {
287787,
},
["Goblin Gun"] = {
287791,
466973,
466974,
},
["Switch Hitter"] = {
287805,
287808,
287809,
287810,
287811,
},
["Infest Mole Machine"] = {
287812,
},
["Breach Hull"] = {
287814,
288268,
},
["Blightspray"] = {
287815,
},
["Fight or Flight"] = {
287821,
287827,
},
["Krag'wa's Will"] = {
287819,
},
["[DNT] Periodic Decrease Scale"] = {
287820,
},
["Terror of the Mind"] = {
287828,
},
["[DNT] Transition Visual"] = {
287823,
287892,
287893,
287894,
312423,
},
["[DNT] Fade From Black"] = {
287824,
300473,
},
["[DNT] Mod Scale -10% Stacking"] = {
287826,
},
["Secret Infusion"] = {
287830,
388491,
388496,
},
["Jury-Rigged Hand Cannon"] = {
287868,
},
["Marker Flag Visual"] = {
287839,
288474,
},
["Bwonsamdi's Pact"] = {
287840,
287849,
288375,
288383,
288385,
288389,
288684,
288685,
288686,
288692,
289876,
289877,
289878,
289879,
289880,
289881,
289882,
289883,
289884,
290024,
},
["Bwonsomdi's Pact"] = {
287841,
},
["Goblin Rockets"] = {
287847,
289280,
},
["Megga Cannon"] = {
287854,
287855,
287881,
},
["Valtrois gestures"] = {
287865,
287866,
},
["Shrine of Shadows"] = {
287869,
},
["Voldunai Banner"] = {
287871,
},
["Death Rift"] = {
287872,
288048,
289893,
319126,
},
["Voldunai Frenzy"] = {
287873,
},
["Siege!"] = {
287878,
},
["[DNT] Combat Ping"] = {
287879,
305676,
},
["[DNT] Dummy Ping Periodic"] = {
287880,
},
["Storm's Empowerment Dummy"] = {
287883,
287884,
},
["GMOD Damaged - (STM)"] = {
287886,
287888,
},
["Storm's Empowerment"] = {
287887,
},
["Greater Storm's Empowerment"] = {
287889,
},
["Burninate!"] = {
287895,
},
["Pushing a button"] = {
287897,
287899,
},
["Blade Swipe"] = {
287926,
},
["Signal Exploding Sheep"] = {
287929,
},
["Vulpera for a Day"] = {
287932,
},
["Summon Vulpera"] = {
287933,
},
["Nature's Salve"] = {
287940,
},
["Mighty Winds"] = {
287939,
},
["Might Winds"] = {
287941,
287946,
},
["[DNT] Talanji Force Cast"] = {
287944,
},
["Shiny"] = {
287945,
},
["Ultimate Retribution"] = {
287947,
290786,
355614,
},
["[DNT] Credit Delay"] = {
287949,
},
["[DNT] Kill Credit + Ping Talanji"] = {
287951,
},
["[DNT] Windwrap State"] = {
287969,
},
["Summon Dust Devil"] = {
287971,
},
["AI Cast - Dousing Totem"] = {
287977,
},
["Dousing Totem"] = {
287979,
},
["Ping Rosaline to Start RP Leaving landing"] = {
287980,
},
["Rp Depart Event Trigger for NPCs by Rosaline"] = {
287981,
},
["Onu's Roots"] = {
287983,
},
["Dousing Streams"] = {
287984,
},
["Tranquil Growth"] = {
287986,
},
["Warn Players of Catastrophic Tides- Laminaria"] = {
287987,
},
["Drumming"] = {
287992,
1301398,
1315981,
},
["Horrific Mist"] = {
287994,
},
["Baby Zandalari Raptor"] = {
287996,
},
["Ascended"] = {
287998,
296484,
},
["Ping Plumeria Freed"] = {
288001,
},
["N'Zoth Whisper"] = {
288002,
288005,
300022,
300023,
315395,
315396,
315520,
315521,
315645,
315647,
316737,
317375,
317377,
317380,
},
["Aviah - Exit at End"] = {
288007,
},
["Corsair Picker"] = {
288013,
},
["Deadly"] = {
288017,
},
["Sorcerous"] = {
288018,
},
["Wailing"] = {
288019,
},
["Chaotic"] = {
288020,
},
["Diamond Barrier"] = {
288024,
295643,
},
["Player Enters Dungeon"] = {
288025,
},
["Wild Berry Bread"] = {
288027,
288028,
},
["Seasoned Steak and Potatoes"] = {
288030,
288032,
},
["A Frozen Path Through Time: On Aura Removed Start Quest"] = {
288031,
},
["Devour Magic Pet Cast"] = {
288035,
},
["Cosmetic - Chef's Hat visual for Ghoul"] = {
288036,
},
["Marked Target"] = {
288037,
288038,
},
["Surging Elemental"] = {
288045,
},
["Spell Lock Pet Cast"] = {
288047,
},
["Surging Water Droplet"] = {
288052,
},
["Unbridled Ferocity"] = {
288060,
389603,
},
["Ire of the Deep Targeting Aura (No Players)"] = {
288069,
},
["Lying In Wait"] = {
288146,
288158,
288202,
302331,
},
["Cold Steel, Hot Blood"] = {
288084,
288085,
288087,
383959,
383978,
},
["Chaos Meteor"] = {
288081,
288082,
},
["Rastkhan Room Light"] = {
288088,
},
["Hide Myself"] = {
288089,
},
["Rastkhan Room Dark"] = {
288092,
},
["Summon Sandstorm Elemental"] = {
288093,
},
["Blight Rupture"] = {
289163,
},
["Blink to Intermission Spot"] = {
288096,
289886,
},
["COSMETIC - Bonfire W/ Smoke  (1.0, Low Performance) (DNT)"] = {
288107,
},
["Grounding Roots"] = {
288108,
},
["Ire of the Deep Orb Visual"] = {
288110,
},
["Icecrown Arrival Aura"] = {
288112,
},
["Searing Beak"] = {
466064,
1283541,
},
["Quick Thinking"] = {
288125,
},
["Cosmetic - ChannelCastOmni Breakable (Mage - Fire)"] = {
288130,
},
["Disable Stun Bot"] = {
288132,
},
["Cosmetic - ChannelCastOmni Breakable (Warlock - Fire)"] = {
288134,
},
["Jailor of the Damned - Abandon"] = {
288135,
},
["Cosmetic - ChannelCastOmni Breakable (Shaman - Lightning)"] = {
288136,
},
["On the Strider (DNT)"] = {
288137,
},
["A Burning Path Through Time: On Aura Removed Start Quest"] = {
288138,
},
["Pterrordax - Exit at End"] = {
288140,
},
["Dragon Claws"] = {
288149,
},
["Tested"] = {
288151,
342264,
},
["Place Lantern"] = {
288155,
288157,
288512,
},
["R.A.G.E."] = {
288156,
288286,
288295,
290048,
290722,
290723,
},
["Azerite Weakness"] = {
288159,
},
["Remove All Visuals"] = {
288160,
},
["Passive"] = {
288161,
288177,
288178,
288179,
288180,
288181,
302612,
302793,
424283,
428569,
},
["Abandon Quest (DNT)"] = {
288163,
339501,
343773,
344209,
},
["Equipped Cannons"] = {
288168,
},
["Frigid Wake"] = {
288170,
},
["Potion of Shifting States"] = {
288176,
},
["Potion of Durability"] = {
288182,
},
["Replace Unarmed with Monk Offense"] = {
288185,
},
["Mark of the Storm"] = {
288190,
288192,
},
["Mark of the Seas"] = {
288191,
288195,
},
["Bwonsamdi's Bargain Fulfilled"] = {
288194,
},
["Stop Manning Cannon"] = {
288208,
},
["Death Rites Ritual"] = {
288217,
328362,
},
["A Shattered Path Through Time: On Aura Removed Start Quest"] = {
288222,
},
["Talk to Jaina Credit"] = {
288224,
},
["A Shrouded Path Through Time: On Aura Removed Start Quest"] = {
288225,
},
["Supply Explosives"] = {
288236,
},
["Spawn of Laminaria Controller"] = {
288245,
},
["The Brassbolts Special"] = {
288272,
},
["Steam Leak"] = {
288271,
},
["Archmage of Ice"] = {
288274,
},
["Spoils of War"] = {
288275,
},
["Full Speed Ahead"] = {
288279,
},
["Arctic Ground"] = {
288408,
288409,
288510,
},
["Loose Panel"] = {
288299,
},
["Bursting Bones"] = {
288306,
288316,
288318,
},
["Plague Spreader"] = {
288314,
},
["Fixing Teleporter"] = {
288326,
},
["Kimbul's Razor Claw"] = {
288330,
288332,
288333,
},
["Kaz's Rusty Goren Attractor"] = {
288335,
},
["Summon Goren"] = {
288336,
},
["Glacial Ray"] = {
288347,
288400,
300083,
},
["Goren Pile!"] = {
288346,
},
["Summon Rokhan  Ride (DNT)"] = {
288349,
},
["Cancel Hide Talanji  (DNT)"] = {
288350,
},
["Cancel Hide Rokhan  (DNT)"] = {
288351,
},
["Play Scene - Shen-zin Su"] = {
288353,
},
["Summon Crawler Mine Pet"] = {
288357,
},
["WQ05 Aura: Is In Quest Area"] = {
288361,
},
["The Brassbolts Special Ready"] = {
288362,
},
["Water Check"] = {
288369,
288370,
},
["Umbral Havoc"] = {
288381,
288382,
},
["Arcane Magic"] = {
288398,
288399,
},
["Ability Callout Corsair on the Port Side"] = {
288401,
288405,
},
["Citizen Brigade - Orc Mask"] = {
288402,
},
["Gnomish Fuel Pump"] = {
288404,
},
["Ability Callout Corsair on the Starboard Side"] = {
288406,
288407,
},
["Jump Starting (DNT)"] = {
288413,
},
["Magus of the Dead"] = {
390196,
},
["Ice Wall Sound Bunny [DNT]"] = {
288418,
291183,
},
["Cosmetic - ChannelCastOmni Breakable (Shaman - Shadow Spirits)"] = {
288427,
},
["Summon Doomsoul"] = {
288435,
},
["Play Zandalari Transport IGC"] = {
288436,
},
["Rakera's Army (DNT)"] = {
288437,
},
["Set Sanity"] = {
288439,
},
["Icefall"] = {
288479,
288484,
},
["Doomsoul - Reverse Cast Ride Aura"] = {
288442,
},
["Jaina RP Intro"] = {
288447,
},
["Exit Doomsoul (Teleport)"] = {
288450,
},
["Striking the Anvil"] = {
288455,
},
["Doomsoul Spells (Launch)"] = {
288453,
},
["Doomsoul Spells (In Air)"] = {
288454,
},
["Madness: Terrified"] = {
288457,
},
["Player Proxy"] = {
288458,
288461,
288465,
288467,
290414,
290420,
291596,
291597,
307275,
312085,
312086,
},
["Ashran Portal Channel"] = {
288462,
},
["Summon Highborne Spirit"] = {
288463,
288464,
},
["Ping Teammate"] = {
288469,
},
["Despawn Player Proxy"] = {
288470,
},
["Keymote"] = {
288472,
},
["Release the Doomsoul!"] = {
288478,
},
["Give Wood"] = {
288490,
},
["Flame Expulsion"] = {
288491,
},
["Singed Corpse"] = {
288492,
},
["Quintin Cosmetic Cast"] = {
288498,
},
["Doomsoul Area Trigger"] = {
288508,
},
["Push Loot"] = {
288513,
291208,
297222,
297226,
297263,
319986,
319988,
319989,
327197,
348047,
357674,
357675,
357681,
368570,
368575,
368589,
374076,
377468,
377515,
377571,
377721,
377757,
377905,
1232106,
},
["Cancel: Doomsoul Spells (Launch)"] = {
288514,
},
["Ravasaur Food"] = {
288528,
288680,
},
["Doomsoul Explosion"] = {
288519,
288547,
288678,
},
["Molten Goblin Core"] = {
288520,
},
["Void Dominated"] = {
288550,
},
["Madness: Befuddled"] = {
288559,
},
["Afflicted with Madness"] = {
288566,
},
["End Ritual"] = {
288567,
323946,
323947,
324050,
},
["Cancel: Doomsoul Spells (In Air)"] = {
288568,
},
["Primeval Intuition"] = {
288571,
288573,
},
["Ping \"Where Hope Dies\" Actors"] = {
288574,
},
["Talanji Talks (DNT)"] = {
288577,
},
["Summon Storm Feather Gyrphon - Exit"] = {
288578,
},
["Jani's Favor"] = {
288579,
288614,
},
["Find a Tribute"] = {
288580,
288593,
},
["Hearts"] = {
288594,
288607,
},
["Arcane Harpoon Visual Effect [DNT]"] = {
288596,
},
["7th Legion Scouting Map"] = {
288605,
},
["Honorbound Scouting Map"] = {
288608,
},
["Aspect of Jani"] = {
288610,
288632,
},
["Jani Laugh"] = {
288611,
},
["Jani accept tribute"] = {
288612,
},
["Carrying Munitions  Ready to Toss"] = {
288615,
},
["Tribute Received Tracker"] = {
288620,
},
["Carrying Munitions Status"] = {
288622,
},
["Throw Tribute"] = {
288625,
},
["Carrying Tribute"] = {
288626,
},
["Steal Shiny"] = {
288630,
},
["Glory of the Dawn"] = {
288636,
392958,
392959,
},
["Part Two"] = {
288643,
},
["Stun Bot No Rider Visual"] = {
288646,
},
["Doomsoul Restart (Teleport)"] = {
288648,
},
["Construct of the Void"] = {
288649,
},
["Purge of the Loa"] = {
288650,
},
["Stop Manning Harpoon Gun"] = {
288655,
},
["Shattering Lance"] = {
288665,
288799,
337124,
},
["Misting Spray"] = {
288669,
},
["Mekkatorque Death Effects"] = {
288672,
305412,
},
["[DNT] Carry Barrel"] = {
288674,
344821,
},
["Scrubbing Bubbles"] = {
288677,
},
["Peel Potato"] = {
288679,
},
["Gryphon to Tradewind"] = {
288683,
},
["Create Conversation: Ask about Shipwright"] = {
288687,
},
["Summon Voidcrafted Ravasaur"] = {
288690,
},
["\"Spell Components\" Complete"] = {
288691,
},
["Goblin Hellion - Exit during Flight"] = {
288695,
},
["Mekkatorque Feign Death"] = {
288708,
},
["Mount Bat"] = {
288709,
},
["Blink to Intermission Spot Center"] = {
288713,
},
["Fire Fall"] = {
288717,
},
["Army Moving (DNT)"] = {
288730,
},
["Dissolve On Death"] = {
288732,
},
["Intangibility"] = {
288733,
},
["Summon Angry Wisp"] = {
288737,
288738,
},
["Bounding Boulder"] = {
288739,
288741,
},
["Cancel All Scenes (DNT)"] = {
288743,
288866,
288879,
289218,
},
["Nature's Protection"] = {
288744,
290056,
},
["Zandalari Army in Nazmir (DNT)"] = {
288746,
},
["Seductive Power"] = {
288757,
288777,
288784,
289190,
290519,
290522,
290523,
},
["Alliance Fleet in Nazmir (DNT)"] = {
288751,
},
["Chaotic Transformation"] = {
388112,
},
["Gnarlwood Waveboard"] = {
288818,
},
["Kill Credit: Fog Ward"] = {
288759,
292015,
},
["[DNT] Cosmetic - Fog Stalker Aura"] = {
288760,
288763,
288764,
},
["Cloaking Shield"] = {
288761,
},
["Gnomish Cloaking Technology"] = {
288767,
288768,
},
["Anim Replacement - Mount Ride - Ready Joust"] = {
288772,
},
["Anim Replacement"] = {
288773,
328749,
},
["Shutdown"] = {
288774,
1213891,
1213896,
1213898,
1214041,
1221430,
1221432,
},
["Ride Stun Bot Final Stage"] = {
288775,
},
["Summon Dark Iron Support (DNT)"] = {
288776,
288785,
},
["Kaldorei Glaive"] = {
288778,
288779,
288782,
},
["Willing Soul"] = {
288783,
350137,
},
["Hold Bag"] = {
288787,
1247153,
},
["Gigavolt Radiation Zone"] = {
288792,
},
["Dark Ranger Ready"] = {
288794,
},
["Free Ashvane"] = {
288797,
},
["Bonded Souls"] = {
288804,
288839,
288841,
},
["Cancel Conversation: Approach Mask"] = {
288817,
},
["Chimaera Spells"] = {
288821,
},
["Cancel Chimaera Spells"] = {
288823,
},
["Standard Issue Bomber Gun"] = {
288824,
288825,
292542,
},
["Call Raptor"] = {
288828,
},
["Life Support"] = {
288831,
},
["Buster Cannon Mk. II"] = {
288832,
},
["Bite Big Jerkmon"] = {
288835,
},
["Predatory Gaze"] = {
288836,
},
["Throw Goods"] = {
288840,
288842,
290355,
356706,
},
["Risen Soul"] = {
288844,
},
["Bloody Runeblade"] = {
288845,
288846,
288847,
289347,
289348,
289349,
},
["Necromancer's Cunning"] = {
1278154,
},
["Meerah's Jukebox"] = {
288865,
},
["Raise Abomination"] = {
288853,
1237676,
1242608,
},
["Alliance in Zalamar (DNT)"] = {
288861,
290082,
},
["Meera's Musicbox"] = {
288862,
},
["On Death Aura"] = {
288869,
},
["Darkwood Timber Harvested"] = {
288871,
288881,
},
["Val'kyr's Boon"] = {
288872,
},
["Alliance Outside Zul'jan (DNT)"] = {
288873,
},
["Alliance Army Charges (DNT)"] = {
288876,
},
["Hour of Reaping"] = {
288880,
288882,
},
["Undead Ape"] = {
288900,
},
["Necrotic Ape"] = {
288902,
},
["Deathly Ape"] = {
288905,
},
["Horrifying"] = {
288915,
},
["Knock on Wood"] = {
288923,
},
["Necrotic Blast"] = {
305073,
334805,
345132,
345133,
345136,
},
["[DNT] Carry Toolbox"] = {
288929,
},
["Knock, Knock... Knock"] = {
288931,
},
["Sanity - Reduce Sanity in Negative Area"] = {
288932,
},
["Safety Aura (DNT)"] = {
288934,
288935,
288936,
},
["8.1 Incursions - Drustvar - Holy Beam Channel 1 - Cosmetic (JRC)"] = {
288937,
},
["Ignite Campfire"] = {
288945,
},
["Restore Sanity"] = {
288946,
316459,
1226774,
},
["Treacherous Covenant"] = {
288964,
288981,
288989,
289007,
289014,
},
["Growing Whispers"] = {
288958,
},
["Mental Resilience"] = {
288961,
},
["Untangling Roots"] = {
288967,
288972,
},
["[DNT] Lumber Interact"] = {
288971,
289053,
},
["Thrive in Chaos"] = {
288997,
288999,
},
["[DNT] Create Conversation: To Drop-Off Point"] = {
288974,
},
["Keep Your Wits About You"] = {
288985,
288988,
},
["[DNT] Maintain Summons"] = {
288984,
321720,
325732,
368516,
368771,
368779,
368781,
368783,
368787,
368871,
369170,
375096,
375478,
399782,
399980,
417263,
419514,
434230,
435651,
435718,
436014,
436026,
437180,
437212,
437214,
437218,
441727,
444448,
456795,
1231783,
1258740,
1279054,
1279387,
1279392,
1279417,
},
["Gigavolt Charge Dummy"] = {
288986,
},
["[DNT] Summon Units"] = {
288987,
288990,
288991,
288992,
288993,
292171,
},
["Summon Vile Screecher"] = {
288994,
},
["[DNT] Area Trigger"] = {
288995,
342660,
343763,
419199,
434482,
434484,
434678,
440079,
448418,
1214495,
1215145,
1223855,
1237656,
1250412,
1250912,
1250958,
1255740,
},
["Heavy Lumber"] = {
289000,
},
["More Heavy Lumber"] = {
289001,
},
["Extra Heavy Lumber"] = {
289003,
},
["Exit Doomsoul (End - No Teleport)"] = {
289005,
},
["Scream Sound FX"] = {
289006,
},
["Curse of Greed"] = {
289009,
289011,
289016,
},
["For the Queen"] = {
289013,
},
["Not My Table"] = {
289015,
},
["Vile Screecher"] = {
289017,
289018,
},
["Enormous"] = {
289023,
},
["Missile Form"] = {
289031,
},
["Award Conquest 500"] = {
289035,
},
["Jani's First Offering"] = {
289039,
},
["Extremely Heavy Lumber"] = {
289040,
},
["Greed's Retribution"] = {
289041,
},
["A Call to Battle: On Aura Removed Start Quest"] = {
289044,
},
["[DNT] Log Carry"] = {
289057,
289903,
296055,
296056,
},
["Choosing Jani"] = {
289059,
},
["Summon Monkey"] = {
289060,
},
["Batrider's Call"] = {
289074,
289075,
},
["Summon Ballista"] = {
289076,
},
["The Arena Calls: On Aura Removed Start Quest"] = {
289081,
},
["Jaina RP Alliance Embellish Intro"] = {
289089,
},
["Kill All Tidepriests"] = {
289091,
},
["Despawn Ballista"] = {
289096,
},
["Jaina RP Alliance Embellish Phase Change"] = {
289100,
},
["Leave Battlebeast"] = {
289102,
},
["Kraken's Eye Loop"] = {
289105,
},
["Warsong Warhorn"] = {
289133,
},
["Forsaken Warhorn"] = {
289134,
},
["Exit Doomsoul (Abandon - No Teleport)"] = {
289135,
},
["Dalaran Portal Channel"] = {
289141,
},
["Loa Wrath Controller (Heroic)"] = {
289152,
},
["Surging Gold"] = {
289155,
},
["Undying Relentlessness"] = {
289162,
},
["Boon of the Night Warrior"] = {
289164,
},
["Summon Free Cheat Glaive Thrower"] = {
289166,
},
["Subdue Wisp"] = {
289167,
},
["Summon Free Cheat Catapult"] = {
289171,
},
["[DNT] Ping Dorian"] = {
289172,
289189,
296073,
},
["Tidal Kraken's Eye Loop"] = {
289179,
},
["Jaina RP Phase Change 01"] = {
289183,
290915,
},
["Dark Ranger's Spare Cowl"] = {
289184,
291147,
},
["Mythic Soul Controller"] = {
289187,
},
["[DNT] Stage 2"] = {
289191,
289192,
},
["Vantus Rune: Grong the Revenant"] = {
289193,
289194,
},
["Befuddlin' Brew"] = {
289197,
},
["Return to Bashal'Aran"] = {
289198,
289201,
},
["Ice Barrage"] = {
289199,
289208,
},
["Dark  Glaive"] = {
289202,
},
["Release Abomination"] = {
289203,
},
["Dark Glaive"] = {
289204,
289205,
289206,
289207,
289295,
304404,
},
["Alliance in Fallen Outpost (DNT)"] = {
289216,
},
["All Weekly Bonus Quests: Controller Aura"] = {
289234,
},
["Static Lightning"] = {
1227639,
1227641,
1227642,
1227778,
1227793,
},
["Jaina Iceberg Transition"] = {
289244,
},
["Flying Bombarding Ship"] = {
289246,
},
["P.L.O.T Armor"] = {
289248,
},
["Clear up Dissonance"] = {
289250,
},
["Update Phases - To Kill a Warden"] = {
289251,
},
["Prismatic Images"] = {
289254,
},
["Battling Sira Moonwarden"] = {
289268,
},
["\"Where Hope Dies\" - Sira Fight Begun"] = {
289270,
},
["\"Where Hope Dies\" - Sira Fight Done"] = {
289272,
},
["Summon Ancient"] = {
289273,
},
["Remove Fighting Aura - To Kill a Warden"] = {
289274,
},
["Despawn Ancient"] = {
289276,
},
["Gol'Bolar Mine Aura"] = {
289278,
},
["RPPM Debug 1"] = {
289282,
},
["RPPM Debug 2"] = {
289286,
},
["RPPM Debug 3"] = {
289288,
},
["RPPM Debug 4"] = {
289290,
},
["Bestial Throw"] = {
289292,
289294,
289305,
289317,
289401,
289403,
289406,
},
["Jaina RP Phase Change 02"] = {
289293,
},
["Generic Quest Invisibility - No Standing - RMV"] = {
289296,
},
["Spark Bot Fixate"] = {
289297,
},
["Restoring Sanity"] = {
289298,
294167,
},
["Avatar of Smoldering Vengeance"] = {
289299,
},
["Smoldering Vengeance"] = {
289304,
},
["Bestial Throw Target"] = {
289307,
},
["Glyph of the Tides"] = {
289311,
},
["Burst of Savagery"] = {
289315,
},
["Exit Strategy"] = {
289323,
289324,
},
["Tide Elemental Transform"] = {
289326,
},
["Unbound Water Elemental Transform"] = {
289328,
},
["Fizzcrank Flight"] = {
289333,
289460,
},
["Mana Residue"] = {
289336,
289338,
},
["Death of Rastakhan"] = {
289344,
289394,
314558,
},
["Glyph of Storm's Wake"] = {
289351,
},
["Stormsong Water Elemental Transform"] = {
289358,
},
["Pandemic Invocation"] = {
386759,
},
["Teldrassil's Vengeance"] = {
289371,
289374,
289375,
},
["Lacerating Pounce"] = {
289372,
289373,
},
["Mekkatorque Achievement Tester"] = {
289376,
289377,
289378,
},
["Gathering Blizzard"] = {
289425,
},
["[DNT] Cosmetic Wicker Channel"] = {
289380,
},
["Mythic Dungeons: On Aura Removed Start Quest"] = {
289381,
},
["Frosty Snowmon"] = {
289382,
289413,
},
["Savage Swipe"] = {
289384,
1237889,
},
["Wall of Suffering"] = {
289389,
289390,
289397,
289399,
289407,
289414,
},
["Hidden Treasure Chest"] = {
289395,
289396,
289398,
289402,
},
["Validated Quest Complete"] = {
289404,
},
["Death's Burden"] = {
289423,
},
["Trample Immunity"] = {
289426,
},
["Ride Unamed Wat - Generic"] = {
289434,
384151,
},
["Drust Vessel"] = {
289435,
},
["Interact  (Summon Stolen Krolusk WAT)"] = {
289436,
},
["Fill Vessel"] = {
289438,
289450,
289451,
289452,
289453,
},
["Drust Vessel 1"] = {
289441,
},
["Drust Vessel 2"] = {
289442,
},
["Drust Vessel 3"] = {
289443,
},
["Come On and Slam"] = {
289444,
290394,
},
["Filled Drust Vessel"] = {
289446,
},
["Seething"] = {
289449,
},
["Interact  (Summon Armored Ram WAT)"] = {
289454,
},
["Snow Mound Parent"] = {
289456,
},
["Interact  (Summon Sturdy Warhorse WAT)"] = {
289457,
},
["Bichromatic Vision"] = {
289458,
},
["Fan of Glaives"] = {
289459,
},
["Test Throw"] = {
289462,
},
["Pyramid Screen Effect"] = {
289463,
},
["Snow Mound Child"] = {
289464,
},
["Intro Horn and Rumble - Sound"] = {
289466,
},
["Lurker Be'loa appearance"] = {
289468,
},
["[DNT] Summon Arthur"] = {
289470,
},
["[DNT] Cosmetic Transform"] = {
289473,
312464,
},
["Interact  (Summon Honorbound War Wolf WAT)"] = {
289477,
},
["Pet Check"] = {
289481,
},
["Mass Vengeance"] = {
289483,
289485,
289486,
289492,
314745,
},
["Frozen Siege"] = {
289488,
289853,
},
["Cosmetic - ShaReadyCast Breakable (Shaman - Wind)"] = {
289499,
},
["Sandscream Totem"] = {
289503,
289505,
},
["Sandscream Totem (Spawn)"] = {
289506,
},
["Ping to Waves At Dock"] = {
289508,
},
["Pulverizing Leap"] = {
289509,
289510,
},
["Magma Bomb"] = {
369538,
370780,
370803,
370806,
372926,
373438,
376259,
388601,
389104,
},
["Incandescent Luster"] = {
289523,
289590,
},
["Incandescent Brilliance"] = {
289524,
},
["8.1 Warfront - World Boss - Bonus Roll"] = {
289527,
289529,
},
["8.1 Warfront - World Boss - Bonus Roll Prompt"] = {
289528,
289530,
},
["Proudmoore Music Box"] = {
289532,
},
["Goldtusk Breakfast Buffet"] = {
289534,
290762,
},
["Bowl of Glowing Pufferfish"] = {
291106,
291121,
291122,
},
["Hidden Dragon"] = {
289542,
},
["Interact  (Summon Rocket Ride WAT)"] = {
289557,
},
["Vignette Intro"] = {
289558,
289559,
289561,
289562,
289564,
289565,
289566,
289608,
289609,
289610,
289611,
289612,
289613,
289614,
289615,
},
["Vignette Outro"] = {
289563,
},
["Interact  (Summon Forsaken War Charger WAT)"] = {
289569,
},
["De-Shrinkifying"] = {
289571,
},
["Goblin Ping (DNT)"] = {
289579,
289582,
289583,
289584,
},
["Set Scale to Master's Scale"] = {
289580,
},
["For the King!"] = {
289596,
290352,
418180,
418184,
},
["Emergency Exit"] = {
289616,
1221540,
1222883,
1222887,
1271709,
1279785,
},
["Reelin' in the Big One"] = {
289624,
},
["Finish Airship Showdown (DNT)"] = {
289628,
},
["Stun Bot Victory Immunity"] = {
289630,
},
["[DNT] Drust Vessel FX"] = {
289631,
},
["Abandon Vehicle (DNT)"] = {
289632,
289634,
},
["Sword Thrust"] = {
289636,
},
["[DNT] Bar Fill Aura"] = {
289643,
},
["Spark Shield"] = {
289644,
},
["Lurker Attack Controller"] = {
289646,
},
["[DNT] Tree Grow 01"] = {
289651,
},
["[DNT] Deplete Energy Slow"] = {
289652,
},
["Boss Emerge Cutscene [DNT]"] = {
289653,
},
["8.1 Alliance Finale Cutscene [DNT]"] = {
289654,
},
["[DNT] Tree Die"] = {
289664,
},
["[DNT] Fill Energy Slow"] = {
289665,
},
["[DNT] Deplete Energy Fast"] = {
289688,
},
["[DNT] Tree Grow 02"] = {
289689,
},
["[DNT] Deplete Energy Wonky"] = {
289691,
},
["[DNT] Deplete Energy Wonky Cover"] = {
289692,
},
["[DNT] Fill Energy Wonky"] = {
289693,
},
["[DNT] - Flavor Spell 1"] = {
289694,
},
["[DNT] - Flavor Spell 2"] = {
289695,
},
["[DNT] - Flavor Spell 3"] = {
289697,
},
["[DNT] - Flavor Spell 4"] = {
289698,
},
["Electroshock Amplification"] = {
289699,
},
["[DNT] - Flavor Spell 6"] = {
289701,
305197,
305198,
},
["[DNT] - Flavor Spell 7"] = {
289702,
},
["[DNT] - Flavor Spell 8"] = {
289703,
},
["[DNT] - Flavor Spell 9"] = {
289704,
303146,
303147,
303148,
303149,
},
["Interact  (Summon Sky Screamer WAT)"] = {
289706,
},
["[DNT] - Flavor Spell 11"] = {
289708,
},
["[DNT] - Flavor Spell 12"] = {
289709,
},
["[DNT] - Flavor Spell 13"] = {
289710,
},
["[DNT] - Flavor Spell 14"] = {
289711,
},
["[DNT] - Flavor Spell 15"] = {
289712,
},
["[DNT] - Flavor Spell 16"] = {
289713,
},
["[DNT] - Flavor Spell 17"] = {
289714,
},
["[DNT] - Flavor Spell 18"] = {
289715,
},
["[DNT] - Flavor Spell 19"] = {
289716,
},
["[DNT] - Flavor Spell 20"] = {
289717,
289904,
},
["[DNT] Tree Grow/Die"] = {
289719,
},
["[DNT] Deplete All Energy"] = {
289723,
},
["Goblin Parachute"] = {
289724,
},
["Jump Charge Point 1"] = {
289726,
289729,
},
["Cosmetic Effects - Clever Kumali"] = {
289731,
289734,
},
["Jump Charge Point 3"] = {
289732,
},
["Clever Kumali Spawn (DNT)"] = {
289735,
},
["Broadside's Inspiration"] = {
289736,
289770,
289775,
},
["Crawler Mine: Leaving Area Warning"] = {
289740,
289769,
289787,
},
["Defense Field"] = {
289742,
},
["[DNT] Ulfar 01"] = {
289746,
},
["[DNT] Ulfar 02"] = {
289765,
},
["[DNT] Ulfar 03"] = {
289766,
},
["[DNT] Ulfar 04"] = {
289767,
},
["Peon Alive"] = {
289773,
},
["Golden Radiance"] = {
289776,
},
["Nitro Boosters"] = {
289777,
},
["Defensive Force Field"] = {
289778,
},
["Tree Regrowth Phase Two"] = {
289781,
},
["Tree Regrowth Phase Three"] = {
289782,
},
["Blight the Forest Phase One"] = {
289786,
},
["Blight the Forest Phase Two"] = {
289788,
},
["Zuldazar Reuse Spell 01"] = {
289789,
},
["Blight the Forest Phase Three"] = {
289790,
},
["Zuldazar Reuse Spell 02"] = {
289791,
},
["Zuldazar Reuse Spell 03"] = {
289792,
},
["Zuldazar Reuse Spell 04"] = {
289793,
},
["Zuldazar Reuse Spell 05"] = {
289794,
},
["Zuldazar Reuse Spell 07"] = {
289796,
},
["Zuldazar Reuse Spell 08"] = {
289798,
},
["Zuldazar Reuse Spell 09"] = {
289799,
},
["Zuldazar Reuse Spell 10"] = {
289800,
},
["Zuldazar Reuse Spell 11"] = {
289801,
},
["Zuldazar Reuse Spell 12"] = {
289802,
},
["Zuldazar Reuse Spell 13"] = {
289803,
},
["Zuldazar Reuse Spell 14"] = {
289804,
},
["Zuldazar Reuse Spell 15"] = {
289805,
},
["Zuldazar Reuse Spell 16"] = {
289806,
},
["Zuldazar Reuse Spell 17"] = {
289807,
},
["Zuldazar Reuse Spell 18"] = {
289808,
},
["Zuldazar Reuse Spell 19"] = {
289810,
},
["Grong Running"] = {
289819,
},
["Barrier Death"] = {
289834,
},
["Pull Spear"] = {
289836,
},
["Malace Shade"] = {
289842,
},
["Crawler Mine Mission Area"] = {
289851,
},
["Locked and Loaded"] = {
461805,
},
["Achievement: One Shot, One Kill"] = {
289863,
289873,
},
["Blingstorm"] = {
289864,
289867,
},
["Master Spearman"] = {
289869,
},
["Refined Technique"] = {
289872,
},
["All Encompassing Death"] = {
289890,
289892,
},
["[DNT] Thornspeaker Channel"] = {
289899,
},
["Wind Up Periodic (Do Not Translate)"] = {
289900,
},
["[DNT] Credit - Buzzbox Destroyed"] = {
289901,
},
["Portal Arrival"] = {
289907,
453728,
},
["8.2 Nazjatar - PVP"] = {
289908,
},
["Portal Departure"] = {
289909,
453730,
},
["[DNT] Death Countdown"] = {
289919,
},
["Leave Warfront [DNT]"] = {
289921,
},
["Gigavolt Charge Tank Cover (DNT)"] = {
289930,
},
["Gigavolt Charge Tank Secondary Cover (DNT)"] = {
289934,
},
["Gigavolt Charge Raid Cover (DNT)"] = {
289935,
},
["Cancel Battling Sira Moonwarden [DNT]"] = {
289939,
},
["Player Test"] = {
289942,
308935,
},
["[DNT] Kill Credit: Anduin's Wrath"] = {
289955,
},
["[DNT] Kill Credit: Dawnsailor"] = {
289956,
},
["[DNT] Kill Credit: Tiffin's Melody"] = {
289957,
},
["[DNT] Kill Credit: The Lionheart"] = {
289958,
},
["[DNT] Abandon"] = {
289962,
397481,
416282,
417206,
420651,
435444,
473058,
1265095,
},
["Teleport To Terrace"] = {
289977,
},
["[DNT] Teleport to Stormwind Harbor"] = {
289979,
289990,
},
["Charged Whirl"] = {
289980,
289981,
289983,
289988,
289989,
},
["Disenchanting"] = {
289991,
291239,
370357,
1242447,
1242448,
1242449,
1242540,
1242541,
1254594,
1254598,
1254599,
1258267,
1258268,
},
["Teleport Spirit Realm"] = {
289992,
},
["Sanity - Lose Every Second"] = {
289995,
},
["Volatile Bulb"] = {
289999,
},
["Rules of Combat"] = {
290008,
290009,
290010,
},
["Volatile Bulb Combustion"] = {
290016,
290017,
},
["Unsettled"] = {
290019,
},
["Resolved"] = {
290020,
},
["Queen's Decree: Blowback"] = {
290026,
},
["Fizzcrank Flight Cancel"] = {
290034,
},
["Arcane Omni"] = {
290040,
},
["Spear Swipe"] = {
290045,
393426,
},
["Zandalar Forever!"] = {
290047,
},
["Summon Prismatic Image"] = {
290050,
},
["[DNT] Summon Glaive Thrower"] = {
290054,
},
["[DNT] Despawn Glaive Thrower"] = {
290055,
},
["[DNT] Ballista Bolt"] = {
290059,
},
["End All Scenes"] = {
290065,
},
["Full Stomach"] = {
290068,
302936,
},
["Fear Transform"] = {
290072,
290074,
},
["Cosmetic Spell [Do Not Translate]"] = {
290844,
290849,
290850,
290851,
290856,
},
["Iceberg Crash"] = {
290075,
},
["Close Door"] = {
290076,
},
["Move to Zul'jan (DNT)"] = {
290086,
},
["Light Lockdown"] = {
290093,
290096,
290100,
290101,
290102,
290103,
},
["Recite Spell"] = {
290094,
},
["Flying Books"] = {
290095,
1259827,
1259833,
1303812,
},
["Defense Laser"] = {
290104,
},
["Purified Core"] = {
290113,
},
["Focus Light"] = {
292371,
292373,
292387,
292389,
292391,
292392,
292393,
292394,
292395,
292396,
292414,
292415,
},
["Summon Mount (DNT)"] = {
290122,
},
["Beat Dat Drum"] = {
290123,
},
["Recipe: Khaz'gorian Smithing Hammer"] = {
290124,
},
["Cancel Explosives Pack"] = {
290127,
},
["Boss Emote Passed Points 0 @ Zone [DNT]"] = {
290137,
},
["Lion's Pride Firework"] = {
300368,
307956,
},
["Ethereal Transmorpher"] = {
290215,
297571,
},
["Cancel Vehicle Auras + No Teleport"] = {
290155,
},
["Shooting Area"] = {
290162,
},
["Boat Kill Credit"] = {
290168,
290171,
},
["[DNT] Summon Hippogryph"] = {
290170,
},
["Mindwarper Control Visual"] = {
290184,
},
["Meatball Walk"] = {
290185,
},
["Cosmetic - UseStanding Breakable"] = {
290188,
},
["Play RTC: [TDF] Tyrande's Ascension Credit"] = {
290194,
},
["Play RTC: [TDF] Tyrande's Ascension"] = {
290195,
},
["[DNT] Ready Rifle"] = {
290196,
},
["[DNT] Work w/ Wrench"] = {
290197,
},
["Periodic Cheers"] = {
290198,
290199,
},
["Cancel Engulfing Roots"] = {
290200,
},
["Capturing Soul"] = {
290207,
290208,
290214,
},
["Full Bloom"] = {
421419,
429673,
},
["Blessing of the Spires"] = {
290216,
},
["Greater Blessing of the Spires"] = {
290217,
},
["Mighty Blessing of the Spires"] = {
290220,
},
["Azerite Flare Quest Complete"] = {
290222,
},
["Spin it!"] = {
290226,
290251,
290262,
290265,
},
["Warfront: The Battle for Darkshore"] = {
290228,
290253,
},
["Coin Stamp"] = {
290235,
},
["Gilded Path"] = {
290244,
},
["Ancestral Gift"] = {
290254,
290641,
},
["Mech-Jockey"] = {
290256,
},
["Damaged Getaway Pack"] = {
290259,
},
["Unexploded Ordnance"] = {
290260,
},
["Hold Helm"] = {
290261,
359486,
},
["Gift of the Loa"] = {
290263,
290264,
},
["Demon Blades and other AI Passives"] = {
290271,
},
["Highborne Memento"] = {
290279,
290283,
},
["Fury of the Night Warrior"] = {
319712,
338295,
},
["Cheering Orcs Retreat (DNT)"] = {
290298,
},
["Horde Cheerers (DNT)"] = {
290299,
},
["[DNT] Vignette Area Triggers"] = {
290301,
290302,
290303,
290304,
290305,
290307,
290310,
290311,
290312,
290313,
290314,
290315,
290316,
290317,
290318,
290319,
290320,
290321,
290860,
290861,
},
["Dispersion Cosmetic"] = {
290325,
},
["Crown of Opulence"] = {
290334,
},
["Taste of Victory"] = {
290337,
290340,
},
["Wear Winter Veil Hat, Red, Citizens Brigade [DNT]"] = {
290344,
},
["Trial Camera Scene"] = {
290348,
294056,
},
["Mekkatorque Army (DNT)"] = {
290350,
},
["Umbra Shatter"] = {
290360,
},
["Veiled Shatter"] = {
290361,
},
["Keepsakes of the Resolute Commandant"] = {
290362,
},
["Spark Bot Ride Blocker"] = {
290363,
},
["Sunset Amber"] = {
290397,
},
["Love Heart [DNT]"] = {
290368,
},
["Anti-Magic Swill"] = {
290374,
},
["[DNT]  Test Aura"] = {
290375,
},
["Blooms' Blessing"] = {
290376,
},
["Reckless Rage"] = {
290377,
369806,
369807,
370094,
},
["Rock of Life"] = {
290378,
},
["Slowdown Effect"] = {
290409,
},
["Teleport to Transport"] = {
290419,
},
["AzerMEK Prototype Powerful Spell Ready to Use [DNT]"] = {
290436,
},
["Zekhan Guardian Aura"] = {
290440,
},
["Remove Powerful Spell Ready to Use [DNT]"] = {
290442,
},
["Dryad Powerful Spell Ready to Use [DNT]"] = {
290444,
},
["Teleport Fargaze Mesa"] = {
290452,
},
["Praise the Sunflower Tracker"] = {
290453,
},
["Keeper of the Grove Powerful Spell Ready to Use [DNT]"] = {
290454,
},
["Slurp Marker Buff [DNT]"] = {
290456,
290457,
290458,
},
["Abomination Powerful Spell Ready to Use [DNT]"] = {
290459,
},
["Battlebot Champion"] = {
290460,
},
["Power Punch"] = {
290462,
},
["Energized Stroll"] = {
290463,
},
["Heritage of the Shu'halo"] = {
290470,
291621,
},
["Boralus Blood Sausage"] = {
290471,
},
["Block Modifier"] = {
290475,
},
["Azerite Flare Quest Abandon"] = {
290481,
},
["Azerite Flare Quest Inactive"] = {
290482,
},
["Bewitching Tea Set"] = {
290790,
291140,
291141,
},
["Ancient Shrine Summon Trigger"] = {
290499,
},
["Spectral"] = {
290506,
},
["Teleport Bomber Flight"] = {
290509,
},
["Barrier Destruction"] = {
290510,
},
["Targeting Aura"] = {
290511,
},
["Recently Challenged"] = {
290512,
},
["Ancient Mote of Power"] = {
290513,
290516,
290517,
},
["Flag Quest - Battletorn Blue"] = {
290520,
},
["Lightning Zap 5000"] = {
290524,
290560,
},
["Diminished"] = {
290556,
351605,
},
["[DNT] Summoning"] = {
290559,
},
["[DNT] Soggoth Aggro Whisper"] = {
290569,
},
["Missing Parts"] = {
290576,
},
["Carrying a Box"] = {
290580,
},
["Fixate Closest"] = {
290585,
290589,
1217657,
},
["Volatile Blaster"] = {
290587,
290642,
290643,
300892,
},
["Weapon 4"] = {
290611,
},
["Kneel + Use"] = {
290590,
},
["Bot Re-Energizer"] = {
290594,
298667,
},
["[DNT] Quest Highlight"] = {
290607,
292026,
},
["Teleport [DNT]"] = {
290613,
290614,
290615,
290616,
304999,
305419,
325122,
332600,
332601,
333648,
336970,
337935,
342355,
343568,
343571,
372850,
372854,
397458,
400994,
400996,
401459,
404371,
407303,
414939,
423055,
428072,
428074,
435586,
447211,
448076,
456609,
461614,
472702,
474304,
1217890,
1217892,
1217893,
1217894,
1217898,
1217899,
1217900,
1217901,
1230322,
1231183,
1231185,
1231186,
1243859,
1256910,
1257854,
1269488,
1280218,
},
["[DNT] Highlight Me"] = {
290619,
292025,
453948,
},
["Floating Hearts"] = {
290620,
333622,
382291,
},
["Stone Prison"] = {
353983,
1304171,
},
["Creeping Decay"] = {
332125,
},
["Debilitating Howl"] = {
290626,
},
["Azerite Firework Launcher"] = {
291134,
},
["Earth"] = {
290630,
405656,
405657,
},
["Choose Weapon (DNT)"] = {
290632,
},
["Receive Sword"] = {
290633,
},
["Rallying War Banner"] = {
291080,
291082,
291083,
291087,
291098,
291101,
291138,
291139,
},
["Shadow FX"] = {
290639,
},
["Trigger Player Mirroring"] = {
290647,
},
["Spawn Jaina Iceberg Client Trigger"] = {
290649,
},
["Mirror Player Appearance"] = {
290652,
},
["Validated Completion Conversation"] = {
290659,
},
["Loose Parts"] = {
290661,
},
["Portal to Zuldazar"] = {
290662,
290669,
429298,
464560,
1230162,
1230163,
},
["Spark Impact"] = {
290668,
},
["Orgrimmar: Horde Portal to Zuldazar"] = {
290670,
},
["Cosmetic - Painting Strider"] = {
290672,
},
["Transition Visual 1"] = {
290681,
},
["Ship Knockdown"] = {
290682,
},
["Enabling Distress Mechanism"] = {
290683,
},
["Cooking Impossible Victory"] = {
290687,
},
["Golden Glow"] = {
290688,
},
["Sheep Mod Scale (DNT)"] = {
290689,
},
["Control Stalker Trigger"] = {
290690,
290691,
},
["Channel Gold Visual"] = {
290696,
},
["Golden Seafly"] = {
290697,
290703,
290707,
},
["Teleport to Uldir"] = {
290698,
290842,
},
["Meerah's Musicbox"] = {
290701,
},
["Unmasking the False Boss Accept"] = {
290702,
},
["Summon Mech"] = {
290709,
},
["Goblin \"Mind Enhancer\""] = {
290711,
},
["Maintain Mech Aura 2"] = {
290712,
},
["Maintain Mech Aura 3"] = {
290714,
},
["Ghost Visual Spawn Spell"] = {
290717,
355045,
1257709,
1257772,
1262575,
},
["Azerite Engagement Ring"] = {
290719,
},
["Thundering Howl"] = {
290720,
},
["Germinating Seafly"] = {
290727,
290748,
290750,
},
["Radiant Seafly"] = {
290728,
290746,
290751,
},
["Receive Staff"] = {
290729,
292698,
},
["No Abilities (DNT)"] = {
290734,
},
["[DNT] Summon Baine"] = {
290735,
291507,
327521,
},
["Permanent Feign Death (Stun, Untrackable, Immune, Special Visual, no movement)"] = {
290736,
},
["Mind-Shackled"] = {
290743,
298069,
298267,
300054,
},
["Azerite Glow"] = {
290745,
},
["Herb Glow"] = {
290747,
},
["Bloated Seafly"] = {
290752,
290753,
294199,
294200,
},
["Set Up Fight (DNT)"] = {
290756,
},
["Orc Attack"] = {
290757,
},
["Summon Orc (DNT)"] = {
290758,
290759,
},
["Cosmetic - Player Wear Radar Dish Helm"] = {
290760,
},
["Kill Credit - Goblin Mind Enhancer"] = {
290761,
},
["Summon Mech 2"] = {
290765,
},
["Summon Mech 3"] = {
290766,
},
["[DNT] Vignette Intro"] = {
290769,
},
["Combat Mode"] = {
290772,
},
["Travel Mode"] = {
290775,
},
["Sword Abilities (DNT)"] = {
290780,
},
["Cosmetic - Holo Image"] = {
290781,
},
["Quest Credit: Meet Magni in Nazmir"] = {
290795,
},
["AI Cast Quest Credit: Meet Magni in Nazmir"] = {
290796,
},
["Mock"] = {
290797,
},
["Tutorial - Camera (DNT)"] = {
290798,
},
["Tutorial - Player Controls (DNT)"] = {
290799,
},
["King Rastakhan P2 -> P3 Conversation [DO NOT TRANSLATE]"] = {
290801,
},
["Tutorial - Objects  (DNT)"] = {
290803,
},
["Harbor Ship"] = {
290810,
},
["Hidden Timer Cast [DO NOT TRANSLATE]"] = {
290811,
},
["Harbor Ship Arrive"] = {
290812,
},
["Cacaphonic Delirium"] = {
290815,
},
["Trigger Event"] = {
290816,
468875,
},
["Enter Vault"] = {
290821,
},
["Construction - Gears Visual - Drill Rig"] = {
290823,
},
["Construction Window: Flame Turret 1"] = {
290824,
},
["Teleport to Anglepoint Finale Loc"] = {
290826,
},
["World State"] = {
290830,
300757,
300935,
},
["On Accept Conversation"] = {
290837,
},
["AI Cast: Teleport to Uldir"] = {
290840,
},
["Contribute Currency (100) - Flame Turret 1"] = {
290846,
},
["King Rastakhan P3 -> P4 Conversation [DO NOT TRANSLATE]"] = {
290852,
},
["Create Heated Ore"] = {
290855,
},
["Update Phases / Zone Auras - Demon Creator - Long Range"] = {
290859,
398698,
},
["Schematic: The Ub3r-Spanner"] = {
290863,
},
["Dust Puff Aura (DNT)"] = {
290868,
},
["Crafting Anvil"] = {
290870,
},
["Shaping Metal"] = {
290874,
291238,
291248,
291251,
},
["Spark Bot Complete (DNT)"] = {
290882,
},
["Limited Power"] = {
290888,
},
["Trial Sit"] = {
290891,
},
["Carving"] = {
290896,
296646,
296647,
296663,
431762,
453120,
458980,
1231428,
1266789,
},
["Rope Dino"] = {
290897,
},
["Ocean Power"] = {
290898,
291107,
291108,
297063,
297064,
297065,
297066,
},
["Glow OLD DELETE"] = {
290899,
},
["Attention!"] = {
290901,
290904,
},
["DEBUG - Look Right"] = {
290903,
},
["Summon Jenkins (DNT)"] = {
290912,
290913,
},
["Spirit Selection"] = {
290973,
},
["Summon Wall Collision"] = {
291059,
291219,
},
["Death's Corrosion"] = {
291061,
},
["Summon Microbot OLD DELETE"] = {
291063,
},
["Mechanical Override"] = {
291065,
291180,
},
["Spirit Event Sender Aura"] = {
291069,
},
["Spirit Event - Kodo"] = {
291070,
293984,
},
["Spirit Event - Swoop"] = {
291071,
293983,
},
["Spirit Event - Plainstrider"] = {
291072,
293977,
},
["Spirit Event - Gazelle"] = {
291073,
293976,
},
["[DNT] Dial Visual"] = {
291079,
},
["[DNT] Button Visual"] = {
291081,
},
["Sanguinated Alchemist Stone"] = {
291084,
},
["[DNT] Solving"] = {
291088,
},
["Imbued Synthetic Specs"] = {
291089,
},
["Imbued Gearspun Goggles"] = {
291091,
},
["Imbued Bionic Bifocals"] = {
291093,
},
["Imbued Orthogonal Optics"] = {
291095,
},
["[DNT] Cancel Vehicle"] = {
291097,
1225020,
},
["Restrain Devilsaur"] = {
291124,
},
["Play Cinematic"] = {
291125,
},
["\"Necessity is the MOTHER\" On Abandon"] = {
291131,
},
["_JKL - Pogo test - 1. Cover"] = {
291136,
},
["_JKL - Pogo test - 2. Launch"] = {
291137,
},
["Summon Pestbot OLD DELETE"] = {
291149,
},
["Play Music"] = {
291152,
291157,
291158,
291159,
291160,
291161,
},
["Stat Updater v2"] = {
291155,
},
["_JKL - Pogo test - 3. Counter"] = {
291171,
},
["Spawn Loot Rush Pile"] = {
291172,
291173,
291174,
291467,
291471,
},
["Energized Repeating Wrenchbot"] = {
291178,
},
["Wrench Equipped"] = {
291179,
303142,
473144,
},
["Ready to Drill"] = {
291181,
},
["Summon Ambidextrous Drillbot OLD DELETE"] = {
291182,
},
["Scrapper Zap Visual"] = {
291187,
},
["Scrapper Zap"] = {
291188,
291190,
292481,
},
["Summon Rusty Bolt Turner"] = {
291189,
},
["Examine Bot"] = {
291192,
},
["Turning Action"] = {
291194,
},
["Charged with Electricity"] = {
291196,
},
["Construction Window: Charging Station 1"] = {
291197,
},
["Cosmetic - Raven with Scroll"] = {
291201,
},
["Killed Mechano Wolf"] = {
291204,
291205,
},
["Waygate Console Activations"] = {
291209,
},
["Coffee Zapper"] = {
291210,
},
["\"One-Way Ticket to the Heart\" On Abandon"] = {
291211,
},
["Contribute Spare Parts (250) - Charging Station 1"] = {
291213,
},
["Contribute Energy Cell (1) - Charging Station 1"] = {
291216,
},
["Kill Credit: Power/West Console Activated"] = {
291218,
},
["Kill Credit: Targeting/East Console Activated"] = {
291220,
},
["Azerite Blended Tea"] = {
291221,
},
["Rainbow"] = {
291224,
1280007,
1280077,
1280149,
},
["temp"] = {
291225,
},
["Safe House"] = {
291226,
},
["Wild Arcane Bombardment"] = {
291228,
291229,
},
["Cancel Spirit Realm"] = {
291232,
},
["Charging Energy Cell"] = {
291234,
294527,
},
["\"One-Way Ticket to the Heart\" Wrap Up"] = {
291235,
292384,
292386,
},
["\"One-Way Ticket to the Heart\" Wrap Up, Old Chamber"] = {
291236,
},
["Titanic Forging - Channel Cosmetic"] = {
291240,
},
["Titanic Forging - Bunny Channeler - Periodic Missile Trigger"] = {
291241,
291243,
},
["Grizzek's Disquise"] = {
291244,
},
["Summon Trogg"] = {
291245,
291473,
},
["Force Cast: Self and Summons 1"] = {
291246,
},
["Scrapped"] = {
291254,
},
["Summon Trogg Boss"] = {
291255,
},
["Trogg Caster Passive Visual"] = {
291264,
},
["Heated Metal - Dissolve"] = {
291265,
},
["Spawn Heated Metal"] = {
291266,
},
["Following Leader"] = {
291269,
},
["Khaz'gorian Anvil - Dissolve In"] = {
291270,
},
["Skeleton Slime Effects"] = {
291271,
},
["Activate Console"] = {
291272,
1231394,
},
["Summon Expedition Gyrocopter"] = {
291274,
},
["Infested Veggies"] = {
291275,
},
["Infested Mogu Pumpkin"] = {
291277,
},
["Hunter Akana"] = {
291281,
294052,
},
["Anvil Created"] = {
291282,
},
["Test Summon Tank"] = {
291283,
},
["Test Summon DPS"] = {
291284,
291285,
291287,
},
["Test Summon Healer"] = {
291286,
},
["Oily Visual"] = {
291290,
429330,
},
["Summon Hot Metal"] = {
291292,
},
["Reinforced"] = {
291293,
409463,
410951,
1278773,
1291104,
},
["Code Breaker"] = {
291294,
},
["Mind Protected"] = {
291295,
},
["Clone Ormhun and Anvil - Therazane's Choice"] = {
291297,
},
["_JKL - Periodic Test - 1"] = {
291298,
},
["_JKL - Periodic Test - 2A"] = {
291299,
},
["_JKL - Periodic Test - 2B"] = {
291300,
},
["Therazane Capture Cosmetic"] = {
291302,
},
["Anvil and Ormhun Captured - Quest Complete"] = {
291303,
},
["Free Ormhun"] = {
291313,
},
["Free Ormhun - Give Anvil"] = {
291314,
},
["Robot Parts"] = {
291315,
291333,
291379,
291393,
291997,
},
["Madness: Uncontrolled Muttering"] = {
291317,
},
["Exit Vision"] = {
291330,
291611,
295020,
295021,
295250,
299193,
470890,
1235231,
1277447,
},
["Madness: Distrustful"] = {
291337,
},
["Cosmetic - Falconer Aura"] = {
291340,
},
["Madness: Blooddrinker"] = {
291341,
},
["Cosmetic - Altar Aura"] = {
291346,
},
["Staff Abilities (DNT)"] = {
291347,
},
["Crystal Placed"] = {
291350,
},
["Healer Abilities (DNT)"] = {
291352,
},
["Rogue Abilities (DNT)"] = {
291357,
},
["Stealth Rogue Abilities (DNT)"] = {
291358,
},
["Remove Stealth"] = {
291359,
},
["Brinestone Mining"] = {
291360,
},
["Poly-Transmogrified"] = {
291362,
},
["Clarifying Light"] = {
291374,
},
["Construction Window: Drill Rig 1"] = {
291375,
},
["Contribute Spare Parts (25) - Drill Rig 1"] = {
291377,
},
["Warlords Timewalking Marker"] = {
291378,
1214658,
},
["[DNT] Boss Emote"] = {
291383,
},
["Contribute Energy Cell (1) - Drill Rig 1"] = {
291385,
},
["Hunter Abilities (DNT)"] = {
291388,
},
["Summon Darius"] = {
291389,
291390,
292331,
},
["Pulling Alpha Wire"] = {
291395,
294916,
},
["Energized Wire Beam"] = {
291397,
291404,
291456,
291459,
292921,
292922,
294960,
294962,
304484,
304486,
304490,
304491,
311328,
},
["Energized Wire Pulll Complete"] = {
291398,
},
["[DNT] Cosmetic - Falconer Take Off"] = {
291407,
},
["Eldritch Blast Aura"] = {
291408,
},
["Dark/Eldritch Picker"] = {
291409,
},
["Mecha Tree Gull"] = {
291410,
},
["Mecha Bee Gull"] = {
291414,
},
["Mecha Wee Gull"] = {
291415,
291418,
},
["Dark Exhaust"] = {
291416,
},
["Rime of the Ancient Mariner"] = {
291417,
},
["By the Book - Abandon Spell"] = {
291419,
},
["Umbral Torrent"] = {
291420,
291422,
291423,
291438,
409613,
1294023,
},
["Summon Corgi"] = {
291424,
},
["Summon Feast"] = {
291425,
},
["Summon Chicken"] = {
291426,
},
["Summon Hornet"] = {
291427,
},
["Summon Turtle"] = {
291429,
},
["Summon Jellyfish"] = {
291431,
},
["Summon Toad"] = {
291432,
},
["Attach Alpha Wire"] = {
291433,
},
["Select Clue"] = {
291439,
},
["Jack of All Trades"] = {
291442,
333910,
},
["Allied Race: Zandalari Troll"] = {
291443,
},
["Safety"] = {
291444,
291445,
348227,
},
["Energized Wire Cancel"] = {
291446,
},
["Energized Wire Sparks"] = {
291448,
},
["Exploratory Dig"] = {
291454,
297332,
300938,
},
["Energized Wire Missiles"] = {
291455,
291457,
292923,
294982,
304485,
304487,
304492,
304493,
311329,
},
["Pulling Beta Wire"] = {
291458,
},
["Attach Beta Wire"] = {
291461,
},
["Create Vicious Saddle"] = {
291466,
},
["Potion of Concealment (DNT)"] = {
291472,
},
["Arcane Burn"] = {
291475,
291476,
291477,
291479,
291480,
},
["Master Stroke"] = {
291481,
},
["Gas Trap"] = {
291482,
},
["[DNT] Summon Zelling's Boat"] = {
291487,
},
["[DNT] Cancel Exclusion Aura"] = {
291488,
},
["[DNT] Exclusion Aura"] = {
291489,
432096,
},
["Ping - Kill Constructed Object (With Visuals)"] = {
291494,
},
["_JKL - Rez Trigger Test"] = {
291495,
},
["Start RTC - Gnome Vault"] = {
291496,
296696,
},
["Death Event Manager"] = {
291497,
1246119,
},
["Resurrect Sanity Energize"] = {
291498,
291499,
},
["[DNT] Ping Baine"] = {
291503,
291840,
291850,
291862,
291889,
292119,
},
["Extra Action: Discharge"] = {
291505,
},
["Ancestor's Guidance"] = {
291508,
305138,
},
["Cosmetic - Bonfire Aura"] = {
291509,
},
["Blood Pearl"] = {
291510,
},
["Tossing"] = {
307894,
307895,
308175,
324059,
324070,
1214702,
},
["Defending MOTHER"] = {
291518,
},
["Cancel Defending MOTHER"] = {
291519,
},
["[DNT] Phase Prereq"] = {
291523,
},
["Scrap Trap"] = {
291524,
291554,
396650,
},
["Cosmetic - Wave Spawn"] = {
291529,
291539,
291612,
},
["Remove Aura-Learn Special Recipes - The Beat Goes On (DNT)"] = {
291536,
},
["Client Scene - Intro - Fade In/Out"] = {
291541,
},
["Spirit Sky Visual"] = {
291542,
},
["Leave the Book"] = {
291543,
},
["Zone Aura - Leave the Book"] = {
291546,
},
["Add Key (DNT)"] = {
291550,
},
["Stormbreak"] = {
291558,
},
["Cosmetic - Throw Flowers"] = {
291562,
},
["Summon Enslaved Earth"] = {
291563,
},
["Roadtrogg's Outfit"] = {
291564,
},
["Leap into Scrapper"] = {
291569,
},
["Locked Up Safe"] = {
291572,
},
["Stormshattered"] = {
291576,
},
["Gold Explosion"] = {
291578,
},
["Makrura Chains"] = {
291581,
},
["Unchained!"] = {
291584,
},
["Gold Pile"] = {
291586,
434613,
434732,
434771,
434772,
434857,
434871,
437365,
437366,
447105,
451886,
452963,
452965,
452966,
452967,
452968,
452969,
452970,
452971,
457256,
457258,
457259,
1216297,
1247249,
1282108,
},
["Inert Voodoo Mask Aura"] = {
291587,
},
["Hologramification Servos"] = {
291589,
},
["Hati Reborn"] = {
291590,
292689,
},
["Bot Scrapped"] = {
291591,
},
["Thunderous Bond"] = {
291592,
292690,
},
["Enchant Voodoo Mask"] = {
291593,
},
["Ping Spirit"] = {
291594,
},
["Delete Memento"] = {
291595,
},
["500S-Cybergenic Powercore"] = {
291598,
},
["Client Scene - Dissolve Spell"] = {
291599,
},
["Emergency Powerpack"] = {
291600,
},
["Cosmetic Look Spell"] = {
291605,
},
["Leave Spirit Realm"] = {
291607,
},
["Teleport Thunder Bluff"] = {
291609,
},
["Cleanse Mementos"] = {
291610,
471034,
},
["Client Scene - Blood Bolt 01"] = {
291614,
},
["[DNT] Credit - Report to Nathanos"] = {
291616,
},
["Bizmo's Boom Room"] = {
291617,
},
["[DNT] Credit - Don't Report to Nathanos"] = {
291618,
},
["Child of the Sea"] = {
291622,
},
["Eel Swarm"] = {
291623,
291811,
291830,
291831,
},
["Modified for Speed"] = {
291625,
},
["Prototype Dummy Spell"] = {
291627,
},
["Brush It Off"] = {
291628,
291843,
},
["Client Scene - Intro - Teleport Player to Book Dungeon"] = {
291641,
},
["Contribute Currency (100) - Reclamation Device"] = {
291761,
},
["Pylon Defense"] = {
291768,
},
["Construction Window: Inactive Reclamation Device"] = {
291769,
},
["[DNT] Credit - Clue Found"] = {
291779,
},
["Re-enchanting Voodoo Mask"] = {
291781,
},
["Controlled by the Vision"] = {
291782,
300686,
300689,
},
["Shift Phase Remove"] = {
291787,
292144,
},
["Vaultbot Key"] = {
291788,
},
["Rustbolt Gramophone"] = {
291789,
},
["Black Suit Jacket Fibers"] = {
291797,
},
["Horde Spy"] = {
291798,
},
["VIP Lounge Spit"] = {
291803,
},
["Lord Winifred Browne"] = {
291804,
},
["Shadowmaster O'Flannerty"] = {
291805,
},
["Grant Lazarby"] = {
291806,
},
["Submit"] = {
291808,
464985,
464986,
},
["Event Timer"] = {
291810,
304938,
},
["Mechanical (Can Be Repaired)"] = {
291834,
},
["Summon Plasma Orb"] = {
291837,
},
["Recalibrate"] = {
296243,
302377,
302378,
},
["[DNT] Horn"] = {
291841,
},
["[DNT] Event - Spawn Zelling"] = {
291842,
},
["Remove Mindbinder"] = {
291844,
},
["[DNT] Event - Set Sail"] = {
291846,
},
["Sha Battle Pet AoE Dummy"] = {
291847,
},
["[DNT] Set Sail"] = {
291848,
291849,
},
["Bashing Door"] = {
291852,
},
["Needs Power"] = {
291853,
},
["Replacing Energy Cell"] = {
291854,
300431,
},
["Solving the Mystery Accept"] = {
291857,
},
["[DNT] Create Letter"] = {
291858,
},
["Tracing"] = {
291859,
291929,
291971,
291978,
453592,
},
["[DNT] Holding Letter"] = {
291860,
1285063,
},
["Makrura Mining"] = {
291866,
},
["Mechano-Treat"] = {
291869,
},
["Summon Tinkmaster Overspark"] = {
291870,
291871,
298181,
},
["Cubed Clutter"] = {
291872,
},
["Calibrate Flight Thruster"] = {
291873,
},
["Summon Gila Crosswires"] = {
291876,
291877,
},
["Summon Archaeo-Tinkologist"] = {
291882,
291883,
291884,
291885,
291911,
291912,
291932,
291933,
291934,
292630,
},
["Enter Vault Pt3"] = {
291886,
},
["Fire Left"] = {
291887,
},
["[DNT] Create Key"] = {
291888,
},
["[DNT] Carry Derek"] = {
291890,
},
["Cosmetic: Point Mount Special"] = {
291892,
},
["By the Book - Story Event - Intro Scene Finale 01"] = {
291894,
},
["By the Book - Story Event - Intro Scene Finale 02"] = {
291895,
},
["By the Book - Story Event - Intro Scene Finale 03"] = {
291896,
},
["Drain Sanity"] = {
291898,
295957,
306358,
},
["Kill Credit: Find Dorian's Location"] = {
291899,
},
["[DNT] Kill Credit Delay"] = {
291900,
291901,
},
["[DNT] Rumor Conversation"] = {
291902,
},
["[DNT] Hold Crate"] = {
291903,
322437,
365260,
1216276,
1231826,
1254814,
},
["8.2 Junkyard Dungeon - Lieutenant Bot Comsetics"] = {
291904,
},
["Fire Front"] = {
291905,
},
["Fire Right"] = {
291906,
},
["By the Book - Story Event - Locked Door Tried"] = {
291913,
},
["By the Book - Story Event - Big Room Entered"] = {
291923,
},
["Azerite Ore"] = {
291924,
},
["Rampaging"] = {
291926,
298473,
352263,
352844,
352854,
},
["Blessing of Goldrinn"] = {
291927,
},
["Mega-Zap"] = {
292064,
},
["Hiding Behind Junk"] = {
291931,
291937,
291940,
},
["Ouroboros Earth Dust Cloud Base"] = {
291935,
},
["Ouroboros Arcane Dust Cloud Base"] = {
291936,
},
["Trail"] = {
291938,
1325430,
1325551,
1325605,
},
["Trace This"] = {
291942,
},
["Open First Gate"] = {
291945,
},
["Venting Flames"] = {
291946,
},
["Baked Potato"] = {
291947,
},
["Essence of Despair"] = {
291948,
},
["Growing Tantrum"] = {
291950,
},
["Damage Cubes"] = {
291951,
295497,
296095,
},
["Destroy Cubes"] = {
291952,
296096,
},
["Junk Bomb"] = {
419926,
419929,
419930,
419931,
},
["Rumblerocks Outfit"] = {
291956,
},
["Teleport to Mechagon (Safe)"] = {
291957,
},
["Rumblerocks Spinner Outfit"] = {
291958,
},
["Set Sail Credit"] = {
291960,
},
["RP Credit"] = {
291962,
291963,
},
["Stealth Technology"] = {
291964,
},
["By the Book - Story Event - Viscous Sludges Slain"] = {
291965,
},
["Explosive Leap"] = {
291967,
291972,
291973,
292020,
292022,
292031,
306001,
306004,
306010,
},
["Obnoxious Monologue"] = {
291974,
},
["Oxygen-Rich Membrane"] = {
291977,
},
["Saddling"] = {
291979,
291980,
291984,
291990,
297193,
443898,
443899,
},
["Ultrasafe Transporter: Mechagon"] = {
291987,
},
["Teleport to Mechagon (Glider)"] = {
291983,
},
["Ultrasafe Emergency Glider"] = {
291985,
},
["Teleport to Mechagon (Mountaintop)"] = {
291986,
},
["[DNT] Rope Lead"] = {
291988,
},
["Carrying Toolbox"] = {
291989,
},
["[DNT] Neigh, You Shall Not Touch"] = {
291991,
},
["The Prison of Ink - Dungeon Controller"] = {
291992,
},
["The Prison of Ink - Dungeon Controller - Rune 01 Activated"] = {
291993,
},
["The Prison of Ink - Dungeon Controller - Rune 02 Activated"] = {
291994,
},
["The Prison of Ink - Dungeon Controller - Rune 03 Activated"] = {
291995,
},
["The Prison of Ink - Dungeon Controller - Rune 04 Activated"] = {
291996,
},
["Start Marker"] = {
291998,
},
["The Prison of Ink - Dungeon Controller - Spawn Red Slimes"] = {
292000,
},
["Actual Path"] = {
292002,
},
["Water Fountain"] = {
292003,
},
["Kill Credit - Wrench Bot"] = {
292004,
292007,
},
["By the Book - Story Event - Skeleton Observed"] = {
292005,
},
["By the Book - Story Event - Ink Collected Progression"] = {
292006,
},
["By the Book - Story Event - Ink Collected"] = {
292008,
},
["By the Book - Story Event - Final Room Entered"] = {
292009,
},
["Blood Contract: Bloodshed"] = {
292012,
292013,
},
["Kill Credit: Fog Ward 02"] = {
292014,
},
["Client Scene - Intro - Hide Player"] = {
292016,
},
["Ghost Dissolve Out"] = {
292019,
},
["Madness: Leaden Foot"] = {
292021,
306579,
},
["[DNT] Ping Spectator"] = {
292023,
292024,
292036,
292037,
},
["By the Book - Story Event - Food Eaten"] = {
292028,
},
["Praise"] = {
292044,
337842,
},
["AOE Kill Credit: Flame Turrets"] = {
292045,
},
["Has Contributed to Flame Turrets"] = {
292046,
},
["Heritage of Gilneas"] = {
292047,
313601,
},
["Play 8.1.5 IGC"] = {
292048,
},
["Has Contributed to Charging Stations"] = {
292049,
},
["Has Contributed to Drill Rigs"] = {
292050,
},
["AOE Kill Credit: Charging Stations"] = {
292051,
},
["AOE Kill Credit: Drill Rigs"] = {
292052,
},
["Summon Junker Technician Pet"] = {
292053,
},
["Warrior Gear"] = {
292059,
},
["Phase: Robot Pests"] = {
292062,
},
["Outpost"] = {
292067,
},
["Mill"] = {
292068,
},
["Smelter"] = {
292069,
},
["Blacksmith"] = {
292070,
},
["Launch Buddy Cop"] = {
292071,
},
["Injured Operative Credit"] = {
292073,
},
["Cosmetic - Carry Body"] = {
292076,
},
["Grease Trap Ping"] = {
292077,
},
["Junkbot Controller"] = {
292078,
},
["Grease Glob"] = {
292085,
},
["Summon Creature 01 (DNT)"] = {
292086,
},
["Center Rune Bunny - Cosmetic 01"] = {
292087,
},
["Summon Creature 02 (DNT)"] = {
292088,
},
["Summon Creature 03 (DNT)"] = {
292089,
},
["Summon Creature 04 (DNT)"] = {
292090,
},
["Center Rune Bunny - Cosmetic 02"] = {
292092,
},
["Center Rune Bunny - Cosmetic 03"] = {
292093,
},
["Center Rune Bunny - Cosmetic 04"] = {
292094,
},
["Choose Your Class (DNT)"] = {
292097,
},
["Cosmetic - Holy Channel"] = {
292098,
},
["Unable to Choose (DNT)"] = {
292099,
},
["[DNT] Credit - Device Destroyed"] = {
292101,
},
["Outpost Hearthstone"] = {
292103,
},
["Hunter Killer Cannon"] = {
292104,
310444,
},
["Arthur Tradewind"] = {
292105,
},
["[DNT] See Meeting"] = {
292107,
296247,
},
["Collect Buff"] = {
292108,
},
["[DNT] Ping Spies"] = {
292110,
},
["Teleport: Torghast"] = {
292112,
},
["Coming To"] = {
292113,
292580,
},
["Glimmering Chest"] = {
292114,
300337,
300344,
300345,
306850,
306851,
306852,
306853,
306854,
},
["Despawn Animkit"] = {
292118,
},
["No Left"] = {
292122,
},
["No Right"] = {
292123,
},
["Detected Azerite"] = {
292124,
},
["Cosmetic - Sacred Flames"] = {
292129,
},
["Follow Shaw"] = {
292145,
},
["Make Nola Clone"] = {
292147,
},
["Play Scene ZDB"] = {
292153,
},
["[DNT] Log Stalker Aura"] = {
292170,
292175,
292185,
},
["Turn In Circle Visual"] = {
292177,
354034,
355781,
359724,
378100,
408515,
431853,
473554,
1219337,
1257776,
1257779,
1284549,
},
["Naga Ping"] = {
292184,
},
["Madness: Flight of the Weak Mind"] = {
292186,
},
["Ping Tempestion"] = {
292188,
},
["Junkbrat Disquise"] = {
292189,
},
["Sludge Boss Cosmetic"] = {
292195,
},
["Class Appearance (DNT)"] = {
292196,
},
["Hold in Place"] = {
292198,
},
["Azerite Laser"] = {
292206,
},
["Azerite Laser: Rank 4"] = {
292207,
},
["Improper Conduct"] = {
292208,
292209,
292210,
292211,
},
["[DNT] Carrying Lumber"] = {
292212,
},
["Escort Trigger"] = {
292213,
},
["Don't Wake Naralex"] = {
292214,
},
["Recruit Follower"] = {
292215,
299495,
300117,
},
["Set Health (Random 15%-25%)"] = {
292219,
},
["Call for Healing"] = {
292220,
},
["[DNT] Dorian Randomizer"] = {
292221,
},
["Taco Time"] = {
292228,
},
["[DNT] Complete"] = {
292231,
292233,
292456,
297460,
297461,
418275,
420656,
467524,
1258849,
},
["Client Scene - Outro - Spawn Avatar"] = {
292236,
},
["Boss 1 Stone"] = {
292239,
},
["Entomophobia"] = {
292240,
},
["Avatar Spawn Cosmetic"] = {
292241,
},
["Madness: Trick of the Eye"] = {
292244,
},
["Play RTC: Magni Meets MOTHER"] = {
292249,
292250,
292262,
295216,
295217,
},
["Cancel Unconscious"] = {
292251,
},
["Power Drain [DNT]"] = {
292252,
296385,
},
["Ready to Eat"] = {
292253,
},
["Bloodling Spawn"] = {
292254,
},
["Dark Excess"] = {
292261,
},
["Throw Turtle Shell"] = {
292263,
292287,
},
["Stage 0 - Select Water"] = {
292271,
305285,
},
["Stage 0 - Select Fire"] = {
292272,
},
["Stage 0 - Select Earth"] = {
292273,
},
["Rescue Ping"] = {
292281,
292289,
},
["Stage 1 - Select Water"] = {
292283,
},
["Stage 1 - Select Fire"] = {
292284,
},
["Stage 1 - Select Earth"] = {
292285,
},
["Stage 1 - Select None"] = {
292286,
},
["[DNT] Chatty Arthur 01"] = {
292288,
},
["No Melee"] = {
292291,
},
["Damage Self 1%"] = {
292292,
},
["Ping Mylune"] = {
292296,
},
["Stage 2 - Reset Selections"] = {
292298,
},
["[DNT] Chatty Arthur Force Cast 01"] = {
292299,
},
["[DNT] Chatty Arthur 02"] = {
292302,
},
["[DNT] Chatty Arthur Force Cast 02"] = {
292303,
},
["[DNT] Chatty Arthur 03"] = {
292304,
},
["[DNT] Chatty Arthur Force Cast 03"] = {
292305,
},
["Gaze from Below"] = {
292307,
305403,
},
["A Test of Quills - Rune 01 Active Cosmetic (DNT)"] = {
292308,
},
["Death from Below"] = {
292310,
293001,
},
["Tutorial (DNT)"] = {
292311,
292312,
292313,
292383,
292482,
292556,
292562,
296195,
299142,
300260,
303214,
303236,
303237,
303238,
316377,
316454,
316505,
316809,
},
["Summon Chieftain"] = {
292314,
},
["Chieftain is Near"] = {
292315,
},
["Client Scene - Outro - Setup"] = {
292317,
},
["By the Book - Outro - Trigger Roar"] = {
292318,
},
["By the Book - Outro - Avatar Formed"] = {
292319,
},
["Blood Contract: Bloodguard"] = {
292320,
292321,
},
["Blood Contract: Oblivion"] = {
292322,
292323,
},
["Small Scrapper Zapper"] = {
292325,
},
["Scrapper Zap Small Visual"] = {
292326,
},
["A Test of Quills - Miju Trial Cosmetic"] = {
292328,
},
["A Test of Quills - Blood Cosmetic"] = {
292329,
},
["Placing Drust Vessel"] = {
292338,
},
["Call Stanley"] = {
292339,
},
["No Plane Yet"] = {
292341,
},
["[DNT] Summon Ulfar"] = {
292346,
},
["[DNT] Maintain Summon"] = {
292347,
292411,
292434,
294871,
324142,
463040,
1300724,
1300725,
},
["Amalgamate"] = {
292351,
305291,
308407,
},
["Supercollider"] = {
292353,
292367,
},
["[DNT] Completion Visuals"] = {
292354,
292379,
},
["Waygate Activation"] = {
292355,
302470,
},
["[DNT] Credit - Mission Started"] = {
292356,
},
["[DNT] Deplete Energy One-Shot"] = {
292357,
},
["[DNT] Positive Area Trigger"] = {
292358,
},
["Embrace of Akunda"] = {
292359,
},
["Embrace of Bwonsamdi"] = {
292360,
},
["Embrace of Pa'ku"] = {
292361,
},
["Embrace of Gonk"] = {
292362,
},
["Embrace of Kimbul"] = {
292363,
292473,
},
["Embrace of Krag'wa"] = {
292364,
},
["Battle Ring Gang Defeated Credit"] = {
292369,
},
["Pascal-K1N6's Proprietary Gizmo-matic"] = {
292372,
},
["[DNT] Grant Energy, Summon Critter"] = {
292376,
},
["[DNT] Negative Area Trigger"] = {
292377,
},
["[DNT] Pretty Plant"] = {
292381,
},
["Remove from Scenario"] = {
292382,
306688,
315326,
346586,
},
["[DNT] Credit - Mission Completed"] = {
292390,
},
["[DNT] Upside-Down Web"] = {
292397,
},
["[DNT] Upside-Down Bang"] = {
292398,
},
["[DNT] Upside-Down Turn In"] = {
292399,
},
["[DNT] Upside-Down Incomplete"] = {
292400,
},
["On Scenario"] = {
292401,
401255,
},
["[DNT] Bang Keys"] = {
292403,
},
["Kill Credit: Waygate Activated"] = {
292405,
},
["[DNT] Summon Wicker Beast"] = {
292412,
292435,
},
["8.1.5 Brawler's Guild - Boss - Spymaster - Clue Spawn 1. Cast"] = {
292413,
},
["[DNT] Ping Doggo"] = {
292416,
292452,
292453,
292454,
292455,
},
["[DNT] Area Trigger Aura"] = {
292420,
292430,
312900,
411778,
414049,
416558,
416813,
},
["[DNT] Enter Ping"] = {
292421,
},
["[DNT] Leave Ping"] = {
292422,
},
["[DNT] Start Ping"] = {
292428,
},
["Add to Scenario"] = {
292429,
1286248,
},
["Anims: Run/Fly/Swim/Walk/Sprint -> Stand"] = {
292432,
},
["Fail Scenario"] = {
292436,
},
["Shutdown Scenario"] = {
292438,
},
["Bloodscent"] = {
292441,
292442,
},
["Throwing Vial"] = {
292446,
},
["Blue - Base"] = {
292447,
},
["Increment Jaina Flying Ship Stalkers [DNT]"] = {
292448,
},
["Righteous Inspiration"] = {
292460,
},
["Construction Window: Drill Rig Quest"] = {
292464,
},
["Wizard Hat"] = {
292466,
},
["[DNT] Boat Stops"] = {
292471,
},
["Construction Window: Racetrack"] = {
292476,
},
["Has Contributed to Racetrack"] = {
292477,
},
["Contribute Spare Parts (25) - Racetrack"] = {
292478,
},
["Contribute Energy Cell (1) - Racetrack"] = {
292479,
},
["Summon Energized Scraphound"] = {
292480,
294016,
},
["Construction - Gears Visual - Charging Station"] = {
292484,
},
["Kill Credit and Clone Events"] = {
292487,
293975,
},
["AOE Kill Credit: Racetrack Generator"] = {
292488,
},
["Embrace of the Loa"] = {
292492,
292751,
292752,
296451,
},
["Leap to Target - UNUIUSED"] = {
292500,
},
["Crate Defense Ring"] = {
292502,
},
["Crate Defense Attacker Ping"] = {
292503,
},
["Crate Defense Ring Sanctuary"] = {
292504,
},
["Quest Ping [DNT]"] = {
292508,
},
["8.0 Carry Goblin Battery"] = {
292509,
},
["Summon Rocket-Chief"] = {
292511,
292512,
},
["Mechagon - Weaponbuilder Minigame Tracking Aura"] = {
292513,
},
["Trigger Remove Batteries"] = {
292514,
},
["Trigger Remove Explosives"] = {
292515,
},
["Trigger Remove Cogs and Springs"] = {
292516,
},
["Trigger Remove Volatile Liquid"] = {
292517,
},
["Remove a Stack of Mechagon- Weaponbuilder Minigame Tracking Aura"] = {
292518,
},
["Trigger Cogs and Springs Visual"] = {
292519,
},
["Throw Springs and Cogs"] = {
292520,
},
["Trigger Explosives Visual"] = {
292521,
},
["Trigger Batteries Visual"] = {
292522,
},
["Trigger Volatile Liquid Visual"] = {
292523,
},
["Throw Batteries"] = {
292524,
},
["Throw Volatile Liquid"] = {
292525,
},
["Weapon Table Visual 1"] = {
292527,
},
["Weapon Table Visual 2"] = {
292528,
},
["Weapon Table Visual 3"] = {
292529,
},
["Mechagon - Weaponbuilder Minigame Skaggit - Comment Aura"] = {
292530,
},
["Need Ingredient C"] = {
292531,
},
["Need Ingredient B"] = {
292532,
},
["Need Ingredient A"] = {
292533,
},
["Need Ingredient D"] = {
292534,
},
["Heritage of Gnomeregan"] = {
292536,
296926,
},
["Correspondence Collected Credit"] = {
292537,
292564,
},
["Mount Construction Tracking Quest 1"] = {
292538,
300599,
},
["Alliance Intro (DNT)"] = {
292539,
292798,
292831,
},
["[DNT] Elemental Channel Wind"] = {
292540,
},
["[DNT] Elemental Channel Log Carry"] = {
292541,
},
["Orc Mask"] = {
292543,
},
["Wanderer's Festival Lantern"] = {
292544,
},
["[DNT] Carry Metal Bars"] = {
292545,
},
["[DNT] Throw Barrel"] = {
292547,
300991,
},
["[DNT] Picked Anduin's Wrath"] = {
292550,
},
["[DNT] Picked Dawnsailor"] = {
292551,
},
["[DNT] Picked Tiffin's Melody"] = {
292552,
},
["[DNT] Picked The Lionheart"] = {
292553,
},
["Arthur Takeover"] = {
292559,
292561,
292583,
},
["Crushing Grasp"] = {
292563,
292566,
292570,
},
["A Tragic Wail"] = {
292574,
},
["A Different Point of View"] = {
292577,
},
["Campfire Nearby"] = {
292579,
},
["Cosmetic Energized"] = {
292588,
},
["Cosmetic Hologram Energized"] = {
292591,
},
["Stolen Energy"] = {
292597,
292605,
},
["[DNT] Name Ship Convo"] = {
292602,
},
["Ping Tess"] = {
292603,
296498,
296500,
296501,
296505,
},
["Madness: Drowning"] = {
292612,
},
["Contribute Currency (20) - Drill Rig Tutorial"] = {
292614,
},
["[DNT] Placeholder RTC"] = {
292615,
292616,
298475,
321981,
372733,
},
["On Second Quest Backup"] = {
292617,
},
["Contribute Currency (1) - Drill Rig Tutorial"] = {
292618,
},
["Reform FX"] = {
292619,
},
["Drill Rig Completed"] = {
292620,
},
["Allied Race: Kul Tiran"] = {
292621,
},
["Play RTC: [HIR] Hati's Rebirth Credit"] = {
292622,
},
["Play RTC: [HIR] Hati's Rebirth"] = {
292623,
},
["Summon Alarian"] = {
292631,
292632,
},
["Ping Alarian"] = {
292634,
},
["Lightning Missiles"] = {
292637,
292638,
},
["Reform Hati"] = {
292639,
292660,
},
["Hati Spirit Transform"] = {
292642,
},
["BM Spec Confirmation Dialogue"] = {
292645,
},
["Storm Nimbus"] = {
292648,
295157,
},
["Tame Hati Backup"] = {
292651,
},
["Nimbus Rain"] = {
292652,
},
["Forming"] = {
292661,
359199,
},
["Leaky Gunpowder Barrel (DNT)"] = {
292662,
292674,
},
["Formed"] = {
292665,
},
["Madness: Exposed"] = {
292667,
},
["Ricket's Special Delivery"] = {
292671,
292672,
467787,
467788,
},
["Contribute Currency (75) - Drill Rig Tutorial"] = {
292676,
},
["Cancel Leaky Gunpowder Barrel (DNT)"] = {
292678,
},
["Delormi Teleport Cosmetic 01"] = {
292679,
},
["Delormi Teleport Cosmetic - Spawn Point"] = {
292680,
},
["Delormi Teleport Cosmetic 02"] = {
292682,
},
["Delormi - Shadowy Ghost Visual 01 (DNT)"] = {
292683,
},
["Delormi - Shadowy Ghost Visual 02 (DNT)"] = {
292684,
},
["Delormi - Shadowy Ghost Visual 03 (DNT)"] = {
292685,
},
["Delormi - Shadowy Ghost Visual 04 (DNT)"] = {
292687,
},
["Push Quest"] = {
292688,
},
["Nullification Field"] = {
1256010,
1269640,
},
["Summon Microbot Shielder"] = {
292694,
292697,
},
["Summon Microbot Shielder - Aura - Cancel"] = {
292696,
},
["Blade of Fury"] = {
292705,
},
["Blue - V1"] = {
292706,
},
["Blue - V2"] = {
292707,
},
["Blue - V3"] = {
292708,
},
["Two Handed Mace Abilities (DNT)"] = {
292709,
},
["Energy Barrage"] = {
292713,
368243,
},
["Druidic Investigation"] = {
292715,
292940,
},
["Yellow - Base"] = {
292723,
},
["Yellow - V1"] = {
292724,
},
["Yellow - V2"] = {
292725,
},
["Yellow - V3"] = {
292726,
},
["Red - Base"] = {
292727,
},
["Red  - V1"] = {
292728,
},
["Red  - V2"] = {
292729,
},
["Red  - V3"] = {
292730,
},
["Essence of Titanstrike"] = {
292731,
},
["Summon Essence of Hati"] = {
292732,
292762,
292787,
292789,
292791,
292793,
},
["Delormi Right Herself (DNT)"] = {
292735,
},
["[DNT] Brewing Storm"] = {
292737,
292738,
292739,
},
["H.A.R.D.M.O.D.E."] = {
292741,
292744,
292745,
292746,
292747,
292750,
292781,
292782,
292783,
292784,
292805,
292806,
296468,
296469,
297139,
297140,
},
["Maintained Summon Guardian - Delormi (DNT)"] = {
292743,
},
["Summon Guardian - Delormi (DNT)"] = {
292749,
},
["Receive Two Handed Mace"] = {
292753,
},
["Desummon Hati"] = {
292754,
},
["Receive Hunting Rifle"] = {
292755,
},
["Pet Battle Dungeon: Stratholme"] = {
292759,
302082,
},
["Essence of Eaglewatch"] = {
292761,
},
["Delormi Close Portal (DNT)"] = {
292765,
},
["A Stitch in Time - Delormi Mend Rift (DNT)"] = {
292766,
},
["Create Delormi's Thread - (DNT)"] = {
292768,
},
["A Stitch in Time - Delormi's Synchronous Thread - Effect (DNT)"] = {
292770,
},
["Essence of Elekk's Thunder"] = {
292786,
},
["Essence of Boarshot Cannon"] = {
292788,
},
["Essence of Serpentbite"] = {
292790,
},
["Essence of Hati's Sacrifice"] = {
292792,
},
["Awake the Crabs"] = {
292795,
},
["Delormi Cast Teleport Spell (DNT)"] = {
292796,
},
["Teleport to Caverns of Time - Cosmetic"] = {
292797,
},
["Movement  Tutorial Delay"] = {
292799,
},
["TUTORIAL (DNT)"] = {
292802,
292803,
299429,
},
["Hide other Players"] = {
292804,
447535,
1323026,
1323028,
1328516,
},
["Cancel Skull Aura"] = {
292807,
},
["Timer Reset"] = {
292809,
},
["Crab Migration"] = {
292811,
},
["Delormi - Cosmetic Aura (DNT)"] = {
292814,
},
["Fly with Feathers"] = {
292819,
292827,
},
["Time Rift Cast - Beam"] = {
292820,
},
["Mind Scramble"] = {
1216901,
},
["[DNT] Failsafe Rowboat"] = {
292830,
},
["[DNT] Rowboat Failsafe"] = {
292832,
292833,
},
["Teleport: Floor A"] = {
292835,
298271,
},
["Teleport: Floor B"] = {
292836,
},
["Teleport: Floor C"] = {
292837,
},
["Teleport: Floor D"] = {
292838,
},
["Teleport: Floor E"] = {
292839,
},
["Teleport: Floor F"] = {
292840,
},
["Teleport: Boss Floor A"] = {
292842,
},
["Teleport: Boss Floor B"] = {
292843,
},
["[DNT] Ship Blessing"] = {
292845,
},
["Seam Stress - Delormi Freed (DNT)"] = {
292851,
},
["Help!"] = {
292853,
292854,
},
["Reprogramming Complete Credit"] = {
292855,
},
["Reprogramming Step Credit"] = {
292856,
},
["Seam Stress - Trigger Portal Rift"] = {
292861,
},
["Seam Stress - Abandon Spell"] = {
292862,
},
["[DNT] Phasing Dummy Aura"] = {
292864,
},
["Summon Neri"] = {
292865,
301804,
301805,
},
["Chronal Shielding"] = {
292868,
},
["Home Sweet Home Ping"] = {
292869,
},
["Infinite Transformation"] = {
292871,
},
["Neri Ping"] = {
292872,
},
["Slime Attack"] = {
292873,
},
["Slime Find Target"] = {
292874,
},
["Slime Passive"] = {
292876,
},
["Summon Blue Snail"] = {
292877,
},
["Return to Main"] = {
292879,
},
["Debugging Complete"] = {
292881,
},
["Debugging Feathers"] = {
292882,
},
["Whale Shark Bite"] = {
292883,
},
["Equipping"] = {
292885,
315271,
},
["Awaiting Input"] = {
292886,
},
["Summon Hungry Slime"] = {
292887,
},
["Squishing"] = {
292897,
297272,
},
["Pulling Delta Wire"] = {
292905,
},
["NRG-100"] = {
292906,
},
["Corrupted Ice Shard"] = {
292907,
},
["System Overloaded!"] = {
292915,
},
["Error 37"] = {
292916,
},
["Hit Any Key"] = {
292917,
294076,
},
["Attach Delta Wire"] = {
292918,
},
["Clear Cache"] = {
292919,
},
["Reboot System"] = {
292920,
},
["Eternal Torment"] = {
318464,
350075,
355790,
358962,
},
["Cosmetic Spirit Hold"] = {
292928,
},
["[DNT] Teleport: Stranglethorn Vale"] = {
292929,
},
["[DNT] Teleport: Un'goro"] = {
292933,
},
["[DNT] Kill Credit: Follow the Spirit"] = {
292934,
},
["Delormi - Teleport Player Home (DNT)"] = {
292936,
},
["Cosmetic Spirit Hold - Giant"] = {
292941,
},
["Recipe: Synchronous Thread"] = {
292948,
},
["Cosmetic - Channel Arcane"] = {
292949,
397427,
},
["Chris Test Repair"] = {
292951,
},
["[DNT] Teleport: Val'sharah"] = {
292953,
},
["Rabbit Illusion"] = {
292954,
},
["[DNT] Teleport: Zuldazar"] = {
292955,
},
["Fireworks Illusion"] = {
292956,
},
["Dread"] = {
1329859,
},
["[DNT] Flag Tracking Quest"] = {
292967,
302859,
302863,
308236,
327078,
327079,
344139,
344141,
348442,
362556,
386172,
387546,
387958,
390535,
390536,
390538,
390539,
390544,
390545,
390547,
390549,
390551,
390553,
390595,
390598,
390600,
390601,
390603,
390604,
390605,
390606,
390607,
390608,
399693,
412509,
418513,
427188,
427305,
427317,
427463,
427466,
427482,
427483,
427650,
431630,
432323,
432825,
432827,
434965,
434966,
434967,
434968,
442539,
442800,
442906,
442910,
443731,
443748,
443749,
443751,
443752,
443753,
443754,
448395,
448396,
448397,
474659,
474662,
1218009,
1221192,
1240887,
1276764,
1278247,
1278248,
1282580,
1285939,
1285940,
1285941,
1285942,
1289835,
1289836,
1289837,
1289838,
1289839,
1289840,
1289841,
1289842,
1289843,
1289844,
1289845,
1289846,
1291675,
1302382,
1302383,
1306397,
1306398,
1306399,
1306400,
1306401,
1306402,
1306403,
1306404,
1306405,
1306406,
1306407,
1306408,
},
["Re-Energized OLD DELETE"] = {
292969,
},
["Foul Manifestation - Emerge"] = {
292973,
},
["Room Flush"] = {
292978,
},
["Power Tracker"] = {
292979,
325852,
331565,
},
["[DNT] Feed Direhorn"] = {
292983,
292988,
295503,
295598,
},
["Feathers Taxi"] = {
292984,
},
["[DNT] Add 250 Rep"] = {
292986,
},
["[DNT] Add 500 Rep"] = {
292987,
},
["Create Primordial Races"] = {
292989,
},
["[DNT] Intro Complete"] = {
292992,
},
["Create Dungard Codex"] = {
292995,
},
["Call Neri"] = {
292997,
292998,
292999,
295268,
295269,
305307,
306847,
},
["Level 1 Aura"] = {
293002,
293533,
297469,
297501,
297599,
297629,
297661,
},
["Level 2 Aura"] = {
293003,
293538,
297470,
297503,
297600,
297630,
297669,
},
["Level 3 Aura"] = {
293004,
293539,
297471,
297504,
297601,
297631,
297670,
},
["Level 4 Aura"] = {
293005,
293540,
297472,
297505,
297602,
297632,
297671,
},
["Level 5 Aura"] = {
293006,
293541,
297473,
297506,
297603,
297633,
297674,
},
["Nose to the Ground"] = {
293009,
},
["Tap List: Force Cast Aura"] = {
293010,
341835,
351514,
352905,
360924,
},
["I Can Drain This Scraphound [DNT]"] = {
293011,
},
["Armory Chest"] = {
293018,
},
["Azeroth's Undying Gift"] = {
293019,
294650,
294653,
294655,
295872,
298080,
298081,
},
["Flameheart Essence"] = {
293020,
},
["Call Vim"] = {
293021,
293213,
293243,
},
["Call Poen"] = {
293022,
293212,
293234,
},
["Pick a Friend"] = {
293023,
},
["Obleron Endurance"] = {
303846,
308205,
347943,
352100,
},
["Obleron Endurance x3"] = {
293027,
},
["Unwavering Ward"] = {
299544,
},
["Life-Binder's Invocation"] = {
299520,
299521,
},
["Judgment of Mechagon"] = {
293033,
301014,
301018,
301019,
301057,
},
["Slime Pull"] = {
293034,
293497,
},
["Eat Target"] = {
293035,
},
["Essence Siphon"] = {
293037,
1249346,
},
["NRG-100 - Tesla Coil"] = {
293038,
},
["Snail Consumed"] = {
293040,
},
["Dragon Flying (DNT)"] = {
293043,
},
["Broken Stick"] = {
293045,
},
["Shrines - Fixed Cosmetic Transition"] = {
293046,
},
["[DNT] Hatchling Growth Bar"] = {
293047,
},
["Terrified Squirrel"] = {
293051,
},
["Frantic Thrash"] = {
293052,
},
["Razor Spine"] = {
293053,
374619,
},
["Detection Algorithm"] = {
293056,
294313,
},
["[DNT] Kill Credit: Play"] = {
293059,
},
["Swap Auras on Corpse"] = {
293060,
352912,
},
["Energy Blast"] = {
293062,
1224809,
},
["Crumbling Walls"] = {
293063,
293064,
293065,
},
["Recipe: Mallet of Thunderous Skins"] = {
293067,
},
["Energy Cell Charged"] = {
293070,
},
["Suspicious Pawprint"] = {
293071,
368125,
},
["Helpful NPCS"] = {
293077,
},
["SQUEAK!"] = {
293078,
},
["[DNT] Create Fruit"] = {
293079,
},
["[DNT] Kill Credit: Treat"] = {
293080,
},
["[DNT] AICast Pet"] = {
293082,
},
["Ride Gyrphon"] = {
293087,
293092,
},
["Ride Aviash"] = {
293096,
},
["Entering Race"] = {
293103,
293324,
293374,
293375,
293376,
293377,
293378,
293379,
},
["More Vehicles"] = {
293114,
293182,
293183,
293185,
},
["Build-a-pet - Summon unit 1"] = {
293120,
},
["Racetrack: Console 1 - Reverse Cast Ride Aura"] = {
293124,
},
["Drum of Primal Might"] = {
293135,
},
["Subroutine: Overclock"] = {
293136,
},
["Overclocked"] = {
293142,
},
["Tonk the Terrible"] = {
293150,
},
["Remove Aura-Learn Special Recipes - Make Some Noise (DNT)"] = {
293161,
},
["Racetrack: Summoned Vehicle - Reverse Cast Ride Aura"] = {
293162,
},
["Minnow Vac"] = {
293171,
293172,
293178,
293303,
293547,
293556,
293773,
},
["Remove Armory Upgrades"] = {
293188,
},
["Start Tracing"] = {
293224,
},
["Exit Vehicle (Ping Summons)"] = {
293228,
},
["Exit Vehicle (Console 1 - Teleport)"] = {
293235,
},
["Exit Vehicle (Console 1 - Clear World State)"] = {
293236,
},
["Summon Minnow Tank"] = {
293249,
},
["A Turtle Made it to the Water"] = {
293252,
},
["Minnow Sorter Pipe"] = {
293260,
},
["Player Proxy (Console 1)"] = {
293265,
343957,
},
["Storm Essence"] = {
293271,
293280,
293283,
293284,
293285,
293295,
293297,
293366,
},
["Vehicle Selection In Progress"] = {
293318,
},
["Player Proxy (Console 2)"] = {
293327,
},
["Player Proxy (Console 3)"] = {
293328,
},
["Player Proxy (Console 4)"] = {
293329,
},
["Player Proxy (Console 5)"] = {
293330,
},
["Player Proxy (Console 6)"] = {
293333,
},
["Player Proxy (Console 7)"] = {
293334,
},
["Player Proxy (Console 8)"] = {
293336,
},
["Racetrack: Console 2 - Reverse Cast Ride Aura"] = {
293345,
},
["Teleport to Vorrik's Sanctum"] = {
293816,
},
["Racetrack: Console 3 - Reverse Cast Ride Aura"] = {
293346,
},
["Racetrack: Console 4 - Reverse Cast Ride Aura"] = {
293347,
},
["Racetrack: Console 5 - Reverse Cast Ride Aura"] = {
293348,
},
["Racetrack: Console 6 - Reverse Cast Ride Aura"] = {
293349,
},
["Racetrack: Console 7 - Reverse Cast Ride Aura"] = {
293350,
},
["Racetrack: Console 8 - Reverse Cast Ride Aura"] = {
293351,
},
["Exit Vehicle (Console 2 - Teleport)"] = {
293353,
},
["Exit Vehicle (Console 3 - Teleport)"] = {
293355,
},
["Exit Vehicle (Console 4 - Teleport)"] = {
293356,
},
["Exit Vehicle (Console 5 - Teleport)"] = {
293357,
},
["Exit Vehicle (Console 6 - Teleport)"] = {
293358,
},
["Exit Vehicle (Console 7 - Teleport)"] = {
293359,
},
["Exit Vehicle (Console 8 - Teleport)"] = {
293360,
},
["Exit Vehicle (Console 2 - Clear World State)"] = {
293363,
},
["Exit Vehicle (Console 3 - Clear World State)"] = {
293364,
},
["Exit Vehicle (Console 4 - Clear World State)"] = {
293365,
},
["Exit Vehicle (Console 5 - Clear World State)"] = {
293367,
},
["Exit Vehicle (Console 6 - Clear World State)"] = {
293368,
},
["Exit Vehicle (Console 7 - Clear World State)"] = {
293369,
},
["Exit Vehicle (Console 8 - Clear World State)"] = {
293370,
},
["End Race (World State)"] = {
293388,
},
["Hundred-Fathom Lure"] = {
293394,
},
["Level 1"] = {
293406,
},
["Level 2"] = {
293407,
},
["Level 3"] = {
293408,
},
["Level 4"] = {
293409,
},
["Level 5"] = {
293410,
},
["Cancel Level Selection Auras"] = {
293411,
},
["Tesla Coil 1 Blue - Area"] = {
293415,
},
["Charge 1"] = {
293417,
},
["A Savage Path Through Time: On Aura Removed Start Quest"] = {
293440,
},
["Oceanic Essence"] = {
293455,
293459,
293464,
293465,
293468,
293475,
293478,
293489,
},
["Tesla Coil 2 - Area"] = {
293457,
},
["Charge 2"] = {
293460,
},
["Tesla Coil 3 - Area"] = {
293466,
},
["Charge 3"] = {
293471,
},
["Tesla Coil 4 - Area"] = {
293476,
},
["Racetrack: Finish (Area Trigger)"] = {
293481,
},
["Rocket Powered Fel Rush"] = {
293482,
293595,
},
["Racetrack: Finish (Check Results)"] = {
293484,
},
["Stunned!"] = {
293485,
316298,
316326,
},
["Racetrack: Finish (Place 1)"] = {
293486,
},
["Newborn Zealotry"] = {
293503,
},
["Level 6"] = {
293508,
},
["Racetrack: Finish (Place 2)"] = {
293515,
},
["Racetrack: Finish (Place 3)"] = {
293518,
},
["Racetrack: Finish (Place 4)"] = {
293520,
},
["Racetrack: Finish (Place 5)"] = {
293521,
},
["Racetrack: Finish (Place 6)"] = {
293522,
},
["Racetrack: Finish (Place 7)"] = {
293523,
},
["Racetrack: Finish (Place 8)"] = {
293524,
},
["Shattered Ruby"] = {
293527,
},
["Cat's Quickness"] = {
293529,
},
["Despawn All Racetrack Vehicles"] = {
293530,
},
["Friend Aura"] = {
293532,
},
["Suction Tube Catchable"] = {
293537,
},
["Roadrash Recharge"] = {
293548,
},
["Tortollan Young - Hello"] = {
293552,
},
["Electric Wave"] = {
293577,
293578,
},
["Wild Swing"] = {
293580,
341349,
},
["Fire Trail"] = {
293594,
},
["Communing with Elune"] = {
293603,
},
["Essence of Rage"] = {
293614,
293615,
},
["Automatic Oxygenation"] = {
293620,
},
["Placing Lure"] = {
293637,
1221334,
1228291,
},
["Churning Water"] = {
293656,
1245333,
1245382,
},
["Neural Autonomy"] = {
293664,
},
["Encroaching Spark"] = {
293666,
293830,
293835,
293841,
},
["Despawn Oculus"] = {
293668,
},
["Chainblade"] = {
293670,
},
["Secret Fish Goggles"] = {
293698,
293713,
293715,
293719,
293740,
293768,
293769,
293770,
293772,
303719,
303728,
},
["Teleport to Atal'gral"] = {
293674,
},
["Teleport to Castaway Encampment"] = {
293675,
},
["Teleport to Xibala - Alliance"] = {
293676,
},
["Teleport to Seekers' Outpost"] = {
293678,
},
["Teleport to Scaletrader Post"] = {
293679,
},
["Chainsaw Glaives"] = {
293680,
},
["Teleport to Nesingwary's Trek"] = {
293681,
},
["Teleport to Garden of the Loa"] = {
293682,
},
["Teleport to Isle of Fangs"] = {
293684,
},
["Teleport to Temple of the Prophet"] = {
293686,
},
["Teleport to The Great Seal"] = {
293687,
},
["Teleport to The Mugambala"] = {
293688,
},
["Teleport to Warbeast Kraal"] = {
293689,
},
["Teleport to Xibala - Horde"] = {
293690,
},
["Teleport to Zeb'ahari"] = {
293693,
},
["Sheathe Chainsaw Glaives"] = {
293706,
},
["Remove Gem Test"] = {
293707,
},
["Unstoppable Peepers"] = {
293711,
},
["Longstride"] = {
293712,
},
["Grab Fish"] = {
293714,
293771,
300924,
345056,
391129,
1295441,
1310280,
1310292,
},
["Internal Generator"] = {
293717,
293718,
},
["Hindered"] = {
293721,
},
["Schleimphage Feeding Tracker"] = {
293775,
},
["Anodized Coilbearer Visual"] = {
293782,
304275,
},
["Ping for Collection"] = {
293783,
},
["[DNT] Turn Statue"] = {
293786,
},
["Mod Scale -15%"] = {
293787,
},
["Roller Coaster Sound - Slow"] = {
293788,
},
["Roller Coaster Sound - Medium [DOES NOT CANCEL]"] = {
293789,
},
["Roller Coaster Sound - Fast"] = {
293790,
},
["Roller Coaster Sound - Very Fast"] = {
293791,
},
["Roller Coaster Sound - Climbing"] = {
293792,
},
["Roller Coaster Sound - Brake One-Shot"] = {
293793,
},
["Roller Coaster Sound - Start One-Shot"] = {
293794,
},
["Dark Corruption"] = {
293924,
295155,
300709,
307516,
},
["Roller Coaster Sound - Clear All"] = {
293797,
},
["Teleport to Fort Victory"] = {
293799,
},
["Teleport to Redfield's Watch"] = {
293800,
},
["Teleport to Zul'jan Ruins"] = {
293802,
},
["Teleport to Zo'bal Ruins"] = {
293803,
},
["Teleport to Gloom Hollow"] = {
293804,
},
["Cancel Theramore Time Travelling [DNT]"] = {
293806,
},
["Viewing Destruction of Theramore"] = {
293807,
398925,
},
["Essence Burst"] = {
293923,
359565,
369297,
396187,
},
["Teleport to Deadwood Cove"] = {
293811,
},
["Teleport to Sanctuary of the Devoted"] = {
293812,
},
["Teleport to Scorched Sands Outpost"] = {
293813,
},
["Teleport to Shatterstone Harbor"] = {
293815,
},
["Teleport to Tortaka Refuge"] = {
293817,
},
["Teleport to Vulpera Hideaway"] = {
293818,
},
["Phased"] = {
293819,
304387,
1247038,
},
["Teleport to Temple of Akunda"] = {
293820,
},
["Teleport to Anyport"] = {
293821,
},
["Roller Coaster Sound - Steep Descent One-Shot"] = {
293823,
},
["Gnomebot Coil Visual"] = {
293824,
},
["Overengineered Coilbot Visual"] = {
293825,
},
["Cancel Viewing Destruction [DNT]"] = {
293826,
398926,
},
["Schleimphage 1 Fed"] = {
293828,
},
["Toa Spell Ping"] = {
293829,
},
["Double Vision Aura"] = {
293831,
294990,
294991,
296412,
},
["Lightning Orb Visual"] = {
293832,
},
["Locus of Storm"] = {
293834,
293855,
},
["Locus of Ocean"] = {
293836,
293857,
},
["Locus of Void"] = {
293837,
293860,
},
["Teleport to Krazzlefrazz Outpost"] = {
293842,
},
["Teleport to Mudfisher Cove"] = {
293843,
},
["Teleport to Swiftwind Post"] = {
293844,
},
["Teleport to Timbered Strand"] = {
293845,
},
["Teleport to Hangman's Point"] = {
293846,
},
["Teleport to Trader's Camp"] = {
293847,
},
["Teleport to Fallhaven"] = {
293848,
},
["Teleport to Arom's Stand"] = {
293849,
},
["Teleport to Falconhurst"] = {
293850,
},
["Roller Coaster Sound - Dummy"] = {
293851,
},
["Activate Anti-Personnel Squirrel"] = {
293854,
},
["Teleport to Watchman's Rise"] = {
293856,
},
["Scale Up!"] = {
293862,
},
["Leaving Spell Ping"] = {
293863,
},
["Communing with the Earth Mother"] = {
293864,
},
["Summon Microbot Enhancer"] = {
293868,
293869,
},
["Teleport to Bridgeport"] = {
293870,
},
["Summon Microbot Enhancer - Aura - Cancel"] = {
293871,
},
["Teleport to Castaway Point"] = {
293872,
},
["Teleport to Hatherford"] = {
293873,
},
["Teleport to Kennings Lodge"] = {
293875,
},
["Teleport to Norwington Estate"] = {
293876,
},
["Teleport to Outrigger Post"] = {
293877,
},
["Teleport to Plunder Harbor"] = {
293878,
},
["Teleport to Stonefist Watch"] = {
293879,
},
["Teleport to Timberfell Outpost"] = {
293880,
},
["Teleport to Tradewinds Market"] = {
293881,
},
["Teleport to Vigil Hill"] = {
293882,
},
["Teleport to Waning Glacier"] = {
293883,
},
["Teleport to Wolf's Den"] = {
293885,
},
["Impounded"] = {
293892,
},
["Roller Coaster Sound - Descent"] = {
293897,
},
["Slime Cosmetic"] = {
293898,
},
["Clear EdgeGlow"] = {
293901,
},
["Inherit Sword and Shield"] = {
293902,
},
["Sword and Shield Abilities (DNT)"] = {
293903,
},
["Teleport to Stonetusk Watch"] = {
293904,
},
["Teleport to Hillcrest Pasture"] = {
293905,
},
["Teleport to Ironmaul Overlook"] = {
293906,
},
["Teleport to Windfall Cavern"] = {
293907,
},
["Teleport to Warfang Hold"] = {
293908,
},
["Teleport to Diretusk Hollow"] = {
293909,
},
["Teleport to Seekers' Vista"] = {
293910,
},
["Teleport to Fort Daelin"] = {
293912,
},
["Teleport to Millstone Hamlet"] = {
293913,
293918,
},
["Teleport to Deadwash"] = {
293914,
},
["Teleport to Brennadam"] = {
293915,
},
["Teleport to Mildenhall Meadery"] = {
293916,
},
["Teleport to Tidecross"] = {
293917,
},
["Energy Leak"] = {
293921,
1219227,
1228079,
},
["The Scrap King"] = {
293922,
},
["[DNT] Auto-Complete"] = {
293927,
},
["Overcharging"] = {
293932,
328685,
328719,
},
["Inanis Spell Ping"] = {
293942,
},
["In the Armory"] = {
293950,
},
["Shadow Rooted"] = {
293955,
},
["Mawstone"] = {
293956,
294113,
294114,
},
["Increased Vitality"] = {
293958,
},
["Drain Vitality"] = {
293960,
293961,
293962,
293963,
293964,
293966,
294008,
294010,
},
["Summon Energized Scrapbot"] = {
293972,
},
["Garrosh: Summon Vehicle"] = {
293973,
},
["Base Choice (DNT)"] = {
293974,
},
["Inherit Arcane Magic"] = {
293987,
},
["Arcane Abilities (DNT)"] = {
293989,
},
["Rifle Abilities (DNT)"] = {
293993,
},
["High-Explosive Rocket"] = {
293996,
303157,
},
["Crafting Drums"] = {
294002,
},
["Seeker's Song"] = {
294003,
296057,
},
["Amenable Departure"] = {
294004,
},
["Trogg Gas Mask"] = {
294006,
},
["Launch High-Explosive Rockets"] = {
294015,
},
["Destabilized Vitality"] = {
294017,
},
["Trogg Helmet 1"] = {
294019,
300624,
},
["Summon Energized Pestbot (Minus)"] = {
294021,
},
["Summon Energized Scrapbot (Minus)"] = {
294023,
},
["Summon Energized Microbot (Minus)"] = {
294024,
},
["Frenzy Strikes"] = {
1217377,
},
["Set Health (Random 75%-100%)"] = {
294030,
},
["Sparks Head"] = {
294033,
},
["Angry!"] = {
294036,
472335,
},
["Wiggleflip"] = {
294037,
},
["Teleport to Neltharion's Lair (HoA Scenario)"] = {
294040,
295056,
295069,
},
["Remove Sword and Shield"] = {
294045,
},
["Reset Player (DNT)"] = {
294046,
},
["Summon Guardian: Ebonhorn"] = {
294048,
},
["Cosmetic - Stunned Breakable"] = {
294049,
},
["Cosmetic - Stunned Breakable (Lower Visual)"] = {
294050,
},
["Dead Robot"] = {
294054,
},
["Teleport Out Of Emerald Dreamway"] = {
294057,
},
["High-Explosive Rockets"] = {
294098,
},
["Summon Energized Scraphound (Minus)"] = {
294059,
},
["Whispers of N'Zoth"] = {
294060,
300734,
300736,
321426,
},
["Flying Peck"] = {
294061,
294064,
294073,
},
["Summon Energized Scrapbot (Elite - Sparks Head)"] = {
294062,
},
["Enchants - Weapon - Bow - LIA"] = {
294066,
},
["Carrot Daggers Visual Aura"] = {
294067,
},
["Inherit Magical Melee"] = {
294074,
},
["Magical Melee Abilities (DNT)"] = {
294075,
},
["Second Choice (DNT)"] = {
294077,
},
["Clear Cache!"] = {
294078,
},
["PvP Supply Drop Open - Horde Wins (Nazmir)"] = {
294079,
},
["Reboot System!"] = {
294080,
},
["PvP Supply Drop Open - Horde Wins (Stormsong)"] = {
294081,
},
["PvP Supply Drop Open - Horde Wins (Tiragarde)"] = {
294082,
},
["PvP Supply Drop Open - Horde Wins (Vol'dun)"] = {
294083,
},
["PvP Supply Drop Open - Horde Wins (Zuldazar)"] = {
294084,
},
["PvP Supply Drop Open - Alliance Wins (Nazmir)"] = {
294085,
},
["PvP Supply Drop Open - Alliance Wins (Stormsong)"] = {
294086,
},
["PvP Supply Drop Open - Alliance Wins (Tiragarde)"] = {
294087,
},
["PvP Supply Drop Open - Alliance Wins (Vol'dun)"] = {
294088,
},
["PvP Supply Drop Open - Alliance Wins (Zuldazar)"] = {
294089,
},
["Remove Magical Melee"] = {
294090,
},
["A Good Eye-dea"] = {
294092,
},
["Paladin Abilities (DNT)"] = {
294093,
294149,
},
["Carrot Missiles"] = {
294095,
294099,
},
["Excess Energy"] = {
1292280,
1297959,
1297965,
},
["NRG-100 - Periodic Damage"] = {
294097,
},
["Exsanguinated"] = {
294100,
328897,
},
["[DNT] Communing with Jani Clean-up"] = {
294106,
},
["Metallic Jaws"] = {
294107,
298894,
331548,
},
["Seal Fissure"] = {
294116,
294118,
294125,
294132,
294595,
},
["Visor of the Firstborn"] = {
294130,
},
["Red Team"] = {
294136,
295934,
295935,
},
["Obleron Armaments"] = {
294138,
362182,
},
["Drums Crafted"] = {
294139,
294344,
},
["Embrace Madness"] = {
294140,
},
["Primal Might: Cat's Quickness"] = {
294142,
},
["Inherit Paladin Abilities"] = {
294144,
},
["Third Choice (DNT)"] = {
294145,
},
["Remove Paladin Abilities"] = {
294146,
},
["Wrench Bot Comment"] = {
294147,
},
["Final Reset Player (DNT)"] = {
294150,
},
["Delay Self and Summons 1"] = {
294153,
},
["Primal Might: Beast's Fury"] = {
294155,
},
["Overwhelming Emptiness"] = {
294157,
294158,
},
["Primal Might: Turtle's Endurance"] = {
294161,
},
["Enchant Test Aura"] = {
294163,
},
["Anims: Run/Fly/Swim -> Walk"] = {
294164,
},
["Portal to Reality"] = {
294166,
},
["Primal Might"] = {
294168,
},
["Critical Shot"] = {
294171,
336048,
355069,
},
["Meatball - Howl"] = {
294172,
},
["Hulking Charge"] = {
294173,
295932,
295933,
468884,
468904,
468912,
468926,
468929,
},
["Wake from the Void"] = {
294176,
294191,
294196,
},
["Spark - Visual Only"] = {
294181,
382460,
403653,
},
["Hungry Slime Check"] = {
294182,
},
["Hotbar Slot 01"] = {
294184,
},
["Jury - Swear In"] = {
294186,
294487,
},
["Twilight Teleport"] = {
294188,
},
["Hotbar Slot 02"] = {
294189,
},
["Hotbar Slot 03"] = {
294190,
},
["Learn Spell Slot 02"] = {
294192,
295573,
},
["Mechanocat Laser Pointer"] = {
294193,
},
["Staff Abilities"] = {
294194,
295658,
},
["Stealthy Steam Vent"] = {
294198,
294201,
294212,
294215,
294267,
294270,
294272,
},
["Hydration"] = {
294203,
365873,
},
["Dummy Aura Spell"] = {
294217,
},
["Dream of the Void"] = {
294218,
},
["Energy Cell Drained [NOT USED]"] = {
294223,
},
["Stomp of the Crucible"] = {
294226,
294232,
294657,
},
["Portal Cosmetic"] = {
294229,
},
["Dark Pleaching"] = {
294236,
},
["Painted Orange"] = {
294248,
},
["Painted Blue"] = {
294249,
406953,
},
["Painted Green"] = {
294250,
318198,
406954,
},
["Stolen Parts Looted"] = {
294251,
},
["Tree Grow"] = {
294252,
},
["Ironspine Protocol"] = {
294936,
294939,
294940,
294941,
294942,
294943,
294944,
295522,
},
["Rubber Ball"] = {
294710,
294712,
295535,
295538,
},
["Successful Remove Aura Visual [DNT]"] = {
294258,
294259,
294260,
294261,
296620,
},
["Soaring Speed"] = {
294264,
338395,
},
["[DNT] Working"] = {
294268,
294269,
294528,
},
["Footstomp"] = {
294271,
},
["Carry Crate (Gnome)"] = {
294281,
},
["Clawed Leap"] = {
294284,
294286,
},
["Jury - Reaction"] = {
294285,
},
["[DNT] Suntouched"] = {
294287,
},
["Clawstorm"] = {
294288,
294289,
},
["Process Waste"] = {
294290,
294291,
1213148,
1213149,
},
["Gain Vitality"] = {
294295,
},
["Secret Spices"] = {
294296,
313174,
},
["Reshaping"] = {
294297,
},
["VFX Test"] = {
294299,
1244408,
1246507,
},
["Steal Pants"] = {
294300,
},
["Shadestep"] = {
294302,
294303,
294304,
294541,
294993,
295002,
297100,
},
["Steal Gloves"] = {
294306,
},
["Steal Shoes"] = {
294307,
},
["Stolen Armor"] = {
294308,
},
["Generic Pet Trigger - 120s"] = {
294309,
},
["Battle Pet - Generic - Jump Charge"] = {
294310,
},
["Luminescent Grouper"] = {
294314,
},
["Luminescent Eel"] = {
294318,
},
["Luminescent Jelly"] = {
294319,
},
["Teleport to Ancient Rest"] = {
294321,
},
["Enchants - Weapon - Gun - LIA"] = {
294322,
},
["Find Thisalee"] = {
294323,
},
["Mega Drill"] = {
294324,
1215409,
},
["Petulant Shove"] = {
294325,
},
["Essence of Vim"] = {
294331,
},
["Jagged Harpoon"] = {
294338,
295188,
295189,
295241,
295295,
295405,
},
["Essence of Vigor"] = {
294340,
},
["Submerge Fragments"] = {
294348,
},
["Summon Chieftain Ancestor"] = {
294352,
294357,
294358,
294359,
},
["Restraint"] = {
294354,
395466,
395482,
},
["Jury - Reaction - Interruption"] = {
294355,
},
["Canned Minnows"] = {
294360,
},
["Following the Trail"] = {
294364,
294382,
294452,
294457,
},
["Blaring Klaxon"] = {
294367,
294374,
},
["Melon"] = {
294368,
294370,
294379,
294419,
},
["Enchants - Weapon - Knife - Swords - LIA"] = {
294372,
},
["Regrowing"] = {
315437,
},
["Lead Home"] = {
294381,
295555,
},
["Thisalee Takeover"] = {
294385,
294386,
294390,
},
["Luminescent Research Notes"] = {
294387,
},
["[DNT] Ping Direhorn - Place Bribe"] = {
294388,
},
["Web Bomb"] = {
439838,
449804,
454316,
1219640,
},
["Grix Cosmetic Roar"] = {
294392,
},
["Zak'aal Cosmetic Roar"] = {
294394,
},
["[DNT] Dummy Periodic Self Ping - Check for Grass"] = {
294395,
},
["Hydrophile"] = {
294396,
},
["[DNT] Dummy Periodic"] = {
294397,
},
["Enchants - Weapon - Fist - LIA"] = {
294400,
},
["Discordant Barrage"] = {
294401,
294402,
},
["Terminus Orb"] = {
294410,
},
["G99.99 Landshark"] = {
294420,
},
["Enchants - Weapon - Axe - LIA"] = {
294421,
},
["Dragging Bloodeyes"] = {
294425,
294474,
},
["Summon Worgen"] = {
294426,
301798,
},
["Kill Credit: Ma'haat Arm Open"] = {
294427,
},
["Enchants - Weapon - Mace - LIA"] = {
294428,
},
["NPC Interact Aura"] = {
294433,
425841,
},
["Jury - Mumble Loop - Aura - Sound Only"] = {
294435,
},
["Burning Cosmetic"] = {
294436,
},
["The Vicious Murderer"] = {
294440,
},
["Schleimphage 2 Fed"] = {
294442,
},
["Schleimphage 3 Fed"] = {
294443,
},
["Schleimphage 4 Fed"] = {
294445,
},
["Judge - Gavel"] = {
294446,
},
["Wolf Approach"] = {
294450,
},
["Threat Detected"] = {
294455,
294739,
294740,
401078,
},
["Barbed Netting"] = {
294456,
},
["Being Dragged"] = {
294461,
317436,
},
["Loot 1"] = {
294463,
},
["Loot 2"] = {
294464,
},
["Loot 3"] = {
294465,
},
["Loot 4"] = {
294466,
},
["Rupert Leaving"] = {
294476,
},
["Detached Thought"] = {
294477,
294483,
},
["Sawblade Equipped"] = {
294486,
},
["Target Available"] = {
294489,
294490,
344516,
},
["Fight Start - Sound Only"] = {
294494,
},
["Uproar"] = {
391572,
},
["Summon Hoplings"] = {
294501,
},
["Throw Melons"] = {
294511,
},
["Summon Vendor"] = {
294512,
},
["Cancel NRG-100 Auras"] = {
294513,
},
["Dark Tear"] = {
473629,
},
["[DNT] Chained"] = {
294520,
294521,
326527,
326529,
342630,
},
["[DNT] Ball Visual"] = {
294524,
},
["Obsidian Reinforcement"] = {
294525,
},
["Alliance Horse"] = {
294529,
296275,
},
["PvP Rune Rejuv Visual"] = {
294534,
},
["Reforged Essence"] = {
294536,
},
["Movement Aura - Cancelled When Player Moves"] = {
294538,
},
["Movement Aura - Cancelled When Player STOPS Moving"] = {
294539,
},
["Chase!"] = {
294543,
},
["Tough!"] = {
294544,
},
["Frenzy!"] = {
294546,
375359,
},
["Begin Movement Reminders"] = {
294547,
},
["Spanner Storm"] = {
294554,
294556,
294558,
},
["Maintain: Ebonhorn"] = {
294555,
},
["[DNT] Hatchling Daily Tracking Quest"] = {
294560,
},
["Dowsing Rod"] = {
294562,
344590,
348708,
},
["PvP Rune Cooldown Reset Visual"] = {
294566,
},
["Mylune's Rejuvenating Presence"] = {
294567,
},
["Day One"] = {
294570,
},
["Portal Room Controller"] = {
294574,
},
["Riftwalk"] = {
347617,
347618,
347619,
347620,
350397,
360808,
360810,
1256011,
1269641,
},
["Obleron Spikes"] = {
303842,
347944,
352102,
},
["Hati Jump"] = {
294580,
},
["Backfired!"] = {
294585,
},
["Boiling Cauldron Cosmetic - Zandalar"] = {
294589,
},
["Obleron Winds"] = {
303844,
347945,
358020,
},
["Obleron Talisman"] = {
303845,
347946,
},
["Electrical Fire"] = {
294599,
294613,
298355,
},
["Obleron Ephemera"] = {
303847,
347947,
},
["Obleron Ephemera x3"] = {
294604,
},
["[DNT] Hold Spear"] = {
294605,
},
["Altering"] = {
294606,
},
["Death Pool"] = {
294608,
294618,
294647,
295007,
298681,
308159,
},
["Obleron Venom"] = {
303843,
347948,
358015,
},
["Obleron Venom x3"] = {
294611,
},
["Blood Cosmetic"] = {
294615,
327480,
},
["Altering - TEST SPELL"] = {
294616,
},
["Teleport from Neltharion's Lair (HoA Scenario)"] = {
294621,
295059,
},
["Create Consumable"] = {
294624,
},
["Summon Guardian - Avatar of Bloodshed"] = {
294628,
},
["Summon Guardian - Avatar of the Bloodguard"] = {
294629,
},
["Summon Guardian - Avatar of Oblivion"] = {
294630,
},
["Phase: Guards Pre-Rescue"] = {
294635,
},
["Phase: Guards Post-Rescue"] = {
294636,
347639,
},
["Cosmetic - Custom Spell 01 Loop Aura"] = {
294641,
},
["Summon Junkdredge Scavenger"] = {
294644,
},
["Brute Prepared"] = {
294646,
},
["Arachnoid Harverster - Taunt"] = {
294654,
},
["[DNT] Completion Conversation"] = {
294656,
},
["Spider Zappped"] = {
294661,
},
["Spider Zap"] = {
294664,
294679,
},
["Hardened Azerite"] = {
294668,
294685,
294687,
294688,
294689,
295883,
298082,
298083,
},
["Tame Hati"] = {
294672,
},
["Boiling Cauldron Cosmetic - Kul Tiras"] = {
294682,
},
["Radiant Growth"] = {
294683,
},
["Cosmetic - Cauldron Fixed - Kul Tiras"] = {
294684,
},
["Game Object Force Cast"] = {
294690,
},
["Summoning Goldrinn"] = {
294691,
},
["Shrine of Gonk"] = {
294694,
},
["Wanderer's Blessing"] = {
294695,
},
["Shrine of Akunda"] = {
294696,
},
["Shrine of Bwonsamdi"] = {
294697,
},
["Shrine of Kimbul"] = {
294698,
},
["Shrine of Krag'wa"] = {
294699,
},
["Shrine of Pa'ku"] = {
294700,
},
["Vital Aegis"] = {
294706,
},
["Fetching Conch"] = {
294708,
},
["Frost Mark"] = {
295284,
},
["8.2 Junkyard Dungeon - Damaged Bot Comsetics"] = {
294713,
},
["Flatulent Fish"] = {
294714,
295297,
},
["Toxic Brand"] = {
295285,
},
["Nest"] = {
294716,
366625,
367446,
},
["Infuse Heart of Azeroth"] = {
294718,
},
["Bottled Enigma"] = {
294719,
294720,
356916,
356917,
},
["Can Use Turtle Shell"] = {
294721,
},
["Glittering Sidearm"] = {
294722,
},
["Counterfeit Coin"] = {
294723,
},
["[DNT] Empowering"] = {
294725,
315648,
315658,
315732,
},
["Chimeric Marks"] = {
294726,
294733,
294734,
294735,
},
["Interact  (Summon Hand of Navarrogg Vehicle)"] = {
294727,
},
["Convert the Worthy"] = {
294728,
},
["Ride Vehicle - Hand of Navarrogg"] = {
294730,
},
["Queue for Heroic Battle of Stromgarde"] = {
294731,
300241,
},
["Particularly Dense Rock"] = {
294732,
},
["Battery Power"] = {
294744,
},
["Crippling Chop"] = {
294745,
},
["Maw - Override Spell Power by AP"] = {
294747,
297099,
},
["Notorious Combatant's Plate Boots"] = {
294748,
},
["Notorious Combatant's Plate Gauntlets"] = {
294751,
},
["Notorious Combatant's Plate Greaves"] = {
294754,
},
["Notorious Combatant's Shield"] = {
294757,
},
["Notorious Combatant's Plate Waistguard"] = {
294760,
},
["Notorious Combatant's Plate Armguards"] = {
294763,
},
["Notorious Combatant's Cutlass"] = {
294766,
},
["Notorious Combatant's Deckpounder"] = {
294769,
},
["Notorious Combatant's Spellblade"] = {
294772,
},
["Notorious Combatant's Shanker"] = {
294775,
},
["Notorious Combatant's Polearm"] = {
294778,
},
["Notorious Combatant's Sorcerous Scepter"] = {
294781,
},
["Notorious Combatant's Discombobulator"] = {
294784,
},
["Notorious Combatant's Stormsteel Destroyer"] = {
294787,
},
["Notorious Combatant's Etched Vessel"] = {
294790,
},
["Notorious Combatant's Intuitive Staff"] = {
294793,
},
["Notorious Combatant's Leather Treads"] = {
294796,
},
["Notorious Combatant's Leather Gauntlets"] = {
294799,
},
["Notorious Combatant's Leather Leggings"] = {
294802,
},
["Notorious Combatant's Leather Waistguard"] = {
294805,
},
["Notorious Combatant's Leather Armguards"] = {
294808,
},
["Notorious Combatant's Mail Treads"] = {
294811,
},
["Notorious Combatant's Mail Gauntlets"] = {
294814,
},
["Notorious Combatant's Mail Leggings"] = {
294817,
},
["Notorious Combatant's Mail Waistguard"] = {
294820,
},
["Notorious Combatant's Mail Armguards"] = {
294823,
},
["Notorious Combatant's Bow"] = {
294826,
},
["Notorious Combatant's Satin Cloak"] = {
294829,
},
["Notorious Combatant's Satin Boots"] = {
294832,
},
["Notorious Combatant's Satin Mittens"] = {
294835,
},
["Notorious Combatant's Satin Pants"] = {
294838,
},
["Notorious Combatant's Satin Belt"] = {
294841,
},
["Notorious Combatant's Satin Bracers"] = {
294844,
},
["Unstable Mixture"] = {
461756,
461760,
},
["Earthen Shell"] = {
294849,
403681,
},
["Inconspicuous Plant"] = {
294850,
},
["Silencer"] = {
294852,
},
["Activate Plant"] = {
294853,
},
["Master of Calligraphy - Circle"] = {
294857,
},
["Master of Calligraphy - Square"] = {
294858,
},
["Master of Calligraphy - Triangle"] = {
294859,
},
["Kill Credit: Keep feeding!"] = {
294861,
},
["Oil Fountain"] = {
294863,
340274,
340275,
340277,
340278,
396451,
},
["One Ounce Slug"] = {
294864,
},
["[DNT] Summon Hatchling"] = {
294873,
317621,
},
["Lumber Mill Area Aura"] = {
294874,
},
["Tussel Tonks Arena Intro Conversation"] = {
294877,
301347,
306587,
},
["[DNT] Ping Direhorn: North"] = {
294878,
},
["Reset Last Aura Variable"] = {
294879,
},
["[DNT] Ping Direhorn: Central"] = {
294880,
},
["[DNT] Ping Direhorn: South"] = {
294881,
},
["[DNT] Digging"] = {
294883,
294885,
374521,
398733,
441900,
1304194,
},
["Gyro-Scrap"] = {
294884,
294890,
300159,
300160,
},
["Annoyingly-Loud Murloc Horn"] = {
294886,
},
["Glutton's Kerchief"] = {
294887,
294888,
294889,
},
["Malfunction Sparks"] = {
300156,
},
["Contribute Spare Parts (25) - Drill Rig 2"] = {
294898,
},
["Contribute Energy Cell (1) - Drill Rig 2"] = {
294899,
},
["Construction Window: Drill Rig 2"] = {
294900,
},
["Serrated Blades"] = {
294901,
1246225,
},
["Activate Hedge"] = {
294905,
},
["Sphere of Suppression"] = {
294906,
294907,
294908,
294910,
294919,
294920,
294922,
300012,
300013,
},
["[DNT] Interact Aura"] = {
294921,
},
["Hati"] = {
294923,
},
["Enchants - Weapon - Glaive - LIA"] = {
294924,
},
["Anima of Death"] = {
294945,
294946,
295306,
295307,
},
["Weighted Shot"] = {
294927,
},
["Unstable Manapearl"] = {
294935,
294965,
294979,
295003,
295004,
},
["[DNT] Ping Direhorn: Flower Nearby"] = {
294938,
},
["TEST - Altering (DNT)"] = {
294948,
},
["Juiced"] = {
294949,
},
["Drop Energy Cell"] = {
294950,
294952,
},
["Aggro Radius Aura"] = {
294953,
},
["Peer-less"] = {
294955,
},
["Attach Gamma Wire"] = {
294958,
},
["Pulling Gamma Wire"] = {
294959,
},
["Anima of Life"] = {
294964,
294966,
294969,
294970,
294972,
300004,
300005,
},
["Smelly Pile of Gloop"] = {
294967,
},
["Enchants - Weapon - Polearm - LIA"] = {
294968,
},
["[DNT] Validated Event Send"] = {
294971,
295096,
302818,
321027,
321030,
},
["Fleeing"] = {
388103,
465224,
},
["Near Slime"] = {
294976,
},
["Take My Stuff"] = {
294978,
},
["Drop Empty Energy Cell"] = {
294981,
294983,
},
["Jelly Jam"] = {
294986,
},
["Drop Spare Parts"] = {
294987,
294988,
},
["Scrappy"] = {
294989,
},
["Enchants - Weapon - Staff  - LIA"] = {
294992,
},
["The Crucible"] = {
294996,
},
["Eat Meat"] = {
294998,
},
["Bloody Cleaver"] = {
295008,
295009,
},
["Anims: Fly -> Swim"] = {
295010,
},
["Grind Meat"] = {
295013,
},
["Metalhead Disquise"] = {
295014,
},
["Azerite-Overloaded"] = {
295019,
299990,
},
["Staring"] = {
295022,
},
["Blacksmith Cower"] = {
295033,
},
["[DNT] Pilot Boat"] = {
295036,
},
["Carrying"] = {
295038,
317297,
339364,
365923,
365939,
365946,
},
["Summon Energized Fleetfoot"] = {
295039,
},
["Next Floor"] = {
295040,
305481,
305494,
305626,
321251,
321274,
321673,
321678,
323473,
326313,
326322,
326360,
326362,
326367,
326368,
326369,
326370,
326371,
326372,
326373,
326374,
326412,
326413,
326420,
326421,
326422,
326423,
326424,
326425,
326427,
326428,
326650,
326651,
327128,
327129,
327632,
327633,
327634,
327635,
327636,
327637,
327638,
327639,
327640,
327641,
327642,
327643,
327644,
327645,
327665,
327666,
327667,
327668,
327669,
327670,
327671,
327672,
327678,
327679,
327681,
327682,
327684,
327685,
327686,
327687,
327688,
327689,
327690,
327691,
329186,
329188,
329190,
329191,
329194,
329195,
329196,
329198,
329199,
331222,
333006,
333007,
333008,
341213,
341231,
341234,
341703,
341704,
341705,
341706,
341707,
341708,
342673,
344019,
344020,
344237,
344238,
344250,
344251,
344252,
344253,
344254,
344255,
344258,
344259,
344260,
344261,
344262,
344263,
344264,
344265,
344268,
344269,
344270,
344271,
344272,
344273,
344274,
344275,
344276,
344277,
344278,
344279,
344280,
344281,
344282,
344283,
344284,
344285,
344286,
344287,
344288,
344289,
344290,
344291,
344293,
344294,
344295,
344296,
344297,
344298,
344299,
344300,
344367,
344368,
344369,
344370,
344371,
344372,
344373,
344374,
344605,
344728,
344842,
348341,
348342,
348343,
348344,
348345,
348346,
348347,
348348,
348690,
348951,
348952,
350338,
350660,
352019,
352021,
352022,
352023,
352025,
352026,
352028,
352029,
352030,
352031,
352032,
352034,
352035,
352036,
352038,
352039,
352040,
352041,
352042,
352043,
352044,
352045,
352046,
352048,
357742,
359580,
359630,
359631,
359632,
359633,
359634,
359635,
361867,
361870,
361871,
361872,
361874,
361875,
361876,
361877,
362232,
362236,
362237,
362238,
362239,
362240,
362241,
362242,
362243,
362244,
362245,
362246,
362247,
362248,
362249,
362250,
362251,
362252,
362253,
362254,
362255,
362256,
362257,
362258,
363788,
367372,
},
["Repair Transport Beacon"] = {
295041,
},
["Summon Hyper-Compressed Ocean"] = {
296238,
424067,
424071,
},
["Touch of the Everlasting"] = {
295046,
295048,
295098,
295119,
295129,
295308,
299984,
299988,
},
["Heal Wound"] = {
295052,
296708,
302868,
391310,
},
["Deep in the Core - Deepholm Arrival Credit"] = {
295060,
295061,
},
["Periodic Energy Gain"] = {
295065,
299956,
306936,
319661,
322803,
},
["Massive Phantasma"] = {
295067,
},
["Abundance of Phantasma"] = {
295068,
},
["Pouch of Phantasma"] = {
295072,
},
["Satchel of Phantasma"] = {
295073,
},
["Smash Pillar (DNT)"] = {
295074,
},
["Tesla Coil Visuals"] = {
295075,
},
["Phantasma Cloud"] = {
295080,
295081,
295083,
295095,
},
["Potion of Shaded Sight"] = {
295084,
},
["Ultimate Detainment"] = {
295086,
295089,
295100,
},
["[DNT] Ping Direhorn"] = {
295088,
295617,
},
["Thrash Spine"] = {
295090,
},
["[DNT] Ping Direhorn: Thrash Spine"] = {
295091,
},
["Clouded Thoughts"] = {
295092,
},
["Poen"] = {
295097,
},
["[DNT] Flower"] = {
295111,
},
["Lifeblood Shard"] = {
295114,
309562,
},
["Thumper Thump - Big Add"] = {
295115,
},
["Summon Big Worm"] = {
295116,
},
["Teleport to Orgrimmar Underhold"] = {
295121,
295122,
295300,
},
["Mrrl is Near"] = {
295124,
},
["Summon Mrrl"] = {
295125,
},
["Shrink and regrow (5 seconds)"] = {
295126,
},
["Neutralize Threat"] = {
295128,
295130,
},
["Dredged Vitality"] = {
295134,
},
["[DNT] Fire Bow at Target"] = {
295135,
},
["Overwhelming Barrage"] = {
295138,
296551,
298122,
298484,
},
["Obsidian Effigy"] = {
295139,
},
["Corruption State"] = {
295140,
},
["Enchant Golem Ritual Buff (DNT)"] = {
295146,
},
["Reflective Armor"] = {
295147,
},
["DNT- Repair Transport Relay"] = {
295148,
},
["Beyond Death"] = {
295149,
},
["Shopkeeper Assisted"] = {
295152,
},
["Deepstrider"] = {
295167,
295221,
},
["Worldvein Resonance"] = {
295206,
295210,
298628,
299334,
313310,
},
["Removing Harpoon"] = {
295180,
},
["Ignite Oil"] = {
295181,
},
["Hacking Nullifier Relay"] = {
295184,
},
["Mawrat Harness"] = {
295185,
295187,
295190,
},
["Construction Window: Flame Turret 2"] = {
295191,
},
["Construction Window: Flame Turret 3"] = {
295192,
},
["Undying Pact"] = {
295608,
},
["Construction Window: Flame Turret 4"] = {
295194,
},
["Construction Window: Flame Turret 5"] = {
295195,
},
["Construction Window: Flame Turret 6"] = {
295196,
},
["Construction Window: Flame Turret 7"] = {
295197,
},
["Contribute Currency (100) - Flame Turret 2"] = {
295200,
},
["Contribute Currency (100) - Flame Turret 3"] = {
295201,
},
["Contribute Currency (100) - Flame Turret 4"] = {
295202,
},
["Contribute Currency (100) - Flame Turret 5"] = {
295203,
},
["Contribute Currency (100) - Flame Turret 6 [DNT]"] = {
295204,
},
["Contribute Currency (100) - Flame Turret 7 [DNT]"] = {
295205,
},
["Murloc Terrorizing"] = {
295218,
},
["Dive Through Barrier"] = {
295224,
295237,
},
["_JKL - Aura Stacking Test"] = {
295227,
},
["Spider Tank Tesla Coil Visuals"] = {
295230,
},
["_JKL - Aura Stacking Test - Summon"] = {
295232,
},
["_JKL - Aura Stacking Test - Button"] = {
295233,
},
["Crippling Wound"] = {
295242,
},
["I'm a Conch"] = {
295247,
},
["Essence of the Focusing Iris"] = {
295253,
},
["Drowning Tide"] = {
295280,
},
["[DNT] Training"] = {
295255,
295256,
342539,
342542,
382105,
382107,
},
["Deactivated Beastbot"] = {
295259,
},
["Activate Beastbot"] = {
295265,
295266,
298600,
},
["Buff"] = {
295267,
},
["Amniotic Fluid"] = {
295274,
},
["[DNT] Ping Direhorn: Accept"] = {
295275,
},
["Torcali's Boon"] = {
295286,
},
["Foul Manifestation"] = {
295287,
},
["Rustbolt Kegerator"] = {
295288,
},
["Scrap Grenade"] = {
295290,
298094,
299534,
},
["Conch Drop"] = {
295292,
},
["Purification Protocol"] = {
295293,
295351,
295363,
299343,
299346,
},
["Cancel Movie"] = {
295314,
449532,
453781,
1214020,
1217776,
1310045,
},
["Void Flame"] = {
295318,
},
["Ascending"] = {
295319,
468245,
468248,
},
["Kill Credit: Brinestone Shards collected"] = {
295322,
},
["[DNT] Ascension"] = {
295329,
},
["Teleport to Scarlet Halls"] = {
449426,
},
["Book and Pen Visual"] = {
295331,
},
["Crushing Reverberation"] = {
295332,
300817,
304829,
},
["Small Tesla Coil Cosmetic Zap"] = {
295340,
},
["Summon Guardian - Bloodshed Recorder"] = {
295344,
},
["Maintained Summon Guardian - Bloodshed Recorder"] = {
295345,
},
["Overflowing Chill"] = {
295348,
},
["Throw Trash"] = {
295359,
298485,
298491,
300525,
324127,
324129,
324147,
472555,
472576,
472578,
},
["Cancel All Phases (Encounter Reset)"] = {
295361,
},
["Beastbot Powerpack"] = {
295362,
},
["Concentrated Flame"] = {
295376,
295377,
295378,
295379,
295380,
299349,
299353,
},
["[DNT] Ritual Participation"] = {
295388,
295406,
296717,
},
["[DNT] Credit - Ritual of Ascension"] = {
295389,
},
["Oblivion Spear"] = {
295392,
},
["Brush With Death - Scene Complete/Canceled (DNT)"] = {
295400,
},
["Earth Shield Impact"] = {
295407,
},
["Insidious Gift"] = {
295408,
295504,
295505,
297572,
},
["Mariner's Ward"] = {
295423,
},
["Overflowing Venom"] = {
295421,
},
["Teleport: Gol Koval"] = {
295424,
},
["Inky Emergence"] = {
295448,
295591,
296249,
296298,
296318,
296319,
296332,
296333,
296343,
296345,
296346,
296347,
296349,
296358,
296359,
296361,
296362,
296363,
296364,
296366,
296367,
296368,
296369,
296373,
296860,
},
["Ephemeral Vigor"] = {
295431,
},
["WrenchBot Detector"] = {
295434,
},
["Retrieving Harpoon"] = {
295435,
},
["Mind Tether"] = {
295498,
295539,
295550,
},
["Phantom Pain"] = {
296154,
},
["Pack Form"] = {
295449,
},
["Miju - Blood Bolt Cosmetic - Rune 01 (DNT)"] = {
295451,
},
["Miju - Blood Bolt Cosmetic - Rune 02 (DNT)"] = {
295452,
},
["Miju - Blood Bolt Cosmetic - Rune 03 (DNT)"] = {
295453,
},
["Miju - Blood Bolt Cosmetic - Rune 04 (DNT)"] = {
295454,
},
["Helpful NPCs Pt 2"] = {
295455,
},
["Contribute Energy Cell (1) - Reclamation Device"] = {
295456,
},
["Damage Self 25%"] = {
295457,
},
["A Test of Quills - Rune 02 Active Cosmetic (DNT)"] = {
295460,
},
["A Test of Quills - Rune 03 Active Cosmetic (DNT)"] = {
295461,
},
["A Test of Quills - Rune 04 Active Cosmetic (DNT)"] = {
295462,
},
["[DNT] Ping Direhorn: Milestone Complete"] = {
295463,
},
["[DNT] Grant Rep + Flag Tracking Quest"] = {
295466,
},
["Tarragrue Cosmetic"] = {
295467,
},
["King of the Mountain"] = {
295470,
},
["Mod Scale 40%"] = {
295472,
},
["Mod Scale -30%"] = {
295473,
295565,
},
["A Test of Quills - Kill Credit Aura - Rune Cosmetics (DNT)"] = {
295474,
295476,
},
["Mod Scale 35%"] = {
295475,
295564,
},
["[DNT] Juvenile Growth Bar"] = {
295477,
},
["Clear Hearthstone Cooldown"] = {
295478,
},
["A Test of Quills - Boss Kill Credit"] = {
295481,
},
["Golem Destroyed (DNT)"] = {
295483,
},
["A Test of Quills - Spawn Avatar of the Bloodguard (DNT)"] = {
295485,
},
["A Test of Quills - Spawn Avatar of Oblivion (DNT)"] = {
295489,
},
["A Test of Quills - Spawn Avatar of Bloodshed (DNT)"] = {
295490,
},
["A Test of Quills - Spawn Avatar of Sacrifice (DNT)"] = {
295491,
},
["Summon Avatar - Bloodguard (DNT)"] = {
295494,
},
["Golem Turns Evil (DNT)"] = {
295502,
},
["Heal Mak"] = {
295514,
},
["Climbing the Tower"] = {
295518,
305167,
320688,
320967,
},
["Powen"] = {
295549,
},
["Digging Through the Past - Zooey Inksprocket Place Book"] = {
295551,
},
["Spirit Stallion"] = {
295556,
},
["Safe Zone"] = {
295569,
353117,
370481,
370482,
},
["Sword + Shield Abilities"] = {
295572,
},
["Electrified Eggs"] = {
295578,
295585,
},
["Stage 2 Area Trigger End [DNT]"] = {
295588,
},
["Stage 2 Area Trigger End Cancel [DNT]"] = {
295590,
},
["[DNT] Facing Straight"] = {
295592,
},
["[DNT] Facing Right"] = {
295593,
},
["[DNT] Facing Rear"] = {
295594,
},
["[DNT] Facing Left"] = {
295595,
},
["Mototender Egg Zap"] = {
295596,
},
["[DNT] Solar Beam at Beacon"] = {
295599,
},
["Begin Tutorial (DNT)"] = {
295600,
},
["Frostshock Bolts"] = {
295601,
},
["[DNT] Ping Statues"] = {
295603,
},
["Scene Witnessed"] = {
295605,
295911,
296286,
},
["Frost Bolt"] = {
295606,
295621,
295718,
},
["Deepcoral Gas"] = {
295612,
},
["Deepcoral Bud"] = {
295614,
},
["Frostshock Bolt"] = {
295616,
295619,
295731,
},
["Anger of the Bloodfin"] = {
296415,
},
["Maw Chest"] = {
295627,
295628,
295629,
295630,
},
["Plunder"] = {
295637,
362928,
434747,
449066,
},
["Equip Shield"] = {
390587,
426047,
},
["Periodic - Update Zone Aura on Level Change"] = {
295648,
},
["Equip Belt"] = {
295649,
},
["Cancel Anger Stacks"] = {
295650,
295651,
},
["Increment"] = {
295652,
},
["Choose Sword or Staff (DNT)"] = {
295653,
},
["Aura of Mercy"] = {
295654,
},
["Receive Mace"] = {
295656,
},
["Receive Magical Staff"] = {
295657,
295659,
},
["Return to Area"] = {
295660,
},
["Equip Tabard"] = {
295661,
},
["Create Haste Rune Buff Area Trigger"] = {
295663,
},
["Choose 3 Weapons"] = {
295665,
},
["N'Zoth's Burning Vision"] = {
305075,
},
["Draining Soul"] = {
295672,
300312,
307589,
},
["Receive Arcane Staff Delayed"] = {
295673,
},
["Receive Arcane Staff"] = {
295674,
},
["Create Plunder"] = {
295683,
},
["Receive Rifle  Delayed"] = {
295684,
},
["Receive Rifle"] = {
295685,
},
["Receive Wand Delayed"] = {
295686,
},
["Receive Wand"] = {
295687,
},
["Support Abilities"] = {
295688,
},
["Receive Axe  Delayed"] = {
295691,
},
["Receive Axe"] = {
295692,
},
["Shadowy Ghost Visual (Red)"] = {
295713,
},
["Bolted Steel"] = {
295716,
},
["Forge Unlocked"] = {
295726,
297321,
},
["Compressed Ocean Fishing"] = {
295727,
},
["Heart Forge"] = {
295728,
305161,
305229,
305230,
305231,
305232,
305233,
316858,
},
["Carrying Chest"] = {
295730,
296158,
310856,
326780,
326784,
},
["Removing Spear"] = {
295734,
295735,
404144,
},
["Fighting Style Switch"] = {
295739,
},
["Role Switch"] = {
295740,
},
["Empowered Null Barrier"] = {
295746,
300015,
300016,
},
["Null Dynamo"] = {
295747,
295748,
295844,
295845,
295846,
296000,
},
["Null Barrier"] = {
295749,
295750,
295842,
300018,
300020,
},
["Reef Rabies"] = {
295752,
},
["Daily Wrapper Tracking Quest"] = {
295753,
},
["Purifier's Flame"] = {
295754,
295755,
},
["Engine of Ceaseless Progress"] = {
295756,
295783,
295785,
295787,
295788,
295828,
295898,
295899,
295900,
295901,
295927,
299359,
299360,
299361,
299364,
},
["Flag Quest Complete: Jewel of the Tides (H) (55578) (DNT)"] = {
295757,
},
["Flag Quest Complete: Cracking the Surface (H) (55579) (DNT)"] = {
295758,
},
["Flag Quest Complete: High Prospect (H) (55580) (DNT)"] = {
295759,
},
["Flag Quest Complete: Sun-Speckled Dunes (A) (55581) (DNT)"] = {
295760,
},
["Flag Quest Complete: Not All That Glitters (A) (55582) (DNT)"] = {
295761,
},
["Engine of Haste"] = {
295762,
},
["Flag Quest Complete: Out With the Old (A) (55583) (DNT)"] = {
295763,
},
["Engine of Critical Strike"] = {
295764,
},
["Flag Quest Block: Shrine of Storms Block (A) (DNT)"] = {
295765,
},
["Engine of Mastery"] = {
295767,
},
["Flag Quest Block: Shrine of the Eventide Block (A) (DNT)"] = {
295768,
},
["Flag Quest Block: Shrine of the Sea Block (A) (DNT)"] = {
295770,
},
["Flag Quest Block: Shrine of the Dawning Block (H) (DNT)"] = {
295771,
},
["Flag Quest Block: Shrine of the Sands Block (H) (DNT)"] = {
295772,
},
["Flag Quest Block: Shrine of Nature Block (H) (DNT)"] = {
295774,
},
["Aqua Lance"] = {
295779,
295799,
295808,
},
["Start Duel Event"] = {
295780,
},
["Kyrian Prisoner - Visibility and Conversation"] = {
295782,
305478,
},
["Post TRC Conversation"] = {
295784,
},
["[DNT] Beam Tracker"] = {
295789,
},
["[DNT] Beam Tracker Cancel"] = {
295790,
},
["Inversion"] = {
295791,
304872,
396011,
},
["Alliance Introduction (DNT)"] = {
295792,
},
["Toss Chum"] = {
295793,
},
["Chum"] = {
295794,
296017,
300479,
},
["Venomous Blood"] = {
295796,
},
["[DNT] Beacon Participation"] = {
295797,
295798,
},
["Pre-Hide UI"] = {
295801,
},
["[DNT] Credit - Beacon 01"] = {
295802,
},
["Cancelled Cutscene, Trigger Everything"] = {
295806,
},
["Corroded Coilbearer Visual"] = {
295813,
},
["Corroded Coilbot Visual"] = {
295820,
},
["Post Intro Conversation"] = {
295824,
315773,
317424,
317671,
318334,
318432,
},
["Arcing Current"] = {
298413,
298421,
305048,
305857,
307167,
307224,
},
["Light Brazier"] = {
295833,
338707,
338709,
},
["Condensed Life-Force"] = {
295834,
295836,
295837,
295838,
295839,
295892,
299354,
299357,
302352,
},
["Guardian of Azeroth"] = {
295840,
295841,
295843,
295855,
299355,
299358,
300091,
300566,
302335,
302337,
303347,
303349,
},
["Post Grizzek Conversation"] = {
295847,
},
["[DNT] Credit - Beacon 02"] = {
295848,
},
["[DNT] Credit - Beacon"] = {
295849,
},
["Post Iggy Conversation"] = {
295853,
},
["Molted Shell"] = {
305066,
},
["Demolisher Speed"] = {
295859,
296979,
},
["Ghost Chains (DNT)"] = {
295864,
},
["Demolisher Weapons"] = {
295865,
304865,
},
["Azerite Explosive"] = {
295869,
295870,
},
["A Test of Quills - Update Interactions"] = {
295868,
},
["Escort Guard"] = {
295876,
},
["Risen Ghoul Self Dummy Passive"] = {
295881,
},
["Totem of Concealment"] = {
295885,
},
["Kyrian Escort - Visibility and Conversation"] = {
295886,
},
["Intro - Neri Go Home"] = {
295890,
},
["End Neri"] = {
295891,
},
["[DNT] Push Scarab Loot"] = {
295905,
},
["Ancient Tempest"] = {
300307,
},
["Play Scene Meet Other Faction (Horde)"] = {
295910,
},
["Ping Chromie"] = {
295913,
},
["[DNT] Emerge"] = {
295917,
296603,
315358,
317432,
410131,
455650,
1213245,
1314959,
1314992,
},
["Rats!"] = {
295929,
295930,
},
["Cancel Conversationl [DNT]"] = {
295936,
295937,
296494,
296496,
298342,
298464,
303676,
},
["Glimmershell Fluid"] = {
295949,
},
["[DNT] Wave Event Participation"] = {
295955,
295956,
},
["[DNT] Credit - Seal the Tomb"] = {
295958,
},
["Cleanse Area"] = {
295960,
386635,
412601,
},
["Twilight Credit"] = {
295961,
296242,
},
["Crumbling Aegis"] = {
308204,
},
["Killing Time - Begin Boss Fight (DNT)"] = {
295968,
},
["Destroy Tome"] = {
295970,
},
["Expedition Gyrocopter - Exit at Start"] = {
295972,
},
["Piercing Gaze of N'Zoth [DNT]"] = {
295975,
},
["Brush With Death - Scene Begin Setup (DNT)"] = {
295977,
},
["Brush With Death - Client Scene Cover Spell (DNT)"] = {
295979,
},
["Remove Summon Aura [DNT]"] = {
295981,
},
["Welding"] = {
295982,
295984,
},
["Ground Crush"] = {
295988,
335549,
},
["Remove Taxi Aura [DNT]"] = {
295986,
},
["Tonk Screws"] = {
295989,
295990,
},
["Lumbering Might"] = {
295991,
355802,
},
["Starting [DNT]"] = {
295993,
},
["Crown of Obstinance"] = {
295997,
308203,
},
["Obstinance"] = {
295998,
},
["Expedition Gyro Copter - Exit at End"] = {
296002,
},
["Blessing of the Red Dragonflight"] = {
296008,
297204,
},
["Ride Taxi"] = {
296009,
447077,
463681,
463697,
},
["[DNT] Fire Effect"] = {
296010,
313235,
},
["[DNT] Fire Tracker"] = {
296013,
},
["[DNT] Ship Burned"] = {
296016,
296058,
},
["Seam Stress - Delormi Freed Phase Aura (DNT)"] = {
296020,
},
["Rainy Weather"] = {
296026,
},
["Recharge Crystal"] = {
296027,
},
["Conqueror's Blitz"] = {
296438,
},
["Archon of Justice"] = {
296441,
},
["Invoke Armaments"] = {
296440,
},
["Guardian Shell"] = {
299542,
},
["Vanquishing Sweep"] = {
296437,
},
["Step 1 Move 1 (grudging)"] = {
296041,
},
["Step 1 Move 1 (Diplomatic) [DNT]"] = {
296044,
},
["Step 1 Move 1 (Prideful) [DNT]"] = {
296045,
},
["Step 1 Move 1 (Warning) [DNT]"] = {
296046,
},
["The Ever-Rising Tide"] = {
299523,
},
["Artifice of Time"] = {
299518,
299519,
},
["[DNT] Speed Up"] = {
296083,
},
["Mind Fracture"] = {
296084,
},
["Learn Dual Wield"] = {
296088,
},
["[DNT] Summon Adds 01"] = {
296090,
},
["Cosmetic - Nightmare Aura"] = {
296093,
},
["Redeem Spirit"] = {
296097,
},
["Summon Tortured Spirit"] = {
296099,
},
["Elise Starseeker's Attire"] = {
296100,
},
["Receive Tower Shield  Delayed"] = {
296107,
},
["Receive Tower Shield"] = {
296108,
},
["Pile of Flotsam"] = {
296110,
},
["Teleport to Mechagon (Prospectus Bay)"] = {
296111,
},
["Old Heavy Boot"] = {
296112,
296113,
},
["Boot Slap"] = {
296114,
},
["Sanity at Risk"] = {
296115,
},
["Reno Jackson Attire"] = {
296116,
},
["Powerful Foe - Visibility and Conversation"] = {
296117,
305479,
},
["Shade Boss 01 - Visibility and Conversation"] = {
296118,
},
["Teleport to Port of Zandalar (Mechagon Sub)"] = {
296119,
},
["Nature Cast (Omni)"] = {
296121,
420836,
},
["Tangled Fishing Net"] = {
296122,
296123,
},
["Boss Spawn - Sound Only"] = {
296134,
319486,
319958,
319959,
319960,
344970,
},
["The Well of Existence"] = {
298305,
298346,
298348,
298349,
299530,
},
["Defense Beam"] = {
296139,
},
["Tremorbeast Heart"] = {
296140,
347975,
},
["Knowledge of Mortality"] = {
296141,
},
["Osmenite Seam"] = {
296143,
296145,
},
["Osmenite Deposit"] = {
296147,
296149,
},
["Vent Blast"] = {
299957,
299960,
299961,
299962,
301079,
301083,
301084,
301087,
301094,
301096,
301098,
301099,
301104,
301107,
301110,
301115,
301116,
301118,
301120,
},
["Circle Test"] = {
296153,
},
["Pulling Seaweed"] = {
296164,
},
["Rare Metal Missile 3"] = {
296165,
},
["Hearthstone Tutorial Cooldown"] = {
296166,
},
["Seaweed Beam"] = {
296167,
},
["Rare Metal (Spare Parts ) Missile 1"] = {
296171,
},
["General Trigger 17 to Dogs [DNT]"] = {
296173,
},
["Throw Berry"] = {
296174,
1255235,
},
["Carry Barrel (Azerite) With Kneeling"] = {
296175,
},
["Fire Charge"] = {
445209,
445210,
445211,
445214,
},
["Carry Azerite With Kneeling"] = {
296180,
},
["Rare Metal Missile 1"] = {
296187,
296311,
},
["Carry Bomb Pile With Kneeling"] = {
296188,
},
["Carry Kaja Colas With Kneeling"] = {
296191,
},
["Carry Engine (Iron Horde) With Kneeling"] = {
296194,
},
["Jetpack (No Flames)"] = {
296196,
},
["Jetpack (Only Flames)"] = {
296198,
},
["Cancel All Carry Auras"] = {
296205,
},
["Heart Essence"] = {
296208,
298554,
},
["Blue Explode"] = {
296209,
},
["Sentry Bot"] = {
296218,
296219,
296227,
296445,
296446,
},
["Trigger Sentry Bot"] = {
296216,
296444,
},
["Orange Explode"] = {
296222,
},
["Vitality Conduit"] = {
299559,
299560,
},
["Green Explode"] = {
296224,
},
["Juice"] = {
296226,
},
["Color Hater Attacker Ping"] = {
296236,
},
["Color Hater Attack Player"] = {
296237,
},
["Uncompressed"] = {
296239,
},
["Hunter-Killer Crash"] = {
296244,
},
["Collect Venom"] = {
296246,
},
["Drum (Zandalari)"] = {
296248,
},
["Teleport to Duskwood"] = {
296251,
},
["Deeplight Torch"] = {
296252,
},
["Severed Thread - Conversation 01 (DNT)"] = {
296253,
},
["Snapdragon Toxin"] = {
296897,
},
["A Brother's Help Push"] = {
296256,
},
["Large Tesla Coils Area Trigger and Periodic"] = {
296258,
},
["Bloody Claws"] = {
296261,
296263,
385737,
},
["Severed Thread - Conversation 02 (DNT)"] = {
296268,
},
["Severed Thread - Conversation 03 (DNT)"] = {
296269,
},
["Mirror Charm"] = {
296271,
296273,
},
["Boss Zap"] = {
296272,
},
["Summon Pronk"] = {
296274,
},
["Summon Corrupted Elementals"] = {
296283,
296293,
296312,
},
["Summon Button"] = {
296285,
},
["Play Scene To Announce Boss Fight Start"] = {
296287,
},
["Rage Stacking"] = {
296289,
},
["Walloped"] = {
296297,
},
["Murloco's Marvelous Hat"] = {
296301,
296435,
},
["Learn Wands"] = {
296302,
},
["Hunter-Killer Arena Visual"] = {
296304,
},
["Eject!!"] = {
296308,
},
["Strive for Perfection"] = {
296320,
296321,
296322,
296324,
296330,
299367,
299369,
309447,
},
["Activate Omega Buster"] = {
296323,
},
["Vision of Perfection"] = {
296325,
296326,
296327,
296328,
297736,
297737,
297738,
297739,
297745,
297866,
297868,
297869,
298130,
299368,
299370,
302585,
302656,
302657,
303342,
303344,
303345,
304185,
},
["Cancel Anger"] = {
296329,
},
["Lunar Clarity"] = {
296334,
296475,
},
["Alert and Wary"] = {
296336,
},
["Large Tesla Coil - Nearby Player Visual"] = {
296339,
},
["Howl of Fury"] = {
296356,
},
["Maintain Summon Guardian - Avatar of Sacrifice (DNT)"] = {
296357,
},
["Scouting the Palace"] = {
296360,
300994,
303749,
305280,
},
["Totem of Concealment Trigger [DNT]"] = {
296370,
},
["Maintain Summon Guardian - Avatar of Oblivion (DNT)"] = {
296376,
},
["Maintain Summon Guardian - Avatar of Bloodshed (DNT)"] = {
296377,
},
["Post Duel Conversation [DNT]"] = {
296378,
296689,
},
["Maintain Summon Guardian - Avatar of Bloodguard (DNT)"] = {
296379,
},
["Award PvP Participation Currency 500"] = {
296381,
},
["Large Tesla Coil Energy Bar Charge"] = {
296384,
},
["Encrypted Radio Receiver"] = {
296386,
},
["Disposable Radio"] = {
296387,
},
["Play Exit RTC (horde) [DNT]"] = {
296394,
},
["[DNT] Ship Burned Tracker"] = {
296397,
},
["[DNT] Check Ships"] = {
296403,
},
["[DNT] Raider Ships Participation"] = {
296404,
296405,
},
["[DNT] Credit - Raider Ships Burned"] = {
296407,
},
["Summon Sir Finley Mrrgglton"] = {
296410,
296411,
},
["Summon Bloodfin Sentry"] = {
296416,
},
["Summon Bloodfin Hydromancer"] = {
296425,
},
["Making It Look Good"] = {
296429,
},
["Summon Crab"] = {
296431,
},
["Sickles"] = {
296436,
},
["Energy Tether"] = {
296450,
330894,
},
["Ravenous Pursuit"] = {
296452,
403039,
426662,
426663,
},
["Vanish to Nothing"] = {
341907,
341918,
},
["Crushing"] = {
296458,
465374,
1231671,
},
["Greasemonkey Skysneaker - Player (Reverse Cast)"] = {
296461,
},
["Reinforcement Relay"] = {
296464,
299937,
301351,
302165,
302166,
302169,
302272,
303552,
303553,
303554,
},
["Teleport to Zuldazar Harbor (With Vehicle)"] = {
296466,
},
["Interact (Summon Greasemonkey Skysneaker)"] = {
296467,
},
["Shatter Coral"] = {
296470,
296471,
},
["[DNT] Growth Stages"] = {
296472,
},
["Heart's Empowerment"] = {
296483,
296764,
302907,
},
["High Priest's Legacy"] = {
313892,
},
["Binary Weather Alteration"] = {
296486,
296574,
},
["Shadowblade's Legacy"] = {
313836,
},
["Highlord's Legacy"] = {
313843,
},
["Battlelord's Legacy"] = {
313857,
},
["Slayer's Legacy"] = {
313821,
},
["Deathlord's Legacy"] = {
313850,
},
["Creepy Crawler"] = {
296510,
},
["Tesla Coil"] = {
296511,
305038,
305040,
305041,
454912,
},
["Super Bomb 9000"] = {
296513,
},
["Mind Breach"] = {
296515,
},
["Hungering Claws"] = {
296525,
296593,
},
["Harpy Attack"] = {
296526,
},
["[DNT] Credit - Sun Prophet Epaphos"] = {
296527,
},
["Harpy Attack Teleport"] = {
296528,
},
["[DNT] Credit - Menepthah the Warbringer"] = {
296529,
},
["[DNT] Credit - Kames, Blade of the Dawn"] = {
296530,
},
["Health Reduction"] = {
296531,
},
["Coral Growth"] = {
296534,
296554,
296556,
296569,
},
["[DNT] Credit - Minor Interact"] = {
296535,
316413,
},
["[DNT] Credit - Major Interact"] = {
296536,
316434,
},
["Standard Ghost Visual + FX"] = {
296538,
},
["[DNT] Credit - Small Treasure"] = {
296542,
319591,
},
["[DNT] Credit - Large Treasure"] = {
296543,
},
["Tide Fist"] = {
296546,
296566,
},
["Cone Shell Armor"] = {
296547,
},
["Power Shield"] = {
296571,
},
["Destroying Tumor Credit"] = {
296572,
},
["PvP Rune Rejuv Visual (New)"] = {
296579,
},
["PvP Rune Berserking Visual (New)"] = {
296582,
},
["PvP Rune Speed Visual (New)"] = {
296583,
},
["PvP Rune Haste Visual (New)"] = {
296588,
},
["PvP Rune Defense Visual (New)"] = {
296589,
},
["Ready to Go"] = {
296590,
},
["Whaleshark Express"] = {
296594,
305379,
},
["BAWLD-371"] = {
296595,
},
["Master Key"] = {
296601,
1223075,
},
["[DNT] Rumbling Earth"] = {
296604,
296619,
},
["Drum (Hobgoblin)"] = {
296605,
},
["Update Phases - The Stuff Dreams Are Made Of"] = {
296612,
303386,
313503,
},
["Cleansing Shards"] = {
296615,
},
["[DNT] Check Scorplings"] = {
296616,
},
["Cosmetic - Stand and Drink Breakable (Zandalari Bottle)"] = {
296617,
},
["Gral Enters"] = {
296621,
},
["Pierced"] = {
296624,
},
["[DNT] Ping Device"] = {
296628,
},
["Teleport to Mechagon (Horde Submarine)"] = {
296630,
},
["Enforcer Aura"] = {
296634,
},
["Assembling"] = {
358278,
360521,
370297,
370299,
405896,
1272104,
},
["Destroying Statue Credit"] = {
296638,
},
["Pulling Vine"] = {
296639,
381850,
412032,
413970,
414125,
414226,
1288383,
},
["Lasher Vine Beam"] = {
296642,
413987,
429600,
441534,
},
["Lasher Splats"] = {
296643,
414141,
430012,
1270904,
1271190,
},
["Time Displacement"] = {
299137,
299138,
},
["Deploy Area Denial Bot"] = {
296645,
302167,
304805,
304859,
304861,
},
["Controlling Watcher"] = {
296649,
296652,
},
["Upgrade (Fast)"] = {
296655,
},
["Upgrade (Slow)"] = {
296656,
},
["Interact (Ride Jetpack to Beach)"] = {
296657,
297451,
},
["Jetpack (With Flames)"] = {
296658,
},
["Cancel: Jetpack (With Flames)"] = {
296659,
},
["Rippling Wave"] = {
296671,
404819,
404829,
},
["Move Bar"] = {
296666,
},
["Loyalist Post Duel Conversation [DNT]"] = {
296672,
},
["Stage 5 Area Trigger [DNT]"] = {
296675,
},
["Stage 5 Area Trigger Cancel [DNT]"] = {
296676,
},
["Teleport to Maelstrom"] = {
296681,
},
["Teleport Out of Maelstrom"] = {
296682,
},
["Jetpack (With Flames - Cast From Vehicle)"] = {
296685,
1308407,
},
["Cancel: Jetpack (With Flames - Cast From Vehicle)"] = {
296686,
},
["Interact (Ride Jetpack to Submarine)"] = {
296690,
},
["Jailer Boss 02 - Visibility and Conversation"] = {
296694,
},
["Shade Boss 02 - Visibility and Conversation"] = {
296695,
},
["Separation of Power"] = {
296716,
},
["8.2 Junkyard Dungeon - Teleport Effect"] = {
296719,
},
["Interact  (Summon Keeper Disc)"] = {
296720,
},
["Ride Vehicle - Keeper Disc"] = {
296722,
},
["[DNT] Solar Channel Omni"] = {
296723,
},
["Telonis' Prized Leather - Aggressive Faction (DNT)"] = {
296724,
},
["Barnacle Bash"] = {
296725,
},
["[DNT] Solar Channel Directed"] = {
296727,
},
["Sheza's Prized Leather - Aggressive Faction (DNT)"] = {
296728,
},
["Venomous Eruption"] = {
1294656,
1294965,
1294968,
},
["Teleport: Spire Peak"] = {
296730,
297103,
},
["Heal Geomancer"] = {
296749,
},
["Sanity Breaker"] = {
296756,
},
["Channel Heart"] = {
296760,
296761,
296763,
296765,
296766,
296776,
298076,
},
["Weighted Tendrils"] = {
296854,
},
["Play RTC: MOTHER, Magni and the Dragons"] = {
296771,
296772,
305261,
305262,
},
["Play RTC: Magni Celebration"] = {
296773,
296775,
305263,
305264,
},
["Arcane Conduit"] = {
296774,
297938,
301647,
301648,
},
["Chosen of the Sun King"] = {
296779,
},
["Invoke Yu'lon"] = {
296783,
},
["Mechacycle Model W"] = {
304162,
},
["Cancel Mechaspider - Test Drive"] = {
296789,
},
["Inflatable Mount Shoes"] = {
296790,
296863,
301413,
},
["Chi-Ji's Favor"] = {
296793,
299726,
},
["Hope's Flame"] = {
296794,
},
["Queue"] = {
296796,
306470,
306471,
306473,
1305941,
1305942,
},
["Madness: Afraid of the Dark"] = {
296798,
},
["Gaze of the Zealous"] = {
296799,
},
["Summon Chi-Ji"] = {
296802,
},
["Rakhamen Battle Standard"] = {
296804,
296808,
},
["Madness: Afraid of Death"] = {
296809,
},
["Titanic Forging - Check Demon Creator Range (DNT)"] = {
296811,
},
["Titanic Forging - Periodic Demon Creator Range Check (DNT)"] = {
296813,
},
["Blessing of the Crane"] = {
296814,
},
["Titanic Forging - Ping Despawn (DNT)"] = {
296816,
},
["Invoke Niuzao"] = {
296819,
296820,
},
["Emergency Brake"] = {
296825,
296826,
},
["[DNT] Sealing Tomb"] = {
296828,
},
["Reclamation Device Threat Aura"] = {
296830,
},
["Periodic Threat"] = {
296831,
},
["Deadsoul"] = {
296835,
},
["Comfortable Rider's Barding"] = {
296837,
299293,
301411,
324735,
},
["Check Repair Cost (DNT)"] = {
296843,
},
["Gear Repaired"] = {
296845,
},
["Oppressive Aura"] = {
296846,
},
["Fanatical Verdict"] = {
296850,
},
["Max Speed"] = {
296855,
},
["Mechagon - Mechaspider Tracking Aura"] = {
296858,
},
["Remove a Stack of Mechagon- Mechaspider Tracking Aura"] = {
296859,
},
["Text Read"] = {
296862,
},
["Gazlowe's Hideout"] = {
296867,
},
["Accelerate Growth"] = {
296868,
},
["Kill Credit - Brake"] = {
296869,
},
["Twilight Stasis"] = {
296871,
300648,
},
["Start Move Event [DNT]"] = {
296872,
},
["Summon Skaggit"] = {
296878,
296917,
299857,
},
["Summon Jack the Hammer"] = {
296879,
297554,
299859,
},
["Summon Greasemonkey Engineer 1"] = {
296880,
},
["Summon Greasemonkey Engineer 2"] = {
296881,
},
["Summon Greasemonkey Engineer 3"] = {
296882,
},
["Entered Vault"] = {
296883,
},
["Cosmetic - Attack1H (Target Parry)"] = {
296885,
1213247,
1253041,
},
["Personal Clone Desummon (DNT)"] = {
296889,
},
["Generic Ping Current Target (Same Creator)"] = {
296891,
},
["Generic Ping Current Target (Same Creator) - Throw Dynamite"] = {
296893,
},
["Shell Game Chest Aura"] = {
296899,
},
["Place Wood Cover (DNT)"] = {
296919,
},
["About to Break"] = {
296921,
},
["Cosmetic - Reading Blueprint Breakable"] = {
296922,
},
["Open Growth Chambers"] = {
296923,
},
["Cosmetic - Using Microscope Breakable (Goblin Female)"] = {
296924,
},
["Arcing Azerite"] = {
296930,
296938,
296939,
296940,
296941,
296942,
296943,
297229,
},
["[DNT] Test Set - Alliance Banner"] = {
296932,
},
["[DNT] Dragon Flight"] = {
296934,
},
["[DNT] Test Set - Alliance Accessory Right"] = {
296936,
},
["[DNT] Test Set - Alliance Accessory Left"] = {
296937,
},
["Generic Ping AOE 100 (Same Creator)"] = {
296945,
},
["Materialized Hologram"] = {
296946,
},
["[DNT] Test Set - Alliance Accessory Back"] = {
296948,
},
["[DNT] Test Set - Horde  Banner"] = {
296949,
},
["[DNT] Test Set - Horde Accessory Right"] = {
296950,
},
["[DNT] Test Set - Horde Accessory Left"] = {
296951,
},
["[DNT] Test Set - Horde Accessory Back"] = {
296953,
},
["[DNT] Test Set - Rogue Accessory Right"] = {
296960,
},
["Latent Arcana"] = {
296962,
},
["Clear Shell Aura"] = {
296965,
},
["Empower Forge"] = {
296966,
296968,
296998,
296999,
297009,
300966,
301199,
301200,
304967,
304968,
422939,
},
["[DNT] Test Set - Rogue Accessory Back"] = {
296980,
},
["Toy"] = {
296982,
296989,
},
["Create Toy"] = {
296984,
},
["Toy in Mouth"] = {
296985,
300563,
},
["Summon Toy"] = {
296986,
},
["Take Toy"] = {
296991,
},
["[DNT] Ping Kirin Tor 1"] = {
296993,
},
["[DNT] Ping Kirin Tor 2"] = {
296994,
},
["[DNT] Ping Kirin Tor 3"] = {
296995,
},
["[DNT] Ping Kirin Tor BOSS"] = {
296996,
},
["[DNT] Test Set - Rogue  Banner"] = {
296997,
},
["[DNT] Test Set - Fishing Banner"] = {
297004,
},
["[DNT] Ping Sparring Targets"] = {
297005,
},
["Looking for Civilians"] = {
297006,
},
["[DNT] Ping Kalec 1"] = {
297008,
},
["Teleport to Silithus"] = {
297010,
297269,
297270,
301590,
301591,
316727,
321713,
321714,
},
["Devastated"] = {
297012,
313985,
1304948,
},
["Soul Echo"] = {
297025,
297026,
297031,
},
["Piercing Eye"] = {
297027,
},
["Battle Ring Robot Defeated Credit"] = {
297029,
297030,
},
["Death Orb"] = {
297041,
297046,
297047,
},
["Famine Evaluator And Snack Table"] = {
297105,
},
["Start RP Event [DNT]"] = {
297055,
298338,
298344,
},
["Ivory Statue"] = {
297060,
},
["Slen's  Elixir"] = {
297067,
},
["[DNT] Test Set - Fishing Accessory Back"] = {
297069,
},
["[DNT] Test Set - Fishing Accessory Right"] = {
297071,
},
["Suppress the Weak"] = {
297072,
297073,
297076,
},
["Fragrant Kakavia"] = {
297075,
297077,
},
["Mech-Dowel's \"Big Mech\""] = {
297078,
297079,
},
["Baked Port Tato"] = {
297081,
297082,
},
["Abyssal-Fried Rissole"] = {
297084,
297085,
},
["Bil'Tong"] = {
297087,
297088,
},
["Saddlechute"] = {
297090,
301409,
},
["[DNT] Test Set - Fishing Accessory Left"] = {
297094,
},
["[DNT] Test Set - Rogue Accessory Left"] = {
297101,
},
["[DNT] Blue Dragon"] = {
297102,
},
["Blood of the Enemy"] = {
297120,
297122,
298182,
298183,
298273,
298277,
},
["[DNT] Phase Shift"] = {
297109,
297112,
1239683,
1297368,
},
["Self Screen Shake"] = {
297110,
368230,
1275674,
1304446,
},
["Ward of Power"] = {
297113,
297306,
299178,
300551,
300828,
300829,
},
["[DNT] Green Dragon"] = {
297123,
},
["[DNT] Purple Dragon"] = {
297124,
},
["[DNT] Red Dragon"] = {
297125,
},
["[DNT] Ping Kalec 2"] = {
297129,
},
["Vengeful Frenzy"] = {
297131,
297138,
},
["[DNT] Ping Kalec 3"] = {
297136,
},
["[DNT] Test Set - No Banner"] = {
297141,
},
["[DNT] Test Set - No Accessory Back"] = {
297142,
},
["[DNT] Test Set - No Accessory Right"] = {
297143,
},
["[DNT] Test Set - No Accessory Left"] = {
297144,
},
["Spectator"] = {
297145,
299996,
299998,
299999,
300000,
},
["Blood-Soaked"] = {
297147,
297162,
297168,
297177,
297178,
298274,
298275,
},
["Packmother's Call"] = {
297149,
297151,
},
["Lights Empowerment"] = {
297150,
},
["Abandoned Charm"] = {
297154,
},
["Void Wand"] = {
297155,
},
["Beasts of the Deep"] = {
297158,
},
["Construction Window: Drill Rig 3"] = {
297167,
},
["Floor Transition Effect"] = {
297170,
},
["Throw Sample"] = {
297171,
},
["Mind Nearly Lost"] = {
297173,
},
["Inversion Orb"] = {
297175,
297180,
297182,
297183,
297186,
297188,
297191,
},
["Mind Lost"] = {
297176,
302896,
316864,
316865,
319927,
322092,
474309,
},
["Contribute Spare Parts (25) - Drill Rig 3"] = {
297179,
},
["Wet Slap"] = {
297194,
430149,
},
["Emerald Flame"] = {
297195,
},
["Royal Retinue"] = {
297196,
},
["Barserver"] = {
297197,
},
["Volatile Incineration"] = {
297202,
313271,
},
["Bind the Faithless"] = {
297207,
297211,
297214,
297221,
297232,
297233,
},
["Collect Mind"] = {
297209,
},
["Summon Lesser Void Elemental"] = {
297215,
},
["Contribute Energy Cell (1) - Drill Rig 3"] = {
297216,
},
["Favor Might"] = {
297217,
},
["Favor Magic"] = {
297218,
},
["Mind Collected"] = {
297219,
},
["Tide Surge"] = {
297594,
},
["[DNT] Charge Barrier"] = {
297235,
},
["Dark Kiss"] = {
297236,
},
["Regenerative Coral"] = {
297238,
302836,
302844,
302851,
},
["[DNT] Ping Barricade"] = {
297239,
},
["Mind Restored"] = {
297241,
305074,
313478,
},
["Horn Thrust"] = {
297242,
297418,
},
["Residual Gas"] = {
297244,
},
["Lost Mind is Collected"] = {
297247,
},
["[DNT] AI Cast Ping"] = {
297253,
},
["Lost Mind's Visage"] = {
297258,
297260,
},
["Aquatic Abjuration"] = {
297267,
},
["Luminescent Fluid"] = {
297273,
},
["Summon Luminescent Fluid"] = {
297274,
},
["Alexstrasza's Ritual"] = {
297275,
},
["Merithra's Ritual"] = {
297276,
},
["Kalecgos' Ritual"] = {
297277,
},
["Ebonhorn's Ritual"] = {
297278,
},
["Cancel Ritual Aura"] = {
297279,
},
["Powen Released"] = {
297280,
},
["Chromie's Ritual"] = {
297281,
},
["Sticky Seaweed"] = {
297282,
},
["Call of the Black Drake"] = {
297285,
},
["Evacuation Protocol"] = {
297286,
302460,
302493,
304218,
306465,
306466,
306552,
306553,
311020,
311036,
311042,
311043,
312522,
314000,
314916,
314917,
319828,
320174,
470828,
470830,
},
["Forge Attunement"] = {
297289,
},
["Lost Mind's View"] = {
297291,
},
["Summon Admiral Garrick Guardian (DNT)"] = {
297295,
305596,
305660,
305661,
305749,
344382,
344383,
},
["Summon Rupert Guardian"] = {
297296,
298935,
},
["Summon Brok Guardian"] = {
297297,
297298,
},
["Refreshing Bolt"] = {
297303,
},
["Tidal Corruption"] = {
297307,
},
["Push Conversation"] = {
297317,
},
["Zealous Outburst"] = {
297319,
297320,
297323,
},
["Violent Outburst"] = {
386477,
386478,
},
["[DNT] Flying Barriers"] = {
297328,
297329,
},
["Summon Sentries"] = {
297331,
},
["Oily Inferno"] = {
297339,
},
["Hurl Massive Stone"] = {
297340,
297341,
},
["[DNT] Summoned Vehicle"] = {
297342,
},
["Level 6 Aura"] = {
297343,
297474,
297507,
297604,
297634,
297675,
},
["Level 7 Aura"] = {
297344,
297475,
297508,
297605,
297635,
297676,
},
["Level 8 Aura"] = {
297345,
297476,
297509,
297606,
297636,
297677,
},
["Level 9 Aura"] = {
297346,
297478,
297510,
297607,
297637,
297678,
},
["Level 10 Aura"] = {
297347,
297479,
297511,
297608,
297638,
297679,
},
["Level 11 Aura"] = {
297348,
297480,
297513,
297609,
297639,
297680,
},
["Level 12 Aura"] = {
297349,
297481,
297514,
297610,
297640,
297681,
},
["Level 13 Aura"] = {
297350,
297482,
297515,
297611,
297641,
297682,
},
["Level 14 Aura"] = {
297351,
297483,
297520,
297612,
297642,
297683,
},
["Level 15 Aura"] = {
297352,
297484,
297521,
297613,
297643,
297684,
},
["Level 16 Aura"] = {
297353,
297485,
297522,
297614,
297644,
297685,
},
["[DNT] N'Zoth Effect"] = {
297354,
},
["Level 17 Aura"] = {
297355,
297486,
297523,
297615,
297645,
297686,
},
["Level 18 Aura"] = {
297356,
297487,
297524,
297616,
297646,
297687,
},
["Level 19 Aura"] = {
297357,
297488,
297525,
297617,
297647,
297688,
},
["Level 20 Aura"] = {
297359,
297489,
297526,
297618,
297649,
297690,
},
["Level 21 Aura"] = {
297360,
297490,
297527,
297619,
297650,
297691,
},
["Level 22 Aura"] = {
297361,
297491,
297528,
297620,
297651,
297692,
},
["Level 23 Aura"] = {
297362,
297492,
297529,
297621,
297652,
297693,
},
["Level 24 Aura"] = {
297363,
297493,
297530,
297622,
297653,
297694,
},
["Level 25 Aura"] = {
297364,
297494,
297531,
297623,
297654,
297695,
},
["Level 26 Aura"] = {
297366,
297495,
297532,
297624,
297655,
297696,
},
["Level 27 Aura"] = {
297367,
297496,
297533,
297625,
297657,
297697,
},
["Level 28 Aura"] = {
297368,
297497,
297534,
297626,
297658,
297698,
},
["Level 29 Aura"] = {
297369,
297498,
297535,
297627,
297659,
297699,
},
["Level 30 Aura"] = {
297370,
297499,
297536,
297628,
297660,
297700,
},
["Reversal of Fortune"] = {
297371,
339495,
339498,
},
["Greater Reversal of Fortune"] = {
297372,
},
["Form Ranks"] = {
297373,
297377,
298022,
298050,
303123,
303179,
303180,
303182,
303199,
303203,
303245,
303247,
408811,
408813,
408838,
},
["Infuse Heart Forge"] = {
297374,
},
["Spirit of Preservation"] = {
297546,
297547,
298184,
},
["Fortune's Resolve"] = {
297376,
},
["Refreshing Brew"] = {
297379,
298012,
303241,
},
["Summon Brood"] = {
297381,
297400,
420028,
1307133,
1307135,
},
["Nullification Dynamo"] = {
467233,
467286,
467287,
467291,
},
["Break Ranks"] = {
297385,
298070,
471645,
471648,
471650,
1216488,
1216489,
1216490,
},
["Initial Ward Setup"] = {
297386,
},
["Mind Dropped"] = {
297387,
},
["Grease Pool"] = {
297389,
},
["Entered Vision"] = {
297394,
297408,
307783,
},
["Trogg Knockback and Death"] = {
297395,
},
["Throw Grenades Wildly"] = {
297399,
297401,
298874,
298875,
},
["Burninator 5000"] = {
297405,
},
["Devout Spirit"] = {
297542,
297544,
298185,
310530,
316007,
},
["Shackle Keys"] = {
297413,
},
["Fury of Torcali"] = {
297420,
297422,
},
["Trogg Jump Charge"] = {
297424,
},
["Vision of Stormwind"] = {
297427,
},
["Swim"] = {
297428,
},
["Javelin of Suramar"] = {
297432,
297434,
301995,
303748,
},
["Spell Visual [DNT]"] = {
297433,
},
["[DNT] Barrier Trigger"] = {
297435,
297436,
},
["Lady Ashvane Spell Picker"] = {
297437,
},
["Conch Vis"] = {
297438,
},
["Conch No Vis"] = {
297439,
304380,
},
["Cosmetic - Fence Aura"] = {
297441,
},
["Bait-on-a-Stick"] = {
297445,
},
["Essence of Dragon's Breath"] = {
297446,
},
["Sucking Teeth"] = {
297447,
},
["[DNT] Phase Aura"] = {
297448,
428304,
429756,
429761,
429852,
1230336,
1230357,
1237216,
1243329,
1243330,
1248081,
1281703,
1281704,
},
["[DNT] Voluntary Dismount"] = {
297449,
297450,
297452,
297453,
},
["Spiked"] = {
297454,
355526,
356808,
359112,
359114,
},
["Thunderblast"] = {
297466,
},
["[DNT] Despawn All"] = {
297462,
},
["Spot Welder"] = {
297463,
297467,
},
["Jetpack (With Flames + Anims - Hobgoblin)"] = {
297464,
},
["Get 'Em!"] = {
297465,
},
["[DNT] Abandon Ping"] = {
297468,
},
["Nelu Found"] = {
297502,
},
["Delicious Sausage"] = {
297517,
},
["Found Prince Erazmin"] = {
297518,
298190,
},
["Intense Flames"] = {
390530,
},
["Rod of the Thunder King"] = {
297545,
},
["Herald Dead"] = {
297549,
},
["Powen Found"] = {
297550,
},
["Sandel Found"] = {
297552,
},
["Venom Collection"] = {
297559,
},
["Outer Conch Hidden"] = {
297561,
},
["Eat Sausage"] = {
297563,
297963,
303240,
},
["Deferred Sentence"] = {
297564,
297566,
302651,
302674,
303117,
304128,
},
["Murloc Work"] = {
297573,
},
["Tremorbeast Tusk"] = {
297576,
297579,
},
["Mechagnome State"] = {
297581,
},
["Obey or Suffer"] = {
297585,
303124,
},
["Azerite Weaponry"] = {
297587,
298310,
299734,
299738,
299739,
299740,
299741,
303450,
},
["Escort Unit Frame"] = {
297589,
},
["Amber Totem"] = {
297590,
},
["Ping Stolen Tech"] = {
297596,
297597,
},
["Stand Alone"] = {
297648,
297656,
303121,
},
["Tiny Pinch"] = {
297662,
},
["Crushing Pinch"] = {
297665,
1214246,
},
["\"Smelly's Luckydo\" Phase"] = {
297667,
},
["Has Contributed to Launch Pad"] = {
297702,
},
["AOE Kill Credit: Launch Pads"] = {
297703,
},
["Contribute Spare Parts (20) - Launch Pad 1"] = {
297704,
},
["Construction Window: Launch Pad 1"] = {
297705,
},
["Contribute Spare Parts (20) - Launch Pad 2"] = {
297707,
},
["Contribute Spare Parts (20) - Launch Pad 3"] = {
297708,
},
["Contribute Spare Parts (20) - Launch Pad 4"] = {
297709,
},
["Contribute Spare Parts (20) - Launch Pad 5"] = {
297710,
},
["Contribute Spare Parts (20) - Launch Pad 6"] = {
297711,
},
["Contribute Spare Parts (20) - Launch Pad 7"] = {
297712,
},
["Construction Window: Launch Pad 2"] = {
297714,
},
["Construction Window: Launch Pad 3"] = {
297715,
},
["Construction Window: Launch Pad 4"] = {
297716,
},
["Construction Window: Launch Pad 5"] = {
297717,
},
["Construction Window: Launch Pad 6"] = {
297718,
},
["Construction Window: Launch Pad 7"] = {
297719,
},
["Light-Step Hoofplates"] = {
297729,
301412,
},
["Rustbolt Rocketpack"] = {
297735,
},
["Anglers' Water Striders"] = {
297744,
297871,
},
["Kritch Call"] = {
297802,
},
["Increment Score"] = {
297815,
},
["Void Geyser"] = {
297819,
},
["Void Crash [DNT]"] = {
297824,
297827,
297828,
297830,
},
["Coiled Smash"] = {
297825,
297826,
},
["Potent Spark"] = {
297831,
297832,
297851,
301947,
301949,
},
["Enchanted Thieves' Tools"] = {
297833,
},
["Clean Flesh"] = {
297837,
297839,
388952,
388953,
},
["Confronting Madness"] = {
297838,
},
["Tuned to the Void"] = {
297840,
},
["Adjurement"] = {
297842,
297848,
303166,
},
["Confront the Madness"] = {
297845,
},
["Summon P.O.G.O"] = {
297847,
},
["Molten Scrap Shot"] = {
297855,
},
["Summon Scrap Cannon"] = {
297856,
},
["Scrap Bolt"] = {
297858,
},
["Burst of Adrenaline"] = {
297863,
},
["Dotted Circle"] = {
297864,
297865,
},
["Catch Me!"] = {
297867,
297881,
},
["Summon Ub3r-Coil"] = {
297870,
},
["Ready to Catch"] = {
297874,
},
["Mobius Graft"] = {
297876,
297877,
297878,
298838,
},
["Summon Fleshbeasts"] = {
297879,
},
["Effervescent Energy"] = {
297882,
297883,
297899,
},
["Road Phase Aura"] = {
297888,
},
["Pup Training"] = {
297889,
},
["Swim Jet"] = {
297890,
},
["Cursed Heart"] = {
297898,
297900,
342239,
343416,
},
["Final Decree Visual"] = {
297905,
},
["Hidden Naga"] = {
297906,
},
["Witness Attack"] = {
297908,
},
["Stand Alone Decree Visual"] = {
297915,
},
["Obey or Suffer Decree Visual"] = {
297916,
},
["Deferred Sentence Decree Visual"] = {
297917,
},
["Form Ranks Decree Visual"] = {
297918,
},
["Repeat Performance Decree Visual"] = {
297919,
},
["Val'kyr Memento"] = {
297921,
},
["Barnacle Barrier"] = {
297923,
},
["Sight"] = {
297933,
},
["Longing"] = {
297934,
304260,
},
["Painful Memories"] = {
297937,
304267,
},
["Void Saturation"] = {
297939,
},
["Ready Harpoon"] = {
297940,
},
["Remote Circuit Bypasser"] = {
297941,
},
["[DNT] Ping Bee"] = {
297943,
298015,
},
["Player Exits Dungeon"] = {
297946,
},
["[DNT] Send Event: Fly In"] = {
297948,
297949,
},
["Ally Carried"] = {
297950,
},
["Punishing Throw"] = {
297953,
297955,
297956,
297957,
297958,
306071,
},
["Cancel Toxic Goop"] = {
297954,
},
["Void Projection"] = {
297959,
},
["Summon Decrees"] = {
297960,
},
["Infestation of Madness"] = {
297962,
},
["Summon Kyrian Escort"] = {
297967,
297968,
},
["Eye of Fire Scene (DNT)"] = {
297973,
},
["[DNT] Seat Preparation"] = {
297978,
},
["8.2 - Mission - Darkmoon Faire - Contest - Cooldown"] = {
297979,
},
["Choke Meter"] = {
297980,
303051,
303232,
},
["Decree: Final Word"] = {
297984,
},
["Obleron Devourer"] = {
297988,
},
["Accord of Haste"] = {
297994,
},
["Devastating Crash"] = {
297990,
297992,
},
["Accord of Versatility"] = {
297991,
},
["Accord of Mastery"] = {
298001,
},
["Player Position"] = {
297996,
297997,
},
["Ping Rupert and Brok"] = {
297998,
},
["Kill Credit - Brok"] = {
298004,
},
["Accord of Critical Strike"] = {
298010,
},
["Ping Passenger 1"] = {
298019,
322439,
},
["Reverse Cast Ride Seat 3"] = {
298023,
},
["Ping Passenger 3"] = {
298024,
},
["Clobber Prey"] = {
298026,
},
["Pincer Snap"] = {
298029,
},
["Tracking Quest Complete - Weapon - Special Delivery"] = {
298032,
},
["Trigger Tracking Quest"] = {
298035,
},
["Tracking Quest Complete - Weapon - Double Barrel"] = {
298036,
},
["Tracking Quest Complete - Weapon - Lightning Zap"] = {
298038,
},
["Tracking Quest Complete - Weapon - Super Collider"] = {
298039,
},
["Tracking Quest Complete - Weapon - Bolt Thrower"] = {
298040,
},
["Arcane Leylock"] = {
298047,
298565,
298654,
298657,
298659,
},
["Arcane Runelock"] = {
298048,
298598,
298661,
298663,
298665,
300496,
300857,
300927,
302286,
304095,
},
["Upsurge"] = {
298057,
},
["Port to Top Floor"] = {
298058,
},
["Disenchanting (DNT)"] = {
298065,
},
["Jeff Test"] = {
298066,
},
["Holographic Projection"] = {
298067,
339778,
438103,
1226711,
1237355,
},
["Holographic Digitalization Hearthstone"] = {
299411,
},
["Resplendent Power"] = {
298072,
},
["Dribbling Ichor"] = {
298077,
298100,
298102,
298103,
299095,
305225,
305227,
},
["Summon Shaw"] = {
298089,
},
["Form Ranks Hidden Safe Aura"] = {
298090,
},
["New Plate"] = {
298096,
298129,
303242,
},
["Small Fire (Cosmetic) (Smaller)"] = {
298099,
},
["Umbral Slash"] = {
427022,
427102,
},
["Unstable Geyser"] = {
298106,
},
["Bunny Kill"] = {
298108,
},
["Javelin"] = {
298110,
298113,
298114,
},
["Tidal Orb"] = {
298111,
298116,
},
["Lightning Orbs"] = {
298132,
},
["Gooped"] = {
298125,
1304935,
},
["Goop Teleport Self"] = {
298126,
},
["Goop Bot Cover"] = {
298127,
},
["Frostshock Bolts Aura"] = {
298128,
},
["Protocol Transference Device"] = {
298134,
},
["Emergency Rocket Chicken"] = {
298136,
374206,
374207,
},
["Battle Box"] = {
298137,
},
["Rustbolt Resistance Insignia"] = {
298138,
},
["Rustbolt Requisitions"] = {
298140,
},
["Subroutine: Optimization"] = {
298141,
},
["Zin'anthid"] = {
298142,
298144,
},
["Ping Squirt Bot"] = {
298145,
298216,
},
["Superior Battle Potion of Agility"] = {
298729,
298730,
},
["Superior Battle Potion of Intellect"] = {
298741,
298742,
},
["Superior Battle Potion of Stamina"] = {
298747,
298748,
},
["Superior Battle Potion of Strength"] = {
298750,
298751,
},
["Superior Steelskin Potion"] = {
298734,
298735,
},
["Potion of Reconstitution"] = {
298737,
298738,
},
["[DNT] Sausage Tracking"] = {
298162,
303207,
},
["Cancel Partial Emerald Empowerment"] = {
298165,
},
["Cancel Full Emerald Empowerment"] = {
298166,
},
["Aegis of the Deep"] = {
298168,
298169,
298174,
298186,
298353,
299273,
299275,
304693,
},
["Explosive Echoing Device"] = {
298175,
},
["On Abandon, Clean up RP"] = {
298176,
},
["Conversation: Naga Forces"] = {
298177,
},
["Explosive Echo Data"] = {
298203,
},
["Fight Space"] = {
298195,
354030,
},
["Murlocs Run!"] = {
298206,
},
["Covered in Cards"] = {
298211,
},
["A Giant Friend"] = {
298217,
298361,
},
["Decree Controller"] = {
298218,
},
["8.2 Professions - REUSE ME"] = {
298224,
},
["Potion of Empowered Proximity"] = {
298726,
298727,
},
["Vision Freeze Effect"] = {
298226,
},
["Vision Arc Area Trigger"] = {
298227,
},
["Summon Prisoners (DNT)"] = {
298232,
326231,
},
["Summon Admiral Garrick"] = {
298233,
},
["Summon Cork Guardian"] = {
298234,
},
["Summon Henry Garrick (DNT)"] = {
298235,
},
["Giant Departure"] = {
298237,
303827,
},
["Interact (Summon Symmetry)"] = {
298239,
},
["Ogre Disguise"] = {
298241,
},
["Symmetry - Player (Reverse Cast)"] = {
298249,
},
["Upgrade!"] = {
298253,
},
["Calm Earth"] = {
298254,
},
["Carry a Garbage Cube"] = {
298258,
310961,
},
["Decree: Deferred Sentence"] = {
298260,
},
["Decree: Form Ranks"] = {
298261,
},
["Decree: Stand Alone"] = {
298262,
},
["Decree: Obey or Suffer"] = {
298263,
},
["Toxic Goop Immunity"] = {
298264,
},
["Lucid Dreams"] = {
298268,
298321,
298324,
298325,
298327,
298328,
298329,
298330,
298331,
298332,
298333,
298334,
298337,
298339,
298343,
298373,
298404,
298405,
299058,
299371,
299373,
304501,
304632,
304633,
},
["Massive Stone"] = {
298272,
},
["Ready Trident"] = {
298276,
},
["Disqualified"] = {
298293,
326160,
328807,
392728,
},
["Tidestone Link"] = {
298294,
},
["Small Fire (Cosmetic) (Smaller) (Duration Short)"] = {
298299,
},
["Swift Currents"] = {
298311,
298341,
304910,
},
["Potion of Focused Resolve"] = {
298744,
298745,
},
["Charged Spear"] = {
298320,
298422,
301078,
321009,
321088,
322137,
324663,
328462,
328463,
328466,
333887,
334207,
342652,
},
["[DNT] Chowdown Vision"] = {
298335,
},
["Bioluminescent Ooze"] = {
298336,
},
["Crush Robot"] = {
298345,
},
["Memory of Lucid Dreams"] = {
298357,
298376,
298377,
299372,
299374,
300120,
303399,
303412,
},
["Bioluminescent Light"] = {
298494,
299332,
},
["Ping Followers to Finish"] = {
298359,
},
["Ride Giant"] = {
298362,
},
["Throw Shell"] = {
298364,
},
["Spirit Impact"] = {
298366,
},
["Send Event - Group Splits Up"] = {
298374,
},
["[DNT] Reset Chowdown"] = {
298392,
},
["Dark Indulgence"] = {
298394,
},
["Summon Prince Erazmin"] = {
298395,
},
["Warn Players of Enact Decrees"] = {
298401,
},
["Warn Players of Fanatical Outburst"] = {
298402,
},
["Support Arrives"] = {
298403,
},
["Reckless Force"] = {
298407,
298409,
298445,
298448,
298449,
298450,
299375,
299377,
302917,
302932,
304038,
},
["Egg Smash"] = {
298426,
},
["Amniotic Splatter"] = {
298465,
305246,
},
["Machinist's Brilliance"] = {
300693,
300718,
300761,
300762,
300769,
},
["Oceanic Restoration"] = {
298437,
298512,
300786,
},
["Force Multiplier"] = {
300690,
300691,
300795,
300801,
300802,
300809,
300893,
355782,
1244443,
1244446,
},
["Protected by Gazlowe"] = {
298451,
},
["The Unbound Force"] = {
298455,
298456,
298457,
},
["Protected by Tinkmaster Overspark"] = {
298454,
},
["Gazlowe's Air Strike"] = {
298460,
},
["[DNT] Arcane State"] = {
298470,
},
["Deepcoil Hatchling Spawns"] = {
298472,
},
["Waterfall Drop"] = {
298474,
},
["Remove Gossip from Self [DNT]"] = {
298476,
},
["Trogg Helmet 2"] = {
298478,
300625,
},
["Trogg Junk Weapon 1"] = {
298479,
},
["Trogg Junk Weapon 2"] = {
298480,
},
["Trogg Junk Weapon 3"] = {
298481,
},
["Trogg Helmet 3"] = {
298482,
},
["Overspark's Air Strike"] = {
298487,
},
["Summon Genn"] = {
298489,
302562,
302563,
},
["Maintain Summon: Tidestone Assault"] = {
298492,
},
["Rush Ancient Ward"] = {
298496,
},
["Tidestone Secured"] = {
298500,
303750,
},
["[DNT] Ping Kalec 4"] = {
298507,
},
["Eternal Exhaustion"] = {
298508,
298509,
},
["Stage 2 Area Trigger Loc 1 [DNT]"] = {
298517,
},
["Stage 2 Area Trigger Loc 1 Cancel [DNT]"] = {
298518,
},
["Boon of the Azureflight"] = {
298519,
},
["Stage 2 Area Trigger Loc 2 [DNT]"] = {
298520,
},
["Stage 2 Area Trigger Loc 2 Cancel [DNT]"] = {
298521,
},
["Hatchery Moulting"] = {
298522,
298525,
},
["Stage 2 Area Trigger Loc 3 [DNT]"] = {
298523,
},
["Stage 2 Area Trigger Loc 3 Cancel [DNT]"] = {
298524,
},
["Boiling Cauldron Phase Aura (DNT)"] = {
298530,
},
["Swarm Leader"] = {
298532,
},
["For The Swarm!"] = {
298533,
},
["Transform: Kalecgos"] = {
298537,
},
["Drain Ancient Ward"] = {
298539,
300205,
300334,
300365,
300491,
302031,
302032,
302497,
303456,
303692,
},
["Enemies Defeated"] = {
298540,
},
["[DNT] Ping Ebonhorn"] = {
298546,
},
["Massive Incubator"] = {
298548,
304347,
305347,
},
["Prison Cell Visuals"] = {
298549,
},
["Might of the Worldsplitter"] = {
298568,
},
["Energize Ancient Ward"] = {
298567,
},
["Drained Soul"] = {
298569,
},
["Trogg Junk Weapon 4"] = {
298570,
},
["Tectonic Storm"] = {
298572,
},
["Frost Lance"] = {
299414,
},
["Earthen Resonance"] = {
298576,
298578,
},
["Drain Ward"] = {
298577,
},
["Finish Excavation"] = {
298579,
},
["Shake the Foundations"] = {
298581,
298582,
338252,
338266,
385513,
385514,
},
["Repel"] = {
298584,
384904,
386547,
},
["Burnout Visuals"] = {
298586,
},
["Mount Construction Tracking Quest 1 (no Phase Shift)"] = {
298589,
},
["Totemic Slam"] = {
298590,
},
["Gaze of Zharessa"] = {
298599,
299413,
},
["Arcane Ritual (DNT)"] = {
298608,
},
["Electric Aura"] = {
298612,
},
["Focused Resolve"] = {
298614,
},
["Vantus Rune: Abyssal Commander Sivara"] = {
298622,
298629,
},
["Vantus Rune: Radiance of Azshara"] = {
298631,
298640,
},
["Vantus Rune: Blackwater Behemoth"] = {
298632,
298642,
},
["Vantus Rune: Lady Ashvane"] = {
298633,
298643,
},
["Vantus Rune: Orgozoa"] = {
298635,
298644,
},
["Vantus Rune: The Queen's Court"] = {
298636,
298645,
},
["Vantus Rune: Za'qul, Harbinger of Ny'alotha"] = {
298637,
298646,
},
["Restorative Tide"] = {
305451,
},
["Corrupted Pool"] = {
298649,
},
["Unstable Terrain"] = {
298650,
},
["Kill Credit: Attrition"] = {
298652,
298653,
298673,
},
["Redirecting Energy"] = {
298655,
},
["Defensive Position"] = {
298670,
420508,
},
["Adjure"] = {
298672,
299213,
299918,
299919,
300466,
301755,
301756,
302034,
302283,
302297,
},
["Recovery"] = {
298674,
338026,
},
["Free Spare Parts"] = {
298678,
},
["[DNT] Channel Necro Directed"] = {
298679,
},
["Create Crab"] = {
298684,
},
["Thermal Harmony"] = {
298685,
},
["Absorb Fluids"] = {
298689,
},
["Blessing of Ahune"] = {
298692,
},
["Hacking"] = {
298693,
304630,
},
["Coilbearer Zap"] = {
298695,
},
["Coilbearer Zap Visual"] = {
298696,
},
["Corrupted Elemental"] = {
298697,
299447,
},
["Vision of Perfection - DPS/Tank Test"] = {
298698,
},
["Vision of Perfection - healer Test"] = {
298699,
},
["Metal Detector"] = {
298700,
},
["Slipstream Generator"] = {
298703,
},
["Credit Counter"] = {
298708,
},
["Hunter Killer Defeated"] = {
298709,
},
["Supplemental Oxygenation Device"] = {
298710,
},
["Ready with Bucket"] = {
298711,
},
["[DNT] Unearthing"] = {
298714,
},
["Kill Credit - Ritual Complete"] = {
298715,
},
["Mega Taze"] = {
304465,
},
["[DNT] Skeleton Break"] = {
298720,
},
["Update Player Interactions After 1 Sec"] = {
298724,
},
["Summon Theronar"] = {
298733,
},
["Dragon Attacked"] = {
298753,
},
["Dragon Attack"] = {
298755,
},
["Summon Enemy"] = {
298766,
301790,
},
["Mountains Will Fall"] = {
298767,
381726,
},
["Dominating Stomp"] = {
298774,
},
["General Trigger 50 to Theronar"] = {
298779,
},
["Azerite Ward"] = {
298785,
298802,
298805,
299681,
299682,
299683,
300065,
300066,
300067,
302929,
302930,
302931,
},
["Arcane Orbs"] = {
385971,
385974,
386544,
387691,
396817,
},
["Versatile Dark Opal"] = {
298794,
},
["[DNT] Drowned Spirit"] = {
298795,
},
["Quick Sand Spinel"] = {
298796,
},
["Masterful Sea Currant"] = {
298797,
},
["Deadly Lava Lazuli"] = {
298798,
},
["Leviathan's Eye of Strength"] = {
298799,
},
["Leviathan's Eye of Agility"] = {
298800,
},
["Leviathan's Eye of Intellect"] = {
298801,
},
["Secret of Living Flame"] = {
298803,
},
["Summon Meat Piles"] = {
298804,
298809,
298817,
},
["Consumed by Flame"] = {
298806,
298810,
298811,
298813,
},
["Feign Death With Special Anims"] = {
298807,
328382,
},
["Dragon Attack Teleport"] = {
298808,
},
["[DNT] Objective 01 Participation"] = {
298812,
298814,
},
["[DNT] Ping Spirits"] = {
298815,
},
["[DNT] Credit - Objective 01"] = {
298818,
},
["Defile Ward"] = {
298822,
298824,
298825,
298868,
},
["Emergency Anti-Gravity Device"] = {
298823,
},
["Grant Krelun Animus"] = {
298827,
},
["Krelun"] = {
298828,
},
["Void Conversion"] = {
298829,
},
["Dragon Attack Complete"] = {
298830,
},
["Electric Slide"] = {
298833,
298881,
298882,
298888,
298889,
298890,
},
["End Tour"] = {
298834,
298944,
299125,
},
["Greater Flask of the Currents"] = {
298842,
298843,
},
["Greater Flask of Endless Fathoms"] = {
298846,
298847,
},
["Greater Flask of the Vast Horizon"] = {
298850,
298851,
},
["Greater Flask of the Undertow"] = {
298853,
298854,
},
["Lashing Tendrils"] = {
298857,
312258,
},
["Greater Mystical Cauldron"] = {
298860,
298862,
298863,
},
["Wailing Cry"] = {
298872,
298876,
},
["BfA 8.2 Patch Quest Launch"] = {
298879,
},
["Gila Crosswires - Taking Notes"] = {
298880,
},
["Farseer's Cypher"] = {
298883,
},
["Farseer's Invocation"] = {
298885,
},
["Farseer's Mythos"] = {
298886,
},
["Farseer's Ultimatum"] = {
298887,
},
["All-Consuming Blaze"] = {
298963,
},
["Temp Scene (DNT)"] = {
298896,
},
["Jump Start"] = {
299112,
},
["Roll Out!"] = {
298898,
298900,
},
["Light Fog (DNT)"] = {
298899,
},
["Necrotic Guise"] = {
298906,
},
["Winds of the Resistance"] = {
298910,
},
["Molten Shock"] = {
298911,
},
["Mass Mill Zin'anthid"] = {
298927,
},
["Identify Friend/Foe"] = {
298928,
},
["Maroon Ink"] = {
298929,
},
["Activate Heart of Azeroth Forge"] = {
298931,
},
["Plugging"] = {
298933,
},
["Elemental Guise"] = {
298934,
},
["Summon Ralia  Guardian"] = {
298937,
},
["Seal Fire Barrier"] = {
298939,
},
["Bolt Buster"] = {
298940,
298942,
},
["Ping Rupert and Ralia"] = {
298941,
},
["Steamburst"] = {
298943,
},
["Claw Crack"] = {
298945,
},
["Roadkill"] = {
298946,
298947,
298957,
},
["Electromagnetic Resistors"] = {
298950,
},
["Enveloping Gale"] = {
298951,
},
["Beast Frenzy"] = {
298954,
},
["Caustic Eruption"] = {
358058,
358059,
358060,
373927,
395363,
449033,
449034,
},
["Claiming..."] = {
298962,
298967,
298987,
300844,
300845,
300846,
},
["Pristy - Advice - Polite (JDA)"] = {
298964,
},
["Hardened Warshell"] = {
298966,
298968,
},
["Pristy - Advice - Angry (JDA)"] = {
298970,
},
["Nazjatar Intro Movie"] = {
298972,
298976,
299078,
299079,
299081,
},
["Hold Richter"] = {
298973,
},
["Christy - Advice - Polite (JDA)"] = {
298980,
},
["Christy - Advice - Angry (JDA)"] = {
298981,
},
["Prince - Advice - Polite (JDA)"] = {
298982,
},
["Prince - Advice - Angry (JDA)"] = {
298983,
},
["UseStanding"] = {
298986,
},
["Drowned Sky"] = {
298988,
},
["Calling Depths"] = {
298989,
298990,
},
["Abyssal Alchemist Stone"] = {
298995,
},
["Osmenite Legguards"] = {
298998,
},
["Osmenite Girdle"] = {
299001,
},
["Abyssal Synthetic Specs"] = {
299004,
},
["Abyssal Gearspun Goggles"] = {
299007,
},
["Abyssal Bionic Bifocals"] = {
299010,
},
["Abyssal Orthogonal Optics"] = {
299013,
},
["Leviathan's Eye Loop"] = {
299016,
},
["Dredged Leather Boots"] = {
299019,
},
["Dredged Leather Leggings"] = {
299022,
},
["Cragscale Boots"] = {
299025,
},
["Cragscale Greaves"] = {
299028,
},
["Gilded Seaweave Gloves"] = {
299031,
},
["Gilded Seaweave Breeches"] = {
299034,
},
["Rollout"] = {
299037,
299043,
},
["Construction - Gears Visual - Flame Turret"] = {
299044,
},
["Construction - Gears Visual - Launch Pad"] = {
299045,
},
["Scene Linger (DNT)"] = {
299052,
305665,
306153,
306288,
344301,
344303,
344385,
344934,
354006,
357533,
361474,
},
["Trajectory Analysis"] = {
299054,
},
["Watching Eye"] = {
299066,
},
["Enchant Waters"] = {
299068,
299069,
299272,
},
["Scene Delay"] = {
299070,
},
["Abandon Q:56043"] = {
299071,
299073,
299074,
},
["Move Along"] = {
299077,
},
["[DNT] 8.1.5 Outland Shadowmoon Valley Hotfix for Kul Tiran Netherwing Rep Bug WOW8-91333 (ELM)"] = {
299082,
},
["Beckon"] = {
299089,
299094,
302141,
303223,
303224,
303759,
303797,
303799,
303801,
342166,
342167,
342187,
342196,
343417,
343420,
343422,
343423,
468399,
},
["Territorial Control"] = {
299090,
},
["Flight to Revendreth"] = {
299092,
344599,
},
["Chitterspine Clicker"] = {
299100,
},
["Push Left"] = {
299103,
},
["Wormhole Generator: Kul Tiras"] = {
299105,
},
["Wormhole Generator: Zandalar"] = {
299106,
},
["Push Right"] = {
299113,
},
["Push Forward"] = {
299114,
473844,
},
["Abandon Q:56044"] = {
299116,
299117,
299118,
},
["Flight to Bastion"] = {
299119,
344595,
},
["Flight to Maldraxxus"] = {
299120,
334503,
344589,
},
["Flight to Ardenweald"] = {
299121,
344600,
},
["20% Wrapper - Rustbolt Rebellion"] = {
299123,
300652,
300654,
301803,
},
["5% Wrapper - Rustbolt Rebellion"] = {
299124,
300936,
},
["Black Market Bot Disquise"] = {
299126,
},
["Encrypted Black Market Radio"] = {
299128,
300275,
},
["Alternate Future"] = {
299129,
},
["NRG-100 Interact Creature Visuals"] = {
299130,
},
["Summon Iziar's Mono-Wheel"] = {
299132,
},
["Anim Replacement - Gnome Bar"] = {
299136,
},
["Scan Databanks"] = {
299143,
},
["GLOBAL - Hide Players (DNT)"] = {
299141,
322722,
},
["Immune"] = {
347865,
348970,
1310611,
},
["Exclude Smoke Cloud Point"] = {
299160,
299162,
},
["[DNT] Conversation: Ebonhorn"] = {
299161,
},
["Condition Aura - The Dragon's Spine"] = {
299163,
},
["Unstable Arcana"] = {
299165,
299166,
},
["Sand Smash"] = {
299169,
},
["Combine Jellies"] = {
299176,
299177,
},
["Squish!"] = {
299182,
432474,
432480,
444349,
1251018,
},
["Vision of N'Zoth"] = {
306114,
307237,
307254,
308880,
318448,
},
["Exclude Mechacycle Charge Point"] = {
299185,
299187,
},
["Experimental Adventurer Augment"] = {
299186,
299536,
299537,
},
["Impervious"] = {
299189,
331036,
},
["Champion's Charge"] = {
299190,
299197,
},
["Thrashing Blade"] = {
299192,
},
["Power of the Mist"] = {
299196,
},
["_JKL - ChangeVehicleTest - Ride"] = {
299202,
},
["Kyrian Covenant"] = {
299204,
299294,
},
["Venthyr Covenant"] = {
299205,
299295,
},
["Night Fae Covenant"] = {
299206,
299351,
},
["Necrolord Covenant"] = {
299207,
},
["Tussle Tonks"] = {
299208,
299211,
},
["[DNT] Objective 02 Participation"] = {
299228,
299229,
},
["[DNT] Rune Tracker"] = {
299230,
299233,
},
["[DNT] Check Runes"] = {
299231,
},
["[DNT] Credit - Objective 02"] = {
299232,
},
["[DNT] Carry Weapons"] = {
299247,
},
["Suffer!"] = {
299249,
},
["Obey!"] = {
299251,
},
["March!"] = {
299252,
305387,
},
["Stay!"] = {
299253,
305488,
305499,
},
["Stand Together!"] = {
299254,
},
["Stand Alone!"] = {
299255,
305365,
},
["Cosmetic - SitGround and Drink Breakable (Kaja Cola)"] = {
299262,
},
["Roasted"] = {
299284,
},
["Time Displacement Fade to Black"] = {
299285,
},
["Monel-Lightened Hoofplates"] = {
299291,
},
["Ripple in Space"] = {
302731,
302732,
302778,
302780,
302864,
302910,
302982,
302983,
},
["[DNT] Keg Tapping"] = {
299339,
},
["Deathlord Covenant"] = {
299352,
},
["Octo-Grab"] = {
299379,
},
["Victory Scene (DNT)"] = {
299380,
},
["...And A Shark, Too!"] = {
299381,
},
["Fog Cloud [DNT]"] = {
299390,
},
["Call of Fire"] = {
378255,
},
["Burning Embrace"] = {
299396,
},
["[DNT] Hivemother Rep Turn-In"] = {
299397,
299398,
299399,
303685,
},
["[DNT] Drone Rep Turn-In"] = {
299402,
299403,
299404,
303704,
},
["[DNT] Honey Bee Rep Turn-In"] = {
299405,
299406,
299407,
303709,
},
["[DNT] Queen Rep Turn-In"] = {
299408,
299409,
299410,
303707,
},
["Flaming Lance"] = {
299419,
},
["Jump out of Smoke"] = {
299420,
},
["Electric Slide from smoke"] = {
299422,
},
["Angry Stomp"] = {
299434,
299806,
299807,
440448,
},
["Protected Decree"] = {
299440,
},
["Cosmetic - Chef's Hat visual for Ogres"] = {
299441,
},
["Totem Of Concealment Area Trigger Cancel [DNT]"] = {
299442,
},
["[DNT] Despawn Stalker"] = {
299446,
},
["Earthquake Upgrades"] = {
299454,
},
["Pylon 1"] = {
299456,
},
["Disassembling Protocol"] = {
299457,
301990,
},
["Mogu Statue"] = {
299461,
},
["Arcane Blades"] = {
299468,
299470,
},
["Shadow Swirl"] = {
299472,
},
["Ripping Slash"] = {
299474,
},
["B.O.R.K"] = {
299477,
299479,
},
["Pylon 2"] = {
299476,
},
["Placing Clam Meat"] = {
299478,
},
["Ping Green Drakes"] = {
299480,
},
["Titanic Charge"] = {
299481,
299493,
299614,
},
["Not Allowed In"] = {
299482,
},
["Around Front Door (DNT)"] = {
299483,
},
["Around Cooking Area (DNT)"] = {
299486,
},
["Herbalism Technique: Zin'anthid (Rank 3)"] = {
299487,
306371,
306372,
},
["Pylon 3"] = {
299488,
},
["Run 'n' Gun"] = {
299496,
299497,
299500,
},
["Techno-Jaunt"] = {
299498,
},
["Bladesman Inowari"] = {
299501,
299896,
},
["Nanoslicer"] = {
299502,
},
["[DNT] Ping Stalker"] = {
299505,
325615,
335824,
},
["Mining Technique: Osmenite Deposit (Rank 3)"] = {
299543,
306361,
306362,
},
["Ping Kalec"] = {
299547,
300213,
},
["Teleport: Floor I"] = {
299548,
},
["Move Statue"] = {
299549,
299553,
},
["First Position"] = {
299556,
},
["Second Position"] = {
299558,
},
["Third Position"] = {
299561,
},
["Scrap Grenades"] = {
299562,
},
["Stormwind Teleport"] = {
299565,
},
["Arcane Beam A to B [DNT]"] = {
299567,
},
["Scroll of Bursting Power"] = {
299569,
299576,
299577,
299589,
299693,
},
["Arcane Teleport"] = {
299570,
1254582,
1254588,
1254589,
1254590,
1261168,
1261169,
1261175,
1276119,
},
["Arcane Beam B to C [DNT]"] = {
299571,
},
["Arcane Beam C to D [DNT]"] = {
299573,
},
["Arcane Beam D to A [DNT]"] = {
299574,
},
["Ancient Residue"] = {
299585,
301759,
301764,
},
["Jelly Bounce"] = {
299586,
299592,
},
["Necrotic Mist"] = {
299590,
},
["Shroud of Fear"] = {
299591,
299616,
},
["Kill Corruption"] = {
299622,
},
["Gear Checker Cogstar"] = {
299623,
},
["Tickles"] = {
299626,
},
["Prismatic Barrier, Cosmetic [DNT]"] = {
299627,
},
["Battle for Nazjatar Victory"] = {
299631,
299632,
},
["Nazjatar PvP Event Intro Music Alliance"] = {
299645,
},
["Nazjatar PvP Event Intro Music Horde"] = {
299646,
},
["Battle for Nazjatar Defeat"] = {
299647,
299648,
},
["Shoot Grenades Wildly"] = {
299654,
299655,
},
["[DNT] Lantern Tracker"] = {
299656,
},
["[DNT] Check Lanterns"] = {
299657,
},
["[DNT] Credit - Objective 03 Complete"] = {
299658,
},
["Mining Technique: Osmenite Seam (Rank 3)"] = {
299659,
306363,
306364,
},
["Contract: Ankoan"] = {
299666,
299667,
},
["Contract: Unshackled"] = {
299669,
299670,
},
["Watery Nutriment"] = {
299663,
},
["xxxDummy Visual Spell"] = {
299690,
},
["Jetpack (With Flames + Anims)"] = {
299692,
},
["Permanent Feign Death (Drowned 0%)"] = {
299700,
},
["Order Jack"] = {
299715,
},
["Yu'lon's Favor"] = {
299725,
299810,
},
["Xuen's Favor"] = {
299727,
299853,
},
["Niuzao's Favor"] = {
299728,
299812,
},
["Animate Custom"] = {
299729,
},
["Cosmetic - Hold Salute (Gnome)"] = {
299730,
},
["Celestial Choice"] = {
299732,
},
["Summon Prey"] = {
299733,
},
["Summon Symmetry"] = {
299735,
299736,
299737,
},
["Double Slice"] = {
299742,
},
["Waveblade"] = {
299743,
},
["Battle Call"] = {
299745,
304224,
},
["Deep Stab"] = {
299750,
},
["Hooked Spear"] = {
299751,
299799,
},
["Fathomstalker Aura"] = {
299754,
304212,
},
["Wavedancing"] = {
299756,
304225,
},
["Bloatcoral Camouflage"] = {
299759,
},
["Zanj'ir Parrying Shield"] = {
299762,
},
["Tide Crystal"] = {
299764,
},
["Lucky Snapdragon Claw"] = {
299766,
},
["Strategic Sense"] = {
299767,
299872,
},
["Shiv and Shank"] = {
299768,
449768,
},
["Undercut"] = {
299769,
299871,
},
["Fins of the Deep"] = {
299770,
},
["Deep Fangs"] = {
299771,
},
["Tsunami Slam"] = {
299772,
299904,
},
["Conch Smash"] = {
299773,
},
["Shell Smash"] = {
299774,
},
["Barnacled Charm"] = {
299776,
},
["Stonelaced Shell"] = {
299783,
},
["Alchemist's Strength"] = {
299788,
},
["Alchemist's Agility"] = {
299789,
},
["Alchemist's Intellect"] = {
299790,
},
["Secret Delay"] = {
299793,
},
["Has Data"] = {
299794,
299795,
299797,
305067,
368221,
},
["Databanks Empty"] = {
299796,
},
["Azshara's Favor"] = {
299808,
},
["Murloc Carry"] = {
299814,
1287350,
},
["[DNT] Teleport - Halls of Origination"] = {
299816,
306696,
},
["Pylon Final"] = {
299817,
299916,
},
["[DNT] Ping Wolf"] = {
299820,
},
["Transform Wolf"] = {
299823,
},
["Drop Net"] = {
299827,
},
["Glacial Burst"] = {
299854,
},
["[DNT] Flag Tracking Quest: Talked to Barry"] = {
299829,
},
["Test (DNT)"] = {
299840,
310966,
374325,
1285448,
},
["Motospider Replicator"] = {
299841,
299842,
299847,
301499,
},
["Celestial Clarity"] = {
299849,
},
["[DNT] Credit - Objective Complete"] = {
299851,
313446,
},
["Invoke Xuen"] = {
299852,
},
["Line of Sight"] = {
299860,
299862,
},
["Advanced Adventurer Augment"] = {
299864,
},
["Mind Trap"] = {
304342,
304343,
},
["Play Exit RTC Alliance [DNT]"] = {
299868,
},
["Portal Effect: Nazjatar"] = {
299874,
300293,
},
["Land in Harbor"] = {
299877,
},
["Rush Ward of Power"] = {
299886,
},
["Apply Resting"] = {
299902,
344344,
384058,
1283251,
},
["Fake Rock - Player (Reverse Cast)"] = {
299907,
},
["Frenetic Charge"] = {
299914,
299915,
299917,
},
["Summon Energized Clearcutter"] = {
299920,
},
["Player Is Near Heart Forge"] = {
299921,
},
["Summon Energized Rustbot"] = {
299924,
},
["Summon Energized Motospider"] = {
299926,
299927,
},
["Abyssal Alchemy"] = {
299928,
},
["Ox Barrier"] = {
299929,
},
["Switch"] = {
311809,
1293357,
},
["King's Debris"] = {
299950,
},
["Extraordinary Adventurer Augment"] = {
299952,
},
["Interact (Ride Jetpack to Submarine Deck)"] = {
299953,
},
["Bow to the Queen"] = {
299963,
299964,
},
["Rally the Bloodfin"] = {
299967,
299972,
299976,
299978,
},
["Tussel Tonks Boss Spawn Conversation"] = {
299969,
305551,
},
["Buzzing Blade"] = {
299979,
299983,
},
["Tussel Tonks Boss Defeated Conversation"] = {
299980,
},
["Siege"] = {
299987,
299993,
300032,
300037,
300080,
300101,
301596,
301598,
307904,
307907,
333172,
333174,
},
["Abyssal Jewelcrafting"] = {
300006,
},
["Abyssal Enchanting"] = {
300007,
},
["Abyssal Inscription"] = {
300008,
300014,
},
["Mount Construction Tracking Quest 1 (no Phase Shift) (Right Bot Job)"] = {
300021,
},
["Acid Resistance"] = {
304105,
},
["Summon Harpy"] = {
300026,
300035,
300821,
},
["Prince Area Trigger"] = {
300029,
},
["Harpy Snags Brok"] = {
300030,
},
["Krelun Passive"] = {
300033,
},
["Abyssal Cooking"] = {
300034,
300036,
},
["KUJO Intro Conversation"] = {
300042,
305684,
},
["Abyssal Blacksmithing"] = {
300044,
},
["Conveyor Gauntlet Conversation"] = {
300045,
},
["Abyssal Leatherworking"] = {
300048,
},
["Abyssal Tailoring"] = {
300051,
},
["Abyssal Engineering"] = {
300056,
},
["Quest Boss Hunter Killer - Player Tester"] = {
300060,
300084,
},
["Abyssal Fishing"] = {
300068,
},
["Abyssal Herbalism"] = {
300070,
},
["Worldvein Boon"] = {
300071,
300843,
300851,
324052,
},
["Abyssal Skinning"] = {
300072,
},
["Abyssal Mining"] = {
300073,
},
["Pressure Surge"] = {
300074,
302208,
},
["Catastrophic Failure"] = {
300076,
},
["Talking"] = {
300085,
419587,
},
["On Abandon, Spawn Tentacles"] = {
300090,
},
["Mechanical Explosion"] = {
300092,
403636,
},
["Exhaust"] = {
1235313,
},
["Alliance War Banner"] = {
300922,
},
["Kee-La's Support"] = {
300107,
},
["Alliance War Standard"] = {
300314,
},
["Anima Stream"] = {
300113,
},
["Farseer Ori"] = {
300116,
},
["Upload: Scrapmaster's Blowtorch"] = {
300121,
},
["Scrapmaster's Blowtorch"] = {
300122,
},
["Overclocking Bit Band"] = {
301886,
},
["Protecting Bit Band"] = {
301884,
},
["Trogg Helmet 4 (Goggles)"] = {
300130,
},
["Scrying Stone"] = {
300135,
300328,
},
["Burst Egg"] = {
300137,
},
["Mechanocrawler Turret"] = {
300138,
},
["Horde War Standard"] = {
300925,
},
["Horde War Banner"] = {
300923,
},
["Tidestallion"] = {
300152,
},
["[DNT] Chowdown Organizer"] = {
300158,
},
["[DNT] Cosmetic - Flower Base (Medium)"] = {
300164,
},
["Person-Computer Interface"] = {
300168,
},
["Check for Treasure"] = {
300169,
},
["Clockwork Heart"] = {
300170,
300173,
300174,
300210,
},
["Upload: Experimental Adventurer Augment"] = {
300176,
},
["Upload: Beastbot Powerpack"] = {
300178,
},
["Upload: Mechanocat Laser Pointer"] = {
300179,
},
["Riding Macaw - Exit at Start"] = {
300180,
},
["Upload: G99.99 Landshark"] = {
300181,
},
["Upload: Emergency Rocket Chicken"] = {
300182,
},
["Upload: Scrap Trap"] = {
300183,
},
["Upload: Rustbolt Resistance Insignia"] = {
300184,
},
["Upload: Rustbolt Requisitions"] = {
300185,
},
["Upload: Rustbolt Kegerator"] = {
300186,
},
["Upload: Rustbolt Gramophone"] = {
300187,
},
["Upload: Protocol Transference Device"] = {
300189,
},
["Upload: Mechano-Treat"] = {
300190,
},
["Upload: Holographic Digitalization Relay"] = {
300191,
},
["Upload: Emergency Repair Kit"] = {
300192,
},
["Upload: Emergency Powerpack"] = {
300193,
},
["Upload: Canned Minnows"] = {
300194,
},
["Scrap Cannon Cosmetic"] = {
300195,
},
["Upload: BAWLD-371"] = {
300196,
},
["Upload: Battle Box"] = {
300197,
},
["Upload: Extrordinary Adventurer Augment"] = {
300198,
},
["Upload: Advanced Adventurer Augment"] = {
300199,
},
["Upload: Personal Time Displacer"] = {
300208,
},
["Upload: Orange Spraybot"] = {
300209,
},
["Locked Out"] = {
300212,
},
["Flying Unlocked: Kua'fon"] = {
300214,
},
["Upload: Green Spraybot"] = {
300215,
},
["Upload: Blue Spraybot"] = {
300216,
},
["Upload: Utility Mechanoclaw"] = {
300217,
},
["Upload: Microbot XD"] = {
300218,
},
["Upload: Perfectly Timed Differential"] = {
300219,
},
["Upload: Anti-Gravity Pack"] = {
300220,
},
["Upload: Rustbolt Pocket Turret"] = {
300221,
},
["Upload: Annoy-o-Tron Gang"] = {
300222,
},
["Sanity Wall"] = {
300223,
300264,
305934,
},
["Upload: Encrypted Black Market Radio"] = {
300224,
},
["Upload: Re-Procedurally Generated Punchcard"] = {
300225,
},
["Upload: TK32[DNT]"] = {
300226,
},
["Upload: TK33[DNT]"] = {
300227,
},
["Upload: TK34[DNT]"] = {
300228,
},
["Upload: TK35 [DNT]"] = {
300229,
},
["Upload: TK36[DNT]"] = {
300230,
},
["Upload: TK37[DNT]"] = {
300231,
},
["Upload: TK38[DNT]"] = {
300232,
},
["Upload: TK39[DNT]"] = {
300233,
},
["Upload: TK40[DNT]"] = {
300234,
},
["Upload: TK41[DNT]"] = {
300235,
},
["Upload: TK42[DNT]"] = {
300236,
},
["Upload: TK43[DNT]"] = {
300237,
},
["[DNT] Client Scene"] = {
300238,
},
["Upload: TK44[DNT]"] = {
300239,
},
["Listen"] = {
300243,
300247,
300248,
300249,
300250,
300252,
300253,
300254,
300255,
300256,
300262,
300263,
363968,
1290502,
},
["Disable Ancient Ward"] = {
300258,
300298,
300299,
300301,
300303,
300304,
300305,
300306,
300311,
300327,
300329,
300330,
300339,
300340,
300341,
300343,
300350,
300891,
},
["Whispering"] = {
300259,
},
["Personal Time Displacer"] = {
300265,
},
["Orange Spraybot"] = {
300266,
},
["Green Spraybot"] = {
300267,
},
["Blue Spraybot"] = {
300268,
},
["Utility Mechanoclaw"] = {
300269,
},
["Microbot XD"] = {
300270,
},
["Perfectly Timed Differential"] = {
300271,
},
["Anti-Gravity Pack"] = {
300272,
303841,
},
["Rustbolt Pocket Turret"] = {
300273,
302843,
},
["Annoy-o-Tron Gang"] = {
300274,
302883,
},
["Hatchery Egg"] = {
300276,
},
["Re-Procedurally Generated Punchcard"] = {
300277,
},
["Galvanic Oscillator"] = {
300278,
},
["Chain Ignitercoils"] = {
300279,
},
["TK34[DNT]"] = {
300280,
},
["TK35[DNT]"] = {
300281,
},
["TK36[DNT]"] = {
300282,
},
["TK37[DNT]"] = {
300283,
},
["TK38[DNT]"] = {
300284,
},
["TK39[DNT]"] = {
300285,
},
["TK40[DNT]"] = {
300286,
},
["TK41[DNT]"] = {
300287,
},
["TK42[DNT]"] = {
300288,
},
["TK43[DNT]"] = {
300289,
},
["TK44[DNT]"] = {
300290,
},
["S.P.A.R.E. Crate"] = {
300291,
},
["[DNT] Chowdown Winner"] = {
300295,
},
["Divebomb"] = {
300302,
322724,
322725,
324480,
324482,
},
["Tidal Spray"] = {
300309,
},
["Floating Water"] = {
300313,
},
["Ping Alexstrasza"] = {
300315,
300316,
300317,
306353,
306354,
306355,
},
["Shadowy Ghost Pet Visual"] = {
300319,
},
["Ideas - Gazlowe - Horde"] = {
300320,
},
["Ideas - Gazlowe - Alliance"] = {
300321,
},
["Ideas - Prince Erazmin"] = {
300322,
},
["Ideas - Overspark - Alliance"] = {
300323,
},
["Ideas - Overspark - Horde"] = {
300324,
},
["Golden Cricket"] = {
300325,
},
["Ideas - Waren Gearhart"] = {
300326,
},
["Ideas - Christy Punchcog"] = {
300331,
},
["Ideas - Grizzek"] = {
300333,
},
["Ideas - Saffy"] = {
300336,
},
["Ideas - Recycler Kerchunk"] = {
300338,
},
["Ursine Adept"] = {
300346,
},
["Chromie Teleport"] = {
300347,
},
["Merithra Teleport"] = {
300348,
},
["Feline Adept"] = {
300349,
},
["Surging Fist"] = {
300351,
300353,
300354,
300355,
320759,
},
["Ideas - Flip Quickcharge"] = {
300356,
},
["Ideas - Pristy Quickcharge"] = {
300357,
},
["Ideas - Ricket"] = {
300358,
},
["Ideas - Cork Stuttguard"] = {
300360,
},
["Ideas - Bolten Springspark"] = {
300361,
},
["Final Word Visual"] = {
300362,
},
["Clean Up Fight Debuffs"] = {
300376,
},
["Ride Azure Skywing"] = {
300377,
},
["[DNT] Remove Item"] = {
300380,
414389,
414435,
415966,
440796,
449346,
454946,
1247692,
1278995,
1284595,
1289570,
1289577,
},
["Affix Controller"] = {
300383,
},
["Decimator"] = {
300385,
360561,
360562,
360858,
364488,
364493,
364942,
364943,
1270704,
},
["[DNT] Cosmetic - Hozen Squid Hat"] = {
300389,
},
["Post Christy Punchcog"] = {
300390,
},
["10% Wrapper - Rustbolt Rebellion"] = {
300391,
},
["Summon Izira Gearsworn"] = {
300392,
300393,
},
["Ping Dragons"] = {
300397,
},
["Alexstrasza Teleport"] = {
300398,
},
["[DNT] Ping Huxzar 1"] = {
300399,
},
["[DNT] Ping Elryna 1"] = {
300400,
},
["[DNT] Ping Snapdragon 1"] = {
300401,
},
["Ritual Scene"] = {
300402,
},
["Thunderous Fists"] = {
300403,
300404,
},
["[DNT] Cosmetic - Hozen Squid Head"] = {
300405,
},
["[DNT] Brew Channel"] = {
300406,
},
["Overzealous Hulk"] = {
300408,
},
["Cosmetic - Hozen Idol"] = {
300413,
},
["Gushing"] = {
300417,
},
["[DNT] Create Complimentary Brewfest Sampler"] = {
300418,
},
["Lulling"] = {
300419,
},
["Commanding"] = {
300421,
301064,
},
["[DNT] Brew Omni"] = {
300422,
},
["Reinforcing"] = {
300423,
300984,
300985,
300986,
300987,
369906,
1233782,
},
["[DNT] Brew Explosion"] = {
300425,
},
["Palace Entrance"] = {
300430,
305611,
305613,
},
["Cleanse Corrupted Heart"] = {
300437,
},
["Minor Movement Speed+"] = {
300438,
},
["[DNT] Brewfest Reveler"] = {
300441,
300442,
300443,
300444,
300445,
300446,
300447,
300448,
300449,
300450,
300451,
300452,
300453,
300454,
300455,
300456,
300457,
300458,
300459,
300460,
300461,
300462,
},
["[DNT] Laser Eyes"] = {
300463,
},
["Pocket-Sized Computation Device"] = {
300465,
},
["Show All Recipes"] = {
300467,
},
["[DNT] Kua Kill Credit"] = {
300468,
},
["[DNT] Event Creatures Alive"] = {
300469,
},
["Shroud of Resolve"] = {
318389,
},
["Damaged Visual FX"] = {
300471,
},
["Summon Baker"] = {
300475,
},
["Jump Trigger Visual"] = {
300477,
332479,
338297,
},
["Divide and Conquer"] = {
300478,
300480,
305415,
307331,
307332,
384689,
384691,
403549,
403727,
},
["Boss 01 Defeated"] = {
300482,
305618,
305619,
},
["Queen Azshara Taunts"] = {
300483,
},
["Fake Questgiver"] = {
300484,
},
["Energize Ward of Power"] = {
300490,
303175,
303697,
},
["Jump Cooldown"] = {
300495,
},
["Zealous Eruption"] = {
300500,
},
["Warn Players of Maniacal Dogma"] = {
300501,
},
["Arcane Mastery"] = {
300502,
385441,
1236712,
1236721,
1241729,
},
["[DNT] Unpowered"] = {
300505,
},
["[DNT] Maintain Summon: Kelya"] = {
300506,
300509,
},
["Brainstorm New Inventions"] = {
300507,
},
["Quiet Suicide (Fire)"] = {
300510,
},
["Hide Locked Recipes"] = {
300511,
},
["[DNT] Ping Kelya 1"] = {
300513,
},
["[DNT] Power Beam"] = {
300516,
300767,
300776,
300778,
300779,
300780,
300781,
300782,
300783,
1230797,
},
["Event Creatures Defeated"] = {
300517,
},
["Mind Carver"] = {
300526,
300529,
},
["Cognitive Dissonance"] = {
300527,
},
["Cognitive Destruction"] = {
300528,
},
["Shopping!"] = {
300533,
300534,
300535,
300536,
300537,
300538,
},
["[DNT] Place Blessing"] = {
300540,
},
["Place Blessing"] = {
300541,
},
["Summon Inn Keeper"] = {
300542,
},
["Song of Hope"] = {
300543,
300544,
},
["Mighty Rupture"] = {
300546,
},
["Icy Barrage"] = {
300552,
300553,
300554,
300555,
},
["PvP Supply Drop Open - Horde Wins (Nazjatar)"] = {
300558,
},
["PvP Supply Drop Open - Alliance Wins (Nazjatar)"] = {
300559,
},
["[DNT] Summon Magni"] = {
300564,
300565,
311104,
311105,
},
["Center Room Revealed"] = {
300567,
},
["Eel Boss Approach"] = {
300568,
},
["Archive Overload"] = {
300569,
300572,
},
["First Font of Power Destroyed"] = {
300570,
},
["Player Statue"] = {
300571,
300583,
300589,
},
["Perseverance"] = {
300573,
300575,
300576,
300577,
308443,
312927,
312928,
},
["Summon Player Statue"] = {
300574,
300588,
},
["Rage Boss Approach"] = {
300578,
300992,
},
["Will of the Naga Queen"] = {
300579,
},
["Last Font of Power Destroyed"] = {
300580,
},
["A Dark Presence in the Palace"] = {
300581,
},
["Ashvane Betrayed"] = {
300582,
},
["Ashvane Defeated"] = {
300585,
},
["Hatchery Approach"] = {
300586,
},
["Naga Council Approach"] = {
300591,
},
["Naga Council Defeated"] = {
300594,
},
["Herald of N'zoth Approach"] = {
300597,
},
["Archival Corruption"] = {
300598,
},
["Piercing Spear"] = {
300600,
300601,
300602,
300604,
300607,
302709,
454352,
454357,
},
["[DNT] Summon Alemental Keg"] = {
300603,
302811,
},
["Herald of N'zoth Defeated"] = {
300608,
},
["Fanged Bite"] = {
300610,
357953,
},
["Binding Kelp"] = {
300653,
},
["Mount Equipment Login Check"] = {
300617,
},
["Mass Prospect Osmenite"] = {
300619,
},
["Access: Charging Station"] = {
300623,
300627,
300765,
300794,
},
["Shattered Shield"] = {
300626,
},
["Summon Shandris Feathermoon"] = {
300632,
301420,
},
["Shandris Feathermoon is Near"] = {
300633,
301415,
},
["Gathering Nightmare"] = {
300636,
300732,
},
["Raven - Kill Me"] = {
300637,
},
["Cancel + Start Conversation"] = {
300639,
},
["First Arcanist Thalyssra is Near"] = {
300641,
302227,
},
["Force Allow Ground Mounts"] = {
300644,
},
["[DNT] Conversation - First Pack Death"] = {
300649,
},
["Summon Scale"] = {
300655,
300823,
},
["[DNT] Ping - Trap Room RP"] = {
300658,
},
["Recruits"] = {
300662,
300666,
300680,
},
["Summon Lindie Guardian"] = {
300664,
},
["Toxic Fog"] = {
300670,
},
["[DNT] Ping Direhorn - Near Grass"] = {
300673,
},
["Summon Alarian Guardian"] = {
300677,
},
["[DNT] Update Phases"] = {
300679,
301744,
359620,
368213,
418843,
440618,
440623,
453079,
1288753,
},
["Resilient Soul"] = {
316911,
340843,
457427,
},
["Whirling-Zap-O-Matic"] = {
300696,
},
["Summon Bjorn Guardian"] = {
300697,
300700,
},
["Frostvenom Tipped"] = {
300698,
300699,
},
["[DNT] Conversation - First Trap Deactivated"] = {
300703,
},
["[DNT] Conversation - Last Trap Deactivated"] = {
300704,
},
["Whirling Zap-O-Matic"] = {
300708,
},
["Potion of Unbridled Fury"] = {
300749,
300750,
},
["Summon Laser Bunny"] = {
300716,
315359,
},
["Septic Ground"] = {
300719,
},
["Whirling Zap-O-Matic Beam"] = {
300721,
},
["Cancel NRG-100 Auras + Flag Tracking Quest"] = {
300726,
},
["Summon Kee-La Guardian"] = {
300727,
},
["Door of Shadows"] = {
319284,
320706,
337252,
337254,
341820,
345375,
345376,
346422,
346466,
346479,
346482,
346512,
347023,
},
["Sated Guillotine"] = {
300733,
},
["[DNT] Ping - Watcher Boss Defeated"] = {
300737,
},
["Electric Climb"] = {
300740,
},
["Potion of Wild Mending"] = {
300752,
300753,
},
["Insatiable Torment [DNT]"] = {
300742,
},
["Shield of the Corruptor"] = {
300746,
},
["Celestial Claw"] = {
300747,
},
["Create Nightshade"] = {
300748,
},
["Zapper Blast"] = {
300755,
},
["Straddling Sage Agate"] = {
300756,
},
["[DNT] Console Visual"] = {
300758,
359941,
},
["[DNT] Powered"] = {
300763,
},
["Hold Chicken"] = {
300766,
},
["Blade of the Lifetaker"] = {
300771,
347976,
},
["Slimewave"] = {
300774,
300777,
300787,
},
["Access Purchased"] = {
300790,
},
["[DNT] Cooldown"] = {
300792,
397482,
},
["Touch of the Unseen"] = {
300796,
},
["[DNT] Wayshrine Vehicle"] = {
300799,
},
["Swirling Tides"] = {
300806,
},
["Mystical Bulwark"] = {
300814,
},
["Flux - Complain (JDA)"] = {
300815,
},
["Harpy Snags Horde"] = {
300819,
},
["Highborne Compendium of Sundering"] = {
302188,
},
["Kill Credit: Heart Forge"] = {
300831,
},
["Kill Credit: Major Interact"] = {
300833,
},
["[DNT] Summon Dark Iron Cog"] = {
300834,
302812,
},
["Ping Alliance to Summon Harpy (DNT)"] = {
300836,
},
["Trapped Squirt Bot"] = {
300838,
},
["Liquid Prison"] = {
300842,
},
["Void Residue"] = {
300847,
329577,
},
["Controlled Release"] = {
300848,
},
["Ping Rupert to Summon Harpy (DNT)"] = {
300849,
},
["Titan Console"] = {
300850,
301632,
446324,
},
["Flaming Eruption"] = {
300853,
300865,
300910,
},
["Cover Spell - Trigger Explosives"] = {
300854,
},
["Viscous Goop"] = {
300859,
},
["[DNT] Cosmetic - Shield Visual"] = {
300862,
},
["Ping Rupert to Cancel Summon (STM)"] = {
300863,
},
["Essence of Azeroth"] = {
300866,
301483,
},
["Set Player as Loyalist [DNT]"] = {
300871,
},
["Kill Credit: Minor Interact"] = {
300881,
309491,
},
["Inversion Sickness"] = {
300882,
300883,
300888,
300889,
300957,
},
["Destroy Font of Power"] = {
300884,
},
["Squirt Bot Path Timer"] = {
300886,
300950,
},
["Aqir Pod"] = {
300887,
},
["[DNT] Knockback"] = {
300890,
316366,
397451,
449122,
452330,
1222792,
1237239,
1289972,
1308204,
},
["Netherforged Armor"] = {
300896,
},
["[DNT] Direhorn Transfer"] = {
300897,
},
["Deepening Soulcore"] = {
300898,
300908,
300909,
300945,
},
["Vigilant Sentry"] = {
300905,
300911,
300912,
},
["Highborne Compendium of Storms"] = {
300919,
302189,
},
["Orb of the Drowned"] = {
300914,
300916,
300926,
300931,
},
["Cancel Whimsy Realm"] = {
300915,
},
["Brinestone"] = {
300918,
},
["Aquaphile"] = {
300921,
},
["Shadowlands Herbalism"] = {
300932,
},
["Summon Scrapbot"] = {
300937,
},
["Cosmetic - Ranishu Eat Trash Cube - Breakable"] = {
300941,
},
["What's in the Box?"] = {
300942,
},
["Ravished"] = {
300947,
},
["Heart of Azeroth Slot Unlock"] = {
300949,
},
["[DNT] Credit - Step 5 Complete"] = {
300951,
},
["Caustic"] = {
300954,
},
["Rusty"] = {
300955,
},
["Chase Off"] = {
300956,
},
["[DNT] Faceless Whisper"] = {
300958,
},
["[DNT] Conversation - Faceless Boss Defeated"] = {
300959,
},
["[DNT] Void Base"] = {
300964,
},
["Ingenious Mana Battery"] = {
300970,
300971,
300989,
307216,
},
["Seething Blood"] = {
300976,
},
["Not Ready For Quest Credit"] = {
300977,
300981,
},
["[DNT] Emerald Dragonscale"] = {
300979,
},
["[DNT] Hold Barrel"] = {
300988,
322471,
370110,
370798,
},
["[DNT] Ping - Lift Taken"] = {
300995,
},
["Rage of Azshara"] = {
300997,
},
["Spark Shock"] = {
301002,
301004,
301005,
},
["Dark Ichor"] = {
323461,
},
["Judgment of Mecahgon"] = {
301017,
},
["OOX-35/MG"] = {
302102,
302148,
},
["Judgment Ping"] = {
301059,
301071,
},
["Ping Watcher"] = {
301060,
},
["[DNT] Hold Barrel Run"] = {
301066,
},
["[DNT] Credit - Scenario Complete"] = {
301070,
304268,
316230,
},
["Teleport: Chamber of the Heart"] = {
301072,
},
["Judgement of Mechagon"] = {
301074,
},
["[DNT] Summon Interrogator's Whisper"] = {
301077,
},
["Collect Loot"] = {
301080,
301086,
301090,
},
["Update Phases - Black Winged Shadow"] = {
301082,
},
["Hot-Spring Gulper Fishing"] = {
301092,
},
["Entering Catacombs"] = {
301097,
314429,
},
["Ping Companion"] = {
301103,
301235,
},
["[DNT] Summon Hozen Totem"] = {
301105,
302813,
},
["Charged Roll"] = {
301119,
},
["Black Bite"] = {
301121,
},
["Void Bubble"] = {
1234321,
1256022,
1256043,
},
["Preparing Gryphon"] = {
301139,
},
["Follower: Captain"] = {
301140,
},
["Cheat Death - test spell DNT"] = {
301144,
},
["Scold"] = {
301160,
},
["Imbalanced"] = {
301163,
301164,
},
["Gryphon Ride Complete (DNT)"] = {
301165,
},
["Repeat Performance"] = {
301244,
303126,
304409,
},
["Power Lines"] = {
301171,
301172,
301173,
},
["Robot Death"] = {
301181,
},
["Cosmetic - Sleep Zzz - Back Sleeper"] = {
301182,
},
["Cosmetic Crash"] = {
301183,
},
["Examine Wounds"] = {
301186,
},
["Console"] = {
301188,
1232540,
},
["Play Scene - Waterfall Ship"] = {
301198,
303129,
},
["Scott Test Vehicle Record"] = {
301201,
},
["Nibble"] = {
301234,
332656,
335863,
340631,
346861,
466308,
},
["Fill"] = {
301276,
301277,
301997,
301998,
302000,
},
["Abyssal Healing Potion"] = {
301310,
301311,
},
["[DNT] Timer Aura"] = {
301334,
395459,
395627,
395628,
395629,
436082,
},
["[DNT] Event Complete"] = {
301339,
},
["Seabreeze Saddle Blanket"] = {
301403,
},
["Seabreaze Saddle Blanket"] = {
301378,
},
["[DNT] All Waves Complete"] = {
301390,
},
["[DNT] Wave Counter"] = {
301391,
301464,
},
["Dredged Leather Bladder"] = {
301405,
},
["Decree: Repeat Performance"] = {
301408,
},
["Top Gears"] = {
301418,
301473,
},
["Controlled Burst"] = {
301424,
301425,
305787,
},
["Tussel Tonks Boss Aggro Conversation"] = {
301429,
},
["Summon Water Wall"] = {
301432,
},
["Temporary Force Field"] = {
301434,
301561,
},
["Track Nathanos"] = {
301463,
301720,
301746,
301747,
},
["Jelly Aggression"] = {
301465,
},
["Cosmetic - Hold Toolbox"] = {
301466,
},
["To Nazjatar! [DNT]"] = {
301467,
301468,
301469,
301470,
},
["Kill Credit - Ritual Incremented"] = {
301471,
},
["Exiting Catacombs"] = {
301472,
},
["Empowered Water"] = {
301474,
301481,
},
["Disable Water"] = {
301475,
301482,
301763,
},
["Channel Energy"] = {
301476,
301478,
301749,
301752,
1293867,
1303967,
},
["Piercing Barb"] = {
322736,
379986,
},
["Free Energy Cell"] = {
301479,
},
["Revival Vehicle Record"] = {
301480,
},
["Ritual Complete - Trigger Attack (DNT)"] = {
301485,
},
["Poultry Eyez"] = {
301487,
},
["Ferocity Circuit"] = {
301490,
},
["Storm Channeling"] = {
301493,
},
["Crushing Axe"] = {
301496,
301498,
301533,
456655,
456656,
456658,
},
["Inside of the Arena"] = {
301501,
},
["Attaching Pressure Relief Valve"] = {
301505,
301555,
301566,
},
["[DNT] Tier 1 Chest"] = {
301507,
},
["[DNT] Tier 2 Chest"] = {
301508,
},
["[DNT] Tier 7 Chest"] = {
301509,
},
["[DNT] Tier 6 Chest"] = {
301510,
},
["[DNT] Tier 5 Chest"] = {
301511,
},
["[DNT] Tier 4 Chest"] = {
301512,
},
["[DNT] Tier 3 Chest"] = {
301513,
},
["Out of Bounds Tester"] = {
301514,
301515,
},
["Massive Energy Spike"] = {
301518,
},
["Empowered Fire"] = {
301519,
301563,
},
["Disable Fire"] = {
301520,
301568,
},
["Claim Charged Scale"] = {
301654,
},
["Empower Dormant Scale"] = {
301527,
},
["Cancel Empower Dormant Scale"] = {
301529,
},
["Superconductive"] = {
301531,
},
["Free Captives"] = {
301534,
301538,
301539,
301540,
301541,
},
["Empowered Earth"] = {
301546,
301571,
},
["Disable Earth"] = {
301547,
301573,
},
["[DNT] Participation Credit"] = {
301551,
308295,
312842,
313000,
313004,
313027,
313150,
313510,
313544,
313596,
314011,
314098,
314189,
315620,
317379,
},
["Relieving Pressure"] = {
301552,
301556,
301569,
},
["Flight Master: Kelya Moonfall"] = {
301553,
},
["Anodized Deflection"] = {
301554,
},
["Cosmetic - Smoking"] = {
301560,
301565,
301567,
},
["Push the Big Red Button"] = {
301572,
},
["Dismiss Shandris"] = {
301577,
},
["Spiritual Healing Potion"] = {
301578,
},
["Clear Nearby Pools"] = {
301582,
},
["Targeted Laceration"] = {
301583,
},
["The Doppel Gate"] = {
301584,
301593,
},
["Azshara Taunt 01"] = {
301585,
},
["Toxic Wave Precast Yell"] = {
301586,
},
["Carry Naga Books"] = {
301588,
},
["Machine Trap - Player (Reverse Cast)"] = {
301594,
},
["Statue (DNT)"] = {
301614,
},
["Bar Patron"] = {
301615,
},
["Propagating"] = {
301616,
},
["Cancel: Propagating"] = {
301617,
},
["Azshara Taunt 02"] = {
301618,
},
["[DNT] Mug Offhand"] = {
301619,
},
["Summon The Doppel Gang"] = {
301620,
},
["Discard Robo-Waste"] = {
301623,
301872,
},
["Elemental Eruption"] = {
301625,
},
["Relic of the Black Empire"] = {
301699,
},
["[DNT] Flower Patch + Sunshaft"] = {
301630,
},
["[DNT] Flower Patch"] = {
301635,
},
["Increment World State"] = {
301636,
348834,
348835,
},
["Doppel Ganger Death"] = {
301637,
},
["Quest Invis 6"] = {
301639,
},
["Chitterspine Corpse Pile"] = {
301640,
},
["Void Power"] = {
301643,
301644,
432225,
432226,
},
["Walton Conversation"] = {
301645,
},
["Contribute: Resource Value (40%)"] = {
301646,
},
["Contribute: Resource Value (16%)"] = {
301649,
},
["Contribute: Resource Value (80%)"] = {
301650,
},
["Contribute: Resource Value (6%)"] = {
301652,
},
["Forlorn Fate"] = {
301653,
301665,
},
["[DNT] Scale of the Blue Aspect"] = {
301655,
},
["Soul Tether"] = {
301944,
1242867,
1242882,
1242883,
1242900,
1245948,
1245978,
},
["Charge to Dest"] = {
301664,
},
["Nature Burst"] = {
301666,
301668,
},
["Kalecgos' Teleport"] = {
301669,
},
["PTR ONLY Set 8.1.5 Loyalist Choice [DNT]"] = {
301672,
},
["PTR ONLY Set 8.1.5 Non-Loyalist Choice [DNT]"] = {
301673,
},
["[DNT] Ellen Shadow State"] = {
301675,
},
["Kill Credit: Doppel Gate Event"] = {
301678,
},
["Rapid Fire Dummy"] = {
301682,
},
["Spiritual Mana Potion"] = {
301683,
},
["Soul Chains"] = {
301710,
342153,
353531,
353532,
354081,
354082,
},
["Health Monitor"] = {
301685,
474287,
},
["Drill Rig Tutorial: Send Event"] = {
301688,
},
["Farstrider Volley"] = {
301690,
301694,
301721,
},
["Eye of the Farstriders"] = {
301693,
},
["PH Nazjatar Upgrade"] = {
301695,
301696,
301697,
301698,
301700,
301702,
301703,
301704,
301705,
301706,
},
["Enhance Item"] = {
301701,
301772,
},
["Empower Item"] = {
301708,
},
["Arcane Memory"] = {
301713,
},
["Kill Credit: Threat List"] = {
301718,
302154,
344116,
344119,
344201,
344319,
},
["Farstrider Barrage"] = {
301723,
},
["Memory of the Pact"] = {
301727,
314461,
},
["[DNT] Tankard Main Hand"] = {
301728,
},
["Baine Gossip Update"] = {
301731,
},
["Pneumatic Crush"] = {
301734,
},
["Benthic Arcanocrystal - Activate"] = {
301736,
301761,
305204,
},
["Benthic Arcanocrystal - Deactivate"] = {
301738,
301762,
},
["Benthic Arcanocrystal"] = {
301739,
301758,
},
["Full of Waste"] = {
301740,
},
["Fixate on Tess"] = {
301750,
},
["Drop Waste"] = {
301751,
},
["Pyroclasmic Arcanocrystal"] = {
301765,
301900,
},
["Pyroclasmic Arcanocrystal - Activate"] = {
301766,
301898,
305205,
},
["Pyroclasmic Arcanocrystal - Deactivate"] = {
301767,
301899,
},
["Dark Torment"] = {
301769,
},
["Track Tess"] = {
301775,
},
["Play Scene - Seeing the Army"] = {
301776,
302567,
},
["Empty - Base"] = {
301777,
},
["Construction - Gears Visual - Reclamation Rig"] = {
301782,
},
["Summon Human Warrior"] = {
301783,
},
["Has Contributed to Reclamation Rig"] = {
301784,
},
["AOE Kill Credit: Reclamation Rig"] = {
301785,
},
["Ping Alliance to Capture Horde (DNT)"] = {
301787,
},
["Holographic Visual"] = {
301789,
301806,
},
["Lithic Arcanocrystal"] = {
301791,
301859,
},
["[DNT] Check for Toy"] = {
301792,
},
["Lithic Arcanocrystal - Activate"] = {
301793,
301896,
305207,
},
["Lithic Arcanocrystal - Deactivate"] = {
301794,
301897,
},
["Summon Fighter"] = {
301796,
},
["Summon Night Elf Warrior"] = {
301797,
},
["Quest Boss Hunter Killer - Add Players to Threat List"] = {
301811,
301812,
301813,
},
["Summon Cosmetic"] = {
301814,
},
["Sludge Belch"] = {
332723,
332725,
332735,
332747,
},
["Void Dance"] = {
301819,
301847,
},
["Contribute: Resource Value (60%)"] = {
301824,
},
["Silivaz's Touch"] = {
301825,
},
["Spam Get 'Em!"] = {
301827,
},
["Pashmar's Touch"] = {
301829,
},
["Fed Up"] = {
301831,
},
["Fanatical Zeal"] = {
314383,
},
["Piston Punch"] = {
301844,
451128,
456611,
},
["Summon Norbit"] = {
301845,
301848,
302310,
},
["Mind Lost Remove Interactibility"] = {
301846,
},
["Summoned Nuke Bot - Abandon Vehicle"] = {
301852,
},
["Pirate Bot Hop"] = {
301860,
},
["Army Gather"] = {
301863,
},
["Aqua Jog"] = {
301865,
},
["Mega Sap"] = {
301866,
},
["Find Player"] = {
301868,
},
["Gramophone: Gnomeregan"] = {
301873,
},
["Music Choice: No Music"] = {
301874,
},
["Music Choice: Gnomeregan"] = {
301878,
},
["Run away!"] = {
301902,
},
["Projection State"] = {
301904,
302327,
},
["Teleport to Capper Boss"] = {
301905,
},
["[DNT] Loot Cooldown"] = {
301906,
},
["Azshara Taunt 03"] = {
301909,
},
["Azshara Taunt 04"] = {
301910,
},
["Already Completed"] = {
301926,
},
["Accept \"The Laboratory of Mardivas\""] = {
301927,
},
["Summon Okani"] = {
301934,
302607,
},
["Ready to Toast"] = {
301939,
},
["Manapoof Link: Stratholme"] = {
301941,
},
["Already Locked In"] = {
301942,
},
["[DNT] Honey Smash"] = {
301943,
},
["Toast the Resistance"] = {
301945,
},
["Twilight Firestorm"] = {
302090,
302099,
},
["Cosmetic - BarPatronStand and Drink Breakable (Gnome Mug)"] = {
301953,
},
["[DNT] Credit - Eastern Marker Examined"] = {
301955,
},
["[DNT] Credit - Western Marker Examined"] = {
301956,
},
["[DNT] Credit - Southern Marker Examined"] = {
301957,
},
["[DNT] Credit - Accord Formed"] = {
301958,
},
["Play Azshara Cutscene"] = {
301959,
},
["Cosmetic - SitChairLow and Drink Breakable (Gnome Mug)"] = {
301960,
},
["[DNT] Conversation - Amathet RP"] = {
301962,
},
["[DNT] Conversation - Aqir RP"] = {
301964,
},
["[DNT] Conversation - N'Zoth RP"] = {
301965,
},
["[DNT] Conversation - Accord RP"] = {
301966,
},
["[DNT] Credit - Threat Complete"] = {
301970,
},
["[DNT] Launch Amathet Threat"] = {
301971,
},
["Summon Keeper"] = {
301974,
301976,
302619,
302640,
},
["Summon Oculeth"] = {
301978,
301983,
},
["Teleport to Chamber of Heart"] = {
301979,
315926,
},
["Abandon Quest - \"They Made Their Choice\""] = {
301980,
},
["Tidestone Cleanup"] = {
302002,
},
["Dredged Leather"] = {
302007,
302011,
},
["Skinning Technique: Dredged Leather (Rank 1)"] = {
302008,
},
["Skinning Technique: Dredged Leather (Rank 2)"] = {
302012,
},
["Skinning Technique: Dredged Leather (Rank 3)"] = {
302013,
},
["Cragscale"] = {
302014,
302016,
},
["Attempting to Rebuild"] = {
302017,
302018,
},
["Dismantled"] = {
302019,
313781,
},
["Talk to Janius"] = {
302020,
},
["Neri by wreckage"] = {
302024,
},
["Overwhelmed by Whispers"] = {
302026,
},
["Queen's Favor"] = {
302029,
},
["Queen's Disgust"] = {
304757,
304758,
304759,
304760,
304761,
304762,
304763,
304766,
304768,
304770,
304771,
},
["Stand Alone Correct"] = {
302041,
},
["Form Ranks Correct"] = {
302042,
},
["Deferred Sentence Correct"] = {
302043,
},
["Obey or Suffer Correct"] = {
302044,
},
["Repeat Performance Correct"] = {
302045,
},
["Echodivision"] = {
302046,
302051,
302085,
},
["Queen's Displeasure"] = {
302047,
},
["[DNT] Ping - \"To Ramkahen\" Started"] = {
302050,
},
["Queen's Court Achievement Check"] = {
302054,
},
["Play RTC: Magni, Wrathion"] = {
302057,
302058,
},
["Sparkbolt Volley"] = {
302088,
},
["Notorious Combatant's Bounty"] = {
302061,
302062,
302063,
302064,
302065,
},
["Notorious Challenger's Bounty"] = {
302066,
302067,
302068,
302069,
302070,
},
["Notorious Duelist's Bounty"] = {
302071,
302072,
302073,
302074,
302075,
},
["Notorious Rival's Bounty"] = {
302076,
302077,
302078,
302079,
302080,
},
["Notorious Elite Bounty"] = {
302081,
},
["Channel Ley Line"] = {
302084,
302091,
302095,
},
["Ping: Run to Oglethorpe"] = {
302086,
},
["Ping: Explode"] = {
302092,
},
["Ping: Guardian"] = {
302093,
},
["Ping: Battle Pet"] = {
302094,
},
["Wandering Phantasm Cosmetic"] = {
302097,
},
["Paladin Spawn Cosmetic"] = {
302101,
},
["Neri Kelpberry"] = {
302108,
},
["[DNT] Teleport"] = {
302109,
302113,
302114,
302899,
304807,
311598,
314190,
314216,
314632,
314645,
314670,
318317,
319583,
319614,
320150,
321238,
321474,
326225,
329983,
335331,
339548,
339762,
342209,
347261,
347271,
351476,
352497,
353526,
353607,
353608,
353610,
353662,
358839,
359404,
359405,
359406,
360057,
360276,
360306,
360307,
365582,
366210,
372609,
376189,
376277,
385463,
404622,
406972,
406997,
422412,
425834,
430100,
430107,
430136,
430515,
431746,
433976,
438352,
441512,
457309,
466098,
466122,
466129,
466134,
466140,
466161,
468218,
469739,
469741,
469885,
469887,
471189,
473787,
1226497,
1227795,
1227911,
1238221,
1239272,
1239408,
1239464,
1239466,
1239467,
1239468,
1239469,
1239470,
1239471,
1239472,
1239529,
1239858,
1239943,
1239945,
1239946,
1239951,
1239959,
1240057,
1240372,
1240861,
1240866,
1243957,
1257710,
1265791,
1266224,
1269327,
1270725,
1271531,
1271532,
1271533,
1272461,
1272466,
1273130,
1273149,
1279625,
1281347,
1285817,
1286096,
1286153,
1286179,
1286261,
1286410,
1286419,
1286547,
1286588,
1286999,
1287054,
1287303,
1287345,
1289907,
1293600,
1294918,
1295255,
1318852,
1319068,
1319275,
},
["Beneath the HK-8 Aerial Oppression Unit"] = {
302111,
},
["Music Choice: TBD"] = {
302115,
302116,
302118,
302120,
302122,
},
["Ol' Big Tusk Charge"] = {
302117,
302121,
302124,
302126,
},
["Music Choice: Full Playlist"] = {
302123,
},
["Vinyl: Gnomeregan Forever"] = {
302127,
},
["Blackmane Cosmetic State"] = {
302129,
},
["Cosmetic - Tideskorn Squid Head"] = {
302130,
},
["Trap Close State"] = {
302132,
},
["Vinyl: Mimiron's Brainstorm"] = {
302133,
},
["Vinyl: Battle of Gnomeregan"] = {
302134,
},
["Vinyl: Depths of Ulduar"] = {
302136,
},
["Vinyl: Triumph of Gnomeregan"] = {
302137,
},
["Trap Open State"] = {
302138,
302142,
302151,
302152,
},
["Blackmane Supercharged Cosmetic State"] = {
302149,
},
["Washed Out"] = {
302155,
302156,
},
["Snail Madness!"] = {
302163,
302168,
302174,
},
["Neri Slave Pod"] = {
302164,
},
["[DNT] Halls of Origination Image"] = {
302172,
},
["Strange Slime"] = {
302179,
},
["Scrap Bomb"] = {
302183,
302195,
302199,
1286942,
},
["[DNT] Mogu'shan Vaults Image"] = {
302184,
},
["To Fly"] = {
302186,
},
["Highborne Compendium of Mystical Bulwark"] = {
302190,
},
["Inserting Giblets"] = {
302194,
},
["Cosmetic - Dance Aura"] = {
302212,
},
["Energized Shell"] = {
302213,
},
["Daphne Funkybeats: Play Music"] = {
302214,
},
["OOX-Bomber/MG - Player (Reverse Cast)"] = {
302218,
},
["Summon Norbit Spell U.I."] = {
302220,
},
["Wonder Grow"] = {
302222,
328015,
328016,
},
["Sapping Roots"] = {
302251,
},
["Summon First Arcanist Thalyssra"] = {
302228,
},
["Dismiss Thalyssra"] = {
302229,
},
["PTR ONLY Template Character War Campaign fixup [DNT]"] = {
302231,
},
["Cancel: Rope Beam"] = {
302233,
},
["Investigating the Rumors"] = {
302238,
302239,
},
["Finding a Key"] = {
302245,
302246,
},
["Tracking the Worldvein"] = {
302247,
},
["Rift of Madness"] = {
302255,
},
["Fallen Servants: Oblivion Elemental"] = {
302259,
},
["Knowledge of the Vision Delver"] = {
302260,
},
["Knowledge of the Vision Delver: +10% Cleansed Mementos"] = {
302261,
},
["Neri Pocket"] = {
302264,
},
["Poen Pocket"] = {
302265,
},
["Queen's Gift"] = {
302268,
},
["Queen's Fury"] = {
302284,
440188,
},
["Spinesnap"] = {
302288,
},
["Usha Eyegouge Conversation"] = {
302290,
},
["Norbit: Leaving Area Warning"] = {
302292,
},
["Slicing Claw"] = {
302295,
388745,
464825,
},
["Grumbol Grimhammer Conversation"] = {
302296,
},
["Cosmetic - SitGround and Drink Breakable (Gnome Mug)"] = {
302298,
},
["20% Wrapper - Exit Norbit"] = {
302306,
},
["Remote Guidance Device"] = {
302311,
},
["Kill Credit: Kalecgos Met"] = {
302313,
},
["Receive Warrior Gear"] = {
302316,
},
["[UNUSED]Controlling"] = {
302320,
},
["[UNUSED]Enter Mine-Bot Vehicle [DNT]"] = {
302321,
},
["Essence Absorb"] = {
302326,
},
["[UNUSED]Remove Mine"] = {
302328,
},
["The Restless Cabal [DNT]"] = {
302334,
},
["Moving Mine-Bot 5000 Knockback Effect [DNT]"] = {
302345,
},
["Deep Sea Shell"] = {
302350,
302568,
},
["[UNUSED]Tampering Deterrent Field"] = {
302351,
},
["Pedal to the Metal VO Dummy"] = {
302353,
},
["Burnout VO Dummy"] = {
302354,
302600,
},
["Focusing Life Anima"] = {
302372,
308598,
343803,
343804,
343805,
343806,
343807,
343808,
343809,
343810,
343811,
343812,
343813,
343814,
343815,
},
["Purged by Madness"] = {
302373,
},
["Azeroth Mini: Izira Gearsworn"] = {
302389,
302506,
},
["Azeroith Mini Base"] = {
302391,
},
["Azeroth Mini - Scan for Fight"] = {
302392,
},
["Azeroth Mini - Let's Fight"] = {
302393,
},
["Cosmetic - ChannelCastOmni Breakable (Priest - Void)"] = {
302397,
},
["Cosmetic - ChannelCastOmni Breakable (Druid - Nature)"] = {
302400,
},
["Azeroth Mini Explosion"] = {
302401,
303143,
},
["Cosmetic - Using Wrench Breakable"] = {
302403,
1282575,
},
["Azeroth Mini: Bondo Bigblock"] = {
302404,
302511,
},
["Azeroth Mini: Wrenchbot"] = {
302405,
303145,
},
["Eyeless Sight"] = {
302406,
},
["Azeroth Mini: Roadtrogg"] = {
302407,
302551,
},
["Azeroth Mini Display Base: Mechagon"] = {
302408,
},
["Roadtrogg's Outfit (Mini)"] = {
302409,
},
["Arcane Image"] = {
401648,
1228033,
1228034,
},
["Energy Controller"] = {
302413,
312019,
312498,
381759,
382827,
385423,
390784,
391094,
401897,
439749,
443357,
464555,
},
["Azeroth Mini: Overspark"] = {
302416,
302557,
},
["Void Sight"] = {
1220978,
1221016,
1231432,
1233380,
},
["Azeroth Mini: Gazlowe"] = {
302422,
302518,
},
["Azeroth Mini: HK-8"] = {
302423,
302559,
},
["Azeroth Mini: King Mechagon"] = {
302424,
302572,
},
["Azeroth Mini: Erazmin"] = {
302425,
302519,
},
["Azeroth Mini: Cork Stuttguard"] = {
302426,
302574,
},
["Hunter Killer Cannon (mini)"] = {
302427,
},
["Can Heal Ebonhorn"] = {
302430,
},
["Power Level"] = {
302432,
302433,
302434,
302435,
302436,
302437,
302438,
302439,
302440,
302441,
302442,
302443,
302573,
},
["Azeroth Mini: Cogstar"] = {
302444,
302582,
},
["Ice Path"] = {
302452,
302453,
302522,
},
["[DNT] Summon Eye Spy Whisper"] = {
302458,
},
["[DNT] Pheromone Trail"] = {
302462,
},
["Azeroth Mini - Instant Kill"] = {
302464,
},
["Rummaging"] = {
302471,
307070,
327844,
331337,
384145,
391032,
391034,
396582,
397613,
428111,
430471,
432272,
444380,
460176,
464741,
468263,
469257,
1220866,
1234109,
1235128,
1243143,
1243147,
1243150,
1243817,
1286603,
},
["Phantom Laceration"] = {
302474,
},
["Ghastly Bite"] = {
302475,
},
["Quasi-Faceted Scanner"] = {
302485,
305256,
},
["Summon Civilian"] = {
302479,
},
["Activate Ward - CustomSpell01"] = {
302482,
},
["Activate Ward - CustomSpell02"] = {
302484,
},
["Summon Hand"] = {
302486,
},
["Arcane Respite"] = {
302490,
},
["Daphne Funkybeats: DJ Ear Piece"] = {
302495,
},
["Aqueous Reliquary"] = {
302496,
304540,
304541,
304542,
304543,
304544,
304609,
304615,
304616,
304651,
304652,
304653,
304654,
304655,
304656,
304657,
304658,
304659,
},
["Burgeoning Battlefield Furor"] = {
302499,
},
["Azeroth Mini: Naeno Megacrash"] = {
302505,
302576,
},
["Final Sting"] = {
302507,
441485,
441489,
443487,
450697,
},
["Trogg Defeated Conversation"] = {
302510,
},
["Gunker Defeated Conversation"] = {
302514,
},
["Exposed Body"] = {
302515,
},
["Junker Gang Defeated Conversation"] = {
302516,
},
["HK enroute to the Heaps Conversation"] = {
302520,
},
["HK enroute to Bondo's Yard"] = {
302526,
},
["HK enroute to Scrapbone Den"] = {
302527,
},
["Drop Dredged Canister"] = {
302528,
},
["Weighed Down"] = {
302529,
304547,
304586,
},
["HK enroute to Junkwatt Depot"] = {
302532,
},
["Dredged Canister"] = {
302533,
},
["Animate Sludge"] = {
302535,
302649,
312787,
},
["Raging Tides"] = {
302538,
302539,
302542,
},
["Players Enter Bondo's Yard"] = {
302544,
},
["Javelin of Suramar (DNT)"] = {
302545,
302548,
},
["Cracked Sea Floor"] = {
302546,
},
["Zone Intro RP"] = {
302549,
},
["Players Enter Scrapbone Den"] = {
302553,
},
["Trogg King Yells at Players"] = {
302554,
},
["HK Warning"] = {
302556,
},
["Fae Boss 01 - Visibility and Conversation"] = {
302566,
},
["Naga Channel"] = {
302569,
472459,
},
["Animating"] = {
302570,
302650,
312785,
},
["Flag Azeroth Mini: Junkbrat"] = {
302575,
},
["Spine Molt"] = {
302578,
},
["Players Enter The Heaps"] = {
302581,
},
["Azeroth Mini: Blastatron"] = {
302584,
302586,
},
["[DNT] Teleport - Mogu'shan Palace"] = {
302590,
},
["Void Slam"] = {
1269079,
},
["Vehicle Exit"] = {
302598,
},
["Front Line Fortitude"] = {
302599,
},
["Hand of Neptulon"] = {
302602,
},
["Play Scene - Meeting Azshara"] = {
302609,
304957,
},
["test knockback"] = {
302613,
},
["Neri Kelpberry Short"] = {
302615,
},
["Azeroith Mini Arrow"] = {
302616,
},
["Shared Aura"] = {
302625,
302627,
302628,
302629,
302630,
302631,
302632,
},
["Neri Flavor 01"] = {
302626,
},
["Neri Flavor 08"] = {
302634,
},
["Naga Centaur Lieutenant Present"] = {
302638,
},
["Poen Pocket Trigger"] = {
302641,
},
["Gift of the Tides"] = {
302642,
},
["Azeroth Mini Display Base: Nazjatar"] = {
302643,
302644,
},
["Kypari Corruption"] = {
302647,
302741,
},
["Azeroth Mini: X- Lady Silazsi"] = {
302652,
},
["Azeroth Mini: X- Turg"] = {
302653,
},
["Finished Ralia's Ritual Aura (DNT)"] = {
302654,
},
["Azeroth Mini: X- Ulmath"] = {
302655,
},
["Cosmetic Unlock"] = {
302658,
},
["Neri POI Gate"] = {
302660,
},
["Neri Chitterspine"] = {
302661,
},
["Vim POI Gate"] = {
302663,
},
["Vim POI Tidestone"] = {
302665,
},
["Neri Kelp grass, full"] = {
302666,
},
["Neri Kelp grass, short"] = {
302667,
},
["Neri Snapdragon"] = {
302672,
},
["[DNT] Statue Visual"] = {
302673,
306901,
},
["Hydraxis"] = {
302675,
},
["Vim POI Zin-Azshari"] = {
302678,
},
["Neri POI Zin-Azshari"] = {
302679,
},
["Summon Wind (DNT)"] = {
302683,
},
["Neri - Break Eggs"] = {
302684,
},
["Anti-Gravity Pack[DNT]"] = {
302685,
},
["Wait"] = {
302686,
333028,
1290160,
},
["Poen POI Nar'anan"] = {
302688,
},
["[DNT] Puzzle Solved"] = {
302705,
},
["Neri Flavor 02"] = {
302715,
},
["Neri Flavor 03"] = {
302716,
},
["Neri Flavor 04"] = {
302717,
},
["Neri Flavor 05"] = {
302719,
},
["Neri Flavor 06"] = {
302720,
},
["Brewfest Chowdown Trophy"] = {
302723,
302750,
},
["[DNT] Summon Collision"] = {
302725,
},
["Return to Hydraxis"] = {
302726,
},
["Neri Flavor 07"] = {
302727,
},
["Neri Flavor 09"] = {
302728,
},
["Neri Flavor 10"] = {
302729,
},
["Brewfest Chowdown Champion"] = {
302730,
},
["Poen Flavor 01"] = {
302737,
},
["Poen Flavor 02"] = {
302738,
},
["Poen Flavor 03"] = {
302739,
},
["Poen Flavor 04"] = {
302740,
},
["Poen Flavor 05"] = {
302742,
},
["Poen Flavor 06"] = {
302743,
},
["Poen Flavor 07"] = {
302744,
},
["Poen Flavor 08"] = {
302745,
},
["Poen Flavor 09"] = {
302746,
},
["Poen Flavor 10"] = {
302747,
},
["Motobrain Spider Explosion"] = {
302748,
},
["Poen Eel Meat"] = {
302749,
},
["Poen Shells"] = {
302751,
},
["Poen Water"] = {
302752,
},
["Poen Collar"] = {
302753,
},
["Poen Ray Eggs"] = {
302754,
},
["Poen Ray Meat"] = {
302755,
},
["Aura - Ground/Swim Interrupt"] = {
302756,
313057,
},
["Poen Scrolls"] = {
302757,
},
["Brewfest Chowdown Glory"] = {
302758,
302759,
304930,
},
["Leviathan Chomp"] = {
302763,
},
["Anti-Gravity Backpack - Reverse Cast Ride [DNT]"] = {
302765,
},
["Carrying Helpless Critter"] = {
302766,
302787,
},
["Stand Alone Change Duration"] = {
302767,
},
["Defying Gravity"] = {
302771,
1239219,
},
["Luminous Algae"] = {
302775,
},
["[UNUSED]Remove Mine Success Visual [DNT]"] = {
302777,
},
["Empowered Rippling Wave"] = {
302779,
},
["Form Ranks Change Duration"] = {
302781,
},
["Deferred Sentence Change Duration"] = {
302782,
},
["Obey or Suffer Change Duration"] = {
302783,
},
["Repeat Performance Change Duration"] = {
302784,
},
["[DNT] Long Walk"] = {
302786,
302788,
302789,
},
["Swift Spectral Fathom Ray"] = {
302794,
},
["Swift Spectral Magnetocraft"] = {
302795,
},
["Swift Spectral Armored Gryphon"] = {
302796,
},
["Swift Spectral Pterrordax"] = {
302797,
},
["Gossip Cooldown [DNT]"] = {
302801,
},
["[DNT] Bee On Wall"] = {
302802,
},
["Drop Helpless Critter"] = {
302803,
},
["[DNT] Bee On Wall 02"] = {
302804,
},
["[DNT] Bee On Wall 03"] = {
302805,
},
["Event Hozen Defeated"] = {
302806,
},
["8.2 Junkyard Dungeon - Sludge Boss - Achievement Critter - 01 Cosmetics"] = {
302817,
},
["Vim  Flavor 01"] = {
302821,
},
["Vim  Flavor 02"] = {
302822,
},
["Vim  Flavor 03"] = {
302823,
},
["Vim  Flavor 04"] = {
302824,
},
["Vim  Flavor 05"] = {
302825,
},
["Vim  Flavor 06"] = {
302826,
},
["Vim  Flavor 07"] = {
302827,
},
["Vim  Flavor 08"] = {
302828,
},
["Vim  Flavor 09"] = {
302829,
},
["Vim  Flavor 10"] = {
302830,
},
["Vim  Quest Blow"] = {
302831,
},
["Vim  Quest Romp"] = {
302832,
},
["Vim  Quest Hydra"] = {
302833,
},
["Vim  Quest Reveal"] = {
302834,
},
["Intruder!"] = {
302835,
336498,
},
["[DNT] Fade Out + Trigger Teleport"] = {
302838,
},
["[DNT] Fade Out"] = {
302839,
312216,
312220,
314007,
388775,
431768,
},
["Many Painful Stings"] = {
302842,
},
["Visual Holo Sphere"] = {
302845,
},
["Generate Threat"] = {
302846,
},
["Biolectric Digestion"] = {
302852,
302857,
302862,
},
["Taoshi is Near"] = {
302854,
},
["First Pedestal Ping (DNT)"] = {
302871,
},
["Second Pedestal Ping (DNT)"] = {
302872,
},
["Third Pedestal Ping (DNT)"] = {
302873,
},
["Fourth Pedestal Ping (DNT)"] = {
302874,
},
["Ralia Ping (DNT)"] = {
302875,
},
["Encounter Completion Check"] = {
302876,
},
["Initial Aura"] = {
302877,
},
["Inexhaustible Shield"] = {
302879,
302898,
},
["Teleport: Floor J"] = {
302881,
},
["Skinning Technique: Cragscale (Rank 1)"] = {
302886,
},
["Skinning Technique: Cragscale (Rank 2)"] = {
302887,
},
["Skinning Technique: Cragscale (Rank 3)"] = {
302888,
},
["[DNT] Trigger Wall Spears"] = {
302889,
},
["Essence Funnel"] = {
1255417,
},
["Azeroth Mini: Sapphronetta"] = {
302891,
302894,
},
["Annoying"] = {
302893,
326756,
457425,
},
["Energize Log"] = {
302897,
},
["[DNT] Summon Bee"] = {
1271106,
1271336,
1275660,
},
["[DNT] Trigger Fade + Execute Teleport Delay"] = {
302902,
},
["[DNT] Arrival Ping"] = {
302903,
},
["Vantus Rune: Queen Azshara"] = {
302913,
302914,
},
["Reality Shift"] = {
302916,
302952,
302953,
302957,
302961,
302962,
302984,
302985,
},
["Spear Trap"] = {
302919,
303743,
303744,
1249670,
1253933,
1278795,
1293592,
1295880,
1295881,
},
["Lady Prescilla Ashvane"] = {
302920,
},
["Siphon"] = {
302921,
},
["Azerite-Overcharged"] = {
302922,
},
["[DNT] Zoratroid Death"] = {
302925,
},
["Stand Alone Mythic Area Trigger"] = {
302934,
},
["Egg on Your Face"] = {
302935,
},
["Form Ranks Mythic Area Trigger"] = {
302938,
},
["Repeat Performance Mythic Area Trigger"] = {
302941,
},
["Deferred Sentence Mythic Area Trigger"] = {
302942,
},
["Trap Prey"] = {
302943,
398782,
},
["Obey or Suffer Mythic Area Trigger"] = {
302944,
},
["BEES?!"] = {
302945,
},
["Vengeance of the Dead"] = {
302946,
},
["Upload: Resource Blueprints"] = {
302947,
},
["Conductive Slam"] = {
302948,
},
["Decree Placement Spell"] = {
302959,
},
["Azshara's Arrival"] = {
302974,
},
["Charged Cog Visual"] = {
302975,
},
["Ashvane's Ascension"] = {
302976,
},
["Create Loot"] = {
302978,
},
["Mind Slice"] = {
302979,
},
["Endless Tincture of Renewed Combat (DNT)"] = {
302996,
},
["Siren's Alchemist Stone (DNT)"] = {
302997,
},
["Sapphronetta Flivvers Action Figure"] = {
303000,
},
["Proc Effect"] = {
303001,
},
["Brewfest - Alliance - Tapping Of The Keg - Event Starting - SOUND"] = {
303004,
},
["Arcane Heart"] = {
303211,
},
["Loyal to the End"] = {
303250,
303365,
},
["Undulating Tides"] = {
303388,
},
["Brewfest - Alliance -InvasionEvent - EventStart - SOUND"] = {
303010,
},
["Brewfest - Alliance - InvasionEvent - EventEnd - SOUND"] = {
303013,
},
["Brewfest - Alliance - Tapping Of The Keg - CountDown Cheers - SOUND"] = {
303014,
},
["Brewfest - Alliance - Tapping Of The Keg - Final Cheer - SOUND"] = {
303015,
},
["Nazjatar Underwater Mount"] = {
303016,
},
["[DNT] Teleport: Thundetotem"] = {
303019,
},
["Placeholder [DNT]"] = {
303029,
303031,
303032,
},
["Edict of the Myrmidon - Controller (DNT)"] = {
303040,
},
["Edict of the Myrmidon"] = {
303041,
},
["Edict of the Sea Witch - Controller (DNT)"] = {
303042,
},
["Lower the Protective Barrier"] = {
303043,
305186,
},
["Edict of the Sea Witch"] = {
303044,
},
["Return to Protection"] = {
303047,
},
["Summon Cole (DNT)"] = {
303064,
},
["Summon Cole - Combat Training (DNT)"] = {
303065,
306397,
},
["Roped (DNT)"] = {
303067,
},
["Summon Rupert - Combat Training (DNT)"] = {
303068,
},
["Brewfest - Horde - Tapping Of The Keg - Event Starting - SOUND"] = {
303069,
},
["Brewfest - Horde - Tapping Of The Keg - Final Cheer - SOUND"] = {
303070,
},
["Brewfest - Horde - Tapping Of The Keg - CountDown Cheers - SOUND"] = {
303071,
},
["Brewfest - Horde - InvasionEvent - EventEnd - SOUND"] = {
303072,
},
["Brewfest - Horde -InvasionEvent - EventStart - SOUND"] = {
303073,
},
["Multiplier Dummy Aura (DNT)"] = {
303074,
},
["Crackling Orb Cosmetics"] = {
303079,
},
["Jump Behind (DNT)"] = {
312755,
312757,
},
["Cole Aura - Phase 1 (DNT)"] = {
303083,
},
["Contribute Energy Cells (1) - Launch Pad 1"] = {
303086,
},
["Contribute Energy Cells (1) - Launch Pad 2"] = {
303087,
},
["Contribute Energy Cells (1) - Launch Pad 3"] = {
303088,
},
["Contribute Energy Cells (1) - Launch Pad 4"] = {
303090,
},
["Contribute Energy Cells (1) - Launch Pad 5"] = {
303091,
},
["Contribute Energy Cells (1) - Launch Pad 6"] = {
303092,
},
["Contribute Energy Cells (1) - Launch Pad 7"] = {
303093,
},
["Scalar Beam"] = {
303097,
},
["Azeroth Mini - Response Combat Ping"] = {
303098,
},
["Azeroth Mini Cancel Arrow"] = {
303107,
},
["Cole Aura - Phase 2 (DNT)"] = {
303108,
},
["Cole Aura - Phase 3 (DNT)"] = {
303116,
},
["Combat Training Complete (DNT)"] = {
303120,
317091,
},
["Rope Training Complete (DNT)"] = {
303122,
},
["Cleansing Current"] = {
303125,
},
["Power Packs"] = {
303128,
},
["Azeroth Mini - Battle You - Lose"] = {
303130,
},
["Azeroth Mini - Battle You - Your Turn"] = {
303131,
},
["Exploding Pufferfish"] = {
305313,
305314,
305315,
305331,
},
["Azeroth Mini - Battle You - Fight Over"] = {
303136,
},
["Play Scene Meet Other Faction (Alliance)"] = {
303138,
},
["Azeroth Mini - Battle You - AOE SPECIAL Attack"] = {
303139,
},
["Azeroth Mini - Battle You - BEGIN - SPECIAL Attack"] = {
303140,
},
["Deep Slice"] = {
303158,
398780,
},
["Azeroth Mini - Overpsark Special"] = {
303159,
},
["Coral Shield"] = {
303160,
},
["Azeroth Mini: Pascal-K1N6"] = {
303163,
303170,
},
["Azeroth Mini - Squirrel"] = {
303164,
},
["Azeroth Mini: Beastbot"] = {
303171,
303173,
},
["Azeroth Mini - Cleanup"] = {
303174,
},
["Shock Link"] = {
303184,
304856,
305692,
305693,
},
["In Formation"] = {
303188,
},
["Abyssal Rage"] = {
303197,
303198,
455307,
},
["Widget Aura"] = {
303208,
},
["Omnipotence"] = {
303212,
},
["Ping Rupert (DNT)"] = {
303216,
},
["Spirit Slaving"] = {
303217,
303219,
},
["Queen's Command"] = {
303225,
303244,
399071,
399073,
},
["Fixate on Taoshi"] = {
303229,
},
["Hopeful Incantation"] = {
303230,
},
["Random Talk Trigger"] = {
303231,
},
["Remove Errant Actions"] = {
303235,
},
["Anti-Trespassing Field"] = {
303252,
},
["Tidelord's Fury"] = {
303260,
399069,
},
["Flag Flight Point - Alliance"] = {
303261,
},
["Summon: Death Warg"] = {
303263,
},
["Flag Flight Point - Horde"] = {
303271,
},
["Vision of Demise"] = {
303431,
},
["Fireball Purge"] = {
303281,
},
["Hunter's Quarry"] = {
303298,
},
["Cancel Anti-Trespassing Field"] = {
303307,
},
["Haircut"] = {
303309,
303323,
303435,
},
["Exiting Mission Area"] = {
303313,
},
["Exiting Mission Area Insta Kill"] = {
303314,
},
["Painting the Mechanocat"] = {
303315,
},
["Award Mementos"] = {
303317,
304950,
304994,
304995,
307687,
},
["Carrying Scrolls"] = {
303321,
},
["Pop!"] = {
1258150,
},
["Set Currency Amount"] = {
303329,
303331,
303336,
303337,
303340,
303341,
303354,
303394,
303395,
},
["Beehive"] = {
303330,
},
["8.2 Nazjatar - Week 1 - Horde - Eel Raid Boss - Spawn SOUND [DNT]"] = {
303335,
},
["[DNT] N'Zoth Whispers"] = {
303338,
303434,
304833,
},
["Dapper"] = {
338348,
373765,
},
["Azerite Volley"] = {
303351,
},
["Bioelectric Charge"] = {
303580,
},
["Treasure of the Seas"] = {
303355,
},
["Delirious Frenzy"] = {
303584,
},
["Flight Master's Whistle Upgrade: Nazjatar"] = {
303357,
},
["[DNT] Aviana Wind  Missile"] = {
303359,
},
["[DNT] Aviana Wind Missile"] = {
303360,
},
["Shivering Lance"] = {
371853,
371855,
371856,
371857,
371862,
376306,
},
["Spine Shot"] = {
303364,
1266090,
},
["Electrified Splash"] = {
303446,
},
["Unleashed Charge"] = {
303385,
303387,
},
["Call Fanged Guardian"] = {
303377,
},
["Tidal Conflux Camp Teleport"] = {
303383,
},
["8.2 Nazjatar - Week 1 - Horde - Eel Raid Boss - Despawn SOUND [DNT]"] = {
303393,
304863,
},
["Threat: Uldum"] = {
303402,
},
["Summon Frost Elemental"] = {
303405,
},
["Activate Power Meter - Stand"] = {
303407,
},
["Activate Power Meter - Hold"] = {
303410,
},
["Activate Power Meter - Decay"] = {
303411,
},
["Activate Power Meter - CustomSpell01"] = {
303413,
},
["Activate Power Meter - CustomSpell02"] = {
303414,
},
["Activate Power Meter - CustomSpell03"] = {
303415,
},
["Activate Power Meter - Open"] = {
303416,
},
["Activate Power Meter - Opened"] = {
303417,
},
["Activate Power Meter - Close"] = {
303418,
},
["Activate Power Meter - Closed"] = {
303419,
},
["Activate Power Meter - Birth"] = {
303420,
},
["Bret Test Item Create"] = {
303425,
},
["Ritual Complete - Burst (DNT)"] = {
303429,
},
["Mine-Bot 5000"] = {
303442,
},
["Guest of the Queen"] = {
303445,
},
["Make NPCs Neutral to Alliance ForceReact [DNT]"] = {
303452,
},
["Titanic Machinations"] = {
303457,
},
["Faceless Mask of the Daredevil"] = {
313414,
313436,
314714,
},
["[DNT] Shared Health"] = {
303461,
303462,
1232682,
1232683,
1232687,
1282451,
1282452,
},
["Wisdom of Flight"] = {
303466,
},
["Wekemara World Boss - Player Tester"] = {
303477,
303479,
},
["Subdue Brute"] = {
303481,
},
["Blood of N'Zoth"] = {
303483,
307559,
},
["Water Lightning Visual"] = {
303486,
},
["Swimming"] = {
303487,
333688,
363815,
403075,
},
["Junkbrat's Broiler"] = {
303489,
303490,
303769,
},
["Water Channel Visual"] = {
303494,
},
["Boulder Annihilation"] = {
303497,
},
["Bloodthirsty Coral"] = {
303520,
444434,
},
["Exit Mine-Bot Vehicle [DNT]"] = {
303507,
},
["[DNT] Caverns of Time Portal Channel"] = {
303508,
},
["Portal to Caverns of Time"] = {
303510,
466599,
466601,
},
["Stalked"] = {
303524,
303526,
1293477,
1305863,
1306257,
1306274,
},
["[DNT]Summon: Tier 1 Stalker"] = {
303527,
},
["Azshara's Prowess"] = {
303531,
303534,
},
["Azshara's Perfection"] = {
303535,
},
["Azshara's Cunning"] = {
303537,
},
["[DNT] Mount Acquisition Cover"] = {
303538,
},
["Azshara's Cruelty"] = {
303539,
},
["Tracking Quest Complete - Weapon - Last Weapon"] = {
303544,
},
["Soothing Currents"] = {
303546,
},
["[DNT] Drone Hatch Scene"] = {
303547,
},
["[DNT] Honey Bee Hatch Scene"] = {
303548,
},
["[DNT] Queen Hatch Scene"] = {
303549,
},
["[DNT] Teleport + Fade In"] = {
303551,
},
["Serpent Ride"] = {
303555,
},
["Eat Cheese"] = {
303557,
},
["[UNUSED]Remove Impediment Visual [DNT]"] = {
303561,
},
["Razor Coral"] = {
303565,
303568,
303570,
303572,
},
["Summon: Dread Spider"] = {
303578,
303751,
},
["Sanguine Residue"] = {
303597,
303682,
},
["Critical Logic Board"] = {
303590,
305340,
306402,
306403,
},
["Rapid Logic Board"] = {
303592,
305341,
306404,
306405,
},
["Masterful Logic Board"] = {
303595,
305342,
306406,
306407,
},
["Versatile Logic Board"] = {
303596,
305343,
306409,
306410,
},
["Cosmetic - Sit + Work on Arm [DNT]"] = {
303599,
},
["Faceless Mask of the Pained"] = {
313417,
313438,
314717,
},
["Blessing of the Moon"] = {
303601,
303860,
},
["Ritual of the Moon"] = {
303602,
303721,
},
["Powered Polearm"] = {
303605,
303606,
},
["Lingering Soul"] = {
1287105,
},
["Rocket Box"] = {
303615,
},
["Game - Active"] = {
303617,
308616,
},
["Game - Active - Cancel"] = {
303620,
308615,
},
["Better Friends"] = {
303624,
303746,
},
["The Best of Us"] = {
303626,
},
["Bioluminescent Ocean Punch"] = {
303628,
},
["Flag Tracking Quest [DNT]"] = {
303635,
303637,
303638,
303639,
303640,
303641,
303642,
303643,
303645,
303646,
303647,
303648,
303649,
303650,
303652,
303653,
303654,
303655,
303656,
303658,
303659,
303660,
303661,
303662,
303663,
303664,
303665,
303666,
303667,
303668,
303669,
303670,
303671,
303884,
453564,
453565,
455046,
455047,
455048,
455049,
455051,
455053,
469629,
470113,
470121,
470134,
473103,
473104,
473105,
473106,
473107,
473108,
473109,
1215176,
1218654,
1218655,
1218656,
1218657,
1218658,
1218659,
1218660,
1218661,
1218662,
1218663,
1218664,
1218665,
1218666,
1218667,
1234082,
},
["Storm-Infused Blades"] = {
303677,
},
["Empowered Summon"] = {
303681,
},
["[DNT] Statue Effect"] = {
303683,
},
["Filling..."] = {
452896,
452898,
},
["Crackling Tornado"] = {
303690,
303694,
},
["[DNT] Awaken"] = {
303691,
},
["Learn Azerite Essence"] = {
303703,
},
["[DNT] Rep Delay"] = {
303705,
303708,
303710,
},
["Cosmetic Arcane Cast DNT"] = {
303711,
303804,
},
["Trapped Dredger Reward 001"] = {
303715,
},
["Storm of the Eternal"] = {
303723,
303724,
},
["Firework Shot"] = {
303720,
},
["Purifying Annihilation"] = {
303736,
303742,
303755,
303757,
},
["Serpent Vehicle"] = {
303730,
},
["[DNT] Trigger Ceiling Spears"] = {
303740,
},
["Crushing Takedown"] = {
303741,
},
["Cosmetic Siege Sound DNT"] = {
303745,
},
["Frozen Sentry"] = {
303752,
},
["Clawing Leap"] = {
303761,
303762,
303794,
1275900,
1275901,
1275902,
},
["Remove Duel Flag"] = {
303763,
},
["Participated"] = {
303764,
},
["Counting Down Boss Emote: 5 [DNT]"] = {
303768,
},
["Counting Down Boss Emote: 4 [DNT]"] = {
303771,
},
["Counting Down Boss Emote: 3 [DNT]"] = {
303773,
},
["Counting Down Boss Emote: 2 [DNT]"] = {
303774,
},
["Counting Down Boss Emote: 1 [DNT]"] = {
303775,
},
["Counting Down Boss Emote: Duel! [DNT]"] = {
303776,
},
["HK-8 In Range [DNT]"] = {
303787,
},
["Catapult"] = {
303789,
},
["[DNT] Ping Tiles"] = {
303790,
303792,
303806,
},
["[DNT] Air Tile Trigger"] = {
303791,
},
["[DNT] Storm Tile Trigger"] = {
303793,
},
["[DNT] Storm Tile Active"] = {
303796,
},
["Reverse Cast: Missile Shot [DNT]"] = {
303798,
308501,
},
["Army of Azshara"] = {
303802,
306176,
306177,
},
["Flame Plague"] = {
303803,
303805,
303811,
},
["[DNT] Fire Tile Trigger"] = {
303807,
},
["Minnow Vac - Cancel"] = {
303809,
},
["Oppression Field"] = {
303810,
},
["[DNT] Fire Tile Active"] = {
303812,
},
["Void Periodic Visual"] = {
303813,
303814,
304331,
304332,
},
["[DNT] Air Tile Active"] = {
303815,
},
["Stage 2 Area Trigger Loc 2 Attack [DNT]"] = {
303817,
},
["Water Periodic Visual"] = {
303821,
303822,
304329,
304330,
},
["Conflict"] = {
303823,
303892,
303894,
304086,
304088,
304121,
304375,
304720,
304724,
304775,
308986,
},
["Conflict and Strife"] = {
303824,
303868,
303891,
303897,
304014,
304015,
304016,
304017,
304018,
304019,
304020,
304021,
304022,
304023,
305350,
305352,
},
["Majestic Shield"] = {
303829,
},
["Arcane Rain"] = {
388886,
},
["Purifier Clear"] = {
303839,
},
["Alchemical Healing Draught"] = {
303851,
},
["Cursed Lover's Ring"] = {
303855,
304923,
304943,
},
["Teleport to HK-8 [DNT]"] = {
303858,
},
["[DNT] Tiles Reset"] = {
303861,
},
["Whirlwind Trap"] = {
303862,
303863,
},
["[DNT] Ping Shandris"] = {
303865,
342915,
342916,
},
["Clear Currency"] = {
303866,
},
["Lower Self"] = {
303871,
},
["No XP/Loot"] = {
303887,
},
["Arcane Wall [DNT]"] = {
303896,
},
["Summon: Pride Elemental"] = {
303900,
},
["[DNT] Ping - Secret Stairs Open"] = {
303901,
},
["[DNT] Self Screen Shake"] = {
304296,
},
["8.2 Nazjatar - World Boss - Bonus Roll - Ulmath"] = {
303908,
},
["8.2 Nazjatar - World Boss - Bonus Roll - Wekemara"] = {
303910,
},
["8.2 Nazjatar - World Boss - Bonus Roll Prompt"] = {
303912,
303914,
306687,
},
["Algan Kill"] = {
303918,
},
["Greased"] = {
303924,
},
["Storm Blades"] = {
303935,
},
["Enthraller's Influence"] = {
303943,
},
["Mech-Perfection Turbo"] = {
303947,
},
["Mechaspider"] = {
303948,
},
["[DNT] Conversation - Statue Moved"] = {
303959,
},
["[DNT] Conversation - Tile Pressed"] = {
303960,
},
["Egg Drop"] = {
305329,
},
["Sanity Loss"] = {
303964,
314365,
314366,
},
["Incubating Zoatroid"] = {
305322,
305338,
},
["A Smack of Jellyfish"] = {
305346,
},
["Return to Entrance"] = {
303967,
},
["M.C., Hammered"] = {
303968,
},
["Painting the Hovercraft"] = {
303991,
},
["Azeroth Mini - Cogstar Visual"] = {
303996,
},
["Azeroth Mini - Cogstar Effect"] = {
303999,
},
["Azeroth Mini - Science"] = {
304001,
304003,
304004,
},
["Exit Macaw Check"] = {
304024,
},
["Glyph of the Dark Depths"] = {
304028,
},
["Glyph of Steaming Fury"] = {
304031,
},
["Glyph of the Cold Waves"] = {
304034,
},
["Glyph of Dire Bees"] = {
304039,
},
["Dark Depth Water Elemental Transform"] = {
304044,
},
["Steam Water Elemental Transform"] = {
304045,
},
["Cresting Wave Water Elemental Transform"] = {
304046,
},
["Strife"] = {
304055,
304056,
304081,
304089,
304123,
304125,
304533,
305148,
305723,
},
["Conductive"] = {
304063,
},
["Drain Pride"] = {
304087,
},
["[DNT] Conversation - Underground Door Opened"] = {
304094,
},
["Refresh Revival Vehicle Record"] = {
304099,
},
["[DNT] Conversation - First Door Opened"] = {
304100,
},
["Annihilation Beacon"] = {
304106,
},
["Rusty Scrap"] = {
304113,
},
["Naga Centaur/Council Reuseable Spell 01"] = {
304127,
},
["Naga Centaur/Council Reuseable Spell 03"] = {
304130,
},
["Naga Centaur/Council Reuseable Spell 04"] = {
304131,
},
["Naga Centaur/Council Reuseable Spell 05"] = {
304132,
},
["Naga Centaur/Council Reuseable Spell 06"] = {
304133,
},
["Naga Centaur/Council Reuseable Spell 07"] = {
304135,
},
["Naga Centaur/Council Reuseable Spell 08"] = {
304136,
},
["Drustvar Dungeon On Path Failing Check"] = {
304138,
},
["Naga Centaur/Council Reuseable Spell 11"] = {
304140,
},
["Naga Centaur/Council Reuseable Spell 12"] = {
304141,
},
["Naga Centaur/Council Reuseable Spell 13"] = {
304142,
},
["Naga Centaur/Council Reuseable Spell 14"] = {
304143,
},
["Revendreth Reuseable Spell 02"] = {
304145,
},
["Revendreth Reuseable Spell 03"] = {
304147,
},
["Revendreth Reuseable Spell 04"] = {
304148,
},
["Revendreth Reuseable Spell 05"] = {
304149,
},
["Revendreth Reuseable Spell 06"] = {
304150,
},
["Revendreth Reuseable Spell 07"] = {
304152,
},
["Revendreth Reuseable Spell 08"] = {
304153,
},
["Revendreth Reuseable Spell 09"] = {
304154,
},
["Revendreth Reuseable Spell 10"] = {
304155,
},
["Revendreth Reuseable Spell 11"] = {
304156,
},
["Revendreth Reuseable Spell 13"] = {
304158,
},
["Revendreth Reuseable Spell 14"] = {
304159,
},
["[DNT] Conversation - Step 05 Complete"] = {
304174,
},
["Ping MOTHER"] = {
304181,
},
["Dire Bonk"] = {
304182,
},
["Favor"] = {
304198,
},
["Tentacle Flail"] = {
304205,
304207,
304208,
304232,
304248,
},
["Stormling Spawn Visual"] = {
304210,
},
["See Recap Cutscene [ DNT]"] = {
304220,
305210,
305364,
314460,
},
["Taking a swig..."] = {
304223,
},
["[DNT] Boss Defeat Backup"] = {
304233,
},
["Favor: Tier 1"] = {
304234,
},
["Memento of the Deeps"] = {
304237,
304238,
304239,
304272,
304336,
304448,
304449,
304450,
},
["Distorting Reality"] = {
304241,
},
["[DNT] Clear Quest Highlight"] = {
304250,
},
["Saurfang's Watchful Eye"] = {
304252,
},
["Cosmetic Flare"] = {
304257,
432189,
},
["Cosmetic Spirit Chains"] = {
304263,
},
["[DNT] Ping - Engine Activated"] = {
304265,
},
["Calming Whispers"] = {
304274,
},
["Stampeding Corruption"] = {
304282,
304285,
},
["Activate Titan Console - Stand"] = {
304283,
},
["Activate Titan Console - Open, Opened"] = {
304284,
},
["Activate Titan Console - Custom1"] = {
304286,
},
["Activate Titan Console - Close, Closed"] = {
304287,
},
["Activate Titan Console - Custom2"] = {
304288,
},
["Activate Titan Console - Custom3"] = {
304289,
},
["[DNT] Ping - HoA Linked"] = {
304290,
},
["Thrall Fixate"] = {
304291,
304293,
},
["Saurfang Fixate"] = {
304292,
304294,
},
["Create Crown"] = {
304295,
},
["Show Staff"] = {
304299,
},
["Teleport into Temple of the Jade Serpent"] = {
304304,
},
["Uncanny Combatant's Plate Boots"] = {
304307,
},
["Uncanny Combatant's Plate Gauntlets"] = {
304308,
},
["Teleport out of Temple of the Jade Serpent"] = {
304309,
},
["[DNT] Entrance Teleport"] = {
304310,
},
["Timeless"] = {
304311,
},
["Uncanny Combatant's Plate Greaves"] = {
304312,
},
["[DNT] Exit Teleport"] = {
304313,
469299,
},
["Uncanny Combatant's Shield"] = {
304314,
},
["Uncanny Combatant's Plate Waistguard"] = {
304315,
},
["Uncanny Combatant's Plate Armguards"] = {
304317,
},
["Uncanny Combatant's Cutlass"] = {
304318,
},
["Uncanny Combatant's Deckpounder"] = {
304320,
},
["Uncanny Combatant's Spellblade"] = {
304322,
},
["Uncanny Combatant's Shanker"] = {
304323,
},
["Uncanny Combatant's Polearm"] = {
304324,
},
["Void Channel Directed"] = {
304326,
},
["Polarity Change"] = {
304356,
304357,
},
["Caustic Fumes"] = {
304359,
},
["Shadow Split"] = {
304382,
304384,
304391,
342133,
},
["[DNT] Credit - Ambush Defeated"] = {
304381,
},
["Whisper Points 0 @ Target"] = {
304383,
},
["Automaton Companion"] = {
304385,
304390,
304407,
304408,
304467,
304468,
},
["Placeholder Cutscene Announce [DNT]"] = {
304393,
},
["Lost Property"] = {
304394,
},
["Summon Automaton Companion"] = {
304395,
},
["Off Limits"] = {
304396,
},
["Sharas'dal"] = {
304397,
},
["Teleport: Razor Hill"] = {
304399,
305209,
},
["Glacial Barrage"] = {
1239736,
1239743,
1241412,
},
["Automaton Lion"] = {
304405,
},
["Praetor"] = {
304411,
},
["Uncanny Combatant's Leather Treads"] = {
304412,
},
["Uncanny Combatant's Leather Gauntlets"] = {
304415,
},
["Uncanny Combatant's Leather Leggings"] = {
304418,
},
["Uncanny Combatant's Leather Waistguard"] = {
304421,
},
["Uncanny Combatant's Leather Armguards"] = {
304424,
},
["Uncanny Combatant's Mail Treads"] = {
304427,
},
["Uncanny Combatant's Mail Gauntlets"] = {
304430,
},
["Uncanny Combatant's Mail Leggings"] = {
304433,
},
["Uncanny Combatant's Mail Waistguard"] = {
304436,
},
["Uncanny Combatant's Mail Armguards"] = {
304439,
},
["Uncanny Combatant's Bow"] = {
304442,
},
["ForceCast - CustomSpell02"] = {
304445,
},
["Forcecast - Activate Ward - CustomSpell01"] = {
304446,
},
["Hydra Maw"] = {
304451,
304453,
},
["[DNT] Enable The Haunting"] = {
304455,
},
["Incinerated"] = {
304464,
305034,
305037,
},
["Life Meter"] = {
304466,
},
["Goliath"] = {
304469,
},
["Jailer's Tower"] = {
304470,
},
["Boiling Cauldron"] = {
304474,
},
["Soulmass"] = {
304477,
304478,
},
["Ping [DNT]"] = {
304480,
333076,
333166,
334020,
337358,
339441,
339537,
387537,
388495,
389022,
393613,
393614,
393755,
393920,
393921,
393922,
393923,
393924,
393925,
393926,
393927,
393928,
397743,
398598,
401206,
403277,
405184,
405185,
408825,
409851,
414529,
416875,
419971,
420357,
420583,
420978,
421078,
422802,
437089,
437106,
441241,
443137,
447108,
456301,
458848,
463683,
1223089,
1225148,
1229047,
1237812,
1238019,
1243815,
1288035,
},
["Kelp Holdfast"] = {
304535,
},
["Janius Transform"] = {
304497,
},
["Riding Gryphon"] = {
304498,
},
["Quiet Aura [DNT]"] = {
304499,
304742,
},
["Waterwall Reaction [DNT]"] = {
304506,
},
["Endmire"] = {
304510,
},
["[DNT] Fake Melee"] = {
304513,
304515,
304516,
304517,
},
["Cleansing Light Visual 1"] = {
304521,
},
["Cudgelface is Near"] = {
304522,
},
["Summon Cudgelface"] = {
304524,
305960,
312504,
},
["Summon Lord Chamberlain"] = {
304527,
},
["Lord Chamberlain is Near"] = {
304528,
},
["[DNT] Building"] = {
304536,
},
["Gunker Player Tester"] = {
304554,
304555,
},
["Sanity Restoration"] = {
304557,
},
["Cleansing Light Nearby"] = {
304558,
},
["Uncanny Combatant's Satin Cloak"] = {
304565,
},
["Uncanny Combatant's Satin Boots"] = {
304568,
},
["Uncanny Combatant's Satin Mittens"] = {
304571,
},
["Uncanny Combatant's Satin Pants"] = {
304574,
},
["Uncanny Combatant's Satin Belt"] = {
304577,
},
["Uncanny Combatant's Satin Bracers"] = {
304580,
},
["[DNT] Lightning Strike"] = {
304585,
1266683,
1266685,
1266691,
1266693,
},
["[DNT] Hangin' Out"] = {
304587,
304588,
},
["Ride Darkhaven Carriage"] = {
304590,
304592,
304977,
304978,
347864,
},
["[DNT] Event - Intro Scene 01"] = {
304593,
},
["[DNT] Event - Intro Scene 02"] = {
304594,
},
["[DNT] Event - Zan-Tien Scene"] = {
304595,
},
["[DNT] Event - Dokani Scene"] = {
304599,
},
["[DNT] Event - Baruk Scene"] = {
304600,
},
["[DNT] Event - Rajani Scene"] = {
304601,
},
["Curse of the Tides"] = {
304603,
304604,
304605,
304606,
},
["Titan Beacon"] = {
304610,
304622,
304670,
},
["Curse of the Tides: Decay"] = {
304611,
},
["Curse of the Tides: Pressure"] = {
304612,
},
["Curse of the Tides: Dark Water"] = {
304614,
},
["Knockback to Safety"] = {
304626,
},
["Waveblade Discipline"] = {
304627,
},
["Mudwrap"] = {
304661,
},
["First Journal Page"] = {
304669,
304674,
},
["[DNT] Ping - Rajani Guards Reset"] = {
304671,
},
["Clean Up Journal Pages"] = {
304677,
304695,
},
["[DNT] Phase Exception - Stormspeaker"] = {
304678,
},
["Swim Down [DNT]"] = {
304679,
},
["[DNT] Event - Spawn Ra-den"] = {
304680,
},
["Swim UP [DNT]"] = {
304681,
},
["Cosmetic - Blood Channel"] = {
304682,
304683,
},
["Summon Snapdragon"] = {
304685,
304687,
304688,
304689,
304690,
},
["Blood Magic Visual"] = {
304686,
},
["Second Journal Page"] = {
304691,
},
["First and Second Journal Pages"] = {
304694,
},
["Conch Strike"] = {
304698,
},
["Abyssal Knowledge"] = {
304700,
316286,
},
["Razorshell"] = {
304703,
304705,
304706,
},
["Third Journal Page"] = {
304702,
},
["Kill Credit: Catacombs Reached"] = {
304704,
},
["First, Second and Third Journal Pages"] = {
304707,
},
["[DNT] Clean Up Journal Pages"] = {
304708,
},
["Sharp Fins"] = {
304712,
},
["Clear Stings"] = {
304713,
},
["Shining Iridescence"] = {
304717,
},
["Dimension Slither"] = {
304723,
},
["Fleet Foot"] = {
304730,
},
["Bleeding Speed"] = {
304732,
},
["Spiritual Fortitude"] = {
304734,
},
["Regurgitate Prey"] = {
304737,
},
["Mage-Hunter's Boon"] = {
304739,
305458,
305460,
310549,
},
["Random 100yd Dummy, 1 Target limit [DNT]"] = {
304743,
},
["Talk [DNT]"] = {
304744,
306804,
352242,
352249,
352251,
397872,
397876,
397910,
397916,
397921,
},
["Ping Anduin to Start RP W/ Genn  [DNT]"] = {
304748,
},
["Orders Credit: Mages [DNT]"] = {
304749,
},
["Orders Credit: Thunder Bluff [DNT]"] = {
304750,
},
["Orders Credit: Rear Gate [DNT]"] = {
304751,
},
["Filth"] = {
351589,
351591,
351603,
},
["Junkyard Dungeon Hardmode Tester"] = {
304772,
},
["HK enroute to the Hunter-Killer Trash Section"] = {
304773,
},
["See Gates of Orgrimmar Cutscene [ DNT]"] = {
304776,
305254,
305790,
314401,
},
["Crystalline Cat Figurine"] = {
304777,
304778,
304779,
304780,
304781,
304782,
304783,
304784,
304785,
304786,
},
["Seastone Crash"] = {
304796,
},
["Emergency Cranial Defibrillation"] = {
304815,
304816,
317864,
317865,
472161,
},
["Tinker"] = {
304824,
395769,
462835,
464961,
464963,
1250967,
1251644,
1323439,
},
["Kill Credit: Blackwing Descent Reached"] = {
304836,
},
["Force Reaction 2"] = {
304837,
},
["Trident Crush"] = {
304842,
},
["Vivification Procedures"] = {
304844,
},
["Mawrat Stirrups"] = {
304845,
},
["Cleansing Procedures"] = {
304846,
},
["Battle for Nazjatar Participant"] = {
304851,
307930,
},
["Singular Sanitation Expertise"] = {
304852,
304853,
312544,
312545,
471497,
},
["MOTHER's Research"] = {
304854,
},
["RTC EXAMPLE (DNT)"] = {
304857,
},
["Talk to me, goose [DNT]"] = {
304862,
},
["Trixie Yells at Players"] = {
304868,
},
["Azshara Outro"] = {
304869,
},
["Inversion: Blooddrinker"] = {
304873,
},
["Inversion: Drowning"] = {
304876,
},
["Inversion: Terrified"] = {
304878,
},
["Inversion: Afraid of Death"] = {
304881,
},
["Inversion: Leaden Foot"] = {
304883,
},
["Inversion: Desynchronized"] = {
304884,
311314,
},
["Inversion: Distrustful"] = {
304885,
},
["Inversion: Befuddled"] = {
304891,
},
["Inversion: Trick of the Eye"] = {
304893,
},
["Inversion: Flight of the Weak Mind"] = {
304894,
},
["Radiance of Azshara"] = {
304895,
},
["Inversion: Exposed"] = {
304896,
},
["Inversion: Uncontrolled Muttering"] = {
304897,
},
["Ravenous Anima Cell"] = {
304899,
},
["Expedition Successful"] = {
304901,
},
["Benthic Handout"] = {
304904,
},
["Deadsoul Hound Harness"] = {
304912,
304914,
304917,
},
["Maw Seeker Harness"] = {
304915,
304916,
304918,
},
["Azshara Cosmetic Phase"] = {
304926,
305462,
},
["JasonTest BadAuraIteration"] = {
304932,
},
["Break Debris"] = {
304935,
},
["Torment Spawn"] = {
304937,
},
["Whispers of Azshara"] = {
304939,
},
["Dark Fortress"] = {
337878,
356825,
},
["Drinking..."] = {
304944,
},
["Honor Him Ping [ DNT]"] = {
304955,
},
["Do Your Part!"] = {
304959,
305601,
},
["Eligible for Rewards"] = {
304966,
},
["Fallen Armaments"] = {
337881,
355696,
},
["Divine Toll"] = {
312952,
326011,
375609,
1248644,
1248646,
1248659,
},
["Replacing"] = {
304972,
471222,
},
["Caverns of Time"] = {
304981,
304982,
304983,
304984,
304985,
304986,
304987,
304988,
304989,
453147,
},
["Launch Welcome to Revendreth"] = {
304991,
},
["Frostchipper"] = {
305119,
},
["Carrying a Vase"] = {
305001,
},
["Hematoma Bat"] = {
305008,
321928,
},
["Hematoma"] = {
305009,
},
["Teleport: Nazjatar"] = {
305017,
305019,
1262375,
1285607,
},
["Play Exit IGC Alliance [DNT]"] = {
305018,
},
["N'Zoth's Influence"] = {
305023,
},
["Play Exit IGC Horde [DNT]"] = {
305028,
},
["Silver Hand Direhorn"] = {
305032,
},
["Dazzling Winds"] = {
305046,
},
["Yel'Shir's Powerglove"] = {
305054,
305055,
305060,
},
["Kyrian Vision"] = {
305056,
},
["Call of the Tender"] = {
305057,
},
["Ring"] = {
305058,
305059,
305062,
305063,
305064,
305065,
320514,
356500,
356502,
356504,
},
["Escort Area Trigger"] = {
305061,
},
["Riding Giant Boar"] = {
305068,
321670,
},
["Upload: Ultrasafe Transporter: Mechagon"] = {
305072,
},
["[DNT] Void Beam"] = {
305076,
},
["Heritage of Kezan"] = {
305084,
313605,
},
["New Finish"] = {
305086,
305088,
},
["[DNT] \"An End to the End\" - Combat Start Area Trigger"] = {
305087,
},
["The Sinstone"] = {
305096,
},
["[DNT] Generic - Kyrian Channel Directed"] = {
305097,
},
["[DNT] Generic - Kyrian Channel Omni"] = {
305098,
},
["[DNT] Generic - Kyrian Beam Channel"] = {
305099,
},
["[DNT] Generic - Dark Kyrian Channel Omni"] = {
305100,
},
["Curios of Nazjatar"] = {
305101,
},
["[DNT] Generic - Dark Kyrian Channel Directed"] = {
305102,
},
["[DNT] Generic - Dark Kyrian Beam Channel"] = {
305103,
},
["Statue of Denathrius"] = {
305104,
},
["Fly Up"] = {
305110,
},
["Synchronized Mind Stabilizer"] = {
305111,
305118,
318307,
472166,
},
["Take Blob"] = {
305114,
305701,
},
["Join Me"] = {
305115,
305703,
},
["Become Me"] = {
305116,
305452,
317085,
},
["Benthic Upgrade"] = {
305120,
305121,
},
["Azerite-Hardened Carapace"] = {
305141,
},
["[DNT] Ping Shadow-Pan Bomb"] = {
305144,
},
["Portable Clarity"] = {
305146,
},
["Shado-Pan Munitions"] = {
305149,
305150,
},
["Sanity Restoration Orb"] = {
305152,
308040,
308064,
308088,
314952,
314955,
},
["Drop Munitions"] = {
305154,
1241257,
},
["Copy"] = {
305156,
305158,
352399,
},
["Fun Run"] = {
305157,
305173,
305175,
},
["Upload: Scrap Grenade"] = {
305160,
},
["Burrower"] = {
305162,
428572,
429842,
459681,
459682,
},
["Cannon Blast (DNT)"] = {
305163,
305164,
},
["Global - Failure Message - Not In Combat [DNT]"] = {
305165,
},
["Global - Failure Message - Not Right Now [DNT]"] = {
305166,
},
["Uncanny Combatant's Intuitive Staff"] = {
305168,
},
["Experimental Endeavor Expertise"] = {
305169,
},
["Speak with Baine Credit [DNT]"] = {
305176,
},
["Honoring Saurfang"] = {
305181,
306700,
},
["Madness: Seeing Things"] = {
305189,
},
["Skip Friend Lesson"] = {
305199,
},
["[DNT] Credit - Vil'Thik War Wagon"] = {
305201,
},
["[DNT] Destroyed"] = {
305202,
305257,
309347,
347769,
403951,
},
["[DNT] Light Damage"] = {
305203,
},
["Mount Chen's Kite"] = {
305206,
},
["[DNT] Medium Damage"] = {
305208,
},
["[DNT] Heavy Damage"] = {
305211,
},
["Azure Charge"] = {
305213,
},
["Scarlet Charge"] = {
305214,
},
["Viridian Charge"] = {
305217,
},
["Amethyst Charge"] = {
305218,
},
["Chamberlain is Near"] = {
305223,
305224,
},
["Bell of Humility"] = {
305228,
305357,
},
["Wyvern to Orgrimmar"] = {
305234,
},
["[DNT] Credit: Egg Chamber"] = {
305235,
},
["Placeholder Clientscene Announce [DNT]"] = {
305255,
},
["Protection Dome"] = {
305259,
},
["Warden's Authority"] = {
305266,
305309,
},
["[DNT] Egg Chamber Tracker"] = {
305267,
},
["[DNT] Check Egg Chambers"] = {
305268,
},
["Pocketed Soulcage"] = {
305269,
},
["[DNT] Credit: Objective 02"] = {
305272,
},
["Vial of Lost Potential"] = {
305273,
},
["Dark Armaments"] = {
305274,
305276,
},
["Benthic Kill"] = {
305275,
},
["Marrow Scooper"] = {
305287,
},
["Skeletal Ward"] = {
305288,
305289,
308198,
},
["Prisoner's Concord"] = {
305295,
},
["Shed Pride"] = {
305294,
},
["Return to Humility"] = {
305300,
306368,
},
["Shado-Pan Flamethrower"] = {
305301,
},
["Collect Soul"] = {
305306,
305311,
305312,
},
["Broker's Purse"] = {
305308,
331668,
331669,
331670,
331671,
},
["Speed Limit [DNT]"] = {
305317,
},
["NPE - Alliance - General Aura"] = {
305324,
},
["Travel To Crapopolis"] = {
305325,
306977,
},
["Mardivas"] = {
305333,
305370,
},
["Spawn Void"] = {
305344,
},
["Waveslash"] = {
305348,
},
["Open Sea (DNT)"] = {
305351,
327210,
},
["[DNT] Sleeping Bat"] = {
305358,
},
["Shape Stone"] = {
305363,
},
["[DNT][UNUSED]PH Ping"] = {
305374,
},
["Experimental Destabilization"] = {
305380,
305381,
305385,
312620,
312621,
472261,
472263,
472264,
1215082,
},
["Removed Plating"] = {
305393,
},
["Speak with Eitrigg Credit [DNT]"] = {
305396,
305423,
},
["Speak with Gallywix Credit [DNT]"] = {
305397,
},
["Speak with Overlord G Credit [DNT]"] = {
305398,
},
["Ride Seahorse"] = {
305400,
305402,
},
["Can't Fly Yet"] = {
305407,
},
["Light Fog + Rain (DNT)"] = {
305416,
},
["Medium Fog + Rain (DNT)"] = {
305418,
305420,
},
["Heavy Fog + Rain (DNT)"] = {
305421,
305422,
},
["Ship Crash (DNT)"] = {
305425,
325131,
344881,
344882,
346797,
346799,
347654,
},
["Eitrigg Defeated Credit [DNT]"] = {
305426,
},
["Boss Emerge [DNT]"] = {
305430,
465367,
},
["Mogu Cannon Fire"] = {
305444,
},
["Knocked Down (DNT)"] = {
305445,
344889,
},
["Crashed On Island (DNT)"] = {
305446,
325133,
},
["Creature - Set Mana to 10%"] = {
305448,
},
["Track Soul"] = {
305465,
305514,
305517,
305521,
305526,
305664,
306693,
},
["Generic - Cancel Water Walk Aura"] = {
305454,
},
["Creeping Eyes"] = {
305457,
305461,
305495,
},
["Crash Landed"] = {
305464,
325136,
},
["Ping Chamberlain"] = {
305466,
},
["Garden Blue Glow"] = {
305467,
},
["Riding Chen's Kite"] = {
305468,
},
["Titanic Beacon"] = {
305470,
},
["Stormwraith Spawn Visual [DNT]"] = {
305474,
},
["Scouring"] = {
305476,
},
["Escort - Visibility and Conversation"] = {
305477,
},
["Floating Coin"] = {
305482,
},
["Ping Fire Bunnies"] = {
305486,
},
["Recruit Varlassen"] = {
305487,
},
["Hatchery Occupant"] = {
305491,
},
["Maintain Guardian: The Fearstalker"] = {
305492,
305493,
},
["Summon Eitrigg/Captured Orc"] = {
305502,
},
["Speak with Eitrigg Credit and Defect! [DNT]"] = {
305505,
},
["Totem Destroyed (DNT)"] = {
305507,
},
["Cosmetic - Fire + Smoke Trail"] = {
305508,
403916,
468393,
},
["Investigating..."] = {
305512,
305516,
305667,
310140,
463465,
},
["Necrotic Ritual (DNT)"] = {
305513,
319128,
319136,
},
["Free Yak"] = {
305519,
},
["Riding Scout O Matic 500 (DNT)"] = {
305522,
305523,
},
["Stop Tracking Soul"] = {
305527,
},
["Speak with Genn Credit [DNT]"] = {
305530,
},
["Switch to Seat 2, Trigger Event (DNT)"] = {
305532,
},
["Switch to Seat 1"] = {
305533,
},
["Collect Stormstout Casks"] = {
305535,
306544,
},
["Place Explosive"] = {
305538,
305558,
},
["Kill Credit - End Personal Phase"] = {
305540,
},
["Collect Barrel"] = {
305542,
},
["Despawn Phase"] = {
305545,
},
["Control Location"] = {
305546,
305552,
305553,
305814,
305816,
305864,
306261,
306263,
306266,
306269,
307473,
345291,
354170,
421005,
421007,
421050,
421051,
421053,
},
["Summon Yak - Stormstout"] = {
305547,
},
["Scout o Matic Desummon"] = {
305548,
},
["Azshara Effects"] = {
305550,
},
["Losing Control"] = {
305554,
305780,
350191,
350193,
350197,
421039,
421040,
},
["Defending Ballista"] = {
305555,
},
["Ping Vehicle (DNT)"] = {
305559,
352183,
376665,
},
["Control Location - Attacker Ping"] = {
305560,
},
["Dummy 1"] = {
305563,
},
["Dummy 2"] = {
305564,
},
["Barrels On Yak"] = {
305565,
305581,
305582,
305583,
305593,
305594,
305595,
305767,
},
["Placeholder RTC"] = {
305566,
306388,
},
["Necrotic Missile"] = {
305573,
},
["Summon Myskia"] = {
305574,
},
["Ritual Field"] = {
1307919,
},
["Summon Void Orb"] = {
305579,
312603,
},
["[DNT] Training Lightblade Tracker"] = {
305585,
},
["Collect Wanderbrew Casks"] = {
305586,
306551,
},
["[DNT] Check Training Lightblades"] = {
305587,
},
["Collect Goldendraft Casks"] = {
305588,
306639,
},
["Summon Yak - Wanderbrew"] = {
305590,
},
["Summon Yak - Goldendraft"] = {
305591,
},
["Travel To Savage Coast"] = {
305598,
},
["Closing hit"] = {
305600,
},
["Hiding"] = {
305606,
399745,
453373,
461865,
466199,
},
["Gooooooooooooooooool!!!"] = {
305607,
},
["Necrotic Dispersal"] = {
305622,
},
["Levitate Seed"] = {
305623,
},
["Black Wings"] = {
305663,
},
["Admiral Garrick Desummon"] = {
305666,
},
["Explosive Ordnance"] = {
305674,
305717,
305718,
},
["Tarragrue Warning A"] = {
305673,
},
["Tarragrue Warning B"] = {
305677,
},
["Tarragrue Warning C"] = {
305678,
},
["Frost Vent"] = {
305680,
},
["Trigger Chatty Citizens [ DNT]"] = {
305685,
310030,
310040,
},
["Kill Credit: Bolt of Cloth Found"] = {
305688,
},
["Kill Credit: Old Gods Book Found"] = {
305689,
},
["Arrow Up"] = {
305691,
},
["The Sinstones Tour 001"] = {
305695,
},
["The Sinstones Tour Clean Up"] = {
305696,
305704,
},
["The Sinstones Tour 002"] = {
305700,
},
["Trigger Eitrigg go stand captive [ DNT]"] = {
305702,
},
["The Sinstones Tour 003"] = {
305705,
},
["The Sinstones Tour 004"] = {
305707,
},
["Cancel Tied up Aura [ DNT]"] = {
305709,
},
["Ping Nathanos for Rp exit  [DNT]"] = {
305711,
},
["General Draven"] = {
305713,
305714,
305715,
},
["Re-Sizing"] = {
313269,
325345,
},
["Resizer Hit"] = {
305721,
305724,
305742,
},
["[INTERNAL, DNT] Mana Plus"] = {
305725,
},
["[INTERNAL, DNT] Mana Minus"] = {
305726,
},
["Activate Frost Vent"] = {
305728,
},
["Activate Flame Vent"] = {
305733,
},
["Orientation"] = {
305745,
305746,
305748,
},
["Summon Lindie Springstock Guardian (DNT)"] = {
305750,
},
["Javelin of Justice"] = {
305752,
},
["Carrying Javelin"] = {
305753,
324308,
},
["Ping Lindie (DNT)"] = {
305754,
},
["Lindie Desummon (DNT)"] = {
305756,
},
["No Mercy"] = {
305759,
350223,
442612,
442613,
472660,
},
["Eye of the Jailer"] = {
305760,
336355,
347216,
348782,
348783,
351068,
},
["Loyalist Override Aura [DNT]"] = {
305763,
},
["Is Near Bridge Edge"] = {
305770,
},
["Summon Darkmaul Plains Questgivers (DNT)"] = {
305776,
305777,
305778,
305779,
},
["Mount Yak"] = {
305789,
305928,
306306,
},
["Down South"] = {
305808,
305811,
},
["Down North"] = {
305809,
},
["South Ride"] = {
305812,
},
["South Reverse Cast"] = {
305813,
},
["Boar Charge Convo (DNT)"] = {
305815,
},
["Riding Yak"] = {
305819,
305927,
},
["Cancel Riding Yak"] = {
305821,
305906,
305929,
306173,
},
["Necrotic Deathward"] = {
305825,
305828,
305829,
305854,
},
["Cancel All Skeletal Army Spells (DNT)"] = {
305830,
},
["Echelon's Watchful Gaze [DNT]"] = {
305831,
},
["[DNT] Solar Beam"] = {
305834,
305878,
315386,
},
["Uncanny Combatant's Stormsteel Destroyer"] = {
305860,
},
["Uncanny Combatant's Discombobulator"] = {
305863,
},
["[DNT] Floating Journal"] = {
305865,
},
["Honeycomb Swipe"] = {
305867,
},
["[DNT] Solar Rays"] = {
305868,
},
["[DNT] Empowered"] = {
305869,
1240049,
1240050,
},
["Statue Visual"] = {
305871,
316415,
},
["[DNT] Ping Mirror Controller"] = {
305874,
},
["Control Location - Slow Remove"] = {
305876,
},
["Honeyed Fur"] = {
305877,
},
["[DNT] In Trigger"] = {
305879,
},
["[DNT] Lens Tracker"] = {
305883,
},
["[DNT] Objective Credit"] = {
305884,
306180,
306201,
307356,
307544,
307958,
308039,
308301,
312844,
312999,
313022,
313029,
313156,
313225,
313243,
313466,
313520,
313540,
314015,
314034,
314072,
314094,
314192,
315456,
315461,
315464,
315625,
315665,
315728,
316946,
317318,
317371,
317470,
317520,
317560,
317689,
321158,
},
["Arcane Lock"] = {
370678,
},
["Reunion (DNT)"] = {
305893,
326678,
},
["Reverse Cast Ride Seat 7"] = {
305895,
319663,
},
["[DNT] Credit - Statue Pushed"] = {
305896,
306903,
},
["Summon Drog"] = {
305899,
},
["Dredgers are Near"] = {
305903,
},
["Pulling Stitches"] = {
305904,
},
["Echelon Stomp"] = {
305914,
},
["[DNT] Buried"] = {
305923,
305965,
305967,
305986,
315349,
},
["Sinstone"] = {
305924,
},
["Reverse Cast: Ride Aura"] = {
305925,
},
["[DNT] Summon Amathet Healer"] = {
305931,
},
["[DNT] Summon Amathet Melee"] = {
305932,
},
["[DNT] Summon Amathet Paladin"] = {
305933,
},
["Expedient High-Temperature Disposal"] = {
305935,
},
["Uncanny Combatant's Sorcerous Scepter"] = {
305936,
},
["[DNT] Death Effect"] = {
305939,
},
["Uncanny Combatant's Etched Vessel"] = {
305952,
},
["Ping Chen to Ride Yak"] = {
305955,
},
["Ping Li Li to Ride Yak"] = {
305956,
},
["Tell Summons to Mount"] = {
305957,
},
["Summon Rendle"] = {
305962,
318642,
},
["Toss Brew"] = {
305963,
},
["Smash Brew"] = {
305964,
306599,
},
["No Fly Zone!"] = {
305969,
},
["Flight Authorization"] = {
305970,
},
["Eavesdrop Target Mirror Image"] = {
305972,
305998,
305999,
},
["Shame! Shame! Shame!"] = {
305973,
},
["Vignette Triggered Conversation"] = {
305976,
305984,
305985,
306003,
306073,
},
["Dredgers are Near Clean Up"] = {
305979,
},
["Ping Dredgers"] = {
305983,
},
["Accuser's Rebuke"] = {
305988,
},
["Ping Dredgers 02"] = {
305989,
},
["Eavesdrop Target Visual"] = {
305990,
},
["Throw Fruit"] = {
305991,
367111,
367175,
},
["Eavesdropping"] = {
306000,
1227171,
1227199,
},
["Trap Visuals"] = {
306002,
},
["Ping: Honored Fearstalkers"] = {
306006,
},
["[DNT] Ping Gems"] = {
306024,
},
["[DNT] Activated"] = {
306025,
},
["[DNT] Gem Visual"] = {
306027,
},
["Reading Sinstone"] = {
306246,
306248,
306250,
306251,
310270,
310276,
310282,
310287,
310294,
310301,
310307,
319046,
319050,
},
["Fallen Servants: Inquisitor Gnshal"] = {
306075,
},
["Fallen Servants: Rexxar"] = {
306076,
},
["Unpaid Debt"] = {
306077,
},
["NPC Hide (DNT)"] = {
306088,
306122,
},
["NPC Cancel Hide (DNT)"] = {
306089,
306123,
306155,
},
["Materials of Destruction"] = {
306091,
},
["Call Vita"] = {
306092,
},
["[DNT] Launch Quest"] = {
306094,
442338,
442351,
442354,
443365,
443367,
443368,
469570,
469571,
470001,
470002,
470003,
1228253,
1228255,
1228256,
1228257,
1228258,
1228259,
1228385,
1228387,
1228388,
1228389,
1228390,
1228391,
1228392,
1228393,
1228394,
1228395,
1228396,
1228397,
1228398,
1228399,
1228400,
1228401,
1228402,
1228403,
1228404,
1228405,
1228406,
1228407,
1228408,
1228409,
1228410,
1228411,
1228412,
1228413,
1228414,
1228415,
1228416,
1228417,
1228418,
1228419,
1228420,
1228421,
1228422,
1228423,
1228424,
1228425,
1228426,
1228427,
1228428,
1229085,
1229086,
1229087,
1229088,
1229089,
1229090,
1229091,
1229092,
1229093,
1229094,
1229095,
1229096,
1229097,
1229098,
1229099,
1229100,
1229101,
1229102,
1229103,
1229104,
1229105,
1229106,
1229107,
1229108,
1229109,
1229110,
1229111,
1229112,
1229113,
1229250,
1229251,
1229252,
1229253,
1229254,
1229257,
1229273,
1229277,
1229349,
1229351,
1229356,
1229357,
1229358,
1229359,
1229360,
1229361,
1235856,
1242651,
1242652,
1242653,
1242655,
1242656,
1242657,
1242658,
1242659,
1242660,
1242661,
1242663,
1252969,
1252970,
1252971,
1252972,
1301556,
1301557,
1301558,
1310048,
1310049,
1310050,
1310057,
1310063,
1310066,
1310067,
1310068,
1310069,
1318528,
1318530,
1318531,
1318533,
1318534,
1326877,
},
["Receive Necrotic Gems (DNT)"] = {
306096,
},
["Cleansing Light Visual 2"] = {
306098,
},
["Cleansing Light Visual 3"] = {
306099,
},
["Zephyr State (DNT)"] = {
306102,
},
["Inevitable Pull"] = {
306106,
},
["Ride Austin Huxworth (DNT)"] = {
306112,
},
["Riding Austin Huxworth (DNT)"] = {
306113,
},
["Cancel Austin Huxworth Vehicle (DNT)"] = {
306116,
},
["Infectious Mutation"] = {
306121,
},
["Corpse Run Effect"] = {
306124,
},
["Escort Aspirant"] = {
306130,
},
["X-52 Personnel Armor"] = {
307174,
313293,
313300,
313421,
313728,
},
["Kill Credit: Mogu Armies Surveyed"] = {
306134,
},
["Summon Meredy Huntswell (DNT)"] = {
306143,
},
["[DNT] Hauling"] = {
306144,
},
["Summon Austin Huxworth (DNT)"] = {
306145,
},
["[DNT] Check Gems"] = {
306147,
},
["[DNT] Scout Assignment"] = {
306148,
},
["Wyvern to Razor Hill"] = {
306151,
},
["Activate Test D"] = {
306157,
},
["Meet Denathrius"] = {
306159,
315617,
},
["Reviving Light"] = {
306161,
},
["Revival Ray"] = {
306162,
},
["Ghoul Attack (DNT)"] = {
306166,
},
["Remove Weapons (DNT)"] = {
306167,
},
["Draw Void"] = {
306168,
},
["Call Void"] = {
306169,
429553,
},
["Return to Gate"] = {
306185,
},
["Summon Magni"] = {
306171,
306172,
},
["See Conversation"] = {
306174,
306607,
},
["I Have a Rider"] = {
306178,
},
["[DNT] Crystal Tracker"] = {
306179,
},
["Pressure Aura"] = {
306181,
},
["Lost Mind Carrier"] = {
306186,
},
["[DNT] Credit - Power Crystal"] = {
306189,
},
["Howling in Pain"] = {
306199,
},
["Bane of the Prideful"] = {
306210,
306213,
307352,
},
["Bonus Chest Teleportation"] = {
306212,
306215,
306221,
306239,
},
["Traveling"] = {
306217,
},
["Return to Life"] = {
306218,
306232,
306237,
306244,
341279,
},
["Madness: Critical Failure"] = {
306220,
},
["Pass to Shadowlands"] = {
306223,
306233,
306238,
306245,
341278,
},
["Wrathion Intro Conversation"] = {
306227,
},
["[DNT] Ping Prisoner"] = {
306235,
316382,
316933,
},
["Madness: Scorched Feet"] = {
306241,
},
["Near Inquisitor Sorin"] = {
306252,
},
["Near Inquisitor Petre"] = {
306253,
},
["Near Inquisitor Otilia"] = {
306254,
},
["Scorched Feet"] = {
306255,
306275,
313963,
},
["Chamberlain Charges into Cathedral"] = {
306262,
},
["[DNT] Barking"] = {
306264,
306265,
},
["Lord Chamberlain Flying Fast"] = {
306267,
},
["[DNT] Prisoner Tracker"] = {
306270,
},
["[DNT] Spawn Boss"] = {
306271,
306558,
336120,
336130,
336131,
345707,
345708,
346457,
},
["Control Location - Boss Spawn"] = {
306274,
},
["[DNT] Kill Credit: Anima Collector 2"] = {
306276,
},
["Instability Exposure"] = {
306279,
},
["Push Collar [DNT]"] = {
306281,
},
["Lightning Bolt (DNT)"] = {
306285,
},
["Teleport to Accuser Flying in Cathedral"] = {
306286,
},
["Forbidden Ritual"] = {
440306,
440324,
440326,
440606,
440680,
440754,
440913,
440914,
442239,
454778,
1291717,
1291719,
1291720,
1291776,
1291866,
1291902,
1292868,
1292871,
},
["[DNT] Kill Credit: Anima Collector 3"] = {
306291,
},
["[DNT] Kill Credit: Anima Collector 1"] = {
306292,
347626,
},
["Forbidden Mana"] = {
306293,
312367,
},
["Clear Evacuate"] = {
306297,
},
["Cancel Shift Phase"] = {
306302,
},
["Accuser Ritual"] = {
306303,
},
["Ravenous Soul Creature Cosmetics"] = {
306307,
},
["Soul Flay Invisiblity Cosmetic"] = {
306309,
312233,
},
["Ani-Matter Orb"] = {
306316,
320582,
},
["Bolt of Power"] = {
306317,
308959,
308961,
309415,
319682,
327940,
331526,
345389,
345626,
},
["Ping: Huntmaster Banefist"] = {
306320,
},
["Escorting the Accuser"] = {
306329,
306330,
},
["Accuser Trap Visuals [DNT]"] = {
306335,
},
["See Sylvanas RTC Cutscene [ DNT]"] = {
306343,
},
["Summon Area Trigger"] = {
306345,
307889,
308696,
308697,
308698,
308699,
308700,
308701,
340777,
375272,
},
["Anima Extraction"] = {
306346,
321250,
321254,
},
["Knockback Hint (DNT)"] = {
306357,
377541,
},
["Voidcall"] = {
306365,
1221391,
1221395,
1221396,
1239412,
1239413,
1239415,
1244497,
1244498,
1244500,
},
["Cancel: Escorting the Accuser"] = {
306367,
},
["Summon Mindless Animate"] = {
306369,
},
["Madness: Shortsighted"] = {
306370,
},
["Ani-Matter Infusion"] = {
306373,
306416,
306490,
306492,
},
["Shortsighted"] = {
306375,
309895,
309896,
309897,
309898,
},
["Accuser Delivered"] = {
306376,
},
["Extract Anima"] = {
306378,
323973,
323978,
323980,
},
["Cancel: Accuser Trap Visuals"] = {
306379,
},
["Ani-Matter End"] = {
306382,
},
["Ambient Pedestal Ping"] = {
306385,
},
["Consumed Magic"] = {
306386,
306387,
},
["Generic - Eject All Player Passengers"] = {
306390,
},
["Light's Speed"] = {
306396,
},
["Summon Enraged Animate"] = {
306401,
},
["OLD AURA [DNT]"] = {
306411,
},
["Madness: Desynchronized"] = {
306413,
},
["Razor Hill Army Client Scene Aura"] = {
306414,
},
["Named and Shamed"] = {
306415,
306428,
306429,
306430,
310367,
310368,
310369,
310370,
310371,
310372,
310373,
319045,
319048,
319051,
319816,
},
["Bound (DNT)"] = {
306417,
319104,
319171,
},
["Opened"] = {
306420,
},
["Summon Disoriented Animate"] = {
306422,
306518,
306561,
},
["[DNT] Start Conversation"] = {
306425,
332190,
347358,
362031,
363071,
369321,
372698,
374901,
382642,
391879,
398263,
401995,
407109,
408409,
420595,
422825,
431071,
431072,
431073,
431074,
431355,
432435,
433120,
433866,
433924,
434468,
434775,
439176,
446076,
448538,
448540,
450350,
450368,
470496,
473082,
1214527,
1223025,
1223102,
1226580,
1226699,
1226713,
1226716,
1226726,
1226826,
1227647,
1234268,
1235296,
1235759,
1237367,
1237657,
1238934,
1239246,
1239253,
1240139,
1242451,
1244545,
1245753,
1245754,
1248846,
1258487,
1285710,
1285761,
1285771,
1285782,
1285789,
1285796,
1285814,
1285831,
1285832,
1285841,
1285843,
1285848,
1291489,
1294013,
1295005,
1316380,
1317522,
1317523,
1317524,
1317525,
1317526,
1317527,
1317529,
1317530,
1317531,
1317532,
1317533,
1317534,
1317535,
1317536,
1317537,
1317538,
1317539,
1317571,
1317573,
1317575,
1317576,
1317577,
},
["Ani-Matter Newname"] = {
306437,
},
["Guiding the Lost"] = {
306439,
306460,
306461,
306462,
},
["Meet with Sylvanas Credit [DNT]"] = {
306444,
},
["Hive Toss"] = {
306445,
},
["Umbral Mantle"] = {
306447,
},
["Sugar Rush [OLD]"] = {
306449,
},
["Bastion Covenant Member"] = {
306451,
},
["Ookerdooker Elixir"] = {
306468,
306472,
},
["Bearer of the Blessed Mallet"] = {
306469,
},
["Vantus Rune: Wrathion, the Black Emperor"] = {
306475,
306498,
},
["Vantus Rune: The Prophet Skitra"] = {
306476,
306504,
},
["Vantus Rune: Dark Inquisitor Xanesh"] = {
306477,
306503,
},
["Vantus Rune: The Hivemind"] = {
306478,
306502,
},
["Vantus Rune: Vexiona"] = {
306479,
306499,
},
["Vantus Rune: Maut"] = {
306480,
306505,
},
["Vantus Rune: Shad'har the Insatiable"] = {
306484,
306501,
},
["Vantus Rune: Drest'agath"] = {
306485,
306500,
},
["Ritual Obelisk Area Denial"] = {
306493,
},
["Summon Ritual Obelisk"] = {
306495,
},
["Sticky Smack"] = {
306511,
306512,
306514,
},
["Forlorn Howl"] = {
306523,
},
["Delicious Beverage"] = {
306525,
},
["Call of the Alpha"] = {
306527,
},
["Free Mobi"] = {
306528,
},
["Madness: Haunting Shadows"] = {
306531,
},
["Haunting Shadows"] = {
306532,
310173,
},
["Spectral Dash"] = {
306533,
306536,
},
["Shadowy Bolt"] = {
306534,
306537,
},
["Sticky Feet"] = {
306539,
},
["Ping Mobi"] = {
306540,
306549,
306554,
},
["[DNT] Web Spinning"] = {
306547,
},
["[DNT] Spider Tracker"] = {
306557,
},
["Speak with Lenara Credit [DNT]"] = {
306560,
},
["Kyrian Blessing"] = {
306563,
306565,
},
["Purging"] = {
306566,
},
["Maldraxxian Repayment"] = {
306571,
306572,
},
["Gift of Ardenweald"] = {
306573,
306574,
},
["Venthyr's Gratitude"] = {
306575,
306577,
},
["Cancel Summon Yak"] = {
306580,
},
["Leaden Foot"] = {
306583,
},
["Sword Off My Back"] = {
306590,
},
["Blooded Satchel"] = {
306591,
},
["Satchel of Nature's Bounty"] = {
306592,
},
["Venthyr's Coin Purse"] = {
306593,
},
["Offer of Souls"] = {
306594,
342027,
},
["Soul Wipe"] = {
306595,
309696,
},
["Attuned"] = {
306596,
362426,
372195,
459158,
459924,
},
["Unstable Void"] = {
306597,
306603,
306605,
306626,
306628,
306641,
316084,
316085,
316248,
1215163,
},
["[DNT] Remove Attunement"] = {
306598,
},
["Boots of Bellaton"] = {
306604,
},
["Carrying Miscible Ooze"] = {
306606,
},
["Disemboweler's Hook"] = {
306609,
306610,
306611,
},
["Roots of the Dreamtree"] = {
306615,
306623,
},
["[DNT] Dark Sermon 01"] = {
306620,
},
["[DNT] Dark Sermon 02"] = {
306621,
},
["[DNT] Dark Sermon 03"] = {
306622,
},
["[DNT] Talk to Aspirants: Neutral Response"] = {
306624,
},
["Cilice of Denathrius"] = {
306625,
},
["Carrying Mephitic Goo"] = {
306630,
},
["Shield of Serenity"] = {
306633,
},
["Carrying Viscous Oil"] = {
306636,
},
["Mixing Pool"] = {
306640,
306664,
306665,
306666,
306728,
306737,
306741,
306742,
306744,
306781,
306782,
306783,
},
["Void Pool"] = {
306643,
},
["Throw Mephitic Goo"] = {
306648,
},
["Crouching Panther"] = {
306652,
306672,
},
["Throw Miscible Goo"] = {
306657,
},
["Throw Viscous Oil"] = {
306659,
},
["Soul Emanation"] = {
306662,
319811,
358189,
358190,
358192,
},
["Mirror You - Future"] = {
306675,
},
["Mirror You - Past"] = {
306676,
},
["Mirror You"] = {
306677,
306699,
},
["Shadow Boxing"] = {
306680,
},
["[DNT] Positive Ping"] = {
306681,
387749,
},
["[DNT] Neutral Ping"] = {
306683,
},
["Fallen Servants: Vez'okk the Lightless"] = {
306685,
},
["Mirror You - Image"] = {
306686,
306698,
307565,
},
["[UNUSED]Crush!"] = {
306689,
},
["Charged Up!"] = {
306690,
401444,
},
["Living Miasma"] = {
306692,
},
["Purity's Vale"] = {
307066,
307081,
307609,
307740,
},
["Miscible Ooze"] = {
306713,
},
["Mephitic Goo"] = {
306719,
},
["[DNT] Digging Assignment"] = {
306720,
},
["[DNT] Guard Assignment"] = {
306721,
},
["Viscous Oil"] = {
306722,
},
["[DNT] Armory Assignment"] = {
306723,
},
["[DNT] Medic Assignment"] = {
306724,
},
["Healed Ebonhorn"] = {
306725,
},
["Cancel Healed Ebonhorn"] = {
306727,
},
["Burning Cataclysm"] = {
306948,
306949,
306956,
320817,
},
["[DNT] Smash Door"] = {
306743,
},
["Ride the Spider"] = {
306745,
},
["Decimated"] = {
306746,
309860,
365423,
},
["Exit the Spider"] = {
306747,
313121,
},
["Edge glow"] = {
306753,
306754,
306755,
306757,
306759,
306760,
306761,
343487,
1264173,
},
["Soul Scythe"] = {
306771,
327967,
333722,
343593,
343597,
343599,
343601,
343603,
},
["Massive Scythe"] = {
306772,
},
["Rotting Corruption"] = {
383599,
383602,
383603,
383766,
383768,
},
["From Flame"] = {
306778,
},
["Temporary Teleport: Cathedral Interior [DNT]"] = {
306784,
},
["Combat Aura"] = {
306787,
306839,
},
["Temporary Teleport: Accuser's Chamber [DNT]"] = {
306790,
},
["Unexpected Results"] = {
306791,
},
["Temporary Teleport: Cathedral Exterior [DNT]"] = {
306792,
},
["Combat Begin"] = {
306793,
},
["Incite Corruption"] = {
306796,
306855,
308090,
},
["Vile Consumption"] = {
306802,
},
["Z.A.P.S."] = {
306808,
},
["[DNT] Anima Collector Defender Aura"] = {
306809,
},
["Skeleton Cauldron"] = {
306810,
},
["Carry Vial"] = {
306812,
},
["Jared's Script Test Spell"] = {
306815,
},
["[UNUSED]Zapper Disintegration"] = {
306816,
},
["Accuser Conversation"] = {
306826,
},
["Elysian Decree"] = {
312941,
},
["Cancel: Accuser Conversation"] = {
306832,
},
["Combat Event Begin"] = {
306835,
},
["Reckless Aggression"] = {
306844,
},
["[DNT] Pacify - Silence"] = {
306846,
},
["Concentrated Flame Cooldown (DNT)"] = {
306848,
},
["Call Crackling Stalker"] = {
306865,
},
["Call Void Hunter"] = {
306866,
},
["Credit [DNT]"] = {
306868,
306869,
306871,
374759,
404502,
404969,
429905,
452774,
452782,
452784,
452938,
456892,
468293,
470326,
472388,
473271,
473273,
473275,
1215766,
1216054,
1220841,
1231817,
1252034,
1252035,
1252036,
1252037,
1252038,
1252039,
1252040,
1252041,
1252042,
1252043,
1252044,
1259068,
1296042,
1296071,
1296083,
1296084,
},
["Gift of the Void"] = {
306878,
306981,
306983,
306996,
},
["Slug Jump"] = {
306879,
},
["Maintain Summoning Ritual"] = {
306880,
},
["Anima Collector"] = {
324034,
327012,
332864,
336816,
},
["[DNT] Anima Collector"] = {
306885,
},
["Orgrimmar Army Client Scene Aura"] = {
306887,
},
["Madness: Don't Look"] = {
306888,
306889,
},
["Don't Look"] = {
306890,
},
["Blinded"] = {
306891,
},
["Drain Anima"] = {
306892,
319572,
319573,
319574,
319728,
327658,
335856,
335859,
340701,
353988,
354230,
},
["[DNT][UNUSED] Area Trigger"] = {
306897,
},
["An Abyssal Opportunity - Quest Aura (DNT)"] = {
306906,
},
["[DNT] Condition Aura"] = {
306918,
324696,
324697,
},
["Deadsoul Shadows"] = {
306919,
},
["[DNT] 8.2 Hotfix Fixing pacing mission tracking quest not being flagged in 8.1.5 Bug WOW8-107336"] = {
306925,
},
["Noxious Mantle"] = {
306931,
},
["Entropic Mantle"] = {
306933,
},
["Override Energy Bar Color (Umbral)"] = {
306943,
},
["Override Energy Bar Color (Bubbling)"] = {
306944,
},
["Override Energy Bar Color (Entropic)"] = {
306945,
},
["Debilitating Spit"] = {
306946,
306952,
306953,
307350,
307351,
307408,
},
["Phase B End"] = {
306947,
},
["Madness: Dark Delusions"] = {
306954,
306955,
306960,
319653,
},
["Recently Corrupted"] = {
306968,
},
["Gift of the Void (Player Vehicle Record)"] = {
306970,
},
["Madness Bomb"] = {
316197,
},
["Gift of the Void (Maintain Player Vehicle Records)"] = {
306980,
},
["Insanity Bomb"] = {
316224,
},
["Adaptive Membrane"] = {
306988,
306990,
},
["Energy Recharge Phase B"] = {
306998,
},
["Discerning Gaze"] = {
307001,
352172,
},
["Infiltrate"] = {
307002,
457883,
461166,
},
["Maintain Worship"] = {
307004,
},
["Arena Inbounds Marker"] = {
307005,
},
["Death Warg Statue"] = {
307009,
},
["[DNT] Player Count Aura"] = {
307021,
307022,
307025,
370147,
370149,
370154,
410803,
410804,
410805,
414228,
414230,
414234,
415517,
415518,
415519,
415543,
415544,
415545,
},
["[DNT] Controller Periodic"] = {
307027,
410891,
415531,
415535,
432302,
},
["Dark Gateway"] = {
307029,
307043,
},
["Canyon Army Client Scene Aura"] = {
307032,
},
["Summon Fanatical Cultist"] = {
307034,
},
["Canyon Army Client Scene Aura Cancel"] = {
307036,
},
["Summon Sinister Cultist"] = {
307038,
},
["Summon Spellbound Cultist"] = {
307039,
},
["Summon Iron-Willed Cultist"] = {
307040,
},
["Regenerative Mass"] = {
307058,
},
["GGO - Test - Spatial Rift"] = {
307067,
},
["GGO - Test - Spatial Rift - Cast"] = {
307068,
},
["Summon Stonestalker"] = {
307069,
},
["Synthesis"] = {
307071,
307079,
307080,
311018,
},
["Power of the Chosen"] = {
307116,
307141,
316009,
},
["Bobber"] = {
307078,
},
["Dread Slasher"] = {
307082,
307084,
},
["Eternal Cauldron"] = {
307150,
},
["9.0 Professions - REUSE"] = {
307088,
307090,
307091,
},
["Potion of Spectral Agility"] = {
307093,
},
["Potion of Hardened Shadows"] = {
307094,
},
["Potion of Spiritual Clarity"] = {
307095,
},
["Potion of Spectral Intellect"] = {
307096,
},
["Potion of Spectral Stamina"] = {
307097,
},
["Potion of Spectral Strength"] = {
307098,
},
["Waking Stonestalker"] = {
307099,
307226,
},
["Spiritual Anti-Venom"] = {
307100,
},
["Spectral Flask of Power"] = {
307101,
},
["Spectral Flask of Stamina"] = {
307103,
},
["Alchemist's Pouch"] = {
307105,
},
["9.0 Alchemy - Modified Crafting Reagent 02"] = {
307106,
},
["9.0 Alchemy - Modified Crafting Reagent 03"] = {
307107,
},
["9.0 Alchemy - Modified Crafting Reagent 04"] = {
307108,
},
["Controlled Stonestalker"] = {
307113,
},
["Shadowcore Oil"] = {
307118,
},
["Embalmer's Oil"] = {
307119,
321393,
321442,
321444,
},
["Ground Death Blossom"] = {
307120,
},
["Ground Vigil's Torch"] = {
307121,
},
["Ground Widowbloom"] = {
307122,
},
["Ground Marrowroot"] = {
307123,
},
["Ground Rising Glory"] = {
307124,
},
["Ground Nightshade"] = {
307125,
},
["Growth-Covered Tentacle"] = {
307130,
307131,
307178,
307228,
307259,
313130,
313131,
313418,
313419,
313618,
313619,
317344,
317348,
317356,
317484,
},
["Learning N'Zoth's Secrets"] = {
307132,
},
["N'Zoth's Blacksmithing Secrets"] = {
307133,
},
["N'Zoth's Engineering Secrets"] = {
307134,
},
["N'Zoth's Alchemy Secrets"] = {
307135,
},
["N'Zoth's Jewelcrafting Secrets"] = {
307136,
},
["N'Zoth's Leatherworking Secrets"] = {
307137,
},
["N'Zoth's Tailoring Secrets"] = {
307138,
},
["General Draven Trigger 001"] = {
307139,
},
["Shadowghast Ingot"] = {
307142,
307611,
},
["9.0 Transmute: 04"] = {
307145,
},
["9.0 Transmute: 05"] = {
307146,
},
["9.0 Transmute: 06"] = {
307147,
},
["9.0 Transmute: 07"] = {
307148,
},
["9.0 Transmute: 08"] = {
307149,
},
["Mental Cage"] = {
307169,
},
["Void Focus"] = {
307172,
307175,
307176,
307219,
307220,
307221,
},
["Dapper Hat"] = {
307179,
},
["Terrifying Tendril"] = {
307180,
},
["Lovely Flower"] = {
307181,
},
["[DNT] Automaton Caravan"] = {
307182,
},
["Spiritual Alchemy Stone"] = {
307200,
},
["Hivemind Failure Trigger"] = {
307204,
},
["Twilight Decimator"] = {
310225,
310237,
310238,
},
["Cancel Spread Bosses Failed"] = {
307210,
},
["Stack Bosses Failure Prevention Dummy"] = {
307215,
},
["General Draven Trigger 002"] = {
307229,
},
["General Draven Trigger 003"] = {
307230,
},
["Echoing Void"] = {
307236,
1225878,
1225879,
},
["Void Echo"] = {
1239409,
},
["Deathly Shadow's Visage"] = {
307238,
316559,
},
["Farewell Complete"] = {
307239,
},
["Nazjatar Deserter"] = {
307241,
307243,
},
["Nazjatar Deserter - Shard Tracker"] = {
307242,
},
["World State Tracker"] = {
307244,
309017,
},
["Aether Keg"] = {
307252,
},
["Sanity Drain"] = {
307255,
},
["Explorer's Jungle Hopper"] = {
449833,
},
["Madness: Bloodthirsty"] = {
307257,
311344,
},
["Afraid of the Dark"] = {
307261,
430823,
},
["Horrific Hemorrhage"] = {
307270,
},
["Chained Tortured Soul"] = {
307272,
},
["Twitching Eye"] = {
307273,
},
["Eye Stalk"] = {
307276,
307301,
},
["[DNT] Encroaching Shadows (Recently Targeted)"] = {
307280,
},
["Controlling Mine-Bot 5000"] = {
307286,
},
["Reverse Cast Dummy Spell (Current Target)"] = {
307288,
},
["Establishing Connection"] = {
307294,
},
["Stonehead Pickup + Throw Outside (Reverse Cast)"] = {
307295,
},
["Calia Visible"] = {
307298,
},
["Pulling Eyeball Complete"] = {
307300,
},
["Ranger Event"] = {
307302,
},
["Permanent Feign Death [DNT]"] = {
307309,
},
["Traversing the Network"] = {
307310,
308356,
343935,
343936,
343938,
343939,
343940,
343941,
343945,
343946,
},
["Stonehead Pickup (Reverse Cast)"] = {
307321,
},
["Stonehead Pickup + Throw Inside (Reverse Cast)"] = {
307322,
307341,
},
["Stonehead Pickup + Hold (Reverse Cast)"] = {
307324,
},
["Powered by Anima"] = {
307326,
},
["Expel Anima"] = {
307327,
307329,
308003,
324248,
324249,
},
["[DNT] Shadowy Dome State"] = {
307336,
},
["Soulbind: Nadjia the Mistblade"] = {
307337,
345653,
},
["Interconnectedness"] = {
307340,
312810,
},
["[DNT] Mending Amber"] = {
307342,
},
["Release Me (Outside)"] = {
307347,
307348,
343293,
},
["Conversation: Foreman's Rebuttal"] = {
307353,
307360,
},
["[DNT] Credit - Mending Amber"] = {
307355,
},
["Cancel Conversation: Welcome"] = {
307362,
},
["Nadjia the Mistblade is Near"] = {
307363,
},
["Summon Nadjia the Mistblade"] = {
307364,
360338,
},
["Ping Messengers"] = {
307366,
},
["Lesser Aqir Dummy"] = {
307369,
},
["Cosmetic - ChannelCastOmni Breakable (Anima Orb)"] = {
307379,
},
["Potion of Empowered Exorcisms"] = {
307381,
},
["Potion of Phantom Fire"] = {
307382,
},
["Potion of Divine Awakening"] = {
307383,
},
["Potion of Deathly Fixation"] = {
307384,
},
["[DNT] Hive Tracker"] = {
307385,
},
["Forging Letter of Condemnation"] = {
307386,
},
["[DNT] Spawn Queen"] = {
307387,
},
["Enlarged"] = {
307391,
314785,
},
["Enlarging"] = {
307392,
},
["Release Me (Inside)"] = {
307394,
},
["Spiteful Assault"] = {
310315,
311268,
},
["Losing Signal!"] = {
307398,
},
["[DNT] TEMP: Elevator Skip - UP"] = {
307404,
},
["[DNT] TEMP: Elevator Skip - DOWN"] = {
307406,
},
["Emotion Expulsion"] = {
307407,
307409,
},
["[DNT] Small Emotion Spawn"] = {
307412,
},
["[DNT] Big Emotion Spawn"] = {
307413,
},
["LUIS TEST - Enchant"] = {
307414,
},
["Enchant Visual - Test - LIA"] = {
307418,
},
["Flight With Draka"] = {
307422,
332742,
},
["[DNT] Kill Credit: Bell 01"] = {
307428,
},
["[DNT] Kill Credit: Bell 02"] = {
307429,
},
["[DNT] Kill Credit: Bell 03"] = {
307430,
},
["Fleshbeast Spawn In"] = {
307431,
},
["Summon Meerah"] = {
307437,
},
["Meerah is Near"] = {
307439,
},
["Radiant Spark"] = {
312950,
},
["Illusionary Projection"] = {
307445,
313349,
},
["Response"] = {
307446,
307447,
307448,
307498,
307499,
307500,
307503,
307504,
307505,
},
["Attach to Player [DNT]"] = {
307449,
364880,
365564,
365566,
},
["Ability Callout Incineration 01"] = {
307450,
},
["Ability Callout Incineration 02"] = {
307451,
},
["Ability Callout Burning Cataclysm 01"] = {
307455,
},
["Ability Callout  Burning Cataclysm 02"] = {
307456,
},
["Ability Callout Phase B End"] = {
307457,
},
["Ability Callout Phase B Start"] = {
307458,
},
["Carriage Ride Conversation"] = {
307459,
},
["Kills Player 01"] = {
307460,
},
["Consume Mark"] = {
307461,
},
["Kills Player 02"] = {
307462,
},
["Kills Player"] = {
307463,
329868,
329869,
329870,
331419,
331420,
331421,
333414,
333415,
333416,
},
["Kill Credit: Mark of the Amalgamated"] = {
307466,
},
["[DNT] Dark Beer Bubbles"] = {
307468,
},
["Crush & Dissolve Cover"] = {
307469,
},
["Dredging"] = {
307474,
307934,
324206,
329902,
337703,
337872,
337906,
337908,
},
["Achievements Gossip"] = {
307475,
},
["Hold Dredger Vehicle"] = {
307477,
},
["Holding Dredger"] = {
307479,
307926,
},
["Throw Dredger"] = {
307480,
},
["Throw Button"] = {
307481,
},
["[DNT] Decal + Spawn"] = {
307484,
},
["Living Chow Aura"] = {
307487,
},
["Living Chow Periodic Speed Gain"] = {
307489,
},
["Theotar's Entourage"] = {
307508,
309026,
},
["Sanity Lost [DNT]"] = {
307509,
},
["Vulnerable to the Light"] = {
307511,
324682,
},
["Shrouded in Darkness"] = {
307512,
382507,
},
["Overwhelmed by the Light"] = {
307513,
},
["Leveraged Materials"] = {
307515,
},
["Sanitation Mastery"] = {
307517,
},
["Vision Hunter"] = {
307518,
312562,
312583,
312585,
472265,
472266,
472267,
},
["Clear Sight"] = {
307519,
312628,
312629,
472238,
472246,
472248,
},
["Vision Cartography"] = {
307520,
},
["Vision Reorganization"] = {
307525,
},
["Orb Operation Manual"] = {
307527,
470990,
},
["[DNT] Self Periodic Stun"] = {
307534,
319744,
},
["Anima Channel"] = {
307535,
},
["[DNT] Noodle Cart"] = {
307536,
},
["[DNT] Broken Cart"] = {
307538,
},
["Conversation Blocker: Dark Start [DNT]"] = {
307539,
344777,
376628,
},
["Conversation Blocker: Dark End [DNT]"] = {
307541,
},
["Conversation Blocker: Light Start [DNT]"] = {
307542,
},
["Conversation Blocker: Light End [DNT]"] = {
307543,
},
["Summon: Devourer Gorger"] = {
307548,
},
["Summon: Dredger Threats [Venthyr]"] = {
307549,
},
["Remove All Sanity Aura Stacks [DNT]"] = {
307550,
},
["Select Vision"] = {
307551,
},
["Status: 75% Sanity [DNT]"] = {
307554,
},
["Status: 50% Sanity [DNT]"] = {
307555,
},
["Status: 25% Sanity [DNT]"] = {
307556,
},
["Status: 0% Sanity [DNT]"] = {
307557,
},
["Flesh of N'Zoth"] = {
307558,
},
["Acidic Blood"] = {
307561,
},
["Presence of N'Zoth"] = {
307562,
},
["Attack Closest Enemies"] = {
307568,
},
["Open Locked Door"] = {
307570,
},
["Permanent Feign Death (SitGround Anim Kit)"] = {
307573,
},
["Summon: Muckpool Vandal"] = {
307578,
337460,
},
["Boss Absorb Gift"] = {
307579,
},
["Dismiss Pronk [DNT]"] = {
307580,
},
["[DNT] Generic - Kyrian Beam"] = {
307584,
},
["[DNT] Reverse Missile"] = {
307585,
342685,
356396,
1266046,
1266047,
},
["[DNT] Energize Taplist: Minus Mob"] = {
307590,
},
["Bounty of the Grove"] = {
307595,
},
["Overgrown Garden"] = {
307597,
},
["Sun-Drenched Grove"] = {
307598,
307602,
},
["Call Scarab Swarm"] = {
307599,
},
["[DNT] Ping Dredger"] = {
307600,
},
["Call Flyer Swarm Group 1"] = {
307601,
},
["Catch - Hold"] = {
307604,
378806,
},
["Darkening Canopy"] = {
307605,
307612,
},
["Catch - Wait"] = {
307606,
378802,
},
["Inside Carapace (P2-P3)"] = {
307607,
},
["Catch - Search"] = {
307614,
378817,
},
["Inside Carapace (P4)"] = {
307617,
},
["[DNT] Ping Dredgers Objective Complete"] = {
307624,
307924,
},
["Fanatical Ascension"] = {
307625,
310826,
},
["Summon Venthyr Escort"] = {
307626,
307627,
},
["Catch - Throwing"] = {
307628,
378822,
},
["Summon Fae Escort"] = {
307629,
307630,
},
["Summon Necrolord Escort"] = {
307633,
307634,
},
["Quest - Self Stun (2 sec, Hidden)"] = {
307640,
},
["Catch - Impact"] = {
307643,
378823,
},
["Wisdom and Fury"] = {
307647,
},
["Elethium Setting"] = {
307648,
},
["9.0 Blacksmithing - Crafted Reagent 03"] = {
307649,
},
["9.0 Blacksmithing - Crafted Reagent 04"] = {
307650,
},
["Wisdom's Embrace"] = {
307660,
},
["Giving Tree"] = {
307661,
307662,
},
["Ceremonious Breastplate"] = {
307663,
},
["Ceremonious Sabatons"] = {
307664,
},
["Ceremonious Gauntlets"] = {
307665,
},
["Ceremonious Helm"] = {
307666,
},
["Ceremonious Greaves"] = {
307667,
},
["Ceremonious Pauldrons"] = {
307668,
},
["Ceremonious Waistguard"] = {
307669,
},
["Ceremonious Armguards"] = {
307670,
},
["Ceremonious Shield"] = {
307671,
},
["Ceremonious Axe"] = {
307672,
},
["Overwhelming Rage"] = {
307673,
382767,
},
["Ceremonious Mace"] = {
307674,
},
["Ceremonious Rapier"] = {
307675,
},
["Ceremonious Reaper"] = {
307676,
},
["Ceremonious Smasher"] = {
307677,
},
["Ceremonious Claymore"] = {
307678,
},
["Ceremonious Blade"] = {
307679,
},
["Ceremonious Shanker"] = {
307680,
},
["Ceremonious Spear"] = {
307681,
},
["Ceremonious Warglaive"] = {
307682,
},
["[DNT] Inactive"] = {
307693,
},
["Shadowghast Armguards"] = {
307705,
332006,
332041,
338976,
},
["Shadowghast Waistguard"] = {
307706,
332007,
332042,
338975,
},
["Shadowghast Pauldrons"] = {
307707,
332008,
332043,
338974,
},
["Shadowghast Greaves"] = {
307708,
332009,
332044,
338972,
},
["Shadowghast Helm"] = {
307709,
332010,
332045,
338971,
},
["Shadowghast Gauntlets"] = {
307710,
332011,
332046,
338970,
},
["Shadowghast Sabatons"] = {
307711,
332012,
332047,
338969,
},
["Shadowghast Breastplate"] = {
307712,
332013,
332048,
338968,
},
["Prophet's Illusion"] = {
307713,
307714,
307788,
},
["Porous Sharpening Stone"] = {
307717,
},
["Shaded Sharpening Stone"] = {
307718,
},
["Porous Weightstone"] = {
307719,
},
["Shaded Weightstone"] = {
307720,
},
["Laestrite Skeleton Key"] = {
307721,
},
["Raid Assistance"] = {
307726,
},
["Mushroomancer"] = {
307727,
343009,
},
["[DNT] Summon Amber-Mender"] = {
307728,
},
["Tide Barrier"] = {
307731,
307748,
},
["Start Conversation [DNT]"] = {
307734,
374187,
374240,
374279,
375003,
375290,
375780,
376407,
376689,
382943,
398579,
399991,
403004,
418797,
419394,
419439,
419550,
422406,
433479,
433480,
436083,
439080,
439140,
439145,
453353,
453851,
454217,
},
["Force Cast: Max Sanity Lost Auras [DNT]"] = {
307735,
},
["Max Sanity Lost Auras [DNT]"] = {
307736,
},
["Winds of Bastion"] = {
307738,
},
["[DNT] Summon Warrior"] = {
307739,
},
["Command the Grove"] = {
307741,
},
["Amber Mending"] = {
307742,
},
["Teleport Behind Target [DNT]"] = {
307745,
390557,
396357,
},
["Nadjia the Mistblade"] = {
307749,
307755,
},
["[DNT] Transition to Top Temple"] = {
307750,
307751,
307752,
307754,
},
["Network Maintenance"] = {
307753,
},
["Fixate on Tank"] = {
307756,
},
["Mushroom Root Beam"] = {
307757,
},
["Kill Credit: Black Obelisk"] = {
307758,
},
["[DNT] Force Cast: Ping Location"] = {
307762,
},
["Searing Purification"] = {
307763,
},
["Presenting Memories"] = {
307764,
},
["[DNT] Ping Cosmetic Spawns"] = {
307766,
},
["Crowd Spotlight"] = {
307767,
307782,
},
["Saffy Ping"] = {
307768,
},
["Bewildered"] = {
307769,
},
["Stage Spotlight"] = {
307770,
},
["[DNT] Purity Area Trigger"] = {
307774,
},
["Play RTC: Fairy Theft"] = {
307777,
307778,
320758,
},
["[DNT] Ping All Cosmetic Spawns"] = {
307779,
},
["Sleep Now"] = {
307780,
307781,
},
["Salvageable Carcass"] = {
307787,
307789,
327021,
},
["Spirit Sap"] = {
307790,
},
["Name Override: Mad Duke's Parlor"] = {
307791,
},
["Achievements Intro"] = {
307792,
},
["Ping Defenders"] = {
307794,
},
["Check for Living Players"] = {
307796,
320187,
337075,
},
["Archon Fragment"] = {
307797,
307804,
307824,
307830,
308015,
},
["Display"] = {
307798,
334095,
334098,
334115,
334116,
334118,
334121,
334122,
334124,
334125,
334126,
334127,
334164,
334165,
},
["Spirit Drained"] = {
307800,
},
["Archon Fragment Drag Dust"] = {
307801,
},
["Immune Silence/Pacify/No Actions [DNT]"] = {
307813,
},
["Darkening Sphere"] = {
307814,
},
["Cancel Chamber Conversations"] = {
307815,
},
["Archon Fragment - Contribute"] = {
307816,
307825,
},
["Befuddled"] = {
307817,
},
["Maw Cosmetic Aura"] = {
307823,
},
["Archon Fragment - Leap"] = {
307827,
},
["Archon Fragment - Explosion"] = {
307829,
345647,
},
["Servant of N'Zoth"] = {
316587,
},
["No Dancing"] = {
307833,
},
["EotJ: Add Points (100)"] = {
307834,
},
["Outside Carapace (P1)"] = {
307857,
321631,
321632,
},
["Devour Spirit"] = {
387823,
388449,
},
["Ping Greeters"] = {
307862,
320736,
320738,
345185,
},
["Spear of Bastion"] = {
312957,
324497,
324499,
324500,
},
["Temporary Aid"] = {
307886,
},
["Kill Credit: Spirit Drinker"] = {
307888,
},
["[DNT] Ping Pandaren"] = {
307891,
312436,
},
["Hearthstone - Ethereal - TEST"] = {
307896,
},
["Used Mallet"] = {
307898,
},
["Cosmetic Phase"] = {
307899,
326167,
},
["Summon Tubbins [DNT]"] = {
307901,
309011,
309034,
324584,
},
["Gubbins and Tubbins"] = {
307902,
309009,
309033,
},
["Kill Credit: Threat Objective"] = {
307903,
},
["Oppressive Chains"] = {
307909,
},
["Mine-Bot 5000 Self Destruct 02 - Explosion Visual [DNT]"] = {
307910,
},
["Throw Frond [DNT]"] = {
307913,
344771,
404508,
},
["Dark Bonds"] = {
307914,
},
["Kill Credit: Arrived at Dying Tree"] = {
307915,
},
["Play RTC: Dying Tree Arrival"] = {
307916,
307917,
},
["Cancel Hivemind Area Triggers"] = {
307925,
},
["Visectus - Scan for Enemies"] = {
307928,
},
["Static Dredger"] = {
307933,
},
["Shred Psyche"] = {
309680,
},
["Umbral Eruption"] = {
307943,
307944,
308157,
1272130,
},
["Periodic Send Event"] = {
307946,
},
["Throw Gravel [DNT]"] = {
307948,
344772,
},
["Carrying Wolf"] = {
307949,
},
["Summon Fleshsewn Shackler"] = {
307960,
},
["Reconnected"] = {
307965,
324869,
},
["Nullification Blast"] = {
307966,
},
["[DNT] Credit - Object Broken"] = {
307973,
},
["Throw Shroom [DNT]"] = {
307975,
344774,
},
["Summon Steel Sutured Horror"] = {
307979,
},
["Throw Root [DNT]"] = {
307980,
344773,
},
["Throw Thorn [DNT]"] = {
307982,
344775,
},
["Departure"] = {
308001,
333678,
346532,
364788,
386403,
},
["Restore Anima"] = {
308004,
308019,
},
["Anima Anomaly"] = {
308016,
308041,
},
["[DNT] Encased"] = {
308017,
},
["Ruptured Carapace"] = {
308028,
},
["Clear Aura"] = {
308024,
},
["Bubbling Overflow"] = {
308025,
308149,
314735,
315885,
315886,
315888,
},
["[DNT] Klaxxi Mind Meld Sonic Missile"] = {
308032,
},
["Archon Fragment - Glow Missile"] = {
308034,
},
["Essence of Vita"] = {
308035,
},
["Cosmetic - Beer Beam Channel (Dredger Formation)"] = {
308045,
},
["Summon Corl"] = {
308047,
308048,
},
["Soothe Corl"] = {
308050,
},
["Maldraxxus - Build an Abom - Tracking Progress Aura"] = {
308051,
},
["Bootus"] = {
308052,
308053,
308054,
},
["Aqir Infestation"] = {
308058,
},
["Call Master"] = {
308060,
},
["Master's Strike"] = {
308068,
},
["Summon Hanrax Hug'oth"] = {
308069,
308070,
},
["Grave Swipe"] = {
308073,
},
["Infusing Shadows"] = {
308080,
309785,
},
["Apply Disguise"] = {
308081,
},
["Beach Ball"] = {
308082,
308102,
},
["Cancel: Gubbins and Tubbins"] = {
308085,
},
["Cancel All Tea Auras"] = {
308086,
},
["Black Obelisk"] = {
308091,
},
["Wave Event"] = {
308092,
},
["Crashing Inferno"] = {
308097,
},
["Wisdom Ball"] = {
308109,
},
["Bootus Drink!"] = {
308113,
},
["Drink Muck"] = {
308114,
308117,
},
["In Dredger Pool"] = {
308115,
},
["Kyrian Soul"] = {
308116,
},
["Skull On Head"] = {
308119,
},
["Punt Wisdom Ball"] = {
308120,
},
["Summon Savior - Ghost Wolf"] = {
308121,
308122,
},
["Dragging Pod"] = {
308125,
},
["Summon Savior - Faun"] = {
308127,
308128,
},
["Carrying Pod"] = {
308129,
309758,
309764,
309765,
316426,
327928,
352988,
353381,
},
["Add Reinforced Gristle"] = {
308133,
308344,
},
["Add Numbing steel Sutures"] = {
308134,
},
["Add Runescribed Bone"] = {
308135,
308347,
},
["Retrospectre Summon"] = {
308144,
308145,
},
["Light Binding"] = {
308165,
},
["Hivemind"] = {
308166,
313707,
},
["Entropic Buildup"] = {
308167,
308169,
308173,
},
["Mask Vendor Quest Complete"] = {
308180,
},
["Meditate Cosmetic"] = {
308191,
},
["Lost Pyrestone"] = {
308197,
},
["Shadiform Rags"] = {
308202,
},
["Ender Visual"] = {
308213,
},
["Rescue Begins"] = {
308220,
},
["Reinforced Gristle - Visual"] = {
308223,
},
["Trigger Remove Reinforced Gristle"] = {
308224,
},
["Trigger Remove Numbingsteel Sutures"] = {
308225,
},
["Trigger Remove Runescribed Bone"] = {
308226,
},
["Numbingsteel Sutures - Visual"] = {
308230,
},
["Runescribed Bone - Visual"] = {
308231,
},
["Throw Reinforced Gristle"] = {
308232,
},
["Throw Numbingsteel Sutures"] = {
308233,
},
["Throw Runescribed Bone"] = {
308234,
},
["Viewing Memories..."] = {
308235,
},
["Cloak of the Covenant"] = {
308237,
308238,
},
["Witness the Past"] = {
308239,
308243,
320547,
345527,
},
["Empty Pod Wagon"] = {
308240,
},
["GOOOOOOOOOOOOAAAAAAAAAAAALLLLLLLLLLLLLLLLL"] = {
308241,
},
["Teleport: Elysian Hold"] = {
308242,
},
["Rebels on the Road - Quest Accept"] = {
308246,
313219,
},
["Summon Tarragrue"] = {
308251,
308252,
},
["Self Correcting"] = {
308253,
},
["Maldraxxus - Event - Hanarx - Comment Aura"] = {
308257,
},
["Filled Pod Wagon"] = {
308261,
},
["Summon Messana"] = {
308263,
308264,
},
["Destroy Pin"] = {
308267,
},
["Gather Shadows"] = {
308268,
308351,
1262901,
1263593,
},
["Cloak of Ve'nari"] = {
308270,
345014,
345015,
350923,
},
["Ancient Runeblade"] = {
308272,
308273,
},
["Ancient Runeknife"] = {
308274,
308276,
336552,
},
["Entangling Spores"] = {
325094,
},
["Darkened Sky"] = {
1234044,
1234047,
1234049,
1234050,
1234051,
1236294,
1244354,
},
["Add Abomination Skin"] = {
308281,
308331,
},
["Life Pod"] = {
308282,
},
["Ancient Runestaff"] = {
308283,
},
["Cage"] = {
308290,
},
["Beach Ball Toss (Other, Slow)"] = {
308291,
},
["Conversation - Xem'altan's Discovery"] = {
308292,
},
["Trigger Collect Skin"] = {
308293,
},
["Abomination Skin - Visual"] = {
308294,
},
["[DNT] Wait 2 Seconds then Phase Shift"] = {
308297,
308298,
},
["[DNT] Knockback Trigger"] = {
308300,
334185,
334186,
},
["[DNT] Running a Muck Clean Up"] = {
308302,
},
["[DNT] Destroy Visual"] = {
308304,
},
["Summon Imps (Summon)"] = {
308309,
},
["Time Trial Practice"] = {
308312,
308393,
},
["Steel Reinforced Hide Chosen"] = {
308314,
},
["Fire Dissolve Out"] = {
308318,
},
["Add Abomination Head"] = {
308326,
308330,
},
["Dauntless Soul Chosen"] = {
308327,
},
["Trigger Collect Head"] = {
308328,
},
["Choose Reinforced Gristle"] = {
308332,
},
["Choose Numbing Steel Sutures"] = {
308333,
},
["Choose Runescribed Bone"] = {
308334,
},
["Restoring - Cover Spell"] = {
308338,
},
["Beach Ball Catch"] = {
308343,
},
["Add Numbing Steel Sutures"] = {
308345,
},
["Essence Forge"] = {
308348,
308362,
308364,
308379,
308382,
308383,
308384,
},
["Aether Rod"] = {
308350,
308999,
},
["Event - Abom"] = {
308353,
},
["Growth Spurt"] = {
319366,
347526,
347527,
408303,
},
["Serve"] = {
308365,
308370,
},
["Aqir Drone Spawn Visuals"] = {
308367,
},
["Summon Rats"] = {
308368,
308371,
308376,
},
["Daisy"] = {
311796,
},
["Leave the Network"] = {
308372,
343937,
},
["Aberrant Regeneration"] = {
308373,
},
["Flight Conversation"] = {
308374,
},
["Void Infused Ichor"] = {
310670,
310964,
310968,
317989,
317990,
},
["Netherweb"] = {
308385,
},
["Break Shackles"] = {
308386,
308387,
},
["Remove a Stack of Maldraxxus - Build an Abom - Tracking Progress"] = {
308389,
},
["Add Pull the stitches tight"] = {
308391,
308572,
},
["Stitching Pull Complete"] = {
308392,
},
["Pulling Stitches Beam"] = {
308394,
},
["Compiling Memory..."] = {
308396,
},
["Butterscotch Marinated Ribs"] = {
308397,
},
["LUIS TEST - Enchant - Base Visual"] = {
308398,
},
["Spinefin Souffle and Fries"] = {
308400,
},
["Surprisingly Palatable Feast"] = {
308402,
},
["Cinnamon Bonefish Stew"] = {
308404,
},
["Tenebrous Crown Roast Aspic"] = {
308405,
},
["Biscuits and Caviar"] = {
308410,
},
["Candied Amberjack Cakes"] = {
308411,
},
["Meaty Apple Dumplings"] = {
308412,
},
["Iridescent Ravioli with Apple Sauce"] = {
308413,
},
["Pickled Meat Smoothie"] = {
308414,
},
["Banana Beef Pudding"] = {
308415,
},
["Quiethounds"] = {
308416,
},
["Seraph Tenders"] = {
308417,
},
["Smothered Shank"] = {
308419,
},
["Fried Bonefish"] = {
308420,
},
["Sweet Silvergill Sausages"] = {
308425,
},
["Steak a la Mode"] = {
308426,
},
["Void-Tainted Blades"] = {
308438,
},
["Traverse To the Stalks"] = {
308436,
},
["Traverse to The Ring"] = {
308437,
},
["[DNT] Credit: Objective 15"] = {
308441,
},
["Teleport To Target Unit[DNT]"] = {
308447,
},
["Restoration Protocol"] = {
308451,
308453,
308485,
393430,
393561,
},
["Choose the arms"] = {
308461,
},
["Trigger Collect Arm"] = {
308464,
},
["Tempering"] = {
308468,
},
["Kiln Embers"] = {
308471,
},
["Scattering..."] = {
308472,
},
["Add Abomination Arms"] = {
308473,
308477,
},
["Permanent Feign Death (Stun, Untrackable, Immune, WADead01)"] = {
308479,
},
["Permanent Feign Death (Stun, Untrackable, Immune, WADead02)"] = {
308480,
},
["Permanent Feign Death (Stun, Untrackable, Immune, WADead03)"] = {
308482,
},
["Resonating Arrow"] = {
312947,
},
["Sentry In Range [DNT]"] = {
308492,
},
["Unstable Shadows"] = {
422732,
},
["Hidden Damage Absorb"] = {
308503,
},
["Chickened Out"] = {
308528,
},
["Scene (DNT)"] = {
308560,
374268,
374337,
374354,
374359,
375019,
377274,
377528,
385836,
392476,
392925,
457958,
467578,
468054,
473156,
},
["Shadowlands Skinning"] = {
308570,
},
["Trigger Remove Pull the Stitches Tight"] = {
308573,
},
["Cultist Sigil"] = {
308576,
308577,
308578,
},
["Kneeling (DNT)"] = {
308580,
308586,
308587,
308588,
308589,
},
["Visibility (DNT)"] = {
308581,
308583,
308584,
308585,
},
["Illusion: Stinging Sand"] = {
308595,
},
["[DNT] Generic - Void Beam Channel"] = {
308597,
415115,
},
["Slab (DNT)"] = {
308600,
},
["The Anathema's Fate Kill Credit"] = {
308603,
},
["Teleport to Necropolis"] = {
308619,
311805,
345893,
},
["Timewalking Vendor Controller"] = {
308620,
},
["Queue for Timewalking: Firelands"] = {
308623,
},
["Faded Away"] = {
308624,
},
["Magnetic Pulsor Field"] = {
308625,
},
["Staff Cosmetic"] = {
308626,
},
["Kill Credit: Executor of N'Zoth"] = {
308628,
},
["Chained (DNT)"] = {
308642,
308644,
308647,
324228,
324229,
358155,
},
["Clockwork Rockets"] = {
402744,
},
["Magnetic Pulsor Ray"] = {
308649,
},
["Drop Staff"] = {
308650,
},
["Volatile Slurry Visual"] = {
308652,
309724,
},
["Pulling Sword"] = {
308655,
308663,
308666,
333095,
333236,
333237,
333246,
333247,
333248,
333249,
334462,
},
["Repair Toy"] = {
308664,
},
["Anima Infusion"] = {
308671,
309768,
310771,
311637,
313830,
315744,
317160,
317754,
318009,
318340,
318341,
319849,
319882,
320761,
320860,
328197,
330763,
330781,
331918,
332406,
332538,
333074,
334709,
341271,
343386,
343531,
344750,
},
["Shred of Insanity"] = {
308674,
308686,
308711,
308784,
308809,
},
["Magnetic Pulsor Strand"] = {
308678,
},
["Scales of Wrathion"] = {
308797,
},
["Summon Eye of Chaos"] = {
308704,
},
["Pulling Arm"] = {
308683,
308684,
334455,
334457,
},
["Ride Carriage"] = {
308685,
},
["Magnetocapacitor Head Unit"] = {
308691,
308693,
},
["[DNT] Kill Credit: Food or Drink"] = {
308692,
},
["Teleport Outside"] = {
308695,
311199,
},
["Chromatic Shift"] = {
308702,
},
["Illusion: Wraithchill"] = {
308725,
},
["Classic Intro"] = {
308710,
},
["BC Intro"] = {
308712,
},
["Wrath Intro"] = {
308713,
},
["Cata Intro"] = {
308715,
},
["Mists Intro"] = {
308718,
},
["Warlords Intro"] = {
308719,
},
["Legion Intro"] = {
308720,
},
["BfA Intro"] = {
308721,
},
["Ping Anathema - Death"] = {
308722,
},
["Ping Anathema - Relinquish"] = {
308723,
},
["Memory of the Wrathgate"] = {
308724,
},
["Memory of the Worgen"] = {
308727,
},
["Memory of the Goblins"] = {
308732,
},
["Memory of the Fall of the Lich King"] = {
308736,
},
["The Dragon Soul - Act 1"] = {
308737,
},
["The Dragon Soul - Act 2"] = {
308738,
},
["The Dragon Soul - Act 3"] = {
308739,
},
["The Dragon Soul - Act 4"] = {
308741,
},
["Memory of the Siege of Orgrimmar"] = {
308743,
308744,
308745,
},
["Warlord Baron Visual"] = {
308746,
},
["Kala's Slobber Ball"] = {
308747,
},
["Memory of the Defeat of Archimonde"] = {
308749,
},
["Slobber Ball Visual"] = {
308750,
},
["[DNT] Extra Action Button"] = {
308753,
311241,
314752,
327026,
334696,
343905,
454627,
},
["Ritual Cleansing"] = {
308754,
},
["[DNT] Kill Credit: Bathe in Pool"] = {
308755,
},
["[DNT] Kill Credit: Record Your Arrival"] = {
308758,
},
["Consume Shred of Insanity"] = {
308761,
308781,
},
["Searching For Wind-Up Train Wrecker"] = {
308763,
},
["World Shaker"] = {
308768,
308812,
339353,
},
["Uber Lift"] = {
308769,
308789,
336397,
},
["Tank 'Em"] = {
308770,
308772,
308777,
},
["Arena Indicator"] = {
308775,
},
["Kill Credit: Ritual Focus"] = {
308778,
},
["Free Dredger"] = {
308782,
},
["Throw Slobber Ball"] = {
308783,
337218,
},
["Cancel Conversation [DNT]"] = {
308785,
312153,
384176,
417142,
440309,
442735,
442750,
1227971,
1276280,
},
["Transfer Acquired"] = {
308788,
308795,
},
["[DNT] Summon Kyrian Guardian"] = {
308792,
308793,
},
["Faction Controller"] = {
308794,
325164,
},
["Monstrous Effort"] = {
308798,
},
["Hide Crafting Focus"] = {
308800,
},
["[PH] Maldraxxus Covenant Power"] = {
308802,
},
["Mindless Strikes"] = {
330618,
},
["Obsidian Statue"] = {
308805,
},
["[DNT] Player Has Looted A Chest"] = {
308806,
},
["Abomination U.I."] = {
308808,
},
["Summon Prince Renathal"] = {
308815,
309378,
},
["Maintain Summon: Prince Renathal"] = {
308816,
309379,
},
["Bee in a Bottle"] = {
308818,
},
["Thanthaldis - Shadowy Ghost Visual 01 (DNT)"] = {
308822,
},
["Thanthaldis - Shadowy Ghost Visual 02 (DNT)"] = {
308823,
},
["Thanthaldis - Shadowy Ghost Visual 03 (DNT)"] = {
308824,
},
["Thanthaldis  - Shadowy Ghost Visual 04 (DNT)"] = {
308825,
},
["Lift your Weapon"] = {
308826,
308829,
},
["Glimmer From the Past"] = {
308827,
308835,
},
["Temporary Truce"] = {
308828,
},
["Jorek Ironside - Shadowy Ghost Visual 01 (DNT)"] = {
308831,
},
["Jorek Ironside - Shadowy Ghost Visual 02 (DNT)"] = {
308832,
},
["Jorek Ironside - Shadowy Ghost Visual 03 (DNT)"] = {
308833,
},
["Jorek Ironside - Shadowy Ghost Visual 04 (DNT)"] = {
308834,
},
["Prototype Visual"] = {
308836,
},
["In Mind Phase"] = {
308842,
},
["In Physical Phase"] = {
308843,
},
["Vile Emission"] = {
308850,
308851,
},
["Battle Pet Periodic"] = {
308853,
312625,
346589,
1224593,
},
["Summon Quilen Guardian"] = {
308857,
},
["Anima"] = {
308858,
318062,
318070,
318085,
345126,
347718,
347719,
347748,
},
["Rising Winds Kick"] = {
308863,
},
["Ready to Temper Weapon"] = {
308881,
},
["Generic - Spawn Alpha (90%)"] = {
308882,
},
["Void Touched State with Alpha"] = {
308883,
},
["Grasp of the Stonelord"] = {
308886,
},
["Anima-Covered"] = {
308889,
},
["Jagged Chop"] = {
308891,
},
["Desolate Leather"] = {
308895,
},
["Callous Hide"] = {
308896,
},
["Heavy Desolate Leather"] = {
308899,
},
["Caught [DNT]"] = {
308901,
353243,
1251412,
1252153,
},
["[DNT]"] = {
308902,
311808,
464267,
464268,
464269,
464270,
464282,
464306,
464307,
465748,
467614,
468084,
472290,
472904,
472928,
472930,
1224591,
1234567,
1249747,
1249749,
1253794,
1259649,
1259650,
1259792,
1260494,
1261764,
1261821,
1261923,
1261943,
1261983,
1262016,
1262024,
1262723,
1262724,
1263068,
1263089,
1263090,
1263096,
1263612,
1264574,
1264888,
1266169,
1266179,
1266204,
1266303,
1267114,
1269196,
1269975,
1269987,
1270014,
1270069,
1270152,
1270202,
1270332,
1270334,
1270339,
1270493,
1270657,
1270961,
1271445,
1276605,
1277652,
1280053,
1281069,
1281976,
1282229,
1282579,
1282878,
1284479,
1284481,
1285203,
1285436,
1285438,
1285439,
1285440,
1288370,
1289308,
1298308,
1298383,
1298435,
1298436,
1302244,
1302288,
1302557,
1303156,
1303976,
1304013,
1306451,
1306487,
1310159,
1314979,
1314984,
1315026,
1321372,
1321685,
1321693,
1321982,
1328397,
1328398,
1328421,
1328528,
},
["Summon Heirmir"] = {
308909,
308910,
352584,
},
["Devour Manifestation"] = {
309316,
},
["Ball!"] = {
308919,
},
["Wild Holly"] = {
308929,
},
["Kill Credit: Escaped Dying Tree"] = {
308924,
309646,
},
["Play RTC: Dying Tree Exit"] = {
308925,
308926,
},
["Wild Reindeer"] = {
308930,
},
["Tentacle Spawn Cosmetic"] = {
308933,
},
["Ping Fairy"] = {
308934,
309464,
},
["Grasping Madness"] = {
308940,
308943,
},
["Throes of Agony"] = {
308941,
},
["[DNT] Well 1"] = {
308942,
},
["Bag of Snakes"] = {
308944,
308946,
},
["Errant Blast"] = {
308953,
308957,
315388,
315400,
315401,
318901,
},
["Handmade Parasol"] = {
308963,
340430,
},
["Kick Up Dust"] = {
308966,
330405,
},
["Continuous Beatings"] = {
308967,
308970,
1231046,
},
["Dusted"] = {
308969,
330406,
},
["Carrying Parasol"] = {
308974,
},
["[DNT] Absorb Well 1"] = {
308977,
},
["Mount Carrier"] = {
308981,
},
["Riding Carrier"] = {
308982,
},
["Bloody Eruption"] = {
308983,
},
["Cancel Riding Carrier"] = {
308988,
310156,
},
["Carrying Teapot [DNT]"] = {
308989,
},
["Access"] = {
308990,
},
["[DNT] Blood Shield"] = {
308991,
},
["Improve Morale"] = {
309000,
1231048,
},
["[DNT] Well 2"] = {
309002,
},
["Anima Bomb"] = {
309005,
309066,
309294,
322514,
329027,
},
["Hidden Agent"] = {
309007,
},
["Fairy Magic (Cosmetic)"] = {
309012,
},
["Summon Hatchlings"] = {
309014,
309409,
},
["Catch Tastibug"] = {
309016,
},
["Full Steam"] = {
309018,
},
["Stoking"] = {
309019,
},
["Deck Cannon"] = {
309020,
},
["RP Ping"] = {
309022,
},
["Summon: Theotar [DNT]"] = {
309025,
},
["Kill Credit: Get to the Waning Grove"] = {
309027,
},
["Kill Credit: Followed Faun to Cave"] = {
309028,
},
["Blood Channel"] = {
309029,
309058,
},
["Carrying a Hammer"] = {
309036,
},
["Shadowlands Leatherworking"] = {
309038,
309039,
},
["Summon Gubbins [DNT]"] = {
309040,
324768,
324772,
},
["Flying Bee"] = {
309041,
},
["Mindgate"] = {
312127,
},
["Cancel Guardian Aura"] = {
309048,
309542,
},
["Kill Credit: Small Treasure"] = {
309052,
312364,
312899,
319608,
},
["Kill Credit: Large Treasure"] = {
309053,
312363,
316381,
},
["Dire Slash"] = {
309061,
309062,
309063,
},
["Stellar Pylon"] = {
309065,
},
["Drums of Deathly Ferocity"] = {
309173,
},
["Desolate Leather Treads"] = {
309174,
},
["Desolate Leather Vest"] = {
309175,
},
["Desolate Leather Gauntlets"] = {
309176,
},
["Desolate Leather Helm"] = {
309177,
},
["Desolate Leather Leggings"] = {
309178,
},
["Desolate Leather Pauldrons"] = {
309179,
},
["Desolate Leather Waistguard"] = {
309180,
},
["Desolate Leather Armguards"] = {
309181,
},
["Desolate Scale Treads"] = {
309182,
},
["Desolate Scale Vest"] = {
309183,
},
["Desolate Scale Gauntlets"] = {
309184,
},
["Desolate Scale Helm"] = {
309185,
},
["Desolate Scale Greaves"] = {
309186,
},
["Desolate Scale Pauldrons"] = {
309187,
},
["Desolate Scale Waistguard"] = {
309188,
},
["Desolate Scale Armguards"] = {
309189,
},
["Bone Bound Knuckles"] = {
309190,
},
["Desolate Leather Cestus"] = {
309191,
},
["Composite Bow"] = {
309192,
},
["Composite Crossbow"] = {
309193,
},
["Umbrahide Treads"] = {
309198,
332014,
332049,
338980,
},
["Umbrahide Vest"] = {
309199,
332015,
332050,
338979,
},
["Umbrahide Gauntlets"] = {
309200,
332016,
332051,
338981,
},
["Umbrahide Helm"] = {
309201,
332017,
332052,
338982,
},
["Umbrahide Leggings"] = {
309202,
332018,
332053,
338983,
},
["Umbrahide Pauldrons"] = {
309203,
332019,
332054,
338984,
},
["Umbrahide Waistguard"] = {
309204,
332020,
332055,
338985,
},
["Umbrahide Armguards"] = {
309205,
332021,
332056,
338986,
},
["Boneshatter Treads"] = {
309206,
332022,
332057,
338988,
},
["Boneshatter Vest"] = {
309207,
332023,
332058,
338987,
},
["Boneshatter Gauntlets"] = {
309208,
332024,
332059,
338989,
},
["Boneshatter Helm"] = {
309209,
332025,
332060,
338990,
},
["Boneshatter Greaves"] = {
309210,
332026,
332061,
338991,
},
["Boneshatter Pauldrons"] = {
309211,
332027,
332062,
338992,
},
["Boneshatter Waistguard"] = {
309212,
332028,
332063,
338993,
},
["Boneshatter Armguards"] = {
309213,
332029,
332064,
338994,
},
["Unseelie Leather"] = {
309214,
},
["Sinful Leather"] = {
309215,
},
["Necrotic Leather"] = {
309216,
},
["Purified Leather"] = {
309217,
},
["Shadebound Treads"] = {
309230,
},
["Shadebound Vest"] = {
309231,
},
["Shadebound Gauntlets"] = {
309232,
},
["Shadebound Helm"] = {
309233,
},
["Shadebound Leggings"] = {
309234,
},
["Shadebound Pauldrons"] = {
309235,
},
["Shadebound Waistguard"] = {
309236,
},
["Shadebound Armguards"] = {
309237,
},
["Shadowscale Treads"] = {
309238,
},
["Shadowscale Vest"] = {
309239,
},
["Shadowscale Gauntlets"] = {
309240,
},
["Shadowscale Helm"] = {
309241,
},
["Shadowscale Leggings"] = {
309242,
},
["Shadowscale Pauldrons"] = {
309243,
},
["Shadowscale Waistguard"] = {
309244,
},
["Shadowscale Armguards"] = {
309245,
},
["Severed Consciousness"] = {
315163,
315222,
315224,
315263,
},
["Tidebloom Honey"] = {
309298,
},
["Solar Eruption"] = {
309308,
},
["Summon: Sybille [DNT]"] = {
309306,
},
["Carry Open Bottle Crate"] = {
309313,
328844,
341255,
341303,
356178,
},
["[DNT] Ping Chaise Left"] = {
309314,
},
["[DNT] Ping Chaise Right"] = {
309319,
},
["[DNT] Aura 1"] = {
309320,
},
["[DNT] Aura 2"] = {
309321,
},
["Relocation"] = {
463022,
463053,
},
["To the Tree"] = {
309323,
},
["Cancel To the Tree"] = {
309324,
309334,
},
["[DNT] Well Barrier"] = {
309325,
},
["Inhibit Well"] = {
309327,
},
["See Prince at Well 1 (JRC)"] = {
309330,
},
["Prince at Well 1 (JRC)"] = {
309331,
},
["[DNT] Test Aura"] = {
309332,
345719,
1298580,
},
["Previously (DNT)"] = {
309333,
310962,
},
["Shift Phase, Reset and Despawn [DNT]"] = {
309337,
},
["Trigger Event: Well 1 End"] = {
309339,
309340,
},
["Draka Visual"] = {
309351,
309518,
},
["[DNT] Holding Bucket"] = {
309358,
313233,
313465,
},
["Carrying Boar"] = {
309361,
},
["Ambush 1 [DNT]"] = {
309374,
},
["[DNT] Scroll of Remembrance"] = {
309375,
309380,
},
["See Prince at Well 2 (JRC)"] = {
309381,
},
["Vorpalia"] = {
309383,
},
["Into the Maw"] = {
309386,
},
["Guiding Orb Summon"] = {
309393,
},
["Forcecast Port to Location"] = {
309394,
309791,
312131,
312133,
324212,
324213,
334209,
360776,
},
["Port to Necropolis Scouting Loc"] = {
309395,
309792,
},
["Comforting"] = {
309397,
315060,
1232538,
},
["Tirna Rowen Fighting Waves"] = {
309401,
},
["Ping: Animate Warg [DNT]"] = {
309405,
},
["Trigger Event: Well 2 End"] = {
309406,
309407,
},
["Cancel Tirna Rowen Fighting Waves"] = {
309408,
},
["Maintain Summon: Blisterback [DNT]"] = {
309412,
},
["Summon Blisterback [DNT]"] = {
309413,
},
["See Prince at Finale (JRC)"] = {
309414,
},
["Harvester's Inspiration"] = {
309417,
},
["Force Cast: Summon [DNT]"] = {
309419,
309486,
313725,
},
["Mod Phase: Personal - Tithelord"] = {
309421,
},
["Ping: Talk + Ambush [DNT]"] = {
309422,
},
["Unstable Lazuli"] = {
309423,
309425,
},
["Temple of Purity Chosen"] = {
309424,
},
["Daily Bang Visual"] = {
309426,
},
["Ping Krelnor"] = {
309428,
},
["Ambush 2 [DNT]"] = {
309430,
309521,
},
["Hatred Nova"] = {
309435,
309446,
},
["Glyph of Lavish Servings"] = {
309440,
},
["[DNT] Brazier"] = {
309448,
},
["[DNT] Quest Complete: Tap List"] = {
309450,
},
["Ensemble: Vestments of the Eternal Traveler"] = {
309452,
},
["Embiggened"] = {
309455,
},
["Noble Soul: Weary"] = {
309457,
},
["Noble Soul"] = {
309458,
309459,
},
["The Prophet Skitra"] = {
309461,
},
["Costel's Hideout"] = {
309462,
},
["Summon Felstalker and Imp (Summon)"] = {
309468,
},
["Summon Felstalkers (Summon)"] = {
309469,
},
["Summon: Ashgul Loc 1 [DNT]"] = {
309474,
},
["Summon: Ashgul Loc 2 [DNT]"] = {
309475,
},
["Summon Fel Lord and Imps (Summon)"] = {
309478,
},
["Summon Fel Lords (Summon)"] = {
309481,
},
["Summon Pit Lord (Summon)"] = {
309482,
},
["Summon Vorpalia Guardian"] = {
309483,
},
["Vorpalia is Near"] = {
309484,
},
["Summon: Boss Loc 1 [DNT]"] = {
309485,
},
["Ping: Enter Camp [DNT]"] = {
309488,
383029,
},
["[DNT] Messana Ping"] = {
309490,
312385,
},
["Summon Renathal Guardian"] = {
309494,
},
["Renathal is Near"] = {
309496,
},
["Holding Chisel + Gem Work"] = {
309502,
345925,
},
["Force Cast: Maintain Summon [DNT]"] = {
309505,
},
["Maintain Summons: Vulca + Wicklick [DNT]"] = {
309506,
},
["Summon Vulca [DNT]"] = {
309508,
324579,
},
["Teleport: Sinfall"] = {
309509,
309970,
325467,
325758,
325897,
325898,
325900,
325901,
},
["Summon Wicklick [DNT]"] = {
309510,
},
["Clean Up Personal Phase"] = {
309517,
},
["Ambush 3 [DNT]"] = {
309520,
},
["Technique: Glyph of Lavish Servings"] = {
309523,
},
["Shadowlands Gathering"] = {
323316,
},
["Fury of the Firstborn"] = {
309533,
309536,
},
["Enter Camp"] = {
309538,
},
["[DNT] Ride Theonara"] = {
309540,
},
["Group Conversation: Ambush Exit [DNT]"] = {
309541,
348417,
348419,
348421,
},
["Sinfall Lightbeam"] = {
309543,
},
["Controller"] = {
309549,
350893,
366523,
368997,
368998,
370238,
372551,
372763,
372764,
373019,
373021,
374555,
374558,
374587,
374637,
374643,
374644,
374647,
383776,
388411,
388412,
388413,
388467,
388468,
388469,
388471,
388492,
1215880,
1242020,
1255297,
},
["Agthian Spear"] = {
309554,
},
["Anima Drain"] = {
309556,
309560,
315698,
315699,
335334,
335681,
341335,
},
["Sinfall Unlocked"] = {
309558,
},
["[DNT] Placeholder Broadcast"] = {
309564,
},
["Kill Credit: Follow the Fairy"] = {
309570,
},
["Kill Credit: Fairy Caught Up To"] = {
309574,
},
["Evolving Might"] = {
309592,
314893,
},
["Kill Credit: Backup Got to Waning Grove"] = {
309601,
},
["Display Color Override"] = {
309605,
310178,
323466,
331569,
382054,
404575,
408412,
408444,
440590,
1217175,
1224574,
1225230,
1235414,
1236166,
1247531,
1251590,
1289861,
1289862,
},
["Shaded Hearthing"] = {
323929,
},
["Lightless Force"] = {
323932,
},
["Eternal Grace"] = {
324200,
324202,
},
["Ascended Vigor"] = {
324224,
324226,
},
["Sinful Revelation"] = {
324260,
},
["Winter Veil Regalia"] = {
309626,
309692,
309693,
309694,
},
["Celestial Guidance"] = {
324748,
},
["Enchanted Heavy Callous Hide"] = {
309637,
},
["Enchanted Lightless Silk"] = {
309638,
},
["Eternal Crystal"] = {
309645,
},
["Steph Test"] = {
309647,
},
["Tainted Polymorph"] = {
312346,
},
["Anima Golem"] = {
309653,
319865,
},
["Encapsulated"] = {
309660,
311222,
},
["Gift of Storms"] = {
309673,
},
["Shredded Psyche"] = {
309681,
},
["Enlightened Mind"] = {
309683,
309684,
309685,
309686,
},
["Temple of Wisdom Chosen"] = {
309689,
},
["Enlightened Mind: Burdened"] = {
309690,
},
["Any Choice Made Ping"] = {
309695,
321967,
},
["Caustic Coating"] = {
309707,
},
["Gift of Culexwood"] = {
309710,
},
["Summon Militiaman"] = {
309715,
},
["Leading the Charge"] = {
309716,
},
["Darkwing Male Statue"] = {
309722,
},
["Bubbling Slurry Visual"] = {
309725,
},
["Entropic Slurry Visual"] = {
309730,
},
["_JKL - Mod Healing Test"] = {
309734,
},
["[DNT] Cosmetic - Heart State (Lower Visual)"] = {
309737,
},
["Ping Faun"] = {
309738,
313380,
313383,
313940,
},
["Ping Ghost Wolf"] = {
309739,
},
["[DNT] Etherwyrm Anima Suck Channel"] = {
309740,
},
["[DNT] Anima Missile Reverse"] = {
309741,
310987,
},
["Furious Smash"] = {
309744,
385005,
387670,
},
["To the Grotto"] = {
309750,
},
["Cancel To the Grotto"] = {
309751,
309753,
},
["Dangerous Territory"] = {
309754,
},
["Grounded!"] = {
309759,
},
["Cancel Carrying Pod"] = {
309761,
},
["Start Battle RTC [DNT]"] = {
309769,
309770,
},
["Scouting Scope"] = {
309772,
1283791,
},
["Bind with Bug"] = {
309773,
},
["Fel Dribble"] = {
309775,
},
["Void Defilement"] = {
309777,
},
["Lure Composter"] = {
309778,
348365,
},
["Gormling Lure Totem"] = {
309779,
329210,
},
["_JKL - Instant Cast"] = {
309787,
},
["Carry Barrel [Duplicate of 306708]"] = {
309789,
},
["Kill Credit: Void Tear"] = {
309793,
},
["[DNT] Rejuvenate Pod"] = {
309795,
309796,
},
["[DNT] Cancel All \"Balance of Nature\" Auras"] = {
309798,
},
["Permanent Feign Death (Floating)"] = {
309800,
},
["Shadowlands Inscription"] = {
309804,
309805,
},
["Gormlings Lured"] = {
309806,
},
["Jade Spit"] = {
309807,
},
["Queen's Orders"] = {
309808,
},
["Burst of Jade"] = {
309809,
309811,
309813,
},
["Lose Composter"] = {
309814,
},
["Kill Credit: Primal Alkorn Saved"] = {
309815,
},
["Start Conversation / Flag Tracking Quest"] = {
309816,
},
["Shadowlands Alchemy"] = {
309822,
309823,
},
["Shadowlands Blacksmithing"] = {
309827,
309828,
},
["Shadowlands Cooking"] = {
309830,
309831,
},
["Shadowlands Enchanting"] = {
309832,
309833,
},
["Wolf Pounce"] = {
309844,
309845,
},
["[DNT] Ping: Level 01"] = {
309846,
},
["[DNT] Ping: Level 02"] = {
309847,
},
["[DNT] Ping: Level 03"] = {
309848,
},
["[DNT] Decay"] = {
309851,
},
["[DNT] Energize"] = {
309855,
457542,
},
["[DNT] Praetor Self Heal Periodic"] = {
309856,
},
["[DNT] Communicator"] = {
309862,
},
["Composter Wrangler Goal"] = {
309864,
309884,
309885,
},
["Kill Credit: Elder Dunmira Saved"] = {
309867,
},
["Drinking Milk"] = {
309868,
},
["Hatch Early"] = {
309870,
},
["Combat Medicine"] = {
309871,
},
["[DNT] Test Convo"] = {
309872,
},
["Deliver Composter"] = {
309873,
309878,
309879,
},
["[DNT] Dunmira Saved"] = {
309874,
},
["[DNT] Alkorn Saved"] = {
309875,
},
["Periodic Health Check"] = {
309876,
},
["Dunmira Hatched"] = {
309880,
309881,
},
["[DNT] \"Balance of Nature\" Completed"] = {
309888,
},
["Arf my Circuits - BULL-E"] = {
309891,
},
["Goliath Challenger"] = {
309892,
},
["[DNT] Aura Ping Periodic"] = {
309900,
},
["[DNT] Apply Instakill Aura to Taplist"] = {
309902,
},
["[DNT] Kill Me Sequence"] = {
309903,
},
["[DNT] Ping Goliath"] = {
309904,
335157,
},
["Portal Effect: Torghast"] = {
309907,
},
["Anima Overwhelming"] = {
309908,
328010,
348195,
},
["[DNT] Kill Credit + Sanctuary"] = {
309950,
},
["Eye of N'Zoth"] = {
311454,
},
["Forcecast Command Lattice"] = {
309967,
},
["Mend Anima"] = {
309968,
},
["Smoke and Fire"] = {
309969,
},
["Summon the Curator"] = {
309973,
},
["Summon Devahia"] = {
309974,
},
["Summon Tenaval"] = {
309975,
},
["Venthyr Rescue"] = {
309976,
},
["Alkorn Hatched"] = {
309979,
309981,
},
["Gorge Energy"] = {
309985,
309995,
309996,
316336,
},
["Veil of Anguish"] = {
309988,
},
["Piston's Crew"] = {
309989,
},
["Light Cannon Test"] = {
309998,
310002,
},
["Void Corona"] = {
312482,
},
["Faceless Mask of the Burned Bridge"] = {
313413,
313435,
314713,
},
["Faceless Mask of the Long Night"] = {
313416,
313437,
314716,
},
["Faceless Mask of the Dark Imagination"] = {
313415,
313433,
314715,
},
["Light Cannon Channel"] = {
310013,
},
["Walkup Conversation"] = {
310014,
311770,
},
["Charged Bonds"] = {
310018,
310021,
},
["Charged Bonds Scaling"] = {
310020,
},
["Pod Swoop"] = {
310029,
},
["Sunrise"] = {
310031,
},
["Furious Slam"] = {
310032,
310033,
310103,
310104,
361204,
361208,
361288,
361327,
},
["Living Chow Controller"] = {
310035,
},
["Spider Rider"] = {
310038,
},
["Summon a Hand"] = {
310048,
},
["Summon Piston"] = {
310050,
},
["Woodweaving"] = {
310052,
},
["[DNT] Destroy Construct"] = {
310054,
},
["Summon Void Keeper"] = {
310055,
},
["Command Construct"] = {
310056,
},
["Carrying Depleted Pod"] = {
310058,
},
["Cancel Carrying Depleted Pod"] = {
310059,
},
["[DNT] Trigger Wave Event"] = {
310061,
310350,
},
["Carrying Windchaser"] = {
310067,
},
["Untanked Punishment Delay"] = {
310070,
},
["Exotic Goods"] = {
310071,
},
["Mindgrasp"] = {
312209,
315772,
315834,
315876,
316027,
317295,
},
["Cancel AOE Voidwoken"] = {
310074,
},
["Voidwoken Lockout Aura"] = {
310075,
},
["Kill Credit: Composter Herded"] = {
310076,
},
["Ping Docile Composter"] = {
310077,
},
["Spine Eruption"] = {
310078,
310079,
310080,
310081,
310082,
310083,
310090,
456973,
},
["Turning a Profit: Plus 10"] = {
310084,
},
["Turning a Profit: Plus 5"] = {
310086,
},
["Turning a Profit: Plus 20"] = {
310087,
},
["Turning a Profit: Plus 30"] = {
310088,
},
["Shadowy Ghost Visual (Green)"] = {
310091,
},
["[DNT] Kill Credit to Everyone In Phase"] = {
310094,
},
["Windchaser Cleanup"] = {
310096,
},
["Dog Gone"] = {
310097,
},
["Summon Changeling"] = {
310098,
310100,
310101,
310102,
310111,
},
["N'Zoth Phased Cosmetic"] = {
310099,
},
["Gormherd Branch"] = {
333840,
},
["Portal Pump"] = {
310106,
},
["Maintain Throttlebin Gang"] = {
310108,
},
["Void Phase Alpha Out"] = {
310122,
},
["Summon Pod"] = {
310123,
},
["Leaving Pod area"] = {
310125,
},
["Psychic Shell"] = {
310126,
},
["Eternal Hatred"] = {
310130,
310131,
},
["Pod Drop Off"] = {
310132,
},
["Warmode Shift - Saurfang and Alliance [DNT]"] = {
310133,
},
["Dog Gone Aura"] = {
310139,
},
["Soulshape"] = {
321080,
321081,
321119,
321123,
321203,
321204,
326151,
326152,
326153,
326154,
326157,
326158,
326161,
326162,
326165,
326166,
326168,
326169,
326173,
326174,
326178,
326179,
326181,
326182,
326184,
326185,
326186,
326187,
326191,
326192,
326195,
326196,
326197,
326198,
326200,
326201,
326202,
326203,
326204,
326205,
326207,
326208,
326209,
326210,
326212,
326213,
326215,
326216,
333206,
333207,
336693,
349209,
349210,
349212,
349213,
349214,
349215,
349216,
349217,
349218,
349219,
349220,
349221,
349222,
349223,
349225,
349226,
349366,
349573,
349575,
349577,
349580,
349581,
349585,
349586,
349589,
349601,
349602,
349603,
349604,
349605,
349606,
349607,
359903,
359969,
359970,
359971,
359972,
360020,
360021,
360470,
360471,
360475,
360476,
360478,
360479,
360480,
360481,
360483,
360484,
360485,
360486,
360489,
360490,
360491,
360492,
360493,
360494,
360495,
360497,
360499,
360500,
360501,
360502,
360503,
360504,
360505,
360506,
360628,
360629,
360632,
366133,
366134,
366499,
366500,
366501,
366503,
366504,
366505,
366506,
366507,
366508,
366509,
366510,
366511,
366512,
366513,
366516,
366517,
366519,
366520,
366525,
366526,
366528,
366529,
366530,
366531,
366532,
366533,
366534,
366535,
366536,
366537,
367285,
367286,
},
["\"To Tirna Vaal\" - On Arrival Conversation"] = {
310144,
},
["Rune Matching - Easy"] = {
310145,
},
["Rune Matching - Normal"] = {
310147,
},
["Rune Matching - Hard"] = {
310148,
},
["Rune Matching - Hardest"] = {
310149,
},
["Rune Matching - Harderest"] = {
310150,
},
["Rune Matching - Win"] = {
310151,
310152,
310153,
310154,
310155,
310166,
},
["Ping Riders"] = {
310158,
},
["Abyssal Focus"] = {
310160,
},
["Slime Detection"] = {
310161,
313054,
},
["Summon: Crypt Reward 1 [DNT]"] = {
310162,
},
["Summon: Crypt Reward 2 [DNT]"] = {
310164,
},
["Summon: Crypt Reward 3 [DNT]"] = {
310165,
},
["Summon: Crypt Reward 4 [DNT]"] = {
310167,
},
["Summon: Crypt Reward 5 [DNT]"] = {
310168,
},
["Summon: Crypt Reward 6 [DNT]"] = {
310169,
},
["Summon: Crypt Reward 7 [DNT]"] = {
310170,
},
["Summon: Crypt Reward 8 [DNT]"] = {
310171,
},
["Summon: Crypt Reward 9 [DNT]"] = {
310172,
},
["Summon: Crypt Reward 10 [DNT]"] = {
310176,
},
["Manifestation of Fear"] = {
310180,
},
["Flag Tracking Quest: Dunmira Saved"] = {
310187,
},
["Flag Tracking Quest: Alkorn Saved"] = {
310188,
},
["Humble Strength"] = {
310193,
},
["Searching Debris"] = {
310194,
},
["Pod Carry"] = {
310199,
},
["Mirror Teleport: Cathedral Crypts (to House)"] = {
310200,
},
["Barrel Time"] = {
310201,
},
["Digging Escape Tunnel"] = {
310202,
1214187,
},
["Barrels o' Fun"] = {
310209,
},
["Remembery"] = {
310210,
},
["Totemic Matrix"] = {
310212,
310218,
310219,
310220,
310221,
310222,
},
["Deepwater Blossom"] = {
310227,
310232,
},
["Summon Xennir"] = {
310229,
337183,
337184,
},
["Combat Multipliers"] = {
310233,
},
["Conclusion"] = {
310234,
},
["Summon Temel: Inquisitor 1 [DNT]"] = {
310241,
},
["Void Grip"] = {
310246,
310247,
313280,
313291,
1233794,
1233797,
},
["Read Inquisitor Sorin's Sinstone"] = {
310248,
},
["Harvest Anima"] = {
310249,
},
["Exterior"] = {
310250,
},
["Whisper Xennir"] = {
310252,
},
["Turning a Profit: Fel Merchandise Collected"] = {
310253,
},
["Summon Temel: Inquisitor 2 [DNT]"] = {
310258,
},
["Read Inquisitor Petre's Sinstone"] = {
310259,
},
["Summon Temel: Inquisitor 3 [DNT]"] = {
310263,
},
["Read Inquisitor Otilia's Sinstone"] = {
310264,
},
["Summon Temel: Inquisitor 4 [DNT]"] = {
310268,
},
["Read Inquisitor Traian's Sinstone"] = {
310269,
},
["Summon Temel: Inquisitor 5 [DNT]"] = {
310274,
},
["Read High Inquisitor Gabi's Sinstone"] = {
310275,
},
["Summon Temel: Inquisitor 6 [DNT]"] = {
310280,
},
["Read High Inquisitor Radu's Sinstone"] = {
310281,
},
["Summon Temel: Inquisitor 7 [DNT]"] = {
310285,
},
["Read High Inquisitor Magda's Sinstone"] = {
310286,
},
["Summon Temel: Inquisitor 8 [DNT]"] = {
310292,
},
["Read High Inquisitor Dacian's Sinstone"] = {
310293,
},
["[DNT] Soul Ping"] = {
310296,
},
["Summon Temel: Inquisitor 9 [DNT]"] = {
310299,
},
["Read Grand Inquisitor Nicu's Sinstone"] = {
310300,
},
["Summon Temel: Inquisitor 10 [DNT]"] = {
310305,
},
["Read Grand Inquisitor Aurica's Sinstone"] = {
310306,
},
["Volatile Vulnerability"] = {
310309,
},
["Drag Soul"] = {
310312,
},
["Wekemara Pass Threat"] = {
310317,
},
["Corruptor's Gaze"] = {
310319,
310320,
310321,
310334,
310433,
},
["D'yet Disquise"] = {
310336,
310338,
},
["Packed full of Heads"] = {
310337,
},
["Acidic Aqir"] = {
310349,
},
["[DNT] Conversation - First Pack RP"] = {
310344,
},
["Mutterings of Insanity"] = {
310351,
310352,
310359,
310380,
310381,
},
["Inquisitor's Immunity"] = {
310364,
},
["Sacrifice to N'Zoth"] = {
310397,
},
["Ready to Sacrifice"] = {
310400,
},
["[DNT] Ping - Beam Puzzle Backup"] = {
310401,
},
["Devouring Frenzy"] = {
315194,
1264670,
1264678,
1264755,
},
["Tithe Anima"] = {
310408,
319038,
319059,
348597,
},
["Inversion: Shortsighted"] = {
310450,
},
["Inversion: Don't Look"] = {
310451,
},
["Weapons of Order"] = {
312106,
312951,
387179,
387185,
},
["[DNT] Create Bearer Scroll"] = {
310456,
},
["[DNT] Create Watcher Scroll"] = {
310457,
},
["[DNT] Create Collector Scroll"] = {
310458,
},
["[DNT] Clean Up Soul Drag"] = {
310459,
},
["Inversion: Scorched Feet"] = {
310462,
},
["[DNT] Soul Ping End"] = {
310465,
},
["Faerie Sized"] = {
310466,
},
["Faerie Sized - Cancel"] = {
310467,
},
["Cancel Aura: Hunting Inquisitor 01 [DNT]"] = {
310473,
},
["Void Miasma"] = {
310478,
310499,
},
["Nutcracker Grenade"] = {
310484,
},
["Shadow Land Mine"] = {
310485,
321346,
},
["Bomb Bola Launcher"] = {
310486,
},
["Momentum Redistributor Boots"] = {
310490,
322231,
},
["Gravimetric Scrambler Cannon"] = {
310492,
341717,
},
["50UL-TR4P"] = {
310493,
330609,
},
["Dimensional Shifter"] = {
310495,
},
["Electro-Jump"] = {
310496,
321425,
},
["Damage Retaliator"] = {
310497,
321476,
321503,
},
["Cancel Aura: Hunting Inquisitor 02 [DNT]"] = {
310498,
},
["Flexible Ectoplasmic Specs"] = {
310501,
},
["Cancel Aura: Hunting Inquisitor 03 [DNT]"] = {
310503,
},
["Grounded Ectoplasmic Specs"] = {
310504,
},
["Cancel Aura: Hunting Inquisitor 04 [DNT]"] = {
310505,
},
["Cancel Aura: Hunting Inquisitor 05 [DNT]"] = {
310506,
},
["Articulated Ectoplasmic Specs"] = {
310507,
},
["Cancel Aura: Hunting Inquisitor 06 [DNT]"] = {
310508,
},
["Reinforced Ectoplasmic Specs"] = {
310509,
},
["Cancel Aura: Hunting Inquisitor 07 [DNT]"] = {
310510,
},
["Cancel Aura: Hunting Inquisitor 08 [DNT]"] = {
310511,
},
["Cancel Aura: Hunting Inquisitor 09 [DNT]"] = {
310512,
},
["Necrostatic Micro Capacitor"] = {
310513,
339564,
},
["Cancel Aura: Hunting Inquisitor 10 [DNT]"] = {
310514,
},
["Hydrodynamic Accelerators"] = {
310515,
},
["9.0 Engineering - Modified Crafting Reagent 03"] = {
310516,
},
["9.0 Engineering - Modified Crafting Reagent 04"] = {
310517,
},
["Handful of Laestrite Bolts"] = {
310522,
},
["9.0 Professions - REUSE ME"] = {
310523,
},
["Porous Polishing Abrasive"] = {
310524,
},
["Mortal Coiled Spring"] = {
310525,
},
["Wormfed Gear Assembly"] = {
310526,
},
["9.0 Engineering - Reagent 06"] = {
310528,
},
["9.0 Engineering - Reagent 07"] = {
310529,
},
["9.0 Engineering - Reagent 08"] = {
310532,
},
["Optical Target Embiggener"] = {
310533,
321533,
330038,
},
["Infra-green Reflex Sight"] = {
310534,
321532,
329666,
},
["Precision Lifeforce Inverter"] = {
310536,
},
["Shadowlands Engineering"] = {
310539,
310542,
},
["Primal Alkorn Stacks"] = {
310551,
},
["Start Balance of Nature Stacks"] = {
310553,
310558,
310569,
},
["Damage Dunmira"] = {
310559,
},
["Alkorn Deteriorates"] = {
310560,
312863,
},
["Mutterings of Betrayal"] = {
310563,
},
["Azeroth's Radiance"] = {
314819,
319258,
},
["Elder Dunmira Stacks"] = {
310566,
},
["Betrayed"] = {
310567,
},
["Carry Aspirant Tray"] = {
310568,
328840,
338429,
358517,
358539,
},
["[DNT] Heal Dunmira"] = {
310570,
},
["[DNT] Damage Alkorn"] = {
310571,
},
["Cancel All \"Balance of Nature\" Auras"] = {
310572,
312822,
},
["Cancel All Deterioration Auras"] = {
310575,
},
["[DNT] Cancel In Pod Choice Vehicle"] = {
310577,
},
["[DNT] Kill Credit: Prepare the Forge"] = {
310585,
324946,
},
["Subjugating"] = {
310586,
311775,
311848,
330931,
330938,
330948,
},
["Cosmetic Cloak"] = {
310587,
},
["Summon Soul [DNT]"] = {
310589,
310628,
311777,
311788,
311878,
},
["Vigilant Protector"] = {
310592,
310595,
310597,
310599,
310600,
310601,
310602,
},
["[DNT] Raw Material Visual"] = {
310598,
},
["[DNT] Commune with Tirna Vaal"] = {
310612,
},
["Forsworn Disguise"] = {
310616,
},
["Ping Soul Guardians [DNT]"] = {
310618,
},
["Reverse Cast: Ritual Beam [DNT]"] = {
310621,
311995,
},
["Communing with Tirna Vaal"] = {
310622,
},
["Absolving"] = {
310623,
312036,
313783,
321719,
325040,
325560,
329336,
346080,
},
["Commune with Tirna Vaal"] = {
310624,
},
["Reverse Cast: Summon Soul [DNT]"] = {
310626,
},
["Carry Construct Piece"] = {
310630,
312488,
312589,
319398,
319399,
},
["Carry Aspirant Tray With Spool"] = {
310632,
},
["Carry Cloth"] = {
310634,
},
["[DNT] Stack Test"] = {
310636,
},
["[DNT] Kill Credit: Aura Stacks"] = {
310637,
},
["Forge Heat"] = {
310638,
},
["Anima Surge"] = {
310639,
},
["[DNT] Low Heat Warning"] = {
310641,
},
["[DNT] High Heat Warning"] = {
310642,
},
["[DNT] Anima Surge"] = {
310645,
},
["Add Fuel"] = {
310646,
},
["Open Vent"] = {
310647,
},
["[DNT] All Dialogue Cooldown"] = {
310650,
},
["[DNT] Forge Heat Area Restriction"] = {
310651,
},
["Bound Soul [DNT]"] = {
310652,
316770,
317279,
317280,
318404,
319576,
329361,
344901,
346745,
350912,
351354,
},
["Summon Scarabs"] = {
310654,
},
["Animate Primal Alkorn"] = {
310655,
},
["Backup Credit"] = {
310657,
342424,
1242169,
},
["Animate Elder Dunmira"] = {
310658,
},
["Soul Ritual: Soul to Well [DNT]"] = {
310661,
316885,
325557,
},
["Lost Sole Bait"] = {
310663,
},
["Iridescent Amberjack Bait"] = {
310664,
},
["Silvergill Pike Bait"] = {
310665,
},
["Pocked Bonefish Bait"] = {
310666,
},
["Spinefin Piranha Bait"] = {
310667,
},
["Elysian Thade Bait"] = {
310668,
},
["Wreathed Fishing Pole"] = {
310669,
},
["[DNT] Just Right Warning"] = {
310673,
},
["Shadowlands Fishing"] = {
310675,
310676,
},
["[DNT] Cosmetic - Periodic Explosion"] = {
310678,
},
["Girdle of Skulls"] = {
310679,
},
["[DNT] Armor Piece Cosmetic"] = {
310683,
},
["[DNT] Event Interrupt"] = {
310684,
},
["[DNT] Kill Credit: Assist Forgelite"] = {
310685,
},
["Transform [DNT]"] = {
310686,
400593,
431566,
465540,
467096,
},
["Holding Steady"] = {
310687,
},
["Depraved Reversion"] = {
310688,
310691,
310692,
310693,
310694,
310695,
310696,
310697,
310698,
310699,
310703,
},
["Reaping Flames"] = {
310705,
310710,
310711,
311194,
311195,
311202,
311947,
311959,
311964,
},
["Carry Aspirant Tray With Anima Orb"] = {
310702,
},
["Elite Extermination"] = {
310720,
312456,
472241,
1215782,
1215783,
},
["Humble Blessing"] = {
310722,
},
["Trapped Soul [DNT]"] = {
310729,
},
["Summon Abomination - Reset"] = {
310742,
},
["Viewing Memory"] = {
310743,
},
["The Master of Lies"] = {
310747,
},
["Fel Merchandise"] = {
310751,
310759,
},
["Teleport: Durotar"] = {
310752,
},
["Carry Scrolls On Tray"] = {
310757,
},
["[DNT] Challenge Aspirant 01"] = {
310760,
},
["[DNT] Challenge Aspirant 02"] = {
310761,
},
["Depraved Harvest"] = {
310765,
327016,
},
["Call to the Deep"] = {
310766,
},
["Summon Ancient Artifact"] = {
310767,
},
["Disguise Available"] = {
310774,
},
["Stoneborn Can Wake [DNT]"] = {
310778,
},
["Stoneborn Male Statue"] = {
310782,
310978,
319098,
329351,
},
["Pumping Blood"] = {
310788,
310793,
319005,
319006,
},
["Generic Ride Aura Seat 1 with Flight"] = {
310791,
},
["Andira's Patience"] = {
310805,
328074,
},
["The Game Is Afoot"] = {
310812,
},
["You're No Fun!"] = {
310813,
},
["Keeping Conversation"] = {
310816,
},
["Proper Response"] = {
310820,
},
["Spark Reactor"] = {
310827,
},
["Disorienting Strike"] = {
310830,
},
["Charged Weapons"] = {
310835,
},
["Void Trap Ping"] = {
310837,
},
["Solar Sphere"] = {
310849,
},
["Vertical Cloud Ring"] = {
310850,
},
["[DNT] Feign Death - Azerite Shards"] = {
310853,
},
["Summon Faun"] = {
310854,
310867,
313367,
313368,
},
["Coil Carry"] = {
310857,
},
["[DNT] Kill Credit: First Cleansing Completed"] = {
310858,
},
["[DNT] Magni Teleport Out"] = {
310859,
},
["[DNT] Kill Credit: Vesper of Clarity"] = {
310860,
},
["[DNT] Kill Credit: Reflect on Life"] = {
310861,
},
["[DNT] Kill Credit: Don the Vestments"] = {
310862,
},
["Bell Rung"] = {
310864,
},
["Shrouded Cloth Sandals"] = {
310869,
},
["Shrouded Cloth Robe"] = {
310870,
},
["Shrouded Cloth Cape"] = {
310871,
},
["Shrouded Cloth Mittens"] = {
310872,
},
["Shrouded Cloth Hood"] = {
310873,
},
["Shrouded Cloth Pants"] = {
310874,
},
["Shrouded Cloth Spaulders"] = {
310875,
},
["Shrouded Cloth Belt"] = {
310876,
},
["Shrouded Cloth Bracers"] = {
310877,
},
["Grim-Veiled Sandals"] = {
310878,
332030,
332065,
338997,
350378,
},
["Grim-Veiled Robe"] = {
310879,
332031,
332066,
338996,
},
["Grim-Veiled Cape"] = {
310880,
332032,
332067,
338995,
},
["Grim-Veiled Mittens"] = {
310881,
332033,
332068,
338998,
},
["Grim-Veiled Hood"] = {
310882,
332034,
332069,
339000,
},
["Grim-Veiled Pants"] = {
310883,
332035,
332070,
339001,
},
["Grim-Veiled Spaulders"] = {
310884,
332036,
332071,
339002,
},
["Grim-Veiled Belt"] = {
310885,
332037,
332072,
339003,
},
["Grim-Veiled Bracers"] = {
310886,
332038,
332073,
339004,
},
["Shadowlace Footwraps"] = {
310896,
},
["Shadowlace Tunic"] = {
310897,
},
["Shadowlace Handwraps"] = {
310899,
},
["Shadowlace Cowl"] = {
310900,
},
["Shadowlace Trousers"] = {
310901,
},
["Shadowlace Mantle"] = {
310902,
},
["Shadowlace Cord"] = {
310903,
},
["Shadowlace Cuffs"] = {
310904,
},
["Heavy Shrouded Cloth Bandage"] = {
310923,
},
["Shrouded Cloth Bandage"] = {
310924,
},
["Craftsman's Pouch"] = {
310933,
},
["Spellthread Enchant 01"] = {
310941,
310946,
},
["Spellthread Enchant 02"] = {
310942,
310947,
},
["Spellthread Enchant 03"] = {
310943,
310948,
},
["Shadowlands Tailoring"] = {
310949,
310950,
},
["Charged Slam"] = {
310951,
368466,
368714,
},
["Butterfly Friend"] = {
310953,
},
["Permanent Feign Death (Bound, Sitting)"] = {
310955,
},
["Periodic: Cast Missile [DNT]"] = {
310970,
312025,
354470,
},
["Missile: Summon Manifestation [DNT]"] = {
310972,
312026,
354471,
},
["Aether Wake"] = {
310974,
310975,
},
["Summon Manifestation [DNT]"] = {
310977,
312027,
354472,
},
["Random Maw Stuff"] = {
310981,
310982,
},
["Twigin's Wings"] = {
310988,
310989,
310993,
337699,
337700,
347904,
},
["Stand Here"] = {
310990,
1269335,
},
["Cosmetic - ChannelCastOmni Breakable (Revendreth Anima)"] = {
310991,
},
["Twigin's Glide"] = {
310994,
310997,
343514,
},
["Carry Chair"] = {
310995,
},
["Twigin's Landing"] = {
310996,
},
["Basket Trap Sprung"] = {
310998,
311771,
},
["Summon Wig'nit"] = {
310999,
311006,
323307,
323308,
},
["Carry Relics With Kneeling"] = {
311001,
},
["Carry Teapot"] = {
311008,
},
["Cosmetic - Hold Candelabra (Dredger)"] = {
311009,
},
["Discussion Credit"] = {
311011,
311012,
},
["Monstrous Eruption"] = {
311014,
311016,
},
["Summon Spirit Squirrel"] = {
311022,
311024,
328233,
},
["[DNT] Unused"] = {
311026,
},
["Plague Doctor"] = {
311033,
},
["Unspoken Gratitude"] = {
311035,
},
["[DNT] Summon Malfunctioning Gatamatos"] = {
311038,
},
["[DNT] Force Cast Meditation"] = {
311044,
},
["Summon Spirit Otter"] = {
311047,
311048,
},
["Bathing"] = {
311049,
},
["Steadfast Defense"] = {
311052,
},
["Arrive"] = {
311053,
},
["Summon Spirit Cat"] = {
311055,
311056,
},
["Maw Cosmetic"] = {
311057,
313045,
326326,
347433,
},
["Shimmerdusted"] = {
311058,
},
["Summon Spirit Owl"] = {
311059,
311060,
},
["Inspect Basket"] = {
311062,
},
["[DNT] Soul Mirror Cover"] = {
311063,
},
["[DNT] Trigger 01"] = {
311064,
},
["[DNT] Credit Ping"] = {
311067,
},
["Deep Introspection"] = {
311068,
311077,
311079,
},
["Bury"] = {
311069,
},
["[DNT] Summon Wave 01 Creature"] = {
311070,
},
["Crazed Rush"] = {
311074,
311081,
311084,
},
["[DNT] Summon Wave 02 Creature"] = {
311076,
},
["[DNT] Trigger 02"] = {
311078,
},
["Buried"] = {
311080,
},
["[DNT] Trigger 03"] = {
311082,
},
["Kyrian"] = {
311083,
321076,
341774,
},
["Overwhelming Clarity"] = {
311085,
},
["Cancel and Cleanup conversations [DNT]"] = {
311087,
},
["Bury Gorm"] = {
311088,
},
["Dome Controller"] = {
311089,
318797,
318800,
},
["Condensing Void"] = {
311091,
},
["Ping Squirrel"] = {
311092,
326677,
},
["Wall Cling"] = {
311096,
312354,
},
["Cancel Bury Gorm"] = {
311100,
},
["Cancel All Spirit Summons"] = {
311101,
},
["[DNT] Magni Teleport In"] = {
311102,
},
["Minty Fresh Breath"] = {
311103,
},
["Gossamer Laces"] = {
311107,
},
["Ammi Conversation"] = {
311108,
},
["Gotta Dance"] = {
311113,
311773,
},
["Hold Apple"] = {
311114,
},
["Twigin Wing Buffet"] = {
311115,
},
["Just Rescued Spirit Otter"] = {
311118,
},
["Just Rescued Spirit Cat"] = {
311119,
},
["Just Rescued Spirit Owl"] = {
311120,
},
["Serrated Carapace"] = {
311121,
},
["Runesworn"] = {
311125,
},
["Court of Winter"] = {
311126,
},
["Sinfall"] = {
311127,
},
["[DNT] Ping - Sanctuary RP"] = {
311128,
},
["Calming Energy"] = {
311129,
},
["Anima Bolt"] = {
311133,
318221,
319296,
319297,
324526,
327014,
328601,
336768,
},
["Cosmetic - Pouring Liquid"] = {
311134,
316196,
},
["Gatamatos is Near"] = {
311135,
311157,
347859,
},
["Inspect Dreamcatcher"] = {
311136,
},
["Anima Buff"] = {
311137,
},
["Anima Regeneration"] = {
311138,
326540,
330775,
330937,
345563,
},
["Kill Credit: Dreamcatcher Filled"] = {
311140,
},
["Periodic - Credit for filling Dreamcatcher"] = {
311141,
},
["[DNT] Dismiss Gatamatos"] = {
311142,
},
["Cadence Conversation"] = {
311146,
},
["Group 1  Conversation"] = {
311147,
},
["Storm Howl"] = {
436420,
436421,
},
["Group 2  Conversation"] = {
311150,
},
["Group 3  Conversation"] = {
311151,
},
["Group 4  Conversation"] = {
311152,
},
["Group 5 Conversation"] = {
311153,
},
["Clear All Choices"] = {
311154,
},
["[DNT] Summon Gatamatos"] = {
311156,
347860,
},
["Nightmarish Regeneration"] = {
311161,
},
["Mother of Serpents"] = {
311165,
311169,
311170,
311171,
},
["Ornate Chair"] = {
311174,
311175,
},
["Anima Infused"] = {
311179,
324623,
346390,
},
["Defender of Torghast"] = {
311180,
},
["Mirror Teleport: Redelav Tower"] = {
311183,
},
["Cosmetic - ChannelCastOmni Breakable (Venthyr - Sinstone + Anima)"] = {
311191,
},
["Elysian Might"] = {
311193,
},
["Carry Sinstone 1"] = {
311196,
},
["Take me down to Mechagon City"] = {
311204,
},
["Hail to the King!"] = {
311208,
},
["Unified Strength"] = {
311210,
311211,
311212,
311213,
311304,
311306,
313643,
},
["Ring of Cleansing"] = {
311224,
},
["Confiscating..."] = {
311229,
},
["Guiding Orb"] = {
311231,
},
["Lively Eggs"] = {
311242,
},
["[DNT] Cosmetic Area Trigger"] = {
311243,
},
["Guiding Orb Despawn Summons"] = {
311244,
},
["Kalisthene's Grace"] = {
311245,
},
["[DNT] Placeholder RP Ping"] = {
311246,
},
["Placeholder: Covenent Ability"] = {
311251,
},
["Anima Drained"] = {
311253,
311298,
319895,
},
["Coilhead Kill"] = {
311254,
},
["Kill Credit: Dreamcatcher Reached"] = {
311263,
},
["Summon from the Depths"] = {
311266,
},
["Throw Power"] = {
311271,
},
["Collect Power"] = {
311274,
},
["Infested Corpse"] = {
311275,
},
["Treasonous Missive"] = {
311276,
},
["Aether Regeneration"] = {
311277,
},
["Carrying Anima Barrel"] = {
311278,
311286,
},
["Dusting Anima"] = {
311281,
311282,
311283,
311284,
},
["Jenafur"] = {
311289,
},
["Bastion Abomination"] = {
311290,
343929,
},
["Vesper Totem"] = {
312955,
},
["[DNT] Broken Effect"] = {
311294,
},
["Queue for Darkshore (Heroic)"] = {
311301,
},
["[DNT] Broken Floor"] = {
311307,
},
["Inversion: Chased by Shadows"] = {
311312,
},
["[DNT] Summon Tentacle"] = {
311313,
},
["Conversation: Sitting"] = {
311319,
},
["Torment Patterns"] = {
311330,
311334,
311335,
311336,
311395,
},
["Queue for Heroic Battle of Darkshore"] = {
311337,
311341,
},
["Hell Hound Transform"] = {
311346,
311347,
311350,
311352,
311356,
311357,
},
["[DNT] Tentacle Death"] = {
311351,
311353,
},
["Gunn's Flower Crown"] = {
311354,
},
["Void Realm Phase In"] = {
311358,
},
["Getting the Bee Mount"] = {
311359,
},
["Ordering"] = {
311360,
},
["Kill Credit: Eat the Grand Feast"] = {
311365,
},
["Touch of the Corruptor"] = {
311401,
},
["[DNT] Generic - Flying Kyrian Beam Channel"] = {
311374,
336607,
},
["[DNT] Generic - Flying Kyrian Channel Omni"] = {
311375,
},
["[DNT] Generic - Flying Kyrian Channel Directed"] = {
311376,
},
["[DNT] Collapsing"] = {
311377,
311379,
},
["Twilight Emanations"] = {
311378,
311380,
},
["Synchronizing..."] = {
311384,
},
["Collapsing"] = {
311387,
311565,
311620,
420207,
465547,
},
["Madness: Entomophobia"] = {
311389,
311390,
311521,
311524,
311525,
311526,
311527,
},
["[DNT] Channel Anima"] = {
311391,
311393,
},
["Static Wire Beam"] = {
311396,
},
["[DNT] Shock"] = {
311397,
},
["Blade Flourish"] = {
311399,
311400,
},
["Quickened Blood"] = {
311402,
},
["Umbral Ink"] = {
311405,
},
["Luminous Ink"] = {
311406,
},
["Newly Departed Codex"] = {
311408,
},
["Mass Mill Deathblossom"] = {
311413,
},
["Mass Mill Vigil's Torch"] = {
311414,
},
["Mass Mill Widowbloom"] = {
311415,
},
["Mass Mill Marrowroot"] = {
311416,
},
["Mass Mill Rising Glory"] = {
311417,
},
["Mass Mill Nightshade"] = {
311418,
},
["Writ of Grave Robbing"] = {
311423,
311650,
},
["Codex of the Still Mind"] = {
324028,
},
["Tome of the Still Mind"] = {
311425,
321923,
},
["Darkmoon Card of Death"] = {
311441,
},
["[DNT] [REUSE ME] [MTMM]"] = {
311443,
},
["Vantus Rune: Shriekwing"] = {
311445,
311500,
},
["Vantus Rune: Hungering Destroyer"] = {
311446,
311501,
},
["Vantus Rune: Artificer Xy'mox"] = {
311447,
311502,
367123,
367124,
},
["Vantus Rune: Sun King's Salvation"] = {
311448,
311503,
},
["Vantus Rune: Lady Inerva Darkvein"] = {
311449,
311504,
},
["Vantus Rune: The Council of Blood"] = {
311450,
311505,
},
["Vantus Rune: Sludgefist"] = {
311451,
311506,
},
["Vantus Rune: Stone Legion Generals"] = {
311452,
311507,
},
["CC Soul Flay Creature Cosmetics"] = {
311455,
},
["Ace of Putrescence"] = {
311464,
},
["Two of Putrescence"] = {
311465,
},
["Three of Putrescence"] = {
311466,
},
["Four of Putrescence"] = {
311467,
},
["Five of Putrescence"] = {
311468,
},
["Six of Putrescence"] = {
311469,
},
["Seven of Putrescence"] = {
311470,
},
["Eight of Putrescence"] = {
311471,
},
["Ace of Repose"] = {
311474,
},
["Two of Repose"] = {
311475,
},
["Three of Repose"] = {
311476,
},
["Four of Repose"] = {
311477,
},
["Five of Repose"] = {
311478,
},
["Six of Repose"] = {
311479,
},
["Seven of Repose"] = {
311480,
},
["Eight of Repose"] = {
311481,
},
["Ace of Voracity"] = {
311483,
},
["Two of Voracity"] = {
311484,
},
["Three of Voracity"] = {
311485,
},
["Four of Voracity"] = {
311486,
},
["Five of Voracity"] = {
311487,
},
["Six of Voracity"] = {
311488,
},
["Seven of Voracity"] = {
311489,
},
["Eight of Voracity"] = {
311490,
},
["Voracious Haste"] = {
311491,
},
["Ace of the Indomitable"] = {
311492,
},
["Two of the Indomitable"] = {
311493,
},
["Three of the Indomitable"] = {
311494,
},
["Four of the Indomitable"] = {
311495,
},
["Five of the Indomitable"] = {
311496,
},
["Six of the Indomitable"] = {
311497,
},
["Seven of the Indomitable"] = {
311498,
},
["Eight of the Indomitable"] = {
311499,
},
["Summon Ghosts"] = {
311511,
},
["[DNT] Germinating Spore"] = {
311514,
},
["Resuscitation"] = {
311518,
},
["Hit the Switch!"] = {
311519,
},
["Nightmarish Stare"] = {
311520,
311522,
311523,
},
["Seek And Destroy"] = {
311530,
311531,
311534,
311535,
},
["Summon MekkaT"] = {
311542,
},
["Flayed Soul Creature Cosmetics"] = {
311543,
},
["Rain of Blood"] = {
311544,
311545,
311546,
},
["Swinging Axe"] = {
311549,
343592,
343596,
343598,
343600,
343602,
},
["Combat Ping"] = {
311553,
311554,
431854,
436276,
459361,
},
["[DNT] Origination Protocol Image"] = {
311555,
},
["Madness: Volatile Intent"] = {
311560,
},
["Volatile Intent"] = {
311558,
311631,
311638,
},
["[DNT] Summon Minos Mobs"] = {
311559,
},
["[DNT] Summon Nikolon"] = {
311566,
351247,
},
["[DNT] Dummy Ping - Leave Area Trigger"] = {
311567,
},
["[DNT] Dummy Ping - Enter Area Trigger"] = {
311569,
},
["Waking Mekkatorque"] = {
311573,
},
["Damaged Organ"] = {
311577,
},
["Invited"] = {
311578,
},
["[DNT] Personal Phase"] = {
311580,
315286,
321154,
350822,
},
["[DNT] Instantly Despawn Personal Phase"] = {
311582,
},
["[DNT] Force Nearby Players to Send Event"] = {
311585,
311588,
311590,
},
["[DNT] Send Event 02"] = {
311586,
},
["[DNT] Send Event 03"] = {
311587,
},
["[DNT] Send Event 04"] = {
311589,
},
["Void Orb Stalker Visual"] = {
311591,
},
["Void Orb Beam"] = {
311592,
},
["[DNT] Attack of the Dark Kyrian RTC - FTB"] = {
311593,
},
["Vessel of Horrific Visions"] = {
311594,
311597,
311599,
313708,
313710,
},
["[DNT] Attack of the Dark Kyrian RTC"] = {
311595,
},
["[DNT] Formation Selection"] = {
311601,
311604,
311605,
},
["Spawn Psychus"] = {
311609,
},
["Mind's Eye Stalker Transform"] = {
311610,
},
["Showing the Necropolis"] = {
311611,
323907,
},
["Expansion Choice - Alliance"] = {
311616,
},
["Deciphering Lens"] = {
311617,
311618,
311640,
},
["Mind's Eye Teleport"] = {
311621,
},
["Burning Torrent"] = {
311624,
},
["Repose Deck"] = {
333812,
},
["Throw Hefty Coin Sack"] = {
311630,
311635,
},
["Hefty Coin Sack"] = {
311633,
311644,
},
["Mysterious Eye"] = {
311636,
321044,
},
["Dread Wind"] = {
1260720,
},
["Kill Credit: All Gorm Burrows Collapsed"] = {
311642,
},
["Swarming Mist"] = {
337043,
},
["Repair Focus"] = {
311653,
},
["Summon Gorm Matriarch"] = {
311658,
312446,
},
["Swallowed Whole"] = {
311659,
},
["Gorm Matriarch Arrival"] = {
311662,
},
["Cosmetic - Hold Lantern - Breakable (Venthyr)"] = {
311665,
},
["Cancel Shortcut Summon (DNT)"] = {
311669,
344030,
397930,
},
["Summon Dragon Flight"] = {
311670,
397925,
},
["Shortcut Summon (DNT)"] = {
311671,
311779,
311874,
344033,
397926,
},
["Cancel Vehicle Shortcut (DNT)"] = {
311673,
344031,
397929,
},
["Plagueborn Slime"] = {
311675,
311676,
},
["Dragon Aid"] = {
311677,
397924,
},
["Cultist Boss - Arena Visuals"] = {
311679,
},
["Order Search"] = {
311682,
311735,
311739,
323388,
323419,
340772,
340809,
340810,
340820,
340821,
},
["Rune Guardian"] = {
311683,
311693,
},
["Rune Visual Zap"] = {
311684,
},
["Soul Keeper's Column"] = {
311688,
},
["Soul Keeper's Spire"] = {
311689,
},
["Skyjump to Tirisfal Glades"] = {
311694,
},
["Installing Lattice"] = {
311702,
},
["Instructing..."] = {
311710,
},
["Repurposed Plague"] = {
311713,
},
["Take the City"] = {
311718,
},
["Escort Failed"] = {
311719,
},
["Plague Refuse"] = {
311723,
},
["Grant Elixir"] = {
311725,
},
["Fly to Shield Hill (DNT)"] = {
311728,
311729,
},
["Shield Hill Teleport (DNT)"] = {
311737,
},
["Ride Hippogryph (DNT)"] = {
311740,
311741,
311742,
311751,
},
["Empowered Flying [DNT]"] = {
311752,
},
["Empowered Flying - Moving Fast [DNT]"] = {
311753,
},
["Tracking Off"] = {
311754,
311968,
},
["Tracking On"] = {
311755,
311971,
},
["Approaching"] = {
311756,
},
["Warning: Rumbling"] = {
311757,
},
["Trap Self [DNT]"] = {
311762,
317352,
319710,
319929,
},
["House Briarbane"] = {
311768,
},
["Sanity Gain"] = {
311776,
},
["House Primrose"] = {
311781,
},
["House Darkvein"] = {
311782,
},
["House Sourwine"] = {
311783,
},
["House Duskmire"] = {
311784,
},
["House Sinfang"] = {
311785,
},
["Twigin's Vehicle One Enter"] = {
311787,
},
["Shrink and regrow (1 sec)"] = {
311790,
},
["Daisy Movement Aura"] = {
311793,
},
["Accuser Leaves the Crypt"] = {
311797,
},
["Summon Maggot"] = {
311799,
},
["Helpful Advice"] = {
311801,
311802,
311803,
},
["[DNT] Summon Andira"] = {
311804,
312096,
},
["Hear the Announcement"] = {
311817,
},
["Gorm Matriarch Driven Back"] = {
311821,
312654,
312673,
},
["Corrupted Challenger's Bounty"] = {
311822,
311823,
311824,
311825,
311826,
},
["Track Gorm Matriarch"] = {
311827,
311965,
},
["80% Health"] = {
311833,
},
["70% Health"] = {
311834,
},
["60% Health"] = {
311835,
},
["Corrupted Combatant's Bounty"] = {
311838,
311839,
311840,
311841,
311842,
},
["Corrupted Rival's Bounty"] = {
311844,
313403,
313405,
313407,
313411,
},
["Andira is Near"] = {
311846,
312097,
},
["Keeping the Candles Lit"] = {
311847,
},
["Purity Jug"] = {
311851,
},
["Summon Erazmin"] = {
311854,
},
["City Raid Crew"] = {
311855,
},
["Granary Jug"] = {
311858,
},
["Versatile Jewel Cluster"] = {
311859,
},
["Corrupted Elite Bounty"] = {
311860,
},
["Jade Jug"] = {
311862,
},
["Deadly Jewel Cluster"] = {
311863,
},
["Masterful Jewel Cluster"] = {
311864,
},
["Quick Jewel Cluster"] = {
311865,
},
["Versatile Jewel Doublet"] = {
311866,
},
["Straddling Jewel Doublet"] = {
311867,
},
["Deadly Jewel Doublet"] = {
311868,
},
["Masterful Jewel Doublet"] = {
311869,
},
["Revitalizing Jewel Doublet"] = {
325492,
},
["Quick Jewel Doublet"] = {
311871,
},
["Summon Li Li's Kite"] = {
311873,
},
["9.x Jewelcrafting - Cut Prim Stat Gem - STR"] = {
311875,
},
["9.x Jewelcrafting - Cut Prim Stat Gem - AGI"] = {
311876,
},
["9.x Jewelcrafting - Cut Prim Stat Gem - INT"] = {
311879,
},
["Deadly Laestrite Band"] = {
311880,
},
["Quick Laestrite Band"] = {
311881,
},
["Masterful Laestrite Band"] = {
311882,
},
["Versatile Laestrite Band"] = {
311883,
},
["Deadly Sinvyr Ring"] = {
311884,
},
["Quick Oxxein Ring"] = {
311885,
},
["Masterful Phaedrum Ring"] = {
311886,
},
["Versatile Solenium Ring"] = {
311887,
},
["Frisbee Throw"] = {
311889,
311922,
},
["Flexing"] = {
311890,
},
["Ready Up"] = {
311891,
},
["[DNT] Demi Lich Minigame Tracking Aura"] = {
311892,
},
["Void Scarred"] = {
311893,
311912,
311986,
},
["Remove a Stack of Demi Lich Minigame Tracking Aura"] = {
311894,
},
["Set Dressing 1"] = {
311895,
},
["Trigger Remove Candle"] = {
311896,
},
["Light Candle"] = {
311899,
},
["Kill Credit: Gorm Matriarch Final Found"] = {
311900,
},
["Gunn's Favor"] = {
311901,
},
["Deadly Laestrite Choker"] = {
311902,
},
["Quick Laestrite Choker"] = {
311903,
},
["Masterful Laestrite Choker"] = {
311904,
},
["Versatile Laestrite Choker"] = {
311905,
},
["Deadly Sinvyr Necklace"] = {
311906,
},
["Quick Oxxein Necklace"] = {
311907,
},
["Masterful Phaedrum Necklace"] = {
311908,
},
["Versatile Solenium Necklace"] = {
311909,
},
["Set Dressing 2"] = {
311910,
},
["Set Dressing 3"] = {
311911,
},
["Despawn All Souls"] = {
311913,
},
["Listening"] = {
311915,
374669,
374953,
375008,
},
["Fly to Mistmantle (DNT)"] = {
311917,
311918,
},
["Applaud!"] = {
311927,
},
["Mass Prospect Laestrite"] = {
311948,
},
["Mass Prospect Solenium"] = {
311949,
},
["Mass Prospect Oxxein"] = {
311950,
},
["Mass Prospect Phaedrum"] = {
311951,
},
["Mass Prospect Sinvyr"] = {
311952,
},
["Mass Prospect Elethium"] = {
311953,
},
["[DNT] Track Gorm Matriarch"] = {
311955,
},
["Fly to Lea Stonepaw (DNT)"] = {
311956,
311958,
},
["[DNT] Tracking Off"] = {
311961,
},
["[DNT] Tracking On"] = {
311962,
},
["Shadowlands Jewelcrafting"] = {
311967,
311969,
},
["Cancel All Tracking"] = {
311974,
},
["Bound Soul: Kael'thas [DNT]"] = {
311978,
},
["Anchor of Sanity"] = {
311980,
311983,
311987,
},
["Teleport To Current Target [DNT]"] = {
311982,
400070,
1314439,
1314443,
},
["Learn Zen Pilgrimage (DNT)"] = {
311988,
},
["Open Vision"] = {
311992,
311996,
},
["Kill Credit: Foreman Magrok confronted"] = {
311994,
},
["Expansion Choice - Horde"] = {
311997,
343923,
},
["Thorn in Paw"] = {
311999,
312006,
312011,
},
["Ritual Crew [DNT]"] = {
312000,
},
["Summon: The Accuser [DNT]"] = {
312002,
312074,
},
["Summon: Ritualist 1 [DNT]"] = {
312004,
},
["Summon: Ritualist 2 [DNT]"] = {
312005,
},
["Run Away"] = {
312007,
1271950,
1276984,
},
["Maintain Summon: Soul 3 [DNT]"] = {
312009,
},
["Summon Soul 2 [DNT]"] = {
312012,
},
["Summon Soul 3 [DNT]"] = {
312013,
},
["[DNT] Trigger Larion"] = {
312016,
},
["Removing Thorn"] = {
312018,
},
["Maintain Summon: Soul 2 [DNT]"] = {
312020,
},
["Summon Soul 1 [DNT]"] = {
312021,
},
["Summon Soul 4 [DNT]"] = {
312022,
},
["Maintain Summon: Soul 4 [DNT]"] = {
312023,
},
["Portal to Wandering Isles"] = {
312037,
},
["Carrying a Rock"] = {
312038,
344408,
},
["Loyal to Sylvanas"] = {
312041,
},
["Standing with Saurfang"] = {
312042,
},
["One Horde"] = {
312043,
},
["Participating in Rituals [DNT]"] = {
312045,
},
["Q04 Complete [DNT]"] = {
312046,
},
["Hand Over Rock"] = {
312047,
},
["Summon: Ritualist 3 [DNT]"] = {
312048,
},
["Nomi's Vintage"] = {
312055,
},
["Deliver Power"] = {
312052,
},
["Clear Mekka Wake"] = {
312059,
},
["Activate Genny"] = {
312060,
},
["Venthyr Ritualist Disguise"] = {
312061,
312062,
312064,
},
["Venthyr Ritualist Disguise [DNT]"] = {
312065,
},
["Masking Identity"] = {
312066,
},
["Judgment Ritual Crew [DNT]"] = {
312067,
},
["Summon: Soul [DNT]"] = {
312068,
},
["Summon: Inquisitor Traian [DNT]"] = {
312069,
},
["Summon: Judge 1 [DNT]"] = {
312070,
},
["Summon: Judge 2 [DNT]"] = {
312071,
},
["Summon: Judge 3 [DNT]"] = {
312072,
},
["Summon: Judge 4 [DNT]"] = {
312073,
},
["Q05 Complete [DNT]"] = {
312076,
},
["Bone Cargo"] = {
312082,
},
["[DNT] Dismiss Andira"] = {
312092,
},
["Azshara Shackle Visuals"] = {
312094,
},
["Tasty Morsel"] = {
312099,
312311,
312316,
458068,
},
["Azshara Collision"] = {
312100,
312103,
},
["Taxi Nodes (DNT)"] = {
312112,
395968,
},
["Condemning"] = {
312122,
},
["Intercession"] = {
312123,
1270841,
},
["Port to Necropolis Roof"] = {
312132,
},
["Port to Necropolis Command"] = {
312134,
},
["Defunct"] = {
312142,
},
["Holding Bone Spike"] = {
312150,
},
["Speech Heard"] = {
312151,
},
["Combat Phase Aura Two"] = {
312152,
},
["Affirming"] = {
312159,
},
["Summon Ismini"] = {
312161,
313482,
},
["Ride Bomber"] = {
312163,
},
["Cancel Bomber"] = {
312164,
},
["Cancel Aura [DNT]"] = {
312167,
317759,
334038,
335739,
336817,
337941,
343992,
347100,
354515,
368153,
381892,
384635,
392829,
400567,
400828,
406568,
408020,
409543,
412763,
413362,
418470,
421185,
430701,
433994,
446653,
448081,
450159,
453360,
463692,
472577,
1214497,
1215179,
1224272,
1224292,
1224358,
1228269,
1228270,
1228271,
1232339,
1235673,
1237161,
1240496,
1240548,
1240752,
1241645,
1246741,
1250070,
1288971,
},
["Say Goodbye [DNT]"] = {
312170,
},
["Halls of Origination Image"] = {
312171,
316265,
},
["Opened Crypt For Quest [DNT]"] = {
312172,
},
["Atonement Crypts"] = {
312173,
},
["[INTERNAL, DNT] Mana Full"] = {
312177,
},
["[INTERNAL, DNT] Mana None"] = {
312179,
},
["Check For Key [DNT]"] = {
312180,
312181,
},
["Twigin - Ping"] = {
312184,
},
["Destroy All Atonement Crypt Keys [DNT]"] = {
312185,
},
["Twigin's Vehicle Two Enter"] = {
312187,
},
["Summon: Crypt Reward Quest [DNT]"] = {
312188,
},
["Void Orb Impact Cosmetic"] = {
312191,
},
["Twigin Ride"] = {
312192,
312195,
312238,
323349,
334617,
353176,
},
["Ritual of the Fearless"] = {
312193,
},
["[DNT] Flyover/Crowd Client Scene"] = {
312197,
},
["Shackle the Unworthy"] = {
312940,
},
["Il'gynoth's Morass"] = {
312203,
312204,
},
["Wrathion Defeated Teleport"] = {
312206,
312245,
312259,
},
["Call of N'Zoth"] = {
312210,
},
["Nose For Trouble"] = {
312215,
},
["[DNT] Fade In"] = {
312217,
319584,
1281759,
},
["Witness"] = {
312218,
313036,
313037,
},
["Guard Defeated Credit"] = {
312221,
},
["[DNT] Leave Area Trigger"] = {
312223,
},
["Fallen Servants: Therum Deepforge"] = {
312226,
},
["Fallen Servants: Slavemaster Ul'rok"] = {
312228,
},
["Fallen Servants: Overlord Shaw"] = {
312229,
},
["Fallen Servants: Magister Umbric"] = {
312230,
},
["Send Event: Build Temel [DNT]"] = {
312235,
},
["Summon Maggots"] = {
312236,
312240,
313134,
},
["Complete: Cast Other Spells [DNT]"] = {
312239,
},
["Twigin"] = {
312241,
323350,
334619,
353178,
},
["The Mist"] = {
312242,
},
["Amber Hibernation"] = {
312248,
312249,
},
["Inside Carapace (P2-P3 Right Side)"] = {
312250,
},
["Inside Carapace (P2-P3 Left Side)"] = {
312251,
},
["Smoke Shroud"] = {
312266,
},
["Choked by Smoke"] = {
312267,
},
["Search Corpse"] = {
312269,
},
["Activating Mirror"] = {
312270,
},
["Inside Carapace (P2-P3 Center)"] = {
312312,
},
["Summon Pet: Grenich"] = {
312317,
},
["Shadow Creature"] = {
312318,
},
["Summon Pet: Grond"] = {
312319,
},
["Hatchling Slash"] = {
312320,
},
["Scouring Tithe"] = {
312956,
},
["Coalesce Anima"] = {
312608,
},
["Uncontrollably Ravenous"] = {
312329,
},
["Mirror Teleport: House"] = {
312330,
},
["Chain of Command"] = {
312334,
312335,
},
["South Voidwoken Soak"] = {
312337,
},
["Shade Essence-Lure"] = {
312340,
312341,
},
["Wailing Pendant"] = {
312342,
312343,
},
["Shared: Mirror Visuals [DNT]"] = {
312344,
},
["Mirror Teleport: Tower"] = {
312345,
},
["Explosive Shell"] = {
312347,
312349,
312350,
470925,
470953,
},
["King Talk"] = {
312348,
},
["Voidwoken Soak Visual Area Trigger"] = {
312351,
},
["Voidwoken Soak Visuals"] = {
312352,
},
["Soultrapped"] = {
312353,
312357,
},
["Bear Spirit"] = {
312355,
},
["Near Death"] = {
312356,
1250012,
1253905,
},
["Voidwoken Soaks"] = {
312358,
},
["West Voidwoken Soak"] = {
312359,
},
["East Voidwoken Soak"] = {
312361,
},
["Trap Visuals [DNT]"] = {
312362,
315506,
},
["Mirror Teleport: Moat"] = {
312366,
},
["Mirror Teleport: House (From Moat)"] = {
312369,
},
["Make Camp"] = {
312370,
},
["Evil Aura"] = {
312371,
},
["Summon Pet: Gorger"] = {
312373,
},
["Cancel Stun"] = {
312375,
},
["Chained (Devourer) [DNT]"] = {
312377,
},
["Ping Escort"] = {
312387,
},
["Ceiling Cling"] = {
312395,
},
["[DNT] Ping Summon"] = {
312396,
363312,
415786,
444809,
444814,
1249103,
1249150,
1249275,
1249289,
},
["Voidwoken Soak Missile Effect"] = {
312399,
},
["Battle Pet - Generic - Jump Charge Forward [DNT]"] = {
312405,
},
["Leaping Maul"] = {
312407,
312410,
1258460,
1258461,
1258462,
1258463,
1258464,
},
["Anima Core"] = {
312412,
},
["Cancel Soaked Voidwoken"] = {
312416,
},
["Hauling"] = {
312417,
},
["Group Conversation: Ritual 1"] = {
312421,
325566,
},
["Group Conversation: Ritual 2"] = {
312422,
325567,
},
["Rummage Your Bag"] = {
312425,
},
["Venthyr Rituals"] = {
312427,
},
["[DNT] Fog FX"] = {
312432,
},
["Cancel: Venthyr Ritualist Disguise [DNT]"] = {
312433,
},
["Mirror Teleport: Cathedral Crypts (to Crypts)"] = {
312435,
},
["Summon Kota"] = {
312437,
312439,
},
["Inquisitor's Gaze"] = {
312438,
386401,
386402,
386448,
},
["Summon Sha'lor"] = {
312440,
312441,
},
["[DNT] Override Anims"] = {
312442,
},
["[DNT] Yellow Aura"] = {
312445,
},
["[DNT] Friendly Shader + Threat Increase"] = {
312449,
359209,
},
["[DNT] Hostile Shader"] = {
312450,
},
["Cancel Swallowed Whole"] = {
312452,
312453,
},
["Vicious Weapon"] = {
312457,
},
["Improving"] = {
312458,
},
["Reclaim"] = {
312459,
360115,
360965,
361580,
364966,
365970,
365973,
365974,
368684,
368691,
368692,
},
["Bush Cling"] = {
312460,
},
["[DNT] Praetor Transform"] = {
312462,
},
["Escape (DNT)"] = {
312463,
325531,
},
["Stone Tier 2"] = {
312465,
},
["Cosmetic Zap Test"] = {
312471,
},
["Eye Tentacle"] = {
312474,
},
["[DNT] Goliath Transform"] = {
312487,
},
["As Themselves"] = {
312489,
},
["[DNT] Mirror Image Spawn + Shader"] = {
312495,
},
["[DNT] Piing Tol'Vir"] = {
312501,
},
["Captured Cudgelface"] = {
312503,
},
["Summon Ravenous Mite"] = {
312505,
},
["Conversation Music [DNT]"] = {
312506,
},
["Cudgelface Run"] = {
312507,
},
["[DNT] Pheromone Trail Engaged"] = {
312509,
},
["[DNT] Covered in Pheromones"] = {
312510,
},
["Sonic Attack"] = {
312511,
312512,
312513,
},
["Covered in Pheromones"] = {
312514,
312579,
312581,
312663,
312664,
312665,
312667,
312668,
312669,
384066,
},
["N'Zoth"] = {
312521,
316763,
},
["Ping - Nit"] = {
312525,
},
["Infused Flesh"] = {
312532,
312598,
},
["Runic Etchings"] = {
312533,
312536,
},
["Hungering Anima"] = {
312535,
312538,
312539,
},
["[DNT] Void Channel Omni"] = {
312540,
},
["[DNT] Void Channel Directed"] = {
312543,
},
["Symbiotic Essence"] = {
312547,
312610,
},
["Satchel of the Hunt"] = {
312549,
312604,
312606,
313068,
313069,
348041,
348042,
357815,
357816,
359122,
},
["Unnatural Claws"] = {
312552,
312601,
313012,
},
["Bitten Hand"] = {
312590,
},
["Good Dog"] = {
312592,
},
["Dust in the Stormwind"] = {
312593,
},
["Visions Mastery"] = {
312594,
},
["Change Scenario Step"] = {
312599,
},
["Ambience (DNT)"] = {
312605,
},
["Summon Orb"] = {
312611,
312613,
313025,
1217016,
},
["Void Energies"] = {
1245067,
},
["Summoned Void Orb"] = {
312615,
},
["Cancel All Pheromone Stacks"] = {
312618,
},
["In Hall of Beasts"] = {
312623,
},
["Pool of Muck"] = {
312627,
312635,
312636,
},
["Muck"] = {
312630,
312660,
},
["Carrying a Automaton"] = {
312639,
},
["Begin Act 1, Xavius"] = {
312641,
},
["Ravenous Swarm"] = {
443507,
1234826,
1234827,
1250079,
},
["Begin Act 2, Gul'dan"] = {
312651,
},
["[DNT] Ping Slime"] = {
312652,
},
["[DNT] Hungering"] = {
312653,
},
["Hop Down"] = {
312655,
},
["[DNT] Standing Army"] = {
312656,
},
["[DNT] Emberward Lightbeam"] = {
312659,
},
["Stygian Victuals"] = {
312670,
312671,
312672,
},
["Begin Act 3, Kil'jaeden"] = {
312675,
},
["In Between Travel (old, do not use)"] = {
312689,
},
["Cancel Ghost Wolf Summon"] = {
312704,
},
["Cancel Faun Summon"] = {
312705,
},
["Dispel Illusion Visual"] = {
312708,
},
["Call Flyer Swarm"] = {
312710,
},
["Call Flyer Swarm Group 2"] = {
312711,
},
["[DNT] Ping Captive"] = {
312713,
1223335,
},
["Void Tentacle"] = {
312720,
473288,
},
["Psychic Reverberations"] = {
312721,
},
["Replica of Knowledge"] = {
313046,
},
["[DNT] Generic Life Burden Shader"] = {
312726,
},
["[DNT] Create Conversation: Speak to Fotima"] = {
312728,
},
["Summon Void Tentacle"] = {
312729,
312730,
},
["Discharge (DNT)"] = {
312731,
},
["Begin Act 4, Argus"] = {
312736,
},
["Invitation of the Master"] = {
312740,
},
["Forge Letter [DNT]"] = {
312746,
},
["Call Nightmare"] = {
312747,
},
["Residual Anima"] = {
312748,
},
["Unburden"] = {
314342,
321046,
333751,
348559,
},
["Draw Nightmare"] = {
312750,
},
["PH Phalynx"] = {
312756,
},
["PH Epic Phalynx"] = {
312758,
},
["[DNT] Kill Credit: Assist Helene"] = {
312760,
},
["Gilded Prowler"] = {
312772,
},
["[DNT] Ring Bell Large"] = {
312780,
},
["Cancel Feign Death"] = {
312781,
},
["Convergence"] = {
312784,
},
["Cosmetic - Levitate Books - Breakable (Venthyr)"] = {
312786,
},
["Holding Platter"] = {
312791,
},
["Sludge lob"] = {
312792,
312819,
312850,
},
["[DNT] Ring Bell Medium"] = {
312797,
},
["[DNT] Ring Bell Small"] = {
312798,
},
["[DNT] Despawn Clones"] = {
312800,
403354,
418822,
},
["[DNT] Maw Teleport"] = {
312801,
312802,
},
["Fire ze Missile!"] = {
312803,
},
["Fragmentation"] = {
336398,
377628,
377634,
401152,
},
["Disconnect from Tirna Vaal"] = {
312812,
},
["Aerial Mail"] = {
312817,
},
["Sludge Lob"] = {
312821,
},
["[DNT] Eject"] = {
312825,
343542,
},
["[DNT] Mograine Ping"] = {
312829,
},
["[DNT] Chuain Ping"] = {
312834,
},
["Sifted Loot"] = {
312835,
312837,
312838,
},
["Anamnestic Memories"] = {
312840,
312841,
312847,
},
["[DNT] Life Burden Channel"] = {
312846,
},
["Cosmetic - UseStanding Breakable (Anima)"] = {
312848,
},
["Concentric Reverberations"] = {
312854,
312856,
312857,
312858,
312860,
},
["Searching Mailbox"] = {
312859,
312881,
},
["[DNT] Generic Life Burden Shader (Large Creatures)"] = {
312861,
},
["Dunmira Deteriorates"] = {
312864,
312865,
},
["Summon Drones Periodic"] = {
312868,
},
["Summon Drones"] = {
312869,
1285810,
},
["[DNT] Out of Combat"] = {
312870,
},
["[DNT] In Combat"] = {
312871,
312938,
},
["Bubbling Sludge"] = {
312874,
},
["Kill Credit: Portal Summons"] = {
312876,
},
["Dispel Effects"] = {
312877,
},
["Bubbling Sludge - Ping"] = {
312878,
},
["Maintain Summons: Taxi"] = {
312880,
},
["Summon: Taxi"] = {
312882,
},
["Skeleton Pinkie"] = {
312890,
},
["Trigger Self and Plagueborn Slime"] = {
312892,
},
["[DNT] Observer Base"] = {
312894,
},
["Mastercraft"] = {
312896,
},
["Volatile Augury"] = {
312897,
312901,
},
["[DNT] Abandon Spell"] = {
312898,
319586,
},
["[DNT] Void Channel Epic"] = {
312903,
},
["[DNT] Send Event: Stop 01"] = {
312904,
},
["[DNT] Send Event: Stop 02"] = {
312905,
},
["[DNT] Send Event: Stop 03"] = {
312906,
},
["Work in Progress"] = {
312907,
},
["Emergency Failsafe"] = {
312916,
313010,
396112,
396114,
},
["Escort Steward"] = {
312918,
},
["Conversation - Alleria & Arator - Player Enters Cathedral"] = {
312921,
},
["Combat Analysis"] = {
312923,
313424,
},
["Hyper Organic Light Originator"] = {
312924,
313514,
313531,
313535,
317121,
317730,
351978,
351985,
},
["Fake Xavius Credit [DNT]"] = {
312925,
},
["In the Spotlight"] = {
312926,
},
["Act 1, Begin!"] = {
312929,
},
["Act 1 ongoing [DNT]"] = {
312935,
},
["Cancel Xavius Exclusion Aura [DNT]"] = {
312937,
},
["Tentacle Spawn"] = {
312939,
},
["Act 2 ongoing [DNT]"] = {
312943,
},
["Act 2, Begin!"] = {
312945,
},
["Fake Gul'dan Credit [DNT]"] = {
312948,
},
["Cancel Gul'dan Exclusion Aura [DNT]"] = {
312949,
},
["Boon of the Ascended"] = {
312953,
},
["Echoing Reprimand"] = {
312954,
375912,
375913,
375914,
375915,
375916,
385616,
470669,
470671,
470672,
},
["Revelation of the Lost"] = {
312958,
},
["Act 3 ongoing [DNT]"] = {
312959,
},
["Act 3, Begin!"] = {
312960,
},
["Cancel Kil'jaeden Exclusion Aura [DNT]"] = {
312961,
},
["Fake Kil'jaeden Credit [DNT]"] = {
312962,
},
["A Gift"] = {
312963,
},
["Absorbant Slime"] = {
312967,
312968,
},
["Act 4, Begin!"] = {
312969,
},
["Act 4 ongoing [DNT]"] = {
312970,
},
["Cancel Argus Exclusion Aura [DNT]"] = {
312972,
},
["Fake Argus Credit [DNT]"] = {
312974,
},
["Extinguished Soul"] = {
312975,
},
["My Island"] = {
312976,
},
["Taking a Bow"] = {
312977,
},
["Freed Soul"] = {
312980,
323862,
326285,
326289,
326290,
326291,
},
["Take a Bow!"] = {
312981,
},
["Summon: Mite [DNT]"] = {
312982,
},
["Prisoner Cart"] = {
312984,
},
["Collar of Teeth"] = {
312985,
312986,
},
["Mind's Eye Backing"] = {
312989,
},
["[DNT] Add Covenant Ability"] = {
312994,
},
["Interact Forbidden Books [DNT]"] = {
312995,
},
["Unstable Nightmare"] = {
313002,
313003,
313077,
313133,
316035,
},
["[DNT] Grant Covenant Ability"] = {
313006,
},
["Fiery Beak"] = {
313014,
},
["Recently Failed"] = {
313015,
},
["Summoned Solar Orb"] = {
313018,
},
["Summon Solar Orb"] = {
313023,
313028,
},
["Flash Fangs"] = {
313026,
},
["Deteriorating"] = {
313032,
313038,
},
["Void Portal Despawn"] = {
313034,
412726,
},
["[DNT] Ritual"] = {
313044,
313969,
382269,
},
["Summon Primrose"] = {
313047,
313313,
347735,
},
["Maintain Summon: Primrose"] = {
313048,
},
["Brazier Anima Visual [DNT]"] = {
313049,
},
["World Smash"] = {
313050,
313051,
},
["Faerie's Blessing"] = {
313053,
},
["Camp Location"] = {
313055,
},
["Faerie Wings"] = {
313056,
331325,
},
["Anima Lure: Set World State [DNT]"] = {
313059,
},
["Carrying Remnant of Light"] = {
313064,
},
["Light Impalement"] = {
313065,
},
["Elya Talks"] = {
313070,
},
["Idee Talks"] = {
313071,
},
["Pegi Talks"] = {
313072,
},
["Quimby Talks"] = {
313073,
},
["Flouresce Talks"] = {
313074,
},
["Stuard Talks"] = {
313075,
},
["Summon Marrowbore King"] = {
313076,
},
["Maintain Pod"] = {
313078,
},
["Pod Home"] = {
313080,
},
["Zone Yell [DNT]"] = {
313083,
},
["Swarm Attack"] = {
313084,
313086,
},
["Carrying Spike"] = {
313098,
},
["[DNT] Periodic Ping Self"] = {
313099,
313100,
},
["Poisonous Sting"] = {
313105,
313616,
1296003,
},
["Healing Vial"] = {
317821,
},
["Carry Aspirant Tray With Tiny Fruit Pile"] = {
313115,
328847,
},
["[DNT] Carry Crate Dynamic"] = {
313120,
},
["Fighting the Mask"] = {
313122,
},
["Carry Anima Canister"] = {
313123,
323986,
},
["Control Point Flags"] = {
313126,
},
["Mindless"] = {
313129,
313935,
},
["Spawn Hammer"] = {
313138,
},
["Forgeflame"] = {
313140,
313141,
},
["Cacaphonous Strike"] = {
313143,
313144,
313145,
},
["\"Always Room for Improvement\" - On Arrival Conversation"] = {
313147,
},
["Healing Rays"] = {
313151,
313152,
},
["Carry Aspirant Tray With Clamps"] = {
313163,
},
["Disable Hard Mode"] = {
313164,
},
["Run (Anim Replacement)"] = {
313165,
},
["Spontaneous Fury"] = {
313188,
},
["Conversation: Escort Start [DNT]"] = {
313178,
376645,
},
["[DNT] Skybox"] = {
313179,
328755,
},
["Conversation: Animate Warg [DNT]"] = {
313180,
},
["\"Eyes Are On You\" Accept Conversation"] = {
313181,
},
["Conversation: View Asylum [DNT]"] = {
313183,
},
["Conversation: Enter Camp [DNT]"] = {
313185,
},
["In Ambush Phase"] = {
313192,
313214,
},
["Cancel All Maw Ambush Auras"] = {
313196,
},
["Hysterical Outburst"] = {
313199,
},
["Rebels on the Road"] = {
313218,
},
["[DNT] Clear Buff Bot Buffs"] = {
313221,
},
["Group Warning: Theotar Disappears [DNT]"] = {
313223,
},
["Terror of the Deep"] = {
313231,
},
["Force Target's Party to Cast Spell Points 0 [DNT]"] = {
313234,
344778,
},
["Cloak Rank [DNT]"] = {
313236,
313237,
313238,
1216620,
1216622,
},
["Images of Absolution"] = {
313239,
},
["Dark Imagination"] = {
313247,
315971,
315975,
315976,
315979,
},
["Ride to Covenant Hall [DNT]"] = {
313256,
348393,
348394,
},
["Chest Installation"] = {
313257,
},
["Terror Energize"] = {
313262,
},
["Lost in a Nightmare"] = {
313263,
313266,
313268,
},
["Quilboar Sleep (DNT)"] = {
313265,
},
["Fragment of Sanity"] = {
313284,
313285,
313305,
313306,
313307,
313315,
313316,
313322,
317892,
317893,
317895,
317913,
},
["Charge Placed"] = {
313289,
329601,
329602,
},
["Burned Bridge"] = {
313292,
313294,
},
["Summon Christy"] = {
313295,
313357,
},
["Summon Sapper"] = {
313297,
313302,
},
["Summon Mevix"] = {
313298,
313304,
},
["Kyrian Bombing Run"] = {
313299,
323021,
},
["Underhanded Punch"] = {
313311,
},
["Sapper Zap A"] = {
313314,
},
["Barrier Repulsion"] = {
313318,
},
["\"Eyes Are On You\" - On Arrival Conversation"] = {
313323,
},
["Freed Expedition Member (DNT)"] = {
313324,
325524,
},
["Inherit Mind"] = {
313326,
},
["Thing from Beyond - Invisibility"] = {
313327,
},
["Anima Javelin"] = {
313329,
352116,
},
["Grace of the Black Prince"] = {
313330,
},
["Sweeping Blow"] = {
313332,
317943,
345232,
},
["Teachings of Bastion"] = {
313335,
326532,
340757,
340835,
341085,
341168,
},
["Strike from Beyond"] = {
313336,
},
["Carry Sinstone"] = {
313341,
313351,
340629,
},
["Carry Sinstone 02"] = {
313346,
},
["Covenant Ability"] = {
313347,
},
["Scroll Stalker"] = {
313350,
},
["Sapper Zap C"] = {
313354,
},
["Trigger Remove Synch"] = {
313356,
},
["Sapper Zap B"] = {
313358,
},
["Synchronize"] = {
313360,
},
["FX Test Beam"] = {
313366,
},
["Sapper Zap END"] = {
313371,
},
["Old Wounds (DNT)"] = {
313373,
},
["Flower Path [DNT]"] = {
313374,
},
["Break Rubble"] = {
313375,
},
["Swear Your Oath"] = {
313376,
},
["Swearing Oath"] = {
313378,
},
["Cancel Summon Faun"] = {
313384,
313385,
},
["Eldritch Scroll - Spawn Aura"] = {
313390,
},
["Corrupted Duelist's Bounty"] = {
313412,
},
["Reactor HERE"] = {
313422,
},
["Ping Primrose"] = {
313426,
313546,
313547,
313548,
313772,
},
["Face the Truth - Unfaced Truth Cover Aura"] = {
313427,
},
["Faceless Mask"] = {
313428,
},
["Kill Credit: Talk to Theotar If Have Guardian [DNT]"] = {
313432,
},
["Force Demon Creator's Party to Cast Conversation [DNT]"] = {
313434,
328616,
348418,
348420,
348422,
},
["Indomitable Shield"] = {
315090,
},
["Setting Stage [DNT]"] = {
313447,
},
["Weight of the World"] = {
313449,
},
["Fuseless Special"] = {
313450,
},
["Synchronizing"] = {
313452,
},
["Set Covenant: Kyrian"] = {
313455,
},
["Set Stage"] = {
313457,
},
["Portraying Sargeras"] = {
313458,
},
["Carrying Huge Sword [DNT]"] = {
313459,
},
["Faceless Masks"] = {
313471,
1233529,
1234356,
},
["BUG - MaintainAura on Debuff - B"] = {
313472,
},
["BUG - MaintainAura on Debuff - A"] = {
313473,
},
["Hoarfrost Immunity"] = {
313475,
},
["Goblin Blackjack"] = {
313476,
},
["Cancel: Sargeras Costume [ DNT]"] = {
313479,
},
["[DNT] Parachute Delay"] = {
313481,
400498,
},
["[DNT] Generic - Dark Kyrian Beam Channel on Stalkers"] = {
313485,
},
["Calibrated Mawstone Used"] = {
313486,
},
["Void Hivemind Cosmetics"] = {
313488,
},
["[DNT] Unlock Assaults"] = {
313489,
313490,
},
["Poison Hivemind Cosmetics"] = {
313491,
},
["Mythic Tank Hit"] = {
313493,
},
["Ride Gryphon (DNT)"] = {
313495,
313496,
327263,
},
["SmaAash!"] = {
313497,
},
["[DNT] Stoneshaper Ritual"] = {
313501,
},
["Whisper Test (DNT)"] = {
313502,
},
["Pre-Finale Conversation"] = {
313511,
},
["[DNT] Break"] = {
313513,
315689,
},
["Chains of Solitude"] = {
313518,
},
["Tracking Shot"] = {
313526,
313527,
313528,
317173,
317176,
317387,
},
["Stab the World"] = {
313536,
},
["Stab The World"] = {
313538,
},
["Arcane Burst (DNT)"] = {
313541,
},
["Cancel: Huge Sword [ DNT]"] = {
313543,
345711,
},
["Complete Spell"] = {
313545,
316667,
},
["Vantus Rune: Ra-Den the Despoiled"] = {
313549,
313550,
},
["Vantus Rune: Il'gynoth, Corruption Reborn"] = {
313551,
313552,
},
["Vantus Rune: Carapace of N'Zoth"] = {
313553,
313554,
},
["Vantus Rune: N'Zoth the Corruptor"] = {
313555,
313556,
},
["Portraying Nathanos"] = {
313557,
},
["Burning Teldrassil"] = {
313558,
313559,
},
["Ara'lon on the Move"] = {
313560,
},
["Cancel Ara'lon on the Move"] = {
313561,
313563,
},
["Dreadsaddle"] = {
313565,
},
["Hatred Core"] = {
313566,
313582,
},
["Piercing Vision of Corraph"] = {
313567,
313570,
},
["Dragon's Flight"] = {
313571,
},
["Soft-Souled Shoes"] = {
313572,
313573,
},
["Mawstone Purpose Found (Raid Warning)"] = {
313574,
},
["Start \"No Mawstone Unturned\""] = {
313575,
},
["Exit Marrowbore King"] = {
313577,
313617,
},
["Elysian Endurance"] = {
313579,
314226,
},
["Zeal of the Aspirant"] = {
313580,
314222,
},
["Ephemeral Tailwind"] = {
313581,
},
["Event Trigger"] = {
313584,
313585,
313586,
},
["Deplete Shields"] = {
313587,
},
["Spawn Manifestation"] = {
313588,
313589,
},
["Cancel: Nathanos Costume [ DNT]"] = {
313590,
},
["Pedestrian Equestrian"] = {
313591,
},
["Spawn Boss"] = {
313592,
313593,
},
["Powered by Azeroth(R)"] = {
313595,
},
["Trapped by Necromancy"] = {
313597,
},
["Quest Offered"] = {
313602,
},
["Lost in a Book"] = {
313603,
},
["Toxic Stinger"] = {
313607,
},
["Leave Ny'alotha"] = {
313613,
},
["Regenerative Burst"] = {
313615,
},
["[DNT] Spire State VFX"] = {
313624,
},
["Necro Ritual"] = {
313626,
},
["Shredded Psyche - Aura"] = {
313627,
},
["[DNT] Revendreth Anima Beam"] = {
313635,
328512,
},
["Aggressively Quick Frame Chosen"] = {
313644,
},
["Travel Durable Skeleton Chosen"] = {
313645,
},
["Specialized Hide Chosen"] = {
313646,
},
["Fixate on Ismini"] = {
313647,
},
["Indomitable Hide Chosen"] = {
313654,
},
["Magnificent Skin Chosen"] = {
313655,
},
["Regenerative Frame Chosen"] = {
313656,
},
["Absorb Azerite"] = {
313657,
},
["Transcended Flesh Chosen"] = {
313658,
},
["Soul Devourer"] = {
313659,
313661,
},
["Garrick Ping (DNT)"] = {
313664,
},
["Shrapnel Shot"] = {
313666,
474310,
},
["[DNT] Dark Gateway"] = {
313668,
},
["Spirit of Wind"] = {
313670,
},
["[DNT] Dissolve In"] = {
313677,
1227552,
},
["Cancel: Horse Head Costume [ DNT]"] = {
313678,
},
["Sublime Equine"] = {
313679,
},
["Alaria Injured (DNT)"] = {
313682,
},
["[DNT] Stop Ping"] = {
313683,
},
["Summon Amber Shard"] = {
313685,
},
["[DNT] Resume Ping"] = {
313686,
},
["[DNT] Summon: Watcher Emil"] = {
313687,
313758,
},
["[DNT] Despawn Units"] = {
313690,
319786,
348693,
358893,
},
["Null Tendril Palm"] = {
313691,
},
["Enduring Soul Chosen"] = {
313693,
},
["Ambitious Soul Chosen"] = {
313694,
},
["Choose Abom Constructed"] = {
313695,
},
["Sandstone Pillar"] = {
313699,
},
["Sandstone Smash"] = {
313702,
},
["Unusual Soul Chosen"] = {
313705,
},
["Kill Monitor"] = {
313706,
},
["Stage Hand Magic [DNT]"] = {
313709,
},
["Exit Torghast"] = {
313711,
324063,
329266,
330346,
340120,
340121,
342838,
344451,
344452,
344453,
344454,
344455,
344456,
344457,
344497,
344644,
348349,
359600,
},
["Fighting with \"Anduin\""] = {
313713,
},
["Summon: Anduin [ DNT]"] = {
313714,
},
["No Mines"] = {
313717,
},
["X-52 Personnel Armor: Overload"] = {
313719,
},
["Call Nightmare Terror"] = {
313721,
},
["Swirling Shadows"] = {
313723,
},
["Summon Sinstone [DNT]"] = {
313724,
},
["One Time Alliance Faction Swap Cleanup"] = {
313727,
},
["Abyssal Devastation"] = {
313737,
313738,
313739,
313740,
313741,
313742,
},
["[DNT] Dummy"] = {
313745,
413932,
463475,
474677,
1222217,
1223547,
1223548,
1223580,
1233919,
1241049,
1242839,
1256678,
1264031,
},
["Heroes' Bulwark"] = {
313749,
},
["Hurl Sandstone"] = {
313752,
313754,
},
["Toss Stewards"] = {
313757,
313769,
},
["Event - Player Starts Over"] = {
313761,
313780,
},
["Farseer's Legacy"] = {
313766,
},
["Mekkacloner"] = {
313767,
},
["Stone Shower"] = {
313768,
},
["Smith's Strength"] = {
313770,
},
["Saurfang from pre-7.0 Should not be visible phase update"] = {
313771,
},
["Swapping"] = {
313774,
371765,
371809,
},
["Clear Skies (DNT)"] = {
313775,
},
["Fists of Delirium"] = {
313794,
},
["Crackdown"] = {
313790,
339927,
},
["Flip 1"] = {
313791,
},
["Flip 2"] = {
313792,
},
["[DNT] Cloned LT"] = {
313796,
},
["Anima Draw"] = {
313816,
},
["Slayer's Cypher"] = {
313817,
},
["Slayer's Gift"] = {
313818,
},
["Slayer's Lesson"] = {
313819,
},
["Slayer's Invocation"] = {
313820,
},
["Slayer's Mythos"] = {
313822,
},
["Slayer's Ultimatum"] = {
313823,
},
["Archdruid's Cypher"] = {
313824,
},
["Archdruid's Gift"] = {
313825,
},
["Archdruid's Lesson"] = {
313826,
},
["Archdruid's Invocation"] = {
313827,
},
["Archdruid's Legacy"] = {
313828,
},
["Archdruid's Mythos"] = {
313829,
},
["Archdruid's Ultimatum"] = {
313831,
},
["Shadowblade's Cypher"] = {
313832,
},
["Shadowblade's Gift"] = {
313833,
},
["Shadowblade's Lesson"] = {
313834,
},
["Shadowblade's Invocation"] = {
313835,
},
["Shadowblade's Mythos"] = {
313837,
},
["Shadowblade's Ultimatum"] = {
313838,
},
["Highlord's Cypher"] = {
313839,
},
["Highlord's Gift"] = {
313840,
},
["Highlord's Lesson"] = {
313841,
},
["Highlord's Invocation"] = {
313842,
},
["Highlord's Mythos"] = {
313844,
},
["Highlord's Ultimatum"] = {
313845,
},
["Deathlord's Cypher"] = {
313846,
},
["Deathlord's Gift"] = {
313847,
},
["Deathlord's Lesson"] = {
313848,
},
["Deathlord's Invocation"] = {
313849,
},
["Deathlord's Mythos"] = {
313851,
},
["Deathlord's Ultimatum"] = {
313852,
},
["Battlelord's Cypher"] = {
313853,
},
["Battlelord's Gift"] = {
313854,
},
["Battlelord's Lesson"] = {
313855,
},
["Battlelord's Invocation"] = {
313856,
},
["Battlelord's Mythos"] = {
313858,
},
["Battlelord's Ultimatum"] = {
313859,
},
["Grandmaster's Cypher"] = {
313860,
},
["Grandmaster's Gift"] = {
313861,
},
["Grandmaster's Lesson"] = {
313862,
},
["Grandmaster's Invocation"] = {
313863,
},
["Grandmaster's Legacy"] = {
313864,
},
["Grandmaster's Mythos"] = {
313865,
},
["Grandmaster's Ultimatum"] = {
313866,
},
["Archmage's Cypher"] = {
313867,
},
["Archmage's Gift"] = {
313868,
},
["Archmage's Lesson"] = {
313869,
},
["Archmage's Invocation"] = {
313870,
},
["Archmage's Legacy"] = {
313871,
},
["Archmage's Mythos"] = {
313872,
},
["Archmage's Ultimatum"] = {
313873,
},
["Netherlord's Cypher"] = {
313874,
},
["Netherlord's Gift"] = {
313875,
},
["Netherlord's Lesson"] = {
313876,
},
["Netherlord's Invocation"] = {
313877,
},
["Netherlord's Legacy"] = {
313878,
},
["Netherlord's Mythos"] = {
313879,
},
["Netherlord's Ultimatum"] = {
313880,
},
["Huntmaster's Cypher"] = {
313881,
},
["Huntmaster's Gift"] = {
313882,
},
["Huntmaster's Lesson"] = {
313883,
},
["Huntmaster's Invocation"] = {
313884,
},
["Huntmaster's Legacy"] = {
313885,
},
["Huntmaster's Mythos"] = {
313886,
},
["Huntmaster's Ultimatum"] = {
313887,
},
["High Priest's Cypher"] = {
313888,
},
["High Priest's Gift"] = {
313889,
},
["High Priest's Lesson"] = {
313890,
},
["High Priest's Invocation"] = {
313891,
},
["High Priest's Mythos"] = {
313893,
},
["High Priest's Ultimatum"] = {
313894,
},
["Thrice-Charred Eye"] = {
313900,
},
["Executor's Call Sheet"] = {
313902,
},
["Transmogged"] = {
313904,
313906,
313907,
313908,
313909,
313911,
313913,
313914,
313915,
},
["[DNT] Spire Destroyed"] = {
313910,
},
["[DNT] Goliath Vehicle"] = {
313912,
320084,
338720,
338721,
},
["Inquisiting"] = {
313916,
},
["[DNT] Ny'alothan Rift VFX"] = {
313924,
},
["Set the Spark"] = {
313925,
},
["Attack Directed"] = {
313926,
},
["Attack Omni"] = {
313927,
},
["Anima Beam"] = {
315801,
324587,
473467,
},
["Necrotic Staff"] = {
313944,
},
["Ny'alotha Gateway"] = {
313949,
315071,
315080,
315214,
323391,
326057,
},
["Ancestral Chieftain's Totem"] = {
313952,
},
["Unstable Drone"] = {
313953,
},
["Mixing Pool Potions"] = {
313954,
},
["Ethereal Essence"] = {
313961,
},
["Tumultuous Tide"] = {
313962,
},
["Soul Detector"] = {
313965,
},
["Ring Bite"] = {
313966,
},
["Ny'alotha"] = {
313975,
314778,
314860,
314886,
314910,
314925,
314954,
315126,
315796,
315964,
317819,
317827,
317855,
317856,
317858,
318568,
320347,
320612,
},
["Curse of the Void"] = {
313977,
},
["Smash Door"] = {
314003,
},
["Devastating Slash"] = {
313980,
},
["Niya on the Move"] = {
313983,
},
["Cancel Niya on the Move"] = {
313984,
313987,
},
["Ride Grimshadow"] = {
313986,
346268,
},
["Crypt Trap [DNT]"] = {
313990,
313992,
313995,
},
["Reverence Credit"] = {
313993,
},
["Clear - Mixing Pool Potions"] = {
313997,
},
["Maintain Summon: Kael'thas [DNT]"] = {
313998,
314417,
314420,
314423,
314425,
315473,
333189,
},
["Guiding Kael'thas Sunstrider"] = {
313999,
314419,
314421,
314422,
314424,
315475,
333190,
},
["Start \"Try Not to Explode\""] = {
314001,
},
["Siege Engine Area trigger Aura [ DNT]"] = {
314005,
},
["Siege Engine Area trigger Aura Cancel [ DNT]"] = {
314006,
},
["Order Kael'thas [DNT]"] = {
314010,
314029,
314038,
},
["Summon Jrokgar (DNT)"] = {
314012,
},
["Mawstone Stacks"] = {
314014,
},
["Empty Mawstone Stacks"] = {
314016,
},
["Ride Jrokgar (DNT)"] = {
314017,
},
["Full Mawstone Stacks"] = {
314019,
},
["Sacrificing Anima"] = {
314023,
314030,
314039,
},
["Launched!"] = {
314024,
383954,
441275,
463860,
},
["[DNT] Completion Effect"] = {
314027,
},
["Lucky Nose"] = {
314037,
},
["Manifesto of Madness: Chapter Two"] = {
314040,
},
["Ping Threat List [DNT]"] = {
314049,
314821,
315575,
},
["Ping Simona [DNT]"] = {
314052,
},
["Cancel Everything On Abandon [DNT]"] = {
314056,
},
["PvP Rune Berserking Visual"] = {
314057,
},
["Anima Interrupt - With Knockdown [DNT]"] = {
314060,
},
["[DNT] Challenge Aspirant 03"] = {
314061,
},
["Send Event [DNT]"] = {
314062,
319187,
333528,
333615,
356132,
357486,
365978,
371881,
374526,
375220,
376604,
383043,
387430,
390874,
398093,
398094,
398095,
398097,
398112,
400083,
400084,
400316,
400318,
401226,
408532,
410278,
410308,
410309,
419201,
425842,
429941,
439337,
439463,
449359,
453063,
453092,
453095,
453097,
453102,
458608,
459083,
459561,
1224471,
1224586,
1236508,
1236827,
1238061,
1238062,
1249124,
1253832,
1255659,
1277937,
1277958,
1277959,
1277960,
1277961,
1277962,
1277963,
1284776,
},
["Ping Simona: Despawn [DNT]"] = {
314063,
},
["Reverse Cast: Trapped Soul [DNT]"] = {
314064,
},
["Heritage of the Mechagnome"] = {
314068,
},
["Heritage of the Vulpera"] = {
314069,
},
["Oozing Coagulum"] = {
314071,
314073,
},
["Anima Transfer"] = {
314076,
},
["Blight the Land"] = {
314082,
},
["Disassembly Flag"] = {
314155,
},
["Moonless Night Kick"] = {
314083,
},
["Knowledge of Names"] = {
314084,
314086,
},
["Enriched"] = {
314087,
},
["Bell of Rememberance"] = {
314089,
},
["Useful Parts"] = {
314090,
314093,
314096,
},
["Useful parts"] = {
314091,
},
["Do Not Offer Q03c [DNT]"] = {
314095,
},
["Rapier of the Fearless"] = {
314099,
314101,
},
["Worthless Parts"] = {
314100,
},
["Soulbinding"] = {
314102,
319770,
1287685,
1287687,
1304034,
1307130,
},
["Venom-Drenched Blades"] = {
314106,
},
["Mind Phase Transition"] = {
314108,
},
["Empowered Void Focus"] = {
314109,
},
["Dreadful Void Focus"] = {
314110,
},
["Spare Change"] = {
314112,
},
["Accuser Flies to Statue"] = {
314114,
},
["Orbs of Insanity"] = {
314122,
314138,
},
["[DNT] Create Turtles"] = {
314124,
402785,
},
["Achievement Trigger Horde"] = {
314126,
},
["Achievement Trigger Alliance"] = {
314127,
},
["Mind Phase Skybox"] = {
314128,
},
["Ping Self - Prison Break [DNT]"] = {
314131,
},
["Ogre Credit (DNT)"] = {
314136,
},
["AOE Kill Credit: Prisoner Released [DNT]"] = {
314137,
},
["Cancel: Be Reverence Auras [ DNT]"] = {
314140,
},
["Cancel: Anduin Auras [ DNT]"] = {
314141,
},
["\"Try Not to Explode\" - Full Conversation"] = {
314145,
},
["Grooming Horse"] = {
314148,
},
["Penetrating Lance"] = {
314153,
314158,
314160,
},
["Tamper-Proof Mine Area Trigger"] = {
314157,
},
["[DNT] Teleport to Under Archivam"] = {
314159,
},
["Death Lotus Powder"] = {
314163,
},
["Summon Disassembler"] = {
314164,
314200,
320021,
},
["Buff Mine Area Trigger"] = {
314166,
},
["Cauldron"] = {
314167,
},
["Cursed Mirror!"] = {
314168,
314169,
315219,
315220,
},
["Flag Disassembly"] = {
314170,
},
["[DNT] Cover"] = {
314171,
422025,
431397,
434748,
462295,
1241897,
1260048,
1282093,
1282122,
1282126,
1282154,
1282834,
1288591,
1289648,
1306717,
1306718,
},
["Mawstone Ara'lon"] = {
314172,
},
["Mawstone Niya"] = {
314173,
},
["Cancel Mawstone Ara'lon"] = {
314174,
314175,
},
["Cancel Mawstone Niya"] = {
314176,
314177,
},
["Sin Lash"] = {
314182,
},
["Wall of Sin"] = {
314183,
343842,
344825,
},
["Carrying Sinstone"] = {
314185,
},
["Heal Wounds Credit"] = {
314201,
},
["Requited Bulwark"] = {
314203,
},
["Cosmetic - Work With Hammer (Dredger)"] = {
314207,
},
["Construct Disassemble"] = {
314208,
},
["Cosmetic - Open Jar (Dredger)"] = {
314209,
},
["Cosmetic - Carrying Crate (Dredger)"] = {
314211,
},
["Despawn Ritual Object"] = {
314212,
},
["Cosmetic - Holding Platter (Dredger)"] = {
314213,
},
["Diamond Glitter"] = {
314214,
},
["Manapoof Link: Blackrock Depths"] = {
314215,
},
["Missile: Send Event 1 [DNT]"] = {
314220,
},
["Send Event - Small Manifestation 1 [DNT]"] = {
314221,
},
["Prop Tentacle [DNT]"] = {
314223,
},
["Lightfire Soles"] = {
314225,
},
["Ascendant's Accelerando"] = {
314227,
},
["Ancient Meditator's Bell"] = {
314228,
},
["Ode to Humility"] = {
314229,
},
["Eyes of the Unceasing"] = {
314230,
},
["Reinforced Manacle"] = {
314231,
},
["Darkhelm of Nuren"] = {
314232,
314691,
},
["Hateforged Cilice"] = {
314233,
},
["Twisted Hellchoker"] = {
314234,
314702,
},
["Oppressor's Chain"] = {
314235,
},
["Flail of Merkur"] = {
314236,
},
["Mask of the Winged Dominator"] = {
314237,
314725,
},
["Searing Deathbrand"] = {
314238,
},
["Souleater's Claw"] = {
314239,
},
["Sacrificial Soul-Ash"] = {
314240,
314732,
},
["Scouring Rags of Torghast"] = {
314241,
},
["Deathwire"] = {
314242,
},
["Deadsoul Aspect"] = {
314243,
},
["Hell-Hardened Quartzite"] = {
314244,
},
["Super Soul Scope"] = {
314245,
},
["Sling of the Unseen"] = {
314246,
335537,
335541,
},
["Pact of the Soulstalkers"] = {
314247,
356263,
},
["Anima-Flecked Topaz"] = {
314248,
},
["Scroll of the Arcane Meditator"] = {
314249,
},
["Winged Curio"] = {
314250,
},
["Long-Forbidden Words"] = {
314251,
},
["Urael's Finality"] = {
314252,
},
["Wizard's Prayer"] = {
314253,
},
["Haven's Breath"] = {
314254,
},
["Anima-Tinged Weapon Oil"] = {
314255,
},
["Maw-Darkened Slippers"] = {
314256,
},
["Forgotten Armor of Order"] = {
314257,
},
["Balancing Stave"] = {
314258,
},
["Ember of the Carillon"] = {
314260,
},
["Belt of the Mawsworn Avenger"] = {
314262,
},
["Big Clapper"] = {
314264,
},
["Faithstone"] = {
314266,
327370,
},
["Deeply-Held Vow"] = {
314267,
327469,
},
["Second Chorus"] = {
314268,
327468,
},
["Mark of Blinding Faith"] = {
314269,
},
["Answered Prayer"] = {
314270,
},
["Blackened Shroud"] = {
314271,
},
["Elysian Trickster-Ring"] = {
314272,
},
["Lightblade Haft"] = {
314273,
},
["Screaming Signet"] = {
314274,
},
["Razorfeather"] = {
314275,
},
["Shadesinger's Bargain"] = {
314276,
},
["Sharpened Harpstring"] = {
314277,
},
["Wildzeal Wraps"] = {
314278,
},
["Generosity of the Winged Seer"] = {
314279,
333264,
},
["Weightless Spirit"] = {
314280,
},
["Vesperwind Bit"] = {
314281,
333262,
},
["Brooch of the Vale-Spirit"] = {
314282,
},
["Diamondine Vesper"] = {
314283,
333261,
},
["Tome of Taking"] = {
314284,
},
["Tithing Dish"] = {
314285,
},
["Shard of Slath'gerrar"] = {
314286,
},
["Indebting Word"] = {
314287,
},
["Languishing Soul Detritus"] = {
314288,
332873,
332876,
356255,
356641,
360953,
},
["Ash and Anima"] = {
314289,
},
["Kyrian Warhelm"] = {
314290,
},
["Elysian Shoulderwrap"] = {
314291,
},
["Stonepiercer Signet"] = {
314292,
},
["Ancient Prolegomenon"] = {
314293,
},
["Soulcarved Vow"] = {
314294,
},
["Spearheads of Eternity"] = {
314295,
314654,
},
["Pick Up Specimen"] = {
314302,
},
["Carrying a Specimen"] = {
314303,
315035,
315036,
},
["Summon Swarmguard"] = {
314307,
},
["Spirit Breaker"] = {
314308,
},
["Cancel Hivemind Area Triggers on Tek'ris"] = {
314313,
},
["Cancel Hivemind Area Triggers on Ka'zir"] = {
314314,
},
["Horde Achievement Trigger Spell"] = {
314318,
},
["Alliance Achievement Trigger Spell"] = {
314319,
},
["Investigating Mawstone"] = {
314320,
321825,
321835,
},
["Shed Carapace"] = {
314322,
},
["Send Event - Small Manifestation 2 [DNT]"] = {
314327,
},
["Missile: Send Event 2 [DNT]"] = {
314328,
},
["Poisonous Discharge"] = {
340280,
340285,
340286,
},
["Chittering Swarm"] = {
314331,
314335,
443982,
449610,
},
["Missile: Send Event 3 [DNT]"] = {
314334,
},
["Send Event - Big Manifestation  [DNT]"] = {
314336,
},
["Drest'agath Achievement Aura"] = {
314338,
},
["Wild Manifestation"] = {
314339,
},
["Vile Eruption"] = {
330614,
},
["Gravitas"] = {
314341,
},
["Anima Destruction - With Explosion [DNT]"] = {
314343,
},
["Bull-Headed"] = {
314344,
},
["Noxious Choke"] = {
314347,
},
["Constructing Spirit"] = {
314350,
},
["Start Mawstone Events"] = {
314352,
},
["Start Mawstone Stacks"] = {
314353,
},
["Break Connection"] = {
314355,
},
["Play RTC: [PPV] Paragon of Purity Vignette"] = {
314358,
},
["Blasphemous Liturgy"] = {
314367,
314369,
},
["Reduce Energy"] = {
314368,
314391,
},
["Locate Lich"] = {
314370,
},
["Increase Energy"] = {
314376,
314388,
},
["Silence the Masses"] = {
314377,
314380,
314381,
314382,
},
["Kael'thas Sinstone"] = {
314379,
},
["[DNT] Cleanup"] = {
314389,
350678,
430651,
430886,
431323,
433545,
433692,
469181,
},
["Unstable Mass"] = {
314398,
351626,
351629,
351630,
},
["[DNT] Summon Malicious Growth"] = {
314402,
},
["Smoke Shroud Removed"] = {
314404,
},
["Finale, Begin!"] = {
314408,
321125,
},
["Azshara ongoing [DNT]"] = {
314409,
},
["OLD DO NOT USE Act 5, Begin!"] = {
314410,
},
["Lingering Doubt"] = {
322816,
},
["Begin Act 6, N'Zoth"] = {
314412,
},
["N'Zoth Ongoing [DNT]"] = {
314415,
},
["Volatile Rupture"] = {
314426,
},
["Increment Terrapin"] = {
314427,
},
["Decrement Terrapin"] = {
314428,
},
["Sanguine Fountain"] = {
314433,
314443,
},
["Shek'zara Spell Picker"] = {
314434,
},
["Increment Cloudstrider"] = {
314435,
},
["Decrement Cloudstrider"] = {
314436,
},
["Increment Vulpin"] = {
314438,
},
["Summon Ara'lon"] = {
314439,
314441,
},
["Decrement Vulpin rtle"] = {
314440,
},
["Increment Larion"] = {
314444,
},
["Start Fallen Tree Summons"] = {
314445,
},
["Decrement Larion"] = {
314446,
},
["Summon Niya"] = {
314447,
314448,
},
["Terrapin Visual"] = {
314453,
},
["Thrashing Lunge"] = {
314454,
},
["In Convergence Phase"] = {
314456,
},
["[INTERNAL, DNT] Encounter Cleanup"] = {
314468,
},
["Cascading Terror"] = {
314477,
},
["Anima Strike"] = {
314479,
323341,
},
["Cancel Azshara Exclusion Aura [DNT]"] = {
314480,
},
["Fake Azshara Credit [DNT]"] = {
314482,
},
["Call Night Terror"] = {
314484,
},
["Tank Joins (DNT)"] = {
314485,
},
["Fake N'Zoth Credit [DNT]"] = {
314490,
},
["[DNT] Fearbreaker"] = {
314495,
},
["8.3 N'Zoth Threats - World Boss - Bonus Roll Prompt - Mogu"] = {
314500,
314501,
},
["Cancel Summon Ara'lon"] = {
314505,
314506,
},
["8.3 N'Zoth Threats - World Boss - Bonus Roll Prompt - Grand Empress"] = {
314507,
314512,
},
["8.3 N'Zoth Threats - World Boss - Bonus Roll Prompt - Sun King"] = {
314508,
314513,
},
["8.3 N'Zoth Threats - World Boss - Bonus Roll Prompt - Aqir"] = {
314509,
314514,
},
["Cancel Summon Niya"] = {
314510,
314511,
},
["[DNT] Scene"] = {
314515,
314548,
314712,
314788,
314830,
314832,
315114,
315115,
315159,
319354,
319355,
339134,
416814,
434471,
470916,
1223646,
1223953,
1233374,
1248174,
},
["Savage Charge"] = {
314516,
317665,
381416,
381419,
381444,
381461,
},
["Void Jaunt"] = {
315344,
},
["N'Zoth Defeated [DNT]"] = {
314523,
},
["Tasty Bone Location Ping location"] = {
314525,
},
["Tremor Wave"] = {
314527,
},
["Carrying Suspicious Crate [DNT]"] = {
314528,
},
["Drop Crate [DNT]"] = {
314529,
},
["Leave (DNT)"] = {
314532,
1236773,
},
["MOP Jade Forest Crash"] = {
314534,
},
["Summon Crate [DNT]"] = {
314535,
},
["MOP Horde Intro"] = {
314537,
},
["MOP Alliance Intro"] = {
314538,
},
["MOP Turtle Boat Explosion"] = {
314539,
},
["[DNT] Summon Ravenous Fleshfiend"] = {
314541,
},
["MOP Jade Statue Destruction"] = {
314542,
},
["MOP Balloon Ride - Replay"] = {
314543,
},
["MOP Alliance Ship Land - Replay"] = {
314544,
},
["MOP Horde Ship Landing - Replay"] = {
314545,
},
["Lordaeron Throne Room Confrontation - Alliance"] = {
314547,
},
["Lordaeron Throne Room Confrontation – Horde"] = {
314549,
},
["The Siege of Lordaeron: Turn the Tide"] = {
314550,
},
["Arrival at Zandalar – Horde"] = {
314551,
},
["Rastakhan's Deal with Bwonsamdi"] = {
314552,
},
["Dog Eats Worms"] = {
314553,
},
["Arrival at Kul Tiras"] = {
314554,
},
["Summon Accuser"] = {
314555,
314638,
358160,
},
["Realm of Torment"] = {
314556,
},
["Terror of Darkshore"] = {
314557,
},
["An Unexpected Reunion"] = {
314560,
},
["Rise of Azshara Intro – Alliance"] = {
314562,
},
["Rise of Azshara Intro - Horde"] = {
314563,
},
["Azshara's Eternal Palace Finale"] = {
314564,
},
["Priest Join (DNT)"] = {
314567,
},
["DPS 1 Joins (DNT)"] = {
314570,
},
["DPS 2 Joins (DNT)"] = {
314571,
},
["Dog Ping Sinew Chewers"] = {
314580,
},
["Shadowy Nexus"] = {
314581,
},
["[DNT] Summon Mindrend Tentacle"] = {
314588,
},
["Send Event: Fly Away [DNT]"] = {
314595,
},
["Kael'thas Despawn"] = {
314596,
},
["Blocker: No Kael'thas Aura"] = {
314603,
},
["Crushing Claws"] = {
314618,
316598,
455543,
},
["Ny'alothan Void Ritual"] = {
314624,
314626,
314627,
},
["Set Health (Random 1%-5%)"] = {
314629,
},
["[DNT] Whispers of N'Zoth"] = {
314639,
},
["Leave Accuser"] = {
314640,
},
["Crossroads"] = {
314642,
},
["Ride the Carriage [DNT]"] = {
314651,
},
["Visible Ride Aura TBD Seat 7"] = {
314652,
347762,
},
["Visible Ride Aura TBD Seat 8"] = {
314653,
347763,
},
["Writhing Sands"] = {
314659,
},
["Carriage Interact [DNT]"] = {
314661,
},
["Summon Manifestations 1 [DNT]"] = {
314666,
314672,
314673,
},
["Spark of Unwavering Strength"] = {
314678,
314679,
},
["Necrotic Weather Effect (DNT)"] = {
314675,
},
["Ping Guardians: Kael'thas Hop On Carriage [DNT]"] = {
314677,
},
["Summon Beast of Bastion"] = {
314683,
},
["Breath of Everlasting Spirit"] = {
314685,
314686,
},
["Unlock Arcade Console"] = {
314688,
314692,
},
["[DNT] Eternal Forge Located"] = {
314690,
},
["Fermenting Purian Fruit"] = {
314693,
},
["Healbot AI Mk I"] = {
314694,
314695,
},
["RP Scene Convo"] = {
314697,
315190,
315196,
315199,
315201,
315247,
315250,
315405,
315406,
315407,
315426,
315428,
315429,
315431,
315452,
315485,
315490,
315492,
315522,
315650,
315651,
317951,
317979,
317983,
332453,
332483,
332486,
332490,
332502,
},
["Razor Spines"] = {
314698,
314727,
316679,
316680,
},
["[DNT] Kyrian FX 01"] = {
314700,
},
["[DNT] Kyrian FX 02"] = {
314704,
},
["Xanesh Teleport"] = {
314707,
},
["Concentrated Sunlight"] = {
314719,
},
["Increment Fruit Score"] = {
314710,
},
["[DNT] Kyrian FX 03"] = {
314738,
},
["[DNT] Kyrian Missile - Base to Chest"] = {
314739,
},
["\"Go for the Heart\" Abandoned"] = {
314740,
},
["Reveal Siphon"] = {
314741,
314747,
314753,
},
["Play RTC: Fallen Tree Swarmed"] = {
314743,
314744,
},
["[DNT] FlyFly"] = {
314746,
},
["Anima Canister"] = {
314749,
},
["[DNT] Anima Beam"] = {
314750,
},
["[DNT] Empowered Area Aura (0.5 Scale)"] = {
314751,
},
["Bathe"] = {
314756,
},
["In Quest Area"] = {
314757,
343949,
369377,
},
["Cosmetic Dust Base"] = {
314760,
},
["Spit Chest"] = {
314762,
},
["Faerie Bomb"] = {
314765,
335706,
},
["Theotar's Guidance"] = {
314767,
314768,
332321,
},
["Lady Moonberry's Gift"] = {
314772,
332435,
335686,
335914,
335916,
344131,
},
["Cancel Faerie Wings"] = {
314773,
335494,
335716,
335717,
},
["Kill Credit: Normal Interact"] = {
314775,
},
["Kill Credit: Small Interact"] = {
314776,
},
["Ping Tracker Samara"] = {
314779,
314780,
},
["Anima Cannister"] = {
314783,
323931,
},
["Hold Spooky Torch"] = {
314786,
333397,
},
["Shifting Power"] = {
337435,
},
["Mirrors of Torment"] = {
337048,
},
["Activate Soulguard Brazier"] = {
314799,
},
["Infested Wastewander"] = {
314800,
},
["Thin Air"] = {
314805,
314919,
},
["Holding Soulguard Torch"] = {
314809,
},
["[DNT] Enable Threat Zones"] = {
314811,
344134,
},
["Soulshatter Bow"] = {
314814,
314815,
},
["[DNT] Red Anima State"] = {
314818,
},
["Ping Lady Dana'triss [DNT]"] = {
314822,
},
["Extra Attack"] = {
314827,
},
["Two-handed Weapon Specialist"] = {
314829,
},
["[DNT] Zone Ambience"] = {
314831,
},
["Bombing Run Complete"] = {
314833,
335712,
350255,
366460,
399676,
400501,
},
["Cosmetic Orb Channel"] = {
314837,
},
["Krator Gol Taunt"] = {
314839,
},
["Carry Necro Crystal"] = {
314841,
},
["Permanent Feign Death (Stun, Untrackable, Immune, WADead04)"] = {
314842,
},
["Shattersoul Bow"] = {
314845,
314848,
},
["Infusing Anima"] = {
314846,
319782,
319783,
},
["Anima Absolution"] = {
314849,
},
["Shadow Crash Blitz"] = {
314855,
},
["Void-Tinged Fangs"] = {
314861,
},
["Poison Torrent"] = {
314876,
},
["Portal to Madness"] = {
314877,
},
["Wave of Hysteria"] = {
314880,
},
["Anima-bound Wraps - Turn-in"] = {
314888,
},
["Bursting Tentacle"] = {
314894,
314895,
314896,
314897,
315578,
315579,
315580,
315582,
315600,
315601,
},
["Visectus"] = {
314898,
331833,
},
["Cosmetic - Goo Puddle"] = {
314899,
},
["Gorm Matriarch Den Located"] = {
314900,
},
["Matriarch Cave 1 Emote"] = {
314901,
314902,
},
["Soul Surge"] = {
314912,
348134,
},
["Summon Manifestations 2 [DNT]"] = {
314913,
314914,
314915,
},
["Summon Manifestations 3 [DNT]"] = {
314918,
},
["Fragmented Halo"] = {
314920,
314922,
314930,
},
["Eagle Form"] = {
314921,
},
["Drain Anima Core"] = {
314923,
},
["Buzzer Beater Achievement Tester"] = {
314928,
},
["Eye of the Jailer: Soul Surge"] = {
314932,
},
["Necrotic Sentry"] = {
314934,
},
["Forgestrike"] = {
314937,
},
["Attuning Heart"] = {
315005,
315007,
},
["Rune 1 Zone Button"] = {
314941,
},
["\"Restless Dreamer\" First Conversation"] = {
314945,
},
["All Talked Out"] = {
314946,
},
["Test Summon Void Orb"] = {
314947,
},
["Dome Cosmetic"] = {
314948,
315089,
},
["Eye of the Jailer: Hunted"] = {
314949,
},
["Fog FX"] = {
314950,
},
["[DNT] LT Ghost VFX"] = {
314951,
},
["Baked Voidfin"] = {
314959,
},
["K'Bab"] = {
314960,
},
["Dubious Delight"] = {
314961,
},
["Ghastly Goulash"] = {
314962,
},
["Grilled Gnasher"] = {
314963,
},
["Cancel and Cleanup Quest 01 [DNT]"] = {
314964,
},
["Cancel and Cleanup Quest 04 [DNT]"] = {
314965,
},
["Scene 1A - Jealousy [DNT]"] = {
314968,
},
["Scene 1B - Arrogance [DNT]"] = {
314971,
},
["Scene 1C - Greed [DNT]"] = {
314972,
},
["Scene 2A - Lich King [DNT]"] = {
314976,
},
["Scene 2B - Void Lords [DNT]"] = {
314977,
},
["Scene 2C - Burning Legion [DNT]"] = {
314978,
},
["Scene 3 - All of Them [DNT]"] = {
314979,
},
["Start Inquisition [DNT]"] = {
314981,
},
["Force Cast: Determine Which Step I'm On [DNT]"] = {
314982,
},
["Send Event: Sins 1 [DNT]"] = {
314983,
},
["Send Event: Sins 2 [DNT]"] = {
314984,
},
["Send Event: Sins 3 [DNT]"] = {
314985,
},
["Portraying Xavius"] = {
314989,
344486,
},
["Cleanup NPCs"] = {
314990,
},
["Portraying Illidan"] = {
314991,
},
["Gather Mana"] = {
314997,
315204,
315236,
},
["Shadow Chisel"] = {
1260707,
},
["Rune Marker"] = {
315001,
},
["Rune 2 Zone Button"] = {
315004,
},
["Rune 3 Zone Button"] = {
315006,
},
["\"The Restless Dreamer\" Abandoned"] = {
315008,
},
["\"The Restless Dreamer\" Completed"] = {
315009,
},
["Bursting Shadows"] = {
315011,
},
["Missile: Expelled Anima (Kael'thas Visions) [DNT]"] = {
315015,
},
["Portal Closing Visuals"] = {
315017,
},
["Sentry Tracker"] = {
315020,
},
["Missile: Absorb Anima [DNT]"] = {
315021,
},
["Sentry Poker"] = {
315022,
315023,
427826,
},
["Sentry Ping (DNT)"] = {
315024,
315028,
315030,
315031,
315032,
315033,
},
["[DNT] Teleport - Chamber of Heart"] = {
315034,
},
["Despawn All Clones [DNT]"] = {
315044,
376453,
397522,
397546,
407050,
1280216,
},
["Summon Evolved Specimen"] = {
315045,
315047,
315048,
315049,
315050,
315051,
},
["Pet Battle Dungeon: Blackrock Depths"] = {
315054,
},
["Cosmetic Kneel"] = {
315055,
},
["Sentry Visible"] = {
315057,
},
["Bug Duo Achievement Spell A"] = {
315058,
},
["Anima Container"] = {
315061,
},
["Sins Credit"] = {
315068,
315069,
},
["Ping Self and Summons On Lich Death [DNT]"] = {
315078,
},
["Flames of Fury"] = {
389694,
395001,
},
["Dragon's Teeth"] = {
315087,
},
["Venthyr Illusion"] = {
315091,
},
["Iron Dash"] = {
315095,
},
["Mind Phase Transition In"] = {
315096,
315103,
315106,
315185,
316986,
317774,
},
["Living Chamber"] = {
315097,
},
["Fetch It"] = {
315107,
},
["Summon Anima Wisp"] = {
315109,
},
["Memory"] = {
315116,
335967,
336285,
340429,
457305,
457321,
457876,
},
["Bug Duo Achievement Spell B"] = {
315117,
},
["Activating Portal"] = {
315118,
315119,
},
["Bug Duo Achievement Spell C"] = {
315120,
},
["Bug Duo Achievement Cover"] = {
315128,
},
["Trust Fall"] = {
315130,
},
["Enter the Visions"] = {
315136,
},
["The Tarragrue is Near"] = {
315137,
},
["Disabling Plague Vat"] = {
315141,
},
["Follow the Trail"] = {
315143,
},
["Empowering Mortegore Sigil"] = {
315144,
315170,
315172,
315173,
},
["Leave the Visions"] = {
315147,
},
["Cosmetic - Runes"] = {
315148,
315167,
315171,
315174,
},
["Infuse the Eternal Flame"] = {
315151,
},
["Ping Huln"] = {
315153,
315239,
315824,
315835,
315836,
315837,
321788,
},
["Eye of Corruption"] = {
315154,
315169,
},
["Enter End of the Dream"] = {
315223,
337455,
},
["Library Defenses"] = {
315156,
315158,
},
["Leave End of the Dream"] = {
337450,
},
["[DNT] Convo - Pre-Attack"] = {
315162,
},
["Mirror Construction"] = {
315165,
},
["Commander's Pressence"] = {
315168,
315309,
},
["Chat Whisper Points 0 @ Target"] = {
315181,
},
["Draining Anima [DNT]"] = {
315183,
},
["Grand Delusions"] = {
315184,
315186,
318392,
318393,
319694,
319695,
319701,
},
["Archivist Visual"] = {
315188,
},
["[DNT] Black Empire Image"] = {
315191,
},
["Wild Book"] = {
315192,
315193,
},
["[COSMETIC, DNT] Intro 2"] = {
315200,
},
["Gathering Mana"] = {
315205,
},
["The Eternal Flame"] = {
315209,
},
["[DNT] Countess Mirror Teleport"] = {
315210,
315213,
348831,
},
["Flame Patches"] = {
315212,
315238,
},
["Offer Mana"] = {
315216,
315227,
315228,
},
["Summon Huln"] = {
315217,
323389,
},
["Maintain Summon: Huln"] = {
315218,
},
["Bone Growth"] = {
315245,
},
["Glimmerflies"] = {
315230,
321436,
322245,
322264,
322265,
322266,
},
["Cosmetic - Obelisk"] = {
315232,
},
["Hymn of Purity"] = {
315233,
338911,
},
["Assassin"] = {
315237,
},
["Smoking Head"] = {
315248,
},
["Ping Accuser, Kael'thas and Draka"] = {
315249,
},
["Phase 3: Prophet"] = {
315253,
},
["Illusionary Disciples"] = {
315255,
315256,
},
["Security Haywire"] = {
315260,
315262,
},
["[DNT] Countess Mirror Teleport Back"] = {
315264,
},
["Vita Portal"] = {
315265,
},
["Fleetwing Torch"] = {
315266,
},
["Crown of the Harvesters"] = {
315268,
315570,
315684,
332853,
354219,
},
["Forsaken Resolve"] = {
315273,
315310,
},
["[DNT] Summon Dellorah"] = {
315274,
315275,
319459,
},
["Mirror Teleport: To Maldraxxus"] = {
315280,
},
["Mirror Teleport: From Maldraxxus"] = {
315283,
},
["[DNT] Wave Event 01"] = {
315284,
},
["Gloop"] = {
420006,
},
["Light up Stalkers"] = {
315307,
},
["Light down Stalkers"] = {
315308,
},
["Spectral Bridle"] = {
315314,
},
["The Tithelord Intro"] = {
315318,
},
["Tampering with Command Crystal"] = {
315320,
},
["Anima Bubble"] = {
315321,
},
["Camping"] = {
315322,
315327,
},
["Ysera"] = {
315323,
315332,
},
["[DNT] Send Event - Stage 1 Done"] = {
315324,
},
["The Tithelord Intro - Mihaela"] = {
315325,
},
["The Tithelord Intro 03 - Clean Up"] = {
315328,
},
["The Tithelord Intro 04 - Clean Up Mihaela Only"] = {
315329,
},
["Tent"] = {
315331,
},
["[DNT] Mirror to Countess"] = {
315333,
},
["Campfire"] = {
315334,
315335,
398818,
},
["[DNT] Wave Event 02"] = {
315337,
},
["[DNT] Wave Event 03"] = {
315338,
},
["Between the Eyes"] = {
315341,
},
["Dreamcatcher A Start"] = {
315343,
},
["[DNT] Sand Pile"] = {
315346,
},
["The Stoneborn - Clean Up"] = {
315347,
},
["Ping Ysera"] = {
335999,
},
["Ysera Slain"] = {
315351,
315500,
},
["Mount Changer"] = {
315356,
315357,
},
["Larion Observation"] = {
315361,
},
["The Countess's Grasp"] = {
315365,
},
["Caravan"] = {
315368,
},
["Holy Explosion"] = {
315369,
},
["Glaive of Suffering"] = {
315373,
},
["Check Distance"] = {
315374,
315375,
315376,
},
["Dreamcatcher B Start"] = {
315377,
},
["Dreamcatcher C Start"] = {
315378,
},
["Maintain Summons: Shandris"] = {
315380,
},
["Summon: Shandris"] = {
315381,
},
["Maintain Summons: Qadarin"] = {
315382,
},
["Summon: Qadarin"] = {
315384,
},
["Portal Eye Cosmetic"] = {
315389,
},
["Chat Whisper Points 0 @ Self"] = {
315390,
},
["Dreamcatcher End"] = {
315397,
},
["Dreamcatcher A Credit"] = {
315398,
},
["Teleport: Necropolis"] = {
315402,
320594,
334637,
353033,
},
["Il'gynoth Whisper"] = {
315403,
315404,
315478,
315479,
315483,
315486,
315487,
},
["Cancel Flying"] = {
315408,
315409,
},
["[DNT] Stomp"] = {
315412,
},
["Stomping"] = {
315413,
466865,
1237659,
},
["[DNT] Emerging"] = {
315420,
},
["Finish End of the Dream"] = {
315421,
},
["Dreamcatcher B Credit"] = {
315423,
},
["Dreamcatcher C Credit"] = {
315424,
},
["[DNT] Mikanikos Holding Bubble of Crown Materials"] = {
315425,
},
["Destroyed Barricade"] = {
315432,
},
["Tome of Unspeakable Delicacies"] = {
315434,
},
["[DNT] Metals"] = {
315438,
},
["[DNT] Splat"] = {
315439,
},
["Winged Advance"] = {
315441,
316845,
},
["Death's Due"] = {
324165,
337430,
},
["Abomination Limb"] = {
323950,
335486,
335933,
383315,
431048,
},
["Ysera's Health Declines"] = {
315444,
315447,
},
["Store Canopy"] = {
315445,
},
["Unpack Canopy"] = {
315446,
},
["Death Credit"] = {
315448,
},
["Cast Guardians [DNT]"] = {
315450,
},
["Clear Guardians [DNT]"] = {
315451,
345747,
345748,
348751,
},
["Push Mount to Bars"] = {
315462,
315488,
315489,
},
["Cosmetic Hang Upside Down"] = {
315463,
},
["[DNT] Bell Cosmetic 1"] = {
315469,
},
["Cancel Condition Aura"] = {
315472,
},
["[DNT] Bell Cosmetic 2"] = {
315474,
},
["Embedding"] = {
315476,
},
["[DNT] Bell Cosmetic 3"] = {
315477,
},
["Force of the Flame"] = {
315480,
315481,
315537,
},
["Draven Flies into Mirror"] = {
315482,
},
["[DNT] Obsidian"] = {
315484,
},
["Cosmetic - Offhand Book"] = {
315493,
},
["Large Ritual Obelisk Area Denial"] = {
315494,
},
["Searing Heat"] = {
315497,
408851,
},
["[INTERNAL, DNT] Kill Trash"] = {
315498,
330494,
},
["[DNT] Eternal Flame"] = {
315499,
},
["Visuals"] = {
315501,
315503,
315693,
318354,
327438,
338943,
1250483,
},
["[DNT] Trigger Summons"] = {
315504,
},
["Valid"] = {
315509,
},
["Ping Skeletons [DNT]"] = {
315510,
339439,
},
["[DNT] Mikanikos Work on Forge"] = {
315518,
315519,
},
["Inanimate Skeleton [DNT]"] = {
315523,
},
["The Eye of the Jailer"] = {
315525,
334745,
},
["[DNT] Summon Alwin"] = {
315528,
},
["Masterful"] = {
320253,
},
["Ironwilled"] = {
315532,
},
["Cosmetic Stoneform"] = {
315536,
330971,
335592,
339421,
345968,
},
["[DNT] Emissary Tracker: Amathet"] = {
315538,
315539,
},
["Book Tornado Visuals [DNT]"] = {
315540,
},
["[DNT] Emissary Tracker: Aqir"] = {
315541,
315542,
},
["Expedient"] = {
320257,
},
["[DNT] Emissary Tracker: Mantid"] = {
315547,
315548,
},
["Versatile"] = {
320259,
},
["[DNT] Emissary Tracker: Mogu"] = {
315550,
315551,
},
["Severe"] = {
320261,
},
["[DNT] Emissary Tracker: N'Zoth (Uldum)"] = {
315555,
315556,
},
["[DNT] Emissary Tracker: N'Zoth (Vale)"] = {
315559,
315560,
},
["Tyrande Arrives"] = {
315566,
315568,
},
["Voras Phasing"] = {
315567,
},
["Glimpse of Clarity"] = {
315573,
},
["Ping Necromancer [DNT]"] = {
315577,
},
["At Temple"] = {
315581,
},
["Curse of the Harvesters"] = {
315583,
315612,
},
["Vita Charged"] = {
315787,
316522,
},
["Authority of Revendreth"] = {
315593,
329350,
329887,
329896,
340716,
341092,
341093,
341174,
},
["Venthyr Ability"] = {
315594,
},
["Miasma Immunity"] = {
315596,
},
["Summon Emeni"] = {
315598,
315599,
315934,
315935,
322731,
322732,
359896,
359897,
},
["Incorporating"] = {
315610,
},
["Alwin is Near"] = {
315614,
},
["Bunny Shouter [DNT]"] = {
315615,
},
["[DNT] Cancel Alwin Aura"] = {
315619,
},
["Fettered Mind"] = {
315624,
},
["Summon Daelos"] = {
315630,
315631,
},
["Pulling Enzyme Conduit"] = {
315634,
},
["Anima Conduit Beam"] = {
315635,
315670,
},
["Conversation to Threat List [DNT]"] = {
315636,
315646,
315652,
315653,
315654,
315655,
},
["Ping Self - If Demon Creator Fails Condition"] = {
315639,
},
["[DNT] Maintain Aura: Crown of the Harvesters 01"] = {
315641,
},
["[DNT] Credit - Void Conduit"] = {
315644,
315726,
},
["Kill Credit to Threat List [DNT]"] = {
315657,
},
["Attach Anima Conduit"] = {
315661,
315662,
},
["Pulling Bile Conduit"] = {
315666,
},
["Kill Credit: Interrogation Complete [DNT]"] = {
315669,
},
["Thrashing Tentacle"] = {
315673,
315820,
},
["Anima Conduit Cancel"] = {
315676,
},
["N'Zoth's Favor"] = {
315678,
315679,
},
["Emeni"] = {
325188,
},
["[DNT] Maintain Aura: Crown of the Harvesters 02"] = {
315686,
},
["Instill Life"] = {
315687,
},
["Combining..."] = {
315688,
},
["Summoning Sinfall Fiends"] = {
315692,
},
["Summon Crystal [DNT]"] = {
315694,
},
["Summon Gargoyle [DNT]"] = {
315701,
},
["Throes of Dismemberment"] = {
315712,
315713,
315714,
},
["Permanent Feign Death (Crit Wound Anim Kit + Stun) (No Movement)"] = {
315719,
},
["Onslaught"] = {
315720,
324425,
324429,
396718,
397474,
},
["[DNT] Ping Fans"] = {
315721,
},
["Soul Jumper"] = {
315729,
},
["Purity of the Worldsoul"] = {
315730,
316922,
},
["Ping Speaker"] = {
315731,
348052,
},
["[DNT] Ping Questgivers"] = {
315735,
315861,
327047,
327081,
},
["Void Charged"] = {
1227475,
},
["Construct"] = {
315738,
323564,
},
["Carrying Body"] = {
315739,
339358,
339429,
},
["Energized Anima Conduit"] = {
315741,
315743,
},
["Anima-Infused Strike"] = {
315745,
},
["Periodic Agony World State Updater"] = {
315754,
},
["Authority Given"] = {
315755,
},
["Shadehound Bite"] = {
315757,
},
["Void Shroud"] = {
315763,
315774,
1227516,
},
["Interact (Summon General Draven) [DNT]"] = {
315768,
},
["Reverse Cast: Ride [DNT]"] = {
315770,
319947,
356476,
362604,
},
["Anim Test - Cast to Channel"] = {
315775,
},
["Anim Test - Submerge to Submerged to Emerge"] = {
315776,
},
["[DNT] Ping Plague Deviser"] = {
315777,
},
["[DNT] Ping Plague Deviser - Cauldron Last"] = {
315778,
},
["[DNT] Ping Plague Deviser - Venom Last"] = {
315779,
},
["[DNT] Ping Plague Deviser - Spores Last"] = {
315781,
},
["Covered in Mud"] = {
315786,
},
["Initial Rp Credit [DNT]"] = {
315792,
},
["[DNT] Force Cast - Ping"] = {
315795,
},
["[DNT] Cancel - Instill Life"] = {
315797,
},
["Crippler"] = {
315802,
315803,
315804,
315805,
315806,
},
["Luminous Azerite Geode"] = {
315809,
},
["Ward of Unimaginable Brilliance"] = {
315810,
},
["Resplendent Warden's Badge"] = {
315811,
},
["Fermented Mixture"] = {
315814,
},
["[DNT] Spell Haste Scaling w/ Group Size"] = {
315815,
},
["Spicy Potion"] = {
315817,
},
["Final Judgment"] = {
315822,
315825,
315828,
},
["Hooded"] = {
315831,
},
["[DNT] Bell of Transport"] = {
315833,
},
["Slime Birth"] = {
315839,
},
["Sluggish Potion"] = {
315845,
316100,
},
["Sickening Potion"] = {
315849,
},
["[DNT] Piing Prisoner"] = {
315852,
},
["Shift Phase [DNT]"] = {
315855,
329411,
331351,
342289,
352240,
354181,
422421,
},
["Cancel Shift Phase and Despawn [DNT]"] = {
343915,
348399,
},
["Cascading Disaster"] = {
315857,
},
["Archival Research Database"] = {
315863,
},
["Tenebrous Gateway"] = {
315864,
},
["Throw Anima Container"] = {
315869,
346242,
},
["Summon: Maximus"] = {
315870,
},
["Summon: Floki"] = {
315871,
},
["Anim Test - ReadySpellOmni -> SpellCastOmni -> ChannelCast"] = {
315873,
},
["Anim Test - ReadyOmni to CustomSpell01"] = {
315874,
},
["Fury of N'Zoth"] = {
315875,
316198,
},
["Emeni Soul Chosen"] = {
315883,
},
["Cancel Shift Phase [DNT]"] = {
354187,
},
["[DNT] IN Redelav Hall"] = {
315898,
},
["Synapse Death"] = {
315899,
},
["Despawn Acidic Aqir"] = {
315905,
},
["Tentacle Skirt"] = {
315908,
315909,
315917,
315922,
315923,
},
["[DNT] Start 8.3 Main Line"] = {
315911,
315912,
315914,
315915,
},
["Relentless Pursuit"] = {
315918,
315945,
389819,
394828,
394829,
444776,
446040,
446044,
1262514,
1262516,
1262517,
},
["Carve Devourer Cleanup"] = {
315920,
},
["Credit: Dragon Remains"] = {
315925,
},
["Post Emeni Quests"] = {
315929,
},
["Mandible Slam"] = {
315947,
},
["Ra-den Energize"] = {
315950,
},
["Veil of Anguish Spawn"] = {
315953,
},
["Rod of Reclamation"] = {
315956,
},
["Pacify Gorm"] = {
315957,
},
["Teleport to Mechagon City"] = {
315958,
319451,
},
["[DNT] Condemn Soul"] = {
315977,
},
["[DNT] Relinquish Soul"] = {
315981,
},
["[DNT] Create Loot"] = {
315986,
},
["Bell of Remembrance"] = {
315989,
315990,
},
["Malevolent Glare"] = {
315991,
},
["Haunting Loneliness"] = {
315999,
},
["[DNT] Spawn Adds"] = {
316000,
316001,
},
["Eat Volatile Slurry"] = {
316002,
},
["Aspect Resilience"] = {
316006,
},
["Take Collectible"] = {
316010,
},
["Eat Noxious Carcass"] = {
316030,
},
["Eat Entropic Carcass"] = {
316031,
},
["Enter Garden ping [DNT]"] = {
316032,
},
["Summon Food"] = {
316038,
},
["Tell Food to Ride"] = {
316039,
},
["Summon Fragmented Spirit"] = {
316041,
},
["Enter Garden credit [DNT]"] = {
316048,
},
["Gargoyle - Mount Anim Replacements"] = {
316055,
},
["Portcullis Chain Pull"] = {
316058,
},
["Bursting Ground"] = {
429839,
},
["Anima Engine"] = {
316064,
316083,
},
["Corrupted Existence"] = {
316065,
317276,
},
["Extrication"] = {
316066,
368994,
461278,
},
["[DNT] Shadow of Vexiona VFX"] = {
316067,
},
["Throw Muck"] = {
316072,
348018,
},
["Scene, Small"] = {
316076,
},
["Broken Crystal"] = {
316079,
},
["Spirit Shackles"] = {
316082,
},
["[DNT] Candle Ping"] = {
316091,
},
["Hold Bone"] = {
316095,
},
["Devour Anima"] = {
316096,
316419,
316423,
320307,
350503,
350597,
365268,
},
["[DNT] Enter Phase First Time Cooldown Aura"] = {
316098,
},
["Vile Sting"] = {
316102,
316105,
},
["[DNT] Failsafe Teleport"] = {
316114,
},
["Mortal Striker"] = {
316141,
},
["Thunder Clapper"] = {
316152,
},
["Start Event [DNT]"] = {
316190,
356074,
356376,
375060,
391908,
407587,
},
["[DNT] Candle Ping 2"] = {
316195,
},
["Awakened Terror"] = {
316200,
316223,
1313762,
1313763,
1314096,
1314097,
1314100,
1314101,
},
["Mythic Add Creature Cosmetics"] = {
316210,
},
["Spit Filth"] = {
316213,
},
["Visectus Stare"] = {
316221,
331824,
337568,
},
["[DNT] Hide Players - Exit Vehicle Cancels"] = {
316228,
},
["Lost"] = {
316233,
1298796,
},
["Cleaving Strikes"] = {
316235,
316916,
384510,
384512,
440231,
1229313,
},
["Cursed!"] = {
316238,
318329,
},
["Placeholder Event Announce: Self [DNT]"] = {
316240,
},
["Dread Obelisk"] = {
316241,
},
["Animate Pebble"] = {
316244,
},
["Scroll of Teleportation"] = {
316255,
},
["Summon Ta'eran"] = {
316268,
316277,
},
["Lightning Pool Trigger Targetting"] = {
316269,
},
["Lightning Pool Trigger Targetting Aura"] = {
316270,
},
["Dundae's Attire"] = {
316272,
},
["Cultist Boss Melee Override"] = {
316273,
},
["Touch of Pain"] = {
316274,
},
["Placeholder Event Announce: Dest [DNT]"] = {
316280,
},
["Rotten Flesh"] = {
316281,
},
["Infestation"] = {
316285,
336782,
1294443,
},
["Reaper Knowledge"] = {
316287,
},
["Test [DNT]"] = {
316288,
383890,
401185,
407126,
434971,
452083,
1233427,
1279440,
1279578,
},
["Defend Qadarin credit [DNT]"] = {
316291,
},
["Void Knowledge"] = {
316292,
},
["Cosmetic Boss Submerge"] = {
316299,
316300,
317288,
},
["Pincers"] = {
316311,
317528,
},
["Bubbling Overflow Cosmetic Missile"] = {
316312,
316313,
},
["Dirt Clod"] = {
316314,
316315,
317531,
317532,
317533,
},
["[DNT] Sinstone Golem Chest"] = {
316316,
},
["Heart Chamber Tentacles"] = {
316324,
},
["Shielded Essence"] = {
316325,
},
["[DNT] Unstable Memory"] = {
316328,
316365,
},
["Read Sins"] = {
316329,
},
["[DNT] Well Fed"] = {
316330,
316335,
316342,
},
["Netherforge Muzzle"] = {
316338,
},
["Speed of Hoof"] = {
316341,
325938,
},
["Horned Blow"] = {
316344,
},
["[DNT] Treasure Chest Spawn"] = {
316345,
316346,
},
["Ravenous Enrage"] = {
316354,
},
["Winged Feather Fall Starting Knockback"] = {
316356,
},
["Vestigial Wings"] = {
316357,
342417,
},
["Lingering Essence of the Bewinged"] = {
316359,
},
["Moonberry's Warning"] = {
316363,
},
["Wielder of Shadow"] = {
316368,
},
["Kill Credit: Korayn Found"] = {
316369,
},
["Ping Korayn"] = {
316370,
330559,
330599,
330601,
330603,
334868,
},
["Ardenweald Vortex"] = {
316379,
316380,
},
["Wielder of the Void"] = {
316384,
},
["Ping - Bloody Lump"] = {
316388,
},
["Carry Cushion"] = {
316394,
},
["Shandris Depart ping [DNT]"] = {
316395,
345117,
345118,
},
["Carry Plant"] = {
316396,
},
["[INTERNAL, DNT] Phase Control - A"] = {
316398,
},
["[INTERNAL, DNT] Phase Control - B"] = {
316399,
},
["Maintain Summons: Thiernax Ride [DNT]"] = {
316400,
},
["Summon: Thiernax Ride [DNT]"] = {
316401,
},
["Improved Execute"] = {
316402,
316405,
397569,
397708,
1292024,
},
["[DNT] Ping Vashj to Read"] = {
316407,
},
["Sweep With Plant"] = {
316408,
},
["Homing Copter"] = {
316410,
},
["[DNT] Generic - Devourer Gorger Beam"] = {
316416,
354217,
},
["Load Escape Pod"] = {
316417,
},
["Cancel Maintain Summons: Thiernax Ride [DNT]"] = {
316418,
},
["Wild Hunt on the Move"] = {
316420,
343887,
343888,
},
["[DNT] Anima Missile Transform"] = {
316429,
},
["Ping - Dundae"] = {
316436,
},
["Martial Prowess"] = {
316440,
1273062,
},
["[DNT] Ping Followers to Despawn"] = {
316446,
},
["Fix-It-Stick Acquired"] = {
316447,
},
["Grab Em'"] = {
316448,
},
["[DNT] Ny'alotha Trinket Aura"] = {
316455,
},
["Stunned Bonetooth"] = {
316456,
316495,
343754,
343757,
},
["[DNT] Ny'alotha Trinket Aura CANCEL"] = {
316457,
},
["Illusionary Laughter"] = {
316458,
},
["Bagged Bonetooth"] = {
316462,
},
["Cosmetic - Confused State (Head)"] = {
316465,
1246086,
},
["Neonate Bonetooth"] = {
316466,
316554,
316555,
344814,
},
["[DNT] Ride Vehicle"] = {
316471,
316472,
322787,
344320,
348004,
359445,
381667,
414281,
430586,
446893,
453074,
462799,
465410,
465413,
1225031,
1228484,
1233795,
1290647,
1293882,
},
["Teleport to Court"] = {
316475,
},
["Defense Repaired Credit"] = {
316476,
},
["[DNT] Eject Passenger"] = {
316478,
},
["Corpse Tickler"] = {
316480,
326757,
326758,
326759,
326760,
},
["Heartpiercer Venom"] = {
316483,
316496,
316524,
},
["[DNT] Aspirant Ritual"] = {
316487,
316488,
316489,
317909,
317921,
317933,
},
["Mantid Fire Bomb"] = {
316492,
316500,
316512,
316516,
},
["Speed of the Four Winds"] = {
316530,
},
["Hideous Transformation"] = {
316532,
316581,
316603,
},
["Carrying Cushion"] = {
316535,
},
["Summon: Thiernax"] = {
316539,
319103,
319172,
},
["Maintain Summons: Thiernax (Guardian) [DNT]"] = {
316540,
319105,
319173,
},
["Madness: Split Personality"] = {
316557,
},
["Meaty Explosion"] = {
316558,
},
["Cosmetic Noxious Meat Pile"] = {
316570,
},
["Cosmetic Entropic Meat Pile"] = {
316576,
},
["Amberclaw Phermones"] = {
316579,
316586,
316592,
},
["Throw Rubble"] = {
316580,
322734,
323058,
369831,
},
["Veilwalking"] = {
316596,
316654,
347285,
365766,
365879,
},
["[DNT] Kill Credit - Rescue Stewards"] = {
316597,
},
["Shazam!"] = {
316601,
316602,
316613,
},
["Cancel Maintain Summons: Thiernax (Guardian) [DNT]"] = {
316604,
319106,
319174,
},
["Noxious Blast"] = {
316607,
},
["Skull Breaker"] = {
316609,
},
["Language Vulpera"] = {
316614,
},
["Devour Vitality"] = {
365400,
365401,
365420,
},
["Improved Rune Tap"] = {
316616,
},
["Enraging Toxin"] = {
316618,
316633,
316636,
},
["Clear Dissolve"] = {
316624,
},
["[DNT] Ping Stewards"] = {
316638,
},
["[DNT] Benchflip"] = {
316639,
},
["[DNT] Tableflip"] = {
316640,
},
["[DNT] Throw Fencepost"] = {
316641,
},
["Directing Thiernax"] = {
316649,
},
["Summon Willow"] = {
316655,
317240,
321781,
},
["Willow is Near"] = {
316656,
317239,
},
["Cancel Revive Override Button Aura [DNT]"] = {
316659,
},
["Dark Swarm"] = {
316663,
316674,
},
["[DNT] Redridge Farmer Vehicle"] = {
316665,
},
["Changed"] = {
316668,
316729,
},
["Unstable Void Essence"] = {
316672,
1215067,
1215076,
1215087,
1215093,
1215099,
1215101,
1215121,
1243586,
1243588,
1243602,
1243605,
1243613,
1243615,
1243616,
1250675,
},
["Cancel Maintain Summons & Override: Eventide Orchard [DNT]"] = {
316685,
},
["Tolbliteration"] = {
316687,
316692,
},
["Trusty Shotgun"] = {
316689,
},
["Irresistible Cheese"] = {
316693,
343087,
},
["Millie's Lemonade"] = {
316696,
},
["Rain of Books"] = {
316697,
316700,
},
["Madness: Promised Power"] = {
316707,
},
["[DNT] Generic - Devourer Mite Beam"] = {
316708,
},
["Charged Fusion Core"] = {
316709,
},
["Play Scene: Crisis at Splintertree"] = {
316715,
},
["Script Effect Play Scene"] = {
316719,
319080,
},
["[DNT] Start Mogu Assault"] = {
316720,
316721,
},
["[DNT] Credit - Tolbliteration"] = {
316726,
},
["Destroy Dark Fetish"] = {
316731,
},
["[INTERNAL, DNT ]Override Display Power (Bastion Anima)"] = {
316735,
},
["Ping - Slime Combine"] = {
316742,
1246962,
},
["Wrathion"] = {
316743,
316747,
316748,
370505,
412562,
},
["Throw Mystery Potion"] = {
316749,
316750,
316757,
316758,
316894,
317480,
},
["Burned Cyst"] = {
316751,
},
["Merging Blood"] = {
316752,
},
["Promised Power"] = {
316762,
316772,
},
["Bloody Arrival"] = {
316765,
},
["Suppress Resurrection"] = {
316769,
},
["Mind Collapse"] = {
316771,
},
["Phase B End Early"] = {
316775,
316812,
},
["Hidden Cloak Visual, Suppresses Shoulder Sheathing"] = {
316776,
},
["Anima Siphon"] = {
316787,
334848,
334870,
334924,
334925,
334930,
348285,
348290,
},
["Anima Siphon: +40 [DNT]"] = {
316793,
},
["Phase B End Early (Mythic)"] = {
316796,
},
["Return to Cathedral"] = {
316797,
},
["Anima Siphon Charged"] = {
316798,
},
["Ineffable Truth"] = {
316799,
316801,
},
["Runic Overflow"] = {
316803,
},
["Anima Siphon: Check % [DNT]"] = {
316804,
},
["Dummy Vehicle Ping"] = {
316805,
},
["Bestow Power"] = {
316807,
316808,
316888,
},
["Remove a Stack of Bestow Power [DNT]"] = {
316810,
},
["Anima Siphon: +10 [DNT]"] = {
316811,
},
["Twisted Appendage"] = {
316815,
1227295,
1227296,
1227300,
1303681,
1303682,
1303683,
1303684,
},
["Smoldering Egg"] = {
316816,
},
["Cosmetic Empowerment Channel"] = {
316817,
},
["[DNT] Cancel - Anima Siphon"] = {
316824,
},
["Fractured Earth"] = {
316837,
},
["Improved Rime"] = {
316838,
},
["Tutorial - Health (DNT)"] = {
316840,
316841,
},
["Unstable Phantasma Lure"] = {
316850,
},
["Maintain Summon: Soul 1 [DNT]"] = {
316851,
},
["Obsidian Ward"] = {
316852,
401279,
},
["Chained to Reliquary [DNT]"] = {
316854,
325556,
},
["Rage of the Stoneborn"] = {
316856,
},
["Ping Creature"] = {
316860,
368260,
},
["Stonedust Miasma"] = {
316861,
316862,
},
["Improved Festering Strike"] = {
316867,
},
["Pulling Thread"] = {
316868,
},
["Wanderlust"] = {
449383,
},
["Necromantic Summoning"] = {
316874,
},
["Swear Fealty"] = {
316884,
316907,
},
["Anima Barrage"] = {
316887,
321914,
321915,
321916,
321917,
321922,
323317,
325939,
325940,
325941,
325943,
325948,
337717,
339027,
339030,
346632,
346748,
},
["[DNT] Channel Amber Omni"] = {
316889,
},
["[DNT] Cancel - Bestow Power"] = {
316891,
},
["Horrific Visions Hard Objective 2"] = {
316895,
},
["Horrific Visions Hard Objective 1"] = {
316897,
},
["Horrific Visions Medium Objective 1"] = {
316899,
},
["Horrific Visions Medium Objective 2"] = {
316900,
},
["Eyes of the Forest"] = {
316904,
316909,
},
["Spy Nearby"] = {
316905,
},
["Available Sanity Orbs"] = {
316910,
},
["Stomp Food"] = {
316919,
316921,
316924,
},
["Gastric Fluids"] = {
316923,
316925,
},
["Thiernax Depart ping [DNT]"] = {
316928,
},
["Cast guardian ping spell [DNT]"] = {
316931,
},
["Tutorial - LFD (DNT)"] = {
316938,
},
["Witness Soul"] = {
316939,
325109,
},
["Assassin Spawn"] = {
316940,
},
["[DNT] Scene Transition"] = {
316943,
},
["Blade Area Denial Visual"] = {
316948,
},
["Voracious Charge"] = {
316951,
316952,
},
["[DNT] Cancel Redridge Farmer Vehicle"] = {
316953,
},
["Speak to Herne Credit"] = {
316957,
},
["Ashen Hallow"] = {
337050,
},
["Gouged Eye of N'Zoth"] = {
316964,
316988,
316989,
},
["Call of the Blades"] = {
316968,
},
["8.3 Raid - Ny'alotha - Push Loot - Boss 12"] = {
316969,
},
["Portal: Icecrown"] = {
336360,
336365,
},
["Ping Garrick (DNT)"] = {
316982,
},
["\"Defender of Azeroth\": Speak with Highlord Darion Mograine [DNT]"] = {
316983,
},
["Ping Garrick to ride Boar (DNT)"] = {
316984,
},
["Quick Strike"] = {
316995,
429374,
469928,
469929,
},
["Holding Animus Core"] = {
316998,
},
["AFM Aura"] = {
317002,
317732,
},
["Ping Dead"] = {
317005,
},
["Sinful Brand"] = {
337044,
},
["Ping Vashj"] = {
317011,
},
["Carry Fruit Barrel"] = {
317012,
},
["[DNT] Ping Vashj to Eat Animus core"] = {
317015,
},
["Empowered Arrow"] = {
317018,
317971,
352666,
},
["Anima Missile"] = {
317024,
317026,
321267,
325547,
326043,
326048,
326066,
326067,
328093,
328095,
328100,
328101,
328104,
328105,
328106,
328107,
328108,
328109,
328110,
328111,
328236,
328243,
328911,
332826,
},
["Event Reset"] = {
317056,
},
["Demonic Tutor"] = {
317062,
317284,
},
["Harvest Thoughts"] = {
320689,
320690,
},
["Wastewander Provisions"] = {
317067,
},
["Boss Spawn"] = {
317068,
},
["Containment Cell Visuals"] = {
317070,
317095,
317096,
317105,
317145,
324119,
332458,
340472,
343473,
},
["Learn Execute"] = {
317072,
},
["Hjalmar the Undying (DNT)"] = {
317074,
317283,
},
["Tutorial - Begin Class Quest (DNT)"] = {
317078,
},
["Mirror Teleport: Thornhill Manor"] = {
317079,
},
["[DNT] Ping Vashj to Torture Prisoner"] = {
317080,
},
["Chaining"] = {
317081,
317094,
},
["Prideful Soul"] = {
317082,
},
["Undying"] = {
317083,
358679,
},
["[DNT] Maintain Aura: Summon Prideful Soul"] = {
317084,
},
["Empowered Interrogation"] = {
317086,
},
["Play RTC: End of the Road"] = {
317087,
317089,
317098,
},
["Hitching"] = {
317093,
317243,
317244,
317543,
},
["Kill Credit: Corruption Tumor"] = {
317097,
317162,
},
["Learn Instant Poison"] = {
317100,
},
["Summon: Dredbat"] = {
317101,
},
["Feasting Soul Eater Area Trigger"] = {
317108,
319421,
319422,
},
["Packmate"] = {
317109,
},
["Play RTC: [???] Centurions Move Out"] = {
317111,
},
["Alert Soulstalker"] = {
317115,
},
["Invitation"] = {
317116,
},
["Phase 2 Transition"] = {
317123,
317132,
317134,
317144,
317146,
},
["[DNT] Credit - Tutorial Rare Kill"] = {
317124,
},
["Draining Channel [DNT]"] = {
317126,
},
["Chyrus's Humility"] = {
317128,
},
["Spawn Harvester"] = {
317129,
},
["Improved Vampiric Blood"] = {
317133,
},
["Portal Room"] = {
317135,
},
["Command Soul"] = {
317139,
317182,
317183,
},
["Anim Replacement - Mistress Dyrax"] = {
317140,
},
["Paladin Dissolve Out (STM)"] = {
317142,
},
["Twilight Devastation"] = {
1225042,
1225043,
},
["Grounds -> Temple Base"] = {
317150,
},
["Massive Cleave"] = {
317151,
317188,
320729,
},
["Transfer Vita"] = {
317152,
},
["Temple Base -> Grounds"] = {
317153,
},
["Override: Dread Prelude"] = {
317154,
},
["Transfer Void"] = {
317156,
},
["Thenios's Wisdom"] = {
317161,
},
["Reactive Mass"] = {
317163,
317164,
},
["Chained Necromancer"] = {
317167,
},
["[DNT] Ping Mephiles"] = {
317168,
},
["Necrotic Empowerment"] = {
317170,
355948,
355959,
},
["Droman Aliothe's Testimony"] = {
317171,
},
["Transfer Nightmare"] = {
317174,
},
["[DNT] Ping Vashj to Start Ritual"] = {
317178,
},
["Vesiphone's Purity"] = {
317180,
},
["Xandria's Courage"] = {
317181,
},
["Ping - Ladder Boss Opponents"] = {
317184,
317187,
},
["Droman Tashmur's Testimony"] = {
317185,
},
["Blocker: Stay in Combat Phase"] = {
317186,
},
["Strong Shoulders"] = {
317192,
},
["Summon Themelios"] = {
317195,
},
["Quest Invisibility 1 (DNT)"] = {
317196,
},
["Runic Strikes"] = {
317198,
},
["Summon Stilios"] = {
317199,
},
["Summon Koryfis"] = {
317201,
},
["Vision of Deception"] = {
317203,
},
["Close Cropped"] = {
317205,
},
["Gutgruk (DNT)"] = {
317207,
},
["Gutgruk the Tough (DNT)"] = {
317208,
},
["Instant Healing"] = {
317209,
},
["Void-Touched Skull"] = {
317211,
},
["Void-Touched Hands"] = {
317212,
},
["Frostreaper"] = {
317214,
1230301,
1230306,
},
["[DNT] Eating"] = {
317215,
362744,
1277477,
},
["Void-Touched Souvenir Totem"] = {
317217,
317218,
317925,
},
["Necrotic Field (DNT)"] = {
317220,
},
["[DNT] Ping Vashj and Mephiles to End Ritual"] = {
317235,
},
["Summon: Dreadbane"] = {
317236,
317248,
},
["Cosmetic - Venthyr Bell"] = {
317246,
},
["Necrotic Barrier"] = {
331032,
},
["Infinite Stars"] = {
1227210,
1227212,
},
["[DNT] Infesting"] = {
317261,
},
["AFM Stacks"] = {
317263,
},
["Korayn's Testimony"] = {
317264,
},
["AFM Widget Best Cat"] = {
317268,
},
["Ping Stilios"] = {
317269,
317572,
},
["Ping Koryfis"] = {
317270,
317271,
},
["Failure Credit (DNT)"] = {
317281,
},
["Ping Themelios"] = {
317282,
317573,
},
["Mind Phase"] = {
317296,
},
["[DNT] Ping Body"] = {
317298,
},
["[DNT] Burning"] = {
317299,
317305,
353675,
1306219,
1306237,
},
["Refresh"] = {
317300,
317316,
343549,
},
["Might of Maldraxxus"] = {
317304,
317685,
320050,
325863,
334387,
334388,
339446,
341090,
341091,
341170,
356699,
362180,
362181,
},
["[DNT] Kill Credit - Crystal 1"] = {
317306,
},
["[DNT] Despawn Bodies"] = {
317308,
},
["\"Defender of Azeroth\": 01 Death Gate Master [DNT]"] = {
317309,
},
["Kyrian Beam Channel"] = {
317310,
317746,
321534,
331309,
},
["[DNT] Kill Credit - Crystal 2"] = {
317312,
},
["[DNT] Kill Credit - Crystal 3"] = {
317313,
},
["[DNT] Kill Credit - Crystal 4"] = {
317314,
},
["[DNT] Place Here"] = {
317317,
},
["Condemn"] = {
317320,
337056,
},
["[DNT] Toss Scroll"] = {
317322,
},
["[DNT] Toss Thing"] = {
317323,
},
["Scroll Tray"] = {
317325,
},
["[DNT] Checkpoint 1"] = {
317332,
},
["[DNT] Checkpoint 2"] = {
317333,
},
["[DNT] Checkpoint 3"] = {
317334,
},
["Lady Moonberry's Testimony"] = {
317335,
},
["[DNT] Checkpoint 4"] = {
317336,
},
["Cancel All Conversations"] = {
317338,
332208,
347754,
},
["Play IGC: Reborn"] = {
317340,
317342,
},
["Reluctant Soul"] = {
317341,
338646,
},
["Repentant"] = {
317343,
},
["Fear Stricken"] = {
317345,
317347,
},
["Considering Past Mistakes"] = {
317346,
},
["Summon Lindie"] = {
317351,
322525,
},
["Lindie Springstock"] = {
317353,
343532,
},
["Void Disruption"] = {
317357,
317363,
},
["Lich Missiles"] = {
317365,
317366,
317369,
317393,
317399,
},
["Push the Attack"] = {
317373,
317376,
317592,
},
["Stubborn Soul"] = {
317381,
},
["[DNT] Cosmetic Death Spawn State"] = {
317384,
},
["Boarding Up"] = {
317390,
325380,
325407,
325417,
},
["Second Sight"] = {
317394,
},
["Lich Missiles Player Targeting Dummy"] = {
317396,
},
["Ward (Bubble)"] = {
317400,
317402,
},
["Ward Accuser's Sinstone"] = {
317403,
},
["Hammer & Chisel"] = {
317406,
1219534,
},
["[DNT] Cosmetic Cannibalize Spawn State"] = {
317421,
},
["Chamber of Heart RP Scene Script"] = {
317425,
},
["Dragging Mephiles"] = {
317431,
320169,
},
["[DNT] Cancel - Dragging Mephiles"] = {
317437,
},
["Essence of Chi-Ji"] = {
317439,
317444,
},
["[DNT] Bat Event Over"] = {
317450,
},
["Flag Quest - Convo Seen (DNT)"] = {
317481,
},
["[DNT] Trap Placed"] = {
317486,
317600,
317604,
317606,
317607,
317608,
317609,
317611,
317613,
},
["[DNT] Spear of Courage"] = {
317487,
},
["[DNT] Cosmetic ChannelOmni Spawn State"] = {
317492,
},
["Delay Stun"] = {
317498,
},
["Corrupting Bind"] = {
317503,
},
["Carry Rubble"] = {
317508,
},
["Pulling Leg Beam"] = {
317510,
},
["End Summon"] = {
317524,
},
["Equip Saw"] = {
317526,
},
["Assisting Marileth"] = {
317534,
},
["Ping Marileth"] = {
317540,
},
["Toss Potion"] = {
317541,
1227502,
},
["[DNT] Ping NPC"] = {
317542,
1217722,
},
["Burrowing Mite Leg"] = {
317544,
},
["Wastewander Flamethrower"] = {
317550,
},
["Voidwalker Missile Left (DNT)"] = {
317556,
},
["Swooping Lunge"] = {
317559,
317561,
},
["Void Stomp"] = {
317563,
},
["Voidwalker Missile Right (DNT)"] = {
317564,
},
["Carry Exercise Orb"] = {
317568,
},
["Terrified Soul"] = {
317569,
317577,
},
["Carry Many Crates"] = {
317570,
},
["Strong Shoulders Cleanup"] = {
317575,
},
["Terrified Soul Area Trigger"] = {
317576,
319423,
319424,
},
["Heart Chamber Eye Cover"] = {
317578,
},
["[DNT] Mage Armor"] = {
317580,
},
["Killing Blow 1H"] = {
317590,
},
["Dueling Warlord Cosmetic Fighting"] = {
317593,
},
["[DNT] Spinning"] = {
317594,
317603,
},
["Amber Vessel Destruction"] = {
317596,
},
["[DNT] Trap Triggered"] = {
1327938,
},
["Burning Bodies"] = {
317615,
},
["Gravitic Entrapment"] = {
317618,
317640,
},
["[DNT] Scourge Attack"] = {
317619,
317629,
},
["General Kaal Defeated"] = {
317620,
},
["Maw-Touched Venom"] = {
317622,
317623,
317624,
317655,
317657,
},
["[DNT] Ping Egg"] = {
317633,
},
["[DNT] Cancel Scourge Attack"] = {
317636,
},
["Titanic Purification"] = {
317647,
},
["Toss Trap"] = {
317650,
317652,
319445,
319979,
320010,
320020,
354272,
354284,
},
["[DNT] Cocoon"] = {
317651,
317690,
},
["Ping Summoning Controller"] = {
317654,
},
["Insidious Venom"] = {
1302621,
1302624,
1302625,
1302662,
1303478,
},
["Rage of the Corruptor"] = {
317669,
},
["Shackled Soul Area Trigger"] = {
317674,
319425,
319426,
},
["[DNT] Throw Bottle Vehicle"] = {
317677,
},
["Anima Cloud"] = {
317678,
},
["Bell Missiles"] = {
317680,
317681,
},
["Trap Primed"] = {
317683,
},
["[DNT] Hold Bottle"] = {
317684,
},
["[DNT] Explode"] = {
317686,
433552,
436715,
1295169,
},
["Begin Assault"] = {
317687,
},
["[DNT] Cancel - Carriage Ride"] = {
317688,
},
["Necrotic Chains"] = {
317691,
317709,
317712,
317737,
317738,
321270,
335687,
},
["Learn Ability/Skill"] = {
317692,
},
["Summon Vengeful Soul"] = {
317694,
},
["Injured FX"] = {
317696,
},
["Bonespike Visual"] = {
317698,
},
["Summon Tormir"] = {
317701,
},
["[DNT] Throw Javelin"] = {
317702,
317739,
},
["Binding Vines"] = {
317705,
},
["Kyrian Healing Missiles"] = {
317714,
317715,
},
["Injured Flying FX"] = {
317717,
},
["Veiled Sight"] = {
317719,
},
["Phase Enforcement"] = {
317722,
317725,
},
["Free Fae"] = {
317734,
332884,
},
["Dreamweaver's Healing"] = {
317735,
},
["Crate Toss"] = {
317747,
321404,
},
["Pulling Vines"] = {
317758,
},
["Corruption Death (DNT)"] = {
317762,
},
["Gained Reputation"] = {
317766,
},
["Javelin Leap"] = {
317770,
317771,
317815,
317820,
},
["Paragon Spawn"] = {
317772,
},
["[DNT] Anima State Chest"] = {
317777,
317914,
},
["Stygia Eruption"] = {
317779,
317781,
},
["Ping Warbeast"] = {
317784,
},
["Alpaca Saddlebags"] = {
317795,
},
["Soul Hole Periodic"] = {
317803,
},
["Magic Quill (No Talking)"] = {
317809,
},
["Soul Hole Area Trigger"] = {
317810,
319427,
319428,
},
["Sicklethorn Vines"] = {
317811,
},
["Remove Sicklethorn Vines"] = {
317812,
317813,
},
["Moat Trigger"] = {
317814,
},
["Extracting Histories"] = {
317817,
},
["Abom Explosion Credit"] = {
317822,
},
["Abom Explosion Scene"] = {
317823,
},
["[DNT] Visions Food Buff"] = {
317828,
},
["[DNT] Credit - Elite Objective Complete"] = {
317831,
317833,
},
["Kill Credit: Elite Objective"] = {
317834,
},
["Niya's Instructions"] = {
317837,
},
["Rapier in Wolf"] = {
317842,
},
["Radiating Blade"] = {
317853,
},
["Draconic Empowerment"] = {
317859,
},
["Stolen Blood"] = {
317861,
},
["Warm Up Maldraxxus Finale Scenario"] = {
317867,
},
["Javelin Throw"] = {
317875,
317876,
319411,
319924,
324309,
},
["Energized Spirit"] = {
317878,
319444,
351078,
},
["Tutorial - Mounts (DNT)"] = {
317879,
},
["Tutorial - Specs (DNT)"] = {
317881,
},
["Void Blessing"] = {
317885,
},
["Jump To Dest, Set Anchor"] = {
317886,
},
["[DNT] Credit - War Wagon"] = {
317887,
},
["[DNT] Credit - War Wagon Objective Complete"] = {
317888,
},
["[DNT] Ping Vashj to Run Off to Ritual Site"] = {
317889,
},
["Play Flute"] = {
317891,
},
["Shard of Sanity"] = {
317896,
},
["Stoneshard Dagger"] = {
317899,
},
["Drinking Mysterious Vial"] = {
317910,
},
["Razor Clip"] = {
317916,
},
["Memory Extraction Phasing"] = {
317917,
},
["Placing Spider"] = {
317919,
317922,
317924,
},
["Stygian Rush"] = {
317923,
},
["[DNT] Enrage Ready"] = {
317930,
},
["[DNT] Activate Stalkers"] = {
317937,
},
["[DNT] Generic - Kyrian Cast Omni"] = {
317945,
},
["[DNT] Deactivate Stalkers"] = {
317946,
},
["Gorm Glue"] = {
317950,
317952,
317954,
317960,
},
["[DNT] Ping Vashj to Fight Mor'Bitan"] = {
317949,
},
["Interact (Send Event) [DNT]"] = {
317953,
319580,
319928,
351855,
359771,
362591,
362989,
397361,
},
["Spell Thrower"] = {
317957,
},
["Blink Step"] = {
317958,
322292,
327811,
329013,
329749,
329750,
337780,
338837,
339913,
342005,
357199,
},
["Dustborn Storm"] = {
317962,
317972,
1283123,
},
["[DNT] Ping Vashj to Shoot Mor'Bitan"] = {
317964,
},
["[DNT] Spear Visual"] = {
317977,
387029,
},
["Infuse Anima"] = {
317982,
},
["Not USed"] = {
317988,
},
["In Normal Phase"] = {
317992,
},
["Tutorial - Holy Power (DNT)"] = {
317993,
317994,
},
["Inert Guardian"] = {
317995,
},
["Summon Starchy"] = {
317996,
},
["Summon Kevin"] = {
317997,
350680,
350681,
},
["Quest Launch [DNT]"] = {
318004,
416710,
},
["Warlord's Challenge"] = {
318006,
},
["Duel Strike"] = {
318007,
318012,
318023,
},
["Obliterated Soul"] = {
318010,
318011,
},
["Duel Soak Visual Area Trigger"] = {
318018,
},
["Duel Soak Visuals"] = {
318019,
318020,
},
["Necrotic Spear"] = {
318022,
},
["Collect Eggling"] = {
318027,
318033,
318042,
318047,
318048,
318050,
318054,
},
["Collect Egg"] = {
318029,
},
["Duel Fixate"] = {
318030,
},
["[DNT] Summon Stingers"] = {
318034,
318035,
},
["Summon Caster"] = {
318036,
},
["Duel Cover"] = {
318037,
},
["[DNT] Warning Bell"] = {
318041,
318043,
},
["Anima Stores"] = {
318046,
321927,
},
["Summon: Quest Crypt 1 [DNT]"] = {
318053,
},
["Might of Blades"] = {
318055,
318057,
},
["Summon: Quest Crypt 2 [DNT]"] = {
318056,
},
["Humble Resolve"] = {
318058,
},
["[DNT] Aqir Egg"] = {
318061,
},
["Anima-Filled [DNT]"] = {
318064,
},
["Summon: Quest Crypt 3 [DNT]"] = {
318067,
},
["Unbalanced"] = {
318071,
},
["Summon: Quest Crypt 4 [DNT]"] = {
318072,
},
["Nodding Off"] = {
318073,
318074,
318075,
},
["Unholy Axe"] = {
318080,
318081,
},
["Emeni's Heart"] = {
318082,
},
["Stone Fiend on Arm [DNT]"] = {
318083,
},
["Summon Gateway"] = {
318091,
},
["Traverse Dimensions"] = {
318092,
318093,
319314,
319341,
},
["Activate Gateway"] = {
318094,
318095,
318096,
318097,
318098,
472482,
},
["[DNT] Gyrocopter Rope"] = {
318099,
},
["[DNT] Carry Incubator"] = {
318100,
},
["[DNT] Marked"] = {
318101,
},
["Finishing Blow"] = {
318102,
},
["Summon Temel: QUEST [DNT]"] = {
318103,
},
["Ping - Marileth"] = {
318104,
},
["Vesper of Veilflight"] = {
318105,
},
["Boon of the Black Prince"] = {
318108,
},
["Necromancy Ring"] = {
318119,
},
["Shadow Slip"] = {
318121,
318126,
},
["[DNT] Dark Sermon 04"] = {
318130,
},
["[DNT] Dark Sermon 05"] = {
318131,
},
["[DNT] Dark Sermon 06"] = {
318132,
},
["Blessing of the Damned"] = {
318133,
},
["Ping Mograine"] = {
318136,
368016,
},
["[DNT] Advance Stage"] = {
318138,
},
["[DNT] Credit - Egg Hatched"] = {
318139,
},
["Cosmetic Unstable Afterimage"] = {
318142,
},
["Hollowed Dredbat Fang"] = {
318145,
},
["Slay"] = {
318147,
318204,
327772,
327774,
355269,
442424,
},
["Horn Aura"] = {
318153,
},
["[DNT] Credit - Yu'gaz Picked"] = {
318155,
},
["Release Memory"] = {
318156,
318167,
318175,
318176,
318177,
318353,
},
["[DNT] Credit - Bitey Picked"] = {
318157,
},
["[DNT] Credit - Reginald Picked"] = {
318160,
},
["[DNT] Credit - Spike Picked"] = {
318161,
},
["Bug Dissolver"] = {
318172,
319189,
},
["Bone Wing Visual"] = {
318166,
},
["[DNT] Place Meat"] = {
318168,
},
["[DNT] Ping - Beast Meat"] = {
318169,
},
["[DNT] Ping - Bug Meat"] = {
318171,
},
["[DNT] Ping - Void Meat"] = {
318182,
},
["The Horned Hunter"] = {
318186,
321057,
},
["The Night Warrior"] = {
318188,
},
["[DNT] Hop"] = {
318191,
},
["Event Horizon"] = {
319261,
1234898,
1234899,
1234900,
1234901,
1235291,
1252819,
1257711,
1257713,
1257916,
1257921,
1257922,
1257923,
1260359,
},
["[DNT] Necro Orb"] = {
318199,
},
["[DNT] Ping - Void Meat (Daily)"] = {
318200,
},
["Holy Burst"] = {
318205,
318206,
},
["[DNT] Ping - Amathet Toys"] = {
318203,
},
["[DNT] Ping - Sandstone Hatchling"] = {
318209,
},
["Soul Shard Missile"] = {
318215,
},
["Deadly Momentum"] = {
1250271,
1250272,
},
["[DNT] Ping - Mogu Anima"] = {
318228,
},
["Warlord's Might"] = {
318238,
},
["Death (DNT)"] = {
318240,
},
["Summon Veilwing"] = {
318241,
},
["[DNT] Ping - Royal Jelly"] = {
318244,
},
["[DNT] Credit - Royal Jelly"] = {
318249,
},
["Unstable Damage Watcher"] = {
318253,
},
["Anima Overload"] = {
318259,
325599,
325600,
},
["Begin Conversation"] = {
318288,
318290,
318291,
318292,
325198,
325199,
325200,
},
["Blessing of the Archon"] = {
318295,
345499,
},
["Unmaking"] = {
318296,
},
["Heat Scanner"] = {
318298,
},
["Shadowbarb Hatchling"] = {
318320,
318328,
318330,
},
["[DNT] Change Name - Bitey"] = {
318310,
},
["[DNT] Play RTC: Kleia's Ascension"] = {
318313,
},
["Alert Zelek"] = {
318314,
},
["Awaken (DNT)"] = {
318318,
},
["[DNT] Minus Kill"] = {
318322,
},
["[DNT] Normal  Kill"] = {
318323,
},
["[DNT] Elite Kill"] = {
318324,
},
["[DNT] Rare Kill"] = {
318325,
},
["[DNT] Rare Elite Kill"] = {
318326,
},
["Listen to Moonberry Credit [DNT]"] = {
318331,
},
["[DNT] Credit - Training Complete"] = {
318332,
},
["[DNT] Level Up"] = {
318338,
},
["Avatar of the Shadowlands"] = {
318339,
318342,
318344,
},
["[DNT] Generic - Kyrian Ready Omni"] = {
318343,
},
["Sunset (DNT)"] = {
318347,
},
["[DNT] Kill"] = {
318348,
},
["Soul Stream"] = {
318350,
318366,
},
["Stormstout Brew"] = {
318352,
},
["Night Warrior Cleanup"] = {
318355,
},
["[DNT] Change Name - Yu'gaz"] = {
318356,
},
["[DNT] Change Name - Reginald"] = {
318357,
},
["[DNT] Change Name - Spike"] = {
318358,
},
["Unleashing Anima"] = {
318362,
319923,
},
["[DNT] Hatchling Dance"] = {
318372,
},
["Well Gorged Achievement Tracker"] = {
318373,
},
["Missile: Summon Manifestation (Flavor) [DNT]"] = {
318374,
},
["Periodic: Cast Missile (Flavor) [DNT]"] = {
318375,
},
["Summon Manifestation (Flavor) [DNT]"] = {
318376,
},
["Amber Bolt Targeting"] = {
318377,
},
["Expert Advice Emeni"] = {
318379,
},
["Heart Chamber Rim Effect"] = {
318380,
},
["Absorbing Charge"] = {
318382,
318383,
318395,
},
["Expert Advice Marileth"] = {
318390,
},
["Great Worm's Foul Stench"] = {
318391,
318619,
},
["Breath From Beyond"] = {
318394,
},
["Reconstituted Blood"] = {
318396,
},
["[DNT] Flag Daily Tracker"] = {
318398,
},
["Play Scene - Cosmetic Flavor"] = {
318399,
},
["Expert Advice Are'lon"] = {
318400,
},
["Cosmetic - Stoneskin - Gargoyle"] = {
318401,
},
["Push Wheelbarrow"] = {
318403,
352558,
1255304,
},
["Tenderizing Smash"] = {
318406,
},
["Discordant Whispers"] = {
318491,
},
["Green Potion"] = {
318425,
409636,
},
["Stew Ward"] = {
318426,
318987,
},
["Swarmed"] = {
318452,
},
["[DNT] Gateway to Beyond"] = {
318533,
},
["[DNT] Portal Cast Enabled"] = {
318535,
},
["[DNT] Jump Out"] = {
318545,
},
["Private Showing"] = {
318546,
},
["Leave Incubator"] = {
318549,
},
["Vil'thik Mutation"] = {
318550,
},
["Anima Spear"] = {
318563,
318577,
318578,
318599,
318703,
318885,
318903,
318914,
319345,
},
["Fox Hunting"] = {
318582,
},
["The Plan"] = {
318591,
},
["Vile Proclamation"] = {
326417,
},
["Floor 6"] = {
318624,
},
["Floor 11"] = {
318627,
},
["Floor 16"] = {
318628,
},
["Summon Paranomos"] = {
318633,
},
["Minions!"] = {
318634,
318936,
348772,
},
["Summon Racklesnatz"] = {
318637,
},
["Summon The Goob"] = {
318639,
},
["Floor 1"] = {
318648,
352894,
},
["Slippery Lil' Guy"] = {
318679,
},
["Scamper!"] = {
318680,
442414,
442415,
1281715,
},
["Tripped"] = {
318685,
},
["Catch Renny"] = {
318692,
318693,
},
["[DNT] Curling"] = {
318695,
},
["[DNT] Immune To Bolster"] = {
318696,
},
["Ravenous Hatred"] = {
318706,
318811,
318816,
318837,
318845,
319057,
319115,
319476,
},
["Cue Paranomos"] = {
318709,
318719,
},
["Anima Empowerment"] = {
318718,
},
["Catch that Fox!"] = {
318722,
318726,
318733,
318802,
318803,
318882,
318883,
},
["Cue Racklesnatz"] = {
318731,
318732,
318749,
318750,
},
["Escape Timer"] = {
318735,
},
["Cancel Fox Hunting"] = {
318752,
},
["Chase Mouse"] = {
318753,
},
["Cue the Goob"] = {
318756,
318757,
},
["Psychophage Spawn"] = {
318766,
318767,
},
["Collect Anima"] = {
318776,
318778,
322476,
},
["Ghostly Cosmetic (Hover, Allow While Dead)"] = {
318781,
},
["Anima Wisp"] = {
318792,
},
["Cancel All Maintain Summons/Despawn Personal Phase [DNT]"] = {
318794,
},
["Bladed Slash"] = {
318796,
},
["Raise Spectres"] = {
318798,
330788,
},
["Slashing Edge"] = {
318807,
},
["Portal to Paradise"] = {
318820,
},
["Netherhollow"] = {
318826,
},
["Erupting Strikes"] = {
318835,
318841,
318857,
},
["Cosmetic Summon In Gargoyle Male"] = {
318858,
324237,
344872,
},
["Ravenous Shield"] = {
318860,
},
["Lingering Flies"] = {
318862,
},
["Foul Stench From Beyond"] = {
318872,
},
["Renny Hidden Passive"] = {
318886,
},
["Renny Blink"] = {
318887,
},
["You're Interesting"] = {
318902,
318904,
},
["Bladerang"] = {
318911,
318979,
318992,
},
["Cancel maintain summons"] = {
318912,
347828,
347832,
347834,
347835,
},
["Grasping Spirit"] = {
318924,
318925,
},
["Grasping Spirit Teleport Self"] = {
318928,
},
["Vulpin Shenanigans"] = {
318939,
},
["Sinblade"] = {
319009,
},
["Festering Belch"] = {
334927,
},
["Next Realm!"] = {
318953,
},
["Ability Chooser"] = {
318954,
},
["Manor of Minions"] = {
318959,
},
["Fist of Krengaath"] = {
318988,
318996,
318997,
319077,
319087,
319088,
319092,
319093,
319094,
319095,
319096,
},
["Fist of Krengaath Dummy Aura"] = {
318989,
},
["Deathgrasp Armor"] = {
318998,
},
["Voice of the Jailer"] = {
319000,
},
["Ravenous Dive"] = {
319002,
319014,
1245404,
1245406,
1245839,
1248151,
1248153,
1257693,
1259403,
1259824,
},
["Release the Hounds!"] = {
319003,
319007,
},
["Desperate Frenzy"] = {
319011,
},
["Misty Step"] = {
319012,
337887,
},
["[DNT] Burrow"] = {
319018,
319024,
319025,
},
["Regenerative Molt"] = {
319021,
},
["Darkened Gust"] = {
319026,
},
["Improved Shiv"] = {
319032,
},
["Punch Tree"] = {
319034,
},
["[DNT] Mustered Wagon"] = {
319036,
},
["[DNT] Mustering"] = {
319037,
},
["Flummoxed"] = {
319039,
},
["Elethium Weights"] = {
319041,
347968,
},
["Read Inquisitor Stelia's Sinstone"] = {
319043,
},
["Gorgoa"] = {
319044,
326951,
},
["Read Inquisitor Vilhelm's Sinstone"] = {
319049,
},
["Summon Vanquished Soul"] = {
319052,
},
["Elethium Veil"] = {
319056,
356954,
},
["Floor 21"] = {
319060,
},
["Floor 26"] = {
319061,
},
["[DNT] Credit Check"] = {
319062,
319072,
},
["Improved Wound Poison"] = {
319066,
},
["[DNT] Willowblossom Gossip Convo 1"] = {
319067,
},
["[DNT] Willowblossom Gossip Convo 2"] = {
319068,
},
["[DNT] Willowblossom Gossip Convo 3"] = {
319069,
},
["Corrosive Gunk"] = {
1215413,
},
["[DNT] Willowblossom Combat Convo 1"] = {
319073,
},
["[DNT] Willowblossom Combat Convo 2"] = {
319074,
},
["[DNT] Create Tonal Mallet"] = {
319075,
},
["Play Scene: Easy Money"] = {
319081,
347682,
},
["Darkwing Rebel"] = {
319083,
321933,
321941,
328220,
},
["Mist Decoy"] = {
319085,
319086,
319089,
},
["Lightspawn Freed (DNT)"] = {
319108,
},
["Combining"] = {
1242050,
},
["Speak with Alexstrasza Credit"] = {
319114,
},
["[DNT] Ping - Watcher Doors Closing"] = {
319116,
},
["Dormant Stoneborn Executor"] = {
319118,
},
["Construction Window: Stoneborn Executor [DNT]"] = {
319119,
},
["Contribute Anima [DNT]"] = {
319122,
},
["Ping Alexstrasza for RP"] = {
319123,
},
["[DNT] Wielding Fearbreaker"] = {
319130,
},
["Cancel Stew Ward"] = {
319133,
},
["Light Ritual (DNT)"] = {
319137,
},
["Override: Inquisitor Stelia [DNT]"] = {
319143,
},
["Mite Holding Soul"] = {
319144,
},
["Teleport to Mite"] = {
319146,
},
["Ping Varlassen 1"] = {
319154,
},
["Anima Blast"] = {
319155,
319156,
353592,
364194,
368731,
},
["Ask for Secret Credit"] = {
319159,
},
["Light's Boon"] = {
319160,
},
["[DNT] Cancel Convo - Uldir Diagnostic"] = {
319161,
},
["[DNT] Cancel Convo - Network Diagnostics"] = {
319162,
},
["[DNT] Cancel Convo - Uldaman Diagnostics"] = {
319163,
},
["[DNT] Cancel Convo - Ulduar Diagnostics"] = {
319164,
},
["[DNT] Cancel Convo - Chamber Intro"] = {
319165,
},
["Return with Book Credit"] = {
319166,
},
["Cancel Knockback Trigger"] = {
319169,
},
["[DNT] Titan Channel"] = {
319170,
},
["Countercurse Channel Done credit"] = {
319176,
},
["Cast Counter Curse"] = {
319177,
345021,
345227,
},
["Cosmetic Glow"] = {
319179,
},
["Channel Portal"] = {
319180,
319183,
1241576,
1268963,
},
["Perform Counter-curse!"] = {
319181,
},
["[DNT] Generic - Dark Kyrian Drain Beam Channel on Stalkers"] = {
319182,
},
["Petrifying Roar"] = {
319186,
},
["Devourer Beam"] = {
319193,
319436,
},
["Kill Credit: Destroy Statue [DNT]"] = {
319195,
388737,
},
["Kill Credit: Dig Dirt [DNT]"] = {
319196,
},
["Kill Credit: Destroy Planks 2 [DNT]"] = {
319198,
},
["Kill Credit: Destroy Planks 3 [DNT]"] = {
319200,
},
["Kill Credit: Open Shutters [DNT]"] = {
319201,
319396,
},
["Finish Them My Way Conversation"] = {
319202,
},
["Kill Credit: Light Candle 1 [DNT]"] = {
319203,
},
["Kill Credit: Light Candle 2 [DNT]"] = {
319204,
},
["Kill Credit: Light Candle 3 [DNT]"] = {
319205,
},
["Elethium Diffuser"] = {
319206,
347969,
356851,
},
["Petrifying Ash"] = {
319207,
},
["Social Butterfly"] = {
320127,
320209,
},
["Soothing Voice"] = {
319211,
},
["Empowered Chrysalis"] = {
319213,
},
["Somnambulist"] = {
319216,
320235,
},
["Podtender"] = {
350041,
},
["Tutorial -  Remind Use Item"] = {
319220,
},
["Glitter Burst"] = {
319400,
},
["Petrifying Shout Followup Missile"] = {
319225,
},
["Wrathful Invocation"] = {
319229,
},
["Unholy Pact"] = {
319230,
319232,
319255,
},
["[DNT] Scene - Restart Forge"] = {
319242,
319888,
320205,
320206,
},
["Siphon Rage"] = {
319490,
},
["Kill Credit: Light Candle 4 [DNT]"] = {
319252,
},
["Lure Beam"] = {
319254,
},
["Ping Bunny + Update Phase [DNT]"] = {
319256,
},
["Disarm Countermeasure"] = {
319257,
},
["[DNT] Cancel - Webbed"] = {
319263,
},
["[DNT] Magni Exclusion"] = {
319264,
319265,
},
["Lure Knockback Event"] = {
319267,
},
["Elethium Muzzle"] = {
319276,
},
["Shadow Gust"] = {
319277,
319282,
},
["Veteran of the Fourth War"] = {
319278,
},
["Elethium Alembic"] = {
319279,
},
["Elethium Beacon"] = {
319280,
},
["Elethium Lifegourd"] = {
319281,
},
["Generic Dust Poof Visual - Charge or Leap arrival Visual"] = {
319283,
},
["Elethium Teardrop"] = {
319285,
},
["Elethium Lantern"] = {
319287,
},
["Elethium Censer"] = {
319288,
},
["Animaeic Absorption"] = {
319291,
},
["[DNT] Scene - Uldum Intro"] = {
319299,
319302,
319303,
},
["Ping Varlassen 2"] = {
319300,
},
["Mushroom Ring Checker"] = {
319301,
},
["Summon Macabre"] = {
319306,
},
["Kill Credit: End of the Road"] = {
319313,
},
["Midnight Rose"] = {
319315,
},
["Animaeic Energy"] = {
319316,
},
["[DNT] Credit - Zan-Tien Lore"] = {
319317,
},
["[DNT] Credit - Dokani Lore"] = {
319318,
},
["[DNT] Credit - Baruk Lore"] = {
319319,
},
["[DNT] Credit - Rajani Lore"] = {
319320,
},
["[DNT] Event - Serpent Masters Read"] = {
319321,
319329,
},
["[DNT] Event - Will of Stone Read"] = {
319322,
319331,
},
["[DNT] Event - Power Through Blood Read"] = {
319323,
319330,
},
["[DNT] Event - Origins Read"] = {
319324,
319332,
},
["Matriarch Appears"] = {
319333,
319378,
319379,
},
["Cancel Matriarch"] = {
319337,
},
["[DNT] Blood Casting"] = {
319338,
},
["[DNT] Blood Channel"] = {
319339,
},
["[DNT] Channel Lightning"] = {
319340,
},
["[DNT] Subjugation"] = {
319342,
},
["Improved Reincarnation"] = {
319352,
},
["[DNT] Phalynx Transform"] = {
319358,
},
["Kill Credit: Find Fragment [DNT]"] = {
319359,
359612,
},
["Test  AOE Sinstone Golem Spell"] = {
319360,
319362,
},
["Summon Humon'gozz"] = {
319361,
},
["Planting Mushroom"] = {
319368,
},
["[DNT] Mirror Bunny Ping"] = {
319377,
},
["[DNT] Teleport - Back to Palace"] = {
319381,
},
["[DNT] Generic - Dark Kyrian Beam Channel Omni on Stalkers"] = {
319382,
},
["Exiting..."] = {
319387,
},
["Desiccating Formula"] = {
319388,
319418,
},
["Ping Tizo"] = {
319389,
},
["Necrotic Empowered"] = {
319392,
},
["Kill Credit: Destroy Planks 1 [DNT]"] = {
319393,
},
["Void Destruction"] = {
319402,
},
["[DNT] Scene - Restart Engine"] = {
319405,
319410,
319413,
},
["Coalesced Sin"] = {
319406,
},
["Rakheo Area Trigger"] = {
319407,
},
["Phaestus, Genesis of Aeons"] = {
319408,
319590,
319901,
320241,
334043,
348164,
},
["Floor 31"] = {
319412,
},
["[DNT] Javelin Throw"] = {
319415,
},
["Flitting Bites"] = {
319429,
319536,
},
["[DNT] POI Prereq"] = {
319430,
},
["Cosmetic Transform: Revendreth Statues"] = {
319433,
},
["Cosmetic Cancel All Stoneborn Transforms"] = {
319434,
},
["Soulless Shell"] = {
319435,
},
["Invis and Stalker"] = {
319437,
319461,
},
["Summon Wrigglemortis"] = {
319438,
},
["[DNT] Ping - Reset Gossip"] = {
319448,
},
["Spike Controller Timer"] = {
319450,
319464,
319468,
319577,
319833,
331555,
331559,
331563,
},
["Spike"] = {
319452,
319455,
319469,
319837,
},
["[DNT] Suppress Gossip"] = {
319453,
},
["Call of the Elder Druid"] = {
426784,
426790,
},
["Pulling Tendril"] = {
319456,
},
["Anima Burst"] = {
319457,
346377,
},
["[DNT] Ping - Questline Complete"] = {
319458,
},
["Comment Ping Emeni"] = {
319462,
},
["Dionae Combat Pulse"] = {
319463,
319467,
319471,
},
["Start Maldraxxus Finale Scenario"] = {
319466,
},
["[DNT] Reset Names"] = {
319472,
},
["[DNT] Ping - Mount Up"] = {
319474,
},
["Forsworn Clemency"] = {
319475,
},
["Ping Dredgers [DNT]"] = {
319491,
},
["Uprooting Creature - Uprooting [DNT]"] = {
319492,
},
["Eye of the Jailer: Current Tier 00"] = {
319493,
},
["Eye of the Jailer: Current Tier 01"] = {
319494,
},
["Eye of the Jailer: Current Tier 02"] = {
319495,
},
["Eye of the Jailer: Current Tier 03"] = {
319496,
},
["Uprooting Creature - Cleanup [DNT]"] = {
319498,
},
["Dummy Bat Hanging Anim"] = {
319499,
},
["[DNT] Grant Supplies"] = {
319501,
319587,
319596,
},
["Eye of the Jailer: Current Tier 04"] = {
319503,
},
["Carefully Skinning"] = {
319508,
},
["Careful Skinning"] = {
319511,
322776,
322792,
},
["Matriarch Death"] = {
319512,
},
["Unknown Anomaly"] = {
319513,
319520,
},
["Siphon Hate"] = {
319514,
},
["[DNT] See Mikanikos Hammer"] = {
319516,
},
["Uprooting Creature - Complete [DNT]"] = {
319518,
},
["Leave the Battle"] = {
319523,
},
["Hurl Kyrian Hammer"] = {
319525,
},
["Periodic Summon Attackers"] = {
319527,
319530,
336765,
336766,
},
["[DNT] Summon Kyrian"] = {
319528,
321429,
321430,
321431,
325592,
325598,
330787,
331002,
335065,
335066,
339462,
},
["[DNT] Reset Faction"] = {
319534,
},
["Shadowy (Necromantic)"] = {
319540,
},
["Wing Gust"] = {
319541,
319559,
319569,
374797,
},
["Overflowing Chalice"] = {
319544,
336839,
},
["[DNT] Kill Credit: Vesper"] = {
319550,
},
["Dust Storm Weather"] = {
319554,
},
["Construct Hasty Barricade"] = {
319556,
},
["Barricaded"] = {
319557,
},
["Dredger's Hammer"] = {
319565,
},
["Harry"] = {
319566,
},
["Override: Inquisitor Vilhelm [DNT]"] = {
319570,
},
["Communing channel done credit"] = {
319578,
},
["Anima Prey Search"] = {
319579,
319582,
},
["[DNT] Countdown"] = {
319581,
344064,
416721,
},
["Eject All Players [DNT]"] = {
319588,
},
["Stone Shattering Leap"] = {
319941,
319962,
},
["[DNT] Talking Heads 01"] = {
319593,
},
["[DNT] Talking Heads 02"] = {
319594,
327153,
},
["[DNT] Talking Heads 03"] = {
319595,
327157,
},
["Sacrificed to N'Zoth"] = {
319601,
},
["Unlock Shortcut"] = {
319605,
319649,
},
["Shortcut - Floor 11"] = {
319607,
},
["[DNT] Fade to White"] = {
319612,
342205,
351497,
},
["[DNT] Fade From White"] = {
319613,
325536,
},
["[DNT] Completion Dummy Ping"] = {
319615,
},
["Echelon Energize"] = {
319616,
},
["Displacement Trap"] = {
319619,
319627,
319634,
319636,
320155,
320183,
334199,
},
["[DNT] Paralytic Toxin"] = {
319621,
},
["Maldracite Targeting Realignment"] = {
319622,
},
["Highest Floor"] = {
319624,
},
["Phantasmal Parasite"] = {
473577,
},
["Hide Death Knights (DNT)"] = {
319630,
},
["Summon Shandris (DNT)"] = {
319631,
319635,
320110,
320111,
320119,
323677,
323678,
},
["Reclaimed Soul"] = {
319637,
},
["Instakill AOE"] = {
319638,
332910,
},
["[DNT] Anima Ward Ping"] = {
319640,
},
["Teleport to Ledge [DNT]"] = {
319641,
},
["Door of Shadows Teleport Visuals [DNT]"] = {
319642,
},
["Empyreal Reflexes"] = {
319644,
},
["[DNT] Gauntlet Right"] = {
319647,
},
["Broker's Bargain"] = {
319648,
},
["Vicious Headbutt"] = {
319650,
},
["Carry Sinstone Medium 3 [DNT]"] = {
319656,
},
["[DNT] Gauntlet Left"] = {
319658,
},
["[DNT] Breastplate"] = {
319659,
},
["[DNT] Neckplate"] = {
319660,
},
["Override Energy Bar Color (Blue)"] = {
319662,
346322,
},
["[DNT] Credit - Minus Kill"] = {
319665,
},
["[DNT] Transition to Boss Phase"] = {
319667,
319670,
327424,
},
["[DNT] Transition To Boss Phase"] = {
319668,
},
["Bolt of Overwhelming Power"] = {
319673,
332357,
},
["AICast: Despawn Personal Phase [DNT]"] = {
319675,
340697,
353003,
},
["Stunned & Knocked down"] = {
319680,
},
["Blocker: No Phase Aura"] = {
319681,
},
["8.3 N'Zoth Raid - Obsidian Destroyer - Boss - [INTERNAL] Damage Add - 01 Damage - TJS"] = {
319683,
},
["Living Essence"] = {
319684,
330470,
},
["[DNT] Fearstalker Slain By Accuser"] = {
319700,
},
["Blood Torrent"] = {
326389,
},
["[DNT] Place Crystal"] = {
319704,
},
["[DNT] Red Shadowy Effect"] = {
319705,
},
["[DNT] Sabotage Obelisk"] = {
319708,
},
["Skirmishing Pounce"] = {
319711,
319714,
},
["Juggernaut Rush"] = {
319713,
319715,
319718,
},
["Night Warrior Burst"] = {
319716,
320052,
349950,
355272,
},
["Brutish Crash"] = {
319719,
},
["Maw Jump to Cocyrus"] = {
319721,
319722,
328867,
328941,
348311,
350000,
350001,
350004,
},
["Tainted Projection"] = {
319723,
},
["[DNT] Generic - Kyrian Impact"] = {
319725,
},
["[DNT] Eridia Conversation"] = {
319726,
},
["Empyreal Roar"] = {
319727,
},
["Reverse Cast: Drain Anima [DNT]"] = {
319730,
},
["[DNT] HoO Interior"] = {
319731,
},
["Living Slime Flesh"] = {
319732,
324366,
324377,
},
["Stone Call"] = {
319733,
319734,
},
["[DNT] Activate Obelisk"] = {
319736,
},
["Summon Gormtamer Tizo"] = {
319740,
},
["Reflected Light"] = {
319742,
319771,
319772,
321411,
321493,
},
["[DNT] Rendle Work on Gargon"] = {
319747,
319748,
},
["CH03 Personal Phase"] = {
319750,
},
["Maw Jump to Planes of Torment"] = {
319751,
319752,
},
["Maw Jump to Crucible of the Damned"] = {
319754,
319756,
},
["Throughput Conduit Entry"] = {
319755,
},
["Survival Conduit Entry"] = {
319757,
},
["Utility Conduit Entry"] = {
319758,
},
["[DNT] Cancel Conversation"] = {
338602,
345190,
361131,
361862,
363803,
364056,
364260,
365079,
366481,
366482,
366483,
366485,
366487,
366502,
366568,
366569,
366570,
366572,
366761,
366772,
366783,
368752,
368834,
369228,
369441,
369449,
370116,
371474,
371481,
373697,
373719,
373847,
374078,
374435,
374464,
374843,
383324,
383360,
383966,
392857,
392975,
394360,
394374,
394510,
394511,
396837,
397345,
397944,
399955,
400560,
403055,
403343,
403572,
403581,
404081,
408240,
440690,
440692,
440693,
463400,
464254,
1221546,
1221547,
1221548,
1221669,
1224336,
1224361,
1224687,
1235103,
1236672,
1236673,
},
["Pet Wander Controller"] = {
319762,
},
["ForceCast: Conversation 1 [DNT]"] = {
319763,
},
["Conversation 1 [DNT]"] = {
319764,
},
["Eye of the Jailer: Add Points"] = {
319766,
319769,
335346,
335348,
335350,
335352,
335353,
340449,
343018,
345040,
345049,
345603,
347464,
347465,
347466,
347467,
347468,
347469,
347470,
347471,
347472,
347473,
347474,
347475,
347476,
347477,
347478,
347479,
348090,
348182,
348183,
348594,
354832,
},
["Start Private Conversation [DNT]"] = {
319767,
},
["Beckon Slime"] = {
324459,
324490,
326247,
326273,
327067,
327224,
327228,
327587,
327600,
327605,
327614,
333417,
333418,
333419,
},
["Converge"] = {
319779,
},
["Consume Slime"] = {
319780,
},
["[DNT] Sin'dane Ping"] = {
319784,
},
["Night Warrior Charge (DNT)"] = {
319785,
},
["Empowered Visuals Only [DNT]"] = {
319810,
},
["In Breach"] = {
319818,
},
["Regal Bite"] = {
319821,
},
["Lord Chamberlain's Protection"] = {
319823,
},
["[DNT] Play RTC: Workshop Move Out"] = {
319824,
},
["Metal Spike"] = {
319834,
319838,
331554,
331558,
331562,
},
["[DNT] Credit - Banner Interact"] = {
319839,
},
["[DNT] Credit - Zara'thik War Banner"] = {
319841,
},
["Ping Breach Controller"] = {
319842,
},
["Land of the Dead"] = {
319887,
},
["Soul Barrier State"] = {
319884,
},
["Ping Breach Members"] = {
319885,
},
["Soul Repel"] = {
319886,
},
["Tainted Anima Crystal Ping"] = {
319893,
},
["Tainted Anima Siphon Missile"] = {
319896,
},
["Auto-Attack Replacement"] = {
319905,
320578,
320590,
},
["Anima Breath"] = {
319917,
},
["Sin Vision"] = {
319911,
},
["Unraveling Abomination"] = {
320406,
},
["Mirror Teleport: Sanctuary of the Mad"] = {
319932,
},
["Tainted Anima Crystal Transform"] = {
319933,
},
["[DNT] Teleport: Dredhaven"] = {
319934,
},
["Anima Projection"] = {
319937,
323728,
},
["Portraying Gul'dan"] = {
319945,
},
["Test Jump Up"] = {
319946,
},
["Improved Shuriken Storm"] = {
319951,
},
["Void Control <NYI>"] = {
319953,
},
["Reverse Cast Ride Seat 2"] = {
319955,
320318,
364983,
},
["[DNT] Diffuse Flower"] = {
319961,
},
["Mirror Teleport: The Shrouded Asylum - 1b"] = {
319963,
},
["Enter Scenario"] = {
319964,
341823,
434492,
},
["Unraveling Frenzy"] = {
319966,
363027,
363028,
},
["[DNT] Collect Rune of Adroit Ingenuity"] = {
319967,
},
["Treasure Controller"] = {
319968,
},
["[DNT] Ping Plague Deviser to Say Goodbye (First Location)"] = {
319971,
},
["Diffusing Flower"] = {
319972,
},
["Ranged Override"] = {
319985,
},
["Fetid Bite"] = {
323885,
},
["Drum Cosmetic"] = {
319999,
},
["Sinister Cleave"] = {
320002,
},
["Skeletal Archer Cosmetics"] = {
320024,
},
["[DNT] Cosmetic Boss Channel"] = {
320025,
},
["Reanimated"] = {
320026,
},
["Death's Door (DNT)"] = {
320027,
338598,
},
["Treasure Key Placeholder"] = {
320031,
320032,
},
["Flame of Knowledge"] = {
320033,
},
["Necromantic Barrier"] = {
320036,
},
["Glimmering Illusion"] = {
320041,
320071,
320077,
320078,
320098,
320134,
320773,
320776,
},
["[DNT] Anima Barrier"] = {
320042,
},
["[DNT] Barrier Periodic"] = {
320044,
},
["Anima Incorporation"] = {
320046,
},
["[DNT] Anima Missile"] = {
320047,
357133,
357134,
},
["Power of the Night Warrior"] = {
320049,
349949,
355270,
355442,
},
["Locked"] = {
320051,
320172,
320173,
320457,
320458,
320459,
320460,
320482,
352837,
352884,
355276,
355277,
355278,
368242,
376718,
376719,
376720,
376721,
1237384,
1283778,
1303092,
1303301,
1303306,
1303307,
1303311,
1303312,
1303313,
1303314,
1303972,
1308919,
1309193,
1310203,
},
["Monitor"] = {
320054,
398048,
1218374,
1220409,
1237368,
1245208,
1249168,
1261696,
1267035,
1289420,
1293346,
1293450,
1296364,
1296365,
},
["Toxic Seepage"] = {
320066,
320068,
329603,
},
["Night Warrior Heal"] = {
320064,
349951,
355273,
},
["Return [DNT]"] = {
320073,
338859,
339077,
339078,
339082,
339083,
339084,
339085,
339086,
339087,
339088,
339089,
1241968,
},
["Oribos - Portal Between Floors - Up - North"] = {
320074,
},
["Oribos - Portal between Floors - Down - North"] = {
320083,
},
["Shandris Joins (DNT)"] = {
320086,
},
["Tyrande Joins (DNT)"] = {
320087,
},
["[DNT] Paragon Shield Channel"] = {
320088,
},
["Teleport: Area A"] = {
320089,
},
["Steel Vortex"] = {
320091,
320094,
320095,
324082,
},
["Great Horn of the Runestag"] = {
320092,
320096,
},
["Blood and Glory"] = {
320102,
320112,
320114,
320287,
},
["Guider of Souls"] = {
320108,
320118,
},
["Pick Up Key"] = {
320109,
},
["Mist Form"] = {
320116,
},
["Move Players to Arena"] = {
320117,
320315,
320316,
320330,
},
["Slime Injected"] = {
320129,
},
["Magic is Everywhere"] = {
320122,
},
["[DNT] Spell Visual - Necro Casting"] = {
320124,
},
["[DNT] Has Spear"] = {
320126,
},
["Belch Sludge"] = {
320138,
320159,
320161,
320163,
320368,
320369,
320373,
320375,
343667,
343668,
343669,
343670,
},
["Buzz-Saw"] = {
320144,
320145,
330434,
1214653,
},
["Catch Spear"] = {
320146,
},
["PvP Mechanic Dueling Ring Area Trigger"] = {
320149,
},
["[DNT] Flavor Area Trigger"] = {
320151,
},
["In the Dueling Pit"] = {
320153,
},
["Glorified"] = {
320165,
},
["Throw Buzz-Saw"] = {
320168,
326523,
326536,
},
["Summon Garrick - Combat Training (DNT)"] = {
320175,
},
["Eye of the Jailer: Summon Malefic Shadehound"] = {
320176,
},
["Eye of the Jailer: Summon Mawsworn Sentry"] = {
320181,
},
["Shimmer Down"] = {
320185,
320188,
320234,
},
["Eye of the Jailer: Summon Mawsworn Stalker"] = {
320189,
},
["Eye of the Jailer: Summon Mawsworn Soulweaver"] = {
320190,
},
["Eye of the Jailer: Summon Mawsworn Guard"] = {
320191,
},
["Eye of the Jailer: Summon Mawsworn Inquisitor"] = {
320192,
},
["Eye of the Jailer: Summon Mawsworn Shackler"] = {
320193,
},
["[DNT] Cosmetic Kyrian Melee Periodic"] = {
320194,
},
["Eye of the Jailer: Summon Mawsworn Blackguard"] = {
320195,
},
["[DNT] Cosmetic Kyrian Melee Faked Attack"] = {
320198,
},
["[DNT] Cosmetic Kyrian Melee Faked Combo"] = {
320199,
},
["Stitchneedle"] = {
320200,
334487,
},
["Eye of the Jailer: Summon Deathdealer Ankoros"] = {
320201,
},
["Eye of the Jailer: Summon Grallox"] = {
320202,
},
["Eye of the Jailer: Summon Interceptor Blieforn"] = {
320203,
},
["Summon Garrick - (STM)"] = {
320211,
},
["Necro Bolt"] = {
320214,
339223,
342358,
1254433,
},
["Exploding Gormling"] = {
320215,
},
["Checking Main Ability Used (DNT)"] = {
320220,
},
["Tutorial - Check Resource"] = {
320222,
},
["Tutorial - Player Has Enough Points (DNT)"] = {
320223,
},
["Pod Dissolve In"] = {
320228,
320231,
},
["Aggro Ping [DNT]"] = {
320233,
},
["Devourer Spawn"] = {
320236,
320237,
331258,
368559,
},
["Stacking Test 1"] = {
320238,
},
["[DNT] Kill Mor'Bitan -- AOE"] = {
320239,
},
["Stacking Test 2"] = {
320240,
},
["[DNT] Remove Phaestus"] = {
320242,
},
["Oozing Slime"] = {
320255,
320256,
320263,
320282,
320283,
320290,
320778,
343918,
},
["The Final Strike"] = {
320245,
347594,
},
["Combat Pt 2 Base Tutorial - Point System Start"] = {
320246,
},
["Combat Tutorial Pt 2 - Ability Reminder"] = {
320247,
},
["Combat Tutorial Pt 2 - Clear Tutorials"] = {
320250,
},
["Combat Tutorial Pt 2 - Point Usage Reminder"] = {
320251,
},
["Combat Tutorial Pt 2 - Tutorial Finished"] = {
320260,
},
["PvP Mechanic Purge Debuffs"] = {
320265,
},
["Comment Ping Vashj"] = {
320270,
},
["Displacement Trap DEBUG"] = {
320271,
320275,
},
["Paul's Test Spell"] = {
320273,
},
["Check Player Class, Change Trigger (DNT)"] = {
320274,
},
["Tutorial - Check Combo Points"] = {
320284,
},
["Squish Slime"] = {
320286,
320777,
343674,
344002,
},
["Hold Anima Lantern"] = {
320288,
329000,
333398,
},
["Rogue - Eviscerate Proc (DNT)"] = {
320289,
},
["One With Death"] = {
342360,
},
["Spawn Runes"] = {
320295,
376722,
},
["Dripping Bones"] = {
320309,
},
["Field of Dreams"] = {
320302,
},
["Spear of Kalliope"] = {
320311,
},
["Swallowed Anger"] = {
320313,
},
["Lucky Dust"] = {
320322,
320401,
},
["Comment Ping Helpers"] = {
320323,
},
["Garrick Charge to Dest (DNT)"] = {
320324,
},
["Charge Check (DNT)"] = {
320325,
320595,
320597,
},
["Displaced Blastwave"] = {
320326,
320327,
324090,
},
["Ping - Ardenweald Approach"] = {
320339,
},
["Warrior - Charge Proc (DNT)"] = {
320340,
320344,
},
["Awaken Creation"] = {
320358,
334612,
348371,
},
["Improved Disrupt"] = {
320361,
},
["[DNT] Upstairs"] = {
320371,
355555,
},
["[DNT] Downstairs"] = {
320372,
355556,
},
["Improved Warding (NYI)"] = {
320383,
},
["Combat Tutorial Pt 2 - Rage (DNT)"] = {
320385,
},
["Bouncing Glaives"] = {
320386,
},
["Perfectly Balanced Glaive"] = {
320387,
},
["Combat Tutorial Pt 2 - Rage Reminder"] = {
320388,
},
["[DNT] Stewards Riding Bron"] = {
320389,
320395,
320396,
320399,
},
["Slam Check (DNT)"] = {
320394,
},
["[DNT] Right Chains"] = {
320403,
},
["Ping Passenger 2"] = {
320404,
},
["[DNT] Left Chains"] = {
320410,
},
["[DNT] Chain Ping"] = {
320411,
320414,
},
["Chaos Fragments"] = {
320412,
},
["Looks Can Kill"] = {
320415,
},
["Blazing Path"] = {
320416,
},
["Improved Sigil of Misery"] = {
320418,
},
["Rush of Chaos"] = {
320421,
},
["Ping - Whisper Vyn"] = {
320423,
},
["Clear Debris"] = {
320425,
},
["Ping - Bone Growth"] = {
320432,
},
["Using Catalyst"] = {
320433,
},
["Ping - Angier"] = {
320434,
},
["Ping - Xennir"] = {
320435,
},
["Ping - Wig'nit"] = {
320436,
},
["Ping - Guard Talk"] = {
320454,
320855,
},
["Hack Tendon"] = {
320463,
323793,
},
["_JKL - Spell Visual Scene Script Test"] = {
320469,
},
["Spawn Levers"] = {
320471,
376655,
1283771,
},
["Lever"] = {
320475,
320477,
324356,
324373,
418471,
418472,
418473,
1283775,
1283776,
},
["Staggered"] = {
320480,
409599,
410699,
},
["Jagged Spines"] = {
320518,
338960,
},
["[DNT] Hold Broom"] = {
320533,
},
["It's Time to Rock"] = {
320559,
},
["AICast: Hollow Rock Disguise [DNT]"] = {
320565,
},
["Skip Engine of Nalak'sha Scenario [DNT]"] = {
320570,
},
["Skip Halls of Origination Scenario [DNT]"] = {
320572,
},
["[DNT] Summon Trigger"] = {
320575,
},
["Stonehead's Best Bud Benefits"] = {
320577,
},
["Release Me (Drop Down)"] = {
320579,
339199,
},
["Create Light Snack [DNT]"] = {
320581,
},
["Charge Knockback (DNT)"] = {
320583,
320585,
320605,
320767,
},
["[DNT] Spell Visual - Necromancer Channeling"] = {
320584,
336780,
},
["Larion Feathers"] = {
320588,
},
["Throw Flesh"] = {
334747,
338653,
},
["Swarm of Enemies"] = {
320592,
427024,
},
["Heaving Retch"] = {
320697,
320699,
320700,
441097,
441126,
441130,
},
["Portraying Kil'jaeden"] = {
320599,
},
["Infuriating Growl"] = {
320602,
},
["Portraying Argus, The Unmaker"] = {
320603,
},
["Combat Pt 2 DOT Tutorial (DNT)"] = {
320604,
},
["Aggro Radius Check (DNT)"] = {
320606,
320649,
320705,
320741,
320766,
328550,
},
["Proper Attack Check (DNT)"] = {
320607,
},
["Ranged - Root (DNT)"] = {
320608,
},
["Check Corruption DoT (DNT)"] = {
320609,
},
["Thrashing Whirl"] = {
320611,
320617,
},
["Decrepitude"] = {
320615,
},
["Blood Gorge"] = {
320614,
320630,
},
["Slime Siphon"] = {
320618,
320619,
320620,
320627,
341080,
},
["Combat Pt 2 DoT Tutorial"] = {
320622,
320625,
320626,
320629,
},
["[DNT] Messana Ping 2"] = {
320623,
},
["[DNT] Messana Ping 3"] = {
320624,
},
["Necro Laser"] = {
320632,
},
["Summon Fragmented Pox"] = {
320634,
},
["Vengeful Bonds"] = {
320635,
},
["Ashen Cascade"] = {
320648,
320650,
},
["Reveal!"] = {
441796,
441932,
448309,
},
["Brutal Combo"] = {
320644,
},
["Check Shadow Word: Pain DoT (DNT)"] = {
320652,
},
["Summon Reldorn"] = {
320653,
},
["Chain Harvest"] = {
321310,
337054,
},
["Decal Test - LIA - DO NOT USE"] = {
320675,
},
["Xandria's Resolve"] = {
320677,
320680,
},
["Ping Reldorn"] = {
320681,
320682,
320683,
321055,
321288,
},
["Breach Burnout"] = {
320686,
},
["Bird Cave Personal Phase SHift"] = {
320691,
},
["Start Conversation and Fight"] = {
320694,
},
["Bone Claw"] = {
320696,
},
["Library Teleporter"] = {
320698,
325099,
},
["Anima Resource"] = {
320704,
320712,
},
["Vicious Warbanner"] = {
320707,
320709,
320716,
332736,
347629,
347630,
},
["Set Clear Skies DEBUG (DNT)"] = {
320713,
},
["Set Medium Fog DEBUG (DNT)"] = {
320714,
},
["Blood Hunger"] = {
320717,
},
["Shaman - Melee Checker (DNT)"] = {
320719,
},
["Death by Sparkles"] = {
320721,
},
["Auto-Attack Override"] = {
320724,
320732,
},
["[DNT] Void Chest Effect"] = {
320725,
},
["Colossal Exhumation"] = {
320726,
},
["Greeters on the Move"] = {
320731,
320808,
321180,
},
["Cancel Greeters on the Move"] = {
320733,
320809,
321181,
321182,
},
["Knockback (DNT)"] = {
320735,
},
["Play RTC: Big Bad Drust Arrives"] = {
320742,
320743,
},
["Ping Garrick Check Finish (DNT)"] = {
320757,
},
["Mana Tide"] = {
320763,
1217525,
},
["Quest Interact Visual"] = {
320764,
},
["Check Moonfire DoT (DNT)"] = {
320769,
},
["Unrestrained Fury"] = {
320770,
343006,
},
["Icy Shard"] = {
320771,
},
["[DNT] Ritual Tower Personal Phase"] = {
320781,
},
["Frozen Binds"] = {
320790,
},
["9.0 Carry Maldraxxus Barrel"] = {
320796,
},
["Escort Spawn Safety"] = {
320797,
},
["Carry Debris"] = {
320799,
},
["Edgelurker"] = {
320800,
320820,
},
["Hungry Claw"] = {
320803,
},
["Crescent Strike"] = {
320805,
},
["Quest Tracker Gallath"] = {
320810,
},
["[DNT] Broker Channel on Cage"] = {
320812,
},
["Hand of the Void"] = {
320824,
320826,
},
["Quest Tracker Renavyth"] = {
320828,
},
["Check Pet (DNT)"] = {
320833,
},
["Hypertune Anima"] = {
320838,
},
["Equip Saw + Mace"] = {
320841,
},
["Aerial Rocket Chicken Barrage"] = {
320844,
},
["Quest Tracker Phantoriax"] = {
320845,
},
["Learn Door of Shadows"] = {
320846,
},
["Quest Tracker Indri"] = {
320850,
},
["Learning Tame Beast"] = {
320852,
},
["Directed Strike"] = {
320854,
},
["Corpse Pile"] = {
320857,
321108,
334119,
335007,
335008,
},
["Learn Hunter Abilities"] = {
320858,
},
["Don't See Kee-La (DNT)"] = {
320867,
},
["Horrific Dictionary"] = {
320868,
320964,
},
["Light-Tinged Scraps"] = {
320869,
},
["Flash-Echo Focus"] = {
320870,
321008,
},
["Vandal's Zeal"] = {
320871,
321152,
},
["Flashbox"] = {
320872,
321153,
},
["Searing Lantern"] = {
320873,
},
["Fallen Priest's Blessing"] = {
320874,
},
["Consuming Refrain"] = {
320875,
},
["Holyfire Draught"] = {
320876,
},
["Mark of Righteous Protection"] = {
320877,
321168,
},
["Holy Hellstone"] = {
320878,
321171,
},
["Idea Eater"] = {
320879,
},
["Painwheel"] = {
320880,
},
["Schaden Fluorite"] = {
320881,
},
["Red-Hot Mindpokers"] = {
320882,
},
["Rat-Corpse Bag"] = {
320883,
},
["Impulsor"] = {
320884,
},
["Modified Impulsor"] = {
320885,
},
["Catharstick"] = {
320886,
321197,
},
["Painbreaker Psalm"] = {
320887,
},
["Mind Exploder"] = {
320888,
},
["Diary of Necrotic Thoughts"] = {
320889,
},
["Psychic Wallet"] = {
320890,
},
["Commandment of Contagion"] = {
320891,
},
["Puppetmaster's Strings"] = {
320892,
444294,
452778,
},
["Cruelty Censer"] = {
320893,
},
["Animagrips"] = {
320894,
},
["Thick Burlap Sash"] = {
320895,
},
["Enchanted Shroud"] = {
320896,
},
["Warm Blanket"] = {
320897,
321286,
},
["Seeker's Scroll"] = {
320898,
321629,
},
["Wand Grease"] = {
320899,
},
["Pandemonium Lens"] = {
320900,
},
["Whizzard Hat"] = {
320901,
321634,
},
["Bombardier's Etching"] = {
320902,
},
["Chaos Invitation"] = {
320903,
321661,
321665,
321667,
},
["Manascale"] = {
320904,
},
["Sapphire Prism"] = {
320905,
},
["Scroll of Explosure"] = {
320906,
321594,
},
["Highly-Polished Handmirror"] = {
320907,
},
["Sorcerer's Frozen Soul"] = {
320908,
},
["Eldritch Teachings"] = {
320909,
},
["Constellation Shield"] = {
320910,
321417,
},
["Resolute Medallion"] = {
320911,
},
["Tundrid Phial"] = {
320912,
},
["Everwarm Socks"] = {
320913,
},
["Chronomancer's Hourglass"] = {
320914,
},
["Grisly Icicle"] = {
320915,
348007,
},
["Triune Ward"] = {
320916,
},
["Bottled Tesseract"] = {
320917,
},
["Echoes of Elisande"] = {
320919,
},
["Timebreaker's Paradox"] = {
320920,
},
["Runecloth Wrappings"] = {
320921,
},
["Mad Wizard's Scrawlings"] = {
320922,
},
["Arcanic Pulse Detector"] = {
320923,
},
["Spaceweaver's Thread"] = {
320924,
},
["Dimensional Blade"] = {
320925,
321706,
330766,
},
["Art of the Blinkmage"] = {
320926,
},
["Clouded Diamond"] = {
320927,
},
["Chaotic Effigy"] = {
320928,
322214,
},
["Doomstone"] = {
320929,
},
["Darkwhisper Signet"] = {
320930,
},
["Glutton's Guise"] = {
320931,
},
["Mark of Borrowed Power"] = {
320932,
342824,
},
["Spattershield"] = {
320933,
},
["Realmlord's Insignia"] = {
320934,
},
["Heart of Endereth"] = {
320935,
322326,
322335,
},
["Soul Platter"] = {
320936,
322247,
322249,
},
["Detonation Torch"] = {
320937,
},
["Inferno Skewers"] = {
320938,
},
["Dissolving Vial"] = {
320939,
322136,
},
["Eye of Endereth"] = {
320940,
},
["Soulvoid Bag"] = {
320941,
322157,
},
["Choking Chains"] = {
320942,
},
["Pact of Thickness"] = {
320943,
322360,
},
["Hellfire Pact"] = {
320944,
},
["Pact of Infernal Intimacy"] = {
320945,
322421,
},
["Kiss of Recklessness"] = {
320946,
},
["Accursed Ashes"] = {
320947,
},
["Thirsting Chain"] = {
320948,
},
["Whispers of the Jailer"] = {
320949,
},
["Sacrificial Vermin"] = {
320950,
},
["Claw of Endereth"] = {
320951,
},
["Visage of Lethality"] = {
320952,
350958,
},
["Zovaal's Resolution"] = {
320954,
},
["Art of the Blood Passage"] = {
320955,
322168,
},
["Disembodied Tongue"] = {
320956,
322454,
322455,
},
["Warlock's Bargain"] = {
320957,
},
["Chain Leash"] = {
320968,
320969,
320970,
355583,
},
["[DNT] Ping Krexus to do RP"] = {
320971,
},
["Hopeful Presence"] = {
320972,
320979,
},
["[DNT] Ping Vashj and Draka to Leave Necropolis"] = {
320978,
},
["Forged through Conquest"] = {
320982,
321243,
321245,
321248,
341266,
341268,
347578,
354495,
354501,
354503,
354506,
354508,
354512,
354513,
354611,
354618,
354621,
354622,
354623,
354624,
354627,
372882,
372883,
372884,
372885,
372886,
372887,
372888,
},
["Vertex Color Orange"] = {
320983,
},
["Summon Kee-La (DNT)"] = {
320984,
321015,
321016,
},
["[DNT] Hand of Courage"] = {
320987,
},
["[DNT] Summon Hand of Courage"] = {
320988,
},
["Swift Slice"] = {
320989,
321001,
323786,
},
["Fade to Black (DNT)"] = {
320990,
321004,
406497,
},
["[DNT] Found All"] = {
320992,
},
["Meditating (DNT)"] = {
320996,
},
["Summon Master Hight (DNT)"] = {
320997,
},
["Mirror Image Regal Mistdancer"] = {
320998,
331591,
},
["Knowledge! (DNT)"] = {
321007,
},
["Sanctified Mists"] = {
321019,
},
["Mend Centurion"] = {
321024,
322142,
348192,
356522,
},
["Tranquil Ink"] = {
321029,
},
["[DNT] Reclaim Anima Ping"] = {
321031,
},
["Disgusting Burst"] = {
321039,
},
["Collecting Heart"] = {
321042,
},
["Vital Slice"] = {
321043,
},
["Bloodthirsty Warbanner"] = {
321045,
321050,
321053,
},
["Abandon \"Our Land Stand\""] = {
321058,
},
["Cancel Fighting waves"] = {
321059,
},
["Hanging Hook Visual"] = {
321060,
},
["Unburdened Sin"] = {
321063,
321070,
},
["Portraying Azshara"] = {
321064,
},
["Stalwart Warbanner"] = {
321065,
321066,
321071,
},
["AI Cast - Empowering"] = {
321074,
},
["Night Fae"] = {
321077,
341779,
},
["Necrolord"] = {
321078,
341782,
},
["Venthyr"] = {
321079,
341778,
},
["[DNT] Play Scene Placeholder"] = {
321082,
321083,
321084,
321093,
321097,
321098,
},
["Druid Ritual (DNT)"] = {
321091,
},
["Mirror Teleport: Sinfall - Upper Level"] = {
321092,
},
["Mirror Teleport: Sinfall - Lower Level"] = {
321094,
},
["Piercing Talons"] = {
321099,
},
["Sapped"] = {
321107,
330290,
},
["Receive First Ability"] = {
321109,
321110,
},
["Essence Crossfire"] = {
321112,
},
["Conversation Area"] = {
321118,
},
["OLD DO NOT USE [DNT]"] = {
321121,
},
["Act 7, Begin!"] = {
321122,
322676,
},
["Senthii clear out Ping [DNT]"] = {
321128,
},
["Slaying G'huun"] = {
321129,
},
["Ember Court - Scenario - Group Queue [DNT]"] = {
321137,
},
["Ember Court - Scenario - Teleport Out [DNT]"] = {
321138,
},
["Hampering Blow"] = {
321141,
},
["Act 6, Begin!"] = {
321143,
321145,
},
["G'huun Fight ongoing [DNT]"] = {
321144,
},
["DNT - TEST PvP UPGRADE SPELL"] = {
321146,
},
["Summon Meredy + Cole (DNT)"] = {
321147,
321148,
321149,
},
["Searing Luminosity"] = {
321155,
},
["Receive Ice Mote - (DNT)"] = {
321160,
},
["Laser Grid"] = {
321161,
323201,
},
["Art of Phantasmal Healing"] = {
321162,
},
["Enable Taxi 01"] = {
321169,
},
["Freezing Trap Ping (DNT)"] = {
321170,
},
["Summon Ralia + Stalker (DNT)"] = {
321174,
321175,
321176,
},
["Cancel Summon Aura (DNT)"] = {
321187,
},
["Dead Mawrat"] = {
321189,
362524,
362554,
362555,
},
["[DNT] Dummy Reverse Missile"] = {
321190,
},
["[DNT] Event Placeholder"] = {
321191,
},
["Maintain Summon: Reldorn"] = {
321193,
},
["Abomination Carry"] = {
321194,
},
["Slime Expulsion"] = {
321210,
},
["Courage By Proxy"] = {
321198,
},
["Looted"] = {
321199,
},
["Cancel G'huun Exclusion Aura [DNT]"] = {
321202,
},
["Update Happiness [DNT]"] = {
321205,
},
["Digestive Juices"] = {
322156,
},
["[DNT] Curator Vehicle"] = {
321211,
322005,
},
["Marking Illusion"] = {
321212,
},
["[DNT] Name Override"] = {
321214,
},
["Rapid Contagion"] = {
321217,
321224,
321228,
},
["Dissolve Aura"] = {
321219,
},
["[DNT] Summon Pelagos"] = {
321221,
321222,
326276,
326531,
326905,
355095,
355096,
362013,
362015,
363664,
},
["Carrying Tirna Vaal Anima"] = {
321223,
},
["Coagulating Ooze"] = {
321447,
333747,
},
["Hanging Hooks"] = {
321232,
321903,
},
["Spread Out"] = {
321233,
},
["Carry Barrel, Orange Goo, With Kneeling"] = {
321236,
},
["Carry Barrel, Orange Goo, Pour"] = {
321237,
},
["[DNT] Summon Dredger"] = {
321239,
321252,
},
["Carry Barrel, Empty, With Kneeling End"] = {
321241,
},
["Fade to White"] = {
321242,
470538,
1215146,
1227753,
1246614,
1279402,
1287304,
},
["Final Harvest"] = {
327241,
327242,
327243,
333635,
333770,
},
["Anima Field"] = {
321256,
321336,
323791,
324388,
324392,
328135,
345589,
348473,
},
["Portraying M.O.T.H.E.R"] = {
321261,
},
["Barbed Blossom"] = {
321263,
321300,
321301,
321302,
321303,
321304,
321305,
321306,
321307,
321308,
},
["Summon Viscous oil"] = {
321265,
},
["Necro Dissolve Out"] = {
321266,
344898,
1285693,
},
["[DNT] Ping Flying Captive"] = {
321273,
},
["Congealed Bile"] = {
321279,
},
["Congealed Expulsion"] = {
322369,
},
["Target Practice"] = {
376456,
376457,
},
["Power Word: Snuggle"] = {
321289,
},
["Death and Madness"] = {
321291,
},
["Bomb Bola"] = {
321375,
},
["Ball of Light"] = {
321296,
},
["Strange Growth"] = {
321313,
},
["Black"] = {
321314,
},
["Slime Injection"] = {
321320,
333534,
341108,
341109,
341110,
358234,
},
["Discover: Honor 1 [DNT]"] = {
321322,
},
["[DNT] Play RTC"] = {
321323,
353985,
420674,
420688,
431832,
},
["Strange Growth Beam"] = {
321325,
},
["Select: Honor 1 [DNT]"] = {
321327,
},
["Unselect: Honor 1 [DNT]"] = {
321328,
},
["Corpse Toss"] = {
321331,
321863,
324443,
},
["Teleport to Sinfall"] = {
321332,
338221,
},
["Update Spawns (Choices) [DNT]"] = {
321333,
},
["Construct Canker"] = {
321339,
423851,
},
["Scout-o-Matic Ping (DNT)"] = {
321340,
},
["Gor'groth Scene (DNT)"] = {
321342,
326626,
},
["Harvester's Might"] = {
321345,
321347,
321348,
},
["Mimicking Disguise"] = {
321350,
321359,
361096,
361102,
361103,
361104,
361105,
361106,
361107,
361108,
361111,
361112,
361113,
361114,
361115,
361116,
361117,
365624,
365634,
365662,
},
["I am the Prince of Parties [DNT]"] = {
321351,
},
["Clear: Party Leader Aura [DNT]"] = {
321353,
},
["Make Me: Party Leader [DNT]"] = {
321354,
},
["Anima Cell"] = {
321357,
348100,
354267,
355590,
355678,
355680,
355681,
356051,
356052,
356053,
357921,
359510,
359511,
359512,
},
["Death Orbs"] = {
321360,
},
["Necrotic Orb"] = {
321399,
},
["Crimson Barrage"] = {
321364,
321365,
321366,
},
["Recharge Anima"] = {
321367,
324046,
327280,
},
["Escape!"] = {
321371,
323420,
332128,
336171,
350180,
},
["Quest Started"] = {
321376,
},
["Prayer Circle"] = {
321377,
321379,
},
["Summon Hanging Hook"] = {
321400,
},
["Engorge"] = {
457359,
457388,
1217381,
1220890,
},
["Unholy Rebirth"] = {
321403,
},
["[DNT] Conversation 01"] = {
321407,
321408,
},
["[DNT] Force Conversation"] = {
321409,
},
["Harvesting Hook"] = {
321410,
330490,
330492,
330493,
330497,
330518,
},
["[DNT]Abom Visual"] = {
321412,
},
["Permanent Feign Death (Stun, Untrackable, Immune, Bastion Anima)"] = {
321414,
},
["Improved Clearcasting"] = {
321420,
},
["Player Choice Window: Guests of Honor [DNT]"] = {
321421,
},
["Send Invitation: Honor 1 [DNT]"] = {
321424,
},
["Perfect Engineering"] = {
321427,
},
["Mad Wizard's Intuition"] = {
321433,
},
["Grubby Launch"] = {
321434,
},
["More Wings: Area Trigger Dummy"] = {
321437,
},
["Anima Nova"] = {
321438,
},
["[DNT] Collect Lucent Heart"] = {
321440,
},
["Crimson Ward"] = {
321441,
},
["Mad Wizard's Intellect"] = {
321445,
},
["9.0 Bastion - Steward Workshop - More Wings Dummy Aura"] = {
321449,
},
["Player Choice Window: Guests [DNT]"] = {
343884,
},
["Player Choice Window: Amenities [DNT]"] = {
321452,
},
["Player Choice Window: Decorations [DNT]"] = {
321454,
},
["Player Choice Window: Entertainment [DNT]"] = {
321455,
},
["Player Choice Window: Refreshments [DNT]"] = {
321456,
},
["Player Choice Window: Security [DNT]"] = {
321457,
},
["Backfire!"] = {
321458,
1222639,
},
["Defective Engineering"] = {
321459,
},
["Send Invitation: Honor 2 [DNT]"] = {
321462,
},
["Send Invitation: Honor 3 [DNT]"] = {
321463,
},
["Send Invitation: Honor 4 [DNT]"] = {
321464,
},
["Send Invitation: Honor 5 [DNT]"] = {
321465,
},
["Send Invitation: Honor 6 [DNT]"] = {
321466,
},
["Binding Shackles"] = {
321468,
321469,
},
["Dimensional Shifter Mishap"] = {
321470,
},
["[DNT] Dummy Ping Kleia"] = {
321472,
},
["[TEMP] Teleport to Maldraxxus"] = {
321475,
334190,
},
["Pelagos is Near"] = {
321477,
},
["Summon Pelagos"] = {
321478,
321782,
363242,
363243,
363678,
363679,
363680,
},
["Discover: Honor 2 [DNT]"] = {
321479,
},
["Discover: Honor 3 [DNT]"] = {
321480,
},
["Discover: Honor 4 [DNT]"] = {
321481,
},
["Discover: Honor 5 [DNT]"] = {
321482,
},
["Discover: Honor 6 [DNT]"] = {
321483,
},
["Select: Honor 2 [DNT]"] = {
321490,
},
["Select: Honor 3 [DNT]"] = {
321491,
},
["Select: Honor 4 [DNT]"] = {
321492,
},
["Select: Honor 5 [DNT]"] = {
321494,
},
["Select: Honor 6 [DNT]"] = {
321495,
},
["Unselect: Honor 2 [DNT]"] = {
321496,
},
["Unselect: Honor 3 [DNT]"] = {
321497,
},
["Unselect: Honor 4 [DNT]"] = {
321498,
},
["Unselect: Honor 5 [DNT]"] = {
321499,
},
["Unselect: Honor 6 [DNT]"] = {
321500,
},
["Pelagos Backpack"] = {
321501,
},
["Phantasma"] = {
321504,
321506,
321517,
332153,
332155,
},
["Hanging Hook Delay"] = {
321509,
},
["Inter-Realm Goods"] = {
321512,
},
["Grub Bomb"] = {
321514,
},
["Bloodshed"] = {
321530,
321538,
1272099,
},
["Burning Escape (DNT)"] = {
321537,
322355,
},
["Discover: VIP 1 [DNT]"] = {
321545,
},
["Select: VIP 1 [DNT]"] = {
321548,
},
["Unselect: VIP 1 [DNT]"] = {
321549,
},
["Discover: VIP 2 [DNT]"] = {
321550,
},
["Select: VIP 2 [DNT]"] = {
321552,
},
["Unselect: VIP 2 [DNT]"] = {
321553,
},
["Discover: VIP 3 [DNT]"] = {
321554,
},
["Select: VIP 3 [DNT]"] = {
321556,
},
["Unselect: VIP 3 [DNT]"] = {
321557,
},
["Kou and Koa"] = {
321559,
},
["Energy Recharge Red"] = {
321561,
},
["Energy Recharge Blue"] = {
321562,
},
["Summon Ragewing"] = {
321566,
321567,
},
["Ragewing"] = {
321568,
},
["Summon Ragewing, Reset"] = {
321569,
},
["Heirmir Spear Strike"] = {
321571,
},
["Ping - Draka"] = {
321573,
},
["Gateway Visual"] = {
321574,
},
["Undying Aura"] = {
328575,
},
["Hanging Hook"] = {
321577,
},
["Faerie Bolt"] = {
321579,
},
["Timeweaver's Needle"] = {
321580,
330743,
330745,
},
["Await the Queen's Judgement"] = {
321581,
},
["Awaiting the Queen's Judgement"] = {
321582,
321587,
},
["Discover: VIP 4 [DNT]"] = {
321583,
},
["Discover: VIP 5 [DNT]"] = {
321585,
},
["Discover: VIP 6 [DNT]"] = {
321588,
},
["Discover: VIP 7 [DNT]"] = {
321590,
},
["Discover: VIP 8 [DNT]"] = {
321592,
},
["Discover: VIP 9 [DNT]"] = {
321596,
},
["Discover: VIP 10 [DNT]"] = {
321598,
},
["Discover: VIP 11 [DNT]"] = {
321600,
},
["Discover: VIP 12 [DNT]"] = {
321602,
},
["Discover: VIP 13 [DNT]"] = {
321604,
},
["Discover: VIP 14 [DNT]"] = {
321606,
},
["Discover: VIP 15 [DNT]"] = {
321608,
},
["Discover: Decoration 1 [DNT]"] = {
321610,
},
["Discover: Decoration 2 [DNT]"] = {
321612,
},
["Discover: Decoration 3 [DNT]"] = {
321614,
},
["Discover: Decoration 4 [DNT]"] = {
321616,
},
["Discover: Entertainment 1 [DNT]"] = {
321618,
},
["Discover: Entertainment 2 [DNT]"] = {
321620,
},
["Discover: Entertainment 3 [DNT]"] = {
321622,
},
["Black Hole Snare"] = {
321636,
},
["Discover: Entertainment 4 [DNT]"] = {
321638,
},
["Discover: Refreshment 1 [DNT]"] = {
321640,
},
["Discover: Refreshment 2 [DNT]"] = {
321642,
},
["Discover: Refreshment 3 [DNT]"] = {
321644,
},
["Discover: Refreshment 4 [DNT]"] = {
321646,
},
["Discover: Security 1 [DNT]"] = {
321648,
},
["Discover: Security 2 [DNT]"] = {
321650,
},
["Bone Spikes"] = {
321757,
331240,
1305706,
1305770,
},
["White Arrow"] = {
321653,
},
["Discover: Security 3 [DNT]"] = {
321655,
},
["Discover: Security 4 [DNT]"] = {
321657,
},
["Spiked Burrs"] = {
321659,
321660,
321931,
},
["Scenario Start [DNT]"] = {
321663,
348696,
},
["Set Covenant: Maldraxxus"] = {
321679,
335949,
},
["Pool Chooser"] = {
321680,
},
["Maldraxxus Covenant"] = {
321681,
},
["Fleshcraft"] = {
321687,
},
["Ritual Scene - Main Beam (DNT)"] = {
321690,
},
["Ritual Scene - Harpy Beam (DNT)"] = {
321691,
},
["Ritual Scene - Hrun Beam (DNT)"] = {
321692,
},
["Ritual Scene - Ogre Citadel (DNT)"] = {
321693,
},
["[DNT] Anima Channel"] = {
321694,
},
["Slime Launch"] = {
321698,
321784,
329178,
},
["Strength of Many"] = {
321700,
345749,
},
["Improved Icy Veins"] = {
321702,
},
["Improved Blazing Barrier"] = {
321708,
},
["Left Hand Is Full [DNT]"] = {
321716,
},
["[DNT] Spawn Manifestation"] = {
321718,
},
["[DNT] Summon Manifestaton Small"] = {
321721,
},
["[DNT] Summon Steward"] = {
321722,
328688,
328689,
328690,
328691,
328692,
328693,
335943,
},
["[DNT] Ping Steward: Enter Combat"] = {
321726,
321731,
},
["[DNT] Leave Combat"] = {
321727,
321728,
321732,
1242120,
1242121,
},
["Deadly Pounce"] = {
321729,
321734,
321744,
1233459,
1270557,
1270560,
},
["[DNT] Summon Pride Boss"] = {
321735,
321736,
},
["Right Hand Is Full [DNT]"] = {
321737,
},
["[DNT] Summon Manifestation"] = {
321741,
},
["Improved Prismatic Barrier"] = {
321745,
},
["Reverberate Anima"] = {
321746,
321801,
},
["Play RTC: Maw Ambush"] = {
321750,
321751,
},
["Leeched"] = {
321753,
327624,
327960,
},
["[DNT] Warm Up Lich Assault Scenario"] = {
321760,
},
["Cancel Hunted"] = {
321761,
},
["Summon Kleia"] = {
321762,
353770,
353772,
363229,
363230,
},
["Raise the Runeblade"] = {
321765,
321767,
321800,
335925,
},
["Reverse Cast Ride Hanging Hook - Vehicle Seat 1"] = {
321766,
},
["Holding Chalice[DNT]"] = {
321773,
},
["Whirling Anima"] = {
321776,
},
["Misty Disappearance"] = {
321779,
},
["Living Shadows"] = {
321785,
321789,
},
["Impending Catastrophe"] = {
337055,
},
["Reverse Cast: Shadow Infusion [DNT]"] = {
321795,
},
["Permanent Feign Death (Stun, Untrackable, Immune, Bastion Anima, WASit01/Stun)"] = {
321796,
},
["[DNT] Spawn: Endlurker"] = {
321797,
},
["Necromancer's Mark"] = {
321802,
},
["Ping - Sword Raisers"] = {
321803,
},
["Raise Sword"] = {
321804,
},
["Carry Barrel (Necromancer)"] = {
321805,
},
["Necrotic Storm (Cosmetic 01)"] = {
321806,
},
["Boneflay"] = {
321807,
},
["Adjust World State: Cleanliness (JDA)"] = {
321808,
},
["Adjust World State: Danger (JDA)"] = {
321809,
},
["Adjust World State: Decadence (JDA)"] = {
321810,
},
["Adjust World State: Excitement (JDA)"] = {
321811,
},
["Adjust World State: Formality (JDA)"] = {
321812,
},
["Volatile Guts"] = {
321822,
},
["Anima Stake"] = {
321827,
},
["Patty Cake"] = {
321830,
},
["Cleaning Up"] = {
321829,
328014,
336662,
337923,
357147,
},
["Dodge Ball"] = {
321832,
321833,
321836,
336752,
336755,
336762,
336813,
386662,
},
["Update Spawns (Upgrade) [DNT]"] = {
321838,
},
["Ping Self: Start Work (+Attribute) [DNT]"] = {
321840,
},
["Ping Self: Stop Work [DNT]"] = {
321841,
},
["Training Spear"] = {
321842,
},
["[DNT] Training Sequence"] = {
321848,
},
["[DNT] Expecting Strike"] = {
321849,
},
["[DNT] Block Cover"] = {
321850,
},
["[DNT] Attack Cover"] = {
321851,
},
["[DNT] Expecting Sweep"] = {
321852,
},
["[DNT] Parry Cover"] = {
321853,
355860,
},
["[DNT] Kill Credit: Hit"] = {
321854,
355848,
},
["[DNT] Cancel Auras"] = {
321855,
355345,
361970,
365429,
390385,
414175,
427227,
428437,
428925,
429155,
430650,
443420,
457933,
1217799,
1220420,
1265753,
1288892,
1318397,
1318448,
1318453,
1318565,
1318578,
1326880,
},
["[DNT] Kill Credit: Streak"] = {
321858,
355844,
},
["Stricken"] = {
321859,
},
["[DNT] Small Empowered Area"] = {
321860,
355674,
},
["Client Scene Fae Audience [DNT]"] = {
321867,
},
["Summon Mikanikos"] = {
321870,
},
["Freeze Tag"] = {
321886,
326180,
326183,
326194,
341709,
},
["[DNT] Abandon \"Through Glass\" Cleanup"] = {
321876,
},
["[DNT] Ornate Chair"] = {
321880,
321882,
},
["Bonking"] = {
321881,
},
["Dragon's Flight - Feather Fall (DNT)"] = {
321883,
},
["Dark Exile"] = {
321889,
327531,
432525,
},
["Summon Blightwing"] = {
321888,
},
["Freeze Tag Fixation"] = {
321891,
326223,
},
["QA Debug - SpellGetStartCooldownCategory success debugger"] = {
321896,
},
["Update All Spawns [DNT]"] = {
321897,
},
["Upper Platform"] = {
321900,
},
["Lower Platform"] = {
321901,
},
["AbomSmall Hanging Hook Delay"] = {
321902,
},
["Necrotic Storm (Cosmetic 02)"] = {
321904,
},
["Seat of the Prime"] = {
321906,
},
["Anima Evaporation"] = {
321907,
},
["Necrotic Field"] = {
321912,
330104,
},
["Ride Abomination"] = {
321913,
},
["[DNT] Conditional Quest Glow"] = {
321918,
1218329,
1219524,
},
["Play Socialize Anims [DNT]"] = {
321919,
},
["Play Flatter Anims [DNT]"] = {
321921,
},
["Class Power"] = {
321924,
},
["Give Credit for My Work [DNT]"] = {
321932,
},
["Dismiss Charmed Enemy"] = {
321934,
},
["Empyreal Ordnance"] = {
321936,
323313,
323319,
323375,
324427,
324444,
},
["Yeet Passenger"] = {
321939,
},
["Stoneborn Female Statue"] = {
321940,
340483,
},
["Localized Explosive Contrivance"] = {
321948,
},
["Light's Caress"] = {
321950,
},
["Bat Wings"] = {
321957,
},
["Duel Me [DNT]"] = {
321960,
},
["Load Ballista"] = {
321962,
},
["Duel Me (Target) [DNT]"] = {
321963,
},
["Broken Spirit"] = {
321966,
1272143,
},
["Bewildering Pollen"] = {
343128,
},
["Duel Attacks [DNT]"] = {
321969,
},
["Ballistic Ammo"] = {
321970,
},
["Holding Fae Chalice [DNT]"] = {
321972,
},
["Channel Anima"] = {
321980,
342262,
},
["[DNT] Back Up - Start Assault Scenario"] = {
321982,
},
["Carry Vase, Filled with Crystals, With Kneeling"] = {
321988,
},
["Clean Up (DNT)"] = {
321989,
343753,
},
["Carry Candle"] = {
321990,
333472,
344880,
},
["[DNT] Channel Anima (Shield)"] = {
321991,
},
["Magic Show [DNT]"] = {
321996,
},
["Magic Show: Visuals [DNT]"] = {
321998,
},
["Risen Shadows"] = {
322000,
322002,
322004,
329080,
},
["[DNT] Crystal Amplify Tracking Aura"] = {
322007,
},
["[DNT] Remove a Stack of Crystal Amplifier Tracking Aura"] = {
322008,
},
["[DNT] Crystal Amplifier Ping"] = {
322009,
},
["[DNT] Generic - Flying Kyrian Channel Omni With Area"] = {
322011,
},
["[DNT] Kel'Thuzad Summon Bone Guard"] = {
322016,
},
["[DNT] Bat Vehicle"] = {
322017,
},
["Cancel Storm (DNT)"] = {
322018,
},
["Blue Slime Pool Cosmetic Visual"] = {
322019,
},
["Red Slime Pool Cosmetic Visual"] = {
322020,
},
["Tubbins's Tea"] = {
322021,
},
["Champion's Decree"] = {
322023,
322054,
},
["Shadehound Tooth"] = {
322024,
},
["Edge of Hatred"] = {
322025,
},
["Bladed Bulwark"] = {
322026,
},
["Zovaal's Warbanner"] = {
322027,
},
["Propeller Blade"] = {
322028,
},
["Fan of Longswords"] = {
322029,
},
["Hurricane Heart"] = {
322030,
329122,
},
["Spattered Soles"] = {
322031,
322081,
},
["Smoldering Inertia"] = {
322032,
329316,
},
["Desiccated Grasshopper"] = {
322033,
},
["Stone of the Unmoving Citadel"] = {
322034,
},
["Pleonexian Command"] = {
322035,
329165,
},
["Bloodstained Whetstone"] = {
322036,
},
["Victor's Braggadocio"] = {
322037,
},
["Succulent Carpaccio"] = {
322038,
},
["Scratched Knife"] = {
322039,
322084,
},
["Longstrider Chalice"] = {
322040,
},
["Sprinter's Braid"] = {
322041,
},
["Windswept Visor"] = {
322042,
},
["Resonant Throatbands"] = {
322043,
322091,
},
["Juggernaut's Warhorn"] = {
322044,
},
["Cowing Glare"] = {
322045,
},
["Ragemote"] = {
322046,
},
["Brawler's Brass Knuckles"] = {
322047,
},
["Signet of Unending Fury"] = {
322048,
},
["Periapt of Furor"] = {
322049,
},
["Mark of Masochism"] = {
322050,
},
["Warlord's Resolve"] = {
322051,
},
["Bladelord's Intimidator"] = {
322052,
},
["Tendon Slicer"] = {
322053,
},
["Offer Tea"] = {
322061,
322733,
336677,
336680,
336688,
},
["Aiding"] = {
322064,
343954,
350208,
352978,
361223,
377375,
430254,
1224314,
},
["Living Shadows (Permanent) [DNT]"] = {
322066,
},
["No Free Hands [DNT]"] = {
322067,
},
["Placeholder Scene"] = {
322068,
333164,
377239,
},
["Restore"] = {
322074,
322076,
322078,
325143,
},
["[DNT] Countess to Crypt Teleport"] = {
322083,
},
["Reset Auras"] = {
322085,
},
["Power Bar Color"] = {
322086,
383684,
406308,
442460,
442461,
442462,
442463,
},
["[DNT] Pelagos Vehicle"] = {
322089,
329048,
345562,
},
["[DNT] Grubby Vehicle"] = {
322090,
},
["Summon Thales"] = {
322094,
},
["Assisting Thales"] = {
322095,
},
["Portraying N'Zoth"] = {
322096,
},
["Improved Touch of Death"] = {
322113,
},
["Path"] = {
322121,
322122,
},
["Holding Soulweb"] = {
322123,
},
["Deliver Missive"] = {
322124,
},
["Stolen Missive"] = {
322125,
},
["[DNT] Flight Test"] = {
322126,
},
["Weave Anima"] = {
322130,
322132,
},
["Anima-Crazed"] = {
322135,
},
["Crushing Pinchers"] = {
322139,
},
["Hurl Javelin"] = {
322143,
342500,
},
["Anima Blade"] = {
322146,
},
["Gormling Digestors"] = {
322322,
},
["Kill Credit: Stolen Missives delivered"] = {
322152,
},
["Delete Items"] = {
322153,
323770,
},
["Anima Paths"] = {
322155,
322182,
322183,
322187,
322242,
322243,
322244,
322246,
322248,
322258,
322260,
322261,
322263,
322267,
322268,
322269,
322270,
322275,
322276,
322286,
322287,
322288,
322289,
322293,
322294,
322297,
322298,
322303,
322305,
322307,
322308,
322309,
322316,
322317,
322318,
322319,
322327,
322328,
322329,
322330,
322333,
322336,
322338,
322339,
322341,
},
["Growing Mistrust"] = {
322169,
322207,
342481,
},
["Select: VIP 4 [DNT]"] = {
322180,
},
["Unselect: VIP 4 [DNT]"] = {
322181,
},
["Unselect: VIP 5 [DNT]"] = {
322184,
},
["Select: VIP 5 [DNT]"] = {
322185,
},
["Unselect: VIP 6 [DNT]"] = {
322186,
},
["Select: VIP 6 [DNT]"] = {
322188,
},
["Unselect: VIP 7 [DNT]"] = {
322189,
},
["Select: VIP 7 [DNT]"] = {
322190,
},
["Unselect: VIP 8 [DNT]"] = {
322191,
},
["Select: VIP 8 [DNT]"] = {
322192,
},
["Charged Javelin"] = {
342969,
342970,
},
["Unselect: VIP 9 [DNT]"] = {
322194,
},
["Select: VIP 9 [DNT]"] = {
322195,
},
["Unselect: VIP 10 [DNT]"] = {
322196,
},
["Select: VIP 10 [DNT]"] = {
322197,
},
["Select: VIP 11 [DNT]"] = {
322198,
},
["Unselect: VIP 11 [DNT]"] = {
322199,
},
["Select: VIP 12 [DNT]"] = {
322200,
},
["Unselect: VIP 12 [DNT]"] = {
322201,
},
["Select: VIP 13 [DNT]"] = {
322203,
},
["Unselect: VIP 13 [DNT]"] = {
322204,
},
["Select: VIP 14 [DNT]"] = {
322205,
},
["Unselect: VIP 14 [DNT]"] = {
322206,
},
["Select: VIP 15 [DNT]"] = {
322208,
},
["Unselect: VIP 15 [DNT]"] = {
322209,
},
["Spear of Courage"] = {
322215,
327501,
327504,
327527,
},
["9.0 Carry Maldraxxus Armor"] = {
322217,
333395,
},
["Armor Toss"] = {
322221,
322235,
},
["Sit Ground/Use Standing Channel"] = {
322222,
},
["Anima Compass"] = {
322225,
},
["Push Empty Wheelbarrow"] = {
322226,
},
["[REUSE ME] [MTMM]"] = {
322228,
},
["In the Lead!"] = {
322229,
},
["Dictate to Floating Scroll [DNT]"] = {
322230,
},
["Carry Bundle of Letters [DNT]"] = {
322234,
326993,
},
["Followed by the Steward Duo"] = {
322238,
330563,
},
["Orb of Mistrust Targeting"] = {
322250,
},
["Race Start"] = {
322251,
},
["Stringy Growth"] = {
322254,
322272,
322290,
331531,
},
["Stringy Growth Beam"] = {
322257,
},
["Control Construct"] = {
322259,
322273,
322440,
},
["Desparate Scratch"] = {
322271,
},
["Valiant Strike"] = {
322281,
},
["Summon Nightmare"] = {
322283,
322284,
322285,
344437,
344441,
},
["Racing!"] = {
322291,
},
["Holding Tree Heart"] = {
322295,
332408,
344488,
},
["Very Well Rested"] = {
322296,
},
["Cosmetic - Kyrian Gurney"] = {
322300,
},
["Potion of Sacrificial Anima"] = {
322301,
},
["Renathal and the Curator"] = {
322310,
},
["Painted Black"] = {
322314,
},
["Ping Summons 01"] = {
322315,
},
["Corpse Tracker"] = {
322320,
333871,
},
["Randomize Guests [DNT]"] = {
322321,
},
["Ping Summons 02"] = {
322323,
},
["Sacrificial Anima"] = {
322324,
},
["Cosmetic - Anima Bloom"] = {
322342,
},
["Release Anima"] = {
322343,
},
["[DNT] Ping Herculon"] = {
322344,
},
["[DNT] Area Kill Credit"] = {
322345,
325645,
1330704,
},
["Wheelbarrow Racing"] = {
322347,
},
["[DNT] Ping Kleia"] = {
322348,
331776,
},
["[DNT] Periodic Dummy Ping + Threat Mod"] = {
322349,
353080,
},
["[DNT] AOE Taunt"] = {
322351,
353085,
1226154,
},
["FX Test Enchant - High"] = {
322354,
},
["Rancid Bile"] = {
342093,
},
["Aerial Support"] = {
322363,
322426,
322428,
322430,
322452,
335843,
},
["Catapult Fire"] = {
322367,
},
["Devoted Strike"] = {
322370,
},
["Select: Decoration 1 [DNT]"] = {
322377,
},
["Unselect: Decoration 1 [DNT]"] = {
322378,
},
["Select: Decoration 2 [DNT]"] = {
322379,
},
["Unselect: Decoration 2 [DNT]"] = {
322380,
},
["Unselect: Decoration 3 [DNT]"] = {
322381,
},
["Select: Decoration 3 [DNT]"] = {
322382,
},
["Unselect: Decoration 4 [DNT]"] = {
322383,
},
["Select: Decoration 4 [DNT]"] = {
322384,
},
["Select: Entertainment 1 [DNT]"] = {
322385,
},
["Unselect: Entertainment 1 [DNT]"] = {
322386,
},
["Select: Entertainment 2 [DNT]"] = {
322387,
},
["Unselect: Entertainment 2 [DNT]"] = {
322388,
},
["Select: Entertainment 3 [DNT]"] = {
322389,
},
["Unselect: Entertainment 3 [DNT]"] = {
322390,
},
["Unselect: Entertainment 4 [DNT]"] = {
322391,
},
["Select: Entertainment 4 [DNT]"] = {
322392,
},
["Select: Refreshment 1 [DNT]"] = {
322393,
},
["Unselect: Refreshment 1 [DNT]"] = {
322394,
},
["Select: Refreshment 2 [DNT]"] = {
322395,
},
["Unselect: Refreshment 2 [DNT]"] = {
322396,
},
["Select: Refreshment 3 [DNT]"] = {
322397,
},
["Unselect: Refreshment 3 [DNT]"] = {
322398,
},
["Select: Refreshment 4 [DNT]"] = {
322399,
},
["Unselect: Refreshment 4 [DNT]"] = {
322400,
},
["Select: Security 1 [DNT]"] = {
322401,
},
["Unselect: Security 1 [DNT]"] = {
322402,
},
["Select: Security 2 [DNT]"] = {
322403,
},
["Unselect: Security 2 [DNT]"] = {
322404,
},
["Select: Security 3 [DNT]"] = {
322405,
},
["Unselect: Security 3 [DNT]"] = {
322407,
},
["Select: Security 4 [DNT]"] = {
322408,
},
["Unselect: Security 4 [DNT]"] = {
322409,
},
["Race Complete"] = {
322412,
},
["Check Position"] = {
322413,
},
["Craggy Fracture"] = {
322417,
328170,
},
["Captured Glimmerfly - Maintain Cosmetic Visuals"] = {
322419,
},
["Anima Level"] = {
322425,
327058,
327065,
},
["Severing Slice"] = {
322429,
375919,
},
["[DNT] Display Color Override"] = {
322472,
},
["Plague Crash"] = {
322474,
322479,
322480,
322481,
322482,
322483,
322484,
322485,
331289,
331290,
},
["Floor Scene"] = {
322498,
322528,
322529,
322531,
322532,
322533,
322534,
322536,
324414,
328783,
},
["Anima Rift"] = {
322504,
322511,
322520,
322543,
322549,
322575,
322707,
322742,
322935,
341988,
341991,
341995,
347723,
349972,
350232,
350738,
350754,
351287,
352362,
352363,
352406,
352409,
352410,
352480,
352481,
352482,
354185,
354285,
},
["Concentrated Sin"] = {
322506,
},
["Celestial Brew"] = {
322507,
425965,
},
["On the Left"] = {
322508,
},
["On the Right"] = {
322509,
},
["Improved Celestial Brew"] = {
322510,
},
["Bombing Run Aura"] = {
322513,
},
["Anima Shedding"] = {
322526,
326278,
326281,
},
["Reflected Light Beam"] = {
322530,
},
["Consumption Interrupt Aura"] = {
322535,
},
["Queen's Audience Chamber Taxi Up"] = {
322539,
322586,
},
["Extracting Power"] = {
322541,
},
["Queen's Audience Chamber Taxi Down"] = {
322542,
322666,
},
["Accelerated Incubation"] = {
322550,
322551,
},
["Aligning Mirror"] = {
322553,
},
["Gormling Lure Cleanup"] = {
322556,
343975,
345614,
},
["[DNT] General Trigger 77"] = {
322559,
},
["Mark the Prey"] = {
322570,
},
["Mark the Prey Fixation"] = {
322572,
},
["Light Effects"] = {
322582,
},
["Elysian Recall"] = {
322584,
},
["Shadowsteel Breastplate"] = {
322587,
},
["Shadowsteel Sabatons"] = {
322588,
},
["Shadowsteel Gauntlets"] = {
322589,
},
["Shadowsteel Greaves"] = {
322591,
},
["Shadowsteel Waistguard"] = {
322594,
},
["Shadowsteel Armguards"] = {
322595,
},
["Mind Link"] = {
322649,
331432,
},
["Acid Expulsion"] = {
322651,
322654,
322658,
322706,
322709,
},
["Dot Variable Reset"] = {
322656,
},
["Courageous Throw"] = {
322659,
},
["[DNT] Placeholder RTC: Sin'dane Confrontation"] = {
322660,
},
["Bound Power"] = {
322664,
326122,
},
["Conjured Effect"] = {
322667,
},
["[DNT] Kel'Thuzad Ping"] = {
322668,
},
["Portraying Jaina"] = {
322669,
},
["[DNT] Player Too Close"] = {
322671,
},
["[DNT] Extreme Anima Removal"] = {
322672,
},
["[DNT] Placeholder RTC: Sin'dane Moment"] = {
322673,
333614,
},
["Portraying The Zandalari Captain"] = {
322674,
},
["Jaina ongoing [DNT]"] = {
322677,
},
["Fake Jaina Credit [DNT]"] = {
322678,
},
["Cancel Jaina Exclusion Aura [DNT]"] = {
322679,
},
["Stun [DNT]"] = {
322680,
},
["Cancel Blizzard [DNT]"] = {
322687,
},
["Summon Laser Point"] = {
322688,
},
["Anima Shock"] = {
322689,
},
["Quest Aura Removal"] = {
322691,
378401,
},
["Finale Cutscene"] = {
322692,
322693,
},
["Cancel Chained (DNT)"] = {
322699,
},
["[DNT] Maw Trip: Raid Warning"] = {
322701,
},
["Spectral Bogeyman"] = {
322702,
},
["Spectral Bogeyman CANCEL"] = {
322710,
},
["Refracted Sinlight"] = {
322711,
322913,
322918,
323006,
},
["Haunt on the Back"] = {
322713,
},
["Flight With Xandria"] = {
322714,
325221,
334761,
351962,
352198,
},
["Smashing Things"] = {
322715,
},
["Shrine Attuned"] = {
322717,
},
["Holding Rock"] = {
322718,
},
["Adjust World State: Bonus Happiness (JDA)"] = {
322728,
},
["Confused"] = {
322737,
405869,
1271277,
1302282,
1306667,
1317497,
},
["Dreaming Charge"] = {
322752,
322765,
322769,
322770,
345462,
},
["Follow Me"] = {
322755,
431848,
},
["Lesser Sinstone"] = {
322764,
322970,
},
["Fervent Barrage"] = {
322768,
322780,
},
["Throw Rock Up"] = {
322782,
},
["Unlock Ember Court [DNT]"] = {
322794,
},
["Meat Hooks"] = {
322795,
},
["Wicked Gash"] = {
322796,
327814,
331415,
339163,
},
["Call for Bombing Run"] = {
322798,
},
["+10 Skinning"] = {
322799,
},
["Override Energy Bar Color (Red)"] = {
322800,
335561,
},
["Leash Hanging Hook"] = {
322804,
},
["Dreaming Charge - Knockback Self"] = {
322807,
},
["Lighting Candles"] = {
322809,
},
["Shadowlands Scaling Aura"] = {
322810,
},
["Seed of the Abyss"] = {
322814,
322815,
335817,
347648,
},
["Summon Fire Elemental [DNT]"] = {
322820,
333628,
},
["Aerial Constriction"] = {
322821,
},
["Seeker's Rage"] = {
322822,
322987,
},
["Felborn Pendant"] = {
322824,
326467,
},
["Felborn Torch"] = {
322825,
},
["Felborn Shield"] = {
322826,
},
["Finely-Honed Bone Blades"] = {
322827,
},
["Demonglass Curio"] = {
322828,
},
["Fury Wrappings"] = {
322829,
323076,
},
["Dark Stalker's Draught"] = {
322830,
},
["Phantasmal Iris"] = {
322831,
323153,
},
["Darkglare Medallion"] = {
322832,
},
["Shield of Unending Fury"] = {
322833,
323220,
352138,
352139,
},
["Ragehoof"] = {
322834,
},
["Mark of the Ogre"] = {
322835,
326486,
},
["Shifting Signet"] = {
322836,
},
["Cadaverous Eye"] = {
322837,
326502,
},
["Frenzywing"] = {
322838,
348338,
},
["Fleetwing"] = {
322839,
324917,
},
["Forcewing"] = {
322840,
},
["Furywing"] = {
322841,
324919,
},
["Ghastly Chains"] = {
322842,
},
["Tormentor's Spiked Noose"] = {
322843,
},
["Blindfold of Focus"] = {
322844,
326510,
},
["Heart-Piercing Spine"] = {
322845,
326553,
},
["Resonant Mawfang"] = {
322846,
},
["Grim Tinder"] = {
322847,
},
["Immolation Flux"] = {
322848,
},
["Manafeeder's Bib"] = {
322849,
},
["Soarstone"] = {
322850,
},
["Soulrender of Zovaal"] = {
322851,
326581,
},
["Ashen Hide"] = {
322852,
322997,
},
["Huntsman's Pouch"] = {
322853,
},
["Huntsman's Sash"] = {
322854,
},
["Phantasmal Fetish"] = {
322855,
},
["Art of the Endless Cavalcade"] = {
322856,
},
["Beaststalker's Signet"] = {
322857,
331186,
},
["Beaststalker's Wrappings"] = {
322858,
},
["Moccasins of Ascent"] = {
322859,
},
["Hateful Shard-Ring"] = {
322860,
331357,
331362,
331363,
},
["Flute of Skoldus"] = {
322861,
},
["Soul Eater Jerky"] = {
322862,
},
["Bone Collar"] = {
322863,
},
["Pristine Flute of Skoldus"] = {
322864,
},
["Deadeye Satchel"] = {
322865,
331365,
331366,
350350,
},
["Acrobat's Rations"] = {
322866,
331179,
},
["Acrobat's Vision"] = {
322867,
},
["Cadaverous Cleats"] = {
322868,
331187,
331188,
348662,
},
["Acrobat's Razor"] = {
322869,
331369,
},
["Feline Femur"] = {
322870,
331193,
},
["Graven Winds"] = {
322872,
},
["Sigil of Scutes"] = {
322873,
},
["Chelonian Crest"] = {
322874,
331300,
},
["Euphoria Emblem"] = {
322875,
331190,
},
["Wildhide Bandages"] = {
322876,
},
["Permafrost Barbs"] = {
322877,
},
["Peltsman's Grit"] = {
322878,
331283,
331284,
},
["Appetizing Gravy"] = {
322880,
},
["Craven Strategem"] = {
322881,
331355,
331356,
336748,
364469,
},
["[DNT] Teleport Player"] = {
322885,
325269,
328057,
},
["Carrying Anima-Infused Water"] = {
322889,
},
["[DNT] Summon Captive"] = {
322894,
},
["Gloom Squall"] = {
322895,
322898,
322969,
322976,
323891,
324104,
},
["Mirror Teleport: Sinfall Exterior"] = {
322896,
},
["Mirror Teleport: Sinfall Interior"] = {
322897,
},
["Autolevel (DNT)"] = {
322899,
},
["Call Gormling Larva"] = {
322905,
322909,
},
["The \"Help\""] = {
322906,
},
["[DNT] Lich Name Randomization"] = {
322911,
},
["Fixate on Kaal"] = {
322914,
},
["Hiding Behind Rupture"] = {
322916,
322919,
322957,
},
["Dust Submerge"] = {
322920,
},
["Archon's Spear"] = {
322921,
322923,
322924,
322958,
322959,
322962,
322966,
328417,
330480,
330483,
333773,
333774,
333775,
},
["Ember Court - Scenario - Tutorial: Queue Solo [DNT]"] = {
322925,
},
["Crumbling Slam"] = {
322936,
1235214,
1245784,
1245788,
1245789,
},
["Return to Carriage"] = {
322937,
},
["Heave Debris"] = {
322943,
322945,
322974,
323432,
346036,
},
["Guest of Honor"] = {
322955,
399316,
},
["Let There Be Light"] = {
322956,
},
["Fortifying Brew: Determination"] = {
322960,
},
["Tea Party Topper"] = {
322964,
322971,
322973,
},
["Countdown to Gust of Wind [DNT]"] = {
322975,
},
["Sinlight Visions"] = {
322982,
},
["[DNT] Summon Bell"] = {
322979,
},
["[DNT] Area Trigger Aura on Summon"] = {
322981,
},
["Purity Chime"] = {
322983,
323054,
},
["[DNT] Ping Chime: Minus Mob"] = {
322986,
},
["Mawsworn Kyrian Beam"] = {
322988,
},
["[DNT] Ping Chime: Normal Mob"] = {
322990,
},
["[DNT] Ping Chime: Lt. Mob"] = {
322992,
},
["[DNT] Ping Chime: Elite Mob"] = {
322994,
},
["Emerging Sinstone"] = {
322998,
},
["Glass Shards"] = {
323001,
},
["Get Lost in Thought"] = {
325010,
},
["Discuss Tea Flavors"] = {
325015,
},
["Enjoy the Aroma"] = {
325016,
},
["Voidbound"] = {
323008,
1225745,
1225786,
},
["Unleash Anima"] = {
323010,
337490,
},
["Anima Shield"] = {
323013,
333874,
},
["Holy Scorch"] = {
323017,
},
["[DNT] On Mob Death"] = {
323027,
},
["Jailer's Power"] = {
323028,
323032,
323045,
323324,
323331,
},
["Hold Candles [DNT]"] = {
323030,
},
["Summon Formal Fiend"] = {
323034,
345856,
},
["Formal Fiend Butler"] = {
323035,
345857,
},
["Bladed Wingtips"] = {
323037,
},
["Add Advert to Boot the Beaut [DNT]"] = {
323039,
323040,
323041,
323042,
},
["[DNT] Painted Light Red"] = {
323047,
},
["Update Spawns (Random) [DNT]"] = {
323049,
},
["Impact: EmoteTalk [DNT]"] = {
323053,
},
["Shattering Spear"] = {
323056,
},
["The Archon"] = {
323061,
},
["Coalesced Light"] = {
323062,
},
["Hanging Hook Leash Prevention Aura"] = {
323063,
},
["Cancel Hanging Hook Leash Prevention Aura"] = {
323065,
},
["Command Lattice Activated"] = {
323066,
},
["Guest List"] = {
323073,
},
["Malefic Resonance"] = {
323075,
323092,
323112,
323113,
},
["[DNT] Painted Light Green"] = {
323077,
},
["[DNT] Painted Light Purple"] = {
323078,
},
["Kevin's Keyring"] = {
323079,
},
["Raw Anima"] = {
323080,
330683,
336562,
},
["Summon Maldracite Laser - Aura"] = {
323087,
},
["Fragment of Life"] = {
323088,
323100,
323958,
345496,
345505,
},
["Ooz's Frictionless Coating"] = {
323536,
},
["Summon Maldracite Crystal"] = {
323093,
},
["[DNT] Missile"] = {
342221,
420489,
421585,
421586,
421588,
},
["Relay Rocks"] = {
323101,
},
["Summon Maldracite Laser - Aura - Cancel"] = {
323102,
},
["Flight With Xandria to Necropolis"] = {
323103,
},
["Archon's Boon"] = {
323104,
},
["Telekinetic Collision"] = {
323124,
323126,
323223,
},
["Dark Flight"] = {
339020,
339994,
},
["[DNT] Zone Aura: Unempowered Bell"] = {
323119,
},
["[DNT] Zone Aura: Empowered Bell"] = {
323120,
},
["Empowered Purity Chime"] = {
323121,
},
["Anima Starstorm"] = {
323576,
345503,
},
["Pure Tone"] = {
323127,
323128,
},
["Telekinetic Repulsion"] = {
323129,
323134,
323135,
},
["Telekinetic Toss"] = {
323142,
323143,
323148,
323150,
323209,
323221,
329262,
1237634,
},
["Bewildering Pollen (Lockout Aura)"] = {
323145,
},
["[DNT] Ping Alexandros and Xandria to Fight Antolyte"] = {
323147,
},
["Anima Gore"] = {
323155,
323157,
},
["Bitter Sabotage"] = {
323159,
323207,
},
["Accused"] = {
323162,
},
["Accusing"] = {
323164,
331299,
},
["Lighting Kit 1"] = {
323165,
},
["Infuse Catalyst"] = {
324624,
},
["Maldracite Laser Power"] = {
323175,
},
["[DNT] General Trigger 6 - Distract"] = {
323176,
},
["Tears of the Forest"] = {
323187,
323203,
},
["[DNT] Crystal Ping"] = {
323200,
},
["Do Not Give Attribute Credit [DNT]"] = {
323204,
},
["Wrong Answer [DNT]"] = {
323205,
},
["Parasol - Venthyr Female [DNT]"] = {
323206,
},
["Aura Cast Unit Test"] = {
323214,
},
["Anima Renewal"] = {
323395,
323400,
},
["Unleashed Suffering"] = {
323230,
323232,
1236954,
1236955,
},
["Periodic: Cast Missile (Ember Court) [DNT]"] = {
323233,
},
["Missile: Summon Manifestation (Ember Court) [DNT]"] = {
323234,
},
["Summon Manifestation (Ember Court) [DNT]"] = {
323235,
},
["Flight With Xandria to Temple of Courage"] = {
323306,
},
["Upgrade Catalyst To Rare (temp name)"] = {
323310,
},
["[DNT] Necro Ping"] = {
323314,
329816,
},
["[DNT] General Trigger 7 - Get Brush"] = {
323321,
},
["FX Test Enchant - Low"] = {
323326,
},
["Tenderizing Smash Meat Hook"] = {
323327,
332629,
},
["Hold Boulder"] = {
323335,
},
["[DNT] Spider Ping"] = {
323338,
328119,
},
["Temel!"] = {
323339,
},
["Clinging Darkness"] = {
419670,
},
["Xandria's Sentence"] = {
323403,
},
["Extracting Anima"] = {
323368,
},
["Torghast Testing"] = {
323369,
323817,
323818,
324132,
},
["Ghost Shadowy Visual"] = {
323370,
325175,
},
["[DNT] Ping Questgiver"] = {
323371,
325135,
},
["Theotar's \"Totally Safe\" Parasol"] = {
323374,
323408,
323472,
},
["[DNT] Near Training Gem"] = {
323377,
},
["[DNT] Summon Area Trigger"] = {
323379,
324962,
325576,
335369,
},
["Release Sin"] = {
323380,
323381,
328341,
},
["[DNT] Anima Pick Up Visual"] = {
323383,
},
["Anima Pickup Impact"] = {
323384,
},
["[DNT] Clean Up"] = {
323386,
338645,
422309,
422311,
1285468,
},
["Ritual of Woe"] = {
323392,
323393,
323398,
328791,
328861,
328872,
328893,
343986,
},
["Heal Monitor"] = {
323397,
},
["Reflection of Guilt"] = {
323402,
},
["Important Message"] = {
323404,
},
["Shattering Sinstone"] = {
323405,
},
["Jagged Gash"] = {
323406,
},
["Step: Start Refreshments (JDA)"] = {
323417,
},
["Lesser Mark of the Crusade"] = {
323421,
},
["Mark of the Crusade"] = {
323422,
334208,
},
["Greater Mark of the Crusade"] = {
323423,
},
["Let's Go Fly a Parasol"] = {
323424,
},
["Slime Landing"] = {
323426,
},
["Bastion Dissolve In"] = {
323429,
325635,
},
["End Location"] = {
323430,
},
["Eat World"] = {
323433,
323873,
},
["Exit Vignette"] = {
323439,
},
["Vignette Area Trigger"] = {
323440,
},
["Hidden Pride Debuff"] = {
323441,
},
["Reldorn's Glamour"] = {
323447,
323448,
},
["Handmade Parasol (Permanent) [DNT]"] = {
323449,
},
["Channel Counter"] = {
323451,
323452,
323512,
323513,
345159,
345160,
},
["[DNT] Moonberry Dye"] = {
323453,
},
["Visual [DNT]"] = {
323454,
324282,
396939,
404787,
405163,
405889,
406715,
409193,
409393,
409731,
409737,
409753,
409781,
409823,
409827,
410302,
410304,
410348,
410350,
411619,
411951,
411953,
412404,
412511,
413952,
416239,
422249,
422640,
433864,
433868,
454499,
463995,
464229,
470568,
471868,
472381,
472623,
474706,
474708,
1219669,
1223043,
1224016,
1224529,
1224530,
1224549,
1224648,
1226644,
1227354,
1227364,
1227374,
1231321,
1231647,
1232744,
1235124,
1243647,
1256886,
1257050,
1263162,
1265049,
1270642,
1270854,
1270878,
1270891,
1270892,
1285021,
1285023,
1287952,
},
["Infused"] = {
323463,
332535,
373805,
376128,
},
["Holding Chalice [DNT]"] = {
323465,
},
["Dredger Fall"] = {
323467,
},
["[DNT] Anima Impact"] = {
323469,
},
["Throw Cleaver"] = {
323471,
323489,
323496,
327389,
},
["Summon General Draven"] = {
323475,
},
["Ritual of Defiance"] = {
323479,
},
["Toss"] = {
323483,
},
["Rescue!"] = {
323484,
323487,
},
["I'm Busy [DNT]"] = {
323490,
},
["Kyrian Bombardment"] = {
323493,
323494,
323519,
334908,
334910,
353231,
},
["Anima Bomb Mythic Effect"] = {
323495,
},
["[DNT] Fake Combat"] = {
323522,
323532,
1263298,
1318896,
},
["[DNT] Fake Attack"] = {
323525,
323530,
323533,
323534,
1263299,
1263300,
},
["Step: Start Closing Ceremony (JDA)"] = {
323527,
},
["Enter Torghast"] = {
323528,
328145,
328160,
334551,
338288,
339269,
339304,
342935,
344389,
344642,
},
["Step: Start Tribute (JDA)"] = {
323529,
323776,
},
["Party Herald"] = {
323535,
},
["[DNT] Channel Anima (Ritual Crystals)"] = {
323539,
},
["Faerie's Whisper"] = {
323541,
},
["Oozing"] = {
323542,
},
["Ravenous Frenzy"] = {
337045,
},
["Stoneborn Brute Statue"] = {
323550,
},
["Credit - Sinstone A Examined [DNT]"] = {
323555,
},
["Throw Gelatin"] = {
323563,
327880,
},
["Messy"] = {
323565,
323571,
327339,
327446,
},
["Purple Spray"] = {
323566,
1216110,
},
["Green Spray"] = {
323568,
1216108,
},
["Rolling Plague"] = {
328031,
330098,
331922,
},
["Bloodied Charge"] = {
323575,
328032,
},
["The Court Scene"] = {
323577,
323578,
323579,
342829,
},
["Free Hands [DNT]"] = {
323580,
},
["Nathrian Mirror"] = {
323581,
323582,
345767,
},
["Dessert Destruction [DNT]"] = {
323584,
},
["Necropolis Portal"] = {
338899,
338900,
},
["Checking"] = {
323586,
384104,
388416,
416077,
437024,
},
["Blessing of Eyes"] = {
323591,
},
["Holding Cake [DNT]"] = {
323595,
344322,
},
["Spectral Procession"] = {
323597,
323743,
},
["Honey Hop Ambrosia"] = {
323603,
},
["Honey Hop"] = {
323604,
},
["Haunting Fixation"] = {
323605,
323656,
},
["Dark Devastation"] = {
324170,
1304925,
1304929,
1304930,
1304947,
1316062,
},
["Soul Treads"] = {
323612,
},
["Unwavering Sacrifice"] = {
323610,
},
["Sin Load"] = {
323611,
},
["Overflowing Sin"] = {
323613,
323635,
},
["Garden Pod Growing Pulse"] = {
323616,
},
["Infuse Spirit"] = {
347873,
347875,
347876,
347877,
347878,
347879,
347880,
347881,
347882,
347883,
347884,
347885,
},
["Picking Pocket"] = {
323622,
323691,
323698,
},
["Ardenweald Garden Uncommon"] = {
323628,
},
["Ardenweald Garden Rare"] = {
323630,
},
["[DNT] Consume Souls"] = {
323631,
},
["Ardenweald Garden Epic"] = {
323632,
},
["[DNT] Eating Souls"] = {
323633,
333869,
},
["The Hunt"] = {
337431,
345396,
345422,
348302,
362221,
370973,
1227669,
1227809,
1227811,
1227838,
1227847,
1237067,
1245835,
1252509,
1252535,
1301674,
1305801,
1305802,
1305805,
1305808,
},
["Maw-Touched Spittle"] = {
323643,
323644,
323645,
},
["Holding Mushroom 1 [DNT]"] = {
323653,
},
["Flagellation"] = {
337052,
349939,
},
["Gaseous Outburst"] = {
323661,
323664,
341695,
341696,
},
["Slaughter Poison"] = {
323658,
},
["Kyrian Spells"] = {
323663,
},
["Credit - Sinstone B Examined [DNT]"] = {
323671,
},
["Credit - Sinstone C Examined [DNT]"] = {
323672,
},
["Mindgames"] = {
337051,
},
["Ravaging Strikes"] = {
323675,
323676,
},
["Putrid Flesh"] = {
323680,
},
["Grasping Rift Creature Cosmetics"] = {
323686,
},
["Tainted Meat"] = {
323694,
},
["Communication Orb"] = {
323697,
},
["Giving Time Off"] = {
323699,
},
["Ping Self: Start Work (-Attribute) [DNT]"] = {
323700,
},
["Exanimation"] = {
323702,
323709,
},
["Tubbins's Tea (Permanent) [DNT]"] = {
323704,
},
["Necrotic Bulwark"] = {
323713,
349868,
},
["Kyrian Dive"] = {
323715,
323717,
332689,
332690,
332870,
332872,
},
["Trick Powder"] = {
323723,
},
["Temporal Leaves"] = {
323725,
},
["Moon Disguise"] = {
323729,
},
["Anim Replacement - Hover"] = {
323731,
},
["Mirror Teleport: Sinfall"] = {
323738,
},
["Ephemeral Visage"] = {
323741,
},
["Mirror Teleport: Forgotten Chamber"] = {
323742,
},
["Call to Bastion"] = {
323746,
323751,
},
["Stomp Flesh"] = {
323748,
},
["Vessle of Atonement"] = {
323749,
},
["Initial Spawns [DNT]"] = {
323756,
337266,
},
["Strategic Retreat"] = {
323757,
323758,
},
["Residual Flesh"] = {
323759,
},
["Eternal Skirmish"] = {
323879,
},
["Eternal Bounds"] = {
323923,
},
["Mirror Teleport: Ember Ward"] = {
323763,
},
["Convoke the Spirits"] = {
337433,
},
["Slaughter Ping"] = {
323765,
},
["Emeni's Challenge"] = {
323766,
},
["Kill Credit: Open Battered Chest"] = {
323774,
},
["Dominating Wrath"] = {
323778,
},
["Choking Gas Visuals"] = {
323784,
},
["Wild Nightbloom"] = {
323787,
},
["Manifestation of Envy"] = {
323788,
323789,
},
["Scene Script"] = {
323795,
},
["Combine Soul Dust"] = {
323796,
},
["Combine Sacred Shard"] = {
323797,
},
["Tap Ping"] = {
323803,
},
["Stand Var 0"] = {
323805,
},
["Edge Glow"] = {
323806,
328196,
},
["Piercing Blur"] = {
323810,
323821,
335915,
},
["Piercing Blur Cosmetic Shadowy Visual"] = {
323814,
},
["Forsworn Avenger"] = {
323816,
},
["Eternal Bulwark - Top"] = {
323820,
},
["Infused - TESTING VISUALS"] = {
323830,
},
["Damned Revival"] = {
323835,
323837,
},
["Open Misty Door"] = {
323839,
323844,
},
["Wicked Rush"] = {
323845,
323846,
323880,
},
["Neutralize Catalyst"] = {
323847,
},
["Vessel of Atonement"] = {
335365,
335368,
},
["Soul Cosmetics"] = {
323850,
},
["Pulse from Beyond"] = {
323852,
},
["Word of Nathria"] = {
323858,
323859,
},
["Virulent Burrow"] = {
323860,
},
["Marileth Plague Satchel"] = {
323870,
},
["Forge Aura"] = {
323868,
},
["Spotlight Cosmetic"] = {
323869,
},
["Play Scene (DNT)"] = {
323872,
324492,
344999,
346561,
346600,
406718,
456357,
},
["Credit - Ingredient A Mixed [DNT]"] = {
323874,
},
["Credit - Compelled Venthyr Resolved [DNT]"] = {
323875,
},
["Poisoning Bottle"] = {
323876,
},
["Envelopment of Mist"] = {
323881,
323888,
},
["Obliterate Soul"] = {
323890,
323994,
325114,
},
["Trim the Hedges"] = {
323883,
323886,
325465,
},
["Bwonsamdi's Major Mojo"] = {
323884,
},
["Credit - Poison Ready [DNT]"] = {
323887,
},
["Maw Soul"] = {
323906,
346798,
},
["Teleport: Seat of the Primus"] = {
323912,
324272,
338624,
345729,
},
["Stoneborn Holding Anima Canister"] = {
323922,
},
["Shadowhirl"] = {
323927,
323928,
324108,
348749,
},
["Teleport to Ardenweald Garden"] = {
323933,
324002,
},
["Scavenge Weapon"] = {
323937,
323955,
},
["Quest Tracker Indigo"] = {
323939,
},
["Quest Tracker Calix"] = {
323942,
},
["Quest Tracker Sawn"] = {
323948,
},
["Quest Tracker Moriaz"] = {
323949,
},
["Unbinding"] = {
323953,
323993,
324053,
324056,
324060,
336250,
374541,
470895,
},
["Remove Head"] = {
323963,
344247,
344249,
345574,
345575,
345576,
},
["Paragon Despawn"] = {
323960,
},
["Resist Control"] = {
323966,
},
["Break Control"] = {
323968,
},
["Home of Death"] = {
323970,
},
["Revive Here"] = {
323974,
},
["[DNT] Kill Credit: Colossus"] = {
323975,
},
["[DNT] Kill Credit: Goliath 02"] = {
323976,
},
["In Between Tunnel/Weather"] = {
323977,
343644,
},
["[DNT] Kill Credit: Goliath 01"] = {
323979,
},
["Vital Connection"] = {
323981,
323983,
323984,
},
["[DNT] Cancel Barrel Aura"] = {
323985,
},
["Invigorating Stream"] = {
323987,
325025,
},
["Fraught Presence"] = {
323989,
323990,
},
["Empowered Tiger Lightning"] = {
323999,
},
["Clue Giver"] = {
324005,
},
["Dealer G'exa - Player Tester"] = {
324006,
324007,
},
["Rend Souls"] = {
324012,
336749,
1259682,
1259683,
1259684,
},
["Ping: Combat Stage Started (JDA)"] = {
324013,
},
["Ping: Entertainment Stage Started (JDA)"] = {
324014,
},
["Necrosphere"] = {
324018,
324032,
},
["Crushing Landing"] = {
324019,
},
["No Combat Credit [DNT]"] = {
324020,
362698,
},
["Darkmoon Card of Voracity"] = {
324035,
},
["Darkmoon Card of Repose"] = {
324036,
},
["Darkmoon Card of Putrescence"] = {
324037,
},
["Darkmoon Card of the Indomitable"] = {
324039,
},
["Splash of Team Spirit"] = {
324040,
},
["AI Cast - Ingredient Mixed [DNT]"] = {
324055,
},
["Hurl Bonebreaker"] = {
324061,
},
["Disarm Weapon"] = {
324067,
},
["Serrated Bone Spike"] = {
324073,
324074,
325333,
328547,
328548,
328549,
335940,
341277,
343217,
385424,
394036,
394038,
455366,
},
["For Honor World Quest Driver"] = {
324075,
},
["Kill Credit: For Honor"] = {
324077,
324078,
},
["Summon Vol'jin (DNT)"] = {
324080,
324081,
},
["Shining Radiance"] = {
324092,
325747,
325752,
327107,
337778,
372986,
},
["Desolate Armor Kit"] = {
324087,
},
["Z'rali's Essence"] = {
324089,
},
["Transcend the Flesh"] = {
324091,
},
["Clue 01  (DNT)"] = {
324093,
},
["Clue 02  (DNT)"] = {
324095,
},
["Free For All"] = {
324099,
},
["Teleport: Toxxulanar"] = {
324100,
},
["[DNT] Greeter Image Spawn"] = {
324101,
},
["[DNT] Armor Rack Credit"] = {
324107,
},
["Broker Crate Activate"] = {
324111,
},
["Throw Rubbish"] = {
324115,
},
["[DNT] Spawn Slime"] = {
324116,
324120,
},
["Interact Cover Spell"] = {
324117,
324124,
324302,
330056,
330058,
},
["Conjure Keepsake Chest"] = {
324130,
},
["[DNT] Spawn Caster"] = {
324133,
324134,
},
["[DNT] Spawn Melee"] = {
324135,
324136,
324137,
},
["[DNT] Summon Kleia"] = {
324138,
325731,
326904,
331177,
331792,
331793,
},
["[DNT] Spawn Void Lord"] = {
324139,
324140,
},
["Conqueror's Banner"] = {
335931,
},
["[DNT] Ping Kleia 02"] = {
324144,
},
["Dark Stride"] = {
324146,
324148,
324154,
},
["Flayed Shot"] = {
337046,
},
["[DNT] Spawn Voidcaller"] = {
324151,
324152,
},
["Chiseling"] = {
324155,
324157,
338716,
},
["Vortex State"] = {
324158,
},
["Carrying Animacone"] = {
324159,
},
["Resolved Trauma"] = {
324161,
},
["[DNT]UseStanding: Fungus"] = {
324162,
},
["AI Cast - Propose Toast [DNT]"] = {
324166,
},
["Draining Anima"] = {
324167,
},
["Toss Animacone"] = {
324168,
},
["Kill Credit: Seed Hunting"] = {
324169,
},
["[DNT] Bench Kicker"] = {
324173,
324174,
},
["Wicked Rush Missile"] = {
324175,
324176,
324177,
},
["Push Fungus Wheelbarrow"] = {
324178,
},
["Bog Beast"] = {
324187,
},
["Summon Paragon of Purity"] = {
324188,
},
["Purifying Grace"] = {
324189,
324191,
},
["Summon Ashamane (DNT)"] = {
324192,
},
["Summon Ashamane  (DNT)"] = {
324193,
},
["Missive of Versatility"] = {
324195,
},
["Missive of Mastery"] = {
324196,
},
["Missive of Critical Strike"] = {
324197,
},
["Missive of Haste"] = {
324198,
},
["Ashamane's Stealth"] = {
324203,
324207,
},
["Shadowhunter Charge"] = {
324204,
},
["Vol'jin's Charge"] = {
324208,
},
["Gaseous Collapse"] = {
324217,
324218,
},
["Port to Broker Scouting Loc"] = {
324214,
324219,
334210,
},
["Ashamane's Stealth (DNT)"] = {
324215,
},
["Deathborne"] = {
335936,
},
["Lurking Respite"] = {
324222,
324238,
324241,
324245,
324257,
324264,
},
["Kyrian Ritual"] = {
324223,
},
["Death Form"] = {
324227,
324233,
},
["Sawing Blade"] = {
324230,
324232,
},
["Catacombs Dungeon Venthyr Dissolve Out"] = {
324234,
},
["General Kaal Cover Retreat"] = {
324244,
},
["Reconstructive Werk"] = {
324246,
},
["Sinful Revelation - Passive (DNT)"] = {
324250,
},
["Summon Hir'eek (DNT)"] = {
324255,
324261,
},
["Summon Shadra (DNT)"] = {
324267,
324268,
},
["[DNT] Crown and Seed Cosmetic"] = {
324275,
},
["[DNT] Vyraz Spawns Ping"] = {
324276,
},
["[DNT] Marileth Ping"] = {
324279,
},
["Containment Cell"] = {
324281,
345763,
345764,
345765,
348031,
348032,
},
["Carry Banner"] = {
324286,
},
["Deity Constellation"] = {
324287,
324337,
324339,
324340,
342065,
345609,
},
["Vine Lance"] = {
324336,
324341,
},
["Shadowy Visage"] = {
324291,
},
["Soulforging"] = {
324292,
357623,
},
["Show Attributes Sidebar [DNT]"] = {
324294,
},
["Ambush Test"] = {
324296,
324299,
},
["Slime Shield Energy Bar"] = {
324300,
},
["Ritual Tome"] = {
324303,
},
["Slime Energy Bar"] = {
324304,
},
["Overcharge Anima"] = {
324317,
},
["[DNT] Heirmir Ping"] = {
324313,
},
["Renegade Staff"] = {
324316,
},
["Ember Court: Owner Aura (Periodic) [DNT]"] = {
324318,
},
["Kill Credit [DNT]"] = {
334029,
334395,
338355,
338725,
338830,
339138,
347099,
350409,
350779,
350820,
351647,
351751,
351802,
351803,
351804,
351817,
352004,
370755,
371658,
374404,
377916,
382198,
382881,
384199,
385430,
385437,
385439,
385445,
385447,
385526,
387530,
388494,
390390,
398169,
398554,
398972,
400118,
400167,
400170,
400178,
400194,
400257,
400551,
400552,
400553,
400558,
401499,
404253,
406567,
406930,
407455,
407588,
407634,
408312,
410767,
413055,
414037,
414292,
416079,
416838,
417024,
418169,
418195,
418494,
418495,
418496,
418761,
419122,
419142,
420506,
421995,
423446,
423528,
424480,
424485,
424486,
427131,
430943,
431069,
432413,
433278,
434280,
435418,
435419,
435430,
435431,
435432,
435462,
435495,
436183,
438858,
439423,
440304,
441401,
441847,
441862,
441873,
442724,
442738,
446263,
446366,
446375,
447095,
448214,
450161,
450398,
450655,
450656,
450657,
451534,
451544,
451545,
451566,
458398,
458435,
459046,
459758,
460632,
461271,
461620,
461899,
462380,
462484,
462485,
462652,
463141,
464049,
464050,
464051,
464052,
464153,
464154,
464155,
464156,
464715,
464831,
466704,
466887,
470957,
471879,
474371,
1214868,
1215151,
1215723,
1215772,
1215939,
1215954,
1215976,
1216117,
1216184,
1216452,
1216707,
1217118,
1218449,
1218455,
1218460,
1219200,
1219300,
1222962,
1222971,
1224017,
1224440,
1224910,
1225153,
1225376,
1225538,
1226519,
1226762,
1226764,
1226765,
1227003,
1227326,
1227504,
1227506,
1227522,
1228517,
1231451,
1231474,
1235607,
1236529,
1236885,
1237582,
1237912,
1237994,
1238081,
1238313,
1238688,
1244236,
1244338,
1248961,
1248968,
1251768,
1252422,
1254243,
1254327,
1256258,
1260491,
1276486,
1277010,
1278048,
1279527,
1279781,
1282460,
1282476,
1284743,
1284744,
1284745,
1284746,
1284747,
1284748,
1286181,
1286866,
1288138,
1288353,
1288445,
1288448,
1288468,
1296493,
1296494,
1319904,
},
["Mask of Bwonsamdi"] = {
324322,
324324,
},
["Tongue Tied"] = {
324325,
324338,
324379,
},
["Improved Curse of Doom"] = {
324326,
},
["Skirmish"] = {
324327,
328198,
334325,
},
["Maw Bestiary Test"] = {
324328,
},
["Force Cast: Play Socialize Anims [DNT]"] = {
324342,
},
["[DNT] Combat Blocker"] = {
324344,
},
["[DNT] Swirl Cosmetic"] = {
324347,
},
["Twilight Respite"] = {
324355,
},
["Coax"] = {
324359,
324364,
},
["Twilight Pursuit"] = {
324367,
},
["Attenuated Barrage"] = {
324368,
324369,
},
["Coil of Rope"] = {
324371,
406461,
},
["Chill Scythe"] = {
324381,
},
["Frigid Spikes"] = {
324387,
},
["Grave Spikes"] = {
324390,
},
["Rapier Equipped"] = {
324404,
},
["Sabre Slash"] = {
324405,
324406,
},
["[DNT] Eat Me"] = {
324410,
},
["Draining Essence (DNT)"] = {
324411,
335387,
335391,
},
["Eat Pod"] = {
324413,
},
["[DNT] Ping Alexandros and Xandria to Chat about Bastion"] = {
324415,
},
["Summon Mephitic Goo"] = {
324416,
},
["Vol'jin's Anima"] = {
324419,
},
["Dire Blitz Missile"] = {
324421,
324423,
},
["TO: Group 1"] = {
324422,
},
["TO: Starting Location"] = {
324426,
340135,
340136,
340137,
340138,
},
["Gauntlet Controller Aura"] = {
324430,
},
["End Touched"] = {
324433,
337930,
},
["Flag Quest: WQ13a (Theotar) [DNT]"] = {
324434,
},
["Flag Quest: WQ13b (Vulca) [DNT]"] = {
324435,
},
["Flag Quest: WQ13c (Gubbins and Tubbins) [DNT]"] = {
324436,
},
["Flag Quest: WQ13d (Lost Sybille) [DNT]"] = {
324437,
},
["[DNT] Test Sound Anima Bastion Channel Beam"] = {
324446,
},
["Slashing Rend"] = {
324447,
},
["Desolate Leather Barding"] = {
324456,
},
["Call to Zolramus"] = {
324455,
325850,
},
["Living Slime Summon"] = {
324460,
},
["[DNT] Sha'lor Gormling Reactions"] = {
324461,
324462,
},
["[DNT] Cancel Sha'lor Gormling Reactions"] = {
324468,
},
["TO: Dead End 1"] = {
324472,
},
["Precast"] = {
324474,
326029,
},
["Anima Fountain"] = {
324475,
327472,
327473,
327482,
327485,
327493,
328467,
328470,
328471,
338007,
338009,
338012,
},
["TO: Group 2"] = {
324476,
},
["[DNT] Test Sound Anima Bastion Channel Omni"] = {
324486,
},
["TO: Dead End 2"] = {
324487,
},
["TO: Group 3"] = {
324489,
},
["Ping Summons [DNT]"] = {
324495,
},
["Start General Kaal In Combat"] = {
324496,
},
["TO: Dead End 3"] = {
324502,
},
["Slime Wave"] = {
324506,
324511,
324513,
324740,
326243,
332865,
333420,
333421,
333422,
448506,
448570,
453036,
453037,
453068,
},
["[DNT] Summon: Famu the Infinite"] = {
324507,
324508,
},
["Living Shadows Tea"] = {
324521,
},
["Plaguestomp"] = {
324527,
331236,
333424,
333425,
333426,
446477,
},
["TO: Group 4"] = {
324530,
},
["[DNT] Brazier Visual 01"] = {
324531,
},
["TO: Group 5"] = {
324532,
},
["[DNT] Brazier Visual 02"] = {
324533,
},
["Death Elemental Cosmetics"] = {
324534,
},
["Party Foul"] = {
324535,
346526,
346527,
346584,
346802,
},
["Glimmerfles on Strings"] = {
324537,
324551,
330812,
359105,
},
["TO: Dead End 4"] = {
324538,
},
["In Gauntlet"] = {
324539,
},
["[DNT] Beam"] = {
324543,
},
["Interact (Fade to Black and Summon) [DNT]"] = {
324544,
324570,
324580,
324585,
333407,
},
["Cancel Glimmerflies"] = {
324546,
},
["Searching Area"] = {
324548,
324633,
},
["Summon Lost Sybille [DNT]"] = {
324550,
},
["TO: Dead End 5"] = {
324552,
},
["TO: End"] = {
324553,
},
["Reverse Cast: Lost Sybille Ride [DNT]"] = {
324555,
},
["Credit - Dredger 1 (Cob)  Questioned Credit  [DNT]"] = {
324556,
},
["Credit - Dredger 2 (Dob)  Questioned Credit  [DNT]"] = {
324560,
},
["Credit - Dredger 3 (Slob)  Questioned Credit  [DNT]"] = {
324561,
},
["Cascading Anima"] = {
324563,
324564,
324565,
324566,
324643,
324646,
324647,
324648,
},
["Summon Theotar [DNT]"] = {
324571,
},
["Reverse Cast: Theotar Ride [DNT]"] = {
324572,
},
["Reverse Cast: Vulca Ride [DNT]"] = {
324577,
},
["Beginner's Spell"] = {
324578,
},
["Reverse Cast: Tubbins Ride [DNT]"] = {
324583,
},
["Gauntlet Targeting Check"] = {
324588,
},
["Conversation - Dungeon Intro Start"] = {
324590,
},
["Dusting Off Lucky Teapot"] = {
324591,
},
["AICast: Find Teapot [DNT]"] = {
324592,
},
["To Oribos"] = {
324594,
351237,
},
["Holding Chisel + Gem Work (Sitting)"] = {
324597,
},
["Ash State"] = {
324598,
},
["Drinking Tea With Parasol (Sitting) [DNT]"] = {
324602,
},
["Ashen Winds"] = {
324603,
},
["Drinking Two Teas (Sitting) [DNT]"] = {
324606,
},
["Smoldering Ward"] = {
324607,
},
["Plant Soul Seed"] = {
324625,
},
["Releasing Restored Spirit"] = {
324626,
},
["Check: Skip to Start 2 Location [DNT]"] = {
324628,
347702,
},
["[DNT] Kill Credit: Activate Extractor"] = {
324630,
},
["Invigorating Call"] = {
324634,
324636,
324638,
},
["Compelled to Serve"] = {
324639,
},
["Dislodging Parasol"] = {
324640,
},
["AICast: Find Parasol [DNT]"] = {
324641,
},
["Has Tools [DNT]"] = {
324642,
},
["[DNT] Expel Anima"] = {
324644,
},
["[DNT] Broker Chain on Cage"] = {
324645,
},
["Raise Parasol"] = {
324651,
},
["Summon Paragon of Humility"] = {
324653,
},
["[DNT] Kneel Stun"] = {
324655,
},
["[DNT] Ruiner Smash"] = {
324658,
},
["[DNT] Combat Tracker"] = {
324668,
376809,
},
["Archonic Blast"] = {
324670,
324671,
324705,
},
["Exit Scenario"] = {
324672,
},
["Ping Ghost"] = {
324673,
},
["Parasol - Venthyr Male [DNT]"] = {
324676,
},
["Summon: Venthyr Loc 1 [DNT]"] = {
324677,
},
["Summon: Venthyr Loc 2 [DNT]"] = {
324678,
},
["Force Cast: Ambushers [DNT]"] = {
324679,
324828,
},
["Carry Animacone"] = {
324681,
},
["Lust for Seeds"] = {
324684,
},
["Summon Animacone"] = {
324685,
},
["Ping Stoneborn"] = {
324686,
},
["Deathgate"] = {
324690,
324702,
324729,
326960,
334944,
},
["Torrent of Ash"] = {
324691,
324692,
358625,
},
["Anima Band Test"] = {
324700,
},
["Essence of Zrali Dissolve In"] = {
324703,
},
["Cell Door"] = {
324704,
324769,
324820,
325354,
328353,
328369,
329469,
},
["Zrali Cosmetic Dissolve"] = {
324707,
},
["Hold Tea - Venthyr [DNT]"] = {
324710,
325899,
},
["AICast: Find Toolkit [DNT]"] = {
324715,
},
["Inspecting Glazier Tools"] = {
324716,
},
["Soul Remnant's Blessing"] = {
324717,
},
["Soul Saver Proc"] = {
324720,
},
["Open Gate"] = {
324721,
},
["Shard Shred"] = {
324722,
},
["Clue Revealer"] = {
324723,
331482,
331517,
},
["Unholy Nova"] = {
337069,
},
["Unyielding"] = {
324725,
324734,
457529,
},
["Ardenweald - Garden - Tutorial - Abandon"] = {
324726,
},
["Clue Base"] = {
324727,
},
["Defender's Aura"] = {
324736,
},
["Summon Steward"] = {
324739,
328519,
329312,
332574,
341232,
341233,
341297,
341299,
},
["Archon Teleport"] = {
324741,
},
["Enrage Trigger"] = {
324742,
},
["Deliver Phial"] = {
324743,
324792,
325806,
325809,
325838,
325841,
},
["Dark Shadows"] = {
324745,
},
["Celestial Guidance - Proc (DNT)"] = {
324747,
},
["Carry Tray [DNT]"] = {
324749,
},
["Summon Bonedog"] = {
324751,
324752,
},
["Simple-Minded"] = {
324754,
},
["Treasure Chest"] = {
324756,
},
["Cleaving Strike"] = {
324758,
325163,
},
["Transfer Anima"] = {
324759,
324760,
350762,
},
["Manifestation of Greed"] = {
324761,
324763,
},
["Duskwood Field Report"] = {
324764,
},
["Redridge Field Report"] = {
324765,
},
["Elwynn Field Report"] = {
324766,
},
["Transform to Acorn"] = {
324767,
344527,
358856,
},
["Fungal Beacon"] = {
324770,
},
["Drop Treasure Chest"] = {
324771,
324774,
},
["Burdened by the Light"] = {
324775,
},
["Bramblethorn Coat"] = {
324776,
},
["Bolstered by Shadows"] = {
324777,
},
["Boar Eating"] = {
324778,
},
["Ardenweald - Garden - Tutorial - Phase 3 abandon"] = {
324780,
},
["Carry Pod"] = {
324782,
},
["Ardenweald - Garden - Tutorial - Phase 4 abandon"] = {
324783,
},
["Ardenweald - Garden - Tutorial - Phase 5 abandon"] = {
324784,
},
["Inspirational Speech"] = {
324785,
351979,
},
["Bash Brothers"] = {
324790,
324794,
351989,
351991,
},
["Carry Bottle [DNT]"] = {
324791,
},
["Match Target's Facing [DNT]"] = {
324793,
337591,
337596,
},
["Slime Blast"] = {
324795,
408719,
412483,
412485,
412549,
},
["Goo Gun"] = {
324796,
},
["Necrotic Syphon"] = {
324797,
},
["Time Lost [DNT]"] = {
324801,
},
["Tracking Spell [DNT]"] = {
324802,
324805,
325008,
325102,
342493,
342530,
342653,
},
["Vendor Access [DNT]"] = {
324803,
},
["Unburdening Ritual"] = {
324804,
},
["Mission Access [DNT]"] = {
324806,
},
["Dismiss [DNT]"] = {
324807,
325422,
358931,
},
["Status: 0% Time [DNT]"] = {
324808,
},
["Status: 25% Time [DNT]"] = {
324809,
},
["Status: 50% Time [DNT]"] = {
324810,
},
["Status: 75% Time [DNT]"] = {
324811,
},
["[DNT] Ping Kyrian to follow Alexandros"] = {
324815,
},
["Punch Repeatedly [DNT]"] = {
324817,
351990,
},
["Cancel: Punch Repeatedly [DNT]"] = {
324818,
},
["Jiggling the Lock"] = {
324819,
},
["Aspirant's Arrow"] = {
324821,
326099,
},
["Aspirant's Bow"] = {
324822,
},
["[DNT] Flag: Bridge Crossed"] = {
324823,
},
["[DNT] Summon Darion"] = {
324826,
324827,
325479,
327516,
333606,
333657,
},
["Summon: Ghoul Loc 1 [DNT]"] = {
324829,
},
["Summon: Ghoul Loc 2 [DNT]"] = {
324830,
},
["Deformed by the Light"] = {
324832,
},
["Bone Walk"] = {
324833,
},
["Corruption - Deadly Momentum 2"] = {
324837,
},
["[DNT] Ping Xandria and Draka to Chat"] = {
324838,
},
["Corruption - Deadly Momentum 3"] = {
324839,
},
["[DNT] Body Backpack"] = {
324843,
},
["Monsterous Splat"] = {
324844,
},
["Corruption - Echoing Void 3"] = {
324845,
},
["Corruption - Echoing Void 2"] = {
324848,
},
["Corruption - Echoing Void 1"] = {
324850,
},
["Corruption - Expedient 3"] = {
324851,
},
["Corruption - Expedient 2"] = {
324852,
},
["Corruption - Expedient 1"] = {
324853,
},
["Corruption - Strikethrough 3"] = {
324854,
},
["Vulnerable Soul"] = {
324855,
324971,
},
["Corruption - Strikethrough 2"] = {
324856,
},
["Corruption - Strikethrough 1"] = {
324857,
},
["Corruption - Masterful 3"] = {
324858,
},
["Corruption - Masterful 2"] = {
324860,
},
["Corruption - Masterful 1"] = {
324861,
},
["Corruption - Versatile 1"] = {
324862,
},
["Future Sight"] = {
324863,
347818,
347820,
},
["Corruption - Versatile 2"] = {
324864,
},
["Corruption - Versatile 3"] = {
324865,
},
["Corruption - Severe 1"] = {
324866,
},
["Corruption - Severe 2"] = {
324868,
},
["Corruption - Severe 3"] = {
324870,
},
["Anima Containment"] = {
324871,
},
["Corruption - Avoidant 3"] = {
324874,
},
["Corruption - Avoidant 2"] = {
324875,
},
["Corruption - Siphoner 1"] = {
324877,
},
["Remove Stack"] = {
324878,
398387,
},
["Corruption - Siphoner 2"] = {
324879,
},
["Corruption - Siphoner 3"] = {
324880,
},
["Corruption - Glimpse of Clarity"] = {
324881,
},
["Corruption - Void Ritual 1"] = {
324882,
},
["Corruption - Void Ritual 2"] = {
324884,
},
["Corruption - Void Ritual 3"] = {
324885,
},
["Corruption - Twisted Appendage 1"] = {
324886,
},
["Corruption - Twisted Appendage 2"] = {
324887,
},
["Corruption - Twisted Appendage 3"] = {
324888,
},
["Corruption - Infinite Stars 1"] = {
324889,
},
["Corruption - Infinite Stars 2"] = {
324890,
},
["Corruption - Infinite Stars 3"] = {
324891,
},
["Corruption - Surging Vitality 1"] = {
324892,
},
["Corruption - Surging Vitality 2"] = {
324893,
},
["Corruption - Surging Vitality 3"] = {
324894,
},
["Corruption - Avoidant 1"] = {
324895,
},
["Corruption - Racing Pulse 1"] = {
324896,
},
["Corruption - Racing Pulse 2"] = {
324897,
},
["Corruption - Racing Pulse 3"] = {
324898,
},
["Corruption - Honed Mind 1"] = {
324899,
},
["Corruption - Honed Mind 2"] = {
324900,
},
["Corruption - Honed Mind 3"] = {
324901,
},
["Corruption - Gushing Wound"] = {
324902,
},
["Corruption - Ineffable Truth 1"] = {
324903,
},
["Corruption - Ineffable Truth 2"] = {
324904,
},
["Corruption - Twilight Devastation 1"] = {
324905,
},
["Corruption - Twilight Devastation 2"] = {
324906,
},
["Corruption - Twilight Devastation 3"] = {
324907,
},
["Stampeding Charge"] = {
324908,
324910,
324911,
331909,
332798,
386656,
386657,
386658,
400428,
419409,
419410,
419411,
419412,
420935,
420938,
448942,
448944,
448946,
448949,
1321951,
1321956,
1321962,
},
["Furious Thrashing"] = {
324909,
324922,
337683,
340818,
340819,
},
["Send Event - Ta'eran"] = {
324916,
},
["Glob Toss"] = {
324920,
},
["Bramble Burst"] = {
324923,
341895,
426587,
1234743,
},
["[DNT] Summon Spell Focus"] = {
324925,
324942,
},
["Play RTC: Soulbind with Mikanikos"] = {
324927,
},
["Lysonia's Will"] = {
324929,
},
["Carry Raw Materials"] = {
324930,
},
["Start Private Conversation"] = {
324931,
324934,
324935,
324936,
324938,
324939,
324940,
324941,
324943,
324944,
324945,
324949,
324950,
324951,
324952,
324953,
327165,
348184,
348185,
348188,
},
["[DNT] Kill Credit: Raw Materials"] = {
324932,
},
["[DNT] Cancel Carry Aura"] = {
324933,
},
["Dusting"] = {
324937,
},
["[DNT] Summon Alluvium"] = {
324947,
},
["Mining Maldraxxi Bone Marrow"] = {
324948,
},
["Breakable BarSweepStand"] = {
324954,
},
["Reflect"] = {
324955,
324956,
324959,
324960,
324963,
324964,
},
["[DNT] Sika Read Scroll"] = {
324957,
},
["[DNT] Mod Phase Shift : Cave Forge with Heirmir"] = {
324958,
},
["[DNT] Sophone Holds the Flame"] = {
324961,
},
["[DNT] Kill Credit: Creatures"] = {
324965,
324967,
324969,
},
["The Banner of the Primus"] = {
324966,
324968,
324970,
},
["Shadowclone"] = {
324979,
325444,
325928,
326199,
326698,
331820,
332281,
347280,
},
["Search for Catalyst"] = {
324981,
324985,
},
["Mistveil Bite"] = {
324986,
324987,
},
["Called Shot: Head"] = {
324992,
325033,
},
["Called Shot: Arm"] = {
324993,
325034,
},
["Called Shot: Leg"] = {
324994,
325036,
},
["Torghast"] = {
324995,
324996,
324999,
325007,
325044,
325045,
325047,
325049,
325050,
325051,
325053,
325054,
325055,
325623,
325625,
},
["Blades of Many Eyes"] = {
325001,
325002,
},
["Drinking Tea (Sitting) [DNT]"] = {
325003,
450327,
},
["Depleted Essence"] = {
325011,
},
["Time to Reflect"] = {
325012,
},
["Talent Access [DNT]"] = {
325014,
},
["Ardenweald - Garden - Tutorial - Phase 6 abandon"] = {
325017,
},
["Sitting [DNT]"] = {
325018,
},
["Shadowlands Mining"] = {
325019,
},
["Mistveil Tear"] = {
325021,
},
["Jagged Swipe"] = {
325022,
329321,
342250,
344993,
358224,
},
["Jaws of Stone"] = {
325024,
329324,
},
["State FX"] = {
325026,
},
["Death Chakram"] = {
335932,
},
["From Flesh"] = {
325029,
},
["Identifying Catalyst"] = {
325039,
},
["Selected Northrend"] = {
325042,
},
["Blade Volley"] = {
325058,
325074,
},
["Extract Sins"] = {
325063,
326542,
},
["Sins and Suffering"] = {
325064,
339615,
342288,
},
["Horn of the Wild Hunt"] = {
325268,
},
["Face Your Foes"] = {
372126,
372127,
},
["Summon Warlord Grimaxe (DNT)"] = {
325075,
325076,
},
["Rising Champion"] = {
325077,
334704,
},
["Fighting in the Ring"] = {
325078,
},
["Flag Flight Points"] = {
325083,
325086,
328167,
328194,
328200,
328202,
328207,
328223,
328226,
328227,
328238,
328246,
328247,
328249,
328255,
328267,
328356,
328358,
328359,
328361,
328364,
328366,
328371,
328373,
328375,
328376,
328379,
328381,
328384,
328385,
328386,
328387,
328388,
328419,
328420,
328426,
328428,
328449,
328455,
328459,
328460,
328469,
328478,
344387,
344390,
},
["Ping Guardians: Go Away [DNT]"] = {
325088,
},
["Maintain Summon: Chitchat [DNT]"] = {
325089,
},
["Summon Chitchat [DNT]"] = {
325090,
},
["Purified Chi"] = {
325092,
},
["Exit Bombing Run with Xandria"] = {
325096,
},
["Illusory Door Visual"] = {
325097,
},
["[DNT] Empower Pauldrons"] = {
325098,
},
["[DNT] Empower Pauldrons Visual"] = {
325100,
},
["Flattered"] = {
325101,
},
["Flattery Access [DNT]"] = {
325103,
},
["Give Compliment"] = {
325104,
},
["Venomblade Energy Bar"] = {
325105,
},
["[DNT] Gorger Stomp"] = {
325106,
},
["Summon Throg (DNT)"] = {
325107,
},
["Summon Throg - Combat Training (DNT)"] = {
325108,
},
["[DNT] Despawn Kleia"] = {
325110,
},
["Interact (Send Event) - Witherfall Ruins [DNT]"] = {
325111,
},
["Stolen Parasol"] = {
325112,
},
["[DNT] Abandon Quest"] = {
325113,
361681,
468976,
470481,
1223584,
1224559,
1224571,
1260509,
1260510,
},
["Anima Release"] = {
339073,
339100,
},
["Kill Credit: Find Parasol [DNT]"] = {
325120,
},
["[DNT] Ping: Crucible Complete"] = {
325123,
},
["AICast: Place Parasol [DNT]"] = {
325124,
},
["Horde Introduction (DNT)"] = {
325125,
},
["Staging Parasol Scene"] = {
325126,
},
["Summon Soul Eater"] = {
325127,
325176,
347222,
},
["Flattery"] = {
325129,
},
["Searching for Toolkit"] = {
325132,
},
["AICast: Loot Crate [DNT]"] = {
325134,
},
["Mission Disabled [DNT]"] = {
325138,
},
["Kyrian Remnants"] = {
325141,
325152,
},
["Talent Visual [DNT]"] = {
325144,
325146,
},
["Open Anima Container"] = {
325145,
},
["AICast: Place Toolkit [DNT]"] = {
325148,
},
["Planting Vulca's Toolkit"] = {
325149,
},
["Unraveled Parts"] = {
325151,
},
["Silk Shooter"] = {
325154,
325155,
325637,
},
["AICast: Loot Teapot [DNT]"] = {
325156,
},
["Collecting Dropped Teapot"] = {
325157,
},
["Contain Goliath"] = {
325158,
},
["Conscript Dredger"] = {
325160,
},
["AICast: Place Teapot [DNT]"] = {
325161,
},
["Planting Tubbins's Teapot"] = {
325162,
},
["[DNT] Anima Barrier - Parallel to Ground"] = {
325167,
},
["Teleport to Finale Scenario [DNT]"] = {
325168,
},
["Brood Assassin"] = {
325170,
332314,
},
["Valiant Shield"] = {
325171,
},
["Check: Skip to Start 3 Location [DNT]"] = {
325172,
},
["Check: Skip to Start 4 Location [DNT]"] = {
325173,
},
["Celestial Flames"] = {
325177,
1263353,
},
["[DNT] Dummy - Nothing Happens"] = {
325178,
351618,
},
["Animate Dreadbat"] = {
325179,
325185,
325187,
},
["Summon Grimaxe - Combat Training (DNT)"] = {
325180,
325181,
},
["Bruise"] = {
325182,
},
["Bruising Strike"] = {
325183,
},
["Loose Anima"] = {
325186,
341130,
341183,
341249,
344136,
344137,
344138,
},
["Discarded Shield"] = {
325189,
325191,
328050,
328051,
328397,
},
["Summon Broker"] = {
325192,
325193,
},
["Invoke Chi-Ji, the Red Crane"] = {
325211,
343818,
343821,
},
["Bark"] = {
325204,
},
["Screen Effect: Bright Light [DNT]"] = {
325206,
},
["Screen Effect: Dark Spot [DNT]"] = {
325207,
},
["Bonedust Brew"] = {
335937,
},
["Glyph of Destruction"] = {
325219,
},
["Chaotic Cypher"] = {
325220,
},
["Anima Injection"] = {
325223,
},
["Fan of Venomblades"] = {
325230,
},
["[DNT] Vision"] = {
325231,
358840,
},
["Doubleshot"] = {
325232,
},
["Tral'ruthen"] = {
325235,
},
["Breakable WAScrubbing 01 (Upper Only)"] = {
325237,
},
["Holding Gravestone"] = {
325239,
},
["Carry Crate Stack (2)"] = {
325242,
},
["Carry Crate Stack (3)"] = {
325244,
},
["Carrying Spore"] = {
325247,
},
["Shadowlands Prospecting"] = {
325248,
},
["Dig Impact"] = {
325250,
},
["Sin of Pride"] = {
325251,
},
["Beacon of Pride"] = {
325252,
},
["Ping Emeni Stitchyard"] = {
325253,
},
["Iron Spikes"] = {
325254,
325257,
325260,
325261,
325262,
351872,
},
["Master of Death"] = {
408375,
},
["Burning Lust"] = {
325263,
},
["Seize the Moment"] = {
394745,
},
["Let 'er Rip!"] = {
325266,
},
["Devoted Wrath"] = {
325272,
},
["Sedentary Might"] = {
325276,
},
["Slothful Celerity"] = {
325282,
},
["Construct Body: \"Chordy\""] = {
325284,
},
["Power Bar"] = {
325285,
},
["[DNT] Energize Missile"] = {
325286,
},
["Decimating Bolt"] = {
335942,
},
["[DNT] Ping: Jaina Found"] = {
325290,
},
["Fervent Devotion"] = {
325291,
},
["[DNT] Energize Medium"] = {
325292,
},
["[DNT] Event: DKs Advance to Calcis"] = {
325293,
},
["Kill Credit: Alexandros Area Secured"] = {
325295,
},
["Summon Warlord Breka (DNT)"] = {
325301,
325302,
},
["Maw Choice"] = {
325310,
},
["Activate Elite Rune"] = {
325313,
325317,
},
["Hasty Motion"] = {
325316,
},
["Sin of Envy"] = {
325320,
},
["[DNT] Scene - Kyrian Ambush"] = {
325323,
},
["9.0 Jewelcrafting - Gem Counter (DNT)"] = {
325328,
},
["9.0 Jewelcrafting - Cut Blue Gem (DNT)"] = {
325329,
},
["Fae Rings"] = {
325330,
},
["Close Anima Container"] = {
325332,
},
["Maldraxxus Dissolve In"] = {
325334,
},
["Straddling Jewel Doublet - Aura (DNT)"] = {
325335,
},
["Spawn Impact"] = {
325337,
1221950,
},
["Energize Medium"] = {
325339,
},
["Energize Missile"] = {
325340,
},
["Energize Force Cast"] = {
325342,
},
["[DNT] Heirmir Moves to Forge"] = {
325343,
},
["Torghast - Elite Rune Boss Aura"] = {
325344,
},
["Re-sizer Overcharged"] = {
325347,
325348,
},
["Hungering Envy"] = {
325349,
},
["Destructive Fragments"] = {
325350,
},
["Incantation"] = {
325352,
328776,
},
["Glyph of Destruction Bullet Immunity"] = {
325353,
},
["Mawsworn Lance"] = {
325355,
331241,
335027,
335064,
352195,
353406,
},
["[DNT] Placeholder RTC - Week 7"] = {
325358,
},
["Rite of Supremacy"] = {
325371,
325390,
325723,
325724,
325791,
327440,
},
["Re-sizer Blast"] = {
325364,
},
["Re-Sizer Blast (DNT)"] = {
325365,
},
["Combo Points"] = {
325367,
},
["Re-sizer Slaughter (DNT)"] = {
325368,
},
["Mograine Carry"] = {
325370,
326631,
},
["Energy Regeneration Rate"] = {
325372,
},
["[DNT] Test Sound Anima Bastion Forsworn Channel Beam"] = {
325375,
},
["Consume Combo Point"] = {
325376,
},
["[DNT] Placeholder RTC : Ossium Horror Spawn"] = {
325377,
333529,
347266,
},
["Restorative Grace"] = {
325378,
},
["Expose Desires"] = {
325379,
331911,
331968,
331969,
331970,
341621,
},
["Choice"] = {
325383,
325409,
325410,
422092,
422101,
428561,
442306,
449861,
463366,
1228224,
1267127,
1299491,
1299492,
},
["Covered in Spriggans"] = {
325388,
},
["Cancel 1 Stack Covered in Spriggans"] = {
325389,
},
["Extra Action Button"] = {
325391,
336664,
},
["No More Spriggans On Me"] = {
325392,
},
["Temp Objective Check (DNT)"] = {
325394,
},
["Weave Shadowclones"] = {
325396,
},
["Open Door + Reset All [DNT]"] = {
325398,
},
["Selected Outland"] = {
325400,
},
["Rough Landing (DNT)"] = {
325401,
},
["[DNT] Validated Conversation Begin"] = {
325402,
},
["[DNT] Calcis Teleport"] = {
325403,
325405,
325411,
325412,
},
["Charged Runeblade"] = {
325404,
335589,
352724,
},
["[DNT] Bootus Conversation"] = {
325414,
},
["Shadowlands Soul - Anim Replacements [DNT]"] = {
325416,
},
["Reabsorb Anima"] = {
325424,
325433,
344840,
},
["Summon Grimaxe"] = {
325428,
325429,
},
["Flight With Kynthia"] = {
325431,
},
["[DNT] Body Burst"] = {
325432,
},
["[DNT] In Range"] = {
325434,
},
["[DNT] Out of Range"] = {
325435,
334303,
},
["[DNT] Range Trigger"] = {
325436,
334304,
},
["Toss Treat"] = {
325438,
},
["[DNT] Summon Jaina"] = {
325439,
326478,
326479,
327512,
},
["Vanquishing Strike"] = {
325440,
},
["Spawn FX"] = {
325441,
327231,
328335,
328599,
336544,
336548,
336557,
339293,
},
["Vanquished"] = {
325442,
},
["Incubation Complete"] = {
325445,
},
["Initial Warrior"] = {
325446,
},
["[DNT] Goo Pool"] = {
325449,
},
["Construct Body: \"Roseboil\""] = {
325451,
},
["Construct Body: \"Marz\""] = {
325452,
},
["Construct Body: \"Flytrap\""] = {
325453,
},
["Construct Body: \"Atticus\""] = {
325454,
},
["Summon Hand of Courage"] = {
325455,
},
["Construct Body: \"Miru\""] = {
325458,
},
["Covered in Goo"] = {
325460,
},
["Teleport: Pridefall Hamlet"] = {
325462,
},
["Kyrian Clones"] = {
325463,
},
["Cosmetic - Kneel With Plate (Meats, Long Plate) (Dredger)"] = {
325466,
},
["Gorging"] = {
325470,
},
["[DNT] Riding Necropolis"] = {
325471,
},
["[DNT] Summon Thrall"] = {
325472,
326488,
326491,
327517,
},
["[DNT] Calcis Escort"] = {
325473,
},
["[DNT] Event: Calcis Ambush 01"] = {
325475,
},
["9.0 Jewelcrafting - Cut Green Gem (DNT)"] = {
325480,
},
["9.0 Jewelcrafting - Cut Orange Gem (DNT)"] = {
325481,
},
["9.0 Jewelcrafting - Cut Purple Gem (DNT)"] = {
325482,
},
["9.0 Jewelcrafting - Cut Red Gem (DNT)"] = {
325483,
},
["9.0 Jewelcrafting - Cut Yellow Gem (DNT)"] = {
325484,
},
["Summon: Devourer Mite"] = {
325488,
325603,
345885,
345951,
},
["[DNT] Summon DK 01"] = {
325489,
},
["[DNT] Summon DK 02"] = {
325490,
},
["Conversation - Blightbone Entrance"] = {
325491,
},
["[DNT] Summon DK 03"] = {
325493,
327564,
},
["[DNT] Summon DK 04"] = {
325494,
327566,
},
["[DNT] Summon DK 05"] = {
325495,
327567,
},
["Unleash Burdens"] = {
325504,
325516,
336572,
},
["[DNT] Extractor FX"] = {
325499,
},
["[DNT] Extractor FX 02"] = {
325500,
},
["TEST - Experience Bonus +5%"] = {
325505,
},
["Concussive Smash"] = {
325506,
341308,
341471,
341472,
427382,
474223,
},
["[DNT] Summon DK 06"] = {
325508,
327568,
},
["Halkias's Anima"] = {
325509,
},
["[DNT] Summon DK 07"] = {
325510,
327569,
},
["[DNT] Summon DK 08"] = {
325511,
},
["[DNT] Mikanikos Rune Display"] = {
325515,
},
["[DNT] Summon DK 09"] = {
325517,
},
["[DNT] Summon DK 10"] = {
325518,
},
["[DNT] Summon DK 11"] = {
325520,
},
["[DNT] Summon DK 12"] = {
325521,
},
["Deadly Thrust"] = {
325523,
},
["[DNT] Phase Exclusion"] = {
325525,
329824,
1327647,
},
["Plague Carrier"] = {
1313767,
},
["Joint Burden"] = {
325528,
},
["Selected Pandaria"] = {
325530,
},
["[DNT] Event: Calcis Ambush 02"] = {
325532,
},
["[PH] Extractor Shenanigans"] = {
325533,
325540,
},
["Selected Draenor"] = {
325534,
},
["Selected Cataclysm"] = {
325537,
},
["Selected Legion"] = {
325539,
},
["Anima Shroud"] = {
325541,
325542,
343948,
348736,
350924,
350926,
350932,
},
["Unleash Burden"] = {
327133,
},
["[DNT] Event: Calcis Ambush 03"] = {
325546,
},
["Venomblades"] = {
331742,
},
["Cytotoxic Slash"] = {
325552,
333434,
333437,
333438,
},
["See Summons [DNT]"] = {
325555,
},
["Phased [DNT]"] = {
325559,
342265,
},
["Don't See Summons [DNT]"] = {
325561,
},
["9.0 Carry Ballista Ammo"] = {
325562,
326019,
},
["Undying Will"] = {
325563,
325565,
325569,
325572,
326744,
},
["Interact  (Summon Saddle Ready Tauralus)"] = {
325573,
},
["Await the Queen's Blessing"] = {
325583,
},
["Receiving Blessing"] = {
325584,
},
["Blessed by the Winter Queen"] = {
325585,
},
["Summon: Dredger Threats"] = {
325588,
345906,
345954,
},
["Choppin'"] = {
325589,
},
["Fragments of Shadow"] = {
325593,
325611,
327125,
335307,
},
["Traverse to the Heart of the Forest"] = {
325602,
},
["Echoing Smash"] = {
325605,
325632,
},
["Traverse to Crumbled Ridge"] = {
325607,
},
["Extract Memory"] = {
325609,
},
["[DNT] Mirror Channel"] = {
325610,
325978,
},
["Traverse to Stillglade"] = {
325614,
345302,
},
["Traverse to the Banks of Life"] = {
325616,
},
["Traverse to Eventide Grove"] = {
325617,
},
["Traverse to Gormhive"] = {
325618,
},
["Traverse to Tirna Scithe"] = {
325619,
},
["Traverse to Elder Stand"] = {
325620,
},
["Traverse to Forest's Edge"] = {
325621,
},
["[DNT] Ping: DKs Run"] = {
325622,
},
["Cypher of Relocation"] = {
325848,
334775,
},
["Traverse to the Unknown"] = {
325626,
325627,
325628,
325629,
325657,
325658,
325660,
325663,
336475,
336480,
343559,
343573,
},
["[DNT] Lysonia Transform"] = {
325630,
332728,
},
["Ping Dead Kyrian"] = {
325633,
344151,
},
["Crystal FX"] = {
325638,
},
["Within the Ring"] = {
325641,
325668,
325669,
325670,
325671,
325672,
325674,
325675,
325676,
325677,
325678,
325679,
325680,
325681,
325682,
325683,
325685,
325686,
325688,
355203,
},
["[DNT] Janet Transform"] = {
325643,
},
["[DNT] Summon DK A"] = {
325646,
325648,
},
["Cosmic Collapse"] = {
1234261,
1234263,
1234264,
1234270,
1234271,
1234273,
1247002,
},
["[DNT] Summon DK B"] = {
325649,
325652,
},
["Conversation - Blightbone Exit"] = {
325650,
},
["Archonic Resonator"] = {
325653,
325656,
},
["Conversation - Amarth Approach"] = {
325654,
},
["Summon Infuser"] = {
325655,
},
["Sundered Soul"] = {
325661,
},
["Conversation - Amarth/Xandria Encounter"] = {
325664,
},
["Conversation - Amarth Death"] = {
325666,
},
["Conversation - Zolramus Entrance"] = {
325667,
},
["Cosmetic Sin Removal"] = {
325689,
},
["Conversation - Nalthor Intro"] = {
325690,
},
["Silk Webs"] = {
325692,
},
["Shadowlands - Ambient Sound State - Core"] = {
325693,
},
["Shadowlands - Ambient Sound State - Override Positive"] = {
325695,
},
["Call to Chaos"] = {
403382,
408487,
},
["[DNT] Summon Flight"] = {
325703,
325712,
},
["Gather Silk Shooter"] = {
325707,
},
["Absorb Sin"] = {
325708,
325715,
},
["Shadowlands - Ambient Sound State - Override Negative"] = {
325709,
},
["Shadowlands - Ambient Sound State - Nearby Threat"] = {
325710,
},
["[DNT] Drop Combat"] = {
325711,
325746,
},
["Unfettered Evil"] = {
325717,
325750,
},
["Add Combo Point"] = {
325720,
},
["Anima Conflux"] = {
325726,
337263,
},
["Adaptive Swarm"] = {
335935,
},
["Boneshard Grenade"] = {
325728,
},
["All Crystals Drained"] = {
325729,
},
["[DNT] Summon Mikanikos"] = {
325730,
},
["Herne's Eyepatch"] = {
325734,
},
["Anima Barrier"] = {
325735,
331021,
},
["[DNT] Anima Shield"] = {
325736,
},
["Active Wildseed Pod"] = {
325739,
},
["[RP ONLY] Cosmetic Transform: Revendreth Statues"] = {
325741,
},
["Maldraxxus Seed"] = {
325743,
},
["Give Silk"] = {
325744,
326098,
},
["Carry Tray"] = {
325745,
325824,
325825,
},
["Faction Check (DNT)"] = {
325749,
},
["Summon Mithdran + Stalker (DNT)"] = {
325751,
325753,
},
["Light Params: Skoldus Hall"] = {
325755,
},
["Teleport: The Eternal Terrace"] = {
325756,
},
["Light Params: Fracture Chambers"] = {
325759,
},
["Light Params: Soulforges"] = {
325760,
},
["Light Params: Coldheart Interstitia"] = {
325761,
},
["Light Params: Mort'regar"] = {
325762,
},
["Light Params: The Upper Reaches"] = {
325766,
},
["Bottled Anima"] = {
331975,
331976,
331977,
331980,
},
["Approach [DNT]"] = {
325770,
},
["[DNT] Ping Mikanikos - Cache 01"] = {
325771,
},
["[DNT] Ping Mikanikos - Cache 02"] = {
325772,
},
["Start Oribos Intro Quests"] = {
325773,
},
["Push Oribos Intro Quest"] = {
325775,
},
["Teleport: Halls of Atonement"] = {
325777,
},
["Teleport: The Banewood"] = {
325778,
},
["Crystal Missiles"] = {
325779,
},
["Teleport: Dominance Keep"] = {
325780,
},
["Teleport: Feeders' Thicket"] = {
325781,
},
["[DNT] Ping Steward"] = {
325785,
1270496,
},
["Surging Doubt"] = {
325790,
},
["Forged through Honor"] = {
325792,
325794,
325795,
325796,
341517,
341518,
347579,
349965,
349966,
349967,
349968,
349969,
349970,
349971,
354537,
354595,
354596,
354599,
354604,
354606,
354608,
372875,
372876,
372877,
372878,
372879,
372880,
372881,
},
["Phial of Light"] = {
325800,
},
["Phial of Pain"] = {
325801,
},
["Toxic Cloud"] = {
325811,
},
["Silk Harvesting"] = {
325813,
325843,
},
["Summon Tamable Pet (DNT)"] = {
325816,
325817,
},
["[DNT] Cosmetic Spawn State Dead"] = {
325819,
344800,
387851,
398936,
413591,
421412,
421906,
421907,
463462,
},
["Silkstrider Spinning"] = {
325822,
},
["[DNT] Kill Credit: Gain Entry"] = {
325826,
},
["List Maker"] = {
325828,
},
["Necrotic Might"] = {
325829,
325832,
},
["Bottomless Chalice"] = {
325830,
325865,
},
["On The List"] = {
325837,
},
["Revendreth Seed"] = {
325845,
},
["List Marker Ping"] = {
325853,
},
["Bone Tornado"] = {
325854,
},
["Race Check for Critter (DNT)"] = {
325857,
325945,
},
["Consume Sin"] = {
326840,
},
["Parliament Stone"] = {
325867,
325870,
},
["[DNT] Cosmetic Spawn State HandsClosed"] = {
325871,
},
["Curse of Obliteration"] = {
325872,
},
["Cell Chain Pull"] = {
325874,
329129,
},
["Drain Corpse"] = {
325880,
},
["Anguished Cries"] = {
326038,
326042,
},
["Thanikos Flies Off"] = {
325884,
},
["Ancient Aftershock"] = {
337446,
},
["Strigidium"] = {
325887,
},
["Maldraxxian Might"] = {
325888,
325889,
},
["Darksight Orbs"] = {
325890,
},
["Consumed Sin"] = {
325891,
},
["Flag Anima Service [DNT]"] = {
325894,
},
["Anima Pending [DNT]"] = {
325895,
},
["Anima Reward [DNT]"] = {
325896,
},
["Flag Souls Service [DNT]"] = {
325902,
},
["Souls Pending [DNT]"] = {
325903,
},
["Souls Reward [DNT]"] = {
325904,
},
["[DNT] Ping: Calcis Ambush 01"] = {
325905,
},
["[DNT] Ping: Calcis Ambush 02"] = {
325906,
},
["[DNT] Ping: Calcis Ambush 03"] = {
325907,
},
["Mograine is Near"] = {
325911,
},
["Trigger Fighting [DNT]"] = {
325918,
},
["Trigger Healing [DNT]"] = {
325919,
},
["Trigger Buffing [DNT]"] = {
325920,
},
["Concentrated Anima"] = {
331588,
331589,
331590,
332674,
332675,
332676,
},
["Sins of the Past"] = {
326036,
332494,
332495,
332496,
339610,
},
["Summon Colossus Vehicle"] = {
325930,
},
["Countdown to Spriggans"] = {
325944,
325951,
},
["Throw Slime"] = {
325947,
},
["Teleport to Arena"] = {
325949,
334133,
334134,
351893,
357627,
},
["Collect Memory"] = {
325955,
},
["[DNT] AOE Kill Credit"] = {
325956,
},
["Force Exit Vehicle"] = {
325957,
},
["Shadowed Scout"] = {
325958,
},
["Summon Thanikos"] = {
325962,
},
["Dimitri's Ritual"] = {
325963,
},
["Maw Jump to Ve'nari"] = {
325968,
325969,
},
["[DNT] Dummy Missile"] = {
325970,
325991,
327171,
1224490,
1224520,
1224522,
},
["Anima Disabled [DNT]"] = {
325971,
},
["Souls Disabled [DNT]"] = {
325972,
},
["Fighting Disabled [DNT]"] = {
325973,
},
["Healing Disabled [DNT]"] = {
325974,
},
["Buffing Disabled [DNT]"] = {
325976,
},
["Ritual Death"] = {
325982,
},
["Teleport to Arbiter's Room"] = {
325986,
},
["Blocker Aura: Lord Chamberlain Talking Head [DNT]"] = {
325987,
},
["Carrying Gertie Jr."] = {
325989,
325996,
},
["Cancel Carrying Gertie. Jr"] = {
325990,
325997,
},
["Ready Joust"] = {
325992,
330687,
330689,
},
["Anima Received"] = {
325995,
},
["March of the Penitent"] = {
328222,
328264,
328274,
328277,
},
["Laying Low"] = {
326002,
},
["Corpse Beam"] = {
326004,
326006,
326025,
},
["Indignation"] = {
332724,
332734,
332746,
332749,
},
["Wooden Helm"] = {
326007,
},
["Spinning Silk"] = {
326009,
},
["P4 Transition PH [UNUSED]"] = {
326010,
},
["[DNT] Kill Credit: Help Kleia"] = {
326014,
},
["[DNT] Blue Jade Lightning State"] = {
326015,
},
["Healing Aura [DNT]"] = {
326023,
},
["Healing Phial"] = {
326024,
},
["Buffing Aura [DNT]"] = {
326026,
},
["Phial of Mastery"] = {
326027,
},
["Cosmetic - Ready Spell Directed Channel (Holy)"] = {
326028,
},
["Tormenting Flames"] = {
326031,
},
["Relentless Feeding"] = {
326032,
326047,
},
["Summon Herbert + Throg (DNT)"] = {
326033,
326034,
326035,
},
["[DNT] Revendreth Hologram"] = {
326037,
},
["Summon Bo (DNT)"] = {
326045,
326070,
326072,
},
["[DNT] Convo: Boss RP"] = {
326051,
},
["Distill Essence"] = {
326052,
},
["Primordial Wave"] = {
335941,
398809,
},
["Teleport from Arbiter's Room"] = {
326060,
},
["Teleport: House of Eyes"] = {
326061,
},
["Teleport: House of Rituals"] = {
326063,
},
["Teleport: House of Plagues"] = {
326065,
},
["Teleport: Sixfold Recluse"] = {
326071,
},
["Infuser's Orb"] = {
326073,
326075,
},
["[DNT] Trigger Event"] = {
326074,
474723,
},
["Infuser's Boon"] = {
326078,
},
["Teleport to Container"] = {
326084,
},
["Stinging Assault"] = {
326090,
},
["Banner of Many Eyes"] = {
326091,
},
["Anima Web"] = {
326139,
},
["[DNT] Fragment Shader"] = {
326095,
},
["Summon: Deathfang"] = {
326097,
326111,
},
["[DNT] Delay Transition Out"] = {
326100,
326101,
},
["Essence of Lysonia"] = {
326102,
},
["[DNT] Create Conversation"] = {
326103,
326130,
326131,
436228,
441030,
441069,
441194,
444637,
447452,
447454,
447455,
448321,
453272,
457488,
467191,
467192,
467193,
471498,
471501,
471502,
471503,
},
["Mueh'zala"] = {
326104,
326107,
326108,
326148,
326150,
326211,
327429,
327442,
327443,
327444,
327554,
334565,
334578,
334740,
334807,
334813,
},
["Summon Apolon"] = {
326109,
},
["[DNT] Conversation Begin + Despawn Clones"] = {
326110,
},
["Apolon in Position"] = {
326112,
},
["Artemede in Position"] = {
326113,
},
["Summon Artemede"] = {
326114,
},
["Teleport: Hole in the Wall"] = {
326115,
},
["Within Bounds"] = {
326118,
332961,
},
["Baine Cosmetic"] = {
326121,
},
["Necrofire Strike"] = {
326125,
326126,
},
["Carrying Slime"] = {
326128,
},
["Randomize Name: Pride [DNT]"] = {
326129,
},
["Continued Suffering"] = {
326134,
339605,
},
["Bunny Aura [DNT]"] = {
326137,
},
["Placing Helm"] = {
326140,
326141,
336284,
},
["Near Cage [DNT]"] = {
326142,
},
["Cage of Humility"] = {
326144,
326145,
},
["Open Object [DNT]"] = {
326147,
},
["Close Object [DNT]"] = {
326149,
},
["Ram!"] = {
326156,
326163,
},
["Shatter Reality"] = {
327147,
},
["Summon Larion Taxi"] = {
326172,
326716,
326717,
},
["[DNT] Zap Construct"] = {
326189,
328752,
},
["Shape Anima"] = {
326206,
},
["[DNT] Mod Speed Flight 150%"] = {
326214,
},
["Fallen Over"] = {
326217,
},
["Credit - Anima Container Emptied [DNT]"] = {
326218,
},
["Insidious Anxieties"] = {
326261,
326262,
326264,
329436,
329439,
329440,
},
["Summon Warlord Breka"] = {
326232,
},
["Summon Shuja Grimaxe (DNT)"] = {
326233,
},
["Summon Herbert Gloomburstl (DNT)"] = {
326234,
},
["Summon Wrathion (DNT)"] = {
326235,
},
["Sounding Horn"] = {
326236,
326237,
},
["Maintain Summons: Soulbinds [DNT]"] = {
326238,
},
["Summon: Niya"] = {
326239,
},
["Summon: Dreamweaver"] = {
326240,
},
["Summon: Korayn"] = {
326241,
},
["Play Lute"] = {
326244,
},
["Throw Goop"] = {
326245,
},
["Tactical Effects"] = {
326246,
},
["Conversation - Workshop Event A"] = {
326255,
},
["Dominating"] = {
326267,
345181,
359710,
360697,
},
["Apprehend Souls"] = {
326265,
},
["Conversation - Workshop Event B"] = {
326268,
},
["Conversation - Workshop Event C"] = {
326269,
},
["Conversation - Workshop Event D"] = {
326270,
},
["Gutter Out"] = {
326282,
},
["[DNT] Gutter Out"] = {
326283,
},
["[DNT] Bad Event Cooldown"] = {
326284,
},
["Credit - Tithed Anima from Interaction [DNT]"] = {
326286,
},
["Smashing Door"] = {
326288,
326292,
},
["Peerless Strikes"] = {
326293,
},
["Kill Credit: Soul Well"] = {
326296,
},
["Hit Me! [DNT]"] = {
326299,
},
["[DNT] Phase Set: Stunned Shade Boss"] = {
326301,
},
["Ride Wyvern (DNT)"] = {
326304,
},
["Stasis Trap Teleport Self"] = {
326305,
},
["Ride Wyvern Confirm (DNT)"] = {
326306,
},
["Ride Wyvern"] = {
326310,
},
["Orgrimmar Teleport"] = {
326311,
},
["Baron's Warhorn"] = {
326314,
},
["Massive Blow"] = {
326316,
},
["[DNT] Summon Shade"] = {
326317,
326318,
1254390,
1254391,
},
["[DNT] Shackled"] = {
326320,
},
["Anima Ritual"] = {
326321,
326327,
326331,
},
["[DNT] Convo: Shade Boss Stunned"] = {
326323,
},
["[DNT] Convo: Shade Stunned"] = {
326324,
348181,
},
["[DNT] Convo: Shade Boss Aggro"] = {
326325,
},
["[DNT] Despawn Pelagos"] = {
326328,
},
["[DNT] Ping: 10 Started"] = {
326330,
},
["Steward Name Override [DNT]"] = {
326333,
326336,
326337,
326338,
326339,
326340,
326341,
326342,
326343,
326344,
326345,
326346,
326347,
326348,
326349,
326350,
326351,
326352,
326353,
326354,
326355,
326356,
326357,
326358,
326359,
326361,
326363,
326364,
326365,
326366,
},
["[DNT] Shackle Shade"] = {
326334,
},
["[DNT] Clear Cooldown"] = {
326335,
},
["Credit - Double Tithed Anima from Interaction [DNT]"] = {
326378,
},
["Construct Body: \"Neena\""] = {
326379,
},
["Construct Body: \"Gas Bag\""] = {
326380,
},
["[DNT] Summon Minion"] = {
326382,
338693,
},
["Teleport to Behind Kael'thas"] = {
326383,
},
["Cosmetic Channeling on Kael'thas"] = {
326385,
},
["[DNT] Dominating"] = {
326388,
},
["Chaotic Spark Cover"] = {
326395,
},
["Drink Tea (Sitting) [DNT]"] = {
326401,
},
["[DNT] Ping: Calcis Escort End"] = {
326402,
},
["[DNT] Event: Calcis Escort End"] = {
326403,
},
["Construct Body: \"Professor\""] = {
326406,
},
["Construct Body: \"Toothpick\""] = {
326407,
},
["Construct Body: \"Mama Tomalin\""] = {
326408,
},
["Stitched Surprise Cake"] = {
326448,
},
["Preserve summon (DNT)"] = {
326414,
},
["Kyrian Wings"] = {
326415,
},
["Winds of Wisdom"] = {
326419,
369687,
},
["Lingering Embers"] = {
461145,
},
["Credit - Tithed Anima from Interaction Donation [DNT]"] = {
326431,
},
["Teleport to Transport Room"] = {
326435,
},
["9.0 - Oribos - Intro - Credit for Quest 8"] = {
326436,
},
["Sin Quake"] = {
326438,
326441,
},
["[DNT] Athanos Periodic Heal"] = {
326439,
},
["Cancel Followers [DNT]"] = {
326443,
},
["Carefully Removing"] = {
326445,
},
["Animated Slice"] = {
326447,
},
["Grab Slice"] = {
326449,
},
["Loyal Beasts"] = {
326450,
},
["Animate Sin"] = {
326451,
326452,
},
["Throw Wreath"] = {
326458,
},
["Darkened Singularity"] = {
326461,
326465,
},
["Burrowing Impact"] = {
326463,
326530,
},
["Burrowing Spike"] = {
326464,
326575,
},
["[DNT] Carry Jello Mold"] = {
326471,
},
["[DNT] DO NOT USE, REUSE ME"] = {
326476,
},
["[DNT] Holding Shard"] = {
326477,
},
["Summon Salvageable Item"] = {
326481,
},
["Collect Salvageable Item"] = {
326485,
326487,
},
["[DNT] Quest Accept"] = {
326492,
464492,
464622,
1223274,
1223276,
1223279,
1223340,
1223463,
1223465,
1223833,
1224024,
1237704,
1265792,
1265811,
1277419,
},
["[DNT] Quest Complete"] = {
326493,
332579,
461889,
469857,
469858,
469859,
1239477,
1246448,
1248671,
1248768,
1266009,
1277213,
1277217,
1277542,
1284594,
},
["Strange Orb"] = {
326494,
326497,
329252,
},
["Salvageable Item"] = {
326495,
},
["Stange Orb"] = {
326496,
},
["Key Applied"] = {
326499,
326500,
326501,
329245,
329247,
329253,
},
["[DNT] Generic - Kyrian Nova"] = {
326505,
},
["Steward Spawn VFX [DNT]"] = {
326506,
},
["[DNT] Anima Hands"] = {
326515,
},
["Call Chordy"] = {
326517,
},
["[DNT] Chosen Steward"] = {
326519,
326522,
326535,
},
["Signature Ability"] = {
326526,
},
["[DNT] Maintain Summon: Pelagos"] = {
326528,
},
["EotJ: Add Points (1500)"] = {
326533,
},
["[DNT] Teleport Up"] = {
326537,
334706,
359064,
366349,
400306,
},
["[DNT] Teleport Down"] = {
326539,
334705,
359063,
},
["Drinking Tea (Sitting Chair) [DNT]"] = {
326541,
},
["[DNT] Bell Missile 01"] = {
326543,
},
["[DNT] Vesiphone Channel"] = {
326545,
},
["[DNT] Bell Missile 02"] = {
326548,
},
["[DNT] Bell Missile 03"] = {
326549,
},
["Fly to Temple of Courage"] = {
326551,
},
["Summon Eggtender Leh'go"] = {
326554,
},
["Burning Doom"] = {
326563,
},
["Play RTC: Maldraxxus Attack"] = {
326566,
326567,
},
["[DNT] Ping: Anduin/Sylvanas Scene"] = {
326569,
},
["Soulbound Armaments"] = {
326570,
},
["Teleport to Upper Platform"] = {
326571,
326587,
},
["testevent (DNT)"] = {
326573,
},
["Release Immortal Shade"] = {
326576,
326577,
},
["Torghast Ambassador"] = {
326579,
},
["Crimson Flurry"] = {
326584,
326586,
341474,
341475,
},
["[DNT] Fix Beacon"] = {
326585,
},
["Rimestorm"] = {
326589,
},
["Repairing Beacon"] = {
326594,
},
["[DNT] Beacon Working"] = {
326595,
},
["Eye of the Jailer:|CFFff2020 +1000 |R"] = {
326596,
},
["Activating Beacon"] = {
326598,
326600,
326612,
},
["Test |CFF1eff00Stygia |R"] = {
326601,
},
["Carapace Darts"] = {
326602,
326606,
326610,
},
["Rapid Strikes Missile"] = {
326603,
326621,
326622,
},
["[DNT] Activating Beacon"] = {
326605,
},
["Turn to Stone"] = {
1235270,
1235271,
1235762,
},
["[DNT] Chained Anims"] = {
326608,
},
["Warsword"] = {
326609,
},
["[DNT] Credit: Right Lock Opened"] = {
326611,
326614,
},
["[DNT] Credit: Left Lock Opened"] = {
326615,
326616,
},
["Reaping Strike"] = {
326623,
},
["Riding Choppy Booster Mk 5 (DNT)"] = {
326624,
326625,
},
["[DNT] Summon Anduin"] = {
326627,
326628,
327520,
429611,
},
["Summon Cork Fizzlepop (DNT)"] = {
326634,
},
["Summon Cork (DNT)"] = {
326635,
},
["Hurl Glaive"] = {
326637,
326638,
327386,
},
["Eviscerating Dash"] = {
326641,
326642,
326644,
},
["[DNT] Ping: Shackled Soul"] = {
326649,
},
["Anima Reclaimed"] = {
326655,
},
["Dreadful Barrier"] = {
326661,
},
["Kyrian Empowered"] = {
326663,
},
["Green Splash"] = {
326671,
},
["[DNT] Well 1 Cosmetic Fighters"] = {
326673,
},
["Cosmetic Sin Chanel"] = {
326676,
},
["Grandmaster Shout"] = {
326682,
},
["Force Awesome In-Game Event"] = {
326685,
},
["Burden of Sin"] = {
326693,
338569,
361609,
365318,
365320,
},
["Hack and Cleave"] = {
326694,
},
["[DNT] Break Will"] = {
326695,
334881,
},
["[DNT] Scary Pose"] = {
326702,
},
["Empowerment of Envy"] = {
326706,
326708,
326709,
326714,
326715,
326719,
342472,
},
["Cleansing Pain"] = {
327040,
},
["Orb Holder"] = {
326711,
},
["Envious Barrage"] = {
326721,
326722,
326781,
},
["[DNT] Ping: Tremaculum Portal Found"] = {
326724,
},
["Sleep Teleport"] = {
326728,
},
["Scattering Pollen"] = {
326729,
},
["Healing Hands"] = {
326734,
},
["Favor of the Crowd"] = {
326736,
326738,
326740,
},
["Bladesworn's Favor"] = {
326737,
},
["Construct's Favor"] = {
326739,
},
["Bag of Creepy Crawlies"] = {
326751,
326752,
326753,
326754,
326755,
326762,
},
["[DNT] Test Spell TJS"] = {
326765,
},
["Kill Credit: Slimed Player"] = {
326766,
},
["PvP World Quest Kill Tracker"] = {
326767,
},
["Stone Watcher"] = {
1235809,
1237660,
1237670,
},
["Spirit Druids on the Move"] = {
326772,
},
["Cancel Spirit Druids on the Move"] = {
326773,
},
["Bonfire"] = {
326774,
327922,
},
["[DNT] Summon Theonara"] = {
326779,
},
["Lingering Warmth"] = {
326786,
},
["Cosmetic - ChannelCastOmni (Revendreth Anima + Devourer Magic)"] = {
326789,
},
["Radiant Recharge"] = {
326790,
},
["Shoot Bow at Target"] = {
326800,
},
["Rune of Sanguination"] = {
326801,
326805,
326808,
333114,
},
["[DNT] Well 2 Cosmetic Fighters"] = {
326803,
},
["[DNT] Negative Ping"] = {
326811,
387750,
},
["Cosmetic Illusion Behavior"] = {
326812,
},
["Overbearing Presence"] = {
326825,
448843,
},
["Dread Bindings"] = {
346537,
346538,
},
["[DNT] Play RTC: Meet the Archon"] = {
326828,
},
["Shell Harden"] = {
326830,
},
["Succumb to Doubt"] = {
326834,
328441,
334039,
},
["Cruel Slash"] = {
326835,
},
["Drop Key"] = {
326839,
326841,
326842,
326843,
326844,
326845,
329250,
329251,
},
["Blood Price"] = {
326857,
326988,
326994,
327373,
327436,
328527,
328842,
339188,
339196,
},
["Ruinous Bulwark"] = {
326853,
},
["Teleport - Sinfall"] = {
326854,
},
["Rune of Spellwarding"] = {
326855,
326864,
333115,
356337,
},
["Summon : Sinfall Transport"] = {
326856,
},
["Maintain Summon: Sinfall Transport"] = {
326859,
},
["Fallen Order"] = {
327001,
328284,
329434,
330905,
335684,
339482,
347826,
},
["Cosmetic Ready2HL Aura"] = {
326862,
},
["TEST - Generic Bunny Spawn Aura (DNT)"] = {
326865,
},
["Nowhere to Hide: Ride Master Foreski Vehicle"] = {
326870,
},
["Sudden Organic Disruption"] = {
326871,
},
["Slime Tentacle"] = {
326872,
326873,
329667,
329673,
},
["Ankle Bites"] = {
326874,
326875,
326878,
326879,
326922,
},
["Shredded Ankles"] = {
326876,
},
["Glimmerhoof Kirin"] = {
326877,
},
["Glimmerhoof Kirin Mount"] = {
326880,
},
["Vulpin Stalker Mount"] = {
326882,
},
["Larion Mount"] = {
326883,
},
["Vulpin Stalker"] = {
326884,
},
["Larion"] = {
326885,
},
["Elusive Sprint"] = {
326886,
},
["Wild Flight"] = {
326887,
},
["The Jailer's Influence"] = {
326894,
328048,
347790,
},
["Absorb Dead Venthyr"] = {
326895,
},
["[DNT] Ward Activated"] = {
326896,
344379,
},
["[DNT] Ping: By and Down Started"] = {
326897,
},
["Glorious Mist Illusion"] = {
326898,
},
["Stiff-Arm"] = {
326900,
},
["Stiff-Armed"] = {
326901,
},
["[DNT] Kleia is Near"] = {
326902,
},
["Anima-bound Wraps"] = {
326903,
},
["[DNT] Pelagos is Near"] = {
326907,
},
["Cosmetic Devourer Rift"] = {
326908,
365313,
},
["Rune of Hysteria"] = {
326911,
326913,
326918,
333113,
},
["Restrictive Targeting"] = {
326912,
345720,
353530,
355426,
},
["Absorb Venthyr Guards"] = {
326916,
},
["[DNT] Conversation: Assist Helene"] = {
326917,
},
["[DNT] Movement Force Cancel"] = {
326919,
},
["Cosmetic - Stealth Ready1H Breakable (Out of Combat)"] = {
326921,
},
["Devourer Absorb VFX Review"] = {
326927,
},
["[DNT] Broken Ground"] = {
326928,
},
["[DNT] Canoe"] = {
326929,
},
["Missile: Summon Manifestation - Darkhaven [DNT]"] = {
326931,
},
["[DNT] Cookfire"] = {
326932,
},
["Detect Invis"] = {
326934,
},
["[DNT] Big Drum"] = {
326935,
},
["Chains [DNT]"] = {
326936,
},
["Three Blade Strike"] = {
326941,
326947,
326949,
326954,
326978,
326981,
327025,
327038,
327054,
327156,
327212,
},
["[DNT] Helya's Tentacles"] = {
326942,
326943,
},
["[DNT] Baby Tauren"] = {
326944,
},
["Start Private TH Conversation"] = {
326955,
326957,
},
["[DNT] Ping Pelagos"] = {
326956,
336058,
367660,
},
["Cosmetic Writing w/ Quill"] = {
326962,
},
["Summon Rampaging Gladiator"] = {
326963,
},
["Injured Ally - Kill Credit"] = {
326964,
},
["Necrotic Tether"] = {
326965,
},
["Injured Ally - Credit Aura"] = {
326966,
},
["Wave of Souls"] = {
326970,
326972,
326979,
327008,
327009,
},
["Close Gate"] = {
326976,
},
["Rune of Unending Thirst"] = {
326977,
326984,
},
["Cosmetic - Eat/Drink (Trigger Emote)"] = {
326985,
},
["Knockback Test"] = {
326986,
},
["Holding Chisel + Slime Work (Sitting)"] = {
326989,
},
["Absolving Keltesh"] = {
326990,
},
["Thorny Loop"] = {
326991,
},
["Periodic: Cast Missile  [DNT]"] = {
326992,
},
["Summon Manifestation - Darkhaven[DNT]"] = {
326995,
},
["Summon Miscible Ooze"] = {
326996,
},
["Abom Rider - Anim Overrides"] = {
326998,
},
["Call Flytrap"] = {
327003,
},
["Cosmetic - Eat Breakable (Orc Steak)"] = {
327010,
},
["Cosmetic Anima Drain (Venthyr Target)"] = {
327011,
},
["Cosmetic Anima Drain (Ghoul Target)"] = {
327015,
},
["Torghast Helper Arrow"] = {
327017,
},
["Depraved Harvest [DNT]"] = {
327018,
},
["Moinstrous Effort"] = {
327020,
},
["Pecking Flurry"] = {
327023,
327024,
},
["Shamble"] = {
327029,
},
["Credit - Participated in Atonement Ritual [DNT]"] = {
327031,
},
["Summon Ritual"] = {
327032,
},
["[DNT] Clear Tracking Quests"] = {
327043,
327045,
327046,
398640,
417004,
422471,
},
["Anima Conflux Looted"] = {
327048,
},
["Cradle Silkworm Larvae"] = {
327049,
},
["Eternity Plating Looted"] = {
327050,
},
["Archonic Resonator Looted"] = {
327051,
},
["[DNT] Eridia's Hammer"] = {
327053,
},
["Cradle Gormling"] = {
327060,
},
["Slimy Morsel"] = {
327076,
327077,
327305,
327311,
327589,
327590,
327591,
327593,
327594,
327595,
339213,
339214,
339215,
339216,
},
["Rune of the Apocalypse"] = {
327082,
327087,
333116,
},
["The Shadow's Dream"] = {
327083,
},
["Out of the Dream"] = {
327084,
},
["Restore Construct"] = {
327090,
329066,
},
["Abominable Backup"] = {
327091,
},
["Credit - Questioned Soul of Keltesh [DNT]"] = {
327094,
},
["Bwonsamdi"] = {
327103,
327117,
327742,
327743,
327744,
327745,
327747,
327756,
327862,
329919,
329938,
331583,
334097,
334101,
334552,
334628,
334635,
334744,
},
["Faeline Stomp"] = {
337436,
},
["Knock Kaal Away pt. 1"] = {
327106,
},
["Knock Kaal Away pt. 2"] = {
327109,
},
["Knock Kaal Away pt. 0"] = {
327111,
},
["Tempered by Fire"] = {
327112,
},
["In the Dream"] = {
327113,
},
["Bottled Manifestation"] = {
327120,
},
["Cancel Tempered by Fire Aura"] = {
327115,
},
["[DNT] Force Demon Creator to Summon Enemy"] = {
327118,
},
["[DNT] Summon Enemy"] = {
327119,
},
["[DNT] Fly Wounded"] = {
327121,
},
["[DEBUG] Add Sin Stack"] = {
327124,
},
["[DEBUG] Remove Sin Stack"] = {
327126,
},
["Repair Flesh"] = {
327127,
327130,
327134,
327884,
},
["Sabriel The Bonecleaver"] = {
327136,
},
["[DNT] Corrupted Bell"] = {
327141,
327142,
327143,
},
["Called to the Stone"] = {
327145,
},
["Maw Base Layer"] = {
327150,
},
["[DNT] Talking Heads 01B"] = {
327152,
},
["First Enemy Killed"] = {
327167,
},
["Ping Overburdened Soul [DNT]"] = {
327168,
},
["[DNT] Ping Controller"] = {
327170,
473479,
1216752,
},
["[DNT] Kill Credit: All Burdens"] = {
327174,
},
["[DNT] Kill Credit: Fragment"] = {
327175,
},
["Fly to Boss 1"] = {
327176,
345725,
},
["Mirror Repairing"] = {
327180,
},
["Fly to Start"] = {
327181,
},
["Rotting Spore Threat"] = {
327182,
327254,
},
["Fly to Boss 3"] = {
327183,
327184,
},
["Monstrous"] = {
327187,
},
["Create Fractured Anima Crystal [DNT]"] = {
327190,
},
["Totem"] = {
327191,
},
["UI: Miserable [DNT]"] = {
327199,
},
["UI: Uncomfortable [DNT]"] = {
327200,
},
["UI: Happy [DNT]"] = {
327201,
},
["UI: Elated [DNT]"] = {
327202,
},
["Call Atticus"] = {
327204,
},
["[DNT] Scene: Jailer Intro"] = {
327205,
327206,
},
["[DNT] Carry Baine"] = {
327208,
},
["[DNT] Credit: Anduin Defended"] = {
327213,
},
["Atmosphere: Messy"] = {
327214,
},
["Atmosphere: Clean"] = {
327215,
},
["Atmosphere: Safe"] = {
327216,
},
["Atmosphere: Dangerous"] = {
327217,
},
["Atmosphere: Humble"] = {
327218,
},
["Atmosphere: Decadent"] = {
327219,
},
["Atmosphere: Exciting"] = {
327220,
},
["Atmosphere: Relaxing"] = {
327221,
},
["Atmosphere: Casual"] = {
327222,
},
["Atmosphere: Formal"] = {
327223,
},
["Lua Table Test"] = {
327226,
},
["Belch Plague"] = {
327234,
327235,
327236,
327237,
327239,
327272,
},
["Spine Crush"] = {
327240,
},
["[DNT] Cinematic Scale"] = {
327244,
},
["Link"] = {
327245,
},
["Anima Charge"] = {
350636,
350913,
},
["Fly to Boss 4"] = {
327250,
327265,
327266,
327268,
327269,
327281,
327283,
},
["Impact Gormling"] = {
327260,
339635,
},
["Ride Gryphon Confirm (DNT)"] = {
327261,
},
["Anima Trap"] = {
327287,
327295,
327322,
327621,
327622,
},
["Elemental Redirection"] = {
327277,
327282,
},
["Cold Front"] = {
327327,
327330,
382114,
},
["Right Jump"] = {
327285,
327286,
327288,
327290,
327292,
327293,
},
["1500 Stygia"] = {
327289,
},
["[DNT] Toss Gormling"] = {
327291,
336070,
},
["Discover: VIP 16 [DNT]"] = {
327297,
},
["Select: VIP 16 [DNT]"] = {
327298,
},
["Unselect: VIP 16 [DNT]"] = {
327300,
},
["Select: VIP 17 [DNT]"] = {
327301,
},
["Discover: VIP 17 [DNT]"] = {
327302,
},
["Unselect: VIP 17 [DNT]"] = {
327304,
},
["Select: VIP 18 [DNT]"] = {
327306,
},
["Discover: VIP 18 [DNT]"] = {
327307,
},
["Unselect: VIP 18 [DNT]"] = {
327309,
},
["Select: VIP 19 [DNT]"] = {
327310,
},
["Discover: VIP 19 [DNT]"] = {
327312,
},
["Unselect: VIP 19 [DNT]"] = {
327314,
},
["Select: VIP 20 [DNT]"] = {
327316,
},
["Discover: VIP 20 [DNT]"] = {
327317,
},
["Unselect: VIP 20 [DNT]"] = {
327319,
},
["[DNT] Forsworn Avoidance"] = {
327323,
327324,
},
["Frost Flurry"] = {
327325,
327326,
327338,
},
["[DNT] Picking Up"] = {
327328,
},
["Anima Drenched"] = {
327329,
},
["[DNT] Can Pick Up Gormling"] = {
327335,
},
["Summon Return Gormling"] = {
327337,
339636,
346011,
},
["Dangerous"] = {
327342,
327449,
},
["Humble"] = {
327343,
327450,
333163,
},
["Decadent"] = {
327344,
327451,
},
["Give Chase!"] = {
327345,
327350,
327423,
},
["Exciting"] = {
327346,
327452,
333322,
},
["Relaxing"] = {
327347,
327453,
336502,
427679,
1298312,
},
["Casual"] = {
327348,
327454,
},
["Formal"] = {
327349,
327455,
335870,
},
["Temporal Warp"] = {
386539,
390627,
},
["Dormouse Ecila"] = {
327352,
423852,
},
["Primeval Grasp"] = {
327353,
327359,
327418,
327555,
335033,
344378,
344380,
344397,
344399,
344416,
},
["Summon Corpsehound"] = {
333524,
},
["[DNT] Splints"] = {
327362,
},
["Torch of Humility"] = {
327363,
},
["Disciplinary Command"] = {
327371,
},
["Disciplinary Command - Frost Aura (DNT)"] = {
327366,
},
["Edible Redcap"] = {
327367,
},
["Disciplinary Command - Fire Aura (DNT)"] = {
327368,
},
["Disciplinary Command - Arcane Aura (DNT)"] = {
327369,
},
["Plaguewinds"] = {
327392,
327394,
327395,
327431,
327543,
329964,
329966,
},
["Binding Sigil"] = {
327409,
},
["Sphere of Displacement Cosmetics"] = {
327410,
},
["Cleanse Doubt"] = {
327417,
},
["You Were Warned..."] = {
327421,
},
["Forlorn's Grace"] = {
327425,
},
["Travel to Ardenweald"] = {
327428,
},
["Touch of the Maw"] = {
327430,
327433,
},
["Ping Tirnenn Greeter"] = {
327434,
},
["Leaves Fall"] = {
327435,
328768,
},
["[DNT] Ping Paragon"] = {
327445,
},
["Goo Spalsh"] = {
327459,
},
["[DNT] Instructor Ping"] = {
327460,
},
["Plague State"] = {
327466,
},
["Anima Spurt"] = {
327476,
},
["Cosmetic Sleep State"] = {
327477,
},
["Plague Cosmetic"] = {
327484,
},
["Rune Collection"] = {
327486,
},
["Plague Channel"] = {
327487,
},
["Sumon Area Trigger"] = {
327488,
},
["Expanded Potential"] = {
327495,
},
["Slimed Cosmetic"] = {
327490,
327494,
328964,
},
["Evasive Lunge"] = {
327497,
327503,
327610,
},
["\"Welcome to Ardenweald\" Conversation"] = {
327500,
},
["[DNT] Uther Callout"] = {
327502,
},
["Feathered Fetters"] = {
327513,
},
["On the Scent"] = {
327514,
},
["[DNT] Cauldron Escort"] = {
327522,
},
["Portal to Bastion"] = {
327523,
462556,
},
["Damage Immunity"] = {
327526,
1297619,
},
["Broker Cage Bubble"] = {
327529,
},
["Summon Moth"] = {
327534,
},
["9.0 Ardenweald - Garden - Deity - Generic - Thank you"] = {
327535,
},
["Glorious Prayer"] = {
327536,
327563,
},
["Dangerously Suspicious"] = {
327542,
},
["Slime Tentacle Cosmetic"] = {
327544,
327545,
327546,
327547,
},
["Call Marz"] = {
327557,
},
["Moonberry on the Move"] = {
327558,
},
["Cancel Moonberry on the Move"] = {
327559,
},
["Play Movie - Teleport"] = {
327570,
},
["Beam Hand Left"] = {
327572,
},
["Broker Cage Beam"] = {
327573,
},
["Ping Guards"] = {
327575,
327576,
},
["[DNT] Play RTC: Soulbind with Kleia"] = {
327578,
},
["Beam Hand Right"] = {
327579,
},
["Call Roseboil"] = {
331279,
351967,
},
["[DNT] Ping: DK Last Stand"] = {
327582,
},
["[DNT] Event: DK Last Stand"] = {
327583,
},
["Summon: Pain"] = {
327588,
},
["Remove Night Lilly"] = {
327592,
},
["Experimenting"] = {
327596,
},
["Impeding Brood Spell Visuals"] = {
327602,
},
["Waltz of Blood"] = {
327615,
327616,
327721,
327722,
327723,
327724,
327725,
327726,
327727,
327728,
346824,
346833,
346836,
},
["Kill Credit: Start Scenario [DNT]"] = {
327620,
},
["Soulcrusher"] = {
327646,
},
["Throw Plague Barrel"] = {
327650,
},
["Welcome to Ardenweald"] = {
327652,
},
["Fae Guardians"] = {
337439,
},
["Cancel Hjalmar (DNT)"] = {
327663,
},
["[DNT] Event: Shacklers Spawn"] = {
327673,
},
["Dark Salvo"] = {
327675,
327683,
327692,
328033,
},
["Summon Spriggan"] = {
327696,
328425,
},
["[DNT] Conversation"] = {
327698,
327717,
327718,
327719,
328001,
348149,
348150,
348151,
348152,
348153,
348154,
348155,
348156,
358350,
358351,
365114,
365115,
365116,
365118,
365164,
365197,
365415,
368933,
368934,
368988,
406224,
406228,
406679,
406748,
406749,
406750,
407328,
407861,
407863,
416280,
417849,
421610,
421611,
421735,
422537,
429366,
429368,
434390,
455964,
455998,
456008,
456013,
456018,
456483,
456582,
456583,
456734,
457885,
459288,
462396,
462397,
463546,
472608,
472609,
472610,
472611,
1216510,
1226878,
1226985,
1227188,
1227774,
1231789,
1238157,
1239463,
1239473,
1239474,
1241681,
1241726,
1241802,
1241803,
1242809,
1243280,
1243283,
1243284,
1247634,
1247646,
1247694,
1248476,
1250883,
1259917,
1260234,
1260246,
1261582,
1261701,
1261848,
1262091,
1262296,
1262347,
1263024,
1264519,
1270912,
1276208,
1280885,
1282092,
1286095,
1286195,
1286220,
1286227,
1286374,
1286392,
1286409,
1286546,
1286587,
1286660,
1287037,
1292409,
1292410,
1292411,
},
["Through the Mirror"] = {
327712,
338738,
},
["Tithed Too Much"] = {
327713,
},
["[DNT] Conversation Cover"] = {
327716,
400778,
400795,
},
["Ride Darkhaven Carriage - Clean Up"] = {
327720,
},
["[DNT] Cosmetic Channel"] = {
327729,
327730,
327734,
343505,
1226593,
1226615,
1259405,
1259406,
1259448,
1259449,
1259478,
1259479,
1264056,
1264057,
},
["Icon"] = {
327735,
327736,
327737,
327738,
},
["[DNT] Giggling"] = {
327746,
},
["[DNT] Summon Shackler 01"] = {
327748,
},
["[DNT] Summon Shackler 02"] = {
327749,
},
["[DNT] Summon Shackler 03"] = {
327750,
},
["[DNT] Summon Shackler 04"] = {
327751,
},
["[DNT] Summon Shacklers"] = {
327752,
},
["Soulbreaker Trap"] = {
327753,
327755,
336575,
336579,
},
["Hopebreaker Armaments"] = {
327759,
},
["Negation Well"] = {
327761,
327762,
327765,
348040,
356922,
361254,
},
["Tear"] = {
327770,
391356,
468622,
},
["Dissonant Bells"] = {
327801,
327802,
327805,
},
["Kill Credit: First Cave"] = {
327776,
},
["Kill Credit: Followed the Fairy"] = {
327777,
},
["Binding Sphere"] = {
327778,
},
["Night Hunter"] = {
327779,
327796,
327804,
327810,
327813,
327815,
327849,
332213,
334873,
361742,
361743,
361744,
361745,
361746,
361783,
361785,
366161,
366162,
366163,
366164,
366174,
378766,
},
["UI: Very Happy [DNT]"] = {
327781,
},
["Unwavering Resolve"] = {
329570,
},
["[DNT] Carry Maldraxxus Crate"] = {
327784,
},
["Unyielding Guard"] = {
327787,
327788,
334842,
},
["[DNT] Ping: Soul Anchor"] = {
327791,
328610,
},
["Conversation Start"] = {
327792,
327833,
327834,
327835,
327836,
},
["Urn Anims"] = {
327798,
},
["Empowered Urn"] = {
327803,
},
["Summon Cork"] = {
327807,
327964,
},
["Enigmatic Link"] = {
327809,
327816,
327817,
367321,
},
["Update Score [DNT]"] = {
327819,
},
["Kill Credit: Search For Clues"] = {
327822,
},
["Death Pepper Decay"] = {
327825,
},
["Rejuvenating Sprig"] = {
327831,
343657,
},
["Touch of the Night"] = {
327842,
361784,
},
["Baroness Vashj's Favor"] = {
327847,
},
["Discard Junk"] = {
327848,
469258,
},
["Baroness Vashj's Esteem"] = {
327850,
},
["Baroness Vashj's Boon"] = {
327856,
},
["Saronite Satchel"] = {
327857,
330001,
},
["Carving Ritual Circle"] = {
327859,
},
["[DNT] Activating"] = {
327866,
327871,
327896,
},
["Search Rubble"] = {
327867,
},
["Cork Fizzlepop"] = {
327873,
343534,
},
["Blightbeak"] = {
327878,
327882,
328029,
369254,
},
["[DNT] Kill Workshop Trash"] = {
327883,
},
["Erupting Torment"] = {
1236965,
},
["Crystal of Phantasms"] = {
328171,
},
["Bwonsamdi's Fervor"] = {
331547,
},
["Saronite Smash"] = {
327897,
},
["Registration Complete"] = {
327898,
},
["Fleeting Spirits"] = {
340756,
},
["Dramatic Pose"] = {
327900,
},
["Upgrade Catalyst To Epic (temp name)"] = {
327904,
},
["Vandalize"] = {
327907,
327909,
352300,
352301,
400218,
414764,
414766,
},
["VIPs: First Greeting [DNT]"] = {
327908,
},
["Ardenweald Seed"] = {
327910,
342202,
347694,
347758,
347759,
},
["[DNT] Boss Emote at Self"] = {
327917,
327919,
327931,
348198,
348199,
413949,
413950,
433730,
434632,
450897,
454994,
454995,
473908,
473914,
1237027,
1271781,
1280278,
1280592,
1308899,
1308900,
1308901,
1308920,
1308921,
1312015,
},
["Shadowghast Ring"] = {
327920,
332039,
332074,
338978,
},
["Shadowghast Necklace"] = {
327921,
332040,
332075,
338977,
},
["Bastion Seed"] = {
327924,
},
["Trigger the Trap"] = {
327927,
327929,
346740,
},
["[DNT] Hold Chains"] = {
327933,
},
["Ash Ghoul"] = {
327936,
},
["Drain Colossus"] = {
327950,
327951,
},
["Scythe"] = {
327953,
343616,
343617,
343619,
343620,
343621,
},
["Condensed Anima Vial"] = {
327955,
327956,
327957,
327958,
327961,
},
["Bell Tribute Tracking Aura 01"] = {
327966,
},
["Steward Cooldown Reset [DNT]"] = {
327978,
},
["[DNT] Ping Clones"] = {
327986,
355399,
359441,
362004,
369242,
369245,
383702,
385433,
386337,
392852,
472669,
},
["[DNT] Cancel Conversation 01"] = {
327987,
},
["[DNT] Cancel Conversation 02"] = {
327988,
},
["[DNT] Cancel Conversation 03"] = {
327989,
},
["Resonant Lift"] = {
327994,
},
["Incoherent Memories"] = {
327996,
},
["[DNT] Override Volatile Faction"] = {
327997,
},
["Mod Speed -20%"] = {
327998,
},
["Mod Speed 50%"] = {
327999,
},
["Carrying Trash"] = {
328006,
},
["Missile: Summon Trash Pile [DNT]"] = {
328007,
},
["Summon Trash Pile [DNT]"] = {
328008,
},
["Dump Trash [DNT]"] = {
328009,
},
["Smelly Trash Visuals [DNT]"] = {
328011,
},
["Fen Hatching"] = {
328017,
},
["Bloodlouse Charge"] = {
328018,
},
["Plague Bore"] = {
329240,
},
["Plagueborer Base"] = {
328020,
},
["Carry Barrel, Blue Goo, Pour"] = {
328026,
},
["Carry Barrel, Blue Goo, With Kneeling"] = {
328027,
},
["Plaguefallen Eaten"] = {
328028,
},
["Questioned Bela [DNT]"] = {
328030,
},
["Launch Anima"] = {
328034,
},
["Saronite Bombardment"] = {
328038,
328039,
328040,
},
["\"Aid for the Forest\" Conversation"] = {
328045,
},
["Crush Soul"] = {
328046,
},
["Pods in Wagon"] = {
328049,
},
["Channel Weapon"] = {
328058,
328415,
},
["9.0 Ardenweald - Garden - DEBUG - Gardentaur - 1h bag"] = {
328059,
},
["Feather Fury"] = {
328062,
},
["Empyreal Dive"] = {
328474,
328488,
},
["9.0 Ardenweald - Garden - DEBUG - Gardentaur - 4h bag"] = {
328063,
},
["9.0 Ardenweald - Garden - DEBUG - Gardentaur - 8h bag"] = {
328064,
},
["9.0 Ardenweald - Garden - DEBUG - Gardentaur - weekly bag"] = {
328065,
},
["Kill Credit: Wagonmaster"] = {
328068,
},
["Snatch Armor"] = {
328069,
},
["Twigin's Ride"] = {
328070,
},
["Gorge Bite"] = {
328072,
328084,
},
["Cancel Vehicle Maintain"] = {
328073,
},
["Fall of the (un)Worthy"] = {
328079,
328086,
328089,
328090,
328091,
328103,
329864,
329866,
346432,
346436,
},
["Fall of the Unworthy"] = {
328096,
328098,
334015,
},
["Choofa"] = {
328097,
332649,
334756,
},
["Forgotten Forgehammer"] = {
328099,
328126,
328128,
328130,
328131,
345608,
},
["Reverse Cast Ride Seat 8"] = {
328121,
},
["Blessing of Summer"] = {
337438,
},
["Undying Stone"] = {
328124,
},
["Fodder to the Flame"] = {
333483,
335934,
336862,
342357,
350644,
},
["Impressive Influence"] = {
328136,
},
["Sightless Vision"] = {
328230,
},
["Raid Rot Object Cosmetics"] = {
328157,
},
["[DNT] Reset Ping Aura"] = {
328164,
387568,
},
["Maintain Distance"] = {
328165,
328168,
328182,
},
["[DNT] Player Tier Choice: Boss 1"] = {
328169,
},
["[DNT] Scene: Maw Exit"] = {
328172,
328173,
},
["Fungistorm"] = {
328177,
330423,
340480,
340633,
461446,
},
["Outline State"] = {
328183,
328184,
328185,
328186,
328187,
328188,
328189,
},
["Sergeant Krashj"] = {
328191,
},
["Cancel Choofa"] = {
328199,
},
["Menacing Presence"] = {
328203,
},
["Vanquisher's Hammer"] = {
335939,
},
["[DNT] Ping Xandria to Fly Up in Separation Chamber"] = {
328208,
},
["[DNT] Begin Sin'dane Convo"] = {
328209,
},
["9.0 Ardenweald - Garden - Tutorial - Harvest Pod Kill Credit"] = {
328213,
},
["Ebon Clarion"] = {
328215,
328216,
328218,
328221,
328224,
},
["Kill Credit: Master Sha'lor"] = {
328228,
},
["Chisel Stone [DNT]"] = {
328229,
},
["Wild Spirits"] = {
337434,
},
["Standing Portal Visual A"] = {
328232,
},
["9.0 Oribos intro - Activate Bastion Gate - Credit"] = {
328234,
},
["Grounded Portal Visual A"] = {
328235,
},
["Dredger Tools"] = {
328241,
},
["Shattering Ruby"] = {
328254,
335540,
},
["[DNT] Set World State: Tier 1"] = {
328259,
},
["Bond of Friendship"] = {
458791,
},
["[DNT] Set World State: Tier 2"] = {
328268,
},
["[DNT] Set World State: Tier 3"] = {
328269,
},
["[DNT] Set World State: Tier 4"] = {
328270,
},
["Blessing of the Seasons"] = {
440338,
},
["Nimble Dodge"] = {
328286,
},
["Kyrian Abomination"] = {
328294,
},
["[DNT] Maldracite Tracking Aura"] = {
328297,
},
["[DNT] Remove a Stack of Maldracite Tracking Aura"] = {
328298,
},
["[DNT] Maldracite Ping"] = {
328299,
},
["Sepsis"] = {
337440,
},
["[DNT] Summon Gormling"] = {
328311,
},
["Furious Strike"] = {
456278,
},
["Overcharged Goliath Core"] = {
328321,
},
["Recombobulation"] = {
328324,
362730,
362732,
},
["Bloody Javelin"] = {
328325,
328351,
328392,
328393,
328396,
},
["Clinging Spider"] = {
328326,
},
["Scrubbing Wall (w/ brush + bubbles)"] = {
328329,
},
["Shade Teleport to Arena"] = {
328333,
},
["Venomfang"] = {
328339,
1282281,
1282283,
1282287,
},
["Ritual Circle"] = {
344211,
346453,
401445,
428052,
},
["Summon: Krusher"] = {
328349,
},
["Maintain Guardian: Krusher"] = {
328350,
},
["[DNT] Ping Krusher"] = {
328352,
},
["Update PZone Auras - Demon Creator - Long Range"] = {
328354,
},
["Time to Go"] = {
328357,
348445,
1218046,
},
["[DNT] Sylvanas Poof"] = {
328360,
},
["[DNT] Flag Quest: Jaina's Staff"] = {
328372,
},
["Venompiercer"] = {
328380,
328394,
},
["Discharged Anima"] = {
328398,
328399,
},
["Stealthlings"] = {
328400,
328402,
},
["Stealthling"] = {
328403,
},
["Maw Corpses (DNT)"] = {
328405,
},
["Summon Shandris Feathermoon (DNT)"] = {
328407,
328408,
},
["Enveloping Webbing"] = {
328475,
},
["Wormhole Teleport A to B Cover"] = {
328422,
},
["Wormhole Teleport B to A Cover"] = {
328423,
},
["Moonberry Blast"] = {
328430,
},
["Summon: Fearspinner"] = {
328433,
},
["Aura of Intimidation"] = {
328435,
},
["Permanent Stun/Death"] = {
328436,
},
["[DNT] Teleport: Forlorn Respite"] = {
328439,
328440,
335263,
},
["Permanent Drowned/Hanged"] = {
328443,
},
["[DNT] Ping: Mouths of Madness Started"] = {
328444,
},
["Rising Crescendo"] = {
328450,
328451,
},
["Diminuendo"] = {
328452,
},
["Oppression"] = {
328454,
},
["Lifting Chains"] = {
328456,
},
["Permanent Drowned/Impaled"] = {
328457,
334963,
334965,
343650,
343651,
},
["Permanent Impaled/Stun"] = {
328464,
},
["[DNT] Teleport LFG Dungeon: Path of Ascension"] = {
328476,
333914,
336473,
342278,
},
["Eyes on Target"] = {
328477,
328479,
},
["Danse Macabre"] = {
328480,
328485,
328495,
328497,
328500,
330959,
331006,
344181,
347215,
347217,
382528,
393969,
1217068,
1221039,
1221040,
1318836,
1318837,
1318838,
1318840,
1318841,
1318844,
1318960,
1320875,
1320876,
1320877,
1327885,
1327886,
1327887,
1327896,
1327914,
1327928,
1327977,
1328561,
1328562,
1328563,
1328564,
1328566,
1328571,
1328941,
1328942,
1328943,
},
["[DNT] Ping: Tentacles Kill DKs"] = {
328481,
},
["[DNT] Ping: DK Death"] = {
328482,
},
["Kill Credit: Droman Krelnor"] = {
328484,
},
["Invigorating Vapors"] = {
328490,
},
["Faerie Pomander"] = {
328491,
328499,
},
["[DNT] Ping: Baine Recovers"] = {
328502,
},
["Stolen Memories"] = {
328504,
},
["Darkspeaker's Blessing"] = {
328507,
},
["Vorkai War Paint"] = {
328508,
},
["Slumberweb"] = {
328511,
328513,
},
["Gorm Whisperer"] = {
328515,
},
["Summon Shellguard"] = {
328516,
},
["[DNT] Revendreth Anima Cloud"] = {
328517,
},
["Archon's Grace"] = {
328521,
331963,
331965,
332422,
332463,
347460,
},
["Divine Ascension"] = {
329541,
329543,
387560,
},
["Slicing Winds"] = {
328541,
389874,
391731,
397037,
433084,
433088,
433089,
433102,
433104,
433105,
435232,
435233,
435234,
435235,
435237,
435241,
435243,
435244,
435245,
435246,
435247,
435248,
435249,
435250,
435251,
435252,
435253,
435254,
1217407,
1217408,
1217409,
1217410,
1217412,
1217413,
1248946,
},
["Untargetable"] = {
328544,
},
["Statue Collision"] = {
328551,
1237645,
},
["Summon Crusader Renn"] = {
328552,
328554,
},
["Mueh'zala's Forces"] = {
328560,
328594,
333057,
},
["Ambush Phase"] = {
328561,
435506,
},
["Teleport: The Master's Keep"] = {
328562,
},
["Teleport: Sinfall Exterior"] = {
328563,
},
["Ping Crusader Renn"] = {
328564,
328568,
},
["[DNT] Ping: Hidden Knives Complete"] = {
328565,
},
["Summon Quest Boss (DNT)"] = {
328569,
328570,
},
["Maw Explosion (DNT)"] = {
328571,
},
["Blazing Surge"] = {
329515,
},
["Shandris Ping (DNT)"] = {
328577,
},
["Cleanup Area Triggers/Buffs"] = {
328581,
},
["Kyrian Glory"] = {
328582,
328587,
328588,
},
["Brownie Channeling"] = {
328589,
},
["Prance"] = {
328591,
333835,
343932,
344415,
},
["Boogie"] = {
328592,
333836,
343933,
},
["Sashay"] = {
328595,
333837,
343931,
},
["Shimmy"] = {
328596,
333838,
343934,
},
["Restore Power"] = {
328602,
},
["Learn Summon Steward"] = {
328604,
},
["Group Conversation: Ambush 3 Exit [DNT]"] = {
328608,
},
["Tribute Tracking Aura 02"] = {
328609,
},
["Conversation: Boss Spawn [DNT]"] = {
328611,
},
["Conversation: Boss Death [DNT]"] = {
328612,
},
["Sarah test"] = {
328613,
},
["Group Conversation: Ambush Boss Exit [DNT]"] = {
328617,
},
["Conversation: Speed Up [DNT]"] = {
328618,
},
["Ping: Start Boss [DNT]"] = {
328619,
},
["Theotar Diary: Blocker Aura [DNT]"] = {
328621,
},
["Theotar Diary: Kind [DNT]"] = {
328623,
328676,
},
["Theotar Diary: Funny [DNT]"] = {
328624,
328677,
},
["Theotar Diary: Mean [DNT]"] = {
328625,
328675,
},
["Theotar Diary: Flirty [DNT]"] = {
328626,
328678,
},
["Theotar Diary: Serious [DNT]"] = {
328627,
328674,
},
["Theotar Diary: Read 01 [DNT]"] = {
328628,
},
["Theotar Diary: Read 02 [DNT]"] = {
328631,
},
["Theotar Diary: Read 03 [DNT]"] = {
328632,
},
["Theotar Diary: Read 04 [DNT]"] = {
328633,
},
["Pouring Potion"] = {
328640,
328641,
},
["[DNT] Bors Death Ping"] = {
328642,
},
["[DNT] Bors Lich Ping"] = {
328643,
},
["[DNT] Becoming - To Lich or Not To Lich"] = {
328644,
},
["Summon Adrestes"] = {
328647,
},
["Shandris Linger (DNT)"] = {
328649,
},
["Reset Interaction [DNT]"] = {
328650,
},
["[DNT] Yar Ping"] = {
328652,
},
["Burning Fixation"] = {
328654,
328655,
},
["Quest Invisibility 29 (DNT)"] = {
328656,
},
["Smoldering Plumage"] = {
328659,
},
["[DNT] Impact Gormling"] = {
328668,
},
["Improved Roll"] = {
328669,
},
["Hasty Provocation"] = {
328670,
},
["Override Energy Bar Color + Energize (Orange)"] = {
328671,
},
["Theotar Diary: Clear All Writing Quests [DNT]"] = {
328672,
},
["9.0 Oribos intro - Activate Bastion Gate"] = {
328679,
},
["Tribute Tracking Aura 03"] = {
328681,
},
["Cancel Aura Points 0 @ Demon Creator [DNT]"] = {
328683,
357384,
},
["[DNT] Ping Steward 01"] = {
328694,
},
["[DNT] Ping Steward 02"] = {
328695,
},
["[DNT] Ping Steward 03"] = {
328696,
},
["[DNT] Ping Steward 04"] = {
328697,
},
["[DNT] Ping Steward 05"] = {
328698,
},
["[DNT] Ping Steward 06"] = {
328699,
},
["Start Climb"] = {
328700,
},
["9.0 Carry Maldraxxus Bomb"] = {
328701,
},
["Vine Ladder"] = {
328703,
328710,
},
["Scribe"] = {
328706,
},
["Shattering Blink"] = {
328711,
328714,
328715,
328727,
},
["Play RTC: Audience with the Queen"] = {
328713,
328716,
},
["Dome of Ancient Shadow"] = {
328718,
},
["Mortal Dance"] = {
328725,
356608,
},
["Road Medallion"] = {
328730,
},
["Phoenix Embers"] = {
328731,
},
["Fragment of Radiance"] = {
328753,
328754,
},
["Summon a Phoenix"] = {
328739,
},
["Play RTC: Soulbind with Nadjia"] = {
328744,
},
["Kill Credit: Soulbind with Nadjia"] = {
328747,
},
["[DNT] Placeholder: Glittering Falls"] = {
328751,
},
["Anima Acorn Energy Level"] = {
328765,
},
["Anima Absorption"] = {
328793,
},
["Credit: Speak with Moonberry"] = {
328771,
},
["Devouring Ambush"] = {
328773,
},
["Hold Rope"] = {
328775,
},
["Webspinner Song"] = {
328779,
328780,
328782,
},
["Edge of Annhiliation Cosmetic"] = {
328786,
349296,
},
["Carry Soul"] = {
328787,
330043,
},
["Throw Soul"] = {
328788,
},
["[DNT] Teleport: Frozen Throne"] = {
328796,
},
["Worldbreaking Movement Force"] = {
328798,
},
["9.0 Oribos intro - Activate Bastion Gate - Overseer"] = {
328800,
},
["Edge of Annhiliation Movement Force"] = {
328801,
},
["Anima Acorn 01 Empty (DNT)"] = {
328802,
},
["[DNT] Teleport to Middle"] = {
328804,
},
["[DNT] Teleport to Bottom"] = {
328805,
},
["Anima Acorn 01 Full  (DNT)"] = {
328812,
},
["Anima Acorn 02 Empty (DNT)"] = {
328814,
},
["Anima Acorn 02 Full (DNT)"] = {
328816,
},
["Anima Acorn 03 Empty (DNT)"] = {
328817,
},
["Anima Acorn 03 Full (DNT)"] = {
328818,
},
["Anima Acorn 04 Empty (DNT)"] = {
328819,
},
["Anima Acorn 04 Full (DNT)"] = {
328820,
},
["Anima Acorn 05 Empty (DNT)"] = {
328821,
},
["Anima Acorn 05 Full (DNT)"] = {
328823,
},
["Anima Acorn Determiner (DNT)"] = {
328824,
},
["[DNT] Bolvar Stand"] = {
328827,
},
["Ping - Demoralized Soldier"] = {
328828,
328838,
328922,
},
["Acorn Filled (DNT)"] = {
328829,
},
["[DNT] Dummy Interact Aura"] = {
328830,
},
["Reaper's Dance"] = {
328831,
328833,
},
["[DNT] Kill Credit: Chore"] = {
328834,
},
["[DNT] Ping Chore 01"] = {
328835,
},
["Commanding Presence"] = {
328839,
330545,
330546,
355228,
355231,
1305007,
1305008,
},
["Steward Hold Broom (NOT SWEEPING ANIM)"] = {
328841,
},
["[DNT] Cancel Channel Anima (Ritual Bones)"] = {
328843,
},
["Dying Rage"] = {
328846,
},
["Pod Filled (DNT)"] = {
328849,
},
["[DNT] Cancel Revendreth Anima Beam"] = {
328850,
},
["[DNT] Anima Canister Ping"] = {
328851,
},
["Bound by Iron"] = {
328852,
},
["Exsanguinating Bite"] = {
328857,
328887,
328912,
328914,
328915,
},
["Releasing Anima"] = {
328858,
},
["Wake Zayhad"] = {
328862,
328881,
331633,
},
["Cancel Moonberry"] = {
328863,
},
["[DNT] Shard of Domination 01"] = {
328866,
359553,
},
["Creeping Sins"] = {
328884,
},
["[DNT] Shard of Domination 02"] = {
328874,
359554,
},
["[DNT] Shard of Domination 03"] = {
328876,
359555,
},
["[DNT] Shard of Domination 04"] = {
328877,
359556,
},
["Edge of Annhiliation"] = {
328878,
328899,
},
["Dormant -> Wake [DNT]"] = {
328883,
},
["Greater Castigation"] = {
328894,
332871,
},
["Teleport: No Maw"] = {
328886,
},
["[DNT] Shard Base FX"] = {
328888,
359552,
},
["[DNT] Shard of Domination Main"] = {
328892,
359557,
},
["Remornia"] = {
328895,
330871,
378018,
},
["[DNT] Domination Beam"] = {
328896,
},
["Destroy Maldracite"] = {
328905,
},
["Envious Glimmer"] = {
328981,
},
["[DEBUG] Teleport Downstairs"] = {
328907,
},
["Animated Sword"] = {
328916,
},
["Summon Dreamweaver (DNT)"] = {
328918,
328919,
},
["Weapon Rack [DNT]"] = {
328920,
},
["Blood Shroud"] = {
328921,
340036,
343995,
},
["Fae Transfusion"] = {
337441,
},
["Periodic Check Demon Creator Distance (DNT)"] = {
328924,
},
["Discard"] = {
328931,
1218638,
1280594,
1280599,
1280623,
1280653,
1280654,
},
["Follow Its Lead"] = {
328932,
329099,
},
["Summon Dark Magic"] = {
328938,
},
["TEMP MAW RUN"] = {
328943,
},
["[DNT] Necro Zone Ping"] = {
328949,
},
["[DNT] Blood Loss"] = {
328961,
},
["Distance Check (DNT)"] = {
328966,
328967,
328968,
},
["Cancel Dreamweaver (DNT)"] = {
328973,
},
["Animated Speed"] = {
328978,
},
["Hanging Chain [DNT]"] = {
328982,
},
["Zealous"] = {
328983,
328987,
},
["[DNT] Portal Trigger"] = {
328984,
329018,
},
["Standing Portal Visual B"] = {
328990,
},
["Grounded Portal Visual B"] = {
328991,
},
["[DNT] Ping Chore 02"] = {
328992,
},
["[DNT] Ping Chore 03"] = {
328993,
},
["[DNT] Ping Chore 04"] = {
328995,
},
["[DNT] Ping Chore 05"] = {
328996,
},
["[DNT] Ping Chore 06"] = {
328997,
},
["Echoing Sonar"] = {
329002,
329005,
329362,
343022,
},
["General Alver"] = {
329003,
333642,
},
["Signal the Attack"] = {
329006,
},
["Maestro"] = {
329009,
},
["Call Retreat"] = {
329011,
},
["Extracting Memory"] = {
329017,
329019,
329021,
334021,
336568,
336678,
337138,
337366,
337489,
339387,
339568,
339817,
340372,
340387,
},
["Quest Tracker Meatball"] = {
329025,
335483,
},
["[DNT] Maw Dissolve"] = {
329026,
352986,
},
["Missile: Summon Manifestation (Flavor, Level Up) [DNT]"] = {
329029,
},
["Periodic: Cast Missile (Flavor, Level Up) [DNT]"] = {
329030,
},
["Summon Manifestation (Flavor, Level Up) [DNT]"] = {
329031,
},
["Raise Goblet - Dredgers"] = {
329034,
},
["Guillotine <NYI>"] = {
329036,
},
["Bloodrage"] = {
329038,
465211,
},
["Emerald Slumber"] = {
329042,
378424,
},
["Jetpack Cosmetic Jump"] = {
329043,
329050,
329051,
329052,
329053,
},
["Credit/summon maintains: Speak with Moonberry"] = {
329054,
},
["Shadow Mending <NYI>"] = {
329056,
},
["Shrinking Spores"] = {
329059,
},
["Stamina Spores"] = {
329060,
},
["Strengthening Spores"] = {
329062,
},
["Send Event: Flowers placed"] = {
329063,
},
["Credit: Flowers placed"] = {
329064,
},
["Summon: Moonberry"] = {
329067,
},
["Water Walk Cosmetic"] = {
329068,
},
["Distance Check Aura"] = {
329069,
},
["Ping Fae to do Start Text (DNT)"] = {
329071,
},
["Ping Fae to do Leave Combat Text (DNT)"] = {
329072,
},
["Ping Fae to do Death Text (DNT)"] = {
329073,
},
["Gutting Hydra"] = {
329075,
},
["Credit - Nadjia is hiding [DNT]"] = {
329076,
},
["Update Zone Aura After 0.5 Sec (DNT)"] = {
329077,
345054,
},
["Keg Explosion"] = {
329084,
},
["Hazy"] = {
329086,
},
["Hazy Brew"] = {
329087,
},
["Carrying Keg"] = {
329088,
},
["Summon: Frightened Sylvar"] = {
329091,
},
["Maintain: Frightened Sylvar"] = {
329092,
},
["Cancel Frightened Sylvar"] = {
329093,
},
["Cancel Everything on Abandon"] = {
329094,
329403,
},
["Broker Curator Pick Up Orb"] = {
329095,
},
["Broker Picked Up Orb Player Vehicle Record"] = {
329101,
},
["Battle Horn"] = {
329102,
},
["Extinction"] = {
1238764,
1238765,
1238766,
1238774,
1238775,
1245734,
1252455,
},
["[DNT] Pelagos Vehicle Cancel"] = {
329108,
},
["Telekinetic Onslaught"] = {
329109,
329113,
329168,
329170,
329171,
329172,
329258,
1237642,
},
["[DNT] Kleia Vehicle"] = {
329114,
345564,
},
["[DNT] Kleia Vehicle Cancel"] = {
329115,
},
["[DNT] Mikanikos Vehicle"] = {
329117,
345565,
345570,
345571,
345724,
},
["[DNT] Mikanikos Vehicle Cancel"] = {
329118,
},
["Treasure Boss Placeholder"] = {
329119,
},
["Tsunami Relic"] = {
329576,
329579,
330988,
},
["[UNUSED]The Battle for Lordaeron: Unlearned Taxi to Nathanos atop the Gates of Orgrimmar"] = {
329120,
},
["Teleport: Chalice District"] = {
329125,
},
["Escaped"] = {
329126,
},
["Portal to Ardenweald"] = {
329128,
462480,
},
["Portal to Revendreth"] = {
329130,
1251565,
},
["Anima Expulsion"] = {
335721,
},
["Portal to Oribos"] = {
329132,
329135,
332557,
359412,
361238,
},
["[DNT] Bron Pet"] = {
329133,
},
["Drop Seed of Extinction"] = {
329134,
},
["[DNT] Start Encounter"] = {
329138,
329159,
329160,
343896,
343899,
343900,
343902,
343904,
343906,
343907,
343908,
343909,
343910,
},
["Harvest Key"] = {
329140,
},
["Maintain: Chasing Spriggans"] = {
329141,
329148,
329150,
329152,
},
["Summon: Chasing Spriggans"] = {
329143,
329149,
329153,
329154,
},
["Cancel Chasing Spriggans"] = {
329144,
},
["Soulwrought Studs"] = {
329146,
},
["Animate Guardian"] = {
329151,
},
["Cover Maintain: Chasing Spriggans"] = {
329155,
},
["Teleport Cover"] = {
329157,
},
["Essence Rain"] = {
329162,
329164,
},
["Facing The Consequences"] = {
329176,
},
["Carrying Shard"] = {
329185,
329254,
329255,
329257,
361730,
361813,
361822,
361825,
},
["Baleful Resonance"] = {
329204,
329206,
329231,
},
["Unbound Fortitude"] = {
329207,
},
["Lure Gormling"] = {
329209,
},
["Voracious Culling Blade"] = {
329213,
329214,
},
["Slime Lunge"] = {
329215,
329216,
329217,
330026,
},
["Staff Orders Done [DNT]"] = {
329218,
},
["Ping Faun [DNT]"] = {
329219,
},
["Create Guest List Item [DNT]"] = {
329229,
},
["Credit - Elevator Used [DNT]"] = {
329230,
},
["Command Vorpalia"] = {
329235,
},
["Commanding Vorpalia"] = {
329236,
},
["Mask of Sheer Terror"] = {
329237,
},
["Volatile Phantasm"] = {
329241,
329242,
},
["Root of Extinction"] = {
329243,
329769,
329982,
},
["Moonberry Ping Self"] = {
329259,
},
["Oribos - Portal Between Floors - UP - South"] = {
329261,
},
["Portal between Floors"] = {
329265,
347653,
347656,
},
["Misshapen Mirror"] = {
329268,
},
["[DNT] Play Conversation"] = {
329269,
330878,
359479,
359785,
361129,
361325,
361861,
363802,
363930,
363931,
364054,
364055,
364057,
364067,
364071,
364081,
365077,
365078,
365280,
367957,
367958,
368006,
368705,
368711,
368753,
368827,
368886,
369122,
371661,
373695,
373696,
373718,
373848,
373849,
374072,
374434,
374838,
374970,
377627,
383322,
383449,
383456,
384107,
386234,
389109,
389110,
394380,
414329,
418406,
421347,
434535,
435540,
435541,
440700,
440897,
441905,
470570,
470704,
470773,
1249264,
1250237,
1279017,
1279055,
1279388,
1279389,
1279390,
1281315,
1287158,
1288556,
1288827,
1320857,
},
["[DNT] Credit: Shard 01"] = {
329270,
},
["[DNT] Credit: Shard 02"] = {
329271,
},
["[DNT] Credit: Shard 03"] = {
329272,
},
["[DNT] Credit: Shard 04"] = {
329273,
},
["Shrieking Flagon"] = {
329275,
329277,
329278,
347335,
},
["Credit - Other Books Found [DNT]"] = {
329279,
},
["[DNT] Event: Frozen Throne Phase Reset"] = {
329280,
},
["Revendreth Alpha Capper"] = {
329282,
},
["Umbral Ear Trumpet"] = {
329283,
},
["Credit - Book A (Divine) Found Credit  [DNT]"] = {
329285,
},
["Credit - Book B (Logic) Found Credit  [DNT]"] = {
329286,
},
["Credit - Book C (Varietals) Found Credit  [DNT]"] = {
329287,
},
["Music of Bastion"] = {
344893,
344894,
344895,
344896,
344897,
},
["Kyrian Harp"] = {
329290,
},
["Kyrian Instruments: Benevolent Gong"] = {
329291,
},
["Vorpal Blades"] = {
329292,
329297,
329311,
},
["Vorpal Wound"] = {
329293,
},
["Dummy - Only Peaceful"] = {
329294,
},
["Gluttonous Miasma"] = {
330578,
332900,
},
["Dread Wrath"] = {
329296,
},
["Pandemonium Loop"] = {
329300,
},
["Anima Volley"] = {
329301,
},
["Vorpal Blades Sword Cosmetic"] = {
329302,
},
["Vorpal Blade Cover"] = {
329303,
},
["Statue Tribute Tracking Aura 001 - Vestibule of Eternity"] = {
329313,
},
["Vorpal Blade"] = {
329315,
},
["Dreamtenders Move (DNT)"] = {
329317,
},
["Feign Death (Sitting)"] = {
329320,
},
["Shattered Anima"] = {
329323,
},
["Receive Animacone (DNT)"] = {
329327,
329342,
},
["Dredger Mucking 101"] = {
329329,
},
["Gibbering Skull"] = {
329335,
},
["The Jailer's Fury"] = {
329338,
329339,
},
["Copy Item Visuals Example"] = {
329341,
},
["Finished Infusing (DNT)"] = {
329343,
},
["Credit: Speak with Korenth"] = {
329344,
},
["Signet of Tormented Kings"] = {
329345,
347829,
382949,
382950,
},
["Harmonious Harp"] = {
329348,
329354,
329472,
},
["No Drinking [DNT]"] = {
329355,
},
["Overburdened [DNT]"] = {
329359,
},
["Scoreboard [DNT]"] = {
329363,
},
["[INTERNAL, DNT] Blood Full"] = {
329371,
},
["[INTERNAL, DNT] Blood Empty"] = {
329372,
},
["Credit: Speak with Corl"] = {
329389,
},
["Credit: Speak with Corl 2"] = {
329390,
},
["Stalker's Trap"] = {
329392,
329393,
},
["Pandemonium"] = {
387509,
},
["Credit: Speak with Upset Sylvar"] = {
329399,
},
["Credit: Examine Elder"] = {
329400,
},
["Black Rain"] = {
329409,
339908,
341460,
},
["Maintain: Upset Sylvar"] = {
329405,
},
["Summon: Upset Sylvar"] = {
329406,
},
["Cancel Upset Sylvar"] = {
329408,
},
["Cancel Phase Shift & Despawn"] = {
329412,
331832,
},
["Death Harvester"] = {
329416,
329417,
359117,
},
["The Lost of Art of Mirrors"] = {
329427,
},
["Scales of Trauma"] = {
329428,
329429,
},
["Voracious Lethargy"] = {
329449,
},
["Drop Plate [DNT]"] = {
329451,
},
["Ogundimu's Fist"] = {
329452,
329454,
},
["Opening Rift"] = {
329461,
329462,
329463,
329464,
345031,
348402,
},
["[DNT] Ritual Stance"] = {
329476,
},
["Carrying Dishes"] = {
329477,
},
["Singing Stones of Battle"] = {
329482,
},
["Singing Stones of Courage"] = {
329483,
},
["Singing Stones of Intimidation"] = {
329484,
},
["Singing Stones of Bravery"] = {
329485,
},
["Singing Stones of Terror"] = {
329486,
},
["Ardenweald Covenant Ability"] = {
329487,
},
["Singing Stones of Unnerving"] = {
329488,
},
["Singing Stones"] = {
329489,
},
["Life Barrier"] = {
329510,
},
["Swift Slash"] = {
329516,
},
["Deadened Earth"] = {
329534,
},
["Proc"] = {
329535,
329546,
},
["Rotbriar Sprout"] = {
329540,
329548,
},
["Essence of the Ancestors"] = {
329537,
},
["Astral Bulwark"] = {
329538,
377933,
},
["Fooled you!"] = {
329562,
},
["Summon Essence Font"] = {
329565,
},
["Flames of the Cauldron"] = {
329572,
378266,
},
["Vial of Soothing Waters"] = {
329573,
},
["Bottle of Swirling Maelstrom"] = {
329580,
350121,
},
["Toast Guest"] = {
329581,
},
["Throw Fragment"] = {
384279,
},
["Create Brewfest Beer Pretzel"] = {
329583,
},
["Kill credit and send swap event 1"] = {
329587,
},
["Fragments of Obscurity"] = {
329588,
},
["Elemental Core"] = {
329590,
329591,
329592,
},
["Send swap event 2"] = {
329594,
},
["Leeching Lilypad"] = {
329595,
330512,
},
["Charge Detonated"] = {
329600,
},
["Stirred Up"] = {
329610,
},
["Aggro Conversation"] = {
329614,
},
["Leave Combat Conversation"] = {
329616,
},
["The Jailer's Directive"] = {
329628,
},
["Fixate Ping Spell"] = {
329629,
},
["Darkwing Assassin"] = {
329630,
330340,
330341,
330342,
},
["Transform: Darkwing Assassin"] = {
329631,
330343,
330344,
330345,
},
["Light-Infused Egg"] = {
329632,
},
["Hunting Talons"] = {
329635,
329642,
},
["Hardened Stone Form"] = {
329636,
329808,
},
["Soul Sapper"] = {
329645,
},
["Riding Vehicle 1"] = {
329653,
},
["[DNT] Missteps Lich Ping"] = {
329658,
},
["Anima-tinged Bite"] = {
329672,
},
["Ping - Soldier Talk"] = {
329683,
},
["Wailing Visage"] = {
329689,
},
["Draka's Battlehorn"] = {
350536,
350537,
350539,
350540,
350546,
355358,
},
["Gravimetric Scrambler"] = {
329692,
330742,
339672,
341765,
},
["Enduring Spirit"] = {
329693,
},
["GGO - FX Test Beam"] = {
329694,
},
["Begin the Chorus"] = {
329697,
},
["Weighty Swipe"] = {
329698,
},
["Dread Orb"] = {
329703,
329704,
},
["Creeping Tendrils"] = {
329707,
329709,
},
["Crimson Chorus"] = {
329807,
344803,
344820,
},
["Dread Orb Targeting"] = {
329712,
},
["\"Origins\" Dreamer Conversation"] = {
329713,
},
["Free Enslaved Construct"] = {
329714,
},
["\"Future\" Dreamer Conversation"] = {
329715,
},
["Darkwing Aggressor"] = {
329716,
342300,
342303,
342304,
},
["Transform: Darkwing Aggressor"] = {
329717,
342302,
342305,
342306,
},
["Moonberry's News (DNT)"] = {
329721,
},
["Rimeblood"] = {
329726,
},
["Stoneshape"] = {
329727,
},
["Untaintable Waters"] = {
329732,
329767,
},
["Partial Reconstruction"] = {
329766,
},
["Chains of Devastation"] = {
329768,
329771,
329772,
336736,
336737,
},
["Pointed Courage"] = {
335171,
335172,
},
["Devourer Rift"] = {
329782,
},
["Deathseer's Whip"] = {
329789,
347646,
},
["Hysterical Teleport"] = {
329790,
329871,
},
["Jetpack On"] = {
329792,
},
["Mawrats on Ice"] = {
329793,
329794,
},
["Covenant Empower (DNT)"] = {
329795,
329876,
},
["String of Fangs and Talons"] = {
329796,
},
["Spawn Defenders"] = {
329797,
},
["Deeptremor Stone"] = {
329798,
},
["Circlet of Weeds"] = {
329799,
},
["Steelwood Slab"] = {
329800,
},
["Moon-Spirit Essence"] = {
329802,
},
["Plague-Hardened Hide"] = {
329803,
},
["Wind Drift"] = {
329804,
},
["Shield of Spirits"] = {
329805,
329806,
},
["Spike of the Ice Guardian"] = {
329811,
329814,
},
["[DNT] Viren Ping"] = {
329812,
},
["[DNT] Kill Credit: Chest 1"] = {
329813,
},
["Affinity Stones"] = {
329815,
334586,
334596,
334597,
334598,
},
["Flowing Streams"] = {
329817,
},
["Wings Cosmetic"] = {
329819,
},
["Bastion Arena PvP Reaction Trigger"] = {
329820,
},
["PvP Bastion Arena Death Bell  (Sound Only)"] = {
329821,
},
["[DNT] Random FX"] = {
329822,
329823,
},
["Animate Crossbow"] = {
329825,
},
["[DNT] Summon Jaina Tornado"] = {
329826,
},
["Standing Portal Visual C"] = {
329829,
},
["Grounded Portal Visual C"] = {
329830,
},
["Seeds of Extinction"] = {
340787,
},
["Anima Scoop"] = {
329837,
},
["Stake"] = {
329842,
329881,
329882,
329884,
},
["Detection Safety"] = {
329854,
},
["[DNT] Jaina Tornado Visual"] = {
329856,
},
["Deathseer's Satchel"] = {
329857,
},
["GGO - Test Decal"] = {
329859,
},
["Overwhelming Depression"] = {
329867,
},
["Shadowgrasp Totem"] = {
331532,
},
["Arcane Whirlwind"] = {
329874,
},
["Release Chain"] = {
329880,
},
["Blackened Boulder"] = {
329883,
329886,
},
["[DNT] Test"] = {
329891,
373355,
418250,
430110,
438001,
464459,
465327,
465876,
466293,
1223990,
1226309,
1230329,
1255782,
1264092,
1283963,
},
["[DNT] Jaina Precast"] = {
329892,
},
["[DNT] Arcane Explosion"] = {
329893,
329894,
},
["Port to Oribos"] = {
329911,
},
["Port to Bastion"] = {
329932,
},
["Port to Maldraxxus"] = {
329935,
},
["Deathseer Choker"] = {
329937,
329941,
},
["Port to Ardenweald"] = {
329942,
},
["Port to Revendreth"] = {
329945,
},
["Dimensional Tear Clear Active Portals"] = {
329947,
},
["Port to the Maw"] = {
329948,
353627,
},
["Blood of Heroes"] = {
329949,
329950,
},
["Training Complete"] = {
329954,
},
["Cancel Basalt Form"] = {
329956,
},
["Cancel Granite Form"] = {
329957,
},
["Petrus Ring"] = {
329959,
},
["Lycara's Bargain"] = {
329960,
329961,
},
["Furious Spirits"] = {
329962,
},
["Deathseer's Reins"] = {
329963,
},
["Oath of Druids"] = {
329968,
},
["Sylvatican Charm"] = {
329969,
},
["Orbit Breaker"] = {
329970,
383197,
1303480,
},
["[Internal, DNT] Cower Safety Infinite"] = {
329979,
},
["Client Scene Check (DNT)"] = {
329980,
},
["Movement Force Immunity Dummy"] = {
329981,
},
["Rock Claw"] = {
329985,
},
["Saronite Ore"] = {
329988,
},
["Craggy Swipe"] = {
329990,
},
["Vorpal Blades Boss Periodic"] = {
329993,
},
["Living Enemies Check"] = {
329995,
},
["Dredger Servant"] = {
330002,
330107,
330139,
330294,
},
["Catch Player (DNT)"] = {
330007,
},
["Successful Dunk"] = {
330009,
},
["Souls Small Placeholder"] = {
330015,
330017,
330018,
},
["Blocker Aura: Random Actions [DNT]"] = {
330028,
},
["Steward's Silver Key"] = {
330032,
},
["Command: Massacre"] = {
330041,
330042,
},
["Soulguard Braziers"] = {
330046,
},
["Ping Guests"] = {
330047,
},
["Cosmetic Hanging Chain"] = {
330050,
331278,
},
["Activate Brazier [DNT]"] = {
330051,
},
["Ride Stag (DNT)"] = {
330052,
330054,
332776,
},
["Ping Dredger [DNT]"] = {
330053,
},
["Slammed!"] = {
330055,
},
["[DNT] Hold Runeblade"] = {
330070,
},
["Weapon Tracker"] = {
330075,
},
["Unbound Changeling"] = {
330131,
330729,
330730,
330748,
330761,
330762,
330764,
330768,
},
["Statue Tribute Tracking Aura 002 - Annaros"] = {
330083,
},
["Requesting Service"] = {
330084,
},
["Needs Food"] = {
330086,
},
["Needs Drink"] = {
330087,
},
["Decrease Happiness"] = {
330093,
},
["Allow Slam"] = {
330094,
},
["Vorkai Posessed Feign Death (DNT)"] = {
330097,
},
["Charge (DNT)"] = {
330108,
330121,
},
["[DNT] Ping: Weapon Rack"] = {
330109,
},
["Transform: Dredger Servant"] = {
330110,
},
["Serve Food"] = {
330113,
},
["Hittin Ya"] = {
330117,
},
["Acquire Left Gem"] = {
330119,
},
["Kill Credit: Happiness"] = {
330122,
330276,
347778,
},
["Serve Drink"] = {
330123,
1228185,
1240300,
},
["Statue Tribute Tracking Aura"] = {
330124,
330732,
330930,
331020,
331025,
331394,
331397,
331424,
331682,
344036,
},
["Acquire Right Gem"] = {
330125,
},
["Relic of the Past I"] = {
330134,
330144,
330149,
330154,
330159,
330164,
330169,
330174,
330180,
330186,
330191,
330196,
330201,
330206,
330211,
330216,
330222,
330227,
330232,
330237,
330242,
330247,
330252,
330257,
},
["Resolve"] = {
330136,
1222417,
1227958,
1246354,
},
["Relic of the Past II"] = {
330140,
330145,
330150,
330155,
330160,
330165,
330170,
330175,
330181,
330187,
330192,
330197,
330202,
330207,
330212,
330218,
330223,
330228,
330233,
330238,
330243,
330248,
330253,
330258,
},
["Relic of the Past III"] = {
330141,
330146,
330151,
330156,
330161,
330166,
330171,
330176,
330183,
330188,
330193,
330198,
330203,
330208,
330213,
330219,
330224,
330229,
330234,
330239,
330244,
330249,
330254,
330259,
},
["Relic of the Past IV"] = {
330142,
330147,
330152,
330157,
330162,
330167,
330172,
330177,
330184,
330189,
330194,
330199,
330204,
330209,
330214,
330220,
330225,
330230,
330235,
330240,
330245,
330250,
330255,
330260,
},
["Relic of the Past V"] = {
330143,
330148,
330153,
330158,
330163,
330168,
330173,
330178,
330185,
330190,
330195,
330200,
330205,
330210,
330215,
330221,
330226,
330231,
330236,
330241,
330246,
330251,
330256,
330261,
},
["Heart of the Deathseer"] = {
330179,
},
["Call RTC: Move Into Combat Phase 2 [DNT]"] = {
330265,
},
["Kael'thas Prison: Beams [DNT]"] = {
330266,
344833,
344839,
},
["Call RTC: Move Into Combat Phase 2 - Credit [DNT]"] = {
330267,
},
["Call RTC: Move Out of Combat Phase 2 [DNT]"] = {
330268,
},
["Muck Rat"] = {
330270,
},
["Kael'thas Prison: Chain Hands [DNT]"] = {
330272,
},
["Notice Muck Rat"] = {
330273,
},
["Lycara's Sash"] = {
330274,
},
["Kill Credit: Kael'thas Released [DNT]"] = {
330277,
},
["Kael'thas Prison: Self [DNT]"] = {
330278,
},
["Souls Placeholder"] = {
330282,
},
["Gaze of the Breaker"] = {
330285,
},
["Despawn Summoned Units"] = {
330288,
},
["Frost Remnant"] = {
330296,
},
["Anima Traversal"] = {
330297,
},
["[DNT] Delete Armor on Abandon"] = {
330300,
},
["[DNT] Ping - Thales"] = {
330302,
330310,
330311,
},
["Kneel + Bow"] = {
330303,
},
["Kael'thas Prison: Break Out [DNT]"] = {
330304,
330313,
},
["Bounced"] = {
330305,
330309,
1216693,
},
["[DNT] Left Chain"] = {
330308,
},
["[DNT] Right Chain"] = {
330314,
},
["Splintered Earth"] = {
330316,
330317,
330318,
330319,
},
["Hurry!"] = {
330320,
},
["Inscrutable Quantum Device"] = {
330363,
},
["Torrential Gust"] = {
330324,
},
["[DNT] Soul Siphon"] = {
330333,
346364,
346367,
346450,
355622,
},
["Enter Combat"] = {
330336,
},
["Area Smoke [DNT]"] = {
330339,
},
["[DNT] Torture Soul"] = {
330358,
},
["[DNT] Attack Soul"] = {
330362,
330365,
330369,
},
["Sense Souls"] = {
330375,
},
["Cosmetic - Stealth ReadyCrossbow Breakable (Out of Combat)"] = {
330381,
},
["Guardian's Cudgel"] = {
330383,
346052,
381819,
},
["In Forbidden Library Area [DNT]"] = {
330384,
},
["Bleeding Swipe"] = {
330400,
},
["Blinding Ash"] = {
330402,
},
["[DNT] Ping - Abom"] = {
330413,
},
["Fleshripper Leash"] = {
330414,
},
["Fly Test"] = {
330431,
},
["Disolve Main Hand"] = {
330439,
},
["Silencing Cry"] = {
330440,
},
["[DNT] Maw Channel Omni"] = {
330444,
},
["Drain Nightseed (DNT)"] = {
330446,
},
["Ripping Strike"] = {
330457,
},
["Physical Ground Crack"] = {
330459,
},
["Drust Magic Leak (DNT)"] = {
330465,
},
["Gate Aura"] = {
330463,
339627,
},
["[DNT] Thales - Ping END"] = {
330464,
},
["Prophecy of Death"] = {
330473,
330474,
},
["Jump Charge \"Knockback\""] = {
330476,
},
["Instakill Zone"] = {
330489,
},
["Gargoyle Grab"] = {
330491,
},
["In the Shadows"] = {
330495,
},
["[DNT] Death Plane P2"] = {
330498,
},
["[DNT] Ping: \"Draw Out the Darkness\" Started"] = {
330503,
},
["Kali - Test Enchant Weapons"] = {
330504,
},
["Summon Korayn"] = {
330505,
330506,
330979,
},
["Love Bug"] = {
330509,
},
["Rescue Soul"] = {
331627,
341826,
342615,
363049,
363066,
},
["Harvesting Hook Land"] = {
330516,
},
["Bound Soul: Venthyr [DNT]"] = {
330519,
344827,
},
["Harvesting Hook Visual"] = {
330520,
},
["Soul Ritual: Soul to Well (Kael'thas) [DNT]"] = {
330522,
},
["Armored Plating"] = {
330526,
357295,
},
["Fire Devourer Missile Cover"] = {
330527,
},
["Eat Venthyr"] = {
330528,
},
["Kyrian Javelin"] = {
330529,
},
["Cancel Summon Korayn"] = {
330531,
},
["Jagged Quarrel"] = {
330532,
},
["Validated Quest Completed"] = {
330538,
},
["Stone Tier 3"] = {
330541,
},
["[DNT] Anima Ward"] = {
330543,
},
["[DNT] Escaping Soul"] = {
330547,
},
["[DNT] Stun Thrall"] = {
330549,
},
["9.0 Carry Maldraxxus Kyrian Shield"] = {
330550,
},
["Spellweaver's Mojo"] = {
330551,
},
["Listen Up!"] = {
330552,
330554,
},
["Frosty Shard"] = {
330553,
},
["Soul Ritual: Manifestation to Soul (Kael'thas) [DNT]"] = {
330557,
},
["Kou"] = {
330564,
},
["Koa"] = {
330567,
},
["Spinal Tap"] = {
330582,
330587,
},
["Deathbolt Rift"] = {
330571,
347855,
},
["[DNT] Channel on Baine"] = {
330570,
},
["Followed by Hipokos"] = {
330575,
},
["Hipokos"] = {
330576,
},
["Trained Eyes"] = {
330577,
},
["Fire Juggler"] = {
330579,
},
["Bloodbound"] = {
330580,
},
["Bloodbound [UNUSED]"] = {
330581,
},
["Holding Animacone, 1 (DNT)"] = {
330591,
},
["Ping - Kua and Kou"] = {
330585,
},
["River Soul Random Bark"] = {
330589,
},
["Death Tempest"] = {
330606,
342941,
360708,
},
["Hand of Destruction"] = {
330613,
330622,
330625,
330649,
337854,
337855,
361786,
361787,
361791,
},
["No Gurney"] = {
330620,
},
["Trapped (DNT)"] = {
330623,
},
["Vile Eruption Front Precast"] = {
330626,
},
["Summon Giant"] = {
330628,
330629,
330645,
},
["Gravity Dynamo"] = {
330630,
350234,
},
["Hunter's Strike"] = {
330633,
330679,
330680,
330684,
345313,
435085,
435091,
},
["Both Ends Rear Precast"] = {
330637,
},
["Alluring Cheese"] = {
330638,
},
["Teleporting Roots"] = {
330639,
330644,
},
["Convocation of Grief"] = {
330686,
330869,
330870,
330872,
344850,
},
["Cosmetic - Combat Wound Loop - Breakable"] = {
330651,
},
["Bottle of Moonshine"] = {
330652,
},
["Cloak of Thorns"] = {
330653,
},
["Writings of Lycara"] = {
330657,
330658,
330661,
330662,
330663,
},
["Cosmetic - Hold Lantern - Breakable (Venthyr, Right Hand)"] = {
330660,
},
["Lycara's Twig"] = {
330666,
330668,
},
["Cosmetic - Hold Lantern - (Venthyr, Right Hand)"] = {
330667,
},
["Curious Bramblepatch"] = {
330670,
},
["Remote Sheep Detonator"] = {
330671,
330674,
},
["Blood-Tinged Teeth"] = {
330672,
330673,
},
["Teleport (Exit Vehicle) [DNT]"] = {
330688,
},
["Fire Venthyr Missile Cover"] = {
330690,
},
["Ride (Tauren) [DNT]"] = {
330691,
347764,
},
["Mounting Fear"] = {
330701,
330727,
},
["Ping Wracked Scout"] = {
330707,
},
["Drop Prey"] = {
330710,
330719,
330731,
330791,
331113,
331919,
},
["Earsplitting Shriek"] = {
330711,
330712,
330713,
336005,
345936,
},
["Learn Transmog Illusion"] = {
330714,
},
["Eat Venthyr Cover"] = {
330715,
},
["Steal Spear"] = {
330717,
},
["9.0 Maw - Outdoor - Impossible Burden - Passenger - Aura"] = {
330728,
},
["Make Key Active [DNT]"] = {
330735,
},
["Runecarver Starting State (DNT)"] = {
330750,
},
["Drust Magic Dissipate (DNT)"] = {
330758,
330760,
},
["Summon Niya  (DNT)"] = {
330769,
},
["Summon Niya (DNT)"] = {
330771,
331841,
},
["Lich's Phylactery"] = {
330952,
},
["Inner Turmoil"] = {
330776,
330777,
330778,
330799,
},
["Aerial Strikes"] = {
330795,
330808,
330811,
},
["[DNT] Mawsworn Lance Visual"] = {
330796,
},
["Cosmetic Channel Behavior"] = {
330797,
},
["[DNT] Kyrian Assault"] = {
330800,
334181,
335067,
},
["Kill Credit: Broken Mirror Restored"] = {
330809,
},
["Ghost Step"] = {
330817,
1238129,
},
["Teleport: Forgotten Chamber"] = {
330818,
},
["Teleport: Shrouded Asylum"] = {
330819,
},
["Summon Skoldus"] = {
330832,
},
["Summon Entrance"] = {
330844,
},
["Overloaded Conduits"] = {
330847,
},
["Wrong Moves"] = {
347218,
347219,
},
["Creeping Freeze"] = {
330855,
330860,
},
["Tricks of the Wild Hunt"] = {
330856,
},
["Summon Fly-Out Bat"] = {
330857,
},
["Exit Dungeon"] = {
330865,
330866,
345721,
345723,
},
["Tear Soul"] = {
330880,
},
["Remornia P3 Transition"] = {
330881,
330882,
330885,
},
["[DNT] Sneaky"] = {
330883,
},
["Ekphoras Emerge"] = {
330886,
},
["[DNT] Ping - Mevix"] = {
330887,
},
["Summon Kaal Image"] = {
330892,
},
["Fake Piercing Blur"] = {
330893,
},
["Teleport to the Top"] = {
330902,
343197,
},
["Rootwood Scarab"] = {
330904,
},
["Theater of Pain - Teleporter to the Top Cosmetics"] = {
330908,
},
["Corrupt Magic"] = {
335511,
335536,
},
["Draught of Midnight Blazes"] = {
330915,
330916,
},
["Send Kill Messages to Flyers"] = {
330917,
},
["Summon Brute"] = {
330918,
},
["Enraged Mask"] = {
342870,
342871,
},
["Corrupt Magic Burst"] = {
330922,
},
["Cosmetic - Explode, then Burn (4 seconds) (Small)"] = {
330925,
},
["[DNT] Cancel Kyrian Assault"] = {
330928,
},
["Hampering Strike"] = {
330940,
},
["Icy Rift"] = {
330954,
},
["Great Moves"] = {
330960,
},
["Dancing Fools"] = {
330964,
346826,
346827,
346830,
346846,
346856,
},
["Castellan's Cadre"] = {
330965,
346788,
346795,
346796,
},
["Jump off Pedestal"] = {
330974,
},
["Bounding Shroom"] = {
330975,
331028,
331029,
331030,
331031,
336328,
336332,
336334,
342083,
344442,
},
["Bounding Spores"] = {
330976,
336326,
},
["Draining (DNT)"] = {
330977,
331053,
},
["Dredger Servants"] = {
330978,
},
["Purge Pride"] = {
330980,
},
["Theater of Pain Abom Small RP Jump Charge"] = {
330981,
},
["Set Myskia Taplist"] = {
330983,
},
["GGO - Test Spell - Dissolve"] = {
330985,
},
["Saving"] = {
330987,
},
["Smooth Phase"] = {
330990,
},
["Temp Phase Aura"] = {
330991,
},
["Summon Salvaged Praetor"] = {
330994,
330995,
},
["Summoned Salvaged Praetor - Abandon Vehicle"] = {
330996,
342879,
},
["Return to the Floor"] = {
331004,
},
["Manifest Dread"] = {
331017,
331018,
331019,
},
["Lady Inerva Darkvein"] = {
331022,
},
["Beckon Sinner"] = {
331023,
331391,
},
["Salvaged Praetor"] = {
331024,
331099,
},
["[DNT] Generic - Dark Kyrian Beam Channel Reverse on Stalkers"] = {
331027,
},
["Vehicle: Fake Treasure Chest [DNT]"] = {
331033,
},
["Missile: Summon Treasure Chest [DNT]"] = {
331037,
},
["Summon Treasure Chest [DNT]"] = {
331038,
},
["Anim Replacement - Walk over Run"] = {
331039,
},
["Read Floating Necromancy Book [DNT]"] = {
331040,
341438,
356368,
},
["Destroy All Books (JDA)"] = {
331041,
},
["Emote Hiss"] = {
331043,
},
["Just Act Natural: Quest Abandon [DNT]"] = {
331049,
},
["Hide Missiles (DNT)"] = {
331050,
},
["Anima Dispersion (DNT)"] = {
331051,
},
["Mark of Humility: WMO Exit [DNT]"] = {
331055,
},
["You Go First: WMO Exit [DNT]"] = {
331056,
},
["Heart Destroy (DNT)"] = {
331057,
},
["Mark of Knowledge: WMO Exit [DNT]"] = {
331060,
},
["Cancel Personal Phase Trigger"] = {
331062,
},
["Bursting Plumage"] = {
331066,
},
["Trainee"] = {
331070,
331071,
331073,
331074,
331075,
331076,
331077,
331078,
331079,
331080,
331081,
331082,
331086,
331087,
331088,
331089,
331090,
331091,
331092,
331093,
331094,
331095,
331096,
331097,
},
["Death's Breath"] = {
331084,
},
["[DNT] Ping - Sharrex and Malkrex"] = {
331100,
},
["Summon Blademaster Mevix"] = {
331101,
},
["Summon Secutorr Mevix"] = {
331102,
},
["Soulfused Construct - Abandon Vehicle"] = {
331104,
345041,
},
["Soulfused Construct"] = {
331105,
331106,
331107,
331208,
332280,
},
["Slimy Coating"] = {
331108,
331479,
446483,
452133,
1233890,
},
["Cancel Soulweb"] = {
331112,
},
["Essence of Ardenweald"] = {
331114,
331117,
331119,
331120,
341086,
341089,
341166,
},
["Cosmetic - Drink Breakable (Venthyr Chalice) VISUAL BROKEN DO NOT USE"] = {
331115,
},
["Hold Chalice(Simple) - Venthyr [DNT]"] = {
331116,
},
["Razor Hill Report"] = {
331118,
},
["Dranosh'ar Blockade Report"] = {
331121,
},
["Manifest Wrath"] = {
331129,
331130,
331131,
},
["Vine Trick"] = {
331132,
331142,
331723,
},
["Mod Scale 180%"] = {
331136,
},
["Breaking Down Barriers"] = {
331138,
334135,
},
["[DNT] Ping: Out of Formation"] = {
331141,
},
["Apply Personal Phase"] = {
331144,
},
["Have Killed a Boggart"] = {
331147,
},
["Torment: Eye of Skoldus"] = {
331148,
331226,
331228,
331229,
},
["Torment: Fracturing Forces"] = {
331149,
331175,
331176,
331219,
},
["Torment: Breath of Coldheart"] = {
331151,
},
["Cascading Retribution"] = {
331152,
331157,
331234,
},
["Torment: Mort'regar's Echoes"] = {
331153,
},
["Torment: Might of the Upper Reaches"] = {
331154,
},
["Dark Strength"] = {
331155,
331156,
},
["Traumatic Power"] = {
331160,
},
["Big Blue Fist"] = {
331161,
331163,
},
["Cancel Boggart Aura"] = {
331164,
},
["Kill Credit: Collector Location"] = {
331167,
},
["Kill Credit: Old Gate Location"] = {
331168,
},
["Consumption Prefight Visual"] = {
331169,
},
["Far Watch Post Report"] = {
331171,
},
["Falling FX"] = {
331178,
},
["Piercing Scope"] = {
331183,
342707,
},
["Bone Barbs"] = {
331185,
},
["See Stealthed"] = {
331189,
424301,
},
["Glamour"] = {
331191,
333755,
},
["Scaredy Rat"] = {
331194,
331195,
331196,
},
["Soulforge Embers"] = {
331197,
},
["|CFF34ccebMessy|R"] = {
331198,
332259,
},
["|CFF34ccebClean|R"] = {
331199,
332260,
},
["|CFFdb453dSafe|R"] = {
331200,
332261,
},
["|CFFdb453dDangerous|R"] = {
331201,
332262,
},
["|CFF1b8729Humble|R"] = {
331202,
332263,
},
["|CFF1b8729Decadent|R"] = {
331203,
332264,
},
["|CFFfbdd52Relaxing|R"] = {
331204,
332266,
},
["|CFFfbdd52Exciting|R"] = {
331205,
332267,
},
["|CFFfb95ffCasual|R"] = {
331206,
332268,
},
["|CFFfb95ffFormal|R"] = {
331207,
332269,
},
["Heedless Charge"] = {
331212,
339067,
339068,
339069,
1217300,
1217301,
1217302,
},
["Adjust World State: Timer (JDA)"] = {
331221,
},
["Entombed"] = {
331225,
395798,
},
["Demonic Resolve"] = {
331227,
},
["[DNT] Kyrian AoE Heal"] = {
331231,
352521,
},
["[DNT] Generic - Flying Kyrian Channel Omni (Maw)"] = {
331233,
},
["Malfunctioning..."] = {
331239,
331244,
331247,
331326,
469575,
},
["Deep Connection"] = {
342079,
},
["Echo of Carnage Spell Picker"] = {
331252,
},
["Kleia's Perspective"] = {
331259,
},
["[DNT] Spell Override"] = {
331260,
},
["First Totem Conversation"] = {
331261,
},
["Second Totem Conversation"] = {
331262,
},
["Third Totem Conversation"] = {
331264,
},
["Fourth Totem Conversation"] = {
331265,
},
["Anima Beacon"] = {
331266,
},
["[DNT] Phase Shift Aura"] = {
331267,
},
["Nathanos Finale"] = {
331268,
},
["Kill Credit: Redelav Location"] = {
331272,
},
["Kill Credit: Chalice Location"] = {
331273,
},
["Unbreakable Guard"] = {
331275,
},
["Jump Back Point 01"] = {
331276,
},
["Jump Back Point 02"] = {
331277,
},
["Test Script (DNT)"] = {
331280,
331327,
426143,
},
["Bursting Tar"] = {
331287,
},
["Soul Well Extraction"] = {
331291,
},
["Ping Fae Rider"] = {
331294,
},
["Forsworn Feather"] = {
331296,
331297,
},
["Stygian Sledgehammer"] = {
331312,
},
["[DNT] tjs test"] = {
331313,
},
["Destructive Impact"] = {
331314,
332969,
},
["Savage Flurry"] = {
331316,
331319,
331320,
},
["Korayn on the Move"] = {
331317,
},
["Cancel Korayn on the Move"] = {
331318,
},
["Oribos - Portal Between Floors - Bastion - TEMP"] = {
331324,
},
["Oribos - Portal Between Floors - Revendreth - TEMP"] = {
331329,
},
["Oribos - Portal Between Floors - Ardenweald - TEMP"] = {
331331,
},
["Oribos - Portal Between Floors - Maldraxxus - TEMP"] = {
331335,
},
["Petrified Pet Food"] = {
331338,
331339,
331350,
},
["Plague Swipe"] = {
331340,
},
["Bountiful Souls"] = {
331345,
},
["Unstoppable Frenzy"] = {
331347,
},
["Credit: Deliver Message"] = {
331364,
},
["Sigil of Skoldus"] = {
331367,
331368,
},
["Soulsteel Pinion"] = {
331370,
331430,
},
["Revitalizing Spirit"] = {
331375,
},
["Kyrestia, the Firstborne"] = {
331378,
},
["Cleanliness Level"] = {
331380,
336477,
},
["Slipped"] = {
338762,
391295,
},
["Danger Level"] = {
331382,
},
["Decadence Level"] = {
331383,
},
["Excitement Level"] = {
331384,
},
["Formality Level"] = {
331385,
336486,
},
["Monk Power"] = {
331386,
},
["Feathers of a Hundred Flocks"] = {
331390,
},
["[DNT] Scene: Sylvanas and Anduin"] = {
331392,
331393,
},
["Evasive Mantle"] = {
331401,
},
["Lil' Eddie"] = {
331403,
331437,
},
["Construct Disguise"] = {
331404,
},
["[DNT] Ping Aspirant"] = {
337454,
},
["[DNT] Ice Figure"] = {
331406,
331436,
331659,
},
["Blood and Glory Player Test"] = {
331408,
},
["Cosmetic Meat"] = {
331411,
},
["Compassion, Blade of Humility"] = {
331413,
331423,
331707,
334831,
},
["Construct Bomb"] = {
331414,
339009,
},
["Credit: Final RP"] = {
331417,
},
["Oil Spatter"] = {
331422,
},
["Safe Area Monitor"] = {
331425,
},
["Technique of the Rushing Tiger"] = {
331426,
},
["Bouncy Bud"] = {
331428,
333748,
},
["Punt Lil' Eddie"] = {
331429,
331435,
},
["Rushing Tiger Strikes"] = {
331431,
},
["Fortified Leg Braces"] = {
331439,
},
["[DNT] Ping: Despawn Scene Actors"] = {
331441,
},
["Celestial Dynasty"] = {
331442,
331446,
},
["Initial Maze Hint Conversation"] = {
331443,
},
["Call Lil' Eddie"] = {
331444,
},
["Glowing Runeblade"] = {
331445,
331795,
},
["Demonic Bias"] = {
331447,
},
["Claim Rune"] = {
331450,
331567,
},
["Standing Stone Hint Conversation"] = {
331452,
},
["Maze Door Hint Conversation"] = {
331453,
},
["Maze Mistake Hint Conversation"] = {
331454,
},
["Amplifying Mirror"] = {
331455,
331461,
},
["Destroy Anima Container"] = {
331456,
},
["Dance Step Window"] = {
331458,
343903,
},
["Fogged Crystal"] = {
331463,
331464,
},
["Maze Mistake Taunt Conversation 1"] = {
331469,
},
["Maze Mistake Taunt Conversation 2"] = {
331470,
},
["Maze Mistake Taunt Conversation 3"] = {
331471,
},
["Maze Correct Answer Conversation 1"] = {
331473,
},
["Maze Correct Answer Conversation 2"] = {
331474,
},
["Maze Correct Answer Conversation 3"] = {
331475,
},
["Bag of Mawrat Eyes"] = {
331476,
331477,
},
["Strange Breath"] = {
331478,
},
["Dapper Defacing"] = {
331480,
331683,
},
["Diseased Cloud"] = {
331483,
331502,
},
["Move Guests [DNT]"] = {
331486,
331487,
331488,
331489,
331490,
331491,
331662,
},
["Darkest Hour"] = {
331492,
331493,
331497,
},
["Valorous Charge"] = {
331494,
331495,
331496,
},
["Sigil of Clarity"] = {
331499,
331500,
331501,
331553,
},
["Devos"] = {
331505,
},
["36 Pressure Point Technique"] = {
331511,
},
["Shadowboxing Treads"] = {
331512,
387638,
392982,
},
["Tumbling Rollstone"] = {
331514,
},
["The Horsemen's Call"] = {
331519,
},
["[DNT] Event: Sylvanas/Jailer"] = {
331522,
},
["Corrosive Dosage"] = {
331528,
},
["Well-Deserved Kick"] = {
331529,
},
["Supercharged Canister"] = {
331538,
331540,
331541,
331544,
},
["[DNT] Rage Gain"] = {
331542,
353705,
359025,
},
["Cage Key"] = {
331545,
},
["Cage Opened [DNT]"] = {
331546,
},
["Anima Construct"] = {
331549,
},
["[DNT] Channel on Collector"] = {
331568,
},
["[DNT] Event: Heroes"] = {
331570,
},
["Mist Caller Defeat Conversation"] = {
331572,
},
["Unconscionable Guilt"] = {
331573,
},
["Disperse Mists"] = {
331574,
331578,
},
["Fancy Footwork"] = {
331577,
346035,
},
["Friends in Low Places"] = {
331579,
},
["Familiar Predicaments"] = {
331582,
},
["Dauntless Duelist"] = {
382904,
384305,
},
["Concentrate Anima"] = {
339522,
},
["[DNT] Event: Souls"] = {
331587,
},
["Stomp Larva"] = {
331594,
},
["Final Closing RP Conversation"] = {
331599,
},
["Intro Tredova Conversation"] = {
331600,
},
["Squish Aura"] = {
331601,
398548,
},
["Oppressive Banner"] = {
331603,
331606,
331618,
},
["[DNT] Purge Pride"] = {
331608,
},
["Forgelite Filter"] = {
333882,
333940,
},
["Oppresive Banner"] = {
331613,
},
["Hit Scheme"] = {
331620,
331622,
383696,
},
["Burning Larvae"] = {
331629,
331631,
331632,
},
["Dark Recital"] = {
331634,
331636,
331637,
331639,
334741,
334742,
334824,
},
["Comment"] = {
331640,
},
["Constellation Star-Chart"] = {
331641,
},
["Deathtouched Brew"] = {
331647,
331649,
},
["Flowing Chi Rolls"] = {
331650,
331652,
347703,
},
["Amplified Samples"] = {
331654,
},
["Stroke of Elegance"] = {
331655,
},
["Carry Basket (Drust) With Kneeling"] = {
331658,
},
["Bad Karma"] = {
331660,
},
["Stolen Knowledge"] = {
331661,
331666,
331678,
364900,
},
["Rolling Tigers"] = {
331663,
331665,
},
["Tiger and Crane Figurines"] = {
331667,
346004,
},
["Tiger Style"] = {
331672,
},
["Crane Style"] = {
331673,
446260,
446264,
},
["Rally Reinforcements"] = {
331675,
331701,
},
["Fatal Flying Guillotine"] = {
331679,
394923,
},
["Enchant Visual - Test - GGO"] = {
331680,
},
["Clear Out Remaining Forsworn"] = {
331685,
},
["Maintain: Featherlight"] = {
331686,
},
["Summon: Featherlight"] = {
331687,
},
["Area Trigger Test"] = {
331691,
},
["[DNT] Summon Draven Lift"] = {
331700,
},
["Scarlet Letter"] = {
331702,
331704,
331705,
331706,
},
["[DNT] Trigger Draven"] = {
331703,
},
["[DNT] Summon Life Burden"] = {
331709,
},
["Summon Niya  + Vehicle (DNT)"] = {
331710,
},
["Summon Cradle (DNT)"] = {
331711,
},
["[DNT] Channel Start Conversation + Cooldown Aura"] = {
331712,
},
["[DNT] Charge Blade"] = {
331713,
331716,
331744,
331746,
},
["Ping Featherlight [DNT]"] = {
331714,
},
["Cancel Maintain Featherlight"] = {
331715,
},
["Inevitable (Taunt Reset)"] = {
331722,
},
["Resilient Plumage"] = {
338019,
},
["Catacomb Dungeon - General Draven Comments on Boss 01 Death"] = {
331727,
},
["PvP Mechanic Pet Saver Aura"] = {
331728,
},
["Summon Spriggan (DNT)"] = {
331729,
331733,
331734,
331750,
331751,
331752,
331753,
},
["Shoot Traitor"] = {
331730,
},
["Kill Credit: Sinstone Fragment"] = {
331731,
},
["Check Player Distance (DNT)"] = {
331735,
331755,
331757,
331758,
331761,
},
["The Big Reveal"] = {
331737,
},
["Catacomb Dungeon - General Draven Orders Z'rali Pickup, Kaal interjects"] = {
331738,
},
["Bucking Rampage"] = {
331743,
331745,
},
["Kill Credit: Catalyst Chosen"] = {
331756,
},
["[DNT] Transform + Override Name"] = {
331759,
},
["Purian Gift"] = {
331760,
},
["Necrotic Shield"] = {
331762,
339291,
1280264,
},
["Warden Shackles"] = {
331763,
},
["Return Tea Set [DNT]"] = {
331764,
},
["[DNT] Summon Burdens Periodic"] = {
331768,
},
["Create key"] = {
331769,
},
["Anima Diverter Quest Flagging"] = {
331770,
331771,
},
["Diverter Weather Aura - Bastion - 1"] = {
331772,
},
["Diverter Weather Aura - Ardenweald  - 1"] = {
331773,
},
["Ride Left Praetor"] = {
331774,
},
["Ride Right Praetor"] = {
331775,
},
["Player Arrives at Boss"] = {
331777,
},
["Condolent Assault"] = {
331778,
331779,
},
["Ride Flayedwing"] = {
331780,
},
["Convocation of Loss"] = {
331782,
331787,
331788,
331790,
},
["Unlock Door"] = {
331794,
331798,
},
["Executor's Rush"] = {
331796,
331799,
331802,
},
["Convocation of Pain"] = {
331803,
331806,
331808,
331810,
},
["Divine Onslaught"] = {
331815,
},
["Credit - Matyas Journal Found Credit  [DNT]"] = {
331821,
},
["Whirling Stormgem"] = {
331823,
331825,
},
["Katamawri"] = {
331826,
331828,
331829,
},
["Chase Draven"] = {
331827,
},
["Caught by the Dropkicks"] = {
331830,
331831,
},
["Balance of the Ox"] = {
331834,
331835,
},
["Carrying a Spore"] = {
331837,
},
["Throw Spore"] = {
331838,
},
["Drop Basket"] = {
331839,
},
["Toss Venom"] = {
331842,
},
["Focus Anima"] = {
331844,
331870,
331872,
331873,
332834,
332846,
332848,
332941,
332942,
332943,
343749,
343750,
343751,
344366,
},
["W-00F"] = {
331846,
331847,
},
["Ping 10 (DNT)"] = {
331848,
},
["Soothing Song"] = {
331852,
331904,
331905,
345812,
346013,
},
["Skull Bloomer"] = {
331865,
},
["Horrorscape"] = {
331895,
},
["[DNT] Outside Gate"] = {
331908,
},
["[DNT] Inside Gate"] = {
331912,
},
["[DNT] Trigger Conversation: Speak to Kleia 02"] = {
331914,
},
["[DNT] Trigger Conversation: Speak to Kleia 03"] = {
331915,
},
["Death Hook"] = {
331916,
331917,
350557,
},
["Tome of Swordplay"] = {
331921,
},
["Adjust World State: Bonus Score (JDA)"] = {
331924,
},
["Kill Credit: Might"] = {
331928,
},
["Kill Credit: Renewal"] = {
331929,
},
["Kill Credit: Power"] = {
331930,
},
["Superstrain"] = {
331931,
390283,
1282554,
},
["Amalgamation of Sin"] = {
331936,
331946,
331947,
331951,
331952,
331953,
331954,
331955,
331956,
331957,
331958,
332094,
332095,
332096,
332097,
332098,
332099,
332100,
332101,
332102,
332112,
332113,
332114,
332115,
332116,
332117,
332118,
332119,
332120,
332123,
},
["Soaring Ambition"] = {
331960,
332265,
},
["Wrath of Aliothe"] = {
331961,
331964,
},
["Wish"] = {
331972,
},
["Bonus Happiness: +10 [DNT]"] = {
331979,
},
["Theater of Pain Dungeon Intro Conversation"] = {
331981,
},
["Debilitating Injury"] = {
331982,
},
["Ping 20 (DNT)"] = {
331983,
},
["Bile Spewer"] = {
331984,
331995,
},
["Chains of Suppression"] = {
331986,
339274,
339288,
339289,
339305,
339306,
339307,
},
["[DNT] Ping Kleia 01"] = {
331987,
},
["[INTERNAL, DNT] Rage Full"] = {
331988,
},
["Theater of Pain Arena Boss Defeated Conversation"] = {
331990,
},
["[INTERNAL, DNT] Rage Empty"] = {
331991,
},
["Cluster Bombardment"] = {
331992,
332150,
340051,
},
["Spoils"] = {
331994,
},
["Theater of Pain Wing Boss Defeated Conversation 01"] = {
332000,
},
["Monstrous Concoction"] = {
332001,
332004,
},
["Devour Phantasma"] = {
333527,
},
["Theater of Pain Wing Boss Defeated Conversation 02"] = {
332003,
},
["[DNT] Validated Accept Conversation"] = {
332005,
},
["Theater of Pain Wing Boss Defeated Conversation 03"] = {
332080,
},
["Dissolving Bile"] = {
332082,
},
["Gather"] = {
332129,
1241888,
1241889,
1265623,
},
["Horrorscape - TESTING"] = {
332131,
},
["Theater of Pain Warlord Boss Approach Conversation"] = {
332135,
},
["Theater of Pain Abom Boss Approach Conversation"] = {
332141,
},
["First Soulweb Conversation"] = {
332144,
},
["Second Soulweb Conversation"] = {
332146,
},
["Third Soulweb Conversation"] = {
332147,
},
["Play Sequenced Conversation"] = {
332148,
335811,
},
["Encounter Failed"] = {
332152,
},
["Theater of Pain Lich Boss Approach Conversation"] = {
332154,
},
["Additional Threads"] = {
332158,
},
["Hunger for Phantasma"] = {
332159,
},
["[DNT] Horse FX"] = {
332161,
},
["Hungerstone"] = {
332163,
},
["[DNT] Platform Pet Saver"] = {
332166,
},
["Anima Catalyst"] = {
332173,
332174,
},
["Mordretha Cosmetic Spawn"] = {
332175,
},
["Credit: Speak with Korenth + Dance [DNT]"] = {
332176,
},
["[DNT] Death Plane P1"] = {
332178,
399503,
399506,
399508,
440442,
463732,
},
["Hurled Charge"] = {
332180,
332254,
332293,
332399,
332442,
},
["Mass Devour"] = {
332273,
},
["[DNT] Necro Zone End Ping"] = {
332182,
},
["Structural Collapse"] = {
332184,
332810,
332811,
332812,
332814,
332815,
332817,
},
["Blood-Stained Dagger"] = {
332185,
332192,
},
["Croaking Bag"] = {
332186,
332611,
},
["Player Death"] = {
332187,
332188,
332189,
332193,
},
["Theater of Pain Mordretha RP Conversation"] = {
332195,
},
["Collapsing Foundation"] = {
332197,
332241,
},
["Phearomones"] = {
332199,
},
["Crystal of Perpetual Displacement"] = {
332200,
},
["Smoking Shard of Teleportation"] = {
332201,
332205,
348403,
},
["Modretha Cosmetic Spawn"] = {
332202,
332203,
},
["Song and Dance"] = {
332204,
},
["Tainted Blood Vial"] = {
332206,
},
["Ring Visual"] = {
332209,
345617,
389796,
},
["Strutting Valeshrieker"] = {
332210,
},
["Occult Emitter"] = {
332212,
},
["Ring Credit"] = {
332215,
345618,
},
["Strutting Valeshreiker"] = {
332218,
},
["Cancel: Bird vehicle [DNT]"] = {
332222,
},
["Clear Z'rali"] = {
332226,
},
["[DNT] Ping Mevix"] = {
332227,
},
["Name Override"] = {
332229,
423767,
423769,
423776,
},
["Post Gorechop Teleport"] = {
332230,
},
["Aerial Offensive"] = {
332231,
332233,
332237,
332238,
332249,
332279,
},
["Summon Sylvar"] = {
332240,
335579,
},
["[DNT] Kel'Thuzad Kyrian Ping"] = {
332258,
},
["Jump Trigger"] = {
332270,
},
["Appraise Weakness"] = {
332272,
},
["Teleport to the Maw"] = {
332274,
},
["|CFFfbdd52Bonus Happiness|R"] = {
332276,
},
["|CFF34ccebBonus Time|R"] = {
332277,
},
["Brood Webbing"] = {
332282,
},
["[DNT] Ping - THales"] = {
332283,
},
["[DNT] Maw Portal"] = {
332284,
},
["Fallen Tree - Heart - Personal Phase"] = {
332287,
},
["[DNT] Maw Effect"] = {
332290,
},
["Growing Hunger"] = {
1229674,
},
["Fallen Tree - Heart - Normal Phase"] = {
332298,
},
["Fallen Tree - Heart - Phase Aura"] = {
332302,
},
["Cancel Fallen Tree - Heart - Phase Aura"] = {
332303,
},
["Skystrider Glider"] = {
342503,
},
["Sunrider's Blessing"] = {
332309,
},
["Searing Proximity"] = {
341599,
},
["[DNT] Scouting Marker"] = {
332312,
},
["Brood Assassins"] = {
332313,
333439,
333440,
333441,
},
["Destructive Stomp"] = {
332318,
332358,
332845,
347761,
},
["Bone Harvest"] = {
332337,
332346,
},
["Kill Credit: Barrier"] = {
332322,
},
["In Between LightParam (Oribos to Bastion)"] = {
332323,
},
["See Thrall Torment"] = {
332324,
},
["Ping Sylvar"] = {
332325,
332555,
344065,
1282439,
},
["Devoted Sacrifice"] = {
332329,
332699,
},
["Strut"] = {
332338,
},
["Strutting"] = {
332339,
},
["Mating Call"] = {
332341,
},
["[DNT] Speed Boost"] = {
332342,
1217502,
1241902,
1241903,
},
["The Wild Hunt"] = {
332344,
332345,
},
["Stabbed (DNT)"] = {
332347,
},
["Avoidance Visual"] = {
332352,
},
["Valeshrieker 10% credit [DNT]"] = {
332353,
},
["Thunderous Cacophony"] = {
332354,
},
["CH03: Don't Need Teleporter POI Marker"] = {
332355,
},
["Valeshrieker 20% credit [DNT]"] = {
332356,
},
["Abandon Quest [DNT]"] = {
332359,
344094,
383030,
429497,
450010,
459172,
1219221,
},
["Boss Emote: Twig Snap! [DNT]"] = {
332363,
},
["Bird Tells player to cancel bird vehicle [DNT]"] = {
332364,
},
["Ice Dragon Ghostly"] = {
332367,
},
["Misty Forest Screen FX"] = {
332368,
},
["Stealth Targeter"] = {
332369,
},
["Stealth Damage"] = {
332370,
},
["Detect Anima"] = {
346205,
},
["Arena Out of Bounds Knockback"] = {
332378,
345665,
},
["Ability Callout: Malignant Spawn"] = {
332380,
332381,
332382,
},
["Ability Callout: Plague Crash"] = {
332384,
332385,
332386,
},
["Ability Callout: Slime Lunge"] = {
332389,
332391,
332395,
},
["Anima Orb"] = {
332390,
332393,
332402,
338938,
338952,
342651,
},
["Shroudweb"] = {
332397,
},
["Shattered Gauntlet"] = {
332398,
},
["Vestige of Hope"] = {
332401,
},
["Defiled Prayer Beads"] = {
332407,
},
["Winged Medallion"] = {
332409,
},
["Intro Walkway Out of Bounds Knockback"] = {
332411,
},
["[DNT] Sundancer Interact Cover"] = {
332418,
},
["[DNT] Ping Sundancer: One Aura"] = {
332419,
},
["[DNT] Ping Sundancer: Both Auras"] = {
332420,
},
["[DNT] Ping Sundancer: No Auras"] = {
332421,
},
["Zealous Exchange"] = {
332427,
},
["In Between LightParam (Bastion to Oribos)"] = {
332438,
},
["Crumbling Foundation"] = {
332443,
332444,
345987,
345988,
},
["In Between LightParam (Oribos to Revendreth)"] = {
332445,
},
["In Between LightParam (Revendreth to Oribos)"] = {
332447,
},
["Grab Ara'lon (DNT)"] = {
332454,
},
["Raging"] = {
332459,
354077,
354083,
354085,
354086,
363220,
363222,
363223,
},
["Echo of Dresaelus"] = {
332461,
348957,
},
["Sweeping Slashes"] = {
332473,
332499,
332503,
332752,
332768,
332771,
},
["Ping Theotar"] = {
332476,
},
["Cloud Bounce"] = {
332481,
338298,
},
["Horn Fall (DNT)"] = {
332485,
332488,
},
["Hold the Horn (DNT)"] = {
332491,
},
["Call the Wild Hunt"] = {
332492,
337361,
345119,
347742,
},
["Holding Chalices [DNT]"] = {
332493,
},
["Anima Hunger"] = {
332497,
},
["Consume Anima"] = {
332498,
},
["Fin Slap"] = {
332500,
},
["Morphed"] = {
332508,
},
["[DNT] Soothe Spell Override"] = {
332511,
},
["[DNT] Success State Aura"] = {
332515,
},
["Death Turf"] = {
332517,
332523,
335180,
},
["[DNT] Push Mount to Taplist"] = {
332518,
},
["Big Cloud Bounce"] = {
332522,
338301,
},
["Harvest Artifacts"] = {
332524,
},
["Maintain: Featherlight [DNT]"] = {
332527,
},
["Summon: Featherlight [DNT]"] = {
332528,
},
["Cancel: Featherlight [DNT]"] = {
332529,
},
["Bag Frog"] = {
332530,
},
["Boundless Fortitude"] = {
332532,
},
["Soulforged Censer"] = {
332534,
332536,
},
["Soul-Touched Reins"] = {
332539,
},
["Ancient Writ of Order"] = {
332540,
},
["Radiant Essence"] = {
332541,
},
["Soulsteel Hasp"] = {
332542,
},
["Entropic Pool"] = {
332543,
350242,
},
["Ring of Unburdening"] = {
332545,
},
["Animate Armaments"] = {
332546,
332547,
},
["PvP Mechanic Boss Emote"] = {
332549,
},
["Hurl Spear 01 (DNT)"] = {
332553,
332554,
},
["Dismount and Update Interactions"] = {
332556,
},
["Patrol [DNT]"] = {
332564,
},
["Pinning Spear"] = {
332568,
332569,
},
["Lich Robes"] = {
332573,
},
["Rigged Chest"] = {
332575,
437338,
437391,
437392,
437421,
437501,
437542,
437593,
},
["Bone Growing Juice"] = {
332578,
332580,
},
["Mark of Humiliity / Knowledge: Quest Accept Conversation"] = {
332583,
},
["Unquenchable Blade"] = {
332584,
},
["Scorn"] = {
355236,
355238,
1232507,
},
["Credit: Talk to Te'zan [DNT]"] = {
332586,
},
["Theory of Justice"] = {
332592,
},
["[DNT] Kill Them All Ping"] = {
332593,
},
["Ardenmoth Transformation"] = {
332595,
332596,
},
["Sinstone Stories [DNT]"] = {
332597,
},
["Rejuvenating Breeze"] = {
332599,
},
["Exterminator"] = {
332603,
},
["Credit Trigger Visual"] = {
332604,
},
["Penetrating Insight"] = {
332610,
},
["Pestilence Surge"] = {
332615,
},
["Shattering Pain"] = {
332619,
332620,
332621,
333223,
339148,
},
["Deadly Toll"] = {
332627,
},
["Stalker Sling"] = {
332628,
},
["Killing Blow One Handed"] = {
332631,
},
["Elevator Hook Visual"] = {
332632,
},
["Ride Meat Hook Pet Saver"] = {
332633,
},
["Ride Meat Hook"] = {
332634,
},
["Abandon Meat Hook"] = {
332637,
},
["Abandon Meat Hook Jump Charge"] = {
332638,
},
["Meat Hook Light"] = {
332641,
},
["Mass Temptation"] = {
337587,
},
["Glide Home Trigger Visual"] = {
332644,
},
["Clear Ember Blast Targeting"] = {
332663,
},
["Abandon Meat Hook Cancel Pet Saver"] = {
332667,
},
["Glorious Combat"] = {
332670,
},
["Ping Storage Warden"] = {
332677,
},
["Boss Approach"] = {
332680,
},
["Cosmetic Draw Back In"] = {
332681,
},
["Shattering Blast"] = {
332683,
332963,
332989,
359856,
359869,
364138,
},
["Plaguebringer"] = {
332685,
332688,
352135,
352136,
390175,
390178,
},
["Burden of Penitence"] = {
332686,
},
["Fallen Comrade's Blindfold"] = {
332691,
},
["Trap Armed [DNT]"] = {
332702,
},
["Rune Trap [DNT]"] = {
332704,
332709,
332711,
339383,
339384,
},
["[DNT] Absorb Power"] = {
332713,
332730,
},
["Movement Force"] = {
332716,
},
["Forsworn Slash"] = {
332717,
},
["Slime Visual"] = {
332718,
},
["Credit: Talk to Moonberry [DNT]"] = {
332719,
333043,
},
["Malefic Blast"] = {
332745,
332750,
},
["Top Barrier Visual"] = {
332721,
345060,
},
["Hit Barrier"] = {
332722,
},
["Bottom Barrier Visual"] = {
332726,
345061,
354135,
},
["Summoning Fiends"] = {
332732,
},
["Darkreaver's Lens"] = {
332739,
},
["Abom Trash Missile Gauntlet Target Aura"] = {
332743,
},
["Infected!"] = {
332748,
344401,
},
["Interact (Summon Wicklick) [DNT]"] = {
332751,
},
["Kaal Stone Phase End Conversation"] = {
332757,
},
["Reverse Cast Ride: Waiter [DNT]"] = {
332759,
},
["Cosmetic Can't Heal Kael'thas Shader"] = {
332760,
},
["Decimating Blast"] = {
332761,
332763,
332774,
},
["Void Etched Talisman"] = {
332762,
332764,
},
["Power Cleaning"] = {
342989,
342990,
343578,
},
["Bottled Shadow"] = {
332775,
332784,
},
["Teleport Cheat (DNT)"] = {
332779,
337452,
},
["Initial Teleport"] = {
332780,
332781,
},
["[DNT] Event Incrementer"] = {
332782,
332822,
},
["Serve Cake"] = {
332783,
},
["Proof of Purity"] = {
332785,
},
["Trigger NPCs (DNT)"] = {
332786,
},
["Deadeye Charge"] = {
332788,
},
["Thirsty"] = {
332789,
441408,
1287967,
},
["Holding Bastion Bottle [DNT]"] = {
332791,
},
["Fatal Finesse"] = {
332793,
332795,
332796,
},
["Blood Beacon"] = {
332799,
332802,
},
["Pendrake's Visor"] = {
332800,
332801,
},
["Gavel of True Judgment"] = {
332803,
},
["Judged: Unworthy"] = {
332804,
},
["Judged: Worthy"] = {
332805,
},
["Badge of the Mad Paragon"] = {
332806,
},
["Coldheart Plume"] = {
332807,
},
["Pendrake's Shattered Aegis"] = {
332808,
},
["Escort (DNT)"] = {
332809,
333329,
},
["[DNT] Visual State"] = {
332816,
},
["Serve Drinks"] = {
332818,
345368,
345370,
},
["Theater of Pain End of Dungeon RP Conversation"] = {
332819,
},
["Coming Through!"] = {
332820,
},
["Rush Delivery"] = {
332821,
},
["Absorbing Impurities"] = {
332824,
},
["Wild Hunt Rejuvenation"] = {
332825,
},
["Ruthless Strikes"] = {
332833,
332835,
},
["Conversation: Stew [DNT]"] = {
332837,
},
["Interrogating [DNT]"] = {
332840,
},
["Conversation: Boxty [DNT]"] = {
332843,
},
["Reflection: Ravage"] = {
332849,
333210,
},
["Resonate"] = {
332851,
332852,
333335,
333336,
342506,
342511,
342514,
343574,
343575,
344407,
},
["Summon Slimy Morsels"] = {
332854,
332858,
339212,
339220,
},
["In Gorechop's Arena"] = {
332859,
},
["Darkreaver's Ward"] = {
332861,
},
["Harvested"] = {
332867,
343187,
},
["Trap Door Rift"] = {
332868,
332875,
332878,
332893,
},
["Glowing Artifact"] = {
332874,
},
["Satchel of Soul Dust"] = {
332880,
},
["Stage 2 [DNT]"] = {
332881,
},
["Clear Greater Castigation Targeting"] = {
332885,
},
["Credit: Talk to Moonberry again after RTC [DNT]"] = {
332886,
},
["Smoking Ash Pile"] = {
332887,
332896,
},
["Depleted Soul Vessel"] = {
332897,
},
["Mirror"] = {
332898,
420179,
},
["Close [DNT]"] = {
332901,
},
["Ping - Stage 1 [DNT]"] = {
332906,
},
["Withered Root Cluster"] = {
332907,
},
["PH Devourer Mite (Green)"] = {
332908,
},
["Conversation: Draven Approaches"] = {
332914,
},
["Conversing [DNT]"] = {
332916,
},
["Anima Lance"] = {
332918,
332980,
332988,
},
["Blood-tinged Poker"] = {
332924,
},
["Siphon Storm"] = {
332934,
384267,
},
["Doing Ritual (DNT)"] = {
332933,
},
["Center Barrier Visual"] = {
332935,
},
["Victory Trigger Visual"] = {
332938,
},
["Mark of Conk-quest"] = {
332939,
332940,
},
["Finish Teleport"] = {
332945,
},
["Pendrake's Brooch"] = {
332947,
332948,
},
["Marrowjaw's Bite"] = {
332955,
},
["Body Zapper"] = {
332958,
},
["Glow (DNT)"] = {
332959,
332994,
},
["Body Zap"] = {
332960,
332983,
},
["Riders, Attack!"] = {
332962,
332971,
332972,
},
["[DNT] Despawn Boss Memory"] = {
332964,
},
["Shattering Shards"] = {
332965,
},
["Trap Door Rift No Actions"] = {
332970,
},
["Ping Ara'lon"] = {
332973,
},
["Have Killed a Drust"] = {
332974,
},
["[DNT] Marileth Flashback RP"] = {
332975,
},
["[DNT] Miso Flashback RP"] = {
332976,
},
["[DNT] Set World State: Boss 1"] = {
332977,
},
["[DNT] Icecrown Teleporter Visual"] = {
332978,
},
["Tethering Spear"] = {
332981,
332985,
332990,
337770,
338336,
},
["Paralytic Plague"] = {
332984,
},
["Digging Up"] = {
332986,
},
["Dreamweaver Knocked Back (DNT)"] = {
332987,
},
["Dissolving Dust"] = {
332993,
},
["Nightmares (DNT)"] = {
332996,
332999,
},
["[DNT] Teleport: Icecrown Lower"] = {
332997,
},
["Summon: Attacker [DNT]"] = {
332998,
},
["Aspirant Dissolve"] = {
333001,
},
["Faction Flag"] = {
333004,
342843,
},
["Summon: Poison [DNT]"] = {
333005,
},
["Sleeping Poison"] = {
333009,
},
["Wild Poison"] = {
333010,
},
["Release Poison"] = {
333015,
},
["Stradama's Aura"] = {
333016,
},
["[DNT] Ping Units to Despawn"] = {
333019,
},
["Jaina's Imprisonment"] = {
333022,
},
["Idol of Lost Souls"] = {
333024,
},
["Accursed Hand Wraps"] = {
333029,
333037,
},
["Ressurect"] = {
333033,
},
["Glass Eye of Perfection"] = {
333038,
},
["Unbreakable Cuffs"] = {
333041,
},
["Contained Perpetual Explosion"] = {
333042,
},
["Hold Anima Canister"] = {
333044,
},
["Proof of Humility"] = {
333045,
},
["Trap Door Rift Safe Fall"] = {
333046,
},
["Summon: Ysera Escort Cradle [DNT]"] = {
333050,
333053,
},
["Cancel: spirit cradle [DNT]"] = {
333056,
},
["Xandria's Reach"] = {
333059,
333062,
333065,
333092,
},
["Proof of Courage"] = {
333063,
},
["Teleport Warrior Boss Corpse"] = {
333064,
},
["Rune Hunter"] = {
333067,
},
["Proof of Wisdom"] = {
333068,
},
["Proof of Loyalty"] = {
333070,
334070,
},
["Coldheart Assault"] = {
333071,
333072,
333088,
},
["Teleport Warlorck Boss Corpse"] = {
333073,
},
["Teleport Mage Boss Corpse"] = {
333075,
},
["Tethering Aura"] = {
333077,
},
["Anima Crystal [DNT]"] = {
333079,
},
["Rune Weapon Enchant"] = {
333080,
},
["[DNT] Ping Shade: Low Health"] = {
333082,
333086,
},
["Lance of Darkness"] = {
333090,
},
["Unstable Containment Crystal"] = {
333093,
},
["Medallion Ceremony"] = {
333094,
333205,
333749,
334384,
},
["Holding Ooze [DNT]"] = {
333106,
},
["Formality: -5 [DNT]"] = {
333112,
},
["Of Dusk and Dawn"] = {
333121,
385125,
409436,
409439,
409441,
},
["Blessing of Dusk"] = {
333123,
337757,
385126,
1241945,
},
["Blightstone"] = {
333124,
},
["Cage Scene"] = {
333125,
333126,
333127,
333128,
333129,
333130,
333131,
333132,
333133,
333134,
333135,
},
["Trap Door RP  Necromancer Cosmetics"] = {
333138,
},
["Teleport Players to Central Hub"] = {
333139,
},
["Ping Dreamweaver (DNT)"] = {
333142,
},
["Fungus: Quest Complete [DNT]"] = {
333143,
},
["Create Essence"] = {
333144,
333147,
333149,
},
["Clear Rapid Strikes Targeting"] = {
333150,
},
["Dreamweaver Convo (DNT)"] = {
333152,
345388,
},
["Dreamweaver Ping (DNT)"] = {
333154,
},
["Arena Floor Client Scene"] = {
333156,
},
["Volatile Substance"] = {
333157,
333162,
333173,
},
["Sinister Reflection (Disarm While Hidden) [DNT]"] = {
333165,
},
["Molten Skyfall"] = {
333170,
333182,
},
["Test of Purity"] = {
333168,
},
["Volatile Coating"] = {
333178,
333252,
343627,
},
["[DNT] Send Event: Reward Collected"] = {
333180,
},
["Light Params: Lobby"] = {
333183,
},
["Fae Shroud"] = {
333184,
333487,
344012,
},
["Serving Platter [DNT]"] = {
333185,
},
["Test Aura"] = {
333187,
423784,
466639,
1236549,
1270729,
1270730,
},
["Hold Jar"] = {
333191,
},
["Interface Aura + Timer"] = {
333193,
},
["Cancel Interface Aura + Timer"] = {
333194,
},
["[DNT] Jump"] = {
333197,
448075,
1215853,
1219646,
1220491,
1287597,
1300804,
1313137,
1313760,
1313964,
1314191,
1319274,
},
["[DNT] Set World State: Win Encounter"] = {
333198,
},
["Necrotic Upheaval"] = {
1306112,
1306115,
1306205,
},
["[DNT] Leave Encounter"] = {
333200,
347051,
347052,
347057,
},
["Forge Permission Slip [DNT]"] = {
333202,
},
["Scorchshroom"] = {
333203,
},
["[DNT] POI Condition"] = {
333208,
},
["Herald's Footpads"] = {
333209,
333780,
333907,
333916,
335836,
345406,
},
["Confront Memories"] = {
333211,
333274,
333275,
333277,
333278,
333279,
333280,
333282,
333283,
},
["Charm of Fortitude"] = {
333220,
333226,
},
["Cleanse Impurities"] = {
333224,
},
["Undying Rage"] = {
356490,
356492,
},
["Grashaal Stone Phase End Conversation"] = {
333228,
},
["Deep Echo Trident"] = {
333230,
336818,
337204,
345409,
},
["Activate Tethers"] = {
333232,
},
["[DNT] Summon Impurity"] = {
333233,
},
["Horn Rush"] = {
333234,
333235,
342589,
342590,
},
["Emotional Residue"] = {
333239,
},
["Raging Tantrum"] = {
333241,
333242,
449339,
},
["Reaver"] = {
333243,
333250,
333641,
333643,
333673,
333680,
},
["Ascendant Barrage"] = {
333244,
333307,
333318,
361276,
},
["Aggro [DNT]"] = {
333257,
},
["Maldraxxian Throwing Axe"] = {
333259,
333260,
333273,
},
["Learn Blueprint"] = {
333263,
333378,
333380,
333383,
335616,
},
["Crafting: Deep Echo Trident"] = {
333265,
},
["Crafting: Charm of Fortitude"] = {
333266,
},
["Smoke [DNT]"] = {
333267,
414632,
1292091,
1303985,
},
["Smoke (Ground) [DNT]"] = {
333268,
},
["Interact (Send Event) - House Briarbane [DNT]"] = {
333269,
},
["Playing Lute [DNT]"] = {
333271,
},
["Maldraxxi Throwing Axe"] = {
333272,
},
["Crazed Charge"] = {
333276,
},
["Armored Recollection"] = {
333284,
344953,
},
["Swift Recollection"] = {
333285,
},
["Prescient Recollection"] = {
333286,
343181,
},
["Playing Violin [DNT]"] = {
333291,
},
["Death Winds"] = {
333294,
},
["Bone Spear Cosmetic"] = {
333295,
335299,
},
["Keen Senses"] = {
333302,
434734,
440798,
441951,
},
["[DNT] Collect Rune of Banded Strength"] = {
333303,
},
["Sun King's Blessing"] = {
333314,
333315,
383882,
383886,
},
["Transform: Soul [DNT]"] = {
333316,
},
["Taxi Path 1 to 2 Right"] = {
333317,
},
["Agthia's Flame"] = {
333320,
333363,
333364,
333365,
},
["Quest Complete: Flute [DNT]"] = {
333321,
},
["Quest Complete: Violin [DNT]"] = {
333323,
},
["Quest Complete: Lute [DNT]"] = {
333326,
},
["Corrupted Sapwood"] = {
333327,
},
["Fossilized Bone Fragments"] = {
333334,
333337,
},
["Soothing"] = {
333338,
371844,
383198,
383199,
417555,
470325,
470327,
470331,
470332,
},
["Splintered Elemental Rod"] = {
333339,
333340,
},
["Resonating Chest"] = {
333341,
333342,
333343,
333345,
333346,
333347,
333650,
333651,
333652,
333653,
333654,
},
["Hourglass of Soul Dust"] = {
333344,
},
["Crystalline Leaf"] = {
333348,
},
["Bloody Thorn Stalk"] = {
333349,
},
["Giving the Boot"] = {
333350,
},
["Courageous Spirit"] = {
333351,
},
["Seeds of Rampant Growth"] = {
333352,
358945,
},
["Blood Stained Gauntlet"] = {
333355,
},
["Elemental Conduit"] = {
333357,
390388,
390393,
1262845,
},
["Dark Enthrallment"] = {
333358,
},
["Safety Net (DNT)"] = {
333361,
},
["Vial of Lichfrost"] = {
333362,
344618,
345411,
},
["Crystallized Elemental Heart"] = {
333366,
333371,
333375,
},
["House Iremoore Disguise"] = {
333369,
333370,
},
["Drust Channel"] = {
333368,
},
["Phial of Serenity"] = {
333372,
344884,
344918,
345413,
},
["Spiritforged Aegis"] = {
333374,
343950,
343972,
343984,
344013,
345410,
},
["Wicked Mark"] = {
333377,
},
["[DNT] Encounter Complete Ping"] = {
333381,
},
["[DNT] Quest Credit to Tap List"] = {
333382,
334120,
},
["You're Not Allowed!"] = {
333384,
334050,
},
["Invited Guest"] = {
333385,
},
["Toxic Accumulator"] = {
333388,
},
["Need to Feed!"] = {
333392,
342746,
},
["X Marks the Spot"] = {
333403,
},
["Conversation: Decline Transformation [DNT]"] = {
333404,
},
["Zena's Double"] = {
333405,
},
["Summon Iven [DNT]"] = {
333408,
},
["Reverse Cast: Iven Ride [DNT]"] = {
333411,
},
["Kill Player"] = {
333446,
333447,
333448,
},
["Lich Wing Taxi Cosmetic"] = {
333451,
},
["Cancel Lich Wing Taxi Cosmetic and Pacify"] = {
333452,
},
["Taxi Path 1 to 2 Right - Return"] = {
333453,
},
["Taxi Path 1 to 2  Left"] = {
333454,
},
["Taxi Path 1 to 2  Left - Return"] = {
333455,
},
["Taxi Path - 2 Right to 3"] = {
333456,
},
["Taxi Path - 2 Right to 3 - Return"] = {
333457,
},
["Taxi Path - 2 Left to 3"] = {
333458,
},
["Taxi Path - 2 Left to 3 - Return"] = {
333459,
},
["Taxi Path - 3 to 4 Left"] = {
333460,
},
["Taxi Path - 3 to 4 Left - Return"] = {
333461,
},
["Taxi Path - 3 to 4 Right"] = {
333462,
},
["Taxi Path - 3 to 4 Right - Return"] = {
333463,
},
["Taxi Path - 4 Left to 5"] = {
333464,
},
["Taxi Path - 4 Left to 5 - Return"] = {
333465,
},
["Taxi Path - 4 Right to 5"] = {
333466,
},
["Taxi Path - 4 Right to 5 - Return"] = {
333467,
},
["Taxi Path - 5 to 6"] = {
333468,
333826,
},
["Taxi Path - 5 to 6 - Return"] = {
333469,
},
["Undertaker's Crown"] = {
333471,
},
["Examine Body"] = {
333473,
333474,
333475,
},
["Gut Slice"] = {
333477,
333478,
},
["Fel Scorched Contract"] = {
333480,
},
["Alert Senses"] = {
333490,
},
["Ara'lon"] = {
333491,
334451,
},
["Interact  (Summon Battle Ready Tauralus)"] = {
333494,
},
["Fel Ignitor"] = {
333496,
333497,
},
["Dread Rose Pollen"] = {
333498,
333542,
333597,
},
["Summon Ta'lani"] = {
333499,
},
["Rogue Power"] = {
333500,
},
["Pouch of Soul-Ash"] = {
333501,
},
["Slippery Wraithcoil"] = {
333502,
},
["First Steps"] = {
333503,
333504,
},
["Rupturing Spike"] = {
333505,
},
["Unceasing Chain Link"] = {
333506,
333507,
},
["The Last Blade"] = {
333508,
},
["Scroll of Forewarning"] = {
333509,
},
["Surefoot Grease"] = {
333510,
},
["Invigorating Shadowdust"] = {
333511,
382523,
},
["Restless Onyx Geodes"] = {
333512,
},
["Generator I"] = {
333513,
},
["Skip to Tribute [DNT]"] = {
333515,
},
["Problem 1: Losing Control [DNT]"] = {
333516,
},
["Problem 2: Losing Confidence [DNT]"] = {
333517,
},
["Problem 3: Confused [DNT]"] = {
333518,
},
["Guide Iven"] = {
333519,
},
["Encourage Iven"] = {
333520,
},
["Instruct Iven"] = {
333521,
},
["Take the Lead"] = {
333522,
},
["Drust Monster Channel"] = {
333525,
},
["Anointment Oil"] = {
333530,
},
["Heartpiercer Javelin"] = {
333533,
339375,
339378,
339510,
},
["Fountain of Rejuvenation"] = {
333535,
},
["Ping Corpsehound"] = {
333536,
},
["Opportunity Strikes"] = {
333537,
333540,
333541,
342055,
},
["Theater of Pain Storm Visual"] = {
333538,
},
["Catalyst of Creation"] = {
333545,
},
["Praetor Resonance Beacon"] = {
333546,
},
["Soulseeker Crystal"] = {
333547,
},
["Ashfallen Key"] = {
333548,
},
["Humility's Guard"] = {
333549,
336663,
},
["Lure 10"] = {
333550,
},
["Ping Self - At Vehicle Delivery (DNT)"] = {
333551,
336656,
},
["Breath of Coldheart"] = {
333553,
},
["Dragon Plume"] = {
333554,
},
["[DNT] Ping Nearby Memory"] = {
333555,
},
["[DNT] Small Memories Trigger"] = {
333556,
},
["Ping - Stage 5 [DNT]"] = {
333557,
},
["[DNT] Transform Ping"] = {
333559,
},
["Path of Greed"] = {
333560,
333563,
333564,
347319,
},
["[DNT] Jump Charge Dest"] = {
333562,
},
["Announce Conversation"] = {
333573,
333574,
333576,
},
["Mort'regar's Echoes"] = {
333575,
},
["Event Ends Conversation"] = {
333577,
333578,
333586,
333587,
333588,
333589,
},
["Might of the Upper Reaches"] = {
333579,
},
["Sinrunning!"] = {
333580,
},
["Writhing Noose"] = {
333585,
},
["Pridebreaker's Anvil"] = {
333598,
333599,
},
["[DNT] Ping: Darion Exit Portal"] = {
333603,
},
["[DNT] Teleport: Acherus"] = {
333607,
},
["[DNT] Summon Death Gate"] = {
333609,
},
["[DNT] Shadow Teleport Effect"] = {
333617,
},
["Distillation of Sin"] = {
333620,
333621,
},
["Possessed Disguise"] = {
339295,
},
["Bonerend"] = {
333630,
},
["Tortured Echoes"] = {
333633,
},
["[DNT] Final Harvest Eligible"] = {
333636,
333639,
},
["[DNT] Final Harvest Ping"] = {
333638,
},
["Mordretha Cosmetics"] = {
333640,
},
["Oribos - Portal to Zones - Ardenweald - TEMP"] = {
333646,
},
["Scenario End [DNT]"] = {
333647,
333649,
},
["Kill Credit: Autumnal Rise Investigated"] = {
333662,
},
["Despawn Bunny Clones [DNT]"] = {
333663,
},
["Theotar's Fury"] = {
333666,
},
["Anims: Fly -> Swim (Stoneborn)"] = {
333667,
},
["Rising Suspicion"] = {
333668,
},
["Despawn All Bunny Clones [DNT]"] = {
333671,
},
["Maw Jump to Revendreth Dip"] = {
333674,
333675,
},
["Three Choose One"] = {
333683,
333685,
333686,
},
["Gorm Drool"] = {
333684,
},
["Clear Pile"] = {
333691,
333884,
},
["Overwatch"] = {
333693,
450384,
},
["[DNT] Scroll 01"] = {
333694,
},
["[DNT] Scroll 02"] = {
333695,
},
["[DNT] Scroll 03"] = {
333696,
},
["[DNT] Scroll 04"] = {
333697,
},
["[DNT] Scroll 05"] = {
333698,
},
["[DNT] Scroll 06"] = {
333699,
},
["Diving Plank [DNT]"] = {
333700,
333702,
333970,
},
["[DNT] Send Event: Spawn Echo"] = {
333701,
},
["Interact (Summon Gorm) [DNT]"] = {
333704,
},
["Reverse Cast Ride: Gorm [DNT]"] = {
333707,
},
["Despawn Upset House Briarbane [DNT]"] = {
333715,
},
["Lifted Spirit"] = {
333723,
},
["Ride Balthazar (DNT)"] = {
333727,
},
["Port to Tirna Vaal"] = {
333730,
},
["Gentle Repose"] = {
333732,
},
["Arrow Pointing [DNT]"] = {
333738,
333754,
},
["Stunned Anim"] = {
333741,
},
["Shared Ping 1 [DNT]"] = {
333744,
},
["Barrel Piles [DNT]"] = {
333746,
},
["Shared Ping 2 [DNT]"] = {
333750,
},
["Escape Tunnel [DNT]"] = {
333753,
},
["Shared Ping 3 [DNT]"] = {
333758,
},
["Leather Apron"] = {
333759,
333760,
},
["Hunting Bola"] = {
333761,
},
["Vial of Unseen Poison"] = {
333763,
345373,
},
["Distracting Charges"] = {
333765,
333766,
},
["Grisly Curio"] = {
333771,
333772,
},
["[DNT] Placeholder: Dusty Burrows"] = {
333778,
},
["Humble Gaze"] = {
333779,
},
["[DNT] Send Event: Turn in Tome"] = {
333781,
},
["[DNT] Soul Snack"] = {
333782,
333784,
},
["Sinew-Sewn Tassels"] = {
333786,
},
["Bound Lightspawn"] = {
346419,
},
["Shake it off!"] = {
333810,
},
["Dread Pollen"] = {
333811,
343889,
},
["Ping Delivery Trigger Bunny (DNT)"] = {
333825,
},
["Summon Fungret"] = {
333828,
},
["Fungret"] = {
333829,
},
["Fungarian Furor"] = {
333831,
},
["Fungret Ally"] = {
333833,
},
["Swift Strikes"] = {
333839,
383459,
},
["Unbalancing Blow"] = {
333845,
},
["Red Ink"] = {
333847,
},
["Producing Gorm Gris"] = {
333848,
},
["Thistler"] = {
333851,
333853,
},
["Gather Pollen"] = {
333852,
417845,
},
["Grappling Growth"] = {
333854,
347313,
},
["Unlock Pet Cap"] = {
333855,
},
["Repulsive Pennant"] = {
333858,
350605,
},
["[DNT] Drag Soul"] = {
333859,
},
["Ricocheting Blade"] = {
333861,
},
["[DNT] Carry Treasure"] = {
333862,
},
["Dusky Dredwing Pup"] = {
333863,
},
["Teleportation Network Remote Access"] = {
333866,
},
["Teleportation Network Tracking Spell"] = {
333867,
},
["Remote Teleportation Network"] = {
333873,
333886,
},
["Elysian Beacon"] = {
333876,
333877,
},
["[DNT] Summon Chest"] = {
333880,
334123,
366725,
411166,
411704,
411728,
},
["[DNT] Flag Quest: Tap List"] = {
333881,
},
["Area Trigger [DNT]"] = {
333888,
399280,
1223714,
1237254,
1248102,
},
["Vorkai Net"] = {
333890,
351876,
},
["Hateful Fetish"] = {
333891,
333892,
},
["Fae Empowered Elixir"] = {
333893,
},
["Investigate Body"] = {
333894,
444751,
},
["Teleportation Network Tier 1"] = {
333896,
},
["Vile Secretion"] = {
333897,
},
["Teleportation Network Tier 2"] = {
333898,
},
["Teleportation Network Tier 3"] = {
333899,
},
["Dusty Burrows - Cave 1 - Phase Enter"] = {
333900,
},
["Dusty Burrows - Cave 1 - Phase Leave"] = {
333901,
},
["Unraveling Soul"] = {
333903,
333905,
333906,
333928,
},
["Test of Loyalty"] = {
333909,
},
["Flame of Devotion"] = {
333912,
333959,
},
["Wicked Laceration"] = {
333913,
},
["Shadowy Essence"] = {
333917,
333926,
},
["Blessing of Loyalty"] = {
333918,
333922,
333924,
},
["Faerie Lamp"] = {
333923,
},
["Overgrowth Catalyst"] = {
333927,
},
["Flopping [DNT]"] = {
333933,
},
["Livingwood Pommel"] = {
333937,
},
["[DNT] Building Anima"] = {
333942,
},
["Necrotic Distortion"] = {
333944,
333962,
},
["Seeping Anima"] = {
333945,
},
["Deploy Supplier"] = {
333947,
333960,
356463,
356464,
},
["Draven Vehicle Aura"] = {
333948,
},
["Petrified Wildseed"] = {
333949,
333953,
},
["Dusty Burrows - Cave 2 - Phase Enter"] = {
333955,
},
["Dusty Burrows - Cave 2 - Phase Leave"] = {
333958,
},
["Bron's Watch"] = {
333963,
},
["Teach Oribos Flightpoint"] = {
333965,
},
["Interact (Summon Niya) [DNT]"] = {
333967,
},
["ForceCast: Pick Me Up [DNT]"] = {
333972,
333991,
},
["ReverseCast: Pick Me Up [DNT]"] = {
333973,
},
["Gladiator's Cleave"] = {
333975,
347645,
},
["Reflection: Massacre"] = {
333978,
333980,
},
["Absorption Aura (DNT)"] = {
333981,
},
["UI: Carrying Grouper [DNT]"] = {
333983,
},
["Cancel: UI: Carrying Grouper [DNT]"] = {
333984,
},
["Culling Strike"] = {
333985,
},
["Hurried Hop"] = {
333986,
333988,
},
["ReverseCast: Collecting [DNT]"] = {
333990,
},
["UI: Carrying Gormling [DNT]"] = {
333993,
},
["Cancel: UI: Carrying Gormling [DNT]"] = {
333994,
},
["Incriminating Ledger"] = {
333996,
},
["Crushing Headbutt"] = {
333997,
},
["Tunneling [DNT]"] = {
333998,
},
["Dusty Burrows - Matriarch's Den - Phase Enter"] = {
334000,
},
["Temple of Loyalty Barrier"] = {
334003,
},
["Reverberating Leap"] = {
334004,
334009,
334093,
334106,
334110,
334129,
337644,
339164,
342566,
},
["Perpetual Sinstone"] = {
334005,
},
["Gladiator's Warbanner"] = {
334006,
334007,
340404,
},
["Delivering Supplies [DNT]"] = {
334013,
},
["Z'rali Rides Player Riding Aura"] = {
334014,
},
["[DNT] Maw Dissolve In"] = {
334018,
},
["Bloodthirsty Charge"] = {
334023,
334025,
385832,
385833,
385834,
397099,
},
["Drop Target [DNT]"] = {
334026,
},
["Place Stygia Conduit"] = {
334027,
},
["Aspirant's Bindings"] = {
334030,
},
["Gateway Visibility"] = {
334031,
334032,
334258,
334259,
334260,
},
["Unstable Construct"] = {
334034,
},
["Z'rali periodic Z Check"] = {
334035,
},
["Ping Vehicle [DNT]"] = {
334037,
1245741,
1245861,
},
["[DNT] Summon Weapon"] = {
334042,
},
["Matriarch Cave 2 Emote"] = {
334044,
334045,
},
["Knockback [DNT]"] = {
334047,
454715,
464679,
465455,
471995,
},
["Ominous Portents"] = {
334049,
},
["Play Converstaion"] = {
334052,
},
["Death Funnel"] = {
334061,
},
["Zombie Spawn"] = {
334062,
},
["Unearth Soul"] = {
334063,
},
["Volatile Ejection"] = {
334191,
336408,
336413,
336467,
339257,
1226111,
},
["Soulkeeper Enter (DNT)"] = {
334074,
334075,
},
["[DNT] Equip Herald's Footpads"] = {
334078,
},
["Unleash"] = {
334079,
342826,
344391,
},
["A Dark Song"] = {
334081,
335814,
335822,
},
["Release (DNT)"] = {
334086,
},
["Caustic Fog"] = {
334092,
},
["Carry Revendreth Barrel [DNT]"] = {
334102,
},
["[DNT] Ping Hand of Courage"] = {
334104,
},
["[DNT] Ping Hand of Courage - Pause"] = {
334113,
},
["[DNT] Pause Control Aura"] = {
334114,
},
["[DNT] Stone Explosion"] = {
334117,
},
["Dreadful Anger"] = {
334128,
},
["Vantus Rune: Sire Denathrius"] = {
334131,
334136,
},
["Vantus Rune: Huntsman Altimor"] = {
334132,
334137,
},
["[DNT] Malfunction"] = {
334140,
},
["Deathbolt Rifts"] = {
334163,
336924,
342933,
},
["[DNT] Credit: Waystone Open"] = {
334173,
},
["Create Trigger"] = {
334178,
395866,
},
["Jaina Teleport"] = {
334184,
343882,
344947,
},
["Wave of Darkness"] = {
334243,
},
["Bonding (DNT)"] = {
334188,
},
["In Between LightParam (Oribos to Ardenweald)"] = {
334193,
},
["In Between LightParam (Ardenweald to Oribos)"] = {
334197,
334370,
},
["Spawn Kah-Delen Clone"] = {
334198,
},
["Soul Bond (DNT)"] = {
334201,
334202,
334232,
334233,
334235,
334237,
334238,
334240,
},
["Darkmoon Deck: Indomitable On Cooldown"] = {
334206,
},
["De Other Side"] = {
334211,
334218,
334220,
334222,
334224,
334227,
},
["[DNT] Disperse"] = {
334212,
},
["[DNT] Credit: Jailer's Forces Appear 01"] = {
334213,
},
["[DNT] Credit: Jailer's Forces Appear 02"] = {
334214,
},
["[DNT] Credit: Jailer's Forces Encroach"] = {
334215,
},
["Slow Missiles  (DNT)"] = {
334217,
},
["Darkmoon Deck: Putrescence On Cooldown"] = {
334229,
},
["Medium Missiles (DNT)"] = {
334230,
},
["Fast  Missiles (DNT)"] = {
334236,
},
["Forceful Crash"] = {
334239,
},
["Darkmoon Deck: Repose On Cooldown"] = {
334249,
},
["Darkmoon Deck: Voracity On Cooldown"] = {
334255,
},
["Trapped in Light"] = {
334257,
},
["Breakout [DNT]"] = {
334261,
},
["Gate"] = {
334270,
339417,
341339,
344641,
},
["Conversation [DNT]"] = {
334272,
343557,
343561,
343570,
375316,
447928,
449894,
449898,
449899,
449900,
449901,
462649,
462650,
466430,
467136,
467147,
470181,
1213802,
1213806,
1213807,
1213808,
1213828,
1213880,
1213881,
1213944,
1213949,
1213962,
1241428,
1254361,
1256878,
},
["Key Missile"] = {
334273,
339457,
341338,
344639,
},
["Starved"] = {
334274,
},
["Reading Book (Sitting) [DNT]"] = {
334276,
345979,
},
["Conversation Target"] = {
334279,
},
["Mirror Control"] = {
334286,
},
["Antagonize"] = {
334287,
343298,
},
["Gift of Patience"] = {
334289,
},
["Gift of Knowledge"] = {
334291,
},
["Gift of Insight"] = {
334296,
},
["Mirror Base [DNT]"] = {
334297,
},
["Cleanup Conversation"] = {
334299,
339470,
},
["Rune of Rituals"] = {
334300,
334327,
334328,
},
["Gift of Judgment"] = {
334310,
},
["Activate Mirror [DNT]"] = {
334312,
},
["Draught of Midday Calm"] = {
334314,
},
["Summon: Ash Ghoul [DNT]"] = {
334316,
},
["Shared: Mirror Visuals (Dissolve In Only) [DNT]"] = {
334318,
},
["Festering Rot"] = {
334321,
338470,
348170,
},
["Motivational Clubbing"] = {
334323,
334324,
},
["Bludgeoning Bash"] = {
334326,
},
["Rune of Constructs"] = {
334330,
334331,
334332,
},
["Pick up Box"] = {
334333,
},
["Oversized Boots"] = {
334337,
},
["Battlefield Inspiration"] = {
334344,
},
["Battlefield Valor"] = {
334346,
},
["[DNT] Blood Splat (Purple)"] = {
334347,
},
["Moonsight"] = {
334353,
334414,
},
["[DNT] Obelisk Ping"] = {
334355,
},
["Summon Beam Bunny [DNT]"] = {
334356,
},
["Forward"] = {
334368,
334374,
371200,
},
["Back"] = {
334369,
334375,
},
["Movement"] = {
334371,
},
["Niya Linger (DNT)"] = {
334376,
},
["Explosive Vellum"] = {
334377,
},
["Release Specimen"] = {
334381,
},
["[DNT] Kill Credit: Rift"] = {
334385,
},
["Maldraxxus Covenant Ability"] = {
334390,
},
["Draught of Waning Twilight"] = {
334393,
334400,
},
["[DNT] Smoldering"] = {
334399,
},
["In Between LightParam (Maldraxxus to Oribos)"] = {
334401,
},
["In Between LightParam (Oribos to Maldraxxus)"] = {
334402,
},
["Spreadshot"] = {
334404,
335230,
},
["[DNT] Wrong Incense Order"] = {
334410,
},
["Preserved Ironwood Seed"] = {
334412,
},
["[DNT] Adrestes Summoned"] = {
334424,
},
["[DNT] Medium Fire Effect"] = {
334425,
},
["Fae Illusion"] = {
334430,
},
["Mirror Teleport [DNT]"] = {
334434,
334437,
334441,
334442,
334445,
334446,
334449,
334450,
},
["\"Borrowed Soulstone\""] = {
334439,
},
["Mitey Attractive"] = {
334444,
},
["Mysterious Mirrors"] = {
334454,
},
["Silent Spirit"] = {
334459,
334460,
},
["Summon: Praetor [DNT]"] = {
334464,
},
["Summon: Elemental [DNT]"] = {
334465,
},
["Summon: Drust Man [DNT]"] = {
334466,
},
["Summon: Drust Female [DNT]"] = {
334467,
},
["Summon: Super Zombie [DNT]"] = {
334468,
},
["Summon: Spriggan Rare [DNT]"] = {
334469,
},
["Cosmetic Ritual Channel  (Omni)"] = {
334471,
},
["Mask 1: Outcast [DNT]"] = {
334472,
},
["Medium 1: Urn [DNT]"] = {
334473,
},
["Gorm Egg Goo"] = {
334477,
},
["Clone Slime"] = {
334478,
},
["On Spawn Slime Perimeter (DNT)"] = {
334479,
},
["Slime Fear"] = {
334480,
},
["Reached Slime Delivery Point (DNT)"] = {
334481,
},
["Placing Fetish"] = {
334483,
},
["Sever Flesh"] = {
334488,
},
["General Kaal Damage Absorb Check"] = {
334492,
},
["Soporific Shimmerdust"] = {
339777,
},
["Pink Party Hat"] = {
355383,
},
["Bryndaor's Might"] = {
334502,
},
["Huntsman's Bond"] = {
334504,
334671,
334685,
335118,
},
["Shimmerdust Sleep"] = {
334505,
339769,
},
["[DNT] Ping: First Clue"] = {
334506,
},
["[DNT] Ping: Second Clue"] = {
334507,
},
["[DNT] Ping: Third Clue"] = {
334508,
},
["Warlord's Slam"] = {
334509,
},
["Port to Theater of Pain"] = {
334510,
},
["A1/S1"] = {
334514,
},
["A1/S2"] = {
334515,
},
["A2/S1"] = {
334516,
},
["A2/S2"] = {
334517,
},
["A2/S3"] = {
334518,
},
["A3/S1"] = {
334519,
},
["A4/S1"] = {
334520,
},
["A5/S1"] = {
334521,
},
["Spare Parts"] = {
334524,
334550,
334611,
340751,
},
["Crimson Rune Weapon"] = {
334526,
},
["Snaring Gore"] = {
334529,
334530,
},
["Shield of Laguas"] = {
334532,
},
["Throw Research"] = {
334534,
},
["Beak Slice"] = {
334535,
},
["Tirnenn Wrath"] = {
334669,
},
["Spare Crate"] = {
334545,
},
["Heart of the Crest: Quest Complete"] = {
334557,
},
["Credit - Rury Agrees [DNT]"] = {
334560,
},
["Credit - Awool Agrees [DNT]"] = {
334569,
},
["Elemental Lightning"] = {
334570,
},
["Hit Left Vent"] = {
334572,
334574,
},
["Achievement Feign Death"] = {
334573,
},
["Earthen Crush"] = {
407591,
407596,
407597,
407599,
407601,
},
["Hit Right Vent"] = {
334576,
334577,
},
["Gorefiend's Domination"] = {
350914,
},
["Koltira's Favor"] = {
334584,
},
["Ta'saran's Trap"] = {
334587,
},
["Bear Rush - Impact"] = {
334590,
},
["Soulborne Clasp"] = {
334592,
352140,
},
["Bear Rush - Rush"] = {
334593,
},
["Fire Ping"] = {
334594,
334600,
334601,
},
["Drust Corruption"] = {
334595,
},
["Bear Rush - Area Trigger"] = {
334599,
},
["Bear Rush - Area Trigger cancel"] = {
334602,
},
["Cartel Ta Justice"] = {
334603,
334648,
},
["Leaf on the Water"] = {
334604,
},
["Summon Spare Parts"] = {
334607,
334608,
},
["Mindless Fixation"] = {
334609,
},
["Hunt Prey"] = {
334610,
383693,
},
["[DNT] Compassion Spawn Effect"] = {
334621,
},
["Abyssal Detonation"] = {
334626,
343481,
1236343,
},
["Shattered Conduits"] = {
334630,
},
["Throw Gift"] = {
334631,
},
["Bound to Bwonsamdi (DNT)"] = {
334632,
},
["Cosmetic Anima Drain"] = {
334633,
},
["In Sewer"] = {
334638,
},
["In Amphitheater"] = {
334639,
},
["Appetizer"] = {
334640,
},
["Near Cliff [DNT]"] = {
334642,
},
["Spear of Duty"] = {
334643,
334649,
334652,
334659,
334684,
},
["Area Trigger: Yellow Arrow [DNT]"] = {
334650,
378416,
378419,
378421,
378422,
1225620,
},
["High and Dry"] = {
334654,
},
["Burn Flowers"] = {
334655,
},
["Finger Food"] = {
334656,
334657,
},
["ExSPEARiential"] = {
334658,
},
["Frightened Cries"] = {
334664,
},
["Cancel: Dragging Thief [DNT]"] = {
334665,
},
["Examine Gift"] = {
334666,
},
["Trigger: Cancel [DNT]"] = {
334668,
},
["Soulsnared"] = {
334672,
},
["Back to Lily Pad (DNT)"] = {
334682,
},
["Book Storm"] = {
334686,
334716,
334720,
},
["Fae Banner"] = {
334694,
},
["[DNT] Player Summoned Portal"] = {
334698,
},
["[DNT] Enter Rift - Missile"] = {
334701,
335420,
},
["[DNT] Periodic"] = {
334703,
335419,
392059,
1249360,
1293573,
1298326,
},
["[DNT] Enter Rift - Dissolve"] = {
334707,
335421,
354693,
355469,
},
["Inside the Rift"] = {
334710,
},
["[DNT] Transition Aura + Trigger Missile, Phase Aura, Teleport"] = {
334711,
},
["[DNT] Memorial Shrine Tracking Aura"] = {
334719,
},
["Damaged Targeting"] = {
334721,
},
["Grip of the Everlasting"] = {
334722,
},
["Dummy Targeter [DNT]"] = {
334723,
},
["[DNT] Give Memorial Shrine Key"] = {
334726,
},
["Pendrake's Locket"] = {
334730,
334731,
},
["Credit - Slanknen Agrees [DNT]"] = {
334734,
},
["Dark Portents"] = {
334735,
},
["Summon Soul Shade"] = {
334736,
},
["Summon: Rare [DNT]"] = {
334737,
},
["Winter Queen Dissolve In"] = {
334738,
},
["Ardenweald Dissolve In"] = {
334739,
},
["Access to Torghast"] = {
334746,
},
["Unified Front"] = {
334752,
334753,
},
["Question [DNT]"] = {
334754,
},
["Shades of Bargast Death Cosmetic"] = {
334760,
},
["Ping Dreamweaver"] = {
334762,
},
["Cosmetic - Healing Circle"] = {
334763,
},
["Feed on Dead Venthyr"] = {
334766,
},
["Dreamweaver's Blessing"] = {
334767,
},
["Tome of Power"] = {
400657,
},
["Dark Magic"] = {
334773,
},
["Carry Bottles On Tray"] = {
334777,
},
["Ping Sentry"] = {
334780,
334790,
},
["Cosmetic - Ready Rifle"] = {
334781,
},
["I Can See My House From Here"] = {
334782,
},
["Skull"] = {
334788,
334822,
},
["Undeath Barrier"] = {
334791,
},
["Command Bargast"] = {
335126,
},
["Blood Energy"] = {
1284727,
},
["Blood Beam (DNT)"] = {
334799,
},
["Inspirewing Presence"] = {
334804,
},
["Remove Barrier - Event [DNT]"] = {
334803,
},
["Spiritual Knowledge"] = {
334809,
},
["Summon Skull"] = {
334815,
},
["Ripped Soul Ghost Visual"] = {
334816,
},
["Clear Player Debuffs"] = {
334817,
},
["Drust Banner"] = {
334818,
},
["Swift of Hoof"] = {
334829,
354268,
},
["Ping Niya"] = {
334830,
},
["Niya's Blessing"] = {
334832,
},
["Imbued Fetish"] = {
334835,
},
["Spell Override"] = {
334838,
334839,
334861,
334892,
},
["Shimmer Blossom"] = {
334840,
},
["Cosmetic - Speed Circle"] = {
334843,
},
["Icy Feet"] = {
334849,
396713,
},
["Cancel High and Dry (DNT)"] = {
334847,
},
["Play Fae Harp"] = {
334853,
},
["Crushing Stone"] = {
334858,
334860,
},
["Defend Yourself [DNT]"] = {
334859,
},
["Cosmetic - Damage Circle"] = {
334862,
},
["Caustic Muck"] = {
357203,
},
["Hunter's Efficiency"] = {
334865,
},
["Summon Deathfang"] = {
334867,
},
["Korayn's Blessing"] = {
334869,
},
["Play Fae Drum"] = {
334871,
},
["Drop Strongbox"] = {
334876,
334877,
},
["Sticky Muck"] = {
334878,
},
["Victory Charge"] = {
334879,
},
["Cloned Slime Perimeter (DNT)"] = {
334880,
},
["Frenzied Monstrosity"] = {
334895,
334896,
},
["Azure Starleaf"] = {
334891,
},
["Spotted Dreamstool"] = {
334894,
},
["Soul Torment"] = {
334897,
},
["Slime Ball"] = {
334903,
},
["Xandria's Strike"] = {
334905,
},
["[DNT] Gateway Shard Active Visual"] = {
334906,
},
["Oppressive Atmosphere"] = {
334952,
},
["Spawn State Dead (No Anim)"] = {
334911,
},
["Unravelling Soul"] = {
334915,
},
["Umbral Crash"] = {
334917,
334918,
},
["Polearm"] = {
334922,
},
["Serrated Swipe"] = {
334929,
},
["[DNT] Ping: Bridge Reached"] = {
334931,
},
["Ping Healer"] = {
334946,
},
["Gargantuan Spawn"] = {
334947,
},
["Spatial Shift"] = {
334951,
},
["Summon Watcher Ryleth"] = {
334954,
},
["Harmonic Resonance"] = {
334959,
},
["Flames of Courage"] = {
335117,
335987,
335998,
345337,
},
["Shattered Flesh"] = {
334964,
},
["Goliath: Offline"] = {
334966,
},
["Angering Shriek"] = {
334967,
},
["Essence Shift"] = {
334972,
335457,
336614,
338563,
342639,
342644,
342645,
346280,
},
["Timer 1"] = {
334978,
},
["Timer 2"] = {
334979,
},
["Timer 3"] = {
334981,
},
["Thread of Beads"] = {
334992,
},
["Bone Spear"] = {
334995,
335296,
342675,
},
["Pet Battle PvP Power"] = {
334997,
},
["Stellar Cloud"] = {
335001,
335002,
335003,
},
["[DNT] Cosmetic Missile"] = {
335006,
395568,
395569,
395570,
395571,
},
["Bonesaw"] = {
335009,
345105,
345172,
345175,
},
["Brutal Vitality"] = {
335010,
384036,
},
["Sparkledust"] = {
335012,
},
["Volatile Anima"] = {
349989,
},
["Alert Wardens"] = {
335023,
},
["Will of Thros"] = {
335025,
},
["Wood Chunk Throw"] = {
335026,
335166,
},
["[DNT] Event - Waystone Charged"] = {
335037,
},
["Sinseeker"] = {
335038,
335114,
335115,
335116,
},
["Wood Chunk Impact"] = {
335039,
},
["Goliath Bulwark"] = {
335047,
338639,
},
["Deathfire Essence"] = {
335051,
},
["Rampant Afflictions"] = {
335052,
},
["Faintly Glowing Ember"] = {
335054,
335057,
},
["EotJ: Set Points (0)"] = {
335058,
},
["Negative Energy Token"] = {
335069,
345693,
},
["Forge Crystal Mallet"] = {
335073,
},
["Randomize Name: Violence (Expelled) [DNT]"] = {
335075,
},
["Randomize Name: Gluttony (Expelled) [DNT]"] = {
335078,
},
["Jailer's Chains"] = {
335084,
335086,
},
["Small Smooth Spike"] = {
335088,
},
["[DNT] Ping Units"] = {
335093,
335094,
},
["Shard of Milkglass"] = {
335095,
},
["[DNT] Cosmetic - Hephaesius Forging"] = {
335104,
},
["Credit - Banner Planted [DNT]"] = {
335106,
},
["Drop Anima Canister [DNT]"] = {
335108,
},
["Dropping Debris"] = {
335109,
},
["Debris Drop"] = {
335110,
},
["Huntsman's Mark"] = {
335111,
335112,
335113,
},
["Command Margore"] = {
335120,
},
["Summon Baby Slime"] = {
335121,
345983,
354829,
354859,
358997,
358998,
},
["Jagged Claws Dummy"] = {
335122,
},
["Slime Claimed"] = {
335124,
},
["Rip Soul Dummy"] = {
335125,
},
["Command Hecutis"] = {
335127,
},
["Slime Jump"] = {
335128,
},
["Aqueous Material Accumulator"] = {
335130,
335708,
},
["Create Backpack"] = {
347701,
},
["[DNT] Ritual Corpse - WADead04"] = {
335132,
},
["Crasher 1: Complete [DNT]"] = {
335133,
},
["[DNT] OmniChannel"] = {
335134,
},
["Crasher 2: Complete [DNT]"] = {
335135,
},
["Crasher 3: Complete [DNT]"] = {
335136,
},
["Crasher 4: Complete [DNT]"] = {
335137,
},
["Crasher 5: Complete [DNT]"] = {
335138,
},
["Muck Throw"] = {
335139,
},
["Covered in Muck"] = {
335140,
335245,
335246,
344109,
346510,
},
["[DNT] PriestChannel"] = {
335144,
},
["[DNT] Cosmetic Missiles"] = {
335145,
335146,
335147,
336501,
},
["Sign of the Twisting Nether"] = {
335148,
},
["Sign of the Scourge"] = {
335149,
},
["Sign of the Destroyer"] = {
335150,
},
["Sign of the Mists"] = {
335151,
},
["Sign of Iron"] = {
335152,
},
["[DNT] Feign Death State"] = {
335153,
335162,
335163,
451019,
1224353,
},
["[DNT] Collapsed Goliath Buff"] = {
335154,
335155,
},
["[DNT] Fix Goliath"] = {
335156,
},
["Charging Amulet"] = {
335167,
},
["[DNT] Ping Hephaesius"] = {
335168,
},
["[DNT] Ping Vashj to Head to Whisperer Vyn"] = {
335169,
},
["Transform to Hidden"] = {
335176,
},
["Death Anima [DNT]"] = {
335178,
},
["Play RTC: Wildseed Damaged"] = {
335179,
},
["Mist Missiles"] = {
335182,
335183,
},
["Frost Anima [DNT]"] = {
335184,
},
["Gluttonous Slam"] = {
335187,
1216009,
},
["Summoner Anima [DNT]"] = {
335188,
},
["Weaken Will"] = {
335190,
},
["[DNT] Hide Chest for RP"] = {
335191,
},
["[DNT] Show Chest"] = {
335192,
},
["[DNT] Start Larion RP"] = {
335194,
},
["[DNT] Cancel Larion RP"] = {
335195,
},
["[DNT] Summon Kleia and Uther"] = {
335207,
335213,
},
["Covered in Muck [DNT]"] = {
335212,
},
["Riding Hook"] = {
335248,
},
["Checkpoint 0 - Mistveil Tangle [DNT]"] = {
335217,
},
["Channel Anima [DNT]"] = {
335224,
},
["Iron Maiden"] = {
335225,
335226,
348465,
348680,
348681,
},
["Checkpoint Failed - Mistveil Tangle [DNT]"] = {
335227,
341992,
},
["Maw Testing"] = {
335228,
347132,
},
["Thunderlord"] = {
385840,
},
["Ashen Juggernaut"] = {
335232,
335234,
392536,
392537,
},
["Gorging Smash"] = {
1221152,
},
["Crash the Ramparts"] = {
335242,
},
["Muck Toss"] = {
335244,
335259,
},
["[DNT] DK Shadow Channel"] = {
335247,
},
["Summon Ve'nari"] = {
335249,
358144,
},
["The Ember Court"] = {
335252,
},
["The Countess"] = {
335254,
},
["Mikanikos"] = {
335256,
},
["Writ of Introduction"] = {
335258,
},
["Merciless Bonegrinder"] = {
335260,
346574,
383316,
383317,
},
["[DNT] Teleport: The Maw"] = {
335262,
},
["[DNT] Teleport: Detrithos"] = {
335264,
},
["Battlelord"] = {
346369,
346370,
386630,
386631,
386632,
},
["Manifestation Power [DNT]"] = {
335277,
},
["Battlesewn Roc"] = {
335280,
335288,
335701,
},
["Unhinged"] = {
386628,
},
["Wrangle Roc"] = {
335283,
},
["Unhinged Target Finder"] = {
335285,
386627,
},
["Keen Insight"] = {
335289,
335290,
335917,
335921,
346548,
},
["Panicked Flesh"] = {
335291,
},
["Chain Link"] = {
335293,
335294,
335300,
335468,
335779,
340551,
342430,
},
["Shattering Chain"] = {
335295,
},
["Giant Fists"] = {
335297,
335298,
},
["Barbed Shackles"] = {
335305,
335306,
342080,
},
["Do Thing [DNT]"] = {
335309,
},
["Petrifying Howl Target Protection"] = {
335310,
},
["Summon: Devourer (Swarmer) [DNT]"] = {
335311,
},
["Summon: Devourer (Mite) [DNT]"] = {
335312,
},
["Warden's Aegis"] = {
335313,
},
["Summon: Devourer (Gorger) [DNT]"] = {
335314,
},
["Summon: Devourer (Worldeater) [DNT]"] = {
335315,
},
["Maw of Thros"] = {
335316,
},
["Command Margore Conversation"] = {
335318,
},
["Command Bargast Conversation"] = {
335319,
},
["Command Hecutis Conversation"] = {
335320,
},
["Shadow Shift Conversation"] = {
335321,
},
["Hidden Desire"] = {
335375,
335377,
},
["[DNT] Rift FX"] = {
335323,
},
["Jump [DNT]"] = {
335325,
335329,
355821,
355825,
356428,
356454,
391911,
1256912,
},
["EotJ: Add Points (1000)"] = {
335333,
},
["Hopebreaker"] = {
335344,
357727,
364237,
},
["Chain Slam"] = {
335354,
335470,
335471,
335472,
335473,
339190,
341716,
346269,
347515,
},
["Stonequake"] = {
335361,
335371,
341101,
348698,
},
["[DNT] Leave Phase"] = {
335363,
335364,
},
["[DNT] Periodic Trigger"] = {
335366,
},
["Devoured Anima"] = {
335370,
},
["[DNT] Pillar Counter"] = {
335376,
},
["RTC: Meet the Countess [DNT]"] = {
335378,
335384,
},
["Ripped Soul Movement Speed"] = {
335379,
335381,
},
["Emote To Player Success"] = {
335382,
335394,
},
["Ikaran's Promise (DNT)"] = {
335383,
},
["Failing Flesh"] = {
335390,
},
["Brutalize (DNT)"] = {
335393,
},
["Throw Crystal"] = {
335398,
},
["Clora's Promise (DNT)"] = {
335402,
},
["Summon Vol'jin in Beastwarrens (DNT)"] = {
335403,
335410,
},
["Summon Egg-Tender"] = {
335407,
},
["Hologram + Name"] = {
335408,
},
["Bear and Dragon Conversation"] = {
335409,
},
["[DNT] Remornia (Clickable Box)"] = {
335411,
},
["Shifting Strike"] = {
335412,
},
["Shift Strike"] = {
335413,
},
["Track Hir'eek (DNT)"] = {
335414,
},
["[DNT] Kill Credit: Exit Rift"] = {
335415,
},
["Eye of the Jailer: Soul Beacon"] = {
335417,
},
["[DNT] Transition Aura + Trigger Credit, Cancel Phase Aura, Teleport"] = {
335418,
},
["Ping Vol'jin (DNT)"] = {
335422,
},
["Follower: Thela Soulsipper"] = {
335423,
},
["Soul-Touched Spurs"] = {
335424,
},
["Follower: Dug Gravewell"] = {
335425,
},
["Follower: Nerith Darkwing"] = {
335426,
},
["Follower: Stonehuck"] = {
335427,
},
["Track Shadra (DNT)"] = {
335428,
},
["Follower: Kaletar the Mender"] = {
335429,
},
["Follower: Ayeleth the Deprived"] = {
335430,
},
["Archon's Blessing"] = {
335435,
},
["Rezan Fades (DNT)"] = {
335436,
},
["Rezan's Essence (DNT)"] = {
335440,
},
["Golden Plume"] = {
335441,
},
["Lorde Herne takes position"] = {
335442,
},
["Ashen Hunger"] = {
335448,
},
["Exploiter"] = {
335452,
},
["Track Ashamane Pt 1 (DNT)"] = {
335453,
},
["Track Ashamane Pt 2 (DNT)"] = {
335454,
},
["Track Ashamane Pt 3 (DNT)"] = {
335455,
},
["Restraining Chain"] = {
335465,
335476,
},
["[DNT] Anima Crystal Shard Complete 01"] = {
335466,
},
["Eye of the Jailer: Current Tier 05"] = {
335478,
},
["Selected Battle for Azeroth"] = {
335482,
420122,
420123,
},
["Sinseeker Conversation"] = {
335488,
},
["[DNT] Summon Aspirant"] = {
335489,
},
["[DNT] Ping: Enter Trigger"] = {
335492,
},
["Severing Roar"] = {
335518,
335519,
},
["[DNT] Ping: Leave Trigger"] = {
335496,
},
["Power Swing"] = {
335497,
335523,
335553,
335556,
},
["[DNT] Apply Trigger to Unit"] = {
335498,
},
["Darkening"] = {
335500,
},
["Darkreach"] = {
335501,
},
["Eye of the Jailer: Kill Order"] = {
335503,
},
["Quest Tracker Stonehuck"] = {
335504,
},
["[DNT] Anima Crystal Shard Complete 02"] = {
335506,
},
["[DNT] Anima Crystal Shard Complete 03"] = {
335507,
},
["[DNT] Anima Crystal Shard Complete 04"] = {
335508,
},
["[DNT] Anima Crystal Shard Complete 05"] = {
335510,
},
["[DNT] Anima Crystal Shard Complete 06"] = {
335512,
},
["[DNT] Anima Crystal Shard Complete 07"] = {
335513,
},
["Leda's Promise (DNT)"] = {
335515,
},
["Mirror Trap"] = {
335516,
335527,
350494,
350495,
350497,
350499,
},
["Oath of the Harvesters"] = {
335533,
335539,
},
["Quest Tracker Thela"] = {
335534,
},
["[DNT] Anima Crystal Shard Complete 08"] = {
335535,
},
["[DNT] Anima Crystal Shard Complete 09"] = {
335543,
},
["Empower Area [DNT]"] = {
335545,
},
["Explosion (DNT)"] = {
335547,
},
["Sophone's Promise (DNT)"] = {
335548,
},
["[DNT] Anima Crystal Shard Complete 10"] = {
335551,
},
["Quest Tracker Kaletar"] = {
335554,
},
["Cadence of Fujieda"] = {
335558,
383918,
383919,
},
["Pendulum of Impending Doom"] = {
335557,
},
["[DNT] Anima Crystal Shard Complete 11"] = {
335560,
},
["Chakram Throwers"] = {
335562,
},
["[DNT] Anima Crystal Shard Complete 12"] = {
335563,
},
["[DNT] Anima Crystal Shard Complete 13"] = {
335565,
},
["Bag of Munitions"] = {
335566,
},
["[DNT] Anima Crystal Shard Complete 14"] = {
335568,
},
["[DNT] Anima Crystal Shard Complete 15"] = {
335569,
},
["[DNT] Anima Crystal Shard Complete 16"] = {
335570,
},
["Taxi Path - Beat Boss"] = {
335571,
},
["[DNT] Anima Crystal Shard Complete 17"] = {
335572,
},
["Despawn Sylvar"] = {
335573,
},
["Taxi Path - Beat Boss Return"] = {
335575,
},
["Watch of the Wise"] = {
335842,
},
["Quest Tracker Ayeleth"] = {
335580,
335585,
},
["Carrying Essence Font"] = {
335581,
},
["[DNT] Anima Crystal Shard Complete 18"] = {
335583,
},
["[DNT] Anima Crystal Shard Complete 19"] = {
335584,
},
["Immediate Extermination"] = {
335586,
348974,
359383,
},
["[DNT] Anima Crystal Shard Complete 20"] = {
335588,
},
["[DNT] Anima Crystal Shard Complete 21"] = {
335590,
},
["Crafting: Charm of Alacrity"] = {
335591,
},
["Charm of Alacrity"] = {
335593,
335596,
1239928,
},
["Will of the Berserker"] = {
335597,
},
["Selected the Present"] = {
335595,
335807,
},
["Quaking Shockwave"] = {
335599,
335604,
335637,
335669,
335670,
335676,
335682,
},
["Glowing Pollen Satchel"] = {
335600,
},
["Shard of Silvered Glass"] = {
335601,
},
["Charm of Persistence"] = {
335602,
335603,
},
["Crafting: Charm of Persistence"] = {
335605,
},
["Mote of Blood Thirst"] = {
335607,
},
["Majestic Antler Fragment"] = {
335608,
},
["[DNT] Anima Crystal Shard Complete 22"] = {
335609,
},
["Capsule of Pure Moonlight"] = {
335611,
},
["[DNT] Anima Crystal Shard Complete 23"] = {
335613,
},
["[DNT] Anima Crystal Shard Complete 24"] = {
335615,
},
["Drinking Chalice (Sitting) [DNT]"] = {
335617,
},
["Charm of Buff 4"] = {
335618,
},
["Charm of Discord"] = {
335619,
338128,
338129,
},
["Serrated Arrowhead"] = {
335620,
},
["[DNT] Anima Crystal Shard Complete 25"] = {
335621,
},
["[DNT] Anima Crystal Shard Complete 26"] = {
335622,
},
["[DNT] Anima Crystal Shard Complete 27"] = {
335625,
},
["Charm of Focus"] = {
335626,
345032,
345034,
345035,
345036,
},
["[DNT] Anima Crystal Shard Complete 28"] = {
335627,
},
["[DNT] Anima Crystal Shard Complete 29"] = {
335628,
},
["Blood-soaked Bow String"] = {
335630,
},
["[DNT] Anima Crystal Shard Complete 30"] = {
335631,
},
["Deathdealer's Scope"] = {
335632,
},
["[DNT] Anima Crystal Shard Complete 31"] = {
335634,
},
["[DNT] Anima Crystal Shard Complete 32"] = {
335636,
},
["[DNT] Anima Crystal Shard Complete 33"] = {
335638,
},
["[DNT] Anima Crystal Shard Complete 34"] = {
335639,
},
["[DNT] Anima Crystal Shard Complete 35"] = {
335640,
},
["Dried Blood of the Beast"] = {
335643,
},
["White Pollen Mote"] = {
335644,
},
["Perfectly Preserved Insect"] = {
335645,
},
["Empowered Strike"] = {
335646,
},
["[DNT] Anima Crystal Shard Complete 36"] = {
335647,
},
["[DNT] Anima Crystal Shard Complete 37"] = {
335648,
},
["[DNT] Anima Crystal Shard Complete 38"] = {
335649,
},
["[DNT] Anima Crystal Shard Complete 39"] = {
335650,
},
["[DNT] Anima Crystal Shard Complete 40"] = {
335651,
},
["[DNT] Anima Crystal Shard Complete 41"] = {
335652,
},
["[DNT] Anima Crystal Shard Complete 42"] = {
335653,
},
["[DNT] Anima Crystal Shard Complete 43"] = {
335654,
},
["[DNT] Anima Crystal Shard Complete 44"] = {
335655,
},
["[DNT] Anima Crystal Shard Complete 45"] = {
335656,
},
["[DNT] Anima Crystal Shard Complete 46"] = {
335657,
},
["[DNT] Anima Crystal Shard Complete 47"] = {
335658,
},
["[DNT] Anima Crystal Shard Complete 48"] = {
335659,
},
["[DNT] Anima Crystal Shard Complete 49"] = {
335660,
},
["[DNT] Anima Crystal Shard Complete 50"] = {
335661,
},
["Taxi Path - Shortcut Forward"] = {
335662,
},
["Enable Shortcut Forward"] = {
335663,
},
["[DNT] Teleport: Waystone"] = {
335665,
},
["Ripped Soul Despawn Cosmetic"] = {
335672,
},
["Sky Battle RTC"] = {
335673,
},
["Unschackle"] = {
335683,
},
["Steward Hold Broom (NOT SWEEPING ANIM) - Breakable"] = {
335688,
},
["Dried Flower Petal"] = {
335689,
},
["Reverse Cast Other Half (DEMON CREATOR)"] = {
335692,
},
["Crafting: Kyrian Smith's Kit"] = {
335696,
},
["Shielded Charging"] = {
335697,
335815,
335819,
},
["Sigil of Haunting Memories"] = {
335705,
},
["Traverse to the Queen's Conservatory"] = {
335702,
},
["Queen's Conservatory"] = {
335703,
335787,
344292,
344304,
},
["Summon Condemned"] = {
335709,
335732,
335835,
},
["Follower: Kythekios"] = {
335715,
},
["Reprisal"] = {
335734,
},
["Hound Death Conversation 01"] = {
335722,
},
["Hound Death Conversation 02"] = {
335726,
},
["Hound Death Conversation 03"] = {
335727,
},
["Summoner Missing Despawn"] = {
335728,
},
["Anima Sickness"] = {
335730,
},
["Empowered Throw"] = {
335735,
335736,
},
["Uneasy"] = {
335738,
},
["Twin Friendship Ring"] = {
335741,
},
["Follower: Teliah"] = {
335742,
},
["Follower: Telethakas"] = {
335743,
},
["Massive Charge"] = {
335744,
335748,
335756,
335761,
396600,
396601,
},
["Grow Aura"] = {
335745,
},
["Soul Summon"] = {
335746,
},
["Hardened Bark Sliver"] = {
335747,
},
["Summon Memories [DNT]"] = {
335749,
},
["Missile: Summon Memories [DNT]"] = {
335750,
},
["Coil of Wire"] = {
335754,
},
["Seismic Reverberation"] = {
335759,
335760,
382956,
},
["Playing a Tune"] = {
335763,
},
["Coalesced Spirit Droplet"] = {
335766,
},
["Inexorable Pull"] = {
335767,
},
["Fracture Soul"] = {
335768,
335794,
335801,
336856,
350022,
350023,
350030,
350033,
350035,
353986,
353987,
353993,
},
["Credit - Gazed into the Mirror [DNT]"] = {
335770,
},
["Energy Focusing Crystal"] = {
335771,
},
["Stand Here [DNT]"] = {
335772,
},
["Waltzing Venthyr"] = {
335773,
},
["Unyielding Shield"] = {
335774,
335775,
335776,
335777,
335778,
346693,
},
["Battle"] = {
335780,
336014,
336015,
336016,
1310134,
},
["[DNT] Send Event to Khaliiq"] = {
335782,
},
["Traverse from the Queen's Conservatory"] = {
335786,
},
["Quest Tracker Kythekios"] = {
335788,
},
["Kill Credit: Soulbind with Draven"] = {
335790,
},
["Ping Spell Bunny"] = {
335797,
},
["Quest Tracker Teliah"] = {
335799,
335818,
335830,
335841,
},
["Hurl Wild Spear"] = {
335802,
},
["Carrying Wild Spear"] = {
335803,
},
["Mograines Troops"] = {
335804,
},
["Archon's Bastion"] = {
335805,
},
["[DNT] Shielded Charging"] = {
335808,
},
["\"Restless Dreamer\" Second Conversation"] = {
335810,
},
["Kyrian's Attack"] = {
335813,
},
["Anima Ring [DNT]"] = {
335823,
},
["[DNT] Fel Reaver Spawn"] = {
335827,
},
["[DNT] Ping Self"] = {
335828,
356473,
},
["Free Mograine"] = {
335829,
},
["Use Equipment"] = {
335832,
},
["Kleia Skill 2 (DNT)"] = {
335833,
},
["Kleia Skill 3 (DNT)"] = {
335834,
},
["Graveyard"] = {
335838,
1242218,
},
["Kill Credit: Soulbind with Theotar"] = {
335846,
},
["Illusion Breakdown"] = {
335848,
335850,
},
["Charm of Energizing"] = {
335849,
},
["Charm of Buff 7"] = {
335854,
},
["Broker Teleport"] = {
335855,
},
["Ride dragon [DNT]"] = {
335860,
},
["Larva Bomb"] = {
335865,
335866,
335867,
335869,
335877,
},
["Sinstone Smash"] = {
335868,
},
["Quest Complete: Ancient Sinstone [DNT]"] = {
335871,
},
["Spur Roc"] = {
335876,
},
["Clinging Infestation"] = {
335881,
340649,
},
["Flap!"] = {
335883,
},
["Temel Return"] = {
335884,
},
["Temel Aura"] = {
335885,
},
["Earthen Harmony"] = {
382020,
},
["Post Darkreach [DNT]"] = {
335887,
},
["Primal Tide Core"] = {
382045,
},
["Flight out of Darkreach"] = {
335890,
},
["Spiritwalker's Tidal Totem"] = {
335892,
404522,
404523,
},
["Jonat's Natural Focus"] = {
335894,
347815,
},
["Primal Lava Actuators"] = {
335896,
},
["Messenger Eater"] = {
335898,
},
["Legacy of the Frost Witch"] = {
335901,
},
["Allied Forces [dnt]"] = {
335905,
},
["Cancel Inexorable Pull"] = {
335906,
},
["Main Course"] = {
335908,
},
["Dessert"] = {
335909,
},
["Necrotic Swirl"] = {
335918,
},
["Webshaping"] = {
335919,
},
["Repair Soulweb"] = {
335920,
},
["[DNT] Javelin Visual"] = {
335922,
},
["Take The Oath"] = {
335923,
},
["Bond of Slime"] = {
335926,
},
["Spirit Chicken on Head"] = {
335929,
},
["Honed Judgement"] = {
335930,
},
["Freezing Pulse"] = {
335938,
335955,
},
["[DNT] Heraclor Kills a Unit"] = {
335950,
},
["Power of the Primus"] = {
335958,
335959,
335961,
361409,
361667,
},
["Darkreach Cancel"] = {
335964,
},
["Cancel Stand Here [DNT]"] = {
335971,
},
["Summon Barricade Collision"] = {
335973,
},
["Beacon of Courage"] = {
335975,
},
["Backbone"] = {
338057,
},
["Life-Eater Summon"] = {
335985,
},
["Randomize Guests: Group A [DNT]"] = {
335989,
},
["Randomize Guests: Group B [DNT]"] = {
335990,
},
["Randomize Guests: Group C [DNT]"] = {
335991,
},
["Randomize Guests: Group D [DNT]"] = {
335992,
},
["Enchant Soulweb"] = {
335993,
},
["Bounding Duskshroom"] = {
335994,
335995,
},
["Smoldering Ire"] = {
336004,
},
["Remove final Barrier - Event [DNT]"] = {
336001,
},
["Queen's Wrath"] = {
336006,
},
["The Penitent One"] = {
336009,
},
["Remove: 1 Extra Invitation [DNT]"] = {
336013,
},
["Clear Battle"] = {
336017,
},
["Boss 01 RP Charge to Dest"] = {
336023,
},
["Boss 01 RP Knock Down"] = {
336025,
},
["Mu'dud"] = {
338058,
},
["Quest Tracker Ispiron"] = {
336035,
},
["Gruesome Flayedwing"] = {
1263383,
},
["Bonesewn Fleshroc"] = {
338052,
},
["[DNT] Create Items"] = {
336049,
},
["Aura: Do Things After Exit Scenario [DNT]"] = {
336050,
},
["Blistering Expulsion"] = {
336051,
336056,
},
["Destroy Barricade"] = {
336053,
336634,
},
["Forest Stalker"] = {
336054,
},
["Blistering Pool"] = {
345630,
},
["Rooted Memories"] = {
336059,
344931,
344932,
},
["Slime Charge"] = {
336061,
336090,
336105,
},
["Windspeaker's Lava Resurgence"] = {
336065,
378268,
},
["Put into Bag"] = {
336073,
336260,
338472,
339618,
339680,
339746,
},
["Kaal Statue Stop Intro Conversation"] = {
336081,
},
["Grashaal Statue Stop Intro Conversation"] = {
336089,
},
["Have Gormling in a Bag"] = {
336092,
336109,
339620,
339621,
},
["[DNT] Summon Abomination"] = {
336094,
},
["Show me the money"] = {
336095,
336198,
},
["Befuddling Fumes"] = {
336096,
},
["Captured Will-o'-the-Mist"] = {
336097,
},
["Kill Abom"] = {
336099,
336106,
},
["Barricade Ping"] = {
336100,
},
["Remove Guardian Aura From Player"] = {
336112,
},
["Darkwing Onslaught"] = {
336114,
336115,
},
["Dustblast"] = {
336116,
},
["Ritual Empowerment"] = {
336117,
336119,
1289234,
},
["Carrying Gorm Sac"] = {
336118,
},
["Gormones"] = {
336123,
},
["Knockerbocker's Wares [DNT]"] = {
336129,
336189,
336274,
},
["Shattering Shockwave"] = {
336137,
},
["I Dreamed a Dream: Client-Side Scene"] = {
336138,
},
["Watch the Shoes!"] = {
336140,
},
["Leisurely Gait"] = {
336147,
343296,
},
["Impeccable Style"] = {
336150,
},
["WQ Active"] = {
336152,
},
["Put Frog Into Pack"] = {
336156,
},
["Draka's Reserves"] = {
336157,
},
["Expedited Service"] = {
336160,
},
["Collaborator's Robes"] = {
342094,
},
["Joyful Aura (DNT)"] = {
336179,
},
["Exquisite Ingredients"] = {
336184,
},
["Chomp! Chomp! Chomp!"] = {
336185,
},
["Chopping (DNT)"] = {
336186,
},
["Solitary Prey"] = {
336190,
336258,
},
["Indelible Victory"] = {
336191,
336642,
},
["Soul Mastery - Artisans"] = {
336194,
},
["Soul Mastery - Architects"] = {
336195,
},
["Soul Mastery - Anima Weavers"] = {
336196,
},
["Soul Mastery - All"] = {
336197,
},
["Alone in the Dark"] = {
336201,
},
["WAWheelBarrowStand [DNT]"] = {
336202,
},
["[DNT] Ping: Darion Pull"] = {
336205,
},
["[DNT] Pull Player"] = {
336207,
},
["Broker Trap"] = {
336208,
336209,
},
["Soldier's Oath"] = {
336210,
336212,
},
["Quest Complete: Faulty Fireworks [DNT]"] = {
336213,
},
["Echoes of Great Sundering"] = {
336217,
384087,
384088,
},
["Dueling Form"] = {
336236,
},
["Follower: Blisswing"] = {
336220,
},
["Follower: Duskleaf"] = {
336221,
},
["Duelist's Strike"] = {
336222,
},
["Follower: Karynmwylyann"] = {
336223,
},
["Follower: Chalkyth"] = {
336224,
},
["Follower: Lloth'wellyn"] = {
336226,
},
["Follower: Yira'lya"] = {
336227,
},
["Duelist's Shot"] = {
336234,
},
["Spreading Gossip"] = {
336391,
336457,
},
["Token of Appreciation"] = {
336245,
},
["Life of the Party"] = {
336247,
},
["Quest Tracker Blisswing"] = {
336248,
},
["Kill Credit: Wayward Gormling"] = {
336251,
},
["Slime Toss"] = {
468725,
},
["Quest Tracker Duskleaf"] = {
336259,
},
["Quest Tracker Karynmwylyann"] = {
336261,
},
["Quest Tracker Chalkyth"] = {
336263,
},
["Mord'rethar Aura"] = {
336264,
},
["Quest Tracker Lloth'wellyn"] = {
336265,
},
["Flash Concentration"] = {
373474,
},
["Summon Teleport Orb"] = {
336275,
},
["Recovering Memories"] = {
336278,
},
["[DNT] Set World State: Boss 2"] = {
336280,
},
["[DNT] Player Tier Choice: Boss 2"] = {
336281,
},
["[DNT] Player Tier Choice: Boss 3"] = {
336286,
},
["[DNT] Player Tier Choice: Boss 4"] = {
336287,
},
["[DNT] Player Tier Choice: Boss 5"] = {
336288,
},
["[DNT] Player Tier Choice: Boss 6"] = {
336289,
},
["[DNT] Player Tier Choice: Boss 7"] = {
336290,
},
["[DNT] Player Tier Choice: Boss 8"] = {
336291,
},
["Signal To Advance"] = {
336293,
350204,
},
["[DNT] Player Tier Choice: Boss 9"] = {
336294,
},
["[DNT] Player Tier Choice: Boss 10"] = {
336295,
},
["[DNT] Set World State: Boss 3"] = {
336297,
},
["[DNT] Set World State: Boss 4"] = {
336298,
},
["[DNT] Set World State: Boss 5"] = {
336299,
},
["[DNT] Set World State: Boss 6"] = {
336300,
},
["[DNT] Set World State: Boss 7"] = {
336302,
},
["[DNT] Set World State: Boss 8"] = {
336303,
},
["[DNT] Set World State: Boss 9"] = {
336304,
},
["[DNT] Set World State: Boss 10"] = {
336305,
},
["Wildseed Root Grain"] = {
336307,
},
["Validated Objectives Completed (DNT)"] = {
336308,
},
["Zayhad Final Credit (DNT)"] = {
336310,
},
["Freezing Storm"] = {
336380,
},
["Newborn Spiderlings"] = {
336320,
},
["Teleport From Finale Scenario [DNT]"] = {
336324,
348107,
},
["Deposit Anima"] = {
336767,
360537,
360634,
},
["Bounding Shroom [DNT]"] = {
336329,
336330,
336331,
336333,
336335,
336336,
},
["[DNT] Ping Gormlings"] = {
336346,
338487,
339622,
339731,
342118,
342119,
342120,
342121,
},
["Recovering Memories (DNT)"] = {
336353,
},
["Fire Energy"] = {
336358,
374031,
},
["Summon Slimes"] = {
336361,
405589,
405590,
},
["Generous Gift"] = {
336362,
336378,
},
["Ping Self: Find Rare Mushroom [DNT]"] = {
336363,
},
["TP Credit"] = {
336366,
},
["Perk 7: Quest Complete [DNT]"] = {
336368,
},
["Cauterizing Shadows"] = {
459990,
459992,
},
["Critical Resistance"] = {
336372,
},
["[DNT] Return Hammer"] = {
336375,
},
["Give Generous Gift"] = {
336376,
},
["Harm Denial"] = {
336379,
},
["[DNT] Dummy Visual"] = {
336381,
462561,
},
["Cancel Rooted Memories (DNT)"] = {
336386,
},
["Sealed Essence Sphere"] = {
336387,
},
["Weight of Contrition"] = {
336388,
336404,
},
["Summon: Wheelbarrow"] = {
336403,
},
["Gossip Blocker [DNT]"] = {
336410,
},
["Quality"] = {
336411,
1264994,
1264995,
1265651,
1265652,
1265653,
1265654,
1265655,
1265656,
1265657,
1265658,
1265710,
1265711,
1265712,
},
["The Torch of Challenge"] = {
336414,
},
["Legendary Crafting - Rune 01 (DNT)"] = {
336419,
},
["Legendary Crafting - Rune 02 (DNT)"] = {
336421,
},
["Legendary Crafting - Rune 03 (DNT)"] = {
336422,
},
["Legendary Crafting - Rune 04 (DNT)"] = {
336423,
},
["Legendary Crafting - Rune 05 (DNT)"] = {
336424,
},
["Legendary Crafting - Rune 06 (DNT)"] = {
336425,
},
["Legendary Crafting - Rune 07 (DNT)"] = {
336426,
},
["Legendary Crafting - Rune 08 (DNT)"] = {
336427,
},
["Legendary Crafting - Rune 09 (DNT)"] = {
336428,
},
["Legendary Crafting - Rune 10 (DNT)"] = {
336429,
},
["Legendary Crafting - Rune 11 (DNT)"] = {
336430,
},
["Legendary Crafting - Rune 12 (DNT)"] = {
336431,
},
["Legendary Crafting - Armor - Boots (DNT)"] = {
336432,
},
["Legendary Crafting - Armor - Bracers (DNT)"] = {
336433,
},
["Legendary Crafting - Armor - Chest (DNT)"] = {
336434,
},
["Legendary Crafting - Armor - Gloves (DNT)"] = {
336435,
},
["Legendary Crafting - Armor - Head (DNT)"] = {
336436,
},
["Legendary Crafting - Armor - Neck (DNT)"] = {
336437,
},
["Legendary Crafting - Armor - Ring (DNT)"] = {
336438,
},
["Legendary Crafting - Armor - Cloak (DNT)"] = {
336439,
},
["Legendary Crafting - Armor - Shoulder (DNT)"] = {
336440,
},
["Legendary Crafting - Armor - Waist (DNT)"] = {
336441,
},
["Light the Flame of Challenge"] = {
336442,
},
["Legendary Crafting - Armor - Pants (DNT)"] = {
336443,
},
["Bulwark of Maldraxxus"] = {
336449,
336450,
336451,
357426,
357427,
357428,
},
["Inner Fury"] = {
336452,
},
["Credit - Asked for Transport to Mushroom Ring [DNT]"] = {
336455,
},
["[DNT] Replace Hammer"] = {
336459,
},
["Met Marasmius (DNT)"] = {
336462,
},
["Credit - Met Marasmius [DNT]"] = {
336464,
},
["Frozen Grasp Convo"] = {
336468,
},
["[DNT] Slime Trigger"] = {
336474,
},
["Credit Eligible"] = {
336476,
},
["Court Atmosphere"] = {
336483,
336484,
},
["Undead Bone Ash"] = {
336485,
},
["On the Island (DNT)"] = {
336487,
},
["Hallowed Candle"] = {
336489,
},
["Guest Moods and Tribute"] = {
336490,
},
["Total Score"] = {
336491,
},
["Dried Fire Flower"] = {
336492,
},
["Pristine Fallen Leaf"] = {
336493,
},
["Credit - Got Compost [DNT]"] = {
336495,
},
["Fates Intertwined"] = {
336496,
},
["[DNT] Periodic Dummy Ping"] = {
336500,
},
["Quest Complete: Court Gossip [DNT]"] = {
336503,
},
["[DNT] Dummy Ping"] = {
336504,
340859,
350759,
350781,
460235,
465263,
467038,
1219693,
1221651,
1221656,
1221667,
1224347,
1224402,
1224518,
1250001,
},
["Tutorial Scenario Start [DNT]"] = {
336510,
},
["Create Bottle"] = {
336511,
},
["Quest Complete: Blob of Slime [DNT]"] = {
336513,
},
["Unforgiving Slash"] = {
336515,
},
["Maldraxxi Runeaxe"] = {
336516,
},
["50% increased crit damage/healing test"] = {
336518,
},
["Minor Hexxing"] = {
336519,
},
["10% shadow bolt crit damage % modifier"] = {
336521,
},
["Icy Propulsion"] = {
336522,
378433,
},
["Quest Complete: Cluster of Seeds [DNT]"] = {
336523,
},
["Cancel Minor Hex"] = {
336525,
},
["Calculated Strikes"] = {
336526,
},
["Chronomagical Translocation"] = {
336545,
},
["Maldraxxi Runestaff"] = {
336546,
346551,
},
["Hallowed Silverglass"] = {
336549,
},
["Maldraxxi Runeblade"] = {
336550,
},
["Anima Conduit"] = {
336551,
336555,
},
["Purifying Glare"] = {
336559,
336561,
},
["Devouring Jet"] = {
337495,
},
["Searing Anima"] = {
336563,
},
["Hammer of Purification"] = {
336566,
},
["Ice Bite"] = {
336569,
},
["Righteous Anger"] = {
336578,
},
["Bug - Track target in channel issue"] = {
336594,
},
["Coordinated Offensive"] = {
336598,
336602,
},
["Devouring jet"] = {
336599,
358118,
},
["Unlock Conduit"] = {
336604,
},
["Dredshot"] = {
336605,
},
["Dredbow"] = {
336611,
},
["Worn Leather Strap"] = {
336612,
},
["Winter's Protection"] = {
336613,
382424,
},
["Darkened Ember"] = {
336615,
336619,
},
["Xuen's Bond"] = {
336616,
345690,
392986,
393058,
},
["Ember Court Timer"] = {
336617,
336620,
336622,
336623,
},
["Bulwark of Loyalty"] = {
336618,
336621,
},
["9.0 Carry Maldraxxus Thread Spool"] = {
336624,
},
["Tome of the Vanquished"] = {
336625,
},
["Summon Razorthread Spool"] = {
336627,
},
["Eternal Polearm"] = {
336628,
336629,
},
["Grounding Breath"] = {
336632,
336637,
336638,
342330,
},
["Devouring Rift"] = {
336641,
336833,
336835,
337493,
337497,
358093,
440311,
440314,
440315,
440316,
440317,
454783,
},
["Calibrated Sextant"] = {
336643,
},
["Summon Skeleton Bulwark Collision"] = {
336645,
},
["Rift Nova"] = {
336646,
336653,
336654,
},
["Fear of Loss"] = {
336652,
},
["Trial: Mad Mortimer"] = {
336655,
},
["Reborn Phoenix Exit"] = {
336658,
},
["Command: Rampage"] = {
336659,
},
["A New Friend"] = {
336665,
},
["[DNT] Torch Activated"] = {
336670,
336682,
336683,
336684,
336685,
},
["Interact - Grouper [DNT]"] = {
336672,
},
["[DNT] Summon Trap"] = {
336673,
362598,
411731,
},
["Trial: Athanos"] = {
336675,
},
["Stefan's Formal Tea"] = {
336681,
},
["Needs Tea [DNT]"] = {
336690,
348263,
348264,
},
["Struggling Fish [DNT]"] = {
336691,
},
["Learn Soulshape"] = {
336692,
},
["Challenge Banner"] = {
336694,
},
["Promoted"] = {
336695,
340344,
},
["ReverseCast: Challenge (JDA)"] = {
336696,
336698,
340347,
},
["Casual Duel"] = {
336697,
},
["Maintain: Moonberry [DNT]"] = {
336699,
},
["Summon: Moonberry [DNT]"] = {
336700,
353106,
},
["Cancel Maintain Moonberry [DNT]"] = {
336701,
},
["Receive Boon"] = {
336703,
336704,
337624,
},
["No Guard Gossip [DNT]"] = {
336706,
},
["Summon Crawlers"] = {
336709,
},
["Book of Rituals"] = {
336717,
336718,
336719,
},
["Credit - Got Large Candle Stub [DNT]"] = {
336723,
},
["Credit - Got Small Candle Stub [DNT]"] = {
336724,
},
["Credit - Got Candle Drip [DNT]"] = {
336725,
},
["Spiritual Bond"] = {
336726,
338060,
},
["Infused Arrow"] = {
336728,
},
["Elemental Equilibrium"] = {
336731,
336732,
336733,
347348,
347349,
378271,
378272,
378273,
378274,
378275,
378277,
},
["Skybreaker's Fiery Demise"] = {
378310,
},
["Deeply Rooted Elements"] = {
378270,
},
["Nesingwary's Trapping Apparatus"] = {
336744,
378759,
378761,
},
["Silent Elysian Bell"] = {
336750,
},
["Wild Spear"] = {
336753,
336754,
},
["Bind Manifestation"] = {
336756,
},
["Bristling Restoration"] = {
336757,
},
["Bramblewood Staff"] = {
336760,
},
["Jade Bond"] = {
336773,
388031,
},
["Summon Devourer [DNT]"] = {
336776,
},
["Grounding Surge"] = {
336777,
},
["[DNT] Glutharn's Chest Locked"] = {
336781,
},
["Cancel Slaughter Ping"] = {
336785,
},
["Placement Visual"] = {
336786,
},
["Mordretha Spawn RP Aura"] = {
336793,
},
["Immobilizing Stream"] = {
336796,
336797,
336799,
},
["Taxi Taxi to the Top"] = {
336800,
342640,
},
["Scenario Completed [DNT]"] = {
336802,
},
["Hollow Bite"] = {
336803,
355214,
},
["Unstable Ejection"] = {
1236932,
},
["Ragged Claws"] = {
336810,
},
["Resplendent Mist"] = {
336812,
388020,
},
["Damaged Equipment"] = {
336814,
},
["Catalyst Beam Visual"] = {
336815,
},
["Dire Command"] = {
378743,
},
["Free Souls"] = {
336820,
},
["Infernal Cascade"] = {
336821,
},
["Flamewaker's Cobra Sting"] = {
336826,
},
["Debilitating Smash"] = {
336834,
1236957,
},
["[DNT] Generic - Flying Kyrian Channel Omni Special"] = {
336836,
},
["Ysera Bombing Run (DNT)"] = {
336840,
},
["Fel Fissures"] = {
336842,
336843,
344858,
344860,
344861,
344863,
},
["Rylakstalker's Piercing Fangs"] = {
336845,
},
["Conjured Image"] = {
336846,
},
["Glaive Collection (DNT)"] = {
336847,
},
["9.0 Archaeology Power"] = {
336848,
},
["Eagletalon's True Focus"] = {
336851,
389449,
389450,
},
["Fortifying Ingredients"] = {
336853,
336874,
},
["Devouring Collapse"] = {
345636,
},
["Ping Tender"] = {
336855,
},
["Possessed Spy"] = {
336860,
},
["Beating Abomination Core"] = {
336864,
336871,
},
["Serpentstalker's Trickery"] = {
378888,
},
["Arcane Prodigy"] = {
336873,
},
["Send Event: Mortal Soul Image [DNT]"] = {
336876,
},
["Send Event: Winter Queen Image [DNT]"] = {
336877,
},
["Secrets of the Unblinking Vigil"] = {
336892,
},
["Empower Area (soulshape) [DNT]"] = {
336883,
},
["Lingering Numbness"] = {
336884,
336887,
},
["Nether Precision"] = {
336886,
383782,
},
["Dizzying Tumble"] = {
336890,
336891,
},
["Twins of the Sun Priestess"] = {
373466,
},
["Sniper's Mark"] = {
336898,
},
["Chelra the Bladewall"] = {
336905,
336906,
},
["Butcher's Bone Fragments"] = {
336908,
347827,
},
["The Party Herald"] = {
336909,
},
["Adventures Debug - Revendreth"] = {
336944,
336989,
},
["Adventures Debug - Bastion"] = {
336954,
338323,
},
["Active Volcano"] = {
336956,
337188,
337198,
337199,
338289,
},
["Dormant Volcanoes"] = {
336957,
},
["Dormant Volcano"] = {
336958,
},
["Adventures Debug - Ardenweald"] = {
336959,
338350,
},
["Blinding Trap"] = {
336971,
336975,
},
["Otherworldly Screeching"] = {
346652,
},
["Icy Grounds"] = {
336973,
},
["Soul Warden Spell Visual"] = {
336985,
337016,
337017,
337018,
},
["Discipline of the Grove"] = {
336992,
},
["Update Timers [DNT]"] = {
336993,
},
["Gift of the Lich"] = {
336999,
},
["[DNT] Absorption Complete FX"] = {
337004,
},
["Power Grapple"] = {
337006,
337679,
337711,
341713,
},
["Dreamer's Slumber"] = {
337014,
},
["Anima Seed"] = {
344447,
},
["Twigin Vehicle Enter"] = {
337019,
337740,
337895,
},
["Dark Rain"] = {
337026,
337027,
337028,
},
["[DNT] Cosmetic - Purity Beam 01"] = {
337022,
},
["[DNT] Cosmetic - Purity Beam 02"] = {
337023,
},
["[DNT] Bron Vehicle"] = {
337025,
343529,
},
["[DNT] Cosmetic - Purity Beam 03"] = {
337033,
},
["(DNT) Mikanikos FX Aura"] = {
337034,
344027,
},
["[DNT] Cosmetic - Lysonia Beam 01"] = {
337035,
},
["Anima Vortex"] = {
344443,
},
["[DNT] Generic - Kyrian Beam Channel on Stalkers"] = {
337040,
},
["Ritualist's Knowledge"] = {
337041,
},
["Relic of Demonic Synergy"] = {
337060,
},
["Ire of the Ascended"] = {
337058,
},
["Venthyr Class Ability"] = {
337059,
},
["Area Access Lockout"] = {
337062,
},
["Excision"] = {
337071,
},
["Mikanikos's Favor"] = {
337076,
},
["Mikanikos's Esteem"] = {
337077,
},
["Swift Transference"] = {
337078,
},
["Mikanikos's Boon"] = {
337080,
},
["Credit - Convinced Nadjia[DNT]"] = {
337081,
},
["Cosmetic FX"] = {
337083,
337094,
},
["Tumbling Technique"] = {
337084,
},
["Siphoned Malice"] = {
337087,
},
["Moonberry's Favor"] = {
337091,
},
["Moonberry's Esteem"] = {
337092,
},
["Color"] = {
337093,
},
["Moonberry's Boon"] = {
337095,
},
["Rising Sun Revival"] = {
337099,
},
["Calling"] = {
337100,
435227,
},
["Scalding Brew"] = {
337119,
383698,
},
["Malefic Wrath"] = {
337125,
387013,
387014,
},
["Cryo-Freeze"] = {
337123,
382292,
},
["Create Note"] = {
337127,
},
["New Recruit"] = {
342978,
343512,
343515,
},
["Trial: Echthra"] = {
337133,
},
["Celestial Effervescence"] = {
337134,
},
["Implosive Potential"] = {
337139,
},
["Diverted Energy"] = {
337136,
},
["Grim Inquisitor's Dread Calling"] = {
337142,
342997,
},
["Eurydea's Amulet"] = {
337150,
},
["The Countess's Favor"] = {
337145,
},
["The Countess's Esteem"] = {
337147,
},
["The Countess's Boon"] = {
337148,
},
["Unnerving Focus"] = {
337154,
337155,
384042,
384043,
},
["Volcano Cosmetic"] = {
337158,
},
["Balespider's Burning Core"] = {
337161,
},
["Depths of Insanity"] = {
337162,
383922,
},
["Summon Stitcher's Table"] = {
337165,
},
["Madness of the Azj'Aqir"] = {
337170,
387400,
387409,
387413,
387414,
},
["Quest Complete: Ember Court Scenario [DNT"] = {
337171,
},
["Container of Dark Will"] = {
337173,
},
["Credit - Recruiting Poster Placed [DNT]"] = {
337174,
},
["I'm a Bird"] = {
337179,
},
["Cancel I'm a Bird"] = {
337181,
},
["Arena Boss - Plague Doctor Spawn Cosmetic"] = {
337185,
},
["Arena Boss - Necromancer Spawn Cosmetic"] = {
337186,
},
["Kyrian Class Ability"] = {
337187,
},
["Necrolord Class Ability"] = {
337190,
},
["Night Fae Class Ability"] = {
337191,
339043,
},
["Magi's Brand"] = {
337192,
},
["Cosmetic - Rune Lock (DNT)"] = {
337195,
},
["Arcane Upwell"] = {
337202,
},
["Spear of Banishment"] = {
337207,
},
["[DNT] Equip Deep Echo Trident"] = {
337208,
},
["Molten Rush"] = {
337211,
337277,
},
["Screen FX"] = {
337213,
},
["Ping First Cave Clones"] = {
337216,
},
["Cosmetic Wall Busting"] = {
337219,
337233,
337236,
},
["Parasitic Pacification"] = {
337220,
337235,
},
["Summon Half-Buried Soul"] = {
337222,
},
["Warlord Boss - PvP Mechanic - Winner Emote"] = {
337223,
},
["Flame Accretion"] = {
337224,
},
["Yu'lon's Whisper"] = {
337267,
337268,
388038,
388040,
388044,
},
["Adventures Debug - All"] = {
337229,
},
["Warlord Boss - PvP Mechanic - Loser Emote"] = {
337230,
},
["Adventures Debug - Maldraxxus"] = {
337232,
341313,
},
["Cancel Phase Shift & Cancel Bird"] = {
337234,
},
["Connecting"] = {
337237,
337385,
337391,
337396,
427132,
427133,
430366,
},
["Soulshaped Audience [dnt]"] = {
337239,
},
["Artifice of the Archmage"] = {
337240,
},
["Nourishing Chi"] = {
337241,
387765,
},
["REUSE ME [DNT]"] = {
337243,
},
["Ice Blocker"] = {
337248,
342056,
},
["Parasitic Incapacitation"] = {
337249,
337251,
},
["Evasive Stride"] = {
337250,
},
["Parasitic Domination"] = {
337253,
337255,
},
["Stone Legion Statue (Male)"] = {
337256,
},
["Tempest of the Lightbringer"] = {
383396,
383427,
423591,
},
["Walk with the Ox"] = {
337264,
387219,
},
["Brawling Flame <NYI>"] = {
337271,
},
["Mordretha Floor Test"] = {
337274,
},
["Incantation of Swiftness"] = {
337275,
337278,
382293,
},
["[DNT] Aura of Darkness"] = {
337281,
337284,
},
["Add Checker"] = {
337283,
},
["Strike with Clarity"] = {
337286,
},
["Stormstout's Last Keg"] = {
383707,
},
["Summon Covenant Ability Bunny"] = {
337289,
},
["Mighty Pour"] = {
337994,
},
["Last Emperor's Capacitor"] = {
392989,
1248213,
},
["Tempest Barrier"] = {
337293,
},
["Roll Out"] = {
388810,
},
["Bone Marrow Hops"] = {
337295,
392987,
},
["Fatal Touch"] = {
394123,
450832,
},
["Invoker's Delight"] = {
388661,
},
["Imbued Reflections"] = {
337301,
},
["Vicious Contempt"] = {
337302,
383885,
},
["Way of the Fae"] = {
337303,
},
["Kill Credit: Soulbind with Niya"] = {
337306,
},
["Necrotic Blight"] = {
337308,
337309,
337321,
},
["Credit - Sootible Hat [DNT]"] = {
337314,
},
["Summon Covenant Ability Aura"] = {
337320,
},
["Runecarver Break Free (DNT)"] = {
337325,
},
["Circle Effect"] = {
337330,
338839,
},
["Cancel Circle Effect"] = {
337331,
},
["Rushing Tiger Palm"] = {
337332,
393049,
},
["Entropic Rage"] = {
337333,
},
["Keefer's Skyreach"] = {
337340,
344021,
358759,
},
["Skyreach Exhaustion"] = {
337341,
},
["Triple Thrash"] = {
337349,
},
["Trial: Kalisthene"] = {
337360,
},
["Death Splinter"] = {
337364,
337369,
337480,
339350,
339352,
339354,
339355,
},
["Docility"] = {
337363,
348242,
},
["Inert Centurion Core"] = {
337367,
},
["[DNT] Death Missile"] = {
337370,
342157,
},
["Molten Phaedrum"] = {
337374,
},
["[DNT] Charged Core"] = {
337375,
},
["Charge Unit"] = {
337376,
},
["Vibrant Faerie"] = {
337378,
},
["Wilted Faerie"] = {
337379,
},
["[DNT] Unlock Ansid's Cage"] = {
337384,
},
["Learn Fleshcraft"] = {
337388,
},
["See Usurper Simona @ Darkwall Tower"] = {
337390,
},
["Credit: Examine Elder (Backup)"] = {
337393,
},
["Soul Fissures"] = {
344856,
},
["Credit: \"Granny\" Slain (Backup)"] = {
337398,
},
["Credit: \"Nelwyn\" Confronted (Backup)"] = {
337400,
},
["Credit: Mire Tricksters Slain (Backup)"] = {
337401,
},
["Life"] = {
337402,
},
["Credit: Found Tirna Vaal (Backup)"] = {
337404,
},
["Drustbloom Embrace"] = {
337405,
},
["Health Share"] = {
337407,
337411,
455359,
455360,
},
["Credit: Continued Down Road 1 (Backup)"] = {
337409,
},
["Credit: Speak With Upset Sylvar (Backup)"] = {
337410,
},
["Stone Bond"] = {
337412,
337465,
337467,
},
["Ice Fall"] = {
337415,
},
["Shadowsplinter Rage"] = {
337419,
},
["Guide Recruited"] = {
337421,
},
["[DNT] Give Currency"] = {
337423,
},
["AICast: Queue [DNT]"] = {
337424,
},
["Evaluate Grid"] = {
337425,
337572,
337573,
337574,
340865,
},
["Unrefined Arrowheads"] = {
337426,
},
["Bundle of Stalker Arrowheads"] = {
337427,
},
["[DNT] Bron Vehicle Cancel"] = {
337428,
},
["Rescue Captives"] = {
337442,
},
["Boss Trapped"] = {
337443,
},
["AICast: Queue (Tutorial) [DNT]"] = {
337447,
},
["Credit (DNT)"] = {
337449,
344959,
345941,
457956,
467577,
468056,
},
["Trapped FX"] = {
337453,
},
["Devour Flower"] = {
337457,
},
["Summon: Muckpool Collector"] = {
337461,
},
["Fade In Effect"] = {
337464,
},
["Shattering Lance Convo 01"] = {
337468,
},
["Shattering Lance Convo 02"] = {
337469,
},
["Tear of Morning"] = {
387991,
},
["Splintering Shoots"] = {
337478,
337479,
339349,
},
["Xuen's Battlegear"] = {
392993,
},
["Jade Ignition"] = {
392979,
},
["Trial: Azaruux"] = {
337488,
},
["Annihilating Slam"] = {
337491,
},
["Pushing Wheelbarrow"] = {
337498,
344651,
348014,
},
["Request Stop"] = {
337499,
},
["Stick in Spokes"] = {
337500,
},
["Don't Show Spear [DNT]"] = {
337503,
},
["Collective Anguish"] = {
390152,
},
["Taste Test"] = {
337505,
352295,
},
["Toast: Crasher 1 (Bar Fill) [DNT]"] = {
337507,
},
["Emberlight Lantern"] = {
337512,
},
["Complete: Event (Normal) [DNT]"] = {
337514,
},
["Complete: Event (Elite) [DNT]"] = {
337515,
},
["Everburn Lantern"] = {
337517,
},
["Sudden Insight"] = {
337518,
},
["Toast: Crasher 1 (Boss) [DNT]"] = {
337519,
},
["Toast: Crasher 2 (Boss) [DNT]"] = {
337521,
},
["Toast: Crasher 2 (Bar Fill) [DNT]"] = {
337522,
},
["Toast: Crasher 3 (Boss) [DNT]"] = {
337523,
},
["Toast: Crasher 3 (Bar Fill) [DNT]"] = {
337524,
},
["Toast: Crasher 4 (Boss) [DNT]"] = {
337525,
},
["Toast: Crasher 4 (Bar Fill) [DNT]"] = {
337526,
},
["Toast: Crasher 5 (Boss) [DNT]"] = {
337527,
},
["Toast: Crasher 5 (Bar Fill) [DNT]"] = {
337528,
},
["Half-Giant Empowerment"] = {
345871,
},
["Holding Mug [DNT]"] = {
337533,
345982,
},
["Darkglare Boon"] = {
350726,
389708,
391345,
},
["Dapper Top Hat"] = {
337535,
},
["Swimsuit [DNT]"] = {
337536,
},
["Muck Jump Visuals [DNT]"] = {
337537,
},
["Delay Toggle (5 Min) [DNT]"] = {
337538,
},
["Outlaw Flag"] = {
337540,
},
["Fel Flame Fortification"] = {
337546,
389705,
393009,
},
["Trustworthy Doll"] = {
337554,
},
["Pink Doll"] = {
337555,
},
["Molten Rage"] = {
337557,
},
["Lashergenesis"] = {
344784,
},
["Chaotic Blades"] = {
337567,
408122,
},
["Chi Energy"] = {
337571,
393057,
},
["New Faerie"] = {
337575,
342612,
342613,
345434,
345685,
},
["Faerie Caretaker"] = {
337582,
},
["Hold Chalice(Fancy) - Venthyr [DNT]"] = {
337584,
346009,
},
["The Stone Ward"] = {
337585,
337590,
347962,
347963,
357524,
357525,
},
["Teleport to Target (Object) [DNT]"] = {
337593,
},
["Nightmarish Wail"] = {
337635,
},
["[DNT] Channel Necromancy Omni"] = {
337602,
342326,
},
["Ansid's Explosive"] = {
337605,
},
["Charge Armed"] = {
337606,
},
["Anima Aficionado"] = {
337607,
},
["Protected From Light [DNT]"] = {
337609,
},
["Demolition Charge"] = {
337610,
},
["Erratic Howler"] = {
337613,
348027,
356914,
},
["Copy Me"] = {
345348,
345386,
},
["Phylactery of Pain"] = {
337618,
},
["Polished Kyrian Shield"] = {
337619,
},
["Unstable Form"] = {
337620,
347980,
378965,
1277301,
},
["Tarnished Kyrian Shield"] = {
337621,
},
["[DNT] Vehicle Cancel and Reapply"] = {
337623,
},
["Reforged Kyrian Shield"] = {
337626,
},
["Power: Pain"] = {
337627,
337692,
},
["Phylactery of Suffering"] = {
337628,
},
["Power: Suffering"] = {
337630,
337693,
},
["Phylactery of Death"] = {
337632,
},
["Power: Death"] = {
337634,
337695,
},
["Phylactery of Destruction"] = {
337636,
},
["Power: Destruction"] = {
337637,
337696,
},
["Vanguard's Momentum"] = {
345046,
383314,
416869,
},
["Finnan's Luck"] = {
337639,
},
["Weaken [DNT]"] = {
337642,
},
["Brittle Bone Dust"] = {
337645,
337646,
},
["Energy Generation"] = {
337652,
},
["Tirnenn Resilience"] = {
337654,
},
["The Fifth Skull"] = {
337657,
337658,
352065,
352067,
357839,
357840,
357841,
},
["Drust Vacuum (DNT)"] = {
337660,
},
["Translucent Image"] = {
337661,
337662,
373446,
373447,
},
["Exposed to Danger"] = {
337666,
},
["Summon: Gargoyle [DNT]"] = {
337669,
},
["Inescapable Execution"] = {
337677,
},
["Move with Grace"] = {
337678,
390620,
},
["The Magistrate's Judgment"] = {
337682,
},
["Fragmented Feedback"] = {
337686,
},
["Teleport: Upper Tier"] = {
337688,
},
["Teleport: Lower Tier"] = {
337689,
},
["Linked Wormhole Cosmetics"] = {
337702,
},
["Chilled Resilience"] = {
337704,
},
["Yero Dialog"] = {
337706,
},
["[DNT] Despawn Dredgers"] = {
337708,
337713,
},
["Charitable Soul"] = {
337715,
373452,
},
["Heart-Seeking Fang"] = {
337719,
337720,
348048,
348049,
},
["Cosmetic - UseStanding Breakable (Revendreth Anima, 3 sec Duration)"] = {
337722,
},
["Cosmetic - Settle Cast"] = {
337725,
},
["Charged Expulsion"] = {
337726,
},
["Kerim's Amulet of Laceration"] = {
337728,
},
["Ionized Orb"] = {
337730,
},
["Cosmetic Aura Opened"] = {
337731,
},
["Cosmetic Deposit Anima"] = {
337732,
},
["Fan of Desolation"] = {
337735,
337758,
337769,
337975,
346723,
346724,
346725,
},
["[DNT] Taming Complete"] = {
337736,
},
["[DNT] Place Runic Keystone"] = {
337737,
},
["Stone Breaker's Combo"] = {
337739,
339645,
},
["Vile Deluge"] = {
337743,
1286461,
1286464,
},
["Fiery Brimstone"] = {
337745,
337753,
337755,
337760,
337761,
},
["Light's Inspiration"] = {
337748,
373450,
},
["Fractured Phantasma Lure"] = {
337750,
},
["[DNT] Flayedwing Taxi"] = {
337751,
},
["Taming the Flayedwing"] = {
337752,
},
["[DNT] Begin Taming"] = {
337759,
},
["Power Unto Others"] = {
337762,
},
["Reinforced Shell"] = {
337764,
},
["Reinforced Lure Casing"] = {
337765,
},
["Charm of Quickness"] = {
337794,
338384,
},
["Anima Diverter Visual State"] = {
337771,
337772,
337773,
337774,
},
["Inflorescence of the Sunwell"] = {
392907,
398901,
},
["Become a Kyrian"] = {
337779,
360992,
},
["Become a Necrolord"] = {
337781,
361033,
},
["Become a Venthyr"] = {
337782,
361039,
},
["Become a Night Fae"] = {
337784,
361041,
},
["Pain Transformation"] = {
337786,
372991,
},
["[DNT] Energy Level Tracking"] = {
337788,
},
["Exaltation"] = {
337790,
},
["Close Shave"] = {
337791,
},
["Full Head of Hair"] = {
337792,
},
["Soul Font"] = {
337793,
},
["Grease it Back"] = {
337795,
},
["Spikey"] = {
337796,
},
["Cap it up"] = {
337797,
},
["Chest Bare"] = {
337798,
},
["Moraa Stalker Effects"] = {
337799,
},
["Short Sleeve Shirt"] = {
337800,
},
["Long Sleeve Shirt"] = {
337801,
},
["Black Dye"] = {
337802,
},
["Blue Dye"] = {
337803,
},
["Green Dye"] = {
337804,
},
["Red Dye"] = {
337805,
},
["Blue Pigment Dye"] = {
337806,
},
["Green Pigment Dye"] = {
337807,
},
["Purple Pigment Dye"] = {
337808,
},
["Torture Soul"] = {
337809,
338063,
},
["Red Pigment Dye"] = {
337810,
},
["Lasting Spirit"] = {
337811,
},
["Shadowbreaker, Dawn of the Sun"] = {
337815,
},
["North Quadrant"] = {
337813,
},
["East Quadrant"] = {
337814,
},
["South Quadrant"] = {
337817,
},
["West Quadrant"] = {
337818,
},
["Conjure Shade"] = {
337821,
},
["Accelerated Cold"] = {
337822,
},
["Crowd (DNT)"] = {
337823,
344879,
350802,
359966,
},
["[DNT] Taming Step Credit"] = {
337826,
},
["Scared and Panicky"] = {
337827,
},
["[DNT] Announce Soothe"] = {
337828,
},
["[DNT] Announce Hold"] = {
337829,
},
["[DNT] Announce Praise"] = {
337830,
},
["Shake 'Em Off"] = {
337832,
},
["This Might Be Okay"] = {
337833,
},
["[DNT] Successful Remove Aura Visual"] = {
337834,
},
["Hold on Tight"] = {
337837,
},
["Bulwark of Righteous Fury"] = {
337848,
386652,
386653,
},
["Center Quadrant"] = {
337860,
},
["Set Up Quadrants"] = {
337861,
},
["Out Flank Stratagem"] = {
337862,
337864,
337866,
338156,
},
["Soulkeeper Exit (DNT)"] = {
337863,
},
["[DNT] Despawn Dredger"] = {
337867,
},
["Control Device"] = {
337868,
337882,
338014,
343350,
},
["Vanish (DNT)"] = {
337869,
337871,
},
["Summon Darion"] = {
337870,
},
["Dredger World Quest Complete"] = {
337873,
},
["Void Annihilator"] = {
337875,
},
["Applying \"Secret Weapon\""] = {
337877,
},
["Combat Flowstate"] = {
337883,
},
["Withering Plague"] = {
337884,
},
["Activating Control Measures"] = {
337885,
},
["[DNT] Bron Spawn Spell"] = {
337886,
},
["[DNT] Send Event: Fight Lost"] = {
337888,
},
["[DNT] Teleport Safety"] = {
337890,
344643,
344648,
},
["Swift Penitence"] = {
337891,
},
["Hack and Gore"] = {
337893,
337894,
},
["Stygia Animate"] = {
337896,
},
["Stygia Laden"] = {
337897,
},
["Fleeting Existence"] = {
337899,
337904,
},
["Void Scars"] = {
337901,
337902,
337903,
},
["Broker Portal"] = {
337905,
},
["Tight Formation Stratagem"] = {
337907,
337910,
337911,
338153,
},
["Enhanced Zombification"] = {
337912,
},
["[DNT] Generic - Flying Kyrian Channel - ReadySpell Anim"] = {
337913,
},
["Focused Mending"] = {
337914,
337939,
372355,
},
["Summon Test Subject"] = {
337915,
},
["Ping Dreamweaver [DNT]"] = {
337917,
},
["Unstable Gloom"] = {
337919,
337920,
337922,
},
["Slaycation"] = {
338056,
},
["WARNING: Control Instability"] = {
337931,
},
["Complete [DNT]"] = {
337932,
},
["Eradicating Blow"] = {
337934,
337936,
},
["Lumbering Form"] = {
337938,
337940,
337942,
348043,
348044,
348045,
},
["Flight to The Tremaculum"] = {
337944,
},
["Resonant Words"] = {
337947,
},
["Credit - Activated Right Pylon [DNT]"] = {
337949,
},
["Credit - Activated Left Pylon [DNT]"] = {
337951,
},
["Hunger for Flesh"] = {
337952,
},
["Mental Recovery"] = {
337954,
},
["Credit - Activated Center Pylon [DNT]"] = {
337955,
},
["Flight to The Beastwarrens"] = {
337962,
},
["Astral Protection"] = {
337964,
},
["[DNT] Set World State: Soulbind Selection"] = {
337965,
},
["Courageous Ascension"] = {
337966,
},
["Hyperlight Beam"] = {
337967,
},
["Hardened Bones"] = {
337972,
},
["Refreshing Waters"] = {
337974,
378211,
393905,
},
["Credit - Got Emeni's Remains [DNT]"] = {
337976,
},
["Summon Stoneborn"] = {
337977,
},
["[DNT] Generic - Kyrian Beam Channel (No Aura Cancels)"] = {
337978,
},
["Festering Transfusion"] = {
337979,
},
["Embrace Death"] = {
337980,
},
["Credit - Placing Emeni's Remains [DNT]"] = {
337983,
},
["Air Support"] = {
337985,
},
["Everfrost"] = {
337988,
376938,
},
["Flight Network"] = {
337990,
},
["First Real Scenario Done [DNT]"] = {
337991,
},
["Cancel Flower Conversation [DNT]"] = {
337999,
},
["Xennir's Stealth"] = {
338006,
},
["Molten Surge"] = {
338010,
},
["Absorbing Ray"] = {
338016,
},
["Sparkling Drift"] = {
338017,
338112,
338114,
},
["Summon Bron"] = {
338021,
338132,
},
["Irritating Moth Dust"] = {
338024,
},
["Smoke Arrow"] = {
338031,
338032,
},
["[DNT] Kalisthene Cleanup"] = {
338034,
},
["Construct Body: \"Iron Phillip\""] = {
338037,
},
["Misty Veil"] = {
338038,
},
["Construct Body: \"Guillotine\""] = {
338039,
},
["Construct Body: \"Sabrina\""] = {
338040,
},
["Totemic Surge"] = {
338042,
381867,
},
["Construct Body: \"Naxx\""] = {
338043,
},
["Worldbreaking"] = {
338044,
},
["Animaseed Light"] = {
338045,
},
["Bindings of Wellbeing"] = {
338046,
342173,
},
["Carrying Animaseed"] = {
338047,
},
["Spiritual Resonance"] = {
338048,
},
["Warden's Command"] = {
338051,
338053,
},
["Crippling Hex"] = {
338054,
},
["Bag of Twigin Treats"] = {
338059,
},
["[DNT] Cleanup Debuffs"] = {
338061,
},
["[DNT] Frozen Ground Initial Pool"] = {
338064,
},
["Call General Draven"] = {
338067,
338068,
338083,
338084,
338086,
347696,
},
["Smoke Arrow (DNT)"] = {
338071,
},
["Gruul's Shattered Toenail"] = {
338072,
},
["Call General Draven Convo"] = {
338087,
},
["Fleeting Wind"] = {
338089,
338093,
},
["Hardened Heavy Razor"] = {
338090,
},
["Soft Heavy Razor"] = {
338091,
},
["Prideful Manacles"] = {
338094,
},
["Tempered Manacle Chains"] = {
338095,
},
["Soft Manacle Chains"] = {
338096,
},
["Binding Cuffs"] = {
338097,
},
["[DNT] Remove Darkness"] = {
338098,
347377,
},
["Arden Apple Pie"] = {
338100,
},
["Oat Pie Crust"] = {
338101,
},
["Sliced Arden Apples"] = {
338102,
},
["Immune to Distract"] = {
338104,
},
["Steward Stew"] = {
338105,
},
["Grazer Bone Broth"] = {
338106,
},
["Diced Vegetables"] = {
338107,
},
["Spider Jerky"] = {
338110,
},
["Thick Spider Meat"] = {
338113,
},
["Ember Sauce"] = {
338115,
},
["Skewered Meats"] = {
338116,
},
["Seared Cutlets"] = {
338117,
},
["Bug Zapifier"] = {
338119,
},
["True Aim Spear"] = {
338121,
},
["Unbreakable Crystal"] = {
338123,
},
["Everburning Brand"] = {
338125,
},
["Feign Death (REUSE ME)"] = {
338133,
},
["Low Power"] = {
338134,
},
["Ritual of Soul Tracing"] = {
338135,
338136,
338143,
},
["Charred Passions"] = {
338140,
347687,
347688,
386954,
386956,
386963,
386965,
},
["Summon Dogs [DNT]"] = {
338144,
342268,
342269,
},
["[DNT] Ping Group to Fight Borgulla"] = {
338145,
},
["In Vehicle Area"] = {
338149,
},
["Warning!"] = {
338151,
},
["Ruby Rain"] = {
338165,
},
["Gross"] = {
338183,
},
["Shandris Heal (DNT)"] = {
338189,
338206,
},
["Potion of Hibernal Rest"] = {
338190,
},
["Liquid Sleep"] = {
338191,
},
["Powdered Dreamroot"] = {
338192,
},
["Flask of Measured Discipline"] = {
338194,
},
["Distilled Resolve"] = {
338195,
},
["Pulverized Breezebloom"] = {
338196,
},
["Draught of Grotesque Strength"] = {
338198,
},
["Brutal Oil"] = {
338199,
},
["Crushed Bones"] = {
338200,
},
["Elixir of Humility"] = {
338202,
},
["Refined Submission"] = {
338203,
},
["Bramblethorn Juice"] = {
338204,
},
["Rune of the Chosen"] = {
338208,
338209,
338211,
},
["Energized Battery"] = {
338210,
},
["Electro Cable"] = {
338212,
},
["Power Hammer"] = {
338213,
},
["Piston Assembly"] = {
338214,
},
["Hardened Bolts"] = {
338216,
},
["Boneclad  Stake Launcher"] = {
338217,
},
["Bone Reinforced Oxxein Tubing"] = {
338218,
},
["Handful of Oxxein Bolts"] = {
338219,
},
["Duelist's Pistol"] = {
338220,
},
["Sinvyr Barrel"] = {
338222,
},
["Sinvyr Trigger Mechanism"] = {
338223,
},
["Taking the Seat"] = {
338224,
},
["Hymnal of Respite"] = {
338225,
},
["Scroll of Calming Lyrics"] = {
338226,
},
["Ardenberry Ink"] = {
338227,
},
["Invocation of Duty"] = {
338228,
},
["Poem on Duty"] = {
338229,
},
["Opalescent Ink"] = {
338230,
},
["Litany of Might"] = {
338231,
},
["Scroll of Unyielding Strength"] = {
338232,
},
["Necrotic Ink"] = {
338233,
},
["Catalog of Sins"] = {
338234,
},
["Scroll of Castigation"] = {
338235,
},
["Prideful Ink"] = {
338236,
},
["Heightened Tensions"] = {
338237,
},
["Gem Studded Bangle"] = {
338238,
},
["Engraved Phaedrum Band"] = {
338239,
},
["Polished Gemstones"] = {
338240,
},
["Gleaming Kyranite Necklace"] = {
338241,
},
["Kyranite Dangle"] = {
338242,
},
["Solenium Wire"] = {
338243,
},
["Carved Crystal Ring"] = {
338244,
},
["Hollowed Crystal"] = {
338245,
},
["Faceted Crystal"] = {
338246,
},
["Sinister Choker"] = {
338247,
},
["Brilliant Bauble"] = {
338248,
},
["Fine Sinvyr Chain"] = {
338249,
},
["Catalyst Beam Missile Visual"] = {
338250,
},
["9.0 Anima Diversion - Grant Channeled Anima"] = {
338251,
},
["Dyed Runestag Leather"] = {
338253,
},
["Runestag Leather Strap"] = {
338254,
},
["Stalker's Leather Quiver"] = {
338255,
},
["DNT - Test Push Currency Spell"] = {
338256,
},
["Steelhide Leather Harness"] = {
338257,
},
["Steelhide Leather Belt"] = {
338258,
},
["Steelhide Leather Strap"] = {
338259,
},
["Bonestudded Fist"] = {
338260,
},
["Cleaned Hide"] = {
338262,
},
["Courtly Leather Boots"] = {
338263,
},
["Tortured Sole"] = {
338264,
},
["Softened Leather"] = {
338265,
},
["Cloak of Camouflage"] = {
338267,
},
["Bolt of Ardensilk Cloth"] = {
338269,
},
["Ardensilk Cloth"] = {
338270,
},
["Woven Gossamer Tunic"] = {
338271,
},
["Bolt of Woven Gossamer"] = {
338272,
},
["Gossamer Cloth"] = {
338273,
},
["Hydra Seed"] = {
338274,
},
["Haunting Hood"] = {
338275,
},
["Bolt of Bleakcloth"] = {
338276,
},
["Bleakcloth"] = {
338277,
},
["Looming Tapestry"] = {
338278,
},
["Bolt of Prideweave"] = {
338279,
},
["Prideweave Cloth"] = {
338280,
},
["Drop Seed"] = {
338282,
},
["Beseeching"] = {
338294,
},
["Final Cov 6 Quest: Kalisthene Guardian Aura"] = {
338302,
},
["Ping Curator"] = {
338304,
},
["Fae Fermata"] = {
338305,
},
["Earth and Sky"] = {
338307,
},
["Unending Grip"] = {
338311,
},
["Beared Soul"] = {
338313,
},
["Shattered Perceptions"] = {
338315,
},
["Aliothe's Gift"] = {
338317,
},
["Unruly Winds"] = {
338318,
390288,
},
["Haunting Apparitions"] = {
338319,
},
["Abandon \"Battle for Hibernal Hollow\""] = {
338320,
},
["[DNT] Cleanse"] = {
338328,
},
["Embrace of Earth"] = {
338329,
},
["Insatiable Appetite"] = {
338330,
},
["Mind Devourer"] = {
338332,
},
["Bind Soul Eater"] = {
338334,
338337,
342176,
342210,
},
["Rabid Shadows"] = {
338338,
373426,
},
["Swirling Currents"] = {
338339,
378094,
},
["Dissonant Echoes"] = {
338342,
},
["Heavy Rainfall"] = {
338343,
},
["Holy Oration"] = {
338345,
},
["Nature's Focus"] = {
338346,
382019,
},
["Nourished"] = {
338349,
},
["Goresplatter"] = {
442603,
452766,
459066,
461919,
461921,
},
["Inquisitor Sinstones"] = {
338354,
},
["Quest Complete [DNT]"] = {
338356,
338826,
343739,
349796,
351087,
351105,
351106,
351107,
351176,
352893,
390818,
404948,
405840,
411875,
411876,
411878,
411879,
411880,
411881,
411882,
411883,
411884,
411885,
411886,
411887,
411888,
411889,
411890,
411891,
413020,
421689,
421745,
421779,
421780,
421787,
421789,
421790,
421792,
421793,
421794,
421795,
421796,
421797,
421798,
421799,
421800,
439942,
473722,
474680,
1223641,
1302388,
},
["Horrific Vortex"] = {
338360,
338361,
},
["Kill Credits: End of Scenario [DNT]"] = {
338364,
},
["Molten Rush Stalker Cosmetic"] = {
338365,
},
["Volcano Knockback"] = {
338368,
},
["Small Talk"] = {
338369,
338373,
338376,
},
["ReverseCast: Small Talk (Speed) (JDA)"] = {
338370,
},
["Renowned Traveler"] = {
338371,
358112,
},
["Renowned Fighter"] = {
338372,
},
["ReverseCast: Small Talk (Fight) (JDA)"] = {
338374,
},
["Renowned Survivor"] = {
338375,
},
["ReverseCast: Small Talk (Survival) [DNT]"] = {
338377,
},
["Buffs"] = {
338379,
},
["Magical Bombardment"] = {
338382,
339221,
},
["Holiday Hat"] = {
338383,
400761,
400762,
400763,
400764,
400840,
401047,
421317,
421335,
421336,
421342,
421351,
421403,
421404,
421405,
426012,
426013,
426014,
474275,
474277,
474278,
474295,
1269583,
1324621,
1324641,
1324647,
1324716,
1324733,
},
["Play the Pipes"] = {
345815,
},
["Drop Stolen Memento [DNT]"] = {
338398,
},
["Summon Memento [DNT]"] = {
338399,
},
["Summon Afterimage"] = {
338400,
338402,
338403,
},
["Leecher Swipe"] = {
338401,
},
["Glacial Winds"] = {
338407,
338408,
338416,
338418,
338420,
338421,
355055,
355056,
355059,
355061,
},
["+1 Shadowlands Blacksmithing"] = {
338413,
},
["Vanity Mirror"] = {
338443,
338497,
338586,
},
["Idle Torture"] = {
338415,
342060,
},
["Conceal Mirror"] = {
338417,
338584,
},
["+1 Shadowlands Alchemy"] = {
338422,
},
["Capture Reflection"] = {
338423,
338583,
},
["+1 Shadowlands Cooking"] = {
338424,
},
["+1 Shadowlands Enchanting"] = {
338425,
},
["+1 Shadowlands Engineering"] = {
338426,
},
["+1 Shadowlands Fishing"] = {
338427,
},
["+1 Shadowlands Herbalism"] = {
338428,
},
["+1 Shadowlands Inscription"] = {
338430,
},
["+1 Shadowlands Jewelcrafting"] = {
338431,
},
["+1 Shadowlands Leatherworking"] = {
338432,
},
["+1 Shadowlands Mining"] = {
338433,
},
["+1 Shadowlands Skinning"] = {
338436,
},
["+1 Shadowlands Tailoring"] = {
338437,
},
["[DNT] Create Lesser Phial"] = {
338441,
},
["[DNT] Cooldown Aura"] = {
338442,
358511,
},
["Cancel All Vanity Auras"] = {
338444,
348832,
},
["Bug Obliterator"] = {
338448,
},
["Flimsy Net"] = {
338450,
},
["Summon Covenant Ability Missiles"] = {
338451,
338478,
},
["Kill Juggernauts"] = {
338467,
338473,
},
["[DNT] Infectious Attacks"] = {
338475,
342954,
},
["Abandon Quest or Vehicle"] = {
338476,
},
["Echo of Eonar"] = {
338489,
347458,
347660,
347662,
347663,
347665,
},
["Might of the Chosen"] = {
338479,
338500,
338513,
338533,
338545,
338546,
338549,
338550,
338551,
338571,
338572,
338573,
338574,
338575,
},
["Decoration 2: Quest Complete [DNT]"] = {
338483,
},
["Glow Effect"] = {
338484,
},
["Gormling Quest Invis"] = {
338485,
},
["Conversion Trance"] = {
338486,
},
["Unleashed Frenzy"] = {
338492,
376905,
},
["Hold Mirror"] = {
338499,
},
["Brightspark's Bottled Blaze"] = {
338505,
},
["Reset Covenant"] = {
338503,
},
["Morbid Fixation"] = {
338504,
338606,
338610,
343555,
343556,
343558,
},
["Symbiotic Relationship"] = {
1301638,
},
["Spiteful"] = {
338510,
},
["Fae Flute"] = {
338511,
338698,
339726,
339733,
},
["Gaze of Death"] = {
338512,
338515,
},
["Debilitating Malady"] = {
338516,
},
["Glacial Spike Cosmetic"] = {
338517,
346559,
},
["Song of Battle"] = {
338518,
338522,
},
["Have Fae Flute"] = {
338519,
338521,
339727,
339729,
},
["Increase Danger [DNT]"] = {
338520,
},
["Red Trail [DNT]"] = {
338526,
},
["Follower: Rahel"] = {
338527,
},
["Follower: Stonehead"] = {
338528,
},
["Follower: Simone"] = {
338529,
},
["Follower: Lost Sybille"] = {
338530,
},
["Follower: Vulca"] = {
338531,
},
["Follower: Bogdan"] = {
338532,
},
["Follower: Nemea"] = {
338534,
},
["Follower: Pelodis"] = {
338535,
},
["Follower: Sika"] = {
338536,
},
["Follower: Clora"] = {
338537,
},
["Follower: Apolon"] = {
338538,
},
["Follower: Bron"] = {
338539,
},
["Bindings of the Fleshcrafter"] = {
338540,
},
["Follower: Disciple Kosmas"] = {
338541,
},
["Follower: Guardian Kota"] = {
338543,
},
["Follower: Te'zan"] = {
338544,
},
["Follower: Master Sha'lor"] = {
338547,
},
["Follower: Qadarin"] = {
338548,
},
["Follower: Watcher Vesperbloom"] = {
338552,
},
["Convocation of the Dead"] = {
338553,
},
["Follower: Groonoomcrooek"] = {
338555,
},
["Visibility [DNT]"] = {
338557,
},
["Decrease Danger [DNT]"] = {
338558,
},
["Life Eater Spawn Pool"] = {
338562,
},
["Feed the Beast"] = {
338565,
338568,
338647,
338669,
342218,
342274,
},
["Lingering Plague"] = {
338566,
},
["Ember Court: Remove Hide Need [DNT]"] = {
338567,
},
["Blessed Armor of the Fallen"] = {
338570,
},
["Up to No Good"] = {
338576,
},
["Collective Trauma"] = {
338581,
},
["Chiseled Statue"] = {
338592,
338594,
338595,
338613,
338713,
341811,
},
["Defiance of Death"] = {
401305,
},
["Destroy Torturer's Key"] = {
338603,
},
["Bonus Happiness"] = {
338605,
350433,
},
["VIP 3: Quest Complete [DNT]"] = {
338607,
},
["Oath of the Elder Druid"] = {
338643,
},
["[DNT] Cosmetic - Gormling Burrow"] = {
338611,
338640,
339741,
},
["Vicious Bolt"] = {
338615,
},
["Pulsing Rot-hive"] = {
338623,
353749,
},
["Nobility's Guard"] = {
338618,
},
["Wings of Anima"] = {
338626,
},
["Impenetrable Gloom"] = {
338628,
},
["Combat Nullifier 07-X"] = {
338630,
},
["Peer into Torghast"] = {
338632,
},
["Nullify!"] = {
338633,
},
["Combined Craft"] = {
338634,
338635,
},
["Separate Flesh"] = {
338636,
},
["Increase Calm [DNT]"] = {
338641,
},
["Increase Excitement [DNT]"] = {
338642,
},
["Testing Complete"] = {
338644,
},
["Catch Ember Gnats"] = {
338648,
},
["Increase Cleanliness [DNT]"] = {
338649,
},
["Brutal Grasp"] = {
338651,
},
["Obliterate Ember Gnats"] = {
338655,
},
["Animate Hand"] = {
338656,
340620,
340658,
},
["Circle of Life and Death"] = {
391969,
400320,
469012,
},
["Stolen Shadehound"] = {
338659,
},
["Increase Messy [DNT]"] = {
338660,
},
["Death Aura"] = {
338662,
},
["Cosmetic Steward Sunglasses"] = {
338663,
1224642,
},
["Proliferation"] = {
338664,
},
["Idle Shadehound"] = {
338667,
},
["Primordial Arcanic Pulsar"] = {
338825,
338828,
393960,
393961,
},
["Steal Shadehound"] = {
338670,
348176,
},
["Fel Defender"] = {
338671,
},
["Formal Attire"] = {
338672,
},
["Casual Attire"] = {
338673,
},
["Soul Absorption"] = {
338676,
},
["Viscous Ink"] = {
338682,
},
["Glimmerhoof Aspect"] = {
338691,
338692,
},
["Z-z-z-Zap!"] = {
338699,
338700,
338701,
},
["Chained, Loa (DNT)"] = {
338702,
},
["Zapper Charge"] = {
338703,
},
["Transmit Energy"] = {
338704,
},
["[INTERNAL] Powerup Exclusion Aura"] = {
338708,
},
["Stoneborne Appearance"] = {
338711,
},
["Protective Flames"] = {
338714,
},
["Ceremonial Torch"] = {
338718,
},
["Energy Conversion Module"] = {
338722,
},
["Holding Torch"] = {
338723,
},
["Accumulating Energy"] = {
338724,
},
["Chained Loa, Shadra (DNT)"] = {
338727,
},
["Volatile Centurion Core"] = {
338728,
},
["Charged Anima"] = {
338729,
},
["Ever-Beating Heart"] = {
347966,
355663,
},
["Throw Core"] = {
338734,
},
["Credit + Play Scene"] = {
338735,
},
["A Little Fizzy Spice"] = {
348800,
348801,
348802,
348803,
},
["[DNT] Reality"] = {
338737,
339197,
348193,
},
["Divine Call"] = {
338741,
338748,
},
["Reaper's Hew"] = {
338742,
},
["Vitality Sacrifice"] = {
338746,
},
["Promote the Band"] = {
338745,
},
["Disable Container"] = {
338749,
},
["Enable Container"] = {
338750,
},
["Call the Hungered"] = {
338761,
},
["Majestic Runestag"] = {
338752,
338753,
},
["Soul Eater Spawn"] = {
338759,
},
["Rogi"] = {
338763,
},
["Grubber"] = {
338764,
1221339,
},
["Jeebs"] = {
338765,
},
["Smither"] = {
338766,
},
["Higgs"] = {
338767,
},
["Muckworth Muddington III"] = {
338768,
},
["Belvy"] = {
338769,
},
["Wustur"] = {
338770,
},
["Riff"] = {
338771,
},
["Raff"] = {
338772,
},
["Dredgeworth"] = {
338773,
},
["Furgus"] = {
338774,
},
["Colem"] = {
338775,
},
["Panns"] = {
338776,
},
["Start Chase"] = {
338777,
},
["Mucky"] = {
338778,
1222245,
},
["Dobb"] = {
338779,
},
["Sweepy"] = {
338780,
},
["Copperworth"] = {
338781,
},
["[DNT] Forge Stack Counter"] = {
338785,
},
["[DNT] Forge Cone"] = {
338786,
},
["Shielding Words"] = {
338787,
},
["Promote the Band [DNT]"] = {
338792,
},
["Shattered Restoration"] = {
338793,
389824,
},
["Fred"] = {
338794,
},
["Egor"] = {
338795,
},
["Lost Chalice Band Groupie"] = {
338797,
},
["Lost Chalice Band Roadie"] = {
338798,
},
["Felfire Haste"] = {
338799,
389846,
},
["My Name Is"] = {
338801,
338805,
338806,
338807,
338808,
338809,
338810,
338811,
338812,
338813,
338814,
338815,
338816,
338817,
338818,
338819,
338820,
338821,
338822,
338823,
338824,
},
["Quest Abandon [DNT]"] = {
338827,
344844,
355470,
355471,
355472,
408142,
1298662,
},
["Verdant Infusion"] = {
392410,
},
["Ravenous Consumption"] = {
338835,
},
["Summon Covenant Bracer Missiles"] = {
338841,
},
["Summon Covenant  Bracer Missiles"] = {
338842,
338843,
},
["Bone Cleave"] = {
338846,
},
["Spine Crawl"] = {
338848,
339122,
},
["Unruly Remains"] = {
338849,
339252,
},
["Lord of the Fallen"] = {
338850,
},
["Implant"] = {
440118,
455496,
},
["Running Muck"] = {
338860,
338861,
},
["Harvest Envy"] = {
338869,
338874,
},
["Earthen Blast"] = {
338864,
},
["Dance of Shadows"] = {
338865,
338871,
},
["Setting Charge"] = {
338866,
},
["Hail of Stones"] = {
338867,
},
["Hardened Muck"] = {
338872,
},
["Oil Spill"] = {
338873,
413853,
467844,
1215673,
1216332,
1216333,
1218516,
},
["Ragebringer"] = {
338904,
338913,
},
["The Jailer's Chains"] = {
338906,
},
["Refuge of the Damned"] = {
338907,
339676,
354444,
},
["[DNT] Menacing Stance"] = {
338908,
},
["Hymn of Wisdom"] = {
338909,
},
["Hymn of Humility"] = {
338910,
},
["Hymn of Courage"] = {
338912,
},
["[DNT] Teleport to Quest Start"] = {
338918,
341583,
341930,
344459,
},
["Worldedge Gorger Spawn"] = {
338919,
},
["Personal Air Filtration"] = {
338920,
},
["Hammer of Retribution"] = {
338931,
390523,
405397,
},
["Hammer of Retriubution"] = {
338932,
},
["Catch!"] = {
339033,
465297,
},
["Razor Petals"] = {
338935,
},
["Leaf Cutter"] = {
338940,
338941,
},
["[DNT] Scene - Kyrian Abduction"] = {
338942,
},
["V'lara's Cape of Subterfuge"] = {
338949,
347986,
},
["Mark of Penance"] = {
338950,
},
["Summon Xandria"] = {
338961,
},
["Barbed Assault"] = {
338962,
},
["Staggering Cry"] = {
339007,
},
["Grand Rupture"] = {
339012,
},
["Enfeebled Mark"] = {
339018,
},
["Dragon Bite"] = {
339021,
},
["Revitalizing Bite"] = {
339031,
},
["Covenant Callings"] = {
339036,
339037,
339038,
339041,
},
["Rally Swarmlings"] = {
339042,
},
["Demonic Parole"] = {
339048,
},
["[DNT] Flagquest: Death Gate"] = {
339050,
},
["Ursoc's Fury Remembered"] = {
345048,
},
["Empowered Release"] = {
339059,
},
["[DNT] Pillar Respawn Knockback"] = {
339071,
},
["[DNT] Pillar Destruction FX"] = {
339072,
},
["[DNT] Clearquest: Death Gate"] = {
339074,
},
["Commando Appearance"] = {
339076,
},
["Teleport: Area B"] = {
339079,
},
["Teleport: Area C"] = {
339081,
},
["Scenario Trigger Area"] = {
339090,
339135,
339136,
346397,
},
["\"One-Way Ticket to the Heart\" Wrap Up, New Chamber"] = {
339092,
},
["[DNT] Set Accomplishment - Revendreth"] = {
339094,
},
["[DNT] Set Accomplishment - Maldraxxus"] = {
339095,
},
["[DNT] Set Accomplishment - Bastion"] = {
339096,
},
["[DNT] Set Accomplishment - Ardenweald"] = {
339097,
},
["Ping Ruiners"] = {
339101,
339117,
},
["Incendiary Anima"] = {
339102,
339106,
},
["Runecarver Unlock - Teleport Player (DNT)"] = {
339104,
},
["RP Scene 01 Convo"] = {
339108,
},
["Spirit Attunement"] = {
339109,
},
["Heartcarver"] = {
339112,
},
["Golden Path"] = {
339114,
377128,
},
["Heart Missiles"] = {
339115,
339116,
},
["Heart Warp-In"] = {
339118,
},
["Shade Shift"] = {
339123,
1264043,
1264051,
1264099,
},
["Pure Concentration"] = {
339124,
},
["Remove Disguise"] = {
339125,
},
["Fel Celerity"] = {
339130,
},
["Submit to Darkness"] = {
339132,
339133,
},
["Apex Predator's Craving"] = {
339140,
391881,
391882,
},
["Eye of Fearful Symmetry"] = {
339142,
339143,
},
["Cat-Eye Curio"] = {
339145,
},
["Lost in Darkness"] = {
339149,
389849,
},
["Dredger Crews"] = {
339150,
},
["Relentless Onslaught"] = {
339151,
389977,
},
["Clear All Cleaning Tracking Quests [DNT]"] = {
339152,
},
["Venomarrows"] = {
339155,
},
["No Parachute"] = {
339158,
},
["Easy Mode"] = {
339161,
},
["Tea Time"] = {
339166,
},
["Summon Kyrian"] = {
339171,
358877,
},
["Edge of World Teleport"] = {
339177,
},
["Chain Slam (Root)"] = {
339181,
},
["Elysian Dirge"] = {
339182,
},
["Essential Extraction"] = {
339183,
},
["Lavish Harvest"] = {
339185,
},
["Chain Bleed"] = {
339189,
},
["[DNT] Kill Credit: Chest 2"] = {
339191,
},
["[DNT] Kill Credit: Chest 3"] = {
339192,
},
["[DNT] Kill Credit: Mantle"] = {
339198,
},
["Dismiss Mograine"] = {
339200,
},
["Hurl Slime"] = {
339201,
339202,
339208,
339725,
341239,
342742,
342768,
},
["Kill Credit: All Jars [DNT]"] = {
339204,
},
["Kill Credit: 1 Jar [DNT]"] = {
339205,
},
["Living Slime"] = {
339206,
343785,
343786,
343787,
},
["Dancing with Fate"] = {
339228,
389978,
},
["Exposed Wound"] = {
410147,
},
["Serrated Glaive"] = {
339230,
390154,
},
["Growing Inferno"] = {
339231,
390158,
},
["Light of Atonement"] = {
339234,
339235,
},
["Stalker Visual"] = {
339238,
},
["Follower: Ashraka"] = {
339245,
},
["Follower: Gorgelimb"] = {
339246,
},
["Follower: Talethi"] = {
339247,
},
["Follower: Xertora"] = {
339248,
},
["Follower: Rattlebag"] = {
339249,
},
["Follower: Velkein"] = {
339250,
},
["Malicious"] = {
339254,
341189,
341194,
350961,
350962,
},
["Request of the Highlord Conversation"] = {
339255,
},
["Pedestal Collision Controller"] = {
339258,
},
["Piercing Verdict"] = {
339259,
},
["Malicious Strike"] = {
339260,
339263,
339266,
},
["Marksman's Advantage"] = {
339264,
},
["Light's Barding"] = {
339268,
},
["Resolute Barrier"] = {
339272,
389359,
},
["Giblet Missiles"] = {
339277,
},
["Lysonia's Call"] = {
339278,
},
["Smuggled Cache"] = {
339280,
},
["Accrued Vitality"] = {
339282,
386613,
},
["[DNT] Apply Phase"] = {
339285,
},
["Mortanis Transform"] = {
339286,
},
["Summon Giblets"] = {
339287,
},
["Glimpse Into Darkness"] = {
339290,
339323,
},
["Wrench Evil"] = {
339292,
460720,
},
["9.0 Oribos intro - Activate Revendreth Gate - Credit"] = {
339294,
},
["[DNT] Summon Alderyn"] = {
339299,
339300,
},
["Exploding Gorm"] = {
339302,
},
["Rapid Strikes Return Charge"] = {
339308,
},
["[DNT] Summon Myn'ir"] = {
339310,
339312,
},
["Kaal Draven Conversation 1"] = {
339314,
},
["Echoing Blessings"] = {
339316,
387801,
},
["Lighting Brazier"] = {
339327,
1302887,
},
["[DNT] Kill Credit: Restore Instructor"] = {
339328,
},
["Restoring"] = {
360473,
401350,
401354,
403301,
403302,
409326,
409331,
409346,
409348,
},
["Norgannon's Sagacity"] = {
339443,
339445,
},
["Fall of Night"] = {
339342,
},
["Judgment of the Arbiter"] = {
339567,
},
["Sephuz's Proclamation"] = {
339463,
345675,
},
["Stable Phantasma Lure"] = {
339360,
},
["[DNT] Summon Oculus"] = {
339356,
339357,
},
["Resting Book [DNT]"] = {
339362,
},
["Huntsman Altimor Achievement - Margore Check"] = {
339363,
},
["Huntsman Altimor Achievement - Margore Complete"] = {
339365,
},
["[DNT] Phase: Acolyte's Corpse"] = {
339366,
},
["Bladed Swing"] = {
339368,
},
["Harrowing Punishment"] = {
339370,
},
["Impenetrable Chitin"] = {
339373,
},
["Truth's Wake"] = {
339374,
383350,
403696,
},
["Harmony of the Tortollan"] = {
339377,
},
["Shade of Terror"] = {
339379,
},
["Given the Slip!"] = {
339394,
},
["Huntsman Altimor Achievement - Bargast Check"] = {
339395,
},
["Huntsman Altimor Achievement - Bargast Complete"] = {
339396,
},
["Rejuvenating Wind"] = {
339399,
385539,
},
["Huntsman Altimor Achievement - Hecutis Check"] = {
339401,
},
["Sinheart Volley"] = {
339402,
339405,
339407,
339409,
339410,
},
["Huntsman Altimor Achievement - Hecutis Complete"] = {
339403,
},
["On the Case!"] = {
339404,
429556,
},
["Case Closed [DNT]"] = {
339406,
},
["Demonic Momentum"] = {
339411,
},
["Hiding From Justice"] = {
339413,
},
["Cancel Case Aura [DNT]"] = {
339414,
},
["Landing Anchor"] = {
339422,
},
["Soul Furnace"] = {
339423,
339424,
391165,
391166,
391172,
},
["Hungering Void"] = {
339426,
339969,
339980,
345218,
445428,
},
["Untie Corpse"] = {
339428,
},
["[DNT] Vorkai Run to Spawn"] = {
339435,
},
["Magic Words"] = {
339436,
339438,
339477,
339491,
},
["[DNT] Ping Instructor"] = {
339442,
},
["Punishment"] = {
339447,
340042,
383136,
392263,
403530,
},
["[DNT] Ping Tap List"] = {
339449,
1258868,
},
["Call Sabrina"] = {
339456,
},
["Quill Treasure"] = {
339452,
},
["Corrupting Leer"] = {
339455,
},
["Resilience of the Hunter"] = {
339459,
339461,
},
["Waken"] = {
339465,
},
["Commission Sculpture"] = {
339466,
},
["Collecting Tome"] = {
339467,
},
["Surprise 9: Quest Complete [DNT]"] = {
339468,
},
["Breathless Darkness"] = {
339474,
341850,
},
["Holding Torch [DNT]"] = {
339473,
},
["Cancel All"] = {
339479,
},
["Rolling Agony"] = {
339481,
},
["Anima Flay"] = {
339483,
339489,
339514,
339519,
},
["Basalt Ward"] = {
339486,
},
["Granite Ward"] = {
339494,
},
["Push Covenant Choice for alts"] = {
339497,
},
["Push Covenant Choice Quest for Alts"] = {
339499,
},
["Focused Malignancy"] = {
339500,
399668,
},
["[DNT] Loot Aura"] = {
339502,
339503,
},
["Eternal Forge -> Miri's Chapel"] = {
339504,
},
["Phantasma Demon Essence"] = {
339507,
},
["Illusory Guise"] = {
339508,
339509,
339515,
345391,
},
["Miri's Chapel -> Eternal Forge"] = {
339512,
},
["Mushroom Mine"] = {
339513,
340851,
},
["Virtuous Command"] = {
339518,
383304,
},
["Theater of Pain Ghostly Visual"] = {
339520,
},
["Trial: Alderyn and Myn'ir"] = {
339523,
},
["Echoes of Carnage Gladiator Dummy (1 targets 2)"] = {
339524,
},
["9.0 Maw - Torghast - Grant StatSoulkeeper"] = {
339526,
},
["Echoes of Carnage Gladiator Dummy (2 targets 1)"] = {
339530,
},
["Templar's Vindication"] = {
339531,
383274,
},
["Desperate Eradication"] = {
339579,
},
["NPE - Horde - General Aura"] = {
339533,
},
["Teleporting to Safety"] = {
339535,
},
["[DNT] Carrying Crate"] = {
339539,
404036,
422098,
},
["Transmute Stygia"] = {
339541,
339549,
},
["[DNT] Ping Vehicle"] = {
339542,
1289157,
},
["[DNT] Fade to Black"] = {
339543,
339544,
339761,
339763,
351474,
351475,
360055,
360056,
365580,
365581,
366208,
366209,
366973,
366997,
369445,
422408,
422411,
447184,
473865,
473866,
1223128,
1247586,
1247587,
1247589,
1247590,
1293629,
},
["Summon Gladiator Echo"] = {
339551,
339566,
339792,
339802,
339804,
339807,
339808,
339809,
339853,
},
["Cheetah's Vigor"] = {
339558,
},
["Echo of Battle Poof Out"] = {
339561,
},
["Fed Oats (DNT)"] = {
339562,
},
["Wilted Sanguine Roses"] = {
339563,
},
["Bouquet of Wilted Sanguine Roses"] = {
339565,
},
["Enkindled Spirit"] = {
339570,
},
["Collect Creeper"] = {
339571,
339572,
},
["Echoes of Carnage"] = {
339575,
},
["Bouquet of Blooming Sanguine Roses"] = {
339574,
},
["Withering Bolt"] = {
339576,
386976,
},
["Borne of Blood"] = {
339578,
},
["Cancel Drust Vacuum [DNT]"] = {
339580,
},
["Push Covenant Redemption Quest"] = {
339582,
339773,
339774,
339775,
},
["Groomed Blanchy (DNT)"] = {
339583,
},
["Demon Muzzle"] = {
339587,
339589,
388111,
394933,
1266329,
},
["Scarlet Tip Spiderling"] = {
339591,
},
["Blanchy Horseshoes (DNT)"] = {
339594,
},
["Watered Blanchy (DNT)"] = {
339595,
},
["Blanket for Blanchy (DNT)"] = {
339597,
},
["[DNT] Detection Circle"] = {
339598,
},
["Murder Prey"] = {
339599,
345424,
345425,
},
["Rupturing Stone"] = {
339600,
339601,
339602,
},
["Rocky Backhand"] = {
339604,
},
["Maw Infernous Defeated Convo"] = {
339616,
},
["Explosion [DNT]"] = {
339624,
339628,
},
["Summon Sentry Blair"] = {
339630,
},
["Kel'Thuzad Approach Convo"] = {
339633,
},
["Ripped Soul AoE"] = {
339638,
},
["Summon Sentry Lenuvas"] = {
339640,
},
["Roaring Fire"] = {
339644,
391178,
},
["Vampire Barrel [DNT]"] = {
339653,
},
["Carnivorous Stalkers"] = {
339656,
339673,
386194,
386195,
},
["Restock Decorations"] = {
339657,
},
["Spectral Axe"] = {
339658,
},
["[DNT] Ping Acolyte"] = {
339659,
339662,
339666,
339667,
},
["Cleaning Complete: Decorations [DNT]"] = {
339661,
},
["Infusing rubies"] = {
339665,
339702,
},
["The Count"] = {
339705,
},
["Sinfall Screecher"] = {
353587,
},
["Wending Fate"] = {
339681,
339754,
339758,
},
["Summon Stone Fiend [DNT]"] = {
339687,
},
["Weakness: Blistering Pool"] = {
339688,
},
["[DNT] DK Channel"] = {
339689,
},
["Instakill [DNT]"] = {
339691,
339696,
408587,
},
["Danger: Freezing Ground"] = {
339692,
},
["Become a Kyrian Again"] = {
339694,
360991,
},
["Engorging Breath"] = {
339703,
},
["Ferocious Appetite"] = {
339704,
},
["Kill Credit: Lost Sinstone"] = {
339710,
},
["[DNT] Create Scroll"] = {
339711,
},
["Resplendent Light"] = {
339712,
390765,
392902,
},
["Stampeding Rush"] = {
339713,
340415,
},
["Summon Bullrider Echo"] = {
339714,
339887,
340366,
},
["[DNT] Summon Goliath"] = {
339715,
},
["[DNT] Dispel Disguise"] = {
339716,
},
["Summon Arsenal"] = {
339717,
},
["[DNT] Summon Praetor"] = {
339719,
},
["[DNT] Summon Phalynx"] = {
339720,
},
["Juvenile Mire Creeper"] = {
339722,
},
["Pulverizing Meteor"] = {
342544,
},
["Restock Entertainment"] = {
339730,
},
["Cleaning Complete: Entertainment [DNT]"] = {
339732,
},
["Apples for Blanchy (DNT)"] = {
339734,
},
["Wide Awake"] = {
415179,
},
["Applying Glamour"] = {
339739,
},
["Arrow [DNT]"] = {
339740,
456279,
472277,
},
["Maw Egg"] = {
339743,
339752,
},
["[DNT] Create Book"] = {
339748,
},
["[DNT] Create Quill"] = {
339749,
},
["One With the Beast"] = {
339750,
},
["Become a Venthyr Again"] = {
339755,
361037,
},
["Become a Necrolord Again"] = {
339756,
361036,
},
["Become a Night Fae Again"] = {
339757,
361038,
},
["[DNT] Soulseeker Crystal Charge"] = {
339760,
},
["Get Grooming Brush (DNT)"] = {
339765,
},
["Tyrant's Soul"] = {
339766,
},
["Skip Oribos Intro (DNT)"] = {
339771,
},
["[DNT] Kill Credit: Soulseeker Crystal Charged"] = {
339779,
},
["Primus Staff Cosmetic"] = {
339780,
},
["Get Horseshoe (DNT)"] = {
339785,
},
["Cleaning Complete: Refreshments [DNT]"] = {
339786,
},
["Restock Refreshments"] = {
339787,
},
["Breath Deep"] = {
339793,
339794,
},
["Betrayed Fury"] = {
339801,
339815,
},
["Swarm of Rats"] = {
339803,
},
["Mawrat Maul"] = {
339820,
339828,
},
["Retrieve Staff Cosmetic"] = {
339829,
},
["Primus Staff Equipped"] = {
339831,
},
["Cleaning Complete: Security [DNT]"] = {
339837,
},
["Restock Security"] = {
339839,
},
["Mawrat Pounce"] = {
339844,
354346,
},
["Fel Commando"] = {
339845,
339848,
},
["Toast: Amenities - Decoration 1 (Fires) [DNT]"] = {
339850,
351055,
},
["Toast: Amenities - Decoration 2 (Memories) [DNT]"] = {
339851,
},
["Toast: Amenities - Decoration 2 (Thief) [DNT]"] = {
339852,
},
["Toast: Amenities - Decoration 3 (Mirrors) [DNT]"] = {
339854,
},
["Toast: Amenities - Decoration 3 (Prisoners) [DNT]"] = {
339855,
},
["Toast: Amenities - Entertainment 1 (Quiz) [DNT]"] = {
339856,
},
["Toast: Amenities - Entertainment 1 (Ritual) [DNT]"] = {
339857,
},
["Toast: Amenities - Entertainment 2 (Cleaner) [DNT]"] = {
339858,
},
["Toast: Amenities - Entertainment 2 (Ride Gorm) [DNT]"] = {
339859,
},
["Toast: Amenities - Entertainment 3 (Band) [DNT]"] = {
339860,
},
["Toast: Amenities - Entertainment 3 (Dance) [DNT]"] = {
339861,
},
["Toast: Amenities - Refreshment 1 (Serve Tea) [DNT]"] = {
339863,
351076,
},
["Toast: Amenities - Refreshment 2 (Food Fight) [DNT]"] = {
339864,
},
["Toast: Amenities - Refreshment 2 (Waiter) [DNT]"] = {
339865,
},
["Toast: Amenities - Refreshment 3 (Forage) [DNT]"] = {
339866,
},
["Toast: Amenities - Refreshment 3 (Planters) [DNT]"] = {
339867,
},
["Toast: Surprise 1 [DNT]"] = {
339868,
},
["Toast: Surprise 8 [DNT]"] = {
339875,
},
["Toast: Surprise 9 [DNT]"] = {
339876,
},
["Toast: Surprise 10 [DNT]"] = {
339877,
},
["Toast: Surprise 12 [DNT]"] = {
339879,
},
["Toast: Surprise 13 [DNT]"] = {
339880,
},
["Toast: Surprise 14 [DNT]"] = {
339881,
},
["Toast: Surprise 15 [DNT]"] = {
339882,
},
["Massive Anima Orb"] = {
339883,
339884,
},
["Anima Infection"] = {
339885,
},
["Feast on Anima"] = {
339886,
},
["Duplicitous Havoc"] = {
339890,
},
["Ashen Remains"] = {
339892,
387252,
},
["Repeat Decree"] = {
339895,
},
["Combusting Engine"] = {
339896,
339986,
},
["Teleporter VFX"] = {
339902,
},
["Repent"] = {
339903,
},
["Margrave Sin'Dane"] = {
339909,
},
["Spear of Destiny"] = {
339916,
339917,
339919,
339953,
340142,
343479,
},
["Necromantic Trail"] = {
339918,
339968,
391964,
391979,
},
["Sharpshooter's Focus"] = {
339920,
},
["Mantle of Eternal Victory"] = {
339923,
},
["Brutal Projectiles"] = {
339924,
339928,
339929,
},
["Destructive Reverberations"] = {
339939,
},
["Quest Abandon - Audience with the Arbiter"] = {
339940,
},
["Soul Well Credit"] = {
339941,
},
["Balance of All Things"] = {
394048,
},
["Phalynx Bite"] = {
339947,
},
["Disturb the Peace"] = {
339948,
},
["Aerial Offensive Target Aura"] = {
339951,
},
["Metal Swipe"] = {
339954,
},
["Anima Spawn"] = {
339955,
},
["[DNT] Placeholder RTC : Kel'Thuzad Defeated"] = {
339964,
},
["Pacifying Mists"] = {
339966,
339978,
},
["Third Eye"] = {
339970,
},
["Engulfing Void"] = {
339971,
},
["Deadly Chain"] = {
339973,
},
["Animatic Dash"] = {
339977,
340139,
340141,
},
["Booksmart"] = {
340020,
},
["Untempered Dedication"] = {
339987,
387814,
387815,
},
["Armistice Convo"] = {
339988,
},
["Bloodgorge Teleport"] = {
339989,
},
["Denouement Convo"] = {
339993,
},
["Choose Bastion (DNT)"] = {
339995,
},
["Despawn [DNT]"] = {
339996,
345212,
1264635,
},
["Choose Maldraxxus (DNT)"] = {
340001,
},
["Balmedar's Redemption Convo"] = {
340003,
},
["Choose Ardenweald  (DNT)"] = {
340005,
},
["Vengeful Shock"] = {
340006,
},
["Choose Revendreth (DNT)"] = {
340008,
},
["Punish the Guilty"] = {
340012,
},
["Shadowlands Alt Check (DNT)"] = {
340017,
340497,
344434,
},
["Kel'Thuzad Defeated"] = {
340021,
},
["Dredger Butler Certification"] = {
340022,
},
["Resolute Defender"] = {
340023,
385422,
},
["Nika"] = {
340024,
},
["Increased Scrutiny"] = {
340028,
},
["Royal Decree"] = {
340030,
},
["Powerful Precision"] = {
340033,
},
["Pauldrons of Imperium"] = {
340035,
},
["Aerial Offensive Disable Target Aura"] = {
340039,
},
["Infernal Brand"] = {
340041,
340048,
387475,
387478,
},
["Cypher of Obfuscation"] = {
340050,
},
["Stylish Parasol - WIP"] = {
340052,
},
["Green Parasol - WIP"] = {
340054,
},
["Purple Party Parasol - WIP"] = {
340055,
},
["Heart Piercer"] = {
340058,
},
["Brooding Pool"] = {
340063,
},
["Criteria Check"] = {
340064,
},
["Tweet!"] = {
409378,
},
["Belch Organs"] = {
340071,
340072,
},
["Tiny Toxic Blade"] = {
343474,
381800,
},
["Dashing Scoundrel"] = {
340426,
381797,
},
["Doomblade"] = {
381673,
},
["Greenskin's Wickers"] = {
340573,
386823,
394131,
},
["Guile Charm"] = {
340580,
},
["Concealed Blunderbuss"] = {
340587,
},
["Akaari's Soul Fragment"] = {
341111,
},
["The Rotten"] = {
341134,
382015,
394203,
},
["Starfly Trail"] = {
340093,
},
["Master Assassin's Mark"] = {
340094,
},
["Dead End 1 [DNT]"] = {
340099,
},
["Collect Starfly"] = {
340101,
},
["Anima Bound"] = {
340106,
},
["Trial: Craven Corinth"] = {
340105,
},
["Trial: Splinterbark Nightmare"] = {
340108,
},
["Dead End 2 [DNT]"] = {
340113,
},
["Enraging Anguish"] = {
340117,
},
["Dead End 3 [DNT]"] = {
340123,
},
["Dead End 4 [DNT]"] = {
340124,
},
["Dead End 5 [DNT]"] = {
340125,
},
["Return 2 [DNT]"] = {
340126,
},
["Return 3 [DNT]"] = {
340127,
},
["Return 4 [DNT]"] = {
340128,
},
["Return 5 [DNT]"] = {
340129,
},
["Summon Ghostly Contender"] = {
340132,
},
["Ornate Mirror [DNT]"] = {
340133,
},
["Windblade Whirl"] = {
340144,
},
["Charged Attacks"] = {
340146,
},
["Skyward Leap"] = {
340149,
},
["[DNT] Waves Done Ping"] = {
340150,
},
["[DNT] Prereq: Broker Caravan"] = {
340151,
},
["Regurgitated Kyrian Wings"] = {
340155,
340156,
},
["Skyward Spear"] = {
340154,
340157,
},
["Service In Stone"] = {
340159,
340217,
340223,
340454,
340457,
340462,
340463,
},
["Radiant Breath"] = {
340163,
},
["Collect Teachings"] = {
340164,
340181,
340187,
340195,
},
["Fungal Buoyancy"] = {
340167,
340173,
340179,
},
["[DNT] Lich Visual"] = {
340175,
},
["Eyes of the Lich"] = {
340177,
},
["The Long Summer"] = {
340185,
},
["Prideful"] = {
340186,
340384,
340880,
342333,
},
["Pool of Radiance"] = {
340189,
340470,
},
["Righteous Might"] = {
340192,
},
["Special Ingredients"] = {
340196,
340198,
340199,
},
["Maw Rattle"] = {
340201,
},
["Curse of Renagal's Pact"] = {
340202,
},
["Hallowed Discernment"] = {
340212,
},
["[DNT] Broker Caravan"] = {
340205,
},
["Curse of Teramanik's Legacy"] = {
340206,
},
["Hide and Wait"] = {
340215,
340216,
340220,
},
["Ringing Clarity"] = {
340218,
},
["Remove Aura-Learn Special Recipes - Inscription Ardenweald"] = {
340221,
},
["Relentless Mauling"] = {
340224,
340226,
340228,
340236,
340240,
},
["Soul Tithe"] = {
340229,
},
["Remove Aura-Learn Special Recipes - Alchemy Revendreth"] = {
340230,
},
["Remove Aura-Learn Special Recipes - Blacksmithing Revendreth"] = {
340231,
},
["Remove Aura-Learn Special Recipes - Cooking Revendreth"] = {
340232,
},
["Remove Aura-Learn Special Recipes - Enchanting Ardenweald"] = {
340233,
},
["Remove Aura-Learn Special Recipes - Engineering Ardenweald"] = {
340234,
},
["Remove Aura-Learn Special Recipes - Jewelcrafting Revendreth"] = {
340235,
},
["Remove Aura-Learn Special Recipes - Leatherworking Revendreth"] = {
340237,
},
["Remove Aura-Learn Special Recipes - Tailoring Revendreth"] = {
340239,
},
["Grant Covenant Spells (DNT)"] = {
340243,
},
["Remove Aura-Learn Special Recipes - Cooking Ardenweald"] = {
340244,
},
["Remove Aura-Learn Special Recipes - Blacksmithing Ardenweald"] = {
340245,
},
["Remove Aura-Learn Special Recipes - Alchemy Ardenweald"] = {
340246,
},
["Remove Aura-Learn Special Recipes - Tailoring Ardenweald"] = {
340247,
},
["Remove Aura-Learn Special Recipes - Leatherworking Ardenweald"] = {
340248,
},
["Remove Aura-Learn Special Recipes - Jewelcrafting Ardenweald"] = {
340249,
},
["Remove Aura-Learn Special Recipes - Cooking Bastion"] = {
340250,
},
["Remove Aura-Learn Special Recipes - Blacksmithing Bastion"] = {
340251,
},
["Remove Aura-Learn Special Recipes - Alchemy Bastion"] = {
340252,
},
["Remove Aura-Learn Special Recipes - Inscription Bastion"] = {
340253,
},
["Remove Aura-Learn Special Recipes - Engineering Bastion"] = {
340254,
},
["Remove Aura-Learn Special Recipes - Enchanting Bastion"] = {
340255,
},
["Remove Aura-Learn Special Recipes - Tailoring Bastion"] = {
340256,
},
["Remove Aura-Learn Special Recipes - Leatherworking Bastion"] = {
340257,
},
["Remove Aura-Learn Special Recipes - Jewelcrafting Bastion"] = {
340258,
},
["Remove Aura-Learn Special Recipes - Tailoring Maldraxxus"] = {
340259,
},
["Remove Aura-Learn Special Recipes - Leatherworking Maldraxxus"] = {
340260,
},
["Remove Aura-Learn Special Recipes - Jewelcrafting Maldraxxus"] = {
340261,
},
["Remove Aura-Learn Special Recipes - Inscription Maldraxxus"] = {
340262,
},
["Remove Aura-Learn Special Recipes - Engineering Maldraxxus"] = {
340263,
},
["Remove Aura-Learn Special Recipes - Enchanting Maldraxxus"] = {
340264,
},
["Remove Aura-Learn Special Recipes - Cooking Maldraxxus"] = {
340265,
},
["Remove Aura-Learn Special Recipes - Blacksmithing Maldraxxus"] = {
340266,
},
["Remove Aura-Learn Special Recipes - Alchemy Maldraxxus"] = {
340267,
},
["Fatal Decimation"] = {
340268,
},
["Remove Aura-Learn Special Recipes - Enchanting Revendreth"] = {
340269,
},
["Remove Aura-Learn Special Recipes - Engineering Revendreth"] = {
340270,
},
["Remove Aura-Learn Special Recipes - Inscription Revendreth"] = {
340272,
},
["Boneguard Lt Spell Picker"] = {
340287,
},
["Manifestation of Pride"] = {
340290,
340381,
340382,
340383,
},
["Beam Rune to Boss [DNT]"] = {
340296,
},
["Anchoring Rune Barrier"] = {
340297,
},
["Do Not Give Butler Credit [DNT]"] = {
340302,
},
["Give Butler Credit [DNT]"] = {
340303,
},
["Initialize Butler [DNT]"] = {
340306,
},
["Deepscar's Frenzy"] = {
340308,
340309,
},
["Ardenweald Manners"] = {
340312,
},
["Catastrophic Origin"] = {
340316,
},
["Sloth Targeter"] = {
340317,
},
["Lust Targeter"] = {
340318,
},
["Greed Targeter"] = {
340319,
},
["Bastion Manners"] = {
340323,
},
["Hungering Heart"] = {
340325,
340332,
340335,
},
["Maldraxxus Manners"] = {
340326,
},
["Revendreth Manners"] = {
340327,
},
["Blackout Butler"] = {
340328,
},
["On Break"] = {
340329,
},
["Bastion Manners - Visuals [DNT]"] = {
340338,
},
["Training for Promotion"] = {
340346,
},
["Soul Eater"] = {
340348,
363324,
363331,
368566,
415010,
},
["Duelist's Insight"] = {
340349,
},
["Access to Perdition Hold"] = {
340350,
},
["Access to the Beastwarrens"] = {
340351,
},
["Yeet Self [DNT]"] = {
340353,
},
["Remove Final Barrier [DNT]"] = {
340354,
},
["Loyal Recruit"] = {
340360,
340362,
340442,
340443,
},
["Curse of Demoltrov's Rites"] = {
340361,
},
["[DNT] Necro Dissolve Out"] = {
340368,
},
["[DNT] Necrotic Bolt"] = {
340369,
342620,
},
["Trial: Thran'tiok"] = {
340371,
},
["Bloody Tantrum"] = {
340374,
340375,
},
["[DNT] Generic - Maldraxxus Nova"] = {
340377,
},
["Necrolord's Command"] = {
349928,
},
["Sabriel Slash"] = {
340380,
340389,
},
["Bonecleaver"] = {
340385,
},
["Trial: Nuuminuuru"] = {
340388,
},
["Purification Fetish"] = {
340418,
},
["Heavy-Horned"] = {
340392,
},
["Distressed"] = {
340394,
457513,
},
["Summon Monster"] = {
340396,
},
["Drustform"] = {
340397,
},
["Mount Up!"] = {
340399,
442689,
442693,
442699,
442703,
442705,
442706,
464298,
464301,
468391,
},
["[DNT] Play Flute"] = {
340400,
},
["Drust Beam"] = {
340402,
},
["[DNT] Ping Rider"] = {
340406,
},
["Belligerent Boast"] = {
342495,
342595,
},
["[DNT] Ping Lunarwind"] = {
340408,
},
["Focus Empowered [DNT]"] = {
340420,
},
["[DNT] Ping Group to Cancel Fight Against Borgulla"] = {
340427,
},
["[DNT] Ping Group to Finish Fight Against Borgulla"] = {
340428,
},
["Anima Targeter"] = {
340432,
},
["Shadowlands Complete (DNT)"] = {
340436,
},
["Cancel Bloody Thrash Meteor Visual"] = {
340437,
},
["Quest Tracker Talethi"] = {
340440,
340447,
},
["Hurl Plague Barrel"] = {
340441,
},
["Quest Tracker Xertora"] = {
340444,
},
["Censer of Suffocating Shadows"] = {
340445,
340585,
},
["Mark of Envy"] = {
340446,
},
["Tollar's Dancing Garments"] = {
340448,
},
["Form of Darkness"] = {
340451,
},
["Quest Tracker Velkein"] = {
340455,
},
["Call Toothpick"] = {
340466,
},
["Kollect Weapon"] = {
340468,
},
["[DNT] Curator's Mirror Corpse Teleport"] = {
340475,
},
["[DNT] Crypt Corpse Catcher"] = {
340476,
345377,
348039,
},
["Explosive Fungistorm"] = {
340482,
},
["Allaying"] = {
345140,
},
["Allaying Crook"] = {
340485,
340486,
340491,
},
["Allayed"] = {
340488,
},
["Brazier Swap"] = {
340490,
},
["Terrifying Slam"] = {
427001,
427002,
451116,
451117,
},
["Pacified Spirit"] = {
340502,
},
["Zerekriss"] = {
340505,
},
["Korinna's Release"] = {
340507,
},
["Test Sparkles"] = {
340510,
},
["Cancel Test Sparkles"] = {
340511,
},
["Impaling Gaze"] = {
340512,
340528,
},
["[DNT] KT Ritual Channel"] = {
340513,
},
["[DNT] Convo: Reagents Placed"] = {
340515,
},
["[DNT] Coffer Opened"] = {
340518,
},
["[DNT] KT Stab"] = {
340521,
},
["[DNT] Event: KT Ritual Fails"] = {
340522,
},
["[DNT] Event: KT Calls Guards"] = {
340523,
},
["[DNT] Necromantic Feedback"] = {
340525,
},
["Tough as Bark"] = {
340529,
},
["Smorgasbord"] = {
340530,
340535,
},
["[DNT] Play IGC: Uther 2.5D"] = {
340531,
},
["Necromantic Feedback"] = {
340532,
},
["[DNT] Kick"] = {
340536,
340537,
340538,
},
["Mystery Meat"] = {
340539,
340548,
},
["Ursine Vigor"] = {
340540,
377842,
},
["Innate Resolve"] = {
340543,
377811,
},
["Stimulate Regeneration"] = {
340544,
},
["Tireless Pursuit"] = {
340545,
377801,
},
["Unstoppable Growth"] = {
340549,
382559,
},
["Ready for Anything"] = {
340550,
},
["Unchecked Aggression"] = {
340552,
},
["Well-Honed Instincts"] = {
340553,
340556,
377847,
382912,
},
["Tormentor's Rod"] = {
340650,
},
["Collect Animacone"] = {
340557,
},
["Clotting Blood"] = {
340559,
1302517,
},
["Disturbed Dirt"] = {
442412,
},
["Diabolic Bloodstone"] = {
340562,
},
["Gieger Smash"] = {
340567,
},
["Suffocating Shadows"] = {
1246589,
},
["Activate Object - CustomSpell01"] = {
340572,
},
["Activate Object - CustomSpell04"] = {
340574,
345942,
345943,
345944,
345945,
345946,
},
["Activate Object - CustomSpell05"] = {
340575,
},
["Activate Object - CustomSpell06"] = {
340576,
},
["Activate Object - CustomSpell07"] = {
340577,
},
["Shallow Insight"] = {
340582,
},
["Moderate Insight"] = {
340583,
},
["Deep Insight"] = {
340584,
},
["Torment Soul"] = {
345024,
345025,
346990,
},
["Bewildering Slam"] = {
340593,
},
["Wretched Belch"] = {
340594,
},
["[DNT] Launch Quests: Jailbreak"] = {
340595,
340598,
},
["Soul Shade Heatlh Check"] = {
340599,
},
["Finality: Rupture"] = {
340601,
385951,
},
["Finality: Black Powder"] = {
340603,
385948,
},
["Pierced Soul Ghost Visual"] = {
340604,
},
["Collect Anima Cache"] = {
340606,
},
["Savage Combatant"] = {
340609,
},
["Expel Gas"] = {
340611,
},
["Formation 1 Correct"] = {
340615,
},
["Flash of Clarity"] = {
340616,
392220,
1272262,
},
["Dressing"] = {
340618,
},
["Floral Recycling"] = {
340621,
},
["Quest Tracker Rattlebag"] = {
340624,
},
["Rotting"] = {
388260,
},
["Formation 2 Correct"] = {
340632,
},
["Fetid"] = {
340645,
340654,
},
["Wild Flail of Tollar"] = {
340643,
340644,
340651,
},
["Cracked Stone"] = {
340646,
340647,
},
["[DNT] Teleport: KT's Cell"] = {
340652,
},
["Anima Charge [DNT]"] = {
340657,
},
["Inflation Cypher"] = {
340660,
340661,
340667,
340669,
},
["[DNT] Summon Balmedar"] = {
340664,
340665,
},
["Turn In Rare Tokens"] = {
340671,
},
["Globule of Cloying Darkness"] = {
340672,
},
["Tollar's Hidden Flask of Fortification"] = {
340676,
},
["Steward's Gratitude"] = {
340680,
},
["Externalize Rage"] = {
340681,
340689,
340695,
340713,
},
["[DNT] Summon Sapphrion"] = {
340684,
},
["Gloom Veil"] = {
340685,
340687,
341719,
341720,
},
["Incessant Hunter"] = {
340686,
},
["Chilled Air"] = {
340690,
},
["Externalized Rage"] = {
340693,
},
["Sudden Ambush"] = {
340694,
384667,
},
["Covenant Choice Personal Phase"] = {
340699,
},
["Carnivorous Instinct"] = {
340705,
390902,
},
["Precise Alignment"] = {
340706,
},
["Fury of the Skies"] = {
340708,
384656,
},
["Examine Scrap"] = {
340709,
},
["Twisted Upheaval"] = {
340712,
342496,
342525,
},
["Formation 3 Correct"] = {
340715,
},
["Umbral Intensity"] = {
340719,
383195,
},
["Stellar Inspiration"] = {
340720,
383194,
},
["Engorged Limb"] = {
340725,
},
["Frenzy of the Baroness"] = {
340727,
},
["Fatal Grasp"] = {
340728,
},
["Macabre Dance Bomb"] = {
340729,
340730,
},
["Rainbow Rush"] = {
340733,
340734,
340736,
},
["Chromie Time Kick (DNT)"] = {
340741,
},
["Sands of Desperation"] = {
340742,
},
["Jimi"] = {
340743,
},
["Oddly Intangible Key"] = {
340745,
347967,
},
["Carry Leaves"] = {
340752,
},
["Chromie Time Kick"] = {
340753,
},
["[DNT] Summon Sapphiron"] = {
340754,
},
["Prosthetic Grabber"] = {
340755,
},
["Chromie Time Port, Stormwind (DNT)"] = {
340765,
},
["Chromie's Teleportation Scroll"] = {
340767,
341159,
341251,
341265,
},
["[DNT] Take Staff"] = {
340771,
340780,
},
["Tollar's Willful Blinder"] = {
340774,
},
["Near Training Gem"] = {
340776,
},
["Ice Emerge"] = {
340778,
},
["[DNT] Hold Staff"] = {
340779,
},
["[DNT] Overpower"] = {
340782,
},
["Portal to Domination's Apex"] = {
340785,
340829,
},
["[DNT] Send Event - Borgulla"] = {
340790,
},
["[DNT] Fight Borgulla - Cover Spell"] = {
340791,
},
["Ping Spawner"] = {
340792,
},
["Huddled Carvings"] = {
340801,
340804,
340830,
347972,
347973,
},
["Seismic Shift"] = {
340803,
340817,
341087,
342437,
},
["[DNT] Credit: Kel'Thuzad"] = {
340813,
},
["Forceful Roar"] = {
1255385,
},
["Soul Singe"] = {
340824,
},
["[DNT] Send Event - Gutter"] = {
340833,
},
["[DNT] Fight Gutter - Cover Spell"] = {
340834,
},
["Unbridled Darkness"] = {
340836,
},
["Portal from Domination's Apex"] = {
340840,
},
["Abrasive Coating"] = {
340846,
},
["Stygic Grapnel"] = {
340853,
340868,
},
["Harvester of Shadows"] = {
340850,
340855,
340856,
},
["Unwelcome Guest"] = {
340857,
},
["Pantsed!"] = {
340858,
},
["Ready to Open [DNT]"] = {
340863,
},
["Forsworn Word: Shield"] = {
340867,
},
["Bursting With Pride"] = {
340873,
},
["Echoing Call"] = {
340876,
},
["Gaseous Slap"] = {
340879,
},
["Summon the Fallen"] = {
340884,
340887,
},
["[DNT] Ping Pox"] = {
340886,
340889,
341088,
},
["Joy of Flight"] = {
340890,
348644,
348646,
348647,
348654,
348655,
348656,
},
["Open Chamber Door [DNT]"] = {
340916,
},
["Formless Executioner"] = {
340928,
340969,
},
["Mischievous Blast"] = {
340975,
357399,
},
["Professions - Reuse"] = {
341000,
},
["Exoneration"] = {
341067,
341078,
342504,
342507,
},
["Empowering Gas"] = {
341083,
},
["Swarm Host"] = {
341095,
},
["Construct Enhancement"] = {
341096,
},
["Death's Deliverance"] = {
341098,
},
["Sharpen Hands"] = {
341099,
},
["Fractured Boulder"] = {
341102,
341483,
},
["Total Eclipse"] = {
1240206,
},
["[DNT] Dragged"] = {
341112,
341119,
341121,
},
["[DNT] Summon Corpse"] = {
341113,
341123,
},
["Hardy"] = {
341114,
341115,
},
["Fleethoof"] = {
341117,
},
["Bone Cutter"] = {
341127,
},
["Sympathetic Loss"] = {
341128,
},
["Bound in Service"] = {
341129,
},
["Anima Attunement"] = {
341132,
},
["Ping Mushroom"] = {
341139,
341156,
341157,
},
["Compost Aura"] = {
341141,
},
["Fungal Maturation"] = {
341144,
},
["Summon Loose Anima"] = {
341148,
341216,
341287,
},
["Gorm Emerge"] = {
341152,
},
["Carry Mirror Prism"] = {
341158,
},
["Kalisthene's Challenge"] = {
341162,
341348,
},
["Collecting Spores"] = {
341164,
},
["Mental Agility"] = {
341167,
},
["[DNT] Acolyte Disguise: Base"] = {
341171,
},
["Collect Spore Sample"] = {
341172,
},
["Void Frenzy"] = {
341176,
1245952,
},
["Ability Callout: Infectious Rain"] = {
341180,
},
["Mushroom Fed"] = {
341182,
},
["Battlefield Resourcefulness"] = {
341203,
341204,
},
["Scouting Map - Kyrian Choice Complete"] = {
341210,
},
["Mawsworn Crossbow"] = {
341212,
},
["Summon Loyal Gargon"] = {
341218,
},
["Scouting Map - Ardenweald Choice Complete"] = {
341224,
},
["Scouting Map - Maldraxxus Choice Complete"] = {
341225,
},
["Scouting Map - Revendreth Choice Complete"] = {
341227,
},
["Place Antlers"] = {
341229,
},
["Brimming With Experience"] = {
341235,
},
["Sight Beyond Scent"] = {
341236,
},
["Taskmaster's Trove"] = {
341237,
348233,
},
["Acolyte Disguise"] = {
341238,
341243,
341244,
341326,
341327,
341328,
341329,
341332,
341333,
341921,
341924,
},
["Chamberlain's Chorus"] = {
341245,
},
["Stinging Strike"] = {
341246,
},
["Chromie Quest Launch (DNT)"] = {
341247,
344596,
347004,
},
["Maximizing Rests"] = {
341248,
341381,
},
["Gruesome Rage"] = {
341250,
},
["Remove Aura (DNT)"] = {
341252,
348235,
},
["Shadeweaver Incantation"] = {
341290,
},
["Clear Chromie Time + Scroll (DNT)"] = {
341270,
},
["Sudden Fractures"] = {
341272,
},
["Born Anew"] = {
341280,
},
["Cosmetic - Chef's Hat visual for Dredgers"] = {
341283,
},
["Mastercrafted Gamesman's Snare"] = {
341351,
},
["Fractured Debris"] = {
341305,
341306,
341307,
},
["Septic Shock"] = {
341309,
},
["Lashing Scars"] = {
341310,
},
["Recuperator"] = {
341312,
378996,
},
["Move to Winter Queen"] = {
341314,
},
["Cancel Move (DNT)"] = {
341315,
},
["Sun Fury"] = {
341316,
},
["Fleeting Spirit"] = {
341318,
},
["[DNT]Primus Rock Visual"] = {
341319,
},
["Energize Anima Seed"] = {
341320,
},
["Summon Anima Collector Stalker"] = {
341321,
},
["Tree Upgrade Stage 1 (DNT)"] = {
341322,
},
["Repelling Shot"] = {
341346,
},
["Uncontrolled Darkness"] = {
343174,
},
["Controlled Destruction"] = {
383669,
},
["Withering Ground"] = {
341344,
},
["[DNT] Throw Spear"] = {
341345,
341568,
341573,
341574,
341575,
341577,
},
["Anima Cage Close"] = {
341347,
},
["Deadly Tandem"] = {
341350,
},
["Unholy Infusion"] = {
341456,
},
["Soulseeker"] = {
341359,
341455,
341487,
},
["River of Torment"] = {
341454,
341528,
},
["Frozen Flame"] = {
341362,
341452,
341511,
341512,
341513,
},
["Ward of the Archlich"] = {
341365,
},
["Hollow Grasp"] = {
341366,
341371,
341372,
341636,
358827,
},
["Dictate Cosmetic Behavior"] = {
341368,
},
["Damnation"] = {
355456,
356381,
},
["Play RTC: Hand of Courage Death"] = {
341377,
},
["Deep Allegiance"] = {
341378,
},
["Eternal Reprisal"] = {
341379,
341665,
},
["Endless Thirst"] = {
341383,
},
["[DNT] Reset Acolyte Disguise"] = {
341386,
},
["Searing Censure"] = {
341391,
341419,
341731,
341733,
},
["Update Player Phase/Auras After 5 Sec"] = {
341394,
},
["Judge Penitence"] = {
341402,
},
["Lifting Carefully"] = {
341403,
},
["Orbital Explosion"] = {
341405,
},
["Hurl Plague Bomb"] = {
341407,
},
["Follower: Secutor Mevix"] = {
341412,
},
["Follower: Gunn Gorgebone"] = {
341413,
},
["Follower: Rencissa the Dynamo"] = {
341414,
},
["Follower: Khaliiq"] = {
341415,
},
["Follower: Plaguey"] = {
341417,
},
["Follower: Rathan"] = {
341418,
},
["Renting"] = {
341425,
},
["Activate Forge of Bonds"] = {
341431,
},
["Blazing Fire"] = {
341433,
341578,
},
["Ground Effect"] = {
341434,
},
["Attack2HL (Target Reacts - Randomized)"] = {
341437,
},
["EOTJ Rare Trigger"] = {
341439,
348091,
},
["Conflux of Elements"] = {
341446,
},
["Evolved Swarm"] = {
341447,
},
["Front of the Pack"] = {
341450,
377835,
},
["Born of the Wilds"] = {
341451,
},
["9.0 Pre-Launch Maw Affix"] = {
341462,
},
["Anima Collected [DNT]"] = {
341476,
},
["Adjust World State: Bonus Happiness - ALL GUESTS (JDA)"] = {
341477,
},
["Shattering Shrapnel"] = {
341480,
341481,
},
["Fractured Impact"] = {
341482,
341484,
},
["Bloodlight"] = {
341489,
344234,
344235,
},
["The Blood Lantern"] = {
341490,
341684,
341690,
343303,
344124,
344126,
345307,
},
["Shadowy Apparitions"] = {
341491,
},
["Cloaked in Shadows"] = {
341529,
341530,
382515,
386165,
},
["Quick Decisions"] = {
341531,
382503,
},
["Fade to Nothing"] = {
341532,
341533,
382514,
386237,
},
["Rushed Setup"] = {
341534,
378803,
},
["Prepared for All"] = {
341535,
},
["Poisoned Katar"] = {
341536,
},
["Well-Placed Steel"] = {
341537,
},
["Maim, Mangle"] = {
341538,
},
["Lethal Poisons"] = {
341539,
},
["Triple Threat"] = {
341540,
1214935,
},
["Count the Odds"] = {
341546,
},
["Deeper Daggers"] = {
341549,
341550,
382517,
383405,
},
["Stoneborn Bombardment"] = {
341555,
341558,
341561,
341563,
353233,
},
["Planned Execution"] = {
341556,
382508,
},
["Stiletto Staccato"] = {
341559,
382509,
},
["Perforated Veins"] = {
341567,
341572,
382518,
394254,
426602,
},
["[DNT] Attack Player"] = {
341570,
},
["Footstep"] = {
341581,
},
["Experimental Blightspreader"] = {
341582,
341588,
341613,
},
["Eye of the Jailer Death Penalty"] = {
341584,
},
["Borrowing Experimental Blightspreader"] = {
341585,
},
["Experimental Fluid"] = {
341591,
},
["[DNT] Reset Scenario and Teleport"] = {
341594,
345762,
1222891,
},
["Chorus of Dead Souls"] = {
341645,
341646,
348979,
},
["[DNT] Perfect Strike"] = {
341603,
},
["[DNT] Perfect Sweep"] = {
341604,
},
["[DNT] Perfect Parry"] = {
341605,
355859,
},
["[DNT] Kill Credit: Perfect"] = {
341606,
355846,
},
["Veil-Piercing Sight"] = {
341607,
},
["[DNT] Kill Credit: Miss"] = {
341609,
355847,
},
["Adrestes Summoned Beacon (DNT)"] = {
341610,
},
["Return to Existence"] = {
341614,
},
["Boost Experience - BfA / Shadowlands - Gryphon Teleport"] = {
341618,
},
["Expose Cognition"] = {
341623,
},
["Expose Heart"] = {
341625,
},
["Despawn Soul"] = {
341626,
341633,
344948,
},
["Apply Experimental Fluid"] = {
341627,
341628,
},
["Parasol Fall"] = {
341630,
341677,
341680,
431962,
431995,
431999,
432002,
},
["Kill Credit: Focus Placed"] = {
341631,
},
["Experimental Overload"] = {
341632,
},
["[DNT] Reset Buffs"] = {
341642,
},
["[DNT] Summon Carcaeus"] = {
341644,
341647,
},
["Let's Play Catch!"] = {
341657,
341702,
},
["One Piece of Many"] = {
341658,
},
["[DNT] Sword and Shield Visual"] = {
341660,
},
["Grateful Grubs"] = {
341664,
},
["Grub Splatter"] = {
341666,
},
["Credit - Offered Invite to Paragon [DNT]"] = {
341667,
},
["Plummet [DNT]"] = {
341669,
341676,
341679,
431982,
},
["Armored Thrash"] = {
341672,
},
["Summon Lantern"] = {
341686,
341687,
},
["Tossable Head"] = {
342782,
},
["[DNT] Item Clean Up"] = {
341699,
},
["Blinded By the Light"] = {
341701,
345263,
},
["Echoing Amplifier"] = {
341710,
},
["Despawn FX"] = {
341712,
},
["Screaming Statuettes"] = {
341721,
},
["Rage of the Frozen Champion"] = {
341725,
377076,
377077,
},
["Soothe Soul"] = {
341726,
350067,
},
["Reset Tracking Quests"] = {
341736,
348122,
},
["Aural Fracture"] = {
341737,
},
["Improbably Shifting Orb"] = {
341745,
},
["[DNT] Driver Immunities"] = {
341748,
},
["Dangling Soulcatcher"] = {
341753,
341756,
},
["[DNT] Cancel Ritual"] = {
341758,
},
["Shifting Sustenance"] = {
341762,
},
["Volatile Orb"] = {
341764,
},
["Accursed"] = {
341770,
},
["Grave Spike"] = {
341771,
},
["Incorporeal Weave"] = {
341780,
},
["Plaguepiercer"] = {
341785,
},
["Portal from Thros"] = {
341789,
},
["[DNT] Credit: Ritual Completed"] = {
341791,
},
["Key Aura"] = {
341794,
},
["Plagueling"] = {
341797,
},
["Brand of Instability"] = {
341798,
},
["Stygic Pool"] = {
341809,
},
["Measured Contemplation"] = {
341824,
},
["Twisted Idol"] = {
341805,
},
["Contorted Hourglass"] = {
341813,
},
["Aegis of Lost Souls"] = {
341817,
},
["Open Soul Cage"] = {
341819,
},
["Stygic Call"] = {
341830,
341832,
341846,
341848,
},
["Success [DNT]"] = {
341834,
456756,
1231337,
1231652,
1231678,
},
["Staff of the Primus"] = {
341836,
},
["Glory of Bastion"] = {
341837,
341838,
},
["Tame"] = {
341841,
},
["Harvest Seeds"] = {
341845,
},
["Shadowfrost Breath"] = {
341858,
},
["Enrage Conversation"] = {
341888,
},
["Bomblete"] = {
341916,
},
["[DNT] Spear Override"] = {
341917,
},
["Training Weaponry"] = {
341925,
},
["[DNT] Sword and Board Override"] = {
341934,
},
["[DNT] Perfect Attack"] = {
341938,
342006,
},
["[DNT] Perfect Block"] = {
341940,
},
["[DNT] Perfect Bash"] = {
341943,
},
["[DNT] Bash Cover"] = {
341944,
},
["Essence Siphoner"] = {
341951,
},
["Create Key"] = {
341952,
},
["The Spectral Hands of Arcadne"] = {
341954,
},
["Crowd Noise"] = {
341956,
},
["Summoning Emeni"] = {
341961,
},
["Forced Contrition"] = {
341962,
341970,
341972,
341986,
341989,
342039,
342043,
342044,
},
["Summon Emeni [DNT]"] = {
341963,
},
["Growth Complete"] = {
341965,
},
["BUG - Large Aura Icons flag doesn't affect target frames"] = {
341967,
},
["Heartstealer"] = {
341968,
},
["Night Courtier's Bulb"] = {
341971,
},
["Soulburst Charm"] = {
341978,
},
["Small Abom Caster Cosmetics"] = {
341974,
346223,
},
["Empower Area (Induction) [DNT]"] = {
341975,
},
["Icecrown Effort"] = {
341980,
},
["Continued Effort"] = {
341981,
},
["Swearing Oath [DNT]"] = {
341984,
},
["Training Garb"] = {
341985,
},
["Forgelite Hammer"] = {
341987,
342042,
343410,
},
["Necrotic Axe"] = {
341994,
},
["Night Courtier's Pack"] = {
341996,
},
["[DNT] Credit: Anima Siphoned (Medium)"] = {
341998,
},
["[DNT] Credit: Anima Siphoned (Large)"] = {
341999,
},
["Cosmetic - Cat Boots"] = {
342003,
},
["[DNT] Unarmed Override"] = {
342004,
},
["[DNT] Expecting Attack"] = {
342007,
},
["Arcadne's Feasting Mark"] = {
342008,
},
["[DNT] Perfect Kick"] = {
342009,
},
["Torrent of Daggers"] = {
342014,
},
["[DNT] Expecting Kick"] = {
342011,
},
["[DNT] Perfect Dodge"] = {
342012,
},
["[DNT] Dodge Cover"] = {
342013,
},
["Loyal Stoneborn"] = {
342021,
342165,
},
["Arcadne's Ritual Mask"] = {
342023,
},
["Sp-eye-glass"] = {
342035,
},
["Emeni's Slaycation"] = {
342033,
342087,
},
["Necropolis Overview Cutscene (DNT)"] = {
342041,
},
["Well Trained"] = {
342051,
},
["Mawsworn Carapace"] = {
342057,
365594,
},
["Soulbind's Boon"] = {
342059,
},
["Making Art"] = {
342062,
},
["[DNT] Blood Gain"] = {
342063,
},
["Take Pigment (DNT)"] = {
342064,
},
["Bouncing Spores"] = {
342070,
342099,
},
["Echolocation"] = {
342074,
342075,
342077,
342731,
373545,
373547,
409769,
412480,
412550,
412554,
},
["Crossed a Name off the List"] = {
342085,
},
["Snow Patch"] = {
342086,
1236194,
1236412,
1236427,
},
["Call Packmate"] = {
342100,
},
["Follower: Molako"] = {
342101,
},
["Follower: Ispiron"] = {
342102,
},
["Follower: Hala"] = {
342104,
},
["Slaycation Done [DNT]"] = {
342108,
},
["Remove TBYB Auras"] = {
342111,
},
["Barrier Target - Sound Only"] = {
342117,
344638,
345114,
345975,
346540,
347777,
347852,
369020,
1286064,
},
["[DNT] Kyrian Ready Omni"] = {
342123,
},
["Brutal Leap"] = {
342124,
342125,
342126,
},
["[DNT] Jail Backup"] = {
342128,
342129,
},
["Ping Defiled Engineer"] = {
342131,
},
["Rain of Wisdom"] = {
342141,
342143,
342148,
},
["Fickle"] = {
342146,
},
["Free Transmog [DNT]"] = {
342151,
},
["Colossal Core"] = {
342158,
},
["Kill Credit: Charge the Core"] = {
342161,
},
["Take Core"] = {
342169,
},
["[DNT] Carry Core"] = {
342170,
356063,
},
["Insert Core"] = {
342188,
},
["Stoneborn Boon"] = {
342189,
},
["[DNT] Ping Colossus"] = {
342192,
},
["The Button"] = {
342193,
},
["Houndmaster's Keys"] = {
342195,
342220,
},
["[DNT] Balmedar's Portal"] = {
342197,
},
["[DNT] Summon Portal"] = {
342198,
413266,
},
["[DNT] Ping: Balmedar Open Portal"] = {
342201,
},
["Soulfused Dissolve"] = {
342203,
},
["[DNT] Balmedar Cast Directed"] = {
342206,
},
["[DNT] Fade from White"] = {
342208,
},
["Set Falir Tracking Quest"] = {
342211,
},
["Set Up Falir"] = {
342212,
},
["[DNT] Teleport: Seat of the Priumus"] = {
342213,
},
["Glenzu Original (DNT)"] = {
342214,
},
["[DNT] Force Demon Creator to Fade"] = {
342215,
351495,
},
["Extra Gooey Gorm Gunk"] = {
342224,
},
["Fallen Prince's Welcome"] = {
342217,
},
["Relax!"] = {
342223,
},
["Trigger Falir Quest"] = {
342226,
},
["TEST - Runecarving (DNT)"] = {
342230,
},
["Arcane Echo"] = {
1228220,
},
["Challenging to a Duel"] = {
342236,
},
["Recruit Tryouts"] = {
342237,
},
["Wicked Slaughter"] = {
342253,
342254,
},
["Call Shadow Forces"] = {
342256,
342257,
342258,
342259,
342260,
},
["ReverseCast: Duel (JDA)"] = {
342263,
},
["Fiery Veins"] = {
342266,
},
["[DNT] Kill Credit: Steward"] = {
342267,
},
["Necrotic Control"] = {
342284,
342301,
},
["Lesser Sins and Suffering"] = {
342287,
},
["Greater Sins and Suffering"] = {
342290,
},
["Cancel Phase Shift and Despawn [DNT]"] = {
342291,
},
["Maw Rift"] = {
342292,
},
["Small Cloud Puff"] = {
342296,
},
["Broker Curator Phase 1 Spell Rotator"] = {
342297,
},
["Steward Mechanic"] = {
342298,
352323,
},
["Give Net"] = {
342299,
},
["Closing Portal"] = {
342311,
418521,
},
["Eternal Insight"] = {
342315,
},
["Tachyon Jump"] = {
342317,
348275,
348279,
361034,
363125,
366941,
},
["Legendary Crafting - Teach Recipes - Blacksmithing (DNT)"] = {
342323,
},
["Legendary Crafting - Teach Recipes - Jewelcrafting (DNT)"] = {
342324,
},
["Legendary Crafting - Teach Recipes - Leatherworking (DNT)"] = {
342325,
},
["Legendary Crafting - Teach Recipes - Tailoring (DNT)"] = {
342327,
},
["Change Accessory"] = {
342329,
},
["Heartless Absorb"] = {
342331,
},
["Wormhole Sickness"] = {
342341,
},
["Take to the Skies"] = {
342361,
342369,
377920,
396737,
},
["Fleeting Spirit Movement Speed Increase"] = {
342363,
},
["Wormhole A Lockout Aura"] = {
342367,
},
["Wormhole B Lockout Aura"] = {
342368,
},
["Fae Concentration"] = {
342371,
},
["Fae Tendrils"] = {
342372,
},
["Lingering Torments"] = {
342374,
},
["Maliced Rumination"] = {
342376,
},
["Broker Curator Phase 2 Spell Rotator"] = {
342379,
},
["Broker Curator Phase 3 Spell Rotator"] = {
342380,
},
["Mythic Seeds of Extinction"] = {
342381,
},
["Necromight Infusion"] = {
342382,
342384,
},
["Mythic Crystal of Phantasms Ping"] = {
342383,
},
["Mythic Root of Extinction Ping"] = {
342385,
},
["Baroness' Lost Plagueloop"] = {
342387,
},
["Mythic Edge of Annihilation Ping"] = {
342388,
},
["Riding Vehicle 2"] = {
342389,
},
["Maldo's Soul Exploder"] = {
342390,
},
["Culling Cleave"] = {
342391,
},
["Challenging Stomp"] = {
342392,
342393,
},
["Pixie Dust"] = {
342397,
},
["Fae-bliss Lantern"] = {
342399,
},
["Fearsome Flight"] = {
342400,
342401,
342403,
342407,
342408,
342545,
},
["Victorious Roar"] = {
342404,
},
["Dreamspun Mushrooms"] = {
342409,
},
["Mindmancer Handgloves"] = {
342411,
},
["Earworm"] = {
342412,
},
["Cracked Mindscreecher"] = {
342413,
342414,
},
["Talbadar's Stratagem"] = {
342416,
},
["Engineering Pack"] = {
342418,
},
["Chain Them!"] = {
342419,
342420,
346955,
},
["Operational Instructions"] = {
342421,
},
["Bladedancer's Armor"] = {
342423,
342426,
},
["Bulging Brew"] = {
342444,
},
["Corrosive Carbonation"] = {
342445,
342446,
},
["Flower Crown"] = {
342447,
},
["Halo of Purity"] = {
342448,
},
["Unfiltered Bone Broth"] = {
342453,
},
["Skull Protector"] = {
342454,
},
["Red Eye Lens"] = {
342455,
},
["Dancing Fever"] = {
342456,
342457,
342856,
342861,
347342,
347347,
347355,
347364,
},
["Fae Aftershock"] = {
342458,
342459,
348631,
},
["[DNT] Steward Selfie"] = {
342460,
342461,
},
["Javelin Flurry"] = {
342462,
342464,
},
["'Tis But a Scratch"] = {
342463,
},
["Happiness Bird"] = {
342468,
},
["Kael'thas RP Teleport to Arena"] = {
342469,
},
["Profuse Anima"] = {
342471,
},
["Kael'thas RP Teleport Away"] = {
342473,
},
["[DNT] Carrying Crystal"] = {
342476,
},
["[DNT] Ping Steward Bard"] = {
342477,
342482,
},
["Six-League Pack"] = {
342483,
},
["Stygic Dampening"] = {
342484,
342485,
},
["Platter Master Stue"] = {
342490,
},
["9.0 Carry Maldraxxus Platter"] = {
342491,
},
["Place Observation Beacon"] = {
342492,
},
["Bank Access [DNT]"] = {
342501,
},
["[DNT] Remove Items"] = {
342502,
447435,
},
["[DNT] Taming Failure Aura"] = {
342512,
},
["[DNT] Taming Failure Aura Remove Stack"] = {
342517,
},
["Empyrean Refreshment"] = {
342521,
342523,
},
["Calculate Shots"] = {
342522,
},
["Encompassing Shots"] = {
342526,
342529,
345635,
},
["Mail Access [DNT]"] = {
342527,
},
["[DNT] Abandon Flayedwing"] = {
342528,
},
["Lich Cosmetic Empowerment Channel"] = {
342533,
},
["Self Channel Cosmetic"] = {
342538,
},
["Neural Pet Enhancer"] = {
342540,
342541,
},
["Mawrat Scent Gland"] = {
342546,
342547,
},
["Stuffed on Mawrats"] = {
342549,
342556,
},
["[DNT] Corpse Pile Backup"] = {
342550,
},
["Grub Emerge"] = {
342553,
},
["Abomination Abandoned"] = {
342558,
},
["Warp Stygia"] = {
342571,
347206,
347207,
},
["Summon Kobold Spirit (DNT)"] = {
344307,
344308,
},
["Hunk of Earth"] = {
342588,
},
["Echo Bullrider Cosmetic Missile"] = {
342575,
},
["Horn Rush Cover"] = {
342591,
},
["Gave Revendreth Hat (DNT)"] = {
342594,
},
["Gave Maldraxxus Hat (DNT)"] = {
342596,
},
["Gave Bastion Hat (DNT)"] = {
342597,
},
["Gave Ardenweald Hat (DNT)"] = {
342598,
},
["Sinful Combatant's Bounty"] = {
342602,
345506,
345507,
345508,
345509,
},
["Sinful Challenger's Bounty"] = {
342603,
345510,
345511,
345512,
345513,
},
["Sinful Rival's Bounty"] = {
342604,
345514,
345515,
345516,
345517,
},
["Sinful Duelist's Bounty"] = {
342605,
},
["Sinful Gladiator's Bounty"] = {
342608,
},
["Might of Maldraxxus Immunity"] = {
342610,
},
["Cancel Aura 342610"] = {
342611,
},
["Soul Saved"] = {
342616,
},
["Abominable Strike"] = {
342618,
1238114,
},
["[DNT] LocReadySpellCast"] = {
342619,
},
["Knock Kaal Away pt. 0 v2"] = {
342624,
},
["Drust Bloom"] = {
342625,
342646,
342649,
},
["Malevolent Stitching"] = {
342632,
},
["Duel Winner"] = {
342635,
},
["Flag Stormwind Extraction Complete (DNT)"] = {
342636,
},
["Iron Ride"] = {
342638,
347220,
},
["Anima Laden"] = {
342647,
},
["Volatile Anima Laden"] = {
342648,
},
["Crafting Access [DNT]"] = {
342650,
},
["Volatile Anima Infusion"] = {
342655,
},
["Consume Volatile Anima"] = {
342659,
},
["Empower Extractor"] = {
342661,
342663,
},
["Musophobic Femur"] = {
342664,
},
["Desertwing Hunter"] = {
365050,
},
["Pale Regal Cervid"] = {
365040,
},
["PH Progenitor Spider"] = {
342677,
},
["Vespoid Flutterer"] = {
365046,
},
["Planting Bomb"] = {
342679,
},
["Gorger Summon"] = {
342682,
342683,
342684,
342687,
},
["PH Progenitor Wombat"] = {
342686,
},
["Gorger Maintain Aura"] = {
342688,
342711,
342713,
342714,
},
["Anima Engorged"] = {
342694,
},
["Volatile Anima Engorged"] = {
342697,
},
["Volatile Anima Infection"] = {
342698,
},
["Feast on Volatile Anima"] = {
342700,
},
["Rotting Tempest"] = {
342703,
},
["Volatile Flesh"] = {
342710,
},
["Stonewrath Exhaust"] = {
342712,
342722,
},
["Play RTC: Centerpiece Upgrade"] = {
342716,
342724,
},
["Upgrade Heart of the Forest 01 to 02 Credit [DNT]"] = {
342718,
},
["Upgrade Heart of the Forest 01 to 02 [DNT]"] = {
342719,
},
["Upgrade Heart of the Forest 02 to 03 Credit [DNT]"] = {
342720,
},
["Upgrade Heart of the Forest 02 to 03 [DNT]"] = {
342721,
},
["Mount Sorrow Courser"] = {
342727,
342756,
},
["Suitably Attired"] = {
342730,
},
["Ravenous Feast"] = {
342732,
342733,
342735,
343271,
343272,
343273,
1290505,
1290516,
1290654,
1290662,
1290722,
1310211,
},
["Permanent Feign Death (No Death Anim)"] = {
342734,
},
["The Stitchwerks"] = {
342737,
},
["Cosmetic Slime Missile Volley"] = {
342738,
342739,
},
["Ravenous Swipe"] = {
342740,
343274,
},
["Zolramus"] = {
342743,
},
["Cryogenic Freeze"] = {
342747,
342755,
},
["Frozen Nerves"] = {
342748,
},
["Cosmetic Slime Missile Volley Large"] = {
342749,
342750,
},
["Scroll of Bubbles"] = {
342760,
},
["Bubble Easter Egg (DNT)"] = {
342763,
},
["Phantasma Demon Cosmetic (DNT)"] = {
342766,
},
["Inspect Mawsworn Coercer"] = {
342769,
},
["Xennir's Shroud"] = {
342773,
},
["Forsworn's Might"] = {
342778,
342784,
342790,
},
["Margrave Krexus Tribute"] = {
342786,
},
["Throw Corpse"] = {
342787,
},
["Shadowland Mini Display Base: Grandmaster Vole"] = {
342792,
},
["[DNT] Returned"] = {
342798,
343569,
343577,
},
["Construct's Best Friend"] = {
342803,
342825,
},
["Glaive Tempest"] = {
342857,
1244557,
},
["Stitch"] = {
342821,
},
["Credit - Grandmaster Vole Convinced [DNT]"] = {
342827,
},
["Hard Mode Complete"] = {
342828,
342975,
},
["End Scene Event (DNT)"] = {
342831,
},
["Overseer Story Gossip (DNT)"] = {
342832,
},
["Grand Theft Shadehound Credit"] = {
342836,
},
["[DNT] Shadowlands - Sound Squisher"] = {
342837,
},
["Collector Kash's Pack"] = {
342841,
},
["Safe Fall Pack"] = {
342842,
},
["Sticky Cat"] = {
342845,
},
["Butterflies"] = {
342846,
},
["Magician's Hat"] = {
342851,
},
["Echo Screech"] = {
342862,
},
["Echoing Screech"] = {
342863,
342864,
342865,
342866,
},
["Lorenado"] = {
342878,
},
["Potion of Unhindered Passing"] = {
342887,
},
["Charge Explosion"] = {
342892,
},
["Ominous Gaze"] = {
342893,
},
["Ascended Challenger"] = {
342894,
},
["Intellectuals Monocle"] = {
342895,
},
["Spare Weapon"] = {
342899,
},
["Cower In Fear"] = {
342900,
},
["Unlimited Power Infusion"] = {
342901,
},
["Hitchhiker"] = {
342902,
},
["Retched Mucous"] = {
342906,
},
["9.0 - Shadowlands  - Flight to Bastion"] = {
342908,
},
["Call Clawguard"] = {
342912,
},
["[DNT] Ping Khaliiq to do RP"] = {
342913,
},
["Ping Shandris"] = {
342917,
342918,
},
["Descent"] = {
342919,
342921,
342923,
},
["[DNT] Summon Nelves"] = {
342927,
342944,
},
["Legendary Crafting - Finished - Cancel Auras"] = {
342930,
},
["Hunt Status: Prey"] = {
342940,
},
["Hunt Status: Predator"] = {
342942,
},
["DK Mount react Cooldown [DNT]"] = {
342943,
},
["[DNT] Summon Elves"] = {
342946,
342951,
},
["Projected Presence"] = {
342950,
},
["Vehicle Teleport [DNT]"] = {
342956,
},
["Hunt Reward Status Check"] = {
342959,
342960,
},
["Dog Dash"] = {
342963,
342965,
},
["Ossein Barrier"] = {
342980,
},
["Strands of Purity"] = {
342981,
},
["Wrong Answer"] = {
342982,
345057,
1287951,
},
["Stonegale Effigy"] = {
342985,
},
["Whisper [DNT]"] = {
342994,
},
["Blind Swipe"] = {
343005,
},
["Unwelcome Visitor"] = {
343007,
343008,
},
["Norgannon's Sagacity - Move While Casting Aura (DNT)"] = {
343012,
},
["Hunt Rewards"] = {
343015,
347101,
347178,
347179,
347180,
348752,
348753,
348754,
348755,
},
["Improved Fel Rush"] = {
343017,
},
["Deadly Descent"] = {
343020,
343021,
},
["Lunar Light"] = {
343028,
},
["Second Sky Battle RTC"] = {
343030,
},
["Prime Teleport"] = {
343033,
344666,
344668,
344669,
344670,
345883,
345886,
345887,
},
["Send Event - Arena Greeting"] = {
343034,
343066,
},
["[DNT] Bugfix Spell"] = {
343045,
343760,
343761,
343762,
343901,
343962,
343985,
344204,
344381,
348028,
1235309,
1235311,
},
["Cleanup Aura"] = {
343049,
370670,
},
["Set Ohm Tracking Quest"] = {
343051,
},
["Set Up Ohm"] = {
343052,
},
["Carving Strike"] = {
343055,
},
["Master Hopebreaker"] = {
343061,
},
["Iron Shell"] = {
343062,
},
["Divine Charge"] = {
343064,
343065,
343079,
},
["Show UI Widget [DNT]"] = {
343073,
348828,
348829,
348980,
350717,
},
["Bored Corpse"] = {
343074,
343075,
},
["Hardened Spike"] = {
343078,
343081,
},
["Paragon Slash"] = {
343083,
},
["Ricocheting Shuriken"] = {
343085,
343086,
},
["Tears of Grief"] = {
343093,
},
["Crafter's Mark I"] = {
343099,
343184,
343195,
343204,
343679,
343684,
343691,
343697,
},
["Crafter's Mark II"] = {
343100,
343185,
343193,
343202,
343678,
343683,
343689,
343696,
},
["Stinging Cold"] = {
343101,
},
["Crafter's Mark III"] = {
343695,
},
["Crafter's Mark of the Chained Isle"] = {
343103,
343188,
343189,
343200,
343676,
343694,
},
["An Echo in the Darkness"] = {
343106,
},
["Vesper Ring"] = {
343107,
},
["Major Victory"] = {
343108,
},
["Minor Victory"] = {
343109,
},
["Redemption for the Redeemer"] = {
343114,
343116,
345633,
},
["Seal of the Crusader"] = {
385728,
416770,
},
["Judgement"] = {
1313480,
},
["Atticus"] = {
343123,
},
["Giant Cache of Epic Treasure"] = {
343124,
},
["Sinsoul Bulwark"] = {
343126,
343135,
},
["Dreadblades"] = {
343142,
343143,
},
["Dead Heat Concoction"] = {
343148,
},
["Scornful Stomp"] = {
343149,
},
["[DNT] Generic Kyrian Vision Shader"] = {
343156,
},
["The Highlord's Vision Conversation"] = {
343157,
},
["Soulfreezing Rune"] = {
343158,
343166,
},
["Spinebug"] = {
343161,
},
["Erupting Stone"] = {
343162,
343164,
343319,
},
["Get Spinebugged"] = {
343163,
},
["Send Event - Food Vendor Greeting"] = {
343167,
},
["Teleport to the Bottom"] = {
343168,
},
["A Mournblade Born Conversation"] = {
343176,
},
["The Jailer's Grasp Conversation"] = {
343178,
},
["The Jailer's Grasp 02 Conversation"] = {
343179,
},
["Ringing Doom"] = {
343203,
},
["Improved Chaos Strike"] = {
343206,
},
["Focused Cleave"] = {
343207,
},
["Disgraced Contender"] = {
343210,
},
["Training Projection"] = {
343213,
343218,
},
["Fractured Bone Shards"] = {
343220,
},
["Hollow Bones"] = {
343221,
},
["Quiet Ride"] = {
343227,
343234,
346704,
},
["Blue Taxi"] = {
343229,
343254,
345938,
},
["Spring-loaded Bone Pouch"] = {
343231,
},
["Boiling Poison Sores"] = {
343237,
},
["Berserk: Ravage"] = {
343240,
},
["Helpful Projection"] = {
343243,
},
["Backup Poison Injectors"] = {
343245,
},
["Escape from Reality"] = {
394110,
},
["Poisoned Rush"] = {
343251,
},
["Slaughter Sling"] = {
343255,
343256,
},
["Final Chapter"] = {
343258,
},
["Spoils of Sin"] = {
343270,
},
["Tea Table"] = {
343286,
},
["Devour Mawrat"] = {
343297,
},
["Flying Soul State"] = {
343300,
},
["Meandering Story [DNT]"] = {
343301,
343310,
},
["Light Reading [DNT]"] = {
343307,
351175,
},
["Sanguine Shield"] = {
343309,
},
["Sanguine Shatter"] = {
343313,
},
["Awaken Stone"] = {
343314,
343315,
345308,
345309,
345310,
345311,
},
["Curse of Hargitas"] = {
343318,
},
["Curse of Caramain"] = {
343321,
},
["Curse of Moldovaak"] = {
343324,
},
["Curse of Sindrel"] = {
343326,
},
["[DNT] Riding Aura"] = {
343327,
349773,
351276,
355341,
},
["[DNT] - Flavor 1"] = {
343328,
451304,
},
["[DNT] - Flavor 2"] = {
343329,
343800,
451919,
},
["[DNT] - Flavor 3"] = {
343330,
452139,
},
["[DNT] - Flavor 4"] = {
343331,
452173,
},
["[DNT] - Flavor 5"] = {
343332,
465988,
},
["[DNT] - Flavor 6"] = {
343333,
465991,
},
["[DNT] - Flavor 7"] = {
343334,
},
["[DNT] - Flavor 8"] = {
343335,
},
["[DNT] - Flavor 9"] = {
343336,
},
["[DNT] - Flavor 11"] = {
343338,
},
["[DNT] - Flavor 20"] = {
343339,
},
["[DNT] - Flavor 12"] = {
343340,
},
["[DNT] - Flavor 13"] = {
343341,
},
["[DNT] - Flavor 14"] = {
343342,
},
["[DNT] - Flavor 15"] = {
343343,
},
["[DNT] - Flavor 16"] = {
343344,
},
["[DNT] - Flavor 17"] = {
343345,
},
["[DNT] - Flavor 18"] = {
343346,
},
["[DNT] - Flavor 19"] = {
343347,
},
["[DNT] Lantern Riding"] = {
343349,
},
["[DNT] Lantern Teleport Self"] = {
343352,
},
["[DNT] Cancel Lantern Aura"] = {
343354,
},
["Gaseous Boost"] = {
343358,
},
["Putrid Strikes"] = {
343360,
},
["Set Lia Tracking Quest"] = {
343361,
},
["Set Up Lia"] = {
343363,
},
["Ravenous Horrors"] = {
344762,
},
["Dismiss Dredger"] = {
343373,
348799,
},
["Presence of the King"] = {
343376,
},
["Spiked Lashes"] = {
343377,
},
["Prolonged Pain"] = {
343379,
},
["Thirsty Venom Vial"] = {
343380,
},
["Organized Vial Satchel"] = {
343381,
},
["Shadowlaced Armaments"] = {
343382,
},
["Overflowing Anima Cage"] = {
343388,
},
["Silent Footpads"] = {
343389,
343390,
343391,
},
["Shimmering Cloaktrails"] = {
343392,
343439,
},
["Stone Knitting"] = {
343400,
},
["Weathering the Job"] = {
343404,
343405,
347523,
},
["Canine Armor Plates"] = {
343406,
343407,
},
["Courier's Swiftness"] = {
343408,
343409,
},
["Repentant Cuts"] = {
343412,
},
["Draped Prism Shawl"] = {
343442,
343444,
},
["Quicksilver Mixture"] = {
343446,
},
["Flowing Potential Wraps"] = {
343449,
347525,
},
["Terror-laden Slumbersand"] = {
343450,
343779,
},
["Vein Rippers"] = {
343451,
343770,
},
["Muffled Metronome"] = {
343452,
343782,
},
["Toss a Faintly Glowing Seed"] = {
343453,
343457,
},
["Celestial Weapon-Chains"] = {
343454,
},
["Cancel Toss a Faintly Glowing Seed Overlay [DNT]"] = {
343455,
},
["Bladed Knuckle-Punchers"] = {
343456,
},
["Fae Footwraps"] = {
343458,
},
["Fade Unconscious (DNT)"] = {
343459,
},
["Toss a Faintly Glowing Seed Area Trigger  [DNT]"] = {
343460,
},
["Scales of Order"] = {
343461,
343825,
},
["Staggered Stomps"] = {
343468,
},
["Teleport to Recovery Chamber (DNT)"] = {
343469,
},
["Boneshatter Shield"] = {
343470,
344423,
},
["9.0 Runecarver Memory - The Jailer (DNT)"] = {
343477,
471098,
},
["[DNT] Test of Faith Damage Amp"] = {
343480,
},
["Chromie's Call"] = {
343485,
343486,
},
["Spiteful Shade"] = {
343488,
343491,
},
["[DNT] What We Ride In the Shadows"] = {
343490,
},
["Jailer Take Memories - Runecarver RTC (DNT)"] = {
343492,
},
["Defensive Projection"] = {
343500,
},
["[DNT] Area Trigger Stun"] = {
343507,
},
["Shadowlands - Sound Squisher"] = {
343510,
},
["Storming"] = {
344429,
345898,
1239203,
},
["[DNT] Waypoint 01"] = {
343523,
344591,
},
["[DNT] Waypoint 02"] = {
343524,
344592,
},
["[DNT] Waypoint 03"] = {
343525,
344593,
},
["[DNT] Waypoint 04"] = {
343526,
344594,
},
["Teleport Out of Necropolis"] = {
343585,
},
["[DNT] Quaking Shockwave"] = {
343588,
},
["[DNT] Test of Faith Slowfall"] = {
343590,
},
["Summon Subdued Heron"] = {
343595,
},
["Stygia Burst"] = {
343604,
},
["[DNT] Showing Lich Assault"] = {
343608,
},
["[DNT] Pelagos Spawn Aura"] = {
343614,
},
["[DNT] Event: \"On Blackened Wings\" Started"] = {
343624,
},
["Mark 1"] = {
343628,
},
["Mark 2"] = {
343629,
},
["Mark 3"] = {
343630,
},
["Shadowlands Cloth Scavenging"] = {
343634,
},
["Cosmetic - Rope (Chest-> LeftHand, Demon Creator)"] = {
343645,
},
["Solstice"] = {
343647,
343648,
},
["[DNT] Racial Callouts"] = {
343649,
},
["[DNT] Ping Clones to Despawn/Update Phase"] = {
343653,
},
["Celestial Harmony"] = {
343655,
1242405,
},
["[DNT] Trigger Despawn/Update with Delay [6s]"] = {
343658,
},
["Novice Crafter's Mark"] = {
343659,
343660,
343661,
343662,
343675,
343680,
343686,
343693,
},
["Chain Cleave"] = {
343664,
},
["[DNT] Lantern Impact Effects"] = {
343665,
},
["Raise Banner"] = {
344444,
},
["Mastery: Shadow Weaving"] = {
343690,
},
["Reset Phase"] = {
343703,
355905,
366874,
369827,
},
["Ping Heron Delivery (DNT)"] = {
343704,
},
["Attuning Souls"] = {
343707,
},
["Carry Ingredients (DNT)"] = {
343715,
},
["Harbinger of Humility"] = {
343720,
},
["Lessons Learned"] = {
343728,
},
["Inward Reflection"] = {
343729,
},
["Tracking Cooking Supplies"] = {
343740,
},
["Improved Purifying Brew"] = {
343743,
},
["Banana Surprise"] = {
343745,
},
["[DNT] Passenger Leaving Mikanikos Involuntary"] = {
343746,
},
["[DNT] Passenger Leaving Mikanikos Voluntary"] = {
343747,
},
["Suppressing Vent"] = {
343748,
347066,
347093,
},
["Wide Angle Chef"] = {
343756,
},
["Sudden Demise"] = {
343769,
423136,
429844,
},
["[DNT] Credit: Tormented Amalgamation"] = {
343771,
343772,
},
["Ever-Tumbling Stone"] = {
343788,
343789,
348722,
},
["Cloud of Feathers"] = {
343790,
343791,
343792,
},
["Bottled Wind"] = {
343793,
343794,
},
["Wrist Wraps of the Zen Master"] = {
343795,
},
["Theater of Pain - Portal Switch Cosmetics"] = {
343798,
},
["Celestial Lasso"] = {
343822,
343823,
343824,
},
["Pull Down"] = {
343826,
},
["Heavy Blade"] = {
343828,
},
["[DNT] Passenger Begin Riding Bron"] = {
343831,
345671,
},
["[DNT] Passenger Begin Riding Mikanikos"] = {
343832,
},
["[DNT] Follow Trigger"] = {
343834,
},
["Complete World Quest - Alchemy Ardenweald"] = {
343837,
},
["[DNT] Passenger Leaving Bron Involuntary"] = {
343838,
},
["Mix It Up"] = {
343839,
},
["Complete World Quest - Alchemy Bastion"] = {
343841,
},
["Complete World Quest - Alchemy Maldraxxus"] = {
343843,
},
["Complete World Quest - Alchemy Revendreth"] = {
343844,
},
["Complete World Quest - Blacksmithing Bastion"] = {
343845,
},
["Complete World Quest - Blacksmithing Maldraxxus"] = {
343846,
},
["Complete World Quest - Blacksmithing Revendreth"] = {
343847,
},
["Complete World Quest - Blacksmithing Ardenweald"] = {
343848,
},
["Complete World Quest - Cooking Revendreth"] = {
343849,
},
["Complete World Quest - Cooking Bastion"] = {
343850,
},
["Complete World Quest - Cooking Maldraxxus"] = {
343851,
},
["Complete World Quest - Cooking Ardenweald"] = {
343852,
},
["Complete World Quest - Enchanting Bastion"] = {
343853,
},
["Complete World Quest - Enchanting Maldraxxus"] = {
343854,
},
["Complete World Quest - Enchanting Revendreth"] = {
343855,
},
["Complete World Quest - Enchanting Ardenweald"] = {
343856,
},
["Complete World Quest - Engineering Ardenweald"] = {
343857,
},
["Complete World Quest - Engineering Bastion"] = {
343858,
},
["Complete World Quest - Engineering Maldraxxus"] = {
343859,
},
["Complete World Quest - Engineering Revendreth"] = {
343860,
},
["Complete World Quest - Inscription Revendreth"] = {
343861,
},
["Complete World Quest - Inscription Maldraxxus"] = {
343862,
},
["Complete World Quest - Inscription Bastion"] = {
343863,
},
["Complete World Quest - Inscription Ardenweald"] = {
343864,
},
["Complete World Quest - Jewelcrafting Revendreth"] = {
343866,
},
["Complete World Quest - Jewelcrafting Maldraxxus"] = {
343867,
},
["Complete World Quest - Jewelcrafting Bastion"] = {
343869,
},
["Complete World Quest - Jewelcrafting Ardenweald"] = {
343870,
},
["Complete World Quest - Leatherworking Revendreth"] = {
343871,
},
["Complete World Quest - Leatherworking Maldraxxus"] = {
343872,
},
["Complete World Quest - Leatherworking Bastion"] = {
343873,
},
["Complete World Quest - Leatherworking Ardenweald"] = {
343874,
},
["Complete World Quest - Tailoring Revendreth"] = {
343875,
},
["Complete World Quest - Tailoring Maldraxxus"] = {
343876,
},
["Complete World Quest - Tailoring Bastion"] = {
343877,
},
["Complete World Quest - Tailoring Ardenweald"] = {
343878,
},
["Mordretha Spawn RP Conversation"] = {
343880,
},
["Serrated Tear"] = {
343881,
},
["RotS - Test Copy (DNT)"] = {
343886,
},
["Hateful Flurry"] = {
343893,
343894,
},
["Soultaint"] = {
343895,
},
["[DNT] Kill Credit: Destroy Scroll"] = {
343897,
},
["Soultaint Effigy"] = {
343898,
},
["His Watchful Eye"] = {
343922,
},
["Time Skip Prompt (DNT)"] = {
343925,
},
["[DNT] Event: \"Though the Shattered Sky\" Started"] = {
343944,
},
["9.0 Maldraxxus - Build Abom - Accessories - Head Visuals (summoned)"] = {
343955,
},
["Sinstone Bond"] = {
344354,
344355,
344356,
},
["[DNT] Bookkeeper Mnemis Spawn"] = {
343961,
},
["Val'kyr Bond"] = {
345928,
345929,
345930,
},
["Death Effects"] = {
343969,
343970,
343993,
},
["[DNT] Acolyte Spawn"] = {
343974,
},
["Frozen in Place"] = {
343980,
},
["Push Bar Fill"] = {
343991,
344085,
344105,
344187,
},
["[DNT] Bloodgorge"] = {
343994,
},
["Bore Flesh"] = {
344003,
344004,
346305,
},
["Teach Taxi Node: Hero's Rest"] = {
344010,
},
["[DNT] Equip Spiritforged Aegis"] = {
344014,
},
["Dismissing"] = {
344016,
1244485,
1244486,
1244491,
1244492,
},
["9.0 Maldraxxus - Build Abom - Accessories - Shoulder Visuals (summoned)"] = {
344017,
},
["9.0 Maldraxxus - Build Abom - Accessories - Back Visuals (summoned)"] = {
344018,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Pirate Flag (summoned)"] = {
344024,
},
["[DNT] Summon Sylvar"] = {
344025,
344038,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Butterflies (summoned)"] = {
344028,
},
["9.0 Maldraxxus - Build Abom - Accessories - Head Visuals (spawned)"] = {
344029,
},
["Loaner Rocket"] = {
344032,
},
["Noggenfogger's Loaner Rocket"] = {
344034,
},
["Chosen Battlearmor"] = {
344051,
},
["Deepening Bond"] = {
344052,
344053,
344057,
344059,
344060,
344061,
344068,
344069,
344070,
344072,
344073,
344074,
344076,
344077,
344078,
344079,
344080,
344081,
344087,
344088,
344089,
344090,
344091,
344093,
353870,
353871,
353886,
353887,
354025,
354026,
354129,
354130,
354195,
354196,
354204,
354205,
354252,
354253,
354257,
354258,
},
["Drifting Sorrow Trigger"] = {
344055,
},
["[DNT] Ping Andira"] = {
344058,
},
["Gluttonous Spike"] = {
344153,
344154,
344155,
344158,
},
["Reinforced Bindings"] = {
344066,
},
["[DNT] Refuge of Revendreth"] = {
344071,
},
["Volatile Runes"] = {
344075,
},
["Dundae's Hat"] = {
344095,
},
["Lovely Candle Display"] = {
344096,
},
["Trained Corpselice"] = {
344097,
},
["Chef Hat"] = {
344100,
},
["Egg Hat"] = {
344101,
},
["Festive Umbrella"] = {
344107,
},
["Fishing Gear"] = {
344108,
},
["Barrel O' Fish"] = {
344110,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Operational Instructions (summoned)"] = {
344115,
},
["Synaptic Feedback"] = {
344118,
},
["Clear Chromie Time (DNT)"] = {
344122,
},
["Cancel Polymorph (DNT)"] = {
344123,
},
["Powerful Swiftblade"] = {
344128,
},
["[DNT] Kill Credit: Tidy Sparring Area"] = {
344132,
},
["[DNT] Clear Tracking Quest"] = {
344140,
344142,
362557,
443555,
1232810,
1257020,
},
["[DNT] Tracking Quest Cover"] = {
344144,
344145,
362558,
},
["Contagious Slime Containment"] = {
344147,
},
["Cleansing Formula"] = {
344148,
344149,
344150,
},
["Flight to Calcis"] = {
344160,
},
["Flight to Zovaal's"] = {
344161,
350396,
},
["Flight to Crucible"] = {
344165,
},
["Flight to Tremaculum"] = {
344167,
},
["Riftwalk Pedestal"] = {
344169,
},
["Rift-Weary"] = {
344171,
},
["Check Attackers (DNT)"] = {
344178,
344183,
},
["Check Death  (DNT)"] = {
344180,
},
["Honor and Conquest"] = {
344182,
},
["Level 60"] = {
344202,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Faction Flag (summoned)"] = {
344223,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Spare Weapon (summoned)"] = {
344224,
},
["Credit - Finished Art RP [DNT]"] = {
344246,
},
["Scene End  (DNT)"] = {
344267,
344386,
},
["Ysera: Dragon to Elf [DNT]"] = {
344302,
},
["[DNT] Cancel Conversation: Purity Complete"] = {
344306,
},
["Baleful Shadows"] = {
344313,
344315,
344830,
345556,
345557,
},
["Potion of the Psychopomp's Speed"] = {
344316,
},
["Baleful Reprisal"] = {
344317,
},
["[DNT] Cancel Ride Aura"] = {
344321,
},
["[DNT] Animacone Collected 01"] = {
344327,
},
["[DNT] Cancel Animacones Collected"] = {
344328,
},
["[DNT] Tranquil Pools Bonus Objective Completed"] = {
344329,
},
["[DNT] Animacone Collected 02"] = {
344331,
},
["[DNT] Animacone Collected 03"] = {
344332,
},
["[DNT] Animacone Collected 04"] = {
344333,
},
["Glyph of the Swift Chameleon"] = {
344336,
},
["Glyph of the Aquatic Chameleon"] = {
344338,
},
["Glyph of the Aerial Chameleon"] = {
344342,
},
["Stubborn Sentry"] = {
344345,
347673,
},
["Unnatural Malice"] = {
344358,
389811,
},
["Ancient Arts"] = {
344359,
1268932,
1268936,
1268939,
1269163,
},
["Liberator's Resolve"] = {
344395,
},
["Anima Visual Test"] = {
344396,
},
["[DNT] Undeath's Mark"] = {
344398,
},
["Give Parasol"] = {
344406,
352284,
},
["Bridled Shadehound"] = {
344410,
},
["Call the Tormented"] = {
344411,
346487,
},
["Arbiters Chamber"] = {
344420,
},
["Settling Ash"] = {
344428,
},
["Throw Ash"] = {
344430,
},
["At Your Service"] = {
344432,
},
["Ash Impact"] = {
344433,
},
["Wailing Torment"] = {
344435,
},
["Memory Scour Torment"] = {
344436,
},
["Memory Extraction"] = {
344440,
},
["[DNT] Fixate Warning"] = {
344445,
},
["[DNT] Flight Hygiene"] = {
344446,
},
["Soul Slag"] = {
344449,
344458,
344460,
},
["Shared: Mirror Visuals (Dissolve Out Only) [DNT]"] = {
344450,
},
["[DNT] Unleash Missile"] = {
344468,
},
["Orb Explosion"] = {
344469,
344470,
},
["Shadeweave"] = {
344471,
},
["Raw Power"] = {
344472,
346380,
},
["Player Is Near Forge of Bonds [DNT]"] = {
344476,
},
["[DNT] Cosmetic Face Dest"] = {
344480,
},
["Dispel Vision"] = {
344490,
},
["Reverberating Eruption"] = {
344495,
344496,
344682,
344685,
344710,
344718,
344719,
},
["Release Margore Conversation"] = {
344499,
},
["Client Side Trail"] = {
344517,
},
["Heightened Olfaction"] = {
344533,
},
["Venthyr Etiquette"] = {
344551,
},
["Maldraxxi Protocols"] = {
344555,
},
["Ardenweald Etiquette"] = {
344556,
},
["Bastion Etiquette"] = {
344557,
},
["Black Muck Dye"] = {
344558,
},
["Blue Muck Dye"] = {
344559,
345904,
},
["Green Muck Dye"] = {
344560,
},
["Bubbling Muck Dye"] = {
344561,
},
["Leather Dredger Coif"] = {
344562,
},
["Spiked Hair Cut"] = {
344563,
},
["Flowing Hair Cut"] = {
344564,
},
["The Classic Cut"] = {
344565,
},
["Long Sleeved Doublet"] = {
344568,
},
["Short Sleeved Doublet"] = {
344569,
},
["Juvenile Dredbat"] = {
344570,
},
["Sinrunner Pony"] = {
344571,
},
["Deep Reflection"] = {
344580,
},
["Fading Memory Shards"] = {
344581,
344583,
},
["Tattered Teachings"] = {
344588,
},
["Portal Effect: Oribos"] = {
344603,
359475,
},
["Vault Chain Pull"] = {
344607,
},
["Teach Taxi Node"] = {
344609,
344610,
344611,
344612,
397165,
397166,
397167,
397168,
397169,
397170,
397171,
397172,
},
["Tutorial Removal (DNT)"] = {
344616,
344619,
344622,
344630,
344633,
344635,
},
["Gate Activation"] = {
344617,
344996,
344997,
344998,
},
["[DNT] PVP Chaos"] = {
344624,
},
["Death's Empowerment"] = {
344625,
344626,
344629,
},
["Start the Race"] = {
344647,
},
["Lichfrost Nova"] = {
344650,
},
["Maw Death Handler"] = {
344654,
},
["Reverberating Vulnerability"] = {
344655,
},
["[DNT] Periodic PVP Trigger"] = {
344656,
},
["Turalyon Throne Sit"] = {
344660,
},
["Flask of Unravelling"] = {
344671,
344672,
344673,
},
["9.0 Maldraxxus - Build Abom - Accessories - Shoulder Visuals (spawned)"] = {
344674,
},
["9.0 Maldraxxus - Build Abom - Accessories - Back Visuals (spawned)"] = {
344675,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Butterflies (spawned)"] = {
344676,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Faction Flag (spawned)"] = {
344677,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Spare Weapon (spawned)"] = {
344678,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Operational Instructions (spawned)"] = {
344679,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Pirate Flag (spawned)"] = {
344680,
},
["Serpent Wards"] = {
344720,
},
["Echoing Blast"] = {
1309148,
1309150,
1309151,
},
["Pestilence Protection"] = {
344741,
},
["Actions on Azeroth: Alonsus Quest Complete Guardian Aura"] = {
344749,
},
["Soulbind: Pelagos"] = {
344756,
345645,
},
["Soulbind: Kleia"] = {
344757,
345646,
},
["Soulbind: Mikanikos"] = {
344758,
345648,
},
["Learn Kyrian Signature + Class Ability"] = {
344763,
},
["Pumpkin Head"] = {
344765,
1258787,
},
["Skull Fungus"] = {
344766,
},
["Unworthy Crown"] = {
344770,
},
["Force Target's Party to Cancel Conversation (Points 0) [DNT]"] = {
344779,
},
["Grant Reservoir Anima"] = {
344780,
},
["Vulgarity Penance"] = {
344786,
344787,
344788,
344789,
344790,
},
["Back Mushrooms"] = {
344796,
},
["Underpowered Gravity Pack"] = {
344797,
},
["Shoulder Sprouts"] = {
344798,
},
["[DNT] Jump Dest"] = {
344799,
},
["Reset Alts Covenant History"] = {
344804,
},
["Reset ALL Covenant History"] = {
344805,
},
["Reset Covenant Switch for Alts"] = {
344807,
},
["Night Fae - Reset Covenant Switch for Alts"] = {
344808,
},
["Kyrian - Reset Covenant Switch for Alts"] = {
344809,
},
["Venthyr - Reset Covenant Switch for Alts"] = {
344810,
},
["Necrolords - Reset Covenant Switch for Alts"] = {
344811,
},
["Night Fae - Reset ALL Covenant History"] = {
344812,
359349,
359819,
},
["Kyrian - Reset ALL Covenant History"] = {
344813,
359348,
359820,
},
["Venthyr - Reset ALL Covenant History"] = {
344815,
359347,
359821,
},
["Necrolord - Reset ALL Covenant History"] = {
344816,
359346,
359823,
},
["[DNT] Carry Crate"] = {
344822,
1290500,
1313863,
},
["[DNT] Hold Sack"] = {
344823,
370791,
},
["[DNT] Read Scroll"] = {
344824,
},
["Complete Objective [DNT]"] = {
344834,
},
["[DNT] Shared Health Idle"] = {
344835,
344837,
},
["Quest Abandon: Teleport [DNT]"] = {
344845,
344846,
},
["Discordant Elegy"] = {
344847,
},
["Drifting Sorrow Forecast"] = {
344853,
},
["Despawn Calling Summons"] = {
344877,
364286,
368889,
},
["Soulkeeper Attach (DNT)"] = {
344903,
344905,
344906,
},
["[DNT] Exit Scenario"] = {
344920,
},
["Reposition"] = {
344929,
461092,
461097,
461116,
461117,
466604,
1217879,
1266207,
1266214,
},
["Ambience"] = {
344937,
},
["Play Shadowlands Movie"] = {
344964,
},
["Soulbind: Plague Deviser Marileth"] = {
344967,
345650,
},
["Soulbind: Emeni"] = {
344968,
},
["Soulbind: Bonesmith Heirmir"] = {
344969,
345649,
},
["9.0 Maldraxxus - Arena Saftey Trigger - Cancel all Containment Auras (MDE)"] = {
345006,
},
["Containers Override"] = {
345013,
},
["Skulking Predator"] = {
345020,
},
["Ring of Warding"] = {
345023,
345026,
345412,
345978,
},
["Scene: SiT"] = {
345033,
},
["Flag Tracking Quest: Runecarver Jailer Memory (DNT)"] = {
345039,
},
["Placing (DNT)"] = {
345042,
},
["Talking Head (DNT)"] = {
345043,
},
["Backup Crook"] = {
345052,
},
["Toss a Coin"] = {
345055,
},
["[DNT] Blinded by the Light - Cutscene Complete"] = {
345058,
},
["Hard Mode"] = {
345065,
},
["Summon Lootable"] = {
345069,
345070,
},
["Summon Volatile Animastore"] = {
345072,
},
["Summon Unstable Animapod"] = {
345073,
},
["Summon Explosive Animastore"] = {
345074,
},
["Summon Hazardous Animacache"] = {
345075,
},
["Trainee Ready"] = {
345085,
345087,
345088,
345089,
345090,
345091,
345092,
345093,
345094,
345095,
345096,
345097,
},
["Trainee Cooldown"] = {
345086,
},
["Bring in the Bigguns"] = {
345100,
},
["Razorwing"] = {
345102,
345182,
345183,
},
["Feathered Friends"] = {
345107,
},
["Call the Hunt"] = {
345110,
},
["Briarthorns"] = {
345111,
},
["Twinkledust"] = {
345112,
345168,
},
["Disposable Spectrophasic Reanimator"] = {
345179,
},
["[DNT] Jailer Holds Baine"] = {
345139,
},
["Stygia Collected (DNT)"] = {
345141,
},
["Searing Shards"] = {
345142,
345143,
},
["Echoes of Misery"] = {
345145,
345146,
345149,
345150,
345152,
345153,
},
["Cooled Flames"] = {
345156,
345157,
},
["Soulkeeper Obtained (DNT)"] = {
345158,
},
["Zo'Sorg Challenge"] = {
345161,
345162,
345921,
345922,
345923,
},
["Zo'Sorg Challenge Defeat"] = {
345163,
345164,
},
["Turn-in Artifact FX"] = {
345165,
},
["Hidden Artifact Uncovered"] = {
345171,
},
["Complete Daily Rep Tracking Quest"] = {
345184,
},
["[DNT] Maw Channel Omni Hover"] = {
345192,
},
["Soul Ward (DNT)"] = {
345197,
345198,
},
["[DNT] Cooldown Reset and Energy Clear"] = {
345200,
358832,
},
["Kel'Thuzad's Amulet"] = {
345203,
},
["Play Flute - Dredgers (DNT)"] = {
345222,
1222966,
1222972,
},
["Summon Stewards"] = {
345224,
},
["Summon Hunters"] = {
345225,
},
["Summon Biggun"] = {
345226,
},
["[DNT] Flying Spawn"] = {
345235,
},
["Releasing Souls"] = {
345240,
345276,
345277,
345278,
348836,
348837,
348838,
348839,
348840,
348841,
348842,
348843,
348844,
348845,
348846,
348847,
348848,
},
["Souls Released (DNT)"] = {
345241,
},
["Reverse Cast: Attack1H (Target Parry) [DNT]"] = {
345247,
},
["Reverse Cast: Attack1H (Target CombatWound) [DNT]"] = {
345248,
},
["Cosmetic - Attack1HPierce (Target CombatWound) [DNT]"] = {
345249,
},
["Reverse Cast: Attack1HPierce (Target CombatWound) [DNT]"] = {
345250,
},
["Duel: Victory [DNT]"] = {
345253,
},
["Special1H>CombatWound [DNT]"] = {
345255,
},
["Tribute to Krexus"] = {
345257,
345269,
345270,
345271,
345272,
},
["Duel: Defeat [DNT]"] = {
345261,
},
["Reverse Cast: Special1H (Target CombatWound) [DNT]"] = {
345262,
},
["Krexxus Ping"] = {
345268,
},
["Battlecry of Krexus"] = {
345274,
},
["Crypt Trigger"] = {
345281,
},
["Eternity Bolt"] = {
345286,
345287,
},
["[DNT] Pulse Threat"] = {
345288,
345290,
345830,
},
["Knockback Self 3 [DNT]"] = {
345289,
},
["Inside Necropolis"] = {
345303,
},
["Throw Wine"] = {
345304,
},
["The Jailer's Vigil"] = {
345312,
},
["Skull Cleaver"] = {
345315,
},
["Glyph of Assimilation"] = {
345320,
},
["Neck Slice"] = {
345321,
},
["Ping Instructor"] = {
345322,
},
["Prudence"] = {
345325,
},
["Hittin' Ya 2020"] = {
345326,
},
["[DNT] Player Buff Enable Footpads"] = {
345327,
},
["Silence of the Grave"] = {
345329,
},
["[DNT] Player Buff Enable Spear"] = {
345330,
},
["[DNT] Player Buff Enable Phial"] = {
345332,
},
["[DNT] Player Buff Enable Ring"] = {
345333,
},
["[DNT] Player Buff Enable Vial"] = {
345334,
},
["Charges"] = {
345338,
},
["[DNT] PoA Playtest Cheat"] = {
345346,
},
["[DNT] Magister Soul Channel"] = {
345355,
},
["Cancel Charges"] = {
345356,
},
["Hateful Rage"] = {
345361,
},
["Sludge Infusion"] = {
345364,
},
["Repairing..."] = {
345367,
345369,
},
["[DNT] Shadowlands - Sound Squisher - Cancel Aura"] = {
345374,
},
["Pour Decision Making"] = {
345384,
},
["Catalyst Seeds"] = {
345387,
},
["[DNT] Z'rali Rescue Credit"] = {
345394,
},
["Paragon's Challenge"] = {
345398,
345399,
},
["[DNT] Player Buff Enable Aegis"] = {
345403,
},
["Flag Quest - Neena Cage"] = {
345404,
},
["Altar of Domination"] = {
345405,
},
["Expose Pride"] = {
345415,
345418,
},
["[DNT] Prideful Atonement"] = {
345416,
},
["Merciful Inquisitor"] = {
345419,
},
["Saw Bwonsamdi (DNT)"] = {
345430,
},
["Blood Waltz"] = {
345436,
345439,
345442,
345443,
345444,
},
["[DNT] Corpse Catcher"] = {
345438,
1243400,
1243402,
},
["[DNT] Ping Brokers"] = {
345440,
},
["Symbiotic Shield"] = {
345441,
},
["[DNT] Flag Quest: Intro Complete"] = {
345445,
345446,
},
["Kul Tiran Ferry Unlock"] = {
345450,
},
["[DNT] Convo: \"Through the Shattered Sky\" Started"] = {
345458,
},
["Maw Intro - Corpse Scene 01"] = {
345460,
},
["Giant Nibble"] = {
345461,
},
["Maw Intro - Corpse Scene 02"] = {
345467,
},
["Maw Intro - Corpse Scene 03"] = {
345468,
},
["[DNT] Flag Tracking Event"] = {
345470,
345472,
345473,
345475,
345476,
345477,
345478,
345479,
345480,
},
["Boon of the Archon"] = {
345484,
345485,
345537,
345538,
},
["[DNT] Sire Denathrius Slain"] = {
345481,
},
["Push Information for a price"] = {
345486,
},
["Push Questioning the locals"] = {
345491,
},
["Is This A Repeat? [DNT]"] = {
345492,
},
["[DNT] Contrivance Protection"] = {
345518,
},
["Crowd Gasp"] = {
345519,
},
["Gauntlet Smash"] = {
345520,
357081,
358748,
365723,
},
["Mad Wizard's Confusion"] = {
345524,
},
["[DNT] Ping-Vole"] = {
345529,
},
["Necrotic Flames"] = {
345532,
},
["Life Link"] = {
345561,
371908,
},
["[DNT] Equipment VFX Enabler Cover Spell"] = {
345572,
},
["Head Removed"] = {
345579,
345597,
},
["Pyroclastic Shock"] = {
345594,
},
["Worthless Husk"] = {
345596,
},
["Toss a Seed"] = {
345599,
345605,
345621,
},
["Flag Quest (DNT)"] = {
345600,
},
["[DNT] Lucille Untied"] = {
345601,
},
["[DNT] [ASC] - The Blade is Forged"] = {
345602,
345911,
},
["Soul Replenishment"] = {
345606,
345607,
},
["Toss A Seed Aura [ DNT]"] = {
345610,
},
["[DNT] The Jailer's Grasp"] = {
345611,
345612,
},
["Serenity Blessing"] = {
345615,
},
["Head Taken"] = {
345619,
},
["Play Arbiter Intro Movie"] = {
345622,
},
["Death Burst"] = {
345623,
},
["Remorse"] = {
345632,
},
["Soulbind: Niya"] = {
345641,
},
["Soulbind: Dreamweaver"] = {
345643,
},
["Soulbind: Hunt-Captain Korayn"] = {
345644,
},
["Soulbind: Princess Emeni"] = {
345651,
},
["Soulbind: General Draven"] = {
345652,
372692,
},
["Soulbind: Theotar"] = {
345654,
372694,
},
["[DNT] Crystal Active West (MDE)"] = {
345657,
},
["[DNT] Crystal Active East (MDE)"] = {
345663,
},
["Aspirant's Touch"] = {
345666,
},
["[DNT] Snapped"] = {
345670,
},
["Flesh Infusion"] = {
345672,
},
["[DNT] A Mourneblade Born"] = {
345682,
},
["Victors Advantage"] = {
345686,
},
["Example - On Mount Specific"] = {
345692,
},
["Fae Swiftness"] = {
345694,
},
["Favor Fulfilled"] = {
345702,
},
["Refilling Requisitions"] = {
345703,
},
["Penance Brand"] = {
345709,
},
["Kyrian Smith's Kit"] = {
345713,
},
["Becoming Venthyr"] = {
345715,
},
["Turn Back!"] = {
345717,
345718,
},
["Party Gathered"] = {
345722,
},
["Push Explore Torghast Further"] = {
345733,
},
["Push Tracking Thrall"] = {
345736,
},
["One With Shadows"] = {
345737,
},
["[DNT] Gurney Visual"] = {
345752,
},
["Steward Mail Pouch"] = {
345757,
},
["[DNT] RTC - SIN"] = {
345759,
},
["Gilded Abacus"] = {
345760,
},
["Containment Protocol"] = {
345766,
347925,
},
["Guardian of the Fae"] = {
345769,
345771,
},
["Impound Contraband"] = {
345996,
345997,
346006,
346096,
},
["[DNT] Summon Memory"] = {
345784,
345785,
},
["Artisan Tool Belt"] = {
345786,
},
["[DNT] Ring"] = {
345792,
},
["[DNT] Jaina Teleport"] = {
345813,
},
["[DNT] Jaina Teleport: Thrall"] = {
345816,
},
["[DNT] Jaina Teleport: Mograine"] = {
345817,
},
["[DNT] Jaina Teleport: DK 01"] = {
345818,
},
["[DNT] Jaina Teleport: DK 02"] = {
345819,
},
["[DNT] Stack Counter"] = {
345821,
},
["[DNT] Stack Counter 01"] = {
345822,
},
["[DNT] Stack Counter 02"] = {
345823,
},
["[DNT] Stack Counter 03"] = {
345824,
},
["[DNT] Stack Counter 04"] = {
345825,
},
["[DNT] Prince Renathal - Abandon"] = {
345826,
},
["[DNT] Threat +60% and Pulse 100"] = {
345827,
},
["Predestination"] = {
345829,
},
["[DNT] Harvester of Wrath - Phase"] = {
345834,
},
["Enchanted Instrument [DNT]"] = {
345839,
345855,
345860,
},
["Focused Frenzy"] = {
345862,
1244544,
},
["Security Measures"] = {
345869,
345870,
},
["[DNT] Spawn Note Periodic Controller"] = {
345873,
},
["Death Wave"] = {
345889,
357871,
},
["Carry Winter Veil Gift [DNT]"] = {
345888,
},
["Theotar - Winter Veil [DNT]"] = {
345890,
},
["[DNT] In Jail"] = {
345891,
},
["Medallion of Service"] = {
345894,
},
["Jiggles's Favorite Toy"] = {
345907,
345908,
},
["[DNT] Jaina Beam"] = {
345903,
},
["[DNT] Jailer Beam"] = {
345909,
},
["Vesper of Calling"] = {
345916,
},
["[DNT] Afterlives: Revendreth"] = {
345913,
},
["Dredger: Hold Paper Airplane [DNT]"] = {
345920,
},
["Fish Head on Invis Stalker [DNT]"] = {
345924,
},
["Sudden Stop"] = {
345926,
},
["Dark Rupture"] = {
407297,
1278964,
1278978,
},
["[DNT] Player Appearance"] = {
345940,
345948,
345949,
345950,
345952,
345953,
},
["Ping Slime"] = {
345947,
345959,
345960,
},
["Growing..."] = {
345961,
376876,
},
["[DNT] Interact Cover"] = {
345967,
},
["Quest Tracker Croman"] = {
345969,
},
["neat"] = {
345974,
},
["Shrouded Cloth Bag"] = {
345985,
},
["Lightless Silk Pouch"] = {
345986,
},
["Assault Protocol"] = {
345991,
345993,
345994,
345995,
},
["Armed Security"] = {
345992,
346195,
346201,
348274,
348366,
348731,
},
["Make Inert"] = {
345999,
1317846,
},
["[DNT] Test Cooldowns"] = {
346005,
},
["Skip Covenant Tutorials"] = {
346015,
346016,
346017,
346018,
},
["Shadowghast Armor Recipes"] = {
346019,
},
["Shadowghast Jewelry Recipes"] = {
346020,
},
["Boneshatter Armor Recipes"] = {
346021,
},
["Umbrahide Armor Recipes"] = {
346022,
},
["Grim-Veiled Armor Recipes"] = {
346023,
},
["Play Spotlight Bunny Legion Backup [DNT]"] = {
346024,
},
["Learn Spell - Cosmetic - Caster Only (DNT)"] = {
346025,
},
["Boundless Basket"] = {
346026,
},
["Capture Players (DNT)"] = {
346031,
},
["Re-apply Aura (DNT)"] = {
346033,
346203,
},
["Breaking Locks"] = {
346047,
},
["Mawforged Weapons"] = {
346048,
346049,
346050,
346051,
346053,
346054,
346056,
},
["Cypher Security"] = {
346058,
},
["[DNT] Sleep State"] = {
346062,
346063,
},
["Cosmetic Anima Chest"] = {
346064,
},
["Portal Active Indicator"] = {
346065,
1242879,
},
["Orange Target Portal Indicator"] = {
346066,
},
["[DNT] Egg Spawn"] = {
346067,
},
["Yellow Target Portal Indicator"] = {
346068,
},
["Green Target Portal Indicator"] = {
346069,
},
["Blue Target Portal Indicator"] = {
346070,
},
["Purple Target Portal Indicator"] = {
346071,
},
["See Active Portal"] = {
346072,
},
["See Orange Target Portal Indicator"] = {
346073,
},
["See Yellow Target Portal Indicator"] = {
346074,
},
["See Green Target Portal Indicator"] = {
346075,
},
["See Blue Target Portal Indicator"] = {
346077,
},
["See Purple Target Portal Indicator"] = {
346078,
},
["[DNT] Summon Devourer"] = {
346079,
},
["[DNT] Reverse Cast"] = {
346081,
449505,
},
["Show Red Portal Area Trigger"] = {
346082,
},
["Show Orange Portal Area Trigger"] = {
346083,
},
["Show Yellow Portal Area Trigger"] = {
346085,
},
["Show Green Portal Area Trigger"] = {
346086,
},
["Show Blue Portal Area Trigger"] = {
346087,
},
["Show Purple Portal Area Trigger"] = {
346088,
},
["Armor of Domination"] = {
346095,
},
["Festive Globgrog"] = {
346098,
},
["Area Trigger Friction Test"] = {
346099,
},
["Festive Devos"] = {
346100,
},
["Festive Denathrius"] = {
346101,
},
["Festive Council of Blood"] = {
346102,
346110,
},
["Windwalker Monk Two-Hand Adjustment"] = {
346104,
},
["Severing Doom"] = {
346105,
346106,
346265,
346266,
346267,
350549,
},
["Play Spotlight Bunny Stab World Backup [DNT]"] = {
346108,
},
["Face Hug"] = {
346109,
},
["Shadow Weaving Pet Proc Passive"] = {
346112,
},
["Play Spotlight Bunny BFA Backup [DNT]"] = {
346114,
},
["Shearing Swings"] = {
346116,
346876,
346877,
},
["Void Bowels"] = {
346117,
},
["[DNT] Force Cast"] = {
346118,
},
["[DNT] Summon Mite"] = {
346119,
},
["Touch of Flame"] = {
346121,
357392,
370176,
},
["Slime Serpent"] = {
346141,
},
["Festive Corrus"] = {
346144,
},
["Festive Decayspeaker"] = {
346146,
},
["Festive Longbranch"] = {
346147,
},
["Festive Zelgar"] = {
346148,
},
["Festive Thonar"] = {
346149,
},
["Festive Skoldus"] = {
346153,
},
["Missile, Then Ride"] = {
346155,
},
["Festive Soulmass"] = {
346156,
},
["Festive Kosarus"] = {
346158,
},
["Festive Malleare"] = {
346159,
},
["Festive Sentinel"] = {
346161,
},
["Festive Watchers of Death"] = {
346162,
},
["Festive Warden of Souls"] = {
346163,
},
["Festive Binder Baritas"] = {
346164,
},
["History of Corruption [DNT]"] = {
346166,
},
["On the Hunt (DNT)"] = {
346174,
},
["Festive Synod"] = {
346175,
},
["Abducted"] = {
346882,
1307160,
},
["Festive Cromwell"] = {
346178,
},
["Abduct"] = {
346180,
346892,
1307153,
1307155,
},
["[DNT] PoA Boss Tracker"] = {
346183,
346190,
},
["Personal Phase (DNT)"] = {
346185,
352741,
},
["Target (DNT)"] = {
346187,
},
["Ensared"] = {
346191,
364683,
},
["Clear Stun (DNT)"] = {
346194,
},
["Clear Personal Phase (DNT)"] = {
346196,
},
["Cover (DNT)"] = {
346197,
},
["Wall (DNT)"] = {
346198,
358338,
},
["Leave Tutorial"] = {
346199,
346200,
453420,
453430,
},
["Absorbing (DNT)"] = {
346206,
346207,
346211,
372189,
},
["Shadewalker"] = {
457057,
},
["Push Solvent"] = {
346213,
},
["Activate Sanctum Reservoir"] = {
346214,
},
["Player Is Near Sanctum Reservoir [DNT]"] = {
346215,
},
["Access to Torghast: Twisting Corridors"] = {
346217,
},
["Blue Light Base"] = {
346218,
},
["Yellow Light Base"] = {
346220,
},
["Red Light Base"] = {
346222,
},
["Coalesced Suffering"] = {
346224,
346225,
},
["Smoldering Stygia"] = {
346227,
346229,
},
["Shutoff Valve"] = {
346231,
},
["Expedited Shipping"] = {
346232,
346233,
346355,
346356,
346357,
},
["Portal Area Trigger Visual"] = {
346234,
},
["Area Trigger Movement Controller"] = {
346235,
},
["Broker Teleport In (DNT)"] = {
346238,
},
["Incalculable Daze"] = {
346239,
346376,
},
["Anima Mending"] = {
346241,
},
["Shatter Resolve"] = {
1228438,
1228439,
},
["[DNT] Archon Invis Aura"] = {
346249,
},
["Create Crypt Key [DNT]"] = {
346254,
},
["Pet Cub"] = {
346258,
},
["Pet Courage"] = {
346259,
},
["[DNT] Immunity Aura"] = {
346261,
346262,
347181,
},
["Darker Nature"] = {
346263,
347837,
},
["Display (DNT)"] = {
346271,
346272,
346273,
347351,
347522,
},
["Dummy (DNT)"] = {
346274,
346275,
},
["Containment Orb"] = {
346277,
346281,
346282,
346290,
},
["Mawrat Strike (DNT)"] = {
346283,
346284,
},
["Hazardous Liquids"] = {
346286,
},
["Mail Drop: Hazardous Liquids"] = {
346287,
},
["Mail Drop"] = {
346288,
346292,
346381,
346382,
},
["Fan Mail"] = {
346293,
346294,
346741,
346742,
347346,
},
["Lockbox"] = {
346299,
346300,
346302,
},
["Violent Uproar"] = {
346314,
347537,
},
["[DNT] Credit: Monument Built"] = {
346306,
},
["Nibble Flesh"] = {
346307,
355392,
},
["[DNT] Credit: Ebon Runeblade"] = {
346309,
},
["Tend To Soul"] = {
346310,
},
["Kyrian's Blessing"] = {
346311,
351992,
},
["Devourer Feed (Flying)"] = {
346313,
},
["Lantern of Force"] = {
346315,
346319,
},
["[DNT] Shadowlands - Sound Squisher - VO"] = {
346316,
},
["Soul Pile"] = {
346317,
},
["Entangling Trap"] = {
346320,
346325,
},
["Broker Gift"] = {
346326,
},
["Free Broker"] = {
346327,
},
["Trap Protection"] = {
346328,
},
["Spilled Liquids"] = {
346763,
},
["[DNT] Trap Trigger"] = {
346331,
},
["A Nuisance of Fiends"] = {
346332,
346394,
},
["[DNT] Animate Trap"] = {
346333,
},
["Open Cage (DNT)"] = {
346334,
},
["[DNT]  Rope"] = {
346335,
346337,
346341,
},
["Entitled"] = {
346338,
},
["Disintegration Wave"] = {
346339,
},
["Unbound Ferocity"] = {
1296898,
},
["UI: Angry [DNT]"] = {
346342,
},
["Complain"] = {
346344,
},
["Play RTC: Activate Adventures"] = {
346345,
346580,
346582,
346633,
},
["Squealing Roar"] = {
346347,
346360,
},
["Ratball"] = {
346349,
},
["Sinseeker Soak Visual"] = {
346352,
346353,
346354,
},
["Barrage - 0.25 Seconds - (STM)"] = {
346358,
},
["Broker Barrage (DNT)"] = {
346359,
},
["Broker Teleport Out  (DNT)"] = {
346366,
},
["Cast: EmoteTalk or EmotePoint [DNT]"] = {
346368,
},
["[DNT] Summon Mites"] = {
346378,
366314,
},
["Rockjaw Protector"] = {
346379,
},
["[DNT] Visitor Aura"] = {
346383,
},
["Anima Drain Missile"] = {
346384,
},
["Vanishing (DNT)"] = {
346391,
},
["Dubious Dealing"] = {
346392,
},
["Re-Direct (DNT)"] = {
346393,
},
["Return to the Mortal Realm [DNT]"] = {
346398,
346399,
},
["Pickup Package Area Trigger"] = {
346401,
},
["Ride Vehicle Aura"] = {
346402,
409052,
},
["Unstable Goods"] = {
346403,
346947,
347248,
356374,
369133,
369134,
1257733,
},
["Throw Package"] = {
346404,
369138,
},
["Package Jump Charge"] = {
346405,
346406,
369140,
369141,
},
["Pet Whirlwind/Sleep/MountSpecial"] = {
346407,
},
["Wild Torrent"] = {
346410,
},
["[DNT] Package Ignore Gravity"] = {
346412,
},
["Dark Deal"] = {
346415,
},
["Deal's Done"] = {
346416,
},
["Make Active"] = {
346417,
},
["Package Delivered"] = {
346420,
},
["Forced Combat"] = {
346425,
},
["Fel Armamanet Warning"] = {
346426,
},
["Deathshades Warning"] = {
346430,
},
["Culling Blades"] = {
346431,
346433,
},
["Tank Threat Modifier"] = {
346434,
413765,
},
["[DNT] Verify Code"] = {
346435,
},
["[DNT] Left Rein"] = {
346440,
356664,
375629,
381596,
382567,
1235626,
},
["[DNT] Right Rein"] = {
346441,
356665,
375628,
1235628,
},
["Urtz Raid Warning"] = {
346443,
346445,
346448,
},
["Summon Deathseer"] = {
346451,
},
["Drolkrad Raid Warning"] = {
346452,
},
["White"] = {
346454,
},
["Active Mirror [DNT]"] = {
346456,
},
["Glacial Wrath"] = {
346459,
346525,
352999,
362566,
},
["[DNT] Emergency Mirror"] = {
346461,
},
["Devmorta Raid Warning"] = {
346464,
},
["Ti'or Raid Warning"] = {
346465,
},
["Suspicious Activity"] = {
346470,
},
["Cycle Input"] = {
346471,
},
["Play RTC: Activate Anima Conductor"] = {
346472,
346595,
346641,
346645,
},
["[DNT] Code Display"] = {
346474,
346475,
346476,
346477,
346478,
},
["Call of the Tormented"] = {
346485,
},
["[DNT] Boss Spawn"] = {
346491,
346493,
346494,
352653,
},
["Spectral Wing Guard"] = {
346495,
},
["Sky Chain"] = {
346496,
346546,
346552,
347226,
347230,
},
["Play RTC: Activate Path of Ascension"] = {
346498,
},
["Play RTC: Activate Teleportation Network"] = {
346501,
346568,
346583,
},
["Scavenged Soul"] = {
346507,
},
["Pummelling Packages"] = {
346509,
},
["[DNT] Solution Display"] = {
346515,
346516,
346517,
346518,
346519,
346535,
346553,
346555,
346556,
346557,
},
["Covered in Cruor"] = {
346520,
},
["Covered in Pus"] = {
346521,
},
["Covered in Slime"] = {
346524,
},
["Frozen Destruction"] = {
348744,
356958,
},
["Remornia Kill"] = {
346533,
},
["Ping Soul"] = {
346536,
},
["Anchor Chain"] = {
346547,
},
["AICast: Start Escort [DNT]"] = {
346550,
},
["Escort: Aura Applied [DNT]"] = {
346560,
},
["Coating Weapon"] = {
346564,
},
["Stolen Insight"] = {
346565,
346566,
},
["Anchored Sky Chain"] = {
346569,
},
["XP Adjustment"] = {
346571,
},
["[DNT] Credit: Listen to Bolvar"] = {
346573,
},
["Anchored Check (DNT)"] = {
346577,
},
["Chain Immune (DNT)"] = {
346581,
},
["Slime Cat Vehicle"] = {
346587,
354528,
},
["Play RTC: Activate Abomination Factory"] = {
346601,
},
["Holding Book"] = {
346606,
385229,
},
["Soul Ward State (DNT)"] = {
346609,
},
["Phasic Siphoner"] = {
346615,
},
["Siphoned Torment"] = {
346616,
346626,
},
["Teach Taxi Node: Bleak Redoubt"] = {
346617,
},
["Teach Taxi Node: Refugee Camp"] = {
346618,
},
["Teach Taxi Node: Darkhaven"] = {
346620,
},
["[DNT] Credit: Siphoner Full"] = {
346621,
},
["Ravenous Nibble"] = {
346624,
},
["Emptied Soul"] = {
346625,
},
["Enrage Shadehound"] = {
346627,
},
["Punishing Strike"] = {
346629,
354857,
},
["Kyrian Flightpath Knowledge"] = {
346635,
},
["Venthyr Flightpath Knowledge"] = {
346636,
},
["Necrolord Flightpath Knowledge"] = {
346637,
},
["Night Fae Flightpath Knowledge"] = {
346638,
},
["Play RTC: Activate Ember Court"] = {
346640,
},
["Play RTC: Activate Teleport Network"] = {
346646,
346647,
},
["Play RTC: Activate Queen's Conservatory"] = {
346648,
},
["[DNT] Fox Ping"] = {
346650,
},
["Prideful Eruption"] = {
346655,
},
["Stygic Bombardment"] = {
346659,
346662,
346689,
346691,
},
["Crafting: Artisan Tool Belt"] = {
346666,
},
["Crafting: Charm of Discord"] = {
346667,
},
["Crafting: Charm of Focus"] = {
346668,
},
["Crafting: Charm of Quickness"] = {
346669,
},
["Crafting: Empyrean Refreshment"] = {
346670,
},
["Crafting: Gilded Abacus"] = {
346671,
},
["Crafting: Medallion of Service"] = {
346672,
},
["Crafting: Phial of Serenity"] = {
346673,
},
["Crafting: Ring of Warding"] = {
346674,
},
["Crafting: Skystrider Glider"] = {
346675,
},
["Crafting: Spiritforged Aegis"] = {
346676,
},
["Crafting: Steward Mail Pouch"] = {
346677,
},
["Crafting: Vesper of Calling"] = {
346678,
},
["Crafting: Vial of Lichfrost"] = {
346679,
},
["Crafting: Herald's Footpads"] = {
346680,
},
["Soul Spikes"] = {
346681,
346705,
346762,
346775,
346776,
346777,
346778,
},
["Soul Spikes Damage Listener"] = {
346682,
},
["Duelist's Riposte"] = {
346690,
},
["Summon Dutiful Attendant"] = {
346692,
346695,
346696,
},
["Craft Chime"] = {
346699,
},
["Emote Reaction"] = {
346700,
},
["Summon Sinstone"] = {
346702,
},
["Atonement of the Abductor"] = {
346707,
},
["Atonement of the Defiler"] = {
346708,
},
["Atonement of the Betrayer"] = {
346710,
},
["Atonement of the Disgraced"] = {
346711,
},
["Atonement of the Vengeful"] = {
346712,
347284,
347288,
},
["Atonement of the Tyrant"] = {
346713,
},
["Atonement of the Archivists"] = {
346714,
},
["Atonement of the Conspirator"] = {
346715,
},
["Atonement of the Predator"] = {
346716,
},
["Atonement of the Ascended"] = {
346717,
},
["Serenade"] = {
365072,
},
["Praying Area"] = {
346720,
},
["Ping Alexandros"] = {
346721,
},
["Stygian Infection"] = {
1294993,
1295022,
1295080,
1299950,
},
["Garrosh Effects"] = {
346726,
},
["Repair Bell [DNT]"] = {
346729,
346873,
346894,
346896,
346898,
346900,
346902,
346904,
346906,
346908,
},
["Sky Chains"] = {
346733,
},
["Rattling Bite"] = {
346737,
},
["Permanent Feign Death (Dark Blood Pool and Flies, no anim)"] = {
346738,
},
["Bell Duration [DNT]"] = {
346739,
},
["[DNT] Stanikos Aura"] = {
346743,
},
["Debug (DNT)"] = {
346744,
},
["Ambuscade"] = {
346747,
},
["Decaying"] = {
346750,
375942,
376140,
378060,
383173,
383358,
},
["Shade Drool"] = {
346754,
},
["Ve'rayn Summon (DNT)"] = {
346756,
346757,
},
["Ping Ve'rayn (DNT)"] = {
346759,
},
["Gain Conduit Energy [DNT]"] = {
346760,
356732,
},
["Money Punch"] = {
346761,
},
["Sanitizing Cycle"] = {
346766,
366826,
},
["Search Body"] = {
346768,
},
["Grinding Bite"] = {
346770,
},
["Sudden Abduction"] = {
346771,
346773,
346779,
346780,
},
["Give Loot (DNT)"] = {
346774,
},
["Hoarding Research"] = {
346781,
347019,
},
["Sinstone Courier"] = {
346782,
},
["Keys to the Crypts"] = {
346783,
},
["[DNT] Check Achievements"] = {
346787,
},
["Eye of the Jailer: Winged Abductors"] = {
346789,
},
["Sintouched Blade"] = {
346790,
346792,
346793,
346794,
},
["Rending Roar"] = {
346807,
355256,
1307109,
},
["Sinstone Chest Looted [DNT]"] = {
346816,
},
["[DNT] Tormented"] = {
346817,
346855,
},
["Hunting Grounds"] = {
346820,
},
["Maw Dissolve In"] = {
346821,
},
["Quietus Strike"] = {
346822,
},
["Furious Cleave"] = {
346823,
},
["Teleport & Despawn"] = {
346825,
},
["[DNT] Achievement Tracking"] = {
346837,
346838,
346839,
346865,
},
["Talisman of Destined Defiance"] = {
346850,
},
["[DNT] Power Phase: 2"] = {
346851,
},
["[DNT] Power Phase: 3"] = {
346852,
},
["[DNT] Ping Soul"] = {
346858,
},
["Open (DNT)"] = {
346860,
},
["Winged Abduction"] = {
346880,
346881,
},
["Two Left Feet"] = {
346891,
346912,
346932,
},
["Pinned"] = {
346909,
350569,
350665,
362352,
472005,
},
["Ring Bell [DNT]"] = {
346910,
346911,
},
["Endless Whispers"] = {
346914,
},
["Castellan's Fury"] = {
346933,
346934,
346935,
},
["Health Check (DNT)"] = {
346936,
},
["Twisted Pain"] = {
346937,
346939,
},
["Hold Jaw"] = {
346941,
},
["Buttons (DNT)"] = {
346943,
},
["Mail Drop: Unstable Goods"] = {
346946,
},
["Active Portal Controller"] = {
346948,
},
["Crossbow Spawn"] = {
346951,
},
["Purged by Fire"] = {
346957,
346964,
347036,
348359,
348360,
359415,
},
["Nascent Shard"] = {
346958,
},
["Money Order"] = {
346962,
346966,
346967,
},
["Cosmetic (DNT)"] = {
346963,
346965,
},
["[DNT] Summon Vault Defender"] = {
346971,
},
["Chain Letter"] = {
346979,
346981,
346984,
347025,
347071,
},
["Empowered Defense"] = {
346980,
},
["Crushed Armor"] = {
346986,
374642,
},
["[DNT] Glimmerflies"] = {
346988,
},
["High-Tech Relocation"] = {
346994,
},
["[DNT] Bron Eject Launch to Point"] = {
346997,
347259,
},
["On the Lookout"] = {
346998,
},
["Give Conjured Refreshment [DNT]"] = {
347001,
347002,
347003,
347005,
347006,
347007,
347009,
347010,
347011,
347012,
},
["Construct Ability"] = {
347013,
},
["Titanic Deconversion"] = {
347028,
},
["Tighter Stitching"] = {
347024,
},
["[DNT] Wave Tracking Aura"] = {
347026,
358821,
358822,
},
["[DNT] To the Moon"] = {
347027,
},
["Chain Letter V2"] = {
347029,
347030,
347031,
347041,
347114,
347513,
},
["[DNT] Hide North Widget"] = {
347038,
},
["[DNT] Hide South Widget"] = {
347039,
},
["[DNT] Mysteries of Death - Complete"] = {
347040,
},
["Chain Letter Spin"] = {
347043,
},
["[DNT] Jen's Test Trigger"] = {
347056,
},
["[DNT] Cleanup on Abandon"] = {
347061,
},
["[DNT] Mikanikos Vehicle Self Targetted"] = {
347063,
},
["[DNT] Bron Vent VFX"] = {
347067,
},
["Stygian Rune Tap"] = {
347073,
},
["Word of Recall"] = {
347086,
350687,
352763,
352764,
},
["Titanic Crash"] = {
347094,
},
["Stygian Detonation"] = {
347095,
347096,
},
["Security Shield"] = {
347097,
},
["Rockjaw Protector Summon (DNT)"] = {
347098,
},
["Attack the Ossium Horror"] = {
347127,
},
["Husk Break"] = {
347128,
},
["Exposure - Right"] = {
347134,
},
["Exposure - Top"] = {
347135,
},
["Exposure - Left"] = {
347136,
},
["Exposure - Bottom"] = {
347137,
},
["Exposure - Top Right"] = {
347138,
},
["Exposure - Top Left"] = {
347139,
},
["Exposure - Bottom Left"] = {
347140,
},
["Exposure - Bottom Right"] = {
347141,
},
["Misery Conduit"] = {
347147,
347186,
},
["Triple Technique"] = {
347152,
348706,
348707,
352343,
1245751,
1245756,
},
["Hook Swipe"] = {
347151,
348058,
353595,
353596,
},
["Storm Squall"] = {
347156,
347157,
},
["Runesmithing"] = {
347158,
},
["Constructed Roar"] = {
347161,
},
["Winds of the Infinite"] = {
347162,
347382,
347383,
347398,
},
["Kill Credit: Mawrat"] = {
347170,
},
["Heard Covenant Flavor Callout"] = {
347171,
},
["Throw Bastion Bottle"] = {
347172,
},
["Extra Sugary Fish Feast"] = {
347174,
347177,
},
["Caroling"] = {
347183,
1290303,
1331099,
},
["[DNT] Animation Aura"] = {
347187,
347188,
347189,
},
["Festive Gift"] = {
347190,
347192,
},
["Spread Holiday Cheer"] = {
347191,
},
["Elder's Protection"] = {
347195,
},
["Theotar's Endless Roses"] = {
347197,
347198,
},
["Drag Geode (DNT)"] = {
347199,
347200,
},
["Romantic Candles"] = {
347201,
},
["Romantic Lighting"] = {
347202,
},
["Theotar's Alluring Cologne"] = {
347203,
},
["Theotar's Alluring Perfume"] = {
347204,
},
["Wrath of the Jailer"] = {
347208,
1234582,
},
["Fueled by Violence"] = {
347213,
347214,
383103,
383104,
},
["Flankstep"] = {
347225,
351225,
},
["test - ljs"] = {
347229,
},
["Stygian Void"] = {
347246,
347247,
},
["Activate Object - Open"] = {
347252,
369739,
},
["Activate Object - Close"] = {
347253,
369741,
},
["Party Hat [DNT]"] = {
347257,
347258,
},
["Afterimage Cosmetics"] = {
347262,
},
["Quest Launch: BFA (DNT)"] = {
347264,
},
["Exclusion [DNT]"] = {
347267,
},
["Relocator"] = {
347268,
347272,
347275,
347276,
347300,
347301,
347302,
347303,
347309,
347310,
347311,
347312,
347729,
347730,
347731,
347732,
347803,
347804,
347805,
347806,
347821,
347823,
347824,
347825,
347838,
347994,
347996,
348261,
348262,
1245210,
},
["Chains of Eternity"] = {
347269,
347554,
347556,
350280,
354173,
},
["9.0 Oribos - Azeroth Visitors - Thassarian and Koltira - RA"] = {
347270,
},
["Annihilating Smash"] = {
347274,
},
["[DNT] Convo: Withering Presence Aggro"] = {
347278,
},
["[DNT] Convo: Withering Presence Mid-Fight"] = {
347279,
},
["[DNT] Cancel Convo: Icecrown Intro"] = {
347287,
},
["Fugitive Soul"] = {
347290,
},
["Oblivion's Echo"] = {
347291,
352997,
357621,
362568,
},
["Phylactery Death Cosmetic"] = {
347293,
347505,
},
["The Jailer's Gaze"] = {
347369,
347939,
348313,
348314,
352342,
352344,
352346,
353630,
353636,
},
["Dance Area Trigger"] = {
347376,
},
["[DNT] Energy Coloration"] = {
347380,
},
["Limbo"] = {
347384,
},
["Deploy Relocators"] = {
347392,
1245377,
1246898,
},
["Hurl Relocators"] = {
347396,
347397,
347997,
},
["Harrow"] = {
347404,
356310,
356314,
},
["[DNT] Dionae Defeated"] = {
347406,
},
["Dimensional Slide"] = {
347773,
},
["Random Package Visual (Thunderfury)"] = {
347415,
},
["Infinite Rage"] = {
347416,
347417,
},
["Summon Hand Pet (DNT)"] = {
347420,
},
["Deadly Seas"] = {
347422,
347423,
354497,
},
["Relocators"] = {
347426,
358783,
},
["Safe Return to Shore"] = {
347430,
347431,
},
["[DNT] Summon Blocker"] = {
347453,
},
["Generic Deity"] = {
347456,
},
["Eye of the Jailer: No Tier 5"] = {
347459,
},
["Shuri"] = {
1245580,
},
["Unrated PvP Item Level"] = {
347492,
347503,
356141,
356142,
},
["Skeleton Dead"] = {
347502,
},
["Windrunner"] = {
347504,
347602,
347604,
347605,
347606,
347957,
350426,
350737,
351187,
352211,
352303,
356191,
357216,
358847,
358848,
358964,
358975,
358981,
358990,
358993,
359135,
359471,
},
["The Final Pieces - Quest Kill Credit (DNT)"] = {
347506,
},
["Revive Add"] = {
347507,
},
["Extra Fancy Darkmoon Feast"] = {
347508,
347511,
},
["Sniper Volley"] = {
347516,
},
["Random Package Visual (Ardenweald)"] = {
347530,
},
["Random Package Visual (Bastion)"] = {
347531,
},
["Random Package Visual (Maldraxxus)"] = {
347532,
},
["Random Package Visual (Venthyr)"] = {
347533,
},
["Random Package Visual (Gold)"] = {
347534,
},
["Random Package Visual (Weapons)"] = {
347535,
},
["Flight Check"] = {
347540,
347547,
},
["Cancel Fade (DNT)"] = {
347541,
348310,
},
["Boss Death [DNT]"] = {
347542,
},
["Boss Despawn [DNT]"] = {
347543,
},
["End Wave 1 [DNT]"] = {
347544,
},
["End Wave 2 [DNT]"] = {
347545,
},
["Start Wave 1 [DNT]"] = {
347546,
},
["Ranger Shot"] = {
347548,
1236622,
},
["Start Trail [DNT]"] = {
347557,
377816,
},
["Ranger (Bow)"] = {
347560,
},
["Sprigganize"] = {
347565,
347573,
},
["[DNT] Delayed Credit: Calcis Escort"] = {
347574,
},
["[DNT] Credit: Calcis Escort"] = {
347575,
},
["[DNT] Bron Aggro Aura"] = {
347593,
},
["[DNT] Bron Immune CC Aura"] = {
347595,
},
["Carriage Knockdown"] = {
347598,
358841,
},
["Sylvanas"] = {
347608,
348143,
349938,
350903,
350904,
350905,
350906,
350943,
351863,
351890,
351928,
352206,
352845,
353687,
354968,
354970,
355073,
355347,
355348,
355369,
355488,
355490,
355537,
356562,
356848,
356849,
356850,
356902,
357041,
357097,
357098,
357101,
357104,
357105,
357722,
357723,
357724,
357725,
357734,
357758,
357762,
357765,
357766,
357887,
358485,
358550,
358586,
358794,
358806,
358815,
358816,
358817,
358844,
358985,
359062,
359429,
359430,
359431,
366539,
400215,
421832,
},
["[DNT] Mikanikos Aura Transfer"] = {
347612,
},
["Quickblade"] = {
347623,
347744,
347780,
355830,
355831,
355832,
355833,
},
["[DNT] Dummy Do Nothing"] = {
347624,
},
["Energy Blade"] = {
347632,
},
["Energy Star"] = {
347635,
},
["Burning Impact (Audio Only) [DNT]"] = {
347640,
347641,
347642,
347643,
},
["Summon Phalynx"] = {
347644,
},
["Oribos - Portal Between Floors - UP - West"] = {
347651,
},
["Oribos - Portal Between Floors - UP - East"] = {
347659,
},
["Shadow Dagger"] = {
467741,
},
["Hungering Mist"] = {
347679,
347683,
347712,
347715,
347733,
347740,
347747,
347755,
352987,
353058,
354080,
354087,
354093,
356064,
},
["Necrotic Watch"] = {
347674,
},
["Guardian's Vigil"] = {
347680,
},
["[DNT] Maw VFX Test Controller"] = {
347689,
},
["[DNT] Maw VFX Test"] = {
347691,
347692,
347693,
347695,
347697,
347699,
},
["General Draven's Might"] = {
347698,
347700,
},
["Recall Relocators"] = {
347705,
347706,
347708,
347998,
},
["Kill Credit: Security Selected [DNT]"] = {
347707,
},
["Kill Credit: Refreshment Selected [DNT]"] = {
347709,
},
["Kill Credit: Entertainment Selected [DNT]"] = {
347710,
},
["Kill Credit: Decoration Selected [DNT]"] = {
347711,
},
["Letter Opener"] = {
347716,
},
["Fission Core"] = {
347717,
},
["Kassir: +10 Bonus Happiness [DNT]"] = {
347722,
},
["Flock!"] = {
347727,
347728,
347743,
},
["Portal Dissolve Out"] = {
347734,
358807,
},
["Open Package"] = {
347738,
},
["Music (DNT)"] = {
347753,
347890,
347892,
348163,
},
["[DNT] Hit Stalkers"] = {
347770,
},
["Expedited Zone"] = {
347772,
},
["Hand of the Jailer"] = {
347795,
353618,
},
["Barbed Arrow"] = {
347807,
},
["Fireplume Phoenix"] = {
347813,
},
["Mail Shoot"] = {
347814,
347822,
},
["Ashen Catalyst"] = {
347819,
390370,
390371,
},
["Finish Line"] = {
347830,
1285729,
},
["Slowed Time"] = {
347850,
358791,
},
["[DNT] 9.0 Shadowlands - Steward Song Controller - RTPC Aura"] = {
347853,
},
["[DNT] Credit: Cauldron Escort"] = {
347856,
347857,
},
["[DNT] Flash"] = {
347863,
},
["[DNT] Crowd Meter"] = {
347900,
},
["Junk Mail"] = {
347902,
347903,
},
["Runecarver RTC - Breaking Free - Broadcast (DNT)"] = {
347911,
},
["Dummy Package Missile"] = {
347922,
},
["Cosmetic Letter Spit"] = {
347931,
347932,
},
["Smashed Package Throw"] = {
347938,
347942,
},
["Destroy Mail"] = {
347956,
347959,
},
["Rotary Body Armor"] = {
347992,
353422,
365745,
},
["Warlord Lt Safety Aura"] = {
347987,
},
["Ten of Towers"] = {
347988,
347990,
347991,
352787,
354172,
},
["Warlord Charges Door"] = {
347995,
},
["Recently Spoke"] = {
348000,
},
["Ping Random Unique Customer"] = {
348002,
},
["Postage Stamp"] = {
348008,
},
["Ranger (Dagger)"] = {
348010,
},
["Holding Sack"] = {
348015,
},
["Cosmetic Ground Sit/UseStanding Breakable - RZN"] = {
348016,
},
["Irate"] = {
348022,
},
["[DNT] Switch Seats"] = {
348030,
398956,
398957,
},
["Eye Bolt"] = {
348070,
348737,
348981,
351141,
},
["VO Aura"] = {
348057,
},
["Twisted Samophlange"] = {
348059,
},
["Quickened Time"] = {
348062,
348171,
},
["Disembodied Mystic Hands"] = {
348068,
348073,
356919,
},
["Check for Toys & Pets"] = {
348066,
},
["Soul Fracture"] = {
358611,
358613,
358616,
},
["Assailing Lance"] = {
348074,
},
["Network Maintenance [DNT]"] = {
348079,
},
["[DNT] Dummy Spell"] = {
348086,
1236316,
1237358,
1240495,
1240536,
1287361,
1294128,
1294129,
1294247,
},
["Call Earth"] = {
355064,
},
["Anima Tower"] = {
348101,
348104,
348110,
348111,
348112,
},
["Siphoning Anima..."] = {
348103,
},
["Anima Tower A"] = {
348105,
},
["Maw Powers"] = {
348106,
352276,
},
["Anima Tower B"] = {
348113,
},
["Anima Tower C"] = {
348114,
},
["Anima Tower D"] = {
348115,
},
["Purge Maw Powers"] = {
348116,
348120,
},
["Stygian Ejection"] = {
348117,
348118,
},
["Gracious Guest"] = {
348119,
},
["Ride Spell Right"] = {
348126,
353415,
},
["Rearm Right"] = {
348127,
},
["Fully Armed"] = {
348128,
},
["Body Armor Left Cosmetic"] = {
348129,
353423,
365746,
},
["Instructor's Divine Bell"] = {
348138,
},
["[DNT] Leap Of Faith Cooldown Reset"] = {
348142,
},
["Jeremy's Scene With Text"] = {
348144,
},
["Rive"] = {
348145,
353519,
443921,
451378,
1233984,
},
["Banshee Form"] = {
350564,
352690,
353224,
359361,
},
["Channel Ice"] = {
355060,
},
["[DNT] Launch 8.3 Breadcrumb Quest"] = {
348158,
},
["Tempered Time"] = {
348173,
348174,
348695,
},
["Bonus Objective Quest Started (DNT)"] = {
348186,
},
["[DNT] Through the Mirror"] = {
348196,
},
["POI Information 001"] = {
348200,
},
["POI Information 002"] = {
348202,
},
["[DNT] Destination Marker"] = {
348203,
348228,
348229,
348230,
361729,
},
["POI Information 003"] = {
348204,
},
["POI Information 004"] = {
348205,
},
["POI Information 005"] = {
348206,
},
["POI Information 006"] = {
348207,
},
["POI Information 007"] = {
348208,
},
["POI Information 008"] = {
348209,
},
["POI Information 009"] = {
348210,
},
["POI Information 010"] = {
348211,
},
["POI Information 011"] = {
348212,
},
["POI Information 012"] = {
348213,
},
["POI Information 013"] = {
348214,
},
["POI Information 014"] = {
348215,
},
["POI Information 015"] = {
348216,
},
["POI Information 016"] = {
348217,
},
["POI Information 017"] = {
348218,
},
["POI Information 018"] = {
348219,
},
["POI Information 019"] = {
348220,
},
["POI Information 020"] = {
348221,
},
["[DNT] Passenger Protection Aura"] = {
348223,
},
["Conversation (DNT)"] = {
348237,
348238,
348239,
348240,
351988,
372695,
373289,
394756,
1287506,
1287713,
1287918,
1292167,
1292168,
1292176,
1292181,
1292183,
1292186,
},
["Chromie Time Ejection"] = {
348248,
},
["Grid Init"] = {
348253,
},
["On Spikes"] = {
348256,
348257,
},
["Spike Floor Precast Anim"] = {
348258,
},
["Spike Floor Cast Anim"] = {
348259,
},
["Activate Spike Stalkers"] = {
348260,
},
["[DNT] Leap Into Battle"] = {
348269,
},
["Targeted Annihilation"] = {
348273,
348384,
},
["Purge Powers"] = {
348287,
348288,
},
["Maw Power"] = {
348289,
},
["Large Tower"] = {
348291,
},
["Small Tower"] = {
348292,
},
["[DNT] Boundary Fallback"] = {
348294,
},
["[DNT] Boundary Crowd Shove"] = {
348295,
},
["[DNT] Crowd Checker"] = {
348296,
},
["Ranger Strike"] = {
348299,
},
["Spike Traps Ripple"] = {
348301,
},
["[DNT] Bron Threat Transfer"] = {
348306,
},
["[DNT] Drumset EAB"] = {
348308,
},
["Spike Pattern 01: Alternating Checkboard"] = {
348316,
},
["Wakeru"] = {
348326,
348333,
},
["Make it Rain!"] = {
348330,
1214453,
1214454,
1214455,
},
["Rain Override"] = {
348332,
},
["[DNT] Energy Regen"] = {
348336,
},
["Spike Pattern 02: Collapsing Square"] = {
348351,
},
["[DNT] Hide Summons"] = {
348352,
},
["[DNT] Spike Balls Area Trigger"] = {
348354,
},
["Containment Cell Floor"] = {
348358,
},
["Spiked Ball"] = {
348363,
350806,
350872,
},
["Jeremy's Test Path Spell"] = {
348368,
},
["Jeremy's Test Taxi Path Visual Start"] = {
348369,
},
["Jeremy's Test Taxi Path Visual End"] = {
348370,
},
["[DNT] Hit Notes"] = {
348375,
},
["[DNT] Despawn Timer"] = {
348376,
},
["[DNT] Hold Aura"] = {
348377,
},
["Defense Matrix Missiles"] = {
348381,
},
["[DNT] Denathrius Door Collision Safety"] = {
348388,
},
["Spike Bumper"] = {
348390,
},
["Soul Shard Cosmetic"] = {
348395,
362421,
},
["Azerite Aura Removal"] = {
348396,
},
["[DNT] Check Stage Positions"] = {
348397,
359438,
},
["[DNT] Exit Instance"] = {
348404,
348405,
},
["Key of Eyes"] = {
348408,
},
["Legendary Crafting"] = {
348409,
},
["Memory of N'zoth"] = {
348416,
},
["Piercing Wail"] = {
445207,
},
["Copy Image"] = {
348429,
348430,
362419,
362420,
},
["[DNT] Orange Rune Pick Up"] = {
348435,
},
["[DNT] Security Panel Trigger"] = {
348438,
},
["[DNT] Hologram"] = {
348441,
},
["[DNT] Yellow Rune Pick Up"] = {
348452,
},
["[DNT] Green Rune Pick Up"] = {
348453,
},
["[DNT] Blue Rune Pick Up"] = {
348454,
},
["[DNT] Purple Rune Pick Up"] = {
348455,
},
["Flameclasp Trap"] = {
348456,
348460,
348461,
359261,
359487,
},
["Tachyon Jump Left"] = {
348457,
},
["Tachyon Jump Right"] = {
348458,
},
["Soul Mine"] = {
348462,
359110,
359111,
},
["Lingering Cloak of Ve'nari"] = {
348466,
},
["Capture Target Area Trigger"] = {
348469,
},
["Movement Force Periodic"] = {
348470,
348471,
350147,
350148,
350149,
350150,
},
["Vigilant Defender"] = {
348472,
},
["Torment's Grasp"] = {
350151,
},
["Spiked Doom"] = {
348475,
},
["Idle Anim Replacement"] = {
348480,
1240591,
},
["Notched Axe Head"] = {
348482,
},
["Tarnished Medallion"] = {
348483,
348484,
348485,
},
["Powder Keg Tossing"] = {
348499,
348500,
348705,
},
["Powder Keg Toss"] = {
348501,
348502,
},
["Reverberating Hammer"] = {
348508,
348513,
356317,
359035,
},
["[DNT] Green Verification Aura"] = {
348509,
},
["[DNT] Yellow Verification Aura"] = {
348510,
},
["[DNT] Orange Verification Aura"] = {
348514,
},
["[DNT] Blue Verification Aura"] = {
348515,
},
["[DNT] Purple Verification Aura"] = {
348516,
},
["[DNT] Bypass Channel Orange"] = {
348521,
},
["[DNT] Bypass Channel Yellow"] = {
348522,
},
["[DNT] Bypass Channel Green"] = {
348525,
},
["[DNT] Bypass Channel Blue"] = {
348526,
},
["[DNT] Bypass Channel Purple"] = {
348527,
},
["[DNT] Titan Console Display"] = {
348544,
},
["[DNT] Break Free"] = {
348549,
},
["[DNT] Guitar EAB"] = {
348552,
},
["[DNT] Interact with Instrument"] = {
348553,
},
["Override Energy Bar Color (Grey)"] = {
348555,
},
["Throw Drink"] = {
348566,
},
["Jazzy"] = {
348567,
350319,
},
["Soul Smash"] = {
348578,
348579,
},
["Activate Spikes"] = {
348583,
},
["Kill Credit: Soulbind with Dreamweaver"] = {
348589,
},
["Kill Credit: Soulbind with Korayn"] = {
348590,
},
["Spike Pattern Intermediary"] = {
348598,
355110,
355527,
355531,
355532,
359193,
},
["Dwarven Leap"] = {
348601,
},
["Rot Anima"] = {
348743,
},
["[DNT] Bron Driver Record Aura"] = {
348624,
},
["Teleblink"] = {
348625,
},
["Visual (DNT)"] = {
348630,
},
["Siphon Stygia"] = {
348713,
348714,
},
["[DNT] Path of Ascension Scenario Disconnect Protect"] = {
348636,
},
["Crashing Darkness"] = {
348648,
348649,
1246584,
},
["Soul Shard Pickup"] = {
348652,
},
["Jump to Pedestal"] = {
348664,
},
["Intermission Spike Trap On Enter (DEPRECATED)"] = {
348665,
},
["Test Spewl"] = {
348715,
},
["[DNT] Ride Strafe Vehicle"] = {
348719,
349020,
},
["[DNT] Cancel Tribute Tracking Aura"] = {
348720,
},
["Lethal Shot"] = {
348726,
},
["Cosmetic Arm Left"] = {
348728,
},
["Cosmetic Arm Right"] = {
348729,
},
["Cosmetic Arms Both"] = {
348730,
},
["Push Torment Chamber: Thrall"] = {
348732,
},
["Broker Curator MoveForce Reduction [DNT]"] = {
348741,
},
["Cosmetic Spawn Spell"] = {
348781,
359107,
},
["Enter the Phylactery"] = {
348785,
351908,
352190,
354539,
},
["Rage Energy Bar"] = {
348786,
},
["Phylactery"] = {
348787,
348790,
352199,
},
["Cantaric Protolock"] = {
348792,
365840,
366107,
},
["Exit the Phylactery"] = {
348794,
351923,
351924,
352194,
354591,
},
["Darkened Hail"] = {
348798,
},
["Stygian Darkshield"] = {
348805,
},
["Open Window: Tuskarr Foundation [DNT]"] = {
348849,
},
["Choice: Fishing Raft (Tuskarr) [DNT]"] = {
348850,
},
["Choice: Dummy [DNT]"] = {
348851,
},
["Tuskarr Fishing Raft"] = {
348852,
348854,
},
["Summon: Fishing Raft [DNT]"] = {
348853,
},
["Pungent Seal Whey"] = {
348855,
},
["Ancestral Incense"] = {
348857,
},
["Sleep Fishing"] = {
348858,
},
["Fishing Raft (Construction) [DNT]"] = {
348860,
},
["Site: Foundation (Tuskarr) [DNT]"] = {
348861,
},
["Summon: Platform (Tuskarr) [DNT]"] = {
348862,
},
["Summon: Banner (Tuskarr) [DNT]"] = {
348863,
},
["Summon: Spell Focus (Tuskarr) [DNT]"] = {
348864,
},
["Summon: Fish Rack (Tuskarr) [DNT]"] = {
348866,
},
["Necrotic Cohesion"] = {
348873,
348880,
348883,
348886,
348887,
348889,
348890,
},
["Conduits"] = {
348869,
},
["Knockback All Nearby (Construction Site Spawn) [DNT]"] = {
348884,
},
["Extreme Scope Rifle Zoom In"] = {
348893,
},
["Extreme Scope Rifle"] = {
348894,
348914,
348918,
348922,
348937,
348938,
348939,
348941,
348945,
348950,
348956,
348973,
},
["Summon: Fishing Pole (Tuskarr) [DNT]"] = {
348895,
},
["Summon: Small Basket (Tuskarr) [DNT]"] = {
348897,
},
["Summon: Large Basket (Tuskarr) [DNT]"] = {
348898,
},
["Summon: Tacklebox (Tuskarr) [DNT]"] = {
348899,
},
["Fishing Raft (Built) [DNT]"] = {
348901,
},
["Construction Done: Ping [DNT]"] = {
348902,
},
["Desolate Chitin"] = {
348904,
},
["Summon: Fishing Raft (Interact) [DNT]"] = {
348913,
},
["Summon: Tuskarr Fisher [DNT]"] = {
348917,
348920,
},
["Summon: Foreman (Tuskarr) [DNT]"] = {
348924,
},
["Eating Fish"] = {
348925,
},
["Summon: Fish Lamppost (Tuskarr) [DNT]"] = {
348927,
},
["Raft Launch [DNT]"] = {
348932,
},
["Periodic: On Water Check [DNT]"] = {
348934,
},
["Remove: 2 Infused Rubies [DNT]"] = {
348935,
},
["Extreme Scope Rifle Zoom Out"] = {
348936,
348946,
},
["Extreme Scope Rifle (Visual Effect)"] = {
348954,
},
["Intro Phase 1 Conversation"] = {
348960,
},
["Chainshard Grenade"] = {
348963,
},
["Felspinner Nest"] = {
348964,
},
["Chainshard Explosion"] = {
348965,
348966,
348967,
348968,
},
["Foreboding Fog"] = {
348971,
},
["Teleport to Halls of Atonement -> SOUTH"] = {
348975,
},
["Teleport to Halls of Atonement -> NORTH"] = {
348976,
},
["Warmonger Shackles"] = {
348985,
},
["Warmonger Shackle"] = {
348986,
348987,
348988,
348989,
348990,
350485,
350778,
350927,
351133,
352769,
353197,
353198,
358842,
},
["Confirm [DNT]"] = {
348991,
348993,
348994,
348995,
348996,
348997,
348998,
348999,
349000,
349001,
},
["Confirmation Check [DNT]"] = {
359566,
},
["[DNT] Energy Timer"] = {
349004,
},
["Bid"] = {
349015,
},
["[DNT] Vehicle Check"] = {
349016,
349018,
},
["Bid Button"] = {
349017,
},
["Cancel Bid Button"] = {
349019,
},
["Summon: Choice Interact (Tuskarr) [DNT]"] = {
349023,
},
["Summon: Construction Interact (Tuskarr) [DNT]"] = {
349024,
},
["Summon: Vignette (Fishing Raft) [DNT]"] = {
349025,
},
["Guitar Riff"] = {
349026,
},
["Titanic Death Gaze"] = {
349030,
349031,
349035,
352811,
352812,
352814,
352826,
},
["Objective: Collect Wood [DNT]"] = {
349032,
},
["Objective: Collect Rope [DNT]"] = {
349033,
},
["Objective: Collect Fishing Gear [DNT]"] = {
349034,
},
["Summon: Wood Pile (Tuskarr) [DNT]"] = {
349036,
},
["Summon: Rope (Tuskarr) [DNT]"] = {
349037,
},
["Summon: Fishing Gear (Tuskarr) [DNT]"] = {
349038,
},
["Check: Wood Pile (Tuskarr) [DNT]"] = {
349040,
},
["Check: Rope (Tuskarr) [DNT]"] = {
349041,
},
["Check: Fishing Gear (Tuskarr) [DNT]"] = {
349042,
},
["Free Conduit Energy [DNT]"] = {
349043,
},
["Construction Site Hauler"] = {
349044,
},
["Controller: Gathering [DNT]"] = {
349045,
},
["Icy Floor"] = {
1236214,
},
["[DNT] Listened to Briefing"] = {
349052,
},
["Summon Mechanical Dragon"] = {
349062,
349078,
},
["[DNT] Portal Opened"] = {
349075,
},
["Portal to Tranquillien"] = {
349076,
},
["Nullifier Grenade"] = {
349087,
},
["Energy Cage"] = {
349091,
357150,
357832,
},
["Darkmoon Dance Competition - Play Scene - Normal Difficulty"] = {
349094,
},
["Summon: Lord Renard[DNT]"] = {
349097,
},
["Echo of the Shadowlands"] = {
349102,
},
["Chicken Dance"] = {
349103,
349633,
},
["Power Spin"] = {
349104,
349635,
},
["Fist Pump"] = {
349105,
349636,
},
["Dapper Human Disguise"] = {
349107,
365767,
},
["Wimp Out"] = {
349108,
},
["Gather: Check Materials [DNT]"] = {
349112,
},
["Teleport!"] = {
349116,
366105,
},
["Gather: Turn In Materials [DNT]"] = {
349126,
},
["Mechanical Dragon Descend"] = {
349128,
349227,
349491,
},
["Mechanical Dragon Climb"] = {
349129,
349224,
349489,
},
["Radiant Bolt"] = {
349141,
},
["Carrying Rope"] = {
349144,
},
["Carrying Fishing Gear"] = {
349148,
},
["Lord Renard's Entourage"] = {
349151,
349252,
},
["Summon: Lord Renard [DNT]"] = {
349153,
},
["Mechanical Dragon"] = {
349155,
},
["Mechanical Dragon - Climb Trigger"] = {
349165,
},
["Mechanical Dragon - Volume1 - Main"] = {
349173,
},
["Mechanical Dragon - Path X-2"] = {
349174,
},
["Mechanical Dragon - Upper to Mid Via Offramp"] = {
349175,
},
["Sanguine Blessing"] = {
349176,
},
["[DNT] Southeast Arrival"] = {
349182,
},
["[DNT] Southwest Arrival"] = {
349183,
},
["[DNT] North Arrival"] = {
349188,
},
["Remove Disguise Allowed [DNT]"] = {
349245,
},
["Cancel All Auras [DNT]"] = {
349251,
},
["Disguise and Summon (dnt)"] = {
349254,
},
["Mechanical Dragon - Volume2"] = {
349255,
},
["Summon: Lady Renata [DNT]"] = {
349256,
},
["Mechanical Dragon - Path 2-3"] = {
349257,
},
["Phase 2 Intro Conversation"] = {
349268,
},
["Throw Ranseur"] = {
349270,
},
["Ranseur Ready"] = {
349271,
},
["Ready Ranseur"] = {
349273,
},
["Phase 2 Robot Activation Conversation"] = {
349280,
},
["Construction Done: Remove Auras [DNT]"] = {
349281,
},
["Whistlewind Monitor [DNT]"] = {
349282,
349348,
},
["Whistlewind Hook [DNT]"] = {
349291,
349303,
349329,
},
["Summon Amalgam of Wrath"] = {
349294,
},
["Whistlewind Hook"] = {
349378,
349430,
349462,
},
["Visuals: Carrying Rope [DNT]"] = {
349304,
},
["Visuals: Carrying Wood [DNT]"] = {
349312,
},
["Visuals: Carrying Fishing Gear [DNT]"] = {
349314,
},
["Windcurrent Hook"] = {
349315,
},
["Moustache-I-Fy!"] = {
349322,
349323,
349369,
349371,
349525,
349526,
366478,
366515,
366527,
},
["Edge of Annihilation Weapon Cosmetic"] = {
349333,
},
["Objective: Kill Attackers [DNT]"] = {
349334,
},
["Objective: Kill Boss [DNT]"] = {
349335,
},
["Controller: Defend [DNT]"] = {
349336,
},
["Construction Site Guard"] = {
349338,
},
["Ring of Determination"] = {
349342,
349343,
},
["[DNT] Ring of Determination - Down"] = {
349349,
},
["[DNT] Ring of Determination - Up"] = {
349350,
},
["Mustache-I-Fy!"] = {
349352,
349353,
349524,
},
["[DNT] Entered Ring"] = {
349357,
},
["Travel"] = {
349367,
349426,
},
["Bell Boost"] = {
349396,
349453,
},
["Corruption Transformation"] = {
349405,
},
["Domination Chains"] = {
349451,
},
["Check: Wave Attackers (Tuskarr) [DNT]"] = {
349421,
},
["Summon: Murloc (Melee) [DNT]"] = {
349423,
},
["Summon: Murloc (Caster) [DNT]"] = {
349424,
},
["Check: Boss (Tuskarr) [DNT]"] = {
349427,
},
["Summon: Murloc King [DNT]"] = {
349433,
},
["[DNT] Race Won"] = {
349442,
368176,
},
["Cancel Alleria Moustache override [DNT]"] = {
349454,
},
["Cancel Bird Moustache Override [DNT]"] = {
349455,
},
["[DNT] Race Started"] = {
349460,
},
["Summon Salandria"] = {
349465,
},
["Training Salandria"] = {
349466,
},
["Ping Vandellor"] = {
349468,
},
["Ping Salandria"] = {
349476,
},
["Sinister Ring"] = {
349477,
349481,
},
["Gluttonous Feast"] = {
349496,
349629,
},
["Wind Bullet"] = {
349503,
},
["Credit: Valley of Heroes 01 [dnt]"] = {
349509,
},
["Credit: Valley of Heroes 00 [dnt]"] = {
349511,
},
["Credit: Valley of Heroes 02 [dnt]"] = {
349513,
},
["Credit: Valley of Heroes 03 [dnt]"] = {
349514,
},
["Objective: Stomp Pests [DNT]"] = {
349516,
},
["Construction Site Exterminator"] = {
349517,
},
["Controller: Stomp [DNT]"] = {
349518,
},
["Check: Pests (Tuskarr) [DNT]"] = {
349519,
},
["Summon: Rat [DNT]"] = {
349520,
},
["Summon: Snail [DNT]"] = {
349521,
},
["Pest Stomp"] = {
349527,
349528,
},
["Cancel turalyon Moustache override [DNT]"] = {
349529,
},
["Pest Boot"] = {
349530,
349531,
},
["Site: Foundation (Gnoll Monster) [DNT]"] = {
349541,
},
["Choice: Cages (Gnoll Monster) [DNT]"] = {
349543,
},
["Cages (Construction) [DNT]"] = {
349545,
},
["Cages (Built) [DNT]"] = {
349546,
},
["Summon:  Platform (Gnoll) [DNT]"] = {
349548,
},
["[DNT] Brew 1"] = {
349549,
},
["[DNT] Ranseur Discussion"] = {
349550,
},
["Hold Scanner"] = {
349552,
},
["[DNT] Brew 2"] = {
349554,
},
["[DNT] Brew 3"] = {
349555,
},
["Mechanical Dragon Boosters"] = {
349557,
349668,
},
["[DNT] Brew 4"] = {
349558,
},
["[DNT] Brew 5"] = {
349559,
},
["Aegis of Protection"] = {
349562,
372298,
403654,
},
["Mount Charger"] = {
349567,
},
["Mechanical Dragon - Upper to Mid - Dive"] = {
349583,
},
["Mechanical Dragon - Upper To Mid - Dive"] = {
349592,
},
["Mechanical Dragon - Path 1-1b Cut Right"] = {
349596,
},
["Mechanical Dragon - Volume1 - Cut Right"] = {
349608,
},
["[DNT] Push Engraver"] = {
349611,
},
["Credit: General Hammond [dnt]"] = {
349622,
},
["Winthorpe Whistlewind"] = {
349631,
349649,
},
["Gluttonous Consumption"] = {
349637,
},
["Grip of Hunger"] = {
349653,
349658,
},
["Mechanical Dragon Azerite Blast"] = {
349665,
349673,
349732,
349742,
349758,
},
["[DNT] Final Strike"] = {
349670,
},
["[DNT] Ping Thurgaden"] = {
349676,
},
["Summon: Gnoll Foreman [DNT]"] = {
349749,
},
["Summon: Construction Table (Gnoll Monster) [DNT]"] = {
349751,
},
["Summon: Cage (Gnoll) [DNT]"] = {
349752,
},
["Summon: Banner (Gnoll) [DNT]"] = {
349756,
},
["Summon: Barrel (Gnoll) [DNT]"] = {
349763,
},
["Summon: Crate (Gnoll) [DNT]"] = {
349764,
},
["Summon: Bag (Gnoll) [DNT]"] = {
349765,
},
["Summon: Awning (Gnoll) [DNT]"] = {
349766,
},
["Objective: Workers [DNT]"] = {
349768,
},
["Controller: Workers (Monster) [DNT]"] = {
349769,
},
["Check: Gnoll Worker (Monster) [DNT]"] = {
349770,
},
["Sax Solo"] = {
349771,
},
["[DNT] Vocal EAB"] = {
349772,
},
["[DNT] Trumpet EAB"] = {
349788,
},
["Trumpet Slide"] = {
349789,
},
["Appraisal Report"] = {
349793,
},
["Grand Consumption"] = {
349797,
349798,
349800,
349803,
349808,
},
["[DNT] Spawn Dissolve + Bats"] = {
349809,
},
["Test Item Creation"] = {
349812,
},
["Centurion Part"] = {
349820,
349828,
349833,
},
["Construct Part"] = {
349821,
349822,
349825,
349829,
349830,
349831,
349832,
349834,
349835,
349837,
349838,
353764,
},
["[DNT] Note spawning"] = {
349827,
},
["Boost 2.0 [Hunter] - Grant Generic Hunter Pet"] = {
349836,
},
["Energy Barrier Matrix"] = {
349839,
349841,
349913,
349930,
},
["Foreman Killed: Ping [DNT]"] = {
349842,
},
["Necrotic Charge"] = {
349845,
},
["Control Overcharged Centurian"] = {
349846,
},
["Summon Overcharged Centurion"] = {
349847,
349849,
},
["Summoned Necrotic Bulwark - Abandon Vehicle"] = {
349848,
},
["Summon Necrotic Bulwark U.I"] = {
349851,
},
["Anima Blossom"] = {
349852,
},
["Purestep Ascension"] = {
349853,
},
["Cowl of Influence"] = {
349859,
},
["Stygia Delirium"] = {
349864,
},
["Maintain Souls"] = {
349870,
349871,
},
["Stygia Dowser"] = {
349872,
},
["[DNT] Rampart Loc 1"] = {
349875,
},
["[DNT] Rampart Loc 2"] = {
349876,
},
["Pain Cone A"] = {
349879,
},
["Pain Cone B"] = {
349880,
},
["Pain Cone C"] = {
349881,
},
["Pain Cone D"] = {
349882,
},
["[DNT] Rampart Loc 3"] = {
349883,
},
["Pain Cone Picker"] = {
349888,
},
["[DNT] No Parry"] = {
349892,
},
["[DNT] Client A - Perdition Hold"] = {
349894,
349903,
},
["[DNT] Client B - Perdition Hold"] = {
349896,
349904,
},
["[DNT] Client C - Perdition Hold"] = {
349899,
349905,
},
["[DNT] Client D - Perdition Hold"] = {
349901,
},
["Runic Displacement"] = {
349906,
},
["Orb of Torment"] = {
349908,
349909,
350676,
},
["Keeper's Chain"] = {
349910,
349920,
},
["[DNT] Uther Vehicle"] = {
349914,
},
["Weathered Runestone"] = {
349916,
349917,
351074,
},
["Summon Assassins"] = {
349922,
},
["Test Sound - Broker Music Short Activate B [DNT]"] = {
349925,
},
["Test Sound - Broker Music Hero Aura [DNT]"] = {
349926,
},
["Stygia Dampening"] = {
349931,
350884,
},
["Flagellation Protocol"] = {
349934,
349940,
349942,
},
["Play IGC: Bastion"] = {
349936,
349937,
349946,
},
["Thorium Hairpin"] = {
349944,
349996,
},
["Cancel Aura - Bastion"] = {
349945,
},
["[DNT] Battle of Ardenweald Completed"] = {
349947,
},
["[DNT] Summon Shackler"] = {
349957,
349958,
349959,
349963,
349964,
},
["Zerekriss Shot"] = {
349975,
349990,
350014,
350130,
357186,
},
["Dragging Chains"] = {
349978,
355180,
356009,
358760,
},
["Tormented Eruptions"] = {
349985,
352933,
},
["Venting Protocol"] = {
349987,
},
["Modifier 1"] = {
349991,
},
["Modifier 2"] = {
349992,
},
["Modifier 3"] = {
349993,
},
["Enemy Modifier 1"] = {
349994,
},
["Enemy Modifier 2"] = {
349995,
},
["Dense Mist"] = {
349998,
},
["Ice Bolt"] = {
430007,
},
["Glory of Skyhold"] = {
350005,
},
["Pulled Down"] = {
350006,
350009,
},
["Gargolmar's Shattered Hand"] = {
350007,
},
["Agatha's Eternal Blade"] = {
350012,
350016,
350017,
350018,
350024,
350027,
350031,
350032,
350700,
355551,
},
["[DNT] Attendant Work"] = {
350029,
},
["Fractured Soul"] = {
353069,
354002,
},
["Arthura's Crushing Gaze"] = {
350036,
350038,
350039,
355670,
},
["Exposed Anima Core"] = {
350037,
},
["Queue for Halls of Containment"] = {
350042,
},
["Queue for Crimson Descent"] = {
350043,
},
["Queue for Heart of Corruption"] = {
350044,
},
["Queue for Defense of Dazar'alor"] = {
350046,
},
["Queue for Death's Bargain"] = {
350047,
},
["Queue for Victory or Death"] = {
350048,
},
["Queue for Siege of Dazar'alor"] = {
350049,
},
["Queue for Empire's Fall"] = {
350050,
},
["Queue for Might of the Alliance"] = {
350051,
},
["Queue for Crucible of Storms"] = {
350052,
},
["Queue for the Grand Reception"] = {
350053,
},
["Queue for Depths of the Devoted"] = {
350054,
},
["Queue for the Circle of Stars"] = {
350055,
},
["Queue for Vision of Destiny"] = {
350056,
},
["Queue for Halls of Devotion"] = {
350057,
},
["Queue for Gift of Flesh"] = {
350058,
},
["Queue for the Waking Dream"] = {
350059,
},
["Ancient Rubble"] = {
350060,
350061,
350063,
},
["Blade of the Tideskorn"] = {
350065,
},
["Aradne's Falling Strike"] = {
350078,
350081,
350083,
350084,
350085,
350087,
350093,
350674,
355715,
355717,
355722,
355726,
355727,
355728,
},
["Whirling Annihilation"] = {
350086,
350090,
},
["[DNT] Battle Ring"] = {
350092,
467650,
1236925,
1236929,
},
["[DNT] Battle Ring Attacker Ping"] = {
350094,
1236931,
},
["Burst of Agony"] = {
350096,
350691,
},
["Chains of Damnation"] = {
350101,
350102,
},
["Brynja's Mournful Dirge"] = {
350104,
350107,
350111,
},
["Agent of"] = {
350105,
},
["Sorrowful Locus"] = {
350112,
},
["[NYI] Hot Streak"] = {
350115,
},
["Necro Dissolve In"] = {
350114,
1296477,
1312046,
},
["Maw Rat Slayer"] = {
350590,
},
["Soul of an Archon"] = {
350117,
},
["Precognition"] = {
350124,
350135,
},
["Phantastic"] = {
350127,
},
["Phantastic Power"] = {
350128,
},
["Dark Technique"] = {
350129,
},
["Voidwraith Signet"] = {
350140,
},
["Voidwraith"] = {
350141,
350142,
358930,
451234,
451235,
455316,
},
["Defend the Point"] = {
350153,
362482,
},
["Annhylde's Bright Aegis"] = {
350154,
350155,
350157,
350158,
355592,
355594,
},
["Defend Location"] = {
350156,
350194,
},
["Summon The Prince's Carriage"] = {
350160,
},
["The Prince's Carriage"] = {
350161,
353343,
353352,
353359,
},
["Fated Conjunction"] = {
353043,
},
["Torghast XP Display [DNT]"] = {
350170,
},
["Stolen Phantasma"] = {
350177,
350257,
},
["Daschla's Mighty Impact"] = {
350179,
350183,
},
["Return Phantasma"] = {
350182,
359341,
},
["Entering Memory"] = {
350186,
350187,
350192,
},
["Unstable Phantasma"] = {
350188,
},
["Torment Energy Bar"] = {
350189,
},
["Summon: Phantasma Thief"] = {
350190,
350420,
},
["Unending Strike"] = {
350202,
350205,
},
["Personal Arrow"] = {
350203,
},
["Repeating Slash"] = {
350206,
358644,
},
["Spiteful Fixation"] = {
350209,
},
["Pain Cone Previs"] = {
350210,
350214,
350215,
350216,
},
["Pain Cone Pre Vis Missile"] = {
350211,
},
["Rune Binding"] = {
350212,
350213,
},
["Merciful"] = {
350218,
350230,
352819,
353284,
354498,
},
["Phase 2 Trigger"] = {
350221,
350222,
},
["Ch 3 Notes (DNT)"] = {
350224,
},
["Phase 3 Trigger"] = {
350225,
350226,
},
["Zone Missile Into Sky"] = {
350227,
421646,
421661,
},
["Toggle 20% Pass Notes (DNT)"] = {
350235,
350236,
},
["Echo of Pain Cone Previs"] = {
350244,
350245,
350246,
},
["Depleted Tesla Coil"] = {
350248,
},
["Rune Remover"] = {
350250,
350251,
350253,
350256,
350258,
350259,
350589,
350593,
350594,
},
["Pure Elemental Core"] = {
350252,
},
["I Win"] = {
350254,
},
["Ritual of the Drowned"] = {
350261,
},
["Cancel Stacks"] = {
350264,
350265,
},
["Incanter's Ward"] = {
350267,
},
["Mawsworn Transformation"] = {
350268,
},
["Feral Shadehound"] = {
350275,
},
["Armored Husk"] = {
350276,
},
["Helsworn Conversion"] = {
350279,
},
["Permanent RSVP"] = {
350282,
},
["[DNT] Attendant Hand Orb"] = {
350285,
},
["Necrotic Leap"] = {
350310,
},
["[DNT] Rampart Loc 4"] = {
350340,
},
["Cancel Vehicle Aura"] = {
350344,
355233,
355235,
1224709,
},
["Wings of Rage"] = {
350374,
352757,
},
["[DNT] Rampart Loc 5"] = {
350376,
},
["Sorrowful Procession"] = {
350390,
},
["Shielded from Sight"] = {
350395,
},
["Stygia Crafting"] = {
350398,
},
["Stygia Bar"] = {
350399,
},
["Translated"] = {
350405,
350406,
},
["Play RTC"] = {
350410,
351659,
351660,
352824,
353843,
359651,
359732,
361291,
361718,
362530,
363699,
364774,
364959,
},
["Hellscream"] = {
350411,
351946,
357776,
},
["Energy Check"] = {
350412,
364918,
},
["[DNT] Eye Ping"] = {
350414,
},
["Warmonger's Shackles"] = {
350415,
},
["The Abyssal Ride: Abyssal Seahorse Guardian Aura"] = {
350416,
},
["Anvil Phase"] = {
350418,
},
["Ruinblade"] = {
350422,
350448,
},
["Summon Maw Rats"] = {
350431,
},
["Theotar's Egg Hunt"] = {
350429,
},
["Egg 1: Quest Complete [DNT]"] = {
350435,
},
["Find Huln Credit [DNT]"] = {
350436,
},
["Severed Connection"] = {
350438,
350538,
1287587,
1292858,
},
["Egg 2: Quest Complete [DNT]"] = {
350439,
},
["Linked"] = {
350440,
},
["Egg 3: Quest Complete [DNT]"] = {
350442,
},
["Egg 4: Quest Complete [DNT]"] = {
350443,
},
["Cancel 350445"] = {
350446,
},
["Egg-xcellent Diplomacy"] = {
350451,
},
["Piercing Lens"] = {
350453,
350803,
},
["[DNT] Soul Shader"] = {
350460,
},
["Empower Transformation"] = {
350463,
352611,
357008,
},
["Call of the Val'kyr"] = {
350467,
350744,
351288,
351301,
351304,
355597,
355713,
},
["End Ritual [DNT]"] = {
350471,
},
["Moratorium"] = {
350473,
350481,
},
["[DNT] Hopper Ping"] = {
350474,
},
["[DNT] Blocker Aura"] = {
350476,
464636,
},
["Proximity"] = {
350478,
350526,
350533,
},
["Archivist's Vector"] = {
350479,
},
["Maw Channeling"] = {
350480,
350696,
},
["[DNT] Ride Drum Vehicle"] = {
350484,
},
["Claim Score"] = {
350487,
},
["Threat Neutralization"] = {
356092,
356098,
356101,
},
["[DNT] Relic Detector"] = {
350500,
},
["Speak with Khaliiq Credi [DNT]"] = {
350501,
},
["Necrotic Assault"] = {
350508,
350509,
350510,
},
["[DNT] Empower Soul"] = {
350512,
},
["Unrelenting Torment"] = {
350518,
},
["Dreadlord Infiltrator"] = {
350521,
350527,
350531,
351511,
352431,
352432,
352433,
352447,
359943,
364876,
},
["[DNT] Push Horn"] = {
350522,
},
["Return to the Front"] = {
350535,
},
["Fragments of Destiny"] = {
350550,
356758,
356767,
},
["[DNT] Anim State: Hold"] = {
350543,
},
["Man the Necropolis"] = {
350547,
},
["Banshee Kill"] = {
350552,
},
["Call of Eternity"] = {
351213,
353041,
353430,
357116,
357736,
},
["Cosmetic - Sleep (Zzz only) - Small Zs [Break on Movement/Combat]"] = {
350558,
},
["[DNT] Phicks Test Spell"] = {
350565,
},
["[DNT] Conversation Cancel"] = {
350566,
},
["Immaterial Summon"] = {
350571,
},
["Needs Grooming"] = {
350573,
},
["Hold Water Bucket"] = {
350574,
},
["Bone Borrower"] = {
350575,
350576,
350577,
},
["Banshee Leap"] = {
350581,
},
["Kleia's Shield"] = {
350582,
},
["[DNT] Soul Mirror"] = {
350584,
},
["[DNT] Wooden Explosion"] = {
350585,
},
["Eyes of Zerekriss"] = {
350587,
},
["Quest Complete: Daily"] = {
350595,
359319,
},
["Summon: Flayedwing"] = {
350599,
350600,
},
["Speak with Vashj Credit [DNT]"] = {
350601,
},
["Ping Flayedwing"] = {
350602,
},
["Burning Gibbet"] = {
350603,
},
["Hopeless Lethargy"] = {
350604,
},
["Might of the Frostwolves"] = {
350607,
},
["Reveal Dreadlord!"] = {
350609,
},
["Ping to Start RP [dnt]"] = {
350611,
},
["Cancel Summon: Flayedwing"] = {
350612,
},
["Call Mawsworn"] = {
350615,
},
["Immortally Wounded"] = {
350616,
},
["Summon Painphantom B"] = {
350622,
},
["Summon Painphantom C"] = {
350623,
},
["Summon Painphantom D"] = {
350624,
},
["Theotar - Holidays [DNT]"] = {
350628,
},
["Feeling Hoppy"] = {
350630,
},
["Choice: Parasol [DNT]"] = {
350633,
},
["Theotar's Inspirational Tea"] = {
350634,
},
["Choice: Why [DNT]"] = {
350635,
},
["Dredger Juggle Torch [DNT]"] = {
350638,
},
["Reverse Ride Danica (DNT)"] = {
350643,
},
["[DNT] Spawn Visuals"] = {
350645,
368952,
369167,
369253,
1219472,
},
["Brand of Torment"] = {
353746,
354293,
},
["Defiance"] = {
351773,
},
["[DNT] Instrument Rack Visuals"] = {
350651,
},
["Trumpeter"] = {
350655,
},
["Saxophonist"] = {
350656,
},
["Painphantom Energy Bar"] = {
350659,
},
["Restocking Responsibilities"] = {
350667,
},
["Aura of Spite"] = {
350671,
354439,
354440,
354441,
},
["Painphantom 100 Energy Check"] = {
350673,
},
["Spawn Visual Spell"] = {
350677,
},
["Dreadlord Hunting Party"] = {
350683,
},
["Summon Kael'thas"] = {
350684,
},
["Edible Soul"] = {
350685,
350686,
350688,
350697,
350699,
},
["Stygia Residue"] = {
350690,
},
["Summon Baroness Vashj"] = {
350693,
},
["[DNT] Kill Credit: Ceremony"] = {
350695,
},
["[DNT] Eye Bite Override"] = {
350698,
},
["Archiving"] = {
350704,
350705,
},
["Fugue State"] = {
350706,
350770,
350948,
351958,
},
["[DNT] Credit: Rare Relic Analyzed"] = {
350707,
},
["Begin Archivist Stage 2 Quests"] = {
350709,
},
["Diplomatic Envoy"] = {
350714,
},
["Slimy Ride"] = {
350716,
},
["Kevin"] = {
350719,
351050,
},
["Theotar's Flame Herald"] = {
350722,
},
["Rising Bile"] = {
350723,
350724,
},
["Riding the Slime"] = {
350725,
350728,
},
["Cancel Arua"] = {
350727,
},
["[DNT] Ready Spotlight"] = {
350729,
352137,
},
["[DNT] Start Note Sequence"] = {
350730,
358024,
},
["Horn Improvisation"] = {
350731,
359291,
},
["Elimination Pattern"] = {
350735,
},
["Maw Power (Start at 45)  [DNT]"] = {
350739,
},
["Maw Power (Start at 00)  [DNT]"] = {
350740,
},
["Maw Power (Start at 80)  [DNT]"] = {
350741,
},
["Energize (Fills in 45s) [DNT]"] = {
350742,
},
["Energize (Fills in 70s/50s for N and LFR) [DNT]"] = {
350743,
},
["Skyja's Advance"] = {
350745,
},
["Projectile Slime"] = {
350749,
350750,
357013,
},
["Attendant Wounded Visual (DNT)"] = {
350757,
350955,
350956,
351154,
},
["Annihilating Glare"] = {
350764,
351189,
351413,
351421,
},
["Strength of the Damned"] = {
350765,
},
["[DNT] Kill Credit: Kill Objective"] = {
350767,
350895,
354452,
},
["[DNT] Teleport to Bastion"] = {
350768,
354423,
354454,
357688,
},
["Drain Val'kyr"] = {
350771,
},
["Send Event: Draka Leaves Loc 1 [DNT]"] = {
350774,
351046,
},
["Thrown Out!"] = {
350775,
},
["[DNT] Instrument Sheath Visuals"] = {
350776,
},
["[DNT] Vehicle Invis - Hide Driver"] = {
350784,
},
["[DNT] Summon"] = {
350789,
350791,
350792,
350793,
350794,
350795,
368517,
368772,
368780,
368782,
368784,
368786,
368872,
368878,
368879,
368880,
369087,
369115,
369120,
369121,
369171,
375098,
375482,
399781,
399794,
399795,
399796,
399981,
406544,
407080,
408765,
408766,
411063,
417262,
418772,
419191,
419513,
421587,
425826,
425973,
426005,
431529,
434229,
435649,
435716,
436013,
436025,
437179,
437211,
437213,
437217,
441726,
444447,
456794,
456796,
459660,
463041,
1221333,
1225510,
1227138,
1227139,
1231785,
1250160,
1250410,
1267130,
1268712,
1279053,
1279386,
1279391,
1279393,
1281343,
1281367,
1281369,
1281430,
1287203,
1287218,
1297430,
1297434,
1297436,
1298356,
1298358,
1301828,
},
["[DNT] Vocal Area Trigger Visual"] = {
350790,
},
["Unleashed Tyranny"] = {
358843,
},
["Final Hour"] = {
350805,
350811,
350838,
350841,
350843,
},
["Bonus Loot: Obscuring Essence"] = {
350818,
},
["Waygate Scene (DNT)"] = {
350821,
},
["Animatic Barrier"] = {
350824,
350825,
},
["Deathlink"] = {
350828,
351143,
354772,
},
["Disembodied Soul"] = {
350829,
354015,
354042,
},
["Start Stitching [DNT]"] = {
350833,
},
["Stitching [DNT]"] = {
350834,
350863,
350864,
350887,
350888,
357838,
},
["Echoes of Pain"] = {
350835,
357733,
},
["Decrement Aura Stack [DNT]"] = {
350836,
},
["[DNT] Death Plane"] = {
350840,
362386,
366746,
385600,
427195,
427196,
429985,
465059,
1234589,
1325797,
1325803,
},
["[DNT] Kill Credit: Champion Chosen"] = {
350845,
},
["Desolation Beam"] = {
350846,
358610,
},
["Summon Winslow Swan"] = {
350848,
350879,
},
["Summon Flytrap"] = {
350849,
350883,
},
["Summon Boil Master Yetch"] = {
350850,
350881,
},
["Summon Kearnen the Blade"] = {
350852,
},
["Summon Cutter Fin"] = {
350853,
350886,
},
["Hyperlight Jolt"] = {
350854,
350856,
350860,
351493,
356499,
},
["Speed Run"] = {
350855,
},
["Summon Kearnen The Blade"] = {
350859,
},
["9.1 Maw Assault - Maldraxxus - Clean up Champion Quests (MDE)"] = {
350861,
},
["Challenge Slayer"] = {
350871,
350873,
},
["[DNT] Sound Loop Intro"] = {
350878,
},
["Minion Slayer"] = {
350880,
350882,
},
["Primus Dissolve In"] = {
350890,
},
["[DNT] Conversation Timing Aura"] = {
350891,
},
["Hunting with Khaliiq"] = {
350896,
350897,
},
["Animation"] = {
350898,
387730,
1303334,
},
["Drain Enchantment"] = {
350900,
},
["Boil Blast"] = {
350907,
},
["[DNT] Ghost Timing Aura"] = {
350908,
},
["Soul Balm"] = {
350909,
350911,
356775,
356776,
},
["Steal Instrument"] = {
350915,
},
["Security Slam"] = {
350916,
359028,
},
["[DNT] Shield Visuals"] = {
350917,
},
["Death's Champion"] = {
350918,
350930,
},
["Crowd Control"] = {
350919,
},
["Progenitor Relic"] = {
350920,
354492,
},
["Menacing Shout"] = {
350922,
},
["Thief Spawn Effects"] = {
350925,
},
["Siphon Phantasma"] = {
350928,
},
["Phantasmic Ward"] = {
350931,
},
["Maw Gateway"] = {
350933,
354738,
355107,
470258,
472564,
472940,
},
["Spawn Effect"] = {
350934,
},
["Mnemonic Equipment"] = {
351698,
351699,
351700,
},
["Ve'nari Summon (DNT)"] = {
350937,
350938,
},
["Sitting and Chugging"] = {
350939,
},
["Close Gateway"] = {
350941,
},
["Ve'nari Stealth Gauntlet (DNT)"] = {
350942,
},
["Chugging"] = {
350947,
},
["Korthia Scene (DNT)"] = {
350949,
},
["Ping Ve'nari (DNT)"] = {
350950,
},
["Eye of the Jailer Scene (DNT)"] = {
350953,
},
["Find Clue Credit [DNT]"] = {
350954,
},
["Ve'nari Check for Player Distance (DNT)"] = {
350957,
},
["Saved"] = {
350963,
},
["Spike Pattern 03: Four Quadrants"] = {
350965,
},
["Spike Pattern 04: Cross and Inverse"] = {
350966,
},
["Dirge of Dread"] = {
351043,
},
["Sound of Pain"] = {
351045,
},
["Proxy Strike"] = {
351047,
},
["Pull In"] = {
351060,
351320,
351328,
351330,
395744,
395745,
441481,
},
["Relocate Relics"] = {
351061,
},
["Remove from Scenarios"] = {
351065,
},
["Summon: Taxiwing"] = {
351071,
351072,
},
["Mawsworn Troops (DNT)"] = {
351079,
},
["Summon: Kleia"] = {
351083,
351084,
352266,
352267,
},
["[DNT] Teleporter Visual"] = {
351085,
352548,
429341,
},
["Energy Fragmentation"] = {
351098,
},
["Cancel Summon: Kleia"] = {
351097,
},
["Wave of Death"] = {
351100,
},
["Phase Transition"] = {
351102,
385989,
441425,
1235601,
},
["Shuriken Blitz"] = {
351119,
351120,
351121,
},
["[DNT] Vehicle Channel"] = {
351128,
},
["Dragon's Boon"] = {
351135,
352153,
352166,
352168,
352174,
352485,
352699,
354236,
354237,
354320,
},
["Cutscene Test (DNT)"] = {
351137,
},
["Spike Pattern 05: Columns Random Direction"] = {
351144,
},
["Trap the Soul"] = {
351145,
351206,
351209,
351210,
},
["Better Together"] = {
472357,
},
["Call Brutes"] = {
351150,
},
["[DNT] Impaled by a Spear"] = {
351151,
},
["Ping Kleia"] = {
351152,
352864,
},
["[DNT] Despawn Escort"] = {
351161,
351162,
},
["Summon First Creature"] = {
351164,
},
["Start Second Wave"] = {
351165,
351183,
351184,
},
["[DNT] Summon Kah-Than"] = {
351166,
351167,
351367,
351368,
},
["[DNT] Dismiss Kah-Than"] = {
351168,
351681,
},
["Trueheart Spear"] = {
351169,
351936,
356062,
356553,
},
["Portal Arrive (DNT)"] = {
351171,
357511,
},
["Bolvar Arrives (DNT)"] = {
351177,
},
["Lashing Strike"] = {
351178,
351179,
351181,
},
["Lashing Wound"] = {
351180,
},
["Spike Pattern 06: Rows Random Direction"] = {
351186,
},
["[DNT] Deny Aura"] = {
351192,
},
["Empowered Broker Lighting"] = {
351196,
},
["Raise Gibbets"] = {
351203,
},
["Chelra Reveal Party"] = {
351204,
},
["Nal'ragas"] = {
351207,
},
["Chelra Reveal Party Clean-Up"] = {
351208,
},
["Enraged!"] = {
351243,
},
["Dying Suffering"] = {
351215,
351994,
},
["Encore of Torment"] = {
351216,
351218,
351219,
351220,
351227,
351576,
351577,
351578,
351579,
352304,
352667,
354584,
},
["Odyn Informed Conversation [DNT]"] = {
351224,
},
["Visage"] = {
351239,
367996,
368437,
1253995,
1254008,
},
["Aspirant"] = {
351242,
},
["[DNT] Nikolon and Uther are Near"] = {
351246,
},
["Maintain Guardians [DNT]"] = {
351249,
},
["With Moonberry [dnt]"] = {
351250,
},
["With Cudgelface [dnt]"] = {
351251,
},
["[DNT] Kill Ping Kah-Than"] = {
351254,
},
["[DNT] Artifact Ping Kah-Than"] = {
351255,
351256,
351257,
351258,
},
["Forging Horn"] = {
351260,
},
["Forging Minigame Tracking Aura (DNT)"] = {
351261,
1221244,
1253481,
},
["Forging Minigame Failed (DNT)"] = {
351262,
1221248,
1253084,
},
["Add Flux (DNT)"] = {
351263,
},
["Add Bone Dust (DNT)"] = {
351264,
},
["Add Mead (DNT)"] = {
351265,
},
["Trigger Flux Visual (DNT)"] = {
351266,
1221294,
},
["Trigger Bone Dust Visual (DNT)"] = {
351267,
},
["Trigger Mead Visual (DNT)"] = {
351268,
},
["Remove a Stack of Forging Minigame Tracking Aura (DNT)"] = {
351269,
1221297,
1253170,
},
["Trigger Remove Flux (DNT)"] = {
351270,
},
["Trigger Remove Bone Dust (DNT)"] = {
351271,
},
["Trigger Remove Mead (DNT)"] = {
351272,
},
["Credit - Horn Bindings Placed [DNT]"] = {
351273,
},
["Bind Ilskahorn (DNT)"] = {
351274,
},
["Carrying Goods"] = {
351275,
},
["Darkmoon Dance Competition - Play Scene - Pro"] = {
351277,
},
["Darkmoon Dance Competition - Play Scene - Master"] = {
351278,
},
["Maw"] = {
351279,
352902,
},
["Draka - Spawn Aura"] = {
351280,
},
["Send Event: Dredger Pickup [DNT]"] = {
351282,
},
["PH Leather Glove Cantrip"] = {
351283,
},
["PH Leather Gloves Cantrip"] = {
351284,
},
["Renathal's Wrath"] = {
351285,
351693,
},
["Ping Prisoners (DNT)"] = {
351286,
},
["Forge Embers"] = {
351293,
351300,
383912,
},
["Sent Game Event to Spawn Clone"] = {
351294,
},
["Mawproof Parasol"] = {
351295,
},
["Blistering Embers"] = {
351296,
},
["[DNT] Ping Nikolon"] = {
351297,
351302,
},
["[DNT] Permanent Feign Death - Protector"] = {
351299,
},
["Scene: Mal'ganis Cameo"] = {
351303,
},
["First Technique"] = {
351316,
},
["[DNT] Sound Loop Middle"] = {
351309,
},
["[DNT] Sound Loop End"] = {
351310,
},
["Destroying (DNT)"] = {
351311,
},
["[DNT] Kill Credit: Anima Collector"] = {
351313,
},
["[DNT] Set Music to Zero"] = {
351315,
},
["Dragging Attendant (DNT)"] = {
351318,
351321,
},
["[DNT] Cypher: Glyphic (Basic)"] = {
351322,
},
["Permanent Feign Death (Untrackable)"] = {
351325,
},
["Stoneborn Glamour"] = {
351329,
},
["Summon Navrataal"] = {
351331,
},
["[DNT] Fractal Lore (Small)"] = {
351332,
},
["Ride Navrataal"] = {
351333,
},
["[DNT] Credit: Small Console Activated"] = {
351335,
},
["[DNT] Activate Console: Lore (Small, Random)"] = {
351336,
},
["Quell"] = {
351338,
431157,
},
["No Fall Damage"] = {
351342,
397777,
},
["The Fatescribe Revealed"] = {
351344,
},
["Quest Launch - Birds of a Feather [DNT]"] = {
351346,
},
["[DNT] Set Music to One"] = {
351348,
},
["Summon Painphantom"] = {
351349,
351350,
351351,
351774,
351775,
351776,
351968,
},
["Transferal (DNT)"] = {
351352,
},
["Carry Fae Lamp [DNT]"] = {
351356,
352453,
},
["[DNT] Generic - Kyrian Ready Omni 50%"] = {
351361,
},
["New Game"] = {
351370,
1252128,
},
["Everlasting Flame"] = {
351371,
351381,
},
["[DNT] Ping Kah-Than Quest Done"] = {
351373,
},
["[DNT] Nothing Happens"] = {
351374,
},
["[DNT] Fractal Lore (Very Small)"] = {
351375,
},
["Mark of the Coldheart"] = {
351378,
},
["Mark of Skoldus"] = {
351379,
},
["Mark of the Fracture Chambers"] = {
351382,
},
["Ping - Everlasting Flame"] = {
351395,
},
["Mark of the Upper Reaches"] = {
351397,
},
["Sundered Staff"] = {
351398,
},
["[DNT] Chain Pile Visual"] = {
351400,
},
["Mezzonic Protolock"] = {
351405,
366042,
366106,
},
["Actuate Lever on Staff"] = {
351411,
},
["Teleport to Floor"] = {
351418,
351428,
352495,
},
["Cosmetic - Attack2HL (Target Parry)"] = {
351443,
},
["Animaflow Teleporter"] = {
351448,
},
["Riposte of the First Technique"] = {
351450,
},
["Restart Game"] = {
351453,
351478,
351842,
351942,
352349,
},
["Grab [DNT]"] = {
351458,
},
["Maw Dead State (DNT)"] = {
351460,
},
["Peg Game"] = {
351461,
},
["[DNT] Dominate"] = {
351463,
365010,
},
["Stunned [DNT]"] = {
351464,
},
["Very Confused"] = {
351465,
},
["Ride Centurion"] = {
351468,
},
["Maw Aura"] = {
351473,
},
["Centurion Blast"] = {
351494,
},
["Dreadlord - Tavian"] = {
351501,
},
["Bubble Spell and Ping Allies"] = {
351515,
},
["Summon Boss Guardian"] = {
351526,
},
["Throw Rose"] = {
351529,
},
["Heirmir Summon (DNT)"] = {
351530,
351532,
},
["Blessing of the Resilient Soul"] = {
351534,
},
["Diminishing Blows"] = {
351550,
},
["Press Button on Handle"] = {
351558,
},
["Credit - Odyn Informed [DNT]"] = {
351560,
},
["[DNT] Entered Room"] = {
351563,
353838,
},
["Sundered Staff 2"] = {
351566,
},
["Sundered Staff 3"] = {
351568,
},
["Try Everything!"] = {
351569,
},
["Moonberry's Trick"] = {
351572,
351688,
351848,
353364,
},
["Dreadlord - Solivane"] = {
351573,
},
["Dreadlord - Nadras"] = {
351574,
},
["Encore of Torment Previs"] = {
351584,
351585,
351586,
351587,
},
["Vessel of Torment"] = {
351588,
},
["Ping Heirmir (DNT)"] = {
351590,
351595,
},
["First Anima Trail (DNT)"] = {
351604,
},
["[DNT] Kill Credit: Anima Channeler"] = {
351606,
},
["[DNT] Kill Credit: Anima Gate Controller"] = {
351608,
},
["[DNT] Loaded"] = {
351611,
},
["[DNT] Play Beam Scene"] = {
351614,
},
["[DNT] Summon Devourer Mauler"] = {
351617,
},
["Impaling Spikes"] = {
351621,
449038,
449040,
449045,
449047,
449049,
449050,
449051,
449061,
449062,
449064,
449065,
},
["Dracthyr Form"] = {
351624,
},
["Leap to Battle (DNT)"] = {
351628,
},
["[DNT] Generic Arbiter Vision Shader"] = {
351638,
},
["Drop Goods"] = {
351645,
},
["Hyperlight Nova"] = {
351665,
},
["Primus's Message (DNT)"] = {
351648,
},
["[DNT] Periodic Riding Check"] = {
351656,
},
["Ring the Bell"] = {
351674,
},
["Send Event: Move to Hub 2 [DNT]"] = {
351677,
352892,
},
["Bell Teleport In"] = {
351678,
},
["Invoke Destiny"] = {
353044,
},
["[DNT] Stone Gorging"] = {
351691,
351692,
},
["Teleport: Mirror 1A"] = {
351695,
},
["Merchant"] = {
351704,
352124,
},
["[DNT] Summon Bell Loc A"] = {
351707,
},
["Holding a Soul"] = {
351708,
},
["Teleport: Mirror 1B"] = {
351709,
},
["[DNT] Summon Bell Loc B"] = {
351710,
},
["[DNT] Summon Bell Loc C"] = {
351711,
},
["Teleport: Mirror 2A"] = {
351712,
},
["Teleport: Mirror 2B"] = {
351713,
},
["Teleport: Mirror 3B"] = {
351714,
},
["Teleport: Mirror 4B"] = {
351715,
},
["Teleport: Mirror 3A"] = {
351716,
},
["Leaving Scholar's Den (DNT)"] = {
351718,
},
["Teleport: Mirror 4A"] = {
351720,
},
["Reinforced: Unstoppable"] = {
351721,
351722,
351725,
363245,
363246,
},
["Relic Restoration"] = {
351723,
352332,
356978,
356979,
356980,
356989,
356991,
356992,
356993,
356994,
356996,
356997,
356999,
357000,
357001,
357002,
357005,
357006,
357007,
357009,
357010,
},
["Summon: Anima Wyrm"] = {
351737,
351739,
},
["Tower Gladiator"] = {
351738,
},
["Empowered Broker Spell Rotation"] = {
351740,
},
["Cancel Summon: Anima Wyrm"] = {
351741,
},
["[DNT] Message to Player"] = {
351742,
355397,
355878,
},
["Arbiter's Chamber"] = {
351743,
},
["[DNT] End Fatescribe Phase"] = {
351745,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
