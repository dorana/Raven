local _, database = ...
if database.expansion ~= "Forever" or database.spellDataLoaded then return end

local spells = {
["Word of Recall (OLD)"] = {
1,
},
["Word of Mass Recall (OLD)"] = {
3,
},
["Swiftness"] = {
11,
},
["Zone Recall (OLD)"] = {
50,
},
["Lesser Invisibility"] = {
12845,
},
["Water Breathing"] = {
16881,
51244,
},
["Mend Pet"] = {
136,
3111,
3661,
3662,
13542,
13543,
13544,
},
["Polymorph: Chicken"] = {
228,
},
["Lightning Shield"] = {
8134,
8788,
10431,
10432,
12550,
13585,
15507,
19514,
20545,
23551,
23552,
25020,
26363,
26364,
26365,
26366,
26367,
26369,
26370,
26545,
27635,
432143,
432144,
432145,
432146,
432147,
432148,
432149,
466739,
470743,
470744,
470745,
470746,
470748,
470749,
470753,
1213479,
1270462,
},
["Healing Wave"] = {
331,
1282611,
8005,
10395,
10396,
11986,
12491,
12492,
15982,
26097,
411210,
411220,
411239,
438019,
438338,
438339,
450603,
1289998,
1283422,
1283680,
},
["Entangling Roots"] = {
11922,
12747,
19970,
19971,
19972,
19973,
19974,
19975,
20654,
20699,
21331,
22127,
22415,
22800,
24648,
26071,
28858,
435991,
460690,
1213253,
1263640,
1294112,
1303308,
1316480,
1320095,
},
["Taunt"] = {
28140,
},
["Purge"] = {
8012,
25756,
27626,
462667,
},
["Earth Shield"] = {
379,
974,
408514,
408519,
},
["Lightning Bolt"] = {
1283421,
6041,
8246,
9532,
10391,
10392,
12167,
14109,
15207,
15208,
15234,
15801,
16782,
20295,
20802,
20805,
20824,
22414,
26098,
370156,
408439,
408440,
408441,
408442,
408443,
408472,
408473,
408474,
408475,
408477,
411282,
411284,
434838,
450602,
466740,
469372,
1244981,
1247998,
1248152,
1271521,
1292879,
},
["Chain Lightning"] = {
1283681,
930,
2860,
10605,
12058,
15117,
15305,
15659,
16006,
16033,
20831,
22355,
23106,
23206,
24680,
25021,
27567,
28167,
28293,
408479,
408481,
408482,
408484,
429825,
446338,
450601,
465700,
468670,
1213477,
1244396,
1245324,
1257106,
1269904,
1270201,
1303551,
1321196,
1328034,
1291380,
1310513,
},
["Earthquake"] = {
424,
},
["Replenish Spirit"] = {
455,
},
["Feeblemind"] = {
457,
},
["Thorns"] = {
8914,
9756,
9910,
16877,
21335,
21337,
22128,
22351,
22696,
25640,
25777,
438294,
438326,
1213834,
1236308,
1291338,
},
["Fumble"] = {
474,
},
["Cat Form"] = {
27545,
},
["Fumble II"] = {
507,
},
["Feeblemind II"] = {
509,
},
["Earth Elemental"] = {
513,
},
["Ghost Wolf"] = {
415233,
1238640,
},
["Cure Poison"] = {
8946,
},
["Bloodlust II"] = {
553,
},
["Feral Spirit"] = {
555,
},
["Sleep"] = {
24004,
24778,
468591,
469146,
},
["Entangle"] = {
22994,
1240688,
1259338,
},
["Tranquility"] = {
8918,
9862,
9863,
21791,
25817,
367070,
1253568,
1280634,
1324542,
},
["Poison"] = {
744,
1291301,
11918,
13298,
17183,
17292,
19448,
24097,
25605,
25645,
28158,
28241,
348005,
468475,
},
["Web"] = {
28991,
1265843,
1265878,
1265880,
1265881,
1265883,
},
["Faerie Fire"] = {
6950,
9749,
9907,
16498,
20656,
21670,
1288561,
1289452,
},
["Rejuvenation"] = {
2091,
3627,
8910,
9839,
9840,
9841,
12160,
15981,
20664,
20701,
27532,
417057,
417058,
417059,
417060,
417061,
417062,
417063,
417064,
417065,
417066,
417068,
1236307,
1280564,
1308568,
1310499,
1310502,
1317516,
},
["Tree Form"] = {
775,
},
["True Fulfillment"] = {
785,
2313,
26525,
},
["Mutate Bug"] = {
802,
},
["Explode Bug"] = {
804,
},
["Tidal Charm"] = {
1317288,
},
["Haste II"] = {
839,
},
["Elemental Armor"] = {
849,
},
["Feeblemind III"] = {
855,
},
["Blur III"] = {
863,
},
["Fumble III"] = {
867,
},
["Elemental Fury"] = {
877,
},
["Thunderclap"] = {
8078,
8147,
8732,
15548,
15588,
23931,
26554,
1213464,
},
["Replenish Spirit II"] = {
932,
},
["Feral Spirit II"] = {
968,
},
["Revive Pet"] = {
982,
23499,
439956,
},
["Eyes of the Beast"] = {
1002,
},
["Slow Poison II"] = {
1056,
},
["Chain Heal"] = {
1064,
10622,
10623,
14900,
15799,
16367,
},
["Mark of the Wild"] = {
8907,
9884,
9885,
16878,
24752,
364163,
1291335,
1310503,
},
["Bear Form (Passive)"] = {
1178,
},
["Beast Claws"] = {
1179,
},
["Slow Poison"] = {
3332,
1294208,
},
["Arcane Intellect"] = {
13326,
},
["Beast Lore"] = {
1462,
},
["Scare Beast"] = {
1513,
14326,
14327,
1324506,
1324507,
1324510,
},
["Tame Beast"] = {
1515,
13481,
13535,
411624,
411631,
469277,
469301,
469306,
},
["Whirlwind"] = {
466799,
},
["Shockwave"] = {
25425,
},
["Cower"] = {
456333,
},
["Beast Claws II"] = {
1849,
},
["Blink"] = {
14514,
21655,
28391,
28401,
29208,
29209,
29210,
29211,
368188,
1236175,
1324299,
1324301,
1326189,
},
["Serpent Sting"] = {
1978,
13549,
13550,
13551,
13552,
13553,
13554,
13555,
425728,
425729,
425730,
425732,
425733,
425734,
425735,
425736,
425737,
1232979,
1232980,
1232981,
1232982,
1264747,
1287976,
},
["Ancestral Spirit"] = {
20609,
20610,
20776,
20777,
1326619,
},
["Earthbind Totem"] = {
2484,
15786,
1213480,
},
["Blind"] = {
2094,
21060,
447563,
1324477,
},
["Stasis Effect"] = {
2140,
},
["Mending"] = {
2147,
},
["Tracking (TEST)"] = {
2361,
},
["Shock"] = {
11084,
11824,
12553,
15236,
15306,
15500,
15605,
16034,
23104,
28099,
429827,
1259652,
1320930,
},
["Lightning Bolt Proc V"] = {
2626,
},
["Hibernate"] = {
2637,
18657,
18658,
},
["Multi-Shot"] = {
1293958,
},
["Deadly Poison"] = {
2818,
3583,
10022,
13582,
21787,
21788,
434312,
},
["Deadly Poison II"] = {
2819,
434313,
},
["Turn Undead"] = {
10326,
19725,
1324543,
1324545,
1324546,
},
["Bear Form (PT) (NYI)"] = {
2882,
},
["Soothe Animal"] = {
2908,
8955,
9901,
},
["Cat Form (Passive)"] = {
3025,
},
["Scout Form"] = {
3033,
},
["Viper Sting"] = {
3034,
14279,
14280,
},
["Scorpid Sting"] = {
3043,
18545,
},
["Aura of Rot"] = {
3106,
25818,
25819,
1319792,
},
["Beast Claws III"] = {
3133,
},
["Frenzied Command"] = {
3136,
},
["Abolish Poison Effect"] = {
3137,
},
["Rabies"] = {
3150,
},
["Quick Bloodlust"] = {
3229,
},
["Rancid Blood"] = {
3235,
},
["Plague Cloud"] = {
12002,
29350,
30122,
},
["Moss Hide"] = {
3288,
8852,
},
["Dark Sludge"] = {
3335,
},
["Rancid Ooze"] = {
3338,
},
["Rancid Ooze Effect"] = {
3339,
},
["Leech Poison"] = {
3358,
8382,
1312869,
},
["Corrosive Poison"] = {
3396,
24111,
},
["Crippling Poison"] = {
3409,
11201,
25809,
},
["Infected Wound"] = {
3427,
17230,
29306,
29307,
},
["Enchanted Quickness"] = {
3443,
},
["Sludge"] = {
434433,
434434,
440664,
},
["Naraxis Web"] = {
3542,
},
["Volatile Infection"] = {
3584,
3585,
3586,
3587,
12094,
18149,
18150,
24928,
24929,
450642,
450643,
450644,
1213155,
1213175,
},
["Earthbind"] = {
3600,
},
["Battle Fury"] = {
3631,
},
["Phase Out"] = {
3648,
},
["Poison Cloud"] = {
3815,
23861,
24840,
25198,
},
["Frost Resistance"] = {
8182,
10476,
10477,
},
["Spider Poison"] = {
4940,
},
["Poisonous Spit"] = {
4286,
},
["Kinelory's Bear Form"] = {
4948,
},
["Minor Scorpion Venom Effect"] = {
5105,
},
["Battle Command"] = {
5115,
},
["Aspect of the Cheetah"] = {
5118,
},
["Detonate"] = {
20789,
1269508,
},
["Wrath"] = {
5176,
8905,
9739,
9912,
17144,
20698,
21667,
21807,
460671,
462580,
469143,
1213248,
1289451,
1289530,
1316677,
1331071,
},
["Healing Touch"] = {
5185,
8903,
9758,
9888,
9889,
11431,
20790,
23381,
27527,
426821,
462585,
},
["Cyclone"] = {
1289916,
},
["Poisoned Harpoon"] = {
5208,
},
["Polymorph (TEST)"] = {
5254,
},
["Razor Mane"] = {
5280,
},
["Echeyakee's Grace"] = {
5320,
},
["Ishamuhale's Rage"] = {
5321,
},
["Lakota'mani's Thunder"] = {
5322,
},
["Speed of Owatanka"] = {
5323,
},
["Washte Pawne's Resolve"] = {
5324,
},
["Strength of Isha Awak"] = {
5325,
},
["Wither Strike"] = {
5337,
},
["Lizard Bolt"] = {
5401,
6255,
15611,
15612,
},
["Segra Darkthorn Effect"] = {
5407,
},
["Balance of Nature Failure"] = {
5412,
},
["Noxious Catalyst"] = {
5413,
18151,
},
["Balance of Nature"] = {
5414,
},
["Venom Sting"] = {
5416,
8257,
},
["Travel Form (Passive)"] = {
5419,
},
["Aquatic Form (Passive)"] = {
5421,
},
["Bear Form"] = {
7090,
18309,
19030,
27543,
426694,
},
["Insect Swarm"] = {
5570,
24974,
24975,
24976,
24977,
},
["Gnarlpine Vengeance"] = {
5628,
},
["Healing Stream"] = {
5672,
6371,
6372,
10460,
10461,
},
["Mana Spring"] = {
5677,
10491,
10493,
10494,
24853,
},
["Stoneclaw Totem Passive"] = {
5728,
6397,
6398,
6399,
10425,
10426,
},
["Stoneclaw Totem Effect"] = {
5729,
6393,
6394,
6395,
10423,
10424,
},
["Stoneclaw Totem"] = {
5730,
6390,
6391,
6392,
10427,
10428,
},
["Mind-numbing Poison"] = {
5760,
25810,
},
["Dryad Camouflage"] = {
5858,
},
["Wisp Detonate"] = {
6237,
447582,
447584,
},
["Dispell Bloodtooth"] = {
6240,
},
["Chained Bolt"] = {
6254,
14200,
15549,
},
["Creeping Mold"] = {
6278,
},
["Acid Splash"] = {
6306,
},
["Scorpid Poison"] = {
6411,
24583,
24586,
24587,
24640,
},
["Earthbind Totem Passive"] = {
6474,
},
["Sentry Totem"] = {
6495,
},
["Phase Out Passive"] = {
6523,
},
["Overseer's Poison"] = {
6531,
},
["Lightning Cloud"] = {
6535,
8293,
19513,
22946,
23105,
24683,
25033,
26550,
434223,
466738,
467280,
470836,
470866,
1269323,
1301404,
},
["Debuff"] = {
6558,
},
["Decisive Strike"] = {
455987,
455989,
457191,
457612,
461330,
},
["Jin'Zil's Curse"] = {
6584,
},
["Fast Acting Poison"] = {
6647,
},
["Silence"] = {
6726,
8988,
12528,
18327,
22666,
23207,
26069,
27559,
29943,
30225,
1214273,
1224125,
1304401,
},
["Enveloping Winds"] = {
6728,
15535,
23103,
25189,
},
["Bloodlust"] = {
6742,
16170,
21049,
23951,
24185,
27689,
468408,
1222564,
},
["Weak Poison"] = {
6751,
},
["Sludge Toxin"] = {
6814,
1233884,
},
["Moss Covered Hands"] = {
6866,
},
["Moss Covered Hands Proc"] = {
6867,
},
["Fall down"] = {
6869,
},
["Moss Covered Feet"] = {
6870,
},
["Moss Covered Feet Proc"] = {
6871,
},
["Diseased Slime"] = {
6907,
},
["Force of Nature"] = {
6913,
21962,
21963,
21964,
447587,
467079,
469142,
1281778,
},
["Venom Spit"] = {
6917,
15664,
16552,
16866,
17158,
23862,
24011,
25053,
25497,
27806,
1271513,
1303309,
},
["Overwhelming Stench"] = {
6942,
},
["Decayed Strength"] = {
6951,
},
["Frostmane Strength"] = {
6957,
},
["Lightning Barrier"] = {
6960,
},
["Gust of Wind"] = {
6982,
},
["Intimidation"] = {
19577,
},
["Toxic Saliva"] = {
7125,
},
["Nature Protection"] = {
7250,
7251,
7252,
7253,
},
["Dust Cloud"] = {
7272,
26072,
},
["Lightning Hide"] = {
7273,
},
["Black Sludge"] = {
7279,
},
["Poisonous Stab"] = {
7357,
1283416,
15656,
},
["Bottle of Poison"] = {
7365,
22335,
},
["Infected Bite"] = {
7367,
16128,
24339,
1290060,
},
["Heal Brother"] = {
7393,
},
["Foul Odor"] = {
7667,
7668,
},
["Explode"] = {
28433,
},
["Wisdom of Agamaggan"] = {
7764,
},
["Thundershock"] = {
7803,
},
["Decayed Agility"] = {
7901,
},
["Localized Toxin"] = {
7947,
},
["Wild Regeneration"] = {
7948,
9616,
},
["Summon Viper"] = {
7949,
},
["Toxic Spit"] = {
7951,
19452,
},
["Scry on Azrethoc"] = {
7960,
},
["Thorns Aura"] = {
7966,
8148,
1288548,
1330887,
},
["Slowing Poison"] = {
7992,
14897,
},
["Sap Might"] = {
7997,
},
["Soot Covering"] = {
7998,
7999,
},
["Lesser Healing Wave"] = {
8004,
8008,
8010,
10466,
10467,
10468,
27624,
},
["Tetanus"] = {
8014,
},
["Spirit Decay"] = {
8016,
},
["Rockbiter Weapon"] = {
8017,
8018,
8019,
10399,
16314,
16315,
16316,
461635,
},
["Serpent Form"] = {
8041,
},
["Earth Shock"] = {
8042,
8044,
8045,
8046,
10412,
10413,
10414,
13281,
13728,
15501,
22885,
23114,
24685,
25025,
26194,
408681,
408683,
408685,
408687,
408688,
408689,
408690,
1220744,
1220746,
1220747,
1220748,
1220749,
1220750,
1220751,
},
["Healthy Spirit"] = {
8068,
},
["Stoneskin Totem"] = {
8071,
8154,
8155,
10406,
10407,
10408,
},
["Stoneskin"] = {
8072,
8156,
8157,
10403,
10404,
10405,
},
["Strength of Earth Totem"] = {
8075,
8160,
8161,
10442,
},
["Strength of Earth"] = {
8076,
8162,
8163,
10441,
25362,
},
["Silithid Pox"] = {
8137,
},
["Mirkfallon Fungus"] = {
8138,
},
["Fevered Fatigue"] = {
8139,
11964,
18847,
},
["Tremor Totem"] = {
8143,
},
["Tremor Totem Passive"] = {
8145,
},
["Tremor Totem Effect"] = {
8146,
},
["Thundercrack"] = {
8150,
1271522,
},
["Poison Cleansing Totem"] = {
8166,
},
["Poison Cleansing Totem Passive"] = {
8167,
},
["Poison Cleansing Totem Effect"] = {
8168,
},
["Disease Cleansing Totem"] = {
8170,
},
["Disease Cleansing Totem Effect"] = {
8171,
},
["Disease Cleansing Totem Passive"] = {
8172,
},
["Grounding Totem"] = {
8177,
8178,
},
["Grounding Totem Passive"] = {
8179,
},
["Windfury Weapon"] = {
8232,
8233,
8235,
8236,
10484,
10486,
16361,
16362,
439431,
461636,
},
["Corrosive Acid"] = {
8245,
23313,
23314,
},
["Lethal Toxin"] = {
8256,
},
["Poisoned Shot"] = {
8275,
8806,
1323656,
},
["Chain Bolt"] = {
8292,
11085,
},
["Defibrillated!"] = {
8338,
23055,
},
["Parasite"] = {
8363,
},
["Earthgrab"] = {
440574,
},
["Swift Wind"] = {
8385,
},
["Barbs"] = {
8393,
9464,
},
["Forked Lightning"] = {
8435,
12549,
20299,
22945,
24682,
25034,
407653,
407667,
407720,
407736,
407745,
},
["Windfury Totem"] = {
8512,
8515,
10609,
10612,
10613,
10614,
27621,
},
["Lightning Blast"] = {
8598,
},
["Fevered Plague"] = {
8600,
16186,
},
["Vengeance"] = {
8602,
25164,
25790,
26331,
27650,
},
["Instant Poison"] = {
8680,
28428,
},
["Instant Poison II"] = {
8685,
},
["Instant Poison III"] = {
8689,
},
["Mind-numbing Poison II"] = {
8692,
},
["Unholy Frenzy"] = {
8699,
24672,
27995,
462872,
1303264,
},
["Overwhelming Musk"] = {
8713,
8714,
},
["Grace of Air Totem"] = {
8835,
10627,
},
["Grace of Air"] = {
8836,
10626,
25360,
},
["Regrowth"] = {
8938,
8939,
8940,
8941,
9750,
9856,
9857,
9858,
16561,
20665,
22373,
22695,
27637,
436937,
436938,
436939,
436940,
436942,
436943,
436944,
436945,
436946,
},
["Rift Spawn Invisibility"] = {
9093,
},
["\"Plucky\" Resumes Human Form"] = {
9192,
},
["Attack Power %"] = {
9199,
},
["Create Sapta"] = {
9200,
},
["\"Plucky\" Resumes Chicken Form"] = {
9220,
},
["Armor Debuff (TEST)"] = {
9234,
},
["Increase Fire Dam 20"] = {
25065,
},
["Increase Shadow Dam 20"] = {
25064,
},
["Increase Spell Dam 13"] = {
9342,
},
["Increase Spell Dam 14"] = {
9343,
},
["Increase Spell Dam 15"] = {
9344,
},
["Increase Spell Dam 16"] = {
9345,
25110,
},
["Increase Spell Dam 18"] = {
9346,
},
["Increase Spell Dam 8"] = {
25109,
},
["Tharnariun Cure 1"] = {
9456,
},
["Corrosive Ooze"] = {
9459,
9460,
},
["Onin's Camouflage"] = {
9572,
},
["Magic Potion"] = {
9587,
},
["Acid Spit"] = {
9591,
15653,
20657,
20821,
21059,
24334,
25052,
26050,
28969,
450663,
1215757,
},
["Dire Bear Form (Passive)"] = {
9635,
},
["Jumping Lightning"] = {
9654,
},
["Radiation"] = {
9769,
9770,
9798,
21862,
},
["Radiation Bolt"] = {
9771,
},
["Irradiated"] = {
9775,
9776,
},
["Touch of Zanzil"] = {
9991,
},
["Empathy of Stone"] = {
9930,
},
["Touch of Zanzil Cure"] = {
9999,
},
["Magenta Cap Sickness"] = {
10136,
},
["Biletoad Infection"] = {
10251,
},
["Decimate"] = {
28374,
},
["Radiation Cloud"] = {
10341,
},
["Rockbiter Weapon (Passive)"] = {
10400,
15567,
15568,
15569,
16311,
16312,
16313,
},
["Nature Resistance Totem"] = {
10595,
10600,
10601,
},
["Nature Resistance"] = {
10596,
10598,
10599,
27538,
28768,
1215511,
},
["Lag"] = {
10855,
},
["Link Dead"] = {
10856,
},
["Abolish Disease Effect"] = {
10872,
},
["Wing Flap"] = {
11019,
12882,
442620,
},
["Megavolt"] = {
11082,
},
["Instant Poison IV"] = {
11335,
},
["Instant Poison V"] = {
11336,
},
["Instant Poison VI"] = {
11337,
},
["Deadly Poison III"] = {
11353,
434314,
},
["Deadly Poison IV"] = {
11354,
434315,
},
["Gift of Arthas"] = {
11374,
},
["Diseased Shot"] = {
11397,
},
["Mind-numbing Poison III"] = {
11398,
},
["Deadly Toxin IV"] = {
11469,
},
["Deadly Toxin III"] = {
11470,
},
["Deadly Toxin II"] = {
11471,
},
["Lordaeron Tower"] = {
11515,
},
["Deadly Toxin"] = {
11539,
},
["Radiation Poisoning"] = {
11638,
},
["Hex"] = {
11641,
1283409,
16097,
16707,
16708,
16709,
17172,
18503,
22566,
24053,
450600,
},
["Electrified Net"] = {
11825,
},
["Forked Lighting"] = {
11828,
},
["Static Barrier"] = {
11841,
},
["Steam Jet"] = {
11983,
},
["Dark Plague"] = {
12038,
18270,
1302767,
},
["Disease Cloud"] = {
12187,
12188,
12625,
12626,
12627,
16345,
16346,
16577,
24063,
27793,
28153,
28156,
28358,
28361,
28362,
1325571,
1325573,
},
["Infected Spine"] = {
12245,
12246,
},
["Virulent Poison"] = {
12251,
16427,
22412,
},
["Web Spray"] = {
29484,
},
["Acid of Hakkar"] = {
12280,
},
["Acid Breath"] = {
12533,
12884,
12891,
24839,
442622,
},
["Clearcasting"] = {
16870,
457342,
467735,
},
["Shard of Afrasa"] = {
12732,
},
["Cloud of Chained Essence"] = {
1300240,
1318807,
},
["Deep Slumber"] = {
437301,
437324,
437410,
437424,
450091,
450092,
1230545,
},
["Grow"] = {
1277018,
1300087,
},
["Aspect of the Pack"] = {
13159,
},
["Aspect of the Beast"] = {
13161,
1299445,
1299446,
1299447,
},
["Aspect of the Monkey"] = {
13163,
},
["Aspect of the Hawk"] = {
13165,
14318,
14319,
14320,
14321,
14322,
},
["Wound Poison"] = {
13218,
13222,
13223,
13224,
},
["Nature Channeling"] = {
13236,
},
["Increase Arcane Dam 20"] = {
1213625,
},
["Increase Spell Dam 29"] = {
13881,
461697,
},
["Withering Poison"] = {
13884,
},
["Increase Spell Dam 23"] = {
14047,
},
["Increase Spell Dam 27"] = {
14054,
},
["Increase Spell Dam 35"] = {
14055,
},
["Venomhide Poison"] = {
14108,
14792,
14795,
},
["Bloodpetal Poison"] = {
14110,
},
["Increase Spell Dam 28"] = {
14127,
},
["Acid Slime"] = {
14147,
},
["Serrated Blades"] = {
1233853,
1233854,
},
["Sticky Tar"] = {
14178,
14180,
},
["Increase Spell Dam 21"] = {
14248,
},
["Increase Spell Dam 19"] = {
14254,
},
["Creeper Venom"] = {
14532,
},
["Disjunction"] = {
14533,
},
["Barbed Sting"] = {
14534,
},
["Dredge Sickness"] = {
14535,
},
["Putrid Enzyme"] = {
14539,
},
["Increase Spell Dam 30"] = {
14798,
22747,
},
["Increase Spell Dam 20"] = {
14799,
},
["Windwall Totem"] = {
15107,
15111,
15112,
},
["Windwall"] = {
15108,
15109,
15110,
},
["Windsor's Frenzy"] = {
15167,
},
["Fury of Ragnaros"] = {
15288,
},
["Songflower Serenade"] = {
15366,
473477,
1304690,
},
["Baneful Poison"] = {
15475,
},
["Increase Spell Dam 22"] = {
15714,
},
["Increase Spell Dam 25"] = {
15715,
},
["Lightning Breath"] = {
15797,
17157,
20535,
20536,
20543,
20627,
20630,
24844,
25008,
25009,
25010,
25011,
25012,
1270197,
},
["Festering Rash"] = {
15848,
},
["Slowing Ooze"] = {
16050,
},
["Lightning Mastery"] = {
16166,
},
["Ancestral Fortitude"] = {
16177,
},
["Mana Tide"] = {
16191,
17355,
17360,
1325257,
},
["Corrosive Acid Breath"] = {
16359,
20667,
449869,
},
["Plague Mist"] = {
16432,
},
["Slime"] = {
28801,
},
["Wicked Milking"] = {
16472,
},
["Toxic Bolt"] = {
16554,
},
["Gargoyle Strike"] = {
16564,
16997,
},
["Putrid Bile"] = {
16573,
},
["Lightning Strike"] = {
16614,
23687,
1213418,
1268650,
},
["Nature's Grasp"] = {
16689,
16810,
16811,
16812,
16813,
17329,
},
["Omen of Clarity"] = {
16864,
},
["Nature's Grace"] = {
16886,
},
["Hurricane"] = {
16914,
17401,
17402,
27530,
1278759,
1278965,
1278968,
1289129,
1289130,
1328040,
1328041,
},
["Arcane Might"] = {
17150,
},
["The Green Tower"] = {
17154,
},
["Fatal Sting"] = {
17170,
},
["Maggot Goo"] = {
17197,
},
["Increase Spell Dam 43"] = {
17280,
},
["Spider's Kiss"] = {
17332,
17333,
},
["Increase Spell Dam 32"] = {
17367,
},
["Increase Spell Dam 44"] = {
17493,
},
["Corpse Explosion"] = {
1302497,
},
["Petrification"] = {
435195,
470108,
},
["Ramstein's Lightning Bolts"] = {
17668,
17669,
},
["Deadly Acid"] = {
17686,
17688,
},
["Disease Burst"] = {
17689,
17690,
},
["Eruption"] = {
29371,
30244,
458399,
},
["Fool's Curse"] = {
17734,
},
["Disease"] = {
17739,
},
["Cloud of Disease"] = {
17742,
},
["Diseased Spit"] = {
17745,
},
["Decrease Mana Cost - Nature"] = {
17913,
},
["Increase Spell Dam 26"] = {
18049,
},
["Increase Spell Dam 33"] = {
18050,
},
["Increase Spell Dam 34"] = {
18052,
},
["Increase Spell Dam 36"] = {
18053,
},
["Increase Spell Dam 37"] = {
18054,
},
["Increase Spell Dam 39"] = {
18055,
},
["Increase Spell Dam 40"] = {
18056,
},
["Increase Spell Dam 41"] = {
18057,
},
["Increase Spell Dam 42"] = {
18058,
},
["Haste 10"] = {
18065,
},
["Static Field"] = {
18147,
18148,
28135,
},
["Wing Buffet"] = {
442623,
443766,
443793,
},
["Swiftmend"] = {
18562,
},
["Fungal Regrowth"] = {
18764,
},
["Atal'ai Poison"] = {
18949,
},
["Lightning"] = {
18979,
18980,
467366,
467827,
467829,
467831,
1310385,
},
["Heal on Kill"] = {
18983,
},
["Stormbolt"] = {
19136,
},
["Corrosive Acid Spit"] = {
19463,
21047,
},
["Poison Mind"] = {
19469,
},
["Tame Ice Claw Bear"] = {
19597,
},
["Improved Mend Pet"] = {
24406,
},
["Spirit Bond"] = {
19578,
24529,
1310725,
},
["Plague Effect"] = {
19594,
26557,
},
["Tame Large Crag Boar"] = {
19677,
},
["Tame Snow Leopard"] = {
19676,
},
["Tame Adult Plainstrider"] = {
19678,
},
["Tame Prairie Stalker"] = {
19679,
},
["Tame Swoop"] = {
19680,
},
["Tame Dire Mottled Boar"] = {
19681,
},
["Tame Surf Crawler"] = {
19682,
},
["Tame Armored Scorpid"] = {
19683,
},
["Tame Webwood Lurker"] = {
19684,
},
["Tame Nightsaber Stalker"] = {
19685,
},
["Tame Strigid Screecher"] = {
19686,
},
["Summon Earth Elemental"] = {
19704,
},
["Aquatic Miasma"] = {
19727,
},
["Flame Spear"] = {
461047,
},
["Tranquilizing Shot"] = {
1218134,
},
["Calm Dragonkin"] = {
19872,
},
["Aspect of the Wild"] = {
20043,
20190,
},
["Rebirth"] = {
20484,
20739,
20742,
20747,
20748,
},
["Creeping Plague"] = {
20512,
},
["Fetch!"] = {
468027,
},
["Static Conduit"] = {
20542,
},
["Reincarnation"] = {
20608,
21169,
27740,
},
["Corrosive Venom Spit"] = {
20629,
},
["Barkskin"] = {
20655,
22812,
428713,
1289128,
},
["Sleepwalk"] = {
20668,
446733,
},
["Starfall"] = {
457844,
457847,
458684,
},
["Vitality"] = {
20885,
20969,
21109,
21168,
21345,
21346,
21347,
21348,
21349,
21350,
21587,
21588,
21589,
21590,
21592,
21593,
21594,
21595,
21596,
21597,
21598,
21599,
21600,
21601,
21602,
21603,
21604,
21605,
21606,
21607,
21608,
21609,
21610,
21611,
21612,
21613,
21614,
21615,
21616,
21617,
23210,
461696,
469499,
},
["Increase Spell Dam Undead 20"] = {
21010,
},
["Increase Spell Dam Demons 14"] = {
21011,
},
["Spark"] = {
21027,
},
["Putrid Breath"] = {
21062,
},
["Poison Bolt"] = {
21067,
21971,
22937,
25424,
25811,
26052,
26601,
469433,
1215888,
1237938,
},
["Larva Goo"] = {
21069,
},
["Noxious Cloud"] = {
21070,
},
["Bear Form (Passive2)"] = {
21178,
},
["Gryphon Wing Flap"] = {
21189,
},
["Increase Holy Dam 20"] = {
1213619,
},
["Spore Cloud"] = {
21547,
22948,
24871,
1213169,
1290054,
},
["Toxic Volley"] = {
21687,
25812,
},
["Thorn Volley"] = {
21748,
21749,
},
["Twisted Tranquility"] = {
21793,
447548,
},
["Dust Field"] = {
21868,
21909,
},
["Increased Critical Nature"] = {
21870,
},
["Corrupt Forces of Nature"] = {
21968,
},
["Tornado"] = {
21990,
},
["Thunderfury"] = {
27648,
468157,
},
["Brood Power: Green"] = {
22289,
22561,
},
["Riptide"] = {
408521,
1239242,
1239243,
},
["Poison Shock"] = {
22595,
22638,
24112,
25993,
28741,
1312870,
},
["Force Reactive Disk"] = {
22600,
22619,
},
["Enervate"] = {
1230200,
},
["Wither"] = {
22662,
1288560,
},
["Harden Skin"] = {
22693,
},
["Choking Spores"] = {
22802,
},
["Fengus' Ferocity"] = {
22817,
1304759,
},
["Mol'dar's Moxie"] = {
22818,
1304753,
},
["Slip'kik's Savvy"] = {
22820,
1304751,
},
["Warpwood Spores"] = {
22821,
},
["Arcanum of Focus"] = {
22843,
},
["Increase Spell Dam Undead 35"] = {
22849,
},
["Plague"] = {
22997,
26556,
},
["Tendrils of Air"] = {
466211,
},
["Tears of the Wind Seeker"] = {
23011,
},
["Seething Plague"] = {
23072,
},
["Death's Door"] = {
23127,
},
["Brood Affliction: Green"] = {
23169,
},
["Temptress' Kiss"] = {
23205,
},
["Increase Spell Dam 57"] = {
23213,
},
["Stinging Trauma"] = {
23299,
},
["Copy of Electrostatic Charge"] = {
23306,
},
["Taming Lesson"] = {
23356,
},
["Corrupted Stoneskin Totem"] = {
23420,
},
["Corrupted Windfury Totem"] = {
23423,
414691,
414730,
414739,
},
["Transporter Malfunction"] = {
23444,
23456,
23457,
},
["Evil Twin"] = {
23445,
},
["Twisting Nether"] = {
23683,
},
["Increase Spell Dam 84"] = {
23728,
},
["Increase Spell Dam 64"] = {
23730,
},
["Increase Spell Dam 56"] = {
23732,
},
["Wilt"] = {
23772,
},
["Suffering of Sanity"] = {
23773,
},
["System Shock"] = {
23774,
},
["Stoneclaw Totem TEST"] = {
23789,
},
["Stoneclaw Totem Effect TEST"] = {
23790,
},
["Stoneclaw Totem Passive TEST"] = {
23792,
},
["Venoxis Transform"] = {
23849,
},
["Revitalize"] = {
23863,
23864,
1232117,
1232119,
},
["Parasitic Serpent"] = {
23865,
23867,
468473,
468474,
},
["Summon Parasitic Serpent"] = {
23866,
468472,
},
["Increase Spell Dam 71"] = {
23929,
},
["Jeklik Transform"] = {
23966,
},
["Tranquilizing Poison"] = {
24002,
24003,
},
["Unstable Concoction"] = {
1233849,
1233852,
},
["Mar'li Transform"] = {
24084,
},
["Poison Bolt Volley"] = {
24099,
1283313,
25991,
28796,
467561,
467562,
467563,
467566,
1310365,
},
["Whipweed Roots"] = {
24152,
},
["Thekal Transform"] = {
24169,
},
["Whipweed Entangle"] = {
24170,
},
["Arlokk Transform"] = {
24190,
},
["Increase Spell Dam 47"] = {
24196,
},
["Increase Spell Dam 840"] = {
24243,
},
["Killer Bees!"] = {
24265,
},
["Summon Poison Cloud"] = {
24319,
26590,
1215091,
1287496,
},
["Poisonous Blood"] = {
24320,
24321,
26744,
},
["Blood Siphon"] = {
24323,
},
["Wyvern Sting"] = {
24335,
24336,
26180,
26233,
1215753,
},
["Diamond Flask"] = {
24427,
363880,
},
["Increase Spell Dam 24"] = {
24595,
25111,
},
["Intoxicating Venom"] = {
24596,
1233883,
},
["Aspect of Mar'li"] = {
24686,
},
["Aspect of Venoxis"] = {
24688,
},
["Debilitate"] = {
24725,
1288447,
1293874,
1307882,
},
["Dream Fog"] = {
24779,
24781,
367720,
367721,
367724,
367728,
446274,
446275,
449879,
},
["Summon Demented Druid Spirit"] = {
24795,
24796,
1214082,
1214086,
},
["Seeping Fog"] = {
24813,
24814,
},
["Noxious Breath"] = {
24818,
1213170,
1216479,
1216480,
1216481,
1216482,
1216483,
1216484,
1216485,
1216486,
1216487,
},
["Lightning Wave"] = {
24819,
},
["Moonkin Form (Passive)"] = {
24905,
443359,
},
["Moonkin Aura"] = {
24907,
},
["Stink Trap"] = {
24918,
},
["Nauseous"] = {
24919,
},
["Spirit Totem"] = {
25000,
25001,
},
["Mark of Nature"] = {
25040,
25041,
25042,
},
["Aura of Nature"] = {
25044,
},
["Updraft"] = {
25060,
},
["Increase Ice Dam 20"] = {
25066,
},
["Cobra Reflexes"] = {
25076,
},
["Water Mastery"] = {
25102,
},
["Increase Spell Dam 36 and 1% Crit"] = {
25113,
471402,
},
["Oozeling's Disgusting Aura"] = {
25163,
},
["Nature Weakness"] = {
25180,
},
["Arcane Weakness"] = {
25181,
},
["Itch"] = {
25185,
26077,
},
["Hive'Zara Catalyst"] = {
25187,
},
["Stinger Charge"] = {
25190,
25191,
26081,
26082,
},
["Frog Self (TEST)"] = {
25199,
},
["Abomination Spit"] = {
25262,
},
["Deadly Poison V"] = {
25349,
434316,
},
["Copy of Deadly Poison IV"] = {
25348,
},
["Consume"] = {
25371,
25373,
25374,
25410,
26196,
437764,
442299,
},
["Spit Out"] = {
25383,
},
["Thundercrash"] = {
25599,
},
["Sand Trap"] = {
25656,
},
["Poison Stinger"] = {
25748,
},
["Stinger Spray"] = {
25749,
},
["Toxic Vapors"] = {
25786,
},
["Smothering Sands"] = {
25838,
},
["Rejoin Viscidus"] = {
25896,
},
["Tranquil Air"] = {
25909,
},
["Toxin"] = {
25989,
26575,
},
["Noxious Poison"] = {
26053,
1215752,
1233901,
},
["Vekniss Catalyst"] = {
26078,
},
["Thunderstomp"] = {
26090,
26187,
26188,
1264455,
},
["Quake"] = {
26093,
},
["Ground Rupture"] = {
26478,
371049,
},
["Sand Blast"] = {
26102,
},
["Stormcaller's Wrath"] = {
26121,
},
["Enigma's Answer"] = {
26129,
},
["Avenger Judgment Bonus"] = {
26130,
},
["Trappings of Vaulted Secrets Mana Shield Bonus"] = {
26131,
},
["Eye Beam"] = {
26134,
341722,
370179,
},
["Battlegear of Eternal Justice"] = {
26135,
},
["Increase Spell Dam 53"] = {
26142,
},
["Increase Spell Dam 59"] = {
26155,
},
["Increase Spell Dam 60"] = {
26158,
},
["Burrow"] = {
26382,
},
["Digestive Acid"] = {
26220,
26476,
26479,
},
["Widow Bite"] = {
26226,
},
["Increase Spell Dam 68"] = {
26227,
},
["Increase Spell Dam 72"] = {
26395,
1232477,
},
["Acid Spray"] = {
26419,
},
["Shock Blast"] = {
26458,
},
["Increase Spell Dam 80"] = {
26459,
},
["Increase Spell Dam 76"] = {
26460,
},
["Persistent Shield"] = {
26470,
},
["Nullify"] = {
26552,
468078,
},
["Summon Toxic Slime"] = {
26577,
26584,
},
["Symbols of Unending Life"] = {
26976,
},
["Bile Vomit"] = {
27807,
469537,
},
["Detonate Mana"] = {
27819,
},
["Mana Detonation"] = {
27820,
},
["Disease Buffet"] = {
27891,
469548,
},
["Spit"] = {
27919,
},
["Positive Charge"] = {
28059,
28062,
29659,
370835,
370852,
},
["Negative Charge"] = {
28084,
28085,
29660,
370836,
370854,
},
["Polarity Shift"] = {
28089,
},
["Stalagg Chain"] = {
28096,
},
["Tesla Chain"] = {
28108,
},
["Feugen Chain"] = {
28111,
},
["Flash"] = {
28127,
},
["Slime Stream"] = {
28137,
},
["Increase Spell Dam 150"] = {
28141,
},
["Slime Spray"] = {
28157,
},
["Savage Guard"] = {
28162,
},
["Ice Guard"] = {
28164,
},
["Shadow Guard"] = {
28166,
},
["Increase Spell Dam 46"] = {
28264,
},
["Lightning Totem"] = {
28294,
28297,
},
["Ball Lightning"] = {
28299,
},
["Copy of Healing Wave"] = {
28304,
},
["Slime Bolt"] = {
28311,
32309,
},
["Slime Shot"] = {
28318,
},
["Embalming Cloud"] = {
28322,
},
["Copy of Disease Cloud"] = {
28356,
28357,
},
["Increase Spell Dam 49"] = {
28360,
1214378,
},
["Gas"] = {
28369,
30075,
},
["Toxic Gas"] = {
28370,
30074,
418442,
},
["Poison Charge"] = {
28431,
},
["Increase Spell Dam 132"] = {
28530,
},
["Transform"] = {
28533,
},
["Web Wrap"] = {
28622,
},
["Increase Spell Dam 85"] = {
28687,
},
["Increase Spell Dam 95"] = {
28693,
},
["Widow's Embrace"] = {
28797,
},
["Dreamwalker"] = {
437416,
437418,
},
["Blessing of the Claw"] = {
28750,
},
["Increase Spell Dam 51"] = {
28767,
},
["Necrotic Poison"] = {
28776,
1291932,
},
["Locust Swarm"] = {
28786,
},
["Increase Spell Dam 126"] = {
28792,
},
["Totemic Power"] = {
28824,
28825,
28826,
28827,
1220683,
1220684,
1220685,
1220686,
},
["Increase Spell Dam 113"] = {
28841,
},
["Increase Spell Dam Undead 26"] = {
28876,
},
["Increase Spell Dam Undead 58"] = {
28890,
},
["Electric Discharge"] = {
29151,
1220535,
},
["Innervate"] = {
29166,
456195,
},
["Copy of Poison Bolt Volley"] = {
29169,
},
["Healing Grace"] = {
467204,
},
["Copy of Blink"] = {
29207,
},
["Fungal Bloom"] = {
370337,
},
["Acid Volley"] = {
29325,
},
["Frost Arrow"] = {
29501,
},
["Call All Zombie Chow"] = {
29681,
29682,
},
["Poison Aura"] = {
29865,
},
["Decrepit Fever"] = {
29998,
1235327,
},
["Poison Spray"] = {
30043,
},
["Slime Burst"] = {
30109,
},
["Mutated Spores"] = {
30110,
30111,
},
["Putrid Bite"] = {
30113,
},
["Copy of Increase Spell Dam 23"] = {
30776,
},
["Increase Spell Dam 23 - Magister"] = {
30777,
},
["Increase Spell Dam 23 - Dreadmist"] = {
30778,
},
["Increase Spell Dam 23 - Devout"] = {
30779,
},
["Increase Spell Dam 23 - Elements"] = {
30780,
},
["Nature's Blessing"] = {
1315427,
},
["QATest +1000 Spell Dmg"] = {
31750,
},
["Aspect of the Viper"] = {
34074,
415424,
},
["Totemic Recall"] = {
36936,
39104,
1323420,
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
["Static Electricity"] = {
366305,
366541,
369292,
},
["Electrostatic Discharge"] = {
366315,
366645,
},
["[DNT] Static Pulse"] = {
366720,
},
["Emerald Breath"] = {
366966,
366967,
366969,
366970,
},
["Faulty Wiring"] = {
367476,
367507,
368000,
368003,
368130,
368136,
},
["Dream Breath"] = {
367884,
367886,
367887,
367888,
367897,
},
["Bouncing Bolt"] = {
368238,
368261,
},
["Nightmare Brambles"] = {
368324,
368329,
},
["Pulse Lightning"] = {
368615,
368616,
},
["[DNT] Firemaw Cosmetic Electricity"] = {
368720,
},
["[DNT] Faulty Wiring"] = {
368716,
},
["Static Overload"] = {
368724,
},
["Illusionary Rot"] = {
370100,
},
["Mask of Death"] = {
370436,
},
["Chaos Bolt"] = {
403629,
},
["Torrential Downpour"] = {
404433,
405953,
429984,
},
["Wild Strike"] = {
407973,
},
["Wild Growth"] = {
408120,
1238214,
1238215,
},
["Lifebloom"] = {
408124,
408245,
},
["Nourish"] = {
408247,
},
["Eclipse"] = {
408255,
441260,
},
["Nature's Fury"] = {
466436,
},
["Lightning Overload"] = {
408438,
},
["Maelstrom Weapon"] = {
408498,
},
["Water Shield"] = {
408510,
408511,
},
["Way of Earth"] = {
408531,
408680,
},
["Spirit of the Alpha"] = {
408696,
},
["Ancestral Guidance"] = {
409324,
409333,
409337,
},
["Chimera Shot"] = {
409433,
},
["Chimera Shot - Serpent"] = {
409493,
436393,
436394,
436395,
},
["Chimera Shot - Viper"] = {
409494,
},
["Chimera Shot - Scorpid"] = {
409495,
},
["Heart of the Lion"] = {
409583,
},
["Fury of Stormrage"] = {
414800,
},
["Spider Venom"] = {
410140,
},
["Savage Defense"] = {
410144,
},
["Necrotic Infection"] = {
410163,
},
["Living Seed"] = {
414680,
414683,
},
["Sunfire"] = {
414684,
414687,
414689,
},
["Slumbering Spirit"] = {
414722,
},
["Corrupted Lightning Shield Totem"] = {
414760,
414763,
414783,
},
["Summon Lightning VFX"] = {
415093,
},
["Coherence"] = {
415096,
},
["Mental Dexterity"] = {
415144,
},
["Healing Rain"] = {
415236,
415240,
415242,
},
["Earthliving"] = {
415292,
},
["Efflorescence"] = {
417146,
417147,
417148,
},
["Encroaching Leprosy"] = {
418441,
},
["Pickpocket"] = {
420535,
},
["On the Move"] = {
420543,
},
["Lightning Spear"] = {
420684,
},
["Main Gauche"] = {
462752,
},
["Ancestral Awakening"] = {
425858,
425861,
425864,
},
["Decoy Totem"] = {
425874,
425876,
436390,
436391,
},
["Battlefield Inspiration"] = {
426811,
434446,
},
["Battlefield Genius"] = {
427086,
427087,
427088,
427116,
427117,
427118,
427119,
427120,
427121,
},
["Battlemaster Supreme"] = {
427089,
427090,
427091,
},
["S03 - Ashenvale PvP Event - Leader Area Buff - Alliance Power Level Controller"] = {
427123,
},
["Corrosion"] = {
427625,
},
["Summon Corrosive Droplets"] = {
428700,
},
["Elemental Instability"] = {
428710,
428761,
429543,
},
["Corrosive Pool"] = {
428732,
},
["S03 - Ashenvale PvP Event - Alliance Leader Death"] = {
429432,
434436,
434698,
},
["S03 - Ashenvale PvP Event - Horde Leader Death"] = {
429436,
434435,
},
["Tidal Waves"] = {
432041,
},
["Rolling Thunder"] = {
432129,
452154,
},
["Honor Among Thieves"] = {
432266,
},
["Static Arc"] = {
433251,
442222,
442223,
442225,
442241,
},
["Torrential Burst"] = {
433254,
},
["Coming of the Storm"] = {
433354,
433559,
},
["Magnetic Pulse"] = {
433355,
433359,
433363,
433368,
460773,
461156,
461188,
1253371,
},
["Discombobulation Protocol"] = {
433398,
},
["Radiation Burn"] = {
433546,
},
["Irradiated Cloud"] = {
434165,
434167,
434168,
434948,
},
["Charged"] = {
441448,
1270893,
},
["Summon Irradiated Goo"] = {
434358,
434370,
434371,
434372,
434762,
},
["Toxic Emission"] = {
434398,
434399,
},
["Radiation Sickness"] = {
434724,
438727,
},
["Ambient Radiation"] = {
434725,
434927,
},
["Toxic Vigor"] = {
434941,
},
["Dismantle"] = {
435467,
439164,
442206,
},
["High-Yield Radiation Bomb"] = {
443813,
},
["Radiation?"] = {
436059,
},
["Bloodstorm"] = {
436413,
},
["Soul of Stromgarde"] = {
436443,
},
["Bloodbark Cleave"] = {
436481,
},
["Defense Protocol: Goodbye"] = {
436534,
},
["Frayed Wiring"] = {
436825,
436827,
},
["Binary Bleat"] = {
436828,
},
["Static Fleece"] = {
436829,
436830,
436831,
},
["Corrosive Breath"] = {
437353,
1294601,
},
["Lethargic Poison"] = {
437390,
437425,
},
["Carrion Swarm"] = {
460758,
460761,
460762,
460763,
},
["Invigoration"] = {
437999,
},
["Electrical Grid"] = {
438032,
438078,
438079,
439822,
439823,
439824,
439826,
440636,
440637,
440638,
440639,
440640,
440641,
440642,
440643,
},
["Poison Dart"] = {
438089,
1263989,
},
["Devour"] = {
438101,
447037,
448824,
},
["Nauseous Gas"] = {
438130,
438136,
446925,
},
["Gunk"] = {
438142,
},
["Hazardous Hammer"] = {
438726,
439342,
439343,
},
["Radioactive Bomb"] = {
438730,
439672,
441282,
},
["Toxic Ventilation"] = {
438732,
440471,
441455,
},
["High Voltage!"] = {
438735,
440486,
440656,
},
["Sebacious Poison"] = {
439471,
},
["Numbing Poison"] = {
439472,
},
["Atrophic Poison"] = {
439473,
},
["Tree of Life (Passive)"] = {
439734,
},
["Resourcefulness"] = {
1242688,
},
["Spirit Hunt"] = {
440609,
},
["Delayed Wing Buffet"] = {
442625,
443827,
443830,
},
["Seed of Renewal"] = {
443678,
},
["Emerald Ward"] = {
443302,
},
["Healing Blossom"] = {
443464,
},
["Statue Beam"] = {
443540,
},
["Seed of Renewal Effect"] = {
443631,
},
["Caustic Overflow"] = {
443856,
},
["[DNT] Safe zone"] = {
443910,
},
["Lucid Dreaming"] = {
445158,
445235,
449422,
},
["Acid Shot"] = {
445517,
},
["On Fire!!"] = {
445555,
},
["Acid Rain"] = {
445571,
445575,
448223,
448246,
},
["Unstable Cask"] = {
445940,
},
["Cries of Corrupted Ancestry"] = {
446219,
},
["Falling Rocks"] = {
446265,
446270,
461463,
461466,
},
["Virulent Breath"] = {
446294,
},
["Rift-ripping Roar"] = {
446298,
447280,
447282,
447283,
},
["Triple Bolt"] = {
446319,
},
["Revolting Retch"] = {
446348,
449203,
},
["Sandstorm"] = {
446388,
449288,
},
["Animate Flame"] = {
446410,
446444,
},
["Increase Spell Dam +9"] = {
446458,
},
["Dreamer's Lament"] = {
446468,
},
["Corrupted Breath"] = {
446487,
},
["Spreading Corruption"] = {
446506,
},
["Plagued Shot"] = {
446573,
},
["Dessicated Dreams"] = {
446639,
},
["Keen Eyes"] = {
446703,
},
["Roar of the Grove"] = {
446711,
446712,
},
["[DNT] Spawn Nightmare Vines"] = {
447032,
447033,
},
["Static Buildup"] = {
447267,
},
["Gla'sir"] = {
452424,
453009,
453021,
453028,
},
["Rae'lar"] = {
452430,
},
["Revealed Weakness"] = {
455868,
},
["Thunder Stomp"] = {
455991,
457614,
459290,
469878,
470103,
},
["Crescent Smash"] = {
455994,
457613,
461352,
},
["S03 - Item - T1 - Shaman - Elemental 4P Bonus"] = {
457520,
},
["S03 - Item - T1 - Shaman - Elemental 6P Bonus"] = {
457524,
},
["Crusader"] = {
458112,
},
["Dirt Mound Effect"] = {
458389,
},
["Occult Poison I"] = {
458820,
462286,
},
["Sand Bomb"] = {
458979,
458996,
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
["Corrupted Tears"] = {
460509,
460510,
460512,
460514,
460515,
},
["Fungus Explosion"] = {
460560,
},
["Thorn Whip"] = {
460658,
},
["Demonskin"] = {
460673,
},
["Nature's Grip"] = {
460684,
1294111,
},
["Weak Healing Touch"] = {
1286951,
},
["Magma Pool"] = {
461140,
},
["Totem of Earthen Vitality"] = {
461300,
},
["Law of Nature"] = {
463873,
},
["Toxic Pool"] = {
466448,
1215421,
1233911,
1234708,
},
["Cyclonic Winds"] = {
466774,
1289941,
},
["Zephyr"] = {
466870,
},
["Blessing of Hethiss"] = {
466903,
466909,
},
["Increase Spell Dam 77"] = {
466938,
},
["Squall"] = {
466987,
472870,
},
["Blessing of Hir'eek"] = {
467103,
},
["Blessing of Shirvallah"] = {
467127,
},
["Tempest"] = {
467275,
467468,
},
["Increase Spell Dam 86"] = {
467432,
},
["Fulmination"] = {
467611,
468503,
},
["Grounded Lightning"] = {
467810,
},
["Collateral Sting"] = {
467826,
},
["Roll Over!"] = {
468195,
468199,
},
["(DNT) Stop Cast"] = {
468509,
},
["(DNT) Go Cast"] = {
468513,
},
["[DNT] Demitrian Summon"] = {
468710,
},
["Unleashed Storm"] = {
468782,
},
["Caustic Slime"] = {
468925,
},
["Earth Volley"] = {
469057,
},
["Broodling Venom"] = {
469132,
},
["Idol of Feline Focus"] = {
470270,
},
["Songflower Lullaby"] = {
473399,
},
["Blessing of Neptulon"] = {
473403,
},
["Immersed"] = {
474126,
},
["Swarming Thoughts"] = {
474148,
},
["Visions of the Prophet"] = {
474198,
474214,
},
["Genesis"] = {
1213163,
},
["Resolve of the Battleguard"] = {
1213241,
},
["Curse of Decay"] = {
1213258,
1213259,
},
["Earthen Shroud"] = {
1220675,
1220678,
},
["Beacon's Companion"] = {
1213377,
},
["Tuned Force Reactive Disk"] = {
1213964,
},
["Innovation Unleashed"] = {
1213970,
},
["Increase Spell Dam 45 and 1% Crit"] = {
1214006,
},
["Divergent Lightning"] = {
1214440,
},
["Occult Poison II"] = {
1214170,
},
["Idol of Health"] = {
1214290,
},
["Increase Spell Dam 81"] = {
1214376,
},
["Increase Spell Dam 50"] = {
1214377,
},
["Increase Spell Dam 54"] = {
1214379,
},
["Increase Spell Dam 55"] = {
1214380,
1248606,
},
["Increase Spell Dam 61"] = {
1214381,
},
["Increase Spell Dam 62"] = {
1214382,
},
["Increase Spell Dam 63"] = {
1214383,
},
["Increase Spell Dam 65"] = {
1214384,
},
["Increase Spell Dam 67"] = {
1214385,
},
["Increase Spell Dam 69"] = {
1214386,
},
["Increase Spell Dam 70"] = {
1214387,
},
["Increase Spell Dam 82"] = {
1214388,
},
["Noxious Burst"] = {
1215202,
1220637,
},
["[DNT] Frenzy Ramp"] = {
1215756,
},
["Hunter Pet Healup [DNT]"] = {
1217353,
},
["Egg Sac Eruption"] = {
1218212,
},
["Rabid Frenzy"] = {
1218358,
},
["Fungus Burst"] = {
1219166,
},
["(DNT) Proximity Check"] = {
1219289,
1219290,
},
["Increase Spell Dam 96"] = {
1219415,
1220666,
},
["Increase Spell Dam 106"] = {
1220635,
},
["Increase Spell Dam 127"] = {
1220738,
},
["Light"] = {
1254290,
},
["Earthbound"] = {
1238289,
},
["Improved Stormstrike"] = {
1238931,
},
["Increase Spell Dam Undead 61"] = {
1223795,
},
["Swiftbloom"] = {
1226035,
},
["Rejuvenating"] = {
1226038,
},
["Wild Rejuvenation"] = {
1226046,
},
["Sunsurge"] = {
1226105,
},
["Moonsurge"] = {
1226106,
},
["Absolution"] = {
1226500,
},
["Swiftearth"] = {
1227088,
},
["Healing Waves"] = {
1227108,
},
["Spark of Life"] = {
1227160,
},
["Wild Fissure"] = {
1230123,
},
["Entangling Shot"] = {
1230279,
},
["Grand Crusader"] = {
1231126,
},
["Rot"] = {
1231261,
},
["Eat Apple"] = {
1231444,
},
["Rapid Poison"] = {
1231579,
},
["Tidal Force"] = {
1231585,
},
["Increase Spell Dam 169"] = {
1232153,
},
["Increase Spell Dam 157"] = {
1232155,
},
["Increase Spell Dam 144"] = {
1232157,
},
["Grand Inquisitor"] = {
1232170,
},
["Increase Spell Dam 133"] = {
1232188,
},
["Increase Spell Dam 74"] = {
1232478,
},
["Increase Spell Dam 75"] = {
1232479,
},
["Increase Spell Dam 78"] = {
1232480,
},
["[DNT] Retribution Aura"] = {
1232706,
},
["Thunder and Lava"] = {
1233835,
},
["Toxic Coagulant"] = {
1233880,
},
["Fel Timbers"] = {
1240694,
1240706,
1240707,
1263985,
},
["Harvest Curse"] = {
1242913,
},
["Soothed"] = {
1252716,
},
["Mining Skill"] = {
1265945,
1265947,
},
["Herbalism Skill"] = {
1265953,
1265956,
},
["Skinning Skill"] = {
1265955,
1265957,
},
["Nightmare Detonation"] = {
1246364,
1246365,
},
["Wind Spike"] = {
1248802,
1301968,
},
["Fel-Tainted Spittle"] = {
1248947,
},
["Fury of the Ancestors"] = {
1249012,
},
["Lingering Fel Disease"] = {
1249033,
},
["Caustic Smog Potion"] = {
1252543,
},
["Disorienting Smog Potion"] = {
1252546,
},
["Increase Spell Dam 94"] = {
1251890,
},
["Increase Strength 20 - Imperial Set"] = {
1251984,
},
["Venomous Blood"] = {
1251995,
},
["Increase Agility 18 - Imperial Set"] = {
1251987,
},
["Foul Volley"] = {
1253552,
},
["Foul Breath"] = {
1253722,
1297653,
},
["Bang a Drum"] = {
1253916,
1253958,
},
["Lift"] = {
1254021,
},
["Skunk Spray"] = {
1255938,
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
["(DNT) Mushrooms Visual Aura"] = {
1258381,
},
["Walk on Air"] = {
1259416,
1308663,
},
["Skysight"] = {
1259686,
},
["Elemental Blessing"] = {
1259688,
},
["Eureka!"] = {
1259812,
1259813,
1259817,
1259821,
1259823,
},
["Windblast"] = {
1260576,
},
["Rotting Spit"] = {
1263733,
},
["Wind Cleave"] = {
1263979,
},
["Sonic Blast"] = {
1264478,
1264479,
1264480,
1264481,
1264482,
},
["Dreamfall"] = {
1269185,
1327341,
},
["Assimilation"] = {
1269532,
},
["Malignancy"] = {
1269624,
},
["Silken Tomb"] = {
1269632,
1269767,
1269770,
},
["Dust Storm"] = {
1316382,
},
["Cosmic Wrath"] = {
1270178,
},
["Rootbound Agony"] = {
1270260,
},
["Emerald Lightning"] = {
1270262,
1296416,
},
["Wind Strike"] = {
1270400,
},
["Crushing Brambles"] = {
1270998,
1271000,
1271001,
},
["Anguished Outburst"] = {
1271091,
},
["Tame Vuldren"] = {
1271102,
},
["Gruesome Wail"] = {
1271848,
},
["Writhing Agony"] = {
1271867,
},
["Halaan's Gift"] = {
1272014,
},
["Storm Leap"] = {
1272962,
},
["Apply Poultice"] = {
1276047,
1311523,
},
["Tame Boar"] = {
1277851,
},
["Tame Wolf"] = {
1278060,
},
["Tame Bear"] = {
1278061,
},
["Tame Crawler"] = {
1280004,
},
["Tame Galestrider"] = {
1280044,
},
["Channeling Crystal"] = {
1285983,
},
["Howling Wind"] = {
1286358,
},
["Prismatic Affliction"] = {
1286043,
1288607,
},
["Strength of the Moon"] = {
1307848,
},
["Bloom"] = {
1288559,
1290041,
1328622,
},
["Emerald Weakness"] = {
1289126,
},
["Emerald Influence"] = {
1289127,
},
["Astral Weakness"] = {
1289131,
},
["Astral Influence"] = {
1289132,
},
["Mass Insect Swarm"] = {
1289133,
},
["Lunar Guidance"] = {
1289134,
1289135,
},
["Savage Guidance"] = {
1289138,
1289139,
},
["Rooted"] = {
1312340,
},
["Sigmoid Revenge"] = {
1291099,
},
["Dream Venom"] = {
1291806,
},
["Plague Nova"] = {
1293327,
},
["Thorncurse"] = {
1293333,
},
["Farsen's Far Sight"] = {
1293681,
},
["Swine Fists"] = {
1293782,
},
["Poison Spear"] = {
1294189,
},
["Poison Trap"] = {
1295579,
},
["Recycled Power"] = {
1297672,
},
["Increase Spell Dam Undead 32"] = {
1298518,
},
["Reeking Miasma"] = {
1298627,
1298630,
},
["Electrocuted"] = {
1299444,
},
["Demonic Energy"] = {
1302191,
},
["Magnetize"] = {
1302357,
},
["Electrocute"] = {
1302717,
1302718,
},
["Photosynthesized"] = {
1302875,
},
["Mana Leak"] = {
1303505,
},
["Bulwark of Lost Seasons"] = {
1306677,
},
["Lightning Aura"] = {
1307008,
1307018,
},
["Mark of Ala'ro"] = {
1307370,
},
["Rootbinder's Will"] = {
1307520,
},
["Prism of Duality"] = {
1308131,
},
["Poisoned Blades"] = {
1308474,
},
["Awakening"] = {
1312364,
},
["Breath of Decay"] = {
1315237,
},
["Putrefaction"] = {
1315449,
},
["Spore Explosion"] = {
1315458,
},
["Passive DoT"] = {
1315859,
},
["Grounded Electroshock"] = {
1315996,
},
["Forceful Wrath"] = {
1316680,
},
["Scented Runewood Brooch"] = {
1318324,
},
["Mod Creature Spell Hit Chance"] = {
1319206,
},
["Mod Creature Haste"] = {
1319446,
},
["Desert Winds"] = {
1320580,
},
["Mend Windstone"] = {
1320965,
},
["Gather Data"] = {
1320972,
},
["Unearthed Barrier"] = {
1324685,
},
["L70 ETC Earthquake"] = {
1325800,
},
["Blackthorne's Ward"] = {
1326056,
},
["Warstomp"] = {
1327245,
},
["Turn Evil"] = {
1328372,
1328373,
1328374,
},
["Arcanum of Binding"] = {
1314330,
},
["Embrine"] = {
1282842,
1282843,
1282844,
},
["Germinate"] = {
1291515,
1291548,
},
["Spores"] = {
1291516,
},
["Blinded"] = {
1291554,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
