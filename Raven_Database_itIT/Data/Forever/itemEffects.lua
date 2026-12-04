local _, database = ...
if database.expansion ~= "Forever" or database.spellDataLoaded then return end

local spells = {
["Death Touch"] = {
5,
},
["Blizzard"] = {
10,
6141,
},
["Mana Drain"] = {
1292706,
},
["Power Word: Shield"] = {
17,
592,
600,
3747,
6065,
6066,
},
["Stun"] = {
56,
17308,
23454,
436473,
461579,
461628,
},
["Sprint (TEST)"] = {
47,
},
["Backstab"] = {
25300,
},
["Haste"] = {
65,
13494,
13533,
14824,
14825,
14826,
14827,
14828,
14829,
21165,
29413,
29414,
29415,
29416,
29417,
29418,
460455,
},
["Lesser Invisibility"] = {
66,
3680,
20408,
},
["Heroic Strike"] = {
25286,
},
["Cripple"] = {
89,
18381,
},
["Dismember"] = {
1324687,
},
["Time Step"] = {
463001,
1221794,
},
["Chains of Ice"] = {
113,
512,
},
["Frostbolt"] = {
116,
205,
837,
7322,
13439,
25304,
1293790,
1298416,
},
["Polymorph"] = {
28271,
28272,
434754,
},
["Frost Nova"] = {
122,
865,
6131,
463448,
},
["Eye of Kilrogg"] = {
126,
},
["Spellstone"] = {
1237152,
1237156,
1237159,
},
["Slow Fall"] = {
130,
12438,
},
["Water Breathing"] = {
131,
7178,
11789,
1320643,
1324752,
},
["Detect Invisibility"] = {
132,
2970,
},
["Fireball"] = {
133,
143,
145,
3140,
10578,
13438,
15662,
16413,
16415,
18082,
18199,
18796,
21159,
21162,
25306,
460342,
1299850,
},
["Fire Shield"] = {
11350,
20322,
20323,
20324,
20326,
20327,
},
["Renew"] = {
139,
6074,
6075,
6076,
6077,
6078,
25315,
},
["Frost Armor"] = {
7300,
7301,
},
["Corruption"] = {
172,
6222,
6223,
13530,
16985,
17510,
18088,
18656,
25311,
},
["Slow"] = {
246,
6146,
},
["Summon Skeleton"] = {
17490,
},
["Area Death (TEST)"] = {
265,
},
["Lightning Shield"] = {
324,
325,
905,
945,
},
["Healing Wave"] = {
332,
547,
913,
939,
959,
25357,
},
["Entangling Roots"] = {
339,
1062,
5195,
5196,
9852,
9853,
},
["Immolate"] = {
707,
1094,
2941,
25309,
1316865,
},
["Taunt"] = {
355,
},
["Purge"] = {
370,
},
["Lightning Bolt"] = {
403,
529,
548,
915,
943,
13482,
13527,
14119,
18081,
18089,
19874,
23592,
434842,
1292679,
1292851,
},
["Chain Lightning"] = {
421,
16921,
21179,
461686,
461687,
463641,
463946,
468671,
},
["Drink"] = {
430,
431,
432,
1133,
1135,
1137,
22734,
24355,
29007,
468767,
1330734,
},
["Food"] = {
433,
434,
435,
1127,
1129,
1131,
2639,
5004,
5007,
6410,
7737,
10256,
24005,
24707,
24869,
25660,
29008,
29073,
470362,
470369,
1225769,
1225771,
1225772,
},
["Restore Mana"] = {
437,
438,
2023,
11903,
17530,
17531,
21395,
21396,
},
["Healing Potion"] = {
439,
440,
441,
2024,
4042,
17534,
450106,
450107,
},
["Brown Horse"] = {
458,
},
["Gray Wolf"] = {
459,
},
["Devotion Aura"] = {
17232,
},
["Thorns"] = {
467,
782,
1075,
15438,
1213813,
1213816,
1312955,
},
["White Stallion"] = {
468,
16083,
},
["Black Stallion"] = {
470,
},
["Palomino Stallion"] = {
471,
16082,
},
["Pinto Horse"] = {
472,
},
["Fumble"] = {
5917,
},
["Remove Lesser Curse"] = {
475,
},
["Frost Shield"] = {
476,
490,
6642,
},
["Water Elemental"] = {
481,
766,
},
["Khadgar's Unlocking"] = {
491,
857,
1302297,
},
["Divine Protection"] = {
498,
5573,
},
["Ice Armor"] = {
7302,
7320,
},
["Ghost Wolf"] = {
519,
2645,
},
["Cure Poison"] = {
526,
26677,
},
["Dispel Magic"] = {
527,
988,
16908,
},
["Cure Disease"] = {
528,
2870,
},
["Charm (Possess)"] = {
530,
},
["Unyielding Will"] = {
533,
575,
910,
},
["Molten Blast"] = {
534,
561,
900,
924,
952,
},
["Undying Strength"] = {
537,
567,
},
["Nullify Disease"] = {
2871,
},
["Fire Resistance"] = {
541,
4057,
},
["Fire Ward"] = {
543,
},
["Water Walking"] = {
546,
11319,
1299351,
},
["Nullify Poison"] = {
550,
},
["Abolish Disease"] = {
552,
},
["Astral Recall"] = {
556,
},
["Spirit Armor"] = {
560,
902,
},
["Redemption"] = {
574,
7328,
},
["Black Wolf"] = {
578,
},
["Red Wolf"] = {
579,
16080,
},
["Large Timber Wolf"] = {
580,
},
["Winter Wolf"] = {
581,
},
["Smite"] = {
591,
598,
984,
1004,
6060,
1299631,
},
["Fade"] = {
1292765,
},
["Conjure Food"] = {
587,
597,
990,
6129,
8736,
28612,
},
["Inner Fire"] = {
588,
602,
1006,
},
["Shadow Word: Pain"] = {
589,
594,
970,
992,
2767,
},
["Prayer of Healing"] = {
596,
996,
25316,
},
["Bane of Doom"] = {
603,
},
["Dampen Magic"] = {
604,
},
["Mind Control"] = {
605,
},
["Mind Rot"] = {
606,
},
["Holy Smite"] = {
13519,
1326019,
},
["Lesser Heal"] = {
2052,
2053,
},
["Shadow Word: Fumble"] = {
614,
999,
},
["Seal of Might"] = {
626,
653,
662,
},
["Holy Light"] = {
639,
647,
1026,
1042,
3472,
25292,
},
["Divine Shield"] = {
642,
1020,
},
["Blood Boil"] = {
650,
655,
661,
},
["Create Greater Healthstone"] = {
657,
},
["Fear"] = {
5782,
6213,
6215,
},
["Elixir of Minor Defense"] = {
673,
},
["Disarm"] = {
11879,
13534,
},
["Shadow Bolt"] = {
695,
705,
1088,
7617,
7619,
13440,
13480,
14106,
16408,
16409,
16784,
17483,
18138,
18205,
18211,
18214,
18217,
25307,
467740,
1292155,
1292158,
1293407,
1305398,
1312438,
},
["Demon Skin"] = {
696,
},
["Summon Imp"] = {
1366,
},
["Drain Life"] = {
689,
699,
709,
16375,
16414,
18084,
18815,
21170,
24585,
26693,
29155,
446317,
461683,
461684,
468184,
1213862,
1213874,
1214208,
1220711,
},
["Summon Felhunter"] = {
8176,
8712,
8717,
},
["Create Soulstone"] = {
693,
},
["Summon Voidwalker"] = {
1385,
7728,
9221,
9222,
25112,
},
["Sleep"] = {
700,
1090,
3069,
9160,
448572,
461324,
},
["Firebolt"] = {
9233,
13441,
13442,
15599,
18086,
18112,
18833,
20270,
20312,
20313,
20314,
20315,
20316,
23267,
461695,
1292152,
1293980,
1300753,
1322295,
},
["Curse of Weakness"] = {
702,
1108,
6205,
8552,
},
["Demon Armor"] = {
706,
1086,
},
["Summon Succubus"] = {
1403,
8674,
9223,
9224,
},
["Summon Incubus"] = {
366881,
366894,
366902,
},
["Tranquility"] = {
740,
461718,
},
["Poison"] = {
8313,
13518,
16400,
16401,
17511,
18077,
18197,
18203,
18208,
21952,
1291663,
1309315,
1317583,
},
["First Aid"] = {
746,
1159,
3267,
3268,
7926,
7927,
10838,
10839,
18608,
18610,
23567,
23568,
23569,
23696,
24412,
24413,
24414,
30020,
470345,
1290863,
1290865,
1290867,
},
["Health Funnel"] = {
755,
3698,
3699,
3700,
},
["Firestone"] = {
758,
17945,
17947,
17949,
},
["Conjure Mana Agate"] = {
759,
},
["Faerie Fire"] = {
770,
778,
1070,
13424,
13752,
},
["Rend"] = {
13318,
14118,
16403,
16406,
17153,
17504,
18075,
18078,
18200,
18202,
21949,
1294426,
1300787,
1320824,
},
["Rejuvenation"] = {
774,
1058,
1430,
2090,
8070,
25299,
},
["Abolish Magic"] = {
776,
},
["Divine Escape"] = {
789,
},
["Fervor"] = {
806,
},
["Basic Campfire"] = {
1307227,
},
["Meditation"] = {
1248756,
},
["Fearless"] = {
12733,
},
["Green Tea"] = {
833,
},
["Lesser Armor"] = {
834,
},
["Tidal Charm"] = {
835,
},
["Ethereal Form"] = {
842,
3559,
},
["Polymorph: Sheep"] = {
851,
},
["Seal of Righteousness"] = {
864,
3093,
3094,
},
["Exorcism"] = {
879,
5614,
5615,
},
["Invisibility"] = {
885,
11392,
440505,
},
["Create Fervor Potion"] = {
898,
},
["Thunderclap"] = {
926,
},
["Holy Ward"] = {
936,
},
["Mind Bomb"] = {
950,
},
["Group Astral Recall"] = {
967,
},
["Holy Protection"] = {
973,
7245,
17545,
},
["Shadow Protection"] = {
976,
7242,
17548,
},
["Bane of Agony"] = {
980,
1014,
6217,
},
["Shadow Word: Befuddle"] = {
1003,
3086,
},
["Amplify Magic"] = {
1008,
},
["Blessing of Protection"] = {
1022,
5599,
},
["Seal of Fury"] = {
1037,
},
["Sacrifice"] = {
20381,
20382,
20383,
20384,
20385,
20386,
},
["Mana Funnel"] = {
1101,
},
["Seal of Wisdom"] = {
1105,
3713,
7327,
},
["Inferno"] = {
1122,
},
["Mark of the Wild"] = {
1126,
5232,
5234,
6756,
},
["Crystal Protection"] = {
1138,
},
["Cold Eye"] = {
1139,
},
["Purify"] = {
1152,
},
["Power Word: Fortitude"] = {
1244,
1245,
2791,
},
["Life Tap"] = {
1454,
1455,
1456,
},
["Arcane Intellect"] = {
1459,
1460,
1461,
},
["Burning Spirit"] = {
3693,
},
["Tame Beast"] = {
1277794,
1278028,
1278029,
},
["Charging"] = {
1538,
349858,
1223679,
},
["Flare"] = {
10113,
},
["Dazed"] = {
13496,
},
["Enrage"] = {
12686,
446327,
},
["Levitate"] = {
1706,
},
["Curse of Tongues"] = {
1714,
},
["Stealth"] = {
460228,
1300180,
},
["Rocket Blast"] = {
1940,
},
["Blink"] = {
1953,
},
["Feint"] = {
25302,
},
["Serpent Sting"] = {
25295,
},
["Resurrection"] = {
2006,
2010,
},
["Ancestral Spirit"] = {
2008,
},
["Heal"] = {
2054,
2055,
6063,
6064,
10577,
14053,
1317424,
},
["Greater Heal"] = {
2060,
25314,
},
["Searing Totem"] = {
8200,
},
["Mind Vision"] = {
2096,
},
["Eviscerate"] = {
31016,
},
["Flamestrike"] = {
2120,
2121,
18816,
},
["Freeze"] = {
18799,
27867,
},
["Fire Blast"] = {
2136,
2137,
2138,
29644,
461896,
1314069,
1316039,
},
["Counterspell"] = {
2139,
29443,
},
["Light Winter Cloak"] = {
2156,
},
["Light Winter Boots"] = {
2157,
},
["Fine Leather Boots"] = {
2158,
},
["White Leather Jerkin"] = {
2163,
},
["Fine Leather Gloves"] = {
2164,
},
["Dark Leather Tunic"] = {
2169,
},
["Elixir of Lesser Agility"] = {
2333,
},
["Elixir of Minor Fortitude"] = {
2334,
},
["Swiftness Potion"] = {
2335,
},
["Draught of Tongues"] = {
2336,
2365,
},
["Sanctuary"] = {
22850,
463105,
},
["Create Spellstone"] = {
2362,
},
["Lesser Strength"] = {
2367,
},
["Rejuvenation Potion"] = {
2370,
22729,
},
["Lesser Agility"] = {
2374,
},
["Lesser Intellect"] = {
3166,
},
["Health"] = {
2378,
},
["Speed"] = {
2379,
14530,
22863,
462149,
1213972,
},
["Resistance"] = {
2380,
11364,
},
["Resistance (OLD)"] = {
2381,
},
["Red Linen Robe"] = {
2389,
},
["Gray Woolen Robe"] = {
2403,
},
["Goretusk Liver Pie"] = {
2542,
},
["Westfall Stew"] = {
2543,
},
["Cooked Crab Claw"] = {
2545,
},
["Redridge Goulash"] = {
2547,
},
["Succulent Pork Ribs"] = {
2548,
},
["Seasoned Wolf Kabob"] = {
2549,
},
["Expert Cook"] = {
19886,
},
["Sharpen Blade"] = {
2828,
},
["Shock"] = {
2606,
2607,
2608,
2609,
2610,
26415,
1213355,
},
["Lightning Storm"] = {
3087,
3088,
3214,
},
["Runed Copper Breastplate"] = {
2667,
},
["Rough Bronze Bracers"] = {
2671,
},
["Silvered Bronze Breastplate"] = {
2673,
},
["Smash"] = {
1218360,
},
["Remove Curse"] = {
2782,
3750,
},
["Beer Basted Boar Ribs"] = {
2795,
},
["Holy Wrath"] = {
2812,
},
["Deadly Poison"] = {
2823,
},
["Deadly Poison II"] = {
2824,
},
["DONOTREUSE"] = {
2826,
2827,
},
["Sharpen Blade II"] = {
2829,
},
["Sharpen Blade III"] = {
2830,
},
["Armor +8, Stamina +1"] = {
2831,
},
["Armor +16, Stamina +2"] = {
2832,
1254738,
},
["Heavy Armor Kit"] = {
2833,
},
["Turn Undead"] = {
2878,
5627,
},
["Abolish Poison"] = {
2893,
14253,
},
["Starfire"] = {
25298,
},
["Curse of Stalvan"] = {
13524,
},
["Enhance Blunt Weapon"] = {
3112,
},
["Enhance Blunt Weapon II"] = {
3113,
},
["Enhance Blunt Weapon III"] = {
3114,
},
["Agility"] = {
3160,
8115,
8116,
8117,
11328,
12174,
},
["Strength"] = {
3164,
8118,
8119,
8120,
12179,
},
["Intellect"] = {
8096,
8097,
8098,
12176,
},
["Invulnerability"] = {
3169,
},
["Minor Troll's Blood Elixir"] = {
3219,
},
["Minor Magic Resistance Potion"] = {
3172,
},
["Potion of Poison Cleansing"] = {
3174,
},
["Limited Invulnerability Potion"] = {
3175,
},
["Lesser Troll's Blood Elixir"] = {
3222,
},
["Elixir of Ogre Strength"] = {
3188,
},
["Call Spirit"] = {
3218,
},
["Armor"] = {
3220,
8091,
8094,
8095,
11349,
12175,
},
["Troll's Blood Elixir"] = {
3223,
3451,
},
["Elixir of Minor Agility"] = {
3230,
},
["QAEnchant Cloak +3 Agility"] = {
3231,
},
["Ghoul Form"] = {
1220560,
},
["Deadly Bronze Poniard"] = {
3295,
},
["Mighty Iron Hammer"] = {
3297,
},
["Copper Chain Vest"] = {
3321,
},
["Gemmed Copper Gauntlets"] = {
3325,
},
["Silvered Bronze Shoulders"] = {
3330,
},
["Green Iron Boots"] = {
3334,
},
["Green Iron Gauntlets"] = {
3336,
},
["Flame Lash"] = {
27656,
462385,
},
["Summon Riding Gryphon"] = {
3363,
},
["Opening"] = {
3366,
6249,
6658,
6802,
8917,
21248,
21288,
423632,
461679,
463320,
},
["Crocolisk Steak"] = {
3370,
},
["Blood Sausage"] = {
3371,
},
["Murloc Fin Soup"] = {
3372,
},
["Crocolisk Gumbo"] = {
3373,
},
["Curiously Tasty Omelet"] = {
3376,
},
["Gooey Spider Cake"] = {
3377,
},
["Thrash"] = {
21919,
},
["Corrosive Poison"] = {
13526,
1292657,
},
["Big Bear Steak"] = {
3397,
},
["Hot Lion Chops"] = {
3398,
},
["Tasty Lion Steak"] = {
3399,
},
["Soothing Turtle Bisque"] = {
3400,
},
["Rune of Opening"] = {
3407,
},
["Crippling Poison"] = {
3408,
11202,
},
["Shadow Oil"] = {
3449,
3594,
},
["Elixir of Lesser Fortitude"] = {
3450,
},
["Draught of Detect Lesser Invisibility"] = {
3453,
},
["Frost Oil"] = {
3454,
3595,
},
["Hardened Iron Shortsword"] = {
3492,
},
["Jade Serpentblade"] = {
3493,
},
["Solid Iron Maul"] = {
3494,
},
["Golden Iron Destroyer"] = {
3495,
},
["Moonsteel Broadsword"] = {
3496,
439128,
},
["Frost Tiger Blade"] = {
3497,
},
["Massive Iron Axe"] = {
3498,
},
["Shadow Crescent Axe"] = {
3500,
},
["Golden Scale Coif"] = {
3503,
439126,
},
["Green Iron Shoulders"] = {
3504,
},
["Golden Scale Shoulders"] = {
3505,
439130,
},
["Golden Scale Leggings"] = {
3507,
439132,
},
["Golden Scale Cuirass"] = {
3511,
439124,
},
["Polished Steel Boots"] = {
3513,
},
["Golden Scale Boots"] = {
3515,
439122,
},
["Blessing of the Holy Spring"] = {
3591,
},
["Cure Ailments"] = {
3592,
},
["Health II"] = {
3593,
},
["Yenniku's Release"] = {
3607,
},
["Unlock Maury's Foot"] = {
3670,
},
["Focusing"] = {
3678,
},
["Seal of Reckoning"] = {
3694,
3695,
},
["Torment"] = {
20317,
20377,
20378,
20379,
20380,
446390,
450109,
},
["Gahz'rilla Fang"] = {
3742,
},
["Green Woolen Bag"] = {
3758,
},
["Hillman's Leather Vest"] = {
3762,
},
["Dark Leather Gloves"] = {
3765,
},
["Hillman's Belt"] = {
3767,
},
["Dark Leather Shoulders"] = {
3769,
},
["Barbaric Gloves"] = {
3771,
},
["Green Leather Armor"] = {
3772,
},
["Guardian Armor"] = {
3773,
},
["Guardian Belt"] = {
3775,
439112,
},
["Guardian Leather Bracers"] = {
3777,
439110,
},
["Gem-studded Leather Belt"] = {
3778,
},
["Barbaric Belt"] = {
3779,
},
["Poison Cloud"] = {
11790,
435169,
},
["Heavy Woolen Cloak"] = {
3844,
},
["Red Woolen Boots"] = {
3847,
},
["Reinforced Woolen Shoulders"] = {
3849,
},
["Phoenix Pants"] = {
3851,
},
["Azure Silk Gloves"] = {
3854,
},
["Spider Silk Slippers"] = {
3856,
},
["Enchanter's Cowl"] = {
3857,
439102,
},
["Shadow Hood"] = {
3858,
},
["Boots of the Enchanter"] = {
3860,
439097,
},
["Icy Cloak"] = {
3862,
},
["Spider Belt"] = {
3863,
},
["Star Belt"] = {
3864,
},
["Phoenix Gloves"] = {
3868,
},
["Bright Yellow Shirt"] = {
3869,
},
["Dark Silk Shirt"] = {
3870,
},
["Rich Purple Silk Shirt"] = {
3872,
},
["Black Swashbuckler's Shirt"] = {
3873,
},
["Rough Dynamite"] = {
4054,
},
["Rough Copper Bomb"] = {
4064,
},
["Mechanical Squirrel"] = {
3928,
4055,
},
["Coarse Dynamite"] = {
4061,
},
["Target Dummy"] = {
4071,
},
["Small Seaforium Charge"] = {
3933,
4056,
},
["Large Copper Bomb"] = {
4065,
},
["Lovingly Crafted Boomstick"] = {
3939,
},
["Shadow Goggles"] = {
3940,
},
["Small Bronze Bomb"] = {
4066,
},
["Flame Deflector"] = {
3944,
},
["Heavy Dynamite"] = {
4062,
},
["Big Bronze Bomb"] = {
4067,
},
["Minor Recombobulator"] = {
3952,
},
["Moonsight Rifle"] = {
3954,
},
["Explosive Sheep"] = {
4074,
},
["Ice Deflector"] = {
3957,
},
["Discombobulator Ray"] = {
3959,
},
["Portable Bronze Mortar"] = {
3960,
},
["Iron Grenade"] = {
4068,
},
["Advanced Target Dummy"] = {
4072,
},
["Craftsman's Monocle"] = {
3966,
},
["Big Iron Bomb"] = {
4069,
},
["Goblin Land Mine"] = {
3968,
4100,
},
["Mechanical Dragonling"] = {
3969,
4073,
23076,
},
["Gnomish Cloaking Device"] = {
3971,
},
["Large Seaforium Charge"] = {
3972,
4075,
},
["Crude Scope"] = {
3974,
},
["Standard Scope"] = {
3975,
},
["Accurate Scope"] = {
3976,
3979,
},
["Discombobulate"] = {
4060,
},
["Frost Resistance"] = {
4077,
},
["Compact Harvest Reaper"] = {
4078,
},
["Cloaking"] = {
4079,
},
["Barbecued Buzzard Wing"] = {
4094,
},
["Raptor Hide Harness"] = {
4096,
},
["Raptor Hide Belt"] = {
4097,
},
["Banish Burning Exile"] = {
4130,
},
["Banish Cresting Exile"] = {
4131,
},
["Banish Thundering Exile"] = {
4132,
},
["Summon Myzrael"] = {
4141,
},
["Detect Elven Gems"] = {
4152,
},
["Guile of the Raptor"] = {
4318,
},
["Throw Rock"] = {
23065,
},
["Activating Defenses"] = {
4239,
},
["Immolation"] = {
21142,
460335,
},
["CHU's QUEST SPELL"] = {
4506,
},
["Minor Discolored Healing Potion"] = {
4508,
1244863,
},
["Phase Shift"] = {
20329,
},
["Rain of Fire"] = {
5740,
6219,
},
["Stoneshield"] = {
4941,
},
["Lesser Stoneshield Potion"] = {
4942,
},
["Summon Dagun"] = {
4945,
},
["Break Tool"] = {
4954,
},
["Fist of Stone"] = {
21951,
1294794,
},
["Create Fervor Potion (New)"] = {
4960,
},
["Cleanse Winterhoof Well"] = {
4975,
},
["Filling"] = {
4976,
6609,
6610,
6611,
6803,
16073,
16077,
18397,
25855,
1278974,
},
["Cleanse Thunderhorn Well"] = {
4977,
},
["Cleanse Wildmane Well"] = {
4978,
},
["Inducing Vision"] = {
4981,
},
["Pillar Delving"] = {
4982,
},
["Cleanse"] = {
4987,
},
["Shoot"] = {
1225481,
},
["Stormstout"] = {
5020,
},
["Trogg Ale"] = {
5021,
},
["Flee"] = {
5024,
},
["Disruption"] = {
5099,
},
["Spore Burst"] = {
5100,
},
["Absorb Blow"] = {
5102,
},
["Opening Booty Chest"] = {
5107,
},
["Flash Bomb"] = {
5134,
8243,
},
["Drain Mana"] = {
5138,
6226,
},
["Detonate"] = {
5140,
},
["Arcane Missiles"] = {
5143,
5144,
5145,
25345,
},
["Revive Dig Rat"] = {
5161,
},
["Harvest Silithid Egg"] = {
5166,
},
["Defias Disguise"] = {
5169,
},
["Wrath"] = {
5177,
5178,
5179,
5180,
6780,
18104,
},
["Healing Touch"] = {
5186,
5187,
5188,
5189,
6778,
25297,
},
["Plant Seeds"] = {
5206,
1282398,
1282736,
1282737,
1282738,
},
["Underwater Breathing"] = {
1316928,
},
["Battle Shout"] = {
25289,
},
["Kodo Hide Bag"] = {
5244,
},
["Thunderbrew"] = {
5257,
},
["South Seas Pirate Disguise"] = {
5264,
},
["Stonesplinter Trogg Disguise"] = {
5265,
},
["Syndicate Disguise"] = {
5266,
},
["Dalaran Wizard Disguise"] = {
5267,
},
["Dark Iron Dwarf Disguise"] = {
5268,
},
["Raptor Feather"] = {
5316,
},
["Healing Stream Totem"] = {
8201,
},
["Replenish Mana"] = {
5405,
10052,
10057,
10058,
18385,
},
["Replenish Mana II"] = {
9253,
},
["Cleave Armor"] = {
15280,
},
["Sense Demons"] = {
5500,
},
["Sense Undead"] = {
5502,
},
["Conjure Water"] = {
5504,
5505,
5506,
6127,
468766,
},
["Immune Root/Snare/Stun"] = {
5579,
},
["Fury of the Bogling"] = {
5665,
},
["Summon Timberling"] = {
5666,
},
["Mana Spring Totem"] = {
24854,
1300667,
},
["Unending Breath"] = {
5697,
},
["Create Healthstone"] = {
5699,
6202,
},
["Healthstone"] = {
5720,
23472,
23473,
},
["Greater Healthstone"] = {
5723,
23474,
23475,
},
["Stunning Blow"] = {
15283,
},
["Mind-numbing Poison"] = {
5761,
},
["Create Scrying Bowl"] = {
5809,
9489,
},
["Fire Power"] = {
7844,
},
["Frost Power"] = {
21920,
},
["Shadow Power"] = {
11474,
},
["Watered-down Beer"] = {
5909,
},
["Holy Power"] = {
1310077,
},
["Summon Ghost Saber"] = {
6084,
},
["Raptor Punch"] = {
6114,
},
["Chilled"] = {
16927,
},
["Frost Ward"] = {
28609,
},
["Far Sight"] = {
6196,
},
["Shadow Ward"] = {
6229,
28610,
},
["Incineration"] = {
6234,
},
["Form of the Moonstalker"] = {
6298,
},
["Fire Cannon"] = {
6250,
17199,
},
["Summon Scarlet Cannon"] = {
6251,
1300668,
},
["Torch Toss"] = {
367062,
1293966,
},
["Minor Healthstone"] = {
6262,
23468,
23469,
},
["Lesser Healthstone"] = {
6263,
23470,
23471,
},
["Creeping Mold"] = {
18289,
},
["Enchant: Fiery Blaze"] = {
6296,
},
["Blood Pact"] = {
20318,
20319,
20320,
20321,
20397,
},
["Divining Scroll Spell"] = {
6310,
},
["Thunder Clap"] = {
6343,
13532,
},
["Fear Ward"] = {
6346,
},
["Seduction"] = {
20407,
},
["Soothing Kiss"] = {
20403,
20404,
20405,
20406,
},
["Furbolg Form"] = {
6405,
1214179,
},
["Kaldorei Spider Kabob"] = {
6412,
},
["Scorpid Surprise"] = {
6413,
},
["Roasted Kodo Meat"] = {
6414,
},
["Fillet of Frenzy"] = {
6415,
},
["Strider Stew"] = {
6416,
},
["Dig Rat Stew"] = {
6417,
},
["Crispy Lizard Tail"] = {
6418,
},
["Lean Venison"] = {
6419,
},
["QAEnchant Cloak +10 Shadow Resistance"] = {
6476,
},
["Clam Chowder"] = {
6501,
},
["Detect Lesser Invisibility"] = {
6512,
},
["Iridescent Hammer"] = {
6518,
},
["Unlocking"] = {
6527,
10738,
1277271,
},
["Opening Benedict's Chest"] = {
6529,
},
["Pummel"] = {
13491,
},
["Revenge"] = {
25288,
},
["Rage"] = {
6612,
9174,
},
["Great Rage"] = {
6613,
},
["Free Action"] = {
6615,
},
["Rage Potion"] = {
6617,
},
["Great Rage Potion"] = {
6618,
},
["Place Toxic Fogger"] = {
6620,
},
["Free Action Potion"] = {
6624,
},
["Set NG-5 Charge (Blue)"] = {
6626,
},
["Remote Detonate"] = {
6627,
6656,
},
["Set NG-5 Charge (Red)"] = {
6630,
},
["Chestnut Mare"] = {
6648,
},
["Instant Toxin"] = {
6650,
6651,
},
["Dire Wolf"] = {
6653,
},
["Brown Wolf"] = {
6654,
},
["Red Firework"] = {
6668,
23066,
},
["Red Linen Bag"] = {
6686,
},
["Red Woolen Bag"] = {
6688,
},
["Robes of Arcana"] = {
6692,
},
["Green Silk Pack"] = {
6693,
},
["Black Silk Pack"] = {
6695,
},
["Murloc Scale Belt"] = {
6702,
},
["Murloc Scale Breastplate"] = {
6703,
},
["Thick Murloc Armor"] = {
6704,
},
["Murloc Scale Bracers"] = {
6705,
},
["Place Lion Carcass"] = {
6717,
},
["Light of Elune"] = {
6724,
},
["Silence"] = {
18278,
1293654,
},
["Poison Mushroom"] = {
6727,
},
["Party Fever"] = {
6758,
},
["Gray Ram"] = {
6777,
},
["Dousing"] = {
6805,
},
["Strength of Stone"] = {
12731,
},
["Black Ram"] = {
6896,
17461,
},
["Blue Ram"] = {
6897,
},
["White Ram"] = {
6898,
},
["Brown Ram"] = {
6899,
},
["Sneezing Fit"] = {
6902,
},
["Summon Snufflenose"] = {
6918,
},
["Blessing of Sacrifice"] = {
6940,
},
["Gnome Camera Connection"] = {
6974,
},
["Goblin Camera Connection"] = {
7023,
},
["Moist Towelette"] = {
7108,
},
["Illusion Passive"] = {
469985,
},
["Fine Leather Pants"] = {
7133,
},
["Barbaric Leggings"] = {
7149,
},
["Guardian Cloak"] = {
7153,
},
["Greater Healing Potion"] = {
1244434,
},
["Devilsaur Barb"] = {
7211,
},
["Giant Clam Scorcho"] = {
7213,
},
["Mithril Spurs"] = {
9783,
9964,
},
["Iron Shield Spike"] = {
7216,
7221,
},
["Weapon Counterweight"] = {
7218,
},
["Immune to Disarm"] = {
7219,
469348,
},
["Weapon Chain"] = {
7220,
},
["Iron Counterweight"] = {
7222,
},
["Steel Weapon Chain"] = {
7224,
},
["Fire Protection"] = {
7233,
12561,
17543,
29432,
1220538,
},
["Frost Protection"] = {
7239,
17544,
},
["Nature Protection"] = {
7254,
17546,
},
["Holy Protection Potion"] = {
7255,
},
["Shadow Protection Potion"] = {
7256,
},
["Fire Protection Potion"] = {
7257,
},
["Frost Protection Potion"] = {
7258,
},
["Nature Protection Potion"] = {
7259,
},
["Blow Maraudine Horn"] = {
7285,
},
["Food (TEST)"] = {
7291,
},
["Retribution Aura"] = {
420998,
},
["Recombobulate"] = {
18805,
23064,
},
["Fire's Glow"] = {
7363,
},
["Light Torch"] = {
7364,
369463,
1235777,
},
["Fishliver Oil"] = {
7396,
},
["Test Sharpen Blade"] = {
7407,
},
["Enchant Bracer - Inferior Stamina"] = {
7418,
},
["Enchant Chest - Inferior Stamina"] = {
7420,
},
["Enchant Chest - Minor Absorption"] = {
7426,
},
["Enchant Bracer - Minor Deflect"] = {
7428,
},
["Enchant Chest - Minor Intellect"] = {
7443,
},
["Imbue Chest - Minor Spirit"] = {
7451,
},
["Enchant Cloak - Minor Resistance"] = {
7454,
},
["Enchant Bracer - Minor Stamina"] = {
7457,
},
["Increased Spirit 05"] = {
7499,
},
["Red Linen Vest"] = {
7629,
},
["Blue Linen Vest"] = {
7630,
},
["Blue Linen Robe"] = {
7633,
},
["Green Woolen Robe"] = {
7636,
},
["Blue Overalls"] = {
7639,
},
["Greater Adept's Robe"] = {
7643,
},
["Bethor's Potion"] = {
7669,
},
["Add Fire Dam - Weap 02"] = {
7711,
468168,
468170,
},
["Add Fire Dam - Weap 04"] = {
7721,
},
["Expert Fishing"] = {
19889,
},
["Enchant 2H Weapon - Minor Impact"] = {
7745,
},
["Enchant Chest - Lesser Stamina"] = {
7748,
},
["Brilliant Smallfish"] = {
7751,
},
["Slitherskin Mackerel"] = {
7752,
},
["Longjaw Mud Snapper"] = {
7753,
},
["Loch Frenzy Delight"] = {
7754,
},
["Bristle Whisker Catfish"] = {
7755,
},
["Enchant Bracer - Minor Spirit"] = {
7766,
},
["Enchant Cloak - Minor Protection"] = {
7771,
},
["Enchant Chest - Lesser Intellect"] = {
7776,
},
["Enchant Bracer - Minor Agility"] = {
7779,
},
["Enchant Bracer - Minor Strength"] = {
7782,
},
["Enchant Weapon - Minor Beastslayer"] = {
7786,
},
["Enchant Weapon - Minor Striking"] = {
7788,
},
["Enchant 2H Weapon - Lesser Intellect"] = {
7793,
},
["Lash of Pain"] = {
20398,
20399,
20400,
20401,
20402,
},
["Rainbow Fin Albacore"] = {
7827,
},
["Rockscale Cod"] = {
7828,
},
["Swim Speed"] = {
7840,
},
["Stamina"] = {
8099,
8100,
8101,
12178,
},
["Enchant Chest - Stamina"] = {
7857,
},
["Enchant Bracer - Lesser Spirit"] = {
7859,
},
["Enchant Cloak - Lesser Fire Resistance"] = {
7861,
},
["Enchant Boots - Minor Stamina"] = {
7863,
},
["Enchant Boots - Minor Agility"] = {
7867,
},
["Stylish Blue Shirt"] = {
7892,
},
["Stylish Green Shirt"] = {
7893,
},
["Capture Spirit"] = {
7914,
},
["Expert First Aid"] = {
19903,
},
["Heavy Silk Bandage"] = {
7929,
},
["Anti-Venom"] = {
7932,
},
["Strong Anti-Venom"] = {
7933,
7935,
},
["Deviate Scale Cloak"] = {
7953,
},
["Deviate Scale Gloves"] = {
7954,
},
["Deviate Scale Belt"] = {
7955,
},
["Placing Pendant"] = {
8001,
},
["Lesser Healing Wave"] = {
28849,
},
["Flame Shock"] = {
29228,
},
["Deviate Fish"] = {
8063,
},
["Stoneskin Totem"] = {
8199,
},
["Strength of Earth Totem"] = {
25361,
},
["Shiny Bauble"] = {
8087,
},
["Nightcrawlers"] = {
8088,
},
["Aquadynamic Fish Attractor"] = {
8089,
},
["Bright Baubles"] = {
8090,
},
["Spirit"] = {
8112,
8113,
8114,
12177,
},
["Path of Defense"] = {
8121,
},
["Zeal"] = {
8191,
},
["Sapta Sight"] = {
8202,
8898,
8899,
8900,
},
["Enlarge"] = {
8212,
},
["Savory Deviate Delight"] = {
8213,
8238,
},
["Elixir of Giant Growth"] = {
8240,
},
["Voodoo Hex"] = {
8277,
},
["Stealth Detection"] = {
12608,
},
["Snufflenose Command"] = {
8283,
},
["Perm. Illusion Slime"] = {
8299,
},
["Trap"] = {
8312,
},
["Perm. Illusion Succubus"] = {
8315,
},
["Moonglow Vest"] = {
8322,
},
["Perm. Illusion HE Hunter"] = {
8324,
},
["Ez-Thro Dynamite"] = {
8331,
23000,
},
["EZ-Thro Dynamite"] = {
8339,
},
["Defibrillate"] = {
8342,
22999,
435532,
},
["Universal Remote"] = {
8344,
},
["Julie's Blessing"] = {
8348,
},
["Exploit Weakness"] = {
470497,
},
["Perm. Illusion Shade"] = {
8357,
},
["Perm. Illusion Dreaming Whelp"] = {
8360,
},
["Ironforge Chain"] = {
8366,
},
["Ironforge Breastplate"] = {
8367,
},
["Ironforge Gauntlets"] = {
8368,
},
["QAEnchant Gloves +5 Mining"] = {
8375,
},
["Striped Frostsaber"] = {
8394,
},
["Emerald Raptor"] = {
8395,
},
["Uther's Light"] = {
8397,
},
["Opening Strongbox"] = {
8517,
},
["Aquadynamic Fish Lens"] = {
8532,
},
["Symbol of Life"] = {
8593,
},
["Herb Baked Egg"] = {
8604,
},
["Smoked Bear Meat"] = {
8607,
},
["Skinning"] = {
1300763,
},
["Path of the Berserker"] = {
8616,
},
["Instant Poison"] = {
8679,
},
["Instant Poison II"] = {
8686,
},
["Instant Poison III"] = {
8688,
},
["Hearthstone"] = {
8690,
1315212,
},
["Mind-numbing Poison II"] = {
8693,
},
["Swimming Speed 15"] = {
8747,
},
["Boots of Darkness"] = {
8778,
},
["Hands of Darkness"] = {
8780,
},
["Truefaith Gloves"] = {
8782,
},
["Green Silk Armor"] = {
8784,
},
["Azure Silk Cloak"] = {
8786,
},
["Crimson Silk Cloak"] = {
8789,
},
["Crimson Silk Shoulders"] = {
8793,
439093,
},
["Azure Shoulders"] = {
8795,
},
["Earthen Silk Belt"] = {
8797,
439091,
},
["Crimson Silk Robe"] = {
8802,
439085,
},
["Grace of Air Totem"] = {
25359,
},
["Bending Shinbone"] = {
8856,
},
["Goblin Rocket Boots"] = {
8892,
8895,
},
["Sacred Cleansing"] = {
8913,
},
["Fill Jennea's Flask"] = {
8919,
},
["Moonfire"] = {
8921,
8924,
8925,
8926,
},
["Regrowth"] = {
8936,
},
["Skeletal Horse"] = {
8980,
},
["Fill Deino's Flask"] = {
9052,
},
["Create Witherbark Totem Bundle"] = {
9055,
},
["Rugged Leather Pants"] = {
9064,
},
["Black Whelp Cloak"] = {
9070,
},
["Red Whelp Gloves"] = {
9072,
},
["Shadow Bolt Volley"] = {
1314274,
},
["Create Containment Coffer"] = {
9082,
},
["Flesh Eating Worm"] = {
9092,
},
["Cantation of Manifestation"] = {
9095,
},
["Lockpicking 5"] = {
9133,
},
["Herbalist's Gloves"] = {
9146,
},
["Earthen Leather Shoulders"] = {
9147,
},
["Pilferer's Gloves"] = {
9148,
},
["Heavy Earthen Gloves"] = {
9149,
},
["Heal Self"] = {
9163,
},
["Lift Seal"] = {
9172,
},
["Running Speed"] = {
9175,
},
["Holy Sunder"] = {
9176,
},
["Dusky Leather Leggings"] = {
9195,
},
["Green Whelp Armor"] = {
9197,
},
["Green Whelp Bracers"] = {
9202,
},
["Dusky Boots"] = {
9207,
},
["Swift Boots"] = {
9208,
},
["Replenish Mana I"] = {
9252,
},
["Gnomish Universal Remote"] = {
9269,
},
["Goblin Jumper Cables"] = {
9273,
},
["Placing Bear Trap"] = {
9437,
},
["Restore Energy"] = {
9512,
},
["Thistle Tea"] = {
9513,
},
["Summon Tracking Hound"] = {
9515,
1293501,
},
["Searing Flames"] = {
1227369,
},
["Uldaman Key Staff"] = {
9577,
},
["Water Sample"] = {
9583,
9584,
9586,
1269692,
1276954,
1277050,
1277112,
},
["Attach Medallion to Shaft"] = {
9594,
},
["Attach Shaft to Medallion"] = {
9595,
},
["Bladestorm"] = {
9632,
1231547,
},
["Thaumaturgy Channel"] = {
9712,
},
["Immune Root"] = {
9774,
},
["Proc Self Heal 22"] = {
9778,
},
["Mithril Shield Spike"] = {
9781,
9939,
},
["Blight"] = {
9796,
},
["Holy Shield"] = {
9800,
},
["Phantom Strike"] = {
9806,
},
["Barbaric Iron Shoulders"] = {
9811,
},
["Barbaric Iron Breastplate"] = {
9813,
},
["Barbaric Iron Helm"] = {
9814,
},
["Barbaric Iron Boots"] = {
9818,
},
["Barbaric Iron Gloves"] = {
9820,
},
["Sharpen Blade IV"] = {
9900,
},
["Enhance Blunt Weapon IV"] = {
9903,
},
["Heavy Mithril Pants"] = {
9933,
},
["Mithril Plate Bracers"] = {
9937,
},
["Mithril Plate Gloves"] = {
9942,
},
["Ornate Mithril Pants"] = {
9945,
},
["Ornate Mithril Gloves"] = {
9950,
},
["Ornate Mithril Shoulders"] = {
9952,
},
["Orcish War Leggings"] = {
9957,
},
["Mithril Plate Shoulders"] = {
9966,
},
["Heavy Mithril Helm"] = {
9970,
},
["Ornate Mithril Breastplate"] = {
9972,
},
["Polly Eats the E.C.A.C."] = {
9976,
},
["Ornate Mithril Boots"] = {
9979,
},
["Ornate Mithril Helm"] = {
9980,
},
["Blue Glittering Axe"] = {
9995,
},
["Wicked Mithril Blade"] = {
9997,
},
["Touch of Zanzil Cure"] = {
10723,
},
["Dazzling Mithril Rapier"] = {
10005,
},
["Runed Mithril Hammer"] = {
10009,
},
["Ebon Shiv"] = {
10013,
},
["Portal: Stormwind"] = {
10059,
},
["Fizzule's Folly"] = {
10137,
},
["Thick Armor Kit"] = {
10344,
},
["Basilisk Skin"] = {
10351,
},
["Scooby Snack Effect"] = {
10369,
},
["Lacerations"] = {
10370,
},
["Fatal Wound"] = {
10373,
16549,
18206,
21140,
467167,
1300185,
1305394,
},
["Sacrifice Spinneret"] = {
10459,
},
["Comfortable Leather Hat"] = {
10490,
},
["Turtle Scale Gloves"] = {
10509,
439118,
},
["Nightscape Shoulders"] = {
10516,
},
["Big Voodoo Robe"] = {
10520,
439108,
},
["Tough Scorpid Breastplate"] = {
10525,
},
["Wild Leather Shoulders"] = {
10529,
},
["Big Voodoo Mask"] = {
10531,
439105,
},
["Tough Scorpid Bracers"] = {
10533,
},
["Tough Scorpid Gloves"] = {
10542,
},
["Wild Leather Vest"] = {
10544,
},
["Wild Leather Helmet"] = {
10546,
},
["Nightscape Cloak"] = {
10550,
},
["Tough Scorpid Boots"] = {
10554,
},
["Big Voodoo Pants"] = {
10560,
},
["Big Voodoo Cloak"] = {
10562,
},
["Tough Scorpid Shoulders"] = {
10564,
},
["Wild Leather Boots"] = {
10566,
},
["Tough Scorpid Leggings"] = {
10568,
},
["Tough Scorpid Helm"] = {
10570,
},
["Wild Leather Leggings"] = {
10572,
},
["Wild Leather Cloak"] = {
10574,
},
["Release Rageclaw"] = {
10617,
},
["Elemental Protection"] = {
10618,
},
["Wolfshead Helm"] = {
17768,
},
["Rage of Ages"] = {
10667,
},
["Spirit of Boar"] = {
10668,
},
["Strike of the Scorpok"] = {
10669,
},
["Summon Bombay"] = {
10673,
},
["Summon Cornish Rex"] = {
10674,
},
["Summon Maine Coon"] = {
10675,
},
["Summon Orange Tabby"] = {
10676,
},
["Summon Siamese"] = {
10677,
},
["Summon Silver Tabby"] = {
10678,
},
["Summon White Kitten"] = {
10679,
},
["Summon Cockatiel"] = {
10680,
},
["Summon Hyacinth Macaw"] = {
10682,
},
["Summon Green Wing Macaw"] = {
10683,
},
["Summon Senegal"] = {
10684,
},
["Summon Ancona"] = {
10685,
},
["Summon Cockroach"] = {
10688,
},
["Infallible Mind"] = {
10692,
},
["Spiritual Domination"] = {
10693,
},
["Summon Dark Whelpling"] = {
10695,
},
["Summon Azure Whelpling"] = {
10696,
},
["Summon Crimson Whelpling"] = {
10697,
},
["Summon Emerald Whelpling"] = {
10698,
},
["Summon Bronze Whelpling"] = {
10699,
},
["Summon Wood Frog"] = {
10703,
},
["Summon Tree Frog"] = {
10704,
},
["Summon Eagle Owl"] = {
10705,
},
["Summon Hawk Owl"] = {
10706,
},
["Summon Great Horned Owl"] = {
10707,
},
["Summon Prairie Dog"] = {
10709,
},
["Summon Snowshoe Rabbit"] = {
10711,
},
["Summon Arctic Hare"] = {
10712,
},
["Summon Black Kingsnake"] = {
10714,
},
["Summon Brown Snake"] = {
10716,
},
["Summon Crimson Snake"] = {
10717,
},
["Create Weegli's Barrel"] = {
10772,
},
["Panther"] = {
10787,
},
["Leopard"] = {
10788,
},
["Spotted Frostsaber"] = {
10789,
},
["Tiger"] = {
10790,
},
["Spotted Panther"] = {
10792,
},
["Striped Nightsaber"] = {
10793,
},
["Ivory Raptor"] = {
10795,
17450,
436289,
},
["Turquoise Raptor"] = {
10796,
},
["Obsidian Raptor"] = {
10798,
},
["Violet Raptor"] = {
10799,
},
["Arcane Blast"] = {
18091,
20883,
},
["Mageweave Bandage"] = {
10840,
},
["Powerful Smelling Salts"] = {
10844,
10850,
},
["Artisan First Aid"] = {
19902,
},
["Red Mechanostrider"] = {
10873,
},
["Uppercut"] = {
466329,
},
["Blue Mechanostrider"] = {
10969,
},
["Weak Alcohol"] = {
11007,
},
["Standard Alcohol"] = {
11008,
},
["Strong Alcohol"] = {
11009,
},
["Ward of Zum'rah"] = {
1294255,
},
["Blast Wave"] = {
13018,
},
["Summon Smithing Hammer"] = {
11209,
},
["Improved Counterspell"] = {
24429,
},
["Greater Agility"] = {
11334,
},
["Instant Poison IV"] = {
11338,
},
["Instant Poison V"] = {
11339,
},
["Instant Poison VI"] = {
11340,
},
["Greater Armor"] = {
11348,
},
["Deadly Poison III"] = {
11355,
},
["Deadly Poison IV"] = {
11356,
},
["Restoration"] = {
11359,
},
["Gift of Arthas"] = {
11371,
11466,
},
["Wildvine Potion"] = {
11387,
11458,
},
["Detect Undead"] = {
11389,
},
["Arcane Elixir"] = {
11390,
},
["Greater Intellect"] = {
11396,
},
["Mind-numbing Poison III"] = {
11399,
},
["Shay's Bell"] = {
11402,
},
["Dream Vision"] = {
11403,
},
["Greater Strength"] = {
11405,
},
["Potion of Demon Slaying"] = {
11406,
11477,
},
["Detect Demon"] = {
11407,
},
["Gong Zul'Farrak Gong"] = {
11434,
},
["Create Mallet of Zul'Farrak"] = {
11435,
},
["Opening Chest"] = {
11437,
},
["Join Map Fragments"] = {
11438,
},
["Bone Armor"] = {
19409,
},
["Draught of Water Walking"] = {
11447,
},
["Magic Resistance Potion"] = {
11453,
},
["Inlaid Mithril Cylinder"] = {
11454,
},
["Goblin Rocket Fuel"] = {
11456,
},
["Philosopher's Stone"] = {
11459,
},
["Invisibility Potion"] = {
11464,
},
["Draught of Dream Vision"] = {
11468,
},
["Elixir of Greater Strength"] = {
11472,
},
["Ghost Dye"] = {
11473,
},
["Elixir of Shadow Power"] = {
11476,
},
["Transmute: Iron to Gold"] = {
11479,
},
["Transmute: Mithril to Truesilver"] = {
11480,
},
["Superior Healing Potion"] = {
1244435,
},
["Empty Phial"] = {
11513,
},
["Opening Safe"] = {
11535,
},
["Charge Stave of Equinex"] = {
11537,
},
["Blue Firework"] = {
11540,
23067,
},
["Green Firework"] = {
11541,
23068,
},
["Red Streaks Firework"] = {
11542,
},
["Red, White and Blue Firework"] = {
11543,
},
["Yellow Rose Firework"] = {
11544,
},
["Drive Nimboya's Laden Pike"] = {
11547,
},
["Summon Spider God"] = {
11548,
},
["Gammerita Turtle Camera"] = {
11610,
},
["Potent Alcohol"] = {
11629,
},
["Golden Scale Gauntlets"] = {
11643,
439120,
},
["Call of Sul'thraze"] = {
11654,
},
["Jang'thraze"] = {
11657,
},
["Sul'thraze"] = {
11658,
},
["Major Healthstone"] = {
11732,
23476,
23477,
},
["Digging for Cobalt"] = {
11757,
},
["Dowsing"] = {
11758,
},
["Basilisk Sample"] = {
11759,
},
["Hyena Sample"] = {
11760,
},
["Scorpid Sample"] = {
11761,
},
["Puncture Armor"] = {
17315,
434837,
1293005,
},
["Opening Cage"] = {
11792,
},
["Electromagnetic Gigaflux Reactivator"] = {
11826,
},
["Summon Edana Hatetalon"] = {
11840,
},
["Capture Treant"] = {
11885,
},
["Capture Wildkin"] = {
11886,
},
["Capture Hippogryph"] = {
11887,
},
["Capture Faerie Dragon"] = {
11888,
},
["Capture Mountain Giant"] = {
11889,
},
["Repair the Blade of Heroes"] = {
11923,
},
["Enfeeble"] = {
462178,
},
["Detect Gahz'ridian"] = {
11992,
},
["Admiral's Hat"] = {
12022,
12081,
},
["Arcane Power"] = {
430952,
},
["Colorful Kilt"] = {
12047,
},
["Red Mageweave Vest"] = {
12056,
},
["White Bandit Mask"] = {
12059,
},
["Red Mageweave Pants"] = {
12060,
},
["Stormcloth Pants"] = {
12062,
},
["Stormcloth Gloves"] = {
12063,
},
["Orange Martial Shirt"] = {
12064,
},
["Red Mageweave Gloves"] = {
12066,
},
["Stormcloth Vest"] = {
12068,
},
["Lavender Mageweave Shirt"] = {
12075,
},
["Red Mageweave Shoulders"] = {
12078,
},
["Pink Mageweave Shirt"] = {
12080,
},
["Stormcloth Headband"] = {
12083,
},
["Red Mageweave Headband"] = {
12084,
},
["Tuxedo Shirt"] = {
12085,
},
["Shadoweave Mask"] = {
12086,
},
["Stormcloth Shoulders"] = {
12087,
},
["Tuxedo Pants"] = {
12089,
},
["Stormcloth Boots"] = {
12090,
},
["White Wedding Dress"] = {
12091,
},
["Tuxedo Jacket"] = {
12093,
},
["Shield Spike"] = {
1308777,
},
["Summon Echeyakee"] = {
12189,
},
["Summon Ishamuhale"] = {
12199,
},
["Summon Mechanical Chicken"] = {
12243,
},
["Dowse Eternal Flame"] = {
12253,
},
["Breath of Fire"] = {
12257,
29388,
},
["Silvered Bronze Leggings"] = {
12259,
},
["Xiggs Signal Flare"] = {
12283,
},
["Improved Hamstring"] = {
24428,
},
["Drawing Kit"] = {
12304,
},
["Awaken the Soulflayer"] = {
12346,
},
["Raze Attack"] = {
12347,
},
["Stealth Detection 15"] = {
12418,
},
["Solid Dynamite"] = {
12419,
},
["Mithril Frag Bomb"] = {
12421,
},
["Deadly Scope"] = {
12459,
12597,
},
["Sniper Scope"] = {
12460,
12620,
},
["Flames of Retribution"] = {
12534,
},
["Hi-Explosive Bomb"] = {
12543,
},
["The Big One"] = {
12562,
12754,
},
["Bright-Eye Goggles"] = {
12587,
},
["Catseye Ultra Goggles"] = {
12607,
},
["Mithril Heavy-bore Rifle"] = {
12614,
},
["Spellpower Goggles Xtreme"] = {
12615,
},
["Parachute Cloak"] = {
12616,
},
["Deepdive Helmet"] = {
12617,
},
["Mithril Mechanical Dragonling"] = {
12624,
23075,
1317985,
},
["Kadrak's Flag"] = {
12684,
},
["Summon Screecher Spirit"] = {
12699,
},
["Collecting Fallout"] = {
12709,
},
["Goblin Mortar"] = {
13237,
451714,
},
["Goblin Mining Helmet"] = {
12717,
},
["Goblin Construction Helmet"] = {
12718,
},
["Fill the Egg of Hakkar"] = {
12735,
},
["Goblin Bomb Dispenser"] = {
12755,
1317483,
},
["Goblin Rocket Helmet"] = {
12758,
},
["Gnomish Death Ray"] = {
12759,
13278,
},
["Goblin Sapper Charge"] = {
12760,
13241,
},
["Cloud of Chained Essence"] = {
12766,
},
["Getting Tide Pool Sample #1"] = {
12802,
},
["Getting Tide Pool Sample #2"] = {
12805,
},
["Getting Tide Pool Sample #3"] = {
12806,
},
["Getting Tide Pool Sample #4"] = {
12808,
},
["Release the Hounds"] = {
12851,
},
["Longsight"] = {
12883,
25247,
},
["Gnomish Goggles"] = {
12897,
},
["Gnomish Shrink Ray"] = {
12899,
1317286,
},
["Gnomish Net-o-Matic Projector"] = {
12902,
},
["Gnomish Harm Prevention Belt"] = {
12903,
},
["Gnomish Rocket Boots"] = {
12905,
13141,
},
["Gnomish Battle Chicken"] = {
12906,
23133,
1317479,
},
["Gnomish Mind Control Cap"] = {
12907,
13180,
},
["Goblin Dragon Gun"] = {
12908,
13183,
},
["Fel Curse"] = {
12938,
},
["Shrink Ray"] = {
13006,
},
["Dragon's Call"] = {
13049,
1318108,
},
["Net-o-Matic"] = {
13120,
},
["Summon Razelikh"] = {
13143,
},
["Aspect of the Hawk"] = {
25296,
},
["Wound Poison"] = {
13219,
13225,
13226,
13227,
},
["Harm Prevention Belt"] = {
13234,
},
["Reckless Charge"] = {
22641,
},
["Greater Magic Essence"] = {
13361,
},
["Lesser Magic Essence"] = {
13362,
},
["Enchant Shield - Minor Stamina"] = {
13378,
},
["Enchant 2H Weapon - Lesser Spirit"] = {
13380,
},
["Cultivate Packet of Seeds"] = {
13399,
},
["Enchant Cloak - Minor Agility"] = {
13419,
},
["Enchant Cloak - Lesser Protection"] = {
13421,
},
["Enchant Shield - Lesser Protection"] = {
13464,
},
["Opening Relic Coffer"] = {
13478,
},
["Plant Gor'tesh Head"] = {
13484,
},
["Enchant Shield - Lesser Spirit"] = {
13485,
},
["Wound"] = {
13486,
14126,
16405,
16433,
17407,
18090,
18107,
21961,
1291551,
1292573,
1294226,
1314011,
1320808,
},
["Howling Blade"] = {
13490,
},
["Greater Astral Essence"] = {
13497,
},
["Lesser Astral Essence"] = {
13498,
},
["Enchant Bracer - Lesser Stamina"] = {
13501,
},
["Enchant Weapon - Lesser Striking"] = {
13503,
},
["Enchant Cloak - Lesser Shadow Resistance"] = {
13522,
},
["Decayed Power"] = {
13528,
},
["Enchant 2H Weapon - Lesser Impact"] = {
13529,
},
["Enchant Bracer - Lesser Strength"] = {
13536,
},
["Enchant Chest - Lesser Absorption"] = {
13538,
},
["Summon Farm Chicken"] = {
13548,
},
["Opening Dark Coffer"] = {
13564,
},
["Opening Secure Safe"] = {
13565,
},
["Dummy Trigger"] = {
463529,
},
["Mount Speed"] = {
13587,
1314065,
1315778,
},
["Enchant Chest - Intellect"] = {
13607,
},
["Enchant Gloves - Mining"] = {
13612,
},
["Enchant Gloves - Herbalism"] = {
13617,
},
["Enchant Gloves - Fishing"] = {
13620,
},
["Enchant Bracer - Lesser Intellect"] = {
13622,
},
["Enchant Chest - Minor Stats"] = {
13626,
},
["Scraping"] = {
13630,
},
["Enchant Shield - Lesser Stamina"] = {
13631,
},
["Greater Mystic Essence"] = {
13632,
},
["Lesser Mystic Essence"] = {
13633,
},
["Enchant Cloak - Defense"] = {
13635,
},
["Enchant Boots - Lesser Agility"] = {
13637,
},
["Enchant Chest - Greater Stamina"] = {
13640,
},
["Enchant Bracer - Spirit"] = {
13642,
},
["Enchant Boots - Lesser Stamina"] = {
13644,
},
["Enchant Bracer - Lesser Deflection"] = {
13646,
},
["Enchant Bracer - Stamina"] = {
13648,
},
["Enchant Weapon - Lesser Beastslayer"] = {
13653,
},
["Enchant Weapon - Lesser Elemental Slayer"] = {
13655,
},
["Enchant Cloak - Fire Resistance"] = {
13657,
},
["Enchant Shield - Spirit"] = {
13659,
},
["Enchant Bracer - Strength"] = {
13661,
},
["Enchant Chest - Greater Intellect"] = {
13663,
},
["Increased Dodge 1"] = {
13669,
1217511,
},
["Enchant Boots - Lesser Spirit"] = {
13687,
},
["Enchant Shield - Lesser Block"] = {
13689,
},
["Enchant Weapon - Striking"] = {
13693,
},
["Enchant 2H Weapon - Impact"] = {
13695,
},
["Enchant Gloves - Skinning"] = {
13698,
},
["Enchant Chest - Lesser Stats"] = {
13700,
},
["Create Samophlange Manual"] = {
13714,
14199,
},
["Greater Nether Essence"] = {
13739,
},
["Lesser Nether Essence"] = {
13740,
},
["Blazing Emblem"] = {
13744,
},
["Enchant Cloak - Greater Defense"] = {
13746,
},
["Improved Kick"] = {
24434,
},
["Enchant Cloak - Resistance"] = {
13794,
},
["M73 Frag Grenade"] = {
13808,
},
["Enchant Gloves - Agility"] = {
13815,
},
["Enchant Shield - Stamina"] = {
13817,
},
["Enchant Bracer - Intellect"] = {
13822,
},
["Enchant Boots - Stamina"] = {
13836,
},
["Enchant Gloves - Advanced Mining"] = {
13841,
},
["Enchant Bracer - Greater Spirit"] = {
13846,
},
["Enchant Chest - Superior Stamina"] = {
13858,
},
["Enchant Gloves - Advanced Herbalism"] = {
13868,
},
["Enchant Cloak - Lesser Agility"] = {
13882,
},
["Enchant Gloves - Strength"] = {
13887,
},
["Enchant Boots - Minor Speed"] = {
13890,
},
["Enchant Weapon - Fiery Weapon"] = {
13898,
},
["Enchant Shield - Greater Spirit"] = {
13905,
},
["Enchant Weapon - Demonslaying"] = {
13915,
},
["Enchant Chest - Superior Intellect"] = {
13917,
},
["Enchant Bracer - Deflection"] = {
13931,
},
["Enchant Shield - Frost Resistance"] = {
13933,
},
["Enchant Boots - Agility"] = {
13935,
},
["Enchant 2H Weapon - Greater Impact"] = {
13937,
},
["Enchant Bracer - Greater Strength"] = {
13939,
},
["Enchant Chest - Stats"] = {
13941,
},
["Enchant Weapon - Greater Striking"] = {
13943,
},
["Enchant Bracer - Greater Stamina"] = {
13945,
},
["Enchant Gloves - Riding Skill"] = {
13947,
},
["Enchant Gloves - Minor Haste"] = {
13948,
},
["Electrostatic Charge"] = {
13959,
1216968,
1292880,
},
["Summon Aquementas"] = {
13978,
},
["Bael'Gar's Fiery Essence"] = {
13982,
},
["Miblon's Bait"] = {
14008,
},
["Spikes"] = {
1292039,
},
["Frost Blast"] = {
16407,
18092,
18204,
18276,
18398,
19260,
20869,
1293653,
},
["Opening Secret Safe"] = {
14125,
},
["Item - Purify"] = {
14134,
},
["Signing"] = {
14209,
14210,
14227,
},
["Blazerunner Dispel"] = {
14247,
},
["Capture Grark"] = {
14250,
},
["Martyrdom"] = {
1292749,
},
["Six Demon Bag"] = {
14537,
},
["Improved Power Word: Shield"] = {
24191,
468278,
},
["Bloodpetal Zapper"] = {
14806,
},
["Throw Dark Iron Ale"] = {
14814,
},
["Fill Nagmara's Vial"] = {
14929,
},
["Vigor"] = {
21975,
},
["Summon Ancient Spirits"] = {
15033,
},
["Summon Bomb"] = {
15048,
},
["Summon Robot"] = {
15049,
},
["Mechanical Patch Kit"] = {
15057,
},
["Create PX83-Enigmatron"] = {
15066,
},
["Summon Sprite Darter Hatchling"] = {
15067,
},
["Place Threshadon Carcass"] = {
15118,
},
["Apply Seduction Gland"] = {
15119,
},
["Crystal Restore"] = {
15229,
},
["Crystal Force"] = {
15231,
},
["Crystal Ward"] = {
15233,
},
["Crystal Yield"] = {
15235,
},
["Crystal Charge"] = {
15239,
},
["Opening Bar Door"] = {
15276,
},
["Crystal Spire"] = {
15279,
},
["Dark Iron Pulverizer"] = {
15292,
},
["Dark Iron Mail"] = {
15293,
},
["Dark Iron Sunderer"] = {
15294,
},
["Dark Iron Shoulders"] = {
15295,
},
["Dark Iron Plate"] = {
15296,
},
["DEBUG Create Samophlange Manual"] = {
15303,
},
["Lesser Arcane Amalgamation"] = {
15340,
15389,
15391,
15394,
15397,
15400,
15402,
15404,
15406,
},
["Greater Arcane Amalgamation"] = {
15427,
15429,
15439,
15441,
15444,
15446,
15449,
15458,
},
["Legendary Arcane Amalgamation"] = {
15463,
15490,
},
["Collect Blessed Water"] = {
15491,
},
["Fury of Forgewright"] = {
15494,
1301046,
},
["Revive Ringo"] = {
15591,
},
["Force of Will"] = {
15594,
},
["Smoking Heart of the Mountain"] = {
15596,
},
["Hand of Justice"] = {
15600,
},
["Lord General's Sword"] = {
15602,
},
["Second Wind"] = {
15604,
},
["Applying the Lure"] = {
15627,
},
["Pet Bombling"] = {
15628,
},
["Lil' Smoky"] = {
15633,
},
["Burst of Knowledge"] = {
15646,
},
["Summon Common Kitten"] = {
15647,
},
["Summon Corrupted Kitten"] = {
15648,
},
["Collect Corrupted Water"] = {
15649,
},
["Filling Empty Jar"] = {
15698,
15699,
15702,
},
["Whipper Root Tuber"] = {
15700,
},
["Night Dragon's Breath"] = {
15701,
},
["Linken's Boomerang"] = {
15712,
},
["Freeze Rookery Egg"] = {
15748,
},
["White Mechanostrider"] = {
15779,
},
["Green Mechanostrider"] = {
17453,
},
["Dreamless Sleep"] = {
15822,
},
["Dragonbreath Chili"] = {
15852,
15906,
},
["Lean Wolf Steak"] = {
15853,
},
["Roast Raptor"] = {
15855,
},
["Hot Wolf Ribs"] = {
15856,
},
["Jungle Stew"] = {
15861,
},
["Carrion Surprise"] = {
15863,
},
["Mystery Stew"] = {
15865,
},
["Heavy Kodo Stew"] = {
15910,
},
["Spiced Chili Crab"] = {
15915,
},
["Monster Omelet"] = {
15933,
},
["Crispy Bat Wing"] = {
15935,
},
["Collect Rookery Egg"] = {
15958,
},
["Searing Golden Blade"] = {
15973,
},
["Puncture"] = {
1314305,
1318250,
},
["Capture Worg Pup"] = {
15998,
},
["Summon Worg Pup"] = {
15999,
},
["Draco-Incarcinatrix 900"] = {
16007,
},
["Freeze Rookery Egg - Prototype"] = {
16028,
},
["Releasing Corrupt Ooze"] = {
16031,
},
["Dominion of Soul"] = {
16053,
},
["Nightsaber"] = {
16055,
},
["Frostsaber"] = {
16056,
},
["Place Unforged Seal"] = {
16057,
},
["Primal Leopard"] = {
16058,
},
["Tawny Sabercat"] = {
16059,
},
["Golden Sabercat"] = {
16060,
436329,
463006,
},
["Purify and Place Food"] = {
16072,
},
["Arctic Wolf"] = {
16081,
},
["Mottled Red Raptor"] = {
16084,
},
["Sharpen Blade V"] = {
16138,
},
["Purification"] = {
17550,
450105,
},
["Create Knucklebone Pouch"] = {
16195,
},
["Empty Charm Pouch"] = {
16197,
},
["Juju Escape"] = {
16321,
},
["Juju Flurry"] = {
16322,
},
["Juju Power"] = {
16323,
},
["Juju Chill"] = {
16325,
},
["Juju Ember"] = {
16326,
},
["Juju Guile"] = {
16327,
},
["Juju Might"] = {
16329,
},
["Call of Vaelastrasz"] = {
16349,
},
["Chromatic Protection"] = {
16372,
},
["Temperature Reading"] = {
16378,
},
["Spawn Challenge to Urok"] = {
16447,
},
["Summon Smolderweb"] = {
16450,
},
["Searing Blast"] = {
16454,
},
["Gift of Stone"] = {
16470,
},
["Numbing Pain"] = {
16528,
},
["Immature Venom Sac"] = {
16537,
},
["Bonespike"] = {
16550,
},
["Felstriker"] = {
16551,
},
["Flame Wrath"] = {
16559,
461151,
461154,
},
["Noggenfogger Elixir"] = {
16589,
},
["Shahram"] = {
16602,
},
["Demonfork"] = {
16603,
},
["Demon Forged Breastplate"] = {
16611,
16667,
},
["Displacing Temporal Rift"] = {
16613,
},
["Lightning Strike"] = {
23686,
1213417,
},
["Add Lightning Dam - Weap 03"] = {
16615,
},
["Proc Self Invulnerability"] = {
16620,
},
["Enhance Blunt Weapon V"] = {
16622,
},
["Thorium Shield Spike"] = {
16623,
16651,
},
["Capture Felhound Spirit"] = {
16627,
},
["Capture Infernal Spirit"] = {
16628,
},
["Attuned Dampener"] = {
16629,
},
["Thorium Armor"] = {
16642,
},
["Thorium Belt"] = {
16643,
},
["Thorium Bracers"] = {
16644,
},
["Radiant Belt"] = {
16645,
},
["Imperial Plate Shoulders"] = {
16646,
},
["Imperial Plate Belt"] = {
16647,
},
["Radiant Breastplate"] = {
16648,
},
["Imperial Plate Bracers"] = {
16649,
},
["Wildthorn Mail"] = {
16650,
},
["Thorium Boots"] = {
16652,
},
["Thorium Helm"] = {
16653,
},
["Radiant Gloves"] = {
16654,
1257478,
},
["Fiery Plate Gauntlets"] = {
16655,
},
["Radiant Boots"] = {
16656,
},
["Imperial Plate Boots"] = {
16657,
},
["Imperial Plate Helm"] = {
16658,
},
["Radiant Circlet"] = {
16659,
},
["Dawnbringer Shoulders"] = {
16660,
},
["Storm Gauntlets"] = {
16661,
},
["Thorium Leggings"] = {
16662,
},
["Imperial Plate Chest"] = {
16663,
},
["Runic Plate Shoulders"] = {
16664,
},
["Runic Plate Boots"] = {
16665,
},
["Demonic Rune"] = {
16666,
},
["Whitesoul Helm"] = {
16724,
},
["Radiant Leggings"] = {
16725,
},
["Runic Plate Helm"] = {
16726,
},
["Helm of the Great Chief"] = {
16728,
},
["Lionheart Helm"] = {
16729,
},
["Imperial Plate Leggings"] = {
16730,
},
["Runic Breastplate"] = {
16731,
},
["Runic Plate Leggings"] = {
16732,
},
["Orb of Deception"] = {
16739,
},
["Stronghold Gauntlets"] = {
16741,
},
["Enchanted Thorium Helm"] = {
16742,
},
["Enchanted Thorium Leggings"] = {
16744,
},
["Enchanted Thorium Breastplate"] = {
16745,
},
["Invulnerable Mail"] = {
16746,
},
["Combining Charms"] = {
16781,
},
["Summon Shy-Rotam"] = {
16796,
},
["Improved Wrath"] = {
436287,
1248996,
},
["Improved Moonfire"] = {
28854,
},
["Bleakwood Curse"] = {
16871,
},
["Raid Buffs"] = {
16872,
},
["Greater Arcane Elixir"] = {
17539,
17573,
},
["Blaze"] = {
16898,
},
["Hurricane"] = {
1316319,
},
["Strength of the Champion"] = {
16916,
},
["Armor Shatter"] = {
16928,
},
["Ancestor's Vengeance"] = {
1314143,
},
["Thorium Greatsword"] = {
16960,
},
["Bleakwood Hew"] = {
16965,
},
["Inlaid Thorium Hammer"] = {
16967,
},
["Ornate Thorium Handaxe"] = {
16969,
},
["Dawn's Edge"] = {
16970,
},
["Huge Thorium Battleaxe"] = {
16971,
},
["Enchanted Battlehammer"] = {
16973,
},
["Blazing Rapier"] = {
16978,
},
["Rune Edge"] = {
16980,
},
["Orb of Fire"] = {
16982,
},
["Serenity"] = {
16983,
1291103,
},
["Volcanic Hammer"] = {
16984,
},
["Blood Talon"] = {
16986,
},
["Darkspear"] = {
16987,
},
["Hammer of the Titans"] = {
16988,
},
["Planting Banner"] = {
16989,
},
["Arcanite Champion"] = {
16990,
},
["Annihilator"] = {
16991,
},
["Frostguard"] = {
16992,
},
["Masterwork Stormhammer"] = {
16993,
},
["Arcanite Reaper"] = {
16994,
},
["Heartseeker"] = {
16995,
},
["Incendia Powder"] = {
16996,
},
["Devour Magic"] = {
20426,
20427,
20428,
},
["Destroy Tent"] = {
17015,
},
["Placing Beacon Torch"] = {
17016,
},
["Winterfall Firewater"] = {
17038,
},
["Dawn's Gambit"] = {
17045,
},
["Increase Reputation"] = {
17047,
24226,
465675,
1284783,
},
["Soul Claim"] = {
17048,
1234594,
},
["Decay"] = {
446392,
450110,
},
["Create Pamela's Doll"] = {
17133,
},
["Brain Hacker"] = {
17148,
},
["Destiny"] = {
17152,
},
["The Green Tower"] = {
18097,
1325228,
},
["Sprinkling Purified Water"] = {
17155,
},
["Taking Moon Well Sample"] = {
17161,
},
["Release Umi's Yeti"] = {
17166,
},
["Shadow Shot"] = {
29641,
},
["Panther Cage Key"] = {
17176,
},
["Boon of Life"] = {
17179,
},
["Transmute: Arcanite"] = {
17187,
},
["Seeping Willow"] = {
17196,
462628,
},
["Winterspring Frostsaber"] = {
17229,
},
["Overgrowth"] = {
446395,
},
["Mark of the Dragon Lord"] = {
17252,
},
["Test Fetid Skull"] = {
17271,
},
["Heart of the Scale"] = {
17275,
},
["Cannon Fire"] = {
1233908,
},
["Smokey's Lighter"] = {
17283,
},
["Stratholme Holy Water"] = {
17291,
461632,
},
["Aura of Penitence"] = {
17328,
},
["Hanging Thread"] = {
17330,
},
["Fang of the Crystal Spider"] = {
17331,
},
["Argent Dawn"] = {
17350,
},
["Argent Avenger"] = {
17352,
},
["Egan's Blaster"] = {
17368,
},
["Opening Stratholme Postbox"] = {
17432,
},
["Circle of Flame"] = {
17447,
462858,
},
["Testament of Hope"] = {
17448,
},
["Unpainted Mechanostrider"] = {
17454,
},
["Purple Mechanostrider"] = {
17455,
},
["Red & Blue Mechanostrider"] = {
17456,
},
["Fluorescent Green Mechanostrider"] = {
17458,
463005,
},
["Icy Blue Mechanostrider"] = {
17459,
},
["Frost Ram"] = {
17460,
},
["Red Skeletal Horse"] = {
17462,
},
["Blue Skeletal Horse"] = {
17463,
},
["Brown Skeletal Horse"] = {
17464,
},
["Green Skeletal Warhorse"] = {
17465,
},
["Unholy Aura"] = {
17625,
},
["Pet Fish"] = {
17468,
},
["Pet Stone"] = {
17469,
},
["Raise Dead"] = {
1259093,
},
["Find Relic Fragment"] = {
17474,
},
["Rivendare's Deathcharger"] = {
17481,
},
["Skullforge Brand"] = {
17484,
},
["Crest of Retribution"] = {
17495,
},
["Malown's Slam"] = {
17500,
},
["Hand of Timmy"] = {
17505,
},
["Soul Breaker"] = {
17506,
},
["Piccolo of the Flaming Fire"] = {
18400,
},
["Mighty Rage"] = {
17528,
},
["Elixir of the Sages"] = {
17535,
17555,
},
["Awaken Kerlonian"] = {
17536,
},
["Elixir of Brute Force"] = {
17537,
17557,
},
["Elixir of the Mongoose"] = {
17538,
17571,
},
["Greater Stoneshield"] = {
17540,
},
["Arcane Protection"] = {
17549,
},
["Mighty Rage Potion"] = {
17552,
},
["Superior Mana Potion"] = {
17553,
},
["Elixir of Greater Defense"] = {
17554,
},
["Transmute: Air to Fire"] = {
17559,
},
["Transmute: Fire to Earth"] = {
17560,
},
["Transmute: Earth to Water"] = {
17561,
},
["Transmute: Water to Air"] = {
17562,
},
["Transmute: Undeath to Water"] = {
17563,
},
["Transmute: Water to Undeath"] = {
17564,
},
["Transmute: Life to Earth"] = {
17565,
},
["Transmute: Earth to Life"] = {
17566,
},
["Summon Blood Parrot"] = {
17567,
},
["Greater Stoneshield Potion"] = {
17570,
},
["Purification Potion"] = {
17572,
},
["Greater Fire Protection Potion"] = {
17574,
},
["Greater Frost Protection Potion"] = {
17575,
},
["Greater Nature Protection Potion"] = {
17576,
},
["Greater Arcane Protection Potion"] = {
17577,
},
["Greater Shadow Protection Potion"] = {
17578,
},
["Greater Holy Protection Potion"] = {
17579,
},
["Major Mana Potion"] = {
17580,
},
["Alchemists Stone"] = {
17619,
},
["Visions of the Past"] = {
17623,
},
["Petrification"] = {
17624,
},
["Flask of the Titans"] = {
17626,
17635,
},
["Distilled Wisdom"] = {
17627,
},
["Supreme Power"] = {
17628,
},
["Chromatic Resistance"] = {
17629,
},
["Alchemist's Stone"] = {
17632,
},
["Flask of Petrification"] = {
17634,
},
["Flask of Distilled Wisdom"] = {
17636,
},
["Flask of Supreme Power"] = {
17637,
},
["Flask of Chromatic Resistance"] = {
17638,
},
["Wail of the Banshee"] = {
17639,
},
["Ramstein's Lightning Bolts"] = {
1299443,
},
["Argent Dawn Commission"] = {
17670,
},
["Summon Panda"] = {
17707,
330659,
1310331,
},
["Summon Diablo"] = {
17708,
1310329,
},
["Summon Zergling"] = {
17709,
1310330,
},
["Lifestone Healing"] = {
17712,
},
["Suffering"] = {
20393,
20394,
20395,
20396,
},
["Stealth 06"] = {
17746,
},
["Consume Shadows"] = {
20387,
20388,
20389,
20390,
20391,
20392,
},
["Sharp Dresser"] = {
17816,
},
["Scarlet Illusion"] = {
19690,
},
["Enriched Manna Biscuit"] = {
18071,
1226814,
},
["Nightfall"] = {
23653,
},
["Blessed Sunfruit"] = {
18124,
},
["Blessed Sunfruit Juice"] = {
18140,
},
["Kodo Kombobulator"] = {
18153,
},
["Increased Spirit"] = {
1248751,
},
["Mana Regeneration"] = {
24363,
},
["Spotted Yellowtail"] = {
18238,
},
["Cooked Glossy Mightfish"] = {
18239,
},
["Grilled Squid"] = {
18240,
},
["Filet of Redgill"] = {
18241,
},
["Hot Smoked Bass"] = {
18242,
},
["Nightfin Soup"] = {
18243,
},
["Poached Sunscale Salmon"] = {
18244,
},
["Lobster Stew"] = {
18245,
},
["Mightfish Steak"] = {
18246,
},
["Baked Salmon"] = {
18247,
},
["Artisan Fishing"] = {
19890,
},
["Artisan Cook"] = {
19887,
},
["Headmaster's Charge"] = {
18264,
},
["Death by Peasant"] = {
18307,
18308,
},
["Riding Kodo"] = {
18363,
},
["Cloak of Fire"] = {
18364,
18422,
},
["Heal Pet"] = {
18386,
},
["Quick Fade"] = {
18388,
},
["Frostweave Tunic"] = {
18403,
},
["Frostweave Robe"] = {
18404,
},
["Runecloth Bag"] = {
18405,
},
["Runecloth Robe"] = {
18406,
},
["Runecloth Tunic"] = {
18407,
},
["Cindercloth Vest"] = {
18408,
},
["Runecloth Cloak"] = {
18409,
},
["Ghostweave Belt"] = {
18410,
},
["Frostweave Gloves"] = {
18411,
},
["Cindercloth Gloves"] = {
18412,
},
["Ghostweave Gloves"] = {
18413,
},
["Brightcloth Robe"] = {
18414,
},
["Brightcloth Gloves"] = {
18415,
},
["Ghostweave Vest"] = {
18416,
},
["Runecloth Gloves"] = {
18417,
},
["Cindercloth Cloak"] = {
18418,
},
["Felcloth Pants"] = {
18419,
},
["Brightcloth Cloak"] = {
18420,
},
["Wizardweave Leggings"] = {
18421,
},
["Runecloth Boots"] = {
18423,
},
["Frostweave Pants"] = {
18424,
},
["Cindercloth Pants"] = {
18434,
},
["Robe of Winter Night"] = {
18436,
},
["Felcloth Boots"] = {
18437,
},
["Runecloth Pants"] = {
18438,
},
["Brightcloth Pants"] = {
18439,
},
["Mooncloth Leggings"] = {
18440,
},
["Ghostweave Pants"] = {
18441,
},
["Felcloth Hood"] = {
18442,
},
["Runecloth Headband"] = {
18444,
},
["Mooncloth Bag"] = {
18445,
},
["Wizardweave Robe"] = {
18446,
},
["Mooncloth Vest"] = {
18447,
},
["Mooncloth Shoulders"] = {
18448,
},
["Runecloth Shoulders"] = {
18449,
},
["Wizardweave Turban"] = {
18450,
},
["Felcloth Robe"] = {
18451,
},
["Mooncloth Circlet"] = {
18452,
},
["Felcloth Shoulders"] = {
18453,
},
["Gloves of Spell Mastery"] = {
18454,
},
["Bottomless Bag"] = {
18455,
463972,
},
["Truefaith Vestments"] = {
18456,
},
["Robe of the Archmage"] = {
18457,
},
["Robe of the Void"] = {
18458,
},
["Ritual of Doom"] = {
18540,
},
["Demon Pick"] = {
18559,
},
["Mooncloth"] = {
18560,
},
["Weakening Disease"] = {
18633,
},
["Siphon Health"] = {
18652,
},
["Forging"] = {
18711,
},
["Hand of Iruxos"] = {
18762,
},
["Heaven's Blessing"] = {
18787,
},
["Flurry Axe"] = {
18797,
},
["Focus"] = {
18803,
},
["Insight"] = {
18820,
},
["Savior's Sacrifice"] = {
18826,
},
["Conjure Lily Root"] = {
18831,
},
["Lily Root"] = {
18832,
},
["Create Nimboya's Laden Pike"] = {
18887,
},
["The Lion Horn of Stormwind"] = {
20847,
},
["Opening Termite Barrel"] = {
18952,
},
["Restore Life"] = {
18956,
18957,
},
["Summon Lunaclaw"] = {
18974,
19138,
},
["Create Relic Bundle"] = {
18987,
},
["Gray Kodo"] = {
18989,
},
["Brown Kodo"] = {
18990,
},
["Green Kodo"] = {
18991,
},
["Teal Kodo"] = {
18992,
},
["Create Coagulated Rot"] = {
19029,
},
["Heavy Scorpid Bracers"] = {
19048,
},
["Wicked Leather Gauntlets"] = {
19049,
},
["Green Dragonscale Breastplate"] = {
19050,
},
["Heavy Scorpid Vest"] = {
19051,
},
["Wicked Leather Bracers"] = {
19052,
},
["Chimeric Gloves"] = {
19053,
},
["Red Dragonscale Breastplate"] = {
19054,
},
["Runic Leather Gauntlets"] = {
19055,
},
["Rugged Armor Kit"] = {
19057,
},
["Volcanic Leggings"] = {
19059,
},
["Green Dragonscale Leggings"] = {
19060,
},
["Living Shoulders"] = {
19061,
},
["Ironfeather Shoulders"] = {
19062,
},
["Chimeric Boots"] = {
19063,
},
["Heavy Scorpid Gauntlets"] = {
19064,
},
["Runic Leather Bracers"] = {
19065,
},
["Frostsaber Boots"] = {
19066,
},
["Stormshroud Pants"] = {
19067,
},
["Warbear Harness"] = {
19068,
},
["Plant Magic Beans"] = {
19069,
},
["Heavy Scorpid Belt"] = {
19070,
},
["Wicked Leather Headband"] = {
19071,
},
["Runic Leather Belt"] = {
19072,
},
["Chimeric Leggings"] = {
19073,
},
["Frostsaber Leggings"] = {
19074,
},
["Heavy Scorpid Leggings"] = {
19075,
},
["Volcanic Breastplate"] = {
19076,
},
["Blue Dragonscale Breastplate"] = {
19077,
},
["Living Leggings"] = {
19078,
},
["Stormshroud Armor"] = {
19079,
},
["Warbear Woolies"] = {
19080,
},
["Chimeric Vest"] = {
19081,
},
["Runic Leather Headband"] = {
19082,
},
["Wicked Leather Pants"] = {
19083,
},
["Devilsaur Gauntlets"] = {
19084,
},
["Black Dragonscale Breastplate"] = {
19085,
},
["Ironfeather Breastplate"] = {
19086,
},
["Frostsaber Gloves"] = {
19087,
},
["Heavy Scorpid Helm"] = {
19088,
},
["Blue Dragonscale Shoulders"] = {
19089,
},
["Stormshroud Shoulders"] = {
19090,
},
["Runic Leather Pants"] = {
19091,
},
["Wicked Leather Belt"] = {
19092,
},
["Onyxia Scale Cloak"] = {
19093,
22683,
},
["Black Dragonscale Shoulders"] = {
19094,
},
["Living Breastplate"] = {
19095,
},
["Devilsaur Leggings"] = {
19097,
},
["Wicked Leather Armor"] = {
19098,
},
["Heavy Scorpid Shoulders"] = {
19100,
},
["Volcanic Shoulders"] = {
19101,
},
["Runic Leather Armor"] = {
19102,
},
["Runic Leather Shoulders"] = {
19103,
},
["Frostsaber Tunic"] = {
19104,
},
["Onyxia Scale Breastplate"] = {
19106,
},
["Black Dragonscale Leggings"] = {
19107,
},
["Tea with Sugar"] = {
19199,
},
["Spell Lock"] = {
20433,
20434,
},
["Placing Smokey's Explosives"] = {
19250,
},
["Improved Feign Death"] = {
24432,
},
["Crystal of Zin-Malor"] = {
19307,
},
["Summon Mechanical Yeti"] = {
19363,
},
["Gem of the Serpent"] = {
19470,
},
["Tainted Blood"] = {
20429,
20430,
20431,
20432,
},
["Paranoia"] = {
20435,
},
["Apply Salve"] = {
19512,
},
["Tame Ice Claw Bear"] = {
19548,
},
["Draw Water Sample"] = {
19564,
19565,
},
["Salt Shaker"] = {
19566,
},
["Split"] = {
1308463,
},
["Improved Mend Pet"] = {
23560,
},
["Place Ghost Magnet"] = {
19588,
},
["Mana Rejuvenation"] = {
19634,
},
["Prismstone"] = {
19638,
},
["Silver Skeleton Key"] = {
19646,
},
["Golden Skeleton Key"] = {
19649,
},
["Truesilver Skeleton Key"] = {
19651,
},
["Arcanite Skeleton Key"] = {
20709,
},
["Tame Large Crag Boar"] = {
19674,
},
["Tame Snow Leopard"] = {
19687,
},
["Tame Adult Plainstrider"] = {
19688,
},
["Tame Prairie Stalker"] = {
19689,
},
["Tame Swoop"] = {
19692,
},
["Tame Dire Mottled Boar"] = {
19694,
},
["Tame Surf Crawler"] = {
19696,
},
["Tame Armored Scorpid"] = {
19697,
},
["Tame Webwood Lurker"] = {
19693,
},
["Tame Nightsaber Stalker"] = {
19699,
},
["Tame Strigid Screecher"] = {
19700,
},
["Use Bauble"] = {
19719,
},
["Combine Pendants"] = {
19720,
},
["Blessing of Might"] = {
25291,
},
["Blessing of Wisdom"] = {
25290,
},
["Frightalon"] = {
19755,
},
["Thorium Grenade"] = {
19769,
19790,
},
["Summon Lifelike Toad"] = {
19772,
},
["Dark Iron Bomb"] = {
19784,
19799,
},
["Resist Silence 07"] = {
19786,
},
["Thorium Widget"] = {
19791,
},
["Thorium Rifle"] = {
19792,
},
["Lifelike Mechanical Toad"] = {
19793,
},
["Spellpower Goggles Xtreme Plus"] = {
19794,
},
["Thorium Tube"] = {
19795,
},
["Dark Iron Rifle"] = {
19796,
},
["Thorium Shells"] = {
19800,
},
["Tranquilizing Shot"] = {
19801,
},
["Arcanite Dragonling"] = {
19804,
19830,
1318325,
},
["Masterwork Target Dummy"] = {
19805,
19814,
},
["Delicate Arcanite Converter"] = {
19815,
},
["Voice Amplification Modulator"] = {
19819,
},
["Arcane Bomb"] = {
19821,
19831,
},
["Master Engineer's Goggles"] = {
19825,
},
["Flawless Arcanite Rifle"] = {
19833,
},
["QAEnchant Cloak +7 Fire Resistance"] = {
19932,
},
["Illusion: Black Dragonkin"] = {
19937,
},
["Awaken Peon"] = {
19938,
},
["Enchant Bracer - Greater Intellect"] = {
20008,
},
["Enchant Bracer - Superior Spirit"] = {
20009,
},
["Enchant Bracer - Superior Strength"] = {
20010,
},
["Enchant Bracer - Superior Stamina"] = {
20011,
},
["Enchant Gloves - Greater Agility"] = {
20012,
},
["Enchant Gloves - Greater Strength"] = {
20013,
},
["Enchant Cloak - Greater Resistance"] = {
20014,
},
["Enchant Cloak - Superior Defense"] = {
20015,
},
["Enchant Shield - Superior Spirit"] = {
20016,
},
["Enchant Shield - Greater Stamina"] = {
20017,
},
["Enchant Boots - Greater Stamina"] = {
20020,
},
["Enchant Boots - Greater Agility"] = {
20023,
},
["Enchant Boots - Spirit"] = {
20024,
},
["Enchant Chest - Greater Stats"] = {
20025,
},
["Enchant Chest - Major Stamina"] = {
20026,
},
["Enchant Chest - Major Intellect"] = {
20028,
},
["Enchant Weapon - Icy Chill"] = {
20029,
},
["Enchant 2H Weapon - Superior Impact"] = {
20030,
},
["Enchant Weapon - Superior Striking"] = {
20031,
},
["Enchant Weapon - Lifestealing"] = {
20032,
},
["Enchant Weapon - Unholy Weapon"] = {
20033,
},
["Enchant Weapon - Crusader"] = {
20034,
},
["Enchant 2H Weapon - Major Spirit"] = {
20035,
},
["Enchant 2H Weapon - Major Intellect"] = {
20036,
},
["Greater Eternal Essence"] = {
20039,
},
["Lesser Eternal Essence"] = {
20040,
},
["Runed Arcanite Rod"] = {
20051,
},
["Benediction"] = {
23236,
},
["Enchanted Gaea Seed"] = {
20269,
},
["Capturing Termites"] = {
20274,
},
["Improved Seal of the Crusader"] = {
28852,
},
["Bury Samuel's Remains"] = {
20364,
},
["Improved Hammer of Justice"] = {
24188,
},
["Enchanted Resonite Crystal"] = {
20513,
},
["Bind Chapter 1"] = {
20529,
},
["Bind Chapter 2"] = {
20530,
},
["Bind Chapter 3"] = {
20531,
},
["Blood Fury"] = {
24571,
},
["Windreaper"] = {
20586,
},
["Ragged John's Neverending Cup"] = {
20587,
},
["Undermine Clam Chowder"] = {
20626,
},
["Furbolg Medicine Pouch"] = {
20631,
},
["Searing Arrow"] = {
29638,
},
["Soulstone Resurrection"] = {
20707,
20762,
20763,
20764,
20765,
},
["Summon Karang's Banner"] = {
20737,
},
["Triage"] = {
20804,
},
["Collect Dire Water"] = {
20814,
},
["Flarecore Mantle"] = {
20848,
},
["Flarecore Gloves"] = {
20849,
},
["Corehound Boots"] = {
20853,
},
["Molten Helm"] = {
20854,
},
["Black Dragonscale Boots"] = {
20855,
},
["Fiery Chain Girdle"] = {
20872,
},
["Fiery Chain Shoulders"] = {
20873,
},
["Dark Iron Bracers"] = {
20874,
},
["Rumsey Rum"] = {
20875,
},
["Dark Iron Leggings"] = {
20876,
},
["Vitality"] = {
1220770,
},
["Dark Iron Reaver"] = {
20890,
},
["Dark Iron Destroyer"] = {
20897,
},
["Mithril Headed Trout"] = {
20916,
},
["Melodious Rapture"] = {
21050,
},
["Echo of Archimonde"] = {
21079,
},
["Maraudon Portal"] = {
21127,
},
["Gingerbread Cookie"] = {
21143,
},
["Egg Nog"] = {
21144,
21149,
},
["Gutgore Ripper"] = {
21151,
461682,
},
["Earthshaker"] = {
21152,
},
["Bonereaver's Edge"] = {
21153,
},
["Eye of Sulfuras"] = {
21160,
460462,
},
["Sulfuron Hammer"] = {
21161,
460460,
},
["Snowball"] = {
21343,
25677,
},
["Ryson's Eye in the Sky"] = {
21171,
21425,
},
["Summon Thunderstrike"] = {
21180,
461689,
464945,
},
["Summon Shadowstrike"] = {
21181,
461688,
464946,
},
["Spinal Reaper"] = {
21185,
461700,
},
["Corrupted Fear"] = {
27780,
462229,
},
["Aspect of Neptulon"] = {
21332,
},
["Planting Guse's Beacon"] = {
21355,
},
["Aqual Quintessence - Dowse Molten Core Rune"] = {
21358,
},
["Planting Jeztor's Beacon"] = {
21370,
},
["Planting Mulverick's Beacon"] = {
21371,
},
["Syndicate Tracker (MURP) DND"] = {
21391,
},
["Healing Draught"] = {
21393,
21394,
},
["Planting Ryson's Beacon"] = {
21537,
21538,
},
["Create Shredder"] = {
21544,
21565,
},
["Prayer of Fortitude"] = {
21562,
21564,
},
["Planting Ichman's Beacon"] = {
21728,
},
["Planting Slidore's Beacon"] = {
21729,
},
["Planting Vipore's Beacon"] = {
21730,
},
["Perm. Illusion Skeleton"] = {
21751,
},
["Frostwolf Muzzle DND"] = {
21794,
},
["Snowman"] = {
21848,
},
["Gift of the Wild"] = {
21849,
21850,
},
["Alterac Ram Collar DND"] = {
21866,
},
["Collect Orange Crystal Liquid"] = {
21884,
},
["Heal Vylestem Vine"] = {
21885,
},
["Edge of Winter"] = {
21913,
},
["Elixir of Frost Power"] = {
21923,
},
["Enchant Weapon - Winter's Might"] = {
21931,
},
["Snowmaster 9000"] = {
21935,
21940,
},
["Gloves of the Greatfather"] = {
21943,
},
["Green Holiday Shirt"] = {
21945,
},
["Recite Words of Celebras"] = {
21950,
},
["Dispel Poison"] = {
21954,
},
["Razorlash Root"] = {
21955,
},
["Physical Protection"] = {
21956,
},
["Create Amulet of Union"] = {
21957,
},
["Stout Heart"] = {
21958,
},
["Manifest Spirit"] = {
21960,
},
["Mark of the Chosen"] = {
21969,
},
["Engulfing Shadows"] = {
21978,
},
["Talisman of Binding"] = {
21991,
},
["Thunderfury"] = {
21992,
468156,
},
["QAEnchant Bracer +9 Strength"] = {
22051,
},
["QAEnchant Bracer +9 Stamina"] = {
22052,
},
["QAEnchant Bracer +9 Spirit"] = {
22053,
},
["QAEnchant Bracer +7 Intellect"] = {
22054,
},
["QAEnchant Chest +100 Health"] = {
22089,
},
["QAEnchant Chest +100 Mana"] = {
22090,
},
["QAEnchant Cloak +5 Resistances"] = {
22091,
},
["QAEnchant Cloak +70 Armor"] = {
22092,
},
["QAEnchant 2H Weapon +9 Damage"] = {
22094,
},
["QAEnchant Weapon +5 Damage"] = {
22095,
},
["QAEnchant Shield +7 Stamina"] = {
22098,
},
["QAEnchant Shield +8 Frost Resistance"] = {
22099,
},
["QAEnchant Shield +9 Spirit"] = {
22100,
},
["QAEnchant Boots +7 Agility"] = {
22101,
},
["QAEnchant Boots +5 Spirit"] = {
22102,
},
["QAEnchant Boots +7 Stamina"] = {
22103,
},
["QAEnchant Gloves +7 Strength"] = {
22104,
},
["QAEnchant Gloves +7 Agility"] = {
22105,
},
["QAEnchant Gloves +1% Haste"] = {
22106,
},
["Commanding Shout"] = {
403215,
},
["Tender Wolf Steak"] = {
22480,
},
["Fill Amethyst Phial"] = {
22562,
},
["Recall"] = {
22563,
22564,
},
["Summon Ar'lia"] = {
22567,
},
["Ferocious Bite"] = {
31018,
},
["5% speed bonus"] = {
22586,
},
["8% speed bonus"] = {
22587,
},
["10% speed bonus"] = {
22588,
},
["13% speed bonus"] = {
22589,
},
["15% speed bonus"] = {
22590,
},
["Flame Mantle of the Dawn"] = {
22593,
},
["Frost Mantle of the Dawn"] = {
22594,
},
["Shadow Mantle of the Dawn"] = {
22596,
},
["Nature Mantle of the Dawn"] = {
22597,
},
["Arcane Mantle of the Dawn"] = {
22598,
},
["Chromatic Mantle of the Dawn"] = {
22599,
},
["Force Reactive Disk"] = {
22618,
22620,
22797,
},
["Eskhandar's Rake"] = {
22639,
},
["Eskhandar's Rage"] = {
22640,
1223975,
},
["Field Repair Bot 74A"] = {
22700,
22704,
},
["Shadowskin Gloves"] = {
22711,
},
["Black War Steed"] = {
22717,
},
["Black War Kodo"] = {
22718,
},
["Black Battlestrider"] = {
22719,
},
["Black War Ram"] = {
22720,
},
["Black War Raptor"] = {
22721,
},
["Red Skeletal Warhorse"] = {
22722,
},
["Black War Tiger"] = {
22723,
},
["Black War Wolf"] = {
22724,
},
["Core Armor Kit"] = {
22725,
22727,
},
["Major Rejuvenation Potion"] = {
22732,
},
["Gordok Ogre Suit"] = {
22736,
},
["Enchant Weapon - Spell Power"] = {
22749,
},
["Enchant Weapon - Healing Power"] = {
22750,
},
["Sharpen Weapon - Critical"] = {
22756,
},
["Elemental Sharpening Stone"] = {
22757,
},
["Flarecore Wraps"] = {
22759,
},
["Runn Tum Tuber Surprise"] = {
22761,
},
["Hamstring Rage Reduction"] = {
22778,
459608,
},
["Biznicks 247x128 Accurascope"] = {
22779,
22793,
},
["Gordok Green Grog"] = {
22789,
},
["Kreeg's Stout Beatdown"] = {
22790,
},
["Plant Thornling"] = {
22792,
},
["Core Marksman Rifle"] = {
22795,
},
["Ghost Wolf Speed"] = {
22801,
459606,
},
["Greater Water Breathing"] = {
22807,
},
["Arcanum of Rapidity"] = {
22840,
},
["Arcanum of Focus"] = {
22844,
},
["Arcanum of Protection"] = {
22846,
},
["Increased Hunter Pet Damage"] = {
22854,
423484,
},
["Pimgib's Collar"] = {
22855,
},
["Belt of the Archmage"] = {
22866,
},
["Felcloth Gloves"] = {
22867,
},
["Inferno Gloves"] = {
22868,
},
["Mooncloth Gloves"] = {
22869,
},
["Cloak of Warding"] = {
22870,
},
["Undo Crowd Control Rogue"] = {
22891,
},
["Mooncloth Robe"] = {
22902,
},
["Place Unfired Blade"] = {
22905,
},
["Plunging Blade into Onyxia"] = {
22906,
462675,
},
["Girdle of Insight"] = {
22921,
},
["Mongoose Boots"] = {
22922,
},
["Swift Flight Bracers"] = {
22923,
},
["Chromatic Cloak"] = {
22926,
},
["Hide of the Wild"] = {
22927,
},
["Shifting Cloak"] = {
22928,
},
["Seal Felvine Shard"] = {
22949,
},
["The Breaking"] = {
22989,
},
["The Forming"] = {
22990,
},
["Battle Standard"] = {
23034,
23035,
23538,
23539,
},
["Summon Alarm-o-Bot"] = {
23004,
},
["Powerful Seaforium Charge"] = {
23008,
23080,
},
["Summon Orphan"] = {
23012,
23013,
},
["Crystal Prison"] = {
23015,
},
["Arcane Brilliance"] = {
23028,
},
["Mana Shield Absorb Increase"] = {
23037,
459599,
},
["Call Anathema"] = {
23041,
461962,
1327991,
},
["Call Benediction"] = {
23042,
461961,
1327993,
},
["Mind Blast Cast Pushback Reduction"] = {
23043,
459604,
},
["Searing Pain Cast Pushback Reduction"] = {
23046,
459607,
},
["Sprint Duration Increase"] = {
23049,
459605,
},
["Igniting Kroshius"] = {
23054,
},
["Fix Ritual Bell (DND)"] = {
23058,
},
["Battle Squawk"] = {
1317480,
},
["Fix Ritual Node"] = {
23061,
},
["Fix Ritual Candle (DND)"] = {
23062,
},
["Dense Dynamite"] = {
23063,
},
["EZ-Thro Dynamite II"] = {
23069,
},
["Truesilver Transformer"] = {
23071,
},
["Gyrofreeze Ice Reflector"] = {
23077,
},
["Goblin Jumper Cables XL"] = {
23078,
},
["Major Recombobulator"] = {
23079,
},
["Hyper-Radiant Flame Reflector"] = {
23081,
},
["Ultra-Flash Shadow Reflector"] = {
23082,
},
["Alarm-O-Bot"] = {
23096,
},
["Fire Reflector"] = {
23097,
},
["Eye of Divinity"] = {
23101,
},
["World Enlarger"] = {
23126,
23129,
},
["Frost Reflector"] = {
23131,
},
["Shadow Reflector"] = {
23132,
},
["Goblin Bomb"] = {
23134,
},
["Heavy Leather Ball"] = {
23135,
23190,
},
["Release J'eevee"] = {
23136,
},
["QAEnchant Weapon Crusader"] = {
23141,
},
["QAEnchant Weapon Icy Chill"] = {
23142,
},
["QAEnchant Weapon Spell Power"] = {
23143,
},
["QAEnchant Weapon Healing Power"] = {
23144,
},
["Balance of Light and Shadow"] = {
23151,
463008,
},
["Summon Xorothian Dreadsteed"] = {
23152,
},
["Arcane Shot Mana Reduction"] = {
23157,
},
["Taint of Shadow"] = {
23179,
},
["Release Imp"] = {
23180,
},
["Forming Rhok'delar"] = {
23192,
462623,
},
["Place Scryer"] = {
23204,
},
["Exorcise Spirits"] = {
23208,
},
["Stealth Detection 10"] = {
23217,
},
["Swift Mistsaber"] = {
23219,
},
["Swift Dawnsaber"] = {
23220,
},
["Swift Frostsaber"] = {
23221,
},
["Swift Yellow Mechanostrider"] = {
23222,
},
["Swift White Mechanostrider"] = {
23223,
},
["Swift Green Mechanostrider"] = {
23225,
},
["Swift Palomino"] = {
23227,
},
["Swift White Steed"] = {
23228,
},
["Swift Brown Steed"] = {
23229,
},
["Binding Volume I"] = {
23231,
},
["Binding Volume II"] = {
23232,
},
["Binding Volume III"] = {
23233,
},
["Swift Brown Ram"] = {
23238,
},
["Swift Gray Ram"] = {
23239,
},
["Swift White Ram"] = {
23240,
},
["Swift Blue Raptor"] = {
23241,
},
["Swift Olive Raptor"] = {
23242,
},
["Swift Orange Raptor"] = {
23243,
},
["Purple Skeletal Warhorse"] = {
23246,
},
["Great White Kodo"] = {
23247,
},
["Great Gray Kodo"] = {
23248,
},
["Great Brown Kodo"] = {
23249,
},
["Swift Brown Wolf"] = {
23250,
},
["Swift Timber Wolf"] = {
23251,
},
["Swift Gray Wolf"] = {
23252,
},
["Redeeming the Soul"] = {
23254,
},
["Fiery Aura"] = {
23266,
461694,
},
["Ephemeral Power"] = {
23271,
461680,
},
["Immune Charm/Fear/Polymorph"] = {
23273,
},
["Immune Fear/Polymorph/Snare"] = {
23274,
},
["Immune Fear/Polymorph/Stun"] = {
23276,
},
["Immune Charm/Fear/Stun"] = {
23277,
},
["Seal of the Crusader Judgement Increase"] = {
23300,
},
["Swift Stormsaber"] = {
23338,
},
["Transmogrify!"] = {
23359,
},
["Barbaric Bracers"] = {
23399,
},
["Soft Landin'"] = {
23409,
},
["Summon Albino Snapjaw"] = {
23428,
},
["Summon Loggerhead Snapjaw"] = {
23429,
},
["Summon Olive Snapjaw"] = {
23430,
},
["Summon Leatherback Snapjaw"] = {
23431,
},
["Summon Hawksbill Snapjaw"] = {
23432,
},
["Increased Holy Criticals"] = {
23435,
},
["Everlook Transporter"] = {
23442,
},
["Gnomish Transporter"] = {
23453,
},
["Aura of Protection"] = {
23506,
},
["Snake Burst Firework"] = {
23507,
},
["Frostwolf Howler"] = {
23509,
},
["Stormpike Battle Charger"] = {
23510,
},
["Placing Message to the Wildhammer"] = {
23514,
},
["Summon Tiny Red Dragon"] = {
23530,
},
["Summon Tiny Green Dragon"] = {
23531,
},
["Warsong Gulch Enriched Ration"] = {
23540,
},
["Warsong Gulch Iron Ration"] = {
23541,
},
["Warsong Gulch Field Ration"] = {
23542,
},
["Luffa"] = {
23595,
},
["Reduce Threat"] = {
23604,
},
["Spell Vulnerability"] = {
23605,
},
["Heavy Timbermaw Belt"] = {
23628,
},
["Heavy Timbermaw Boots"] = {
23629,
},
["Girdle of the Dawn"] = {
23632,
},
["Gloves of the Dawn"] = {
23633,
},
["Dark Iron Helm"] = {
23636,
},
["Dark Iron Gauntlets"] = {
23637,
},
["Black Amnesty"] = {
23638,
},
["Blackfury"] = {
23639,
},
["Hourglass Sand"] = {
23645,
},
["Ebon Hand"] = {
23650,
},
["Blackguard"] = {
23652,
},
["Wisdom of the Timbermaw"] = {
23662,
},
["Mantle of the Timbermaw"] = {
23663,
},
["Argent Boots"] = {
23664,
},
["Argent Shoulders"] = {
23665,
},
["Flarecore Robe"] = {
23666,
},
["Flarecore Leggings"] = {
23667,
},
["Beasts Deck"] = {
23677,
},
["Warlord Deck"] = {
23678,
},
["Elementals Deck"] = {
23679,
},
["Portals Deck"] = {
23680,
},
["Heroism"] = {
23689,
1213419,
},
["Twisting Nether"] = {
23701,
1213411,
},
["Aura of the Blue Dragon"] = {
23688,
1213421,
},
["Alterac Manna Biscuit"] = {
23692,
},
["Alterac Spring Water"] = {
23698,
},
["Might of the Timbermaw"] = {
23703,
},
["Timbermaw Brawlers"] = {
23704,
},
["Dawn Treaders"] = {
23705,
},
["Golden Mantle of the Dawn"] = {
23706,
},
["Lava Belt"] = {
23707,
},
["Chromatic Gauntlets"] = {
23708,
},
["Corehound Belt"] = {
23709,
},
["Molten Belt"] = {
23710,
},
["Untamed Fury"] = {
23719,
469828,
},
["Blessing of the Black Book"] = {
23720,
467459,
},
["Arcane Infused"] = {
23721,
467446,
},
["Mind Quickening"] = {
23723,
467141,
},
["Metamorphosis Rune"] = {
23724,
},
["Gift of Life"] = {
23725,
467499,
},
["Venomous Totem"] = {
23726,
467511,
},
["Blinding Light"] = {
23733,
467522,
},
["Nature Aligned"] = {
23734,
467523,
},
["Aegis of Preservation"] = {
23780,
467525,
},
["Powerful Anti-Venom"] = {
23786,
23787,
},
["Enchant Weapon - Strength"] = {
23799,
},
["Enchant Weapon - Agility"] = {
23800,
},
["Enchant Bracer - Mana Regeneration"] = {
23801,
},
["Enchant Bracer - Healing Power"] = {
23802,
},
["Enchant Weapon - Mighty Spirit"] = {
23803,
},
["Enchant Weapon - Mighty Intellect"] = {
23804,
},
["Summon Jubling"] = {
23811,
},
["Hatch Egg"] = {
23851,
},
["Jubling Cooldown"] = {
23853,
},
["Seal of the Dawn"] = {
23930,
1219539,
1219548,
1220514,
1223348,
1223349,
1223350,
1223351,
1223352,
1223353,
1223354,
1223355,
1223357,
1223367,
1223368,
1223370,
1223371,
1223372,
1223373,
1223374,
1223375,
1223376,
1223379,
1223380,
1223381,
1223382,
1223383,
1223384,
1223385,
1223386,
1223387,
},
["Item - Minor Run Speed"] = {
23990,
},
["Damage Absorb"] = {
23991,
25746,
25747,
25750,
},
["Bounty of the Harvest"] = {
24006,
},
["Minor Movement Speed"] = {
24090,
},
["Bloodvine Vest"] = {
24091,
},
["Bloodvine Leggings"] = {
24092,
},
["Bloodvine Boots"] = {
24093,
},
["Primal Batskin Jerkin"] = {
24121,
},
["Primal Batskin Gloves"] = {
24122,
},
["Primal Batskin Bracers"] = {
24123,
},
["Blood Tiger Breastplate"] = {
24124,
},
["Blood Tiger Shoulders"] = {
24125,
},
["Bloodsoul Breastplate"] = {
24136,
},
["Bloodsoul Shoulders"] = {
24137,
},
["Bloodsoul Gauntlets"] = {
24138,
},
["Darksoul Breastplate"] = {
24139,
},
["Darksoul Leggings"] = {
24140,
},
["Darksoul Shoulders"] = {
24141,
},
["Presence of Might"] = {
24149,
468373,
},
["Syncretist's Sigil"] = {
24160,
468330,
},
["Death's Embrace"] = {
24161,
468347,
},
["Falcon's Call"] = {
24162,
468325,
},
["Vodouisant's Vigilant Embrace"] = {
24163,
},
["Presence of Sight"] = {
24164,
468380,
},
["Hoodoo Hex"] = {
24165,
468365,
},
["Prophetic Aura"] = {
24167,
468342,
},
["Animist's Caress"] = {
24168,
468314,
},
["Uther's Tribute"] = {
24194,
},
["Grom's Tribute"] = {
24195,
},
["Rune of the Dawn"] = {
24198,
},
["Decapitate"] = {
25669,
467819,
},
["Swift Razzashi Raptor"] = {
24242,
},
["String Together Heads"] = {
24245,
},
["Zulian Slice"] = {
24251,
467738,
},
["Swift Zulian Tiger"] = {
24252,
},
["Serpent's Hiss"] = {
24254,
},
["Jeklik's Crushing Blow"] = {
24257,
467642,
},
["Extinguish"] = {
24264,
},
["Mar'li's Brain Boost"] = {
24268,
},
["Punctured Voodoo Doll DRU DND"] = {
24279,
468559,
},
["Punctured Voodoo Doll HUN DND"] = {
24280,
468563,
},
["Punctured Voodoo Doll ROG DND"] = {
24281,
468560,
},
["Punctured Voodoo Doll MAG DND"] = {
24282,
468556,
},
["Punctured Voodoo Doll PRT DND"] = {
24284,
468558,
},
["Punctured Voodoo Doll PAL DND"] = {
24285,
468562,
},
["Punctured Voodoo Doll SHM DND"] = {
24288,
468555,
},
["Punctured Voodoo Doll WAR DND"] = {
24289,
468552,
},
["Punctured Voodoo Doll WLK DND"] = {
24290,
},
["Eternium Fishing Line"] = {
24302,
},
["Blood Siphon"] = {
1299948,
},
["Pagle's Point Cast - Create Mudskunk Lure"] = {
24325,
},
["Revive"] = {
437138,
},
["Hook of the Master Angler"] = {
24347,
},
["Fear Resistance 4"] = {
24351,
},
["Devilsaur Glare"] = {
24352,
},
["Devilsaur Tooth"] = {
24353,
},
["Prayer Beads Blessing"] = {
24354,
},
["Bloodvine Goggles"] = {
24356,
},
["Bloodvine Lens"] = {
24357,
},
["Greater Dreamless Sleep"] = {
24360,
},
["Major Troll's Blood Elixir"] = {
24361,
24368,
},
["Increased 1H Fist Weapons"] = {
24362,
},
["Living Free Action"] = {
24364,
},
["Mageblood Elixir"] = {
24365,
},
["Greater Dreamless Sleep Potion"] = {
24366,
},
["Living Action Potion"] = {
24367,
},
["Destroy Bijou"] = {
24377,
1213146,
},
["Spirit of Zanza"] = {
24382,
},
["Swiftness of Zanza"] = {
24383,
},
["Essence Mango"] = {
24384,
},
["Brain Damage"] = {
1290950,
},
["Chaos Fire"] = {
24389,
},
["Frosty Zap"] = {
24392,
},
["Dark Iron Boots"] = {
24399,
},
["Arathi Basin Field Ration"] = {
24409,
},
["Arathi Basin Iron Ration"] = {
24410,
},
["Arathi Basin Enriched Ration"] = {
24411,
},
["Sheen of Zanza"] = {
24417,
},
["Heavy Crocolisk Stew"] = {
24418,
},
["Zandalar Signet of Serenity"] = {
24420,
},
["Zandalar Signet of Mojo"] = {
24421,
},
["Zandalar Signet of Might"] = {
24422,
},
["Diamond Flask"] = {
1318073,
},
["Improved Rain of Fire/Hellfire"] = {
24430,
},
["Improved Wrath/Starfire"] = {
24433,
468260,
},
["Copy of Improved Mana/Health Totems"] = {
24436,
},
["Brilliant Light"] = {
24498,
468461,
},
["Energized Shield"] = {
24499,
468460,
},
["Refocus"] = {
24531,
},
["Burst of Energy"] = {
24532,
468458,
},
["Nimble Healing Touch"] = {
24542,
},
["Massive Destruction"] = {
24543,
468540,
},
["Arcane Potency"] = {
24544,
},
["Rapid Healing"] = {
24546,
468531,
},
["Brittle Armor"] = {
24574,
},
["Chromatic Mount"] = {
24576,
},
["Pagle's Broken Reel"] = {
24610,
468164,
},
["Unstable Power"] = {
24658,
},
["Restless Strength"] = {
24661,
},
["Attack Power - Feral (+574)"] = {
24694,
},
["Summon Murky"] = {
24696,
},
["Attack Power - Feral (+280)"] = {
24697,
},
["Dreamscale Breastplate"] = {
24703,
1213751,
},
["Toss Stink Bomb"] = {
24706,
},
["Pirate Costume"] = {
24717,
},
["Ninja Costume"] = {
24718,
466596,
},
["Leper Gnome Costume"] = {
24719,
},
["Random Costume"] = {
24720,
},
["Skeleton Costume"] = {
24724,
},
["Deputize Agent of Nozdormu"] = {
24726,
},
["Bat Costume"] = {
24733,
},
["Ghost Costume"] = {
24737,
},
["Wisp Costume"] = {
24741,
},
["Twilight Cultist Disguise"] = {
24748,
24782,
},
["Draw Ancient Glyphs"] = {
24815,
},
["Shatter Soul Gem"] = {
24828,
},
["Holy Mightstone"] = {
24833,
},
["Spitfire Bracers"] = {
24846,
1213726,
},
["Spitfire Gauntlets"] = {
24847,
1213728,
},
["Spitfire Breastplate"] = {
24848,
1213731,
},
["Sandstalker Bracers"] = {
24849,
1213717,
},
["Sandstalker Gauntlets"] = {
24850,
1213720,
},
["Sandstalker Breastplate"] = {
24851,
1213723,
},
["Sanctified Orb"] = {
24865,
},
["Create Crest of Beckoning: Fire"] = {
24874,
},
["Earthen Sigil"] = {
24884,
},
["Create Crest of Beckoning: Air"] = {
24885,
},
["Create Crest of Beckoning: Earth"] = {
24887,
},
["Create Crest of Beckoning: Water"] = {
24888,
},
["Create Signet of Beckoning: Fire"] = {
24889,
},
["Create Signet of Beckoning: Air"] = {
24890,
},
["Create Signet of Beckoning: Earth"] = {
24891,
},
["Create Signet of Beckoning: Water"] = {
24892,
},
["Create Scepter of Beckoning: Fire"] = {
24895,
},
["Create Scepter of Beckoning: Air"] = {
24896,
},
["Create Scepter of Beckoning: Earth"] = {
24897,
},
["Create Scepter of Beckoning: Water"] = {
24898,
},
["Runed Stygian Leggings"] = {
24901,
},
["Runed Stygian Belt"] = {
24902,
},
["Runed Stygian Boots"] = {
24903,
},
["Darkrune Gauntlets"] = {
24912,
},
["Darkrune Helm"] = {
24913,
},
["Darkrune Breastplate"] = {
24914,
},
["Hallow's End Candy"] = {
24930,
},
["Black Whelp Tunic"] = {
24940,
},
["Clean Up Stink Bomb"] = {
24973,
},
["Acid Blast"] = {
24993,
1215377,
},
["Healing of the Ages"] = {
24998,
1213147,
},
["Summon Murki"] = {
25018,
},
["Rumsey Rum Light"] = {
25037,
},
["Enchant Gloves - Threat"] = {
25072,
},
["Enchant Gloves - Shadow Power"] = {
25073,
},
["Enchant Gloves - Frost Power"] = {
25074,
},
["Enchant Gloves - Fire Power"] = {
25078,
},
["Enchant Gloves - Healing Power"] = {
25079,
},
["Enchant Gloves - Superior Agility"] = {
25080,
},
["Enchant Cloak - Greater Fire Resistance"] = {
25081,
},
["Enchant Cloak - Greater Nature Resistance"] = {
25082,
},
["Enchant Cloak - Stealth"] = {
25083,
},
["Enchant Cloak - Subtlety"] = {
25084,
},
["Enchant Cloak - Dodge"] = {
25086,
},
["Minor Wizard Oil"] = {
25117,
25124,
},
["Minor Mana Oil"] = {
25118,
25125,
},
["Lesser Wizard Oil"] = {
25119,
25126,
},
["Lesser Mana Oil"] = {
25120,
25127,
},
["Wizard Oil"] = {
25121,
25128,
},
["Brilliant Wizard Oil"] = {
25122,
25129,
},
["Brilliant Mana Oil"] = {
25123,
25130,
},
["Transmute: Elemental Fire"] = {
25146,
},
["Summon Disgusting Oozeling"] = {
25162,
},
["Deadly Poison V"] = {
25347,
25351,
},
["Firework"] = {
25465,
},
["Dirge's Kickin' Chimaerok Chops"] = {
25659,
},
["Energize"] = {
1294025,
},
["Narain!"] = {
25688,
},
["Brain Food"] = {
25692,
25693,
},
["Smoked Sagefish"] = {
25704,
},
["Bind Draconic For Dummies"] = {
25719,
},
["Place Loot"] = {
25720,
},
["Rumsey Rum Dark"] = {
25722,
},
["Mystical Disjunction"] = {
25767,
},
["Place Arcanite Buoy"] = {
25783,
},
["Demon Summoning Torch"] = {
25793,
},
["Rumsey Rum Black Label"] = {
25804,
},
["Firecrackers"] = {
25822,
},
["Spotlight"] = {
25823,
},
["Summon Baby Shark"] = {
25849,
},
["Lightheaded"] = {
25851,
1307411,
},
["Empty Festive Mug"] = {
25853,
},
["Reindeer Transformation"] = {
25860,
434495,
},
["Summon Black Qiraji Battle Tank"] = {
26656,
},
["Earthstrike"] = {
25891,
1214278,
},
["Grace of Earth"] = {
25892,
},
["Spell Blasting"] = {
25906,
1214280,
},
["Summon Blue Qiraji Battle Tank"] = {
25953,
},
["Sagefish Delight"] = {
25954,
},
["Graccu's Mince Meat Fruitcake"] = {
25990,
},
["Mistletoe"] = {
26004,
},
["Toast"] = {
26008,
},
["Summon Tranquil Mechanical Yeti"] = {
26010,
},
["QAEnchant Boots +8% Speed"] = {
26019,
},
["QAEnchant Gloves +5 Herbalism"] = {
26020,
},
["Windblossom Berries"] = {
26030,
},
["Summon Snowman"] = {
26469,
},
["Summon Red Qiraji Battle Tank"] = {
26054,
},
["Summon Yellow Qiraji Battle Tank"] = {
26055,
},
["Summon Green Qiraji Battle Tank"] = {
26056,
},
["Defender of the Timbermaw"] = {
26066,
1318470,
},
["Summon Mechanical Greench"] = {
26067,
},
["Holiday Cheer"] = {
26074,
},
["Soul Pouch"] = {
26085,
},
["Felcloth Bag"] = {
26086,
},
["Core Felcloth Bag"] = {
26087,
},
["Thunderstomp"] = {
1320498,
},
["Glimpse of Madness"] = {
26108,
1214205,
},
["Attack Power - Feral (+140)"] = {
26153,
},
["Obsidian Insight"] = {
26166,
1214233,
},
["Chitinous Spikes"] = {
26168,
1214263,
},
["Resist Silence 10"] = {
26208,
},
["Dim Sum"] = {
26263,
},
["Create Elune Stone"] = {
26265,
},
["Elixir of Holy Power"] = {
26277,
},
["Stormshroud Gloves"] = {
26279,
},
["Small Red Rocket"] = {
26286,
26418,
},
["Small Blue Rocket"] = {
26291,
26416,
},
["Small Green Rocket"] = {
26292,
26417,
},
["Small Purple Rocket"] = {
26293,
1319154,
},
["Small White Rocket"] = {
26294,
1319155,
},
["Small Yellow Rocket"] = {
26295,
1319156,
},
["Create Firework Rocket Launcher"] = {
26298,
},
["Create Cluster Rocket Launcher"] = {
26299,
},
["Blue Firework Cluster"] = {
26304,
},
["Green Firework Cluster"] = {
26325,
},
["Purple Firework Cluster"] = {
26326,
},
["Red Firework Cluster"] = {
26327,
},
["White Firework Cluster"] = {
26328,
},
["Yellow Firework Cluster"] = {
26329,
},
["Large Blue Rocket"] = {
26333,
26420,
},
["Large Green Rocket"] = {
26334,
26421,
},
["Large Purple Rocket"] = {
26335,
1319157,
},
["Large Red Rocket"] = {
26336,
26422,
},
["Large White Rocket"] = {
26337,
1319158,
},
["Large Yellow Rocket"] = {
26338,
1319159,
},
["Lunar Invititation"] = {
26373,
},
["Elune's Candle"] = {
26374,
},
["Combo PROC Test"] = {
1235493,
},
["Moonglow Alcohol"] = {
26389,
},
["Tentacle Call"] = {
26391,
1214206,
},
["Arcane Shroud"] = {
26400,
},
["Festival Dress"] = {
26403,
},
["Festival Suit"] = {
26407,
},
["Blue Rocket Cluster"] = {
26423,
},
["Green Rocket Cluster"] = {
26424,
},
["Red Rocket Cluster"] = {
26425,
},
["Large Blue Rocket Cluster"] = {
26426,
},
["Large Green Rocket Cluster"] = {
26427,
},
["Large Red Rocket Cluster"] = {
26428,
},
["Firework Launcher"] = {
26442,
},
["Firework Cluster Launcher"] = {
26443,
},
["Mercurial Shield"] = {
26463,
1213209,
},
["Persistent Shield"] = {
26467,
},
["Badge of the Swarmguard"] = {
26480,
1213297,
},
["Large Blue Firework Cluster"] = {
26488,
},
["Large Green Firework Cluster"] = {
26490,
},
["Large Purple Firework Cluster"] = {
26516,
},
["Large Red Firework Cluster"] = {
26517,
},
["Large White Firework Cluster"] = {
26518,
},
["Large Yellow Firework Cluster"] = {
26519,
},
["Lucky Lunar Rocket"] = {
26521,
},
["Summon Reindeer"] = {
26529,
},
["Summon Helper"] = {
26532,
26541,
},
["Nullify"] = {
1225291,
},
["Opening Scarab Coffer"] = {
26587,
},
["Opening Greater Scarab Coffer"] = {
26588,
},
["Create Heart Candy"] = {
26678,
},
["Cologne"] = {
26681,
},
["Perfume"] = {
26682,
},
["QAEnchant Weapon +20 Spirit"] = {
26743,
},
["Shard of the Fallen Star"] = {
26789,
1214214,
},
["QAEnchant Weapon +15 Agility"] = {
26792,
},
["QAEnchant Weapon +22 Intellect"] = {
26793,
},
["Picnic Blanket"] = {
26846,
},
["Give Friendship Bracelet"] = {
26899,
},
["Stealth 08"] = {
27037,
},
["Increased Pet Health +3%"] = {
27038,
},
["Increased Pet Crit +2%"] = {
27043,
},
["QAEnchant Weapon +15 Strength"] = {
27093,
},
["QAEnchant Weapon Unholy"] = {
27102,
},
["QAEnchant Weapon Lifestealing"] = {
27104,
},
["QAEnchant Chest +4 Stats"] = {
27107,
},
["QAEnchant Gloves +20 Frost Damage"] = {
27108,
},
["QAEnchant Gloves +20 Fire Damage"] = {
27109,
},
["QAEnchant Gloves +20 Shadow Damage"] = {
27110,
},
["QAEnchant Gloves +30 Healing"] = {
27111,
},
["QAEnchant Gloves +15 Agility"] = {
27112,
},
["QAEnchant Gloves +2% Threat"] = {
27113,
},
["QAEnchant Gloves +5 Skinning"] = {
27114,
},
["QAEnchant Bracer +4 Mana\\5"] = {
27115,
},
["QAEnchant Bracer +24 Healing"] = {
27116,
},
["QAEnchant Shield +2% Block Chance"] = {
27117,
},
["QAEnchant Cloak +15 Fire Resistance"] = {
27118,
},
["QAEnchant Cloak +15 Nature Resistance"] = {
27119,
},
["QAEnchant Cloak +8 Stealth"] = {
27120,
},
["QAEnchant Cloak -2% Threat"] = {
27121,
},
["QAEnchant Cloak +1% Dodge"] = {
27122,
},
["Left Piece of Lord Valthalak's Amulet"] = {
27146,
},
["Summon Mor Grayhoof DND"] = {
27184,
},
["Summon Isalien DND"] = {
27190,
},
["Summon Jarien and Sothos DND"] = {
27191,
},
["Summon Kormok DND"] = {
27201,
},
["Summon Lord Valthalak DND"] = {
27202,
},
["Summon Various DND"] = {
27203,
},
["Increased Pet Damage +3%"] = {
27206,
468268,
},
["Increased Pet Armor +10%"] = {
27225,
},
["Summon Gurky"] = {
27241,
},
["Instill Lord Valthalak's Spirit DND"] = {
27360,
},
["Ectoplasmic Distiller"] = {
27433,
},
["Summon Thelrin DND"] = {
27517,
},
["Spell Damage Reduction"] = {
27518,
1214276,
},
["Mana Drain Trigger"] = {
27522,
1214258,
},
["Obsidian Armor"] = {
27539,
1215508,
},
["Silence Trigger"] = {
27561,
1214272,
},
["Summon Peddlefeet"] = {
27570,
},
["Cascade of Roses"] = {
27571,
},
["Heavy Obsidian Belt"] = {
27585,
1213746,
},
["Jagged Obsidian Shield"] = {
27586,
1214270,
},
["Thick Obsidian Breastplate"] = {
27587,
1215507,
},
["Light Obsidian Belt"] = {
27588,
1213748,
},
["Black Grasp of the Destroyer"] = {
27589,
1214257,
},
["Obsidian Mail Tunic"] = {
27590,
1214274,
},
["Extra-Dimensional Ghost Revealer"] = {
27616,
},
["Elixir of Resistance"] = {
27652,
},
["Elixir of Dodging"] = {
27653,
},
["Enchanted Mageweave Pouch"] = {
27658,
},
["Enchanted Runecloth Bag"] = {
27659,
},
["Big Bag of Enchantment"] = {
27660,
},
["Love Fool"] = {
27661,
},
["Throw Cupid's Dart"] = {
27662,
},
["Stormwind Gift of Friendship"] = {
27664,
},
["Ironforge Gift of Friendship"] = {
27665,
},
["Darnassus Gift of Friendship"] = {
27666,
},
["Create Alliance Gift Collection"] = {
27667,
},
["Create Horde Gift Collection"] = {
27668,
},
["Orgrimmar Gift of Friendship"] = {
27669,
},
["Thunder Bluff Gift of Friendship"] = {
27670,
},
["Undercity Gift of Friendship"] = {
27671,
},
["Chromatic Infusion"] = {
462636,
},
["Prayer of Shadow Protection"] = {
27683,
},
["Create Stormwind Sack of Homemade Bread"] = {
27700,
},
["Create Stormwind Bundle of Cards"] = {
27701,
},
["Create Stormwind Pledges of Loyalty"] = {
27702,
},
["Create Ironforge Parcel of Cards"] = {
27703,
},
["Create Ironforge Pledges of Loyalty"] = {
27704,
},
["Create Ironforge Case of Homebrew"] = {
27706,
},
["Create Darnassus Box of Woodcrafts"] = {
27708,
},
["Create Darnassus Stack of Cards"] = {
27709,
},
["Create Darnassus Pledges of Loyalty"] = {
27710,
},
["Create Orgrimmar Package of Cards"] = {
27711,
},
["Create Orgrimmar Box of Fresh Pies"] = {
27712,
},
["Create Orgrimmar Pledges of Loyalty"] = {
27713,
},
["Create Thunder Bluff Basket of Flowers"] = {
27714,
},
["Create Thunder Bluff Satchel of Cards"] = {
27715,
},
["Create Thunder Bluff Pledges of Loyalty"] = {
27716,
},
["Create Undercity Book of Romantic Poetry"] = {
27717,
},
["Create Undercity Sheaf of Cards"] = {
27718,
},
["Create Undercity Pledges of Loyalty"] = {
27719,
},
["Buttermilk Delight"] = {
27720,
},
["Very Berry Cream"] = {
27721,
},
["Sweet Surprise"] = {
27722,
},
["Dark Desire"] = {
27723,
},
["Cenarion Herb Bag"] = {
27724,
},
["Satchel of Cenarius"] = {
27725,
},
["Right Piece of Lord Valthalak's Amulet"] = {
27738,
},
["Top Piece of Lord Valthalak's Amulet"] = {
27739,
},
["Reduced Riptide Cost"] = {
27797,
},
["Titanic Leggings"] = {
27829,
},
["Persuader"] = {
27830,
},
["Sageblade"] = {
27832,
},
["Enchant 2H Weapon - Agility"] = {
27837,
},
["Faster Healing Touch Cast"] = {
27846,
},
["Cleanse Cost Reduced"] = {
27847,
},
["Seal Duration Increase"] = {
27848,
},
["Purify and Cleanse Cost Reduced"] = {
27850,
},
["Reduced Claw and Rake Cost"] = {
27851,
},
["Increased Regrowth Healing"] = {
27853,
},
["Increased Lesser Healing Wave"] = {
27855,
},
["Increased Shock Damage"] = {
27859,
},
["Dark Rune"] = {
27869,
},
["[PH] Get Token"] = {
27922,
},
["[PH] Buttress Activator"] = {
28086,
},
["Power of the Guardian"] = {
28142,
28143,
28144,
28145,
1219552,
1219553,
1219557,
1219558,
},
["Portal: Karazhan"] = {
28148,
},
["Attack Power - Feral (+420)"] = {
28154,
},
["Savage Guard"] = {
28161,
},
["Ice Guard"] = {
28163,
},
["Shadow Guard"] = {
28165,
},
["Ascendance"] = {
28200,
},
["Glacial Gloves"] = {
28205,
},
["Glacial Vest"] = {
28207,
},
["Glacial Cloak"] = {
28208,
},
["Glacial Wrists"] = {
28209,
},
["Gaea's Embrace"] = {
28210,
},
["Polar Tunic"] = {
28219,
},
["Polar Gloves"] = {
28220,
},
["Polar Bracers"] = {
28221,
},
["Icy Scale Breastplate"] = {
28222,
},
["Icy Scale Gauntlets"] = {
28223,
},
["Icy Scale Bracers"] = {
28224,
},
["Icebane Breastplate"] = {
28242,
},
["Icebane Gauntlets"] = {
28243,
},
["Icebane Bracers"] = {
28244,
},
["Polymorph: Cow"] = {
28270,
},
["Ashbringer"] = {
28282,
1230595,
},
["Forming Frame of Atiesh"] = {
28324,
},
["Steam Tonk Controller"] = {
28327,
45440,
},
["Dimensional Siphon"] = {
28347,
},
["Exorcise Atiesh"] = {
28354,
},
["Call of the Ashbringer"] = {
28414,
},
["Ironvine Breastplate"] = {
28461,
1213715,
},
["Ironvine Gloves"] = {
28462,
1213711,
},
["Ironvine Belt"] = {
28463,
1213709,
},
["Bramblewood Helm"] = {
28472,
1213738,
},
["Bramblewood Boots"] = {
28473,
1213736,
},
["Bramblewood Belt"] = {
28474,
1213734,
},
["Sylvan Vest"] = {
28480,
1213744,
},
["Sylvan Crown"] = {
28481,
1213742,
},
["Sylvan Shoulders"] = {
28482,
1213740,
},
["Summon Terky"] = {
28487,
},
["Summon Poley"] = {
28505,
},
["Multi-Shot Damage Increase"] = {
28539,
459593,
},
["Life Drain"] = {
423304,
},
["Attack Power - Feral (+305)"] = {
28717,
},
["Summon Speedy"] = {
28738,
},
["Summon Mr. Wiggles"] = {
28739,
},
["Summon Whiskers"] = {
28740,
},
["Quest - Prepare Field Duty Papers"] = {
28745,
},
["Mana Infusion"] = {
28760,
1219506,
},
["Glyph of Deflection"] = {
28773,
1219520,
},
["Slayer's Crest"] = {
28777,
1219519,
},
["Loatheb's Reflection"] = {
28778,
1219501,
},
["Essence of Sapphiron"] = {
28779,
1219515,
},
["The Eye of the Dead"] = {
28780,
1219513,
},
["Word of Thawing"] = {
28800,
},
["Toss Fuel on Bonfire"] = {
28806,
},
["Healing Touch Refund"] = {
28847,
},
["Increased Flash of Light Healing"] = {
28851,
},
["Libram of Divinity"] = {
28853,
},
["Reduced Maul and Swipe Cost"] = {
28855,
},
["Increased Water Shield Charges"] = {
28856,
},
["Increased Lightning Damage"] = {
28857,
},
["The Eye of Diminution"] = {
28862,
1219503,
},
["Consumption"] = {
1231330,
},
["Kiss of the Spider"] = {
28866,
1219500,
},
["Summon Spirit of Summer"] = {
28871,
},
["Consecrated Weapon"] = {
28891,
469647,
1224422,
},
["Blessed Wizard Oil"] = {
28898,
1224410,
},
["Transform to Dancer"] = {
29004,
},
["Bubbly Refreshment"] = {
29006,
},
["Fizzy Energy Drink"] = {
29029,
},
["Tasty Summer Treat"] = {
29041,
},
["Refreshing Red Apple"] = {
29055,
},
["Skeletal Steed"] = {
29059,
},
["Toast Smorc"] = {
29116,
},
["Electric Discharge"] = {
29150,
1220536,
},
["Stygian Grasp"] = {
29162,
1220521,
},
["Shimmer Stout"] = {
29236,
},
["Summon Cinder Elemental"] = {
29305,
},
["Test Sapper Charge"] = {
29324,
},
["Fire-toasted Bun"] = {
29332,
},
["Midsummer Sausage"] = {
29333,
},
["Toasted Smorc"] = {
29334,
},
["Elderberry Pie"] = {
29335,
},
["Power of the Scourge"] = {
29467,
1219510,
},
["Resilience of the Scourge"] = {
29475,
1219507,
},
["Fortitude of the Scourge"] = {
29480,
1219511,
},
["Might of the Scourge"] = {
29483,
1219512,
},
["The Burrower's Shell"] = {
29506,
1213375,
},
["Jom Gabbar"] = {
29602,
1213366,
},
["Flaming Cannonball"] = {
29639,
},
["Shadowbolt"] = {
29626,
},
["Quill Shot"] = {
29646,
},
["Flaming Shell"] = {
29647,
},
["Venom Shot"] = {
29653,
},
["Keeper's Sting"] = {
29655,
},
["Crystal Throat Lozenge"] = {
30018,
},
["Crystal Infused Bandage"] = {
30021,
},
["Recipe: Crystal Throat Lozenge"] = {
30048,
},
["Lesser Mark of the Dawn"] = {
30088,
},
["Mark of the Dawn"] = {
30089,
},
["Greater Mark of the Dawn"] = {
30090,
},
["Summon White Tiger Cub"] = {
30152,
},
["Summon Hippogryph Hatchling"] = {
30156,
},
["Purple Firework"] = {
30161,
},
["Permanent Lung Juice Cocktail"] = {
30164,
},
["Purple Ogre Costume"] = {
30167,
},
["Permanent Ground Scorpok Assay"] = {
30173,
},
["Riding Turtle"] = {
30174,
},
["Permanent Cerebral Cortex Compound"] = {
30175,
},
["Permanent Gizzard Gum"] = {
30177,
},
["Permanent R.O.I.D.S."] = {
30178,
},
["QAEnchant Weapon - Fiery Weapon"] = {
30183,
},
["QAEnchant Gloves +5 Fishing"] = {
30187,
},
["QAEnchant Gloves - Riding Skill"] = {
30190,
},
["QAEnchant 2H Weapom +25 Agility"] = {
30229,
},
["Heightened Senses"] = {
30297,
},
["Permanent Sheen of Zanza"] = {
30331,
},
["Permanent Spirit of Zanza"] = {
30336,
},
["Permanent Swiftness of Zanza"] = {
30338,
},
["Aspect of the Viper"] = {
415423,
},
["Shadowfiend"] = {
401977,
},
["Sinister Squashling"] = {
42609,
},
["Find Fish"] = {
43308,
},
["Green Winter Clothes"] = {
44950,
},
["Winter Boots"] = {
44953,
},
["Red Winter Clothes"] = {
44958,
},
["Learning"] = {
55884,
402265,
},
["Venomhide Ravasaur"] = {
64659,
},
["Summon Venomhide Hatchling"] = {
65183,
},
["Lunar Lantern"] = {
104047,
},
["Festival Lantern"] = {
104049,
},
["CS Care Package"] = {
308395,
},
["Restoring"] = {
349863,
},
["CHUG! CHUG! CHUG! CHUG!"] = {
363881,
},
["Static Electricity"] = {
1294477,
},
["Greater Mender's Potion"] = {
1251744,
1251946,
},
["Greater Deathstone"] = {
370289,
},
["Rune of Teleportation: Antechamber"] = {
370301,
},
["Orb of Corruption"] = {
370303,
},
["Rod of Necromancy"] = {
370308,
},
["Fungal Spore Cluster"] = {
370336,
},
["Rune of Teleportation: Frostwyrm's Lair"] = {
370343,
},
["Ritual Dagger"] = {
370347,
},
["Failsafe Phylactery"] = {
370391,
},
["Mask of Death"] = {
370423,
},
["Skeletal Artifact"] = {
370531,
},
["Rune of Fortune"] = {
370630,
},
["Summon Skeletal Steed"] = {
381599,
},
["Skeletal Hitching Post"] = {
370647,
},
["Thaddius' Lightning Bolts"] = {
370831,
},
["Gift of the Spider"] = {
370832,
},
["Summon Spider"] = {
1314364,
},
["Pockets of Treats"] = {
398117,
},
["Quick Draw"] = {
398197,
},
["Runecarving Test - Crippling Poison"] = {
398608,
},
["Engrave Chest - Deadly Brew"] = {
400080,
},
["Engrave Pants - Between the Eyes"] = {
400081,
},
["Engrave Chest - Just a Flesh Wound"] = {
400082,
},
["Engrave Boots - Rolling with the Punches"] = {
400093,
},
["Engrave Gloves - Mutilate"] = {
400094,
},
["Engrave Chest - Quick Draw"] = {
400095,
},
["Engrave Belt - Shuriken Toss"] = {
400096,
},
["Engrave Pants - Blade Dance"] = {
400099,
},
["Engrave Belt - Shadowstep"] = {
400101,
},
["Engrave Pants - Envenom"] = {
400102,
},
["Engrave Gloves - Shadowstrike"] = {
400105,
},
["Runecarving: Learn Cutty's Rune"] = {
401489,
},
["Dig Up Treasure"] = {
401617,
416304,
417433,
418599,
421424,
},
["Translate Spell Notes"] = {
401681,
402308,
402311,
402319,
418347,
420794,
421596,
424645,
426359,
},
["Engrave Cloak - Arcane Barrage"] = {
401722,
},
["Engrave Helm - Hot Streak"] = {
401749,
},
["Engrave Boots - Brain Freeze"] = {
401752,
},
["Engrave Helm - Advanced Warding"] = {
401754,
},
["Engrave Gloves - Arcane Blast"] = {
401757,
},
["Engrave Chest - Burnout"] = {
401759,
},
["Engrave Gloves - Ice Lance"] = {
401760,
},
["Engrave Bracers - Rewind Time"] = {
401761,
},
["Engrave Belt - Frostfire Bolt"] = {
401762,
},
["Engrave Belt - Missile Barrage"] = {
401763,
},
["Engrave Cloak - Overheat"] = {
401764,
},
["Engrave Chest - Fingers of Frost"] = {
401765,
},
["Engrave Chest - Regeneration"] = {
401767,
},
["Engrave Pants - Living Flame"] = {
401768,
},
["Combine Map Pieces"] = {
401847,
416288,
417434,
418600,
421425,
},
["Engrave Pants - Prayer of Mending"] = {
402848,
},
["Engrave Gloves - Shadow Word: Death"] = {
402849,
},
["Engrave Cloak - Soul Warding"] = {
402850,
},
["Engrave Pants - Homunculi"] = {
402852,
},
["Engrave Cloak - Binding Heal"] = {
402853,
},
["Engrave Pants - Shared Pain"] = {
402854,
},
["Engrave Boots - Pain Suppression"] = {
402855,
},
["Engrave Cloak - Vampiric Touch"] = {
402857,
},
["Engrave Gloves - Circle of Healing"] = {
402859,
},
["Engrave Gloves - Penance"] = {
402862,
},
["Engrave Helm - Eye of the Void"] = {
402864,
},
["Meathook"] = {
403228,
},
["Engrave Boots - Enraged Regeneration"] = {
403467,
},
["Engrave Gloves - Victory Rush"] = {
403470,
},
["Engrave Boots - Intervene"] = {
403472,
},
["Engrave Chest - Blood Frenzy"] = {
403474,
},
["Engrave Gloves - Devastate"] = {
403475,
},
["Engrave Pants - Furious Thunder"] = {
403476,
},
["Engrave Chest - Flagellation"] = {
403480,
},
["Engrave Helm - Endless Rage"] = {
403489,
},
["Fel Armor"] = {
403619,
},
["Engrave Gloves - Haunt"] = {
403919,
},
["Engrave Cloak - Soul Siphon"] = {
403920,
},
["Engrave Gloves - Chaos Bolt"] = {
403925,
},
["Engrave Chest - Master Channeler"] = {
403932,
},
["Engrave Gloves - Shadow Bolt Volley"] = {
403936,
},
["Engrave Chest - Lake of Fire"] = {
403937,
},
["Engrave Gloves - Metamorphosis"] = {
403938,
},
["Combine Rune Pieces"] = {
406651,
},
["Fathomblast"] = {
406746,
},
["Summon Soboz"] = {
407580,
417056,
417315,
418065,
},
["Avenging Wrath"] = {
407788,
},
["Seal of Martyrdom"] = {
407798,
},
["Blood Offering"] = {
408755,
},
["Learn Relic"] = {
408824,
421508,
},
["Libram of Discovery"] = {
408833,
},
["Engrave Belt - Focused Rage"] = {
409163,
},
["Heart of the Lion"] = {
409580,
},
["Learn Relic (Judgement)"] = {
409920,
},
["Libram of Judgement"] = {
409930,
},
["Cobra Slayer"] = {
410115,
},
["Engrave Gloves - Beacon of Light"] = {
409999,
},
["Engrave Gloves - Hand of Reckoning"] = {
410001,
},
["Engrave Gloves - Crusader Strike"] = {
410002,
},
["Engrave Pants - Aura Mastery"] = {
416037,
},
["Engrave Pants - Avenger's Shield"] = {
410008,
},
["Engrave Pants - Hand of Sacrifice"] = {
410010,
},
["Engrave Pants - Inspiration Exemplar"] = {
410011,
},
["Engrave Bracers - Hammer of the Righteous"] = {
410013,
},
["Engrave Chest - Divine Storm"] = {
410014,
},
["Engrave Cloak - Divine Light"] = {
410015,
},
["Engrave Chest - Wild Strikes"] = {
410021,
},
["Engrave Pants - Savage Roar"] = {
410023,
},
["Engrave Gloves - Mangle"] = {
410025,
},
["Engrave Boots - Survival Instincts"] = {
410027,
},
["Engrave Gloves - Wild Growth"] = {
410028,
},
["Engrave Belt - Eclipse"] = {
410029,
},
["Engrave Pants - Lifebloom"] = {
410033,
},
["Engrave Belt - Nourish"] = {
410059,
},
["Engrave Boots - Dreamstate"] = {
410060,
},
["Engrave Chest - Fury of Stormrage"] = {
410061,
},
["Engrave Belt - Fire Nova"] = {
410093,
},
["Engrave Chest - Overload"] = {
410094,
},
["Engrave Gloves - Lava Burst"] = {
410095,
},
["Engrave Chest - Dual Wield Specialization"] = {
410096,
},
["Engrave Gloves - Water Shield"] = {
410097,
},
["Engrave Chest - Shield Mastery"] = {
410098,
},
["Engrave Pants - Ancestral Guidance"] = {
410099,
},
["Engrave Belt - Maelstrom Weapon"] = {
410100,
},
["Engrave Pants - Earth Shield"] = {
410101,
},
["Engrave Boots - Spirit of the Alpha"] = {
410103,
},
["Engrave Bracers - Riptide"] = {
410105,
},
["Engrave Pants - Way of Earth"] = {
410107,
},
["Engrave Belt - Steady Shot"] = {
410109,
},
["Engrave Chest - Beast Mastery"] = {
410110,
},
["Engrave Pants - Kill Shot"] = {
410111,
},
["Engrave Chest - Master Marksman"] = {
410113,
},
["Engrave Belt - Expose Weakness"] = {
410114,
},
["Engrave Boots - Dual Wield Specialization"] = {
410116,
},
["Engrave Boots - Trap Launcher"] = {
410118,
},
["Engrave Gloves - Chimera Shot"] = {
410121,
},
["Engrave Chest - Lone Wolf"] = {
410122,
},
["Engrave Gloves - Explosive Shot"] = {
410123,
},
["Learn Rune From Memory"] = {
410958,
},
["Learn Rune From Prophecy"] = {
410971,
},
["Place Bait"] = {
411186,
416772,
418489,
421295,
422488,
428604,
},
["Prairie Dog Musk"] = {
411622,
},
["Cunning Disguise?"] = {
412179,
},
["Create Salve"] = {
412428,
},
["Fish Fillet"] = {
412718,
},
["Bulwark Icon"] = {
413338,
},
["Dyadic Icon"] = {
413429,
},
["Lithic Icon"] = {
413432,
},
["Combine Prairie Flowers"] = {
413651,
},
["Kajaric Icon"] = {
413839,
},
["Place Prairie Crown"] = {
414724,
},
["Learn Idol (Ursine Rage)"] = {
414825,
},
["Idol of Ursine Rage"] = {
414826,
},
["Plant Bulb"] = {
414953,
},
["Clastic Icon"] = {
415012,
},
["Galvanic Icon"] = {
415015,
},
["Exorcist"] = {
415076,
},
["Engrave Cloak - Crimson Tempest"] = {
415918,
},
["Engrave Cloak - Blunderbuss"] = {
415922,
},
["Engrave Boots - Waylay"] = {
415926,
},
["Engrave Boots - Spell Power"] = {
415934,
},
["Engrave Gloves - Living Bomb"] = {
415936,
},
["Engrave Pants - Mass Regeneration"] = {
415939,
},
["Engrave Chest - Enlightenment"] = {
415942,
},
["Engrave Belt - Spellfrost Bolt"] = {
415948,
},
["Engrave Helm - Pain and Suffering"] = {
415991,
},
["Engrave Chest - Serendipity"] = {
415995,
},
["Engrave Gloves - Mind Sear"] = {
415996,
},
["Engrave Chest - Strength of Soul"] = {
415997,
},
["Engrave Boots - Gladiator Stance"] = {
416002,
},
["Engrave Gloves - Single-Minded Fury"] = {
416003,
},
["Engrave Belt - Blood Surge"] = {
416004,
},
["Engrave Belt - Precise Timing"] = {
416005,
},
["Engrave Pants - Everlasting Affliction"] = {
416008,
},
["Engrave Chest - Demonic Tactics"] = {
416009,
},
["Engrave Boots - Demonic Knowledge"] = {
416014,
},
["Engrave Bracers - Incinerate"] = {
416015,
},
["Engrave Boots - Dance of the Wicked"] = {
416017,
},
["Engrave Boots - Sacred Shield"] = {
416028,
},
["Engrave Boots - The Art of War"] = {
416031,
},
["Engrave Boots - Guarded by the Light"] = {
416035,
},
["Engrave Chest - Survival of the Fittest"] = {
416042,
},
["Engrave Gloves - Sunfire"] = {
416044,
},
["Engrave Gloves - Skull Bash"] = {
416046,
},
["Engrave Pants - Lacerate"] = {
416049,
},
["Engrave Chest - Living Seed"] = {
416050,
},
["Engrave Bracers - Elune's Fires"] = {
416051,
},
["Engrave Belt - Power Surge"] = {
416054,
},
["Engrave Helm - Mental Dexterity"] = {
416055,
},
["Engrave Chest - Healing Rain"] = {
416057,
},
["Engrave Cloak - Coherence"] = {
416062,
},
["Engrave Helm - Burn"] = {
416066,
},
["Engrave Helm - Catlike Reflexes"] = {
416083,
},
["Engrave Helm - Lock and Load"] = {
416085,
},
["Engrave Belt - Melee Specialist"] = {
416086,
},
["Engrave Boots - Wyvern Strike"] = {
416089,
},
["Engrave Helm - Rapid Killing"] = {
416090,
},
["Engrave Pants - Sniper Training"] = {
416091,
},
["Engrave Bracers - Raptor Fury"] = {
416093,
},
["Adder Pheromone"] = {
416861,
},
["Enhanced Restoration"] = {
417123,
},
["Near Death Experience"] = {
424472,
},
["Videre Elixir"] = {
417627,
},
["Forge Documents"] = {
417743,
},
["Rabbit Musk"] = {
418236,
},
["Primal Bloodthirst"] = {
418509,
},
["Debuff Fire Resist -15"] = {
418738,
},
["Lunar Idol"] = {
419288,
},
["A Place Very Homelike"] = {
419417,
},
["Ferocious  Idol"] = {
420493,
},
["Place Egg"] = {
420664,
},
["Place Warbanner"] = {
420666,
},
["Horde Warbanner"] = {
420667,
},
["Feed Soul"] = {
420709,
},
["Dreamform"] = {
1234770,
},
["Tempest Icon"] = {
420799,
},
["Mirage"] = {
1231806,
},
["Helping Hand"] = {
420877,
420878,
},
["Ignite Powder Keg"] = {
420899,
},
["Fishing Harpoon"] = {
420964,
},
["Wishing Well - Give Rune"] = {
421197,
},
["Hellish Indigestion"] = {
421262,
},
["Deer Musk"] = {
421311,
},
["Battle Totem"] = {
421406,
},
["Combine Glade Flowers"] = {
421436,
},
["Skull-Shaped Geode"] = {
421479,
},
["Libram of Blessings"] = {
421510,
},
["Libram of Justice"] = {
421535,
},
["Feed Chum"] = {
421599,
},
["Feed Treat"] = {
422171,
},
["Plant Pumpkin Seeds"] = {
422387,
},
["Gnarled Harpoon"] = {
422397,
},
["Create Prototype Engine"] = {
422477,
},
["Install Engine"] = {
422478,
},
["Gillsbane"] = {
422746,
},
["Ancient Corrosive Poison"] = {
422996,
},
["Attack Power - Feral (+59)"] = {
423002,
},
["Crashing Thunder"] = {
423003,
},
["Gusting Wind"] = {
423004,
},
["Unbalanced Idol Moon"] = {
423186,
},
["Balance"] = {
423187,
},
["Swimming Speed Minor"] = {
423298,
},
["Beast Slayer Equip Bonus"] = {
423299,
},
["M'grrgl's Protection"] = {
423300,
},
["Fetish of Mischief"] = {
423474,
},
["Wyvern Taming Wand"] = {
423478,
},
["Minor Stealth Detection"] = {
423481,
},
["Imbue Wand"] = {
423549,
1234598,
},
["Unbalanced Idol Wild"] = {
424336,
},
["Unbalanced Idol Dream"] = {
424339,
},
["Shredder Autosalvage Unit"] = {
424641,
},
["Engrave Pants - Starsurge"] = {
424718,
},
["Engrave Belt - Berserk"] = {
424760,
},
["Engrave Boots - King of the Jungle"] = {
424765,
},
["Salvage"] = {
424788,
},
["Engrave Gloves - Saber Slash"] = {
424984,
},
["Engrave Gloves - Cutthroat"] = {
424988,
},
["Engrave Gloves - Main Gauche"] = {
424990,
},
["Engrave Chest - Slaughter from the Shadows"] = {
424992,
},
["Breach Gate"] = {
425067,
},
["Combine Half-Keys"] = {
425094,
},
["Engrave Belt - Poisoned Knife"] = {
425102,
},
["Engrave Boots - Master of Subtlety"] = {
425103,
},
["Engrave Pants - Icy Veins"] = {
425170,
},
["Engrave Pants - Arcane Surge"] = {
425171,
},
["Engrave Boots - Chronostatic Preservation"] = {
425189,
},
["Engrave Bracers - Power Word: Barrier"] = {
425213,
},
["Engrave Chest - Twisted Faith"] = {
425215,
},
["Engrave Boots - Void Plague"] = {
425216,
},
["Summon Decayed Elemental"] = {
425285,
},
["Engrave Belt - Empowered Renew"] = {
425309,
},
["Engrave Belt - Renewed Hope"] = {
425310,
},
["Engrave Boots - Spirit of the Redeemer"] = {
425312,
},
["Engrave Boots - Dispersion"] = {
425314,
},
["Rage of the Farseer"] = {
425336,
},
["Engrave Pants - Greater Ghost Wolf"] = {
425343,
},
["Engrave Gloves - Molten Blast"] = {
425344,
},
["Engrave Gloves - Quick Strike"] = {
425443,
},
["Engrave Chest - Raging Blow"] = {
425444,
},
["Engrave Chest - Warbringer"] = {
425445,
},
["Engrave Pants - Consumed by Rage"] = {
425446,
},
["Engrave Pants - Frenzied Assault"] = {
425447,
},
["Dream Eater"] = {
451439,
},
["Engrave Pants - Demonic Pact"] = {
425476,
},
["Engrave Pants - Demonic Grace"] = {
425477,
},
["Toss Bait"] = {
425497,
},
["Horn of Lordaeron"] = {
425600,
},
["Engrave Chest - Hallowed Ground"] = {
425618,
},
["Engrave Chest - Aegis"] = {
425619,
},
["Engrave Pants - Rebuke"] = {
425621,
},
["Engrave Gloves - Carve"] = {
425758,
},
["Engrave Chest - Cobra Strikes"] = {
425759,
},
["Engrave Pants - Serpent Spread"] = {
425760,
},
["Engrave Pants - Flanking Strike"] = {
425762,
},
["Arena Fatigue"] = {
425798,
},
["Engrave Boots - Decoy Totem"] = {
425882,
},
["Engrave Boots - Ancestral Awakening"] = {
425883,
},
["Rot Bane"] = {
425887,
},
["Marshroom"] = {
426019,
},
["Idol of the Wild"] = {
426072,
},
["Engrave Belt - Malleable Protection"] = {
426175,
},
["Engrave Belt - Sheath of Light"] = {
426178,
},
["Engrave Belt - Infusion of Light"] = {
426180,
},
["Sulfurous Icon"] = {
426257,
},
["Engrave Belt - Invocation"] = {
426443,
},
["Engrave Belt - Grimoire of Synergy"] = {
426445,
},
["Engrave Belt - Shadow and Flame"] = {
426452,
},
["Engrave Boots - Shadowflame"] = {
426467,
},
["Engrave Helm - Vengeance"] = {
426470,
},
["Engrave Boots - Rallying Cry"] = {
426491,
},
["Speak with the Dead?"] = {
426606,
},
["Elixir of Coalesced Regret"] = {
426607,
},
["Elixir of Insight"] = {
426612,
},
["Offering of Blood"] = {
426639,
},
["Bloodletting"] = {
426754,
},
["Replace Supplies"] = {
427020,
428837,
428838,
428840,
428842,
428843,
428844,
428845,
428846,
428847,
428848,
428849,
428850,
428851,
428853,
428855,
428856,
428857,
428858,
430374,
430375,
430376,
430378,
430380,
430383,
430385,
430387,
430388,
430389,
430393,
430394,
430395,
430396,
430399,
430401,
430402,
430403,
430404,
430405,
430771,
430773,
430776,
435912,
435913,
435914,
435915,
435916,
435917,
435918,
435919,
435920,
435922,
435923,
435924,
435925,
435926,
435927,
435928,
435929,
435930,
435931,
435934,
435935,
435936,
435938,
435940,
435941,
435942,
435943,
435944,
435945,
435946,
435947,
435948,
446132,
446133,
446134,
446135,
446140,
446141,
446142,
446147,
446153,
446156,
446158,
446159,
446162,
446163,
446164,
446165,
446166,
446167,
446168,
446171,
446172,
446173,
446174,
446176,
446177,
},
["Mantle of the Second War"] = {
427061,
},
["Engrave Helm - Taste for Blood"] = {
427076,
},
["Engrave Helm - Vigilance"] = {
427078,
},
["Engrave Helm - Shield Mastery"] = {
427080,
},
["Engrave Bracers - Rampage"] = {
427081,
},
["Engrave Bracers - Sword and Board"] = {
427082,
},
["Engrave Bracers - Wrecking Crew"] = {
427084,
},
["Void Backlash"] = {
427144,
},
["Scarlet Initiate's Uniform"] = {
427592,
},
["Phoenix Bindings"] = {
428424,
},
["Planar Shift"] = {
428489,
},
["Trap Critter"] = {
428567,
},
["Engrave Bracers - Light's Grace"] = {
429242,
},
["Engrave Helm - Improved Sanctuary"] = {
429247,
},
["Engrave Helm - Wrath"] = {
429249,
},
["Engrave Helm - Fanaticism"] = {
429251,
},
["Engrave Bracers - Purifying Power"] = {
429255,
},
["Engrave Bracers - Improved Hammer of Wrath"] = {
429261,
},
["Engrave Helm - Deep Freeze"] = {
429304,
},
["Engrave Helm - Temporal Anomaly"] = {
429306,
},
["Engrave Bracers - Molten Armor"] = {
429308,
},
["Engrave Bracers - Displacement"] = {
429309,
},
["Engrave Bracers - Balefire Bolt"] = {
429311,
},
["Shifting Scale Talisman"] = {
429339,
},
["Destroy The Box"] = {
429347,
},
["Bough of Shadows"] = {
431268,
},
["Libram of Banishment"] = {
429578,
},
["Demolition Explosives"] = {
429732,
},
["Summon Sentinel Nightsaber"] = {
429856,
},
["Summon Outrider Wolf"] = {
429857,
},
["Void Madness"] = {
429867,
429868,
},
["Unroll Bag"] = {
429961,
},
["Dark Insight"] = {
429972,
},
["Primal Insight"] = {
430021,
},
["Decipher Scroll"] = {
437707,
467763,
467782,
468225,
},
["Reintegration"] = {
430318,
},
["Ashenvale Rallying Cry"] = {
430352,
},
["Sharpen Weapon - Hit"] = {
430392,
},
["Blackfathom Sharpening Stone"] = {
430397,
},
["Increased Mana Regen and Spell Hit"] = {
430585,
},
["Blackfathom Mana Oil"] = {
430409,
},
["Battle Hardened"] = {
430432,
},
["Arcane Recovery"] = {
430948,
},
["Arcane Accuracy"] = {
430949,
},
["Arcane Protection - Fire"] = {
430950,
},
["Arcane Protection - Frost"] = {
430951,
},
["Soul Vessel"] = {
431362,
},
["Engrave Helm - Gore"] = {
431447,
},
["Engrave Helm - Improved Barkskin"] = {
431449,
},
["Engrave Helm - Gale Winds"] = {
431451,
},
["Engrave Bracers - Improved Frenzied Regeneration"] = {
431461,
},
["Engrave Bracers - Efflorescence"] = {
431468,
},
["Engrave Bracers - Focus Fire"] = {
431601,
},
["Engrave Bracers - T.N.T."] = {
431611,
},
["Engrave Helm - Divine Aegis"] = {
431650,
},
["Engrave Belt - Mind Spike"] = {
431663,
},
["Engrave Bracers - Surge of Light"] = {
431669,
},
["Engrave Bracers - Despair"] = {
431673,
},
["Engrave Bracers - Void Zone"] = {
431705,
},
["Engrave Helm - Pandemic"] = {
431743,
},
["Engrave Helm - Backdraft"] = {
431745,
},
["Engrave Bracers - Unstable Affliction"] = {
431747,
},
["Engrave Bracers - Summon Felguard"] = {
431756,
},
["Engrave Bracers - Immolation Aura"] = {
431758,
},
["Automatic Crowd Pummeler"] = {
432139,
},
["Wolfshead Trophy"] = {
432190,
},
["Engrave Helm - Tidal Waves"] = {
432234,
},
["Engrave Bracers - Rolling Thunder"] = {
432236,
},
["Engrave Bracers - Static Shock"] = {
432238,
},
["Engrave Bracers - Overcharged"] = {
432241,
},
["Engrave Helm - Focused Attacks"] = {
432291,
},
["Engrave Helm - Combat Potency"] = {
432293,
},
["Engrave Helm - Honor Among Thieves"] = {
432295,
},
["Engrave Bracers - Cut to the Chase"] = {
432297,
},
["Engrave Bracers - Carnage"] = {
432299,
},
["Engrave Bracers - Unfair Advantage"] = {
432301,
},
["Squall-breakers Potion"] = {
433427,
},
["Give Water"] = {
433551,
},
["Neverending Soul Vessel"] = {
433813,
},
["Blood Sacrifice"] = {
1294644,
},
["Blood Alchemy"] = {
433883,
433884,
446672,
446674,
463556,
1216026,
1216027,
},
["Plant Lightning Rod"] = {
434350,
},
["Spicy!"] = {
434488,
},
["Create Rosary"] = {
434503,
},
["Liminal Passage"] = {
434752,
},
["Mixture"] = {
434814,
},
["Cleanse Corruption"] = {
434827,
},
["Electrocutioner's Shock"] = {
434839,
},
["Mekkatorque's Arcano-Shredder"] = {
434841,
},
["Minor Evocation"] = {
434851,
},
["Collect Specimen"] = {
434957,
},
["Soul of the Void"] = {
434994,
},
["[DNT] Desiccated Seed Pod"] = {
434996,
},
["Brimstone Carving"] = {
435086,
},
["Idol of the Heckler"] = {
435097,
},
["Learn Rune"] = {
435120,
466668,
},
["Miniaturized Combustion Chamber"] = {
435167,
},
["Water of Elune'ara"] = {
435180,
},
["Combine Partial Spell Notes"] = {
435185,
},
["Offering to the Wind Spirit"] = {
435218,
},
["Cougar Cage Key"] = {
435317,
},
["Hardened to the Core"] = {
435359,
},
["DNT SF Phase"] = {
435445,
},
["Enchant Weapon - Dismantle"] = {
435481,
},
["Attack Power - Feral (+69)"] = {
435531,
},
["Increased Fist Weapons"] = {
439651,
},
["Comprehension"] = {
435563,
},
["Gneuro-Linked Arcano-Filament Monocle"] = {
435610,
},
["[DNT] Tarnished Prayer Bead I"] = {
435818,
},
["Faintly Glowing Leather"] = {
435819,
},
["Hyperconductive Arcano-Filament"] = {
435827,
},
["[DNT] Tarnished Prayer Bead II"] = {
435833,
},
["Invoker's Cord"] = {
435841,
},
["[DNT] Tarnished Prayer Bead III"] = {
435844,
},
["Invoker's Mantle"] = {
435848,
},
["Jani's Blessing"] = {
435869,
},
["Gniodine Dispel"] = {
435895,
},
["Gyromatic Experiment 420b"] = {
435900,
},
["Enchant Chest - Retricutioner"] = {
435903,
},
["Glowing Gneuro-Linked Cowl"] = {
435904,
},
["Reflective Truesilver Braincage"] = {
435906,
},
["Tempered Interference-Negating Helmet"] = {
435908,
},
["Low-Background Truesilver Plates"] = {
435910,
},
["Glowing Hyperconductive Scale Coif"] = {
435949,
},
["Gneuro-Conductive Channeler's Hood"] = {
435951,
},
["Rad-Resistant Scale Hood"] = {
435953,
},
["Polished Truesilver Gears"] = {
435956,
},
["Whirling Truesilver Gearwall"] = {
435958,
},
["Hyperconductive Goldwap"] = {
435960,
},
["Libram of Deliverance"] = {
435962,
},
["High-Yield Radiation Bomb"] = {
435963,
435964,
},
["Ez-Thro Radiation Bomb"] = {
435966,
435968,
},
["Insulating Gniodine"] = {
435969,
},
["Mildly Irradiated Rejuvenation Potion"] = {
435971,
},
["Mildly Irradiated"] = {
435973,
},
["Enhanced Blessings"] = {
435984,
},
["Trogg Transfigurator 3000"] = {
435986,
},
["Dormant Rune"] = {
435994,
},
["World Shrinker"] = {
436041,
},
["Domesticated Attack Chicken"] = {
436069,
439731,
},
["Tiny Strongbox"] = {
436104,
},
["Strike Gong"] = {
436278,
},
["Improved Holy Shock"] = {
436284,
1214297,
},
["Flame Shock Cost Reduced"] = {
436286,
},
["Mottled Blood Raptor"] = {
436288,
463007,
},
["Rusted Cage Key"] = {
436295,
},
["Aragriar's Wild Ride"] = {
436326,
},
["Bengal Tiger"] = {
436327,
},
["Exsanguination"] = {
436332,
},
["Bloodbonded Grove Talisman"] = {
436342,
},
["Blood Nova"] = {
436347,
},
["Engrave Chest - Two-Handed Mastery"] = {
436368,
},
["Sanguine Sanctuary"] = {
436373,
},
["Infernal Pact Essence"] = {
436375,
},
["Tigerblood Talisman"] = {
436379,
},
["Bloodstorm Jewel"] = {
436381,
},
["Bloodlight Offering"] = {
436383,
},
["Blessing of the Blood Loa"] = {
436387,
},
["Bloodstorm"] = {
436414,
},
["Trail Snack"] = {
436432,
},
["Bloodlash"] = {
436469,
},
["Blood Spattered Tempest"] = {
436477,
},
["Infernal Impact"] = {
436478,
},
["Attack Power - Feral (+80)"] = {
436480,
},
["Bloodbark Cleave"] = {
436482,
},
["Infusing Voidcore"] = {
436545,
},
["DNT Void Phase"] = {
436563,
},
["Engrave Cloak - Fan of Knives"] = {
436609,
},
["Increased Pet Crit +1%"] = {
436690,
},
["Expanded Intellect"] = {
436949,
},
["Increased Fortitude"] = {
436951,
},
["Use Echo"] = {
436952,
437053,
437054,
437055,
458454,
461764,
461765,
461767,
461769,
461770,
461771,
461772,
},
["Deeper Wilds"] = {
436956,
},
["Totemic Call"] = {
437009,
},
["Soul Harvest"] = {
437032,
},
["Seal Cost Reduced"] = {
437059,
},
["Portal of Summoning"] = {
437169,
},
["Charged Inspiration"] = {
437327,
},
["Radical Rad Resistance"] = {
437340,
},
["Gneuro-Logical Shock"] = {
437349,
},
["Gneuromantic Meditation"] = {
437357,
},
["Hyperconductive Shock"] = {
437362,
},
["Razor-Sharp Gears"] = {
437367,
},
["Coin Flip"] = {
437368,
},
["Intense Concentration"] = {
437377,
},
["Reinforced Willpower"] = {
437382,
},
["Redirect"] = {
438040,
},
["Bloody Commendation"] = {
438105,
},
["PvP Trinket"] = {
438273,
474386,
},
["Ariden's Sigil"] = {
438295,
},
["Reveal Dark Rider"] = {
438305,
},
["Incendiary Bomb"] = {
1237147,
},
["Sigil of Innovation"] = {
439155,
439156,
},
["Sebacious Poison"] = {
439462,
439500,
},
["Numbing Poison"] = {
439464,
439505,
},
["Atrophic Poison"] = {
439465,
439503,
},
["Engrave Cloak - Improved Swipe"] = {
439765,
},
["Engrave Cloak - Tree of Life"] = {
439767,
},
["Engrave Cloak - Starfall"] = {
439770,
},
["Hyperconductive Goldwrap"] = {
439870,
},
["Lesser Arcane Elixir"] = {
439959,
439960,
1250791,
1250971,
},
["Cryoblast"] = {
440212,
},
["Imbue Blade"] = {
1302286,
1302293,
1302294,
},
["Engrave Cloak - Fresh Meat"] = {
440492,
},
["Engrave Cloak - Sudden Death"] = {
440494,
},
["Engrave Cloak - Resourcefulness"] = {
440557,
},
["Engrave Cloak - Improved Volley"] = {
440560,
},
["Engrave Cloak - Hit and Run"] = {
440563,
},
["Engrave Cloak - Feral Spirit"] = {
440630,
},
["Attack Power - Feral (+36)"] = {
440632,
},
["Engrave Cloak - Storm, Earth, and Fire"] = {
440634,
},
["Engrave Cloak - Shield of Righteousness"] = {
440788,
},
["Engrave Cloak - Shock and Awe"] = {
440790,
},
["Engrave Cloak - Righteous Vengeance"] = {
440792,
},
["Throw Concoction"] = {
440827,
},
["Combine Offerings"] = {
440829,
},
["Imbue Emblem"] = {
440830,
},
["Ward of the Dead"] = {
440841,
},
["Engrave Cloak - Frozen Orb"] = {
440858,
},
["Engrave Boots - Decimation"] = {
440922,
},
["Engrave Cloak - Mark of Chaos"] = {
440924,
},
["Engrave Cloak - Infernal Armor"] = {
440926,
},
["DNT SF Proc"] = {
441540,
},
["Infernal Lasso"] = {
443265,
447590,
},
["Seed of Renewal"] = {
443278,
},
["Blademaster's Fury"] = {
443358,
},
["Filcher's Cowl"] = {
443632,
},
["Shield of the Elements"] = {
444509,
},
["Deputize: Duskwood Mission I"] = {
444519,
},
["Deputize: Duskwood Mission II"] = {
444524,
},
["Deputize: Duskwood Mission III"] = {
444527,
},
["Deputize: Duskwood Mission IV"] = {
444528,
},
["Deputize: Duskwood Mission V"] = {
444530,
},
["Deputize: Duskwood Mission VI"] = {
444531,
},
["Deputize: Duskwood Mission VII"] = {
444532,
},
["Deputize: Duskwood Mission VIII"] = {
444533,
},
["Deputize: Duskwood Mission IX"] = {
444534,
},
["Deputize: Duskwood Mission X"] = {
444535,
},
["Deputize: Duskwood Mission XI"] = {
444537,
},
["Deputize: Duskwood Mission XII"] = {
444539,
},
["Deputize: Duskwood Mission XIII"] = {
444540,
},
["Deputize: Duskwood Mission XIV"] = {
444541,
},
["Deputize: Duskwood Mission XV"] = {
444542,
},
["Deputize: Duskwood Mission XVI"] = {
444543,
},
["Deputize: Duskwood Mission XVII"] = {
444544,
},
["Deputize: Duskwood Mission XVIII"] = {
444545,
},
["Deputize: Ashenvale Mission I"] = {
444550,
},
["Deputize: Ashenvale Mission II"] = {
444551,
},
["Deputize: Ashenvale Mission III"] = {
444552,
},
["Deputize: Ashenvale Mission IV"] = {
444553,
},
["Deputize: Ashenvale Mission V"] = {
444554,
},
["Deputize: Ashenvale Mission VI"] = {
444555,
},
["Deputize: Ashenvale Mission VII"] = {
444556,
},
["Deputize: Ashenvale Mission VIII"] = {
444557,
},
["Deputize: Ashenvale Mission IX"] = {
444558,
},
["Deputize: Ashenvale Mission X"] = {
444559,
},
["Deputize: Ashenvale Mission XI"] = {
444561,
},
["Deputize: Ashenvale Mission XII"] = {
444563,
},
["Deputize: Ashenvale Mission XIII"] = {
444565,
},
["Deputize: Ashenvale Mission XIV"] = {
444566,
},
["Deputize: Ashenvale Mission XV"] = {
444567,
},
["Deputize: Ashenvale Mission XVI"] = {
444568,
},
["Deputize: Ashenvale Mission XVII"] = {
444569,
},
["Deputize: Ashenvale Mission XVIII"] = {
444570,
},
["Deputize: Hinterlands Mission I"] = {
444571,
},
["Deputize: Hinterlands Mission II"] = {
444573,
},
["Deputize: Hinterlands Mission III"] = {
444574,
},
["Deputize: Hinterlands Mission IV"] = {
444575,
},
["Deputize: Hinterlands Mission V"] = {
444576,
},
["Deputize: Hinterlands Mission VI"] = {
444577,
},
["Deputize: Hinterlands Mission VII"] = {
444578,
},
["Deputize: Hinterlands Mission VIII"] = {
444579,
},
["Deputize: Hinterlands Mission IX"] = {
444580,
},
["Deputize: Hinterlands Mission X"] = {
444581,
},
["Deputize: Hinterlands Mission XI"] = {
444582,
},
["Deputize: Hinterlands Mission XII"] = {
444583,
},
["Deputize: Hinterlands Mission XIII"] = {
444584,
},
["Deputize: Hinterlands Mission XIV"] = {
444585,
},
["Deputize: Hinterlands Mission XV"] = {
444586,
},
["Deputize: Hinterlands Mission XVI"] = {
444587,
},
["Deputize: Hinterlands Mission XVII"] = {
444588,
},
["Deputize: Hinterlands Mission XVIII"] = {
444589,
},
["Deputize: Feralas Mission I"] = {
444590,
},
["Deputize: Feralas Mission II"] = {
444591,
},
["Deputize: Feralas Mission III"] = {
444592,
},
["Deputize: Feralas Mission IV"] = {
444593,
},
["Deputize: Feralas Mission V"] = {
444594,
},
["Deputize: Feralas Mission VI"] = {
444595,
},
["Deputize: Feralas Mission VII"] = {
444596,
},
["Deputize: Feralas Mission VIII"] = {
444597,
},
["Deputize: Feralas Mission IX"] = {
444598,
},
["Deputize: Feralas Mission X"] = {
444599,
},
["Deputize: Feralas Mission XI"] = {
444600,
},
["Deputize: Feralas Mission XII"] = {
444601,
},
["Deputize: Feralas Mission XIII"] = {
444602,
},
["Deputize: Feralas Mission XIV"] = {
444603,
},
["Deputize: Feralas Mission XV"] = {
444604,
},
["Deputize: Feralas Mission XVI"] = {
444605,
},
["Deputize: Feralas Mission XVII"] = {
444606,
},
["Deputize: Feralas Mission XVIII"] = {
444607,
},
["Parasomnia"] = {
446707,
},
["Murky Sapta Sight"] = {
445181,
446580,
446581,
446582,
},
["Explorer Imp"] = {
445459,
},
["Combine Fragment of Air"] = {
445748,
},
["Close Fel Portal"] = {
448381,
},
["Geode Hammer"] = {
446089,
},
["Gneurostatic Protection"] = {
446092,
},
["Idol of the Raging Shambler"] = {
446095,
},
["Nightmare Resonance Crystal"] = {
446097,
},
["Unorthodox Hex Stick"] = {
446098,
},
["Inanimate"] = {
446100,
},
["Atal'ai Blood Ceremony"] = {
446101,
},
["Atal'alarion's Enchanted Boulder"] = {
446104,
},
["Summon Skeletal Wind Serpent"] = {
446105,
},
["Gun Axe Shot"] = {
446106,
},
["Green Snugglefin Murloc Romper"] = {
446137,
},
["Improved Rip"] = {
446212,
},
["Improved Holy Shield"] = {
446213,
},
["Totem of Tormented Ancestry"] = {
446220,
},
["Nightmarish Power"] = {
446228,
},
["Sigil of Living Dreams"] = {
446240,
},
["Atal'ai Mojo of Forbidden Magic"] = {
446256,
},
["Relentless Strength"] = {
446289,
},
["Unrestrained Power"] = {
446297,
},
["Fragile Armor"] = {
446310,
},
["Emerald Shroud"] = {
446322,
},
["Atal'ai Mojo of War"] = {
446336,
},
["Rebuild Iodax"] = {
446363,
},
["Attuned to the Void"] = {
446382,
},
["Dunes Deck"] = {
446384,
},
["Nightmares Deck"] = {
446385,
},
["Plagues Deck"] = {
446386,
},
["Wilds Deck"] = {
446387,
},
["Sandstorm"] = {
446389,
451415,
},
["Atal'ai Mojo of Life"] = {
446396,
},
["Rainbow Generator"] = {
446397,
},
["Perceive"] = {
446398,
},
["Atal'ai Signet of Might"] = {
446451,
},
["Channel Leycrysts"] = {
446454,
},
["Atal'ai Signet of Mojo"] = {
446459,
},
["Atal'ai Signet of Serenity"] = {
446472,
},
["EZ-Splode Blasting Charge"] = {
446504,
},
["Make Offering"] = {
446509,
},
["Echoes of Madness"] = {
446518,
},
["Echoes of Insanity"] = {
446545,
},
["Echoes of the Depraved"] = {
446570,
},
["Echoes of Dread"] = {
446579,
},
["Echoes of Fear"] = {
446592,
},
["Echoes of of the Damned"] = {
446620,
},
["Weapon Cleaning Cloth"] = {
446637,
},
["Share Dream"] = {
446665,
},
["Nightmare Siphon"] = {
446675,
},
["Anguish of the Dream"] = {
446689,
},
["Agamaggan's Roar"] = {
446704,
},
["Roar of the Dream"] = {
446705,
},
["Attack Power - Feral (+73)"] = {
446708,
},
["Roar of the Guardian"] = {
446709,
},
["Roar of the Grove"] = {
446710,
},
["Jungle Durian"] = {
446715,
},
["Egg Thief"] = {
446716,
},
["Gurubashi Pit Figher's Bow"] = {
446723,
},
["Bloodthirst Bow Health Drain Trigger"] = {
446724,
},
["Troll Speed"] = {
446729,
},
["Totem of Fiery Precision"] = {
446730,
},
["Headhunter's Barbed Spear"] = {
446731,
},
["Combine Fragment of Fire"] = {
446802,
},
["Combine Fragment of Earth"] = {
446803,
},
["Combine Fragment of Water"] = {
446804,
},
["Sunken Hex"] = {
446806,
},
["Summon Agamaggan"] = {
446891,
},
["Summon Enraged Voidwalker"] = {
447054,
},
["Attack Power - Feral (+67)"] = {
447274,
},
["Idol of the Swarm"] = {
447296,
},
["Brew Tincture"] = {
447472,
},
["Satyrweed Tincture"] = {
447475,
1217130,
},
["Combine Immolation Aura"] = {
447537,
},
["Combine Diseased Nature Staff"] = {
447556,
},
["Sting of the Serpent"] = {
447894,
},
["Restless Dreams"] = {
448084,
},
["Hyjal's Wisdom"] = {
448149,
},
["Bargain Bush"] = {
448614,
},
["Empty Supply Crate"] = {
448618,
},
["Scroll of Spatial Mending"] = {
448624,
},
["Attune Leyline"] = {
448627,
},
["Intercept Supplies"] = {
448629,
},
["Zila Gular"] = {
448686,
},
["Attack Power - Feral (+114)"] = {
449668,
},
["Benevolence"] = {
1292142,
},
["Extra Attack"] = {
1214927,
1223010,
},
["Libram of Holy Alacrity"] = {
449980,
1249152,
},
["Gla'sir"] = {
452428,
453017,
},
["Rae'lar"] = {
452432,
},
["Summon Gla'sir"] = {
452433,
},
["Summon Rae'lar"] = {
452434,
},
["Terrestris"] = {
452466,
469183,
},
["Defense of the Dragonflights"] = {
452474,
},
["Attack Power - Feral (+260)"] = {
453053,
},
["Astral Form"] = {
469271,
},
["Engrave Ring - Sword Specialization"] = {
453635,
},
["Engrave Ring - Axe Specialization"] = {
453688,
},
["Engrave Ring - Mace Specialization"] = {
453689,
},
["Engrave Ring - Dagger Specialization"] = {
453690,
},
["Engrave Ring - Fist Weapon Specialization"] = {
453691,
},
["Engrave Ring - Ranged Weapon Specialization"] = {
453692,
},
["Engrave Ring - Pole Weapon Specialization"] = {
453694,
},
["Engrave Ring - Arcane Specialization"] = {
453695,
},
["Engrave Ring - Fire Specialization"] = {
453696,
},
["Engrave Ring - Frost Specialization"] = {
453697,
},
["Engrave Ring - Nature Specialization"] = {
453698,
},
["Engrave Ring - Shadow Specialization"] = {
453700,
},
["Engrave Ring - Holy Specialization"] = {
453702,
},
["Engrave Ring - Feral Combat Specialization"] = {
453703,
},
["Redirect Portal"] = {
454017,
454466,
},
["Overcharge"] = {
454469,
},
["Molten Obsidian Core"] = {
455586,
},
["Polish"] = {
455876,
},
["Voltaic  Icon"] = {
456223,
},
["Combine Torn Spell Notes"] = {
456937,
},
["Ichor Coating"] = {
457012,
},
["Rancid Hunk of Flesh"] = {
457021,
},
["Flag Tracking Quest"] = {
1293571,
1293576,
1293577,
1293578,
1293857,
1293858,
1293875,
1293876,
1293877,
1293878,
},
["Occult Poison I"] = {
458821,
458822,
},
["Summon Squire"] = {
459170,
459207,
459232,
473384,
},
["Desert Sonar"] = {
459217,
459221,
},
["Capture Echo"] = {
459261,
},
["Engrave Ring - Defense Specialization"] = {
459313,
},
["Shapeshift Cost Reduction"] = {
459594,
},
["Wrath Cast Pushback Reduction"] = {
459595,
},
["Barkskin Duration Increase"] = {
459596,
},
["Raptor Strike Damage Increase"] = {
459598,
},
["Arcane Blast Cast Pushback Reduction"] = {
459600,
},
["Judgement Damage Increase"] = {
459601,
},
["Holy Shock Critical Chance Increase"] = {
459602,
1306429,
},
["Weakened Soul Duration Decrease"] = {
459603,
},
["Guided Buoyancy Accelerant"] = {
459613,
},
["Dedication"] = {
1234903,
},
["Warmed Rumsey with Cream"] = {
460332,
},
["Purged by Fire"] = {
460338,
460340,
},
["Attack Power - Feral (+358)"] = {
460339,
},
["Attack Power - Feral (+124)"] = {
460343,
},
["Destroy Kel'Thuzad's Protection"] = {
460363,
},
["Summon Dwarf Spirit"] = {
460375,
},
["Weak Healing Touch"] = {
460928,
},
["Blessed Flame Mantle of the Dawn"] = {
460963,
},
["[DNT] Calyx - Complete Quest"] = {
462516,
},
["Duke's Domain"] = {
461084,
},
["Treading Water"] = {
461120,
},
["Answer Call"] = {
461124,
},
["Hydraxian Coronation"] = {
461129,
},
["Oath of the Sea"] = {
461137,
},
["Hand of Injustice"] = {
461164,
},
["Demon-Tainted Blood"] = {
461224,
},
["Heart of the Treant"] = {
461226,
},
["Guardian of Nature"] = {
461227,
},
["Extinguish Fire"] = {
461231,
},
["Moonstalker Fury"] = {
461235,
},
["Shadowflame Skull"] = {
461237,
},
["Altruist Ward"] = {
461240,
461241,
},
["Shadowflame Fury"] = {
461253,
},
["Diplomat Ring"] = {
461269,
},
["Shadowtooth Illusion Ward"] = {
461289,
},
["Libram of the Consecrated"] = {
463146,
},
["Libram of the Devoted"] = {
461292,
},
["Totem of Thunder"] = {
461295,
1249154,
},
["Totem of Raging Fire"] = {
461298,
},
["Totem of Earthen Vitality"] = {
461299,
},
["Totem of the Plains"] = {
461301,
},
["Idol of Exsanguination"] = {
461304,
},
["Idol of Exsanguination (Bear)"] = {
461306,
},
["Idol of the Grove"] = {
461308,
},
["Oath of Protection"] = {
461314,
},
["Prestor's Hairpin"] = {
461317,
},
["Gift of Gob"] = {
461318,
},
["Valor of Azeroth"] = {
461475,
},
["[DNT] Power Overwhelming"] = {
461520,
},
["Attack Power - Feral (+172)"] = {
461580,
},
["Divine Steed"] = {
461607,
},
["Attack Power - Feral (+109)"] = {
461629,
},
["[DNT] Idol of the Huntress"] = {
461640,
},
["[DNT] Idol of the Huntress Setup"] = {
461644,
},
["Honed Blue Dragonscale Shoulders"] = {
461645,
},
["Skyrider's Masterwork Stormhammer"] = {
461647,
},
["Living Green Dragonscale Leggings"] = {
461649,
},
["Fiery Plate Gauntlets of the Hidden Technique"] = {
461651,
},
["Brilliant Chromatic Cloak"] = {
461653,
},
["Hardened Black Dragonscale Breastplate"] = {
461655,
},
["Hardened Black Dragonscale Leggings"] = {
461657,
},
["Hardened Black Dragonscale Shoulders"] = {
461659,
},
["Masterwork Volcanic Breastplate"] = {
461661,
},
["Masterwork Volcanic Shoulders"] = {
461663,
},
["Masterwork Volcanic Leggings"] = {
461665,
},
["Tempered Dark Iron Plate"] = {
461667,
},
["Refined Arcanite Champion"] = {
461669,
},
["Stronger-hold Gauntlets"] = {
461671,
},
["Honed Blue Dragonscale Breastplate"] = {
461673,
},
["Refined Arcanite Reaper"] = {
461675,
},
["Living Green Dragonscale Gauntlets"] = {
461677,
},
["Increased Feral Combat"] = {
461681,
1320726,
},
["Attack Power - Feral (+189)"] = {
461685,
},
["Mastercrafted Shifting Cloak"] = {
461690,
},
["Synthetic Gordok Ogre Suit"] = {
461692,
},
["Geddon's Grace"] = {
461701,
},
["Swift Flight Vambraces"] = {
461706,
},
["Incandescent Mooncloth Robe"] = {
461708,
},
["Fiery Core Sharpshooter Rifle"] = {
461710,
},
["Refined Hammer of the Titans"] = {
461712,
},
["Desecration"] = {
461714,
},
["Deadly Heartseeker"] = {
461716,
},
["Living Green Dragonscale Breastplate"] = {
461720,
},
["Devilcore Gauntlets"] = {
461722,
},
["Devilcore Leggings"] = {
461724,
},
["Leather-Reinforced Runecloth Bag"] = {
461727,
},
["Hardened Frostguard"] = {
461730,
},
["Finely-Enchanted Battlehammer"] = {
461733,
},
["Invincible Mail"] = {
461735,
},
["Tempest Gauntlets"] = {
461737,
},
["Warcrest of the Great Chief"] = {
461739,
},
["Sageblade of the Archmagus"] = {
461743,
},
["Incandescent Mooncloth Vest"] = {
461747,
},
["Incandescent Mooncloth Circlet"] = {
461750,
},
["Incandescent Mooncloth Leggings"] = {
461752,
},
["Girdle of Arcane Insight"] = {
461754,
},
["Sending Sigil"] = {
461833,
},
["Typhoon"] = {
461985,
},
["Primal Instinct"] = {
462214,
},
["Embroidered Belt of the Archmage"] = {
462282,
},
["Summon Crimson Cannon"] = {
462358,
},
["Broodmother's Block"] = {
463564,
},
["Sigil of Flowing Waters"] = {
463864,
463866,
},
["Conductive Shield Coating"] = {
463868,
463869,
},
["Enchant Shield - Law of Nature"] = {
463871,
},
["Add Holy Dam - Weap 04"] = {
465412,
},
["Crusader's Zeal"] = {
465414,
},
["Change Stance"] = {
465417,
465418,
},
["Create Campsite"] = {
465447,
},
["Clean Up Quel'Serrar SoD to Era [DNT]"] = {
465699,
},
["Clean Up Masterwork Volcanic Leggings in Era [DNT]"] = {
465719,
},
["Prophetic Insight"] = {
465787,
},
["Teleport: Elsewhen"] = {
465789,
},
["Attune Staff of Inferno"] = {
466116,
},
["Attune Staff of Rime"] = {
466117,
},
["Attune Staff of Order"] = {
466118,
},
["Ninja Mask"] = {
466513,
466565,
466653,
466745,
466747,
467348,
},
["Heartstrike"] = {
467145,
},
["Dragonbreath"] = {
467271,
},
["Claw of the Chromatic"] = {
467407,
},
["The Black Book Dummy"] = {
467466,
},
["Shapeshifter's Sigil"] = {
467467,
},
["Lifegiving Gem Dummy"] = {
467508,
},
["Venomous Totem Dummy"] = {
467512,
},
["Aegis of Preservation Dummy"] = {
467528,
},
["Mar'li's Brain Infestors"] = {
467720,
},
["Mar'li's Eye Dummy"] = {
467751,
},
["Ancient Cornerstone Grimoire Dummy"] = {
467753,
},
["Serpentine Spirit"] = {
467754,
},
["Combine Staff of Order"] = {
467790,
},
["Jeklik's Crusher"] = {
467813,
},
["Collateral Sting"] = {
469672,
469673,
},
["Fish Terminator"] = {
467836,
467837,
},
["Imbue Essence of Fire"] = {
468125,
},
["Start Essence of Fire"] = {
468133,
},
["Close Growing Fel Rift"] = {
468211,
},
["Clean Off Rune"] = {
468252,
},
["Increased Pet Damage +2%"] = {
468270,
},
["Increased Pet Damage +1%"] = {
468272,
},
["Decreased Frozen Orb Cooldown"] = {
468273,
},
["S03 - Item - Cutthroat Bonus Chance"] = {
468288,
},
["Decreased Decoy Totem"] = {
468289,
},
["Reduced Cleave Cooldown"] = {
468303,
},
["Reduced Shield Slam Cost"] = {
468309,
},
["Improved Bestial Wrath"] = {
468310,
},
["Animist's Balance"] = {
468318,
},
["Animist's Fury"] = {
468321,
},
["Animist's Roar"] = {
468323,
},
["Syncretist's Seal"] = {
468328,
},
["Syncretist's Crest"] = {
468332,
},
["Syncretist's Emblem"] = {
468339,
},
["Prophetic Curse"] = {
468344,
},
["Death's Advance"] = {
468349,
},
["Vodouisant's Embrace"] = {
468351,
},
["Vodouisant's Shroud"] = {
468354,
},
["Vodouisant's Charm"] = {
468359,
},
["Vodouisant's Vigilance"] = {
468362,
},
["Hoodoo Curse"] = {
468368,
},
["Presence of Valor"] = {
468376,
},
["Falcon's Fury"] = {
468383,
},
["Aligned with Nature"] = {
468387,
},
["Locked In"] = {
468388,
},
["Renataki's Charm of Trickery Dummy"] = {
468459,
},
["Gri'lek's Guard"] = {
468462,
},
["Frost Potency"] = {
468512,
},
["[DNT] Priest Epic Book - Cosmetic"] = {
468528,
469823,
},
["Punctured Voodoo Doll WLK  DND"] = {
468557,
},
["Imbue Essence of Frost"] = {
468638,
},
["Open Suspicious Supplies"] = {
468698,
},
["Attack Power - Feral (+338)"] = {
468700,
},
["Engrave Ring - Healing Specialization"] = {
468761,
},
["Engrave Ring - Meditation Specialization"] = {
468763,
},
["Wrath of Wray"] = {
468768,
},
["Nature Reflector"] = {
468769,
},
["Lightning's Cell"] = {
468780,
},
["Summoning"] = {
468830,
},
["Combine Depleted Scythe of Chaos"] = {
468836,
468837,
468838,
468839,
},
["Combine Scythe of Chaos"] = {
468840,
},
["Libram of Awe"] = {
468913,
},
["Attack Power - Feral (+298)"] = {
468993,
},
["Close New Fel Portal"] = {
469020,
},
["Shadow Carving"] = {
469085,
},
["Suzerain, Defender of the Dragonflights"] = {
469086,
},
["Combine Sigil Fragments"] = {
469128,
},
["Peregrine"] = {
469140,
},
["Aspect of the Falcon"] = {
469145,
},
["Bloody Test Visual [DNT]"] = {
469147,
},
["Kestrel"] = {
469148,
},
["Cassandra's Tome"] = {
469191,
},
["Cool Flames"] = {
469199,
},
["Ignite Flames"] = {
469201,
},
["Scythe of Chaos"] = {
469211,
},
["Demonic Harvest"] = {
469221,
},
["Loot Scroll: SEENECS FO ROFTS"] = {
469231,
},
["Staff of Order"] = {
469236,
},
["Staff of Inferno"] = {
469237,
},
["Staff of Rime"] = {
469238,
},
["Gobmogrified"] = {
469262,
},
["Dummy Test Visual Proc Driver [DNT]"] = {
469632,
471695,
1215456,
},
["Bloodied Zin'rokh Visual [DNT]"] = {
469674,
},
["Pepe"] = {
469699,
},
["Call Aeonas"] = {
469891,
},
["QAEnchant Shield Law of Nature"] = {
469753,
},
["Blackwing Lair Ahoy!"] = {
469777,
},
["Fire Cat Form"] = {
470037,
},
["Libram of Plenty"] = {
470078,
},
["Idol of Celestial Focus"] = {
470079,
},
["Idol of Feline Focus"] = {
470080,
},
["Totem of Raging Storms"] = {
470081,
},
["Totem of the Elements"] = {
470105,
},
["Totem of Astral Flow"] = {
470235,
},
["Totem of Conductive Currents"] = {
470240,
},
["Libram of Wrath"] = {
470246,
},
["Libram of Avenging"] = {
470263,
},
["Increased Nourish Healing"] = {
470266,
},
["Idol of Cruelty"] = {
470269,
},
["Dense Runecloth Bandage"] = {
470349,
},
["Darkclaw Bisque"] = {
470359,
},
["Smoked Redgill"] = {
470370,
},
["Magnificent Trollshine"] = {
471400,
471401,
},
["Soul of the Demon"] = {
471698,
},
["Horn of the Dawn"] = {
1218121,
},
["Songflower Lullaby"] = {
1218071,
},
["Blessing of Neptulon"] = {
1218072,
},
["Might of Blackrock"] = {
1218074,
},
["Dark Fortune of Damage"] = {
1218073,
},
["Firewater Cauldron"] = {
473466,
},
["Dreams of Zandalar"] = {
1218075,
},
["Elemental Disjunction"] = {
473482,
},
["Explosive Sand Trap"] = {
473493,
},
["Freez-O-Matic Ray"] = {
473525,
},
["Sneaking"] = {
473544,
},
["Lasso"] = {
473561,
},
["Summon Ancient"] = {
473702,
},
["Summon Light Green Qiraji Battle Tank"] = {
473847,
},
["Summon Dark Blue Qiraji Battle Tank"] = {
473856,
},
["Summon Light Blue Qiraji Battle Tank"] = {
473862,
},
["Summon Orange Qiraji Battle Tank"] = {
473872,
},
["Summon Twilight Qiraji Battle Tank"] = {
473881,
},
["Summon Tamed Silithid Tank"] = {
473900,
},
["Amulet of Fowl Warding"] = {
474116,
},
["Immersion"] = {
474127,
},
["Swarming Thoughts"] = {
474142,
},
["Qiraji Prophets"] = {
474196,
},
["Staff of the Qiraji Prophets Unequip"] = {
474232,
},
["Blessing of Ji'zhi"] = {
474236,
},
["Bottomless Noggenfogger Elixir"] = {
1213144,
},
["Censer of the False Prophet"] = {
1213145,
},
["Necklace of Purity"] = {
1213232,
},
["Recomposed"] = {
1213234,
},
["Resolve of the Battleguard"] = {
1213238,
},
["Earthen Shroud"] = {
1213335,
},
["Timeworn Strike"] = {
1213390,
},
["Timeworn Shot"] = {
1213395,
},
["Timeworn Spell"] = {
1213398,
},
["Timeworn Healing"] = {
1213405,
},
["Timeworn Expertise"] = {
1213407,
},
["Razorspike Headcage"] = {
1213481,
},
["Razorspike Shoulderplate"] = {
1213484,
},
["Razorspike Battleplate"] = {
1213490,
},
["Obsidian Reaver"] = {
1213492,
},
["Obsidian Champion"] = {
1213498,
},
["Obsidian Destroyer"] = {
1213500,
},
["Obsidian Stormhammer"] = {
1213502,
},
["Obsidian Sageblade"] = {
1213504,
},
["Obsidian Defender"] = {
1213506,
},
["Glowing Chitin Armor Kit"] = {
1213513,
},
["Sharpened Chitin Armor Kit"] = {
1213519,
},
["Razorbramble Cowl"] = {
1213521,
},
["Razorbramble Shoulderpads"] = {
1213523,
},
["Razorbramble Leathers"] = {
1213525,
},
["Vampiric Cowl"] = {
1213527,
},
["Vampiric Shawl"] = {
1213530,
},
["Vampiric Robe"] = {
1213532,
},
["Qiraji Silk Scarf"] = {
1213534,
},
["Qiraji Silk Cape"] = {
1213536,
},
["Qiraji Silk Cloak"] = {
1213538,
},
["Qiraji Silk Drape"] = {
1213540,
},
["Flask of Unyielding Sorrow"] = {
1213544,
1213886,
},
["Flask of Ancient Knowledge"] = {
1213546,
1213892,
},
["Flask of the Old Gods"] = {
1213548,
1213901,
},
["Flask of Madness"] = {
1213552,
1213897,
},
["Elixir of the Honey Badger"] = {
1213559,
1213904,
},
["Elixir of the Mage-Lord"] = {
1213563,
1213914,
},
["Elixir of the Ironside"] = {
1213565,
1213917,
},
["Elixir of Alacrity"] = {
1213571,
1213922,
},
["Arcane Megabomb"] = {
1213573,
1213924,
},
["The Fumigator"] = {
1213576,
1213935,
},
["Obsidian Bomb"] = {
1213578,
1213946,
},
["G00 DV-1B3 Generator"] = {
1213586,
1213955,
},
["Tuned Force Reactive Disk"] = {
1213588,
1213963,
},
["Speedstone"] = {
1213593,
},
["Tear of the Dreamer"] = {
1213595,
},
["Lodestone of Retaliation"] = {
1213598,
},
["Enchanted Stopwatch"] = {
1213600,
},
["Ruby-Encrusted Broach"] = {
1213603,
},
["Scroll: Wrath of the Swarm"] = {
1213607,
1214001,
},
["Enchanted Repellent"] = {
1213610,
1214004,
},
["Enchant Chest - Living Stats"] = {
1213616,
},
["Enchant Gloves - Holy Power"] = {
1213622,
},
["Enchant Gloves - Arcane Power"] = {
1213626,
},
["Enchanted Prayer Tome"] = {
1213628,
1214058,
},
["Enchanted Totem"] = {
1213633,
1214059,
},
["Enchanted Mushroom"] = {
1213635,
1214063,
},
["Smelt Obsidian-Infused Thorium Bar"] = {
1213638,
},
["Obsidian Grinding Stone"] = {
1213643,
},
["Obsidian Blasting Powder"] = {
1213646,
},
["Spell Damage +10"] = {
1213829,
},
["Damage Shield +20"] = {
1213833,
},
["Obsidian Edged"] = {
1214125,
1214143,
},
["Innovation Unleashed"] = {
1213967,
},
["Obsidian Heartseeker"] = {
1214137,
},
["Obsidian Shotgun"] = {
1214145,
},
["Timeworn Decay"] = {
1214155,
},
["Libram of Purification"] = {
1214158,
},
["Occult Poison II"] = {
1214169,
1214171,
},
["Bolt of Qiraji Silk"] = {
1214173,
},
["Naga Form"] = {
1214281,
},
["Swift Spectral Tiger"] = {
1214283,
},
["Drakonid Form"] = {
1214284,
},
["Improved Shred/Ferocious Bite"] = {
1214285,
},
["Improved Swipe/Mangle"] = {
1214286,
},
["Idol of Health"] = {
1214289,
},
["Totem of Life"] = {
1214292,
},
["Improved Wrath/Moonfire"] = {
1214295,
},
["Improved Exorcism/Crusader Strike"] = {
1214296,
},
["Libram of Sanctity"] = {
1216010,
},
["Improved Hammer of the Righteous/Shield of Righteousness"] = {
1214299,
},
["Improved Stormstrike/Windfury Weapon"] = {
1214300,
},
["Improved Flame Shock/Molten Blast"] = {
1214301,
},
["Improved Lightning Bolt/Lava Burst"] = {
1214302,
},
["Dreamscale Kilt"] = {
1214303,
},
["Dreamscale Bracers"] = {
1214306,
},
["Dreamscale Mitts"] = {
1214307,
},
["Dreamscale Visor"] = {
1214309,
},
["Void-Touched Dummy [DNT]"] = {
1214883,
},
["Void-Touched"] = {
1214884,
1216319,
1216327,
1216340,
1216349,
1216350,
1216354,
1216355,
1216356,
1216357,
1216360,
1216361,
1216362,
1216363,
1216364,
1216365,
1216366,
1216367,
1216368,
1216369,
1216370,
1216371,
1216372,
1216373,
1216374,
1216375,
1216376,
1216377,
1216378,
1216379,
1216380,
1216381,
1216382,
1216383,
1216384,
1216385,
1216386,
1216387,
1216388,
1216389,
1216390,
1216844,
},
["Blood-Caked Tiger"] = {
1215378,
},
["Blood-Caked Raptor"] = {
1215380,
},
["Timeworn Pyromancy"] = {
1215404,
},
["Combine Goo-Covered Gauntlet"] = {
1215615,
},
["Capture Essence"] = {
1215969,
},
["Libram of Righteousness"] = {
1216005,
},
["Libram of the Exorcist"] = {
1216007,
},
["Totem of Pyroclastic Thunder"] = {
1216014,
},
["Totem of Thunderous Strikes"] = {
1216016,
},
["Totem of Flowing Magma"] = {
1216018,
},
["Idol of Sidereal Wrath"] = {
1216020,
},
["Idol of Feline Ferocity"] = {
1216022,
},
["Idol of Ursin Power"] = {
1216024,
},
["[DNT] Dummy Equip Aura"] = {
1216494,
},
["Unflinching Morale"] = {
1216997,
},
["Draught of the Sands"] = {
1217084,
1218485,
},
["Summon Flawless Yellow Qiraji Battle Tank"] = {
1217141,
},
["Summon Flawless Green Qiraji Battle Tank"] = {
1217145,
},
["Summon Flawless Blue Qiraji Battle Tank"] = {
1217149,
},
["Summon Flawless Red Qiraji Battle Tank"] = {
1217153,
},
["Test Torch"] = {
1217157,
},
["Timbermaw War Banner"] = {
1217160,
},
["Enchant Bracer - Spell Power"] = {
1217189,
},
["Enchant Bracer - Agility"] = {
1217203,
1248497,
},
["Obsidian Scope"] = {
1217206,
1217207,
},
["Trance Stone"] = {
1217297,
},
["Brandish"] = {
1218367,
},
["Creeping Darkness"] = {
1219019,
},
["Pulverize Corpse"] = {
1219043,
},
["Splintered Shield"] = {
1219083,
},
["Enchant Off-Hand - Superior Intellect"] = {
1219577,
},
["Enchant Off-Hand - Excellent Spirit"] = {
1219578,
},
["Enchant Off-Hand - Wisdom"] = {
1219579,
},
["Enchant 2H Weapon - Spellblasting"] = {
1219580,
},
["Enchant Shield - Excellent Stamina"] = {
1219581,
},
["Enchant Cloak - Agility"] = {
1219587,
},
["Soul of the Tactician"] = {
1219740,
},
["Soul of the War Veteran"] = {
1219742,
},
["Soul of the Battle Forecaster"] = {
1219743,
},
["Soul of the Bloodseeker"] = {
1219745,
},
["Soul of the Titan"] = {
1219747,
},
["Soul of the Destroyer"] = {
1219748,
},
["Soul of the Deathbound"] = {
1219749,
},
["Soul of the Sanguinist"] = {
1219751,
},
["Soul of the Pristine Blocker"] = {
1219752,
1219861,
},
["Soul of the Savage"] = {
1219753,
},
["Soul of Enmity"] = {
1219754,
},
["Soul of the Deflective"] = {
1219755,
},
["Soul of the Revenger"] = {
1219756,
},
["Soul of the Incessant"] = {
1219757,
},
["Soul of the Thunderbringer"] = {
1219758,
},
["Soul of the Sentinel"] = {
1219760,
},
["Soul of the Southpaw"] = {
1219762,
},
["Soul of the Gladiator"] = {
1219763,
},
["Soul of the Aftershock"] = {
1219764,
},
["Soul of the Avoidant"] = {
1219766,
},
["Soul of the Toxicologist"] = {
1219767,
},
["Soul of the Executioner"] = {
1219768,
},
["Soul of the Opportunist"] = {
1219769,
},
["Soul of the Butcher"] = {
1219770,
},
["Soul of the Phantom"] = {
1219771,
},
["Soul of the Scoundrel"] = {
1219772,
},
["Soul of the Thrill Seeker"] = {
1219773,
},
["Soul of the Shiv Savant"] = {
1219774,
},
["Soul of the Stalker"] = {
1219775,
},
["Soul of the Efficient"] = {
1219776,
},
["Soul of the Knife Juggler"] = {
1219777,
},
["Soul of the Shadow Master"] = {
1219778,
},
["Soul of the Equilibrist"] = {
1219779,
},
["Soul of the Poised Brawler"] = {
1219780,
},
["Soul of the Black Belt"] = {
1219781,
},
["Soul of the Fencer"] = {
1219782,
},
["Soul of the Swashbuckler"] = {
1219783,
},
["Soul of the Bloodthirsty"] = {
1219784,
},
["Soul of the Transfusionist"] = {
1219785,
},
["Soul of the Refined"] = {
1219786,
1219825,
1219870,
1219903,
},
["Soul of the Decimator"] = {
1219787,
},
["Soul of the Rotbringer"] = {
1219788,
},
["Soul of the Malevolent"] = {
1219789,
},
["Soul of the Shadowmancer"] = {
1219790,
},
["Soul of the Chaos Harbinger"] = {
1219791,
},
["Soul of the Arsonist"] = {
1219792,
},
["Soul of the Infernal Shepherd"] = {
1219793,
},
["Soul of the Demonlord"] = {
1219794,
},
["Soul of the Demonic Exorcist"] = {
1219795,
},
["Soul of the Pained"] = {
1219796,
},
["Soul of the Flamewraith"] = {
1219797,
},
["Soul of the Fleshfeaster"] = {
1219798,
},
["Soul of the Abyssal"] = {
1219799,
},
["Soul of the Voidborne"] = {
1219800,
},
["Soul of the Umbral Blade"] = {
1219801,
},
["Soul of the Ritualist"] = {
1219802,
},
["Soul of the Pain Spreader"] = {
1219803,
},
["Soul of the Misleader"] = {
1219804,
},
["Soul of the Preyseeker"] = {
1219805,
},
["Soul of the Sharpshooter"] = {
1219806,
},
["Soul of the Hazard Harrier"] = {
1219807,
},
["Soul of the Alternator"] = {
1219808,
},
["Soul of the Toxinologist"] = {
1219809,
},
["Soul of the Bounty Hunter"] = {
1219810,
},
["Soul of the Trick Shooter"] = {
1219811,
},
["Soul of the Beast Tender"] = {
1219812,
},
["Soul of the Hound Master"] = {
1219813,
},
["Soul of the Alpha Tamer"] = {
1219815,
},
["Soul of the Huntsman"] = {
1219816,
},
["Soul of the Retaliator"] = {
1219818,
},
["Soul of Echoes"] = {
1219819,
},
["Soul of the Lethal Lasher"] = {
1219820,
},
["Soul of the Kineticist"] = {
1219821,
},
["Soul of the Strategist"] = {
1219822,
},
["Soul of the Deadly Striker"] = {
1219823,
},
["Soul of the Hastened Healer"] = {
1219824,
},
["Soul of the Celebrant"] = {
1219826,
},
["Soul of the Faithful"] = {
1219827,
},
["Soul of the Serendipitous"] = {
1219828,
},
["Soul of the Resonant"] = {
1219829,
},
["Soul of the Devotee"] = {
1219830,
},
["Soul of the Archbishop"] = {
1219831,
},
["Soul of the Penitent"] = {
1219832,
},
["Soul of the Soul Warder"] = {
1219833,
},
["Soul of the Twilight Walker"] = {
1219834,
},
["Soul of the Mind Breaker"] = {
1219835,
},
["Soul of the Deathdealer"] = {
1219836,
},
["Soul of the Spirit Font"] = {
1219837,
},
["Soul of the Zealot"] = {
1219838,
},
["Soul of the Unwavering Defiler"] = {
1219839,
},
["Soul of the Contemnor"] = {
1219840,
},
["Soul of the Plaguebringer"] = {
1219841,
},
["Soul of the Reverberant"] = {
1219842,
},
["Soul of the Chronohealer"] = {
1219843,
},
["Soul of Temporal Longing"] = {
1219844,
},
["Soul of the Precognitive"] = {
1219845,
},
["Soul of the Arcanist"] = {
1219846,
},
["Soul of the Eternal Caretaker"] = {
1219847,
},
["Soul of the Spellbider"] = {
1219848,
},
["Soul of the Wardshaper"] = {
1219849,
},
["Soul of Winter's Grasp"] = {
1219850,
},
["Soul of the Cryomancer"] = {
1219851,
},
["Soul of the Evoker"] = {
1219852,
},
["Soul of the Elementalist"] = {
1219853,
},
["Soul of the Magical Armorer"] = {
1219854,
},
["Soul of the Kindler"] = {
1219855,
},
["Soul of Fiery Convergence"] = {
1219856,
},
["Soul of the Perpetual Blaze"] = {
1219857,
},
["Soul of the Pyromaniac"] = {
1219858,
},
["Soul of the Igniter"] = {
1219859,
},
["Soul of the Torcher"] = {
1219860,
},
["Soul of the Lightwarden"] = {
1219862,
},
["Soul of the Radiant Defender"] = {
1219863,
},
["Soul of the Shieldbearer"] = {
1219864,
},
["Soul of the Bastion"] = {
1219865,
},
["Soul of the Reckoner"] = {
1219866,
},
["Soul of the Ironclad"] = {
1219867,
},
["Soul of the Guardian"] = {
1219868,
},
["Soul of the Peacekeeper"] = {
1219869,
},
["Soul of the Exemplar"] = {
1219871,
},
["Soul of the Inquisitor"] = {
1219872,
},
["Soul of the Sovereign"] = {
1219873,
},
["Soul of the Dominus"] = {
1219874,
},
["Soul of the Vindicator"] = {
1219875,
},
["Soul of the Altruist"] = {
1219876,
},
["Soul of the Arbiter"] = {
1219877,
},
["Soul of the Sealbearer"] = {
1219878,
},
["Soul of the Justicar"] = {
1219879,
},
["Soul of the Judicator"] = {
1219880,
},
["Soul of the Ascendant"] = {
1219881,
},
["Soul of the Retributor"] = {
1219882,
},
["Soul of the Excommunicator"] = {
1219883,
},
["Soul of the Lightbringer"] = {
1219884,
},
["Soul of the Exile"] = {
1219885,
},
["Soul of the Templar"] = {
1219886,
},
["Soul of the Windwalker"] = {
1219887,
},
["Soul of the Shield Master"] = {
1219888,
},
["Soul of the Totemic Protector"] = {
1219889,
},
["Soul of the Shock-Absorber"] = {
1219890,
},
["Soul of the Spiritual Bulwark"] = {
1219891,
},
["Soul of the Maelstrombringer"] = {
1219892,
},
["Soul of the Lavawalker"] = {
1219893,
},
["Soul of the True Alpha"] = {
1219894,
},
["Soul of the Totemkeeper"] = {
1219895,
},
["Soul of the Ancestors"] = {
1219896,
},
["Soul of the Spiritweaver"] = {
1219897,
},
["Soul of the Waterwalker"] = {
1219898,
},
["Soul of the Stormtender"] = {
1219899,
},
["Soul of the Elemental Seer"] = {
1219900,
},
["Soul of the Vitalist"] = {
1219901,
},
["Soul of the Spirithealer"] = {
1219902,
},
["Soul of the Chieftain"] = {
1219904,
},
["Soul of the Furycharged"] = {
1219905,
},
["Soul of the Stormbreaker"] = {
1219906,
},
["Soul of the Tempest"] = {
1219907,
},
["Soul of the Seismic Smasher"] = {
1219908,
},
["Soul of the Flamebringer"] = {
1219909,
},
["Soul of the Volcano"] = {
1219910,
},
["Soul of the Raging Flame"] = {
1219911,
},
["Soul of the Elemental Master"] = {
1219912,
},
["Soul of the Tribesman"] = {
1219913,
},
["Soul of the Spirit Guide"] = {
1219914,
},
["Soul of the Elder"] = {
1219915,
},
["Soul of the Elements"] = {
1219916,
},
["Soul of the Lava Sage"] = {
1219917,
},
["Soul of the Ancestral Warden"] = {
1219918,
},
["Soul of the Corrupt"] = {
1219919,
},
["Soul of the Gentle Paw"] = {
1219920,
},
["Soul of the Ferocious"] = {
1219921,
},
["Soul of the Shifter"] = {
1219922,
},
["Soul of the Territorial"] = {
1219923,
},
["Soul of the Beast"] = {
1219924,
},
["Soul of the Lacerator"] = {
1219925,
},
["Soul of the Furious"] = {
1219926,
},
["Soul of the Mangler"] = {
1219927,
},
["Soul of the Innervator"] = {
1219928,
},
["Soul of the Nurturer"] = {
1219929,
},
["Soul of the Tranquil"] = {
1219930,
},
["Soul of the Dreamwalker"] = {
1219931,
},
["Soul of the Grove Tender"] = {
1219932,
},
["Soul of the Feathered Sage"] = {
1219933,
},
["Soul of the Benevolent Seer"] = {
1219934,
},
["Soul of the Lifeweaver"] = {
1219935,
},
["Soul of the Illuminator"] = {
1219936,
},
["Soul of Predatory Instincts"] = {
1219937,
},
["Soul of the Ripper"] = {
1219938,
},
["Soul of the Claw"] = {
1219939,
},
["Soul of the Prideful"] = {
1219940,
},
["Soul of the Barbaric"] = {
1219941,
},
["Soul of the Frenetic"] = {
1219942,
},
["Soul of the Exsanguinator"] = {
1219943,
},
["Soul of the Thornkeeper"] = {
1219944,
},
["Soul of the Lunatic"] = {
1219945,
},
["Soul of the Starcaller"] = {
1219946,
},
["Soul of the Night"] = {
1219947,
},
["Soul of the Keepers"] = {
1219948,
},
["Soul of the Wrathful"] = {
1219949,
},
["Soul of the Graceful"] = {
1219950,
},
["Soul of the Astral Ascendant"] = {
1219951,
},
["Soul of the Cometcaller"] = {
1219952,
},
["Soul of the Forest"] = {
1219953,
},
["Soul of Animalistic Expertise"] = {
1219954,
},
["Attack Power - Feral (+423)"] = {
1220418,
},
["Stygian Grip"] = {
1220533,
},
["Skeleton Form"] = {
1220561,
},
["Human Form"] = {
1220562,
},
["Troll Form"] = {
1220563,
},
["Bone Golem Form"] = {
1220564,
},
["War"] = {
1220565,
},
["Conquest"] = {
1220566,
},
["Death"] = {
1220567,
},
["Famine"] = {
1220568,
},
["Enchant Shield - Critical Strike"] = {
1220623,
},
["Enchant Bracer - Greater Spellpower"] = {
1220624,
},
["Improved Riptide/Chain Heal/Earth Shield"] = {
1220642,
},
["Improved Holy Light/Holy Shock/Sacred Shield"] = {
1220645,
},
["Attack Power - Feral (+469)"] = {
1220650,
},
["Attack Power - Feral (+592)"] = {
1220651,
},
["Unholy Might"] = {
1220668,
1287768,
},
["Idol of Longevity"] = {
1220702,
},
["Stealth +8"] = {
1220707,
},
["Displaced"] = {
1220708,
},
["Creepy Censor Sensors"] = {
1220980,
1221012,
},
["Soulfrost Seal [DNT]"] = {
1220987,
},
["Scarlet Insignia"] = {
1221309,
},
["Pop-Up Shrub"] = {
1221337,
1228088,
},
["Enchanted Flare"] = {
1221404,
},
["Place Suspicious Collection Equipment"] = {
1222018,
},
["Place Suspicious Neutralizing Compound"] = {
1222050,
},
["Damage Over Time Increase"] = {
1222974,
1222994,
1222997,
},
["Scarlet Inquisition"] = {
1223341,
},
["Consecrated Two-Handed Weapon"] = {
1223689,
},
["Scarlet Augur's Hood"] = {
1224607,
},
["Scarlet Augur's Mantle"] = {
1224608,
},
["Scarlet Augur's Vestments"] = {
1224609,
},
["Scarlet Augur's Cuffs"] = {
1224610,
},
["Scarlet Augur's Mitts"] = {
1224611,
},
["Scarlet Augur's Strap"] = {
1224612,
},
["Scarlet Augur's Leggings"] = {
1224613,
},
["Scarlet Augur's Soles"] = {
1224614,
},
["Scarlet Infiltrator's Bandana"] = {
1224615,
},
["Scarlet Infiltrator's Shoulderpads"] = {
1224616,
},
["Scarlet Infiltrator's Vest"] = {
1224617,
},
["Scarlet Infiltrator's Bracers"] = {
1224618,
},
["Scarlet Infiltrator's Gloves"] = {
1224619,
},
["Scarlet Infiltrator's Belt"] = {
1224620,
},
["Scarlet Infiltrator's Trousers"] = {
1224621,
},
["Scarlet Infiltrator's Shoes"] = {
1224622,
},
["Scarlet Huntsman's Coif"] = {
1224623,
},
["Scarlet Huntsman's Pauldrons"] = {
1224624,
},
["Scarlet Huntsman's Chain"] = {
1224625,
},
["Scarlet Huntsman's Wristguards"] = {
1224626,
},
["Scarlet Huntsman's Handguards"] = {
1224627,
},
["Scarlet Huntsman's Clasp"] = {
1224628,
},
["Scarlet Huntsman's Legguards"] = {
1224629,
},
["Scarlet Huntsman's Boots"] = {
1224630,
},
["Scarlet Soldier's Helmet"] = {
1224631,
},
["Scarlet Soldier's Spaulders"] = {
1224632,
},
["Scarlet Soldier's Chestplate"] = {
1224633,
},
["Scarlet Soldier's Protectors"] = {
1224635,
},
["Scarlet Soldier's Grips"] = {
1224636,
},
["Scarlet Soldier's Waistguard"] = {
1224637,
},
["Scarlet Soldier's Legplates"] = {
1224638,
},
["Scarlet Soldier's Stompers"] = {
1224639,
},
["Air Elemental Core"] = {
1225438,
},
["Condemnation"] = {
1231694,
},
["Field Guide"] = {
1262985,
1307243,
},
["Prowler Steak"] = {
1225758,
},
["Filet o' Flank"] = {
1225759,
},
["Sunrise Omelette"] = {
1225760,
},
["Specklefin Feast"] = {
1225762,
1225906,
},
["Grand Lobster Banquet"] = {
1225763,
1225907,
},
["Tinker: Teleport"] = {
1225951,
1226210,
},
["[DNT] Heart of Doom Treasure Tracker"] = {
1225970,
},
["Tinker: Nitro Boosts"] = {
1225982,
1226211,
},
["Tinker: Magnetic Displacement"] = {
1226001,
1226212,
},
["Tinkerbox"] = {
1226206,
},
["Tinkerbox: Teleport"] = {
1226207,
},
["Tinkerbox: Nitro Boosts"] = {
1226208,
},
["Tinkerbox: Magnetic Displacement"] = {
1226209,
},
["Semisafe Transporter: New Avalon"] = {
1226213,
1226215,
},
["Acidic Burn"] = {
1226310,
},
["Agitate Corrupted Vine"] = {
1226350,
},
["Apple Scope"] = {
1226396,
},
["Grab Apple"] = {
1226402,
},
["Scarlet Quiver"] = {
1226689,
},
["Scarlet Ammo Pouch"] = {
1226690,
},
["Crate Item"] = {
1226800,
},
["Boulder on your Shoulder"] = {
1226810,
},
["Combine Fel-Touched Flowers"] = {
1227019,
},
["Demonic Shade Vision"] = {
1227022,
},
["Read Cookbook"] = {
1227080,
},
["Crusader's Knapsack"] = {
1227723,
},
["Crimson Dawnwoven Bag"] = {
1227724,
},
["Will of the Mountain"] = {
1228025,
},
["Triangulate"] = {
1228294,
},
["Arsenal: Spirit-Touched Collection"] = {
1228332,
},
["Climhazzard"] = {
1229305,
},
["Scarlet Steed"] = {
1229308,
},
["The Will of the Ashbringer"] = {
1229340,
},
["Read Tinker Manual"] = {
1229402,
},
["Camp Tent"] = {
1307230,
},
["Faction Banner"] = {
1307239,
1307240,
},
["Camp Chair"] = {
1307229,
},
["Incense Candle"] = {
1307251,
},
["Fish Bowl"] = {
1307245,
},
["First Aid Kit"] = {
1307244,
},
["Lodestone"] = {
1307254,
},
["Sharpening Wheel"] = {
1307392,
},
["Mana Well"] = {
1307259,
},
["Prototype Magnet"] = {
1230583,
},
["Enchanted Lute"] = {
1307234,
},
["Reagent Bot"] = {
1307266,
},
["Reassemble the Blade"] = {
1230671,
},
["Heart of Light"] = {
1230942,
},
["Abandoned Experiment"] = {
1231874,
},
["Sir Dornel's Didgeridoo"] = {
1230944,
},
["Infusion of Souls"] = {
1232103,
},
["Stiltz's Standard"] = {
1230980,
},
["Teleport Somewhere"] = {
1231024,
},
["Prototype Nitro Boosts"] = {
1231091,
},
["Bird Whistle"] = {
1231123,
},
["Enchant Weapon - Grand Crusader"] = {
1231128,
},
["Enchant 2H Weapon - Grand Arcanist"] = {
1231139,
},
["Enchant Weapon - Grand Sorcerer"] = {
1231164,
},
["Scarlet Bulwark"] = {
1231254,
},
["Rot"] = {
1231258,
1295744,
},
["En Garde!"] = {
1231267,
},
["Avatar of the Mountain"] = {
1231289,
},
["Ablaze"] = {
1320925,
},
["Feral Dedication"] = {
1231382,
1235681,
},
["Lightfist Flurry"] = {
1231402,
},
["Coup"] = {
1231417,
},
["Crimson Crusade"] = {
1235320,
},
["Queensfall"] = {
1232181,
},
["Mercy by Fire"] = {
1235351,
},
["Might of Vis'era"] = {
1231502,
},
["Thirst of Vis'era"] = {
1231507,
},
["Holy Might"] = {
1231548,
1231551,
},
["Add Holy Dam - Weap 02"] = {
1231550,
},
["Demonic Thrash"] = {
1231553,
1231554,
},
["Major Discolored Healing Potion"] = {
1231578,
1231583,
},
["Poleaxe of the Beast"] = {
1231586,
},
["Heating the Blade"] = {
1231588,
},
["Quench the Blade"] = {
1231589,
},
["Strand of Fate"] = {
1231604,
1232946,
},
["EXPERIMENT-8OOM!!!"] = {
1231605,
},
["Soporific Strike"] = {
1231612,
},
["Tyr's Fall"] = {
1231620,
},
["Remnants of the Red"] = {
1231624,
},
["Mirage, Rod of Illusion"] = {
1231628,
},
["Conundrum"] = {
1231656,
},
["Spire of Sacrifice"] = {
1231681,
},
["Fealty"] = {
1231698,
},
["Anvil"] = {
1263041,
1307175,
},
["Scarlet Bastion"] = {
1231904,
},
["Hand of Reborn Justice"] = {
1232044,
1232047,
},
["Channel Insight"] = {
1232054,
1232077,
1232079,
1232176,
},
["Lucky Doubloon"] = {
1232057,
},
["Movement Speed +3%"] = {
1232066,
},
["Attack Power - Feral (+756)"] = {
1232150,
},
["Enchant 2H Weapon - Grand Inquisitor"] = {
1232172,
},
["Strings of Fate"] = {
1232193,
},
["Trigger"] = {
1232996,
},
["Caladboulder"] = {
1232312,
},
["Caladbolg"] = {
1232322,
},
["Add page"] = {
1232349,
1232351,
1232352,
1232353,
1232355,
1232356,
},
["Repair Chalice"] = {
1232438,
},
["Staff of the Glade"] = {
1232896,
},
["Test Plague"] = {
1232989,
1232990,
},
["Increased Expertise 2/Caster Hit 2"] = {
1234040,
1234805,
},
["Leogan"] = {
1234299,
},
["Scarlet Smashbringer"] = {
1234326,
},
["Poultry Precision Scope"] = {
1235011,
1237064,
},
["Hearthstone of the Dawn"] = {
1235126,
},
["Experiment-800M"] = {
1236813,
},
["Channeling"] = {
1287557,
},
["Stock Ore"] = {
1241821,
},
["Dig"] = {
1243356,
1292560,
},
["Summon Vek'zol"] = {
1243960,
},
["Distilled Firewater"] = {
1244421,
},
["Major Healing Potion"] = {
1244436,
},
["Siphon Leyline"] = {
1244625,
},
["Lesser Discolored Healing Potion"] = {
1244864,
},
["Discolored Healing Potion"] = {
1244865,
},
["Greater Discolored Healing Potion"] = {
1244866,
},
["Superior Discolored Healing Potion"] = {
1244867,
},
["Minor Arcane Elixir"] = {
1245244,
},
["Elixir of Minor Force"] = {
1245249,
},
["Mining Skill"] = {
1245608,
},
["Herbalism Skill"] = {
1245609,
},
["Skinning Skill"] = {
1245610,
},
["Herbal Soil Poultice"] = {
1246026,
},
["Hunting Kobolds"] = {
1246031,
},
["Read Label"] = {
1247168,
},
["Stock Crate"] = {
1247426,
1247427,
1247428,
1247429,
1247430,
1247431,
1247432,
1247433,
1247434,
1247435,
1247436,
1247437,
1247438,
1247439,
1247440,
1247441,
1247442,
1247443,
1247446,
1247447,
1247448,
1247449,
1247450,
1247451,
1247452,
1247453,
1247454,
1247455,
1247456,
1247457,
},
["Open Letter"] = {
1247526,
1269670,
1269671,
1269673,
1269675,
},
["Nutritious Food"] = {
1248377,
1248378,
1248379,
1248380,
1248381,
1248382,
1248383,
1248384,
1248386,
1248387,
1248388,
1248389,
1248390,
1248391,
1248392,
1248393,
1248394,
1248395,
1248396,
1248397,
1248398,
1248399,
1248400,
1248401,
1248687,
1249500,
1249501,
1249502,
1249503,
1249504,
1249505,
1249506,
1249507,
1249508,
1249509,
1249510,
1249511,
1249512,
1249513,
1249514,
1249515,
1249516,
1249522,
1255415,
1294006,
1302066,
1319311,
},
["Enchant Bracer - Minor Intellect"] = {
1248458,
},
["Enchant Bracer - Minor Healing Power"] = {
1248459,
},
["Enchant Bracer - Lesser Agility"] = {
1248460,
},
["Twisted Nether Wand"] = {
1248461,
},
["Enchant Bracer - Lesser Healing Power"] = {
1248498,
},
["Enchant Bracer - Greater Agility"] = {
1248500,
},
["Lesser Eternal Wand"] = {
1248505,
},
["Dreambough Wand"] = {
1248509,
},
["Enchant 2H Weapon - Lesser Agility"] = {
1248510,
},
["Enchant 2H Weapon - Lesser Strength"] = {
1248511,
},
["Greater Eternal Wand"] = {
1248515,
},
["Enchant Gloves - Advanced Skinning"] = {
1248528,
},
["Enchant Bracer - Superior Agility"] = {
1248599,
},
["Enchant 2H Weapon - Mighty Spell Power"] = {
1248607,
},
["Enchant 2H Weapon - Mighty Healing Power"] = {
1248636,
},
["Enchant Gloves - Superior Strength"] = {
1248640,
},
["Enchant Gloves - Natural Power"] = {
1248645,
},
["Brilliant Wand"] = {
1248650,
},
["Enchant Bracer - Superior Intellect"] = {
1248661,
},
["Enchant Bracer - Superior Deflection"] = {
1248665,
},
["Enchant 2H Weapon - Strength"] = {
1248668,
},
["Destroy Seals"] = {
1248682,
},
["Glimmering Staff"] = {
1248703,
},
["Soulstaff"] = {
1248739,
},
["Orb of Mystic Insight"] = {
1248745,
},
["Orb of Souls"] = {
1248748,
},
["Mystic Mushroom"] = {
1248752,
},
["Tenets of the Silver Hand"] = {
1248754,
},
["Polished Driftwood Icon"] = {
1248755,
},
["Enchant Weapon - Insight"] = {
1248757,
},
["Enchant Weapon - Recovery"] = {
1248760,
},
["Enchant Weapon - Revelation"] = {
1248805,
},
["Talons of Wrath"] = {
1248974,
},
["Seal Cost Reduction"] = {
1249005,
},
["Libram of Invocation"] = {
1249006,
},
["Totem of Ancestral Protection"] = {
1249011,
1249015,
},
["Enchant Necklace - Strength"] = {
1249019,
},
["Enchant Necklace - Spell Power"] = {
1249057,
},
["Enchant Necklace - Healing Power"] = {
1249058,
},
["Enchant Necklace - Agility"] = {
1249059,
},
["Enchant Necklace - Deflection"] = {
1249060,
},
["Radiant Staff"] = {
1249061,
},
["Dreamstaff"] = {
1249064,
},
["Truesilver Conduit"] = {
1249069,
},
["Twisting Essence Jar"] = {
1249070,
},
["Enchant Chest - Absorption"] = {
1249071,
},
["Frozen Heart of the Mountain"] = {
1249107,
},
["Chthonic Power"] = {
1249110,
},
["Molten Heart of the Mountain"] = {
1249112,
},
["Molten Fury"] = {
1249113,
},
["Dormant Heart of the Mountain"] = {
1249114,
},
["Eternal Power"] = {
1249118,
},
["Idol of the Dream"] = {
1249128,
},
["Nutritious Drink"] = {
1249906,
1249914,
1249915,
1249916,
1249917,
1249918,
1249919,
1249920,
1249921,
1249922,
1249923,
1249924,
1249925,
},
["Peace Tea"] = {
1249957,
},
["Royal Tea"] = {
1249958,
},
["Root Tea"] = {
1249959,
},
["Triage Tea"] = {
1249960,
},
["Sunny Tea"] = {
1249961,
},
["Sage's Tea"] = {
1249962,
},
["Venomous Smoothie"] = {
1249963,
},
["Slimy Smoothie"] = {
1249964,
},
["Mrrggl Smrrthle"] = {
1249965,
},
["Calcified Smoothie"] = {
1249966,
},
["Spicy Smoothie"] = {
1249967,
},
["Wicked Smoothie"] = {
1249968,
},
["Summon Lashling"] = {
1250013,
1250014,
1250015,
1250016,
},
["Savory Stag Sliders"] = {
1250142,
},
["Soaring Pamplona"] = {
1250143,
},
["Bat Hachee"] = {
1250144,
},
["Savory Turtle Stew"] = {
1250145,
},
["Flank au Poivre"] = {
1250146,
},
["Bear Bruscitti"] = {
1250147,
},
["Steaming Stag Steak"] = {
1250148,
},
["Swiftstrike Steak"] = {
1250149,
},
["Raging Raptor Ribs"] = {
1250150,
},
["Bear Brisket"] = {
1250151,
},
["Prehistoric Pulled Raptor"] = {
1250152,
},
["Raptor Rouladen"] = {
1250153,
},
["Twice-Spiced Raptor Slice"] = {
1250154,
},
["Giant Scrambled Eggs"] = {
1250155,
},
["Tasty Raptor Bites"] = {
1250156,
},
["Breakfast Omelette"] = {
1250157,
},
["Clam Linguine"] = {
1250158,
},
["Revealing Draught"] = {
1250775,
1250887,
},
["Potion of Predatory Senses"] = {
1250776,
1250889,
},
["Elixir of Cunning"] = {
1250777,
1250918,
},
["Elixir of the Phalanx"] = {
1250778,
1250920,
},
["Minor Cleric's Elixir"] = {
1250779,
1250922,
},
["Lesser Cleric's Elixir"] = {
1250780,
1250924,
},
["Cleric's Elixir"] = {
1250781,
1250925,
},
["Greater Cleric's Elixir"] = {
1250782,
1250926,
},
["Elixir of Fortitude"] = {
1250783,
1250928,
},
["Elixir of Greater Fortitude"] = {
1250784,
1250931,
},
["Elixir of Wicked Regeneration"] = {
1250785,
1250932,
},
["Elixir of the Owl"] = {
1250786,
1250940,
},
["Elixir of Sages"] = {
1250787,
1250941,
},
["Minor Mageblood Elixir"] = {
1250788,
1250942,
},
["Lesser Mageblood Elixir"] = {
1250789,
1250944,
},
["Greater Mageblood Elixir"] = {
1250790,
1250948,
},
["Elixir of Nature Power"] = {
1250792,
1250972,
},
["Elixir of Minor Spirit"] = {
1250793,
1250974,
},
["Elixir of Lesser Spirit"] = {
1250794,
1250976,
},
["Elixir of Spirit"] = {
1250795,
1250978,
},
["Elixir of Greater Spirit"] = {
1250796,
1250979,
},
["Elixir of the Whale"] = {
1250797,
1250981,
},
["Elixir of Strength"] = {
1250798,
1250984,
},
["Elixir of Ferocity"] = {
1250799,
1250985,
},
["Elixir of the Grizzly"] = {
1250800,
1250986,
},
["Elixir of Lesser Intellect"] = {
1250801,
1250988,
},
["Elixir of Intellect"] = {
1250802,
1250989,
},
["Unstable Package"] = {
1251286,
},
["Grounded"] = {
1251692,
},
["Minor Spellblasting Potion"] = {
1251729,
1251919,
},
["Lesser Spellblasting Potion"] = {
1251730,
1251922,
},
["Spellblasting Potion"] = {
1251731,
1251923,
},
["Greater Spellblasting Potion"] = {
1251732,
1251924,
},
["Superior Spellblasting Potion"] = {
1251733,
1251931,
},
["Major Spellblasting Potion"] = {
1251734,
1251932,
},
["Minor Frenzy Potion"] = {
1251735,
1251933,
},
["Lesser Frenzy Potion"] = {
1251736,
1251935,
},
["Frenzy Potion"] = {
1251737,
1251936,
},
["Greater Frenzy Potion"] = {
1251738,
1251937,
},
["Superior Frenzy Potion"] = {
1251739,
1251938,
},
["Major Frenzy Potion"] = {
1251740,
1251940,
},
["Minor Mender's Potion"] = {
1251741,
1251942,
},
["Lesser Mender's Potion"] = {
1251742,
1251944,
},
["Mender's Potion"] = {
1251743,
1251945,
},
["Superior Mender's Potion"] = {
1251745,
1251947,
},
["Major Mender's Potion"] = {
1251747,
1251948,
},
["Potion of Venomous Blood"] = {
1251748,
},
["Caustic Smog Potion"] = {
1251749,
1252525,
},
["Disorienting Smog Potion"] = {
1251750,
1252544,
},
["Dragonfire Potion"] = {
1251751,
1252554,
},
["Potion of Elemental Purging"] = {
1251752,
1252558,
},
["Potion of Beast Slaying"] = {
1251753,
1252559,
},
["Venomous Blood"] = {
1251986,
},
["Gemmed Copper Boots"] = {
1252229,
},
["Strange Copper Boots"] = {
1252230,
},
["Glowing Copper Boots"] = {
1252231,
},
["Sterling Silver Boots"] = {
1252232,
},
["Sterling Silver Leggings"] = {
1252233,
},
["Sterling Silver Gauntlet"] = {
1252234,
},
["Sterling Silver Shoulders"] = {
1252235,
},
["Sterling Silver Breastplate"] = {
1252236,
},
["Veteran's Chain Shirt"] = {
1252237,
},
["Guard's Chain Shirt"] = {
1252238,
},
["Protector's Chain Shirt"] = {
1252239,
},
["Acolyte's Chain Shirt"] = {
1252240,
},
["Crusader's Chain Shirt"] = {
1252241,
},
["Veteran's Chain Leggings"] = {
1252242,
},
["Guard's Chain Leggings"] = {
1252243,
},
["Protector's Chain Leggings"] = {
1252244,
},
["Acolyte's Chain Leggings"] = {
1252245,
},
["Crusader's Chain Leggings"] = {
1252246,
},
["Veteran's Chain Helm"] = {
1252247,
},
["Guard's Chain Helm"] = {
1252248,
},
["Protector's Chain Helm"] = {
1252249,
},
["Acolyte's Chain Helm"] = {
1252250,
},
["Crusader's Chain Helm"] = {
1252251,
},
["Veteran's Boots"] = {
1252252,
},
["Guard's Boots"] = {
1252253,
},
["Protector's Boots"] = {
1252254,
},
["Acolyte's Boots"] = {
1252255,
},
["Crusader's Boots"] = {
1252256,
},
["Veteran's Gloves"] = {
1252257,
},
["Guard's Gloves"] = {
1252258,
},
["Protector's Gloves"] = {
1252259,
},
["Acolyte's Gloves"] = {
1252260,
},
["Crusader's Gloves"] = {
1252261,
},
["Veteran's Chain Belt"] = {
1252262,
},
["Guard's Chain Belt"] = {
1252263,
},
["Protector's Chain Belt"] = {
1252264,
},
["Acolyte's Chain Belt"] = {
1252265,
},
["Crusader's Chain Belt"] = {
1252266,
},
["Veteran's Silvered Chain Shirt"] = {
1252267,
},
["Guard's Silvered Chain Shirt"] = {
1252268,
},
["Protector's Silvered Chain Shirt"] = {
1252269,
},
["Acolyte's Silvered Chain Shirt"] = {
1252270,
},
["Crusader's Silvered Chain Shirt"] = {
1252271,
},
["Veteran's Silvered Chain Leggings"] = {
1252272,
},
["Guard's Silvered Chain Leggings"] = {
1252273,
},
["Protector's Silvered Chain Leggings"] = {
1252274,
},
["Acolyte's Silvered Chain Leggings"] = {
1252275,
},
["Crusader's Silvered Chain Leggings"] = {
1252276,
},
["Veteran's Silvered Chain Helm"] = {
1252277,
},
["Guard's Silvered Chain Helm"] = {
1252278,
},
["Protector's Silvered Chain Helm"] = {
1252279,
},
["Acolyte's Silvered Chain Helm"] = {
1252280,
},
["Crusader's Silvered Chain Helm"] = {
1252281,
},
["Hard Gold Cuirass"] = {
1252282,
},
["Hard Gold Boots"] = {
1252283,
},
["Hard Gold Bracers"] = {
1252284,
},
["Hard Gold Leggings"] = {
1252285,
},
["Hard Gold Coif"] = {
1252286,
},
["Hard Gold Gauntlet"] = {
1252287,
},
["Hard Gold Pauldrons"] = {
1252288,
},
["Shining Mithril Breastplate"] = {
1252289,
},
["Shining Mithril Pauldrons"] = {
1252290,
},
["Shining Mithril Boots"] = {
1252291,
},
["Shining Mithril Helm"] = {
1252292,
},
["Shining Mithril Pants"] = {
1252293,
},
["Shining Mithril Gauntlet"] = {
1252294,
},
["Officer's Boots"] = {
1252295,
},
["Sentinel's Boots"] = {
1252296,
},
["Warder's Boots"] = {
1252297,
},
["Prefect's Boots"] = {
1252298,
},
["Justicar's Boots"] = {
1252299,
},
["Officer's Gloves"] = {
1252300,
},
["Sentinel's Gloves"] = {
1252301,
},
["Warder's Gloves"] = {
1252302,
},
["Prefect's Gloves"] = {
1252303,
},
["Justicar's Gloves"] = {
1252304,
},
["Officer's Belt"] = {
1252305,
},
["Sentinel's Belt"] = {
1252306,
},
["Warder's Belt"] = {
1252307,
},
["Prefect's Belt"] = {
1252308,
},
["Justicar's Belt"] = {
1252309,
},
["Officer's Sabatons"] = {
1252310,
},
["Sentinel's Sabatons"] = {
1252311,
},
["Warder's Sabatons"] = {
1252312,
},
["Prefect's Sabatons"] = {
1252313,
},
["Justicar's Sabatons"] = {
1252314,
},
["Officer's Gauntlet"] = {
1252315,
},
["Sentinel's Gauntlet"] = {
1252316,
},
["Warder's Gauntlet"] = {
1252317,
},
["Prefect's Gauntlet"] = {
1252318,
},
["Justicar's Gauntlet"] = {
1252319,
},
["Officer's Waistguard"] = {
1252320,
},
["Sentinel's Waistguard"] = {
1252321,
},
["Warder's Waistguard"] = {
1252322,
},
["Prefect's Waistguard"] = {
1252323,
},
["Justicar's Waistguard"] = {
1252324,
},
["Officer's Pauldrons"] = {
1252325,
},
["Sentinel's Pauldrons"] = {
1252326,
},
["Warder's Pauldrons"] = {
1252327,
},
["Prefect's Pauldrons"] = {
1252328,
},
["Justicar's Pauldrons"] = {
1252329,
},
["Officer's Wristguards"] = {
1252330,
},
["Sentinel's Wristguards"] = {
1252331,
},
["Warder's Wristguards"] = {
1252332,
},
["Prefect's Wristguards"] = {
1252333,
},
["Justicar's Wristguards"] = {
1252334,
},
["Blessed Plate Pauldrons"] = {
1252335,
},
["Blessed Plate Boots"] = {
1252336,
},
["Blessed Plate Gauntlet"] = {
1252337,
},
["Imperial Plate Gauntlets"] = {
1252338,
},
["Blessed Plate Bracers"] = {
1252339,
},
["Blessed Plate Leggings"] = {
1252340,
},
["Blessed Plate Belt"] = {
1252341,
},
["Blessed Plate Helm"] = {
1252342,
},
["Blessed Plate Chest"] = {
1252343,
},
["Enriched Thorium Breastplate"] = {
1252344,
},
["Enriched Thorium Leggings"] = {
1252345,
},
["Enriched Thorium Helm"] = {
1252346,
},
["Champion's Legplates"] = {
1252347,
},
["Stalwart Helm"] = {
1252348,
},
["Martyr's Legplates"] = {
1252349,
},
["Breastplate of Salvation"] = {
1252350,
},
["Brass Knuckles"] = {
1252351,
},
["Bronze Dory"] = {
1252352,
},
["Iron Fists"] = {
1252353,
},
["Steel Spear"] = {
1252354,
},
["Iron Morningstar"] = {
1252355,
},
["Mithril Shortsword"] = {
1252356,
},
["Mithril Warhammer"] = {
1252357,
},
["Mithril Claws"] = {
1252358,
},
["Mithril Claymore"] = {
1252359,
},
["Mithril Stiletto"] = {
1252360,
},
["Charged Mithril Battleaxe"] = {
1252361,
},
["Thorium Greatmace"] = {
1252362,
},
["Thorium Cestus"] = {
1252363,
},
["Thorium Poleaxe"] = {
1252364,
},
["Bold Dirk"] = {
1252365,
},
["Stormcarver"] = {
1252366,
},
["Bagh Nakh"] = {
1252367,
},
["Legionite Glaive"] = {
1252368,
},
["Savory Whimsyfin Delight"] = {
1252566,
1252576,
},
["Place Head Scratcher Lure"] = {
1253108,
},
["Armor +16, Attack Power +4"] = {
1254740,
},
["Armor +16, Spell Power +2"] = {
1254742,
},
["Armor +24, Stamina +3"] = {
1254747,
},
["Forceful Heavy Armor Kit"] = {
1254748,
1255095,
},
["Mystic Heavy Armor Kit"] = {
1254750,
1255096,
},
["Armor +32, Stamina +4"] = {
1254766,
},
["Mystic Thick Armor Kit"] = {
1254767,
1255074,
},
["Forceful Thick Armor Kit"] = {
1254768,
1255073,
},
["Mystic Rugged Armor Kit"] = {
1254770,
1254966,
},
["Armor +40, Stamina +5"] = {
1254771,
},
["Forceful Rugged Armor Kit"] = {
1254772,
1254965,
},
["Pristine Scorpid Leggings"] = {
1254967,
},
["Black Dragonscale Helm"] = {
1254968,
},
["Blue Dragonscale Helm"] = {
1254969,
},
["Red Dragonscale Leggings"] = {
1254970,
},
["Charged Scorpid Boots"] = {
1254971,
},
["Supple Scorpid Sabatons"] = {
1254972,
},
["Charged Scorpid Leggings"] = {
1254973,
},
["Supple Scorpid Vest"] = {
1254974,
},
["Charged Scorpid Vest"] = {
1254975,
},
["Supple Scorpid Helm"] = {
1254976,
},
["Charged Scorpid Gauntlets"] = {
1254977,
},
["Supple Scorpid Belt"] = {
1254978,
},
["Heavy Scorpid Boots"] = {
1254979,
},
["Charged Scorpid Bracers"] = {
1254980,
},
["Supple Scorpid Shoulders"] = {
1254981,
},
["Mender's Mail Belt"] = {
1254982,
},
["Skirmisher's Mail Belt"] = {
1254983,
},
["Skycaller's Mail Belt"] = {
1254984,
},
["Stalker's Mail Belt"] = {
1254985,
},
["Mender's Mail Gauntlets"] = {
1254986,
},
["Skirmisher's Mail Gauntlets"] = {
1254987,
},
["Skycaller's Mail Gauntlets"] = {
1254988,
},
["Stalker's Mail Gauntlets"] = {
1254989,
},
["Charged Scorpid Shoulders"] = {
1254990,
},
["Supple Scorpid Bracers"] = {
1254991,
},
["Charged Scorpid Helm"] = {
1254992,
},
["Supple Scorpid Leggings"] = {
1254993,
},
["Mender's Mail Sabatons"] = {
1254994,
},
["Skirmisher's Mail Sabatons"] = {
1254995,
},
["Skycaller's Mail Sabatons"] = {
1254996,
},
["Stalker's Mail Sabatons"] = {
1254997,
},
["Charged Scorpid Belt"] = {
1254998,
},
["Supple Scorpid Boots"] = {
1254999,
},
["Mender's Mail Bracers"] = {
1255000,
},
["Skirmisher's Mail Bracers"] = {
1255001,
},
["Skycaller's Mail Bracers"] = {
1255002,
},
["Stalker's Mail Bracers"] = {
1255003,
},
["Mender's Mail Shoulders"] = {
1255004,
},
["Skirmisher's Mail Shoulders"] = {
1255005,
},
["Skycaller's Mail Shoulders"] = {
1255006,
},
["Stalker's Mail Shoulders"] = {
1255007,
},
["Mender's Mail Boots"] = {
1255008,
},
["Skirmisher's Mail Boots"] = {
1255009,
},
["Skycaller's Mail Boots"] = {
1255010,
},
["Stalker's Mail Boots"] = {
1255011,
},
["Ironfeather Leggings"] = {
1255012,
},
["Warbear Helm"] = {
1255013,
},
["Timbermaw Tunic"] = {
1255014,
},
["Dawn Armor"] = {
1255015,
},
["Living Crown"] = {
1255016,
},
["Blue Suede Hat"] = {
1255017,
},
["Tooled Leather Pants"] = {
1255018,
},
["Blue Suede Bracers"] = {
1255019,
},
["Tooled Leather Epaulets"] = {
1255020,
},
["Blue Suede Belt"] = {
1255021,
},
["Tooled Leather Bracers"] = {
1255022,
},
["Wicked Leather Shoulders"] = {
1255023,
},
["Blue Suede Armor"] = {
1255024,
},
["Tooled Leather Crown"] = {
1255025,
},
["Blue Suede Shoulders"] = {
1255026,
},
["Tooled Leather Gauntlets"] = {
1255027,
},
["Wicked Leather Boots"] = {
1255028,
},
["Blue Suede Pants"] = {
1255029,
},
["Tooled Leather Armor"] = {
1255030,
},
["Mender's Leather Waistguard"] = {
1255031,
},
["Skycaller's Leather Waistguard"] = {
1255032,
},
["Warden's Leather Waistguard"] = {
1255033,
},
["Skulker's Leather Waistguard"] = {
1255034,
},
["Prowler's Leather Waistguard"] = {
1255035,
},
["Mender's Leather Gauntlets"] = {
1255036,
},
["Skycaller's Leather Gauntlets"] = {
1255037,
},
["Warden's Leather Gauntlets"] = {
1255038,
},
["Skulker's Leather Gauntlets"] = {
1255039,
},
["Prowler's Leather Gauntlets"] = {
1255040,
},
["Blue Suede Gloves"] = {
1255041,
},
["Tooled Leather Boots"] = {
1255042,
},
["Mender's Leather Boots"] = {
1255043,
},
["Skycaller's Leather Boots"] = {
1255044,
},
["Warden's Leather Boots"] = {
1255045,
},
["Skulker's Leather Boots"] = {
1255046,
},
["Prowler's Leather Boots"] = {
1255047,
},
["Blue Suede Shoes"] = {
1255048,
},
["Tooled Leather Belt"] = {
1255049,
},
["Mender's Leather Bracers"] = {
1255050,
},
["Skycaller's Leather Bracers"] = {
1255051,
},
["Warden's Leather Bracers"] = {
1255052,
},
["Skulker's Leather Bracers"] = {
1255053,
},
["Prowler's Leather Bracers"] = {
1255054,
},
["Mender's Leather Shoulders"] = {
1255055,
},
["Skycaller's Leather Shoulders"] = {
1255056,
},
["Warden's Leather Shoulders"] = {
1255057,
},
["Skulker's Leather Shoulders"] = {
1255058,
},
["Prowler's Leather Shoulders"] = {
1255059,
},
["Mender's Leather Shoes"] = {
1255060,
},
["Skycaller's Leather Shoes"] = {
1255061,
},
["Warden's Leather Shoes"] = {
1255062,
},
["Skulker's Leather Shoes"] = {
1255063,
},
["Prowler's Leather Shoes"] = {
1255064,
},
["Mender's Leather Gloves"] = {
1255065,
},
["Skycaller's Leather Gloves"] = {
1255066,
},
["Skirmisher's Leather Gloves"] = {
1255067,
},
["Warden's Leather Gloves"] = {
1255068,
},
["Stalker's Leather Gloves"] = {
1255069,
},
["Skulker's Leather Gloves"] = {
1255070,
},
["Prowler's Leather Gloves"] = {
1255071,
},
["Mender's Leather Belt"] = {
1255075,
},
["Skycaller's Leather Belt"] = {
1255076,
},
["Skirmisher's Leather Belt"] = {
1255077,
},
["Warden's Leather Belt"] = {
1255078,
},
["Stalker's Leather Belt"] = {
1255079,
},
["Skulker's Leather Belt"] = {
1255080,
},
["Prowler's Leather Belt"] = {
1255081,
},
["Wisdom's Leather Leggings"] = {
1255082,
},
["Stormrider's Leather Kilt"] = {
1255083,
},
["Totemic Leather Leggings"] = {
1255084,
},
["Defender's Leather Kilt"] = {
1255085,
},
["Trapper's Leather Legguards"] = {
1255086,
},
["Brawler's Leather Legguards"] = {
1255087,
},
["Wisdom's Leather Helm"] = {
1255088,
},
["Stormrider's Leather Helm"] = {
1255089,
},
["Totemic Leather Helm"] = {
1255090,
},
["Defender's Leather Helm"] = {
1255091,
},
["Trapper's Leather Helm"] = {
1255092,
},
["Brawler's Leather Helm"] = {
1255093,
},
["Wisdom's Leather Tunic"] = {
1255097,
},
["Stormrider's Leather Tunic"] = {
1255098,
},
["Totemic Leather Tunic"] = {
1255099,
},
["Defender's Leather Tunic"] = {
1255100,
},
["Trapper's Leather Tunic"] = {
1255101,
},
["Brawler's Leather Tunic"] = {
1255102,
},
["Hillman's Leather Boots"] = {
1255103,
},
["Wisdom's Leather Hood"] = {
1255104,
},
["Stormrider's Leather Hood"] = {
1255105,
},
["Totemic Leather Hood"] = {
1255106,
},
["Defender's Leather Hood"] = {
1255107,
},
["Trapper's Leather Hood"] = {
1255108,
},
["Brawler's Leather Hood"] = {
1255109,
},
["Wisdom's Leather Pants"] = {
1255110,
},
["Stormrider's Leather Pants"] = {
1255111,
},
["Totemic Leather Pants"] = {
1255112,
},
["Defender's Leather Pants"] = {
1255113,
},
["Trapper's Leather Pants"] = {
1255114,
},
["Brawler's Leather Pants"] = {
1255115,
},
["Wisdom's Leather Boots"] = {
1255116,
},
["Stormrider's Leather Boots"] = {
1255117,
},
["Totemic Leather Boots"] = {
1255118,
},
["Defender's Leather Boots"] = {
1255119,
},
["Trapper's Leather Boots"] = {
1255120,
},
["Brawler's Leather Boots"] = {
1255121,
},
["Forceful Medium Armor Kit"] = {
1255123,
},
["Mystic Medium Armor Kit"] = {
1255124,
},
["Wisdom's Leather Gloves"] = {
1255125,
},
["Stormrider's Leather Gloves"] = {
1255126,
},
["Totemic Leather Gloves"] = {
1255127,
},
["Defender's Leather Gloves"] = {
1255128,
},
["Trapper's Leather Gloves"] = {
1255129,
},
["Brawler's Leather Gloves"] = {
1255130,
},
["Wisdom's Leather Armor"] = {
1255131,
},
["Stormrider's Leather Armor"] = {
1255132,
},
["Totemic Leather Armor"] = {
1255133,
},
["Defender's Leather Armor"] = {
1255134,
},
["Trapper's Leather Armor"] = {
1255135,
},
["Brawler's Leather Armor"] = {
1255136,
},
["Wisdom's Leather Belt"] = {
1255137,
},
["Stormrider's Leather Belt"] = {
1255138,
},
["Totemic Leather Belt"] = {
1255139,
},
["Defender's Leather Belt"] = {
1255140,
},
["Trapper's Leather Belt"] = {
1255141,
},
["Brawler's Leather Belt"] = {
1255142,
},
["Moonglow Boots"] = {
1255143,
},
["Murloc Scale Shoes"] = {
1255144,
},
["Dark Leather Boots"] = {
1255145,
},
["Black Whelp Slippers"] = {
1255146,
},
["Cleansing Stew"] = {
1255241,
},
["Ear Irritant"] = {
1255924,
},
["Cool Heat"] = {
1255935,
},
["Miniature Morphologic Mimic Encabulate"] = {
1255936,
},
["Summon Wimdy"] = {
1256151,
},
["Smack Flutterfly"] = {
1257010,
},
["Linen Reagent Bag"] = {
1257013,
},
["Woolen Reagent Bag"] = {
1257017,
},
["Novice Arcanist's Sash"] = {
1257368,
},
["Novice Ardent's Sash"] = {
1257369,
},
["Pristine Boots"] = {
1257370,
},
["Silky Boots"] = {
1257371,
},
["Flame Boots"] = {
1257372,
},
["Shadow Boots"] = {
1257373,
},
["Pearly Boots"] = {
1257374,
},
["Shining Boots"] = {
1257375,
},
["Filigreed Pristine Gown"] = {
1257376,
},
["Filigreed Silky Gown"] = {
1257377,
},
["Filigreed Flame Gown"] = {
1257378,
},
["Filigreed Shadow Gown"] = {
1257379,
},
["Filigreed Pearly Gown"] = {
1257380,
},
["Filigreed Shining Gown"] = {
1257381,
},
["Pristine Gloves"] = {
1257382,
},
["Silky Gloves"] = {
1257383,
},
["Flame Gloves"] = {
1257384,
},
["Shadow Gloves"] = {
1257385,
},
["Pearly Gloves"] = {
1257386,
},
["Shining Gloves"] = {
1257387,
},
["Pristine Sash"] = {
1257388,
},
["Silky Sash"] = {
1257389,
},
["Flame Sash"] = {
1257390,
},
["Shadow Sash"] = {
1257391,
},
["Pearly Sash"] = {
1257392,
},
["Shining Sash"] = {
1257393,
},
["Filigreed Pristine Leggings"] = {
1257394,
},
["Filigreed Silky Leggings"] = {
1257395,
},
["Filigreed Flame Leggings"] = {
1257396,
},
["Filigreed Shadow Leggings"] = {
1257397,
},
["Filigreed Pearly Leggings"] = {
1257398,
},
["Filigreed Shining Leggings"] = {
1257399,
},
["Pristine Circlet"] = {
1257400,
},
["Silky Circlet"] = {
1257401,
},
["Flame Circlet"] = {
1257402,
},
["Shadow Circlet"] = {
1257403,
},
["Pearly Circlet"] = {
1257404,
},
["Shining Circlet"] = {
1257405,
},
["Pristine Gown"] = {
1257406,
},
["Silky Gown"] = {
1257407,
},
["Flame Gown"] = {
1257408,
},
["Shadow Gown"] = {
1257409,
},
["Pearly Gown"] = {
1257410,
},
["Shining Gown"] = {
1257411,
},
["Silk Reagent Bag"] = {
1257412,
},
["Filigreed Pristine Circlet"] = {
1257413,
},
["Filigreed Silky Circlet"] = {
1257414,
},
["Filigreed Flame Circlet"] = {
1257415,
},
["Filigreed Shadow Circlet"] = {
1257416,
},
["Filigreed Pearly Circlet"] = {
1257417,
},
["Filigreed Shining Circlet"] = {
1257418,
},
["Pristine Leggings"] = {
1257419,
},
["Silky Leggings"] = {
1257420,
},
["Flame Leggings"] = {
1257421,
},
["Shadow Leggings"] = {
1257422,
},
["Pearly Leggings"] = {
1257423,
},
["Shining Leggings"] = {
1257424,
},
["Earthen Leggings"] = {
1257425,
},
["Gilded Slippers"] = {
1257426,
},
["Frothing Slippers"] = {
1257427,
},
["Fiery Slippers"] = {
1257428,
},
["Black Slippers"] = {
1257429,
},
["Golden Slippers"] = {
1257430,
},
["Radiant Slippers"] = {
1257431,
},
["Earthen Silk Slippers"] = {
1257432,
},
["Earthen Silk Hood"] = {
1257433,
},
["Earthen Silk Gloves"] = {
1257434,
},
["Earthen Silk Cuffs"] = {
1257435,
},
["Gilded Handwraps"] = {
1257436,
},
["Frothing Handwraps"] = {
1257437,
},
["Fiery Handwraps"] = {
1257438,
},
["Black Handwraps"] = {
1257439,
},
["Golden Handwraps"] = {
1257440,
},
["Radiant Handwraps"] = {
1257441,
},
["Earthen Silk Shoulders"] = {
1257442,
},
["Mageweave Reagent Bag"] = {
1257443,
},
["Gilded Cord"] = {
1257444,
},
["Frothing Cord"] = {
1257445,
},
["Fiery Cord"] = {
1257446,
},
["Black Cord"] = {
1257447,
},
["Golden Cord"] = {
1257448,
},
["Radiant Cord"] = {
1257449,
},
["Nethergeld Shoulders"] = {
1257450,
},
["Netherfroth Shoulders"] = {
1257451,
},
["Netherflame Shoulders"] = {
1257452,
},
["Netherpearl Shoulders"] = {
1257453,
},
["Nethershine Shoulders"] = {
1257454,
},
["Netherlight Shoulders"] = {
1257455,
},
["Nethergeld Cuffs"] = {
1257456,
},
["Netherfroth Cuffs"] = {
1257457,
},
["Netherflame Cuffs"] = {
1257458,
},
["Netherpearl Cuffs"] = {
1257459,
},
["Nethershine Cuffs"] = {
1257460,
},
["Netherlight Cuffs"] = {
1257461,
},
["Ghostweave Cord"] = {
1257462,
},
["Earthenweave Gloves"] = {
1257463,
},
["Earthenweave Cord"] = {
1257464,
},
["Runecloth Reagent Bag"] = {
1257465,
},
["Gilded Waistcord"] = {
1257466,
},
["Frothing Waistcord"] = {
1257467,
},
["Fiery Waistcord"] = {
1257468,
},
["Black Waistcord"] = {
1257469,
},
["Golden Waistcord"] = {
1257470,
},
["Radiant Waistcord"] = {
1257471,
},
["Earthenweave Boots"] = {
1257472,
},
["Gilded Gloves"] = {
1257473,
},
["Frothing Gloves"] = {
1257474,
},
["Fiery Gloves"] = {
1257475,
},
["Black Gloves"] = {
1257476,
},
["Golden Gloves"] = {
1257477,
},
["Gilded Sandals"] = {
1257479,
},
["Frothing Sandals"] = {
1257480,
},
["Fiery Sandals"] = {
1257481,
},
["Black Sandals"] = {
1257482,
},
["Golden Sandals"] = {
1257483,
},
["Radiant Sandals"] = {
1257484,
},
["Earthenweave Mantle"] = {
1257485,
},
["Earthenweave Vest"] = {
1257486,
},
["Runecloth Cuffs"] = {
1257487,
},
["Earthenweave Leggings"] = {
1257488,
},
["Ghostweave Mantle"] = {
1257489,
},
["Ghostweave Boots"] = {
1257490,
},
["Earthenweave Cuffs"] = {
1257491,
},
["Mooncloth Reagent Bag"] = {
1257492,
},
["Ghostweave Hood"] = {
1257493,
},
["Earthenweave Crown"] = {
1257494,
},
["Bottomless Reagent Bag"] = {
1257495,
},
["Take Water Sample"] = {
1258773,
},
["Necromancy"] = {
1258812,
1302108,
},
["Place Explosives"] = {
1258822,
},
["Infusion of Wind"] = {
1259231,
},
["Potent Anti-Venom"] = {
1259326,
1259341,
},
["Simple Poultice"] = {
1259330,
},
["Clever Poultice"] = {
1259332,
1259343,
},
["Superior Poultice"] = {
1259333,
1259344,
},
["Powerful Poultice"] = {
1259334,
1259345,
},
["Woolen Tourniquet"] = {
1259335,
},
["Leather Tourniquet"] = {
1259336,
1259348,
},
["Surgical Tourniquet"] = {
1259337,
1259349,
},
["Create Draenethyst Staff"] = {
1259904,
},
["Dispel Curse"] = {
1260031,
},
["Raise Khan"] = {
1261692,
},
["Rock Garden"] = {
1262975,
1307386,
},
["Cookie's Feast"] = {
1262978,
1307257,
},
["Greenhouse"] = {
1262980,
1307248,
},
["Trapper's Workbench"] = {
1262982,
1307397,
},
["Fishing Rack"] = {
1262990,
1307247,
},
["Toxin Study"] = {
1262996,
1307396,
},
["Fishing Hut"] = {
1262998,
1307246,
},
["Plague Doctor's Laboratory"] = {
1263001,
1307265,
},
["Fermenter"] = {
1263005,
1307242,
},
["Tanning Rack"] = {
1263031,
1307395,
},
["Spinning Wheel"] = {
1263032,
1307393,
},
["Repair Bot"] = {
1263034,
1307385,
},
["Arcane Salvager"] = {
1263056,
1307223,
},
["Iron Oven"] = {
1263067,
1307226,
},
["Seed Hybridizer"] = {
1263070,
1307387,
},
["Molten Foundry"] = {
1263071,
1307264,
},
["Master Forge"] = {
1263073,
1307261,
},
["Alchemy Laboratory"] = {
1263078,
1307172,
},
["Sewing Machine"] = {
1263079,
1307391,
},
["Loom"] = {
1263080,
1307255,
},
["Arcane Forge"] = {
1263082,
1307176,
},
["Anarchist's Workbench"] = {
1263083,
1307174,
},
["Dispel Failed Ritual"] = {
1263770,
},
["Dispel Barrier"] = {
1264887,
},
["Fishing Hat Lure"] = {
1265220,
},
["Deep-Sea Waders"] = {
1265304,
},
["Ancient Power"] = {
1318159,
},
["Extinguish Woodwyrd"] = {
1265776,
},
["Create Bouquet"] = {
1265886,
},
["Restore Journal Page"] = {
1266339,
},
["SAF-T Tabs"] = {
1266893,
},
["SAF-T Dynamite"] = {
1266905,
1269155,
},
["SAF-T Copper Bomb"] = {
1266906,
1269161,
},
["EZ-Thro Wrap"] = {
1266907,
},
["EZ-Thro Copper Bomb XL"] = {
1266908,
1269192,
},
["No Slip SAF-T Padding"] = {
1266909,
},
["SAF-T Bronze Bomb"] = {
1266910,
1269216,
},
["SAF-T Jumbo Dynamite"] = {
1266911,
1269264,
},
["SAF-T Bell"] = {
1266912,
},
["Shafety Sheep"] = {
1266913,
1269265,
},
["EZ-Thro Fireproof Fuse"] = {
1266914,
},
["EZ-Thro Bronze Mortar"] = {
1266915,
1269268,
},
["EZ-Thro Grenade"] = {
1266916,
1269270,
},
["SAF-T Casing"] = {
1266917,
},
["SAF-T Bomb"] = {
1266918,
1269272,
},
["Emergency Field Cloak"] = {
1266919,
},
["Compact Critter Carrier"] = {
1266920,
1318024,
},
["EZ-Thro Tru-Trigger"] = {
1266921,
},
["Tru-Trigger Frag Bomb"] = {
1266922,
1269278,
},
["SAF-T Disposable Parachute"] = {
1266923,
},
["Gnomish Army Knife"] = {
1266924,
},
["Loot-A-Rang"] = {
1266925,
1271485,
},
["SAF-T Tube"] = {
1266926,
},
["SAF-T Clever Dynamite"] = {
1266927,
1269282,
},
["EZ-Thro Shell"] = {
1266928,
},
["EZ-Thro Thorium Grenade"] = {
1266929,
1269330,
},
["EZ-Thro Dark Bomb"] = {
1266930,
1269334,
},
["EZ-Thro Mana Bomb"] = {
1266931,
1269337,
},
["EZ-Thro Field Transporter: Gadgetzan"] = {
1266932,
},
["SAF-T Emergency Ripper: Everlook"] = {
1266933,
},
["EZ and SAF Field Transporter: Mt. Hyjal"] = {
1266934,
},
["Ultrasafe Rechargeable Battery"] = {
1266935,
1270940,
},
["Dimensional Transporter - Mt. Hyjal"] = {
1266936,
},
["Gnomish Poultryizer"] = {
1266937,
},
["Ultralight Goblin Glider"] = {
1266938,
},
["Gnomish Weather Machine"] = {
1266939,
},
["Stealthman 52"] = {
1266940,
},
["SAF-T Nitro Boosts"] = {
1266941,
},
["EZ-Thro Magnetic Displacer"] = {
1266942,
},
["SAF-T Teleport"] = {
1266943,
},
["Mount Hyjal Transporter"] = {
1269339,
},
["Ketharas' Hyjal Stew"] = {
1269354,
},
["Store Quill"] = {
1269577,
1269580,
},
["Forge Delivery Receipt"] = {
1269600,
},
["Clever Shapeshifter"] = {
1270470,
},
["Flame Charged"] = {
1270478,
},
["Thicker Hide"] = {
1270490,
},
["Totem Affinity"] = {
1270492,
},
["Critter Cookie"] = {
1270632,
},
["Skywall Souffle"] = {
1270633,
},
["Pincer Bites"] = {
1270635,
},
["Poultryizer"] = {
1270941,
},
["(DNT) Linken' Boots of Iron"] = {
1289404,
},
["Gliding on Air"] = {
1271049,
},
["Tame Vuldren"] = {
1271103,
},
["Stealth Field"] = {
1271266,
},
["Forge Craftsman's Writ"] = {
1271421,
},
["Forge Journeyman Writ"] = {
1271422,
},
["Forge Expert Writ"] = {
1271423,
},
["Hearty Stew"] = {
1273312,
},
["Green Skeletal Horse"] = {
1277329,
},
["Dark Skeletal Horse"] = {
1277330,
},
["Purple Skeletal Horse"] = {
1277336,
},
["Plant Seed"] = {
1277808,
},
["Burying"] = {
1277874,
},
["Remove Protection"] = {
1279523,
},
["Tame Crawler"] = {
1280003,
},
["Tame Galestrider"] = {
1280046,
},
["Fox-Catching Net"] = {
1280481,
},
["Summon Musical Gustjumper"] = {
1281641,
},
["Searing Wound"] = {
1282482,
},
["Blazewind Blast"] = {
1282503,
},
["Plant Charge"] = {
1282576,
},
["Unlock Chest"] = {
1282662,
},
["Serving Meat"] = {
1282775,
},
["Cleansing Ritual"] = {
1282953,
},
["Capture Twilight Thrall"] = {
1283133,
},
["Set Bait"] = {
1283137,
},
["Journeyman Campfire"] = {
1283400,
1307252,
},
["Summon Uber Diablo"] = {
1283932,
},
["Sprinkle Concoction"] = {
1284035,
1284701,
},
["Mod Speed 05"] = {
1284734,
},
["Swift Empyrean Galestrider"] = {
1286011,
},
["Swift Regal Galestrider"] = {
1286021,
},
["Swift Stormy Galestrider"] = {
1286022,
},
["Empyrean Galestrider"] = {
1286024,
},
["Regal Galestrider"] = {
1286025,
},
["Stormy Galestrider"] = {
1286026,
},
["Summon Snowy Wolf Pup"] = {
1286629,
},
["Centaur Banner Deployment Device"] = {
1286792,
},
["Hoof-Shaped Foot Pedal"] = {
1286796,
1286814,
},
["Deploy Centaur Banner"] = {
1286800,
},
["Collect Hot Springs Water"] = {
1286953,
},
["Toss Enchanted Seeds"] = {
1287099,
},
["Placing Candle"] = {
1287321,
},
["Place Sacred Stag Bundle"] = {
1287327,
},
["Stolen Power"] = {
1287561,
1318002,
1318003,
1318004,
},
["Monkey Business"] = {
1287571,
},
["Authority"] = {
1287704,
1317999,
1318000,
1318001,
},
["Eye of the Beast"] = {
1287840,
},
["Bastion of Tyranny"] = {
1287842,
},
["Beacon of Moonlight"] = {
1287963,
},
["Orcish Tradeskill Signpost"] = {
1288237,
},
["Dwarven Tradeskill Signpost"] = {
1288261,
},
["Add Sign"] = {
1288298,
},
["Sign Form"] = {
1288322,
},
["Redeem Certification"] = {
1289195,
1289196,
1289197,
1289198,
1289199,
1289200,
},
["Fletching Wood Bundle"] = {
1289210,
},
["Makeshift Stickin' Spear"] = {
1289248,
},
["Ensemble: Shen'dorei Magister's Garb"] = {
1289402,
},
["Ensemble: Shen'dorei Peacekeeper's Garb"] = {
1289407,
},
["Ensemble: Shen'dorei Skyseer's Garb"] = {
1289417,
},
["Ensemble: Al'Aketh Zealot's Garb"] = {
1289419,
},
["Explorers' League Drawing Kit"] = {
1289422,
},
["Tallstrider Call"] = {
1289490,
},
["Gift of Galloping"] = {
1289654,
},
["Power Sap"] = {
1289714,
},
["Swat Paletusk"] = {
1289718,
},
["Repair and Recharge Pylon"] = {
1289727,
},
["Phantasmal Blade"] = {
1289866,
},
["Summon Child of By'zaali"] = {
1290131,
},
["Apply Bandage"] = {
1290242,
},
["Darkspear Islands Iron Ration"] = {
1290859,
},
["Darkspear Islands Field Ration"] = {
1290860,
},
["Darkspear Islands Enriched Ration"] = {
1290861,
},
["Shifting Power Cooldown Reduction"] = {
1291059,
},
["Increased Enrage Rage"] = {
1291060,
},
["Increased Insect Swarm Duration"] = {
1291061,
},
["Swiftmend Cooldown Reduction"] = {
1291075,
1306488,
},
["Reduced Healing Wave Cost"] = {
1291076,
},
["Increased Flame Shock Duration"] = {
1291077,
},
["Lightning Bolt Can Activate Maelstrom Weapon"] = {
1291078,
},
["Swift Judgement Cooldown Reduction"] = {
1291083,
},
["Judgement Increased Damage"] = {
1291086,
},
["Holy Light Mana Cost Reduction"] = {
1291089,
},
["Damage Sigmoid"] = {
1291097,
},
["Analyzing Weaknesses"] = {
1291101,
},
["Stabilized"] = {
1291105,
},
["Expert Campfire"] = {
1291341,
1307237,
},
["Scrap Item"] = {
1293242,
},
["Gather Toxin"] = {
1291549,
},
["Sear"] = {
1291568,
},
["Firebelch"] = {
1291686,
},
["Toxic Sporidium"] = {
1291698,
},
["-25% Movement Speed"] = {
1291748,
},
["Swimming Speed 33%"] = {
1291749,
},
["Escape Root"] = {
1291758,
},
["Skum's Bucket"] = {
1291782,
},
["Slicing"] = {
1291896,
},
["Gold-plated"] = {
1291906,
},
["Improved Smelting 01"] = {
1291915,
},
["Improved Pick Pocket and Distract 01"] = {
1291987,
},
["Tenderized"] = {
1292008,
},
["Staff of Westfall"] = {
1292011,
},
["Bag of Ashen Warlock Bones"] = {
1292052,
},
["Lord of Shadowfang Keep"] = {
1292121,
},
["Slimy Pinecone"] = {
1292139,
},
["Stealth Detection 05"] = {
1292149,
},
["Safe Fall 05"] = {
1292150,
},
["Gloomshroud"] = {
1292160,
},
["Resist Silence 04"] = {
1292222,
},
["Worgenbane"] = {
1292252,
},
["Resist Disorient 07"] = {
1292268,
},
["Prepare Fish"] = {
1292332,
},
["Summit Sentry"] = {
1292497,
},
["Ancestry Warding"] = {
1292532,
},
["Reduce Mechanic Duration - Snare/Root 10"] = {
1292546,
},
["Resist Fear 04"] = {
1292574,
},
["Nightskulker"] = {
1292575,
},
["Lockpicking 04"] = {
1292581,
},
["Debt Collection"] = {
1292594,
},
["Pierce Heart"] = {
1292647,
},
["Resist Sleep 05"] = {
1292652,
},
["Spiked Shell"] = {
1292670,
},
["Cursed Murloc Eye"] = {
1292674,
},
["Increase Threat All 01"] = {
1292683,
},
["Increase Threat All 02"] = {
1292684,
},
["Spell Damage Reduction 05"] = {
1292692,
},
["Memory of the Mist"] = {
1292804,
},
["Grovekeeper Trousers"] = {
1292920,
},
["Grovekeeper Grips"] = {
1292921,
},
["Grovekeeper Shoulderpads"] = {
1292923,
},
["Grovekeeper Stompers"] = {
1292924,
},
["Grovekeeper Kilt"] = {
1292925,
},
["Grovekeeper Mitts"] = {
1292926,
},
["Grovekeeper Mantle"] = {
1292927,
},
["Grovekeeper Sandals"] = {
1292928,
},
["Grovekeeper Legguards"] = {
1292929,
},
["Grovekeeper Handguards"] = {
1292930,
},
["Grovekeeper Pauldrons"] = {
1292931,
},
["Grovekeeper Boots"] = {
1292932,
},
["Grovekeeper Leggings"] = {
1292933,
},
["Grovekeeper Gauntlets"] = {
1292934,
},
["Grovekeeper Spaulders"] = {
1292935,
},
["Grovekeeper Treads"] = {
1292936,
},
["Wildstalker's Legguards"] = {
1292937,
},
["Wildstalker's Gauntlets"] = {
1292938,
},
["Wildstalker's Spaulders"] = {
1292939,
},
["Wildstalker's Greaves"] = {
1292940,
},
["Manaflare Pants"] = {
1292941,
},
["Manaflare Gloves"] = {
1292942,
},
["Manaflare Mantle"] = {
1292943,
},
["Manaflare Boots"] = {
1292944,
},
["Justice Leggings"] = {
1292945,
},
["Justice Gauntlets"] = {
1292946,
},
["Justice Spaulders"] = {
1292947,
},
["Justice Greaves"] = {
1292948,
},
["Justice Legplates"] = {
1292949,
},
["Justice Gloves"] = {
1292950,
},
["Justice Epaulets"] = {
1292951,
},
["Justice Treads"] = {
1292952,
},
["Justice Legguards"] = {
1292953,
},
["Justice Handguards"] = {
1292954,
},
["Justice Pauldrons"] = {
1292955,
},
["Justice Sabatons"] = {
1292956,
},
["Pants of Conviction"] = {
1292957,
},
["Gloves of Conviction"] = {
1292958,
},
["Mantle of Conviction"] = {
1292959,
},
["Treads of Conviction"] = {
1292960,
},
["Leggings of Conviction"] = {
1292961,
},
["Handguards of Conviction"] = {
1292962,
},
["Pauldrons of Conviction"] = {
1292963,
},
["Boots of Conviction"] = {
1292964,
},
["Grimstitch Pants"] = {
1292965,
},
["Grimstitch Gloves"] = {
1292966,
},
["Grimstitch Spaulders"] = {
1292967,
},
["Grimstitch Boots"] = {
1292968,
},
["Spiritcaller Leggings"] = {
1292969,
},
["Spiritcaller Grips"] = {
1292970,
},
["Spiritcaller Spaulders"] = {
1292971,
},
["Spiritcaller Treads"] = {
1292972,
},
["Spiritcaller Pants"] = {
1292973,
},
["Spiritcaller Gauntlets"] = {
1292974,
},
["Spiritcaller Epaulets"] = {
1292975,
},
["Spiritcaller Greaves"] = {
1292976,
},
["Demonheart Leggings"] = {
1292977,
},
["Demonheart Gloves"] = {
1292978,
},
["Demonheart Spaulders"] = {
1292979,
},
["Demonheart Boots"] = {
1292980,
},
["Legplates of Glory"] = {
1292981,
},
["Gauntlets of Glory"] = {
1292982,
},
["Shoulders of Glory"] = {
1292983,
},
["Greaves of Glory"] = {
1292984,
},
["Legguards of Glory"] = {
1292985,
},
["Handguards of Glory"] = {
1292986,
},
["Pauldrons of Glory"] = {
1292987,
},
["Sabatons of Glory"] = {
1292988,
},
["Archmagister's Wisdom"] = {
1292997,
},
["Petrolspill"] = {
1293003,
},
["Stealth 05"] = {
1293068,
},
["Stealth 10"] = {
1293069,
},
["9-60 Battery Pack"] = {
1293085,
1293088,
},
["Thornspike"] = {
1293183,
},
["Agamaggan's Clutch"] = {
1293199,
},
["Grim Fetish"] = {
1293306,
},
["Ghansurok Bait"] = {
1293329,
},
["Thorncurse - Add Nature Dam - Weap 02"] = {
1293331,
},
["Guardian's Durability"] = {
1293342,
},
["Cleanse Heart"] = {
1293359,
},
["Torture"] = {
1293433,
},
["Tough Love"] = {
1293482,
},
["Grass Killer"] = {
1293518,
1293568,
},
["Scarlet Retribution"] = {
1293539,
},
["Improved Revival"] = {
1293540,
},
["Flash Heal Cast Pushback Reduction"] = {
1293542,
},
["Increased Flash of Light Crit Chance"] = {
1293544,
},
["Flask of Natural Accuracy"] = {
1293559,
1293740,
1293743,
},
["Flask of Natural Aggression"] = {
1293560,
1293741,
},
["Flask of Natural Precision"] = {
1293561,
1293742,
},
["Flask of Natural Swiftness"] = {
1293562,
},
["Painwalker Buckler"] = {
1293701,
},
["Spellsever"] = {
1293714,
},
["Swine Fists"] = {
1293783,
},
["Holy Cleaver"] = {
1293787,
},
["Barkskin Purification Tonic"] = {
1293800,
},
["Rousing Seed Pod"] = {
1293805,
},
["Warden's Signet of Ferocity"] = {
1293806,
},
["Warden's Signet of Brilliance"] = {
1293807,
},
["Warden's Signet of Caution"] = {
1293808,
},
["Warden's Signet of Recovery"] = {
1293809,
},
["Reduce Mechanic Duration - Snare/Root 07"] = {
1293819,
},
["Toy Soldier"] = {
1293820,
},
["Swiftfeather Arrow"] = {
1293849,
},
["Swiftstrike Shot"] = {
1293850,
},
["Pendulum of Doom"] = {
1293881,
},
["Consuming Fel Energies"] = {
1293986,
},
["Sweetpaw Jam"] = {
1294014,
},
["Enchant Gloves - Lotus Claw"] = {
1294054,
},
["White Obsidian"] = {
1294055,
},
["Defender of the Barkskin"] = {
1294063,
1318514,
},
["Rock Sentinel"] = {
1294064,
},
["Aspects of Doom"] = {
1294234,
},
["Deflecting"] = {
1294243,
},
["Centaur Hoofwarmers"] = {
1294289,
},
["Farraki Enforcement"] = {
1294339,
},
["Rage of Sul'thraze"] = {
1294430,
},
["Incinerator"] = {
1294530,
},
["Theka's Last Breath"] = {
1294617,
},
["The Desert Rose"] = {
1294646,
},
["Proc Self Energize 88"] = {
1294668,
},
["Increased Hit Chance - Ranged - 01"] = {
1294769,
},
["Reduce Dispel Type Duration - Poison 10"] = {
1294777,
},
["Resist Charm 05"] = {
1294786,
},
["Boosted"] = {
1294877,
1294909,
1294911,
1294913,
},
["Striped Dawnsaber"] = {
1294897,
},
["Dreadfrost Saber"] = {
1294939,
},
["Serpentbane"] = {
1295039,
},
["Maw of Min'loth"] = {
1295064,
},
["Heart of the Primeval"] = {
1295233,
},
["Soggy Boots"] = {
1295267,
},
["Prototype Pathcarver"] = {
1295270,
},
["Everlook Delivery Bot"] = {
1295271,
},
["Parachute-Priest Pager"] = {
1295272,
1318317,
},
["Battle Memories"] = {
1295298,
},
["Ochre Skeletal Warhorse"] = {
1295387,
},
["Warding Candle"] = {
1295608,
},
["Riverglades Marsh Gas"] = {
1295639,
},
["Umber Galestrider"] = {
1295678,
},
["Swift Umber Galestrider"] = {
1295683,
},
["Tessa's Tonic"] = {
1295688,
},
["Imbue Lesser Flame"] = {
1295720,
},
["Bolder'ok Boulder"] = {
1295736,
},
["Summon Wild Chicken"] = {
1295738,
},
["Briny Seafood Stew"] = {
1295805,
},
["Plain Ol' Paletusk"] = {
1295834,
},
["[DNT] Test Item Internal Only"] = {
1295904,
},
["Rat Familiar"] = {
1296202,
},
["Imbue Chillknife"] = {
1296225,
},
["Emboldened Training"] = {
1296317,
1296347,
1296348,
1296349,
1296350,
1296351,
1296353,
1296354,
},
["Lichbane"] = {
1296564,
},
["Irresistible Scent"] = {
1296664,
},
["Blunderflame"] = {
1296730,
},
["Eye of Influence"] = {
1297085,
},
["Foxtail Ward"] = {
1297109,
},
["Venomspew Gloves"] = {
1297120,
},
["Venomspew Cord"] = {
1297121,
},
["Venomspew Footpads"] = {
1297122,
},
["Swarmtender's Gloves"] = {
1297123,
},
["Swarmtender's Cord"] = {
1297124,
},
["Swarmtender's Footpads"] = {
1297125,
},
["Bileblister Claws"] = {
1297126,
},
["Bileblister Girdle"] = {
1297127,
},
["Bileblister Boots"] = {
1297128,
},
["Hivethrasher's Claws"] = {
1297129,
},
["Hivethrasher's Girdle"] = {
1297130,
},
["Hivethrasher's Boots"] = {
1297131,
},
["Scalegut Clenchers"] = {
1297132,
},
["Scalegut Belt"] = {
1297133,
},
["Scalegut Treaders"] = {
1297134,
},
["Broodwatcher's Clenchers"] = {
1297135,
},
["Broodwatcher's Belt"] = {
1297136,
},
["Broodwatcher's Treaders"] = {
1297137,
},
["Goregasher Grips"] = {
1297138,
},
["Goregasher Support"] = {
1297139,
},
["Goregasher Stompers"] = {
1297140,
},
["Clutchlord's Grips"] = {
1297141,
},
["Clutchlord's Support"] = {
1297142,
},
["Clutchlord's Stompers"] = {
1297143,
},
["Reforged Spear"] = {
1297357,
},
["Ritual Cleansing"] = {
1297370,
},
["Brambles"] = {
1297378,
},
["Increased Fist Weapons 01"] = {
1297442,
},
["Field Agent Beverage"] = {
1297448,
},
["Resist Charm 06"] = {
1297455,
},
["Summon Excitable Slime"] = {
1297608,
},
["Recycled Power"] = {
1297671,
},
["Syndicate Uniform"] = {
1297705,
},
["Propellerstorm"] = {
1297762,
},
["Magical Awareness"] = {
1297774,
},
["Bristlecone"] = {
1297910,
},
["Cremate"] = {
1297921,
},
["Stoneform Shoulders"] = {
1298230,
},
["Wave Fox Fur Tuft"] = {
1298392,
},
["Iceblade Hacker"] = {
1298413,
},
["Refilling Drinking Gourd"] = {
1298445,
},
["White Kodo"] = {
1298450,
},
["Black Skeletal Horse"] = {
1298496,
},
["Restore Essence"] = {
1298497,
},
["Warblade of Caer Darrow"] = {
1298500,
},
["Decrease Threat All 01"] = {
1298501,
},
["Decrease Threat All 02"] = {
1298502,
},
["Decrease Threat All 04"] = {
1298505,
},
["Barov Peasant Caller"] = {
1298508,
},
["Book of the Dead"] = {
1298517,
},
["Sprinkle Refined Concoction"] = {
1298546,
},
["Explosive Runeshard"] = {
1298707,
},
["BB Shot"] = {
1312745,
},
["Fair Game!"] = {
1299095,
},
["Summon Bitter Baitling"] = {
1299341,
},
["Demonbane"] = {
1299440,
},
["Corpse Eater"] = {
1299869,
},
["Spiritcaller Kilt"] = {
1299914,
},
["Spiritcaller Gloves"] = {
1299915,
},
["Spiritcaller Mantle"] = {
1299916,
},
["Spiritcaller Boots"] = {
1299917,
},
["Resist Sleep 03"] = {
1300001,
},
["Frostburn"] = {
1300128,
},
["Wit's End"] = {
1300141,
},
["Bludgeon"] = {
1300209,
},
["Lifeforce"] = {
1300356,
},
["Guarded"] = {
1300364,
},
["Moonshadow"] = {
1300435,
},
["Safe Fall 08"] = {
1300663,
},
["Razorsteel"] = {
1300680,
},
["Signal Jurgens"] = {
1300739,
1300740,
},
["Liberating Soul"] = {
1300744,
},
["Heart of the Mountain"] = {
1300752,
},
["Enthralled Sphere"] = {
1300754,
},
["Resist Bleed 10"] = {
1300755,
},
["Ignition"] = {
1300781,
},
["Slaughter"] = {
1300783,
},
["Grace of the Seven"] = {
1300890,
},
["Resist Charm 10"] = {
1300925,
},
["Resist Fear 08"] = {
1301126,
},
["Increased Hit Chance - Ranged - 03"] = {
1301127,
},
["Transformative Cocoon"] = {
1301167,
1316049,
},
["Everlasting Silvermoon Shimmerwine"] = {
1301195,
},
["Cloudy Skyforged Chainmail"] = {
1301421,
},
["Cloudy Skyforged Wristguards"] = {
1301422,
},
["Cloudy Skyforged Gauntlets"] = {
1301423,
},
["Cloudy Skyforged Chain"] = {
1301424,
},
["Cloudy Skyforged Legguards"] = {
1301425,
},
["Cloudy Skyforged Greaves"] = {
1301426,
},
["Cloudy Gustwoven Harness"] = {
1301427,
},
["Cloudy Gustwoven Bracers"] = {
1301428,
},
["Cloudy Gustwoven Gloves"] = {
1301429,
},
["Cloudy Gustwoven Belt"] = {
1301430,
},
["Cloudy Gustwoven Trousers"] = {
1301431,
},
["Cloudy Gustwoven Boots"] = {
1301432,
},
["Cloudy Windraveled Jerkin"] = {
1301433,
},
["Cloudy Windraveled Armguards"] = {
1301434,
},
["Cloudy Windraveled Mitts"] = {
1301435,
},
["Cloudy Windraveled Strap"] = {
1301436,
},
["Cloudy Windraveled Pants"] = {
1301437,
},
["Cloudy Windraveled Footwraps"] = {
1301438,
},
["Cloudy Stormsewn Vest"] = {
1301439,
},
["Cloudy Stormsewn Cuffs"] = {
1301440,
},
["Cloudy Stormsewn Handwraps"] = {
1301441,
},
["Cloudy Stormsewn Cord"] = {
1301442,
},
["Cloudy Stormsewn Leggings"] = {
1301443,
},
["Cloudy Stormsewn Shoes"] = {
1301444,
},
["Azure Skyforged Chainmail"] = {
1301445,
},
["Azure Skyforged Wristguards"] = {
1301446,
},
["Azure Skyforged Gauntlets"] = {
1301447,
},
["Azure Skyforged Chain"] = {
1301448,
},
["Azure Skyforged Legguards"] = {
1301449,
},
["Azure Skyforged Greaves"] = {
1301450,
},
["Azure Gustwoven Harness"] = {
1301451,
},
["Azure Gustwoven Bracers"] = {
1301452,
},
["Azure Gustwoven Gloves"] = {
1301453,
},
["Azure Gustwoven Belt"] = {
1301454,
},
["Azure Gustwoven Trousers"] = {
1301455,
},
["Azure Gustwoven Boots"] = {
1301456,
},
["Azure Windraveled Jerkin"] = {
1301457,
},
["Azure Windraveled Armguards"] = {
1301458,
},
["Azure Windraveled Mitts"] = {
1301459,
},
["Azure Windraveled Strap"] = {
1301460,
},
["Azure Windraveled Pants"] = {
1301461,
},
["Azure Windraveled Footwraps"] = {
1301462,
},
["Azure Stormsewn Vest"] = {
1301463,
},
["Azure Stormsewn Cuffs"] = {
1301464,
},
["Azure Stormsewn Handwraps"] = {
1301465,
},
["Azure Stormsewn Cord"] = {
1301466,
},
["Azure Stormsewn Leggings"] = {
1301468,
},
["Azure Stormsewn Shoes"] = {
1301469,
},
["Cloudy Skyforged Helm"] = {
1301526,
},
["Cloudy Skyforged Pauldrons"] = {
1301527,
},
["Cloudy Gustwoven Hood"] = {
1301528,
},
["Cloudy Gustwoven Spaulders"] = {
1301529,
},
["Cloudy Windraveled Cover"] = {
1301530,
},
["Cloudy Windraveled Drapes"] = {
1301531,
},
["Cloudy Stormsewn Cowl"] = {
1301532,
},
["Cloudy Stormsewn Epaulets"] = {
1301533,
},
["Azure Skyforged Helm"] = {
1301534,
},
["Azure Skyforged Pauldrons"] = {
1301535,
},
["Azure Gustwoven Hood"] = {
1301536,
},
["Azure Gustwoven Spaulders"] = {
1301537,
},
["Azure Windraveled Cover"] = {
1301538,
},
["Azure Windraveled Drapes"] = {
1301539,
},
["Azure Stormsewn Cowl"] = {
1301540,
},
["Azure Stormsewn Epaulets"] = {
1301541,
},
["Flame Walker"] = {
1301625,
},
["Pack Kodo"] = {
1301636,
},
["Harvester Override Signalcaster"] = {
1301683,
1302161,
},
["Briarwood Reed"] = {
1301707,
1318326,
1318327,
},
["Gatehouse Shipment Placed"] = {
1301784,
},
["Carrying Smoldering Incense"] = {
1301818,
},
["Bearing the Flame"] = {
1302112,
},
["Waveslicer"] = {
1302166,
},
["Demonic Energy"] = {
1302190,
},
["Razor Gauntlets"] = {
1302193,
},
["Summon Prairie Wolf Pup"] = {
1302196,
},
["Mindtap"] = {
1302205,
},
["Imbue Striking"] = {
1302217,
},
["Imbue Baleflame"] = {
1302219,
},
["Imbue Spark"] = {
1302227,
},
["Eat"] = {
1302229,
},
["Add Arcane Dam - Weap 02"] = {
1302248,
},
["Vigilant"] = {
1302264,
},
["Stoneshatter"] = {
1302279,
},
["Imbue Frost"] = {
1302283,
},
["Imbue Iceknife"] = {
1302284,
},
["Frog Familiar"] = {
1302285,
},
["Rebuke Elemental"] = {
1302301,
},
["Cat Familiar"] = {
1302303,
},
["Imbue Flame"] = {
1302304,
},
["Imbue Balefrost"] = {
1302305,
},
["Imbue Accuracy"] = {
1302306,
},
["Imbue Quickening"] = {
1302307,
},
["Imbue Manablade"] = {
1302308,
},
["Greater Cryoblast"] = {
1302309,
},
["Imbue Precision"] = {
1302310,
},
["Imbue Greater Flame"] = {
1302311,
},
["Imbue Greater Frost"] = {
1302312,
},
["Carve Mind"] = {
1302341,
},
["Xorothian Fire"] = {
1302343,
},
["Hedgecutter"] = {
1302344,
},
["Improved Pick Pocket and Distract 02"] = {
1302345,
},
["Resist Fear 10"] = {
1302346,
},
["Mana Channeling"] = {
1302348,
},
["Treant Slayer"] = {
1302354,
},
["Magnetize"] = {
1302356,
},
["Forbidden Magic"] = {
1302359,
},
["Eidolon Ward"] = {
1302362,
},
["Increased Damage Undead 01"] = {
1302545,
},
["Rough Copper Chain Boots"] = {
1302598,
},
["Light Leather Reagent Bag"] = {
1302604,
},
["Summon Spectral Bear Cub"] = {
1302650,
},
["Spectral Bear"] = {
1302661,
},
["Mirage Mirror"] = {
1302833,
},
["Mysticbloom Seed"] = {
1302874,
1317283,
},
["Wastewanderer Rations"] = {
1302968,
},
["Lavender Kodo"] = {
1303075,
},
["Caravan Kodo"] = {
1303215,
},
["Ritual burn"] = {
1303304,
},
["Plant Banner of Ironforge"] = {
1303317,
},
["Skilled"] = {
1303457,
},
["Spread Incense"] = {
1303509,
1310133,
},
["Craft Incense"] = {
1303520,
1310132,
},
["Scarlet Banner"] = {
1303543,
},
["Toss Hearthstone"] = {
1303869,
},
["Gnomish Garbage"] = {
1303853,
},
["Release Tomb Dust"] = {
1305116,
},
["Key to the Kingdom"] = {
1305400,
},
["Ancient Cornerstone Grimoire"] = {
1305405,
},
["Deceit"] = {
1305416,
},
["Shard of the Scale"] = {
1305424,
},
["Matron's Call"] = {
1305732,
},
["Grovewalker"] = {
1306076,
},
["Ensemble: Veteran Adventurer's Outdoor Wear"] = {
1306128,
},
["Moonwoven"] = {
1306158,
},
["Traveler's Mark"] = {
1306267,
},
["Resist Snare/Root 15"] = {
1306362,
},
["Restore Mathystral Amulet"] = {
1306410,
},
["Mathystral Amulet"] = {
1306411,
},
["Holy Shield Block Value Increase"] = {
1306433,
},
["Lesser Healing Wave Crit Chance"] = {
1306448,
},
["Lacerate Mangle Reset Chance"] = {
1306483,
},
["Torch of Light"] = {
1306520,
},
["Steadfast Libram"] = {
1306521,
},
["Libram of Infusion"] = {
1306522,
},
["Totem of Urgency"] = {
1306523,
},
["Idol of Swiftness"] = {
1306524,
},
["Idol of the Ursine Twins"] = {
1306525,
},
["Elderwild Waistcord"] = {
1306526,
},
["Outlaw's Collar"] = {
1306527,
},
["Elderwild Pants"] = {
1306528,
},
["Eternity Pauldrons"] = {
1306529,
},
["Tranquil Wristguards"] = {
1306530,
},
["Mourning Handguards"] = {
1306531,
},
["Wild Leather Armor Kit"] = {
1306532,
1306907,
},
["Ironwood Blade"] = {
1306533,
},
["Forest Defender's Axe"] = {
1306534,
},
["Greenhammer"] = {
1306535,
},
["Evergreen Shield"] = {
1306536,
},
["Depleted Thorium Sabatons"] = {
1306537,
},
["Heavy Thorium Gauntlets"] = {
1306538,
},
["Azerothium Legplates"] = {
1306539,
},
["Robes of Fiery Devastation"] = {
1306540,
},
["Mana-infused Cord"] = {
1306541,
},
["Rime-encrusted Boots"] = {
1306542,
},
["Fel Cape"] = {
1306543,
},
["Cloak of Earth and Sky"] = {
1306544,
},
["Felblood Soul Bag"] = {
1306545,
},
["SAF-T Ultra Precision Scope"] = {
1306546,
1307050,
},
["Hyper Deluxe Sniper Rifle Mk XVII"] = {
1306547,
},
["Reduce Dispel Type Duration - Disease 15"] = {
1306607,
},
["Call Sentinel"] = {
1306608,
},
["Rotcleaver"] = {
1306622,
},
["Scooping snow"] = {
1306628,
},
["Fallen Grove Walker"] = {
1306632,
},
["Efficiency - Mana 01"] = {
1306650,
},
["Sporebloom"] = {
1306672,
},
["Bulwark of Lost Seasons"] = {
1306676,
},
["Resist Fear 05"] = {
1306680,
},
["Increased Off Hand Hit 02"] = {
1306681,
},
["Rumination"] = {
1306682,
},
["Greathelm of the Colossus"] = {
1306686,
1306687,
},
["Instructions"] = {
1306693,
1306695,
},
["Living Granite"] = {
1306699,
},
["Place Vial"] = {
1306700,
},
["Skywarden Pedant"] = {
1306759,
},
["Storm Shot"] = {
1306765,
},
["Libram of the Wild Sky"] = {
1306786,
},
["Mod Crit Chance At Target Health 06%"] = {
1306900,
},
["Fang of the Forlorn"] = {
1306905,
},
["Froststrider"] = {
1306908,
},
["Yjn'raathma, Sword of the Still Wind"] = {
1306933,
},
["Old Gloomlurker Eye"] = {
1307014,
},
["Loop of Lingering Echoes"] = {
1307199,
1318328,
},
["Totem of The Undergrove"] = {
1307208,
},
["Soulrip"] = {
1307315,
},
["Phantomspeaker Mask"] = {
1307334,
},
["Idol of the Wild Court"] = {
1307400,
},
["Goaz Stone"] = {
1307423,
1308528,
},
["Bramble Root"] = {
1307508,
},
["Blazing Star"] = {
1307509,
},
["Rootbinder's Will"] = {
1307519,
},
["Skyshatter"] = {
1307696,
},
["Warplate of Burden"] = {
1307760,
},
["Bark of the Scale"] = {
1307792,
},
["Light in the Dark"] = {
1307940,
},
["Improved Pick Pocket and Distract 03"] = {
1307943,
},
["Nightsaber Leggings"] = {
1308020,
},
["Foreststalker"] = {
1308022,
},
["Dawnbloom"] = {
1308023,
},
["Seed of Eternity"] = {
1308118,
},
["Prism of Duality"] = {
1308128,
},
["Whimsical Waistwrap"] = {
1308178,
},
["Gizmo Girdle"] = {
1308179,
},
["Clanking Cord"] = {
1308180,
},
["Serrated Strap"] = {
1308182,
},
["Floppy Goggles"] = {
1308183,
},
["Bent Goggles"] = {
1308184,
},
["Stuckbutton Goggles"] = {
1308185,
},
["Dented Goggles"] = {
1308186,
},
["Malignant Rotclaw Flesh"] = {
1308246,
},
["Gift of Cenarius"] = {
1308250,
},
["Summon Shadowgale Squirrel"] = {
1308283,
},
["Snowrunners"] = {
1308351,
1308352,
},
["Create Tome of Dalaran"] = {
1308377,
},
["Bitter Cold"] = {
1308511,
1308516,
},
["Guidance of Ursoc"] = {
1308520,
},
["Wisdom of Ursol"] = {
1308531,
},
["Pauldrons of Shattered Summits"] = {
1308764,
},
["Talusguard"] = {
1308769,
1308770,
},
["Stillwater Striders"] = {
1308816,
},
["Hexcalibur"] = {
1308843,
},
["Summon Weevil K. Neevil"] = {
1308870,
},
["Venomclasp Cleansing"] = {
1308911,
},
["Mother's Watch"] = {
1308917,
},
["Totem of Elders"] = {
1308939,
},
["Buriza-Do Spike"] = {
1309005,
},
["Idol of Primal Attraction"] = {
1309062,
},
["Riftbite"] = {
1309191,
},
["Cerulean Prideclaw"] = {
1309208,
},
["Resist Snare/Root 10"] = {
1309230,
},
["Legwraps of Gathering Flame"] = {
1309241,
},
["Black Warden Saber Mount"] = {
1309268,
},
["Brown Warden Saber Mount"] = {
1309270,
},
["Gray Warden Saber Mount"] = {
1309271,
},
["White Warden Saber Mount"] = {
1309272,
},
["!deepS"] = {
1309283,
},
["Avatar of Vengeance"] = {
1309318,
},
["Left Tusk of Umbrinoth"] = {
1309320,
},
["Right Tusk of Umbrinoth"] = {
1309322,
},
["Black Devilsaur Mount"] = {
1309346,
},
["Blue Devilsaur Mount"] = {
1309347,
},
["Green Devilsaur Mount"] = {
1309348,
},
["Purple Devilsaur Mount"] = {
1309349,
},
["White Devilsaur Mount"] = {
1309350,
},
["Forsaken Weapons"] = {
1309369,
},
["Black Druid Moose Mount"] = {
1309377,
},
["White Druid Moose Mount"] = {
1309379,
},
["Green Druid Moose Mount"] = {
1309380,
},
["Gray Druid Moose Mount"] = {
1309381,
},
["Veteran Adventurer's Loyal Companion"] = {
1309405,
},
["Night Watchman's Torch"] = {
1309410,
},
["Summon Pachimari"] = {
1309420,
},
["Rage of Earth"] = {
1309422,
},
["Galestrider Chick"] = {
1309423,
},
["Summon Black Furbolg Pet"] = {
1309436,
},
["Summon Brown Furbolg Pet"] = {
1309437,
},
["Summon Gray Furbolg Pet"] = {
1309438,
},
["Summon Tan Furbolg Pet"] = {
1309439,
},
["Summon White Furbolg Pet"] = {
1309440,
},
["Storm's Grasp"] = {
1309442,
},
["Summon Purple Ent Pet"] = {
1309501,
},
["Summon Red Ent Pet"] = {
1309503,
},
["Summon Blue Ent Pet"] = {
1309504,
},
["Summon Gray Ent Pet"] = {
1309505,
},
["Summon Orange Ent Pet"] = {
1309506,
},
["Summon Yellow Ent Pet"] = {
1309507,
},
["Tidebringer's Claw"] = {
1309539,
},
["Summon Plagued Cockroach"] = {
1309545,
},
["Summon Undercity Cockroach"] = {
1309546,
},
["Summon Jungle Boa"] = {
1309547,
},
["Claymore of Two Moons"] = {
1309550,
},
["Scalding Flamehoof"] = {
1309551,
},
["Shen'dorei Windwell"] = {
1309618,
},
["Flamebreak Talisman"] = {
1315878,
},
["Satchel of Potions"] = {
1309685,
},
["Summon Brown Ground Squirrel"] = {
1309730,
},
["Summon Red Ground Squirrel"] = {
1309736,
},
["Summon Brown Rabbit"] = {
1309752,
},
["Confuse Beast"] = {
1309788,
},
["Krol'dok Speed"] = {
1310015,
1319423,
1319426,
1319427,
},
["Loose Clearcutter Blade"] = {
1310168,
},
["Conjure Rifle"] = {
1310181,
},
["Filling Phial"] = {
1310594,
},
["Winterspring Shroud"] = {
1310655,
},
["Hissing Serum"] = {
1310681,
},
["Hyjal Speed"] = {
1311895,
},
["Forge Blast"] = {
1312176,
},
["Crumbling Hearthstone"] = {
1312670,
},
["Restored Healing Potion"] = {
1312698,
},
["Restored Mana Potion"] = {
1312702,
},
["Restorative Bread"] = {
1312719,
},
["Summon Baby Crocolisk"] = {
1312880,
},
["Melt Key"] = {
1313374,
},
["Burning Shell"] = {
1314040,
},
["Summon Condor Hatchling"] = {
1314120,
},
["Renewing Flame"] = {
1314412,
},
["Fingerbreaker Stamp"] = {
1314784,
},
["Poison Sting"] = {
1314888,
},
["Zarla's Snack Pouch"] = {
1315190,
1318104,
},
["Create Scarlet Hearthstone"] = {
1315213,
},
["Update Interactions"] = {
1315226,
},
["Summon Tallstrider Hatchling"] = {
1315267,
},
["Moon's Touch"] = {
1315339,
},
["Summon Minfernal"] = {
1315451,
},
["Charm"] = {
1315557,
},
["Howler's Cry"] = {
1330916,
},
["Lucky Shovelnose Snout"] = {
1315844,
},
["Behemoth Bone"] = {
1315849,
},
["Rune of Perfection"] = {
1315969,
1315971,
1317443,
1317444,
},
["Slammed"] = {
1315972,
},
["Rune of Duty"] = {
1315989,
1315990,
1317441,
1317442,
},
["Raider's Seal"] = {
1316051,
1316052,
},
["Enriched Seal"] = {
1316053,
1316054,
1318131,
1318132,
},
["Darkspear Voodoo Seal"] = {
1316055,
1316056,
1318124,
1318125,
},
["Volunteer's Lucky Seal"] = {
1316057,
1316058,
1318102,
1318103,
},
["Repentance Duration Increase"] = {
1316101,
},
["Sliced Ankle"] = {
1316346,
},
["Summon Minimule"] = {
1316778,
},
["Summon Wolf"] = {
1316847,
},
["Holy Hand Grenade"] = {
1317268,
},
["Bless Grenade"] = {
1317269,
},
["Unsanctified Grenade"] = {
1317270,
},
["Transmute: Legionite"] = {
1317279,
},
["Arena Master"] = {
1317285,
},
["Forging Strike"] = {
1317432,
},
["Ooze Covered Miner"] = {
1317446,
},
["Swamp Speed"] = {
1317486,
},
["Light Lamp"] = {
1317605,
},
["Smotts' Compass"] = {
1317740,
},
["Satchel of Copper Bombs"] = {
1317958,
},
["Satchel of Bronze Bombs"] = {
1317959,
},
["Satchel of Iron Bombs"] = {
1317960,
},
["Satchel of Dark Iron Bombs"] = {
1317961,
},
["Cracked Blacksmith Hammer"] = {
1317962,
},
["Mithril Blacksmith Hammer"] = {
1317963,
},
["Arcanite Blacksmith Hammer"] = {
1317964,
},
["Small Satchel of Bombs"] = {
1318034,
},
["Satchel of Bombs"] = {
1318062,
},
["Large Satchel of Bombs"] = {
1318069,
},
["Huge Bombs"] = {
1318123,
},
["Relentless Raider's Seal"] = {
1318129,
1318130,
},
["Concussed"] = {
1318163,
},
["Cracked Skull"] = {
1318178,
},
["Arena Grand Master"] = {
1318318,
},
["Scented Runewood Brooch"] = {
1318323,
},
["Royal Seal of Eldre'Thalas"] = {
1318476,
1318477,
1318478,
1318479,
1318480,
},
["Draconic Infused Emblem"] = {
1318931,
},
["Counterattack Lodestone"] = {
1318938,
},
["Blackhand's Breadth"] = {
1318944,
1318945,
},
["Increased Critical 1 - Melee and Ranged"] = {
1318954,
},
["Increased Critical 1 - Spell"] = {
1318956,
},
["Graverobber's Shovel"] = {
1319047,
},
["Purple Rocket Cluster"] = {
1319160,
},
["White Rocket Cluster"] = {
1319161,
},
["Yellow Rocket Cluster"] = {
1319162,
},
["Large Purple Rocket Cluster"] = {
1319163,
},
["Large White Rocket Cluster"] = {
1319164,
},
["Large Yellow Rocket Cluster"] = {
1319165,
},
["Summon Ravenlock"] = {
1319256,
},
["Plated Armorfish"] = {
1319313,
},
["Motivated"] = {
1319421,
},
["Festive Mystery Gift"] = {
1319453,
},
["Blooming Heart"] = {
1320093,
},
["Toofbreak"] = {
1320269,
},
["Black Horn Necklace"] = {
1320330,
1320332,
},
["Desert Winds"] = {
1320579,
},
["Unleash Swarm"] = {
1320658,
},
["Summon Spawn of Grubthor"] = {
1320758,
},
["Repair the Atal'ai Spear"] = {
1320864,
},
["Toss Crystal Heart"] = {
1320898,
},
["Shiny Silver Coin"] = {
1321320,
},
["Holy Forgefire"] = {
1322218,
},
["Corpse Chopper"] = {
1322303,
},
["Cookie's Stirring Rod"] = {
1322312,
},
["Yay"] = {
1322587,
},
["Lunch for Kyle"] = {
1323075,
},
["Kill Credit"] = {
1325859,
},
["Resist Fear 02"] = {
1324578,
},
["Portable Repair Bot"] = {
1324661,
},
["Unearthed Barrier"] = {
1324686,
},
["Disenchanter"] = {
1324981,
},
["Sift Soil"] = {
1325180,
},
["Gloves of Holy Might"] = {
1330855,
},
["Improving Form"] = {
1325535,
},
["Flash Bundle"] = {
1326475,
},
["Elixir of Endless Intellect"] = {
1327736,
},
["Elixir of Endless Power"] = {
1327737,
},
["Elixir of Endless Healing"] = {
1327738,
},
["Elixir of Endless Rapidity"] = {
1327751,
},
["Elixir of Endless Opportunity"] = {
1327753,
},
["Scroll of Endless Fortitude"] = {
1327754,
},
["Elixir of Endless Mana"] = {
1328032,
},
["Elixir of Endless Growth"] = {
1328118,
},
["Scroll of Endless Speed"] = {
1328119,
},
["Elixir of Endless Experience"] = {
1328127,
},
["Throw Violet Dust"] = {
1328348,
},
["Enchant Boots - Speed"] = {
1328948,
},
["Camper's Lure"] = {
1331725,
},
["Summon Shen'dorei Wisp"] = {
1313392,
},
["Cleansing"] = {
1314297,
},
["Arcanum of Binding"] = {
1314331,
},
["Place Ancient Hilt"] = {
1314774,
},
["Shen'dorei Spirit"] = {
1321504,
},
["Spectral Wolf Pack"] = {
1321233,
},
["Ensemble: Gilded Blademaster's Armor"] = {
1323998,
},
["Pinky"] = {
1297823,
},
["Blossoming Ancient"] = {
142880,
},
["Ensemble: Stillwater Fisher Attire"] = {
1236676,
},
["Adventurer's Tent"] = {
1325145,
},
["Verdant Sea Turtle"] = {
1321200,
},
["Gill'el"] = {
464808,
},
["Theramore Marine Disguise"] = {
1284543,
},
["Combine Insignias"] = {
1306734,
},
["Alcaz Operative"] = {
1306800,
},
["Bigger Rock to the Face"] = {
1306816,
},
["Rock to the Face"] = {
1309967,
},
["Grounded Electroshocks"] = {
1311505,
},
["Wormhole"] = {
1324635,
},
["Summon Azurky"] = {
1318286,
},
["Crimson Rooster"] = {
1321221,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
