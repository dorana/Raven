local _, database = ...
if database.expansion ~= "Forever" or database.spellDataLoaded then return end

local spells = {
["Word of Recall Other"] = {
4,
},
["Suicide"] = {
7,
8327,
8328,
8329,
13167,
26002,
26627,
27791,
27965,
28012,
434367,
1266626,
},
["Blizzard"] = {
3068,
8428,
},
["Hot Foot (TEST)"] = {
12,
},
["Swim Speed (TEST)"] = {
13,
},
["Mana Drain"] = {
14,
15695,
27526,
29471,
1214259,
1214261,
1292707,
},
["Leech (TEST)"] = {
15,
},
["Heal Self (TEST)"] = {
18,
},
["SWORDSPECIAL (DND)"] = {
19,
},
["Super Food (TEST)"] = {
22,
},
["Major Heal Self (TEST)"] = {
24,
},
["Stun"] = {
25,
2880,
9179,
24647,
27880,
1238096,
1289143,
1310438,
1323500,
},
["Bind Self (TEST)"] = {
26,
},
["Goldshire Portal"] = {
27,
},
["Teleport Goldshire"] = {
31,
},
["Teleport Westfall"] = {
33,
},
["Teleport Duskwood"] = {
34,
},
["Teleport Elwynn"] = {
35,
},
["War Stomp"] = {
45,
1283425,
11876,
15593,
16727,
16740,
19482,
20549,
24375,
25188,
27758,
28125,
28725,
448707,
470031,
1222567,
1223459,
1323209,
},
["Backstab"] = {
53,
2589,
2590,
2591,
2592,
7159,
8721,
8723,
11279,
11280,
11281,
15582,
15657,
22416,
25973,
462709,
462710,
462711,
462712,
462713,
462714,
462715,
462716,
462717,
},
["Magic Missile (TEST)"] = {
58,
},
["Normal bow shot (TEST)"] = {
59,
},
["Long bow shot (TEST)"] = {
60,
},
["Really Long bow shot (TEST)"] = {
61,
},
["Haste"] = {
28701,
1213971,
1222393,
1222394,
1234792,
1234793,
},
["Lesser Invisibility"] = {
7880,
},
["Vindication"] = {
9452,
},
["Defensive Stance"] = {
71,
1612,
7164,
},
["Shield Bash"] = {
72,
1671,
1672,
11972,
},
["Auto Shot"] = {
75,
1583,
413446,
},
["Turtle's Shell"] = {
77,
},
["Heroic Strike"] = {
78,
284,
285,
1608,
11564,
11565,
11566,
11567,
25710,
25712,
},
["Dodge"] = {
81,
25071,
},
["Low Health"] = {
84,
},
["Windwalk"] = {
87,
1630,
},
["Savage Assault"] = {
91,
1666,
},
["Dismember"] = {
96,
1264758,
1264927,
1264929,
1264930,
1264933,
1264937,
1264939,
1264970,
1264971,
1264972,
},
["Demoralizing Roar"] = {
99,
1310515,
1735,
9490,
9747,
9898,
10968,
15727,
15971,
20753,
27551,
1331092,
},
["Charge"] = {
100,
1283073,
6178,
7370,
7371,
11578,
20508,
22120,
22911,
24023,
24193,
24315,
24408,
25821,
26177,
26178,
26179,
26184,
26185,
26186,
26201,
26202,
27685,
28343,
368127,
368368,
411684,
438538,
438540,
438541,
446367,
446369,
462937,
468500,
1213463,
1235538,
1240287,
1240288,
1240289,
1328028,
},
["Trip"] = {
101,
6772,
},
["Block"] = {
107,
},
["Evade (DND)"] = {
108,
},
["Spell Deflection (NYI)"] = {
110,
},
["Time Step"] = {
111,
},
["Reflect Magic (TEST)"] = {
112,
},
["Chains of Ice"] = {
520,
},
["Polymorph"] = {
13323,
14621,
15534,
27760,
29848,
1236174,
1236290,
1320379,
1324187,
1324188,
1324189,
},
["Slow Fall"] = {
1317675,
},
["Detect Invisibility"] = {
11649,
},
["Fire Shield"] = {
2949,
8318,
8319,
11772,
11773,
},
["Mend Pet"] = {
1117,
},
["Renew"] = {
890,
28807,
},
["Frost Armor"] = {
1200,
},
["Corruption"] = {
1107,
11673,
28829,
},
["One-Handed Axes"] = {
196,
15984,
1302994,
},
["Two-Handed Axes"] = {
197,
1303007,
},
["One-Handed Maces"] = {
198,
1302997,
},
["Two-Handed Maces"] = {
199,
1303001,
},
["Polearms"] = {
200,
1303013,
},
["One-Handed Swords"] = {
201,
1847,
1296663,
},
["Two-Handed Swords"] = {
202,
1302939,
},
["Unarmed"] = {
203,
1303002,
},
["Defense"] = {
204,
},
["Staves"] = {
227,
15989,
1302999,
},
["Slow"] = {
10371,
},
["Charm (TEST)"] = {
260,
},
["Summon Skeleton"] = {
8853,
17204,
20464,
29217,
29223,
29224,
29225,
29226,
29227,
29238,
29239,
29240,
29247,
29248,
29249,
29255,
29256,
29257,
29258,
29262,
29267,
29268,
29269,
},
["EXOTIC1H (DND)"] = {
262,
},
["EXOTIC2H (DND)"] = {
263,
},
["Bows"] = {
264,
15994,
1302995,
},
["Guns"] = {
266,
1302996,
},
["Savage Assault II"] = {
302,
1667,
},
["Lightning Shield"] = {
28821,
},
["Healing Wave"] = {
538,
1354,
},
["Entangling Roots"] = {
1281781,
},
["Immolate"] = {
8981,
9276,
},
["Taunt"] = {
3196,
29060,
467346,
473701,
1219541,
},
["Purge"] = {
1245883,
},
["Earth Shield"] = {
409947,
},
["Lightning Bolt"] = {
531,
1357,
15209,
370102,
},
["Kidney Shot"] = {
408,
8643,
8644,
27615,
1324474,
1324475,
},
["Shadowskin"] = {
2358,
},
["Chain Lightning"] = {
1340,
},
["Earthquake"] = {
1348,
19798,
},
["Teleport Monastery"] = {
427,
},
["Teleport Moonbrook"] = {
428,
},
["Drink"] = {
10250,
25696,
26261,
26402,
26473,
26475,
446714,
},
["Food"] = {
5005,
5006,
10257,
18229,
18230,
18231,
18232,
18233,
18234,
22731,
24800,
25695,
25700,
25702,
25886,
25888,
26260,
26401,
26472,
26474,
28616,
446713,
1225774,
1226808,
},
["Restore Mana"] = {
436,
1309726,
},
["Healing Potion"] = {
3458,
1244433,
1309725,
},
["Teleport Northshire Abbey"] = {
442,
},
["Teleport Barracks"] = {
443,
},
["Teleport Lighthouse"] = {
444,
},
["Teleport Darkshire"] = {
445,
},
["Teleport Cemetary"] = {
446,
},
["Teleport Treant"] = {
447,
},
["Editor test spell 2"] = {
448,
},
["Fast Cast (NYI)"] = {
450,
},
["Gallop (TEST)"] = {
454,
},
["SHOWLABEL Only OFF"] = {
456,
},
["Aura Overlap TEST 1"] = {
463,
},
["Aura Overlap TEST 2"] = {
464,
},
["Remove Lesser Curse"] = {
1176,
},
["Reset"] = {
482,
},
["Khadgar's Unlocking"] = {
493,
},
["Divine Protection"] = {
27778,
},
["Cat Form"] = {
499,
768,
5759,
1230314,
1230711,
1309050,
},
["Ice Armor"] = {
506,
},
["Feeblemind II"] = {
1203,
},
["Wyatt Test"] = {
11593,
12565,
},
["Summon Worm"] = {
518,
25831,
25832,
},
["Ghost Wolf"] = {
5389,
},
["SPELLDEFENSE (DND)"] = {
522,
},
["Cure Poison"] = {
8947,
},
["Dispel Magic"] = {
615,
},
["Unyielding Will"] = {
1306,
1307,
1308,
1364,
},
["Molten Blast"] = {
425340,
},
["Undying Strength"] = {
1318,
1319,
1320,
1365,
},
["Nullify Disease"] = {
540,
},
["Fire Resistance"] = {
2868,
23992,
24439,
24440,
24441,
24444,
24445,
24463,
24464,
1296597,
},
["Fire Ward"] = {
874,
},
["Water Walking"] = {
1310296,
},
["Feral Spirit"] = {
440631,
1245338,
1245340,
},
["Spirit Armor"] = {
935,
1312,
1313,
1314,
2865,
},
["Redemption"] = {
7329,
},
["Fade"] = {
12685,
20672,
},
["Conjure Food"] = {
1250,
10146,
10147,
},
["Inner Fire"] = {
624,
1254,
},
["Shadow Word: Pain"] = {
616,
1260,
},
["Prayer of Healing"] = {
618,
},
["Sword Mastery"] = {
601,
1012,
4287,
},
["Mind Control"] = {
627,
15690,
},
["Holy Smite"] = {
612,
},
["Lesser Heal"] = {
613,
},
["Shadow Word: Fumble"] = {
1281,
1282,
},
["Curse of Archimonde"] = {
625,
},
["Holy Light"] = {
664,
1027,
1240334,
},
["Divine Shield"] = {
659,
},
["Blood Boil"] = {
6210,
6211,
6212,
},
["Fear"] = {
663,
},
["Common"] = {
668,
},
["Orcish"] = {
669,
},
["Taurahe"] = {
670,
},
["Darnassian"] = {
671,
},
["Dwarven"] = {
672,
},
["Elixir of Minor Defense"] = {
7183,
},
["Dual Wield"] = {
674,
413031,
1300344,
},
["Disarm"] = {
676,
6713,
8379,
15752,
22691,
27581,
445282,
458880,
1225423,
1225428,
1236176,
1324558,
},
["Shadow Bolt"] = {
721,
1089,
1406,
},
["Summon Imp"] = {
1297813,
1297817,
},
["Drain Life"] = {
736,
},
["Mocking Blow"] = {
694,
7400,
7402,
20559,
20560,
21008,
},
["Sleep"] = {
423133,
423135,
423140,
423415,
425465,
425480,
450852,
460930,
1227435,
1233025,
1297748,
},
["Firebolt"] = {
7832,
7833,
7834,
7835,
7886,
11764,
11765,
},
["Curse of Weakness"] = {
1109,
},
["Garrote"] = {
703,
8631,
8632,
8633,
8635,
8636,
8818,
11289,
11290,
462724,
462726,
462727,
462728,
462729,
462730,
1213442,
1231387,
},
["Summon Succubus"] = {
7729,
},
["Entangle"] = {
720,
731,
1121,
},
["Debuff Fire Resist (TEST)"] = {
739,
},
["Tranquility"] = {
8920,
},
["Pulverize"] = {
742,
2676,
},
["Web"] = {
745,
4167,
4782,
4783,
4785,
6027,
6028,
12023,
1265887,
1265888,
1265890,
1265891,
1265892,
},
["First Aid"] = {
3273,
3274,
7924,
10846,
1240927,
1240928,
1240929,
1240930,
},
["Summon Images"] = {
747,
},
["Staff Strike II (Disabled)"] = {
748,
},
["Plate Mail"] = {
750,
7109,
},
["Staff Strike (Disabled)"] = {
751,
},
["Staff Strike IV (Disabled)"] = {
752,
},
["Health Funnel"] = {
11698,
},
["Swipe"] = {
769,
779,
780,
1432,
1433,
9754,
9908,
27554,
411128,
439512,
1264494,
1264497,
1264498,
1264501,
1264502,
1264727,
1264729,
1264730,
1264731,
1264732,
1331088,
},
["Faerie Fire"] = {
784,
1286041,
},
["Rend"] = {
772,
1283423,
1423,
6546,
6547,
6548,
11572,
11573,
11574,
11977,
12054,
13443,
13445,
13738,
14087,
16393,
16509,
18106,
1228262,
1310243,
1321234,
1290536,
},
["Rejuvenation"] = {
9842,
9843,
25972,
28716,
1242979,
},
["Tree Form"] = {
22688,
},
["Abolish Magic"] = {
1437,
},
["Disengage"] = {
781,
14272,
14273,
14344,
},
["Travel Form"] = {
783,
},
["Initialize Images"] = {
794,
},
["Cleave"] = {
797,
1283413,
845,
5532,
7369,
11427,
11608,
11609,
15284,
15496,
15579,
15584,
15613,
15622,
15623,
15663,
15754,
16044,
17685,
19632,
19642,
19983,
20569,
20605,
20666,
20677,
20684,
20691,
22540,
26350,
27794,
407811,
427744,
429822,
1232026,
1232028,
1232676,
1232677,
1327248,
1327716,
1328013,
},
["Twin Teleport"] = {
799,
800,
1217328,
1217333,
},
["Fervor"] = {
445283,
445284,
},
["Periodic Mana Burn"] = {
812,
},
["Language Thalassian (NYI)"] = {
813,
},
["Draconic (NYI)"] = {
814,
},
["Demon Tongue"] = {
815,
462134,
},
["Language Titan (NYI)"] = {
816,
},
["Language Old Tongue (NYI)"] = {
817,
},
["Basic Campfire"] = {
818,
1290,
1229737,
},
["Toughness"] = {
819,
4527,
4528,
4529,
4530,
4531,
4532,
4533,
12299,
16252,
20143,
},
["Regeneration"] = {
820,
1181,
1182,
1183,
3221,
7200,
20555,
30799,
30800,
30801,
401743,
},
["Meditation"] = {
821,
4517,
4518,
4519,
7198,
14521,
21894,
},
["Magic Resistance"] = {
822,
},
["Natural Resistance"] = {
823,
},
["Horse Riding"] = {
824,
6743,
},
["Wolf Riding"] = {
825,
6746,
},
["Ram Riding"] = {
826,
6744,
},
["Nightmare Riding"] = {
827,
},
["Tiger Riding"] = {
828,
6745,
},
["Thickskull"] = {
829,
},
["Fearless"] = {
830,
},
["Swimming (NYI)"] = {
831,
},
["LOGINEFFECT"] = {
836,
},
["Ethereal Form"] = {
5390,
5392,
},
["Savage Pummel"] = {
850,
1009,
25595,
},
["Blur III"] = {
1224,
},
["Shield Wall"] = {
871,
15062,
29061,
1277424,
},
["Elemental Fury"] = {
16089,
},
["Exorcism"] = {
931,
},
["Call Pet"] = {
883,
23498,
27639,
},
["Pick Pocket"] = {
921,
},
["Holy Ward"] = {
6231,
},
["Mind Bomb"] = {
6494,
},
["Group Astral Recall"] = {
1353,
},
["Shadow Protection"] = {
977,
1279,
},
["Bane of Agony"] = {
1029,
},
["Eyes of the Beast"] = {
2899,
},
["Shadow Word: Befuddle"] = {
5705,
6070,
},
["Heroic Strength"] = {
1013,
2692,
4116,
4117,
4118,
4119,
4120,
4121,
4122,
4123,
4124,
4125,
4126,
4127,
4128,
4129,
5027,
5028,
5029,
5030,
5034,
5035,
5036,
5037,
},
["Seal of Protection"] = {
1023,
},
["Seal of Fury"] = {
20451,
20452,
20453,
20454,
},
["Sacrifice"] = {
7885,
19439,
19444,
19445,
19446,
19447,
},
["Aquatic Form"] = {
1066,
1446,
},
["Rip"] = {
1079,
9492,
9493,
9752,
9894,
9896,
1289141,
},
["Claw"] = {
1082,
2975,
2976,
2977,
2980,
2981,
2982,
3009,
3010,
3029,
3666,
3667,
5201,
9849,
9850,
16827,
16828,
16829,
16830,
16831,
16832,
24187,
},
["Subjugate Demon"] = {
11727,
11728,
},
["Mana Funnel"] = {
3710,
},
["Dodge Mastery"] = {
1114,
4751,
4752,
},
["Drain Soul"] = {
1284382,
1326042,
},
["Inferno"] = {
19695,
364837,
366430,
461087,
461108,
461110,
},
["Mark of the Wild"] = {
5286,
5287,
8908,
},
["Critical Strike"] = {
1132,
},
["Blur"] = {
1140,
},
["Brilliance Aura"] = {
1141,
},
["Purify"] = {
1247252,
},
["Demoralizing Shout"] = {
1160,
6190,
11554,
11555,
11556,
13730,
16244,
19778,
23511,
27579,
},
["Challenging Shout"] = {
1161,
},
["Twin Empathy"] = {
11592,
},
["Daggers"] = {
1180,
1303008,
},
["Resist Fire"] = {
1185,
1213,
},
["Conjure: Lockpick"] = {
1186,
},
["Shadow Word: Silence"] = {
1193,
1223,
},
["Blur II"] = {
1199,
},
["Resist Frost"] = {
1217,
3560,
},
["Ice Storm II"] = {
1233,
},
["Tony's God Mode"] = {
1234,
},
["Power Word: Fortitude"] = {
10939,
10940,
},
["Holy Word: Might"] = {
1246,
1247,
1248,
2769,
},
["Holy Word: Protect"] = {
1262,
1263,
1264,
2772,
2773,
},
["Frost Resist"] = {
1299,
4549,
4565,
4566,
4567,
4568,
4569,
4570,
4571,
4617,
4618,
4619,
4620,
},
["Spirit Burn"] = {
1321,
},
["Spirit Burn II"] = {
1322,
},
["Spirit Burn III"] = {
1323,
},
["Mutilate"] = {
1329,
399956,
399960,
399961,
399962,
1241582,
1241584,
1241585,
1241586,
1241588,
1241590,
},
["Bloodlust III"] = {
1330,
},
["Resist Nature II"] = {
1332,
},
["Earthquake II"] = {
1349,
},
["Spirit Burn IV"] = {
1361,
},
["Spirit Burn V"] = {
1362,
},
["Teach Summon Felhunter"] = {
1373,
},
["Create Soulstone (Minor)"] = {
1377,
},
["Echoes of Lordaeron"] = {
1386,
6964,
6966,
6998,
11413,
11414,
11415,
29520,
30682,
30683,
30880,
},
["Fear II"] = {
1398,
},
["Anti-Magic"] = {
1399,
},
["Sunder Soul"] = {
1408,
},
["Sunder Soul II"] = {
1409,
},
[" Inferno"] = {
1413,
},
["Slumber"] = {
1417,
},
["Slumber III"] = {
1419,
},
["Shackle Undead"] = {
1425,
},
["Slow Poison"] = {
1426,
},
["Arcane Spirit II"] = {
1468,
},
["Life Tap"] = {
1477,
4090,
28830,
},
["Slam"] = {
1464,
8820,
11430,
11604,
11605,
462893,
462895,
462896,
462897,
1240193,
1253317,
1310196,
1310197,
1310198,
1310199,
1310200,
1316555,
1323676,
},
["Burning Spirit"] = {
1479,
13489,
14744,
},
["Burning Intellect III"] = {
1483,
},
["Burning Intellect IV"] = {
1484,
},
["Track Beasts"] = {
1494,
1284017,
},
["Mongoose Bite"] = {
1495,
14269,
14270,
14271,
14342,
14343,
},
["Freezing Trap"] = {
1285994,
1288851,
},
["GM Only OFF"] = {
1509,
},
["Volley"] = {
1540,
},
["Tame Beast"] = {
1579,
},
["Quick Shot"] = {
1516,
1581,
1582,
6978,
},
["Pet Upgrade (NYI)"] = {
1522,
},
["Pet Upgrade II (NYI)"] = {
1523,
},
["Pet Upgrade III (NYI)"] = {
1524,
},
["Major Pet Upgrade (NYI)"] = {
1525,
},
["Major Pet Upgrade II (NYI)"] = {
1526,
},
["Major Pet Upgrade III (NYI)"] = {
1527,
},
["Free Master"] = {
1528,
1568,
6969,
6970,
},
["Longshot II"] = {
1536,
},
["Feed Pet Effect"] = {
1539,
},
["Flare"] = {
1603,
460880,
462543,
462546,
462548,
},
["Critical Shot"] = {
1544,
1545,
},
["Full Speed"] = {
1557,
},
["Wounding Shot II"] = {
1558,
},
["Wounding Shot III"] = {
1559,
},
["Wounding Shot IV"] = {
1560,
},
["Wounding Shot V"] = {
1561,
},
["Don't Reuse"] = {
1574,
},
["Feed Pet"] = {
1584,
6991,
},
["Pet Upgrade"] = {
1588,
},
["Fire Resist"] = {
1599,
4547,
4551,
4552,
4553,
4554,
4555,
4556,
4557,
},
["Hunter's Will"] = {
1602,
},
["Dazed"] = {
1604,
5101,
15571,
},
["Two-Hand Strike II"] = {
1631,
},
["Two-Hand Strike IV"] = {
1632,
},
["Two-Hand Strike V"] = {
1633,
},
["Two-Hand Strike III"] = {
1634,
},
["Enrage"] = {
1640,
5229,
8269,
8599,
12317,
12795,
12880,
15061,
15097,
15716,
18501,
19516,
19953,
23537,
24318,
25503,
26527,
27897,
28131,
28468,
28747,
28798,
425415,
427066,
440483,
460862,
461347,
461348,
461349,
462885,
1223458,
1284435,
1288972,
1303979,
1323289,
1328891,
1328904,
1328911,
1328913,
},
["Slowing Strike II"] = {
1647,
},
["Slowing Strike III"] = {
1650,
},
["Savage Assault III"] = {
1663,
1668,
},
["Savage Assault IV"] = {
1664,
1669,
},
["Savage Assault V"] = {
1665,
},
["Whirlwind"] = {
1680,
8989,
13736,
15576,
15577,
15578,
15589,
17207,
24236,
26038,
26083,
26084,
26686,
28334,
28335,
29851,
29852,
411774,
411775,
435898,
459621,
462891,
1213304,
1231102,
1231312,
1232678,
1232679,
1244484,
1291340,
1323828,
},
["Shockwave"] = {
1698,
440488,
440497,
1232702,
},
["Mighty Blow III"] = {
1708,
},
["Mighty Blow IV"] = {
1709,
},
["Mighty Blow II"] = {
1711,
},
["Hamstring"] = {
1715,
7372,
7373,
9080,
26141,
26211,
27584,
1236177,
},
["Recklessness"] = {
1719,
13847,
},
["Distract"] = {
1725,
},
["Defensive Strike"] = {
1731,
},
["Defensive Strike II"] = {
1732,
1734,
},
["Morale Boost (NYI)"] = {
1739,
},
["Cower"] = {
1742,
1747,
1748,
1749,
1750,
1751,
1753,
1754,
1755,
1756,
8998,
9000,
9892,
16697,
16698,
},
["Sinister Strike"] = {
1752,
1757,
1758,
1759,
1760,
8621,
11293,
11294,
14873,
15581,
15667,
19472,
1213441,
},
["Kick"] = {
1766,
1767,
1768,
1769,
1775,
3467,
11978,
15610,
15614,
27613,
27814,
},
["Gouge"] = {
1776,
1777,
8629,
11285,
11286,
12540,
13579,
24698,
28456,
1324481,
},
["Stealth"] = {
1784,
1287444,
1785,
1786,
1787,
1791,
8822,
420536,
450667,
468879,
1234823,
1256867,
1270035,
1286462,
1287162,
1290708,
1318151,
1326175,
},
["Disheartening Blow"] = {
1794,
},
["Disheartening Blow II"] = {
1795,
},
["Disheartening Blow III"] = {
1796,
},
["Disheartening Blow IV"] = {
1797,
},
["Disheartening Blow V"] = {
1798,
},
["Pick Lock"] = {
1804,
6461,
6463,
},
["Lockpicking"] = {
1809,
1810,
6460,
6481,
6482,
},
["Evasive Slash"] = {
1817,
},
["Evasive Slash II"] = {
1818,
},
["Evasive Slash III"] = {
1819,
},
["Evasive Slash IV"] = {
1820,
},
["Evasive Slash V"] = {
1821,
},
["Rake"] = {
1822,
1823,
1824,
9904,
24331,
24332,
27556,
27638,
1289140,
},
["Lend Pet (NYI)"] = {
1825,
},
["Judgement of Wisdom Intermediate"] = {
1826,
},
["Cheap Shot"] = {
1833,
6409,
14902,
},
["Gathering Speed"] = {
1834,
},
["Disarm Trap"] = {
1842,
},
["Detect Traps"] = {
1846,
2836,
},
["Divining Chant"] = {
1848,
},
["Dash"] = {
1850,
9821,
23099,
23100,
23109,
23110,
23111,
23112,
},
["Silenced"] = {
1852,
18498,
1324551,
},
["Growl"] = {
1853,
2649,
6795,
14916,
14917,
14918,
14919,
14920,
14921,
14922,
14923,
14924,
14925,
14926,
14927,
409372,
1218506,
},
["Vanish"] = {
1856,
1857,
11327,
11329,
24223,
24228,
24229,
24230,
24231,
24232,
24233,
27617,
457437,
1231389,
1285372,
},
["Safe Fall"] = {
1860,
18443,
1287669,
},
["Summon Hive'Zara Hatchling"] = {
1881,
},
["Seal of Fortitude (NSE)"] = {
1885,
},
["Seal of Fortitude II (NSE)"] = {
1886,
},
["Seal of Fortitude III (NSE)"] = {
1887,
},
["Seal of Shadow"] = {
1893,
},
["Seal of Shadow II"] = {
1894,
},
["Seal of Fire * (NSE)"] = {
1895,
},
["Seal of Fire II * (NSE)"] = {
1896,
},
["Holy Flurry"] = {
1900,
},
["Holy Flurry II"] = {
1901,
},
["Holy Flurry IV"] = {
1902,
},
["Holy Flurry III"] = {
1904,
},
["Share Powers"] = {
1905,
},
["Debilitating Charge"] = {
1906,
},
["Righteous Aura III"] = {
1907,
},
["Staff Strike III (Disabled)"] = {
1918,
},
["Staff Strike V"] = {
1932,
},
["Twirling Novastrike II"] = {
1933,
},
["Teleport Anvilmar"] = {
1936,
},
["Fire Imp"] = {
1942,
},
["Rupture"] = {
1943,
8639,
8640,
8642,
11273,
11274,
11275,
14874,
14903,
15583,
1271514,
1272982,
},
["Greater Imp"] = {
1946,
},
["Greater Fire Imp"] = {
1948,
},
["Nether Imp"] = {
1952,
},
["Blink"] = {
1231199,
1231233,
1231235,
1231236,
1231237,
1231238,
1231239,
},
["Feint"] = {
1966,
6768,
8637,
11303,
25976,
},
["Bombard"] = {
1980,
},
["Fire II"] = {
1981,
},
["Fire III"] = {
1982,
},
["Fire IV"] = {
1983,
},
["Fire V"] = {
1984,
},
["Sniper Shot"] = {
1985,
7030,
7031,
7032,
1310687,
1310785,
1310786,
},
["Scatter Shot"] = {
1988,
19503,
23601,
462666,
1324499,
},
["Scatter Shot II"] = {
1989,
},
["Scatter Shot III"] = {
1990,
},
["Scatter Shot IV"] = {
1991,
},
["Scatter Shot V"] = {
1992,
},
["Dizzy Shot"] = {
1993,
},
["Dizzy Shot II"] = {
1994,
},
["Dizzy Shot III"] = {
1995,
},
["Hip Shot"] = {
1996,
},
["Hip Shot II"] = {
1997,
},
["Hip Shot III"] = {
1998,
},
["Head Shot"] = {
2000,
},
["Head Shot II"] = {
2001,
},
["Head Shot III"] = {
2002,
},
["Silencing Shot"] = {
2004,
},
["Blacksmithing"] = {
2018,
3100,
3538,
9785,
1240944,
1240955,
1240966,
1240979,
},
["Apprentice Blacksmith"] = {
2020,
},
["Journeyman Blacksmith"] = {
2021,
},
["Greater Heal"] = {
25983,
28809,
1220910,
1220911,
},
["Sap"] = {
2070,
6770,
11297,
1324482,
1324483,
1324484,
},
["Searing Totem"] = {
2075,
10439,
10440,
},
["Earthbind Totem"] = {
2076,
},
["Blind"] = {
1303286,
1305855,
},
["Stance Rage (+3 Off/Def)"] = {
2095,
},
["Eviscerate"] = {
2098,
6760,
6761,
6762,
8623,
8624,
8625,
11299,
11300,
15691,
15692,
27611,
1271520,
},
["Leatherworking"] = {
2108,
3104,
3811,
10662,
1240950,
1240961,
1240972,
1240985,
},
["Parry Mastery"] = {
2117,
4758,
4759,
},
["Flamestrike"] = {
2125,
},
["Holy Affinity"] = {
2123,
4786,
5919,
5920,
},
["Freeze"] = {
2132,
9454,
},
["Freeze II"] = {
2133,
},
["Freeze III"] = {
2134,
},
["Freeze IV"] = {
2135,
},
["Fire Blast"] = {
29633,
1318432,
},
["Counterspell"] = {
3576,
},
["Mending"] = {
1221798,
},
["Periodic Shadow Storm"] = {
2148,
},
["Handstitched Leather Boots"] = {
2149,
},
["Light Armor Kit"] = {
2152,
},
["Handstitched Leather Pants"] = {
2153,
2338,
},
["Journeyman Leatherworking"] = {
2154,
},
["Apprentice Leatherworking"] = {
2155,
},
["Fine Leather Cloak"] = {
2159,
},
["Embossed Leather Vest"] = {
2160,
},
["Embossed Leather Boots"] = {
2161,
},
["Embossed Leather Cloak"] = {
2162,
},
["Medium Armor Kit"] = {
2165,
},
["Toughened Leather Armor"] = {
2166,
},
["Gray Leather Boots"] = {
2167,
},
["Dark Leather Cloak"] = {
2168,
},
["Alchemy"] = {
2259,
3101,
3464,
11611,
1240943,
1240954,
1240965,
1240977,
},
["Apprentice Alchemist"] = {
2275,
},
["Journeyman Alchemist"] = {
2280,
},
["Elixir of Minor Strength"] = {
2329,
},
["Minor Mana Potion"] = {
2331,
2339,
},
["Minor Rejuvenation Potion"] = {
2332,
},
["Lesser Healing Potion"] = {
2341,
1244432,
},
["Sanctuary"] = {
1324940,
},
["Recipe: Elixir of Minor Fortitude"] = {
2363,
},
["Herbalism"] = {
2366,
2368,
2369,
2371,
3570,
9134,
11993,
13614,
1240949,
1240960,
1240971,
1240984,
},
["Lesser Strength"] = {
3161,
3162,
13371,
},
["Rejuvenation Potion"] = {
2597,
2599,
2600,
},
["Apprentice Herbalism"] = {
2372,
},
["Journeyman Herbalism"] = {
2373,
},
["Lesser Agility"] = {
3157,
3158,
13364,
1248403,
},
["Lesser Intellect"] = {
2376,
3165,
7773,
13363,
},
["Health"] = {
461312,
},
["Speed"] = {
17498,
1309728,
1328947,
},
["Resistance"] = {
11363,
13796,
},
["Generic"] = {
2382,
9125,
},
["Find Herbs"] = {
2383,
8387,
},
["Brown Linen Vest"] = {
2385,
2996,
},
["Linen Boots"] = {
2386,
},
["Linen Cloak"] = {
2387,
},
["Red Linen Shirt"] = {
2392,
},
["White Linen Shirt"] = {
2393,
},
["Blue Linen Shirt"] = {
2394,
},
["Barbaric Linen Vest"] = {
2395,
},
["Green Linen Shirt"] = {
2396,
},
["Reinforced Linen Cape"] = {
2397,
},
["Green Woolen Vest"] = {
2399,
},
["Transfer Power"] = {
2400,
},
["Woolen Boots"] = {
2401,
},
["Woolen Cape"] = {
2402,
},
["Gray Woolen Shirt"] = {
2406,
},
["Spotted"] = {
2425,
},
["Base Stealth"] = {
2426,
},
["Numbing Strike"] = {
2432,
},
["Numbing Strike II"] = {
2433,
},
["Numbing Strike III"] = {
2434,
},
["Numbing Strike IV"] = {
2435,
},
["Numbing Strike V"] = {
2436,
},
["Smashing Blow"] = {
2442,
},
["Smashing Blow II"] = {
2443,
},
["Smashing Blow III"] = {
2444,
},
["Smashing Blow IV"] = {
2445,
},
["Smashing Blow V"] = {
2446,
},
["Reckless Assault"] = {
2452,
},
["Reckless Assault II"] = {
2453,
},
["Reckless Assault III"] = {
2454,
},
["Reckless Assault IV"] = {
2455,
},
["Reckless Assault V"] = {
2456,
},
["Battle Stance"] = {
2457,
7165,
},
["Berserker Stance"] = {
2458,
7366,
},
["Offensive Stance"] = {
2469,
2470,
},
["Power Stance II"] = {
2473,
},
["Honorless Target"] = {
2479,
},
["Shoot Bow"] = {
2480,
},
["Find Treasure"] = {
2481,
},
["Stunning Smash"] = {
2507,
},
["Stunning Smash II"] = {
2508,
},
["Stunning Smash III"] = {
2509,
},
["Stunning Smash IV"] = {
2510,
},
["Stunning Smash V"] = {
2511,
},
["Divine Strike"] = {
2512,
2513,
2514,
2515,
2516,
},
["Crusader Strike"] = {
2537,
8823,
8824,
10336,
10337,
14517,
14518,
17281,
409914,
1234893,
1236182,
},
["Charred Wolf Meat"] = {
2538,
},
["Spiced Wolf Meat"] = {
2539,
},
["Roasted Boar Meat"] = {
2540,
},
["Coyote Steak"] = {
2541,
},
["Crab Cake"] = {
2544,
},
["Dry Pork Ribs"] = {
2546,
},
["Cooking"] = {
2550,
3102,
3413,
18260,
1240945,
1240956,
1240967,
1240980,
},
["Apprentice Cook"] = {
2551,
},
["Expert Cook"] = {
2552,
},
["Dodge!"] = {
2564,
},
["Shield Block"] = {
2565,
2570,
12169,
467891,
},
["Thrown"] = {
2567,
1303009,
},
["Parry!"] = {
2569,
2850,
},
["Mining"] = {
2575,
2576,
2577,
2578,
2579,
3564,
10248,
12560,
13611,
1235230,
1240951,
1240962,
1240973,
1240986,
1264639,
1272073,
},
["Find Minerals"] = {
2580,
8388,
},
["Apprentice Mining"] = {
2581,
},
["Journeyman Mining"] = {
2582,
},
["Waiting to Resurrect"] = {
2584,
21989,
1234325,
},
["Eye of Kilrogg Passive (DND)"] = {
2585,
},
["Touch of the Black Claw"] = {
2596,
},
["Rejuvenation (OLD)"] = {
2598,
},
["Sharpen Blade"] = {
2605,
},
["Shock"] = {
28159,
},
["Lightning Storm"] = {
2620,
2621,
6059,
},
["Dagger Strike (Disabled)"] = {
2627,
},
["Dagger Strike II (Disabled)"] = {
2628,
},
["Dagger Strike III (Disabled)"] = {
2629,
},
["Dagger Strike IV (Disabled)"] = {
2630,
},
["Dagger Strike IV"] = {
2634,
},
["Beast Slayer"] = {
2635,
4631,
4632,
4633,
4634,
4635,
4636,
},
["Dagger Strike V"] = {
2636,
},
["Dismiss Pet"] = {
2641,
36562,
},
["Multi-Shot"] = {
2643,
28751,
1236190,
1288961,
1289053,
1289055,
},
["Tame Pet (TEST)"] = {
2650,
},
["Elune's Grace"] = {
19357,
459706,
1272794,
1272804,
},
["Touch of Weakness"] = {
19318,
19323,
459714,
},
["Summon Tamed (TEST)"] = {
2654,
},
["Smelting"] = {
2656,
},
["Smelt Copper"] = {
2657,
},
["Smelt Silver"] = {
2658,
},
["Smelt Bronze"] = {
2659,
},
["Rough Sharpening Stone"] = {
2660,
},
["Copper Chain Belt"] = {
2661,
2744,
},
["Copper Chain Pants"] = {
2662,
2743,
},
["Copper Bracers"] = {
2663,
},
["Runed Copper Bracers"] = {
2664,
},
["Coarse Sharpening Stone"] = {
2665,
},
["Runed Copper Belt"] = {
2666,
},
["Rough Bronze Leggings"] = {
2668,
},
["Rough Bronze Cuirass"] = {
2670,
2750,
},
["Patterned Bronze Bracers"] = {
2672,
},
["Heavy Sharpening Stone"] = {
2674,
},
["Shining Silver Breastplate"] = {
2675,
},
["Holy Smash"] = {
2678,
2683,
2684,
2685,
2686,
3744,
},
["Bloodrage"] = {
2687,
29131,
},
["Mana Burn"] = {
4091,
},
["Holy Staff III"] = {
2694,
},
["Smash"] = {
2698,
2703,
2704,
2705,
2706,
3598,
18944,
1331318,
},
["Spirit Staff"] = {
2708,
},
["Spirit Staff II"] = {
2713,
},
["Spirit Staff III"] = {
2714,
},
["Spirit Staff IV"] = {
2715,
},
["Spirit Staff V"] = {
2716,
},
["Shadow Dagger"] = {
2718,
},
["Shadow Dagger II"] = {
2723,
},
["Shadow Dagger III"] = {
2724,
},
["Shadow Dagger IV"] = {
2725,
},
["Shadow Dagger V"] = {
2726,
},
["Shadow Staff"] = {
2732,
},
["Shadow Staff II"] = {
2733,
},
["Shadow Staff III"] = {
2734,
},
["Shadow Staff IV"] = {
2735,
},
["Shadow Staff V"] = {
2736,
},
["Copper Mace"] = {
2737,
},
["Copper Axe"] = {
2738,
},
["Copper Shortsword"] = {
2739,
},
["Bronze Mace"] = {
2740,
},
["Bronze Axe"] = {
2741,
},
["Bronze Shortsword"] = {
2742,
},
["INVIS Only ON"] = {
2763,
},
["Throw"] = {
2764,
10277,
15607,
15795,
16000,
19785,
22887,
},
["SHOWLABEL Only ON"] = {
2765,
},
["KJORDAN (TEST)"] = {
2766,
},
["Remove Curse"] = {
2786,
},
["Seal of Frost"] = {
2810,
},
["Seal of Frost II"] = {
2811,
},
["Bark of Doom"] = {
2816,
},
["Teach Bark of Doom"] = {
2817,
},
["Deadly Poison"] = {
2835,
25974,
},
["Deadly Poison II"] = {
2837,
},
["Heavy Armor Kit"] = {
3780,
3781,
},
["Periodic Thunderclap"] = {
2834,
},
["Creeping Pain"] = {
2838,
},
["Creeping Anguish"] = {
2840,
},
["Creeping Torment"] = {
2841,
},
["Poisons"] = {
2842,
2995,
364159,
1298494,
},
["Chant of Regeneration III"] = {
2857,
},
["Chant of Regeneration V"] = {
2859,
},
["Resist Fire II"] = {
2869,
},
["Light Leather"] = {
2881,
},
["Starfire"] = {
9877,
},
["(OLD) Magic Focus"] = {
2916,
4810,
},
["Rooting Attack"] = {
2923,
},
["Rooting Attack II"] = {
2927,
},
["Rooting Attack III"] = {
2928,
},
["Rooting Attack IV"] = {
2929,
},
["Devouring Plague"] = {
459713,
1219275,
},
["Dark Sacrifice"] = {
2946,
},
["Anti-Holy"] = {
2950,
},
["Bolt of Linen Cloth"] = {
2963,
},
["Bolt of Woolen Cloth"] = {
2964,
},
["Aura Leech (PT)"] = {
2969,
},
["Raptor Strike"] = {
2973,
14260,
14261,
14262,
14263,
14264,
14265,
14266,
14337,
409691,
409693,
409748,
409750,
409751,
409752,
409754,
409755,
415335,
415336,
415337,
415338,
415340,
415341,
415342,
415343,
},
["Wing Clip"] = {
2974,
14267,
14268,
14340,
27633,
1310180,
},
["Sprint"] = {
2983,
8696,
11305,
26542,
26543,
},
["Head Shot IV"] = {
3006,
},
["Longshot III"] = {
3007,
},
["Volley II"] = {
3013,
},
["Bombard II"] = {
3015,
},
["Immune Effect (TEST)"] = {
3017,
},
["Shoot (TEST)"] = {
3018,
19881,
},
["Debuff Nature (TEST)"] = {
3023,
},
["Use Soulstone"] = {
3026,
20758,
20759,
20760,
20761,
},
["Trueshot"] = {
3039,
3040,
3041,
3042,
3669,
},
["Rapid Fire"] = {
28755,
1227772,
},
["Detect"] = {
3050,
},
["Holy Word: Shield"] = {
3084,
},
["Rough Weightstone"] = {
3115,
},
["Coarse Weightstone"] = {
3116,
},
["Heavy Weightstone"] = {
3117,
},
["Tree Form (Passive)"] = {
3122,
},
["Parry"] = {
3124,
3127,
18848,
18849,
23547,
23548,
},
["Frost Breath"] = {
30101,
},
["Chilling Breath"] = {
1314858,
},
["Daunting Growl"] = {
3146,
},
["Rend Flesh"] = {
3147,
1236125,
1309069,
},
["Head Crack"] = {
3148,
9791,
16172,
},
["Furious Howl"] = {
3149,
24597,
24599,
24603,
24604,
24605,
24607,
24608,
24609,
},
["Rabies"] = {
1231324,
},
["Crazed Hunger"] = {
3151,
},
["Agility"] = {
3159,
11330,
13365,
},
["Strength"] = {
3163,
11331,
13372,
23793,
},
["Intellect"] = {
3167,
3168,
11393,
13366,
13606,
23798,
},
["Minor Troll's Blood Elixir"] = {
3170,
},
["Elixir of Wisdom"] = {
3171,
},
["Lesser Mana Potion"] = {
3173,
},
["Lesser Troll's Blood Elixir"] = {
3176,
},
["Elixir of Lesser Defense"] = {
3177,
},
["Recipe: Limited Invulnerability Potion"] = {
3183,
},
["Gouge Stun Test"] = {
3232,
},
["Evil Eye"] = {
3233,
},
["Nimble Reflexes"] = {
3238,
5990,
6264,
},
["Bloody Explosion"] = {
3240,
1260685,
},
["Ravage"] = {
3242,
3446,
6785,
6787,
8391,
9866,
9867,
24213,
24333,
1302500,
},
["Life Harvest"] = {
3243,
},
["Chicken"] = {
3245,
},
["Chicken Other"] = {
3246,
},
["Agonizing Pain"] = {
3247,
},
["Improved Blocking"] = {
3248,
3418,
3419,
3639,
446356,
},
["Shred"] = {
3252,
5221,
6595,
6800,
8992,
8993,
9829,
9830,
27555,
},
["Violent Shield Effect"] = {
3260,
},
["Ignite"] = {
11119,
},
["Blood Howl"] = {
3264,
448107,
},
["Linen Bandage"] = {
3275,
},
["Heavy Linen Bandage"] = {
3276,
3281,
},
["Wool Bandage"] = {
3277,
},
["Heavy Wool Bandage"] = {
3278,
},
["Apprentice First Aid"] = {
3279,
},
["Journeyman First Aid"] = {
3280,
},
["Violent Shield"] = {
3284,
},
["Bind"] = {
3286,
},
["Ghoul Form"] = {
3287,
},
["Heavy Copper Broadsword"] = {
3292,
},
["Copper Battle Axe"] = {
3293,
},
["Thick War Axe"] = {
3294,
3300,
},
["Heavy Bronze Mace"] = {
3296,
},
["Smelt Tin"] = {
3304,
},
["Smelt Iron"] = {
3307,
},
["Smelt Gold"] = {
3308,
},
["Copper Chain Boots"] = {
3319,
},
["Rough Grinding Stone"] = {
3320,
},
["Runed Copper Gauntlets"] = {
3323,
},
["Runed Copper Pants"] = {
3324,
},
["Coarse Grinding Stone"] = {
3326,
},
["Rough Bronze Shoulders"] = {
3328,
},
["Creature - Frog Form"] = {
3329,
},
["Silvered Bronze Boots"] = {
3331,
},
["Silvered Bronze Gauntlets"] = {
3333,
},
["Heavy Grinding Stone"] = {
3337,
3348,
},
["Curse of the Eye"] = {
3360,
10651,
10653,
1308704,
1308705,
1308707,
},
["Dummy NPC Summon"] = {
3361,
},
["Opening"] = {
3365,
1313969,
6247,
6477,
6478,
21651,
24390,
24391,
26868,
423088,
1221363,
1221732,
1234592,
1236393,
1269930,
1308379,
1309310,
1309978,
1310156,
1310491,
},
["Potion Strength II"] = {
3369,
},
["Boar Charge"] = {
3385,
25999,
},
["Spears"] = {
3386,
15990,
},
["Deadly Leech Poison"] = {
3388,
},
["Ward of the Eye"] = {
3389,
},
["Helcular's Spawn"] = {
3390,
},
["Thrash"] = {
3391,
1290533,
3417,
8876,
12787,
369079,
},
["Consume Flesh"] = {
3393,
3394,
4279,
4280,
4750,
},
["Crippling Poison"] = {
3420,
},
["Journeyman Cook"] = {
3412,
},
["Fiend Fury"] = {
3416,
},
["Crippling Poison II"] = {
3421,
},
["Tainted Howl"] = {
3424,
},
["Summon Flesh Eating Worms"] = {
3428,
},
["MACESTAFFSPECIAL (DND)"] = {
3440,
},
["Lesser Invisibility Potion"] = {
3448,
},
["Mana Potion"] = {
3452,
},
["Recipe: Mighty Troll's Blood Elixir"] = {
3456,
},
["Expert Alchemist"] = {
3465,
},
["Felstrom Resurrection"] = {
3488,
},
["Frenzied Rage"] = {
3490,
},
["Big Bronze Knife"] = {
3491,
},
["Summon Sloth"] = {
3499,
},
["Green Iron Bracers"] = {
3501,
},
["Green Iron Helm"] = {
3502,
},
["Green Iron Leggings"] = {
3506,
},
["Green Iron Hauberk"] = {
3508,
},
["Sloth Passive"] = {
3509,
},
["Sloth Effect"] = {
3510,
},
["Sludge Passive"] = {
3512,
},
["Sludge"] = {
3514,
},
["Summon Sludge"] = {
3527,
},
["Minions of Malathrom"] = {
3537,
},
["Expert Blacksmith"] = {
3539,
},
["Enraging Memories"] = {
3547,
},
["Skull Crack"] = {
3551,
15621,
1318182,
},
["Teleport: Ironforge"] = {
27597,
},
["Teleport: Undercity"] = {
3577,
27598,
},
["Expert Mining"] = {
3568,
},
["Smelt Steel"] = {
3569,
},
["Expert Herbalism"] = {
3571,
},
["Skin of Rock"] = {
3574,
447892,
},
["Torch Burst"] = {
3582,
},
["Deafening Screech"] = {
447589,
},
["Health II"] = {
16884,
},
["Distracting Pain"] = {
3603,
},
["Tendon Rip"] = {
3604,
1265038,
1265039,
1265040,
1265041,
1265042,
1265043,
1265045,
1265046,
1265047,
1265048,
},
["Summon Remote-Controlled Golem"] = {
3605,
},
["Attack"] = {
6603,
7389,
88163,
458491,
},
["Paralyzing Poison"] = {
3609,
},
["Minion of Morganth"] = {
3611,
},
["Bloodscalp Pet"] = {
3612,
},
["Poison Proc"] = {
3616,
7276,
11919,
11959,
13299,
},
["Quiet Suicide"] = {
3617,
},
["Self Stun"] = {
3618,
24883,
1284384,
},
["Skullsplitter Pet"] = {
3621,
},
["Beast Rage III"] = {
3630,
},
["Crystal Gaze"] = {
3635,
},
["Crystalline Slumber"] = {
3636,
},
["Improved Blocking III"] = {
3637,
},
["Speak with Heads"] = {
3644,
},
["Sling Mud"] = {
3650,
},
["Shield of Reflection"] = {
3651,
},
["Spirit of Old"] = {
3653,
},
["Summon Shield Guard"] = {
3655,
},
["Summon Spell Guard"] = {
3657,
},
["Summon Theurgist"] = {
3658,
},
["Mage Sight"] = {
3659,
},
["Create Soul Gem"] = {
3660,
},
["Cracking Stone"] = {
3671,
},
["Crumbling Stone"] = {
3672,
},
["Reduced to Rubble"] = {
3673,
},
["Black Arrow"] = {
20734,
},
["Dark Ritual"] = {
3714,
426633,
427718,
428090,
428131,
428221,
428226,
428229,
428238,
428252,
428297,
},
["Dark Ritual II"] = {
3715,
},
["Torment"] = {
7881,
7882,
7883,
7884,
11776,
11777,
},
["Debuff Holy Resist (TEST)"] = {
3719,
},
["Throw Syndicate Bomb"] = {
3720,
},
["Teleport Altar of the Tides"] = {
3721,
},
["Summon Syndicate Spectre"] = {
3722,
},
["Initialize Image"] = {
3730,
},
["Demon Breath"] = {
3733,
},
["Holy Resist"] = {
3741,
4540,
4541,
4542,
4543,
4544,
4545,
4546,
},
["Handstitched Leather Belt"] = {
3753,
},
["Linen Bag"] = {
3755,
},
["Embossed Leather Gloves"] = {
3756,
},
["Woolen Bag"] = {
3757,
3785,
},
["Embossed Leather Pants"] = {
3759,
3786,
},
["Hillman's Cloak"] = {
3760,
3787,
},
["Fine Leather Tunic"] = {
3761,
},
["Fine Leather Belt"] = {
3763,
},
["Hillman's Leather Gloves"] = {
3764,
},
["Dark Leather Belt"] = {
3766,
},
["Hillman's Shoulders"] = {
3768,
},
["Toughened Leather Gloves"] = {
3770,
},
["Green Leather Belt"] = {
3774,
},
["Green Leather Bracers"] = {
3776,
},
["Expert Leatherworking"] = {
3812,
},
["Small Silk Pack"] = {
3813,
},
["Poison Cloud"] = {
1291274,
28240,
1291313,
},
["Cured Light Hide"] = {
3816,
3821,
},
["Cured Medium Hide"] = {
3817,
3819,
},
["Cured Heavy Hide"] = {
3818,
3820,
},
["Throw Proximity Bomb"] = {
3823,
},
["Ward of Laze"] = {
3827,
},
["Bolt of Silk Cloth"] = {
3839,
},
["Heavy Linen Gloves"] = {
3840,
},
["Green Linen Bracers"] = {
3841,
},
["Handstitched Linen Britches"] = {
3842,
},
["Heavy Woolen Gloves"] = {
3843,
},
["Soft-soled Linen Boots"] = {
3845,
},
["Double-stitched Woolen Shoulders"] = {
3848,
},
["Heavy Woolen Pants"] = {
3850,
},
["Gloves of Meditation"] = {
3852,
},
["Azure Silk Gloves"] = {
8838,
},
["Spidersilk Boots"] = {
3855,
},
["Enchanter's Cowl"] = {
439103,
},
["Azure Silk Vest"] = {
3859,
},
["Long Silken Cloak"] = {
3861,
439094,
439095,
},
["Bolt of Mageweave"] = {
3865,
},
["Stylish Red Shirt"] = {
3866,
},
["Formal White Shirt"] = {
3871,
},
["Pattern: Shadow Hood"] = {
3900,
},
["Pattern: Spider Belt"] = {
3903,
},
["Tailoring"] = {
3908,
3909,
3910,
12180,
1240953,
1240964,
1240976,
1240988,
},
["Apprentice Tailoring"] = {
3911,
},
["Journeyman Tailoring"] = {
3912,
},
["Expert Tailoring"] = {
3913,
},
["Brown Linen Pants"] = {
3914,
},
["Brown Linen Shirt"] = {
3915,
},
["Rough Blasting Powder"] = {
3918,
},
["Rough Dynamite"] = {
3919,
},
["Crafted Light Shot"] = {
3920,
},
["Deprecated Solid Shot"] = {
3921,
},
["Handful of Copper Bolts"] = {
3922,
},
["Rough Copper Bomb"] = {
3923,
},
["Copper Tube"] = {
3924,
},
["Rough Boomstick"] = {
3925,
},
["Copper Modulator"] = {
3926,
},
["Coarse Blasting Powder"] = {
3929,
},
["Crafted Heavy Shot"] = {
3930,
},
["Coarse Dynamite"] = {
3931,
3994,
},
["Target Dummy"] = {
3932,
3995,
},
["Flying Tiger Goggles"] = {
3934,
},
["Deadly Blunderbuss"] = {
3936,
},
["Large Copper Bomb"] = {
3937,
},
["Bronze Tube"] = {
3938,
4000,
},
["Small Bronze Bomb"] = {
3941,
},
["Whirring Bronze Gizmo"] = {
3942,
},
["Heavy Blasting Powder"] = {
3945,
},
["Heavy Dynamite"] = {
3946,
},
["Crafted Solid Shot"] = {
3947,
},
["Silver-plated Shotgun"] = {
3949,
},
["Big Bronze Bomb"] = {
3950,
},
["Minor Recombobulator"] = {
4011,
},
["Bronze Framework"] = {
3953,
},
["Explosive Sheep"] = {
3955,
8209,
1236266,
},
["Green Tinted Goggles"] = {
3956,
},
["Iron Strut"] = {
3958,
},
["Discombobulator Ray"] = {
11595,
},
["Gyrochronatom"] = {
3961,
},
["Iron Grenade"] = {
3962,
},
["Compact Harvest Reaper Kit"] = {
3963,
},
["Deprecated BKP \"Impact\" Shot"] = {
3964,
},
["Advanced Target Dummy"] = {
3965,
4049,
},
["Big Iron Bomb"] = {
3967,
},
["Goblin Land Mine"] = {
10837,
21688,
},
["Mechanical Dragonling"] = {
23051,
},
["Silver Contact"] = {
3973,
},
["Crude Scope"] = {
3977,
},
["Standard Scope"] = {
3978,
},
["Engineering"] = {
4036,
4037,
4038,
12656,
1235244,
1240947,
1240958,
1240969,
1240982,
},
["Apprentice Engineer"] = {
4039,
},
["Journeyman Engineer"] = {
4040,
},
["Expert Engineer"] = {
4041,
},
["Detonation"] = {
1231292,
},
["Target Dummy Passive"] = {
4044,
},
["Target Dummy Effect"] = {
4045,
},
["Advanced Target Dummy Passive"] = {
4048,
},
["Explosive Sheep Passive"] = {
4051,
1236267,
},
["Summon Explosive Sheep"] = {
4052,
},
["Reverse Transformation"] = {
4058,
},
["Argus Shadow Mage Transform"] = {
4063,
},
["Guardian"] = {
4070,
},
["Frost Resistance"] = {
13923,
24446,
24447,
24448,
24449,
24475,
24476,
24477,
24478,
1296598,
},
["Compact Harvest Reaper"] = {
7979,
},
["Evasion"] = {
4086,
5277,
15087,
},
["Curse of Frailty"] = {
4089,
},
["Advanced Target Dummy Spawn Effect"] = {
4092,
},
["Reconstruction"] = {
4093,
},
["Enraging Bite"] = {
4101,
4731,
},
["Gore"] = {
4102,
4733,
417145,
431446,
446699,
},
["Flight of the Peregrine"] = {
4104,
4736,
},
["Rapid Gallop"] = {
4105,
4766,
6017,
},
["Tough Shell"] = {
4107,
4108,
4109,
4111,
4112,
4113,
4114,
4115,
4742,
4743,
4744,
4745,
},
["Bruise"] = {
4133,
4134,
4135,
4136,
4137,
4138,
4139,
4140,
4771,
4772,
4773,
4774,
},
["Feast of Prey"] = {
4142,
4143,
4768,
},
["Spider Poison"] = {
4144,
4425,
},
["Enraged Howl"] = {
4146,
4147,
4815,
},
["Growl of Fortitude"] = {
4148,
4715,
},
["Toughen Hide"] = {
4149,
4734,
},
["Eye Peck"] = {
4150,
4317,
4737,
},
["Guile of the Raptor"] = {
4153,
},
["Ferocity"] = {
4154,
4740,
16934,
19598,
456339,
},
["Tight Pinch"] = {
4159,
4746,
},
["Quick Snap"] = {
4160,
4161,
4748,
},
["Throw Rock"] = {
4164,
4775,
4776,
1267143,
1294171,
},
["Throw Rock II"] = {
4165,
},
["Vulnerable"] = {
4166,
4769,
470495,
},
["Web II"] = {
4168,
},
["Web III"] = {
4169,
},
["Cat's Agility"] = {
4171,
4172,
4173,
4174,
4175,
4176,
4177,
4178,
5055,
5056,
5057,
5058,
5059,
5060,
5061,
},
["Great Stamina"] = {
4187,
4188,
4189,
4190,
4191,
4192,
4193,
4194,
4195,
4196,
4197,
4198,
4199,
4200,
4201,
4202,
5041,
5042,
5048,
5049,
},
["Mighty Intellect"] = {
4204,
4205,
4206,
4207,
4208,
4210,
4211,
4212,
5069,
5070,
5071,
5072,
5073,
5074,
5075,
},
["Healing Tongue"] = {
4807,
4808,
},
["Indomitable Spirit"] = {
4222,
4223,
4224,
4225,
4226,
4227,
4228,
4229,
4231,
4233,
4234,
4236,
5084,
5085,
5086,
5087,
5088,
5089,
5090,
},
["Roar of Fortitude"] = {
4238,
4732,
},
["Vital Wound"] = {
4240,
4241,
4735,
},
["Pester"] = {
4242,
5998,
},
["Pester Effect"] = {
4243,
},
["Open Wound Effect"] = {
4244,
},
["Open Wound"] = {
4245,
4741,
6000,
1230102,
},
["Clenched Pinchers"] = {
4246,
4747,
},
["Physical Prowess"] = {
4247,
4248,
4249,
4250,
4251,
4252,
4253,
4262,
},
["OLDPhysical Prowess"] = {
4254,
},
["Mental Acuity"] = {
4263,
4264,
4265,
4266,
4267,
4268,
4269,
4270,
},
["Quickness"] = {
4281,
4777,
20582,
},
["Stomp"] = {
4282,
4283,
4767,
12612,
25056,
27993,
1228295,
1244416,
},
["Tendon Slice"] = {
4284,
4285,
4770,
},
["Poisonous Spit"] = {
4804,
},
["Axe Mastery"] = {
4289,
4290,
},
["Mace Mastery"] = {
4293,
4294,
},
["Dagger Mastery"] = {
4297,
4298,
},
["Sword Finesse"] = {
4301,
4302,
4303,
4304,
4305,
4306,
},
["Axe Finesse"] = {
4307,
4308,
4309,
},
["Strider Presence"] = {
4312,
4814,
},
["Rabid Maw"] = {
4315,
4316,
4816,
},
["Enchant Azure Agate"] = {
4319,
},
["Stasis Test"] = {
4321,
},
["Mace Finesse"] = {
4328,
4329,
4330,
},
["Axe Specialization"] = {
4334,
4335,
4336,
4337,
4338,
4339,
4340,
4341,
4342,
5428,
5429,
5430,
5431,
5432,
5433,
5513,
5521,
5522,
442876,
},
["Sword Specialization"] = {
4350,
4351,
4352,
4353,
4354,
4355,
4356,
4357,
4359,
4361,
4363,
4364,
5448,
5449,
5450,
5451,
5452,
5453,
442813,
1257049,
},
["Mace Specialization"] = {
4366,
4368,
4369,
4370,
4371,
4372,
4373,
4374,
4375,
4377,
5548,
5549,
5550,
5551,
5552,
5553,
5554,
442881,
},
["Dagger Specialization"] = {
4382,
4384,
4385,
4386,
4387,
4388,
4389,
4390,
442887,
},
["2H Axe Mastery"] = {
4398,
4400,
},
["2H Mace Mastery"] = {
4402,
4405,
},
["2H Sword Mastery"] = {
4406,
4408,
},
["Staff Mastery"] = {
4410,
4412,
},
["2H Axe Finesse"] = {
4414,
4416,
4417,
},
["2H Sword Power"] = {
4418,
4420,
4421,
4423,
},
["2H Mace Finesse"] = {
4426,
4428,
4429,
},
["Melee Finesse"] = {
4433,
4435,
4437,
},
["2H Axe Specialization"] = {
4440,
4442,
4443,
4444,
4445,
4446,
4447,
4448,
5340,
5341,
5342,
5343,
5344,
5345,
5346,
5427,
},
["2H Sword Specialization"] = {
4456,
4458,
4459,
4460,
4461,
4462,
4463,
4464,
5355,
5356,
5357,
5358,
5359,
5360,
5361,
},
["2H Mace Specialization"] = {
4472,
4474,
4475,
4476,
4477,
4478,
4479,
4480,
5348,
5349,
5350,
5351,
5352,
5353,
5354,
},
["Staff Specialization"] = {
4488,
4490,
4491,
4492,
4493,
4494,
4495,
4496,
4500,
},
["Target Dummy Spawn Effect"] = {
4507,
},
["Phase Shift"] = {
4511,
4630,
8611,
8612,
461637,
469605,
},
["Wide Sweep"] = {
4520,
},
["Demonic Immolation"] = {
4524,
},
["Demonic Immolation Passive"] = {
4525,
},
["Mass Dispell"] = {
4526,
},
["Strength of the Ages"] = {
4539,
},
["Nature Resist"] = {
4548,
4558,
4559,
4560,
4561,
4562,
4563,
4564,
},
["Shadow Resist"] = {
4550,
4572,
4573,
4574,
4575,
4576,
4577,
4578,
4625,
},
["Magic Resist"] = {
4579,
4580,
4581,
4582,
4583,
4584,
4585,
4586,
},
["Beast Slayer (OLD)"] = {
4637,
},
["Demon Slayer"] = {
4645,
4646,
4647,
4648,
4649,
4650,
},
["Demon Slayer (OLD)"] = {
4651,
4652,
},
["Dragon Slayer"] = {
4661,
4662,
4663,
4664,
4665,
4666,
},
["Dragon Slayer (OLD)"] = {
4667,
4668,
},
["Elemental Slayer"] = {
4678,
4680,
4681,
4683,
4684,
4685,
24991,
},
["Elemental Slayer (OLD)"] = {
4687,
4688,
},
["Giant Slayer"] = {
4697,
4699,
4700,
4701,
4702,
4703,
4710,
},
["Giant Slayer (OLD)"] = {
4705,
4706,
},
["Undead Slayer"] = {
4714,
4717,
4718,
4719,
4720,
4721,
4722,
},
["Undead Slayer (OLD)"] = {
4723,
},
["Shield Blocking"] = {
4760,
4762,
4763,
5794,
5795,
5796,
},
["Lightning Reflexes"] = {
4778,
4780,
5682,
5683,
5684,
5685,
5686,
5687,
13712,
19168,
},
["Fire Affinity"] = {
4788,
4790,
5842,
5843,
},
["Nature Affinity"] = {
4792,
4794,
5819,
5822,
5826,
},
["Frost Affinity"] = {
4796,
4798,
5872,
5873,
},
["Teleport"] = {
4801,
7791,
7794,
8195,
20449,
29216,
29273,
402392,
418408,
436680,
436750,
436751,
449162,
449165,
457010,
458884,
459160,
461064,
461067,
461351,
463626,
470459,
470460,
1222226,
1222332,
1222333,
1222334,
1222335,
1222395,
1222704,
1227703,
1228010,
1233840,
1234831,
1234865,
1281959,
1281960,
1281961,
1286513,
1286514,
1301659,
},
["Distracting Spit"] = {
4805,
4806,
},
["(Old) Magic Focus"] = {
4811,
},
["Fire Specialization"] = {
4832,
4834,
4835,
4836,
4837,
4838,
4839,
4840,
5844,
5845,
470789,
},
["Nature Specialization"] = {
4848,
4850,
4851,
4852,
4853,
4854,
4855,
4856,
5820,
5821,
5823,
5824,
},
["Frost Specialization"] = {
4864,
4866,
4867,
4868,
4869,
4870,
4871,
4872,
5874,
5875,
470788,
},
["Shadow Specialization"] = {
4880,
4882,
4883,
4884,
4885,
4886,
4887,
4888,
5891,
5892,
},
["Bow Mastery"] = {
4896,
4897,
},
["Gun Mastery"] = {
4900,
4902,
},
["Thrown Mastery"] = {
4904,
4907,
},
["Thrown Finesse"] = {
4909,
},
["Thrown Finesse II"] = {
4913,
},
["Thrown Finesse III"] = {
4914,
},
["Bow Power"] = {
4915,
4917,
4918,
4920,
},
["Gun Power"] = {
4921,
4922,
4923,
4924,
},
["Summon Cresting Exile"] = {
4928,
},
["Summon Burning Exile"] = {
4929,
},
["Summon Thundering Exile"] = {
4930,
},
["Summon Rumbling Exile"] = {
4931,
},
["Ward of Myzrael"] = {
4932,
},
["Prismatic Form: Fire"] = {
4933,
},
["Prismatic Form: Earth"] = {
4934,
},
["Prismatic Form: Water"] = {
4935,
},
["Prismatic Form: Thunder"] = {
4936,
},
["Summon Prismatic Exiles"] = {
4937,
},
["Myzrael Earthquake"] = {
4938,
},
["Summon Tamed Wolf"] = {
4946,
},
["Magic Backlash"] = {
4947,
},
["Summon Helcular's Puppets"] = {
4950,
},
["Helcular's Puppets Passive"] = {
4951,
},
["Helcular's Ward"] = {
4952,
},
["Fist of Stone"] = {
4955,
},
["Encasing Webs"] = {
4962,
},
["Draw from the Earth"] = {
4970,
},
["Healing Ward"] = {
4971,
5605,
6274,
11899,
438335,
},
["Healing Ward V Passive"] = {
4972,
11901,
},
["Filling"] = {
9582,
},
["Quick Flame Ward"] = {
4979,
},
["Quick Frost Ward"] = {
4980,
},
["Create Cleansing Totem"] = {
4983,
},
["Hammertoe's Sacrifice"] = {
4984,
},
["Summon Hammertoe's Spirit"] = {
4985,
},
["Unseen"] = {
4986,
},
["Cleanse"] = {
28787,
},
["[PH] Teleport to Orgrimmar"] = {
4996,
},
["[PH] Teleport to Booty Bay"] = {
4997,
},
["[PH] Teleport to Grom'Gol"] = {
4998,
},
["[PH] Teleport to Ratchet"] = {
4999,
},
["[PH] Teleport to Undercity"] = {
5000,
},
["Lotwil's Summoning"] = {
5001,
},
["Lotwil's Summon Complete"] = {
5002,
},
["Bunyanize"] = {
5003,
},
["Wands"] = {
5009,
1303011,
},
["Crossbows"] = {
5011,
1303010,
},
["Rhinag's Poison"] = {
5012,
},
["Healing Aura"] = {
5016,
5607,
6275,
11900,
15870,
},
["Divining Trance"] = {
5017,
364156,
},
["Shoot"] = {
5019,
1283679,
6660,
8995,
8996,
8997,
9008,
15547,
15620,
16100,
16496,
16572,
16767,
16768,
16772,
16775,
16776,
16777,
16778,
16779,
16780,
17353,
18561,
20463,
22121,
22411,
22907,
23073,
23337,
1213272,
1250266,
1272941,
1306284,
1316579,
1323246,
},
["Create Water of the Seers"] = {
5026,
},
["Disruption"] = {
1240830,
},
["Minor Scorpion Venom"] = {
5104,
5399,
},
["Crystal Flash"] = {
5106,
},
["Summon Living Flame"] = {
5110,
},
["Living Flame Passive"] = {
5111,
},
["Beast Tracking"] = {
5119,
10227,
},
["Undead Tracker"] = {
5120,
},
["Giant Tracker"] = {
5121,
},
["Demon Tracker"] = {
5122,
},
["Dragon Tracker"] = {
5123,
1234593,
},
["Elemental Tracker"] = {
5124,
},
["Interrupt (PT)"] = {
5133,
},
["Flash Bomb"] = {
29419,
},
["Detonate"] = {
1269507,
},
["Eject Sneed"] = {
5141,
},
["Trogg Form"] = {
5142,
},
["Arcane Missiles"] = {
25979,
},
["Beast Training"] = {
5149,
5300,
},
["Self Explosion"] = {
5162,
459178,
462379,
1250053,
},
["Knockdown"] = {
5164,
5951,
11428,
13360,
15753,
16790,
18812,
19128,
20276,
22592,
423631,
452857,
},
["Knockdown /Stun (TEST)"] = {
5165,
},
["Disguise"] = {
5170,
5670,
5671,
},
["Slice and Dice"] = {
5171,
6434,
6774,
},
["Bloodsail Companion"] = {
5172,
},
["Wrath"] = {
8906,
429248,
},
["Healing Touch"] = {
8904,
28719,
28742,
},
["Cyclone"] = {
5197,
5199,
1286042,
1289914,
},
["VanCleef's Allies"] = {
5200,
},
["MHTest01"] = {
5202,
},
["Test - Warrior 40"] = {
5205,
},
["Plant Seeds"] = {
1282389,
1282731,
1282732,
1282734,
},
["Challenging Roar"] = {
5209,
},
["Bash"] = {
5211,
6798,
8983,
8984,
440586,
447891,
1324487,
1324488,
1324490,
},
["Bear Hug"] = {
5214,
},
["Prowl"] = {
5215,
6783,
8152,
9913,
24450,
24451,
24452,
24453,
24454,
24455,
1264489,
},
["Tiger's Fury"] = {
5217,
417045,
1289238,
1312152,
},
["Frenzied Capo the Mean"] = {
5220,
},
["Play Dead"] = {
5224,
19822,
1225492,
1261698,
1261707,
},
["Track Humanoids"] = {
5225,
19883,
},
["Underwater Breathing"] = {
5227,
},
["Riposte"] = {
5237,
6187,
6569,
14251,
},
["Spell Break"] = {
5239,
5241,
},
["Battle Shout"] = {
5242,
6192,
6673,
9128,
11549,
11550,
11551,
24438,
25101,
26043,
26099,
27578,
},
["Intimidating Shout"] = {
5246,
19134,
20511,
29544,
1213465,
1270811,
},
["Inner Rage"] = {
5248,
11562,
11563,
},
["Stromgarde Militia Call"] = {
5250,
},
["Stromgarde Militia Call Effect"] = {
5251,
},
["Explosion"] = {
5255,
12158,
12159,
13259,
},
["Claw Cover"] = {
5256,
5398,
},
["Disarm (TEST)"] = {
5259,
},
["Distract (TEST)"] = {
5260,
},
["Fanatic Blade"] = {
5262,
},
["Defensive State (DND)"] = {
5301,
13358,
16092,
},
["Defensive State"] = {
5302,
},
["Execute"] = {
5308,
7160,
20647,
20658,
20660,
20661,
20662,
26651,
},
["Starburst"] = {
5334,
},
["Thick Skin"] = {
5363,
5364,
5365,
5366,
5367,
5368,
5369,
5370,
5378,
5380,
5381,
5382,
6037,
},
["Judgement of Light Intermediate"] = {
5373,
},
["Hand Snap"] = {
5376,
5377,
5383,
},
["Feign Death"] = {
5384,
},
["Healing Stream Totem"] = {
5396,
},
["Death Capsule"] = {
5395,
5397,
},
["Gazban Transform"] = {
5402,
},
["Gazban Water Form"] = {
5404,
},
["Replenish Mana II"] = {
5406,
},
["Quest - Sergra Darkthorn Spell"] = {
5408,
5409,
},
["Tree Form (Passive) 2"] = {
5420,
},
["Lacerate"] = {
5422,
24118,
24119,
24120,
414644,
414647,
415760,
468843,
1235826,
1235827,
1299332,
1328616,
1328617,
},
["Claw Grasp"] = {
5424,
},
["Quick Sidestep"] = {
5426,
},
["2H Sword Finesse"] = {
5454,
5455,
5456,
},
["2H Axe Power"] = {
5466,
5467,
5468,
},
["Cleave Armor"] = {
5480,
5508,
},
["Sword Power"] = {
5481,
5482,
5483,
},
["Bear Form"] = {
5487,
5488,
19179,
1289546,
1294092,
},
["Sense Undead"] = {
5503,
},
["Conjure Water"] = {
10141,
10142,
10143,
},
["Axe Power"] = {
5509,
5510,
5511,
},
["Fill Phial"] = {
5512,
},
["Savagery"] = {
5515,
},
["2H Mace Power"] = {
5527,
5528,
5529,
},
["Fade Out"] = {
5543,
},
["Mace Power"] = {
5545,
5546,
5547,
5555,
},
["Miring Mud"] = {
5567,
},
["Trample"] = {
5568,
15550,
464279,
1240687,
1262926,
},
["Script Test"] = {
5581,
},
["Glimpse of Instincts"] = {
5583,
},
["Dagger Power"] = {
5585,
5586,
5587,
5595,
},
["Serious Wound"] = {
5597,
5598,
},
["Healing Ward Passive"] = {
5608,
},
["Choose Power"] = {
5610,
},
["Gun Specialization"] = {
5626,
5630,
5631,
5632,
5633,
5634,
5635,
5636,
5637,
5638,
5639,
5640,
5641,
5642,
5643,
},
["Wisdom Aura"] = {
5644,
5647,
7326,
10276,
},
["Stunning Blast"] = {
5648,
5649,
},
["Bogling Passive"] = {
5667,
},
["Peasant Disguise"] = {
5668,
},
["Peon Disguise"] = {
5669,
},
["Mana Spring Totem"] = {
5678,
},
["Torch Burn"] = {
5680,
},
["Charge (TEST)"] = {
5696,
},
["Stunning Strike"] = {
5703,
},
["Lifestone Regeneration"] = {
5707,
},
["Swoop"] = {
5708,
18144,
23919,
},
["Staff Power"] = {
5715,
5716,
5717,
},
["Healthstone"] = {
1326057,
},
["Stunning Blow"] = {
5726,
5727,
},
["Crippling Curse"] = {
5738,
},
["Bow Specialization"] = {
5742,
5743,
5744,
5745,
5746,
5747,
5748,
5749,
5750,
5751,
5752,
5753,
5754,
5755,
5756,
},
["Crossbow Mastery"] = {
5757,
5758,
},
["Mind-numbing Poison"] = {
5763,
},
["Threatening Growl"] = {
5781,
},
["Teach Summon Felsteed"] = {
5785,
},
["Shield Defense"] = {
5786,
5787,
5788,
5789,
5790,
5791,
5807,
},
["OLDShield Defense"] = {
5792,
5793,
},
["Stone Skin"] = {
5810,
},
["Stone Skin Passive"] = {
5811,
},
["Nature Power"] = {
5812,
5813,
5814,
5815,
},
["Nature Focus"] = {
5816,
5817,
5818,
},
["Fire Focus"] = {
5834,
5837,
5838,
},
["Fire Power"] = {
5835,
5839,
5840,
5841,
},
["Frost Focus"] = {
5865,
5867,
5868,
11068,
},
["Frost Power"] = {
5866,
5869,
5870,
5871,
},
["Darkshore Frenzy"] = {
5888,
},
["Shadow Power"] = {
5896,
5898,
5899,
5900,
},
["Crazed"] = {
5915,
425218,
},
["Shadowstalker Stealth"] = {
5916,
},
["Shadowstalker Stab"] = {
5918,
},
["Holy Power"] = {
5923,
28789,
1226461,
},
["Holy Focus"] = {
5927,
5928,
5929,
},
["Flourish"] = {
5934,
},
["Shiv"] = {
5938,
424799,
424800,
},
["Evade"] = {
5941,
5942,
5943,
},
["Evade (OLD)"] = {
5944,
},
["Throwing Specialization"] = {
5952,
5953,
5954,
5955,
5956,
5957,
5958,
},
["Pickpocket (PT)"] = {
5967,
},
["Summon Ghost Saber"] = {
5968,
},
["Crossbow Specialization"] = {
5969,
5973,
5974,
5975,
5976,
5977,
5979,
},
["Crossbow Power"] = {
5970,
5971,
5972,
},
["rf"] = {
5978,
},
["Pierce Armor"] = {
6016,
1291730,
12097,
1288908,
1310195,
},
["Wand Specialization"] = {
6057,
6089,
6090,
6091,
6092,
6093,
6102,
6103,
6104,
6105,
6113,
14524,
},
["Wand Power"] = {
6094,
6097,
6098,
},
["Wand Mastery"] = {
6095,
6096,
},
["Far Sight (PT)"] = {
6115,
},
["Combat Swap (DND)"] = {
6119,
6123,
},
["Summon Vekniss Borer"] = {
6122,
},
["Eagle Eye (PT)"] = {
6145,
},
["INVIS Only OFF"] = {
6147,
},
["Quick Shots"] = {
6150,
},
["Sneaky"] = {
6151,
6153,
6155,
6156,
6157,
7203,
7204,
7205,
7206,
},
["Perceptive"] = {
6164,
6170,
6171,
6172,
6173,
7212,
},
["Serpentbloom Snake"] = {
6195,
},
["Closing"] = {
6233,
6246,
21652,
},
["Incineration"] = {
18459,
},
["Wisp Summon"] = {
6235,
},
["Form of the Moonstalker"] = {
6236,
},
["Speak with Animals"] = {
6238,
},
["Serpentbloom Snake Passive"] = {
6243,
},
["Force Target - Salute"] = {
6245,
},
["Fire Cannon"] = {
24731,
},
["Backhand"] = {
6253,
6753,
8208,
12461,
18103,
},
["Kodo Stomp"] = {
6266,
},
["Rushing Charge"] = {
6268,
8260,
1327726,
},
["Serpentine Cleansing"] = {
6270,
},
["Naralex's Awakening"] = {
6271,
8136,
},
["Eye of Yesmur (PT)"] = {
6272,
},
["Force Target - Talk"] = {
6273,
},
["Healing Ward IV Passive"] = {
6276,
},
["Bind Sight (PT)"] = {
6277,
},
["Pet Hardiness"] = {
6280,
6281,
6282,
6283,
6284,
6286,
6287,
6288,
6289,
6290,
},
["Rhahk'Zor Slam"] = {
6304,
},
["Blood Pact"] = {
7871,
7872,
7873,
11768,
11769,
},
["Pet Aggression"] = {
6311,
6312,
6314,
6315,
6316,
6317,
6318,
6319,
6320,
6321,
},
["Mana Feed"] = {
6327,
},
["Pet Recovery"] = {
6328,
6329,
6331,
6332,
6333,
6334,
6335,
6336,
6337,
6338,
},
["Thunder Clap"] = {
8198,
8204,
8205,
11580,
11581,
11582,
413589,
461810,
461826,
461827,
461828,
461829,
461830,
},
["Fear Ward"] = {
459699,
},
["Feedback"] = {
19345,
459703,
},
["[PH] Teleport to Menethil Harbor"] = {
6348,
},
["[PH] Teleport to Auberdine"] = {
6349,
},
["Venom's Bane"] = {
6354,
},
["Drink Disease Bottle"] = {
6355,
},
["Spell Immunity"] = {
6356,
6357,
},
["Seduction"] = {
6359,
},
["Soothing Kiss"] = {
6362,
7879,
11786,
11787,
},
["Faded"] = {
6408,
},
["Scorpid Poison"] = {
24584,
24588,
24589,
24641,
},
["Ashcrombe's Unlock"] = {
6421,
},
["Self Visual - Sleep 30s (DND)"] = {
6431,
},
["Smite Stomp"] = {
6432,
},
["Nimble Reflexes III"] = {
6433,
},
["Smite Slam"] = {
6435,
},
["Smite's Hammer"] = {
6436,
},
["Smite's Dual Wield Passive"] = {
6440,
},
["Explosive Shells"] = {
6441,
},
["Pet Resistance"] = {
6443,
6444,
6445,
6446,
6447,
6448,
6450,
6451,
6452,
6453,
},
["Ornate Spyglass"] = {
6458,
},
["Pacified"] = {
6462,
7056,
},
["Summon Rusty Chest"] = {
6464,
},
["Trapped Chest"] = {
6465,
},
["Axe Toss"] = {
6466,
},
["Unarmed Woodcutter"] = {
6467,
},
["Skeletal Miner Berserk"] = {
6468,
},
["Tiny Bronze Key"] = {
6470,
},
["Tiny Iron Key"] = {
6471,
},
["Razormane Wolf"] = {
6479,
1213466,
},
["[PH] Teleport to Felwood"] = {
6483,
},
["[PH] Teleport to Balthule"] = {
6484,
},
["Sarilus's Elementals Passive"] = {
6488,
},
["Sarilus's Elementals"] = {
6490,
},
["Feed Sarilus Effect"] = {
6497,
},
["Feed Sarilus Passive"] = {
6498,
},
["Boiled Clams"] = {
6499,
},
["Goblin Deviled Clams"] = {
6500,
},
["Battle Roar"] = {
6507,
},
["Blinding Powder"] = {
6510,
},
["Resist Poison"] = {
6513,
},
["Sharp Weapon +2"] = {
6514,
},
["Sharp Weapon +3"] = {
6515,
},
["Sharp Weapon +5"] = {
6516,
},
["Pearl-handled Dagger"] = {
6517,
},
["Pearl-clasped Cloak"] = {
6521,
},
["Ground Tremor"] = {
6524,
},
["Quest - Purge Visual"] = {
6528,
},
["Sling Dirt"] = {
6530,
},
["Net"] = {
6533,
1283364,
12024,
1303136,
},
["Lightning Cloud"] = {
434236,
},
["Summon Deepmoss Matriarch"] = {
6536,
},
["Call of the Forest"] = {
6537,
},
["Dig Trap"] = {
6538,
6539,
},
["Leap Target"] = {
6545,
},
["Pummel"] = {
6552,
6554,
12555,
15615,
19639,
19640,
},
["Debuff"] = {
364350,
},
["Decisive Strike"] = {
6563,
455987,
455989,
457191,
457612,
461330,
},
["Savage Blow"] = {
6565,
6567,
},
["Sunder"] = {
6571,
},
["Revenge"] = {
6572,
6574,
7379,
11600,
11601,
12170,
19130,
28844,
},
["Intimidating Growl"] = {
6576,
6577,
},
["Pierce Ankle"] = {
6580,
6581,
6582,
},
["Silithid Creeper Egg"] = {
6587,
},
["Summon Silithid Grub"] = {
6588,
},
["Silithid Swarm"] = {
6589,
10722,
},
["Silithid Swarm Passive"] = {
6590,
},
["Stance Rage Effect (+3)"] = {
6591,
},
["Stance Rage (+5 Def)"] = {
6592,
},
["Stance Rage (+5 Off)"] = {
6593,
},
["Stance Rage Effect (+5)"] = {
6594,
},
["Savannah Cub"] = {
6598,
},
["Salt Flats Racer Speed"] = {
6600,
},
["Salt Flats Racer Slow"] = {
6601,
},
["Salt Flats Racer Normal"] = {
6602,
},
["Self Visual - Sleep Until Cancelled  (DND)"] = {
6606,
},
["Lash"] = {
6607,
25852,
},
["Dropped Weapon"] = {
6608,
23365,
25057,
25655,
},
["Rage"] = {
16789,
1231242,
},
["Summon Deepmoss Baby"] = {
6629,
},
["Phasing Stealth"] = {
6634,
6718,
},
["Snare Poison"] = {
6645,
},
["Force Target - Bow"] = {
6655,
},
["Summon Serpent Messenger"] = {
6657,
},
["Barbaric Harness"] = {
6661,
},
["Survival Instinct"] = {
6664,
6666,
6669,
},
["Create Scroll"] = {
6671,
},
["Toxic Contagion"] = {
6672,
},
["Silithid Swarm Call"] = {
6677,
},
["Immunity: Disease"] = {
6681,
},
["Lesser Wizard's Robe"] = {
6690,
},
["Dimensional Portal"] = {
6700,
},
["Pathfinding"] = {
6711,
19559,
},
["Test of Faith"] = {
6714,
6716,
},
["[PH] Teleport to Theramore"] = {
6719,
},
["Silence"] = {
1224125,
},
["Head Butt"] = {
6730,
11650,
25788,
},
["Identify Brood"] = {
6741,
},
["Bloodlust"] = {
1245940,
1325968,
},
["Test Combo"] = {
6747,
},
["Test Finishing"] = {
6748,
},
["Wide Swipe"] = {
6749,
},
["Wide Swipe Passive"] = {
6750,
},
["Weak Poison Proc"] = {
6752,
},
["Slap!"] = {
6754,
},
["Tell Joke"] = {
6755,
},
["Create House (TEST)"] = {
6757,
},
["Party Fever Effect"] = {
6759,
},
["Test of Lore"] = {
6766,
},
["Maul"] = {
6807,
6808,
6809,
7092,
8972,
9745,
9880,
9881,
12161,
15793,
17156,
20751,
27553,
1242907,
1289144,
},
["Coat of Thistlefur"] = {
6813,
},
["Corrupted Strength"] = {
6816,
},
["Corrupted Agility"] = {
6817,
},
["Corrupted Intellect"] = {
6818,
},
["Corrupted Stamina"] = {
6819,
23244,
},
["Corrupted Agility Passive"] = {
6820,
},
["Corrupted Strength Passive"] = {
6821,
},
["Corrupted Stamina Passive"] = {
6822,
23245,
},
["Corrupted Intellect Passive"] = {
6823,
},
["Self Visual - Stun 10s (DND)"] = {
6844,
},
["Strength of Stone"] = {
6864,
},
["Create Tuber"] = {
6900,
},
["Krazek's Drug"] = {
6903,
},
["Summon Illusionary Nightmare"] = {
6905,
},
["Force of Nature"] = {
1281765,
1281782,
1319550,
},
["Hide"] = {
6920,
},
["Shadowhorn Charge"] = {
6921,
},
["Growl of Fortitude Proc"] = {
6923,
},
["Remove Polymorph"] = {
6924,
},
["Gift of the Xavian"] = {
6925,
},
["Shadowstalker Slash"] = {
6927,
462586,
},
["Nalpak (TEST)"] = {
6954,
},
["Gnome Car Camera"] = {
6955,
},
["Blood Leech"] = {
11015,
11898,
22644,
437715,
},
["Knockdown Proc"] = {
6961,
7095,
},
["Pet Summoned"] = {
6962,
},
["Charm Beast"] = {
6973,
},
["Feinting Strike"] = {
6995,
},
["Explosive Shot"] = {
6997,
},
["Tamed Pet Passive (DND)"] = {
7000,
8875,
17206,
17208,
17209,
17210,
17211,
17212,
17214,
17215,
17216,
17217,
17218,
17219,
17220,
17221,
17222,
17223,
18727,
18728,
18729,
18730,
18735,
18736,
18737,
18738,
18739,
18740,
18741,
18742,
19007,
19432,
19433,
19580,
19581,
19582,
19589,
19591,
20782,
20784,
409365,
412729,
444831,
},
["Stoneform"] = {
7020,
20594,
},
["Goblin Car Camera"] = {
7022,
},
["Charm+ (TEST)"] = {
7033,
},
["Goblin Racer Cheer"] = {
7035,
},
["Gnome Racer Cheer"] = {
7036,
},
["Summon Haunting Spirit"] = {
7067,
},
["Summon Tervosh's Minion"] = {
7076,
},
["Simple Teleport"] = {
7077,
7141,
12980,
},
["Simple Teleport Group"] = {
7078,
7143,
},
["Simple Teleport Other"] = {
7079,
},
["Encage"] = {
16045,
16068,
},
["Quillboar Channeling"] = {
7083,
},
["Damage Car"] = {
7084,
},
["Intimidation"] = {
24394,
1324494,
},
["Sneak"] = {
7104,
7939,
8218,
11013,
22766,
1256991,
},
["Fake Shot"] = {
7105,
8682,
},
["Blood Tap"] = {
28470,
},
["Handstitched Leather Vest"] = {
7126,
},
["Illusion Passive"] = {
7131,
},
["Summon Lupine Delusions"] = {
7132,
},
["Dark Leather Pants"] = {
7135,
},
["Shadow Charge"] = {
7137,
},
["Expose Weakness"] = {
409504,
409507,
409959,
},
["Stone Slumber"] = {
7144,
},
["Diving Sweep"] = {
7145,
},
["Guardian Pants"] = {
7147,
439114,
439115,
},
["Barbaric Shoulders"] = {
7151,
},
["CreatureSpecial"] = {
7155,
},
["Guardian Gloves"] = {
7156,
},
["Draught of Water Breathing"] = {
7179,
},
["Greater Healing Potion"] = {
7182,
},
["Lost Control"] = {
7184,
},
["Mithril Spurs"] = {
7215,
},
["Iron Shield Spike"] = {
9784,
},
["Weapon Counterweight"] = {
7217,
},
["Golden Scale Bracers"] = {
7223,
},
["ABOUT TO SPAWN"] = {
7265,
},
["Duel"] = {
7266,
},
["Grovel"] = {
7267,
},
["Dust Cloud"] = {
1265899,
1265901,
1265902,
1265903,
1265904,
1265907,
1265908,
1265909,
1265911,
1265913,
},
["Harvest Swarm"] = {
7277,
},
["Summon Harvester Swarm"] = {
7278,
},
["Shrink"] = {
7289,
8066,
10096,
11892,
13010,
15802,
24054,
},
["Soul Siphon"] = {
17804,
403863,
1270576,
},
["Zombie Form"] = {
7293,
},
["Food Idle"] = {
7336,
7337,
7338,
7339,
},
["Gnomish"] = {
7340,
},
["Troll"] = {
7341,
},
["Wide Slash"] = {
7342,
11837,
25814,
},
["Recombobulate"] = {
7344,
},
["Cozy Fire"] = {
7353,
7358,
1232234,
},
["Stuck"] = {
7355,
},
["Guard Call"] = {
7356,
},
["Bright Campfire"] = {
7359,
7361,
25085,
},
["Light Torch"] = {
462387,
},
["Defensive Stance Passive"] = {
7376,
},
["Berserker Stance Passive"] = {
7381,
},
["Overpower"] = {
7384,
7887,
11584,
11585,
14895,
17198,
24407,
1282733,
},
["Sunder Armor"] = {
7386,
1283390,
7405,
8380,
11596,
11597,
11971,
13444,
15502,
15572,
16145,
21081,
24317,
25051,
27991,
365663,
},
["Find Brother"] = {
7392,
},
["Spinning Slash"] = {
7394,
},
["Birth"] = {
7398,
20480,
26047,
26262,
26586,
1265981,
},
["Heavy Copper Maul"] = {
7408,
},
["Enchanting"] = {
7411,
7412,
7413,
13920,
1240946,
1240957,
1240968,
1240981,
},
["Apprentice Enchanting"] = {
7414,
},
["Journeyman Enchanting"] = {
7415,
},
["Expert Enchanting"] = {
7416,
},
["Inferior Stamina"] = {
7419,
},
["Runed Copper Rod"] = {
7421,
},
["Minor Absorption"] = {
7423,
7445,
},
["Minor Deflection"] = {
7427,
},
["Arclight Spanner"] = {
7430,
},
["Minor Beast Slayer"] = {
7433,
},
["Imbue Weapon - Beastslayer"] = {
7434,
},
["Break Stuff"] = {
7437,
},
["Minor Resistance"] = {
7438,
7452,
},
["Imbue Cloak - Minor Resistance"] = {
7439,
},
["Minor Intellect"] = {
7442,
7792,
},
["Lesser Absorption"] = {
7446,
7447,
},
["Imbue Chest - Lesser Absorb"] = {
7448,
},
["Minor Spirit"] = {
7450,
7456,
},
["Minor Stamina"] = {
7455,
},
["Increased Strength 01"] = {
7464,
},
["Increased Strength 02"] = {
7465,
},
["Increased Strength 03"] = {
7466,
},
["Increased Intellect 01"] = {
7468,
},
["Increased Intellect 02"] = {
7469,
},
["Increased Intellect 03"] = {
7470,
},
["Increased Agility 01"] = {
7471,
},
["Increased Agility 02"] = {
7472,
},
["Increased Agility 03"] = {
7473,
},
["Increased Spirit 01"] = {
7474,
},
["Increased Spirit 02"] = {
7475,
},
["Increased Spirit 03"] = {
7476,
},
["Increased Stamina 01"] = {
7477,
},
["Increased Stamina 02"] = {
7478,
},
["Increased Stamina 03"] = {
7479,
},
["dmg"] = {
7482,
},
["Increased Agility 04"] = {
7490,
},
["Increased Agility 05"] = {
7491,
},
["Increased Agility 06"] = {
7492,
},
["Increased Agility 07"] = {
7493,
},
["Increased Intellect 04"] = {
7494,
},
["Increased Intellect 05"] = {
7495,
},
["Increased Intellect 06"] = {
7496,
},
["Increased Intellect 07"] = {
7497,
},
["Increased Spirit 04"] = {
7498,
},
["Increased Spirit 06"] = {
7500,
},
["Increased Spirit 07"] = {
7501,
},
["Increased Stamina 04"] = {
7502,
},
["Increased Stamina 05"] = {
7503,
},
["Increased Stamina 06"] = {
7504,
},
["Increased Stamina 07"] = {
7505,
},
["Increased Strength 04"] = {
7506,
},
["Increased Strength 05"] = {
7507,
},
["Increased Strength 06"] = {
7508,
},
["Increased Strength 07"] = {
7509,
},
["Increased Defense"] = {
7511,
7513,
7514,
7515,
7516,
7517,
7518,
13383,
13384,
13385,
13386,
13387,
13388,
13389,
13390,
14249,
15804,
17513,
18185,
18196,
18369,
21407,
21408,
21409,
21410,
21411,
21412,
21413,
21414,
21415,
21416,
21417,
21418,
21419,
21420,
21421,
21422,
21423,
21424,
24774,
24775,
1324288,
},
["Increased 1H Sword"] = {
7520,
7523,
7525,
7527,
14121,
15763,
15764,
15765,
15896,
15897,
15898,
15899,
15900,
15901,
15902,
15903,
15904,
15905,
18061,
1324675,
},
["Increased 2H Sword"] = {
7529,
7562,
7564,
7566,
15769,
15770,
15771,
15772,
15937,
15938,
15939,
15940,
15941,
15942,
15943,
15944,
15945,
15946,
},
["Increased 1H Mace"] = {
7532,
7544,
7546,
7548,
15694,
15760,
15761,
15762,
15886,
15887,
15888,
15889,
15890,
15891,
15892,
15893,
15894,
15895,
},
["Increased 2H Mace 01"] = {
7533,
},
["Increased Dagger"] = {
7534,
7573,
7574,
7576,
7578,
14051,
15717,
15776,
15777,
15778,
15948,
15949,
15950,
15951,
15952,
15953,
15954,
15955,
},
["Increased Bow"] = {
7535,
7568,
7569,
7570,
7571,
7572,
15947,
17369,
17818,
},
["Increased Gun"] = {
7536,
7579,
7580,
7581,
7582,
7583,
7584,
27743,
},
["Increased 1H Axe"] = {
7538,
7540,
13500,
14048,
15758,
15759,
15871,
15873,
15874,
15875,
15877,
15879,
15880,
15881,
15882,
15883,
15884,
15885,
},
["Increased 2H Axe 01"] = {
7549,
},
["Increased 2H Axe"] = {
7550,
7552,
7554,
14817,
15766,
15767,
15768,
15907,
15909,
15912,
15913,
15914,
15916,
15917,
15919,
15920,
15921,
},
["Increased 2H Mace"] = {
7556,
7558,
7560,
14124,
15773,
15774,
15775,
15922,
15923,
15924,
15925,
15926,
15927,
15928,
15929,
15930,
15931,
},
["Increased Damage - Beast 02"] = {
7590,
},
["Increased Damage - Beast 04"] = {
7591,
},
["Increased Damage - Beast 06"] = {
7592,
},
["Increased Damage - Beast 08"] = {
7593,
},
["Increased Damage - Beast 10"] = {
7594,
},
["Increased Damage - Beast 12"] = {
7595,
},
["Increased Damage - Beast 14"] = {
7596,
},
["Increased Critical 1"] = {
7597,
9132,
},
["Increased Critical 2"] = {
7598,
},
["Increased Critical 3"] = {
7599,
},
["Increased Critical 4"] = {
7600,
},
["Fishing"] = {
7620,
1283866,
7731,
7732,
13615,
18248,
24303,
1229271,
1240948,
1240959,
1240970,
1240983,
},
["Brown Linen Robe"] = {
7623,
},
["White Linen Robe"] = {
7624,
},
["Explode"] = {
7670,
},
["Transformation"] = {
16794,
1221466,
1221467,
1221468,
1222240,
1222241,
1222273,
1222280,
1222282,
1222283,
1235689,
1237702,
},
["Nether Gem"] = {
7673,
},
["Increase Healing 2"] = {
7675,
},
["Increase Healing 4"] = {
7676,
},
["Increase Healing 7"] = {
7677,
},
["Increase Healing 9"] = {
7678,
},
["Increase Healing 11"] = {
7679,
},
["Increase Healing 13"] = {
7680,
},
["Increase Healing 15"] = {
7681,
},
["Increase Fire Dam 1"] = {
7683,
},
["Increase Fire Dam 3"] = {
7684,
},
["Increase Fire Dam 4"] = {
7685,
},
["Increase Fire Dam 6"] = {
7686,
},
["Increase Fire Dam 7"] = {
7687,
},
["Increase Fire Dam 9"] = {
7688,
},
["Increase Fire Dam 10"] = {
7689,
},
["Increase Nature Dam 1"] = {
7690,
},
["Increase Nature Dam 3"] = {
7691,
},
["Increase Nature Dam 4"] = {
7692,
},
["Increase Nature Dam 6"] = {
7693,
},
["Increase Nature Dam 7"] = {
7694,
},
["Increase Nature Dam 9"] = {
7695,
},
["Increase Nature Dam 10"] = {
7696,
},
["Increase Frost Dam 1"] = {
7697,
},
["Increase Frost Dam 3"] = {
7698,
},
["Increase Frost Dam 4"] = {
7699,
},
["Increase Frost Dam 6"] = {
7700,
},
["Increase Frost Dam 7"] = {
7701,
},
["Increase Frost Dam 9"] = {
7702,
},
["Increase Frost Dam 10"] = {
7703,
},
["Increase Shadow Dam 1"] = {
7704,
},
["Increase Shadow Dam 3"] = {
7705,
},
["Increase Shadow Dam 4"] = {
7706,
},
["Increase Shadow Dam 6"] = {
7707,
},
["Increase Shadow Dam 7"] = {
7708,
},
["Increase Shadow Dam 10"] = {
7709,
},
["Increase Shadow Dam 9"] = {
7710,
},
["Ritual of Summoning Effect"] = {
7720,
},
["Add Fire Dam - Weap 06"] = {
7722,
},
["Add Fire Dam - Weap 08"] = {
7723,
},
["Add Fire Dam - Weap 10"] = {
7724,
},
["Add Fire Dam - Weap 12"] = {
7725,
},
["Add Fire Dam - Weap 14"] = {
7726,
},
["Apprentice Fishing"] = {
7733,
},
["Journeyman Fishing"] = {
7734,
},
["Expert Fishing"] = {
7736,
},
["Fishing Poles"] = {
7738,
},
["Summoned Demon"] = {
7741,
},
["Frost Visual State"] = {
7742,
},
["Immunity: Shadow"] = {
7743,
},
["Will of the Forsaken"] = {
7744,
},
["Lesser Stamina"] = {
7747,
13369,
},
["Summon Gunther's Visage"] = {
7762,
},
["Teach Summon Imp"] = {
7763,
},
["Projection"] = {
7765,
},
["Lesser Wisdom"] = {
7768,
},
["Imbue Bracers - Minor Wisdom OLD"] = {
7769,
},
["Minor Agility"] = {
7778,
},
["Minor Strength"] = {
7780,
},
["Beastslayer"] = {
7784,
},
["Runed Silver Rod"] = {
7795,
},
["Flameblade"] = {
7829,
7874,
7875,
},
["Lash of Pain"] = {
7876,
7877,
7878,
11781,
11782,
11783,
},
["Rough Bronze Boots"] = {
7817,
},
["Silver Rod"] = {
7818,
},
["Fishing Skill +5"] = {
7823,
},
["Blacksmithing Skill +10"] = {
7824,
},
["Fishing Skill +15"] = {
7825,
},
["Fishing Skill +20"] = {
7826,
},
["Blackmouth Oil"] = {
7836,
},
["Fire Oil"] = {
7837,
},
["Swim Speed Potion"] = {
7841,
},
["Fire Damage Bonus"] = {
7843,
},
["Elixir of Fire Power"] = {
7845,
},
["Lesser Spirit"] = {
7847,
7851,
1248237,
},
["Absorption"] = {
7848,
7849,
1249072,
1249073,
},
["Stamina"] = {
7850,
13370,
},
["Lesser Resistance - Fire"] = {
7852,
},
["Imbue Chest - Lesser Spirit"] = {
7853,
},
["Imbue Chest - Absorb"] = {
7855,
},
["Imbue Cloak - Lesser Protection"] = {
7865,
},
["Summon Tamed Bear"] = {
7903,
},
["Summon Tamed Bird"] = {
7904,
},
["Summon Tamed Boar"] = {
7905,
},
["Summon Tamed Cat"] = {
7906,
},
["Summon Tamed Crab"] = {
7907,
},
["Summon Tamed Crocilisk"] = {
7908,
},
["Summon Tamed Gorilla"] = {
7909,
},
["Summon Tamed Raptor"] = {
7910,
},
["Summon Tamed Scorpid"] = {
7911,
},
["Summon Tamed Spider"] = {
7912,
},
["Summon Tamed Tallstrider"] = {
7913,
},
["Summon Tamed Turtle"] = {
7915,
},
["Summon Tamed Zhevra"] = {
7916,
},
["Shoot Gun"] = {
7918,
},
["Shoot Crossbow"] = {
7919,
},
["Mebok Smart Drink"] = {
7920,
},
["Charge Stun"] = {
7922,
411688,
},
["Flight Visual State"] = {
7923,
},
["Expert First Aid"] = {
7925,
},
["Silk Bandage"] = {
7928,
},
["Anti-Venom"] = {
7934,
},
["Fatal Bite"] = {
7938,
1283327,
16495,
20539,
1295065,
},
["Immunity: Frost"] = {
7940,
},
["Immunity: Nature"] = {
7941,
},
["Immunity: Fire"] = {
7942,
},
["Evolving Ectoplasm (Red)"] = {
7943,
},
["Evolving Ectoplasm (Blue)"] = {
7944,
},
["Evolving Ectoplasm (Green)"] = {
7945,
},
["Evolving Ectoplasm (Black)"] = {
7946,
},
["Pause"] = {
7950,
},
["Azrethoc's Stomp"] = {
7961,
},
["Break Big Stuff"] = {
7962,
},
["Smoke Bomb"] = {
7964,
8817,
422603,
},
["Cobrahn Serpent Form"] = {
7965,
},
["Summon Evolving Ectoplasm"] = {
7968,
},
["Summon Nightmare Ectoplasm"] = {
7969,
},
["Summon Deviate Shambler"] = {
7970,
},
["Summon Deviate Dreadfang"] = {
7971,
},
["Summon Deviate Venomwing"] = {
7972,
},
["Summon Deviate Viper"] = {
7973,
},
["Azrethoc's Flight"] = {
7974,
},
["Summon Party Bot"] = {
7975,
},
["Summon Party Bot - summon effect"] = {
7976,
},
["Party Bot Message - DANCE"] = {
7977,
},
["Slowing Poison"] = {
8601,
},
["Summon Treant Ally"] = {
7993,
},
["Flametongue Weapon"] = {
8032,
436519,
},
["Earth Shock"] = {
408693,
1219379,
},
["Lightning Shock"] = {
8061,
10593,
10594,
},
["Invigorate"] = {
28816,
28817,
},
["Party Time!"] = {
8067,
},
["Stoneskin Totem"] = {
8073,
},
["Stoneskin"] = {
28995,
1251657,
},
["Fishing Skill +25"] = {
8082,
},
["Fishing Skill +50"] = {
8083,
},
["Fishing Skill +75"] = {
8084,
},
["Fishing Skill +100"] = {
8085,
},
["Aquadynamic Fish Attractor"] = {
9271,
},
["Spirit"] = {
13368,
23797,
},
["Grasping Vines"] = {
8142,
22924,
},
["Tremor Totem"] = {
78156,
},
["Super Invis"] = {
8149,
24235,
26222,
},
["Surprise Attack"] = {
8151,
},
["Owl Form"] = {
8153,
},
["Disease Cleansing Totem"] = {
8173,
},
["Sapta Sight"] = {
9735,
},
["Elemental Spirit Invisibility"] = {
8203,
},
["Savannah Cubs"] = {
8210,
},
["Enlarge"] = {
8365,
16366,
25462,
},
["Rapid Cast"] = {
8215,
},
["Owl Companion"] = {
8217,
},
["Flip Out"] = {
8219,
8220,
},
["Yaaarrrr"] = {
8221,
8222,
},
["Oops!"] = {
8223,
},
["Cowardice"] = {
8224,
15709,
},
["Fake Death"] = {
8226,
},
["Flametongue Totem"] = {
79431,
},
["Windfury Weapon"] = {
16363,
439440,
439441,
},
["Shield Slam"] = {
8242,
1283081,
15655,
23922,
23923,
23924,
23925,
446354,
1213462,
1236179,
},
["Strong Cleave"] = {
8255,
},
["Whirling Barrage"] = {
8259,
11410,
},
["Elemental Protection Totem"] = {
8262,
},
["Elemental Protection Totem Aura"] = {
8263,
},
["Summon Earth Rumbler"] = {
8270,
},
["Summon Wind Howler"] = {
8271,
},
["Bonus Dodge"] = {
8273,
},
["Summon Tamed Battleboar"] = {
8274,
},
["Summon Tamed Hyena"] = {
8276,
},
["Invisibility Detection"] = {
8278,
9436,
},
["Stealth Detection"] = {
8279,
469789,
},
["Sonic Burst"] = {
8281,
23918,
468012,
},
["Rampage"] = {
8285,
25744,
426940,
427070,
},
["Summon Boar Spirit"] = {
8286,
},
["dmg2"] = {
8295,
},
["Mass Smelt Copper OLD"] = {
8296,
},
["Rock Skin"] = {
8314,
},
["Perm. Illusion Dreadlord"] = {
8321,
},
["Ghost"] = {
8326,
9036,
20584,
1222773,
1278162,
},
["Practice Lock"] = {
8334,
},
["Mobility Malfunction"] = {
8346,
},
["Target Lock"] = {
8347,
},
["Fire Nova"] = {
408339,
409938,
},
["Adjust Attitude"] = {
8352,
},
["Calm Hostility"] = {
8353,
},
["Incite Hostility"] = {
8354,
},
["Exploit Weakness"] = {
8355,
24016,
470537,
},
["Left for Dead"] = {
8359,
8555,
},
["Summon Aqua Guardian"] = {
8372,
},
["Mana Shield (PT)"] = {
8373,
},
["Arcing Smash"] = {
8374,
16169,
28168,
},
["Earthgrab Totem"] = {
8376,
8378,
},
["Earthgrab"] = {
8377,
1269433,
},
["Attacking"] = {
8386,
},
["Hyper Coward"] = {
8392,
},
["Summon Ivory Tallstrider"] = {
8396,
},
["Forked Lightning"] = {
407767,
407771,
},
["Simple Dress"] = {
8465,
},
["White Woolen Dress"] = {
8467,
},
["White Swashbuckler's Shirt"] = {
8483,
},
["Red Swashbuckler's Shirt"] = {
8489,
},
["Windfury Totem"] = {
8516,
10608,
10610,
78159,
},
["Barleybrew Scalder"] = {
8553,
},
["Drinking Barleybrew Scalder"] = {
8554,
},
["Symbol of Life"] = {
1272441,
},
["Summon Moonstalker Runt"] = {
8594,
},
["Vengeance"] = {
16909,
20049,
20050,
426195,
426469,
1231201,
},
["Thistlefur Death"] = {
8603,
},
["Recipe: Herb Baked Egg"] = {
8605,
},
["Summon Cyclonian"] = {
8606,
},
["Cyclone Visual Spawn (DND)"] = {
8609,
},
["Skinning"] = {
8613,
8617,
8618,
10768,
13697,
1240952,
1240963,
1240974,
1240987,
1248530,
1300766,
},
["Apprentice Skinning"] = {
8615,
},
["Journeyman Skinning"] = {
8619,
},
["Expert Skinning"] = {
8620,
},
["Backstab (TEST)"] = {
8627,
},
["Send Fray Combatant"] = {
8645,
},
["Snap Kick"] = {
8646,
15618,
24671,
27620,
},
["Expose Armor"] = {
8647,
8648,
8649,
8650,
8651,
8652,
11197,
11198,
},
["Fray Spectator Converse"] = {
8654,
},
["Riverpaw Death"] = {
8655,
},
["Summon Crawler"] = {
8656,
},
["Challenger is Dazed"] = {
8672,
},
["Gain Whirlwind Weapon"] = {
8673,
},
["Warlock Channeling"] = {
8675,
},
["Ambush"] = {
8676,
8678,
8724,
8725,
8727,
11267,
11268,
11269,
24337,
462718,
462719,
462720,
462721,
462722,
462723,
},
["Instant Poison"] = {
8681,
11345,
11346,
},
["Instant Poison II"] = {
8687,
},
["Instant Poison III"] = {
8691,
},
["Hearthstone"] = {
1303762,
},
["Mind-numbing Poison II"] = {
8694,
},
["Terrifying Howl"] = {
8715,
},
["Low Swipe"] = {
8716,
},
["Blackfathom Channeling"] = {
8734,
},
["Blackfathom Teleport"] = {
8735,
},
["Mail"] = {
8737,
},
["Azure Silk Pants"] = {
8758,
},
["Azure Silk Hood"] = {
8760,
},
["Silk Headband"] = {
8762,
},
["Earthen Vest"] = {
8764,
439100,
439101,
},
["Azure Silk Belt"] = {
8766,
},
["Iron Buckle"] = {
8768,
},
["Robe of Power"] = {
8770,
},
["Crimson Silk Belt"] = {
8772,
439098,
439099,
},
["Green Silken Shoulders"] = {
8774,
},
["Linen Belt"] = {
8776,
},
["Crimson Silk Vest"] = {
8791,
},
["Crimson Silk Pantaloons"] = {
8799,
},
["Crimson Silk Gloves"] = {
8804,
},
["Summon Kurzen Mindslave"] = {
8813,
},
["Summon Panthers"] = {
8816,
},
["Ward of Zanzil"] = {
8832,
},
["Grace of Air Totem"] = {
10628,
},
["Bending Shinbone"] = {
8854,
8855,
},
["Summon Fen Dweller"] = {
8857,
},
["Perm. Illusion FelGuard"] = {
8872,
},
["Stealth (TEST)"] = {
8874,
},
["Echoes of Lordaeron UNUSED"] = {
8878,
},
["Copper Dagger"] = {
8880,
8881,
},
["Rocket Boots Malfunction"] = {
13158,
},
["Stromgarde Death"] = {
8894,
},
["Destroy Rocket Boots"] = {
8897,
},
["Gas Bomb"] = {
8901,
8902,
},
["Unholy Shield"] = {
8909,
},
["Forge Verigan's Fist"] = {
8912,
},
["Remove Unholy Shield"] = {
8916,
},
["Moonfire"] = {
8922,
},
["Regrowth"] = {
28744,
1306482,
},
["Summon Fire Elemental"] = {
8985,
448323,
1317170,
},
["Summon Illusionary Phantasm"] = {
8986,
},
["Pounce"] = {
9005,
9823,
9827,
1229228,
1258520,
1264548,
},
["Pounce Bleed"] = {
9007,
9824,
9826,
},
["Create Filled Containment Coffer"] = {
9010,
},
["Attract Rift Spawn"] = {
9012,
},
["Self Stun - 30 seconds"] = {
9032,
},
["Shapeshift Form Effect"] = {
9033,
},
["Hex of Weakness"] = {
19325,
459710,
},
["Bolt Charge Bramble"] = {
9056,
},
["Handstitched Leather Cloak"] = {
9058,
},
["Handstitched Leather Bracers"] = {
9059,
},
["Light Leather Quiver"] = {
9060,
},
["Small Leather Ammo Pouch"] = {
9062,
},
["Light Leather Bracers"] = {
9065,
},
["Light Leather Pants"] = {
9068,
},
["Nimble Leather Gloves"] = {
9074,
},
["Leather"] = {
9077,
},
["Cloth"] = {
9078,
},
["Create Rift"] = {
9079,
},
["Shadow Bolt Volley"] = {
403628,
403871,
},
["Magic Stone Helmet"] = {
9084,
463002,
466328,
},
["Rift Spawn Manifestation"] = {
9096,
},
["Summon Demon of the Orb"] = {
9097,
},
["Increased Agility 08"] = {
9098,
},
["Increased Agility 09"] = {
9099,
},
["Increased Agility 10"] = {
9100,
},
["Increased Agility 11"] = {
9101,
},
["Increased Agility 12"] = {
9102,
},
["Increased Strength 08"] = {
9103,
},
["Increased Intellect 08"] = {
9104,
},
["Increased Intellect 09"] = {
9105,
},
["Increased Intellect 10"] = {
9106,
},
["Increased Intellect 11"] = {
9107,
},
["Increased Intellect 12"] = {
9108,
},
["Increased Spirit 08"] = {
9109,
},
["Increased Spirit 09"] = {
9110,
},
["Increased Spirit 10"] = {
9111,
1258496,
1324312,
},
["Increased Spirit 11"] = {
9112,
},
["Increased Spirit 12"] = {
9113,
},
["Increased Stamina 08"] = {
9114,
},
["Increased Stamina 09"] = {
9115,
},
["Shield"] = {
9116,
},
["Increased Stamina 10"] = {
9117,
1324674,
},
["Increased Stamina 11"] = {
9118,
},
["Increased Stamina 12"] = {
9119,
},
["Increased Strength 09"] = {
9120,
},
["Increased Strength 10"] = {
9121,
},
["Increased Strength 11"] = {
9122,
},
["Increased Strength 12"] = {
9123,
},
["Buckler"] = {
9124,
},
["Transform: Peasant w/ wood"] = {
9127,
},
["Choose Random Powers"] = {
9135,
26553,
474500,
},
["Attack Power 02"] = {
9136,
},
["Attack Power 04"] = {
9137,
},
["Attack Power 06"] = {
9138,
},
["Attack Power 08"] = {
9139,
},
["Attack Power 10"] = {
9140,
},
["Attack Power 12"] = {
9141,
},
["Attack Power 14"] = {
9142,
},
["Crushridge Death"] = {
9144,
},
["Fletcher's Gloves"] = {
9145,
},
["Create Mage's Orb"] = {
9156,
},
["Create Mage's Robe"] = {
9157,
},
["Anubisath Guardian AOE"] = {
9173,
},
["Tigule's Strawberry Ice Cream"] = {
9177,
},
["Brain Freeze"] = {
401725,
},
["Heavy Quiver"] = {
9193,
},
["Heavy Leather Ammo Pouch"] = {
9194,
},
["Dusky Leather Armor"] = {
9196,
},
["Frost Leather Cloak"] = {
9198,
},
["Create Sapta"] = {
1287900,
},
["Dusky Bracers"] = {
9201,
},
["Hate to Zero"] = {
9204,
9205,
10095,
11838,
13767,
20538,
25592,
26569,
26637,
29526,
412107,
446357,
1331288,
},
["Dusky Belt"] = {
9206,
},
["Scarlet Resurrection"] = {
9232,
},
["Scarlet Resurrected"] = {
9235,
},
["Increased Agility 13"] = {
9258,
},
["Increased Agility 14"] = {
9259,
},
["Increased Intellect 13"] = {
9260,
},
["Increased Intellect 14"] = {
9261,
},
["Increased Spirit 13"] = {
9262,
},
["Increased Spirit 14"] = {
9263,
},
["Increased Stamina 13"] = {
9264,
},
["Increased Stamina 14"] = {
9265,
},
["Increased Strength 13"] = {
9266,
},
["Increased Strength 14"] = {
9267,
},
["Teleport to Darnassus - Event"] = {
9268,
},
["Increase Fire Dam 16"] = {
9294,
},
["Increase Fire Dam 17"] = {
9295,
},
["Increase Fire Dam 19"] = {
9296,
},
["Increase Fire Dam 20"] = {
9297,
},
["Increase Fire Dam 21"] = {
9298,
},
["Increase Healing 24"] = {
9314,
23796,
},
["Increase Healing 26"] = {
9315,
},
["Increase Healing 29"] = {
9316,
},
["Increase Healing 31"] = {
9317,
},
["Increase Healing 33"] = {
9318,
},
["Attack Power 16"] = {
9329,
},
["Attack Power 18"] = {
9330,
},
["Attack Power 20"] = {
9331,
},
["Attack Power 22"] = {
9332,
},
["Attack Power 48"] = {
9333,
},
["Attack Power 26"] = {
9334,
},
["Attack Power 28"] = {
9335,
},
["Attack Power 30"] = {
9336,
},
["Mortal Strike"] = {
9347,
1283414,
12294,
13737,
15708,
16856,
17547,
19643,
21551,
21552,
21553,
24573,
27580,
1328019,
1294310,
},
["Increase Nature Dam 16"] = {
9357,
},
["Increase Nature Dam 17"] = {
9358,
},
["Increase Nature Dam 19"] = {
9359,
},
["Increase Nature Dam 20"] = {
9360,
1248647,
},
["Increase Nature Dam 21"] = {
9361,
},
["Bear Enters Auberdine"] = {
9372,
},
["Increase Spell Dam 1"] = {
9392,
},
["Increase Spell Dam 2"] = {
9393,
},
["Increase Spell Dam 4"] = {
9394,
},
["Increase Spell Dam 5"] = {
9395,
},
["Increase Spell Dam 6"] = {
9396,
},
["Increase Spell Dam 7"] = {
9397,
},
["Increase Spell Dam 8"] = {
9398,
},
["Increase Fire Dam 11"] = {
9399,
},
["Increase Fire Dam 13"] = {
9400,
},
["Increase Fire Dam 14"] = {
9401,
},
["Increase Frost Dam 11"] = {
9402,
},
["Increase Frost Dam 13"] = {
9403,
},
["Increase Frost Dam 14"] = {
9404,
},
["Increased Critical 5"] = {
9405,
},
["Increase Healing 18"] = {
9406,
446470,
},
["Increase Healing 20"] = {
9407,
},
["Increase Healing 22"] = {
9408,
},
["Increase Nature Dam 11"] = {
9409,
},
["Increase Nature Dam 13"] = {
9410,
},
["Increase Nature Dam 14"] = {
9411,
1293071,
},
["Increase Shadow Dam 11"] = {
9412,
},
["Increase Shadow Dam 13"] = {
9413,
},
["Increase Shadow Dam 14"] = {
9414,
},
["Increase Spell Dam 9"] = {
9415,
},
["Increase Spell Dam 11"] = {
9416,
},
["Increase Spell Dam 12"] = {
9417,
},
["Bear Captured in Trap"] = {
9439,
},
["Unyielding Faith"] = {
9453,
},
["Tharnariun's Heal"] = {
9457,
},
["Smoke Cloud"] = {
9458,
},
["Summon Swamp Ooze"] = {
9461,
},
["Mirefin Fungus"] = {
9462,
9463,
},
["Invis Placing Bear Trap"] = {
9478,
},
["Boulder"] = {
9483,
19701,
21071,
21832,
23391,
23392,
26616,
462871,
},
["Lock Down"] = {
9576,
},
["Stealth 1"] = {
9590,
},
["Ink Spray"] = {
9612,
},
["Summon Rift Traveler"] = {
9615,
},
["Ghost Visual"] = {
9617,
22650,
28002,
1286118,
1298827,
1299248,
},
["Bladestorm"] = {
9633,
433797,
433801,
1231546,
1307066,
1307067,
},
["Dire Bear Form"] = {
9634,
1289137,
},
["Summon Swamp Spirit"] = {
9636,
},
["Summon Gelkis Rumbler"] = {
9653,
},
["Arantir's Anger"] = {
9733,
},
["Arantir's Deception"] = {
9736,
9740,
},
["Arantir's Anger Effect"] = {
9737,
},
["Rift Spawn Becomes Visible"] = {
9738,
},
["Arantir's Rage"] = {
9741,
},
["Delete Me"] = {
9743,
},
["Jarkal's Translation"] = {
9744,
},
["Increased Armor 10"] = {
9760,
},
["Increased Armor 20"] = {
9761,
},
["Increased Armor 30"] = {
9762,
},
["Increased Armor 40"] = {
9763,
},
["Increased Armor 50"] = {
9764,
},
["Increased Armor 60"] = {
9765,
},
["Increased Armor 70"] = {
9766,
},
["Increased Armor 80"] = {
9767,
},
["Increased Armor 90"] = {
9768,
},
["Defias Tower I"] = {
9772,
},
["Mithril Shield Spike"] = {
9782,
},
["Artisan Blacksmith"] = {
9786,
},
["Weaponsmith"] = {
9787,
},
["Armorsmith"] = {
9788,
},
["Artisan Weaponsmith"] = {
9789,
},
["Artisan Armorsmith"] = {
9790,
},
["Talvash's Necklace Repair"] = {
9795,
},
["Blight"] = {
10011,
1222989,
1223047,
1302852,
},
["Eye for an Eye"] = {
9799,
},
["Touch of Zanzil"] = {
9810,
},
["Reflection"] = {
9906,
17106,
22067,
27564,
},
["Steel Breastplate"] = {
9916,
},
["Solid Sharpening Stone"] = {
9918,
},
["Solid Grinding Stone"] = {
9920,
},
["Solid Weightstone"] = {
9921,
},
["Heavy Mithril Shoulder"] = {
9926,
},
["Heavy Mithril Gauntlet"] = {
9928,
},
["Mithril Plate Pants"] = {
9931,
},
["Steel Plate Helm"] = {
9935,
},
["Spell Reflection"] = {
9941,
9943,
10074,
11818,
21118,
23920,
},
["Thieves' Tool Rack Conjure"] = {
9949,
},
["Truesilver Gauntlets"] = {
9954,
},
["Heavy Mithril Breastplate"] = {
9959,
},
["Mithril Coif"] = {
9961,
},
["Heavy Mithril Boots"] = {
9968,
},
["Truesilver Breastplate"] = {
9974,
},
["Conjure E.C.A.C "] = {
9977,
},
["Copper Claymore"] = {
9983,
},
["Bronze Warhammer"] = {
9985,
},
["Bronze Greatsword"] = {
9986,
},
["Bronze Battle Axe"] = {
9987,
},
["Dizzy"] = {
9992,
447544,
1297449,
},
["Heavy Mithril Axe"] = {
9993,
},
["Summon Polly Jr."] = {
9998,
},
["Plans: Wicked Mithril Blade"] = {
10000,
},
["Big Black Mace"] = {
10001,
},
["The Shatterer"] = {
10003,
},
["Phantom Blade"] = {
10007,
},
["Truesilver Champion"] = {
10015,
},
["100% Block"] = {
10021,
},
["Uber Stealth"] = {
10032,
},
["Summon Obsidian Shard"] = {
10061,
},
["Splintered Obsidian"] = {
10072,
},
["dmg3"] = {
10073,
},
["Sand Storm"] = {
10092,
10134,
25160,
},
["Harsh Winds"] = {
10093,
25161,
},
["Sand Storms"] = {
10094,
10132,
},
["Smelt Mithril"] = {
10097,
},
["Smelt Truesilver"] = {
10098,
},
["Knock Away"] = {
10101,
1283424,
11130,
18670,
18813,
18945,
19633,
20686,
23382,
25778,
},
["Humanoid Tracking"] = {
10236,
10237,
},
["Demon Tracking"] = {
10238,
10239,
},
["Undead Tracking"] = {
10240,
10246,
},
["Dragon Tracking"] = {
10241,
10244,
},
["Elemental Tracking"] = {
10242,
10245,
},
["Summon Zul'Farrak Zombies"] = {
10247,
},
["Artisan Mining"] = {
10249,
},
["Awaken Earthen Guardians"] = {
10252,
},
["Stone Dwarf Awaken Visual"] = {
10254,
},
["Stoned"] = {
10255,
},
["Awaken Vault Warder"] = {
10258,
},
["Awaken Earthen Dwarf"] = {
10259,
},
["Self Visual - Sleep 90s (DND)"] = {
10263,
},
["Archaedas Dies"] = {
10264,
},
["Juggler Vein Rupture"] = {
10265,
},
["Lung Puncture"] = {
10266,
},
["Decimate"] = {
10268,
28375,
},
["Judgement"] = {
10321,
},
["Uldaman Boss Agro"] = {
10340,
},
["Guardian Effect"] = {
10342,
},
["Thick Armor Kit"] = {
10487,
},
["Machine Gun"] = {
10346,
15249,
25032,
},
["Archaedas Awaken Visual (DND)"] = {
10347,
},
["Tune Up"] = {
10348,
},
["Fatal Wound"] = {
16411,
},
["Lightning Surge"] = {
10387,
},
["Summon Prismatic Exile"] = {
10388,
},
["Spawn Smoke"] = {
10389,
},
["Gate Failure"] = {
10390,
},
["Arugal spawn-in spell"] = {
10418,
},
["Into the Rift"] = {
10454,
},
["Minor Tremor"] = {
10455,
},
["Cured Thick Hide"] = {
10482,
},
["Nightscape Tunic"] = {
10499,
},
["Nightscape Headband"] = {
10507,
},
["Turtle Scale Breastplate"] = {
10511,
439116,
439117,
},
["Turtle Scale Bracers"] = {
10518,
},
["Nightscape Pants"] = {
10548,
},
["Turtle Scale Helm"] = {
10552,
},
["Turtle Scale Leggings"] = {
10556,
},
["Nightscape Boots"] = {
10558,
10559,
},
["Pattern: Big Voodoo Pants"] = {
10561,
},
["Pattern: Tough Scorpid Helm"] = {
10571,
},
["Piercing Howl"] = {
10576,
12323,
23600,
},
["Nature Resistance"] = {
24492,
24494,
24502,
24503,
24504,
24511,
24512,
24513,
1296599,
},
["Destroy Earthen Guards"] = {
10604,
},
["Dragonscale Gauntlets"] = {
10619,
10620,
},
["Wolfshead Helm"] = {
10621,
1310990,
},
["Gauntlets of the Sea"] = {
10630,
},
["Helm of Fire"] = {
10632,
},
["Feathered Breastplate"] = {
10647,
10648,
},
["Dragonscale Breastplate"] = {
10650,
},
["Dragonscale Leatherworking"] = {
10656,
10657,
},
["Elemental Leatherworking"] = {
10658,
10659,
},
["Tribal Leatherworking"] = {
10660,
10661,
},
["Artisan Leatherworking"] = {
10663,
},
["Water Walk"] = {
10665,
},
["Earthen Guards Destroyed"] = {
10666,
},
["Rage of Ages"] = {
10670,
},
["Spirit of Boar"] = {
10671,
},
["Strike of the Scorpok"] = {
10672,
},
["Summon Cockatoo"] = {
10681,
},
["Summon Prairie Chicken"] = {
10686,
},
["Summon White Plymouth Rock"] = {
10687,
},
["Knockback"] = {
10689,
19813,
26027,
28405,
28438,
30056,
448717,
467548,
467551,
1262207,
1262670,
1266453,
},
["Infallible Mind"] = {
10690,
},
["Spiritual Domination"] = {
10691,
},
["Disenchant (PT)"] = {
10694,
},
["Summon Faeling"] = {
10700,
},
["Summon Dart Frog"] = {
10701,
},
["Summon Island Frog"] = {
10702,
},
["Summon Snowy Owl"] = {
10708,
},
["Summon Cottontail Rabbit"] = {
10710,
},
["Summon Albino Snake"] = {
10713,
},
["Summon Blue Racer"] = {
10715,
},
["Summon Green Water Snake"] = {
10718,
},
["Summon Ribbon Snake"] = {
10719,
},
["Summon Scarlet Snake"] = {
10720,
},
["Summon Elven Wisp"] = {
10721,
},
["Feather Fall"] = {
10729,
},
["Pacify"] = {
10730,
},
["Awaken Zul'Farrak Zombie"] = {
10731,
},
["Supercharge"] = {
10732,
},
["Announce Zul'Farrak Zombie"] = {
10747,
},
["Rising Spirit"] = {
10767,
},
["Artisan Skinning"] = {
10769,
},
["Create Weegli's Barrel"] = {
10770,
},
["Starshards"] = {
19350,
459705,
},
["Summon Brown Tallstrider"] = {
10800,
},
["Summon Gray Tallstrider"] = {
10801,
},
["Summon Pink Tallstrider"] = {
10802,
},
["Summon Purple Tallstrider"] = {
10803,
},
["Summon Turquoise Tallstrider"] = {
10804,
},
["Shackle Shatter"] = {
10805,
10834,
10835,
10836,
},
["Ghost Dance"] = {
10807,
},
["Soul Explosion"] = {
10828,
},
["Mechano-Frostwalker Revert"] = {
10829,
},
["Reflection Field"] = {
10831,
1303458,
1303459,
},
["Mass Nullify"] = {
10832,
},
["Arcane Blast"] = {
401729,
},
["Heavy Mageweave Bandage"] = {
10841,
},
[" Heavy Mageweave Bandage"] = {
10843,
},
["Artisan First Aid"] = {
10847,
},
["Form of the Moonstalker (no invis)"] = {
10849,
},
["Grab Weapon"] = {
10851,
},
["Battle Net"] = {
10852,
},
["Summon Dupe Bug"] = {
10858,
},
["Create Divino-matic Rod"] = {
10859,
},
["Patch"] = {
10860,
},
["Raptor Riding"] = {
10861,
10863,
},
["Razelikh's Tear I"] = {
10864,
},
["Razelikh's Tear II"] = {
10866,
},
["Crowd Pummel"] = {
10887,
},
["Undead Horsemanship"] = {
10906,
},
["Mechanostrider Piloting"] = {
10907,
10908,
},
["Skeletal Horse Riding"] = {
10921,
},
["Uppercut"] = {
10966,
18072,
22916,
26007,
438539,
438550,
467365,
},
["Echoing Roar"] = {
10967,
},
["Hover"] = {
11010,
17131,
},
["Stone Watcher of Norgannon Passive"] = {
11011,
},
["Stone Watcher of Norgannon Spawn"] = {
11012,
},
["Summon Witherbark Bloodlings"] = {
11018,
},
["Petrify"] = {
11020,
22692,
436100,
},
["Summon Hazzali Parasites"] = {
11023,
},
["Knockback 500"] = {
11027,
},
["Perm. Illusion Bishop Tyriona"] = {
11048,
},
["Perm. Illusion Tyrion"] = {
11067,
},
["Improved Frostbolt"] = {
11070,
},
["Improved Fire Blast"] = {
11078,
},
["Ward of Zum'rah"] = {
11086,
1294254,
},
["Theka Transform"] = {
11089,
},
["Improved Fire Ward"] = {
11094,
},
["Improved Scorch"] = {
11095,
},
["Improved Flamestrike"] = {
11108,
24491,
},
[" Teach Orcish War Leggings"] = {
11132,
},
["Blessed Anvil"] = {
11147,
},
["Improved Frost Nova"] = {
11165,
},
["Shatter"] = {
11170,
},
["Permafrost"] = {
11175,
},
["Winter's Chill"] = {
11180,
},
["Improved Blizzard"] = {
11185,
},
["Frost Warding"] = {
11189,
},
["Improved Cone of Cold"] = {
11190,
},
["Blow Zul'Farrak Door"] = {
11195,
},
["Recently Bandaged"] = {
11196,
1305047,
},
[" Teach Ornate Mithril Helm"] = {
11203,
},
[" Teach Ornate Mithril Boots"] = {
11204,
},
[" Teach Ornate Mithril Breastplate"] = {
11205,
},
["Uldaman Boss Object Visual"] = {
11206,
},
["Improved Channeling"] = {
11237,
},
["Arcane Impact"] = {
11242,
},
["Arcane Geometry"] = {
11247,
},
["Arcane Shielding"] = {
11252,
},
["Improved Counterspell"] = {
11255,
},
["Improved Blink"] = {
11262,
12604,
},
["Great Strength"] = {
11332,
11404,
},
["Greater Agility"] = {
11333,
13823,
1248437,
},
["Instant Poison IV"] = {
11341,
},
["Instant Poison V"] = {
11342,
},
["Instant Poison VI"] = {
11343,
},
["Red Firework for trap"] = {
11352,
},
["Deadly Poison III"] = {
11357,
},
["Deadly Poison IV"] = {
11358,
},
["Restoration"] = {
23493,
24379,
1232203,
1235473,
1286344,
},
["Teleport to Gnomeregan"] = {
11362,
},
["Bly's Band's Escape"] = {
11365,
},
["Arcane Elixir"] = {
11461,
},
["Greater Intellect"] = {
11394,
11395,
13664,
13825,
},
["Mind-numbing Poison III"] = {
11400,
},
["Greater Strength"] = {
13828,
1248444,
},
["Teleport to Booty Bay"] = {
11409,
439691,
},
["Quest - Blow Pirate Ship"] = {
11440,
},
["Withered Touch"] = {
11441,
12947,
},
["Greater Mana Potion"] = {
11448,
},
["Elixir of Agility"] = {
11449,
},
["Elixir of Defense"] = {
11450,
},
["Oil of Immolation"] = {
11451,
},
["Restorative Potion"] = {
11452,
},
["Draught of Detect Undead"] = {
11460,
},
["Summon Pirate Treasure and Trigger Mob"] = {
11462,
},
["Summon Treasure Hunting Pirate"] = {
11463,
},
["Elixir of Greater Intellect"] = {
11465,
},
["Elixir of Greater Agility"] = {
11467,
},
["Summon Stormwind City Guard"] = {
11475,
},
["Draught of Detect Demon"] = {
11478,
},
["Summon Treasure Hunting Bucanneer"] = {
11485,
},
["Summon Treasure Hunting Swashbuckler"] = {
11487,
},
["Superior Healing Potion"] = {
11491,
},
["Walking Bomb Effect"] = {
11504,
},
["Activate Bomb A"] = {
11511,
},
["Create Yellow Punch Card"] = {
11512,
451092,
},
["Empty Phial"] = {
1307063,
},
["Activate Bomb 01"] = {
11518,
},
["Teach Summon Succubus"] = {
11519,
},
["Teach Summon Voidwalker"] = {
11520,
},
["Activate Bomb 02"] = {
11521,
},
[" Restorative Potion"] = {
11522,
},
["Activate Bomb 03"] = {
11523,
},
["Activate Bomb 04"] = {
11524,
},
["Create Blue Punch Card"] = {
11525,
},
["Activate Bomb 05"] = {
11526,
},
["Activate Bomb 06"] = {
11527,
},
["Create Red Punch Card"] = {
11528,
},
["Leper Cure!"] = {
11534,
},
["Create Prismatic Punch Card"] = {
11545,
},
["Uldaman Sub-Boss Agro"] = {
11568,
},
["Share Twin Information"] = {
11591,
},
["Artisan Alchemist"] = {
11612,
},
["Summon Orgrimmar Grunt"] = {
11632,
},
["Summon Thunderbluff Brave"] = {
11633,
},
["Summon Darnassus Sentinel"] = {
11634,
},
["Summon Ironforge Mountaineer"] = {
11635,
},
["Summon Undercity Deathguard"] = {
11636,
},
["Empty Heavy Phial"] = {
11637,
},
["Summon Mulgore Protector"] = {
11645,
},
["Call of Sul'thraze"] = {
450409,
},
["Curse of the Elements"] = {
11723,
11724,
},
["Create Healthstone (Major)"] = {
11731,
},
["Summon Sen'jin Guardian"] = {
11755,
},
["Summon Gordunni chest (COBALT)"] = {
11756,
},
["Puncture Armor"] = {
11791,
},
["Summon Horde Guard"] = {
11794,
},
["Activate Bomb B"] = {
11795,
},
["Activate Bomb 01B"] = {
11796,
},
["Activate Bomb 02B"] = {
11797,
},
["Activate Bomb 03B"] = {
11798,
},
["Activate Bomb 04B"] = {
11799,
},
["Activate Bomb 05B"] = {
11800,
},
["Activate Bomb 06B"] = {
11801,
},
["Dark Iron Land Mine"] = {
11802,
},
["Summon Astranaar Sentinel"] = {
11803,
},
["Summon Auberdine Sentinel"] = {
11804,
},
["Land Mine Arming"] = {
11816,
11817,
},
["Summon Mechanized Sentries"] = {
11819,
},
["Electrified Net"] = {
11820,
441453,
},
["dmg4"] = {
11821,
},
["Summon Silverpine Deathguard"] = {
11822,
},
["Summon Thelsamar Mountaineer"] = {
11823,
},
["Walking Bomb Passive Proc (100%)"] = {
11830,
438857,
439338,
439540,
},
["Summon Protector of the People"] = {
11855,
},
["Capture Treant"] = {
11877,
},
["Capture Treant Despawn"] = {
11878,
},
["Create Treant Muisak"] = {
11884,
},
["Gahz'rilla Slam"] = {
11902,
},
["Summon Sandfury Slave"] = {
11904,
},
["Net Guard"] = {
11920,
},
["Strike"] = {
11976,
1283076,
11998,
12057,
13446,
13584,
14516,
15580,
18368,
19644,
19730,
22591,
26181,
},
["Artisan Herbalism"] = {
11994,
},
["Summon Oozeling"] = {
12018,
12250,
},
["Increase Spell Dam 18 Random"] = {
12019,
},
["Fixate"] = {
12021,
463171,
1222688,
1315448,
1327368,
1327369,
1330970,
},
["Presence of Mind"] = {
12043,
},
["Simple Linen Pants"] = {
12044,
},
["Simple Linen Boots"] = {
12045,
},
["Simple Kilt"] = {
12046,
},
["Black Mageweave Vest"] = {
12048,
439086,
439087,
},
["Black Mageweave Leggings"] = {
12049,
439088,
439089,
},
["Black Mageweave Robe"] = {
12050,
},
["Evocation"] = {
28763,
456397,
},
["Shadoweave Pants"] = {
12052,
},
["Black Mageweave Gloves"] = {
12053,
},
["Shadoweave Robe"] = {
12055,
},
["Orange Mageweave Shirt"] = {
12061,
},
["Mageweave Bag"] = {
12065,
},
["Dreamweave Gloves"] = {
12067,
},
["Cindercloth Robe"] = {
12069,
},
["Dreamweave Vest"] = {
12070,
},
["Shadoweave Gloves"] = {
12071,
},
["Black Mageweave Headband"] = {
12072,
},
["Black Mageweave Boots"] = {
12073,
},
["Black Mageweave Shoulders"] = {
12074,
},
["Shadoweave Shoulders"] = {
12076,
},
["Simple Black Dress"] = {
12077,
},
["Red Mageweave Bag"] = {
12079,
},
["Shadoweave Boots"] = {
12082,
},
["Cindercloth Boots"] = {
12088,
},
["Dreamweave Circlet"] = {
12092,
},
["Summon Atal'ai Deathwalker's Spirit"] = {
12095,
},
["Shield Spike"] = {
12099,
1283083,
12782,
446355,
},
["Atal'ai Corpse Eat"] = {
12134,
},
["Consume Corpse"] = {
12139,
},
["Pattern: Red Mageweave Gloves"] = {
12143,
},
["Summon Atal'ai Skeleton"] = {
12151,
12504,
},
["Deep Wounds"] = {
12162,
12834,
23255,
23256,
},
["Two-Handed Weapon Specialization"] = {
12163,
20111,
},
["Muscle Tear"] = {
12166,
1283405,
},
["Dark Iron Steelshifter Surprise"] = {
12168,
},
["Artisan Tailoring"] = {
12181,
},
["Marksman Hit"] = {
12198,
},
["Man Down!"] = {
12218,
},
["Twin Colossals Teleport"] = {
12241,
12242,
},
["Web Spray"] = {
12252,
},
["Virulent Poison Proc"] = {
12254,
16428,
21645,
22413,
},
["Add Moogly Radius (PT)"] = {
12256,
},
["Summon Shadowcaster"] = {
12258,
},
["Rough Copper Vest"] = {
12260,
},
["Weaponmaster"] = {
12281,
12284,
12700,
1290261,
},
["Improved Heroic Strike"] = {
12282,
},
["Improved Charge"] = {
12285,
},
["Improved Rend"] = {
12286,
21831,
},
["Improved Thunder Clap"] = {
12287,
},
["Improved Pummel"] = {
12288,
12707,
12708,
},
["Improved Hamstring"] = {
12289,
23694,
},
["Improved Overpower"] = {
12290,
12963,
},
["Sweeping Strikes"] = {
12292,
12723,
18765,
26654,
462890,
1228365,
1230702,
1230704,
1230712,
},
["Improved Tactical Mastery"] = {
12295,
},
["Anger Management"] = {
12296,
},
["Anticipation"] = {
12297,
16254,
20096,
},
["Shield Specialization"] = {
12298,
16253,
16298,
16299,
16300,
16301,
20148,
20149,
20150,
1310318,
1310925,
},
["Improved Bloodrage"] = {
12301,
},
["Improved Taunt"] = {
12302,
12765,
},
["Improved Shield Block"] = {
12307,
12944,
12945,
},
["Improved Sunder Armor"] = {
12308,
},
["Combat Endurance"] = {
12310,
17427,
17428,
17429,
},
["Improved Shield Bash"] = {
12311,
},
["Improved Shield Wall"] = {
12312,
},
["Improved Disarm"] = {
12313,
},
["Improved Battle Shout"] = {
12318,
12857,
12858,
12860,
12861,
},
["Flurry"] = {
12319,
12966,
15088,
16256,
16257,
17687,
},
["Cruelty"] = {
12320,
},
["Booming Voice"] = {
12321,
},
["Unbridled Wrath"] = {
12322,
12964,
},
["Improved Demoralizing Shout"] = {
12324,
12876,
12877,
12878,
12879,
},
["Improved Inner Rage"] = {
12325,
12863,
12864,
12865,
12866,
},
["Improved Challenging Shout"] = {
12327,
12886,
},
["Death Wish"] = {
12328,
},
["Improved Cleave"] = {
12329,
},
["Lathoric the Black"] = {
12332,
},
["Atal'ai Altar Light Visual (DND)"] = {
12348,
},
["Scorch Talent Test (PT)"] = {
12379,
},
["Shadow Channeling"] = {
12380,
1322287,
},
["Solid Dynamite"] = {
12586,
},
["Summon Skeletal Servant"] = {
12420,
1220519,
1266681,
1322054,
},
["Mithril Frag Bomb"] = {
12603,
},
["Evil God Counterspell"] = {
12458,
},
["Cold Snap"] = {
12472,
},
["Eranikus the Chained Invisiibility"] = {
12495,
},
["Atal'ai Skeleton Totem"] = {
12506,
12507,
446339,
},
["Water Channeling"] = {
12508,
},
["Teleport to Azshara Tower"] = {
12509,
12510,
},
["Torch Combine"] = {
12511,
},
["Kalaran Conjures Torch"] = {
12512,
},
["Teleport from Azshara Tower"] = {
12520,
12521,
},
["Shade of Eranikus Passive Visual"] = {
12535,
},
["Quest - Summon Treant"] = {
12537,
},
["Ravenous Claw"] = {
12538,
15608,
16553,
17470,
1327078,
1327079,
},
["Ghoul Rot"] = {
12539,
12541,
16800,
},
["Hi-Explosive Bomb"] = {
12619,
},
["Plainsrunning"] = {
12566,
12567,
12568,
12821,
1259918,
1299038,
},
["Create Oathstone of Ysera's Dragonflight"] = {
12578,
},
["Gold Power Core"] = {
12584,
},
["Solid Blasting Powder"] = {
12585,
},
["Mithril Tube"] = {
12589,
},
["Gyromatic Micro-Adjustor"] = {
12590,
},
["Unstable Trigger"] = {
12591,
},
["Fire Goggles"] = {
12594,
},
["Mithril Blunderbuss"] = {
12595,
},
["Hi-Impact Mithril Slugs"] = {
12596,
},
["Mithril Casing"] = {
12599,
},
["Magic Attunement"] = {
12606,
},
["Catseye Draught"] = {
12609,
},
["Dark Iron Taskmaster Death"] = {
12613,
},
["Rose Colored Goggles"] = {
12618,
},
["Mithril Gyro-Shot"] = {
12621,
},
["Green Lens"] = {
12622,
},
["Suppression"] = {
12623,
18174,
},
["Mithril Mechanical Dragonling"] = {
12749,
23050,
},
["Summon Hakkar"] = {
12639,
},
["Summon Frost Spectres"] = {
12642,
12670,
12671,
},
["Enlightenment"] = {
415729,
},
["Artisan Engineer"] = {
12657,
},
["Banish Frost Spectres"] = {
12660,
},
["Soul Consumption"] = {
1289430,
},
["Journeyman Gemology"] = {
12680,
},
["Gemology - Copper (DND)"] = {
12681,
},
["Gemology - Tin (DND)"] = {
12682,
},
["Journeyman Gemologist"] = {
12683,
},
["Expert Gemology"] = {
12687,
},
["Expert Gemologist"] = {
12688,
},
["Gemology - Iron (DND)"] = {
12689,
},
["Gemology - Mithril (DND)"] = {
12690,
},
["Artisan Gemology"] = {
12691,
},
["Artisan Gemologist"] = {
12692,
},
["Idol Room Spawn A"] = {
12694,
},
["Charge Rage Bonus Effect"] = {
12695,
12696,
},
["Long Daze"] = {
12705,
},
["Gem Explosion"] = {
12710,
},
["Goblin Rocket Fuel Recipe"] = {
12715,
},
["Goblin Mortar"] = {
12716,
12768,
},
["Explosive Arrow"] = {
12719,
},
["Goblin \"Boom\" Box"] = {
12720,
},
["Goblin Radio"] = {
12722,
},
["Belnistrasz Dummy"] = {
12728,
},
["Ground Smash"] = {
12734,
},
["Summon Mithril Dragonling"] = {
12736,
},
["Summon Infernal Servant"] = {
12740,
},
["Gnomish Death Ray"] = {
13279,
13280,
13493,
},
["(DND) Belnistrasz Idol Shutdown Visual"] = {
12774,
},
["Defiance"] = {
12792,
},
["Improved Revenge"] = {
12797,
},
["Concussion Blow"] = {
12809,
22427,
1324556,
},
["Idom Rool Camera Shake"] = {
12816,
},
["Demon Slaying 18"] = {
12822,
},
["Demon Slaying 36"] = {
12823,
},
["Spell Focus"] = {
12854,
1297076,
},
["Improved Slam"] = {
12862,
},
["Poison State"] = {
12881,
},
["Longsight"] = {
436475,
},
["Teleport to Razelikh"] = {
12885,
13142,
},
["Sweeping Slam"] = {
12887,
25322,
1309763,
},
["Deep Slumber"] = {
437304,
437306,
1230239,
},
["Inlaid Mithril Cylinder Plans"] = {
12895,
},
["Mobile Alarm"] = {
12900,
},
["Gnomish Ham Radio"] = {
12904,
},
["Gnomish Mind Control Cap"] = {
13181,
26740,
},
["Fel Curse Effect"] = {
12941,
},
["Fell Curse Effect"] = {
12942,
12943,
},
["Putrid Stench"] = {
12946,
},
["Avatar of Hakkar is summoned"] = {
12948,
},
["Idol Room Spawn End Boss"] = {
12949,
},
["Iron Will"] = {
12962,
},
["Last Stand"] = {
12975,
12976,
},
["Undead Slayer 39"] = {
12981,
},
["Create Yeh'kinya's Scroll"] = {
12998,
},
["Shrink Ray"] = {
13003,
},
["Grow"] = {
13004,
22788,
},
["Amnennar's Wrath"] = {
13009,
},
["Dissolve Armor"] = {
13013,
},
["Goldthorn Tea"] = {
13028,
},
[" Goldthorn Tea"] = {
13029,
},
["Mighty Troll's Blood Elixir"] = {
13030,
},
["Teleport to Ground"] = {
13044,
},
["Net-o-Matic"] = {
13099,
13119,
13138,
13139,
16566,
},
["Aspect of the Hawk"] = {
25406,
},
["Battle Chicken"] = {
13166,
},
["Chicken Fury"] = {
13168,
},
["Increased Strength 15"] = {
13198,
},
["Wound Poison"] = {
13220,
13221,
},
["Wound Poison II"] = {
13228,
},
["Wound Poison III"] = {
13229,
},
["Wound Poison IV"] = {
13230,
},
["The Mortar: Reloaded"] = {
13240,
},
["Summon Goblin Bomb"] = {
13258,
},
["Pet Bomb Passive"] = {
13260,
},
["Disenchant"] = {
13262,
},
["Malfunction"] = {
13320,
},
["Transponder Summon"] = {
13325,
},
["Reckless Charge"] = {
13327,
22646,
},
["Throw Wrench"] = {
13398,
15619,
},
["Minor Stealth"] = {
13418,
},
["Go Home"] = {
13461,
},
["Minor Blocking"] = {
13462,
},
["Summon Bloodpetal Mini Pests"] = {
13463,
},
["Formula: Enchant Shield - Lesser Protection"] = {
13465,
},
["Create Relic Coffer Chest"] = {
13487,
},
["Beast Slaying 63"] = {
13492,
},
["Quiet Suicide (Frost)"] = {
13520,
},
["Lesser Resistance - Shadow"] = {
13523,
},
["Enchant Chest - Lesser Absorption"] = {
13539,
},
["Green Channeling"] = {
13540,
},
["Knockback 500 Triggers"] = {
13541,
13566,
},
["Summon Chicken Egg"] = {
13563,
},
["Dummy Trigger"] = {
13567,
18350,
409858,
},
["Mount Speed"] = {
1315080,
},
["Haste Aura"] = {
13589,
},
["Increase Arcane Dam 1"] = {
13590,
},
["Increase Arcane Dam 3"] = {
13591,
},
["Increase Arcane Dam 4"] = {
13592,
},
["Increase Arcane Dam 6"] = {
13593,
},
["Increase Arcane Dam 7"] = {
13594,
},
["Increase Arcane Dam 9"] = {
13595,
},
["Increase Arcane Dam 10"] = {
13596,
},
["Increase Arcane Dam 11"] = {
13597,
},
["Increase Arcane Dam 13"] = {
13598,
},
["Increase Arcane Dam 14"] = {
13599,
},
["Increase Arcane Dam 16"] = {
13601,
},
["Increase Arcane Dam 17"] = {
13602,
},
["Increase Arcane Dam 19"] = {
13603,
},
["Increase Arcane Dam 20"] = {
13604,
},
["Increase Arcane Dam 21"] = {
13605,
},
["Hooked Net"] = {
13608,
14030,
15609,
},
["Minor Stats"] = {
13624,
},
["Lesser Stats"] = {
13625,
},
["Runed Golden Rod"] = {
13628,
},
["Greater Stamina"] = {
13639,
13827,
},
["Lesser Beast Slayer"] = {
13650,
},
["Lesser Elemental Slayer"] = {
13651,
},
["Increased Parry 1"] = {
13665,
},
["Increased Parry 2"] = {
13667,
},
["Increased Parry 3"] = {
13668,
},
["Increased Dodge 2"] = {
13670,
},
["Increased Dodge 3"] = {
13671,
},
["Increased Dodge 4"] = {
13672,
},
["Increased Dodge 5"] = {
13673,
},
["Increased Block 1"] = {
13674,
21466,
21467,
21468,
21469,
21470,
},
["Increased Block 2"] = {
13675,
21471,
21472,
21473,
21474,
},
["Increased Block 3"] = {
13676,
21475,
21476,
21477,
},
["Increased Block 4"] = {
13677,
21478,
21479,
21480,
21481,
},
["Increased Block 6"] = {
13678,
21486,
21487,
21488,
21489,
},
["Lesser Blocking"] = {
13690,
},
["Dire Growl"] = {
13692,
},
["Formula: Enchant Gloves - Skinning"] = {
13699,
},
["Enchant Chest - Lesser Stats"] = {
13701,
},
["Runed Truesilver Rod"] = {
13702,
},
["Precision"] = {
13705,
20189,
456382,
1225295,
1306583,
},
["Hack and Slash"] = {
13706,
13709,
13960,
16459,
1290312,
},
["Fist Weapon Specialization"] = {
13707,
13966,
13967,
13968,
13969,
442890,
},
["Deflection"] = {
13713,
13922,
16462,
19295,
20060,
1248664,
},
["Dual Wield Specialization"] = {
13715,
23584,
30816,
30818,
30819,
30820,
30821,
408496,
409687,
409940,
409961,
436520,
},
["Break Samophlange"] = {
13727,
},
["Efficient Strikes"] = {
13732,
},
["Increased Agility 15"] = {
13735,
},
["Improved Gouge"] = {
13741,
},
["Endurance"] = {
13742,
20550,
},
["Improved Sprint"] = {
13743,
30918,
},
["Arcane Bolt"] = {
1327505,
},
["Adrenaline Rush"] = {
13750,
28752,
},
["Improved Kick"] = {
13754,
},
["Immolation Trap"] = {
1230899,
},
["Summon Warhorse"] = {
13820,
1279400,
},
["Stats"] = {
13824,
},
["Greater Spirit"] = {
13826,
},
["Increase Fire Dam 29"] = {
13830,
},
["Advanced Mining"] = {
13838,
},
["Advanced Herbalism"] = {
13839,
},
["Lesser Stealth"] = {
13840,
},
["Superior Stamina"] = {
13862,
19985,
},
["Blade Flurry"] = {
13877,
1226883,
1230700,
},
["Withering Poison Proc"] = {
13886,
},
["Minor Speed"] = {
13889,
},
["Fist of Ragnaros"] = {
13902,
20277,
},
["Desperate Prayer"] = {
19338,
459702,
},
["Create Elemental Totem"] = {
13909,
},
["Force Create Elemental Totem"] = {
13910,
},
["Blazerunner's Aura"] = {
13913,
13914,
},
["Superior Intellect"] = {
13918,
19987,
},
["Artisan Enchanting"] = {
13921,
},
["Minor Mount Speed"] = {
13927,
},
["Minor Haste"] = {
13928,
},
["Lesser Deflection"] = {
13930,
},
["Enchant 2H Weapon - Greater Impact"] = {
13938,
},
["NPC PORT TEST"] = {
13954,
},
["Master of Deception"] = {
13958,
},
["Create Krom'zar's Banner"] = {
13965,
},
["Camouflage"] = {
13975,
},
["Initiative"] = {
13976,
13977,
},
["Elusiveness"] = {
13981,
},
["Setup"] = {
13983,
15250,
},
["Attack Power 24"] = {
14027,
},
["Attack Power 40"] = {
14049,
},
["Quest Suicide"] = {
14050,
},
["Attack Power 60"] = {
14052,
},
["Attack Power 50"] = {
14056,
},
["Opportunity"] = {
14057,
},
["Improved Sap"] = {
14076,
14094,
14095,
},
["Improved Ambush"] = {
14079,
},
["Dirty Deeds"] = {
14082,
},
["Improved Distract"] = {
14084,
},
["Attack Power 36"] = {
14089,
},
["Vanished"] = {
14093,
},
["Demon Slaying 45"] = {
14097,
},
["Demon Slaying 117"] = {
14098,
},
["Mighty Blow"] = {
14099,
1294312,
19132,
},
["Terrifying Roar"] = {
14100,
1294313,
29685,
1324618,
1327713,
},
["Head Smash"] = {
14102,
1291712,
15652,
},
["Spikes"] = {
14104,
},
["Frost Blast"] = {
27808,
},
["Bloodpetal Poison Proc"] = {
14111,
},
["Flaying Vine"] = {
14112,
},
["Improved Poisons"] = {
14113,
21881,
},
["Tunneler Acid"] = {
14120,
},
["Lethality"] = {
14128,
},
["Muculent Fever"] = {
14130,
},
["Muculent Fever Proc"] = {
14133,
},
["Malice"] = {
14138,
},
["Remorseless"] = {
14143,
},
["Remorseless Attacks"] = {
14144,
},
["Ruthlessness"] = {
14156,
14157,
},
["Murder"] = {
14158,
},
["Coup de Grace"] = {
14162,
},
["Improved Slice and Dice"] = {
14165,
},
["Improved Expose Armor"] = {
14168,
1310697,
},
["Serrated Blades"] = {
14171,
461327,
461328,
},
["Improved Kidney Shot"] = {
14174,
},
["Cold Blood"] = {
14177,
},
["Relentless Strikes"] = {
14179,
438545,
468807,
},
["Relentless Strikes Effect"] = {
14181,
1314102,
},
["Premeditation"] = {
14183,
},
["Preparation"] = {
14185,
422621,
},
["Seal Fate"] = {
14186,
14189,
},
["Beast Slaying 27"] = {
14198,
},
["Gorishi Egg"] = {
14205,
},
["Summon Gorishi Grub"] = {
14206,
},
["JD Explosion"] = {
14208,
},
["Summon Enraged Felbat"] = {
14252,
},
["Ghostly Strike"] = {
14278,
1329326,
},
["Anubisath Guardian Targeted"] = {
14291,
474553,
},
["Fling Torch"] = {
14292,
},
["Lesser Magic Wand"] = {
14293,
},
["Summon Enraged Wyvern"] = {
14307,
},
["Summon Enraged Gryphon"] = {
14313,
},
["Summon Enraged Hippogryph"] = {
14329,
},
["Increased Agility 16"] = {
14330,
},
["Vicious Rend"] = {
14331,
16095,
},
["Increased Agility 17"] = {
14369,
},
["Increased Agility 18"] = {
14371,
},
["Golden Rod"] = {
14379,
},
["Truesilver Rod"] = {
14380,
},
["Increased Agility 19"] = {
14383,
},
["Increased Agility 20"] = {
14384,
},
["Increased Agility 21"] = {
14385,
},
["Increased Agility 22"] = {
14386,
},
["Increased Agility 23"] = {
14387,
},
["Increased Agility 24"] = {
14388,
},
["Increased Agility 25"] = {
14389,
},
["Increased Agility 26"] = {
14390,
},
["Increased Agility 27"] = {
14391,
},
["Increased Agility 28"] = {
14392,
},
["Increased Agility 29"] = {
14393,
},
["Increased Agility 30"] = {
14394,
},
["Increased Agility 31"] = {
14395,
},
["Increased Agility 32"] = {
14396,
},
["Increased Agility 33"] = {
14397,
},
["Increased Agility 34"] = {
14398,
},
["Increased Agility 35"] = {
14399,
},
["Increased Agility 36"] = {
14400,
},
["Increased Agility 37"] = {
14401,
},
["Increased Agility 38"] = {
14402,
},
["Increased Agility 39"] = {
14403,
},
["Increased Agility 40"] = {
14404,
},
["Increased Intellect 15"] = {
14405,
},
["Increased Intellect 16"] = {
14406,
},
["Increased Intellect 17"] = {
14407,
},
["Increased Intellect 18"] = {
14408,
},
["Increased Intellect 19"] = {
14409,
},
["Increased Intellect 20"] = {
14410,
},
["Increased Intellect 21"] = {
14411,
},
["Increased Intellect 22"] = {
14412,
},
["Increased Intellect 23"] = {
14413,
},
["Increased Intellect 24"] = {
14414,
},
["Increased Intellect 25"] = {
14415,
},
["Increased Intellect 26"] = {
14416,
},
["Increased Intellect 27"] = {
14417,
},
["Increased Intellect 28"] = {
14418,
},
["Increased Intellect 29"] = {
14419,
},
["Increased Intellect 30"] = {
14420,
},
["Increased Intellect 31"] = {
14421,
},
["Increased Intellect 32"] = {
14422,
},
["Increased Intellect 33"] = {
14423,
},
["Increased Intellect 34"] = {
14424,
},
["Increased Intellect 35"] = {
14425,
},
["Increased Intellect 36"] = {
14426,
},
["Increased Intellect 37"] = {
14427,
},
["Increased Intellect 38"] = {
14428,
},
["Increased Intellect 39"] = {
14429,
},
["Increased Intellect 40"] = {
14430,
},
["Increased Spirit 15"] = {
14433,
},
["Increased Spirit 16"] = {
14435,
},
["Increased Spirit 17"] = {
14436,
},
["Increased Spirit 18"] = {
14437,
},
["Increased Spirit 19"] = {
14438,
},
["Increased Spirit 20"] = {
14439,
},
["Increased Spirit 21"] = {
14440,
},
["Increased Spirit 22"] = {
14441,
},
["Increased Spirit 23"] = {
14442,
},
["Increased Spirit 24"] = {
14444,
},
["Increased Spirit 25"] = {
14447,
},
["Increased Spirit 26"] = {
14448,
},
["Increased Spirit 27"] = {
14449,
},
["Increased Spirit 28"] = {
14450,
},
["Increased Spirit 29"] = {
14451,
},
["Increased Spirit 30"] = {
14452,
},
["Increased Spirit 31"] = {
14453,
},
["Increased Spirit 32"] = {
14454,
},
["Increased Spirit 33"] = {
14455,
},
["Increased Spirit 34"] = {
14456,
},
["Increased Spirit 36"] = {
14457,
},
["Increased Spirit 37"] = {
14458,
},
["Increased Spirit 38"] = {
14459,
},
["Increased Spirit 39"] = {
14460,
},
["Increased Spirit 40"] = {
14461,
},
["Increased Stamina 15"] = {
14462,
},
["Increased Stamina 16"] = {
14463,
},
["Increased Stamina 17"] = {
14464,
},
["Increased Stamina 18"] = {
14465,
},
["Increased Stamina 19"] = {
14466,
},
["Increased Stamina 20"] = {
14467,
},
["Increased Stamina 21"] = {
14468,
},
["Increased Stamina 22"] = {
14469,
},
["Increased Stamina 23"] = {
14470,
},
["Increased Stamina 24"] = {
14471,
},
["Increased Stamina 25"] = {
14472,
},
["Increased Stamina 26"] = {
14473,
},
["Increased Stamina 27"] = {
14474,
},
["Increased Stamina 28"] = {
14475,
},
["Increased Stamina 29"] = {
14476,
},
["Increased Stamina 30"] = {
14477,
},
["Increased Stamina 31"] = {
14478,
},
["Increased Stamina 32"] = {
14479,
},
["Increased Stamina 33"] = {
14480,
},
["Increased Stamina 34"] = {
14481,
},
["Increased Stamina 35"] = {
14482,
},
["Increased Stamina 36"] = {
14483,
},
["Increased Stamina 37"] = {
14484,
},
["Increased Stamina 38"] = {
14485,
},
["Increased Stamina 39"] = {
14486,
},
["Increased Stamina 40"] = {
14487,
},
["Increased Strength 16"] = {
14488,
},
["Increased Strength 17"] = {
14489,
},
["Increased Strength 18"] = {
14490,
},
["Increased Strength 19"] = {
14491,
},
["Increased Strength 20"] = {
14492,
},
["Increased Strength 21"] = {
14493,
},
["Increased Strength 22"] = {
14494,
},
["Increased Strength 23"] = {
14495,
},
["Increased Strength 24"] = {
14496,
},
["Increased Strength 25"] = {
14497,
},
["Increased Strength 26"] = {
14498,
},
["Increased Strength 27"] = {
14499,
},
["Increased Strength 28"] = {
14500,
},
["Increased Strength 29"] = {
14501,
},
["Increased Strength 30"] = {
14502,
},
["Increased Strength 31"] = {
14503,
},
["Increased Strength 32"] = {
14504,
},
["Increased Strength 33"] = {
14505,
},
["Increased Strength 34"] = {
14506,
},
["Increased Strength 35"] = {
14507,
},
["Increased Strength 36"] = {
14508,
},
["Increased Strength 37"] = {
14509,
},
["Increased Strength 38"] = {
14510,
},
["Increased Strength 39"] = {
14511,
},
["Increased Strength 40"] = {
14512,
},
["Mental Agility"] = {
14520,
},
["Unbreakable Will"] = {
14522,
},
["Silent Resolve"] = {
14523,
},
["Martyrdom"] = {
14531,
},
["Increased Fire Resist 01"] = {
14540,
},
["Increased Frost Resist 01"] = {
14541,
},
["Increased Frost Resist 02"] = {
14542,
},
["Increased Frost Resist 06"] = {
14543,
},
["Increased Frost Resist 03"] = {
14544,
},
["Increased Frost Resist 04"] = {
14545,
},
["Increased Frost Resist 05"] = {
14546,
},
["Increased Frost Resist 07"] = {
14547,
},
["Increased Frost Resist 08"] = {
14548,
},
["Increased Frost Resist 09"] = {
14549,
},
["Increased Frost Resist 10"] = {
14550,
},
["Increased Frost Resist 11"] = {
14551,
},
["Increased Frost Resist 12"] = {
14552,
},
["Increased Frost Resist 14"] = {
14553,
},
["Increased Frost Resist 13"] = {
14554,
},
["Increased Frost Resist 15"] = {
14555,
},
["Increased Frost Resist 16"] = {
14556,
},
["Increased Frost Resist 17"] = {
14557,
},
["Increased Frost Resist 19"] = {
14558,
},
["Increased Frost Resist 20"] = {
14559,
},
["Increased Frost Resist 21"] = {
14560,
},
["Increased Frost Resist 22"] = {
14561,
},
["Increased Frost Resist 23"] = {
14562,
},
["Increased Frost Resist 25"] = {
14563,
},
["Increased Frost Resist 26"] = {
14564,
},
["Beast Slaying 30"] = {
14565,
},
["Increased Frost Resist 27"] = {
14566,
},
["Increased Frost Resist 28"] = {
14567,
},
["Increased Frost Resist 29"] = {
14568,
},
["Increased Frost Resist 30"] = {
14569,
},
["Increased Frost Resist 31"] = {
14570,
},
["Increased Frost Resist 32"] = {
14571,
},
["Increased Frost Resist 33"] = {
14572,
},
["Increased Frost Resist 34"] = {
14573,
},
["Increased Frost Resist 35"] = {
14574,
},
["Increased Frost Resist 36"] = {
14575,
},
["Increased Frost Resist 37"] = {
14576,
},
["Increased Frost Resist 38"] = {
14577,
},
["Increased Frost Resist 39"] = {
14578,
},
["Increased Frost Resist 40"] = {
14579,
},
["Increased Frost Resist 18"] = {
14580,
},
["Increased Frost Resist 24"] = {
14581,
},
["Increased Fire Resist 02"] = {
14582,
},
["Increased Fire Resist 03"] = {
14583,
},
["Increased Fire Resist 04"] = {
14584,
},
["Increased Fire Resist 05"] = {
14585,
},
["Increased Fire Resist 06"] = {
14586,
},
["Increased Fire Resist 07"] = {
14587,
},
["Increased Fire Resist 08"] = {
14588,
},
["Increased Fire Resist 09"] = {
14589,
},
["Increased Fire Resist 10"] = {
14590,
1324673,
},
["Increased Fire Resist 11"] = {
14591,
},
["Increased Fire Resist 12"] = {
14592,
},
["Increased Fire Resist 13"] = {
14593,
},
["Increased Fire Resist 14"] = {
14594,
},
["Increased Fire Resist 15"] = {
14595,
},
["Increased Fire Resist 16"] = {
14596,
},
["Increased Fire Resist 17"] = {
14597,
},
["Increased Fire Resist 18"] = {
14598,
},
["Increased Fire Resist 19"] = {
14599,
},
["Increased Fire Resist 20"] = {
14600,
},
["Increased Fire Resist 21"] = {
14601,
},
["Increased Fire Resist 22"] = {
14602,
},
["Increased Fire Resist 23"] = {
14603,
},
["Increased Fire Resist 24"] = {
14604,
},
["Increased Fire Resist 25"] = {
14605,
460962,
},
["Increased Fire Resist 26"] = {
14606,
},
["Increased Fire Resist 27"] = {
14607,
},
["Increased Fire Resist 28"] = {
14608,
},
["Increased Fire Resist 29"] = {
14609,
},
["Increased Fire Resist 30"] = {
14610,
},
["Increased Fire Resist 31"] = {
14611,
},
["Increased Fire Resist 32"] = {
14612,
},
["Increased Fire Resist 33"] = {
14613,
},
["Increased Fire Resist 34"] = {
14614,
},
["Increased Fire Resist 35"] = {
14615,
},
["Increased Fire Resist 36"] = {
14616,
},
["Increased Fire Resist 37"] = {
14617,
},
["Increased Fire Resist 38"] = {
14618,
},
["Increased Fire Resist 39"] = {
14619,
},
["Increased Fire Resist 40"] = {
14620,
},
["Increased Nature Resist 01"] = {
14622,
},
["Increased Nature Resist 02"] = {
14623,
},
["Increased Nature Resist 03"] = {
14624,
},
["Increased Nature Resist 04"] = {
14625,
},
["Increased Nature Resist 05"] = {
14626,
},
["Increased Nature Resist 07"] = {
14627,
},
["Increased Nature Resist 08"] = {
14628,
},
["Increased Nature Resist 09"] = {
14629,
},
["Increased Nature Resist 10"] = {
14630,
},
["Increased Nature Resist 06"] = {
14631,
},
["Increased Nature Resist 11"] = {
14632,
},
["Increased Nature Resist 12"] = {
14633,
},
["Increased Nature Resist 13"] = {
14634,
},
["Increased Nature Resist 14"] = {
14635,
},
["Increased Nature Resist 15"] = {
14636,
},
["Increased Nature Resist 16"] = {
14637,
},
["Increased Nature Resist 17"] = {
14638,
},
["Increased Nature Resist 18"] = {
14639,
},
["Increased Nature Resist 19"] = {
14640,
},
["Increased Nature Resist 20"] = {
14641,
},
["Summon Felhound Minion"] = {
14642,
},
["Increased Nature Resist 21"] = {
14643,
},
["Increased Nature Resist 22"] = {
14644,
},
["Increased Nature Resist 23"] = {
14645,
},
["Increased Nature Resist 24"] = {
14646,
},
["Increased Nature Resist 25"] = {
14647,
},
["Increased Nature Resist 26"] = {
14648,
},
["Increased Nature Resist 27"] = {
14649,
},
["Increased Nature Resist 28"] = {
14650,
},
["Increased Nature Resist 29"] = {
14651,
},
["Increased Nature Resist 30"] = {
14652,
},
["Increased Nature Resist 31"] = {
14653,
},
["Increased Nature Resist 32"] = {
14654,
},
["Increased Nature Resist 33"] = {
14655,
},
["Increased Nature Resist 34"] = {
14656,
},
["Increased Nature Resist 35"] = {
14657,
},
["Increased Nature Resist 36"] = {
14658,
},
["Increased Nature Resist 37"] = {
14659,
},
["Increased Nature Resist 38"] = {
14660,
},
["Increased Nature Resist 39"] = {
14661,
},
["Increased Nature Resist 40"] = {
14662,
},
["Increased Shadow Resist 01"] = {
14663,
},
["Increased Arcane Resist 01"] = {
14664,
},
["Increased Shadow Resist 02"] = {
14665,
},
["Increased Shadow Resist 03"] = {
14666,
},
["Increased Shadow Resist 04"] = {
14667,
},
["Increased Shadow Resist 05"] = {
14668,
},
["Increased Shadow Resist 06"] = {
14669,
},
["Increased Shadow Resist 07"] = {
14670,
},
["Increased Shadow Resist 08"] = {
14671,
},
["Increased Shadow Resist 09"] = {
14672,
},
["Increased Shadow Resist 10"] = {
14673,
},
["Increased Shadow Resist 11"] = {
14674,
},
["Increased Shadow Resist 12"] = {
14675,
},
["Increased Shadow Resist 13"] = {
14676,
},
["Increased Shadow Resist 14"] = {
14677,
},
["Increased Shadow Resist 15"] = {
14678,
},
["Increased Shadow Resist 16"] = {
14679,
},
["Increased Shadow Resist 17"] = {
14680,
},
["Increased Shadow Resist 18"] = {
14681,
},
["Increased Shadow Resist 19"] = {
14682,
},
["Increased Shadow Resist 20"] = {
14683,
},
["Increased Shadow Resist 21"] = {
14684,
},
["Increased Shadow Resist 22"] = {
14685,
},
["Increased Shadow Resist 23"] = {
14686,
},
["Increased Shadow Resist 24"] = {
14687,
},
["Increased Shadow Resist 25"] = {
14688,
},
["Increased Shadow Resist 26"] = {
14689,
},
["Increased Shadow Resist 27"] = {
14690,
},
["Increased Shadow Resist 28"] = {
14691,
},
["Increased Shadow Resist 29"] = {
14692,
},
["Increased Shadow Resist 30"] = {
14693,
},
["Increased Shadow Resist 31"] = {
14694,
},
["Increased Shadow Resist 32"] = {
14695,
},
["Increased Shadow Resist 33"] = {
14696,
},
["Increased Shadow Resist 35"] = {
14697,
},
["Increased Shadow Resist 36"] = {
14698,
},
["Increased Shadow Resist 37"] = {
14699,
},
["Increased Shadow Resist 38"] = {
14700,
},
["Increased Shadow Resist 39"] = {
14701,
},
["Increased Shadow Resist 40"] = {
14702,
},
["Increased Shadow Resist 34"] = {
14703,
},
["Increased Arcane Resist 02"] = {
14704,
},
["Increased Arcane Resist 03"] = {
14705,
},
["Increased Arcane Resist 04"] = {
14706,
},
["Increased Arcane Resist 05"] = {
14707,
},
["Increased Arcane Resist 06"] = {
14708,
},
["Increased Arcane Resist 07"] = {
14709,
},
["Increased Arcane Resist 08"] = {
14710,
},
["Increased Arcane Resist 09"] = {
14711,
},
["Increased Arcane Resist 10"] = {
14712,
},
["Increased Arcane Resist 11"] = {
14713,
},
["Increased Arcane Resist 12"] = {
14714,
},
["Increased Arcane Resist 13"] = {
14715,
},
["Increased Arcane Resist 14"] = {
14716,
},
["Increased Arcane Resist 15"] = {
14717,
},
["Increased Arcane Resist 16"] = {
14718,
},
["Increased Arcane Resist 17"] = {
14719,
},
["Increased Arcane Resist 18"] = {
14720,
},
["Increased Arcane Resist 19"] = {
14721,
},
["Increased Arcane Resist 20"] = {
14722,
},
["Increased Arcane Resist 21"] = {
14723,
},
["Increased Arcane Resist 22"] = {
14724,
},
["Increased Arcane Resist 23"] = {
14725,
},
["Increased Arcane Resist 24"] = {
14726,
},
["Increased Arcane Resist 25"] = {
14727,
},
["Increased Arcane Resist 26"] = {
14728,
},
["Increased Arcane Resist 27"] = {
14729,
},
["Increased Arcane Resist 28"] = {
14730,
},
["Increased Arcane Resist 29"] = {
14731,
},
["Increased Arcane Resist 30"] = {
14732,
},
["Increased Arcane Resist 31"] = {
14733,
},
["Increased Arcane Resist 32"] = {
14734,
},
["Increased Arcane Resist 33"] = {
14735,
},
["Increased Arcane Resist 34"] = {
14736,
},
["Increased Arcane Resist 35"] = {
14737,
},
["Increased Arcane Resist 36"] = {
14738,
},
["Increased Arcane Resist 37"] = {
14739,
},
["Increased Arcane Resist 38"] = {
14740,
},
["Increased Arcane Resist 39"] = {
14741,
},
["Increased Arcane Resist 40"] = {
14742,
},
["Improved Inner Fire"] = {
14747,
},
["Improved Power Word: Shield"] = {
14748,
},
["Improved Power Word: Fortitude"] = {
14749,
14767,
},
["Improved Mana Burn"] = {
14750,
},
["Inner Focus"] = {
14751,
},
["Stilled"] = {
14775,
},
["Idol Room Spawn C"] = {
14801,
},
["Idol Room Spawn B"] = {
14802,
},
["Increased Armor 200"] = {
14803,
},
["Copy of Release Rageclaw"] = {
14804,
},
["Greater Magic Wand"] = {
14807,
},
["Lesser Mystic Wand"] = {
14809,
},
["Greater Mystic Wand"] = {
14810,
439134,
439135,
},
["Dark Iron Drunk Mug"] = {
14813,
},
["Empathy"] = {
14816,
},
["Self Stun - 15 seconds"] = {
14821,
},
["Drunken Rage"] = {
14822,
14872,
22835,
},
["Drinking"] = {
14823,
},
["Test Enchant Fire Weapon"] = {
14847,
},
["Untalent Visual Effect"] = {
14867,
},
["Drunken Stupor"] = {
14869,
14870,
},
["Arei Transform"] = {
14888,
},
["Holy Specialization"] = {
14889,
},
["Dismounting Blow"] = {
14890,
},
["Smelt Dark Iron"] = {
14891,
14894,
},
["Inspiration"] = {
14892,
},
["Spiritual Healing"] = {
14898,
},
["Spiritual Guidance"] = {
14901,
},
["Master Healer"] = {
14904,
15024,
15025,
15026,
15027,
},
["Improved Renew"] = {
14908,
},
["Searing Light"] = {
14909,
},
["Improved Healing"] = {
14912,
},
["Twilight Focus"] = {
14913,
},
["Self Visual - Sleep Until Cancelled (DND)"] = {
14915,
16093,
},
["Nagmara's Love Potion"] = {
14928,
},
["Quickdraw Quiver"] = {
14930,
},
["Thick Leather Ammo Pouch"] = {
14932,
},
["Increased Spirit 35"] = {
14934,
},
["Increased Agility 41"] = {
14935,
},
["Increased Agility 42"] = {
14936,
},
["Increased Agility 43"] = {
14937,
},
["Increased Agility 44"] = {
14938,
},
["Increased Agility 45"] = {
14939,
},
["Increased Agility 46"] = {
14940,
},
["Increased Intellect 41"] = {
14941,
},
["Increased Intellect 42"] = {
14942,
},
["Increased Intellect 43"] = {
14943,
},
["Increased Intellect 44"] = {
14944,
},
["Increased Intellect 45"] = {
14945,
},
["Increased Intellect 46"] = {
14946,
},
["Increased Spirit 41"] = {
14947,
},
["Increased Spirit 42"] = {
14948,
},
["Increased Spirit 43"] = {
14949,
},
["Increased Spirit 44"] = {
14950,
},
["Increased Spirit 45"] = {
14951,
},
["Increased Spirit 46"] = {
14952,
},
["Increased Stamina 41"] = {
14953,
},
["Increased Stamina 42"] = {
14954,
},
["Increased Stamina 43"] = {
14955,
},
["Increased Stamina 44"] = {
14956,
},
["Increased Stamina 45"] = {
14957,
},
["Increased Stamina 46"] = {
14958,
},
["Increased Strength 41"] = {
14959,
},
["Increased Strength 42"] = {
14960,
},
["Increased Strength 43"] = {
14961,
},
["Increased Strength 44"] = {
14962,
},
["Increased Strength 45"] = {
14963,
},
["Increased Strength 46"] = {
14964,
},
["Increased Arcane Resist 41"] = {
14965,
},
["Increased Arcane Resist 42"] = {
14966,
},
["Increased Arcane Resist 43"] = {
14967,
},
["Increased Arcane Resist 44"] = {
14968,
},
["Increased Arcane Resist 45"] = {
14969,
},
["Increased Arcane Resist 46"] = {
14970,
},
["Increased Fire Resist 41"] = {
14971,
},
["Increased Fire Resist 42"] = {
14972,
},
["Increased Fire Resist 43"] = {
14973,
},
["Increased Fire Resist 44"] = {
14974,
},
["Increased Fire Resist 45"] = {
14975,
},
["Increased Fire Resist 46"] = {
14976,
},
["Increased Frost Resist 41"] = {
14977,
},
["Increased Frost Resist 42"] = {
14978,
},
["Increased Frost Resist 43"] = {
14979,
},
["Increased Frost Resist 44"] = {
14980,
},
["Increased Frost Resist 45"] = {
14981,
},
["Increased Frost Resist 46"] = {
14982,
},
["Vigor"] = {
14983,
1310708,
},
["Increased Nature Resist 41"] = {
14984,
},
["Increased Nature Resist 42"] = {
14985,
},
["Increased Nature Resist 43"] = {
14986,
},
["Increased Nature Resist 44"] = {
14987,
},
["Increased Nature Resist 45"] = {
14988,
},
["Increased Nature Resist 46"] = {
14989,
},
["Increased Shadow Resist 41"] = {
14990,
},
["Increased Shadow Resist 42"] = {
14991,
},
["Increased Shadow Resist 43"] = {
14992,
},
["Increased Shadow Resist 44"] = {
14993,
},
["Increased Shadow Resist 45"] = {
14994,
},
["Increased Shadow Resist 46"] = {
14995,
},
["Resurrection Sickness"] = {
15007,
},
["Summon Bomb"] = {
437853,
438861,
438862,
438863,
},
["Psychometry"] = {
15050,
},
["Distract Move"] = {
15051,
15056,
},
["Distract Test"] = {
15054,
15055,
},
["Arcane Instability"] = {
15058,
},
["Nagmara + Rocknot"] = {
15064,
},
["Create Tablet Transcript"] = {
15065,
},
["Summon Voidwalkers"] = {
15092,
15093,
15094,
},
["Summon Illusionary Dreamwatchers"] = {
15114,
},
["Cenarion Beacon"] = {
15120,
},
["Scarshield Portal"] = {
15125,
},
["Summon Burning Imp"] = {
15126,
15127,
447256,
447260,
447297,
447298,
447299,
447300,
},
["Create Sparkling Stone"] = {
15187,
},
["Create Pylon User's Manual"] = {
15211,
},
["Holy Nova"] = {
437821,
437823,
},
["Conjure Fel Salve"] = {
15247,
},
["Shank"] = {
15248,
15617,
1329283,
1329549,
},
["Keg Trap"] = {
15252,
},
["Mechanical Repair Kit"] = {
15255,
},
["Shadow Weaving"] = {
15257,
},
["Darkness"] = {
15259,
},
["Shadow Focus"] = {
15260,
},
["Blackout"] = {
15268,
15323,
15324,
15325,
15326,
},
["Spirit Tap"] = {
15270,
},
["Improved Mind Blast"] = {
15273,
},
["Improved Fade"] = {
15274,
},
["Improved Shadow Word: Pain"] = {
15275,
},
["Encage Emberseer"] = {
15281,
},
["Encaged Emberseer"] = {
15282,
},
["Plans: Dark Iron Plate"] = {
15299,
},
["DEBUG Create Samophlange Manual"] = {
15304,
},
["Shadow Affinity"] = {
15318,
},
["Nagmara's Vanish"] = {
15341,
},
["Create Windblossom Berries"] = {
15342,
},
["Create Whipper Root Tubers"] = {
15343,
},
["Create Night Dragon's Breath"] = {
15344,
},
["Item +Mana Leg R1"] = {
15345,
},
["Increased Armor 130"] = {
15367,
},
["Item +HP Leg R1"] = {
15388,
},
["Item +AC Leg R1"] = {
15390,
},
["Improved Psychic Scream"] = {
15392,
},
["Item +FR Leg R1"] = {
15393,
},
["Item +STR Leg R1"] = {
15396,
},
["Item +STA Leg R1"] = {
15399,
},
["Item +AGI Leg R1"] = {
15401,
},
["Item +INT Leg R1"] = {
15403,
},
["Item +SPI Leg R1"] = {
15405,
},
["Mind Flay"] = {
368320,
},
["Item +MANA/FR Leg R2"] = {
15408,
},
["Item +HP/FR Leg R2"] = {
15428,
},
["Item +AC/FR Leg R2"] = {
15437,
},
["Item +STR/FR Leg R2"] = {
15440,
},
["Item +STA/FR Leg R2"] = {
15442,
},
["Item +AGI/FR Leg R2"] = {
15445,
},
["Item +INT/FR Leg R2"] = {
15447,
},
["Item +SPI/FR Leg R2"] = {
15456,
},
["Item +STR/STA Leg R3"] = {
15461,
},
["Item +AC/FR Leg R3"] = {
15462,
},
["Increased Hit Chance 01"] = {
15464,
432639,
},
["Increased Hit Chance 02"] = {
15465,
460230,
},
["Increased Hit Chance 03"] = {
15466,
},
["Increased Hit Chance 04"] = {
15467,
},
["Increased Hit Chance 05"] = {
15468,
},
["Enveloping Web"] = {
15471,
},
["Shadowform"] = {
401980,
412527,
412569,
},
["Web Explosion"] = {
15474,
16469,
},
["Item +MANA/FR Leg R3"] = {
15488,
},
["Item +INT/SPI Leg R3"] = {
15489,
},
["Increased Armor 120"] = {
15508,
},
["Stoned - Channel Cast Visual"] = {
15533,
},
["Conjure Staff of Command "] = {
15539,
},
["Fist Weapons"] = {
15590,
15992,
1303015,
},
["Force of Will"] = {
15595,
18544,
18547,
18548,
18549,
18550,
},
["Hand of Justice"] = {
15601,
},
["Ironfoe"] = {
15641,
15642,
},
["Wake Up Princess"] = {
15658,
},
["Princess Saved"] = {
15660,
},
["Increased Armor 100"] = {
15666,
1324287,
},
["Increased Armor 250"] = {
15687,
},
["Beast Slaying 42"] = {
15688,
},
["Beast Slaying 105"] = {
15689,
},
["Increased Armor 150"] = {
15693,
},
["Increase Healing 53"] = {
15696,
},
["Summon Flamekin Torcher"] = {
15710,
},
["Summon Flamekin Rager"] = {
15711,
},
["Boomerang"] = {
15713,
},
["Summon"] = {
15734,
464847,
17272,
435571,
468298,
468299,
469463,
470117,
1264003,
1295682,
1306989,
1308017,
1308030,
1308031,
1308032,
1308033,
1308034,
1308646,
1308665,
1308861,
1315216,
},
["Arena Flash"] = {
15737,
15739,
15740,
15741,
},
["Summon Rookery Whelp"] = {
15745,
},
["Disturb Rookery Egg"] = {
15746,
},
["Shield Charge"] = {
15749,
1283407,
19131,
},
["Rookery Whelp Spawn-in Spell"] = {
15750,
},
["Green Mechanostrider"] = {
15780,
},
["Steel Mechanostrider"] = {
15781,
},
["Frostsaber Cub Death"] = {
15782,
},
["Lightning Breath"] = {
24845,
25013,
25014,
25015,
25016,
25017,
},
["Increased Armor 1000"] = {
15805,
},
["Attack Power 34"] = {
15806,
},
["Attack Power 32"] = {
15807,
},
["Attack Power 38"] = {
15808,
},
["Attack Power 42"] = {
15809,
},
["Attack Power 44"] = {
15810,
},
["Attack Power 46"] = {
15811,
},
["Attack Power 52"] = {
15812,
},
["Attack Power 54"] = {
15813,
},
["Attack Power 56"] = {
15814,
},
["Attack Power 58"] = {
15815,
},
["Attack Power 62"] = {
15816,
},
["Attack Power 64"] = {
15817,
},
["Attack Power 66"] = {
15818,
},
["Attack Power 68"] = {
15819,
},
["Attack Power 70"] = {
15820,
},
["Attack Power 72"] = {
15821,
},
["Attack Power 74"] = {
15823,
},
["Attack Power 76"] = {
15824,
},
["Attack Power 78"] = {
15825,
},
["Attack Power 80"] = {
15826,
},
["Attack Power 82"] = {
15827,
},
["Attack Power 84"] = {
15828,
},
["Attack Power 86"] = {
15829,
},
["Attack Power 88"] = {
15830,
},
["Attack Power 90"] = {
15831,
},
["Attack Power 92"] = {
15832,
},
["Dreamless Sleep Potion"] = {
15833,
},
["Tail Sweep"] = {
15847,
437375,
449890,
474742,
},
["Impale"] = {
15860,
16001,
16493,
24049,
26025,
26548,
28783,
},
["Superior Healing Ward"] = {
15869,
},
["Superior Healing Ward Passive"] = {
15872,
},
["Recipe: Crispy Bat Wing"] = {
15936,
},
["Fishing Skill +3"] = {
15956,
},
["Increased Armor 300"] = {
15957,
},
["Increased Magic Resist 10"] = {
15967,
},
["Glinting Steel Dagger"] = {
15972,
15974,
},
["Plans: Searing Golden Blade"] = {
15975,
},
["Puncture"] = {
15976,
1287886,
15978,
21911,
},
[" Two-Handed Axes"] = {
15985,
},
["Bijou Vanish"] = {
15993,
},
["Summon Burning Felhound"] = {
16002,
},
["Summon Burning Felguard"] = {
16004,
},
["Create Broodling Essence"] = {
16027,
},
["Create Eggscilliscope"] = {
16029,
},
["Merging Oozes"] = {
16032,
},
["Concussion"] = {
16035,
},
["Mind Probe"] = {
16037,
},
["Call of Flame"] = {
16038,
},
["Convection"] = {
16039,
},
["Reverberation"] = {
16040,
},
["Earth's Grasp"] = {
16043,
},
["Emberseer Full Strength"] = {
16047,
},
["Emberseer Growing"] = {
16048,
16049,
},
["Barrier of Light"] = {
16051,
},
["Emberseer Transform"] = {
16052,
},
["Flames of the Black Flight"] = {
16054,
},
["Nefarius Attack 001"] = {
16069,
},
["Burning Felguard Spawn"] = {
16074,
},
["Throw Axe"] = {
16075,
1249731,
},
["War Master Voone Unarmed Passive"] = {
16076,
},
["Emberseer Despawn"] = {
16078,
},
["Trial by Fire"] = {
16086,
},
["Cowering Roar"] = {
16096,
},
["Summon Spire Spiderling"] = {
16103,
16416,
16453,
448106,
},
["Crystallize"] = {
16104,
},
["Call of Thunder"] = {
16120,
},
["Phasing"] = {
16121,
16122,
},
["Blackhand Summoner Presummon Emote"] = {
16134,
16135,
},
["Summoning Portal"] = {
16136,
16139,
},
["Exploding Cadaver"] = {
16140,
16141,
},
["Cadaver Worms"] = {
16142,
},
["Smelt Thorium"] = {
16153,
16154,
},
["Elemental Focus"] = {
16164,
},
["Lightning Mastery"] = {
16579,
16580,
16581,
16582,
},
["Rend Blackhand Mounts"] = {
16167,
},
["Empower Will"] = {
16171,
},
["Totemic Focus"] = {
16173,
},
["Ancestral Healing"] = {
16176,
},
["Purification"] = {
16178,
},
["Tidal Focus"] = {
16179,
},
["Nature's Guidance"] = {
16180,
16196,
16198,
},
["Healing Focus"] = {
16181,
},
["Improved Healing Wave"] = {
16182,
},
["Improved Reincarnation"] = {
16184,
},
["Restorative Totems"] = {
16187,
},
["Nature's Swiftness"] = {
16188,
17116,
29274,
},
["Totemic Mastery"] = {
16189,
},
["Tidal Mastery"] = {
16194,
},
["Freeze Anim"] = {
16245,
},
["Thundering Strikes"] = {
16255,
},
["Guardian Totems"] = {
16258,
},
["Enhancing Totems"] = {
16259,
16295,
},
["Improved Lightning Shield"] = {
16261,
},
["Improved Ghost Wolf"] = {
16262,
},
["Elemental Weapons"] = {
16266,
},
["Spirit Weapons"] = {
16268,
},
["Two-Handed Axes and Maces"] = {
16269,
},
["Cadaver Stun"] = {
16310,
},
["Touch of Vaelastrasz"] = {
16319,
},
["Summon Broken Cadaver"] = {
16324,
},
["Summon Rend Blackhand"] = {
16328,
},
["Incorporeal Defense"] = {
16331,
},
["Divine Touch of Vaelastrasz"] = {
16332,
},
["Summon Spiteful Phantom"] = {
16334,
},
["Summon Wrath Phantom"] = {
16335,
},
["Create Cache of Mau'ari"] = {
16351,
},
["Vaelastrasz Spawn"] = {
16354,
},
["Rend Calls For Buff"] = {
16364,
16365,
},
["Bugs"] = {
16369,
},
["Maggots"] = {
16370,
},
["Rats"] = {
16371,
},
["Chromatic Protection: Fire"] = {
16373,
},
["Ozzie Explodes"] = {
16379,
},
["Chromatic Protection: Nature"] = {
16391,
},
["Chromatic Protection: Frost"] = {
16392,
},
["Banishment of Scale"] = {
16404,
},
["Crypt Scarabs"] = {
16418,
16594,
16795,
1220529,
},
["Crypt Scarab Confuse"] = {
16420,
},
["Vaelastrasz Dragon Form"] = {
16421,
},
["Crypt Scarab Suicide Passive"] = {
16423,
},
["Crypt Scarab Suicide"] = {
16424,
},
["Alien kill Sire"] = {
16426,
},
["Black Rot"] = {
16448,
},
["Maggot Slime"] = {
16449,
1302838,
},
["Kill Urok Minion"] = {
16452,
},
["Call Friends"] = {
16457,
},
["Ghoul Plague"] = {
16458,
},
["Festering Bites"] = {
16460,
},
["Slime Dysentery"] = {
16461,
},
["Kirtonos Transform"] = {
16467,
},
["Mother's Milk"] = {
16468,
},
["Summoned Urok"] = {
16473,
},
["Create Rookery Spawner"] = {
16474,
},
["Blood Craze"] = {
16487,
16488,
437713,
},
["Thistle Kinship"] = {
16499,
},
["Release Winna's Kitten"] = {
16502,
},
["Corrupted Saber Trap"] = {
16507,
},
["Intimidating Roar"] = {
16508,
1242884,
},
["Corrupted Saber Visual (DND)"] = {
16510,
},
["Hemorrhage"] = {
16511,
},
["Vile Poisons"] = {
16513,
},
["Worg Sentry"] = {
16527,
},
["Destroy Totems (PT)"] = {
16529,
},
["Smolderweb Protection"] = {
16530,
},
["Summon Frail Skeleton"] = {
16531,
},
["Emberseer Object Visual"] = {
16532,
},
["Emberseer Start"] = {
16533,
},
["Emberseer Bonus Damage"] = {
16534,
},
["Bastion"] = {
16538,
},
["Goretooth's Orders"] = {
16548,
},
["Drowning Death"] = {
16555,
16563,
},
["Disturb Rookery Egg (FAST)"] = {
16556,
},
["Destroy Spear"] = {
16557,
16558,
},
["Urok Minions Vanish"] = {
16562,
},
["Putrid Bile"] = {
16574,
16575,
},
["Elemental Alacrity"] = {
16578,
},
["Noggenfogger Elixir"] = {
16591,
16593,
16595,
},
["Summon Zombie"] = {
16590,
},
["Warchief's Blessing"] = {
16609,
355366,
1304594,
},
["Razorhide"] = {
16610,
},
["Agamaggan's Strength"] = {
16612,
},
["Lightning Strike"] = {
1304536,
1310142,
1310516,
},
["Lionheart"] = {
16617,
},
["Spirit of the Wind"] = {
16618,
},
["Quest - Temporal Parasite Death Summon"] = {
16619,
},
["Thorium Shield Spike"] = {
16624,
},
["Quest - Temporal Parasite Summon #2"] = {
16630,
},
["Quest - Temporal Parasite Summon #3"] = {
16631,
},
["Vaelan Spawns"] = {
16634,
},
["Berserker Charge"] = {
16636,
19471,
22886,
26561,
460765,
460766,
460767,
1270802,
},
["Increase Nature Dam 34"] = {
16638,
},
["Dense Grinding Stone"] = {
16639,
},
["Dense Weightstone"] = {
16640,
},
["Dense Sharpening Stone"] = {
16641,
},
["Pip is Quickwit"] = {
16710,
},
["Ghostly"] = {
441927,
},
["Launch"] = {
16716,
16717,
},
["Pip's Skinner"] = {
16718,
},
["Summon Pip Generator"] = {
16721,
},
["Durability Damage (PT)"] = {
16722,
},
["Hold Rifle"] = {
16723,
},
["Arcane Mastery"] = {
16734,
16735,
16736,
16737,
16738,
},
["Pip Questgiver On"] = {
16743,
},
["Unsheathe Rifle"] = {
16756,
},
["Arctic Reach"] = {
16757,
},
["Warosh Tickle"] = {
16771,
},
["Mortar Shot"] = {
16786,
},
["Warosh's Teleport"] = {
16787,
},
["Furious Anger"] = {
16791,
16792,
},
["Warosh's Transform"] = {
16801,
},
["Conflagration"] = {
461216,
},
["Copy of Simple Teleport"] = {
16807,
},
["Spawn Bile Slime"] = {
16809,
},
["Improved Wrath"] = {
16814,
1302521,
},
["Nature's Reach"] = {
16819,
},
["Improved Moonfire"] = {
16821,
},
["Natural Shapeshifter"] = {
16833,
},
["Improved Thorns"] = {
16836,
16839,
16840,
},
["Moonglow"] = {
16845,
},
["Improved Starfire"] = {
16850,
24480,
},
["Feral Aggression"] = {
16858,
16859,
16860,
16861,
16862,
},
["Spawn Bile Slimes"] = {
16865,
},
["Nature's Grace"] = {
16880,
},
["Elixir of the Giants"] = {
16883,
},
["Agility VIII"] = {
16885,
},
["Armor IV"] = {
16887,
},
["Intellect IX"] = {
16888,
},
["Greater Arcane Elixir"] = {
16889,
},
["Regeneration IV"] = {
16890,
},
["Moonfury"] = {
16896,
},
["Natural Weapons"] = {
16902,
16903,
16904,
16905,
16906,
},
["Improved Entangling Roots"] = {
16918,
},
["Starfire Stun"] = {
16922,
},
["Thick Hide"] = {
16929,
19609,
1306459,
},
["Brutal Impact"] = {
16940,
},
["Sharpened Claws"] = {
16942,
},
["Feral Instinct"] = {
16947,
},
["Blood Frenzy"] = {
16953,
16958,
16959,
403352,
412507,
445285,
},
["Shredding Attacks"] = {
16966,
},
["Improved Shred"] = {
16968,
},
["Predatory Strikes"] = {
16972,
},
["Feral Charge (Bear)"] = {
16979,
},
["Savage Fury"] = {
16998,
},
["Feral Swiftness"] = {
17002,
24867,
},
["Heart of the Wild"] = {
17003,
},
["Leader of the Pack"] = {
17007,
24932,
},
["Voodoo"] = {
17009,
},
["Devour Magic"] = {
19737,
19738,
19739,
},
["Agamaggan's Agility"] = {
17013,
},
["Bone Shards"] = {
17014,
},
["Winterfall Firewater"] = {
17205,
},
["Master Swordsmith"] = {
17039,
364164,
},
["Master Hammersmith"] = {
17040,
364167,
},
["Master Axesmith"] = {
17041,
364165,
},
[" Master Swordsmith"] = {
17042,
},
[" Master Axesmith"] = {
17043,
},
[" Master Hammersmith"] = {
17044,
},
["Increase Reputation"] = {
27290,
434475,
434486,
},
["Improved Mark of the Wild"] = {
17050,
17051,
17053,
17054,
17055,
},
["Decay"] = {
17052,
},
["Furor"] = {
17056,
17057,
17099,
1238181,
},
["Nature's Focus"] = {
17063,
},
["Summon Rotting Worms"] = {
17064,
},
["Naturalist"] = {
17069,
},
["Improved Regrowth"] = {
17074,
},
["Improved Enrage"] = {
17079,
17080,
17081,
17082,
},
["Player Released Thistle Bear"] = {
17085,
},
["Breath"] = {
1297517,
},
["Gift of Nature"] = {
17104,
},
["Improved Rejuvenation"] = {
17111,
},
["Magatha Incendia Powder"] = {
17117,
},
["Subtlety"] = {
17118,
23545,
},
["Improved Tranquility"] = {
17123,
},
["Pamela's Doll Trap"] = {
17132,
},
["Musty Tome Trap"] = {
17134,
19150,
},
["Onyxia Trans"] = {
17136,
},
["Port to Haleh"] = {
17159,
},
["Port to Mazthoril"] = {
17160,
},
["Summon Water Elemental"] = {
17162,
},
["Unsummon Mechanical Yeti"] = {
17163,
},
["Blue Flight"] = {
17167,
467360,
},
["Haleh's Will"] = {
17168,
},
["Summon Carrion Scarab"] = {
17169,
},
["Shadow Shot"] = {
29632,
},
["Alex's Audacity"] = {
17178,
},
["Enchanted Thorium"] = {
17180,
},
["Enchanted Leather"] = {
17181,
},
["Ras Becomes a Boy!"] = {
17186,
},
["Frostwhisper's Lifeblood"] = {
17189,
},
["Ras Frostwhisper Visual Dummy"] = {
17190,
},
["Call of the Hero"] = {
17200,
},
["Avenge"] = {
17202,
},
["Upgrade Zigguraut"] = {
17225,
17226,
},
["Raise Undead Scarab"] = {
17235,
},
["Possess"] = {
17250,
23307,
},
["Overgrowth"] = {
17245,
446394,
},
["Possessed"] = {
17246,
},
["Spirit Healer Res"] = {
17251,
},
["Bite"] = {
17253,
17254,
17255,
17256,
17257,
17258,
17259,
17260,
17261,
17262,
17263,
17264,
17265,
17266,
17267,
17268,
},
["Create Resonating Skull"] = {
17269,
},
["Create Bone Dust"] = {
17270,
},
["Cannon Fire"] = {
1233924,
1233926,
1233927,
},
["Enchant Annals of Darrowshire"] = {
17285,
},
["Knockout"] = {
17307,
},
["Summon Darrowshire Spirit"] = {
17310,
},
["Undead Slayer 81"] = {
17319,
},
["Increase Healing 84"] = {
17320,
},
["Spirit Spawn-in"] = {
17321,
},
["Shadow Reach"] = {
17322,
},
["Beast Slaying 132"] = {
17324,
},
["Spirit Particles"] = {
17327,
},
["Portal Effect: Stormwind"] = {
17334,
470451,
1216208,
1216252,
1216261,
1216264,
1216267,
1216272,
1216279,
1216303,
1325714,
},
["Argent Dawn"] = {
17351,
473666,
473687,
},
["Stormstrike"] = {
17364,
410156,
},
["Soul Freed"] = {
17370,
},
["Increase Healing 44"] = {
17371,
},
["Egan's Blaster Effect"] = {
17372,
},
["Balnazzar Transform Stun"] = {
17398,
},
["Perm. Illusion DeathKnight"] = {
17400,
},
["Summon Freed Soul"] = {
17408,
},
["Summon Anubisath Swarmguard"] = {
17430,
},
["Summon Anubisath Warrior"] = {
17431,
},
["Air Bubbles"] = {
17441,
17442,
17443,
17775,
18733,
},
["Summon Oracle Sphere"] = {
17449,
},
["Reputation - Armorsmithing"] = {
17451,
},
["Reputation - Weaponsmithing"] = {
17452,
},
["Undead Slayer 75"] = {
17457,
},
["Death Pact"] = {
1254017,
1254026,
},
["Raise Dead"] = {
28353,
1220687,
1253408,
1259104,
1262023,
1303266,
},
["Beast Slaying 48"] = {
17482,
},
["Ancestral Knowledge"] = {
17485,
},
["Crest of Retribution"] = {
17496,
},
["Surge of Strength"] = {
17499,
},
["Passive Root"] = {
17507,
},
["Undead Slayer 108"] = {
17508,
},
["Piccolo of the Flaming Fire"] = {
17512,
},
["Vitreous Focuser"] = {
17529,
},
["Perm. Illusion Pig"] = {
17533,
},
["Arcane Protection"] = {
21893,
},
["Stonescale Oil"] = {
17551,
},
["Recipe: Major Healing Potion"] = {
17586,
},
["Portal Effect: Ironforge"] = {
17607,
},
["Portal Effect: Darnassus"] = {
17608,
},
["Portal Effect: Orgrimmar"] = {
17609,
1325717,
},
["Portal Effect: Thunder Bluff"] = {
17610,
},
["Portal Effect: Undercity"] = {
17611,
},
["Increased Armor 400"] = {
17617,
},
["Reputation - Caer Darrow"] = {
17621,
17681,
},
["Caer Darrow Ghosts"] = {
17622,
},
["Summon Onyxia Whelp"] = {
17646,
},
["Create Onyxia Spawner"] = {
17647,
},
["Surrender"] = {
17648,
},
["Accept Surrender"] = {
17649,
},
["Image Projection"] = {
17651,
},
["Summon Spectral Projections"] = {
17653,
},
["Mortar Disturb"] = {
17671,
},
["Summon Spectral Essence"] = {
17672,
},
["Shade Form Visual"] = {
17673,
},
["Immune: Physical"] = {
17674,
},
["Lava Trap 1"] = {
17675,
},
["Lava Trap 3"] = {
17676,
},
["Lava Trap 4"] = {
17677,
},
["Despawn Spectral Combatants"] = {
17678,
},
["Shellfish Trap"] = {
17679,
},
["Spirit Spawn-out"] = {
17680,
},
["Full Heal"] = {
17683,
25840,
461992,
1222426,
1229013,
1265771,
1302510,
},
["Increase Fire Dam 39"] = {
17684,
},
["Time Out"] = {
17691,
},
["Summon Darrowshire Poltergeist (DND)"] = {
17694,
},
["Increased Critical 10"] = {
17713,
},
["Eruption"] = {
458407,
},
["Suffering"] = {
17736,
17753,
17754,
17755,
},
["Gutterspeak"] = {
17737,
},
["Peon Sleeping"] = {
17743,
},
["Force Target - Kick"] = {
17744,
},
["Increase Fire Dam 23"] = {
17747,
},
["Kick Peon"] = {
17748,
},
["Kick Peon Prologue"] = {
17749,
},
["Consume Shadows"] = {
17776,
17855,
17856,
17857,
17859,
17860,
},
["Wolfshead Helm Rage"] = {
17769,
29941,
},
["Wolfshead Helm Energy"] = {
17770,
29940,
},
["Spread"] = {
17772,
17774,
},
["Create Commission"] = {
17777,
},
["Cataclysm"] = {
17778,
},
["Fel Concentration"] = {
17783,
},
["Bane"] = {
17788,
},
["Improved Shadow Bolt"] = {
17793,
},
["Improved Corruption"] = {
17810,
24486,
},
["Improved Immolate"] = {
17815,
17833,
17834,
17835,
17836,
},
["Increase Nature Dam 29"] = {
17819,
},
["Increase Arcane Dam 23"] = {
17821,
},
["Increase Arcane Dam 24"] = {
17822,
},
["Increase Arcane Dam 26"] = {
17823,
},
["Increase Arcane Dam 27"] = {
17824,
},
["Increase Arcane Dam 29"] = {
17825,
},
["Increase Arcane Dam 30"] = {
17826,
},
["Increase Arcane Dam 31"] = {
17827,
},
["Increase Arcane Dam 33"] = {
17828,
},
["Increase Arcane Dam 34"] = {
17829,
},
["Increase Arcane Dam 36"] = {
17830,
},
["Increase Arcane Dam 37"] = {
17832,
},
["Increase Arcane Dam 39"] = {
17837,
},
["Increase Arcane Dam 40"] = {
17838,
},
["Increase Arcane Dam 41"] = {
17839,
},
["Increase Arcane Dam 43"] = {
17840,
},
["Increase Arcane Dam 44"] = {
17841,
},
["Increase Arcane Dam 46"] = {
17842,
},
["Increase Arcane Dam 47"] = {
17844,
},
["Increase Arcane Dam 49"] = {
17845,
},
["Increase Arcane Dam 50"] = {
17846,
},
["Increase Arcane Dam 51"] = {
17847,
},
["Increase Arcane Dam 53"] = {
17848,
},
["Increase Arcane Dam 54"] = {
17849,
},
["Shadow Portal"] = {
17863,
17939,
17943,
17944,
17946,
17948,
17950,
},
["Increase Fire Dam 24"] = {
17866,
},
["Increase Fire Dam 26"] = {
17867,
},
["Increase Fire Dam 27"] = {
17868,
},
["Increase Fire Dam 30"] = {
17869,
},
["Increase Fire Dam 31"] = {
17870,
},
["Increase Fire Dam 33"] = {
17871,
},
["Increase Fire Dam 34"] = {
17872,
},
["Increase Fire Dam 36"] = {
17873,
},
["Increase Fire Dam 37"] = {
17874,
},
["Increase Fire Dam 40"] = {
17875,
},
["Increase Fire Dam 41"] = {
17876,
},
["Increase Fire Dam 43"] = {
17878,
},
["Increase Fire Dam 44"] = {
17879,
},
["Increase Fire Dam 46"] = {
17880,
},
["Increase Fire Dam 47"] = {
17881,
},
["Increase Fire Dam 49"] = {
17882,
},
["Increase Fire Dam 50"] = {
17884,
},
["Increase Fire Dam 51"] = {
17885,
},
["Increase Fire Dam 53"] = {
17886,
},
["Increase Fire Dam 54"] = {
17887,
},
["Destructive Reach"] = {
17917,
},
["Agonizing Flames"] = {
17927,
},
["Emberstorm"] = {
17954,
},
["Ruin"] = {
17959,
},
["Kodo Bones Trap"] = {
17960,
},
["Scarlet Illusion"] = {
1231929,
},
["Sundering Cleave"] = {
17963,
25174,
},
["Increase Nature Dam 23"] = {
17987,
},
["Increase Nature Dam 24"] = {
17988,
},
["Increase Nature Dam 26"] = {
17989,
},
["Increase Nature Dam 27"] = {
17990,
},
["Increase Nature Dam 30"] = {
17991,
},
["Increase Nature Dam 31"] = {
17992,
},
["Increase Nature Dam 33"] = {
17993,
},
["Increase Nature Dam 36"] = {
17994,
},
["Increase Nature Dam 37"] = {
17995,
},
["Increase Nature Dam 39"] = {
17996,
},
["Increase Nature Dam 40"] = {
17997,
},
["Increase Nature Dam 41"] = {
17998,
},
["Increase Nature Dam 43"] = {
17999,
},
["Increase Nature Dam 44"] = {
18000,
},
["Increase Nature Dam 46"] = {
18001,
},
["Increase Nature Dam 47"] = {
18002,
},
["Increase Nature Dam 49"] = {
18003,
},
["Increase Nature Dam 50"] = {
18004,
},
["Increase Nature Dam 51"] = {
18005,
},
["Increase Nature Dam 53"] = {
18006,
},
["Increase Nature Dam 54"] = {
18007,
},
["Increase Shadow Dam 26"] = {
18008,
},
["Increase Shadow Dam 27"] = {
18009,
},
["Increase Shadow Dam 29"] = {
18010,
},
["Increase Shadow Dam 30"] = {
18011,
},
["Increase Shadow Dam 31"] = {
18012,
},
["Increase Shadow Dam 33"] = {
18013,
},
["Increase Shadow Dam 34"] = {
18014,
},
["Increase Shadow Dam 36"] = {
18015,
},
["Increase Shadow Dam 37"] = {
18016,
},
["Increase Shadow Dam 39"] = {
18017,
},
["Increase Shadow Dam 40"] = {
18018,
},
["Increase Shadow Dam 41"] = {
18019,
},
["Increase Shadow Dam 43"] = {
18020,
},
["Increase Shadow Dam 44"] = {
18021,
},
["Increase Shadow Dam 46"] = {
18022,
},
["Increase Shadow Dam 47"] = {
18023,
},
["Increase Shadow Dam 49"] = {
18024,
},
["Increase Shadow Dam 50"] = {
18025,
},
["Increase Shadow Dam 51"] = {
18026,
},
["Increase Shadow Dam 53"] = {
18027,
},
["Increase Shadow Dam 54"] = {
18028,
},
["Increase Healing 35"] = {
18029,
25067,
},
["Increase Healing 37"] = {
18030,
},
["Increase Healing 40"] = {
18031,
},
["Increase Healing 42"] = {
18032,
},
["Increase Healing 46"] = {
18033,
},
["Increase Healing 48"] = {
18034,
},
["Increase Healing 51"] = {
18035,
},
["Increase Healing 55"] = {
18036,
22748,
},
["Increase Healing 57"] = {
18037,
},
["Increase Healing 59"] = {
18038,
},
["Increase Healing 62"] = {
18039,
},
["Increase Healing 64"] = {
18040,
},
["Increase Healing 66"] = {
18041,
},
["Increase Healing 68"] = {
18042,
},
["Increase Healing 70"] = {
18043,
},
["Increase Healing 73"] = {
18044,
},
["Increase Healing 75"] = {
18045,
},
["Increase Healing 77"] = {
18046,
},
["Increase Healing 79"] = {
18047,
},
["Increase Healing 81"] = {
18048,
},
["Attack Power 200"] = {
18060,
},
["Increased Dodge 8"] = {
18062,
},
["Increased Parry 5"] = {
18063,
},
["Increased Block 20"] = {
18064,
},
["Increased Hit Chance 10"] = {
18066,
},
["Beast Slaying 45"] = {
18067,
},
["Increased Armor 270"] = {
18068,
},
["Increased Armor 160"] = {
18069,
},
["Earthborer Acid"] = {
18070,
},
["Undead Slayer 30"] = {
18074,
1298407,
},
["Beast Slaying 72"] = {
18076,
},
["Demon Slaying 33"] = {
18079,
},
["Beast Slaying 21"] = {
18080,
},
["Demon Slaying 78"] = {
18087,
},
["Nightfall"] = {
18094,
},
["Undead Slayer 45"] = {
18098,
},
["Beast Slaying 39"] = {
18109,
},
["Transform Viewing Room Students"] = {
18110,
},
["Manifestation Cleansing"] = {
18113,
},
["Viewing Room Student Transform - Effect"] = {
18115,
},
["Kirtonos Gargoyle Passive"] = {
18116,
},
["Aftermath"] = {
18119,
},
["Blessed Sunfruit"] = {
18125,
},
["Improved Firebolt"] = {
18126,
18127,
},
["Improved Lash of Pain"] = {
18128,
18129,
},
["Devastation"] = {
18130,
},
["Intensity"] = {
18135,
},
["Shadowguard"] = {
19331,
459709,
466269,
},
["GM Only ON"] = {
18139,
},
["Blessed Sunfruit Juice"] = {
18141,
},
["Peasant Transform"] = {
18142,
},
["Force Target - Kick with impact"] = {
18145,
},
["Kodo Kombobulator"] = {
18172,
18269,
18362,
18377,
18793,
},
["Summon Undead Ravager"] = {
18166,
},
["Improved Curse of Weakness"] = {
18179,
18180,
18181,
},
["Improved Life Tap"] = {
18182,
},
["Sire's Suicide"] = {
18184,
},
["Increased Armor 180"] = {
18188,
},
["Increased Armor 140"] = {
18190,
},
["Increased Stamina"] = {
18191,
25661,
},
["Increased Agility"] = {
18192,
},
["Increased Spirit"] = {
18193,
},
["Mana Regeneration"] = {
18194,
},
["Increased Armor 220"] = {
18195,
},
["Undead Slayer 66"] = {
18198,
},
["Beast Slaying 24"] = {
18201,
},
["Beast Slaying 60"] = {
18207,
},
["Test Grow"] = {
18209,
},
["Test Shrink"] = {
18210,
},
["Demon Slaying 99"] = {
18212,
},
["Grim Reach"] = {
18218,
},
["Health Regeneration"] = {
18222,
},
["Artisan Fishing"] = {
18249,
},
["Artisan Cook"] = {
18261,
},
["Call Bloodshot"] = {
18262,
},
["Shadow Mastery"] = {
18271,
},
["Increased Armor 210"] = {
18281,
},
["Dummy Spell"] = {
18282,
},
["Improved Curse of Exhaustion"] = {
18310,
18311,
18312,
18313,
},
["Incapacitating Shout"] = {
18328,
},
["Haunted"] = {
18347,
},
["Poltergeist Periodic Schedule (DND)"] = {
18348,
},
["Poltergeist Periodic (DND)"] = {
18349,
},
["Create Dawn's Gambit"] = {
18367,
},
["Aynasha's Root"] = {
18373,
},
["Aynasha's Arrow"] = {
18375,
},
["Poltergeist Despawn (DND)"] = {
18380,
},
["Increased Critical Spell"] = {
18382,
18384,
23433,
23434,
1223455,
},
["Poltergeist Despawn Schedule (DND)"] = {
18383,
},
["Onyxia"] = {
18387,
},
["dmg5"] = {
18389,
},
["dmg6"] = {
18390,
},
["Speed Burst"] = {
18391,
25184,
},
["Dismounting Shot"] = {
18395,
},
["Bolt of Runecloth"] = {
18401,
},
["Runecloth Belt"] = {
18402,
},
["Silenced - Kick"] = {
18425,
1324485,
},
["Aggression"] = {
18427,
},
["Dragon Hover"] = {
18430,
},
["Dummy Trigger 2"] = {
18433,
},
["Vanish Purge"] = {
18461,
},
["Arcane Meditation"] = {
18462,
},
["Counterspell - Silenced"] = {
1324401,
1329553,
},
["Summon Minion"] = {
18476,
},
["Berserker Rage"] = {
18499,
},
["Wing Buffet"] = {
18500,
23339,
368941,
369077,
369080,
369103,
369105,
443774,
443790,
443828,
443829,
},
["Divine Fury"] = {
18530,
},
["Ritual of Doom"] = {
20700,
},
["Ritual of Doom Effect"] = {
18541,
},
["Overdrive"] = {
18546,
448828,
},
["Mental Strength"] = {
18551,
},
["Runecloth Bandage"] = {
18629,
18631,
},
["Heavy Runecloth Bandage"] = {
18630,
},
[" Heavy Runecloth Bandage"] = {
18632,
},
["Target Dummy - Event 001"] = {
18634,
},
["Summon Marduk the Black"] = {
18650,
},
["Mortar Animate"] = {
18655,
},
["Araj's Phylactery"] = {
18661,
},
["Corrupt Redpath"] = {
18666,
},
["Increased All Resist 01"] = {
18672,
},
["Increased All Resist 02"] = {
18673,
},
["Increased All Resist 03"] = {
18674,
},
["Increased All Resist 04"] = {
18675,
},
["Increased All Resist 05"] = {
18676,
},
["Increased All Resist 06"] = {
18677,
},
["Increased All Resist 07"] = {
18678,
},
["Increased All Resist 08"] = {
18679,
},
["Increased All Resist 09"] = {
18680,
},
["Increased All Resist 10"] = {
18681,
},
["Increased All Resist 11"] = {
18682,
},
["Increased All Resist 12"] = {
18683,
},
["Increased All Resist 13"] = {
18684,
},
["Increased All Resist 14"] = {
18685,
},
["Increased All Resist 15"] = {
18686,
},
["Increased All Resist 16"] = {
18687,
},
["Increased All Resist 17"] = {
18688,
},
["Increased All Resist 18"] = {
18689,
},
["Increased All Resist 19"] = {
18690,
},
["Increased All Resist 20"] = {
18691,
},
["Improved Healthstone"] = {
18692,
18693,
},
["Improved Imp"] = {
18694,
},
["Demonic Embrace"] = {
18697,
},
["Curse of the Darkmaster"] = {
18702,
},
["Improved Health Funnel"] = {
18703,
},
["Improved Voidwalker"] = {
18705,
},
["Master Summoner"] = {
18709,
},
["Fel Vitality"] = {
18731,
},
["Blue Dragon Immunity (PT)"] = {
18747,
},
["Improved Sayaad"] = {
18754,
},
["Master Conjuror"] = {
18757,
18758,
},
["Improved Firestone"] = {
18767,
18768,
},
["Unholy Power"] = {
18769,
},
["Improved Spellstone"] = {
18774,
18775,
},
["Young Tirion"] = {
18794,
},
["Peon Sleeping (Stun emote)"] = {
18795,
},
["Light Test"] = {
18800,
},
["TESTT"] = {
18801,
},
["Taelan's Suffering"] = {
18810,
},
["Taelan's Suffering Effect"] = {
18811,
},
["Insight"] = {
1299796,
},
["Improved Subjugate Demon"] = {
18821,
18822,
18823,
18824,
18825,
},
["Improved Bane of Agony"] = {
18827,
},
["Diablo"] = {
18873,
},
["Target Dummy - Event 002"] = {
18907,
},
["Dissipate Sand Storm"] = {
18908,
},
["Trigger Silithid"] = {
18936,
},
["Double Attack"] = {
18941,
18943,
19194,
19817,
19818,
469122,
469123,
},
["The Lion Horn of Stormwind"] = {
18946,
},
["Invisibility and Stealth Detection"] = {
18950,
368431,
1233736,
1234196,
},
["Spirit Particles (green)"] = {
18951,
},
["Ranshalla Waiting"] = {
18953,
},
["Ranshalla Despawn"] = {
18954,
},
["Ranshalla's Torch Trap"] = {
18955,
1312128,
},
["Rat Aggro Clear"] = {
18959,
18967,
},
["Teleport: Moonglade"] = {
19027,
},
["Taelan Death"] = {
18969,
},
["Self Stun - (Visual only)"] = {
18970,
},
["Message to Grand Inquisitor"] = {
18971,
},
["Tirion Message to Isillien"] = {
18973,
},
["Self Resurrection"] = {
18976,
},
["Frost"] = {
367071,
1306518,
},
["Resist Silence 05"] = {
18985,
},
["Lunaclaw Spirit"] = {
18986,
},
["Create Relic Bundle"] = {
18988,
},
["Ranshalla's Altar Trap"] = {
18993,
},
["Ranshalla - Bind Wildkin"] = {
18994,
},
["Kodo Riding"] = {
18995,
18996,
},
["Tirion Message to Isillien 002"] = {
18997,
},
["Summon Human Skull"] = {
19031,
},
["Throw Human Skull"] = {
19032,
},
["Blighthound Call"] = {
19033,
},
["Cured Rugged Hide"] = {
19047,
},
["Rugged Armor Kit"] = {
19058,
},
["Summon Conquered Soul"] = {
19096,
},
["MHTest01 Effect"] = {
19105,
},
["MHTest02"] = {
19108,
},
["MHTest02 Effect"] = {
19109,
},
["Xabraxxis Demon Bag"] = {
19127,
},
["Massive Tremor"] = {
19129,
},
["Avatar"] = {
19135,
24646,
},
["Humanoid Slaying"] = {
19151,
19152,
19153,
456361,
},
["Savage Strikes"] = {
19159,
},
["Pattern: Volcanic Leggings"] = {
19169,
},
["Entrapment"] = {
19184,
19185,
465230,
},
["Hate to 90%"] = {
19195,
},
["Surge"] = {
19196,
25787,
464250,
},
["Pattern: Devilsaur Gauntlets"] = {
19204,
},
[" Pattern: Onyxia Scale Cloak"] = {
19213,
},
["Surge 2"] = {
19223,
},
["Zergling"] = {
19226,
19227,
},
["Improved Wing Clip"] = {
19228,
19229,
},
["Panda"] = {
19230,
},
["Clever Traps"] = {
19239,
},
["Spell Lock"] = {
19648,
19650,
},
["Survivalist"] = {
19255,
},
["Deterrence"] = {
19263,
},
["Lava Breath"] = {
444680,
444682,
},
["Improved Feign Death"] = {
19286,
19287,
},
["Surefooted"] = {
19290,
},
["Counterattack"] = {
19306,
20909,
20910,
1242634,
},
["Vicious Bite"] = {
19319,
1263129,
},
["Chastise"] = {
19337,
},
["MHTest03"] = {
19362,
},
["Ground Stomp"] = {
19364,
462259,
1310189,
},
["Summon Infected Mossflayer"] = {
19368,
},
["Killer Instinct"] = {
19370,
},
["Survival Tactics"] = {
19376,
},
["Beast Slaying 33"] = {
19380,
},
["Melee Specialization"] = {
19381,
19382,
19383,
19384,
19385,
},
["Summon Lava Spawn"] = {
19392,
},
["Summon Gordunni chest (JUNK)"] = {
19394,
},
["Gordunni Trap"] = {
19395,
},
["Incinerate"] = {
19396,
19397,
415750,
},
["Improved Concussive Shot"] = {
19407,
19410,
22915,
24465,
28445,
1324511,
},
["Panic"] = {
1230576,
},
["Lava Bomb"] = {
19411,
20474,
},
["Efficiency"] = {
19416,
},
["Improved Hunter's Mark"] = {
19421,
},
["Lethal Attacks"] = {
19426,
},
["Aimed Shot"] = {
19434,
20900,
20901,
20902,
20903,
20904,
27632,
1236188,
1294124,
},
["Mooncloth Boots"] = {
19435,
19437,
},
["Lava Bomb Despawn"] = {
19436,
},
["Frenzy"] = {
19451,
19615,
19621,
19812,
22428,
23128,
23342,
26041,
26051,
28371,
428728,
431606,
1215755,
},
["Hive'Zora Egg"] = {
19453,
},
["Improved Arcane Shot"] = {
19454,
},
["Hive'Zora Wasp"] = {
19459,
},
["Barrage"] = {
19461,
},
["Improved Serpent Sting"] = {
19464,
24467,
},
["Naga Statue Spell"] = {
19473,
},
["Tainted Blood"] = {
19661,
19662,
19663,
19664,
},
["Paranoia"] = {
19481,
},
["Majordomo Teleport Visual"] = {
19484,
470665,
},
["Mortal Shots"] = {
19485,
},
["Antimagic Pulse"] = {
19492,
29462,
29463,
},
["Hawk Eye"] = {
19498,
},
["Sickly Critter Aura"] = {
19502,
},
["Ranged Weapon Specialization"] = {
19507,
442891,
},
["Enrage Trigger"] = {
19515,
},
["Majordomo Teleport"] = {
19527,
},
["Improved Aspect of the Monkey"] = {
19549,
},
["Deadly Aspects"] = {
19552,
},
["Improved Eyes of the Beast"] = {
19557,
19558,
},
["Summon Gnashjaw"] = {
19561,
},
["Salt Shaker"] = {
19567,
},
["Split"] = {
19569,
19570,
},
["Destroy Ghost Magnet"] = {
19571,
},
["Improved Mend Pet"] = {
19572,
},
["Bestial Wrath"] = {
19574,
1310831,
},
["Spirit Bond"] = {
20917,
20926,
24592,
1231854,
1231855,
1231858,
1231859,
},
["Endurance Training"] = {
19583,
},
["Bestial Discipline"] = {
19590,
},
["Egg Explosion"] = {
19593,
},
["Bestial Swiftness"] = {
19596,
},
["Bestial Fury"] = {
19603,
19605,
19606,
19607,
19608,
},
["Bestial Fury Effect"] = {
19604,
},
["Despawn Caster"] = {
19614,
451227,
},
["Unleashed Fury"] = {
19616,
},
["Summon Flames"] = {
19629,
},
["Incite Flames"] = {
19635,
},
["Fire Blossom"] = {
19636,
},
["Silver Skeleton Key"] = {
19666,
},
["Golden Skeleton Key"] = {
19667,
},
["Truesilver Skeleton Key"] = {
19668,
},
["Arcanite Skeleton Key"] = {
19657,
19669,
},
["Feral Charge"] = {
19675,
414920,
414921,
414923,
414925,
1238122,
1238124,
},
["Beast Slaying 18"] = {
19691,
},
["Well Fed"] = {
19705,
19706,
19708,
19709,
19710,
19711,
24799,
24870,
25694,
25941,
1225778,
1225779,
1225780,
1225782,
1248406,
1248420,
1248421,
1248422,
1248688,
1249519,
1249520,
1249521,
1249523,
1249907,
1249926,
1249927,
1283082,
1294007,
1302064,
1319310,
},
["Hate to 50%"] = {
19707,
},
["Resurrect Trooper"] = {
19721,
},
["Summon Scarlet Trooper"] = {
19722,
},
["Advanced Target Dummy - Event 003"] = {
19723,
},
["Trooper Ping"] = {
19749,
},
["Aynasha's Bow"] = {
19767,
},
["Gizelton Caravan"] = {
19768,
19770,
},
["Serrated Bite"] = {
19771,
},
["Elemental Fire"] = {
19773,
20563,
},
["Increased Armor 110"] = {
19787,
},
["Dense Blasting Powder"] = {
19788,
},
["Conjure Torch of Retribution"] = {
19797,
},
["Summon Arcanite Dragonling"] = {
19802,
27602,
},
["Arcanite Dragonling"] = {
23052,
23074,
},
["Injure Self"] = {
19806,
},
["Masterwork Target Dummy Effect"] = {
19808,
},
["Masterwork Target Dummy Passive"] = {
19809,
},
["Injure Self on Spawn"] = {
19810,
},
["Mangle"] = {
19820,
22689,
409828,
465483,
},
["Arcane Bomb"] = {
466357,
},
["Summon Blackwing Legionnaire"] = {
19826,
},
["Summon Blackwing Mage"] = {
19827,
},
["Summon Death Talon Dragonspawn"] = {
19828,
},
["Dragon Orb"] = {
19869,
23021,
462518,
1233003,
},
["Improved Intimidating Shout"] = {
19870,
19871,
24456,
},
["Destroy Egg"] = {
19873,
},
["Track Demons"] = {
19878,
},
["Track Dragonkin"] = {
19879,
},
["Track Elementals"] = {
19880,
},
["Track Giants"] = {
19882,
},
["Track Undead"] = {
19884,
},
["Track Hidden"] = {
19885,
},
["dmg7"] = {
19901,
},
["Test Enchant Weapon Flame"] = {
19927,
},
["Pacify Self"] = {
19951,
440108,
1237720,
},
["Superior Strength"] = {
19984,
},
["Superior Spirit"] = {
19986,
},
["Greater Stats"] = {
19988,
},
["Superior Agility"] = {
19989,
},
["Major Stamina"] = {
19990,
},
["Major Intellect"] = {
19991,
},
["Greater Resistance"] = {
19992,
},
["Windsor Dismisses Horse DND"] = {
20000,
},
["Mercutio Horse Dummy DND"] = {
20001,
},
["Intellect 15"] = {
20002,
},
["Spirit 15"] = {
20003,
},
["Engulfing Flames"] = {
1297589,
},
["Immune Effect: Taunt"] = {
20027,
},
["Tammra Sapling"] = {
20041,
},
["Improved Blessing of Might"] = {
20042,
20045,
20046,
20047,
20048,
},
["Improved Retribution Aura"] = {
20091,
20092,
},
["Benediction"] = {
20101,
},
["BM Only OFF"] = {
20114,
},
["BM Only ON"] = {
20115,
},
["Consecration"] = {
437884,
},
["Conviction"] = {
20117,
},
["Redoubt"] = {
20127,
20128,
},
["Improved Devotion Aura"] = {
20138,
},
["Summon Onyxian Whelp"] = {
20172,
},
["Raid Buff Fire"] = {
20173,
},
["Guardian's Favor"] = {
20174,
},
["Reckoning"] = {
20177,
20178,
1326084,
},
["Judgement of Light"] = {
28775,
},
["Improved Blessing of Salvation"] = {
20194,
20195,
},
["One-Handed Weapon Specialization"] = {
20196,
},
["Arcanite Rod"] = {
20201,
},
["Spiritual Focus"] = {
20205,
},
["Illumination"] = {
20210,
20272,
1310908,
},
["Gnomish Engineer"] = {
20219,
},
["Gnomish Engineering"] = {
20220,
},
["Goblin Engineering"] = {
20221,
},
["Goblin Engineer"] = {
20222,
},
["Improved Seals"] = {
20224,
},
["Aggro"] = {
20226,
22701,
22764,
22765,
474220,
},
["Retaliation"] = {
20230,
20240,
22857,
22858,
},
["Healing Light"] = {
20237,
},
["Devastate"] = {
20243,
403195,
403196,
403355,
},
["Improved Blessing of Wisdom"] = {
20244,
20245,
},
["Improved Flash of Light"] = {
20249,
20250,
20251,
},
["Intercept"] = {
20252,
20616,
20617,
27577,
27826,
427745,
},
["Intercept Stun"] = {
20253,
20614,
20615,
427746,
},
["Improved Concentration Aura"] = {
20254,
},
["Divine Intellect"] = {
20257,
},
["Divine Strength"] = {
20262,
},
["Summon Player"] = {
20279,
20311,
20477,
21150,
21727,
22951,
24776,
25104,
26229,
26446,
450588,
},
["Improved Seal of the Crusader"] = {
20335,
20336,
20337,
},
["Lasting Judgement"] = {
20359,
20360,
20361,
},
["Tag: Purple Cloud"] = {
20367,
},
["Tag: Red Skulls"] = {
20368,
},
["Tag: Purple Ball"] = {
20369,
},
["Tag: Red Glow"] = {
20370,
},
["Tag: Green Glow"] = {
20371,
},
["Tag: Hearts"] = {
20372,
},
["Tag: Sleep"] = {
20373,
},
["Tag: Arrow"] = {
20374,
},
["Lady Prestor Transforms DND"] = {
20409,
},
["Tag: Clear"] = {
20410,
},
["Drunken Pit Crew"] = {
20436,
},
["Windsor Death DND"] = {
20465,
},
["Lady Prestor Despawns DND"] = {
20466,
},
["Improved Righteous Fury"] = {
20468,
},
["Living Bomb"] = {
401731,
},
["Armageddon"] = {
20478,
461121,
461862,
},
["Garr Armor Debuff"] = {
20481,
},
["Firesworn Eruption Trigger"] = {
20482,
},
["Improved Hammer of Justice"] = {
20487,
},
["Resonite Crystal"] = {
20492,
},
["Ritual of Doom Trigger Effect"] = {
20493,
},
["Summon Lava Bomb 1"] = {
20494,
},
["Summon Lava Bomb 2"] = {
20495,
},
["Improved Berserker Rage"] = {
20500,
23690,
},
["Improved Execute"] = {
20502,
},
["Improved Intercept"] = {
20504,
},
["Summon Magmakin"] = {
20506,
},
["Magmakin Confuse"] = {
20507,
},
["TEST AVATAR"] = {
20509,
},
["TEST AVATAR FORM"] = {
20510,
},
["Ruul Snowhoof Shapechange (DND)"] = {
20514,
},
["Mor'rogal Enchant"] = {
20528,
},
["Ashenvale Outrunner Sneak"] = {
20540,
},
["Fetch!"] = {
20541,
467883,
467884,
467885,
},
["Attract Rager"] = {
20544,
},
["Infernal Spawn Trigger"] = {
20546,
},
["Root Self"] = {
20548,
23973,
470009,
1290732,
},
["Cultivation"] = {
20552,
1312643,
1312650,
},
["Golemagg's Trust"] = {
20553,
20556,
},
["Berserking"] = {
20554,
23505,
24378,
1286304,
},
["Beast Slaying"] = {
20557,
456347,
},
["Ragnaros Submerge Visual"] = {
20567,
},
["Blood Fury"] = {
20572,
},
["Hardiness"] = {
20573,
},
["Savage"] = {
20574,
},
["Command"] = {
20575,
20576,
21563,
},
["Cannibalize"] = {
20577,
20578,
},
["Shadowmeld"] = {
20580,
1289453,
1294462,
1307132,
1310023,
},
["Wisp Spirit"] = {
20585,
},
["Ragged John's Neverending Cup"] = {
20590,
},
["Escape Artist"] = {
20589,
},
["Expansive Mind"] = {
20591,
1259802,
1259803,
},
["Engineering Specialization"] = {
20593,
},
["Ruthless"] = {
20597,
},
["The Human Spirit"] = {
20598,
},
["Perception"] = {
20600,
},
["Undead Slayer 15"] = {
20606,
1298406,
},
["Increased Staff"] = {
20607,
24921,
},
["Test Mod Water Breathing (PT)"] = {
20624,
},
["Ritual of Doom Sacrifice"] = {
20625,
},
["Medium Leather"] = {
20648,
},
["Heavy Leather"] = {
20649,
},
["Thick Leather"] = {
20650,
},
["Summon Phantim Illusion"] = {
20671,
},
["Summon Water Elementals"] = {
20681,
},
["Storm Bolt"] = {
20685,
},
["Starfall"] = {
439768,
457845,
457846,
1294721,
},
["Searing Arrow"] = {
29624,
},
["Summon Lost Amulet"] = {
20693,
},
["Summon Treant Allies"] = {
20702,
447586,
},
["Emote State Ready"] = {
20708,
},
["Inner Courage 20"] = {
20710,
},
["Spirit of Redemption"] = {
20711,
27792,
27795,
},
["Emote - SpellCastOmni"] = {
20715,
},
["Emote - SpellCastDirected"] = {
20718,
},
["Feline Grace"] = {
20719,
},
["Greater Dragon Slayer 25"] = {
20725,
20726,
},
["Beast Slaying 15"] = {
20731,
20877,
},
["Attack Power 15"] = {
20732,
446450,
},
["Summon Karang's Banner Aura"] = {
20746,
},
["Destroy Karang's Banner"] = {
20783,
20786,
},
["Charm Tolerance (DND)"] = {
20785,
},
["Summon Foulweald Totem Basket"] = {
20818,
},
["Demon Slaying 30"] = {
20858,
},
["Rockbiter Weapon Taunt"] = {
20859,
},
["Rockbiter Weapon Proc"] = {
20860,
20865,
20866,
20867,
20868,
20870,
20871,
},
["Muglash Waiting"] = {
20861,
},
["Muglash Despawn"] = {
20862,
},
["Muglash's Brazier Trap"] = {
20863,
},
["Stun 1% for 1 sec"] = {
20884,
},
["Vitality"] = {
29140,
},
["Greater Beast Slayer 25"] = {
20891,
20893,
},
["Undying Soul"] = {
20939,
},
["Giantstalker A"] = {
20987,
},
["Nature's Ally"] = {
20988,
21925,
21926,
21927,
21928,
21938,
},
["Quickness Passive"] = {
21009,
},
["Increased Off Hand Damage 10"] = {
21012,
},
["Attack Power Ranged 60"] = {
21013,
},
["Spark"] = {
1306610,
1307644,
},
["Melodious Rapture Visual (DND)"] = {
21051,
},
["Monty Bashes Rats (DND)"] = {
21052,
},
["Capture Soul"] = {
21053,
},
["Crush Armor"] = {
21055,
22426,
},
["Summon Theradrim Shardling"] = {
21057,
21809,
},
["Putrid Breath"] = {
21061,
21080,
},
["Conjure Milton (DND)"] = {
21078,
},
["Encouragement"] = {
21086,
},
["Immunity"] = {
21087,
},
["Improved Arcane Intellect"] = {
24489,
},
["Retributive Smite"] = {
21089,
},
["Champion"] = {
21090,
436440,
},
["Separation Anxiety"] = {
21094,
23487,
},
["Chill"] = {
1327990,
},
["Conjure Elegant Letter"] = {
21100,
},
["Ragnaros Submerge Fade"] = {
21107,
},
["Summon Sons of Flame"] = {
21108,
},
["Summon Son of Flame B"] = {
21110,
},
["Summon Son of Flame C"] = {
21111,
},
["Summon Son of Flame D"] = {
21112,
},
["Summon Son of Flame E"] = {
21113,
},
["Summon Son of Flame F"] = {
21114,
},
["Summon Son of Flame G"] = {
21115,
},
["Summon Son of Flame H"] = {
21116,
},
["Summon Son of Flame A"] = {
21117,
},
["Maraudon Portal Effect"] = {
21128,
},
["Aura of Battle"] = {
21129,
21174,
},
["Grip of Command"] = {
21130,
21172,
},
["Might of Ragnaros"] = {
21154,
},
["Battle Stance Passive"] = {
21156,
},
["Dark Channeling"] = {
21157,
1300424,
1307178,
},
["Lava Burst"] = {
409952,
},
["Polished Armor"] = {
21163,
},
["Snowball"] = {
21167,
},
["Aerie Gryphon Hover"] = {
21173,
},
["Spider Sausage"] = {
21175,
},
["Rogue Passive (DND)"] = {
21184,
},
["Spinal Reaper"] = {
21186,
461699,
},
["Stormpike Reputation +5"] = {
21187,
},
["Aerie Gryphon Speed Buff"] = {
21190,
},
["Tailoring Pattern - Mooncloth Boots"] = {
21207,
},
["Fire & Ice Channeling"] = {
21227,
},
["Arcane Missiles +1"] = {
21228,
},
["Frostbolt, Improved"] = {
21229,
},
["Fireball, Improved DoT"] = {
21230,
},
["Call of the Nether"] = {
21249,
},
["Conjure Altar of Summoning"] = {
21267,
},
["Conjure Altar of Summoning Effect DND"] = {
21268,
},
["Conjure Lokholar the Usurper DND"] = {
21287,
},
["Swell of Souls"] = {
21307,
},
["Summon Hive'Ashi Drones"] = {
21327,
},
["Reactive Mana"] = {
21334,
21959,
},
["Discordant Surge Visual"] = {
21336,
},
["Conjure Furis Felsteed DUMMY DND"] = {
21338,
},
["Improved Prayer of Healing"] = {
21339,
},
["Mistletoe Test"] = {
21342,
},
["Increased Stun Resist 01"] = {
21351,
},
["Decreased Parry 1"] = {
21352,
},
["Mount Speed Buff DND"] = {
21353,
},
["Snowball Resistant"] = {
21354,
},
["Conjure Guse's Beacon DND"] = {
21356,
},
["Create Aqual Quintessence"] = {
21357,
},
["Conjure Jeztor's Beacon DND"] = {
21368,
},
["Conjure Mulverick's Beacon DND"] = {
21372,
},
["Fire Channeling"] = {
21389,
21392,
},
["Syndicate Tracker (MURP) DND"] = {
21397,
},
["Create Stormpike Assault Order (DND)"] = {
21398,
},
["Alchemists' Stone"] = {
21399,
21400,
},
["Ryson's All Seeing Eye"] = {
21403,
21546,
21554,
},
["Attack Power Ranged 2"] = {
21426,
},
["Attack Power Ranged 5"] = {
21427,
},
["Attack Power Ranged 7"] = {
21428,
},
["Attack Power Ranged 10"] = {
21429,
},
["Attack Power Ranged 12"] = {
21430,
},
["Attack Power Ranged 14"] = {
21431,
},
["Attack Power Ranged 17"] = {
21432,
},
["Attack Power Ranged 19"] = {
21433,
},
["Attack Power Ranged 22"] = {
21434,
},
["Attack Power Ranged 24"] = {
21435,
},
["Attack Power Ranged 26"] = {
21436,
},
["Attack Power Ranged 29"] = {
21437,
},
["Attack Power Ranged 31"] = {
21438,
},
["Attack Power Ranged 34"] = {
21439,
},
["Attack Power Ranged 36"] = {
21440,
},
["Attack Power Ranged 38"] = {
21441,
},
["Attack Power Ranged 41"] = {
21442,
},
["Attack Power Ranged 43"] = {
21443,
},
["Attack Power Ranged 46"] = {
21444,
},
["Attack Power Ranged 48"] = {
21445,
},
["Attack Power Ranged 50"] = {
21446,
},
["Attack Power Ranged 53"] = {
21447,
},
["Attack Power Ranged 55"] = {
21448,
},
["Attack Power Ranged 58"] = {
21449,
},
["Attack Power Ranged 62"] = {
21450,
},
["Attack Power Ranged 65"] = {
21451,
},
["Attack Power Ranged 67"] = {
21452,
},
["Attack Power Ranged 70"] = {
21453,
},
["Attack Power Ranged 72"] = {
21454,
},
["Attack Power Ranged 74"] = {
21455,
},
["Attack Power Ranged 77"] = {
21456,
},
["Attack Power Ranged 79"] = {
21457,
},
["Attack Power Ranged 82"] = {
21458,
},
["Attack Power Ranged 84"] = {
21459,
},
["Attack Power Ranged 86"] = {
21460,
},
["Attack Power Ranged 89"] = {
21461,
},
["Attack Power Ranged 91"] = {
21462,
},
["Teleport to Player"] = {
21463,
21543,
},
["Conjure Ryson's Beacon (Horde) DND"] = {
21464,
},
["Conjure Ryson's Beacon (Alliance) DND"] = {
21465,
},
["Increased Block 5"] = {
21482,
21483,
21484,
21485,
},
["Increased Block 7"] = {
21490,
21491,
21492,
21493,
},
["Increased Block 8"] = {
21494,
21495,
21496,
21497,
21498,
},
["Increase Holy Dam 1"] = {
21499,
},
["Increase Holy Dam 3"] = {
21500,
},
["Increase Holy Dam 4"] = {
21501,
},
["Increase Holy Dam 6"] = {
21502,
},
["Increase Holy Dam 7"] = {
21503,
},
["Increase Holy Dam 9"] = {
21504,
},
["Increase Holy Dam 10"] = {
21505,
},
["Increase Holy Dam 11"] = {
21506,
},
["Increase Holy Dam 13"] = {
21507,
},
["Increase Holy Dam 14"] = {
21508,
},
["Increase Holy Dam 16"] = {
21509,
},
["Increase Holy Dam 17"] = {
21510,
},
["Increase Holy Dam 19"] = {
21511,
},
["Increase Holy Dam 20"] = {
21512,
},
["Increase Holy Dam 21"] = {
21513,
},
["Increase Holy Dam 23"] = {
21514,
},
["Increase Holy Dam 24"] = {
21515,
},
["Increase Holy Dam 26"] = {
21516,
},
["Increase Holy Dam 27"] = {
21517,
},
["Increase Holy Dam 29"] = {
21518,
},
["Increase Holy Dam 30"] = {
21519,
},
["Increase Holy Dam 31"] = {
21520,
},
["Increase Holy Dam 33"] = {
21521,
},
["Increase Holy Dam 34"] = {
21522,
},
["Increase Holy Dam 36"] = {
21523,
},
["Increase Holy Dam 37"] = {
21524,
},
["Increase Holy Dam 39"] = {
21525,
},
["Increase Holy Dam 40"] = {
21526,
},
["Increase Holy Dam 41"] = {
21527,
},
["Increase Holy Dam 43"] = {
21528,
},
["Increase Holy Dam 44"] = {
21529,
},
["Increase Holy Dam 46"] = {
21530,
},
["Increase Holy Dam 47"] = {
21531,
},
["Increase Holy Dam 49"] = {
21532,
},
["Increase Holy Dam 50"] = {
21533,
},
["Increase Holy Dam 51"] = {
21534,
},
["Increase Holy Dam 53"] = {
21535,
},
["Increase Holy Dam 54"] = {
21536,
},
["Block Value 02"] = {
21539,
},
["Improved Block Value"] = {
21540,
},
["Conjure Scrying Scope (Horde) DND"] = {
21541,
},
["Conjure Scrying Scope (Alliance) DND"] = {
21542,
},
["Conjure Ryson's All Seeing Eye DND"] = {
21545,
},
["Spore Cloud"] = {
1290052,
},
["Spore Trees"] = {
21548,
},
["Control Shredder"] = {
21556,
21566,
},
["Healer Champion"] = {
21561,
},
["Conjure Circle of Calling"] = {
21646,
},
["Frostwolf Reputation +5"] = {
21647,
},
["Call to Ivus"] = {
21648,
},
["Ivus Teleport Visual DND"] = {
21649,
},
["Vipore Cat Form DND"] = {
21653,
},
["Create Frostwolf Assault Order (DND)"] = {
21654,
},
["Summon Noxxion's Spawns"] = {
21707,
21708,
},
["Spore Tree"] = {
21709,
},
["Conjure Ichman's Beacon DND"] = {
21731,
},
["Conjure Slidore's Beacon DND"] = {
21732,
},
["Spore Tree Trigger"] = {
21733,
},
["Conjure Vipore's Beacon DND"] = {
21734,
21735,
},
["Winterax Wisdom"] = {
21736,
},
["Periodic Knock Away"] = {
21737,
},
["Demonic Ally"] = {
21740,
21741,
21921,
21922,
},
["Lawbringer"] = {
21747,
},
["Kill Trees"] = {
21767,
},
["Hate to Half"] = {
21789,
},
["Frostwolf Muzzle Effect DND"] = {
21795,
},
["Summon Shardlings"] = {
21808,
},
["Frostwolf Aura DND"] = {
21827,
},
["Frostwolf Aura Dummy Dispel"] = {
21828,
},
["Stormpike Reputation +2"] = {
21829,
},
["Frostwolf Despawn Spell"] = {
21830,
},
["Gizlock's Dummy"] = {
21834,
},
["Gizlock's Dummy Charm Effect"] = {
21835,
},
["Gizlock's Dummy Charm"] = {
21836,
},
["Gizlock's Dummy Effect"] = {
21837,
},
["Battlegear of Might"] = {
21838,
21840,
21841,
29478,
429863,
429864,
429865,
},
["Snowman"] = {
21847,
21980,
},
["Reactive Fade"] = {
21853,
},
["Threatening Strikes"] = {
21856,
},
["Ragnaros Submerge Effect"] = {
21859,
},
["Gizlock's Dummy Taunt Effect"] = {
21860,
},
["Gizlock's Dummy Taunt"] = {
21861,
},
["Alterac Ram Aura DND"] = {
21863,
},
["Alterac Ram Aura Dummy Dispel DND"] = {
21864,
22838,
},
["Alterac Ram Despawn Spell"] = {
21865,
},
["Alterac Ram Collar Effect DND"] = {
21867,
},
["Repulsive Gaze"] = {
21869,
},
["Increased Rejuvenation Duration"] = {
21871,
},
["Faster Regrowth Cast"] = {
21872,
},
["Cheaper Druid Shapeshifting"] = {
21873,
},
["Improved Vanish"] = {
21874,
},
["Evasion TEST"] = {
21878,
},
["Friendly Nukes"] = {
21879,
},
["Improved Rupture"] = {
21880,
},
["Judgement Smite"] = {
21882,
},
["Summon Healed Celebrian Vine"] = {
21883,
},
["Summon Lava Burst A"] = {
21886,
},
["Warrior's Wrath"] = {
21887,
21890,
21977,
},
["Earthfury Stat Totem"] = {
21891,
},
["Increased Totem Radius"] = {
21895,
},
["Zaetar's Release (DND)"] = {
21896,
},
["Warlock Terror"] = {
21897,
},
["Improved Chain Heal"] = {
21899,
30872,
},
["Summon Lava Burst B"] = {
21900,
},
["Summon Lava Burst C"] = {
21901,
},
["Summon Lava Burst D"] = {
21902,
},
["Summon Lava Burst E"] = {
21903,
},
["Summon Lava Burst F"] = {
21904,
},
["Summon Lava Burst G"] = {
21905,
},
["Summon Lava Burst H"] = {
21906,
},
["Summon Lava Burst I"] = {
21907,
},
["Lava Burst Randomizer"] = {
21908,
},
["Celebras Quit Escort"] = {
21914,
},
["Celebras Waiting"] = {
21916,
},
["Celebras Stone Trap"] = {
21917,
},
["Giantstalker"] = {
21929,
21932,
},
["Reindeer"] = {
21936,
25675,
25858,
25859,
434508,
},
["Giantstalker B"] = {
21937,
},
["Create Scepter of Celebras"] = {
21939,
},
["Hunter Giant Stalker"] = {
21942,
},
["The Feast of Winter Veil"] = {
21953,
},
["Manifestation Ends"] = {
21965,
},
["Dragonstalker B"] = {
21966,
},
["Dragonstalker A"] = {
21967,
},
["Improved Thorns Duration"] = {
21972,
},
["Prophecy Flash Heal Bonus"] = {
21973,
},
["Create The Pariah's Instructions"] = {
21979,
},
["Summon Dun Garok Soldiers"] = {
21988,
},
["Netherwind Focus"] = {
22007,
},
["Greater Heal Renew"] = {
22010,
},
["Remove Insignia"] = {
22027,
},
["Testing Totem Dummy"] = {
22050,
},
["rfo"] = {
22068,
},
["Conjure Frostwolf Rank 1 Insignia DND"] = {
22108,
},
["Conjure Frostwolf Rank 2 Insignia DND"] = {
22109,
},
["Conjure Frostwolf Rank 3 Insignia DND"] = {
22110,
},
["Conjure Frostwolf Rank 4 Insignia DND"] = {
22111,
},
["Conjure Frostwolf Rank 5 Insignia DND"] = {
22112,
},
["Conjure Frostwolf Rank 6 Insignia DND"] = {
22113,
},
["Conjure Stormpike Rank 1 Insignia DND"] = {
22114,
},
["Conjure Stormpike Rank 2 Insignia DND"] = {
22115,
},
["Conjure Stormpike Rank 3 Insignia DND"] = {
22116,
},
["Conjure Stormpike Rank 4 Insignia DND"] = {
22117,
},
["Conjure Stormpike Rank 5 Insignia DND"] = {
22118,
},
["Conjure Stormpike Rank 6 Insignia DND"] = {
22119,
},
["CHECKMEOUT"] = {
22147,
},
["Increased Crossbow"] = {
22188,
22811,
27744,
},
["Summon Flare Gun DND"] = {
22190,
1330841,
},
["Summon Drakefire Amulet DND"] = {
22207,
},
["Create Chapter 1 DND"] = {
22208,
},
["Create Chapter 2 DND"] = {
22209,
},
["Create Chapter 3 DND"] = {
22210,
},
["Create Chapter 4 DND"] = {
22211,
},
["Create Dartol's Rod"] = {
22227,
},
["Injured"] = {
22269,
1262779,
1266640,
},
["Greater Polymorph"] = {
22274,
},
["Elemental Shield"] = {
22276,
23646,
467910,
},
["Brood Power"] = {
22282,
},
["Brood Power: Red"] = {
22283,
},
["Brood Power: Blue"] = {
22285,
},
["Brood Power: Bronze"] = {
22286,
22291,
22311,
},
["Brood Power: Black"] = {
22287,
},
["Brood Power: Green"] = {
22288,
},
["Rugged Leather"] = {
22331,
},
["Phase Lasher (Fire)"] = {
22352,
},
["Phase Lasher (Nature)"] = {
22353,
},
["Phase Lasher (Arcane)"] = {
22354,
},
["Demon Portal"] = {
22372,
22391,
},
["Summon Enraged Felguard"] = {
22392,
},
["Enraged Felguard Spawn"] = {
22393,
},
["Chaotic Focus"] = {
22418,
},
["Riptide"] = {
405168,
405194,
405321,
405324,
409954,
},
["Massive Geyser"] = {
22421,
},
["Tag: Bubbles"] = {
22429,
22431,
},
["Refined Scale of Onyxia"] = {
22430,
},
["Commanding Shout"] = {
22440,
403435,
},
["Growing Flames"] = {
22441,
1275552,
},
["Healing Circle"] = {
23544,
456493,
},
["Summon RaidMageArcaneFR"] = {
22459,
},
["PvP Herald Alpha Transform (DND)"] = {
22483,
},
["Phase Lasher (Frost)"] = {
22520,
},
["Nef Trans"] = {
22538,
},
["Create Bloodpetal Zapper"] = {
22565,
},
["Ferocious Bite"] = {
22568,
22827,
22828,
22829,
27557,
1289142,
1328618,
},
["Bruising Blow"] = {
22572,
},
["Anti-Zerg Cantrip"] = {
22573,
},
["Empower Pet"] = {
22647,
},
["Drakonid Spawner"] = {
22652,
22653,
368831,
},
["Spawn Black Drakonid"] = {
22654,
},
["Spawn Red Drakonid"] = {
22655,
},
["Spawn Green Drakonid"] = {
22656,
},
["Spawn Bronze Drakonid"] = {
22657,
},
["Spawn Blue Drakonid"] = {
22658,
},
["Spawn Drakonid"] = {
22659,
},
["Dire Wolf Form"] = {
22660,
},
["Enervate"] = {
22661,
},
["Prismatic Drakonid Spawner"] = {
22679,
},
["Spawn Chromatic Drakonid"] = {
22680,
},
["Defense TEST"] = {
22685,
},
["Bellowing Roar"] = {
22686,
1214028,
},
["Test Charge"] = {
22690,
},
["Field Repair Bot 74A"] = {
22864,
},
["Root"] = {
22707,
407501,
},
["Increased Intellect"] = {
22730,
},
["Gordok Ogre Suit"] = {
22737,
22813,
22815,
},
["Intercept Cooldown Reduction"] = {
22738,
},
["Super Shrink Ray"] = {
22742,
},
["Critical Weapon +2"] = {
22755,
},
["Increased Root Resist 01"] = {
22767,
},
["Ranged Hit Bonus +3"] = {
22780,
},
["Thornling"] = {
22781,
},
["Irritating Spores"] = {
22786,
22787,
},
["King of the Gordok"] = {
22799,
},
["Dire Maul Trap - Summon"] = {
22803,
},
["Shaman Shock Crit Bonus"] = {
22804,
},
["r-h"] = {
22805,
22806,
},
["Draught of Greater Water Breathing"] = {
22808,
},
["Opening - No Text"] = {
22810,
},
[" Gordok Ogre Suit"] = {
22814,
22816,
},
["Summon Cadaverous Worm"] = {
22825,
},
["Booze Spit"] = {
22833,
},
["Elemental Slaying 36"] = {
22836,
},
["Conjure Tharnariun's Hope"] = {
22837,
},
["Arcanum of Rapidity"] = {
22841,
},
["Frenzied Regeneration"] = {
22842,
22845,
428708,
},
["Arcanum of Protection"] = {
22847,
},
["Force Reactive Disk Visual"] = {
22848,
},
["Block Value 23"] = {
22852,
},
["Pimgib's Collar"] = {
1302363,
},
["Mortal Cleave"] = {
22859,
},
["Call Reavers"] = {
22860,
},
["Attunement to the Core"] = {
22877,
},
["Cho'Rush Random"] = {
22879,
},
["Cho'Rush Random Effect (Priest)"] = {
22880,
},
["Cho'Rush Random Effect (Shaman)"] = {
22881,
},
["Cho'Rush Random Effect (Mage)"] = {
22882,
},
["Rallying Cry of the Dragonslayer"] = {
22888,
355363,
1304452,
},
["Undo Crowd Control"] = {
22890,
},
["Heated Blade DND"] = {
22904,
},
["Block Value 18"] = {
22912,
},
["Random Aggro"] = {
22913,
23878,
25657,
25680,
28388,
30215,
},
["Conjure Dull Flat Elven Blade DND"] = {
22925,
462673,
},
["Planted"] = {
22935,
},
["Player Lost Shackles DND"] = {
22941,
},
["Player Lost Apple DND"] = {
22942,
},
["Player Lost Eau d' Mixilpixil DND"] = {
22943,
},
["Player Lost Hinot's OilDND"] = {
22944,
},
["Summon Vessel of Rebirth DND"] = {
22958,
},
["Smelt Elementium"] = {
22967,
},
["Quest - Kodo Fade Out (DND)"] = {
22969,
},
["Kodo Despawn"] = {
22970,
},
["NefTest"] = {
22971,
},
["Warlock Doomguard Tap"] = {
22987,
},
["Illidan's Fury"] = {
22988,
},
["The Breaking Left Blade DND"] = {
22991,
},
["Battle Standard"] = {
22996,
22998,
23005,
23006,
23033,
23036,
23574,
23576,
},
["Plague"] = {
474571,
},
["Alarm-o-bot"] = {
23002,
23003,
},
["Tendrils of Air"] = {
23009,
23010,
466270,
466272,
},
["Arcane Channeling"] = {
23017,
},
["Use Dragon Orb"] = {
23018,
},
["Crystal Imprisonment"] = {
23020,
},
["Crystal Prison Conjure DND"] = {
23022,
},
["Blink Cooldown Reduction"] = {
23025,
},
["Cancel Bob Possession"] = {
23031,
},
["Nefarian's Troops Flee"] = {
23032,
},
["Psychic Scream Duration Increase"] = {
23044,
},
["Immolate Cast Time Reduction"] = {
23047,
},
["Gouge Cooldown Reduction"] = {
23048,
},
["Infernal Conjure Dummy DND"] = {
23053,
},
["Call Infernal Destroyer"] = {
23056,
},
["Summon Mob Spawn Circle (DND)"] = {
23057,
},
["Create Thorium Brotherhood Contract DND"] = {
23059,
460466,
},
["Battle Squawk"] = {
23060,
},
["Dense Dynamite"] = {
23070,
},
["Enter the Light DND"] = {
23107,
},
["Blessing of Nordrassil"] = {
23108,
},
["Vertex Color: Light Blue"] = {
23116,
},
["Conjure Scourge Footsoldier DND"] = {
23118,
},
["Conjure Peasant DND"] = {
23119,
23121,
},
["Jaina's Autograph"] = {
23122,
},
["Cairne's Hoofprint"] = {
23123,
},
["Human Orphan Whistle"] = {
23124,
},
["Orcish Orphan Whistle"] = {
23125,
},
["Heavy Leather Ball"] = {
1309073,
},
["Priest Event Despawner DND"] = {
23137,
},
["J'eevee summons object"] = {
23140,
},
["Dive"] = {
23145,
23146,
23147,
23148,
23149,
23150,
462374,
},
["Peasant Event Anti-Cheat DND"] = {
23156,
},
["Concussive Shot Cooldown Reduction"] = {
23158,
},
["Summon Dreadsteed Spirit (DND)"] = {
23159,
},
["Teach Summon Dreadsteed"] = {
23160,
},
["Harass"] = {
23162,
23163,
23164,
23165,
23166,
23167,
},
["Time Stop"] = {
25158,
},
["Block Value 10"] = {
23172,
},
["Brood Affliction"] = {
23173,
},
["Chromatic Mutation"] = {
23174,
23175,
23177,
},
["Summon Pirate Booty (DND)"] = {
23176,
},
["Block Value 24"] = {
23181,
},
["trans"] = {
23188,
},
["Forming Rhok'delar"] = {
23194,
},
["Forming Lok'delar"] = {
23193,
},
["Dragondog Breath Selection"] = {
23195,
},
["Quest Invisibility"] = {
23196,
417684,
425147,
426062,
462593,
468882,
1250418,
1250425,
1256293,
1263806,
1298956,
1308462,
},
["Copy of Visions of the Past"] = {
23197,
},
["Avoidance"] = {
23198,
415431,
427743,
440594,
457331,
},
["See Priest Invis"] = {
23199,
},
["Precious Transform to Felhound DND"] = {
23200,
},
["Hunter Epic Anti-Cheat DND"] = {
23201,
},
["Block Value 15"] = {
23203,
},
["Terrordale Haunting Spirit #2"] = {
23209,
},
["Summon Charger"] = {
23215,
},
["Feral Move Speed Increase"] = {
23218,
},
["Battle Standard Spawn"] = {
23235,
},
["Anathema"] = {
23237,
},
["Terrordale Haunting Spirit #3"] = {
23253,
},
["Demonic Frenzy"] = {
23257,
460906,
460907,
1250423,
},
["Demonic Frenzy Cleanse DND"] = {
23258,
},
["Entropic Sting"] = {
23260,
},
["Summon Darkreaver's Fallen Charger"] = {
23261,
},
["Demoralize"] = {
23262,
},
["Increase Healing 106"] = {
23264,
26225,
},
["Increase Shadow Dam 69"] = {
23265,
},
["Soul Flame"] = {
23272,
},
["Crippling Clip"] = {
23279,
459499,
},
["Hammer of Justice Cooldown Reduction"] = {
23302,
},
["Manna-Enriched Horse Feed"] = {
23304,
},
["Time Lapse"] = {
23311,
1233543,
1233545,
},
["Dragondog Breath Selection (L1)"] = {
23317,
},
["Dragondog Breath Selection (L2)"] = {
23318,
},
["Dragondog Breath Selection (L3)"] = {
23319,
},
["Dragondog Breath Selection (L4)"] = {
23320,
},
["Dragondog Breath Selection (L5)"] = {
23321,
},
["Dragondog Breath Selection (R1)"] = {
23322,
},
["Dragondog Breath Selection (R2)"] = {
23323,
},
["Dragondog Breath Selection (R3)"] = {
23324,
},
["Dragondog Breath Selection (R4)"] = {
23325,
},
["Dragondog Breath Selection (R5)"] = {
23326,
},
["Trigger Trap"] = {
23327,
23328,
},
["Heal Max Health"] = {
23329,
465191,
},
["No Stealth Detection"] = {
23330,
},
["trans2"] = {
23332,
},
["Warsong Flag"] = {
23333,
},
["Horde Flag Drop"] = {
23334,
},
["Silverwing Flag"] = {
23335,
},
["Alliance Flag Drop"] = {
23336,
},
["Nefarian Tunnel Selection"] = {
23343,
},
["Nefarian Tunnel Selection (L1)"] = {
23344,
},
["Nefarian Tunnel Selection (L2)"] = {
23345,
},
["Nefarian Tunnel Selection (L3)"] = {
23346,
},
["Nefarian Tunnel Selection (L4)"] = {
23347,
},
["Nefarian Tunnel Selection (L5)"] = {
23348,
},
["Nefarian Tunnel Selection (R1)"] = {
23349,
},
["Nefarian Tunnel Selection (R2)"] = {
23350,
},
["Nefarian Tunnel Selection (R3)"] = {
23351,
},
["Nefarian Tunnel Selection (R4)"] = {
23352,
},
["Nefarian Tunnel Selection (R5)"] = {
23353,
},
["Feed Pet (Quest Test)"] = {
23354,
},
["Feed Pet Effect (Quest Test)"] = {
23355,
},
["Training Lesson"] = {
23357,
1317692,
1317695,
},
["Trigger Trap2"] = {
23360,
},
["Raise Undead Drakonid"] = {
23361,
},
["Raise Drakonids"] = {
23362,
},
["Summon Drakonid Corpse Trigger"] = {
23363,
},
["Tail Lash"] = {
23364,
1287872,
25654,
},
["Alliance Flag Click"] = {
23383,
},
["Horde Flag Click"] = {
23384,
},
["Alliance Flag Returns (Event)"] = {
23385,
},
["Horde Flag Returns (Event)"] = {
23386,
},
["Alliance Flag Capture Test"] = {
23387,
},
["Horde Flag Capture Test"] = {
23388,
},
["Alliance Flag Capture"] = {
23389,
},
["Horde Flag Capture"] = {
23390,
},
["Berserk"] = {
1287747,
26068,
26615,
26662,
27680,
28498,
365122,
368388,
417141,
424759,
442211,
1215885,
1231375,
1237939,
1289125,
1331089,
},
["Alliance Reset Teleport"] = {
23405,
},
["Horde Reset Teleport"] = {
23406,
},
["Reset Teleport"] = {
23407,
},
["Drop Pillow DND"] = {
23408,
},
["Paralyze"] = {
25725,
},
["Pillow Fight"] = {
23416,
},
["Smother"] = {
23417,
},
["Increased Critical Spell Shadow"] = {
23440,
23443,
},
["Gadgetzan Transporter"] = {
23441,
},
["Transporter Malfunction"] = {
23447,
},
["Gadgetzan Transporter Failure"] = {
23446,
},
["Transporter Arrival"] = {
23448,
23450,
},
["Teleport to Blackwing Lair DND"] = {
23460,
},
["Create Soul Shard"] = {
24827,
},
["Tower Capture"] = {
23466,
31885,
},
["Tower Buff"] = {
23467,
},
["Remove Bones"] = {
23479,
},
["Increase Fire Dam"] = {
23480,
23481,
23482,
23483,
},
["Dispel Drakonids"] = {
23484,
},
["Dimensional Ripper - Everlook"] = {
23486,
},
["Spirit Hammer"] = {
23488,
},
["Ultrasafe Transporter - Gadgetzan"] = {
23489,
},
[" Dimension Ripper - Everlook"] = {
23490,
},
[" Ultrasafe Transporter: Gadgetzan"] = {
23491,
},
["Fool's Plight"] = {
23504,
},
["Essence of the Red"] = {
23513,
},
["Block Value 14"] = {
23515,
},
["Block Value 27"] = {
23516,
},
["Alliance Warsong CTF Flag"] = {
23523,
24639,
},
["Alliance Warsong CTF Win"] = {
23524,
},
["Horde Warsong CTF Flag"] = {
23525,
24638,
},
["Horde Warsong CTF Win"] = {
23526,
},
["Alliance Alterac Valley"] = {
23527,
23534,
23535,
23536,
24643,
24644,
24651,
},
["Horde Alterac Valley"] = {
23528,
23529,
23532,
23533,
24642,
24645,
24652,
},
["Increased Area"] = {
23549,
},
["Increased Prayer of Healing Criticals"] = {
23550,
},
["Shadow Cost Reduction"] = {
23553,
},
["Improved Drain Life"] = {
23554,
},
["Decreased Destruction Threat"] = {
23555,
},
["Decreased Tranquility and Hurricane Cooldown"] = {
23556,
},
["Improved Thorns Damage"] = {
23557,
},
["Improved Feint"] = {
23558,
},
["Improved Aspect of the Hawk"] = {
23559,
},
["Enhanced Sunder Armor"] = {
23561,
},
["Block Value 30"] = {
23562,
28113,
},
["Enhanced Battle Shout"] = {
23563,
},
["Improved Judgement of Light"] = {
23564,
},
["Increased Aura Radii"] = {
23565,
428491,
},
["Improved Volley and Multishot"] = {
23566,
},
["Increased Critical Spell Nature"] = {
23570,
},
["Mana Surge"] = {
23571,
23572,
456224,
457479,
457480,
1303603,
},
["Chain Healing Wave"] = {
23573,
},
["Bloodfang"] = {
23580,
23581,
},
["Clean Escape"] = {
23582,
23583,
},
["Creeping Doom"] = {
23589,
},
["Increase Healing 92"] = {
23593,
},
["Increase Shadow Dam 64"] = {
23594,
},
["Luffa"] = {
1317604,
},
["Master of Defense"] = {
23602,
1310316,
},
[" Wild Leather Boots"] = {
23621,
},
[" Wild Leather Cloak"] = {
23622,
},
[" Wild Leather Helmet"] = {
23623,
},
[" Wild Leather Leggings"] = {
23625,
},
[" Wild Leather Shoulders"] = {
23626,
},
[" Wild Leather Vest"] = {
23627,
},
["Alliance Flag Captured"] = {
23648,
},
["Horde Flag Captured"] = {
23649,
},
["Complete Alterac Valley quest"] = {
23658,
},
["Complete Warsong Gulch Quest"] = {
23659,
23660,
},
["Create Silverwing Talisman of Merit"] = {
23661,
},
["Wisdom of the Timbermaw"] = {
1294070,
},
["Test Eng Haste"] = {
23674,
},
["Minigun"] = {
23675,
23676,
},
["Beasts Deck"] = {
1216294,
},
["Warlord Deck"] = {
1216296,
},
["Elementals Deck"] = {
1216287,
},
["Portals Deck"] = {
1216291,
},
["Clear Essence of the Red"] = {
23681,
},
["Twisting Nether"] = {
23700,
1213412,
1213414,
},
["Aura of the Blue Dragon"] = {
23684,
1213422,
},
["Sam's Test Spell"] = {
23685,
},
["Alterac Spring Water"] = {
23697,
},
["Unstoppable Force"] = {
23699,
},
["Create Warsong Mark of Honor"] = {
23702,
},
["Gift of Life"] = {
23782,
23783,
467498,
467502,
},
["Increased Spell Hit Chance 1"] = {
23727,
},
["Increased Spell Hit Chance 2"] = {
23729,
},
["Block Value 19"] = {
23731,
},
["Speak Draconic"] = {
23758,
},
["Despawn Silverwing Flag"] = {
23763,
},
["Despawn Horde Flag"] = {
23764,
},
["Darkmoon Faire Fortune"] = {
23765,
},
["Sayge's Carnie Buff"] = {
23770,
},
["Stun Forever"] = {
23775,
},
["Clear Possess"] = {
23776,
},
["Zero Mana/Full Health DND"] = {
23777,
},
["Resurgence DND"] = {
23779,
},
["Agility +15"] = {
23794,
},
["Attract Jubjub"] = {
23845,
},
["Test Strike W50"] = {
23848,
},
["Test Strike W35"] = {
23850,
},
["Jubling Cooldown"] = {
23852,
},
["Bloodthirst"] = {
23881,
23892,
23893,
23894,
437765,
438358,
},
["Alliance Flag Taken From Base (Event)"] = {
23896,
},
["Horde Flag Taken From Base  (Event)"] = {
23897,
},
["Shield Reflection"] = {
23921,
},
["Seal of the Dawn"] = {
1223731,
1223739,
1223741,
1223793,
1223794,
1225988,
1230224,
},
["A-Mid Trigger"] = {
23932,
},
["A-Mid Horde"] = {
23933,
},
["A-Mid Alliance"] = {
23934,
},
["H-Mid Trigger"] = {
23935,
},
["Mid Trigger"] = {
23936,
},
["ALT -N Trigger"] = {
23937,
},
["ALT -S Trigger"] = {
23938,
},
["ALT -N Alliance"] = {
23939,
},
["ALT -N Horde"] = {
23940,
},
["ALT -S Alliance"] = {
23941,
},
["ALT -S Horde"] = {
23942,
},
["H-Mid Alliance"] = {
23943,
},
["H-Mid Horde"] = {
23944,
},
["Mid Alliance"] = {
23945,
},
["Mid Horde"] = {
23946,
},
["Exzhal Calls Circle of Binding DND"] = {
23949,
},
["Exzhal Searches for Wild Gods DND"] = {
23950,
},
["Test Stab R50"] = {
23959,
},
["Test Strike R50"] = {
23960,
},
["Frostwolf Reputation +1"] = {
23961,
},
["Stormpike Reputation +1"] = {
23962,
},
["Frostwolf Reputation +2"] = {
23963,
},
["Dragonbane"] = {
23967,
},
["Throw Liquid Fire"] = {
23968,
23969,
},
["Summon Frenzied Bloodseeker Bats"] = {
23974,
},
["Create iCoke Prize Voucher"] = {
23975,
28532,
},
["Readiness"] = {
23989,
},
["Create Zul'Gurub Talisman WAR R1 DND"] = {
23998,
},
["Create Zul'Gurub Talisman WAR R2 DND"] = {
23999,
},
["Create Zul'Gurub Talisman WAR R3 DND"] = {
24000,
},
["Create Zul'Gurub Talisman WAR R4 DND"] = {
24001,
469684,
},
["Zul'Gurub Talisman PAL R1 DND"] = {
24007,
},
["Zul'Gurub Talisman PAL R2 DND"] = {
24008,
},
["Zul'Gurub Talisman PAL R3 DND"] = {
24009,
},
["Zul'Gurub Talisman PAL R4 DND"] = {
24010,
469688,
},
["Create Zul'Gurub Talisman PRT R1 DND"] = {
24012,
},
["Create Zul'Gurub Talisman PRT R2 DND"] = {
24013,
},
["Create Zul'Gurub Talisman PRT R3 DND"] = {
24014,
},
["Create Zul'Gurub Talisman PRT R4 DND"] = {
24015,
469718,
},
["Create Arathi Resource Crate"] = {
24017,
},
["Axe Flurry"] = {
24018,
24019,
24020,
24071,
},
["Create Zul'Gurub Talisman MAG R1 DND"] = {
24038,
},
["Create Zul'Gurub Talisman MAG R2 DND"] = {
24039,
},
["Create Zul'Gurub Talisman MAG R3 DND"] = {
24040,
},
["Create Zul'Gurub Talisman MAG R4 DND"] = {
24041,
469746,
},
["Test Maul"] = {
24042,
},
["Test Fury"] = {
24043,
},
["Create Zul'Gurub Talisman WLK R1 DND"] = {
24044,
},
["Create Zul'Gurub Talisman WLK R2 DND"] = {
24045,
},
["Create Zul'Gurub Talisman WLK R3 DND"] = {
24046,
},
["Create Zul'Gurub Talisman WLK R4 DND"] = {
24047,
469733,
},
["Whirling Trip"] = {
24048,
},
["Create Zul'Gurub Talisman DRU R1 DND"] = {
24055,
},
["Create Zul'Gurub Talisman DRU R2 DND"] = {
24056,
},
["Confused"] = {
24057,
},
["Release Toads"] = {
24058,
},
["Create Zul'Gurub Talisman DRU R3 DND"] = {
24059,
},
["Create Zul'Gurub Talisman DRU R4 DND"] = {
24060,
469680,
},
["Complete Arathi Basin quest, 4 bases"] = {
24061,
},
["Toad Explode"] = {
24062,
24065,
24066,
},
["Complete Arathi Basin quest, 5 bases"] = {
24064,
},
["Create Zul'Gurub Talisman SHM R1 DND"] = {
24067,
},
["Create Zul'Gurub Talisman SHM R2 DND"] = {
24068,
},
["Create Zul'Gurub Talisman SHM R3 DND"] = {
24069,
},
["Create Zul'Gurub Talisman SHM R4 DND"] = {
24070,
469676,
},
["Create Zul'Gurub Talisman ROG R1 DND"] = {
24072,
},
["Create Zul'Gurub Talisman ROG R2 DND"] = {
24073,
},
["Create Zul'Gurub Talisman ROG R3 DND"] = {
24074,
},
["Create Zul'Gurub Talisman ROG R4 DND"] = {
24075,
469754,
},
["Create Zul'Gurub Talisman HUN R1 DND"] = {
24076,
},
["Create Zul'Gurub Talisman HUN R2 DND"] = {
24077,
},
["Create Zul'Gurub Talisman HUN R3 DND"] = {
24078,
},
["Create Zul'Gurub Talisman HUN R4 DND"] = {
24079,
469772,
},
["Summon Spawn of Mar'li"] = {
24081,
468017,
},
["Hatch Spider Egg"] = {
24082,
},
["Transform Visual"] = {
24085,
},
["Growth"] = {
24086,
24087,
468478,
468479,
},
["Full Grown"] = {
24088,
24089,
468481,
},
["Copy of Bind"] = {
24098,
},
["Grom's Troll Tribute"] = {
24101,
},
["Grom's Tauren Tribute"] = {
24102,
},
["Grom's Forsaken Tribute"] = {
24103,
},
["Grom's Orc Tribute"] = {
24104,
},
["Uther's Human Tribute"] = {
24105,
},
["Uther's Gnome Tribute"] = {
24106,
},
["Uther's Dwarf Tribute"] = {
24107,
},
["Uther's Night Elf Tribute"] = {
24108,
},
["Enveloping Webs"] = {
24110,
},
["Presence of Might"] = {
24148,
468372,
},
["Stinger Charge Primer"] = {
24150,
26080,
},
["Syncretist's Sigil"] = {
24151,
468329,
},
["Death's Embrace"] = {
24153,
468345,
},
["Falcon's Call"] = {
24154,
468324,
},
["Vodouisant's Vigilant Embrace"] = {
24155,
},
["Presence of Sight"] = {
24156,
468379,
},
["Hoodoo Hex"] = {
24157,
468363,
},
["Prophetic Aura"] = {
24158,
468341,
},
["Animist's Caress"] = {
24159,
468312,
},
["Resurrection Impact Visual"] = {
24171,
},
["Thekal Trigger"] = {
24172,
},
["Create Seal of the Dawn"] = {
24179,
},
["Quest - Polymorph Impact"] = {
24180,
},
["Horde Arathi Basin"] = {
24181,
},
["Alliance Arathi Basin"] = {
24182,
},
["Summon Zulian Guardians"] = {
24183,
},
["Create Zul's Aura"] = {
24186,
},
["Force Punch"] = {
24189,
},
["Speed Slash"] = {
24192,
},
["Increase Spell Dam Undead 48"] = {
24197,
},
["Knockback 35"] = {
24199,
},
["Create Rune of the Dawn"] = {
24201,
},
["Create Heart of Hakkar Rift"] = {
24202,
},
["Heart of Hakkar Banning"] = {
24203,
},
["Heart of Hakkar Implode"] = {
24204,
},
["Half Heal"] = {
24205,
},
["Half Heal Effect"] = {
24206,
},
["Hellfire Cast Visual"] = {
24207,
},
["Mark of Arlokk"] = {
24210,
24211,
},
["Heart of Hakkar - Molthor chucks the heart"] = {
24214,
},
["Create Heart of Hakkar Explosion"] = {
24215,
},
["Quest - Heart of Hakkar, Ritual Cast Visual"] = {
24217,
},
["Test Power Bonus (Cat)"] = {
24218,
},
["Test Critical Bonus"] = {
24219,
},
["Quest - Teleport Spawn-out"] = {
24221,
},
["Vanish Visual"] = {
24222,
},
["Exhaustion"] = {
24225,
},
["Graveyard Teleport"] = {
24237,
},
["Test Rip"] = {
24238,
},
["Spawn - Red Lightning"] = {
24240,
},
["Decapitate"] = {
24241,
467820,
},
["Summon Zulian Prowler"] = {
24246,
},
["Summon Zulian Prowlers"] = {
24247,
},
["Copy of Ferocious Bite"] = {
24248,
},
["Summon Zulian Stalkers"] = {
24249,
},
["Summon Zulian Stalker"] = {
24250,
},
["Graveyard Teleport Test"] = {
24253,
},
["Primal Blessing"] = {
24255,
467742,
},
["Primal Blessing Trigger DND"] = {
24256,
},
["Quest - Troll Hero Summon Visual"] = {
24258,
},
["UNUSED Quest - Create Empowered Mojo Bundle"] = {
24263,
},
["Gurubashi Mojo Madness"] = {
24266,
24267,
},
["Dragon Slaying 48"] = {
24291,
},
["Dragon Slaying 117"] = {
24292,
},
["Improved Tracking"] = {
24293,
},
["Monster Slaying"] = {
24294,
24295,
},
["Fishing Skill +35"] = {
24301,
},
["Quest - Create Mudskunk Lure"] = {
24304,
},
["Shade of Jin'do Passive"] = {
24307,
},
["Powerful Healing Ward"] = {
24309,
24310,
24311,
},
["Level Up"] = {
24312,
341545,
},
["Shade Visual"] = {
24313,
},
["Threatening Gaze"] = {
24314,
},
["Guillotine"] = {
24316,
},
["Blood Siphon"] = {
24322,
1299943,
},
["Gahz'ranka Slam"] = {
24326,
},
["Corrupted Blood"] = {
324270,
324271,
460768,
460769,
469091,
},
["Meteor"] = {
460883,
460884,
462581,
462582,
462583,
462778,
462779,
462780,
463661,
1231710,
},
["Revive"] = {
1237948,
1237949,
1237950,
1237951,
},
["Despawn Chained Spirits"] = {
24342,
},
["Call Chained Spirit"] = {
24343,
},
["Bloodlord's Aura"] = {
24344,
24345,
29035,
},
["Copy of Master Angler"] = {
24346,
},
["Cheetah Sprint"] = {
24348,
},
["Summon Bloodlord's Raptor"] = {
24349,
},
["Safe Fall 10"] = {
24350,
},
["Devilsaur Glare"] = {
1300493,
1300496,
},
["Opening Azure Bag"] = {
24376,
},
["Brain Damage"] = {
24388,
},
["Test Strike"] = {
24393,
},
["Test Pet Passive"] = {
24401,
},
["Deafened"] = {
24402,
},
["Superior Aspects"] = {
24416,
},
["Sheen of Zanza"] = {
30003,
},
["Demoralizing Screech"] = {
24423,
24424,
24577,
24578,
24579,
24580,
24581,
24582,
},
["Spirit of Zandalar"] = {
24425,
355365,
},
["Increased Critical Holy Spells"] = {
24426,
},
["Diamond Flask"] = {
1318070,
},
["Improved Whirlwind"] = {
24431,
1310315,
},
["Improved Revive Pet"] = {
24443,
1293639,
},
["Improved Holy Light"] = {
24457,
},
["Improved Blessings"] = {
24460,
},
["Improved Frost Shock"] = {
24461,
},
["Improved Lightning Bolt"] = {
24462,
},
["Improved Blind"] = {
24469,
},
["Improved Eviscerate and Rupture"] = {
24471,
},
["Destroy Wards"] = {
24474,
},
["Improved Faerie Fire"] = {
24479,
},
["Improved Smite and Holy Fire"] = {
24482,
},
["Improved Mind Control"] = {
24483,
},
["Improved Death Coil"] = {
24487,
},
["Shadow Resistance"] = {
24488,
24490,
24505,
24506,
24507,
24514,
24515,
24516,
1296601,
},
["Arcane Resistance"] = {
24493,
24495,
24497,
24500,
24501,
24508,
24509,
24510,
1296596,
},
["Burst of Energy"] = {
460886,
},
["Natural Armor"] = {
24545,
24547,
24549,
24550,
24551,
24552,
24553,
24554,
24555,
24556,
24557,
24558,
24559,
24560,
24561,
24562,
24629,
24630,
24631,
24632,
},
["Brittle Armor"] = {
24575,
24590,
29284,
},
["Improved Skinning"] = {
24591,
1286238,
},
["Pagle's Point Cast - Create Splash and Quake"] = {
24593,
},
["Mesmerize"] = {
24594,
},
["Summon Razzashi Skitterer"] = {
24598,
},
["Web Spin"] = {
24600,
},
["Communique - summon another target"] = {
24601,
},
["Create Heart of Hakkar Summon Circle"] = {
24602,
},
["Portal of Madness"] = {
24620,
24621,
},
["Sober Up"] = {
24635,
},
["Create Warsong Gulch Consolation Ribbon"] = {
24637,
},
["Thousand Blades"] = {
24649,
24767,
364098,
},
["Darnassus Reputation"] = {
24650,
},
["TEST 100 STR DND"] = {
24653,
},
["Blue Dragonscale Leggings"] = {
24654,
},
["Green Dragonscale Gauntlets"] = {
24655,
},
["Unstable Power"] = {
24659,
29275,
},
["Restless Strength"] = {
24662,
29288,
},
["BM OFF"] = {
24675,
},
["BM ON"] = {
24676,
},
["GY Mid Trigger"] = {
24677,
},
["GY Mid Alliance"] = {
24678,
},
["GY Mid Horde"] = {
24679,
},
["Summon Nightmare Illusions"] = {
24681,
24728,
24729,
},
["Aspect of Mar'li"] = {
467999,
},
["Aspect of Jeklik"] = {
24687,
467995,
},
["Aspect of Venoxis"] = {
467997,
},
["Aspect of Thekal"] = {
24689,
468000,
},
["Aspect of Arlokk"] = {
24690,
468001,
468488,
468491,
468492,
},
["Hakkar Power"] = {
24692,
},
["Hakkar Power Down"] = {
24693,
},
["Summon Murky"] = {
24939,
},
["Hallow's End Aura"] = {
24702,
},
["Invocation of the Wickerman"] = {
24705,
},
["Ninja Costume"] = {
466552,
466583,
466662,
466746,
466749,
467347,
1235116,
1235119,
1235122,
1238097,
},
["Trick"] = {
24714,
24750,
},
["Treat"] = {
24715,
},
["Happy Pet"] = {
24716,
24722,
},
["Buru Transform"] = {
24721,
},
["Debilitate"] = {
1232192,
},
["Lost Badge Agent of Nozdormu DND"] = {
24727,
},
["Cannon Prep"] = {
24730,
24743,
24754,
24831,
24832,
},
["Summon Templar Random"] = {
24734,
},
["Magic Wings"] = {
24742,
},
["Summon Templar"] = {
24744,
24756,
24758,
24760,
},
["Summon Templar, Trigger"] = {
24745,
},
["Twilight Cultist Disguise"] = {
24746,
},
["Summon Templar Fire, Trigger"] = {
24747,
},
["Trick or Treat"] = {
24751,
},
["Summon Templar Air, Trigger"] = {
24757,
},
["Summon Templar Earth, Trigger"] = {
24759,
},
["Summon Templar Water, Trigger"] = {
24761,
},
["Summon Duke,Trigger"] = {
24762,
},
["Summon Duke Random"] = {
24763,
},
["Summon Duke"] = {
24765,
24768,
24770,
24772,
},
["Summon Duke Fire, Trigger"] = {
24766,
},
["Summon Duke Air, Trigger"] = {
24769,
},
["Summon Duke Earth, Trigger"] = {
24771,
},
["Summon Duke Water, Trigger"] = {
24773,
},
["Dream Fog"] = {
24777,
24780,
24956,
},
["Copy of Summon Duke"] = {
24783,
},
["Summon Royal Random"] = {
24784,
},
["Summon Royal, Trigger"] = {
24785,
},
["Summon Royal"] = {
24786,
24788,
24789,
24790,
},
["Summon Royal Fire, Trigger"] = {
24787,
},
["Summon Royal Air, Trigger"] = {
24791,
},
["Summon Royal Earth, Trigger"] = {
24792,
},
["Summon Royal Water, Trigger"] = {
24793,
},
["Smoked Desert Dumplings"] = {
24801,
},
[" Smoked Desert Dumplings"] = {
24802,
},
["Create Hive'Zora Rubbing DND"] = {
24805,
},
["Create Hive'Ashi Rubbing DND"] = {
24806,
},
["Create Hive'Regal Rubbing DND"] = {
24807,
},
["Spirit Shade Visual"] = {
24809,
1215375,
},
["Summon Shade of Taerar"] = {
24841,
24842,
24843,
1214008,
1214010,
1214011,
},
["Increased Nature Criticals"] = {
24852,
},
["Moonkin Form"] = {
24858,
},
["Create BlizzCon Prize"] = {
24863,
},
["Create Hunter Epic Staff DND"] = {
24872,
462630,
},
["Create Hunter Epic Bow DND"] = {
24873,
462627,
},
["Undercity Mint"] = {
24875,
},
["Despawn Shades of Taerar"] = {
24886,
},
["Heart of the Wild Bear Effect"] = {
24899,
},
["Heart of the Wild Cat Effect"] = {
24900,
},
["Summon Putrid Mushroom"] = {
24904,
1213166,
},
["Emeriss Aura"] = {
24906,
1213165,
},
["Flag Guard"] = {
24920,
},
["Honor Points +398"] = {
24923,
24965,
},
["Hallow's End Candy"] = {
24924,
24925,
24926,
24927,
},
["100 Health"] = {
24931,
},
["Cannon"] = {
24933,
27766,
},
["Summon RC Tank"] = {
24934,
24935,
},
["RC Tank Control"] = {
24936,
},
["Using Control Console"] = {
24937,
},
["Close Control Console"] = {
24938,
},
["Defensive State 2"] = {
24948,
},
["Defensive State 2 (DND)"] = {
24949,
},
["Create Warsong Mark of Honor (Loser)"] = {
24950,
},
["Create Warsong Mark of Honor (WInner)"] = {
24951,
},
["Arathi Basin Mark of Honor (Loser)"] = {
24952,
},
["Arathi Basin Mark of Honor (Winner)"] = {
24953,
},
["Alterac Valley Mark of Honor (Loser)"] = {
24954,
},
["Alterac Valley Mark of Honor (Winner)"] = {
24955,
},
["Despawn Putrid Mushrooms"] = {
24958,
},
["500 Health"] = {
24959,
461571,
},
["Honor Points +50"] = {
24960,
},
["Honor Points +82"] = {
24961,
},
["Honor Points +138"] = {
24962,
},
["Honor Points +228"] = {
24963,
},
["Honor Points +378"] = {
24964,
},
["Honor Points +2388"] = {
24966,
},
["Gong"] = {
24967,
},
["Tranquil Spirit"] = {
24968,
},
["Remove Trick or Treat"] = {
24982,
},
["Baby Murloc Passive"] = {
24983,
},
["Summon Baby Murloc (Blue)"] = {
24985,
},
["Summon Baby Murloc (Green)"] = {
24986,
},
["Summon Baby Murloc (Orange)"] = {
24987,
},
["Summon Baby Murloc (White)"] = {
24988,
},
["Summon Baby Murloc (Pink)"] = {
24989,
},
["Summon Baby Murloc (Purple)"] = {
24990,
},
["Demonic Transformation"] = {
24992,
1229249,
},
["Attack Power - Feral (+154)"] = {
24994,
},
["Malfurion's Shade"] = {
24999,
},
["Summon RC Blimp"] = {
25005,
25006,
},
["Wickerman Guardian Ember"] = {
25007,
},
["Drop Mine"] = {
25024,
},
["Shoot Rocket"] = {
25030,
},
["Shoot Missile"] = {
25031,
},
["Elemental Spawn-in"] = {
25035,
},
["Block Value 12"] = {
25036,
},
["Green Ghost Visual"] = {
25039,
},
["Dmg Shield"] = {
25059,
},
["Increase Threat"] = {
25063,
},
["Decrease Threat"] = {
25070,
},
["Cobra Reflexes"] = {
25077,
},
["Transform Hero"] = {
25098,
},
["Untransform Hero"] = {
25100,
},
["Green Dragon Transform DND"] = {
25105,
},
["Red Dragon Transform DND"] = {
25106,
},
["Blue Dragon Transform DND"] = {
25107,
},
["Bronze Dragon Transform DND"] = {
25108,
467364,
},
["Teleport to Molten Core DND"] = {
25139,
},
["Merithra's Wake"] = {
25145,
},
["Sleep Visual DND"] = {
25148,
},
["Arygos's Vengeance"] = {
25149,
},
["Molten Rain"] = {
25150,
},
["Summon Vekniss Drone"] = {
25151,
},
["Agro Drones"] = {
25152,
},
["Agro Drones Effect"] = {
25153,
},
["Quest - Self Drain Mana"] = {
25157,
},
["Call Prismatic Barrier"] = {
25159,
},
["Call Glyphs of Warding"] = {
25166,
},
["Call Ancients"] = {
25167,
},
["Frost Tomb"] = {
25168,
369530,
369531,
},
["Fiery Justice"] = {
25169,
461555,
},
["Time Stop Visual DND"] = {
25171,
},
["Merithra's Wake Visual DND"] = {
25172,
},
["Triple Attack"] = {
25175,
},
["Strength of Ossirian"] = {
25176,
},
["Staghelm Shatters Hammer DND"] = {
25182,
},
["Super Crystal"] = {
25186,
},
["Summon Ossirian Crystal"] = {
25192,
},
["Despawn Ossirian Crystal"] = {
25193,
},
["Despawn Adds"] = {
25194,
},
["Shoot Silithus Rifleman Long Range"] = {
25200,
},
["Anachronos Quest Credit DND"] = {
25201,
},
["Consume"] = {
25378,
25769,
25775,
26193,
436474,
},
["Attack Order"] = {
25471,
25473,
},
["Firework Effect, Lunar Festival Minion"] = {
25495,
},
["ClearAll"] = {
25565,
28471,
},
["Thundercrash"] = {
474444,
},
["Idol of Neptulon DND"] = {
25600,
},
["Hate to Second"] = {
25604,
},
["Mortal Wound"] = {
25646,
28467,
1229005,
},
["Sand Trap"] = {
25648,
26524,
},
["Copy of Tail Sweep"] = {
25653,
},
["Recipe: DIRGE TEST LEARN"] = {
25666,
},
["Lesser Draconic"] = {
25674,
},
["Siren's Song"] = {
25678,
},
["Energize"] = {
25685,
1290506,
435982,
1290507,
1290508,
1290509,
},
["Super Snowball"] = {
25686,
25687,
},
["Brain Food"] = {
25690,
25691,
25701,
25703,
25887,
25889,
},
["Old Enriched Manna Biscuit"] = {
25697,
},
["Summon Hive'Zara Swarmer"] = {
25708,
},
["Hive'Zara Swarmer Teleport"] = {
25709,
25825,
25826,
25827,
25828,
},
["Hive'Zara Swarmer Start Loop"] = {
25711,
},
["Force Self - Bow"] = {
25716,
},
["Spell Penetration"] = {
25717,
25718,
25766,
},
["Feed"] = {
25721,
},
["Hive'Zara Larva Aggro Effect"] = {
25724,
},
["Hive'Zara Larva Fear Effect"] = {
25726,
},
["Dark Water"] = {
25743,
},
["Draconic For Dummies 7 DND"] = {
25763,
},
["Draconic For Dummies 5 DND"] = {
25764,
},
["Draconic For Dummies 4 DND"] = {
25765,
},
["Bloody Death"] = {
25770,
},
["Mental Domination"] = {
25772,
},
["Will of Weavil"] = {
25773,
},
["Summon Narain's Special Bag DND"] = {
25784,
},
["Summon Arcanite Buoy DND"] = {
25785,
},
["Summon Yauj Brood"] = {
25789,
},
["Xandivious Demon Bag"] = {
25791,
},
["Despawn Brood"] = {
25792,
},
["Ahn'Qiraj Reward Buff (Melee - 20)"] = {
25794,
},
["Ahn'Qiraj Reward Buff (Melee - 40)"] = {
25795,
},
["Ahn'Qiraj Reward Buff (Melee - 60)"] = {
25796,
},
["Ahn'Qiraj Reward Buff (Caster - 20)"] = {
25797,
},
["Ahn'Qiraj Reward Buff (Caster - 40)"] = {
25798,
},
["Ahn'Qiraj Reward Buff (Caster - 60)"] = {
25799,
},
["Ahn'Qiraj Reward Buff (Trigger - 20)"] = {
25800,
},
["Frenzy Aura"] = {
25801,
},
["Ahn'Qiraj Reward Buff (Trigger - 40)"] = {
25802,
},
["Ahn'Qiraj Reward Buff (Trigger - 60)"] = {
25803,
},
["Conjure Dream Rift"] = {
25813,
},
["Spotlight"] = {
25824,
},
["Hive'Zara Swarmer Teleport Trigger"] = {
25830,
},
["Hive'Zara Swarmer Loop 1"] = {
25833,
},
["Hive'Zara Swarmer Loop 2"] = {
25834,
},
["Hive'Zara Swarmer Loop 3"] = {
25835,
},
["Mass Healing"] = {
25839,
},
["Despawn Swarmers"] = {
25842,
},
["Create Hive'Zora Scout Report"] = {
25843,
},
["Hive'Zara Swarmers Swarm"] = {
25844,
},
["Create Hive'Ashi Scout Report"] = {
25845,
},
["Eranikus Night Elf DND"] = {
25846,
},
["Create Hive'Regal Scout Report"] = {
25847,
},
["Test Enemy Crit Bonus - 10%"] = {
25848,
},
["Drain Festive Mug"] = {
25850,
},
["Create Filled Festive Mug"] = {
25854,
25856,
},
["Call Scepter DND"] = {
25861,
},
["Copy of Summon Skeletal Servant"] = {
25862,
},
["Summon Black Qiraji Battle Tank"] = {
25863,
26655,
31700,
},
["Will Drain Festive Mug"] = {
25864,
},
["Summon Glob of Viscidus"] = {
25865,
25866,
25867,
25868,
25869,
25870,
25871,
25872,
25873,
25874,
25875,
25876,
25877,
25878,
25879,
25880,
25881,
25882,
25883,
25884,
},
["Summon Globs of Viscidus"] = {
25885,
},
["Viscidus Shrinks"] = {
25893,
27934,
},
["Viscidus Grows"] = {
25897,
},
["Stun Self"] = {
25900,
1270585,
},
["Weapon Damage 04"] = {
25901,
},
["Viscidus Teleport"] = {
25904,
},
["Invis Self"] = {
25905,
},
["Signet Ring of the Bronze Dragonflight CASTER R1 DND"] = {
25921,
},
["Signet Ring of the Bronze Dragonflight CASTER R2 DND"] = {
25922,
},
["Signet Ring of the Bronze Dragonflight CASTER R3 DND"] = {
25923,
},
["Signet Ring of the Bronze Dragonflight CASTER R4 DND"] = {
25924,
},
["Signet Ring of the Bronze Dragonflight CASTER R5 DND"] = {
25925,
},
["Viscidus Frost Weakness"] = {
25926,
1215736,
},
["Signet Ring of the Bronze Dragonflight DPS R1 DND"] = {
25927,
},
["Signet Ring of the Bronze Dragonflight DPS R2 DND"] = {
25928,
},
["Summon Portal Ground State"] = {
26396,
371119,
371121,
1214686,
},
["Signet Ring of the Bronze Dragonflight DPS R3 DND"] = {
25929,
},
["Signet Ring of the Bronze Dragonflight DPS R4 DND"] = {
25930,
},
["Signet Ring of the Bronze Dragonflight DPS R5 DND"] = {
25931,
},
["Signet Ring of the Bronze Dragonflight TANK R1 DND"] = {
25932,
},
["Signet Ring of the Bronze Dragonflight TANK R2 DND"] = {
25933,
},
["Signet Ring of the Bronze Dragonflight TANK R3 DND"] = {
25934,
},
["Signet Ring of the Bronze Dragonflight TANK R4 DND"] = {
25935,
},
["Signet Ring of the Bronze Dragonflight TANK R5 DND"] = {
25936,
},
["Viscidus Explode Trigger"] = {
25938,
},
["Infatuation"] = {
25947,
},
["Reindeer Dust Effect"] = {
25952,
},
["Improved Judgement"] = {
25956,
},
["Increased Spell Penetration 03"] = {
25975,
},
["Brood of Nozdormu Factoin +1000"] = {
25992,
},
["Membrane of Viscidus"] = {
25994,
},
["Snowball Visual Test"] = {
25995,
},
["Snowball Lasting Visual"] = {
25996,
},
["Veknis Guardian Call"] = {
25998,
},
["Snowball Cloud"] = {
26000,
},
["Reputation - Ahn'Qiraj Temple Boss"] = {
26001,
},
["Viscidus Suicide Trigger"] = {
26003,
},
["Mistletoe"] = {
26218,
},
["Mistletoe Response"] = {
26005,
},
["Rotate 360"] = {
26009,
},
["Tranquil Mechanical Yeti"] = {
26011,
26012,
},
["In Battleground"] = {
26014,
},
["Ended Battleground"] = {
26015,
},
["Pursuit of Justice"] = {
26022,
},
["Viscidus Slowed"] = {
26034,
},
["Celebrate Good Times!"] = {
26035,
},
["Viscidus Slowed More"] = {
26036,
},
["Summon Snowman"] = {
26045,
26468,
},
["Pop Dirt Mounds"] = {
26057,
},
["Summon Ouro Mounds"] = {
26058,
},
["Summon Ouro Scarabs"] = {
26060,
},
["Summon Ouro"] = {
26061,
26642,
},
["Birth Cast"] = {
26062,
},
["Ouro Submerge Visual"] = {
26063,
},
["Shell Shield"] = {
26064,
26065,
},
["Holiday Cheer"] = {
1315217,
1315218,
},
["Set Ouro Health"] = {
26075,
},
["Save Ouro Health"] = {
26076,
},
["Thunderstomp"] = {
26094,
26189,
26190,
1264456,
},
["Pattern: Core Felcloth Bag"] = {
26091,
},
["Dirt Mound Passive"] = {
26092,
458390,
},
[" Felcloth Bag"] = {
26095,
},
["Jandice Drops Journal DND"] = {
26096,
},
["Ground Rupture"] = {
26100,
26101,
26139,
412528,
},
["Sweep"] = {
26103,
},
["Ouro Submerge Trigger"] = {
26104,
},
["Glare"] = {
26105,
},
["Genesis Rebirth Bonus"] = {
26106,
},
["Symbols of Unending Life Finisher Bonus"] = {
26107,
},
["Conqueror Shout Bonus"] = {
26109,
},
["Conqueror Thunder Clap Bonus"] = {
26110,
},
["Battlegear of Unyielding Strength Intercept Bonus"] = {
26111,
},
["Deathdealer Evasion Bonus"] = {
26112,
},
["Deathdealer Eviscerate Bonus"] = {
26113,
},
["Emblems of Veiled Shadows Slice and Dice Bonus"] = {
26114,
},
["Bruiser Sleeping"] = {
26115,
},
["Doomcaller Immolate Bonus"] = {
26116,
},
["Implements of Unspoken Names Pet Bonus"] = {
26118,
},
["Copy of Increase Nature Dam 50"] = {
26120,
},
["Stormcaller Chain Heal Bonus"] = {
26122,
},
["Gift of the Gathering Storm Chain Lightning Bonus"] = {
26123,
},
["Horde Reputation"] = {
26125,
},
["Alliance Reputation"] = {
26126,
},
["Enigma Blizzard Bonus"] = {
26127,
},
["Enigma Resist Bonus"] = {
26128,
},
["Summon Sandworm Base"] = {
26133,
31768,
},
["Rotate -360"] = {
26136,
},
["Rotate Trigger"] = {
26137,
},
["Summon Hook Tentacle"] = {
26140,
1215739,
},
["Summon Eye Tentacle"] = {
26144,
26145,
26146,
26147,
26148,
26149,
26150,
26151,
1214632,
1214789,
},
["Summon Eye Tentacles"] = {
26152,
26769,
370187,
370188,
370189,
371047,
},
["Increase Healing 90"] = {
26154,
},
["Carapace of C'Thun"] = {
26156,
},
["PX-238 Winter Wondervolt"] = {
26157,
26272,
26273,
26274,
},
["Gnomeregan Reputation"] = {
26159,
},
["Ironforge Reputation"] = {
26160,
},
["Stormwind Reputation"] = {
26161,
},
["Orgrimmar Reputation"] = {
26162,
},
["Darkspear Reputation"] = {
26163,
},
["Undercity Reputation"] = {
26164,
},
["Thunder Bluff Reputation"] = {
26165,
},
["Colossal Smash"] = {
26167,
},
["Oracle Healing Bonus"] = {
26169,
},
["Increased Renew Duration"] = {
26171,
},
["Infinite Wisdom Shadow Word: Pain Bonus"] = {
26172,
},
["Striker's Arcane Shot Bonus"] = {
26173,
},
["Striker's Rapid Fire Bonus"] = {
26174,
},
["Increased Spell Penetration 10"] = {
26175,
},
["Unseen Path Pet Bonus"] = {
26176,
},
["Burrow"] = {
26182,
26183,
},
["Teleport Giant Hook Tentacle"] = {
26191,
371286,
},
["Summon Hook Tentacles"] = {
26397,
26398,
},
["Darkmaster Gandling Christmas Disguise"] = {
26199,
},
["Christmas Darkmaster Gandling"] = {
26200,
},
["Spell Penetration 150 Fire Resist"] = {
26203,
},
["Spell Penetration 150 Frost Resist"] = {
26204,
},
["Teleport Giant Hook Tentacle Trigger"] = {
26205,
},
["Create Mistletoe"] = {
26206,
},
["Create Fresh Holly"] = {
26207,
},
["Christmas Cannon Master Willey"] = {
26209,
},
["Christmas Prince Tortheldrin"] = {
26210,
},
["Christmas Emperor Dagran Thaurissan"] = {
26212,
},
["Summon Giant Hook Tentacles"] = {
26213,
26216,
26217,
},
["Christmas Warchief Rend Blackhand"] = {
26214,
},
["Christmas War Master Voone"] = {
26215,
},
["Exit Stomach"] = {
26221,
26224,
26230,
},
["Increase Healing 121"] = {
26228,
},
["Christmas Goraluk Anvilcrack"] = {
26231,
},
["Transform C'Thun -> Phase 2"] = {
26232,
},
["Submerge Visual"] = {
26234,
28819,
},
["Cthun Vulnerable"] = {
26235,
},
["Summon Mouth Tentacles"] = {
26236,
26237,
},
["Winter Reveler - Human Male"] = {
26239,
},
["Winter Reveler - Human Female"] = {
26240,
},
["Winter Reveler - Dwarf Male"] = {
26241,
},
["Winter Reveler - Dwarf Female"] = {
26242,
},
["Winter Reveler - Goblin Female"] = {
26243,
},
["Winter Reveler - Goblin Male"] = {
26244,
},
["Winter Reveler - Night Elf Female"] = {
26245,
},
["Winter Reveler - Night Elf Male"] = {
26246,
},
["Winter Reveler - Orc Female"] = {
26247,
},
["Winter Reveler - Orc Male"] = {
26248,
},
["Winter Reveler - Tauren Female"] = {
26249,
},
["Winter Reveler - Tauren Male"] = {
26250,
},
["Winter Reveler - Troll Female"] = {
26251,
},
["Winter Reveler - Troll Male"] = {
26252,
},
["Winter Reveler - Undead Female"] = {
26253,
},
[".Winter Reveler - Undead Male"] = {
26254,
},
["Check Reset"] = {
26255,
26256,
26257,
},
["Despawn"] = {
26264,
1257057,
},
["Despawn Self"] = {
26268,
26270,
467762,
1231902,
1237638,
},
["Rocky Ground Impact"] = {
26271,
},
["PX-238 Winter Wondervolt TRAP"] = {
26275,
},
["Shoot Tauren Rifleman"] = {
26282,
},
["Increased Spell Penetration 05"] = {
26283,
},
["Summon Ouro Trigger"] = {
26284,
},
["Teleport Ouro Trigger"] = {
26285,
},
["Summon Rocky Base"] = {
26287,
},
["Cluster Rocket, BLUE - N"] = {
26300,
},
["Cluster Rocket, BLUE - D"] = {
26301,
},
["Cluster Rocket, BLUE - SE"] = {
26302,
},
["Cluster Rocket, BLUE - SW"] = {
26303,
},
["Cluster Rocket, RED - D"] = {
26305,
},
["Cluster Rocket, RED - N"] = {
26306,
},
["Cluster Rocket, RED - SE"] = {
26307,
},
["Cluster Rocket, RED - SW"] = {
26308,
},
["Cluster Rocket, GREEN - D"] = {
26309,
},
["Cluster Rocket, GREEN - N"] = {
26310,
},
["Cluster Rocket, GREEN - SE"] = {
26311,
},
["Cluster Rocket, GREEN - SW"] = {
26312,
},
["Cluster Rocket, PURPLE - D"] = {
26313,
},
["Cluster Rocket, PURPLE - N"] = {
26314,
},
["Cluster Rocket, PURPLE - SE"] = {
26315,
},
["Cluster Rocket, PURPLE - SW"] = {
26316,
},
["Cluster Rocket, WHITE - D"] = {
26317,
},
["Cluster Rocket, WHITE - N"] = {
26318,
},
["Cluster Rocket, WHITE - SE"] = {
26319,
},
["Cluster Rocket, WHITE - SW"] = {
26320,
},
["Cluster Rocket, YELLOW - D"] = {
26321,
},
["Cluster Rocket, YELLOW - N"] = {
26322,
},
["Cluster Rocket, YELLOW - SE"] = {
26323,
},
["Cluster Rocket, YELLOW - SW"] = {
26324,
},
["Summon Mouth Tentacle"] = {
26332,
1216141,
},
["Saurfang's Rage"] = {
26339,
26341,
},
["Despawn Kaldorei Elite"] = {
26340,
},
["Rajaxx Event - Bonus Cenarion Faction"] = {
26342,
26523,
},
["Rocket, BLUE"] = {
26344,
},
["Rocket, GREEN"] = {
26345,
},
["Rocket, PURPLE"] = {
26346,
},
["Rocket, RED"] = {
26347,
},
["Rocket, WHITE"] = {
26348,
},
["Rocket, YELLOW"] = {
26349,
},
["Rocket, BLUE BIG"] = {
26351,
},
["Rocket, GREEN BIG"] = {
26352,
},
["Rocket, PURPLE BIG"] = {
26353,
},
["Rocket, RED BIG"] = {
26354,
},
["Rocket, WHITE BIG"] = {
26355,
},
["Rocket, YELLOW BIG"] = {
26356,
},
["Cluster Rocket, BLUE - U"] = {
26357,
},
["Cluster Rocket, GREEN - U"] = {
26358,
},
["Cluster Rocket, PURPLE - U"] = {
26359,
},
["Cluster Rocket, RED - U"] = {
26360,
},
["Cluster Rocket, WHITE - U"] = {
26361,
},
["Cluster Rocket, YELLOW - U"] = {
26362,
},
["ClearAllo"] = {
26368,
},
["Elune's Candle"] = {
26622,
26623,
26624,
26625,
26636,
26649,
},
["Create Lunar Festival Invitation"] = {
26375,
},
["Combo PROC Test"] = {
26376,
},
["My Little PROC"] = {
26377,
},
["Piercing Shriek"] = {
26379,
},
["Night Elf Harbinger"] = {
26383,
},
["Night Elf Lunar Festival Vendor"] = {
26384,
},
["Copy of Hallow's End Candy"] = {
26387,
},
["Omen's Moonlight"] = {
26392,
},
["Elune's Blessing"] = {
26393,
},
["Elune's Blessing (quest credit)"] = {
26394,
},
["Despawn Tentacles"] = {
26399,
},
["Despawn Tent Port"] = {
26404,
},
["Increase Fire Dam 57"] = {
26405,
},
["Despawn Hive'Zara Hornets"] = {
26447,
},
["Increase Healing 143"] = {
26461,
},
["Festival Fortune!"] = {
26462,
},
["Mercurial Shield"] = {
26464,
26465,
29286,
1213210,
1213211,
1213221,
},
["Lunar Festival Port Error"] = {
26471,
},
["Summon Giant Portal Ground State"] = {
26477,
371123,
},
["Insight of the Qiraji"] = {
26481,
},
["Cluster Rocket, BLUE BIG - D"] = {
26483,
},
["Cluster Rocket, BLUE BIG - N"] = {
26484,
},
["Cluster Rocket, BLUE BIG - SE"] = {
26485,
},
["Cluster Rocket, BLUE BIG - SW"] = {
26486,
},
["Cluster Rocket, BLUE BIG - U"] = {
26487,
},
["Entering Battleground"] = {
26489,
},
["Cluster Rocket, GREEN BIG - D"] = {
26491,
},
["Cluster Rocket, GREEN BIG - N"] = {
26492,
},
["Cluster Rocket, GREEN BIG - SE"] = {
26493,
},
["Cluster Rocket, GREEN BIG - SW"] = {
26494,
},
["Cluster Rocket, GREEN BIG - U"] = {
26495,
},
["Cluster Rocket, PURPLE BIG - D"] = {
26496,
},
["Cluster Rocket, PURPLE BIG - N"] = {
26497,
},
["Cluster Rocket, PURPLE BIG - SE"] = {
26498,
},
["Cluster Rocket, PURPLE BIG - SW"] = {
26499,
},
["Cluster Rocket, PURPLE BIG - U"] = {
26500,
},
["Cluster Rocket, RED BIG - D"] = {
26501,
},
["Cluster Rocket, RED BIG - N"] = {
26502,
},
["Cluster Rocket, RED BIG - SE"] = {
26503,
},
["Cluster Rocket, RED BIG - SW"] = {
26504,
},
["Cluster Rocket, RED BIG - U"] = {
26505,
},
["Cluster Rocket, WHITE BIG - D"] = {
26506,
},
["Cluster Rocket, WHITE BIG - N"] = {
26507,
},
["Cluster Rocket, WHITE BIG - SE"] = {
26508,
},
["Cluster Rocket, WHITE BIG - SW"] = {
26509,
},
["Cluster Rocket, WHITE BIG - U"] = {
26510,
},
["Cluster Rocket, YELLOW BIG - D"] = {
26511,
},
["Cluster Rocket, YELLOW BIG - N"] = {
26512,
},
["Cluster Rocket, YELLOW BIG - SE"] = {
26513,
},
["Cluster Rocket, YELLOW BIG - SW"] = {
26514,
},
["Cluster Rocket, YELLOW BIG - U"] = {
26515,
},
["Night Elf Lunar Festival Emissary"] = {
26520,
},
["Lunar Fortune"] = {
26522,
},
["Summon Reindeer"] = {
26528,
26530,
},
["Copy of Summon Snowman"] = {
26531,
},
["Summon Helper"] = {
26533,
26534,
26536,
26537,
},
["Summon Hive'Zara Larva"] = {
26538,
26539,
},
["Omen, self damage"] = {
26544,
},
["Nullify"] = {
26787,
},
["Summon Viscidus Trigger"] = {
26564,
},
["Prophet Skeram Death"] = {
26570,
},
["Despawn Toxic Slimes"] = {
26585,
},
["Cancel True Fulfillment"] = {
26589,
},
["Teleport Image"] = {
26591,
},
["Despawn Base"] = {
26594,
},
["Immune Effect: Taunt & AttackMe"] = {
26602,
},
["Initialize Twin"] = {
26603,
},
["Hallucination Invisibility"] = {
26604,
},
["Despawn Globs"] = {
26608,
},
["Unbalancing Strike"] = {
26613,
462584,
},
["Summon Ouro Mound"] = {
26617,
},
["Despawn Worms"] = {
26618,
},
["Summon Ouro Scarabs Periodic"] = {
26619,
},
["Mana Burn Area"] = {
26626,
},
["Twin Suicide"] = {
26628,
},
["Spawn Vekniss Hatchlings"] = {
26630,
26631,
26632,
},
["Glob Speed"] = {
26633,
26634,
},
["Twin Teleport Visual"] = {
26638,
},
["Instakill Reset"] = {
26644,
},
["Buru Egg Trigger Effect"] = {
26646,
},
["Port Out Stomach Effect"] = {
26648,
},
["Copy of Mortal Strike"] = {
26652,
},
["Copy of Sweeping Strikes"] = {
26653,
},
["Threat"] = {
26658,
27674,
1238678,
},
["Valentine"] = {
26663,
26923,
26924,
27547,
27548,
27549,
27550,
},
["The Power of Friendship"] = {
26664,
},
["Receive Object of Affection"] = {
26665,
},
["Dmg Shield2"] = {
26666,
},
["dmg8"] = {
26667,
27254,
},
["Create Heart Candy"] = {
26668,
26670,
26671,
26672,
26673,
26674,
26675,
26676,
},
["Adored"] = {
26680,
},
["Get Gosssip, Test"] = {
26683,
},
["Get Gossip, Male"] = {
26684,
},
["Get Gossip, Female"] = {
26685,
},
["Increase Healing 110"] = {
26690,
},
["Increase Fire Dam 59"] = {
26694,
},
["Increase Fire Dam 60"] = {
26695,
},
["Increase Fire Dam 61"] = {
26696,
},
["Increase Fire Dam 63"] = {
26697,
},
["Increase Fire Dam 64"] = {
26698,
},
["Increase Fire Dam 66"] = {
26699,
},
["Increase Fire Dam 67"] = {
26700,
},
["Increase Fire Dam 69"] = {
26701,
},
["Increase Fire Dam 70"] = {
26702,
},
["Increase Fire Dam 72"] = {
26703,
},
["Increase Arcane Dam 56"] = {
26704,
},
["Increase Arcane Dam 57"] = {
26705,
},
["Increase Arcane Dam 59"] = {
26706,
},
["Increase Arcane Dam 60"] = {
26707,
},
["Increase Arcane Dam 61"] = {
26708,
},
["Increase Arcane Dam 63"] = {
26709,
},
["Increase Arcane Dam 64"] = {
26710,
},
["Increase Arcane Dam 66"] = {
26711,
},
["Increase Arcane Dam 67"] = {
26712,
},
["Increase Arcane Dam 69"] = {
26713,
},
["Increase Arcane Dam 70"] = {
26714,
},
["Increase Arcane Dam 72"] = {
26715,
},
["Increase Shadow Dam 56"] = {
26728,
},
["Increase Shadow Dam 57"] = {
26729,
},
["Increase Shadow Dam 59"] = {
26730,
},
["Increase Shadow Dam 60"] = {
26731,
},
["Increase Shadow Dam 61"] = {
26732,
},
["Increase Shadow Dam 63"] = {
26733,
},
["Increase Shadow Dam 66"] = {
26734,
},
["Increase Shadow Dam 67"] = {
26735,
},
["Increase Shadow Dam 70"] = {
26736,
},
["Increase Shadow Dam 72"] = {
26737,
},
["Summon Giant Eye Tentacles"] = {
26766,
26767,
26768,
},
["Detect Amore"] = {
26802,
},
["Increase Healing 187"] = {
26814,
},
["Summon InCombat Trigger"] = {
26837,
},
["Despawn InCombat Trigger"] = {
26838,
348250,
},
["Amorous"] = {
26869,
},
["Amorous Timer, Standard Test"] = {
26870,
},
["Remove Amorous"] = {
26879,
},
["Hate to 75%"] = {
26886,
},
["Heartbroken"] = {
26898,
},
["Receive Reward AND Quest Object, Common, Darnassus"] = {
26901,
},
["Cancel Heartbroken, Create Bracelet"] = {
26921,
},
["Summon Panda Cub"] = {
26972,
},
["Create BlizzCon Prize (Euro)"] = {
26973,
},
["Create Korea Invitational Prize"] = {
26974,
},
["Cancel Creeping Plague"] = {
27027,
},
["Sword Specialization (OLD)"] = {
27035,
},
["Increased Pet Health +3%"] = {
27039,
},
["Increased Pet Crit +2%"] = {
27042,
},
["Test Black Diamond"] = {
27057,
},
["Test Black Diamond AGAIN"] = {
27058,
},
["Test Black Diamond Debug"] = {
27059,
},
["QADebug Instant Cast"] = {
27204,
},
["Increased Pet Damage +3%"] = {
27205,
468267,
},
["Increased Pet Armor +10%"] = {
27208,
},
["Receive Reward AND Quest Object, Stormwind Guard"] = {
27242,
},
["Receive Reward AND Quest Object, Ironforge Guard"] = {
27244,
},
["Receive Reward AND Quest Object, Darnassus Guard"] = {
27245,
},
["Receive Reward AND Quest Object, Undercity Guard"] = {
27246,
},
["Receive Reward AND Quest Object, Orgrimmar Guard"] = {
27247,
},
["Receive Reward AND Quest Object, Thunder Bluff Guard"] = {
27248,
},
["Summon Spectral Assassin"] = {
27249,
},
["dmg9"] = {
27255,
},
["dmg10"] = {
27258,
},
["dmg11"] = {
27261,
},
["Energy Siphon"] = {
27287,
27288,
27289,
},
["Summon Magic Staff"] = {
27291,
},
["Warrior's Resolve"] = {
450589,
},
["Ectoplasmic Distiller"] = {
27420,
},
["Copy of Summon Party Bot"] = {
27429,
},
["Crusader's Wrath"] = {
27498,
},
["Receive Reward AND Quest Object, Common, Ironforge"] = {
27503,
},
["Receive Quest Object, Darnassus Guard"] = {
27504,
},
["Receive Reward AND Quest Object, Common, Orgrimmar"] = {
27505,
},
["Receive Quest Object, Ironforge Guard"] = {
27506,
},
["Receive Quest Object, Orgrimmar Guard"] = {
27507,
},
["Receive Reward AND Quest Object, Common, Stormwind"] = {
27509,
},
["Receive Quest Object, Stormwind Guard"] = {
27510,
},
["Receive Reward AND Quest Object, Common, Thunder Bluff"] = {
27511,
},
["Receive Reward AND Quest Object, Common, Undercity"] = {
27512,
},
["Receive Quest Object, Thunder Bluff Guard"] = {
27513,
},
["Receive Quest Object, Undercity Guard"] = {
27515,
},
["Increased Spell Penetration 02"] = {
27516,
},
["Receive Quest Object, Common, Darnassus"] = {
27519,
},
["Receive Quest Object, Common, Ironforge"] = {
27520,
},
["Copy of Aura of the Blue Dragon"] = {
27521,
},
["Receive Quest Object, Common, Orgrimmar"] = {
27523,
},
["Receive Quest Object, Common, Thunder Bluff"] = {
27524,
},
["Receive Quest Object, Common, Stormwind"] = {
27525,
},
["Receive Quest Object, Common, Undercity"] = {
27529,
},
["Create Replacement Lord Valthalak's Amulet"] = {
27537,
},
[" Valentine"] = {
27541,
},
["Create Replacement Top Piece of Lord Valthalak's Amulet"] = {
27542,
},
["Create Replacement Left Piece of Lord Valthalak's Amulet"] = {
27544,
},
["Faerie Dragon Form"] = {
27546,
},
["Cupid's Arrow"] = {
27552,
},
["Create Replacement Isalien's Brazier of Beckoning"] = {
27558,
},
["Create Replacement Mor Grayhoof's Brazier of Beckoning"] = {
27560,
},
["Create Replacement Kormok's Brazier of Beckoning"] = {
27562,
},
["Create Replacement Jarien & Sothos's Brazier of Beckoning"] = {
27563,
},
["Create Replacement Lord Valthalak's Brazier of Beckoning"] = {
27566,
},
["Picnic Blanket Effect"] = {
27568,
},
["Flower Shower"] = {
27569,
},
["Smitten"] = {
27572,
},
["Picnic Feast"] = {
27573,
},
["Picnic Feast Channel"] = {
27575,
},
["Dirk's Rememberin' Poison"] = {
27582,
},
["Dirk's Rememberin' Poison Effect DND"] = {
27583,
},
["Teleport: IF/UC"] = {
27600,
27601,
},
["Dungeon Set 2.0 Ghosts"] = {
27614,
},
["Drop Obsidian"] = {
27627,
27628,
27629,
27630,
27631,
},
["Copy of Increase Reputation"] = {
27642,
},
["Summon Spirit of Jarien"] = {
27643,
},
["Summon Spirit of Sothos"] = {
27644,
},
["Summon Jarien/Sothos Winner Box"] = {
27645,
},
["Picnic Blanket Ritual Effect"] = {
27651,
},
["Love is in the Air Test"] = {
27654,
},
["Check end, Valentine"] = {
27657,
},
["Holiday - Valentine,  gift given"] = {
27663,
},
["Initiate Secret Technique"] = {
27672,
},
["Five Fat Finger Exploding Heart Technique"] = {
27673,
},
["Exploding Heart"] = {
27676,
},
["Reevaluate Targets"] = {
27678,
},
["Teleport to Razelikh (GROUP)"] = {
27686,
27694,
},
["Copy of Create Stormwind Sack of Homemade Bread"] = {
27705,
},
["Copy of Create Ironforge Case of Homebrew"] = {
27707,
},
["Pattern: Enchanted Runecloth Bag"] = {
27727,
},
["Ironweave Battlesuit"] = {
27733,
},
["Love is in the Air"] = {
27741,
},
["Amorous Timer, Standard"] = {
27742,
},
["Nitrous Boost"] = {
27746,
},
["Steam Tank Passive"] = {
27747,
},
["100 Mana"] = {
27748,
},
["Initialize Tank"] = {
27749,
},
["Create Ectoplasmic Distiller"] = {
27752,
},
["Create Extra-Dimensional Ghost Revealer"] = {
27754,
},
["Create Banner of Provocation"] = {
27755,
},
["Create Incomplete Banner of Provocation"] = {
27756,
},
["Copy of War Stomp"] = {
27757,
},
["Shield Generator"] = {
27759,
},
["Libram"] = {
27762,
},
["Totem"] = {
27763,
},
["Fetish"] = {
27764,
},
["Damaged Tonk"] = {
27771,
},
["Summon Type D Periodic"] = {
28453,
},
["Ysida Freed - Argent Dawn Reputation"] = {
27773,
},
["The Furious Storm"] = {
27774,
449935,
},
["Surging Mana"] = {
27776,
},
["Nature's Bounty"] = {
27781,
},
["Hunter Armor Energize"] = {
27785,
},
["Rogue Armor Energize"] = {
27787,
},
["Holy Reach"] = {
27789,
},
["Sam's Test Spell #2"] = {
27802,
},
["Blessed Recovery"] = {
27811,
},
["Void Blast"] = {
429356,
429357,
429358,
429359,
1238309,
1238310,
1238311,
},
["Rimblat Grows Flower DND"] = {
27824,
},
["Shadow Mark"] = {
27825,
},
["Plans: Sageblade"] = {
27834,
},
["Agility +25"] = {
27836,
},
["Improved Vampiric Embrace"] = {
27839,
},
["[PH] Cystal Bazooka"] = {
27849,
},
["[PH] Kill Summoner Buff"] = {
27852,
},
["The Baron's Ultimatum"] = {
27861,
27863,
27864,
27865,
},
["Bile Retcher Slam"] = {
27862,
},
["Summon Necropolis critters"] = {
27866,
},
["Mount Speed+ DND"] = {
27879,
},
["Mount Speed++ DND"] = {
27881,
},
["Mount Speed+++ DND"] = {
27882,
},
["[PH] Summon Minion (trap: ghost/ghoul))"] = {
27883,
},
["Summon Trainee"] = {
27884,
28007,
},
["Disturb Minion Trap, small"] = {
27885,
},
["Disturb Minion Trap, Buttress"] = {
27886,
},
["Minion Spawner, small"] = {
27887,
},
["Minion Spawner, Buttress"] = {
27888,
},
["Spawn Bile Sludge"] = {
27889,
},
["To Anchor 1"] = {
27892,
27928,
27935,
},
["To Anchor 2"] = {
27893,
27929,
27936,
},
["Kill Summoner, who will Summon Boss"] = {
27894,
},
["Create Crystal Corpse"] = {
27895,
},
["Choose Random Skull Pile"] = {
27896,
27930,
27938,
},
["Spell Warding"] = {
27900,
1215625,
},
["Anchor to Skulls"] = {
27915,
27931,
27937,
},
["Summon Spectral Trainee"] = {
27921,
},
["Summon Spectral Knight"] = {
27932,
},
["Invis Stalker"] = {
27933,
},
["Summon Spectral Rivendare"] = {
27939,
},
["Flight Path"] = {
27998,
28001,
29931,
29934,
29994,
433434,
433655,
1232398,
1232400,
1232401,
1232402,
1235181,
1278951,
1290954,
1291347,
},
["Arcane Cloaking"] = {
28006,
},
["Summon Knight"] = {
28008,
28009,
},
["Summon Mounted Knight"] = {
28010,
28011,
},
["[PH] Crystal Corpse Timer"] = {
28018,
},
["[PH] Crystal Corpse Despawn"] = {
28020,
},
["[PH] Summon Buttress"] = {
28024,
},
["Teleport Left"] = {
28025,
},
["Teleport Right"] = {
28026,
},
["Zap Crystal, Summon Zapper"] = {
28031,
},
["Zap Crystal"] = {
28032,
},
["Aggro all in LOS"] = {
28033,
},
["Hate all in LOS"] = {
28034,
},
["Reset Gothik Event"] = {
28035,
},
["Damage Crystal"] = {
28041,
},
["Buttress Trap"] = {
28054,
},
["Zap Crystal Corpse"] = {
28056,
348571,
},
["Buttress Channel"] = {
28078,
},
["Bonescythe Chest"] = {
28081,
},
["BRD Kill Credit Trigger"] = {
28082,
},
["BRD Kill Credit Effect"] = {
28083,
},
["Break Channel"] = {
28087,
},
["Bonescythe Bracer"] = {
28088,
},
["Minion Despawn Timer"] = {
28090,
},
["Despawner, self"] = {
28091,
},
["Summon Scourge Controller"] = {
28092,
},
["Controller Timer"] = {
28095,
457849,
460941,
461354,
462553,
463009,
466286,
472229,
1234703,
1308035,
},
["Stalagg Tesla Passive"] = {
28097,
},
["Stalagg Tesla Effect"] = {
28098,
},
["Bonescythe Breastplate"] = {
28107,
},
["Feugen Tesla Passive"] = {
28109,
},
["Feugen Tesla Effect"] = {
28110,
},
["Block Value 21"] = {
28112,
},
["Mark of Didier"] = {
28114,
28115,
},
["Despawn Jarien's Corpse"] = {
28116,
},
["Despawn Sothos's Corpse"] = {
28117,
},
["PvP Armor Increased Critical 1"] = {
28118,
},
["Spirit Particles (purple)"] = {
28126,
},
["Filming"] = {
28129,
},
["Create Summoner Shield"] = {
28132,
},
["Power Surge"] = {
28134,
415105,
415712,
440285,
468526,
},
["Feugen Initialize"] = {
28138,
},
["Stalagg Passive"] = {
28139,
},
["Portal Effect: Karazhan"] = {
28147,
},
["Copy of Increase Healing 187"] = {
28150,
},
["Increase Healing 280"] = {
28151,
},
["Increase Healing 300"] = {
28152,
},
["Atiesh Priest Damage/Healing"] = {
28155,
},
["Thadius Spawn"] = {
28160,
},
["Mutating Injection"] = {
28169,
},
["(DND) Summon Crystal Minion, Ghost"] = {
28175,
},
["(DND) Summon Crystal Minion, Skeleton"] = {
28177,
},
["(DND) Summon Crystal Minion, Ghoul"] = {
28179,
},
["Copy of Give Friendship Bracelet"] = {
28180,
},
["Remove Baron's Ultimatum"] = {
28182,
},
["[PH] Summon Minion parent (ghost/ghoul)"] = {
28183,
},
["[PH] Summon Minion parent (ghost/skeleton)"] = {
28184,
},
["[PH] Summon Minion parent (ghoul/skeleton)"] = {
28185,
},
["[PH] Summon Minion (trap: ghost/skeleton))"] = {
28186,
},
["[PH] Summon Minion (trap: ghoul/skeleton))"] = {
28187,
},
["Mutate Effect"] = {
28190,
},
["Create Minion Trap: Ghoul/Skeleton"] = {
28194,
},
["Create Minion Trap: Ghost/Ghoul"] = {
28195,
},
["Create Minion Trap: Ghost/Skeleton"] = {
28196,
},
["Camp Type: Ghost/Skeleton"] = {
28197,
},
["Camp Type: Ghost/Ghoul"] = {
28198,
},
["Camp Type: Ghoul/Skeleton"] = {
28199,
},
["Ascendance"] = {
28204,
},
["Choose Camp Type"] = {
28201,
},
["Find Camp Type"] = {
28203,
},
["Glacial Gloves"] = {
1223764,
},
["Mutagen Explosion"] = {
28206,
},
["Glacial Vest"] = {
1223760,
},
["Glacial Cloak"] = {
1223762,
},
["Glacial Wrists"] = {
1223766,
},
["Summon Zombie Chow"] = {
28216,
28217,
},
["Summon Fallout Slime"] = {
28218,
},
["Polar Tunic"] = {
1223780,
},
["Polar Gloves"] = {
1223782,
},
["Polar Bracers"] = {
1223784,
},
["Icy Scale Breastplate"] = {
1223774,
},
["Icy Scale Gauntlets"] = {
28258,
1223776,
},
["Icy Scale Bracers"] = {
1223778,
},
["AE Charm"] = {
28225,
},
["(DND) Summon Crystal Minion, finder"] = {
28227,
},
["Minion Spawn-in"] = {
28234,
},
["Zombie Chow Search"] = {
28235,
28236,
28238,
28239,
28404,
},
["Immune Poly/Fear/"] = {
28237,
},
["Icebane Breastplate"] = {
28251,
1223787,
},
["Icebane Gauntlets"] = {
1223789,
},
["Icebane Bracers"] = {
1223791,
},
["Plans: Icebane Breastplate"] = {
28245,
},
["Kill Summoner, Summon Boss"] = {
28250,
},
[" Icebane Bracers"] = {
28252,
1223792,
},
[" Icebane Gauntlets"] = {
28253,
1223790,
},
[" Polar Tunic"] = {
28254,
1223781,
},
[" Polar Gloves"] = {
28255,
1223783,
},
[" Polar Bracers"] = {
28256,
1223785,
},
[" Icy Scale Breastplate"] = {
28257,
1223775,
},
[" Icy Scale Bracers"] = {
28259,
1223779,
},
[" Glacial Vest"] = {
28260,
1223761,
},
[" Glacial Gloves"] = {
28261,
1223765,
},
[" Glacial Wrists"] = {
28262,
1223767,
},
[" Glacial Cloak"] = {
28263,
1223763,
},
["Tractor Beam"] = {
28266,
},
["Open Circle"] = {
28278,
},
["Bombard Slime"] = {
28280,
},
["Communique, Camp-to-Relay"] = {
28281,
},
[" Polymorph: Pig"] = {
28285,
},
["Create Handbook DND"] = {
28287,
},
["Omarion's Secrets"] = {
28288,
},
["(DND) Summon Crystal Minion, Ghoul Uncommon"] = {
28289,
},
["(DND) Summon Crystal Minion, Ghost Uncommon"] = {
28290,
},
["(DND) Summon Crystal Minion, Skeleton Uncommon"] = {
28291,
},
["Minion Despawn Timer, Uncommon"] = {
28292,
},
["Lightning Totem"] = {
28298,
},
["Hateful Strike Primer"] = {
28307,
1325877,
},
["Hateful Strike"] = {
28308,
460373,
460374,
1325876,
},
["Flameshocker's Touch"] = {
28314,
},
["Tent Prot (DND)"] = {
28316,
},
["Copy of Shoot"] = {
28317,
},
["Create Lesser Mark of the Dawn"] = {
28319,
},
["Create Mark of the Dawn"] = {
28320,
},
["Create Greater Mark of the Dawn"] = {
28321,
},
["Block Value 32"] = {
28325,
},
["Communique, Relay-to-Camp"] = {
28326,
},
["Copy of Block Value 24"] = {
28331,
},
["Whirlwind Primer"] = {
28333,
},
["Glory Shot"] = {
28336,
},
["Magnetic Pull"] = {
28337,
28338,
28339,
},
["Create Crystal"] = {
28344,
},
["Communique Trigger"] = {
28345,
},
["Communique Timer, camp"] = {
28346,
},
["Dimensional Siphon"] = {
28348,
},
["Despawner, other"] = {
28349,
},
["Communique, Camp-to-Relay, Death"] = {
28351,
},
["Reaper of Souls DND"] = {
28355,
},
["Trigger Teslas"] = {
28359,
},
["Damage vs. Guards"] = {
28364,
},
["Communique, Relay-to-Proxy"] = {
28365,
},
["Communique, Proxy-to-Relay"] = {
28366,
},
["Communique, Proxy-to-Necropolis"] = {
28367,
},
["Communique, Necropolis-to-Proxies"] = {
28373,
},
["Portal of Shadows"] = {
28383,
28384,
},
["Zap Necropolis"] = {
28386,
},
["Despawn Portal of Shadow"] = {
28392,
},
["Reputation - Booty Bay +500"] = {
28393,
},
["Reputation - Ratchet +500"] = {
28394,
},
["Communique Timer, Necropolis"] = {
28395,
},
["Reputation - Everlook +500"] = {
28396,
},
["Reputation - Gadgetzan +500"] = {
28397,
},
["NEW Arcane Talent"] = {
28402,
},
["Call of the Ashbringer"] = {
348779,
},
["Summon Type A Trigger"] = {
28415,
},
["Summon Type B Trigger"] = {
28416,
},
["Summon Type C Trigger"] = {
28417,
},
["Summon Type A"] = {
28421,
},
["Summon Type B"] = {
28422,
},
["Summon Type C"] = {
28423,
},
["Summon Cracked Necrotic Crystal"] = {
28424,
},
["Summon Type A Periodic (3 sec)"] = {
28425,
},
["Summon Type B Periodic (30 sec)"] = {
28426,
},
["Summon Type C Periodic (30 sec)"] = {
28427,
},
["Instant Poison Proc"] = {
28429,
},
["Set Speed"] = {
28432,
},
["Spider Web"] = {
28434,
},
["Copy of Cleave"] = {
28437,
},
["Create Eternal Quintessence"] = {
28439,
},
["AB Effect 000"] = {
28441,
},
["AB Effect 001"] = {
28442,
},
["Transform Ghost"] = {
28443,
},
["Portal Effect: Deathknight Wing"] = {
28444,
},
["Attack All Trigger"] = {
28446,
},
["Camp Receives Communique"] = {
28449,
},
["Despawn Wave Mobs"] = {
28452,
},
["Summon Type D"] = {
28454,
},
["Summon Type D Trigger"] = {
28455,
},
["Frost Aura"] = {
28529,
},
["Transform"] = {
1283295,
432039,
432467,
1304773,
},
["Death Coil Damage Increase"] = {
28541,
},
["Untrackable"] = {
28559,
1262574,
1326203,
},
["Arcane Resilience"] = {
28574,
},
["Pointy Spike"] = {
28614,
},
["Spike Volley"] = {
28615,
},
["Web Wrap"] = {
28617,
28618,
28619,
28620,
28621,
28673,
29280,
29281,
29282,
29283,
29285,
29287,
370904,
},
["Summon Web Wrap"] = {
28627,
},
["Clear Web Wrap"] = {
28628,
28629,
},
["Plague Claw Submerge Visual"] = {
28663,
},
["Increased Spell Penetration 06"] = {
28680,
},
["Soul Revival"] = {
28681,
},
["Leap"] = {
28683,
},
["Increase Healing 161"] = {
28686,
},
["Mograine Cometh DND"] = {
28688,
},
["Forgiveness"] = {
28697,
},
["Summon Faint Necrotic Crystal"] = {
28699,
},
["Attack Power 100"] = {
28735,
},
["Increase Healing 178"] = {
28736,
},
["Amnesia"] = {
28737,
},
["Dreamwalker"] = {
28743,
},
["Plagueheart"] = {
28746,
},
["Instakill Self"] = {
28748,
1245536,
},
["Check Spectral Side"] = {
28749,
},
["Fury of the Ashbringer"] = {
28754,
},
["Stalker's Ally"] = {
28756,
28757,
28758,
},
["Not There"] = {
28761,
},
["Adaptive Warding"] = {
28764,
},
["Elemental Vulnerability"] = {
28771,
},
["Lay Hands"] = {
28774,
},
["Loatheb's Reflection"] = {
1220659,
},
["Spectral Side Assault"] = {
28781,
},
["Stun Self + Immune"] = {
28782,
},
["Summon Midsummer Bonfire Bunnies"] = {
28784,
},
["Locust Swarm"] = {
28785,
},
["Increased Spell Penetration 07"] = {
28799,
},
["Epiphany"] = {
28802,
},
["Bonfire Superbuff"] = {
28803,
},
["Increase Healing 238"] = {
28805,
},
["Reduced Threat"] = {
28808,
28811,
},
["Head Rush"] = {
28812,
28813,
},
["Revealed Flaw"] = {
28814,
28815,
},
["Totemic Energy"] = {
28818,
},
["Totemic Power"] = {
28823,
},
["Vampirism"] = {
28831,
28839,
},
["Mark of Korth'azz"] = {
28832,
461155,
1226221,
},
["Mark of Blaumeux"] = {
28833,
1226219,
},
["Mark of Mograine"] = {
28834,
1226220,
},
["Mark of Zeliek"] = {
28835,
1226218,
},
["Attack Power 98"] = {
28840,
},
["Increased Hit Chance"] = {
28842,
},
[" Increased Spell Hit Chance"] = {
28843,
30441,
},
["Cheat Death"] = {
28845,
28846,
400023,
},
["Cleansing Flames"] = {
29126,
29135,
29136,
29138,
29139,
},
["Summon Midsummer Bonfire Fuel Counter"] = {
28860,
},
["Holiday - Midsummer, Remove Bonfire"] = {
28861,
},
["Void Zone"] = {
431704,
},
["Summon Corpse Scarabs (10)"] = {
28864,
28961,
},
["Consumption"] = {
28874,
1239255,
},
["Increased Spell Penetration 04"] = {
28869,
},
["Undead Slayer 60"] = {
28870,
},
["Righteous Fire"] = {
28881,
48198,
1228268,
},
["Summon Vindicator's BP DND"] = {
28885,
469685,
},
["Summon Vindicator's Belt  DND"] = {
28886,
469686,
},
["Copy of Undead Slayer 108"] = {
28888,
},
["Undead Slayer 99"] = {
28893,
},
["Summon Vindicator's Armguards  DND"] = {
28908,
469687,
},
["Summon Freethinker's  BP DND"] = {
28909,
469689,
},
["Copy of Garrote"] = {
28911,
},
["Flesh Rot"] = {
28913,
29915,
},
["Summon Freethinker's Belt DND"] = {
28919,
469690,
},
["Summon Freethinker's Bracers DND"] = {
28920,
469691,
},
["Summon Predator's Mantle DND"] = {
28921,
469774,
},
["Summon Augur's Belt DND"] = {
28923,
469678,
},
["Summon Augur's Bracers DND"] = {
28926,
469679,
},
["Summon Predator's Belt DND"] = {
28929,
469775,
},
["Summon Predator's Bracers DND"] = {
28930,
469776,
},
["Summon Madcap's BP DND"] = {
28935,
469758,
},
["Summon Madcap's Mantle DND"] = {
28937,
469759,
},
["Summon Madcap's Bracers DND"] = {
28939,
469761,
},
["Summon Haruspex's BP DND"] = {
28940,
469681,
},
["Summon Haruspex's Belt DND"] = {
28941,
469682,
},
["Summon Haruspex's Bracers DND"] = {
28942,
469683,
},
["Summon Confessor's Mantle DND"] = {
28943,
469730,
},
["Summon Confessor's Belt DND"] = {
28945,
469731,
},
["Summon Confessor's Bracers DND"] = {
28946,
469732,
},
["Summon Illusionist's BP DND"] = {
28949,
469742,
},
["Summon Illusionist's Mantle DND"] = {
28951,
469743,
},
["Summon Illusionist's Bracers DND"] = {
28952,
469744,
},
["Summon Demoniac's BP DND"] = {
28954,
469734,
},
["Summon Demoniac's Mantle DND"] = {
28956,
469735,
},
["Summon Demoniac's Bracers DND"] = {
28958,
469736,
},
["Summon Augur's BP DND"] = {
28959,
469677,
},
["Copy of Summon Peddlefeet"] = {
28960,
},
["Plague Slime (Black)"] = {
28987,
},
["Plague Slime (Blue)"] = {
28988,
},
["Plague Slime (Green)"] = {
28989,
},
["Plague Slime (Red)"] = {
28990,
},
["Summon Corpse Scarabs Delay"] = {
28992,
28994,
},
["Elemental Warding"] = {
28996,
},
["Elemental Reach"] = {
28999,
},
["Storm Mastery"] = {
29005,
},
["Summon Mace of Unending Life DND"] = {
29009,
},
["Summon Cloak of Unending Life DND"] = {
29010,
},
["Summon Band of Unending Life DND"] = {
29011,
},
["Summon Scythe of the Unseen Path DND"] = {
29012,
},
["Summon Cloak of the Unseen Path DND"] = {
29013,
},
["Summon Signet of the Unseen Path DND"] = {
29014,
},
["Summon Blade of Vaulted Secrets DND"] = {
29015,
},
["Summon Drape of Vaulted Secrets DND"] = {
29016,
},
["Summon Band of Vaulted Secrets DND"] = {
29017,
},
["Summon Blade of Eternal Justice DND"] = {
29018,
},
["Summon Cape of Eternal Justice DND"] = {
29019,
},
["Summon Ring of Eternal Justice DND"] = {
29020,
},
["Summon Gavel of Infinite Wisdom DND"] = {
29021,
},
["Summon Shroud of Infinite Wisdom DND"] = {
29022,
},
["Summon Ring of Infinite Wisdom DND"] = {
29023,
},
["Summon Dagger of Veiled Shadows DND"] = {
29024,
},
["Summon Cloak of Veiled Shadows DND"] = {
29025,
},
["Summon Band of Veiled Shadows DND"] = {
29026,
},
["Summon Hammer of the Gathering Storm DND"] = {
29027,
},
["Summon Cloak of the Gathering Storm DND"] = {
29028,
},
["Fizzy Energy Drink"] = {
29038,
29039,
29040,
},
["Summon Ring of the Gathering Storm DND"] = {
29030,
},
["Summon Kris of Unspoken Names DND"] = {
29031,
},
["Summon Shroud of Unspoken Names DND"] = {
29032,
},
["Summon Ring of Unspoken Names DND"] = {
29033,
},
["Summon Sickle of Unyielding Strength DND"] = {
29034,
29037,
},
["Summon Drape of Unyielding Strength DND"] = {
29036,
},
["Eye of the Storm"] = {
29062,
},
["Increased Damage 2"] = {
29068,
},
["Increased Undead Damage"] = {
29069,
},
["Weapon Mastery"] = {
29082,
29084,
29086,
29087,
29088,
},
["Increased Armor 200 Devout"] = {
29089,
},
["Increased Armor 200 Dreadmist"] = {
29090,
},
["Increased Armor 200 Magister"] = {
29091,
},
["Increased Armor 200 Valor"] = {
29092,
},
["Increased Armor 200 Lightforge"] = {
29093,
},
["Increased Armor 200 Beaststalker"] = {
29094,
},
["Increased Armor 200 Elements"] = {
29095,
},
["Increased Armor 200 Shadowcraft"] = {
29096,
},
["Increased Armor 200 Wildheart"] = {
29097,
},
["Create Flame of Darnassus"] = {
29099,
},
["Create Flame of Stormwind"] = {
29101,
},
["Create Flame of Ironforge"] = {
29102,
},
["Anub'Rekhan's Aura"] = {
29103,
29104,
},
["Summon Corpse Scarabs (5)"] = {
29105,
},
["Disrupting Shout"] = {
29107,
},
["Kill Web Wrap"] = {
29108,
},
["Summon Enraged Mounts"] = {
29110,
},
["Permafear"] = {
29111,
},
["Champion of the Dawn"] = {
29112,
29113,
1219521,
1219522,
},
["Midsummer Bonfire Bunnies 2"] = {
29114,
},
["Hopeless"] = {
29125,
},
["Maypole Buff"] = {
29127,
},
["Create Flame of Orgrimmar"] = {
29130,
},
["Create Flame of Thunder Bluff"] = {
29132,
},
["Create Flame of The Undercity"] = {
29133,
},
["Gargoyle Stoneform Visual"] = {
29153,
},
["Create iCoke Giftbox Voucher"] = {
29156,
},
["Increased Critical 2 Spells"] = {
29159,
},
["Strong Current"] = {
29171,
},
["Ribbon Pole Channel"] = {
29172,
29531,
},
["Ribbon Pole Ritual Effect"] = {
29173,
},
["Ribbon Dance"] = {
29175,
},
["Teleport to Twin Emps Effect DND"] = {
29181,
},
["Teleport to Twin Emperors"] = {
29182,
},
["Polymorph Immunity"] = {
29183,
},
["Natural Grace"] = {
29187,
},
["Teleport to Final Chamber"] = {
29188,
},
["Healing Grace"] = {
29189,
29191,
},
["Teleport to Final Chamber Effect DND"] = {
29190,
},
["Improved Weapon Totems"] = {
29192,
29193,
},
["Healing Way"] = {
29206,
},
["Copy of Vanish"] = {
29215,
},
["Fiery Festival Brew"] = {
29220,
},
["Immune All"] = {
29230,
},
["Teleport Return"] = {
29231,
},
["Fungal Bloom"] = {
29232,
1325556,
},
["Beast of the Unseen Path"] = {
29233,
},
["Summon Spore"] = {
29234,
370364,
},
["Fire Festival Fortitude"] = {
29235,
},
["Summon Skeletons"] = {
29237,
29252,
29261,
29265,
29270,
},
["Midsummer Merchant - Dwarf Female"] = {
29241,
},
["Midsummer Merchant - Orc Female"] = {
29242,
},
["Festival Flamekeeper - Troll Male"] = {
29243,
},
["Festival Flamekeeper - Tauren Female"] = {
29244,
},
["Festival Flamekeeper - Dwarf Male"] = {
29245,
},
["Festival Flamekeeper - Human Female"] = {
29246,
},
["Sapphiron DND"] = {
29250,
},
["Copy of Summon Skeletons"] = {
29264,
},
["Permanent Feign Death"] = {
29266,
1283684,
368332,
369303,
445187,
460205,
460742,
461163,
470784,
1234842,
1239173,
1288546,
},
["Naxxramas Entry Flag Effect DND"] = {
29294,
},
["Naxxramas Entry Teleport DND"] = {
29295,
},
["Naxxramas Entry Flag Trigger  DND"] = {
29296,
},
["CooldownAll"] = {
29313,
},
["Summon Assistants"] = {
29316,
},
["Sapphiron's Wing Buffet"] = {
29327,
29328,
},
["Summon Sapphiron's Wing Buffet"] = {
29329,
},
["Sapphiron's Wing Buffet Despawn"] = {
29330,
},
["Copy of Dark Desire"] = {
29331,
},
["Despawn Buffet"] = {
29336,
},
["Fire Festival Fury"] = {
29338,
29846,
},
["Create Korea Invitational Prize, Zergling"] = {
29344,
},
["Plague Wave Controller (Slow)"] = {
29351,
},
["Sapphiron Dies"] = {
29357,
},
["Increase Healing 134"] = {
29369,
},
["Despawn Crypt Guards"] = {
29379,
},
["Firebreathing"] = {
29389,
},
["Summon Type A Periodic (4 sec)"] = {
29391,
},
["Summon Type A Periodic (2 sec)"] = {
29392,
},
["Summon Type B Periodic (25 sec)"] = {
29393,
},
["Summon Type B Periodic (20 sec)"] = {
29394,
},
["Summon Type B Periodic (15 sec)"] = {
29398,
},
["Summon Type C Periodic (40 sec)"] = {
29399,
},
["Summon Type C Periodic (35 sec)"] = {
29400,
},
["Summon Type C Periodic (20 sec)"] = {
29401,
},
["Holiday - Breath of Fire Aura (NPC)"] = {
29402,
},
["Summon Type A Periodic (1 sec)"] = {
29409,
},
["Summon Type A Periodic (5 sec)"] = {
29410,
},
["Summon Type B Periodic (10 sec)"] = {
29411,
},
["Summon Type C Periodic (15 sec)"] = {
29412,
},
["Creature Cooldown (10 sec)"] = {
29429,
},
["Creature Cooldown (5 sec)"] = {
29430,
},
["Summon Maexxna Spiderling"] = {
29434,
30076,
},
["Toss Fuel on Bonfire (Activate object effect)"] = {
29437,
},
["Magic Absorption"] = {
29442,
},
["Power of the Scourge"] = {
29468,
1220735,
},
["Resilience of the Scourge"] = {
29474,
},
["Fortitude of the Scourge"] = {
29481,
1220754,
},
["Might of the Scourge"] = {
29482,
1220743,
},
["Flesh Ripper Aggro"] = {
29498,
},
["Teleport Trigger"] = {
29499,
},
["Cancel Mouth Spawns"] = {
29500,
},
["Frost Arrow"] = {
407813,
407821,
407822,
},
["Summon Crypt Guard"] = {
29508,
},
["Attack All (Summoned Only) Trigger"] = {
29509,
},
["Attack All (Summoned Only) Effect"] = {
29510,
},
["Sillithus Flag Click (DND)"] = {
29518,
},
["Silithyst"] = {
29519,
},
["Sillithus Flag Capture Test (DND)"] = {
29530,
},
["Ribbon Pole Channel Effect Trigger"] = {
29532,
},
["Sillithus Flag Drop (DND)"] = {
29533,
},
["Traces of Silithyst"] = {
29534,
1216566,
},
["Boss Fight Reset 1"] = {
29536,
},
["Defensive Tactics"] = {
29559,
29588,
29589,
},
["Jom Gabbar"] = {
29604,
1213367,
},
["Flaming Cannonball"] = {
29625,
},
["Quill Shot"] = {
29634,
},
["Flaming Shell"] = {
29635,
},
["Venom Shot"] = {
29636,
},
["Keeper's Sting"] = {
29637,
},
["Test Ribbon Pole Channel"] = {
29705,
29726,
29727,
},
["Summon Ribbon Pole Critter"] = {
29708,
},
["Test Ribbon Pole Channel Trigger"] = {
29710,
},
["Test RPole Periodic"] = {
29715,
},
["Sillithus Flag Capture"] = {
29785,
},
["Focused Rage"] = {
29787,
415745,
},
["wr"] = {
29820,
},
["Copy of Self Stun - 30 seconds"] = {
29825,
},
["Self Stun (DND)"] = {
29826,
},
["Ice Bolt Prot"] = {
29871,
},
["Unrelenting Side Assault"] = {
29874,
},
["Check Unrelenting Side"] = {
29875,
},
["Sillithus Flag, Alliance, and speed limit (DND)"] = {
29894,
},
["Sillithus Flag, Horde, and speed limit (DND)"] = {
29895,
},
["Guardian of Icecrown Passive"] = {
29897,
},
["Guardian of Icecrown"] = {
29898,
29899,
},
["Clear All Shackels"] = {
29910,
},
["Summon Worm Target"] = {
29937,
},
["Bleed Spice, Missile (DND)"] = {
29945,
},
["Chess Move (DND)"] = {
30012,
},
["Mind Exhaustion Passive"] = {
30025,
},
["Trigger Flight Path"] = {
30058,
30059,
},
["Charge Protection"] = {
30082,
},
["Despawn Summons"] = {
30097,
30228,
},
["Frenzied Dive"] = {
30112,
},
["Plague Wave Controller (Fast)"] = {
30114,
},
["Plague Wave Effect 1"] = {
30116,
},
["Plague Wave Effect 2"] = {
30117,
},
["Plague Wave Effect 3"] = {
30118,
},
["Plague Wave Effect 4"] = {
30119,
},
["Forceful Howl"] = {
30121,
},
["Creature Cooldown - 2(10 sec)"] = {
30133,
},
["Despawn Boss Adds"] = {
30134,
348243,
},
["Create Upperdeck Tabard #1"] = {
30139,
},
["Elemental Devastation"] = {
30160,
30165,
},
["Copy of Rocket, PURPLE"] = {
30163,
},
["ToWoW - Sillithus PvP Flag"] = {
30176,
},
["Create Upperdeck Tabard #2"] = {
30182,
},
["Create Upperdeck Tabard #3"] = {
30185,
},
["Create Upperdeck Tiger Cub"] = {
30186,
},
["Create Upperdeck Hippogryph Hatchling"] = {
30188,
},
["Create Upperdeck Trinket Firework"] = {
30189,
},
["Create Upperdeck Trinket Disguise"] = {
30192,
},
["Create Upperdeck Turtle Mount"] = {
30193,
},
["Teleport Self"] = {
30211,
1292621,
},
["Bleed Spice, Create (DND)"] = {
30227,
},
["Plague Wave"] = {
30243,
},
["Eagle Claw"] = {
30285,
},
["Heightened Senses"] = {
30894,
},
["Increased Spell Hit Chance"] = {
30440,
},
["Bleed Spice, Check"] = {
30660,
},
["Bleed Spice, Missile cluster (DND)"] = {
30676,
},
["Bleed Spice, Create cluster N (DND)"] = {
30677,
},
["Bleed Spice, Create cluster E (DND)"] = {
30684,
},
["Bleed Spice, Create cluster W (DND)"] = {
30685,
},
["Worm Sweep"] = {
30732,
},
["Cenarion Favor"] = {
30754,
},
["aedm"] = {
30758,
},
["Attack Power 40 - Valor"] = {
30770,
},
["Attack Power 40 - Shadowcraft"] = {
30771,
},
["Attack Power 40 - Beaststalker"] = {
30772,
},
["Attack Power 40 - Lightforge"] = {
30775,
},
["Unleashed Rage"] = {
30802,
30803,
30804,
30805,
30806,
30807,
30808,
30809,
30810,
30811,
},
["Mental Quickness"] = {
30812,
},
["Elemental Shields"] = {
30861,
30862,
30863,
},
["Focused Mind"] = {
30864,
30865,
30866,
},
["Nature's Blessing"] = {
30867,
30868,
30869,
30870,
30871,
},
["Permanent Area Damage 50k"] = {
30879,
},
["Tower Capture Test (DND)"] = {
30882,
},
["Sleight of Hand"] = {
30892,
},
["Deadliness"] = {
30902,
},
["Weapon Expertise"] = {
30919,
},
["Silithyst Cap Reward"] = {
31247,
},
["Self Stun - 1 second, no visual"] = {
31248,
},
["Deadly Swiftness"] = {
31255,
},
["Spirit Particles (red, big)"] = {
31309,
},
["Make Player Summon Boss"] = {
31313,
},
["Summon Boss"] = {
31315,
},
["Summon Boss Buff"] = {
31316,
},
["Explode the Spice"] = {
31362,
},
["Spice Shockwave"] = {
31363,
},
["RAF"] = {
31366,
},
["Worm Blast"] = {
31378,
},
["Honor Points Branch, 1-60"] = {
31400,
},
["Honor Points +25"] = {
31415,
},
["Honor Points +41"] = {
31416,
},
["Honor Points +69"] = {
31417,
},
["Honor Points +114"] = {
31418,
},
["Honor Points +189"] = {
31419,
},
["Honor Points +199"] = {
31420,
},
["Copy of Mana Surge"] = {
31466,
},
["Summon Mortar Target"] = {
31557,
},
["Trigger Sandworm Mortar"] = {
31562,
},
["Trigger Sandworm Mortar NOW"] = {
31563,
},
["I can't drive 55"] = {
31565,
},
["Netherwalk"] = {
31599,
},
["Netherwalk, Port to Strathholme"] = {
31605,
},
["Summon Nightmare"] = {
31725,
},
["Summon Holy Mount Visual"] = {
31726,
},
["Spirit Particles, big"] = {
31748,
},
["Guard Slip'kik Trigger"] = {
31770,
},
["Buff"] = {
31817,
},
["Lordaeron's Blessing Effect (DND)"] = {
31906,
},
["Tower Capture (DND)"] = {
31929,
},
["Spirit Particles (red, super big) (DND)"] = {
31951,
},
["Spirit Particles, super big (DND)"] = {
31954,
},
["(TXT) ToWoW - Tower Kill Credit (DND)"] = {
32061,
},
["Apprentice Riding"] = {
33388,
33389,
},
["Journeyman Riding"] = {
33391,
33392,
},
["Aspect of the Viper"] = {
415718,
},
["Shadowfiend"] = {
402843,
},
["Prayer of Mending"] = {
41637,
402832,
},
["Squashling"] = {
42596,
},
["Idle"] = {
43680,
219003,
},
["Inactive"] = {
43681,
219004,
},
["You're a Zombie!"] = {
43869,
},
["You're a ...! (Effects1)"] = {
43945,
},
["Bite!"] = {
43948,
},
["Lurch!"] = {
43949,
55743,
},
["Retch!"] = {
43950,
48318,
51230,
},
["You're Infected!"] = {
43958,
1327082,
},
["Wretched!"] = {
43963,
},
["Infect!"] = {
43974,
48953,
},
["You're a ...! (Effects2)"] = {
44305,
},
["Zombie Explosion!"] = {
44426,
56528,
},
["You're Re-infected!"] = {
45320,
},
["Ride Vehicle Hardcoded"] = {
46598,
},
["You're a...! (NPC)"] = {
47913,
55720,
55721,
55722,
55723,
55724,
55725,
55726,
55727,
},
["Hot Streak"] = {
48108,
401724,
},
["Find Zombie"] = {
48199,
},
["Zombie Spawn"] = {
50015,
56787,
},
["Righteous Purge"] = {
50146,
},
["Cure Nearby Units"] = {
50817,
},
["ZP - Retch! (Bunny Aura)"] = {
51241,
},
["ZP - Retch! (Bunny)"] = {
51242,
},
["The Art of War"] = {
53489,
415706,
426157,
},
["Sacred Shield"] = {
415703,
},
["Infusion of Light"] = {
426065,
426179,
437063,
437877,
},
["You're a ...! (Effects4)"] = {
54059,
},
["You're a ...! (Effects5)"] = {
54145,
},
["You're a ...! (Effects6)"] = {
54147,
},
["You're a ...! (Effects7)"] = {
54162,
},
["Wretched! IsIn Fog Checker"] = {
56543,
},
["Beckoning Groan"] = {
56560,
},
["Beckoned"] = {
56608,
},
["Wretched, Infect."] = {
56781,
},
["Wretched Zombie Healer"] = {
57523,
},
["Lurch! Immunity Effect"] = {
57526,
},
["Mangle!"] = {
57596,
},
["Zombie Dies"] = {
61454,
},
["ZP - Effects - Dispel Mechanics (DND)"] = {
61473,
},
["Learn a Second Talent Specialization"] = {
63624,
},
["Activate Secondary Spec"] = {
63644,
},
["Activate Primary Spec"] = {
63645,
},
["Totemic Wrath"] = {
77746,
77747,
},
["Elemental Resistance Totem"] = {
79429,
},
["Horde"] = {
81744,
},
["Alliance"] = {
81748,
1263809,
},
["Mount Speed Mod: Standard Ground Mount"] = {
86457,
},
["Mount Speed Mod: Epic Ground Mount"] = {
86458,
},
["PvP Rules Enabled (HARDCODED)"] = {
134735,
},
["Summon Random Favorite Mount"] = {
150544,
},
["Hologram-ify"] = {
155059,
},
["Refreshment"] = {
167152,
},
["Lap Sits"] = {
183260,
183261,
},
["General Trigger 4 to Self"] = {
240334,
},
["General Trigger 5 to Self"] = {
240338,
},
["Summon Random Favorite Pet"] = {
243819,
},
["Submerged"] = {
258096,
},
["General Trigger 6 to Self"] = {
261490,
},
["BlizzCon Exhaustion"] = {
285224,
},
["Horde Flag"] = {
301089,
},
["Alliance Flag"] = {
301091,
},
["Recently Dropped Flag"] = {
301100,
301101,
1255229,
},
["Winds of Wisdom"] = {
335924,
},
["Teleport to Light's Hope"] = {
345918,
},
["No Man's Land"] = {
345919,
1233028,
1275832,
1275865,
},
["Just Pretend"] = {
346285,
},
["Reset Sapphiron Event"] = {
347065,
},
["Reset Faerlina Adds"] = {
347551,
},
["Reset Razuvious Adds"] = {
347564,
},
["Call for Help"] = {
348021,
},
["Grobbulus Killed - Cleanup"] = {
348023,
},
["Combat Pulse"] = {
348180,
441335,
444515,
448956,
461437,
465323,
465849,
1222848,
1224702,
1227692,
1232795,
1290130,
},
["Pet Teleport Check"] = {
348232,
},
["Razuvious Aggro Understudies"] = {
348234,
},
["Leash"] = {
348244,
},
["Holiday - Scourge Invasion,  Despawn Summoners"] = {
348406,
},
["Plague Wave 1"] = {
348795,
},
["Plague Wave 2"] = {
348804,
},
["Plague Wave 3"] = {
348806,
},
["Plague Wave 4"] = {
348807,
},
["Supercharged Chronoboon Displacer"] = {
349981,
},
["Sayge's Dark Fortune"] = {
353694,
},
["Adventure Awaits"] = {
362859,
},
["Volcanic Unrest"] = {
363731,
460060,
},
["Broodmother's Wrath"] = {
363757,
},
["Soul of Iron"] = {
364001,
364265,
364268,
364282,
364487,
364765,
364766,
},
["Burst of Experience"] = {
364043,
364060,
364061,
364062,
364063,
364064,
365762,
1217679,
1217680,
},
["Never Known Defeat"] = {
364090,
},
["Survivor of the Firelord"] = {
364095,
},
["Relentless Dead"] = {
364105,
364106,
364107,
364108,
},
["Mirror Name"] = {
364204,
1217376,
1217382,
},
["Blessing of Theradras"] = {
364207,
364208,
364212,
364214,
364216,
},
["Tarnished Soul"] = {
364226,
364227,
364228,
},
["Survivor of the Shadow Flame"] = {
364339,
},
["Survivor of the Old God"] = {
364340,
},
["Survivor of the Damned"] = {
364341,
},
["Brand of Shadow Flame"] = {
364455,
},
["Perished at Level"] = {
364456,
},
["Teleport to Onyxia's Lair"] = {
364558,
},
["THIEF!"] = {
364658,
},
["Transparent"] = {
364709,
369371,
433805,
},
["Summon Core Hound"] = {
364727,
364878,
461131,
},
["Share Health"] = {
364784,
364785,
364786,
364787,
364792,
1215554,
1215555,
1215557,
1215558,
1215559,
},
["Call Meteor"] = {
365123,
1238788,
},
["Summon Onyxian Warder"] = {
364849,
},
["Teleport Spawn VFX"] = {
364884,
},
["Electrostatic Discharge"] = {
366643,
},
["[DNT] Tower Capture - Honor Cooldown (24 Hours)"] = {
366403,
},
["Greater Mender's Potion"] = {
366567,
},
["Soulflayer's Fervor"] = {
366586,
366587,
366588,
366590,
366591,
},
["Teach Summon Incubus"] = {
366815,
},
["Unlit Torch"] = {
367058,
},
["Fire"] = {
367060,
474570,
},
["Ruby Essence"] = {
367063,
},
["Emerald Essence"] = {
367064,
},
["Azure Essence"] = {
367065,
},
["Obsidian Essence"] = {
367066,
},
["Bronze Essence"] = {
367067,
467005,
},
["Torch Toss (land)"] = {
367068,
1294314,
},
["Create Artifact"] = {
367069,
},
["Chromatic Essence"] = {
367179,
367187,
367955,
},
["Tactical Charge"] = {
367369,
367383,
367418,
},
["Faulty Wiring"] = {
368087,
368134,
},
["Hiding Behind Ice"] = {
367671,
369532,
369533,
},
["Frost Bomb"] = {
367681,
367700,
438725,
},
["Copy Ranged Weapon"] = {
367829,
367832,
},
["Corrupted Shot"] = {
367883,
367889,
368288,
},
["Copy Melee Weapon"] = {
367921,
367922,
},
["Corrupted Slam"] = {
367927,
367928,
368129,
446372,
446373,
446376,
},
["Destroy Unstable Chromatic Egg"] = {
367968,
},
["Tactical Flurry"] = {
368007,
},
["Corrupted Coil"] = {
368209,
368215,
},
["Shadowrush"] = {
368226,
},
["Corrupted Weapon"] = {
368228,
368632,
},
["Obsidian Fury"] = {
368371,
},
["Teleport to Blackwing Lair"] = {
368418,
368420,
},
["Brand of Shadow"] = {
368515,
},
["Brand of Flame"] = {
368521,
},
["Holy Bolt"] = {
368623,
368626,
},
["Chromatic Shield"] = {
368659,
},
["[DNT] Permanent Feign Death"] = {
368708,
446593,
},
["[DNT] Firemaw Cosmetic Electricity"] = {
368713,
},
["AEDM"] = {
368940,
},
["BWL - Double Dragons - Force Player to Kill Dragons"] = {
369298,
},
["Uber Invis"] = {
369378,
370091,
370092,
370093,
371054,
371060,
1248956,
},
["Favor of Nozdormu"] = {
369481,
369484,
},
["[DNT] Adventure Awaits"] = {
369525,
},
["Touch of Madness"] = {
369982,
},
["Visions of Madness"] = {
370101,
},
["Real Clone"] = {
370146,
},
["Summon Eye of C'Thun"] = {
370171,
370172,
370175,
},
["Summon Claw Tentacles"] = {
370180,
370181,
370182,
371046,
},
["Summon Giant Claw Tentacles"] = {
370190,
370191,
370192,
371048,
},
["Lesser Deathstone"] = {
370273,
},
["Undying Vanquisher"] = {
370287,
},
["Greater Deathstone"] = {
370309,
},
["Bonus Difficulty - Friendly (Green)"] = {
370290,
},
["Bonus Difficulty - Honored (Blue)"] = {
370293,
},
["Bonus Difficulty - Revered (Purple)"] = {
370294,
},
["Bonus Difficulty - Exalted (Red)"] = {
370295,
},
["Deathstone Powers"] = {
370296,
},
["Fungal Spore Cluster"] = {
370406,
},
["Mask of Death"] = {
370427,
370431,
370434,
370435,
370863,
370864,
},
["Gooped"] = {
370439,
},
["Naxxramas"] = {
370444,
},
["Skeletal Artifact"] = {
370490,
370544,
370548,
370550,
370552,
},
["Glyph of Madness"] = {
370496,
},
["Glyph of Darkness"] = {
370497,
},
["Glyph of Chaos"] = {
370498,
},
["Glyph of the Void"] = {
370507,
},
["Pet"] = {
370513,
370515,
},
["[DNT] Update Bonus Difficulty"] = {
370514,
458833,
},
["[DNT] Bonus Boss Difficulty"] = {
370520,
383895,
},
["[DNT] Teleport to AQ40"] = {
370538,
},
["[DNT] Teleport to Naxxramas"] = {
370541,
},
["Corrupted Whetstone"] = {
370578,
370579,
},
["Summon Skeletal Steed"] = {
370637,
381598,
},
["Skeletal Hitching Post"] = {
370654,
},
["Vanquisher"] = {
370759,
370785,
},
["Thaddius' Lightning Bolts"] = {
370834,
},
["Summon Spider"] = {
370903,
},
["Dread Stalker"] = {
370905,
},
["Summon Essence of C'Thun"] = {
370909,
1239038,
1239077,
1239090,
},
["Summon Illusory Claw Tentacles"] = {
371075,
371076,
371077,
371078,
},
["Summon Illusory Eye Tentacles"] = {
371081,
371082,
371084,
371100,
},
["Summon Illusory Giant Claw Tentacles"] = {
371102,
371104,
371105,
371106,
},
["[DNT] Transform to Small Portal"] = {
371626,
},
["[DNT] Transform to Giant Portal"] = {
371627,
},
["[DNT] Transform to Claw"] = {
371628,
},
["[DNT] Transform to Eye"] = {
371629,
},
["[DNT] Transform to Giant Claw"] = {
371630,
},
["Quick Sand"] = {
371656,
371740,
},
["[DNT] Force Facing Channel"] = {
372376,
},
["[DNT] S02: AQ40 - Bonus Difficulty - Encounter Defeated Message"] = {
373358,
},
["[DNT] Bonus Boss Difficulty Update"] = {
384121,
},
["Changing Talents"] = {
384255,
},
["Bracers of Redirection"] = {
398061,
},
["Quick Draw"] = {
398196,
},
["Storm of Swords"] = {
398198,
},
["Hubris Tunic"] = {
398199,
},
["Runecarve Bracer - Minor Deflect"] = {
398538,
},
["Runecarving"] = {
398603,
},
[" Runecarving"] = {
398604,
},
["Runecarving Test - Crippling Poison"] = {
398609,
},
["S03 - Runecarving Test - Sharpen Helm - Critical"] = {
399699,
},
["Chest Rune Ability"] = {
399954,
},
["Deadly Brew"] = {
399965,
399969,
433521,
},
["Legs Rune Ability"] = {
399966,
},
["Hands Rune Ability"] = {
399967,
},
["Envenom"] = {
399968,
},
["Shadowstrike"] = {
399985,
400031,
},
["Shuriken Toss"] = {
399986,
400032,
},
["Between the Eyes"] = {
400009,
400033,
},
["Blade Dance"] = {
400012,
400038,
457351,
1228331,
1228369,
1228370,
1228371,
},
["Just a Flesh Wound"] = {
400014,
400039,
1217711,
},
["Rolling with the Punches"] = {
400015,
400016,
400040,
},
["Cheating Death"] = {
400024,
},
["Shadowstep"] = {
400029,
1271753,
400037,
406722,
406754,
1231386,
},
["Engrave Pants - Shadowstep"] = {
400104,
},
["Missile Barrage"] = {
400588,
401736,
},
["Arcane Barrage"] = {
401719,
},
["Overheat"] = {
400615,
401737,
436695,
436741,
},
["Heating Up"] = {
460878,
},
["Ice Lance"] = {
401732,
},
["Fingers of Frost"] = {
401741,
},
["Rapid Regeneration"] = {
1260270,
},
["Rewind Time"] = {
401734,
},
["Engrave Pants - Cutty's Rune"] = {
401488,
},
["Cutty - Trade Letter for Rune"] = {
401495,
},
["Frostfire Bolt"] = {
401735,
},
["Living Flame"] = {
401559,
401744,
},
["Translate Spell Notes"] = {
401683,
401684,
401699,
433780,
438938,
},
["Advanced Warding"] = {
401726,
},
["Near Buried Cache"] = {
401798,
416297,
417410,
418598,
421423,
},
["Binding Heal"] = {
402837,
},
["Circle of Healing"] = {
402842,
},
["Shadow Word: Death"] = {
402833,
},
["Shared Pain"] = {
401969,
402838,
},
["Soul Warding"] = {
402000,
402834,
},
["Pain Suppression"] = {
402839,
},
["Cut-throat Ambush"] = {
402069,
},
["Penance"] = {
402844,
},
["Vampiric Touch"] = {
402841,
},
["Eye of the Void"] = {
402846,
},
["Homunculi"] = {
402836,
},
["Engrave Pants - Shadowfiend"] = {
402861,
},
["Flagellation"] = {
402877,
403344,
},
["Raging Blow"] = {
402911,
425429,
},
["Enraged Regeneration"] = {
402913,
403359,
},
["Precise Timing"] = {
402922,
415744,
},
["Victory Rush"] = {
402927,
403434,
},
["Victorious State (DND)"] = {
402974,
},
["Victorious"] = {
402975,
},
["Endless Rage"] = {
403218,
403349,
},
["Furious Thunder"] = {
403219,
403356,
},
["Meathook"] = {
403231,
403233,
403436,
445558,
466841,
1325975,
},
["Heroic Shot"] = {
403332,
},
["Intervene"] = {
403437,
},
["Engrave Pants - Commanding Shout"] = {
403446,
},
["Haunt"] = {
403858,
},
["Improved Drains"] = {
403511,
},
["Chaos Bolt"] = {
403630,
403860,
},
["Lake of Fire"] = {
403666,
403872,
},
["Master Channeler"] = {
403668,
403868,
},
["Metamorphosis"] = {
403789,
403816,
403873,
},
["Menace"] = {
403828,
442226,
442233,
1219475,
},
["Aqua Strike"] = {
404000,
},
["Underwater Pressure"] = {
405092,
},
["Duel The Swordsman"] = {
405303,
436620,
},
["Elwynn - Defeated Wandering Swordsman"] = {
405322,
},
["Elwynn - Wandering Swordsman Reward"] = {
405325,
},
["Greater Ice Barrier"] = {
405663,
},
["Riptide Bubbles"] = {
405695,
405717,
},
["Whirlpool"] = {
405951,
},
["Viktoria Woods - Trade Kobold Head For Rune Fragment"] = {
406112,
},
["Viktoria Woods - Trade Murloc Head For Rune Fragment"] = {
406113,
},
["Viktoria Woods - Trade Gnoll Head For Rune Fragment"] = {
406116,
},
["Animated Lobster Molt"] = {
406634,
},
["Fight Stuart"] = {
406662,
},
["Liv Bradford - Give Warrior Rune"] = {
406731,
},
["Aqua Shell"] = {
406970,
406973,
414370,
},
["Unstable Bubble"] = {
406992,
},
["Exposed"] = {
407025,
},
["Triple Chomp"] = {
407077,
407085,
448575,
448576,
},
["Crunch Armor"] = {
407095,
},
["Learn Runes"] = {
407102,
},
["Polymorphed Apprentice - Give Notes"] = {
407264,
},
["[DNT] Player is in Soboz Trigger"] = {
407610,
},
["Hammer of the Righteous"] = {
409922,
},
["Hand of Reckoning"] = {
409911,
},
["Divine Storm"] = {
407778,
409924,
},
["Avenging Wrath"] = {
409934,
436430,
},
["Aku'mai's Rage"] = {
407791,
},
["Triple Puncture"] = {
407794,
430723,
},
["Inspiration Exemplar"] = {
409936,
},
["Wild Strikes"] = {
407975,
407977,
409805,
433107,
},
["Savage Roar"] = {
407988,
407989,
409819,
},
["Primal Bite"] = {
407995,
1238069,
1238070,
1238073,
},
["Blackfathom Elite Spawner"] = {
408013,
},
["Spawn Blackfathom Elite"] = {
408014,
},
["Survival Instincts"] = {
408024,
408025,
409809,
},
["Damien Kane - Trade Souls for Rune"] = {
408035,
},
["Wild Growth"] = {
409810,
},
["Lifebloom"] = {
409824,
},
["Nourish"] = {
409830,
},
["Eclipse"] = {
409813,
1286115,
},
["Dreamstate"] = {
408261,
409831,
437132,
},
["Nature's Fury"] = {
408307,
409826,
466435,
},
["Grace of Elune"] = {
408309,
},
["Maelstrom Weapon"] = {
408505,
409946,
},
["Maelstrom Ready!"] = {
408501,
},
["Lava Lash"] = {
409953,
},
["Water Shield"] = {
409941,
},
["Shield Mastery"] = {
408524,
408525,
409943,
415596,
426980,
426981,
427069,
1227155,
},
["Way of Earth"] = {
409955,
},
["Spirit of the Alpha"] = {
409951,
},
["Waylay"] = {
408699,
408700,
415725,
},
["Warlock Trainers - Identify Acolyte Artifact"] = {
408752,
},
["Elwynn - Dead Acolyte - Give Clues"] = {
408793,
},
["Gakin - Rune Reward"] = {
408802,
},
["Inspired"] = {
408828,
},
["Near Ritual Stone"] = {
408889,
},
["Building Inspiration"] = {
408953,
},
["Annihilation"] = {
409073,
409075,
},
["Pain and Suffering"] = {
413251,
415481,
},
["Tanking Elite"] = {
409214,
409215,
},
["Fan of Knives"] = {
409239,
409240,
415457,
426570,
436608,
1231094,
},
["Strength of Soul"] = {
409317,
415739,
415740,
},
["Ancestral Guidance"] = {
409944,
},
["Beast Mastery"] = {
409368,
409962,
},
["Kill Command"] = {
409379,
409396,
409418,
},
["Master Marksman"] = {
409428,
409958,
},
["Chimera Shot"] = {
409976,
},
["Kill Shot"] = {
409593,
409974,
415720,
1218178,
1218240,
},
["Fury of Stormrage"] = {
409832,
414799,
461254,
},
["Beacon of Light"] = {
409906,
},
["Inspiration (Judgement)"] = {
409918,
},
["Divine Light"] = {
409925,
458860,
},
["Aura Mastery"] = {
409932,
415756,
},
["Avenger's Shield"] = {
409933,
},
["Hand of Sacrifice"] = {
409935,
},
["Overload"] = {
409945,
},
["Steady Shot"] = {
409957,
437123,
},
["Cobra Slayer"] = {
409960,
458393,
},
["Summon Spirit"] = {
409963,
},
["Trap Launcher"] = {
409968,
},
["Lone Wolf"] = {
409979,
415370,
415372,
1310684,
},
["Force Player Cast Delayed Banish"] = {
409988,
},
["Engrave Pants - Aura Mastery"] = {
410005,
},
["Engrave Gloves - Lava Lash"] = {
410104,
},
["Skull Bash"] = {
410176,
414621,
415759,
},
["Liv Bradford - Give Paladin Rune"] = {
410262,
},
["Purified Wounded Adventurer"] = {
410272,
},
["Wounded Adventurer - Give Paladin Rune"] = {
410275,
},
["Tease"] = {
410412,
1219355,
},
["Duel to the Death"] = {
410657,
},
["Banish Spirit"] = {
410659,
},
["Delayed Banish"] = {
410662,
},
["Ada Gelhardt - Give Note"] = {
410718,
},
["Fight Ada Gelhardt"] = {
410738,
},
["Ada Gelhardt - Give Rewards"] = {
410829,
},
["Sanctified Area"] = {
410881,
},
["Meditation on the Light"] = {
410935,
417858,
},
["Meditation on the Void"] = {
410970,
},
["Survival of the Fittest"] = {
411115,
411124,
415709,
},
["[DNT] Player is in Mokwa Trigger"] = {
411173,
},
["Track Mokwa (First)"] = {
411249,
},
["Track Mokwa (Second)"] = {
411263,
},
["Track Mokwa (Third)"] = {
411272,
},
["Replace Stand with Swim"] = {
411583,
},
["Tame Prairie Dog"] = {
411608,
},
["Rune of Carve - Give Rune"] = {
411777,
},
["Reveal Poacher"] = {
411961,
416825,
418767,
421058,
},
["Shadow Crash"] = {
412040,
426200,
426415,
426501,
},
["Crimson Tempest"] = {
412096,
436611,
},
["Collect Blasting Supplies"] = {
412278,
},
["Burnout"] = {
415460,
},
["Spell Power"] = {
415459,
},
["Collect Pinecone"] = {
412365,
},
["Mass Regeneration"] = {
415467,
},
["Gladiator Stance"] = {
412513,
415598,
},
["Spellfrost Bolt"] = {
415734,
},
["Anti Fear Clip Root"] = {
412570,
},
["Deep Wound"] = {
412609,
412613,
},
["Everlasting Affliction"] = {
412689,
415604,
},
["Demonic Tactics"] = {
412727,
415605,
1243030,
},
["Demonic Knowledge"] = {
412732,
412735,
415749,
1243120,
},
["Fire and Brimstone"] = {
412751,
},
["Metamorphosis : Demon Charge"] = {
412783,
},
["Metamorphosis : Demonic Howl"] = {
412784,
},
["Demon Charge"] = {
412788,
},
["Demonic Howl"] = {
412789,
},
["Infernal Strike"] = {
412790,
},
["Dance of the Wicked"] = {
412800,
415751,
},
["Serendipity"] = {
413248,
415737,
},
["Mind Sear"] = {
415738,
},
["War Machine"] = {
413301,
},
["Blood Surge"] = {
413380,
413399,
415743,
},
["Single-Minded Fury"] = {
413404,
415599,
430472,
},
["Gladiator Stance Passive"] = {
413476,
},
["Gladiator Stance Shield Passive"] = {
413479,
},
["Degreelessness Mode"] = {
413548,
},
["Path of Arthas"] = {
413685,
},
["[DNT] Teleport to Ragefire Chasm"] = {
414119,
},
["[DNT] Teleport to Wailing Caverns"] = {
414120,
},
["[DNT] Teleport to Deadmines"] = {
414121,
},
["[DNT] Teleport to Shadowfang Keep"] = {
414122,
},
["[DNT] Teleport to Stockades"] = {
414123,
},
["[DNT] Teleport to Blackfathom Deeps"] = {
414124,
},
["Gift of the Earthmother"] = {
414673,
},
["Living Seed"] = {
414677,
415761,
},
["Sunfire"] = {
414692,
414696,
414700,
},
["Elune's Fires"] = {
414719,
415762,
},
["Summon Nature Spirit"] = {
414723,
},
["Corrupted Lightning Shield Totem"] = {
414782,
},
["Corrupted Molten Fury Totem"] = {
414786,
},
["Attuned"] = {
414824,
1285995,
1285996,
1285997,
},
["Ursine Rage"] = {
414827,
},
["Lightning Strike From Sky VFX"] = {
414887,
470614,
},
["Corrupted Molten Fury"] = {
1238584,
},
["Feral Charge (Cat)"] = {
414924,
},
["Summon Blooming Satyrweed"] = {
414952,
},
["[DNT] Lunar Stone Stalker Aura"] = {
415013,
},
["[DNT] Lunar Stone Stalker Remove Aura"] = {
415018,
},
["Collect Galvanic Icon"] = {
415019,
},
["Summon Lunar Stone Chest"] = {
415028,
},
["Guarded by the Light"] = {
415059,
415755,
},
["Coherence"] = {
416081,
},
["Vateya Timberhoof - Trade Quilboar Head For Rune Fragment"] = {
415112,
},
["Vateya Timberhoof - Trade Harpy Head For Rune Fragment"] = {
415113,
},
["Mental Dexterity"] = {
415713,
},
["Burn"] = {
415231,
415768,
1227177,
},
["Healing Rain"] = {
415714,
},
["Flanking Strike"] = {
415320,
415326,
415327,
425757,
},
["Melee Specialist"] = {
415352,
415723,
},
["Raptor Fury"] = {
415358,
415362,
415822,
},
["Sniper Training"] = {
415399,
415818,
453165,
},
["Sniper's Aim"] = {
415401,
},
["Rapid Killing"] = {
415405,
415407,
415817,
},
["Lock and Load"] = {
415413,
415414,
415719,
468689,
},
["Catlike Reflexes"] = {
415428,
415717,
},
["Hunter Pet Scaling"] = {
415429,
},
["Waist Rune Ability"] = {
415449,
},
["Feet Rune Ability"] = {
415450,
},
["Improved Swipe"] = {
415452,
439510,
},
["Greater Ghost Wolf"] = {
415813,
425341,
},
["Wyvern Strike"] = {
415816,
458436,
458479,
458481,
458482,
},
["Vahi Bonesplitter - Trade Centaur Head For Rune Fragment"] = {
415988,
},
["Engrave Belt - Aspect of the Viper"] = {
416084,
},
["Engrave Belt - Kill Shot"] = {
416087,
},
["Water Elemental Scaling"] = {
416116,
},
["Shadowfiend Scaling"] = {
416153,
},
["Ba'so - Trade Letter for Rune"] = {
416186,
},
["Warlock Pet Scaling"] = {
416189,
},
["Tim's Test Flight Aura 2"] = {
416221,
},
["Tim's Test Flight Aura 1"] = {
416262,
},
["Orgrimmar Chest Ambush"] = {
416278,
},
["[DNT] Player is in Raluk Trigger"] = {
416441,
},
["Track Raluk (Third)"] = {
416505,
},
["Track Raluk (Second)"] = {
416553,
},
["Track Raluk (First)"] = {
416768,
},
["Tame Adder"] = {
416837,
},
["King of the Jungle"] = {
417046,
424762,
},
["Natural Reaction"] = {
417051,
417053,
},
["Gale Winds"] = {
417135,
431450,
},
["Efflorescence"] = {
417149,
431466,
},
["Starsurge"] = {
424715,
},
["Renewal"] = {
417159,
},
["Summon Serpent Loa"] = {
417202,
},
["Trace Ta'zo Mural"] = {
417293,
},
["Meditation on the Loa"] = {
417316,
},
["Helm Rune Ability"] = {
417345,
},
["Bracer Rune Ability"] = {
417346,
},
["Cloak Rune Ability"] = {
417347,
},
["Shoulder Rune Ability"] = {
417348,
},
["Thrash (Cat)"] = {
417437,
417448,
417450,
417453,
},
["Thrash (Bear)"] = {
417440,
417441,
},
["Near Death Experience"] = {
417463,
},
["Jamie - Trade Letter for Rune"] = {
417750,
},
["Emberglow Vision"] = {
417803,
},
["Dorac Graves - Trade Gnoll Head For Rune Fragment"] = {
418017,
},
["Dorac Graves - Trade Murloc Head For Rune Fragment"] = {
418018,
},
["Dorac Graves - Trade Bat Head For Rune Fragment"] = {
418019,
},
["Junni Steelpass - Trade Heart For Rune Fragment"] = {
418138,
},
["Junni Steelpass - Trade Head For Rune Fragment"] = {
418139,
},
["Junni Steelpass - Trade Paw For Rune Fragment"] = {
418140,
},
["Tame Rabbit"] = {
418232,
},
["Polymorphed Alchemist - Give Notes"] = {
418358,
},
["Meditation on Undeath"] = {
418459,
},
["Chill of the Grave"] = {
418460,
418548,
},
["[DNT] Player is in Jorul Trigger"] = {
418481,
},
["Track Jorul (First)"] = {
418483,
},
["Track Jorul (Second)"] = {
418486,
},
["Track Jorul (Third)"] = {
418487,
},
["Deep Rend"] = {
418506,
425894,
},
["Primal Bloodthirst"] = {
418508,
437716,
},
["Moa'kin Band"] = {
418510,
},
["Blackrat - Trade Letter for Rune"] = {
418545,
},
["Tirisfal - Dead Acolyte - Give Clues"] = {
418641,
},
["String of Ears"] = {
419126,
437799,
},
["Meditation on Elune"] = {
419307,
},
["Moonwell's Blessing"] = {
419308,
},
["Duel to the Death Win Checker"] = {
419427,
},
["Spawn Murloc"] = {
419649,
},
["Teleport Players"] = {
419652,
452185,
},
["Corrupted Totem"] = {
420355,
},
["Empty Snapjaw Nest - Give Rune"] = {
420484,
},
["Adventure Admission"] = {
420576,
},
["Give Horde Warbanner"] = {
420657,
},
["Destroy Alliance Warbanner"] = {
420673,
},
["Northwatch Warbanner Trap"] = {
420687,
},
["Hungry Gargoyle Statue - Give Rune"] = {
420711,
},
["Delwynna - Trade Owl Head For Rune Fragment"] = {
420725,
},
["Delwynna - Trade Tiger Head For Rune Fragment"] = {
420728,
},
["Delwynna - Trade Spider Head For Rune Fragment"] = {
420729,
},
["Altar of Thorns"] = {
420744,
},
["Altar of Thorns - Give Rune"] = {
420749,
},
["Dreamform"] = {
420758,
},
["Tempest Icon Fire Dummy"] = {
420803,
},
["Tempest Icon Nature Dummy"] = {
420804,
},
["Tempest Icon Frost Dummy"] = {
420805,
},
["Mirage"] = {
1305356,
},
["Hunter/Priest Epic Anti-Cheat Teleport Targeting"] = {
420855,
},
["Hunter/Priest Epic Anti-Cheat Teleport Effect"] = {
420862,
},
["Dream Copy"] = {
420868,
420872,
420873,
420990,
420993,
},
["Powder Keg Explosion"] = {
420901,
},
["Transform into Nightmare"] = {
421023,
},
["No Steps Puzzle Aura"] = {
421041,
},
["Path of No Steps - Give Rune"] = {
421096,
},
["[DNT] Player is in Wishing Well Trigger"] = {
421188,
},
["Heretic Altar - Give Rune"] = {
421242,
},
["[DNT] Player is in Mowgh Trigger"] = {
421289,
},
["Track Mowgh (Third)"] = {
421299,
},
["Track Mowgh (Second)"] = {
421303,
},
["Track Mowgh (First)"] = {
421304,
},
["Tame Deer"] = {
421312,
},
["Resurrect Demon"] = {
421338,
},
["Escape Rope"] = {
421352,
449012,
449013,
463010,
463011,
463012,
463013,
1221793,
},
["Skull Thump"] = {
421476,
},
["Libram of Blessings Spam Prevention Dummy"] = {
421513,
},
["Libram of Justice Stun Dummy"] = {
421545,
},
["Young Threshadon - Give Rune"] = {
421600,
},
["Young Threshadon - Give Rune Visual"] = {
421609,
},
["Young Reef Crawler- Give Rune"] = {
422268,
422269,
},
["Westfall Farmland"] = {
422350,
},
["Idol of the Deep - Summon Horror"] = {
422390,
},
["Malfunctioning"] = {
422410,
},
["Coyote Den - Summon Coyote"] = {
422487,
},
["Sun's Blessing"] = {
422498,
},
["Back to Work!"] = {
422549,
},
["Back to Work Timeout"] = {
422563,
},
["Escape Plan"] = {
422598,
},
["Escape Plan Melee Effect"] = {
422600,
},
["Attempt to Flee"] = {
422609,
},
["Defias Scout - Flee - Marked"] = {
422612,
},
["Defias Scout - Flee"] = {
422613,
},
["Coward!"] = {
422978,
},
["Spawn Emissary"] = {
423144,
},
["[DNT] Teleport to Lorgus Jett in Blackfathom Deeps"] = {
423168,
},
["Power of the Moon"] = {
423191,
},
["Power of the Emerald Dream"] = {
423192,
},
["Power of the Wild"] = {
423194,
},
["Tim's Test Invis"] = {
423434,
},
["Tim's Test Invis Detection"] = {
423435,
},
["Orb Shatter"] = {
423561,
},
["Sleep - Dream Phase"] = {
423592,
},
["Tame Wyvern"] = {
423646,
},
["Give Extra Wyvern Wand"] = {
423785,
},
["Give Extra Rune"] = {
423786,
424137,
424631,
},
["Equip Dragonslayer Armor"] = {
423907,
},
["Impatient"] = {
423953,
},
["Stacking"] = {
423954,
},
["Green Whelp Dummy Effect"] = {
424015,
},
["Alonso Knockdown"] = {
424016,
},
["Secrets of the Light"] = {
424035,
},
["Secrets of Elune"] = {
424036,
},
["Secrets of the Loa"] = {
424037,
},
["Secrets of Undeath"] = {
424041,
},
["Warrior Rune"] = {
424160,
},
["Twin Owl Aura"] = {
424181,
424182,
},
["Unbalanced Idol"] = {
424190,
},
["Twin Owl Reward"] = {
424191,
},
[" Secrets of the Light"] = {
424250,
},
[" Secrets of Elune"] = {
424251,
},
[" Secrets of the Loa"] = {
424252,
},
[" Secrets of Undeath"] = {
424253,
},
["Hidden Spirit"] = {
424308,
},
["Eyes of the Owl"] = {
424310,
},
["Summon Wisp"] = {
424378,
},
["Summon Corrupt Spirit Beasts"] = {
424397,
},
["Call Vile Fin Hunter"] = {
424563,
},
["Gift of the Wisp"] = {
424570,
462344,
},
["Wounded"] = {
424573,
1275511,
1277257,
},
["Out of breath!"] = {
424574,
462238,
},
["S03 - Rogue 25 Quest Start"] = {
424684,
},
["Spawn Portal"] = {
424732,
},
["Exit Dream"] = {
424735,
430959,
445280,
446624,
446625,
446627,
1215639,
1215699,
1215700,
1215701,
},
["Saber Slash"] = {
424785,
424979,
},
["Main Gauche"] = {
424919,
424982,
1289695,
1289849,
},
["Slaughter from the Shadows"] = {
424925,
424983,
},
[" Teach Living Bomb"] = {
424941,
},
["Begin Ratchet Arms Dealer Quest"] = {
424976,
},
["Cutthroat"] = {
424980,
462707,
462708,
1241810,
},
["Poisoned Knife"] = {
425012,
425013,
425100,
},
["Summon Grizzled Protector"] = {
425016,
},
["[DNT] Shadowfang Solo Rogue Aura"] = {
425078,
},
["Master of Subtlety"] = {
425096,
425098,
425101,
},
["Icy Veins"] = {
425169,
},
["Arcane Surge"] = {
425168,
},
["S03 - Rogue 25 Quest Reward"] = {
425151,
},
["Chronostatic Preservation"] = {
425187,
},
["Twisted Faith"] = {
425198,
425210,
},
["Void Plague"] = {
425211,
},
["Power Word: Barrier"] = {
425212,
},
["Empowered Renew"] = {
425266,
425302,
},
["Renewed Hope"] = {
425280,
425303,
},
["Spirit of the Redeemer"] = {
425304,
},
["Dispersion"] = {
425294,
425307,
},
["[DNT] Player is in Statue Trigger"] = {
425301,
},
["Duskwood Rings - Give Rune"] = {
425321,
},
["Frenzied Assault"] = {
425412,
425442,
431046,
},
["Consumed By Rage"] = {
425418,
},
["Warbringer"] = {
425421,
425430,
},
["Quick Strike"] = {
425428,
429748,
429765,
},
["[DNT] Player is in Fishing Boat Trigger"] = {
425431,
},
["Consumed by Rage"] = {
425440,
},
["Dream Eater"] = {
425460,
451438,
452745,
},
["Demonic Grace"] = {
425474,
},
["Demonic Pact"] = {
425464,
425466,
425467,
425473,
},
["Aegis"] = {
425589,
425615,
},
["Rebuke"] = {
425609,
425616,
},
["Hallowed Ground"] = {
425614,
458287,
},
["Carve"] = {
425711,
425754,
433100,
},
["Cobra Strikes"] = {
425713,
425714,
425718,
425755,
},
["Serpent Spread"] = {
425738,
425756,
},
["Ancestral Awakening"] = {
425879,
},
["Decoy Totem"] = {
425881,
},
["Dead Serrakis"] = {
425886,
},
["Adventurer Challenge"] = {
425892,
},
["Give Marshroom"] = {
426053,
},
["Give Rune of Stars"] = {
426068,
},
["Omni Diffusion Armor"] = {
426080,
459161,
459162,
},
["Bulky Protective Ironweave"] = {
426084,
458902,
},
["Electrostatic Discharge Shielding"] = {
426086,
},
["Idol of the Wild Spam Prevention Dummy"] = {
426090,
},
["Auxiliary Anti-Tamper Mechanism"] = {
426097,
},
["Central Reaping Function 9000"] = {
426101,
459166,
},
["Share Meditation"] = {
426117,
},
["Fanaticism"] = {
429250,
},
["Enlightened Judgements"] = {
426173,
},
["Malleable Protection"] = {
426174,
458318,
},
["Use Phylactery"] = {
426182,
},
["Summon Lich"] = {
426190,
},
["Diver Helm Test"] = {
426192,
},
["Invocation"] = {
426243,
426442,
},
["Grimoire of Synergy"] = {
426301,
426444,
1226981,
},
["Flame"] = {
1306579,
},
["Shadow and Flame"] = {
426316,
426449,
},
["Shadowflame"] = {
426454,
},
[" Icy Veins"] = {
426366,
},
["Rallying Cry"] = {
426490,
426492,
},
["Search Corpse"] = {
426571,
435083,
},
["Destroy"] = {
1283523,
1283583,
1283593,
1283601,
1304277,
},
["Spawn Omni Diffusion Armor"] = {
426598,
},
["Spawn Bulky Protective Ironweave"] = {
426599,
},
["Spawn Electrostatic Discharge Shield"] = {
426600,
},
["Spawn Auxiliary Anti-Tamper Mechanism"] = {
426601,
},
["Rebooting"] = {
426604,
},
["[DNT] Near Bonfire"] = {
426611,
},
["Offering of Blood"] = {
426640,
},
["Summon Bound Elemental"] = {
426668,
},
["[DNT] S03 - BFD Raid - Teleport 01 - Entrance"] = {
426737,
},
["[DNT] S03 - BFD Raid - Teleport 02 - Baron Aquanis"] = {
426738,
},
["[DNT] S03 - BFD Raid - Teleport 03 - Ghamoo-ra & Sarevess"] = {
426740,
},
["[DNT] S03 - BFD Raid - Teleport 04 - Gelihast & Lorgus Jett"] = {
426742,
},
["[DNT] S03 - BFD Raid - Teleport 05 - Kelris"] = {
426745,
},
["[DNT] S03 - BFD Raid - Teleport 06 - Aku'mai"] = {
426832,
},
["Wailing Spirit Haunting"] = {
426842,
},
["Nature Form"] = {
426917,
},
["Fire Form"] = {
426923,
},
["Water Form"] = {
426925,
},
["Taste for Blood"] = {
426953,
427067,
},
["Vigilance"] = {
426972,
426975,
427068,
463518,
},
["Sword and Board"] = {
426978,
426979,
427073,
},
["Replace Supplies"] = {
430377,
435921,
435932,
435933,
435937,
435939,
},
["Wrecking Crew"] = {
427065,
427074,
},
["Corrosion"] = {
427753,
},
["[DNT] Graveyard Bench Trigger A"] = {
427711,
},
["Pandemic"] = {
429283,
},
["Backdraft"] = {
427714,
431742,
},
["[DNT] Graveyard Bench Trigger B"] = {
427715,
},
["Unstable Affliction"] = {
431748,
},
["Immolation Aura"] = {
431757,
},
["Summon Felguard"] = {
431754,
},
["Cleansing Pool"] = {
427752,
},
["Mirror Corrosion Elemental"] = {
427754,
427755,
},
["S03 - Rogue 35 Quest Start"] = {
427780,
},
["S03 - Rogue 35 Quest Reward"] = {
427781,
},
["Mysterious Traveler"] = {
427859,
},
["Raszel Ander"] = {
427860,
},
["Dark Ritual Portal"] = {
428113,
},
["Dark Ritual Stalker"] = {
428172,
},
["Dark Ritual Failed"] = {
428279,
},
["Shadow Seep"] = {
428483,
},
["Mirror Void Elemental"] = {
428484,
428485,
},
["Summon Corrosive Droplets"] = {
428665,
},
["Elemental Instability"] = {
429547,
},
["T.N.T."] = {
428717,
431610,
},
["Hateful Bite"] = {
428723,
428724,
},
["Focus Fire"] = {
428726,
431600,
},
["Corrosive Pool"] = {
428740,
},
["Deep Freeze"] = {
429303,
},
["Molten Armor"] = {
429307,
456403,
},
["Consume Partial Supplies"] = {
428796,
430407,
},
["Summon Cleansing Elemental"] = {
428828,
},
["Displacement"] = {
428861,
428863,
},
["Balefire Bolt"] = {
428872,
429310,
},
["Temporal Anomaly"] = {
429305,
},
["Light's Grace"] = {
428909,
428912,
429243,
},
["Tim's Test Sanctuary"] = {
428996,
},
["Tim's Test Area Trigger"] = {
428998,
},
["Improved Sanctuary"] = {
429133,
429245,
},
["Purifying Power"] = {
429144,
429254,
},
["Improved Hammer of Wrath"] = {
429259,
},
["Corrosive Blast"] = {
429154,
429165,
429167,
429168,
},
["Corrosive Bite"] = {
429207,
},
["Siphon Corruption"] = {
429237,
433006,
433008,
},
["Aku'mai Phase Transition"] = {
429314,
429315,
429327,
429328,
},
["S03 - Flag Tracking Quest - Twilight Artisan 01"] = {
429336,
},
["S03 - Give Item - Twilight Artisan 02 - Shadow Scales"] = {
429337,
},
["S03 - Flag Tracking Quest - Twilight Artisan 02"] = {
429338,
},
["Shifting Silver Breastplate"] = {
429348,
},
["Teach Void Armaments"] = {
429349,
},
["Destroy The Box - After Phase"] = {
429350,
},
["Extraplanar Spidersilk Boots"] = {
429351,
},
["Siphon Shadows"] = {
429352,
433009,
433010,
},
["Void-Touched Leather Gloves"] = {
429354,
},
["S03 - Flag Tracking Quest - Twilight Artisan 03"] = {
429355,
},
["Pool of Shadow"] = {
429387,
},
["Dark Protection"] = {
429541,
},
["Libram of Banishment Turn Undead  Dummy"] = {
429593,
},
["Demolition Explosives"] = {
429660,
429743,
},
["Shatterspear Blessing"] = {
429671,
},
["Shatterspear Blessing Meditation"] = {
429701,
},
["Lunar Idol Moonfire Dummy"] = {
429723,
},
["Void-Touched Leather Gauntlets"] = {
429869,
},
["Anoint Shrine"] = {
429898,
},
["Blackfathom Teleporter Activation Visual"] = {
429958,
},
["Well-Rested"] = {
429959,
},
["Well-Rested Tracking Aura"] = {
429960,
},
["[DNT] Arcane Shard Trigger A"] = {
430134,
},
["Arcane Charge"] = {
430139,
},
["Arcane Shards - Give Rune"] = {
430141,
},
["[DNT] Arcane Shard Trigger B"] = {
430182,
},
["[DNT] Arcane Shard Trigger C"] = {
430185,
},
["Comprehend Language"] = {
430231,
},
["Decipher Scroll"] = {
430236,
430419,
434744,
460923,
},
["Portal to Zoram Strand"] = {
430373,
},
["Hit Weapon +2"] = {
430391,
},
["WoW Variety Show - Health Drain!"] = {
430491,
},
["WoW Variety Show - Healthy Competition!"] = {
430492,
},
["WoW Variety Show - Unhealthy!"] = {
430493,
},
["WoW Variety Show - Blazing Speed!"] = {
430494,
},
["WoW Variety Show - Lethargy!"] = {
430495,
},
["WoW Variety Show - The Winds of Inspiration!"] = {
430496,
},
["WoW Variety Show - Back to Goldshire!"] = {
430497,
},
["WoW Variety Show - Back to Razor Hill!"] = {
430499,
},
["WoW Variety Show - Slightly Tipsy!"] = {
430501,
},
["Summon Bat Loa"] = {
430565,
},
["[DNT] Kill Credit"] = {
430571,
1255745,
1255746,
1255747,
1290966,
},
["[DNT] Mob Damage Modifier"] = {
430818,
},
["Boon of Blackfathom"] = {
430947,
431111,
},
["Reputation - Merchant Faction"] = {
430984,
430989,
430990,
430991,
430996,
430999,
431000,
431001,
439624,
439626,
439627,
449995,
449996,
449997,
},
["[DNT] Player Health Modifier"] = {
431384,
},
["Improved Barkskin"] = {
431388,
431448,
},
["Improved Frenzied Regeneration"] = {
431389,
431458,
},
["Leper Toss!"] = {
431457,
},
["Self-Found Adventurer"] = {
431567,
},
["Divine Aegis"] = {
431622,
431649,
},
["Mind Spike"] = {
431662,
},
["Surge of Light"] = {
431664,
431666,
431668,
},
["Despair"] = {
431675,
},
["Unbroken Self-Found Champion"] = {
431678,
},
["Gnomeregan Smash"] = {
431720,
431841,
431842,
431843,
432422,
432423,
434584,
437477,
438865,
439946,
441642,
},
["Level-up Spell"] = {
431733,
},
["Whisper Event"] = {
431781,
},
["Off Balanced"] = {
431839,
},
["Gear Toss"] = {
431946,
431957,
432407,
440080,
440092,
440093,
441042,
441447,
441456,
441457,
441458,
441459,
},
["[DNT] Tauren Rogue Questgiver Invisibility"] = {
431980,
},
["[DNT] Tauren Rogue Questgiver Grant Visibility"] = {
431981,
},
["Desolace Ritual"] = {
431990,
432155,
432216,
},
["Event Test"] = {
431996,
},
["Desolace Ritual Begin"] = {
432029,
},
["Tidal Waves"] = {
432042,
432233,
},
["Rolling Thunder"] = {
432056,
432235,
},
["The Claw!"] = {
432062,
432064,
432085,
432308,
435113,
440050,
440052,
440053,
},
["Ritual Sacrifice"] = {
432106,
},
["Give Key"] = {
432109,
},
["[DNT] Fight Illari"] = {
432115,
},
["Static Shock"] = {
432134,
432237,
},
["Automatic Crowd Pummeler"] = {
432137,
},
["Overcharged"] = {
432140,
432240,
1219229,
1219234,
1219235,
1219239,
1226503,
},
["Tremble in Fear"] = {
432222,
},
["Focused Attacks"] = {
432255,
432256,
432290,
},
["Combat Potency"] = {
432259,
432260,
432292,
},
["Honor Among Thieves"] = {
432264,
432268,
432294,
},
["Cut to the Chase"] = {
432271,
432296,
},
["Unfair Advantage"] = {
432273,
432274,
432300,
},
["Carnage"] = {
432275,
432276,
432298,
462754,
},
["Rowboat"] = {
432288,
432289,
1294246,
1294248,
},
["Remove Self-Found Soul"] = {
432417,
},
["[DNT] Decayed Ancient Sapling"] = {
432773,
},
["Heavy Rain"] = {
433248,
},
["Shamanistic Rage"] = {
433255,
},
["Sand Vortex"] = {
433273,
},
["Coming of the Storm"] = {
433357,
433366,
},
["Magnetic Pulse"] = {
433395,
},
["Storms End"] = {
433616,
},
["Windbreak Canyon Ridge Teleport"] = {
433653,
},
["Loathing"] = {
433672,
},
["[DNT] Give Water of Elune'ara"] = {
433699,
},
["Blood for the Blood Loa"] = {
433804,
442107,
},
["Green Holiday Hat Visual"] = {
433819,
434409,
},
["Red Holiday Hat Visual"] = {
433834,
434416,
},
[" Spell Power"] = {
433862,
},
["Blood Sacrifice"] = {
433879,
},
["Blood Alchemy"] = {
433887,
446676,
463555,
463557,
1215329,
},
["Mirror Image"] = {
433912,
},
["Searing Infernal"] = {
434111,
},
["Carendin - Acolyte's Note Cleanup"] = {
434163,
},
["Irradiated Cloud"] = {
434166,
434942,
434947,
},
["Charged"] = {
434356,
},
["Harness Lightning"] = {
434357,
434418,
},
["Summon Irradiated Goo"] = {
434373,
434374,
},
["Overloaded"] = {
434361,
},
["Summon Boulderfist Ogre"] = {
434369,
},
["Animate Elemental"] = {
434382,
},
["Fanning the Flames"] = {
434570,
},
["Fiery Intuition"] = {
434582,
},
["[DNT] Start Taste Test"] = {
434689,
},
["[DNT] Complete Taste Test"] = {
434690,
},
["[DNT] S03 - Wisp Failsafe"] = {
434738,
},
["Arcane Angling"] = {
434753,
},
["Controlled Displacement"] = {
434755,
},
["Moonglade Flight Path"] = {
434856,
},
["[DNT] Amaryllis Give Rune A"] = {
434876,
},
["[DNT] Amaryllis Give Rune B"] = {
434877,
},
["Amplified Circuitry"] = {
434907,
},
["Summon Seductress Ceeyna"] = {
434922,
},
["Despawn Tracker"] = {
434924,
435890,
},
["Spawn Super Trogg"] = {
434949,
},
["[DNT] Hydrate Seed Pod"] = {
434995,
},
["Fading Fiery Intuition"] = {
435011,
},
["Beastly Effigy"] = {
435081,
},
["[DNT] Idol of the Heckler Roar Effect"] = {
435100,
},
["[DNT] Idol of the Heckler Roar Proc Aura"] = {
435102,
},
["[DNT] Idol of the Heckler Challenging Roar Dummy"] = {
435111,
},
["Meditation on the Abyss"] = {
435117,
},
["[DNT] S03 - 40 - Druid - Destroy Water Globe"] = {
435139,
},
["Guard of the Innovator"] = {
435168,
},
["[DNT] S03 - 40 - Druid - Destroy Water Globe (Globe Only)"] = {
435187,
},
["Cooling Down"] = {
1252106,
},
["Assemble the Offering"] = {
435213,
},
["Altar of the Wind Spirit Trial"] = {
435256,
},
["Grubbis Vent 01 Disturb"] = {
435349,
},
["Grubbis Vent 02 Disturb"] = {
435350,
},
["Grubbis Vent 03 Disturb"] = {
435351,
},
["Grubbis - Cave A - Wave 1"] = {
435352,
},
["Grubbis - Cave A - Wave 2"] = {
435353,
},
["Grubbis - Cave A - Wave 3"] = {
435354,
},
["Grubbis - Cave B - Wave 1"] = {
435355,
},
["Grubbis - Cave B - Wave 2"] = {
435356,
},
["Grubbis - Cave B - Wave 3"] = {
435357,
},
["Self Screen Shake"] = {
435358,
},
["Mechanical Slaying 30"] = {
435360,
},
["Grubbis - Final Phase - Wave 1"] = {
435361,
},
["Grubbis - Final Phase - Wave 2"] = {
435362,
},
["Grubbis - Final Phase - Wave 3"] = {
435363,
},
["[DNT] Summon Dropped Pouch"] = {
435402,
},
["Danger!"] = {
435428,
435546,
435548,
},
["DNT SF Phase"] = {
446150,
},
["Activate Vents x1"] = {
435520,
},
["Activate Vents x2"] = {
435525,
},
["Activate Vents x3"] = {
435526,
},
["Increased Fist Weapons"] = {
435535,
436285,
},
["[DNT] Summon Bloodscalp Guerrilla"] = {
435552,
},
["[DNT] Divine Prayer Bead I"] = {
435816,
},
["[DNT] Divine Prayer Bead II"] = {
435831,
},
["Spawn Caverndeep Ambusher"] = {
435832,
},
["Spawn Caverndeep Pillager"] = {
435835,
},
["[DNT] Divine Prayer Bead III"] = {
435839,
},
["S03 - Tuning and Overrides Passive - Shaman"] = {
435884,
},
["Burned Alive"] = {
435892,
},
["Gniodine Side Effect"] = {
435893,
},
["Cluck Cluck??"] = {
435896,
},
["Whirlwind Backfire"] = {
435897,
},
["Gyroscopic Acceleration"] = {
435899,
},
["Retricutioner"] = {
435901,
},
["[DNT] Brother Atticus Give Rune"] = {
435955,
},
["Decrease Stamina 05"] = {
435974,
},
["Irradiated Set Spell Dam 11"] = {
435975,
},
["Attack Power - Feral (+20)"] = {
435976,
},
["Energized Hyperconductor"] = {
435977,
},
["Minor Meditation"] = {
435980,
},
["Stormbringer Lightning Bolt Bonus"] = {
435983,
},
["Greatly Improved Weapon Enhancements [DOES NOT WORK]"] = {
435985,
},
["[DNT] Dormant Rune Dummy"] = {
436008,
},
["[DNT] Transform Dormant Rune"] = {
436011,
},
["Grubbis Mad!"] = {
436027,
436037,
},
["Radiation?"] = {
436068,
},
["Trogg Rage"] = {
436074,
436081,
},
["Blood Moon"] = {
436097,
466677,
},
["Sooty"] = {
436103,
},
["Troggquake"] = {
436168,
},
["Critically Injured"] = {
436189,
1279970,
},
["Saved!"] = {
436204,
},
["Near Death"] = {
436207,
442946,
1289931,
},
["Increased Critical 1 - All"] = {
436239,
},
["Bleacher Toss"] = {
436333,
},
["Zandalari Ward"] = {
436351,
},
["Two-Handed Mastery"] = {
436364,
436365,
436367,
},
["Infernal Pact"] = {
436374,
},
["Chain Heal Cost Reduced"] = {
436376,
},
["Tigerblood Talisman"] = {
436378,
},
["Discoverer's Delight"] = {
436412,
},
["Discoverer's Delight - Modify Aura"] = {
436426,
},
["Discoverer's Delight - Cancel Aura"] = {
436427,
},
["Discoverer's Delight - Reapply Aura"] = {
436428,
},
["Trail Snack"] = {
1302113,
},
["Field Marshal"] = {
436433,
},
["Warlord"] = {
436434,
438062,
462256,
462257,
},
["Marshal"] = {
436435,
},
["General"] = {
436436,
},
["Commander"] = {
436437,
},
["Lieutenant General"] = {
436438,
},
["Lieutenant Commander"] = {
436439,
},
["Knight"] = {
436441,
},
["Stone Guard"] = {
436442,
},
["Soul of Stromgarde"] = {
1305189,
},
["Veteran of the Third War"] = {
436444,
},
["Teleport to Wirdal Wondergear"] = {
436476,
},
["Bloodbark Cleave"] = {
436481,
},
["Wintersprint Teleport"] = {
436483,
},
["Azshara Teleport"] = {
436484,
},
["Azshara Duke Hydraxis Teleport"] = {
436485,
},
["Desolace Two Goliaths Teleport"] = {
436486,
},
["Desolace Horn Teleport"] = {
436487,
},
["Desolace Tent Teleport"] = {
436488,
},
["Feralas Teleport"] = {
436489,
},
["Silithus Teleport"] = {
436490,
},
["Tanaris Teleport"] = {
436491,
},
["Southern Tanaris Teleport"] = {
436492,
},
["Ironforge Teleport"] = {
436493,
},
["Theramore Teleport"] = {
436494,
},
["Scarlet Monastery Teleport"] = {
436495,
},
["Mushroom Teleport"] = {
436496,
},
["Scholomance Teleport"] = {
436497,
},
["Alterac Mountain Teleport"] = {
436498,
},
["Thandol Span Teleport"] = {
436499,
},
["Zepplin Teleport"] = {
436500,
},
["Grim Batol Teleport"] = {
436501,
},
["Overlook Cliffs Teleport"] = {
436502,
},
["Stonewrought Dam Teleport"] = {
436503,
},
["Altar of Storms Teleport"] = {
436504,
},
["Blackrock Mountain Teleport"] = {
436505,
},
["Burning Steppes Teleport"] = {
436506,
},
["Searing Gorge Teleport"] = {
436507,
},
["TEST DEVELOPER DEBUG SPELL"] = {
436508,
436513,
436514,
436515,
},
["Booty Bay Teleport"] = {
436509,
},
["Booty Bay Bell Teleport"] = {
436510,
},
["Purgation Isle Teleport"] = {
436511,
},
["Troll Village Teleport"] = {
436512,
},
["Leprous Assistant Toss"] = {
436526,
},
["S03 - Flag Tracking Quest - Scooty Pre-Req"] = {
436529,
},
["[DNT] S03 - Gnomeregan Professions - Beam me up to Wirdal"] = {
436530,
},
["Teleport to Feralas"] = {
436531,
},
["Throw and Despawn Closest Bleacher and Leper Gnomes"] = {
436532,
},
["Defense Protocol: Goodbye"] = {
436534,
},
["GM Hearth"] = {
436536,
},
["GM Freeze"] = {
436537,
},
["TEST DEVELOPER DEBUG SPELL hidden stun primer"] = {
436538,
},
["Create Mote of Darkness"] = {
436562,
},
["Blunderbuss"] = {
436564,
436610,
},
["Cluck!"] = {
436570,
436739,
},
["Defeated Wandering Swordsman"] = {
436622,
},
["Wandering Swordsman Reward"] = {
436623,
},
["Blood Moon Copy"] = {
436641,
},
["Witherbark Gong"] = {
436655,
},
["Increased Pet Crit +1%"] = {
436689,
},
["Peck"] = {
436691,
},
["Explosive Egg"] = {
436692,
436693,
},
["Get Back In There!"] = {
436770,
},
["Sprocketfire Breath"] = {
436816,
436818,
436819,
436820,
},
["Slag Embers"] = {
436821,
},
["Frayed Wiring"] = {
436824,
436826,
},
["Widget Volley"] = {
436833,
436834,
440414,
},
["Nutty Shield"] = {
436835,
440028,
},
["Widget Fortress"] = {
436836,
436837,
},
["[DNT] Combat Dummy I"] = {
436858,
},
["[DNT] Combat Dummy II"] = {
436861,
},
["[DNT] Combat Dummy III"] = {
436863,
},
["Feline Swiftness"] = {
436892,
436893,
},
["S03 - Tuning and Overrides Passive - Druid"] = {
436895,
453124,
},
["Dueling Zone - Screen Effect"] = {
436896,
},
["[DNT] Monastery Bust Active"] = {
436941,
},
["[DNT] Combat Dummy II Powered"] = {
436969,
},
["[DNT] Combat Dummy III Powered"] = {
436970,
},
["[DNT] Combat Dummy I Powered"] = {
436973,
},
["[DNT] Monastery Bust Failed"] = {
436981,
},
["[DNT] Reset"] = {
436990,
},
["Paladin's Lament"] = {
437002,
},
["Mage's Lament"] = {
437146,
},
["Warrior's Lament"] = {
437147,
},
["Priest's Lament"] = {
437148,
},
["Teleport to Searing Basin"] = {
437280,
},
["Teleport to Stormwind"] = {
437281,
},
["Teleport to Orgrimmar"] = {
437283,
},
["Fury of the Dreamer"] = {
437346,
},
["Razor-Sharp Gears"] = {
437388,
},
["Coin Flip"] = {
437698,
437699,
},
["Carrion Swarm"] = {
437472,
437474,
437480,
460757,
1227393,
1231837,
1231839,
1231840,
1234584,
1234804,
},
["[DNT] Discoverer's Delight - Modify Aura (PHASE)"] = {
437499,
},
["Pillars of Might"] = {
437503,
437511,
437515,
437524,
437525,
437579,
437584,
437585,
437776,
444996,
445000,
},
["Screeching Terror"] = {
437521,
437526,
1231841,
1231842,
},
["[DNT] Wendel Mathers Escape"] = {
437589,
},
["Demolishing Smash"] = {
437597,
437598,
437605,
437617,
450098,
},
["Prey on the Weak"] = {
437621,
437622,
437627,
437642,
437650,
1231342,
1231343,
1231636,
1231644,
1231646,
},
["[DNT] Trigger"] = {
437629,
},
["Remove Zandalari Ward"] = {
437646,
},
["[DNT ] Equip Kurzen Uniform"] = {
437666,
},
["Fury of the Blood Loa"] = {
437695,
440213,
},
["Blood Drive"] = {
437711,
},
["Suppressing Darkness"] = {
438170,
438185,
1231776,
1231779,
},
["Bruised"] = {
437751,
438567,
},
["Leprous Machinesmith Toss"] = {
437766,
},
["Leprous Defender Toss"] = {
437767,
},
["Ritual Leader"] = {
437789,
437791,
},
["Light's Hope"] = {
437801,
437802,
1232177,
1232178,
1237045,
},
["[DNT] Captain Aransas Give Reward"] = {
437807,
},
["Screeching Frenzy"] = {
437813,
1232180,
},
["Summon Infernal"] = {
437833,
437834,
437902,
1231899,
1231900,
1231901,
1328067,
1328068,
1328117,
},
["Infernal Presence"] = {
437846,
437922,
1231898,
1232187,
},
["Infusion of Shadow"] = {
437881,
},
["Summom Bomb Periodic"] = {
437888,
},
["Eating..."] = {
437951,
1310161,
1310162,
1310163,
1310164,
1310165,
1312009,
1312010,
},
["Circle of Domination"] = {
437983,
437984,
437987,
1231843,
1231844,
1231845,
},
["Draining..."] = {
437995,
},
["Invigoration"] = {
437997,
},
["Redirect"] = {
438045,
},
["[DNT] Trigger Swamp Chest Trap"] = {
438088,
},
["Devour"] = {
445551,
448545,
1247169,
},
["Wyvern"] = {
438219,
438220,
},
["PvP Trinket"] = {
443630,
},
["Dance"] = {
438279,
},
["[DNT] Kha'damu Zone Tracking Aura"] = {
438286,
},
["Dark Presence"] = {
438288,
},
["[DNT] Bigfoot Stomps"] = {
438316,
438318,
},
["BFD XP Grant [DNT]"] = {
438382,
440077,
},
["Spark of Inspiration"] = {
438536,
438537,
},
["[DNT] Dark Rider Spawn"] = {
438542,
},
["[DNT] Hyperconductive Shock Visual"] = {
438547,
},
["[DNT] Charged Inspiration Visual"] = {
438548,
},
["Feast of Blood"] = {
438551,
},
["Scrap Toss"] = {
438561,
},
["Vehicle Damaged"] = {
438572,
},
["[DNT] Give Trinket"] = {
438669,
},
["Sprocketfire Punch"] = {
438704,
},
["Furnace Surge"] = {
438713,
438714,
438715,
438716,
},
["Pattern: Crimson Silk Robe"] = {
439084,
},
["Pattern: Earthen Silk Belt"] = {
439090,
},
["Pattern: Crimson Silk Shoulders"] = {
439092,
},
["Pattern: Boots of the Enchanter"] = {
439096,
},
["Pattern: Big Voodoo Mask"] = {
439106,
},
["Pattern: Big Voodoo Robe"] = {
439109,
},
["Pattern: Guardian Leather Bracers"] = {
439111,
},
["Pattern: Guardian Belt"] = {
439113,
},
["Pattern: Turtle Scale Gloves"] = {
439119,
},
["Plans: Golden Scale Gauntlets"] = {
439121,
},
["Plans: Golden Scale Boots"] = {
439123,
},
["Plans: Golden Scale Cuirass"] = {
439125,
},
["Plans: Golden Scale Coif"] = {
439127,
},
["Plans: Moonsteel Broadsword"] = {
439129,
},
["Plans: Golden Scale Shoulders"] = {
439131,
},
["Plans: Golden Scale Leggings"] = {
439133,
},
["[DNT] Punch Randomizer"] = {
439670,
},
["[DNT] Special Ability Randomizer"] = {
439671,
},
["Tree of Life"] = {
439733,
439745,
439766,
},
["[DNT] Jump to Ground"] = {
439885,
},
["Radiation Overdose"] = {
439944,
},
["[DNT] Teleport Player Back To Crowd Pummeler's Platform"] = {
439947,
},
["Kill, Maim, Bleed!"] = {
439958,
},
["Self Repair"] = {
440073,
},
["Sudden Death"] = {
440113,
440114,
440495,
},
["[DNT] Despawn"] = {
440123,
},
["Imbue Blade"] = {
440236,
},
["S03 - Tuning and Overrides Passive - Priest"] = {
440247,
},
["[DNT] Mechanical Unit Damage Reduction"] = {
440329,
},
["Fresh Meat"] = {
440484,
440493,
},
["Engrave Cloak - Shockwave"] = {
440496,
},
["Improved Volley"] = {
440520,
440561,
},
["Resourcefulness"] = {
440529,
440558,
},
["Hit and Run"] = {
440531,
440533,
440564,
},
["Storm, Earth, and Fire"] = {
440569,
440633,
},
["Twin Howl"] = {
440589,
},
["Spirit Walk"] = {
440591,
440610,
},
["Spirit Hunt"] = {
440593,
},
["Shaman Pet Scaling"] = {
440595,
},
["Spirit Leap"] = {
440605,
},
["Shield of Righteousness"] = {
440789,
461291,
},
["Vindicator"] = {
440666,
},
["Righteous Judgement"] = {
440672,
},
["Scooty's Not-Quite-Divine Shield"] = {
440720,
},
["Shock and Awe"] = {
440791,
462832,
462834,
},
["Righteous Vengeance"] = {
440794,
458885,
},
["Frozen Orb"] = {
440859,
},
["[DNT] Holdout Teleport - Teleport To Crowd Pummeler Room"] = {
440817,
},
["[DNT] Holdout Teleport - Crowd Pummeler - Floating Visual"] = {
440818,
},
["[DNT] Holdout Teleport - Boss Floating Visual Dummy Periodic"] = {
440822,
},
["[DNT] Holdout Teleport - Electrocutioner - Floating Visual"] = {
440823,
},
["[DNT] Holdout Teleport - Thermaplugg - Floating Visual"] = {
440824,
},
["[DNT] Holdout Teleport - Viscous Fallout - Floating Visual"] = {
440825,
},
["[DNT] Holdout Teleport - Grubbis - Floating Visual"] = {
440826,
},
["Zul'Farrak Cauldron"] = {
440828,
},
["[DNT] Holdout Teleport - Crowd Pummeler - Unavailable Floating Visual"] = {
440840,
},
["[DNT] Holdout Teleport - Electrocutioner - Unavailable Floating Visual"] = {
440842,
},
["[DNT] Holdout Teleport - Thermaplugg - Unavailable Floating Visual"] = {
440843,
},
["[DNT] Holdout Teleport - Holdout - Floating Visual"] = {
440844,
},
["[DNT] Holdout Teleport - Teleport To Holdout"] = {
440845,
},
["[DNT] Holdout Teleport - Teleport To Electrocutioner Room"] = {
440847,
},
["[DNT] Holdout Teleport - Teleport To Thermaplugg Room"] = {
440848,
},
["S03 - 50 - Rogue 45 Quest Start"] = {
440856,
},
["Decimation"] = {
440923,
},
["Infernal Armor"] = {
440927,
},
["Mark of Chaos"] = {
440925,
},
["Weapon Damage 03"] = {
440981,
},
["[DNT] S03 - GNO Raid - Crowd Pummeler - Platform Area Trigger Dummy Aura"] = {
441004,
},
["Ride Kaiju"] = {
441100,
},
["Ride Meka"] = {
441215,
},
["DNT Summon SF"] = {
441532,
},
["Drained of Blood"] = {
441785,
},
["[DNT] S03 - 40 - Druid Teleport Trigger"] = {
441924,
},
["[DNT] Drained of Blood (Ghost)"] = {
442153,
},
["[DNT] Drained of Blood (Death)"] = {
442188,
},
["S03 - Tuning and Overrides Passive - Mage"] = {
442543,
},
["Pole Weapon Specialization"] = {
442892,
},
["Spell Specialization"] = {
442893,
442894,
442895,
442896,
442897,
442898,
},
["Shapeshifting Specialization"] = {
442901,
},
["Saved by the Light"] = {
442945,
},
["Feeling much better, thank you!"] = {
442947,
},
["[DNT] Life Link"] = {
443014,
},
["Red Beam"] = {
443022,
},
["Life Link - 1. Initialize"] = {
443065,
},
["[DNT] Health Link"] = {
443233,
443237,
443290,
443291,
446121,
446122,
446124,
446125,
},
["Loyal Beta"] = {
443320,
},
["Climbing Rope"] = {
443395,
443518,
445185,
445189,
445201,
445202,
1235880,
1235882,
},
["[DNT] Grow Healing Blossom"] = {
443469,
},
["Conjure Ocean Water"] = {
443634,
},
["Ken's Test Spell"] = {
443758,
},
["Blood Infusion"] = {
443848,
1238324,
},
["Caustic Overflow"] = {
443930,
},
["Blood Ritual"] = {
443892,
1301299,
443895,
443999,
},
["Tides of Blood"] = {
443916,
443917,
443923,
},
["Bubbling Blood"] = {
443944,
443945,
},
["[DNT] Emerald Decay Visuals"] = {
443976,
444313,
},
["Drain Blood"] = {
1283266,
444139,
1298503,
1298506,
1283269,
},
["Fight Impostors"] = {
444368,
},
["Threatening Roar"] = {
444522,
},
["Activate Defender"] = {
444549,
},
["S03 - Flag Tracking Quest - Paladin 50 Quest -  Aeonas Traveling (DNT"] = {
444651,
},
["S03 - Un-Flag Tracking Quest - Paladin 50 Quest -  Aeonas Traveling (DNT"] = {
444652,
},
["Summon Gasher"] = {
444747,
},
["Emerald Nightmare"] = {
444758,
444759,
444760,
444762,
446860,
447302,
447409,
447550,
1223095,
},
["Hakkar"] = {
444761,
},
["Avatar of Hakkar"] = {
444768,
444781,
444783,
444812,
444816,
},
["Create Duskwood Field Report"] = {
444844,
},
["S03 - Flag Tracking Quest - Paladin 50 Quest -  Spoken to Aeonas in Felwood (DNT"] = {
444890,
},
["S03 - Flag Tracking Quest - Paladin 50 Quest -  Spoken to Gregory in Felwood (DNT"] = {
444891,
},
["Deathly Chill"] = {
444892,
},
["Shadow Ritual"] = {
444893,
},
["Bloody Tears"] = {
444904,
444906,
},
["Parasomnia"] = {
444935,
444938,
},
["Summon Loro"] = {
444960,
},
["Summon Hukku"] = {
444961,
},
["Summon Zul'Lor"] = {
444962,
},
["Summon Mijan"] = {
444963,
},
["Summon Zolo"] = {
444964,
},
["Statue Empowerment"] = {
444973,
444975,
},
["Statue Destruction"] = {
444987,
444991,
},
["Light and Dark"] = {
445168,
445171,
},
["[DNT] Sleeping Copy"] = {
445188,
445190,
445198,
445220,
445222,
},
["[DNT] Exit Dream"] = {
445230,
},
["Enter Dream"] = {
445279,
446621,
446622,
446623,
1215635,
1215685,
1215696,
1215697,
1216183,
1216337,
1216341,
1216343,
1216345,
1216346,
1216347,
1216348,
},
["Spinning Axes"] = {
445287,
445288,
445289,
445770,
445821,
445934,
},
["[DNT] Combat Pulse"] = {
445411,
},
["[DNT] AoE Damage Reduction"] = {
445442,
},
["Test - Duel Talent - Grant Talent Groups"] = {
445461,
},
["Clarifying Air - Give Sapta"] = {
445514,
},
["Imp on a Mission"] = {
445522,
},
["Dream Awakening"] = {
445527,
445530,
445532,
445544,
445545,
445548,
},
["Acid Rain"] = {
445567,
445573,
448244,
448245,
},
["Sleepy Time"] = {
445703,
},
["[DNT] Visual Knockback"] = {
445716,
},
["Vision of Moderate Manifestations"] = {
445799,
445800,
446771,
446772,
446773,
},
["[DNT] End Mission"] = {
445816,
},
["[DNT] Dream Portal"] = {
445853,
},
["[DNT] Flower Scale"] = {
445911,
},
["Atal'ai Serpent Totem"] = {
445912,
445913,
445922,
445923,
445926,
445927,
445928,
445929,
445931,
},
["[DNT] Flower Growth"] = {
445914,
},
["[DNT] Move Passengers To Next Seat"] = {
445937,
},
["Eternal Slumber"] = {
446034,
446138,
446144,
},
["Tame Groddoc Infant"] = {
446069,
446070,
},
["Close Fel Portal"] = {
446074,
},
["[DNT] Groddoc Matriarch Give Rune"] = {
446087,
},
["Leyline Attunement"] = {
446088,
},
["Geode Hammer Proc Effect"] = {
446094,
},
["S03 - Flag Tracking Quest - ST Professions -  Looted Purple Stone (DNT)"] = {
446096,
},
["Sacrifice to the Blood Loa"] = {
446102,
},
["Blood Loa's Blessing"] = {
446103,
},
["S03 - Flag Tracking Quest - ST Professions -  Spoken to Hannalah (DNT)"] = {
446120,
},
["S03 - Flag Tracking Quest - ST Professions -  Spoken to Alonso (DNT)"] = {
446160,
},
["Improved Wrath/Starfire +3"] = {
446169,
},
["Chain Heal Bonus (-0.1 sec cast time)"] = {
446170,
},
["Shoulderplates of Dread"] = {
446179,
},
["Paranoia Mantle"] = {
446183,
},
["Shrieking Spaulders"] = {
446185,
},
["Cacophonous Chain Shoulderguards"] = {
446186,
},
["Fearmonger's Shoulderguards"] = {
446188,
},
["Shoulderpads of Obsession"] = {
446189,
},
["Wailing Chain Mantle"] = {
446190,
},
["Baleful Pauldrons"] = {
446191,
},
["Membrane of Dark Neurosis"] = {
446192,
},
["Fractured Mind Pauldrons"] = {
446193,
},
["Mantle of Insanity"] = {
446194,
},
["Shoulderpads of the Deranged"] = {
446195,
},
["Teach Nightmare Armaments - Blacksmithing"] = {
446214,
},
["Teach Nightmare Armaments - Leatherworking"] = {
446215,
},
["Teach Nightmare Armaments - Tailoring"] = {
446217,
},
["Flask of Everlasting Nightmares"] = {
446226,
},
["Teach Nightmare Armaments - Alchemy"] = {
446229,
},
["Serpent's Ascension"] = {
446231,
},
["Serpent's Ascension Trigger"] = {
446233,
},
["Void-Powered Invoker's Vambraces"] = {
446236,
},
["Void-Powered Slayer's Vambraces"] = {
446237,
},
["Void-Powered Protector's Vambraces"] = {
446238,
},
["Teach Nightmare Armaments - Engineering"] = {
446239,
},
["Sigil of Living Dreams"] = {
446243,
},
[" Teach Nightmare Armaments - Enchanting"] = {
446244,
},
["Falling Rocks"] = {
446267,
446269,
461464,
461465,
},
["Dragon Slaying 141"] = {
446278,
},
["Attack Power - Feral (+78)"] = {
446282,
},
["Relentless Strength"] = {
446286,
},
["Elune's Favor"] = {
446288,
},
["Wake Up Dead"] = {
446732,
449729,
},
["Unrestrained Power"] = {
446303,
446305,
},
["Rift-ripping Roar"] = {
447397,
},
["Fragile Armor"] = {
446313,
446314,
452574,
},
["Slime Time"] = {
446311,
448526,
},
["Voodoo Frenzy"] = {
446335,
449409,
},
["Revolting Retch"] = {
446696,
},
["S03 - Tuning and Overrides Passive - Hunter"] = {
446374,
462659,
},
["[DNT] Troll Object - Drum Death"] = {
446383,
},
["Animate Flame"] = {
446661,
},
["Duty of the Warden"] = {
446448,
},
["Anvilrage Armor"] = {
446456,
},
["Warden of Life"] = {
446460,
},
["Warden of Spirit"] = {
446461,
},
["Fire Crown"] = {
446466,
449011,
449014,
450085,
451398,
},
["Mark of the Warden"] = {
446467,
},
["Backfire"] = {
446489,
},
["Create Hinterlands Field Report"] = {
446515,
},
["Create Ashenvale Field Report"] = {
446516,
},
["Create Feralas Field Report"] = {
446517,
},
["Mission Complete"] = {
446536,
},
["Create Yorgen Farmstead Intelligence Report"] = {
446552,
},
["Create Rotting Orchard Intelligence Report"] = {
446553,
},
["Create Vul'gol Ogre Mound Intelligence Report"] = {
446555,
},
["Create Forest Song Intelligence Report"] = {
446556,
},
["Create Satyrnaar Intelligence Report"] = {
446558,
},
["Create Warsong Lumber Camp Intelligence Report"] = {
446559,
},
["Create Agol'watha Intelligence Report"] = {
446562,
},
["Create Shaol'watha Intelligence Report"] = {
446563,
},
["Create Skulk Rock Intelligence Report"] = {
446564,
},
["Create Oneiros Intelligence Report"] = {
446565,
},
["Create Twin Colossals Intelligence Report"] = {
446566,
},
["Create Ruins of Ravenwind Intelligence Report"] = {
446567,
},
["Dreamharvest"] = {
446578,
},
["Dizzying Spin"] = {
446586,
447301,
},
["Escort Complete"] = {
446591,
446594,
446595,
446596,
446601,
446603,
446604,
446605,
446606,
446611,
446612,
446613,
458886,
},
["Purifying Fire - Give Sapta"] = {
446607,
},
["Cleansing Water - Give Sapta"] = {
446609,
},
["Purging Earth - Give Sapta"] = {
446610,
},
["Echoes of the Corrupt"] = {
446628,
},
["Spare Change"] = {
446631,
448156,
448160,
450005,
},
["Cleaned"] = {
446640,
},
["S03 - Tuning and Overrides Passive - Warrior"] = {
446658,
},
["Dreamscape"] = {
446669,
446912,
},
["Nightmare Siphon"] = {
446677,
},
["[DNT] Morphaz Sleep Phase and Anim"] = {
446678,
},
["Blood-crazed Spirit"] = {
446685,
},
["Anguish of the Dream"] = {
446687,
},
["Fervor of the Temple Explorer"] = {
446695,
446698,
},
["Vomit Comet"] = {
446697,
},
["Stinky!"] = {
446720,
},
["[DNT] Turn Player Into Bones"] = {
446721,
},
["Dragon Slaying 36"] = {
446727,
},
["[DNT] Dream Fog"] = {
446762,
},
["Old Key"] = {
446838,
},
["S03 - Tuning and Overrides Passive - All Classes"] = {
446847,
},
["Jar of Nightmarish Mojo"] = {
446851,
},
["Totem Challenge"] = {
446888,
446889,
446901,
446908,
},
["[DNT] Summon Agamaggan Aura"] = {
446906,
},
["[DNT] Spawn Nightmare Vines"] = {
447031,
},
["[DNT] Stormcrow Nest"] = {
447036,
},
["[DNT] Summon Enraged Stormcrow"] = {
447040,
},
["Decipher Notes"] = {
447051,
},
["[DNT] Head of the Obliterator"] = {
447138,
},
["[DNT] Backfire"] = {
447238,
},
["Dragon Slaying 24"] = {
447255,
},
["Charged Air"] = {
447259,
},
["Satyr Corruption"] = {
447483,
1217128,
1217988,
1218576,
},
["[DNT]Jabbey Give Rune"] = {
447551,
},
["[DNT] Trigger Bat Chest Trap"] = {
447553,
},
["Undying Slumber"] = {
447554,
},
["Awaken Diseased Forest Walker"] = {
447557,
},
[" [DNT] Deep Freeze"] = {
447561,
},
["[DNT] Troll Object - Visual Aura"] = {
447562,
},
[" [DNT] Temporal Anomaly"] = {
447564,
},
["[DNT] Move Troll Object"] = {
447569,
},
["Undying Fel Fire"] = {
447591,
},
["[DNT] Summon Blightbark"] = {
447895,
},
["[DNT]Shrine of the Warden Trigger"] = {
447899,
},
["[DNT] Shrine of the Moon Dummy"] = {
447906,
},
["[DNT] Shrine of the Moon Trigger Effect"] = {
447907,
},
["[DNT]Shrine of the Moon Trigger"] = {
447914,
},
["[DNT] Summon Sagefeather"] = {
447920,
},
["[DNT] Enraged Leywalker Spawn"] = {
447935,
},
["[DNT] Shrine of the Beast Trigger"] = {
447986,
},
["[DNT] Summon Whisperwing"] = {
447993,
},
["Flask of Restless Dreams"] = {
448085,
},
["[DNT] Tanaris Arena Bounds"] = {
448152,
},
["[DNT] Spawn Gos Greasebasher (Player)"] = {
448159,
},
["[DNT] Spawn Gos Greasebasher"] = {
448226,
},
["[DNT] Spawn Wandering Swordsman (Player)"] = {
448231,
},
["[DNT] Spawn Wandering Swordsman"] = {
448232,
},
["[DNT] Spawn Kajind (Player)"] = {
448253,
},
["[DNT] Spawn Kajind"] = {
448255,
},
["[DNT] Arena Victory"] = {
448259,
459623,
459625,
460355,
460372,
460774,
1234744,
1234891,
},
["[DNT] Cosmetic - Alpha Fade 0.2"] = {
448283,
},
["Parry Aura"] = {
448308,
},
["Increased Critical 2 - All"] = {
448324,
1240071,
},
["[DNT] Arena Defeat"] = {
448325,
},
["[DNT] Summoned Quest Mob Damage Modifier"] = {
448340,
},
["GNO XP Grant [DNT]"] = {
448358,
448359,
},
["Lledra's Vehicle Test [DNT]"] = {
448406,
448409,
448415,
448450,
448451,
448467,
448471,
448472,
},
["[DNT] Create area trigger"] = {
448434,
},
["[DNT] Fel Portal Visual Aura"] = {
448510,
},
["[DNT] Wing Buffet Visuals Test"] = {
448602,
},
["[DNT] Wing Buffet Visuals Test - Stalker"] = {
448603,
},
["[DNT] Void Zone Visual"] = {
448994,
},
["Voidsight"] = {
449006,
},
["Grant Voidsight"] = {
449007,
},
[" DNT Teach EoV"] = {
449008,
},
["[DNT] Cancel Eternal Slumber"] = {
449371,
},
["[DNT] Check Number of Passengers"] = {
449430,
},
["[DNT] Explorer Imp - Cosmetic"] = {
449463,
},
["Out of Bounds"] = {
449825,
471149,
1235570,
},
["Malevolence"] = {
449919,
1310949,
},
["Faith and Magic"] = {
449921,
},
["Power Shredder"] = {
449924,
449925,
},
["Precise Claws"] = {
449926,
},
["Blood Corruption"] = {
449927,
},
["Blood Corrupting"] = {
449928,
},
["Exiled Dreamer"] = {
449929,
},
["Emerald Rains"] = {
449930,
},
["Fiery Strength"] = {
449931,
},
["Spell Crit"] = {
449933,
461953,
},
["Troll Object - Candle Display"] = {
449958,
},
["Extra Attack"] = {
449970,
},
["Stalwart Block"] = {
449974,
449975,
},
["Libram of Holy Alacrity"] = {
449982,
461294,
},
["Troll Object - Slab Display"] = {
449990,
},
["Troll Object - Mask Display"] = {
449994,
},
["Shadow Spark"] = {
450012,
450013,
},
["Rapid Cutting"] = {
450083,
450084,
},
["Lethal Shots"] = {
450403,
462653,
462654,
462656,
462657,
462658,
},
["S03 - Attack Power 40, Spell Damage 23, Healing 40 - Wildheart"] = {
450512,
},
["S03 - Attack Power 40, Healing 32 - Lightforge"] = {
450516,
},
["S03 - Attack Power 40, Spell Damage 23, Healing 44 - The Elements"] = {
450517,
},
["S03 - Mana Proc on Cast - Magister's Regalia"] = {
450527,
},
["S03 - Mana Proc on Cast - Vestments of the Devout"] = {
450576,
},
["S03 - Mana Proc on Cast - Beaststalker Armor"] = {
450577,
},
["S03 - Heal Proc on Cast - Dreadmist Raiment"] = {
450585,
},
["Item - Crusader's Wrath Proc - Lightforge Armor"] = {
450625,
},
["Item - The Furious Storm Proc"] = {
450626,
},
["Disallow Blink"] = {
450804,
},
["Disallow Shadowstrike"] = {
450811,
},
["Daze"] = {
450848,
},
["Hold Stein"] = {
450849,
},
["Drink Stein"] = {
450851,
},
["Toss Stein"] = {
450874,
450881,
},
["Screaming Chain Pauldrons"] = {
451706,
},
["[DNT] Threat Drop"] = {
451730,
},
["Summon Emerald Warden"] = {
452285,
},
["Boon of Water"] = {
452454,
453081,
469210,
},
["Boon of Air"] = {
452456,
},
["Boon of Fire"] = {
452460,
469209,
},
["Boon of Earth"] = {
452464,
469208,
},
["Suzerain"] = {
452862,
},
["[DNT] Overture"] = {
453341,
},
["[DNT] Beatdown"] = {
453342,
},
["Astral Form"] = {
453482,
},
["S03 - PvP - Damage Reduction Aura"] = {
453593,
},
["Feral Combat Specialization"] = {
453622,
},
["Destination: Vosh'Aranas"] = {
454204,
},
["Destination: Cen'gar"] = {
454207,
},
["Destination: Niskara"] = {
454208,
},
["Destination: Zzalrukh"] = {
454209,
},
["Destination: Evasilier"] = {
454210,
},
["Molten Obsidian Core Proc Effect"] = {
455595,
},
["[DNT] Swim Area Trigger"] = {
455823,
},
["S03 - Item - T1 - Druid - Balance 2P Bonus"] = {
455852,
},
["S03 - Item - T1 - Druid - Balance 4P Bonus"] = {
455858,
},
["S03 - Item - T1 - Druid - Balance 6P Bonus"] = {
455859,
},
["S03 - Item - T1 - Druid - Feral 2P Bonus"] = {
455864,
},
["S03 - Item - T1 - Druid - Feral 4P Bonus"] = {
455872,
},
["S03 - Item - T1 - Druid - Feral 6P Bonus"] = {
455873,
},
["Sustained Roar"] = {
455903,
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
["Higher Power"] = {
456010,
},
["S03 - Item - T1 - Druid - Restoration 2P Bonus"] = {
456194,
},
["S03 - Item - T1 - Druid - Restoration 4P Bonus"] = {
456222,
},
["S03 - Item - T1 - Druid - Restoration 6P Bonus"] = {
456322,
},
["S03 - Item - T1 - Druid - Guardian 2P Bonus"] = {
456325,
},
["S03 - Item - T1 - Druid - Guardian 4P Bonus"] = {
456328,
},
["S03 - Item - T1 - Druid - Guardian 6P Bonus"] = {
456332,
},
["S03 - Item - T1 - Hunter - Ranged 2P Bonus"] = {
456337,
},
["S03 - Item - T1 - Hunter - Melee 4P Bonus"] = {
456341,
},
["Undead Slaying"] = {
456344,
1218479,
1218587,
1219291,
1219370,
1219375,
1219485,
1226739,
},
["Dragon Slaying"] = {
456348,
},
["Elemental Slaying"] = {
456349,
},
["Demon Slaying"] = {
456352,
},
["Giant Slaying"] = {
456360,
},
["S03 - Item - T1 - Hunter - Ranged 6P Bonus"] = {
456379,
},
["S03 - Item - T1 - Hunter - Melee 2P Bonus"] = {
456389,
},
["Stalked"] = {
456393,
},
["S03 - Item - T1 - Hunter - Melee 6P Bonus"] = {
456394,
},
["S03 - Item - T1 - Mage - Damage 2P Bonus"] = {
456396,
},
["S03 - Item - T1 - Mage - Damage 4P Bonus"] = {
456398,
},
["S03 - Item - T1 - Mage - Damage 6P Bonus"] = {
456402,
},
["S03 - Item - T1 - Mage - Healer 2P Bonus"] = {
456404,
},
["Epoch's End"] = {
457870,
},
["S03 - Item - T1 - Mage - Healer 4P Bonus"] = {
456477,
},
["S03 - Item - T1 - Mage - Healer 6P Bonus"] = {
456481,
},
["S03 - Item - T1 - Paladin - Holy 2P Bonus"] = {
456488,
},
["S03 - Item - T1 - Paladin - Retribution 4P Bonus"] = {
456489,
},
["S03 - Item - T1 - Paladin - Holy 6P Bonus"] = {
456492,
},
["S03 - Item - T1 - Paladin - Retribution 2P Bonus"] = {
456494,
},
["S03 - Item - T1 - Paladin - Retribution 6P Bonus"] = {
456533,
},
["S03 - Item - T1 - Paladin - Protection 2P Bonus"] = {
456536,
},
["S03 - Item - T1 - Paladin - Protection 4P Bonus"] = {
456538,
},
["S03 - Item - T1 - Paladin - Protection 6P Bonus"] = {
456541,
},
["S03 - Item - T1 - Priest - Healer 2P Bonus"] = {
456545,
},
["S03 - Item - T1 - Priest - Healer 4P Bonus"] = {
456546,
},
["S03 - Item - T1 - Priest - Healer 6P Bonus"] = {
456547,
},
["S03 - Item - T1 - Priest - Shadow 2P Bonus"] = {
456548,
},
["[DNT] Ice Chains Effect"] = {
456635,
},
["Dispel Chains"] = {
456677,
},
["[DNT] Dispel Chains Trigger"] = {
456692,
},
["[DNT] Frijidar Scale"] = {
456694,
456695,
},
["Pilfershard - Trade Souls for Rune"] = {
456740,
},
["Diplomatic Immunity"] = {
456881,
461256,
},
["[DNT] Spawn Regurgitated Carrion"] = {
457097,
},
["[DNT] Poison Dummy Visual"] = {
457107,
},
["S03 - Item - T1 - Priest - Shadow 4P Bonus"] = {
457322,
},
["S03 - Item - T1 - Paladin - Holy 4P Bonus"] = {
457323,
},
["S03 - Item - T1 - Hunter - Ranged 4P Bonus"] = {
457324,
},
["S03 - Item - T1 - Priest - Shadow 6P Bonus"] = {
457325,
},
["S03 - Item - T1 - Rogue - Damage 2P Bonus"] = {
457329,
},
["S03 - Item - T1 - Rogue - Damage 4P Bonus"] = {
457339,
},
["S03 - Item - T1 - Rogue - Damage 6P Bonus"] = {
457344,
},
["S03 - Item - T1 - Rogue - Tank 2P Bonus"] = {
457349,
},
["S03 - Item - T1 - Rogue - Tank 4P Bonus"] = {
457440,
},
["S03 - Item - T1 - Rogue - Tank 6P Bonus"] = {
457464,
},
["Resilient"] = {
457469,
},
["S03 - Item - T1 - Shaman - Elemental/Enhancement/Restoration 2P Bonus"] = {
457475,
},
["S03 - Item - T1 - Shaman - Restoration 4P Bonus"] = {
457478,
},
["S03 - Item - T1 - Shaman - Restoration 6P Bonus"] = {
457494,
},
["S03 - Item - T1 - Shaman - Enhancement 4P Bonus"] = {
457530,
},
["S03 - Item - T1 - Shaman - Enhancement 6P Bonus"] = {
457532,
},
["S03 - Item - T1 - Shaman - Tank 2P Bonus"] = {
457540,
},
["S03 - Item - T1 - Shaman - Tank 4P Bonus"] = {
457541,
},
["S03 - Item - T1 - Shaman - Tank 6P Bonus"] = {
457544,
},
["S03 - Item - T1 - Warlock - Damage 2P Bonus"] = {
457548,
},
["S03 - Item - T1 - Warlock - Damage 4P Bonus"] = {
457549,
},
["S03 - Item - T1 - Warlock - Damage 6P Bonus"] = {
457553,
},
["Novice Frost Mage - Receive Torn Spell Notes"] = {
457559,
457560,
457561,
457563,
},
["S03 - Item - T1 - Warlock - Tank 2P Bonus"] = {
457571,
},
["S03 - Item - T1 - Warlock - Tank 4P Bonus"] = {
457572,
},
["S03 - Item - T1 - Warlock - Tank 6P Bonus"] = {
457642,
},
["S03 - Item - T1 - Warrior - Tank 2P Bonus"] = {
457645,
},
["S03 - Item - T1 - Warrior - Tank 4P Bonus"] = {
457646,
},
["Inner Fury"] = {
457648,
},
["S03 - Item - T1 - Warrior - Tank 6P Bonus"] = {
457651,
},
["S03 - Item - T1 - Warrior - Damage 2P Bonus"] = {
457652,
},
["S03 - Item - T1 - Warrior - Damage 4P Bonus"] = {
457697,
},
["Echoes of Defensive Stance"] = {
457699,
},
["Echoes of Battle Stance"] = {
457706,
},
["Echoes of Berserker Stance"] = {
457708,
},
["Defensive Forecast"] = {
457814,
},
["Battle Forecast"] = {
457816,
},
["Berserker Forecast"] = {
457817,
},
["Echoes of Gladiator Stance"] = {
457819,
},
["S03 - Item - T1 - Warrior - Damage 6P Bonus"] = {
457820,
},
["Overconfidence"] = {
457851,
},
["[DNT] Stratholme Puzzle Aura"] = {
458176,
},
["Sandworm Submerge Visual"] = {
458321,
},
["[DNT] Juvenile Sandworm - Burrow"] = {
458354,
},
["Flag Tracking Quest"] = {
458355,
459107,
461335,
461336,
468469,
469247,
1229332,
1263372,
1263980,
1294277,
1302355,
1309871,
1318780,
1318863,
1318864,
1318865,
1318866,
1318867,
1318868,
},
["[DNT] Juvenile Sandworm - Summon Dirt Mound"] = {
458392,
},
["Stalker"] = {
458403,
},
["Astral Beacon"] = {
458488,
461575,
},
["Infinite Midnight"] = {
466256,
},
["[DNT] Stratholme Clue Active"] = {
458808,
},
["[DNT] Stratholme Clue Failed"] = {
458809,
},
["Sweltering Heat"] = {
458841,
460865,
1269957,
},
["Blistering Heat"] = {
458842,
},
["Molten Heat"] = {
458843,
},
["Disarmed"] = {
458881,
},
["Recycle"] = {
458882,
},
["Josh's General Phase and Zone Aura Update"] = {
458888,
},
["Interrupt"] = {
458965,
459005,
459163,
461080,
},
["Sand Bomb"] = {
458976,
},
["Boss Kill Tracking [DNT]"] = {
458984,
458985,
458988,
458990,
458991,
458992,
458993,
458994,
459369,
459370,
459371,
459372,
459373,
459374,
459375,
459377,
459378,
459380,
459381,
459382,
459383,
459384,
459385,
459386,
459387,
459388,
459389,
459390,
459392,
459393,
459394,
459396,
459398,
459399,
459400,
459401,
459402,
459403,
459405,
459406,
459414,
459415,
459416,
459417,
459418,
459420,
459423,
459424,
459425,
459426,
459427,
459429,
459430,
459431,
459432,
459433,
459434,
459435,
459436,
459437,
459438,
461322,
462275,
462276,
462277,
462278,
462279,
462280,
1302189,
},
["Fireworks"] = {
459153,
461477,
1234895,
1252026,
},
["Force Dampeners"] = {
459165,
464743,
},
["Squire Despawn"] = {
459173,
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
["Transiting Realities"] = {
459280,
},
["Activate Auxiliary Anti-Tamper Grapplers"] = {
459293,
},
["Defense Specialization"] = {
459312,
},
["[DNT] Edu Copperbolt - Give Sonar"] = {
459340,
},
["Hanging Bat"] = {
459360,
},
["Rumbling Sand"] = {
459467,
459481,
},
["[DNT] Summon Sandworm"] = {
459487,
},
["Self-sufficient Slicing Scythe-Hooks"] = {
459498,
},
["Wing Clip Duration"] = {
459584,
},
["Cropchop"] = {
459591,
459592,
},
["Wanderer's Resolve"] = {
459610,
},
["Astral Victory"] = {
459611,
},
["Astral Perfect Victory"] = {
459612,
461355,
},
["Dedication"] = {
459614,
459615,
463000,
1237976,
},
["Rhythm of War"] = {
459616,
},
["Legacy of Valor"] = {
459617,
459618,
},
["[DNT] Spawn Challenge"] = {
459620,
460376,
460507,
460508,
460788,
461158,
461187,
461337,
461338,
462861,
1234892,
1234905,
1234908,
1240319,
},
["Swimming"] = {
459692,
},
["Priest Racial Ability"] = {
459695,
},
["Warmed Rumsey with Cream"] = {
459736,
461323,
},
["Summon Heliath"] = {
460001,
},
["Spectral Shout"] = {
460084,
460086,
},
["Warbreaker"] = {
460087,
},
["Mortal Combo"] = {
460119,
460122,
460123,
},
["Wrecking Ball"] = {
460143,
460145,
460152,
460160,
460170,
460199,
},
["Whirlwind Knockback"] = {
460144,
},
["Defender's Resolve"] = {
460171,
460200,
462230,
},
["Shadowsworn Sacrifice - Give Note"] = {
460195,
},
["Block Value 17"] = {
460229,
},
["Spiritstorm"] = {
460248,
460254,
},
["Shimmering Light"] = {
460310,
},
["(DNT) Hellscream's Phantom Spooky Visuals"] = {
460328,
},
["Dummy - Boss Kill Tracking (DNT)"] = {
460352,
},
["(DNT) Randomize Threat Target"] = {
460379,
460417,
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
["Kerosene Kick"] = {
460403,
463168,
},
["Fel-fuel Flames"] = {
460406,
},
["Chaos Chopper"] = {
460585,
460591,
461383,
461384,
461396,
461402,
},
["Enshrouding Fog"] = {
460545,
},
["Fungus Explosion"] = {
460557,
460560,
},
["(DNT) Despawn Animation"] = {
460567,
},
["Summon Dread Fungus"] = {
460577,
},
["Dread Seed"] = {
460607,
},
["Summon Dread Lasher"] = {
460612,
460676,
},
["(DNT) Pyranis Add Fog Stealth"] = {
460631,
},
["[DNT] Pyranis Fog"] = {
460654,
},
["Poisoned Sapling"] = {
460664,
},
["Summon Dread Seed"] = {
460666,
},
["Tender's Rage"] = {
460703,
},
["Mannoroth's Fury"] = {
460764,
},
["Burn Out"] = {
460772,
},
["From the Ashes"] = {
460842,
},
["Drawing Fire"] = {
460845,
460975,
461027,
461028,
461035,
461038,
461046,
461055,
},
["Fired Up"] = {
460846,
460912,
},
["(DNT) Create Magma Pool"] = {
460851,
},
["Reflect Magic"] = {
460856,
},
["Crushing Stone"] = {
460866,
461345,
},
["Doomsday"] = {
460885,
463903,
463911,
},
["Harmonic Tremor"] = {
460887,
462560,
462563,
},
["Conjure Flame"] = {
460893,
},
["Heart of Cinder"] = {
460895,
},
["Heart of Ash"] = {
460898,
462685,
},
["Frigid Current"] = {
460899,
465108,
},
["Might of Stormwind"] = {
460939,
460940,
1304678,
},
["[DNT] Calyx - Complete Quest"] = {
460989,
},
["Smoldering Shackles"] = {
461019,
},
["Sundering Shout"] = {
461043,
},
["(DNT) Check for dead Protectors"] = {
461061,
461069,
461075,
},
["Hand of Injustice"] = {
461165,
},
["Hot Blooded"] = {
461196,
},
["Eruption!"] = {
461197,
},
[" [DNT] Arcane Barrage"] = {
461239,
},
["Magmadar's Return"] = {
461268,
461270,
},
["Libram of the Consecrated"] = {
461290,
},
["Libram of the Devoted"] = {
461309,
},
["Smoldering Aegis"] = {
461302,
461303,
},
["Oath of Protection"] = {
461313,
},
["[DNT] Give Rune"] = {
461407,
},
["Single-Minded"] = {
461470,
},
["Increase Healing 76"] = {
461569,
},
["[DNT] Idol of the Huntress Dummy"] = {
461643,
},
["Shard of the Gods"] = {
461698,
},
["Desecration"] = {
1277364,
1277367,
1277417,
1277418,
1277430,
1277431,
},
["From the Firelands"] = {
461839,
},
["[DNT] Sending Pillar"] = {
461841,
461900,
461902,
461903,
461905,
461906,
},
["Increase Healing 112"] = {
461951,
},
["Increase Shadow Dam 75"] = {
461956,
},
["(DNT) Hellscream Change Color"] = {
462050,
},
["(DNT) Summon Thorn Stalker"] = {
462059,
},
["Honed Blue Dragonscale Leggings"] = {
462227,
},
["(DNT) Lasher Counter Pulse"] = {
462287,
462289,
},
["[DNT] Vengeful Wisp"] = {
462307,
462331,
},
["(DNT) Cancel Fog Aura"] = {
462316,
},
["(DNT) Heating Up"] = {
462337,
},
["[DNT] Vengeful Wisp Clear Auras"] = {
462359,
},
["(DNT) Buff All"] = {
462362,
462381,
},
["(DNT) Cogs"] = {
462370,
},
["(DNT) Remove Stone Aura"] = {
462422,
},
["(DNT) Remove Heat Aura"] = {
462423,
},
["[DNT] Dummy Visual"] = {
462561,
},
["Launch Quest"] = {
462594,
},
["(DNT) Ash and Cinder Cover Spell"] = {
462634,
},
["(DNT) Remove Heart Buffs"] = {
462701,
},
["[DNT] Teleport to Tainted Scar Exterior"] = {
462744,
},
["Elemental Slaying 75"] = {
462746,
},
["[DNT] Demon Fall Canyon Portal Effect"] = {
462781,
462787,
},
["S03 - Tuning and Overrides Passive - Paladin"] = {
462814,
466503,
},
["(DNT) Heat Level 25 Screen Effect"] = {
462831,
},
["(DNT) Heat Level 50 Screen Effect"] = {
462848,
},
["(DNT) Heat Level 75 Screen Effect"] = {
462850,
},
["(DNT) Heat Level 100 Screen Effect"] = {
462851,
},
["Cloak of Shadows"] = {
462873,
},
["[DNT] S03 - MC Raid - Teleport 01 - Entrance"] = {
463078,
},
["[DNT] S03 - MC Raid - Teleport 02 - Rune of Kress (Magmadar)"] = {
463080,
},
["[DNT] S03 - MC Raid - Teleport 03 - Rune of Mohn (Gehennas)"] = {
463082,
},
["[DNT] S03 - MC Raid - Teleport 04 - Rune of Blaz (Garr)"] = {
463085,
},
["[DNT] S03 - MC Raid - Teleport 05 - Rune of Mazj (Shazzrah)"] = {
463109,
},
["[DNT] S03 - MC Raid - Teleport 06 - Rune of Zeth (Baron Geddon)"] = {
463111,
},
["[DNT] S03 - MC Raid - Teleport 07 - Rune of Theri (Golemagg)"] = {
463112,
},
["[DNT] S03 - MC Raid - Teleport 08 - Rune of Koro (Sulfuron Harbinger)"] = {
463113,
},
["(DNT) Firefighter Threat Pulse"] = {
463165,
},
["(DNT) Remove Heat Screen Effects"] = {
463175,
},
["[DNT] S03 - MC Raid - Defeated Heat Level Message"] = {
463186,
},
["[DNT] Remove Parry"] = {
463250,
},
["[DNT] Power Bar Color"] = {
463253,
},
["ST XP Grant [DNT]"] = {
463605,
},
["(DNT) Lava Trap Animation"] = {
463772,
},
["(DNT) Lava Bubble Animation"] = {
463825,
},
["Tactician"] = {
464241,
},
["[DNT] Teleport to Storm Cliffs Exterior"] = {
464251,
464732,
},
["(DNT) Greater Fire Protection - Raid Buff"] = {
464312,
},
["(DNT) Greater Frost Protection - Raid Buff"] = {
464396,
},
["(DNT) Greater Nature Protection - Raid Buff"] = {
464418,
},
["(DNT) Greater Shadow Protection - Raid Buff"] = {
464437,
},
["(DNT) Greater Arcane Protection - Raid Buff"] = {
464439,
},
["[DNT] Drained of Blood (Instance)"] = {
464611,
},
["[DNT] Drained of Blood (Instance - Cast)"] = {
464614,
},
["[DNT] Storm Cliffs Graveyard"] = {
464730,
464731,
},
["(DNT) TMC Spawn Visuals"] = {
465003,
},
["(DNT) TMC Summoning Steam"] = {
465124,
},
["(DNT) Core Hound Summon Stalker"] = {
465273,
},
["(DNT) Dual Spec"] = {
465546,
},
["Create Campsite Accessories"] = {
465626,
},
["Clean Up Quel'Serrar Era to SoD [DNT]"] = {
465693,
},
["Test Summon Boss Creature"] = {
465779,
},
["Winterspring Survival Fade Out"] = {
465841,
},
["Create Campsite Accessories - Fur Rug"] = {
465944,
},
["Create Campsite Accessories - Small Campfire"] = {
465945,
},
["Create Campsite Accessories - Meat Rack"] = {
465946,
},
["(DNT) Music Beat - TEST"] = {
465973,
},
["(DNT) Music Off Beat - TEST"] = {
465975,
},
["(DNT) Overture"] = {
465994,
},
["Infiltration"] = {
466061,
},
["Spotted!"] = {
466062,
},
["Bronze Trial"] = {
466071,
},
["(DNT) Bronze Affix Manager"] = {
466084,
},
["[DNT] Mana Beam Visual I"] = {
466108,
},
["[DNT] Explosion Visual"] = {
466123,
},
["[DNT] Mana Beam Visual II"] = {
466126,
},
["Red Trial"] = {
466261,
},
["Blue Trial"] = {
466277,
},
["(DNT) Experimental AoE - Spell School Check"] = {
466307,
},
["(DNT) Experimental Boss Buff - Strength"] = {
466312,
},
["Green Trial"] = {
466416,
},
["Toxic Pool"] = {
466457,
1233915,
},
["(DNT) Green Affix Pool Visuals"] = {
466494,
},
["(DNT) Bronze Essence Warning Visual"] = {
466600,
},
["(DNT) Bronze Essence Warning Visual Reversed"] = {
466603,
},
["Convalescence"] = {
466655,
},
["(DNT) Experimental Boss Buff - Attack Speed"] = {
466669,
},
["(DNT) Experimental Boss Buff - Bonus Armor"] = {
466670,
},
["(DNT) Experimental Boss Buff - Health Regeneration"] = {
466672,
},
["(DNT) Experimental Boss Buff - Spell Power"] = {
466674,
},
["(DNT) Experimental Boss Buff - Spell Resistance"] = {
466675,
},
["(DNT) Varmot moustache visual"] = {
466764,
},
["Combo"] = {
466842,
466843,
466850,
466853,
},
["[DNT] Power Bar Color (TCV Raid)"] = {
466913,
},
["[DNT] Evocation Dummy"] = {
466924,
},
["Red Essence"] = {
467012,
},
["Blue Essence"] = {
467013,
},
["Green Essence"] = {
467015,
},
["Blessing of Bethekk"] = {
467042,
467049,
},
["Black Essence"] = {
467045,
467047,
},
["S03 - Item - T2 - Druid - Balance 2P Bonus"] = {
467077,
},
["S03 - Item - T2 - Druid - Balance 4P Bonus"] = {
467084,
},
["[DNT] Elsewhen Torch Active"] = {
467085,
},
["Astral Power"] = {
467088,
},
["S03 - Item - T2 - Druid - Balance 6P Bonus"] = {
467090,
},
["Blessing of Hir'eek"] = {
467101,
},
["Blessing of Shirvallah"] = {
467125,
},
["Hybrid Healing/Spell Dam 46/16"] = {
467142,
},
["Hybrid Healing/Spell Dam 37/13"] = {
467143,
},
["Hybrid Healing/Spell Dam 40/14"] = {
467144,
},
["Heartstrike"] = {
467146,
},
["Hybrid Healing/Spell Dam 66/22"] = {
467166,
},
["S03 - Item - T2- Druid - Restoration 4P Bonus"] = {
467203,
},
["S03 - Item - T2- Druid - Restoration 6P Bonus"] = {
467205,
},
["S03 - Item - T2- Druid - Restoration 6P Bonus Moonkin Effect"] = {
467206,
},
["S03 - Item - T2- Druid - Feral 2P Bonus"] = {
467207,
},
["S03 - Item - T2- Druid - Feral 4P Bonus"] = {
467208,
},
["S03 - Item - T2- Druid - Feral 4P Bonus Tiger's Fury Effect"] = {
467209,
},
["S03 - Item - T2- Druid - Feral 6P Bonus"] = {
467211,
},
["S03 - Item - T2- Druid - Guardian 2P Bonus"] = {
467216,
},
["S03 - Item - T2- Druid - Guardian 2P Bonus Maul Effect"] = {
467217,
},
["S03 - Item - T2- Druid - Guardian 4P Bonus"] = {
467221,
},
["S03 - Item - T2- Druid - Guardian 6P Bonus"] = {
467227,
},
["S03 - Item - T2- Hunter - Ranged 2P Bonus"] = {
467235,
},
["Blessing of Shadra"] = {
467259,
467269,
},
["[DNT] Elsewhen Torch Control - Periodic"] = {
467264,
},
["Summon Storm Mender"] = {
467265,
467266,
467267,
467268,
},
["Tempest"] = {
467457,
},
["Summon Spawn of Shadra"] = {
467276,
467290,
},
["[DNT] Elsewhen Torch Control - Target Player"] = {
467282,
},
["S03 - Item - T2- Hunter - Ranged 4P Bonus"] = {
467312,
},
["Hybrid Healing/Spell Dam 35/12"] = {
467318,
},
["S03 - Item - T2- Hunter - Ranged 6P Bonus"] = {
467326,
},
["S03 - Item - T2- Hunter - Melee 2P Bonus"] = {
467329,
},
["Hybrid Healing/Spell Dam 64/22"] = {
467330,
},
["Clever Strikes"] = {
467331,
},
["Hybrid Healing/Spell Dam 77/26"] = {
467332,
},
["S03 - Item - T2- Hunter - Melee 4P Bonus"] = {
467333,
},
["S03 - Item - T2- Hunter - Melee 6P Bonus"] = {
467334,
},
["Red Flight"] = {
467362,
},
["Green Flight"] = {
467363,
},
["Tempest Summons"] = {
467382,
467450,
467451,
467452,
},
["S03 - Item - T2 - Mage - Damage 2P Bonus"] = {
467387,
},
["S03 - Item - T2 - Mage - Damage 4P Bonus"] = {
467388,
},
["S03 - Item - T2 - Mage - Damage 6P Bonus"] = {
467399,
},
["S03 - Item - T2 - Mage - Healer 2P Bonus"] = {
467401,
},
["S03 - Item - T2 - Mage - Healer 4P Bonus"] = {
467405,
},
["Hybrid Healing/Spell Dam 53/18"] = {
467430,
},
["Hybrid Healing/Spell Dam 62/21"] = {
467437,
},
["Hybrid Healing/Spell Dam 26/9"] = {
467443,
},
["Dismiss Pet Instant"] = {
467480,
},
["[DNT] Tempest Tracking"] = {
467488,
},
["Wildfire"] = {
467491,
},
["S03 - Item - T2 - Mage - Healer 6P Bonus"] = {
467494,
},
["S03 - Item - T2 - Paladin - Holy 2P Bonus"] = {
467506,
},
["S03 - Item - T2 - Paladin - Holy 4P Bonus"] = {
467507,
},
["S03 - Item - T2 - Paladin - Holy 6P Bonus"] = {
467513,
},
["S03 - Item - T2 - Paladin - Retribution 2P Bonus"] = {
467518,
},
["S03 - Item - T2 - Paladin - Retribution 4P Bonus"] = {
467526,
},
["S03 - Item - T2 - Paladin - Retribution 6P Bonus"] = {
467529,
},
["S03 - Item - T2 - Paladin - Protection 2P Bonus"] = {
467531,
},
["S03 - Item - T2 - Paladin - Protection 4P Bonus"] = {
467532,
},
["S03 - Item - T2 - Paladin - Protection 6P Bonus"] = {
467536,
},
["S03 - Item - T2 - Priest - Healer 2P Bonus"] = {
467539,
},
["Deliverance"] = {
467543,
},
["S03 - Item - T2 - Priest - Healer 4P Bonus"] = {
467544,
},
["Quake Knockback"] = {
467545,
},
["Hybrid Healing/Spell Dam 75/25"] = {
467549,
},
["Hybrid Healing/Spell Dam 44/15"] = {
467550,
},
["The Storm"] = {
467554,
},
["S03 - Item - T2 - Priest - Healer 6P Bonus"] = {
467586,
},
["S03 - Item - T2 - Priest - Shadow 2P Bonus"] = {
467604,
},
["S03 - Item - T2 - Priest - Shadow 4P Bonus"] = {
467608,
},
["S03 - Item - T2 - Priest - Shadow 6P Bonus"] = {
467624,
},
["Hybrid Healing/Spell Dam 33/11"] = {
467647,
},
["Hybrid Healing/Spell Dam 22/8"] = {
467651,
},
["S03 - Item - T2 - Rogue - Damage 2P Bonus"] = {
467708,
},
["Stop!"] = {
467732,
467747,
},
["S03 - Item - T2 - Rogue - Damage 4P Bonus"] = {
467737,
},
["S03 - Item - T2 - Rogue - Damage 6P Bonus"] = {
467739,
},
["Primal Blessing Trigger"] = {
467743,
},
["S03 - Item - T2 - Rogue - Tank 2P Bonus"] = {
467746,
},
["Go!"] = {
467764,
467765,
},
["S03 - Item - T2 - Rogue - Tank 4P Bonus"] = {
467797,
},
["S03 - Item - T2 - Rogue - Tank 6P Bonus"] = {
467803,
},
["S03 - Item - T2 - Shaman - Restoration 2P Bonus"] = {
467804,
},
["Fatality"] = {
467805,
1222487,
1249725,
},
["S03 - Item - T2 - Shaman - Restoration 4P Bonus"] = {
467809,
},
["S03 - Item - T2 - Shaman - Restoration 6P Bonus"] = {
467814,
},
["S03 - Item - T2 - Shaman - Elemental 2P Bonus"] = {
467818,
},
["S03 - Item - T2 - Shaman - Elemental 4P Bonus"] = {
467823,
},
["Hybrid Healing/Spell Dam 29/10"] = {
467828,
},
["Hybrid Healing/Spell Dam 15/5"] = {
467830,
},
["Halberd of Smiting"] = {
467835,
},
["S03 - Item - T2 - Shaman - Elemental 6P Bonus"] = {
467863,
},
["Periodic Quest Reset"] = {
467873,
},
["S03 - Item - T2 - Shaman - Enhancement 2P Bonus"] = {
467877,
},
["S03 - Item - T2 - Shaman - Enhancement 4P Bonus"] = {
467879,
},
["Stormfury"] = {
467880,
},
["S03 - Item - T2 - Shaman - Enhancement 6P Bonus"] = {
467882,
},
["S03 - Item - T2 - Shaman - Tank 2P Bonus"] = {
467889,
},
["Magical Stone - Display"] = {
467896,
},
["[DNT] Lightning Strike"] = {
467899,
},
["S03 - Item - T2 - Shaman - Tank 4P Bonus"] = {
467909,
},
["S03 - Item - T2 - Shaman - Tank 6P Bonus"] = {
467916,
},
["S03 - Item - T2 - Warlock - Damage 2P Bonus"] = {
467917,
},
["S03 - Item - T2 - Warlock - Damage 4P Bonus"] = {
467983,
},
["S03 - Item - T2 - Warlock - Damage 6P Bonus"] = {
467988,
},
["S03 - Item - T2 - Warlock - Tank 2P Bonus"] = {
468028,
},
["[DNT] Teleport to Crystal Vale Interior"] = {
468030,
},
["[DNT] Essence of Fire - Fight"] = {
468038,
},
["[DNT] Essence of Frost - Fight"] = {
468039,
},
["S03 - Item - T2 - Warlock - Tank 4P Bonus"] = {
468046,
468048,
},
["Fire Puzzle Area Trigger"] = {
468049,
},
["Frost Puzzle Area Trigger"] = {
468050,
},
["S03 - Item - T2 - Warlock - Tank 6P Bonus"] = {
468061,
},
["S03 - Item - T2 - Warrior - Protection 2P Bonus"] = {
468065,
},
["Thrill of Battle"] = {
468066,
469260,
},
["S03 - Item - T2 - Warrior - Protection 4P Bonus"] = {
468067,
},
["S03 - Item - T2 - Warrior - Protection 6P Bonus"] = {
468069,
},
["Retaliate"] = {
468071,
},
["S03 - Item - T2 - Warrior - Damage 2P Bonus"] = {
468072,
},
["Beast Slaying 99"] = {
468165,
},
["Dragon Slaying 60"] = {
468166,
},
["Demon Slaying 141"] = {
468175,
},
["Took Hit"] = {
468181,
},
["Frenzy Effect"] = {
468183,
},
["Roll Over!"] = {
468197,
468198,
468594,
},
["Hybrid Healing/Spell Dam 59/20"] = {
468224,
},
["S03 - Item - T2 - Warrior - Damage 4P Bonus"] = {
468235,
},
["S03 - Item - T2 - Warrior - Damage 6P Bonus"] = {
468236,
},
["Valxx Cracklequil - Receive Scroll of Lesser Spatial Mending"] = {
468240,
},
["Twin Blades of the Hakkari"] = {
468255,
468256,
},
["Increased Pet Damage +2%"] = {
468269,
},
["Increased Pet Damage +1%"] = {
468271,
},
["Increased Holy Hit Chance 3"] = {
468275,
},
["Increased Spell  Hit Chance 2"] = {
468277,
},
["(DNT) DEBUG - Destroy Egg"] = {
468297,
},
["[DNT] Fire Trail Effect"] = {
468300,
},
["[DNT] Fire Trail"] = {
468301,
},
["Animist's Balance"] = {
468316,
},
["Animist's Fury"] = {
468320,
},
["Animist's Roar"] = {
468322,
},
["Syncretist's Seal"] = {
468327,
},
["Syncretist's Crest"] = {
468331,
},
["Syncretist's Emblem"] = {
468336,
},
["Prophetic Curse"] = {
468343,
},
["Death's Advance"] = {
468348,
},
["Vodouisant's Embrace"] = {
468350,
},
["Vodouisant's Shroud"] = {
468352,
},
["Vodouisant's Charm"] = {
468358,
},
["Vodouisant's Vigilance"] = {
468361,
},
["Hoodoo Curse"] = {
468367,
},
["Presence of Valor"] = {
468375,
},
["Summon Vessel of Rebirth"] = {
468381,
},
["Falcon's Fury"] = {
468382,
},
["S03 - Item - ZG - Druid - Balance 2P Bonus"] = {
468395,
},
["S03 - Item - ZG - Mage - Frost 2P Bonus"] = {
468397,
},
["S03 - Item - ZG - Priest - Discipline 2P Bonus"] = {
468398,
},
["S03 - Item - ZG - Warlock - Demonology 2P Bonus"] = {
468400,
},
["S03 - Item - ZG - Paladin - Caster 2P Bonus"] = {
468401,
},
["S03 - Item - ZG - Hunter - Beastmaster 2P Bonus"] = {
468407,
},
["S03 - Item - ZG - Rogue - Dagger 2P Bonus"] = {
468409,
},
["S03 - Item - ZG - Shaman - Tank 2P Bonus"] = {
468411,
},
["S03 - Item - ZG - Warrior - Gladiator 2P Bonus"] = {
468412,
},
["S03 - Item - ZG - Druid - Balance 3P Bonus"] = {
468415,
},
["S03 - Item - ZG - Druid - Balance 5P Bonus"] = {
468416,
},
["S03 - Item - ZG - Hunter - Beastmaster 3P Bonus"] = {
468417,
},
["S03 - Item - ZG - Hunter - Beastmaster 5P Bonus"] = {
468418,
},
["S03 - Item - ZG - Mage - Frost 3P Bonus"] = {
468425,
},
["S03 - Item - ZG - Mage - Frost 5P Bonus"] = {
468427,
},
["S03 - Item - ZG - Paladin - Caster 3P Bonus"] = {
468428,
},
["S03 - Item - ZG - Paladin - Caster 5P Bonus"] = {
468431,
},
["S03 - Item - ZG - Priest - Discipline 3P Bonus"] = {
468433,
},
["S03 - Item - ZG - Priest - Discipline 5P Bonus"] = {
468434,
},
["S03 - Item - ZG - Rogue - Dagger 3P Bonus"] = {
468436,
},
["S03 - Item - ZG - Rogue - Dagger 5P Bonus"] = {
468438,
},
["S03 - Item - ZG - Shaman - Tank 3P Bonus"] = {
468441,
},
["S03 - Item - ZG - Shaman - Tank 5P Bonus"] = {
468445,
},
["S03 - Item - ZG - Warlock - Demonology 3P Bonus"] = {
468446,
},
["S03 - Item - ZG - Warlock - Demonology 5P Bonus"] = {
468447,
},
["S03 - Item - ZG - Warrior - Gladiator 3P Bonus"] = {
468452,
},
["S03 - Item - ZG - Warrior - Gladiator 5P Bonus"] = {
468453,
468455,
},
["S03 - Flag Tracking Quest"] = {
468463,
},
["Unmaking the Simulacrum"] = {
468465,
},
["[DNT] Faerie Flare"] = {
468467,
},
["[DNT] Faerie Light"] = {
468468,
},
["(DNT) Teleport"] = {
468495,
},
["Hybrid Healing/Spell Dam 51/17"] = {
468590,
},
["Hybrid Healing/Spell Dam 42/14"] = {
468592,
},
["Hybrid Healing/Spell Dam 31/11"] = {
468621,
},
["Start The Depleted Scythe"] = {
468643,
},
["Silithid Darter"] = {
468667,
},
["Hybrid Healing/Spell Dam 128/43"] = {
468688,
},
["Xirath - Give Suspicious Supplies"] = {
468707,
},
["Gla'sir Hybrid Healing/Spell Dam 144/77"] = {
468714,
},
["Lasso Target"] = {
468733,
},
["Power of Hakkar"] = {
468746,
},
["Healing Specialization"] = {
468758,
},
["Meditation Specialization"] = {
468762,
},
["Hybrid Healing/Spell Dam 55/19"] = {
468764,
},
["Memory of Gri'lek"] = {
468774,
},
["Memory of Hazza'rah"] = {
468775,
},
["Memory of Renataki"] = {
468776,
},
["Memory of Wushoolay"] = {
468777,
},
["Summon Gurubashi Hero"] = {
468778,
},
["Gathering Storm"] = {
468781,
},
["Tim's Test Aoe Spell"] = {
468783,
},
["Increase Shadow and Arcane Dam 34"] = {
468785,
},
["Savage Maul"] = {
468823,
},
["Summoning"] = {
1278934,
},
["Create Soul of Mischief"] = {
468850,
},
["Create Soul of the Void"] = {
468851,
},
["Create Soul of Enthralling"] = {
468852,
},
["Create Soul of Devouring"] = {
468854,
},
["Xirath - Progress Quest"] = {
468919,
},
["Windstriker"] = {
468971,
},
["Tied Up"] = {
468999,
},
["<DNT> Senna's Test Spell"] = {
469005,
},
["Summon Abandoned Voidwalker"] = {
469009,
},
["Rage of the Suzerain"] = {
469025,
},
["(DNT) Cosmetic Chains - Bear"] = {
469047,
},
["Summon Bearthold"] = {
469049,
469266,
},
["Summon Felhound"] = {
469053,
},
["Fel Portal Creation"] = {
469075,
},
["Initialize Corrupted Blood"] = {
469077,
},
["Summon Roary"] = {
469106,
},
["Summon Anne Tenna"] = {
469107,
},
["(DNT) Cosmetic Chains - Tiger"] = {
469112,
},
["(DNT) Cosmetic Chains - Silithid"] = {
469113,
},
["Hybrid Healing/Spell Dam 68/23"] = {
469133,
},
["Truthbearer Hybrid Healing/Spell Dam 144/77"] = {
469138,
},
["Peregrine"] = {
471487,
},
["Quick Strikes"] = {
469144,
1299448,
},
["[DNT] Grow Seedling"] = {
469149,
},
["[DNT] Seedling General Trigger"] = {
469151,
},
["[DNT] Seedling of Growth"] = {
469152,
},
["[DNT] Seedling of Restoration"] = {
469153,
},
["[DNT] Seedling of Healing"] = {
469154,
},
["Ritual"] = {
469159,
1260566,
},
["DNT"] = {
469190,
470317,
470454,
1237636,
1308018,
1310349,
},
["Portal to Old Andorhal"] = {
469162,
469593,
471150,
},
["You're a Ghoul!"] = {
469166,
},
["Lying Low"] = {
469182,
},
["Hybrid Healing/Spell Dam 42/22"] = {
469223,
},
["Fel Invigoration"] = {
469230,
},
["Guarded by Ice"] = {
469239,
},
["Gobmogrified"] = {
472891,
},
["(DNT) Bear Sleep Anim"] = {
469278,
},
["(DNT) Silithid Sleep Anim"] = {
469305,
},
["[DNT] Random Volley"] = {
469334,
},
["Hybrid Healing/Spell Dam 84/28"] = {
469410,
},
["Hybrid Healing/Spell Dam 70/24"] = {
469414,
},
["[DNT] Soul of Mischief"] = {
469436,
},
["[DNT] Soul of the Void"] = {
469440,
},
["[DNT] Soul of Enthralling"] = {
469441,
},
["[DNT] Soul of Devouring"] = {
469442,
},
["[DNT] Soul of Des'Altek"] = {
469444,
},
["Hybrid Healing/Spell Dam 48/16"] = {
469481,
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
["(DNT) Cancel Aura"] = {
469492,
1240331,
1254874,
},
["Hybrid Healing/Spell Dam 90/30"] = {
469493,
},
["[DNT] Xirath - Delay - Give Suspicious Supplies"] = {
469496,
},
["[DNT] Xirath - Delay - Progress Quest"] = {
469497,
},
["[DNT] Cosmetic Cleave"] = {
469569,
},
["[DNT] Magma Spawn"] = {
469606,
469626,
},
["(DNT) Threat Pulse"] = {
469634,
},
["Detect Greater Invisibility"] = {
469668,
},
["Ending Azgaloth"] = {
469670,
},
["Call Aeonas"] = {
469706,
},
["(DNT) Vehicle Force Cast"] = {
469709,
469717,
470187,
},
["(DNT) Move to Vehicle"] = {
469710,
470188,
1230548,
},
["[DNT] Personal Phase Aura"] = {
469788,
470807,
},
["Teleport to Zul'Gurub DND"] = {
469872,
},
["[DNT] Teleport to Zul'Gurub"] = {
469873,
},
["[DNT] Detect Invisibility"] = {
469884,
},
["(DNT) Flare Breath Area Trigger Visuals"] = {
470029,
},
["[DNT] Riosus"] = {
470036,
470051,
},
["Totem of Raging Storms"] = {
470082,
},
["Sated"] = {
470085,
1243845,
},
["Loa Summon"] = {
470101,
},
["Totem of Storm and Fire"] = {
470104,
},
["[DNT] Red Whelp Summon Visual"] = {
470118,
},
["[DNT] Create Dragontooth Blade"] = {
470160,
},
["[DNT] Red Whelp Spawn Spell"] = {
470163,
},
["[DNT] Resurrection Sickness Prevention"] = {
470199,
},
["Totem of Conductive Currents"] = {
470272,
},
["Libram of Wrath"] = {
470271,
},
["Demonic Aegis"] = {
1235316,
},
["[DNT] Effect"] = {
470338,
470455,
},
["Increased Spell Damage"] = {
470361,
},
["Increased Healing Power"] = {
470367,
},
["Bounding Shadow"] = {
1223456,
},
["[DNT] Dummy Aura Warrior"] = {
470500,
},
["Nether Strike"] = {
470535,
1222207,
},
["Complete Quest"] = {
470713,
1220499,
1220559,
1220883,
},
["[DNT] S03 - ZG Raid - Hakkar Defeated Priest Tracking Message"] = {
470793,
},
["[DNT] S03 - BWL Raid - Trial Tracking Message"] = {
470795,
},
["[DNT] Combat Check"] = {
471050,
471051,
1230549,
},
["[DNT] Riosustrasz Fight Initialization"] = {
471056,
},
["[DNT] Cancel Aura"] = {
471152,
},
["(DNT) Darkness Test - Within Light"] = {
471516,
},
["[DNT]"] = {
471535,
},
["Shadowflame Visual [DNT]"] = {
471570,
},
["Zila Amanemodas"] = {
471699,
},
["[DNT] Essence of Fire"] = {
472508,
},
["(DNT) Update Tap List"] = {
472512,
},
["Gilded Scarab Visual"] = {
472642,
},
["Break Targeting"] = {
472674,
},
["Treasure Scarab Retreat"] = {
472686,
},
["Escape!"] = {
472692,
},
["Retreat Fanfare"] = {
472709,
},
["Treasure Scarab - Spawn"] = {
472717,
},
["[DNT] Teleport to BWL GY"] = {
472900,
},
["Horn of the Dawn"] = {
473387,
},
["Might of Blackrock"] = {
473441,
},
["Cleansed Firewater"] = {
473469,
},
["Dreams of Zandalar"] = {
473476,
},
["Lasso"] = {
473568,
473570,
},
["Combat Training"] = {
473698,
},
["Summon Light Green Qiraji Battle Tank"] = {
473848,
473853,
473855,
},
["Gilded Demise"] = {
473849,
},
["Summon Dark Blue Qiraji Battle Tank"] = {
473858,
473859,
473860,
},
["Summon Light Blue Qiraji Battle Tank"] = {
473869,
473870,
473871,
},
["Summon Orange Qiraji Battle Tank"] = {
473874,
473875,
473877,
},
["Summon Twilight Qiraji Battle Tank"] = {
473882,
473886,
473887,
},
["Swarming Thoughts"] = {
474146,
},
["Qiraji Prophets"] = {
474210,
},
["Thunder"] = {
474564,
},
["Hybrid Healing/Spell Dam 144/47"] = {
474727,
},
["S03 - Item - TAQ - Druid - Restoration 2P Bonus"] = {
1213159,
},
["S03 - Item - TAQ - Druid - Restoration 4P Bonus"] = {
1213160,
},
["Genesis"] = {
1223081,
},
["S03 - Item - TAQ - Druid - Balance 2P Bonus"] = {
1213164,
},
["S03 - Item - TAQ - Druid - Balance 4P Bonus"] = {
1213167,
},
["S03 - Item - TAQ - Druid - Feral 2P Bonus"] = {
1213171,
},
["Death Aura"] = {
1213172,
},
["S03 - Item - TAQ - Druid - Feral 4P Bonus"] = {
1213174,
},
["Tooth and Claw"] = {
1213176,
1213177,
},
["S03 - Item - TAQ - Druid - Guardian 2P Bonus"] = {
1213188,
},
["Animal Fury"] = {
1213190,
},
["S03 - Item - TAQ - Druid - Guardian 4P Bonus"] = {
1213196,
},
["S03 - Item - RAQ - Druid - Feral 3P Bonus"] = {
1213201,
},
["Resolve of the Battleguard"] = {
1213240,
},
["S03 - Item - TAQ - Hunter - Ranged 4P Bonus"] = {
1213246,
},
["Curse of Despair"] = {
1213254,
1213255,
},
["Curse of Decay"] = {
1213257,
},
["Curse of Madness"] = {
1213260,
1213261,
1213263,
},
["Increased Expertise 1"] = {
1213288,
},
["Increased Expertise 2"] = {
1213289,
1234042,
1234807,
},
["Increased Expertise 3"] = {
1213290,
},
["S03 - Item - TAQ - Hunter - Ranged 2P Bonus"] = {
1213306,
},
["S03 - Item - TAQ - Hunter - Melee 2P Bonus"] = {
1213307,
},
["S03 - Item - TAQ - Hunter - Melee 4P Bonus"] = {
1213309,
},
["S03 - Item - RAQ - Hunter - Beastmastery 3P Bonus"] = {
1213310,
},
["S03 - Item - TAQ - Mage - Arcane 2P Bonus"] = {
1213312,
},
["S03 - Item - TAQ - Mage - Arcane 4P Bonus"] = {
1213314,
},
["S03 - Item - TAQ - Mage - Fire 2P Bonus"] = {
1213318,
},
["S03 - Item - TAQ - Mage - Fire 4P Bonus"] = {
1213319,
},
["S03 - Item - RAQ - Mage - Fire 3P Bonus"] = {
1213321,
},
["Temp MC test"] = {
1213342,
},
["S03 - Item - TAQ - Paladin - Holy 2P Bonus"] = {
1213349,
},
["S03 - Item - TAQ - Paladin - Holy 4P Bonus"] = {
1213353,
},
["Test MC"] = {
1213362,
},
["Timeworn Strike"] = {
1213381,
},
["Timeworn Shot"] = {
1213393,
},
["S03 - Item - TAQ - Paladin - Retribution 2P Bonus"] = {
1213397,
},
["Timeworn Spell"] = {
1214225,
1214239,
1214244,
1214245,
},
["Timeworn Healing"] = {
1214220,
},
["S03 - Item - TAQ - Paladin - Retribution 4P Bonus"] = {
1213406,
},
["Timeworn Expertise"] = {
1214218,
},
["S03 - Item - TAQ - Paladin - Protection 2P Bonus"] = {
1213410,
},
["S03 - Item - TAQ - Paladin - Protection 4P Bonus"] = {
1213413,
},
["Shielded in Righteousness"] = {
1213461,
},
["S03 - Item - RAQ - Paladin - Retribution 3P Bonus"] = {
1213467,
},
["Living Stats"] = {
1213613,
},
["S03 - Item - TAQ - Priest - Healer 2P Bonus"] = {
1213624,
},
["S03 - Item - TAQ - Priest - Healer 4P Bonus"] = {
1213631,
},
["S03 - Item - TAQ - Priest - Shadow 2P Bonus"] = {
1213675,
},
["S03 - Item - TAQ - Priest - Shadow 4P Bonus"] = {
1213705,
},
["S03 - Item - RAQ - Priest - Shadow 3P Bonus"] = {
1213708,
},
["S03 - Item - TAQ - Rogue - Damage 2P Bonus"] = {
1213713,
},
["S03 - Item - TAQ - Rogue - Damage 4P Bonus"] = {
1213714,
},
["Light Column"] = {
1213725,
},
["S03 - Item - TAQ - Rogue - Tank 2P Bonus"] = {
1213754,
},
["S03 - Item - TAQ - Rogue - Tank 4P Bonus"] = {
1213759,
},
["Blood Barrier"] = {
1213761,
1213762,
},
["S03 - Item - RAQ - Rogue - Damage 3P Bonus"] = {
1213763,
},
["S03 - Item - TAQ - Shaman - Restoration 2P Bonus"] = {
1213810,
},
["Increase Spell Dam 10"] = {
1213830,
},
["S03 - Item - TAQ - Shaman - Restoration 4P Bonus"] = {
1213894,
},
["S03 - Item - TAQ - Shaman - Elemental 2P Bonus"] = {
1213900,
},
["S03 - Item - TAQ - Shaman - Elemental 4P Bonus"] = {
1213902,
},
["S03 - Item - TAQ - Shaman - Enhancement 2P Bonus"] = {
1213910,
},
["S03 - Item - TAQ - Shaman - Enhancement 4P Bonus"] = {
1213918,
},
["S03 - Item - TAQ - Shaman - Tank 2P Bonus"] = {
1213930,
},
["Stormbraced"] = {
1213934,
},
["S03 - Item - TAQ - Shaman - Tank 4P Bonus"] = {
1213937,
},
["Pack Leader"] = {
1213939,
},
["S03 - Item - RAQ - Shaman - Elemental 3P Bonus"] = {
1213957,
},
["Recharging"] = {
1213968,
},
["Desolation"] = {
1214037,
},
["Caustic Emanations"] = {
1214050,
},
["Caustic Bolt"] = {
1214055,
},
["Unyielding Aura"] = {
1214070,
},
["S03 - Item - TAQ - Warlock - Damage 2P Bonus"] = {
1214085,
},
["S03 - Item - TAQ - Warlock - Damage 4P Bonus"] = {
1214087,
},
["Infernalist"] = {
1214088,
},
["S03 - Item - TAQ - Warlock - Tank 2P Bonus"] = {
1214091,
},
["S03 - Item - TAQ - Warlock - Tank 4P Bonus"] = {
1214095,
},
["Divergent Lightning"] = {
1214136,
},
["S03 - Item - RAQ - Warlock - Tank 3P Bonus"] = {
1214151,
},
["Spreading Pain"] = {
1214156,
},
["S03 - Item - TAQ - Warrior - Damage 2P Bonus"] = {
1214159,
},
["S03 - Item - TAQ - Warrior - Tank 2P Bonus"] = {
1214160,
},
["S03 - Item - TAQ - Warrior - Tank 4P Bonus"] = {
1214162,
},
["S03 - Item - TAQ - Warrior - Damage 4P Bonus"] = {
1214163,
},
["S03 - Item - RAQ - Warrior - Tank 3P Bonus"] = {
1214165,
},
["Bloodthirsty"] = {
1214166,
},
["Occult Poison II"] = {
1214168,
},
["Hybrid Healing/Spell Dam 189/63"] = {
1214204,
},
["Totem of Life"] = {
1214294,
},
["Hybrid Healing/Spell Dam 2/1"] = {
1214389,
},
["Hybrid Healing/Spell Dam 4/2"] = {
1214390,
},
["Hybrid Healing/Spell Dam 7/3"] = {
1214391,
},
["Hybrid Healing/Spell Dam 9/3"] = {
1214392,
},
["Hybrid Healing/Spell Dam 11/4"] = {
1214393,
},
["Hybrid Healing/Spell Dam 13/5"] = {
1214394,
},
["Hybrid Healing/Spell Dam 18/6"] = {
1214395,
},
["Hybrid Healing/Spell Dam 20/7"] = {
1214397,
},
["Hybrid Healing/Spell Dam 24/8"] = {
1214398,
},
["Hybrid Healing/Spell Dam 57/19"] = {
1214399,
},
["Hybrid Healing/Spell Dam 73/25"] = {
1214400,
},
["Hybrid Healing/Spell Dam 79/27"] = {
1214402,
},
["Hybrid Healing/Spell Dam 81/27"] = {
1214403,
},
["Hybrid Healing/Spell Dam 86/29"] = {
1214405,
},
["Hybrid Healing/Spell Dam 88/30"] = {
1214406,
},
["Hybrid Healing/Spell Dam 92/31"] = {
1214407,
},
["Hybrid Healing/Spell Dam 95/32"] = {
1214408,
},
["Hybrid Healing/Spell Dam 97/32"] = {
1214409,
},
["Hybrid Healing/Spell Dam 99/33"] = {
1214410,
},
["Hybrid Healing/Spell Dam 101/34"] = {
1214411,
},
["Hybrid Healing/Spell Dam 103/35"] = {
1214413,
},
["Hybrid Healing/Spell Dam 106/35"] = {
1214416,
},
["Hybrid Healing/Spell Dam 108/36"] = {
1214417,
},
["Hybrid Healing/Spell Dam 110/37"] = {
1214418,
},
["Hybrid Healing/Spell Dam 161/54"] = {
1214421,
},
["Hybrid Healing/Spell Dam 153/51"] = {
1214422,
},
["Hybrid Healing/Spell Dam 136/45"] = {
1214427,
},
["Hybrid Healing/Spell Dam 120/40"] = {
1214428,
},
["Hybrid Healing/Spell Dam 112/37"] = {
1214432,
},
["Spiritual Protection"] = {
1214451,
1215358,
1234812,
},
["[DNT] Despair Illusion"] = {
1214681,
},
["[DNT] Illusion of Despair"] = {
1214691,
},
["[DNT] Illusion Selection"] = {
1214725,
1214727,
},
["[DNT] Copy"] = {
1214811,
1214844,
},
["[DNT] Speed"] = {
1214851,
},
["[DNT] Periodic Demon Checker"] = {
1214867,
},
["(DNT) Emeriss Faction Check"] = {
1214869,
},
["Weapon Damage 02"] = {
1214917,
},
["Weapon Damage 01"] = {
1214918,
},
["Increase Holy Dam 59"] = {
1214955,
},
["[DNT] Modify Health & Damage"] = {
1214958,
},
["[DNT] Curse of Decay"] = {
1215061,
},
["Hybrid Healing/Spell Dam 76/26"] = {
1215198,
},
["Timeworn Pyromancy"] = {
1215405,
},
["(DNT) Poison Cloud Pool"] = {
1215420,
},
["[DNT] Character Visual"] = {
1215425,
1215428,
1215430,
1215432,
1215435,
1215436,
1215438,
1215440,
1215442,
1215445,
1215447,
1215448,
1215450,
1215452,
1215455,
1217835,
},
["[DNT] Gong of Fortune Activate"] = {
1215427,
1215429,
1215431,
1215433,
1215434,
1215437,
1215439,
1215441,
1215443,
1215444,
1215446,
1215449,
1215451,
1215453,
1215454,
},
["Void-Touched Visual [DNT]"] = {
1215457,
},
["[DNT] Madness Tracker"] = {
1215491,
1215742,
1216028,
1216029,
1216030,
1216031,
1216032,
},
["[DNT] Find Players"] = {
1215516,
1216033,
1216043,
1216047,
1216049,
1216051,
1216053,
},
["[DNT] Player Death"] = {
1215578,
1216359,
},
["Enter Hyjal"] = {
1215866,
1215978,
},
["Exit Hyjal"] = {
1215867,
1215980,
},
["Demonic Essence Captured"] = {
1215983,
},
["[DNT] Test Sound"] = {
1216034,
1241930,
1313382,
},
["[DNT] Void-Touched Cover Spell"] = {
1216353,
},
["[DNT] Death Aura"] = {
1216358,
},
["Summon [DNT]"] = {
1216436,
},
["Shadowy Figure Whisper [DNT]"] = {
1216456,
},
["[DNT] Teleport to Nightmare Grove Raid Exit (Duskwood)"] = {
1216528,
},
["[DNT] Teleport to Twilight Grove Raid"] = {
1216532,
},
["[DNT] Teleport to AQ20"] = {
1216533,
},
["[DNT] Teleport to Nightmare Grove Raid Exit (Feralas)"] = {
1216535,
},
["[DNT] Teleport to Nightmare Grove Raid Exit (Ashenvale)"] = {
1216536,
},
["[DNT] Teleport to Nightmare Grove Raid Exit (Hinterlands)"] = {
1216537,
},
["Teleport to Deadwind Pass [DNT]"] = {
1216602,
1218599,
},
["Guiding Torchlight"] = {
1216928,
1217185,
1223311,
1223997,
},
["Oppressive Darkness"] = {
1216932,
1220972,
1220976,
},
["Hybrid Healing/Spell Dam 44/24"] = {
1216971,
},
["Within Light"] = {
1216982,
1221215,
1221216,
1221217,
1222772,
1222951,
},
["(DNT) Ignore Fog of War"] = {
1217085,
},
["[DNT] Satyrweed Tincture Quest Dummy"] = {
1217127,
},
["Summon Flawless Yellow Qiraji Battle Tank"] = {
1217142,
1217143,
1217144,
},
["Summon Flawless Green Qiraji Battle Tank"] = {
1217146,
1217147,
1217148,
},
["Summon Flawless Blue Qiraji Battle Tank"] = {
1217150,
1217151,
1217152,
},
["Summon Flawless Red Qiraji Battle Tank"] = {
1217154,
1217155,
1217156,
},
["Summon Timbermaw Ally"] = {
1217161,
1217164,
},
["Despawn Allies"] = {
1217165,
},
["(DNT) Spawn Torch"] = {
1217167,
},
["(DNT) Ignore Fog of War (Torch)"] = {
1217170,
},
["Summon Eye C'thun"] = {
1217288,
},
["Vulnerability"] = {
1217337,
1217339,
},
["[DNT] Dummy Aura"] = {
1217348,
1218585,
},
["(DNT) Mimic Stalker Whisper"] = {
1217420,
},
["Fel Pervasion Visual"] = {
1217485,
1245683,
},
["(DNT) Ignore Fog of War (Book)"] = {
1217601,
},
["(DNT) Burn Book"] = {
1217604,
},
["(DNT) Summon Light Stalker"] = {
1217651,
},
["(DNT) Summon Kharon"] = {
1217682,
1217683,
},
["Irrepressible Blaze"] = {
1217715,
},
["Scorching Torchlight"] = {
1217724,
},
["(DNT) Spawn Brilliant Torch"] = {
1217733,
},
["Charred Skin"] = {
1217844,
},
["(DNT) Cancel Kharon Auras"] = {
1217847,
},
["(DNT) Charred Skin Periodic"] = {
1217848,
},
["Toggle Object Fog of War Flag"] = {
1217852,
},
["Excommunication"] = {
1217927,
},
["Portal to Ironforge"] = {
1217948,
},
["Portal to Darnassus"] = {
1217949,
},
["Portal to Undercity"] = {
1217950,
1330429,
},
["Portal to Orgrimmar"] = {
1217951,
1330430,
},
["Dreadful Visage"] = {
1217952,
},
["Fading Hope"] = {
1217959,
},
["(DNT) Remove Fading Hope"] = {
1217962,
},
["Inhume"] = {
1218038,
},
["(DNT) Summon Inhume Chains"] = {
1218044,
},
["(DNT) Cancel Inhume"] = {
1218078,
},
["(DNT) Glacial Fetters Spawn Visual"] = {
1218085,
},
["Illimitable Dominion"] = {
1218089,
},
["Quietude"] = {
1218092,
},
["Strikes of the Sinister"] = {
1218154,
},
["(DNT) Bonus Bar Test"] = {
1218184,
},
["Abhorrent Infestation"] = {
1218198,
},
["(DNT) Summon Egg"] = {
1218209,
},
["(DNT) Force Cast Egg Summon"] = {
1218210,
},
["Subjugated Spinners"] = {
1218216,
1218988,
},
["Authority of the Frozen Wastes"] = {
1218232,
1218271,
1218275,
1218276,
1218283,
1224428,
},
["Locked and Loading"] = {
1218285,
},
["Durability Repair (PT)"] = {
1218309,
},
["Glaciate"] = {
1218352,
},
["Brandish"] = {
1221075,
},
["Conjure Burning Conduit"] = {
1218415,
},
["S03 - Item - Naxxramas - Druid - Restoration 2P Bonus"] = {
1218423,
},
["S03 - Item - Naxxramas - Druid - Restoration 4P Bonus"] = {
1218427,
},
["S03 - Item - Naxxramas - Druid - Restoration 6P Bonus"] = {
1218429,
},
["S03 - Item - Naxxramas - Druid - Balance 2P Bonus"] = {
1218443,
},
["S03 - Item - Naxxramas - Druid - Balance 4P Bonus"] = {
1218444,
},
["S03 - Item - Naxxramas - Druid - Balance 6P Bonus"] = {
1218445,
},
["S03 - Item - Naxxramas - Druid - Feral 2P Bonus"] = {
1218476,
},
["S03 - Item - Naxxramas - Druid - Feral 4P Bonus"] = {
1218477,
},
["S03 - Item - Naxxramas - Druid - Feral 6P Bonus"] = {
1218478,
},
["S03 - Item - Naxxramas - Druid - Guardian 2P Bonus"] = {
1218482,
},
["S03 - Item - Naxxramas - Druid - Guardian 4P Bonus"] = {
1218507,
},
["S03 - Item - Naxxramas - Druid - Guardian 6P Bonus"] = {
1218509,
},
["S03 - Item - Naxxramas - Hunter - Ranged 4P Bonus"] = {
1218514,
},
["S03 - Item - Naxxramas - Hunter - Ranged 2P Bonus"] = {
1218515,
},
["[DNT] S03 - AQ Big - Tracking Message"] = {
1218569,
},
["Critical Aim"] = {
1218574,
},
["S03 - Item - Naxxramas - Hunter - Ranged 6P Bonus"] = {
1218575,
},
["[DNT] S03 - AQ Small - Trial Tracking Message"] = {
1218577,
},
["S03 - Item - Naxxramas - Hunter - Melee 2P Bonus"] = {
1218582,
},
["S03 - Item - Naxxramas - Hunter - Melee 4P Bonus"] = {
1218583,
},
["S03 - Item - Naxxramas - Hunter - Melee 6P Bonus"] = {
1218589,
},
["S03 - Item - Naxxramas - Mage - Arcane 2P Bonus"] = {
1218592,
},
["S03 - Item - Naxxramas - Mage - Arcane 4P Bonus"] = {
1218693,
},
["Overclocked"] = {
1218695,
},
["S03 - Item - Naxxramas - Mage - Arcane 6P Bonus"] = {
1218697,
},
["S03 - Item - Naxxramas - Mage - Damage 4P Bonus"] = {
1218700,
},
["Evoker"] = {
1218701,
},
["S03 - Item - Naxxramas - Mage - Damage 2P Bonus"] = {
1218993,
},
["S03 - Item - Naxxramas - Mage - Damage 6P Bonus"] = {
1218995,
},
["S03 - Item - Naxxramas - Paladin - Holy 2P Bonus"] = {
1219010,
},
["Creeping Darkness"] = {
1219020,
1264366,
},
["Spinner Leap"] = {
1219021,
1219038,
},
["Pulverize Corpse"] = {
1219057,
},
["Marching Orders"] = {
1219058,
1219060,
1219108,
},
["S03 - Item - Naxxramas - Paladin - Holy 4P Bonus"] = {
1219059,
},
["Pulverized"] = {
1219066,
},
["Orders complete!"] = {
1219072,
},
["Kharon's Decree"] = {
1219073,
},
["Give me laps!"] = {
1219085,
},
["Strangulate"] = {
1219090,
},
["Death Grip"] = {
1219093,
1219110,
1219111,
},
["S03 - Item - Naxxramas - Paladin - Holy 6P Bonus"] = {
1219098,
},
["Fungal Contagion"] = {
1219114,
1219194,
1219195,
},
["(DNT) Mushroom Growth"] = {
1219123,
1219125,
1219155,
1219164,
},
["Bolstering Spores"] = {
1219150,
},
["Obliterate"] = {
1219176,
1219178,
1231281,
},
["S03 - Item - Naxxramas - Paladin - Retribution 2P Bonus"] = {
1219189,
},
["S03 - Item - Naxxramas - Paladin - Retribution 4P Bonus"] = {
1219191,
},
["S03 - Item - Naxxramas - Paladin - Retribution 6P Bonus"] = {
1219193,
},
["S03 - Item - Naxxramas - Paladin - Protection 2P Bonus"] = {
1219205,
},
["S03 - Item - Naxxramas - Paladin - Protection 4P Bonus"] = {
1219225,
},
["S03 - Item - Naxxramas - Paladin - Protection 6P Bonus"] = {
1219226,
},
["S03 - Item - Naxxramas - Priest - Healer 2P Bonus"] = {
1219230,
},
["Mind's Eye"] = {
1219232,
},
["S03 - Item - Naxxramas - Priest - Healer 4P Bonus"] = {
1219233,
},
["S03 - Item - Naxxramas - Priest - Healer 6P Bonus"] = {
1219238,
},
["S03 - Item - Naxxramas - Priest - Shadow 2P Bonus"] = {
1219242,
},
["S03 - Item - Naxxramas - Priest - Shadow 4P Bonus"] = {
1219244,
},
["S03 - Item - Naxxramas - Priest - Shadow 6P Bonus"] = {
1219250,
},
["S03 - Item - Naxxramas - Rogue - Damage 2P Bonus"] = {
1219260,
},
["Feed from Pain"] = {
1219261,
},
["Priest Racial Ability RAQ"] = {
1219274,
},
["S03 - Item - Naxxramas - Rogue - Damage 4P Bonus"] = {
1219286,
},
["The Thrill"] = {
1219288,
},
["S03 - Item - Naxxramas - Rogue - Damage 6P Bonus"] = {
1219293,
},
["(DNT) Sapphiron Ice Floor"] = {
1219325,
},
["Frozen Ground"] = {
1219338,
},
["Unknown Phantasm"] = {
1219342,
},
["S03 - Item - Naxxramas - Rogue - Tank 2P Bonus"] = {
1219356,
},
["S03 - Item - Naxxramas - Rogue - Tank 4P Bonus"] = {
1219358,
},
["S03 - Item - Naxxramas - Rogue - Tank 6P Bonus"] = {
1219359,
},
["S03 - Item - Naxxramas - Shaman - Restoration 2P Bonus"] = {
1219361,
},
["(DNT) Summon Ice Floor Stalker"] = {
1219362,
},
["(DNT) Summon Frost Stalker"] = {
1219363,
},
["S03 - Item - Naxxramas - Shaman - Restoration 4P Bonus"] = {
1219364,
},
["S03 - Item - Naxxramas - Shaman - Restoration 6P Bonus"] = {
1219365,
},
["S03 - Item - Naxxramas - Shaman - Elemental 2P Bonus"] = {
1219367,
},
["S03 - Item - Naxxramas - Shaman - Elemental 4P Bonus"] = {
1219368,
},
["S03 - Item - Naxxramas - Shaman - Elemental 6P Bonus"] = {
1219369,
},
["S03 - Item - Naxxramas - Shaman - Enhancement 2P Bonus"] = {
1219373,
1238149,
},
["S03 - Item - Naxxramas - Shaman - Enhancement 4P Bonus"] = {
1219374,
},
["S03 - Item - Naxxramas - Shaman - Enhancement 6P Bonus"] = {
1219376,
},
["S03 - Item - Naxxramas - Shaman - Tank 2P Bonus"] = {
1219382,
},
["[DNT] Fiery Spawn"] = {
1219403,
},
["S03 - Item - Naxxramas - Shaman - Tank 4P Bonus"] = {
1219413,
},
["S03 - Item - Naxxramas - Shaman - Tank 6P Bonus"] = {
1219414,
},
["S03 - Item - Naxxramas - Warlock - Damage 2P Bonus"] = {
1219421,
},
["S03 - Item - Naxxramas - Warlock - Damage 4P Bonus"] = {
1219423,
},
["S03 - Item - Naxxramas - Warlock - Damage 6P Bonus"] = {
1219462,
},
["S03 - Item - Naxxramas - Warlock - Tank 2P Bonus"] = {
1219474,
},
["S03 - Item - Naxxramas - Warlock - Tank 4P Bonus"] = {
1219476,
},
["S03 - Item - Naxxramas - Warlock - Tank 6P Bonus"] = {
1219479,
},
["S03 - Item - Naxxramas - Warrior - Damage 2P Bonus"] = {
1219481,
},
["S03 - Item - Naxxramas - Warrior - Damage 4P Bonus"] = {
1219483,
},
["S03 - Item - Naxxramas - Warrior - Damage 6P Bonus"] = {
1219486,
},
["Summon Halanox"] = {
1219487,
},
["S03 - Item - Naxxramas - Warrior - Protection 2P Bonus"] = {
1219540,
},
["S03 - Item - Naxxramas - Warrior - Protection 4P Bonus"] = {
1219543,
},
["S03 - Item - Naxxramas - Warrior - Protection 6P Bonus"] = {
1219544,
},
["Despawn Allies Override"] = {
1219623,
},
["Slip"] = {
1219682,
},
["Glacial Crash"] = {
1219728,
1219729,
1219732,
},
["Soul of the Tactician"] = {
1219956,
1219957,
},
["Soul of the War Veteran"] = {
1219958,
1219959,
},
["Soul of the Battle Forecaster"] = {
1219960,
1219961,
},
["Soul of the Bloodseeker"] = {
1219962,
1219963,
},
["Soul of the Titan"] = {
1219964,
1219965,
},
["Soul of the Destroyer"] = {
1219966,
1219967,
},
["Soul of the Deathbound"] = {
1219968,
1219969,
},
["Soul of the Sanguinist"] = {
1219970,
1219971,
},
["Soul of the Pristine Blocker"] = {
1219972,
1219973,
1220180,
1220181,
},
["Soul of the Savage"] = {
1219974,
1219975,
},
["Soul of Enmity"] = {
1219976,
1219977,
},
["Soul of the Deflective"] = {
1219978,
1219979,
},
["Soul of the Revenger"] = {
1219980,
1219981,
},
["Soul of the Incessant"] = {
1219982,
1219983,
},
["Soul of the Thunderbringer"] = {
1219984,
1219985,
},
["Soul of the Sentinel"] = {
1219986,
1219987,
},
["[DNT] Torch Bearer Tracker"] = {
1219761,
},
["Soul of the Southpaw"] = {
1219988,
1219989,
},
["Soul of the Gladiator"] = {
1219990,
1219991,
},
["Soul of the Aftershock"] = {
1219992,
1219993,
},
["Soul of the Avoidant"] = {
1219994,
1219995,
},
["Soul of the Toxicologist"] = {
1219996,
1219997,
},
["Soul of the Executioner"] = {
1219998,
1219999,
},
["Soul of the Opportunist"] = {
1220000,
1220001,
},
["Soul of the Butcher"] = {
1220002,
1220003,
},
["Soul of the Phantom"] = {
1220004,
1220005,
},
["Soul of the Scoundrel"] = {
1220006,
1220007,
},
["Soul of the Thrill Seeker"] = {
1220008,
1220009,
},
["Soul of the Shiv Savant"] = {
1220010,
1220011,
},
["Soul of the Stalker"] = {
1220012,
1220013,
},
["Soul of the Efficient"] = {
1220014,
1220015,
},
["Soul of the Knife Juggler"] = {
1220016,
1220017,
},
["Soul of the Shadow Master"] = {
1220018,
1220019,
},
["Soul of the Equilibrist"] = {
1220020,
1220021,
},
["Soul of the Poised Brawler"] = {
1220022,
1220024,
},
["Soul of the Black Belt"] = {
1220023,
1220025,
},
["Soul of the Fencer"] = {
1220026,
1220027,
},
["Soul of the Swashbuckler"] = {
1220028,
1220029,
},
["Soul of the Bloodthirsty"] = {
1220030,
1220031,
},
["Soul of the Transfusionist"] = {
1220032,
1220033,
},
["Soul of the Refined"] = {
1220034,
1220036,
1220108,
1220109,
1220198,
1220199,
1220264,
1220265,
},
["Soul of the Decimator"] = {
1220035,
1220037,
},
["Soul of the Rotbringer"] = {
1220038,
1220039,
},
["Soul of the Malevolent"] = {
1220040,
1220041,
},
["Soul of the Shadowmancer"] = {
1220042,
1220043,
},
["Soul of the Chaos Harbinger"] = {
1220044,
1220045,
},
["Soul of the Arsonist"] = {
1220046,
1220047,
},
["Soul of the Infernal Shepherd"] = {
1220048,
1220049,
},
["Soul of the Demonlord"] = {
1220050,
1220051,
},
["Soul of the Demonic Exorcist"] = {
1220052,
1220053,
},
["Soul of the Pained"] = {
1220054,
1220055,
},
["Soul of the Flamewraith"] = {
1220056,
1220057,
},
["Soul of the Fleshfeaster"] = {
1220058,
1220059,
},
["Soul of the Abyssal"] = {
1220060,
1220061,
},
["Soul of the Voidborne"] = {
1220062,
1220063,
},
["Soul of the Umbral Blade"] = {
1220064,
1220065,
},
["Soul of the Ritualist"] = {
1220066,
1220067,
},
["Soul of the Pain Spreader"] = {
1220068,
1220069,
},
["Soul of the Misleader"] = {
1220070,
1220071,
},
["Soul of the Preyseeker"] = {
1220072,
1220073,
},
["Soul of the Sharpshooter"] = {
1220074,
1220075,
},
["Soul of the Hazard Harrier"] = {
1220076,
1220077,
},
["Soul of the Alternator"] = {
1220078,
1220079,
},
["Soul of the Toxinologist"] = {
1220080,
1220081,
},
["Soul of the Bounty Hunter"] = {
1220082,
1220083,
},
["Soul of the Trick Shooter"] = {
1220084,
1220085,
},
["Soul of the Beast Tender"] = {
1220086,
1220087,
},
["Soul of the Hound Master"] = {
1220088,
1220089,
},
["Soul of the Alpha Tamer"] = {
1220090,
1220091,
},
["Soul of the Huntsman"] = {
1220092,
1220093,
},
["Soul of the Retaliator"] = {
1220094,
1220095,
},
["Soul of the Lethal Lasher"] = {
1220098,
1220099,
},
["Soul of the Kineticist"] = {
1220100,
1220101,
},
["Soul of the Strategist"] = {
1220102,
1220103,
},
["Soul of the Deadly Striker"] = {
1220104,
1220105,
},
["Soul of the Hastened Healer"] = {
1220106,
1220107,
},
["Soul of the Celebrant"] = {
1220110,
1220111,
},
["Soul of the Faithful"] = {
1220112,
1220113,
},
["Soul of the Serendipitous"] = {
1220114,
1220115,
},
["Soul of the Resonant"] = {
1220116,
1220117,
},
["Soul of the Devotee"] = {
1220118,
1220119,
},
["Soul of the Archbishop"] = {
1220120,
1220121,
},
["Soul of the Penitent"] = {
1220122,
1220123,
},
["Soul of the Soul Warder"] = {
1220124,
1220125,
},
["Soul of the Twilight Walker"] = {
1220126,
1220127,
},
["Soul of the Mind Breaker"] = {
1220128,
1220129,
},
["Soul of the Deathdealer"] = {
1220130,
1220131,
},
["Soul of the Spirit Font"] = {
1220132,
1220133,
},
["Soul of the Zealot"] = {
1220134,
1220135,
},
["Soul of the Unwavering Defiler"] = {
1220136,
1220137,
},
["Soul of the Contemnor"] = {
1220138,
1220139,
},
["Soul of the Plaguebringer"] = {
1220140,
1220141,
},
["Soul of the Reverberant"] = {
1220142,
1220143,
},
["Soul of the Chronohealer"] = {
1220144,
1220145,
},
["Soul of Temporal Longing"] = {
1220146,
1220147,
},
["Soul of the Precognitive"] = {
1220148,
1220149,
},
["Soul of the Arcanist"] = {
1220150,
1220151,
},
["Soul of the Eternal Caretaker"] = {
1220152,
1220153,
},
["Soul of the Spellbider"] = {
1220154,
1220155,
},
["Soul of the Wardshaper"] = {
1220156,
1220157,
},
["Soul of Winter's Grasp"] = {
1220158,
1220159,
},
["Soul of the Cryomancer"] = {
1220160,
1220161,
},
["Soul of the Evoker"] = {
1220162,
1220163,
},
["Soul of the Elementalist"] = {
1220164,
1220165,
},
["Soul of the Magical Armorer"] = {
1220166,
1220167,
},
["Soul of the Kindler"] = {
1220168,
1220169,
},
["Soul of Fiery Convergence"] = {
1220170,
1220171,
},
["Soul of the Perpetual Blaze"] = {
1220172,
1220173,
},
["Soul of the Pyromaniac"] = {
1220174,
1220175,
},
["Soul of the Igniter"] = {
1220176,
1220177,
},
["Soul of the Torcher"] = {
1220178,
1220179,
},
["Soul of the Lightwarden"] = {
1220182,
1220183,
},
["Soul of the Radiant Defender"] = {
1220184,
1220185,
},
["Soul of the Shieldbearer"] = {
1220186,
1220187,
},
["Soul of the Bastion"] = {
1220188,
1220189,
},
["Soul of the Reckoner"] = {
1220190,
1220191,
},
["Soul of the Ironclad"] = {
1220192,
1220193,
},
["Soul of the Guardian"] = {
1220194,
1220195,
},
["Soul of the Peacekeeper"] = {
1220196,
1220197,
},
["Soul of the Exemplar"] = {
1220200,
1220201,
},
["Soul of the Inquisitor"] = {
1220202,
1220203,
},
["Soul of the Sovereign"] = {
1220204,
1220205,
},
["Soul of the Dominus"] = {
1220206,
1220207,
},
["Soul of the Vindicator"] = {
1220208,
1220209,
},
["Soul of the Altruist"] = {
1220210,
1220211,
},
["Soul of the Arbiter"] = {
1220212,
1220213,
},
["Soul of the Sealbearer"] = {
1220214,
1220215,
},
["Soul of the Justicar"] = {
1220216,
1220217,
},
["Soul of the Judicator"] = {
1220218,
1220219,
},
["Soul of the Ascendant"] = {
1220220,
1220221,
},
["Soul of the Retributor"] = {
1220222,
1220223,
},
["Soul of the Excommunicator"] = {
1220224,
1220225,
},
["Soul of the Lightbringer"] = {
1220226,
1220227,
},
["Soul of the Exile"] = {
1220228,
1220229,
},
["Soul of the Templar"] = {
1220230,
1220231,
},
["Soul of the Windwalker"] = {
1220232,
1220233,
},
["Soul of the Shield Master"] = {
1220234,
1220235,
},
["Soul of the Totemic Protector"] = {
1220236,
1220237,
},
["Soul of the Shock-Absorber"] = {
1220238,
1220239,
},
["Soul of the Spiritual Bulwark"] = {
1220240,
1220241,
},
["Soul of the Maelstrombringer"] = {
1220242,
1220243,
},
["Soul of the Lavawalker"] = {
1220244,
1220245,
},
["Soul of the True Alpha"] = {
1220246,
1220247,
},
["Soul of the Totemkeeper"] = {
1220248,
1220249,
},
["Soul of the Ancestors"] = {
1220250,
1220251,
},
["Soul of the Spiritweaver"] = {
1220252,
1220253,
},
["Soul of the Waterwalker"] = {
1220254,
1220255,
},
["Soul of the Stormtender"] = {
1220256,
1220257,
},
["Soul of the Elemental Seer"] = {
1220258,
1220259,
},
["Soul of the Vitalist"] = {
1220260,
1220261,
},
["Soul of the Spirithealer"] = {
1220262,
1220263,
},
["Soul of the Chieftain"] = {
1220266,
1220267,
},
["Soul of the Furycharged"] = {
1220268,
1220269,
},
["Soul of the Stormbreaker"] = {
1220270,
1220271,
},
["Soul of the Tempest"] = {
1220272,
1220273,
},
["Soul of the Seismic Smasher"] = {
1220274,
1220275,
},
["Soul of the Flamebringer"] = {
1220276,
1220277,
},
["Soul of the Volcano"] = {
1220278,
1220280,
},
["Soul of the Raging Flame"] = {
1220279,
1220281,
},
["Soul of the Elemental Master"] = {
1220282,
1220283,
},
["Soul of the Tribesman"] = {
1220284,
1220285,
},
["Soul of the Spirit Guide"] = {
1220286,
1220287,
},
["Soul of the Elder"] = {
1220288,
1220289,
},
["Soul of the Elements"] = {
1220291,
1220292,
},
["Soul of the Lava Sage"] = {
1220293,
1220294,
},
["Soul of the Ancestral Warden"] = {
1220295,
1220296,
},
["Soul of the Corrupt"] = {
1220297,
1220298,
},
["Soul of the Gentle Paw"] = {
1220299,
1220300,
},
["Soul of the Ferocious"] = {
1220301,
1220302,
},
["Soul of the Shifter"] = {
1220303,
1220304,
},
["Soul of the Territorial"] = {
1220305,
1220306,
},
["Soul of the Beast"] = {
1220307,
1220308,
},
["Soul of the Lacerator"] = {
1220310,
1220311,
},
["Soul of the Furious"] = {
1220312,
1220313,
},
["Soul of the Mangler"] = {
1220314,
1220315,
},
["Soul of the Innervator"] = {
1220316,
1220317,
},
["Soul of the Nurturer"] = {
1220318,
1220319,
},
["Soul of the Tranquil"] = {
1220320,
1220321,
},
["Soul of the Dreamwalker"] = {
1220322,
1220323,
},
["Soul of the Grove Tender"] = {
1220324,
1220325,
},
["Soul of the Feathered Sage"] = {
1220326,
1220327,
},
["Soul of the Benevolent Seer"] = {
1220328,
1220329,
},
["Soul of the Lifeweaver"] = {
1220330,
1220331,
},
["Soul of the Illuminator"] = {
1220332,
1220333,
},
["Soul of Predatory Instincts"] = {
1220334,
1220335,
},
["Soul of the Ripper"] = {
1220336,
1220337,
},
["Soul of the Claw"] = {
1220338,
1220339,
},
["Soul of the Prideful"] = {
1220340,
1220341,
},
["Soul of the Barbaric"] = {
1220342,
1220343,
},
["Soul of the Frenetic"] = {
1220344,
1220345,
},
["Soul of the Exsanguinator"] = {
1220346,
1220347,
},
["Soul of the Thornkeeper"] = {
1220348,
1220349,
},
["Soul of the Lunatic"] = {
1220350,
1220351,
},
["Soul of the Starcaller"] = {
1220352,
1233551,
},
["Soul of the Night"] = {
1220354,
1220355,
},
["Soul of the Keepers"] = {
1220356,
1220357,
},
["Soul of the Wrathful"] = {
1220358,
1220359,
},
["Soul of the Graceful"] = {
1220360,
1220361,
},
["Soul of the Astral Ascendant"] = {
1220362,
1220363,
},
["Soul of the Cometcaller"] = {
1220364,
1220365,
},
["Soul of the Forest"] = {
1220366,
1220367,
},
["Soul of Animalistic Expertise"] = {
1220368,
1220369,
},
["Soul Engraving"] = {
1219955,
},
["Soul of the Echoes"] = {
1220096,
1220097,
},
["Decipher"] = {
1220400,
1220401,
1220434,
1220435,
1220436,
1220437,
1220438,
1220439,
},
["Increased Damage 1"] = {
1220422,
},
["Increased Damage 3"] = {
1220423,
},
["Increased Damage 4"] = {
1220424,
},
["Increased Damage 5"] = {
1220425,
},
["Increased Damage 6"] = {
1220426,
},
["Increased Damage 7"] = {
1220428,
},
["Increased Damage 8"] = {
1220429,
},
["Increased Damage 9"] = {
1220430,
},
["Increased Damage 10"] = {
1220432,
},
["Fading Knowledge"] = {
1220534,
},
["Hybrid Healing/Spell Dam 179/60"] = {
1220540,
},
["Summon Demons"] = {
1220550,
1220740,
1220776,
},
["(DNT) Frost Expansion Test Visuals"] = {
1220574,
},
["(DNT) Frost Expansion Test"] = {
1220577,
},
["Increased Critical 1%"] = {
1220596,
},
["Hybrid Healing/Spell Dam 300/150"] = {
1220653,
1220756,
},
["Spell Haste"] = {
1220654,
1220655,
1220656,
1220657,
1220658,
},
["Howling Blast"] = {
1220680,
},
["Hybrid Healing/Spell Dam 198/66"] = {
1220700,
},
["Rushing Dark Riders"] = {
1220901,
1220902,
1220903,
},
["Hybrid Healing/Spell Dam 239/80"] = {
1220741,
},
["Ice Field"] = {
1220884,
1222946,
},
["Grab Torch"] = {
1220904,
1220905,
1220906,
1220907,
1224001,
},
["(DNT) Create Crate Area Trigger"] = {
1220909,
},
["DNT - Camera"] = {
1220914,
},
["Army of the Dead"] = {
1220915,
1220916,
},
["(DNT) Army of the Dead Spawn"] = {
1220917,
},
["Dwindling Hope"] = {
1220918,
},
["Necrotic Breath"] = {
1220919,
1220925,
},
["(DNT) Create Dwindling Hope Area Trigger"] = {
1220923,
},
["Phantom's Veil"] = {
1220930,
1220931,
1220934,
},
["Ethereal Charge"] = {
1220935,
1220936,
1220937,
1220939,
1220940,
},
["Reap Souls"] = {
1220941,
1220942,
1220943,
1220944,
},
["Shattered Soul"] = {
1220945,
1220946,
1220947,
},
["Moonlit Curse"] = {
1220948,
1220949,
1220950,
1220951,
},
["Bloodlust Pursuit"] = {
1220952,
1220953,
1220954,
1220955,
},
["Unrelenting Pounce"] = {
1220956,
1220957,
1220958,
},
["Ultravision"] = {
1220971,
},
["Low-light Vision"] = {
1220983,
},
["(DNT) Player Detection Periodic Trigger"] = {
1221026,
},
["(DNT) Player Detection Despawn"] = {
1221027,
},
["Portal"] = {
1221580,
1227466,
1227468,
1231622,
1239317,
1318217,
},
["(DNT) Chandelier Aura"] = {
1221058,
},
["[DNT] Ritual"] = {
1221065,
},
["[DNT] Shadow Channeling"] = {
1221069,
},
["Spawn Spiderling"] = {
1221195,
1221995,
},
["[DNT] Ignore Fog of War Aura - Small"] = {
1221212,
},
["[DNT] Ignore Fog of War Aura - Medium"] = {
1221213,
},
["[DNT] Ignore Fog of War Aura - Large"] = {
1221214,
},
["Creeping Malison Spell"] = {
1221287,
},
["Leave - DNT"] = {
1221312,
},
["(DNT) Bubble Visual"] = {
1221322,
},
["Summon Spiderlings"] = {
1221327,
1221328,
},
["Burning Ichor"] = {
1221329,
1221330,
1221332,
},
["(DNT) Force Drowned Emote"] = {
1221336,
},
["Poorly Camouflaged"] = {
1221341,
},
["(DNT) Within Light Impact Visual"] = {
1221342,
},
["[DNT] Skeleton Sleep Rise"] = {
1221420,
},
["[DNT] Shadow Channeling 2"] = {
1221433,
},
["[DNT] Spawn"] = {
1221453,
},
["[DNT] Warden Light"] = {
1221458,
},
["Empower Arachnid Quarter"] = {
1221464,
},
["(DNT) Naxx Orbs Chain Passive"] = {
1221507,
},
["[DNT] Animate Book Open"] = {
1221581,
1221582,
},
["[DNT] Kharon Light"] = {
1221583,
},
["Mysterious Sword"] = {
1221584,
},
["[DNT] Relic 1 Activated"] = {
1221585,
},
["Mysterious Scythe"] = {
1221586,
},
["[DNT] Relic 2 Activated"] = {
1221587,
},
["Mysterious Staff"] = {
1221588,
},
["[DNT] Relic 3 Activated"] = {
1221589,
},
["Burning Webs"] = {
1221731,
1222158,
},
["Mimic Chomp"] = {
1221750,
1221762,
1221766,
1221782,
},
["[DNT] Blossoming"] = {
1221795,
},
["Blossoming Starlight"] = {
1221796,
},
["Within Starlight"] = {
1221797,
},
["Boulder Destroy"] = {
1221799,
},
["[DNT] Pick Ethereal Charger"] = {
1222093,
},
["[DNT] Transform"] = {
1222261,
},
["[DNT] Random Teleport"] = {
1222331,
},
["Rapid Decomposition"] = {
1222430,
},
["(DNT) Plague Orb Goo Visuals"] = {
1222476,
},
["(DNT) Torch Detector"] = {
1222809,
1222814,
},
["Spawn Spell"] = {
1222886,
},
["Tormented"] = {
1222934,
},
["Whistle"] = {
1222937,
},
["[DNT] Summon Fire"] = {
1222940,
},
["Damage Over Time Increase"] = {
1222975,
1222976,
1222977,
1222995,
1222996,
},
["(DNT) Remove Guiding Torchlight"] = {
1222982,
},
["Earthbound"] = {
1222988,
},
["Diseased"] = {
1223009,
},
["Shamanistic Focus"] = {
1223030,
},
["Improved Stormstrike"] = {
1223031,
},
["Skeleton Key"] = {
1223032,
},
["Mindfulness"] = {
1223033,
},
["Concord of the Challenger"] = {
1223037,
},
["[DNT] Protected from Darkness"] = {
1223046,
1235793,
},
["Nature's Majesty"] = {
1223082,
},
["Nature's Splendor"] = {
1223083,
},
["Natural Instinct"] = {
1223242,
},
["Rend and Tear"] = {
1223246,
},
["Increased Critical 3 - All"] = {
1223262,
},
["Increased Polearms"] = {
1223263,
},
["Laugh"] = {
1223267,
},
["Sword"] = {
1223278,
},
["Sanctified +2"] = {
1223336,
},
["[DNT] S03 - Naxxramas Raid - Bonus Difficulty Message"] = {
1223433,
},
["(DNT) Empower Quarter Visuals"] = {
1223437,
1226369,
1226372,
1226373,
},
["[DNT] Bounding Shadow Periodic"] = {
1223457,
},
["Furious Fists"] = {
1223460,
},
["(DNT) Cancel Scorching Torchlight Aura"] = {
1223476,
},
["[DNT] Find Buzzkettle"] = {
1223657,
},
["Undead Slayer 198"] = {
1223687,
},
["Focused Fire"] = {
1223755,
1242139,
},
["The Beast Within"] = {
1223758,
},
["Frosty Vest"] = {
1223768,
},
[" Frosty Vest"] = {
1223769,
},
["Frosty Gloves"] = {
1223770,
},
[" Frosty Gloves"] = {
1223771,
},
["Frosty Wrists"] = {
1223772,
},
[" Frosty Wrists"] = {
1223773,
},
[" Icy Scale Gauntlets"] = {
1223777,
},
[" Icebane Breastplate"] = {
1223788,
},
["[DNT] Summon Disease"] = {
1223805,
},
["Suspicious Supplies"] = {
1223914,
},
["Sanctified +1"] = {
1223973,
},
["Careful Aim"] = {
1223984,
},
["Rapid Recuperation"] = {
1223987,
1242512,
},
["(DNT) Kharon Death Throes"] = {
1224068,
},
["(DNT) Destroy Glacial Fetters"] = {
1224101,
},
["Awaken"] = {
1224120,
},
["[DNT] Dark Rider Charge"] = {
1224313,
},
["[DNT] Grasping Spirits"] = {
1224316,
},
["Sanctified Light"] = {
1224553,
},
["[DNT] Scythe Relic Consume"] = {
1224588,
},
["[DNT] Staff Relic Consume"] = {
1224589,
},
["[DNT] Sword Relic Consume"] = {
1224590,
},
["Divinity"] = {
1224692,
},
["Sacred Duty"] = {
1224697,
},
["Puncturing Wounds"] = {
1224716,
},
["Dirty Tricks"] = {
1224782,
},
["[DNT] Opera Relic Consume"] = {
1224905,
},
["[DNT] Wiggling Spider Light"] = {
1224919,
},
["Twin Disciplines"] = {
1225132,
},
["Improved Mind Flay"] = {
1225139,
},
["[DNT] Power Stone I"] = {
1225143,
},
["[DNT] Power Stone II"] = {
1225170,
},
["[DNT] Power Stone III"] = {
1225171,
},
["Malediction"] = {
1225177,
},
["Demonic Energies"] = {
1225214,
},
["Improved Felhunter"] = {
1225217,
},
["Molten Skin"] = {
1225220,
},
["Bane of Havoc"] = {
1225228,
1243338,
},
["[DNT] Nullify Power Stone"] = {
1225285,
1225286,
1225287,
},
["Kill Credit (DNT)"] = {
1225313,
1225314,
1228283,
1228285,
1228287,
1228288,
1231023,
1231025,
1232462,
1232463,
1232464,
1232465,
1232466,
1258824,
1259496,
1259892,
1260586,
1260588,
1260590,
1289220,
1290709,
1290710,
1290989,
1292773,
1292775,
1294048,
1294527,
1295887,
1295888,
1296141,
1296174,
1297324,
1303588,
1303589,
1303590,
1303591,
1303592,
1313618,
},
["Summon Enraged Tempest"] = {
1225420,
},
["(DNT) Necrotic Aura Warning"] = {
1225425,
1225430,
},
["Heart of Doom"] = {
1225429,
},
["Bountiful Harvest"] = {
1225435,
},
["[DNT] Improved Resolve"] = {
1225442,
},
["Working Overtime"] = {
1225451,
},
["Luremaster"] = {
1225455,
},
["Performance Bonus"] = {
1225456,
},
["Master Chef"] = {
1225457,
},
["Bartering"] = {
1225459,
},
["Optimization - NYI"] = {
1225460,
},
["Salvaging - NYI"] = {
1225461,
},
["Meticulous"] = {
1225465,
},
["Master Forager"] = {
1225468,
},
["Dedicated Study"] = {
1225469,
1261368,
1261373,
1261374,
1261375,
1261376,
1261377,
1261378,
1261379,
1261381,
1261382,
1261384,
1261385,
},
["Essence of Innovation"] = {
1225470,
},
["Thrill of Adventure"] = {
1225472,
1261483,
},
["Talented"] = {
1225474,
},
["Field Medicine"] = {
1225475,
},
["High Alert"] = {
1225477,
},
["Well Rested"] = {
1225478,
},
["Field Guide"] = {
1225479,
},
["Diplomat"] = {
1225485,
},
["Wasp Nest"] = {
1225486,
},
["Iron Stomach"] = {
1225487,
},
["Frequent Flier"] = {
1225490,
},
["Master Swimmer"] = {
1225491,
},
["Personal Banking"] = {
1225493,
1261854,
},
["Second Home"] = {
1225494,
1262044,
1262050,
},
["Reinforce"] = {
1225497,
},
["Mount Up"] = {
1225498,
},
["Gourmand"] = {
1225499,
},
["The Quick and the Dead"] = {
1225500,
1262229,
},
["For Great Honor"] = {
1225501,
},
["Permanence"] = {
1225502,
},
["Reagent Economy"] = {
1225503,
},
["Better Living Through Chemistry"] = {
1225504,
},
["Fast Recovery"] = {
1225505,
1262775,
},
["Conquering Hero"] = {
1225506,
},
["Second Chance"] = {
1225508,
},
["Adaptability"] = {
1225509,
},
["Find Boomfizz Goblin"] = {
1225700,
},
["1.50 Sound - Sound Squisher - Interior Zone Tone Obliterator"] = {
1225719,
},
["Balnazzar Encounter - Success"] = {
1225924,
},
["Tinker: Teleport"] = {
1225960,
},
["Tinker: Nitro Boosts"] = {
1225987,
1225994,
},
["Tinker: Magnetic Displacement"] = {
1226007,
1226013,
1226022,
},
["S03 - Item - Scarlet Enclave - Druid - Restoration 2P Bonus"] = {
1226032,
},
["S03 - Item - Scarlet Enclave - Druid - Restoration 4P Bonus"] = {
1226040,
},
["S03 - Item - Scarlet Enclave - Druid - Restoration 6P Bonus"] = {
1226044,
},
["Demagnetized"] = {
1226045,
},
["S03 - Item - Scarlet Enclave - Druid - Balance 2P Bonus"] = {
1226092,
},
["S03 - Item - Scarlet Enclave - Druid - Balance 4P Bonus"] = {
1226103,
},
["S03 - Item - Scarlet Enclave - Druid - Balance 6P Bonus"] = {
1226108,
},
["S03 - Item - Scarlet Enclave - Druid - Feral 2P Bonus"] = {
1226109,
},
["Scent of Blood"] = {
1226113,
},
["S03 - Item - Scarlet Enclave - Druid - Feral 4P Bonus"] = {
1226116,
},
["S03 - Item - Scarlet Enclave - Druid - Feral 6P Bonus Trigger"] = {
1226118,
},
["S03 - Item - Scarlet Enclave - Druid - Feral 6P Bonus"] = {
1226119,
},
["S03 - Item - Scarlet Enclave - Druid - Guardian 2P Bonus"] = {
1226121,
},
["S03 - Item - Scarlet Enclave - Druid - Guardian 4P Bonus"] = {
1226125,
},
["S03 - Item - Scarlet Enclave - Druid - Guardian 6P Bonus"] = {
1226126,
},
["Savage Flurry"] = {
1226127,
},
["S03 - Item - Scarlet Enclave - Hunter - Ranged 2P Bonus"] = {
1226132,
},
["Wicked Shot"] = {
1226136,
},
["S03 - Item - Scarlet Enclave - Hunter - Ranged 4P Bonus"] = {
1226137,
},
["S03 - Item - Scarlet Enclave - Hunter - Ranged 6P Bonus"] = {
1226138,
},
["Semisafe Transporter: New Avalon"] = {
1226217,
},
["[DNT] Clear Charges"] = {
1226300,
},
["S03 - Item - Scarlet Enclave - Hunter - Melee 2P Bonus"] = {
1226340,
},
["Corrupted Vine"] = {
1226343,
},
["Wicked Fast"] = {
1226357,
},
["S03 - Item - Scarlet Enclave - Hunter - Melee 4P Bonus"] = {
1226359,
},
["S03 - Item - Scarlet Enclave - Hunter - Melee 6P Bonus"] = {
1226365,
},
["Timey-Bearimy"] = {
1226377,
},
["S03 - Item - Scarlet Enclave - Mage - Healer 6P Bonus"] = {
1226378,
},
["Apple"] = {
1226388,
},
["Arcane Tunneling"] = {
1226406,
},
["S03 - Item - Scarlet Enclave - Mage - Healer 2P Bonus"] = {
1226407,
},
["Temporal Anchor"] = {
1226414,
},
["S03 - Item - Scarlet Enclave - Mage - Healer 4P Bonus"] = {
1226415,
},
["S03 - Item - Scarlet Enclave - Mage - Damage 2P Bonus"] = {
1226423,
},
["S03 - Item - Scarlet Enclave - Mage - Damage 6P Bonus"] = {
1226432,
},
["S03 - Item - Scarlet Enclave - Mage - Damage 4P Bonus"] = {
1226446,
},
["Emergency"] = {
1226451,
},
["S03 - Item - Scarlet Enclave - Paladin - Holy 2P Bonus"] = {
1226452,
},
["S03 - Item - Scarlet Enclave - Paladin - Holy 4P Bonus"] = {
1226454,
},
["Charity"] = {
1226455,
},
["S03 - Item - Scarlet Enclave - Paladin - Holy 6P Bonus"] = {
1226459,
},
["S03 - Item - Scarlet Enclave - Paladin - Retribution 2P Bonus"] = {
1226460,
},
["S03 - Item - Scarlet Enclave - Paladin - Retribution 4P Bonus"] = {
1226462,
},
["S03 - Item - Scarlet Enclave - Paladin - Retribution 6P Bonus"] = {
1226463,
},
["Templar"] = {
1226464,
1240574,
},
["Righteous Shield"] = {
1226466,
},
["S03 - Item - Scarlet Enclave - Paladin - Protection 2P Bonus"] = {
1226467,
},
["S03 - Item - Scarlet Enclave - Paladin - Protection 4P Bonus"] = {
1226477,
},
["S03 - Item - Scarlet Enclave - Paladin - Protection 6P Bonus"] = {
1226479,
},
["S03 - Item - Scarlet Enclave - Priest - Healer 2P Bonus"] = {
1226499,
},
["S03 - Item - Scarlet Enclave - Priest - Healer 6P Bonus"] = {
1226501,
},
["Fish Barrel"] = {
1226529,
},
["Fling Fish"] = {
1226534,
},
["Summon Fish"] = {
1226537,
},
["S03 - Item - Scarlet Enclave - Priest - Healer 4P Bonus"] = {
1226565,
},
["S03 - Item - Scarlet Enclave - Priest - Shadow 2P Bonus"] = {
1226585,
},
["S03 - Item - Scarlet Enclave - Priest - Shadow 4P Bonus"] = {
1226591,
},
["S03 - Item - Scarlet Enclave - Priest - Shadow 6P Bonus"] = {
1226595,
},
["(DNT) Sword With Stone - Stone Visual"] = {
1226780,
},
["(DNT) Transform Caladboulder"] = {
1226833,
1237375,
},
["S03 - Item - Scarlet Enclave - Rogue - Damage 2P Bonus"] = {
1226843,
},
["Combo!"] = {
1226868,
},
["S03 - Item - Scarlet Enclave - Rogue - Damage 4P Bonus"] = {
1226869,
},
["S03 - Item - Scarlet Enclave - Rogue - Damage 6P Bonus"] = {
1226871,
},
["S03 - Item - Scarlet Enclave - Rogue - Tank 2P Bonus"] = {
1226874,
},
["S03 - Item - Scarlet Enclave - Rogue - Tank 4P Bonus"] = {
1226882,
},
["S03 - Item - Scarlet Enclave - Rogue - Tank 6P Bonus"] = {
1226956,
},
["Float Like a Butterfly, Sting Like a Bee"] = {
1226957,
},
["S03 - Item - Scarlet Enclave - Shaman - Elemental 2P Bonus"] = {
1226961,
},
["S03 - Item - Scarlet Enclave - Shaman - Elemental 4P Bonus"] = {
1226977,
},
["S03 - Item - Scarlet Enclave - Shaman - Elemental 6P Bonus"] = {
1226978,
},
["S03 - Item - Scarlet Enclave - Shaman - Enhancement 2P Bonus"] = {
1226984,
},
["S03 - Item - Scarlet Enclave - Shaman - Enhancement 4P Bonus"] = {
1226986,
},
["S03 - Item - Scarlet Enclave - Shaman - Enhancement 6P Bonus"] = {
1226997,
},
["Fel-Touched Shade"] = {
1227024,
},
["S03 - Item - Scarlet Enclave - Shaman - Restoration 2P Bonus"] = {
1227093,
},
["S03 - Item - Scarlet Enclave - Shaman - Restoration 4P Bonus"] = {
1227099,
},
["S03 - Item - Scarlet Enclave - Shaman - Restoration 6P Bonus"] = {
1227111,
},
["[DNT] Lifebloom Instant Heal Tracker"] = {
1227128,
},
["S03 - Item - Scarlet Enclave - Shaman - Tank 2P Bonus"] = {
1227153,
},
["S03 - Item - Scarlet Enclave - Shaman - Tank 4P Bonus"] = {
1227159,
},
["S03 - Item - Scarlet Enclave - Shaman - Tank 6P Bonus"] = {
1227164,
},
["S03 - Item - Scarlet Enclave - Warlock - Damage 2P Bonus"] = {
1227175,
},
["S03 - Item - Scarlet Enclave - Warlock - Damage 4P Bonus"] = {
1227186,
},
["S03 - Item - Scarlet Enclave - Warlock - Damage 6P Bonus"] = {
1227196,
},
["Wickedness"] = {
1227200,
},
["S03 - Item - Scarlet Enclave - Warlock - Tank 4P Bonus"] = {
1227204,
},
["S03 - Item - Scarlet Enclave - Warlock - Tank 2P Bonus"] = {
1227214,
},
["S03 - Item - Scarlet Enclave - Warlock - Tank 6P Bonus"] = {
1227228,
},
["S03 - Item - Scarlet Enclave - Warrior - Damage 2P Bonus"] = {
1227231,
},
["S03 - Item - Scarlet Enclave - Warrior - Damage 4P Bonus"] = {
1227232,
},
["S03 - Item - Scarlet Enclave - Warrior - Damage 6P Bonus"] = {
1227234,
},
["S03 - Item - Scarlet Enclave - Warrior - Protection 2P Bonus"] = {
1227237,
},
["S03 - Item - Scarlet Enclave - Warrior - Protection 4P Bonus"] = {
1227242,
},
["S03 - Item - Scarlet Enclave - Warrior - Protection 6P Bonus"] = {
1227245,
},
["Retrieve the Blade"] = {
1227298,
1227309,
1227358,
1227368,
},
["VIP Haute Club Membership"] = {
1227343,
},
["Shades of Darkness"] = {
1227406,
},
["Eradication"] = {
1227417,
},
["Kodo Bones"] = {
1227509,
},
["Play Camera Grab Scene (DNT)"] = {
1227592,
},
["Play Timeline Scene (DNT)"] = {
1227593,
},
["Hallowed Dive"] = {
1227696,
1227879,
},
["Might of Menethil"] = {
1227820,
},
["Shoot Arrow"] = {
1227887,
},
["Ritual Light"] = {
1228007,
},
["Cremation"] = {
1228044,
1228046,
},
["Beatrix Ability Cycle - Step 01"] = {
1228129,
},
["Beatrix Ability Cycle - Step 02"] = {
1228130,
},
["Beatrix Ability Cycle - Step 03"] = {
1228131,
},
["Beatrix Ability Cycle - Step 04"] = {
1228134,
},
["Explosive Shell"] = {
1228298,
1228304,
},
["Double Strike"] = {
1228366,
},
["Oil Spill"] = {
1228372,
1228373,
1228374,
},
["Fuse Lit"] = {
1228375,
},
["Sleeping"] = {
1228431,
1311984,
},
["(DNT) Power Bar Manager"] = {
1228479,
},
["Nemesis Aura"] = {
1228664,
},
["Permanent Feign Death (Scarlet Adds)"] = {
1229007,
},
["Friend of Pupper"] = {
1229045,
},
["Divine Conflagration"] = {
1229272,
1229275,
1229370,
1229396,
},
["Forging the Blade"] = {
1229337,
},
["Dawnwoven Fabric Proc [DNT]"] = {
1229374,
},
["[DNT] Tim's Test Visual"] = {
1229423,
1235492,
},
["Camp Tent"] = {
1229432,
1229487,
1255248,
},
["Boosted Rest"] = {
1229451,
},
["Execution Sentence"] = {
1229503,
},
["Faction Banner"] = {
1229504,
1255249,
1263425,
1290398,
},
["Boosted Intellect"] = {
1229513,
},
["Camp Chair"] = {
1229517,
1255250,
},
["Boosted Critical Chance"] = {
1229519,
},
["(DNT) Summon Martyr"] = {
1229683,
},
["(DNT) Summon Ravager"] = {
1229685,
},
["(DNT) Summon Magus"] = {
1229686,
},
["Incense Candle"] = {
1229705,
1255251,
},
["Blinding Flare"] = {
1229714,
1229730,
},
["Boosted Spirit"] = {
1229718,
},
["Campfire"] = {
1229736,
},
["Welcoming Campfire"] = {
1229739,
1289723,
},
["Camp Benefits"] = {
1229741,
},
["Fish Bowl"] = {
1229745,
1255254,
},
["Fish"] = {
1229754,
},
["(DNT) Caldoran Phase 1 to 2 Transition Aura"] = {
1229756,
},
["Authoritative Slam"] = {
1229760,
},
["(DNT) Ride Caldoran Vehicle"] = {
1230092,
},
["Boosted Stats"] = {
1230098,
1230653,
},
["Rending Slash"] = {
1230099,
},
["Wild Aperture"] = {
1230105,
},
["Wild Fissure"] = {
1230106,
1231834,
},
["First Aid Kit"] = {
1230117,
1255255,
},
["Boosted Stamina"] = {
1230124,
},
["Lodestone"] = {
1230161,
1255256,
},
["Boosted Attack Power"] = {
1230164,
},
["Sharpening Wheel"] = {
1230171,
1255257,
},
["Extra Strength"] = {
1230172,
},
["Incite Truth"] = {
1230203,
},
["(DNT) Power Up Cosmetic"] = {
1230225,
1235413,
},
["Entangling Shot"] = {
1230255,
1230283,
1231085,
},
["Gol'gere Death"] = {
1230288,
},
["Profane Inferno"] = {
1230292,
1230295,
},
["(DNT) Fire Visuals"] = {
1230312,
1230313,
},
["Vengeful Rage"] = {
1230319,
},
["Glacial Aegis"] = {
1230325,
1230326,
1230328,
1230330,
},
["Conjure Portal"] = {
1230333,
},
["Radiant Portal"] = {
1230361,
},
["Gol'gere Despawn"] = {
1230362,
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
["Foreman Bark"] = {
1230537,
},
["Call Thisalee"] = {
1230538,
},
["Boosted Spell Power"] = {
1230552,
},
["[DNT] Vehicle Force Cast"] = {
1230558,
1230646,
1255770,
},
["Mana Well"] = {
1230564,
1255259,
},
["Hyjal Teleport"] = {
1230578,
},
["Boosted Mana Regeneration"] = {
1230587,
},
["Reveal Metal"] = {
1230589,
},
["(DNT) Caldoran RP Stun"] = {
1230636,
1241465,
},
["Fiery Eruption"] = {
1230638,
},
["Enchanted Lute"] = {
1230643,
1255260,
},
["Everlook Teleport"] = {
1230649,
},
["Reagent Bot"] = {
1230656,
1255261,
},
["Cessation"] = {
1230695,
1230697,
},
["(DNT) Power Bar Manager Corrupted"] = {
1230705,
},
["Bloodflame"] = {
1230717,
},
["Tim's Test Weapon Visual"] = {
1230796,
},
["(DNT) Ash Weather"] = {
1230812,
1233376,
},
["Ruinous Presence"] = {
1230895,
1230897,
},
["Flight Form"] = {
1230914,
},
["(DNT) Knights of the Crusade Cosmetic Aura"] = {
1230927,
},
["(DNT) Golden Ghost Aura"] = {
1230940,
},
["Abandoned Experiment"] = {
1230943,
},
["Infusion of Souls"] = {
1230948,
1232093,
1232094,
1232095,
1232096,
1232104,
},
["Darkgraven Blade"] = {
1231027,
1235705,
1235708,
},
["Place Portiporter"] = {
1231040,
},
["Pinch of Gunpowder Area Trigger [DNT]"] = {
1231070,
},
["Stock Break"] = {
1232387,
},
["Target: Avenger's Shield"] = {
1231113,
},
["Battering Ram"] = {
1231147,
1231157,
1231168,
},
["Send Mail"] = {
1231173,
},
["Scarlet Rally"] = {
1231202,
1231203,
1231204,
},
["Glorious Polymorph"] = {
1231212,
1231215,
},
["Reborn Inspiration"] = {
1231227,
1231230,
1231231,
},
["Wyvern's Breath"] = {
1231245,
1231247,
},
["Blades of Light"] = {
1231264,
},
["Throw Food"] = {
1231272,
},
["Righteous Pursuit"] = {
1231278,
},
["Citizen's Arrest"] = {
1231280,
},
["Fruit Punch"] = {
1231284,
},
["Ablaze"] = {
1262884,
},
["Watchman's Mark"] = {
1231310,
},
["Radiant Divide"] = {
1231314,
},
["Rabid Bite"] = {
1231317,
},
["Beatrix Spell 1"] = {
1231338,
1231347,
},
["Shattered Onslaught"] = {
1231355,
},
["Feral Dedication"] = {
1231380,
1231381,
},
["Divine Avatar"] = {
1231383,
1236306,
},
["Stalk"] = {
1231384,
},
["Stalking Shadows"] = {
1231385,
},
["Chew Hamstring"] = {
1231397,
},
["Lobby"] = {
1231400,
},
["Bribe"] = {
1231401,
},
["Coup"] = {
1231404,
1231416,
1231420,
1231424,
1231764,
1231765,
},
["Toss"] = {
1231431,
},
["Wrangle"] = {
1231433,
1231434,
1231435,
},
["Regicide"] = {
1231436,
},
["Crimson Crusade"] = {
1231456,
1232893,
1235330,
1235335,
1235336,
1235337,
1235340,
1235341,
1235344,
1235347,
1235348,
1235349,
},
["Summon Ashbringer"] = {
1231466,
},
["Queensfall"] = {
1231476,
1232182,
1232183,
},
["Enforce the Law"] = {
1231488,
1231489,
1231490,
},
["Fallen Regality"] = {
1231491,
1231492,
1232184,
1232185,
1232186,
},
["Mercy by Fire"] = {
1231498,
1232890,
1235353,
1235354,
1235355,
1235357,
1235358,
1235359,
1235361,
1235390,
},
["Might of Vis'era"] = {
1231541,
1232842,
},
["Time is Money"] = {
1231503,
},
["Thirst of Vis'era"] = {
1231505,
},
["Summon Troops - Infantry"] = {
1231510,
},
["Expose"] = {
1231511,
},
["Summon Troops - Cavalry"] = {
1231523,
},
["Summon Troops - Mage"] = {
1231524,
},
["Summon Troops - Archer"] = {
1231525,
},
["Summon Troops - Priest"] = {
1231526,
},
["Summon Troops - Artillery"] = {
1231530,
},
["Demonic Thrash"] = {
1231552,
1231555,
1231557,
1231558,
},
["Tools of the Nathrezim"] = {
1231556,
1231559,
1231560,
},
["Summon Troops"] = {
1231566,
},
["Tidal Force"] = {
1231587,
},
["Heating the Blade"] = {
1234253,
},
["Bestial Focus"] = {
1231590,
1231591,
},
["Strand of Fate"] = {
1231595,
1231601,
1231603,
1232958,
1232959,
1232969,
1232976,
},
["Companion Incapacitated"] = {
1231602,
},
["Unlock"] = {
1231611,
},
["Teleported to Safety"] = {
1231615,
},
["Load Cannon"] = {
1231617,
},
["Wheel Visual"] = {
1231632,
},
["Cannonfire"] = {
1231639,
},
["Scarlet Arrows"] = {
1231642,
1231667,
1233151,
},
["(DNT) Remove Tony's God Mode"] = {
1231668,
},
["Spire of Sacrifice"] = {
1231682,
1231683,
},
["Mortar Combat"] = {
1231685,
1231688,
1231705,
1231706,
1231709,
1237922,
},
["High Tide Call"] = {
1231686,
1231687,
},
["Thundering Hooves"] = {
1231711,
1231712,
1231714,
1231715,
},
["Lethargy"] = {
1231752,
},
["Anvil"] = {
1231768,
1231770,
},
["Scarlet Phalanx"] = {
1231773,
1231774,
1231775,
1231778,
1231807,
1231809,
1231810,
1231813,
1237862,
},
["Nature's Guardians"] = {
1231860,
},
["(DNT) Scarlet Hollow Spawn Spell"] = {
1231863,
},
["Confession"] = {
1231866,
1231916,
1231918,
1231920,
1231987,
},
["Strength of the Bear"] = {
1231883,
},
["Accuracy of the Owl"] = {
1231884,
},
["Speed of the Cat"] = {
1231886,
},
["Agility of the Raptor"] = {
1231888,
},
["Power of the Gorilla"] = {
1231891,
},
["Ferocity of the Crocolisk"] = {
1231894,
},
["Brilliance of Mr. Bigglesworth"] = {
1231896,
},
["Last Standard"] = {
1231903,
},
["Mote of Possibility"] = {
1231997,
1232004,
1232005,
1232200,
},
["Solistrasza's Gaze"] = {
1232009,
},
["Scarlet Dominion"] = {
1232014,
},
["Dominion of the Ashbringer"] = {
1232015,
},
["Aura of Dread"] = {
1232021,
},
["Crimson Flare"] = {
1232023,
1232032,
1232036,
1232062,
1232064,
1232088,
1232090,
1232108,
1236318,
},
["Mystical Refraction"] = {
1232030,
1232031,
},
["Portal: Elsewhere"] = {
1232033,
},
["Resilience of the Dawn"] = {
1232037,
},
["Blue Coalescence"] = {
1232038,
},
["Red Coalescence"] = {
1232039,
},
["Violet Coalescence"] = {
1232040,
},
["Ambition"] = {
1232043,
1232046,
},
["Hand of Reborn Justice"] = {
1232045,
1232050,
},
["Class Call"] = {
1232049,
1232643,
1232644,
1238323,
1239114,
},
["Ambitious Pursuit"] = {
1232051,
},
["Heads!"] = {
1232052,
},
["Lucky Doubloon"] = {
1233280,
},
["Troop Randomizer"] = {
1232125,
1232127,
},
["Spawn Blue Wards [DNT]"] = {
1232126,
},
["Spawn Red Wards [DNT]"] = {
1232133,
},
["Spawn Green Wards [DNT]"] = {
1232137,
},
["Spawn Yellow Wards [DNT]"] = {
1232140,
},
["Green Coalescence"] = {
1232141,
},
["Yellow Coalescence"] = {
1232142,
},
["Orange Coalescence"] = {
1232144,
},
["Distracted"] = {
1232146,
},
["Attack Power - Feral (+700)"] = {
1232151,
},
["Attack Power - Feral (+645)"] = {
1232152,
},
["Hybrid Healing/Spell Dam 317/106"] = {
1232158,
},
["Hybrid Healing/Spell Dam 294/98"] = {
1232159,
},
["Hybrid Healing/Spell Dam 271/91"] = {
1232160,
},
["Hybrid Healing/Spell Dam 249/83"] = {
1232161,
},
["Hybrid Healing/Spell Dam 114/38"] = {
1232162,
},
["Hybrid Healing/Spell Dam 117/39"] = {
1232163,
},
["Hybrid Healing/Spell Dam 119/40"] = {
1232164,
},
["Hybrid Healing/Spell Dam 121/41"] = {
1232165,
},
["Hybrid Healing/Spell Dam 123/42"] = {
1232166,
},
["Hybrid Healing/Spell Dam 125/42"] = {
1232167,
},
["Debilitating Strike"] = {
1232190,
1232191,
},
["Create"] = {
1232202,
1234596,
1297048,
1308883,
},
["Armistice"] = {
1232218,
},
["Calaboulder"] = {
1232235,
},
["Convergence"] = {
1232237,
1232238,
1232239,
1232240,
1232241,
1232242,
1232243,
},
["Magic Ward [DNT]"] = {
1232245,
},
["Trigger"] = {
1232279,
1235132,
1250201,
1255937,
1255939,
1270195,
1291979,
1294194,
1295392,
1295852,
},
["Aberrant Bloat"] = {
1232333,
1232670,
},
["Add page"] = {
1232345,
},
["Body Swap"] = {
1232378,
},
["Dominance Aura"] = {
1232383,
1232572,
},
["Guardian Aura"] = {
1232384,
1232575,
},
["Liberation Aura"] = {
1232385,
1232581,
},
["Commander's Call"] = {
1232386,
},
["Rose's Thorn"] = {
1232390,
1232639,
1233247,
},
["Scarlet Portalis"] = {
1232393,
},
["Portal Effect: Scarlet Enclave"] = {
1232395,
1235133,
1235749,
},
["[DNT] Ricky Bismuth Stealth"] = {
1232406,
},
["[DNT] Tim's Test Visual 2"] = {
1232627,
},
["Generic Sound Squisher - Creature Crusher"] = {
1232674,
1313470,
},
["Crippling Strike"] = {
1232685,
},
["Crippling Wound"] = {
1232686,
},
["Stampede"] = {
1232689,
1232690,
1232691,
1232692,
1232693,
1232697,
},
["(DNT) Summon Whelps Cover Spell"] = {
1232736,
1232737,
1236326,
},
["[DNT] Teleport"] = {
1232816,
1232817,
1232818,
1232819,
1232820,
},
["Scarlet Arrow"] = {
1232839,
},
["[DNT] Stealth"] = {
1232994,
},
["Battle Cry"] = {
1233293,
},
["(DNT) Hallway Corpse Beg"] = {
1233347,
},
["Divine Hammer"] = {
1233348,
1233350,
1233361,
1233362,
},
["(DNT) Hallway Corpse Cry"] = {
1233369,
},
["Righteous Reckoning"] = {
1233396,
},
["Trick Shots"] = {
1233451,
},
["[DNT] Righteous Reckoning"] = {
1233468,
},
["Avenging Shield"] = {
1233525,
},
["Spiked Bulwark"] = {
1233552,
},
["Scarlet Grasp"] = {
1233848,
},
["Infernalist Armor"] = {
1233988,
},
["Slammin'"] = {
1234005,
},
["Reckless Strength"] = {
1234031,
},
["Block Value 07"] = {
1234033,
},
["Block Value 09"] = {
1234034,
},
["Block Value 06"] = {
1234035,
},
["Block Value 04"] = {
1234036,
},
["Block Value 03"] = {
1234037,
},
["Increased Hit Chance 2"] = {
1234041,
1234806,
},
["Gladiator's Cunning"] = {
1234067,
},
["Punch Harder"] = {
1234069,
},
["Flurry of Blades"] = {
1234071,
},
["Increase Shadow Dam 76"] = {
1234085,
},
["Increase Shadow Dam 73"] = {
1234086,
},
["DO NOT TRANSLATE"] = {
1234256,
1237635,
},
["Hack and Smash"] = {
1234318,
},
["[DNT] 15s Delay"] = {
1234343,
},
["[DNT] Remove Cannonballs"] = {
1234350,
},
["[DNT] Consume Cannonball"] = {
1234352,
},
["[DNT] Transform Precast Visual"] = {
1234580,
},
["[DNT] Summon Scarlet Cannoneer"] = {
1234597,
},
["[DNT] Putress Prison"] = {
1234682,
},
["(DNT) Hallway Corpse Roar"] = {
1234937,
},
["(DNT) Hallway Corpse Cheer"] = {
1234946,
},
["(DNT) Hallway Corpse Kneel"] = {
1234951,
},
["(DNT) Hallway Corpse Laugh"] = {
1234952,
},
["(DNT) Hallway Corpse Point"] = {
1234955,
},
["(DNT) Hallway Corpse Shout"] = {
1234958,
},
["(DNT) Hallway Corpse Stun"] = {
1234959,
},
["(DNT) Hallway Corpse Exclamation"] = {
1234960,
},
["(DNT) Hallway Corpse Wave"] = {
1234961,
},
["(DNT) Hallway Corpse Fall"] = {
1234962,
},
["(DNT) Hallway Corpse Cast Directed"] = {
1234964,
},
["(DNT) Hallway Corpse Cast Omni"] = {
1234965,
},
["Poultry Precision (Guns) 1"] = {
1234967,
},
["Poultry Precision (Guns) 2"] = {
1234968,
},
["Poultry Precision (Guns) - Auto Shot"] = {
1234972,
},
["Poultry Precision (Guns) - Arcane Shot"] = {
1234973,
},
["Poultry Precision (Guns) - Multi-Shot"] = {
1234976,
},
["Poultry Precision (Guns) - Scorpid Sting"] = {
1234977,
},
["Poultry Precision (Guns) - Serpent Sting"] = {
1234978,
},
["Poultry Precision (Guns) - Viper Sting"] = {
1234979,
},
["Poultry Precision (Guns) - Steady Shot"] = {
1234980,
},
["Poultry Precision (Guns) - Kill Shot"] = {
1234981,
},
["Poultry Precision (Guns) 3"] = {
1234983,
},
["Poultry Precision (Guns) - Distracting Shot"] = {
1234984,
},
["Poultry Precision (Guns) - Tranquilizing Shot"] = {
1234987,
},
["Poultry Precision (Guns) - Aimed Shot"] = {
1234990,
},
["Poultry Precision (Guns) - Explosive Shot"] = {
1234991,
},
["Poultry Precision (Guns) - Explosive Shot Impact"] = {
1234992,
},
["Poultry Precision (Guns) - Wyvern Sting"] = {
1234993,
},
["Poultry Precision (Guns) - Trap Launcher Freezing"] = {
1234994,
},
["Poultry Precision (Guns) - Trap Launcher Frost"] = {
1234997,
},
["Poultry Precision (Guns) - Trap Launcher Immolation"] = {
1234998,
},
["Poultry Precision (Guns) - Trap Launcher Explosive"] = {
1234999,
},
["Poultry Precision (Guns) - Flare"] = {
1235000,
},
["Poultry Precision (Guns) - Volley"] = {
1235002,
},
["Poultry Precision (Guns) - Concussive Shot"] = {
1235003,
},
["Poultry Precision (Guns) - Scatter Shot"] = {
1235004,
},
["Poultry Precision Scope"] = {
1236217,
},
["[DNT] Spawn Event"] = {
1235080,
1243433,
1243434,
1250056,
1250060,
1252807,
1252890,
1253880,
1253882,
1254114,
1254115,
1254164,
1324985,
},
["[DNT] Force Summoner to Ride Vehicle"] = {
1235139,
},
["Ride Gryphon"] = {
1235140,
},
["[DNT] Eject all Passengers"] = {
1235141,
},
["Herb Gathering"] = {
1235236,
},
["(DNT) Screen Shake"] = {
1235537,
1235539,
},
["[DNT] Frozen Emote"] = {
1235805,
},
["Poultry Precision (Bows) - Auto Shot"] = {
1236221,
},
["Poultry Precision (Bows) - Arcane Shot"] = {
1236222,
},
["Poultry Precision (Bows) - Multi-Shot"] = {
1236223,
},
["Poultry Precision (Bows) - Scorpid Sting"] = {
1236224,
},
["Poultry Precision (Bows) - Serpent Sting"] = {
1236225,
},
["Poultry Precision (Bows) - Viper Sting"] = {
1236226,
},
["Poultry Precision (Bows) 1"] = {
1236227,
},
["Poultry Precision (Bows) - Aimed Shot"] = {
1236232,
},
["Poultry Precision (Bows) - Explosive Shot"] = {
1236233,
},
["Poultry Precision (Bows) - Explosive Shot Impact"] = {
1236234,
},
["Poultry Precision (Bows) - Wyvern Sting"] = {
1236235,
},
["Poultry Precision (Bows) - Trap Launcher Freezing"] = {
1236236,
},
["Poultry Precision (Bows) - Trap Launcher Immolation"] = {
1236237,
},
["Poultry Precision (Bows) - Trap Launcher Explosive"] = {
1236238,
},
["Poultry Precision (Bows) - Chimera Shot"] = {
1236239,
},
["Poultry Precision (Bows) - Flare"] = {
1236241,
},
["Poultry Precision (Bows) 2"] = {
1236242,
},
["Poultry Precision (Guns) - Chimera Shot"] = {
1236246,
},
["Poultry Precision (Bows) - Distracting Shot"] = {
1236510,
},
["Poultry Precision (Bows) - Tranquilizing Shot"] = {
1236511,
},
["Poultry Precision (Bows) - Concussive Shot"] = {
1236516,
},
["Poultry Precision (Bows) - Scatter Shot"] = {
1236517,
},
["Poultry Precision (Bows) - Steady Shot"] = {
1236518,
},
["Poultry Precision (Bows) - Kill Shot"] = {
1236519,
},
["Poultry Precision (Bows) 3"] = {
1236520,
},
["Poultry Precision (Crossbows) - Auto Shot"] = {
1236521,
},
["Poultry Precision (Crossbows) - Arcane Shot"] = {
1236522,
},
["Poultry Precision (Crossbows) - Multi-Shot"] = {
1236523,
},
["Poultry Precision (Crossbows) - Scorpid Sting"] = {
1236524,
},
["Poultry Precision (Crossbows) - Serpent Sting"] = {
1236525,
},
["Poultry Precision (Crossbows) - Viper Sting"] = {
1236526,
},
["Poultry Precision (Crossbows) 1"] = {
1236527,
},
["Poultry Precision (Crossbows) - Chimera Shot"] = {
1236528,
},
["Poultry Precision (Crossbows) - Explosive Shot"] = {
1236530,
},
["Poultry Precision (Crossbows) - Explosive Shot Impact"] = {
1236531,
},
["Poultry Precision (Crossbows) - Aimed Shot"] = {
1236532,
},
["Poultry Precision (Crossbows) - Wyvern Sting"] = {
1236534,
},
["Poultry Precision (Crossbows) - Trap Launcher Freezing"] = {
1236536,
},
["Poultry Precision (Crossbows) - Trap Launcher Immolation"] = {
1236537,
},
["Poultry Precision (Crossbows) - Trap Launcher Explosive"] = {
1236538,
},
["Poultry Precision (Crossbows) - Flare"] = {
1236539,
},
["Poultry Precision (Crossbows) 2"] = {
1236540,
},
["Poultry Precision (Crossbows) - Distracting Shot"] = {
1236541,
},
["Poultry Precision (Crossbows) - Tranquilizing Shot"] = {
1236542,
},
["Poultry Precision (Crossbows) - Concussive Shot"] = {
1236543,
},
["Poultry Precision (Crossbows) - Scatter Shot"] = {
1236544,
},
["Poultry Precision (Crossbows) - Steady Shot"] = {
1236545,
},
["Poultry Precision (Crossbows) - Kill Shot"] = {
1236546,
},
["Poultry Precision (Crossbows) 3"] = {
1236547,
},
["[DNT] Eastsea Jettison"] = {
1236641,
1236642,
},
["(DNT) Angela Spawn Visuals"] = {
1236799,
},
["Experiment-800M"] = {
1236814,
1236815,
1236816,
1236819,
1236821,
1236825,
1236828,
1236830,
1236833,
1236834,
1236837,
1236838,
1236839,
1236840,
1236841,
1236842,
1236843,
1236844,
1236845,
1236846,
1236847,
1236848,
},
["Magnetic Object [DNT]"] = {
1236922,
},
["(DNT) Energize Self"] = {
1237114,
},
["Increase Shadow Dam"] = {
1237162,
1237164,
1237165,
},
["Holy Conduit"] = {
1237268,
},
["(DNT) Caldoran Berserk Timer"] = {
1237364,
},
["[DNT] Chest Copy"] = {
1237701,
},
["(DNT) Ride Vehicle Camera Test"] = {
1237726,
},
["[DNT] Periodic Carrion Swarm"] = {
1237762,
},
["[DNT] Periodic Screeching Terror"] = {
1237763,
},
["[DNT] Periodic Circle of Domination"] = {
1237764,
},
["Sunlight"] = {
1239543,
},
["Teleport Target to Self"] = {
1240062,
},
["Prevent Time Freeze"] = {
1240113,
},
["Rediscovering the Light"] = {
1240330,
},
["Test Profession"] = {
1240337,
1240365,
1240366,
1240367,
1240368,
1240375,
},
["Smelt Copper (Test)"] = {
1240345,
},
["S03 - Item - Scarlet Enclave - Paladin - Shockadin 2P Bonus"] = {
1240571,
},
["S03 - Item - Scarlet Enclave - Paladin - Shockadin 6P Bonus"] = {
1240573,
},
["Channeling"] = {
1240822,
},
["Manamorph"] = {
1240869,
},
["Restless Blades"] = {
1241797,
},
["Summon Eagle Companion"] = {
1242393,
},
["(DNT) Bloodmane Cosmetic Equipment"] = {
1242694,
},
["(DNT) Summon Implode Stalker"] = {
1243108,
},
["Slipped!"] = {
1243170,
},
["Impervious"] = {
1243264,
1243265,
1243268,
},
["Imps!!"] = {
1243312,
},
["Imps!"] = {
1243318,
},
["(DNT) Imp Spawn Spell"] = {
1243319,
},
["Open Book Visual"] = {
1243327,
},
["Dig"] = {
1246455,
1292570,
},
["(DNT) Bonesnout Charge Active"] = {
1243562,
1243564,
},
["Wild Charge"] = {
1243805,
},
["Severe Weather"] = {
1243823,
},
["Soothed"] = {
1243846,
},
["Quenched"] = {
1243847,
1247183,
},
["[DNT] Vek'zol Trigger"] = {
1243958,
},
["[DNT] Summon Noxious Slimes"] = {
1243965,
},
["Well Fed XP Boost"] = {
1243969,
},
["Test Crocolisk Gumbo"] = {
1244245,
},
["Minor Healing Potion"] = {
1244431,
},
["[DNT] Leyline Rift Visual Aura"] = {
1244447,
},
["Improvised Weapon"] = {
1244482,
},
["Best Served Cold"] = {
1244493,
1245095,
},
["Lesser Discolored Healing Potion"] = {
1244645,
},
["Discolored Healing Potion"] = {
1244646,
},
["Greater Discolored Healing Potion"] = {
1244647,
},
["Superior Discolored Healing Potion"] = {
1244648,
},
["Flaming Bolts"] = {
1244671,
1244674,
},
["Restore"] = {
1244951,
},
["Shadow Bolts"] = {
1245010,
1245011,
},
["Frost Bolts"] = {
1245086,
1245088,
},
["Lightning Bolts"] = {
1245113,
1245114,
},
["Bestial Roar"] = {
1245119,
},
["Item Script Test [DNT]"] = {
1245158,
},
["Vicious Maul"] = {
1245164,
},
["Minor Arcane Elixir"] = {
1245246,
},
["Elixir of Minor Force"] = {
1245250,
},
["Copper Rod"] = {
1245287,
},
["[DNT] Summon Large Noxious Slimes"] = {
1245288,
},
["Dust to Motes"] = {
1245320,
},
["Novice's Practice Wand"] = {
1245321,
},
["Summon Minimus Tentaculus"] = {
1245705,
},
["Critter-Killer"] = {
1245713,
},
["Find Target"] = {
1245714,
},
["Shadow Channeling - Channel Cast Visual"] = {
1245747,
},
["Summon Rumbler"] = {
1246059,
},
["Summon Rumblers"] = {
1246092,
},
["Crimson Wrest"] = {
1246453,
1246456,
},
["Urge to Kill"] = {
1246475,
},
["Planting Seed"] = {
1246989,
},
["Mark of the Satyr"] = {
1247224,
},
["Profane Protection"] = {
1247237,
},
["Stock Crate"] = {
1316591,
1316595,
1316596,
1316597,
1316598,
1320922,
},
["Equip Transmog Outfit"] = {
1247613,
1263886,
1283376,
},
["Spinefin Halibut"] = {
1247741,
},
["(DNT) Profane Totem Death Visuals"] = {
1247916,
},
["Clear Current Transmogrifications"] = {
1247917,
},
["(DNT) Summon Corrupted Spiders"] = {
1248071,
},
["(DNT) Corrupted Add Spawn Visuals"] = {
1248083,
},
["(DNT) Summon Corrupted Wolves"] = {
1248093,
},
["(DNT) Summon Corrupted Bear"] = {
1248095,
},
["Nutritious Food"] = {
1249517,
},
["Glaive Thrower"] = {
1248471,
},
["Fire Glaive"] = {
1248473,
},
["Increase Healing 100"] = {
1248637,
},
["[DNT] Rimtori Ritual Trigger"] = {
1248672,
},
["Recovery"] = {
1248759,
},
["Revelation"] = {
1248808,
1323377,
1323392,
1323400,
1323410,
1323418,
1323419,
},
["Fraxinus the Younger"] = {
1249183,
},
["Cerulean Dye"] = {
1249630,
},
["Magenta Dye"] = {
1249631,
},
["Viridian Dye"] = {
1249632,
},
["Sulfuric Acid"] = {
1249633,
},
["Sandpaper"] = {
1249634,
},
["Smelt Azerothium"] = {
1249637,
},
["Summoning Disorientation"] = {
1324106,
},
["Credit Granter"] = {
1249828,
1257129,
},
["Quest"] = {
1249991,
1250226,
},
["Tracking [DNT]"] = {
1250207,
},
["[DNT] Stage Spawn"] = {
1250228,
},
["(DNT) Frozen Treant Visuals"] = {
1250313,
},
["Withering Link"] = {
1250421,
},
["The Allfur"] = {
1250617,
1250618,
},
["Potion of Predatory Senses"] = {
1250900,
},
["Upgrade the Well"] = {
1250834,
},
["Upgrade the Tents"] = {
1250840,
},
["Upgrade the Cloth"] = {
1251214,
},
["Taxi"] = {
1251231,
},
["Increase Fire Dam 73"] = {
1251380,
},
["Parachute"] = {
1251394,
},
["Paeonia's Melody"] = {
1251474,
1251563,
},
["(DNT) Far Sight Trap Aura"] = {
1251535,
},
["(DNT) Far Sight Trap Cosmetic Equipment"] = {
1251536,
1251684,
},
["(DNT) Bloodmane's Sight Time Limit"] = {
1251688,
1251705,
},
["Dry"] = {
1251691,
},
["Cooled"] = {
1251693,
},
["Caustic Smog Potion"] = {
1252526,
},
["Disorienting Smog Potion"] = {
1252545,
},
["Drying Off"] = {
1252017,
},
["Venomous Blood"] = {
1251993,
},
["Increased Hit Chance 1 - Imperial Set"] = {
1251990,
},
["Increased Critical 1 - All - Imperial Set"] = {
1251991,
},
["Test Bleed"] = {
1252000,
},
["Increased Critical 1 - All - Blessed Plate Set"] = {
1252010,
},
["Increase Spell Dam 21 - Blessed Plate Set"] = {
1252012,
},
["Increased Hit Chance 2 - Blessed Plate Set"] = {
1252013,
},
["Torrential Rain"] = {
1252030,
1269958,
},
["1d6"] = {
1252083,
},
["(DNT) TEST Mini Visuals"] = {
1252100,
},
["Activate"] = {
1252154,
1310506,
1253123,
1253124,
1253125,
1253126,
1285699,
1285700,
1285701,
1285702,
1310507,
1310508,
1310509,
},
["Cable"] = {
1252180,
1252183,
},
["(DNT) TEST Skeleton Mini Visuals"] = {
1252188,
},
["Gears"] = {
1252189,
},
["Wind Rush"] = {
1252460,
},
["Lower Lift"] = {
1252482,
1252512,
},
["Cooking Shortcut"] = {
1252879,
},
["Portal to Dalaran"] = {
1253127,
1330181,
},
["Timer"] = {
1253128,
1253356,
1253372,
1253946,
1293988,
1294203,
1294207,
1307654,
1307779,
1307889,
1308029,
1308643,
1308660,
1308664,
1308854,
1309143,
1311812,
1311815,
1317232,
1317233,
1317234,
1317235,
},
["Fly Away!"] = {
1253200,
},
["[DNT] Head Scratcher"] = {
1253298,
},
["Unicorn's Feast"] = {
1253321,
},
["You Smell Like Garbage"] = {
1253348,
},
["Garbage Smell"] = {
1253351,
},
["Hard Pull"] = {
1253365,
1253366,
},
["Spectral Presence"] = {
1253375,
},
["(DNT) Raise Dead Spawn Spell"] = {
1253413,
},
["Dying Will"] = {
1253414,
},
["Play Stay A While Scene (DNT)"] = {
1253673,
},
["Digging"] = {
1253772,
},
["Summon Undead"] = {
1253999,
1254002,
},
["Sharpen the Tools"] = {
1254090,
},
["Roll the dice!"] = {
1254170,
1254215,
1254217,
1254220,
1254221,
1254233,
},
["Eternal Reward"] = {
1254268,
1254269,
1254287,
},
["(DNT) Coin Area Trigger"] = {
1254344,
1254348,
},
["Dread Bite"] = {
1254442,
1254443,
1254444,
1254446,
},
["Bloodfury"] = {
1254480,
},
["Buzzing Insects"] = {
1254492,
},
["Wild Detonation"] = {
1254516,
1254523,
1254524,
},
["Cleansed"] = {
1254546,
},
["On Thin Ice"] = {
1254562,
1254565,
},
["Pirates!"] = {
1254585,
1254586,
},
["Mark of Akir"] = {
1254832,
},
["[DNT] Complete Quest"] = {
1254837,
1259327,
},
["Channel Winds"] = {
1254892,
1265896,
},
["Shen'dar Offering"] = {
1254945,
},
["Mark of Honor"] = {
1255230,
1255231,
},
["Spirit of Wind"] = {
1255944,
1297994,
1317253,
},
["Wind Hollow"] = {
1255945,
},
["Forest Gale"] = {
1255946,
},
["Trigger Aura"] = {
1255949,
1263377,
1269707,
1286240,
1305729,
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
["Weightless"] = {
1256158,
},
["Tow Beam"] = {
1256161,
},
["Ride Caravan"] = {
1256168,
},
["Priestess Levitation"] = {
1256187,
},
["Pylon Protection Radius"] = {
1256522,
},
["Mana Beam"] = {
1256531,
},
["Wrangled"] = {
1256537,
1256690,
},
["Wind Bridge"] = {
1256704,
1256717,
1326608,
},
["Flutterfly Dust"] = {
1257014,
},
["Angry!"] = {
1257019,
},
["Throw Bone"] = {
1258367,
},
["Summon Index Esoteria"] = {
1258483,
},
["Increase Healing 22/ Dam 8"] = {
1258494,
},
["Blessing of Zephras"] = {
1258510,
},
["Flee to Safety"] = {
1258518,
},
["Taken Down"] = {
1258519,
},
["Create Water Sample"] = {
1258764,
1258777,
},
["Create Staff"] = {
1258784,
},
["Skeleton Spawn Visual"] = {
1258819,
},
["Faladiel's Note"] = {
1258832,
},
["Bone Burrow"] = {
1258969,
},
["Rescue Gelkis Captive"] = {
1259002,
},
["Shen'dralas Ghost"] = {
1259284,
},
["Simple Poultice"] = {
1259342,
},
["Woolen Tourniquet"] = {
1259347,
},
["Portal to Rohaashi Spires"] = {
1259410,
1271396,
},
["Walking on Air"] = {
1259417,
},
["(DNT) Cosmetic Kneel"] = {
1259487,
},
["(DNT) Cosmetic Cry"] = {
1259489,
},
["Newborn Shriekling"] = {
1259630,
},
["Elemental Insight"] = {
1259707,
},
["Wind Blessed"] = {
1259710,
},
["Will to Survive"] = {
1259718,
},
["Artisan's Precision"] = {
1259719,
},
["Big Game Hunter"] = {
1259721,
},
["Elune's Light"] = {
1259799,
},
["Drums of War"] = {
1259907,
},
["Debilitated"] = {
1260001,
},
["RP Summon"] = {
1260167,
},
["Gelkis Banner"] = {
1260168,
},
["Touch of the Grave"] = {
1260189,
1260201,
},
["Stick Brain [DNT]"] = {
1260282,
},
["Throw Stick"] = {
1260283,
},
["Catch Stick"] = {
1260287,
},
["Burning Tent"] = {
1260624,
1291434,
1291435,
1291436,
1291437,
},
["Burn Tent"] = {
1260645,
},
["[DNT] Pet Run Away Test"] = {
1260743,
},
["Tracked"] = {
1260789,
},
["Eavesdrop"] = {
1261177,
},
["(DNT) Jason's Melancholy"] = {
1261190,
1261191,
},
["Launch Glaive"] = {
1261221,
1261222,
},
["Repairing"] = {
1261425,
},
["Character Title Unlock"] = {
1261773,
1261774,
},
["Tangled"] = {
1261939,
},
["(DNT) Kathris Vehicle"] = {
1261985,
},
["(DNT) Kathris Seat Spell"] = {
1262002,
},
["Parcel of Mail"] = {
1262139,
},
["Small Target"] = {
1262149,
},
["Bloodfeast"] = {
1262230,
1262239,
},
["Pearl of Elune"] = {
1262321,
},
["Rathiril's Water Waltz"] = {
1262528,
},
["Scale Design Considerations"] = {
1262542,
},
["Stompable"] = {
1262920,
},
["Fearful"] = {
1262943,
},
["Vengeful"] = {
1262962,
},
["Rock Garden"] = {
1279455,
1279456,
1279459,
1279537,
1279538,
1279539,
},
["Boiling Scream"] = {
1263086,
1328837,
1328865,
},
["T1 Set Piece Test"] = {
1263095,
},
["Faster Attack I"] = {
1263099,
},
["Faster Attack II"] = {
1263100,
},
["Faster Attack III"] = {
1263102,
},
["Faster Attack IV"] = {
1263104,
},
["Faster Attack V"] = {
1263107,
},
["Faster Attack VI"] = {
1263109,
},
["Faster Attack VII"] = {
1263110,
},
["Slower Attack I"] = {
1263111,
},
["Slower Attack II"] = {
1263113,
},
["Slower Attack III"] = {
1263114,
},
["Rotting Spit"] = {
1263244,
1263726,
},
["Thornwhip"] = {
1263260,
},
["Embedded Thorns"] = {
1263261,
},
["Siphoned Mana"] = {
1263337,
},
["Portal to the Violet Chamber"] = {
1263296,
1297791,
1297938,
},
["T2 Set Piece Test"] = {
1263335,
},
["Attempt to Summon Undead Ravager"] = {
1263343,
},
["T3 Set Piece Test"] = {
1263349,
},
["T4 Set Piece Test"] = {
1263352,
},
["Ball and Chain"] = {
1263356,
},
["Break Chain"] = {
1263364,
},
["(DNT) Water Dunk Cosmetics"] = {
1263380,
},
["Theater Lightning"] = {
1263388,
1263389,
1263390,
1263407,
},
["Summon Snortsnout"] = {
1263443,
},
["Battle Snort"] = {
1263629,
},
["Create Object"] = {
1263704,
},
["Portal Effect: Dalaran"] = {
1263986,
},
["(DNT) Water Dunk Aura"] = {
1264000,
},
["Speak With Animals"] = {
1264118,
},
["Forgotten Memories"] = {
1264340,
},
["Blue Eyes"] = {
1264377,
},
["Green Eyes"] = {
1264400,
},
["Red Eyes"] = {
1264401,
1272112,
},
["Statue Shake"] = {
1264413,
},
["Extremely Loud Bark"] = {
1264437,
},
["Sonic Blast"] = {
1264483,
1264484,
1264486,
1264487,
1264488,
},
["Wake Splash"] = {
1264694,
1265472,
1265484,
},
["Pinch"] = {
1264735,
1264736,
1264739,
1264741,
1264742,
1264745,
1264749,
1264750,
1264751,
1264752,
},
["Mine!"] = {
1265054,
1265055,
1265056,
1265057,
1265058,
1265059,
1265060,
1265061,
1265062,
1265064,
},
["Savage Rend"] = {
1265065,
1265066,
1265067,
1265068,
1265069,
1265831,
1265833,
1265834,
1265835,
1265836,
},
["Badwind Slam"] = {
1265416,
},
["Watchful Eye"] = {
1265497,
1265500,
},
["Conqueror of Corpsefeeder"] = {
1265557,
},
["Summon Virulent Blood of Agamaggan"] = {
1265854,
},
["Wind Channeling"] = {
1265889,
},
["Ghost Light"] = {
1265983,
},
["Rohashi Spires"] = {
1266084,
},
["Corroding Spit"] = {
1266240,
},
["Bone Volley"] = {
1266271,
},
["Collect Courier's Shipment"] = {
1266359,
},
["Elemental Smite"] = {
1266401,
},
["Dummy Aura"] = {
1266456,
},
["Safety Goggles"] = {
1266692,
},
["(DNT) Pearl Death Dummy"] = {
1266742,
},
["(DNT) Kill Pearls"] = {
1266744,
},
["(DNT) Combat Pulse"] = {
1266753,
},
["Loot-A-Rang"] = {
1271487,
},
["Ultrasafe Rechargeable Battery"] = {
1271338,
1271344,
1271346,
1271347,
1271348,
1271349,
1271350,
1316794,
},
["(DNT) Summon Adds"] = {
1266970,
},
["Ritual Complete"] = {
1267010,
},
["Instakill"] = {
1267059,
},
["Scavenging"] = {
1267060,
},
["Abyssal Shield"] = {
1267113,
},
["Dismissal"] = {
1267193,
1291499,
1325764,
},
["Arcane Transference"] = {
1267199,
},
["Dread Raven Form"] = {
1268774,
},
["Spider Form"] = {
1268815,
},
["Thunder Lizard Form"] = {
1268826,
},
["Zephras Shadowgale Forest"] = {
1268954,
},
["Dreamfall"] = {
1269045,
1269931,
},
["Convoke the Spirits"] = {
1269047,
1269509,
1269510,
1269910,
},
["Assimilation"] = {
1269048,
1269525,
1269558,
1269573,
1269933,
},
["Prototype Recalibrator"] = {
1269140,
},
["Wild Form"] = {
1269150,
},
["Mount Hyjal Transporter"] = {
1269351,
},
["Mount Hyjal Transporter Failure"] = {
1269353,
},
["Cyclone Teleport Spawn VFX"] = {
1269456,
},
["Portal to Valanaar"] = {
1269464,
1269465,
1273006,
1273007,
1273009,
1273010,
1296339,
},
["(DNT) Spawn Spell"] = {
1269516,
},
["[DNT] Tainted Vilethorn"] = {
1269572,
},
["Store Quill"] = {
1269581,
1269582,
},
["Dreadful Screech"] = {
1269585,
},
["Dire Laceration"] = {
1269603,
},
["Silken Tomb"] = {
1269772,
},
["Savage Charge"] = {
1269864,
1269865,
1269874,
},
["Savage Slam"] = {
1269868,
1269877,
},
["Dust Storm"] = {
1269929,
},
["Crown of the Heavens"] = {
1269934,
},
["Soul Vigor"] = {
1269940,
1269945,
1270187,
},
["Fel Ash"] = {
1269955,
1308718,
},
["Sleeting Snow"] = {
1269960,
},
["Scorching Sun"] = {
1269962,
},
["Galeforce Wind"] = {
1269966,
},
["Charged Stone"] = {
1270060,
},
["Soul Sunder"] = {
1270099,
},
["[DNT] Illusion"] = {
1270104,
1270105,
},
["Alliance Standard"] = {
1270173,
},
["Rootbound Agony"] = {
1270257,
},
["Read Note"] = {
1270518,
},
["Pick Up Note"] = {
1270590,
},
["(DNT) Mana Regen"] = {
1270623,
1270631,
},
["Unstable Dream"] = {
1270643,
1270810,
},
["Dreamless Waking"] = {
1270648,
},
["Furious Breach"] = {
1270825,
},
["Poultryized!"] = {
1270942,
1270943,
1270944,
},
["(DNT) Linken' Boots of Iron"] = {
1270957,
1289413,
},
["Crushing Brambles"] = {
1271002,
},
["(DNT) Crushing Bramble Cosmetic Dummy"] = {
1271010,
},
["Gliding on Air"] = {
1271019,
1271020,
},
["Jammed Mechanism"] = {
1271044,
},
["Stealthman Tracker"] = {
1271280,
},
["Test Dissolve"] = {
1271393,
},
["Lunar Mark Protection"] = {
1271412,
},
["Forge Artisan Writ"] = {
1271424,
},
["Lunar Mark Search Periodic"] = {
1271427,
},
["(DNT) Ancient Wisp Test Spawn Visuals"] = {
1271430,
},
["(DNT) Ancient Wisp Test Mount Vehicle"] = {
1271443,
},
["Umbral Mark Protection"] = {
1271565,
},
["Copper Lode"] = {
1271688,
},
["Mining Lode"] = {
1271691,
1278115,
},
["(DNT) Fog of War Visual"] = {
1271819,
},
["Revolting Strike"] = {
1271844,
},
["Beseech the Mists"] = {
1271853,
1315307,
},
["Renewing Fog"] = {
1271864,
1271865,
1289927,
},
["Writhing Agony"] = {
1271866,
1271868,
},
["Tin Lode"] = {
1272212,
},
["Silver Lode"] = {
1272213,
},
["Iron Lode"] = {
1272214,
},
["Gold Lode"] = {
1272215,
},
["Mithril Lode"] = {
1272216,
},
["Truesilver Lode"] = {
1272217,
},
["Dark Iron Lode"] = {
1272218,
},
["Thorium Lode"] = {
1272219,
},
["Rich Thorium Lode"] = {
1272220,
},
["Heavy Thorium Lode"] = {
1272221,
},
["Enormous Herb"] = {
1272222,
},
["Collecting Herb"] = {
1272223,
},
["Peacebloom"] = {
1272224,
},
["Silverleaf"] = {
1272274,
},
["Earthroot"] = {
1272275,
},
["Mageroyal"] = {
1272340,
},
["Briarthorn"] = {
1272343,
},
["Stranglekelp"] = {
1272356,
},
["Everlasting Bond"] = {
1272366,
1272371,
1272446,
1272447,
},
["Bruiseweed"] = {
1272367,
},
["Wild Steelbloom"] = {
1272368,
},
["Grave Moss"] = {
1272369,
},
["Kingsblood"] = {
1272370,
},
["Liferoot"] = {
1272417,
},
["Fadeleaf"] = {
1272418,
},
["Goldthorn"] = {
1272419,
},
["Khadgar's Whisker"] = {
1272420,
},
["Wintersbite"] = {
1272436,
},
["Firebloom"] = {
1272490,
},
["Purple Lotus"] = {
1272492,
},
["Sungrass"] = {
1272494,
},
["Ghost Mushroom"] = {
1272495,
},
["Golden Sansam"] = {
1272496,
},
["Blindweed"] = {
1272529,
},
["Dreamfoil"] = {
1272530,
},
["Mountain Silversage"] = {
1272531,
},
["Gromsblood"] = {
1272532,
},
["Rain of Arrows"] = {
1272591,
1272594,
1272606,
1323240,
1323243,
},
["Clear Transmog Outfit"] = {
1272615,
1283375,
},
["Black Lotus"] = {
1272651,
},
["Plaguebloom"] = {
1272655,
},
["Arthas' Tears"] = {
1272660,
},
["Icecap"] = {
1272665,
},
["Marefoil"] = {
1272737,
},
["Demonsage"] = {
1272739,
},
["Ricochet"] = {
1272758,
1272767,
},
["Charged Shot"] = {
1272771,
},
["Ride Hippogryph"] = {
1272829,
1284191,
},
["Storm Leap"] = {
1272959,
},
["Hearty Stew"] = {
1273320,
},
["Generic Ping"] = {
1273316,
},
["Gathering"] = {
1273960,
},
["Teleport to Redridge"] = {
1275834,
},
["Teleport to Darkwhisper Gorge"] = {
1275867,
},
["Blood Puddle"] = {
1276042,
1276061,
},
["Deprave"] = {
1276379,
},
["Spear Fish"] = {
1276429,
},
["Resting"] = {
1276442,
1276443,
1286090,
1321861,
1331671,
},
["(DNT) Burned Cosmetic"] = {
1276963,
},
["Growing Herb"] = {
1277022,
1279441,
1279448,
1279449,
1279450,
1279451,
1279452,
1279453,
1279454,
1279461,
1279462,
1279529,
1279530,
1279532,
1279533,
1279534,
1279535,
1279536,
1282668,
1282670,
1282672,
1282674,
1282675,
1282680,
1282681,
1282682,
1282683,
1282684,
1282685,
1282686,
1282687,
1282688,
1282689,
1282690,
1282691,
1282692,
1282695,
1282697,
1282698,
1282699,
1282700,
1282701,
1282702,
1282703,
1282704,
1282706,
1282707,
1282708,
1282709,
1282711,
1282713,
1282715,
1282717,
1282718,
},
["Creature - No Health Regeneration"] = {
1277093,
},
["Defeated"] = {
1277095,
},
["(DNT) Spawn Visuals"] = {
1277222,
1289279,
},
["Fishing Lure"] = {
1277246,
},
["Call of Water"] = {
1277346,
1277347,
},
["Divine Grace"] = {
1277387,
},
["[DNT] Ping Scouts"] = {
1277397,
},
["Profane Bulwark"] = {
1277405,
1277406,
},
["Confounding Flash"] = {
1277662,
},
["Contingency Plan"] = {
1277663,
},
["Coral Visual Test"] = {
1277636,
},
["Burying"] = {
1287813,
},
["Gardening"] = {
1278062,
},
["Bait and Tackle"] = {
1278067,
},
["Tanning"] = {
1278068,
},
["Sing"] = {
1278201,
1281639,
1281640,
},
["Skyborne Portal to Dalaran"] = {
1278902,
1278903,
},
["Always Injured"] = {
1278910,
},
["1.60.0 ALPHA RIDING TEMP (DO NOT TRANSLATE)"] = {
1278991,
},
["Color Test"] = {
1279522,
},
["Concoction Cleanse"] = {
1279600,
},
["[DNT] Concoction Enrage"] = {
1279601,
},
["Carry Tool"] = {
1280322,
},
["Uncommon Fishing"] = {
1280341,
},
["Rare Fishing"] = {
1280342,
},
["Ping Crowd"] = {
1280532,
},
["Trevan's Weapon Notes"] = {
1280553,
},
["Take Tool from Fox"] = {
1280586,
},
["Boar's Delight"] = {
1280662,
},
["For Bolder'ok!"] = {
1280856,
},
["Champion of the Bloodmaster's Ring"] = {
1280857,
},
["Dispel Shadow"] = {
1281378,
},
["Dream Visual (DNT)"] = {
1281431,
},
["Nightmare Visual (DNT)"] = {
1281434,
1281437,
1281438,
1281439,
1281440,
},
["[TEST] Mount Rental - Alliance"] = {
1281530,
},
["Give loot"] = {
1281645,
},
["Natural Guidance"] = {
1281744,
},
["Recently Entangled"] = {
1281887,
},
["Renalard's Tuft"] = {
1282189,
},
["Set Health to 50%"] = {
1282422,
},
["Kala'th's Velvet"] = {
1282429,
},
["Shalla'kal's Whisker"] = {
1282430,
},
["Sky"] = {
1282448,
},
["Unnatural Resilience"] = {
1282495,
},
["Ping Farholde Trainee"] = {
1282510,
},
["Swim"] = {
1282571,
},
["Legacy System - Create Trait Config"] = {
1282612,
},
["Hybridize Seeds"] = {
1282617,
1282618,
1282619,
1282620,
1282621,
1282628,
1282634,
1282635,
1282636,
1282638,
},
["[DNT] Recruit Ogre Miner"] = {
1282666,
},
["MRN Test Spell 01"] = {
1282694,
},
["Offensive State (DND)"] = {
1282735,
},
["Retrieve Heirloom"] = {
1282793,
},
["Placing"] = {
1282951,
},
["Meat Tracking"] = {
1283098,
},
["Scolded"] = {
1283101,
},
["Campfire Nearby"] = {
1283391,
},
["DEBUG - Projected Texture"] = {
1283620,
},
["Boosted Disenchanting"] = {
1283701,
},
["Dark Binding"] = {
1283792,
},
["Fel Smoke"] = {
1283793,
},
["Chef's Hat"] = {
1283822,
1283825,
},
["[DNT] Cooldown Always Secret Test Spell"] = {
1283884,
},
["[DNT] Cooldown Never Secret Test Spell"] = {
1283885,
},
["[DNT] Aura Never Secret Test Spell"] = {
1283888,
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
["Totally A Warlock"] = {
1283919,
},
["Portal to Stormwind"] = {
1284040,
1284041,
1330425,
},
["Summon Hippogryph"] = {
1284169,
1284194,
1284195,
},
["Force Summoner to Ride Vehicle"] = {
1284192,
},
["Eject All Passengers"] = {
1284193,
},
["Heavy Stomp"] = {
1284381,
},
["[DNT] Death of Jereman"] = {
1284385,
},
["Stasis"] = {
1284450,
},
["Darkspear Islands Flag"] = {
1284560,
},
["Collect Grovewalker Sap"] = {
1284659,
},
["Elbow Grease Applied"] = {
1285704,
1299525,
},
["Pushing the Button"] = {
1285824,
},
["Galestrider Riding"] = {
1285849,
1285853,
},
["Being Hunted..."] = {
1285903,
},
["Load Glaive"] = {
1285919,
1285922,
},
["Howling Wind"] = {
1285990,
1286338,
},
["Incendiary Shot"] = {
1285992,
},
["Revitalization"] = {
1286044,
1290042,
},
["Empowered Roar"] = {
1286052,
},
["Blue Light"] = {
1286121,
},
["Portal Effect: Emerald Dream"] = {
1286242,
},
["PvP Rune Berserking Visual"] = {
1286303,
},
["PvP Rune Speed Visual"] = {
1286342,
},
["PvP Rune Restoration Visual"] = {
1286343,
},
["Lots of Love"] = {
1286580,
},
["Emote State - Dance"] = {
1286582,
},
["Greeting Bark"] = {
1286599,
},
["Shark Attack"] = {
1286850,
1323184,
},
["[DNT] Enraged Hyjal Owl"] = {
1287051,
},
["Webbed!"] = {
1287080,
},
["Toss Enchanted Seeds"] = {
1298325,
},
["Reset Talents"] = {
1287171,
},
["Stomping"] = {
1287234,
},
["[DNT] Spirit of the Stag"] = {
1287329,
},
["Brimstone Flare"] = {
1287455,
},
["[DNT] Give loot"] = {
1287541,
},
["Tapped"] = {
1287573,
1323390,
},
["Unstable Possession"] = {
1287664,
},
["On Break"] = {
1287672,
},
["Piercing Wail"] = {
1287735,
},
["(DNT) Moonbeam Cosmetic"] = {
1287760,
},
["Blessed Water"] = {
1287773,
},
["Preternatural Evasion"] = {
1287801,
},
["Blood of the Broodmother"] = {
1287808,
},
["Fury of Blackhand"] = {
1287839,
1301922,
},
["Eye of the Beast"] = {
1318846,
},
["[DNT] Summon Forlorn Ghost"] = {
1287973,
},
["Phase Transition Primer"] = {
1288007,
1288008,
},
["[DNT] Summon Enraged Ghost"] = {
1288047,
},
["Dreambound"] = {
1288099,
},
["Test Sign"] = {
1288105,
},
["[DNT] Quercus Nearby Aura"] = {
1288136,
},
["[DNT] Quercus Nearby Focus"] = {
1288142,
},
["Orcish Tradeskill Signpost"] = {
1288242,
1288243,
1288244,
1288245,
1288246,
1288247,
1288248,
},
["Dwarven Tradeskill Signpost"] = {
1288249,
1288250,
1288251,
1288252,
1288253,
1288254,
1288255,
},
["Glaive"] = {
1288471,
1289449,
},
["Strength of the Moon"] = {
1288479,
},
["Spinning Glaive"] = {
1288524,
},
["Chakram"] = {
1288525,
},
["Orbiting Chakram"] = {
1288536,
},
["Bloom"] = {
1328621,
},
["[DNT] Anim Replacement Template"] = {
1288700,
},
["[DNT] Anim Replacement Despawn -> Stand"] = {
1288702,
},
["RAF No AI Re-evaluate"] = {
1288899,
1289999,
},
["Emerald Communion"] = {
1289121,
1289122,
1289123,
1289124,
},
["Dire Cat Form"] = {
1289136,
},
["Empowering Roar"] = {
1289145,
},
["Rooted"] = {
1289249,
},
["Impaled"] = {
1289250,
},
["Rock Throw"] = {
1289255,
1289256,
1289292,
},
["Transmute: Red Power Crystal to Blue Power Crystal"] = {
1289305,
},
["Interesting Landmark"] = {
1289425,
},
["The Drunken Dwarf"] = {
1289428,
},
["Set Health"] = {
1289429,
},
["Set 1% HP"] = {
1289484,
},
["[DNT] Lion Summon Trigger"] = {
1289489,
},
["Stormcrow"] = {
1289537,
1294212,
},
["Roar"] = {
1289610,
1310251,
},
["Hold Dynamite"] = {
1289655,
},
["Bloodthrill"] = {
1289681,
1289682,
},
["Ghostly Beast"] = {
1289894,
},
["Recuperating"] = {
1290013,
},
["Loa Ghost Visual"] = {
1290105,
},
["By'zaali's Favor"] = {
1290120,
},
["[DNT] Can Have By'zaali's Favor"] = {
1290186,
},
["[DNT] Emote State - Dance"] = {
1290188,
1297594,
},
["Camping"] = {
1290211,
1328862,
1304323,
1308027,
1308302,
1310090,
1327906,
},
["Illness"] = {
1290235,
},
["Bleeding"] = {
1290240,
},
["[DNT] Wounded Soldier Quest Dummy"] = {
1290241,
},
["[DNT] Diseased Visual State"] = {
1290355,
},
["[DNT] Ombassa Trigger"] = {
1290364,
},
["Call Guards"] = {
1290481,
},
["Translocation"] = {
1290782,
},
["Deft Digits"] = {
1290800,
},
["Hippogryph"] = {
1290955,
1290959,
},
["Spawn Cosmetics"] = {
1291225,
},
["Scrap Item"] = {
1291345,
},
["Seaforium Blasting Powder"] = {
1297356,
},
["Beast Slaying 06"] = {
1291542,
},
["Reanimated!"] = {
1291545,
},
["Create Toxin"] = {
1291562,
},
["Unstable Mana Rift"] = {
1291644,
1291646,
1291647,
},
["Herbalism 02"] = {
1291715,
},
["Embrace of the Viper"] = {
1291796,
1291797,
},
["Dream Venom"] = {
1291807,
},
["Recently Embraced"] = {
1291816,
},
["Roiling Wind"] = {
1291834,
},
["Mining 02"] = {
1291901,
},
["Elemental Slaying 09"] = {
1291904,
},
["Gold-plated"] = {
1291908,
},
["Partially Digested"] = {
1291928,
},
["Humanoid Slaying 15"] = {
1292025,
},
["Devious Strike"] = {
1292028,
1292029,
},
["Increase Spell Dam Elemental 09"] = {
1292069,
},
["Humanoid Slaying 12"] = {
1292213,
},
["Shapeshift"] = {
1292419,
},
["Undead Slayer 24"] = {
1292556,
},
["Debt Collection"] = {
1292598,
},
["Pierce Heart"] = {
1292648,
},
["Increase Threat All 03"] = {
1292685,
},
["Increase Threat All 04"] = {
1292686,
},
["Increase Arcane and Shadow Dam 9"] = {
1292705,
},
["Short Out"] = {
1292781,
},
["Memory of the Mist"] = {
1293689,
},
["Hydra Shot"] = {
1293020,
},
["Stealth 15"] = {
1293070,
},
["Leggings"] = {
1293168,
},
["Gloves, Shoulders, or Boots"] = {
1293184,
},
["Increase Shadow Dam 28"] = {
1293185,
},
["[DNT] Ping Quest Credit"] = {
1293189,
},
["Increase Spell Dam Undead 16"] = {
1293190,
},
["Summon Hawk"] = {
1293241,
1293248,
1293525,
1293526,
1293527,
1312637,
1312639,
},
["Guardian's Durability"] = {
1293345,
},
["Tailoring Skill +8"] = {
1293354,
},
["Runecloth Soak"] = {
1293358,
},
["Cleanse Heart"] = {
1293515,
},
["Set Sentinel"] = {
1293361,
},
["Specialize in Bracers"] = {
1293393,
},
["Specialize in Gloves"] = {
1293394,
},
["Specialize in Belts"] = {
1293395,
},
["Specialize in Boots"] = {
1293396,
},
["Humanoid Slaying 24"] = {
1293424,
},
["Undead Slayer 27"] = {
1293455,
},
["Tough Love"] = {
1293483,
},
["Hunter Guardian Hawk Pet Scaling 01"] = {
1293586,
},
["Improved Redemption"] = {
1293630,
},
["Improved Resurrection"] = {
1293631,
},
["Improved Ancestral Spirit"] = {
1293635,
},
["Improved Soulstone"] = {
1293641,
},
["Improved Rebirth"] = {
1293644,
},
["Languages"] = {
1293657,
},
["Scarlet Guardian"] = {
1293671,
1293672,
},
["Enraging Light"] = {
1293673,
1293674,
},
["Shark Attack!"] = {
1293682,
},
["Demonic Brand"] = {
1293695,
1293699,
},
["Beast Slaying 09"] = {
1293711,
},
["Armor Proficiency"] = {
1293712,
},
["(DNT) Mist Cosmetic Visual Aura"] = {
1293719,
1293727,
1293735,
},
["Recently Guarded"] = {
1293734,
},
["Shader"] = {
1307399,
1311891,
},
["Emanating Mist"] = {
1293801,
},
["Humanoid Slaying 27"] = {
1293802,
},
["(DNT) Mist Stealth"] = {
1293804,
},
["Echoes of the Enraged"] = {
1293814,
1293815,
},
["(DNT) Hide Mist"] = {
1293866,
1293870,
1293871,
1306437,
1328664,
1328666,
1328668,
1328669,
1328670,
1328671,
},
["Pendulum of Doom"] = {
1293885,
1293886,
},
["Ferocious Rush"] = {
1293940,
},
["(DNT) Water Ripples"] = {
1293978,
},
["Consuming Fel Energies"] = {
1302937,
},
["Eternal Night"] = {
1293987,
1323994,
1331002,
},
["Elemental Slaying 15"] = {
1294021,
},
["Mining 04"] = {
1294032,
},
["Mining 03"] = {
1294034,
},
["Lotus Claw"] = {
1294053,
},
["White Obsidian"] = {
1294058,
},
["Rock Sentinel"] = {
1294065,
},
["Ferocity of the Barkskin"] = {
1294071,
},
["Increase Nature Dam 64"] = {
1294072,
},
["Increased 1H Axe 01"] = {
1294077,
},
["Increased 1H Axe 02"] = {
1294078,
},
["Increased 1H Axe 03"] = {
1294080,
},
["Increased 1H Axe 04"] = {
1294081,
},
["Teachings of the Furbolgs"] = {
1294086,
1294087,
},
["[DNT] Set Data"] = {
1294088,
1294094,
1294095,
1294200,
1294210,
1294531,
1294533,
},
["Time-Lost Arrow"] = {
1294121,
1294122,
},
["Increased Dagger 01"] = {
1294135,
},
["Increased Dagger 02"] = {
1294136,
},
["Increased Dagger 03"] = {
1294146,
},
["Increased Dagger 04"] = {
1294147,
},
["Increased 1H Sword 01"] = {
1294148,
},
["Increased 1H Sword 02"] = {
1294149,
},
["Increased 1H Sword 03"] = {
1294150,
},
["Increased 1H Sword 04"] = {
1294157,
},
["Dire Bear Mastery"] = {
1294199,
},
["Cat Mastery"] = {
1294204,
},
["Tim's Test Dummy Aura"] = {
1294206,
},
["Moon Glaive"] = {
1294213,
},
["Farraki Enforcement"] = {
1294340,
1294343,
},
["Increase Nature Dam 66"] = {
1294427,
},
["Kingly Conviction"] = {
1294510,
},
["Spotter"] = {
1294613,
},
["Spawn"] = {
1294660,
},
["Repressurization"] = {
1294740,
},
["QA Tabard of Weighted Dice"] = {
1294788,
},
["Critter-A-Way"] = {
1294946,
},
["Tyler Test Imbue"] = {
1295197,
},
["Parachute-Priest Pager"] = {
1295661,
},
["Feathered Fury"] = {
1295279,
},
["Test Spell"] = {
1297909,
},
["Summon Feast"] = {
1295308,
},
["Booty Bay Bruiser Buckshot"] = {
1295313,
},
["Reset Check"] = {
1295318,
},
["Learn All Taxi Nodes"] = {
1295570,
1295571,
},
["Learn Taxi Nodes"] = {
1295572,
1295577,
1295580,
1295581,
1295609,
1295611,
1295612,
1295613,
},
["BG Honor Gain Increase"] = {
1295622,
},
["Anchor Here"] = {
1295626,
},
["Darkspear Islands Reputation - Darkspear Raiders"] = {
1295629,
},
["Darkspear Islands Reputation - Theramore Expeditionary Force"] = {
1295630,
},
["Summon Wild Chicken Egg"] = {
1295739,
},
["Comprehend Scroll"] = {
1296017,
1309965,
1309973,
1310029,
1310030,
},
["Rope"] = {
1296059,
},
["Caught Sheep"] = {
1296072,
1296076,
1328261,
},
["Sheep Caught!"] = {
1296140,
},
["Kill Credit (DNT)_Bunny"] = {
1296175,
},
["Test Dissolve Teleport"] = {
1296340,
},
["[DNT] Shen'dorei Windwell"] = {
1296451,
},
["Summon Forsaken Charger"] = {
1296537,
},
["Lava Eruption"] = {
1296959,
1297001,
},
["Skyship Arrival"] = {
1297028,
},
["Comprehension Failure"] = {
1297068,
},
["Fade to Black"] = {
1297328,
},
["Decharge Other"] = {
1297626,
},
["Teleport: Dalaran"] = {
1297660,
},
["Test"] = {
1297670,
},
["Propellerstorm"] = {
1297967,
},
["Stolen Scroll"] = {
1297803,
},
["Cooldown"] = {
1297872,
},
["Transform: Dock Worker w/ Bag"] = {
1297958,
},
["Undead Slayer 18"] = {
1298225,
},
["Stoneform Shoulders"] = {
1298231,
},
["Summon Lair Guard"] = {
1298427,
},
["Humanoid Slaying 30"] = {
1298478,
},
["Decrease Threat All 03"] = {
1298504,
},
["Undead Slayer 09"] = {
1298519,
},
["Increase Shadow Dam 88"] = {
1298520,
},
["Delirious Whispers"] = {
1298593,
},
["Reeking Miasma"] = {
1298671,
1298672,
},
["Increase Spell Dam Undead 11"] = {
1298722,
},
["(DNT) Inactive Cosmetic Aura"] = {
1298757,
},
["Begin Ritual"] = {
1298774,
1298802,
},
["Craft From Bank"] = {
1298776,
},
["Decaying Spirit"] = {
1298841,
1298845,
1298847,
},
["Royal Defiance"] = {
1298874,
},
["Energizing Winds"] = {
1299003,
},
["Rustling Winds"] = {
1299005,
},
["Shatter Curse"] = {
1299026,
},
["BB Shot"] = {
1299094,
},
["Air Rifle Score"] = {
1299098,
},
["Quitter"] = {
1299099,
},
["Heavenly Collapse"] = {
1299171,
},
["Test Mod Bonus Armor by Defense"] = {
1299202,
},
["(DNT) Legendary Ritual Success"] = {
1299243,
},
["(DNT) Summon Ghost"] = {
1299246,
},
["Snacking on Tastyfish"] = {
1299291,
},
["(DNT) Spirit Shrink Cosmetic"] = {
1299292,
1299293,
},
["Stormcharged"] = {
1299303,
1299306,
},
["Master Angler!"] = {
1299323,
},
["(DNT) Fog Gate Hidden Aura"] = {
1299329,
},
["(DNT) Naga Pearl Hidden Aura"] = {
1299378,
},
["(DNT) Pirate Pearl Hidden Aura"] = {
1299381,
},
["Rank Points"] = {
1299382,
1299383,
1300620,
1300621,
},
["Improved Aimed Shot"] = {
1299437,
},
["Find it!"] = {
1299449,
},
["Herbalism 04"] = {
1299552,
},
["Undead Slayer 21"] = {
1299586,
},
["Undead Slayer 42"] = {
1299625,
},
["Increased Hit Chance 00.5"] = {
1299734,
},
["Necropile Drain"] = {
1299737,
},
["Increased Critical 1.5 - All"] = {
1299738,
},
["Bloodmail"] = {
1299739,
1299740,
},
["Deathbone Surge"] = {
1299743,
},
["Increase Spell Dam Dragonkin 11"] = {
1299754,
},
["[DNT] Node Check"] = {
1300108,
1300151,
},
["Bludgeon"] = {
1300211,
},
["DNT Grow Pine Tree Visual"] = {
1300441,
},
["First Ward"] = {
1300692,
},
["Skinned to the Bone"] = {
1300764,
},
["1.60.0 - Item - Tier 1 - Druid - Feral 2P Bonus - Haste"] = {
1300934,
},
["1.60.0 - Item - Tier 1 - Druid - Balance 2P Bonus - Hit"] = {
1300940,
},
["1.60.0 - Item - Tier 1 - Druid - Guardian 2P Bonus - Defense"] = {
1300942,
},
["1.60.0 - Item - Tier 1 - Druid - Restoration 2P Bonus - Spirit"] = {
1300943,
},
["1.60.0 - Item - Tier 1 - Hunter 2P Bonus - Haste"] = {
1300945,
},
["1.60.0 - Item - Tier 1 - Mage 2P Bonus - Hit"] = {
1300947,
},
["1.60.0 - Item - Tier 1 - Paladin - Holy 2P Bonus - Spirit"] = {
1300948,
},
["1.60.0 - Item - Tier 1 - Paladin - Protection 2P Bonus - Defense"] = {
1300949,
},
["1.60.0 - Item - Tier 1 - Paladin - Retribution 2P Bonus - Haste"] = {
1300951,
},
["1.60.0 - Item - Tier 1 - Priest - Discipline/Holy 2P Bonus - Spirit"] = {
1300954,
},
["1.60.0 - Item - Tier 1 - Priest - Shadow 2P Bonus - Hit"] = {
1300955,
},
["1.60.0 - Item - Tier 1 - Rogue 2P Bonus - Hit"] = {
1300956,
},
["1.60.0 - Item - Tier 1 - Shaman - Enhancement 2P Bonus - Haste"] = {
1300957,
},
["1.60.0 - Item - Tier 1 - Shaman - Elemental 2P Bonus - Hit"] = {
1300959,
},
["1.60.0 - Item - Tier 1 - Shaman - Restoration 2P Bonus - Spirit"] = {
1300960,
},
["1.60.0 - Item - Tier 1 - Warlock 2P Bonus - Hit"] = {
1300966,
},
["1.60.0 - Item - Tier 1 - Warrior - Arms/Fury 2P Bonus - Haste"] = {
1300968,
},
["1.60.0 - Item - Tier 1 - Warrior - Protection 2P Bonus - Defense"] = {
1300970,
},
["1.60.0 - Item - Tier 1 - Druid - Balance 3P Bonus - Nature's Grasp"] = {
1300975,
},
["First Ward Successful"] = {
1300988,
},
["1.60.0 - Item - Tier 1 - Druid - Feral 3P Bonus - Hibernate"] = {
1300999,
},
["1.60.0 - Item - Tier 1 - Druid - Guardian 3P Bonus - Rebirth"] = {
1301005,
},
["1.60.0 - Item - Tier 1 - Druid - Restoration 3P Bonus - Barkskin"] = {
1301006,
},
["1.60.0 - Item - Tier 1 - Hunter 3P Bonus - Frost and Freezing Trap"] = {
1301012,
},
["1.60.0 - Item - Tier 1 - Mage 3P Bonus - Counterspell"] = {
1301013,
},
["1.60.0 - Item - Tier 1 - Paladin - Holy 3P Bonus - Blessing of Protection"] = {
1301014,
},
["1.60.0 - Item - Tier 1 - Paladin - Protection 3P Bonus - Turn Undead"] = {
1301015,
},
["1.60.0 - Item - Tier 1 - Paladin - Retribution 3P Bonus - Hammer of Justice"] = {
1301036,
},
["1.60.0 - Item - Tier 1 - Priest - Discipline/Holy 3P Bonus - Fear Ward"] = {
1301041,
},
["1.60.0 - Item - Tier 1 - Priest - Shadow 3P Bonus - Shackle Undead"] = {
1301045,
},
["1.60.0 - Item - Tier 1 - Rogue 3P Bonus - Kidney Shot"] = {
1301047,
},
["1.60.0 - Item - Tier 1 - Shaman - Enhancement 3P Bonus - Earth and Wind Totems"] = {
1301051,
},
["1.60.0 - Item - Tier 1 - Shaman - Elemental 3P Bonus - Earthbind Totem"] = {
1301053,
},
["1.60.0 - Item - Tier 1 - Shaman - Restoration 3P Bonus - Fire and Water Totems"] = {
1301059,
},
["1.60.0 - Item - Tier 1 - Warlock 3P Bonus - Banish"] = {
1301068,
},
["1.60.0 - Item - Tier 1 - Warrior - Arms/Fury 3P Bonus - Intimidating Shout"] = {
1301069,
},
["1.60.0 - Item - Tier 1 - Warrior - Protection 3P Bonus - Intervene"] = {
1301071,
},
["1.60.0 - Item - Tier 1 - Druid - Balance 4P Bonus - SP vs. Demons"] = {
1301073,
},
["1.60.0 - Item - Tier 1 - Druid - Feral 4P Bonus - AP vs. Demons"] = {
1301075,
},
["1.60.0 - Item - Tier 1 - Druid - Guardian 4P Bonus - Expertise"] = {
1301076,
},
["1.60.0 - Item - Tier 1 - Druid - Restoration 4P Bonus - Healing/Damage"] = {
1301077,
},
["1.60.0 - Item - Tier 1 - Hunter 4P Bonus - AP vs. Beasts"] = {
1301078,
},
["1.60.0 - Item - Tier 1 - Mage 4P Bonus - SP vs. Elementals"] = {
1301079,
},
["1.60.0 - Item - Tier 1 - Paladin - Holy 4P Bonus - Healing/Damage"] = {
1301080,
},
["1.60.0 - Item - Tier 1 - Paladin - Protection 4P Bonus - Expertise"] = {
1301083,
},
["1.60.0 - Item - Tier 1 - Paladin - Retribution 4P Bonus - AP vs. Undead"] = {
1301084,
},
["1.60.0 - Item - Tier 1 - Priest - Discipline/Holy 4P Bonus - Healing/Damage"] = {
1301085,
},
["1.60.0 - Item - Tier 1 - Priest - Shadow 4P Bonus - SP vs. Undead"] = {
1301087,
},
["1.60.0 - Item - Tier 1 - Rogue 4P Bonus - AP vs. Humanoids"] = {
1301088,
},
["1.60.0 - Item - Tier 1 - Shaman - Enhancement 4P Bonus - AP vs. Elementals"] = {
1301090,
},
["1.60.0 - Item - Tier 1 - Shaman - Elemental 4P Bonus - SP vs. Elementals"] = {
1301092,
},
["1.60.0 - Item - Tier 1 - Shaman - Restoration 4P Bonus - Healing/Damage"] = {
1301093,
},
["1.60.0 - Item - Tier 1 - Warlock 4P Bonus - SP vs. Demons"] = {
1301094,
},
["1.60.0 - Item - Tier 1 - Warrior - Arms/Fury 4P Bonus - AP vs. Humanoids"] = {
1301095,
},
["1.60.0 - Item - Tier 1 - Warrior - Protection 4P Bonus - Expertise"] = {
1301096,
},
["Splatter"] = {
1301106,
},
["Reduce Mechanic Duration - Snare/Root 20"] = {
1301121,
},
["Roar of the Crowd"] = {
1301123,
1301124,
},
["Increased Hit Chance - Ranged - 02"] = {
1301125,
},
["Transformative Cocoon"] = {
1301168,
1316048,
},
["Corrupted Cat Figurine"] = {
1301234,
},
["1.60.0 - Item - Tier 1 - Druid - Balance 5P Bonus - Insect Swarm"] = {
1301242,
},
["1.60.0 - Item - Tier 1 - Druid - Feral 5P Bonus - Shifting Power"] = {
1301247,
},
["1.60.0 - Item - Tier 1 - Druid - Guardian 5P Bonus - Berserk"] = {
1301249,
},
["1.60.0 - Item - Tier 1 - Druid - Restoration 5P Bonus - Swiftmend"] = {
1301250,
},
["1.60.0 - Item - Tier 1 - Hunter 5P Bonus - Aimed and Multi-Shot"] = {
1301252,
},
["1.60.0 - Item - Tier 1 - Mage 5P Bonus - Frostfire Bolt"] = {
1301488,
},
["[DNT] Play Sound - Open Trapdoor"] = {
1301544,
},
["1.60.0 - Item - Tier 1 - Paladin - Holy 5P Bonus - Holy Shock"] = {
1301694,
},
["1.60.0 - Item - Tier 1 - Paladin - Protection 5P Bonus - Forbearance"] = {
1301697,
},
["1.60.0 - Item - Tier 1 - Paladin - Retribution 5P Bonus - Judgement"] = {
1301702,
},
["1.60.0 - Item - Tier 1 - Priest - Discipline/Holy 5P Bonus - Penance and Prayer of Mending"] = {
1301703,
},
["1.60.0 - Item - Tier 1 - Priest - Shadow 5P Bonus - Devouring Plague"] = {
1301706,
},
["1.60.0 - Item - Tier 1 - Rogue 5P Bonus - Eviscerate and Death Mark"] = {
1301708,
},
["1.60.0 - Item - Tier 1 - Shaman - Enhancement 5P Bonus - Stormstrike"] = {
1301709,
},
["1.60.0 - Item - Tier 1 - Shaman - Elemental 5P Bonus - Lava Burst"] = {
1301711,
},
["1.60.0 - Item - Tier 1 - Shaman - Restoration 5P Bonus - Riptide"] = {
1301713,
},
["1.60.0 - Item - Tier 1 - Warlock 5P Bonus - Life Tap"] = {
1301715,
},
["1.60.0 - Item - Tier 1 - Warrior - Arms/Fury 5P Bonus - Recklessness"] = {
1301721,
},
["1.60.0 - Item - Tier 1 - Warrior - Protection 5P Bonus - Shield Wall"] = {
1301722,
},
["Crafting Rings"] = {
1301805,
},
["Enchanting Rings"] = {
1301806,
},
["Call the North Wind"] = {
1301824,
},
["Gather Power"] = {
1301833,
1319439,
},
["Mischievous Zephyr"] = {
1301947,
},
["Punt!"] = {
1301967,
},
["Bearing the Flame"] = {
1302353,
},
["Charged Winds"] = {
1302127,
},
["Vigilant"] = {
1310595,
1326064,
},
["Mana Channeling"] = {
1302350,
},
["Imperial March"] = {
1302372,
},
["Ironweave Protection"] = {
1302374,
},
["Run Speed +08%"] = {
1302376,
},
["Return to Sender"] = {
1302378,
1302380,
},
["Recently Returned"] = {
1302379,
},
["hh10"] = {
1302490,
},
["Library Shelf"] = {
1302502,
},
["Study"] = {
1302508,
1302696,
},
["Water Geyser"] = {
1302569,
1302578,
1302597,
},
["Mend"] = {
1302605,
1302606,
},
["Crafted Shadows"] = {
1302698,
1302700,
},
["Wild Heart"] = {
1302707,
1302708,
},
["Beast Unleashed"] = {
1302711,
1302712,
},
["Moment of Valor"] = {
1302720,
1302721,
},
["Conjure Swarm"] = {
1302759,
1302764,
},
["(DNT) Cosmetic Spawn Spell"] = {
1302762,
},
["Writhing Mass"] = {
1302780,
1302783,
1302785,
},
["Dying Throes"] = {
1302787,
},
["Mirror's Mirage"] = {
1302834,
},
["Print Threat Per Target Periodic"] = {
1303140,
},
["(DNT) Sabella Cosmetic Equipment"] = {
1303278,
},
["Ritual Circle"] = {
1303315,
1322296,
},
["[DNT] Dark Purple Berry"] = {
1303351,
},
["Throw Incense"] = {
1303495,
},
["Mana Leak"] = {
1303503,
},
["Mass Polymorph"] = {
1303598,
},
["Barkskin Blessing"] = {
1303634,
},
["Toss Hearthstone"] = {
1303755,
},
["Gadgetzan"] = {
1303872,
},
["Tracking"] = {
1304281,
},
["Visitor"] = {
1304310,
},
["Excavation Tools stowed"] = {
1304806,
},
["Jorell's Lab"] = {
1304941,
},
["Allistarj's Resolve"] = {
1304982,
},
["Grol's Rage"] = {
1304986,
},
["Defiled Soul"] = {
1304989,
},
["Sevine's Tether"] = {
1304998,
},
["Area"] = {
1305136,
},
["Deceit"] = {
1305418,
1305420,
},
["Deceit Passive"] = {
1305419,
},
["Deceived"] = {
1305422,
},
["Shard of the Scale"] = {
1305426,
},
["Matron's Call"] = {
1305718,
},
["Carrying Unstable Potion"] = {
1305943,
1310155,
1320496,
},
["Give Potion"] = {
1305964,
},
["[DNT] Initialize Currency - Class Talent Reset Charges"] = {
1305967,
},
["[DNT] Initialize Currency - Legacy Talent Reset Charges"] = {
1305992,
},
["Smelt Heavy Thorium"] = {
1306126,
},
["Moonweave"] = {
1306160,
},
["Restore Mathystral Amulet"] = {
1306384,
},
["Mathystral Amulet"] = {
1306396,
},
["Start Quest"] = {
1306420,
},
["Mournful Blow"] = {
1306438,
},
["Reduce Block, Dodge, and Parry Chance by 100%"] = {
1306455,
},
["Reduce Block and Parry Chance by 100%"] = {
1306456,
},
["(DNT) Teleport Corpse"] = {
1306478,
},
["Lesser Flame"] = {
1306515,
},
["Baleflame"] = {
1306572,
},
["Accuracy"] = {
1306578,
},
["Balefrost"] = {
1306580,
},
["Greater Flame"] = {
1306581,
},
["Greater Frost"] = {
1306582,
},
["Call Sentinel"] = {
1306665,
},
["Manablade"] = {
1306613,
1308913,
},
["Efficiency - Mana 02"] = {
1306660,
},
["Efficiency - Mana 03"] = {
1306662,
},
["Rumination"] = {
1306683,
1306684,
},
["Astraea's Promise UNUSED"] = {
1306689,
1306690,
},
["Dun Garok"] = {
1306696,
},
["Feral Combat"] = {
1306742,
1306798,
},
["Steadfast"] = {
1306749,
},
["Zephras Isle"] = {
1306762,
},
["Dummy"] = {
1306781,
1313907,
1322901,
1322935,
1323433,
1326363,
1329183,
1330836,
1330842,
1314699,
1314761,
1314922,
1314930,
1314940,
1314960,
1315044,
1315045,
1315047,
1315234,
1315261,
1315309,
},
["Lunar Rage"] = {
1306891,
},
["Open Bottle"] = {
1306860,
},
["Summon Druid of the Talon"] = {
1306944,
1307076,
},
["Add Summons Druid of the Talon"] = {
1306955,
},
["Add Summons"] = {
1306956,
},
["Add Summons Sentinel"] = {
1306957,
},
["(DNT) Kathris Timer Dummy"] = {
1306961,
},
["Summon Sentinel"] = {
1306964,
1307103,
},
["Lightning Aura"] = {
1307007,
},
["Terenas' Wisdom"] = {
1307068,
},
["(DNT) Wild King Intro Theater"] = {
1307072,
1324222,
},
["Summon Druid of the Claw"] = {
1307075,
1307105,
1307107,
},
["Goaz Stone"] = {
1307426,
1307433,
1308526,
1308527,
},
["Reward"] = {
1307611,
},
["[DNT] Pain"] = {
1307694,
},
["Weight of Duty"] = {
1307762,
},
["Bark of the Scale"] = {
1307791,
},
["Improved Pick Pocket and Distract 04"] = {
1307944,
},
["Improved Pick Pocket and Distract 05"] = {
1307945,
},
["Nightsaber Leggings"] = {
1308021,
},
["Dawnbloom"] = {
1308024,
},
["Invisible Dagger"] = {
1308095,
},
["Weakened"] = {
1308177,
},
["Increase Spell Dam Dragonkin 53"] = {
1308237,
},
["Malignant Rotclaw Flesh"] = {
1308247,
},
["Create Arcane Censer"] = {
1308263,
},
["Dominate Will"] = {
1308318,
1310850,
},
["Push Loot"] = {
1308380,
},
["Poisoned Blades"] = {
1308473,
},
["Teleport Just a Lil' Bit"] = {
1308517,
},
["Crafting"] = {
1308772,
1318922,
},
["Stillwater Striders"] = {
1308817,
},
["Bloodsail Admiral Title"] = {
1308836,
},
["Traveler's Sign"] = {
1308884,
1308885,
1308886,
1308887,
1308888,
1308889,
1308890,
1308891,
1308892,
1308893,
1308894,
1308895,
1308896,
},
["Iceknife"] = {
1308914,
},
["Striking"] = {
1308935,
},
["Feline Blessing of the Silent Shadow"] = {
1309054,
1315527,
},
["Destroy Sunscale Feathers"] = {
1309120,
},
["[DNT] Can't Be Healed"] = {
1309170,
},
["(DNT) Death Warning"] = {
1309214,
1309245,
},
["Legwraps of Gathering Flame"] = {
1309243,
},
["Night Watchman's Torch"] = {
1321139,
},
["Summon Greater Tarantula"] = {
1309513,
},
["Sad-Sack Sandals"] = {
1309549,
},
["[DNT] Play Sound - Spawn Virulent Blood"] = {
1309588,
},
["Living Spirit"] = {
1309631,
},
["Spawn Forsaken Adventurer"] = {
1309702,
},
["Axe Pin"] = {
1309718,
1309719,
},
["Quickening"] = {
1309761,
1309765,
},
["Devouring Contagion"] = {
1309950,
},
["Power in Light"] = {
1309969,
},
["Research"] = {
1310041,
},
["Shadow Channel"] = {
1310046,
1326368,
1326522,
},
["Early Demise"] = {
1310076,
},
["Loose Clearcutter Blade"] = {
1310167,
},
["Tactical Mastery"] = {
1310185,
},
["Set Health % (Uses Override Points) (No Health Regen)"] = {
1310193,
},
["Spearing Strike"] = {
1310222,
},
["Curse of the Satyr"] = {
1310285,
},
["Ranged Crit Bonus +02"] = {
1310308,
},
["Vanguard"] = {
1310317,
},
["[DNT] Greenhouse"] = {
1310338,
1310377,
1310418,
1310429,
1310430,
},
["Smoking"] = {
1310387,
},
["(DNT) Flower Aura"] = {
1310424,
},
["Survivalist's Discipline"] = {
1310496,
},
["Expose Prey"] = {
1310532,
1310726,
},
["Lacerating Strikes"] = {
1310533,
1310536,
},
["Trickster's Dance"] = {
1310612,
1310617,
},
["Predator's Edge"] = {
1310627,
},
["Improved Stings"] = {
1310661,
},
["Venom"] = {
1310703,
1329328,
},
["Improved Backstab"] = {
1310710,
},
["Flawless Execution"] = {
1310711,
},
["Thousand Cuts"] = {
1310721,
1310723,
},
["Quick Getaway"] = {
1310728,
1329282,
},
["Unsealed Wrath"] = {
1310735,
},
["Combine Power"] = {
1310893,
},
["Reverence"] = {
1310899,
},
["Improved Holy Strike"] = {
1310902,
},
["Divine Precision"] = {
1310904,
},
["Consecrated Ground"] = {
1310905,
},
["Light's Vigil"] = {
1311601,
},
["[DNT] Test Offhand Hit"] = {
1311022,
},
["Iron Creed"] = {
1311033,
1311034,
},
["Sanctified Judgement"] = {
1311074,
},
["Crusade"] = {
1311083,
},
["Champion of the Light"] = {
1311084,
},
["Sacred Arbiter"] = {
1311087,
},
["Echo of Fury"] = {
1311701,
},
["Echo of Command"] = {
1311703,
},
["Echo of Righteousness"] = {
1311704,
},
["Echo of Justice"] = {
1311705,
},
["Summon Arcane Companion"] = {
1311947,
},
["Open Care Package"] = {
1312233,
},
["Send Event"] = {
1312416,
},
["Wake of Fire"] = {
1312934,
},
["Rule of Rage (DND)"] = {
1313291,
1322574,
},
["Improved Seal of Fury"] = {
1314103,
1314104,
},
["[DNT] Herb Event"] = {
1314174,
},
["[DNT] Spawn Herb"] = {
1314192,
1314197,
1314202,
1314205,
},
["[DNT] Tim's Test Visual 3"] = {
1314368,
},
["Fingerbreaker Stamp"] = {
1318084,
},
["Increased Critical 1 - All - Gladiator Set"] = {
1314795,
},
["Spirit of Eskhandar"] = {
1314828,
1314829,
},
["Blessed by the Great Cat Spirit"] = {
1314842,
},
["Update Interactions"] = {
1323764,
1331408,
},
["Create Elemental Attractor"] = {
1315283,
},
["Moon's Touch"] = {
1315330,
},
["Blessed by the Great Windborne Cat Spirit"] = {
1315408,
},
["[DNT] IsEffectivelyTank Aura - TEST"] = {
1315538,
},
["(DNT) Dismiss Pet"] = {
1315552,
},
["(DNT) Resummon Pet"] = {
1315553,
},
["Howler's Cry"] = {
1315767,
},
["Passive DoT"] = {
1315859,
},
["Slammed"] = {
1317450,
1317472,
},
["Cosmetic - Sleep Zzz"] = {
1316379,
},
["Muculent Rot"] = {
1316387,
1316388,
},
["Highland Venom"] = {
1316489,
},
["Hook Shove"] = {
1316612,
},
["Death Mark"] = {
1316709,
1325756,
1325757,
1325758,
},
["Unknown"] = {
1316872,
1317256,
},
["Litany of Light"] = {
1317006,
1317007,
},
["Increase Strength 22"] = {
1317038,
},
["Now you're making me angry"] = {
1317039,
},
["Angry"] = {
1317040,
},
["Strider Kick"] = {
1317257,
},
["Force Reaction"] = {
1317478,
},
["Light Lamp"] = {
1317591,
},
["Smotts' Compass"] = {
1317849,
},
["Reading"] = {
1317755,
},
["[DNT] Shadow Infusion"] = {
1317830,
},
["[DNT] Cage"] = {
1318022,
},
["Lydros' Inspection"] = {
1318110,
},
["Concussed"] = {
1318185,
},
["Kalimdor Speed"] = {
1318244,
},
["Teleport to Purple Parlor"] = {
1318270,
},
["Teleport to Violet Citadel"] = {
1318287,
},
["[DNT] Create Item"] = {
1318301,
1318304,
},
["Mana Gems"] = {
1318827,
},
["Mod Creature Hit Chance"] = {
1318987,
},
["Arrows"] = {
1319092,
},
["DNT Green Glow"] = {
1319114,
},
["Screen Shake"] = {
1319201,
},
["Mod Creature Spell Hit Chance"] = {
1319206,
},
["Druid Forms"] = {
1319289,
},
["Druidic Auras"] = {
1319309,
},
["Start Duel"] = {
1319355,
},
["Waning Moon"] = {
1319382,
},
["Mod Creature Haste"] = {
1319446,
},
["Festive Mystery Gift"] = {
1319456,
},
["Create Item"] = {
1319468,
1313504,
1319489,
1319508,
1313642,
1314266,
1314742,
1314986,
1321040,
1321097,
},
["Stances"] = {
1319507,
},
["Tomb Weed"] = {
1319539,
},
["Emerald Stasis"] = {
1319611,
1319623,
1328749,
},
["Curses"] = {
1319652,
1319669,
},
["[DNT] Cosmetic Nature Channel"] = {
1319666,
},
["Banes"] = {
1319759,
},
["They love me..."] = {
1320096,
},
["They love me not..."] = {
1320097,
},
["They Love Me!"] = {
1320105,
},
["They Love Me Not"] = {
1320107,
},
["[DNT] Wriggle Away!"] = {
1320162,
},
["[DNT] Tim's Test Visual 4"] = {
1320227,
},
["[DNT] Test Spell"] = {
1320446,
},
["Cosmetic Lightning"] = {
1320512,
1287127,
},
["Conjure Pylon Protector"] = {
1320904,
},
["Gather Data"] = {
1320971,
},
["Spirit Wolves"] = {
1321197,
},
["Shiny Silver Coin"] = {
1321323,
},
["Create Area Trigger"] = {
1321449,
},
["Siphon the Grave"] = {
1321558,
1321560,
},
["Evasive"] = {
1321572,
},
["Rotmending"] = {
1321587,
},
["[DNT]Avatar of Hakkar Player Checker"] = {
1322065,
},
["[DNT]Avatar of Hakkar Player Checker Ping"] = {
1322067,
},
["(DNT) Mod Armor No Mods"] = {
1322297,
},
["(DNT) Mod Resistance by Bonus Defense"] = {
1322299,
},
["Recently Siphoned the Grave"] = {
1322311,
},
["Shifting Power"] = {
1322605,
},
["Capturing"] = {
1322629,
},
["Improved Shifting Power"] = {
1322670,
},
["Seals"] = {
1323522,
},
["[DNT] Collapse"] = {
1323526,
},
["Kill Credit"] = {
1323548,
1323657,
},
["Earth Totems"] = {
1323772,
1323823,
},
["Air Totems"] = {
1323825,
},
["Fire Totems"] = {
1323844,
1323849,
},
["Water Totems"] = {
1323858,
1323859,
},
["[DNT] Generic Reset"] = {
1323958,
1323959,
},
["Furious Precision"] = {
1323963,
},
["Lingering Rage"] = {
1323964,
1323965,
1323966,
},
["Gore Drinker"] = {
1323967,
1323968,
1323969,
},
["Aspects"] = {
1324056,
},
["Krol'dok Resolve"] = {
1324296,
1324298,
},
["Ogre Dominance"] = {
1324308,
1324309,
1324682,
},
["Increased Arcane Resist 5"] = {
1324311,
},
["Violet Meditation"] = {
1324315,
1324318,
},
["Summon Arcane Elemental"] = {
1324322,
1324323,
1326099,
},
["Defias Juggernaut"] = {
1324683,
1324684,
},
["Assistance Module"] = {
1324688,
},
["Override Interact Radius"] = {
1324889,
1324891,
1324895,
1324903,
1324906,
},
["Orc Mask"] = {
1325081,
},
["[DNT] Boosted Rest"] = {
1325299,
},
["Perfected Form"] = {
1325508,
},
["Improving Form"] = {
1325509,
},
["Fungal Swarm"] = {
1325543,
},
["Cooldown Reduction"] = {
1325739,
},
["Call Guard"] = {
1325753,
1325754,
},
["Banished"] = {
1325755,
},
["Being Watched"] = {
1325762,
},
["L70 ETC Lightning Cloud"] = {
1325799,
},
["L70 ETC Rain of Fire"] = {
1325801,
},
["Tim's Test Stealth"] = {
1325828,
},
["Call Gnolls"] = {
1325893,
},
["Samuro Spawn"] = {
1325971,
},
["Ground Slam"] = {
1325984,
},
["[DNT] Teleport to Hall of Thanes"] = {
1325994,
},
["[DNT] Teleport to Ruins of Lordaeron"] = {
1325995,
},
["[DNT] Teleport to Excavation Site"] = {
1325996,
},
["[DNT] Teleport to City of Dalaran"] = {
1325997,
},
["Dark Inspiration"] = {
1326159,
},
["AI Cast"] = {
1326235,
},
["(DNT) Add Threat"] = {
1326850,
},
["Victory"] = {
1326896,
},
["(DNT) Immol'thar Encounter Record Aura"] = {
1327009,
},
["Hunger..."] = {
1327064,
},
["Cosmetic Aura"] = {
1327211,
},
["Ultra Hogger"] = {
1327926,
},
["Giga Hogger"] = {
1327961,
},
["Cosmic Hogger"] = {
1327963,
},
["Ding!"] = {
1328022,
},
["Echo of Light"] = {
1328198,
},
["Echo of Wisdom"] = {
1328206,
},
["Violet Flames"] = {
1328362,
1328364,
1328367,
1328371,
1328375,
1328376,
1328377,
},
["Turn Evil"] = {
1328370,
},
["[DNT] Quest Cleanup"] = {
1328389,
},
["Shieldsworn"] = {
1328544,
1328551,
},
["Stoicism"] = {
1328546,
},
["Boundless Light"] = {
1328550,
},
["Holy Binding"] = {
1328569,
},
["Predatory Discipline"] = {
1328613,
},
["[DNT] Hunter Pet Scaling (Old Testing Backup)"] = {
1328676,
},
["Poised"] = {
1328825,
1328826,
1328827,
1328829,
1330741,
1330746,
1330763,
1330765,
},
["Boiling Water"] = {
1328846,
},
["Love Crazed"] = {
1328906,
},
["Blood Splatter"] = {
1329256,
},
["Composure"] = {
1329265,
},
["Flash of Steel"] = {
1329284,
},
["Boot Knife"] = {
1329285,
1329286,
},
["Reckless Swings"] = {
1329554,
1329555,
},
["Portal to Auberdine"] = {
1330423,
},
["Portal to Southshore"] = {
1330426,
},
["Portal to Theramore"] = {
1330427,
},
["Portal to Menethil"] = {
1330428,
},
["Portal to Grom'gol"] = {
1330431,
},
["[DNT] Scarlet Tracking"] = {
1330904,
},
["Fishing Skill +60"] = {
1331727,
},
["Disable ALL Mounts"] = {
1332188,
},
["Arcane Marker"] = {
1313543,
1313545,
1313580,
1314003,
1314004,
1314017,
1314019,
1314025,
1314111,
},
["Frigid Depths"] = {
1313978,
1313983,
},
["Cleansing"] = {
1314190,
},
["Tear of Anguish"] = {
1314294,
},
["Wield Eluvi'tor"] = {
1314917,
},
["Binding"] = {
1314923,
1314931,
},
["Beckon Ancient Spirit"] = {
1314956,
},
["Ancient Wisdom"] = {
1315056,
1315067,
1315088,
},
["Ping Pet"] = {
1315246,
},
["Spectral Wolf Pack"] = {
1322724,
1323449,
1323877,
},
["Spirit of the Spectral Wolf Pack"] = {
1323476,
1323902,
1323903,
},
["[DNT] Summon Spectral Wolf"] = {
1323493,
},
["Denial of the Call"] = {
1327836,
},
["Blossoming Ancient Visual Chooser"] = {
142899,
},
["Blossoming Ancient Passive"] = {
142903,
},
["Blossoming Ancient Passive Effect"] = {
142904,
},
["Adventurer's Tent"] = {
1325147,
},
["Battle Pet Periodic"] = {
308853,
},
["Bell Turned On Dummy"] = {
1240568,
},
["Illusion"] = {
1267176,
},
["Intruders!"] = {
1271419,
},
["Grievous Garrote"] = {
1271761,
},
["Reveal Form"] = {
1275847,
},
["Command: Bite!"] = {
1277741,
},
["Rending Whirl"] = {
1280011,
1296130,
},
["Force Compliance"] = {
1280081,
1280082,
1280085,
},
["Command: Kill!"] = {
1282076,
1282082,
},
["Mugg's Fury"] = {
1282386,
1282387,
},
["Set of Maces"] = {
1282393,
},
["Set of Mauls"] = {
1282394,
},
["Crushing Slam"] = {
1282396,
1282397,
},
["Monstrous Slam"] = {
1282504,
},
["Undying Oath"] = {
1282511,
},
["Rotted Strike"] = {
1282517,
1282519,
},
["Harpoon"] = {
1282615,
1282659,
1282746,
1282753,
},
["Embrine"] = {
1282845,
},
["Blood Rite"] = {
1282921,
1283033,
},
["Poisoned Blood"] = {
1283019,
1283027,
},
["Bloodbolt"] = {
1283034,
},
["Deluge"] = {
1283233,
1283234,
1283237,
1283238,
1283241,
},
["Horrifying Presence"] = {
1283347,
1283348,
},
["Navis Mortis"] = {
1283527,
1283531,
},
["Profane Ritual"] = {
1283586,
},
["Roll Dice!"] = {
1283849,
},
["Seasalt Lager"] = {
1283854,
},
["Brilliant Conflagration"] = {
1283855,
},
["Gathering Intelligence"] = {
1285368,
},
["Standing \"Guard\""] = {
1285369,
},
["Eating"] = {
1287151,
},
["Threatening"] = {
1287360,
},
["Trihorn Charge"] = {
1287876,
1287879,
},
["Conjure Spirit"] = {
1289213,
1289276,
1289302,
},
["Souldrained"] = {
1289280,
},
["Powerful Slam"] = {
1290463,
},
["Sonic Screech"] = {
1290464,
},
["Crystal Selection"] = {
1290472,
},
["Powering Up"] = {
1290818,
1290819,
1290822,
1290823,
},
["Pylon Powered"] = {
1290858,
},
["(DNT) Primeval Elemental Freeze Self"] = {
1290868,
},
["Blood Bolt"] = {
1290947,
},
["(DNT) Drowned City Pearl Channel Visuals"] = {
1291446,
},
["Disrupt Barrier"] = {
1291448,
1299337,
},
["Germinate"] = {
1291517,
},
["Regenesis"] = {
1291672,
1310146,
1310148,
1310151,
},
["Find Players"] = {
1295543,
},
["(DNT) Beam Visuals"] = {
1300699,
},
["(DNT) Unstable Components Cosmetic Aura"] = {
1300979,
},
["Unstable Components"] = {
1300993,
},
["(DNT) Summon Crystal"] = {
1301218,
},
["(DNT) Mount Vehicle"] = {
1301223,
},
["(DNT) Cosmetic Aura"] = {
1301264,
},
["Restorative Essence"] = {
1301265,
},
["(DNT) Deathless Marrow Intro Missiles"] = {
1301343,
},
["(DNT) Deathless Marrow Intro Orb"] = {
1301411,
1301471,
},
["(DNT) Darkness Effect"] = {
1304765,
},
["(DNT) Death Transform"] = {
1304886,
1304898,
1313687,
},
["[DNT] Teleport to The Drowned City"] = {
1307404,
},
["Blue Transmutation"] = {
1308151,
1308215,
},
["Red Transmutation"] = {
1308153,
1308220,
1308221,
},
["Yellow Transmutation"] = {
1308154,
1308222,
1308223,
},
["Green Transmutation"] = {
1308155,
1308224,
1308225,
},
["Blue Aura"] = {
1308171,
},
["Red Aura"] = {
1308172,
},
["Yellow Aura"] = {
1308174,
},
["Green Aura"] = {
1308175,
},
["Blue Infusion"] = {
1308216,
},
["Deathblow"] = {
1309189,
},
["Desaturate"] = {
1310505,
},
["(DNT) Min'loth Cosmetic Aura"] = {
1311844,
},
["[DNT] FPT - Westfall"] = {
1323128,
},
["[DNT] FPT - Arathi"] = {
1323129,
},
["[DNT] FPT - Wetlands"] = {
1323130,
},
["[DNT] FPT - Badlands"] = {
1323131,
},
["[DNT] FPT - Riverglades"] = {
1323132,
},
["[DNT] FPT - Redridge"] = {
1323133,
},
["[DNT] FPT - Hillsbrad"] = {
1323134,
},
["[DNT] FPT - Duskwood"] = {
1323135,
},
["[DNT] FPT - Stormwind"] = {
1323136,
},
["[DNT] FPT - Ashenvale"] = {
1324335,
},
["[DNT] FPT - Ashenvale, Splintertree Post"] = {
1324336,
},
["[DNT] FPT - Ashenvale, Zoram'gar Outpost"] = {
1324337,
},
["[DNT] FPT - Azshara"] = {
1324338,
},
["[DNT] FPT - Blasted Lands"] = {
1324339,
},
["[DNT] FPT - Burning Steppes"] = {
1324340,
},
["[DNT] FPT - Darkshore"] = {
1324341,
},
["[DNT] FPT - Desolace"] = {
1324342,
},
["[DNT] FPT - Dustwallow Marsh"] = {
1324343,
},
["[DNT] FPT - Eastern Plaguelands"] = {
1324344,
},
["[DNT] FPT - Felwood"] = {
1324345,
},
["[DNT] FPT - Feralas"] = {
1324346,
},
["[DNT] FPT - Feralas, Feathermoon"] = {
1324347,
},
["[DNT] FPT - Feralas,Thalanaar"] = {
1324348,
},
["[DNT] FPT - Ironforge"] = {
1324349,
},
["[DNT] FPT - Loch Modan"] = {
1324350,
},
["[DNT] FPT - Moonglade"] = {
1324351,
},
["[DNT] FPT - Mount Hyjal, Summit of Eternity"] = {
1324352,
},
["[DNT] FPT - Mount Hyjal, Tainted Foothills"] = {
1324353,
},
["[DNT] FPT - Orgrimmar"] = {
1324354,
},
["[DNT] FPT - Searing Gorge"] = {
1324355,
},
["[DNT] FPT - Silithus"] = {
1324356,
},
["[DNT] FPT - Silverpine Forest"] = {
1324357,
},
["[DNT] FPT - Stonetalon Mountains"] = {
1324358,
},
["[DNT] FPT - Stranglethorn"] = {
1324359,
},
["[DNT] FPT - Stranglethorn, Booty Bay"] = {
1324360,
},
["[DNT] FPT - Stranglethorn, Grom'gol"] = {
1324361,
},
["[DNT] FPT - Swamp of Sorrows"] = {
1324362,
},
["[DNT] FPT - Tanaris"] = {
1324363,
},
["[DNT] FPT - Teldrassil"] = {
1324364,
},
["[DNT] FPT - The Barrens"] = {
1324365,
},
["[DNT] FPT - The Barrens, Camp Taurajo"] = {
1324366,
},
["[DNT] FPT - The Barrens, Crossroads"] = {
1324367,
},
["[DNT] FPT - The Barrens, Ratchet"] = {
1324368,
},
["[DNT] FPT - The Hinterlands"] = {
1324369,
},
["[DNT] FPT - Thousand Needles"] = {
1324370,
},
["[DNT] FPT - Thunder Bluff"] = {
1324371,
},
["[DNT] FPT - Undercity"] = {
1324372,
},
["[DNT] FPT - Un'Goro Crater"] = {
1324373,
},
["[DNT] FPT - Western Plaguelands"] = {
1324374,
},
["[DNT] FPT - Winterspring"] = {
1324375,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
