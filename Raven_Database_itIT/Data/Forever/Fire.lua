local _, database = ...
if database.expansion ~= "Forever" or database.spellDataLoaded then return end

local spells = {
["Fireball"] = {
1283086,
8400,
8401,
8402,
9053,
9487,
9488,
10148,
10149,
10150,
10151,
11839,
11921,
11985,
12466,
13140,
13375,
14034,
15228,
15242,
15536,
15665,
16101,
16412,
16788,
17290,
18105,
18108,
18392,
19391,
19816,
20420,
20678,
20692,
20714,
20793,
20797,
20808,
20811,
20815,
20823,
21072,
21402,
21549,
22088,
23024,
23411,
24374,
24611,
447546,
1220408,
1231200,
1232762,
1236172,
1244960,
1248131,
1260424,
1261320,
1263473,
1305748,
},
["Fire Shield"] = {
134,
2947,
8316,
8317,
11351,
11770,
11771,
11966,
11968,
13376,
13377,
18268,
18968,
19626,
19627,
},
["Fire Shield II"] = {
184,
},
["Walk of Fire Trigger (DNC)"] = {
269,
},
["Immolate"] = {
348,
9034,
9275,
11665,
11667,
11668,
11962,
11984,
12742,
15505,
15506,
15570,
15661,
15732,
15733,
17883,
18542,
20294,
20787,
20800,
20826,
1219425,
1235317,
1282590,
},
["Molten Blast"] = {
15040,
15095,
425339,
},
["Fire Resistance"] = {
27533,
28765,
1215509,
},
["Fire Ward"] = {
8457,
8458,
10223,
10225,
15041,
412214,
412218,
412230,
412231,
412232,
},
["Drain Life"] = {
462221,
},
["Firebolt II"] = {
690,
},
["Summon Voidwalker"] = {
1322007,
},
["Firebolt"] = {
701,
3110,
7799,
7800,
7801,
7802,
9057,
11762,
11763,
14103,
15592,
15598,
18083,
18186,
18187,
20801,
469370,
},
["Hellfire"] = {
711,
1949,
11683,
11684,
},
["Firestaff"] = {
749,
},
["Firestaff II"] = {
753,
},
["Fire Elemental"] = {
895,
},
["Lesser Firestone Effect"] = {
1054,
},
["Firebolt III"] = {
1084,
},
["Firebolt IV"] = {
1096,
},
["Inferno"] = {
19698,
22699,
364838,
461088,
461111,
1220927,
},
["Hellfire II"] = {
1124,
},
["Resist Fire"] = {
15123,
},
["Arcane Spirit II"] = {
1450,
},
["Arcane Spirit III"] = {
1451,
},
["Arcane Spirit IV"] = {
1452,
},
["Arcane Spirit V"] = {
1453,
},
["Flare"] = {
462482,
462542,
462545,
462547,
},
["Firestaff III"] = {
1920,
},
["Firestaff IV"] = {
1921,
},
["Firestaff V"] = {
1922,
},
["Searing Totem"] = {
3599,
6363,
6364,
6365,
10437,
10438,
},
["FIRESTAFF (DND)"] = {
2110,
},
["Flamestrike"] = {
8422,
8423,
10215,
10216,
11829,
12468,
16102,
16419,
18399,
18818,
20296,
20794,
20813,
20827,
22275,
24612,
30091,
447547,
1279983,
1279985,
1279987,
1279988,
1279989,
1279990,
1314281,
},
["Fire Blast"] = {
8412,
8413,
10197,
10199,
13339,
13340,
13341,
13342,
13374,
14145,
15573,
15574,
16144,
20623,
20679,
20795,
20832,
25028,
400616,
400618,
400619,
400620,
400621,
400622,
400623,
1213317,
},
["Divine Strike"] = {
1231493,
},
["Fire Shield III"] = {
2601,
},
["Fire Shield IV"] = {
2602,
},
["Damage 100 (TEST)"] = {
2653,
},
["Scorch"] = {
2948,
8444,
8445,
8446,
10205,
10206,
10207,
13878,
15241,
17195,
},
["Hellfire III"] = {
2951,
},
["Fire Shot"] = {
3011,
6979,
6980,
},
["Fire Shield Effect"] = {
3052,
},
["Fire Shield Effect II"] = {
3053,
},
["Fire Shield Effect III"] = {
3054,
},
["Fire Shield Effect IV"] = {
3055,
},
["Kev"] = {
3121,
},
["Sapper Explode"] = {
3204,
},
["Ignite"] = {
3261,
412538,
412545,
1234540,
},
["Flame Lash"] = {
3356,
18543,
18958,
27655,
462386,
},
["Torch Burst"] = {
3602,
},
["Attack"] = {
3606,
6350,
6351,
6352,
10435,
10436,
15037,
22048,
446358,
},
["Syndicate Bomb"] = {
3718,
},
["Proximity Bomb Explode"] = {
3822,
},
["Coarse Dynamite"] = {
8333,
9002,
9003,
9004,
9009,
},
["Explosive Sheep"] = {
4050,
1236268,
},
["Detonation"] = {
4043,
9435,
11815,
25099,
436694,
1231313,
},
["Cannon Ball"] = {
4170,
},
["Immolation"] = {
4436,
12743,
12744,
19483,
20153,
460341,
1219389,
1222930,
1222931,
1222933,
},
["Rain of Fire"] = {
4629,
11677,
11678,
11990,
16005,
19474,
19717,
20754,
24669,
28794,
365100,
365128,
365188,
365196,
369330,
460692,
460698,
460699,
460700,
469990,
1213451,
1282380,
1282381,
1282383,
1282384,
1282385,
},
["Teleport"] = {
20534,
20618,
},
["Scorch Breath"] = {
5010,
},
["Living Flames"] = {
5113,
},
["Melt Ore"] = {
5159,
},
["Molten Metal"] = {
5213,
},
["Explosion"] = {
20038,
20476,
27745,
461099,
462401,
465155,
465727,
1220830,
1231607,
},
["Fanatic Blade Effect"] = {
5263,
},
["Searing Pain"] = {
5676,
17919,
17920,
17921,
17922,
17923,
},
["Torch Burn"] = {
5679,
},
["Fire Power"] = {
11124,
},
["Hellfire Effect"] = {
5857,
11681,
11682,
},
["Southsea Cannon Fire"] = {
6252,
},
["Torch Toss"] = {
6257,
},
["Fiery Enchantment"] = {
6295,
},
["Fiery Blaze"] = {
6297,
},
["Flame Burst"] = {
6305,
464558,
},
["Polymorphic Explosion"] = {
6345,
},
["Soul Fire"] = {
6353,
17924,
},
["Create Firestone"] = {
6366,
17951,
17952,
17953,
},
["Ashcrombe's Teleport"] = {
6422,
15742,
},
["Skeletal Miner Explode"] = {
6469,
},
["LeCraft Test Spell"] = {
6560,
},
["Decisive Strike"] = {
455987,
455989,
457191,
457612,
461330,
},
["Wagon Explode"] = {
6636,
},
["Piercing Shot"] = {
6685,
},
["Flame Spike"] = {
6725,
8814,
},
["Silence"] = {
1224125,
},
["Explosive Shot"] = {
15495,
1213269,
},
["Barrel Explode"] = {
7082,
},
["Flame Blast"] = {
7101,
},
["Fire Protection"] = {
7230,
7231,
7232,
7234,
},
["Immolate Cumulative (TEST)"] = {
7288,
},
["Fire's Glow"] = {
1233832,
1233842,
1234862,
1234864,
1236879,
},
["Deadmines Dynamite"] = {
7395,
},
["Explode"] = {
25698,
25699,
26059,
},
["Fire Strike"] = {
7712,
7714,
7715,
7716,
7717,
7718,
7719,
436445,
468167,
468169,
},
["Inferno Shell"] = {
7739,
},
["Flameblade"] = {
7806,
7807,
7808,
},
["Gift of Ragnaros"] = {
7891,
},
["Exploding Shot"] = {
7896,
},
["Flames"] = {
7897,
12796,
15643,
19628,
29115,
1252794,
},
["heat"] = {
7902,
},
["Throw Dynamite"] = {
7978,
1291692,
1236269,
1294260,
},
["Area Burn"] = {
8000,
},
["Flametongue Weapon"] = {
8024,
8027,
8030,
16339,
16341,
16342,
461634,
},
["Flametongue Weapon Proc"] = {
8026,
8028,
8029,
10445,
16343,
16344,
},
["Flame Shock"] = {
8050,
8052,
8053,
10447,
10448,
13729,
15039,
15096,
15616,
16804,
22423,
23038,
1213482,
1222942,
1226963,
1226972,
1245956,
1248000,
},
["Frost Resistance Totem"] = {
8181,
10478,
10479,
},
["Magma Totem"] = {
8187,
8190,
10579,
10580,
10581,
10585,
10586,
10587,
},
["Magma Totem Passive"] = {
8188,
10582,
10583,
10584,
},
["Flametongue Totem"] = {
8227,
8230,
8249,
8250,
10521,
10526,
15036,
16387,
},
["Flametongue Totem Proc"] = {
8248,
8253,
10523,
16389,
},
["Lava Spout Totem"] = {
8264,
8265,
1302351,
1302352,
},
["Lava Spout Totem Passive"] = {
8266,
},
["Ez-Thro Dynamite Backfire"] = {
8332,
23001,
},
["Fire Nova"] = {
8349,
8350,
8351,
8443,
8502,
8503,
8504,
8505,
8506,
8507,
8508,
8509,
11306,
11307,
11308,
11309,
11310,
11311,
11312,
11313,
11969,
11970,
12470,
16079,
16635,
17366,
18432,
20203,
20602,
23462,
26073,
408341,
408342,
408343,
408344,
408345,
408423,
408424,
408426,
408427,
408428,
461702,
1248008,
},
["Burning Tenacity"] = {
8383,
},
["Large Seaforium Backfire"] = {
8510,
},
["Small Seaforium Backfire"] = {
8511,
},
["Dynamite"] = {
8800,
},
["Bomb"] = {
8858,
9143,
22334,
1318061,
},
["Flame Breath"] = {
8873,
9573,
16390,
16396,
17294,
18435,
20712,
23461,
},
["Rocket Boots Malfunction"] = {
8893,
},
["Amplify Flames"] = {
9482,
},
["Searing Flames"] = {
9552,
},
["Flame Buffet"] = {
9574,
9658,
10452,
16168,
16536,
22433,
22713,
23341,
25651,
25668,
},
["Self Detonation"] = {
9575,
},
["Defias Tower II"] = {
9773,
},
["Defias Tower III"] = {
9779,
},
["Self Destruct"] = {
9874,
9879,
},
["Flametongue Attack"] = {
10444,
16368,
29469,
29470,
},
["Implosion"] = {
10451,
},
["Flame Spray"] = {
10733,
441449,
},
["Soul Shatter"] = {
10771,
},
["Flames of Chaos"] = {
10854,
},
["Summon Embers"] = {
10869,
},
["Summon Burning Servant"] = {
10870,
},
["Flamespit"] = {
11021,
},
["Accelerant"] = {
11069,
},
["Burning Soul"] = {
11083,
},
["Flame Throwing"] = {
11100,
},
["Impact"] = {
11103,
12355,
1239832,
},
["Blast Wave"] = {
11113,
1291176,
13019,
13020,
13021,
15091,
15744,
16046,
17145,
17277,
20229,
22424,
23039,
23113,
23331,
25049,
30092,
469161,
1231538,
1235318,
},
["Critical Mass"] = {
11115,
},
["Combustion"] = {
11129,
28682,
},
["Pyroblast"] = {
11366,
12505,
12522,
12523,
12524,
12525,
12526,
17273,
17274,
18809,
20228,
24995,
434443,
460858,
460860,
1236173,
1236291,
},
["Roach Shift"] = {
11391,
},
["TWEEP"] = {
11481,
},
["Fireball Volley"] = {
11988,
11989,
15243,
15285,
16250,
17203,
22425,
23512,
364895,
462398,
464592,
1222546,
1269457,
},
["Breath of Fire"] = {
12278,
},
["Flame of Hakkar"] = {
12354,
},
["Goblin Mortar"] = {
13238,
},
["Goblin Rocket Helmet"] = {
13821,
},
["Helboar"] = {
12896,
},
["Smoke Aura Visual"] = {
12898,
},
["Goblin Dragon Gun"] = {
13184,
13466,
13479,
21833,
21910,
22739,
22741,
27603,
27604,
1236270,
1236271,
},
["Reload Explode"] = {
13239,
},
["Malfunction Explosion"] = {
13261,
},
["Malfunction"] = {
13319,
},
["Torch"] = {
13381,
13382,
23202,
},
["Jadefire"] = {
13578,
},
["Resistance - Fire"] = {
13652,
1248239,
},
["Immolation Trap"] = {
13795,
13797,
14298,
14299,
14300,
14301,
14302,
14303,
14304,
14305,
22910,
1213271,
1230613,
1230633,
1230639,
1230807,
},
["Explosive Trap"] = {
13812,
13813,
14314,
14315,
14316,
14317,
},
["Magma Splash"] = {
13879,
13880,
23378,
23379,
},
["Summon Spawn of Bael'Gar"] = {
13895,
},
["Fiery Weapon"] = {
13897,
},
["Fire Storm"] = {
13899,
},
["Fiery Burst"] = {
13900,
15668,
1294482,
},
["Burning Tar"] = {
14796,
14797,
},
["Holy Fire"] = {
17140,
17141,
17142,
18165,
18167,
23860,
},
["Scorching Totem"] = {
15038,
},
["Mark of Flames"] = {
15128,
25050,
1331324,
},
["Gout of Flame"] = {
15529,
15538,
},
["Flame Cannon"] = {
15575,
},
["Avatar of Flame"] = {
15636,
},
["Flame Attack Visual"] = {
15650,
},
["Flame Attack Visual Effect"] = {
15651,
},
["Flamecrack"] = {
15743,
},
["Moonflare Totem"] = {
15787,
},
["Moonflare"] = {
15789,
},
["Dragonbreath Chili"] = {
15851,
},
["Flame Buffet Totem"] = {
15867,
},
["Immolate Visual Passive"] = {
16003,
},
["Curse of the Firebrand"] = {
16071,
},
["Burning Ravaged Cadaver"] = {
16146,
},
["Burning Flesh"] = {
16147,
},
["Lava"] = {
16455,
1313252,
},
["Slime"] = {
16456,
},
["Stun Bomb"] = {
16497,
},
["Flame Wrath"] = {
16560,
461152,
461153,
},
["Flames of Shahram"] = {
16596,
},
["Flamebreak"] = {
16785,
},
["Conflagration"] = {
16805,
1310512,
16806,
19428,
23023,
461048,
461214,
461215,
461216,
461217,
463537,
},
["Crimson Fury"] = {
16843,
16844,
},
["Blaze"] = {
23972,
},
["Breath"] = {
17086,
17087,
17088,
17089,
17090,
17091,
17092,
17093,
17094,
17095,
17097,
18351,
18352,
18353,
18354,
18355,
18356,
18357,
18358,
18359,
18360,
18361,
18564,
18565,
18566,
18567,
18568,
18569,
18570,
18571,
18572,
18573,
18574,
18575,
18576,
18578,
18579,
18580,
18581,
18582,
18583,
18584,
18585,
18586,
18587,
18588,
18589,
18590,
18591,
18592,
18593,
18594,
18595,
18596,
18597,
18598,
18599,
18600,
18601,
18602,
18603,
18604,
18605,
18606,
18607,
18609,
18611,
18612,
18613,
18614,
18615,
18616,
18617,
18618,
18619,
18620,
18621,
18622,
18623,
18624,
18625,
18626,
18627,
18628,
21131,
21132,
21133,
21135,
21136,
21137,
21138,
21139,
22267,
22268,
1297588,
},
["Scald"] = {
17276,
},
["Cannon Fire"] = {
17278,
462361,
1228376,
1228460,
1228463,
1232829,
1233815,
1233834,
1239456,
},
["Burning Winds"] = {
17293,
},
["Bone Smelt"] = {
17445,
},
["Hand of Thaurissan"] = {
17492,
},
["Light On Fire"] = {
17667,
},
["Eruption"] = {
17731,
18804,
19497,
20527,
461342,
462388,
467194,
467195,
467199,
},
["Lesser Firestone Attack"] = {
17809,
},
["Decrease Mana Cost - Fire"] = {
17904,
},
["Firestone Attack"] = {
17933,
},
["Greater Firestone Attack"] = {
17934,
},
["Major Firestone Attack"] = {
17935,
},
["Firestone Effect"] = {
17936,
},
["Greater Firestone Effect"] = {
17940,
},
["Major Firestone Effect"] = {
17942,
},
["Conflagrate"] = {
17962,
18930,
18931,
18932,
1293817,
1293818,
},
["Pyroclasm"] = {
18073,
18093,
1293803,
},
["Apocalypse"] = {
18096,
},
["Aftermath"] = {
18118,
},
["Burning Adrenaline"] = {
18173,
23478,
23619,
23620,
23644,
24701,
367985,
367986,
367987,
368925,
467449,
469261,
},
["Cloak of Fire"] = {
18374,
},
["Overdrive"] = {
1308733,
},
["Burning Shadow"] = {
18789,
},
["Diablo"] = {
18874,
},
["Inferno Dummy Effect"] = {
18947,
},
["Panda"] = {
19231,
},
["Smokey's Explosion"] = {
19237,
},
["Lava Breath"] = {
19272,
21333,
444678,
444681,
},
["Cauterizing Flames"] = {
19366,
},
["Withering Heat"] = {
19367,
},
["Soul Burn"] = {
19393,
},
["Incinerate"] = {
23308,
23309,
412758,
429838,
462400,
1293812,
1293813,
},
["Magma Spit"] = {
19449,
19450,
460848,
461144,
461146,
},
["Magma Shackles"] = {
19496,
},
["Cone of Fire"] = {
19630,
},
["Melt Armor"] = {
19631,
460890,
},
["Fire Blossom"] = {
19637,
},
["Pyroclast Barrage"] = {
19641,
462395,
},
["Ignite Mana"] = {
19659,
19665,
},
["Elemental Fire"] = {
20564,
},
["Summon Ragnaros"] = {
19774,
},
["Inspire"] = {
19779,
},
["Hand of Ragnaros"] = {
19780,
},
["Flame Spear"] = {
19781,
461139,
461142,
461143,
461189,
1236884,
},
["Annihilate"] = {
19811,
},
["Fire Nova Visual"] = {
19823,
},
["Heal Ragnaros"] = {
19952,
},
["Engulfing Flames"] = {
20019,
20021,
},
["Explode Orb Effect"] = {
20037,
},
["Living Bomb"] = {
20475,
400613,
400614,
461090,
461105,
462402,
465725,
},
["Armageddon"] = {
20479,
461123,
461863,
},
["Massive Eruption"] = {
20483,
},
["Intense Heat"] = {
20532,
20533,
20676,
21155,
1309071,
1309072,
},
["Fun Bomb"] = {
20547,
},
["Magma Blast"] = {
20565,
},
["Wrath of Ragnaros"] = {
20566,
},
["Ragnaros Emerge"] = {
20568,
},
["Superheated Flames"] = {
20570,
},
["Searing Arrow"] = {
20688,
429821,
},
["Separation Anxiety"] = {
21095,
23492,
},
["Lava Burst"] = {
21158,
408490,
408491,
434523,
469320,
1238299,
1238300,
1238373,
1238376,
1326047,
},
["Stun Bomb Attack"] = {
21188,
},
["Melt Weapon"] = {
21387,
21388,
},
["Shredder Armor Melt"] = {
21559,
},
["Building Fire"] = {
21650,
},
["Lava Shield"] = {
21857,
21858,
},
["Testing Totem"] = {
22047,
},
["Testing Totem Passive"] = {
22049,
},
["Heated Ground"] = {
22191,
22192,
22193,
22194,
22195,
22196,
22197,
22198,
22199,
22200,
22201,
22202,
},
["Suppression Aura"] = {
22247,
367427,
},
["Brood Power: Red"] = {
22284,
22558,
},
["Brood Power: Black"] = {
22312,
22560,
},
["Aura of Flames"] = {
22436,
},
["Mark of Detonation"] = {
22438,
22439,
},
["Growing Flames"] = {
22442,
1275553,
},
["Land Mine Impact"] = {
22498,
},
["Shadow Flame"] = {
22972,
22975,
22976,
22977,
22978,
22979,
22980,
22981,
22982,
22983,
22984,
22985,
22986,
},
["Apo Mekhanes Theos"] = {
22694,
},
["Inferno Effect"] = {
22703,
},
["Fire Vulnerability"] = {
22959,
},
["Warming Flames"] = {
23040,
},
["Brood Affliction: Red"] = {
23155,
23168,
},
["Ritual Candle Aura"] = {
23226,
},
["Ignite Flesh"] = {
23315,
23316,
1234347,
},
["Corrupted Fire Nova Totem"] = {
23419,
},
["Transporter Malfunction"] = {
23449,
},
["Big Bonfire Damage"] = {
23485,
},
["scaler test"] = {
23618,
},
["Throw Liquid Fire"] = {
23970,
},
["Summon Liquid Fire"] = {
23971,
},
["Unstable Concoction"] = {
24024,
},
["Corrupted Blood"] = {
460770,
460771,
},
["Meteor"] = {
24340,
26558,
28884,
364844,
460883,
462582,
462778,
462779,
462780,
463661,
1231946,
1231947,
1231948,
1231950,
1231951,
1231952,
1231953,
1231969,
1238787,
},
["Felfire"] = {
24530,
},
["Dream Fog"] = {
367723,
},
["Abyssal Punishment"] = {
24803,
},
["Infernal Fire"] = {
24826,
},
["Baby Murloc"] = {
24984,
},
["Spirit Disruption"] = {
25002,
},
["Mortar"] = {
25003,
},
["Throw Nightmare Object"] = {
25004,
},
["Activate MG Turret"] = {
25026,
},
["Flamethrower"] = {
25027,
25029,
1223461,
1223462,
},
["Resistance - Greater Fire Resistance"] = {
25068,
},
["Resistance - Greater Nature Resistance"] = {
25069,
},
["Baby Murloc Dance"] = {
25165,
},
["Frost Tomb"] = {
367718,
},
["Fiery Death DND"] = {
25170,
},
["Fire Weakness"] = {
25177,
},
["Frost Weakness"] = {
25178,
},
["Greater Firepower"] = {
26276,
},
["Shard of the Fallen Star"] = {
1214223,
},
["Curse of the Elemental Lord"] = {
26977,
},
["Fire Nova Totem"] = {
27623,
},
["Land Mine Periodic"] = {
27999,
},
["Land Mine Trigger"] = {
28000,
},
["Power Surge"] = {
415100,
},
["Thadius Lightning Visual"] = {
28136,
},
["Flameshocker's Touch"] = {
28329,
},
["Flameshocker's Revenge"] = {
28323,
},
["Flameshocker - Immolate Visual"] = {
28330,
},
["Cleansing Flames"] = {
28859,
29137,
},
["Righteous Fire"] = {
28882,
1228267,
},
["Master of Elements"] = {
29074,
},
["Fiery Festival Brew"] = {
29221,
},
["Holiday Breath of Fire, Effect"] = {
29387,
},
["Holiday Breath of Fire, Effect (NPC)"] = {
29403,
},
["Holiday Breath of Fire, Conditional (NPC)"] = {
29421,
},
["TEST Scorch"] = {
29515,
},
["Damage Bonfire (DND)"] = {
29831,
},
["Spice Mortar"] = {
31364,
},
["Pet Submerge"] = {
42598,
},
["You're a Zombie!"] = {
43869,
},
["Zombie Dies"] = {
61454,
},
["Call of the Elements"] = {
66842,
},
["Call of the Ancestors"] = {
66843,
},
["Call of the Spirits"] = {
66844,
},
["Volcanic Unrest"] = {
1236152,
1236157,
},
["Summon Core Hound"] = {
461266,
},
["Living Fallout"] = {
364820,
364842,
461098,
461103,
},
["Call Meteor"] = {
364847,
},
["Ruby Bolt"] = {
366831,
},
["Ruby Breath"] = {
366907,
366908,
366910,
367840,
},
["Ruby Flames"] = {
366909,
},
["Fire"] = {
1290047,
},
["Flame Patch"] = {
367686,
367688,
367692,
367717,
},
["Shadowflame Bolt"] = {
367708,
367710,
},
["Corrupted Shot"] = {
367890,
},
["Destroy Suppression Device"] = {
368156,
},
["Brand of Flame"] = {
368520,
},
["Overheat"] = {
436743,
},
["Heating Up"] = {
400624,
400625,
},
["Frostfire Bolt"] = {
401502,
1237312,
1237313,
},
["Living Flame"] = {
401556,
401558,
},
["Advanced Warding"] = {
412115,
428738,
},
["Applying Heat"] = {
401981,
469865,
},
["Chaos Bolt"] = {
403629,
},
["Lake of Fire"] = {
403650,
},
["Torrential Downpour"] = {
405360,
},
["Lava Lash"] = {
408507,
},
["Burnout"] = {
412286,
},
["Spell Power"] = {
412322,
},
["Sunfire"] = {
1280669,
},
["Corrupted Molten Fury Totem"] = {
414791,
414900,
414901,
419636,
},
["Corrupted Molten Fury"] = {
414907,
414908,
},
["Mental Dexterity"] = {
415140,
},
["Burn"] = {
454042,
1227180,
},
["Creeping Nightmare"] = {
420850,
420861,
},
["Malevolent Pie"] = {
421268,
421276,
},
["Indiscriminate Outburst"] = {
423253,
},
["Chronostatic Preservation"] = {
436516,
436517,
443369,
},
["Fire Damage Check"] = {
425225,
},
["Burning"] = {
425226,
1213915,
1213916,
1221325,
1298896,
},
["Grease-Matted Fur"] = {
425893,
},
["Invocation"] = {
426245,
426331,
},
["Flame"] = {
426311,
},
["Shadowflame"] = {
426320,
426325,
1219429,
1228049,
},
["Immolation Aura"] = {
427725,
427726,
461053,
461054,
469357,
1219390,
1234545,
},
["Molten Armor"] = {
428741,
428743,
},
["Balefire Bolt"] = {
428878,
},
["Ritual Sacrifice"] = {
432106,
},
["Pyromantic Mishap"] = {
435205,
},
["Pyromantic Mishap (Frost Absorb)"] = {
435206,
},
["Dismantle"] = {
435467,
442206,
},
["Infernal Impact"] = {
436479,
},
["Defense Protocol: Goodbye"] = {
436534,
},
["Sprocketfire Breath"] = {
436817,
},
["Slag Embers"] = {
436822,
436823,
},
["Carrion Swarm"] = {
460759,
460760,
462999,
},
["Summon Infernal"] = {
437933,
1231906,
1328069,
},
["Infernal Presence"] = {
437840,
1231897,
},
["Sprocketfire Punch"] = {
438683,
438704,
439154,
},
["Sprocketfire"] = {
438710,
440014,
441281,
},
["Incendiary Bomb"] = {
438717,
438718,
438859,
1233955,
1233964,
1233987,
1234039,
1234046,
1234048,
1234055,
1234056,
1234213,
1234214,
1234306,
1234307,
1234354,
1234355,
1234852,
1234856,
1234863,
1234866,
1235703,
},
["Decimation"] = {
440870,
440873,
},
["Mark of Chaos"] = {
440895,
},
["Infernal Lasso"] = {
1312052,
},
["Fire Patch"] = {
445552,
469622,
},
["On Fire!!"] = {
445555,
469624,
1234825,
},
["Dessicated Dreams"] = {
446639,
},
["Searing Gaze"] = {
446702,
},
["Boon of Fire"] = {
453085,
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
["Noble"] = {
456400,
},
["Fire Trance"] = {
457558,
},
["Soul Fire!"] = {
457643,
},
["Tim's Test Fireball"] = {
458819,
},
["Sweltering Heat"] = {
461346,
},
["Reployer Malfunction"] = {
459164,
},
["Destructor's Devastation"] = {
460399,
461761,
461773,
462160,
462161,
462222,
462223,
462224,
462225,
462226,
},
["Nether Nova"] = {
460401,
},
["Kerosene Kick"] = {
462258,
462260,
},
["Chaos Chopper"] = {
460408,
},
["Heart of Cinder"] = {
462687,
},
["Wall of Flame"] = {
461022,
},
["Raging Flare"] = {
461056,
},
["Scorching Fetters"] = {
461874,
461875,
461888,
},
["Pool of Fire"] = {
461062,
461798,
461812,
462272,
462273,
462274,
1310497,
1326144,
1326146,
},
["Resistance - Hydraxian Coronation"] = {
461127,
},
["Magma Pool"] = {
461133,
461140,
},
["Eruption!"] = {
461203,
461205,
462569,
},
["The Molten Core"] = {
461228,
461230,
},
["Shadowflame Fury"] = {
461252,
},
["S03 - Molten Core - Alternate Fire Resist Aura"] = {
461283,
},
["Totem of Raging Fire"] = {
461297,
},
["Servant of Flame and Scale"] = {
464591,
},
["Blazing Wounds"] = {
466195,
},
["Smoke"] = {
466647,
},
["Kris's Test Spell"] = {
467055,
},
["Void"] = {
467345,
},
["Twilight"] = {
467361,
},
["Wildfire"] = {
467489,
},
["Vicious Strike"] = {
468076,
},
["Fire Volley"] = {
469055,
},
["Lightning Volley"] = {
469058,
},
["Prismatic Bolt"] = {
469059,
},
["Impish Delight"] = {
469222,
},
["Flare Breath"] = {
469259,
470016,
470017,
470018,
470026,
},
["[DNT] Magma Charge"] = {
469486,
},
["[DNT] Magma Missile"] = {
469487,
},
["[DNT] Magma Shock"] = {
469489,
},
["Explosive Sand Trap"] = {
473496,
},
["Obsidian Edged"] = {
1213941,
1214069,
1214115,
},
["Test Torch"] = {
1217158,
},
["Intolerable Heat"] = {
1217775,
1217868,
},
["Flame Whirl"] = {
1219387,
1219388,
},
["Pull of the damned"] = {
1219420,
},
["Dragon's Breath"] = {
1220410,
1220411,
},
["Flame Wreath"] = {
1220431,
1220441,
1220829,
},
["Burning Webs"] = {
1222097,
},
["Incendiary Orb"] = {
1222702,
1222709,
1222771,
},
["Inferno Crash"] = {
1222774,
},
["Incendiary Crash"] = {
1222775,
1222776,
1222777,
},
["Light"] = {
1222932,
1222950,
},
["Fiery Remnant"] = {
1222938,
1222939,
1222941,
},
["Incendiary Boulder"] = {
1222943,
},
["Molten Boulder"] = {
1222944,
},
["Molten Remains"] = {
1222945,
},
["Catastrophe"] = {
1225972,
},
["Explosive Shell"] = {
1228165,
1228170,
1228339,
1228444,
1228457,
1228467,
1228493,
1237323,
1237324,
},
["Burning Pitch"] = {
1228495,
},
["Burning Oil"] = {
1228503,
1228509,
},
["Righteous Flame"] = {
1229226,
},
["Divine Conflagration"] = {
1229372,
1229397,
},
["Execution Sentence"] = {
1229508,
},
["Wrath of the Crusade"] = {
1230145,
},
["Enkindle"] = {
1230242,
},
["Dying Light"] = {
1230270,
},
["Collapsing Cathedral"] = {
1230509,
1230510,
1230511,
1230512,
1236655,
1236656,
1236675,
},
["Fiery Eruption"] = {
1230637,
},
["Bloodflame"] = {
1230716,
1230809,
},
["Molten Armaments"] = {
1230990,
1235322,
},
["Imbued Assault"] = {
1230996,
1235321,
},
["Molten Decay"] = {
1230997,
},
["Molten Remnant"] = {
1230998,
1231000,
},
["Molten Basin"] = {
1231133,
1231282,
1231376,
},
["Wyvern's Breath"] = {
1231248,
},
["Wyvern's  Breath"] = {
1231249,
},
["Swing Torch"] = {
1231293,
},
["Throw Torch"] = {
1231297,
},
["Ablaze"] = {
1231301,
},
["Divine Bolts"] = {
1231487,
},
["Divine Mark"] = {
1231500,
},
["Melting Point"] = {
1231561,
},
["Wake of Ashes"] = {
1231618,
1231654,
},
["Flames of the Red"] = {
1231625,
},
["Scarlet Arrows"] = {
1231669,
},
["Mortar Combat"] = {
1231703,
1231704,
1231707,
1233016,
},
["Tarnished Breath"] = {
1231993,
},
["Blistering Vent"] = {
1232018,
},
["Crimson Flare"] = {
1232097,
1237171,
},
["Ambition"] = {
1232043,
},
["Caladbolg"] = {
1232323,
1232326,
1232718,
},
["Radiant Volley"] = {
1232761,
},
["Hailstone"] = {
1232764,
},
["Scarlet Arrow"] = {
1232840,
},
["Radiant Missiles"] = {
1233078,
1233079,
},
["Fire Torrent"] = {
1233570,
1233571,
1233625,
},
["Scarlet Grasp"] = {
1233847,
},
["Fel Timbers"] = {
1240694,
1240707,
},
["Solar Burst"] = {
1242871,
},
["Smoldering Smash"] = {
1243974,
},
["Flaming Bolts"] = {
1244896,
},
["Flame Roar"] = {
1245130,
},
["Unstable Fuel Cell"] = {
1251362,
},
["Misfire"] = {
1251364,
},
["Drying Off"] = {
1251791,
},
["Foul Breath"] = {
1297653,
},
["Wild Detonation"] = {
1254518,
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
["Burn Stick"] = {
1260464,
},
["Burning Things"] = {
1260618,
},
["MRN Test Spell"] = {
1265376,
},
["Flame Crash"] = {
1269434,
},
["Enchanted"] = {
1270781,
},
["Energized"] = {
1290510,
1290511,
1290512,
1290513,
},
["Channeling Crystal"] = {
1285835,
},
["Warmth"] = {
1289378,
},
["Summon Fiery Assistant"] = {
1291218,
},
["Seaforium Blasting Powder"] = {
1291346,
},
["Sear"] = {
1291570,
},
["Firebelch"] = {
1291662,
},
["Hydra Strike"] = {
1292738,
},
["Combust"] = {
1293228,
},
["Torture"] = {
1293429,
},
["Tortured"] = {
1293451,
},
["Demonic Brand"] = {
1293696,
1293698,
},
["Burning Blade"] = {
1294269,
},
["Fiery Armaments"] = {
1294270,
},
["Incinerator"] = {
1294537,
},
["Everlook Delivery Bot"] = {
1295633,
},
["Lava Eruption"] = {
1297431,
},
["Blast Nova"] = {
1298428,
},
["Ignite Weapon"] = {
1298437,
1298438,
},
["Explosive Runeshard"] = {
1298856,
1299013,
1299048,
},
["Frostburn"] = {
1300130,
},
["Ignition"] = {
1300782,
},
["Flammable"] = {
1301928,
},
["Channel the Flames"] = {
1302347,
},
["Bulwark of Lost Seasons"] = {
1306675,
},
["Yjn'raathma, Sword of the Still Wind"] = {
1306934,
},
["Left Tusk of Umbrinoth"] = {
1309321,
},
["Right Tusk of Umbrinoth"] = {
1309323,
},
["Renewing Blaze"] = {
1314415,
},
["Passive DoT"] = {
1315859,
},
["Small Bomb"] = {
1318031,
},
["Large Bomb"] = {
1318068,
},
["Huge Bomb"] = {
1318121,
},
["Mod Creature Spell Hit Chance"] = {
1319206,
},
["Mod Creature Haste"] = {
1319446,
},
["Summon Fiery Companion"] = {
1267194,
},
["Searing Scales"] = {
1271604,
},
["Fiery Talons"] = {
1287756,
},
["Radiating Heat"] = {
1310266,
1310267,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
