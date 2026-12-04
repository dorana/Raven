local _, database = ...
if database.expansion ~= "Forever" or database.spellDataLoaded then return end

local spells = {
["Polymorph"] = {
118,
12824,
12825,
12826,
29124,
},
["Slow"] = {
11436,
13747,
18972,
19137,
22356,
24415,
1236220,
1240686,
1303350,
},
["Khadgar's Unlocking"] = {
10165,
10166,
},
["Dispel Magic"] = {
19476,
21076,
},
["Arcane Burst"] = {
568,
},
["Conjure Food"] = {
10144,
10145,
},
["Dampen Magic"] = {
8450,
8451,
10173,
10174,
},
["Rejuvenation"] = {
28722,
28723,
28724,
1219706,
1219707,
1219708,
},
["Regeneration"] = {
401417,
456485,
},
["Invisibility"] = {
23452,
1227700,
},
["Amplify Magic"] = {
8455,
10169,
10170,
},
["Hunter's Mark"] = {
1130,
14323,
14324,
14325,
1213268,
},
["Arcane Explosion"] = {
1449,
1300992,
8437,
8438,
8439,
9433,
10201,
10202,
11975,
13745,
15253,
15453,
19712,
21073,
22271,
22460,
22938,
23413,
25679,
26192,
26643,
27989,
28450,
30096,
368186,
441454,
449907,
1231648,
1235421,
1241325,
1242252,
1294442,
1304398,
},
["Arcane Intellect"] = {
10156,
10157,
16876,
364161,
},
["Mana Shield"] = {
1463,
8494,
8495,
10191,
10192,
10193,
17740,
17741,
412116,
412118,
412120,
412121,
412122,
412123,
},
["Volley"] = {
1510,
14294,
14295,
22908,
1279715,
1279719,
1279721,
},
["Flare"] = {
1543,
1279692,
},
["Enrage"] = {
3019,
},
["Vanish"] = {
24699,
24700,
1234595,
},
["Resurrection"] = {
1294281,
},
["Counterspell"] = {
15122,
19715,
20537,
20788,
1233255,
},
["Speed"] = {
23451,
23978,
1286345,
},
["Multi-Shot"] = {
14443,
18651,
20735,
21390,
1286183,
},
["Remove Curse"] = {
15729,
30281,
},
["Starfire"] = {
2912,
8949,
8950,
8951,
9875,
9876,
21668,
463285,
},
["Arcane Shot"] = {
3044,
14281,
14282,
14283,
14284,
14285,
14286,
14287,
},
["Rapid Fire"] = {
3045,
},
["Conjure Mana Jade"] = {
3552,
},
["Teleport: Stormwind"] = {
3561,
},
["Teleport: Ironforge"] = {
3562,
},
["Teleport: Undercity"] = {
3563,
},
["Teleport: Darnassus"] = {
3565,
},
["Teleport: Thunder Bluff"] = {
3566,
},
["Teleport: Orgrimmar"] = {
3567,
},
["Summon Spirit of Old"] = {
3652,
},
["Teleport"] = {
20682,
},
["Concussive Shot"] = {
5116,
17174,
22914,
27634,
1236191,
},
["Drain Mana"] = {
17008,
17243,
17682,
},
["Arcane Missiles"] = {
7269,
7270,
8416,
8417,
8418,
8419,
10211,
10212,
10273,
10274,
15735,
15736,
15790,
15791,
22272,
22273,
25346,
31751,
1303498,
1303499,
},
["Healing Touch"] = {
28848,
},
["Conjure Water"] = {
10138,
10139,
10140,
},
["Mage Armor"] = {
6117,
22782,
22783,
},
["Eagle Eye"] = {
6197,
},
["Decisive Strike"] = {
455987,
455989,
457191,
457612,
461330,
},
["Silence"] = {
1224125,
},
["Polymorphic Ray"] = {
6965,
},
["Expose Weakness"] = {
23577,
23578,
},
["Arcane Missile"] = {
7268,
1308937,
},
["Recombobulate"] = {
27677,
},
["Lesser Healing Wave"] = {
28850,
},
["Enlarge"] = {
24109,
},
["Moonfire"] = {
8927,
8928,
8929,
9833,
9834,
9835,
15798,
20690,
21669,
22206,
23380,
24957,
27737,
429823,
1280468,
1316474,
1323651,
1331079,
},
["Conjure Mana Citrine"] = {
10053,
},
["Conjure Mana Ruby"] = {
10054,
},
["Greater Invisibility"] = {
10228,
16380,
},
["Starshards"] = {
10797,
19296,
19299,
19302,
19303,
19304,
19305,
22822,
22823,
27636,
},
["Arcane Blast"] = {
10833,
16067,
22893,
22920,
22940,
24857,
42896,
400573,
400574,
400586,
1214029,
1239696,
1239697,
1239699,
1239700,
1300176,
1300177,
},
["Arcane Subtlety"] = {
11210,
},
["Arcane Concentration"] = {
11213,
},
["Arcane Focus"] = {
11222,
17633,
},
["Arcane Mind"] = {
11232,
},
["Portal: Ironforge"] = {
11416,
},
["Portal: Orgrimmar"] = {
11417,
},
["Portal: Undercity"] = {
11418,
},
["Portal: Darnassus"] = {
11419,
},
["Portal: Thunder Bluff"] = {
11420,
},
["Hex"] = {
457326,
},
["Arcane Power"] = {
12042,
},
["Evocation"] = {
12051,
1303599,
},
["Clearcasting"] = {
12536,
16246,
},
["Enlightenment"] = {
412324,
412325,
412326,
},
["Polymorph Heal Effect"] = {
12939,
},
["Grow"] = {
16711,
24244,
1266369,
},
["Fire and Arcane Reflect"] = {
13022,
},
["Malfunction"] = {
1241329,
},
["Precision"] = {
29438,
},
["AOD"] = {
13716,
},
["Arcane Bolt"] = {
13748,
13901,
15124,
15230,
15254,
15451,
15979,
20720,
20829,
25055,
1240682,
1241506,
1327506,
},
["Adrenaline Rush"] = {
28753,
},
["Princess Summons Portal"] = {
13912,
},
["Distracting Shot"] = {
14274,
15629,
15630,
15631,
15632,
20736,
},
["Summon"] = {
22995,
},
["Moonflare"] = {
15788,
},
["Summon Blackhand Veteran"] = {
15792,
},
["Summon Blackhand Dreadweaver"] = {
15794,
},
["Nefarius Attack 000"] = {
16070,
},
["Chromatic Chaos"] = {
16337,
},
["Charged Arcane Bolt"] = {
16570,
},
["Curse of Shahram"] = {
16597,
},
["Will of Shahram"] = {
16598,
},
["Blessing of Shahram"] = {
16599,
},
["Might of Shahram"] = {
16600,
},
["Fist of Shahram"] = {
16601,
},
["Shahram"] = {
16604,
16606,
},
["Special Brew"] = {
16712,
},
["Ghostly"] = {
16713,
440072,
441739,
1238358,
},
["Devour Magic"] = {
17012,
},
["Resist Arcane"] = {
17175,
},
["Summon Illusory Wraith"] = {
17231,
},
["Summon Crimson Rifleman"] = {
17279,
},
["Domination"] = {
17405,
1222581,
},
["Slavedriver's Cane"] = {
17494,
},
["Arcane Protection"] = {
21892,
},
["Decrease Mana Cost - Arcane"] = {
17915,
},
["Scarlet Illusion"] = {
17961,
},
["Resist All"] = {
18114,
},
["Curse of the Vengeful Centaur"] = {
18159,
},
["Strength of Arko'narin"] = {
18163,
},
["Increased Mana Regen"] = {
18378,
18379,
20959,
21359,
21360,
21361,
21362,
21363,
21364,
21365,
21366,
21618,
21619,
21620,
21621,
21622,
21623,
21624,
21625,
21626,
21627,
21628,
21629,
21630,
21631,
21632,
21633,
21634,
21635,
21636,
21637,
21638,
21639,
21640,
21641,
21642,
21643,
21644,
23212,
23795,
25114,
25115,
26647,
},
["Dismounting Blast"] = {
18396,
},
["Counterspell - Silenced"] = {
18469,
1329552,
},
["Curse of Hakkar"] = {
18502,
},
["Teleport: Moonglade"] = {
18960,
},
["Onyxia Scale Cloak"] = {
22684,
},
["Trueshot Aura"] = {
19506,
20905,
20906,
1299346,
1299348,
},
["Shadow and Frost Reflect"] = {
19595,
},
["Shazzrah's Curse"] = {
19713,
461343,
465194,
465195,
},
["Deaden Magic"] = {
19714,
},
["Arcane Bomb"] = {
462664,
466283,
},
["Summon Blackwing Legionnaires"] = {
19824,
},
["Summon Guardian of Nefarian"] = {
19829,
},
["Summon Onyxian Whelps"] = {
20171,
},
["Magic Reflection"] = {
20223,
20619,
},
["Starfall"] = {
20687,
26540,
429820,
439748,
439753,
439755,
439756,
449431,
457847,
1213250,
1271759,
1271898,
1286114,
1288390,
1294725,
1294728,
1300361,
},
["Power Shield 500"] = {
20705,
},
["Sand Breath"] = {
20716,
20717,
},
["Thorns Dmg +3"] = {
20886,
},
["Thorns Dmg +2"] = {
20887,
},
["Thorns Dmg +1"] = {
20888,
},
["Thorns Dmg +4"] = {
20889,
},
["Twisted Reflection"] = {
21063,
},
["Damage Shield"] = {
21075,
},
["Improved Arcane Intellect"] = {
21088,
},
["Retributive Smite"] = {
21091,
},
["Improved Fortitude"] = {
21093,
},
["Will of Ragnaros"] = {
21134,
},
["Arcane Vacuum"] = {
21147,
},
["Dummy Nuke"] = {
21912,
},
["Gizlock's Dummy Despawn"] = {
21934,
},
["Mark of the Chosen"] = {
21970,
},
["Netherwind Focus"] = {
22008,
},
["Elemental Shield"] = {
22277,
22278,
22279,
22280,
22281,
},
["Brood Power: Bronze"] = {
22642,
},
["Glowy (Red)"] = {
22518,
},
["Glowy (Blue)"] = {
22576,
},
["Glowy (Green)"] = {
22577,
463004,
},
["Glowy (Black)"] = {
22578,
},
["Glowy (Orange)"] = {
22579,
},
["Glowy (Yellow)"] = {
22580,
},
["Glowy (Purple)"] = {
22581,
},
["Call of Eskhandar"] = {
22648,
461990,
},
["Summon Eskhandar"] = {
22649,
463512,
},
["Arcane Elemental"] = {
22697,
},
["Summon Mana Bursts"] = {
22939,
},
["Portal of Immol'thar"] = {
22950,
},
["Gate of Shazzrah"] = {
23138,
23139,
461344,
},
["Brood Affliction: Bronze"] = {
23170,
},
["Time Stop"] = {
23171,
367699,
367701,
367719,
},
["Copy of Increased Mana Regen"] = {
23211,
},
["Time Lapse"] = {
23310,
23312,
},
["Wild Polymorph"] = {
23603,
402686,
},
["Arcane Detonation"] = {
23722,
467447,
},
["Will of Hakkar"] = {
24178,
},
["Servant of Hakkar DND"] = {
24184,
},
["Arcane Resistance"] = {
27540,
1215514,
},
["Pirate Costume"] = {
24708,
24709,
},
["Ninja Costume"] = {
24710,
24711,
},
["Leper Gnome Costume"] = {
24712,
24713,
},
["Trick"] = {
24753,
},
["Skeleton Costume"] = {
24723,
},
["Debilitate"] = {
1240750,
},
["Bat Costume"] = {
24732,
},
["Ghost Costume"] = {
24735,
24736,
},
["Wisp Costume"] = {
24740,
470868,
},
["Tricked or Treated"] = {
24755,
},
["Increased Mana Regen & Healing"] = {
25116,
},
["Arcane Eruption"] = {
25672,
},
["Summon Mana Fiend"] = {
25681,
25682,
25683,
},
["Summon Mana Fiends"] = {
25684,
},
["Mystical Disjunction"] = {
25768,
},
["Spell Blasting"] = {
25907,
1214279,
},
["Deserter"] = {
26013,
},
["Burrow"] = {
26381,
},
["Whisperings of C'Thun"] = {
26195,
26197,
26198,
26258,
26259,
},
["Copy of Moonfire"] = {
26386,
},
["Glowy (NoColor)"] = {
26388,
26390,
},
["Holiday - Lunar Teleport Cap: Stormwind"] = {
26406,
},
["Holiday - Lunar Teleport Cap: Ironforge"] = {
26408,
},
["Holiday - Lunar Teleport Cap: Darnassus"] = {
26409,
},
["Holiday - Lunar Teleport Cap: Undercity"] = {
26410,
},
["Holiday - Lunar Teleport Cap: Thunderbluff"] = {
26412,
},
["Holiday - Lunar Teleport Cap: Orgrimmar"] = {
26414,
},
["Holiday - Teleport: Moonglade"] = {
26448,
},
["Holiday - Lunar Teleport: Darnassus"] = {
26450,
},
["Holiday - Teleport: Moonglade (self)"] = {
26451,
},
["Holiday - Lunar Teleport: Ironforge"] = {
26452,
},
["Holiday - Lunar Teleport: Orgrimmar"] = {
26453,
},
["Holiday - Lunar Teleport: Stormwind"] = {
26454,
},
["Holiday - Lunar Teleport: Thunderbluff"] = {
26455,
},
["Holiday - Lunar Teleport: Undercity"] = {
26456,
},
["Mana Reduction 3%"] = {
27514,
},
["Chromatic Infusion"] = {
27675,
},
["The Furious Storm"] = {
449934,
},
["Surging Mana"] = {
27777,
},
["Nature's Bounty"] = {
27782,
27783,
27784,
27798,
},
["Copy of Portal: Undercity"] = {
28146,
},
["Polymorph Backfire"] = {
28406,
},
["Ghost Vision"] = {
28469,
},
["Harvest Soul"] = {
28679,
},
["Widow's Embrace"] = {
28732,
},
["Not There"] = {
28762,
},
["Transformed"] = {
29001,
29002,
29003,
},
["Glowy (iCoke Promotion)"] = {
29042,
},
["Master of Elements"] = {
29077,
},
["Dummy Stoneskin"] = {
29154,
},
["Magic Absorption"] = {
29441,
},
["You're a Zombie!"] = {
43869,
},
["Ride Vehicle"] = {
57346,
438487,
1251232,
},
["Zombie Dies"] = {
61454,
},
["Bronze Breath"] = {
366995,
367001,
367004,
367009,
},
["Temporal Acceleration"] = {
367756,
367792,
},
["Bronze Bolt"] = {
367788,
367795,
367796,
},
["Arcane Rot"] = {
370099,
},
["Illusionary Shatter"] = {
370148,
1214777,
1214871,
},
["Rune of Fortune"] = {
370603,
384135,
},
["Missile Barrage"] = {
400589,
467409,
1326083,
},
["Arcane Barrage"] = {
400610,
},
["Temporal Beacon"] = {
400735,
},
["Chronomantic Healing"] = {
401405,
433455,
},
["Rapid Regeneration"] = {
401460,
},
["Rewind Time"] = {
401462,
},
["Living Flame"] = {
401556,
401558,
},
["Polymorph Cured"] = {
402010,
418334,
},
["Chaos Bolt"] = {
403629,
},
["Depth Charge"] = {
403680,
403683,
404805,
404806,
},
["Eclipse"] = {
408248,
},
["Dreamstate"] = {
408258,
},
["Corpse Exploded"] = {
409423,
},
["Shoddy Camouflage"] = {
411993,
},
["Remove Greater Curse"] = {
412113,
},
["Mass Regeneration"] = {
412510,
},
["Spellfrost Bolt"] = {
412532,
},
["Attuned"] = {
1259691,
},
["Lunar Stone Hit By Moonfire"] = {
415003,
},
["Unpowered"] = {
415004,
},
["Powered"] = {
415005,
},
["Starsurge"] = {
417157,
1280472,
},
["Glowy (Red Black Eyes)"] = {
420710,
},
["Desert Mirage"] = {
420818,
},
["Mirage"] = {
420825,
1231629,
1231633,
},
["Mirage Blink"] = {
420843,
},
["Path of no Steps"] = {
421063,
421084,
},
["Arcane Surge"] = {
425124,
},
["Chronostatic Preservation"] = {
436516,
436517,
443369,
},
["Blinked"] = {
428865,
},
["Balefire Bolt"] = {
428878,
},
["Temporal Anomaly"] = {
428885,
428888,
428895,
},
["Shifting Scale Talisman"] = {
429340,
},
["Increased Mana Regen and Spell Hit"] = {
430406,
},
["Tangled Causality"] = {
432069,
},
["Dismantle"] = {
435467,
442206,
},
["Conjure Comprehension Charms"] = {
435849,
},
["Tigerblood Talisman"] = {
436377,
},
["Defense Protocol: Goodbye"] = {
436534,
},
["Mech Pilot Transform (Red)"] = {
438505,
},
["Mech Pilot Transform (Blue)"] = {
438602,
},
["Mech Pilot Transform (Green)"] = {
438603,
},
["Mech Pilot Transform (Gray)"] = {
438604,
},
["Conjure Ocean Water"] = {
443635,
},
["Prismatic Shell"] = {
445801,
},
["Blinkmissile"] = {
448809,
},
["Roar of the Dream"] = {
446706,
},
["Revitalizing Waters"] = {
446783,
446785,
446786,
446792,
},
["Dispel Shadows (DNT)"] = {
449010,
},
["Sudden Insight"] = {
450554,
},
["Thunder Stomp"] = {
455991,
457614,
459290,
},
["Crescent Smash"] = {
455994,
457613,
461352,
},
["Selfless"] = {
456399,
},
["Epoch's End"] = {
456463,
1234320,
},
["Melting Faces"] = {
456549,
},
["Destructor's Devastation"] = {
461761,
462160,
462222,
462224,
462225,
462226,
},
["Nether Nova"] = {
460401,
},
["Core Hound's Call"] = {
461267,
},
["S03 - Item - T2- Druid - Restoration 2P Bonus"] = {
467099,
},
["Arcane Insight"] = {
467404,
},
["Unmaking the Simulacrum"] = {
468466,
},
["Echoes of Betrayal"] = {
468784,
},
["Summoning"] = {
1221575,
},
["DNT"] = {
1302207,
1305122,
1305137,
1307660,
1307667,
1308019,
1309013,
1321337,
1321339,
1321343,
},
["Chronosalvage"] = {
1218699,
},
["Spectral Fangs"] = {
1220836,
},
["Cursed Webbing"] = {
1220843,
1220844,
1220845,
},
["Portal"] = {
1221051,
},
["Enchanted Flare"] = {
1221416,
},
["Soporific Strike"] = {
1231614,
},
["Soporific"] = {
1231616,
},
["Ambition"] = {
1232043,
},
["Lethal Convergence"] = {
1232244,
},
["Drain Vitality"] = {
1240738,
},
["Expelling Mana"] = {
1240921,
1240938,
},
["Arcane Cascade"] = {
1241359,
},
["Focal Blast"] = {
1241501,
1241514,
},
["Bounding Mana"] = {
1241515,
1241523,
1241524,
},
["Arcane Ward"] = {
1241695,
},
["Transfusion"] = {
1242163,
},
["Eternal Power"] = {
1249119,
},
["Sanctuary of the Shen'dorei"] = {
1253151,
},
["Foul Breath"] = {
1253722,
},
["Allstrike"] = {
1256138,
1256139,
1256140,
1256141,
1256142,
1256143,
1256144,
1256145,
1256146,
1256147,
1256148,
},
["Saving Fillion Flamebreeze"] = {
1258428,
1258429,
1258446,
},
["Mana Eruption"] = {
1259243,
},
["Mana Coalescence"] = {
1259246,
},
["Read Leyline"] = {
1259705,
},
["Carry Stag"] = {
1260626,
1260639,
1260686,
},
["Siphoned Mana"] = {
1263284,
},
["Mana Burst"] = {
1263333,
},
["Ancient Power"] = {
1265634,
},
["Swelled with Power"] = {
1269428,
},
["Portal: Valanaar"] = {
1269466,
},
["Lunar Fire"] = {
1270650,
},
["Lunar Decay"] = {
1270803,
},
["Lunar Expulsion"] = {
1270830,
},
["Energized"] = {
1270842,
},
["Lunar Venting"] = {
1271100,
},
["Lunar Mark"] = {
1271351,
1294888,
},
["Collapsing Star"] = {
1271357,
1271414,
},
["Astral Bulwark"] = {
1271632,
},
["Arcane Wrath"] = {
1280471,
1326079,
1326080,
1326081,
1326082,
},
["Lunar Call"] = {
1280530,
},
["Lunar Trace"] = {
1280533,
},
["Lunar Strike"] = {
1280540,
},
["Royal Mandate"] = {
1288015,
1288016,
1288020,
1288021,
1288024,
},
["Umbral Bulwark"] = {
1288387,
},
["Lunar Cascade"] = {
1288388,
1294848,
},
["Lunar Bombardment"] = {
1288389,
1288391,
1288392,
},
["Lucent Beam"] = {
1288490,
1300821,
},
["Astral Weakness"] = {
1289131,
},
["Arcane Portal"] = {
1290875,
},
["Aviana's Blessing of the Feather"] = {
1292399,
},
["Archmagister's Perception"] = {
1293736,
},
["Shader"] = {
1293760,
},
["Guard"] = {
1294331,
},
["Aviation Survival Kit"] = {
1294674,
},
["Lunar Suffusion"] = {
1294683,
1294684,
1300678,
},
["Umbral Suffusion"] = {
1294690,
},
["Eye of Influence"] = {
1297082,
},
["Teleport: Dalaran"] = {
1297659,
1308652,
},
["[DNT] TEST - DELETE - Increased Mana Regen"] = {
1297685,
},
["Many"] = {
1298533,
},
["Glowy (Undead Warhorse)"] = {
1298750,
},
["Wit's End"] = {
1300140,
},
["Moonshadow"] = {
1300438,
},
["Lunar Effusion"] = {
1300844,
1300846,
},
["Lunar Saturation"] = {
1300875,
},
["Tapped Mind"] = {
1302206,
},
["Force Imbued"] = {
1302247,
},
["Carved Mind"] = {
1302342,
},
["Forbidden Magic"] = {
1302360,
},
["Summon Manaling"] = {
1304455,
},
["Astraea's Promise UNUSED"] = {
1306691,
},
["Lunar Rage"] = {
1306794,
1306811,
},
["Prism of Duality"] = {
1308132,
},
["Summon Arcane Companion"] = {
1267189,
},
["Passive DoT"] = {
1315859,
},
["Mod Creature Spell Hit Chance"] = {
1319206,
},
["Waxing Moon"] = {
1319378,
},
["Mod Creature Haste"] = {
1319446,
},
["Mana Void"] = {
1324282,
},
["Arcane Jaunt"] = {
1324306,
},
["Parrotmorph"] = {
1300996,
},
["Arcane Fury"] = {
1301001,
},
["Summon Arcane Wraith"] = {
1301011,
},
["Shrunk"] = {
1301019,
},
["Keelhauler's Curse"] = {
1301023,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
