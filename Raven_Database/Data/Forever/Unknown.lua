local _, database = ...
if database.expansion ~= "Forever" or database.spellDataLoaded then return end

local spells = {
["Water Walk"] = {
1221095,
},
["Cannon Fire"] = {
1233831,
},
["Dismounting Blast"] = {
1225051,
1225096,
1225098,
},
["Debilitate"] = {
1286040,
},
[""] = {
27997,
32837,
32980,
32981,
34320,
34584,
37214,
37655,
38334,
39440,
243798,
243809,
245186,
},
["You're a ...! (Parent)"] = {
47912,
},
["You're a ...! (Effects3)"] = {
48050,
},
["Healer Aura"] = {
48200,
},
["Cure Infection"] = {
48309,
},
["Raid Marker 1"] = {
84996,
},
["Raid Marker 2"] = {
84997,
},
["Raid Marker 3"] = {
84998,
},
["Raid Marker 4"] = {
84999,
},
["Raid Marker 5"] = {
85000,
},
["Raid Marker 6"] = {
171555,
},
["Raid Marker 7"] = {
171556,
},
["Raid Marker 8"] = {
171557,
},
["Static Charge"] = {
366719,
},
["Fire"] = {
1309784,
},
["Real Clone"] = {
370142,
},
["Despawn AQ40 Bonus Difficulty Trigger"] = {
370205,
},
["Inoculation Belt"] = {
398115,
},
["Wounded Adventurer Periodic Dummy"] = {
410169,
},
["War Machine Rage Effect"] = {
413302,
},
["Loa Altar"] = {
417192,
},
["Altar of the Light"] = {
417856,
},
["Open Helping Hand"] = {
420879,
},
["Heretic Idol"] = {
421239,
},
["Open Skull Geode"] = {
421478,
},
["Balance"] = {
423212,
},
["Orb Shatter"] = {
423558,
},
["Alonso Threat Reduce"] = {
424019,
},
["Call Your Shot"] = {
424553,
},
["Mysterious Traveler"] = {
428658,
},
["[DNT] S03 - Rogue 35 Quest - Remove Quest Items"] = {
427931,
},
["[DNT] Summon Gharrik"] = {
428606,
},
["[DNT] S03 - 40 - Hunter 40 Quest - Remove Quest Items"] = {
428687,
},
["Tim's Test Spell Visual"] = {
429953,
},
["Flight Insurance"] = {
431060,
},
["Cancel Mail"] = {
431266,
},
["[DNT] Summer Sapling"] = {
433094,
},
["[DNT] Spring Sapling"] = {
433095,
},
["[DNT] Fall Sapling"] = {
433096,
},
["[DNT] Winter Sapling"] = {
433097,
},
["Step Complete"] = {
434833,
434834,
434835,
},
["Shadow Ritual of Sacrifice"] = {
434943,
},
["Complete Harold Riggs Tracking Quest (DNT)"] = {
436419,
},
["Complete Nat Pagle Tracking Quest (DNT)"] = {
436425,
},
["Prey"] = {
436431,
},
["Radiation Leak"] = {
438728,
},
["[DNT] - Radiation Cloud Visual"] = {
439581,
},
["Blood Ritual"] = {
446660,
446662,
},
["Test - Duel Talent - Activate Group 1"] = {
445462,
},
["Test - Duel Talent - Activate Group 2"] = {
445463,
},
["Fire Patch"] = {
445578,
469623,
},
["Costly Awakening"] = {
445868,
},
["Grace of the Dreamer"] = {
445871,
},
["[DNT] Vine Open"] = {
445985,
},
["[DNT] Animated Flame Spawn"] = {
446420,
},
["Rending Cleave"] = {
446666,
},
["Blood Power"] = {
446667,
},
["Vein Slash"] = {
446668,
},
["Gushing Wounds"] = {
446670,
},
["Blood Obedience"] = {
446671,
},
["Blood-crazed Sprint"] = {
446673,
},
["[DNT] Morphaz Death Phase"] = {
446898,
},
["[DNT] Nightmare Vines - Spawn Visual Dummy Spell"] = {
447106,
},
["Shrine of the Watcher"] = {
449005,
},
["Dream Converter"] = {
449200,
},
["Fiery Strength"] = {
449932,
},
["[DNT] Beatdown"] = {
453343,
453344,
},
["Summon Zotl"] = {
458987,
},
["Spiritstorm"] = {
460249,
},
["Conjure Flame"] = {
462619,
},
["Ash and Cinder"] = {
460894,
},
["Smoldering Shackles"] = {
461020,
},
["Scorching Fetters"] = {
461057,
461058,
},
["Magma Pool"] = {
461138,
},
["Idol of Exsanguination (Bear)"] = {
461305,
},
["Idol of the Grove"] = {
461307,
},
["Summon Siopi"] = {
463365,
},
["[DNT] Complete Syndicate Gossip"] = {
464645,
},
["Molten to the Core"] = {
465404,
},
["Summon Estelenn"] = {
466072,
},
["Despawn Estelenn"] = {
467030,
},
["Roll Over!"] = {
468598,
},
["Demonic Destruction"] = {
1219267,
1219269,
},
["Silithid Darter"] = {
468751,
},
["Summoning"] = {
1278940,
},
["Despawn Silithid Darter"] = {
469023,
},
["DNT"] = {
470124,
470856,
},
["Caustic Emanations"] = {
1215498,
},
["Burning Conduit"] = {
1218499,
},
["Controller"] = {
1219670,
},
["Torment's Illusion"] = {
1221135,
},
["Portal"] = {
1232227,
1232232,
1242069,
1303218,
},
["[DNT] Spider Webs"] = {
1221137,
},
["[DNT] Aprentice Death"] = {
1221331,
},
["Subjugated"] = {
1221379,
1223716,
},
["Empower Military Quarter"] = {
1221448,
1221451,
},
["Empower Construct Quarter"] = {
1221455,
1221456,
},
["Empower Arachnid Quarter"] = {
1221465,
},
["Empower Plague Quarter"] = {
1221469,
1221470,
},
["Informed"] = {
1223974,
},
["Freed!"] = {
1223982,
},
["Enter the Emerald Dream"] = {
1224067,
},
["Ruins Near Xavian"] = {
1224102,
},
["Cremation"] = {
1228083,
},
["Molten Remnant"] = {
1231001,
},
["En Garde!"] = {
1231266,
},
["Conundrum"] = {
1231657,
1231662,
1231663,
},
["[DNT] Portal"] = {
1235104,
},
["Scorned by the Light"] = {
1240329,
},
["Stock Crate"] = {
1308117,
},
["DNT Kill Credit"] = {
1248187,
1282185,
1288184,
},
["Eclipse Landing"] = {
1250535,
},
["Elemental Campfire area"] = {
1251381,
},
["Head Scratcher area"] = {
1253106,
},
["(DNT) Coin Area Trigger"] = {
1254358,
1254360,
1254362,
1254364,
1254365,
1254368,
1254369,
1254372,
1254375,
},
["Stray Mana"] = {
1259125,
},
["Aggro Area"] = {
1260041,
},
["Eyes Test [DNT]"] = {
1264419,
},
["Mod Scale 90-110%"] = {
1264628,
},
["Assimilation"] = {
1269526,
},
["[DNT] Dummy Gossip Spell"] = {
1286504,
},
["Rock Throw"] = {
1289277,
},
["Break All Equipment"] = {
1290202,
},
["Legacy Reputation Reward"] = {
1293107,
1324722,
},
["Black Hole"] = {
1293990,
},
["Test Spell"] = {
1295286,
},
["Glance Tooltip Hint"] = {
1302929,
},
["[DNT] Tarantula Egg Quest Credit"] = {
1309544,
},
["Flamebreak Talisman"] = {
1309678,
},
["Legacy Reputation Reward (Hardcore placeholder)"] = {
1316990,
},
["[DNT] Disarm"] = {
1323995,
},
["Umbral Pull"] = {
1331006,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
