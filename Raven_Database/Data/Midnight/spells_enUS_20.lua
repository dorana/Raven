local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["[DNT] Check if Treasure Spawned"] = {
1252901,
},
["Farstrider Weaponsmaster name override [DNT]"] = {
1252906,
},
["Arcane Blade"] = {
1252909,
1252910,
1265561,
},
["[dnt] Carrying Crate 12BE_BloodElf_Storage_Crate01"] = {
1252913,
},
["Collect Draenethyst Lamppost"] = {
1252915,
},
["Collect Large Karabor Fountain"] = {
1252916,
},
["Collect Draenethyst String Lights"] = {
1252917,
},
["Eager Voidwalker"] = {
1252918,
1252919,
1252930,
},
["Treasure - Unique, Simple 05 - Harandar - Flavor - Rescue Baby Potadpole 02 [DNT]"] = {
1252921,
},
["12.0.5 Event - Prop Hunt - Label Bunny - Hide Phase"] = {
1252922,
},
["Label - Seek Phase"] = {
1252923,
},
["12.0.5 Event - Prop Hunt - Label Bunny - Game Over"] = {
1252924,
},
["Abundant Overflow"] = {
1252925,
},
["Cell Beam"] = {
1252932,
},
["Reality Break"] = {
1252933,
1254836,
},
["Scattering Birdseed"] = {
1252934,
},
["Within Map Bounds"] = {
1252935,
},
["[DNT]  Treasure Hunt Refresh"] = {
1252937,
},
["Treasure - Unique, Simple 05 - Harandar - Flavor - Ongoing Love from Spawned Rescued Baby Potadpole"] = {
1252938,
},
["Portal to Silverglade Refuge"] = {
1252940,
},
["Orb Absorbed"] = {
1252941,
1252944,
},
["Wildfire Imbuement"] = {
1252943,
1252947,
1252966,
1252976,
},
["Off The Page"] = {
1252945,
1252959,
1279802,
1286887,
1304315,
},
["Location Checker"] = {
1252946,
},
["Hold Gem [DNT]"] = {
1252948,
},
["[DNT] Void Sphere Cosmetic"] = {
1252949,
},
["[DNT] Radius Test"] = {
1252950,
},
["Cell Line Vertical"] = {
1252973,
},
["Dimming"] = {
1252974,
1252975,
},
["Trapping Hawkstrider Fledgling"] = {
1253011,
1253012,
},
["[dnt] Carrying Hay Stack Bale 11EA_Earthen_Storage_HayStack01"] = {
1253013,
},
["Water Expulsion"] = {
1253014,
},
["Abyss Anglers - Vehicle"] = {
1253017,
1253021,
},
["[DNT] Cancel Maintain"] = {
1253018,
},
["[DNT] Diver Suit - Visual"] = {
1253019,
1253020,
},
["Dawn Crystal"] = {
1253022,
1253050,
1266624,
1266628,
1266732,
1285070,
1288058,
},
["Thicket's Trinity"] = {
1253028,
},
["Glimmering"] = {
1253031,
1254398,
},
["[dnt] Grooming Livestock"] = {
1253034,
},
["Harnessed Rage"] = {
1253035,
},
["Rock Bolt"] = {
1253037,
},
["Nu'lan"] = {
1253038,
1253039,
},
["Empty Crate of Relics"] = {
1253042,
},
["Searching Crate"] = {
1253043,
},
["Scales"] = {
1253046,
},
["Create Bonfire"] = {
1253049,
1253051,
1253075,
1253078,
1253083,
1266984,
},
["Speed of the Light"] = {
1253055,
},
["Summon Add 01"] = {
1253058,
1253061,
1253063,
},
["Mastery of the Light"] = {
1253059,
},
["Accuracy of the Light"] = {
1253062,
1285656,
},
["Rupturing Blow"] = {
1253065,
1253074,
1253161,
1253166,
1256931,
},
["Shadow Phalanx"] = {
1253076,
1264237,
1264322,
1264326,
1264754,
1265586,
1284786,
},
["[DNT] Impact Visual"] = {
1253080,
1253513,
1253514,
1255403,
1258527,
1265331,
1270460,
1271321,
1271363,
1276689,
1276923,
1277150,
1277543,
1277926,
1291135,
1291388,
1291442,
1292365,
1292456,
1293278,
1303262,
1303292,
1304571,
1305220,
1308785,
1310658,
1313575,
1314047,
1314105,
1314107,
1314109,
1315595,
1316289,
1316290,
1316297,
1322985,
1323335,
1326582,
1328864,
1330279,
},
["[DNT] Ready Unarmed Animation"] = {
1253081,
},
["Add Ingredient 1 (DNT)"] = {
1253085,
},
["Add Ingredient 2 (DNT)"] = {
1253086,
},
["Domineering Presence"] = {
1253087,
1253098,
},
["Add Ingredient 3 (DNT)"] = {
1253088,
},
["Add Ingrediant 4 (DNT)"] = {
1253091,
},
["Current Control"] = {
1253093,
},
["Collect Sentinel's Moonwing Gaze"] = {
1253095,
},
["Collect Fel Fountain"] = {
1253096,
},
["Quickstream"] = {
1253099,
},
["Dawnlight Barrier"] = {
1253103,
1253104,
1253770,
1253771,
1262751,
},
["Hold Bottle [DNT]"] = {
1253105,
},
["Hold Clipboard [DNT]"] = {
1253107,
},
["Dead Drunk [DNT]"] = {
1253109,
},
["Withered Saptor's Paw"] = {
1253110,
1255226,
},
["Lost Idol of the Hash'ey"] = {
1253111,
1282913,
},
["Sylvan Wakrapuku"] = {
1253112,
},
["Void-Reaper's Libram"] = {
1253113,
},
["Ever-collapsing Void Fissure"] = {
1253114,
},
["Sealed Chaos Urn"] = {
1253115,
1259442,
1259443,
},
["Gift of Light"] = {
1253116,
1259228,
1259741,
},
["Consecrated Chalice"] = {
1253117,
1259988,
},
["Desecrated Chalice"] = {
1253118,
},
["Holy Retributor's Order"] = {
1253119,
1260076,
1260079,
},
["Glorious Crusader's Keepsake"] = {
1253120,
},
["Spore Releasing Device"] = {
1253121,
},
["Gris-gris of Confidence"] = {
1253122,
},
["Chestnut Courser"] = {
1253129,
},
["Brimstone Courser"] = {
1253130,
},
["Unstable Explosive Device"] = {
1253133,
},
["Farstrider Bowmaster name override [DNT]"] = {
1253134,
},
["Trigger Remove Ingredient 1 Aura (DNT)"] = {
1253135,
},
["[DNT] Health Aura - Set to 5"] = {
1253141,
},
["[dnt] Cosmetic - Shoot Bow - Missile, Impact, At Inanimate Solid"] = {
1253142,
},
["[DNT] Health Aura - Set to 99"] = {
1253143,
},
["Puffer Bubble"] = {
1253145,
1288888,
1288890,
},
["[DNT] Pufferfish - Mod Scale"] = {
1253146,
},
["[DNT] Health Aura - Set to 3"] = {
1253147,
},
["12.0 Delves - TwilightsBlade02 - V02 - Cage: Teleport (Hufton)"] = {
1253150,
},
["[DNT] Health Aura - Set to 10"] = {
1253153,
},
["[DNT] Shark Attack - Provoke"] = {
1253154,
},
["Nether Visual [DNT]"] = {
1253156,
1253157,
},
["[DNT] Shark Attack - Vehicle Ride"] = {
1253158,
1278263,
1278264,
},
["[DNT] Shark Attack - Vehicle Cover"] = {
1253159,
},
["[DNT] Shark Attack - Danger Radius"] = {
1253160,
},
["Trigger Ingredient 1 Visual (DNT)"] = {
1253163,
},
["[dnt] Cosmetic - Generic - Attack1H - Inanimate Object - Targets String ID"] = {
1253164,
},
["Hold Scroll [DNT]"] = {
1253178,
},
["Summon Add 02"] = {
1253179,
1253180,
1253181,
},
["[DNT] Do Nothing"] = {
1253184,
},
["Orb Generation Blast"] = {
1253188,
},
["Reaching Inside"] = {
1253198,
},
["[DNT] Sporbit Despawn - Cosmetic"] = {
1253215,
},
["Sun Blossom's Spark"] = {
1253226,
},
["Null-Magic Missiles"] = {
1253227,
1253228,
1253229,
1253230,
1253237,
},
["[DNT] Door VFX"] = {
1253235,
},
["Corruption of the Engorged"] = {
1253240,
},
["Summon Add 03"] = {
1253245,
1275788,
},
["[DNT] Scale -500%"] = {
1253247,
1253376,
},
["Sun Blossom's Rush"] = {
1253252,
},
["Vorpal Slam"] = {
1253254,
1281756,
},
["Chose Slam Ability"] = {
1253258,
},
["Cell State 03"] = {
1253266,
1273135,
},
["Rootburst"] = {
1253267,
},
["Vorpal Gash"] = {
1253269,
},
["Collect Test Decor"] = {
1253273,
},
["Areyn's Elrendar Red"] = {
1253282,
1257808,
1257863,
},
["Zalene's Twilight Claret"] = {
1253287,
1257830,
1257894,
},
["Quit / Give up"] = {
1253289,
},
["Trigger Remove Ingredient 2 Aura (DNT)"] = {
1253293,
},
["Trigger Remove Ingredient 3 Aura (DNT)"] = {
1253294,
},
["Trigger Remove Ingredient 4 Aura (DNT)"] = {
1253295,
},
["Mini Masher 9000"] = {
1253296,
1253301,
},
["Learn Sprint"] = {
1253297,
},
["Sheri's Laughing Rose"] = {
1253299,
1253300,
1257828,
1257892,
},
["Curse of Vertigo"] = {
1253302,
1253303,
},
["Voidfall"] = {
1253304,
1256301,
1256302,
1256322,
},
["Kill Credit - Dead Scar (NJS)"] = {
1253309,
},
["Cheer Enforcer"] = {
1253319,
1253323,
},
["Vicious Regrowth"] = {
1253320,
},
["Hardened Heart"] = {
1253322,
},
["Wagon Reigns to Hawkstrider [DNT]"] = {
1253324,
},
["Trigger Ingredient 2 Visual (DNT)"] = {
1253328,
},
["Hunter's Bravery"] = {
1253329,
1254098,
},
["Limien's Arcane Infusion"] = {
1253330,
1253331,
1257817,
1257887,
},
["Trigger Ingredient 3 Visual (DNT)"] = {
1253334,
},
["Trigger Ingredient 4 Visual (DNT)"] = {
1253335,
},
["Kryenna's Khadgar's Imitation"] = {
1253336,
1253337,
1257809,
1258410,
1258411,
},
["Hold Gun [DNT]"] = {
1253338,
},
["Hold [DNT]"] = {
1253339,
},
["Hold Poison [DNT]"] = {
1253340,
},
["Hold Poisoned Weapon [DNT]"] = {
1253342,
},
["Cupcake Tray [DNT]"] = {
1253343,
},
["Landraelanis' Muskmelon Draught"] = {
1253344,
1253345,
1257811,
1257885,
},
["Heron's Vision of Cloudwalking"] = {
1253347,
1256593,
1257801,
},
["Nara's Essence of Butterfly"] = {
1253350,
1257824,
1257889,
},
["Duskwither's Dancing Merlot"] = {
1253352,
1257823,
1257888,
},
["Arcane Cupcake [DNT]"] = {
1253353,
},
["Vehn's Shimmerveil Blanc"] = {
1253354,
1257829,
1257893,
},
["Portal to Sanctum of Light"] = {
1253355,
},
["Abyss Sabre"] = {
1253357,
1265822,
},
["Torment's Duality"] = {
1253358,
},
["Radiant Foil"] = {
1253359,
1266012,
},
["Unstable Mana-Locket"] = {
1253360,
},
["Quarelestra's Sanguine Affair"] = {
1253361,
1257826,
1257891,
},
["Meteoric Rise"] = {
1253377,
},
["[dnt] Pet Livestock"] = {
1253390,
},
["Meteoric Fall"] = {
1253391,
},
["[DNT] Spewing Deathcap Cosmetic"] = {
1253392,
},
["Path to Oblivion"] = {
1253399,
},
["[DNT] Lightbloom Arrival Cosmetic"] = {
1253401,
},
["State of Matter"] = {
1253402,
},
["[DNT] Bird Despawn Spell"] = {
1253403,
1253405,
},
["Arcane Wine Glass [DNT]"] = {
1253406,
1304223,
},
["Learn Shield"] = {
1253412,
},
["Celestial Echoes"] = {
1253415,
1256312,
},
["Fishing (Tuskarr Pole + Bird Bobber) [DNT]"] = {
1253417,
},
["12.0.5 Event - Prop Hunt - Prop - Basic Furniture - Summon (Hiding)"] = {
1253420,
},
["Prop Hunt - Get Furniture - Chair"] = {
1253421,
},
["Prop Hunt - Get Furniture - 00 Random"] = {
1253422,
},
["Throw Special 12TB_TwilightsBlade_Decor_Skull01 [DNT]"] = {
1253423,
},
["Prop Hunt - Get Furniture - Table"] = {
1253430,
},
["Herd Immunity"] = {
1253431,
1253432,
1253434,
},
["Wila'ma, Loa of Travelers"] = {
1253437,
},
["Shadra, Loa of Subterfuge"] = {
1253438,
},
["Dundun, Loa of Abundance"] = {
1253439,
},
["Puul, Loa of Peril"] = {
1253440,
},
["Oe, Loa of Growth"] = {
1253441,
},
["Solar Flame"] = {
1253446,
},
["Solar Nova"] = {
1253448,
},
["[DNT] Lightbloom Arrival Cosmetic - Flower"] = {
1253450,
},
["12.0 Delves - TwilightsBlade02 - V02 - Hostage: Interact Spell (Hufton)"] = {
1253453,
},
["Smith's Apprentice name override [DNT]"] = {
1253457,
},
["12.0 Delves - TwilightsBlade02 - V02 - Hostage: Spawn Spell (Hufton)"] = {
1253458,
},
["12.0.5 Event - Prop Hunt - Seeking - Look - Cap"] = {
1253459,
},
["[dnt] Channel: Arcane Beam to Target"] = {
1253465,
1255242,
},
["Holding a Potatoad"] = {
1253466,
},
["Cosmetic - WASit01 (Lower/Upper Body - High/Low Priority) (Anim Kit)"] = {
1253467,
1304130,
},
["[DNT] Health - UIWidget"] = {
1253468,
1290137,
},
["[DNT] Health - UIWidget - 1"] = {
1253469,
1255984,
},
["[DNT] Health - UIWidget - 2"] = {
1253470,
1255986,
},
["[DNT] Health - UIWidget - 3"] = {
1253471,
1255987,
},
["[DNT] Health - UIWidget - 4+"] = {
1253472,
1255988,
},
["Withering Circle"] = {
1253482,
1253483,
1253484,
1253485,
1318985,
1320899,
1320900,
1320901,
1320902,
1320903,
},
["Dire Echo"] = {
1253489,
},
["Logistics Scroll"] = {
1253492,
},
["Apex Corruption"] = {
1253493,
1261203,
},
["Collect Eversong Feast Platter"] = {
1253494,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Food_LargePlatter02.m2"] = {
1253495,
},
["Collect Eversong Dessert Platter"] = {
1253496,
},
["Collect Goldenmist Grapes"] = {
1253498,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Food_Meat01.m2"] = {
1253499,
},
["Collect Sumptuous Berry Pie"] = {
1253500,
},
["[DNT] [AUTOGEN] Collect Elegant Silvermoon Dessert Tray - DO NOT USE - duplicate"] = {
1253501,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Food_Cheese01.m2"] = {
1253502,
},
["Throw Ingredient 1 (DNT)"] = {
1253503,
},
["Throw Ingredient 2 (DNT)"] = {
1253504,
},
["Throw Ingredient 3 (DNT)"] = {
1253505,
},
["Throw Ingredient 4 (DNT)"] = {
1253506,
},
["Hold Crystal Basket [DNT]"] = {
1253509,
},
["Sunbreak"] = {
1253510,
},
["[DNT] Airborne"] = {
1253512,
},
["Crone's Reckoning"] = {
1253515,
1253516,
1253517,
1253518,
1255585,
1255586,
1255587,
1255588,
1330586,
},
["[DNT] Intro - Attributes - Player Choice"] = {
1253522,
},
["[DNT] Intro - Class - Player Choice"] = {
1253523,
},
["[DNT] Intro - Armor - Player Choice"] = {
1253525,
},
["[DNT] Team Name"] = {
1253533,
1253534,
1253535,
1253536,
},
["[dnt] - Show Ranged Weapon on  Back"] = {
1253537,
},
["Blessed Signet"] = {
1253547,
},
["Sanctified Quarterstaff"] = {
1253548,
},
["Lightgrasp Worldroot"] = {
1253549,
},
["Nullified Quarterstaff"] = {
1253550,
1253551,
},
["[DNT] Patram Cosmetic"] = {
1253553,
},
["[DNT] Skip First Housing Tutorial"] = {
1253555,
},
["[DNT] Borrow Gold from Lyssabel"] = {
1253557,
},
["[DNT] Borrow Gold from Tocho"] = {
1253559,
},
["[DNT] Dead Shredclaw Phase Shift"] = {
1253560,
},
["[DNT] Steward Money Check (RPS)"] = {
1253561,
},
["Increment NPE Status (DNT)"] = {
1253566,
},
["Mana Core Depleted"] = {
1253571,
},
["House Purchase Cover Spell [DNT]"] = {
1253572,
},
["The Blinding Vale"] = {
1253573,
1253576,
},
["[DNT] House Denied Convo - Repeat"] = {
1253578,
},
["[DNT] House Denied - 01"] = {
1253579,
},
["[DNT] Common Chest Missile"] = {
1253581,
1253587,
},
["[DNT] Treasure Missiles"] = {
1253583,
},
["[DNT] Epic Chest Missile"] = {
1253584,
1253586,
},
["12.0 Delves - TwilightsBlade02 - V02 - Door: Interact (Hufton)"] = {
1253585,
},
["[dnt] Carrying TB storage Crate"] = {
1253588,
1303822,
},
["Master the Darkness"] = {
1253590,
1253591,
1253827,
1253845,
},
["12.0.5 Event - Prop Hunt - Seeking - Look - Area Trigger"] = {
1253594,
},
["Lunar Wrath"] = {
1253600,
1253609,
},
["[DNT] HS"] = {
1253602,
},
["[DNT] Test HS"] = {
1253604,
1253613,
},
["12.0.5 Event - Prop Hunt - Seeking - Look - Area Trigger - Summon Beam"] = {
1253606,
},
["12.0.5 Event - Prop Hunt - Seeking - Look - Area Trigger - Beam"] = {
1253608,
},
["Imposter!"] = {
1253611,
},
["Teamwork"] = {
1253612,
1253633,
1253635,
1256636,
1256638,
1256641,
},
["Arcane Deluge"] = {
1253614,
1291020,
1293598,
},
["Teammate Brakko"] = {
1253615,
},
["House Purchase Moment"] = {
1253617,
1260705,
},
["[DNT] Alpha'd Out"] = {
1253622,
1254932,
},
["Shattered Shadows"] = {
1253624,
},
["[DNT] HS Missile Spawn Spell - Beam Visual"] = {
1253627,
},
["[DNT] Distant Boss Cosmetic (HCR)"] = {
1253631,
},
["Teammate Tuktuk"] = {
1253632,
},
["Teammate Ziny"] = {
1253634,
},
["Shadehunt"] = {
1253647,
},
["Shadowshot"] = {
1253650,
},
["[DNT] Flag House Purchased"] = {
1253658,
},
["Grimgrow Deweeder"] = {
1253664,
1253666,
1253667,
1254708,
1254709,
},
["Swift Erasure"] = {
1253668,
},
["Void Stab"] = {
1253670,
},
["Play Stay A While Scene (DNT)"] = {
1253673,
1278037,
1278038,
1278039,
1278040,
1278041,
1278042,
1278043,
1278044,
1278143,
1278144,
1278270,
1278745,
1278758,
1278881,
1278992,
1279404,
1279435,
1279460,
1281717,
1282191,
1282193,
1282195,
1282508,
1282957,
1283104,
1283108,
1291611,
1292475,
1293194,
1293500,
1293514,
1293859,
1293982,
1294056,
1294517,
1295000,
1295104,
1301525,
1302620,
1304934,
1308904,
1309021,
1309749,
1310350,
},
["[DNT] Let Go"] = {
1253674,
},
["Mass Mind Flay"] = {
1253677,
},
["Greywake's Journal"] = {
1253678,
},
["Void Add Spawn"] = {
1253679,
},
["[DNT] AADC Spell Override Aura"] = {
1253682,
},
["Spellguard's Protection"] = {
1253683,
1253686,
1278049,
1284466,
},
["Collect Fungarian Banner"] = {
1253684,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Decor_Banner02.m2"] = {
1253685,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Storage_Barrel_Fel_01.m2"] = {
1253687,
},
["[DNT] Block"] = {
1253689,
1253841,
},
["[DNT] Sword"] = {
1253692,
},
["[DNT] 1 Hit"] = {
1253699,
},
["[DNT] Attack Aura Override"] = {
1253702,
},
["Neural Link"] = {
1253705,
1253707,
1253709,
1253710,
1253773,
1271429,
1280215,
},
["Collect Hide-Covered Wall Shelf"] = {
1253706,
},
["[DNT] Talking Head: Scenario C2 S1"] = {
1253708,
},
["Collect Tusked Chandelier"] = {
1253713,
},
["Collect Tusked Sconce"] = {
1253714,
},
["Collect Wolf Pelt Rug"] = {
1253715,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Furniture_Table01.m2"] = {
1253716,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_HangingLight01.m2"] = {
1253717,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_HangingLight02.m2"] = {
1253718,
},
["Collect Fungarian Sack"] = {
1253719,
},
["Collect Elegant Elven Chandelier"] = {
1253720,
},
["Collect Gilded Silvermoon Candelabra"] = {
1253721,
},
["Greater Smite"] = {
1253724,
1253725,
},
["[DNT] Shrink Portal"] = {
1253727,
},
["[DNT] Lysikas Stealth"] = {
1253728,
},
["Nightbreaker's Mercy"] = {
1253729,
},
["[DNT] Housing - Tutorials - Send Goodbye Ping"] = {
1253731,
},
["Lunar Storm"] = {
1253732,
1253733,
1253734,
},
["[DNT] Ping My Steward Guardian"] = {
1253735,
},
["Shred Flesh"] = {
1253739,
},
["[DNT] Force React - All Friendly"] = {
1253742,
},
["Rift Vulnerability"] = {
1253744,
},
["Has Learned Artifact Ability"] = {
1253747,
},
["Stargazer"] = {
1253750,
1253751,
},
["Join Battle"] = {
1253752,
},
["[DNT] Roll"] = {
1253758,
},
["Grab Ley Line Focuser"] = {
1253762,
},
["Cosmic Break"] = {
1253764,
},
["Allow Vehicle Combat"] = {
1253766,
},
["Repair Leyline Conduit"] = {
1253768,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 11: Interact, Untripped (Hufton)"] = {
1253776,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 11: Interact, Tripped (Hufton)"] = {
1253777,
},
["[DNT] Tutorial Q02 - Teleport NOT Available"] = {
1253778,
},
["[DNT] Training Dummy - Update Interactions"] = {
1253787,
1253791,
1253792,
1253814,
},
["Sundering Roar"] = {
1253799,
1253982,
},
["Luminbulb"] = {
1253801,
1253865,
},
["[DNT] Arcane Charge Pickup - Summoned"] = {
1253802,
},
["[DNT] Summon Arcane Charge - Missile"] = {
1253806,
},
["Open Fire"] = {
1253807,
},
["[DNT] Summon Arcane Charge"] = {
1253808,
},
["[DNT] Summon Arcane Charge - Multi"] = {
1253810,
},
["Leyline Technician's Spectacles"] = {
1253816,
1269720,
1277790,
},
["Otherworldly Focus"] = {
1253817,
},
["Dark Star Cosmetics"] = {
1253818,
},
["Realign Leylines"] = {
1253819,
},
["Exit Visual [DNT]"] = {
1253821,
},
["Moon's Blessing"] = {
1253825,
},
["Collect Sin'dorei Winged Chaise"] = {
1253829,
},
["Can't Miss, Won't Miss"] = {
1253830,
},
["Sanctified Armaments"] = {
1253831,
1253836,
},
["[DNT] Block Stun"] = {
1253837,
1253849,
},
["Arcane Talons"] = {
1253846,
},
["Brilliant Dispersion"] = {
1253848,
1253855,
1253864,
1253886,
1253890,
1253910,
1255503,
1282790,
},
["Corpsebloom"] = {
1253850,
},
["Teleport Impact [DNT]"] = {
1253853,
},
["[DNT] Ranged Attack"] = {
1253858,
},
["[DNT]Window Beam"] = {
1253861,
},
["Mind Rot Scream"] = {
1253863,
1253872,
},
["[DNT] Maintain Range"] = {
1253866,
},
["Heaven's Lance"] = {
1253878,
1263970,
1266620,
1267049,
1286577,
},
["[DNT] Ping Area"] = {
1253885,
1272322,
},
["Conditioning"] = {
1253887,
},
["Scout's Vigil"] = {
1253892,
1286400,
},
["Energy Consumer"] = {
1253893,
},
["Collect Wooden Planter Pot"] = {
1253894,
},
["Collect Wooden Planter Row"] = {
1253895,
},
["Collect Founder's Point Fence"] = {
1253896,
},
["Collect Long Founder's Point Fence"] = {
1253897,
},
["Collect Razorwind Wheelbarrow"] = {
1253898,
},
["Void Star Volley"] = {
1253900,
1253901,
1253904,
},
["Soul Expulsion"] = {
1253909,
1279514,
1279517,
},
["Sit [DNT]"] = {
1253912,
},
["Heaven's Glaives"] = {
1253915,
1253984,
1254076,
1254077,
},
["Imperator's Glory"] = {
1253917,
1253918,
1265487,
1265490,
1266255,
1270853,
},
["[DNT] Dunk Charge - Complete"] = {
1253920,
},
["[DNT] Dunk Charge - Transform Cover"] = {
1253921,
},
["Collect Ornate Ironforge Bench"] = {
1253922,
},
["Brilliant Petalwing"] = {
1253924,
},
["[DNT] Stabilizer Beam - Area Trigger"] = {
1253925,
},
["Vibrant Petalwing"] = {
1253927,
},
["Cerulean Sporeglider"] = {
1253929,
},
["But I Refuse!"] = {
1253930,
},
["Incomplete"] = {
1253935,
},
["Ruddy Sporeglider"] = {
1253938,
},
["Mongoose Rounds"] = {
1253945,
},
["Channel: Arcane Hands [DNT]"] = {
1253948,
},
["12.0.5 Event - Prop Hunt - Prop - Pick up Furniture (Drop)"] = {
1253949,
},
["Yak Sized Maw"] = {
1253957,
},
["Arcane Hands [DNT]"] = {
1253963,
},
["Lightscarred"] = {
1253965,
},
["Void Flight"] = {
1253970,
1255764,
1255766,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 10: Interact, Untripped (Hufton)"] = {
1253971,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 10: Interact, Tripped (Hufton)"] = {
1253972,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 12: Interact, Untripped (Hufton)"] = {
1253975,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 12: Interact, Tripped (Hufton)"] = {
1253976,
},
["Gust Shot"] = {
1253978,
1253979,
1253986,
1253990,
1282966,
},
["Trash"] = {
1253980,
},
["[DNT] Bomb"] = {
1253983,
1253993,
1253997,
},
["Wikket Kick"] = {
1253988,
},
["Cries of the Fallen"] = {
1253996,
1254175,
1254200,
1259729,
1259731,
1259733,
},
["Eternal Suffering"] = {
1254010,
1254016,
1254025,
1254043,
},
["Banana Blast!"] = {
1254013,
1254050,
},
["Void Wings"] = {
1254020,
},
["Blood Spit"] = {
1254023,
},
["No Time to Paws"] = {
1254034,
},
["Predator's Pursuit"] = {
1254035,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area - Circle Visual"] = {
1254047,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area - Hide - Circle Visual"] = {
1254049,
},
["Banana Trap"] = {
1254052,
},
["[DNT] Override Name: Kalgorg"] = {
1254055,
},
["Mud Sling"] = {
1254058,
1254060,
1254062,
1254063,
1254067,
},
["Heir of the Midnight Sky"] = {
1254061,
},
["Mud Puddle"] = {
1254064,
},
["[DNT] Summoning Boss"] = {
1254070,
1254075,
1254082,
1254085,
1254095,
1254097,
},
["[DNT] Pistol Visual"] = {
1254071,
},
["Aether Tricks"] = {
1254074,
1254078,
},
["Summon Void Lord"] = {
1254080,
},
["Fractured Projection"] = {
1254081,
1254086,
},
["Mud Splatter"] = {
1254084,
},
["Shadow Fracture"] = {
1254088,
1254299,
},
["Attuned to the Nether"] = {
1254092,
},
["Void Laceration"] = {
1254093,
},
["Forfeit Essence"] = {
1254096,
1257268,
1284797,
},
["Collect Boralus Barrel"] = {
1254099,
},
["Collect Tidesage's Bookcase"] = {
1254100,
},
["Collect Covered Wooden Desk"] = {
1254101,
},
["Collect Sturdy Wooden Desk"] = {
1254102,
},
["Collect Open Sack of Roasted Kafa"] = {
1254104,
1262468,
},
["Collect Sealed Sack of Roasted Kafa"] = {
1254105,
},
["Collect Dalaran Espresso Machine"] = {
1254106,
},
["Collect Purified Troll Pitcher"] = {
1254107,
},
["Collect Amani Horn Beaker"] = {
1254108,
},
["Collect Amani Horn Cup"] = {
1254109,
},
["Collect Fungal Pergola"] = {
1254110,
},
["Lightforged Phase Beacon"] = {
1254117,
1254118,
},
["Singularity Collapse"] = {
1254159,
1254410,
1254411,
},
["Lil' Chompers"] = {
1254162,
},
["Umbral Daggers"] = {
1254163,
},
["Fractured Proliferation"] = {
1254169,
},
["[DNT] Fish"] = {
1254171,
},
["12.0 Delves - TwilightsBlade02 - V02 - Intro Enemy: Reset (Hufton)"] = {
1254190,
},
["Shadow Struggle"] = {
1254191,
1254204,
},
["Slippery Saul"] = {
1254201,
},
["Stable Retreat"] = {
1254202,
},
["Fishmonger May"] = {
1254207,
},
["Fishstick Keith"] = {
1254208,
},
["[DNT] Scale +50%"] = {
1254209,
},
["Earthweaver"] = {
1254210,
},
["Festive Eve"] = {
1254212,
},
["Bundled-Up Bob"] = {
1254213,
},
["[DNT] Give Me Swirly Ball"] = {
1254218,
},
["[DNT] Void Rift Decal"] = {
1254226,
},
["Erratic Dematerialization"] = {
1254239,
},
["Burstbind"] = {
1254240,
1254241,
},
["Jump Target"] = {
1254242,
},
["Void Recoil"] = {
1254248,
1255700,
},
["[DNT] Area Trigger Cosmetic"] = {
1254249,
1292649,
},
["Tears of L'ura"] = {
1254250,
1254257,
1254258,
1254259,
1254262,
},
["Void Portal Summon: Void Being [DNT]"] = {
1254260,
},
["Void Dart"] = {
1254261,
},
["Deathtouch Daggers"] = {
1254265,
},
["Star Crash"] = {
1254291,
1254292,
1254293,
1254297,
},
["Cinderbeam"] = {
1254307,
1254310,
},
["Cosmetic - Fireball Always misses current Target"] = {
1254313,
},
["Read Scroll [DNT]"] = {
1254317,
},
["[DNT] Seal"] = {
1254319,
},
["[DNT] Seal!!"] = {
1254334,
},
["Learn Evade"] = {
1254335,
},
["Aether Treachery"] = {
1254337,
1254340,
1254351,
1254352,
1254434,
1254445,
},
["Unstable Felheart Crystal"] = {
1254339,
1255200,
1266821,
},
["Projected Energy"] = {
1254343,
},
["[DNT] Victory!"] = {
1254349,
1254357,
1254371,
1254374,
1254936,
},
["Umbral Explosion"] = {
1254350,
},
["(PH LEGION REMIX MOUNT)"] = {
1254363,
},
["12.0.5 Event - Prop Hunt - Furniture - Can Grab More"] = {
1254366,
},
["12.0.5 Event - Prop Hunt - Furniture - Can Drop"] = {
1254367,
},
["Umbral Propulsion"] = {
1254370,
},
["Fearful Roar"] = {
1254373,
},
["Hexed Potatoad"] = {
1254376,
},
["Fledgling Warden's Companion"] = {
1254381,
},
["Cosmic Deluge"] = {
1254387,
1254388,
1254389,
},
["Cosmic Sludge"] = {
1254392,
},
["[DNT]Inactive Book"] = {
1254393,
},
["Potatoad Egg"] = {
1254394,
},
["Potatoad Toss"] = {
1254399,
},
["Path of the Windrunners"] = {
1254400,
},
["Interrupt [DNT]"] = {
1254402,
},
["Periodic [DNT]"] = {
1254404,
},
["Talking [DNT]"] = {
1254405,
},
["Restless Masses"] = {
1254441,
},
["12.0.5 Event - Prop Hunt - Furniture - Walking"] = {
1254454,
},
["Voidscar Raze"] = {
1254455,
1254456,
1254457,
1254561,
1254583,
1254769,
1286394,
1286397,
},
["[DNT] Boo!"] = {
1254458,
1254459,
1254467,
1254468,
1254469,
1254485,
1254501,
1254502,
1254503,
1254922,
1254923,
},
["[DNT] Kids Keep Talking 01"] = {
1254470,
},
["[DNT] Kids Keep Talking 02"] = {
1254471,
},
["[DNT] Kids Keep Laughing"] = {
1254472,
},
["[DNT] Kid Done Laughing"] = {
1254473,
},
["[DNT] Kid Done Talking 02"] = {
1254474,
},
["[DNT] Kid Done Talking 01"] = {
1254476,
},
["[DNT] Delay While Moving - 1 sec"] = {
1254481,
},
["[DNT] Done Delaying"] = {
1254482,
},
["[DNT] Random Delay Dummy Aura 1-3 Seconds"] = {
1254483,
},
["[DNT]Animate Codex"] = {
1254493,
},
["[DNT] Fragile Supplies"] = {
1254511,
},
["Burn It All"] = {
1254512,
},
["Guardian of the Timeways"] = {
1254513,
},
["Coalesced Jelly"] = {
1254514,
},
["Prop Hunt - Get Furniture - Tombstone"] = {
1254515,
},
["Mark Survivor"] = {
1254519,
},
["Gelatinous Protection"] = {
1254520,
},
["[DNT] Destroy Explosion"] = {
1254522,
},
["Arcane Overcharge!"] = {
1254525,
},
["Debug Test"] = {
1254530,
},
["Refueling Orb"] = {
1254534,
1254570,
1254577,
1254752,
},
["[DNT] Ping Arcane Charge Summon"] = {
1254535,
},
["[DNT]Bookcase Sparkle"] = {
1254536,
},
["[DNT]Book Missile"] = {
1254542,
1254544,
1254554,
},
["[DNT]Summon Arcane Tome"] = {
1254543,
},
["[DNT] Summon Arcane Charge on Death"] = {
1254547,
},
["Path of Dark Dereliction"] = {
1254551,
},
["Path of Unyielding Blight"] = {
1254555,
},
["Path of the Crowning Pinnacle"] = {
1254557,
},
["Path of Cavernous Depths"] = {
1254559,
},
["Path of the Fractured Core"] = {
1254563,
},
["Dire Screech"] = {
1254566,
1254569,
},
["[DNT] Spawn Drust Native Female"] = {
1254568,
},
["Path of Devoted Magistry"] = {
1254572,
},
["[DNT]RP Fighting"] = {
1254587,
},
["Crystal Spawn"] = {
1254592,
},
["[DNT] Mysterious Iridescence - Contagion Checker"] = {
1254593,
},
["Energy Release"] = {
1254595,
},
["[DNT] Outro"] = {
1254597,
1261353,
1261406,
1261408,
1269083,
1269115,
},
["Collect Admiralty's Upholstered Chair"] = {
1254602,
},
["Collect Boralus Fence"] = {
1254603,
},
["Collect Boralus Fencepost"] = {
1254604,
},
["Collect Proudmoore Shipping Crate"] = {
1254605,
},
["Collect Small Hull'n'Home Table"] = {
1254606,
},
["Collect Large Hull'n'Home Table"] = {
1254607,
},
["Collect Admiral's Chandelier"] = {
1254608,
},
["Collect Hull'n'Home Dresser"] = {
1254609,
},
["Collect Bowhull Bookcase"] = {
1254610,
},
["Collect Brennadam Coop"] = {
1254611,
},
["Collect Admiralty's Copper Lantern"] = {
1254612,
},
["Collect Brennadam Grinder"] = {
1254613,
},
["Collect Stormsong Water Pump"] = {
1254614,
},
["Collect Stormsong Stove"] = {
1254615,
},
["Collect Tiragarde Emblem"] = {
1254616,
},
["Collect Boralus Bookshelf"] = {
1254617,
},
["Collect Tidesage's Double Bookshelves"] = {
1254618,
},
["Collect Admiral's Bed"] = {
1254619,
},
["Collect Hull'n'Home Chair"] = {
1254620,
},
["Collect Admiral's Low-Hanging Chandelier"] = {
1254621,
},
["Collect Green Boralus Market Tent"] = {
1254623,
},
["Radiant Blessing"] = {
1254624,
},
["Collect Founder's Point Framed Torch"] = {
1254625,
},
["Collect Long Old Founder's Point Fence"] = {
1254626,
},
["Collect Old Founder's Point Fence"] = {
1254627,
},
["Collect Founder's Point Fencepost"] = {
1254628,
},
["Collect Old Founder's Point Fencepost"] = {
1254629,
},
["Collect Founder's Point Waterwheel"] = {
1254630,
},
["Trovehunter's Bounty"] = {
1254631,
1293799,
},
["Collect Broken Founder's Point Fence"] = {
1254632,
},
["Collect Old Broken Founder's Point Fence"] = {
1254633,
},
["Disenchant [DNT]"] = {
1254634,
},
["Black Tide"] = {
1254635,
1263253,
1263255,
1263256,
1285719,
1287074,
},
["Collect Plush Cushioned Chair"] = {
1254636,
},
["Solar Core Igniter"] = {
1254638,
1257988,
1257989,
},
["Collect Lush Garden Fungal Basin"] = {
1254639,
},
["Solarflare Prism"] = {
1254640,
1255504,
},
["Rotting Globule"] = {
1254641,
1257925,
1257969,
},
["Thunderous Well"] = {
1254642,
1254644,
},
["Awakened Disobedience"] = {
1254651,
},
["[DNT] Lost Balloon pt. 1"] = {
1254664,
},
["[DNT] Lost Balloon pt. 2 - Maintain Summon"] = {
1254665,
},
["Ricocheting Chakram"] = {
1254666,
},
["[DNT] Lost Balloon pt. 3"] = {
1254667,
},
["[DNT] Lost Balloon pt. 4 - Returned Balloon"] = {
1254668,
},
["Solar Bolt"] = {
1254669,
1261573,
},
["Fiery Talon"] = {
1254671,
1254672,
},
["Blazing Dawn"] = {
1254673,
},
["[DNT] Lost Balloon pt. 5 - Balloon Pickup Trigger"] = {
1254674,
},
["[DNT] Lost Balloon pt. 6 - Balloon Invisibility Aura"] = {
1254675,
},
["Wind Claws"] = {
1254676,
1254677,
},
["Wrathful Wind"] = {
1254678,
1254679,
},
["[DNT] Lost Balloon pt. 7 - Cosmetic NPC Summon"] = {
1254680,
},
["[DNT] Grant Kill Credit in Radius: Good Neighbor [20]"] = {
1254681,
},
["Galesong"] = {
1254682,
1254683,
1254684,
1254685,
},
["Bloodcrazed"] = {
1254689,
1254690,
1254691,
},
["[DNT] Brain Channel - Applaud Anim - 3 sec"] = {
1254692,
},
["[DNT] Summon Invasive Roots"] = {
1254693,
},
["Fix Mechanotank"] = {
1254695,
},
["[DNT] Launch Quest - HWT"] = {
1254696,
},
["[DNT] Oil Spill Cooldown"] = {
1254698,
},
["Evasive Elixir"] = {
1254699,
1254700,
1261065,
},
["[DNT] Suspicious Rock"] = {
1254701,
},
["[DNT] Ping Rock"] = {
1254702,
},
["[DNT] Highlight Spectral Sight"] = {
1254703,
},
["[DNT] Summon Bonus Power"] = {
1254705,
1254765,
1254920,
1254930,
},
["Break Illusion"] = {
1254707,
},
["Midnight Zeal"] = {
1254711,
1254712,
},
["Nightborne Seamless Transfer Screen Effect (DNT)"] = {
1254713,
},
["Rejuvenating Rain"] = {
1254714,
},
["Twilight's Bulwark"] = {
1254715,
1254718,
},
["[DNT] Dirt Cosmetic"] = {
1254717,
1254753,
},
["Gloaming Veil"] = {
1254722,
1254929,
},
["[DNT] Quest Complete, Push Quest"] = {
1254723,
},
["Twilight's Devotion"] = {
1254724,
1254891,
},
["Eye of Revelation"] = {
1254731,
1254733,
1254751,
1254754,
1254755,
},
["Drink From Jug"] = {
1254732,
},
["[DNT] Kill Credit - Item Purchased"] = {
1254734,
},
["[DNT] Q03 - Quest Abandon"] = {
1254736,
},
["[DNT] Lockbox Destroyed"] = {
1254737,
},
["[TEST] Mysterious Opalescent Iridescence"] = {
1254749,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area - Enter Scenario Only"] = {
1254759,
},
["Paranoid Strike"] = {
1254760,
},
["Epoch Bolt Volley"] = {
1254761,
1255423,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area - Hide And Seek Only"] = {
1254764,
},
["[DNT] Stealth"] = {
1254773,
},
["Coffer Key Shard"] = {
1254774,
},
["12.0 Delves - TwilightsBlade02 - V03 - Entangler: Spawn Spell"] = {
1254776,
},
["Scrubbing Floor (w/ sponge + bubbles) (Haranir)"] = {
1254778,
},
["[DNT] Arcane Blistercreep Cosmetic"] = {
1254781,
},
["Claw Rush"] = {
1254816,
},
["Shackling Bolt"] = {
1254817,
},
["TEST - Material Orb"] = {
1254821,
},
["Heartglow Listener"] = {
1254822,
},
["Decommissioning"] = {
1254825,
},
["12.0.5 Event - Prop Hunt - Prop - Hiding (invis to non hiders)"] = {
1254831,
},
["[TEST] Mysterious Opalescent Aura"] = {
1254835,
},
["Teleport: Windrunner Spire"] = {
1254840,
},
["Unending Song"] = {
1254841,
1254843,
1255203,
1255204,
},
["[DNT] Storm LT Cosmetic Spawning"] = {
1254842,
1254845,
},
["Collect Copper Stormsong Well"] = {
1254844,
},
["Collect Tiragarde Treasure Chest"] = {
1254846,
},
["Collect Proudmoore Green Drape"] = {
1254847,
},
["Collect Copper Tidesage's Sconce"] = {
1254848,
},
["K'areshi Scientific Expedition Supply Surprise"] = {
1254850,
},
["Collect Tied-Right Leather Curtains"] = {
1254852,
},
["Set Keystone Map: Windrunner Spire"] = {
1254855,
},
["Devouring Nova"] = {
1254856,
},
["Collect Founder's Point Front Door"] = {
1254859,
},
["Zone Choice Made"] = {
1254861,
},
["Zone Choice Reset"] = {
1254863,
},
["Astral Gateway"] = {
1254872,
1254873,
},
["[DNT]Deathless Chest Interaction Aura"] = {
1254875,
},
["[DNT]Cancel Deathless Chest Aura"] = {
1254876,
},
["Research Surplus"] = {
1254877,
1254878,
1254879,
1254880,
},
["[DNT] Riding Yak Pack Aura"] = {
1254881,
},
["Warm Summer Winds"] = {
1254882,
1254961,
1256928,
1256929,
1256930,
1256932,
},
["Hen Holder"] = {
1254883,
},
["[DNT] Riding Yak - Summon"] = {
1254885,
},
["Twilight Slash"] = {
1254886,
1255244,
1255245,
},
["[DNT] Riding Yak - Maintain Summons"] = {
1254887,
1287215,
},
["[DNT] Grab Hen"] = {
1254888,
},
["Twilight's Might"] = {
1254889,
1254890,
},
["[DNT] Hen Hop On"] = {
1254893,
},
["[DNT] Boss Temp Invis"] = {
1254895,
},
["[DNT] Riding Yak - Aura Removals"] = {
1254901,
},
["Gooey"] = {
1254907,
1266464,
},
["Null Zone"] = {
1254908,
1254909,
1256000,
1256013,
1256014,
1256045,
1286512,
1287010,
1287014,
},
["Hen Count"] = {
1254911,
},
["[DNT] Remove Hen Driver Buff Stack"] = {
1254912,
},
["Collect \"The High Exarch\" Painting"] = {
1254913,
},
["Collect \"The Ranger of the Void\" Painting"] = {
1254914,
},
["Collect \"The Harbinger\" Painting"] = {
1254915,
},
["Collect \"The Redeemer\" Painting"] = {
1254916,
},
["[dnt] Crystalline Vessel visuals"] = {
1254917,
},
["[DNT] Riding Hen Anim Replacement"] = {
1254919,
},
["[DNT] Riding Yak - Override"] = {
1254921,
},
["[DNT] Remove Hen Holder"] = {
1254924,
},
["Entropic Bolt"] = {
1254928,
},
["Is Caster"] = {
1254931,
},
["Totemic Call"] = {
1254933,
1254934,
1254948,
},
["Incapacitate"] = {
1254937,
1254938,
},
["[DNT] Ping Nomi"] = {
1254939,
},
["[dnt] Cast Ritual Override Aura"] = {
1254943,
},
["[DNT] Deposit Candy"] = {
1254946,
},
["Casting Ritual Magic"] = {
1254947,
1255180,
},
["Cast Ritual"] = {
1254949,
},
["[DNT] Salute"] = {
1254950,
},
["12.0 Delves - TwilightsBlade02 - V03 - Bound Loa: Xray Vision (Hufton)"] = {
1254952,
},
["Incinerate Roots"] = {
1254955,
},
["Flaming Trickshot"] = {
1254956,
},
["[DNT] Berry Cluster"] = {
1254958,
},
["Catching Up"] = {
1254960,
},
["Berry Pickup"] = {
1254962,
},
["[DNT] Splat Spill"] = {
1255148,
},
["Cosmetic - SitMedium and Talk Breakable [DNT]"] = {
1255149,
},
["[DNT] Berry Splat Spill"] = {
1255150,
},
["[DNT] Trapped Aura"] = {
1255151,
},
["Malicious Ray"] = {
1255152,
1261439,
1278899,
},
["Exit Recap"] = {
1255153,
},
["Exit Catch Up"] = {
1255154,
1255155,
1271820,
},
["Vertical Beam Cosmetic"] = {
1255157,
},
["Voidsated"] = {
1255158,
},
["Mechanical Prototype Panther MK-0"] = {
1255159,
},
["Fount of Shades"] = {
1255161,
1255167,
1255172,
1255444,
},
["Orb Visual [DNT]"] = {
1255162,
},
["Orb Transform [DNT]"] = {
1255163,
1255188,
1255189,
1255190,
1255191,
},
["Time Twist"] = {
1255166,
},
["Explosive Scattershot"] = {
1255170,
1255171,
1255174,
},
["Steel Prototype Panther MK-0"] = {
1255179,
},
["Hanging Bat"] = {
1255182,
},
["Recollection"] = {
1255183,
1255184,
},
["[dnt] Fettered Domanaar Dies"] = {
1255185,
},
["JumpCharge"] = {
1255192,
},
["Bellamy March"] = {
1255193,
},
["Stolen Text"] = {
1255197,
},
["Siphon Mana"] = {
1255199,
1255209,
},
["Beckon Dragonhawk"] = {
1255202,
1255206,
},
["Collect Demonic Storage Chest"] = {
1255212,
},
["Collect Seaworthy Boralus Bell"] = {
1255213,
},
["Collect Dornogal Framed Rug"] = {
1255214,
},
["Collect Stonelight Countertop"] = {
1255215,
},
["Collect Boulder Springs Recliner"] = {
1255216,
},
["Collect Boulder Springs Hot Tub"] = {
1255217,
},
["Obsidian Tempest"] = {
1255218,
},
["Stack of Stolen Text"] = {
1255219,
1255220,
},
["Housing Decor Placeholder"] = {
1255221,
},
["Arena Trap"] = {
1255225,
},
["[DNT] Winter Veil Power Up"] = {
1255232,
1256135,
1262135,
},
["[DNT] Immune to Charging Thornmaw"] = {
1255233,
},
["Berry Impact"] = {
1255234,
},
["[DNT] On Jump Passenger Aura"] = {
1255236,
1277951,
},
["Flamecaller Dragonhawk"] = {
1255237,
1255239,
},
["[DNT] Bee Hive"] = {
1255238,
},
["Starspark Netherdrake"] = {
1255246,
},
["Teleport: Maisara Caverns"] = {
1255247,
},
["Set Keystone Map: Maisara Caverns"] = {
1255252,
},
["[DNT] Remove On Jump Auras"] = {
1255263,
},
["Felscorned Vilebrood Vanquisher"] = {
1255264,
},
["Picking Berries"] = {
1255266,
},
["Incendiary Flames"] = {
1255267,
},
["Bewitched"] = {
1255268,
},
["Catch Up - Return (DNT)"] = {
1255272,
1255273,
},
["[DNT] 1 Hen"] = {
1255274,
},
["[DNT] 2 Hen"] = {
1255275,
},
["[DNT] 3 Hen"] = {
1255276,
},
["Aln-Bound Essence"] = {
1255277,
1255460,
},
["Tangle of Vibrant Vines"] = {
1255278,
1255296,
1255333,
1255357,
1255367,
},
["Radiant Scar"] = {
1255310,
1255389,
1257746,
1277597,
},
["River Rowberry"] = {
1255331,
},
["Gift of the Bloom"] = {
1255332,
},
["haunted"] = {
1255334,
},
["[DNT] - Destroy Items"] = {
1255342,
},
["[DNT]Arakkoa Chakram Weapon Aura"] = {
1255355,
},
["AI Brain - Generic - Spell Visual: Submerge w/ Delay (Hufton)"] = {
1255356,
1286856,
},
["[DNT] Trap Disarmed"] = {
1255364,
},
["Set Keystone Map: Pit of Saron"] = {
1255365,
},
["Teleport: Pit of Saron"] = {
1255366,
},
["Luckydos Carried"] = {
1255369,
1255670,
},
["{DNT} Teleport to Anduin"] = {
1255381,
},
["Void Tether"] = {
1255390,
1269545,
},
["Teleport: Nexus-Point Xenas"] = {
1255391,
},
["12.0.5 Event - Prop Hunt - Furniture - In Scenario"] = {
1255395,
},
["Set Keystone Map: Nexus-Point Xenas"] = {
1255396,
},
["Control Immune"] = {
1255397,
},
["Drop Luckydo"] = {
1255398,
1255400,
1255401,
1255405,
1255406,
1255407,
1255409,
},
["[DNT]On Enter Charge"] = {
1255404,
1255408,
},
["Brawler's Healing Brute Punch"] = {
1255411,
},
["[DNT] Mecha Chicken Boost"] = {
1255412,
},
["12.0.5 Event - Prop Hunt - Furniture - NOT Walking"] = {
1255422,
},
["Set Keystone Map: Magisters' Terrace"] = {
1255430,
},
["Slayer's Felscorned Shrieker"] = {
1255431,
},
["Brawler's Fight Tonic of Strength"] = {
1255432,
},
["Teleport: Magisters' Terrace"] = {
1255433,
},
["Summon Ballista Vehicle"] = {
1255435,
},
["Brawler's Fight Tonic of Agility"] = {
1255439,
},
["Brawler's Fight Tonic of Intellect"] = {
1255440,
},
["Collect Founder's Point Standing Torch"] = {
1255442,
},
["Collect Razorwind Banded Planter"] = {
1255443,
},
["Collect Earthen Etched Throne"] = {
1255445,
},
["Collect Freywold Bench"] = {
1255446,
},
["Collect Dornogal Bookcase"] = {
1255447,
},
["Collect Rambleshire Resting Platform"] = {
1255448,
},
["Feldruid's Scornwing Form"] = {
1255451,
},
["Zealous Hammer"] = {
1255452,
},
["Writhing Dark"] = {
1255454,
1255455,
1255457,
},
["Felscorned Wolfhawk"] = {
1255456,
},
["Archmage's Felscorned Disc"] = {
1255463,
},
["[DNT]Spawn anim"] = {
1255464,
},
["Impending Justice"] = {
1255466,
1255468,
1255469,
},
["Felscorned Grandmaster's Companion"] = {
1255467,
},
["Felscorned Highlord's Charger"] = {
1255471,
},
["High Priest's Felscorned Seeker"] = {
1255475,
},
["Shadowblade's Felscorned Omen"] = {
1255477,
},
["Farseer's Felscorned Tempest"] = {
1255478,
},
["Felscorned Netherlord's Dreadsteed"] = {
1255480,
},
["Felscorned War Wyrm"] = {
1255482,
},
["Flocking Together"] = {
1255483,
1255668,
1255832,
1255833,
1255835,
1255836,
1255837,
},
["Summon Voidwalkers [DNT]"] = {
1255486,
1255487,
1255488,
},
["Collect Fallside Lantern"] = {
1255490,
},
["Collect Freywold Seat"] = {
1255491,
},
["Collect Freywold Table"] = {
1255492,
},
["Collect Dornogal Brazier"] = {
1255493,
},
["Collect Dornogal Hanging Lantern"] = {
1255494,
},
["Collect Dornogal Hanging Sconce"] = {
1255495,
},
["Collect Coreway Sentinel Lamppost"] = {
1255496,
},
["Snow Roller"] = {
1255498,
},
["Kill Credit and Cancel Scene [DNT]"] = {
1255502,
},
["Overwhelming Threat"] = {
1255527,
1255528,
},
["[DNT] Jewelry Equipped"] = {
1255532,
},
["[DNT] Horde - Kun Lai - Climbing Gear"] = {
1255534,
},
["Student's Unfinished Enchantment"] = {
1255535,
1255542,
1255545,
},
["[DNT] Horde - Kun Lai - Collectable Items"] = {
1255536,
},
["[DNT] Horde - Kun Lai - Starter Handhold"] = {
1255537,
},
["12.0 Delves - Lightbloom - NPCs Interact - Ad on Aura: Roar & Cower (Hufton)"] = {
1255538,
},
["[DNT] Alliance - Kun Lai - Climbing Gear"] = {
1255539,
},
["[DNT] Alliance - Kun Lai - Collectable Items"] = {
1255540,
},
["[DNT] Alliance - Kun Lai - Starter Handhold"] = {
1255541,
},
["Flame Projection"] = {
1255547,
},
["[DNT] PDE Reset"] = {
1255548,
},
["Spellcasting Scribble Journal"] = {
1255549,
1255551,
1255552,
},
["Cribbed Ancient Text"] = {
1255553,
1255554,
1255589,
1255590,
},
["[DNT] Thornmaw Path Marker"] = {
1255555,
},
["Is Enforcer"] = {
1255559,
},
["Crusader Storm"] = {
1255567,
},
["Intermission 1"] = {
1255568,
1255571,
},
["Intermission 2"] = {
1255572,
1255573,
},
["Intermission 3"] = {
1255574,
1255575,
},
["Gnashing Void"] = {
1255579,
1255680,
1255683,
},
["Night's Reckoning"] = {
1255580,
1255581,
1255582,
1255583,
1320932,
},
["Nulleaus"] = {
1255592,
1255593,
},
["Umbral Barrage"] = {
1255594,
1255624,
},
["Student Alchemy Experiment"] = {
1255596,
1255597,
1255598,
},
["Radiant Dawn"] = {
1255622,
1255623,
1255627,
},
["Spectral Residue"] = {
1255629,
},
["Moratari's Infinite Wisdom"] = {
1255630,
},
["[DNT] Cosmetic - Diver Suit"] = {
1255631,
},
["[DNT] Summon Domanaar Brute"] = {
1255664,
},
["Cosmetic - Void Teleport Away [DNT]"] = {
1255667,
},
["Thorn Step"] = {
1255669,
1255673,
1255674,
1255675,
1255676,
1255748,
1318772,
},
["Endless March Previs Portal"] = {
1255679,
1285065,
1285069,
},
["12.0 Delves - DevouringHost - Voidwhisperer: Submerge (Hufton)"] = {
1255682,
},
["Protocol of Violence"] = {
1255685,
},
["[DNT] Voidlust - Guarantee next kill"] = {
1255686,
},
["Protocol of Sustenance"] = {
1255687,
},
["Protocol of Predation"] = {
1255688,
},
["[DNT] Massive Smash"] = {
1255689,
},
["Crystalline Upheaval"] = {
1255690,
1255693,
1255695,
1255698,
},
["[DNT] Health Aura - Set to X"] = {
1255694,
},
["Catch Up - TWW - Abandon Wrapper 3 (DNT)"] = {
1255696,
},
["Empower Void Orb"] = {
1255697,
1255908,
1255909,
1257210,
1257211,
1257213,
},
["Void Curse"] = {
1255701,
},
["Pitch Bulwark"] = {
1255702,
1271432,
},
["Call Slime"] = {
1255703,
1255705,
},
["Collect Earthen Chain Wall Shelf"] = {
1255714,
},
["Collect Fallside Storage Tent"] = {
1255715,
},
["Collect Algari Fence"] = {
1255716,
},
["Collect Algari Fencepost"] = {
1255717,
},
["Collect Freywold Fountain"] = {
1255718,
},
["Collect Forgeground Market Bins"] = {
1255719,
},
["Collect Earthen Storage Crate"] = {
1255720,
},
["Collect Meadery Storage Chest"] = {
1255721,
},
["Collect Earthen Contender's Target"] = {
1255722,
},
["Collect Replica Awakening Machine Stasis Pod"] = {
1255723,
},
["Collect Gundargaz Grand Keg"] = {
1255724,
},
["Collect Meadery Storage Barrel"] = {
1255725,
},
["Collect Dried Gilnean Roses"] = {
1255726,
},
["Collect Hyjal Climbing Vine"] = {
1255727,
1262464,
},
["Collect Ancient Zandalari Ritual Scroll"] = {
1255728,
1262465,
},
["Collect Pylon Fragment"] = {
1255729,
1262472,
},
["Collect Inactive Filigree Moon Lamp"] = {
1255730,
},
["Collect Ornamental Proudmoore Anchor"] = {
1255731,
1262476,
},
["Collect Elegant Elven Canopy Bed"] = {
1255732,
},
["Collect Gemmed Elven Chest"] = {
1255733,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_HangingLight01_Unlit.m2"] = {
1255734,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_HangingLight02_Unlit.m2"] = {
1255735,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Special_TargetDummy01.m2"] = {
1255736,
},
["Searing Radiance"] = {
1255738,
1255739,
1258599,
1258603,
1258606,
1273071,
1273072,
1273073,
1276639,
1278092,
},
["Midnight Manifestation"] = {
1255763,
1258744,
1259275,
},
["Hold Speared Fish"] = {
1255769,
},
["Rejected"] = {
1255775,
1255776,
},
["Felscorned Scythe of the Unmaker"] = {
1255777,
},
["[DNT] Arcantina Location Aura"] = {
1255778,
},
["[DNT] On Jump Rocket Chicken"] = {
1255780,
},
["[DNT] Remove On Jump Rocket Chicken"] = {
1255781,
},
["Key to the Arcantina"] = {
1255786,
1255801,
1255802,
1258080,
1258081,
1265364,
},
["Push Rogue Ring [DNT]"] = {
1255792,
1255913,
},
["Push Smuggler Ring [DNT]"] = {
1255794,
1255912,
},
["Push Soothsayer Ring [DNT]"] = {
1255796,
1255914,
},
["[DNT] 11.2.5 - Sound - Rostrum Mount - Panthera - Aura Test"] = {
1255799,
},
["Radiant Sunstone"] = {
1255804,
1255947,
},
["Energized Cores"] = {
1255807,
1255812,
1255818,
},
["[DNT] Orb Pondering"] = {
1255808,
},
["[DNT] Maintain Door Barrier"] = {
1255810,
1255811,
1255815,
1324184,
},
["[DNT] Rocket Chicken Holder"] = {
1255813,
},
["[DNT] On Jump Rocket Aura"] = {
1255814,
},
["Null Beam"] = {
1255819,
1255822,
},
["Channel Fel [DNT]"] = {
1255820,
},
["[DNT]Sun Talon Visual Channel"] = {
1255829,
},
["Fallen King's Corrupted Blades"] = {
1255831,
},
["Carry Fel Basket [DNT]"] = {
1255834,
},
["Festering"] = {
1255844,
},
["Catch Up - TWW - Abandon Wrapper 2 (DNT)"] = {
1255847,
},
["Catch Up - TWW - Abandon Wrapper 1 (DNT)"] = {
1255848,
},
["Catch Up - TWW - Abandon Wrapper 4 (DNT)"] = {
1255849,
},
["Singularity Portal"] = {
1255852,
},
["Emberwing Burn"] = {
1255853,
1255856,
1255857,
},
["Void-Port"] = {
1255858,
},
["Runestone Delivery"] = {
1255859,
1303821,
},
["Collect Reliquary Tent"] = {
1255873,
},
["[DNT] [AUTOGEN] Collect Horde Warlord's Throne - DO NOT USE - new asset here"] = {
1255874,
},
["Collect Horde Warlord's Throne"] = {
1255876,
},
["Collect Bel'ameth Front Door"] = {
1255877,
},
["Collect Lunar Celebrant's Aquarium"] = {
1255878,
},
["Cosmic Missile"] = {
1255879,
},
["Beckoned Slime"] = {
1255880,
},
["Lost (DNT)"] = {
1255882,
},
["Umbral Beam"] = {
1255884,
1255885,
1269935,
1269936,
},
["Oblivion Shell"] = {
1255886,
},
["Void Spawn Portal Spawn in"] = {
1255890,
},
["Dissolve in Beam"] = {
1255892,
1255910,
1255915,
1258162,
},
["Dark Devotion"] = {
1255893,
1255896,
1256352,
},
["Collect Tirisfal Hollow Campfire"] = {
1255900,
},
["Collect Blightfire Candle"] = {
1255901,
},
["Collect Replica Rumbling Wastes Drill Pod"] = {
1255902,
},
["Collect Gundargaz Candelabra"] = {
1255903,
},
["Collect Lunar Celebrant's Cradle"] = {
1255904,
},
["Collect Lunar Celebrant's Wide Pillow Roll"] = {
1255905,
},
["Collect Lunar Celebrant's Pillow Roll"] = {
1255906,
},
["Collect Lunar Celebrant's Privacy Screen"] = {
1255907,
},
["[DNT]Wind Beam"] = {
1255927,
},
["[DNT] Wind Orb"] = {
1255928,
},
["[DNT]Sun Beam"] = {
1255929,
},
["Focus Target"] = {
1255930,
},
["Sun Beam"] = {
1255931,
1255932,
1255933,
1255934,
},
["Kill Procs"] = {
1255940,
},
["[DNT] Mecha Chicken Returned"] = {
1255948,
},
["[DNT] Chicken Passenger Ping (turn-in)"] = {
1255958,
},
["[DNT] Hen Holder Cleanup"] = {
1255959,
},
["[DNT] Chains Visual"] = {
1255963,
},
["[DNT] Chicken Jump Charge"] = {
1255965,
},
["Memory of Frost"] = {
1255967,
},
["Scythe of the Unmaker"] = {
1255968,
1255977,
},
["TWW Lost Teleport - Dalaran (DNT)"] = {
1255970,
},
["Prop Hunt - Furniture - Found"] = {
1255974,
},
["[DNT] Death Explosion"] = {
1255980,
},
["TWW Lost Teleport - Khaz Algar Beach (DNT)"] = {
1255981,
},
["Remove Lost (DNT)"] = {
1255982,
},
["TWW Lost Teleport - Dornogal (DNT)"] = {
1255983,
},
["Untangle the Roots"] = {
1255985,
},
["Collect Lunar Celebrant's Ornate Vanity"] = {
1255991,
},
["Collect Lunar Celebrant's Compact"] = {
1255992,
},
["Collect Lunar Celebrant's Bamboo Canister"] = {
1255993,
},
["Collect Lunar Celebrant's Tea Tray"] = {
1255994,
},
["Collect Lunar Celebrant's Teacup"] = {
1255995,
},
["Collect Lunar Celebrant's Teapot"] = {
1255996,
},
["Collect Lunar Celebrant's Tea Set"] = {
1255997,
},
["Collect Lunar Celebrant's Vase with Maple Branch"] = {
1255998,
},
["TWW Lost Teleport - Ringing Deeps (DNT)"] = {
1255999,
},
["Darkstride"] = {
1256005,
1256006,
1256042,
1256132,
1286327,
},
["Shadewall Jaunt"] = {
1256007,
},
["Unyielding Spirit"] = {
1256016,
},
["Null Zone Periodic"] = {
1256017,
1257329,
},
["[DNT] Kafanated Flier - Aura Removals"] = {
1256018,
},
["[DNT] Kafanated Gryphon - Summon 01"] = {
1256019,
},
["[DNT] Kafanated Gryphon - Maintain Summons 01"] = {
1256020,
},
["Reckless Fervor"] = {
1256021,
1256540,
},
["TWW Lost Teleport - Hallowfall (DNT)"] = {
1256023,
},
["[DNT] Kafanated Gryphon - Summon 02"] = {
1256024,
},
["[DNT] Kafanated Gryphon - Maintain Summons 02"] = {
1256025,
},
["Terrifying Power"] = {
1256027,
1293726,
},
["[DNT] Tank Visual"] = {
1256028,
},
["Lurking Visions"] = {
1256031,
},
["Breath Meter - Decrease by X"] = {
1256033,
},
["Breath Meter - Decrease by 5"] = {
1256036,
},
["Null Void"] = {
1256040,
},
["[DNT] Barrel Roll Aura"] = {
1256046,
},
["Time Distortion"] = {
1256048,
},
["Risen Slayer"] = {
1256049,
},
["Trap: Sands of Time"] = {
1256050,
},
["Void Hole"] = {
1256051,
1256131,
1256160,
1256162,
1256164,
1256165,
1256167,
},
["Take Photo"] = {
1256054,
},
["Scoped Max Falcon Stealth 90"] = {
1256056,
1256057,
1269952,
},
["Rending Gore"] = {
1256059,
1260754,
},
["12.0 Delves - TwilightsBlade02 - V03 - Totem: Interact (Hufton)"] = {
1256060,
},
["[DNT] Player Count Threshold 01"] = {
1256062,
},
["Ensemble: Sargerei Commander's Felscorned Regalia"] = {
1256063,
},
["Ensemble: Sargerei Commander's Lightbound Regalia"] = {
1256064,
},
["Ensemble: Sargerei Commander's Hellforged Regalia"] = {
1256065,
},
["Ensemble: Sargerei Commander's Voidscarred Regalia"] = {
1256066,
},
["[DNT] Player Count Threshold 02"] = {
1256067,
},
["[DNT] Player Count Threshold 03"] = {
1256068,
},
["[DNT] Player Count Threshold 04"] = {
1256069,
},
["[DNT] Player Count Threshold 05"] = {
1256070,
},
["Harpoon Rope Finale"] = {
1256071,
1256098,
},
["[DNT] Player Count Threshold 01 - Cancel"] = {
1256072,
},
["[DNT] Player Count Threshold 02 - Cancel"] = {
1256073,
},
["[DNT] Player Count Threshold 03 - Cancel"] = {
1256074,
},
["[DNT] Player Count Threshold 04 - Cancel"] = {
1256075,
},
["[DNT] Player Count Threshold 05 - Cancel"] = {
1256076,
},
["General Trigger 1 [DNT]"] = {
1256077,
},
["Wagon Explode - Instakill [DNT]"] = {
1256080,
},
["Sign of the Shadowlands"] = {
1256081,
},
["Ping Camera Spot (DNT)"] = {
1256085,
},
["Dummy - Vehicle Alive [DNT]"] = {
1256087,
},
["Spawn Clutter Props"] = {
1256089,
},
["TWW Lost Teleport - Azj'kahet: The Reckoning (DNT)"] = {
1256090,
},
["[DNT] Score - Catch Rating"] = {
1256091,
},
["TWW Lost Teleport - Azj'kahet: Weaver's Lair (DNT)"] = {
1256092,
},
["Shadowveil Annihilation"] = {
1256093,
1256107,
1256108,
1256747,
1256764,
1256766,
1256777,
1289670,
},
["[DNT] Panther Mount - Goblin - Helm - Flames"] = {
1256096,
},
["Draining Power"] = {
1256097,
},
["[DNT] Panther Mount - Goblin - Audio"] = {
1256101,
},
["[DNT] Panther Mount - Goblin - Saddle - Flames"] = {
1256102,
},
["[DNT] Panther Mount - Goblin - Saddle - Coils"] = {
1256103,
},
["[DNT] Panther Mount - Goblin - Saddle - Amp"] = {
1256104,
},
["TWW Lost Teleport - Hallowfall Scenario Start (DNT)"] = {
1256109,
},
["Illusion: Felshatter"] = {
1256110,
},
["Delectable Treat"] = {
1256111,
},
["Diver - CANCEL/RESET Points"] = {
1256113,
1280630,
},
["[DNT] Panther Mount - Iron Horde - Audio"] = {
1256117,
},
["[DNT] Panther Mount - Iron Horde - Nape - Flames"] = {
1256120,
},
["[DNT] Panther Mount - Iron Horde - Saddle - Engine"] = {
1256122,
},
["{DNT} Teleport to Rookery Quest"] = {
1256123,
},
["Thinking about Eating"] = {
1256127,
},
["Reset Custom Data [DNT]"] = {
1256129,
},
["Icy Presence"] = {
1256134,
},
["Sit + Hold Coffee [DNT]"] = {
1256137,
},
["Ensemble: Tideskorn Hunter's Munitions"] = {
1256149,
},
["Ensemble: Windrunner Quivers"] = {
1256152,
},
["Arsenal: Arms of the Felforged Knight"] = {
1256156,
},
["Ensemble: Mantles of the Nightwell"] = {
1256159,
},
["12.0 Delves - TwilightsBlade02 - V03 - Totem: Destroy (Hufton)"] = {
1256163,
},
["Intimidating Visage"] = {
1256169,
},
["Eccentro-Magic Pulse"] = {
1256171,
1266042,
},
["Umbral Rage"] = {
1256174,
1256180,
},
["12.0.5 Event - Prop Hunt - Hider - Exit"] = {
1256175,
},
["[DNT] Energize Glorp"] = {
1256176,
},
["[DNT] Gloopness"] = {
1256177,
},
["Motionless"] = {
1256188,
1284069,
},
["End Dive"] = {
1256190,
1256191,
1256211,
1259738,
1276961,
},
["Leyline Focuser Outline"] = {
1256195,
},
["Motion"] = {
1256196,
},
["[DNT] Mark 11.2 Chapter 2 pre rep buff completion"] = {
1256199,
},
["[DNT] Mark 11.2 Chapter 4 pre rep buff completion"] = {
1256200,
},
["[DNT] Fixup - Grant K'aresh Rep"] = {
1256202,
},
["Diver - CANCEL AURAS"] = {
1256203,
},
["Prop Hunt - Get Furniture - Dining Chair"] = {
1256206,
},
["Install Leyline Focuser"] = {
1256207,
},
["[DNT] Wound Cosmetic 01"] = {
1256209,
},
["Carrying Ley Line Focuser"] = {
1256212,
},
["[dnt] 12.0 Z4 - Local 05 - Q02 - Quest complete"] = {
1256213,
},
["[DNT] WV- Cannot Damage Tree"] = {
1256215,
},
["Exit - Confirmation Prompt"] = {
1256221,
},
["Breath Meter - Increase by X"] = {
1256226,
},
["Sun's Ember"] = {
1256237,
1256244,
1256271,
1256315,
},
["Ick and Krick"] = {
1256246,
},
["[DNT] Port to K'aresh"] = {
1256249,
1271987,
1282167,
1282168,
},
["[DNT] Harbinger Conversation"] = {
1256250,
},
["[DNT] Harbinger Cover"] = {
1256251,
},
["[DNT] Harbinger Delay"] = {
1256252,
},
["[DNT] Mark 11.2 Chapter 1 pre rep buff completion"] = {
1256253,
},
["[DNT] Mark 11.2 Chapter 3 pre rep buff completion"] = {
1256254,
},
["Saronite Carrier"] = {
1256255,
},
["Ritual Barrier"] = {
1256261,
1289227,
1289228,
1289626,
},
["{DNT} Teleport to Kill A Queen"] = {
1256262,
},
["[DNT] Spawn Present Stealer"] = {
1256263,
},
["[DNT]  About the Radiant Song Conversation"] = {
1256264,
},
["[DNT] Spawn Present Stealer Jump Loc"] = {
1256265,
},
["TWW Lost Teleport - Undermine Start (DNT)"] = {
1256266,
},
["Unholy Rupture"] = {
1256267,
1256323,
1256327,
},
["[DNT] Accept Quest Credit - Legion Remix - Death Knight Optional Recruit Accept Cover"] = {
1256269,
},
["Deadly Venom"] = {
1256273,
1297338,
1297422,
1315732,
},
["[DNT] Present - Shader"] = {
1256274,
},
["TWW Lost Teleport - K'aresh Start (DNT)"] = {
1256275,
},
["Recovered Stolen Present"] = {
1256277,
1272280,
},
["[DNT] Present - Player Returning - Interact"] = {
1256284,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_RopeHanging03_NonAnimated.m2"] = {
1256285,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_RopeHanging06_NonAnimated.m2"] = {
1256286,
1262493,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_StringlightsHanging03_NonAnimated.m2"] = {
1256287,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_Spear01.m2"] = {
1256289,
},
["Collect Purified Crude Axe"] = {
1256290,
},
["Collect Revered Deepstone Table"] = {
1256291,
},
["[DNT] [AUTOGEN] Collect 12PM_Primitive_Furniture_Bed01.m2"] = {
1256292,
},
["Embrace the End"] = {
1256294,
1256309,
},
["Mass Acceleration"] = {
1256295,
},
["Over-infused"] = {
1256299,
},
["Massive Fel Detonation"] = {
1256300,
},
["Voidfall Meteor"] = {
1256303,
1256304,
1256305,
1256306,
1266127,
},
["[DNT] Completed Home Purchase"] = {
1256314,
},
["Nulltide"] = {
1256317,
1256318,
1256629,
},
["[DNT] Dropping Berries"] = {
1256321,
},
["[DNT] Spawn Stolen Red Present"] = {
1256326,
},
["[DNT] Present - Cannot Spawn More Enemies"] = {
1256328,
},
["Drop Berry"] = {
1256329,
},
["Exit Exile's Reach (DNT)"] = {
1256330,
},
["[DNT] Arrival in Dornegal/Coreway Conversation"] = {
1256332,
},
["Necromancy"] = {
1256333,
1256385,
},
["Spawn Berry"] = {
1256335,
},
["[DNT] Talking Head: Scenario C4 S1"] = {
1256337,
},
["[DNT] Init Objective"] = {
1256339,
},
["[DNT]  Post echoes of compassion/Pre-Rookery Conversation"] = {
1256343,
},
["[DNT] Talking Head: Scenario C5 S1"] = {
1256346,
},
["[DNT] Post Rookery Nerubian attack conversation"] = {
1256347,
},
["[DNT] Test Knockback"] = {
1256348,
1256349,
},
["[DNT] Talking Head: Scenario C3 S1"] = {
1256350,
},
["Emptiness of the Void"] = {
1256351,
1280086,
},
["World Killer"] = {
1256353,
1256616,
1256617,
1256618,
1256619,
1266123,
},
["Undead Eruption"] = {
1256354,
1256356,
1256357,
1256378,
1256381,
1256382,
1256383,
},
["Imploding Strike"] = {
1256355,
1280087,
},
["Devouring Essence"] = {
1256358,
1256359,
1280088,
},
["[DNT] To Taelloch"] = {
1256361,
},
["[DNT] Next Move/Find the Foreman"] = {
1256362,
},
["[DNT] Highspeakers Secret/Into the Machine"] = {
1256363,
},
["Jagged Rip"] = {
1256366,
},
["[DNT] Kill Credit for Flier Riding"] = {
1256373,
},
["[DNT] Kill Credit for Yak Riding"] = {
1256374,
},
["[DNT] Kill Credit for Lost Luckydos"] = {
1256375,
},
["[DNT] Overkafanated Flier - Override"] = {
1256376,
},
["Auspicious Pixiu"] = {
1256380,
},
["Bathed In Light"] = {
1256384,
},
["Mortal Tear"] = {
1256388,
1312082,
},
["Chains Beam"] = {
1256390,
},
["The Eternal Egg"] = {
1256391,
},
["Rift Sealing"] = {
1256395,
},
["Add NYI 12PH_Opulent_INE01_Partition_Pillar.wmo to storage"] = {
1256398,
},
["Add NYI 12PH_Opulent_INE01_Partition_W_L.wmo to storage"] = {
1256399,
},
["Add NYI 12PH_Opulent_INE01_Partition_W_S.wmo to storage"] = {
1256400,
},
["Add NYI 12PH_Opulent_INE01_Partition_W_L_Arch.wmo to storage"] = {
1256401,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_IBE01_Partition_W_L.wmo to storage"] = {
1256402,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_IBE01_Partition_W_S.wmo to storage"] = {
1256403,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Bench_Short01.m2 to storage"] = {
1256404,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Bench_Short01_NoCloth.m2 to storage"] = {
1256405,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Shelf_Tall01.m2 to storage"] = {
1256406,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Decor_CrystalBall01.m2 to storage"] = {
1256407,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Decor_HangingBanner03.m2 to storage"] = {
1256408,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Crafting_Forge01.m2 to storage"] = {
1256409,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Decor_DraperySet03_Small.m2 to storage"] = {
1256410,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_INE01_Partition_Pillar.wmo - DO NOT USE - unfinished"] = {
1256411,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_INE01_Partition_W_L.wmo - DO NOT USE - unfinished"] = {
1256412,
},
["Add [DNT] [AUTOGEN] 12RU_Rutaani_Decor_Fountain01.m2 to storage"] = {
1256413,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_INE01_Partition_W_S.wmo - DO NOT USE - unfinished"] = {
1256414,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Navigation_FenceCapper01.m2 to storage"] = {
1256415,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_INE01_Partition_W_L_Arch.wmo - DO NOT USE - unfinished"] = {
1256416,
},
["Add [DNT] [AUTOGEN] 12TR_Amani_Ritual_Sarcophagus03.m2 to storage"] = {
1256417,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_IBE01_Partition_W_L.wmo - DO NOT USE - duplicate"] = {
1256418,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Decor_WallShelf02.m2 to storage"] = {
1256419,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_IBE01_Partition_W_S.wmo - DO NOT USE - duplicate"] = {
1256420,
},
["Flesh Part"] = {
1256553,
1256560,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Decor_Jug01.m2 to storage"] = {
1256421,
},
["Add [DNT] [AUTOGEN] 12RU_Rutaani_Decor_Fountain01_LightBloom.m2 to storage"] = {
1256422,
},
["Add [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporePod01_LightBloom.m2 to storage"] = {
1256423,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone01.m2 to storage"] = {
1256424,
},
["Add [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporePod01.m2 to storage"] = {
1256425,
},
["Add [DNT] [AUTOGEN] 12TR_Amani_Ritual_Sarcophagus01.m2 to storage"] = {
1256426,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Decor_WallShelf01.m2 to storage"] = {
1256427,
},
["Add [DNT] [AUTOGEN] 12TR_Amani_Ritual_Sarcophagus02.m2 to storage"] = {
1256428,
},
["Add [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporeContainer01_Lightbloom.m2 to storage"] = {
1256429,
},
["Collect Elegant Covered Bench"] = {
1256430,
},
["Add [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporeContainer01.m2 to storage"] = {
1256431,
},
["Collect Elegant Carved Bench"] = {
1256432,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Chair_Dining_Medium01.m2 to storage"] = {
1256433,
},
["Collect Grand Elven Bookcase"] = {
1256434,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone04.m2 to storage"] = {
1256435,
},
["Collect Replica Sky's Hope"] = {
1256436,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone05.m2 to storage"] = {
1256437,
},
["[DNT] [AUTOGEN] Collect 11WE_WildElves_Decor_HangingBanner03.m2"] = {
1256438,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone02.m2 to storage"] = {
1256439,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Crafting_Forge01.m2 - DUPLICATE do not use"] = {
1256440,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone03.m2 to storage"] = {
1256441,
},
["Collect Bound Silvermoon Drapes"] = {
1256442,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Desk01.m2 to storage"] = {
1256443,
},
["Collect Veilroot Fountain"] = {
1256444,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Shelf_Short01.m2 to storage"] = {
1256445,
},
["Add [DNT] [AUTOGEN] 12PM_Primitive_Furniture_Table01.m2 to storage"] = {
1256446,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Navigation_FenceCapper01.m2 - DUPLICATE do not use"] = {
1256447,
},
["Collect Unearthed Amani Sarcophagus Lid"] = {
1256448,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Bench_Exterior01.m2 to storage"] = {
1256449,
},
["Collect Leather-Bound Haranir Wall Shelf"] = {
1256450,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Decor_IncenseBurner01.m2 to storage"] = {
1256451,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_Jug01.m2"] = {
1256452,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_Chair01.m2 to storage"] = {
1256453,
},
["Collect [DNT] [AUTOGEN] 12RU_Rutaani_Decor_Fountain01_LightBloom.m2"] = {
1256454,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_FancyChair01.m2 to storage"] = {
1256455,
},
["Collect [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporePod01_LightBloom.m2"] = {
1256456,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Storage_Barrel01.m2 to storage"] = {
1256457,
},
["Spiny Leap"] = {
1256458,
1256510,
1259110,
1289606,
1289607,
1289608,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone01.m2"] = {
1256459,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Storage_Barrel01_Open.m2 to storage"] = {
1256460,
},
["Collect Rutaani Sporepod"] = {
1256461,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Navigation_Fence01.m2 to storage"] = {
1256462,
},
["Collect Ritual-Cursed Sarcophagus"] = {
1256463,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_Chandelier01.m2 to storage"] = {
1256464,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_WallShelf01.m2"] = {
1256465,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_Bed01.m2 to storage"] = {
1256466,
},
["Collect Unearthed Amani Sarcophagus Base"] = {
1256467,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging04.m2 to storage"] = {
1256468,
},
["Collect [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporeContainer01_Lightbloom.m2"] = {
1256469,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone06.m2 to storage"] = {
1256470,
},
["Collect [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporeContainer01.m2"] = {
1256471,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Decor_MagicalItem01.m2 to storage"] = {
1256472,
},
["Collect Small Elegant Padded Chair"] = {
1256473,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Navigation_Signpost01.m2 to storage"] = {
1256474,
},
["Collect Masterful Sin'dorei Gravestone"] = {
1256475,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Navigation_Signpost02.m2 to storage"] = {
1256476,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone05.m2"] = {
1256477,
},
["Collect Sin'dorei Honor Stone"] = {
1256479,
},
["Collect Diamond Honor Stone"] = {
1256482,
},
["Collect Elegant Elven Desk"] = {
1256484,
},
["Collect Carved Elven Bookcase"] = {
1256487,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Furniture_Table01.m2"] = {
1256488,
},
["Collect Grand Elven Bench"] = {
1256489,
},
["Collect Sunsmoke Censer DEPRECATED DONT USE"] = {
1256490,
},
["Collect Embroidered Sunfury Chair"] = {
1256491,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_FancyChair01.m2 - DUPLICATE do not use"] = {
1256492,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Storage_Barrel01.m2 - DUPLICATE do not use"] = {
1256493,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Storage_Barrel01_Open.m2"] = {
1256494,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Navigation_Fence01.m2 - DUPLICATE do not use"] = {
1256495,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_Chandelier01.m2 - DUPLICATE do not use"] = {
1256496,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_Bed01.m2 - DUPLICATE do not use"] = {
1256497,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging04.m2 - DUPLICATE do not use"] = {
1256498,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone06.m2"] = {
1256499,
},
["Collect Rootbound Vat"] = {
1256500,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Navigation_Signpost01.m2"] = {
1256501,
},
["Collect Harandar Signpost"] = {
1256502,
},
["SL Timewalking Marker"] = {
1256509,
1256517,
},
["Shadow Communication"] = {
1256512,
1256592,
},
["[DNT] Ringing Deeps Ending"] = {
1256516,
},
["Poisonous Spit"] = {
1256518,
},
["Consuming Laceration"] = {
1256519,
1256527,
},
["Depthdiver's Used Tank"] = {
1256521,
},
["Curse of Hesitation"] = {
1256526,
},
["Disrupting Whine"] = {
1256528,
},
["[DNT] To Mereldar"] = {
1256529,
},
["[DNT] Pre Rise of the Reckoning"] = {
1256532,
},
["Shadowlands Timewalking Marker"] = {
1256534,
},
["[DNT] to the Weaver's lair conversation"] = {
1256536,
},
["[DNT] back to Dornegal conversation"] = {
1256541,
},
["[dnt] artist loop - painting actively"] = {
1256542,
},
["Flesh Giant Part"] = {
1256545,
1256585,
},
["Lightblessed Bolt"] = {
1256546,
1256559,
},
["Shadow Laceration"] = {
1256547,
},
["Collapse Matter"] = {
1256555,
1256580,
},
["Towering"] = {
1256567,
1256568,
1256569,
1256570,
1256571,
1256578,
1256582,
1256583,
},
["Slurp Brew"] = {
1256575,
},
["Forbidden Sacrifice"] = {
1256576,
},
["Collect Thalassian Chest"] = {
1256587,
},
["Collect Astalor's Hookah"] = {
1256588,
},
["Collect 590 Quel'Lithien Red Display Bottle"] = {
1256589,
},
["Collect Thalassian Academy Dictation Device"] = {
1256590,
},
["Collect Sin'dorei Wine Display"] = {
1256591,
},
["Collect Goldshire Wardrobe"] = {
1256595,
},
["Collect Iskaaran Open-Air Tent"] = {
1256596,
},
["Collect Iskaaran Smith's Anvil"] = {
1256597,
},
["Collect Iskaaran Cookpot"] = {
1256598,
},
["Collect Iskaaran Hanging Lampfish"] = {
1256599,
},
["Collect Iskaaran Hanging Lantern"] = {
1256600,
},
["Collect Iskaaran Standing Lantern"] = {
1256601,
},
["Collect Tuskarr Meditative Incense Burner"] = {
1256602,
},
["Collect Tuskarr Crabber's Basket"] = {
1256603,
},
["Collect Fur-Adorned Iskaaran Worktable"] = {
1256604,
},
["Collect Tuskarr Postbag"] = {
1256605,
},
["Collect Finned Iskaaran Teapot"] = {
1256606,
},
["Collect Iskaaran Charcuterie Board"] = {
1256607,
},
["Collect Big Kinook's Legendary Soup Pot"] = {
1256608,
},
["Collect Arch of Iskaara"] = {
1256609,
},
["Collect Scarred Orcish Spear"] = {
1256610,
},
["Collect Clefthoof Hide Rug"] = {
1256611,
},
["Collect Weathered History of the Warchiefs"] = {
1256612,
},
["Collect Sandy Vulpera Tapestry"] = {
1256613,
},
["Collect Lush Garden Butterfly Sconce"] = {
1256614,
},
["Collect Spring Blossom Wreath"] = {
1256615,
},
["Arsenal: Mo'arg Swords"] = {
1256620,
},
["Arsenal: Bone Scythes"] = {
1256623,
},
["Arsenal: Immortal Maces"] = {
1256624,
},
["Arsenal: Mo'arg Hornmaces"] = {
1256625,
},
["Arsenal: Gems of the Lightforged Draenei"] = {
1256626,
},
["[DNT] Boss Weapon"] = {
1256627,
},
["Menacing Rush"] = {
1256630,
},
["Kill Credit: Defenses Placed (DNT)"] = {
1256632,
},
["Contender Tuktuk"] = {
1256637,
},
["Contender Ziny"] = {
1256639,
},
["Vampiric Puncture"] = {
1256640,
1297863,
},
["Contender Brakko"] = {
1256642,
},
["[DNT] Ansurek 2.5d"] = {
1256659,
},
["[DNT] Ansurek Story mode conversation"] = {
1256675,
},
["Cobalt Phase-Hunter"] = {
1256677,
},
["[DNT] Beckon Chicken-holding player"] = {
1256679,
},
["[DNT] Chicken Turn-In Ping"] = {
1256680,
},
["Alnstorm"] = {
1256681,
1256684,
},
["Consumer of Champions"] = {
1256685,
},
["Everlasting Rock"] = {
1256686,
},
["Arcane Devour"] = {
1256691,
1256693,
},
["Find Lumber"] = {
1256697,
},
["[DNT] Timerunner's Might"] = {
1256699,
},
["12.0.5 Event - Prop Hunt - Location Bunny - Put a controller here!"] = {
1256700,
},
["[DNT] Legion Remix Dungeon Start"] = {
1256701,
},
["[DNT] Cancel Delivery Aura"] = {
1256715,
},
["[DNT] Void Assaults - System - Major Attack Eligible"] = {
1256718,
1292148,
1298074,
},
["[DNT] Pre Boardroom Cinematic"] = {
1256719,
},
["[DNT] Post Boardroom Cinematic"] = {
1256720,
},
["[DNT]Paladins Full Energy (165 sec)"] = {
1256722,
},
["Launch Thrall"] = {
1256723,
1256725,
1256726,
1256735,
},
["[DNT] To K'aresh Conversation"] = {
1256724,
},
["[DNT] To Reshii Ribbons Conversation"] = {
1256728,
},
["DNT - Kill Credit"] = {
1256731,
},
["[DNT] More Reshii Ribbons Conversation"] = {
1256733,
},
["Ready to Work!"] = {
1256736,
},
["Resonant Agony"] = {
1256737,
},
["Event Time - Calculate in Script"] = {
1256738,
1256767,
},
["Reset Custom Hunt [DNT]"] = {
1256742,
},
["[DNT] Manipulated Wastelander Conversation"] = {
1256745,
},
["Murderous Lunge"] = {
1256749,
1256757,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area - Waiting Room"] = {
1256752,
},
["[DNT] Like a Knife Through Aether Conversation"] = {
1256756,
},
["[DNT] Epilogue Conversation"] = {
1256768,
},
["Empower Anguish"] = {
1256771,
1256776,
1270993,
1270995,
},
["[DNT] Tree A - Present Marker"] = {
1256789,
},
["Undreamt God's Oozing Vestige"] = {
1256790,
},
["Template - Trinket - Use"] = {
1256791,
},
["[DNT] Present - Returned - Reward"] = {
1256794,
},
["Aln'sharan's Blessing"] = {
1256798,
},
["Aln'sharan's Gift"] = {
1256801,
},
["[DNT] Present - Present Stealer - Visual"] = {
1256803,
},
["Ensemble: World-Defiler's Battle Armor"] = {
1256805,
},
["Collect Short Wooden Cabinet"] = {
1256806,
},
["Collect Coal-Fired Stovetop"] = {
1256807,
},
["Collect Sturdy Wooden Washbasin"] = {
1256808,
},
["Collect Sturdy Wooden Bathtub"] = {
1256809,
},
["Ensemble: Zealous Felslingers Battle Armor"] = {
1256810,
},
["[DNT] Carry Lightwood"] = {
1256812,
},
["[DNT] Summon Dragonhawk Vehicle"] = {
1256815,
},
["Collect Banner of the Ebon Blade"] = {
1256817,
},
["Collect Artisanal Display Tent"] = {
1256818,
},
["Collect Eversong Crystal Glass"] = {
1256819,
},
["Collect 590 Quel'Lithien Red"] = {
1256820,
},
["Collect \"Silvermoon in Summer\" Painting"] = {
1256821,
},
["Collect \"The Last Day of the Semester\" Painting"] = {
1256822,
},
["Collect \"A Bridge Over Calm Waters\" Painting"] = {
1256823,
},
["Collect \"Family Portrait\" Painting"] = {
1256824,
},
["Collect \"Brunch and a Book\" Unframed Painting"] = {
1256825,
},
["Collect \"Eversong in Bloom\" Painting"] = {
1256826,
},
["Collect \"Nature's Strength\" Painting"] = {
1256827,
},
["Collect \"River's Protectors\" Unframed Painting"] = {
1256828,
},
["Collect \"Isolation\" Unframed Painting"] = {
1256829,
},
["Collect \"The Fallen Protectors\" Unframed Painting"] = {
1256830,
},
["Collect \"Autumnal Eversong\" Unframed Painting"] = {
1256831,
},
["Collect \"Reclamation\" Unframed Painting"] = {
1256832,
},
["Collect \"Brunch and a Book\" Painting"] = {
1256833,
},
["Collect \"Autumnal Eversong\" Painting"] = {
1256834,
},
["Collect \"Isolation\" Painting"] = {
1256835,
},
["Collect \"Reclamation\" Painting"] = {
1256836,
},
["Collect \"The Light Blooms\" Painting"] = {
1256837,
},
["Collect \"The Fallen Protectors\" Painting"] = {
1256838,
},
["Collect \"River's Protectors\" Painting"] = {
1256839,
},
["Teleport - String ID [DNT]"] = {
1256840,
},
["[DNT] Berserker Control Metal"] = {
1256847,
1279132,
},
["[DNT] Domanaar Shackles"] = {
1256848,
},
["Taxi Node: Sunkiller Sanctum"] = {
1256854,
},
["Douse Self"] = {
1256857,
},
["Swift"] = {
1256859,
1269651,
},
["Dispelling Focus"] = {
1256860,
1269649,
},
["Dispelling Leap"] = {
1256861,
1256885,
1269650,
},
["Anti-Magic Arrow"] = {
1256862,
1257283,
1269652,
},
["Clockwork Sentinel"] = {
1256863,
1269654,
},
["Near Found Furniture"] = {
1256866,
},
["Fathom-Tested Tank"] = {
1256868,
},
["Nalorakk's Breath Tank"] = {
1256869,
},
["Reinforced Joints"] = {
1256871,
},
["Depth Grease"] = {
1256872,
},
["Pahk Trench Fins"] = {
1256873,
},
["[DNT] Event End"] = {
1256877,
},
["[DNT] Spec Changed"] = {
1256879,
},
["Agonizing Exhaustion"] = {
1256881,
1257015,
1257016,
1261028,
1261030,
},
["Dispelling Blaze"] = {
1256882,
},
["Template - Trinket - Passive Cover"] = {
1256889,
},
["Discordant Mist"] = {
1256890,
},
["Celestial Wrath"] = {
1256894,
},
["Gaze of the Alnseer"] = {
1256896,
},
["Seal Crate"] = {
1256898,
},
["[DNT] Void Portal Visuals"] = {
1256902,
},
["[DNT] Void Fissure - Periodic Summon Aura"] = {
1256920,
},
["Corespark Overload"] = {
1256921,
1257053,
1257126,
1276209,
},
["[DNT] Void Fissure - Summon Creature"] = {
1256923,
},
["Shipment"] = {
1256924,
1256925,
},
["Bristle Burst"] = {
1256933,
1256934,
},
["Flanked"] = {
1256938,
},
["Player Leap [DNT]"] = {
1256954,
},
["Arcane Leap [DNT]"] = {
1256960,
},
["Make Delivery!"] = {
1256975,
1257007,
1257051,
1257060,
1257062,
},
["[DNT] Void Fissure - Cancel Summoning Aura"] = {
1256994,
},
["Deliver Crate!"] = {
1256997,
},
["[DNT] Disable AI Brain"] = {
1256998,
},
["[DNT] Enable AI Brain"] = {
1256999,
},
["Shadow Leap [DNT]"] = {
1257000,
},
["[DNT] Yak Destination Spell Visuals"] = {
1257003,
},
["Wounded Artist"] = {
1257004,
1257096,
},
["[DNT] Riding Yak - Destination Reached"] = {
1257005,
},
["Active Spores"] = {
1257006,
},
["[DNT] Bubble Attack Target Finder (DELETE ME)"] = {
1257008,
},
["Prop Hunt - Get Furniture - Blood Elf Chair"] = {
1257009,
},
["Prop Hunt - Get Furniture - Armillary Chair"] = {
1257012,
},
["Corrupting Lightwood"] = {
1257054,
},
["Calamitous Carrion"] = {
1257058,
},
["Corespark Conduit"] = {
1257063,
1265319,
},
["Shine of the Righteous"] = {
1257064,
1257066,
},
["Starshard Whelpling"] = {
1257069,
},
["Collect Sandy Vulpera Banner"] = {
1257070,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_WeaponRack01.m2"] = {
1257071,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_WeaponRack01_Empty.m2"] = {
1257072,
},
["Collect Purified Crude Hammer"] = {
1257073,
},
["Collect Fresh Canvas"] = {
1257074,
},
["Collect \"The Light Blooms\" Unframed Painting"] = {
1257075,
},
["Venom Weapons [DNT]"] = {
1257076,
},
["Collect Open Sturdy Wooden Crate"] = {
1257077,
},
["Corespark Surge"] = {
1257078,
1257079,
1257091,
1262499,
1265332,
1265334,
1284664,
},
["Convalescent Carrion"] = {
1257081,
},
["Molten Exhaust"] = {
1257084,
1257086,
},
["Consuming Miasma"] = {
1257085,
1257087,
1258202,
1272102,
},
["Necrotic Wave"] = {
1257088,
},
["[DNT]Throw Meat"] = {
1257089,
},
["Lingering Miasma"] = {
1257093,
1258192,
1276611,
},
["Confirmed Kill"] = {
1257095,
},
["Empty Tray [DNT]"] = {
1257098,
},
["Erratic Zap"] = {
1257099,
1257105,
},
["Circuit Sense"] = {
1257100,
},
["Sullen Shadowball"] = {
1257104,
1260831,
},
["Skirmishing"] = {
1257107,
},
["Anguish [DNT]"] = {
1257111,
},
["[DNT] Mechagon Jump Pad [normal]"] = {
1257131,
},
["[DNT] Mechagon Jump Pad"] = {
1257132,
},
["[DNT] Jump Pad Fire Visual"] = {
1257133,
},
["[DNT] Jump Pad Object Summon"] = {
1257134,
},
["[DNT] Jump Pad Trigger Aura [normal]"] = {
1257135,
},
["[DNT] Spawn Aura"] = {
1257136,
1316732,
1322501,
},
["Vile Potatoad"] = {
1257161,
1257163,
1257164,
},
["Luckydo Pickup"] = {
1257162,
},
["[DNT] Update Luck Stacks"] = {
1257165,
},
["Add A Farewell to Arms Decor Rewards to storage"] = {
1257166,
},
["Sunken Relic"] = {
1257171,
1257184,
1257185,
},
["[DNT] Summon Drust Native Female"] = {
1257173,
1257205,
},
["[DNT] Summon Drust Realm Monster"] = {
1257174,
1257201,
1321036,
},
["Shade Manifestation"] = {
1257175,
1257197,
1318256,
1318258,
1318281,
1321031,
},
["[DNT] Wave Listener Aura"] = {
1257176,
},
["Insignia of the Broken Isles"] = {
1257179,
},
["Cancel Stay a While and Listen"] = {
1257182,
},
["[DNT] Summon Maw Shade"] = {
1257194,
1318257,
1318259,
1318282,
1321032,
},
["[DNT] Summon Wicker Man"] = {
1257198,
1318236,
1318240,
1318284,
1321034,
},
["[DNT] Step 04 Wave Aura"] = {
1257199,
},
["Collect Creature"] = {
1257214,
1257269,
1257270,
1282606,
1282607,
},
["Astral Impact"] = {
1257216,
1257220,
1257221,
},
["Big Magnet"] = {
1257217,
},
["Door Bust"] = {
1257218,
1257219,
},
["Canvas Vendor Unlock [DNT]"] = {
1257276,
},
["[DNT] Ride Magnet"] = {
1257281,
},
["[DNT] Health - UIWidget - 0"] = {
1257297,
},
["Eye's Oblivion"] = {
1257299,
1257322,
1257327,
1257341,
1262571,
},
["[DNT] Lost a Luckydo"] = {
1257300,
},
["Radiant Mote"] = {
1257320,
1257323,
1257325,
},
["[DNT] Summon Tome"] = {
1257340,
1257353,
1257649,
1258015,
1267133,
},
["12.0.5 Event - Prop Hunt - Label Bunny - CHEAT - Advance Next Step"] = {
1257342,
},
["Darkfuse Grenades"] = {
1257344,
},
["Darkfuse Grenade"] = {
1257346,
},
["12.0.5 Event - Prop Hunt - Label Bunny - CHEAT - Restart Scenario"] = {
1257347,
},
["[DNT]Tazavesh Entrance Teleport"] = {
1257351,
},
["12.0.5 Event - Prop Hunt - Console Bunny - CHEAT - End Scenario"] = {
1257352,
},
["Bristle Barrage"] = {
1257354,
1257355,
},
["Umbral Atrium"] = {
1257357,
},
["Channel: Cosmic Void Beam to Target Chest [DNT]"] = {
1257358,
},
["[dnt] Ensnared Elves Reverse Cast - Channeled"] = {
1257360,
},
["12.0.7 Event - Prop Hunt - Label Bunny - Seeking"] = {
1257362,
},
["Dazzling Radiance"] = {
1257367,
1257618,
},
["[DNT] Create Void Fissures - Cosmetic (JTL)"] = {
1257498,
},
["[DNT] Victory Emote"] = {
1257499,
},
["Essence Leech"] = {
1257500,
},
["[DNT] Storm Emote"] = {
1257501,
},
["12.0.5 Event - Prop Hunt - Console Bunny - CHEAT - Toggle Furniture Stacking"] = {
1257503,
},
["Ruinous Blast"] = {
1257504,
1257510,
},
["Grim Ward"] = {
1257505,
1270079,
1270085,
},
["Kill Credit - Pull Boss (DNT)"] = {
1257507,
},
["Combat Name Override [DNT]"] = {
1257508,
1270689,
},
["Corespark Detonation"] = {
1257509,
1257512,
1257521,
1257523,
1257524,
1257525,
1257526,
1265873,
1265894,
1265895,
},
["Collect Sin'dorei Artisan's Easel"] = {
1257513,
},
["[DNT] Debug - Deactivate Dest Conduit (x1)"] = {
1257515,
},
["[dnt] Boss Pull Ping (2) - 50m (DAS)"] = {
1257519,
},
["[dnt] Boss Die or Reset Ping - 50m (DAS)"] = {
1257522,
},
["Forest's Bloom"] = {
1257531,
},
["[dnt] Boss Pull Ping Player Trigger (1) (DAS)"] = {
1257532,
},
["[DNT] Petalwing Taxi Interact Cosmetics"] = {
1257534,
},
["Access Denied"] = {
1257536,
},
["Access Denied!"] = {
1257539,
},
["Illidari Gateway"] = {
1257547,
},
["Umbral Flare"] = {
1257548,
},
["Trap: Smoke & Mirrors"] = {
1257549,
},
["Kill Credit: Portal Summoned (DNT)"] = {
1257550,
},
["Memento of Epoch Challenges"] = {
1257555,
1282312,
},
["Sacrificial Aegis"] = {
1257556,
1257587,
1257592,
1257873,
1260820,
1260821,
1260824,
},
["Talk to Li Li"] = {
1257558,
1259855,
1285459,
1285944,
1286039,
},
["Void Suppressed"] = {
1257562,
1284950,
},
["Portal: Argus [DNT]"] = {
1257564,
},
["Divine Guile"] = {
1257567,
1257595,
1257601,
1257613,
1257687,
1268596,
1278137,
1278138,
},
["[DNT] Clone With  Name"] = {
1257571,
},
["Void Blaze"] = {
1257572,
1257573,
1257578,
1257583,
1257646,
},
["In Flight"] = {
1257584,
},
["Artisan Abundance Mining"] = {
1257589,
},
["Flag Midnight Promotional"] = {
1257590,
},
["[DNT] Summon Summoner"] = {
1257591,
},
["[DNT] Pre Dawntower Conversation"] = {
1257594,
},
["Face Death"] = {
1257600,
},
["Twilight Crash"] = {
1257609,
1257637,
1260827,
1260829,
},
["[DNT] Post Rise of the Reckoning"] = {
1257645,
},
["Drifting Globules"] = {
1257651,
1263157,
1273030,
1281393,
1282537,
1309527,
},
["Shadowfrost Volley"] = {
1257653,
},
["Lingering Frost"] = {
1257654,
},
["12.0.5 Event - Prop Hunt - Player Vehicle - Finder (Seeker) - Choice"] = {
1257656,
},
["Untoward Devastation"] = {
1257658,
},
["[DNT] Post Into a Skittering City conversation"] = {
1257659,
},
["[DNT] Door VFX, Small"] = {
1257662,
},
["Conqueror's Astral Varnish"] = {
1257668,
},
["Conqueror's Astral Lacquer"] = {
1257669,
},
["Cosmetic - Beam [DNT]"] = {
1257672,
},
["[DNT] Snowroller Buff"] = {
1257683,
},
["Cheerbringer"] = {
1257685,
},
["Collect Small Orgrimmar Tusked Bed"] = {
1257688,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Furniture_Table02.m2"] = {
1257689,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Structure_Cage01.m2"] = {
1257690,
},
["Collect Root-Woven Door"] = {
1257691,
},
["Lost in the Rift"] = {
1257694,
1257695,
1257696,
1258078,
},
["Echoes Rekindled - Complete"] = {
1257702,
},
["Scintillating Shard"] = {
1257714,
1257718,
1257725,
1257731,
1257735,
1257794,
1257825,
},
["Alluring Bubble"] = {
1257717,
1258038,
1258060,
1259626,
1260012,
1276710,
1284015,
1294159,
},
["KC: Eagle Feather Collected (DNT)"] = {
1257719,
},
["Brutal Swing"] = {
1257723,
},
["TEST - ABUNDANCE"] = {
1257726,
},
["Tentickle Monster"] = {
1257730,
},
["12.0.7 Event - Prop Hunt - Player Vehicle - Finder - OnEnter"] = {
1257732,
},
["Shard Eruption"] = {
1257737,
},
["[DNT] Talking Head: Major 01 - Intro"] = {
1257741,
},
["Exodar Replica"] = {
1257742,
1288866,
},
["Observing 1st Cure"] = {
1257744,
},
["Corespark Nova"] = {
1257748,
1257751,
1257752,
1257754,
},
["[DNT] Non-Player Furniture - Walking"] = {
1257749,
},
["[DNT] Non-Player Furniture - NOT Walking"] = {
1257750,
},
["Artisan Herbalism"] = {
1257756,
},
["Artisan Tailoring"] = {
1257760,
},
["Artisan Alchemy"] = {
1257761,
},
["Artisan Blacksmithing"] = {
1257762,
},
["Artisan Engineering"] = {
1257763,
},
["[DNT] First Time Home Entry"] = {
1257764,
},
["Ingredient Game - Cover"] = {
1257765,
},
["[DNT] First Time Home Entry Credit"] = {
1257766,
},
["Artisan Leatherworking"] = {
1257767,
},
["Artisan Inscription"] = {
1257768,
},
["Artisan Jewelcrafting"] = {
1257769,
},
["[DNT]Bubble trigger"] = {
1257773,
},
["Halazzi Bolts"] = {
1257775,
},
["Dragonflight Catch Up Teleport (DNT)"] = {
1257778,
},
["Shredding Talons"] = {
1257780,
1257781,
1257782,
1265819,
1270822,
},
["Fleshy Monstrosity"] = {
1257783,
1257784,
},
["[DNT] First Time Neighborhood Entry Credit"] = {
1257785,
},
["[DNT]Suck the Murloc"] = {
1257793,
},
["[DNT]Fly to bubble"] = {
1257795,
1261307,
},
["Silvermoon Parade"] = {
1257796,
1259659,
},
["Trap: Void Sphere"] = {
1257798,
},
["Void Shader Ghostly"] = {
1257803,
},
["Isolation Hex"] = {
1257806,
1257807,
1257813,
},
["Heavy Bolt"] = {
1257815,
},
["Brazier Dance, Big [DNT]"] = {
1257837,
},
["Ancestral Trample"] = {
1257839,
1257847,
1257853,
1257879,
},
["Torch of Remembrance"] = {
1257846,
},
["Necrotic Slam"] = {
1257855,
1257856,
1283703,
},
["Whistle"] = {
1257858,
},
["Cursed Effigy"] = {
1257861,
},
["Hostile Shader [DNT]"] = {
1257865,
},
["[DNT] Choose Trap"] = {
1257866,
},
["Observing 2nd Cure"] = {
1257867,
},
["Observing 3rd Cure"] = {
1257868,
},
["Maddening Hysteria"] = {
1257869,
},
["Placing Urn"] = {
1257872,
},
["Shadowflame Empowerment"] = {
1257874,
},
["12.0 Devourer - LLS - Q03 - Credit: Urn Placement [DNT]"] = {
1257876,
},
["Ancient Seeds"] = {
1257878,
1257905,
1257906,
1276152,
1276516,
1276517,
},
["Shattered Mask"] = {
1257882,
},
["[DNT]Self Vehicle Check"] = {
1257883,
},
["Ancestral Crush"] = {
1257895,
1257898,
},
["Spawn Grief"] = {
1257902,
},
["Drink Cover (DNT)"] = {
1257907,
},
["Flesh Burst"] = {
1257908,
1257912,
},
["[DNT]How many Murloc inside"] = {
1257909,
},
["[DNT] Profession Check"] = {
1257910,
},
["[DNT]1 Murloc in bubble"] = {
1257911,
},
["[DNT]2 Murloc in bubble"] = {
1257918,
},
["Bloodborne Pathogen"] = {
1257927,
},
["Collect Razorwind Smith's Hammer"] = {
1257929,
},
["Collect Razorwind Miner's Pickaxe"] = {
1257930,
},
["Collect Razorwind Woodworker's Hand Saw"] = {
1257931,
},
["Collect Razorwind Crafter's Chisel"] = {
1257932,
},
["Collect Razorwind Peon's Shovel"] = {
1257933,
},
["[DNT] Gold Enemy Stun"] = {
1257934,
},
["[DNT] 12.0 Z2 - Local 08 - Q05 - Bindings Released KC"] = {
1257935,
},
["Feast!"] = {
1257937,
1264415,
},
["[DNT] Gold Enemy Flying"] = {
1257938,
},
["[DNT]10 Murloc in bubble"] = {
1257939,
},
["Void Torment"] = {
1257940,
},
["Clear Bloodborn Infection"] = {
1257941,
},
["Touch of the Archmage"] = {
1257942,
1257947,
1257950,
1258036,
1258134,
},
["Chuck Coal"] = {
1257945,
1257946,
1282650,
1282651,
},
["Fel Golem"] = {
1257949,
},
["Collect Triple-Tested Steam Valve"] = {
1257951,
},
["Collect Mad Science Blueprints"] = {
1257952,
},
["Collect Safety Electrical Cabling"] = {
1257953,
},
["Collect Mechagon Control Console"] = {
1257954,
},
["Collect Sticky Lever"] = {
1257955,
},
["Collect Dual-Action Turbo Pro Lever"] = {
1257956,
},
["Collect Mechanical Gauge"] = {
1257957,
},
["Collect Dual Mechanical Gauge"] = {
1257958,
},
["Collect Lively Pistons"] = {
1257959,
},
["Collect Sturdy Drive Belt"] = {
1257960,
},
["Collect Blue-Glo Lantern"] = {
1257961,
},
["Collect Z-205 Mechanical Device"] = {
1257962,
},
["Collect Well-Oiled Machine Cog"] = {
1257963,
},
["Collect Jury-Rigged Electrical Couple"] = {
1257964,
},
["[DNT] [AUTOGEN] Collect Gnomeregan Recyli-Kiln - DO NOT USE - duplicate"] = {
1257965,
},
["Collect Miniature Charging Station"] = {
1257966,
},
["Collect Galvanic Storage and Maintenance Device"] = {
1257967,
},
["Collect Spring Blossom Hanging Chair"] = {
1257968,
},
["Smudge"] = {
1257982,
1257983,
},
["Nascent Energy"] = {
1257984,
},
["Dreadflail"] = {
1257986,
},
["Control"] = {
1257999,
},
["Summon Vilebranch Eagle"] = {
1258005,
},
["Rein In"] = {
1258006,
1258007,
1258008,
},
["Pull Up"] = {
1258010,
},
["[DNT] Runic Binding Visual"] = {
1258012,
},
["{DNT} Teleport to Foundation Hall"] = {
1258013,
},
["Reciting Words"] = {
1258014,
1258051,
},
["Loa's Blessing"] = {
1258017,
},
["[DNT] Accept"] = {
1258022,
},
["Kafa Krazed"] = {
1258023,
},
["Incense Smoke Cloud [DNT]"] = {
1258024,
},
["[DNT]3 Murloc in bubble"] = {
1258025,
},
["[DNT]4 Murloc in bubble"] = {
1258026,
},
["[DNT]5 Murloc in bubble"] = {
1258027,
},
["[DNT]6 Murloc in bubble"] = {
1258028,
},
["[DNT]7 Murloc in bubble"] = {
1258031,
},
["[DNT]8 Murloc in bubble"] = {
1258034,
},
["[DNT]9 Murloc in bubble"] = {
1258035,
},
["[DNT] Boss 4 RP - Breath Channel"] = {
1258040,
},
["Swarm Assault"] = {
1258042,
1258052,
},
["[DNT] Boss 4 RP - Missile Area Units"] = {
1258048,
1258056,
},
["Carrying a Fish [DNT]"] = {
1258049,
},
["Portal: Argus to Voidstorm [DNT]"] = {
1258057,
},
["[DNT] Boss 4 RP - Stomp w/FX"] = {
1258061,
},
["War Within Catch Up Teleport Cover (DNT)"] = {
1258062,
},
["In The Rift"] = {
1258064,
},
["[DNT] Kafanated Wyvern - Summon 01"] = {
1258066,
},
["[DNT] Kafanated Wyvern - Maintain Summons 01"] = {
1258067,
},
["[DNT] Kafanated Wyvern - Summon 02"] = {
1258069,
},
["[DNT] Kafanated Wyvern - Maintain Summons 02"] = {
1258070,
},
["Anointing"] = {
1258071,
1283268,
1283272,
},
["Arator Teleport (DNT)"] = {
1258073,
},
["Void Zeal"] = {
1258074,
},
["[DNT] Wyvern Anim Replacements"] = {
1258075,
},
["Set Need Value"] = {
1258076,
},
["Defile Corpses"] = {
1258077,
},
["[DNT] Too Kafa Krazed"] = {
1258083,
},
["Steal Shadow"] = {
1258086,
},
["Eldritch Reconstitution"] = {
1258092,
1258093,
1258095,
1258096,
1258097,
1258098,
},
["Ice Chunk"] = {
1258099,
},
["[dnt] Runic Locks Bind Idago Right Hand"] = {
1258100,
},
["[DNT] Delay While Moving - 2 sec"] = {
1258101,
},
["[DNT] Delay While Moving - 3 sec"] = {
1258102,
},
["[DNT] Delay While Moving - 1.5 sec"] = {
1258103,
},
["[DNT] Delay While Moving - 2.5 sec"] = {
1258104,
},
["[DNT] Create  Square- Area Area-Trigger"] = {
1258105,
},
["[dnt] Runic Locks Bind Idago Left Hand"] = {
1258107,
},
["Dundun's Chosen"] = {
1258112,
},
["[dnt] Generic - ArtDualLoop - Neck Down - Looping (DAS)"] = {
1258115,
},
["[DNT]Knockback"] = {
1258116,
},
["[DNT]Tornado cosmic visual"] = {
1258117,
},
["Every Them for Themselves"] = {
1258120,
},
["Housing Teleport (DNT)"] = {
1258123,
1258196,
1263365,
},
["Chosen Trap: Void"] = {
1258124,
},
["[DNT] WTF JUST END ALREADY"] = {
1258125,
},
["Chosen Trap: Smoke"] = {
1258126,
},
["Chosen Trap: Sand"] = {
1258127,
},
["[DNT][No Visual]All Tornado despawn time"] = {
1258130,
},
["[DNT] Run Script to Pick Trap Delivery"] = {
1258132,
},
["Coalesced Wind"] = {
1258140,
},
["[DNT] Send Event - Q0405 Complete"] = {
1258141,
},
["[DNT] Scale for Arator"] = {
1258143,
},
["Saw Content Tutorial (DNT)"] = {
1258144,
},
["Three Star Review"] = {
1258145,
},
["One Star Review"] = {
1258146,
},
["Dread Portal"] = {
1258147,
1258157,
1258167,
},
["Wind Chakram"] = {
1258148,
1258152,
1258160,
},
["Smack!"] = {
1258149,
},
["Inscribe Ritual Circle"] = {
1258151,
1258156,
},
["[DNT] Boss 1 RP Stalker Cosmetics"] = {
1258155,
},
["Cursed Spit"] = {
1258159,
},
["[DNT] Boss 1 RP Caster Cosmetics"] = {
1258165,
},
["Leap Slam"] = {
1258168,
1258173,
},
["Spawn Regret"] = {
1258175,
},
["Decline Offer (DNT)"] = {
1258182,
},
["[DNT] Boss 1 Heavy Cosmetics"] = {
1258183,
},
["Cosmetic - Generic - AttackSpecial"] = {
1258184,
},
["[DNT]Summon LT"] = {
1258185,
1258186,
},
["Spawn Loss"] = {
1258194,
},
["Dummy Spell (DNT)"] = {
1258195,
},
["[DNT]Pop!"] = {
1258198,
},
["[DNT] - Add soup item after delay"] = {
1258203,
1258204,
},
["12.0.5 Event - Prop Hunt - Funiture - Anchor"] = {
1258208,
},
["[DNT] [AUTOGEN] Collect Sandy Vulpera Banner - do not use - duplicate"] = {
1258211,
},
["Collect Small Razorwind Square Table"] = {
1258212,
},
["Collect Ogre Champion's Prized Skull"] = {
1258213,
},
["[DNT]Boss RP Aura"] = {
1258221,
},
["Cell Line Middle"] = {
1258224,
1258225,
},
["Vilebranch Hex Stick"] = {
1258230,
1258246,
1258247,
},
["Not Again"] = {
1258240,
},
["Kill Credit - Remember the Sunwell (NJS)"] = {
1258261,
},
["[DNT] Clean Up Summons"] = {
1258266,
},
["[DNT] Riding Yak - Task Complete"] = {
1258269,
},
["[DNT] Count Loot"] = {
1258271,
},
["Litany of Lightblind Wrath"] = {
1258275,
1263721,
1263727,
},
["[DNT] Overkafanated Commands"] = {
1258276,
},
["Time to glide!"] = {
1258280,
},
["Pull up! Pull up!"] = {
1258281,
},
["Do a Barrel Roll!"] = {
1258282,
},
["Beacon of Lightblind Wrath"] = {
1258283,
1263725,
},
["Gathering Herbs"] = {
1258284,
1258286,
},
["On Endeavor [DNT]"] = {
1258287,
1291589,
1310347,
},
["[DNT] Clear Trap"] = {
1258321,
},
["[DNT] Boss Emote Clear"] = {
1258322,
},
["Metal Shaping"] = {
1258334,
},
["[DNT] Send Event - Q0203 Accepted"] = {
1258335,
},
["Cluttermonger"] = {
1258337,
},
["[DNT] Send Event - Q0203 Complete"] = {
1258341,
},
["Escaping Durnholde"] = {
1258342,
1260571,
},
["Luckydo Reward"] = {
1258346,
},
["Abyssal Mending"] = {
1258347,
},
["[DNT] Self Ping"] = {
1258348,
},
["Remove Props"] = {
1258349,
},
["Sharpen Blade [DNT]"] = {
1258350,
},
["[DNT] Bonus Event Aura - Giant Node"] = {
1258351,
1258352,
},
["Remove Finders"] = {
1258353,
},
["[DNT] Puppet Beams"] = {
1258354,
},
["[DNT] Overkafanated Spline 01 - Alliance"] = {
1258355,
},
["[DNT] Overkafanated Spline 02 - Alliance"] = {
1258356,
},
["Sharpening Blade"] = {
1258357,
1258405,
},
["Summon Song Bird Decoy"] = {
1258358,
},
["Launch Loa"] = {
1258361,
1258363,
1258364,
1258368,
1261186,
1261188,
1261192,
},
["Trap: Song Bird"] = {
1258362,
},
["[DNT] Tamed - Spline 01"] = {
1258370,
},
["[DNT] Tamed - Spline 02"] = {
1258371,
},
["[DNT] Lil' Exodar Aura Expired"] = {
1258382,
},
["Return to Keep"] = {
1258383,
},
["Overwhelming Infection"] = {
1258385,
},
["Frenzied Frog"] = {
1258386,
1258389,
},
["Mastery: Master of Arms"] = {
1258398,
},
["Touch of Grass"] = {
1258402,
},
["Improved Aspect of the Cheetah"] = {
1258407,
},
["Return Books"] = {
1258408,
1258415,
},
["Toxic Slash"] = {
1258417,
},
["Collect Razorwind Logger's Axe"] = {
1258421,
},
["Radiant Flare Ping"] = {
1258422,
},
["Radiant Flare"] = {
1258423,
1258424,
1258425,
1258427,
},
["Radiant Ember"] = {
1258426,
},
["Tormenting Blade"] = {
1258432,
1258433,
},
["Sunderstrike"] = {
1258435,
},
["Permeating Cold"] = {
1258437,
1283767,
},
["Reaping Blow"] = {
1258438,
},
["Frostbane Slash"] = {
1258439,
1258445,
1282170,
},
["Necromantic Infusion"] = {
1258448,
1259791,
},
["Deathless Bond"] = {
1258454,
1258455,
1258456,
1258457,
1277258,
},
["Rotting Strikes"] = {
1258458,
1258459,
1262929,
1262930,
},
["Blight Splatter"] = {
1258469,
1258470,
1259116,
1259155,
1282147,
},
["Shambling Sprint"] = {
1258473,
},
["Magma Surge"] = {
1258475,
},
["Teleport to Founder's Point"] = {
1258476,
},
["Dreadmire Dredge"] = {
1258479,
},
["Teleport to Razorwind Shores"] = {
1258484,
},
["Improved Aspect of the Turtle"] = {
1258485,
},
["Muckmire Grasp"] = {
1258488,
},
["[dnt] Channel: Shadowlava Beam to Target"] = {
1258491,
},
["Hold Barrel [DNT]"] = {
1258492,
1258497,
},
["Next Whistle"] = {
1258493,
1258566,
},
["Withering Siphon"] = {
1258498,
1260742,
1261329,
},
["Guttural Roar"] = {
1258509,
},
["[DNT]Blind Ping"] = {
1258515,
},
["[DNT]Blind Trigger"] = {
1258516,
},
["[dnt] Lost Revantusk Reverse Cast - Channeled"] = {
1258517,
},
["Devouring Blast"] = {
1258521,
1320906,
},
["[DNT] Bloody Explosion"] = {
1258524,
1318456,
},
["Cancel First Aid"] = {
1258532,
},
["Volatile Void Suffuser"] = {
1258535,
},
["Enter Voidspire Raid Story Mode"] = {
1258536,
},
["Summon Wyrms"] = {
1258537,
},
["Summon Wyrm"] = {
1258538,
1258540,
},
["[DNT] Channel: Infuse Area With Shadow"] = {
1258542,
},
["Precious Jewelry"] = {
1258544,
},
["[dnt] Channel: Shadow Beam to Target"] = {
1258553,
},
["Do Not use Test"] = {
1258557,
},
["[DNT] Zoom Camera"] = {
1258568,
},
["Thunderhoof Celestial"] = {
1258573,
},
["Stormgilded Celestial"] = {
1258574,
},
["[DNT] Vehicle Ping Test"] = {
1258584,
},
["Brewing Storm"] = {
1258587,
1258589,
1258591,
1258592,
1258593,
1258767,
1258768,
1258769,
1258770,
1258771,
1258892,
1284022,
1284023,
1284024,
1284025,
1284026,
1284027,
1284029,
1284030,
1284098,
1288778,
1289077,
1289204,
1289299,
1289333,
},
["Necrotic Hex"] = {
1258590,
1258604,
1258845,
},
["Restraint Field"] = {
1258595,
},
["[dnt] Cosmetic - Generic - Attack1H - Inanimate Object - Current Target"] = {
1258600,
},
["Slaughter!"] = {
1258601,
1258616,
},
["[dnt] Channel Aura on Self: Hold Elaborate Shadow"] = {
1258607,
},
["Darkness Falls"] = {
1258608,
},
["Curse of Shadowfrost"] = {
1258609,
},
["Ensemble: Triumvirate High Guard's Battlegear"] = {
1258612,
},
["Forceful Knockback"] = {
1258613,
1292135,
1320887,
},
["Ensemble: Forgotten Conservatory Clothes"] = {
1258614,
},
["[PH] Attacker Aura - Heating Up - Tree A"] = {
1258615,
},
["Ensemble: Eredath Lightseeker's Regalia"] = {
1258617,
},
["Extra Grumpy!"] = {
1258618,
1282633,
},
["Commendation of the Court of Harvesters"] = {
1258627,
},
["Commendation of the Wild Hunt"] = {
1258629,
},
["Voracious Venom"] = {
1258630,
},
["Commendation of the Undying Army"] = {
1258631,
},
["Commendation of the Ascended"] = {
1258633,
},
["Commendation of Ve'nari"] = {
1258634,
},
["Commendation of the Avowed"] = {
1258635,
},
["Commendation of the Court of Night"] = {
1258636,
},
["Commendation of the Ember Court"] = {
1258637,
},
["Shredding Tendrils"] = {
1258639,
1258641,
1258649,
1258663,
1258781,
1258789,
},
["Commendation of the Stitchmasters"] = {
1258642,
},
["Collect Ineffective Mechanical Privacy Screen"] = {
1258643,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_RopeHanging02_NonAnimated.m2"] = {
1258644,
1262492,
},
["Commendation of Marasmius"] = {
1258645,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_BBQRoaster01.m2"] = {
1258646,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Plate01.m2"] = {
1258647,
},
["Commendation of the Death's Advance"] = {
1258648,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Crafting_Canvas09.m2"] = {
1258650,
},
["Collect \"Eversong Lantern\" Painting"] = {
1258651,
},
["Commendation of the Archivist's Codex"] = {
1258652,
},
["Commendation of the Enlightened"] = {
1258653,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_Chandelier01_Void.m2"] = {
1258654,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging04_Void.m2"] = {
1258655,
},
["[DNT]Light Infused"] = {
1258664,
},
["Deathly Decay"] = {
1258667,
},
["Swirling Whirlpools"] = {
1258668,
1258669,
1258671,
1258673,
1258676,
1258677,
},
["Light of the Cosmic Crescendo"] = {
1258672,
},
["[DNT] Dundun Explodes Enemy"] = {
1258680,
},
["[DNT] Summon Callum"] = {
1258741,
},
["[DNT] Summon Imperia"] = {
1258742,
},
["[DNT] Ping Callum"] = {
1258743,
},
["[DNT] Cancel Summons Aura"] = {
1258745,
},
["Spatial Decay"] = {
1258749,
},
["Burst Leeches"] = {
1258750,
},
["[DNT] Channel: Draw Shadow Missiles from Target"] = {
1258765,
},
["Pumpkin Launcher"] = {
1258778,
1258782,
},
["[DNT] Maintain Anais Summon"] = {
1258790,
},
["[DNT] Summon Anais"] = {
1258792,
},
["Smell Wall"] = {
1258794,
},
["Three-Headed Slam"] = {
1258797,
1258799,
1264248,
1264249,
1300706,
1300707,
},
["Learn Combat Ability"] = {
1258800,
1258801,
},
["Ritual Firebrand"] = {
1258806,
1258813,
1258823,
1262411,
1262421,
},
["[DNT] Reevaluate Treasure Hunt Criteria"] = {
1258807,
},
["Hulking Crush"] = {
1258808,
1258809,
},
["Twin Emperor Penguins"] = {
1258810,
1258811,
},
["Torrent of Misery"] = {
1258817,
1258820,
1258826,
},
["Void Inscription"] = {
1258818,
},
["[DNT] Kill Blingtron Summons"] = {
1258825,
},
["[DNT] Remove Control Metal"] = {
1258828,
1258835,
1258842,
},
["Ruthless Blades"] = {
1258831,
1258833,
},
["Rancid Eruption"] = {
1258834,
1258839,
},
["[dnt] Death Ping - 30m (DAS)"] = {
1258841,
},
["Molten Wrath"] = {
1258843,
},
["[DNT] Flag Intro"] = {
1258848,
},
["Ghostflower Tea with Sunfruit"] = {
1258850,
},
["P.O.S.T. Assistant"] = {
1258852,
},
["Smite Torrent"] = {
1258853,
},
["[DNT][No visual]Tidepiercer's Rush"] = {
1258857,
},
["Acceptance"] = {
1258861,
},
["Collect Root-Woven Window"] = {
1258864,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_Furniture_Canvas01.m2"] = {
1258871,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_Furniture_Canvas04.m2"] = {
1258875,
},
["Protecting Light"] = {
1258877,
1258878,
},
["[DNT] Hold Head"] = {
1258879,
},
["Necrotic Snare"] = {
1258884,
1258888,
},
["Teldrassil's Tenacity"] = {
1258885,
},
["Nordrassil's Sagacity"] = {
1258886,
},
["Amirdrassil's Swiftness"] = {
1258887,
},
["Shaladrassil's Strength"] = {
1258890,
},
["Pulsing Tides"] = {
1258894,
1271380,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Special_EnergyFocus01.m2"] = {
1258896,
},
["[DNT] Conversation event"] = {
1258898,
1283914,
1283915,
1283916,
1283917,
},
["Tectonic Collapse"] = {
1258899,
},
["Repaired"] = {
1258900,
},
["Collect Large Razorwind Gazebo"] = {
1258902,
},
["Death Fury"] = {
1258903,
},
["Drawing on Death"] = {
1258904,
},
["[DNT] Make Taplist Cast Summon"] = {
1258910,
},
["[DNT] Summon Zapgut Gland @ Eel Dest"] = {
1258933,
},
["[DNT] Ping Taplist"] = {
1258934,
1284055,
1289159,
1316939,
},
["Fungal Rend"] = {
1258966,
},
["Focused Aggression"] = {
1258967,
1258968,
1258972,
1272261,
1290575,
1290576,
},
["Taeshalach"] = {
1258970,
},
["Scruffbeak"] = {
1258975,
},
["Arsenal: Odyn's Spears"] = {
1258983,
},
["Cosmetic - ChannelCastOmni Breakable (10.x)"] = {
1258991,
},
["[dnt] Send Missiles at Target - Void Cosmic - WIP - Channeled"] = {
1258993,
},
["12.0 Devourer - LLS - Q05 Failed Portal [DNT]"] = {
1258994,
},
["Plungegrip"] = {
1258995,
1258996,
1258997,
1258998,
1259071,
},
["[DNT] Give Totem"] = {
1259000,
1259237,
},
["Raptor Swipe"] = {
1259003,
1259017,
1259019,
1262293,
1262343,
1262361,
},
["[DNT] Murloc Wave Heroic"] = {
1259018,
},
["[DNT] Test Spires of Ascension"] = {
1259022,
},
["Rift Summon"] = {
1259023,
},
["[DNT] Step"] = {
1259024,
1259084,
1259097,
1265499,
1315750,
1315751,
1315752,
1315753,
1315754,
},
["Trap: Song Bird Death"] = {
1259031,
},
["[DNT] Auto Attack Anim"] = {
1259032,
},
["Inferno Arc"] = {
1259047,
},
["Favored by Kulzi"] = {
1259061,
},
["[DNT] Cast Necromancy Omni"] = {
1259063,
},
["Release Captive"] = {
1259069,
1264901,
},
["[DNT] Change PDEC"] = {
1259070,
1259423,
1259462,
1286081,
1286083,
},
["[DNT] Test Plaguefall"] = {
1259072,
},
["[DNT] Test Necrotic Wake"] = {
1259074,
},
["[DNT] Test Halls of Atonement"] = {
1259075,
},
["[DNT] Test De Other Side"] = {
1259076,
},
["[DNT] Test Sanguine Depths"] = {
1259077,
},
["[DNT] Make Vulnerable"] = {
1259078,
},
["[DNT] Face Player"] = {
1259079,
},
["[DNT] Activate Object"] = {
1259082,
},
["Lava Smash"] = {
1259086,
},
["Zed Zap!"] = {
1259087,
1259088,
},
["Surrender to Darkness"] = {
1259090,
1259091,
},
["[DNT]Summon 1"] = {
1259094,
1259098,
},
["[DNT]Summon 3"] = {
1259099,
},
["[DNT]Summon 5"] = {
1259100,
},
["Rite of Agony"] = {
1259102,
},
["Wraps of Cosmic Madness"] = {
1259103,
1259153,
1263475,
},
["Cell Marker"] = {
1259105,
1259106,
1259107,
1259117,
},
["[DNT] Replace Auto Attack"] = {
1259108,
},
["[DNT]Player Update Interaction"] = {
1259114,
},
["Void Warding"] = {
1259118,
},
["[DNT] Alnsight Cosmetic Alpha"] = {
1259121,
},
["Bonesplinter Swing"] = {
1259122,
},
["Start Tailoring Missile [DNT]"] = {
1259123,
},
["Primal Spore Explosion"] = {
1259128,
1259130,
},
["Present Delivery!"] = {
1259131,
},
["Collect Undermine Mechanic's Hanging Lamp"] = {
1259136,
},
["Collect Undermine Alleyway Sconce"] = {
1259137,
},
["Collect Silvermoon Barrel"] = {
1259138,
},
["Collect Elwynn Apple Tree"] = {
1259139,
},
["Pulling Out Of Door"] = {
1259140,
},
["The Last Core"] = {
1259144,
},
["Plague Spew"] = {
1259145,
},
["[DNT] Bunny Stacking Aura"] = {
1259150,
1260625,
1282582,
},
["Unstick Ogre (DNT)"] = {
1259151,
},
["Plans (DNT)"] = {
1259152,
},
["Challenge Broker's Gambit"] = {
1259156,
},
["Wrapping A Cheerful Gift"] = {
1259157,
},
["[DNT] Challenge Cancel"] = {
1259159,
},
["[DNT][No Visual]Water Jet"] = {
1259160,
1280320,
},
["Collect Founder's Point Apple Tree"] = {
1259161,
},
["Collect Spring-Powered Pointer"] = {
1259162,
},
["Collect Zul'Aman Ancestral Fountain"] = {
1259163,
},
["Collect Amani Water Well"] = {
1259164,
},
["Collect Elegant Table Lamp"] = {
1259165,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Bowl01.m2"] = {
1259166,
},
["Collect Purified Troll Loop"] = {
1259167,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack05.m2"] = {
1259168,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Candle02.m2"] = {
1259169,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Candle03.m2"] = {
1259170,
},
["[DNT] Control Metal Foozle"] = {
1259177,
1264203,
},
["[DNT] Puppeteered"] = {
1259178,
1260020,
1260054,
1264015,
1264284,
1265083,
},
["[DNT] Q02 A+B Complete"] = {
1259179,
},
["Ogre \"Headbutt\""] = {
1259180,
},
["Haranir - Allied Race - No Mount"] = {
1259181,
},
["Cryoburst"] = {
1259185,
1259187,
1259188,
1259198,
1259199,
1259202,
},
["Teleport: Silvermoon City"] = {
1259190,
},
["Destroy Envelope (DNT)"] = {
1259191,
},
["Portal: Silvermoon City"] = {
1259194,
1259200,
},
["Draconic Nesting Bed"] = {
1259195,
},
["Portal Effect: Silvermoon City"] = {
1259201,
},
["[DNT] Fatal Strike - Knockback"] = {
1259203,
},
["Phase Transition P4 Fail State"] = {
1259204,
},
["Cryopatch"] = {
1259205,
1264695,
},
["Zedling Surge"] = {
1259206,
},
["Phase Wading"] = {
1259207,
},
["Highlight Whirling Surge (DNT)"] = {
1259208,
},
["Fel Revival"] = {
1259209,
},
["Summon Holy Orbs"] = {
1259211,
},
["Highlight Surge Forward (DNT)"] = {
1259214,
},
["Highlight Skyward Ascent (DNT)"] = {
1259215,
},
["[DNT] Fatal Strike - Jump Charge"] = {
1259217,
},
["Devouring Bolt"] = {
1259218,
},
["[DNT] Fatal Strike - Jump Charge 02"] = {
1259219,
},
["Retrieving Gnarldin Heads"] = {
1259222,
},
["Glacial Guard"] = {
1259223,
},
["Generic - No Healing Passive"] = {
1259224,
},
["Focused Guard"] = {
1259226,
1259254,
1259256,
1259279,
1259288,
1278754,
},
["Umbral Discharge"] = {
1259227,
},
["Seized Power"] = {
1259230,
},
["Valdrakken Market Tent"] = {
1259233,
},
["Seeping Void"] = {
1259239,
1268840,
},
["Draconic Circular Rug"] = {
1259247,
},
["Access Phase B"] = {
1259248,
},
["In Phase B"] = {
1259249,
},
["[dnt] Boss Pull Ping AoE Ping (DAS)"] = {
1259250,
},
["Collect Gnomish Tesla Tower"] = {
1259251,
},
["Collect Moonclasp Satchel"] = {
1259252,
},
["Collect Incontinental Table Lamp"] = {
1259253,
},
["In Phase C"] = {
1259258,
},
["Access Phase C"] = {
1259259,
},
["Void-Festered Wounds"] = {
1259260,
1259402,
},
["In Phase D"] = {
1259261,
},
["Access Phase D"] = {
1259262,
},
["Murder Row Shiv"] = {
1259264,
1259504,
},
["Spectral Strikes"] = {
1259270,
1259274,
},
["Slightly-Stabilized Arcanocrystal"] = {
1259273,
1259503,
},
["Emergency Healing Tonic"] = {
1259276,
1259508,
},
["Unguarded Opening"] = {
1259278,
},
["Murder Row Swiftstrike Phial"] = {
1259280,
1259591,
},
["Portal to the Isle of Thunder [DNT]"] = {
1259281,
},
["[DNT] Grant Item"] = {
1259282,
1299787,
},
["Worldsoul Terror"] = {
1259283,
},
["Wind Cast [DNT]"] = {
1259285,
},
["Slow Recovery"] = {
1259287,
},
["Cosmic Injection"] = {
1259291,
},
["Vaelgor's Final Stare"] = {
1259293,
},
["[DNT]Vehicle Tracking Aura"] = {
1259295,
1259296,
},
["Midnight Orbs"] = {
1259298,
},
["Collect Razorwind Iron Chandelier"] = {
1259312,
},
["Locus-Walker's Ribbon"] = {
1259314,
},
["Collect Low-Hanging Razorwind Iron Chandelier"] = {
1259315,
},
["Collect Small Jagged Orgrimmar Trellis"] = {
1259316,
},
["Riftwalker's Temptation"] = {
1259317,
},
["Collect Razorwind Shores Canoe"] = {
1259320,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_Banner01.m2"] = {
1259321,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Urn01.m2"] = {
1259322,
},
["Collect Purified Ancient Urn"] = {
1259323,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_Banner02.m2"] = {
1259324,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Furniture_Table02.m2"] = {
1259325,
},
["Celestial Zone"] = {
1259328,
1259329,
},
["[Do Not Use][testing]"] = {
1259331,
},
["[DNT] Ready State Anim"] = {
1259346,
},
["[DNT] Ping Zul'jarra Encounter Complete RP"] = {
1259350,
},
["[DNT] Summon Podlings"] = {
1259358,
},
["Large Mossrock"] = {
1259363,
1259366,
1266200,
},
["Valdrakken Gilded Throne"] = {
1259369,
},
["[DNT] Transform: Knight Anais"] = {
1259383,
},
["Valdrakken Fence"] = {
1259384,
},
["Valdrakken Fencepost"] = {
1259386,
},
["Thaldraszus Telescope"] = {
1259404,
},
["Crystal Fragments"] = {
1259409,
1259413,
},
["Adding Slice"] = {
1259415,
},
["Coiling Suffocation"] = {
1259418,
1259419,
1259425,
1259426,
},
["[DNT] TESTER SPELL"] = {
1259420,
},
["Literature of the Blue Dragonflight"] = {
1259422,
},
["Frosty Visage"] = {
1259424,
},
["Pile of Stolen Goods"] = {
1259427,
},
["Ensemble: Fireplume Regalia"] = {
1259428,
},
["Literature of the Red Dragonflight"] = {
1259429,
},
["Ensemble: Sprite Darter's Wings"] = {
1259430,
},
["Predator's Wake"] = {
1259431,
},
["Literature of the Green Dragonflight"] = {
1259433,
},
["[DNT] Create Icy Patch"] = {
1259437,
},
["Valdrakken Banded Barrel"] = {
1259441,
},
["Slicing"] = {
1259446,
},
["Skip Tea"] = {
1259447,
},
["[DNT] Sense Callum"] = {
1259450,
},
["Valdrakken Storage Crate"] = {
1259451,
},
["Victim Low Health"] = {
1259453,
},
["Ice Rink"] = {
1259456,
},
["Find an Opening"] = {
1259457,
},
["Furniture"] = {
1259458,
},
["Long Valdrakken Storage Crate"] = {
1259461,
},
["[DNT] Imperia Teleport Away"] = {
1259463,
},
["[DNT] Transform: Void Teleport"] = {
1259464,
},
["Heightened Rush"] = {
1259465,
},
["Disarmed Trap"] = {
1259467,
},
["Ensemble: Celestial Observer"] = {
1259468,
},
["[DNT] Mail Countdown"] = {
1259470,
},
["Rearmed Trap"] = {
1259472,
1259706,
},
["Collection: Wings of Awakening"] = {
1259474,
},
["Skyshard Entreaty"] = {
1259475,
1259476,
},
["Fast Action"] = {
1259480,
},
["Dragon-Bone Dice"] = {
1259481,
},
["Collection: Baby Murloc Satch-Shells"] = {
1259484,
},
["Zero In"] = {
1259485,
1259486,
},
["Icy Patch"] = {
1259488,
},
["[PH] Summon Attacker Red (Ice)"] = {
1259490,
},
["Flickering Steel"] = {
1259492,
1259493,
},
["Expert Duelist"] = {
1259498,
},
["Crescendo of Violence"] = {
1259499,
},
["Fractured Charge"] = {
1259500,
},
["Play RTC: CH 1 Q02 Lady Liadrin and Lothemar (RRN) OLD DONT USE"] = {
1259501,
},
["Play RTC: CH 1 Q03 The Snakes Retreat (RRN)"] = {
1259505,
},
["Prop Hunt - Get Furniture - [Planter]"] = {
1259507,
1259509,
},
["Prop Hunt - Get Furniture - [BE Table 06]"] = {
1259510,
},
["Prop Hunt - Get Furniture - [BE Table 01]"] = {
1259511,
},
["Prop Hunt - Get Furniture - [Chest]"] = {
1259512,
},
["Prop Hunt - Get Furniture - [Easel]"] = {
1259513,
},
["Prop Hunt - Get Furniture - [Chair]"] = {
1259514,
},
["Prop Hunt - Get Furniture - [Bench]"] = {
1259515,
1259524,
},
["Prop Hunt - Get Furniture - [Chaise]"] = {
1259516,
},
["Prop Hunt - Get Furniture - [Brazier]"] = {
1259517,
},
["Shadow of the Empyrean Requiem"] = {
1259518,
1264325,
1268775,
},
["Prop Hunt - Get Furniture - [Beanbag]"] = {
1259519,
},
["Prop Hunt - Get Furniture - [Book Stack]"] = {
1259520,
},
["Prop Hunt - Get Furniture - [Magic Bauble]"] = {
1259521,
},
["Prop Hunt - Get Furniture - [Storage Bag]"] = {
1259522,
},
["Prop Hunt - Get Furniture - [Stool]"] = {
1259523,
},
["Prop Hunt - Get Furniture - [Harp]"] = {
1259525,
},
["Prop Hunt - Get Furniture - [BLANK]"] = {
1259526,
1259527,
1259528,
1259571,
1259572,
1259573,
1259574,
1259575,
1259576,
1259577,
1259578,
1259579,
1259580,
1259581,
1259582,
1259583,
1259584,
1259585,
1259586,
1259587,
1259588,
1259589,
1259590,
1259592,
1259593,
1259594,
1259595,
1259596,
1259597,
1259598,
1259599,
1259600,
1259601,
1259602,
1259603,
1259604,
1259605,
1259606,
1259607,
1259608,
1259609,
1259610,
},
["Prop Hunt - Get Furniture - BE Grapes"] = {
1259529,
},
["Prop Hunt - Get Furniture - BE Wine Flute]"] = {
1259530,
},
["Prop Hunt - Get Furniture - BE Food Platter"] = {
1259531,
},
["Prop Hunt - Get Furniture - BE Dessert Platter"] = {
1259532,
},
["Prop Hunt - Get Furniture - BE Pitcher"] = {
1259533,
},
["Prop Hunt - Get Furniture - BE Bottle"] = {
1259534,
},
["Prop Hunt - Get Furniture - BE Candelabra"] = {
1259535,
},
["Prop Hunt - Get Furniture - BE Candle"] = {
1259536,
},
["Prop Hunt - Get Furniture - [BE Pillow]"] = {
1259537,
},
["Prop Hunt - Get Furniture - [BE Incense Burner]"] = {
1259538,
},
["Prop Hunt - Get Furniture - [BE Lantern]"] = {
1259539,
},
["Prop Hunt - Get Furniture - [BE Hourglass]"] = {
1259540,
},
["Prop Hunt - Get Furniture - [BE Scroll]"] = {
1259541,
},
["Prop Hunt - Get Furniture - [BE Scroll Stack]"] = {
1259542,
},
["Prop Hunt - Get Furniture - [BE Paint Pot]"] = {
1259543,
},
["Prop Hunt - Get Furniture - [BE Barrel]"] = {
1259544,
},
["Prop Hunt - Get Furniture - [BE Storage Jar]"] = {
1259545,
},
["Prop Hunt - Get Furniture - [BE Storage Jar 2]"] = {
1259546,
},
["Prop Hunt - Get Furniture - [BE Sack]"] = {
1259547,
},
["Prop Hunt - Get Furniture - [BE Sundial]"] = {
1259548,
},
["Prop Hunt - Get Furniture - [BE Book Row]"] = {
1259549,
},
["Spellbook"] = {
1259550,
},
["Prop Hunt - Get Furniture - [NB Bottle]"] = {
1259551,
},
["Prop Hunt - Get Furniture - [NB Basket]"] = {
1259552,
},
["Prop Hunt - Get Furniture - [NB Basket 2]"] = {
1259553,
},
["Prop Hunt - Get Furniture - [NB Spellbook 2]"] = {
1259554,
},
["Prop Hunt - Get Furniture - [NB Book Pile]"] = {
1259555,
},
["Prop Hunt - Get Furniture - [NB Candy Jar]"] = {
1259556,
},
["Prop Hunt - Get Furniture - [NB Centerpiece]"] = {
1259557,
},
["Prop Hunt - Get Furniture - [NB Fence Post]"] = {
1259558,
},
["Prop Hunt - Get Furniture - [NB Floor Pillow]"] = {
1259559,
},
["Prop Hunt - Get Furniture - [NB Pastry]"] = {
1259560,
},
["Prop Hunt - Get Furniture - [NB Fruit Basket]"] = {
1259561,
},
["Prop Hunt - Get Furniture - [NB Harp]"] = {
1259562,
},
["Prop Hunt - Get Furniture - [NB Jewelry Box]"] = {
1259563,
},
["Prop Hunt - Get Furniture - [NB Lantern]"] = {
1259564,
},
["Prop Hunt - Get Furniture - [NB Platter]"] = {
1259565,
},
["Prop Hunt - Get Furniture - [NB Scrollbag]"] = {
1259566,
},
["Prop Hunt - Get Furniture - [NB Wine Cask]"] = {
1259567,
},
["Prop Hunt - Get Furniture - [BE Glass Lamp]"] = {
1259568,
},
["Prop Hunt - Get Furniture - [BE Cooking Pot]"] = {
1259569,
},
["Prop Hunt - Get Furniture - [Empty Tookbox]"] = {
1259570,
},
["Deadly Pursuit"] = {
1259612,
1259613,
1259614,
},
["Cosmic Expansion"] = {
1259616,
1260022,
1260023,
1260075,
},
["Collect Champion Brawler's Gloves"] = {
1259617,
},
["Cosmic Sickness"] = {
1259618,
1260033,
},
["Engorged Protection"] = {
1259620,
},
["Training Rod of Polymorph"] = {
1259625,
},
["[DNT]Bubble of Reclamation"] = {
1259627,
1259628,
1259629,
1261308,
},
["Scourgelord Tyrannus"] = {
1259634,
},
["Gather Reinforcements"] = {
1259635,
},
["Escaped Captive"] = {
1259637,
},
["[DNT] Magnetic Object Turn-in Self-Ping"] = {
1259639,
},
["[DNT] Magnetic Object Grant Credit"] = {
1259640,
},
["[DNT] Magnetic Object Deposit Visual"] = {
1259643,
},
["Soulstorms"] = {
1259651,
1259661,
1259663,
1259664,
1259665,
},
["Impossibly Royal Roast"] = {
1259654,
},
["Thalassian Fillet"] = {
1259655,
},
["Flora Frenzy"] = {
1259660,
},
["Boulder Springs Hot Tub"] = {
1259673,
},
["Rusting Bolted Bench"] = {
1259675,
},
["Shredderwheel Storage Chest"] = {
1259681,
},
["Swirling Void"] = {
1259685,
},
["Sandbox Horse"] = {
1259687,
},
["Replica Awakening Machine Stasis Pod"] = {
1259690,
},
["Entering Reality"] = {
1259711,
},
["Dornogal Hanging Sconce"] = {
1259715,
},
["Play RTC: Ch 1 Q08 Zul'jarra Brings Down the Wind (DNT)"] = {
1259717,
},
["Sun-Blessed Ballista"] = {
1259720,
},
["Schmancy Goblin String Lights"] = {
1259724,
},
["Hanging out with Ani"] = {
1259760,
1259763,
},
["Reach Waterfall with Ani"] = {
1259770,
},
["Replica Rumbling Wastes Drill Pod"] = {
1259778,
},
["Forgeground Market Bins"] = {
1259784,
},
["Ride Sandbox Horse"] = {
1259787,
},
["Shield Buckling"] = {
1259788,
},
["Burned Tree"] = {
1259793,
},
["Dornogal Bookcase"] = {
1259796,
},
["Summon Captive Stalker"] = {
1259797,
},
["[DNT] Rally the Shadowguard"] = {
1259798,
1259800,
},
["Meadery Storage Chest"] = {
1259805,
},
["Periodic Attack (DNT)"] = {
1259806,
},
["Act 1 Testing Prep"] = {
1259808,
},
["[DNT] Tree - Alive"] = {
1259809,
},
["Shattered Totem"] = {
1259810,
},
["Practiced Pestilence"] = {
1259811,
},
["Aln-Touched Frenzy"] = {
1259814,
1259819,
},
["Potent Soul Shards"] = {
1259815,
},
["Freywold Table"] = {
1259818,
},
["Disturbed Ground"] = {
1259820,
},
["[DNT]Despawn Timer"] = {
1259828,
},
["[DNT] Summon Pinata"] = {
1259835,
},
["[DNT] Pinata Timer"] = {
1259836,
},
["[DNT] Sling-a-ma-jig Aura Maintain"] = {
1259837,
},
["Seeds of Destruction"] = {
1259838,
},
["Collect Silvermoon Gemmed Chair"] = {
1259841,
},
["Collect Silvermoon Bench"] = {
1259843,
},
["Collect Silvermoon Fencepost"] = {
1259844,
},
["Collect Sin'dorei Sleeper"] = {
1259847,
},
["Collect Razorwind Shores Front Door"] = {
1259849,
},
["Silver Simulacrum"] = {
1259851,
},
["[DNT] Challenge 01 Tracking"] = {
1259868,
},
["[DNT] Challenge 02 Tracking"] = {
1259871,
},
["[DNT] Challenge 03 Tracking"] = {
1259873,
},
["[DNT] Challenge 04 Tracking"] = {
1259874,
},
["[DNT] Challenge 05 Tracking"] = {
1259875,
},
["[DNT] Challenge 06 Tracking"] = {
1259877,
},
["[DNT] Challenge 07 Tracking"] = {
1259878,
},
["[DNT] Challenge 08 Tracking"] = {
1259879,
},
["[DNT] Challenge 09 Tracking"] = {
1259880,
},
["[DNT] Challenge 10 Tracking"] = {
1259881,
},
["Ritual Drums"] = {
1259882,
1259887,
1261451,
1262900,
},
["Prickly Plum Juice"] = {
1259899,
1259901,
1259902,
1259926,
},
["[DNT] Teleport to Zuldazar"] = {
1259916,
},
["[DNT] [AUTOGEN] Collect Legion's Fel Brazier - DO NOT USE - new asset in place"] = {
1259919,
},
["[DNT] Teleport to Zim'Torga"] = {
1259920,
},
["[DNT] Teleport to Har'koa"] = {
1259924,
},
["Channel: Cosmic Void Breath [DNT]"] = {
1259927,
1259929,
1259931,
},
["Channel: Cosmic Void [DNT]"] = {
1259930,
},
["Kaldorei Flute"] = {
1259933,
1259934,
},
["Stable Arcanocrystal"] = {
1259935,
},
["Challenge Mode Start"] = {
1259952,
},
["Arcane Acrobatics"] = {
1259978,
},
["[DNT] Air Control"] = {
1259982,
},
["Trigger Wrathion (DNT)"] = {
1259996,
},
["Fortune's Waving Cat"] = {
1259999,
},
["Algari Fence"] = {
1260005,
},
["Cook Conversation with Ani"] = {
1260006,
},
["Grim Focus"] = {
1260008,
1260013,
},
["[DNT]Fortune's Waving Cat Expired"] = {
1260009,
},
["Prop Hunt - Player Aura - Player - Detect Hider (Practice)"] = {
1260011,
},
["Umbral Beams"] = {
1260015,
1260028,
1260029,
1260030,
1260204,
1266016,
1266017,
1266019,
1266021,
},
["Cheer Ani On EAB - [DNT]"] = {
1260016,
},
["Cheer for Ani"] = {
1260017,
},
["Simulacrum Backlash"] = {
1260018,
1260019,
},
["Swifter Pursuit"] = {
1260021,
},
["[DNT][No Visual]Cancel Aura"] = {
1260025,
},
["[DNT] Personal Phase Aura - Mor'duun Fight"] = {
1260032,
},
["Algari Fencepost"] = {
1260044,
},
["[DNT] Level 80 Skip"] = {
1260045,
},
["Primordial Roar"] = {
1260046,
1260052,
},
["[DNT] Coiling Suffication - Blocker"] = {
1260047,
},
["[DNT] Stay Awhile Aura"] = {
1260049,
1277522,
1277524,
},
["The Professor's Pentagold Polyhedron"] = {
1260050,
},
["[DNT] Phase 1 Skip"] = {
1260051,
},
["Ani Jump [DNT]"] = {
1260056,
},
["Collect Draconic Sconce"] = {
1260067,
},
["Collect Valdrakken Oven"] = {
1260068,
},
["Collect Draconic Scribe's Basin"] = {
1260069,
},
["Collect Five Flights' Grimoire"] = {
1260070,
},
["Collect Silvermoon Fence"] = {
1260071,
},
["Collect Silvermoon Front Door"] = {
1260072,
},
["[Not Show]Water Jet"] = {
1260073,
},
["[DNT] Netherstorm Horde Dresser"] = {
1260074,
},
["[DNT] Netherstorm Horde Chest"] = {
1260077,
},
["[DNT] Netherstorm Horde Crate"] = {
1260078,
},
["Lightshielded Blossom"] = {
1260084,
},
["[DNT]Tidepiercer's Rush"] = {
1260085,
},
["[DNT] Netherstorm Horde Barrel"] = {
1260087,
},
["Rift Cataclysm"] = {
1260088,
1260247,
1263843,
},
["[DNT] Caught Creature - Cosmetic Aura"] = {
1260090,
1294678,
},
["Octagonal Ochre Window"] = {
1260096,
},
["[DNT] Event Delay Push"] = {
1260098,
1260099,
},
["Gundargaz Candelabra"] = {
1260172,
},
["Unstable Empowerment"] = {
1260173,
1305774,
},
["Light-Shielded Blossom"] = {
1260195,
},
["[DNT] Drink Potion"] = {
1260211,
1260232,
1265375,
},
["Dornogal Framed Rug"] = {
1260215,
},
["Collect Open Rust-Plated Storage Crate"] = {
1260218,
},
["Collect Leftover Undermine Takeout"] = {
1260219,
},
["Collect Razorwind Standing Tusk"] = {
1260220,
},
["Collect Kharanos Stone Bed"] = {
1260221,
},
["Collect Shadowforge Lamppost"] = {
1260222,
},
["Jaina's Protection"] = {
1260225,
1260233,
1260242,
},
["[DNT] Air Control - Brake"] = {
1260231,
},
["Warmonger's Versatility"] = {
1260237,
},
["Recovering Trinket"] = {
1260239,
},
["Collect Ornate Dwarven Wardrobe"] = {
1260241,
},
["Fetid Dartfrog Idol"] = {
1260244,
1260522,
1260734,
},
["Recovering Strength"] = {
1260245,
1260302,
},
["Warmonger's Distinction"] = {
1260249,
},
["Breath Meter - Decrease"] = {
1260252,
1293688,
},
["Breath Meter - Increase"] = {
1260253,
},
["Griftah's Fool-Proof Embellishing Powder"] = {
1260254,
},
["Uncrowned's Bloody Ledger"] = {
1260257,
1260258,
},
["Ranger-Captain's Iridescent Insignia"] = {
1260265,
},
["Silverstrike Trick Shot"] = {
1260266,
},
["Nocturnal Yield"] = {
1260271,
},
["Ashes of Inspiration"] = {
1260272,
},
["Collect Qalashi Goulash"] = {
1260274,
},
["Collect Sunsmoke Censer"] = {
1260275,
},
["Collect Razorwind Porch Chair"] = {
1260276,
},
["Collect Purified Troll Pendant"] = {
1260280,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_RopeKnot01.m2"] = {
1260281,
},
["Patient Zero"] = {
1260285,
},
["Experiencing History as a Troll"] = {
1260305,
1261109,
1261150,
1281858,
1281859,
1281860,
},
["Slingshot"] = {
1260309,
1260487,
1260575,
},
["Send Manacite"] = {
1260310,
},
["Send Vantacite"] = {
1260311,
},
["Dummy - Consume Reagents [DNT]"] = {
1260314,
1260496,
},
["Too Heavy To Punt"] = {
1260315,
},
["Stretch Elastic!"] = {
1260317,
1260318,
1260486,
1260570,
},
["Teleport to Arathi Highlands"] = {
1260320,
},
["Undermine Bean Bag Chair"] = {
1260326,
},
["Zhevra-Stripe Rug"] = {
1260328,
},
["[DNT] Boss Corpse Phase Shift"] = {
1260329,
},
["Valdrakken Blossomfruit Platter"] = {
1260331,
},
["[DNT] Netherstorm Horde Wagon"] = {
1260332,
},
["Bruffalon Rib Platter"] = {
1260333,
},
["Caramel Mint Noodle Dish"] = {
1260334,
},
["[DNT] Air Control - Forward Nudge"] = {
1260336,
},
["Boralus-Style Lobster Platter"] = {
1260337,
},
["Deactivated Atomic Recalibrator"] = {
1260349,
},
["Gnomish Tesla Mega-Coil"] = {
1260352,
},
["Untainted Grove Crawler"] = {
1260354,
},
["Echo of Aln'sharan"] = {
1260356,
},
["[DNT] Cancel sit in bench vehicle"] = {
1260357,
},
["Collect Shadowforge Stone Chair"] = {
1260360,
},
["[DNT] [AUTOGEN] Collect Kharanos Stone Bed - DO NOT USE - new asset present"] = {
1260361,
},
["Collect Wingrest Signal Brazier"] = {
1260363,
},
["Collect Valdrakken Hanging Lamp"] = {
1260364,
},
["Collect Valdrakken Lamppost"] = {
1260365,
},
["Collect Valdrakken Hanging Cauldron"] = {
1260366,
},
["Breath of Air"] = {
1260398,
},
["Full Lungs"] = {
1260411,
},
["Mechagon Miniature Artificial Sun"] = {
1260425,
},
["Surface!"] = {
1260426,
},
["Dimensional Slash"] = {
1260427,
1260448,
1260482,
1260506,
1260513,
1260838,
1260839,
},
["[DNT] Ritual Teleport - Interact"] = {
1260428,
},
["Divine Exaction"] = {
1260429,
},
["[DNT] Ritual Teleport - Apply Root + Stun"] = {
1260430,
},
["[DNT] Ritual Teleport - Teleport"] = {
1260431,
1260471,
},
["[DNT] Ritual Teleport - Maintain Summon"] = {
1260434,
},
["[DNT] Ritual Teleport - Ride Vehicle, Reverse Cast"] = {
1260435,
},
["[DNT] Ritual Teleport - Ride Vehicle, Aura"] = {
1260436,
},
["[DNT] Ritual Teleport - Summon"] = {
1260442,
},
["[DNT] Ritual Teleport - Cancel All + Teleport"] = {
1260447,
},
["[DNT]Water Higher"] = {
1260457,
},
["Red Dazar'alor Rug"] = {
1260458,
},
["Nullsight"] = {
1260459,
},
["[DNT] Ritual Teleport - Maintain Vis on Passenger"] = {
1260466,
},
["[DNT] Ritual Teleport - Shortsighted Darkness"] = {
1260467,
},
["[DNT] Ritual Teleport - Cancel All"] = {
1260472,
},
["[DNT] Chisel Bunny Cosmetic"] = {
1260473,
},
["[DNT] Ritual Teleport - Take Chisel, AICast"] = {
1260474,
},
["Zanchuli Tapestry"] = {
1260475,
},
["Accept the Gift"] = {
1260476,
},
["Umbric's Return-o-matic"] = {
1260477,
},
["[DNT] Sling-a-ma-jig Aura Cancel"] = {
1260479,
},
["[DNT] Fling Enemy Visual"] = {
1260481,
1260488,
1260573,
},
["Verdant Rutaani Seed"] = {
1260483,
},
["Chronoboon"] = {
1260484,
},
["Zandalari Ritual Drum"] = {
1260485,
},
["Squishable Stompable Aura [DNT]"] = {
1260489,
},
["Zandalari Skullfire Lamp"] = {
1260492,
},
["[DNT] Callum Conditional Name"] = {
1260493,
},
["Purple Smoke Bubbly [DNT]"] = {
1260499,
},
["Flag Tracking Quest and Push Loot [DNT]"] = {
1260500,
},
["Small Mask of Bwonsamdi, Loa of Graves"] = {
1260501,
},
["Zuldazar Fencepost"] = {
1260508,
},
["Spiritfont"] = {
1260511,
1260565,
1260670,
1260677,
1260680,
},
["[DNT] Teleport to Durnholde"] = {
1260521,
},
["[DNT]Wind Orb Controller"] = {
1260563,
},
["Zuldazar Fence"] = {
1260564,
},
["Hexing Strike"] = {
1260567,
1260744,
},
["Energy Cycles"] = {
1260568,
},
["Siphoning Wind"] = {
1260569,
1260572,
1260594,
},
["Gilded Zandalari Table"] = {
1260577,
},
["Necromantic Vigor"] = {
1260579,
1260746,
},
["[DNT] Talking Head: Scenario C1 S4"] = {
1260580,
},
["[DNT]Show Energy"] = {
1260582,
},
["Boralus Barrel"] = {
1260583,
},
["Cat Scratch"] = {
1260589,
},
["Radiant Plume"] = {
1260592,
1260615,
1265806,
},
["Proudmoore Shipping Crate"] = {
1260593,
},
["[DNT] Teleport to Seeker Waiting Room"] = {
1260595,
},
["Boralus Bookshelf"] = {
1260596,
},
["Spirit Slam"] = {
1260597,
},
["Snowy Delivery!"] = {
1260598,
},
["[DNT] Teleport to Tower Entrance"] = {
1260600,
},
["[DNT] Leona Returns"] = {
1260613,
},
["Spellfire Salvo"] = {
1260616,
},
["Elevated Stagger"] = {
1260619,
},
["[DNT] Teleport to Hider Start"] = {
1260621,
},
["Unlocking Console..."] = {
1260622,
},
["[DNT] Set Worldstate value"] = {
1260623,
},
["Gloom-Spattered Dreadscale"] = {
1260627,
1260633,
1263141,
1263332,
},
["Soul Blades"] = {
1260628,
},
["[DNT]Wind Gauntlet Off Visual Spell"] = {
1260629,
},
["Vilebranch Alacrity"] = {
1260631,
},
["Totemic Momentum"] = {
1260644,
},
["Gnome Punter Knockback Aura"] = {
1260646,
},
["Gnome Punter Knockback Aura 01"] = {
1260649,
},
["Collect Stormwind Forge"] = {
1260651,
},
["Collect Conjured Archive of the Tirisgarde"] = {
1260652,
},
["Collect Illidari Tent"] = {
1260653,
},
["Collect Replica Hammer of Khaz'goroth"] = {
1260654,
},
["Collect Large Legion Candle"] = {
1260655,
},
["Collect Small Legion Candle"] = {
1260656,
},
["Collect Replica Chronicle of Ages"] = {
1260657,
},
["[DNT] Teleport to MyPoint"] = {
1260658,
},
["Collect Arcan'dor Cutting Fountain"] = {
1260659,
},
["Collect Nightspire Fountain"] = {
1260660,
},
["Collect Magistrix's Garden Fountain"] = {
1260661,
},
["[DNT] Gnome Punter Knockback Aura 02 - Knockback"] = {
1260662,
},
["Collect Silvermoon Training Dummy"] = {
1260663,
},
["Collect Purified Troll Amulet"] = {
1260664,
},
["[DNT] Holiday Pole Visual"] = {
1260665,
},
["Crafting the Perfect Snowball"] = {
1260672,
},
["Pyrocosm"] = {
1260673,
},
["Xal'atath"] = {
1260687,
},
["Brennadam Grinder"] = {
1260691,
},
["Stormsong Stove"] = {
1260692,
},
["Suramar Fence"] = {
1260693,
},
["[DNT] Ritual Circle Drawing - 01"] = {
1260694,
},
["Suramar Fencepost"] = {
1260695,
},
["[DNT] Ritual Circle Drawing 01"] = {
1260696,
},
["[DNT] Portal Bunny Cosmetic"] = {
1260697,
},
["Tauren Soup Pot"] = {
1260698,
},
["Stepping Through"] = {
1260699,
},
["Suramar Containment Cell"] = {
1260700,
},
["Ren'dorei Spirit"] = {
1260702,
},
["(DNT) Summon Valeera For 10 Seconds"] = {
1260703,
},
["Tauren Storage Chest"] = {
1260704,
},
["[DNT] Shadow Chisel"] = {
1260706,
},
["[DNT] Q02ab Accepted"] = {
1260708,
},
["Vilebranch Sting"] = {
1260709,
1261658,
},
["Covered Square Suramar Table"] = {
1260711,
},
["Oblivion's Wrath"] = {
1260712,
1260714,
1260716,
1260718,
1281728,
1281734,
1281735,
},
["Rootwalker"] = {
1260715,
},
["[DNT] DEV - 12.0 Z2 Campaign NOT Complete"] = {
1260717,
},
["Nightborne Jeweler's Table"] = {
1260719,
},
["Rootwalking: Teldrassil"] = {
1260722,
},
["Suramar Storage Crate"] = {
1260730,
},
["Suramar Dresser"] = {
1260737,
},
["[DNT] Jump Charge, Shadow"] = {
1260739,
},
["[DNT] Jump Charge, Orin"] = {
1260740,
},
["Collect Sanctuary's Horadric Cube"] = {
1260747,
},
["Fetid Dart"] = {
1260748,
},
["[DNT] Teleport to Deepholme"] = {
1260749,
},
["Bad Dreams"] = {
1260751,
},
["Haranir Child"] = {
1260756,
},
["Shaded Suramar Window"] = {
1260757,
},
["Haranir Child - Cancel Aura"] = {
1260759,
},
["Thalassian Competitor's Bow"] = {
1260760,
},
["Tauren Leather Fence"] = {
1260762,
},
["Guardian's Edict"] = {
1260763,
1260826,
1260832,
},
["[DNT] Scene Blocker"] = {
1260764,
},
["Tauren Fencepost"] = {
1260765,
},
["Drawing Runes"] = {
1260767,
},
["[DNT] Void Rift Opens"] = {
1260768,
},
["Shal'dorei Open-Air Tent"] = {
1260769,
},
["Random Choice - Hard [DNT]"] = {
1260772,
},
["Random Choice - Nightmare [DNT]"] = {
1260773,
},
["Circular Shal'dorei Rug"] = {
1260774,
},
["Slingshot - Generic"] = {
1260775,
},
["Stalker's Serration"] = {
1260776,
},
["[DNT] Cosmetic - Fake Combat"] = {
1260782,
1260791,
1260804,
1260807,
1260817,
},
["Steward's Bauble"] = {
1260784,
1260809,
1260815,
},
["RPE - Return (DNT)"] = {
1260794,
},
["Rootwalking: Amirdrassil"] = {
1260806,
},
["Eyes of the Sentinel"] = {
1260810,
},
["[DNT] Void Swirls and Precast Hand"] = {
1260812,
},
["Light's End"] = {
1260816,
1284699,
},
["[DNT] Remove Item - A Tattered Ball"] = {
1260822,
},
["Trap: Void Sphere [original]"] = {
1260825,
},
["[DNT] 12.0 Dungeon - Windrunner Spire - Sound Squisher"] = {
1260834,
1283555,
1284737,
1286560,
1297944,
1311114,
},
["Dissolve [DNT]"] = {
1260836,
1284983,
1285064,
},
["Abyssal Rain"] = {
1260837,
1260843,
1260847,
1260849,
1260865,
},
["[DNT] Quest Turn In"] = {
1260840,
1285907,
},
["[DNT] Cosmetic - Loa Dissolve In"] = {
1260844,
1292363,
},
["[DNT] Cosmetic - Loa Dissolve Out"] = {
1260854,
},
["Teleport Hakkar (DNT)"] = {
1260858,
1262419,
},
["[DNT] Cosmetic - Loa Channeling"] = {
1260863,
},
["Wretched Dredger's Brand"] = {
1260864,
},
["X-treme Winter Blaster"] = {
1260869,
},
["Wetland Surge"] = {
1260870,
},
["Winter Blast!"] = {
1260871,
1260882,
},
["[DNT] Cosmetic - Mor'duun Dies"] = {
1260872,
1260885,
1285192,
},
["Prop Hunt Power Up Visual: Speed"] = {
1260873,
},
["Primal Catalyst"] = {
1260874,
1260880,
},
["Collect Smoke Lamppost"] = {
1260891,
},
["Collect Gilnean Banded Crate"] = {
1260897,
},
["Collect Small Gilnean Table"] = {
1260901,
},
["Collect Replica Tome of Blighted Implements"] = {
1260903,
},
["Collect Tauren Jeweler's Roller"] = {
1260911,
},
["Collect [DNT] Tauren Soup Pot - do not use - new asset"] = {
1260912,
},
["Collect Zandalari War Chandelier"] = {
1260915,
},
["[DNT] Teleport to Echo Isles"] = {
1260921,
},
["Collect Pentagonal Valdrakken Tapestry"] = {
1260926,
},
["Collect Amani Crafter's Tool Rack"] = {
1260927,
},
["Collect Hash'ey Heartbroth Cauldron"] = {
1260928,
},
["Collect Amani Spearhunter's Spit"] = {
1260929,
},
["Collect Empty Amani Cauldron"] = {
1260930,
},
["Collect Carved Idol of Nalorakk, Loa of War"] = {
1260931,
},
["Collect Banner of the Amani Tribe"] = {
1260932,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Incense01.m2"] = {
1260933,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_SmallTent01.m2"] = {
1260934,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_Awning02.m2"] = {
1260935,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_SmallTent02.m2"] = {
1260936,
},
["Collect Carved Idol of Jan'alai, Loa of Fire"] = {
1260978,
},
["Collect Boiling Amani Cauldron"] = {
1260979,
},
["Summon Add 04"] = {
1260982,
1260983,
},
["Wine Barrel"] = {
1260985,
},
["[DNT] Name and Ranged Weapon Override: Ferocious Pitfighter"] = {
1260986,
},
["Frostwall Forge"] = {
1260987,
},
["Blackrock Weapon Rack"] = {
1260988,
},
["[DNT] Infused"] = {
1260989,
},
["Ancestral Signal Brazier"] = {
1260990,
},
["Draenethyst String Lights"] = {
1261008,
},
["Kaiju Buff"] = {
1261009,
},
["Salhadaar Buff"] = {
1261010,
},
["Fan Of Thorns"] = {
1261011,
1261013,
1261015,
},
["Rootwalking: Shaladrassil"] = {
1261018,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 15: Interact, Untripped (Hufton)"] = {
1261020,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 15: Interact, Tripped (Hufton)"] = {
1261021,
},
["Rootwalking: Nordrassil"] = {
1261022,
},
["Bash Tree (DNT)"] = {
1261024,
},
["Draenei Stargazer's Telescope"] = {
1261025,
},
["Frostwall Architect's Table"] = {
1261027,
},
["Frostwall Elevated Brazier"] = {
1261032,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 14: Interact, Untripped (Hufton)"] = {
1261033,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 14: Interact, Tripped (Hufton)"] = {
1261034,
},
["[DNT] Mod Scale + Base"] = {
1261035,
},
["Cloying Power"] = {
1261036,
1261038,
},
["[DNT] Remove Item - A Lost Hunting Knife"] = {
1261037,
},
["Mislaid Curiosity"] = {
1261039,
},
["Haranir Hunter"] = {
1261041,
},
["Haranir Hunter - Cancel Aura"] = {
1261042,
},
["Unconditional Worship"] = {
1261043,
1261163,
1261164,
1261172,
1261178,
1261206,
1261207,
1261208,
1261209,
1261210,
1261211,
1261212,
1261213,
1261397,
1261398,
1261399,
1261400,
1261401,
1261402,
1261403,
1261404,
1261405,
1266791,
1266792,
1266793,
1266794,
},
["Wooden Shipping Crate"] = {
1261045,
},
["Just Warming Up"] = {
1261048,
},
["Broad Strokes"] = {
1261049,
},
["Powerful Momentum"] = {
1261050,
},
["Tactical Edge"] = {
1261051,
1261185,
},
["[DNT] Ramparts are Vulnerable Scene"] = {
1261055,
1284939,
},
["Crushing Combo"] = {
1261056,
1261189,
},
["Soften Them Up"] = {
1261061,
1261220,
},
["Orcish Banded Barrel"] = {
1261066,
},
["Draenic Basin"] = {
1261071,
},
["Lil Loa"] = {
1261072,
1276972,
},
["Uncrowned's Alchemical Codex"] = {
1261073,
1261074,
},
["Draenethyst Sconce"] = {
1261075,
},
["Uncrowned's Playbook of Subterfuge"] = {
1261076,
1261077,
},
["Etheric Victory [DNT]"] = {
1261078,
},
["Infused Splinters"] = {
1261080,
},
["Blackrock Bunkbed"] = {
1261081,
},
["Polished Focus"] = {
1261082,
},
["Collect Bronze Banner of the Exiled"] = {
1261084,
},
["Collect Draenei Smith's Anvil"] = {
1261085,
},
["Collect Draenei Holo-Dais"] = {
1261086,
},
["Collect Draenei Holo-Path"] = {
1261087,
},
["Collect Draenei Crystal Forge"] = {
1261088,
},
["Collect Dalaran Runic Anvil"] = {
1261089,
},
["Collect Stoppered Black Potion"] = {
1261090,
},
["Collect Gilnean Pitchfork"] = {
1261091,
},
["Collect Pandaren Alchemist's Retort"] = {
1261092,
},
["Collect Orcish Felblood Cauldron"] = {
1261093,
},
["Collect Starry Scrying Pool"] = {
1261094,
},
["Haranir Elder"] = {
1261095,
},
["Collect Boralus Bottle Lamp"] = {
1261096,
},
["Collect Zandalari Bottle Shipment"] = {
1261097,
},
["Collect Aspirant's Meditation Pool"] = {
1261098,
},
["Collect Bejeweled Venthyr Chalice"] = {
1261099,
},
["Collect Veil-Secured Animacone"] = {
1261100,
},
["Collect Sintallow Candles"] = {
1261101,
},
["Collect Dragon's Elixir Bottle"] = {
1261102,
},
["Collect Tapestry of the Five Flights"] = {
1261103,
},
["Attuned Familiar"] = {
1261106,
},
["Light Within"] = {
1261111,
1261113,
1261159,
1261160,
},
["Haranir Elder - Cancel Aura"] = {
1261121,
},
["Orcish Sleeping Cot"] = {
1261122,
},
["Soul Miser"] = {
1261147,
1261181,
},
["[DNT] Remove Item - A Rolled-Up Pillow"] = {
1261152,
},
["Augmented Stormray"] = {
1261155,
},
["[DNT] Gift of the Cycle - Treasure Tracking"] = {
1261157,
},
["Grand Teleport"] = {
1261162,
},
["[DNT] Challenge 02 Visual"] = {
1261170,
},
["Flourishing"] = {
1261171,
},
["Sticky Legs"] = {
1261183,
1261184,
},
["[DNT] Cancel Scenes"] = {
1261187,
},
["Boomstick"] = {
1261193,
1261215,
},
["Collect Aldor Stellar Console"] = {
1261194,
},
["Collect Mark of the Mages' Eye"] = {
1261195,
},
["Collect Twilight Fire Canister"] = {
1261196,
},
["Collect Pandaren Table Lamp"] = {
1261197,
},
["Collect Intense Mogu Brazier"] = {
1261198,
},
["Collect Venthyr Anima Bottle"] = {
1261199,
},
["Collect Razorwind Covered Well"] = {
1261200,
},
["Collect Apothecary's Worktable"] = {
1261201,
},
["Collect Stampwhistle's Postal Portal"] = {
1261204,
},
["Collect Nerubian Alchemist's Retort"] = {
1261205,
},
["Midnight Orbs - On Race"] = {
1261214,
},
["RP Chat Bubble on Dezco [DNT]"] = {
1261225,
},
["RP Chat Bubble on Faol [DNT]"] = {
1261226,
},
["[DNT] Void Dragon Stomp"] = {
1261228,
},
["Wildfire Shells"] = {
1261229,
},
["Argussian Circular Rug"] = {
1261231,
},
["Karabor Bed"] = {
1261232,
},
["Pandaren Alchemist's Retort"] = {
1261233,
},
["Pandaren Fireplace"] = {
1261234,
},
["Pandaren Signal Brazier"] = {
1261235,
},
["Halfhill Cookpot"] = {
1261236,
},
["Hanging Paper Lanterns"] = {
1261237,
},
["Pandaren Wooden Table"] = {
1261238,
},
["Square Pandaren Table"] = {
1261239,
},
["Lucky Traveler's Bench"] = {
1261240,
},
["Lorewalker's Bookcase"] = {
1261241,
},
["Jade Temple Dragon Fountain"] = {
1261242,
},
["Pandaren Stone Wall"] = {
1261243,
},
["Pandaren Stone Post"] = {
1261244,
},
["Serenity Peak Tent"] = {
1261245,
},
["Wise Pandaren's Bed"] = {
1261248,
},
["Pandaren Meander Rug"] = {
1261250,
},
["Portal Progress"] = {
1261252,
},
["Gilnean Cauldron"] = {
1261255,
},
["Gilnean Pitchfork"] = {
1261256,
},
["Gilnean Problem Solver"] = {
1261258,
},
["Gilnean Wooden Table"] = {
1261259,
},
["Dark Liturgy"] = {
1261260,
},
["Pumping Bellows"] = {
1261261,
},
["[DNT] Sideras Name Replace"] = {
1261263,
},
["Gilnean Rocking Chair"] = {
1261278,
},
["Shovelling"] = {
1261280,
},
["[dnt] Kifaan Uses Tracking Device"] = {
1261285,
},
["Gilnean Wall Shelf"] = {
1261288,
},
["[DNT]Add 1 murloc to bubble"] = {
1261290,
},
["Fiery Dragonhawk"] = {
1261291,
},
["Peridot Dragonhawk"] = {
1261293,
},
["Umbral Dragonhawk"] = {
1261296,
},
["[DNT] Shadow Chisel Impact"] = {
1261297,
},
["Crimson Dragonhawk"] = {
1261298,
},
["Cobalt Dragonhawk"] = {
1261302,
},
["Smoke Sconce"] = {
1261305,
},
["Binding Spores"] = {
1261306,
1261309,
},
["[DNT] Name Override: Mischievous Shadow"] = {
1261311,
},
["Garfrost"] = {
1261312,
},
["Amani Sharptalon"] = {
1261316,
},
["Surwich Expedition Tent"] = {
1261317,
},
["[DNT] Orin Phase Shift"] = {
1261318,
},
["Bestow Mandate of Sacred Death"] = {
1261321,
},
["Crimson Silvermoon Hawkstrider"] = {
1261322,
},
["Cerulean Hawkstrider"] = {
1261323,
},
["Dalaran Runic Anvil"] = {
1261327,
},
["[DNT]  Teleport - Red Visual"] = {
1261328,
},
["Draenei Holo-Dais"] = {
1261331,
},
["Duskbrute Harrower"] = {
1261332,
},
["Contained Stormarion Defender"] = {
1261334,
},
["Preyseeker's Hubris"] = {
1261336,
},
["Preyseeker's Wrath"] = {
1261337,
},
["Preyseeker's Nightmare"] = {
1261338,
},
["Cosmic Portal"] = {
1261339,
},
["Draenei Holo-Path"] = {
1261340,
},
["Windswept Dive"] = {
1261345,
1261346,
},
["Bronze Banner of the Exiled"] = {
1261347,
},
["Blessed Amani Burrower"] = {
1261348,
},
["Giganto Manis"] = {
1261349,
},
["Witherbark Pango"] = {
1261351,
},
["Forbidden Reach Endeavor [DNT]"] = {
1261354,
},
["Amani Blessed Bear"] = {
1261357,
},
["Draenei Crystal Forge"] = {
1261359,
},
["Ancestral War Bear"] = {
1261360,
},
["Witherbark Warbear Mother"] = {
1261362,
},
["Necromantic Upheaval"] = {
1261363,
1261366,
1261367,
1261370,
1261371,
},
["[DNT] Challenge 03 Slow"] = {
1261365,
},
["Amani Hex Bear"] = {
1261369,
},
["Eversong Woods Endeavor [DNT]"] = {
1261380,
},
["Draenei Smith's Anvil"] = {
1261383,
},
["Relinquished Scarlet Charger"] = {
1261391,
},
["[DNT] xxSummon Square Area"] = {
1261394,
},
["Ghoulish Strength"] = {
1261407,
},
["Kun Lai Endeavor [DNT]"] = {
1261410,
},
["Teleport Sickness"] = {
1261411,
},
["Armor of Souls"] = {
1261414,
},
["[DNT] Challenge 04 Throw Fruit"] = {
1261415,
1261455,
1261456,
1261457,
1261458,
1261654,
1261670,
},
["Mechagon Endeavor [DNT]"] = {
1261417,
},
["[DNT] Cosmetic Aura - Fish Basket"] = {
1261418,
},
["Lightbloom Volley"] = {
1261419,
},
["Trophy (DNT)"] = {
1261421,
},
["Faction Override - Alliance to Horde (DNT)"] = {
1261424,
1286351,
},
["Isle of Quel'Danas - Environment Set Default"] = {
1261426,
},
["Isle of Quel'Danas - Environment Set 00"] = {
1261427,
},
["[DNT] Fish Pickup"] = {
1261428,
},
["Wand Sheath [DNT]"] = {
1261430,
},
["Isle of Quel'Danas - Environment Set 01"] = {
1261431,
},
["Isle of Quel'Danas - Environment Set 02"] = {
1261432,
},
["[DNT]  Teleport - Green Visual"] = {
1261433,
},
["Isle of Quel'Danas - Environment Set 03"] = {
1261434,
},
["Isle of Quel'Danas - Environment Set 04"] = {
1261435,
},
["[DNT]  Teleport - Orange Visual"] = {
1261441,
},
["Good Stew"] = {
1261445,
},
["[DNT]  Teleport - Purple Visual"] = {
1261447,
},
["Refined Essence"] = {
1261452,
},
["Gathering Grapes"] = {
1261453,
},
["[DNT] RP Approach - Clone Attack"] = {
1261454,
1261471,
1261472,
},
["Reign of the Fallen"] = {
1261460,
},
["Area"] = {
1261461,
1261462,
},
["[DNT] Summon Leona Q02"] = {
1261463,
1261464,
},
["Collect Naaru Crystal Icon"] = {
1261465,
},
["Collect Tale of the Penultimate Lich King"] = {
1261467,
},
["Collect Large Brazier of Elune"] = {
1261468,
},
["Collect Drained Dark Heart of Galakrond"] = {
1261469,
},
["Collect Scroll of K'aresh's Fall"] = {
1261470,
},
["Collect Tome of the Survivor"] = {
1261473,
},
["Collect Slate Cobblestone Pair"] = {
1261477,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_Awning01.m2"] = {
1261486,
},
["Collect Silvermoon Energy Focus"] = {
1261488,
},
["Thalassian Competitor's Cloth Tip-Toes"] = {
1261490,
},
["Thalassian Competitor's Leather Sliders"] = {
1261491,
},
["Thalassian Competitor's Mail Footlinks"] = {
1261492,
},
["Thalassian Competitor's Plate Dunkers"] = {
1261493,
},
["Stoppered Black Potion"] = {
1261495,
},
["[DNT] Channeling Ritual"] = {
1261496,
},
["Shadowforge Sconce"] = {
1261497,
},
["Steel Ironforge Emblem"] = {
1261499,
},
["Tirisfal Hollow Campfire"] = {
1261501,
},
["Gnomish Steam-Powered Bed"] = {
1261504,
},
["Collect Slate Cobblestone"] = {
1261506,
},
["Collect Iron-Reinforced Wooden Window"] = {
1261507,
},
["Collect Slate Cobblestone Path"] = {
1261508,
},
["Dark Iron Table Saw"] = {
1261509,
},
["Collect Slate Cobblestone Trio"] = {
1261510,
},
["Collect Suramar Stepping Stone"] = {
1261511,
},
["Phased (DNT)"] = {
1261512,
},
["Collect Zandalari War Torch"] = {
1261513,
},
["Collect Trueshot Lodge Food Nook"] = {
1261514,
},
["Collect Replica Saga of the Valarjar"] = {
1261515,
},
["Collect Tauren Storyteller's Frame"] = {
1261516,
},
["Collect \"Portrait of the Artist as a Young Goblin\" Painting"] = {
1261517,
},
["Collect Zandalari War Brazier"] = {
1261518,
},
["[DNT] Clean Up Corpses"] = {
1261519,
},
["Amani Justice"] = {
1261520,
1261522,
},
["Race Completed [DNT]"] = {
1261521,
},
["Collect Highmountain Tanner's Frame"] = {
1261523,
},
["Collect Skyhorn Banner"] = {
1261524,
},
["Light's Judicator"] = {
1261525,
},
["[DNT] Race Completed"] = {
1261526,
},
["Collect \"Unity of Thorns\" Tapestry"] = {
1261527,
},
["Collect Maelstrom Lava Lamp"] = {
1261528,
},
["Collect Pyrewood Glass Bottle"] = {
1261529,
},
["Living Artillery"] = {
1261530,
1261532,
1261535,
1261536,
},
["Collect Baradin Bay Fishing Rack"] = {
1261533,
},
["Phase- Never (DNT)"] = {
1261534,
},
["Collect Smoke Lamp"] = {
1261537,
},
["Collect Standing Smoke Lamp"] = {
1261538,
},
["Collect Stoppered Gilnean Barrel"] = {
1261539,
},
["Orebreaker"] = {
1261540,
1261546,
1261680,
1261966,
1275695,
1277170,
1278276,
},
["Collect Ornate Sin'dorei Sconce"] = {
1261542,
},
["Collect Sin'dorei Crafter's Forge"] = {
1261544,
},
["Collect Silvermoon Spire Fountain"] = {
1261545,
},
["Collect Bejeweled Silvermoon Chandelier"] = {
1261547,
},
["Collect Gilded Sunfury Chair"] = {
1261548,
},
["Brill Coffin Lid"] = {
1261549,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Sack02.m2"] = {
1261550,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_SmallTent03.m2"] = {
1261551,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Sack01.m2"] = {
1261552,
},
["Sacred Death"] = {
1261555,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_Furniture_Canvas03.m2"] = {
1261557,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_Furniture_Canvas02.m2"] = {
1261561,
},
["Moira's Light"] = {
1261563,
},
["Ascendant Eclipses"] = {
1261564,
1261565,
1261566,
},
["Brill Coffin"] = {
1261572,
},
["[DNT] Teleport - Creature VFX"] = {
1261574,
},
["Hexed Vilefeather Eagle"] = {
1261576,
},
["Convo Start (DNT)"] = {
1261578,
},
["Ravenous Shredclaw"] = {
1261579,
},
["Insatiable Shredclaw"] = {
1261583,
},
["Prowling Shredclaw"] = {
1261584,
},
["Frenzied Shredclaw"] = {
1261585,
},
["Kharanos Bookcase"] = {
1261587,
},
["Fast-Ending Breath"] = {
1261589,
},
["Vicious Snaplizard"] = {
1261629,
1261648,
},
["Wooden Ironforge Table"] = {
1261644,
},
["[DNT] Bubble Cosmetic"] = {
1261649,
},
["Shade-Shorn"] = {
1261655,
},
["Ironforge Chandelier"] = {
1261659,
},
["Queue for Ritual Site: Speaker's Rest"] = {
1261662,
},
["Summon Wind Serpent"] = {
1261666,
},
["Blackrock Lamppost"] = {
1261667,
},
["Bronze Wilderling"] = {
1261668,
},
["Exit Ritual Site"] = {
1261669,
1265465,
1272259,
1290794,
},
["Bronze Aquilon"] = {
1261671,
},
["Loch Modan Bearskin Rug"] = {
1261672,
},
["12.0 Delves - Hex Trolls - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
1261675,
},
["Lil' Coalee"] = {
1261676,
},
["Bronze Corpsefly"] = {
1261677,
},
["[DNT] Lasher Spawn Buff Lockout"] = {
1261678,
},
["Bronze Gravewing"] = {
1261681,
},
["Tithe"] = {
1261682,
1333146,
1333161,
1333164,
1333172,
},
["[DNT] Infinite Knowledge"] = {
1261683,
1270148,
},
["[DNT] Interact - Witherbark Boat"] = {
1261685,
},
["[DNT] Teleport Sickness Error Message"] = {
1261686,
},
["Lil' Ashlee"] = {
1261687,
},
["Elder Rise Rug"] = {
1261688,
},
["Overflowing Sludge"] = {
1261690,
1261705,
1261706,
1261708,
},
["Unspooling"] = {
1261693,
},
["[DNT] Maintain Summon Rope Drop"] = {
1261694,
},
["Dwarven District Banner"] = {
1261695,
},
["Ghastly Crash"] = {
1261704,
},
["[DNT] Boat Vheicle - Spawn Visual"] = {
1261709,
},
["[DNT] Arcane Rope"] = {
1261711,
},
["[DNT] Tossing"] = {
1261712,
},
["[DNT] Summon Rope Drop"] = {
1261716,
},
["[DNT] Boat Vehicle - Movement"] = {
1261717,
1261786,
},
["Silvermoon Court Renown"] = {
1261718,
},
["Add to Anvil"] = {
1261721,
1266380,
1266399,
1266412,
},
["Ping Leona - Ravenor defeated"] = {
1261722,
},
["[DNT] Take Shortcut pt 1"] = {
1261725,
},
["[DNT] Take Shortcut pt 2"] = {
1261728,
},
["Ensemble: Scorching Conqueror"] = {
1261729,
},
["[DNT] Ring Area Trigger"] = {
1261730,
},
["Bone"] = {
1261760,
},
["[DNT] Take Shortcut pt 3"] = {
1261761,
},
["Holy Impact"] = {
1262083,
1289366,
},
["Collect \"That Thing What You've Always Needed\" Advertisement"] = {
1261767,
},
["Collect Suramar Stepping Stone Set"] = {
1261768,
},
["Bubble Blitz"] = {
1261771,
},
["Saronite Sludge"] = {
1261777,
1261799,
},
["Necro Teleport"] = {
1261779,
1261783,
1261788,
1261790,
1280089,
1280124,
1280128,
1299579,
1299590,
1299591,
},
["<DNT> - Obelisk Destroyed Visual"] = {
1261789,
},
["Porcelain Blade Tip"] = {
1261796,
1261803,
1261807,
1261822,
1261823,
1261824,
1261826,
1261827,
1261828,
},
["Start Zul'Aman"] = {
1261798,
},
["[DNT] Event Boundary - Cancel All"] = {
1261801,
1284942,
},
["Height Advantage"] = {
1261802,
},
["Near Delve [DNT]"] = {
1261805,
},
["Siphoning Chill"] = {
1261806,
1261808,
},
["[DNT] Void Orb - Ground Effect - Spawning  (JTL)"] = {
1261814,
},
["Ghost Gun"] = {
1261815,
1263765,
1263846,
},
["[DNT] Death of Hakkar Convo Trigger - Conversation"] = {
1261819,
},
["[DNT] Death of Hakkar Convo Trigger"] = {
1261820,
},
["Unraveled Nullcore"] = {
1261831,
},
["Corrupted Nullcore"] = {
1261832,
},
["Serration"] = {
1261833,
},
["OnLunkerr Handler (Harpooned!) [DNT]"] = {
1261835,
},
["Fanatical Nullcore"] = {
1261837,
},
["Hungering Nullcore"] = {
1261838,
},
["Riftbloom"] = {
1261839,
},
["Start Harandar"] = {
1261841,
},
["Start Voidstorm"] = {
1261842,
},
["Cryostomp"] = {
1261847,
},
["Collect Small Gilnean Windmill"] = {
1261850,
},
["Collect Elegant Padded Chaise"] = {
1261851,
},
["Collect Open Elegant Elven Barrel"] = {
1261852,
},
["Collect Elegant Curved Table"] = {
1261853,
},
["[DNT] End Convo Trigger - Conversation"] = {
1261855,
},
["[DNT] Q05 End Convo Trigger"] = {
1261856,
},
["Collect Snowfall Tribe Scare-Totem"] = {
1261857,
},
["Collect Gilnean Green Potion"] = {
1261858,
},
["Collect Gilnean Postbox"] = {
1261859,
},
["Collect Gilnean Map"] = {
1261860,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Cauldron01.m2"] = {
1261861,
},
["Conjure Refreshment - COSMETIC ONLY [DNT]"] = {
1261862,
},
["Farstrider's Hawkeye"] = {
1261866,
1262336,
1262337,
1262338,
1262339,
1262341,
1262344,
},
["Three in a Row"] = {
1261869,
},
["Nerubian Alchemist's Retort"] = {
1261878,
},
["Activate Defense"] = {
1261879,
1261880,
1261881,
},
["Dragon's Elixir Bottle"] = {
1261882,
},
["Stabilizing Singularity"] = {
1261883,
1262599,
},
["[DNT] Stabilize Singularity"] = {
1261884,
1261886,
1261887,
1262608,
},
["Verdant Valdrakken Vase"] = {
1261885,
},
["12.0 Delves - TwilightsBlade02 - V03 - Entangler Summon: Spawn Spell (Hufton)"] = {
1261889,
},
["[DNT] Stabilize Singularity - Cancel All"] = {
1261890,
},
["[DNT] Stabilize Singularity - Cancel All + Teleport"] = {
1261891,
},
["Valdrakken Hanging Cauldron"] = {
1261892,
},
["Smuggler's Lynxeye"] = {
1261893,
1262294,
1262295,
1262297,
1262298,
1262299,
1262300,
},
["Laced Zoomshots"] = {
1261895,
1262056,
1262057,
1262108,
1262109,
1262110,
1262111,
},
["Wingrest Signal Brazier"] = {
1261896,
},
["[DNT] Maella Attack"] = {
1261897,
},
["Haunted Weapons"] = {
1261898,
1261917,
1261928,
1261956,
1261957,
1261959,
1261963,
1278258,
},
["Artifact Assistance"] = {
1261900,
},
["Voidstorm Pockets"] = {
1261902,
},
["[DNT] Flight Ring Visual Only"] = {
1261904,
1264112,
},
["Devouring Voidblade"] = {
1261906,
1261908,
1261932,
1261934,
1262004,
1262007,
1262168,
1262169,
1262198,
1262395,
},
["Electrified Haze"] = {
1261909,
},
["Start Mixing Ingredients"] = {
1261910,
},
["[DNT] Ethereal Gate Attachment (inactive)"] = {
1261912,
},
["Weighted Boomshots"] = {
1261913,
1262120,
1262121,
1262123,
1262140,
1262141,
1262142,
1262146,
1262147,
},
["Cryoshards"] = {
1261915,
1261916,
1261921,
},
["Five Flights' Grimoire"] = {
1261919,
},
["Entering Untethered Space"] = {
1261920,
},
["[DNT] Stabilizing Singularity"] = {
1261922,
1261925,
1262601,
},
["Kaiju Egg Visual"] = {
1261924,
},
["[DNT] Ethereal Gate Attachment (active)"] = {
1261926,
},
["[DNT] Player Clone Mod Phase"] = {
1261927,
},
["Draconic Scribe's Basin"] = {
1261933,
},
["Kaiju Egg"] = {
1261935,
},
["Tapestry of the Five Flights"] = {
1261940,
},
["[DNT] Kill Credit - Item Proxy"] = {
1261942,
},
["Diverting Power"] = {
1261944,
},
["B0P, Curator of Booms"] = {
1261945,
1261968,
1262512,
},
["Calling Bolt"] = {
1261948,
1262702,
},
["Collect Skyhorn Arrow Kite"] = {
1261949,
},
["Collect Hanging Arrow Kite"] = {
1261950,
},
["Collect Skyhorn Eagle Kite"] = {
1261951,
},
["Collect Bloodtotem Banner"] = {
1261952,
},
["Collect Camp Narache Rug"] = {
1261953,
},
["Veil-Secured Animacone"] = {
1261958,
},
["[DNT] Teleport Reset Treasure"] = {
1261960,
},
["Gust of Speed"] = {
1261961,
},
["[DNT] Speed Buff Cosmetic"] = {
1261962,
},
["[DNT] Cosmetic Anguish Beam"] = {
1261965,
},
["[DNT] Ping Vehicle - Stun"] = {
1261967,
},
["12.0 Delves - Hex Trolls - NPCs Interact - Ad on Aura - Attack and Knockdown (Hufton)"] = {
1261969,
},
["Crushing Rift"] = {
1261970,
1261973,
1261986,
1261987,
},
["M0LL1, Atomic Anomaly"] = {
1261971,
},
["Sintallow Candles"] = {
1261972,
},
["Fishfelled"] = {
1261974,
},
["[DNT] Phase Dive Bunny Area Trigger"] = {
1261975,
},
["[DNT] WQ 12 - Completion"] = {
1261977,
},
["[DNT] Snowroller Table Visual"] = {
1261978,
},
["Lightcalled Hearthstone"] = {
1261979,
},
["Bejeweled Venthyr Chalice"] = {
1261980,
},
["Aspirant's Meditation Pool"] = {
1261982,
},
["Shadow of Nathreza"] = {
1261984,
1261990,
1261992,
1262710,
},
["[DNT][No visual]Bubble pull bubble"] = {
1261989,
},
["Throw Blood Petal"] = {
1261991,
},
["Venthyr Anima Bottle"] = {
1261998,
},
["[DNT] Teleport to Nagrand"] = {
1261999,
},
["[DNT] Phase Wading on Remove"] = {
1262000,
},
["[dnt] Arcane Channeling / Precast"] = {
1262003,
},
["Boralus Bottle Lamp"] = {
1262005,
},
["[DNT]Bubble pull bubble"] = {
1262006,
},
["[DNT] Fear - Periodic"] = {
1262009,
},
["Orcish Felblood Cauldron"] = {
1262011,
},
["[DNT] Cheerbringer Table Visual"] = {
1262012,
},
["Fuel on the Fire"] = {
1262017,
1262035,
1262040,
1262159,
},
["Cell Chosen 001"] = {
1262018,
},
["Colossal Strikes"] = {
1262020,
1262053,
1262059,
1262195,
1262197,
1262199,
},
["[DNT] Anguish Nova"] = {
1262021,
},
["Glacial Overload"] = {
1262022,
1262029,
1262043,
1262098,
1275679,
1275687,
1275801,
1275809,
1275816,
1283835,
},
["[DNT] Ping End Leona"] = {
1262027,
},
["Wrath of Nathreza"] = {
1262028,
1278047,
},
["[DNT] Knock Backwards (movement force)"] = {
1262030,
},
["Toast [DNT]"] = {
1262032,
},
["(DNT) Send Event"] = {
1262037,
1263666,
},
["Blaster Delivery!"] = {
1262038,
},
["[DNT] Blaster Power Up"] = {
1262047,
},
["X-Treme Winter Blaster"] = {
1262048,
},
["[DNT][No visual]Murloc cancel all aura"] = {
1262052,
},
["Eclipsed"] = {
1262055,
},
["Generic Run around and despawn Spell[DNT]"] = {
1262058,
},
["[DNT] Blaster Table Visual"] = {
1262061,
},
["Channel: Arcane Lightning to Target [DNT]"] = {
1262065,
},
["Ketan"] = {
1262066,
1262068,
},
["[DNT] Trap Pickup: Smoke"] = {
1262067,
},
["Flux Collapse"] = {
1262074,
1262084,
1262088,
1262089,
1264026,
1264029,
1264037,
1264040,
1264048,
1264134,
},
["Coalescing Malediction"] = {
1262075,
1262351,
},
["Holy Bounding Hand Grenade"] = {
1262076,
1262077,
1262078,
1262079,
1262080,
1262081,
1262082,
1262396,
1262397,
1262398,
1262400,
1262401,
1262402,
1292874,
},
["Summon Desperate Soul"] = {
1262094,
},
["Cursed Growth"] = {
1262096,
},
["[DNT] Trap Pickup: Void"] = {
1262099,
},
["[DNT] Trap Pickup: Sand"] = {
1262100,
},
["[DNT] Trap Pickup: Song Bird"] = {
1262101,
},
["Prop Hunt Trap Pickup: Smoke & Mirrors"] = {
1262102,
},
["Prop Hunt Trap Pickup: Void Sphere"] = {
1262103,
},
["Add Blood Petals to Mixture"] = {
1262104,
},
["Prop Hunt Trap Pickup: Sand Distortion"] = {
1262106,
},
["Prop Hunt Trap Pickup: Song Bird"] = {
1262107,
},
["Time Lost Edict"] = {
1262112,
1262220,
1262380,
1262381,
1262382,
1262383,
1262385,
1262386,
},
["Void Bombs"] = {
1262115,
1262116,
1262118,
},
["Mixing Ingredients"] = {
1262117,
1262219,
1262225,
},
["Fill Pouch with Sand"] = {
1262119,
},
["Collect Dalaran Kafa Press"] = {
1262122,
},
["Throw Liver"] = {
1262127,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging01_Off.m2"] = {
1262131,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging02_Off.m2"] = {
1262132,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_ChaiseLounge01.m2"] = {
1262133,
},
["[DNT] Drop Icy Patch"] = {
1262134,
},
["Collect Scaled Twilight Mosaic"] = {
1262136,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Urn04.m2"] = {
1262137,
},
["Evaluate Conditions [DNT]"] = {
1262138,
},
["Dark Constellation"] = {
1262148,
1266344,
1266353,
1266388,
1266584,
1266586,
1266587,
1271586,
1271777,
1271789,
1271790,
1271794,
1271795,
1276040,
1276041,
1289691,
1289692,
1289693,
1289694,
1289697,
1289698,
1289699,
},
["Zandalari Bottle Shipment"] = {
1262151,
},
["Starry Scrying Pool"] = {
1262152,
},
["Arcan'dor Cutting Fountain"] = {
1262154,
},
["[DNT] Ping Vehicle - Speed"] = {
1262155,
},
["[DNT] Stun - Spawn Visual"] = {
1262158,
},
["Awaken the Fallen"] = {
1262162,
1262165,
1262171,
1262177,
},
["[DNT] Ping Shark - Stun"] = {
1262174,
},
["[DNT] SendEvent: Q02ab Accepted"] = {
1262175,
},
["[DNT] Ping Vehicle - Kill Credit"] = {
1262183,
},
["[DNT] SendEvent: Q03ab Accepted"] = {
1262190,
},
["[dnt] WMO Area Trigger"] = {
1262211,
},
["AttackUnarmed>Dodge [DNT]"] = {
1262213,
},
["[DNT] Mix 2nd Ingredient"] = {
1262221,
},
["[DNT] Mix 3rd  Ingredient"] = {
1262226,
},
["Channeling Void Energies"] = {
1262235,
},
["Invoke Shadow"] = {
1262236,
1262241,
},
["Nightspire Fountain"] = {
1262238,
},
["Lightweight"] = {
1262242,
1262260,
1262634,
},
["Surrender to the Hunt"] = {
1262251,
1262342,
1266158,
},
["Demoralizing Scream"] = {
1262253,
},
["Chosen Trap"] = {
1262254,
},
["Lingering Void Essence"] = {
1262255,
1262258,
},
["Spawn Swarming Bloodling"] = {
1262264,
1268729,
1270420,
},
["[DNT] Hold Crystal in Hand"] = {
1262269,
},
["Highmountain Tanner's Frame"] = {
1262273,
},
["[DNT] Force Demon Creator to Send Event"] = {
1262274,
},
["[DNT] Send Event: Enter Shooting Seat"] = {
1262277,
},
["Overflowing Voidspire"] = {
1262278,
1262279,
1262282,
1262284,
1262387,
1262388,
1262389,
1262392,
1262393,
1262394,
1315484,
1315485,
1315486,
1315487,
},
["[DNT] Override Name: Hungering Voidwalker"] = {
1262280,
},
["[DNT] Air Control - Double Jump Hover"] = {
1262290,
},
["[DNT] Channeler Cosmetic Spell"] = {
1262292,
},
["Maximal Magnitude"] = {
1262301,
},
["Intense Mogu Brazier"] = {
1262302,
},
["Pandaren Table Lamp"] = {
1262306,
},
["Standing Smoke Lamp"] = {
1262308,
},
["[DNT]Despawn Portal"] = {
1262313,
},
["Twilight Fire Canister"] = {
1262318,
},
["Abyssal Tether"] = {
1262320,
},
["Raptor's Fury"] = {
1262323,
},
["Empty the Cellar"] = {
1262329,
1262765,
1262768,
1263438,
},
["[DNT] Artificer Cosmetic Spell"] = {
1262330,
1276602,
},
["Pyrewood Glass Bottle"] = {
1262331,
},
["11.2.5 Remix - Legion - Debug/Internal - Stamina Test - Cheat Add Stamina"] = {
1262333,
},
["Jade Flash"] = {
1262334,
},
["Small Gilnean Windmill"] = {
1262340,
},
["[DNT] Air Control Fall Safety"] = {
1262349,
},
["Smoke Lamp"] = {
1262357,
},
["[DNT] Create Cabbage"] = {
1262366,
},
["\"Unity of Thorns\" Tapestry"] = {
1262370,
},
["Highlight Silence (DNT)"] = {
1262371,
},
["[DNT] Teleport to TB"] = {
1262374,
},
["[DNT] Teleport to the Maw"] = {
1262379,
1322719,
},
["Uproot Cabbage"] = {
1262403,
},
["Bizarre Infection"] = {
1262404,
},
["[DNT] Create Carrot"] = {
1262405,
},
["Unraveling Dream"] = {
1262406,
},
["Lethal Calibration"] = {
1262408,
1262409,
},
["[DNT] Summon Dog"] = {
1262413,
},
["Cancel Bot (DNT)"] = {
1262414,
},
["[DNT] Drustvar Quest Start"] = {
1262417,
},
["Spark of Radiance"] = {
1262418,
1270579,
1283429,
},
["[DNT]  Quest Complete"] = {
1262420,
},
["Gathering Coconut"] = {
1262423,
},
["Cell Chosen By Function"] = {
1262426,
1270285,
},
["Gathering Bananas"] = {
1262430,
},
["Astalor's Disdain"] = {
1262431,
},
["Rooting Through Bananas"] = {
1262432,
1262433,
1262434,
},
["Wildfire Tar"] = {
1262435,
},
["Gathering Pine Apple"] = {
1262440,
},
["Bonding"] = {
1262442,
},
["[DNT] Ping Truffles"] = {
1262443,
},
["Uproot Tower Lettuce"] = {
1262444,
},
["Collect [DNT] [AUTOGEN] ZANGARLAMPPOST01.M2"] = {
1262445,
},
["Collect [DNT] [AUTOGEN] ZANGARMUSHROOM05.M2"] = {
1262446,
},
["Collect [DNT] [AUTOGEN] ZANGARMUSHROOMSHELF01.M2"] = {
1262447,
},
["Collect [DNT] [AUTOGEN] ZANGARMUSHROOMTREE06.M2"] = {
1262448,
},
["Collect [DNT] [AUTOGEN] ZANGARMUSHROOMWATER02.M2"] = {
1262449,
},
["Collect [DNT] [AUTOGEN] ZANGARMUSHROOMWATER03.M2"] = {
1262450,
},
["Collect [DNT] [AUTOGEN] ZANGARTREEBLUE03.M2"] = {
1262451,
},
["Collect [DNT] [AUTOGEN] ZANGARTREEGREEN03.M2"] = {
1262452,
},
["Collect [DNT] [AUTOGEN] ZANGARTREEPURPLE03.M2"] = {
1262453,
},
["Collect [DNT] [AUTOGEN] ZANGARTREEWITHERED01.M2"] = {
1262454,
},
["Collect [DNT] [AUTOGEN] ZANGARTREEWITHERED02.M2"] = {
1262455,
},
["[DNT] Create Lettuce"] = {
1262456,
},
["Collect [DNT] [AUTOGEN] EBONBLADE_BANNER01.M2"] = {
1262457,
},
["Collect [DNT] [AUTOGEN] G_SporeMushroom.m2"] = {
1262458,
},
["Collect [DNT] [AUTOGEN] SPORELIGHT01.M2"] = {
1262459,
},
["Collect [DNT] [AUTOGEN] SPORELIGHTYELLOW01.M2"] = {
1262460,
},
["[DNT] Truffle Mound"] = {
1262461,
},
["Ping Dirt [DNT]"] = {
1262466,
},
["[DNT] Ping Arfus"] = {
1262473,
},
["Collect Dalaran Kafa Table"] = {
1262474,
},
["Collect [DNT] [AUTOGEN] 8DU_Mechagon_ControlConsole01.m2"] = {
1262477,
},
["Collect [DNT] [AUTOGEN] 8DU_Mechagon_MachinePart05.m2"] = {
1262478,
},
["Collect [DNT] [AUTOGEN] 8DU_Mechagon_MachinePart07.m2"] = {
1262479,
},
["Collect [DNT] [AUTOGEN] 8DU_MECHAGON_LANTERN.m2"] = {
1262480,
},
["Collect [DNT] [AUTOGEN] 8DU_Mechagon_LargeMachine01_BLANK.m2"] = {
1262481,
},
["Collect Gnomeregan Recyli-Kiln"] = {
1262482,
},
["Collect [DNT] [AUTOGEN] 8DU_Mechagon_ChargingStation02.m2"] = {
1262483,
},
["Collect [DNT] [AUTOGEN] 8DU_Mechagon_JunkyardDoor01.m2"] = {
1262484,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging03_Off.m2"] = {
1262495,
},
["Chains of Subjugation"] = {
1262509,
1262537,
1262541,
1262704,
1277343,
1277345,
},
["Horrifying Blast"] = {
1262525,
},
["Abyssal Enhancement"] = {
1262526,
1262527,
},
["[DNT]Transform"] = {
1262531,
},
["[DNT]Aura"] = {
1262538,
},
["[DNT]Jump Charge"] = {
1262539,
1262540,
},
["[DNT] Ping Spar Targets - AICast"] = {
1262543,
},
["[DNT] Stable Area Visual"] = {
1262544,
},
["[DNT] Highlight Enemy"] = {
1262545,
},
["[DNT] Highlight Enemy - Player Aura"] = {
1262546,
},
["Carrying Bomb Spore"] = {
1262560,
},
["Connection Strength"] = {
1262562,
},
["Blade's Gift"] = {
1262565,
},
["Storm Arc"] = {
1262569,
1262580,
1262586,
1262600,
1262614,
},
["12.0 Delves - Twilights Blade - NPCs Interact - Ad on Aura: CustomSpell04 + Cower (Hufton)"] = {
1262570,
},
["Ensemble: Sorcerer's Midnight Garb"] = {
1262572,
},
["Ashen Benediction"] = {
1262573,
1267140,
},
["Ensemble: Sorcerer's Azure Garb"] = {
1262576,
},
["AI Brain - Generic - NPCs Interact - Ad on Aura: Talk and Talk (Hufton)"] = {
1262578,
},
["Scourgelord's Brand"] = {
1262582,
1262596,
},
["Cell Chosen 002"] = {
1262583,
},
["Ensemble: Sorcerer's Sepia Garb"] = {
1262584,
},
["Ensemble: Sorcerer's Grassy Garb"] = {
1262585,
},
["Cancel Highlights (DNT)"] = {
1262587,
},
["Attack1H>Dodge [DNT]"] = {
1262589,
},
["Sparring Aura: 1H>Wound/1H>Dodge (Faster)"] = {
1262590,
},
["Ensemble: Sorcerer's Cloudy Garb"] = {
1262591,
},
["Ensemble: Sorcerer's Deep Garb"] = {
1262592,
},
["Cell Summon"] = {
1262597,
1270284,
},
["Grave Dig"] = {
1262598,
1263400,
1276644,
1276645,
1276646,
1276647,
},
["Library [DNT]"] = {
1262606,
},
["[DNT] Untethered Visual"] = {
1262609,
},
["Weapons of the Wall"] = {
1262610,
},
["Shado Over the Battlefield"] = {
1262612,
},
["Ensemble: Sorcerer's Camo Garb"] = {
1262613,
},
["Ensemble: Sorcerer's Brick Garb"] = {
1262615,
},
["Highlight Disrupt  (DNT)"] = {
1262620,
},
["Highlight Wind Shear (DNT)"] = {
1262621,
},
["Highlight Mind Freeze (DNT)"] = {
1262622,
},
["Nullbeam"] = {
1262623,
1262651,
1262656,
1262676,
1262688,
1262999,
1263057,
1283856,
},
["Bone Infusion"] = {
1262625,
1276648,
},
["Pootatoad"] = {
1262626,
},
["Egg Sack Splat"] = {
1262627,
},
["Awakening Spirit"] = {
1262628,
1263631,
},
["Arcane Spill"] = {
1262630,
1264042,
},
["[DNT] Untethered Tether Spawn Visual"] = {
1262631,
},
["Frangible Field"] = {
1262632,
1270246,
},
["Ensemble: Sorcerer's Lively Garb"] = {
1262639,
},
["Ensemble: Sorcerer's Faded Garb"] = {
1262640,
},
["Ensemble: Sorcerer's Carrot Garb"] = {
1262641,
},
["Ensemble: Sorcerer's Rosy Garb"] = {
1262642,
},
["Ensemble: Sorcerer's Plum Raiment"] = {
1262644,
},
["Shallow Graves"] = {
1262646,
1262726,
1263115,
1276640,
},
["Extinguish Souls"] = {
1262648,
1262652,
1262663,
1262665,
},
["[DNT] Phase Visuals"] = {
1262657,
},
["Big Ol' Bite"] = {
1262658,
},
["Quelling Slam"] = {
1262660,
1262661,
},
["Void Rift RP Text"] = {
1262666,
},
["Yu'lon's Avatar"] = {
1262667,
},
["[DNT] Check Auras for Kill Credit"] = {
1262671,
1320865,
},
["Flowing Wisdom"] = {
1262672,
1262682,
},
["[DNT] Set Housing Return Location"] = {
1262673,
},
["Ensemble: Hara'ti Rootdancer's Garb"] = {
1262677,
},
["Ensemble: Hara'ti Rootwarden's Wear"] = {
1262685,
},
["Ethereal Prisoners Target Arrow [DNT]"] = {
1262686,
},
["12.0 Delves - Fungarians03 - V01 - Spell Visual: Dizzy (Hufton)"] = {
1262687,
},
["Ensemble: Hara'ti Scout's Outfit"] = {
1262689,
},
["Highlight Counterspell (DNT)"] = {
1262690,
},
["Highlight Kick (DNT)"] = {
1262691,
},
["Highlight Counter Shot (DNT)"] = {
1262692,
},
["Ensemble: Hara'ti Guardian's Armor"] = {
1262693,
},
["Highlight Muzzle (DNT)"] = {
1262696,
},
["Highlight Solar Beam (DNT)"] = {
1262698,
},
["Highlight Skull Bash (DNT)"] = {
1262700,
},
["Lightbloom Salvo"] = {
1262705,
1262709,
1262715,
1262716,
1262718,
},
["Highlight Spear Hand Strike (DNT)"] = {
1262706,
},
["Highlight Quell (DNT)"] = {
1262708,
},
["Highlight Pummel  (DNT)"] = {
1262712,
},
["Cursed Totem"] = {
1262721,
},
["Ensemble: Sorcerer's Crimson Raiment"] = {
1262725,
},
["[DNT] Domanaar Void Orb Channel"] = {
1262727,
},
["Ensemble: Sorcerer's Violet Raiment"] = {
1262728,
},
["Ensemble: Sorcerer's Aquatic Raiment"] = {
1262729,
},
["Ensemble: Sorcerer's Snowy Raiment"] = {
1262730,
},
["Feed - Override"] = {
1262731,
},
["Ensemble: Sorcerer's Sunny Raiment"] = {
1262732,
},
["Erupting Light Echo"] = {
1262736,
},
["Erupting Void Echo"] = {
1262737,
},
["Arathi Highlands Warlock Check (DNT)"] = {
1262741,
},
["Rime Blast"] = {
1262742,
1262745,
1262750,
1262772,
1262842,
1263119,
1276191,
1276239,
1276511,
},
["Rampagin'"] = {
1262743,
1262744,
},
["Complete Warlock Step (DNT)"] = {
1262748,
},
["Template - Trinket - Stat Effect"] = {
1262752,
},
["Stampede of the Ancients"] = {
1262756,
},
["Hider Burden"] = {
1262759,
1262771,
1263134,
},
["Keg Volley"] = {
1262764,
},
["Hider Burden - Attracting Attention"] = {
1262767,
1263135,
},
["Highlight Rebuke (DNT)"] = {
1262770,
},
["[DNT] Soothing Mist Held Item Test"] = {
1262780,
},
["Mark of the Mages' Eye"] = {
1262824,
},
["Stampwhistle's Postal Portal"] = {
1262825,
},
["[DNT] Defense Position Base"] = {
1262826,
},
["Aldor Stellar Console"] = {
1262828,
},
["Apothecary's Worktable"] = {
1262829,
},
["[DNT] Steward Tees Up Teleport"] = {
1262831,
},
["Emerald Hatchling"] = {
1262832,
},
["[DNT] Teleport Removal Aura - Cover"] = {
1262833,
},
["Chloro Form"] = {
1262834,
1262835,
1262838,
},
["Gilded Coil Spire"] = {
1262837,
},
["[DNT] Inquisitive Bee - Self Spawn"] = {
1262839,
},
["Galactic Gladiator's Goredrake"] = {
1262840,
},
["[DNT] Teleport Removal Aura - For Realz"] = {
1262841,
},
["Duality"] = {
1262843,
},
["Molten Chill"] = {
1262844,
},
["Spirit Thrash"] = {
1262846,
1262848,
1262854,
1262858,
1262903,
1262913,
1262924,
1262927,
1263142,
1263143,
1263144,
1263145,
1263146,
1263147,
1269144,
},
["Shoo!!"] = {
1262849,
},
["Azure Thunder Coil Pillar"] = {
1262850,
},
["AI Brain - Generic - NPCs Interact - Ad on Aura: Sparring (Hufton)"] = {
1262851,
},
["FX - Helpers - VoidSpire - 01 - Pool - Aura - EZ"] = {
1262852,
},
["Virulent Ink"] = {
1262855,
},
["Potent Healing Potion"] = {
1262857,
},
["[DNT] Talking Head: Scenario C1 S2"] = {
1262864,
},
["Collect Nazjatar Framing Post"] = {
1262867,
},
["Collect Spirit Anemones"] = {
1262868,
},
["Collect Elegant Silvermoon Dessert Tray"] = {
1262869,
},
["Collect Eversong Party Platter"] = {
1262870,
},
["Collect Empty Lorewalker's Bookcase"] = {
1262871,
},
["Collect Orgrimmar Bathtub"] = {
1262872,
},
["Carrion Essence"] = {
1262873,
},
["Geargrinder Mk. 11"] = {
1262886,
},
["Spore Beam"] = {
1262892,
},
["Stand Here Area Trigger Properties Visual [DNT]"] = {
1262893,
},
["Rehabilitate Grumpy"] = {
1262898,
},
["Sunforged Leatherworker's Knife"] = {
1262899,
},
["Rehabilitate F'liks"] = {
1262904,
},
["Sunforged Skinning Knife"] = {
1262905,
},
["Rehabilitate T'omm"] = {
1262906,
},
["Rehabilitate N'ala"] = {
1262907,
},
["Permanent Feign Death (Lightbloom, Dragonhawk) - COSMETIC AURA ONLY"] = {
1262909,
},
["Ensemble: Corrupted Regalia of the Crusader"] = {
1262915,
},
["Permanent Feign Death (Lightbloom, Lynx) - COSMETIC AURA ONLY"] = {
1262917,
},
["[Do not use][DNT][UX ONLY]Bubble of Reclamation"] = {
1262918,
},
["Sunforged Pickaxe"] = {
1262919,
},
["[Do not use][DNT][UX ONLY]Tidepiercer's Rush"] = {
1262921,
},
["[DNT] Domanaar Tower - Shield Effects + Collision"] = {
1262922,
},
["Do, Child of Fi'lo"] = {
1262925,
},
["<DNT> 12.0.5 Sites - Generic - Corrupted Creature Spawn"] = {
1262931,
},
["Disable Initial Beckon [DNT]"] = {
1262932,
1275546,
},
["Enable Initial Beckon [DNT]"] = {
1262933,
1275545,
},
["[dnt] shadow power no stance"] = {
1262936,
},
["Charging  Power"] = {
1262940,
},
["Collect Outland Mag'har Banner"] = {
1262944,
},
["Collect Arakkoa Decoy Scarecrow"] = {
1262945,
},
["Collect Talon King's Totem"] = {
1262946,
},
["Collect Draenei Holo-Projector Pedestal"] = {
1262947,
},
["Collect Tempest Keep Cryo-Pod"] = {
1262948,
},
["Collect Draenei Weaver's Loom"] = {
1262949,
},
["Collect Draenei Transmitter"] = {
1262950,
},
["Collect Crystal Signpost"] = {
1262951,
},
["Collect Gilded Draenei Round Table"] = {
1262952,
},
["Collect Aldor Bookcase"] = {
1262953,
},
["Collect Shattrath Sconce"] = {
1262954,
},
["Collect Shattrath Lamppost"] = {
1262955,
},
["Collect Grand Drape of the Exiles"] = {
1262956,
},
["Collect Silver Dalaran Bench"] = {
1262957,
},
["Collect Dalaran Post"] = {
1262958,
},
["Encounter Respawn"] = {
1262959,
},
["Collect Wolvar Postbag"] = {
1262960,
},
["Collect Gilded Dalaran Banner"] = {
1262963,
},
["Collect Dalaran Scholar's Bookcase"] = {
1262964,
},
["Collect Kirin Tor Sun Chandelier"] = {
1262965,
},
["Collect Kirin Tor Crate"] = {
1262966,
},
["Collect Dalaran Street Sign"] = {
1262968,
},
["Collect Kirin Tor Glass Table"] = {
1262969,
},
["Collect San'layn Blood Orb"] = {
1262970,
},
["Collect Icecrown Plague Canister"] = {
1262971,
},
["Collect Pandaren Alchemist's Kit"] = {
1262976,
},
["Collect Halaa Bench"] = {
1262977,
},
["Collect Reconstructed Mogu Lightning Drill"] = {
1262979,
},
["War Loa"] = {
1262986,
},
["Collect Driftwood Barrel"] = {
1262991,
},
["Collect Murloc Driftwood Hut"] = {
1262992,
},
["Collect Driftwood Junk Pile"] = {
1262993,
},
["Collect Shellscale Standard"] = {
1262994,
},
["Collect Murloc's Wind Chimes"] = {
1262995,
},
["Festering Pulse"] = {
1262997,
1263000,
},
["Rune of Unleashed Fire"] = {
1263002,
1279599,
1286970,
},
["Collect Dalaran Display Shelves"] = {
1263006,
},
["Collect Failed Failure Detection Pylon"] = {
1263007,
},
["Collect Dalaran Auto-Hammer"] = {
1263008,
},
["Collect Suramar Jeweler's Assortment"] = {
1263009,
},
["Collect Naga's Scale Bag"] = {
1263010,
},
["Collect Azshara's Eternal Prize"] = {
1263011,
},
["Collect Azsharan Brazier"] = {
1263012,
},
["Collect Aspiring Soul's Chair"] = {
1263013,
},
["Collect Ardenweald Lamppost"] = {
1263014,
},
["Collect Maldraxxian Crate"] = {
1263015,
},
["Collect Tome of Maldraxxian Rituals"] = {
1263016,
},
["Collect Kyrian Anima Barrel"] = {
1263017,
},
["Collect Hollow Night Fae Shrine"] = {
1263018,
},
["Collect Broker's Hex Table"] = {
1263019,
},
["Collect Ardenweald Hanging Baskets"] = {
1263020,
},
["Collect Large Revendreth Storage Crate"] = {
1263021,
},
["Collect Margrave's Stitched Leather Rug"] = {
1263022,
},
["Collect Cartel Ta Bookcase"] = {
1263025,
},
["Move Quickly"] = {
1263027,
},
["Dummy - Active [DNT]"] = {
1263028,
1263967,
},
["Collect Cartel Xy Capture Crate"] = {
1263029,
},
["Ensemble: Twilight Regalia of the Crusader"] = {
1263030,
},
["Collect Titanic Tyrhold Fountain"] = {
1263035,
},
["Collect Kobold Digger's Chair"] = {
1263037,
},
["Collect Kobold Candle Trio"] = {
1263038,
},
["Collect Kobold Wagon"] = {
1263039,
},
["Collect Candle-Festooned Wooden Awning"] = {
1263040,
},
["Collect Waxmaster's Candle Rack"] = {
1263042,
},
["Ensemble: Vengeful Regalia of the Crusader"] = {
1263043,
},
["[DNT] Prop: IsFood"] = {
1263069,
},
["[DNT] Event Boundary - Safe"] = {
1263075,
},
["Uprooted Lasher"] = {
1263077,
1263087,
},
["Irritated Grimlynx"] = {
1263081,
},
["Toggle Find Lumber"] = {
1263084,
},
["Collect Thunder Bluff Totem"] = {
1263085,
},
["Collect Carved Idol of Halazzi, Loa of the Hunt"] = {
1263088,
},
["Cancel Vanish and Reapper (With Sound)"] = {
1263091,
},
["Fungal Calling"] = {
1263092,
1263094,
1263108,
},
["[DNT] Void Orb - Ground Effect - FX (JTL)"] = {
1263097,
},
["Lightbloom Lashing"] = {
1263101,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy04.m2"] = {
1263103,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy05.m2"] = {
1263105,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_Banner03.m2"] = {
1263106,
},
["Collect Lush Garden Gnome-Like Statue"] = {
1263112,
},
["[DNT] Clear Quest Test"] = {
1263116,
},
["Random Conversation (DNT)"] = {
1263117,
},
["Spread Truth"] = {
1263118,
},
["Tagged!"] = {
1263120,
1287727,
},
["Sappy Demise"] = {
1263121,
},
["Collect Kirin Tor Skyline Banner"] = {
1263122,
},
["Collect Hanging Felsteel Cage"] = {
1263123,
},
["Collect Sparse Razorwind Fisher's Rack"] = {
1263124,
},
["Collect Gilnean Washing Line"] = {
1263125,
},
["Collect Pandaren Fishing Net"] = {
1263126,
},
["Collect Beloved Elekk Plushie"] = {
1263127,
},
["Collect Flying Skyhorn Eagle Kite"] = {
1263128,
},
["Collect K'areshi Warp Platform"] = {
1263132,
},
["Collect Razorwind Fisher's Rack"] = {
1263133,
},
["[DNT] Inquisitive Fly Swarm - Self Spawn"] = {
1263139,
},
["Ensemble: Pious Regalia of the Crusader"] = {
1263140,
},
["Collect Naakroan Brazier"] = {
1263150,
},
["Collect Shadowguard Collection Pylon"] = {
1263151,
},
["Collect K'areshi Protectorate Portal"] = {
1263152,
},
["Collect Shadowguard Energy Siphon"] = {
1263153,
},
["[DNT] Void Bait Blocker Aura"] = {
1263233,
},
["Titanic Tyrhold Fountain"] = {
1263237,
},
["Ardenweald Lamppost"] = {
1263238,
},
["Kyrian Anima Barrel"] = {
1263239,
},
["Cartel Xy Capture Crate"] = {
1263240,
},
["Broker's Hex Table"] = {
1263241,
},
["Pulse of Drums"] = {
1263242,
1263279,
1263283,
1263314,
1263340,
},
["Cartel Ta Bookcase"] = {
1263243,
},
["Heart of the Ox"] = {
1263245,
},
["Ardenweald Hanging Baskets"] = {
1263247,
},
["[DNT] Void Bait Extra Button"] = {
1263248,
},
["Astral Smolder"] = {
1263250,
},
["[DNT] Pinata Candy Despawn"] = {
1263254,
},
["[DNT] Pinata Candy Loot"] = {
1263258,
},
["[DNT] summon candy"] = {
1263259,
1319832,
},
["Vanguard - Devouring Host Name Override"] = {
1263267,
},
["[DNT] summon candy - Periodic"] = {
1263268,
},
["[DNT] Vanguard Cosmetic Phase"] = {
1263270,
},
["Flipping Out"] = {
1263271,
1263275,
1263281,
},
["Aspiring Soul's Chair"] = {
1263272,
},
["Housing"] = {
1263273,
},
["[DNT] Spore Stalker Cosmetics"] = {
1263274,
},
["Call for Stormhammer"] = {
1263276,
},
["Large Revendreth Storage Crate"] = {
1263278,
},
["Tome of Maldraxxian Rituals"] = {
1263285,
},
["Ensemble: Wooly Wendigo"] = {
1263286,
},
["Hopeful Inspiration"] = {
1263287,
},
["Hollow Night Fae Shrine"] = {
1263293,
},
["AI Brain - Generic - NPCs Interact - Ad on Aura: Force Choke and Strangle (Hufton)"] = {
1263294,
},
["[DNT] Spawn Check: Population"] = {
1263295,
},
["Crashing Void"] = {
1263297,
1263304,
},
["[DNT] Murloc Wave"] = {
1263301,
},
["[DNT] Decorating - Disable All the Things - Decor Editor"] = {
1263303,
},
["Bolstered Defense"] = {
1263306,
},
["Margrave's Stitched Leather Rug"] = {
1263308,
},
["[DNT]Energy Aura"] = {
1263311,
},
["Maldraxxian Crate"] = {
1263313,
},
["Holding Weapon"] = {
1263315,
},
["[DNT] Decorating - Disable All the Things - Room Editor"] = {
1263316,
},
["The Wind Awoken"] = {
1263318,
},
["Dalaran Auto-Hammer"] = {
1263319,
},
["Failed Failure Detection Pylon"] = {
1263338,
},
["[DNT] Oubliette Cosmetic"] = {
1263341,
},
["Dalaran Display Shelves"] = {
1263344,
},
["Suramar Jeweler's Assortment"] = {
1263351,
},
["AI Brain - Twilights Blade - NPCs Interact - Ad on Aura: ChannelCastOmni and Birth (Hufton)"] = {
1263354,
},
["Impending Execution"] = {
1263357,
},
["Act 1 - Q05 - Portal to K'aresh [DNT]"] = {
1263359,
},
["Beloved Elekk Plushie"] = {
1263360,
},
["[DNT]Add Speed Bump"] = {
1263362,
},
["Ascendant Fires"] = {
1263363,
},
["Act 1 - Q05 - Portal to K'aresh - Cast After Teleport [DNT]"] = {
1263366,
},
["3 Void"] = {
1263367,
},
["2 Void"] = {
1263368,
},
["Skypaw Glimmerfur Prowler"] = {
1263369,
},
["1 Void"] = {
1263370,
},
["0 Void"] = {
1263371,
},
["Hiding Things (DNT)"] = {
1263379,
1282318,
},
["Decorating Mode (DNT)"] = {
1263381,
},
["Ascendant Stars"] = {
1263382,
1263401,
},
["Darkspawn Flayedwing"] = {
1263384,
},
["Crimson Lupine"] = {
1263387,
},
["Cell Chosen 003"] = {
1263391,
},
["Cell Chosen 004"] = {
1263392,
},
["Cell Chosen 005"] = {
1263394,
},
["Cell Chosen 006"] = {
1263395,
},
["Cell Chosen 007"] = {
1263396,
},
["Cell Chosen 008"] = {
1263397,
},
["Cell Chosen 009"] = {
1263398,
},
["Oozing Slam"] = {
1263399,
},
["[DNT] Hold Hammer Aura - Default"] = {
1263404,
},
["[DNT] Hammers On Back Aura - Cosmetic"] = {
1263405,
},
["[DNT] Hold Hammer Aura - Berserker"] = {
1263409,
},
["Zero Gravity"] = {
1263410,
},
["Cosmetic Stabbing [DNT]"] = {
1263411,
},
["[DNT] Hold Hammer Aura - Weak"] = {
1263414,
},
["L'ura"] = {
1263421,
1263426,
1263428,
1263431,
1263433,
1263434,
1275540,
},
["[DNT] Hold Hammer Aura - Cleave"] = {
1263423,
},
["Micro Singularity"] = {
1263427,
},
["[DNT] Equip Random Hammers"] = {
1263429,
},
["[DNT] Teleport to Teleport Return"] = {
1263439,
},
["Smash and Bash"] = {
1263444,
},
["Duskwraith's Infusion"] = {
1263446,
1263447,
},
["Toss Weapon"] = {
1263448,
},
["Gravitational Hook"] = {
1263451,
},
["Collect Simple Bone-Tied Charm"] = {
1263452,
},
["Collect Windmark Tribal Charm"] = {
1263453,
},
["Collect Amani Dreamer's Charm"] = {
1263454,
},
["Collect Barebone Rope Charm"] = {
1263455,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack01.m2"] = {
1263456,
},
["Collect Purified Troll Ring"] = {
1263457,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope01.m2"] = {
1263458,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope02.m2"] = {
1263459,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope03.m2"] = {
1263460,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope04.m2"] = {
1263461,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope05.m2"] = {
1263462,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope06.m2"] = {
1263463,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope07.m2"] = {
1263464,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope08.m2"] = {
1263465,
},
["Collect Burning Amani Pinecone"] = {
1263466,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope02_NoAnim.m2"] = {
1263467,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope03_NoAnim.m2"] = {
1263468,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope04_NoAnim.m2"] = {
1263469,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope05_NoAnim.m2"] = {
1263470,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope08_NoAnim.m2"] = {
1263471,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope09_NoAnim.m2"] = {
1263472,
},
["Hot Footed"] = {
1263476,
1263491,
},
["[DNT] Toss Weapon - Impact on Guards"] = {
1263479,
},
["Collect Beloved Raptor Plushie"] = {
1263485,
},
["Collect Sandfury Diplomat's Banner"] = {
1263486,
},
["Collect Tidesage's Totem"] = {
1263487,
},
["Collect Drust Enchanter's Rod"] = {
1263488,
},
["Collect Kyrian Aspirant's Rolled Cushion"] = {
1263489,
},
["Hot Foot Burning"] = {
1263490,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope09.m2"] = {
1263493,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope07_NoAnim.m2"] = {
1263495,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope10_Long_NoAnim.m2"] = {
1263496,
},
["Collect Reinforced Wooden Barrel"] = {
1263497,
},
["Collect Empty Reinforced Wooden Barrel"] = {
1263498,
},
["Collect Lush Garden Fungal Chair"] = {
1263499,
},
["Collect Spring Blossom Window"] = {
1263500,
},
["Collect Spring Blossom Gazebo"] = {
1263501,
},
["Collect Refined Wooden Bed"] = {
1263502,
},
["[DNT]Energy Controller"] = {
1263504,
},
["Phase Dash"] = {
1263506,
1263509,
1263510,
1263511,
1263512,
1263516,
1263517,
1263518,
1263519,
1263520,
1263521,
1263522,
1277351,
1277352,
1277353,
1277354,
1277355,
1277356,
1280064,
1280065,
1280066,
1280067,
1280070,
1280889,
1284778,
1284790,
1284792,
1284793,
},
["Empowered Void Bomb"] = {
1263507,
},
["Umbral Nova"] = {
1263508,
},
["Beam Aura"] = {
1263513,
1263515,
},
["Bleeding Slash"] = {
1263527,
},
["Repulsing Force"] = {
1263533,
},
["Void Residual"] = {
1263540,
1263541,
},
["Mass Void Infusion"] = {
1263542,
},
["Pandaren Alchemist's Kit"] = {
1263548,
},
["Reconstructed Mogu Lightning Drill"] = {
1263551,
},
["[DNT] Forgotten Oubliette - Interact, Increment PDE"] = {
1263552,
1263554,
1263555,
1263556,
1263607,
},
["Pandaren Fishing Net"] = {
1263553,
},
["[DNT] Forgotten Oubliette - Missile"] = {
1263557,
},
["San'layn Blood Orb"] = {
1263558,
},
["Icecrown Plague Canister"] = {
1263559,
},
["[DNT] Forgotten Oubliette - Feeding Time - Eating Aura"] = {
1263560,
},
["[DNT] Forgotten Oubliette - Feeding Time - Periodic Missile"] = {
1263561,
},
["Silver Dalaran Bench"] = {
1263562,
},
["Dalaran Street Sign"] = {
1263564,
},
["[DNT] Forgotten Oubliette - Feeding Time - Final Meat Missiles"] = {
1263565,
},
["[DNT] Forgotten Oubliette - Feeding Time - Treasure Missile"] = {
1263567,
},
["Dalaran Scholar's Bookcase"] = {
1263570,
},
["[DNT] Forgotten Oubliette - SendEvent + Blocker"] = {
1263571,
},
["Echoes of the Past"] = {
1263572,
},
["Curse of Transformation"] = {
1263573,
},
["Kirin Tor Crate"] = {
1263574,
},
["Dalaran Post"] = {
1263575,
},
["Kirin Tor Glass Table"] = {
1263577,
},
["Player Action React (DNT)"] = {
1263578,
1265011,
},
["Rimeshatter"] = {
1263580,
1263585,
1263588,
1263590,
},
["Light Growth"] = {
1263581,
1263638,
1263645,
1263662,
1277293,
},
["OnGhost Handler (Harpooned Cosmetic!) [DNT]"] = {
1263584,
},
["Etheral Shade"] = {
1263589,
},
["Booster Bonk"] = {
1263591,
},
["Rime Detonation"] = {
1263597,
},
["Holding a Feather"] = {
1263599,
},
["Submit to the Void"] = {
1263601,
1263615,
1284095,
1284096,
},
["Kirin Tor Sun Chandelier"] = {
1263605,
},
["Cosmetic Luminbulb [DNT]"] = {
1263608,
},
["Wolvar Postbag"] = {
1263613,
},
["Necromantic Inversion"] = {
1263616,
},
["[DNT]Cynosure Bubble"] = {
1263618,
},
["Entropic Siege Ritual"] = {
1263619,
},
["Gilded Dalaran Banner"] = {
1263620,
},
["Compel Souls"] = {
1263621,
},
["Cosmosis"] = {
1263623,
1263626,
1263821,
},
["Oblivion Rift"] = {
1263625,
1282133,
1282134,
1282135,
1282136,
},
["Kirin Tor Skyline Banner"] = {
1263627,
},
["Spouting Floret"] = {
1263628,
1271385,
},
["Camp Narache Rug"] = {
1263633,
},
["Spectral Hawkstrider"] = {
1263635,
},
["Belch Spores"] = {
1263636,
1263637,
1263639,
1263642,
},
["Tempest Keep Cryo-Pod"] = {
1263643,
},
["Seed of Radiant Hope"] = {
1263644,
1263652,
1285918,
},
["Softly Glowing Seed"] = {
1263648,
},
["In Reality"] = {
1263649,
},
["Draenei Holo-Projector Pedestal"] = {
1263654,
},
["Housing Reaction Debug - Show Table - (STM)"] = {
1263655,
},
["Unseen Predator"] = {
1263657,
1263658,
1263660,
},
["Housing Reaction Debug - Erase Table"] = {
1263659,
},
["Draenei Transmitter"] = {
1263663,
},
["Ensemble: Heritage of the Wandering Isle"] = {
1263665,
1263719,
1272412,
},
["Summon Students [DNT]"] = {
1263668,
1263672,
},
["Grand Drape of the Exiles"] = {
1263669,
},
["Scourgelord's Reckoning"] = {
1263671,
1263691,
1263695,
1263700,
1263701,
},
["[DNT] Sniper Rifle Vehicle - Summon Lysikas"] = {
1263673,
},
["[DNT] Summon Decimus"] = {
1263674,
1263689,
1266804,
1267076,
},
["[DNT] SNiper Rifle Vehicle - Ride Vehicle, Aura"] = {
1263678,
},
["[DNT] SNiper Rifle Vehicle - Ride Vehicle Reverse Cast"] = {
1263679,
},
["Light Spores"] = {
1263680,
},
["[DNT] Mirror Player"] = {
1263681,
},
["[DNT] Sniper Rifle Vehicle - Maintain Summon"] = {
1263684,
},
["Chisel"] = {
1263685,
},
["Void Energy [DNT]"] = {
1263686,
1263687,
1263694,
},
["[dnt] Summon spell casting bunny"] = {
1263688,
},
["[DNT] Cancel Decimus Aura"] = {
1263690,
},
["Draenei Weaver's Loom"] = {
1263692,
},
["Choosing Gravestone"] = {
1263693,
1263749,
1263822,
1263830,
1263833,
1263836,
1263860,
1263862,
1306417,
1306422,
},
["KCtP: Speak to Delegate [DNT]"] = {
1263696,
},
["[DNT] Cosmetic - Loa Avatar Mask"] = {
1263703,
1263705,
1263706,
1263707,
},
["AI Mount Cover [DNT]"] = {
1263708,
},
["[DNT]Cosmic Water Visual"] = {
1263709,
},
["Sundering Crunch"] = {
1263710,
},
["Cutscene ZQI - Cleanup [DNT]"] = {
1263712,
},
["Cutscene ZQI - Play [DNT]"] = {
1263713,
},
["Bloom of Radiant Hope"] = {
1263715,
},
["Discordant Hymn"] = {
1263718,
1263722,
1263724,
1263728,
1263731,
1263732,
},
["[DNT] Pickup"] = {
1263734,
},
["Collect Elwynn Autumn Apple Tree"] = {
1263736,
},
["Collect Founder's Point Autumn Apple Tree"] = {
1263737,
},
["Silvermoon Broom"] = {
1263739,
},
["[DNT] Create Silvermoon Broom"] = {
1263740,
},
["Start Conversation if Condition is True[DNT]"] = {
1263742,
1263758,
},
["Bare Knuckle Brawling"] = {
1263745,
},
["Radiant Swarm"] = {
1263747,
},
["Start Conversation - Send to Q03b [DNT]"] = {
1263748,
},
["Start Conversation - Send to Q05 [DNT]"] = {
1263751,
1263757,
},
["Kill Credit [DNT] SELF"] = {
1263754,
},
["Start Conversation - Send to Q03a [DNT]"] = {
1263755,
},
["Void Lock"] = {
1263760,
},
["[DNT] Seeker Statue Cosmetic - Talk 01"] = {
1263761,
},
["Kill Credit [DNT] THREAT LIST"] = {
1263769,
},
["Kill Credit [DNT] PERIODIC AURA"] = {
1263771,
},
["[DNT] Seeker Statue Cosmetic - Talk 02"] = {
1263773,
},
["[DNT] Seeker Statue Cosmetic - Talk 03"] = {
1263776,
},
["Sanguinary Burst"] = {
1263781,
1263786,
1263789,
},
["Walk Into Light"] = {
1263782,
1263963,
},
["Holy Echo"] = {
1263783,
1263785,
1266724,
},
["Endless Gleam"] = {
1263787,
},
["[DNT] Grant Kill Credit To Self - Good Neighbor [5]"] = {
1263790,
},
["Community"] = {
1263791,
},
["Collect Razorwind River Paddle"] = {
1263792,
},
["Collect Tusk-Adorned Stitched Rug"] = {
1263793,
},
["Collect Small Stitched Rug"] = {
1263794,
},
["Collect Ethereal Pipe Segment"] = {
1263795,
},
["Collect Angled Ethereal Pipe Segment"] = {
1263796,
},
["Collect Long Ethereal Pipe Segment"] = {
1263797,
},
["Collect Corner Ethereal Pipe Segment"] = {
1263798,
},
["Collect Empty Wooden Bathtub"] = {
1263799,
},
["Light Rush"] = {
1263800,
1263801,
1263802,
1263803,
1263804,
1263805,
},
["Aldor Bookcase"] = {
1263810,
},
["Gilded Draenei Round Table"] = {
1263811,
},
["Halaa Bench"] = {
1263812,
},
["Crystal Signpost"] = {
1263813,
},
["Talon King's Totem"] = {
1263814,
},
["Shattrath Lamppost"] = {
1263815,
},
["Shattrath Sconce"] = {
1263817,
},
["Arakkoa Decoy Scarecrow"] = {
1263818,
},
["Outland Mag'har Banner"] = {
1263819,
},
["Unseen Slash"] = {
1263827,
1263840,
1263884,
1263885,
1263890,
1271863,
},
["Crystal Damage"] = {
1263828,
1285687,
},
["[DNT] Instakill Other"] = {
1263845,
},
["<DNT> Void Obelisk Spawn"] = {
1263847,
},
["[DNT] Light Trail Scene"] = {
1263848,
},
["Ensemble: Elaborate Charcoal Mageweave"] = {
1263852,
},
["Kyrian Aspirant's Rolled Cushion"] = {
1263853,
},
["Ensemble: Elaborate Lavender Mageweave"] = {
1263854,
},
["Ensemble: Elaborate Ruby Mageweave"] = {
1263856,
},
["Ensemble: Elaborate Golden Mageweave"] = {
1263857,
},
["Beloved Raptor Plushie"] = {
1263858,
},
["Sandfury Diplomat's Banner"] = {
1263859,
},
["Tidesage's Totem"] = {
1263870,
},
["Dirt Burst"] = {
1263871,
},
["Drust Enchanter's Rod"] = {
1263877,
},
["Alkahest"] = {
1263882,
},
["Forlorn Longing"] = {
1263897,
},
["[dnt] 12.0 Z4 - Local 14 - Q10 - Missiles to boss"] = {
1263899,
},
["Unseen Swipe"] = {
1263902,
1263903,
1263904,
1263906,
1263908,
},
["[DNT] Rare Pet Cosmetic Sparkles"] = {
1263905,
},
["[DNT] Reputation"] = {
1263907,
},
["[DNT] Light Trail Blocker"] = {
1263910,
},
["Moon Darter"] = {
1263911,
},
["[dnt] Channel: Capture Arcane"] = {
1263914,
},
["[DNT] Chloroceros Bud"] = {
1263915,
},
["Chillcrawler"] = {
1263916,
},
["Doomguard Bracers"] = {
1263917,
},
["Mysterious"] = {
1263918,
},
["[DNT] Bird Direction"] = {
1263919,
1263921,
1263922,
1263923,
1263924,
1286559,
1286562,
1286565,
1286568,
1286569,
1286583,
1286584,
1318367,
1318368,
1318438,
1318439,
1318440,
1318441,
1318442,
1318443,
1318444,
1318557,
1318558,
1318559,
1318560,
1318561,
1318562,
1318563,
1318570,
1318571,
1318572,
1318573,
1318574,
1318575,
1318576,
1326871,
1326872,
1326874,
1326878,
1326884,
1326885,
1326886,
1331557,
1332968,
},
["Born in Sunlight"] = {
1263920,
1264050,
},
["Collect Glorious Pendant of Rukhmar"] = {
1263925,
},
["Collect Writings of Reshad the Outcast"] = {
1263926,
},
["Collect Scroll of the Adherent"] = {
1263927,
},
["Collect Arakkoan Alchemy Tools"] = {
1263928,
},
["Collect Skyreach Circular Table"] = {
1263929,
},
["Collect High Arakkoan Library Shelf"] = {
1263930,
},
["Collect High Arakkoan Alchemist's Shelf"] = {
1263931,
},
["Collect High Arakkoan Shelf"] = {
1263932,
},
["Collect \"Rising Glory of Rukhmar\" Statue"] = {
1263933,
},
["Fel Armaments"] = {
1263935,
1263938,
},
["Collect Uncorrupted Eye of Terokk"] = {
1263936,
},
["Teleport to Silvermoon City"] = {
1263937,
},
["Unseen Predator's Craving"] = {
1263939,
},
["Chaos Orbs"] = {
1263940,
1263943,
1263950,
1263953,
1263958,
1264232,
},
["Infernal Rapidity"] = {
1263941,
},
["Shoo..."] = {
1263942,
},
["[DNT]Goods Tracker - Alchemy"] = {
1263944,
},
["[DNT]Goods Tracker - Books"] = {
1263945,
},
["[DNT]Goods Tracker - Cloth"] = {
1263946,
},
["Summon Students - Twilight Cult [DNT]"] = {
1263948,
1263960,
1264058,
},
["[DNT]Goods Tracker - Food"] = {
1263949,
},
["[DNT]Goods Tracker - Fossils"] = {
1263951,
},
["[DNT] Nanea Shoulders"] = {
1263952,
},
["[DNT]Goods Tracker - Gemstones"] = {
1263954,
},
["[DNT]Goods Tracker - Instruments"] = {
1263955,
},
["[DNT]Goods Tracker - Spices"] = {
1263956,
},
["[DNT]Goods Tracker - Weapons"] = {
1263957,
},
["Stalking Predator"] = {
1263962,
},
["Portable Void Zeal"] = {
1263966,
},
["Mind-Numbing Poison"] = {
1263971,
},
["Carrying Torch"] = {
1263972,
},
["Collect Hull'n'Home Window"] = {
1263973,
},
["Collect Exposed Corner Ethereal Pipe Segment"] = {
1263974,
},
["Collect Exposed Long Ethereal Pipe Segment"] = {
1263975,
},
["Near Key [DNT]"] = {
1263976,
},
["[DNT] Cheese Platter NOT USED"] = {
1263981,
},
["Condensed Mass"] = {
1263983,
1285807,
1287450,
},
["[DNT] Passenger Shrink"] = {
1263990,
},
["[DNT] Remove Passenger Shrink"] = {
1263991,
},
["[DNT] Phase-Lost Player Vehicle"] = {
1263992,
},
["[DNT] Ride Player"] = {
1263993,
},
["[DNT] Avenging Wrath Cosmetic"] = {
1264002,
},
["Ensemble: South Guard's Silver Raiment"] = {
1264004,
},
["Summon Eye of Gul'dan"] = {
1264006,
},
["Player Faction React (DNT)"] = {
1264007,
},
["Flourishing Hope"] = {
1264008,
1264012,
},
["Ensemble: South Guard's Golden Raiment"] = {
1264009,
},
["Enter March on Quel'Danas Raid Story Mode"] = {
1264010,
},
["Ensemble: South Guard's Copper Raiment"] = {
1264011,
},
["Ensemble: South Guard's Iron Raiment"] = {
1264013,
},
["Infernal Grudge"] = {
1264017,
1277151,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Urn03.m2"] = {
1264019,
},
["Hold Blood Elf Crate [DNT]"] = {
1264020,
},
["Collect Padded Wooden Bench"] = {
1264021,
},
["Collect Sturdy Wooden Crate"] = {
1264022,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Incense02.m2"] = {
1264023,
},
["Last Light"] = {
1264024,
1305425,
1305427,
1308834,
1311977,
1317724,
},
["Cauterize Toxins"] = {
1264030,
},
["DF Timewalking Marker"] = {
1264032,
1264065,
},
["[DNT] Heal Zuljarra"] = {
1264033,
},
["[DNT Final Flame]"] = {
1264035,
},
["[DNT] Summon Fire Visual"] = {
1264039,
},
["Collect Exposed Intersecting Ethereal Pipe Segment"] = {
1264045,
},
["Collect Reinforced Corner Ethereal Pipe Segment"] = {
1264046,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Furniture_Shelf01.m2"] = {
1264049,
},
["Door Control VFX"] = {
1264053,
},
["Void VFX"] = {
1264054,
},
["Gift of Legends"] = {
1264055,
},
["[DNT] Lore Object"] = {
1264059,
1264060,
1264061,
1264062,
1264063,
1264064,
1264066,
1264067,
1264068,
1264069,
1264070,
1264071,
1264072,
1264073,
1264074,
1264075,
1264076,
1264077,
1264078,
1264079,
1264080,
},
["Cosmetic - Unicorn Bunny"] = {
1264081,
},
["12.x Holiday - Hallow's End - PH Ghost-of-War - Test Ghost Spell"] = {
1264089,
},
["Void Apparitions"] = {
1264096,
1264104,
1264107,
},
["Gilded Fountain"] = {
1264097,
1264100,
1264133,
1264141,
1264143,
1265025,
1265026,
1265027,
1265028,
},
["[DNT] Hide Weapons"] = {
1264101,
},
["Harrying Jaws"] = {
1264105,
1264109,
},
["The Fungi's Fist"] = {
1264111,
1264124,
1264132,
1264169,
},
["Empowered Felshield"] = {
1264114,
},
["Gilded Fountain (Med)"] = {
1264117,
1264145,
},
["Commendation of the Dragonscale Expedition"] = {
1264120,
},
["Commendation of the Maruuk Centaur"] = {
1264121,
},
["Commendation of the Iskaara Tuskarr"] = {
1264122,
},
["Commendation of the Valdrakken Accord"] = {
1264123,
},
["Commendation of the Loamm Niffen"] = {
1264125,
},
["Commendation of the Dream Wardens"] = {
1264127,
},
["Burrowing Recovery"] = {
1264131,
},
["Gravel Maw"] = {
1264135,
},
["Quickening Flames"] = {
1264138,
},
["Shale Bombardment"] = {
1264139,
1264142,
1264155,
1264160,
},
["Eternal Eggshell"] = {
1264144,
},
["I Can Do This All Day [NYI]"] = {
1264149,
},
["Reborn Haste"] = {
1264150,
},
["Gilded Fountain (Large)"] = {
1264152,
1264154,
},
["[DNT] Vale of Secrets Visionstone"] = {
1264153,
1264213,
},
["Dark Resilience"] = {
1264164,
},
["Toxic Jowls"] = {
1264168,
},
["[DNT] Light Effects Aura"] = {
1264170,
},
["Nalorakk's Aid"] = {
1264172,
1266516,
1266571,
1266572,
1266573,
1266574,
1290025,
},
["I.M.P. Mug"] = {
1264174,
},
["Void Apparition"] = {
1264175,
1264176,
},
["Chewing on a Bone"] = {
1264180,
},
["Dormant Void"] = {
1264181,
},
["Exposing Bolt"] = {
1264182,
},
["Portal to Broken Shore"] = {
1264183,
},
["Spawn of Vyranoth"] = {
1264184,
},
["Shackling Darkness"] = {
1264187,
},
["Gnomish Cognition"] = {
1264189,
},
["Necrolink"] = {
1264192,
1264193,
},
["Collect Exposed Angled Ethereal Pipe Segment"] = {
1264195,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Brazier01.m2"] = {
1264197,
},
["Overloading..."] = {
1264537,
1264629,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_HangingRope01_NoAnim.m2"] = {
1264198,
},
["Collect Lush Garden Fungal Fountain"] = {
1264199,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Brazier01_Unlit.m2"] = {
1264200,
},
["[DNT] Extra Control Metal"] = {
1264201,
},
["[DNT] Confessor Revik Cosmetic"] = {
1264204,
},
["[DNT] Spear Transmog"] = {
1264207,
},
["11.0 Delves - Fungarians01 - V04 - Lil Leacher: Say Something (Hufton)"] = {
1264210,
},
["11.0 Delves - Fungarians01 - V04 - Lil Leacher: Spawn Spell (Hufton)"] = {
1264211,
},
["[DNT] Glade of Walking Memories Visionstone"] = {
1264214,
},
["[DNT] Veilroot Clearing Visionstone"] = {
1264216,
},
["[DNT] Verdant Sepulcher Visionstone"] = {
1264219,
},
["Siphoning Bite"] = {
1264222,
},
["Begin Despawn"] = {
1264224,
},
["Deadly Reach"] = {
1264235,
},
["Percival"] = {
1264236,
},
["[DNT] I'm a Cradenza"] = {
1264239,
},
["Eldritch Protection"] = {
1264240,
1284604,
1324100,
},
["Alpha Out"] = {
1264242,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_StoneAltar01.m2"] = {
1264245,
},
["[DNT]Shadow Orb Stalker Visual"] = {
1264247,
},
["Umbral Waves"] = {
1264250,
1264257,
},
["[DNT] Spawn Fish Waves"] = {
1264254,
},
["Shades of Krick"] = {
1264259,
},
["11.2 Delves - Fungarians01 - V04 - Teleporter: Area Trigger A (Hufton)"] = {
1264260,
},
["11.2 Delves - Fungarians01 - V04 - Teleporter: Area Trigger B (Hufton)"] = {
1264262,
},
["Fling Chair"] = {
1264263,
1264310,
1264315,
1264320,
},
["11.2 Delves - Fungarians01 - V04 - Teleporter: Area Trigger E (Hufton)"] = {
1264268,
},
["Legacy of the Lifebinder"] = {
1264269,
},
["[DNT] Purchase"] = {
1264271,
},
["Shroom Jumper's Parachute"] = {
1264273,
},
["[DNT] Defense Choice - Ping Defense"] = {
1264275,
1264276,
1264277,
1264278,
},
["[DNT] Torentia Ravine Cosmetic"] = {
1264283,
},
["Gate of the Abyss"] = {
1264286,
1264288,
1277359,
},
["Blight Smash"] = {
1264287,
},
["Corpsecaller"] = {
1264289,
},
["Dominion of Argus"] = {
1264292,
1276163,
1276166,
1276190,
1276222,
1276318,
},
["Glowcap Gift"] = {
1264294,
},
["Modest Blessing of the Sly"] = {
1264302,
},
["Glowcap Mushroom's Rejuvenation"] = {
1264305,
},
["Bombing Run Complete: Vehicle Exit [DNT]"] = {
1264312,
},
["Vehicle Touchdown [DNT]"] = {
1264313,
},
["Capybara's Vow of Vengeance"] = {
1264314,
1292164,
},
["Deep Exhalation"] = {
1264321,
},
["Shadowfrost Blast"] = {
1264327,
},
["Devastating Focus"] = {
1264330,
1277983,
},
["[DNT] Cosmetic Aura - Eagle Gylph (Green)"] = {
1264331,
},
["Plague Expulsion"] = {
1264336,
},
["Empyrean Swiftness"] = {
1264337,
},
["Dark Minion"] = {
1264345,
},
["Threatening Mycelium"] = {
1264346,
},
["Plague Globs"] = {
1264347,
1264349,
1264352,
1264459,
1264460,
1264461,
},
["Ensemble: Bloodknight's Elegant Regalia"] = {
1264348,
},
["Ensemble: Haven's Elegant Regalia"] = {
1264350,
},
["Dance of Midnight"] = {
1264351,
1264405,
1264407,
1264506,
1264568,
},
["Luciferin Flare"] = {
1264354,
},
["[DNT] Cosmetic Aura - Bear Gylph (Green)"] = {
1264358,
},
["[DNT] Cosmetic Aura - Lynx Gylph (Green)"] = {
1264360,
},
["Infected Jaws"] = {
1264361,
},
["[DNT] Cosmetic Aura - Dragonhawk Gylph (Green)"] = {
1264362,
},
["Get 'Em, Ick!"] = {
1264363,
1264372,
1264416,
1264417,
1264418,
1264434,
1264447,
1264451,
1264454,
1264492,
1264508,
},
["Ashes in Motion"] = {
1264365,
},
["Collect Paw Pal Water Dish"] = {
1264368,
},
["Collect Paw Pal Bed and Blanket"] = {
1264369,
},
["Collect Paw Pal Bed"] = {
1264370,
},
["Grant Reputation"] = {
1264371,
},
["Child-Like Spirit"] = {
1264373,
1264375,
1264410,
},
["Voidtorn Eruption"] = {
1264374,
},
["Collect Hatred's Wolfpelt Rug"] = {
1264380,
},
["Collect Prime Evil's Chest"] = {
1264381,
},
["Collect Sanctuary's Chess Match"] = {
1264382,
},
["Collect Sanctuary's Chess Board"] = {
1264383,
},
["Collect Sanctuary Chess Dark Bishop"] = {
1264384,
},
["Collect Sanctuary Chess Dark Rook"] = {
1264385,
},
["Collect Sanctuary Chess Dark Queen"] = {
1264386,
},
["Collect Sanctuary Chess Dark Pawn"] = {
1264387,
},
["Collect Sanctuary Chess Dark Knight"] = {
1264388,
},
["Collect Sanctuary Chess Dark King"] = {
1264389,
},
["Collect Sanctuary Chess Light Bishop"] = {
1264390,
},
["Collect Sanctuary Chess Light Rook"] = {
1264391,
},
["Collect Sanctuary Chess Light Queen"] = {
1264392,
},
["Collect Sanctuary Chess Light Pawn"] = {
1264393,
},
["Collect Sanctuary Chess Light Knight"] = {
1264394,
},
["Collect Sanctuary Chess Light King"] = {
1264395,
},
["Collect Brawler's Guild Punching Bag"] = {
1264396,
},
["Lashe Macabre"] = {
1264397,
},
["Common Blessing of the Sly"] = {
1264399,
},
["Arsenal: Arms of the Hara'ti"] = {
1264403,
},
["Cosmic Siphon"] = {
1264404,
},
["Elder Spirit"] = {
1264406,
1264408,
},
["Ensemble: Magister's  Elegant Regalia"] = {
1264409,
},
["Hunter Spirit"] = {
1264411,
},
["Ensemble: Pilfered Elegant Regalia"] = {
1264412,
},
["Ensemble: Farstrider's Elegant Regalia"] = {
1264414,
},
["Ensemble: Farstrider Dignitary's Trappings"] = {
1264420,
},
["Ensemble: Magister Dignitary's Trappings"] = {
1264421,
},
["Ensemble: Bloodknight Dignitary's Trappings"] = {
1264422,
},
["Ensemble: Haven Dignitary's Trappings"] = {
1264423,
},
["Ensemble: Pilfered Dignitary's Trappings"] = {
1264424,
},
["Ensemble: Pilfered Socialite's Attire"] = {
1264428,
},
["Ensemble: Bloodknight Socialite's Attire"] = {
1264430,
},
["Ensemble: Magister Socialite's Attire"] = {
1264432,
},
["Ensemble: Farstrider Socialite's Attire"] = {
1264433,
},
["Ensemble: Haven Socialite's Attire"] = {
1264435,
},
["Acid Drop"] = {
1264443,
},
["Generous Blessing of the Sly"] = {
1264444,
},
["Void-Tinged Free Action Potion"] = {
1264446,
},
["Collect Paw Pal Dog House Frame"] = {
1264448,
},
["Collect Paw Pal Dog House Elwynn Roof"] = {
1264449,
},
["Lumbering Fixation"] = {
1264453,
1271797,
1280616,
1280618,
1280641,
},
["Warm Teak Dye"] = {
1264469,
1277207,
},
["[DNT] Severum Corpse Visual"] = {
1264470,
},
["Nearly Depleted"] = {
1264471,
},
["test (Hufton)"] = {
1264473,
},
["Photo Finisher"] = {
1264476,
1264477,
1264726,
},
["Snapping Maw"] = {
1264490,
1264491,
1264708,
1270395,
},
["Swap Seeker"] = {
1264493,
},
["Siphon Void Power"] = {
1264495,
},
["Bypassing..."] = {
1264500,
1264624,
},
["Swap Seeker (Root)"] = {
1264509,
},
["Head-Mounted Beam Bummer"] = {
1264523,
},
["Rock Bonkin' Hardhat"] = {
1264524,
},
["Heavy-Duty Rock Assister"] = {
1264525,
},
["Self-Sharpening Sin'dorei Snippers"] = {
1264526,
},
["Sin'dorei Reeler's Rod"] = {
1264527,
},
["Giga-Gem Grippers"] = {
1264528,
},
["Turbo-Junker's Multitool v9"] = {
1264529,
},
["Staircase"] = {
1264534,
},
["Terraquake"] = {
1264540,
},
["Godly Venom"] = {
1264541,
},
["Maintain Summon - Wankani [DNT]"] = {
1264546,
1264547,
},
["[DNT] Level Up Houses - Cover"] = {
1264549,
},
["Gilded Alchemist's Mixing Rod"] = {
1264550,
},
["Gilded Sin'dorei Rolling Pin"] = {
1264551,
},
["Gilded Sin'dorei Quill"] = {
1264552,
},
["Rancid Rain"] = {
1264553,
1264559,
1264598,
1264723,
1264761,
},
["[DNT] Disappearing Platform Object Summon"] = {
1264558,
},
["[DNT] Disappearing Platform"] = {
1264560,
},
["Molting Cinders"] = {
1264562,
1264563,
},
["Energy Barrier"] = {
1264564,
1264590,
1264594,
1291278,
},
["Phoenix Cinders"] = {
1264565,
},
["Sunstrider Vessel"] = {
1264567,
},
["Add Ambient Aethercharged Crystal to storage"] = {
1264573,
},
["Conditional Emote - Meditate [DNT]"] = {
1264577,
},
["Use - Upper Body Only"] = {
1264580,
},
["Legends - Relic 07 - Ancient Visionstone - Dark Nights [DNT]"] = {
1264591,
},
["Shadowlaser Barrier"] = {
1264595,
},
["[DNT] Invisible Platform Nudge"] = {
1264596,
},
["[DNT] Platform Despawn Nudge Trigger"] = {
1264597,
},
["Displaced Reflection"] = {
1264603,
},
["Dragonhawk Munchkin"] = {
1264611,
},
["Sylvan Beckoning"] = {
1264614,
1264618,
1264680,
},
["Rock'em Sock'em Sentinel Gauntlets"] = {
1264616,
1264620,
1264981,
},
["Brawlin' Bruno"] = {
1264621,
},
["Flag [DNT]"] = {
1264622,
},
["Goddess' Chosen"] = {
1264633,
},
["Displaced Self"] = {
1264638,
1266108,
1278250,
},
["Ballistic Bronco"] = {
1264643,
},
["Sunforged Blacksmith's Toolbox"] = {
1264644,
},
["Sunforged Leatherworker's Toolset"] = {
1264645,
},
["Sunforged Needle Set"] = {
1264646,
},
["Pan-GO-lin Time"] = {
1264648,
1264656,
1264982,
},
["Sunforged Sickle"] = {
1264651,
},
["[DNT] Twister Charge"] = {
1264654,
},
["Reactivating Orb"] = {
1264668,
1270251,
},
["Reverse Cast Copy Weapons"] = {
1264669,
},
["Increase Blessing by 1 [DNT]"] = {
1264679,
},
["Vision VFX for Creatures in Vision [DNT]"] = {
1264682,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack02.m2"] = {
1264683,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rug02.m2"] = {
1264684,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack09.m2"] = {
1264685,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack10.m2"] = {
1264686,
},
["Devouring Strike"] = {
1264687,
},
["Descending Skies"] = {
1264688,
},
["Void Phase Potion"] = {
1264689,
},
["Pact of the Hollow"] = {
1264690,
},
["Natural Gift"] = {
1264691,
},
["Cryochill"] = {
1264697,
},
["Shadow Phalanx Cosmetic"] = {
1264700,
1264701,
1264702,
1264703,
1264768,
},
["[DNT] Anim Replacement"] = {
1264706,
1265096,
1282568,
},
["[DNT] [TEST] Initial Decor Unlocked"] = {
1264707,
},
["[DNT] Remove Arcane Acrobatics"] = {
1264710,
},
["Dark Iron Dye"] = {
1264712,
1265112,
},
["Bone-White Dye"] = {
1264713,
},
["[DNT] Rescued Wankani Teleport in"] = {
1264714,
},
["Kirin Tor Violet Dye"] = {
1264715,
},
["Teleport: Silvermoon"] = {
1264716,
1289674,
1306553,
1312050,
},
["Vortex Teal Dye"] = {
1264717,
},
["Cleverer Girl"] = {
1264718,
1264724,
1264978,
},
["Alliance Blue Dye"] = {
1264719,
},
["Lush Green Dye"] = {
1264720,
},
["Gold Dye"] = {
1264721,
1264760,
},
["Elwynn Pumpkin Dye"] = {
1264722,
},
["Firebloom Red Dye"] = {
1264725,
},
["Munchy"] = {
1264733,
},
["Stormwell"] = {
1264762,
},
["AI Brain - Devouring Host - Spell Visual: ChannelCastDirected (Hufton)"] = {
1264763,
},
["[DNT] Aggro LT"] = {
1264766,
},
["Tarnished Mural"] = {
1264767,
},
["Dryad's Dance"] = {
1264776,
},
["Ancient Runestone"] = {
1264779,
},
["Lethal Barbs"] = {
1264781,
1264783,
},
["Derelict Mural"] = {
1264784,
},
["Flag Tracking Quest - 93560"] = {
1264785,
},
["Forgotten Mural"] = {
1264786,
},
["A Frayed Scroll"] = {
1264789,
},
["Wyvern's Gaze"] = {
1264792,
},
["Hoof and Blade"] = {
1264797,
},
["Channel: Hold Amani Skewer [DNT]"] = {
1264798,
},
["Death Knight Blood 12.0 Class Set 2pc"] = {
1264799,
},
["Death Knight Blood 12.0 Class Set 4pc"] = {
1264800,
},
["Death Knight Frost 12.0 Class Set 2pc"] = {
1264801,
},
["Death Knight Frost 12.0 Class Set 4pc"] = {
1264802,
1269322,
},
["Death Knight Unholy 12.0 Class Set 2pc"] = {
1264803,
},
["Death Knight Unholy 12.0 Class Set 4pc"] = {
1264804,
1271195,
},
["Demon Hunter Havoc 12.0 Class Set 2pc"] = {
1264805,
},
["Demon Hunter Havoc 12.0 Class Set 4pc"] = {
1264807,
},
["Demon Hunter Vengeance 12.0 Class Set 2pc"] = {
1264808,
},
["Demon Hunter Vengeance 12.0 Class Set 4pc"] = {
1264809,
},
["Druid Balance 12.0 Class Set 2pc"] = {
1264810,
},
["Druid Balance 12.0 Class Set 4pc"] = {
1264811,
},
["Druid Feral 12.0 Class Set 2pc"] = {
1264812,
},
["Druid Feral 12.0 Class Set 4pc"] = {
1264813,
},
["[DNT] Chest Looted Event"] = {
1264814,
},
["Druid Guardian 12.0 Class Set 2pc"] = {
1264815,
},
["Druid Guardian 12.0 Class Set 4pc"] = {
1264816,
},
["Druid Restoration 12.0 Class Set 2pc"] = {
1264817,
},
["Druid Restoration 12.0 Class Set 4pc"] = {
1264818,
},
["Evoker Augmentation 12.0 Class Set 2pc"] = {
1264819,
},
["Evoker Augmentation 12.0 Class Set 4pc"] = {
1264820,
},
["Evoker Devastation 12.0 Class Set 2pc"] = {
1264821,
},
["Evoker Devastation 12.0 Class Set 4pc"] = {
1264822,
},
["Evoker Preservation 12.0 Class Set 2pc"] = {
1264823,
},
["Evoker Preservation 12.0 Class Set 4pc"] = {
1264824,
},
["Hunter Beast Mastery 12.0 Class Set 2pc"] = {
1264825,
},
["Hunter Beast Mastery 12.0 Class Set 4pc"] = {
1264826,
},
["Hunter Marksmanship 12.0 Class Set 2pc"] = {
1264828,
},
["Hunter Marksmanship 12.0 Class Set 4pc"] = {
1264829,
},
["Hunter Beast Survival 12.0 Class Set 2pc"] = {
1264830,
},
["Hunter Beast Survival 12.0 Class Set 4pc"] = {
1264831,
},
["Mage Arcane 12.0 Class Set 2pc"] = {
1264832,
},
["Mage Arcane 12.0 Class Set 4pc"] = {
1264833,
},
["Mage Fire 12.0 Class Set 2pc"] = {
1264834,
},
["Mage Fire 12.0 Class Set 4pc"] = {
1264835,
},
["Mage Frost 12.0 Class Set 2pc"] = {
1264836,
},
["Mage Frost 12.0 Class Set 4pc"] = {
1264837,
},
["Monk Brewmaster 12.0 Class Set 2pc"] = {
1264838,
},
["Monk Brewmaster 12.0 Class Set 4pc"] = {
1264839,
},
["Monk Mistweaver 12.0 Class Set 2pc"] = {
1264840,
},
["Monk Mistweaver 12.0 Class Set 4pc"] = {
1264841,
},
["Monk Windwalker12.0 Class Set 2pc"] = {
1264842,
},
["Monk Windwalker12.0 Class Set 4pc"] = {
1264843,
},
["Paladin Holy 12.0 Class Set 2pc"] = {
1264844,
},
["Paladin Holy 12.0 Class Set 4pc"] = {
1264845,
},
["Paladin Protection 12.0 Class Set 2pc"] = {
1264846,
},
["Paladin Protection 12.0 Class Set 4pc"] = {
1264847,
},
["Paladin Retribution 12.0 Class Set 2pc"] = {
1264848,
},
["Paladin Retribution 12.0 Class Set 4pc"] = {
1264849,
},
["Priest Discipline 12.0 Class Set 2pc"] = {
1264850,
},
["Priest Discipline 12.0 Class Set 4pc"] = {
1264851,
},
["Priest Holy 12.0 Class Set 2pc"] = {
1264852,
},
["Priest Holy 12.0 Class Set 4pc"] = {
1264853,
},
["Priest Shadow 12.0 Class Set 2pc"] = {
1264854,
},
["Priest Shadow 12.0 Class Set 4pc"] = {
1264855,
},
["Rogue Assassination 12.0 Class Set 2pc"] = {
1264856,
},
["Rogue Assassination 12.0 Class Set 4pc"] = {
1264857,
},
["Rogue Outlaw 12.0 Class Set 2pc"] = {
1264858,
},
["Rogue Outlaw 12.0 Class Set 4pc"] = {
1264859,
},
["Rogue Subtlety 12.0 Class Set 2pc"] = {
1264860,
},
["Rogue Subtlety 12.0 Class Set 4pc"] = {
1264861,
},
["Shaman Elemental 12.0 Class Set 2pc"] = {
1264862,
},
["Shaman Elemental 12.0 Class Set 4pc"] = {
1264863,
},
["Shaman Enhancement 12.0 Class Set 2pc"] = {
1264864,
},
["Shaman Enhancement 12.0 Class Set 4pc"] = {
1264865,
},
["Shaman Restoration 12.0 Class Set 2pc"] = {
1264866,
},
["Shaman Restoration 12.0 Class Set 4pc"] = {
1264867,
},
["Collect Brown Paper Sack"] = {
1264868,
},
["Warlock Affliction 12.0 Class Set 2pc"] = {
1264869,
},
["Warlock Affliction 12.0 Class Set 4pc"] = {
1264870,
},
["Warlock Demonology 12.0 Class Set 2pc"] = {
1264871,
},
["Warlock Demonology 12.0 Class Set 4pc"] = {
1264872,
},
["Warlock Destruction 12.0 Class Set 2pc"] = {
1264873,
},
["Warlock Destruction 12.0 Class Set 4pc"] = {
1264874,
},
["Warrior Arms 12.0 Class Set 2pc"] = {
1264875,
},
["Warrior Arms 12.0 Class Set 4pc"] = {
1264876,
},
["Warrior Fury 12.0 Class Set 2pc"] = {
1264877,
},
["Warrior Fury 12.0 Class Set 4pc"] = {
1264878,
},
["Warrior Protection 12.0 Class Set 2pc"] = {
1264879,
},
["Warrior Protection 12.0 Class Set 4pc"] = {
1264880,
},
["Demon Hunter Devourer 12.0 Class Set 2pc"] = {
1264881,
},
["Demon Hunter Devourer 12.0 Class Set 4pc"] = {
1264882,
},
["Rescuing Ani"] = {
1264883,
1264884,
1264893,
},
["Obsidium Black Dye"] = {
1264885,
},
["Stormheim Grey Dye"] = {
1264886,
},
["Dusk Lily Grey Dye"] = {
1264889,
},
["Zephras Blue Dye"] = {
1264891,
},
["Midnight Blue Dye"] = {
1264894,
},
["Nazjatar Navy Dye"] = {
1264895,
},
["Hold Toy"] = {
1264896,
},
["Woe's Embrace"] = {
1264897,
1264898,
1264900,
1264906,
1320933,
},
["Spirit of the Thicket"] = {
1264899,
1264905,
1264911,
},
["Moonlight Chakram"] = {
1264902,
1264946,
1264949,
1266081,
1266082,
},
["Radiant Edge"] = {
1264903,
},
["Twilight Requiem"] = {
1264904,
1266096,
},
["Return to Village with Ani"] = {
1264908,
},
["Clone (Summon)"] = {
1264910,
},
["Basic Birch Dye"] = {
1264912,
1277205,
},
["Highland Birch Dye"] = {
1264913,
1277204,
},
["Highborne Marble Dye"] = {
1264914,
},
["[DNT] Dead Scar Notes"] = {
1264915,
},
["Mesquite Brown Dye"] = {
1264916,
1277209,
},
["[DNT] Dath'Remar Plaque"] = {
1264917,
},
["[DNT] Profane Research"] = {
1264918,
},
["[DNT] Hawkstrider Husbandry"] = {
1264919,
},
["Darkwood Dye"] = {
1264921,
1277215,
},
["[DNT]Void Gate"] = {
1264922,
},
["Pale Umber Dye"] = {
1264924,
1277208,
},
["Prop Hunt - Tutorial Chair Demo 01"] = {
1264925,
},
["Mahogany Dye"] = {
1264926,
1277206,
},
["Heartwood Dye"] = {
1264928,
1277210,
},
["[DNT] House Purchased with Tocho"] = {
1264932,
},
["[DNT] House Purchased with Lyssabel"] = {
1264935,
},
["Dark Gold Dye"] = {
1264936,
1265111,
},
["Earthen Brown Dye"] = {
1264938,
},
["Kodohide Brown Dye"] = {
1264940,
},
["Vol'dun Taupe Dye"] = {
1264942,
},
["Ratchet Rust Dye"] = {
1264944,
},
["Timbermaw Brown Dye"] = {
1264945,
},
["Cosmic Crescendo"] = {
1264948,
},
["Earthroot Dye"] = {
1264950,
},
["Copper Dye"] = {
1264952,
1265114,
},
["Prop Hunt - Tutorial Chair Demo 02"] = {
1264953,
},
["Bronze Dye"] = {
1264954,
1265115,
},
["Kalimdor Sand Dye"] = {
1264955,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy02.m2"] = {
1264956,
},
["Add Player Housing Reaction Dialog (DNT)"] = {
1264959,
1265023,
1270566,
1270575,
1270584,
1270596,
1270605,
1270607,
1270612,
1270613,
1270614,
1270615,
1274137,
1274143,
1274146,
1274149,
1274151,
1274154,
1274155,
1274157,
1274159,
1274162,
1275050,
1275538,
},
["Prop Hunt - Tutorial - Become a Chair 01"] = {
1264961,
},
["[DNT] Override Name"] = {
1264964,
1307591,
1320817,
1320818,
1320819,
1320820,
1320821,
1320822,
1320823,
},
["Radiant Command"] = {
1264966,
1264969,
},
["Veiled Presence"] = {
1264974,
},
["12.0.5 Event - Prop Hunt - Prop - Clipboard"] = {
1264977,
},
["Hex Gate"] = {
1264979,
1264983,
1264984,
1264986,
1265316,
1265333,
1265335,
1265339,
},
["Withering Miasma"] = {
1264987,
1264989,
},
["Snowpaw Glimmerfur Prowler"] = {
1264988,
},
["Flaying Knife"] = {
1264990,
1265591,
},
["Ingenuity"] = {
1264992,
1265701,
1265702,
1265703,
1265704,
1265705,
1265706,
1265707,
1265708,
},
["Resourcefulness"] = {
1264993,
1265692,
1265693,
1265694,
1265695,
1265696,
1265697,
1265698,
1265699,
1265700,
},
["Deftness"] = {
1264996,
1265728,
1265729,
1265730,
},
["Artisan's Moxie"] = {
1264998,
1265812,
},
["Finesse"] = {
1265000,
1265720,
1265722,
1265723,
},
["Perception"] = {
1265001,
1265724,
1265725,
1265726,
1265727,
},
["Multicraft"] = {
1265004,
1265594,
1265599,
1265601,
1265602,
1265603,
1265604,
1265606,
1265607,
1265608,
},
["Skill"] = {
1265005,
1265006,
1265683,
1265684,
1265685,
1265686,
1265687,
1265688,
1265690,
1265691,
1265716,
1265717,
1265718,
1265719,
1265732,
},
["[DNT] Sheet Music"] = {
1265007,
},
["Flash Step"] = {
1265008,
},
["Prop Hunt - Tutorial - Become a Chair 02"] = {
1265010,
},
["Exploding Gash"] = {
1265012,
},
["Intersitial 02 Setup"] = {
1265017,
},
["Cosmic Hymn"] = {
1265019,
},
["12.0.5 Event - Prop Hunt - Prop - Clipboard (Despawn)"] = {
1265022,
},
["Test Spell 5 [DNT]"] = {
1265024,
1328505,
},
["[DNT] Bridge Active"] = {
1265029,
},
["Collect Rolled Razorwind Leathers"] = {
1265031,
},
["Collect Low-Hanging Razorwind Ropes"] = {
1265032,
},
["Collect Knotted Hanging Razorwind Ropes"] = {
1265033,
},
["Collect Tusked Hanging Razorwind Ropes"] = {
1265034,
},
["Collect Plain Hanging Razorwind Ropes"] = {
1265035,
},
["Collect Adorned Hanging Razorwind Ropes"] = {
1265036,
},
["Collect Lightly Adorned Hanging Razorwind Ropes"] = {
1265037,
},
["Razor Sharp"] = {
1265052,
},
["Ironclaw Dye"] = {
1265077,
1265113,
},
["Silversage Green Dye"] = {
1265078,
},
["Un'Goro Green Dye"] = {
1265079,
},
["Dustwallow Green Dye"] = {
1265080,
},
["Gravemoss Green Dye"] = {
1265081,
},
["Grizzly Hills Green Dye"] = {
1265082,
},
["Netherstorm Fuchsia Dye"] = {
1265084,
},
["Void Violet Dye"] = {
1265085,
},
["Nightsong Lilac Dye"] = {
1265086,
},
["Arcwine Dye"] = {
1265087,
},
["Moonberry Amethyst Dye"] = {
1265088,
},
["Forsaken Plum Dye"] = {
1265089,
},
["Horde Red Dye"] = {
1265091,
},
["Gilnean Rose Dye"] = {
1265092,
1265121,
},
["Deep Mageroyal Red Dye"] = {
1265093,
1265122,
},
["Hinterlands Hickory Dye"] = {
1265094,
},
["Rain Poppy Red Dye"] = {
1265097,
},
["Emerald Dreaming Dye"] = {
1265098,
},
["Stormsteel Dye"] = {
1265099,
1265116,
},
["Kul Tiran Steel Dye"] = {
1265100,
1265117,
},
["Tidesage Teal Dye"] = {
1265101,
},
["Pinewood Dye"] = {
1265102,
1277200,
},
["Holy Oak Tan Dye"] = {
1265103,
1277201,
},
["Zandalari Gold Dye"] = {
1265104,
1265119,
},
["Brass Dye"] = {
1265105,
1265120,
},
["Sandfury Yellow Dye"] = {
1265106,
},
["Sungrass Yellow Dye"] = {
1265107,
},
["[DNT] Decimus Flight Transform"] = {
1265108,
1265110,
},
["Savannah Gold Dye"] = {
1265109,
},
["[DNT] Shadow Smoke Eyes"] = {
1265118,
},
["Deciphering Dark Wisdom"] = {
1265125,
1267053,
1267061,
},
["Thriving Essence Sprig"] = {
1265127,
},
["Bring Me Another"] = {
1265129,
1265138,
1265141,
},
["Battle Lynx"] = {
1265130,
1265134,
},
["Vaelwing"] = {
1265131,
1265139,
1265143,
1265146,
1280434,
},
["Sapped Speed"] = {
1265132,
},
["Empty Barrel"] = {
1265133,
1265307,
1265351,
},
["Lifted Leech"] = {
1265135,
},
["12.0 Delves - TwilightsBlade02 - V02 - Lever: Door Interact (Hufton)"] = {
1265136,
},
["Visit House"] = {
1265142,
1271410,
1271411,
1271640,
},
["Ani Mounts Lynx [DNT]"] = {
1265149,
},
["Solar Charge"] = {
1265151,
1265155,
1265163,
1265172,
1265192,
1265262,
1265292,
},
["Decipher Dark Wisdom"] = {
1265158,
1267051,
1267052,
1267062,
},
["Ride Lynx"] = {
1265226,
},
["Ashen Horn of the Fallen Keeper"] = {
1265309,
1265311,
1265312,
1265313,
},
["Blinding Burst"] = {
1265317,
1265320,
},
["[DNT] Cosmetic Stun"] = {
1265318,
},
["Corespark State"] = {
1265321,
1265322,
1265324,
},
["Mire of Despair"] = {
1265325,
1265369,
},
["Bloom Thorn"] = {
1265326,
},
["Desecrated Aura"] = {
1265327,
},
["[DNT] Cosmetic - Holding Drumstick"] = {
1265328,
},
["Desecrated Mire"] = {
1265329,
},
["Breath of Halazzi"] = {
1265330,
},
["Shield of the Guardian Tree"] = {
1265336,
1282103,
},
["[DNT] Open Door"] = {
1265340,
1285435,
1285437,
1285441,
1285505,
1289975,
1289991,
},
["[DNT] Orweyna Unsealing"] = {
1265341,
},
["Guardian Tree's Retaliation"] = {
1265342,
},
["[dnt] Player In Exal Area Maintain Aura"] = {
1265344,
},
["FX - Helpers - VoidSpire - 01 - Topper - Aura - EZ"] = {
1265345,
},
["[DNT] Cosmetic - Eaglette on Head"] = {
1265346,
},
["Russula's Spear"] = {
1265347,
},
["[DNT] Mages Arrive Vignette"] = {
1265348,
1265350,
},
["Unquestionably Strong"] = {
1265353,
},
["Ragedrinker"] = {
1265356,
1265403,
},
["Rampaging Ruin"] = {
1265357,
1299944,
},
["Kill or Be Killed"] = {
1265361,
1265598,
1265600,
1265641,
1265645,
1265646,
},
["Dark Roar"] = {
1265362,
},
["[DNT] Cosmetic - Rummaging Through Objects"] = {
1265366,
1265367,
},
["Consecrated Mire"] = {
1265370,
},
["Consecrated Aura"] = {
1265371,
},
["Holding a Rock [DNT]"] = {
1265372,
},
["Boss Timeline Preview Spell"] = {
1265377,
1265388,
1265390,
1265392,
1265394,
1265396,
},
["Flamebane"] = {
1265378,
},
["Energy Intake"] = {
1265380,
1265383,
1265404,
1265405,
1265407,
1265408,
1279965,
1279966,
1287476,
1287483,
1300736,
1300737,
1300738,
},
["Hexxing"] = {
1265382,
},
["Implacable"] = {
1265385,
1265386,
1265387,
1298870,
},
["Enabled"] = {
1265393,
},
["Lil' Preyseeker"] = {
1265397,
},
["Emerge [DNT]"] = {
1265411,
},
["Grace Period [DNT]"] = {
1265414,
},
["Start Conversations [DNT]"] = {
1265415,
},
["Boss Timeline Preview Spell Loop"] = {
1265417,
},
["Note of Despair"] = {
1265418,
1265420,
1265469,
1265584,
},
["Notes of Despair"] = {
1265419,
},
["Dirge of Despair"] = {
1265421,
1265422,
1265424,
1265997,
1266638,
},
["Amplify"] = {
1265423,
},
["Discordant Beam"] = {
1265426,
1265427,
1265463,
1265464,
1265468,
1265585,
1266478,
1266481,
1266490,
1267142,
1281376,
},
["Cataloging Vehicle"] = {
1265428,
},
["Teleport to Start (2.5s Delay) [DNT]"] = {
1265430,
1266094,
1284705,
},
["Teleport to Start (Instant) [DNT]"] = {
1265460,
1266309,
},
["KC: At or Above 50% Bar Fill - Conditional [DNT]"] = {
1265466,
},
["At or Above 50% Bar Fill - Tracker [DNT]"] = {
1265467,
},
["Throw Oathstone Fragment"] = {
1265476,
},
["Halazzi's Fury"] = {
1265479,
1301600,
},
["[DNT] Talking Head: ZA Scenario C3 S1"] = {
1265480,
},
["Nature's Bloodthirst"] = {
1265481,
1265485,
},
["[DNT] Cancel Vehicle Aura"] = {
1265483,
},
["[DNT] Add \"Go Home\" Need"] = {
1265486,
},
["Spirit Flay"] = {
1265488,
1265495,
1265496,
1265501,
},
["[DNT] Add \"Close Up Shop\" need / advert"] = {
1265489,
},
["Skipping Oathstone"] = {
1265494,
},
["[DNT] Cosmetic - Ball & Chain (Inherit Alpha/Visuals)"] = {
1265498,
},
["[DNT] Force Reaction - Murlocs are Ambient"] = {
1265502,
},
["Grim Chorus"] = {
1265504,
1265505,
1265512,
1265519,
1265589,
1265689,
1267064,
1271666,
},
["[DNT] Attack Aura"] = {
1265507,
},
["Malignant Gleam"] = {
1265511,
},
["Permafrost Bauble"] = {
1265517,
},
["Assist Summoning"] = {
1265524,
},
["PH: Prop Hunt - 2 players"] = {
1265526,
},
["Ingenious Advice"] = {
1265528,
},
["Claim Essence"] = {
1265533,
1265535,
1267126,
1267135,
},
["[DNT] Add Checker"] = {
1265536,
},
["Trapping"] = {
1265538,
1265545,
1265552,
1265553,
1265554,
1265555,
},
["Beakflare"] = {
1265539,
},
["Blackening Wounds"] = {
1265540,
},
["Unending Misery"] = {
1265543,
},
["Predator Rush"] = {
1265544,
},
["Port Back to Silvermoon"] = {
1265546,
},
["Thrill of Blood"] = {
1265547,
},
["KC: Summoning Complete [DNT]"] = {
1265548,
},
["Brought to Light"] = {
1265549,
1265595,
},
["[DNT] Add Sit Advert"] = {
1265550,
},
["Stealing the Stash"] = {
1265562,
},
["Soulchained"] = {
1265563,
},
["[DNT]Arcane Hands"] = {
1265564,
},
["Relic-Taker's Courage"] = {
1265565,
},
["A Restless Soul"] = {
1265566,
},
["[DNT]Fire Orbs"] = {
1265567,
},
["[DNT] Dummy Aura, Bear"] = {
1265571,
},
["[DNT] Dummy Aura, Lynx"] = {
1265572,
},
["[DNT] Dummy Aura, Eagle"] = {
1265573,
},
["[DNT]Pyromancer Staff"] = {
1265576,
},
["[DNT] Brain Channel - Sleep Upper (5 mins/movement breaks)"] = {
1265592,
},
["[DNT] Brain Channel - Drink Coffee (5 mins/movement breaks)"] = {
1265596,
},
["Collect Visage of Akil'zon, Loa of Victory"] = {
1265622,
},
["Wisps"] = {
1265624,
1265885,
},
["Chosen of Frostbrood"] = {
1265630,
1265632,
1265633,
1265635,
1265637,
1265639,
1265640,
},
["[DNT] Void Portal Beam"] = {
1265638,
1265642,
1265643,
},
["Stunning Monologue"] = {
1265644,
},
["Empowering Altar"] = {
1265648,
1266357,
1277676,
},
["Artisan Alchemist's Moxie"] = {
1265667,
},
["Artisan Blacksmith's Moxie"] = {
1265668,
},
["Artisan Enchanter's Moxie"] = {
1265669,
},
["Artisan Engineer's Moxie"] = {
1265670,
},
["Artisan Jewelcrafter's Moxie"] = {
1265671,
},
["Artisan Leatherworker's Moxie"] = {
1265672,
},
["Artisan Scribe's Moxie"] = {
1265673,
},
["Artisan Tailor's Moxie"] = {
1265674,
},
["[DNT] Ooze Missile"] = {
1265747,
},
["[DNT] Advert: On The Roof"] = {
1265748,
},
["Summon: Nether Ray [DNT]"] = {
1265749,
1265752,
1266280,
1266281,
1266282,
1266283,
},
["[DNT] Sniping"] = {
1265750,
},
["[DNT] Brain Channel - Sweep Floor (short)"] = {
1265754,
},
["[DNT] Add \"To Sweep\" Need"] = {
1265755,
},
["[DNT] Move to Turret"] = {
1265758,
},
["Leaving Ritual"] = {
1265761,
},
["Credit Area Trigger Visual [DNT]"] = {
1265762,
},
["Rootstride"] = {
1265764,
},
["Embers of Nihilam"] = {
1265770,
1265772,
1265774,
},
["A Little Light(bloom) Gardening"] = {
1265773,
},
["Eyes of Antenorian"] = {
1265777,
},
["Frozen In Place"] = {
1265778,
},
["Leaving Ritual Site"] = {
1265782,
},
["Sanctum's Edict: Kill"] = {
1265783,
},
["Lucent Hawkstrider"] = {
1265784,
},
["Emerald Hawkstrider"] = {
1265785,
},
["Thalassian Skeleton Key"] = {
1265786,
1265906,
},
["Implacable Strikes"] = {
1265787,
1265794,
1265795,
},
["Curse of Exhaustion [NYI]"] = {
1265797,
},
["Blight of Weakness"] = {
1265799,
1271748,
1271798,
1271803,
},
["Tempered Steel"] = {
1265800,
},
["Frequent Traveler"] = {
1265801,
1271712,
},
["Shattering Stars"] = {
1265802,
},
["Gorefiend's Avarice [NYI]"] = {
1265803,
},
["Umbral Plume"] = {
1265805,
1265808,
1265809,
},
["Infernal Beneficiary"] = {
1265810,
1272114,
},
["Foul Mouth"] = {
1265813,
1307124,
},
["Artisan Herbalist's Moxie"] = {
1265814,
},
["Artisan Miner's Moxie"] = {
1265815,
},
["Improved Mortal Coil"] = {
1265816,
},
["Artisan Skinner's Moxie"] = {
1265817,
},
["Vengeful Beast"] = {
1265818,
},
["Decrease Blessing by 1 [DNT]"] = {
1265821,
},
["[DNT] Void Power Credit - T1"] = {
1265824,
1265837,
},
["Star Salvo"] = {
1265826,
},
["[DNT] Void Essence Tracker"] = {
1265827,
},
["Arcane Arteries"] = {
1265829,
},
["[DNT] Void Power Credit - T2"] = {
1265838,
1265846,
},
["[DNT] Flower Bloom Trigger"] = {
1265845,
},
["Blossoming"] = {
1265852,
},
["Empower Altar"] = {
1265853,
},
["[DNT] Summon Beach Chair"] = {
1265858,
},
["Frigid Resolve"] = {
1265859,
},
["Frigid Hunger"] = {
1265860,
},
["Gravedigger"] = {
1265861,
1265862,
1265863,
1265935,
1279356,
},
["[DNT] Kill Credit: Fallow Altar"] = {
1265865,
},
["Azure Sweep"] = {
1265867,
1265871,
1265872,
1279796,
},
["Plague Infusion"] = {
1265869,
},
["[DNT] Altar Name Override"] = {
1265870,
},
["[DNT] Hover Anim Replacement"] = {
1265874,
},
["Horizontal Beam Cosmetic [DNT]"] = {
1265879,
},
["Echo of Sargeras"] = {
1265884,
1277879,
},
["[DNT] Inside Area Emberdawn"] = {
1265898,
},
["Suspend Demon"] = {
1265900,
},
["Spellfists"] = {
1265910,
1265912,
1265914,
},
["[dnt] Channel: Fire Beam to Target"] = {
1265917,
},
["Scoundrel Strike"] = {
1265918,
},
["Cosmetic - Attack1H (Target Hit)"] = {
1265923,
},
["Reclaimed Spirit"] = {
1265928,
},
["Flayed Spirit"] = {
1265929,
},
["Palmed Bullets"] = {
1265931,
},
["Deathly Blows"] = {
1265932,
},
["[DNT] Combine"] = {
1265934,
},
["Enchant Decoy"] = {
1265936,
},
["[dnt] Shadow Stuns Nearby Trolls"] = {
1265937,
},
["Vision of Nihilam"] = {
1265939,
},
["Nether Entropy"] = {
1265941,
},
["Flourishing Stride"] = {
1265942,
1265943,
},
["Telogrus Rift - Wrap Up [DNT]"] = {
1265944,
},
["Let Terror Reign"] = {
1265949,
},
["Banner of Lore"] = {
1265951,
},
["Potent Powder"] = {
1265952,
},
["Raging Spirits"] = {
1265958,
1265962,
1266022,
1266023,
1266027,
},
["Ride or Die!"] = {
1265959,
},
["Snap Out Of It!"] = {
1265965,
},
["Awaken the Ancient of Lore"] = {
1265966,
},
["Enchanted Decoy"] = {
1265967,
},
["Distorted Memory"] = {
1265969,
},
["Throw Ingredients"] = {
1265970,
1265972,
},
["Unholy Armaments"] = {
1265971,
},
["Nalorakk Smash"] = {
1265974,
1266053,
1266054,
},
["Enchanted Retaliation"] = {
1265976,
},
["Hole Destruction"] = {
1265978,
},
["[DNT] Remove Need after 5 sec- Setup Shop"] = {
1265986,
},
["[DNT] Remove Need- Setup Shop"] = {
1265987,
},
["Open L'ura's Door Conversation V2"] = {
1265988,
},
["Revitalizing Voodoo Totem"] = {
1265990,
},
["Essence Well"] = {
1265993,
},
["[DNT]L'ura's Shield"] = {
1265995,
},
["[DNT]Alleria Jump Charge"] = {
1265998,
},
["Siphon Void"] = {
1265999,
1266000,
},
["Symphony of the Eternal Night"] = {
1266003,
1266004,
1266005,
1266006,
},
["[DNT] Altars Empowered"] = {
1266010,
},
["Thorn Tangle"] = {
1266013,
},
["[DNT] Baby Grovecrawler Interact"] = {
1266018,
},
["Alnmoth Swarm"] = {
1266020,
1266025,
1266038,
1266074,
1266342,
1269347,
},
["[dnt] Missiles to targets"] = {
1266039,
1266264,
},
["Place Felwyrm Core"] = {
1266040,
},
["[DNT] Void Jelly Ping"] = {
1266041,
},
["Infuse Fel Magic"] = {
1266043,
1266052,
},
["12.0 Devourer - LLS - Q04a/Q04b - Start Event Send [DNT]"] = {
1266051,
},
["[DNT] Radooni - Spears"] = {
1266055,
},
["Stalk and Strike"] = {
1266069,
},
["Root of War destroyed"] = {
1266071,
},
["Heal Modifiers"] = {
1266076,
},
["Baby Grovecrawler"] = {
1266080,
},
["Spawning Warbud"] = {
1266087,
},
["[DNT] First Area Complete"] = {
1266093,
1284584,
},
["[DNT] Second Area Complete"] = {
1266095,
},
["[DNT] Trigger Convo for Unowned Plot"] = {
1266097,
},
["Reassuring..."] = {
1266098,
},
["Uprooting"] = {
1266106,
},
["Star the Lucky Dragon"] = {
1266115,
},
["Displacement Portal"] = {
1266117,
},
["[dnt] On approach start convo"] = {
1266118,
},
["[DNT] Spectral Slash Immunity"] = {
1266120,
},
["Armored Outburst"] = {
1266125,
},
["Midnight's Command"] = {
1266126,
},
["[DNT] Phase Extension"] = {
1266136,
},
["Regenerative Speed"] = {
1266139,
},
["Cosmetic - Pandaren Drink PA Gourd - Sit Ground"] = {
1266140,
},
["Venom of Vulnerability"] = {
1266142,
},
["Opportune Carve"] = {
1266143,
1280041,
},
["Eating Soup NO SOUND"] = {
1266144,
},
["Gummi the Glow Wyrm"] = {
1266148,
},
["Surrendering to the Hunt"] = {
1266149,
},
["Curse of Inevitability"] = {
1266153,
1266154,
},
["[DNT] 20s to full Energy"] = {
1266157,
},
["Awakening the Ancient of War"] = {
1266161,
},
["Surrendering to War"] = {
1266172,
},
["Surrendering to the Flame"] = {
1266173,
},
["Surrendering to Victory"] = {
1266174,
},
["[DNT] Loa Barrier Impact"] = {
1266177,
},
["Pangolin"] = {
1266184,
},
["[DNT] Lorewalking Teleport to Base - Elves End"] = {
1266187,
},
["Tearing"] = {
1266190,
},
["Lynx"] = {
1266197,
},
["Battle Tenders"] = {
1266206,
1266215,
1266239,
},
["Collect Valdrakken Bookcase"] = {
1266209,
},
["Venomous Gladiator's Goredrake"] = {
1266211,
},
["Twilight's Call"] = {
1266213,
},
["Forced Evolution"] = {
1266217,
1266218,
},
["[DNT] Teleport + Dissolve Cosmetic"] = {
1266225,
1272899,
},
["[DNT] HVT"] = {
1266228,
},
["Lightbloom Sprouts"] = {
1266230,
},
["[DNT] Flak Missile 01"] = {
1266233,
},
["Counterfeit Mage's Staff"] = {
1266234,
},
["[DNT] Flak Missile 02"] = {
1266236,
},
["Cosmetic - Counterfeit Staff Spawn"] = {
1266237,
},
["Freight Explosion"] = {
1266241,
1266250,
1269261,
},
["[DNT] Flak Missile 03"] = {
1266242,
},
["Displaced Sunwhisker"] = {
1266243,
},
["[DNT] Third Area Complete"] = {
1266244,
},
["Blossomed"] = {
1266247,
},
["Savage Crimson Battle Turtle"] = {
1266248,
},
["Weakened Gravity"] = {
1266252,
},
["[DNT] Phantom Despawn Ping"] = {
1266256,
},
["Heaven's Glaive"] = {
1266257,
1266591,
1266592,
},
["[DNT] Stormarion Supplies Cosmetic"] = {
1266258,
},
["12.0 Devourer - LLS - Q06 - Leona Returns Conversation + Scene"] = {
1266259,
},
["[DNT] Bubbles Jr Jump"] = {
1266260,
},
["Awakening the Ancient Protector"] = {
1266261,
},
["[DNT] Bubbles Trigger Stalker Aura"] = {
1266262,
},
["[DNT][No need sound]Shark edge glow"] = {
1266263,
},
["[DNT] Enemy Glow"] = {
1266265,
},
["[DNT] Summon Entity"] = {
1266266,
},
["[dnt] Shadow Channeling / Precast"] = {
1266269,
},
["Skybridge Air Defense (DNT)"] = {
1266276,
1266277,
1266279,
},
["[DNT] Summon Picker"] = {
1266278,
},
["[DNT] Entity"] = {
1266284,
},
["Focused Ire"] = {
1266296,
},
["Rogue Power Bar (Cosmetic)"] = {
1266297,
},
["[DNT][have water visual]Water"] = {
1266298,
},
["Fanatical Inspiration"] = {
1266299,
},
["Fanatically Inspired"] = {
1266300,
},
["Squeaking"] = {
1266305,
},
["[dnt] Spell Barrier"] = {
1266310,
},
["[DNT] Bubbles Jr Teleport"] = {
1266311,
},
["[DNT][No visual] Inside land no Bite"] = {
1266312,
},
["Burn It Out"] = {
1266316,
1266618,
},
["[DNT]Alleria Blasts Door"] = {
1266317,
},
["Unfettered"] = {
1266318,
},
["Feral Assault"] = {
1266319,
1266321,
},
["Repelling Thorns"] = {
1266320,
1266322,
},
["Rung [DNT]"] = {
1266323,
},
["Remorseless"] = {
1266328,
},
["Soul Splitter"] = {
1266330,
},
["Echoing Voidburst"] = {
1266333,
1266338,
1266341,
},
["[DNT] Prop Hunt: Spellbreaker Outfit"] = {
1266335,
},
["Claim Spirits"] = {
1266337,
1266848,
},
["Ankle Rip"] = {
1266343,
},
["Displaying"] = {
1266346,
},
["Fungal Mallet"] = {
1266347,
},
["Claimed Spirit"] = {
1266350,
},
["Singularity Coils"] = {
1266351,
1266354,
1266355,
},
["[DNT] Prop Hunt: Remove  Outfit"] = {
1266356,
},
["[DNT] Prop Hunt: Spellbreaker Aura"] = {
1266360,
},
["The Cradle - Boundary Catcher - Caught 01 - Start of the Set [DNT]"] = {
1266361,
},
["The Cradle - Boundary Catcher - Caught 02 - Fade to White"] = {
1266362,
},
["The Cradle - Boundary Catcher - Caught 03 - Teleport [DNT]"] = {
1266363,
},
["[DNT] Prop Hunt: Mage-Hunter Aura"] = {
1266365,
},
["[DNT] Prop Hunt: Mage-Hunter Outfit"] = {
1266367,
},
["[DNT] Bubbles Splash"] = {
1266368,
},
["Eagle"] = {
1266371,
},
["[DNT] Prop Hunt: Arcane Ranger Aura"] = {
1266376,
},
["[DNT] Prop Hunt: Arcane Ranger Outfit"] = {
1266377,
},
["Loa Winds"] = {
1266379,
},
["[DNT] Bubbles Jr RP Event"] = {
1266384,
},
["Increase Ingredient Count by 1 + Roll Another Task [DNT]"] = {
1266385,
},
["Skullhunt"] = {
1266390,
1266391,
1266396,
},
["AI Cast AoE 8 yd in front of caster"] = {
1266392,
},
["Permanent Feign Death (Desaturate, Necro Dissolve)"] = {
1266393,
},
["Sacred Text"] = {
1266394,
},
["Anasterian's Book of Law"] = {
1266400,
1266410,
},
["Grabbed!"] = {
1266402,
1266409,
1266466,
1266506,
1266519,
1266525,
1277195,
1284127,
},
["Nullify Oath"] = {
1266405,
},
["Time Flies"] = {
1266406,
1266411,
1266414,
1266415,
1266528,
1277281,
1277283,
1277286,
1277291,
},
["Text Ignite"] = {
1266407,
},
["[DNT]Cosmic LT Murloc powerful"] = {
1266408,
},
["[DNT] Conduit FX"] = {
1266418,
1266421,
1266432,
1266433,
},
["Reset Ingredient Count [DNT]"] = {
1266419,
},
["Complete Ingredients Task - Cast All [DNT]"] = {
1266420,
},
["Teleport from the Cloak & Capture Training Tower"] = {
1266422,
},
["See Anasterian's Book of Law"] = {
1266423,
},
["Collect Large Razorwind Farmer's Hay Pile"] = {
1266426,
},
["Collect Razorwind Farmer's Hay Pile"] = {
1266427,
},
["Collect Small Razorwind Farmer's Hay Pile"] = {
1266428,
},
["Teleport to the Cloak & Capture Training Tower"] = {
1266429,
},
["Increase Blessing by 5 [DNT]"] = {
1266434,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy07.m2"] = {
1266439,
},
["Collect Visage of Nalorakk, Loa of War"] = {
1266440,
},
["Collect Visage of Halazzi, Loa of the Hunt"] = {
1266441,
},
["Collect Visage of Jan'alai, Loa of Fire"] = {
1266442,
},
["Collect [DNT] [AUTOGEN] 12PH_Leg_6HU_BLACKSMITH_FORGE03.m2 - DUPLICATE do not use"] = {
1266443,
},
["Nova Test - KM"] = {
1266444,
},
["[DNT]Dissolve In"] = {
1266445,
},
["[DNT]Portal Visual"] = {
1266446,
},
["[DNT]Boss 2 Visual Channel"] = {
1266447,
1266448,
},
["Rending Void"] = {
1266449,
1266450,
},
["[DNT]Void Hunter Death Missiles"] = {
1266452,
1266454,
1266455,
},
["[DNT] Ritual Circle Drawing - 02"] = {
1266458,
},
["[DNT] Ritual Circle Drawing - 03"] = {
1266460,
},
["[DNT] Ritual Circle Drawing 02"] = {
1266461,
},
["[DNT] Ritual Circle Drawing 03"] = {
1266462,
},
["[DNT] Ritual Circle Complete Visual"] = {
1266465,
},
["[DNT] Void Bombardment"] = {
1266469,
},
["Presenting the Crown"] = {
1266470,
},
["Finish"] = {
1266472,
1285472,
},
["Flanking Spear"] = {
1266480,
1266485,
1267183,
1267186,
1267200,
},
["[DNT] Cosmetic Summoning"] = {
1266482,
},
["Summoning Complete [DNT]"] = {
1266487,
},
["The Summoning"] = {
1266489,
},
["Wind Trap"] = {
1266491,
},
["Wings of Wrath"] = {
1266493,
},
["Soul Cleanse"] = {
1266496,
1266617,
},
["First In, Last Out"] = {
1266497,
1266619,
},
["Blessing Increase to Taplist [DNT]"] = {
1266504,
},
["Eye of Midnight"] = {
1266505,
},
["Egg"] = {
1266507,
1290738,
},
["[dnt] Idago dressing"] = {
1266518,
},
["[DNT] Flag Decor Tracking"] = {
1266522,
},
["Loa Burns"] = {
1266523,
},
["Predator's Speed"] = {
1266524,
},
["Gift of Oddsight"] = {
1266536,
},
["[DNT] Sniper Scope Visual"] = {
1266539,
1266540,
},
["Kaheti Predator's Assortment"] = {
1266541,
},
["12.0.5 Prop Hunt - Silvermoon SW - LFG NPC - Battlefield - (Group Finder LFG)"] = {
1266547,
},
["Cheer for Ani... Again!"] = {
1266551,
},
["Drake Kebab Platter"] = {
1266555,
},
["Cheer Ani On - O2 - EAB - [DNT]"] = {
1266556,
},
["PH: Prop Hunt - ANY players"] = {
1266557,
},
["Hungry Human's Platter"] = {
1266560,
},
["Mushan Dumpling Stack"] = {
1266563,
},
["[DNT] Summon Sparring Partner"] = {
1266564,
1266588,
},
["Mind Melt"] = {
1266566,
},
["[DNT] Clear Hole 1"] = {
1266567,
},
["[DNT] Ping Past Amani"] = {
1266569,
},
["Nullscatter"] = {
1266570,
},
["[DNT] Clear Hole 2"] = {
1266575,
},
["[DNT] Clear Hole 3"] = {
1266576,
},
["Anim Replace - Force Walk Var 1"] = {
1266577,
},
["Cloudborn Razorwing"] = {
1266579,
},
["Collect Brazier of Elune"] = {
1266581,
},
["Collect Cartel Collector's Cage"] = {
1266582,
},
["Collect Arathi Bartender's Shelves"] = {
1266583,
},
["Collect Replica Libram of the Dead"] = {
1266585,
},
["[DNT] Cancel Sparring Partner Aura"] = {
1266589,
},
["Linda the Lucky"] = {
1266590,
},
["Prop Hunt - Tutorial - Become a Chair 00"] = {
1266594,
},
["Worldsoul Fade"] = {
1266596,
},
["[DNT] Zul'jan Speaks"] = {
1266601,
},
["Jan'alai Burns"] = {
1266602,
},
["Dawnslayer's Dance"] = {
1266603,
1266607,
1266609,
},
["Housing - Camera (DNT)"] = {
1266605,
1266606,
},
["Wind Serpent"] = {
1266610,
},
["Adding Fragments"] = {
1266611,
},
["Unblessed"] = {
1266612,
},
["Akil'zon's Aid"] = {
1266613,
},
["Bridge Power"] = {
1266614,
},
["Jan'alai's Aid"] = {
1266615,
},
["Has Dagger"] = {
1266630,
1266635,
},
["[DNT] Zul'jan Clue"] = {
1266631,
},
["[DNT] Egg Clue"] = {
1266632,
},
["[DNT] Village Clue"] = {
1266633,
},
["[DNT] Create Dagger"] = {
1266634,
},
["[DNT] Push Loot and Raise Dagger"] = {
1266637,
},
["[DNT] Ping Child"] = {
1266639,
},
["Shattering Shot"] = {
1266643,
1266649,
},
["[DNT] Brain Channel - Standing, Inspecting, Thinking"] = {
1266645,
},
["[DNT] Brain Channel - Standing, Inspecting, Thinking (Short)"] = {
1266646,
},
["Maella's Stormarion Core"] = {
1266654,
},
["[DNT] Create Cores"] = {
1266655,
},
["[DNT] Void Mortar"] = {
1266657,
1266658,
1278083,
1278084,
},
["Take Soul"] = {
1266673,
},
["Fuel Ritual"] = {
1266674,
},
["Fish Missle"] = {
1266678,
},
["Forgotten Spirit"] = {
1266679,
1266688,
},
["Alnscorned Essence"] = {
1266687,
},
["Prop Hunt - Quest Choice - Spellbreaker"] = {
1266689,
},
["Sunwell Egg"] = {
1266695,
1266795,
1266798,
1266807,
1266880,
},
["[DNT] 11.2.7 Housing - Sound Squisher - Game Object - RTPC Aura"] = {
1266699,
1277476,
1282270,
},
["Sanguine Harrower"] = {
1266700,
},
["Alnscorned Manifestation"] = {
1266701,
},
["Voidbound Stormray"] = {
1266702,
},
["Lab-Grown Stormray"] = {
1266703,
},
["12.0 Delves - TwilightsBlade02 - V02 - Lever: Despawn Invis Wall (Hufton)"] = {
1266705,
},
["Haunting Remains"] = {
1266706,
},
["Enchanted Tutorial Decoy Found"] = {
1266707,
},
["Enchanted Tutorial Decoy"] = {
1266708,
},
["Fearful Ritual Mask"] = {
1266709,
1266710,
1266730,
1266731,
},
["Mirrored Rend"] = {
1266713,
1269218,
1269220,
1271955,
1271956,
1282791,
},
["Silent Sanctuary"] = {
1266719,
1266720,
},
["Clear Skies"] = {
1266721,
},
["Collect Kobold Trassure Pile"] = {
1266725,
},
["Collect Maldraxxian Runic Tablet"] = {
1266726,
},
["Collect Gob-chanical Trash Heap"] = {
1266727,
},
["Collect Red Razorwind Paintbrush"] = {
1266728,
},
["Collect Dry Razorwind Grass Patch"] = {
1266729,
},
["Stillstep Coil"] = {
1266733,
},
["Serene Surge"] = {
1266734,
1266735,
},
["Back to Waiting Room (Root)"] = {
1266737,
},
["Vital Clarity"] = {
1266748,
},
["[DNT] Carry Box"] = {
1266750,
},
["Congratulations"] = {
1266755,
},
["Roars"] = {
1266759,
},
["Song"] = {
1266760,
},
["Melancholy"] = {
1266761,
},
["Assistant Botanist Leafy"] = {
1266770,
},
["Spiritually Exhausted"] = {
1266775,
},
["Void Imagery"] = {
1266776,
},
["Equip Glaive - Leona as Trainer [DNT]"] = {
1266788,
},
["Void Scavengers"] = {
1266796,
},
["Through the Felvine"] = {
1266799,
},
["Alzzin's Iniquity"] = {
1266803,
},
["Devil Fruit"] = {
1266805,
},
["Light Siphon"] = {
1266808,
1266809,
1266810,
1266897,
},
["Mist Caller"] = {
1266811,
},
["RP Chat Bubble on Liadrin [DNT]"] = {
1266813,
},
["Repurposed Plunder"] = {
1266815,
1266817,
},
["Death Defiance"] = {
1266818,
},
["Death Notes"] = {
1266819,
},
["Gathering Light"] = {
1266820,
1296952,
},
["Blistereel Boar"] = {
1266826,
},
["Chisel Work [DNT]"] = {
1266829,
},
["Collect Alliance Doormat"] = {
1266832,
},
["Collect Horde Doormat"] = {
1266833,
},
["Perturbed Sporebat"] = {
1266834,
},
["Voidlight Infusion"] = {
1266839,
},
["Hasten Doom"] = {
1266843,
1266844,
},
["Harrowtongue's Curse"] = {
1266846,
},
["Decrease Blessing by 5 [DNT]"] = {
1266863,
},
["Uneasily Opening..."] = {
1266864,
1266867,
},
["Collect Uncrowned Market Stall"] = {
1266882,
},
["Overwhelming Shadows"] = {
1266883,
},
["Loa Flames"] = {
1266885,
1267031,
1267198,
1273042,
1273313,
1276197,
1276203,
},
["Collect Miniature Replica Dark Portal"] = {
1266894,
},
["Taking treasures away"] = {
1266895,
},
["Stellar Implosion"] = {
1266898,
1266903,
},
["Dawn Crystals"] = {
1266945,
},
["[DNT] Harmony"] = {
1266949,
},
["[DNT] Discord"] = {
1266950,
},
["[DNT] Cheat"] = {
1266951,
},
["[DNT] Begin"] = {
1266952,
},
["[DNT] Next"] = {
1266953,
1266954,
},
["Boon of Possibilities"] = {
1266962,
1279742,
},
["Critical Boon"] = {
1266965,
},
["Boon of Haste"] = {
1266966,
},
["Boon of Mastery"] = {
1266967,
},
["[DNT] Secret"] = {
1266968,
},
["Boon of Versatility"] = {
1266969,
},
["Boon of Power"] = {
1266972,
1279740,
1279753,
},
["Boon of Potency"] = {
1266974,
1279746,
},
["Shadowflame Remnant"] = {
1266976,
},
["Boon of Temperance"] = {
1266977,
1279741,
},
["Tenebrous Harrower"] = {
1266980,
},
["Arcane Launch"] = {
1266981,
},
["Ghostly Scream"] = {
1266989,
},
["Arboreal Pseudoshell"] = {
1266993,
},
["Salvaged Salvo"] = {
1266994,
1266996,
1266999,
1267000,
},
["Cabbage Pseudoshell"] = {
1266997,
},
["Bursting Tentacles"] = {
1267001,
1267013,
},
["Lavender Pseudoshell"] = {
1267002,
},
["Precision Strikes"] = {
1267003,
},
["Accented Pseudoshell"] = {
1267004,
},
["[DNT] Razorgrin Hop"] = {
1267006,
},
["Into Shadow"] = {
1267009,
1267012,
1267021,
},
["Ensemble: Earthwarden's Battlegear"] = {
1267011,
},
["Potion Tray [DNT]"] = {
1267015,
},
["Stormstream Totem"] = {
1267016,
1267068,
1267089,
1267093,
1267120,
1267745,
1267765,
},
["Decimus' Blessing"] = {
1267017,
},
["Tranquilizing Dart"] = {
1267019,
},
["[DNT] Bonus Larg Material"] = {
1267022,
},
["[DNT] Necro Buff Visible"] = {
1267023,
},
["[DNT] Abandon Vehicle - Self"] = {
1267025,
},
["Call The Grove"] = {
1267029,
},
["Blinding Darkness"] = {
1267033,
},
["Boon of Vitality"] = {
1267036,
1279745,
1279748,
1279750,
},
["[DNT] Large traveler trigger controller"] = {
1267037,
},
["Boon of Fortitude"] = {
1267038,
1279744,
1279751,
},
["Arsenal: Lost Plunder Key"] = {
1267040,
},
["Crimson Blessing"] = {
1267041,
1272710,
},
["Arsenal: Found Plunder Key"] = {
1267043,
},
["Zealot's Surge"] = {
1267047,
},
["Fidoficus"] = {
1267050,
},
["Conditional Emote - Wind Channel [DNT]"] = {
1267054,
},
["Sentinel's Blessing"] = {
1267055,
1267063,
1268669,
1272713,
},
["Ensemble: Druid of the Shadowflame"] = {
1267056,
},
["[DNT] [No Visual]Murloc move to point 01"] = {
1267069,
},
["[DNT] [No Visual]Murloc move to point 02"] = {
1267072,
},
["[DNT] [No Visual]Murloc move to point 03"] = {
1267074,
},
["[DNT] Health Bar Aura A"] = {
1267083,
},
["[DNT] [No Visual]Murloc move to point 04"] = {
1267084,
},
["Void Guillotine"] = {
1267085,
1267086,
1267087,
},
["Bubbly Snapling"] = {
1267090,
},
["[DNT] Health Bar Aura A, Stack Decrease"] = {
1267092,
},
["Shine Torch"] = {
1267094,
1267095,
},
["[DNT] Health Bar Aura B"] = {
1267101,
},
["[DNT] Health Bar Aura B, Stack Decrease"] = {
1267102,
},
["Brown Dye Pigment"] = {
1267108,
1269235,
},
["Conditional Emote - Loot [DNT]"] = {
1267116,
},
["Breath of Jan'alai"] = {
1267123,
1269342,
1273039,
1273040,
1275803,
1275804,
1288314,
1306269,
1308728,
1308824,
},
["Unusually-Sized Parasite"] = {
1267125,
},
["Uplift Spirit - Ping Whirlwind [DNT]"] = {
1267128,
},
["Uplift Spirit"] = {
1267129,
},
["Uplifting Spirit"] = {
1267131,
},
["Suppression [DNT]"] = {
1267132,
},
["Doom Slam"] = {
1267136,
1267137,
1267138,
},
["Uplifted Spirit Name Override [DNT]"] = {
1267144,
},
["Uplifting Spirit Jump to Dest [DNT]"] = {
1267147,
},
["[DNT] Teleporting"] = {
1267148,
1267153,
1267156,
},
["Parked"] = {
1267149,
},
["[DNT] Summon Bunny"] = {
1267150,
},
["PLACEHOLDER"] = {
1267157,
},
["Necrotic Strikes"] = {
1267161,
1307112,
},
["Sporebloom"] = {
1267162,
1267173,
1267185,
1267188,
1267197,
1267223,
1269271,
1270086,
1270089,
1277383,
1286094,
1286097,
1286318,
1286320,
},
["[DNT] Dissolve In/Out"] = {
1267175,
1285199,
},
["Event Push + Visual [DNT]"] = {
1267177,
},
["Writhing Umbra"] = {
1267178,
1267180,
1267181,
1267184,
},
["[dnt] A Voice Inside: Voidcaster Ping Cosmo Corpses"] = {
1267179,
},
["Toxic Stiletto"] = {
1267182,
},
["[DNT] Randomizer: Set 3 DataElements"] = {
1267187,
},
["[DNT]Shock cosmic Anim"] = {
1267190,
},
["Voidclaw Rampage"] = {
1267191,
1267195,
1267196,
},
["Glory of the Vanguard"] = {
1267203,
1267211,
1267215,
1267228,
1269142,
1269175,
1307639,
},
["Hobbled"] = {
1267205,
1267213,
1267226,
1300938,
},
["Strike from Above"] = {
1267206,
},
["Quick Fingers"] = {
1267210,
},
["Uplifted Spirit Apply Area Trigger [DNT]"] = {
1267214,
},
["Eel Expulsion"] = {
1267217,
},
["Shell Wall"] = {
1267218,
},
["Spormilian"] = {
1267219,
},
["Danger Sense"] = {
1267220,
},
["Shrieking Eel"] = {
1267221,
},
["Shade Cleave"] = {
1267225,
1267227,
1268873,
},
["[DNT]Shark eat the murloc"] = {
1267310,
},
["Collect Draenei Crystal Chandelier"] = {
1267636,
},
["Mirrored Strikes"] = {
1267744,
1267816,
},
["Deepening Temptation"] = {
1268058,
},
["Clear all Tasks [DNT]"] = {
1268366,
},
["Increase Blessing by 10 [DNT]"] = {
1268404,
},
["Collect Ornate Cosmic Rug"] = {
1268653,
},
["Collect Lush Telogrus Carpet"] = {
1268654,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Decor_Rugs03.m2"] = {
1268655,
},
["Collect Riftstone"] = {
1268656,
},
["Collect Entropic Illuminant"] = {
1268657,
},
["Collect Haranir Preserving Agents"] = {
1268658,
},
["Burst Shot"] = {
1268660,
1269076,
1269078,
},
["Black Dye Pigment"] = {
1268662,
1269228,
},
["Enraged Renewal"] = {
1268663,
},
["Pigment Projector"] = {
1268664,
1268675,
1268683,
},
["[DNT] Locked"] = {
1268665,
},
["Holding"] = {
1268667,
},
["Pigment Powerslide"] = {
1268668,
},
["Sentinel's Halo"] = {
1268672,
},
["[DNT] Collision Sphere"] = {
1268676,
},
["Veiled Blessing"] = {
1268677,
1268680,
1268681,
1268682,
1272711,
},
["Stormswell"] = {
1268684,
},
["[DNT] Wagon Seats"] = {
1268685,
},
["Sporbie"] = {
1268686,
},
["Ominous Domanus"] = {
1268687,
},
["Nibblesworth"] = {
1268690,
},
["[DNT] Decay Ent Cosmetic Belch"] = {
1268692,
1268694,
},
["Kreepah'zoyd"] = {
1268693,
},
["Blitzcreek"] = {
1268696,
},
["[DNT] Double Charge Template"] = {
1268697,
1268714,
1268744,
1269080,
},
["Ziorg'pharon"] = {
1268698,
},
["Alnmoth Storm"] = {
1268699,
1268731,
1268741,
1268898,
1268933,
1268986,
1269338,
1279971,
1279972,
1279973,
1283713,
1283716,
1283717,
1283993,
},
["Zul'jarra's Aid"] = {
1268700,
},
["[DNT][No Visual]Check all adds die or not"] = {
1268701,
},
["Hexed Bunny"] = {
1268704,
},
["Masterful Call"] = {
1268705,
},
["[DNT] Enter Public Transit vehicle"] = {
1268706,
},
["Diabolic Oculi"] = {
1268709,
},
["Insidious Gloom"] = {
1268711,
},
["Looks That Kill"] = {
1268713,
},
["Mind's Eyes"] = {
1268716,
1269879,
},
["Lost Star"] = {
1268718,
},
["[DNT] Cosmetic Rutaani BREATH Beam Channel"] = {
1268727,
},
["Task Complete - TT01 [DNT]"] = {
1268747,
},
["Unsafe"] = {
1268749,
},
["Pink Candlelight Kobold Romper"] = {
1268750,
},
["Soul Power Begins to Accumulate [DNT]"] = {
1268752,
},
["Blue Candlelight Kobold Romper"] = {
1268755,
},
["Brown Candlelight Kobold Romper"] = {
1268756,
},
["Spirit Explosion and Projectile Send [DNT]"] = {
1268760,
},
["Tan Candlelight Kobold Romper"] = {
1268764,
},
["Spirit Missile - Cosmetic"] = {
1268766,
},
["White Dye Pigment"] = {
1268770,
1269227,
},
["[DNT] The Pale Eye VFX"] = {
1268771,
},
["Shade Bound"] = {
1268772,
},
["Bouncy Mushroom"] = {
1268773,
},
["Pocket Mushroom Jump Pad"] = {
1268782,
},
["[DNT] Void Supplies Cosmetic"] = {
1268783,
},
["Channeling Strength"] = {
1268784,
},
["Egg Stop"] = {
1268806,
},
["Emperor's Elixir"] = {
1268807,
},
["Fantastical Goblin Waveshredder"] = {
1268809,
},
["[DNT] Prop Hunt - Barker Transform - Chair"] = {
1268811,
},
["[dnt] Void Precast and Missiles"] = {
1268814,
},
["[DNT] Egg Shell"] = {
1268816,
},
["Misty Coalescence"] = {
1268817,
},
["[dnt] 12.0 Z4 - Local 07 - Q03 - Periodic Missiles"] = {
1268820,
},
["(DNT) World Quests and Capstones"] = {
1268823,
},
["Skywall [DNT]"] = {
1268824,
},
["Eredar Customization"] = {
1268825,
},
["Allied Races"] = {
1268829,
},
["(DNT) Arcantina"] = {
1268830,
},
["Ensemble: Pristine Draconic Scholar's Finery"] = {
1268831,
},
["Ballista Visual (DNT)"] = {
1268833,
},
["(DNT) Housing"] = {
1268834,
},
["Ensemble: Winter's Dreaming Garb"] = {
1268835,
},
["[DNT] Destroy Weapon Cosmetic"] = {
1268836,
},
["Voidshield Repulsion"] = {
1268837,
},
["Collect Embossed Sin'dorei Fur Rug"] = {
1268842,
},
["Collect Ensorcelled Broom"] = {
1268843,
},
["Collect Gilded Silvermoon Anvil"] = {
1268844,
},
["Collect Masterwork Crafting Hammer"] = {
1268845,
},
["Collect Hearthlight Armillary"] = {
1268846,
1280666,
},
["Collect Shining Sin'dorei Hourglass"] = {
1268847,
},
["Collect Font of Gleaming Water"] = {
1268848,
},
["Collect Ornamental Silvermoon Hanger"] = {
1268849,
},
["Collect Gilded Silvermoon Hanger"] = {
1268850,
},
["Collect Animated Sin'dorei Pick"] = {
1268851,
},
["Collect Animated Sin'dorei Hammer"] = {
1268852,
},
["Collect Ren'dorei Anvil"] = {
1268853,
},
["Collect Tenebrous Ren'dorei Armillary"] = {
1268855,
},
["Collect Dark Void Inkwell"] = {
1268856,
},
["Collect Cosmic Void Ashwell"] = {
1268857,
},
["Collect Floating Void-Touched Tome"] = {
1268858,
},
["Collect Ren'dorei Stargazer"] = {
1268859,
},
["Collect Void Elf Table"] = {
1268860,
},
["Collect Void Elf Round Table"] = {
1268861,
},
["Collect Ren'dorei Postal Repository"] = {
1268862,
},
["Collect Brilliant Phoenix Harp"] = {
1268863,
},
["Collect Spellbound Tome of Thalassian Magics"] = {
1268864,
},
["Collect Bejeweled Sin'dorei Lyre"] = {
1268865,
},
["Collect Cosmic Kettle"] = {
1268866,
},
["Collect Cosmic Chalice"] = {
1268867,
},
["Improved Snaring"] = {
1268868,
},
["[DNT] Destroy PortalCosmetic"] = {
1268869,
},
["[DNT] Trigger Blocker"] = {
1268872,
},
["[DNT] Precast Initiated Post-Cast Idle"] = {
1268874,
},
["[DNT] Memory 01 Active"] = {
1268878,
},
["Improved Defy Fate"] = {
1268881,
},
["[DNT] Kill Credit - Recharging Totem"] = {
1268882,
},
["Ensemble: Razorscale Pauldrons"] = {
1268883,
},
["Manifested Avarice"] = {
1268884,
1269050,
},
["KCP: Collect Tools [DNT]"] = {
1268888,
},
["Shared Vessel"] = {
1268889,
},
["Scent of the Void"] = {
1268891,
},
["KCP: Collect Spare Wood [DNT]"] = {
1268893,
},
["Pulling Supplies"] = {
1268895,
1268923,
},
["[DNT] Kill Credit - Conversation"] = {
1268899,
},
["[DNT] Cosmetic Flamethrower Ready"] = {
1268910,
},
["[DNT] Memory 02 Active"] = {
1268912,
},
["[DNT] Memory 03 Active"] = {
1268914,
},
["[DNT] Memory 04 Active"] = {
1268915,
},
["Delver's Arcane Golem"] = {
1268919,
},
["Silvermoon's Arcane Defender"] = {
1268924,
},
["Elven Arcane Guardian"] = {
1268926,
},
["Void Pylon"] = {
1268928,
},
["Cosmic Screech"] = {
1268948,
1270341,
},
["Arcanovoid Construct"] = {
1268949,
},
["Bask in the Twilight"] = {
1268950,
},
["Crack Visual Aura"] = {
1268951,
},
["Twilights Embrace"] = {
1268956,
1268960,
},
["Supply Pull Complete"] = {
1268962,
},
["[DNT] Summon Dancer"] = {
1268966,
1268967,
},
["[DNT] Hide Helm"] = {
1268980,
1268981,
},
["Blue Dye Pigment"] = {
1268984,
1269226,
},
["Green Dye Pigment"] = {
1268985,
1269230,
},
["Yellow Dye Pigment"] = {
1268989,
1269234,
},
["Ensemble: Dragonstone Shoulderguards"] = {
1268990,
},
["[DNT] Ping Big Mon"] = {
1268991,
},
["Orange Dye Pigment"] = {
1268993,
1269233,
},
["Void Fed"] = {
1268996,
},
["Red Dye Pigment"] = {
1268998,
1269229,
},
["Teal Dye Pigment"] = {
1268999,
1269232,
},
["[DNT] Egg Aura"] = {
1269000,
},
["Bottomless Bag of Voidsong Chains"] = {
1269001,
},
["[DNT] Kill Credit to Pilot"] = {
1269004,
},
["Ride to the Isle of Fangs"] = {
1269005,
1269051,
1269053,
1269065,
},
["[DNT] Put up the tent"] = {
1269006,
},
["Entering the Flames"] = {
1269007,
},
["Collect Simple Haranir Table"] = {
1269008,
},
["Collect Rootflame Campfire"] = {
1269009,
},
["Collect Luxurious Silvermoon Lounge Cushion"] = {
1269010,
},
["Collect Plush Silvermoon Bed"] = {
1269011,
},
["Collect Chic Silvermoon Pillow"] = {
1269012,
},
["Collect Homely Sin'dorei Shelf"] = {
1269013,
},
["Collect Homely Wall Shelves"] = {
1269014,
},
["Collect Gilded Eversong Book"] = {
1269015,
},
["Collect Open Sin'dorei Scroll"] = {
1269016,
},
["Collect Silvermoon Curtains"] = {
1269018,
},
["Collect Stitched Haranir Rug"] = {
1269019,
},
["Collect Wild Hanging Scroll"] = {
1269020,
},
["Collect Ren'dorei Warp Orb"] = {
1269021,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rug01.m2"] = {
1269022,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_CampFire01.m2"] = {
1269023,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_CampFire_Unlit01.m2"] = {
1269024,
},
["Collect Smoldering Energy Forge"] = {
1269025,
},
["Collect Void Elf Throne"] = {
1269026,
},
["Collect Void Elf Stool"] = {
1269027,
},
["Collect Void Elf Floating Lantern"] = {
1269028,
},
["Collect Swirling Ritual Pedestal"] = {
1269029,
},
["Collect Voidstrider Saddlebag"] = {
1269030,
},
["Collect Sturdy Ren'dorei Cask"] = {
1269031,
},
["Collect Replica Haranir Mural"] = {
1269032,
},
["Collect Harandar Runestone"] = {
1269033,
},
["Collect Sin'dorei Phoenix Quill"] = {
1269034,
},
["Collect Lively Songwriter's Quill"] = {
1269035,
},
["Collect Ren'dorei Crafting Framework"] = {
1269036,
},
["Collect Ren'dorei Void Projector"] = {
1269037,
},
["Regurgitate Young"] = {
1269038,
1269040,
},
["Void-Infused Armaments"] = {
1269041,
},
["Manifested Demonic Soul"] = {
1269042,
},
["Collect Replica Forge of the Roaring Mountain"] = {
1269043,
},
["\"Arcane Ranger\" Kit"] = {
1269046,
},
["Hearty Vilebranch Stew"] = {
1269056,
1269118,
},
["Purple Dye Pigment"] = {
1269057,
1269231,
},
["[DNT] Glow FX"] = {
1269068,
},
["Blessing of a Second Chance"] = {
1269069,
1269073,
1269074,
1269291,
},
["[DNT] Village Aura"] = {
1269070,
},
["[DNT] Vulpera Squad Spawner Spell"] = {
1269075,
},
["Decrease Blessing by 10 [DNT]"] = {
1269077,
},
["[DNT] Bombing Jelly Ping"] = {
1269082,
},
["[DNT] Bombing Jellyfish Death"] = {
1269084,
},
["[DNT] Double Charge Generic"] = {
1269113,
1269114,
},
["[DNT] Notes Aura"] = {
1269116,
},
["Collect RoomName Room"] = {
1269117,
},
["[dnt] Boss holds elves in stun during combat"] = {
1269122,
},
["Collect HouseTheme Wall Style"] = {
1269124,
},
["Hematemisis"] = {
1269127,
},
["[DNT] Metal Orbit"] = {
1269130,
},
["[DNT] Teleport to Fall-Return"] = {
1269134,
},
["Venom Talons"] = {
1269136,
},
["Collect RoomComponentTexture Wall Material"] = {
1269149,
},
["[DNT] Highlight Aura | Quest 93668 - Obj 467126"] = {
1269153,
},
["[dnt] Void Strangles Boss Elves"] = {
1269154,
},
["[dnt] Missiles from targets"] = {
1269156,
},
["Natural Grudge"] = {
1269158,
},
["[dnt] Elves self-cast combat stun"] = {
1269165,
},
["[DNT] Prop Hunt - Barker Transform - Chest"] = {
1269176,
},
["[DNT] Prop Hunt - Barker Transform - Brazier"] = {
1269180,
},
["Ghastropod"] = {
1269181,
},
["[DNT] Prop Hunt - Barker Transform - Easel"] = {
1269182,
},
["[DNT] Prop Hunt - Barker Transform - Harp"] = {
1269184,
},
["Unshapeshifted"] = {
1269186,
},
["[DNT] Prop Hunt - Barker Transform - Stool"] = {
1269189,
},
["Abyssal Plunge"] = {
1269190,
1269193,
},
["[DNT] Loa Blessing - Player Choice - ALPHA"] = {
1269191,
},
["[DNT] Prop Hunt - Barker Transform - Planter [Floating Green]"] = {
1269194,
},
["[DNT] Cancel Egg Aura"] = {
1269195,
},
["Necro Burst [DNT]"] = {
1269197,
},
["[DNT] Prop Hunt - Barker Transform - Bench"] = {
1269198,
},
["Collect Kyrian Floating Lamp"] = {
1269200,
},
["Collect Complete Guide to K'areshi Wrappings, Vol. 11"] = {
1269201,
},
["Collect K'areshi Holo-Crystal Projector"] = {
1269202,
},
["Collect K'areshi Incense Burner"] = {
1269203,
},
["Collect Oath Scale"] = {
1269204,
},
["[DNT] Shadow Portal"] = {
1269206,
},
["Quest Campaign Turn in Bang"] = {
1269208,
},
["[DNT] Shadow Portal - State"] = {
1269213,
},
["Root Balm"] = {
1269219,
},
["Demonic Touch"] = {
1269221,
},
["Collect ExteriorComponent"] = {
1269237,
},
["AI Brain - Twilights Blade - Spell Visual: ChannelCastDirected [both hands] (Hufton)"] = {
1269269,
},
["Vicious Snapvine"] = {
1269273,
},
["Fel Steps"] = {
1269276,
1269284,
},
["Ferocious Snapvine"] = {
1269277,
},
["Blooded Snapvine"] = {
1269279,
},
["Savage Snapvine"] = {
1269280,
},
["A Gnawing Void of Curiosity"] = {
1269281,
1269994,
},
["[DNT] In Proximity Trigger"] = {
1269288,
},
["PH: Prop Hunt - Battlefield - 2 players (1v1)"] = {
1269292,
},
["Empowered Strikes"] = {
1269300,
},
["[DNT] Light Orb"] = {
1269303,
},
["Master of Warfare"] = {
1269306,
1269307,
1269314,
1269391,
1269394,
},
["Rampaging Berserker"] = {
1269308,
1269309,
1269310,
},
["Reanimate Victims"] = {
1269317,
1269318,
1269319,
},
["\"Dispelling Leap\" Kit"] = {
1269320,
},
["\"Swift\" Kit"] = {
1269321,
},
["\"Nullification Field\" Kit"] = {
1269324,
},
["\"Riftwalk\" Kit"] = {
1269326,
},
["\"Clockwork Sentinel\" Kit"] = {
1269328,
},
["[DNT] Glow"] = {
1269329,
},
["\"Stealth\" Kit"] = {
1269331,
},
["Grumpy Mandrake"] = {
1269346,
},
["Anim Replacement - New Drunk (No Run)"] = {
1269348,
},
["Plump Mandrake"] = {
1269350,
},
["Sleepy Mandrake"] = {
1269356,
1300722,
},
["Zul'jan's Protection"] = {
1269357,
},
["Screechy Mandrake"] = {
1269358,
},
["Amped Up"] = {
1269360,
},
["Gortham"] = {
1269361,
},
["[DNT] Cancel Flamethrower Aura"] = {
1269363,
},
["Path of the Seer"] = {
1269364,
},
["Impaling Bramble"] = {
1269369,
},
["Archmage Lan'dalock Random Emote - Laugh [DNT]"] = {
1269370,
},
["Archmage Lan'dalock Random Emote - No [DNT]"] = {
1269371,
},
["Archmage Lan'dalock Random Emote - Point [DNT]"] = {
1269372,
},
["Archmage Lan'dalock Random Emote - Question [DNT]"] = {
1269373,
},
["Archmage Lan'dalock Random Emote - Talk [DNT]"] = {
1269374,
},
["Archmage Lan'dalock Random Emote - Yes [DNT]"] = {
1269375,
},
["Hunter's Spirit"] = {
1269377,
},
["Temple End"] = {
1269390,
},
["[DNT] Tutorial Seeker Statue with Quest Highlight"] = {
1269392,
},
["[DNT]Blood Pool Visual Aura"] = {
1269393,
},
["Shattering Cosmos"] = {
1269397,
1269398,
1269399,
1269405,
},
["Set Flag [DNT]"] = {
1269400,
1327854,
},
["[DNT] Zul'jan at Temple"] = {
1269402,
},
["Unset Flag [DNT]"] = {
1269403,
1285758,
},
["Necromantic Interrogation"] = {
1269407,
1279241,
1300856,
},
["Tenacity of the Shul'ka"] = {
1269409,
},
["Might of the Sunwell Offensive"] = {
1269410,
},
["Sanctified Banner"] = {
1269411,
1269412,
1269416,
},
["[DNT] Paladin healing effort"] = {
1269414,
},
["Summon Void Elite"] = {
1269415,
},
["[DNT]Boss 3 Caster LT RP Spell"] = {
1269418,
},
["Collect Small Telogrus Lamp"] = {
1269419,
},
["Collect Restful Bronze Bench"] = {
1269420,
},
["[DNT] Passenger Count"] = {
1269421,
},
["[DNT] Lower Passenger Count"] = {
1269422,
},
["[DNT] Accepting Passengers at Stop"] = {
1269423,
},
["[DNT] Head Empty"] = {
1269424,
1319195,
},
["[DNT] Reached Stop Ping"] = {
1269425,
},
["Resourceful Routing"] = {
1269426,
},
["Multicraft Manifold"] = {
1269427,
},
["Ingenious Identity"] = {
1269429,
},
["Fang's Puncture"] = {
1269430,
1279582,
1279799,
1280045,
1287459,
1287637,
},
["[DNT] I'm Busy (Manual Cancel)"] = {
1269431,
},
["[DNT] Liadrin Departs"] = {
1269432,
},
["Recent Necromancy"] = {
1269435,
},
["[DNT] Recently Traveled"] = {
1269437,
},
["Ping Dead Hexxer [DNT]"] = {
1269438,
},
["Interrogate Hexxer A [DNT]"] = {
1269439,
},
["[DNT] Akil'zon complete"] = {
1269440,
},
["KC: Hexxer Interrogated [DNT]"] = {
1269441,
},
["Sudden Betrayal"] = {
1269442,
},
["Enstrangling Roots"] = {
1269443,
},
["Interrogate Hexxer B [DNT]"] = {
1269444,
},
["Interrogate Hexxer C [DNT]"] = {
1269445,
},
["[DNT] Jan'alai complete"] = {
1269446,
},
["[DNT] Tent is Up"] = {
1269448,
},
["[DNT] Take down the tent"] = {
1269449,
},
["Artisan's Ledger"] = {
1269450,
},
["Mentor's Helpful Handiwork"] = {
1269451,
},
["Artisan's Consortium Gold Star"] = {
1269452,
},
["Stranded Bloomline"] = {
1269453,
},
["Weak Bloomline"] = {
1269454,
},
["Angler's Bloomline"] = {
1269455,
},
["Stranded Glimmerline"] = {
1269458,
},
["Weak Glimmerline"] = {
1269459,
},
["Angler's Glimmerline"] = {
1269460,
},
["[DNT] Stop It"] = {
1269461,
},
["[DNT] Cancel Tokka  Aura"] = {
1269463,
},
["Midnight Angler's Grand Line"] = {
1269472,
1269474,
1269475,
},
["[DNT] Wagon Bot Aura (Razorwind Shores)"] = {
1269481,
},
["Channel: Necro Beam to Target"] = {
1269482,
},
["Cleanup After Cutscene EKK ZAK [DNT]"] = {
1269483,
},
["Play Scene EKK ZAK [DNT]"] = {
1269484,
},
["Beaten Up"] = {
1269486,
},
["Blue Water, Blue Sky"] = {
1269487,
1275730,
},
["Post Teleport Actions [DNT]"] = {
1269490,
},
["KCP: Rootway Taken [DNT]"] = {
1269493,
1284457,
},
["Thunder Bluff Totem"] = {
1269495,
},
["Draenei Crystal Chandelier"] = {
1269496,
},
["Snowfall Tribe Scare-Totem"] = {
1269499,
},
["Orcish Fence"] = {
1269500,
},
["Orcish Fencepost"] = {
1269501,
},
["Kyrian Floating Lamp"] = {
1269502,
},
["Maldraxxian Runic Tablet"] = {
1269504,
},
["Gilnean Green Potion"] = {
1269506,
},
["[DNT] Malignant Portal"] = {
1269511,
1269513,
1269514,
1269515,
},
["Call of Lost Souls"] = {
1269512,
},
["Massive Freezing Trap"] = {
1269519,
1269520,
},
["Gilnean Map"] = {
1269534,
},
["Lil' Staropod"] = {
1269535,
},
["Gilnean Postbox"] = {
1269540,
},
["\"Greater Metamorph\" Enhancement"] = {
1269541,
},
["\"Make Decoy\" Enhancement"] = {
1269542,
},
["\"Eccentro-Magic Pulse\" Enhancement"] = {
1269543,
},
["Esuritus"] = {
1269547,
},
["Scaled Twilight Mosaic"] = {
1269550,
},
["Hypo-Speed X6000"] = {
1269556,
},
["Collect Consortium Glowpost"] = {
1269559,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Cooking_Skewer01.m2"] = {
1269564,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Cooking_Skewer02.m2"] = {
1269566,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Ritual_LoaShrine_Lynx01.m2"] = {
1269567,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Ritual_LoaShrine_Eagle01.m2"] = {
1269569,
},
["Collect Harandar Anvil"] = {
1269570,
},
["Collect Tazaveshi Hookah"] = {
1269571,
},
["Midnight Milling"] = {
1269575,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy01.m2"] = {
1269576,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy03.m2"] = {
1269578,
},
["Volatile Phlegm"] = {
1269591,
1269775,
},
["Dragonflight Timewalking Marker"] = {
1269594,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy06.m2"] = {
1269595,
},
["Phlegmpocalypse"] = {
1269597,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy08.m2"] = {
1269598,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Ritual_Effigy10.m2"] = {
1269599,
},
["Portal to Nagrand [DNT]"] = {
1269601,
},
["[DNT] Return Fixup"] = {
1269606,
},
["Collect Tattered Vanguard Banner"] = {
1269607,
},
["Send Q03 RP Event (DNT)"] = {
1269610,
},
["Sculpting"] = {
1269612,
1269618,
1269620,
1269621,
1269622,
1279711,
1306484,
1306485,
1309606,
},
["Wild Guardian"] = {
1269614,
1269616,
1269617,
1269619,
1269658,
1270277,
},
["Collect Carved Wooden Chair"] = {
1269615,
},
["[DNT] Talking Head: ZA Scenario C2 S4"] = {
1269626,
},
["Roofus"] = {
1269627,
},
["Entropy Orb"] = {
1269631,
},
["[DNT] 12FX Void Beam, Cosmic -> STATE_OMNI - Beam (MDE)"] = {
1269635,
1284416,
},
["Demonic Oculi"] = {
1269643,
},
["Push Event [DNT]"] = {
1269644,
1269665,
1269666,
1269667,
},
["Ritual Potion"] = {
1269646,
},
["Fury of the Shade"] = {
1269653,
},
["Ping Boars [DNT]"] = {
1269672,
},
["Collect Haranir Pennant"] = {
1269681,
},
["Collect Ward of the Shul'ka"] = {
1269683,
},
["Collect Brumewood Hollow Grassy Patch"] = {
1269684,
},
["Collect Brumewood Hollow Grassy Spread"] = {
1269685,
},
["Collect Founder's Point Grassy Patch"] = {
1269686,
},
["Collect Founder's Point Grassy Spread"] = {
1269687,
},
["Personal Phase - Cleanup [DNT]"] = {
1269688,
},
["Collect Sturdy Wine Press"] = {
1269689,
},
["Collect Brawler's Barricade"] = {
1269690,
},
["Collect Darkmaster's Mystical Brazier"] = {
1269691,
},
["Collect Twisted Rope Coil"] = {
1269693,
},
["Collect Razorwind Fishing Net"] = {
1269694,
},
["Collect [DNT] [AUTOGEN] 12PH_Leg_12BE_BloodElf_Structure_Statue02.M2 - DUPLICATE do not use"] = {
1269695,
},
["Collect Magnificent Towering Bookcase"] = {
1269696,
},
["Collect [DNT] [AUTOGEN] 12PH_Leg_12BE_BloodElf_Decor_DraperySet01_Small.M2"] = {
1269697,
},
["Collect Hanging Dawnflower"] = {
1269698,
},
["Collect Replica Wey'nan's Ward"] = {
1269699,
},
["Collect Haranir Reclined Bed"] = {
1269700,
},
["Collect Harandar Flowering Lamp"] = {
1269701,
},
["[DNT] [AUTOGEN] Collect 11WE_WildElves_Lighting_Campfire01_off.m2 - DO NOT USE - no off lights"] = {
1269702,
},
["Collect Replica Root of the World"] = {
1269703,
},
["Collect Rootlight Lamppost"] = {
1269704,
},
["Collect Consortium Energy Barrel"] = {
1269705,
},
["Collect Empty Consortium Energy Barrel"] = {
1269706,
},
["Collect Consortium Energy Collector"] = {
1269708,
},
["Collect Consortium Energy Crate"] = {
1269709,
},
["Collect Empty Consortium Energy Crate"] = {
1269710,
},
["Collect Consortium Energy Banner"] = {
1269711,
},
["Collect Ren'dorei Lightpost"] = {
1269712,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Cup02.m2"] = {
1269713,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Cooking_Cup03.m2"] = {
1269714,
},
["Collect Beloved Lion Plushie"] = {
1269715,
},
["Collect Beloved Wolf Plushie"] = {
1269716,
},
["[DNT] Charter Signature Credit"] = {
1269717,
},
["Leyline Source"] = {
1269766,
},
["Leyline Pulse"] = {
1269768,
},
["Rotate Interconnect"] = {
1269769,
},
["AI Brain - Time To Go Home (DNT)"] = {
1269771,
1297428,
},
["Fraying"] = {
1269773,
},
["Eye Explosion"] = {
1269800,
},
["Apply Key Trigger [DNT]"] = {
1269822,
},
["Interconnect Complete Beam [DNT]"] = {
1269863,
1269896,
1269925,
},
["Lunging Terror"] = {
1269867,
1269870,
},
["[DNT] Material Creation - Health"] = {
1269880,
1269882,
1269883,
1269884,
1292124,
1292131,
},
["Abundant Relief"] = {
1269881,
},
["Diabolic Gaze"] = {
1269885,
1269886,
1269892,
},
["[DNT] Z1 Quest Complete"] = {
1269887,
},
["[DNT] Z2 Quest Complete"] = {
1269888,
},
["Luma"] = {
1269889,
},
["[DNT] Z3 Quest Complete"] = {
1269890,
},
["[DNT] Z4 Quest Complete"] = {
1269891,
},
["[DNT] Push"] = {
1269893,
},
["[DNT] Abyss Angler - Quest Complete"] = {
1269894,
},
["Stealth Add Spawn"] = {
1269895,
},
["Malicious Essence"] = {
1269897,
},
["Rotted Plank"] = {
1269898,
},
["[DNT] Experience"] = {
1269928,
1318067,
},
["Collect Harandar Glowvine Sconce"] = {
1269938,
},
["Anomalies Marker"] = {
1269939,
},
["[DNT] Aelric Puppetshow conversation"] = {
1269941,
},
["Collect Harandar Glowvine Lamppost"] = {
1269943,
},
["Collect Harandar Glowvine Lantern"] = {
1269944,
},
["Wind Channel [DNT]"] = {
1269946,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_11WE_WildElves_Special_Mural05.M2"] = {
1269948,
},
["[DNT] Creature - Self Ping"] = {
1269950,
},
["Collect Rack of Silvermoon Arms"] = {
1269951,
},
["Collect Crimson Silvermoon Runner"] = {
1269953,
},
["Tehd Summon Spell"] = {
1269954,
},
["Collect Plum Eversong Rug"] = {
1269956,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_PlanterFloating01.m2"] = {
1269959,
},
["Myth Maker's Slash of Color"] = {
1269961,
},
["Collect Gilded Eversong Cup"] = {
1269963,
},
["Collect Farstrider's Comfy Cushion"] = {
1269964,
},
["Myth Maker's Brush"] = {
1269965,
},
["Collect Gilded Lightwood Wardrobe"] = {
1269968,
},
["Akil'zon Blows"] = {
1269969,
},
["[DNT] Dance Region 01"] = {
1269970,
},
["[DNT] Achievement: Blood Elf Transmog"] = {
1269971,
},
["Collect Gilded Sky-Blue Drapery"] = {
1269974,
},
["Lingering Regret"] = {
1269976,
1269977,
},
["Bone Bridge"] = {
1269980,
1270093,
},
["Collect Gentle Floating Planter"] = {
1269989,
},
["Null Seekers"] = {
1269990,
1271138,
},
["Pact of Exhaustion"] = {
1269991,
},
["Collect Sunlit Glass Mirror"] = {
1270008,
},
["[DNT] Dance Region 03"] = {
1270010,
},
["Grasp of the Cosmos"] = {
1270011,
1270013,
},
["Pact of Tongues"] = {
1270032,
},
["Vorpal Impact"] = {
1270033,
},
["Dispelled Anomaly [DNT]"] = {
1270043,
},
["The Barrier Descends"] = {
1270063,
},
["Vicious Brambles"] = {
1270065,
},
["12.0 Petalwing - Perch"] = {
1270074,
},
["Ensemble: Galactic Aspirant's Cloth Armor"] = {
1270075,
},
["Void Overflow"] = {
1270077,
1270078,
1270082,
1270084,
},
["Revealing Shockwave"] = {
1270088,
},
["Ensemble: Galactic Aspirant's Leather Armor"] = {
1270090,
},
["Ensemble: Galactic Aspirant's Mail Armor"] = {
1270091,
},
["Ensemble: Galactic Aspirant's Plate Armor"] = {
1270092,
},
["Umbric's Slow Fall"] = {
1270095,
},
["Liadrin's Assistance"] = {
1270096,
1270097,
},
["Arsenal: Galactic Aspirant's Weapons"] = {
1270100,
},
["Wishing Coins"] = {
1270101,
1270103,
},
["Ensemble: Galactic Warmonger's Cloth Armor"] = {
1270109,
},
["Ensemble: Galactic Warmonger's Leather Armor"] = {
1270110,
},
["Ensemble: Galactic Warmonger's Mail Armor"] = {
1270111,
},
["Ensemble: Galactic Warmonger's Plate Armor"] = {
1270112,
},
["Arsenal: Galactic Warmonger's Weapons"] = {
1270113,
},
["Portal to Danger"] = {
1270126,
},
["Collect Grand Lightwood Table"] = {
1270129,
},
["Collect Ornate Lightwood Table"] = {
1270130,
},
["Collect Magister's Bookshelf"] = {
1270131,
},
["Collect Silvermoon Curio Shelves"] = {
1270132,
},
["Collect Floating Spire Shelf"] = {
1270133,
},
["Collect Sin'dorei Spinning Library"] = {
1270134,
},
["Collect Turning Silvermoon Archives"] = {
1270135,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Gourd02.m2"] = {
1270136,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_LargeTent01.m2"] = {
1270137,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Gourd03.m2"] = {
1270138,
},
["Collect Illicit Long Table"] = {
1270139,
},
["Collect Cuddly Tan Grrgle"] = {
1270140,
},
["Collect Sturdy Void Elf Crate"] = {
1270141,
},
["Collect Cuddly Seafoam Grrgle"] = {
1270142,
},
["Collect Cuddly Saffron Grrgle"] = {
1270143,
},
["Collect Cuddly Sage Grrgle"] = {
1270144,
},
["Enigmatic Fountain"] = {
1270149,
},
["Enigmatic Fountain Projectiles"] = {
1270150,
},
["Enigmatic Fountain Summon"] = {
1270151,
},
["Unstable Arcane Spark"] = {
1270166,
1285713,
},
["Fancy Dress"] = {
1270171,
},
["Clear and Finish Quest (DNT)"] = {
1270172,
},
["Dormant State"] = {
1270180,
},
["Azerothian Preference"] = {
1270181,
},
["Twilight Bond"] = {
1270189,
},
["Tehd & Marius Wrap Up"] = {
1270192,
},
["Kaldorei Protector's Adornment"] = {
1270193,
},
["Slayer's Rise Quest"] = {
1270194,
},
["Collect Medium Square Room"] = {
1270196,
},
["Collect Large Octagon Room"] = {
1270198,
},
["[DNT] Decorating - Disable All the Things - Fixture Editor"] = {
1270200,
},
["(DNT) Saltheril's Soiree"] = {
1270204,
},
["(DNT) Abundance"] = {
1270207,
},
["(DNT) Legends of the Haranir"] = {
1270208,
},
["(DNT) Stormarion Assault"] = {
1270209,
},
["AI Brain - Kobolds - NPCs Interact - Ad on Aura: Talk and Talk (Hufton)"] = {
1270234,
},
["[DNT] Charging Pylon"] = {
1270240,
},
["Primal Berserk"] = {
1270241,
},
["Sharp Retort"] = {
1270244,
},
["Summon Arcane Spark"] = {
1270247,
1285716,
},
["Savage Puncture"] = {
1270248,
},
["[DNT] Pylon Missle"] = {
1270256,
},
["AI Brain - Generic - NPCs Interact: Set Partner Variable + EmoteTalk (Hufton)"] = {
1270259,
},
["Crippling Paralysis"] = {
1270264,
},
["AI Brain - Generic - NPCs Interact: Initiator Behavior (Hufton)"] = {
1270266,
},
["Cosmetic - Haranir - WABarrelWalk Carry - 11WE_WILDELVES_STORAGE_SACK05 [DNT]"] = {
1270271,
},
["Reenactment"] = {
1270273,
1286127,
1286323,
1287420,
1287471,
},
["Eye Slash"] = {
1270276,
},
["[DNT] Harandir Ghost Effect - Friendly"] = {
1270280,
},
["Reanimate Dead"] = {
1270281,
1270282,
1270283,
},
["Misdirection Missile by Function"] = {
1270286,
},
["Cosmic Void Shell [DNT]"] = {
1270288,
},
["Abundance test - aura"] = {
1270289,
},
["Void Split"] = {
1270290,
},
["Mystic Brand"] = {
1270294,
},
["Misdirection Missile 01"] = {
1270295,
},
["Misdirection Missile 02"] = {
1270296,
},
["Misdirection Missile 03"] = {
1270297,
},
["Reclaimation Device"] = {
1270298,
},
["Misdirection Missile 04"] = {
1270299,
},
["Misdirection Missile 05"] = {
1270300,
},
["Misdirection Missile 06"] = {
1270301,
},
["Misdirection Missile 07"] = {
1270302,
},
["Void Clone Despawn [DNT]"] = {
1270303,
},
["Misdirection Missile 08"] = {
1270304,
},
["Misdirection Missile 09"] = {
1270305,
},
["(DNT) Delves"] = {
1270307,
},
["(DNT) Prey"] = {
1270308,
},
["Heritage of the Wandering Isle"] = {
1270310,
},
["Return from Home"] = {
1270311,
},
["Cell Chosen 01"] = {
1270316,
},
["Cell Chosen 02"] = {
1270317,
},
["Cell Chosen 03"] = {
1270318,
},
["Cell Chosen 04"] = {
1270319,
},
["Cell Chosen 05"] = {
1270320,
},
["Cell Chosen 06"] = {
1270322,
},
["Cell Chosen 07"] = {
1270323,
},
["Cell Chosen 08"] = {
1270324,
},
["Cell Chosen 09"] = {
1270326,
},
["Minor Glamour of Coins"] = {
1270333,
},
["Repurposed Volatile Manacell"] = {
1270337,
},
["Dark Ranger Customization"] = {
1270347,
},
["Forsaken Champion's Attire"] = {
1270348,
},
["Instinctive Imbuements"] = {
1270350,
},
["Heritage of the Darkspear"] = {
1270355,
},
["Arcane Smash"] = {
1270356,
},
["Sealing Orb"] = {
1270357,
1270391,
1270392,
1270393,
},
["Collect Spring Blossom Tree"] = {
1270358,
},
["Collect Spring Blossom Tree Pond"] = {
1270359,
},
["Collect Cuddly Lavender Grrgle"] = {
1270360,
},
["Collect Cuddly Pink Grrgle"] = {
1270361,
},
["Collect Cuddly Gold-Colored Grrgle"] = {
1270362,
},
["Collect Cuddly Lime Grrgle"] = {
1270363,
},
["Collect Cuddly Orange Grrgle"] = {
1270364,
},
["Collect Cuddly Cerulean Grrgle"] = {
1270365,
},
["Collect Cuddly Alliance Blue Grrgle"] = {
1270366,
},
["Collect Cuddly Horde Red Grrgle"] = {
1270367,
},
["Collect Cuddly Purple Grrgle"] = {
1270368,
},
["Collect Cuddly Green Grrgle"] = {
1270369,
},
["Collect Cuddly Red Grrgle"] = {
1270370,
},
["Collect Cuddly Blue Grrgle"] = {
1270372,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack11.M2"] = {
1270373,
},
["Collect Bubbling Haranir Cauldron"] = {
1270377,
},
["Collect Amani Storage Crate"] = {
1270378,
},
["[DNT] Send Event Hannan Flies"] = {
1270379,
},
["Collect Amani Wicker Crate"] = {
1270380,
},
["Collect Simple Amani Basket"] = {
1270381,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Storage_Basket02.m2"] = {
1270382,
},
["Collect Rope-Bound Amani Basket"] = {
1270383,
},
["Collect Frayed Amani Offering Basket"] = {
1270384,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Cooking_Ladle01.m2"] = {
1270385,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Statue03.M2"] = {
1270386,
},
["Disruptive Ozone"] = {
1270398,
},
["Summon Riverscale [DNT]"] = {
1270399,
1270402,
},
["[DNT] Summon Holy Creep Area Trigger"] = {
1270404,
},
["[DNT] Summon Holy Creep Area Triggers"] = {
1270405,
},
["Peerless Blade"] = {
1270413,
1270414,
1270416,
},
["Leona's Void \"Ink\" Collection"] = {
1270423,
},
["Void Vitae Collection"] = {
1270424,
},
["12.0 Z3 - REUSE [DNT]"] = {
1270425,
},
["Arterial Corruption"] = {
1270430,
},
["[DNT] Transition with Conv"] = {
1270437,
1270527,
1270558,
1271893,
},
["Untethered Rage"] = {
1270444,
1270448,
1270449,
1270476,
},
["Collect Corked Bottle of Liquid Mystery"] = {
1270445,
},
["Ancestral Influence"] = {
1270446,
},
["Windspeaker"] = {
1270447,
},
["Mystic Knowledge"] = {
1270450,
1270453,
},
["Stone Spikes"] = {
1270454,
1270455,
1270456,
1270457,
1270468,
1270471,
1270813,
1285030,
1305950,
1321488,
1321843,
1321844,
1321847,
},
["[DNT]Ball Duration Visual Aura"] = {
1270458,
},
["Darkmaster's Mystical Brazier"] = {
1270459,
},
["AI Brain - Nerubians - Spell Visual: ChannelCastDirected (Hufton)"] = {
1270472,
},
["[DNT] Akil'zon Name Change - If Player Hasn't complete Quest"] = {
1270477,
},
["Da Strongest Potion"] = {
1270480,
},
["[DNT]Schedule Counter"] = {
1270485,
},
["Harvested Already! [DNT]"] = {
1270486,
},
["AI Brain - Nerubians - NPCs Interact - Ad on Aura: Talk and Talk (Hufton)"] = {
1270488,
},
["Cosmetic - Haranir - CrateHold Upper Body Carry - 11WE_WildElves_Cooking_Bucket01 [DNT]"] = {
1270489,
},
["[DNT] Ping Steward - Guardian Version"] = {
1270495,
},
["Shadowmark"] = {
1270497,
1270509,
1270513,
1270515,
1270516,
1271655,
1271660,
},
["[DNT] Override Spell 1"] = {
1270499,
1270508,
},
["[DNT] Override Spell 2"] = {
1270500,
},
["[DNT] Override Spell 3"] = {
1270501,
},
["[DNT] Override Spell 4"] = {
1270502,
},
["[DNT] Override Spell 5"] = {
1270503,
},
["[DNT] Override Spell 6"] = {
1270504,
},
["Alchemical Reaction"] = {
1270506,
1270525,
1270526,
},
["[DNT] Spell Override Test"] = {
1270507,
},
["Beseech Spirit"] = {
1270510,
},
["Spare Murloc Suit"] = {
1270517,
},
["Fluffy Comfy Flying Quilt"] = {
1270520,
},
["Gruffy Comfy Flying Quilt"] = {
1270521,
},
["Comfy Bel'ameth Flying Quilt"] = {
1270522,
},
["Comfy Silvermoon Flying Quilt"] = {
1270523,
},
["Alchemical Sludge"] = {
1270524,
},
["Vengeful Shade"] = {
1270541,
1270542,
},
["Placing Tribute"] = {
1270545,
},
["Ping Cauldron Bunny [DNT]"] = {
1270549,
},
["Willie"] = {
1270553,
},
["Stew Burst"] = {
1270555,
},
["Take Cover!"] = {
1270561,
},
["Toxic Hex"] = {
1270562,
},
["Vengeful Brand"] = {
1270564,
1270588,
},
["[DNT] Prop Hunt - Match Quest - Warboard"] = {
1270570,
},
["Controlled Consumption"] = {
1270580,
1270582,
},
["Post Quest [DNT]"] = {
1270581,
},
["Naaru's Enfold"] = {
1270583,
},
["Rampancy"] = {
1270586,
},
["Increase Blessing by 3 [DNT]"] = {
1270587,
},
["Conversation: Finished [DNT]"] = {
1270589,
},
["[DNT] Transition Conv Only"] = {
1270591,
},
["Patient Custodian"] = {
1270592,
},
["KCtP: Tribute Placed [DNT]"] = {
1270594,
},
["[DNT] Give Quest"] = {
1270595,
1270597,
1270598,
1270661,
1270666,
1270667,
},
["Ping Cauldron Ghosts [DNT]"] = {
1270599,
},
["[DNT]Cynosure Teleport"] = {
1270606,
},
["Flame Nova"] = {
1270618,
1270620,
1282007,
1282011,
1286398,
},
["Tranquil Tea"] = {
1270621,
},
["[DNT] House Denied Repeat Suppression"] = {
1270622,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Storage_Basket06.m2"] = {
1270624,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_Weaponrack01.m2"] = {
1270625,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_WeaponrackEmpty01.m2"] = {
1270626,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Statue04.M2"] = {
1270627,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Structure_LargeTent02.m2"] = {
1270628,
},
["Collect Sturdy Void Elf Trunk"] = {
1270629,
},
["Overflow Diverter"] = {
1270634,
},
["Carry Mirror"] = {
1270637,
1270639,
1270640,
},
["Fel Contraband"] = {
1270638,
},
["Ask Turn In Fish"] = {
1270649,
},
["Ensemble: Sprawling Garb"] = {
1270653,
},
["AI Brain - Nerubians - Spell Visual: ChannelCastDirected, Right Hand (Hufton)"] = {
1270654,
},
["Turn In Fish"] = {
1270655,
},
["12.0.5 Event - Prop Hunt - Tagged Hider - Prev"] = {
1270662,
},
["12.0.5 Event - Prop Hunt - Tagged Hider - Next"] = {
1270663,
},
["Ensemble: Osseoclad's Wear"] = {
1270664,
},
["Mirror Shine"] = {
1270665,
},
["Cage Suppression"] = {
1270668,
},
["Ensemble: Elder Moss Outfit"] = {
1270669,
},
["Ensemble: Rampant Thorn Armor"] = {
1270670,
},
["Arsenal: Rootlands Weaponry"] = {
1270671,
},
["Vivacious Chloroceros"] = {
1270673,
},
["Vivid Chloroceros"] = {
1270675,
},
["[DNT] PvP Match Participation"] = {
1270679,
},
["12.0.5 Event - Prop Hunt - Tagged Hider - Exit"] = {
1270682,
},
["Collect Razorwind Roofer's Shingle"] = {
1270683,
},
["Collect Razorwind Roofer's Shingle Pile"] = {
1270684,
},
["Collect Tiny Clump of Hay"] = {
1270685,
},
["Collect Razorwind Construction Crane"] = {
1270686,
},
["Kill Passenger 1"] = {
1270687,
},
["GENERIC - Adding a Curio to your collection"] = {
1270688,
},
["Pact of the Nathrezim"] = {
1270690,
},
["Pact of the Satyr"] = {
1270691,
},
["Conversation: Riverscale [DNT]"] = {
1270694,
},
["[DNT] Talent Tree - Create Trait Config"] = {
1270696,
},
["Malformed Barrier"] = {
1270697,
},
["Curse Surge - Immunity Aura Cancelled [DNT]"] = {
1270700,
1270775,
},
["Gorefiend's Avarice"] = {
1270701,
},
["Celeritous Conclusion"] = {
1270710,
1270843,
1270846,
},
["Violent Euphoria"] = {
1270717,
1270731,
},
["Deadly Focus"] = {
1270718,
},
["Collect Amani Anvil"] = {
1270720,
},
["Collect Amani Forgemaster's Workbench"] = {
1270721,
1306490,
},
["[DNT] Prop Hunt - Match Quest - Warboard 2"] = {
1270726,
},
["Drop Mirror"] = {
1270732,
},
["Opening Rookery Cache"] = {
1270733,
},
["Holy Pet Leash"] = {
1270734,
},
["Cosmic Grasp"] = {
1270735,
1270739,
1271457,
1271470,
1271471,
},
["Stolen Key"] = {
1270736,
},
["Forward Positions"] = {
1270737,
},
["{DNT} cancel stolen key"] = {
1270738,
},
["Defense Network"] = {
1270741,
},
["Wings of the Void"] = {
1270742,
},
["Venomous Shaping"] = {
1270743,
1290345,
},
["Prey: Hard Difficulty"] = {
1270744,
},
["Prey: Nightmare Difficulty"] = {
1270745,
},
["Collect Amani Forge"] = {
1270747,
},
["Collect Emerald-Encrusted Amani Ritual Skull"] = {
1270748,
},
["Collect Griftah's Resizing Hex-Skull"] = {
1270749,
},
["Collect Purified Folk Mirror"] = {
1270751,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_WallLamp01.m2"] = {
1270752,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Table_Bar_Small01.m2"] = {
1270753,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Gazebo02.M2"] = {
1270754,
},
["Collect Cherished Pet's Rug"] = {
1270755,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Sconce01.M2"] = {
1270756,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Window_Interior01.M2"] = {
1270757,
},
["Collect Small Sturdy Wooden Trellis"] = {
1270758,
},
["Stunning Howl"] = {
1270764,
},
["Astalor's Guile"] = {
1270768,
},
["Shield of Command"] = {
1270776,
},
["Corporeal Cascade"] = {
1270778,
1271378,
},
["Voidveil"] = {
1270779,
},
["Channel Necromancy [DNT]"] = {
1270780,
},
["[dnt] Void UseStanding"] = {
1270787,
},
["King Mrgl-Mrgl's Mark of the Wild"] = {
1270788,
},
["[DNT] Misplaced Unit Despawn Timer (1 min)"] = {
1270792,
},
["[DNT] In Turn-in Area"] = {
1270793,
},
["Shadow Nexus"] = {
1270801,
1270806,
1270807,
1276086,
1276092,
},
["Radiant Jewelbinder"] = {
1270804,
},
["Preyseeker's Hearthstone"] = {
1270814,
},
["[DNT] Research Console Quest Currency"] = {
1270815,
1270816,
1283085,
},
["Void Ink Collection [DNT]"] = {
1270817,
1271062,
},
["Inertia Bolt"] = {
1270819,
},
["[DNT] Cosmetic - Void Explosion Self"] = {
1270821,
},
["Improved Spellsteal"] = {
1270827,
},
["Intercession Player Check [DNT]"] = {
1270831,
},
["Schedule Off"] = {
1270833,
},
["Well-Lit Incontinental Couch"] = {
1270836,
},
["Schedule Phase 01"] = {
1270837,
},
["[DNT] Incapacitate Jaz'di"] = {
1270838,
},
["Collect Daylight Circle Room"] = {
1270839,
1290139,
},
["[DNT] Magnetic Re-pull Cooldown"] = {
1270844,
},
["Mana Confluence"] = {
1270845,
},
["Improved Remove Curse"] = {
1270847,
},
["Vibes"] = {
1270849,
},
["[DNT] Consecutive Bounce Count"] = {
1270864,
},
["Captured Thoughts"] = {
1270872,
},
["Silver Covenant Arrives at Silvermoon"] = {
1270874,
1270880,
},
["Begrudged Soldier"] = {
1270876,
},
["12.0.5 Event - Prop Hunt - Achievements - Tag as Class - Spellbreaker"] = {
1270877,
},
["Feeling Fielder Mk. 7"] = {
1270879,
},
["Poison Spines"] = {
1270882,
},
["Midnight: Journey's End (Season 1)"] = {
1270883,
},
["Expel Poison"] = {
1270885,
},
["Collapsing Convergence"] = {
1270887,
1270888,
1270908,
},
["Venom-Crazed"] = {
1270895,
1295657,
1311121,
1311122,
},
["Relic 04 - The Echoless Flame located - Cave Entrance POI Marker Controller [DNT]"] = {
1270897,
},
["Eternal Hunt"] = {
1270898,
1270900,
1270901,
1271092,
},
["Pull Check"] = {
1270902,
},
["Bundle of Adventurer Dawncrests"] = {
1270905,
},
["Decrease Blessing by 10 - Self-Resurrect [DNT]"] = {
1270909,
},
["Venerable Satchel of Veteran Dawncrests"] = {
1270910,
},
["Silver Covenant Launch"] = {
1270911,
},
["Dak'zor's Aid"] = {
1270917,
1270920,
},
["[DNT]Ignition"] = {
1270919,
},
["Starsplitter Impact"] = {
1270921,
1283590,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rug03.m2"] = {
1270925,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rug04.m2"] = {
1270926,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Bonfire01.m2"] = {
1270927,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Candle01.m2"] = {
1270928,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Torch01.m2"] = {
1270929,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rock01.m2"] = {
1270930,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rock02.m2"] = {
1270931,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rock03.m2"] = {
1270932,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_Rug05.m2"] = {
1270933,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Bonfire02.m2"] = {
1270934,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Torch02.m2"] = {
1270935,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Torch03.m2"] = {
1270936,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Bonfire01_Unlit.M2"] = {
1270937,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Lighting_Bonfire02_Unlit.M2"] = {
1270938,
},
["Voidscar Arena Portal"] = {
1270939,
},
["Boundary Exlcusion [DNT]"] = {
1270945,
},
["AI Brain - Generic - Spell Visual: Scavenge w/ EmoteWork (Hufton)"] = {
1270955,
},
["AI Brain - Generic - Spell Visual: Scavenge w/ Cannibalize (Hufton)"] = {
1270956,
},
["Void Post Defense"] = {
1270959,
},
["Relic 04 - Containment Ward Beam from Bunny [DNT]"] = {
1270960,
},
["Deliver Weapon"] = {
1270962,
1270963,
1270964,
1270965,
},
["[DNT] Dragon Pillar Spawn"] = {
1270972,
},
["Q04A Collect Complete - Q04B Not Complete"] = {
1270973,
},
["Teleport and Kill Credit [DNT]"] = {
1270974,
1270988,
},
["Sunfire Trappings"] = {
1270977,
},
["Twilight Divergence"] = {
1270980,
1270981,
1270982,
1270983,
},
["Sunfire Temerity"] = {
1270985,
1285051,
},
["Ping Self for Q04A Actions Options"] = {
1270989,
},
["Q04A Collect Complete - Q04B Complete or Ready to Turn In"] = {
1270991,
},
["Hold the Line!"] = {
1270994,
},
["Ping Self for Q04B Actions Options"] = {
1270996,
},
["Q04B Collect Complete - Q04A Complete or Ready to Turn In"] = {
1270997,
},
["Q04B Collect Complete - Q04A Not Complete"] = {
1270999,
},
["Arcane Beacon"] = {
1271003,
},
["Icy Strikes"] = {
1271004,
1271009,
},
["Spawn Leyline Focuser"] = {
1271005,
1271021,
},
["Relic 04 - Containment Ward Beam from Morta'ka Clone [DNT]"] = {
1271006,
},
["[DNT] Voidwalker Transform VFX"] = {
1271015,
},
["Seek Deliverance"] = {
1271016,
},
["[DNT] Player Immune"] = {
1271018,
},
["[DNT] Player Immune Ends"] = {
1271022,
},
["Collect Fungal Chest"] = {
1271024,
},
["Collect Delver's Bountiful Coffer"] = {
1271025,
},
["Collect Twilight Tabernacle"] = {
1271026,
},
["Exit Harrower Form"] = {
1271027,
},
["Collect Midnight Alchemist's Shop Sign"] = {
1271028,
},
["Collect Midnight Blacksmith's Shop Sign"] = {
1271029,
},
["Collect Midnight Cook's Shop Sign"] = {
1271030,
},
["Collect Midnight Enchanter's Shop Sign"] = {
1271031,
},
["Collect Midnight Engineer's Shop Sign"] = {
1271032,
},
["Collect Midnight Fisher's Shop Sign"] = {
1271033,
},
["Collect Midnight Herbalist's Shop Sign"] = {
1271034,
},
["Collect Midnight Scribe's Shop Sign"] = {
1271035,
},
["Collect Midnight Jewelcrafter's Shop Sign"] = {
1271036,
},
["Collect Midnight Leatherworker's Shop Sign"] = {
1271037,
},
["Collect Corewarden's Spoils"] = {
1271038,
},
["Collect Root-Wrapped Reliquary"] = {
1271039,
},
["Voidbound Sky"] = {
1271041,
1271042,
1271043,
1271046,
1271052,
},
["Launch Hakkar Delay"] = {
1271056,
},
["Launch Hakkar"] = {
1271057,
1271058,
},
["AI Brain - Lightbloom - AIBehavior - Category: Rest (Hufton)"] = {
1271064,
},
["Netherstorm Endeavor [DNT]"] = {
1271068,
},
["Niffen Endeavor [DNT]"] = {
1271069,
},
["Divine Overload"] = {
1271077,
},
["Explosive Crash"] = {
1271079,
1271080,
1271083,
},
["Void Infusion 1"] = {
1271082,
},
["Void Infusion 2"] = {
1271085,
},
["Captured?"] = {
1271086,
},
["Void Infusion 3"] = {
1271087,
},
["Void Infusion 4"] = {
1271088,
},
["[DNT] Catchable Fish - Invis Aura"] = {
1271089,
},
["Grinding Claws"] = {
1271099,
},
["Debilitating Roar"] = {
1271101,
},
["Earthen Accord"] = {
1271104,
},
["Meditative Focus"] = {
1271105,
},
["[DNT] Quest Boss Kill Credit to Taplist"] = {
1271109,
},
["Fabled Let Me Solo Him: Nullaeus"] = {
1271114,
1284796,
},
["Tiny Roar"] = {
1271121,
},
["Choking Vine"] = {
1271136,
},
["[DNT] Cancel Auras - Fish Caught"] = {
1271139,
},
["Empowered Eye Beam"] = {
1271144,
},
["Fungal Infestation"] = {
1271151,
},
["Spindlecap"] = {
1271154,
1271156,
1271407,
1281351,
1285013,
},
["Briar Patch"] = {
1271158,
1271159,
1271160,
1271161,
1271307,
1271309,
},
["Root Stride"] = {
1271162,
1285427,
1321053,
},
["Royal Surge"] = {
1271168,
},
["Void Stun"] = {
1271169,
},
["Shadowed Emergence"] = {
1271172,
1271202,
1271208,
},
["Voidfused Rager Spawn"] = {
1271184,
},
["Voidfused Rager"] = {
1271189,
},
["Boon of the Water Ascendant"] = {
1271192,
},
["Void Gorge"] = {
1271193,
1271194,
1271197,
},
["Rejuvenating Blood"] = {
1271198,
},
["[DNT] Chasing Kill Thief"] = {
1271203,
1271204,
},
["Tuckered Out"] = {
1271205,
},
["Star Cascade"] = {
1271206,
},
["Isolating Screech"] = {
1271209,
1271210,
},
["Eternal Voidsong Chain"] = {
1271211,
},
["[DNT] Create Hawkstrider"] = {
1271212,
},
["Collect Cenarion Round Rug"] = {
1271214,
},
["Ensemble: Galactic Gladiator's Death Knight Armor"] = {
1271215,
},
["Ensemble: Galactic Gladiator's Demon Hunter Armor"] = {
1271216,
},
["Ensemble: Galactic Gladiator's Druid Armor"] = {
1271217,
},
["Ensemble: Galactic Gladiator's Evoker Armor"] = {
1271218,
},
["Ensemble: Galactic Gladiator's Hunter Armor"] = {
1271220,
},
["Collect Homestone Doormat"] = {
1271224,
},
["Ensemble: Galactic Gladiator's Mage Armor"] = {
1271227,
},
["Ensemble: Galactic Gladiator's Monk Armor"] = {
1271230,
},
["Malfunctioning Energy Generator"] = {
1271231,
},
["Ensemble: Galactic Gladiator's Paladin Armor"] = {
1271232,
},
["Ensemble: Galactic Gladiator's Priest Armor"] = {
1271235,
},
["Malfunctioning Shield Module"] = {
1271237,
},
["[DNT] Ping Combat Leona"] = {
1271238,
},
["Ensemble: Galactic Gladiator's Rogue Armor"] = {
1271239,
},
["Malfunctioning Repair Unit"] = {
1271240,
},
["Ensemble: Galactic Gladiator's Shaman Armor"] = {
1271241,
},
["Start Achievement"] = {
1271242,
},
["Ensemble: Galactic Gladiator's Warlock Armor"] = {
1271243,
},
["Ensemble: Galactic Gladiator's Warrior Armor"] = {
1271244,
},
["Arsenal: Galactic Gladiator's Weapons"] = {
1271245,
},
["Ensemble: Elite Galactic Gladiator's Death Knight Armor"] = {
1271246,
},
["Ensemble: Elite Galactic Gladiator's Demon Hunter Armor"] = {
1271247,
},
["Ensemble: Elite Galactic Gladiator's Druid Armor"] = {
1271248,
},
["Ensemble: Elite Galactic Gladiator's Evoker Armor"] = {
1271249,
},
["Ensemble: Elite Galactic Gladiator's Hunter Armor"] = {
1271250,
},
["Ensemble: Elite Galactic Gladiator's Mage Armor"] = {
1271251,
},
["Ensemble: Elite Galactic Gladiator's Monk Armor"] = {
1271252,
},
["Ensemble: Elite Galactic Gladiator's Paladin Armor"] = {
1271253,
},
["Ensemble: Elite Galactic Gladiator's Priest Armor"] = {
1271254,
},
["Ensemble: Elite Galactic Gladiator's Rogue Armor"] = {
1271255,
},
["Ensemble: Elite Galactic Gladiator's Shaman Armor"] = {
1271256,
},
["Ensemble: Elite Galactic Gladiator's Warlock Armor"] = {
1271257,
},
["Ensemble: Elite Galactic Gladiator's Warrior Armor"] = {
1271258,
},
["Arsenal: Elite Galactic Gladiator's Weapons"] = {
1271259,
},
["Mighty Knockback"] = {
1271260,
},
["Penumbral Swell"] = {
1271261,
},
["[DNT] Teleport to Facing"] = {
1271263,
},
["Quick Polymorph: Sheep"] = {
1271265,
},
["Delayed Ask a Question"] = {
1271267,
},
["Collect Ancient Kaldorei Coffer"] = {
1271268,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Cooking_Food01.m2"] = {
1271269,
},
["Collect Midnight Miner's Shop Sign"] = {
1271270,
},
["Collect Midnight Skinner's Shop Sign"] = {
1271271,
},
["Collect Midnight Tailor's Shop Sign"] = {
1271272,
},
["Collect Amani Strongbox"] = {
1271273,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Cooking_Food02.m2"] = {
1271274,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Cooking_Food03.m2"] = {
1271275,
},
["Collect Harandar Charcuterie Board"] = {
1271276,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_WoodenSpike01.m2"] = {
1271278,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Defense_WoodenSpike02.m2"] = {
1271279,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Storage_Gourd04.m2"] = {
1271281,
},
["Hungry Search"] = {
1271283,
1291444,
1291458,
},
["Priest Response"] = {
1271284,
},
["Generic  Response"] = {
1271285,
},
["Warlock + Demon Hunter Response"] = {
1271287,
},
["Heirlooms of Atal'Aman"] = {
1271291,
},
["[DNT] Unlearn"] = {
1271292,
},
["AI Brain - Generic - Spell Visual: Scavenge w/ EmoteEat (Hufton)"] = {
1271293,
},
["Paladin Response"] = {
1271295,
},
["Evoker Response"] = {
1271296,
},
["Ritual Concoction"] = {
1271298,
1271300,
1271302,
},
["Water Calling"] = {
1271303,
},
["Enlist"] = {
1271304,
},
["Bask in Moonlight"] = {
1271305,
},
["Resign"] = {
1271306,
1271990,
},
["Beam to Portal 2"] = {
1271310,
},
["Beam to Portal 3 [DNT]"] = {
1271311,
},
["Beam to Portal 4 [DNT]"] = {
1271313,
},
["Gift of Eternus: Protector"] = {
1271318,
},
["Primal Bloodbath"] = {
1271323,
1271326,
1271329,
1271331,
1271332,
1271340,
1271353,
1271359,
1271361,
1271362,
1271391,
1271397,
},
["Gift of Eternus: Slayer"] = {
1271324,
},
["Gift of Eternus: Savior"] = {
1271325,
},
["[Do Not Translate ] Play Scene"] = {
1271333,
},
["Suffocating Shadow"] = {
1271341,
},
["Collect Blessed Phoenix Egg"] = {
1271354,
},
["Void Brand"] = {
1271355,
},
["[DNT] Wood Witch Cosmetic Channel"] = {
1271367,
},
["Force Hover and Loc Facing [DNT]"] = {
1271369,
},
["Intercession Available"] = {
1271374,
},
["Masterwork: Bulwark"] = {
1271383,
},
["Battle Resurrection Highlight"] = {
1271390,
1271398,
1271400,
},
["[DNT] Dissolve Out Slow"] = {
1271392,
},
["[DNT] Channel: Arcane Beam to Target"] = {
1271401,
1286900,
},
["[DNT] Arcantina Key"] = {
1271405,
},
["Start Arator's Journey"] = {
1271406,
},
["Void Hammer"] = {
1271409,
},
["[DNT] Tutorial Quest Complete"] = {
1271415,
},
["Abundant Beacon"] = {
1271425,
},
["Amplified Rush"] = {
1271431,
},
["Unlock Normal [DNT]"] = {
1271434,
},
["Masterwork: Weapon"] = {
1271436,
},
["[DNT] Kneel"] = {
1271437,
},
["Unlock Hard [DNT]"] = {
1271440,
},
["Unlock Nightmare [DNT]"] = {
1271442,
},
["Tutorial Personal Phase [DNT]"] = {
1271444,
},
["Conditioned Fighting Visual"] = {
1271448,
1271452,
1271462,
},
["Choke Guard"] = {
1271449,
1303809,
},
["Unlock [DNT]"] = {
1271453,
},
["12.0.5 Event - Prop Hunt - Achievements - Tag as Class - Nullifier"] = {
1271455,
},
["12.0.5 Event - Prop Hunt - Achievements - Tag as Class - Arcane Ranger"] = {
1271456,
},
["12.0.5 Event - Prop Hunt - Achievements - Seeker - Team Gets All Hiders < 2min"] = {
1271459,
},
["[DNT] Alpha Only - Skip Abundance Tutorial"] = {
1271460,
},
["Hunt Table Controller [DNT]"] = {
1271464,
},
["Reflection of Radiance"] = {
1271466,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Unfound - 1.5 min"] = {
1271467,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Untagged - Last Hider [AWARD]"] = {
1271472,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Drop Found Without Tagged"] = {
1271473,
},
["[DNT] 12.0.5 Event - Prop Hunt - Achievements - Hider - One 1 minute without being tagged [AWARD]"] = {
1271475,
},
["12.0.5 Event - Prop Hunt - Achievements - Vendor - Buy Everything"] = {
1271476,
},
["Netherburst"] = {
1271479,
1295237,
1295243,
},
["Void Fog [DNT]"] = {
1271480,
},
["Collect Dreadscar Battle Planning Map"] = {
1271486,
},
["Collect Firm Haranir Pillow"] = {
1271488,
},
["Collect Plush Haranir Leather Pillow"] = {
1271489,
},
["Collect Warm Haranir Blanket"] = {
1271490,
},
["Collect Eerie Iridescent Riftshroom"] = {
1271491,
},
["Collect [DNT] [AUTOGEN] 12ESW_Main_Topiary_CubeYellow_B02.m2"] = {
1271492,
},
["Collect Sin'dorei Storage Jar"] = {
1271493,
},
["Collect Woodblock Stool"] = {
1271494,
},
["Collect [DNT] [AUTOGEN] 12TR_Amani_Crafting_ToolRack01.m2"] = {
1271495,
},
["Collect Depthdiver's Cooking Spit"] = {
1271496,
},
["Collect Zul'Aman Forest Hammock"] = {
1271497,
},
["Collect Galactic Void-Scarred Barricade"] = {
1271498,
},
["Collect Three-Tier Zul'Aman Shelf"] = {
1271499,
},
["Collect Amani Trophy Frame"] = {
1271500,
},
["Collect Wall-Mounted Amani Animal Trophy"] = {
1271501,
},
["Collect Zul'Aman Armament Rest"] = {
1271502,
},
["Collect Blossoming Forge"] = {
1271503,
},
["Collect On'ohia's Call"] = {
1271504,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Defense_Bow01.m2"] = {
1271505,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Defense_Quiver01.m2"] = {
1271506,
},
["Collect Haranir Whistling Arrow"] = {
1271507,
},
["Collect [DNT] [AUTOGEN] 12ESW_main_tree_cypressRed_a02.m2"] = {
1271508,
},
["Collect Gilded Vigil Post"] = {
1271509,
},
["Collect Sanctified Flame Lantern"] = {
1271510,
},
["Core Exposure"] = {
1271511,
},
["Collect Lightbloom Moss Mound"] = {
1271512,
},
["Collect Rutaani Birdfeeder"] = {
1271515,
},
["Collect Rutaani Birdbath"] = {
1271516,
},
["Collect Rutaani Bird Perch"] = {
1271517,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Ritual_Tome_Bloodknight01_Open.m2"] = {
1271518,
},
["Collect Amani Ritual Totem"] = {
1271519,
},
["Tyrannical"] = {
1271524,
},
["Xal'atath's Guile"] = {
1271525,
},
["TEST - Underwater Walking"] = {
1271536,
},
["Burn Incense"] = {
1271538,
1271548,
},
["AI Brain - TwilightsBlade - Spell Visual: ChannelCastOmniUp (Hufton)"] = {
1271539,
},
["Limb from Limb"] = {
1271540,
},
["Breath Meter - 5%"] = {
1271541,
1271542,
1271544,
},
["Warding Incense"] = {
1271545,
},
["[DNT] 12.0 Dungeon - Voidscar Arena - Sound Squisher"] = {
1271546,
},
["Fel Spirehawk"] = {
1271549,
},
["20 Energy on Melee Hit [DNT]"] = {
1271550,
1271551,
},
["Resounding Strike"] = {
1271553,
},
["Collect Paw Pal Dog House Durotar Roof"] = {
1271555,
},
["Collect Paw Pal Dog House Eversong Roof"] = {
1271556,
},
["Collect Paw Pal Dog House Shadowglen Roof"] = {
1271558,
},
["Collect Sturdy Portable Ice Chest"] = {
1271559,
},
["Collect Tall Corked Bottle of Liquid Mystery"] = {
1271560,
},
["Collect Short Corked Bottle of Liquid Mystery"] = {
1271561,
},
["Collect Preserved Gift of Gilneas"] = {
1271562,
},
["Collect Bluebird's Golden Cage"] = {
1271563,
},
["Collect Backboard and Hoop Playset"] = {
1271564,
},
["[DNT]Void Armor"] = {
1271568,
},
["[DNT] Vendors Visited - 04a"] = {
1271570,
},
["[DNT] Vendors Visited - 04b"] = {
1271571,
},
["[DNT] Vendors Visited - 04c"] = {
1271576,
},
["Destabilizing Strikes"] = {
1271577,
1271579,
1284963,
},
["[DNT] Vendors Visited - Cover"] = {
1271578,
},
["Void-Addled Corpse"] = {
1271583,
},
["[DNT] Ancient Tablet"] = {
1271584,
},
["[DNT] Vendor - Horde - Cover"] = {
1271588,
},
["[DNT] Vendor - Alliance - Cover"] = {
1271592,
},
["[DNT] Abandoned Telecope"] = {
1271596,
},
["[DNT]Just for Make Timeline good"] = {
1271598,
},
["[DNT] Ansurek Defeat Scene"] = {
1271599,
},
["Knife Flay"] = {
1271610,
},
["[DNT]Void"] = {
1271616,
1271627,
1271628,
1271629,
1271630,
1271631,
1271634,
},
["AI Brain - Generic - NPCs Interact: Set Partner Variable (Hufton)"] = {
1271621,
},
["[DNT] Tainted Page"] = {
1271622,
},
["[DNT] Shadowgraft Harness"] = {
1271625,
},
["AI Brain - Generic - NPCs Interact: Sparring (Hufton)"] = {
1271626,
},
["Phase-Lost Credenza"] = {
1271633,
},
["Twin Claw"] = {
1271635,
1271636,
1271657,
},
["Void Shadow"] = {
1271650,
1271653,
1271658,
},
["[DNT] Ribbon, Medium"] = {
1271651,
},
["Parting Snare"] = {
1271661,
1271662,
1271671,
1271692,
},
["Star's Fury"] = {
1271663,
},
["Ping Campaign Decimus"] = {
1271669,
1271752,
},
["War Mode Checked"] = {
1271673,
1271675,
},
["Shade Bomb"] = {
1271678,
1271679,
1271690,
1282138,
},
["Madcap Redcap"] = {
1271680,
1287298,
},
["Wretched Hunger"] = {
1271681,
},
["Let Fly!"] = {
1271682,
},
["Snowworn"] = {
1271683,
},
["Calm Hawkstrider"] = {
1271685,
},
["Empowered Drain Life"] = {
1271689,
},
["Fortified Soul"] = {
1271694,
},
["Unbound Manawyrm"] = {
1271698,
},
["Cosmetic - Talk Set, Upper [DNT]"] = {
1271700,
1271701,
},
["12.0.5 Event - Prop Hunt - ADMIN"] = {
1271706,
},
["Decipher Runes"] = {
1271713,
1271714,
},
["Collect Amani Dining Table"] = {
1271716,
},
["Collect Amani Hanging Brazier"] = {
1271717,
},
["Collect Amani Wayfarer's Torch"] = {
1271718,
},
["Collect Amani Ritual Altar"] = {
1271719,
},
["Collect Amani Incense Burner"] = {
1271720,
},
["Collect Amani War Drum"] = {
1271721,
},
["Collect Colossal Amani Stone Visage"] = {
1271722,
},
["Collect Voidlight Brazier"] = {
1271723,
},
["Collect Cosmic Void Training Dummy"] = {
1271724,
},
["Entropic Spittle"] = {
1271725,
},
["Collect Domanaar Control Console"] = {
1271726,
},
["Collect Cosmic Void Summoning Crystal"] = {
1271727,
},
["Collect Cosmic Barrel"] = {
1271728,
},
["Collect Cosmic Void Crate"] = {
1271730,
},
["Collect Cosmic Void Cache"] = {
1271731,
},
["Collect Cosmic Void Gravitational Orb"] = {
1271732,
},
["Collect Cosmic Void Orb"] = {
1271733,
},
["Collect Galactic Commander's Orb"] = {
1271734,
},
["Collect Imperator's Torment Crystal"] = {
1272060,
},
["Collect [DNT] [AUTOGEN] 12PM_Primitive_Decor_KnickKnack12.M2"] = {
1271735,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_Plate01.m2"] = {
1271736,
},
["Rune of Anchoring"] = {
1271737,
},
["Reflux"] = {
1271740,
},
["Anguish Bolt"] = {
1271741,
},
["Whirlwind Cleave"] = {
1271744,
},
["Devour Agony"] = {
1271745,
1271746,
},
["Entropic Rain"] = {
1271747,
1271750,
1271751,
1271756,
1281952,
1281955,
1281957,
},
["Earsplitting Roar"] = {
1271755,
},
["Cosmic Swing"] = {
1271769,
},
["diver test"] = {
1271772,
},
["Carry Crab Bowl"] = {
1271776,
1271780,
},
["Skies of Pa'ku"] = {
1271778,
},
["[DNT] Port to Dornogal"] = {
1271779,
},
["Collect Kun-Lai Lacquered Rickshaw"] = {
1271782,
},
["Collect Carved Idol of Akil'zon, Loa of Victory"] = {
1271784,
},
["Collect Ornate Cosmic Banner"] = {
1271785,
},
["Collect Elegant Elven Bathtub"] = {
1271786,
},
["Collect Empty Elegant Elven Bathtub"] = {
1271787,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Sofa_Medium01.m2"] = {
1271791,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_TableLight02.M2"] = {
1271792,
},
["Blight of Exhaustion"] = {
1271800,
1272126,
1272127,
},
["Play RTC: CH 5 Q04 Zul'jarra Is Healed (LQM)"] = {
1271801,
},
["Blight of Tongues"] = {
1271802,
1272122,
1272123,
},
["Void-Crazed Crawler"] = {
1271804,
},
["[DNT] Break Stun"] = {
1271805,
},
["Collect Golden Pandaren Privacy Screen"] = {
1271810,
},
["[DNT] Phase-Lost Furniture Pickup Ping"] = {
1271811,
},
["[DNT] Housing - Tutorial - 05 - Accept"] = {
1271812,
},
["[DNT] Housing - Tutorial - 05 - Complete"] = {
1271813,
},
["AI Brain - Generic - NPCs Interact: Sparring TEST (Hufton)"] = {
1271815,
},
["Light in the Dark"] = {
1271817,
1271896,
1271934,
},
["Slayer's Rise"] = {
1271821,
1271822,
},
["Set Partner Var TEST (Hufton)"] = {
1271837,
},
["Exacerbating Wounds"] = {
1271839,
},
["Razeshi C."] = {
1271843,
},
["Mycomancer's Hearthspore"] = {
1271852,
1286908,
1286909,
1286989,
1286990,
1286991,
1286993,
1299014,
},
["AI Brain - Generic - NPCs Interact - Sparring: One-handed (Hufton)"] = {
1271869,
},
["[DNT] Generic Smoke Screen Aura"] = {
1271872,
},
["[DNT] Port to Silvermoon"] = {
1271884,
},
["Necromancy - Transform Invisible, Uninteractable on Periodic Trigger (JBO)"] = {
1271885,
1287867,
},
["[DNT] Skip Last Housing Tutorial"] = {
1271886,
1282156,
},
["[DNT] [UNUSED]"] = {
1271888,
},
["[DNT] Teleport to Sunken Temple"] = {
1271889,
},
["[DNT] Bench Delay 3 seconds"] = {
1271890,
},
["[DNT] Phase-Lost Furniture Drop-off Ping"] = {
1271899,
},
["Collect Zapmaster Viewer 3000"] = {
1271900,
},
["[DNT] Wrong Object Warning"] = {
1271902,
},
["Skyfury Highlight"] = {
1271904,
},
["[DNT] Housing - Tutorials - Push Back to Adventure"] = {
1271905,
},
["[DNT] Remove Object Aura"] = {
1271906,
},
["Arcane Intellect Highlight"] = {
1271907,
},
["Battle Shout Highlight"] = {
1271909,
},
["Mark of the Wild Highlight"] = {
1271910,
},
["Power Word: Fortitude Highlight"] = {
1271911,
},
["Blessing of the Bronze Highlight"] = {
1271912,
},
["Cleanup After Cutscene SFO [DNT]"] = {
1271916,
},
["Sanctified Touch"] = {
1271918,
1271945,
},
["[DNT] Turn-in Trigger: Cradenza"] = {
1271922,
},
["New Warrior Talent [NYI]"] = {
1271924,
},
["Collect Naturally Elegant Doormat"] = {
1271935,
},
["Collect Simply Adorned Vase and Flowers"] = {
1271936,
},
["Javelineer"] = {
1271948,
1277104,
1277108,
},
["Sacrificial Shield"] = {
1271958,
1273829,
},
["Start Foothold"] = {
1271965,
},
["Yolk Spit"] = {
1271966,
1271968,
1271969,
},
["Dominating Victory"] = {
1271970,
1271973,
},
["Dominating Victory [DNT]"] = {
1271971,
},
["[DNT] Visibility"] = {
1271977,
1271979,
},
["Summon Delve Vendor"] = {
1271978,
1271983,
1271984,
},
["Champion's Leap"] = {
1271985,
},
["Ren'dorei Projection"] = {
1271986,
},
["Voldy"] = {
1271988,
},
["Slayer's Rise Exit - Remove War Mode Prompt"] = {
1271989,
1278112,
},
["Phase-Lost Pillow"] = {
1271991,
},
["Phase-Lost Cheese Platter"] = {
1271992,
},
["Phase-Lost Yard Flamingo"] = {
1271993,
},
["Phase-Lost Handmade Chair"] = {
1271994,
},
["Phase-Lost Cookpot"] = {
1271995,
},
["Phase-Lost Candelabra"] = {
1271996,
},
["Phase-Lost Journals"] = {
1271997,
},
["Phase-Lost Husband"] = {
1271998,
},
["[DNT] Turn-in Trigger: Pillow"] = {
1271999,
},
["Re-Weaving Untethered Objects"] = {
1272000,
},
["[DNT] Found Object Advert: Credenza"] = {
1272002,
},
["[DNT] Found Object Advert: Pillow"] = {
1272019,
},
["[DNT] Turn-in Trigger: Cheese Platter"] = {
1272022,
},
["[DNT] Turn-in Trigger: Lawn Flamingo"] = {
1272023,
},
["[DNT] Turn-in Trigger: Chair"] = {
1272024,
},
["[DNT] Turn-in Trigger: Cookpot"] = {
1272025,
},
["[DNT] Turn-in Trigger: Candelabra"] = {
1272026,
},
["[DNT] Turn-in Trigger: Books"] = {
1272027,
},
["[DNT] Turn-in Trigger: Husband"] = {
1272028,
},
["[DNT] Found Object Advert: Cheese Platter"] = {
1272029,
},
["[DNT] Found Object Advert: Lawn Flamingo"] = {
1272030,
},
["[DNT] Found Object Advert: Chair"] = {
1272031,
},
["[DNT] Found Object Advert: Cookpot"] = {
1272032,
},
["[DNT] Found Object Advert: Candelabra"] = {
1272033,
},
["[DNT] Found Object Advert: Books"] = {
1272034,
},
["[DNT] Found Object Advert: Husband"] = {
1272035,
},
["Ethereal Plumbing"] = {
1272036,
},
["Ethereal Technology"] = {
1272037,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_Worgen_Bench_02.M2"] = {
1272039,
},
["Collect Thunder Totem Mailbox"] = {
1272040,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NE_Nightelf_Chair03.M2"] = {
1272041,
},
["Collect Skyweave Amani Tapestry"] = {
1272042,
},
["Collect Greenvine Amani Tapestry"] = {
1272043,
},
["Collect Earthhide Amani Tapestry"] = {
1272044,
},
["Collect Void Elf Torch"] = {
1272045,
},
["Collect Cosmic Void Campfire"] = {
1272046,
},
["Collect Blue Amani Tapestry"] = {
1272047,
},
["Collect Green Amani Tapestry"] = {
1272048,
},
["Collect Brown Amani Tapestry"] = {
1272049,
},
["Collect [DNT] [AUTOGEN] 12VDL_Arid_Tendril_Top_B01.m2"] = {
1272050,
},
["Collect [DNT] [AUTOGEN] 12VDL_Main_Plant_JellyPod_B02.m2"] = {
1272051,
},
["Collect [DNT] [AUTOGEN] 12VDL_Arid_Plant_GlowShrub_A03.m2"] = {
1272052,
},
["Collect [DNT] [AUTOGEN] 12VDL_Arid_Plant_VoidFingers_B01.m2"] = {
1272053,
},
["Collect Voidbound Holding Cell"] = {
1272054,
},
["Collect Chaotic Void Maw"] = {
1272055,
},
["Collect Open Domanaar Storage Crate"] = {
1272056,
},
["Collect Banded Domanaar Storage Crate"] = {
1272057,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_BearTotem_Ice01.m2"] = {
1272058,
},
["Collect [DNT] [AUTOGEN] 12XP_Generic_ElementalFloatingRocks01.m2"] = {
1272059,
},
["Collect Voltaic Trigore Egg"] = {
1272061,
},
["Collect Devouring Host Ritual Engine"] = {
1272063,
},
["Betrayer's Blade"] = {
1272065,
1272080,
1273800,
},
["12.0 Z3 - Legends - Relic 07 - Course Client Scene - Delayed Boss Whisper to Mount Up [DNT]"] = {
1272070,
},
["Collect Sturdy Void Elf Barricade"] = {
1272087,
},
["Collect Void Elf Barrel"] = {
1272088,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Special_SingularityAnchor01_Base01.m2"] = {
1272089,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Special_SingularityAnchor01_Bomb01.m2"] = {
1272090,
},
["Crucible of Erratic Energies"] = {
1272091,
},
["Guardian's Hide"] = {
1272094,
1272097,
},
["Thunderous Velocity"] = {
1272101,
},
["[DNT] Twilight Cultist Garb"] = {
1272103,
},
["Cunning Disguise"] = {
1272108,
1273896,
},
["Fooled"] = {
1272110,
},
["[DNT] Scale for Void Assaults"] = {
1272111,
},
["Curse Surge 05 - Scenario Aura"] = {
1272121,
},
["Numbing Dagger"] = {
1272125,
},
["Paralyzing Concoction"] = {
1272132,
1272142,
1272146,
},
["Play RTC: CH 5 Q07 Epilogue (LQM)"] = {
1272134,
},
["Quick Reload"] = {
1272136,
},
["[DNT] Remove Item - Complete"] = {
1272144,
},
["[DNT] Cancel Aura - Complete"] = {
1272145,
},
["12.0.5 Event - Prop Hunt - Label Bunny - CHEAT - Copy Prop"] = {
1272147,
},
["Boon of Speed"] = {
1272148,
1279743,
1279747,
1279752,
},
["Bladecraft"] = {
1272153,
},
["Primal Surge"] = {
1272154,
},
["Snuff Candle"] = {
1272157,
},
["Delver's Pouch of Voidlight Marl"] = {
1272164,
},
["Emberwing Hatchling"] = {
1272165,
},
["Universal Energy"] = {
1272175,
},
["Collect Amani Slate Bench"] = {
1272177,
},
["Galactic Flag of Victory"] = {
1272178,
},
["Eccentro-Magic Pulse - Unpurchased"] = {
1272179,
},
["Make Decoy - Unpurchased"] = {
1272180,
},
["Enchant Decoy - Unpurchased"] = {
1272181,
},
["Collect Void Elf Weapon Rack"] = {
1272186,
},
["Collect Open Sturdy Void Elf Trunk"] = {
1272187,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Storage_Crate04.m2"] = {
1272190,
},
["Collect Cosmic Traveler's Satchel"] = {
1272191,
},
["Collect Ren'dorei Spired Tent"] = {
1272192,
},
["Collect [DNT] [AUTOGEN] 12VE_VoidElf_Structure_Tent02.m2"] = {
1272193,
},
["Partial Twilight Cultist Disguise"] = {
1272225,
1272226,
},
["Finalizing Disguise"] = {
1272227,
},
["Taking Cowl"] = {
1272228,
},
["[DNT] Remove From Untethered Space (Targeted)"] = {
1272249,
},
["[DNT] Remove House Hunting Time Out Auras"] = {
1272251,
},
["[DNT] One Time Gift of Gold"] = {
1272256,
},
["Searing Infusion"] = {
1272260,
},
["[DNT] Clear Auras - Complete"] = {
1272264,
},
["Mangling Claws"] = {
1272265,
},
["Holding Scoots"] = {
1272267,
1280563,
},
["Exangusihate"] = {
1272269,
1272270,
1272272,
1272297,
},
["Umbral Cloak"] = {
1272271,
1272582,
},
["PH: Prop Hunt - Battlefield - 20 players (4v4)"] = {
1272276,
},
["[DNT] Spawn Stolen Red Present - Tutorial Version"] = {
1272278,
},
["Giving Scoots Back"] = {
1272279,
},
["[DNT] Bonfire Used"] = {
1272281,
},
["[DNT] Present - Player Returning - Tutorial Interact"] = {
1272282,
},
["[DNT] Present - Present Stealer - Visual - Tutorial"] = {
1272286,
},
["[DNT] Present - Shader - Tutorial"] = {
1272288,
},
["Crunched"] = {
1272290,
},
["(DNT) Dungeons"] = {
1272292,
},
["(DNT) Raid"] = {
1272293,
},
["(DNT) World Boss"] = {
1272294,
},
["Light-Blessed Shield"] = {
1272298,
},
["Blessing of Potency"] = {
1272300,
1272321,
},
["Har'kuai Flavor - Haranir Youngling Puddle Jump - 01 Jump Charge Dest Extended [DNT]"] = {
1272302,
},
["[DNT] Titanic Failsafe Scene"] = {
1272304,
},
["Cosmic Ritual"] = {
1272307,
},
["Energy Conservation"] = {
1272308,
},
["[DNT] Local Vehicle - Carrying on Back (Cradenza)"] = {
1272309,
},
["Necrotic Hover"] = {
1272314,
},
["Har'kuai Flavor - Haranir Youngling Puddle Jump - 02 Splash Visual [DNT]"] = {
1272316,
},
["Twilight Necromancy"] = {
1272319,
},
["Focused Outburst"] = {
1272320,
},
["AI Brain - Generic - Spell Visual: Sleep, 2 min"] = {
1272323,
},
["Primordial Froth"] = {
1272325,
1272344,
1280096,
},
["Realized Potential"] = {
1272326,
},
["test (hufton)"] = {
1272330,
},
["Stellar Vortex"] = {
1272337,
1272450,
1272603,
1275778,
1275780,
1279703,
1279706,
},
["12.0.5 Event - Prop Hunt - Achievements - Seeker - Team Gets All Hiders < 2min | Timer - 02:02"] = {
1272341,
},
["Poison Missile - Cosmetic"] = {
1272345,
1273400,
},
["[DNT] Cancel Convo and SAW In Progress Aura"] = {
1272348,
1272360,
},
["Blessing of Zeal"] = {
1272350,
1272353,
1272388,
},
["Blessing of Ori'kassi"] = {
1272351,
},
["Words of the Wise"] = {
1272352,
},
["Collect Large Square Room"] = {
1272357,
},
["Prophet's Insight"] = {
1272359,
},
["[DNT] Run \"Time to Go Home\" after delay"] = {
1272361,
},
["[DNT] Time to Go Home"] = {
1272362,
},
["Unfolding Vision"] = {
1272363,
},
["Blind Focus"] = {
1272364,
},
["Collect Dalaran Sewer Gate"] = {
1272373,
},
["Collect Rolled Scarab Rug"] = {
1272374,
},
["Collect Aspirant's Ringed Banner"] = {
1272375,
},
["Celestial Might"] = {
1272376,
},
["Collect Valdrakken Wall Shelf"] = {
1272377,
},
["Zealous Spirit"] = {
1272380,
1272423,
1272425,
1276243,
1276476,
1276713,
1276719,
},
["Stellar Warp"] = {
1272384,
1272458,
1279704,
1279705,
},
["Curse Surge 04 - Scenario Aura"] = {
1272385,
},
["Collect Cuddly Seagreen Grrgle"] = {
1272391,
},
["Collect Cuddly Brown Grrgle"] = {
1272392,
},
["Collect Cuddly Flaxen Grrgle"] = {
1272393,
},
["Collect Cuddly Sanguine Grrgle"] = {
1272394,
},
["Collect Cuddly Gumball Grrgle"] = {
1272396,
},
["Collect Cuddly Violet Grrgle"] = {
1272397,
},
["Collect Cuddly Olive Grrgle"] = {
1272398,
},
["Collect Cuddly Plum Grrgle"] = {
1272399,
},
["Collect Cuddly Tangerine Grrgle"] = {
1272400,
},
["Collect Cuddly Sapphire Grrgle"] = {
1272401,
},
["Collect Cuddly Clover Grrgle"] = {
1272402,
},
["Collect Cuddly Peach Grrgle"] = {
1272403,
},
["Collect Lush Garden Window"] = {
1272404,
},
["Shocking Trident"] = {
1272408,
1280255,
1280256,
1280257,
1280263,
1280285,
},
["Voided"] = {
1272410,
},
["[DNT] Local Vehicle - Carrying on Back (Husband)"] = {
1272414,
},
["Sunfire Spiral"] = {
1272415,
},
["Peer into the Abyss"] = {
1272416,
},
["Voidrush"] = {
1272422,
1272778,
},
["Avatar of Retribution"] = {
1272426,
},
["Avatar of Wrath"] = {
1272427,
},
["Avatar of Protection"] = {
1272428,
},
["Ore Chunks"] = {
1272429,
1272433,
1275965,
1275967,
},
["Soulforged Blades"] = {
1272432,
},
["Preparing Salts"] = {
1272438,
1273026,
},
["[DNT] Kill Credit: Helped Retrieve Objects"] = {
1272442,
},
["Root Self & Invis (Permanent)"] = {
1272445,
},
["Chi Transfer"] = {
1272452,
1272454,
},
["Volatile Instinct"] = {
1272453,
1272462,
},
["Ultradon Cuirass"] = {
1272460,
},
["Interdimensional Parcel Signal"] = {
1272463,
},
["Extra Kick"] = {
1272464,
},
["Spirit of the Mender"] = {
1272471,
},
["Holy Avatar"] = {
1272478,
1272489,
},
["Cosmic Toll"] = {
1272479,
},
["Cosmic Bell"] = {
1272482,
},
["Collect Glazed Sin'dorei Vial"] = {
1272499,
},
["Collect Shadow Council Torch"] = {
1272500,
},
["Collect Resizable All-Purpose Gear"] = {
1272501,
},
["Collect Home Defense Gadget"] = {
1272502,
},
["Collect Stranglekelp Sack"] = {
1272504,
},
["Collect Dalaran Sun Sconce"] = {
1272505,
},
["Collect Joybuzz's Joyful Wall of Trains"] = {
1272506,
},
["Collect Gilnean Spare Saddle"] = {
1272507,
},
["Collect Heart of the Forest Banner"] = {
1272509,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_PA_innBench_01.M2"] = {
1272510,
},
["Collect Zul'Aman Flame Cradle"] = {
1272511,
},
["Collect Hexed Tomb Brazier"] = {
1272512,
},
["Collect Amani Warding Hex"] = {
1272513,
},
["Collect Amani Fishing Canoe"] = {
1272514,
},
["Collect Worn Amani Oar"] = {
1272515,
},
["Collect Void Elf Bedroll"] = {
1272516,
},
["Collect Auspicious Curio Display"] = {
1272517,
},
["Collect Auspicious Inkmaster's Desk"] = {
1272518,
},
["Collect Auspicious Tree of Fortune"] = {
1272519,
},
["Collect Auspicious Golden Carp Lantern"] = {
1272520,
},
["Collect Auspicious Imperial Lion"] = {
1272521,
},
["Creep Spit"] = {
1272527,
1273159,
},
["Spawn Orb [DNT]"] = {
1272537,
},
["Valdrakken Wall Shelf"] = {
1272572,
},
["[DNT] Destroy Summoning Pylon Cosmetic"] = {
1272573,
},
["[DNT] Ping Reinforcements"] = {
1272574,
},
["Heart of the Forest Banner"] = {
1272575,
},
["Brann-O-Vision 3000"] = {
1272576,
},
["Aspirant's Ringed Banner"] = {
1272578,
},
["Umbral Veil"] = {
1272579,
},
["Gilnean Spare Saddle"] = {
1272580,
},
["Dark and Stormy"] = {
1272583,
},
["Rolled Scarab Rug"] = {
1272588,
},
["[dnt] Q03 - salt ai cast trigger"] = {
1272589,
},
["Scrying Storms"] = {
1272590,
1272592,
1280911,
1280912,
},
["Creepspatter"] = {
1272598,
},
["Holy Fervor"] = {
1272609,
1272666,
},
["[DNT] Gossip Cooldown Aura"] = {
1272610,
},
["[dnt] 12.0 Z1 - Q03 - Extra Action Button Aura (DAS)"] = {
1272612,
},
["Dalaran Sun Sconce"] = {
1272614,
},
["Clear Transmog Outfit"] = {
1272615,
1283375,
},
["Channel Anguish"] = {
1272616,
},
["Push Flier"] = {
1272650,
1291123,
},
["Rift Miasma"] = {
1272653,
},
["[DNT] Detect Invis - Quest Zone-Specific 1"] = {
1272661,
},
["Dalaran Sewer Gate"] = {
1272662,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Untagged - Full Round [MARKER]"] = {
1272663,
},
["Joybuzz's Joyful Wall of Trains"] = {
1272676,
},
["Weapon of Wind"] = {
1272678,
},
["Water Pull"] = {
1272679,
},
["Dungeon: Windrunner Spire"] = {
1272680,
},
["Creep Impact"] = {
1272683,
},
["Martial Agility"] = {
1272685,
},
["Home Defense Gadget"] = {
1272688,
},
["Rending Tear"] = {
1272689,
1272726,
},
["Astalor's Anguish Agitator"] = {
1272690,
1272693,
1272720,
},
["Umbral Sight"] = {
1272691,
},
["[DNT] Umbral Sight - Distract"] = {
1272692,
},
["Zenith Stomp"] = {
1272694,
1272696,
1291484,
},
["FX Testing - Enchant Visual [DNT]"] = {
1272695,
},
["Agitated Anguish"] = {
1272698,
},
["Spirit of the Vindictive"] = {
1272699,
},
["Spirit of the Defender"] = {
1272700,
},
["[DNT] Misplaced Unit Despawn Timer (30 sec)"] = {
1272706,
},
["Resizable All-Purpose Gear"] = {
1272707,
},
["Channel: Shadow Necromancy Ball (With Pool) [DNT]"] = {
1272709,
},
["Glazed Sin'dorei Vial"] = {
1272712,
},
["Channel: Void Necro Hands [DNT]"] = {
1272714,
},
["Stranglekelp Sack"] = {
1272715,
},
["Reveal Cloaked Foes"] = {
1272717,
},
["Dungeon: Murder Row"] = {
1272718,
},
["Teach Taxi Nodes - Founders Point - (POC)"] = {
1272721,
1272943,
1272944,
},
["Shadow Council Torch"] = {
1272723,
},
["Teach Taxi Nodes - Razorwind Shores - (POC)"] = {
1272724,
},
["Dungeon: Magisters' Terrace"] = {
1272725,
},
["Dungeon: Maisara Caverns"] = {
1272727,
},
["Teach Taxi Nodes - Both Neighborhoods - (POC)"] = {
1272728,
},
["Dungeon: Den of Nalorakk"] = {
1272730,
},
["Dungeon: The Blinding Vale"] = {
1272731,
},
["[DNT] Launch Threshold Breadcrumb"] = {
1272732,
},
["[DNT] To Launch or Not to Launch Breadcrumb"] = {
1272733,
},
["Dungeon: Voidscar Arena"] = {
1272734,
},
["Dungeon: Nexus-Point Xenas"] = {
1272735,
},
["Housing Fixup Aura"] = {
1272741,
},
["Spawning"] = {
1272745,
},
["<DNT> Quest Credit"] = {
1272751,
1272752,
1272835,
1272839,
},
["Ward of Light"] = {
1272756,
1272769,
},
["(DNT) Battlegrounds"] = {
1272757,
},
["[DNT] On Your Plot"] = {
1272762,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Unfound - 1.5 min | Timer - 01:30"] = {
1272764,
},
["Wall 4 Trigger"] = {
1272768,
},
["Singular Strikes"] = {
1272770,
},
["Wall 1 Trigger"] = {
1272774,
},
["Twilight Seekers"] = {
1272775,
},
["Summoning 101"] = {
1272780,
1273875,
},
["Tiger Fang"] = {
1272781,
},
["Venomous Ascension"] = {
1272782,
1272784,
},
["[DNT] AoE Un-Phase"] = {
1272783,
},
["Trials of the Florafaun Hunter"] = {
1272785,
},
["[dnt] Anguish Channeling / Precast"] = {
1272786,
},
["[DNT] Talking Head: ZA Scenario C1 S3"] = {
1272788,
},
["Aura Farming"] = {
1272792,
},
["[dnt] 12.0 Z1 - Prey Linear - Q03 - Periodic Anguish at Paladin"] = {
1272797,
},
["[DNT] Talking Head: ZA Scenario C2 S2"] = {
1272798,
},
["[DNT] Talking Head: ZA Scenario C3 S4"] = {
1272799,
},
["[dnt] Q03 Periodic Anguish Missiles Aura"] = {
1272802,
},
["Collect Arakkoan Alchemist's Concoction"] = {
1272805,
},
["Collect Arakkoan Alchemist's Bottle"] = {
1272806,
},
["[DNT] Talking Head: ZA Scenario C4 S2"] = {
1272807,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NE_Druid_StoneRune01.M2"] = {
1272808,
},
["Light's Judgement"] = {
1272809,
1272810,
1272813,
1272814,
},
["+1000 Aura"] = {
1272811,
},
["Abyssal Burst"] = {
1272815,
1272820,
},
["Captivated"] = {
1272816,
},
["Improved Consume"] = {
1272817,
},
["Infectious Rake"] = {
1272824,
},
["Singed Spirit"] = {
1272832,
},
["+10000 Aura"] = {
1272833,
},
["Maximum Aura"] = {
1272834,
},
["-10000 Aura"] = {
1272841,
},
["Umbral Blade"] = {
1272842,
},
["Heritage of the Haranir"] = {
1272845,
},
["Alncrazed Rage"] = {
1272846,
},
["Summoning 404"] = {
1272848,
1273856,
},
["Initiator's Edge"] = {
1272849,
1272850,
},
["Normal Prey Kill Cleanup [DNT]"] = {
1272851,
},
["Waycrest Gryphon"] = {
1272853,
},
["Medusa"] = {
1272858,
1302962,
},
["[dnt] Channel: Anguish Beam to Target"] = {
1272860,
},
["[DNT] Holding Arm Bone"] = {
1272865,
},
["Aura of Light"] = {
1272867,
},
["Collect Decorated Underground Table"] = {
1272869,
},
["Collect Loamm Bartering Stall"] = {
1272870,
},
["Collect Ceramic Loamm Bowl"] = {
1272871,
},
["Collect Zaralek Candles"] = {
1272872,
},
["Collect Loamm Archway"] = {
1272873,
},
["Collect Gooey Niffen Jar"] = {
1272874,
},
["Collect Zaralek Snail Cart"] = {
1272875,
},
["Collect Strong Sniffin' Incense"] = {
1272876,
},
["Collect Underdecorated Underground Table"] = {
1272877,
},
["Collect Loamm Wheelpot"] = {
1272878,
},
["Collect Kilnmaster's Bucket"] = {
1272879,
},
["[DNT] Destroy Summoning Pylon - Ping Bunny"] = {
1272898,
},
["[DNT] Niffen Loamm Wheelpot"] = {
1272901,
},
["Illusory Deceit"] = {
1272903,
1272933,
1272935,
1272972,
1273098,
},
["Void Wound"] = {
1272936,
},
["[dnt] Dispel Magic Visuals"] = {
1272938,
},
["Telluric Leyblossom"] = {
1272939,
1272942,
},
["[DNT] Niffen Loamm Wheelpot - Giant"] = {
1272940,
},
["[dnt] Summon Coalesced Anguish"] = {
1272945,
},
["Eye of Antenorian"] = {
1272946,
1272948,
1273005,
1273121,
},
["Fishstalker's Determination"] = {
1272951,
},
["[DNT] Approach Ping"] = {
1272952,
},
["[DNT] Offering Ping"] = {
1272953,
},
["[DNT] Coalesced Anguish summon missile"] = {
1272956,
1305722,
1305726,
1306751,
},
["Void Elf Demon Hunter"] = {
1272958,
},
["Curse Surge 02 - Scenario Aura"] = {
1272961,
},
["Stage Two"] = {
1272966,
1280127,
},
["[DNT] Void Power - Update Stacks"] = {
1272969,
},
["Cosmic Tendrils"] = {
1272971,
},
["[DNT] Title"] = {
1272974,
1273016,
1273018,
1277737,
1277740,
},
["[DNT] Combat Phase Aura"] = {
1272983,
},
["The Darkway - Thalyssra Talking Head - Step 2"] = {
1272985,
},
["The Darkway - Thalyssra Talking Head - Step 3"] = {
1272986,
},
["The Darkway - Thalyssra Talking Head - Step 4"] = {
1272987,
},
["Precise Killer"] = {
1272989,
},
["12.0.0 [BEH] Holy Bolt Volley - IGC"] = {
1272992,
},
["Fresh Mucus Membrane"] = {
1272996,
},
["Voidstorm Victuals"] = {
1272997,
},
["Endgame Essentials"] = {
1272998,
},
["Collect Evening Circle Room"] = {
1273003,
1276735,
},
["Venom Barrage Impact"] = {
1273014,
},
["Quietus Celeris"] = {
1273017,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Full Win None Tagged [MARKER]"] = {
1273022,
},
["[dnt] Q06 - salt ai cast trigger"] = {
1273025,
},
["[DNT] Bones Cosmetic Aura"] = {
1273029,
},
["Bloodcurdling Shriek"] = {
1273034,
},
["Mass Casualty"] = {
1273035,
},
["Throw Other Arm"] = {
1273037,
1291601,
},
["Collect \"Hol'da\" Board Game"] = {
1273056,
},
["Holy Reinforcements"] = {
1273058,
1273066,
},
["Arakkoan Alchemist's Bottle"] = {
1273064,
},
["Arakkoan Alchemist's Concoction"] = {
1273070,
},
["Mass Execution"] = {
1273075,
},
["Portal to Netherstorm"] = {
1273076,
},
["Portal to Loamm"] = {
1273078,
},
["Mod Scale 90-110% + Illusion Cosmetic"] = {
1273079,
},
["[DNT] Blood Pool"] = {
1273080,
1277897,
},
["Toss Meat"] = {
1273082,
1273083,
1291387,
},
["Submit to Astalor"] = {
1273088,
},
["[dnt] 12.0 Z1 - Q06 - Extra Action Button Aura (DAS)"] = {
1273090,
},
["Waterfog Shield"] = {
1273091,
1273150,
},
["Summon T1 - Writhing Young"] = {
1273092,
1290825,
},
["Summon T2 - Writhing Young"] = {
1273095,
},
["Warrior of Light Swing"] = {
1273099,
},
["<DNT> Egg Warning"] = {
1273100,
1273111,
},
["Complete Ingredients Task - Blessing Increase Cover Spell (ERW)"] = {
1273101,
},
["Lucky Lynx Locket"] = {
1273106,
},
["Ensemble: Courtier's Crimson Vestments"] = {
1273109,
},
["[DNT] Event Complete - Push Loot"] = {
1273127,
},
["Kai"] = {
1273131,
},
["Collect Deactivated Consortium Translocation Portal"] = {
1273136,
},
["Collect Hearty Niffen Grub"] = {
1273137,
},
["Collect Zul'Aman Brazier Post"] = {
1273138,
},
["Collect [DNT] [AUTOGEN] 12DU_MaisaraHills_Ritual_EncounterAltar01.M2"] = {
1273139,
},
["Blessing Visual - Soul Missile [DNT]"] = {
1273142,
},
["Deadly Insight"] = {
1273147,
1277131,
1277134,
1277136,
},
["Unwavering Determination"] = {
1273148,
},
["(DNT) Arcantina 08 - Nisha and Cyrus"] = {
1273151,
},
["Path of the Falling Star"] = {
1273154,
},
["Raptor Swipe!"] = {
1273155,
1275630,
},
["Death's Requiem"] = {
1273158,
1273375,
1286915,
},
["Necrotic Presence"] = {
1273161,
},
["[DNT] Shoot - Recoil"] = {
1273162,
},
["Abundant!"] = {
1273164,
},
["Scourgeshard Empowerment"] = {
1273298,
},
["[dnt] Q06 Periodic Anguish Missiles Aura"] = {
1273299,
},
["[dnt] 12.0 Z1 - Prey Linear - Q06 - Periodic Anguish at Player"] = {
1273300,
},
["Speed of Victory"] = {
1273301,
},
["[dnt] Player Channels Onto Crystal with Astalor"] = {
1273307,
1273310,
},
["Warmed By A Cold Fire"] = {
1273308,
},
["[DNT] Name Override - Karybdos"] = {
1273309,
},
["[DNT] Name Override - Gorgarus"] = {
1273311,
},
["[DNT] Name Override - Carnidon"] = {
1273315,
},
["Neverending Hunt"] = {
1273319,
},
["Make Your Offering"] = {
1273321,
},
["Flame of Ether"] = {
1273322,
},
["[DNT] Make Offering Boss Emote"] = {
1273325,
},
["Persist!"] = {
1273331,
1283780,
},
["Hibernation"] = {
1273333,
},
["Relaxing Flow"] = {
1273337,
1286521,
},
["Moment of Simplicity"] = {
1273340,
},
["Raid Buff Highlight Soft Lock"] = {
1273352,
},
["AI Brain - Generic - Spell Visual: Flight Touchdown [SitGroundDown] (Hufton)"] = {
1273355,
},
["Solar Barrier"] = {
1273356,
1273358,
},
["Gleaming Sunmote"] = {
1273357,
1294776,
},
["Heirlooms of Atal'Aman: Quiver"] = {
1273365,
},
["Victorious Tactic"] = {
1273371,
},
["Stage Three"] = {
1273378,
},
["Honed Edge"] = {
1273390,
},
["Creeping Flame"] = {
1273394,
},
["Preparations Proved"] = {
1273396,
},
["[DNT] Talking Head: Scenario C1 S1"] = {
1273397,
},
["Corewarden's Hearthstone"] = {
1273401,
1273403,
},
["Claiming Anguish"] = {
1273407,
1283553,
},
["Stage One"] = {
1273408,
},
["Glorious Pace!"] = {
1273418,
},
["Stage Four"] = {
1273446,
},
["Stage Five"] = {
1273452,
},
["Permanence Plentitude"] = {
1273481,
},
["Lava Flows"] = {
1273485,
},
["Periodic Spawning"] = {
1273728,
1276347,
},
["Slithering Spawn"] = {
1273804,
1276351,
},
["Slithering Spawn Impact"] = {
1273816,
1276642,
},
["[dnt] 12.0 - Prey Linear - Q05 - Reclaim Anguish Singleton"] = {
1274158,
},
["Random Frontal Missiles [DNT]"] = {
1274242,
1274276,
},
["Patient Hunter"] = {
1274316,
},
["Collect Farstriders' Pride Statue"] = {
1274824,
},
["Nexus Shield"] = {
1275056,
},
["Black Miasma"] = {
1275059,
},
["[DNT] Arcane Dome - On Enter"] = {
1275121,
},
["Sanctum Translocator"] = {
1275541,
},
["Kill Credit - Reclaim Anguish (DNT)"] = {
1275547,
},
["Collect Draenei Holo-Junction"] = {
1275561,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_WaterWell01.M2"] = {
1275562,
},
["[DNT]6.0 Dungeon - Skyrech - Boss 1 - Deathplane"] = {
1275563,
1275564,
},
["[DNT]6.0 Dungeon - Skyrech - Boss 3 - Deathplane"] = {
1275573,
},
["[DNT]6.0 Dungeon - Skyrech - Boss 4 - Deathplane"] = {
1275574,
},
["[DNT]Sleep Visual Only"] = {
1275582,
},
["[DNT] Void Essence Power Bar"] = {
1275594,
},
["[DNT] Overkafanated Spline 01 - Horde"] = {
1275595,
1286446,
},
["[DNT] Overkafanated Spline 02 - Horde"] = {
1275596,
1286447,
},
["Plant Incense"] = {
1275598,
},
["[DNT] Lorewalking Elves: Catch Up Teleport"] = {
1275600,
1275601,
1275602,
1275603,
1275604,
1275605,
},
["[DNT] Jumping Puzzle Trigger Visual"] = {
1275633,
},
["Magic Net"] = {
1275638,
},
["[DNT] Generic - Update Interaction"] = {
1275652,
},
["[dnt] 12.0 Z1 - Prey Linear - Q02 - Periodic Anguish at Target"] = {
1275656,
},
["Screen Shake Area"] = {
1275686,
},
["Luxmaster 5000"] = {
1275698,
},
["[DNT] Generic Invis"] = {
1275702,
},
["Famished"] = {
1275705,
},
["Remove Nexus Shields"] = {
1275708,
},
["Racing Snail"] = {
1275717,
1275722,
1275726,
1275727,
},
["Arsenal: Twilight Blade"] = {
1275718,
},
["Hungry Dolphin Summon"] = {
1275731,
},
["Collect Fortified Amani Awning"] = {
1275754,
},
["Dolphin Vehicle Despawn"] = {
1275756,
},
["Collect Cuddly Tomato Grrgle"] = {
1275763,
},
["Collect Cuddly Lemon Grrgle"] = {
1275764,
},
["Collect Cuddly Cotton Candy Grrgle"] = {
1275765,
},
["Collect Cuddly Mint Grrgle"] = {
1275766,
},
["Collect Cuddly Magenta Grrgle"] = {
1275767,
},
["Collect Cuddly Sunset Grrgle"] = {
1275768,
},
["Collect Cuddly Mauve Grrgle"] = {
1275769,
},
["[DNT] Hovering, Wreath, Medium"] = {
1275770,
},
["Collect Cuddly Pearl Grrgle"] = {
1275771,
},
["[DNT] Lost Object Hint Visual - Distant Beacon"] = {
1275772,
},
["Collect Cuddly Charcoal Grrgle"] = {
1275773,
},
["Collect Cuddly Onyx Grrgle"] = {
1275774,
},
["Collect Cuddly Bright Grrgle"] = {
1275775,
},
["Collect Cuddly Juniper Grrgle"] = {
1275776,
},
["Summon Add 05"] = {
1275783,
1275784,
},
["Deliver Mail"] = {
1275790,
1275829,
1276296,
1276316,
1276349,
1276350,
1276362,
1276497,
},
["Viscous Infestation"] = {
1275800,
},
["Surrender to War"] = {
1275807,
1275808,
1277229,
},
["Weight of War"] = {
1275813,
1275814,
},
["Reckless Stampede"] = {
1275817,
1275818,
},
["[DNT] Kill Credit Area Trigger"] = {
1275819,
},
["Surrender to the Flame"] = {
1275820,
1275821,
1277224,
1284720,
},
["[DNT] Quest Available"] = {
1275840,
1275987,
1275988,
1275989,
1275990,
1275991,
1275992,
1275993,
1275994,
1275995,
1275996,
1275997,
1275998,
1275999,
1276000,
1276001,
1276002,
1276003,
1276004,
1276005,
1276006,
1276007,
1276008,
1276009,
1276010,
1276011,
},
["Remove Nexus Shield Cosmetic"] = {
1275849,
},
["Protect the Hatchlings"] = {
1275854,
1275855,
},
["Surrender to the Victor"] = {
1275860,
1275861,
1277226,
},
["[DNT] Snail Mail Cleanup Cancel Auras"] = {
1275862,
},
["Call Lighting"] = {
1275866,
},
["[DNT] Abandon All Snail Mail Quests"] = {
1275869,
1276382,
},
["Ensemble: Courtier's Viridian Vestments"] = {
1275879,
},
["Ensemble: Courtier's Azure Vestments"] = {
1275881,
},
["Ensemble: Courtier's Umbral Vestments"] = {
1275882,
},
["Ensemble: Courtier's Lucent Vestments"] = {
1275883,
},
["Ensemble: Augur's Crimson Garments"] = {
1275884,
},
["[DNT] Snail Mail Cleanup"] = {
1275891,
},
["Ensemble: Augur's Viridian Garments"] = {
1275892,
},
["Ensemble: Augur's Azure Garments"] = {
1275893,
},
["Ensemble: Augur's Umbral Garments"] = {
1275894,
},
["Ensemble: Augur's Lucent Garments"] = {
1275896,
},
["[DNT] Snail Mail Pick New Quest - Quest Complete"] = {
1275898,
1276398,
1276400,
1276401,
1276402,
1276403,
1276404,
1276405,
1276406,
1276407,
1276408,
1276409,
1276410,
1276411,
1276412,
1276413,
1276415,
1276416,
1276417,
1276418,
1276419,
1276420,
1276421,
1276422,
1276423,
1276424,
1276425,
},
["[DNT] Snail Mail Pick New Quest"] = {
1275899,
1276659,
1276701,
},
["Awaken the Ancients Conversation"] = {
1275959,
},
["Cursed Whirlwind"] = {
1275961,
},
["Dimension Link"] = {
1276062,
},
["[DNT] Endeavor Cover Aura"] = {
1276064,
},
["[DNT] Update Incense"] = {
1276065,
},
["Leap Into the Unknown"] = {
1276075,
1311901,
},
["Drop Incense"] = {
1276077,
},
["Incense Pickup"] = {
1276079,
},
["Victor's Presence"] = {
1276084,
},
["Guaranteed Yield"] = {
1276087,
},
["Fall Out of the Unknown"] = {
1276090,
1311902,
},
["Ensorcelled by Flame"] = {
1276097,
},
["[DNT] Channel Visual"] = {
1276098,
},
["War-Spoiled"] = {
1276106,
},
["Gilded Silvermoon Anvil"] = {
1276108,
},
["Ornamental Silvermoon Hanger"] = {
1276109,
},
["Gilded Silvermoon Hanger"] = {
1276110,
},
["Ren'dorei Anvil"] = {
1276111,
},
["Masterwork Crafting Hammer"] = {
1276112,
},
["Collect Loammy Soil"] = {
1276120,
},
["[DNT] Create Incense Aura"] = {
1276122,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_DraperySet05.m2"] = {
1276124,
},
["Hatchling Fed"] = {
1276125,
},
["Collect Cuddly Basil Grrgle"] = {
1276128,
},
["Collect Cuddly Void Grrgle"] = {
1276129,
},
["Collect Cuddly Fel Grrgle"] = {
1276130,
},
["Collect Cuddly Spectral Grrgle"] = {
1276131,
},
["Collect Cuddly Emerald Grrgle"] = {
1276132,
},
["Collect Cuddly Metallic Grrgle"] = {
1276133,
},
["Collect Cuddly Verdant Grrgle"] = {
1276134,
},
["Collect Cuddly Cobalt Grrgle"] = {
1276135,
},
["Collect Cuddly Teal Grrgle"] = {
1276136,
},
["Collect Cuddly Ochre Grrgle"] = {
1276137,
},
["Collect Spring Blossom Stepping Stone"] = {
1276140,
},
["Collect Spring Blossom Privacy Screen"] = {
1276141,
},
["Collect Spring Blossom Stepping Stone Duo"] = {
1276142,
},
["Collect Spring Blossom Stepping Stone Trio"] = {
1276143,
},
["Collect Spring Blossom Stepping Stone Collection"] = {
1276144,
},
["[DNT] Fake Quest Shader and Sparkles"] = {
1276154,
1281905,
1304228,
},
["Combine the Pieces"] = {
1276160,
},
["Burst of the Victorious"] = {
1276175,
},
["Burst of the Ambusher"] = {
1276176,
},
["Burst of the Efficient"] = {
1276178,
},
["Nose Blind"] = {
1276179,
},
["Burst of the Berserker"] = {
1276180,
},
["Dominion of Argus: Antoran Jailer"] = {
1276182,
},
["Regurgitation"] = {
1276185,
1276193,
1276220,
1278054,
1278055,
1278056,
},
["Armed [DNT]"] = {
1276187,
},
["Guard Shift Change"] = {
1276227,
},
["Start Gathering of the Elves"] = {
1276235,
},
["[DNT] Object of Interest Outline"] = {
1276236,
},
["Arcantina Orc Disguise"] = {
1276240,
1276253,
},
["Start Battle of the Bridge"] = {
1276244,
},
["Start Dawn of a New Well"] = {
1276246,
},
["Dawnfire Breath"] = {
1276247,
1276373,
},
["12.0 Local 13 Q03a Accept Hannan Leaves (JKP)"] = {
1276256,
1282413,
},
["Reintegration"] = {
1276276,
1276278,
1276369,
1276435,
1276440,
},
["Dominion of Argus: Doommaiden"] = {
1276282,
},
["Dominion of Argus: Antoran Inquisitor"] = {
1276283,
},
["Lucky Lynx Lash"] = {
1276284,
},
["12.0 [DNT] OLD (JKP)"] = {
1276290,
},
["Curse Surge 03 - Scenario Aura"] = {
1276295,
},
["Summon Noxious Frog"] = {
1276331,
1276332,
1276740,
1276741,
1276742,
1277379,
1277381,
},
["Venomous Hop"] = {
1276335,
1276336,
1276338,
},
["Sonar"] = {
1276337,
},
["Venomous Slime"] = {
1276341,
1276343,
1276344,
1276345,
1276346,
1277039,
1277097,
1281911,
1281912,
},
["Vilebranch Totem [DNT]"] = {
1276352,
},
["Summon Vilefang Wolf"] = {
1276353,
1276354,
1276781,
1276782,
1277395,
1277396,
},
["Bone Piles"] = {
1276357,
},
["[DNT] Create Key Part"] = {
1276360,
1276431,
},
["Summon Brood Mother"] = {
1276384,
1276385,
1276387,
},
["Infused Bone Piles"] = {
1276391,
},
["Hatch Spitterlings"] = {
1276392,
1276393,
1313540,
},
["Dawncrazed Halo"] = {
1276399,
1276427,
1276436,
1276468,
1276470,
},
["Princess Bloodshed"] = {
1276430,
},
["Dominant Hand"] = {
1276433,
},
["[DNT]Spawn visual"] = {
1276439,
},
["Grimoire: Imp Lord"] = {
1276452,
},
["Grimoire: Fel Ravager"] = {
1276467,
},
["Delivery Time"] = {
1276473,
1276478,
},
["[DNT] See Dolphin Chest 1"] = {
1276474,
},
["[DNT] See Dolphin Chest 2"] = {
1276475,
},
["[DNT] Detect Dolphin Chest 2"] = {
1276479,
},
["[DNT] Detect Dolphin Chest 1"] = {
1276480,
},
["Sparkburn"] = {
1276485,
},
["The Last Light"] = {
1276487,
1276495,
1276503,
1276515,
1276523,
1288932,
1289760,
1289766,
1292446,
},
["Explosion of the Soul"] = {
1276488,
},
["Collect Farstriders' Glory Statue"] = {
1276489,
},
["[DNT] Leyline Visual"] = {
1276513,
},
["Heaven & Hell"] = {
1276524,
1276525,
1276526,
1276527,
1287445,
},
["Dimension Breach"] = {
1276529,
1276531,
},
["[DNT] Has Helped Sniffenseeker 01"] = {
1276546,
},
["[DNT] Has Helped Sniffenseeker 02"] = {
1276548,
},
["[DNT] Has Helped Sniffenseeker 03"] = {
1276549,
},
["[DNT] Has Helped Sniffenseeker 04"] = {
1276550,
},
["[DNT] Has Helped Sniffenseeker 05"] = {
1276551,
},
["[DNT] Has Helped Sniffenseeker 06"] = {
1276552,
},
["[DNT] Sniffenseeker Guardian"] = {
1276553,
},
["[DNT] Sniffenseeker Guardian Aura"] = {
1276554,
},
["[DNT] Demo Shout"] = {
1276555,
},
["[DNT] Unlock - Pangolin"] = {
1276561,
},
["[DNT] Unlock - Capybara"] = {
1276562,
},
["[DNT] Unlock - Threshadon"] = {
1276563,
},
["[DNT] Unlock - Snapdragon"] = {
1276564,
},
["[DNT] Unlock - Mammoth"] = {
1276565,
},
["[DNT] Unlock - Spider"] = {
1276566,
},
["[DNT] Unlock - Rat"] = {
1276567,
},
["[DNT] Unlock - Shark"] = {
1276568,
},
["[DNT] Unlock - Forest"] = {
1276569,
},
["Blessings of Medicine"] = {
1276570,
},
["Blessings of Children"] = {
1276571,
},
["Blessings of the Depths"] = {
1276572,
},
["Blessings of Pestilence"] = {
1276573,
},
["Blessings of Travelers"] = {
1276574,
},
["Blessings of Subterfuge"] = {
1276575,
},
["Blessings of Abundance"] = {
1276576,
},
["Exit Untethered Space"] = {
1276577,
},
["Blessings of Peril"] = {
1276578,
},
["Blessings of Growth"] = {
1276579,
},
["[DNT] Exit Phase Wading EAB"] = {
1276580,
},
["[DNT] Unit of Interest Gears (<20 yds)"] = {
1276582,
1313469,
},
["Bedrock Surge"] = {
1276586,
},
["[DNT] Despawn Dolphin"] = {
1276589,
},
["[DNT] Scent Trail 1 Area Fill"] = {
1276590,
},
["Dolphin's Boredom"] = {
1276591,
},
["Venomous Summoning"] = {
1276603,
},
["Hoodwink"] = {
1276626,
},
["Midnight Skip to Level 90"] = {
1276629,
},
["[DNT] Loa Blessings - Reset"] = {
1276633,
},
["Collect Elegant Storage Table"] = {
1276634,
},
["Collect Elegant Elven Washbasin"] = {
1276636,
},
["[DNT] Loa Blessings - Unlock"] = {
1276637,
},
["Summon T1 - Soulcaller Spawn"] = {
1276643,
},
["Look Innocent"] = {
1276649,
},
["Anu'shalla, Shadow's Guidance"] = {
1276650,
},
["[DNT]Spirit Encounter Start"] = {
1276656,
},
["Stabilized Portals"] = {
1276661,
},
["Vantus Rune: Belo'ren, Child of Al'ar"] = {
1276666,
1276669,
},
["[DNT] Test Aura Stacks"] = {
1276668,
},
["Fiber of Living Agony"] = {
1276677,
1276678,
1276680,
},
["Clever Combatant"] = {
1276679,
},
["Vantus Rune: Midnight Falls"] = {
1276682,
},
["Vantus Rune: L'ura"] = {
1276683,
},
["Vantus Rune: Chimaerus the Undreamt God"] = {
1276685,
1276686,
},
["Vantus Rune: Imperator Averzian"] = {
1276687,
1276688,
},
["Sniffenseeking Timeout 01"] = {
1276690,
},
["Vantus Rune: Vorasius"] = {
1276691,
1276698,
},
["Slick Delivery"] = {
1276694,
1276696,
1276697,
1276703,
},
["Sniffenseeking Timeout 02"] = {
1276695,
},
["Sniffenseeking Timeout 03"] = {
1276699,
},
["Vantus Rune: Fallen-King Salhadaar"] = {
1276704,
1276705,
},
["Vantus Rune: Vaelgor & Ezzorak"] = {
1276708,
1276709,
},
["Vantus Rune: Lightblinded Vanguard"] = {
1276711,
1276712,
},
["Vantus Rune: Crown of the Cosmos"] = {
1276714,
1276715,
},
["[DNT] Sniffenseeker Timeout 01 - Convo"] = {
1276728,
},
["[DNT] Sniffenseeker Timeout 02 - Convo"] = {
1276729,
},
["[DNT] Sniffenseeker Timeout 03 - Convo"] = {
1276732,
},
["Cosmetic - On Fire (Ghostly) [DNT]"] = {
1276733,
},
["Tyrant's Oblation"] = {
1276746,
1276767,
},
["Collect Preyseeker's Magister Effigy"] = {
1276749,
},
["Collect Preyseeker's Tinker Effigy"] = {
1276751,
},
["Ruinous Winds"] = {
1276752,
1276770,
},
["Collect Preyseeker's Ethereal Effigy"] = {
1276753,
},
["Collect Preyseeker's Breaker Effigy"] = {
1276754,
},
["Collect Preyseeker's Amani Effigy"] = {
1276755,
},
["Collect Preyseeker's Rutaani Effigy"] = {
1276756,
},
["Collect Preyseeker's Vindicator Effigy"] = {
1276757,
},
["Collect Preyseeker's Consul Effigy"] = {
1276758,
},
["Collect Preyseeker's Executor Effigy"] = {
1276760,
},
["Collect Preyseeker's Knight-Errant Effigy"] = {
1276761,
},
["Collect Preyseeker's Wretched Effigy"] = {
1276763,
},
["Collect Preyseeker's Thornspeaker Effigy"] = {
1276765,
},
["Collect Preyseeker's Twilight Effigy"] = {
1276766,
},
["Collect Preyseeker's Magister Bust"] = {
1276768,
},
["Collect Preyseeker's Tinker Bust"] = {
1276769,
},
["Herald's Resurgence"] = {
1276771,
},
["Collect Preyseeker's Ethereal Bust"] = {
1276772,
},
["Collect Preyseeker's Breaker Bust"] = {
1276773,
},
["Collect Preyseeker's Amani Bust"] = {
1276774,
},
["Collect Preyseeker's Rutaani Bust"] = {
1276775,
},
["Collect Preyseeker's Vindicator Bust"] = {
1276776,
},
["Collect Preyseeker's Consul Bust"] = {
1276777,
},
["Collect Preyseeker's Executor Bust"] = {
1276778,
},
["Collect Preyseeker's Knight-Errant Bust"] = {
1276779,
},
["Collect Preyseeker's Wretched Bust"] = {
1276780,
},
["Collect Preyseeker's Thornspeaker Bust"] = {
1276783,
},
["Lore Object [DNT]"] = {
1276784,
1276949,
1276991,
1276992,
1276996,
1276997,
1276998,
},
["Collect Preyseeker's Twilight Bust"] = {
1276785,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Crafting_Tongs01.m2"] = {
1276786,
},
["Scaling World"] = {
1276787,
},
["[DNT] Anu'shalla, Shadow's Guidance Unlocked"] = {
1276806,
},
["Ravenholdt Mint"] = {
1276809,
},
["[DNT]Paladins Mythic Full Energy (153s)"] = {
1276825,
},
["[DNT]Paladins Power Bar Color"] = {
1276827,
},
["[DNT] Bee Speed Boost"] = {
1276877,
},
["[DNT] Despawn Bees"] = {
1276879,
},
["[DNT] Arcane Acrobatics BACKUP"] = {
1276882,
},
["Awash with Anguish"] = {
1276883,
},
["Voidscatter"] = {
1276884,
},
["Dangerous Waters"] = {
1276885,
},
["[DNT] Cat Vehicle Summon NOT USED"] = {
1276888,
},
["[DNT] Endeavor Callout - Horde - Halfway 01"] = {
1276891,
},
["[DNT] Endeavor Callout - Horde - Halfway 02"] = {
1276892,
},
["[DNT] Endeavor Callout - Horde - Halfway 03"] = {
1276893,
},
["Transmute Elemental Voidcore"] = {
1276894,
},
["[DNT] Endeavor Callout - Alliance - Halfway 01"] = {
1276895,
},
["[DNT] Endeavor Callout - Alliance - Halfway 02"] = {
1276896,
},
["[DNT] Endeavor Callout - Alliance - Halfway 03"] = {
1276897,
},
["[DNT] Endeavor Callout - Horde - Complete 01"] = {
1276898,
},
["[DNT] Endeavor Callout - Horde - Complete 02"] = {
1276899,
},
["[DNT] Endeavor Callout - Horde - Complete 03"] = {
1276900,
},
["[DNT] Endeavor Callout - Alliance - Complete 01"] = {
1276901,
},
["[DNT] Endeavor Callout - Alliance - Complete 02"] = {
1276902,
},
["[DNT] Endeavor Callout - Alliance - Complete 03"] = {
1276903,
},
["[DNT] Endeavor Callout - Horde - Start 05"] = {
1276904,
},
["[DNT] Endeavor Callout - Horde - Start 01"] = {
1276905,
},
["[DNT] Endeavor Callout - Horde - Start 03"] = {
1276906,
},
["[DNT] Endeavor Callout - Horde - Start 02"] = {
1276907,
},
["[DNT] Endeavor Callout - Horde - Start 04"] = {
1276909,
},
["[DNT] Endeavor Callout - Alliance - Start 05"] = {
1276910,
},
["[DNT] Endeavor Callout - Alliance - Start 01"] = {
1276911,
},
["[DNT] Endeavor Callout - Alliance - Start 03"] = {
1276912,
},
["[DNT] Endeavor Callout - Alliance - Start 02"] = {
1276913,
},
["[DNT] Endeavor Callout - Alliance - Start 04"] = {
1276914,
},
["Say Text (DNT)"] = {
1276917,
},
["[DNT] Shadow Chisel Camera Effect"] = {
1276918,
},
["[DNT] Steward Callouts"] = {
1276932,
},
["[DNT] Event Exit - Surface"] = {
1276944,
1278274,
1287369,
},
["Imbued Shield"] = {
1276945,
},
["Curse Surge 01 - Scenario Aura"] = {
1276953,
},
["Blighted Maw"] = {
1276956,
1276960,
},
["[DNT] Arcane Acrobatics - Vehicle Auras NOT USED"] = {
1276957,
},
["Gathering Bee"] = {
1276965,
1276971,
},
["12.0 Delves - TwilightsBlade02 - V02 - Lil Loa: Summon Text (Hufton)"] = {
1276966,
},
["Mutagenic Ichor"] = {
1276977,
},
["Void Remnant"] = {
1276978,
1277015,
1277029,
},
["[DNT] Flower Area Trigger"] = {
1276979,
},
["Divine Consecration"] = {
1276981,
1276982,
1287730,
1287733,
1287734,
},
["Toxin Splatter"] = {
1276988,
},
["Toxin Covered"] = {
1276995,
},
["Mutagenic Ichor Impact"] = {
1277001,
},
["Summon Malfunction Leyline Bunny"] = {
1277004,
},
["Adjudication"] = {
1277005,
1277038,
1277046,
},
["Mutagenic Fervor"] = {
1277014,
1277028,
1288266,
},
["Summon T1 - Spawn Young"] = {
1277017,
},
["Sometimes Lucky"] = {
1277030,
},
["[DNT] Abyss Angler - Reward A"] = {
1277035,
},
["[DNT] Abyss Angler - Reward B"] = {
1277036,
},
["[DNT] Abyss Angler - Reward C"] = {
1277037,
},
["Banner Pickup"] = {
1277040,
},
["Tattered Banner"] = {
1277041,
},
["Bilepool"] = {
1277043,
1277045,
1277049,
},
["Mutilated Gash"] = {
1277051,
1285998,
},
["[DNT] Terminas Scry Blast Camera Effect"] = {
1277053,
},
["[dnt] Teleport and Kneel"] = {
1277056,
},
["Pick a Banner Carrier"] = {
1277076,
},
["Shallows Net"] = {
1277090,
},
["Triple-Thread Net"] = {
1277091,
},
["Banner Plant"] = {
1277100,
},
["[dnt] Self Kneel 3 seconds"] = {
1277110,
},
["Banner Cell Chosen By Function"] = {
1277111,
},
["Banner Cell Summon"] = {
1277113,
},
["Greater Felbolt"] = {
1277116,
},
["Abyssal Bite"] = {
1277117,
},
["[dnt] Name Override Blood Knight"] = {
1277149,
},
["Instrument of the Divine"] = {
1277162,
},
["[DNT] Portal Closed"] = {
1277163,
},
["[DNT] Portal Open"] = {
1277164,
},
["Open the Cache"] = {
1277169,
},
["Collect Haranir Canopy Bed"] = {
1277171,
},
["Collect Fungarian Vine Fence"] = {
1277172,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Navigation_Fence02.m2"] = {
1277173,
},
["Collect Preyseeker's Plinth"] = {
1277174,
},
["Collect Preyseeker's Ornate Plinth"] = {
1277175,
},
["Collect Preyseeker's Ren'dorei Effigy"] = {
1277176,
},
["Collect Preyseeker's Farstrider Effigy"] = {
1277177,
},
["Collect Preyseeker's Ren'dorei Bust"] = {
1277178,
},
["Collect Preyseeker's Farstrider Bust"] = {
1277179,
},
["Sunderstrikes"] = {
1277183,
},
["Achievement Banners"] = {
1277186,
},
["Planted Banner"] = {
1277188,
},
["Sanctuary Chess Collection"] = {
1277191,
},
["[DNT] Terminas Cosmetic for UseStanding"] = {
1277193,
},
["Hotfix/General Purpose - Zone Aura: Data Cleanup [DNT]"] = {
1277197,
1319683,
},
["[DNT] Target Missed"] = {
1277202,
},
["[DNT] Lysikas Would Be Proud - Credit"] = {
1277211,
},
["Unholy Vitality"] = {
1277235,
},
["Sapstick Lurkers"] = {
1277243,
},
["Cynosure of Twilight"] = {
1277264,
},
["Prey: Normal Difficulty"] = {
1277272,
},
["[DNT] Set Facing"] = {
1277276,
},
["Unstable Mechagon Re-Localizatron"] = {
1277282,
},
["Morning Breeze"] = {
1277302,
},
["Combine Pages of Sonnets"] = {
1277307,
},
["Technician's Spectacles"] = {
1277314,
1277316,
1277319,
},
["Destroy a Banner"] = {
1277318,
},
["Void Resurgence"] = {
1277320,
},
["KCtP: Visionstone Activated [DNT]"] = {
1277322,
},
["[DNT]Boss 3 Initial Knockback"] = {
1277357,
},
["Gates of the Abyss"] = {
1277358,
},
["Generic Bunny"] = {
1277366,
1277368,
},
["Flag Campaign (DNT)"] = {
1277369,
1285137,
1285180,
1285181,
},
["PH: Prop Hunt - Battlefield - 4 players (2v2)"] = {
1277373,
},
["The Voidforge"] = {
1277384,
},
["Wavecaller's Might"] = {
1277386,
},
["Collect High-Mounted Razorwind Bowl Chandelier"] = {
1277392,
},
["Collect Razorwind Bowl Chandelier"] = {
1277393,
},
["Collect Low-Hanging Razorwind Bowl Chandelier"] = {
1277394,
},
["Lightbloom Shield"] = {
1277404,
},
["Orweyna's Petalwing"] = {
1277407,
1277409,
1294144,
1294164,
},
["[DNT] Campaign Phasing - Ch 1 - Atal'Aman - ON"] = {
1277408,
},
["[DNT] Campaign Phasing - Ch 1 - Atal'Aman - Off"] = {
1277410,
},
["Portal to Icecrown Citadel"] = {
1277411,
},
["Portal to Algeth'ar Academy"] = {
1277414,
},
["Portal to Eredath"] = {
1277416,
},
["Restoring Pages"] = {
1277423,
},
["[DNT]12.0 Dungeon - Generic - Drop PC Combat"] = {
1277432,
},
["Worldsoul Satchel"] = {
1277436,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Furniture_Table01.m2"] = {
1277437,
},
["<DNT> Direct"] = {
1277438,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Furniture_Table03.m2"] = {
1277439,
},
["Collect March on Quel'Danas Vanquisher's Aureate Trophy"] = {
1277440,
},
["Collect Dreamrift Vanquisher's Aureate Trophy"] = {
1277441,
},
["Collect Voidspire Vanquisher's Aureate Trophy"] = {
1277442,
},
["Armory of Light"] = {
1277443,
},
["Chi Warding"] = {
1277444,
1277446,
},
["Increase Blessing by 9 [DNT]"] = {
1277450,
},
["Cosmosis: Gloom"] = {
1277470,
},
["Cosmosis: Nullbeam"] = {
1277471,
},
["Cosmosis: Dread Breath"] = {
1277472,
},
["Cosmosis: Void Howl"] = {
1277473,
},
["Conduit Active"] = {
1277474,
},
["Generic - Scale NPC by 100%"] = {
1277480,
},
["[DNT] Stay Awhile Aura - Cancel"] = {
1277523,
1277525,
},
["[DNT] Q15a - Play Conversation"] = {
1277528,
},
["[DNT] Q15a - Skip Conversation"] = {
1277529,
},
["PH: Prop Hunt - Battlefield - 10 players (7v7)"] = {
1277531,
},
["Horde Prompt (DNT)"] = {
1277536,
},
["Teleport to Silvermoon (DNT)"] = {
1277537,
},
["[DNT] Q15a - Conversation Finished"] = {
1277538,
},
["Generic - Scale NPC by -20%"] = {
1277545,
},
["Unload"] = {
1277548,
},
["[DNT] Hold Mug"] = {
1277552,
1285377,
},
["12.0.5 Prop Hunt - Reward Chest - Reward Chest - Already Opened"] = {
1277560,
},
["Midnight Expulsion"] = {
1277561,
1277562,
},
["Learned From You Scene (DNT)"] = {
1277563,
},
["Through the Eyes"] = {
1277565,
},
["12.0.5 Event - Prop Hunt - Scenario - Boot from Instance"] = {
1277568,
},
["12.0.5 Event - Prop Hunt - Scenario - Boot from Instance - Confirm"] = {
1277570,
},
["Critical Precision"] = {
1277572,
},
["[dnt] 12.0 Z4 - Local 14 - Q08 - Cleanup Buffs"] = {
1277594,
},
["Lightwood Launch"] = {
1277649,
},
["Collect Elegant Cushioned Chaise"] = {
1277650,
},
["Generic - Spawn Alpha (25%)"] = {
1277653,
},
["Orweyna Hates Amarakk Scene (DNT)"] = {
1277656,
},
["Writhing Infection"] = {
1277661,
},
["Venomous Fallout"] = {
1277664,
1277665,
1277666,
},
["Orweyna Can Apologize Scene (DNT)"] = {
1277667,
},
["[DNT] Looted Boar - Transform CDI"] = {
1277668,
},
["Collect Spring Blossom Tea Set"] = {
1277669,
},
["Collect Spring Blossom Table"] = {
1277670,
},
["Collect Lush Garden Fungal Table"] = {
1277671,
},
["Collect Auspicious Wooden Chair"] = {
1277672,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Barrel02.M2"] = {
1277673,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Barrel02_Open.M2"] = {
1277674,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Bench_Long01.M2"] = {
1277675,
},
["Nether Siphoner"] = {
1277679,
},
["[DNT] Quest Tracking"] = {
1277680,
},
["Arcanergized!"] = {
1277682,
},
["Herald"] = {
1277683,
},
["Boss Beam Cosmetic [DNT]"] = {
1277688,
1277689,
},
["12.0.5 Prop Hunt - End of Game, after looting reward chest"] = {
1277695,
},
["Definitely Not a Rock"] = {
1277697,
},
["[DNT] Cosmetic Phase Aura - Eshaye 2"] = {
1277698,
},
["Check Three In a Row Banners"] = {
1277699,
},
["A Little Hurt"] = {
1277700,
},
["Kickin' Can"] = {
1277701,
},
["Ambiguous Rock"] = {
1277702,
},
["[DNT] Talking Head: ZA Scenario C1 S1"] = {
1277703,
},
["Another's Treasure"] = {
1277704,
1277705,
},
["Flowing Flame"] = {
1277706,
},
["12.1 Delves - TwilightsBlade02 - V04 - Relics: Rewards Cutoff (Hufton)"] = {
1277712,
},
["Arcane - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1277713,
},
["[DNT] Mechagon Jump Pad - Maintain Aura"] = {
1277716,
},
["[DNT] Arator Aura"] = {
1277732,
},
["High-Value Beasts"] = {
1277733,
},
["[DNT] Dark Orb"] = {
1277735,
},
["Mind-Seeker"] = {
1277744,
1278116,
1278123,
1278126,
1278127,
},
["Sporecharged"] = {
1277745,
1277747,
1277761,
},
["Cover Fire"] = {
1277749,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_LampPost01.m2"] = {
1277750,
},
["[DNT] [AUTOGEN] Collect - Anim doesn't play - Self-Pouring 590 Quel'Lithien Red"] = {
1277751,
},
["Destroy Banners on Completion"] = {
1277758,
},
["Collect Gilded Silvermoon Gazebo"] = {
1277766,
},
["Grazed"] = {
1277767,
},
["[DNT] Energy Portal"] = {
1277768,
},
["[DNT] Ethereal Energy Beam"] = {
1277771,
},
["Throw Ribcage"] = {
1277772,
1291596,
},
["Searing Motivation"] = {
1277776,
1277797,
1279157,
},
["Wind Beam - [DNT]"] = {
1277786,
},
["Skiff Convo"] = {
1277789,
},
["Never Say Sorry Scene (DNT)"] = {
1277793,
},
["Brutal Chop"] = {
1277799,
},
["Thisalee And Zen'Tabra Scene (DNT)"] = {
1277800,
},
["Carrying Ethereal Battery"] = {
1277801,
},
["Toss Battery"] = {
1277802,
1278135,
1295003,
},
["[DNT] Toss Battery - Impact Damage"] = {
1277803,
},
["Precise Cutter"] = {
1277804,
},
["Demonic Portal <DNT>"] = {
1277805,
1277806,
},
["Return and Ceremony Scene (DNT)"] = {
1277807,
},
["Fierce Slashes"] = {
1277809,
},
["Collect Lush Garden Hedge"] = {
1277810,
},
["Collect Lush Garden Fungal Planter"] = {
1277811,
},
["Collect Lush Garden Fungal Picnic"] = {
1277812,
},
["Collect Spring Blossom Lantern"] = {
1277813,
},
["Collect Spring Blossom Tranquility Garden"] = {
1277814,
},
["Collect Spring Blossom Pond"] = {
1277815,
},
["Collect Soulcoiler Canopy"] = {
1277817,
},
["Collect Flat Snakeskin Canopy"] = {
1277818,
1306508,
},
["[dnt] 12.0 Z4 - Local 14 - Q08b - Necklace in hand (DAS)"] = {
1277831,
},
["Complete Scene (DNT)"] = {
1277833,
},
["For the Horde"] = {
1277849,
},
["[dnt] 12.0 Z4 - Local 14 - Q08b - Gaze at necklace while standing (DAS)"] = {
1277853,
},
["Active Prey Hunt [DNT]"] = {
1277861,
},
["Fire EVERYTHING!"] = {
1277863,
},
["Deplete Energy Deflectors"] = {
1277869,
},
["[DNT] Summon Ethereal Battery"] = {
1277871,
},
["[DNT] Place Battery on Mech's Back"] = {
1277873,
},
["Deplete Power"] = {
1277875,
},
["12.1 Delves - TwilightsBlade02 - V04 - Snake: Spawn Spell (Hufton)"] = {
1277878,
},
["12.1 Delves - TwilightsBlade02 - V04 - Snake: Instakill (Hufton)"] = {
1277884,
},
["Ensemble: Preyseeker's Refined Armor"] = {
1277891,
},
["Ensemble: Preyseeker's Sleek Armor"] = {
1277892,
},
["Ensemble: Preyseeker's Rugged Armor"] = {
1277893,
},
["Ensemble: Preyseeker's Polished Armor"] = {
1277894,
},
["Redirecting Power"] = {
1277898,
},
["[DNT] Phase Change"] = {
1277907,
1277917,
1277929,
1277944,
1277947,
1277992,
1278000,
},
["Dialog (DNT)"] = {
1277910,
},
["Painting [DNT]"] = {
1277925,
},
["Entering..."] = {
1277927,
1277930,
1279032,
1279033,
1279036,
1279037,
1279038,
1279039,
1279939,
1279940,
1279941,
1280138,
1280139,
1297301,
1297303,
1297734,
},
["[DNT] Holding Ingredients"] = {
1277938,
},
["[DNT] Incense Materials Cover Spell"] = {
1277939,
},
["Zul'jan Dialog (DNT)"] = {
1277948,
},
["Gillfish"] = {
1277952,
},
["Summon Shadow Spark"] = {
1277954,
},
["12.0.5 Event - Prop Hunt - Prop - Basic Furniture - Exit"] = {
1277973,
},
["Glow [DNT]"] = {
1277974,
},
["Collect Short Hanging Tavern Lantern"] = {
1277985,
},
["Collect Saltfang Shoals Large Garden Cluster"] = {
1277986,
},
["Collect Razorwind Cactus Large Garden Cluster"] = {
1277987,
},
["Collect Razorwind Blooms Large Garden Cluster"] = {
1277988,
},
["Collect Runetotem's Bounty Large Garden Cluster"] = {
1277989,
},
["Collect Cragthorn Highlands Large Garden Cluster"] = {
1277990,
},
["Collect Outer Banks Large Garden Cluster"] = {
1277991,
},
["Spear Vault"] = {
1277993,
1278006,
1278008,
},
["Collect Founder's Point Large Garden Cluster"] = {
1277994,
},
["Collect Brumewood Hollow Large Garden Cluster"] = {
1277995,
},
["Collect Gilded Oaks Large Garden Cluster"] = {
1277996,
},
["Collect Stoneveil Ridge Large Garden Cluster"] = {
1277997,
},
["Collect Granite Cobblestone Path Corner"] = {
1277998,
},
["Collect Granite Cobblestone Path Arc"] = {
1277999,
},
["Fractillus Energize"] = {
1278007,
},
["Collect Hanging Tavern Lantern"] = {
1278013,
},
["Collect Long Hanging Tavern Lantern"] = {
1278014,
},
["[DNT] Has Helped Sniffenseeker - Always On"] = {
1278021,
},
["[DNT] Sniffenseeker Always On Cover"] = {
1278025,
},
["Flesh Shredder"] = {
1278027,
},
["Are We the Baddies Scene (DNT)"] = {
1278036,
},
["Collect Altar of the Shul'ka"] = {
1278045,
},
["[DNT] Grant Kill Credit To Self - Good Neighbor [5] NO WORLD TEXT"] = {
1278046,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Crate02_Open.M2"] = {
1278050,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Rug03.M2"] = {
1278051,
},
["Empowered Deflectors"] = {
1278057,
},
["[DNT] Channel: Read Floating Book, Troll Lich"] = {
1278058,
},
["Channel: Ethereal Arcane Beam to Target [DNT]"] = {
1278059,
},
["Eternal Volley"] = {
1278063,
1278064,
1278065,
1278066,
},
["[DNT] Aln Visibility"] = {
1278069,
},
["[DNT] Dead, Random Pose"] = {
1278070,
},
["[DNT] Random Arcane Charge"] = {
1278072,
},
["Unstable Ley Rift"] = {
1278074,
},
["Blighted Snakes"] = {
1278078,
},
["[DNT] Adjustment"] = {
1278081,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_Zandalari_Mask_01.M2"] = {
1278082,
},
["[dnt] 12.0 Z4 - Local 14 - Q10 - Necklace in hand (DAS)"] = {
1278087,
},
["[DNT] Restrain Ultradon"] = {
1278089,
},
["Dundun's Abundant Travel Method"] = {
1278093,
1278094,
1278095,
1278096,
1278097,
},
["[DNT] Summon Bomber Skiff"] = {
1278117,
},
["[dnt] 12.0 Z4 - Local 14 - Q10 - Veraan gaze at necklace (DAS)"] = {
1278119,
},
["[DNT] Periodic Channel Trigger"] = {
1278124,
},
["Root Self [DNT]"] = {
1278128,
},
["Area Sleep (TEST)"] = {
1278129,
},
["[dnt] Veraan Title Override"] = {
1278130,
},
["Season 17 Warning [DNT]"] = {
1278131,
},
["[dnt] Void-Torn Survivor Override"] = {
1278132,
},
["[DNT] Place Battery in Skiff (Cosmetic)"] = {
1278140,
},
["Plungedrop"] = {
1278147,
},
["Chaotic Void Maw"] = {
1278151,
1278152,
},
["Match the Cards"] = {
1278155,
},
["Lindormi's Guidance"] = {
1278156,
1284818,
},
["Shadow Spears"] = {
1278157,
1278160,
1278161,
},
["Exposing Ley Lines"] = {
1278211,
},
["Siphoning Visual"] = {
1278212,
},
["Student Projects"] = {
1278216,
},
["[SUN] Play Movie"] = {
1278217,
},
["Mushroom Mania"] = {
1278218,
},
["Shadowguard Survivors"] = {
1278219,
},
["Toss Spectral Snacks"] = {
1278220,
},
["Cosmetic Healing Touch (Caster)"] = {
1278222,
},
["Cosmetic Healing Touch (Target)"] = {
1278224,
},
["Collect Granite Cobblestone Long Path"] = {
1278237,
},
["Collect Granite Cobblestone Path"] = {
1278238,
},
["Play StayAwhile ZKM 1 [DNT]"] = {
1278240,
},
["Play StayAwhile ZKM 2 [DNT]"] = {
1278241,
},
["StayAwhile Chat Bubble [DNT]"] = {
1278242,
1285651,
1285661,
1285683,
1285684,
},
["Singular Transit"] = {
1278244,
},
["[DNT] Credit: Three Jump"] = {
1278255,
},
["[dnt] 12.0 Z4 - Local 01 - Q04 - Player pings eggs on contact (DAS)"] = {
1278259,
},
["Ritual Accessories"] = {
1278260,
},
["[DNT] Fire Clean Ping"] = {
1278261,
},
["Explode TEST (Hufton)"] = {
1278262,
},
["[DNT] Oil Burn"] = {
1278266,
},
["Tall Beam Toggle Position"] = {
1278268,
1278746,
1278750,
1278770,
1278867,
1278891,
1278897,
1278907,
1278975,
1278979,
1278982,
},
["Channel: Shadow Beam to Target [DNT]"] = {
1278271,
},
["Cleansing Altar"] = {
1278275,
1278928,
},
["Nullification Salvo"] = {
1278278,
1278279,
},
["Cancel Stay a While (DNT)"] = {
1278747,
1291394,
},
["[DNT] Bounce"] = {
1278751,
},
["[DNT] Water Orb"] = {
1278752,
1316792,
},
["Collect March on Quel'Danas Vanquisher's Gleaming Trophy"] = {
1278755,
},
["Collect Dreamrift Vanquisher's Gleaming Trophy"] = {
1278756,
},
["Collect Voidspire Vanquisher's Gleaming Trophy"] = {
1278757,
},
["(DNT) Post Arcantina TLS Event"] = {
1278760,
},
["[DNT]Affix Cast"] = {
1278763,
1284788,
},
["Benthar's Scarlet Spire"] = {
1278764,
1278765,
1287462,
1287463,
},
["[DNT] Skip Midnight Intro - Flag Campaign"] = {
1278767,
},
["Tendrils"] = {
1278771,
},
["Malevolent Boons"] = {
1278772,
1291098,
},
["Outlying Dangers"] = {
1278774,
},
["Magical Alarm Bells"] = {
1278775,
1291112,
},
["Treasures in the Depths"] = {
1278776,
},
["[dnt] 12.0 Z4 - Local 05 - Q03 - Boss Cave (DAS)"] = {
1278778,
},
["[DNT] Skip Midnight Intro - Teleport"] = {
1278779,
},
["Manifestations"] = {
1278786,
1291110,
},
["Natural Resilience"] = {
1278789,
1278800,
},
["[DNT] Door VFX, Z1 Unique"] = {
1278791,
},
["Friendly"] = {
1278793,
},
["12.1 Delves - TwilightsBlade02 - V04 - Wall Spears: Ping (Hufton)"] = {
1278794,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 01: Interact, Untripped (Hufton)"] = {
1278797,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 01: Interact, Tripped (Hufton)"] = {
1278798,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 02: Interact, Untripped (Hufton)"] = {
1278868,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 02: Interact, Tripped (Hufton)"] = {
1278869,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 03: Interact, Tripped (Hufton)"] = {
1278870,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 04: Interact, Tripped (Hufton)"] = {
1278871,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 05: Interact, Tripped (Hufton)"] = {
1278872,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 03: Interact, Untripped (Hufton)"] = {
1278873,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 04: Interact, Untripped (Hufton)"] = {
1278874,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 05: Interact, Untripped (Hufton)"] = {
1278875,
},
["[DNT] Create Area Trigger"] = {
1278876,
1284178,
},
["Ensemble: Depthdiver Vestments"] = {
1278883,
},
["Ensemble: Abundant Raiment"] = {
1278884,
},
["[DNT] Chloe Test"] = {
1278885,
},
["Dream Guide"] = {
1278886,
1278914,
1292031,
},
["[PH] Hara'ti Set - Yellow"] = {
1278887,
},
["[PH] Hara'ti Set - Blue"] = {
1278888,
},
["[DNT] Chloe Test 2"] = {
1278889,
},
["Energy Pipe: Explosion"] = {
1278890,
},
["Hearty Silvermoon Parade"] = {
1278895,
},
["Hearty Blooming Feast"] = {
1278909,
},
["Hearty Quel'dorei Medley"] = {
1278915,
},
["[DNT] Skip Eversong Intro - Flag Campaign"] = {
1278916,
},
["Hearty Harandar Celebration"] = {
1278929,
},
["Look like Player"] = {
1278961,
},
["[DNT] Reuse"] = {
1278962,
},
["Vehicle Look like Player"] = {
1278966,
},
["Trembling Screech"] = {
1278970,
},
["[DNT] Random Arcane Charge - Large"] = {
1278971,
},
["[DNT] Prop Hunt: Spellbreaker Outfit On Vehicle"] = {
1278973,
},
["[DNT] Prop Hunt: Mage-Hunter Outfit On Vehicle"] = {
1278976,
},
["[DNT] Prop Hunt: Arcane Ranger Outfit On Vehicle"] = {
1278977,
},
["[DNT] Loa Blessings - Hook"] = {
1278980,
},
["[DNT] Talking Head: ZA Scenario C2 S3"] = {
1278981,
},
["Set Proxy Target"] = {
1278993,
1297518,
},
["[DNT] [AUTOGEN] Collect DR_DRAENEI_HOLORUNES02.M2 - Do not use - duplicate"] = {
1278996,
},
["Collect Eye of Acherus"] = {
1278997,
},
["Collect Crucible Votive Rack"] = {
1278998,
},
["Collect Amani Training Dummy"] = {
1278999,
},
["Ley Scry"] = {
1279026,
},
["[DNT] Housing - Treasure Spawned - Alliance"] = {
1279027,
},
["[DNT] Housing - Treasure Spawned - Horde"] = {
1279048,
},
["Energized Barrel"] = {
1279049,
},
["[DNT] Cancel Treasure Aura - Horde"] = {
1279060,
},
["Shards of Dundun!"] = {
1279071,
},
["Devouring Host Banner"] = {
1279076,
},
["[DNT] Force Resurrection"] = {
1279077,
},
["[DNT] Attack Ethereal"] = {
1279101,
1279105,
},
["Ulan Summon"] = {
1279107,
},
["Active Tunnel"] = {
1279108,
},
["Null Zone Ramp - Sound Only"] = {
1279111,
},
["12.1 Delves - Fungarians03 - V04 - Intro NPC: Interact Spell"] = {
1279112,
},
["[DNT] Hookshot Landing"] = {
1279113,
},
["Ulan Jump"] = {
1279114,
},
["[DNT] Altar Empowered"] = {
1279115,
1279116,
1279117,
1279119,
},
["Cleansed Agony"] = {
1279118,
1285770,
1285772,
1285774,
1285775,
1289759,
1289788,
1290103,
1322419,
},
["Ley Feast"] = {
1279121,
},
["[DNT] Convert Accolade Fragments to Field Accolades"] = {
1279122,
},
["Thalassian Alchemy Coveralls"] = {
1279123,
},
["Thalassian Chef's Chapeau"] = {
1279124,
},
["Thalassian Enchanter's Bonnet"] = {
1279125,
},
["Smothering Darkness"] = {
1279127,
1279130,
1279131,
1279133,
1279136,
1279137,
1279138,
},
["Thalassian Herbalist's Cowl"] = {
1279128,
},
["Thalassian Tailor's Threads"] = {
1279129,
},
["Channel: Confused Sleep (With Aggro Change) - Breath"] = {
1279139,
},
["Mask Companion"] = {
1279144,
},
["Start Event + Cast Summon [DNT]"] = {
1279160,
},
["[DNT] Cancel Treasure Aura - Alliance"] = {
1279182,
},
["Sandstone Carapace"] = {
1279185,
1279224,
1280163,
},
["Delightful Sadism"] = {
1279189,
1279208,
1279211,
1279216,
},
["Level-Up Campaign Skip"] = {
1279190,
1291689,
},
["Convo if Condition Met [DNT]"] = {
1279192,
},
["[DNT] Hookshot Landing Knockback and Parachute"] = {
1279199,
},
["Ramp Area Trigger"] = {
1279201,
},
["[DNT] Force Abandon Breadcrumb"] = {
1279210,
},
["[DNT] Hookshot"] = {
1279217,
},
["[DNT] 1. Maintain Skiff Summon"] = {
1279220,
1290761,
},
["[DNT] 2. Skiff Summon"] = {
1279222,
1290762,
},
["Corpse Drop"] = {
1279223,
1279236,
1279240,
1279242,
},
["Allied Race Unlock Widget (DNT)"] = {
1279228,
},
["[DNT] Pick Up Basket"] = {
1279243,
},
["[DNT] Na'jini Back Explosives"] = {
1279245,
},
["Harness the Cosmos"] = {
1279247,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Tags"] = {
1279277,
},
["[DNT] Zandelvari"] = {
1279278,
1282671,
},
["[DNT] Tekkan's Mine"] = {
1279279,
},
["Beacon of Fath"] = {
1279303,
},
["Collect Ornate Elven Stove"] = {
1279319,
},
["Followed by Evil"] = {
1279344,
},
["[DNT] Arcane Dome - Miniboss"] = {
1279349,
},
["Invoked Nightmare"] = {
1279350,
},
["Ritual Site"] = {
1279351,
},
["Stoneforged Sentinel"] = {
1279352,
},
["Maddening Tentacles"] = {
1279353,
},
["Crushing Void"] = {
1279354,
1279437,
},
["Toxic Binding"] = {
1279357,
1279991,
1286190,
1309344,
},
["Teleport - Parhelion Plaza (DNT)"] = {
1279358,
},
["Teleport - Torment's Rise (DNT)"] = {
1279359,
},
["Teleport - The Darkway (DNT)"] = {
1279360,
1310169,
1310170,
1310171,
},
["Teleport - Shadowguard Point (DNT)"] = {
1279361,
},
["Teleport - Sunkiller Sanctum (DNT)"] = {
1279362,
},
["Teleport - The Gulf of Memory (DNT)"] = {
1279363,
},
["Teleport - The Grudge Pit (DNT)"] = {
1279364,
},
["Teleport - Atal'Aman (DNT)"] = {
1279365,
},
["Teleport - Twilight Crypts (DNT)"] = {
1279366,
},
["Teleport - Collegiate Calamity (DNT)"] = {
1279367,
},
["Teleport - The Shadow Enclave (DNT)"] = {
1279368,
},
["Teleport - Silvermoon City Delves Hub (DNT)"] = {
1279369,
},
["[DNT] Dead Add Visual Area Trigger"] = {
1279372,
1279373,
},
["Collect Amani Blueflame Chandelier"] = {
1279374,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Ritual_Tome02_Open.m2"] = {
1279375,
},
["Collect Ornate Cosmic Table"] = {
1279376,
},
["Collect Razorwind Campfire Grill"] = {
1279377,
},
["Collect Founder's Point Hay Bale"] = {
1279378,
},
["12.1 Delves - Fungarians03 - V04 - Intro NPC: Spawn Spell"] = {
1279381,
},
["[DNT] Voidling Progress"] = {
1279385,
},
["Collect Iron Candlelight Lantern"] = {
1279396,
},
["Beast Master Warning [DNT]"] = {
1279398,
},
["[DNT] Lootable Offering Visual"] = {
1279403,
},
["[DNT] Start Convo"] = {
1279406,
},
["Cursed Presence"] = {
1279409,
1282280,
1303790,
},
["Enrage Timer"] = {
1279411,
},
["[DNT]Start"] = {
1279415,
1279416,
},
["[DNT] FlyChannelCastOmni"] = {
1279421,
},
["Carrying Fungal Pharmacon"] = {
1279438,
},
["[DNT] Voidling Shader"] = {
1279439,
},
["Cosmetic - TRIBUTE - Jeff Liu - Jheff's Fel Soul Shards [DNT]"] = {
1279442,
},
["Fungal Pharmacon"] = {
1279443,
},
["Improved Secret Technique"] = {
1279444,
},
["[DNT] Teleport Conditional"] = {
1279445,
},
["[DNT] Landlord Shield Attach"] = {
1279457,
},
["Darkspear Dashing"] = {
1279458,
},
["Iris of Oblivion"] = {
1279463,
1280914,
1282016,
1282017,
1286407,
},
["[DNT] Cancel Scrying Auras + Leave Vehicle"] = {
1279465,
},
["[DNT] Marker"] = {
1279466,
},
["[DNT] Flag Optional Objectives"] = {
1279501,
},
["Niskaran Methods"] = {
1279510,
},
["Feed the Void"] = {
1279511,
1299724,
},
["Starsplinter"] = {
1279512,
1279581,
1281466,
1281473,
1282441,
1285510,
},
["[DNT] Flag Level Up Campaign"] = {
1279520,
1279948,
},
["Eye Contract"] = {
1279521,
},
["Post Arator"] = {
1279525,
},
["[DNT] Arcane Dome - Summoned Collision"] = {
1279583,
},
["8438"] = {
1279585,
},
["Bifurcation"] = {
1279590,
1279592,
1279624,
},
["[DNT] Arcane Dome - Miniboss - Summoned Collision"] = {
1279595,
},
["Rune of Void-Touched Orbs"] = {
1279596,
1286690,
1286716,
1286721,
1287255,
1287256,
1287257,
1287258,
1287285,
1287286,
1287287,
1287288,
1287289,
},
["Rune of Self-Mending"] = {
1279603,
1287908,
},
["Rune of Void-Tainted Shell"] = {
1279604,
1287955,
},
["Rune of Lynxlike Reflexes"] = {
1279605,
1287978,
},
["Rune of Critical Power"] = {
1279609,
1287772,
},
["Rune of Burning Haste"] = {
1279610,
1287774,
},
["Rune of Masterful Cunning"] = {
1279612,
1287771,
},
["Rune of the Versatile Warrior"] = {
1279613,
1287770,
},
["Rune of Overload"] = {
1279614,
},
["Rune of Residual Energy"] = {
1279615,
},
["Rune of Echoes"] = {
1279616,
1289063,
1303048,
1303071,
},
["[DNT] Bounds"] = {
1279617,
},
["[DNT] Toss Battery - Impact Step Credit Check"] = {
1279618,
},
["Something to Say"] = {
1279619,
},
["Cosmetic - Arcane Teleport In"] = {
1279621,
1295591,
},
["Bloody Reflection"] = {
1279633,
1279656,
},
["Jin'dan Says"] = {
1279658,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NB_Nightborn_Fountain03.M2"] = {
1279660,
},
["Collect Elegant Elven Water Well"] = {
1279661,
},
["Collect Lush Garden Stable"] = {
1279662,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Candelabra01.m2"] = {
1279663,
},
["Collect Purified Folk Candle"] = {
1279664,
},
["[DNT] [AUTOGEN] Collect 12PH_Opulent_Chair_Dining_Small01.M2"] = {
1279665,
},
["Shadow Lancer"] = {
1279668,
},
["Defensive Protocol"] = {
1279669,
1283770,
},
["Collect Amani Territorial Totem"] = {
1279670,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_Anvil01.m2"] = {
1279671,
},
["Collect Open Void Elf Bedroll"] = {
1279672,
},
["Collect [DNT] [AUTOGEN] 12AL_ArmyofLight_Defense_WeaponRack01.m2"] = {
1279673,
},
["Collect Luminant Scout's Golden Fence"] = {
1279674,
},
["Carrying Overcharged Manacell"] = {
1279687,
1279689,
1282371,
1283545,
},
["Hydrating"] = {
1279690,
1280336,
1283404,
},
["Portal Generation"] = {
1279693,
},
["Portal to Western Plaguelands"] = {
1279696,
},
["[DNT] Skip Midnight Intro - Flag Campaign - No Teleport"] = {
1279707,
},
["Chamber Blight"] = {
1279708,
},
["[DNT] Soridormi Skip Fx"] = {
1279709,
},
["12.1 Delves - All - Fungal Pharmacon, Spawner: Spawn Spell"] = {
1279712,
},
["12.1 Delves - All - Fungal Pharmacon: Spawn Spell"] = {
1279713,
},
["Targeted by Voidstorm Turrets"] = {
1279714,
1279716,
},
["Grof on Zul'jan"] = {
1279718,
},
["[DNT] Create Rune Object"] = {
1279720,
},
["12.1 Delves - All - Fungal Pharmacon, Spawner: Summon"] = {
1279722,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Team Hide Time"] = {
1279723,
},
["[DNT] Flavor - Holding Rubble"] = {
1279724,
1283078,
},
["[DNT] Boss Room"] = {
1279731,
1280876,
},
["12.1 Delves - All - Ula'tek Poison Pool: Spell Visual"] = {
1279734,
},
["12.1 Delves - All - Ula'tek Poison Pool: Spawn Spell"] = {
1279749,
},
["Tokka on the Missing"] = {
1279759,
},
["[DNT] Grant Kill Credit To Self - Good Neighbor [1] NO WORLD TEXT"] = {
1279762,
},
["Fang's Curse"] = {
1279766,
},
["[DNT] Conditional Event"] = {
1279771,
1279773,
1279956,
},
["[DNT] Tum Ook Rejected"] = {
1279772,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - YOU WIN"] = {
1279774,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - YOU LOST"] = {
1279775,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - IT'S A TIE"] = {
1279778,
},
["[DNT] 12.0 Prey First Four Hunts Bonus Anguish"] = {
1279779,
},
["Maintain Aura: Farstrider Scout [DNT]"] = {
1279780,
},
["Farstrider Scout's Urgent Message"] = {
1279788,
},
["Cosmetic - TRIBUTE - Jeff Liu - Fel Channel [DNT]"] = {
1279794,
},
["Hookshot Parachute"] = {
1279801,
},
["Channel: Strangulate"] = {
1279803,
},
["Necro Explosion - Destroyed [DNT]"] = {
1279804,
},
["Orweyna's Beam [DNT]"] = {
1279806,
},
["Liadrin's Beam [DNT]"] = {
1279807,
},
["KC: Scroll Collected (DNT)"] = {
1279808,
},
["Mara'kor Says"] = {
1279814,
},
["Collect [DNT] [AUTOGEN] 12AL_ArmyofLight_Defense_Spear01.m2"] = {
1279815,
},
["Collect [DNT] [AUTOGEN] 12PH_Leg_6HU_Barracks_WoodBenchSmall.M2"] = {
1279816,
},
["[DNT]Player Check"] = {
1279817,
},
["[DNT]Player Check Ping"] = {
1279818,
},
["Cancel Blocker Aura"] = {
1279821,
},
["[DNT] emote proc aura"] = {
1279913,
1282574,
},
["[DNT] emote ping"] = {
1279914,
},
["[DNT] Damaged Fence Visuals"] = {
1279915,
},
["[DNT] Interact Sparkles (<20 yds)"] = {
1279916,
},
["[DNT] Skip Midnight Intro - Push Adventuring Quest"] = {
1279932,
},
["Drum"] = {
1279933,
},
["Ancestral Inspiration"] = {
1279935,
},
["Portal to the Darkspear Dash"] = {
1279936,
},
["[DNT] Soridormi Lounging"] = {
1279937,
},
["Haranir - WA Carry Vine (Upper Body Anim Kit) [DNT]"] = {
1279943,
},
["[DNT] Intro Skip - Soridormi - Cover"] = {
1279944,
},
["[DNT] Level Up Skip - Soridormi - Cover"] = {
1279946,
},
["Retrieve Leyline Focusers to activate"] = {
1279951,
},
["Gristly Extraction"] = {
1279953,
1287683,
},
["[DNT] Create Cure"] = {
1279962,
},
["[DNT] Z4 Scouting Map Breadcrumb Complete"] = {
1279963,
},
["Treasures of the Deep"] = {
1279964,
},
["Detoxifying Poultice"] = {
1279975,
},
["Enter Follower Dungeon [DNT]"] = {
1279984,
},
["Seed of Corruption Is Out [DNT]"] = {
1279998,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Your Hide Time"] = {
1279999,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - TagsTest"] = {
1280000,
},
["[DNT] Orweyna Healing"] = {
1280005,
},
["Sit (Chair) + Floating Wine [DNT]"] = {
1280014,
},
["Void Marked"] = {
1280015,
1280016,
1280023,
1280024,
1282399,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Tags - Your Personal"] = {
1280019,
},
["Coffer Key Glue"] = {
1280020,
},
["Player Checker [DNT]"] = {
1280025,
1280026,
},
["Cosmic Shell"] = {
1280035,
},
["[DNT] Venom  Creation - Fire"] = {
1280037,
},
["Hemo Expulsion"] = {
1280039,
1298582,
},
["Betray Mentor"] = {
1280042,
},
["Chaotic Fissure"] = {
1280051,
1280054,
1280055,
1280224,
},
["Summon - Ulan"] = {
1280056,
1280072,
1280094,
1289574,
},
["Play StayAwhile LOA - 2 [DNT]"] = {
1280058,
},
["Play StayAwhile LOA - 1 [DNT]"] = {
1280059,
},
["Enter Follower Dungeon - Maisara Caverns [DNT]"] = {
1280060,
},
["Divine Missiles"] = {
1280062,
},
["Darkspear Dasher"] = {
1280078,
1280079,
},
["Magnostatic Charge"] = {
1280095,
},
["12.1 Delves - DevouringHost01 - V04 - Impenetrable Poison: Spawn Spell"] = {
1280097,
},
["Boons"] = {
1280098,
},
["Rallying Troops"] = {
1280103,
},
["Hulking Fragment"] = {
1280106,
1280107,
1280113,
1280119,
1280125,
},
["[DNT] Fixate on Pit"] = {
1280108,
1280111,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Stuns - Your Personal"] = {
1280110,
},
["Only the Head"] = {
1280114,
},
["[DNT] Talking Head: Scenario C2 S3"] = {
1280123,
},
["Rainbow Trail"] = {
1280126,
},
["12.1 Delves - DevouringHost01 - V04 - Impenetrable Poison: Spawn Spell, Large"] = {
1280129,
},
["[DNT] Magnostatic Charge Increase (vehicle target - 5 stacks)"] = {
1280141,
},
["[DNT] Venom  Creation - Shadow"] = {
1280142,
},
["Ofi's Flame Familiar"] = {
1280143,
},
["Summon Ofi's Flame Familiar"] = {
1280144,
},
["Hover Bob [DNT]"] = {
1280145,
},
["[DNT] Magnostatic Charge Increase (vehicle target - 10  stacks)"] = {
1280148,
},
["Amani Shaman Healing"] = {
1280151,
},
["[DNT] Magnostatic Charge Increase (vehicle target - 20  stacks)"] = {
1280152,
},
["Gristly Extraction (Mask Version)"] = {
1280153,
},
["Ping Ofi Mask"] = {
1280154,
},
["Ofi Mask Goes HAM [DNT]"] = {
1280156,
},
["[DNT] Cancel SAW In Progress Aura"] = {
1280157,
},
["Caustic Crush"] = {
1280161,
1280534,
},
["12.0.5 Prop Hunt - Reward Chest - Base"] = {
1280164,
},
["Augury Abounds"] = {
1280165,
},
["Troll Scroll of Rainbow Roll"] = {
1280169,
},
["Rainbow Roll"] = {
1280170,
},
["12.1 Delves - All - Ula'tek Poison Pool: Spawn Spell, Large"] = {
1280171,
},
["Ula'tek Poison Pool"] = {
1280182,
},
["Sandblasted"] = {
1280187,
},
["Malignant Burst"] = {
1280189,
1280199,
1286872,
},
["Get Her..."] = {
1280190,
},
["Zul'jan - Post Cinematic"] = {
1280200,
},
["[Test ] Death Visual"] = {
1280204,
},
["Leapwise Grace"] = {
1280206,
1280207,
1280208,
1280209,
1280210,
1284987,
1284989,
},
["Collect Purified Elven Mirror"] = {
1280260,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Bed_Small01.M2"] = {
1280261,
},
["[DNT] Have Bees"] = {
1280272,
},
["Flower Sparkles"] = {
1280273,
},
["[DNT] Need Bees"] = {
1280277,
},
["[DNT] Bee Hint"] = {
1280279,
},
["Start Taxi"] = {
1280280,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman A: Periodic > Missile > Summon"] = {
1280283,
},
["[DNT] Magnostatic Charge Share (current target - 5 stacks)"] = {
1280284,
},
["Mistline"] = {
1280297,
},
["[DNT] Build Hex Brazier"] = {
1280303,
},
["Somber Slash"] = {
1280304,
},
["Collect Banner of Five Dawns"] = {
1280311,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NB_Nightborn_Bookshelf01_filled.M2"] = {
1280312,
},
["Collect [DNT] [AUTOGEN] 12PH_Folk_Chandelier02.m2"] = {
1280313,
},
["Collect Ula'tek Ritual Monolith"] = {
1280314,
},
["Collect Venom Scholar's Focus"] = {
1280315,
},
["[DNT] Murloc Wave Mythic"] = {
1280321,
},
["[DNT]Summon 5 Mythic"] = {
1280323,
},
["[DNT]Summon mythic fish"] = {
1280324,
},
["Amani Tribe Renown"] = {
1280327,
},
["The Hara'ti Renown"] = {
1280328,
},
["The Singularity Renown"] = {
1280329,
},
["[DNT] Take Incense"] = {
1280334,
},
["Portal to the Great Gnomeregan Run"] = {
1280335,
},
["Test Item [DNT] - Apply Poison - DISPEL TYPE"] = {
1280385,
},
["[DNT] Bloodied Corpse"] = {
1280391,
},
["Test Item [DNT] - If X is poisoned"] = {
1280395,
},
["Spell Visual"] = {
1280396,
},
["Test Item [DNT] - While X is poisoned - Buff"] = {
1280397,
},
["Test Item [DNT] - While X is poisoned"] = {
1280398,
},
["Dawn Shatter"] = {
1280401,
},
["Test Item [DNT] - When X is poisoned - DISPEL TYPE and Label Script"] = {
1280402,
},
["Test Item [DNT] - Apply Poison - Label"] = {
1280403,
},
["Test Item [DNT] - When X is poisoned - Label"] = {
1280404,
},
["Slimesplosion"] = {
1280415,
1280422,
},
["Test Item [DNT] - Dispelling a poison from X - DISPEL TYPE"] = {
1280416,
},
["Test Item [DNT] - Dispelling a poison from X - Label"] = {
1280417,
},
["Test Item [DNT] - When X has poison dispelled - Dummy Tracker"] = {
1280420,
},
["Test Item [DNT] - When X has poison dispelled"] = {
1280421,
},
["[DNT] Construction Placement Visual State with Requirement Calls"] = {
1280426,
},
["Neural Silencing"] = {
1280436,
},
["Boss Warning - Critical"] = {
1280439,
},
["Boss Warning - Medium"] = {
1280440,
},
["Boss Warning - Minor"] = {
1280441,
},
["[DNT] Charter Complete"] = {
1280446,
},
["Gnomatic Projector"] = {
1280448,
1280615,
},
["[DNT] Grant Kill Credit To Self - Turn in Hen"] = {
1280450,
},
["jktest1a"] = {
1280454,
},
["Learn Find Lumber"] = {
1280456,
},
["Grappling Maw"] = {
1280458,
1280459,
1280463,
1280464,
1283925,
1283971,
},
["Ready to Roll"] = {
1280462,
},
["Troll Roll"] = {
1280465,
},
["[DNT] slip ping - current target"] = {
1280466,
},
["Mood - Inky Blackness [DNT]"] = {
1280480,
},
["Conduit of Xoroth"] = {
1280482,
},
["[DNT] Construction Area Trigger [Special Action Button]"] = {
1280489,
},
["Build!"] = {
1280491,
1280869,
1280884,
},
["[DNT] Construction Special Action Aura"] = {
1280492,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7NB_Nightborn_Fountain02.M2"] = {
1280493,
},
["Collect Purified Kaldorei Candle"] = {
1280494,
},
["[DNT] Mood Decor - NONE"] = {
1280495,
},
["[DNT] Mood Decor - 1 - Inky Black"] = {
1280496,
},
["[DNT] Mood Decor - 2 - Stinky Bright"] = {
1280497,
},
["[DNT] Mood Decor Player Choice"] = {
1280498,
},
["Mood - Stinky Brightness [DNT]"] = {
1280499,
},
["Void-Festered Wounds [DNT]"] = {
1280528,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Waves - Caustic Crush: Area Trigger + Sound"] = {
1280535,
},
["Smuggler's Cloak"] = {
1280541,
},
["Silvermoon Agent's Drape"] = {
1280542,
},
["Scout's Cape"] = {
1280543,
},
["Farstrider's Embroidered Cover"] = {
1280544,
},
["Blood-Tempered Cape"] = {
1280545,
},
["Spellbreaker's Shroud"] = {
1280546,
},
["Polish Weapon"] = {
1280547,
},
["Vanguard of the Light"] = {
1280554,
},
["Supply Trunk"] = {
1280556,
},
["Despicable Putristalk"] = {
1280560,
},
["Makeshift Construction"] = {
1280562,
},
["[DNT] BCT Lines"] = {
1280567,
},
["Test Remove Cosmic Shell"] = {
1280588,
},
["[DNT] Cosmetic - Anim Kit"] = {
1280589,
},
["Area Trigger + Spell Visual"] = {
1280593,
},
["Tavern Mug"] = {
1280595,
},
["[DNT] Endeavor Available - Alliance"] = {
1280596,
},
["[DNT] Endeavor Available - Horde"] = {
1280597,
},
["Reduced Health"] = {
1280600,
},
["Gnomish Projection"] = {
1280607,
},
["[DNT] 12.0 - Housing - Endeavors - Available - Steward FX (RPS)"] = {
1280608,
},
["Silversun Compact Regalia"] = {
1280609,
},
["Mojo Teleport"] = {
1280612,
},
["[DNT] Gnome More Please"] = {
1280620,
},
["Alex Test Aura [DNT]"] = {
1280621,
},
["Simple Cup"] = {
1280627,
},
["[DNT] Fall"] = {
1280628,
},
["Ready to Explode!"] = {
1280640,
},
["Gnome Power!"] = {
1280642,
1283443,
},
["[DNT] [AUTOGEN] Collect 12PH_Leg_7SR_SteppingStone_B01.M2 - duplicate do not use"] = {
1280650,
},
["Enervating Volley"] = {
1280659,
},
["Darkglare Presence"] = {
1280663,
},
["Pinned!"] = {
1280668,
},
["[DNT] Mood Decor - 3 - Sunset"] = {
1280671,
},
["Cosmetic - TRIBUTE - Doug Jacobs - Hold Mug [DNT]"] = {
1280730,
},
["Cosmetic - TRIBUTE - Doug Jacobs - Drink [DNT]"] = {
1280731,
},
["Mood - Sunset [DNT]"] = {
1280732,
},
["Nether Plating"] = {
1280733,
1280940,
},
["Conqueror's Galactic Varnish"] = {
1280759,
},
["Conqueror's Galactic Lacquer"] = {
1280764,
},
["Glacial Chill"] = {
1280779,
},
["Glacial Shatter"] = {
1280780,
},
["[DNT] Mood Decor - 4 - Midnight"] = {
1280782,
},
["Mood - Midnight [DNT]"] = {
1280783,
},
["[DNT] Random Chat - Targeted - Positive"] = {
1280798,
},
["[DNT] Ook Off"] = {
1280822,
},
["[DNT] Tum Ook Transform"] = {
1280823,
},
["[DNT] Frustrated"] = {
1280824,
},
["[DNT] Recently Rejected Tum"] = {
1280825,
},
["[dnt] Surge Visuals"] = {
1280847,
},
["Collect Loose Wisps of Hay"] = {
1280848,
},
["Sophisticated Goblet"] = {
1280849,
},
["Heavy Stein"] = {
1280850,
},
["Bamboo Tray"] = {
1280851,
},
["Fury of the Serpent Mother"] = {
1280852,
1282454,
},
["Decorative Cheese"] = {
1280855,
},
["Spore Infected Corpse"] = {
1280864,
1280883,
},
["Historian's Tome"] = {
1280865,
},
["[DNT] Drowned"] = {
1280867,
},
["Kidnap Caster"] = {
1280870,
},
["Toxic Outpouring"] = {
1280871,
1280881,
1286982,
1286984,
1289523,
1289543,
1289553,
1291440,
1291497,
},
["Void Regeneration"] = {
1280880,
},
["[DNT] Boss Defeated"] = {
1280890,
},
["[DNT]Remove trigger"] = {
1280894,
},
["[DNT] End the Phase"] = {
1280898,
},
["[DNT] Hanging"] = {
1280899,
1280932,
},
["[DNT] One Health"] = {
1280900,
},
["[DNT] Noot Mounts"] = {
1280901,
},
["[DNT] Vines"] = {
1280902,
1280903,
1280933,
1280944,
1280945,
},
["Predator's Gamble"] = {
1280905,
},
["Drowning Saltfoam"] = {
1280907,
1281536,
1281537,
1281540,
1281542,
1281544,
1281663,
1293473,
},
["[DNT]Despicable Putristalk"] = {
1280909,
},
["Collect Dreamrift Vanquisher's Argent Trophy"] = {
1280916,
},
["Collect March on Quel'Danas Vanquisher's Argent Trophy"] = {
1280917,
},
["Shadow-blade Wound"] = {
1280919,
},
["[DNT] On Complete"] = {
1280920,
},
["Update Zone Aura [DNT]"] = {
1280921,
},
["Boon of Vigor"] = {
1280923,
1280924,
1280925,
},
["Light Rainfall"] = {
1280926,
},
["[DNT] Build! Special Action Highlight"] = {
1280927,
},
["Blood Knight Training Manual"] = {
1280929,
},
["Silver Hand Squire's Libram"] = {
1280930,
},
["Slitherstep"] = {
1280936,
},
["[DNT] Construction Area Trigger [Empty]"] = {
1280937,
},
["[DNT] Bound"] = {
1280941,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12BE_BloodElf_Navigation_SecretDoor03.M2"] = {
1280942,
},
["Eagle Glyph Green [DNT]"] = {
1280943,
},
["[DNT] Create Conversation Trigger"] = {
1280947,
},
["Wave Event Convo A [DNT]"] = {
1280948,
},
["Imperial Mug"] = {
1280950,
},
["[DNT] Strangulate"] = {
1280954,
},
["[DNT]Despawn Visual"] = {
1280955,
},
["[DNT] Talking Head: ZA Scenario C4 S3"] = {
1280956,
},
["[DNT] Vine Strangle"] = {
1280957,
},
["[DNT] Kill Self"] = {
1280959,
},
["Stance Mastery"] = {
1280961,
},
["Collect Sturdy Spire"] = {
1280962,
},
["Collect Elegant Spire"] = {
1280964,
},
["Collect Extravagant Chimney"] = {
1280965,
},
["Collect Bell Chimney"] = {
1280966,
},
["Collect Sturdy Winged Chimney"] = {
1280967,
},
["Collect Regal Chimney"] = {
1280968,
},
["Collect Winged Chimney"] = {
1280969,
},
["Collect Domed Dormer"] = {
1280970,
},
["Collect Regal Dormer"] = {
1280971,
},
["Collect Regal Phoenix Window"] = {
1280972,
},
["Collect Domed Phoenix Window"] = {
1280973,
},
["Collect Understated Entryway"] = {
1280974,
},
["Collect Grand Entryway"] = {
1280975,
},
["Collect Elegant Entryway"] = {
1280976,
},
["Collect Domed Roof"] = {
1280977,
1280984,
1280991,
1281073,
1281074,
1281075,
1281078,
1281081,
1281087,
1281088,
1281089,
1281090,
1281091,
1281107,
1281108,
1281109,
1281110,
1281111,
},
["Collect Engraved"] = {
1280978,
1280989,
1280990,
},
["Collect Faceted Roof"] = {
1280979,
1280985,
1280994,
1281066,
1281067,
1281068,
1281071,
1281072,
1281082,
1281083,
1281084,
1281085,
1281086,
1281102,
1281103,
1281104,
1281105,
1281106,
},
["Collect Craftsman"] = {
1280980,
1280986,
1280995,
},
["Collect Arches"] = {
1280981,
1280987,
1280993,
},
["Collect Tiered Roof"] = {
1280982,
1280983,
1281003,
1281061,
1281062,
1281063,
1281064,
1281065,
1281092,
1281093,
1281094,
1281095,
1281096,
1281097,
1281098,
1281099,
1281100,
1281101,
},
["Collect Filigree Window"] = {
1280996,
},
["Collect Planter Window"] = {
1280997,
},
["Collect Winged Window"] = {
1280998,
},
["Collect Elegant Dormer"] = {
1280999,
},
["Collect Simple Spire"] = {
1281000,
},
["Collect Faceted Spire"] = {
1281001,
},
["Collect Arched Spire"] = {
1281002,
},
["Collect Domed Phoenix Window - Plum"] = {
1281004,
},
["Collect Regal Phoenix Window - Plum"] = {
1281005,
},
["Collect Domed Phoenix Window - Charcoal"] = {
1281006,
},
["Collect Regal Phoenix Window - Charcoal"] = {
1281007,
},
["Collect Domed Phoenix Window - Emerald"] = {
1281008,
},
["Collect Regal Phoenix Window - Emerald"] = {
1281009,
},
["Collect Domed Phoenix Window - Ocean"] = {
1281011,
},
["Collect Regal Phoenix Window - Ocean"] = {
1281012,
},
["Rugged Cup"] = {
1281013,
},
["Collect Domed Phoenix Window - Sapphire"] = {
1281014,
},
["Collect Regal Phoenix Window - Sapphire"] = {
1281015,
},
["Collect Regal Dormer - Plum"] = {
1281016,
},
["Collect Regal Dormer - Charcoal"] = {
1281017,
},
["Collect Regal Dormer - Emerald"] = {
1281018,
},
["Collect Regal Dormer - Ocean"] = {
1281019,
},
["Collect Regal Dormer - Sapphire"] = {
1281020,
},
["Collect Arched Spire - Plum"] = {
1281021,
},
["Collect Arched Spire - Charcoal"] = {
1281022,
},
["Collect Arched Spire - Emerald"] = {
1281023,
},
["Collect Arched Spire - Ocean"] = {
1281024,
},
["Collect Arched Spire - Sapphire"] = {
1281025,
},
["Collect Elegant Dormer - Plum"] = {
1281027,
},
["Collect Domed Dormer - Plum"] = {
1281028,
},
["Collect Elegant Dormer - Charcoal"] = {
1281029,
},
["Collect Domed Dormer - Charcoal"] = {
1281030,
},
["Collect Elegant Dormer - Emerald"] = {
1281031,
},
["Collect Domed Dormer - Emerald"] = {
1281032,
},
["Collect Elegant Dormer - Ocean"] = {
1281033,
},
["Collect Domed Dormer - Ocean"] = {
1281034,
},
["Collect Elegant Dormer - Sapphire"] = {
1281035,
},
["Collect Domed Dormer - Sapphire"] = {
1281036,
},
["Collect Simple Spire - Plum"] = {
1281038,
},
["Collect Faceted Spire - Plum"] = {
1281039,
},
["Collect Sturdy Spire - Plum"] = {
1281040,
},
["Collect Elegant Spire - Plum"] = {
1281041,
},
["Collect Simple Spire - Charcoal"] = {
1281042,
},
["Collect Faceted Spire - Charcoal"] = {
1281043,
},
["Collect Sturdy Spire - Charcoal"] = {
1281044,
},
["Collect Elegant Spire - Charcoal"] = {
1281045,
},
["Collect Simple Spire - Emerald"] = {
1281046,
},
["Collect Faceted Spire - Emerald"] = {
1281047,
},
["Sunwing Hatchling"] = {
1281048,
},
["Collect Sturdy Spire - Emerald"] = {
1281049,
},
["Collect Elegant Spire - Emerald"] = {
1281050,
},
["Collect Simple Spire - Ocean"] = {
1281051,
},
["Collect Faceted Spire - Ocean"] = {
1281052,
},
["Collect Sturdy Spire - Ocean"] = {
1281053,
},
["Collect Elegant Spire - Ocean"] = {
1281054,
},
["Collect Simple Spire - Sapphire"] = {
1281056,
},
["Collect Faceted Spire - Sapphire"] = {
1281057,
},
["Collect Sturdy Spire - Sapphire"] = {
1281058,
},
["Collect Elegant Spire - Sapphire"] = {
1281060,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Folk_Path_SteppingStones01.M2"] = {
1281076,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Folk_Path_SteppingStones02.M2"] = {
1281077,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Folk_Path_SteppingStones03.M2"] = {
1281079,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Folk_Path_SteppingStones04.M2"] = {
1281080,
},
["Collect Elegant Entryway - Plum"] = {
1281112,
},
["Collect Elegant Entryway - Charcoal"] = {
1281113,
},
["Collect Elegant Entryway - Emerald"] = {
1281114,
},
["Collect Elegant Entryway - Ocean"] = {
1281115,
},
["Collect Elegant Entryway - Sapphire"] = {
1281116,
},
["Collect Grand Entryway - Plum"] = {
1281117,
},
["Collect Grand Entryway - Charcoal"] = {
1281118,
},
["Collect Grand Entryway - Emerald"] = {
1281119,
},
["Collect Grand Entryway - Ocean"] = {
1281120,
},
["Collect Grand Entryway - Sapphire"] = {
1281121,
},
["[DNT] Ping Ambush"] = {
1281122,
},
["Dark Meltdown"] = {
1281123,
1281131,
1281194,
},
["Collect Stone Chimney - Nutmeg"] = {
1281125,
},
["Collect Stone Chimney - Rust"] = {
1281126,
},
["Collect Stone Chimney - Ocean"] = {
1281127,
},
["Collect Stone Chimney - Mustard"] = {
1281128,
},
["Collect Stone Chimney - Forest"] = {
1281129,
},
["Collect Scrap Metal Entry - Nutmeg"] = {
1281130,
},
["Collect Scrap Metal Entry - Rust"] = {
1281132,
},
["Collect Scrap Metal Entry - Ocean"] = {
1281133,
},
["Collect Scrap Metal Entry - Mustard"] = {
1281134,
},
["Collect Scrap Metal Entry - Forest"] = {
1281135,
},
["Collect Drawbridge Entry - Rust"] = {
1281136,
},
["Collect Drawbridge Entry - Nutmeg"] = {
1281137,
},
["Collect Drawbridge Entry - Ocean"] = {
1281138,
},
["Collect Drawbridge Entry - Mustard"] = {
1281139,
},
["Collect Drawbridge Entry - Forest"] = {
1281140,
},
["Collect Covered Entry - Nutmeg"] = {
1281141,
},
["Collect Covered Entry - Rust"] = {
1281142,
},
["Collect Covered Entry - Ocean"] = {
1281143,
},
["Collect Covered Entry - Mustard"] = {
1281144,
},
["Collect Covered Entry - Forest"] = {
1281145,
},
["Collect Woodland"] = {
1281146,
1281149,
1281152,
},
["Collect Embellished"] = {
1281147,
1281150,
1281153,
},
["Collect Stone"] = {
1281148,
1281151,
1281154,
},
["Collect Woodland Chimney - Violet"] = {
1281155,
},
["Collect Woodland Chimney - Nutmeg"] = {
1281156,
},
["Collect Woodland Chimney - Forest"] = {
1281157,
},
["Collect Woodland Chimney - Plum"] = {
1281158,
},
["Collect Woodland Chimney - Ocean"] = {
1281159,
},
["Collect Woodland Chimney - Ochre"] = {
1281160,
},
["Collect Tall Relic Chimney - Violet"] = {
1281161,
},
["Collect Tall Relic Chimney - Nutmeg"] = {
1281162,
},
["Collect Tall Relic Chimney - Forest"] = {
1281163,
},
["Collect Tall Relic Chimney - Plum"] = {
1281164,
},
["Collect Tall Relic Chimney - Ocean"] = {
1281165,
},
["Collect Tall Relic Chimney - Ochre"] = {
1281166,
},
["Collect Rustic Chimney - Violet"] = {
1281167,
},
["Collect Rustic Chimney - Nutmeg"] = {
1281168,
},
["Collect Rustic Chimney - Forest"] = {
1281169,
},
["Collect Rustic Chimney - Plum"] = {
1281170,
},
["Collect Rustic Chimney - Ocean"] = {
1281171,
},
["Collect Rustic Chimney - Ochre"] = {
1281172,
},
["Collect Embellished Chimney - Violet"] = {
1281173,
},
["Collect Embellished Chimney - Nutmeg"] = {
1281174,
},
["Collect Embellished Chimney - Forest"] = {
1281175,
},
["Collect Embellished Chimney - Plum"] = {
1281176,
},
["Collect Embellished Chimney - Ocean"] = {
1281177,
},
["Criticality"] = {
1281178,
1281184,
1284702,
},
["Collect Embellished Chimney - Ochre"] = {
1281179,
},
["Collect Short Relic Chimney - Violet"] = {
1281180,
},
["Collect Short Relic Chimney - Nutmeg"] = {
1281181,
},
["Collect Short Relic Chimney - Forest"] = {
1281182,
},
["Collect Short Relic Chimney - Plum"] = {
1281183,
},
["Collect Short Relic Chimney - Ocean"] = {
1281185,
},
["Collect Short Relic Chimney - Ochre"] = {
1281186,
},
["Collect Woodland Entryway - Violet"] = {
1281187,
},
["Collect Woodland Entryway - Nutmeg"] = {
1281188,
},
["Collect Woodland Entryway - Forest"] = {
1281189,
},
["Collect Woodland Entryway - Ochre"] = {
1281190,
},
["Collect Woodland Entryway - Plum"] = {
1281191,
},
["Collect Woodland Entryway - Ocean"] = {
1281192,
},
["Collect Embellished Entryway - Violet"] = {
1281193,
},
["Collect Embellished Entryway - Nutmeg"] = {
1281195,
},
["Collect Embellished Entryway - Forest"] = {
1281196,
},
["Collect Embellished Entryway - Ochre"] = {
1281197,
},
["Collect Embellished Entryway - Plum"] = {
1281198,
},
["Collect Embellished Entryway - Ocean"] = {
1281199,
},
["Collect Rustic Entryway - Violet"] = {
1281200,
},
["Collect Rustic Entryway - Nutmeg"] = {
1281201,
},
["Collect Rustic Entryway - Forest"] = {
1281202,
},
["Collect Rustic Entryway - Ochre"] = {
1281203,
},
["Collect Rustic Entryway - Plum"] = {
1281204,
},
["Collect Rustic Entryway - Ocean"] = {
1281205,
},
["Collect Woodland Roof"] = {
1281206,
1281207,
1281208,
1281209,
1281210,
1281211,
1281224,
1281225,
1281226,
1281227,
1281228,
1281229,
1281242,
1281244,
1281245,
1281246,
1281247,
1281248,
},
["Collect Embellished Roof"] = {
1281212,
1281213,
1281214,
1281215,
1281216,
1281217,
1281230,
1281231,
1281232,
1281233,
1281234,
1281235,
1281249,
1281250,
1281251,
1281252,
1281253,
1281254,
},
["Collect Rustic Roof"] = {
1281218,
1281219,
1281220,
1281221,
1281222,
1281223,
1281236,
1281237,
1281238,
1281239,
1281240,
1281241,
1281255,
1281256,
1281257,
1281258,
1281259,
1281260,
},
["Collect Woodland Dormer - Violet"] = {
1281261,
},
["Collect Woodland Dormer - Nutmeg"] = {
1281262,
},
["Collect Woodland Dormer - Forest"] = {
1281263,
},
["Collect Woodland Dormer - Ochre"] = {
1281264,
},
["Collect Woodland Dormer - Plum"] = {
1281265,
},
["Collect Woodland Dormer - Ocean"] = {
1281266,
},
["Collect Relic Dormer"] = {
1281267,
},
["Collect Embellished Dormer - Violet"] = {
1281268,
},
["Collect Embellished Dormer - Nutmeg"] = {
1281269,
},
["Collect Embellished Dormer - Forest"] = {
1281270,
},
["Collect Embellished Dormer - Ochre"] = {
1281271,
},
["Collect Embellished Dormer - Plum"] = {
1281272,
},
["Collect Embellished Dormer - Ocean"] = {
1281273,
},
["Collect Woodland Tower - Violet"] = {
1281274,
},
["Collect Woodland Tower - Nutmeg"] = {
1281275,
},
["Collect Woodland Tower - Forest"] = {
1281276,
},
["Collect Woodland Tower - Ochre"] = {
1281277,
},
["Collect Woodland Tower - Plum"] = {
1281278,
},
["Collect Woodland Tower - Ocean"] = {
1281279,
},
["Collect Embellished Wood Tower - Violet"] = {
1281280,
},
["Collect Embellished Wood Tower - Nutmeg"] = {
1281281,
},
["Collect Embellished Wood Tower - Forest"] = {
1281282,
},
["Collect Embellished Wood Tower - Ochre"] = {
1281283,
},
["Collect Embellished Wood Tower - Plum"] = {
1281284,
},
["Collect Embellished Wood Tower - Ocean"] = {
1281285,
},
["Collect Rustic Stone Tower - Violet"] = {
1281286,
},
["Collect Rustic Stone Tower - Nutmeg"] = {
1281287,
},
["Collect Rustic Stone Tower - Forest"] = {
1281288,
},
["Collect Rustic Stone Tower - Ochre"] = {
1281289,
},
["Collect Rustic Stone Tower - Plum"] = {
1281290,
},
["Collect Rustic Stone Tower - Ocean"] = {
1281291,
},
["Collect Rustic Wood Tower - Violet"] = {
1281292,
},
["Collect Rustic Wood Tower - Nutmeg"] = {
1281293,
},
["Collect Rustic Wood Tower - Forest"] = {
1281294,
},
["Collect Rustic Wood Tower - Ochre"] = {
1281295,
},
["Collect Rustic Wood Tower - Plum"] = {
1281296,
},
["Collect Rustic Wood Tower - Ocean"] = {
1281297,
},
["Collect Embellished Stone Tower - Violet"] = {
1281298,
},
["Collect Embellished Stone Tower - Nutmeg"] = {
1281299,
},
["Nalorakk's Growl"] = {
1281300,
},
["Collect Embellished Stone Tower - Forest"] = {
1281301,
},
["Collect Embellished Stone Tower - Ochre"] = {
1281302,
},
["Collect Embellished Stone Tower - Plum"] = {
1281303,
},
["Collect Embellished Stone Tower - Ocean"] = {
1281304,
},
["Collect Woodland Window"] = {
1281305,
},
["Collect Relic Window"] = {
1281306,
},
["Collect Arched Window"] = {
1281307,
},
["Collect Lattice Window"] = {
1281308,
},
["Collect Embellished Window"] = {
1281309,
},
["[no visual][DNT] Target by iceGround within 30s"] = {
1281310,
},
["[no visual][DNT] Target by Calling within 30s"] = {
1281311,
},
["[no visual][DNT] Target by mythic bubble within 30s"] = {
1281312,
},
["Drinking Stein"] = {
1281320,
},
["Collect Scattered Wisps of Hay"] = {
1281321,
},
["Collect Windblown Wisps of Hay"] = {
1281322,
},
["Collect Trampled Wisps of Hay"] = {
1281323,
},
["Collect Mounted Founder's Point Lantern"] = {
1281324,
},
["Collect Mounted Tavern Lantern"] = {
1281325,
},
["[DNT] After Teleport - Maintain Summon"] = {
1281327,
1281497,
},
["Rusty Receptacle"] = {
1281328,
},
["Conjured Illusory Adornment - Blooming Light"] = {
1281332,
},
["Conjured Illusory Adornment - Nature's Embrace"] = {
1281333,
},
["Conjured Illusory Adornment - Voidtouched"] = {
1281334,
},
["Conjure Vellum"] = {
1281335,
1281336,
1281337,
},
["[DNT]Water Higher out of combat"] = {
1281338,
},
["[DNT] Decimus LBR Transition VFX"] = {
1281339,
},
["Endless Codex of Blooming Light"] = {
1281342,
},
["[DNT] Play Scene + Send Event"] = {
1281344,
},
["[DNT] Despawn Decimus Clone"] = {
1281345,
},
["Endless Codex of Nature's Grace"] = {
1281348,
},
["Endless Codex of the Voidtouched"] = {
1281349,
},
["[DNT] Cancel Convos + Cancel Cutscene Aura"] = {
1281350,
},
["Collect Endless Codex of Blooming Light"] = {
1281355,
},
["Collect Endless Codex of Nature's Grace"] = {
1281356,
},
["Collect Endless Codex of the Voidtouched"] = {
1281357,
},
["Wave Event Convo B [DNT]"] = {
1281362,
},
["[DNT] Jungle Spore"] = {
1281366,
},
["[DNT] Tree B - Present Marker"] = {
1281370,
},
["Submersed in Void"] = {
1281371,
1281375,
1287837,
},
["Draw in Void"] = {
1281379,
},
["Wave Event Convo C [DNT]"] = {
1281384,
},
["Wave Event Convo F [DNT]"] = {
1281385,
},
["Boss Kill RP Event"] = {
1281387,
},
["Collect Voidspire Vanquisher's Argent Trophy"] = {
1281392,
},
["[DNT] Blue Armor"] = {
1281395,
},
["Ancient Relic"] = {
1281397,
1281398,
},
["TESTING VFX [DNT]"] = {
1281400,
},
["Vacuity"] = {
1281403,
1281404,
1281408,
},
["Midnight Preseason Delves"] = {
1281407,
1304440,
},
["[DNT] Diver Suit - Speed"] = {
1281414,
},
["[DNT] Red Armor"] = {
1281415,
},
["[DNT] Black Armor"] = {
1281416,
},
["[DNT] White Armor"] = {
1281417,
},
["[DNT] Green Armor"] = {
1281418,
},
["[DNT] Purple Armor"] = {
1281419,
},
["Void Spears"] = {
1281420,
1281423,
},
["Necro Explosion - Destroyed - Way Smaller [DNT]"] = {
1281422,
},
["Ritual Underway [DNT]"] = {
1281432,
},
["[DNT] Play Soundkit - Invite Guest Kill Credit Sound"] = {
1281433,
},
["Spatial Warping"] = {
1281444,
1285486,
1285589,
1291048,
},
["Carrying items [DNT]"] = {
1281451,
},
["Sipping Glass"] = {
1281452,
},
["Void Ruptures"] = {
1281453,
},
["Umbral Edge"] = {
1281468,
},
["Fel Channeling [DNT]"] = {
1281476,
},
["[DNT] Conversations"] = {
1281487,
1281492,
1281493,
1281494,
1281495,
1287239,
1288860,
},
["[DNT] Sitting"] = {
1281489,
},
["[DNT] Flower Invis Bunny FX"] = {
1281491,
},
["[DNT] Achievement - A Most Violent Loa"] = {
1281499,
},
["[DNT] Bee Pings Flowers"] = {
1281500,
},
["[DNT] Ping Star"] = {
1281501,
},
["[DNT] Flowers Pollinated Aura"] = {
1281502,
},
["[DNT] Flowers Pollinated Cover"] = {
1281504,
},
["Emergency Shield"] = {
1281506,
},
["Rage of the Protector"] = {
1281509,
1281510,
1292350,
1292379,
1292380,
1292382,
1292386,
1292392,
1292413,
1292414,
1292415,
1292416,
1292418,
1292421,
1292422,
1292425,
1292472,
1292473,
},
["To Hell and Back"] = {
1281511,
},
["[DNT] Give Ability - Command Lynx - Aura"] = {
1281514,
},
["Command Lynx"] = {
1281515,
},
["Void-Infused Weapon"] = {
1281517,
1281760,
},
["Sling Kelp"] = {
1281521,
},
["Ashen Veil"] = {
1281528,
},
["Oblivion Rush"] = {
1281532,
1281533,
1281534,
},
["Necro Light Chest [DNT]"] = {
1281571,
},
["Guide of the Harvest"] = {
1281572,
1281573,
},
["Voidlight Bindings"] = {
1281574,
1281580,
1281581,
},
["Gravity Swipe"] = {
1281582,
},
["Snake Killer"] = {
1281600,
},
["Flash Dive"] = {
1281602,
1281605,
},
["White Out"] = {
1281638,
},
["[DNT]On Enter Combat Jump Charge"] = {
1281654,
},
["Blistering Smite"] = {
1281657,
},
["Almost Had Her"] = {
1281658,
},
["Help Noot"] = {
1281659,
},
["[DNT] Zul'jarra Fight Complete"] = {
1281660,
},
["[DNT] Noot Talk"] = {
1281661,
},
["[DNT] Despawn Noot Summon"] = {
1281662,
},
["[DNT] No Monologuing"] = {
1281664,
},
["[DNT] Zul'jarra Guardian"] = {
1281665,
},
["[DNT] Zul'jarra maintain"] = {
1281666,
},
["Cheese Board"] = {
1281667,
},
["[DNT] Cancel Flamethrower"] = {
1281668,
},
["Lit Beacon"] = {
1281673,
1281674,
},
["Enchanted Silvermoon Crystal"] = {
1281676,
},
["Silvermoon Supply Crate"] = {
1281677,
},
["Enchanted Thalassian Lantern"] = {
1281678,
},
["Enchanted Thalassian Tome"] = {
1281679,
},
["Enchanted Stationary Kit"] = {
1281680,
},
["[DNT] 6"] = {
1281681,
},
["[DNT] Spell 1"] = {
1281683,
},
["[DNT] Spell 2"] = {
1281684,
},
["[DNT] 3"] = {
1281685,
},
["[DNT] 4"] = {
1281686,
1281687,
1281688,
},
["Nurturing"] = {
1281689,
},
["Enriching"] = {
1281690,
},
["Jan'alai's Cinder"] = {
1281691,
1287065,
},
["Jan'alai's Breath"] = {
1281692,
1281693,
1286857,
1288219,
1310951,
},
["[DNT] Palim died"] = {
1281697,
},
["Ping 10yd [DNT]"] = {
1281698,
},
["Ping Vision [DNT]"] = {
1281699,
},
["Ping Anywhere [DNT]"] = {
1281700,
},
["Overbaked Donut"] = {
1281702,
},
["Portal to Faerie"] = {
1281721,
1281722,
1281723,
1281732,
1281733,
1281741,
1281753,
1281754,
1281755,
1281757,
},
["Icy Beam"] = {
1281724,
1292229,
1293929,
1293931,
1293932,
1294119,
},
["<DNT> Fog Turned On"] = {
1281726,
},
["[DNT] Periodic Test Spell"] = {
1281746,
},
["Observation Grounds"] = {
1281747,
},
["12.1 Delves - TwilightsBlade02 - V04 - Snake: Feign Death"] = {
1281752,
},
["[DNT] Mass Flower Sparkles"] = {
1281768,
},
["Avid Learner's Supply Pack"] = {
1281792,
},
["Torrential Shield"] = {
1281803,
},
["Teleport to Masters' Perch"] = {
1281818,
1281819,
},
["Storming Tempest"] = {
1281841,
1281897,
1281900,
},
["Smashing Frenzy Target Small"] = {
1281850,
},
["Constellarium"] = {
1281855,
},
["Overwhelmed by Void"] = {
1281875,
},
["[DNT] Cancel All Convos + Cancel ALO TLS"] = {
1281877,
},
["[DNT] Spell 2A"] = {
1281892,
},
["[DNT] Spell 2B"] = {
1281893,
},
["[DNT] Spell 2C"] = {
1281894,
},
["[DNT] Spell 2D"] = {
1281895,
},
["[DNT]Wind Wall Visual"] = {
1281904,
1319198,
},
["Plague Froth"] = {
1281907,
1281908,
1281910,
1281913,
1281925,
1282078,
1295672,
},
["Mind Eraser"] = {
1281909,
},
["Tenacious Wind"] = {
1281919,
},
["Ula'tek Antidote A"] = {
1281936,
},
["Ula'tek Antidote B"] = {
1281938,
},
["Ula'tek Antidote C"] = {
1281939,
},
["12.1 Delves - Mixed01 - V04 - Envenomed Denizen: Interact"] = {
1281944,
},
["12.1 Delves - Mixed01 - V04 - Envenomed Denizen: Spawn Spell"] = {
1281968,
},
["[DNT] Disable VO"] = {
1281970,
1311011,
},
["[DNT] Credit Timer and Convo cleanup"] = {
1281977,
},
["Range Buff [DNT]"] = {
1281980,
},
["Fade to Black [DNT]"] = {
1281983,
},
["Ride Me [DNT]"] = {
1281984,
1281985,
},
["Teleport to Ground [DNT]"] = {
1281989,
},
["Threat Reduction [DNT]"] = {
1281990,
},
["Update All - Self [DNT]"] = {
1281992,
},
["Dummy - Zul'jan Boss - Visibility Aura [DNT]"] = {
1281993,
},
["[DNT] Teleport to Korthia"] = {
1281996,
},
["Reminded"] = {
1281998,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - Interact"] = {
1282002,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - onSpawn"] = {
1282003,
},
["Abyssal Pool"] = {
1282004,
1282006,
1282008,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - Exit"] = {
1282015,
},
["Animated Bench"] = {
1282018,
1282100,
},
["Summon Add 06"] = {
1282025,
1282026,
},
["The Darkwell"] = {
1282027,
1282028,
},
["Blinky's Collar"] = {
1282029,
},
["[DNT] Mask VFX"] = {
1282030,
},
["Flag Tracker [DNT]"] = {
1282033,
},
["Into the Darkwell"] = {
1282034,
1282035,
1282036,
1282037,
1282039,
1282040,
1282043,
1282047,
1282048,
1282049,
1282052,
1284589,
1286406,
1292420,
},
["Vorasius"] = {
1282041,
},
["Fallen-King Salhadaar"] = {
1282042,
},
["Siege Weapon"] = {
1282045,
},
["[DNT] Switch Seat Dummy"] = {
1282063,
},
["[DNT]Stabilizing Singularity"] = {
1282064,
},
["[DNT] Tomb Time"] = {
1282066,
1282072,
},
["Gaze of Ula'tek"] = {
1282070,
1282080,
1282084,
1282087,
1308812,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - NOT WALKING"] = {
1282079,
},
["12.1 Delves - Mixed01 - V04 - Ingredients: Large"] = {
1282081,
},
["Burning Gaze of Ula'tek"] = {
1282086,
1308810,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - WALKING"] = {
1282088,
},
["[DNT] Soulcoil FX - Base"] = {
1282098,
},
["[DNT] Despawn Tomb Time"] = {
1282101,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - Temp Root"] = {
1282104,
},
["[DNT] Revert Objective Test"] = {
1282107,
},
["Heirloom Blossom Nectar"] = {
1282111,
},
["Adaptive Infection"] = {
1282114,
1282116,
1282117,
1282159,
1282184,
1298788,
},
["Flames of Atal'Utek"] = {
1282118,
1308806,
},
["[dnt] Quest Item Usable"] = {
1282121,
},
["Desperate Leap"] = {
1282139,
1282140,
1285968,
},
["[DNT] Alndust Split"] = {
1282142,
},
["[DNT] Housing - Tutorials - Feathering the Nest Failsafe - Launch"] = {
1282145,
},
["[DNT] Feathering the Nest Failsafe"] = {
1282146,
},
["[DNT] Cancel Spear Aura"] = {
1282150,
},
["[DNT] This Old Hearth Fixup"] = {
1282153,
},
["[DNT] Summon Nightmare Cache"] = {
1282157,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass"] = {
1282158,
},
["Blooming Burst"] = {
1282160,
1282161,
1282162,
1282163,
1282164,
1282165,
1282166,
1282198,
1282199,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Start"] = {
1282169,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Countdown"] = {
1282172,
},
["Damage Immune"] = {
1282186,
},
["Void Apocalypse"] = {
1282190,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Reset"] = {
1282192,
},
["Nalorakk Tears Snake [DNT]"] = {
1282194,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Pause"] = {
1282196,
},
["[DNT] Cancel Clientscene + Abandon Vehicle (No Teleport)"] = {
1282197,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Add Minute"] = {
1282200,
},
["Strength in Shadows"] = {
1282201,
1294288,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Subtract Minute"] = {
1282205,
},
["Language Hara'ni"] = {
1282215,
},
["Collect DO NOT USE - new asset coming - Well-Lit Incontinental Couch"] = {
1282216,
},
["Cosmetic - On Fire [DNT]"] = {
1282219,
1303784,
},
["Cleanup After Cutscene SFO - Cancel Version [DNT]"] = {
1282220,
},
["[DNT] Give Vista Point Rep"] = {
1282224,
1282225,
1282226,
1282227,
},
["Speared!"] = {
1282228,
},
["[DNT]Light Source"] = {
1282230,
},
["Void Cores"] = {
1282246,
},
["Cosmic Fission"] = {
1282249,
1282372,
1282390,
},
["Astral Blast"] = {
1282251,
1282252,
},
["[DNT] Talking Head: Scenario C3 S2"] = {
1282255,
},
["[DNT] Talking Head: Scenario C4 S2"] = {
1282257,
},
["[DNT] Talking Head: ZA Scenario C1 S4"] = {
1282261,
},
["Soul Impact"] = {
1282263,
},
["Gilnean Iron Charger"] = {
1282268,
},
["Charged Core"] = {
1282269,
1282373,
1282375,
},
["Second Cut"] = {
1282271,
1282417,
},
["12.1 Delves - Mixed01 - V04 - Envenomed Denizen: Turn Evil"] = {
1282273,
},
["Ambermill Traveler's Rouncey"] = {
1282274,
},
["Pyrewood Rebel's Rouncey"] = {
1282275,
},
["Gilneas Loyalist's Rouncey"] = {
1282276,
},
["[DNT] Backup Tomb Time"] = {
1282277,
},
["Prey Clutched"] = {
1282285,
},
["Volatile Venom"] = {
1282288,
1282419,
1292156,
1292157,
1292287,
1292289,
1292576,
1310005,
},
["Lightbloom Inundation"] = {
1282296,
},
["[DNT] No Tokka"] = {
1282297,
},
["Ofi's Lightning Familiar"] = {
1282299,
},
["Summon Ofi's Lightning Familiar"] = {
1282310,
},
["Atal'Utek's Fulmination"] = {
1282313,
1308975,
},
["[DNT] Cosmetic - Light Explosion Self"] = {
1282341,
},
["Cosmetic - TRIBUTE - Chris Burnett - Hold Magnifying Glass [DNT]"] = {
1282342,
},
["Sentinel Assistance"] = {
1282344,
},
["[DNT] Charter Quest Relaunch"] = {
1282349,
},
["Housing - Area Trigger Visuals - Medium Plot"] = {
1282351,
},
["Unrelenting Maelstrom"] = {
1282364,
1282365,
1282368,
},
["Enc 0 Immune (DNT)"] = {
1282370,
},
["[DNT] Toss Honeycomb - Aura"] = {
1282376,
},
["[DNT] Toss Honeycomb - Impact Damage"] = {
1282378,
},
["Toss Honeycomb"] = {
1282388,
},
["Scenario Transition - Apply [DNT]"] = {
1282391,
},
["Scenario Transition - Cancel [DNT]"] = {
1282392,
},
["Coalesced Venom"] = {
1282403,
1282408,
1299781,
},
["Core Harvest"] = {
1282412,
1282423,
1282425,
1282428,
1284580,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_Sofa_Medium01.M2"] = {
1282418,
},
["Ensemble: Gilneas Loyalist Streetwear"] = {
1282420,
},
["Ensemble: Emberstone Loyalist Streetware"] = {
1282421,
},
["Ensemble: Pyrewood Rebel Streetwear"] = {
1282424,
},
["Ensemble: Ambermill Traveler Attire"] = {
1282426,
},
["Seeping Gore"] = {
1282427,
1282480,
1282484,
1282499,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Trellis02.M2"] = {
1282432,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_WallRack02.M2"] = {
1282433,
},
["Create Overcharged Manacell"] = {
1282438,
1283540,
1289848,
},
["[DNT] Event Bonus - Random Event Triggered"] = {
1282443,
1282445,
1282446,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Summon"] = {
1282444,
},
["Collect Sin'dorei Tiffin-Style Lamp"] = {
1282449,
},
["Blossomback Arboon"] = {
1282450,
},
["Amberback Arboon"] = {
1282453,
},
["Evercore Dome Dinger"] = {
1282455,
},
["P.O.W. x3"] = {
1282456,
},
["Thalassian Competitor's Rifle"] = {
1282457,
},
["Light Dizzy"] = {
1282462,
},
["Breaker Bee"] = {
1282471,
},
["AI Brains - Talk, Question, Yes, No [STANDING] - Pt 01 - Breakable [DNT]"] = {
1282472,
},
["[dnt] Idago Freed Sound"] = {
1282479,
},
["Fangs of the Coiled Altar"] = {
1282487,
1282500,
1282512,
1282526,
1283242,
1289895,
1306584,
1306586,
},
["Boon of Persistence"] = {
1282488,
1282490,
},
["Boon of Alacrity"] = {
1282491,
1282492,
},
["Boon of Prosperity"] = {
1282493,
1282494,
1286184,
1286218,
},
["Boon of Glory"] = {
1282496,
1282497,
},
["Dominion of Argus: Lady Sacrolash"] = {
1282501,
},
["Dominion of Argus: Grand Warlock Alythess"] = {
1282502,
},
["[DND] Throne - Enter - Summon Clone"] = {
1282514,
},
["Twinfang Toxin"] = {
1282520,
1283345,
1283356,
1300322,
},
["[DNT] Restored Coffer Key"] = {
1282521,
1282530,
},
["cancel invis"] = {
1282524,
},
["Ghost Suicide"] = {
1282578,
},
["Ballast Stone"] = {
1282581,
},
["Engineering a Chilly Blaster"] = {
1282583,
},
["[DNT] Cosmetic - Holy Meditation"] = {
1282584,
},
["Drop the Blaster"] = {
1282586,
},
["Fonts of Madness"] = {
1282589,
1282596,
1282599,
1282613,
1282667,
1282673,
},
["Summon Satchel"] = {
1282592,
},
["Touch of Apathy"] = {
1282593,
},
["[DNT] Loot Summon to Threat List"] = {
1282594,
},
["Catalytic Bile"] = {
1282601,
1282602,
1282616,
1282622,
1282874,
1282931,
1287540,
},
["Mana Disrupted"] = {
1282604,
1282605,
1282610,
},
["[DNT] Cosmetic - Scroll check"] = {
1282614,
},
["[PH] Attacker Aura - Tree B"] = {
1282630,
},
["[PH] Attacker Aura - Heating Up - Tree B"] = {
1282632,
},
["12.1 Delves - All - Ula'tek Poison Pool: Spawn Spell, Large, Low"] = {
1282637,
},
["12.1 Delves - All - Ula'tek Poison Pool: Spawn Spell, Low"] = {
1282640,
},
["[DNT] Alayshen Read Idle"] = {
1282641,
},
["[DNT] Backup"] = {
1282644,
},
["[DNT] Cosmetic - Holy Scroll v2"] = {
1282645,
},
["Moonlight Ravens"] = {
1282647,
1282762,
1282764,
1283965,
1284448,
},
["[DNT] Cosmetic - Holyfire Hand"] = {
1282652,
1312031,
},
["Point Blank"] = {
1282658,
},
["12.1 Delves - Mixed01 - V04 - Ingredients: Small"] = {
1282661,
},
["12.0.1_[TAZ] Play Bartender Cameo Timeline Scene (DNT)"] = {
1282669,
},
["On the Clock"] = {
1282696,
},
["Patrols"] = {
1282714,
1291109,
},
["Tainted Corpse"] = {
1282716,
1290671,
},
["Tainted Corpses"] = {
1282739,
},
["[DNT] Sanctum's Decree"] = {
1282741,
},
["Phantasmal"] = {
1282743,
},
["Heart of the Pack"] = {
1282747,
},
["Guardian's Disdain"] = {
1282750,
1282751,
},
["[DNT] Encounter - Despawn unit if no active encounter"] = {
1282772,
},
["Ascendant Voidcore"] = {
1282778,
},
["Ascendant Voidforged"] = {
1282784,
1282787,
1282876,
},
["Collect Lush Garden Rug"] = {
1282788,
},
["Scroll of Reflection"] = {
1282789,
},
["Akiki"] = {
1282832,
},
["[DNT] Jump to Surface"] = {
1282833,
},
["[DNT] Jump to Surface - Knockback"] = {
1282835,
},
["[DNT] Jump to Surface - LOS Check"] = {
1282838,
1282840,
},
["Gral's Waders"] = {
1282846,
},
["Fade Region [DNT]"] = {
1282847,
1282850,
1282858,
},
["[DNT] 12.1 - Housing - Endeavor - Ohn'ahran Plains - Teleport (RPS)"] = {
1282855,
},
["Light Detonation"] = {
1282868,
},
["Corroding Venom"] = {
1282869,
1282873,
},
["Warp Speed"] = {
1282875,
},
["Leyline Burst"] = {
1282880,
},
["Trial of Style Situations"] = {
1282881,
},
["Equip Trial of Style Transmog Outfit"] = {
1282882,
},
["12.1 Delves - TwilightsBlade01 - V04 - Bottomless Pit: Spawn Spell"] = {
1282884,
},
["Feline Communion"] = {
1282885,
},
["Fleeting Alndust Ward"] = {
1282888,
},
["Sickening Bite"] = {
1282892,
1300263,
},
["12.1 Delves - TwilightsBlade01 - V04 - Boss: Arrival"] = {
1282896,
},
["DNT [Send Event]"] = {
1282898,
},
["[DNT] Cosmetic - Diver Helm"] = {
1282900,
},
["[DNT] Port to Orgrimmar"] = {
1282908,
},
["[DNT] Port to Stormwind"] = {
1282910,
},
["[DNT] Flag Tracking Quest - 95247"] = {
1282912,
},
["[DNT] - BETA - Flag Unlock Content Scaling"] = {
1282922,
},
["[DNT] Talking Head: ZA Scenario C3 S3"] = {
1282923,
},
["Gate Marker"] = {
1282928,
1291124,
1291125,
1291126,
},
["Storming Soulfont"] = {
1282932,
1282934,
1282942,
1282954,
1282955,
1282963,
1282965,
},
["[DNT] Ambush Alert"] = {
1282933,
},
["Void-Corrupted Hawkstrider"] = {
1282936,
},
["Iceblade Flurry"] = {
1282937,
1282945,
1282947,
},
["[DNT] Boss Emote - Ambush"] = {
1282939,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Excellence"] = {
1282940,
1294416,
1294418,
1294425,
},
["Cluster Weakness"] = {
1282944,
},
["Hero's Trove"] = {
1282946,
},
["Gate Opener"] = {
1282952,
1282958,
1291127,
1291128,
1291129,
},
["Gatekeeper"] = {
1282959,
},
["Gate Check"] = {
1282960,
1282961,
1282962,
},
["Stormscatter Orbs"] = {
1282967,
1282968,
1282969,
1282970,
},
["Dark Hold"] = {
1282981,
1282982,
},
["[DNT] Throw Treat"] = {
1282988,
},
["[DNT] Bakar Snags Treat"] = {
1282989,
},
["Throw Zapgut Gland"] = {
1282990,
},
["[DNT] Feed Credit Ping"] = {
1282992,
},
["[DNT] Shark Explode"] = {
1282998,
},
["[DNT] Shark Explode - Scale"] = {
1282999,
},
["[DNT] Talking Head: Scenario C3 S4"] = {
1283000,
},
["Ensemble: Blue Sunwalker Guard"] = {
1283002,
},
["Max Offerings Acquired"] = {
1283004,
},
["Wounding Poison"] = {
1283005,
},
["[DNT] Shark Explode - Missiles"] = {
1283015,
},
["[DNT] Kill Credit - Agility Course - Checkpoint"] = {
1283025,
},
["[DNT] Kill Credit - Agility Course - End"] = {
1283026,
},
["Trigger IGC - TSA [DNT]"] = {
1283035,
},
["Ley-Torn Skies"] = {
1283036,
},
["[DNT] Feed - Override Aura"] = {
1283056,
},
["[DNT] Kill Credit: Shark"] = {
1283059,
},
["[DNT Spawn Storm LT"] = {
1283063,
},
["Sszorak"] = {
1283077,
1286036,
},
["Hex Bolt"] = {
1283079,
},
["Mutagenic Monstrosity"] = {
1283090,
},
["[DNT] Consumptor Summon On Matrean - Periodic Aura"] = {
1283091,
},
["Mutant Regeneration"] = {
1283094,
},
["12.1 Delves - TwilightsBlade01 - V04 - Intro NPC: Taxi Cast"] = {
1283099,
},
["12.1 Delves - TwilightsBlade01 - V04 - Intro NPC: Taxi Arrival"] = {
1283102,
},
["Zan"] = {
1283105,
},
["[DNT]Energize Whole"] = {
1283125,
},
["[DNT]Energize start"] = {
1283126,
},
["Poisonous Grasp"] = {
1283131,
},
["Dredging Undertow"] = {
1283138,
1283303,
1283310,
},
["Fathom Crash"] = {
1283139,
},
["Drenching Surge"] = {
1283140,
1283149,
1283243,
},
["Combine Ascendant Voidshards"] = {
1283168,
},
["[DNT] Toxic Water"] = {
1283230,
},
["12.1 Delves - TwilightsBlade01 - V04 - Quest Target A: Spawn Spell"] = {
1283232,
},
["12.1 Delves - TwilightsBlade01 - V04 - Quest Target A1: Interact"] = {
1283235,
},
["GENERIC Spell Visual: Poof"] = {
1283240,
},
["[DNT] Wolf Pup Color Shift"] = {
1283245,
1283445,
1283446,
1283449,
1283451,
},
["Summon Webmage"] = {
1283246,
},
["12.1 Delves - TwilightsBlade01 - V04 - Quest Target A2: Interact"] = {
1283256,
},
["[dnt] Arcane Conduit Knockback"] = {
1283259,
},
["[DNT] Convo end"] = {
1283261,
},
["12.1 Delves - TwilightsBlade01 - V04 - Quest Target A3: Interact"] = {
1283262,
},
["12.1 Delves - TwilightsBlade01 - V04 - Quest Target A4: Interact"] = {
1283263,
},
["12.1 Delves - TwilightsBlade01 - V04 - Quest Target A5: Interact"] = {
1283264,
},
["Stop Timeline Scene (DNT)"] = {
1283274,
},
["Dimensional Recall"] = {
1283277,
1283278,
1283280,
1283330,
1283331,
1283332,
},
["Noxious Ground"] = {
1283281,
1283283,
1283290,
1287125,
1287133,
1287165,
1312792,
1312796,
1312797,
1314193,
},
["Attack This One"] = {
1283282,
},
["Spirit Cohesion"] = {
1283291,
1283292,
1283294,
1283302,
1283309,
},
["The Enraged Tides"] = {
1283296,
1299530,
},
["Winter Spiders"] = {
1283304,
1283305,
1283306,
1283307,
1283308,
1283363,
1284010,
},
["Diminished Alndust Ward"] = {
1283314,
},
["Control the Shrine"] = {
1283317,
},
["Twinfang Rupture"] = {
1283359,
},
["Light Lethargy"] = {
1283367,
},
["Subduer Cleanup [DNT]"] = {
1283369,
},
["Fragmented Light Shard"] = {
1283377,
1283379,
},
["Blessing Light Shard"] = {
1283378,
},
["Puzzling Crypt Relic"] = {
1283380,
},
["Relic Overload"] = {
1283381,
},
["Ensemble: Duskrunner's Painted Battle Garb"] = {
1283382,
},
["[DNT] Gate Visual"] = {
1283383,
1283384,
},
["Rainbow Runners"] = {
1283386,
},
["[DNT] Gather Zapgut Glands"] = {
1283388,
},
["Disgorge Mana"] = {
1283392,
1283396,
1283397,
1283398,
},
["Power Thirst"] = {
1283393,
1283522,
},
["Displacer Beam"] = {
1283394,
1283411,
},
["12.1 Delves - TwilightsBlade01 - V04 - Placed T1s: Spawn [Periodic Missile]"] = {
1283408,
},
["AI Brain - Generic - Spell Visual: Sleep"] = {
1283415,
},
["Move Here"] = {
1283417,
},
["Midnight Endgame"] = {
1283431,
},
["Crooked Path"] = {
1283435,
},
["12.1 Delves - TwilightsBlade01 - V04 - Intro Taxi: Convo"] = {
1283438,
},
["Endgame Pop Up"] = {
1283440,
},
["12.1 Delves - TwilightsBlade01 - V04 - Intro Taxi: Go T3 Patrol"] = {
1283450,
},
["[DNT] Ping Stray for Flee"] = {
1283452,
},
["Runner of the Gnomes"] = {
1283453,
1283454,
},
["[DNT] Flying Ethereal Ping"] = {
1283456,
},
["Great Job!"] = {
1283458,
},
["Alndust Shower"] = {
1283468,
},
["Alndust Ward"] = {
1283469,
},
["[dnt] Channel: Anguish Beam to Target (reversed)"] = {
1283472,
},
["Extinguished Faith"] = {
1283473,
},
["Pango Plating"] = {
1283490,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12SN_Snakeoid_Decor_Tendril07.m2"] = {
1283492,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12SN_Snakeoid_Decor_Tendril08.m2"] = {
1283493,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_Table_Bar_Small01.M2"] = {
1283494,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_Sconce01.M2"] = {
1283495,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 8HU_KULTIRAS_ROPELIGHTS02.M2"] = {
1283497,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 8HU_KULTIRAS_ROPELIGHTS03.M2"] = {
1283498,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 8HU_KULTIRAS_ROPELIGHTS04.M2"] = {
1283499,
},
["Collect [DNT] [AUTOGEN] 12PH_LEG_undead_alchemy_table.M2"] = {
1283500,
},
["Collect Boulder Springs Chaise"] = {
1283501,
},
["Saptor Salve"] = {
1283502,
},
["Collect [DNT] [AUTOGEN] 12PH_Shop_Spring_CherryBlossom_HangingLight01.m2"] = {
1283504,
},
["Ensemble: Sunbringer's Painted Battle Garb"] = {
1283515,
},
["[DNT] Clone Stray"] = {
1283516,
},
["[DNT] Stray Befriended"] = {
1283518,
},
["Nexus Skiff"] = {
1283519,
},
["Pet Stray"] = {
1283524,
},
["Minefield"] = {
1283525,
1283529,
1283552,
1283564,
1283614,
1289671,
1289750,
},
["[dnt] Imbuing"] = {
1283526,
},
["[DNT] Player Cred for Stray Dropoff"] = {
1283528,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - View Chest"] = {
1283532,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Summon"] = {
1283534,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Spawn [Periodic]"] = {
1283537,
},
["Nexus Feedback"] = {
1283538,
},
["Nexus Barrier"] = {
1283539,
1283543,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Victory"] = {
1283548,
},
["Guiding Pup"] = {
1283549,
1283550,
1310790,
1310791,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman A: Summon"] = {
1283551,
},
["Energy Depleted"] = {
1283554,
},
["Infiltrating!"] = {
1283556,
},
["Carrying Oddball \"Ingredient\""] = {
1283560,
1284223,
1284224,
1284225,
1307689,
1307693,
},
["12.1 Delves - TwilightsBlade01 - V04 - Oddball Ingredient, Boot: Summon"] = {
1283562,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Throw Ingredient, Boot"] = {
1283569,
},
["Venompool Trap"] = {
1283609,
1283610,
1283611,
1283617,
},
["Death Knight - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283621,
},
["Death Knight - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283622,
},
["Widow's Kiss"] = {
1283623,
},
["[DNT] Talking Head: ZA Scenario C1 S2"] = {
1283624,
},
["Demon Hunter- Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283625,
},
["Demon Hunter- Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283628,
},
["Hunter- Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283629,
},
["Hunter- Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283630,
},
["Widow's Touch"] = {
1283631,
},
["Mage - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283634,
},
["Mage - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283635,
},
["Rogue - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283637,
},
["Rogue - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283639,
},
["Warlock - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283640,
},
["Warlock - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283641,
},
["Warrior - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283642,
},
["Warrior - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283643,
},
["Set Health 75%, No Regen - Self [DNT]"] = {
1283645,
},
["Druid - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283647,
},
["Druid - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283648,
},
["Druid - Midnight PrePatch - 11.2 Class Set 2pc - Healing"] = {
1283649,
},
["Druid - Midnight PrePatch - 11.2 Class Set 4pc - Healing"] = {
1283650,
},
["Evoker - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283651,
},
["Evoker - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283652,
},
["Evoker - Midnight PrePatch - 11.2 Class Set 2pc - Healing"] = {
1283653,
},
["Evoker - Midnight PrePatch - 11.2 Class Set 4pc - Healing"] = {
1283654,
},
["Shaman - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283655,
},
["Shaman - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283656,
},
["Shaman - Midnight PrePatch - 11.2 Class Set 2pc - Healing"] = {
1283657,
},
["Shaman - Midnight PrePatch - 11.2 Class Set 4pc - Healing"] = {
1283658,
},
["Paladin - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283659,
},
["Paladin - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283660,
},
["Favoritest Toy"] = {
1283661,
1284438,
},
["Paladin - Midnight PrePatch - 11.2 Class Set 2pc - Healing"] = {
1283662,
},
["Paladin - Midnight PrePatch - 11.2 Class Set 4pc - Healing"] = {
1283663,
},
["Monk - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283664,
},
["Monk - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283665,
},
["Monk - Midnight PrePatch - 11.2 Class Set 2pc - Healing"] = {
1283666,
},
["Monk - Midnight PrePatch - 11.2 Class Set 4pc - Healing"] = {
1283667,
},
["Priest - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283668,
},
["Priest - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283669,
},
["Priest - Midnight PrePatch - 11.2 Class Set 2pc - Healing"] = {
1283670,
},
["Priest - Midnight PrePatch - 11.2 Class Set 4pc - Healing"] = {
1283671,
},
["Ensemble: Dawnchaser's Painted Battle Garb"] = {
1283673,
},
["[DNT] Cage"] = {
1283674,
},
["[DNT] Vehicle 01 - Maintain"] = {
1283676,
1285887,
},
["[DNT] Vehicle 01 - Summon"] = {
1283677,
1285886,
},
["Generic: Turn-in Circle, Cyan"] = {
1283682,
},
["[PH] Fire Bomb"] = {
1283686,
1283688,
1283694,
},
["Ascendant Nilhammer"] = {
1283706,
1283779,
},
["[DNT] Poison Missile Cosmetic"] = {
1283714,
},
["Kapara Smash"] = {
1283722,
},
["Check on Stray"] = {
1283724,
},
["Portal [DNT]"] = {
1283728,
},
["Teleport to Astalor's Sanctum"] = {
1283730,
},
["Prop Hunt Trap Choice: Void Sphere"] = {
1283748,
},
["[DNT] Ping Stray for Follow"] = {
1283752,
},
["Victory's Gain"] = {
1283753,
},
["Victory's Price"] = {
1283754,
},
["Prop Hunt Trap Choice: Sand Trap"] = {
1283759,
},
["Prop Hunt Trap Choice: Smoke and Mirrors"] = {
1283760,
},
["Prop Hunt Trap Choice: Songbird"] = {
1283762,
},
["[dnt] Health reduction no regen"] = {
1283764,
},
["[DNT] Script-Spawned Creature Monitor"] = {
1283766,
},
["Transmute Hungering Oblivium"] = {
1283781,
},
["12.0.5 Prop Hunt - Reward Chest - No Reward"] = {
1283789,
},
["Scroll of Seeking"] = {
1283790,
},
["Pufflung Bubble"] = {
1283803,
1283804,
},
["[DNT] Walkable Pup Poops"] = {
1283812,
},
["[DNT] Ping Walkable Pup"] = {
1283813,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Complete Spawn Spell"] = {
1283815,
},
["Leash Pup"] = {
1283819,
1287395,
},
["[DNT] Ping Leasher"] = {
1283820,
},
["Reset Check"] = {
1283824,
1283827,
},
["[DNT] Player Cred for Poop Pickup"] = {
1283826,
},
["Shadow Snake Fountain"] = {
1283829,
},
["Burning Snake Fountain"] = {
1283830,
},
["Bleeding Snake Fountain"] = {
1283831,
},
["Axegrinder"] = {
1283832,
1283834,
1283836,
1283839,
1283840,
1283841,
1285017,
1301081,
1301111,
1301112,
1301113,
1301114,
1302130,
1311619,
1312846,
},
["Treat Station Readiness"] = {
1283833,
},
["Zothwing Darkseeker"] = {
1283837,
},
["Zothwing Deepseeker"] = {
1283838,
},
["[DNT] Companion Roc Mount - Master - Audio"] = {
1283845,
},
["Guard Salute (DNT)"] = {
1283848,
},
["[DNT] Companion Roc Mount - Head - Avian"] = {
1283851,
},
["[DNT] Companion Roc Mount - Head - Feline"] = {
1283852,
},
["[DNT] Companion Roc Mount - Head - Draconic"] = {
1283853,
},
["12.0.5 Event - Prop Hunt - Winner's Podium - Stats - Last Hider Traveled"] = {
1283859,
},
["Summon Attendant (DNT)"] = {
1283863,
1283864,
},
["12.0.5 Event - Prop Hunt - Winner's Podium - Stats - Highest Hider Traveled"] = {
1283865,
},
["Improvided Arcane Device"] = {
1283876,
},
["Excited Earth Elemental Periodic"] = {
1283879,
},
["[DNT] Travel Pack"] = {
1283880,
},
["[DNT] Cooldown Always Secret Test Spell"] = {
1283884,
},
["[DNT] Cooldown Never Secret Test Spell"] = {
1283885,
},
["Make Grid"] = {
1283886,
},
["Rock Eruption"] = {
1283887,
1283889,
},
["[DNT] Aura Never Secret Test Spell"] = {
1283888,
},
["Mage Grid - Wall Piece"] = {
1283890,
},
["Very Large Rock"] = {
1283891,
1283893,
},
["[DNT] Aura Always Secret Test Spell"] = {
1283894,
},
["[DNT] Spell Cast Always Secret Test Spell"] = {
1283895,
},
["[DNT] Spell Cast Never Secret Test Spell"] = {
1283896,
},
["12.0.5 Prop Hunt - Winner's Podium - LABEL - Last Hider Traveled"] = {
1283898,
},
["12.0.5 Prop Hunt - Winner's Podium - LABEL - Highest Hider Traveled"] = {
1283900,
},
["[DNT] Hawkstrider Packs"] = {
1283902,
},
["[PH] Giant Eagle Sunwalker Mount Blue"] = {
1283906,
},
["Dusk-Painted Sun Roc"] = {
1283908,
},
["Flame-Painted Sun Roc"] = {
1283910,
},
["[PH] Giant Eagle Sunwalker Mount White"] = {
1283911,
},
["Nemesis Invasion"] = {
1283918,
},
["Use Hotel Back Entrance (DNT)"] = {
1283927,
},
["[DNT] Accept Treats"] = {
1283931,
},
["Coalescing Magic"] = {
1283942,
},
["Cleansing Boost"] = {
1283944,
},
["Health Abundance"] = {
1283946,
},
["Quick Magics"] = {
1283947,
},
["Speeding Away"] = {
1283948,
},
["Ritual Resiliency"] = {
1283951,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Cancel Spawn Spell"] = {
1283953,
},
["12.1 Delves - TwilightsBlade01 - V04 - T1 Melee Dupe: Spawn Spell"] = {
1283957,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron 2: Throw Ingredient"] = {
1283967,
},
["Ensemble: Blue Sunwalker Totem"] = {
1283969,
},
["Nullaeus' Grand Entrance"] = {
1283973,
},
["Ensemble: Dark Sunwalker Totem"] = {
1283980,
},
["Ritual Power"] = {
1283983,
},
["Ensemble: Gold Sunwalker Totem"] = {
1283985,
},
["Ensemble: White Sunwalker Totem"] = {
1283986,
},
["Devouring Host Boss"] = {
1283997,
},
["<DNT> Future Power"] = {
1284003,
1284004,
1284135,
1284136,
1284142,
1284143,
1284149,
1284150,
1284157,
1284158,
1284161,
1284162,
},
["Fragility"] = {
1284019,
1284469,
1284474,
1288765,
1288767,
},
["Carry Basket"] = {
1284028,
},
["Soulcoil Well"] = {
1284032,
1285620,
1285623,
1290390,
1300735,
},
["Soulcoil Rite"] = {
1284033,
1288772,
1288773,
1288780,
1290407,
},
["Uncoiled Rage"] = {
1284034,
},
["Teleport to Uldaman"] = {
1284037,
},
["[DNT] Dead Fish Poison Cosmetic"] = {
1284047,
},
["[DNT] Push Loot: Zapgut Gland"] = {
1284051,
},
["[DNT] Ping Zapgut Gland"] = {
1284052,
},
["[DNT] Summon Zapgut Gland"] = {
1284053,
},
["[DNT] Zapgut Gland Cosmetic"] = {
1284057,
},
["[DNT] Create Area Trigger @ Eel Dest"] = {
1284058,
},
["Radiation Wave"] = {
1284059,
1284064,
1284067,
},
["[DNT] Push Loot: Zapgut Gland - Dummy Missile"] = {
1284065,
},
["Dissonant Reflections"] = {
1284080,
1284081,
1284085,
},
["Dissonant Reflection"] = {
1284082,
1289906,
},
["Dissonant Realities"] = {
1284083,
},
["[DNT] Alliance Pup Guardian"] = {
1284088,
},
["Walking Pup"] = {
1284089,
1284100,
1291661,
1306222,
1306223,
},
["Mount Fix Up (DNT)"] = {
1284090,
},
["Binding Nebula"] = {
1284097,
1284101,
1284102,
1284104,
1284105,
1284106,
1284107,
1284125,
},
["[DNT] Horde Pup Guardian"] = {
1284099,
},
["Possession Barrage"] = {
1284103,
1292034,
1292036,
1292055,
1306988,
},
["Hollowing Strikes"] = {
1284109,
1284110,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Gazebo02.M2"] = {
1284111,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Path_SteppingStones01.M2"] = {
1284112,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Path_SteppingStones02.M2"] = {
1284113,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Path_SteppingStones03.M2"] = {
1284114,
},
["Collect [DNT] [AUTOGEN] 12PH_Opulent_Path_SteppingStones04.M2"] = {
1284115,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_WallLamp01.M2"] = {
1284116,
},
["Collect Purified Elven Glowlamp"] = {
1284117,
},
["Somewhat Hollowed"] = {
1284120,
},
["Very Hollowed"] = {
1284121,
},
["VERY, Very Hollowed"] = {
1284122,
},
["Tendril Grip"] = {
1284130,
},
["Slow Growth"] = {
1284131,
},
["Dry Corpses"] = {
1284132,
},
["Detoxins"] = {
1284133,
},
["Scroll Given"] = {
1284134,
},
["Boon Interference"] = {
1284137,
},
["Buff Swap"] = {
1284138,
},
["Overwhelming Protection"] = {
1284139,
},
["Cutting Through"] = {
1284140,
},
["Ritual Versatility"] = {
1284141,
},
["Under the Watchmen"] = {
1284144,
},
["General Battle"] = {
1284145,
},
["Minding Your Business"] = {
1284146,
},
["Dangerous Removal"] = {
1284147,
},
["Reversed Magics"] = {
1284152,
},
["Banner Balance"] = {
1284153,
},
["Messing With the Army"] = {
1284154,
},
["Ritual Prowess"] = {
1284155,
},
["Sanity Awareness"] = {
1284160,
},
["Less-Oppressive Magics"] = {
1284163,
},
["[DNT] Interstitial 02 - Complete"] = {
1284170,
},
["Magical Gaps"] = {
1284171,
},
["Additional Dangers"] = {
1284172,
},
["Reduced Dangers"] = {
1284173,
},
["Treasure Delving"] = {
1284174,
},
["Treasure Overwhelming"] = {
1284175,
},
["[DNT] Arm Clue"] = {
1284184,
},
["[DNT] Collar Clue"] = {
1284185,
},
["Ghost Appears"] = {
1284186,
},
["Aura: Can Click Scales"] = {
1284187,
},
["Aura: Can Click Guts"] = {
1284188,
},
["Aura: Can Click Pearl"] = {
1284189,
},
["Pungent Concoction"] = {
1284190,
},
["Living Venom"] = {
1284207,
1284209,
1284430,
1284431,
1284432,
1284445,
1284446,
1284455,
1291368,
1292441,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron 3: Throw Ingredient"] = {
1284218,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron 5: Throw Ingredient"] = {
1284219,
},
["Blessing of Abyssal Power"] = {
1284220,
},
["Wicked Scales"] = {
1284221,
1284353,
},
["Blessing of Scrying Storms"] = {
1284222,
},
["Abyssal Power"] = {
1284226,
1284227,
1284228,
1284229,
1284246,
},
["[DNT] Flag Havoc Tracking Event"] = {
1284233,
},
["Venom Coagulation"] = {
1284251,
1284252,
1284429,
1284454,
},
["Voidtinged"] = {
1284260,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Missile, Boot"] = {
1284283,
},
["Push Loot Hastily Written Note J (DNT)"] = {
1284284,
},
["Push Loot Hastily Written Note N (DNT)"] = {
1284285,
},
["Push Appropriate Letter (DNT)"] = {
1284286,
},
["[DNT] Talking Head: Scenario C4 S4"] = {
1284301,
},
["Toss on Fire"] = {
1284304,
},
["Add Ingredients"] = {
1284342,
},
["[DNT] Cancel Function Auras"] = {
1284351,
},
["[DNT] Ingredient Ping"] = {
1284354,
},
["[DNT] Ofi Summon"] = {
1284360,
},
["[DNT] No more Ofi"] = {
1284364,
},
["Setting the Egg"] = {
1284378,
},
["Hatchlings"] = {
1284380,
},
["[DNT] Cosmetic Poof"] = {
1284387,
},
["[DNT] Ping Friends"] = {
1284388,
},
["Summoning VFX [DNT]"] = {
1284390,
},
["Shrine Missiles VFX [DNT]"] = {
1284391,
},
["Activate Summoning 1 [DNT]"] = {
1284392,
},
["Activate Summoning 2 [DNT]"] = {
1284393,
},
["Summoned Skeleton VFX [DNT]"] = {
1284395,
},
["Summoning Unit VFX [DNT]"] = {
1284396,
},
["Wave Event Convo 0 [DNT]"] = {
1284397,
},
["Might of the Amani"] = {
1284399,
},
["Play StayAwhile ERP 1 [DNT]"] = {
1284412,
},
["Play StayAwhile ERP 2 [DNT]"] = {
1284413,
},
["Play StayAwhile TRO 2 [DNT]"] = {
1284414,
},
["Play StayAwhile TRO 1 [DNT]"] = {
1284415,
},
["Abandon Quest / Complete Quest [DNT]"] = {
1284417,
},
["Cancel Tracker [DNT]"] = {
1284418,
},
["KC: 50% Bar Fill [DNT]"] = {
1284420,
},
["Toxic Droplets"] = {
1284434,
1284441,
1284443,
1284444,
1284447,
1284449,
1284451,
1285799,
},
["Empowering Slam"] = {
1284458,
1284459,
},
["[DNT]Bronze Affix Marker Spell"] = {
1284462,
},
["[DNT]Bronze Affix Odd Week Marker Aura"] = {
1284464,
},
["[DNT]Bronze Affix Even Week Marker Aura"] = {
1284465,
},
["Blighted Blood"] = {
1284471,
1284483,
1284484,
},
["Debilitating Miasma"] = {
1284477,
1284485,
1284486,
},
["Accepted Nebulous Voidcore Tutorial"] = {
1284478,
},
["Bloodvenom Injection"] = {
1284487,
1284491,
1310126,
},
["Mark of Acid"] = {
1284494,
1284499,
1284500,
},
["[DNT] BOSS 02 Aura"] = {
1284496,
},
["[DNT] BOSS 03 Aura"] = {
1284498,
},
["[DNT] BOSS 01 Teleport"] = {
1284507,
},
["[DNT] BOSS 02 Teleport"] = {
1284508,
},
["[DNT] BOSS 03 Teleport"] = {
1284509,
},
["[DNT] Grant Field Accolade - Currency"] = {
1284514,
},
["[DNT] Destroy Priestess"] = {
1284518,
},
["[DNT] Encounter Event"] = {
1284520,
1285655,
1288553,
1289688,
1289997,
},
["[DNT] BOSS Stun"] = {
1284537,
},
["Evaluate [DNT]"] = {
1284538,
1291406,
},
["[DNT] Ping Trolls"] = {
1284544,
},
["Carrying Venomous Ooze"] = {
1284546,
},
["Coalescing Fumes"] = {
1284550,
},
["Relocation Burst"] = {
1284552,
1284554,
1284592,
},
["Throw Venomous Ooze"] = {
1284553,
},
["[DNT] Cancel Sniffenseeker Guardian"] = {
1284555,
},
["Toxic Vapor"] = {
1284561,
1284563,
},
["[DNT] Cosmetic Venom Missile"] = {
1284562,
1284565,
1284585,
},
["Arsenal: Drakebreaker's Weapons"] = {
1284566,
},
["[DNT] Circle Visual"] = {
1284568,
1284603,
},
["Arsenal: Hellbloom Weapons"] = {
1284569,
},
["[DNT] Venomancer Cosmetic"] = {
1284570,
},
["[DNT] Reward Controller"] = {
1284571,
},
["Larva Death"] = {
1284572,
},
["[DNT] Preyseeker's Prize"] = {
1284573,
},
["[DNT] Cancel Vehicle Auras"] = {
1284581,
},
["Hemorrhaging"] = {
1284586,
},
["Carrying Spirit Urn"] = {
1284587,
},
["Vitriolic Stasis"] = {
1284588,
1284606,
1284610,
1284626,
1284635,
1284719,
1284721,
1284735,
1284736,
},
["Helical Toxins"] = {
1284590,
1284799,
1284801,
1284802,
1284810,
1284813,
1284940,
1288336,
1288341,
1301774,
1301776,
1301777,
1301779,
1301781,
1301782,
1301853,
1301854,
1301899,
1311488,
},
["[DNT] Unlocking"] = {
1284593,
},
["Throw Spirit Urn"] = {
1284596,
},
["Nullaeus Spawn [DNT]"] = {
1284598,
},
["[DNT] Wild Witch Controller"] = {
1284600,
},
["Doomsayer Advert (DNT)"] = {
1284605,
},
["Bloodsoaked"] = {
1284613,
},
["Swift Swimming"] = {
1284614,
},
["Carrying Petrified Egg"] = {
1284624,
},
["Umbral Splinters"] = {
1284627,
},
["Stygian Ichor"] = {
1284628,
1284633,
},
["Throw Petrified Egg"] = {
1284629,
},
["[DNT] Lumber Mailer"] = {
1284630,
},
["[DNT] Send Mailer"] = {
1284637,
1284681,
1284682,
1284683,
1284684,
1284685,
1284686,
1284687,
1284688,
1284690,
1284691,
1284692,
},
["Golden Ashened Cataclysm"] = {
1284640,
},
["Venoumous Ooze"] = {
1284651,
},
["Bloodsoaked FX"] = {
1284653,
},
["Petrified Egg"] = {
1284654,
},
["[PH] Golden Ashened Cataclysm"] = {
1284656,
},
["Toss Spirit Urn"] = {
1284657,
},
["Toss Ooze"] = {
1284660,
},
["Familiar Death"] = {
1284662,
},
["Push event01 [DNT]"] = {
1284673,
},
["Push event02 [DNT]"] = {
1284674,
},
["Push event03 [DNT]"] = {
1284675,
},
["Push event04 [DNT]"] = {
1284676,
},
["Sha-Warped Riding Wolf"] = {
1284679,
},
["[DNT] Teleport inside Temple"] = {
1284693,
1284694,
1284695,
},
["Sporelord's Mycelium"] = {
1284696,
1284698,
},
["[DNT] All Objectives Complete"] = {
1284704,
},
["[DNT] Cancel Vehicle Auras + Teleport to Start"] = {
1284706,
},
["[DNT] First Area NOT Complete"] = {
1284707,
},
["Bouncing Mana Bomb"] = {
1284713,
1284714,
1284717,
1284718,
},
["Mana Pool"] = {
1284715,
1284716,
},
["Masterful Feint"] = {
1284726,
1284730,
},
["Venom Energy"] = {
1284728,
},
["Vitriolic Energy"] = {
1284729,
1285190,
},
["Unstable Conduit"] = {
1284738,
1285384,
1285402,
1285414,
1285417,
},
["[DNT] Look At Testing - Ping Creature"] = {
1284742,
},
["Push Appropriate Convo (DNT)"] = {
1284755,
},
["Shrine Hex VFX [DNT]"] = {
1284757,
},
["Reciting a Spell"] = {
1284779,
},
["Gloom Expulsion"] = {
1284785,
1284795,
1298583,
},
["Command: Phase Dash"] = {
1284791,
},
["Sootpaw"] = {
1284800,
},
["Conflagrating Expulsion"] = {
1284814,
1284815,
1298587,
},
["[DNT]Route Messaging"] = {
1284820,
1284821,
1284990,
},
["Termination Prism"] = {
1284931,
},
["Termination Matrix"] = {
1284933,
},
["Cultivated Burst"] = {
1284941,
1284947,
1284948,
},
["[DNT]Lindormi Path Visual"] = {
1284944,
1284949,
},
["[DNT]Lindormi Path Visual (Missiles Version)"] = {
1284959,
1284960,
},
["Luminous Sporeglider"] = {
1284973,
},
["[DNT] Conversation Start: Stage 02"] = {
1284974,
},
["[DNT] Conversation Start: Stage 02 -> Stage 03"] = {
1284975,
},
["Combine Delicious Sporesnack"] = {
1284976,
},
["Sending Lost Cat Home"] = {
1284979,
},
["Grim Symphony"] = {
1284980,
1284984,
1284994,
1284995,
1284996,
1285707,
1285708,
1286294,
1294752,
},
["[DNT] Cancel Conversations"] = {
1284982,
},
["Burst Stun Proc"] = {
1284991,
},
["+20 Midnight Fishing"] = {
1284998,
},
["Pointed Spikesnail"] = {
1284999,
},
["[DNT] Collected one lost animal"] = {
1285004,
},
["Endeavor Vendor [DNT]"] = {
1285005,
},
["[DNT] Collect lost animals"] = {
1285006,
},
["[DNT] Remove collected one lost animal aura"] = {
1285009,
},
["Soul Sphere Released"] = {
1285012,
1285597,
1285902,
1285946,
1291526,
1291527,
},
["Soul Sphere"] = {
1285016,
1285029,
1285914,
1291523,
1291524,
1291572,
},
["Launch Jaina"] = {
1285045,
1285046,
1285048,
1285049,
},
["Summon Paranormal Flight"] = {
1285050,
},
["Gravitic Orb"] = {
1285066,
},
["Collect Devouring Ritual Spire"] = {
1285071,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_SucculentShrub_A01.m2"] = {
1285072,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_SucculentShrub_B02.m2"] = {
1285073,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_SucculentShrub_B01.m2"] = {
1285074,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSaguaro_B01.m2"] = {
1285075,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSaguaro_B02.m2"] = {
1285076,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSaguaro_B03.m2"] = {
1285077,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSaguaro_C02.m2"] = {
1285078,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSaguaro_D01.m2"] = {
1285079,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSaguaro_D02.m2"] = {
1285080,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_Grass_A01.m2"] = {
1285081,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_Grass_B01.m2"] = {
1285082,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_Grass_B02.m2"] = {
1285083,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSpiked_C01.m2"] = {
1285084,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusSpiked_D01.m2"] = {
1285085,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_SucculentShrub_B03.m2"] = {
1285086,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_Coconut_A01.m2"] = {
1285087,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_Coconut_A02.m2"] = {
1285088,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DesertBrush_A01.m2"] = {
1285089,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DesertBrush_B02.m2"] = {
1285090,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DesertBrush_C01.m2"] = {
1285091,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernDesert_A01.m2"] = {
1285092,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernDesert_A02.m2"] = {
1285093,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernDesert_A03.m2"] = {
1285094,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernDesert_B01.m2"] = {
1285095,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernDesert_B02.m2"] = {
1285096,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DuneGrass_A01.m2"] = {
1285097,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DuneGrass_A02.m2"] = {
1285098,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DuneGrassDry_A01.m2"] = {
1285099,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DuneGrassDry_A02.m2"] = {
1285100,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_GrassLush_A01.m2"] = {
1285101,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_GrassLush_B01.m2"] = {
1285102,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_GrassLush_B02.m2"] = {
1285103,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernLush_A01.m2"] = {
1285104,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernLush_A02.m2"] = {
1285105,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernLush_A03.m2"] = {
1285106,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernLush_B01.m2"] = {
1285107,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FernLush_B02.m2"] = {
1285108,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusPricklyPear_B01.m2"] = {
1285109,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_CactusPricklyPear_D02.m2"] = {
1285110,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_ShrubWild_A01.m2"] = {
1285111,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_ShrubWild_A02.m2"] = {
1285112,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FlowerAster_A01.m2"] = {
1285113,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_FlowerAster_A03.m2"] = {
1285114,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DesertBrushLush_A01.m2"] = {
1285115,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DesertBrushLush_B02.m2"] = {
1285116,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_DesertBrushLush_C01.m2"] = {
1285117,
},
["Collect Bartender Bob's \"No Weapons Allowed\" Rack"] = {
1285118,
},
["[DNT] Cosmetic Arrow Missile"] = {
1285125,
1285126,
1285127,
},
["[DNT] First Area Complete - Conversation"] = {
1285128,
},
["[DNT] Cancel Missiles"] = {
1285131,
},
["[DNT] Checkpoint Cosmetic Aura"] = {
1285136,
},
["Sporecaller's Blooming Loop"] = {
1285138,
},
["Rotmire's Sporeheart"] = {
1285139,
1309012,
},
["[DNT] Ghost Effect"] = {
1285140,
},
["[DNT] Squish Eggs"] = {
1285142,
1285144,
},
["[DNT] Ramp Boost"] = {
1285143,
},
["Water Hazard"] = {
1285145,
},
["Throwing Knives"] = {
1285148,
1285149,
1285150,
1285153,
1285167,
1285168,
1285169,
1285171,
1285396,
1295429,
},
["[DNT] Summon Spider - Knockback"] = {
1285152,
},
["[DNT] Smash Cosmetic Aura"] = {
1285154,
},
["[DNT] Smash Cover"] = {
1285156,
1293728,
},
["[DNT] Smash Jump Charge"] = {
1285157,
1293724,
},
["Protective Toadstools"] = {
1285161,
},
["Bursting Toadstools"] = {
1285163,
},
["Nullify Guardian Attacks on Creature [DNT]"] = {
1285170,
},
["[DNT] Knife Visual"] = {
1285172,
},
["Divine Punishment"] = {
1285178,
1285186,
1285189,
1285376,
1318892,
1318936,
1318937,
1318939,
1318940,
1318941,
},
["[DNT] Investigate Dagger"] = {
1285185,
},
["Generator - Aqir Egg - Summon Larva"] = {
1285194,
1285195,
1285200,
},
["[DNT] Talking Head: Scenario C1 S3"] = {
1285208,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_AloeBush_A01.m2"] = {
1285217,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_AloeBush_A02.m2"] = {
1285218,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_AloeBush_B01.m2"] = {
1285219,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_AloeBushBlue_A01.m2"] = {
1285220,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_AloeBushBlue_A02.m2"] = {
1285221,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_AloeBushBlue_B01.m2"] = {
1285222,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BallCactus_A01.m2"] = {
1285223,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BallCactus_A02.m2"] = {
1285224,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BallCactus_B01.m2"] = {
1285225,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Tree_Pine_B01.m2"] = {
1285226,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_SucculentPalm_B02.m2"] = {
1285227,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_SucculentPalm_B03.m2"] = {
1285228,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_SucculentPalm_B04.m2"] = {
1285229,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_SucculentPalm_B05.m2"] = {
1285230,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushWild_A01.m2"] = {
1285231,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushWild_A02.m2"] = {
1285232,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushWild_B01.m2"] = {
1285233,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_Tumbleweed_A02.m2"] = {
1285234,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_Tumbleweed_B01.m2"] = {
1285235,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Palm_A01.m2"] = {
1285236,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Palm_B01.m2"] = {
1285237,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Palm_B02.m2"] = {
1285238,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Palm_B03.m2"] = {
1285239,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_PalmStump_A01.m2"] = {
1285240,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_PalmStump_A02.m2"] = {
1285241,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_PalmLog_A01.m2"] = {
1285242,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_PalmLog_A02.m2"] = {
1285243,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Baobab_B01.m2"] = {
1285244,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Baobab_C01.m2"] = {
1285245,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Baobab_C02.m2"] = {
1285246,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_BaobabYellow_B01.m2"] = {
1285247,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_BaobabYellow_C01.m2"] = {
1285248,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_BaobabYellow_C02.m2"] = {
1285249,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Tree_PineRed_A01.m2"] = {
1285250,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushSpriggy_A01.m2"] = {
1285251,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushSpriggy_C01.m2"] = {
1285252,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushSpriggy_C02.m2"] = {
1285253,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushSpriggy_D01.m2"] = {
1285254,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Tree_PineStump_A02.m2"] = {
1285255,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_Blueberry_A01.m2"] = {
1285256,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_Blueberry_B01.m2"] = {
1285257,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_BushBirch_A01.m2"] = {
1285258,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_BushBirch_B01.m2"] = {
1285259,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_BushLeafy_B01.m2"] = {
1285260,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_BushWillow_A01.m2"] = {
1285261,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_BushWillow_A02.m2"] = {
1285262,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_BushWillow_B01.m2"] = {
1285263,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_ClubMoss_B01.m2"] = {
1285264,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_ClubMoss_B02.m2"] = {
1285265,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_Shrub_B01.m2"] = {
1285266,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_ShrubIvy_C01.m2"] = {
1285267,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_Shrub_C01.m2"] = {
1285268,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_ShrubIvy_B01.m2"] = {
1285269,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_ShrubIvy_B02.m2"] = {
1285270,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Plant_ShrubIvy_C02.m2"] = {
1285271,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Tree_Ash_B01.m2"] = {
1285272,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Tree_PineLog_B01.m2"] = {
1285273,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Tree_PineStump_A01.m2"] = {
1285274,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Tree_Ash_B02.m2"] = {
1285275,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Rock_ClusterSmall_B01.m2"] = {
1285276,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Rock_ClusterSmall_B02.m2"] = {
1285277,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Rock_Medium_B01.m2"] = {
1285278,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Rock_Medium_B02.m2"] = {
1285279,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Rock_Medium_B03.m2"] = {
1285280,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Rock_B01.m2"] = {
1285281,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Rock_C01.m2"] = {
1285282,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Rock_C02.m2"] = {
1285283,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Rock_D01.m2"] = {
1285284,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushWildDry_A01.m2"] = {
1285285,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushWildDry_A02.m2"] = {
1285286,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_BushWildDry_B01.m2"] = {
1285287,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Acacia_B01.m2"] = {
1285288,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Acacia_B02.m2"] = {
1285289,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Acacia_B03.m2"] = {
1285290,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Tree_Acacia_B04.m2"] = {
1285291,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_SucculentSmall_C01.m2"] = {
1285292,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_SucculentSmall_C02.m2"] = {
1285293,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Plant_SucculentSmall_C03.m2"] = {
1285294,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Main_Rock_C03.m2"] = {
1285295,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Bloom_Plant_FlowerBush_B02.m2"] = {
1285296,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Bloom_Plant_FlowerBush_B03.m2"] = {
1285297,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Bloom_Plant_BallCactus_B01.m2"] = {
1285298,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Bloom_Plant_BallCactus_B02.m2"] = {
1285299,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Bloom_Plant_BallCactus_C01.m2"] = {
1285300,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Bloom_Plant_Flower_B01.m2"] = {
1285301,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Azshara_Rock_Medium_B04.m2"] = {
1285302,
},
["Sending Lost Raptor Home"] = {
1285373,
},
["[DNT] Gathering Credit"] = {
1285382,
},
["Initial Demon Hunter"] = {
1285383,
},
["Unstable Discharge"] = {
1285388,
1285446,
},
["[DNT] Movement Test"] = {
1285391,
},
["Domanaar's Veil"] = {
1285392,
1294419,
},
["[DNT] Smash Target Warning"] = {
1285399,
},
["Break Veil"] = {
1285401,
1297522,
},
["Domanaar's Insight"] = {
1285403,
},
["Breaking Veil"] = {
1285404,
},
["Smooshed"] = {
1285405,
1285909,
1293730,
},
["[DNT] Smash - Near Hit"] = {
1285406,
1293729,
},
["Void-taken"] = {
1285418,
},
["Raging Crosswinds"] = {
1285419,
1285425,
1285443,
1285444,
1285453,
1285616,
1297096,
1297111,
1312219,
},
["Liquefied"] = {
1285423,
},
["[DNT] Homeowner is Present"] = {
1285424,
},
["[DNT] Weekly - Attend Gathering Area Aura"] = {
1285428,
},
["[DNT] Postal Race Complete - Cover"] = {
1285429,
1287479,
},
["[DNT] Go Go Go"] = {
1285431,
},
["Turbulent Gusts"] = {
1285447,
1285587,
},
["[DNT] Blood+ Shadow Active Aura"] = {
1285456,
},
["[DNT] Snow Pile Interact"] = {
1285462,
},
["[DNT] Talking Head: Zul'Aman - Major 01 - Intro"] = {
1285466,
},
["[DNT] Elemental Progress Tracker - Player"] = {
1285467,
},
["Continue"] = {
1285473,
},
["Freezing Over"] = {
1285475,
},
["[DNT] Shadow + Fire Fountain Active Aura"] = {
1285483,
},
["[DNT] Cosmetic Spawnin Missile"] = {
1285484,
1285501,
},
["[DNT] Magic Snow Pile"] = {
1285485,
},
["Cosmic Cascade"] = {
1285493,
1285580,
1285581,
},
["Void Collar"] = {
1285496,
},
["Frenzied Bites"] = {
1285499,
1286034,
},
["On Public Scenario 01 (DNT)"] = {
1285502,
},
["Blistering Fire"] = {
1285508,
1285509,
},
["Collect Zuldazar Palm Sprout"] = {
1285511,
},
["Collect Mature Zuldazar Palm"] = {
1285512,
},
["Collect Growing Zuldazar Palm"] = {
1285513,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Tree_PalmLarge_A01.m2"] = {
1285514,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_FlowerBush_B01.m2"] = {
1285515,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_FlowerBush_B02.m2"] = {
1285516,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_FlowerAccent_C01.m2"] = {
1285517,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_FlowerAccent_D01.m2"] = {
1285518,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_FlowerAccent_D02.m2"] = {
1285519,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_FlowerAccent_D03.m2"] = {
1285520,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Grass_B01.m2"] = {
1285521,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Grass_B02.m2"] = {
1285522,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Grass_B03.m2"] = {
1285523,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Grass_C01.m2"] = {
1285524,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Bush_A01.m2"] = {
1285525,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Bush_C01.m2"] = {
1285526,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Bush_D01.m2"] = {
1285527,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Fern_B01.m2"] = {
1285528,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Fern_B02.m2"] = {
1285529,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Fern_B03.m2"] = {
1285530,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Fern_A01.m2"] = {
1285531,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Fern_A02.m2"] = {
1285532,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_MossClump_A01.m2"] = {
1285533,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_MossClump_A02.m2"] = {
1285534,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_MossClump_A03.m2"] = {
1285535,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_MossClump_A04.m2"] = {
1285536,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_MossClump_A05.m2"] = {
1285537,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Vines_A01.m2"] = {
1285538,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Vines_A02.m2"] = {
1285539,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_Vines_A03.m2"] = {
1285540,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_WaterGrass_B01.m2"] = {
1285541,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_WaterGrass_B02.m2"] = {
1285542,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_WaterGrass_C01.m2"] = {
1285543,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_WaterClover_B01.m2"] = {
1285544,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_WaterClover_B02.m2"] = {
1285545,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_WaterClover_C01.m2"] = {
1285546,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_BushLeafy_A01.m2"] = {
1285547,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_BushLeafy_B01.m2"] = {
1285548,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_BushLeafy_B02.m2"] = {
1285549,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_BushLeafy_B03.m2"] = {
1285550,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_BushLeafy_B04.m2"] = {
1285551,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_IvyBush_A01.m2"] = {
1285552,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_IvyBush_B01.m2"] = {
1285553,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_IvyBush_B02.m2"] = {
1285554,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_IvyBush_C01.m2"] = {
1285555,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_IvyBush_C02.m2"] = {
1285556,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Plant_IvyBush_D01.m2"] = {
1285557,
},
["[DNT] Ramp Boost - Air Control"] = {
1285568,
},
["Breakneck Pace"] = {
1285571,
},
["Full Tilt"] = {
1285572,
},
["[DNT] Ley Lightning Visual"] = {
1285575,
},
["[DNT] Throwing Mail - Aura"] = {
1285577,
},
["[DNT] Active Fountain Aura"] = {
1285578,
1289049,
},
["Chilling Out"] = {
1285583,
},
["[DNT] Speed Boost Charge"] = {
1285601,
},
["Gathering Tempest"] = {
1285602,
1285604,
1285622,
1285665,
1285988,
1286658,
},
["Faction Override - Horde to Alliance (DNT)"] = {
1285603,
},
["[DNT] Teleport to Base at End of Lorewalk"] = {
1285608,
},
["Return to Form"] = {
1285609,
1285611,
1315104,
1315106,
},
["Poisonous Slashes"] = {
1285617,
1285618,
},
["Nexus Spire"] = {
1285621,
},
["Leap to Ground"] = {
1285628,
},
["Empowered Effort"] = {
1285629,
},
["[DNT] Tick - Spawn Idle"] = {
1285632,
},
["Unstable Expulsion"] = {
1285633,
1285634,
1285635,
},
["[DNT]Show Icons On Map"] = {
1285638,
},
["Dreadmarch"] = {
1285640,
1285643,
1285647,
1285697,
1285711,
1285743,
1289900,
1297435,
1297437,
1297445,
1312865,
1312866,
},
["Escorting Kapara Pup"] = {
1285642,
},
["Play StayAwhile AKW - 2 [DNT]"] = {
1285648,
},
["Play StayAwhile AKW - 1 [DNT]"] = {
1285649,
},
["Suspiciously Shifting Bag"] = {
1285650,
},
["Play TLS [DNT]"] = {
1285658,
1285675,
1296970,
1297097,
1297315,
1297347,
},
["Launch Tyr"] = {
1285666,
1285667,
1285668,
1285670,
1302913,
1302915,
1302916,
1302923,
1302924,
1302925,
},
["Empowered Running"] = {
1285669,
},
["Hiding in a Bag!"] = {
1285671,
},
["Cancel Hiding in a Bag!"] = {
1285673,
},
["Examined"] = {
1285677,
},
["Soulcoil Ignition"] = {
1285681,
1287301,
1290569,
1293660,
1293664,
},
["[DNT] Klaxid Idle"] = {
1285682,
},
["Black Shroud"] = {
1285685,
},
["Empowered Run"] = {
1285686,
},
["[DNT] Arcane Aura"] = {
1285689,
},
["[DNT] Nexus Charged"] = {
1285690,
},
["Expedience"] = {
1285691,
},
["[DNT] Siphoid Idle"] = {
1285694,
},
["Dazzling Thorium"] = {
1285705,
},
["[DNT] Ethereal Trail Aura"] = {
1285706,
},
["Midnight Perpetual"] = {
1285722,
1285723,
1287447,
},
["[DNT] Whirlwind Hazard"] = {
1285730,
1285731,
},
["Howling Maelstrom"] = {
1285732,
1285828,
1286215,
1287225,
1287243,
1287302,
1301549,
1309058,
},
["Collect Auspicious Picnic Basket"] = {
1285734,
},
["Collect Auspicious Meal Case"] = {
1285735,
},
["Ravenous Pounce"] = {
1285744,
1285746,
1285791,
},
["Slithering Escape"] = {
1285752,
1285759,
},
["Slithering Escape Impact"] = {
1285753,
1285760,
},
["Snakes Escaping!"] = {
1285755,
1285762,
},
["[DNT] Cosmetic Cast - Shadow"] = {
1285764,
1285765,
1285769,
1285802,
1286363,
1291456,
},
["Pin-o-Matic Camera"] = {
1285766,
},
["[DNT] Highlight Sprint"] = {
1285767,
},
["Cancel Pin-o-Matic Camera"] = {
1285768,
},
["[DNT] Arcane Spark Periodic"] = {
1285793,
},
["Release the Beasts"] = {
1285794,
},
["12.1 Ulatek -  Campaign - Ch 1 - Cosmetic - Poison Beam Channel (RRN)"] = {
1285803,
},
["[DO NOT USE]monk ring but 10 min"] = {
1285805,
},
["Toy Cleanup"] = {
1285809,
},
["[DNT][Not show]"] = {
1285822,
},
["[DNT]Summon 1 for ux test"] = {
1285826,
},
["Overkill Current"] = {
1285827,
},
["Collect Sin'dorei Covered Cookpot"] = {
1285829,
},
["Collect Sin'dorei Open Cookpot"] = {
1285830,
},
["[DNT] Toss Battery - Pylon Self Damage"] = {
1285837,
},
["Manifestation of Dread"] = {
1285840,
1285842,
1285844,
1285846,
1290316,
1308729,
},
["Unassailable"] = {
1285847,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] ULDUM_CROPS_SUGARCANE01.M2"] = {
1285855,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] ULDUM_CROPS_SUGARCANE06.M2"] = {
1285856,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] ULDUM_CROPS_SUGARCANEROW03.M2"] = {
1285857,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] ULDUM_CROPS_SUGARCANEROW04.M2"] = {
1285858,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] PA_CROP_BIGBANANA.M2"] = {
1285859,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 8RIV_FarmCabbage_Single_01.m2"] = {
1285860,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 8RIV_FarmCabbage_Single_02.m2"] = {
1285861,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10DG_Dragon_Fruit02.m2"] = {
1285862,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 11ETI_Main_Plant_Lettuce_B01.m2"] = {
1285863,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 11ETI_Main_Plant_Lettuce_C01.m2"] = {
1285864,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 11ETI_Main_Plant_Lettuce_C02.m2"] = {
1285865,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Banana_Bunch01.m2"] = {
1285866,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Tree_PalmLarge_B01.m2"] = {
1285867,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Tree_PalmLarge_B02.m2"] = {
1285868,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Oasis_Plant_AccentFern_A01.m2"] = {
1285869,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Oasis_Plant_AccentFern_B01.m2"] = {
1285870,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Oasis_Plant_AccentFern_B02.m2"] = {
1285871,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Tree_Banana_A01.m2"] = {
1285872,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Tree_Banana_A02.m2"] = {
1285873,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12DUR_Durotar_Oasis_Tree_Banana_A03.m2"] = {
1285874,
},
["Collect Sin'dorei Cookpot Lid"] = {
1285875,
},
["Collect Serpent-Caller Spike"] = {
1285876,
},
["[DNT] Race Start"] = {
1285880,
1285881,
1293777,
1293779,
1293795,
},
["End Race"] = {
1285882,
},
["[DNT] Speed Zone"] = {
1285884,
},
["[DNT] Race Cancel"] = {
1285888,
},
["[DNT] Player On Race Course"] = {
1285889,
},
["Return To The Track!"] = {
1285890,
},
["Event Send Test (DNT)"] = {
1285891,
},
["[DNT] Ping Sprint Charge Bunny"] = {
1285893,
},
["Sha-Warped Owl"] = {
1285897,
},
["[DNT] Speed Pickup Cosmetic"] = {
1285899,
},
["Drop Poison"] = {
1285901,
},
["Portrait Framing Mode"] = {
1285910,
},
["Unnerving Fixation"] = {
1285911,
1286178,
1298229,
1309403,
1310745,
1311682,
1311976,
1312635,
1312854,
},
["Square Framing Mode"] = {
1285913,
},
["[DNT] Course Boundary 01"] = {
1285916,
},
["12.0.1 Devourer - Q07 - Override Name (SMART) [DNT]"] = {
1285917,
},
["Teleport to Quel'Danas"] = {
1285921,
},
["Launch Titans"] = {
1285927,
1285928,
1285929,
1285930,
},
["Teleport to Dalaran [DNT]"] = {
1285931,
},
["Void - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1285932,
},
["[DNT] Poison Orb Channeling"] = {
1285952,
},
["Ula'tek's Presence"] = {
1285961,
1285965,
},
["Skiff Explosion"] = {
1285966,
1297371,
},
["Spectral Summons"] = {
1285971,
1286136,
},
["Summon Specters"] = {
1285972,
1285973,
},
["Deadly Slam"] = {
1285974,
},
["Caustic Surge"] = {
1285979,
1285985,
},
["Poison Missiles"] = {
1285980,
1285981,
1289232,
1289241,
1289242,
1289243,
1291587,
1291588,
1291668,
1295016,
1295021,
1295026,
1295027,
1295030,
},
["Cacophonous Torment"] = {
1285986,
1292022,
},
["[DNT] Cosmetic - Shoot Bow and Set on Fire"] = {
1285993,
},
["Pylon Eruption"] = {
1286009,
},
["Perfected Vantus Runes"] = {
1286013,
},
["Perfected Missives"] = {
1286014,
},
["Perfected Milling"] = {
1286015,
},
["Perfected Inks"] = {
1286016,
},
["Perfected Contracts"] = {
1286017,
},
["Perfected Ciphers"] = {
1286018,
},
["[DNT] Aura - Collision"] = {
1286019,
},
["[DNT] Summon - Collision"] = {
1286020,
},
["[DNT] Cancel All"] = {
1286035,
},
["[DNT] Dirty Dogs"] = {
1286053,
},
["Kill Credit (DNT) + Hog Aggro"] = {
1286054,
},
["Initial Set Up Complete (DNT)"] = {
1286057,
},
["Teleport: Tol Dagor OR Lorewalk Base"] = {
1286061,
},
["[DNT]Visual Improvement Aura"] = {
1286068,
},
["[DNT] Teleport to Uldaman"] = {
1286069,
},
["Show Widget"] = {
1286088,
1286091,
},
["Show"] = {
1286089,
1286092,
},
["Aqir Spawn Action Cleanup (DNT)"] = {
1286093,
},
["[DNT] 12.1 Ulatek -  Campaign - Ch 1 - Cosmetic - Poison Beam Channel - Ulatek (RRN)"] = {
1286098,
},
["Kill Credit & Teleport (DNT)"] = {
1286103,
},
["Play movie [DNT]"] = {
1286104,
1286108,
1286122,
1286160,
1298000,
},
["Change Aspect Ratio"] = {
1286105,
},
["[DNT] Old dont use"] = {
1286107,
},
["Teleport: Voidscar Arena"] = {
1286119,
1289777,
},
["[DNT] Volitile Titan - Unstable Aura"] = {
1286129,
},
["[DNT] Fountain Type Visual Aura"] = {
1286130,
1286131,
1286132,
},
["Rotbloom"] = {
1286135,
1286533,
},
["Memories of Alleria"] = {
1286142,
1286143,
},
["[DNT] Runner Speed Boost + Cosmetic"] = {
1286147,
},
["[DNT] Runner Speed Boost Periodic"] = {
1286148,
},
["[DNT] Immune to Smash"] = {
1286149,
},
["[DNT] Frostbolt Target"] = {
1286159,
},
["Frenzied Decay"] = {
1286161,
1286168,
},
["To Stone!"] = {
1286180,
},
["Generator - Aqir Larva - Mature into Drone"] = {
1286191,
},
["Generator - Aqir Egg - Summon Larva - Larva Aura"] = {
1286193,
1286235,
},
["To Stone 2!"] = {
1286198,
},
["Generator - Aqir Larva - Mature into Scarab"] = {
1286202,
},
["Involuntary Expulsion"] = {
1286222,
},
["Enter Control"] = {
1286228,
},
["Void Shackles"] = {
1286239,
1286305,
1286306,
},
["Generator - Aqir Larva - Mature Action Set"] = {
1286245,
},
["[DNT] Add to Scenario Big One"] = {
1286249,
},
["[DNT] Shadow Barrier"] = {
1286250,
1312875,
1317725,
1320510,
},
["[DNT] Abandon Q1"] = {
1286265,
},
["[DNT] Root Ghost"] = {
1286267,
},
["[DNT]Died and summon a ghost"] = {
1286268,
},
["Ghost Detection Trigger"] = {
1286269,
},
["[DNT] Cosmetic battle roar"] = {
1286270,
},
["Landro's Golden Loot Box Surprise"] = {
1286271,
},
["Vengeful Pursuit"] = {
1286272,
1286274,
1286325,
},
["Blessing of Vigor"] = {
1286273,
},
["[DNT] Cam Shake"] = {
1286302,
},
["Cosmetic - On Fire - 3 seconds current target [DNT]"] = {
1286307,
},
["Shadowfang"] = {
1286308,
1286310,
1286324,
1286326,
1286330,
},
["[DNT] Medium Event Selector"] = {
1286313,
},
["Dissolve Delay and Transport"] = {
1286314,
},
["Staff of Shackles"] = {
1286315,
},
["Virulent Rotbloom"] = {
1286316,
},
["Carrying Staff of Shackles"] = {
1286317,
},
["Restraining Shackles"] = {
1286319,
1286730,
},
["[DNT Poison Breath"] = {
1286321,
},
["Scenario 01 Aura (DNT)"] = {
1286322,
},
["DNT - Shadowguard"] = {
1286328,
},
["DNT - Ethereal"] = {
1286329,
},
["Countdown to Exit"] = {
1286331,
},
["Carry Staff of Shackles [DNT]"] = {
1286332,
},
["Poison Spitter"] = {
1286333,
1286334,
1286339,
1286340,
},
["Bonus Event (DNT)"] = {
1286336,
},
["Play conversation  [DNT]"] = {
1286341,
},
["The Stormwind Extraction Scenario Launch [DNT]"] = {
1286348,
},
["Sanguine Reaction"] = {
1286354,
1286355,
1291544,
1291547,
},
["Carry Staff of Venom"] = {
1286359,
},
["Staff of Venom"] = {
1286360,
},
["Carrying Staff of Venom"] = {
1286364,
},
["[DNT]  Fire + Blood Active Aura"] = {
1286365,
},
["Burning Reaction"] = {
1286368,
1286377,
},
["Vile Drip"] = {
1286369,
1286775,
1294652,
},
["[DNT] Shadow Fountain Pool"] = {
1286384,
},
["Access Archives"] = {
1286385,
1286387,
1292074,
},
["Recently Medicalized"] = {
1286395,
1286401,
},
["Wail of Terror"] = {
1286399,
1308011,
},
["Cosmic Void Poof [DNT]"] = {
1286405,
},
["Void Spark"] = {
1286408,
},
["Evade Lightning"] = {
1286423,
1286428,
},
["[DNT] Profaned Sarcophagus Aura"] = {
1286429,
1286432,
},
["[DNT] Lightning"] = {
1286430,
1286431,
1286433,
},
["Lightning Dancer"] = {
1286434,
},
["Spiritcackle"] = {
1286441,
1286449,
1286498,
1310751,
},
["[DNT] 12.0 - Housing - Endeavors - Kun Lai - Spline Switch - Horde (RPS)"] = {
1286445,
},
["[DNT] Storyteller Conversation"] = {
1286450,
},
["[DNT] 12.0 - Housing - Endeavors - Kun Lai - Spline Switch - Alliance (RPS)"] = {
1286459,
},
["Blessing of Tenacious Victory"] = {
1286499,
},
["Spiteful Soulcoiler"] = {
1286503,
},
["[DNT] Cosmetic Area Necrotic"] = {
1286505,
},
["[DNT] Add to Ritual Event"] = {
1286524,
1286528,
},
["Collect Stitched Blisterfang Bag"] = {
1286526,
},
["Collect Fanged Scaleskin Pouch"] = {
1286527,
},
["Ensemble: Azshara's Darkscale Raiment"] = {
1286531,
},
["Ensemble: Azshara's Deepscale Raiment"] = {
1286532,
},
["[DNT] Venom Empowered Cosmetic"] = {
1286538,
1286544,
},
["[DNT] Cosmetic Channel - WAChant"] = {
1286539,
},
["[DNT] 12.0.5 Prop Hunt - End of Game, after looting reward chest (object)"] = {
1286550,
},
["[DNT] Remove Guardian Pup Aura"] = {
1286551,
},
["[DNT] RP Ongoing"] = {
1286555,
1286556,
},
["[DNT] Kill Credit: Barricade"] = {
1286561,
},
["[DNT] Fake You Guardian"] = {
1286564,
},
["[DNT] Fake You Guardian Aura - Alliance"] = {
1286567,
},
["Void Seep"] = {
1286571,
},
["Yawning Rift"] = {
1286572,
},
["[DNT] Serpent-Caller Cosmetic"] = {
1286579,
},
["Toast Complete (DNT)"] = {
1286581,
1288515,
},
["Bundle of Adventurer Mistcrests"] = {
1286592,
},
["Satchel of Champion Mistcrests"] = {
1286602,
},
["Pack of Hero Mistcrests"] = {
1286604,
},
["Pouch of Veteran Mistcrests"] = {
1286605,
1296002,
},
["Void-Corrupted Hex Eagle"] = {
1286606,
},
["Void-Scarred Eaglet"] = {
1286610,
},
["Triumphant Satchel of Champion Mistcrests"] = {
1286611,
},
["Celebratory Pack of Hero Mistcrests"] = {
1286612,
},
["Glorious Cluster of Myth Mistcrests"] = {
1286613,
},
["Venerable Satchel of Veteran Mistcrests"] = {
1286614,
},
["[DNT] March of Time"] = {
1286615,
1286616,
},
["Aqir Rage"] = {
1286619,
},
["Splitting Clot"] = {
1286621,
1286622,
1286626,
1286627,
1286630,
1286631,
},
["[DNT]Highlight + Quest DoT"] = {
1286624,
},
["[DNT] Teleport to Dalaran"] = {
1286625,
},
["[DNT] Void Torch"] = {
1286633,
},
["Chubs"] = {
1286634,
1289605,
1289806,
},
["[DNT] Spawn VFX"] = {
1286649,
},
["[DNT] Is Spawngroup Alive - Periodic"] = {
1286650,
},
["[DNT] Is Spawngroup Alive - Ping"] = {
1286651,
},
["[DNT] Citizens of Dalaran!"] = {
1286652,
},
["[DNT] Ping Brann"] = {
1286656,
1286657,
1290326,
1290328,
},
["Storyteller's Borrowed Power"] = {
1286661,
1286663,
},
["Possessed End"] = {
1286662,
1307883,
},
["Illusionary Coins"] = {
1286664,
},
["[DNT] Ping Memory Amani"] = {
1286666,
},
["Teleport to Outside Western Gate"] = {
1286676,
},
["Teleport Inside Western Gate"] = {
1286678,
},
["[DNT] Spirit Flame Dunk"] = {
1286679,
1289315,
},
["Spirit Vivication"] = {
1286681,
1289369,
},
["Ghostly Infusion"] = {
1286682,
1289373,
},
["[DNT] Add to Major01"] = {
1286684,
},
["Collect School of Fish"] = {
1286691,
1286697,
1286698,
},
["Broken Amani Urn - Treasure Tracking"] = {
1286695,
},
["Abyss Angler Fishing"] = {
1286703,
1286820,
1293613,
1293615,
1293618,
},
["Abyss Bubble"] = {
1286704,
1289603,
},
["Summon Abyss Bubble"] = {
1286705,
},
["On Boss Finale Scenario 01 (DNT)"] = {
1286707,
},
["Envenomed Net"] = {
1286720,
},
["Toxic Snare"] = {
1286728,
1286731,
},
["A Tarnished Amani Glaive - Quest Tracking"] = {
1286732,
},
["Marked for Sacrifice"] = {
1286734,
1291027,
1291030,
1291031,
},
["[DNT] Spirit Pyre Cosmetic"] = {
1286738,
},
["[DNT] Spirit Flame - Ping 01"] = {
1286739,
},
["[DNT] Spirit Flame - Ping 02"] = {
1286740,
},
["[DNT] Spirit Flame - Ping 03"] = {
1286741,
},
["[DNT] Spirit Flame - Bonfire Aura"] = {
1286742,
},
["[DNT] Summon Spirit Flame - Multi"] = {
1286750,
},
["[DNT] Summon Spirit Flame - Missile"] = {
1286751,
},
["Algalon"] = {
1286758,
1291177,
},
["[DNT] Summon Spirit Flame - Summon"] = {
1286759,
},
["[DNT] Spirit Flame - Summoned"] = {
1286761,
},
["Arcana-Infused Ritual"] = {
1286766,
},
["[DNT] Spirit Flame Summon - Ping"] = {
1286768,
},
["Supply Wagon Player Area Trigger [DNT]"] = {
1286771,
},
["[DNT] Summon Undead Buff - Multi"] = {
1286777,
},
["[DNT] Summon Undead Buff - Missile"] = {
1286779,
},
["[DNT] Summon Undead Buff - Summon"] = {
1286780,
},
["[DNT] Summon Vis"] = {
1286781,
},
["Supply Wagon Escort"] = {
1286783,
},
["Ice Block {DNT}"] = {
1286787,
},
["Extraction"] = {
1286789,
},
["Shivering Weave"] = {
1286790,
1286794,
1286795,
1286843,
},
["[DNT] Spirit Flame - Bonfire Complete Aura"] = {
1286798,
},
["Path of the Blooming Verdure"] = {
1286801,
},
["Path of the Brutal Combatant"] = {
1286804,
},
["Path of the Worthy Aspirant"] = {
1286807,
},
["Path of the Devious Smuggler"] = {
1286809,
},
["Path of Venomous Evolution"] = {
1286812,
},
["[DNT] Necromantic Blight Aura"] = {
1286821,
},
["Collect Abyss Bubble"] = {
1286822,
},
["Pack Ambush"] = {
1286825,
},
["Cancel Bobber"] = {
1286826,
1293619,
},
["Path of the Sacred Temple"] = {
1286828,
},
["Ping Fishing Bubble - Despawn"] = {
1286830,
},
["Path of the Slumbering Conqueror"] = {
1286831,
},
["Necrotic Vapors"] = {
1286834,
1286835,
},
["Jaktu's Cursed Blade - Quest Tracking"] = {
1286836,
},
["Gravebound"] = {
1286837,
1286840,
1297906,
1308330,
},
["[DNT] Fire Dunk"] = {
1286844,
1286845,
},
["Frigid Infestation"] = {
1286847,
1286853,
1286854,
1286861,
1286888,
1286891,
},
["[DNT] Fire Dissolve + transform invis stalker"] = {
1286848,
},
["Exploding Corpse Snakes"] = {
1286849,
},
["Rage of the Shackled"] = {
1286860,
1286881,
1286884,
1294924,
1307367,
1312633,
1318311,
},
["[DNT] Score - Fish Points V2"] = {
1286862,
},
["Team Outline"] = {
1286865,
},
["Supply Wagon Under Threat"] = {
1286870,
},
["Venom Explosion"] = {
1286873,
1308947,
},
["Venom Impact"] = {
1286875,
1286876,
1286878,
},
["Jaktu Laughs - Event"] = {
1286879,
},
["Cast Feign Death (Poison FX)"] = {
1286882,
},
["Gloombomb"] = {
1286895,
1286901,
1286902,
1310881,
1310882,
1310883,
},
["Cosmetic Egg Finder"] = {
1286903,
1287935,
1310510,
1320142,
1320143,
1320159,
1320161,
},
["Fury Unleashed"] = {
1286905,
1295004,
},
["Veil of Twilight"] = {
1286912,
1290964,
1292572,
},
["Eternal Nightfall"] = {
1286918,
1310752,
1312339,
1313534,
},
["Boss Finale Toast Complete (DNT)"] = {
1286920,
},
["Icebound Flames"] = {
1286921,
1286922,
1294562,
},
["Hal'hadar Retreat"] = {
1286938,
},
["Transfer into Scenario (DNT)"] = {
1286939,
1298359,
},
["Transfer back to Overworld (DNT)"] = {
1286941,
},
["Angler Grapple"] = {
1286943,
},
["Thundersnow"] = {
1286948,
},
["Spore Buoy"] = {
1286950,
},
["[DNT] Test Screen Effect"] = {
1286952,
},
["[DNT] Test NPC Aura"] = {
1286956,
},
["d 12.0.7 Showdowns - Naigtal - Nagle Pool - WQ Floating Shroom Jump"] = {
1286962,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Visual"] = {
1286965,
},
["[DNT] Angler Grapple"] = {
1286968,
1287277,
1287279,
1289749,
1289752,
1289753,
1294265,
1294266,
},
["Hexlord's Mark"] = {
1286971,
},
["Loa Trinket - Quest Tracking"] = {
1286976,
},
["School of Fish - Visual"] = {
1286981,
},
["Repair Supplies"] = {
1286983,
1287019,
1288212,
},
["Venomous Surge"] = {
1286987,
1286992,
1286997,
1287003,
1287177,
1305959,
1305960,
1305962,
1305963,
1306120,
1312156,
},
["Harpoon Rope - Jump Charge"] = {
1286995,
1293633,
},
["Viscous Cyst"] = {
1287008,
1287205,
1287460,
},
["[DNT] Remove Item - Loa Trinket"] = {
1287016,
},
["Poison Tide"] = {
1287023,
1287024,
1287034,
1288076,
1288078,
1288082,
1288083,
1288086,
1297613,
1297614,
1297615,
1297616,
1313101,
1313109,
},
["12.1 Ulatek - Faction Feature - Temple - Major Event 02 - Repair Supplies 03 - Heal % [DNT]"] = {
1287030,
},
["[DNT] Fish - Glow Aura"] = {
1287031,
},
["Place Staff of Venom"] = {
1287040,
},
["Placing Staff of Venom"] = {
1287048,
},
["Latent Cultist"] = {
1287060,
1287198,
1287264,
1288554,
1289180,
1289182,
1289183,
1289184,
1289985,
1292899,
1307936,
},
["Place Staff of Shackles"] = {
1287061,
},
["Placing Staff of Shackles"] = {
1287062,
},
["Signal Zul'jarra"] = {
1287064,
},
["Staff of Serpents"] = {
1287066,
},
["Carry Staff of Shackles"] = {
1287067,
},
["Place Staff of Serpents [DNT]"] = {
1287068,
},
["Placing Staff of Serpents"] = {
1287069,
},
["Loa's Grace"] = {
1287070,
1287081,
},
["Extra Protection"] = {
1287079,
},
["Vile Slough"] = {
1287082,
1287086,
1287113,
1287172,
1287173,
},
["Forgotten Mask - Quest Tracking"] = {
1287084,
},
["Treefense"] = {
1287085,
1287101,
},
["Cracked Skull - Quest Tracking"] = {
1287092,
},
["cancel Teleport to Safety"] = {
1287093,
},
["[DNT] Damaged Loa Trinket - Quest Tracking"] = {
1287097,
},
["Carry Staff of Serpents"] = {
1287098,
1287163,
},
["Elemental Barrier"] = {
1287117,
},
["Fill Life"] = {
1287119,
},
["[DNT] Shadow Fountain Pool area trigger"] = {
1287144,
},
["Umbrous Reaction"] = {
1287145,
1287146,
},
["Swirling Flames"] = {
1287147,
1292797,
1294018,
1294020,
},
["Whirling Ice"] = {
1287148,
1292798,
1294073,
1294074,
},
["Ritual of Might"] = {
1287153,
},
["[DNT] Banners of Might - Reduce Stack"] = {
1287154,
1288084,
},
["Tearing Out Wires"] = {
1287159,
1288140,
},
["[DNT] Snake Shoulders"] = {
1287164,
},
["Torn Wires"] = {
1287166,
1288139,
},
["[DNT] Speak to Dying Warrior"] = {
1287167,
},
["[DNT] Ping Amani at Battle Start"] = {
1287169,
},
["Heart of the Med'jai"] = {
1287170,
},
["[DNT] Speak to Vengeful Spirit"] = {
1287179,
1289526,
},
["[DNT] Frost Grub Spawn Aura"] = {
1287188,
},
["Serpent's Renewal"] = {
1287189,
1312144,
1312145,
},
["Inspiration Banner - Area Trigger Visual [DNT]"] = {
1287192,
},
["[DNT] Signal Self"] = {
1287194,
},
["Noxious Spitfall"] = {
1287195,
1287223,
1287224,
},
["[DNT] Enrage"] = {
1287197,
1287212,
},
["Blighted Toxin"] = {
1287200,
1287222,
1287226,
1287227,
1287230,
},
["[DNT] Speak to Scout"] = {
1287202,
},
["Ember Marked"] = {
1287209,
1289240,
1289252,
},
["[DNT] Venom Totem - Danger Zone"] = {
1287211,
},
["[DNT] Riding Yak - Summon 2"] = {
1287214,
},
["Rigging"] = {
1287235,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Visual (Purple)"] = {
1287237,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump (Purple)"] = {
1287238,
},
["Spectral Coils"] = {
1287250,
1287260,
1287265,
1299010,
1299033,
1299059,
1299063,
1299069,
1300012,
1300530,
1300531,
1302692,
1308927,
1315542,
1315543,
1315544,
1315545,
1315546,
1315547,
1315548,
1315549,
1315702,
1315705,
1315706,
1316710,
},
["[DNT]Boss 1 Jump Charge"] = {
1287251,
1287253,
},
["[DNT] Gorger Mining"] = {
1287259,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump (Horizontal)"] = {
1287261,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump Visual (Horizontal)"] = {
1287262,
},
["Shrine of Shackles"] = {
1287269,
},
["Venomfang Blade"] = {
1287271,
},
["Gnashing Extraction"] = {
1287278,
1287551,
1287553,
1287578,
1287878,
1287899,
1288052,
1288151,
1288268,
1288493,
1288784,
1289421,
},
["[DNT] Mauler Digging"] = {
1287281,
},
["[DNT] Void Cosmic Precast Base State"] = {
1287283,
},
["Possess Zul'jan"] = {
1287284,
1287290,
1287673,
},
["Strength of Sargeras"] = {
1287291,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump - Lasso"] = {
1287292,
},
["Viperlash Blade"] = {
1287295,
1287305,
},
["Venom Dash"] = {
1287312,
1287314,
1287315,
1287316,
1287320,
},
["Essence Rend"] = {
1287322,
1287426,
1287427,
1287434,
1287983,
1287987,
},
["Chill Blast"] = {
1287324,
1287815,
},
["Siphoning Venom"] = {
1287331,
1287355,
},
["Frost Fissure"] = {
1287337,
1287343,
1287347,
1287351,
1306285,
},
["Overloaded Manaling"] = {
1287339,
},
["Teleport Normal (DNT)"] = {
1287348,
1287349,
},
["Teleport Far Away (DNT)"] = {
1287352,
},
["Void-Touched Snapdragon"] = {
1287357,
},
["Void-Corrupted Lynx"] = {
1287359,
},
["[DNT] Player In Area"] = {
1287363,
},
["[DNT] React - Trigger"] = {
1287364,
},
["[DNT] React"] = {
1287365,
},
["Void-Bathed Snapdragon"] = {
1287374,
},
["Void-Touched Chick"] = {
1287376,
},
["Void-Touched Lynx Kitten"] = {
1287380,
},
["[DNT] Flag Cooldown Quest"] = {
1287382,
},
["[DNT] Clear Cooldown Quest"] = {
1287383,
},
["[DNT] Adoption!"] = {
1287386,
},
["[DNT] Delayed Adoption"] = {
1287387,
},
["[DNT] Denied Adoption"] = {
1287388,
},
["[DNT] Diver - Boss Despawn"] = {
1287392,
1287393,
},
["[DNT] Cancel Guardian Pup"] = {
1287399,
},
["Breath Refill"] = {
1287404,
1287408,
},
["Breath Meter - Increase by 30"] = {
1287405,
},
["[DNT] Breath Refill B"] = {
1287406,
},
["[DNT] Breath Refill C"] = {
1287407,
},
["Preload Training"] = {
1287409,
1287410,
1287411,
1287412,
},
["Barrier B3 Monster"] = {
1287415,
},
["Barrier B Monster"] = {
1287416,
1287441,
},
["Rage Machine Explosion"] = {
1287422,
},
["Barrier C Monster"] = {
1287423,
1287424,
},
["Void-Touched Orbs"] = {
1287425,
},
["Barrier B2  Monster"] = {
1287429,
1287442,
},
["Heat Exchanger"] = {
1287430,
1287440,
},
["Rage Machine Main Explosion"] = {
1287431,
},
["Barrier B3  Monster"] = {
1287432,
},
["Ruptured Void"] = {
1287451,
1287452,
},
["Lighthook Grapple"] = {
1287466,
},
["Supply Wagon Destination - Circle + Arrow [DNT]"] = {
1287473,
},
["[DNT] Summon Soulcoiler Soul - Missile"] = {
1287481,
},
["[DNT] Summon Soulcoiler Soul - Summon"] = {
1287482,
},
["Soul Annihilation"] = {
1287486,
},
["Ping Soulcoiler Soul [DNT]"] = {
1287487,
},
["Lil'Kruul"] = {
1287493,
},
["[DNT] Cancel Client Scene Aura"] = {
1287494,
},
["Aerial Rush"] = {
1287500,
},
["[DNT] Destroying"] = {
1287501,
},
["Egg Stomp"] = {
1287505,
},
["Make Decoy"] = {
1287507,
},
["send event (DNT)"] = {
1287510,
1287712,
},
["Hivemind Retreat"] = {
1287531,
},
["Spawn Feather [DNT]"] = {
1287532,
},
["Gravebound Advance"] = {
1287533,
1287558,
1288792,
},
["Furiostraza"] = {
1287534,
},
["Poisoned Parasite"] = {
1287537,
},
["[DNT] Create Orange Swamp Leech"] = {
1287538,
},
["Ensemble: Sire's Ornate Attire"] = {
1287542,
},
["Rune of Lingering"] = {
1287555,
1287663,
1287665,
},
["Destroy Repair Supplies Items [DNT]"] = {
1287556,
},
["Muckwave"] = {
1287559,
},
["Dark Summons"] = {
1287562,
1287564,
},
["Call to Hatch"] = {
1287563,
1287567,
1287577,
},
["Arcane After-Image"] = {
1287566,
1287658,
1287694,
},
["Fulminating Strikes"] = {
1287568,
1287575,
1287576,
},
["Ooze"] = {
1287569,
1287581,
},
["Break Possession"] = {
1287572,
1287580,
},
["Knotted Swamp Stick"] = {
1287583,
},
["Mud Bolt"] = {
1287586,
},
["[DNT] Abandon Q3"] = {
1287589,
},
["[DNT] Abandon Q2"] = {
1287590,
},
["Elastic Rebound"] = {
1287591,
},
["Caustic Writhling"] = {
1287592,
},
["Jaundiced Slitherer"] = {
1287593,
},
["Nightfur Kapara"] = {
1287594,
},
["Sleek Snakebiter"] = {
1287598,
},
["Steady Croakfrog"] = {
1287599,
},
["Cursed Spawn"] = {
1287600,
},
["Mudbeam"] = {
1287602,
1288361,
},
["Autumn Snapling"] = {
1287603,
},
["[DNT] Create Red Snap Lizard"] = {
1287604,
},
["[DNT] Create Green Python"] = {
1287605,
},
["[DNT] Create Blue Swamp Toad"] = {
1287606,
},
["[DNT] Create Dark Ferret"] = {
1287607,
},
["[DNT] Create Dark Capybara"] = {
1287608,
},
["[DNT] Create Yellow Python"] = {
1287609,
},
["[DNT] Create Caustic Writhling"] = {
1287610,
},
["Lost Ritual Spear"] = {
1287611,
1287631,
1287703,
1288949,
},
["Stone Telekinesis"] = {
1287614,
1287615,
1287616,
1287633,
1287636,
1287640,
1288326,
1288330,
1288331,
1288349,
},
["Poisonous Spear"] = {
1287628,
},
["[DNT] Time of Day - Midnight"] = {
1287630,
},
["Corrosive Spread"] = {
1287641,
1287642,
1287644,
1287645,
1287660,
1287661,
},
["[DNT] Collar"] = {
1287646,
},
["Unchaining"] = {
1287647,
1292525,
1292543,
},
["Sporefall"] = {
1287652,
1287654,
},
["Colossus Unleashed"] = {
1287655,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump - Lasso Missle/Beam"] = {
1287657,
},
["Deepstalker's Mark"] = {
1287659,
},
["Too Angry to Die"] = {
1287666,
},
["[DNT] Jan'alai"] = {
1287668,
},
["Exhale Death"] = {
1287670,
1287671,
},
["[DNT] Talking Head: Scenario C4 S3"] = {
1287674,
},
["Loa's Thirst"] = {
1287675,
1287676,
1287678,
1287682,
},
["Cosmetic - Necro Teleport In"] = {
1287691,
},
["Depthstalker Snapdragon"] = {
1287693,
},
["Randomise Name"] = {
1287697,
1287698,
1287707,
1287757,
1287948,
},
["[DNT] Spellvis for Gal'fon's Bow"] = {
1287701,
},
["Severed Surge"] = {
1287702,
},
["[DNT]Paladins Door"] = {
1287710,
},
["Purging Breath"] = {
1287711,
1287715,
1287716,
1287724,
},
["[DNT]Paladins Door Visual"] = {
1287714,
},
["Reclaim Essence"] = {
1287718,
1309979,
},
["Spirit Erasure"] = {
1287722,
1300665,
},
["Aspect of the Serpent"] = {
1287723,
1287732,
},
["Mandate of the Void"] = {
1287725,
},
["Neighborhood Vendor"] = {
1287726,
1287729,
1287783,
1288307,
},
["Ability 1"] = {
1287736,
},
["Earth Tomb"] = {
1287737,
1287741,
1287743,
1287745,
1287746,
1287769,
},
["[DNT] Outside"] = {
1287739,
1287740,
1291509,
},
["12.1 Ula'tek - LS5 - Q03b - Let'aka Fire Visual - Right Hand"] = {
1287749,
},
["[DNT] Summon Skeleton"] = {
1287751,
1287762,
1287776,
1287785,
},
["12.1 Ula'tek - LS5 - Q03b - Let'aka Fire Visual - Left Hand"] = {
1287753,
},
["Fun Lover"] = {
1287755,
},
["Coursing Rift"] = {
1287761,
1287763,
1287764,
1287766,
},
["Rustic Toy"] = {
1287767,
},
["12.1 Ula'tek - LS5 - Q03b - Let'aka Honor Credit"] = {
1287775,
},
["[DNT] Memories of Alleria"] = {
1287778,
1287779,
},
["[DNT] Talking Head: Scenario C1 S5"] = {
1287782,
},
["Tindral Germinating Aura Immune"] = {
1287784,
},
["Saltfang Shoals Surfboard"] = {
1287788,
},
["Lost Skeleton"] = {
1287789,
},
["Venomblade Slash"] = {
1287794,
1287861,
},
["<DNT> Slow Fall"] = {
1287795,
},
["<DNT> Remove Clone"] = {
1287800,
},
["<DNT> Cancel Invis"] = {
1287804,
},
["Uncoil"] = {
1287805,
1287806,
1287807,
1287811,
},
["[DND] Invis Clone"] = {
1287816,
},
["Chilled Flesh"] = {
1287819,
},
["Ritual Marked"] = {
1287820,
},
["The Brightstar"] = {
1287843,
},
["Random Circumference Point Spine"] = {
1287844,
},
["Random Circumference Point Dark Bone"] = {
1287846,
},
["Random Circumference Point HD Bone"] = {
1287848,
},
["Rescued Dragonhawk Chick"] = {
1287849,
},
["Random Circumference Point Necro Skull"] = {
1287850,
},
["Random Circumference Point Skeletal Arm"] = {
1287851,
},
["Random Circumference Point HD Skull"] = {
1287852,
},
["Ability 2"] = {
1287853,
},
["Void-Infused Mindbreaker Fry"] = {
1287856,
},
["Intergalactic Draw"] = {
1287857,
1287858,
1287860,
1287862,
1287871,
1287887,
},
["Hearty Meat Pie Slice with Crunchy Bread"] = {
1287864,
},
["Call Snakes"] = {
1287866,
1287868,
1287869,
},
["Turbo Honey"] = {
1287870,
},
["Addictive Venom"] = {
1287874,
},
["12.0.7 Showdowns - Naigtal - Skiff Ride"] = {
1287875,
1302200,
},
["Flowering Succulent Arrangement"] = {
1287877,
},
["Ability 3"] = {
1287880,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault"] = {
1287881,
},
["[DNT] Option - Angry"] = {
1287888,
},
["12.0.7 Showdowns - Naigtal - Skiff - Rider OLD"] = {
1287889,
},
["Translocational Residue"] = {
1287890,
1287891,
},
["Translocational Nova"] = {
1287892,
1287894,
1287933,
},
["12.0.7 Showdowns - Naigtal - Skiff - Rider - Ability 01"] = {
1287895,
},
["Ability 4"] = {
1287898,
},
["Mojo'ito"] = {
1287902,
},
["12.0.7 Showdowns - Naigtal - Skiff - Start Route"] = {
1287903,
},
["Ability 5"] = {
1287904,
},
["[DNT] Option - Overworked"] = {
1287906,
},
["[DNT] Option - Sad"] = {
1287907,
},
["Wolf Pelt Rug"] = {
1287909,
},
["Cosmic Fusillade"] = {
1287911,
1287912,
1287913,
},
["Summon Amani Visitor"] = {
1287914,
},
["Cosmetic - Titan Waygate Teleport [DNT]"] = {
1287916,
},
["Overcoming Void"] = {
1287917,
1287919,
},
["Gifts From Beyond"] = {
1287922,
1288221,
1288222,
1288223,
1288225,
1288226,
1288227,
1288230,
},
["Psychokinesis"] = {
1287923,
1287925,
},
["Cosmetic - Ofi Staff"] = {
1287928,
},
["Cascading Quake"] = {
1287929,
1287930,
1287931,
1287932,
1288031,
1288032,
1288033,
1288034,
},
["Malignant Shell"] = {
1287934,
1295360,
1297213,
1301504,
1305037,
},
["Shell Storm"] = {
1287936,
1290357,
},
["Lightning Leap"] = {
1287954,
1287970,
},
["Wood Enthusiast"] = {
1287958,
},
["Curious"] = {
1287959,
},
["Nature Lover"] = {
1287960,
},
["Botanical Enthusiast"] = {
1287965,
},
["Furniture Aficionado"] = {
1287971,
},
["Banish Twilight"] = {
1287974,
},
["Mark of Gral"] = {
1287977,
1288012,
1290337,
},
["Vault Portal"] = {
1287979,
1287981,
1287982,
1287984,
},
["[DNT] Survival Progress"] = {
1288009,
},
["Surviving Null Space"] = {
1288010,
},
["Wax Sculpture"] = {
1288011,
1289472,
},
["Necrotic Drain"] = {
1288013,
},
["[DNT] Ping Wax Sculptor: Lyssabel Dawnpetal [cost: 1]"] = {
1288018,
},
["[DNT] Sculptor Working Channel"] = {
1288028,
},
["[DNT] Summon Banner"] = {
1288036,
1288051,
},
["Transition 1 Trigger"] = {
1288038,
},
["Transition 2 Trigger"] = {
1288040,
},
["Transition 3 Trigger"] = {
1288041,
},
["Transition 1"] = {
1288042,
},
["[DNT] Ice Block - Mount"] = {
1288043,
1288109,
1288113,
1288114,
1288137,
},
["Transition 2"] = {
1288044,
},
["Transition 3"] = {
1288045,
},
["Twins"] = {
1288046,
1288401,
1288425,
1292593,
1294225,
1295102,
1295128,
1295129,
1308193,
1308513,
},
["Center Charge"] = {
1288048,
},
["Generic Targeting (DNT)"] = {
1288053,
1288067,
},
["Generic - Scale NPC by 20% (0.3 second)"] = {
1288059,
},
["[DNT] Dak'zor gets kidnapped Play Scene"] = {
1288066,
},
["Decrypting Spirit"] = {
1288068,
},
["[DNT] Change Name - Wax Sculpture"] = {
1288070,
},
["[DNT] Wax Blank"] = {
1288073,
},
["Power Source"] = {
1288077,
},
["[DNT] Banners of Might - Dissipate"] = {
1288085,
},
["Lava-Enchanted Boots"] = {
1288095,
},
["The Boots are Lava (DNT)"] = {
1288096,
},
["Whack a Mole Pop Up"] = {
1288098,
},
["Scarab Missile Launch (DNT)"] = {
1288100,
1288107,
},
["Void Portal On"] = {
1288101,
},
["Sermon of Ula'tek"] = {
1288103,
1288124,
1298868,
1298873,
1298877,
1306239,
1309222,
1309229,
1309261,
1309267,
1309366,
1309374,
1309375,
},
["Void Portal Off"] = {
1288106,
},
["Void Portal Toggle"] = {
1288108,
},
["What a Mole Summon (DNT)"] = {
1288110,
1288111,
1288112,
1288116,
},
["Reading the Bones"] = {
1288122,
1288187,
},
["Echo of Ula'tek"] = {
1288125,
1298876,
},
["Wrath of Ula'tek"] = {
1288126,
1313418,
},
["Barricade Scaling Spawning 01 - Periodic Trigger [DNT]"] = {
1288129,
},
["Barricade Scaling Spawning 02 - Check For Players and Enemies [DNT]"] = {
1288130,
},
["Barricade Scaling Spawning 03a - Send Event to Spawn T1 [DNT]"] = {
1288134,
},
["Barricade Scaling Spawning 03b - Send Event to Spawn T3 [DNT]"] = {
1288135,
},
["Da-Nel's Arrival [DNT]"] = {
1288150,
},
["Shield of Horns"] = {
1288178,
1288180,
},
["Cancel Aqir Special Abilities (DNT)"] = {
1288186,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun"] = {
1288188,
},
["Wildness Charge"] = {
1288190,
},
["Philippa's Friendshape"] = {
1288207,
1290351,
},
["Open the Way"] = {
1288211,
1290758,
1290771,
1290986,
1290987,
1290988,
1293385,
1293386,
1293387,
1293388,
},
["[DNT] Diver - Fresh Start"] = {
1288215,
1288216,
1288220,
},
["Air Brake"] = {
1288217,
},
["Woldo's Wartcraft"] = {
1288218,
},
["Aerial Pause"] = {
1288224,
},
["Unstable Miasma"] = {
1288232,
1288260,
1288282,
},
["[DNT] Despawn Periodic"] = {
1288238,
},
["[DNT] Cursed Curios - Simulate NHS Choices"] = {
1288239,
},
["Hunger of Hogger"] = {
1288241,
1290342,
},
["[DNT] NHS Controller Start"] = {
1288256,
},
["Asteroid Belt"] = {
1288257,
},
["Set Health 25-45"] = {
1288258,
},
["Mogor's Manglin' Orb"] = {
1288262,
1288301,
1290344,
},
["[DNT] Test Pit of Saron"] = {
1288267,
},
["[DNT] Transform 7TR_Tauren_Pot01"] = {
1288270,
},
["[DNT] Transform 11EA_Earthen_Cooking_Country_HoneyPot03"] = {
1288271,
},
["[DNT] Transform 11GO_Goblin_Decor_TikiCup01"] = {
1288273,
},
["[DNT] Transform 10DG_Dragon_Cup01"] = {
1288275,
},
["[DNT] Transform 12PH_Folk_Mirror_Wall01"] = {
1288277,
},
["[DNT] Transform 12PH_Opulent_Mirror_Wall01"] = {
1288279,
},
["[DNT] Transform 12BE_BloodElf_Lighting_LanternFloating02"] = {
1288280,
},
["[DNT] Transform 12PM_Primitive_Decor_KnickKnack03"] = {
1288281,
},
["[DNT] Transform 12PM_Primitive_Decor_KnickKnack04"] = {
1288283,
},
["[DNT] Transform 12PM_Primitive_Decor_KnickKnack07"] = {
1288284,
},
["[DNT] Transform 12PM_Primitive_Decor_KnickKnack08"] = {
1288285,
},
["[DNT] Transform 12PH_Opulent_TableLight02"] = {
1288286,
},
["[DNT] Transform 12TR_Amani_Ritual_FuneraryUrn04"] = {
1288287,
},
["[DNT] Transform 12PM_Primitive_Storage_Urn02"] = {
1288288,
},
["[DNT] Transform 12PM_Primitive_Defense_Axe01"] = {
1288289,
},
["Clinging Murk"] = {
1288297,
1303097,
},
["[DNT] Snow Pile"] = {
1288299,
},
["[DNT] Snow Slow"] = {
1288303,
},
["Void Old God Shader - Visual - KM"] = {
1288308,
},
["[DNT] Goal"] = {
1288309,
1288311,
},
["Wooden Toy"] = {
1288310,
},
["Crispy Lamb Salad Bowl"] = {
1288312,
},
["conversation {DNT}"] = {
1288313,
1289742,
1289959,
1290190,
1290495,
},
["Flowering Arrangement"] = {
1288315,
},
["Latch (DNT)"] = {
1288316,
},
["Kaffinated Cider"] = {
1288317,
},
["Charming Seat Cushion"] = {
1288318,
},
["Falling (DNT)"] = {
1288319,
1290559,
},
["Charge Area Trigger (DNT)"] = {
1288321,
1290441,
},
["Manastorm's Murlocalypse"] = {
1288323,
1288324,
1288337,
1290349,
},
["Biting Larvae Stomp [DNT]"] = {
1288329,
},
["Snakeskin Lining"] = {
1288335,
1296550,
1296561,
},
["Cancel Latch (DNT)"] = {
1288338,
},
["Scenario Controller Skyriding (DNT)"] = {
1288351,
},
["Ghostly Object [DNT]"] = {
1288360,
1311569,
},
["[DNT] Ping boss"] = {
1288362,
},
["Conflicted"] = {
1288369,
},
["Phantom Tide"] = {
1288373,
},
["Ghostly Summons"] = {
1288374,
},
["Spooky Summons"] = {
1288375,
},
["Ghostly Interference"] = {
1288376,
1288377,
},
["Wriggling Capybara"] = {
1288378,
},
["Cappy"] = {
1288380,
},
["Curious Lynx Kitten"] = {
1288381,
},
["Vine Pull Complete [DNT]"] = {
1288382,
},
["Vine Pulling Sound [DNT]"] = {
1288384,
},
["Twisted Vine [DNT]"] = {
1288385,
},
["[DNT] Contribute Water"] = {
1288398,
},
["[DNT] Achievement Credit"] = {
1288399,
},
["Carry 12TR_AMANI_STORAGE_CRATE01 [DNT]"] = {
1288402,
},
["Ensemble: Sunlit Petalweave"] = {
1288433,
},
["Final Leg Scaling Spawning 01 - Periodic Trigger [DNT]"] = {
1288436,
},
["Final Leg Scaling Spawning 02 - Check For Players and Enemies [DNT]"] = {
1288437,
},
["Ensemble: Scarlet Petalweave"] = {
1288438,
},
["Final Leg Scaling Spawning 03a - Send Event to Spawn T1 [DNT]"] = {
1288439,
},
["Final Leg Scaling Spawning 03b - Send Event to Spawn T3 [DNT]"] = {
1288440,
},
["Ensemble: Blush Petalweave"] = {
1288441,
},
["[DNT] Medium Event - PushLoot"] = {
1288442,
},
["Ensemble: Azure Petalweave"] = {
1288444,
},
["Wind Charged"] = {
1288452,
},
["[DNT] Thrall Vehicle"] = {
1288453,
1288642,
1290659,
1290668,
1322093,
},
["Equipping Gear"] = {
1288454,
},
["Throw Equipment"] = {
1288458,
1288459,
},
["[DNT] Small Repeatables Selector"] = {
1288460,
},
["Scared Recruit (DNT)"] = {
1288461,
},
["[DNT] Wax Sculpture Player Choice"] = {
1288463,
},
["Genuflect"] = {
1288473,
},
["Niby's Contractually Obligated Assistance"] = {
1288477,
},
["[DNT] Medium Event Scheduler - Upper"] = {
1288481,
},
["[DNT] Cosmetic Void Drain"] = {
1288482,
},
["Throw Equipment (DNT)"] = {
1288483,
1290612,
},
["Imp-roved Imp-losion"] = {
1288487,
1288488,
1288491,
1288495,
1288497,
1288498,
},
["[DNT] Kaldorei Spirit Heal %"] = {
1288489,
},
["[DNT] Ping Wax Sculptor: Tocho Cloudhide [cost: 1]"] = {
1288501,
},
["[DNT] Ping Wax Sculptor: TLA [cost: 1]"] = {
1288502,
},
["[DNT] Ping Wax Sculptor: Dire Kobold [cost: 1]"] = {
1288503,
},
["[DNT] Ping Wax Sculptor: Ancient Kobold [cost: 1]"] = {
1288504,
},
["[DNT] Ping Wax Sculptor: Waxtail Mole [cost: 1]"] = {
1288505,
},
["[DNT] Ping Wax Sculptor: Pet Candle [cost: 1]"] = {
1288506,
},
["[DNT] Ping Wax Sculptor: Fog Beast [cost: 1]"] = {
1288507,
},
["[DNT] Ping Wax Sculptor: Deepflayer [cost: 1]"] = {
1288509,
},
["[DNT] Ping Wax Sculptor: Thrall [cost: 5]"] = {
1288511,
},
["[DNT] Ping Wax Sculptor: Jaina [cost: 5]"] = {
1288512,
},
["[DNT] Ping Wax Sculptor: Sylvanas [cost: 5]"] = {
1288513,
},
["[DNT] Ping Wax Sculptor: Anduin [cost: 5]"] = {
1288514,
},
["[DNT] Cast spells"] = {
1288516,
1289567,
1289571,
1289578,
},
["Conjure Firestone"] = {
1288517,
1288520,
},
["Demoralized Aura (DNT)"] = {
1288519,
},
["(DNT) Ritual Sites"] = {
1288523,
},
["[DNT] stun"] = {
1288526,
},
["Guile of the Tortollan Monk"] = {
1288528,
1288580,
},
["[DNT] Delay Cast Stun"] = {
1288531,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Fire"] = {
1288532,
},
["Gal'fon's Interact [DNT]"] = {
1288534,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Fire Impact"] = {
1288535,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Fire - Scatter"] = {
1288540,
},
["Emergency Cupcakes"] = {
1288541,
1288544,
1288570,
},
["Lost and Found"] = {
1288543,
1288576,
1288579,
},
["[DNT] Void Assaults - Send Step 00 Credit"] = {
1288552,
},
["Hollowed"] = {
1288555,
},
["12.1.5  TLS/RTC Start [DNT]"] = {
1288557,
},
["[DNT] Medium Event - Upper Area"] = {
1288562,
},
["[DNT] Medium Event - Lower Area"] = {
1288563,
},
["[DNT] Cursed Curios - Scenario Entry - Legion"] = {
1288566,
},
["[DNT] Fishing Icon Bubble"] = {
1288594,
},
["Ping Leaves [DNT]"] = {
1288598,
1288601,
},
["Easy Riding"] = {
1288599,
1299969,
1299971,
},
["[DND] Pet Interact Check"] = {
1288600,
},
["[DNT] Rotleaf Pile"] = {
1288602,
},
["[DNT] Score - Update Current Points"] = {
1288621,
},
["Barricade Explosion 01 - Cover [DNT]"] = {
1288622,
},
["Barricade Explosion 02 - Missile [DNT]"] = {
1288623,
},
["Summon Venomous Ooze"] = {
1288638,
},
["[DNT] Came from Razorwind"] = {
1288640,
},
["[DNT] Came from FP"] = {
1288641,
},
["[DNT] Hidden in Well"] = {
1288656,
},
["[DNT] Ping Flametender"] = {
1288678,
},
["Client Scene Linger (DNT)"] = {
1288681,
1292517,
},
["[DNT] Enemy Type Checker"] = {
1288685,
},
["Queue for The Primal Bulwark"] = {
1288699,
},
["Queue for Caverns of Infusion"] = {
1288706,
},
["Queue for Fury of the Storm"] = {
1288707,
},
["[DNT] Aura Removals"] = {
1288708,
},
["Queue for Discarded Works"] = {
1288710,
},
["Queue for Fury of Giants"] = {
1288714,
},
["Queue for Nelthation's Shadow"] = {
1288715,
},
["Queue for Edge of the Void"] = {
1288716,
},
["Queue for Incarnate's Wake"] = {
1288717,
},
["Queue for The Viridian Weave"] = {
1288718,
},
["Spirit Annihilation"] = {
1288719,
},
["Queue for Fate of Amirdrassil"] = {
1288720,
},
["Contained Corruption"] = {
1288722,
1294253,
1294440,
1295156,
1299281,
1299282,
1299283,
1301813,
1301814,
},
["Stolen Artifact"] = {
1288723,
},
["[DNT] Ping Tank for Despawn"] = {
1288724,
},
["Collect Dark Obelisk"] = {
1288725,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_Window_Interior02.M2"] = {
1288726,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_Opulent_Chandelier02.M2"] = {
1288727,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 12PH_BloodElf_Decor_Chair_Porchswing01.M2"] = {
1288728,
},
["Collect Sin'dorei Garden Swing"] = {
1288729,
},
["Collect Venomjade Necklace"] = {
1288742,
},
["Collect Feathered Ula'tek Talisman"] = {
1288743,
},
["Roiling Dark"] = {
1288744,
1288746,
1288748,
},
["Collect Open Serpentine Reliquary"] = {
1288745,
},
["Convo (DNT)"] = {
1288749,
1288756,
},
["Queue for The Molten Incursion"] = {
1288750,
},
["[DNT] Reservation"] = {
1288754,
},
["Finnow Chum"] = {
1288763,
},
["Plecofin Bait"] = {
1288766,
},
["Murkskimmer Meat"] = {
1288768,
},
["Inspiration Banner 01 - Trigger Spell on Missile Impact [DNT]"] = {
1288770,
},
["Pressurized Eyeglass"] = {
1288771,
},
["Emberlyn"] = {
1288774,
},
["Aura of the Lich"] = {
1288779,
},
["Venom Infusion"] = {
1288781,
1288782,
1288783,
1288785,
1288786,
1289295,
1289303,
1290035,
1296184,
1296210,
1302935,
1304499,
1305686,
1305687,
1305688,
1305689,
1307817,
1315065,
1315187,
},
["Essence Trap"] = {
1288787,
1288788,
1288789,
1288790,
1288791,
1295913,
1295914,
1295921,
1295974,
1295975,
1295978,
1305614,
1305664,
1305665,
1305666,
1315062,
1315170,
},
["Viperwind Idol"] = {
1288794,
1288795,
1288796,
1288797,
1288798,
1308277,
1313649,
1314513,
1314541,
1314550,
1314564,
1314565,
1314566,
1314567,
1314568,
1314569,
1314570,
1314572,
1314573,
},
["Dusty Loa Totem"] = {
1288801,
1288802,
1288803,
1288804,
1288805,
1314952,
1314955,
1314971,
1314972,
1314973,
1314974,
1314978,
},
["Investigating Fragment of Power"] = {
1288808,
},
["Cast"] = {
1288824,
},
["Vaults"] = {
1288825,
},
["Corrode Spirit"] = {
1288829,
1288830,
1292723,
1292724,
1292725,
1292726,
1292727,
1292728,
1292729,
1292730,
1292731,
1292732,
1292733,
1292734,
1292735,
1292736,
1303258,
1303500,
1305036,
1314214,
},
["Collect Twilight Obelisk"] = {
1288843,
},
["Shell Depleted"] = {
1288859,
1288861,
},
["[DNT] Use Shield"] = {
1288863,
},
["Tempest Winds"] = {
1288864,
1288869,
1288873,
1288874,
1288885,
1289754,
1289755,
1289756,
1289758,
1289761,
1310720,
1311805,
1311808,
},
["Mycelial Bloom"] = {
1288875,
},
["[DNT] Scenario: Cursed Keepsake"] = {
1288876,
},
["Anguish Grenade"] = {
1288878,
1288881,
},
["Serpent's Bite"] = {
1288879,
1293046,
1293146,
1295838,
1295840,
1295844,
1295876,
1295905,
1305872,
1306847,
1312876,
},
["Combine Galactic Voidsliver"] = {
1288884,
},
["(DNT) Void Assaults - Hostile Activity"] = {
1288886,
},
["Galactic Void Matrix"] = {
1288889,
1288902,
1296214,
},
["Unlock Challenge: Tendrils"] = {
1288893,
},
["Unlock Challenge: Tainted Corpses"] = {
1288895,
},
["Unlock Challenge: Manifestations"] = {
1288900,
},
["[DNT] Summon Soulcoiler Elite - Summon"] = {
1288909,
},
["[DNT] Summon Soulcoiler Elite - Missile"] = {
1288911,
},
["Unlock Challenge: Reinforced"] = {
1288912,
},
["Hanging Webbing"] = {
1288913,
1288946,
},
["Ping Sarcophagus Bunny [DNT]"] = {
1288915,
},
["Unlock Challenge: Magical Alarm Bells"] = {
1288916,
},
["Unlock Challenge: Patrols"] = {
1288917,
},
["Unlock Challenges: Malevolent Boons"] = {
1288918,
},
["Unlock Challenge: Embers"] = {
1288920,
},
["Corner Webbing"] = {
1288922,
1288938,
},
["[DNT] Medium Event Scheduler - Lower"] = {
1288925,
},
["Cooking Fish"] = {
1288927,
},
["Teleport to the Archives"] = {
1288928,
},
["Lava Spurt"] = {
1288929,
1288930,
},
["Snakeoid Brute Eating Animation [DNT]"] = {
1288940,
},
["Imp Lord"] = {
1288945,
},
["Fel Ravager"] = {
1288950,
},
["Pillar Emerge Effect [DNT]"] = {
1288958,
1289048,
1289054,
},
["Clear Barrier"] = {
1288959,
},
["Shadow Grate Area Trigger"] = {
1288960,
},
["Collect Clutch of Ula'tek"] = {
1288966,
},
["Recently Demon Has Been Summoned [DNT]"] = {
1288970,
},
["[DNT] Venom  Creation - Shadow - Multi Summon- ENHANCED"] = {
1288997,
},
["Assemble Key"] = {
1289036,
},
["Tired Spider"] = {
1289038,
},
["Soul Ritual"] = {
1289045,
1289051,
1289056,
1289068,
},
["[DNT] Venom  Creation - Blood - ENHANCED"] = {
1289047,
},
["[DNT] 12.0.7 Showdowns - Naigtal - Event - Floating Shrooms - Treasure - Got Loot"] = {
1289050,
},
["Packaging"] = {
1289052,
},
["[DNT] Summon Thaze'ala - Annihilation Time"] = {
1289066,
},
["Pillar Despawn Visual"] = {
1289070,
1289071,
},
["GENERAL Enhanced Fountain Active"] = {
1289072,
},
["12.1 Ula'tek - LS5 - Q03a - Thaze'ala Attack 1"] = {
1289073,
},
["Fire Grate Area Trigger"] = {
1289074,
},
["12.1 Ula'tek - LS5 - Q03a - Kill Credit to Demon Creator: Soul Annihilated"] = {
1289075,
},
["[DNT] Venom Creation - Fire - ENHANCED"] = {
1289076,
},
["[DNT] Major Attack Completed Aura"] = {
1289083,
},
["Malevolent Boon"] = {
1289089,
1289102,
1289103,
1289105,
1289106,
1289107,
1291648,
1291737,
1291738,
1291739,
1291741,
1291742,
1291743,
1291744,
1291745,
1291746,
1291747,
1291750,
1291751,
1291752,
1291753,
1291754,
1291755,
1291756,
},
["Ritual of the Hydra"] = {
1289093,
1289251,
},
["Defense (DNT)"] = {
1289094,
1289095,
1289096,
1289097,
},
["Venom Shroud"] = {
1289098,
},
["Ensemble: Righteous Lawbringer"] = {
1289099,
},
["Ensemble: Bloodwatch Outlaw"] = {
1289100,
},
["Ensemble: Duskwatch Outlaw"] = {
1289101,
},
["Ensemble: Badlands Lawbringer"] = {
1289104,
},
["Ensemble: Midnight Outlaw"] = {
1289108,
},
["Thunder Spit"] = {
1289109,
1289587,
1289588,
1289602,
1291734,
1291735,
1298329,
},
["[DO NOT USE]Thunder Breathing"] = {
1289110,
},
["[UNUSE]Heavenfall Thunder"] = {
1289111,
},
["Collect Egg of Ula'tek"] = {
1289113,
},
["Collect Destroyed Clutch of Ula'tek"] = {
1289118,
},
["Void Old God Dissolve - Visual - KM"] = {
1289120,
},
["Studying Dark Particles"] = {
1289146,
1289150,
},
["Ula'tek's Gift"] = {
1289148,
1291581,
1299890,
1303477,
},
["Anim Replace - Stand -> Ready2HL"] = {
1289151,
},
["Add Keystone Affix: Lindormi's Guidance"] = {
1289155,
},
["[DNT] Add to Vaults"] = {
1289156,
},
["[DNT] Health Aura - Deduct -1"] = {
1289158,
},
["Unveil Gateway"] = {
1289160,
},
["[DNT]Charge"] = {
1289163,
1289167,
1289209,
1290244,
1290245,
},
["Root Growth"] = {
1289166,
1289170,
},
["Gift Expunction"] = {
1289168,
},
["Trinket 4 Activated"] = {
1289172,
1295028,
},
["Trinket 3 Activated"] = {
1289173,
1295023,
},
["Trinket 2 Activated"] = {
1289174,
1295020,
},
["Trinket 1 Activated"] = {
1289175,
1295014,
},
["[DNT] Deactivate Trinkets"] = {
1289176,
1295017,
},
["Venomous Backlash"] = {
1289181,
},
["[DNT]RP Attack Area Trigger"] = {
1289189,
},
["Caustic Deluge"] = {
1289192,
1289237,
1289994,
1290324,
},
["[DNT] Ping Taplist -> Missile -> Summon"] = {
1289193,
},
["[DNT]Summon Poison egg"] = {
1289207,
1289286,
},
["[DNT]Summon Sand egg"] = {
1289208,
1289293,
},
["[DNT]RP Void AoE"] = {
1289211,
},
["Fang of Ula'tek"] = {
1289212,
1308794,
1308808,
},
["[DNT]Fire Pyre"] = {
1289219,
},
["Light Guardian's Reward"] = {
1289221,
},
["Return to Silvermoon City"] = {
1289222,
},
["Hydra Strike"] = {
1289223,
1289224,
},
["Black Eruption"] = {
1289225,
1289226,
1289231,
1289244,
1289254,
},
["Storm Blessed"] = {
1289229,
1310311,
},
["[DNT]Blood Stain"] = {
1289233,
},
["[DNT]Bug Juice"] = {
1289235,
},
["Spiritual Supplication"] = {
1289239,
1289245,
},
["Adds Despawn Visual"] = {
1289247,
},
["[DNT] I Don't Feel So Well..."] = {
1289257,
},
["Corrosive Essence"] = {
1289258,
1289260,
1289265,
},
["[DNT] Void Creature Death"] = {
1289261,
},
["Venomous Wound"] = {
1289262,
},
["Rotten Cascade"] = {
1289267,
1289268,
1289269,
1289270,
},
["Remnant of Hakkar"] = {
1289281,
},
["Solidified Venom"] = {
1289282,
},
["Relic of Dambala"] = {
1289283,
},
["Effigy of Hethiss"] = {
1289284,
},
["Idol of Sseratus"] = {
1289285,
},
["Icon of Mot'amra"] = {
1289287,
},
["[DNT]Summon Poison"] = {
1289289,
},
["[DNT]Summon Sand"] = {
1289291,
},
["Venomous Barrier"] = {
1289294,
},
["The Sire's Ghastly Screecher"] = {
1289296,
},
["Entwined Step"] = {
1289306,
1289828,
1293497,
},
["[DNT] Cosmetic Summon"] = {
1289309,
},
["[DNT]Blister Creep Visual Aura"] = {
1289314,
1290274,
},
["Met Grave Person (DNT)"] = {
1289324,
},
["Met Person A (DNT)"] = {
1289325,
},
["Met Person B (DNT)"] = {
1289326,
},
["Met Person C (DNT)"] = {
1289327,
},
["[DNT] Cosmetic Cast - Void"] = {
1289331,
1289669,
},
["Flitray Fling"] = {
1289335,
1289337,
1289338,
},
["[DNT] Spirit Realm"] = {
1289340,
},
["[DNT] Small 09 Target"] = {
1289347,
1289348,
1289349,
},
["Hunting for Vengeance"] = {
1289350,
},
["Title: Volunteer"] = {
1289351,
},
["Manifest Anguish"] = {
1289354,
},
["Title: Caring Citizen"] = {
1289357,
},
["Collect Housing Fixture: Lush Garden Treehouse Base"] = {
1289358,
},
["Collect Housing Fixture: Lush Garden Treehouse Door"] = {
1289359,
1291538,
},
["Collect Housing Fixture: Lush Garden Treehouse Roof"] = {
1289361,
1291539,
},
["Title: The Backbone of the Realm"] = {
1289362,
},
["Title: The Philanthropist"] = {
1289363,
},
["Title: The Everlasting"] = {
1289364,
},
["Title: World Apex"] = {
1289365,
},
["Title: Azeroth's Top Ten Youth"] = {
1289367,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump - Lasso Spell Override"] = {
1289368,
},
["Title: Model of the Era"] = {
1289370,
},
["Title: Big Brother"] = {
1289371,
},
["[DNT] Rune 01"] = {
1289383,
1289491,
},
["[DNT] Rune 02"] = {
1289389,
1289492,
},
["[DNT] Rune 03"] = {
1289391,
1289493,
},
["Interrupt Cast"] = {
1289398,
},
["[DNT] Conditional Visibility"] = {
1289399,
},
["Stir the Depths"] = {
1289400,
1289521,
1290956,
1292806,
1292807,
1295175,
1295457,
},
["Locate Prey Cancel [DNT]"] = {
1289418,
1329160,
},
["Corrosive Enhancement"] = {
1289423,
1292295,
1293602,
},
["Tyr's Security Disc"] = {
1289424,
1298434,
1299904,
},
["<DNT> - Quest Credit"] = {
1289438,
1289439,
1289440,
1289441,
1289442,
1289443,
1289444,
1289445,
1289446,
},
["[DNT] Wax Statue EAB"] = {
1289454,
},
["[DNT] Ping Wax Sculptor: Alexstrasza [cost: 10]"] = {
1289456,
},
["[DNT] Ping Wax Sculptor: Candle Art [cost: 1]"] = {
1289457,
},
["[DNT] Ping Wax Sculptor: Dragon [cost: 10]"] = {
1289458,
},
["[DNT] Ping Wax Sculptor: Awakened Phalanx [cost: 5]"] = {
1289459,
},
["Commissioned by:"] = {
1289460,
},
["[DNT] Ping Wax Sculptor: Mushroom Lasher [cost: 1]"] = {
1289461,
},
["[DNT] Ping Wax Sculptor: Skipper [cost: 1]"] = {
1289462,
},
["[DNT] Ping Wax Sculptor: Strider [cost: 3]"] = {
1289463,
},
["[DNT] Ping Wax Sculptor: Wax Hulk [cost: 3]"] = {
1289464,
},
["[DNT] Ping Wax Sculptor: Torchsnarl [cost: 5]"] = {
1289465,
},
["[DNT] Ping Wax Sculptor: Wax Golem [cost: 10]"] = {
1289466,
},
["[DNT] Ping Wax Sculptor: Rock Snail [cost: 1]"] = {
1289467,
},
["[DNT] Ping Wax Sculptor: Lava Snail [cost: 3]"] = {
1289468,
},
["[DNT] Ping Wax Sculptor: Kobyss [cost: 3]"] = {
1289469,
},
["[DNT] Ping Wax Sculptor: Kobold Friend [cost: 1]"] = {
1289470,
},
["[DNT] Ping Wax Sculptor Special: You [cost: 10]"] = {
1289471,
},
["Posing"] = {
1289473,
},
["[DNT] Community Wax Player Choice"] = {
1289474,
},
["Donate Community Wax"] = {
1289475,
},
["Receive Community Wax"] = {
1289476,
},
["Recently Received Wax Donation"] = {
1289477,
},
["Recently Donated Wax"] = {
1289478,
},
["[DNT] Wax Cauldron Bunny Donation Trigger"] = {
1289479,
},
["Into the Wax-Cooker!"] = {
1289480,
1291573,
},
["[DNT] Wax Cauldron Override"] = {
1289481,
},
["Shinier!"] = {
1289482,
1289511,
},
["[DNT] Rune01 Active"] = {
1289485,
},
["[DNT] Rune02 Active"] = {
1289486,
},
["[DNT] Rune03 Active"] = {
1289487,
},
["[DNT] Periodic Rune Selector"] = {
1289488,
},
["[DNT] Rune01 Credit"] = {
1289494,
},
["[DNT] Rune02 Credit"] = {
1289495,
},
["[DNT] Rune03 Credit"] = {
1289496,
},
["[DNT] Ritual Completed"] = {
1289497,
},
["[DNT] Er'inye Spawn Spell"] = {
1289498,
},
["[DNT] Community Wax visuals"] = {
1289499,
},
["[DNT] Ritual Complete - NPC"] = {
1289502,
},
["[DNT] Ritual Complete - Player"] = {
1289507,
},
["Spirit Guide"] = {
1289508,
},
["[DNT] Hot/Cold - Summon"] = {
1289509,
},
["Swift Security"] = {
1289513,
},
["Ritual Site Renown"] = {
1289514,
1292799,
1292800,
},
["Field Accolades"] = {
1289516,
1298536,
1298537,
},
["Venom Sigil [DNT]"] = {
1289517,
1289542,
},
["Ritual Spoils"] = {
1289518,
1289829,
1289830,
1289831,
1289832,
1289833,
},
["[DNT] Speak to Er'inye"] = {
1289524,
1289551,
1289857,
},
["[DNT] Aol'ggin to Tekkan - After Wave"] = {
1289525,
},
["[DNT] Speak to Tortured Spirit"] = {
1289528,
},
["[DNT] Crossbow Visual"] = {
1289529,
},
["[DNT] Teleport to Ashenvale"] = {
1289533,
},
["Met Final Person (DNT)"] = {
1289538,
},
["Met Chef Person (DNT)"] = {
1289539,
},
["Got Potion (DNT)"] = {
1289540,
},
["[DNT] Teleport to Durotar"] = {
1289541,
1322813,
},
["[DNT]Poison Spawn"] = {
1289544,
},
["[DNT]Sand Spawn"] = {
1289547,
},
["Looted the Treasure [DNT]"] = {
1289548,
},
["Wraithwalk"] = {
1289558,
1320553,
},
["[DNT] Jump Attack"] = {
1289559,
},
["Wraith Teleport"] = {
1289560,
1289568,
1320566,
},
["[DNT] Push Key"] = {
1289564,
},
["[DNT] Push Stew"] = {
1289565,
},
["[DNT] Push Potion"] = {
1289566,
},
["Kill Credit [DNT] Broadcast"] = {
1289569,
1296980,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Firing Burst"] = {
1289581,
},
["[DNT] Artifact Channel"] = {
1289582,
},
["Burrow Emerge"] = {
1289585,
},
["Lingering Storm"] = {
1289589,
1293133,
},
["Breath and Blood"] = {
1289592,
1289593,
},
["12.0.7 Showdowns - Naigtal - Skiff - Transport Rider"] = {
1289599,
},
["[DNT] Add to Big Micro"] = {
1289601,
},
["[DNT] 12.0.7 Showdowns - Ethereal Transport Skiff - Transport Loot"] = {
1289604,
},
["[DNT] 12.0.7 Showdowns - Ethereal Transport Skiff - Transport Loot Interact"] = {
1289609,
},
["[DNT] Bear's Burden - Grasping Vines"] = {
1289614,
1290175,
1290176,
},
["[DNT] 12.0.7 Showdowns - Ethereal Transport Skiff - Transport Loot Interact Prompt"] = {
1289619,
},
["Collect Venomous Tendril"] = {
1289634,
},
["Collect Oozing Vilescar Barricade"] = {
1289635,
},
["Cosmetic - Shadow Spawn"] = {
1289649,
},
["Visage Chosen Identity Tracker [DNT]"] = {
1289650,
},
["[DNT] Serpent Burrow Bunny"] = {
1289652,
},
["[DNT] Energy Missile"] = {
1289656,
1293582,
},
["[DNT] Void Decal 01"] = {
1289657,
},
["[DNT] Void Decal 02"] = {
1289658,
},
["[DNT] Void Decal 03"] = {
1289659,
},
["[DNT] Void Decal 04"] = {
1289660,
},
["[DNT] Void Decal 05"] = {
1289661,
},
["[DNT] Void Decal 06"] = {
1289662,
},
["Holding Wax Pot"] = {
1289663,
},
["Garden"] = {
1289667,
},
["Pearl Adornment"] = {
1289685,
},
["Tether of Awakening"] = {
1289696,
1295196,
1306178,
1312137,
},
["Beckon Emptiness"] = {
1289700,
},
["[DNT] Empty Soul Spawn"] = {
1289701,
},
["Send to Nothing"] = {
1289702,
},
["[DNT] Death Spell"] = {
1289706,
1289708,
1289709,
},
["[DND] Firework - Red - Normal or Triburst"] = {
1289710,
},
["Spawn of Ula'tek"] = {
1289715,
1289770,
},
["[DND] Firework - Blue - Straight or Triburst"] = {
1289719,
},
["[DNT] Summon Large Rock Object"] = {
1289721,
},
["Holy Armaments"] = {
1289728,
1289890,
1289892,
},
["12.0.7 Showdowns - Naigtal - WQ - Simple - 002 - Submerged Skiff"] = {
1289730,
},
["[DNT] Ritual Site OOB"] = {
1289732,
1289733,
},
["[DNT] Quest Start Ping"] = {
1289736,
},
["Witherbark Warbear Harness"] = {
1289737,
1289799,
},
["Ironsap Grip"] = {
1289743,
},
["Concentrated Silvermoon Health Potion"] = {
1289744,
1295247,
},
["Liquid Luster"] = {
1289745,
1295132,
},
["Alluring Nostrum"] = {
1289746,
1295015,
},
["[DNT] Large Rock Interact [4] Player is Carrying"] = {
1289748,
},
["Bountiful Coffer Bonus Roll"] = {
1289751,
},
["[DNT] Carry-Check Aura"] = {
1289763,
},
["12.0.7 Showdowns - Naigtal - Skiff - End Looping Route"] = {
1289765,
},
["Portal to Tokka's Landing"] = {
1289768,
},
["Teleport: Altar of Fangs"] = {
1289772,
},
["Teleport: Den of Nalorakk"] = {
1289773,
},
["Teleport: The Blinding Vale"] = {
1289776,
},
["Teleport: Ruby Life Pools"] = {
1289780,
},
["Battle Visage"] = {
1289789,
1293563,
},
["Amani Endeavor [DNT]"] = {
1289790,
},
["Set Keystone Map: Altar of Fangs"] = {
1289791,
},
["Set Keystone Map: Murder Row"] = {
1289792,
},
["Set Keystone Map: Voidscar Arena"] = {
1289793,
},
["Set Keystone Map: Den of Nalorakk"] = {
1289794,
},
["Set Keystone Map: The Blinding Vale"] = {
1289795,
},
["[DND] Firework - Green - Normal or Triburst"] = {
1289803,
},
["[DND] Firework - Pink - Triburst"] = {
1289816,
},
["[DND] Firework - Explosion"] = {
1289818,
},
["[DND] Firework - Anniversary"] = {
1289819,
},
["Kill Swarm - Damage Spell [DNT]"] = {
1289821,
},
["[DND] Firework - Alliance"] = {
1289823,
},
["[DND] Firework - Horde"] = {
1289824,
},
["[DNT] Ghost Shift"] = {
1289825,
},
["Collect Tome of Kings"] = {
1289826,
1302059,
},
["[DNT] Challenge Multiplier Tracker"] = {
1289827,
},
["[DNT] Small Repeatable Reset"] = {
1289834,
},
["[DNT] Add to medium06"] = {
1289850,
},
["Encourage"] = {
1289853,
},
["Hungering Pyre"] = {
1289855,
1294742,
1305399,
1305421,
1306666,
},
["Fury of the Loa"] = {
1289870,
1289874,
},
["[DNT] Balloon"] = {
1289876,
1289877,
},
["[DNT] Rope Beam"] = {
1289878,
},
["[DNT] Balloon Scale"] = {
1289880,
1289881,
1299359,
},
["Secret Escort"] = {
1289883,
1289884,
1289885,
},
["[DNT] Balloon Scale - Periodic"] = {
1289887,
},
["Secret Escort Distance Tracker"] = {
1289893,
},
["[DNT] Toss Hot Wax"] = {
1289905,
1292677,
},
["Cracking"] = {
1289913,
},
["Eternal Nightmare"] = {
1289915,
},
["Restless Amani"] = {
1289919,
1290163,
1290173,
1290180,
1290322,
1295397,
},
["[DNT] Toss Wax Impact"] = {
1289920,
},
["Call of Devotion"] = {
1289923,
1289971,
1291558,
},
["Stench of the Vine Caller"] = {
1289925,
1290166,
},
["[DNT] Demonic Language Comprehension"] = {
1289930,
},
["Icy Resolve"] = {
1289932,
},
["[DNT] Spilled Wax trigger visual"] = {
1289933,
},
["Place Candle"] = {
1289934,
},
["Wax is Sticky"] = {
1289935,
},
["[DNT] Toss Wax Miss Summon"] = {
1289936,
},
["Devoted Pursuit"] = {
1289949,
1289951,
1289981,
},
["[DNT] Wax Cauldron Active"] = {
1289952,
},
["[DNT] Speak to Quartermaster"] = {
1289956,
},
["Crumpled Scroll"] = {
1289960,
},
["Generic: Turn-in Circle, Dark Blue, 3x"] = {
1289961,
},
["Blightscale Clutch"] = {
1289962,
1289970,
1289974,
1290409,
1301799,
1311061,
1315354,
},
["Area Trigger Visual, Dark Red"] = {
1289963,
},
["Area Trigger Visual, Green"] = {
1289965,
},
["12.0.7 Showdowns - Naigtal - Skiff - Exit Skiff (with random delay)"] = {
1289969,
},
["[DNT] Knockback Aura"] = {
1289976,
},
["Fly Through Snakes - Normal [DNT]"] = {
1289977,
},
["Lost Souls"] = {
1289978,
1290272,
1290310,
},
["Soulcatcher"] = {
1289986,
1290071,
1290327,
1290469,
1290627,
1290630,
},
["Velen's Lament"] = {
1290000,
},
["Uncoiling"] = {
1290001,
1290003,
1292315,
1306133,
1307890,
},
["Wax in the Pot!"] = {
1290027,
},
["Necrotic Grasp"] = {
1290032,
},
["Venom Globule"] = {
1290033,
},
["Venomous Torrent"] = {
1290034,
1290179,
1290183,
},
["Venom Infused"] = {
1290037,
},
["[DNT] Recording Start"] = {
1290048,
},
["Discarded Potion"] = {
1290049,
},
["Abused Relic"] = {
1290053,
},
["Scouting Camera"] = {
1290055,
},
["Out of Range warning"] = {
1290062,
},
["Too Close warning"] = {
1290087,
},
["Spirit Freedom"] = {
1290093,
},
["Spirit Freedom Missile"] = {
1290094,
},
["[DNT] Pot Pile Visuals"] = {
1290097,
},
["Back in Optimal Range"] = {
1290098,
},
["Projectile Snake Vomit"] = {
1290108,
},
["Take a Bite"] = {
1290110,
1290111,
},
["12.1 Ula'tek - LS5 - Name Override for Med'jai [DNT]"] = {
1290112,
},
["Now Perform \"Ring Both\""] = {
1290141,
1331085,
},
["Ring Both"] = {
1290142,
},
["Keep Moving"] = {
1290143,
},
["Music-Filled Heart"] = {
1290148,
1290204,
},
["Wait for Thromnil"] = {
1290158,
},
["Start Conversation - Laborer 1"] = {
1290182,
},
["Ula'tek's Dominance"] = {
1290189,
1290193,
},
["Toxin Infusion"] = {
1290198,
},
["Cosmetic - EmoteWave"] = {
1290200,
},
["Light Beacon Event"] = {
1290206,
},
["Grit of the Vine Bloom"] = {
1290208,
1290216,
1290217,
},
["Climax Event"] = {
1290210,
},
["[DNT] Increment Soulcoil Rite"] = {
1290219,
},
["[DNT] Jump-Charge-Pull"] = {
1290220,
},
["Toxic Expulsion"] = {
1290224,
},
["[DNT] Candle Pot - Summon"] = {
1290233,
},
["[DNT] Wax Pot Cleanup"] = {
1290234,
},
["Full Pot!"] = {
1290236,
1290247,
},
["[DNT] Major Event - PushLoot"] = {
1290237,
},
["Wick in the Pot!"] = {
1290238,
},
["Wax too Hot!"] = {
1290239,
},
["[DNT] Wick Pickup Visual"] = {
1290243,
},
["Un-full Pot!"] = {
1290246,
},
["Hot-Wicked Pot!"] = {
1290248,
},
["Cooled Pot!"] = {
1290249,
},
["[DNT] Apply Wick in the Pot"] = {
1290251,
},
["[DNT] Add to Major02"] = {
1290252,
},
["Void Skin"] = {
1290254,
},
["[DNT] Major Event Scheduler"] = {
1290255,
},
["12.1 Ulatek -  WQ Complex 28 - Cataloging - Cosmetic - Poison Beam Channel (RRN)"] = {
1290257,
},
["Searching Kelp"] = {
1290262,
},
["Somethin' Bad Inside"] = {
1290266,
},
["Jingle"] = {
1290269,
1290977,
},
["[DNT] Ping Public"] = {
1290277,
1290278,
1290279,
},
["[DNT] Ping Private"] = {
1290280,
1290281,
1290283,
},
["Collect Purified Tauren Pot"] = {
1290284,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 7TR_Tauren_Pot02.m2"] = {
1290285,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 8HU_KULTIRAS_HONEYPOT01.m2"] = {
1290286,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 8HU_KULTIRAS_HONEYPOT02.m2"] = {
1290287,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 9MW_IronMaiden_Torch01.m2"] = {
1290288,
},
["Collect Watchman's Iron Torch"] = {
1290289,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10MP_MolePeople_Storage_Pottery01.m2"] = {
1290290,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10MP_MolePeople_Storage_Pottery_Desaturated02.m2"] = {
1290291,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10MP_MolePeople_Storage_Pottery_Desaturated03.m2"] = {
1290292,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 11EA_Earthen_Cooking_Country_CookingPot02.m2"] = {
1290293,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 11EA_Earthen_Cooking_Country_CookingPot02_Closed.m2"] = {
1290294,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 11EA_Earthen_Cooking_Country_CookingPot03_Closed.m2"] = {
1290295,
},
["Collect [DNT] [AUTOGEN] 11EA_Earthen_Cooking_Country_HoneyPot01.m2"] = {
1290296,
},
["Collect Purified Earthen Pot"] = {
1290297,
},
["Pot, Not Hot!"] = {
1290305,
},
["[DNT] Add to WorldBoss01"] = {
1290311,
},
["[DNT] Add to WorldBoss02"] = {
1290313,
},
["[DNT] Add to WorldBoss03"] = {
1290314,
},
["[DNT] Hide Child"] = {
1290315,
},
["[DNT] Hide Self"] = {
1290325,
},
["Eternal Venom"] = {
1290336,
1290480,
1292348,
1295670,
1303196,
1310470,
1319318,
},
["[DNT] Tick - Swim Idle"] = {
1290340,
},
["[DNT] Energy to 100 (80s)"] = {
1290341,
},
["Collect Lush Garden Treehouse"] = {
1290352,
},
["Soulcoiled"] = {
1290358,
1290361,
1290368,
1290369,
1292751,
1292760,
1311760,
1311763,
1311788,
1313728,
},
["Searching Bushes"] = {
1290359,
},
["Start Conversation - Fisher 1"] = {
1290362,
1290374,
},
["Start Conversation - Speed up"] = {
1290371,
},
["[DNT] Talking Head: Scenario C2 S2"] = {
1290372,
},
["Give Gift 02"] = {
1290377,
},
["[DNT] Dalaran Skybox Change"] = {
1290384,
},
["[DNT] Skybox change cover"] = {
1290388,
},
["Start Conversation - End Route"] = {
1290389,
},
["[DNT] Area Visuals"] = {
1290391,
1290411,
1290461,
1290465,
},
["Extinguish Coalesced Shadow"] = {
1290397,
},
["Coalesced Shadow Aura"] = {
1290399,
},
["[DNT] Imperator Pertinax - Area Trigger - On Player Enter - Ping"] = {
1290404,
},
["Manaforge Materiel"] = {
1290406,
},
["Exploding Eggs"] = {
1290408,
},
["Charging Aqir"] = {
1290412,
},
["Venomous Air"] = {
1290415,
},
["Anduin and Faerin's Aid"] = {
1290416,
},
["Noble Soiree"] = {
1290417,
},
["Astalor's Curiosity"] = {
1290418,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 6OR_Garrison_Torch01.m2"] = {
1290426,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 7NE_Blackrook_Torch01.m2"] = {
1290427,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 7NE_Blackrook_Torch02.m2"] = {
1290428,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 7NE_Blackrook_Torch03.m2"] = {
1290429,
},
["Egg Proc (DNT)"] = {
1290430,
},
["Collect Loot (DNT)"] = {
1290444,
},
["Overloading Portal"] = {
1290452,
},
["Venomous Birthling"] = {
1290453,
1290456,
1290459,
1290521,
},
["Carefully Recalibrating"] = {
1290457,
},
["[DNT] Ger'Lok Cosmetic Idle"] = {
1290467,
},
["[DNT] Cosmetic Corpse"] = {
1290470,
},
["Untangling Wick-Weave"] = {
1290474,
},
["Eternal Madness"] = {
1290475,
1290486,
1290489,
1290494,
},
["[DNT] Exit Combat Phase"] = {
1290477,
},
["[DNT] Portal - Summon - Voidwalker"] = {
1290488,
},
["[DNT] Countdown Timer"] = {
1290496,
},
["Overhear Conversation"] = {
1290501,
},
["12.0.5 Event - Prop Hunt - Label Bunny - Hide Phase (For Seekers)"] = {
1290503,
},
["12.0.7 - Lorewalking - Loa - Rampage - Cosmetic - Loot Sparkles (5.00)"] = {
1290519,
},
["12.0.5 Event - Prop Hunt - Label Bunny - Hide Phase (For Hiders)"] = {
1290522,
},
["[DNT] Untangle Win"] = {
1290524,
},
["Caustic Drench"] = {
1290525,
1290534,
},
["Fire Buff Area Trigger Visual [DNT]"] = {
1290527,
},
["[DNT]Player Detection Aura"] = {
1290529,
},
["[DNT]Hatch Single"] = {
1290535,
},
["[DNT]Hatch Multiple"] = {
1290540,
},
["[DNT]Player Detection Aura Multiple"] = {
1290541,
},
["Blood Grate Area Trigger"] = {
1290543,
},
["[DNT]Cobra Birth"] = {
1290544,
1290546,
1290547,
},
["[DNT]Cobra Summon"] = {
1290545,
},
["Mutagenic Rain"] = {
1290548,
1290549,
1290551,
1290562,
},
["Reverberating Roar"] = {
1290552,
1290558,
},
["Shield of the Second"] = {
1290553,
1290640,
},
["12.0.5 Event - Prop Hunt - Label Bunny - Seek Phase (For Hiders)"] = {
1290554,
},
["[DNT] Power Source Cosmetic Missile"] = {
1290555,
1290557,
},
["12.0.5 Event - Prop Hunt - Label Bunny - Seek Phase (For Seekers)"] = {
1290556,
},
["Vantus Rune: Tides"] = {
1290561,
1303164,
1303166,
1303170,
1303171,
},
["Client Scene (DNT)"] = {
1290563,
1290731,
},
["Blessing of Flame"] = {
1290566,
},
["Double Bite"] = {
1290570,
1290571,
1299067,
1299068,
},
["Ambergum Residue"] = {
1290572,
},
["Untangling..."] = {
1290580,
},
["Untangled!"] = {
1290581,
},
["[DNT] Kill Credit: Medium Event"] = {
1290584,
},
["[DNT] Kill Credit: Major Event"] = {
1290585,
},
["[DNT] Small Repeatable Abandon All"] = {
1290586,
},
["Volatile Dead"] = {
1290605,
1290632,
1290649,
1290658,
},
["Touch of Rotting Flesh"] = {
1290606,
1290625,
},
["[DNT] Ride Vehicle - SpawnGroup Only"] = {
1290607,
},
["Chittering Madness"] = {
1290611,
},
["Ready to Wash Pups"] = {
1290615,
},
["Minchi's Bone Whistle"] = {
1290626,
},
["Ping Gal'fon and Let'aka [DNT]"] = {
1290631,
},
["Ping Stage 1 Boss Corpse [DNT]"] = {
1290637,
},
["[DNT] Placing Fire"] = {
1290639,
},
["Furious Stomp"] = {
1290643,
},
["Nap Mat"] = {
1290644,
},
["Flash Frozen"] = {
1290646,
},
["Measuring Cloaking Field"] = {
1290653,
},
["Venom Bubbles"] = {
1290655,
1300742,
1300743,
1309887,
1309889,
},
["Label - Seek Phase (with delay)"] = {
1290657,
},
["Summon Critter Creature"] = {
1290660,
},
["Submerge -> Emerge"] = {
1290661,
},
["[DNT] Remove Agility Course Auras"] = {
1290664,
},
["Tethering"] = {
1290665,
},
["Clutchspew"] = {
1290666,
1290672,
1290676,
1290723,
1290960,
},
["[DNT] Fake You Guardian Aura - Horde"] = {
1290670,
},
["Tether Tested"] = {
1290677,
},
["Vengeful Hiss"] = {
1290679,
},
["[DNT] sleep visual"] = {
1290681,
},
["Emerge -> Burst [DNT]"] = {
1290697,
},
["[DNT] East Graveyard"] = {
1290700,
},
["[DNT] Middle Graveyard"] = {
1290701,
},
["[DNT] North Graveyard"] = {
1290702,
},
["MountSpecial -> Brokenheart [DNT]"] = {
1290705,
},
["Y'mera's Invisibility"] = {
1290707,
},
["Blink Nova"] = {
1290711,
1290740,
1290742,
1290743,
1292793,
1292794,
1294334,
1296021,
1296025,
},
["Volatile Power Core"] = {
1290715,
1290718,
1290730,
},
["Spatial Tear"] = {
1290720,
1290755,
1290756,
1290757,
1290979,
1293495,
1293496,
1324571,
},
["Start Quests"] = {
1290739,
},
["Portal to Flashfrost Assault"] = {
1290741,
},
["Stygian Shroud"] = {
1290744,
},
["<DNT> Play Intro"] = {
1290745,
},
["Arator Combat (DNT)"] = {
1290746,
},
["Megaton Blast"] = {
1290751,
1290775,
1290777,
},
["Halduron Combat (DNT)"] = {
1290752,
1290772,
},
["Learning Beam!"] = {
1290759,
},
["[DNT] Candlepot Despawn Ping"] = {
1290763,
},
["Where is Candlepot?"] = {
1290764,
},
["Portal to Mount Mugamba"] = {
1290765,
},
["Severed Invisibility Tether"] = {
1290768,
},
["Portal to Vol'dun"] = {
1290769,
},
["Taking Wax Pot"] = {
1290773,
},
["[DNT] Complete Conversation"] = {
1290776,
},
["[DNT] Void Creature Portal Pointer"] = {
1290781,
1290790,
},
["[DNT] Pot aura cleanup"] = {
1290784,
},
["Kitten Grab"] = {
1290795,
},
["Make Candles!"] = {
1290796,
},
["[DNT] candle making zone trigger visual"] = {
1290799,
},
["Arcane Deflection"] = {
1290802,
1290806,
1290808,
},
["Doom Ribbon"] = {
1290804,
1290931,
1291063,
},
["Leona's Spectral Attunement"] = {
1290807,
},
["Coiling Ichor"] = {
1290809,
1290811,
1290814,
1290878,
1292445,
1292619,
},
["[DNT] Controller"] = {
1290813,
1291243,
1292030,
1306492,
1332652,
1332654,
},
["Brood Awakening"] = {
1290815,
},
["[DNT] Void Creature Portal Grow"] = {
1290816,
},
["[DNT] Void Creature Portal Opening"] = {
1290821,
},
["[DNT]End of Dungeon Run Ping for BI"] = {
1290857,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Interact"] = {
1290869,
},
["Catch-a-Ride"] = {
1290873,
},
["Preparing for Flight"] = {
1290874,
},
["[DNT] Spirit Eagle - Maintain"] = {
1290876,
},
["[DNT] Spirit Eagle - Summon"] = {
1290877,
},
["Umbral Spectral Attunement"] = {
1290886,
1290971,
},
["Inescapable Fate"] = {
1290890,
},
["Chilling Cold"] = {
1290892,
1290894,
},
["Piercing Frost"] = {
1290934,
1295954,
1297952,
1310662,
},
["Siphoid Ripple"] = {
1290935,
1290949,
},
["Dance While Everyone Watches"] = {
1290939,
1309902,
1309904,
},
["Ensemble: Varian's Azure Dragon Attire"] = {
1290952,
},
["Umbral Champion's Illustrious Banner"] = {
1290957,
},
["Chronal Dynamo"] = {
1291522,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Hub to Center [DNT]"] = {
1290958,
},
["Inky Expulsion"] = {
1290962,
1291021,
1291022,
},
["Cosmetic - Arcane Teleport Out"] = {
1290970,
},
["Angered Ritualist - Name Override [DNT]"] = {
1290974,
},
["Angered Cryptguard - Name Override [DNT]"] = {
1290976,
},
["Desperate Cry"] = {
1290984,
},
["Writhing Gestation"] = {
1290990,
1295201,
1295228,
1302950,
1313756,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Dragon01.m2"] = {
1290992,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_BoarRug01.m2"] = {
1290993,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Doe01.m2"] = {
1290994,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Doe02.m2"] = {
1290995,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Dragon02.m2"] = {
1290996,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Elekk02.m2"] = {
1290997,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Lion02.m2"] = {
1290998,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_ShovelTusk02.m2"] = {
1290999,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Tigger02.m2"] = {
1291000,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Elk02.m2"] = {
1291001,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMountFrame01.m2"] = {
1291002,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMountFrame02.m2"] = {
1291003,
},
["[DNT] [AUTOGEN] Collect [DNT] [AUTOGEN] 10XP_Generic_Decor_HeadMounted_Tiger01.m2"] = {
1291004,
},
["Collect Auspicious Verdant Basin"] = {
1291006,
},
["Collect Auspicious Stone Lion"] = {
1291007,
},
["Collect Orchestrion of Echoing Atonement"] = {
1291008,
},
["Collect Throne of Subjugated Souls"] = {
1291009,
},
["Collect Seaside Firefly Jar"] = {
1291010,
},
["Collect Square Woolen Rug"] = {
1291011,
},
["Collect Ula'tek Ritual Stone"] = {
1291012,
},
["Collect Venomous Pyre"] = {
1291013,
},
["Collect Venombound Ropes"] = {
1291014,
},
["Decimus's Projection"] = {
1291025,
},
["Manifest Ren'dorei Scroll"] = {
1291032,
},
["Rope Lynx Harness"] = {
1291046,
},
["Exit Shapeshift"] = {
1291062,
},
["[DNT] Player Controlling Vehicle"] = {
1291066,
1311992,
},
["[DNT] Player Controlling Lynx"] = {
1291070,
},
["[DNT] Domanaar Boss - Escape"] = {
1291073,
},
["[DNT] Player Inside WMO"] = {
1291074,
},
["Place Relic on Altar"] = {
1291079,
},
["Holding Relic: Flaming Glaive"] = {
1291090,
},
["[DNT] Cosmetic Cosmic Missile - Complete Scenario"] = {
1291091,
},
["12.0.5 Event - Prop Hunt - Tagged Hider onSpawn"] = {
1291092,
},
["Inspect Relic"] = {
1291094,
},
["Drop Relic"] = {
1291095,
},
["[DNT] Buffer"] = {
1291108,
},
["Phase Transition Stage 01 -> Intermission 01"] = {
1291111,
},
["Collect Small Lumber Pile"] = {
1291114,
},
["Collect Empty Wooden Toolbox"] = {
1291115,
},
["Collect Suramar Arcfruit Bowl"] = {
1291116,
},
["Collect Small Decorative Dornogal Opal"] = {
1291117,
},
["Collect Decorative Dornogal Opal"] = {
1291118,
},
["Collect Large Decorative Dornogal Opal"] = {
1291119,
},
["Fixup [DNT]"] = {
1291122,
},
["Storm Rings"] = {
1291132,
1291133,
1291134,
1292898,
1319391,
1319392,
1319393,
},
["Research Trove"] = {
1291155,
},
["Profane Ritual"] = {
1291157,
1291267,
1291491,
1291492,
},
["Batten the Hatches!"] = {
1291158,
},
["Soup Toss!"] = {
1291159,
1291443,
},
["Fire in the Hole!"] = {
1291160,
1291161,
1291348,
},
["12.1 Ula'tek - Temple Traversal - Eagle Cosmetic Signal Summon - 1. Maintain [DNT]"] = {
1291162,
},
["12.1 Ula'tek - Temple Traversal - Eagle Cosmetic Signal Summon - 2. Summon [DNT]"] = {
1291164,
},
["Ping Invis Eagles"] = {
1291165,
},
["12.1 Ula'tek - Temple Traversal - Flightmaster Phase for Eagles [DNT]"] = {
1291166,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Hub to East Entrance [DNT]"] = {
1291171,
},
["Soulcatcher - Expel"] = {
1291174,
1291178,
},
["Abyssal Reinforcements"] = {
1291221,
},
["Phase Transition Intermission 01 -> Stage 02"] = {
1291254,
},
["Phase Transition Stage 02 -> Intermission 02"] = {
1291255,
},
["Phase Transition Intermission 02 -> Stage 03"] = {
1291256,
},
["Intermission Submerge"] = {
1291260,
},
["Placing Dark Particle Anchor"] = {
1291263,
1291428,
},
["Pick Up Relic"] = {
1291265,
1291430,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Center to East Entrance [DNT]"] = {
1291270,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Center to Hub [DNT]"] = {
1291271,
},
["Holding Relic: Daggers"] = {
1291272,
},
["Sand Seeker"] = {
1291276,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - East Entrance to Hub [DNT]"] = {
1291279,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - East Entrance to Center [DNT]"] = {
1291288,
},
["Holding Relic: Great Axe"] = {
1291307,
},
["Holding Relic: Spear"] = {
1291314,
},
["Spring Panda"] = {
1291315,
},
["[DNT] Hour of Need"] = {
1291332,
},
["Open the Rift"] = {
1291333,
1291424,
},
["Through the Rift"] = {
1291336,
1291337,
1291401,
1291402,
1292912,
1297837,
1297841,
1303679,
},
["Lightveil Cloak"] = {
1291349,
1297319,
1298067,
1300495,
1302114,
1303910,
},
["Sunflicker Driftmoth"] = {
1291367,
},
["[DNT] Successful Hit On Pylon"] = {
1291370,
},
["[DNT] Moth Torch Summon"] = {
1291374,
},
["Grant Kill Credit: Candle Workshop [DNT]"] = {
1291376,
},
["[DNT] Summon Venom Pickup Multi"] = {
1291381,
},
["Cataclysmic Invocation"] = {
1291390,
},
["[DNT]Label Group 1"] = {
1291391,
},
["[DNT]Label Group 2"] = {
1291392,
},
["[DNT]Label Group 3"] = {
1291393,
},
["Venomous Emergence"] = {
1291397,
1291404,
1307764,
1308122,
1308123,
},
["Serrated Charge"] = {
1291399,
1291400,
},
["[DNT] Port to Acropolis"] = {
1291407,
1291408,
},
["[DNT] Port to Val"] = {
1291409,
1291410,
},
["Pick up Glaive"] = {
1291426,
},
["[DNT] Blood Barrier"] = {
1291439,
},
["[DNT] Blood Elf Orphan Time Paradox"] = {
1291447,
1293506,
1293509,
},
["[DNT] Blood Elf Orphan Time Paradox 2"] = {
1291450,
},
["Pick up Axe"] = {
1291451,
},
["Pick up Spear"] = {
1291452,
},
["Pick up Daggers"] = {
1291453,
},
["Acid Downpour"] = {
1291454,
1291462,
1291469,
1291470,
1291476,
1292766,
1300504,
1300505,
1300506,
1300507,
1300511,
1300513,
},
["Mighty Inferno"] = {
1291457,
},
["Virulent Fumes"] = {
1291461,
1291467,
},
["Sunder Slam"] = {
1291468,
},
["[DNT] Find Walkable Pup"] = {
1291486,
},
["Clone Pup Appearance"] = {
1291487,
},
["[DNT] Agility Course End - Cover"] = {
1291490,
},
["[DNT]Dead Players Check"] = {
1291493,
},
["Abyssal Stomp"] = {
1291508,
},
["Vile Spores"] = {
1291510,
1291512,
1291513,
1291607,
1291612,
},
["Soul Globe"] = {
1291520,
},
["[DNT] Cancel Walkable Pup Only"] = {
1291528,
},
["Slime Encounter 2 Aura for Shadow Adds"] = {
1291529,
},
["Sanguineous Fortitude"] = {
1291530,
},
["Slime Encounter 3 Aura for Fire Adds"] = {
1291531,
},
["New Soul Scent"] = {
1291532,
1291533,
1291541,
1291550,
1297363,
},
["Collect Spring Blossom Treehouse"] = {
1291534,
},
["Collect Housing Fixture: Spring Blossom Treehouse Base"] = {
1291535,
},
["Collect Housing Fixture: Spring Blossom Treehouse Door"] = {
1291536,
},
["Collect Housing Fixture: Spring Blossom Treehouse Roof"] = {
1291537,
},
["Apex Roar"] = {
1291543,
},
["Collect Full_Layout_Human_Prefab_M01 room"] = {
1291546,
},
["Noxious Bile"] = {
1291555,
1294984,
1295043,
1298880,
1298882,
1298884,
1311673,
},
["Volatile Plumage"] = {
1291559,
1291603,
1291604,
1291605,
1291610,
},
["Corrosive Soul"] = {
1291561,
1301467,
1302170,
1302172,
1302174,
1302175,
1302176,
1302177,
1302178,
1302180,
1302181,
1302182,
1302183,
1302184,
1302212,
1302213,
1302258,
1302259,
1304717,
1304871,
1304882,
1304887,
},
["Swarmer Holding Egg [DNT]"] = {
1291577,
},
["Teleport to Magisters' Terrace"] = {
1291578,
1312047,
},
["Ophidian Maw"] = {
1291580,
1291657,
1303472,
},
["[DNT] Summon BBEG"] = {
1291582,
},
["Corrosive Alteration"] = {
1291585,
},
["[DNT] TEST May delete later"] = {
1291592,
},
["Corpse Extender [DNT]"] = {
1291606,
1292033,
},
["Snake Explosion"] = {
1291608,
},
["Kill Big Egg - Damage Spell [DNT]"] = {
1291609,
},
["Vile Spore"] = {
1291613,
},
["You're the Last Hider!"] = {
1291616,
},
["Swirling Spirit"] = {
1291619,
1291620,
1291621,
1300239,
1300468,
1309288,
1309541,
},
["Carrying Reliquary"] = {
1291623,
1292285,
1292286,
},
["Temporal Barrier"] = {
1291636,
},
["[DNT] Resummon Walkable Pup"] = {
1291639,
},
["Clone Pup Vehicle Appearance"] = {
1291643,
},
["[DNT] Clone Pup Vehicle - Cover"] = {
1291645,
},
["Drop the Pot!"] = {
1291653,
},
["[UNUSE]Storm Catalyst"] = {
1291654,
},
["Set Speed 2.5"] = {
1291655,
},
["Set Speed 10"] = {
1291656,
},
["Green Circle"] = {
1291658,
},
["[DNT] Succeeded in Finding Forever Family"] = {
1291659,
},
["[DNT] Remove Succeeded in Finding Forever Family"] = {
1291660,
},
["[DNT] Cancel Fake Walking Aura"] = {
1291664,
},
["Sha-Warped Hippogryph Hatchling"] = {
1291667,
},
["Area Trigger: Turn In (Circle) [DNT]"] = {
1291669,
},
["[DNT] Hide Adopted Pup"] = {
1291670,
},
["[DNT] Pot Pile Highlight"] = {
1291671,
},
["[DNT] Down with the Catch!"] = {
1291673,
1291680,
},
["Stagger and Stun"] = {
1291674,
},
["[DNT] Soul Channel"] = {
1291679,
1291681,
},
["Odious Alloy"] = {
1291682,
},
["Hunter's Ritual Stone"] = {
1291683,
1295897,
1297382,
},
["[DNT] Blood Elf Orphan Time Paradox 3"] = {
1291684,
},
["Coiled Snake-Eye"] = {
1291687,
1297384,
1297385,
},
["Polished Ammolite"] = {
1291690,
1296982,
1301037,
1301039,
},
["Adorned Fang"] = {
1291691,
1296870,
1296881,
},
["Rally of the Coil"] = {
1291693,
},
["Enchant Weapon - Rite of the Hash'ey"] = {
1291694,
},
["Free the Candle!"] = {
1291695,
},
["Broodlord's Call"] = {
1291699,
1291703,
1291707,
1291708,
},
["Vicious Echoes"] = {
1291700,
1310762,
1310764,
},
["Corrosive Eye"] = {
1291701,
},
["Corrosive Scale"] = {
1291702,
},
["Corrosive Wing"] = {
1291705,
1291863,
},
["[DNT] Arcantina Portal Visuals"] = {
1291713,
},
["Venom-Tipped Lance"] = {
1291716,
1291721,
},
["Icarian Assault"] = {
1291722,
1291765,
1291766,
1291774,
},
["Viperine Grasp"] = {
1291723,
1291869,
1291878,
1291899,
1303471,
},
["Mephitic Cloud"] = {
1291724,
1292064,
1302009,
1302014,
1302015,
1303470,
},
["Gorgoneion Gaze"] = {
1291725,
1292117,
1302040,
1302873,
1303469,
1303487,
1303502,
},
["Bite of Zul'jan"] = {
1291726,
},
["Feed Lynxfish"] = {
1291731,
},
["[DNT] Reset Key to Arcantina Cooldown"] = {
1291732,
},
["Corrupted Rush"] = {
1291733,
},
["Fire Powerup - Despawn [DNT]"] = {
1291740,
},
["[DNT] Umbral Shell - Summons"] = {
1291757,
1291760,
},
["[DNT] Step Tracker"] = {
1291761,
},
["[DNT]Sunwing Death Marker"] = {
1291768,
},
["Radiation Shield"] = {
1291772,
1291773,
1294857,
},
["Venom Deluge"] = {
1291779,
1291780,
1292032,
},
["Minchi"] = {
1291781,
},
["Collect Void Elf Floating Desk"] = {
1291783,
},
["Return to Location (DNT)"] = {
1291798,
},
["Collect Runic Parchment"] = {
1291799,
},
["Collect Void Inkwell"] = {
1291804,
},
["Judgment, NPC (DNT)"] = {
1291810,
},
["Farstrider Shot (DNT)"] = {
1291811,
},
["[DNT] PSU Dummy Phase"] = {
1291812,
},
["Induction Field"] = {
1291815,
},
["[DNT] Wick Winder channel"] = {
1291819,
},
["[DNT] Orweyna Leaves"] = {
1291820,
},
["[DNT] Wick Winder apply stack"] = {
1291821,
},
["Push Trigger (DNT)"] = {
1291823,
},
["Corrosive Fang"] = {
1291832,
},
["Ping Minchi [DNT]"] = {
1291835,
},
["Corrosive Gaze"] = {
1291861,
},
["Corrosive Scales"] = {
1291862,
},
["Festering Infliction"] = {
1291865,
1292524,
},
["Tainted Tempest"] = {
1291867,
1291868,
},
["Collect Voidflame Candle"] = {
1291871,
},
["[DNT] Create Gear"] = {
1291874,
},
["Collect Void Elf Scribe's Desk"] = {
1291875,
},
["Soulcoiler Ritual Vessel"] = {
1291885,
1291894,
1307599,
},
["Spore Detonation"] = {
1291886,
1292539,
},
["[DNT] Unlock Challenges"] = {
1291897,
},
["[DNT] Being Sacrificed"] = {
1291910,
1291912,
},
["Sticky Strands"] = {
1291911,
1292002,
1292004,
},
["Fetid Burst"] = {
1291913,
},
["Hurl Sludge"] = {
1291914,
},
["Mighty Thud"] = {
1291922,
1291923,
1293460,
1296092,
1296094,
1296095,
1296133,
1296135,
1296138,
1300237,
1311871,
},
["Noxious Beam"] = {
1291924,
},
["Contaminated Earth"] = {
1291925,
1291926,
1291927,
},
["Steady Strikes"] = {
1291929,
1291930,
},
["Contact Infection"] = {
1291931,
},
["[DNT] Workshop Ready Aura"] = {
1291936,
},
["Stuck in the Pot!"] = {
1291937,
},
["Candle Complete!"] = {
1291947,
},
["[DNT] Crafted Candle visual"] = {
1291948,
},
["[DNT] Candle Pull Success ping"] = {
1291956,
},
["Communicating"] = {
1291985,
1292496,
1292759,
},
["Sticky Strand"] = {
1291986,
1291995,
1292000,
},
["[DNT] Agility Course - End"] = {
1291988,
},
["[DNT] Swing Test"] = {
1291989,
1291992,
1291996,
},
["Cosmetic - Chef Hat - Amani [DNT]"] = {
1291994,
},
["Beckoning Death"] = {
1291998,
1292001,
1292006,
},
["Oozing Poison"] = {
1292007,
1292010,
},
["[DNT] Cancel the Cancel Aura"] = {
1292014,
},
["Vile Bolts"] = {
1292018,
1292020,
1292023,
},
["[DNT] Reward Treats - 5"] = {
1292026,
},
["[DNT] Reward Treats - 10"] = {
1292027,
},
["Pickup Detector"] = {
1292037,
},
["Inventory"] = {
1292038,
1292632,
},
["Help Up"] = {
1292043,
},
["Placing Telemetry Beacon"] = {
1292045,
},
["[DNT] Placing Beacon"] = {
1292046,
1298140,
1298141,
1298142,
1298245,
1298246,
1298247,
},
["Tethered Barrier"] = {
1292051,
1296065,
},
["Corrosive Momentum"] = {
1292053,
},
["Corrosive Heart"] = {
1292056,
},
["Heroic Might"] = {
1292058,
},
["Inventory Removal"] = {
1292061,
},
["Keeper's Seething Core"] = {
1292065,
},
["Venom Lure"] = {
1292067,
},
["12.0.7 Showdowns - Naigtal - WQ - Simple - 001 - bouncy mushrooms 1"] = {
1292075,
},
["Vial of Intrepid Lemonade"] = {
1292077,
},
["12.0.7 Showdowns - Naigtal - WQ - Simple - 001 - bouncy mushrooms 2"] = {
1292078,
},
["Collect Kobold Candle Collection"] = {
1292079,
},
["Collect Large Exodar Crystal"] = {
1292080,
},
["Collect Stormstout Brewery Lantern"] = {
1292081,
},
["[DNT] Patrol Task Beacon"] = {
1292084,
},
["Restless Remains"] = {
1292085,
},
["[DNT] cancel donation channel"] = {
1292090,
},
["Water Elementals"] = {
1292093,
1292094,
1292095,
1292096,
},
["Rope [DNT]"] = {
1292097,
},
["Blackwater X-TREME Firework Rocket"] = {
1292102,
},
["[DNT] Shrine Cosmetic"] = {
1292103,
},
["Mushroom Toss"] = {
1292104,
1292105,
1292147,
1300378,
},
["Omnium Anamnesis"] = {
1292108,
},
["[DNT] Medium Event Scheduler - All Events"] = {
1292109,
},
["[DNT] Ice Elemental Channel"] = {
1292110,
},
["[DNT] Fade Effect"] = {
1292111,
},
["Corrosive Presence"] = {
1292112,
1292144,
},
["Omnium Spark"] = {
1292113,
},
["Corrosive Tail"] = {
1292114,
},
["Storm of Torment"] = {
1292127,
1292128,
1292129,
1292130,
1292140,
1292141,
1292146,
1292178,
1292424,
1292659,
1292663,
1293125,
1293126,
},
["Corrosive Hekte"] = {
1292153,
},
["Lithic Plumage"] = {
1292159,
1292166,
1303467,
},
["Poison Cloud Obstacle - Area Trigger Visual [DNT]"] = {
1292161,
},
["Devoted Return"] = {
1292162,
},
["Grant Kill Credit: Commission Sculpture [DNT]"] = {
1292187,
},
["Caustic Waves"] = {
1292188,
1292196,
1292209,
1292211,
1292235,
1292403,
1298570,
1298616,
1298685,
1298687,
1303622,
1308459,
1308460,
1308973,
1309070,
1309074,
1310098,
1311801,
1311802,
1311807,
1313945,
1319282,
},
["Tortollan Scrolls"] = {
1292189,
},
["12.0 Max Campaign - Ch 1 - Lightblood - Cosmetic Phase Add"] = {
1292192,
},
["Raging Power"] = {
1292199,
},
["Haunting Strikes"] = {
1292202,
1298972,
},
["Petulance"] = {
1292203,
1298974,
},
["Heavy Wounds"] = {
1292205,
1298984,
},
["Belching Miasma"] = {
1292207,
},
["12.0.7 Showdowns - Naigtal - Transport Skiff - Portal Route"] = {
1292210,
},
["FX TEST - Wrath of the Shackled - DNT"] = {
1292212,
1292215,
},
["12.0.7 Showdowns - Naigtal - Transport Skiff - Portal Route - Start"] = {
1292216,
},
["Chill Touched"] = {
1292217,
1293536,
1293538,
},
["Totem of Awakening"] = {
1292218,
1295150,
},
["Mycelium Network"] = {
1292221,
},
["Void Shields"] = {
1292224,
1293851,
},
["Gravity Shackles"] = {
1292225,
1293565,
1293567,
1293843,
},
["Arcane Sacrifice"] = {
1292227,
1295987,
},
["Corrosive Pustule"] = {
1292230,
},
["Voidmaw"] = {
1292231,
1293947,
1294004,
},
["Cosmic Tethers"] = {
1292232,
1294036,
1294037,
1294039,
1294040,
1294041,
},
["Mushroomancy"] = {
1292238,
},
["Phase Stepping"] = {
1292239,
1296892,
1296893,
1296902,
1296905,
},
["Ouroboric Cycle"] = {
1292247,
1292249,
1303468,
},
["Collect Condensed Anima Orb"] = {
1292255,
},
["[DNT] Relic Interact Blocker"] = {
1292259,
},
["Picking up the Axe of Shadra'kor"] = {
1292269,
},
["Steam Vents"] = {
1292271,
},
["Cosmic Horror"] = {
1292272,
1294610,
1294611,
1294643,
},
["Spiraling Quasar"] = {
1292273,
1294681,
1294750,
1294751,
},
["Thorny Vine"] = {
1292274,
1297708,
1297710,
1297711,
1297720,
},
["Springcap Patch"] = {
1292275,
1297754,
1297755,
1297756,
1297757,
1297800,
},
["Posion Lift"] = {
1292276,
1292544,
},
["Essence Balance"] = {
1292277,
1297829,
1297831,
},
["Fire Aura - Boss Emote [DNT]"] = {
1292283,
},
["Floating Capsule"] = {
1292288,
},
["Remnant Bubble"] = {
1292290,
},
["Gebbo's Bottomless Bag"] = {
1292291,
},
["[DNT] Reacting"] = {
1292294,
},
["Seriously Sharp Seashell"] = {
1292299,
1308341,
},
["Brittle Torga Totem"] = {
1292300,
},
["Acquiring Mind Control Lasso"] = {
1292301,
},
["[DNT] Summon Reliquary"] = {
1292302,
1292335,
1292336,
},
["[DNT] Pot knock up"] = {
1292306,
},
["Echo of Jawae"] = {
1292313,
},
["Unbound Flame"] = {
1292321,
1292322,
1292323,
1292325,
},
["Picking up the Staff of the Eagle's Vigil"] = {
1292337,
},
["[DNT] Wake Up"] = {
1292341,
},
["Green Rocket Mount [PH]"] = {
1292342,
},
["Bilgewater X-TREME Firework Rocket"] = {
1292344,
},
["Pink Rocket Mount [PH]"] = {
1292345,
},
["Picking up the Brazier of Untended Flame"] = {
1292347,
},
["Picking up the Crown of Seven Claims"] = {
1292351,
},
["Devourer Mind Control - Lasso"] = {
1292354,
1292355,
},
["Sunflare Driftmoth"] = {
1292356,
},
["Picking up Wayfinding Bones"] = {
1292359,
},
["[DNT] Force Cast Tap List"] = {
1292362,
},
["Picking up the Blade of Zan'jali's Reflection"] = {
1292364,
},
["Gnok Gnok, Who's There?"] = {
1292366,
},
["[DNT] Time of Day - Sunset"] = {
1292370,
},
["[DNT] Time of Day - Sunrise"] = {
1292371,
},
["[DNT] Time of Day - Noon"] = {
1292372,
},
["[DNT] Time of Day - Revert"] = {
1292373,
},
["Evil Eyes"] = {
1292388,
1292752,
1292758,
1292761,
1292764,
1294682,
},
["[DNT] 12.1 Delves - Season 2 - Renown - 01 - Reward Rank 1 - Decor"] = {
1292393,
},
["Controlling a Devourer"] = {
1292408,
},
["Toxic Froth"] = {
1292427,
1292454,
1292457,
},
["Rush of Death"] = {
1292428,
1292429,
1292430,
1292431,
1292469,
1292529,
1292549,
1292550,
},
["Primordial Stomp"] = {
1292435,
1292437,
},
["[DNT] Boss Kill"] = {
1292438,
},
["Fling Fish"] = {
1292439,
1292440,
1292470,
1292791,
1292792,
1295817,
1295819,
1295821,
},
["Devour Remains"] = {
1292442,
1292479,
1292483,
},
["[DNT] Relic At Altar"] = {
1292444,
},
["[DNT] Ping Bunny"] = {
1292455,
},
["DNT"] = {
1292471,
1294759,
1294779,
},
["Ensemble: Slinger's Munitions"] = {
1292477,
},
["12.0.7 Showdowns - Naigtal - WQ - Simple - 002 - Ethereal Gun"] = {
1292478,
},
["Gossamer Rain"] = {
1292480,
1292481,
1292484,
1292485,
},
["Fire Gun"] = {
1292487,
},
["Fire Impact"] = {
1292488,
},
["Disgusting Fish"] = {
1292490,
1296535,
1296872,
},
["[DNT] Erupt"] = {
1292492,
},
["Fish Detector"] = {
1292494,
1295448,
},
["Ancient Spear"] = {
1292500,
1292501,
1292502,
1292504,
1292530,
},
["Congealed Gore"] = {
1292505,
1292552,
1306922,
1306925,
},
["Vengeful Roar"] = {
1292507,
},
["Void Helix"] = {
1292509,
1292510,
1292511,
1292512,
},
["[DNT] Corpse Explosion - Countdown"] = {
1292513,
},
["Chaotic Sparkling Aura"] = {
1292516,
},
["[DNT] Vehicle Entrance"] = {
1292520,
},
["[DNT] Create Acid Pool"] = {
1292527,
},
["Withering Dash"] = {
1292534,
1292537,
},
["Investigate Hex Pile"] = {
1292538,
},
["[DNT] Hex Pile Knock Over"] = {
1292542,
},
["Ghostly Ritual Circle Area Trigger Visual [DNT]"] = {
1292551,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Crashing Damage"] = {
1292555,
},
["Mind Altering Miasma"] = {
1292557,
},
["[DNT] Player Inside WMO - Corpse Catcher"] = {
1292559,
1292561,
},
["Naigtal Spores"] = {
1292563,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Heavy Damage"] = {
1292565,
},
["Sandburst Arrow"] = {
1292582,
1292585,
1292623,
},
["Breaking Mind Control"] = {
1292584,
},
["[DNT] Template - Studying"] = {
1292586,
},
["[DNT] Hex Pile Knocked Over"] = {
1292589,
},
["Cosmetic Invisible"] = {
1292595,
1293855,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Damage"] = {
1292599,
},
["Object Vehicle - Despawn on Exit [DNT]"] = {
1292600,
},
["12.0.7 Showdowns - Naigtal - Skiff Routes - Bombing Run Crash"] = {
1292620,
},
["12.0.7 Showdowns - Naigtal - Skiff Routes - Bombing Run Splash"] = {
1292624,
},
["Load Inventory"] = {
1292631,
},
["[DNT] Active Participant Check"] = {
1292640,
},
["[DNT] Is Active Participant"] = {
1292641,
},
["Acid for Blood"] = {
1292642,
},
["Sacrificial Bond"] = {
1292643,
},
["Med'jai's Protection"] = {
1292645,
1292664,
},
["[DNT] Safe Zone"] = {
1292646,
1293535,
1309832,
},
["Never mind."] = {
1292658,
},
["[DNT] Ping Shrine"] = {
1292660,
},
["Yank Really Hard"] = {
1292661,
},
["Teleported!"] = {
1292662,
},
["Necrotic Sweep"] = {
1292665,
1292666,
},
["[DNT] Heal Nearest Enemy - 2"] = {
1292667,
},
["Spirit of Tok'jara"] = {
1292668,
},
["[DNT] Is Active Participant - Cancel Aura"] = {
1292671,
},
["[DNT] Heal Ally"] = {
1292672,
},
["[DNT] Heal Nearest Enemy - 1"] = {
1292673,
},
["[DNT] PushLoot + Cancel Participation Aura"] = {
1292676,
1299108,
},
["Imminent Teleport"] = {
1292680,
},
["[DNT] Fear on Death"] = {
1292681,
},
["Frightful End"] = {
1292682,
},
["Rage Baiter"] = {
1292689,
},
["Shaja Gives Vial [DNT]"] = {
1292693,
},
["Enchanted Mayhem"] = {
1292697,
},
["Arcane Propulsion"] = {
1292703,
},
["Profession Heartbeat"] = {
1292704,
},
["Enchanted Flame"] = {
1292740,
},
["Generic Blue - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1292741,
},
["Restless Soul"] = {
1292744,
},
["Frost Sweep"] = {
1292747,
},
["Splattering Toxin"] = {
1292755,
1292757,
1292767,
1292770,
1292772,
},
["Toxin Pool"] = {
1292774,
},
["Corrupting Influence"] = {
1292776,
},
["Epu Transform"] = {
1292784,
},
["Nema Transform"] = {
1292785,
},
["Transform Gebbo"] = {
1292786,
},
["Epu Defeated"] = {
1292787,
},
["Gebbo Defeated"] = {
1292789,
},
["Nema Defeated"] = {
1292790,
},
["Icebound Flame"] = {
1292795,
},
["Creepy Flames"] = {
1292796,
},
["[DNT] 12.0.7 Event - Prop Hunt - Tutorial - Seeker"] = {
1292801,
},
["[DNT] Destroy Crab Tomalley"] = {
1292802,
},
["Shaja's Blessing"] = {
1292803,
1302381,
},
["[DNT] Sky is Falling - 2"] = {
1292808,
},
["Fallen Sky"] = {
1292809,
},
["Burrowing Iceburst"] = {
1292816,
1292818,
1292826,
},
["[DNT] Sky is Falling - 1"] = {
1292819,
},
["[DNT] Sky is Falling - Aura"] = {
1292821,
},
["Anti-Venom Shell"] = {
1292822,
1292846,
},
["Suspended"] = {
1292824,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff"] = {
1292825,
},
["[DNT] Obliteration Spheres - Damage Aura"] = {
1292827,
},
["Obliteration Sphere"] = {
1292829,
},
["[DNT] Rift Vortex - Effect Aura"] = {
1292830,
},
["Rift Vortex"] = {
1292831,
},
["[DNT] Obliteration Spheres - 2"] = {
1292837,
},
["[DNT] Obliteration Spheres - 1"] = {
1292839,
},
["[DNT] Obliteration Spheres - Aura"] = {
1292840,
},
["Weighted Bolas"] = {
1292841,
1293095,
1293417,
1293419,
},
["Frosty Toxin"] = {
1292842,
1292843,
1292844,
},
["Placing Focusing Anchor"] = {
1292845,
},
["Serrated Snaptrap"] = {
1292848,
1292901,
1292903,
1293374,
1293406,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Enable ExtraAbilities"] = {
1292849,
},
["[DNT] Command Snakeoids"] = {
1292850,
},
["Summon Spiritwing"] = {
1292852,
},
["Crystal Fangs"] = {
1292853,
1292870,
},
["[DNT] Anchor Credit"] = {
1292854,
1292855,
1292856,
1293034,
},
["[DNT] Rift Vortex - 1"] = {
1292859,
},
["Connecting Focusing Anchor"] = {
1292860,
},
["[DNT] Rift Vortex - 2"] = {
1292861,
},
["[DNT] Rift Vortex - Aura"] = {
1292862,
},
["Spiritfall"] = {
1292863,
1305692,
},
["Ecto-slowed"] = {
1292867,
},
["Volatile Spirit"] = {
1292869,
},
["Anchored Connection"] = {
1292872,
1292877,
1292878,
1293037,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Camera Scene - Waiting to Launch"] = {
1292873,
},
["Sogged Down"] = {
1292875,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Countdown - Nearby"] = {
1292876,
},
["12.0.7 Showdowns - Naigtal - Skiff - On Bombing Run"] = {
1292882,
},
["[DNT] Range Increase"] = {
1292884,
},
["12.0.7 Showdowns - Naigtal - Skiff - Show Health DISABLED"] = {
1292886,
},
["Anchored Doorway"] = {
1292888,
},
["Blistering Bore"] = {
1292889,
1292890,
1293004,
},
["Control Venom"] = {
1292892,
},
["Soul Traps"] = {
1292905,
1293042,
1293104,
},
["Swarming Krolusks"] = {
1292990,
},
["Swarming Sands"] = {
1292992,
1292993,
},
["Negotiable Contract"] = {
1292996,
},
["[DNT] Jump Back 4 yd"] = {
1293009,
},
["[DNT] Summon Decoy"] = {
1293016,
},
["Void Reveal"] = {
1293017,
},
["Ula'tek's Sssacrificial Rain"] = {
1293018,
1293322,
},
["Devourer Under Control"] = {
1293019,
},
["Corpse Trap"] = {
1293025,
},
["Corpse Trap - Visual"] = {
1293026,
},
["Hexaported"] = {
1293029,
},
["[DNT] Decoy You"] = {
1293032,
},
["Deluge of Torment"] = {
1293043,
1293191,
},
["[DNT] Corpse Trap - 1"] = {
1293047,
1293081,
},
["Serpentstorm"] = {
1293048,
1296887,
1296895,
1296897,
1296899,
},
["Spirit of Rebellion"] = {
1293052,
1293053,
1293055,
},
["Quickening Bomb"] = {
1293054,
1293056,
1293060,
1293094,
1293099,
1293116,
},
["Redeemed Soul"] = {
1293058,
},
["[DNT] Port to Transit Platform"] = {
1293061,
1293062,
1293089,
1293090,
},
["[DNT Dripping Water"] = {
1293064,
},
["[DNT] Waiting for Pick-Up"] = {
1293065,
},
["Void Scrying"] = {
1293066,
},
["[DNT] Channeling Wax Cauldron"] = {
1293086,
},
["Remnant Capsule"] = {
1293097,
},
["Enable Soul Traps"] = {
1293114,
},
["Carrying the Blade of Zan'jali's Reflection"] = {
1293120,
},
["Saltation"] = {
1293122,
},
["Gore Rattle"] = {
1293123,
1298559,
1298726,
1298727,
1304527,
},
["[DNT] Clear Voidspire"] = {
1293124,
1294168,
1295592,
},
["Serpent's Stormcall"] = {
1293131,
1310396,
1310402,
},
["Sanguine Vial"] = {
1293135,
1293138,
},
["Warbound Pack of Hero Dawncrests"] = {
1293136,
},
["Warbound Pack of Champion Dawncrests"] = {
1293139,
1309602,
},
["Warbound Pack of Veteran Dawncrests"] = {
1293143,
},
["12.0.7 Week 4 Timer Widget (DNT)"] = {
1293152,
},
["Venomous Suffusion"] = {
1293170,
},
["Soul - Dissolve Out/In"] = {
1293186,
},
["Felfire Orbs"] = {
1293187,
},
["[DNT] Push Out Visual"] = {
1293192,
},
["Carrying the Axe of Shadra'kor"] = {
1293193,
},
["Carrying the Staff of the Eagle's Vigil"] = {
1293195,
},
["Tethers of Awakening"] = {
1293197,
1298715,
},
["Carrying the Brazier of Untended Flame"] = {
1293200,
},
["Carrying the Bones of Wayfinding"] = {
1293201,
},
["Carrying the Crown of Seven Claims"] = {
1293202,
},
["Far Fall"] = {
1293203,
1293205,
},
["Grasping Depths"] = {
1293212,
1293214,
1300470,
1300508,
},
["Soulgrip"] = {
1293213,
1295090,
1295091,
1295093,
},
["Unravel the Magical Ward"] = {
1293215,
1293364,
1293367,
},
["Ula'tek Orbs"] = {
1293216,
},
["Abduction Vortex"] = {
1293217,
1293219,
1293220,
1293226,
1293328,
},
["Combining Ingredients"] = {
1293231,
},
["[DNT] Kill Credit - Destroy Ethereal Tools"] = {
1293234,
},
["[DNT] Destroy Harvester Machine"] = {
1293237,
},
["Devouring Barrage"] = {
1293243,
},
["Wave of Anguish"] = {
1293245,
1293250,
1293252,
1293253,
1293255,
1293269,
1293270,
1293271,
1293273,
1293275,
1293276,
1293281,
1293289,
1293291,
},
["12.1 Delves - TwilightsBlade01 - V04 - Boss: Ping"] = {
1293246,
},
["[DNT] Ula'tek Wind Serpents"] = {
1293272,
},
["Regenerative Efflux"] = {
1293274,
1293280,
},
["[DNT] Candle Yank Warning"] = {
1293279,
},
["[DNT] Bonus Event Eligible Aura"] = {
1293290,
},
["Murk'atath"] = {
1293301,
},
["Knot of Writhing Serpents"] = {
1293304,
},
["Addle Mind"] = {
1293307,
1314082,
},
["Coiled Fangstone"] = {
1293311,
1295491,
},
["Empowering Venom"] = {
1293316,
},
["Tattered Amani War Banner"] = {
1293326,
1295725,
1295770,
},
["Snow Fast"] = {
1293335,
},
["Vile Experiment"] = {
1293338,
1293339,
1293391,
1299685,
},
["Restless Reprisal"] = {
1293343,
},
["Residual Contagion"] = {
1293344,
},
["Voidpiercer"] = {
1293348,
1293895,
1293915,
1293917,
},
["[DNT] Drop Any Relic"] = {
1293350,
},
["[DNT] Kill Credit: Hatch Egg"] = {
1293360,
},
["Instakill Self - Poison"] = {
1293365,
},
["Venom's Vigor"] = {
1293366,
},
["[DNT] Wave of Anguish - Aura"] = {
1293372,
},
["[DNT] Scale"] = {
1293376,
},
["[DNT] Voided Venom"] = {
1293377,
1293900,
},
["In the House"] = {
1293382,
},
["[DNT] Visibility Booster"] = {
1293384,
},
["Poison Funnel"] = {
1293408,
},
["Override Display (DNT)"] = {
1293413,
},
["(DNT) Override"] = {
1293416,
},
["Evolution Ritual"] = {
1293420,
},
["[DNT] Evolution Ritual"] = {
1293428,
1316719,
1316721,
},
["Helm the Ship!"] = {
1293430,
},
["Summon Tokka"] = {
1293431,
},
["Impossible Step"] = {
1293434,
1293452,
1319700,
},
["[DNT] Port to Cave"] = {
1293435,
1293436,
},
["Tainted Fireball"] = {
1293437,
},
["[DNT] Port to Transit Hub"] = {
1293438,
1293439,
},
["Rabbit'ath"] = {
1293456,
},
["Executioner's Reave"] = {
1293457,
},
["Open Vault"] = {
1293463,
},
["Kick Off"] = {
1293466,
1293469,
},
["Gift From Beyond"] = {
1293468,
},
["Accompanied by Thaze'ala"] = {
1293470,
1300158,
},
["Summon Thaze'ala"] = {
1293471,
},
["12.1 Ula'tek - Warrior - Guardian - Thaze'ala - OnSpawn [DNT]"] = {
1293474,
},
["[DNT] Despawn Spell"] = {
1293488,
},
["[DNT] Energy to 100 (60s)"] = {
1293490,
},
["Hal'hadar Essence Infusion"] = {
1293498,
},
["Ka'bubb"] = {
1293499,
1293503,
1293504,
},
["[DNT] Fused Vitality"] = {
1293502,
},
["Arcane Edge"] = {
1293508,
},
["Mystic Fracture"] = {
1293511,
},
["Chaotic Barrage"] = {
1293519,
1293520,
1293528,
1293529,
},
["Arcane Beam Generic - [DNT]"] = {
1293531,
},
["Procession"] = {
1293533,
},
["Flamespeaker's Ward"] = {
1293534,
},
["Headball Kick"] = {
1293541,
1295252,
1295257,
1297411,
1297412,
1297415,
1297424,
},
["[DNT] Well Visual"] = {
1293547,
},
["Entropic Swipe"] = {
1293550,
1293551,
},
["Overflowing Darkness"] = {
1293564,
},
["[DNT] Spawn Event"] = {
1293570,
},
["[DNT] Standing In Fishing Spot"] = {
1293572,
},
["Mark for Death Enabler"] = {
1293579,
},
["[DNT] AreaTrigger Hit"] = {
1293580,
},
["[DNT] Grub Hit"] = {
1293581,
},
["[DNT] Worm Hit"] = {
1293585,
},
["Take Inktail's Reinforced Canoe"] = {
1293587,
1293590,
},
["[DNT] Abyss Angler - Reward - Scaling"] = {
1293593,
},
["[DNT] Ride Aura"] = {
1293596,
},
["Wrecking Throw Highlight"] = {
1293603,
},
["Shattering Throw Highlight"] = {
1293610,
},
["Unbridled Energy"] = {
1293612,
1293616,
},
["Expel Darkness"] = {
1293614,
},
["[DNT] Fel Grub Spawn Aura"] = {
1293622,
},
["Inspirited"] = {
1293623,
},
["[DNT] Murloc Wave Normal"] = {
1293626,
},
["[DNT] Murloc Wave World"] = {
1293678,
},
["[DNT] Kill Credit: Find Hatchling"] = {
1293679,
},
["Grabbing Wick"] = {
1293680,
},
["[DNT] Freed Candle Channel"] = {
1293683,
},
["[DNT] Floating Candle Visuals"] = {
1293684,
},
["False Fronts"] = {
1293691,
1293707,
},
["12.1 Delves - TwilightsBlade01 - V04 - Bottomless Pit: Change State"] = {
1293702,
},
["[DNT] Void Stone"] = {
1293703,
},
["Revolving Immunity"] = {
1293713,
1293715,
1293716,
1293717,
1293721,
1293723,
1293725,
},
["Lifeline"] = {
1293731,
1293759,
},
["[DNT] Lifeline Connection"] = {
1293732,
},
["[DNT] Test Sound Massive - Large Stone"] = {
1293739,
},
["Hear Another Tale"] = {
1293744,
1293766,
1321550,
1321551,
1321552,
1321553,
1321554,
1327160,
1327176,
1327189,
1327192,
1327195,
1327197,
},
["Venomous Cradle"] = {
1293746,
},
["[DNT] Test Sound Massive - Medium Stone"] = {
1293747,
},
["[DNT] Test Sound Massive - Short Stone"] = {
1293748,
},
["Vile Flood"] = {
1293749,
1294293,
1294599,
1294605,
1302964,
1302966,
},
["[DNT] Test Sound Massive - Scifi Rattle - Large"] = {
1293750,
},
["[DNT] Test Sound Massive - Scifi Rattle - Medium"] = {
1293751,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Bindsight"] = {
1293753,
},
["[DNT] Lifeline Rez"] = {
1293756,
},
["12.1 Delves - All - Ula'tek Poison Pool: Spawn Spell, Large, Tall"] = {
1293757,
},
["Dezi Throw Scrolls 01 - Periodic Trigger [DNT]"] = {
1293770,
},
["Dezi Throw Scrolls 02 - Missile [DNT]"] = {
1293773,
},
["[DNT] Test Sound Massive - Medium Wood"] = {
1293774,
},
["[DNT] Wake of the Darkwell Completion RP"] = {
1293778,
},
["[DNT] Candle Workshop Start Notification"] = {
1293780,
},
["12.0.7 Showdowns - Naigtal - WQ - Simple - 002 - Ethereal Gun Destroyed"] = {
1293791,
},
["Repair Skiff"] = {
1293797,
},
["Void Toxin"] = {
1293824,
1294983,
1295046,
},
["Serpent's Strike"] = {
1293825,
1294982,
},
["[DNT] Remove Lifeline Connection"] = {
1293832,
},
["Venom-Cradled Egg"] = {
1293835,
},
["[DNT] Death World"] = {
1293837,
},
["Life Shielded"] = {
1293840,
},
["[DNT] Life Shielded Area Trigger"] = {
1293841,
},
["Unwanted Hitchhiker"] = {
1293854,
},
["Languishing Rage"] = {
1293863,
},
["Rickety Canoe"] = {
1293869,
1294083,
},
["Grub Toss"] = {
1293873,
},
["Empowerment Pool"] = {
1293879,
},
["[DNT] Empowerment Area Trigger"] = {
1293884,
},
["[DNT] Exited Vehicle"] = {
1293890,
},
["[DNT] Aggro Pulse"] = {
1293892,
},
["12.1 Delves - Fungarians03 - V04 - T3: Target Aura"] = {
1293893,
},
["Spellbreaker's Ward-Lance"] = {
1293894,
},
["Difficulty"] = {
1293896,
},
["Player Choice Push"] = {
1293897,
},
["World Tier - Heroic"] = {
1293898,
1295714,
},
["World Tier - Mythic"] = {
1293899,
1295715,
},
["12.1 Delves - Fungarians03 - V04 - Taxi: T3 Patrol A"] = {
1293903,
},
["Venomborn Twin"] = {
1293910,
1293911,
1293925,
1294000,
},
["[DNT] Summon Canoe"] = {
1293912,
1294108,
1294113,
},
["[DNT] Emerge Aura"] = {
1293913,
},
["[DNT] Ping Players"] = {
1293914,
},
["12.1 Delves - Fungarians03 - V04 - T3 Taxi: Anim Replace"] = {
1293916,
},
["Create Dezi's Emetic"] = {
1293933,
1293936,
},
["Shaja's Cleansing Water"] = {
1293937,
},
["Purge Venom"] = {
1293939,
1308203,
},
["Puzzle Reward"] = {
1293943,
},
["Balance Points Mini-Game 07 - Kill Credit to Player Only [DNT]"] = {
1293944,
},
["Add Venom on the Left"] = {
1293951,
},
["Add Venom in the Middle"] = {
1293952,
},
["Add Venom on the Right"] = {
1293953,
},
["Abyss Crush"] = {
1293959,
1293981,
},
["Decimating Shockwave"] = {
1293960,
},
["Void Convocation"] = {
1293961,
1293963,
1293964,
},
["Withering Cascade"] = {
1293974,
1293975,
1293976,
1293977,
},
["Experimental Toxin"] = {
1293983,
1293985,
1294197,
},
["[DNT] Candle Shutdown Ping"] = {
1293984,
},
["Ula'tek's Fury"] = {
1293992,
},
["[DNT] Waves of Anguish - Delay"] = {
1293993,
},
["[DNT] Waves of Anguish - Periodic"] = {
1293994,
},
["[DNT] Empowerment Tether - Delay"] = {
1293995,
},
["[DNT] Empowerment Tether - Periodic"] = {
1293996,
},
["[DNT] Creeping Rot - Delay"] = {
1293997,
},
["[DNT] Creeping Rot - Periodic"] = {
1293998,
},
["Ravenous Rage"] = {
1294002,
},
["Ritual Deaths"] = {
1294015,
},
["Tauren Male Mask - Kid Visual"] = {
1294016,
},
["[DNT] Ping Players - Aura"] = {
1294024,
},
["[DNT] Entry - Player Choice, Abundant Run x1 Cover"] = {
1294027,
},
["[DNT] Remove Powers and Inventory"] = {
1294038,
},
["[DNT] Item Create"] = {
1294042,
},
["NPC Juggle Torch (Juggling) - until canceled"] = {
1294044,
},
["Fungal Processor Explosion"] = {
1294049,
},
["Lamenting Waves"] = {
1294050,
1294394,
1294467,
1294469,
},
["[DNT] Empowerment Tether - Summon"] = {
1294052,
},
["Spirit Step"] = {
1294059,
1294101,
1294123,
},
["Sha Loot Box"] = {
1294060,
},
["[DNT] Sky is Falling - Delay"] = {
1294061,
},
["Spirit Outburst"] = {
1294062,
},
["[DNT] Brazier Aura"] = {
1294069,
1294158,
},
["Ghostly Circle Area Trigger Visual [DNT]"] = {
1294079,
},
["[DNT] Waves of Anguish - Random Locator"] = {
1294085,
},
["12.0.7 Showdowns - Naigtal - Skiff - Rider - Up Top"] = {
1294090,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Fire Top - Bomb"] = {
1294091,
},
["Venom Ward"] = {
1294093,
1294117,
1294160,
1295264,
},
["[DNT] Sound - Test - RTPC - Player Altitude - Activate Sound Kit"] = {
1294096,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Fire - Bomb"] = {
1294097,
},
["[DNT] Creeping Rot - Random Locator"] = {
1294098,
},
["Guardian: Baraat The Longshot (DNT)"] = {
1294100,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Bomb - Fire Impact"] = {
1294102,
},
["Baraat the Longshot"] = {
1294103,
},
["Nexus Whelpling"] = {
1294114,
},
["Chitterspine Skitterling"] = {
1294115,
},
["Emetic Administered - Medic La'una Vomits [DNT]"] = {
1294118,
},
["Emerald Proto-Whelp"] = {
1294125,
},
["Infected Squirrel"] = {
1294126,
},
["Rabbit"] = {
1294130,
},
["Rapana Whelk"] = {
1294131,
},
["Frostfur Rat"] = {
1294132,
},
["Tiny Twister"] = {
1294133,
},
["Arcane Eye"] = {
1294137,
},
["[DNT] Brazier Aura 5 Count"] = {
1294139,
},
["Emperor Crab"] = {
1294141,
},
["[DNT] Brazier Aura 10 Count"] = {
1294142,
},
["Kun-Lai Runt"] = {
1294162,
},
["Sobering Elixir 02 - Kill Credit to Player Only [DNT]"] = {
1294166,
},
["Sobering Elixir"] = {
1294170,
},
["Forgotten Alchemy"] = {
1294172,
},
["Remove Webbing"] = {
1294176,
},
["Immolation Salvo"] = {
1294179,
1294201,
1294202,
1294291,
1294345,
},
["[DNT] Brazier Aura Trigger"] = {
1294181,
},
["[DNT] Naigtal Fungal Spores VFX"] = {
1294193,
},
["Immolation Salvo Burning"] = {
1294205,
},
["Spark of Tides"] = {
1294209,
1305974,
},
["Flying Serpents"] = {
1294214,
1294215,
},
["Exorcise Corruption"] = {
1294216,
},
["[DNT] Ghostly"] = {
1294224,
1310097,
},
["[DNT] Ghostly Slime Puddle"] = {
1294227,
},
["Sszorak's Blood"] = {
1294235,
},
["Sszorak's Rage"] = {
1294237,
},
["Vashnik's Mixture"] = {
1294244,
1294250,
1294251,
},
["Spiritwing Thrust"] = {
1294245,
1305697,
},
["[DNT] Nascent Objectives Passed"] = {
1294249,
},
["[DNT] Exit Stairs Attained"] = {
1294257,
},
["Death Order"] = {
1294261,
1294264,
},
["[DNT] Nascent Event Cleanup"] = {
1294262,
},
["[DNT] Crypt Exit"] = {
1294267,
},
["[DNT] Brazier Aura 50 Count"] = {
1294278,
},
["Dark Reach"] = {
1294279,
1294282,
},
["Soulguide Charm"] = {
1294286,
1294287,
},
["Sanguine Bile"] = {
1294296,
1294298,
1294304,
1294306,
1294318,
1294320,
1295951,
},
["Placing Relic"] = {
1294309,
},
["[DNT] Collect Full_Layout_BloodElf_Prefab_S02 Room"] = {
1294317,
},
["Mote of Omnial Inquiry"] = {
1294322,
},
["Chiral Marrowgraft"] = {
1294323,
1316938,
},
["[DNT]Arcane Rift Visual"] = {
1294325,
},
["Pulse Seeker's Oculus"] = {
1294326,
1296971,
},
["Ophidian Bone Whistle"] = {
1294327,
1296883,
1296888,
1296890,
1306743,
1306744,
},
["Spirit-Rending Poison"] = {
1294328,
1297051,
1297099,
1297103,
1297145,
},
["Effigy of Ula'tek's Faithful"] = {
1294329,
},
["Toxiferous Transfusion"] = {
1294333,
1296737,
1296742,
},
["[DNT]Void Infusion"] = {
1294337,
},
["Blackened Bile"] = {
1294346,
1294355,
1294359,
1294553,
1294555,
1295949,
},
["Collect Shrine of Akil'zon, Loa of Victory"] = {
1294349,
},
["Collect Amani Decorative Plinth"] = {
1294364,
},
["Collect Amani Road Marker"] = {
1294367,
},
["Collect Woven Forest Troll Rug"] = {
1294369,
},
["Collect Steamy Romance Tablet"] = {
1294371,
},
["Collect Amani Building Peg"] = {
1294373,
},
["Collect Forest Troll Fence"] = {
1294375,
},
["Collect Forest Troll Fencepost"] = {
1294378,
},
["Collect Witch Doctor's Punch Bowl"] = {
1294388,
},
["Collect Shrine of Nalorakk, Loa of War"] = {
1294396,
},
["Collect Shrine of Jan'alai, Loa of Fire"] = {
1294400,
},
["Collect Shrine of Halazzi, Loa of the Hunt"] = {
1294403,
},
["Toggle Scores"] = {
1294424,
},
["Septic Spatter"] = {
1294432,
1305637,
1305641,
1306129,
1306232,
1306235,
},
["Destroy Center Platform"] = {
1294433,
1294434,
1300532,
1301513,
1307268,
1307521,
1312399,
1312411,
},
["Attack the Pot!"] = {
1294435,
1294436,
},
["[DNT] Sound - Test - RTPC - Test Dungeon Aura - Activate Aura on Player (No Visual)"] = {
1294437,
},
["[DNT] Sound - Test - RTPC - Player Has Test Dungeon Aura - Activate Sound Kit"] = {
1294438,
},
["12.1 Delves - All - Ula'tek Poison Pool - Spawn Spell: Small, Tall"] = {
1294439,
},
["Spore Storm"] = {
1294464,
},
["[DNT] Vehicle Exit Spell"] = {
1294473,
},
["Fledgling Corpseburster 01 - Summon [DNT]"] = {
1294474,
},
["Epidemic Order"] = {
1294478,
1294480,
1300330,
},
["Contained Corruption Tracker"] = {
1294479,
},
["[DNT] Vehicle Spawn Spell"] = {
1294484,
1294485,
},
["[DNT] Showdowns - Val - Start Conversation with Umbrawarden"] = {
1294486,
1299159,
1299160,
},
["[DNT] Lost Teleport"] = {
1294492,
1294505,
1294506,
1294507,
1294512,
1294526,
1294528,
1294554,
1299630,
},
["[DNT] Knockdown Blocker"] = {
1294495,
},
["Medicinal Herbs"] = {
1294511,
},
["DNT 12.0.5 Event - Prop Hunt - Seeking - Ability - 2 - Dispel Magic - NEW TEST Impact"] = {
1294521,
1294627,
},
["[DNT] Kill Automaton"] = {
1294522,
},
["[PH] Spirit Vission"] = {
1294532,
},
["Blazing Boost"] = {
1294539,
1294540,
1294542,
1294547,
},
["Revive Spirit"] = {
1294556,
1294558,
1294559,
1294560,
},
["Piercing Hiss"] = {
1294557,
},
["Creating the Curative Scroll"] = {
1294564,
},
["Paralyzing Shots"] = {
1294567,
1294568,
1294569,
1294570,
1307269,
},
["Duostrike"] = {
1294571,
1294572,
1302194,
},
["[DNT] Wick Pickup Highlight"] = {
1294576,
},
["[DNT] Carrying pot pile visual"] = {
1294577,
},
["[DNT] Dragging wick pile"] = {
1294578,
},
["[DNT] wick pile summon"] = {
1294579,
},
["[DNT] wick pile charge"] = {
1294580,
1312425,
},
["[DNT] wick pile rope channel"] = {
1294581,
},
["[DNT] Endeavor - summon wax slime"] = {
1294583,
},
["[DNT] Repel waxball"] = {
1294584,
},
["[DNT] Endeavor - summon wax ball"] = {
1294589,
},
["[DNT] waxphere anim"] = {
1294590,
},
["[DNT] Wax sphere scale stacks"] = {
1294593,
},
["[DNT] Wax sphere moving periodic"] = {
1294594,
},
["[DNT] wax sphere remove stacks"] = {
1294595,
},
["[DNT] Wax ball expire"] = {
1294596,
},
["12.1 Delves - Mixed01 - V04 - Book: Interact, Vertical"] = {
1294597,
},
["[DNT] Ping Wax Sculptor: Arator [cost: 5]"] = {
1294600,
},
["[DNT] Ping Wax Sculptor: Weird Chicken [cost: 1]"] = {
1294603,
},
["[DNT] Ping Wax Sculptor: Cappy [cost: 3]"] = {
1294606,
},
["[DNT] Ping Wax Sculptor Special: Surprise [cost: 3]"] = {
1294608,
},
["Reality Cavitation"] = {
1294612,
},
["Ula'guts"] = {
1294614,
},
["Unspeakable Monstrosity"] = {
1294616,
},
["Overwhelming Ruin"] = {
1294618,
1294621,
1294623,
},
["[DNT] Grant Corruption Reward"] = {
1294619,
1301830,
1301831,
1301832,
},
["12.1 Delves - Mixed01 - V04 - Skitterfly: Spell Visual"] = {
1294632,
},
["Poison Wave"] = {
1294637,
},
["Advancing Annihilation"] = {
1294639,
1294641,
},
["[DNT]Arcane Rift"] = {
1294647,
},
["Voidmancer's Starcarver"] = {
1294648,
},
["Chuck Ice"] = {
1294649,
1294651,
1294653,
},
["Venomous Wave"] = {
1294654,
},
["[DNT] Capture Point Stacks"] = {
1294657,
1300081,
},
["[DNT] 12.1 Sound - RTPC - Activate Aura on Player (No Visual)"] = {
1294658,
},
["[DNT] Remove Capture Point Stacks"] = {
1294659,
1300080,
},
["[DNT] Capture Point Stacks - Cover"] = {
1294662,
1300071,
},
["Netherforged Nullframe"] = {
1294663,
},
["12.1 Delves - Mixed01 - V04 - T3 Regurgitate: Summon"] = {
1294664,
},
["12.1 Delves - Mixed01 - V04 - T3 Regurgitate: Targeting"] = {
1294667,
},
["[PH] Horse with Hat"] = {
1294677,
},
["Blightscale Viper"] = {
1294685,
1294686,
1294687,
1305907,
1306349,
1313154,
},
["Collect Silvermoon Display Room room"] = {
1294698,
},
["Collect Silvermoon Small Study Room room"] = {
1294699,
},
["Collect Silvermoon Armory room"] = {
1294700,
},
["Collect Silvermoon Lofty Study Room room"] = {
1294701,
},
["Collect Stormwind Grand Hall room"] = {
1294702,
},
["Collect Stormwind Display Room room"] = {
1294704,
},
["Collect Stormwind Armory room"] = {
1294705,
},
["Collect Bel'ameth Meeting Room room"] = {
1294706,
},
["Collect Bel'ameth Theater Room room"] = {
1294707,
},
["Collect Bel'ameth Temple Room room"] = {
1294708,
},
["Collect Bel'ameth Nestled Bedroom room"] = {
1294709,
},
["Collect Orgrimmar Council Room room"] = {
1294712,
},
["Collect Orgrimmar Theater room"] = {
1294713,
},
["Collect Orgrimmar Stone Pit Room room"] = {
1294715,
},
["Collect Orgrimmar Display Room room"] = {
1294717,
},
["Corpse Blight"] = {
1294729,
1296439,
1296453,
1307939,
},
["Hal'hadar Trapped"] = {
1294733,
},
["Creature Trapped"] = {
1294734,
},
["Player Trapped"] = {
1294735,
},
["Deployable"] = {
1294741,
},
["The King's Unyielding Wind"] = {
1294744,
1294745,
1295275,
},
["Curse of the Wound"] = {
1294746,
1294747,
1294941,
},
["[DNT] Ping Wax Sculptor: Junk Pile [cost: 1]"] = {
1294748,
},
["[DNT] Capture Point Aura"] = {
1294749,
1300053,
},
["Credit Aura (DNT)"] = {
1294753,
},
["[DNT] Capture Point Done"] = {
1294755,
1300084,
},
["Venom Imbued"] = {
1294756,
},
["Venomous Frenzy"] = {
1294762,
1294764,
},
["Badlands Buzzard"] = {
1294767,
},
["Generic: Interact"] = {
1294772,
},
["Rumbling Swarm"] = {
1294775,
},
["[DNT]Warlock Visual"] = {
1294781,
},
["12.1 Delves - Mixed01 - V04 - Book: Interact, Horizontal"] = {
1294783,
},
["Crystalline Petrification"] = {
1294784,
1294805,
1294807,
1294821,
},
["[DNT] Spawn Visual"] = {
1294787,
},
["[DNT] Kill Credit - North"] = {
1294790,
},
["[DNT] Kill Credit - East"] = {
1294791,
},
["[DNT] Kill Credit - South"] = {
1294792,
},
["[DNT] Kill Credit - West"] = {
1294793,
},
["Venom Gas"] = {
1294797,
},
["Concentrated Spores"] = {
1294801,
},
["12.0.7 Showdowns - Naigtal - Skiff - Enter Phase DISABLED"] = {
1294814,
},
["Skiff Rider Aura - Gun / Repair"] = {
1294817,
},
["Defiled Slam"] = {
1294824,
1294827,
1294834,
1294854,
},
["Purging Venom"] = {
1294829,
1296183,
1296329,
1296336,
},
["Defiled Detonation"] = {
1294836,
},
["Stasis Trap Bubble"] = {
1294842,
},
["Corrosive Fangs"] = {
1294845,
},
["Anguished Echoes"] = {
1294846,
},
["Summon the Looming Mutagenitor"] = {
1294847,
},
["Rattle"] = {
1294849,
1294859,
1294876,
1294920,
},
["Frigid Claw"] = {
1294850,
1294851,
1294852,
},
["Conjure the Looming Mutagenitor"] = {
1294853,
},
["Demeaning Taunt"] = {
1294855,
1295117,
},
["Galactic Shockwave"] = {
1294858,
1294951,
},
["Reverberating Shout"] = {
1294861,
},
["Egg Kill Credit [DNT]"] = {
1294863,
},
["Cosmetic - Small Squish [DNT]"] = {
1294865,
},
["Unending Tides"] = {
1294867,
1294869,
1295086,
},
["Fel-Scarred Earth"] = {
1294868,
1294870,
},
["War Turtle"] = {
1294871,
1295008,
1295011,
1299027,
1299036,
1299051,
1299058,
1299060,
1299105,
1299106,
},
["[DNT] TEST - Quest Reward Treasure"] = {
1294879,
},
["Creating the Curative Scroll, Take Two"] = {
1294885,
},
["Twilight Awakening"] = {
1294886,
},
["Skiff Rider Aura - Bomb"] = {
1294891,
},
["Temple Collapse Cosmetic"] = {
1294899,
1294906,
1294919,
},
["Ruma's Infestation Eradicator"] = {
1294901,
1295253,
},
["Arcane Anguish"] = {
1294902,
},
["Shellfire Throwers"] = {
1294904,
1294908,
1295182,
},
["Peerless Prowess"] = {
1294905,
},
["Collapsing Debris"] = {
1294923,
},
["Hearty Forage"] = {
1294926,
1297381,
},
["Slithering Flame"] = {
1294933,
1295395,
1295700,
},
["Peerless Riposte"] = {
1294935,
},
["Deepened Wound"] = {
1294936,
},
["[DNT] First Recording"] = {
1294947,
},
["[DNT] Second Recording"] = {
1294948,
},
["[DNT] Third Recording"] = {
1294949,
},
["[DNT] Ping Target"] = {
1294956,
},
["Azta'rec Spawn [DNT]"] = {
1294959,
},
["12.1 Delves - TwilightsBlade01 - V04 - T3 Taxi: Anim Replace"] = {
1294960,
},
["Turtle Annihilation"] = {
1294962,
1294974,
},
["Soul Extinction"] = {
1294963,
1294981,
1295045,
},
["Kill Credit x30 (DNT)"] = {
1294970,
},
["Bath Time"] = {
1294985,
},
["Reclaimed Weaponry"] = {
1294991,
},
["[DNT]RP Fel Channel"] = {
1294998,
},
["[DNT]  The Coiled Isle to Sanctum"] = {
1294999,
},
["[DNT] Sanctum to The Coiled Isle"] = {
1295001,
},
["[DNT]RP Fel Channel Fel Guard"] = {
1295007,
},
["Arcane Battery Explosion Visual"] = {
1295018,
},
["Voidlash Salvo"] = {
1295019,
},
["Onerous Burden"] = {
1295024,
},
["Stygian Eruption"] = {
1295025,
1295078,
1295261,
1295563,
},
["Azta'rec"] = {
1295038,
1295148,
},
["Cancel Conversations & Update Phase Shift [DNT]"] = {
1295044,
1308570,
1299300,
},
["Virulent Whirl"] = {
1295055,
1295072,
1295073,
1295076,
},
["Anchored Ritual"] = {
1295056,
},
["Tidal Insight"] = {
1295057,
},
["Wavecaller's Seastone"] = {
1295058,
},
["Agitated Crystal"] = {
1295061,
},
["[DNT] Summon Battery"] = {
1295075,
},
["Rising Toxicity"] = {
1295077,
},
["Exploding Infection"] = {
1295082,
1295166,
1295173,
1295174,
1298815,
1299949,
},
["Siphoning Infection"] = {
1295083,
1295214,
1295224,
1295231,
1295244,
1295380,
1295382,
1295584,
1298816,
1299941,
},
["Fungal Flight"] = {
1295087,
},
["[DNT] Void Channeling / Precast"] = {
1295088,
},
["[DNT] Bunny Aura"] = {
1295089,
},
["[DNT] Void Ground Indicator"] = {
1295098,
},
["Concentrated Spittle"] = {
1295099,
1295107,
},
["[DNT] Halduron Shoots Bow - Missile"] = {
1295108,
},
["Clotted Bolt"] = {
1295113,
1295115,
},
["South Antechamber"] = {
1295118,
},
["Count"] = {
1295127,
},
["Restore Essence"] = {
1295134,
1295164,
},
["Mass Shield"] = {
1295136,
},
["Collect Prized Orb of Azeroth"] = {
1295137,
},
["Collect Framed Horde Pride"] = {
1295142,
},
["Collect Framed Alliance Pride"] = {
1295145,
},
["Lustrous Gleam"] = {
1295147,
},
["Forgotten Exploratory"] = {
1295151,
},
["[DNT] Break Targeting + Uninteractible"] = {
1295154,
},
["Claw Cleave"] = {
1295158,
},
["[DNT] Library Hallway"] = {
1295160,
},
["Prey Ghostly Cosmetic"] = {
1295172,
},
["Controlling Spirits"] = {
1295177,
1295178,
1295180,
},
["Vile Vial of Volatile Venom"] = {
1295179,
},
["[DNT] Boss Clickie"] = {
1295189,
1320757,
1320763,
1322056,
1325863,
},
["<DNT> Rock"] = {
1295199,
},
["Cloth Armor"] = {
1295205,
},
["Ping Injured Soldiers [DNT]"] = {
1295206,
},
["Caustic Explosion"] = {
1295209,
},
["Collect Seaside Lounge Chair"] = {
1295210,
},
["[DNT] Moth Hunt Tracking Quest Display Counter"] = {
1295212,
},
["Create Alluring Nostrum (DNT)"] = {
1295215,
1295217,
},
["Create Liquid Luster (DNT)"] = {
1295216,
1295218,
},
["Fang of Umbral Malignance"] = {
1295219,
},
["Leather Armor"] = {
1295220,
},
["Mail Armor"] = {
1295221,
},
["Plate Armor"] = {
1295222,
},
["Ethereal Bandage"] = {
1295239,
},
["[DNT] Teleport to Siege"] = {
1295241,
},
["Frost-Injected Vapor"] = {
1295248,
1295333,
1295564,
},
["[DNT] Teleport to Baine Scenario"] = {
1295249,
},
["Stirred Warrior (DNT)"] = {
1295251,
},
["At Advert (DNT)"] = {
1295254,
},
["Void Hungerer's Vapor"] = {
1295256,
1295336,
1295575,
},
["Fungal Spore Vapor"] = {
1295262,
1295335,
},
["Vessel of Awakening"] = {
1295263,
1297630,
1297631,
1297632,
1306060,
1313131,
},
["Venom Neutralization"] = {
1295265,
},
["Tether Sever Vapor"] = {
1295266,
1295332,
1295536,
1295552,
},
["Collect Seaside Tiki Frondtree"] = {
1295280,
},
["Collect Seaside Waterfall Basin"] = {
1295282,
},
["Collect Seaside Depths Porthole"] = {
1295284,
},
["Escape Rope [DNT]"] = {
1295291,
1310526,
},
["Escape Rope"] = {
1295292,
1295294,
1310528,
1310529,
},
["Mana Barrier Projector"] = {
1295295,
1295337,
},
["Shockwave Amplifier"] = {
1295296,
1295338,
},
["Spiritwing Feather"] = {
1295297,
},
["Headball"] = {
1295299,
1295300,
1295302,
1305887,
1305888,
},
["[DNT] Pause Energy"] = {
1295306,
},
["[DNT] slime prisoner EAB"] = {
1295309,
},
["Resist!"] = {
1295310,
},
["Foul Ball"] = {
1295317,
1295320,
},
["[DNT]Pull-In Orb Immunity Aura"] = {
1295319,
},
["First Mate's Shellward"] = {
1295323,
1295328,
},
["[DNT] Spore Vehicle - Summon"] = {
1295334,
},
["[DNT] Spore Vehicle Creature Aura"] = {
1295339,
1295378,
1295379,
},
["[DNT] Shrink Aura"] = {
1295340,
},
["[DNT] Spore Knockback"] = {
1295352,
1295355,
},
["Spore Squeeze"] = {
1295372,
},
["Distortion"] = {
1295381,
1295383,
},
["Pestilent Screech"] = {
1295388,
},
["[DNT] Spore Eject"] = {
1295391,
},
["[DNT] Exit Spore"] = {
1295394,
},
["Septic Gore"] = {
1295396,
},
["Territorial Frenzy"] = {
1295399,
},
["Ultimate Pinch!"] = {
1295402,
},
["Abnormal Instinct"] = {
1295403,
},
["Spotted Killifish"] = {
1295404,
1295412,
},
["Toxic Tlhapi"] = {
1295405,
1295413,
},
["Ula'tek Snakehead"] = {
1295406,
1295414,
},
["Sulfurous Sludgefish"] = {
1295407,
},
["Coiled Stargorger"] = {
1295408,
1295416,
},
["Dirty Darter"] = {
1295409,
1295417,
},
["Polluted Puffer"] = {
1295410,
1295418,
},
["Blightswarmer"] = {
1295411,
1295419,
},
["Sulferous Sludgefish"] = {
1295415,
},
["The Coiled Isle"] = {
1295420,
},
["Venom Fishing"] = {
1295421,
1306775,
},
["Temple Fishing"] = {
1295422,
1306779,
},
["Torrential Gorgerswarm"] = {
1295423,
},
["Gold Starfish"] = {
1295424,
1295425,
},
["[DNT] Summon Wick"] = {
1295438,
},
["Spend Fish"] = {
1295442,
},
["Mk XII Gear Drive"] = {
1295443,
},
["Resilient Felblood"] = {
1295444,
1295445,
},
["Klaxid Venom"] = {
1295446,
},
["Frosty Klaxid Stinger"] = {
1295447,
},
["Malevolent Presence"] = {
1295449,
1295450,
},
["Infernal Crush"] = {
1295452,
1295453,
1295454,
1295455,
},
["Midsummer Transport"] = {
1295458,
1296289,
},
["Galactic Upheaval"] = {
1295460,
1295468,
},
["[DNT] Where Do I Go"] = {
1295461,
},
["Galactic Residue"] = {
1295465,
},
["Teleport to The Barrens"] = {
1295466,
1297706,
},
["Void Accelerant"] = {
1295475,
1295476,
1295477,
},
["[DNT] Fungus Spawn Aura - Anim"] = {
1295478,
},
["[DNT] Fungus Bloom Aura"] = {
1295479,
},
["[DNT] Wick Shutdown Ping"] = {
1295480,
},
["[DNT] Fungus Spawn Aura - Fungus"] = {
1295485,
},
["[DNT]Dark Prayer Fixate Cancel"] = {
1295486,
},
["Void Cage"] = {
1295496,
1303942,
},
["Sludge Coating"] = {
1295513,
},
["Collect Seaside Charcoal Grill"] = {
1295514,
},
["Collect Seaside Tiki Market Stand"] = {
1295516,
},
["Collect Seaside Cushioned Chair"] = {
1295518,
},
["Collect Seaside Hanging Lantern"] = {
1295520,
},
["Collect Seaside Straw Umbrella"] = {
1295522,
},
["Collect Seaside Painted Surfboard"] = {
1295524,
},
["Collect Seaside Murloc Tiki Totem"] = {
1295526,
},
["Amani Cornucopia"] = {
1295534,
1296432,
},
["Envenomed Bite"] = {
1295535,
},
["Bloodsucker"] = {
1295537,
1295546,
},
["[DNT] Void Corruption Aura"] = {
1295547,
},
["Vashnik's Sanguine Rancor"] = {
1295553,
},
["Test Heart Shield"] = {
1295557,
},
["Set Safe Loc"] = {
1295562,
1303210,
1319417,
},
["Withered Root Dig"] = {
1295573,
},
["Focus of Ula'tek"] = {
1295582,
},
["Anguished Echo"] = {
1295585,
1295586,
1301407,
1301500,
},
["[DNT] No Take Candle! [OLD VERSION]"] = {
1295587,
},
["Jet Propulsion"] = {
1295593,
1295594,
},
["Void Carver"] = {
1295599,
},
["Hindering Strike"] = {
1295601,
},
["Nebula Bombardment"] = {
1295602,
1295642,
1295645,
1295646,
1295648,
1295652,
},
["Clasp"] = {
1295604,
1295605,
1295607,
},
["Slither Strike"] = {
1295610,
1295619,
1295635,
},
["Labyrinth Exploration Active"] = {
1295616,
},
["Sszorak's Ferocity"] = {
1295617,
1307356,
},
["Dusk Fall"] = {
1295618,
1295624,
1295627,
},
["Labyrinth Chambers Completed"] = {
1295620,
},
["Pearl of Jubilation"] = {
1295623,
},
["Warmth 2"] = {
1295625,
},
["Warp Step"] = {
1295631,
1295634,
1295637,
},
["Idol of the Howling Nexus"] = {
1295643,
},
["Aqir Scuttler"] = {
1295644,
},
["Venomous Mark"] = {
1295647,
},
["Bolstering Gale"] = {
1295649,
},
["Anti-Fungal Mask"] = {
1295660,
1295686,
},
["Soothing Enchantment"] = {
1295662,
},
["Aqir Wingreaver"] = {
1295663,
},
["Sic 'Em!"] = {
1295669,
},
["Dark Fang"] = {
1295673,
},
["Writhing Venom"] = {
1295676,
1295679,
1295690,
1299185,
},
["Grappling Arrow"] = {
1295677,
},
["[DNT] Pot Retaliate"] = {
1295680,
},
["Azta'rec Portal"] = {
1295693,
},
["Aggressive Headbutt"] = {
1295699,
},
["Noxious Pool"] = {
1295702,
},
["Azta'rec Grand Entrance"] = {
1295708,
},
["Acquire Intel"] = {
1295709,
1301248,
},
["Venomous Stab"] = {
1295710,
},
["Hacking the Console"] = {
1295712,
},
["5 Minute Drain"] = {
1295726,
},
["Not a Coward"] = {
1295729,
},
["[DNT] Screen Effect - Legion"] = {
1295746,
},
["[DNT] Screen Effect - Scourge"] = {
1295747,
},
["Entropic Strike"] = {
1295748,
},
["Traverse Expanse"] = {
1295750,
1295751,
},
["[DNT] Screen Effect - Void"] = {
1295755,
},
["[DNT] Screen Effect - War"] = {
1295757,
},
["[DNT] Screen Effect - Old Gods"] = {
1295759,
},
["[DNT] Screen Effect - Stormy"] = {
1295765,
},
["12.1 Delves - TwilightsBlade02 - V04 - Relics: Spawn"] = {
1295769,
},
["Abyss Lash"] = {
1295773,
1295781,
1295785,
},
["[DNT] Screen Effect - Titans"] = {
1295774,
},
["Preternatural Antivenom"] = {
1295775,
1305846,
1305921,
},
["Loa's Gathering"] = {
1295776,
1296433,
},
["Feast of Knowledge"] = {
1295777,
1296434,
},
["Venom-Spiced Cutlets"] = {
1295783,
},
["12.1 Delves - TwilightsBlade02 - V04 - Relic B: Spawn"] = {
1295786,
},
["Spawn Horrors"] = {
1295788,
1295789,
},
["Venom Lance"] = {
1295790,
1295799,
1295800,
},
["Plague Wave"] = {
1295796,
1295798,
1306875,
1312427,
},
["Ouroboric Gift"] = {
1295803,
},
["Venom Lance Impact"] = {
1295804,
},
["Spouting Flames"] = {
1295806,
},
["Technology Translocated"] = {
1295810,
},
["[DNT] Earthen Hammer Work"] = {
1295813,
},
["Pyrrhic End"] = {
1295814,
},
["Peer Into Nightmare"] = {
1295822,
},
["Storms Faction"] = {
1295827,
},
["Experimentation Sphere"] = {
1295828,
},
["Elastic Springvine"] = {
1295830,
},
["Vexhul's Everflowing Gland"] = {
1295832,
1295833,
1306785,
},
["[DNT] Desaturation"] = {
1295839,
1297634,
1303914,
1309620,
},
["[DNT] Vine Knockback"] = {
1295847,
1295849,
},
["[DNT] Vine Knockdown"] = {
1295850,
},
["Sleeping Gas"] = {
1295851,
1295877,
},
["Release Springvine"] = {
1295853,
},
["Shredding Shards"] = {
1295854,
1295858,
1310616,
},
["Spore Slumber"] = {
1295855,
},
["Collect Seaside Tiki Gazebo"] = {
1295867,
},
["Grabbing Springvine"] = {
1295871,
},
["Collect Seaside Fire Pit"] = {
1295878,
},
["Hex Lord's Dooming Idol"] = {
1295884,
},
["Hex Lord's Doom"] = {
1295885,
1307470,
},
["Frostfire Volley"] = {
1295886,
1295891,
1295893,
1295895,
1295935,
1295945,
1295948,
1295985,
},
["Ping Hungry Soldiers [DNT]"] = {
1295890,
},
["[DNT]Despawn time"] = {
1295894,
},
["Magister's Spell Missive"] = {
1295896,
1303933,
1309638,
},
["Versatile Ritual"] = {
1295898,
},
["Critical Ritual"] = {
1295899,
},
["Hasty Ritual"] = {
1295900,
},
["Masterful Ritual"] = {
1295901,
},
["Projected Star Map"] = {
1295915,
1300236,
1303893,
},
["Tokka's Multi-Ward"] = {
1295922,
1305149,
1305857,
},
["Prismatic Bolt"] = {
1295923,
1295924,
1295939,
1295944,
1295946,
},
["Lindormi's Glow"] = {
1295927,
1295986,
},
["[DNT] Lindormi's Glow - Disable"] = {
1295932,
1295959,
},
["Venom Elemental"] = {
1295938,
},
["Prismatic Bolt!"] = {
1295942,
},
["12.1 Delves - DevouringHost01 - V04 - T1: Missile"] = {
1295943,
},
["Elemental Explosion"] = {
1295952,
1309818,
},
["Toxin Cloud"] = {
1295955,
1295995,
1309108,
1314563,
},
["12.1 Delves - DevouringHost01 - V04 - Slime: Spawn"] = {
1295956,
},
["[DNT] Lindormi's Glow - Enable"] = {
1295957,
},
["Swift Spectral Eagle"] = {
1295958,
},
["[DNT] Pick Up Goober"] = {
1295982,
},
["Arcane Dissolution"] = {
1295988,
1295990,
1295994,
},
["Die For Me"] = {
1295991,
1298270,
},
["Teleport to Voidstorm"] = {
1295992,
1295993,
1297765,
1297766,
},
["Toxic Command"] = {
1295996,
},
["12.0 - Housing - Jukebox - Play Song from Criteria"] = {
1295999,
1296038,
},
["Command Beast"] = {
1296000,
},
["Spore Missile"] = {
1296007,
1296008,
},
["Capy-barrier"] = {
1296032,
},
["Curse of the Aqir"] = {
1296034,
1296548,
1296549,
1296669,
1296903,
1296910,
1297366,
1312692,
},
["Turn off Jukebox"] = {
1296044,
1296074,
},
["Imbued Conduction"] = {
1296045,
1296052,
},
["Temporary Barrier"] = {
1296064,
},
["Conduct Lightning"] = {
1296068,
},
["Arming Remote Detonator"] = {
1296075,
},
["[DNT] Holy Hands"] = {
1296077,
1296078,
1302369,
},
["[DNT] Holy Arcane Hands"] = {
1296079,
},
["Telemetric Translocation"] = {
1296082,
},
["Salvo Protocol"] = {
1296085,
1296086,
1296088,
},
["Malfunctioning Voidcore"] = {
1296087,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: NE Stair, Periodic"] = {
1296098,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: NE Stair, Summon"] = {
1296102,
},
["[DNT] Jump Back 4 yd From StringID"] = {
1296106,
},
["[DNT] Jump Back 4 yd To StringID"] = {
1296108,
},
["Planting Remote Detonator"] = {
1296127,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Intro Room Stair, Summon"] = {
1296131,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Intro Room Stair, Periodic"] = {
1296132,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: SE Stair, Summon"] = {
1296136,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: SE Stair, Periodic"] = {
1296137,
},
["Ping Underequipped Soldiers [DNT]"] = {
1296139,
},
["Force Equip Amani Spear"] = {
1296142,
},
["Battle-Ready Amani Name Override [DNT]"] = {
1296144,
},
["Illusion: Venomcoil"] = {
1296158,
},
["Trigger the Detonators"] = {
1296194,
1297375,
},
["Reversal"] = {
1296195,
},
["Toxic Wounds"] = {
1296203,
},
["Chosen Transform"] = {
1296204,
},
["Soldier's Pride"] = {
1296209,
},
["Necrotic Rush"] = {
1296213,
1296229,
1296230,
1296385,
1296387,
1296392,
1296436,
},
["Ssscavenging"] = {
1296216,
1298220,
1298221,
1298223,
1298226,
1307801,
1309522,
},
["[DNT]Physical Cone RP Impact"] = {
1296218,
},
["Fetid Roar"] = {
1296219,
},
["[DNT]Nature Cone RP Impact"] = {
1296224,
},
["Relentless Escalation"] = {
1296227,
1296228,
},
["Umbral Sight Ward"] = {
1296231,
},
["[DNT] Throw Umbral Attuning Shard"] = {
1296232,
},
["Data Transfer"] = {
1296233,
},
["[DNT] Kill Credit Unused"] = {
1296234,
},
["Explosive Surprise"] = {
1296235,
1296245,
1296249,
1297625,
},
["Keybinds"] = {
1296236,
},
["Evade and Timing"] = {
1296237,
},
["Identifying Consumables"] = {
1296239,
},
["Health, Barrier, and Healing"] = {
1296240,
},
["Energy and Focus"] = {
1296241,
},
["Enemy Reinforcements"] = {
1296242,
},
["Defenses and Avoiding Damage"] = {
1296246,
},
["Smashing Shovel"] = {
1296251,
1296252,
},
["Summon Eggs"] = {
1296281,
},
["[DNT] Tortollan Collectible Visual"] = {
1296287,
},
["Teleport to The Eastern Kingdoms"] = {
1296288,
1297353,
},
["Summon Hal'hadar Firewall Protocol"] = {
1296292,
},
["(DNT) Showdowns"] = {
1296293,
},
["Hal'hadar Firewall Protocol"] = {
1296294,
1296750,
1296755,
},
["Mephitic Thrash"] = {
1296301,
1302723,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman, Long Ramp: Summon, Right"] = {
1296302,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Long Ramp, Periodic"] = {
1296303,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman, Long Ramp: Summon, Left"] = {
1296304,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman, Long Ramp, Left: Periodic"] = {
1296305,
},
["Caustic Claws"] = {
1296310,
1297062,
1305891,
1305998,
},
["Shadowbound Storybook"] = {
1296315,
},
["Scything Blade"] = {
1296318,
1296366,
1296388,
},
["Healing Pylon"] = {
1296319,
1297058,
},
["Desquamating Venom"] = {
1296335,
1296342,
1296343,
},
["Infested Outburst"] = {
1296352,
1296355,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: North Bridge, Summon, Right"] = {
1296357,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: North Bridge, Periodic"] = {
1296358,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: North Bridge, Summon, Left"] = {
1296360,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Giant Carpet, Top, Summon"] = {
1296367,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Giant Carpet, Top, Periodic"] = {
1296368,
},
["Prepare to Evacuate"] = {
1296369,
1296384,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Giant Carpet, Middle, Summon"] = {
1296370,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Giant Carpet, Middle, Periodic"] = {
1296371,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Giant Carpet, Bottom, Summon"] = {
1296382,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Giant Carpet, Bottom, Periodic"] = {
1296383,
},
["Erupting Husk"] = {
1296391,
},
["Thrusting Spear"] = {
1296395,
1296411,
1296414,
1296417,
},
["12.0.7 Showdowns - Naigtal - Mushroom - Unlock - Kill Credit - Naigtal Spore"] = {
1296397,
},
["UNUSED 12.0.7 Showdowns - Naigtal - Event - Floating Shrooms - unlock - level 1"] = {
1296399,
},
["Burning Flurry"] = {
1296400,
1296401,
},
["[DNT]Cancel Cast Down Targeting Aura"] = {
1296406,
},
["Void Protection"] = {
1296408,
},
["Desquamating Slime"] = {
1296413,
1296415,
1296440,
1299149,
},
["Puffer Plate"] = {
1296418,
},
["Sweet-And-Sour Skewers"] = {
1296419,
},
["Unraveled Soul"] = {
1296420,
},
["UNUSED 12.0.7 Showdowns - Naigtal - Event - Floating Shrooms - unlock - Grapple - level 1 (and 2)"] = {
1296421,
},
["Ersatz Venom Splatter"] = {
1296429,
},
["Kith'ix's Destruction"] = {
1296435,
1296437,
1296438,
},
["Hex Pile"] = {
1296441,
1296444,
},
["[DNT] Observation"] = {
1296442,
},
["Practically Pork"] = {
1296449,
},
["Plant Protein"] = {
1296450,
},
["Mystery Mushroom"] = {
1296454,
1296457,
1296517,
},
["Restless Fixation"] = {
1296458,
1296459,
},
["Astalor's Anguish"] = {
1296460,
1296463,
1296470,
1308082,
},
["[DNT] Kill Credit: Hatch Single Egg"] = {
1296464,
},
["[DNT] Ritual Pole Destroyed"] = {
1296465,
},
["Neutralized Venom Clot"] = {
1296471,
1296472,
},
["Astalor's Mark"] = {
1296474,
},
["Mysterious Swiftness"] = {
1296480,
},
["Mysterious Precision"] = {
1296485,
},
["Mysterious Toxin"] = {
1296486,
},
["Mysterious Torpor"] = {
1296487,
},
["Risen Husk"] = {
1296490,
},
["Soulsteal Empowerment"] = {
1296492,
1296552,
1296570,
1296587,
},
["Amani Forgemaster's Workbench"] = {
1296495,
},
["Amani Forgemaster's Decorative Spear"] = {
1296496,
},
["Amani Forgemaster's Rack"] = {
1296497,
},
["Keen Hex Mask"] = {
1296498,
},
["Furious Tiki Mask"] = {
1296499,
},
["Enchanted Voidwell Fish"] = {
1296500,
},
["Coiled Amani Hookshot"] = {
1296501,
},
["Proudmoore Ship-in-a-Bottle"] = {
1296502,
},
["Aetherlume Field Lamp"] = {
1296503,
},
["Ferocious Feline Trinket"] = {
1296504,
},
["\"Cursed Gaze of Ula'tek\" Mural"] = {
1296505,
},
["Chiseled Amani Tablet"] = {
1296506,
},
["Flat Snakeskin Canopy"] = {
1296509,
},
["Stretched Snakeskin Rack"] = {
1296510,
},
["Mounted Moby"] = {
1296511,
},
["Twilight's Blade Bedroll"] = {
1296512,
},
["Tortollan Slingsack"] = {
1296514,
},
["Lightveil Shroud"] = {
1296516,
},
["Rumbling Ward"] = {
1296518,
1296519,
},
["Frozen Maul"] = {
1296520,
},
["Housing District"] = {
1296528,
1319119,
1319120,
},
["Nexus Portal"] = {
1296530,
},
["Collect Tune-O-Tron 6000"] = {
1296531,
},
["Stormy Waters"] = {
1296538,
1296540,
},
["Mending Ray"] = {
1296543,
},
["Egg Clones Despawn"] = {
1296547,
},
["Unbind Soul"] = {
1296563,
},
["Warlock Affliction 12.1 Class Set 2pc"] = {
1296568,
},
["Warlock Affliction 12.1 Class Set 4pc"] = {
1296569,
},
["Warlock Destruction 12.1 Class Set 2pc"] = {
1296571,
},
["Warlock Destruction 12.1 Class Set 4pc"] = {
1296572,
},
["Warlock Demonology 12.1 Class Set 2pc"] = {
1296573,
},
["Warlock Demonology 12.1 Class Set 4pc"] = {
1296574,
},
["Priest Holy 12.1 Class Set 2pc"] = {
1296575,
},
["Priest Holy 12.1 Class Set 4pc"] = {
1296576,
},
["Priest Discipline 12.1 Class Set 2pc"] = {
1296577,
},
["Priest Discipline 12.1 Class Set 4pc"] = {
1296578,
},
["Priest Shadow 12.1 Class Set 2pc"] = {
1296579,
},
["Priest Shadow 12.1 Class Set 4pc"] = {
1296580,
},
["Mage Arcane 12.1 Class Set 2pc"] = {
1296581,
},
["Mage Arcane 12.1 Class Set 4pc"] = {
1296582,
},
["Mage Fire 12.1 Class Set 2pc"] = {
1296583,
},
["Mage Fire 12.1 Class Set 4pc"] = {
1296584,
},
["Mage Frost 12.1 Class Set 2pc"] = {
1296585,
},
["Mage Frost 12.1 Class Set 4pc"] = {
1296586,
},
["Rogue Outlaw 12.1 Class Set 2pc"] = {
1296588,
},
["Rogue Outlaw 12.1 Class Set 4pc"] = {
1296589,
},
["Rogue Assassination 12.1 Class Set 2pc"] = {
1296590,
},
["Rogue Assassination 12.1 Class Set 4pc"] = {
1296591,
},
["Rogue Subtlety 12.1 Class Set 2pc"] = {
1296592,
},
["Rogue Subtlety 12.1 Class Set 4pc"] = {
1296593,
},
["Silence Wave"] = {
1296594,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Periodic > Random Missile"] = {
1296595,
},
["[DNT] Scenario Setup"] = {
1296600,
1297089,
},
["Druid Balance 12.1 Class Set 2pc"] = {
1296603,
},
["Druid Balance 12.1 Class Set 4pc"] = {
1296604,
},
["Druid Feral 12.1 Class Set 2pc"] = {
1296605,
},
["Druid Feral 12.1 Class Set 4pc"] = {
1296606,
},
["Druid Guardian 12.1 Class Set 2pc"] = {
1296607,
},
["Druid Guardian 12.1 Class Set 4pc"] = {
1296608,
},
["Druid Restoration 12.1 Class Set 2pc"] = {
1296609,
},
["Druid Restoration 12.1 Class Set 4pc"] = {
1296610,
},
["Demon Hunter Havoc 12.1 Class Set 2pc"] = {
1296611,
},
["Demon Hunter Havoc 12.1 Class Set 4pc"] = {
1296612,
},
["Demon Hunter Vengeance 12.1 Class Set 2pc"] = {
1296613,
},
["Demon Hunter Vengeance 12.1 Class Set 4pc"] = {
1296614,
},
["Demon Hunter Devourer 12.1 Class Set 2pc"] = {
1296615,
},
["Demon Hunter Devourer 12.1 Class Set 4pc"] = {
1296616,
},
["Monk Brewmaster 12.1 Class Set 2pc"] = {
1296617,
},
["Monk Brewmaster 12.1 Class Set 4pc"] = {
1296618,
},
["Monk Mistweaver 12.1 Class Set 2pc"] = {
1296619,
},
["Monk Mistweaver 12.1 Class Set 4pc"] = {
1296620,
},
["Monk Windwalker 12.1 Class Set 2pc"] = {
1296621,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Missile, Random"] = {
1296623,
},
["Unbroken Rhythm"] = {
1296624,
1297033,
},
["Shaman Elemental 12.1 Class Set 2pc"] = {
1296625,
},
["Shaman Elemental 12.1 Class Set 4pc"] = {
1296626,
},
["Shaman Enhancement 12.1 Class Set 2pc"] = {
1296627,
},
["Shaman Enhancement 12.1 Class Set 4pc"] = {
1296628,
},
["Shaman Restoration 12.1 Class Set 2pc"] = {
1296629,
},
["Shaman Restoration 12.1 Class Set 4pc"] = {
1296630,
},
["Hunter Beast Mastery 12.1 Class Set 2pc"] = {
1296631,
},
["Hunter Beast Mastery 12.1 Class Set 4pc"] = {
1296632,
},
["Hunter Marksmanship 12.1 Class Set 2pc"] = {
1296633,
},
["Hunter Marksmanship 12.1 Class Set 4pc"] = {
1296634,
},
["Hunter Survival 12.1 Class Set 4pc"] = {
1296635,
1296636,
},
["Evoker Augmentation 12.1 Class Set 2pc"] = {
1296637,
},
["Evoker Augmentation 12.1 Class Set 4pc"] = {
1296638,
},
["Evoker Devastation 12.1 Class Set 2pc"] = {
1296639,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
