local _, database = ...
if database.expansion ~= "Forever" or database.spellDataLoaded then return end

local spells = {
["Fear (NYI)"] = {
16,
},
["Stun"] = {
20310,
},
["Lesser Invisibility"] = {
7870,
},
["Editor Test Spell"] = {
68,
},
["Cripple"] = {
11443,
12552,
20812,
29212,
402808,
1238366,
1239241,
1250426,
},
["Spellstone"] = {
128,
},
["Detect Invisibility"] = {
11743,
16882,
},
["Corruption"] = {
7648,
11671,
11672,
16402,
18376,
21068,
23439,
23642,
468242,
1213450,
1219428,
1223963,
},
["Call of the Void"] = {
271,
},
["Taunt"] = {
26281,
},
["Shadowskin"] = {
409,
},
["Shadowskin II"] = {
410,
},
["Shadowskin III"] = {
411,
},
["Mind Soothe"] = {
453,
8192,
10953,
},
["Wyatt Test"] = {
514,
28601,
28605,
},
["Feral Spirit"] = {
440580,
},
["Fade"] = {
586,
9578,
9579,
9592,
10941,
10942,
},
["Shadow Word: Pain"] = {
10892,
10893,
10894,
11639,
14032,
15654,
17146,
19776,
23268,
23952,
24212,
27605,
450646,
1226589,
},
["Mind Control"] = {
10911,
10912,
11446,
1213332,
},
["Fear"] = {
1283934,
12096,
12542,
22678,
26070,
26580,
27641,
27990,
29168,
30002,
411959,
469521,
469793,
469879,
1213452,
1222563,
1247087,
1271593,
1323802,
1324448,
1324451,
1324453,
1313471,
},
["Shadow Bolt"] = {
686,
1283362,
1106,
7641,
9613,
11659,
11660,
11661,
12471,
12739,
14122,
15232,
15472,
15537,
16410,
16783,
17393,
17434,
17435,
17509,
18111,
18164,
19728,
19729,
20298,
20791,
20807,
20816,
20825,
21077,
21141,
22336,
22677,
24668,
26006,
29317,
350026,
402790,
429434,
446258,
446361,
450659,
460749,
461279,
461280,
1225482,
1226282,
1248147,
1293421,
1302768,
1303228,
1289322,
},
["Demon Skin"] = {
687,
20798,
},
["Summon Imp"] = {
688,
11939,
23503,
462863,
1320183,
},
["Drain Life"] = {
7651,
11699,
11700,
12693,
16608,
17173,
17238,
17620,
18557,
18817,
20743,
24300,
24435,
24618,
27994,
403677,
403685,
403686,
403687,
403688,
403689,
1213864,
1213873,
1310087,
},
["Summon Felhunter"] = {
691,
23500,
},
["Terror (TEST)"] = {
692,
},
["Create Soulstone"] = {
20022,
20752,
20755,
20756,
20757,
},
["Summon Voidwalker"] = {
697,
12746,
23501,
},
["Ritual of Summoning"] = {
698,
1229506,
1326140,
},
["Sleep"] = {
8399,
9159,
12098,
15970,
20663,
20669,
20989,
24664,
450662,
460756,
462058,
462577,
1222578,
1326114,
},
["Curse of Weakness"] = {
1283361,
7646,
11707,
11708,
11980,
12493,
12741,
17227,
18267,
21007,
},
["Curse of Recklessness"] = {
704,
7658,
7659,
11717,
16231,
1225841,
},
["Demon Armor"] = {
11733,
11734,
11735,
12956,
13787,
},
["Banish"] = {
710,
8994,
18647,
24466,
27565,
457569,
465352,
1324462,
1324463,
},
["Summon Succubus"] = {
712,
8722,
23502,
},
["Summon Incubus"] = {
713,
},
["Health Funnel"] = {
11693,
11694,
11695,
16569,
},
["Shadow Protection"] = {
7235,
7241,
7243,
7244,
10957,
10958,
16874,
},
["Bane of Agony"] = {
11711,
11712,
11713,
},
["Curse of Idiocy"] = {
1010,
},
["Sacrifice"] = {
7812,
19438,
19440,
19441,
19442,
19443,
22651,
},
["Subjugate Demon"] = {
1098,
11725,
11726,
20882,
1324468,
},
["Shadow Nova II"] = {
1112,
},
["Chaos Shield"] = {
1116,
},
["Drain Soul"] = {
1120,
8288,
8289,
11675,
},
["Inferno"] = {
24670,
},
["Life Tap"] = {
11687,
11688,
11689,
31818,
468029,
},
["Curse of Tongues"] = {
1302039,
11719,
12889,
13338,
15470,
25195,
402794,
444046,
},
["Mind Vision"] = {
10909,
450108,
1221421,
1221422,
},
["Create Spellstone"] = {
17727,
17728,
},
["Touch of Weakness"] = {
2652,
2943,
19249,
19251,
19252,
19253,
19254,
19261,
19262,
19264,
19265,
19266,
28598,
},
["Soul Steal"] = {
2689,
},
["Soul Steal Effect"] = {
2690,
},
["Mana Burn"] = {
2691,
8129,
8131,
10874,
10875,
10876,
11981,
12745,
13321,
14033,
15785,
15800,
15980,
17615,
17630,
20817,
22189,
22936,
22947,
25779,
26046,
26049,
27992,
28301,
29310,
348789,
1213331,
},
["Shadow Staff"] = {
27338,
},
["Mind Bomb Effect"] = {
2797,
},
["Devouring Plague"] = {
2944,
19276,
19277,
19278,
19279,
19280,
},
["Dark Sacrifice"] = {
1277324,
1277325,
1277326,
1277327,
1277328,
},
["Curse of Stalvan"] = {
3105,
},
["Summon Eliza's Guard"] = {
3107,
},
["Touch of Death"] = {
3108,
},
["Presence of Death"] = {
3109,
},
["Disease Touch"] = {
3234,
},
["Rancid Blood"] = {
3322,
},
["Curse of Thule"] = {
3237,
},
["Plague Cloud"] = {
3256,
12001,
15728,
},
["Savage Rage"] = {
3258,
},
["Touch of Ravenclaw"] = {
3263,
},
["Blessing of Thule"] = {
3269,
},
["Fatigued"] = {
3271,
},
["Dire Wolf (TEST)"] = {
3362,
},
["Rage of Thule"] = {
3387,
},
["Soul Rend"] = {
3405,
},
["Plague Mind"] = {
3429,
1303209,
},
["Wandering Plague"] = {
3436,
3439,
8247,
450606,
450607,
450640,
},
["Enslave"] = {
3442,
},
["Spirit Steal"] = {
3477,
},
["Wail of Nightlash"] = {
3485,
},
["Deafening Screech"] = {
3589,
},
["Summon Dalaran Serpent"] = {
3615,
},
["Black Arrow"] = {
3674,
14296,
20733,
},
["Torment"] = {
3716,
7809,
7810,
7811,
11774,
11775,
446391,
1231012,
},
["Ward of Laze Passive"] = {
3825,
},
["Ward of Laze effect"] = {
3826,
},
["Consuming Rage"] = {
4514,
7750,
},
["Extract Essence"] = {
4538,
},
["Wither Touch"] = {
4974,
13483,
},
["Flee"] = {
1243419,
1270031,
1282693,
},
["Voidwalker"] = {
5108,
460201,
},
["Call of the Grave"] = {
5137,
12020,
17831,
},
["Drain Mana"] = {
11703,
11704,
25671,
25676,
25754,
25755,
26457,
26559,
26639,
1215779,
1215781,
1216500,
1216501,
1324196,
1324200,
1324229,
},
["Draw of Thistlenettle"] = {
5219,
},
["Voidwalker Guardian"] = {
5252,
},
["Cursed Blade"] = {
5271,
462228,
},
["Howl of Terror"] = {
5484,
17928,
},
["Darken Vision"] = {
5514,
},
["Create Healthstone"] = {
6201,
11729,
11730,
23813,
23814,
23815,
28023,
},
["Summon Felsteed"] = {
5784,
},
["Banshee Curse"] = {
5884,
16867,
17105,
1306983,
},
["Nostalgia"] = {
6199,
},
["Shadow Ward"] = {
11739,
11740,
},
["Bloodtooth's Totum"] = {
6239,
},
["Blood Pact"] = {
6307,
7804,
7805,
11766,
11767,
},
["Feedback"] = {
6347,
13896,
19267,
19268,
19269,
19270,
19271,
19273,
19274,
19275,
447549,
},
["Seduction"] = {
6358,
},
["Soothing Kiss"] = {
6360,
7813,
11784,
11785,
},
["Ilkrud's Guardians"] = {
6487,
},
["Ground Tremor"] = {
469065,
},
["Decisive Strike"] = {
455987,
455989,
457191,
457612,
461330,
},
["Terrifying Screech"] = {
6605,
},
["Silence"] = {
15487,
1224125,
1324427,
},
["Mark of Shame"] = {
6767,
},
["Death Coil"] = {
6789,
17925,
17926,
28412,
1324459,
},
["Death Bed"] = {
6894,
},
["Curse of Thorns"] = {
6909,
6910,
16247,
16248,
1304472,
1304473,
},
["Curse of the Shadowhorn"] = {
6922,
},
["Chest Pains"] = {
6945,
447555,
},
["Curse of the Bleakheart"] = {
6946,
},
["Curse of the Bleakheart Proc"] = {
6947,
},
["Blood Leech"] = {
6958,
24437,
},
["Forsaken Skill: Swords"] = {
7038,
},
["Forsaken Skill: Axes"] = {
7039,
},
["Forsaken Skill: Daggers"] = {
7040,
},
["Forsaken Skill: Maces"] = {
7041,
},
["Forsaken Skill: Staves"] = {
7042,
},
["Forsaken Skill: Bows"] = {
7043,
},
["Forsaken Skill: Guns"] = {
7044,
},
["Forsaken Skill: 2H Axes"] = {
7045,
},
["Forsaken Skill: 2H Maces"] = {
7046,
},
["Forsaken Skill: 2H Swords"] = {
7047,
},
["Forsaken Skill: Defense"] = {
7048,
},
["Forsaken Skill: Fire"] = {
7049,
},
["Forsaken Skill: Frost"] = {
7050,
},
["Forsaken Skill: Holy"] = {
7051,
},
["Forsaken Skill: Shadow"] = {
7053,
},
["Forsaken Skills"] = {
7054,
},
["Haunting Spirits"] = {
7057,
},
["Veil of Shadow"] = {
7068,
17820,
22687,
23224,
24674,
28440,
455350,
460755,
},
["Enraging Aura"] = {
7069,
},
["Wild Rage"] = {
7072,
},
["Screams of the Past"] = {
7074,
},
["Intimidation"] = {
7093,
},
["Curse of Mending"] = {
7098,
7099,
15730,
15731,
},
["Contagion of Rot"] = {
7102,
7103,
},
["Dark Restore"] = {
7106,
},
["Summon Wolfguard Worg"] = {
7107,
},
["Anti-Magic Shield"] = {
7121,
19645,
24021,
1301635,
},
["Blood Tap"] = {
7122,
},
["Arugal's Gift"] = {
7124,
},
["Wavering Will"] = {
7127,
},
["Shadow Port"] = {
7136,
7586,
7587,
},
["Fel Stomp"] = {
7139,
},
["Expose Weakness"] = {
7140,
},
["Dark Offering"] = {
7154,
24804,
1216119,
1218375,
},
["Soul Siphon"] = {
7290,
9373,
18371,
1286301,
},
["Soul Drain"] = {
7295,
},
["Terrify"] = {
7399,
},
["Howling Rage"] = {
7481,
7483,
7484,
},
["Butcher Drain"] = {
7485,
7486,
},
["Call Bleak Worg"] = {
7487,
},
["Call Slavering Worg"] = {
7488,
},
["Call Lupine Horror"] = {
7489,
},
["Void Bolt"] = {
7588,
21066,
22709,
1327241,
},
["Arugal's Curse"] = {
7621,
},
["Dominate Mind"] = {
7645,
14515,
15859,
20604,
20740,
429687,
429688,
1213356,
},
["Hex of Ravenclaw"] = {
7655,
7656,
7657,
},
["Transformation"] = {
7671,
},
["Wailing Dead"] = {
7713,
},
["Shared Bonds"] = {
7761,
},
["Lash of Pain"] = {
7814,
7815,
7816,
11778,
11779,
11780,
15968,
15969,
21987,
},
["Transform Victim"] = {
7821,
},
["Clone"] = {
7952,
14146,
27890,
},
["Naralex's Nightmare"] = {
7967,
},
["Nullify Mana"] = {
7994,
},
["Druid's Slumber"] = {
8040,
},
["Sleepy"] = {
8064,
},
["Mind Blast"] = {
8092,
8102,
8103,
8104,
8105,
8106,
10945,
10946,
10947,
13860,
15587,
17194,
17287,
20830,
26048,
425233,
426493,
474402,
1213336,
1222574,
1232743,
1326990,
},
["Psychic Scream"] = {
8122,
8124,
10888,
10890,
13704,
15398,
22884,
26042,
27610,
437928,
},
["Befuddlement"] = {
8140,
},
["Super Invis"] = {
1221579,
},
["Chain Burn"] = {
8211,
24684,
441450,
},
["Enlarge"] = {
22710,
},
["Run Away!"] = {
8225,
},
["Cursed Blood"] = {
8267,
8268,
},
["Mind Tremor"] = {
8272,
},
["Curse of Blood"] = {
8282,
1283087,
12279,
15042,
16098,
24673,
446362,
},
["Hex of Ravenclaw Removal"] = {
8320,
},
["Control Machine"] = {
8345,
},
["Leech Pulse"] = {
8433,
8434,
},
["Vengeance"] = {
435112,
},
["Summon Effect"] = {
8677,
},
["Slave Drain"] = {
8809,
},
["Ward of Zanzil Passive"] = {
8833,
},
["Ward of Zanzil Effect"] = {
8834,
},
["Hex of Weakness"] = {
9035,
19281,
19282,
19283,
19284,
19285,
25816,
},
["Shadow Bolt Volley"] = {
9081,
14887,
15245,
17228,
20741,
21341,
22665,
22878,
25586,
27382,
27383,
27646,
27831,
28407,
28448,
28599,
429429,
438350,
460753,
460754,
462590,
469156,
1220515,
1242440,
1280356,
1327251,
},
["Deep Sleep"] = {
9256,
469155,
},
["Increase Shadow Dam 16"] = {
9324,
},
["Increase Shadow Dam 17"] = {
9325,
},
["Increase Shadow Dam 19"] = {
9326,
},
["Increase Shadow Dam 20"] = {
9327,
},
["Increase Shadow Dam 21"] = {
9328,
},
["Rift Beacon"] = {
9614,
462498,
},
["Shadow Shell"] = {
9657,
1283366,
},
["Thaumaturgy Channel"] = {
21029,
},
["Reconstruct"] = {
10260,
},
["Slush"] = {
10267,
},
["Decimate"] = {
13459,
},
["Rebuild"] = {
10345,
13951,
},
["Spirit Shock"] = {
10794,
},
["Flames of Chaos"] = {
10857,
},
["Call of Ilifar"] = {
10865,
},
["Call of Felcular"] = {
10867,
},
["Soul Bite"] = {
11016,
},
["Summon Witherbark Felhunter"] = {
11017,
},
["Ward of Zum'rah"] = {
11088,
1294256,
1294258,
},
["Ward of Zum'rah Passive"] = {
11087,
},
["Death & Decay"] = {
11433,
},
["Withered Touch"] = {
11442,
},
["Bone Armor"] = {
11445,
16431,
18828,
1220517,
1266680,
},
["Curse of the Elements"] = {
402792,
440892,
1311676,
1311677,
1311680,
},
["Create Healthstone (Major)"] = {
20018,
23819,
23820,
23821,
},
["Antu'sul's Salvation"] = {
11890,
},
["Warder Despawn"] = {
11893,
},
["Antu'sul's Minion"] = {
11894,
},
["Curse of the Dreadmaul"] = {
11960,
11961,
},
["Enfeeble"] = {
11963,
1288558,
1290040,
},
["Shadow Shield"] = {
12040,
22417,
450654,
},
["Poof"] = {
12244,
},
["Amplify Damage"] = {
12248,
12738,
},
["Curse of Tuten'kash"] = {
12255,
},
["Hex of Jammal'an"] = {
12479,
12480,
12483,
},
["Frailty"] = {
12530,
446364,
1223265,
},
["Spitelash"] = {
12545,
12546,
},
["Summon Treasure Horde"] = {
12554,
},
["Summon Treasure Horde Visual"] = {
12564,
},
["Enlightenment"] = {
12655,
},
["Soul Consumption"] = {
12667,
},
["Hukku's Guardians"] = {
12790,
446360,
},
["Mordresh's Shield"] = {
12843,
},
["Cause Insanity"] = {
12888,
24327,
26079,
474400,
1289434,
},
["Deep Slumber"] = {
12890,
},
["Forcefield Collapse"] = {
13235,
},
["Firegut Fear Storm"] = {
13488,
},
["Curse of the Deadwood"] = {
13583,
},
["Wracking Pains Proc"] = {
13616,
23771,
},
["Wracking Pains"] = {
13619,
},
["Shadow Storm"] = {
14297,
26546,
26555,
},
["Aural Shock"] = {
14538,
},
["Increase Shadow Dam 23"] = {
14793,
},
["Increase Shadow Dam 24"] = {
14794,
},
["Curse of Agony"] = {
14868,
14875,
17771,
18266,
18671,
462250,
1233077,
},
["Shadow Bolt Misfire"] = {
14871,
},
["Shadow Weaving"] = {
15258,
},
["Blackout"] = {
15269,
},
["Spirit Tap"] = {
15271,
},
["Vampiric Embrace"] = {
15286,
15290,
461966,
1237618,
},
["Mind Flay"] = {
15407,
16568,
17165,
17311,
17312,
17313,
17314,
18807,
22919,
23953,
26044,
26143,
28310,
29407,
368292,
368315,
412526,
474204,
474268,
1215740,
},
["Shadowform"] = {
15473,
16592,
22917,
426223,
1213334,
},
["Cadaver Worms"] = {
16143,
},
["Ribbon of Souls"] = {
16243,
22743,
},
["Debilitating Touch"] = {
16333,
},
["Haunting Phantoms"] = {
16336,
},
["Summon Rockwing Gargoyles"] = {
16381,
},
["Piercing Shadow"] = {
16429,
1238321,
1238322,
},
["Soul Tap"] = {
16430,
24619,
},
["Judge's Gavel"] = {
16451,
},
["Banshee Wail"] = {
16565,
16868,
},
["Tainted Mind"] = {
16567,
},
["Piercing Screech"] = {
16576,
},
["Shadow Shock"] = {
16583,
17234,
17289,
17399,
17439,
18663,
19460,
20603,
22575,
24458,
24459,
24616,
30138,
1320509,
},
["Dark Whispers"] = {
16587,
},
["Dark Mending"] = {
19775,
364908,
},
["Create Item Visual (DND)"] = {
16633,
},
["Mend Dragon"] = {
16637,
},
["Smokey"] = {
16714,
16715,
},
["Draining Blow"] = {
16793,
},
["Enchanting Lullaby"] = {
16798,
},
["Banshee Shriek"] = {
16838,
},
["Ancestor's Vengeance"] = {
16939,
},
["Blood Frenzy"] = {
445286,
},
["Devour Magic"] = {
19505,
19731,
19734,
19736,
462868,
1302511,
},
["Decay"] = {
446393,
446810,
449379,
},
["Shadow Barrier"] = {
17151,
1238320,
1238891,
1239100,
},
["Summon Scarlet Hound"] = {
17164,
},
["Shadow Shot"] = {
17171,
1283365,
18649,
},
["Curse of Vengeance"] = {
17213,
},
["Upgrade Zigguraut"] = {
17224,
17236,
17237,
17239,
17240,
17241,
17242,
},
["Possess"] = {
17244,
19832,
23014,
},
["Balnazzar Transform"] = {
17288,
1326154,
},
["The Black Sleep"] = {
17446,
},
["Unholy Aura"] = {
17466,
17467,
27987,
27988,
28340,
28341,
},
["Death Pact"] = {
17471,
17472,
17698,
1242446,
},
["Raise Dead"] = {
17473,
17475,
17476,
17477,
17478,
17479,
17480,
1242436,
1242441,
1242442,
1242443,
1242444,
},
["Corpse Explosion"] = {
17616,
},
["Summon Risen Lackey"] = {
17618,
},
["Wail of Souls"] = {
17631,
28459,
28460,
},
["Image Projection"] = {
17652,
},
["Marduk's Curse"] = {
17692,
},
["Defiling Aura"] = {
17695,
17697,
},
["Consuming Shadows"] = {
17715,
17716,
24614,
24615,
},
["Greater Spellstone"] = {
17729,
},
["Major Spellstone"] = {
17730,
},
["Suffering"] = {
17735,
17750,
17751,
17752,
},
["Curse of the Plague Rat"] = {
17738,
},
["Consume Shadows"] = {
17767,
17850,
17851,
17852,
17853,
17854,
},
["Summon Illusions"] = {
17773,
},
["Shadow Vulnerability"] = {
17794,
},
["Shadowburn"] = {
17877,
18867,
18868,
18869,
18870,
18871,
},
["Decrease Mana Cost - Shadow"] = {
17912,
},
["Shadow Trance"] = {
17941,
},
["Shadowguard"] = {
18137,
19308,
19309,
19310,
19311,
19312,
28376,
28377,
28378,
28379,
28380,
28381,
28382,
421248,
466219,
466266,
},
["Draining Touch"] = {
18152,
462665,
},
["Curse of Exhaustion"] = {
18223,
},
["Siphon Life"] = {
18265,
18879,
18880,
18881,
1242957,
},
["Amplify Curse"] = {
18288,
},
["Siphon Health"] = {
18653,
18654,
},
["Bane of Doom Effect"] = {
18662,
},
["Fel Domination"] = {
18708,
},
["Swallow Soul"] = {
18759,
18761,
},
["Demonic Sacrifice"] = {
18788,
},
["Fel Stamina"] = {
18790,
},
["Touch of Fire"] = {
18791,
},
["Fel Energy"] = {
18792,
},
["OLDSoul Link Effect"] = {
18814,
},
["Dark Energy"] = {
18948,
},
["Soul Link"] = {
19028,
25228,
},
["Spell Lock"] = {
19244,
19647,
24259,
},
["Ancient Dread"] = {
19365,
},
["Ancient Despair"] = {
19369,
},
["Ancient Hysteria"] = {
19372,
},
["Panic"] = {
19408,
461125,
},
["Frenzy"] = {
21340,
1327978,
},
["Tainted Blood"] = {
19478,
19655,
19656,
19660,
},
["Tainted Blood Effect"] = {
19479,
19652,
19653,
19654,
},
["Paranoia"] = {
19480,
},
["Devour Magic Effect"] = {
19658,
19732,
19733,
19735,
},
["Impending Doom"] = {
19702,
460931,
},
["Lucifron's Curse"] = {
19703,
460932,
465192,
465193,
},
["Gehennas' Curse"] = {
19716,
461232,
461233,
463269,
463275,
},
["Dark Strike"] = {
19777,
22574,
},
["Life Steal"] = {
20004,
},
["Unholy Curse"] = {
20006,
},
["Aegis of Ragnaros"] = {
20620,
},
["Vampiric Aura"] = {
20809,
20810,
},
["Curse of the Tribes"] = {
21048,
},
["Capture Soul"] = {
21054,
},
["Mark of Kazzak"] = {
21056,
21058,
},
["Twisted Reflection"] = {
21064,
},
["Corrupted Fear"] = {
21330,
},
["Reactive Fade"] = {
21976,
},
["Warlock Terror"] = {
21898,
},
["Engulfing Shadows"] = {
27860,
},
["Blue Beam"] = {
22203,
470052,
1253931,
1270602,
},
["Trigger Blue Beam"] = {
22205,
},
["Purple Hands"] = {
22313,
},
["Curse of Impotence"] = {
22371,
1235328,
},
["Intense Pain"] = {
22478,
},
["Shadow Flame"] = {
22539,
22682,
22992,
22993,
368942,
},
["Nefarian's Barrier"] = {
22663,
},
["Shadowblink"] = {
22664,
22668,
22669,
22670,
22671,
22672,
22673,
22674,
22675,
22676,
22681,
},
["Shadow Command"] = {
22667,
},
["Bellowing Roar"] = {
445498,
},
["Spirit of Runn Tum"] = {
22735,
},
["Summon Doomguard"] = {
22865,
},
["Summon Netherwalker"] = {
22876,
},
["Eye of Immol'thar"] = {
22899,
22909,
},
["Body Switch"] = {
22900,
22901,
},
["Lash of Submission"] = {
23016,
},
["Crystal Prison Dummy DND"] = {
23019,
},
["Ritual Bell Aura"] = {
23117,
},
["Black March Blessing"] = {
23120,
},
["Brood Affliction: Black"] = {
23154,
},
["Summon Dreadsteed"] = {
23161,
},
["Demonic Frenzy"] = {
1221576,
},
["Demoralize"] = {
402811,
},
["Dreadful Fright"] = {
23275,
},
["Shadow Scythe"] = {
23278,
},
["Demonic Doom"] = {
23298,
},
["Copy of Shadow Bolt"] = {
23305,
},
["Shadow of Ebonroc"] = {
23340,
23394,
},
["Berserk"] = {
23397,
},
["Involuntary Transformation"] = {
23398,
},
["Corrupted Healing"] = {
23401,
23402,
1310993,
},
["Wild Magic"] = {
23410,
},
["Paralyze"] = {
23414,
},
["Siphon Blessing"] = {
23418,
},
["Corrupted Totems"] = {
23424,
23425,
},
["Summon Infernals"] = {
23426,
23427,
},
["Corrupt Weapon"] = {
23436,
},
["Create Soul Shard"] = {
23464,
},
["Create Healthstone (Minor)"] = {
23517,
23518,
23519,
},
["Create Healthstone (Lesser)"] = {
23520,
23521,
23522,
},
["Meeting Stone Summon"] = {
23598,
},
["Twisting Nether"] = {
1237317,
},
["Sayge's Dark Fortune of Strength"] = {
23735,
1304782,
},
["Sayge's Dark Fortune of Agility"] = {
23736,
1304780,
},
["Sayge's Dark Fortune of Stamina"] = {
23737,
1304778,
},
["Sayge's Dark Fortune of Spirit"] = {
23738,
1304775,
},
["Master Demonologist"] = {
23759,
23760,
23761,
23762,
23784,
23785,
23830,
23831,
23832,
427739,
1214098,
1214100,
1214101,
1214102,
},
["Sayge's Dark Fortune of Intelligence"] = {
23766,
1304772,
},
["Sayge's Dark Fortune of Armor"] = {
23767,
1304771,
},
["Sayge's Dark Fortune of Damage"] = {
23768,
1304769,
},
["Sayge's Dark Fortune of Resistance"] = {
23769,
1304767,
},
["Create Healthstone (Greater)"] = {
23816,
23817,
23818,
},
["Mind Exhaustion"] = {
23958,
28727,
29051,
},
["Spirit Burst"] = {
24050,
24051,
},
["Summon Voodoo Spirit"] = {
24052,
},
["Hatch Eggs"] = {
24083,
},
["Brain Wash"] = {
24261,
},
["Summon Brain Wash Totem"] = {
24262,
},
["Delusions of Jin'do"] = {
24306,
},
["Summon Shade of Jin'Do"] = {
24308,
},
["Blood Siphon"] = {
24324,
},
["Corrupted Blood"] = {
24328,
444253,
444255,
444261,
444273,
444280,
444284,
444285,
444286,
444290,
444291,
469105,
469110,
469114,
469115,
},
["Shadow Resistance"] = {
27535,
28769,
1215512,
},
["Arcane Resistance"] = {
28770,
},
["Blood Funnel"] = {
24617,
},
["Summon Mad Voidwalkers"] = {
24622,
},
["Summon Van'Cleef"] = {
24623,
},
["Summon Mutanus the Devourer"] = {
24624,
},
["Summon Aku'mai"] = {
24625,
},
["Summon Cannon Master Willey"] = {
24626,
},
["Summon Postmaster Malown"] = {
24627,
},
["Summon Amnennar the Coldbringer"] = {
24628,
},
["Debilitate"] = {
1240749,
},
["Summon Spirit Shade"] = {
24810,
1213998,
1214003,
},
["Draw Spirit"] = {
24811,
1213996,
1214002,
},
["Shadow Bolt Whirl"] = {
24820,
24821,
24822,
24823,
24834,
24835,
24836,
24837,
24838,
1213997,
},
["Black Sapphire"] = {
24893,
},
["Corruption of the Earth"] = {
24910,
},
["Frost Tomb"] = {
367718,
},
["Shadow Weakness"] = {
25183,
},
["Wings of Despair"] = {
25260,
},
["Mind Shatter"] = {
25774,
},
["Soul Corruption"] = {
25805,
},
["Creature of Nightmare"] = {
25806,
},
["Frightening Shriek"] = {
25815,
},
["Aura of Fear"] = {
25820,
26641,
28313,
28315,
1294620,
},
["Dark Glare"] = {
26029,
},
["Doomcaller Reduced Shadow Bolt Cost"] = {
26117,
},
["Stormcaller Spelldamage Bonus"] = {
26119,
},
["Copy of Piercing Screech"] = {
26378,
},
["Defile"] = {
27177,
27178,
27183,
27192,
27193,
27194,
27195,
27196,
27197,
27198,
27199,
27200,
},
["Shadow Wrath"] = {
27286,
},
["Holy Resistance"] = {
27536,
1215513,
},
["Baron Rivendare's Soul Drain"] = {
27640,
},
["Summon Bone Minions"] = {
27687,
},
["Bone Shield"] = {
27688,
},
["Summon Bone Minion"] = {
27690,
27691,
27692,
27693,
},
["Summon Bone Mages"] = {
27695,
},
["Summon Bone Mage"] = {
27696,
27697,
27698,
27699,
},
["Shadow Fissure"] = {
27810,
},
["Void Blast"] = {
27812,
},
["Copy of Wandering Plague"] = {
27857,
},
["Scourge Strike"] = {
28265,
},
["Copy of Corruption"] = {
28309,
},
["Breath of Sargeras"] = {
28342,
28352,
},
["Veil of Darkness"] = {
28350,
1236265,
1236339,
},
["Summon Ghosts of Naxxramas"] = {
28389,
},
["Chains of Kel'Thuzad"] = {
28408,
28409,
28410,
},
["Aura of Agony"] = {
28413,
},
["Shadow Burst"] = {
28447,
},
["Dark Blast"] = {
28457,
28458,
},
["Life Drain"] = {
28542,
1266011,
},
["Test Curse of Agony"] = {
28608,
},
["Elemental Vulnerability"] = {
28772,
},
["Mark"] = {
28836,
},
["Void Zone"] = {
28863,
431681,
431688,
431690,
1238785,
1238926,
},
["Consumption"] = {
28865,
1239256,
},
["Lich Slap"] = {
28873,
},
["Summon Spirit of Mograine"] = {
28928,
},
["Summon Spirit of Blaumeux"] = {
28931,
},
["Summon Spirit of Korth'azz"] = {
28932,
},
["Summon Spirit of Zeliek"] = {
28934,
},
["Maypole"] = {
29134,
29160,
},
["Stygian Grasp"] = {
29164,
1219270,
1220520,
},
["Corrupted Mind"] = {
29184,
29185,
29194,
29195,
29196,
29197,
29198,
29199,
29201,
},
["Inevitable Doom"] = {
29204,
438501,
},
["Curse of the Plaguebringer"] = {
29213,
},
["Wrath of the Plaguebringer"] = {
29214,
},
["Kel'Thuzad Channel Effect"] = {
29422,
},
["Kel'Thuzad Channel"] = {
29423,
},
["Shadowbolt"] = {
29640,
},
["Copy of Fear"] = {
30001,
},
["Retching Plague"] = {
30079,
30080,
30081,
},
["Summoned Imp"] = {
30794,
},
["Summoned Succubus"] = {
30795,
},
["Summoned Voidwalker"] = {
30796,
},
["Summoned Felhunter"] = {
30797,
},
["Self Fear"] = {
31365,
},
["Shadowfiend"] = {
34433,
440054,
},
["You're a Zombie!"] = {
43869,
},
["Zombie Dies"] = {
61454,
},
["Summoned Incubus"] = {
366816,
},
["Obsidian Breath"] = {
366994,
367000,
367003,
367007,
},
["Missile Test"] = {
367674,
367675,
},
["Flame Patch"] = {
367717,
},
["Shadowflame Bolt"] = {
367708,
367710,
},
["Obsidian Bolt"] = {
367870,
367871,
367872,
},
["Blinding Ash"] = {
367873,
},
["Corrupted Shot"] = {
367890,
},
["Corrupted Coil"] = {
368216,
},
["Corrupted Weapon"] = {
368228,
},
["Brand of Shadow"] = {
368519,
},
["Visions of Madness"] = {
370066,
370067,
},
["Ritual Dagger"] = {
370877,
},
["Failsafe Phylactery"] = {
370417,
},
["Corrupted Whetstone"] = {
370575,
},
["Essence of C'Thun"] = {
370767,
},
["[DNT] Essence of C'Thun"] = {
370961,
},
["Servant of Chaos"] = {
371206,
},
["Shadow Word: Death"] = {
401955,
401962,
1309595,
1309598,
1309633,
1309635,
1309636,
},
["Mana Leech"] = {
401984,
401988,
467666,
467667,
},
["Shadowcrawl"] = {
401990,
401991,
},
["Black"] = {
402368,
},
["Vampiric Touch"] = {
402668,
402779,
},
["Eye of the Void"] = {
402789,
426506,
},
["Curse of Shadow"] = {
402791,
},
["Homunculi"] = {
402799,
402801,
402802,
426502,
426503,
426504,
},
["Degrade"] = {
402818,
},
["Flagellation"] = {
402906,
},
["Haunt"] = {
403501,
403506,
434001,
1269554,
1269872,
1293693,
1293694,
},
["Chaos Bolt"] = {
403629,
},
["Shadow Cleave"] = {
403835,
403839,
403840,
403841,
403842,
403843,
403844,
403848,
403851,
403852,
1219099,
1238307,
},
["Inspiration Exemplar"] = {
407880,
407881,
},
["Rune Scrying"] = {
409064,
435450,
448995,
461272,
461333,
462504,
462509,
},
["Pain and Suffering"] = {
409076,
},
["Curse of Blackfathom"] = {
411956,
411973,
411978,
},
["Shadow Crash"] = {
411990,
411991,
411992,
411995,
412009,
413052,
426069,
426070,
426197,
426198,
426199,
426496,
426498,
1238315,
1238316,
1238317,
1238318,
1238319,
1238910,
1238912,
},
["Shadow Strike"] = {
412072,
412079,
412080,
1231011,
},
["Void Empowerment"] = {
412114,
412248,
412296,
412421,
412443,
413045,
429329,
430587,
},
["March of the Murlocs"] = {
412270,
412272,
412427,
412456,
412466,
},
["Everlasting Affliction"] = {
412698,
},
["Disrupt"] = {
412787,
},
["Infernal Strike"] = {
412790,
},
["Dance of the Wicked"] = {
412798,
},
["Mind Sear"] = {
413259,
413260,
},
["Burn"] = {
1227180,
},
["Creeping Nightmare"] = {
447585,
},
["Cursed Discovery"] = {
421322,
},
["Indiscriminate Outburst"] = {
423253,
},
["Void Plague"] = {
425204,
},
["Orbs of Shadow"] = {
425234,
460750,
},
["Orbs of Shadow Visual 2"] = {
425236,
460751,
},
["Orbs of Shadow Visual 3"] = {
425237,
460752,
},
["Shadowy Chains"] = {
425239,
425265,
426494,
426495,
},
["Dream Eater"] = {
425462,
},
["Demonic Grace"] = {
425463,
430025,
},
["Scared"] = {
425891,
1249834,
},
["Invocation"] = {
426241,
426246,
426247,
426331,
454197,
454427,
},
["Grimoire of Synergy"] = {
426303,
},
["Shadowflame"] = {
426320,
1219429,
1228049,
},
["Dispel Phantasm"] = {
426429,
},
["Manifesting Dreams"] = {
426487,
426489,
},
["Only Pain"] = {
426764,
},
["Curse of Vulnerability"] = {
427143,
},
["Pandemic"] = {
427712,
},
["Backdraft"] = {
427713,
},
["Unstable Affliction"] = {
427717,
427719,
1219436,
1242971,
1242972,
},
["Summon Felguard"] = {
427733,
427748,
},
["Summoned Felguard"] = {
427735,
},
["Anguish"] = {
427742,
},
["Cleansing Pool"] = {
427751,
},
["Crushing Darkness"] = {
427774,
},
["Shadow Seep"] = {
428482,
},
["Elemental Instability"] = {
429390,
},
["Corrosive Pool"] = {
428733,
},
["Void Fang"] = {
429353,
},
["Pool of Shadow"] = {
429391,
429394,
},
["Bough of Shadows"] = {
429407,
},
["Mind Spike"] = {
431655,
},
["Despair"] = {
431670,
},
["Ritual Sacrifice"] = {
432106,
},
["Channel"] = {
432330,
432439,
438262,
},
["Blood Sacrifice"] = {
1294645,
},
["Mirror Image"] = {
433918,
},
["Shadow Ritual of Sacrifice"] = {
434869,
469010,
},
["Dismantle"] = {
435467,
442206,
},
["Bloodbonded Sacrifice"] = {
436343,
},
["Blood Nova"] = {
436346,
444050,
},
["Sanguine Sanctuary Sacrifice"] = {
436372,
},
["Bloodstorm Sacrifice"] = {
436380,
},
["Bloodlight Offering"] = {
436382,
},
["Bloodstorm"] = {
436413,
},
["Bloodlash"] = {
436471,
},
["Infernal Impact"] = {
436479,
},
["Defense Protocol: Goodbye"] = {
436534,
},
["Soul Harvest"] = {
1242853,
},
["Portal of Summoning"] = {
437311,
},
["Waking Nightmare"] = {
437398,
},
["Carrion Swarm"] = {
437475,
437479,
1231836,
1231838,
1234722,
1234809,
},
["Screeching Fear"] = {
437532,
1231885,
},
["Prey on the Weak"] = {
437648,
1231645,
},
["Suppressing Darkness"] = {
437739,
1231777,
},
["Mortal Lash"] = {
437847,
},
["Agonizing Weakness"] = {
437868,
},
["Shadow Sermon: Pain"] = {
437927,
},
["Infernal Armor"] = {
440882,
},
["Mark of Chaos"] = {
461615,
},
["Bubbling Blood"] = {
443940,
443953,
},
["Spirit Chains"] = {
443964,
443975,
},
["Frightsome Howl"] = {
443990,
},
["Insanity"] = {
444039,
},
["Drain Blood"] = {
444132,
},
["Skeletal"] = {
444165,
},
["Incite Madness"] = {
445080,
},
["Burning Madness"] = {
445081,
},
["Recurrent Nightmare"] = {
445867,
},
["Eye of Ysera"] = {
445870,
},
["Gloom"] = {
445875,
447578,
447579,
447580,
447581,
460725,
460726,
460727,
460728,
},
["Unstable Cask"] = {
445940,
},
["Feast on Your Fear"] = {
446090,
},
["Aura of Paralyzing Dread"] = {
446091,
},
["The Nightmare"] = {
446093,
},
["Atal'ai Blood Ceremony"] = {
449414,
449420,
},
["Unbound Soul"] = {
446287,
},
["Sorrowful Wilting"] = {
446292,
},
["Blinkmissile"] = {
446295,
},
["Wake Up Dead"] = {
446296,
447588,
447890,
448779,
},
["Familiar Chaos"] = {
446299,
},
["Conceptualize Dreamscapes"] = {
446301,
},
["Triple Bolt"] = {
448574,
},
["Echoes of Madness"] = {
446528,
},
["Echoes of Insanity"] = {
446541,
},
["Echoes of the Depraved"] = {
446572,
},
["Plagued Shot"] = {
446573,
},
["Echoes of Dread"] = {
446577,
},
["Dreamharvest"] = {
448642,
448653,
},
["Echoes of Fear"] = {
446597,
},
["Echoes of of the Damned"] = {
446618,
},
["Echoes of the Corrupt"] = {
446630,
},
["Call of the Arena"] = {
446722,
},
["Thirst for Blood"] = {
446725,
},
["Visual Effect (DNT)"] = {
447947,
},
["Curse of Doom"] = {
449432,
},
["Malevolence"] = {
449920,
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
["Pain Tap"] = {
457573,
},
["Infinite Midnight"] = {
458590,
458872,
458877,
458878,
466169,
466255,
1235190,
},
["Bolster Girdle-Jerry Bolts"] = {
459197,
},
["Flex Tandem Press Task Apparatus"] = {
459198,
462467,
},
["Full-field System Flap Latch"] = {
459200,
},
["Shadow Ritual of Great Sacrifice"] = {
459837,
459845,
},
["Protection of Kel'Thuzad"] = {
460362,
},
["Nether Nova"] = {
460401,
},
["Abysmal Aura"] = {
460402,
},
["Shadowflame Fury"] = {
461252,
},
["Smoke"] = {
467801,
},
["Harness the Spirit"] = {
467632,
},
["Stop!"] = {
467748,
},
["Go!"] = {
467766,
},
["Void Slam"] = {
467839,
467840,
467841,
},
["Soul Essence"] = {
468062,
},
["Vicious Strike"] = {
468076,
},
["Demonic Destruction"] = {
468543,
},
["Scythe of Chaos"] = {
469220,
1219101,
},
["Void Walking"] = {
469224,
},
["Seduction of the Shadows"] = {
469225,
},
["Felhunted"] = {
469227,
469228,
},
["Hunter of Chaos"] = {
469229,
},
["Demonic Aegis"] = {
470279,
},
["Umbral Slash"] = {
470280,
1222570,
},
["Bounding Shadow"] = {
470457,
470458,
470462,
1222206,
1222361,
1222362,
},
["(DNT) Darkness Test"] = {
471513,
},
["(DNT) Darkness Test - Fog of War"] = {
471514,
},
["Dark Fortune of Damage"] = {
473450,
},
["Firewater Cauldron"] = {
1217520,
1217545,
},
["Shadow"] = {
474565,
1293816,
},
["Curse of Despair"] = {
1213256,
1214956,
},
["Curse of Decay"] = {
1220926,
},
["[DNT] Blinding Admiration"] = {
1215743,
1217289,
},
["Blinding Admiration"] = {
1215744,
1215745,
},
["Oppressive Darkness"] = {
1221278,
},
["Warlock Pet Healup [DNT]"] = {
1217350,
},
["Fel Pervasion"] = {
1217424,
},
["The Red Death"] = {
1217694,
},
["Quietude"] = {
1218091,
},
["Living Darkness"] = {
1218366,
1236340,
},
["Shadowy Burst"] = {
1219024,
},
["Blood Plague"] = {
1219121,
},
["Frost Fever"] = {
1219124,
},
["Mark of Blood"] = {
1219153,
1219161,
},
["Crushing Despair"] = {
1219243,
},
["Smothering Darkness"] = {
1219397,
},
["Grasping Spirits"] = {
1219741,
1219744,
1219814,
1224315,
},
["Rushing Dark Riders"] = {
1220715,
1220900,
1223264,
1223266,
},
["Secure Disembodied Spirit"] = {
1220908,
},
["Torment's Illusion"] = {
1220912,
1220913,
1220928,
1220929,
1221134,
1221136,
1221427,
1227268,
},
["Necrotic Breath"] = {
1220920,
1220922,
1220924,
},
["Overwhelming Dread"] = {
1220921,
},
["Ethereal Charge"] = {
1220938,
},
["Respite"] = {
1221076,
},
["Frightening Lore"] = {
1221571,
},
["Doom"] = {
1221577,
},
["Mark of the Master"] = {
1221578,
},
["Last Rites"] = {
1223048,
},
["[DNT] Torment's Rage"] = {
1224324,
},
["Demonic Energies"] = {
1243028,
},
["Bane of Havoc"] = {
1243339,
1324473,
},
["Necrotic Aura"] = {
1225419,
},
["Unyielding Pain"] = {
1225484,
},
["The Quick and the Dead"] = {
1262243,
1262307,
1262309,
1262310,
1262312,
1262315,
1262316,
1262317,
},
["Reagent Economy"] = {
1262636,
1262638,
1262643,
1262647,
1262650,
1262654,
1262662,
},
["Filthy Lucre"] = {
1227207,
},
["Carrion Volley"] = {
1227421,
},
["Lock On"] = {
1228000,
},
["Lock On 2"] = {
1228001,
},
["Divine Reach"] = {
1228008,
},
["Shadow of Death"] = {
1228237,
},
["Snuff Out"] = {
1230206,
},
["Holding on For Dear Life"] = {
1230579,
1230647,
},
["Bloodflame"] = {
1230716,
1230809,
},
["Fel Fumes"] = {
1230992,
},
["Tortuous Rebuke"] = {
1231010,
},
["Darkgraven Blade"] = {
1231027,
1235705,
1235708,
},
["Peeled Secrets"] = {
1231095,
1231273,
},
["Legislate"] = {
1231399,
},
["Curse of Shame"] = {
1231509,
},
["Foul Disease"] = {
1231580,
},
["Drowning Shallows"] = {
1231592,
},
["Lure of the Shallows"] = {
1231594,
},
["Wake of Ashes"] = {
1231654,
},
["Quietus"] = {
1231651,
},
["Calamity"] = {
1232291,
},
["Fel Timbers"] = {
1240692,
},
["Fel Flames"] = {
1240710,
},
["Interrupted"] = {
1241057,
},
["Harvest Curse"] = {
1242913,
},
["Improved Shadowbolt"] = {
1243064,
},
["Improvised Shadowbolt"] = {
1243067,
},
["Impressive Shadowbolt"] = {
1243068,
},
["Impractical Shadowbolt"] = {
1243070,
},
["Impossible Shadowbolt"] = {
1243071,
},
["Imprecise Shadowbolt"] = {
1243072,
},
["Impure Shadowbolt"] = {
1243073,
},
["Important Shadowbolt"] = {
1243074,
},
["Implausible Shadowbolt"] = {
1243076,
},
["Imperfect Shadowbolt"] = {
1243077,
},
["Impatient Shadowbolt"] = {
1243079,
},
["Impeccable Shadowbolt"] = {
1243080,
},
["Impalpable Shadowbolt"] = {
1243081,
},
["Impotent Shadowbolt"] = {
1243082,
},
["Impish Shadowbolt"] = {
1243083,
},
["Impetuous Shadowbolt"] = {
1243084,
},
["Impassioned Shadowbolt"] = {
1243088,
},
["Improper Shadowbolt"] = {
1243089,
},
["Imperiling Shadowbolt"] = {
1243090,
},
["Impair"] = {
1243229,
},
["Concerned"] = {
1243461,
},
["Hallow's Curse"] = {
1244967,
},
["Nightmare Detonation"] = {
1246362,
1246364,
1246365,
1246367,
},
["FX Test Aura"] = {
1248633,
},
["Summoning Disorientation"] = {
1249755,
},
["Rift Portal"] = {
1249845,
1308461,
},
["Nether Grip"] = {
1249950,
1250419,
},
["Fly Away!"] = {
1257055,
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
["Standing Stone Study"] = {
1258447,
},
["Necromancy"] = {
1302109,
},
["Open Portal"] = {
1259412,
},
["Touch of the Grave"] = {
1260198,
},
["Mod Pet Spell Power Test"] = {
1260248,
},
["Rotting Spit"] = {
1263738,
},
["Marked"] = {
1263807,
},
["Detection"] = {
1263808,
},
["Burden of War"] = {
1263998,
1263999,
},
["Quadcopter"] = {
1264001,
},
["Apparition"] = {
1264530,
1266050,
1269135,
},
["Soulburst"] = {
1264600,
},
["Arcane Animation"] = {
1268813,
},
["Shrouding Bolt"] = {
1269404,
},
["Shriek"] = {
1269546,
},
["Soul Rip"] = {
1269555,
1286298,
1286299,
},
["Fractured Soul"] = {
1269557,
},
["Malady"] = {
1270427,
},
["Soul Tether"] = {
1270498,
},
["Snare Limit"] = {
1270593,
},
["Umbral Fire"] = {
1270651,
},
["Umbral Decay"] = {
1271007,
},
["Umbral Expulsion"] = {
1271008,
},
["Umbral Venting"] = {
1271047,
},
["Umbral Mark"] = {
1271352,
1294874,
},
["Umbral Collapse"] = {
1271567,
1294914,
1294915,
1294929,
},
["Unnerving Mist"] = {
1271816,
},
["Leyline Convergence"] = {
1271952,
},
["Elemental Convergence"] = {
1271953,
},
["Ruination"] = {
1272973,
},
["Twilight Empowerment"] = {
1286699,
1322318,
},
["Spectral Rend"] = {
1288462,
},
["[DNT] Shadow Bolt Visual"] = {
1288793,
},
["Shadow Vent"] = {
1289431,
1289433,
},
["Tortured Mind"] = {
1289435,
},
["Blooming Rot"] = {
1289531,
1289532,
},
["Anvilmar's Curse"] = {
1292602,
},
["Cursed Murloc Eye"] = {
1292675,
},
["Grim Fetish"] = {
1293308,
},
["Demonic Brand"] = {
1293696,
1293697,
},
["Mistrot"] = {
1293928,
},
["Singularity"] = {
1293989,
1293991,
},
["Shadow Lash"] = {
1294431,
},
["Theka's Last Breath"] = {
1294626,
},
["Umbral Suffusion"] = {
1294692,
},
["Gravity Well"] = {
1294928,
},
["Transplanar Dislocation"] = {
1296330,
},
["Zephras Cosmetic Vortex"] = {
1296344,
},
["Necropile Drain"] = {
1299735,
},
["Deathbone Surge"] = {
1299746,
},
["Essence Chained"] = {
1300241,
},
["Moonshadow"] = {
1300437,
},
["Crippling Dread"] = {
1300784,
},
["Conjure Swarm"] = {
1302760,
},
["Curse of Twilight"] = {
1305819,
},
["Bulwark of Lost Seasons"] = {
1306678,
1306679,
},
["Soulrip"] = {
1307288,
},
["Left Tusk of Umbrinoth"] = {
1309321,
},
["Right Tusk of Umbrinoth"] = {
1309323,
},
["Deafening Shriek"] = {
1309823,
},
["Lash of the Dark Rider"] = {
1315077,
1330858,
},
["Passive DoT"] = {
1315859,
},
["Wrack"] = {
1316697,
},
["Draconic Infused Emblem"] = {
1318930,
},
["Mod Creature Spell Hit Chance"] = {
1319206,
},
["Mod Creature Haste"] = {
1319446,
},
["Rotmending"] = {
1321586,
},
["Corpse Chopper"] = {
1322305,
},
["Dark Inspiration"] = {
1326168,
},
["Chains of Hogger"] = {
1326548,
1326550,
},
["Convert"] = {
1280259,
},
["Shadow Infusion"] = {
1280262,
1280265,
},
["Frightening Howl"] = {
1282071,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
