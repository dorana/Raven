local _, database = ...
if database.expansion ~= "Forever" or database.spellDataLoaded then return end

local spells = {
["Wort des Rückrufs Anderer"] = {
4,
},
["Selbstmord"] = {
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
["Manasauger"] = {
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
["Betäuben"] = {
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
["Goldhain-Portal"] = {
27,
},
["Goldhain-Teleporter"] = {
31,
},
["Westfall-Teleporter"] = {
33,
},
["Dämmerwald-Teleporter"] = {
34,
},
["Elwynn-Teleporter"] = {
35,
},
["Kriegsdonner"] = {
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
27757,
27758,
28125,
28725,
448707,
470031,
1222567,
1323209,
},
["Meucheln"] = {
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
["Tempo"] = {
17498,
1213971,
1309728,
1328947,
},
["Geringe Unsichtbarkeit"] = {
7880,
},
["Rechtschaffene Schwächung"] = {
9452,
},
["Verteidigungshaltung"] = {
71,
1612,
7164,
},
["Schildhieb"] = {
72,
1671,
1672,
11972,
},
["Automatischer Schuss"] = {
75,
1583,
413446,
},
["Schildkrötenpanzer"] = {
77,
},
["Heldenhafter Stoß"] = {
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
["Ausweichen"] = {
81,
25071,
},
["Niedrige Gesundheit"] = {
84,
},
["Windwandeln"] = {
87,
1630,
},
["Wilder Sturmangriff"] = {
91,
1666,
},
["Zerstückeln"] = {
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
["Demoralisierendes Gebrüll"] = {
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
["Sturmangriff"] = {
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
1327726,
1328028,
},
["Straucheln"] = {
101,
6772,
},
["Blocken"] = {
107,
},
["Evade (DND)"] = {
108,
},
["Spell Deflection (NYI)"] = {
110,
},
["Zeitsprung"] = {
111,
},
["Reflect Magic (TEST)"] = {
112,
},
["Eisketten"] = {
520,
},
["Verwandlung"] = {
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
["Langsamer Fall"] = {
1317675,
},
["Unsichtbarkeit entdecken"] = {
11649,
},
["Feuerschild"] = {
2949,
8318,
8319,
11772,
11773,
},
["Tier heilen"] = {
1117,
},
["Erneuerung"] = {
890,
28807,
417159,
},
["Frostrüstung"] = {
1200,
},
["Verderbnis"] = {
1107,
11673,
28829,
},
["Einhandäxte"] = {
196,
15984,
1302994,
},
["Zweihandäxte"] = {
197,
1303007,
},
["Einhandstreitkolben"] = {
198,
1302997,
},
["Zweihandstreitkolben"] = {
199,
1303001,
},
["Stangenwaffen"] = {
200,
1303013,
},
["Einhandschwerter"] = {
201,
1847,
1296663,
},
["Zweihandschwerter"] = {
202,
1302939,
},
["Unbewaffnet"] = {
203,
1303002,
},
["Verteidigung"] = {
204,
},
["Stäbe"] = {
227,
15989,
1302999,
},
["Verlangsamen"] = {
10371,
},
["Charm (TEST)"] = {
260,
},
["Skelett beschwören"] = {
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
["Bogen"] = {
264,
15994,
1302995,
},
["Schusswaffen"] = {
266,
1302996,
},
["Wilder Sturmangriff II"] = {
302,
1667,
},
["Blitzschlagschild"] = {
28821,
},
["Welle der Heilung"] = {
538,
1354,
},
["Wucherwurzeln"] = {
1281781,
},
["Feuerbrand"] = {
8981,
9276,
},
["Spott"] = {
3196,
29060,
467346,
473701,
1219541,
},
["Reinigen"] = {
1245883,
},
["Erdschild"] = {
409947,
},
["Blitzschlag"] = {
531,
1357,
15209,
370102,
1304536,
1310142,
1310516,
},
["Nierenhieb"] = {
408,
8643,
8644,
27615,
1324474,
1324475,
},
["Schattenhaut"] = {
2358,
},
["Kettenblitzschlag"] = {
1340,
},
["Erdbeben"] = {
1348,
19798,
},
["Kloster-Teleporter"] = {
427,
},
["Moonbrook-Teleporter"] = {
428,
},
["Trinken"] = {
10250,
14823,
25696,
26261,
26402,
26473,
26475,
446714,
},
["Essen"] = {
1287151,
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
["Mana wiederherstellen"] = {
436,
1309726,
},
["Heiltrank"] = {
3458,
1244433,
1309725,
},
["Teleporter zu Abtei von Nordhain"] = {
442,
},
["Kasernen-Teleporter"] = {
443,
},
["Leuchtturm-Teleporter"] = {
444,
},
["Dunkelhain-Teleporter"] = {
445,
},
["Friedhof-Teleporter"] = {
446,
},
["Treantteleporter"] = {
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
["Geringen Fluch aufheben"] = {
1176,
},
["Zurücksetzen"] = {
482,
},
["Khadgars Öffnung"] = {
493,
},
["Göttlicher Schutz"] = {
27778,
},
["Katzengestalt"] = {
499,
768,
5759,
1230314,
1230711,
1309050,
},
["Eisrüstung"] = {
506,
},
["Schwachsinn II"] = {
1203,
},
["Wyatt Test"] = {
11593,
12565,
},
["Wurm beschwören"] = {
518,
25831,
25832,
},
["Geisterwolf"] = {
5389,
},
["SPELLDEFENSE (DND)"] = {
522,
},
["Vergiftung heilen"] = {
8947,
},
["Magiebannung"] = {
615,
},
["Unerschütterlicher Wille"] = {
1306,
1307,
1308,
1364,
},
["Schmelzschlag"] = {
425340,
},
["Unsterbliche Stärke"] = {
1318,
1319,
1320,
1365,
},
["Krankheit neutralisieren"] = {
540,
},
["Feuerwiderstand"] = {
1599,
2868,
4547,
4551,
4552,
4553,
4554,
4555,
4556,
4557,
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
["Feuerzauberschutz"] = {
874,
},
["Wasserwandeln"] = {
10665,
1310296,
},
["Wildgeist"] = {
440631,
1245338,
1245340,
},
["Geisterrüstung"] = {
935,
1312,
1313,
1314,
2865,
},
["Erlösung"] = {
7329,
467543,
},
["Verblassen"] = {
5543,
12685,
20672,
},
["Essen herbeizaubern"] = {
1250,
10146,
10147,
},
["Inneres Feuer"] = {
624,
1254,
},
["Schattenwort: Schmerz"] = {
616,
1260,
},
["Gebet der Heilung"] = {
618,
},
["Schwertbeherrschung"] = {
601,
1012,
4287,
},
["Gedankenkontrolle"] = {
627,
15690,
},
["Heiliges Schmettern"] = {
612,
},
["Geringes Heilen"] = {
613,
},
["Schattenwort: Ungeschick"] = {
1281,
1282,
},
["Archimondes Fluch"] = {
625,
},
["Handauflegung"] = {
28774,
},
["Heiliges Licht"] = {
664,
1027,
1240334,
},
["Gottesschild"] = {
659,
},
["Siedeblut"] = {
6210,
6211,
6212,
},
["Furcht"] = {
663,
},
["Gemeinsprache"] = {
668,
},
["Orcisch"] = {
669,
},
["Taurisch"] = {
670,
},
["Darnassisch"] = {
671,
},
["Zwergisch"] = {
672,
},
["Elixier der schwachen Verteidigung"] = {
7183,
},
["Beidhändigkeit"] = {
674,
413031,
1300344,
},
["Entwaffnen"] = {
676,
6713,
8379,
15752,
22691,
27581,
445282,
458880,
},
["Schattenblitz"] = {
721,
1089,
1406,
},
["Wichtel beschwören"] = {
1297813,
1297817,
},
["Blutsauger"] = {
736,
},
["Spöttischer Schlag"] = {
694,
7400,
7402,
20559,
20560,
21008,
},
["Leerwandler beschwören"] = {
15092,
15093,
15094,
},
["Ritual der Beschwörung"] = {
7720,
},
["Schlaf"] = {
423133,
423135,
423140,
423415,
425465,
425480,
450852,
460930,
1227435,
},
["Feuerblitz"] = {
7832,
7833,
7834,
7835,
7886,
11764,
11765,
},
["Fluch der Schwäche"] = {
1109,
},
["Erdrosseln"] = {
703,
8631,
8632,
8633,
8635,
8636,
8818,
11289,
11290,
28911,
462724,
462726,
462727,
462728,
462729,
462730,
1213442,
1231387,
},
["Sukkubus beschwören"] = {
7729,
},
["Umschlingen"] = {
720,
731,
1121,
},
["Debuff Fire Resist (TEST)"] = {
739,
},
["Gelassenheit"] = {
8920,
1329265,
},
["Pulverisieren"] = {
742,
2676,
},
["Gespinst"] = {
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
["Erste Hilfe"] = {
3273,
3274,
7924,
10846,
1240927,
1240928,
1240929,
1240930,
},
["Abbilder beschwören"] = {
747,
},
["Stabschlag II (Deaktiviert)"] = {
748,
},
["Plattenpanzer"] = {
750,
7109,
},
["Stabschlag (Deaktiviert)"] = {
751,
},
["Stabschlag IV (Deaktiviert)"] = {
752,
},
["Lebenslinie"] = {
11698,
},
["Prankenhieb"] = {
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
["Feenfeuer"] = {
784,
1286041,
},
["Verwunden"] = {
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
1228262,
1310243,
1321234,
1290536,
},
["Verjüngung"] = {
9842,
9843,
25972,
28716,
1242979,
},
["Baumgestalt"] = {
22688,
},
["Magie aufheben"] = {
1437,
},
["Rückzug"] = {
781,
14272,
14273,
14344,
},
["Reisegestalt"] = {
783,
},
["Abbilder initiieren"] = {
794,
},
["Spalten"] = {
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
28437,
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
["Zwillingsteleport"] = {
799,
800,
1217328,
1217333,
},
["Inbrunst"] = {
445283,
445284,
},
["Regelmäßiger Manabrand"] = {
812,
},
["Language Thalassian (NYI)"] = {
813,
},
["Draconic (NYI)"] = {
814,
},
["Dämonisch"] = {
815,
462134,
},
["Language Titan (NYI)"] = {
816,
},
["Language Old Tongue (NYI)"] = {
817,
},
["Einfaches Lagerfeuer"] = {
818,
1290,
1229737,
},
["Zähigkeit"] = {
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
20573,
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
["Magiewiderstand"] = {
822,
4579,
4580,
4581,
4582,
4583,
4584,
4585,
4586,
},
["Naturwiderstand"] = {
823,
4548,
4558,
4559,
4560,
4561,
4562,
4563,
4564,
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
["Pferdreiten"] = {
824,
6743,
},
["Wolfreiten"] = {
825,
6746,
},
["Widderreiten"] = {
826,
6744,
},
["Nachtmahrreiten"] = {
827,
},
["Tigerreiten"] = {
828,
6745,
},
["Dickschädel"] = {
829,
},
["Furchtlos"] = {
830,
},
["Swimming (NYI)"] = {
831,
},
["LOGINEFFEKT"] = {
836,
},
["Astralgestalt"] = {
5390,
5392,
453482,
},
["Wilder Angriff"] = {
850,
1009,
25595,
},
["Trüben III"] = {
1224,
},
["Schildwall"] = {
871,
15062,
29061,
1277424,
},
["Elementarfuror"] = {
16089,
},
["Exorzismus"] = {
931,
},
["Tier rufen"] = {
883,
23498,
27639,
},
["Taschendiebstahl"] = {
921,
},
["Donnerknall"] = {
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
["Heiliger Zauberschutz"] = {
6231,
},
["Gedankenbombe"] = {
6494,
},
["Astraler Gruppenrückruf"] = {
1353,
},
["Schattenschutz"] = {
977,
1279,
},
["Omen der Pein"] = {
1029,
},
["Augen des Wildtiers"] = {
2899,
},
["Schattenwort: Verwirrung"] = {
5705,
6070,
},
["Heldenhafte Stärke"] = {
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
["Siegel des Schutzes"] = {
1023,
},
["Siegel des Furors"] = {
20451,
20452,
20453,
20454,
},
["Opferung"] = {
7885,
19439,
19444,
19445,
19446,
19447,
},
["Wassergestalt"] = {
1066,
1446,
426925,
},
["Zerfetzen"] = {
1079,
9492,
9493,
9752,
9894,
9896,
1289141,
},
["Klaue"] = {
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
["Dämon unterwerfen"] = {
11727,
11728,
},
["Manatrichter"] = {
3710,
},
["Ausweichbeherrschung"] = {
1114,
4751,
4752,
},
["Seelendieb"] = {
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
["Mal der Wildnis"] = {
5286,
5287,
8908,
},
["Kritischer Treffer"] = {
1132,
},
["Trüben"] = {
1140,
},
["Aura der Brillanz"] = {
1141,
},
["Läutern"] = {
1247252,
},
["Demoralisierender Ruf"] = {
1160,
16244,
19778,
},
["Herausforderungsruf"] = {
1161,
},
["Zwillingsempathie"] = {
11592,
},
["Dolche"] = {
1180,
1303008,
},
["Feuer widerstehen"] = {
1185,
1213,
},
["Dietrich herbeizaubern"] = {
1186,
},
["Schattenwort: Stille"] = {
1193,
1223,
},
["Trüben II"] = {
1199,
},
["Frost widerstehen"] = {
1217,
3560,
},
["Eissturm II"] = {
1233,
},
["Tony's God Mode"] = {
1234,
},
["Machtwort: Seelenstärke"] = {
10939,
10940,
},
["Heiliges Wort: Macht"] = {
1246,
1247,
1248,
2769,
},
["Heiliges Wort: Schutz"] = {
1262,
1263,
1264,
2772,
2773,
},
["Frostwiderstand"] = {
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
["Geistbrand"] = {
1321,
},
["Geistbrand II"] = {
1322,
},
["Geistbrand III"] = {
1323,
},
["Verstümmeln"] = {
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
["Kampfrausch III"] = {
1330,
},
["Natur widerstehen II"] = {
1332,
},
["Erdbeben II"] = {
1349,
},
["Geistbrand IV"] = {
1361,
},
["Geistbrand V"] = {
1362,
},
["Teufelsjäger beschwören' lehren"] = {
1373,
},
["Seelenstein herstellen (schwach)"] = {
1377,
},
["Echos von Lordaeron"] = {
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
["Furcht II"] = {
1398,
},
["Antimagie"] = {
1399,
},
["Seele zerreißen"] = {
1408,
},
["Seele zerreißen II"] = {
1409,
},
[" Inferno"] = {
1413,
},
["Schlummer"] = {
1417,
},
["Schlummer III"] = {
1419,
},
["Untote fesseln"] = {
1425,
},
["Schleichendes Gift"] = {
1426,
},
["Arkaner Geist II"] = {
1468,
},
["Aderlass"] = {
1477,
4090,
28830,
},
["Zerschmettern"] = {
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
["Brennender Geist"] = {
1479,
13489,
14744,
},
["Brennender Intellekt III"] = {
1483,
},
["Brennender Intellekt IV"] = {
1484,
},
["Wildtiere aufspüren"] = {
1494,
1284017,
},
["Mungobiss"] = {
1495,
14269,
14270,
14271,
14342,
14343,
},
["Eiskältefalle"] = {
1285994,
1288851,
},
["GM Only OFF"] = {
1509,
},
["Salve"] = {
1540,
},
["Wildtier zähmen"] = {
1579,
},
["Schnellschuss"] = {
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
["Meister befreien"] = {
1528,
1568,
6969,
6970,
},
["Langschuss II"] = {
1536,
},
["Tier füttern"] = {
1539,
1584,
6991,
},
["Leuchtfeuer"] = {
1603,
460880,
462543,
462546,
462548,
},
["Kritischer Schuss"] = {
1544,
1545,
},
["Volles Tempo"] = {
1557,
},
["Verwunderschuss II"] = {
1558,
},
["Verwunderschuss III"] = {
1559,
},
["Verwunderschuss IV"] = {
1560,
},
["Verwunderschuss V"] = {
1561,
},
["Don't Reuse"] = {
1574,
},
["Tier-Ausbau"] = {
1588,
},
["Jägerwille"] = {
1602,
},
["Benommen"] = {
1604,
5101,
15571,
450848,
},
["Zweihandstoß II"] = {
1631,
},
["Zweihandstoß IV"] = {
1632,
},
["Zweihandstoß V"] = {
1633,
},
["Zweihandstoß III"] = {
1634,
},
["Wutanfall"] = {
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
["Verlangsamender Stoß II"] = {
1647,
},
["Verlangsamender Stoß III"] = {
1650,
},
["Wilder Sturmangriff III"] = {
1663,
1668,
},
["Wilder Sturmangriff IV"] = {
1664,
1669,
},
["Wilder Sturmangriff V"] = {
1665,
},
["Wirbelwind"] = {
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
["Schockwelle"] = {
1698,
440488,
440497,
1232702,
},
["Mächtiger Schlag III"] = {
1708,
},
["Mächtiger Schlag IV"] = {
1709,
},
["Mächtiger Schlag II"] = {
1711,
},
["Kniesehne"] = {
1715,
7372,
7373,
9080,
26141,
26211,
27584,
1236177,
},
["Tollkühnheit"] = {
1719,
13847,
},
["Ablenken"] = {
1725,
1248664,
},
["Verteidigungsstoß"] = {
1731,
},
["Verteidigungsstoß II"] = {
1732,
1734,
},
["Morale Boost (NYI)"] = {
1739,
},
["Ducken"] = {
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
["Finsterer Stoß"] = {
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
["Tritt"] = {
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
["Solarplexus"] = {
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
["Verstohlenheit"] = {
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
["Entmutigender Schlag"] = {
1794,
},
["Entmutigender Schlag II"] = {
1795,
},
["Entmutigender Schlag III"] = {
1796,
},
["Entmutigender Schlag IV"] = {
1797,
},
["Entmutigender Schlag V"] = {
1798,
},
["Schloss knacken"] = {
1804,
6461,
6463,
},
["Schlossknacken"] = {
1809,
1810,
6460,
6481,
6482,
},
["Entrinnender Streich"] = {
1817,
},
["Entrinnender Streich II"] = {
1818,
},
["Entrinnender Streich III"] = {
1819,
},
["Entrinnender Streich IV"] = {
1820,
},
["Entrinnender Streich V"] = {
1821,
},
["Krallenhieb"] = {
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
["Verbessertes Richturteil der Weisheit"] = {
1826,
},
["Fieser Trick"] = {
1833,
6409,
14902,
},
["Sammelt Tempo an"] = {
1834,
},
["Falle entschärfen"] = {
1842,
},
["Fallen entdecken"] = {
1846,
2836,
},
["Rutengangbeschwörungsgesang"] = {
1848,
},
["Spurt"] = {
1850,
9821,
23099,
23100,
23109,
23110,
23111,
23112,
},
["Zum Schweigen gebracht"] = {
1852,
18498,
},
["Knurren"] = {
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
["Verschwinden"] = {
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
26264,
27617,
29215,
457437,
1231389,
1285372,
},
["Sicheres Fallen"] = {
1860,
18443,
1287669,
},
["Jungtier des Zaraschwarms beschwören"] = {
1881,
},
["Siegel der Seelenstärke (NSE)"] = {
1885,
},
["Siegel der Seelenstärke II (NSE)"] = {
1886,
},
["Siegel der Seelenstärke III (NSE)"] = {
1887,
},
["Siegel des Schattens"] = {
1893,
},
["Siegel des Schattens II"] = {
1894,
},
["Siegel des Feuers * (NSE)"] = {
1895,
},
["Siegel des Feuers II * (NSE)"] = {
1896,
},
["Heiliger Hagel"] = {
1900,
},
["Heiliger Hagel II"] = {
1901,
},
["Heiliger Hagel IV"] = {
1902,
},
["Heiliger Hagel III"] = {
1904,
},
["Vereinte Kräfte"] = {
1905,
},
["Entkräftender Sturmangriff"] = {
1906,
},
["Rechtschaffenheit-Aura III"] = {
1907,
},
["Stabschlag III (Deaktiviert)"] = {
1918,
},
["Stabschlag V"] = {
1932,
},
["Wirbelnder Novastoß II"] = {
1933,
},
["Anvilmar-Teleporter"] = {
1936,
},
["Feuerwichtel"] = {
1942,
},
["Blutung"] = {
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
1272982,
},
["Großer Wichtel"] = {
1946,
},
["Großer Feuerwichtel"] = {
1948,
},
["Netherwichtel"] = {
1952,
},
["Blinzeln"] = {
1231199,
1231233,
1231235,
1231236,
1231237,
1231238,
1231239,
},
["Finte"] = {
1966,
6768,
8637,
11303,
25976,
},
["Bombardieren"] = {
1980,
},
["Feuer II"] = {
1981,
},
["Feuer III"] = {
1982,
},
["Feuer IV"] = {
1983,
},
["Feuer V"] = {
1984,
},
["Heckenschützenschuss"] = {
1985,
7030,
7031,
7032,
1310687,
1310785,
1310786,
},
["Streuschuss"] = {
1988,
19503,
23601,
462666,
1324499,
},
["Streuschuss II"] = {
1989,
},
["Streuschuss III"] = {
1990,
},
["Streuschuss IV"] = {
1991,
},
["Streuschuss V"] = {
1992,
},
["Benommenheitsschuss"] = {
1993,
},
["Benommenheitsschuss II"] = {
1994,
},
["Benommenheitsschuss III"] = {
1995,
},
["Hüftschuss"] = {
1996,
},
["Hüftschuss II"] = {
1997,
},
["Hüftschuss III"] = {
1998,
},
["Kopfschuss"] = {
2000,
},
["Kopfschuss II"] = {
2001,
},
["Kopfschuss III"] = {
2002,
},
["Unterdrückender Schuss"] = {
2004,
},
["Schmiedekunst"] = {
2018,
3100,
3538,
9785,
1240944,
1240955,
1240966,
1240979,
},
["Schmiedekunstlehrling"] = {
2020,
},
["Schmiedekunstgeselle"] = {
2021,
},
["Heilen"] = {
1221798,
1302605,
1302606,
},
["Große Heilung"] = {
25983,
28809,
1220910,
1220911,
},
["Kopfnuss"] = {
2070,
6730,
6770,
11297,
11650,
25788,
1324482,
1324483,
1324484,
},
["Totem der Verbrennung"] = {
2075,
10439,
10440,
},
["Totem der Erdbindung"] = {
2076,
},
["Blenden"] = {
1303286,
1305855,
},
["Haltung Wut (+3 Off/Def)"] = {
2095,
},
["Ausweiden"] = {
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
["Lederverarbeitung"] = {
2108,
3104,
3811,
10662,
1240950,
1240961,
1240972,
1240985,
},
["Parierbeherrschung"] = {
2117,
4758,
4759,
},
["Flammenstoß"] = {
2125,
},
["Heilige Vorliebe"] = {
2123,
4786,
5919,
5920,
},
["Eiskälte"] = {
2132,
9454,
},
["Eiskälte II"] = {
2133,
},
["Eiskälte III"] = {
2134,
},
["Eiskälte IV"] = {
2135,
},
["Feuerschlag"] = {
29633,
1318432,
},
["Gegenzauber"] = {
3576,
},
["Stasis"] = {
1284450,
},
["Regelmäßiger Schattensturm"] = {
2148,
},
["Handgenähte Lederstiefel"] = {
2149,
},
["Leichtes Rüstungsset"] = {
2152,
},
["Handgenähte Lederhose"] = {
2153,
2338,
},
["Lederverarbeitungsgeselle"] = {
2154,
},
["Lederverarbeitungslehrling"] = {
2155,
},
["Feiner Lederumhang"] = {
2159,
},
["Geprägte Lederweste"] = {
2160,
},
["Geprägte Lederstiefel"] = {
2161,
},
["Geprägter Lederumhang"] = {
2162,
},
["Mittleres Rüstungsset"] = {
2165,
},
["Gekräftigte Lederrüstung"] = {
2166,
},
["Graue Lederstiefel"] = {
2167,
},
["Dunkler Lederumhang"] = {
2168,
},
["Alchimie"] = {
2259,
3101,
3464,
11611,
},
["Alchimielehrling"] = {
2275,
},
["Alchimiegeselle"] = {
2280,
},
["Elixier der schwachen Stärke"] = {
2329,
},
["Schwacher Manatrank"] = {
2331,
2339,
},
["Schwacher Verjüngungstrank"] = {
2332,
},
["Geringer Heiltrank"] = {
2341,
1244432,
},
["Rezept: Elixier der schwachen Seelenstärke"] = {
2363,
},
["Kräuterkunde"] = {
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
["Geringe Stärke"] = {
3161,
3162,
13371,
},
["Verjüngungstrank"] = {
2597,
2599,
2600,
},
["Lehrlingskräuterkunde"] = {
2372,
},
["Gesellenkräuterkunde"] = {
2373,
},
["Geringe Beweglichkeit"] = {
3157,
3158,
13364,
1248403,
},
["Geringe Intelligenz"] = {
2376,
3165,
7773,
13363,
},
["Gesundheit"] = {
461312,
},
["Widerstand"] = {
11363,
13796,
},
["Allgemein"] = {
2382,
9125,
},
["Kräutersuche"] = {
2383,
8387,
},
["Braune Leinenweste"] = {
2385,
2996,
},
["Leinenstiefel"] = {
2386,
},
["Leinenumhang"] = {
2387,
},
["Rotes Leinenhemd"] = {
2392,
},
["Weißes Leinenhemd"] = {
2393,
},
["Blaues Leinenhemd"] = {
2394,
},
["Barbarische Leinenweste"] = {
2395,
},
["Grünes Leinenhemd"] = {
2396,
},
["Verstärktes Leinencape"] = {
2397,
},
["Grüne Wollweste"] = {
2399,
},
["Kraft übertragen"] = {
2400,
},
["Wollstiefel"] = {
2401,
},
["Wollcape"] = {
2402,
},
["Graues Wollhemd"] = {
2406,
},
["Gefleckt"] = {
2425,
},
["Basis-Verstohlenheit"] = {
2426,
},
["Benebelnder Stoß"] = {
2432,
},
["Benebelnder Stoß II"] = {
2433,
},
["Benebelnder Stoß III"] = {
2434,
},
["Benebelnder Stoß IV"] = {
2435,
},
["Benebelnder Stoß V"] = {
2436,
},
["Zerkrachender Draufschlag"] = {
2442,
},
["Zerkrachender Draufschlag II"] = {
2443,
},
["Zerkrachender Draufschlag III"] = {
2444,
},
["Zerkrachender Draufschlag IV"] = {
2445,
},
["Zerkrachender Draufschlag V"] = {
2446,
},
["Tollkühner Sturmangriff"] = {
2452,
},
["Tollkühner Sturmangriff II"] = {
2453,
},
["Tollkühner Sturmangriff III"] = {
2454,
},
["Tollkühner Sturmangriff IV"] = {
2455,
},
["Tollkühner Sturmangriff V"] = {
2456,
},
["Kampfhaltung"] = {
2457,
7165,
},
["Berserkerhaltung"] = {
2458,
7366,
},
["Angriffshaltung"] = {
2469,
2470,
},
["Machthaltung II"] = {
2473,
},
["Ehrenloses Ziel"] = {
2479,
},
["Bogenschuss"] = {
2480,
},
["Schatzsucher"] = {
2481,
},
["Betäubender Zerkracher"] = {
2507,
},
["Betäubender Zerkracher II"] = {
2508,
},
["Betäubender Zerkracher III"] = {
2509,
},
["Betäubender Zerkracher IV"] = {
2510,
},
["Betäubender Zerkracher V"] = {
2511,
},
["Göttlicher Stoß"] = {
2512,
2513,
2514,
2515,
2516,
},
["Kreuzfahrerstoß"] = {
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
["Verkohltes Wolfsfleisch"] = {
2538,
},
["Gewürztes Wolfsfleisch"] = {
2539,
},
["Geröstetes Eberfleisch"] = {
2540,
},
["Kojotensteak"] = {
2541,
},
["Krebsküchlein"] = {
2544,
},
["Trockene Schweinerippchen"] = {
2546,
},
["Kochkunst"] = {
2550,
3102,
3413,
18260,
1240945,
1240956,
1240967,
1240980,
},
["Kochlehrling"] = {
2551,
},
["Kochexperte"] = {
2552,
},
["Ausweichen!"] = {
2564,
},
["Schildblock"] = {
2565,
2570,
4760,
4762,
4763,
5794,
5795,
5796,
12169,
467891,
},
["Wurfwaffe"] = {
2567,
1303009,
},
["Parieren!"] = {
2569,
2850,
},
["Bergbau"] = {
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
1272073,
},
["Mineraliensuche"] = {
2580,
8388,
},
["Lehrlingsbergbau"] = {
2581,
},
["Gesellenbergbau"] = {
2582,
},
["Wartet auf Wiederbelebung"] = {
2584,
21989,
1234325,
},
["Eye of Kilrogg Passive (DND)"] = {
2585,
},
["Berührung der Blackclaw"] = {
2596,
},
["Rejuvenation (OLD)"] = {
2598,
},
["Klinge schärfen"] = {
2605,
},
["Schock"] = {
28159,
},
["Gewittersturm"] = {
2620,
2621,
6059,
},
["Dolchschlag (Deaktiviert)"] = {
2627,
},
["Dolchschlag II (Deaktiviert)"] = {
2628,
},
["Dolchschlag III (Deaktiviert)"] = {
2629,
},
["Dolchschlag IV (Deaktiviert)"] = {
2630,
},
["Dolchschlag IV"] = {
2634,
},
["Wildtiertöter"] = {
2635,
4631,
4632,
4633,
4634,
4635,
4636,
7784,
},
["Dolchschlag V"] = {
2636,
},
["Tier freigeben"] = {
2641,
},
["Mehrfachschuss"] = {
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
["Elunes Anmut"] = {
19357,
459706,
1272794,
1272804,
},
["Berührung der Schwäche"] = {
19318,
19323,
459714,
},
["Summon Tamed (TEST)"] = {
2654,
},
["Verhüttung"] = {
2656,
},
["Kupfer verhütten"] = {
2657,
},
["Silber verhütten"] = {
2658,
},
["Bronze verhütten"] = {
2659,
},
["Rauer Wetzstein"] = {
2660,
},
["Kupferner Kettengürtel"] = {
2661,
2744,
},
["Kupferne Kettenhose"] = {
2662,
2743,
},
["Kupferarmschienen"] = {
2663,
},
["Runenverzierte Kupferarmschienen"] = {
2664,
},
["Grober Wetzstein"] = {
2665,
},
["Runenverzierter Kupfergürtel"] = {
2666,
},
["Raue bronzene Gamaschen"] = {
2668,
},
["Rauer bronzener Kürass"] = {
2670,
2750,
},
["Gemusterte bronzene Armschienen"] = {
2672,
},
["Schwerer Wetzstein"] = {
2674,
},
["Leuchtende silberne Brustplatte"] = {
2675,
},
["Heiliger Zerkracher"] = {
2678,
2683,
2684,
2685,
2686,
3744,
},
["Blutrausch"] = {
2687,
29131,
},
["Manabrand"] = {
4091,
},
["Heiliger Stab III"] = {
2694,
},
["Zerkracher"] = {
2698,
2703,
2704,
2705,
2706,
3598,
},
["Geiststab"] = {
2708,
},
["Geiststab II"] = {
2713,
},
["Geiststab III"] = {
2714,
},
["Geiststab IV"] = {
2715,
},
["Geiststab V"] = {
2716,
},
["Schattendolch"] = {
2718,
},
["Schattendolch II"] = {
2723,
},
["Schattendolch III"] = {
2724,
},
["Schattendolch IV"] = {
2725,
},
["Schattendolch V"] = {
2726,
},
["Schattenstab"] = {
2732,
},
["Schattenstab II"] = {
2733,
},
["Schattenstab III"] = {
2734,
},
["Schattenstab IV"] = {
2735,
},
["Schattenstab V"] = {
2736,
},
["Kupferstreitkolben"] = {
2737,
},
["Kupferaxt"] = {
2738,
},
["Kupferkurzschwert"] = {
2739,
},
["Bronzener Streitkolben"] = {
2740,
},
["Bronzene Axt"] = {
2741,
},
["Bronzenes Kurzschwert"] = {
2742,
},
["INVIS Only ON"] = {
2763,
},
["Werfen"] = {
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
["Fluch aufheben"] = {
2786,
},
["Siegel des Frosts"] = {
2810,
},
["Siegel des Frosts II"] = {
2811,
},
["Verdammnisgebell"] = {
2816,
},
["Verdammnisgebell' lehren"] = {
2817,
},
["Tödliches Gift"] = {
2835,
25974,
},
["Tödliches Gift II"] = {
2837,
},
["Schweres Rüstungsset"] = {
3780,
3781,
},
["Regelmäßiger Donnerknall"] = {
2834,
},
["Schleichender Schmerz"] = {
2838,
},
["Schleichende Seelenpein"] = {
2840,
},
["Schleichende Qual"] = {
2841,
},
["Gifte"] = {
2842,
2995,
364159,
1298494,
},
["Beschwörungsgesang der Regeneration III"] = {
2857,
},
["Beschwörungsgesang der Regeneration V"] = {
2859,
},
["Feuer widerstehen II"] = {
2869,
},
["Leichtes Leder"] = {
2881,
},
["Sternenfeuer"] = {
9877,
},
["(OLD) Magic Focus"] = {
2916,
4810,
},
["Einwurzel-Angriff"] = {
2923,
},
["Einwurzel-Angriff II"] = {
2927,
},
["Einwurzel-Angriff III"] = {
2928,
},
["Einwurzel-Angriff IV"] = {
2929,
},
["Verschlingende Seuche"] = {
459713,
1219275,
},
["Dunkles Opfer"] = {
2946,
},
["Antiheilig"] = {
2950,
},
["Leinenstoffballen"] = {
2963,
},
["Wollstoffballen"] = {
2964,
},
["Aura Leech (PT)"] = {
2969,
},
["Raptorstoß"] = {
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
["Zurechtstutzen"] = {
2974,
14267,
14268,
14340,
27633,
1310180,
},
["Sprinten"] = {
2983,
8696,
11305,
26542,
26543,
},
["Kopfschuss IV"] = {
3006,
},
["Langschuss III"] = {
3007,
},
["Salve II"] = {
3013,
},
["Bombardieren II"] = {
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
["Seelenstein"] = {
3026,
20758,
20759,
20760,
20761,
},
["Volltreffer"] = {
3039,
3040,
3041,
3042,
3669,
},
["Schnellfeuer"] = {
28755,
1227772,
},
["Entdecken"] = {
3050,
},
["Heiliges Wort: Schild"] = {
3084,
},
["Rauer Gewichtsstein"] = {
3115,
},
["Grober Gewichtsstein"] = {
3116,
},
["Schwerer Gewichtsstein"] = {
3117,
},
["Baumgestalt (passiv)"] = {
3122,
},
["Parieren"] = {
3124,
3127,
18848,
18849,
23547,
23548,
},
["Frostatem"] = {
30101,
},
["Eiskalter Atem"] = {
1314858,
},
["Abschreckknurren"] = {
3146,
},
["Fleisch zerreißen"] = {
3147,
1236125,
1309069,
},
["Kopfkracher"] = {
3148,
9791,
16172,
},
["Wutgeheul"] = {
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
["Tollwut"] = {
1231324,
},
["Wahnsinniger Hunger"] = {
3151,
},
["Beweglichkeit"] = {
3159,
11330,
13365,
},
["Stärke"] = {
3163,
11331,
13372,
23793,
},
["Intelligenz"] = {
3167,
3168,
11393,
13366,
13606,
23798,
},
["Schwaches Trollblutelixier"] = {
3170,
},
["Elixier der Weisheit"] = {
3171,
},
["Geringer Manatrank"] = {
3173,
},
["Geringes Trollblutelixier"] = {
3176,
},
["Elixier der geringen Verteidigung"] = {
3177,
},
["Rezept: Begrenzter Unverwundbarkeitstrank"] = {
3183,
},
["Solarplexus-Betäubung Test"] = {
3232,
},
["Böser Blick"] = {
3233,
},
["Behände Reflexe"] = {
3238,
5990,
6264,
},
["Blutige Explosion"] = {
3240,
1260685,
},
["Verheeren"] = {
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
["Lebensernte"] = {
3243,
},
["Huhn"] = {
3245,
},
["Jahr des Huhns"] = {
3246,
},
["Peinigender Schmerz"] = {
3247,
},
["Verbessertes Blocken"] = {
3248,
3418,
3419,
3639,
446356,
},
["Schreddern"] = {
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
["Gewaltschild"] = {
3260,
3284,
},
["Entzünden"] = {
11119,
},
["Blutgeheul"] = {
3264,
448107,
},
["Erschöpft"] = {
1287573,
1323390,
},
["Leinenverband"] = {
3275,
},
["Schwerer Leinenverband"] = {
3276,
3281,
},
["Wollverband"] = {
3277,
},
["Schwerer Wollverband"] = {
3278,
},
["Lehrling für Erste Hilfe"] = {
3279,
},
["Geselle für Erste Hilfe"] = {
3280,
},
["Binden"] = {
3286,
1314923,
1314931,
},
["Ghulgestalt"] = {
3287,
},
["Schweres Kupferbreitschwert"] = {
3292,
},
["Kupferstreitaxt"] = {
3293,
},
["Dicke Kriegsaxt"] = {
3294,
3300,
},
["Schwerer bronzener Streitkolben"] = {
3296,
},
["Zinn verhütten"] = {
3304,
},
["Eisen verhütten"] = {
3307,
},
["Gold verhütten"] = {
3308,
},
["Kupferne Kettenstiefel"] = {
3319,
},
["Rauer Schleifstein"] = {
3320,
},
["Runenverzierte Kupferstulpen"] = {
3323,
},
["Runenverzierte Kupferhose"] = {
3324,
},
["Grober Schleifstein"] = {
3326,
},
["Raue bronzene Schultern"] = {
3328,
},
["Kreatur - Froschgestalt"] = {
3329,
},
["Bronzene Stiefel mit Versilberung"] = {
3331,
},
["Bronzene Stulpen mit Versilberung"] = {
3333,
},
["Schwerer Schleifstein"] = {
3337,
3348,
},
["Fluch des Auges"] = {
3360,
10651,
10653,
1308704,
1308705,
1308707,
},
["Attrappe NSC Beschwören"] = {
3361,
},
["Öffnen"] = {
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
["Trank 'Stärke II'"] = {
3369,
},
["Eberangriff"] = {
3385,
25999,
},
["Speere"] = {
3386,
15990,
},
["Tödliches Egelgift"] = {
3388,
},
["Zauberschutz des Auges"] = {
3389,
},
["Helculars Brut"] = {
3390,
},
["Hauen"] = {
3391,
1290533,
3417,
8876,
12787,
369079,
},
["Fleisch verzehren"] = {
3393,
3394,
4279,
4280,
4750,
},
["Verkrüppelndes Gift"] = {
3420,
},
["Kochgeselle"] = {
3412,
},
["Satanskreatur-Furor"] = {
3416,
},
["Verkrüppelndes Gift II"] = {
3421,
},
["Besudelungsgeheul"] = {
3424,
},
["Fleischfressende Würmer beschwören"] = {
3428,
},
["MACESTAFFSPECIAL (DND)"] = {
3440,
},
["Geringer Unsichtbarkeitstrank"] = {
3448,
},
["Manatrank"] = {
3452,
},
["Rezept: Mächtiges Trollblutelixier"] = {
3456,
},
["Alchimieexperte"] = {
3465,
},
["Felstrom-Auferstehung"] = {
3488,
},
["Rasende Wut"] = {
3490,
},
["Großes bronzenes Messer"] = {
3491,
},
["Faultier beschwören"] = {
3499,
},
["Grüne Eisenarmschienen"] = {
3501,
},
["Grüner Eisenhelm"] = {
3502,
},
["Grüne Eisengamaschen"] = {
3506,
},
["Grüne Eisenhalsberge"] = {
3508,
},
["Faultier - Passiv"] = {
3509,
},
["Faultier"] = {
3510,
},
["Schlamm - Passiv"] = {
3512,
},
["Schlamm"] = {
3514,
},
["Schlamm beschwören"] = {
3527,
},
["Malathroms Diener"] = {
3537,
},
["Schmiedekunstexperte"] = {
3539,
},
["Wütende Erinnerungen"] = {
3547,
},
["Schädelkracher"] = {
3551,
15621,
1318182,
},
["Teleportieren: Ironforge"] = {
27597,
},
["Teleportieren: Undercity"] = {
3577,
27598,
},
["Expertenbergbau"] = {
3568,
},
["Stahl verhütten"] = {
3569,
},
["Expertenkräuterkunde"] = {
3571,
},
["Felshaut"] = {
3574,
8314,
447892,
},
["Fackelexplosion"] = {
3582,
},
["Ohrenbetäubendes Kreischen"] = {
447589,
},
["Gesundheit II"] = {
16884,
},
["Ablenkender Schmerz"] = {
3603,
},
["Sehnenriss"] = {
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
["Ferngesteuerten Golem beschwören"] = {
3605,
},
["Angreifen"] = {
6603,
7389,
8386,
88163,
},
["Lähmendes Gift"] = {
3609,
},
["Diener von Morganth"] = {
3611,
},
["Tier der Bloodscalp"] = {
3612,
},
["Gift Proc"] = {
3616,
7276,
11919,
11959,
13299,
},
["Stiller Selbstmord"] = {
3617,
},
["Selbstbetäubung"] = {
3618,
24883,
25900,
31248,
1270585,
1284384,
},
["Tier der Skullsplitter"] = {
3621,
},
["Wildtierwut III"] = {
3630,
},
["Kristallblick"] = {
3635,
},
["Kristallener Schlummer"] = {
3636,
},
["Verbessertes Blocken III"] = {
3637,
},
["Mit Köpfen sprechen"] = {
3644,
},
["Matsch schleudern"] = {
3650,
},
["Schild der Reflektion"] = {
3651,
},
["Geist der Vergangenheit"] = {
3653,
},
["Schildwache beschwören"] = {
3655,
},
["Zauberwache beschwören"] = {
3657,
},
["Theurgiker beschwören"] = {
3658,
},
["Magierblick"] = {
3659,
},
["Seelenedelstein herstellen"] = {
3660,
},
["Gesprungener Stein"] = {
3671,
},
["Bröselnder Stein"] = {
3672,
},
["Zu Geröll zerkleinert"] = {
3673,
},
["Schwarzer Pfeil"] = {
20734,
},
["Dunkles Ritual"] = {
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
["Dunkles Ritual II"] = {
3715,
},
["Qual"] = {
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
["Syndikatsbombe werfen"] = {
3720,
},
["Altar der Gezeiten-Teleporter"] = {
3721,
},
["Schreckgespenst des Syndikats beschwören"] = {
3722,
},
["Abbild initiieren"] = {
3730,
},
["Dämonenatem"] = {
3733,
},
["Heiligkeitswiderstand"] = {
3741,
4540,
4541,
4542,
4543,
4544,
4545,
4546,
},
["Handgenähter Ledergürtel"] = {
3753,
},
["Leinentasche"] = {
3755,
},
["Geprägte Lederhandschuhe"] = {
3756,
},
["Wolltasche"] = {
3757,
3785,
},
["Geprägte Lederhose"] = {
3759,
3786,
},
["Umhang des Hügelwächters"] = {
3760,
3787,
},
["Feine Ledertunika"] = {
3761,
},
["Feiner Ledergürtel"] = {
3763,
},
["Lederhandschuhe des Hügelwächters"] = {
3764,
},
["Dunkler Ledergürtel"] = {
3766,
},
["Schultern des Hügelwächters"] = {
3768,
},
["Gekräftigte Lederhandschuhe"] = {
3770,
},
["Grüner Ledergürtel"] = {
3774,
},
["Grüne Lederarmschienen"] = {
3776,
},
["Lederverarbeitungsexperte"] = {
3812,
},
["Kleines Seidenpack"] = {
3813,
},
["Giftwolke"] = {
1291274,
28240,
1291313,
},
["Geschmeidiger leichter Balg"] = {
3816,
3821,
},
["Geschmeidiger mittlerer Balg"] = {
3817,
3819,
},
["Geschmeidiger schwerer Balg"] = {
3818,
3820,
},
["Näherungsbombe werfen"] = {
3823,
},
["Zauberschutz von Laze"] = {
3827,
},
["Seidenstoffballen"] = {
3839,
},
["Schwere Leinenhandschuhe"] = {
3840,
},
["Grüne Leinenarmschienen"] = {
3841,
},
["Handgenähte Leinenkniehosen"] = {
3842,
},
["Schwere Wollhandschuhe"] = {
3843,
},
["Leinenschuhe mit weichen Sohlen"] = {
3845,
},
["Doppeltgenähte Wollschultern"] = {
3848,
},
["Schwere Wollhose"] = {
3850,
},
["Handschuhe der Meditation"] = {
3852,
},
["Azurblaue Seidenhandschuhe"] = {
8838,
},
["Spinnenseidenstiefel"] = {
3855,
},
["Azurblaue Seidenweste"] = {
3859,
},
["Langer Seidenumhang"] = {
3861,
439094,
439095,
},
["Magiestoffballen"] = {
3865,
},
["Modisches rotes Hemd"] = {
3866,
},
["Formelles weißes Hemd"] = {
3871,
},
["Muster: Schattenkapuze"] = {
3900,
},
["Muster: Spinnengürtel"] = {
3903,
},
["Schneiderei"] = {
3908,
3909,
3910,
12180,
1240953,
1240964,
1240976,
1240988,
},
["Lehrlingsschneiderei"] = {
3911,
},
["Gesellenschneiderei"] = {
3912,
},
["Expertenschneiderei"] = {
3913,
},
["Braune Leinenhose"] = {
3914,
},
["Braunes Leinenhemd"] = {
3915,
},
["Raues Sprengpulver"] = {
3918,
},
["Raues Dynamit"] = {
3919,
},
["Gefertigtes leichtes Geschoss"] = {
3920,
},
["Ausgedientes robustes Geschoss"] = {
3921,
},
["Eine Hand voll Kupferbolzen"] = {
3922,
},
["Raue Kupferbombe"] = {
3923,
},
["Kupferrohr"] = {
3924,
},
["Raues Schießeisen"] = {
3925,
},
["Kupfermodulator"] = {
3926,
},
["Grobes Sprengpulver"] = {
3929,
},
["Gefertigtes schweres Geschoss"] = {
3930,
},
["Grobes Dynamit"] = {
3931,
3994,
},
["Zielattrappe"] = {
3932,
3995,
},
["Fliegerbrille"] = {
3934,
},
["Tödliche Donnerbüchse"] = {
3936,
},
["Große Kupferbombe"] = {
3937,
},
["Bronzeröhre"] = {
3938,
4000,
},
["Kleine Bronzebombe"] = {
3941,
},
["Surrendes bronzenes Dingsda"] = {
3942,
},
["Schweres Sprengpulver"] = {
3945,
},
["Schweres Dynamit"] = {
3946,
},
["Gefertigtes robustes Geschoss"] = {
3947,
},
["Versilberte Schrotflinte"] = {
3949,
},
["Große Bronzebombe"] = {
3950,
},
["Schwacher Rekombobulator"] = {
4011,
},
["Bronzegerüst"] = {
3953,
},
["Explodierendes Schaf"] = {
3955,
8209,
},
["Schutzbrille mit grünen Gläsern"] = {
3956,
},
["Eisenstrebe"] = {
3958,
},
["Diskombobulatorstrahl"] = {
11595,
},
["Gyrochronatom"] = {
3961,
},
["Eisengranate"] = {
3962,
},
["Kompaktes Ernteschnitterset"] = {
3963,
},
["Ausgedientes BKP-Geschoss \"Einschlag\""] = {
3964,
},
["Hochentwickelte Zielattrappe"] = {
3965,
4049,
},
["Große Eisenbombe"] = {
3967,
},
["Goblin-Landmine"] = {
10837,
21688,
},
["Mechanischer Drachling"] = {
23051,
},
["Silberkontakt"] = {
3973,
},
["Kunstloses Zielfernrohr"] = {
3977,
},
["Standardzielfernrohr"] = {
3978,
},
["Ingenieurskunst"] = {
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
["Ingenieurslehrling"] = {
4039,
},
["Ingenieursgeselle"] = {
4040,
},
["Ingenieursexperte"] = {
4041,
},
["Detonation"] = {
1231292,
},
["Zielattrappe Passiv"] = {
4044,
},
["Zielattrappe Effekt"] = {
4045,
},
["Hochentwickelte Zielattrappe Passiv"] = {
4048,
},
["Explodierendes Schaf - Passiv"] = {
4051,
},
["Explosives Schaf beschwören"] = {
4052,
},
["Transformation umkehren"] = {
4058,
},
["Transformation des Schattenmagiers der Arguswacht"] = {
4063,
},
["Wächter"] = {
4070,
10342,
},
["Kompakter Ernteschnitter"] = {
7979,
},
["Verbergen"] = {
6920,
},
["Entrinnen"] = {
4086,
5277,
5941,
5942,
5943,
15087,
},
["Fluch der Gebrechlichkeit"] = {
4089,
},
["Hochentwickelte Zielattrappe Spawneffekt"] = {
4092,
},
["Rekonstruktion"] = {
4093,
},
["Wütender Biss"] = {
4101,
4731,
},
["Aufspießen"] = {
4102,
4733,
417145,
431446,
446699,
},
["Flug des Wanderfalken"] = {
4104,
4736,
},
["Schneller Galopp"] = {
4105,
4766,
6017,
},
["Harte Schale"] = {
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
["Beule"] = {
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
["Beuteschmaus"] = {
4142,
4143,
4768,
},
["Spinnengift"] = {
4144,
4425,
},
["Wütendes Geheul"] = {
4146,
4147,
4815,
},
["Knurren der Seelenstärke"] = {
4148,
4715,
},
["Haut verfestigen"] = {
4149,
4734,
},
["Augenhacker"] = {
4150,
4317,
4737,
},
["Arglist des Raptors"] = {
4153,
},
["Wildheit"] = {
4154,
4740,
16934,
19598,
456339,
},
["Festes Kneifen"] = {
4159,
4746,
},
["Schnelles Schnappen"] = {
4160,
4161,
4748,
},
["Fels werfen"] = {
4164,
4775,
4776,
},
["Fels werfen II"] = {
4165,
},
["Verwundbar"] = {
4166,
4769,
470495,
},
["Gespinst II"] = {
4168,
},
["Gespinst III"] = {
4169,
},
["Katzenhafte Beweglichkeit"] = {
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
["Große Ausdauer"] = {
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
13639,
13827,
},
["Mächtige Intelligenz"] = {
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
["Heilsprache"] = {
4807,
4808,
},
["Unbeugsamer Wille"] = {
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
["Gebrüll der Seelenstärke"] = {
4238,
4732,
},
["Entscheidende Wunde"] = {
4240,
4241,
4735,
},
["Belästigen"] = {
4242,
4243,
5998,
23162,
23163,
23164,
23165,
23166,
23167,
},
["Offene Wunde"] = {
4244,
4245,
4741,
6000,
1230102,
},
["Zangengriff"] = {
4246,
4747,
},
["Körperliche Leistungsfähigkeit"] = {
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
["Mentale Schärfe"] = {
4263,
4264,
4265,
4266,
4267,
4268,
4269,
4270,
},
["Schnelligkeit"] = {
4281,
4777,
20582,
},
["Stampfen"] = {
4282,
4283,
4767,
12612,
25056,
27993,
1228295,
1244416,
1287234,
},
["Sehnenschnitt"] = {
4284,
4285,
4770,
},
["Giftspucke"] = {
4804,
},
["Axtbeherrschung"] = {
4289,
4290,
},
["Streitkolbenbeherrschung"] = {
4293,
4294,
},
["Dolchbeherrschung"] = {
4297,
4298,
},
["Schwertgeschick"] = {
4301,
4302,
4303,
4304,
4305,
4306,
},
["Axtgeschick"] = {
4307,
4308,
4309,
},
["Schreiter-Gegenwart"] = {
4312,
4814,
},
["Tollwütiges Maul"] = {
4315,
4316,
4816,
},
["Azurachat verzaubern"] = {
4319,
},
["Stasis-Test"] = {
4321,
},
["Streitkolbengeschick"] = {
4328,
4329,
4330,
},
["Axt-Spezialisierung"] = {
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
["Schwert-Spezialisierung"] = {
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
["Streitkolben-Spezialisierung"] = {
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
["Dolch-Spezialisierung"] = {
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
["2H-Axtbeherrschung"] = {
4398,
4400,
},
["2H-Streitkolbenbeherrschung"] = {
4402,
4405,
},
["2H-Schwertbeherrschung"] = {
4406,
4408,
},
["Stabbeherrschung"] = {
4410,
4412,
},
["2H-Axtgeschick"] = {
4414,
4416,
4417,
},
["2H-Schwertmacht"] = {
4418,
4420,
4421,
4423,
},
["2H-Streitkolbengeschick"] = {
4426,
4428,
4429,
},
["Nahkampfgeschick"] = {
4433,
4435,
4437,
},
["2H-Axt-Spezialisierung"] = {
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
["2H-Schwert-Spezialisierung"] = {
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
["2H-Streitkolben-Spezialisierung"] = {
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
["Stab-Spezialisierung"] = {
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
["Zielattrappe Spawneffekt"] = {
4507,
},
["Phasenverschiebung"] = {
4511,
4630,
8611,
8612,
461637,
469605,
},
["Weiter Rundschlag"] = {
4520,
},
["Dämonischer Feuerbrand"] = {
4524,
},
["Dämonischer Feuerbrand - Passiv"] = {
4525,
},
["Massenbannung"] = {
4526,
},
["Stärke des Alters"] = {
4539,
},
["Schattenwiderstand"] = {
4550,
4572,
4573,
4574,
4575,
4576,
4577,
4578,
4625,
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
["Beast Slayer (OLD)"] = {
4637,
},
["Dämonentöter"] = {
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
["Drachentöter"] = {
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
["Elementartöter"] = {
4678,
4680,
4681,
4683,
4684,
4685,
22836,
24991,
462746,
},
["Elemental Slayer (OLD)"] = {
4687,
4688,
},
["Riesentöter"] = {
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
["Untotentöter"] = {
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
["Blitzartige Reflexe"] = {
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
["Feuervorliebe"] = {
4788,
4790,
5842,
5843,
},
["Naturaffinität"] = {
4792,
4794,
5819,
5822,
5826,
},
["Frostvorliebe"] = {
4796,
4798,
5872,
5873,
},
["Teleport"] = {
4801,
8195,
20449,
29216,
29273,
449162,
449165,
},
["Ablenkende Spucke"] = {
4805,
4806,
},
["(Old) Magic Focus"] = {
4811,
},
["Feuer-Spezialisierung"] = {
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
["Natur-Spezialisierung"] = {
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
["Frost-Spezialisierung"] = {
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
["Schatten-Spezialisierung"] = {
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
["Bogenbeherrschung"] = {
4896,
4897,
},
["Schusswaffenbeherrschung"] = {
4900,
4902,
},
["Wurfwaffenbeherrschung"] = {
4904,
4907,
},
["Wurfwaffengeschick"] = {
4909,
},
["Wurfwaffengeschick II"] = {
4913,
},
["Wurfwaffengeschick III"] = {
4914,
},
["Bogenmacht"] = {
4915,
4917,
4918,
4920,
},
["Schusswaffenmacht"] = {
4921,
4922,
4923,
4924,
},
["Schäumenden Verbannten beschwören"] = {
4928,
},
["Brennenden Verbannten beschwören"] = {
4929,
},
["Donnernden Verbannten beschwören"] = {
4930,
},
["Rumpelnden Verbannten beschwören"] = {
4931,
},
["Zauberschutz von Myzrael"] = {
4932,
},
["Prismagestalt: Feuer"] = {
4933,
},
["Prismagestalt: Erde"] = {
4934,
},
["Prismagestalt: Wasser"] = {
4935,
},
["Prismagestalt: Donner"] = {
4936,
},
["Prismatischen Verbannten beschwören"] = {
4937,
10388,
},
["Myzrael-Erdbeben"] = {
4938,
},
["Gezähmten Wolf beschwören"] = {
4946,
},
["Magietrauma"] = {
4947,
},
["Helculars Marionetten beschwören"] = {
4950,
},
["Helculars Marionetten - Passiv"] = {
4951,
},
["Helculars Zauberschutz"] = {
4952,
},
["Steinfaust"] = {
4955,
},
["Umschließende Gespinste"] = {
4962,
},
["Aus der Erde ziehen"] = {
4970,
},
["Heilungszauberschutz"] = {
4971,
5605,
6274,
11899,
438335,
},
["Heilungszauberschutz V - Passiv"] = {
4972,
11901,
},
["Welkberührung"] = {
11441,
12947,
},
["Füllen"] = {
9582,
},
["Schneller Flammenzauberschutz"] = {
4979,
},
["Schneller Frostzauberschutz"] = {
4980,
},
["Säuberungstotem herstellen"] = {
4983,
},
["Hammertoes Opfer"] = {
4984,
},
["Hammertoes Geist beschwören"] = {
4985,
},
["Ungesehen"] = {
4986,
},
["Reinigung des Glaubens"] = {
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
["Lotwils Beschwörung"] = {
5001,
},
["Lotwils Beschwörung abgeschlossen"] = {
5002,
},
["Gigantisieren"] = {
5003,
},
["Zauberstäbe"] = {
5009,
1303011,
},
["Armbrüste"] = {
5011,
1303010,
},
["Rhinags Gift"] = {
5012,
},
["Aura der Heilung"] = {
5016,
},
["Rutengangtrance"] = {
5017,
364156,
},
["Schießen"] = {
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
28317,
1213272,
1250266,
1272941,
1306284,
1316579,
1323246,
},
["Wasser der Seher herstellen"] = {
5026,
},
["Störung"] = {
1240830,
},
["Schwaches Skorpiongift"] = {
5104,
5399,
},
["Kristallblitzstrahl"] = {
5106,
},
["Lebendige Flamme beschwören"] = {
5110,
},
["Lebendige Flamme - Passiv"] = {
5111,
},
["Aufspüren der Wildtiere"] = {
5119,
10227,
},
["Untotenfährtenleser"] = {
5120,
},
["Riesenfährtenleser"] = {
5121,
},
["Dämonenfährtenleser"] = {
5122,
},
["Drachenfährtenleser"] = {
5123,
1234593,
},
["Elementarfährtenleser"] = {
5124,
},
["Interrupt (PT)"] = {
5133,
},
["Blitzstrahlbombe"] = {
29419,
},
["Detonieren"] = {
1269507,
},
["Sneed hinauswerfen"] = {
5141,
},
["Trogggestalt"] = {
5142,
},
["Arkane Geschosse"] = {
25979,
},
["Wildtierausbildung"] = {
5149,
5300,
},
["Selbstexplosion"] = {
5162,
459178,
462379,
1250053,
},
["Niederschlagen"] = {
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
["Verkleiden"] = {
5170,
5670,
5671,
},
["Zerhäckseln"] = {
5171,
6434,
6774,
},
["Blutsegelbukaniergefährte"] = {
5172,
},
["Zorn"] = {
8906,
429248,
},
["Heilende Berührung"] = {
8904,
28719,
28742,
},
["Wirbelsturm"] = {
5197,
5199,
1286042,
1289914,
},
["Van Cleefs Verbündete"] = {
5200,
},
["MHTest01"] = {
5202,
},
["Test - Warrior 40"] = {
5205,
},
["Samen pflanzen"] = {
1282389,
1282731,
1282732,
1282734,
},
["Herausforderndes Gebrüll"] = {
5209,
},
["Hieb"] = {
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
["Bärenumarmung"] = {
5214,
},
["Schleichen"] = {
5215,
6783,
7104,
7939,
8152,
8218,
9913,
11013,
22766,
24450,
24451,
24452,
24453,
24454,
24455,
1256991,
1264489,
},
["Tigerfuror"] = {
5217,
417045,
1289238,
1312152,
},
["Rasender Capo der Gemeine"] = {
5220,
},
["Totstellen"] = {
5224,
5384,
19822,
1225492,
1261698,
1261707,
},
["Humanoide aufspüren"] = {
5225,
19883,
},
["Unterwasseratmung"] = {
5227,
},
["Riposte"] = {
5237,
6187,
6569,
14251,
},
["Zauberbruch"] = {
5239,
5241,
},
["Schlachtruf"] = {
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
1233293,
},
["Drohruf"] = {
5246,
19134,
20511,
29544,
1213465,
1270811,
},
["Innere Wut"] = {
5248,
11562,
11563,
},
["Ruf der Miliz von Stromgarde"] = {
5250,
},
["Ruf der Miliz von Stromgarde, Eeffekt"] = {
5251,
},
["Explosion"] = {
5255,
12158,
12159,
13259,
},
["Klauendeckung"] = {
5256,
5398,
},
["Disarm (TEST)"] = {
5259,
},
["Distract (TEST)"] = {
5260,
},
["Fanatische Klinge"] = {
5262,
},
["Defensive State (DND)"] = {
5301,
13358,
16092,
},
["Verteidigungsstatus"] = {
5302,
},
["Hinrichten"] = {
5308,
7160,
20647,
20658,
20660,
20661,
20662,
26651,
},
["Sternenexplosion"] = {
5334,
},
["Dicke Haut"] = {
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
["Verbessertes Richturteil des Lichts"] = {
5373,
23564,
},
["Handschnappen"] = {
5376,
5377,
5383,
},
["Totem des heilenden Flusses"] = {
5396,
},
["Todeskapsel"] = {
5395,
5397,
},
["Gazban transformieren"] = {
5402,
},
["Gazban-Wassergestalt"] = {
5404,
},
["Mana auffüllen II"] = {
5406,
},
["Quest - Sergra Darkthorn - Zauber"] = {
5408,
5409,
},
["Baumgestalt (Passiv) 2"] = {
5420,
},
["Aufschlitzen"] = {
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
["Klauengriff"] = {
5424,
},
["Schneller Seitschritt"] = {
5426,
},
["2H-Schwertgeschick"] = {
5454,
5455,
5456,
},
["2H-Axtmacht"] = {
5466,
5467,
5468,
},
["Rüstung spalten"] = {
5480,
5508,
},
["Schwertmacht"] = {
5481,
5482,
5483,
},
["Bärengestalt"] = {
5487,
5488,
19179,
1289546,
1294092,
},
["Untote spüren"] = {
5503,
},
["Wasser herbeizaubern"] = {
10141,
10142,
10143,
},
["Axtmacht"] = {
5509,
5510,
5511,
},
["Phiole füllen"] = {
5512,
},
["Rohheit"] = {
5515,
},
["2H-Streitkolbenmacht"] = {
5527,
5528,
5529,
},
["Streitkolbenmacht"] = {
5545,
5546,
5547,
5555,
},
["Morastiger Matsch"] = {
5567,
},
["Trampeln"] = {
5568,
15550,
464279,
1240687,
1262926,
},
["Script Test"] = {
5581,
},
["Instinkt-Einblick"] = {
5583,
},
["Dolchmacht"] = {
5585,
5586,
5587,
5595,
},
["Schwere Wunde"] = {
5597,
5598,
},
["Heil-Aura"] = {
5607,
6275,
11900,
15870,
},
["Heilungszauberschutz - Passiv"] = {
5608,
},
["Kraft auswählen"] = {
5610,
},
["Schusswaffen-Spezialisierung"] = {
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
["Aura der Weisheit"] = {
5644,
5647,
7326,
10276,
},
["Betäubender Schlag"] = {
5648,
5649,
5726,
5727,
},
["Bogling - Passiv"] = {
5667,
},
["Arbeiterverkleidung"] = {
5668,
},
["Peon-Verkleidung"] = {
5669,
},
["Totem der Manaquelle"] = {
5678,
},
["Manaquell"] = {
1255259,
},
["Fackelbrand"] = {
5680,
},
["Charge (TEST)"] = {
5696,
},
["Betäubender Stoß"] = {
5703,
},
["Lebenssteinregeneration"] = {
5707,
},
["Sturzflug"] = {
5708,
18144,
23145,
23146,
23147,
23148,
23149,
23150,
23919,
462374,
},
["Stabmacht"] = {
5715,
5716,
5717,
},
["Gesundheitsstein"] = {
1326057,
},
["Verkrüppelnder Fluch"] = {
5738,
},
["Bogen-Spezialisierung"] = {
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
["Armbrustbeherrschung"] = {
5757,
5758,
},
["Gedankenbenebelndes Gift"] = {
5763,
},
["Bedrohliches Knurren"] = {
5781,
},
["Teufelsross beschwören' lehren"] = {
5785,
},
["Schildverteidigung"] = {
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
["Steinhaut"] = {
5810,
28995,
1251657,
},
["Steinhaut - Passiv"] = {
5811,
},
["Naturmacht"] = {
5812,
5813,
5814,
5815,
},
["Naturfokus"] = {
5816,
5817,
5818,
17063,
},
["Feuerfokus"] = {
5834,
5837,
5838,
},
["Feuermacht"] = {
5835,
5839,
5840,
5841,
},
["Frostfokus"] = {
5865,
5867,
5868,
11068,
},
["Frostmacht"] = {
5866,
5869,
5870,
5871,
},
["Dunkelküstenfrenzy"] = {
5888,
},
["Schattenmacht"] = {
5896,
5898,
5899,
5900,
},
["Wahnsinnig"] = {
5915,
425218,
},
["Schattenpirscher-Verstohlenheit"] = {
5916,
},
["Schattenpirscher-Stich"] = {
5918,
},
["Heilige Kraft"] = {
5923,
1226461,
},
["Heiliger Fokus"] = {
5927,
5928,
5929,
},
["Geschickter Hieb"] = {
5934,
},
["Tückische Klinge"] = {
5938,
424799,
424800,
},
["Evade (OLD)"] = {
5944,
},
["Wurfwaffen-Spezialisierung"] = {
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
["Geistersäbler beschwören"] = {
5968,
},
["Armbrust-Spezialisierung"] = {
5969,
5973,
5974,
5975,
5976,
5977,
5979,
},
["Armbrustmacht"] = {
5970,
5971,
5972,
},
["rf"] = {
5978,
},
["Rüstung durchstechen"] = {
6016,
1291730,
11791,
12097,
1288908,
1310195,
},
["Zauberstab-Spezialisierung"] = {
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
["Zauberstabmacht"] = {
6094,
6097,
6098,
},
["Zauberstabbeherrschung"] = {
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
["Bohrer der Vekniss beschwören"] = {
6122,
},
["Eagle Eye (PT)"] = {
6145,
},
["INVIS Only OFF"] = {
6147,
},
["Schnelle Schüsse"] = {
6150,
},
["Heimlich"] = {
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
["Aufmerksam"] = {
6164,
6170,
6171,
6172,
6173,
7212,
},
["Demoralisierungsruf"] = {
6190,
11554,
11555,
11556,
13730,
23511,
27579,
},
["Schlangenflaumnatter"] = {
6195,
},
["Schließen"] = {
6233,
6246,
21652,
},
["Verbrennung"] = {
18459,
},
["Irrwisch beschwören"] = {
6235,
424378,
},
["Mondpirschergestalt"] = {
6236,
},
["Mit Tieren sprechen"] = {
6238,
1264118,
},
["Schlangenflaumnatter - Passiv"] = {
6243,
},
["Ziel zwingen - Grüßen"] = {
6245,
},
["Kanone abfeuern"] = {
24731,
},
["Rückhand"] = {
6253,
6753,
8208,
12461,
18103,
},
["Fackelwurf"] = {
14292,
},
["Kodostampfen"] = {
6266,
},
["Sturmattacke"] = {
6268,
8260,
},
["Schlangensäuberung"] = {
6270,
},
["Naralex' Erweckung"] = {
6271,
8136,
},
["Eye of Yesmur (PT)"] = {
6272,
},
["Ziel zwingen - Reden"] = {
6273,
},
["Heilungszauberschutz IV - Passiv"] = {
6276,
},
["Bind Sight (PT)"] = {
6277,
},
["Tier-Widerstandskraft"] = {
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
["Rhahk'Zor-Zerschmettern"] = {
6304,
},
["Blutpakt"] = {
7871,
7872,
7873,
11768,
11769,
},
["Tieraggression"] = {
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
["Manafutter"] = {
6327,
},
["Tiererholung"] = {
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
["Furchtzauberschutz"] = {
459699,
},
["Rückkopplung"] = {
19345,
459703,
},
["[PH] Teleport to Menethil Harbor"] = {
6348,
},
["[PH] Teleport to Auberdine"] = {
6349,
},
["Giftbann"] = {
6354,
},
["Krankheitsflasche trinken"] = {
6355,
},
["Zauber-Immunität"] = {
6356,
6357,
},
["Verführung"] = {
6359,
},
["Besänftigender Kuss"] = {
6362,
7879,
11786,
11787,
},
["Verblasst"] = {
6408,
},
["Skorpidgift"] = {
24584,
24588,
24589,
24641,
},
["Ashcrombes Öffner"] = {
6421,
},
["Self Visual - Sleep 30s (DND)"] = {
6431,
},
["Smite-Stampfen"] = {
6432,
},
["Behände Reflexe III"] = {
6433,
},
["Smite-Schmettern"] = {
6435,
},
["Smites Hammer"] = {
6436,
},
["Smites Beidhändigkeit - Passiv"] = {
6440,
},
["Explosive Muschelschalen"] = {
6441,
},
["Tier-Widerstand"] = {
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
["Verschnörkeltes Handfernrohr"] = {
6458,
},
["Befriedet"] = {
6462,
7056,
},
["Rostige Truhe beschwören"] = {
6464,
},
["Vorratskiste"] = {
6465,
},
["Axtwurf"] = {
6466,
},
["Unbewaffneter Holzfäller"] = {
6467,
},
["Berserkerwut des Skelettminenarbeiters"] = {
6468,
},
["Winziger Bronzeschlüssel"] = {
6470,
},
["Winziger Eisenschlüssel"] = {
6471,
},
["Wolf der Grimmhauer"] = {
6479,
1213466,
},
["[PH] Teleport to Felwood"] = {
6483,
},
["[PH] Teleport to Balthule"] = {
6484,
},
["Sarilus' Elementare - Passiv"] = {
6488,
},
["Sarilus' Elementare"] = {
6490,
},
["Sarilus füttern"] = {
6497,
},
["Sarilus füttern - Passiv"] = {
6498,
},
["Gekochte Muscheln"] = {
6499,
},
["Scharfe Muscheln nach Goblin-Art"] = {
6500,
},
["Kampfschrei"] = {
6507,
},
["Blendungspulver"] = {
6510,
},
["Gift widerstehen"] = {
6513,
},
["Scharfe Waffe +2"] = {
6514,
},
["Scharfe Waffe +3"] = {
6515,
},
["Scharfe Waffe +5"] = {
6516,
},
["Perlengriffdolch"] = {
6517,
},
["Perlenschnallenumhang"] = {
6521,
},
["Bebende Erde"] = {
6524,
},
["Quest - Bild reinigen"] = {
6528,
},
["Schmutz schleudern"] = {
6530,
},
["Netz"] = {
6533,
1283364,
12024,
1303136,
},
["Blitzschlagwolke"] = {
434236,
},
["Kluftmoosmatriarchin beschwören"] = {
6536,
},
["Ruf des Waldes"] = {
6537,
},
["Falle graben"] = {
6538,
6539,
},
["Gezielter Sprung"] = {
6545,
},
["Zuschlagen"] = {
6552,
6554,
12555,
15615,
19639,
19640,
},
["Schwächungszauber"] = {
364350,
},
["Entscheidungsschlag"] = {
6563,
455987,
455989,
457191,
457612,
461330,
},
["Wilder Draufschlag"] = {
6565,
6567,
},
["Zerreißen"] = {
6571,
},
["Rache"] = {
6572,
6574,
7379,
11600,
11601,
12170,
16909,
19130,
20049,
20050,
28844,
426195,
426469,
1231201,
},
["Einschüchterndes Knurren"] = {
6576,
6577,
},
["Knöchel durchstechen"] = {
6580,
6581,
6582,
},
["Silithidenkrabblerei"] = {
6587,
},
["Silithidenlarve beschwören"] = {
6588,
},
["Silithidenschwarm"] = {
6589,
10722,
},
["Silithidenschwarm - Passiv"] = {
6590,
},
["Haltung Wut (+3)"] = {
6591,
},
["Haltung Wut (+5 Def)"] = {
6592,
},
["Haltung Wut (+5 Off)"] = {
6593,
},
["Haltung Wut (+5)"] = {
6594,
},
["Savannenjunges"] = {
6598,
},
["Salzwüstenrennwagentempo"] = {
6600,
},
["Salzwüstenrennwagentempo langsam"] = {
6601,
},
["Salzwüstenrennwagentempo normal"] = {
6602,
},
["Self Visual - Sleep Until Cancelled  (DND)"] = {
6606,
},
["Peitsche"] = {
6607,
25852,
},
["Abgelegte Waffe"] = {
6608,
23365,
25057,
25655,
},
["Wut"] = {
16789,
1231242,
},
["Kluftmoosbaby beschwören"] = {
6629,
},
["Entschwindende Verstohlenheit"] = {
6634,
6718,
},
["Schlingengift"] = {
6645,
},
["Ziel zwingen - Bogen"] = {
6655,
},
["Schlangenboten beschwören"] = {
6657,
},
["Barbarischer Harnisch"] = {
6661,
},
["Überlebensinstinkt"] = {
6664,
6666,
6669,
},
["Rolle herstellen"] = {
6671,
},
["Toxinverpestung"] = {
6672,
},
["Schwarmruf der Silithiden"] = {
6677,
},
["Immunität: Krankheit"] = {
6681,
},
["Geringe Hexerrobe"] = {
6690,
},
["Dimensionsportal"] = {
6700,
},
["Orientierung"] = {
6711,
19559,
},
["Test des Glaubens"] = {
6714,
6716,
},
["[PH] Teleport to Theramore"] = {
6719,
},
["Stille"] = {
1224125,
1324551,
},
["Brut identifizieren"] = {
6741,
},
["Kampfrausch"] = {
1245940,
1325968,
},
["Test-Combo"] = {
6747,
},
["Test-Beenden"] = {
6748,
},
["Weiter Prankenhieb"] = {
6749,
},
["Weiter Prankenhieb - Passiv"] = {
6750,
},
["Schwaches Gift Proc"] = {
6752,
},
["Ohrfeigen!"] = {
6754,
},
["Witz erzählen"] = {
6755,
},
["Create House (TEST)"] = {
6757,
},
["Partylaune"] = {
6759,
},
["Test der Lehre"] = {
6766,
},
["Zermalmen"] = {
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
["Überzieher der Distelfelle"] = {
6813,
},
["Verderbte Stärke"] = {
6816,
},
["Verderbte Beweglichkeit"] = {
6817,
},
["Verderbte Intelligenz"] = {
6818,
},
["Verderbte Ausdauer"] = {
6819,
23244,
},
["Verderbte Beweglichkeit - Passiv"] = {
6820,
},
["Verderbte Stärke - Passiv"] = {
6821,
},
["Passive verderbte Ausdauer"] = {
6822,
23245,
},
["Verderbte Intelligenz - Passiv"] = {
6823,
},
["Self Visual - Stun 10s (DND)"] = {
6844,
},
["Steinkraft"] = {
6864,
},
["Knolle herstellen"] = {
6900,
},
["Krazeks Arznei"] = {
6903,
},
["Illusionären Nachtmahr beschwören"] = {
6905,
},
["Naturgewalt"] = {
1281765,
1281782,
1319550,
},
["Schattenhornaufladung"] = {
6921,
},
["Knurren der Seelenstärke Proc"] = {
6923,
},
["Verwandlung entfernen"] = {
6924,
},
["Gabe von Xavian"] = {
6925,
},
["Schattenpirscher-Streich"] = {
6927,
462586,
},
["Nalpak (TEST)"] = {
6954,
},
["Gnomen-Wagen-Kamera"] = {
6955,
},
["Blutegel"] = {
11015,
11898,
22644,
437715,
},
["Niederschlagen Proc"] = {
6961,
7095,
},
["Benutz mich"] = {
6962,
},
["Wildtierbezauberung"] = {
6973,
},
["Fintenstoß"] = {
6995,
},
["Explosivschuss"] = {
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
["Steingestalt"] = {
7020,
20594,
},
["Goblin-Wagen-Kamera"] = {
7022,
},
["Charm+ (TEST)"] = {
7033,
},
["Goblin-Rennwagen-Jubel"] = {
7035,
},
["Gnomen-Rennwagen-Jubel"] = {
7036,
},
["Spukgeist beschwören"] = {
7067,
},
["Tervoshs Diener beschwören"] = {
7076,
},
["Einfacher Teleporter"] = {
7077,
7141,
12980,
},
["Einfacher Gruppen-Teleporter"] = {
7078,
7143,
},
["Einfacher Teleporter - Andere"] = {
7079,
},
["Einsperren"] = {
16045,
16068,
},
["Stacheleberkanalisierung"] = {
7083,
},
["Wagen beschädigen"] = {
7084,
},
["Einschüchterung"] = {
24394,
1324494,
},
["Attrappenschuss"] = {
7105,
8682,
},
["Blutzapfer"] = {
28470,
},
["Handgenähte Lederweste"] = {
7126,
},
["Illusion - Passiv"] = {
7131,
},
["Werwolfirrbild beschwören"] = {
7132,
},
["Dunkle Lederhose"] = {
7135,
},
["Schattenaufladung"] = {
7137,
},
["Schwäche aufdecken"] = {
409504,
409507,
409959,
},
["Steinschlummer"] = {
7144,
},
["Tauch-Rundschlag"] = {
7145,
},
["Wächterhose"] = {
7147,
439114,
439115,
},
["Barbarische Schultern"] = {
7151,
},
["CreatureSpecial"] = {
7155,
},
["Wächterhandschuhe"] = {
7156,
},
["Trunk der Wasseratmung"] = {
7179,
},
["Großer Heiltrank"] = {
7182,
},
["Kontrollverlust"] = {
7184,
},
["Mithrilsporen"] = {
7215,
},
["Eisenschildstachel"] = {
9784,
},
["Waffengegengewicht"] = {
7217,
},
["Goldene Schuppenarmschienen"] = {
7223,
},
["KURZ VOR SPAWN"] = {
7265,
},
["Duell"] = {
7266,
},
["Kriechen"] = {
7267,
},
["Staubwolke"] = {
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
["Abbau-Schwarm"] = {
7277,
},
["Sammlerschwarm beschwören"] = {
7278,
},
["Schrumpfen"] = {
7289,
8066,
10096,
11892,
13010,
15802,
24054,
},
["Seelenentzug"] = {
17804,
403863,
},
["Zombiegestalt"] = {
7293,
},
["Essen untätig"] = {
7336,
7337,
7338,
7339,
},
["Gnomisch"] = {
7340,
},
["Trollisch"] = {
7341,
},
["Weiter Streich"] = {
7342,
11837,
25814,
},
["Rekombobulieren"] = {
7344,
},
["Gemütliches Feuer"] = {
7353,
7358,
1232234,
},
["Feststecken"] = {
7355,
},
["Wache rufen"] = {
7356,
1306665,
1325753,
1325754,
},
["Helles Lagerfeuer"] = {
7359,
7361,
25085,
},
["Lichtfackel"] = {
462387,
},
["Verteidigungshaltung - Passiv"] = {
7376,
},
["Berserkerhaltung - Passiv"] = {
7381,
},
["Überwältigen"] = {
7384,
7887,
11584,
11585,
14895,
17198,
24407,
1282733,
},
["Rüstung zerreißen"] = {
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
["Bruder finden"] = {
7392,
},
["Drehender Streich"] = {
7394,
},
["Geburt"] = {
7398,
20480,
26047,
26262,
26586,
1265981,
},
["Schwerer Kupferschlägel"] = {
7408,
},
["Verzauberkunst"] = {
7411,
7412,
7413,
13920,
1240946,
1240957,
1240968,
1240981,
},
["Verzauberkunstlehrling"] = {
7414,
},
["Verzauberkunstgeselle"] = {
7415,
},
["Verzauberkunstexperte"] = {
7416,
},
["Minderwertige Ausdauer"] = {
7419,
},
["Runenverzierte Kupferrute"] = {
7421,
},
["Schwache Absorption"] = {
7423,
7445,
},
["Schwache Ablenkung"] = {
7427,
},
["Bogenlichtschraubenschlüssel"] = {
7430,
},
["Schwacher Wildtiertöter"] = {
7433,
},
["Waffe erfüllen - Wildtiertöter"] = {
7434,
},
["Zeug abbrechen"] = {
7437,
},
["Schwacher Widerstand"] = {
7438,
7452,
},
["Umhang erfüllen - Schwacher Widerstand"] = {
7439,
},
["Schwache Intelligenz"] = {
7442,
7792,
},
["Geringe Absorption"] = {
7446,
7447,
},
["Brust erfüllen - Geringes Absorbieren"] = {
7448,
},
["Schwache Willenskraft"] = {
7450,
7456,
},
["Schwache Ausdauer"] = {
7455,
},
["Erhöhte Stärke 01"] = {
7464,
},
["Erhöhte Stärke 02"] = {
7465,
},
["Erhöhte Stärke 03"] = {
7466,
},
["Erhöhte Intelligenz 01"] = {
7468,
},
["Erhöhte Intelligenz 02"] = {
7469,
},
["Erhöhte Intelligenz 03"] = {
7470,
},
["Erhöhte Beweglichkeit 01"] = {
7471,
},
["Erhöhte Beweglichkeit 02"] = {
7472,
},
["Erhöhte Beweglichkeit 03"] = {
7473,
},
["Erhöhte Willenskraft 01"] = {
7474,
},
["Erhöhte Willenskraft 02"] = {
7475,
},
["Erhöhte Willenskraft 03"] = {
7476,
},
["Erhöhte Ausdauer 01"] = {
7477,
},
["Erhöhte Ausdauer 02"] = {
7478,
},
["Erhöhte Ausdauer 03"] = {
7479,
},
["Schaden"] = {
7482,
},
["Erhöhte Beweglichkeit 04"] = {
7490,
},
["Erhöhte Beweglichkeit 05"] = {
7491,
},
["Erhöhte Beweglichkeit 06"] = {
7492,
},
["Erhöhte Beweglichkeit 07"] = {
7493,
},
["Erhöhte Intelligenz 04"] = {
7494,
},
["Erhöhte Intelligenz 05"] = {
7495,
},
["Erhöhte Intelligenz 06"] = {
7496,
},
["Erhöhte Intelligenz 07"] = {
7497,
},
["Erhöhte Willenskraft 04"] = {
7498,
},
["Erhöhte Willenskraft 06"] = {
7500,
},
["Erhöhte Willenskraft 07"] = {
7501,
},
["Erhöhte Ausdauer 04"] = {
7502,
},
["Erhöhte Ausdauer 05"] = {
7503,
},
["Erhöhte Ausdauer 06"] = {
7504,
},
["Erhöhte Ausdauer 07"] = {
7505,
},
["Erhöhte Stärke 04"] = {
7506,
},
["Erhöhte Stärke 05"] = {
7507,
},
["Erhöhte Stärke 06"] = {
7508,
},
["Erhöhte Stärke 07"] = {
7509,
},
["Erhöhte Verteidigung"] = {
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
24774,
24775,
1324288,
},
["Erhöhtes 1H-Schwert"] = {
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
1324675,
},
["Erhöhtes 2H-Schwert"] = {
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
["Erhöhter 1H-Streitkolben"] = {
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
["Erhöhter Dolch"] = {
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
["Erhöhter Bogen"] = {
7535,
7568,
7569,
7570,
7571,
7572,
15947,
},
["Erhöhte Schusswaffe"] = {
7536,
7579,
7580,
7581,
7582,
7583,
7584,
27743,
},
["Erhöhte 1H-Axt"] = {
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
["Erhöhte 2H-Axt"] = {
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
["Erhöhter 2H-Streitkolben"] = {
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
["Erhöhter Schaden - Wildtier 02"] = {
7590,
},
["Erhöhter Schaden - Wildtier 04"] = {
7591,
},
["Erhöhter Schaden - Wildtier 06"] = {
7592,
},
["Erhöhter Schaden - Wildtier 08"] = {
7593,
},
["Erhöhter Schaden - Wildtier 10"] = {
7594,
},
["Erhöhter Schaden - Wildtier 12"] = {
7595,
},
["Erhöhter Schaden - Wildtier 14"] = {
7596,
},
["Kritisch 1 erhöht"] = {
7597,
9132,
},
["Kritisch 2 erhöht"] = {
7598,
},
["Kritisch 3 erhöht"] = {
7599,
},
["Kritisch 4 erhöht"] = {
7600,
},
["Angeln"] = {
7620,
1283866,
7731,
7732,
7738,
13615,
18248,
24303,
1229271,
1229754,
1240948,
1240959,
1240970,
1240983,
},
["Braune Leinenrobe"] = {
7623,
},
["Weiße Leinenrobe"] = {
7624,
},
["Explodieren"] = {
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
["Netheredelstein"] = {
7673,
},
["Heilung erhöhen 2"] = {
7675,
},
["Heilung erhöhen 4"] = {
7676,
},
["Heilung erhöhen 7"] = {
7677,
},
["Heilung erhöhen 9"] = {
7678,
},
["Heilung erhöhen 11"] = {
7679,
},
["Heilung erhöhen 13"] = {
7680,
},
["Heilung erhöhen 15"] = {
7681,
},
["Feuerschaden erhöhen 1"] = {
7683,
},
["Feuerschaden erhöhen 3"] = {
7684,
},
["Feuerschaden erhöhen 4"] = {
7685,
},
["Feuerschaden erhöhen 6"] = {
7686,
},
["Feuerschaden erhöhen 7"] = {
7687,
},
["Feuerschaden erhöhen 9"] = {
7688,
},
["Feuerschaden erhöhen 10"] = {
7689,
},
["Naturschaden erhöhen 1"] = {
7690,
},
["Naturschaden erhöhen 3"] = {
7691,
},
["Naturschaden erhöhen 4"] = {
7692,
},
["Naturschaden erhöhen 6"] = {
7693,
},
["Naturschaden erhöhen 7"] = {
7694,
},
["Naturschaden erhöhen 9"] = {
7695,
},
["Naturschaden erhöhen 10"] = {
7696,
},
["Frostschaden erhöhen 1"] = {
7697,
},
["Frostschaden erhöhen 3"] = {
7698,
},
["Frostschaden erhöhen 4"] = {
7699,
},
["Frostschaden erhöhen 6"] = {
7700,
},
["Frostschaden erhöhen 7"] = {
7701,
},
["Frostschaden erhöhen 9"] = {
7702,
},
["Frostschaden erhöhen 10"] = {
7703,
},
["Schattenschaden erhöhen 1"] = {
7704,
},
["Schattenschaden erhöhen 3"] = {
7705,
},
["Schattenschaden erhöhen 4"] = {
7706,
},
["Schattenschaden erhöhen 6"] = {
7707,
},
["Schattenschaden erhöhen 7"] = {
7708,
},
["Schattenschaden erhöhen 10"] = {
7709,
},
["Schattenschaden erhöhen 9"] = {
7710,
},
["Feuerschaden hinzufügen - Waffe 06"] = {
7722,
},
["Feuerschaden hinzufügen - Waffe 08"] = {
7723,
},
["Feuerschaden hinzufügen - Waffe 10"] = {
7724,
},
["Feuerschaden hinzufügen - Waffe 12"] = {
7725,
},
["Feuerschaden hinzufügen - Waffe 14"] = {
7726,
},
["Anglerlehrling"] = {
7733,
},
["Anglergeselle"] = {
7734,
},
["Expertenangeln"] = {
7736,
},
["Beschworener Dämon"] = {
7741,
},
["Frost visuell Status"] = {
7742,
},
["Immunität: Schatten"] = {
7743,
},
["Wille der Verlassenen"] = {
7744,
},
["Geringe Ausdauer"] = {
7747,
13369,
},
["Gunthers Angesicht beschwören"] = {
7762,
},
["Wichtel beschwören' lehren"] = {
7763,
},
["Projektion"] = {
7765,
},
["Geringe Weisheit"] = {
7768,
},
["Imbue Bracers - Minor Wisdom OLD"] = {
7769,
},
["Schwache Beweglichkeit"] = {
7778,
},
["Schwache Stärke"] = {
7780,
},
["Teleporter"] = {
7791,
7794,
},
["Runenverzierte Silberrute"] = {
7795,
},
["Flammenklinge"] = {
7829,
7874,
7875,
},
["Schmerzenspeitsche"] = {
7876,
7877,
7878,
11781,
11782,
11783,
},
["Raue bronzene Stiefel"] = {
7817,
},
["Silberrute"] = {
7818,
},
["Angelfertigkeit +5"] = {
7823,
},
["Schmiedekunstfertigkeit +10"] = {
7824,
},
["Angelfertigkeit +15"] = {
7825,
},
["Angelfertigkeit +20"] = {
7826,
},
["Schwarzmaulöl"] = {
7836,
},
["Feueröl"] = {
7837,
},
["Schwimmtempotrank"] = {
7841,
},
["Feuerschadensbonus"] = {
7843,
},
["Elixier der Feuermacht"] = {
7845,
},
["Geringe Willenskraft"] = {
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
["Ausdauer"] = {
7850,
13370,
},
["Geringer Widerstand - Feuer"] = {
7852,
},
["Brust erfüllen - Geringe Willenskraft"] = {
7853,
},
["Brust erfüllen - Absorbieren"] = {
7855,
},
["Umhang erfüllen - Schwacher Schutz"] = {
7865,
},
["Gezähmten Bären beschwören"] = {
7903,
},
["Gezähmten Vogel beschwören"] = {
7904,
},
["Gezähmten Eber beschwören"] = {
7905,
},
["Gezähmte Katze beschwören"] = {
7906,
},
["Gezähmten Krebs beschwören"] = {
7907,
},
["Gezähmten Krokilisken beschwören"] = {
7908,
},
["Gezähmten Gorilla beschwören"] = {
7909,
},
["Gezähmten Raptor beschwören"] = {
7910,
},
["Gezähmten Skorpid beschwören"] = {
7911,
},
["Gezähmte Spinne beschwören"] = {
7912,
},
["Gezähmten Weitschreiter beschwören"] = {
7913,
},
["Gezähmte Schildkröte beschwören"] = {
7915,
},
["Gezähmtes Zhevra beschwören"] = {
7916,
},
["Schusswaffe abfeuern"] = {
7918,
},
["Armbrust abschießen"] = {
7919,
},
["Meboks Klugheitstrank"] = {
7920,
},
["Sturmangriffsbetäubung"] = {
7922,
411688,
},
["Flug visuell Status"] = {
7923,
},
["Experte für Erste Hilfe"] = {
7925,
},
["Seidenverband"] = {
7928,
},
["Gegengift"] = {
7934,
},
["Tödlicher Biss"] = {
7938,
1283327,
16495,
20539,
1295065,
},
["Immunität: Frost"] = {
7940,
},
["Immunität: Natur"] = {
7941,
},
["Immunität: Feuer"] = {
7942,
},
["Entstehendes Ektoplasma (Rot)"] = {
7943,
},
["Entstehendes Ektoplasma (Blau)"] = {
7944,
},
["Entstehendes Ektoplasma (Grün)"] = {
7945,
},
["Entstehendes Ektoplasma (Schwarz)"] = {
7946,
},
["Pause"] = {
7950,
1287672,
},
["Azrethocs Stampfen"] = {
7961,
},
["Großes Zeug abbrechen"] = {
7962,
},
["Rauchbombe"] = {
7964,
8817,
422603,
},
["Schlangengestalt von Kobrahn"] = {
7965,
},
["Entstehendes Ektoplasma beschwören"] = {
7968,
},
["Nachtmahr-Ektoplasma beschwören"] = {
7969,
},
["Deviaschlurfer beschwören"] = {
7970,
},
["Deviatschreckensfang beschwören"] = {
7971,
},
["Deviatgiftschwinge beschwören"] = {
7972,
},
["Deviatviper beschwören"] = {
7973,
},
["Azrethocs Flucht"] = {
7974,
},
["Party-Bot beschwören"] = {
7975,
27429,
},
["Party-Bot beschwören - Beschwörungseffekt"] = {
7976,
},
["Party-Bot-Nachricht - TANZEN"] = {
7977,
},
["Verlangsamendes Gift"] = {
8601,
},
["Treantverbündeten beschwören"] = {
7993,
},
["Waffe der Flammenzunge"] = {
8032,
436519,
},
["Erdschock"] = {
408693,
1219379,
},
["Blitzschlagschock"] = {
8061,
10593,
10594,
},
["Stärken"] = {
28816,
28817,
},
["Party ist angesagt!"] = {
8067,
},
["Totem der Steinhaut"] = {
8073,
},
["Angelfertigkeit +25"] = {
8082,
},
["Angelfertigkeit +50"] = {
8083,
},
["Angelfertigkeit +75"] = {
8084,
},
["Angelfertigkeit +100"] = {
8085,
},
["Aquadynamischer Fischanlocker"] = {
9271,
},
["Willenskraft"] = {
13368,
23797,
},
["Greifende Ranken"] = {
8142,
22924,
},
["Totem des Erdstoßes"] = {
78156,
},
["Superunsichtbar"] = {
8149,
24235,
26222,
},
["Überraschungs-Angriff"] = {
8151,
},
["Eulengestalt"] = {
8153,
},
["Totem der Krankheitsreinigung"] = {
8173,
},
["Saptasicht"] = {
9735,
},
["Elementarunsichtbarkeit"] = {
8203,
},
["Savannenjunge"] = {
8210,
},
["Vergrößern"] = {
8365,
16366,
25462,
},
["Schneller Zauber"] = {
8215,
},
["Eulengefährte"] = {
8217,
},
["Ausflippen"] = {
8219,
8220,
},
["Grrrr"] = {
8221,
8222,
},
["Uups!"] = {
8223,
},
["Feigheit"] = {
8224,
15709,
},
["Tot stellen"] = {
8226,
},
["Totem der Flammenzunge"] = {
79431,
},
["Waffe des Windzorns"] = {
16363,
439440,
439441,
},
["Schildschlag"] = {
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
["Starkes Spalten"] = {
8255,
},
["Wirbelndes Sperrfeuer"] = {
8259,
11410,
},
["Totem des Elementarschutzes"] = {
8262,
},
["Totem des Elementarschutzes-Aura"] = {
8263,
},
["Erdenrumpler beschwören"] = {
8270,
},
["Windheuler beschwören"] = {
8271,
},
["Bonus Ausweichen"] = {
8273,
},
["Gezähmten Kampfeber beschwören"] = {
8274,
},
["Gezähmte Hyäne beschwören"] = {
8276,
},
["Unsichtbarkeitserkennung"] = {
8278,
9436,
},
["Verstohlenheitsentdeckung"] = {
8279,
469789,
},
["Schallexplosion"] = {
8281,
23918,
468012,
},
["Toben"] = {
8285,
25744,
426940,
427070,
},
["Ebergeist beschwören"] = {
8286,
},
["Schaden2"] = {
8295,
},
["Kupfermassenverhüttung OLD"] = {
8296,
},
["Dauerhafte Schreckenslordillusion"] = {
8321,
},
["Geistererscheinung"] = {
8326,
9036,
20584,
22650,
28002,
1222773,
1278162,
},
["Übungsschloss"] = {
8334,
},
["Mobilitätsstörung"] = {
8346,
},
["Zielfixierung"] = {
8347,
},
["Feuernova"] = {
408339,
409938,
},
["Einstellung anpassen"] = {
8352,
},
["Feindseligkeit beruhigen"] = {
8353,
},
["Feindseligkeit anstacheln"] = {
8354,
},
["Schwäche ausnutzen"] = {
8355,
24016,
470537,
},
["Totgeglaubt zurückgelassen"] = {
8359,
8555,
},
["Wasserwächter heraufbeschwören"] = {
8372,
},
["Mana Shield (PT)"] = {
8373,
},
["Bogenzerkracher"] = {
8374,
16169,
28168,
},
["Erdengriff-Totem"] = {
8376,
8378,
},
["Erdengriff"] = {
8377,
1269433,
},
["Hyperfeigling"] = {
8392,
},
["Elfenbeinfarbenen Weitschreiter beschwören"] = {
8396,
},
["Gabelblitzschlag"] = {
407767,
407771,
},
["Einfaches Kleid"] = {
8465,
},
["Weißes Wollkleid"] = {
8467,
},
["Weißes Schwadroneurshemd"] = {
8483,
},
["Rotes Schwadroneurshemd"] = {
8489,
},
["Totem des Windzorns"] = {
8516,
10608,
10610,
78159,
},
["Gerstenbräu"] = {
8553,
},
["Gerstenbräu trinken"] = {
8554,
},
["Symbol des Lebens"] = {
1272441,
},
["Mondpirscherwicht beschwören"] = {
8594,
},
["Todesfluch der Distelfelle"] = {
8603,
},
["Rezept: Kräutergebackenes Ei"] = {
8605,
},
["Cyclonian beschwören"] = {
8606,
},
["Cyclone Visual Spawn (DND)"] = {
8609,
},
["Kürschnerei"] = {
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
["Kürschnerlehrling"] = {
8615,
},
["Kürschnergeselle"] = {
8619,
},
["Kürschnerexperte"] = {
8620,
},
["Backstab (TEST)"] = {
8627,
},
["Kampfgetümmel-Mitstreiter senden"] = {
8645,
},
["Schnapptritt"] = {
8646,
15618,
24671,
27620,
},
["Rüstung schwächen"] = {
8647,
8648,
8649,
8650,
8651,
8652,
11197,
11198,
},
["Angriffskraft 12"] = {
9141,
},
["Kampfgetümmel-Zuschauerunterhaltung"] = {
8654,
},
["Todesfluch der Flusspfoten"] = {
8655,
},
["Kriecher beschwören"] = {
8656,
},
["Herausforderer ist benommen"] = {
8672,
},
["Wirbelwaffe erlangen"] = {
8673,
},
["Hexenmeisterkanalisierung"] = {
8675,
},
["Hinterhalt"] = {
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
["Beschwören"] = {
464847,
15734,
17272,
435571,
468298,
468299,
469463,
470117,
1264003,
1278934,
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
["Sofort wirkendes Gift"] = {
8681,
11345,
11346,
},
["Sofort wirkendes Gift II"] = {
8687,
},
["Sofort wirkendes Gift III"] = {
8691,
},
["Ruhestein"] = {
1303762,
},
["Gedankenbenebelndes Gift II"] = {
8694,
},
["Schreckliches Geheul"] = {
8715,
},
["Niedriger Prankenhieb"] = {
8716,
},
["Segen von Blackfathom"] = {
430947,
431111,
},
["Blackfathom-Kanalisierung"] = {
8734,
},
["Blackfathom-Teleporter"] = {
8735,
},
["Panzer"] = {
8737,
},
["Azurblaue Seidenhose"] = {
8758,
},
["Azurblaue Seidenkapuze"] = {
8760,
},
["Seidenes Stirnband"] = {
8762,
},
["Irdene Weste"] = {
8764,
439100,
439101,
},
["Azurblauer Seidengürtel"] = {
8766,
},
["Eiserne Gürtelschnalle"] = {
8768,
},
["Robe der Macht"] = {
8770,
},
["Purpurroter Seidengürtel"] = {
8772,
439098,
439099,
},
["Grüne Seidenschultern"] = {
8774,
},
["Leinengürtel"] = {
8776,
},
["Purpurrote Seidenweste"] = {
8791,
},
["Purpurrote Seidenpantalons"] = {
8799,
},
["Purpurrote Seidenhandschuhe"] = {
8804,
},
["Kurzens Gedankensklaven beschwören"] = {
8813,
},
["Panther beschwören"] = {
8816,
},
["Zauberschutz von Zanzil"] = {
8832,
},
["Totem der luftgleichen Anmut"] = {
10628,
},
["Biegsamer Schienbeinknochen"] = {
8854,
8855,
},
["Moorbewohner beschwören"] = {
8857,
},
["Perm. Illusion Teufelswache"] = {
8872,
},
["Stealth (TEST)"] = {
8874,
},
["Echoes of Lordaeron UNUSED"] = {
8878,
},
["Kupferdolch"] = {
8880,
8881,
},
["Fehlfunktion der Raketenstiefel"] = {
13158,
},
["Stromgardes Tod"] = {
8894,
},
["Raketenstiefel zerstören"] = {
8897,
},
["Gasbombe"] = {
8901,
8902,
},
["Unheiliger Schild"] = {
8909,
},
["Verigans Faust schmieden"] = {
8912,
},
["Unheiligen Schild entfernen"] = {
8916,
},
["Mondfeuer"] = {
8922,
},
["Nachwachsen"] = {
28744,
1306482,
},
["Feuerelementar beschwören"] = {
8985,
448323,
1317170,
},
["Illusionäres Trugbild beschwören"] = {
8986,
},
["Anspringen"] = {
9005,
9823,
9827,
1229228,
1258520,
1264548,
},
["Anspringblutung"] = {
9007,
9824,
9826,
},
["Gefüllten Verwahrungskasten herstellen"] = {
9010,
},
["Rissbrut anlocken"] = {
9012,
},
["Selbstbetäubung - 30 Sekunden"] = {
9032,
29825,
},
["Formwandlergestalt"] = {
9033,
},
["Verhexung der Schwäche"] = {
19325,
459710,
},
["Vom Blitz aufgeladener Dornbusch"] = {
9056,
},
["Handgenähter Lederumhang"] = {
9058,
},
["Handgenähte Armschienen"] = {
9059,
},
["Leichter Lederköcher"] = {
9060,
},
["Kleiner Ledermunitionsbeutel"] = {
9062,
},
["Leichte Lederarmschienen"] = {
9065,
},
["Leichte Lederhose"] = {
9068,
},
["Behände Lederhandschuhe"] = {
9074,
},
["Leder"] = {
9077,
},
["Stoff"] = {
9078,
},
["Riss herstellen"] = {
9079,
},
["Schattenblitzsalve"] = {
403628,
403871,
},
["Magischer Steinhelm"] = {
9084,
463002,
466328,
},
["Rissbrut-Manifestation"] = {
9096,
},
["Dämon der Kugel beschwören"] = {
9097,
},
["Erhöhte Beweglichkeit 08"] = {
9098,
},
["Erhöhte Beweglichkeit 09"] = {
9099,
},
["Erhöhte Beweglichkeit 10"] = {
9100,
},
["Erhöhte Beweglichkeit 11"] = {
9101,
},
["Erhöhte Beweglichkeit 12"] = {
9102,
},
["Erhöhte Stärke 08"] = {
9103,
},
["Erhöhte Intelligenz 08"] = {
9104,
},
["Erhöhte Intelligenz 09"] = {
9105,
},
["Erhöhte Intelligenz 10"] = {
9106,
},
["Erhöhte Intelligenz 11"] = {
9107,
},
["Erhöhte Intelligenz 12"] = {
9108,
},
["Erhöhte Willenskraft 08"] = {
9109,
},
["Erhöhte Willenskraft 09"] = {
9110,
},
["Erhöhte Willenskraft 10"] = {
9111,
1258496,
1324312,
},
["Erhöhte Willenskraft 11"] = {
9112,
},
["Erhöhte Willenskraft 12"] = {
9113,
},
["Erhöhte Ausdauer 08"] = {
9114,
},
["Erhöhte Ausdauer 09"] = {
9115,
},
["Schild"] = {
9116,
},
["Erhöhte Ausdauer 10"] = {
9117,
1324674,
},
["Erhöhte Ausdauer 11"] = {
9118,
},
["Erhöhte Ausdauer 12"] = {
9119,
},
["Erhöhte Stärke 09"] = {
9120,
},
["Erhöhte Stärke 10"] = {
9121,
},
["Erhöhte Stärke 11"] = {
9122,
},
["Erhöhte Stärke 12"] = {
9123,
},
["Rundschild"] = {
9124,
},
["Transformieren: Arbeiter m/ Holz"] = {
9127,
},
["Zufällige Fähigkeiten auswählen"] = {
9135,
26553,
474500,
},
["Angriffskraft 02"] = {
9136,
},
["Angriffskraft 04"] = {
9137,
},
["Angriffskraft 06"] = {
9138,
},
["Angriffskraft 08"] = {
9139,
},
["Angriffskraft 10"] = {
9140,
},
["Angriffskraft 14"] = {
9142,
},
["Crushridge-Tod"] = {
9144,
},
["Pfeilmacherhandschuhe"] = {
9145,
},
["Magierkugel herstellen"] = {
9156,
},
["Magierrobe herstellen"] = {
9157,
},
["Beschützer des Anubisath AOE"] = {
9173,
},
["Skippis Erdbeereiscreme"] = {
9177,
},
["Hirnfrost"] = {
401725,
},
["Schwerer Köcher"] = {
9193,
},
["Schwerer Ledermunitionsbeutel"] = {
9194,
},
["Schwärzliche Lederrüstung"] = {
9196,
},
["Frostlederumhang"] = {
9198,
},
["Sapta herstellen"] = {
1287900,
},
["Schwärzliche Armschienen"] = {
9201,
},
["Hass auf Null"] = {
9204,
1331288,
},
["Hass bis Null"] = {
9205,
10095,
11838,
13767,
20538,
25592,
26569,
26637,
},
["Schwärzlicher Gürtel"] = {
9206,
},
["Scharlachrot-Auferstehung"] = {
9232,
},
["Scharlachrot auferstanden"] = {
9235,
},
["Erhöhte Beweglichkeit 13"] = {
9258,
},
["Erhöhte Beweglichkeit 14"] = {
9259,
},
["Erhöhte Intelligenz 13"] = {
9260,
},
["Erhöhte Intelligenz 14"] = {
9261,
},
["Erhöhte Willenskraft 13"] = {
9262,
},
["Erhöhte Willenskraft 14"] = {
9263,
},
["Erhöhte Ausdauer 13"] = {
9264,
},
["Erhöhte Ausdauer 14"] = {
9265,
},
["Erhöhte Stärke 13"] = {
9266,
},
["Erhöhte Stärke 14"] = {
9267,
},
["Nach Darnassus teleportieren - Ereignis"] = {
9268,
},
["Feuerschaden erhöhen 16"] = {
9294,
},
["Feuerschaden erhöhen 17"] = {
9295,
},
["Feuerschaden erhöhen 19"] = {
9296,
},
["Feuerschaden erhöhen 20"] = {
9297,
},
["Feuerschaden erhöhen 21"] = {
9298,
},
["Heilung erhöhen 24"] = {
9314,
23796,
},
["Heilung erhöhen 26"] = {
9315,
},
["Heilung erhöhen 29"] = {
9316,
},
["Heilung erhöhen 31"] = {
9317,
},
["Heilung erhöhen 33"] = {
9318,
},
["Angriffskraft 16"] = {
9329,
},
["Angriffskraft 18"] = {
9330,
},
["Angriffskraft 20"] = {
9331,
},
["Angriffskraft 22"] = {
9332,
},
["Angriffskraft 48"] = {
9333,
},
["Angriffskraft 26"] = {
9334,
},
["Angriffskraft 28"] = {
9335,
},
["Angriffskraft 30"] = {
9336,
},
["Tödlicher Stoß"] = {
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
26652,
27580,
1328019,
1294310,
},
["Naturschaden erhöhen 16"] = {
9357,
},
["Naturschaden erhöhen 17"] = {
9358,
},
["Naturschaden erhöhen 19"] = {
9359,
},
["Naturschaden erhöhen 20"] = {
9360,
1248647,
},
["Naturschaden erhöhen 21"] = {
9361,
},
["Bär betritt Auberdine"] = {
9372,
},
["Seelen-Siphon"] = {
1270576,
},
["Zauberschaden erhöhen 1"] = {
9392,
},
["Zauberschaden erhöhen 2"] = {
9393,
},
["Zauberschaden erhöhen 4"] = {
9394,
},
["Zauberschaden erhöhen 5"] = {
9395,
},
["Zauberschaden erhöhen 6"] = {
9396,
},
["Zauberschaden erhöhen 7"] = {
9397,
},
["Zauberschaden erhöhen 8"] = {
9398,
},
["Feuerschaden erhöhen 11"] = {
9399,
},
["Feuerschaden erhöhen 13"] = {
9400,
},
["Feuerschaden erhöhen 14"] = {
9401,
},
["Frostschaden erhöhen 11"] = {
9402,
},
["Frostschaden erhöhen 13"] = {
9403,
},
["Frostschaden erhöhen 14"] = {
9404,
},
["Kritisch 5 erhöht"] = {
9405,
},
["Heilung erhöhen 18"] = {
9406,
446470,
},
["Heilung erhöhen 20"] = {
9407,
},
["Heilung erhöhen 22"] = {
9408,
},
["Naturschaden erhöhen 11"] = {
9409,
},
["Naturschaden erhöhen 13"] = {
9410,
},
["Naturschaden erhöhen 14"] = {
9411,
1293071,
},
["Schattenschaden erhöhen 11"] = {
9412,
},
["Schattenschaden erhöhen 13"] = {
9413,
},
["Schattenschaden erhöhen 14"] = {
9414,
},
["Zauberschaden erhöhen 9"] = {
9415,
},
["Zauberschaden erhöhen 11"] = {
9416,
},
["Zauberschaden erhöhen 12"] = {
9417,
},
["Bär in Falle gefangen"] = {
9439,
},
["Unumstößlicher Glaube"] = {
9453,
},
["Tharnariuns Heilen"] = {
9457,
},
["Rauchwolke"] = {
9458,
},
["Sumpfbrühschlammer beschwören"] = {
9461,
},
["Schlammflossenfungus"] = {
9462,
9463,
},
["Unsichtbar - Bärenfalle platzieren"] = {
9478,
},
["Felsen"] = {
9483,
19701,
21071,
21832,
23391,
23392,
26616,
},
["Verriegeln"] = {
9576,
},
["Verstohlenheit 1"] = {
9590,
},
["Tintenschauer"] = {
9612,
},
["Rissreisenden beschwören"] = {
9615,
},
["Geistererscheinung - Bild"] = {
9617,
},
["Klingensturm"] = {
9633,
433797,
433801,
1231546,
1307066,
1307067,
},
["Terrorbärengestalt"] = {
9634,
1289137,
},
["Sumpfgeist beschwören"] = {
9636,
},
["Rumpler der Gelkis beschwören"] = {
9653,
},
["Arantirs Ärger"] = {
9733,
9737,
},
["Arantir's Täuschung"] = {
9736,
9740,
},
["Rissbrut wird sichtbar"] = {
9738,
},
["Arantir's Zorn"] = {
9741,
},
["Delete Me"] = {
9743,
},
["Jarkals Übersetzung"] = {
9744,
},
["Erhöhte Rüstung 10"] = {
9760,
},
["Erhöhte Rüstung 20"] = {
9761,
},
["Erhöhte Rüstung 30"] = {
9762,
},
["Erhöhte Rüstung 40"] = {
9763,
},
["Erhöhte Rüstung 50"] = {
9764,
},
["Erhöhte Rüstung 60"] = {
9765,
},
["Erhöhte Rüstung 70"] = {
9766,
},
["Erhöhte Rüstung 80"] = {
9767,
},
["Erhöhte Rüstung 90"] = {
9768,
},
["Turm der Defias I"] = {
9772,
},
["Mithrilschildstachel"] = {
9782,
},
["Schmiedekunstfachmann"] = {
9786,
},
["Waffenschmied"] = {
9787,
},
["Rüstungsschmied"] = {
9788,
},
["Waffenschmiedekunstfachmann"] = {
9789,
},
["Rüstungsschmiedekunstfachmann"] = {
9790,
},
["Talvashs Halskettenreparatur"] = {
9795,
},
["Verseuchung"] = {
10011,
1222989,
1223047,
1302852,
},
["Auge um Auge"] = {
9799,
},
["Berührung von Zanzil"] = {
9810,
},
["Reflexion"] = {
9906,
17106,
22067,
27564,
},
["Stahlbrustplatte"] = {
9916,
},
["Robuster Wetzstein"] = {
9918,
},
["Robuster Schleifstein"] = {
9920,
},
["Robuster Gewichtsstein"] = {
9921,
},
["Schwere Mithrilschulter"] = {
9926,
},
["Schwere Mithrilstulpen"] = {
9928,
},
["Mithrilplattenhose"] = {
9931,
},
["Stahlplattenhelm"] = {
9935,
},
["Zauberreflexion"] = {
9941,
9943,
10074,
11818,
21118,
23920,
},
["Diebeswerkzeug-Regal herbeizaubern"] = {
9949,
},
["Echtsilberstulpen"] = {
9954,
},
["Schwere Mithrilbrustplatte"] = {
9959,
},
["Mithrilhelmkappe"] = {
9961,
},
["Schwere Mithrilstiefel"] = {
9968,
},
["Echtsilberbrustplatte"] = {
9974,
},
["R.C.V.K. herbeizaubern"] = {
9977,
},
["Kupferclaymore"] = {
9983,
},
["Bronzener Kriegshammer"] = {
9985,
},
["Bronzenes Großschwert"] = {
9986,
},
["Bronzene Streitaxt"] = {
9987,
},
["Schwindelig"] = {
9992,
447544,
1297449,
},
["Schwere Mithrilaxt"] = {
9993,
},
["Polly Jr. beschwören"] = {
9998,
},
["Pläne: Tückische Mithrilklinge"] = {
10000,
},
["Großer schwarzer Streitkolben"] = {
10001,
},
["Der Zertrümmerer"] = {
10003,
},
["Phantomklinge"] = {
10007,
},
["Echtsilberchampion"] = {
10015,
},
["100% Blocken"] = {
10021,
},
["Superverstohlenheit"] = {
10032,
},
["Obsidiansplitter beschwören"] = {
10061,
},
["Abgesplitterter Obsidian"] = {
10072,
},
["Schaden3"] = {
10073,
},
["Sandsturm"] = {
10092,
10134,
25160,
},
["Harsche Winde"] = {
10093,
25161,
},
["Sandstürme"] = {
10094,
10132,
},
["Mithril verhütten"] = {
10097,
},
["Echtsilber verhütten"] = {
10098,
},
["Wegschlagen"] = {
10101,
11130,
18670,
18813,
18945,
19633,
20686,
23382,
25778,
},
["Humanoidenfährtenlesen"] = {
10236,
10237,
},
["Dämonenfährtenlesen"] = {
10238,
10239,
},
["Untotenfährtenlesen"] = {
10240,
10246,
},
["Drachenfährtenlesen"] = {
10241,
10244,
},
["Elementarfährtenlesen"] = {
10242,
10245,
},
["Zombies aus Zul'Farrak beschwören"] = {
10247,
},
["Fachmännischer Bergbau"] = {
10249,
},
["Irdene Wächter wecken"] = {
10252,
},
["Steinzwerg wecken'-Bild"] = {
10254,
},
["Versteinert"] = {
10255,
},
["Gewölbewärter wecken"] = {
10258,
},
["Irdenen Zwerg wecken"] = {
10259,
},
["Self Visual - Sleep 90s (DND)"] = {
10263,
},
["Archaedas stirbt"] = {
10264,
},
["Schlagaderriss"] = {
10265,
},
["Lungenpunktion"] = {
10266,
},
["Dezimieren"] = {
10268,
28375,
},
["Richturteil"] = {
10321,
},
["Uldaman-Boss-Aggro"] = {
10340,
},
["Dickes Rüstungsset"] = {
10487,
},
["Maschinengewehr"] = {
10346,
15249,
25032,
},
["Archaedas Awaken Visual (DND)"] = {
10347,
},
["Aufmotzen"] = {
10348,
},
["Tödliche Wunde"] = {
16411,
25646,
28467,
1229005,
},
["Blitzschlagwoge"] = {
10387,
},
["Rauch beschwören"] = {
10389,
},
["Tor-Versagen"] = {
10390,
},
["Zauber 'Arugal einbrüten'"] = {
10418,
},
["In den Riss"] = {
10454,
},
["Schwaches Beben"] = {
10455,
},
["Geschmeidiger dicker Balg"] = {
10482,
},
["Tunika des Nachtschleichers"] = {
10499,
},
["Stirnband des Nachtschleichers"] = {
10507,
},
["Schildkrötenschuppenbrustplatte"] = {
10511,
439116,
439117,
},
["Schildkrötenschuppenarmschienen"] = {
10518,
},
["Hose des Nachtschleichers"] = {
10548,
},
["Schildkrötenschuppenhelm"] = {
10552,
},
["Schildkrötenschuppengamaschen"] = {
10556,
},
["Stiefel des Nachtschleichers"] = {
10558,
10559,
},
["Muster: Große Voodoohose"] = {
10561,
},
["Muster: Fester Skorpidhelm"] = {
10571,
},
["Durchdringendes Heulen"] = {
10576,
12323,
23600,
},
["Irdene Wachen zerstören"] = {
10604,
},
["Drachenschuppenstulpen"] = {
10619,
10620,
},
["Wolfskopfhelm"] = {
10621,
1310990,
},
["Stulpen des Meeres"] = {
10630,
},
["Helm des Feuers"] = {
10632,
},
["Gefiederte Brustplatte"] = {
10647,
10648,
},
["Drachenschuppenbrustplatte"] = {
10650,
},
["Drachenlederverarbeitung"] = {
10656,
10657,
},
["Elementarlederverarbeitung"] = {
10658,
10659,
},
["Stammeslederverarbeitung"] = {
10660,
10661,
},
["Lederverarbeitungsfachmann"] = {
10663,
},
["Irdene Wachen zerstört"] = {
10666,
},
["Wut der Zeiten"] = {
10670,
},
["Geist des Ebers"] = {
10671,
},
["Stoß des Skorpoks"] = {
10672,
},
["Kakadu beschwören"] = {
10681,
},
["Präriehuhn beschwören"] = {
10686,
},
["Weißes Plymouth-Rock-Huhn beschwören"] = {
10687,
},
["Rückstoß"] = {
10689,
448717,
467548,
467551,
1262207,
1262670,
1266453,
},
["Unfehlbare Gedanken"] = {
10690,
},
["Herrschaft des Willens"] = {
10691,
},
["Disenchant (PT)"] = {
10694,
},
["Feenling beschwören"] = {
10700,
},
["Pfeilfrosch beschwören"] = {
10701,
},
["Inselfrosch beschwören"] = {
10702,
},
["Schneeeule beschwören"] = {
10708,
},
["Waldkaninchen beschwören"] = {
10710,
},
["Albinonatter beschwören"] = {
10713,
},
["Blauen Flitzer beschwören"] = {
10715,
},
["Grüne Wassernatter beschwören"] = {
10718,
},
["Bandnatter beschwören"] = {
10719,
},
["Scharlachrote Natter beschwören"] = {
10720,
},
["Elfen-Irrwisch beschwören"] = {
10721,
},
["Federfall"] = {
10729,
},
["Befrieden"] = {
10730,
},
["Zul'Farrak Zombie erwecken"] = {
10731,
},
["Superaufladung"] = {
10732,
},
["Zul'Farrak Zombie ankündigen"] = {
10747,
},
["Wachsende Willenskraft"] = {
10767,
},
["Kürschnereifachmann"] = {
10769,
},
["Weegli's Fass  erzeugen"] = {
10770,
},
["Sternensplitter"] = {
19350,
459705,
},
["Braunen Weitschreiter beschwören"] = {
10800,
},
["Grauen Weitschreiter beschwören"] = {
10801,
},
["Rosa Weitschreiter beschwören"] = {
10802,
},
["Lila Weitschreiter beschwören"] = {
10803,
},
["Türkisfarbenen Weitschreiter beschwören"] = {
10804,
},
["Fesselzertrümmerung"] = {
10805,
10834,
10835,
10836,
},
["Geistertanz"] = {
10807,
},
["Seelenexplosion"] = {
10828,
},
["Mechanofrostwandler zurückverwandeln"] = {
10829,
},
["Reflexionsfeld"] = {
10831,
1303458,
1303459,
},
["Massen-Neutralisierung"] = {
10832,
},
["Arkanschlag"] = {
401729,
},
["Schwerer Magiestoffverband"] = {
10841,
},
[" Schwerer Magiestoffverband"] = {
10843,
},
["Fachmann für Erste Hilfe"] = {
10847,
},
["Mondpirschergestalt (keine Unsichtbarkeit)"] = {
10849,
},
["Waffe ergreifen"] = {
10851,
},
["Kampfnetz"] = {
10852,
},
["Täuschkäfer beschwören"] = {
10858,
},
["Create Divino-matic Rod"] = {
10859,
},
["Flicken"] = {
10860,
},
["Raptorreiten"] = {
10861,
10863,
},
["Razelikhs Träne I"] = {
10864,
},
["Razelikhs Träne II"] = {
10866,
},
["Menge verprügeln"] = {
10887,
},
["Untotenreitkunst"] = {
10906,
},
["Roboschreiterlenken"] = {
10907,
10908,
},
["Skelettpferdreiten"] = {
10921,
},
["Aufwärtshaken"] = {
10966,
18072,
22916,
26007,
438539,
438550,
467365,
},
["Hallendes Gebrüll"] = {
10967,
},
["Schweben"] = {
11010,
17131,
},
["Steinbehüter von Norgannon - Passiv"] = {
11011,
},
["Steinbehüter von Norgannon - Brut"] = {
11012,
},
["Blutlinge der Witherbark beschwören"] = {
11018,
},
["Versteinern"] = {
11020,
22692,
436100,
},
["Parasiten der Hazzali beschwören"] = {
11023,
},
["Rückschlag 500"] = {
11027,
},
["Dauerhafte 'Bischöfin Tyriona'-Illusion"] = {
11048,
},
["Dauerhafte Tyrion-Illusion"] = {
11067,
},
["Verbesserter Frostblitz"] = {
11070,
},
["Verbesserter Feuerschlag"] = {
11078,
},
["Zauberschutz von Zum'rah"] = {
11086,
1294254,
},
["Theka transformieren"] = {
11089,
},
["Verbesserter Feuerzauberschutz"] = {
11094,
},
["Verbessertes Versengen"] = {
11095,
},
["Verbesserter Flammenstoß"] = {
11108,
24491,
},
[" Orc-Kriegsgamaschen lehren"] = {
11132,
},
["Gesegneter Amboss"] = {
11147,
},
["Verbesserte Frostnova"] = {
11165,
},
["Zertrümmern"] = {
11170,
},
["Dauerfrost"] = {
11175,
},
["Winterkälte"] = {
11180,
},
["Verbesserter Blizzard"] = {
11185,
},
["Schutz des Frostes"] = {
11189,
},
["Verbesserter Kältekegel"] = {
11190,
},
["Zul'Farraks Tür aufsprengen"] = {
11195,
},
["Kürzlich bandagiert"] = {
11196,
1305047,
},
[" Verschnörkelten Mithrilhelm lehren"] = {
11203,
},
[" Verschnörkelte Mithrilstiefel lehren"] = {
11204,
},
[" Verschnörkelte Mithrilbrustplatte lehren"] = {
11205,
},
["Uldaman-Boss-Objekt-Bild"] = {
11206,
},
["Verbesserte Kanalisierung"] = {
11237,
},
["Arkaner Einschlag"] = {
11242,
},
["Arkane Geometrie"] = {
11247,
},
["Arkane Schilde"] = {
11252,
},
["Verbesserter Gegenzauber"] = {
11255,
},
["Verbessertes Blinzeln"] = {
11262,
12604,
},
["Große Stärke"] = {
11332,
11404,
13828,
1248444,
},
["Große Beweglichkeit"] = {
11333,
13823,
1248437,
},
["Sofort wirkendes Gift IV"] = {
11341,
},
["Sofort wirkendes Gift V"] = {
11342,
},
["Sofort wirkendes Gift VI"] = {
11343,
},
["Rotes Feuerwerk für Falle"] = {
11352,
},
["Tödliches Gift III"] = {
11357,
},
["Tödliches Gift IV"] = {
11358,
},
["Wiederherstellung"] = {
23493,
24379,
1232203,
1235473,
1286344,
},
["Nach Gnomeregan teleportieren"] = {
11362,
},
["Bly's Band's Escape"] = {
11365,
},
["Arkanes Elixier"] = {
11461,
},
["Große Intelligenz"] = {
11394,
11395,
13664,
13825,
},
["Gedankenbenebelndes Gift III"] = {
11400,
},
["Nach Booty Bay teleportieren"] = {
11409,
439691,
},
["Quest - Blow Pirate Ship"] = {
11440,
},
["Großer Manatrank"] = {
11448,
},
["Elixier der Beweglichkeit"] = {
11449,
},
["Elixier der Verteidigung"] = {
11450,
},
["Öl des Feuerbrandes"] = {
11451,
},
["Regenerationstrank"] = {
11452,
},
["Trunk der Untotenentdeckung"] = {
11460,
},
["Piratenschatz beschwören und Meute auslösen"] = {
11462,
},
["Summon Treasure Hunting Pirate"] = {
11463,
},
["Elixier der großen Intelligenz"] = {
11465,
},
["Elixier der großen Beweglichkeit"] = {
11467,
},
["Summon Stormwind City Guard"] = {
11475,
},
["Trunk der Dämonenentdeckung"] = {
11478,
},
["Schatzsuchenden Bukanier beschwören"] = {
11485,
},
["Summon Treasure Hunting Swashbuckler"] = {
11487,
},
["Überragender Heiltrank"] = {
11491,
},
["Effekt 'Wandelnde Bombe'"] = {
11504,
},
["Bombe A aktivieren"] = {
11511,
},
["Gelbe Lochkarte herstellen"] = {
11512,
451092,
},
["Leere Phiole"] = {
1307063,
},
["Bombe 01 aktivieren"] = {
11518,
},
["Sukkubus beschwören' lehren"] = {
11519,
},
["Leerwandler beschwören' lehren"] = {
11520,
},
["Bombe 02 aktivieren"] = {
11521,
},
[" Regenerationstrank"] = {
11522,
},
["Bombe 03 aktivieren"] = {
11523,
},
["Bombe 04 aktivieren"] = {
11524,
},
["Blaue Lochkarte herstellen"] = {
11525,
},
["Bombe 05 aktivieren"] = {
11526,
},
["Bombe 06 aktivieren"] = {
11527,
},
["Rote Lochkarte herstellen"] = {
11528,
},
["Lepraheilmittel!"] = {
11534,
},
["Prismalochkarte herstellen"] = {
11545,
},
["Uldaman Sub-Boss Agro"] = {
11568,
},
["Zwillingsinformationsaustausch"] = {
11591,
},
["Alchimiefachmann"] = {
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
["Leere schwere Phiole"] = {
11637,
},
["Summon Mulgore Protector"] = {
11645,
},
["Sul'thrazes Ruf"] = {
450409,
},
["Fluch der Elemente"] = {
11723,
11724,
},
["Gesundheitsstein herstellen (erheblich)"] = {
11731,
},
["Summon Sen'jin Guardian"] = {
11755,
},
["Gordunnitruhe beschwören (KOBALT)"] = {
11756,
},
["Summon Horde Guard"] = {
11794,
},
["Bombe B aktivieren"] = {
11795,
},
["Bombe 01B aktivieren"] = {
11796,
},
["Bombe 02B aktivieren"] = {
11797,
},
["Bombe 03B aktivieren"] = {
11798,
},
["Bombe 04B aktivieren"] = {
11799,
},
["Bombe 05B aktivieren"] = {
11800,
},
["Bombe 06B aktivieren"] = {
11801,
},
["Dunkeleisenlandmine"] = {
11802,
},
["Summon Astranaar Sentinel"] = {
11803,
},
["Summon Auberdine Sentinel"] = {
11804,
},
["Landminen-Scharfmachung"] = {
11816,
11817,
},
["Mechanische Wachposten beschwören"] = {
11819,
},
["Elektrifiziertes Netz"] = {
11820,
441453,
},
["Schaden4"] = {
11821,
},
["Summon Silverpine Deathguard"] = {
11822,
},
["Summon Thelsamar Mountaineer"] = {
11823,
},
["Wandelnde Bombe - Passiv Proc (100%)"] = {
11830,
438857,
},
["Summon Protector of the People"] = {
11855,
},
["Treant fangen"] = {
11877,
},
["Treantabkömmling fangen"] = {
11878,
},
["Treantmuisak herstellen"] = {
11884,
},
["Gahz'rillas Schmetterschlag"] = {
11902,
},
["Summon Sandfury Slave"] = {
11904,
},
["Netzwache"] = {
11920,
},
["Entkräften"] = {
1232192,
},
["Schlag"] = {
11976,
1283076,
11998,
12057,
13446,
13584,
14516,
15580,
22591,
26181,
1308935,
},
["Fachmännische Kräuterkunde"] = {
11994,
},
["Brühschlammling beschwören"] = {
12018,
12250,
},
["Zauberschaden erhöhen 18 - Zufällig"] = {
12019,
},
["Fixieren"] = {
12021,
463171,
1222688,
1315448,
1327368,
1327369,
1330970,
},
["Schattenschild"] = {
19331,
},
["Geistesgegenwart"] = {
12043,
},
["Einfache Leinenhose"] = {
12044,
},
["Einfache Leinenstiefel"] = {
12045,
},
["Einfacher Kilt"] = {
12046,
},
["Schwarze Magiestoffweste"] = {
12048,
439086,
439087,
},
["Schwarze Magiestoffgamaschen"] = {
12049,
439088,
439089,
},
["Schwarze Magiestoffrobe"] = {
12050,
},
["Hervorrufung"] = {
28763,
456397,
},
["Schattenzwirnhose"] = {
12052,
},
["Schwarze Magiestoffhandschuhe"] = {
12053,
},
["Zerfleischen"] = {
12054,
13443,
13445,
13738,
14087,
16393,
16509,
18106,
19820,
409828,
465483,
},
["Schattenzwirnrobe"] = {
12055,
},
["Oranges Magiestoffhemd"] = {
12061,
},
["Magiestofftasche"] = {
12065,
},
["Traumzwirnhandschuhe"] = {
12067,
},
["Aschenstoffrobe"] = {
12069,
},
["Traumzwirnweste"] = {
12070,
},
["Schattenzwirnhandschuhe"] = {
12071,
},
["Schwarzes Magiestoffstirnband"] = {
12072,
},
["Schwarze Magiestoffstiefel"] = {
12073,
},
["Schwarze Magiestoffschultern"] = {
12074,
},
["Schattenzwirnschultern"] = {
12076,
},
["Einfaches schwarzes Kleid"] = {
12077,
},
["Rote Magiestofftasche"] = {
12079,
},
["Schattenzwirnstiefel"] = {
12082,
},
["Aschenstoffstiefel"] = {
12088,
},
["Traumzwirnreif"] = {
12092,
},
["Todeswandlergeist der Atal'ai beschwören"] = {
12095,
},
["Schildstachel"] = {
12099,
1283083,
12782,
446355,
},
["Atal'ai Leichenfressen"] = {
12134,
},
["Leiche verzehren"] = {
12139,
},
["Muster: Rote Magiestoffhandschuhe"] = {
12143,
},
["Skelett der Atal'ai beschwören"] = {
12151,
12504,
},
["Tiefe Wunden"] = {
12162,
12834,
23255,
23256,
},
["Zweihandwaffen-Spezialisierung"] = {
12163,
20111,
},
["Muskelriss"] = {
12166,
1283405,
},
["Stahlschieber der Dunkeleisenzwerge-Überraschung"] = {
12168,
},
["Fachmännische Schneiderei"] = {
12181,
},
["Schützen-Treffer"] = {
12198,
},
["Mann gefallen!"] = {
12218,
},
["Zwillingskoloss-Teleporter"] = {
12241,
12242,
},
["Gespinstschauer"] = {
12252,
},
["Virulentes Gift Proc"] = {
12254,
16428,
21645,
22413,
},
["Add Moogly Radius (PT)"] = {
12256,
},
["Feuerodem"] = {
29402,
},
["Schattenzauberer beschwören"] = {
12258,
},
["Raue Kupferweste"] = {
12260,
},
["Waffenmeister"] = {
12281,
12284,
12700,
1290261,
},
["Verbesserter heldenhafter Stoß"] = {
12282,
},
["Verbesserter Sturmangriff"] = {
12285,
},
["Verbessertes Verwunden"] = {
12286,
21831,
},
["Verbesserter Donnerknall"] = {
12287,
},
["Verbessertes Zuschlagen"] = {
12288,
12707,
12708,
},
["Verbesserte Kniesehne"] = {
12289,
23694,
},
["Verbessertes Überwältigen"] = {
12290,
12963,
},
["Weitreichende Stöße"] = {
12292,
12723,
18765,
26653,
26654,
462890,
1228365,
1230702,
1230704,
1230712,
},
["Verbesserter Taktiker"] = {
12295,
},
["Aggressionskontrolle"] = {
12296,
},
["Vorahnung"] = {
12297,
16254,
20096,
},
["Schild-Spezialisierung"] = {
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
},
["Verbesserter Blutrausch"] = {
12301,
},
["Verbesserter Spott"] = {
12302,
12765,
},
["Verbesserter Schildblock"] = {
12307,
12944,
12945,
},
["Verbessertes Rüstung zerreißen"] = {
12308,
},
["Durchhaltevermögen des Kämpfers"] = {
12310,
17427,
17428,
17429,
},
["Verbesserter Schildhieb"] = {
12311,
},
["Verbesserter Schildwall"] = {
12312,
},
["Verbessertes Entwaffnen"] = {
12313,
},
["Verbesserter Schlachtruf"] = {
12318,
12857,
12858,
12860,
12861,
},
["Schlaghagel"] = {
12319,
12966,
15088,
16256,
16257,
17687,
},
["Grausamkeit"] = {
12320,
},
["Donnernde Stimme"] = {
12321,
},
["Entfesselter Zorn"] = {
12322,
12964,
19616,
1310735,
},
["Verbesserter demoralisierender Ruf"] = {
12324,
12876,
12877,
12878,
12879,
},
["Verbesserte innere Wut"] = {
12325,
12863,
12864,
12865,
12866,
},
["Verbesserter Herausforderungsruf"] = {
12327,
12886,
},
["Todeswunsch"] = {
12328,
},
["Verbessertes Spalten"] = {
12329,
},
["Lathoric der Schwarze"] = {
12332,
},
["Atal'ai Altar Light Visual (DND)"] = {
12348,
},
["Scorch Talent Test (PT)"] = {
12379,
},
["Schatten-Kanalisierung"] = {
12380,
},
["Robustes Dynamit"] = {
12586,
},
["Skelettdiener beschwören"] = {
12420,
25862,
1220519,
1266681,
1322054,
},
["Mithrilschrapnellbombe"] = {
12603,
},
["Evil God Counterspell"] = {
12458,
},
["Kälteeinbruch"] = {
12472,
},
["Eranikus der Kettenbeladene - Unsichtbarkeit"] = {
12495,
},
["Skeletttotem der Atal'ai"] = {
12506,
12507,
446339,
},
["Wasser-Kanalisierung"] = {
12508,
},
["Vom Azshara-Turm teleportieren"] = {
12509,
12510,
12520,
12521,
},
["Fackelkombination"] = {
12511,
},
["Kalaran-Fackel herbeizaubern"] = {
12512,
},
["Eranikus' Schemen - Passiv - Bild"] = {
12535,
},
["Quest - Treant beschwören"] = {
12537,
},
["Gefräßige Klaue"] = {
12538,
15608,
16553,
17470,
1327078,
1327079,
},
["Ghulfäulnis"] = {
12539,
12541,
16800,
},
["Hochexplosive Bombe"] = {
12619,
},
["Ebenenlaufen"] = {
12566,
12567,
12568,
12821,
1259918,
1299038,
},
["Schwurstein von Yseras Drachenschwarm herstellen"] = {
12578,
},
["Goldkraftkern"] = {
12584,
},
["Robustes Sprengpulver"] = {
12585,
},
["Mithrilrohr"] = {
12589,
},
["Gyromatischer Mikroregler"] = {
12590,
},
["Instabiler Auslöser"] = {
12591,
},
["Feuerschutzbrille"] = {
12594,
},
["Mithrildonnerbüchse"] = {
12595,
},
["Stark einschlagende Mithrilpatronen"] = {
12596,
},
["Mithrilgehäuse"] = {
12599,
},
["Einklang der Magie"] = {
12606,
},
["Katzenaugentrunk"] = {
12609,
},
["Zuchtmeister der Dunkeleisenzwerge-Tod"] = {
12613,
},
["Rosarote Schutzbrille"] = {
12618,
},
["Gyro-Mithrilgeschoss"] = {
12621,
},
["Grüne Linse"] = {
12622,
},
["Unterdrückung"] = {
12623,
18174,
},
["Mechanischer Mithrildrachling"] = {
12749,
23050,
},
["Hakkar beschwören"] = {
12639,
},
["Frostschreckgespenster beschwören"] = {
12642,
12670,
12671,
},
["Erleuchtung"] = {
415729,
},
["Ingenieursfachmann"] = {
12657,
},
["Frostschreckgespenster verbannen"] = {
12660,
},
["Seelenverzehrung"] = {
1289430,
},
["Gesellenedelsteinkunde"] = {
12680,
},
["Gemology - Copper (DND)"] = {
12681,
},
["Gemology - Tin (DND)"] = {
12682,
},
["Edelsteinkundlergeselle"] = {
12683,
},
["Expertenedelsteinkunde"] = {
12687,
},
["Edelsteinkundlerexperte"] = {
12688,
},
["Gemology - Iron (DND)"] = {
12689,
},
["Gemology - Mithril (DND)"] = {
12690,
},
["Edelsteinkundefachmann"] = {
12691,
},
["Edelsteinkunde-Fachmann"] = {
12692,
},
["Götzenraum-Spawn A"] = {
12694,
},
["Wut-Aufladung-Bonus"] = {
12695,
12696,
},
["Lange Benommenheit"] = {
12705,
},
["Edelstein-Explosion"] = {
12710,
},
["Goblin-Raketentreibstoff-Rezept"] = {
12715,
},
["Goblin-Mörser"] = {
12716,
12768,
},
["Explosiver Pfeil"] = {
12719,
},
["Goblin-\"Bumm\"-Kasten"] = {
12720,
},
["Goblin-Radio"] = {
12722,
},
["Belnistrasz-Attrappe"] = {
12728,
},
["Bodenzerkracher"] = {
12734,
},
["Mithrildrachling beschwören"] = {
12736,
},
["Höllenbestiendiener beschwören"] = {
12740,
},
["Gnomentodesstrahl"] = {
13279,
13280,
13493,
},
["(DND) Belnistrasz Idol Shutdown Visual"] = {
12774,
},
["Trotz"] = {
12792,
},
["Verbesserte Rache"] = {
12797,
},
["Erschütternder Schlag"] = {
12809,
22427,
1324556,
},
["Götzenraum Kamera Schütteln"] = {
12816,
},
["Dämonentöten 18"] = {
12822,
},
["Dämonentöten 36"] = {
12823,
},
["Zauber-Fokus"] = {
12854,
},
["Verbessertes Zerschmettern"] = {
12862,
},
["Vergifteter Zustand"] = {
12881,
},
["Weitsicht"] = {
436475,
},
["Zu Razelikh teleportieren"] = {
12885,
13142,
},
["Weitreichendes Zerschmettern"] = {
12887,
1309763,
},
["Tiefer Schlummer"] = {
437304,
437306,
1230239,
},
["Pläne: Veredelter Mithrilzylinder"] = {
12895,
},
["Mobiler Alarm"] = {
12900,
},
["Gnomen-Amateurradio"] = {
12904,
},
["Gnomen-Gedankenkontrollkappe"] = {
13181,
26740,
},
["Teufelsfluch"] = {
12941,
12942,
12943,
},
["Eitriger Gestank"] = {
12946,
},
["Avatar von Hakkar wurde beschworen"] = {
12948,
},
["Götzenraum - Spawn - Ende - Boss"] = {
12949,
},
["Eiserner Wille"] = {
12962,
},
["Letztes Gefecht"] = {
12975,
12976,
},
["Untotentöter 39"] = {
12981,
},
["Yeh'kinyas Rolle herstellen"] = {
12998,
},
["Schrumpfstrahl"] = {
13003,
},
["Wachsen"] = {
13004,
22788,
},
["Amnennars Zorn"] = {
13009,
},
["Rüstung auflösen"] = {
13013,
},
["Golddorntee"] = {
13028,
},
[" Golddorntee"] = {
13029,
},
["Mächtiges Trollblutelixier"] = {
13030,
},
["Zum Boden teleportieren"] = {
13044,
},
["Net-o-Matik"] = {
13099,
13119,
13138,
13139,
16566,
},
["Aspekt des Falken"] = {
25406,
},
["Kampfhuhn"] = {
13166,
},
["Hühnerfuror"] = {
13168,
},
["Erhöhte Stärke 15"] = {
13198,
},
["Wundgift"] = {
13220,
13221,
},
["Wundgift II"] = {
13228,
},
["Wundgift III"] = {
13229,
},
["Wundgift IV"] = {
13230,
},
["Der Mörser: Wieder aufgeladen"] = {
13240,
},
["Goblin-Bombe beschwören"] = {
13258,
},
["Mobile Bombe passiv"] = {
13260,
},
["Entzaubern"] = {
13262,
},
["Fehlfunktion"] = {
13320,
422410,
},
["Transponder-Beschwörung"] = {
13325,
},
["Tollkühnes Stürmen"] = {
13327,
22646,
},
["Schraubenschlüssel werfen"] = {
13398,
15619,
},
["Schwache Verstohlenheit"] = {
13418,
},
["Nach Hause gehen"] = {
13461,
},
["Schwaches Blocken"] = {
13462,
},
["Blutblütenminiplagen beschwören"] = {
13463,
},
["Formel: Schild - Geringer Schutz"] = {
13465,
},
["Reliktkastentruhe herstellen"] = {
13487,
},
["Wildtiertöten 63"] = {
13492,
},
["Hast"] = {
28701,
1222393,
1222394,
1234792,
1234793,
},
["Stiller Selbstmord (Frost)"] = {
13520,
},
["Geringer Widerstand - Schatten"] = {
13523,
},
["Brust - Geringe Absorption"] = {
13539,
},
["Grüne Kanalisierung"] = {
13540,
},
["Rückschlag 500 - Auslöser"] = {
13541,
13566,
},
["Hühner-Ei beschwören"] = {
13563,
},
["Dummy - Auslöser"] = {
13567,
18350,
409858,
},
["Reittiertempo"] = {
1315080,
},
["Hast-Aura"] = {
13589,
},
["Arkanschaden erhöhen 1"] = {
13590,
},
["Arkanschaden erhöhen 3"] = {
13591,
},
["Arkanschaden erhöhen 4"] = {
13592,
},
["Arkanschaden erhöhen 6"] = {
13593,
},
["Arkanschaden erhöhen 7"] = {
13594,
},
["Arkanschaden erhöhen 9"] = {
13595,
},
["Arkanschaden erhöhen 10"] = {
13596,
},
["Arkanschaden erhöhen 11"] = {
13597,
},
["Arkanschaden erhöhen 13"] = {
13598,
},
["Arkanschaden erhöhen 14"] = {
13599,
},
["Arkanschaden erhöhen 16"] = {
13601,
},
["Arkanschaden erhöhen 17"] = {
13602,
},
["Arkanschaden erhöhen 19"] = {
13603,
},
["Arkanschaden erhöhen 20"] = {
13604,
},
["Arkanschaden erhöhen 21"] = {
13605,
},
["Hakennetz"] = {
13608,
14030,
15609,
},
["Schwache Werte"] = {
13624,
},
["Geringe Werte"] = {
13625,
},
["Runenverzierte Goldrute"] = {
13628,
},
["Geringer Wildtiertöter"] = {
13650,
},
["Geringer Elementartöter"] = {
13651,
},
["Erhöhtes Parieren 1"] = {
13665,
},
["Erhöhtes Parieren 2"] = {
13667,
},
["Erhöhtes Parieren 3"] = {
13668,
},
["Erhöhtes Ausweichen 2"] = {
13670,
},
["Erhöhtes Ausweichen 3"] = {
13671,
},
["Erhöhtes Ausweichen 4"] = {
13672,
},
["Erhöhtes Ausweichen 5"] = {
13673,
},
["Erhöhtes Blocken 1"] = {
13674,
},
["Erhöhtes Blocken 2"] = {
13675,
},
["Erhöhtes Blocken 3"] = {
13676,
},
["Erhöhtes Blocken 4"] = {
13677,
},
["Blocken erhöht 6"] = {
13678,
21486,
21487,
21488,
21489,
},
["Geringes Blocken"] = {
13690,
},
["Terrorknurren"] = {
13692,
},
["Formel: Handschuhe - Kürschnerei"] = {
13699,
},
["Brust - Geringe Werte"] = {
13701,
},
["Runenverzierte Echtsilberrute"] = {
13702,
},
["Präzision"] = {
13705,
20189,
456382,
1225295,
1306578,
1306583,
},
["Niedermetzeln"] = {
13706,
13709,
13960,
16459,
1290312,
},
["Faustwaffen-Spezialisierung"] = {
13707,
13966,
13967,
13968,
13969,
442890,
},
["Abwehr"] = {
13713,
13922,
16462,
19295,
20060,
},
["Beidhändigkeitsspezialisierung"] = {
13715,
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
["Samophlang zerbrechen"] = {
13727,
},
["Effiziente Schläge"] = {
13732,
},
["Erhöhte Beweglichkeit 15"] = {
13735,
},
["Verbesserter Solarplexus"] = {
13741,
},
["Durchhaltevermögen"] = {
13742,
20550,
},
["Verbessertes Sprinten"] = {
13743,
30918,
},
["Arkanblitz"] = {
1327505,
},
["Adrenalinrausch"] = {
13750,
28752,
},
["Verbesserter Tritt"] = {
13754,
},
["Feuerbrandfalle"] = {
1230899,
},
["Schlachtross beschwören"] = {
13820,
1279400,
},
["Werte"] = {
13824,
},
["Große Willenskraft"] = {
13826,
},
["Feuerschaden erhöhen 29"] = {
13830,
},
["Hochentwickelter Bergbau"] = {
13838,
},
["Hochentwickelte Kräuterkunde"] = {
13839,
},
["Geringe Verstohlenheit"] = {
13840,
},
["Überragende Ausdauer"] = {
13862,
19985,
},
["Klingenwirbel"] = {
13877,
1226883,
1230700,
},
["Welkendes Gift Proc"] = {
13886,
},
["Schwaches Tempo"] = {
13889,
},
["Faust des Ragnaros"] = {
13902,
20277,
},
["Verzweifeltes Gebet"] = {
19338,
459702,
},
["Elementar-Totem herstellen"] = {
13909,
},
["Streitmacht Elementar-Totem herstellen"] = {
13910,
},
["Aura von Sturmflamme"] = {
13913,
13914,
},
["Überragende Intelligenz"] = {
13918,
19987,
},
["Verzauberkunstfachmann"] = {
13921,
},
["Schwaches Reittiertempo"] = {
13927,
},
["Schwache Hast"] = {
13928,
},
["Geringe Abwehr"] = {
13930,
},
["Zweihandwaffe - Großer Einschlag"] = {
13938,
},
["NPC PORT TEST"] = {
13954,
},
["Meister der Täuschung"] = {
13958,
},
["Krom'zars Banner herstellen"] = {
13965,
},
["Camouflage"] = {
13975,
},
["Initiative"] = {
13976,
13977,
},
["Flüchtigkeit"] = {
13981,
},
["Reinlegen"] = {
13983,
15250,
},
["Angriffskraft 24"] = {
14027,
},
["Angriffskraft 40"] = {
14049,
},
["Quest Selbstmord"] = {
14050,
},
["Angriffskraft 60"] = {
14052,
},
["Angriffskraft 50"] = {
14056,
},
["Günstige Gelegenheit"] = {
14057,
},
["Verbesserte Kopfnuss"] = {
14076,
14094,
14095,
},
["Verbesserter Hinterhalt"] = {
14079,
},
["Gemeinheiten"] = {
14082,
},
["Verbessertes Ablenken"] = {
14084,
},
["Angriffskraft 36"] = {
14089,
},
["Verschwunden"] = {
14093,
},
["Dämonentöten 45"] = {
14097,
},
["Dämonentöten 117"] = {
14098,
},
["Mächtiger Schlag"] = {
14099,
1294312,
},
["Erschreckendes Gebrüll"] = {
14100,
1294313,
29685,
1324618,
1327713,
},
["Kopfzerkracher"] = {
14102,
1291712,
15652,
},
["Stacheln"] = {
14104,
},
["Frostschlag"] = {
27808,
},
["Blutblütengift Proc"] = {
14111,
},
["Schinderranke"] = {
14112,
},
["Verbesserte Gifte"] = {
14113,
21881,
},
["Tunnelgräbersäure"] = {
14120,
},
["Tödlichkeit"] = {
14128,
},
["Dickflüssigkeitsfieber"] = {
14130,
},
["Dickflüssigkeitsfieber Proc"] = {
14133,
},
["Tücke"] = {
14138,
1227200,
},
["Gnadenlos"] = {
14143,
20597,
},
["Gnadenlose Angriffe"] = {
14144,
},
["Skrupellosigkeit"] = {
14156,
14157,
},
["Mord"] = {
14158,
},
["Gnadenstoß"] = {
14162,
},
["Verbessertes Zerhäckseln"] = {
14165,
},
["Verbessertes Rüstung schwächen"] = {
14168,
1310697,
},
["Gezahnte Klingen"] = {
14171,
461327,
461328,
},
["Verbesserter Nierenhieb"] = {
14174,
},
["Kaltblütigkeit"] = {
14177,
},
["Unerbittliche Stöße"] = {
14179,
14181,
438545,
468807,
1314102,
},
["Konzentration"] = {
14183,
},
["Vorbereitung"] = {
14185,
422621,
},
["Schicksal besiegeln"] = {
14186,
14189,
},
["Wildtiertöten 27"] = {
14198,
},
["Ei der Gorishi"] = {
14205,
},
["Larve der Gorishi beschwören"] = {
14206,
},
["JD-Explosion"] = {
14208,
},
["Wütende Teufelsfledermaus beschwören"] = {
14252,
},
["Geisterhafter Stoß"] = {
14278,
1329326,
},
["Beschützer des Anubisath anvisiert"] = {
14291,
474553,
},
["Geringer Magiezauberstab"] = {
14293,
},
["Wütenden Flügeldrachen beschwören"] = {
14307,
},
["Wütenden Greif beschwören"] = {
14313,
},
["Wütenden Hippogryph beschwören"] = {
14329,
},
["Erhöhte Beweglichkeit 16"] = {
14330,
},
["Heimtückisches Zerfleischen"] = {
14331,
16095,
},
["Erhöhte Beweglichkeit 17"] = {
14369,
},
["Erhöhte Beweglichkeit 18"] = {
14371,
},
["Goldrute"] = {
14379,
},
["Echtsilberrute"] = {
14380,
},
["Erhöhte Beweglichkeit 19"] = {
14383,
},
["Erhöhte Beweglichkeit 20"] = {
14384,
},
["Erhöhte Beweglichkeit 21"] = {
14385,
},
["Erhöhte Beweglichkeit 22"] = {
14386,
},
["Erhöhte Beweglichkeit 23"] = {
14387,
},
["Erhöhte Beweglichkeit 24"] = {
14388,
},
["Erhöhte Beweglichkeit 25"] = {
14389,
},
["Erhöhte Beweglichkeit 26"] = {
14390,
},
["Erhöhte Beweglichkeit 27"] = {
14391,
},
["Erhöhte Beweglichkeit 28"] = {
14392,
},
["Erhöhte Beweglichkeit 29"] = {
14393,
},
["Erhöhte Beweglichkeit 30"] = {
14394,
},
["Erhöhte Beweglichkeit 31"] = {
14395,
},
["Erhöhte Beweglichkeit 32"] = {
14396,
},
["Erhöhte Beweglichkeit 33"] = {
14397,
},
["Erhöhte Beweglichkeit 34"] = {
14398,
},
["Erhöhte Beweglichkeit 35"] = {
14399,
},
["Erhöhte Beweglichkeit 36"] = {
14400,
},
["Erhöhte Beweglichkeit 37"] = {
14401,
},
["Erhöhte Beweglichkeit 38"] = {
14402,
},
["Erhöhte Beweglichkeit 39"] = {
14403,
},
["Erhöhte Beweglichkeit 40"] = {
14404,
},
["Erhöhte Intelligenz 15"] = {
14405,
},
["Erhöhte Intelligenz 16"] = {
14406,
},
["Erhöhte Intelligenz 17"] = {
14407,
},
["Erhöhte Intelligenz 18"] = {
14408,
},
["Erhöhte Intelligenz 19"] = {
14409,
},
["Erhöhte Intelligenz 20"] = {
14410,
},
["Erhöhte Intelligenz 21"] = {
14411,
},
["Erhöhte Intelligenz 22"] = {
14412,
},
["Erhöhte Intelligenz 23"] = {
14413,
},
["Erhöhte Intelligenz 24"] = {
14414,
},
["Erhöhte Intelligenz 25"] = {
14415,
},
["Erhöhte Intelligenz 26"] = {
14416,
},
["Erhöhte Intelligenz 27"] = {
14417,
},
["Erhöhte Intelligenz 28"] = {
14418,
},
["Erhöhte Intelligenz 29"] = {
14419,
},
["Erhöhte Intelligenz 30"] = {
14420,
},
["Erhöhte Intelligenz 31"] = {
14421,
},
["Erhöhte Intelligenz 32"] = {
14422,
},
["Erhöhte Intelligenz 33"] = {
14423,
},
["Erhöhte Intelligenz 34"] = {
14424,
},
["Erhöhte Intelligenz 35"] = {
14425,
},
["Erhöhte Intelligenz 36"] = {
14426,
},
["Erhöhte Intelligenz 37"] = {
14427,
},
["Erhöhte Intelligenz 38"] = {
14428,
},
["Erhöhte Intelligenz 39"] = {
14429,
},
["Erhöhte Intelligenz 40"] = {
14430,
},
["Erhöhte Willenskraft 15"] = {
14433,
},
["Erhöhte Willenskraft 16"] = {
14435,
},
["Erhöhte Willenskraft 17"] = {
14436,
},
["Erhöhte Willenskraft 18"] = {
14437,
},
["Erhöhte Willenskraft 19"] = {
14438,
},
["Erhöhte Willenskraft 20"] = {
14439,
},
["Erhöhte Willenskraft 21"] = {
14440,
},
["Erhöhte Willenskraft 22"] = {
14441,
},
["Erhöhte Willenskraft 23"] = {
14442,
},
["Erhöhte Willenskraft 24"] = {
14444,
},
["Erhöhte Willenskraft 25"] = {
14447,
},
["Erhöhte Willenskraft 26"] = {
14448,
},
["Erhöhte Willenskraft 27"] = {
14449,
},
["Erhöhte Willenskraft 28"] = {
14450,
},
["Erhöhte Willenskraft 29"] = {
14451,
},
["Erhöhte Willenskraft 30"] = {
14452,
},
["Erhöhte Willenskraft 31"] = {
14453,
},
["Erhöhte Willenskraft 32"] = {
14454,
},
["Erhöhte Willenskraft 33"] = {
14455,
},
["Erhöhte Willenskraft 34"] = {
14456,
},
["Erhöhte Willenskraft 36"] = {
14457,
},
["Erhöhte Willenskraft 37"] = {
14458,
},
["Erhöhte Willenskraft 38"] = {
14459,
},
["Erhöhte Willenskraft 39"] = {
14460,
},
["Erhöhte Willenskraft 40"] = {
14461,
},
["Erhöhte Ausdauer 15"] = {
14462,
},
["Erhöhte Ausdauer 16"] = {
14463,
},
["Erhöhte Ausdauer 17"] = {
14464,
},
["Erhöhte Ausdauer 18"] = {
14465,
},
["Erhöhte Ausdauer 19"] = {
14466,
},
["Erhöhte Ausdauer 20"] = {
14467,
},
["Erhöhte Ausdauer 21"] = {
14468,
},
["Erhöhte Ausdauer 22"] = {
14469,
},
["Erhöhte Ausdauer 23"] = {
14470,
},
["Erhöhte Ausdauer 24"] = {
14471,
},
["Erhöhte Ausdauer 25"] = {
14472,
},
["Erhöhte Ausdauer 26"] = {
14473,
},
["Erhöhte Ausdauer 27"] = {
14474,
},
["Erhöhte Ausdauer 28"] = {
14475,
},
["Erhöhte Ausdauer 29"] = {
14476,
},
["Erhöhte Ausdauer 30"] = {
14477,
},
["Erhöhte Ausdauer 31"] = {
14478,
},
["Erhöhte Ausdauer 32"] = {
14479,
},
["Erhöhte Ausdauer 33"] = {
14480,
},
["Erhöhte Ausdauer 34"] = {
14481,
},
["Erhöhte Ausdauer 35"] = {
14482,
},
["Erhöhte Ausdauer 36"] = {
14483,
},
["Erhöhte Ausdauer 37"] = {
14484,
},
["Erhöhte Ausdauer 38"] = {
14485,
},
["Erhöhte Ausdauer 39"] = {
14486,
},
["Erhöhte Ausdauer 40"] = {
14487,
},
["Erhöhte Stärke 16"] = {
14488,
},
["Erhöhte Stärke 17"] = {
14489,
},
["Erhöhte Stärke 18"] = {
14490,
},
["Erhöhte Stärke 19"] = {
14491,
},
["Erhöhte Stärke 20"] = {
14492,
},
["Erhöhte Stärke 21"] = {
14493,
},
["Erhöhte Stärke 22"] = {
14494,
1317038,
},
["Erhöhte Stärke 23"] = {
14495,
},
["Erhöhte Stärke 24"] = {
14496,
},
["Erhöhte Stärke 25"] = {
14497,
},
["Erhöhte Stärke 26"] = {
14498,
},
["Erhöhte Stärke 27"] = {
14499,
},
["Erhöhte Stärke 28"] = {
14500,
},
["Erhöhte Stärke 29"] = {
14501,
},
["Erhöhte Stärke 30"] = {
14502,
},
["Erhöhte Stärke 31"] = {
14503,
},
["Erhöhte Stärke 32"] = {
14504,
},
["Erhöhte Stärke 33"] = {
14505,
},
["Erhöhte Stärke 34"] = {
14506,
},
["Erhöhte Stärke 35"] = {
14507,
},
["Erhöhte Stärke 36"] = {
14508,
},
["Erhöhte Stärke 37"] = {
14509,
},
["Erhöhte Stärke 38"] = {
14510,
},
["Erhöhte Stärke 39"] = {
14511,
},
["Erhöhte Stärke 40"] = {
14512,
},
["Mentale Beweglichkeit"] = {
14520,
},
["Unbezwingbarer Wille"] = {
14522,
},
["Schweigsame Entschlossenheit"] = {
14523,
},
["Märtyrertum"] = {
14531,
},
["Erhöhter Feuerwiderstand 01"] = {
14540,
},
["Erhöhter Frostwiderstand 01"] = {
14541,
},
["Erhöhter Frostwiderstand 02"] = {
14542,
},
["Erhöhter Frostwiderstand 06"] = {
14543,
},
["Erhöhter Frostwiderstand 03"] = {
14544,
},
["Erhöhter Frostwiderstand 04"] = {
14545,
},
["Erhöhter Frostwiderstand 05"] = {
14546,
},
["Erhöhter Frostwiderstand 07"] = {
14547,
},
["Erhöhter Frostwiderstand 08"] = {
14548,
},
["Erhöhter Frostwiderstand 09"] = {
14549,
},
["Erhöhter Frostwiderstand 10"] = {
14550,
},
["Erhöhter Frostwiderstand 11"] = {
14551,
},
["Erhöhter Frostwiderstand 12"] = {
14552,
},
["Erhöhter Frostwiderstand 14"] = {
14553,
},
["Erhöhter Frostwiderstand 13"] = {
14554,
},
["Erhöhter Frostwiderstand 15"] = {
14555,
},
["Erhöhter Frostwiderstand 16"] = {
14556,
},
["Erhöhter Frostwiderstand 17"] = {
14557,
},
["Erhöhter Frostwiderstand 19"] = {
14558,
},
["Erhöhter Frostwiderstand 20"] = {
14559,
},
["Erhöhter Frostwiderstand 21"] = {
14560,
},
["Erhöhter Frostwiderstand 22"] = {
14561,
},
["Erhöhter Frostwiderstand 23"] = {
14562,
},
["Erhöhter Frostwiderstand 25"] = {
14563,
},
["Erhöhter Frostwiderstand 26"] = {
14564,
},
["Wildtiertöten 30"] = {
14565,
},
["Erhöhter Frostwiderstand 27"] = {
14566,
},
["Erhöhter Frostwiderstand 28"] = {
14567,
},
["Erhöhter Frostwiderstand 29"] = {
14568,
},
["Erhöhter Frostwiderstand 30"] = {
14569,
},
["Erhöhter Frostwiderstand 31"] = {
14570,
},
["Erhöhter Frostwiderstand 32"] = {
14571,
},
["Erhöhter Frostwiderstand 33"] = {
14572,
},
["Erhöhter Frostwiderstand 34"] = {
14573,
},
["Erhöhter Frostwiderstand 35"] = {
14574,
},
["Erhöhter Frostwiderstand 36"] = {
14575,
},
["Erhöhter Frostwiderstand 37"] = {
14576,
},
["Erhöhter Frostwiderstand 38"] = {
14577,
},
["Erhöhter Frostwiderstand 39"] = {
14578,
},
["Erhöhter Frostwiderstand 40"] = {
14579,
},
["Erhöhter Frostwiderstand 18"] = {
14580,
},
["Erhöhter Frostwiderstand 24"] = {
14581,
},
["Erhöhter Feuerwiderstand 02"] = {
14582,
},
["Erhöhter Feuerwiderstand 03"] = {
14583,
},
["Erhöhter Feuerwiderstand 04"] = {
14584,
},
["Erhöhter Feuerwiderstand 05"] = {
14585,
},
["Erhöhter Feuerwiderstand 06"] = {
14586,
},
["Erhöhter Feuerwiderstand 07"] = {
14587,
},
["Erhöhter Feuerwiderstand 08"] = {
14588,
},
["Erhöhter Feuerwiderstand 09"] = {
14589,
},
["Erhöhter Feuerwiderstand 10"] = {
14590,
1324673,
},
["Erhöhter Feuerwiderstand 11"] = {
14591,
},
["Erhöhter Feuerwiderstand 12"] = {
14592,
},
["Erhöhter Feuerwiderstand 13"] = {
14593,
},
["Erhöhter Feuerwiderstand 14"] = {
14594,
},
["Erhöhter Feuerwiderstand 15"] = {
14595,
},
["Erhöhter Feuerwiderstand 16"] = {
14596,
},
["Erhöhter Feuerwiderstand 17"] = {
14597,
},
["Erhöhter Feuerwiderstand 18"] = {
14598,
},
["Erhöhter Feuerwiderstand 19"] = {
14599,
},
["Erhöhter Feuerwiderstand 20"] = {
14600,
},
["Erhöhter Feuerwiderstand 21"] = {
14601,
},
["Erhöhter Feuerwiderstand 22"] = {
14602,
},
["Erhöhter Feuerwiderstand 23"] = {
14603,
},
["Erhöhter Feuerwiderstand 24"] = {
14604,
},
["Erhöhter Feuerwiderstand 25"] = {
14605,
460962,
},
["Erhöhter Feuerwiderstand 26"] = {
14606,
},
["Erhöhter Feuerwiderstand 27"] = {
14607,
},
["Erhöhter Feuerwiderstand 28"] = {
14608,
},
["Erhöhter Feuerwiderstand 29"] = {
14609,
},
["Erhöhter Feuerwiderstand 30"] = {
14610,
},
["Erhöhter Feuerwiderstand 31"] = {
14611,
},
["Erhöhter Feuerwiderstand 32"] = {
14612,
},
["Erhöhter Feuerwiderstand 33"] = {
14613,
},
["Erhöhter Feuerwiderstand 34"] = {
14614,
},
["Erhöhter Feuerwiderstand 35"] = {
14615,
},
["Erhöhter Feuerwiderstand 36"] = {
14616,
},
["Erhöhter Feuerwiderstand 37"] = {
14617,
},
["Erhöhter Feuerwiderstand 38"] = {
14618,
},
["Erhöhter Feuerwiderstand 39"] = {
14619,
},
["Erhöhter Feuerwiderstand 40"] = {
14620,
},
["Erhöhter Naturwiderstand 01"] = {
14622,
},
["Erhöhter Naturwiderstand 02"] = {
14623,
},
["Erhöhter Naturwiderstand 03"] = {
14624,
},
["Erhöhter Naturwiderstand 04"] = {
14625,
},
["Erhöhter Naturwiderstand 05"] = {
14626,
},
["Erhöhter Naturwiderstand 07"] = {
14627,
},
["Erhöhter Naturwiderstand 08"] = {
14628,
},
["Erhöhter Naturwiderstand 09"] = {
14629,
},
["Erhöhter Naturwiderstand 10"] = {
14630,
},
["Erhöhter Naturwiderstand 06"] = {
14631,
},
["Erhöhter Naturwiderstand 11"] = {
14632,
},
["Erhöhter Naturwiderstand 12"] = {
14633,
},
["Erhöhter Naturwiderstand 13"] = {
14634,
},
["Erhöhter Naturwiderstand 14"] = {
14635,
},
["Erhöhter Naturwiderstand 15"] = {
14636,
},
["Erhöhter Naturwiderstand 16"] = {
14637,
},
["Erhöhter Naturwiderstand 17"] = {
14638,
},
["Erhöhter Naturwiderstand 18"] = {
14639,
},
["Erhöhter Naturwiderstand 19"] = {
14640,
},
["Erhöhter Naturwiderstand 20"] = {
14641,
},
["Teufelshunddiener beschwören"] = {
14642,
},
["Erhöhter Naturwiderstand 21"] = {
14643,
},
["Erhöhter Naturwiderstand 22"] = {
14644,
},
["Erhöhter Naturwiderstand 23"] = {
14645,
},
["Erhöhter Naturwiderstand 24"] = {
14646,
},
["Erhöhter Naturwiderstand 25"] = {
14647,
},
["Erhöhter Naturwiderstand 26"] = {
14648,
},
["Erhöhter Naturwiderstand 27"] = {
14649,
},
["Erhöhter Naturwiderstand 28"] = {
14650,
},
["Erhöhter Naturwiderstand 29"] = {
14651,
},
["Erhöhter Naturwiderstand 30"] = {
14652,
},
["Erhöhter Naturwiderstand 31"] = {
14653,
},
["Erhöhter Naturwiderstand 32"] = {
14654,
},
["Erhöhter Naturwiderstand 33"] = {
14655,
},
["Erhöhter Naturwiderstand 34"] = {
14656,
},
["Erhöhter Naturwiderstand 35"] = {
14657,
},
["Erhöhter Naturwiderstand 36"] = {
14658,
},
["Erhöhter Naturwiderstand 37"] = {
14659,
},
["Erhöhter Naturwiderstand 38"] = {
14660,
},
["Erhöhter Naturwiderstand 39"] = {
14661,
},
["Erhöhter Naturwiderstand 40"] = {
14662,
},
["Erhöhter Schattenwiderstand 01"] = {
14663,
},
["Erhöhter Arkanwiderstand 01"] = {
14664,
},
["Erhöhter Schattenwiderstand 02"] = {
14665,
},
["Erhöhter Schattenwiderstand 03"] = {
14666,
},
["Erhöhter Schattenwiderstand 04"] = {
14667,
},
["Erhöhter Schattenwiderstand 05"] = {
14668,
},
["Erhöhter Schattenwiderstand 06"] = {
14669,
},
["Erhöhter Schattenwiderstand 07"] = {
14670,
},
["Erhöhter Schattenwiderstand 08"] = {
14671,
},
["Erhöhter Schattenwiderstand 09"] = {
14672,
},
["Erhöhter Schattenwiderstand 10"] = {
14673,
},
["Erhöhter Schattenwiderstand 11"] = {
14674,
},
["Erhöhter Schattenwiderstand 12"] = {
14675,
},
["Erhöhter Schattenwiderstand 13"] = {
14676,
},
["Erhöhter Schattenwiderstand 14"] = {
14677,
},
["Erhöhter Schattenwiderstand 15"] = {
14678,
},
["Erhöhter Schattenwiderstand 16"] = {
14679,
},
["Erhöhter Schattenwiderstand 17"] = {
14680,
},
["Erhöhter Schattenwiderstand 18"] = {
14681,
},
["Erhöhter Schattenwiderstand 19"] = {
14682,
},
["Erhöhter Schattenwiderstand 20"] = {
14683,
},
["Erhöhter Schattenwiderstand 21"] = {
14684,
},
["Erhöhter Schattenwiderstand 22"] = {
14685,
},
["Erhöhter Schattenwiderstand 23"] = {
14686,
},
["Erhöhter Schattenwiderstand 24"] = {
14687,
},
["Erhöhter Schattenwiderstand 25"] = {
14688,
},
["Erhöhter Schattenwiderstand 26"] = {
14689,
},
["Erhöhter Schattenwiderstand 27"] = {
14690,
},
["Erhöhter Schattenwiderstand 28"] = {
14691,
},
["Erhöhter Schattenwiderstand 29"] = {
14692,
},
["Erhöhter Schattenwiderstand 30"] = {
14693,
},
["Erhöhter Schattenwiderstand 31"] = {
14694,
},
["Erhöhter Schattenwiderstand 32"] = {
14695,
},
["Erhöhter Schattenwiderstand 33"] = {
14696,
},
["Erhöhter Schattenwiderstand 35"] = {
14697,
},
["Erhöhter Schattenwiderstand 36"] = {
14698,
},
["Erhöhter Schattenwiderstand 37"] = {
14699,
},
["Erhöhter Schattenwiderstand 38"] = {
14700,
},
["Erhöhter Schattenwiderstand 39"] = {
14701,
},
["Erhöhter Schattenwiderstand 40"] = {
14702,
},
["Erhöhter Schattenwiderstand 34"] = {
14703,
},
["Erhöhter Arkanwiderstand 02"] = {
14704,
},
["Erhöhter Arkanwiderstand 03"] = {
14705,
},
["Erhöhter Arkanwiderstand 04"] = {
14706,
},
["Erhöhter Arkanwiderstand 05"] = {
14707,
},
["Erhöhter Arkanwiderstand 06"] = {
14708,
},
["Erhöhter Arkanwiderstand 07"] = {
14709,
},
["Erhöhter Arkanwiderstand 08"] = {
14710,
},
["Erhöhter Arkanwiderstand 09"] = {
14711,
},
["Erhöhter Arkanwiderstand 10"] = {
14712,
},
["Erhöhter Arkanwiderstand 11"] = {
14713,
},
["Erhöhter Arkanwiderstand 12"] = {
14714,
},
["Erhöhter Arkanwiderstand 13"] = {
14715,
},
["Erhöhter Arkanwiderstand 14"] = {
14716,
},
["Erhöhter Arkanwiderstand 15"] = {
14717,
},
["Erhöhter Arkanwiderstand 16"] = {
14718,
},
["Erhöhter Arkanwiderstand 17"] = {
14719,
},
["Erhöhter Arkanwiderstand 18"] = {
14720,
},
["Erhöhter Arkanwiderstand 19"] = {
14721,
},
["Erhöhter Arkanwiderstand 20"] = {
14722,
},
["Erhöhter Arkanwiderstand 21"] = {
14723,
},
["Erhöhter Arkanwiderstand 22"] = {
14724,
},
["Erhöhter Arkanwiderstand 23"] = {
14725,
},
["Erhöhter Arkanwiderstand 24"] = {
14726,
},
["Erhöhter Arkanwiderstand 25"] = {
14727,
},
["Erhöhter Arkanwiderstand 26"] = {
14728,
},
["Erhöhter Arkanwiderstand 27"] = {
14729,
},
["Erhöhter Arkanwiderstand 28"] = {
14730,
},
["Erhöhter Arkanwiderstand 29"] = {
14731,
},
["Erhöhter Arkanwiderstand 30"] = {
14732,
},
["Erhöhter Arkanwiderstand 31"] = {
14733,
},
["Erhöhter Arkanwiderstand 32"] = {
14734,
},
["Erhöhter Arkanwiderstand 33"] = {
14735,
},
["Erhöhter Arkanwiderstand 34"] = {
14736,
},
["Erhöhter Arkanwiderstand 35"] = {
14737,
},
["Erhöhter Arkanwiderstand 36"] = {
14738,
},
["Erhöhter Arkanwiderstand 37"] = {
14739,
},
["Erhöhter Arkanwiderstand 38"] = {
14740,
},
["Erhöhter Arkanwiderstand 39"] = {
14741,
},
["Erhöhter Arkanwiderstand 40"] = {
14742,
},
["Verbessertes inneres Feuer"] = {
14747,
},
["Verbessertes Machtwort: Schild"] = {
14748,
},
["Verbessertes Machtwort: Seelenstärke"] = {
14749,
14767,
},
["Verbesserter Manabrand"] = {
14750,
},
["Innerer Fokus"] = {
14751,
},
["Ruhig gestellt"] = {
14775,
},
["Götzenraum-Spawn C"] = {
14801,
},
["Götzenraum-Spawn B"] = {
14802,
},
["Erhöhte Rüstung 200"] = {
14803,
},
["Kopie von 'Zornklaue freigeben'"] = {
14804,
},
["Großer Magiezauberstab"] = {
14807,
},
["Geringer Mystikerzauberstab"] = {
14809,
},
["Großer Mystikerzauberstab"] = {
14810,
439134,
439135,
},
["Dunkeleisengetränkebecher"] = {
14813,
},
["Empathie"] = {
14816,
},
["Selbstbetäubung -15 Sekunden"] = {
14821,
},
["Trunkene Wut"] = {
14822,
14872,
22835,
},
["Test Enchant Fire Weapon"] = {
14847,
},
["Untalent Bildeffekt"] = {
14867,
},
["Trunkene Stumpfheit"] = {
14869,
14870,
},
["Arei transformieren"] = {
14888,
},
["Heiligspezialisierung"] = {
14889,
},
["Abwerfender Draufschlag"] = {
14890,
},
["Dunkeleisen verhütten"] = {
14891,
14894,
},
["Inspiration"] = {
14892,
},
["Spirituelle Heilung"] = {
14898,
},
["Geistige Führung"] = {
14901,
},
["Meisterheiler"] = {
14904,
15024,
15025,
15026,
15027,
},
["Verbesserte Erneuerung"] = {
14908,
},
["Sengendes Licht"] = {
14909,
},
["Verbesserte Heilung"] = {
14912,
},
["Zwielichtfokus"] = {
14913,
},
["Self Visual - Sleep Until Cancelled (DND)"] = {
14915,
16093,
},
["Nagmaras Liebestrank"] = {
14928,
},
["Schnellziehköcher"] = {
14930,
},
["Dicker Ledermunitionsbeutel"] = {
14932,
},
["Erhöhte Willenskraft 35"] = {
14934,
},
["Erhöhte Beweglichkeit 41"] = {
14935,
},
["Erhöhte Beweglichkeit 42"] = {
14936,
},
["Erhöhte Beweglichkeit 43"] = {
14937,
},
["Erhöhte Beweglichkeit 44"] = {
14938,
},
["Erhöhte Beweglichkeit 45"] = {
14939,
},
["Erhöhte Beweglichkeit 46"] = {
14940,
},
["Erhöhte Intelligenz 41"] = {
14941,
},
["Erhöhte Intelligenz 42"] = {
14942,
},
["Erhöhte Intelligenz 43"] = {
14943,
},
["Erhöhte Intelligenz 44"] = {
14944,
},
["Erhöhte Intelligenz 45"] = {
14945,
},
["Erhöhte Intelligenz 46"] = {
14946,
},
["Erhöhte Willenskraft 41"] = {
14947,
},
["Erhöhte Willenskraft 42"] = {
14948,
},
["Erhöhte Willenskraft 43"] = {
14949,
},
["Erhöhte Willenskraft 44"] = {
14950,
},
["Erhöhte Willenskraft 45"] = {
14951,
},
["Erhöhte Willenskraft 46"] = {
14952,
},
["Erhöhte Ausdauer 41"] = {
14953,
},
["Erhöhte Ausdauer 42"] = {
14954,
},
["Erhöhte Ausdauer 43"] = {
14955,
},
["Erhöhte Ausdauer 44"] = {
14956,
},
["Erhöhte Ausdauer 45"] = {
14957,
},
["Erhöhte Ausdauer 46"] = {
14958,
},
["Erhöhte Stärke 41"] = {
14959,
},
["Erhöhte Stärke 42"] = {
14960,
},
["Erhöhte Stärke 43"] = {
14961,
},
["Erhöhte Stärke 44"] = {
14962,
},
["Erhöhte Stärke 45"] = {
14963,
},
["Erhöhte Stärke 46"] = {
14964,
},
["Erhöhter Arkanwiderstand 41"] = {
14965,
},
["Erhöhter Arkanwiderstand 42"] = {
14966,
},
["Erhöhter Arkanwiderstand 43"] = {
14967,
},
["Erhöhter Arkanwiderstand 44"] = {
14968,
},
["Erhöhter Arkanwiderstand 45"] = {
14969,
},
["Erhöhter Arkanwiderstand 46"] = {
14970,
},
["Erhöhter Feuerwiderstand 41"] = {
14971,
},
["Erhöhter Feuerwiderstand 42"] = {
14972,
},
["Erhöhter Feuerwiderstand 43"] = {
14973,
},
["Erhöhter Feuerwiderstand 44"] = {
14974,
},
["Erhöhter Feuerwiderstand 45"] = {
14975,
},
["Erhöhter Feuerwiderstand 46"] = {
14976,
},
["Erhöhter Frostwiderstand 41"] = {
14977,
},
["Erhöhter Frostwiderstand 42"] = {
14978,
},
["Erhöhter Frostwiderstand 43"] = {
14979,
},
["Erhöhter Frostwiderstand 44"] = {
14980,
},
["Erhöhter Frostwiderstand 45"] = {
14981,
},
["Erhöhter Frostwiderstand 46"] = {
14982,
},
["Lebenskraft"] = {
14983,
1310708,
},
["Erhöhter Naturwiderstand 41"] = {
14984,
},
["Erhöhter Naturwiderstand 42"] = {
14985,
},
["Erhöhter Naturwiderstand 43"] = {
14986,
},
["Erhöhter Naturwiderstand 44"] = {
14987,
},
["Erhöhter Naturwiderstand 45"] = {
14988,
},
["Erhöhter Naturwiderstand 46"] = {
14989,
},
["Erhöhter Schattenwiderstand 41"] = {
14990,
},
["Erhöhter Schattenwiderstand 42"] = {
14991,
},
["Erhöhter Schattenwiderstand 43"] = {
14992,
},
["Erhöhter Schattenwiderstand 44"] = {
14993,
},
["Erhöhter Schattenwiderstand 45"] = {
14994,
},
["Erhöhter Schattenwiderstand 46"] = {
14995,
},
["Wiederbelebungsnachwirkungen"] = {
15007,
},
["Angriff"] = {
458491,
},
["Bombe beschwören"] = {
437853,
438861,
438862,
438863,
},
["Psychometrie"] = {
15050,
},
["Ablenkungsbewegung"] = {
15051,
15056,
},
["Ablenken-Test"] = {
15054,
15055,
},
["Arkane Instabilität"] = {
15058,
},
["Nagmara + Rocknot"] = {
15064,
},
["Schrifttafel-Abschrift herstellen"] = {
15065,
},
["Illusionäre Traumbehüter beschwören"] = {
15114,
},
["Cenarisches Leuchtfeuer"] = {
15120,
},
["Portal der Schmetterschilde"] = {
15125,
},
["Brennenden Wichtel beschwören"] = {
15126,
15127,
447256,
447260,
447297,
447298,
447299,
447300,
},
["Funkelnden Stein erstellen"] = {
15187,
},
["Pylon-Benutzerhandbuch erstellen"] = {
15211,
},
["Heilige Nova"] = {
437821,
437823,
},
["Teufelssalbe herbeizaubern"] = {
15247,
},
["Entbeinen"] = {
15248,
15617,
},
["Fässchenfalle"] = {
15252,
},
["Mechanisches Reparierset"] = {
15255,
},
["Schattenwirken"] = {
15257,
},
["Dunkelheit"] = {
15259,
},
["Schattenfokus"] = {
15260,
},
["Blackout"] = {
15268,
15323,
15324,
15325,
15326,
},
["Willensentzug"] = {
15270,
},
["Verbesserter Gedankenschlag"] = {
15273,
},
["Verbessertes Verblassen"] = {
15274,
},
["Verbessertes Schattenwort: Schmerz"] = {
15275,
},
["Glutseher einsperren"] = {
15281,
},
["Eingesperrter Glutseher"] = {
15282,
},
["Pläne: Dunkeleisenplatte"] = {
15299,
},
["DEBUG Samophlang-Handbuch herstellen"] = {
15304,
},
["Schattenaffinität"] = {
15318,
},
["Nagmaras Entschwinden"] = {
15341,
},
["Windblütenbeeren erstellen"] = {
15342,
},
["Peitscherwurzelknollen erstellen"] = {
15343,
},
["Nachtdrachenodem erstellen"] = {
15344,
},
["Gegenstand +Mana Bein R1"] = {
15345,
},
["Erhöhte Rüstung 130"] = {
15367,
},
["Gegenstand +GP Bein R1"] = {
15388,
},
["Gegenstand +RK Bein R1"] = {
15390,
},
["Verbesserter psychischer Schrei"] = {
15392,
},
["Gegenstand +FW Bein R1"] = {
15393,
},
["Gegenstand +KRA Bein R1"] = {
15396,
},
["Gegenstand +AUS Bein R1"] = {
15399,
},
["Gegenstand +BEW Bein R1"] = {
15401,
},
["Gegenstand +INT Bein R1"] = {
15403,
},
["Gegenstand +GEI Bein R1"] = {
15405,
},
["Gedankenschinden"] = {
368320,
},
["Gegenstand +MANA/FW Bein R2"] = {
15408,
},
["Gegenstand +GP/FW Bein R2"] = {
15428,
},
["Gegenstand +RK/FR Bein R2"] = {
15437,
},
["Gegenstand +KRA/FW Bein R2"] = {
15440,
},
["Gegenstand +AUS/FW Bein R2"] = {
15442,
},
["Gegenstand +BEW/FW Bein R2"] = {
15445,
},
["Gegenstand +INT/FW Bein R2"] = {
15447,
},
["Gegenstand +GEI/FR Bein R2"] = {
15456,
},
["Gegenstand +KRA/AUS Bein R3"] = {
15461,
},
["Gegenstand +RK/FR Bein R3"] = {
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
["Einhüllendes Gespinst"] = {
15471,
},
["Schattengestalt"] = {
401980,
412527,
412569,
},
["Gespinstexplosion"] = {
15474,
16469,
},
["Gegenstand +MANA/FW Bein R3"] = {
15488,
},
["Gegenstand +INT/GEI Bein R3"] = {
15489,
},
["Erhöhte Rüstung 120"] = {
15508,
},
["Versteinert - Kanalisierung wirken - Bild"] = {
15533,
},
["Stab des Befehls herbeizaubern"] = {
15539,
},
["Faustwaffen"] = {
15590,
15992,
1303015,
},
["Macht des Willens"] = {
15595,
18544,
18547,
18548,
18549,
18550,
},
["Hand der Gerechtigkeit"] = {
15601,
},
["Ironfoe"] = {
15641,
15642,
},
["Prinzessin aufwecken"] = {
15658,
},
["Prinzessin gerettet"] = {
15660,
},
["Erhöhte Rüstung 100"] = {
15666,
1324287,
},
["Erhöhte Rüstung 250"] = {
15687,
},
["Bestientöten 42"] = {
15688,
},
["Bestientöten 105"] = {
15689,
},
["Erhöhte Rüstung 150"] = {
15693,
},
["Heilung erhöhen 53"] = {
15696,
},
["Flammkinfackler beschwören"] = {
15710,
},
["Flammkinwüterich beschwören"] = {
15711,
},
["Bumerang"] = {
15713,
},
["Arenablitzstrahl"] = {
15737,
15739,
15740,
15741,
},
["Krähenhorstwelpen beschwören"] = {
15745,
},
["Krähenhorstei stören"] = {
15746,
},
["Schildansturm"] = {
15749,
1283407,
},
["Krähenhorstwelpe - Spawningzauber"] = {
15750,
},
["Grüner Roboschreiter"] = {
15780,
},
["Stahlroboschreiter"] = {
15781,
},
["Tod des Frostsäblerjungen"] = {
15782,
},
["Blitzschlagatem"] = {
24845,
25013,
25014,
25015,
25016,
25017,
},
["Erhöhte Rüstung 1000"] = {
15805,
},
["Angriffskraft 34"] = {
15806,
},
["Angriffskraft 32"] = {
15807,
},
["Angriffskraft 38"] = {
15808,
},
["Angriffskraft 42"] = {
15809,
},
["Angriffskraft 44"] = {
15810,
},
["Angriffskraft 46"] = {
15811,
},
["Angriffskraft 52"] = {
15812,
},
["Angriffskraft 54"] = {
15813,
},
["Angriffskraft 56"] = {
15814,
},
["Angriffskraft 58"] = {
15815,
},
["Angriffskraft 62"] = {
15816,
},
["Angriffskraft 64"] = {
15817,
},
["Angriffskraft 66"] = {
15818,
},
["Angriffskraft 68"] = {
15819,
},
["Angriffskraft 70"] = {
15820,
},
["Angriffskraft 72"] = {
15821,
},
["Angriffskraft 74"] = {
15823,
},
["Angriffskraft 76"] = {
15824,
},
["Angriffskraft 78"] = {
15825,
},
["Angriffskraft 80"] = {
15826,
},
["Angriffskraft 82"] = {
15827,
},
["Angriffskraft 84"] = {
15828,
},
["Angriffskraft 86"] = {
15829,
},
["Angriffskraft 88"] = {
15830,
},
["Angriffskraft 90"] = {
15831,
},
["Angriffskraft 92"] = {
15832,
},
["Trank des traumlosen Schlafs"] = {
15833,
},
["Schwanzfeger"] = {
15847,
25653,
437375,
449890,
474742,
},
["Durchbohren"] = {
15860,
16001,
16493,
24049,
26025,
26548,
28783,
},
["Überragender Heilungszauberschutz"] = {
15869,
},
["Überragende Heilungsbarriere - Passiv"] = {
15872,
},
["Rezept: Knuspriger Fledermausflügel"] = {
15936,
},
["Angelfertigkeit +3"] = {
15956,
},
["Erhöhte Rüstung 300"] = {
15957,
},
["Erhöhter Magiewiderstand 10"] = {
15967,
},
["Glitzernder Stahldolch"] = {
15972,
15974,
},
["Pläne: Sengende Goldklinge"] = {
15975,
},
["Einstechen"] = {
15976,
15978,
21911,
},
[" Zweihandäxte"] = {
15985,
},
["Bijou-Entschwinden"] = {
15993,
},
["Brennenden Teufelshund beschwören"] = {
16002,
},
["Brennende Teufelswache beschwören"] = {
16004,
},
["Brutlingessenz herstellen"] = {
16027,
},
["Eiszillioskop herstellen"] = {
16029,
},
["Verschmelzende Brühschlammer"] = {
16032,
},
["Erschütterung"] = {
16035,
},
["Gedankenerforschung"] = {
16037,
},
["Ruf der Flamme"] = {
16038,
},
["Konvektion"] = {
16039,
},
["Nachklingen"] = {
16040,
},
["Griff der Erde"] = {
16043,
},
["Glutseher - volle Kraft"] = {
16047,
},
["Glutseher - wachsend"] = {
16048,
16049,
},
["Lichtbarriere"] = {
16051,
},
["Glutseher transformieren"] = {
16052,
},
["Flammen des schwarzen Drachenschwarms"] = {
16054,
},
["Ruchloser Angriff 001"] = {
16069,
},
["Brennende Teufelswache - Spawn"] = {
16074,
},
["Axt werfen"] = {
16075,
1249731,
},
["Kriegsmeister Voone - unbewaffnet - Passiv"] = {
16076,
},
["Glutseher - Despawn"] = {
16078,
},
["Feuerprobe"] = {
16086,
},
["Erschauerndes Gebrüll"] = {
16096,
},
["Spitzenspinnling beschwören"] = {
16103,
16416,
16453,
448106,
},
["Kristallisieren"] = {
16104,
},
["Ruf des Donners"] = {
16120,
},
["Wegschimmern"] = {
16121,
16122,
},
["Blackhand Beschwörer Vorbeschwören Emoticon"] = {
16134,
16135,
},
["Beschwörungsportal"] = {
16136,
16139,
},
["Explodierender Kadaver"] = {
16140,
16141,
},
["Kadaverwürmer"] = {
16142,
},
["Thorium verhütten"] = {
16153,
16154,
},
["Elementarfokus"] = {
16164,
},
["Blackhand-Reittiere zerfleischen"] = {
16167,
},
["Willen ermächtigen"] = {
16171,
},
["Totemfokus"] = {
16173,
},
["Heilung der Ahnen"] = {
16176,
},
["Läuterung"] = {
16178,
},
["Gezeitenfokus"] = {
16179,
},
["Weisheit der Natur"] = {
16180,
16196,
16198,
},
["Heilfokus"] = {
16181,
},
["Verbesserte Welle der Heilung"] = {
16182,
},
["Verbesserte Reinkarnation"] = {
16184,
},
["Regenerationstotems"] = {
16187,
},
["Schnelligkeit der Natur"] = {
16188,
17116,
29274,
},
["Totembeherrschung"] = {
16189,
},
["Gezeitenbeherrschung"] = {
16194,
},
["Eiskälte - Animation"] = {
16245,
},
["Donnernde Stöße"] = {
16255,
},
["Wächtertotems"] = {
16258,
},
["Stärkungstotems"] = {
16259,
16295,
},
["Verbesserter Blitzschlagschild"] = {
16261,
},
["Verbesserter Geisterwolf"] = {
16262,
},
["Elementarwaffen"] = {
16266,
},
["Waffen der Geister"] = {
16268,
},
["Zweihandäxte und -Streitkolben"] = {
16269,
},
["Kadaverbetäubung"] = {
16310,
},
["Hauch von Vaelastrasz"] = {
16319,
},
["Zerbrochenen Kadaver beschwören"] = {
16324,
},
["Rend Blackhand beschwören"] = {
16328,
},
["Inkorporale Verteidigung"] = {
16331,
},
["Göttlicher Hauch von Vaelastrasz"] = {
16332,
},
["Boshaftes Phantom beschwören"] = {
16334,
},
["Zornphantom beschwören"] = {
16335,
},
["Behälter von Mau'ari herstellen"] = {
16351,
},
["Vaelastrasz - Spawn"] = {
16354,
},
["Rend ruft nach Stärkungszauber"] = {
16364,
16365,
},
["Bugs"] = {
16369,
},
["Maden"] = {
16370,
},
["Ratten"] = {
16371,
},
["Chromatischer Schutz: Feuer"] = {
16373,
},
["Ozzie explodiert"] = {
16379,
},
["Chromatischer Schutz: Natur"] = {
16391,
},
["Chromatischer Schutz: Frost"] = {
16392,
},
["Schuppenvertreibung"] = {
16404,
},
["Gruftskarabäen"] = {
16418,
16594,
16795,
1220529,
},
["Gruftskarabäus verwirren"] = {
16420,
},
["Vaelastrasz - Drachengestalt"] = {
16421,
},
["Gruftskarabäus-Selbstmord - Passiv"] = {
16423,
},
["Gruftskarabäus-Selbstmord"] = {
16424,
},
["Fremdartige töten Vater"] = {
16426,
},
["Schwarze Fäulnis"] = {
16448,
},
["Madenschleim"] = {
16449,
1302838,
},
["Urokdiener töten"] = {
16452,
},
["Freunde rufen"] = {
16457,
},
["Ghulseuche"] = {
16458,
},
["Schwärende Bisse"] = {
16460,
},
["Schleimdurchfall"] = {
16461,
},
["Kirtonos transformieren"] = {
16467,
},
["Muttermilch"] = {
16468,
},
["Beschworener Urok"] = {
16473,
},
["Krähenhorst-Spawner herstellen"] = {
16474,
},
["Blutwahnsinn"] = {
16487,
16488,
437713,
},
["Distelverbundenheit"] = {
16499,
},
["Winnas Kätzchen freigeben"] = {
16502,
},
["Verderbter Säbler - Falle"] = {
16507,
},
["Einschüchterndes Gebrüll"] = {
16508,
1242884,
},
["Corrupted Saber Visual (DND)"] = {
16510,
},
["Blutsturz"] = {
16511,
},
["Üble Gifte"] = {
16513,
},
["Worgwachposten"] = {
16527,
},
["Destroy Totems (PT)"] = {
16529,
},
["Glimmernetzschutz"] = {
16530,
},
["Schwächliches Skelett beschwören"] = {
16531,
},
["Glutseher - Objekt - Bild"] = {
16532,
},
["Glutseher - Start"] = {
16533,
},
["Glutseher - Schadensbonus"] = {
16534,
},
["Bastion"] = {
16538,
},
["Goretooths Befehle"] = {
16548,
},
["Tod durch Ertrinken"] = {
16555,
16563,
},
["Krähenhorstei stören (SCHNELL)"] = {
16556,
},
["Speer zerstören"] = {
16557,
16558,
},
["Urokdiener verschwinden"] = {
16562,
},
["Eitrige Galle"] = {
16574,
16575,
},
["Durchdringendes Kreischen"] = {
26379,
},
["Elementare Geschwindigkeit"] = {
16578,
},
["Blitzschlagbeherrschung"] = {
16579,
16580,
16581,
16582,
},
["Noggenfogger-Elixier"] = {
16591,
16593,
16595,
},
["Zombie beschwören"] = {
16590,
},
["Segen des Kriegshäuptlings"] = {
16609,
355366,
1304594,
},
["Klingenhaut"] = {
16610,
},
["Agammagans Kraft"] = {
16612,
},
["Löwenherz"] = {
16617,
},
["Geist des Windes"] = {
16618,
1255944,
1297994,
1317253,
},
["Quest - Temporaler Parasit Tod Beschwören"] = {
16619,
},
["Thoriumschildstachel"] = {
16624,
},
["Quest - Temporalen Parasiten beschwören #Nr. 2"] = {
16630,
},
["Quest - Temporalen Parasiten beschwören Nr. #3"] = {
16631,
},
["Vaelan - Spawns"] = {
16634,
},
["Berserkeransturm"] = {
16636,
1270802,
},
["Naturschaden erhöhen 34"] = {
16638,
},
["Verdichteter Schleifstein"] = {
16639,
},
["Verdichteter Gewichtsstein"] = {
16640,
},
["Verdichteter Wetzstein"] = {
16641,
},
["Pip ist Quickwit"] = {
16710,
},
["Geisterhaft"] = {
441927,
},
["Starten"] = {
16716,
16717,
},
["Pips Kürschner"] = {
16718,
},
["Pip-Generator beschwören"] = {
16721,
},
["Durability Damage (PT)"] = {
16722,
},
["Gewehr halten"] = {
16723,
},
["Arkanbeherrschung"] = {
16734,
16735,
16736,
16737,
16738,
},
["Pip Questgeber Ein"] = {
16743,
},
["Gewehr ziehen"] = {
16756,
},
["Arktische Reichweite"] = {
16757,
},
["Warosh-Kitzeln"] = {
16771,
},
["Mörserschuss"] = {
16786,
},
["Waroshs Teleport"] = {
16787,
},
["Wutschäumender Ärger"] = {
16791,
16792,
},
["Waroshs Transformation"] = {
16801,
},
["Großbrand"] = {
461216,
},
["Kopie von einfachem Teleportierer"] = {
16807,
},
["Spawn - Gallbrühschleimer"] = {
16809,
16865,
},
["Verbesserter Zorn"] = {
16814,
1302521,
},
["Reichweite der Natur"] = {
16819,
},
["Verbessertes Mondfeuer"] = {
16821,
},
["Schnellwandlung"] = {
16833,
},
["Verbesserte Dornen"] = {
16836,
16839,
16840,
},
["Mondschein"] = {
16845,
},
["Verbessertes Sternenfeuer"] = {
16850,
24480,
},
["Wilde Aggression"] = {
16858,
16859,
16860,
16861,
16862,
},
["Anmut der Natur"] = {
16880,
},
["Elixier der Riesen"] = {
16883,
},
["Beweglichkeit VIII"] = {
16885,
},
["Rüstung IV"] = {
16887,
},
["Intelligenz IX"] = {
16888,
},
["Großes Arkanelixier"] = {
16889,
},
["Regeneration IV"] = {
16890,
},
["Mondfuror"] = {
16896,
},
["Waffenbalance"] = {
16902,
16903,
16904,
16905,
16906,
},
["Verbesserte Wucherwurzeln"] = {
16918,
},
["Sternenfeuerbetäubung"] = {
16922,
},
["Dickes Fell"] = {
16929,
19609,
1306459,
},
["Brutaler Hieb"] = {
16940,
},
["Geschärfte Klauen"] = {
16942,
},
["Instinkt der Wildnis"] = {
16947,
},
["Blutraserei"] = {
16953,
16958,
16959,
403352,
412507,
445285,
},
["Schreddernde Angriffe"] = {
16966,
},
["Verbessertes Schreddern"] = {
16968,
},
["Raubtierschläge"] = {
16972,
},
["Wilde Attacke (Bär)"] = {
16979,
},
["Ungezähmte Wut"] = {
16998,
},
["Schnelligkeit der Wildnis"] = {
17002,
24867,
436892,
436893,
},
["Herz der Wildnis"] = {
17003,
},
["Rudelführer"] = {
17007,
24932,
1213939,
},
["Voodoo"] = {
17009,
},
["Magie verschlingen"] = {
19737,
19738,
19739,
},
["Agammagans Beweglichkeit"] = {
17013,
},
["Knochensplitter"] = {
17014,
},
["Feuerwasser der Winterfelle"] = {
17205,
},
["Schwertschmiedemeister"] = {
17039,
364164,
},
["Hammerschmiedemeister"] = {
17040,
364167,
},
["Axtschmiedemeister"] = {
17041,
364165,
},
[" Schwertschmiedemeister"] = {
17042,
},
[" Axtschmiedemeister"] = {
17043,
},
[" Hammerschmiedemeister"] = {
17044,
},
["Ruf erhöhen"] = {
27290,
27642,
434475,
434486,
},
["Verbessertes Mal der Wildnis"] = {
17050,
17051,
17053,
17054,
17055,
},
["Verfall"] = {
17052,
},
["Ingrimm"] = {
17056,
17057,
17099,
1238181,
},
["Faulende Würmer beschwören"] = {
17064,
},
["Naturalist"] = {
17069,
},
["Verbessertes Nachwachsen"] = {
17074,
},
["Verbesserter Wutanfall"] = {
17079,
17080,
17081,
17082,
},
["Spieler hat Distelbären freigelassen"] = {
17085,
},
["Atem"] = {
1297517,
},
["Geschenk der Natur"] = {
17104,
},
["Verbesserte Verjüngung"] = {
17111,
},
["Magathas Brandpulver"] = {
17117,
},
["Feingefühl"] = {
17118,
23545,
},
["Verbesserte Gelassenheit"] = {
17123,
},
["Pamelas Puppenfalle"] = {
17132,
},
["Modriger Foliant-Falle"] = {
17134,
19150,
},
["Onyxia Trans"] = {
17136,
},
["Port nach Haleh"] = {
17159,
},
["Port nach Mazthoril"] = {
17160,
},
["Wasserelementar beschwören"] = {
17162,
},
["Mechanischen Yeti zurückschicken"] = {
17163,
},
["Der blaue Drachenschwarm"] = {
17167,
467360,
},
["Halehs Wille"] = {
17168,
},
["Aasskarabäus beschwören"] = {
17169,
},
["Schattenschuss"] = {
29632,
},
["Alex' Kühnheit"] = {
17178,
},
["Verzaubertes Thorium"] = {
17180,
},
["Verzaubertes Leder"] = {
17181,
},
["Ras wird zu einem Jungen!"] = {
17186,
},
["Frostraunens Lebensblut"] = {
17189,
},
["Ras Frostraunen Bild Dummy"] = {
17190,
},
["Ruf des Helden"] = {
17200,
},
["Rächen"] = {
17202,
},
["Ziggurat ausbauen"] = {
17225,
17226,
},
["Untoten Skarabäus erwecken"] = {
17235,
},
["Besitz ergreifen"] = {
17250,
23307,
},
["Wildes Wachstum"] = {
17245,
446394,
},
["Besessen"] = {
17246,
},
["Geistheiler-Auferstehung"] = {
17251,
},
["Beißen"] = {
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
["Widerhallenden Schädel herstellen"] = {
17269,
},
["Knochenstaub herstellen"] = {
17270,
},
["Kanonenfeuer"] = {
1231639,
1233924,
1233926,
1233927,
},
["Annalen von Darrowshire' verzaubern"] = {
17285,
},
["Knockout"] = {
17307,
},
["Geist von Darrowshire beschwören"] = {
17310,
},
["Untotentöter 81"] = {
17319,
},
["Heilung erhöhen 84"] = {
17320,
},
["Geist Spawn-in"] = {
17321,
},
["Schattenreichweite"] = {
17322,
},
["Wildtiertöten 132"] = {
17324,
},
["Geistpartikel"] = {
17327,
},
["Portaleffekt: Sturmwind"] = {
17334,
},
["Argentumdämmerung"] = {
17351,
473666,
473687,
},
["Sturmschlag"] = {
17364,
410156,
},
["Egans Blaster"] = {
17372,
},
["Bogen erhöht"] = {
17369,
17818,
},
["Seele befreit"] = {
17370,
},
["Heilung erhöhen 44"] = {
17371,
},
["Balnazzar - Transformieren - Betäuben"] = {
17398,
},
["Dauerhafte Todesritterillusion"] = {
17400,
},
["Befreite Seele beschwören"] = {
17408,
},
["Schwarmwache des Anubisath beschwören"] = {
17430,
},
["Krieger des Anubisath beschwören"] = {
17431,
},
["Luftblasen"] = {
17441,
17442,
17443,
17775,
18733,
},
["Orakelsphäre beschwören"] = {
17449,
},
["Ruf - Rüstungsschmiedekunst"] = {
17451,
},
["Ruf - Waffenschmiedekunst"] = {
17452,
},
["Untotentöter 75"] = {
17457,
},
["Todespakt"] = {
1254017,
1254026,
},
["Totenerweckung"] = {
28353,
1220687,
1253408,
1259104,
1262023,
1303266,
},
["Wildtiertöten 48"] = {
17482,
},
["Wissen der Ahnen"] = {
17485,
},
["Wappen der Vergeltung"] = {
17496,
},
["Woge der Kraft"] = {
17499,
},
["Passive Unbeweglichkeit"] = {
17507,
},
["Untotentöter 108"] = {
17508,
28888,
},
["Pikkolo des Flammenfeuers"] = {
17512,
},
["Verteidigung erhöht"] = {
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
},
["Glasartiger Fokussierer"] = {
17529,
},
["Dauerhafte Schweine-Illusion"] = {
17533,
},
["Arkanschutz"] = {
21893,
},
["Steinschuppenöl"] = {
17551,
},
["Rezept: Erheblicher Heiltrank"] = {
17586,
},
["Portaleffekt: Ironforge"] = {
17607,
},
["Portaleffekt: Darnassus"] = {
17608,
},
["Portaleffekt: Orgrimmar"] = {
17609,
1325717,
},
["Portaleffekt: Thunder Bluff"] = {
17610,
},
["Portaleffekt: Undercity"] = {
17611,
},
["Rüstung erhöht 400"] = {
17617,
},
["Alchimistenstein"] = {
21399,
21400,
},
["Ruf - Caer Darrow"] = {
17621,
17681,
},
["Geister von Caer Darrow"] = {
17622,
},
["Onyxiawelpen beschwören"] = {
17646,
20172,
},
["Onyxiaspawner herstellen"] = {
17647,
},
["Aufgeben"] = {
17648,
},
["Aufgabe annehmen"] = {
17649,
},
["Bildprojektion"] = {
17651,
},
["Spektrale Projektionen beschwören"] = {
17653,
},
["Mörserstörung"] = {
17671,
},
["Spektralessenz beschwören"] = {
17672,
},
["Schemengestalt Bild"] = {
17673,
},
["Immun: Körperlich"] = {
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
["Despawn Spektrale Mitstreiter"] = {
17678,
},
["Schalentierfalle"] = {
17679,
},
["Geist Spawn-out"] = {
17680,
},
["Vollständiges Heilen"] = {
17683,
461992,
1222426,
1229013,
},
["Feuerschaden erhöhen 39"] = {
17684,
},
["Auszeit"] = {
17691,
},
["Summon Darrowshire Poltergeist (DND)"] = {
17694,
},
["Kritisch 10 erhöht"] = {
17713,
},
["Ausbruch"] = {
458407,
},
["Leiden"] = {
17736,
17753,
17754,
17755,
},
["Gossensprache"] = {
17737,
},
["Krankheit"] = {
1290235,
},
["Schlafender Peon"] = {
17743,
},
["Ziel zwingen - Tritt"] = {
17744,
},
["Feuerschaden erhöhen 23"] = {
17747,
},
["Peon treten"] = {
17748,
},
["Peon treten - Prolog"] = {
17749,
},
["Schatten verzehren"] = {
17776,
17855,
17856,
17857,
17859,
17860,
},
["Wolfskopfhelm Wut"] = {
17769,
29941,
},
["Wolfskopfhelm Energie"] = {
17770,
29940,
},
["Verbreiten"] = {
17772,
17774,
},
["Anstecknadel herstellen"] = {
17777,
},
["Katastrophe"] = {
17778,
},
["Teufelskonzentration"] = {
17783,
},
["Dunkle Macht"] = {
17788,
},
["Verbesserter Schattenblitz"] = {
17793,
},
["Verbesserte Verderbnis"] = {
17810,
24486,
},
["Verbesserter Feuerbrand"] = {
17815,
17833,
17834,
17835,
17836,
},
["Naturschaden erhöhen 29"] = {
17819,
},
["Arkanschaden erhöhen 23"] = {
17821,
},
["Arkanschaden erhöhen 24"] = {
17822,
},
["Arkanschaden erhöhen 26"] = {
17823,
},
["Arkanschaden erhöhen 27"] = {
17824,
},
["Arkanschaden erhöhen 29"] = {
17825,
},
["Arkanschaden erhöhen 30"] = {
17826,
},
["Arkanschaden erhöhen 31"] = {
17827,
},
["Arkanschaden erhöhen 33"] = {
17828,
},
["Arkanschaden erhöhen 34"] = {
17829,
},
["Arkanschaden erhöhen 36"] = {
17830,
},
["Arkanschaden erhöhen 37"] = {
17832,
},
["Arkanschaden erhöhen 39"] = {
17837,
},
["Arkanschaden erhöhen 40"] = {
17838,
},
["Arkanschaden erhöhen 41"] = {
17839,
},
["Arkanschaden erhöhen 43"] = {
17840,
},
["Arkanschaden erhöhen 44"] = {
17841,
},
["Arkanschaden erhöhen 46"] = {
17842,
},
["Arkanschaden erhöhen 47"] = {
17844,
},
["Arkanschaden erhöhen 49"] = {
17845,
},
["Arkanschaden erhöhen 50"] = {
17846,
},
["Arkanschaden erhöhen 51"] = {
17847,
},
["Arkanschaden erhöhen 53"] = {
17848,
},
["Arkanschaden erhöhen 54"] = {
17849,
},
["Schattenportal"] = {
17863,
17939,
17943,
17944,
17946,
17948,
17950,
},
["Feuerschaden erhöhen 24"] = {
17866,
},
["Feuerschaden erhöhen 26"] = {
17867,
},
["Feuerschaden erhöhen 27"] = {
17868,
},
["Feuerschaden erhöhen 30"] = {
17869,
},
["Feuerschaden erhöhen 31"] = {
17870,
},
["Feuerschaden erhöhen 33"] = {
17871,
},
["Feuerschaden erhöhen 34"] = {
17872,
},
["Feuerschaden erhöhen 36"] = {
17873,
},
["Feuerschaden erhöhen 37"] = {
17874,
},
["Feuerschaden erhöhen 40"] = {
17875,
},
["Feuerschaden erhöhen 41"] = {
17876,
},
["Feuerschaden erhöhen 43"] = {
17878,
},
["Feuerschaden erhöhen 44"] = {
17879,
},
["Feuerschaden erhöhen 46"] = {
17880,
},
["Feuerschaden erhöhen 47"] = {
17881,
},
["Feuerschaden erhöhen 49"] = {
17882,
},
["Feuerschaden erhöhen 50"] = {
17884,
},
["Feuerschaden erhöhen 51"] = {
17885,
},
["Feuerschaden erhöhen 53"] = {
17886,
},
["Feuerschaden erhöhen 54"] = {
17887,
},
["Zerstörerische Reichweite"] = {
17917,
},
["Peinigende Flammen"] = {
17927,
},
["Glutsturm"] = {
17954,
},
["Verderben"] = {
17959,
1276379,
},
["Kodoknochenfalle"] = {
17960,
},
["Scharlachrote Illusion"] = {
1231929,
},
["Zerreißendes Spalten"] = {
17963,
25174,
},
["Naturschaden erhöhen 23"] = {
17987,
},
["Naturschaden erhöhen 24"] = {
17988,
},
["Naturschaden erhöhen 26"] = {
17989,
},
["Naturschaden erhöhen 27"] = {
17990,
},
["Naturschaden erhöhen 30"] = {
17991,
},
["Naturschaden erhöhen 31"] = {
17992,
},
["Naturschaden erhöhen 33"] = {
17993,
},
["Naturschaden erhöhen 36"] = {
17994,
},
["Naturschaden erhöhen 37"] = {
17995,
},
["Naturschaden erhöhen 39"] = {
17996,
},
["Naturschaden erhöhen 40"] = {
17997,
},
["Naturschaden erhöhen 41"] = {
17998,
},
["Naturschaden erhöhen 43"] = {
17999,
},
["Naturschaden erhöhen 44"] = {
18000,
},
["Naturschaden erhöhen 46"] = {
18001,
},
["Naturschaden erhöhen 47"] = {
18002,
},
["Naturschaden erhöhen 49"] = {
18003,
},
["Naturschaden erhöhen 50"] = {
18004,
},
["Naturschaden erhöhen 51"] = {
18005,
},
["Naturschaden erhöhen 53"] = {
18006,
},
["Naturschaden erhöhen 54"] = {
18007,
},
["Schattenschaden erhöhen 26"] = {
18008,
},
["Schattenschaden erhöhen 27"] = {
18009,
},
["Schattenschaden erhöhen 29"] = {
18010,
},
["Schattenschaden erhöhen 30"] = {
18011,
},
["Schattenschaden erhöhen 31"] = {
18012,
},
["Schattenschaden erhöhen 33"] = {
18013,
},
["Schattenschaden erhöhen 34"] = {
18014,
},
["Schattenschaden erhöhen 36"] = {
18015,
},
["Schattenschaden erhöhen 37"] = {
18016,
},
["Schattenschaden erhöhen 39"] = {
18017,
},
["Schattenschaden erhöhen 40"] = {
18018,
},
["Schattenschaden erhöhen 41"] = {
18019,
},
["Schattenschaden erhöhen 43"] = {
18020,
},
["Schattenschaden erhöhen 44"] = {
18021,
},
["Schattenschaden erhöhen 46"] = {
18022,
},
["Schattenschaden erhöhen 47"] = {
18023,
},
["Schattenschaden erhöhen 49"] = {
18024,
},
["Schattenschaden erhöhen 50"] = {
18025,
},
["Schattenschaden erhöhen 51"] = {
18026,
},
["Schattenschaden erhöhen 53"] = {
18027,
},
["Schattenschaden erhöhen 54"] = {
18028,
},
["Heilung erhöhen 35"] = {
18029,
25067,
},
["Heilung erhöhen 37"] = {
18030,
},
["Heilung erhöhen 40"] = {
18031,
},
["Heilung erhöhen 42"] = {
18032,
},
["Heilung erhöhen 46"] = {
18033,
},
["Heilung erhöhen 48"] = {
18034,
},
["Heilung erhöhen 51"] = {
18035,
},
["Heilung erhöhen 55"] = {
18036,
22748,
},
["Heilung erhöhen 57"] = {
18037,
},
["Heilung erhöhen 59"] = {
18038,
},
["Heilung erhöhen 62"] = {
18039,
},
["Heilung erhöhen 64"] = {
18040,
},
["Heilung erhöhen 66"] = {
18041,
},
["Heilung erhöhen 68"] = {
18042,
},
["Heilung erhöhen 70"] = {
18043,
},
["Heilung erhöhen 73"] = {
18044,
},
["Heilung erhöhen 75"] = {
18045,
},
["Heilung erhöhen 77"] = {
18046,
},
["Heilung erhöhen 79"] = {
18047,
},
["Heilung erhöhen 81"] = {
18048,
},
["Angriffskraft 200"] = {
18060,
},
["1H-Schwert erhöht"] = {
18061,
},
["Ausweichen erhöht 8"] = {
18062,
},
["Parieren erhöht 5"] = {
18063,
},
["Blocken erhöht 20"] = {
18064,
},
["Trefferchance erhöht 10"] = {
18066,
},
["Wildtiertöten 45"] = {
18067,
},
["Rüstung erhöht 270"] = {
18068,
},
["Rüstung erhöht 160"] = {
18069,
},
["Erdbohrersäure"] = {
18070,
},
["Untotentöter 30"] = {
18074,
1298407,
},
["Wildtiertöten 72"] = {
18076,
},
["Dämonentöten 33"] = {
18079,
},
["Wildtiertöten 21"] = {
18080,
},
["Dämonentöten 78"] = {
18087,
},
["Einbruch der Nacht"] = {
18094,
},
["Apokalypse"] = {
460885,
463903,
463911,
},
["Untotentöter 45"] = {
18098,
},
["Wildtiertöten 39"] = {
18109,
},
["Vorführraum - Studenten transformieren"] = {
18110,
18115,
},
["Manifestation der Säuberung"] = {
18113,
},
["Kirtonos Gargoyle Passiv"] = {
18116,
},
["Nachwirkung"] = {
18119,
},
["Gesegnete Sonnenfrucht"] = {
18125,
},
["Verbesserter Feuerblitz"] = {
18126,
18127,
},
["Verbesserte Schmerzenspeitsche"] = {
18128,
18129,
},
["Verwüstung"] = {
18130,
1214037,
},
["Intensität"] = {
18135,
},
["GM Only ON"] = {
18139,
},
["Gesegneter Sonnenfruchtsaft"] = {
18141,
},
["Arbeiter transformieren"] = {
18142,
},
["Ziel zwingen - Tritt mit Einschlag"] = {
18145,
},
["Kodokombobulator"] = {
18172,
18269,
18362,
18377,
18793,
},
["Untoten Verheerer beschwören"] = {
18166,
},
["Verbesserter Fluch der Schwäche"] = {
18179,
18180,
18181,
},
["Verbesserter Aderlass"] = {
18182,
},
["Vatertierselbstmord"] = {
18184,
},
["Rüstung erhöht 180"] = {
18188,
},
["Rüstung erhöht 140"] = {
18190,
},
["Ausdauer erhöht"] = {
18191,
},
["Beweglichkeit erhöht"] = {
18192,
},
["Willenskraft erhöht"] = {
18193,
},
["Manaregeneration"] = {
18194,
},
["Rüstung erhöht 220"] = {
18195,
},
["Untotentöter 66"] = {
18198,
},
["Wildtiertöten 24"] = {
18201,
},
["Wildtiertöten 60"] = {
18207,
},
["Test Wachsen"] = {
18209,
},
["Test Schrumpfen"] = {
18210,
},
["Dämonentöten 99"] = {
18212,
},
["Grimmige Reichweite"] = {
18218,
},
["Gesundheitsregeneration"] = {
18222,
},
["Fachmännisches Angeln"] = {
18249,
},
["Kochfachmann"] = {
18261,
},
["Blutläufer rufen"] = {
18262,
},
["Schattenbeherrschung"] = {
18271,
},
["Rüstung erhöht 210"] = {
18281,
},
["Dummyzauber"] = {
18282,
},
["Verbesserter Fluch der Erschöpfung"] = {
18310,
18311,
18312,
18313,
},
["Verhinderungsruf"] = {
18328,
},
["Spuk"] = {
18347,
},
["Poltergeist Periodic Schedule (DND)"] = {
18348,
},
["Poltergeist Periodic (DND)"] = {
18349,
},
["Dämmerungstrickfalle erstellen"] = {
18367,
},
["Stoß"] = {
18368,
19644,
19730,
},
["Aynashas Wurzel"] = {
18373,
},
["Aynashas Pfeil"] = {
18375,
},
["Poltergeist Despawn (DND)"] = {
18380,
},
["Kritischer Zauber erhöht"] = {
18382,
18384,
23433,
23434,
23570,
1223455,
},
["Poltergeist Despawn Schedule (DND)"] = {
18383,
},
["Onyxia"] = {
18387,
},
["Schaden5"] = {
18389,
},
["Schaden6"] = {
18390,
},
["Tempoexplosion"] = {
18391,
25184,
},
["Absitzschuss"] = {
18395,
},
["Runenstoffballen"] = {
18401,
},
["Runenstoffgürtel"] = {
18402,
},
["Zum Schweigen gebracht - Tritt"] = {
18425,
1324485,
},
["Aggression"] = {
18427,
},
["Schwebeflug des Drachen"] = {
18430,
},
["Dummy - Auslöser 2"] = {
18433,
},
["Entschwinden-Reinigung"] = {
18461,
},
["Arkane Meditation"] = {
18462,
},
["Gegenzauber - zum Schweigen gebracht"] = {
1324401,
1329553,
},
["Untergebenen beschwören"] = {
18476,
},
["Berserkerwut"] = {
18499,
},
["Flügelstoß"] = {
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
["Göttlicher Furor"] = {
18530,
},
["Ritual der Verdammnis"] = {
18541,
20700,
},
["Turbogang"] = {
18546,
},
["Mentale Stärke"] = {
18551,
},
["Runenstoffverband"] = {
18629,
18631,
},
["Schwerer Runenstoffverband"] = {
18630,
},
[" Schwerer Runenstoffverband"] = {
18632,
},
["Zielattrappe - Ereignis 001"] = {
18634,
},
["Marduk den Schwarzen beschwören"] = {
18650,
},
["Mörserbelebung"] = {
18655,
},
["Arajs Phylakterium"] = {
18661,
},
["Verderbter Redpath"] = {
18666,
},
["Alle Widerstandsarten erhöht 01"] = {
18672,
},
["Alle Widerstandsarten erhöht 02"] = {
18673,
},
["Alle Widerstandsarten erhöht 03"] = {
18674,
},
["Alle Widerstandsarten erhöht 04"] = {
18675,
},
["Alle Widerstandsarten erhöht 05"] = {
18676,
},
["Alle Widerstandsarten erhöht 06"] = {
18677,
},
["Alle Widerstandsarten erhöht 07"] = {
18678,
},
["Alle Widerstandsarten erhöht 08"] = {
18679,
},
["Alle Widerstandsarten erhöht 09"] = {
18680,
},
["Alle Widerstandsarten erhöht 10"] = {
18681,
},
["Alle Widerstandsarten erhöht 11"] = {
18682,
},
["Alle Widerstandsarten erhöht 12"] = {
18683,
},
["Alle Widerstandsarten erhöht 13"] = {
18684,
},
["Alle Widerstandsarten erhöht 14"] = {
18685,
},
["Alle Widerstandsarten erhöht 15"] = {
18686,
},
["Alle Widerstandsarten erhöht 16"] = {
18687,
},
["Alle Widerstandsarten erhöht 17"] = {
18688,
},
["Alle Widerstandsarten erhöht 18"] = {
18689,
},
["Alle Widerstandsarten erhöht 19"] = {
18690,
},
["Alle Widerstandsarten erhöht 20"] = {
18691,
},
["Verbesserter Gesundheitsstein"] = {
18692,
18693,
},
["Verbesserter Wichtel"] = {
18694,
},
["Dämonische Umarmung"] = {
18697,
},
["Fluch des Dunkelmeisters"] = {
18702,
},
["Verbesserte Lebenslinie"] = {
18703,
},
["Verbesserter Leerwandler"] = {
18705,
},
["Meister der Beschwörung"] = {
18709,
},
["Teuflische Vitalität"] = {
18731,
},
["Blue Dragon Immunity (PT)"] = {
18747,
},
["Verbesserte Sayaad"] = {
18754,
},
["Meister der Herbeizauberung"] = {
18757,
18758,
},
["Verbesserter Feuerstein"] = {
18767,
18768,
},
["Unheilige Macht"] = {
18769,
},
["Verbesserter Zauberstein"] = {
18774,
18775,
},
["Junger Tirion"] = {
18794,
},
["Schlafender Peon (Betäubt-Emoticon)"] = {
18795,
},
["Licht Test"] = {
18800,
},
["TESTT"] = {
18801,
},
["Taelans Leiden"] = {
18810,
18811,
},
["Einsicht"] = {
1299796,
},
["Verbessertes Dämon unterwerfen"] = {
18821,
18822,
18823,
18824,
18825,
},
["Verbessertes Omen der Pein"] = {
18827,
},
["DIABLO"] = {
18873,
},
["Zielattrappe - Ereignis 002"] = {
18907,
},
["Sandsturm auflösen"] = {
18908,
},
["Silithid auslösen"] = {
18936,
},
["Doppelangriff"] = {
18941,
469122,
469123,
},
["Doppel-Angriff"] = {
18943,
19194,
19817,
19818,
},
["Schmettern"] = {
18944,
1331318,
},
["Das Löwenhorn von Stormwind"] = {
18946,
},
["Unsichtbarkeitserkennung und Verstohlenheitentdeckung"] = {
18950,
368431,
1233736,
1234196,
},
["Geistpartikel (grün)"] = {
18951,
},
["Ranshalla Warten"] = {
18953,
},
["Ranshalla Despawn"] = {
18954,
},
["Ranshallas Fackelfalle"] = {
18955,
1312128,
},
["Ratte Aggro Klar"] = {
18959,
18967,
},
["Teleportieren: Moonglade"] = {
19027,
},
["Taelan Tod"] = {
18969,
},
["Selbstbetäubung - (nur Bild)"] = {
18970,
},
["Nachricht für den Großinquisitor"] = {
18971,
},
["Tirion-Nachricht an Isillien"] = {
18973,
},
["Selbst-Auferstehung"] = {
18976,
},
["Frost"] = {
367071,
1306518,
},
["Stille widerstehen 05"] = {
18985,
},
["Geist von Mondklaue"] = {
18986,
},
["Reliktbündel herstellen"] = {
18988,
},
["Ranshallas Altarfalle"] = {
18993,
},
["Ranshalla - Wildekin binden"] = {
18994,
},
["Kodoreiten"] = {
18995,
18996,
},
["Tirion-Nachricht an Isillien 002"] = {
18997,
},
["Menschlichen Schädel beschwören"] = {
19031,
},
["Menschlichen Schädel werfen"] = {
19032,
},
["Ruf des Pesthunds"] = {
19033,
},
["Geschmeidiger unverwüstlicher Balg"] = {
19047,
},
["Unverwüstliches Rüstungsset"] = {
19058,
},
["Eroberte Seele beschwören"] = {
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
["Xabraxxis-Dämonentasche"] = {
19127,
},
["Massives Beben"] = {
19129,
},
["Schildattacke"] = {
19131,
},
["Mächtiger Draufschlag"] = {
19132,
},
["Avatar"] = {
19135,
24646,
},
["Sturmblitz"] = {
20685,
},
["Humanoidentöten"] = {
19151,
19152,
19153,
},
["Wilde Schläge"] = {
19159,
},
["Muster: Vulkanische Gamaschen"] = {
19169,
},
["Einfangen"] = {
19184,
19185,
465230,
},
["Hass bis 90%"] = {
19195,
},
["Ansturm"] = {
19196,
25787,
464250,
},
["Muster: Teufelssaurierstulpen"] = {
19204,
},
[" Muster: Onyxiaschuppenumhang"] = {
19213,
},
["Woge 2"] = {
19223,
},
["Zergling"] = {
19226,
19227,
},
["Verbessertes Zurechtstutzen"] = {
19228,
19229,
},
["Panda"] = {
19230,
},
["Falleneffizienz"] = {
19239,
},
["Zaubersperre"] = {
19648,
19650,
},
["Überlebenskünstler"] = {
19255,
},
["Abschreckung"] = {
19263,
},
["Lavaatem"] = {
444680,
444682,
},
["Verbessertes Totstellen"] = {
19286,
19287,
},
["Sicherer Stand"] = {
19290,
},
["Gegenangriff"] = {
19306,
20909,
20910,
1242634,
},
["Heimtückischer Biss"] = {
19319,
1263129,
},
["Züchtigung"] = {
19337,
},
["MHTest03"] = {
19362,
},
["Erdstampfer"] = {
19364,
462259,
1310189,
},
["Infizierten Moosschinder beschwören"] = {
19368,
},
["Tötungstrieb"] = {
19370,
},
["Überlebenstaktik"] = {
19376,
},
["Wildtiertöten 33"] = {
19380,
},
["Nahkampf-Spezialisierung"] = {
19381,
19382,
19383,
19384,
19385,
},
["Lavabrut beschwören"] = {
19392,
},
["Gordunnitruhe beschwören (PLUNDER)"] = {
19394,
},
["Gordunnifalle"] = {
19395,
},
["Verbrennen"] = {
19396,
19397,
415750,
},
["Verbesserter erschütternder Schuss"] = {
19407,
19410,
22915,
24465,
28445,
1324511,
},
["Panik"] = {
1230576,
},
["Lavabombe"] = {
19411,
20474,
},
["Effizienz"] = {
19416,
},
["Verbessertes Mal des Jägers"] = {
19421,
},
["Tödliche Angriffe"] = {
19426,
},
["Gezielter Schuss"] = {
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
["Mondstoffstiefel"] = {
19435,
19437,
},
["Lavabomben-Despawn"] = {
19436,
},
["Raserei"] = {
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
468183,
1215755,
},
["Ei des Zoraschwarms"] = {
19453,
},
["Verbesserter arkaner Schuss"] = {
19454,
},
["Wespe des Zoraschwarms"] = {
19459,
},
["Sperrfeuer"] = {
19461,
},
["Verbesserter Schlangenbiss"] = {
19464,
24467,
},
["Berserkerattacke"] = {
19471,
22886,
26561,
460765,
460766,
460767,
},
["Zauber 'Nagastatue'"] = {
19473,
},
["Besudeltes Blut"] = {
19661,
19662,
19663,
19664,
},
["Paranoia"] = {
19481,
},
["Majordomus-Teleporter - Bild"] = {
19484,
470665,
},
["Todbringende Schüsse"] = {
19485,
},
["Antimagiepuls"] = {
19492,
29462,
29463,
},
["Falkenauge"] = {
19498,
},
["Kränkliches Tier-Aura"] = {
19502,
},
["Distanzwaffen-Spezialisierung"] = {
19507,
442891,
},
["Wutanfall-Auslöser"] = {
19515,
},
["Majordomus-Teleporter"] = {
19527,
},
["Verbesserter Aspekt des Affen"] = {
19549,
},
["Tödliche Aspekte"] = {
19552,
},
["Verbesserte Augen des Wildtiers"] = {
19557,
19558,
},
["Knirschkiefer beschwören"] = {
19561,
},
["Salzstreuer"] = {
19567,
},
["Trennen"] = {
19569,
19570,
},
["Geistermagneten zerstören"] = {
19571,
},
["Verbessertes Tier heilen"] = {
19572,
},
["Zorn des Wildtiers"] = {
19574,
1310831,
},
["Geistbande"] = {
20917,
20926,
24592,
1231854,
1231855,
1231858,
1231859,
},
["Belastbarkeit-Ausbildung"] = {
19583,
},
["Wildtierdisziplin"] = {
19590,
},
["Eierexplosion"] = {
19593,
},
["Erhöhte Tiergeschwindigkeit"] = {
19596,
},
["Wildtierzorn"] = {
19603,
19604,
19605,
19606,
19607,
19608,
},
["Despawn-Zaubernder"] = {
19614,
451227,
},
["Flammen beschwören"] = {
19629,
},
["Flammen anstacheln"] = {
19635,
},
["Feuerblüte"] = {
19636,
1272490,
},
["Silberdietrich"] = {
19666,
},
["Golddietrich"] = {
19667,
},
["Echtsilberdietrich"] = {
19668,
},
["Arkanitdietrich"] = {
19657,
19669,
},
["Wilde Attacke"] = {
19675,
414920,
414921,
414923,
414925,
1238122,
1238124,
1243805,
},
["Wildtiertöten 18"] = {
19691,
},
["Satt"] = {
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
["Hass bis 50%"] = {
19707,
},
["Reitersoldaten wiederauferstehen lassen"] = {
19721,
},
["Scharlachroten Reitersoldaten beschwören"] = {
19722,
},
["Hochentwickelte Zielattrappe - Ereignis 003"] = {
19723,
},
["Reitersoldat Ping"] = {
19749,
},
["Aynashas Bogen"] = {
19767,
},
["Gizeltons Karawane"] = {
19768,
19770,
},
["Sägebiss"] = {
19771,
},
["Elementarfeuer"] = {
19773,
20563,
},
["Rüstung erhöht 110"] = {
19787,
},
["Dichtes Sprengpulver"] = {
19788,
},
["Fackel der Vergeltung herbeizaubern"] = {
19797,
},
["Arkanitdrachling beschwören"] = {
19802,
27602,
},
["Arkanitdrachling"] = {
23052,
23074,
},
["Selbstverletzung"] = {
19806,
},
["Meisterliche Zielattrappe Effekt"] = {
19808,
},
["Meisterliche Zielattrappe Passiv"] = {
19809,
},
["Selbstverletzung beim Spawnen"] = {
19810,
},
["Rückschlag"] = {
19813,
26027,
28405,
28438,
30056,
446489,
},
["Arkane Bombe"] = {
466357,
},
["Legionär der Pechschwingen beschwören"] = {
19826,
},
["Magier der Pechschwingen beschwören"] = {
19827,
},
["Drachenbrut der Todeskrallen beschwören"] = {
19828,
},
["Großdrachenkugel"] = {
19869,
23021,
462518,
1233003,
},
["Verbesserter Drohruf"] = {
19870,
19871,
24456,
},
["Ei zerstören"] = {
19873,
},
["Dämonen aufspüren"] = {
19878,
},
["Drachkin aufspüren"] = {
19879,
},
["Elementare aufspüren"] = {
19880,
},
["Riesen aufspüren"] = {
19882,
},
["Untote aufspüren"] = {
19884,
},
["Verborgenes aufspüren"] = {
19885,
},
["Schaden7"] = {
19901,
},
["Test Enchant Weapon Flame"] = {
19927,
},
["Selbst befrieden"] = {
19951,
440108,
1237720,
},
["Überragende Stärke"] = {
19984,
},
["Überragende Willenskraft"] = {
19986,
},
["Große Werte"] = {
19988,
},
["Überragende Beweglichkeit"] = {
19989,
},
["Erhebliche Ausdauer"] = {
19990,
},
["Erhebliche Intelligenz"] = {
19991,
},
["Großer Widerstand"] = {
19992,
},
["Windsor Dismisses Horse DND"] = {
20000,
},
["Mercutio Horse Dummy DND"] = {
20001,
},
["Intelligenz 15"] = {
20002,
},
["Willenskraft 15"] = {
20003,
},
["Einhüllende Flammen"] = {
1297589,
},
["Immunitätseffekt: Spott"] = {
20027,
},
["Tammras Schössling"] = {
20041,
},
["Verbesserter Segen der Macht"] = {
20042,
20045,
20046,
20047,
20048,
},
["Verbesserte Aura der Vergeltung"] = {
20091,
20092,
},
["Segnung"] = {
20101,
},
["BM Only OFF"] = {
20114,
},
["BM Only ON"] = {
20115,
},
["Weihe"] = {
437884,
},
["Überzeugung"] = {
20117,
},
["Verschanzen"] = {
20127,
20128,
},
["Verbesserte Aura der Hingabe"] = {
20138,
},
["Schlachtzug-Stärkungszauber Feuer"] = {
20173,
},
["Gunst des Hüters"] = {
20174,
},
["Abrechnung"] = {
20177,
20178,
1326084,
},
["Richturteil des Lichts"] = {
28775,
},
["Verbesserter Segen der Rettung"] = {
20194,
20195,
},
["Einhandwaffen-Spezialisierung"] = {
20196,
},
["Arkanitrute"] = {
20201,
},
["Spiritueller Fokus"] = {
20205,
},
["Illumination"] = {
20210,
20272,
1310908,
},
["Gnomen-Ingenieur"] = {
20219,
},
["Gnomen-Ingenieurskunst"] = {
20220,
},
["Goblin-Ingenieurskunst"] = {
20221,
},
["Goblin-Ingenieur"] = {
20222,
},
["Verbesserte Siegel"] = {
20224,
},
["Aggro"] = {
20226,
22701,
22764,
22765,
474220,
},
["Gegenschlag"] = {
20230,
20240,
22857,
22858,
468071,
},
["Heilendes Licht"] = {
20237,
},
["Verwüsten"] = {
20243,
403195,
403196,
403355,
},
["Verbesserter Segen der Weisheit"] = {
20244,
20245,
},
["Verbesserter Lichtblitz"] = {
20249,
20250,
20251,
},
["Abfangen"] = {
20252,
20616,
20617,
27577,
27826,
427745,
},
["Betäubung abfangen"] = {
20253,
20614,
20615,
427746,
},
["Verbesserte Aura der Konzentration"] = {
20254,
},
["Göttliche Weisheit"] = {
20257,
},
["Göttliche Stärke"] = {
20262,
},
["Spieler beschwören"] = {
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
["Verbessertes Siegel des Kreuzfahrers"] = {
20335,
20336,
20337,
},
["Dauerhaftes Richturteil"] = {
20359,
20360,
20361,
},
["Label: Lila Wolke"] = {
20367,
},
["Label: Rote Schädel"] = {
20368,
},
["Label: Lila Ball"] = {
20369,
},
["Label: Rotes Leuchten"] = {
20370,
},
["Label: Grünes Leuchten"] = {
20371,
},
["Label: Herzen"] = {
20372,
},
["Label: Schlaf"] = {
20373,
},
["Label: Pfeil"] = {
20374,
},
["Lady Prestor Transforms DND"] = {
20409,
},
["Label: Löschen"] = {
20410,
},
["Betrunkene Boxencrew"] = {
20436,
},
["Windsor Death DND"] = {
20465,
},
["Lady Prestor Despawns DND"] = {
20466,
},
["Verbesserter Zorn der Gerechtigkeit"] = {
20468,
},
["Lebende Bombe"] = {
401731,
},
["Armageddon"] = {
20478,
461121,
461862,
},
["Garr Rüstungschwächungszauber"] = {
20481,
},
["Feueranbeter Ausbruch-Auslöser"] = {
20482,
},
["Verbesserter Hammer der Gerechtigkeit"] = {
20487,
},
["Resonitkristall"] = {
20492,
},
["Ritual der Verdammnis Auslöser Effekt"] = {
20493,
},
["Lavabombe beschwören 1"] = {
20494,
},
["Lavabombe beschwören 2"] = {
20495,
},
["Verbesserte Berserkerwut"] = {
20500,
23690,
},
["Verbessertes Hinrichten"] = {
20502,
},
["Verbessertes Abfangen"] = {
20504,
},
["Magmakin beschwören"] = {
20506,
},
["Magmakin verwirren"] = {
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
["Mor'rogal verzaubern"] = {
20528,
},
["Schleichen der Kundschafter von Ashenvale"] = {
20540,
},
["Fass!"] = {
20541,
467883,
467884,
467885,
},
["Wüterich anlocken"] = {
20544,
},
["Höllenbestien Spawn-Auslöser"] = {
20546,
},
["Selbst festwurzeln"] = {
20548,
470009,
1290732,
},
["Grüner Daumen"] = {
20552,
1312643,
1312650,
},
["Golemaggs Vertrauen"] = {
20553,
20556,
},
["Berserker"] = {
20554,
1287747,
23505,
24378,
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
1286304,
1289125,
1331089,
},
["Wildtierschlächter"] = {
20557,
456347,
},
["Ragnaros Abtauchen Bild"] = {
20567,
},
["Kochendes Blut"] = {
20572,
},
["Wild"] = {
20574,
},
["Befehlsgewalt"] = {
20575,
20576,
21563,
},
["Kannibalismus"] = {
20577,
20578,
},
["Schattenmimik"] = {
20580,
1289453,
1294462,
1307132,
1310023,
},
["Irrwischgeist"] = {
20585,
},
["Der immervolle Becher des struppigen John"] = {
20590,
},
["Entfesselungskünstler"] = {
20589,
},
["Wacher Geist"] = {
20591,
1259802,
1259803,
},
["Technologist"] = {
20593,
},
["Unbeugsamkeit"] = {
20598,
},
["Wachsamkeit"] = {
20600,
426972,
426975,
427068,
463518,
},
["Untotentöter 15"] = {
20606,
1298406,
},
["Erhöhter Stab"] = {
20607,
24921,
},
["Test Mod Water Breathing (PT)"] = {
20624,
},
["Ritual der Verdammnis-Opferung"] = {
20625,
},
["Mittleres Leder"] = {
20648,
},
["Schweres Leder"] = {
20649,
},
["Dickes Leder"] = {
20650,
},
["Phantimillusion beschwören"] = {
20671,
},
["Wasserelementarer beschwören"] = {
20681,
},
["Sternenregen"] = {
439768,
457845,
457846,
1294721,
},
["Sengpfeil"] = {
29624,
},
["Verlorenes Amulett beschwören"] = {
20693,
},
["Treantverbündete beschwören"] = {
20702,
447586,
},
["Emoticon Status Bereit"] = {
20708,
},
["Innerer Mut 20"] = {
20710,
},
["Geist der Erlösung"] = {
20711,
27792,
27795,
},
["Emoticon - ZauberWirkenOmni"] = {
20715,
},
["Emoticon - ZauberWirkenGerichtet"] = {
20718,
},
["Katzenhafte Anmut"] = {
20719,
},
["Großer Drachentöter 25"] = {
20725,
20726,
},
["Wildtiertöten 15"] = {
20731,
20877,
},
["Angriffskraft 15"] = {
20732,
446450,
},
["Karangs Banner-Aura beschwören"] = {
20746,
},
["Karangs Banner zerstören"] = {
20783,
20786,
},
["Charm Tolerance (DND)"] = {
20785,
},
["Totemkorb der Fäulnisklauen beschwören"] = {
20818,
},
["Dämonentöten 30"] = {
20858,
},
["Waffe des Felsbeißers Spotten"] = {
20859,
},
["Waffe des Felsbeißers Proc"] = {
20860,
20865,
20866,
20867,
20868,
20870,
20871,
},
["Muglash Warten"] = {
20861,
},
["Muglash Despawn"] = {
20862,
},
["Muglashs Kohlenpfannen-Falle"] = {
20863,
},
["1% 1 Sek. lang betäuben"] = {
20884,
},
["Vitalität"] = {
29140,
},
["Großer Wildtiertöter 25"] = {
20891,
20893,
},
["Unsterbliche Seele"] = {
20939,
},
["Riesenjäger A"] = {
20987,
},
["Verbündeter der Natur"] = {
20988,
21925,
21926,
21927,
21928,
21938,
},
["Schnelligkeit – Passiv"] = {
21009,
},
["Erhöhter Schildhandschaden 10"] = {
21012,
},
["Angriffskraft Distanz 60"] = {
21013,
},
["Funke"] = {
1306610,
1307644,
},
["Melodious Rapture Visual (DND)"] = {
21051,
},
["Monty Bashes Rats (DND)"] = {
21052,
},
["Seele fangen"] = {
21053,
},
["Rüstung zerschmettern"] = {
21055,
22426,
},
["Theradrimsteinling beschwören"] = {
21057,
21809,
},
["Eitriger Atem"] = {
21061,
21080,
},
["Conjure Milton (DND)"] = {
21078,
},
["Ermutigung"] = {
21086,
},
["Immunität"] = {
21087,
},
["Verbesserte arkane Intelligenz"] = {
24489,
},
["Vergeltendes Schmettern"] = {
21089,
},
["Champion"] = {
21090,
},
["Trennungsangst"] = {
21094,
23487,
},
["Unterkühlen"] = {
1327990,
},
["Eleganten Brief herbeizaubern"] = {
21100,
},
["Ragnaros Abtauchen Verblassen"] = {
21107,
},
["Söhne der Flamme beschwören"] = {
21108,
},
["Sohn der Flamme B beschwören"] = {
21110,
},
["Sohn der Flamme C beschwören"] = {
21111,
},
["Sohn der Flamme D beschwören"] = {
21112,
},
["Sohn der Flamme E beschwören"] = {
21113,
},
["Sohn der Flamme F beschwören"] = {
21114,
},
["Sohn der Flamme G beschwören"] = {
21115,
},
["Sohn der Flamme H beschwören"] = {
21116,
},
["Sohn der Flamme A beschwören"] = {
21117,
},
["Maraudon-Portal"] = {
21128,
},
["Aura des Kampfes"] = {
21129,
21174,
},
["Griff des Befehls"] = {
21130,
21172,
},
["Macht von Ragnaros"] = {
21154,
},
["Kampfhaltung Passiv"] = {
21156,
},
["Dunkles Kanalisieren"] = {
21157,
1300424,
1307178,
},
["Lavaeruption"] = {
409952,
1296959,
1297001,
},
["Polierte Rüstung"] = {
21163,
},
["Schneeball"] = {
21167,
25995,
25996,
},
["Aerie-Greif Schweben"] = {
21173,
},
["Spinnenwurst"] = {
21175,
},
["Rogue Passive (DND)"] = {
21184,
},
["Rückgratschnitter"] = {
21186,
461699,
},
["Ruf bei den Stormpike +5"] = {
21187,
},
["Aerie-Greif Tempo-Stärkungszauber"] = {
21190,
},
["Schneidereimuster - Mondstoffstiefel"] = {
21207,
},
["Feuer- & Eiskanalisierung"] = {
21227,
},
["Arkane Geschosse +1"] = {
21228,
},
["Frostblitz, verbessert"] = {
21229,
},
["Feuerball, verbesserter SLZ"] = {
21230,
},
["Ruf des Nether"] = {
21249,
},
["Altar der Beschwörung herbeizaubern"] = {
21267,
},
["Conjure Altar of Summoning Effect DND"] = {
21268,
},
["Conjure Lokholar the Usurper DND"] = {
21287,
},
["Aufwallung der Seelen"] = {
21307,
},
["Drohnen des Ashischwarms beschwören"] = {
21327,
},
["Reaktives Mana"] = {
21334,
21959,
},
["Disharmonische Woge - Bild"] = {
21336,
},
["Conjure Furis Felsteed DUMMY DND"] = {
21338,
},
["Verbessertes Gebet der Heilung"] = {
21339,
},
["Mistelzweig Test"] = {
21342,
},
["Erhöhter Betäubungswiderstand 01"] = {
21351,
},
["Verringertes Parieren 1"] = {
21352,
},
["Mount Speed Buff DND"] = {
21353,
},
["Schneeball-Resistenz"] = {
21354,
},
["Conjure Guse's Beacon DND"] = {
21356,
},
["Wässrige Quintessenz herstellen"] = {
21357,
},
["Conjure Jeztor's Beacon DND"] = {
21368,
},
["Conjure Mulverick's Beacon DND"] = {
21372,
},
["Feuerkanalisierung"] = {
21389,
21392,
},
["Syndicate Tracker (MURP) DND"] = {
21397,
},
["Create Stormpike Assault Order (DND)"] = {
21398,
},
["Rysons allsehendes Auge"] = {
21403,
21546,
21554,
},
["Angriffskraft Distanz 2"] = {
21426,
},
["Angriffskraft Distanz 5"] = {
21427,
},
["Angriffskraft Distanz 7"] = {
21428,
},
["Angriffskraft Distanz 10"] = {
21429,
},
["Angriffskraft Distanz 12"] = {
21430,
},
["Angriffskraft Distanz 14"] = {
21431,
},
["Angriffskraft Distanz 17"] = {
21432,
},
["Angriffskraft Distanz 19"] = {
21433,
},
["Angriffskraft Distanz 22"] = {
21434,
},
["Angriffskraft Distanz 24"] = {
21435,
},
["Angriffskraft Distanz 26"] = {
21436,
},
["Angriffskraft Distanz 29"] = {
21437,
},
["Angriffskraft Distanz 31"] = {
21438,
},
["Angriffskraft Distanz 34"] = {
21439,
},
["Angriffskraft Distanz 36"] = {
21440,
},
["Angriffskraft Distanz 38"] = {
21441,
},
["Angriffskraft Distanz 41"] = {
21442,
},
["Angriffskraft Distanz 43"] = {
21443,
},
["Angriffskraft Distanz 46"] = {
21444,
},
["Angriffskraft Distanz 48"] = {
21445,
},
["Angriffskraft Distanz 50"] = {
21446,
},
["Angriffskraft Distanz 53"] = {
21447,
},
["Angriffskraft Distanz 55"] = {
21448,
},
["Angriffskraft Distanz 58"] = {
21449,
},
["Angriffskraft Distanz 62"] = {
21450,
},
["Angriffskraft Distanz 65"] = {
21451,
},
["Angriffskraft Distanz 67"] = {
21452,
},
["Angriffskraft Distanz 70"] = {
21453,
},
["Angriffskraft Distanz 72"] = {
21454,
},
["Angriffskraft Distanz 74"] = {
21455,
},
["Angriffskraft Distanz 77"] = {
21456,
},
["Angriffskraft Distanz 79"] = {
21457,
},
["Angriffskraft Distanz 82"] = {
21458,
},
["Angriffskraft Distanz 84"] = {
21459,
},
["Angriffskraft Distanz 86"] = {
21460,
},
["Angriffskraft Distanz 89"] = {
21461,
},
["Angriffskraft Distanz 91"] = {
21462,
},
["Zu Spieler teleportieren"] = {
21463,
21543,
},
["Conjure Ryson's Beacon (Horde) DND"] = {
21464,
},
["Conjure Ryson's Beacon (Alliance) DND"] = {
21465,
},
["Blocken erhöht 1"] = {
21466,
21467,
21468,
21469,
21470,
},
["Blocken erhöht 2"] = {
21471,
21472,
21473,
21474,
},
["Blocken erhöht 3"] = {
21475,
21476,
21477,
},
["Blocken erhöht 4"] = {
21478,
21479,
21480,
21481,
},
["Blocken erhöht 5"] = {
21482,
21483,
21484,
21485,
},
["Blocken erhöht 7"] = {
21490,
21491,
21492,
21493,
},
["Blocken erhöht 8"] = {
21494,
21495,
21496,
21497,
21498,
},
["Heiligschaden erhöhen 1"] = {
21499,
},
["Heiligschaden erhöhen 3"] = {
21500,
},
["Heiligschaden erhöhen 4"] = {
21501,
},
["Heiligschaden erhöhen 6"] = {
21502,
},
["Heiligschaden erhöhen 7"] = {
21503,
},
["Heiligschaden erhöhen 9"] = {
21504,
},
["Heiligschaden erhöhen 10"] = {
21505,
},
["Heiligschaden erhöhen 11"] = {
21506,
},
["Heiligschaden erhöhen 13"] = {
21507,
},
["Heiligschaden erhöhen 14"] = {
21508,
},
["Heiligschaden erhöhen 16"] = {
21509,
},
["Heiligschaden erhöhen 17"] = {
21510,
},
["Heiligschaden erhöhen 19"] = {
21511,
},
["Heiligschaden erhöhen 20"] = {
21512,
},
["Heiligschaden erhöhen 21"] = {
21513,
},
["Heiligschaden erhöhen 23"] = {
21514,
},
["Heiligschaden erhöhen 24"] = {
21515,
},
["Heiligschaden erhöhen 26"] = {
21516,
},
["Heiligschaden erhöhen 27"] = {
21517,
},
["Heiligschaden erhöhen 29"] = {
21518,
},
["Heiligschaden erhöhen 30"] = {
21519,
},
["Heiligschaden erhöhen 31"] = {
21520,
},
["Heiligschaden erhöhen 33"] = {
21521,
},
["Heiligschaden erhöhen 34"] = {
21522,
},
["Heiligschaden erhöhen 36"] = {
21523,
},
["Heiligschaden erhöhen 37"] = {
21524,
},
["Heiligschaden erhöhen 39"] = {
21525,
},
["Heiligschaden erhöhen 40"] = {
21526,
},
["Heiligschaden erhöhen 41"] = {
21527,
},
["Heiligschaden erhöhen 43"] = {
21528,
},
["Heiligschaden erhöhen 44"] = {
21529,
},
["Heiligschaden erhöhen 46"] = {
21530,
},
["Heiligschaden erhöhen 47"] = {
21531,
},
["Heiligschaden erhöhen 49"] = {
21532,
},
["Heiligschaden erhöhen 50"] = {
21533,
},
["Heiligschaden erhöhen 51"] = {
21534,
},
["Heiligschaden erhöhen 53"] = {
21535,
},
["Heiligschaden erhöhen 54"] = {
21536,
},
["Blockwert 02"] = {
21539,
},
["Verbesserter Blockwert"] = {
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
["Sporenwolke"] = {
1290052,
},
["Sporenbäume"] = {
21548,
},
["Schredder kontrollieren"] = {
21556,
21566,
},
["Heiler-Champion"] = {
21561,
},
["Kreis des Rufens herbeizaubern"] = {
21646,
},
["Ruf bei den Frostwolf +5"] = {
21647,
},
["Ivus anrufen"] = {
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
["Noxxions Brut beschwören"] = {
21707,
21708,
},
["Sporenbaum"] = {
21709,
},
["Conjure Ichman's Beacon DND"] = {
21731,
},
["Conjure Slidore's Beacon DND"] = {
21732,
},
["Sporenbaum-Auslöser"] = {
21733,
},
["Conjure Vipore's Beacon DND"] = {
21734,
21735,
},
["Weisheit der Winterax"] = {
21736,
},
["Regelmäßiges Wegschlagen"] = {
21737,
},
["Dämonischer Verbündeter"] = {
21740,
21741,
21921,
21922,
},
["Rechtbringer"] = {
21747,
},
["Bäume töten"] = {
21767,
},
["Hass bis zur Hälfte"] = {
21789,
},
["Frostwolf Muzzle Effect DND"] = {
21795,
},
["Steinlinge beschwören"] = {
21808,
},
["Frostwolf Aura DND"] = {
21827,
},
["Frostwolfaura Attrappe Bannen"] = {
21828,
},
["Ruf bei den Stormpike +2"] = {
21829,
},
["Despawnzauber der Frostwolf"] = {
21830,
},
["Gizlocks Attrappe"] = {
21834,
},
["Gizlocks Attrappe Bezauberung"] = {
21835,
21836,
},
["Gizlocks Attrappe Effekt"] = {
21837,
},
["Schlachtrüstung der Macht"] = {
21838,
21840,
21841,
29478,
429863,
429864,
429865,
},
["Schneemann"] = {
21847,
21980,
},
["Reaktives Verblassen"] = {
21853,
},
["Bedrohliche Stöße"] = {
21856,
},
["Ragnaros' Abtauchen"] = {
21859,
},
["Gizlocks Attrappe - Spott"] = {
21860,
21861,
},
["Alterac Ram Aura DND"] = {
21863,
},
["Alterac Ram Aura Dummy Dispel DND"] = {
21864,
22838,
},
["Alteracwidder - Despawn - Zauber"] = {
21865,
},
["Alterac Ram Collar Effect DND"] = {
21867,
},
["Abstoßendes Starren"] = {
21869,
},
["Verjüngung'-Dauer erhöht"] = {
21871,
},
["Schnelleres Wirken von 'Nachwachsen'"] = {
21872,
},
["Billigerer Druidengestaltwandel"] = {
21873,
},
["Verbessertes Verschwinden"] = {
21874,
},
["Evasion TEST"] = {
21878,
},
["Freundliche Atombomben"] = {
21879,
},
["Verbesserte Blutung"] = {
21880,
},
["Richturteil Schmettern"] = {
21882,
},
["Geheilte Celebrianranke beschwören"] = {
21883,
},
["Lavaexplosion A beschwören"] = {
21886,
},
["Zorn des Kriegers"] = {
21887,
21890,
21977,
},
["Erdfuror'-Wert-Totem"] = {
21891,
},
["Verbesserter Totemradius"] = {
21895,
},
["Zaetar's Release (DND)"] = {
21896,
},
["Hexenmeisterschrecken"] = {
21897,
},
["Verbesserte Kettenheilung"] = {
21899,
30872,
},
["Lavaexplosion B beschwören"] = {
21900,
},
["Lavaexplosion C beschwören"] = {
21901,
},
["Lavaexplosion D beschwören"] = {
21902,
},
["Lavaexplosion E beschwören"] = {
21903,
},
["Lavaexplosion F beschwören"] = {
21904,
},
["Lavaexplosion G beschwören"] = {
21905,
},
["Lavaexplosion H beschwören"] = {
21906,
},
["Lavaexplosion I beschwören"] = {
21907,
},
["Lavaexplosion Zufallsgenerator"] = {
21908,
},
["Celebras-Eskorte beenden"] = {
21914,
},
["Celebras Warten"] = {
21916,
},
["Celebras Steinfalle"] = {
21917,
},
["Riesenjäger"] = {
21929,
21932,
},
["Rentier"] = {
21936,
25675,
25858,
25859,
434508,
},
["Riesenjäger B"] = {
21937,
},
["Szepter von Celebras herstellen"] = {
21939,
},
["Jäger-Riesenpirscher"] = {
21942,
},
["Das Winterhauchfest"] = {
21953,
},
["Manifestation endet"] = {
21965,
},
["Drachenpirscher B"] = {
21966,
},
["Drachenpirscher A"] = {
21967,
},
["Verbesserte Dornen-Dauer"] = {
21972,
},
["Prophezeiung ders 'Blitzheilungs'-Bonus"] = {
21973,
},
["Die Anweisungen des Pariahs herstellen"] = {
21979,
},
["Soldaten von Dun Garok beschwören"] = {
21988,
},
["Netherwindfokus"] = {
22007,
},
["Große Heilung der Erneuerung"] = {
22010,
},
["Abzeichen entfernen"] = {
22027,
},
["Test"] = {
22050,
1297670,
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
["Erhöhte Armbrustfertigkeit"] = {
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
["Dartols Rute herstellen"] = {
22227,
},
["Verletzt"] = {
22269,
1262779,
1266640,
},
["Große Verwandlung"] = {
22274,
},
["Elementarschild"] = {
22276,
23646,
467910,
},
["Brutkraft"] = {
22282,
},
["Brutkraft: Rot"] = {
22283,
},
["Brutkraft: Blau"] = {
22285,
},
["Brutkraft: Bronze"] = {
22286,
22291,
22311,
},
["Brutkraft: Schwarz"] = {
22287,
},
["Brutkraft: Grün"] = {
22288,
},
["Unverwüstliches Leder"] = {
22331,
},
["Phasenpeitscher (Feuer)"] = {
22352,
},
["Phasenpeitscher (Natur)"] = {
22353,
},
["Phasenpeitscher (Arkan)"] = {
22354,
},
["Dämonenportal"] = {
22372,
22391,
},
["Wütende Teufelswache beschwören"] = {
22392,
},
["Wütende Teufelswache Spawn"] = {
22393,
},
["Chaotischer Fokus"] = {
22418,
},
["Springflut"] = {
405168,
405194,
405321,
405324,
409954,
},
["Massiver Geysir"] = {
22421,
},
["Label: Blasen"] = {
22429,
22431,
},
["Aufbereitete Schuppe von Onyxia"] = {
22430,
},
["Befehlsruf"] = {
22440,
403435,
},
["Wachsende Flammen"] = {
22441,
1275552,
},
["Kreis der Heilung"] = {
23544,
402842,
},
["Summon RaidMageArcaneFR"] = {
22459,
},
["PvP Herald Alpha Transform (DND)"] = {
22483,
},
["Phasenpeitscher (Frost)"] = {
22520,
},
["Nef Trans"] = {
22538,
},
["Schattenflamme"] = {
426454,
},
["Blutblütenschrumpfer erschaffen"] = {
22565,
},
["Wilder Biss"] = {
22568,
22827,
22828,
22829,
27557,
1289142,
1328618,
},
["Verletzender Schlag"] = {
22572,
},
["Anti-Zergzauber"] = {
22573,
},
["Tier ermächtigen"] = {
22647,
},
["Drakonid Spawner"] = {
22652,
22653,
368831,
},
["Spawn Schwarzen Drakoniden"] = {
22654,
},
["Spawn Roten Drakoniden"] = {
22655,
},
["Spawn Grünen Drakoniden"] = {
22656,
},
["Spawn Bronzenen Drakoniden"] = {
22657,
},
["Spawn Blauen Drakoniden"] = {
22658,
},
["Spawn Drakoniden"] = {
22659,
},
["Terrorwolf Form"] = {
22660,
},
["Manaschwäche"] = {
22661,
},
["Prismatischer Drakoniden Spawner"] = {
22679,
},
["Prismatischen Drakoniden beschwören"] = {
22680,
},
["Defense TEST"] = {
22685,
},
["Dröhnendes Gebrüll"] = {
22686,
1214028,
},
["Fleddern"] = {
22689,
},
["Test Charge"] = {
22690,
},
["Feldreparaturbot-74A"] = {
22864,
},
["Einwurzeln"] = {
22707,
},
["Erhöhte Intelligenz"] = {
22730,
},
["Ogeranzug der Gordok"] = {
22737,
22813,
22815,
},
["Verringerte Abklingzeit 'Abfangen'"] = {
22738,
},
["Super Schrumpfstrahl"] = {
22742,
},
["Kritische Waffe +2"] = {
22755,
},
["Verbesserter Widerstand gegen Wurzelzauber 01"] = {
22767,
},
["Distanzkampf Trefferchance +3"] = {
22780,
},
["Dornling"] = {
22781,
},
["Irritierende Sporen"] = {
22786,
22787,
},
["König der Gordok"] = {
22799,
},
["Düsterbruch Falle beschwören"] = {
22803,
},
["Schamane Krit. Trefferchance für 'Schock' erhöht"] = {
22804,
},
["r-h"] = {
22805,
22806,
},
["Trunk der verbesserten Wasseratmung"] = {
22808,
},
["Opening - No Text"] = {
22810,
},
[" Ogeranzug der Gordok"] = {
22814,
22816,
},
["Kadaverwurm beschören"] = {
22825,
},
["Fuselspucke"] = {
22833,
},
["Tharnariuns Hoffnung herbeizaubern"] = {
22837,
},
["Arcanum der Schnelligkeit"] = {
22841,
},
["Rasende Regeneration"] = {
22842,
22845,
428708,
},
["Arcanum des Schutzes"] = {
22847,
},
["Machtreaktive Scheibe Visual"] = {
22848,
},
["Blockwert 23"] = {
22852,
},
["Pimgibs Halsband"] = {
1302363,
},
["Tödliches Spalten"] = {
22859,
},
["Häscher rufen"] = {
22860,
},
["Einstimmung auf den Kern"] = {
22877,
},
["Cho'Rush Zufall"] = {
22879,
},
["Cho'Rush Zufallseffekt (Priester)"] = {
22880,
},
["Cho'Rush Zufallseffekt (Schamane)"] = {
22881,
},
["Cho'Rush Zufallseffekt (Magier)"] = {
22882,
},
["Schlachtruf der Drachentöter"] = {
22888,
355363,
1304452,
},
["Gruppenkontrolle aufheben"] = {
22890,
},
["Körpertausch"] = {
1232378,
},
["Heated Blade DND"] = {
22904,
},
["Blockwert 18"] = {
22912,
},
["Zufallsaggro"] = {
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
["Gepflanzt"] = {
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
["Elementium verhütten"] = {
22967,
},
["Quest - Kodo Fade Out (DND)"] = {
22969,
},
["Kododespawn"] = {
22970,
},
["NefTest"] = {
22971,
},
["Verdammniswachenentzug eines Hexenmeisters"] = {
22987,
},
["Illidans Zorn"] = {
22988,
},
["The Breaking Left Blade DND"] = {
22991,
},
["Schlachtstandarte"] = {
22996,
22998,
23005,
23006,
23033,
23036,
23574,
23576,
},
["Seuche"] = {
474571,
},
["Alarm-o-bot"] = {
23002,
23003,
},
["Luftschlinge"] = {
23009,
23010,
466270,
466272,
},
["Arkan-Kanalisierung"] = {
23017,
},
["Großdrachenkugel benutzen"] = {
23018,
},
["Kristallene Gefangenschaft"] = {
23020,
},
["Crystal Prison Conjure DND"] = {
23022,
},
["Verringerte Abklingzeit 'Blinzeln'"] = {
23025,
},
["Besitz von Bob abbrechen"] = {
23031,
},
["Nefarians Truppen fliehen"] = {
23032,
},
["Dauer für 'Psychischer Schrei' erhöht"] = {
23044,
},
["Zauberzeit für Feuerbrand reduziert"] = {
23047,
},
["Verringerte Abklingzeit für Solarplexus"] = {
23048,
},
["Infernal Conjure Dummy DND"] = {
23053,
},
["Höllenbestienzerstörer rufen"] = {
23056,
},
["Summon Mob Spawn Circle (DND)"] = {
23057,
},
["Create Thorium Brotherhood Contract DND"] = {
23059,
460466,
},
["Schlachtkräher"] = {
23060,
},
["Dichtes Dynamit"] = {
23070,
},
["Stein werfen"] = {
1267143,
1294171,
},
["Enter the Light DND"] = {
23107,
},
["Der Segen von Nordrassil"] = {
23108,
},
["Vertexfarbe: Hellblau"] = {
23116,
},
["Conjure Scourge Footsoldier DND"] = {
23118,
},
["Conjure Peasant DND"] = {
23119,
23121,
},
["Jainas Autogramm"] = {
23122,
},
["Cairnes Hufabdruck"] = {
23123,
},
["Pfeife des menschlichen Waisenkindes"] = {
23124,
},
["Pfeife des orcischen Waisenkindes"] = {
23125,
},
["Schwerer Lederball"] = {
1309073,
},
["Priest Event Despawner DND"] = {
23137,
},
["J'eevee beschwört ein Objekt"] = {
23140,
},
["Peasant Event Anti-Cheat DND"] = {
23156,
},
["Erschütternder Schuss verringerte Abklingzeit"] = {
23158,
},
["Summon Dreadsteed Spirit (DND)"] = {
23159,
},
["Lehrt Schreckensross herbeirufen"] = {
23160,
},
["Zeitstopp"] = {
25158,
},
["Blockwert 10"] = {
23172,
},
["Brutgebrechen"] = {
23173,
},
["Chromatische Mutation"] = {
23174,
23175,
23177,
},
["Summon Pirate Booty (DND)"] = {
23176,
},
["Blockwert 24"] = {
23181,
28331,
},
["trans"] = {
23188,
},
["Stellt Rhok'delar her"] = {
23194,
},
["Stellt Lok'delar her"] = {
23193,
},
["Drachenhund Atem Auswahl"] = {
23195,
},
["Questunsichtbarkeit"] = {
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
["Kopie von Visionen der Vergangenheit"] = {
23197,
},
["Vermeidung"] = {
23198,
415431,
427743,
440594,
457331,
},
["Priester Unsichtbares sehen"] = {
23199,
},
["Precious Transform to Felhound DND"] = {
23200,
},
["Hunter Epic Anti-Cheat DND"] = {
23201,
},
["Blockwert 15"] = {
23203,
},
["Spukender Schreckenstalgeist Nr. 2"] = {
23209,
},
["Streitross beschwören"] = {
23215,
},
["Wildes Bewegungstempo erhöht"] = {
23218,
},
["Schlachtstandarte Spawn"] = {
23235,
},
["Bannfluch"] = {
23237,
},
["Spukender Schreckenstalgeist Nr. 3"] = {
23253,
},
["Dämonische Raserei"] = {
23257,
460906,
460907,
1250423,
},
["Demonic Frenzy Cleanse DND"] = {
23258,
},
["Entropischer Stich"] = {
23260,
},
["Schattensichels gefallenes Streitross beschwören"] = {
23261,
},
["Demoralisieren"] = {
23262,
},
["Heilung erhöhen 106"] = {
23264,
26225,
},
["Schattenschaden erhöhen 69"] = {
23265,
},
["Seelenflamme"] = {
23272,
},
["Verkrüppelnder Schnitt"] = {
23279,
459499,
},
["Verringerte Abklingzeit 'Hammer der Gerechtigkeit'"] = {
23302,
},
["Mit Mana angereichertes Pferdefutter"] = {
23304,
},
["Zeitraffer"] = {
23311,
1233543,
1233545,
},
["Drachenhund Atem Auswahl (L1)"] = {
23317,
},
["Drachenhund Atem Auswahl (L2)"] = {
23318,
},
["Drachenhung Atem Auswahl (L3)"] = {
23319,
},
["Drachenhund Atem Auswahl (L4)"] = {
23320,
},
["Drachenhund Atem Auswahl (L5)"] = {
23321,
},
["Drachenhund Atem Auswahl (R1)"] = {
23322,
},
["Drachenhund Atem Auswahl (R2)"] = {
23323,
},
["Drachenhund Atem Auswahl (R3)"] = {
23324,
},
["Drachenhund Atem Auswahl (R4)"] = {
23325,
},
["Drachenhund Atem Auswahl (R5)"] = {
23326,
},
["Auslöserfalle"] = {
23327,
23328,
},
["Auf maximale Gesundheit heilen"] = {
23329,
465191,
},
["Keine Verstohlenheitsentdeckung"] = {
23330,
},
["trans2"] = {
23332,
},
["Warsongflagge"] = {
23333,
},
["Flagge der Horde (Drop)"] = {
23334,
},
["Flagge der Silverwing"] = {
23335,
},
["Flagge der Allianz (Drop)"] = {
23336,
},
["Nefarian Tunnel - Auswahl"] = {
23343,
},
["Nefarian Tunnel - Auswahl (L1)"] = {
23344,
},
["Nefarian Tunnel - Auswahl (L2)"] = {
23345,
},
["Nefarian Tunnel - Auswahl (L3)"] = {
23346,
},
["Nefarian Tunnel - Auswahl (L4)"] = {
23347,
},
["Nefarian Tunnel - Auswahl (L5)"] = {
23348,
},
["Nefarian Tunnel - Auswahl (R1)"] = {
23349,
},
["Nefarian Tunnel - Auswahl (R2)"] = {
23350,
},
["Nefarian Tunnel - Auswahl (R3)"] = {
23351,
},
["Nefarian Tunnel - Auswahl (R4)"] = {
23352,
},
["Nefarian Tunnel - Auswahl (R5)"] = {
23353,
},
["Feed Pet (Quest Test)"] = {
23354,
},
["Feed Pet Effect (Quest Test)"] = {
23355,
},
["Ausbildungsstunde"] = {
23357,
1317692,
1317695,
},
["Auslöserfalle2"] = {
23360,
},
["Untoten Drakoniden erwecken"] = {
23361,
},
["Drakoniden erwecken"] = {
23362,
},
["Drakonidenleichen Auslöser beschwören"] = {
23363,
},
["Schwanzpeitscher"] = {
23364,
1287872,
25654,
},
["Allianzflagge Klick"] = {
23383,
},
["Hordenflagge Klick"] = {
23384,
},
["Rückkehr der Allianzflagge"] = {
23385,
},
["Rückkehr der Hordenflagge"] = {
23386,
},
["Alliance Flag Capture Test"] = {
23387,
},
["Horde Flag Capture Test"] = {
23388,
},
["Eroberung der Allianzflagge"] = {
23389,
23648,
},
["Eroberung der Hordenflagge"] = {
23390,
23649,
},
["Allianz-Teleport zurücksetzen"] = {
23405,
},
["Horden-Teleport zurücksetzen"] = {
23406,
},
["Teleport zurücksetzen"] = {
23407,
},
["Drop Pillow DND"] = {
23408,
},
["Paralysieren"] = {
25725,
},
["Kissenschlacht"] = {
23416,
},
["Einhüllend"] = {
23417,
},
["Kritische Heiligzauber erhöht"] = {
24426,
},
["Kritischer Schattenzauber erhöht"] = {
23440,
23443,
},
["Gadgetzan Transporter"] = {
23441,
},
["Transporterfehlfunktion"] = {
23447,
},
["Fehler des Gadgetzantransporters"] = {
23446,
},
["Transporterankunft"] = {
23448,
23450,
},
["Teleport to Blackwing Lair DND"] = {
23460,
},
["Seelensplitter herstellen"] = {
24827,
},
["Turm erobert"] = {
23466,
31885,
},
["Turm-Stärkungszauber"] = {
23467,
},
["Knochen entfernen"] = {
23479,
},
["Feuerschaden erhöhen"] = {
23480,
23481,
23482,
23483,
},
["Drakoniden bannen"] = {
23484,
},
["Dimensionszerfetzer-Everlook"] = {
23486,
},
["Geisthammer"] = {
23488,
},
["Extrem sicherer Transporter nach Gadgetzan"] = {
23489,
},
[" Dimensionszerfetzer - Everlook"] = {
23490,
},
[" Extrem sicherer Transporter: Gadgetzan"] = {
23491,
},
["Der Narren Mühsal"] = {
23504,
},
["Essenz des Roten"] = {
23513,
},
["Blockwert 14"] = {
23515,
},
["Blockwert 27"] = {
23516,
},
["Allianz Warsong CTF Flagge"] = {
23523,
24639,
},
["Alliance Warsong CTF Win"] = {
23524,
},
["Horde Warsong CTF Flagge"] = {
23525,
24638,
},
["Horde Warsong CTF Win"] = {
23526,
},
["Allianz: Alteractal"] = {
23527,
23534,
23535,
23536,
24643,
24644,
24651,
},
["Horde: Alteractal"] = {
23528,
23529,
23532,
23533,
24642,
24645,
24652,
},
["Erhöhter Radius"] = {
23549,
},
["Erhöhter kritischer Effekt für 'Gebet der Heilung'"] = {
23550,
},
["Schattenzauber-Kostenreduzierung"] = {
23553,
},
["Verbesserter Blutsauger"] = {
23554,
},
["Verringerte Bedrohung - Zerstörung"] = {
23555,
},
["Verringerte Abklingzeit für 'Gelassenheit' und 'Hurrikan'"] = {
23556,
},
["Verbesserter Dornenschaden"] = {
23557,
},
["Verbesserte Finte"] = {
23558,
},
["Verbesserter Aspekt des Falken"] = {
23559,
},
["Verstärktes 'Rüstung zerreißen'"] = {
23561,
},
["Blockwert 30"] = {
23562,
28113,
},
["Verstärkter Schlachtruf"] = {
23563,
},
["Erhöhter Aurenradius"] = {
23565,
428491,
},
["Verbesserter Mehrfachschuss & Salve"] = {
23566,
},
["Manawoge"] = {
23571,
23572,
27776,
31466,
456224,
457479,
457480,
1303603,
},
["Sprungwelle der Heilung"] = {
23573,
},
["Blutheilung"] = {
23580,
23581,
},
["Saubere Flucht"] = {
23582,
23583,
},
["Beidhändigkeits-Spezialisierung"] = {
23584,
},
["Schleichende Verdammnis"] = {
23589,
},
["Heilung erhöhen 92"] = {
23593,
},
["Schattenschaden erhöhen 64"] = {
23594,
},
["Luffaschwamm"] = {
1317604,
},
["Meister der Verteidigung"] = {
23602,
1310316,
},
["Verringerte Bedrohung"] = {
28808,
28811,
},
[" Wildlederstiefel"] = {
23621,
},
[" Wildlederumhang"] = {
23622,
},
[" Wildlederhelm"] = {
23623,
},
[" Wildledergamaschen"] = {
23625,
},
[" Wildlederschultern"] = {
23626,
},
[" Wildlederweste"] = {
23627,
},
["Alteractal: Quest abgeschlossen"] = {
23658,
},
["Warsonggulch: Quest Abgeschlossen"] = {
23659,
23660,
},
["Verdienstabzeichen der Silverwing herstellen"] = {
23661,
},
["Weisheit der Holzschlundfeste"] = {
1294070,
},
["Test Eng Haste"] = {
23674,
},
["Mini-Pistole"] = {
23675,
23676,
},
["Bestienkartenset"] = {
1216294,
},
["Kriegsfürstenkartenset"] = {
1216296,
},
["Elementarkartenset"] = {
1216287,
},
["Portalkartenset"] = {
1216291,
},
["Klare Essenz des Roten"] = {
23681,
},
["Wirbelnder Nether"] = {
23700,
1213412,
1213414,
},
["Aura des blauen Drachen"] = {
23684,
27521,
1213422,
},
["Sam's Test Spell"] = {
23685,
},
["Alteracquellwasser"] = {
23697,
},
["Unaufhaltbare Macht"] = {
23699,
},
["Ehrenabzeichen der Warsong herstellen"] = {
23702,
},
["Geschenk des Lebens"] = {
23782,
23783,
467498,
467502,
},
["Zaubertrefferchance erhöhen 1"] = {
23727,
},
["Zaubertrefferchance erhöhen 2"] = {
23729,
},
["Blockwert 19"] = {
23731,
},
["Drachisch sprechen"] = {
23758,
},
["Flagge der Silverwing Despawn"] = {
23763,
},
["Hordenflagge Despawn"] = {
23764,
},
["Horoskop des Dunkelmond-Jahrmarkts"] = {
23765,
},
["Sayges Budenzauber"] = {
23770,
},
["Für immer betäubt"] = {
23775,
},
["Besessenheit auflösen"] = {
23776,
},
["Zero Mana/Full Health DND"] = {
23777,
},
["Resurgence DND"] = {
23779,
},
["Beweglichkeit +15"] = {
23794,
},
["Jubjub anlocken"] = {
23845,
},
["Test Strike W50"] = {
23848,
},
["Test Strike W35"] = {
23850,
},
["Abklingzeit für Jubling"] = {
23852,
},
["Blutdurst"] = {
23881,
23892,
23893,
23894,
437765,
438358,
},
["Flagge der Allianz vom Stützpunkt entfernt (Ereignis)"] = {
23896,
},
["Flagge der Horde vom Stützpunkt entfernt (Ereignis)"] = {
23897,
},
["Schildreflexion"] = {
23921,
},
["Siegel der Dämmerung"] = {
1223731,
1223739,
1223741,
1223793,
1223794,
1225988,
1230224,
},
["A-Mid Auslöser"] = {
23932,
},
["A-Mid Horde"] = {
23933,
},
["A-Mid Allianz"] = {
23934,
},
["H-Mid Auslöser"] = {
23935,
},
["Mid Auslöser"] = {
23936,
},
["ALT -N Auslöser"] = {
23937,
},
["ALT -S Auslöser"] = {
23938,
},
["ALT -N Allianz"] = {
23939,
},
["ALT -N Horde"] = {
23940,
},
["ALT -S Allianz"] = {
23941,
},
["ALT -S Horde"] = {
23942,
},
["H-Mid Allianz"] = {
23943,
},
["H-Mid Horde"] = {
23944,
},
["Mid Allianz"] = {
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
["Ruf bei den Frostwolf +1"] = {
23961,
},
["Ruf bei den Stormpike +1"] = {
23962,
},
["Ruf bei den Frostwolf +2"] = {
23963,
},
["Drachenfluch"] = {
23967,
},
["Flüssiges Feuer werfen"] = {
23968,
23969,
},
["Selbst einwurzeln"] = {
23973,
},
["Rasende Blutsucherfledermäuse beschwören"] = {
23974,
},
["Create iCoke Prize Voucher"] = {
23975,
28532,
},
["Bereitschaft"] = {
23989,
1328825,
1328826,
1328827,
1328829,
1330741,
1330746,
1330763,
1330765,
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
["Arathivorratskiste herstellen"] = {
24017,
},
["Axtwirbel"] = {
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
["Test Zermalmen"] = {
24042,
},
["Test Furor"] = {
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
["Wirbeltrip"] = {
24048,
},
["Create Zul'Gurub Talisman DRU R1 DND"] = {
24055,
},
["Create Zul'Gurub Talisman DRU R2 DND"] = {
24056,
},
["Verwirrt"] = {
24057,
},
["Kröten freigeben"] = {
24058,
},
["Create Zul'Gurub Talisman DRU R3 DND"] = {
24059,
},
["Create Zul'Gurub Talisman DRU R4 DND"] = {
24060,
469680,
},
["Arathibecken, 4 Stützpunkte: Quest abgeschlossen"] = {
24061,
},
["Krötenexplosion"] = {
24062,
24065,
24066,
},
["Arathibecken, 5 Stützpunkte: Quest abgeschlossen"] = {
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
["Brut von Mar'li beschwören"] = {
24081,
468017,
},
["Spinnenei ausbrüten"] = {
24082,
},
["Sichtbare Transformation"] = {
24085,
},
["Wachstum"] = {
24086,
24087,
468478,
468479,
},
["Ausgewachsen"] = {
24088,
24089,
468481,
},
["Kopie von Binden"] = {
24098,
},
["Tribut der Trolle an Grom"] = {
24101,
},
["Tribut der Tauren an Grom"] = {
24102,
},
["Tribut der Verlassenen an Grom"] = {
24103,
},
["Tribut der Orcs an Grom"] = {
24104,
},
["Tribut der Menschen an Uther"] = {
24105,
},
["Tribut der Gnome an Uther"] = {
24106,
},
["Tribut der Zwerge an Uther"] = {
24107,
},
["Tribut der Nachtelfen an Uther"] = {
24108,
},
["Einhüllende Gespinste"] = {
24110,
},
["Präsenz der Macht"] = {
24148,
468372,
},
["Stachelansturmvorbereitung"] = {
24150,
26080,
},
["Siegelzeichen des Synkretisten"] = {
24151,
468329,
},
["Umarmung des Todes"] = {
24153,
468345,
},
["Ruf des Falken"] = {
24154,
468324,
},
["Vodouisants wachsame Umarmung"] = {
24155,
},
["Allgegenwärtige Sicht"] = {
24156,
468379,
},
["Verhexung des Hoodoo"] = {
24157,
468363,
},
["Prophetische Aura"] = {
24158,
468341,
},
["Liebkosung des Animisten"] = {
24159,
468312,
},
["Visuelle Auferstehungswirkung"] = {
24171,
},
["Thekal Trigger"] = {
24172,
},
["Siegel der Dämmerung herstellen"] = {
24179,
},
["Quest - Verwandlungsimpakt"] = {
24180,
},
["Horde Arathibecken"] = {
24181,
},
["Allianz Arathibecken"] = {
24182,
},
["Zulianische Wächter beschwören"] = {
24183,
},
["Zuls Aura herstellen"] = {
24186,
},
["Machthieb"] = {
24189,
},
["Schnellstreich"] = {
24192,
},
["Untotenzauberschaden erhöhen 48"] = {
24197,
},
["Rückschlag 35"] = {
24199,
},
["Rune der Dämmerung herstellen"] = {
24201,
},
["Herz von Hakkar 'Riss' herstellen"] = {
24202,
},
["Herz von Hakkar 'Verbannen'"] = {
24203,
},
["Herz von Hakkar 'Implodieren'"] = {
24204,
},
["Halbes Heilen"] = {
24205,
},
["Effekt 'Halbes Heilen'"] = {
24206,
},
["Höllenfeuer wirken - Bild"] = {
24207,
},
["Arlokks Mal"] = {
24210,
24211,
},
["Herz von Hakkar - Molthor verzehrt das Herz"] = {
24214,
},
["Herz von Hakkar 'Explosion' herstellen"] = {
24215,
},
["Quest - Herz von Hakkar, Ritual wirken - Bild"] = {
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
["Verschwinden Bild"] = {
24222,
},
["Erschöpfung"] = {
24225,
},
["Friedhofsteleport"] = {
24237,
},
["Test Rip"] = {
24238,
},
["Spawn - Roter Blitzschlag"] = {
24240,
},
["Köpfen"] = {
24241,
467820,
},
["Zulianischen Streuner beschwören"] = {
24246,
},
["Zulianische Streuner beschwören"] = {
24247,
},
["Kopie von Wilder Biss"] = {
24248,
},
["Zulianische Pirscher beschwören"] = {
24249,
},
["Zulianischen Pirscher beschwören"] = {
24250,
},
["Graveyard Teleport Test"] = {
24253,
},
["Ursegen"] = {
24255,
467742,
},
["Primal Blessing Trigger DND"] = {
24256,
},
["Quest - Trollhelden beschwören - Bild"] = {
24258,
},
["UNUSED Quest - Create Empowered Mojo Bundle"] = {
24263,
},
["Mojowahnsinn der Gurubashi"] = {
24266,
24267,
},
["Drachentöten 48"] = {
24291,
},
["Drachentöten 117"] = {
24292,
},
["Verbessertes Fährtenlesen"] = {
24293,
},
["Monstertöten"] = {
24294,
24295,
},
["Angelfertigkeit +35"] = {
24301,
},
["Quest - Matschstinkerköder herstellen"] = {
24304,
},
["Schemengestalt von Jin'do Passiv"] = {
24307,
},
["Mächtiger Heilungszauberschutz"] = {
24309,
24310,
24311,
},
["Stufenaufstieg"] = {
24312,
341545,
},
["Schatten sichtbar"] = {
24313,
},
["Bedrohlicher Blick"] = {
24314,
},
["Guillotine"] = {
24316,
},
["Giftiges Blut"] = {
1251993,
},
["Bluttrinker"] = {
24322,
1299943,
},
["Gahz'rankaschlag"] = {
24326,
},
["Verdorbenes Blut"] = {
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
["Despawn Angeketteter Geist"] = {
24342,
},
["Angeketteten Geist herbeirufen"] = {
24343,
},
["Aura des Blutfürsten"] = {
24344,
24345,
29035,
},
["Anglermeister"] = {
24346,
},
["Gepardensprint"] = {
24348,
},
["Raptor des Blutfürsten beschwören"] = {
24349,
},
["Sicheres Fallen 10"] = {
24350,
},
["Blick des Teufelssauriers"] = {
1300493,
1300496,
},
["Azurblaue Tasche öffnen"] = {
24376,
},
["Hirnschaden"] = {
24388,
},
["Testschlag"] = {
24393,
},
["Test Pet Passive"] = {
24401,
},
["Taub"] = {
24402,
},
["Machtvolle Aspekte"] = {
24416,
},
["Zanzas Glanz"] = {
30003,
},
["Demoralisierendes Kreischen"] = {
24423,
24424,
24577,
24578,
24579,
24580,
24581,
24582,
},
["Geist von Zandalar"] = {
24425,
355365,
},
["Diamantenfläschchen"] = {
1318070,
},
["Verbesserter Wirbelwind"] = {
24431,
1310315,
},
["Verbessertes Tier wiederbeleben"] = {
24443,
1293639,
},
["Verbessertes heiliges Licht"] = {
24457,
},
["Verbesserte Segen"] = {
24460,
},
["Verbesserter Frostschock"] = {
24461,
},
["Verbesserter Blitzschlag"] = {
24462,
},
["Verbessertes Blenden"] = {
24469,
},
["Verbessertes Ausweiden und Blutung"] = {
24471,
},
["Zauberschutz zerstören"] = {
24474,
},
["Verbessertes Feenfeuer"] = {
24479,
},
["Verbesserte göttliche Pein und heiliges Feuer"] = {
24482,
},
["Verbesserte Gedankenkontrolle"] = {
24483,
},
["Verbesserter Todesmantel"] = {
24487,
},
["Arkanwiderstand"] = {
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
["Energieexplosion"] = {
460886,
},
["Natürliche Rüstung"] = {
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
["Blutfuror"] = {
1254480,
},
["Spröde Rüstung"] = {
24575,
24590,
29284,
},
["Verbesserte Kürschnerei"] = {
24591,
1286238,
},
["Pagles Spitzenzauber - Platscher und Beben herstellen"] = {
24593,
},
["Hypnotisieren"] = {
24594,
},
["Razzashihuscher beschwören"] = {
24598,
},
["Netzwirbel"] = {
24600,
},
["Bericht - anderes Ziel beschwören"] = {
24601,
},
["Herz von Hakkar Beschwörungskreis herstellen"] = {
24602,
},
["Portal des Wahnsinns"] = {
24620,
24621,
},
["Ausnüchtern"] = {
24635,
},
["Aufopferungsabzeichen der Warsongschlucht herstellen"] = {
24637,
},
["Tausend Klingen"] = {
24649,
24767,
364098,
},
["Ruf: Darnassus"] = {
24650,
},
["TEST 100 STR DND"] = {
24653,
},
["Blaue Drachenschuppengamaschen"] = {
24654,
},
["Grüne Drachenschuppenstulpen"] = {
24655,
},
["Instabile Macht"] = {
24659,
29275,
},
["Ruhelose Stärke"] = {
24662,
29288,
},
["BM OFF"] = {
24675,
},
["BM ON"] = {
24676,
},
["GY Mid Auslöser"] = {
24677,
},
["GY Mid Allianz"] = {
24678,
},
["GY Mid Horde"] = {
24679,
},
["Alptraumillusionen beschwören"] = {
24681,
24728,
24729,
},
["Aspekt von Mar'li"] = {
467999,
},
["Aspekt von Jeklik"] = {
24687,
467995,
},
["Aspekt von Venoxis"] = {
467997,
},
["Aspekt von Thekal"] = {
24689,
468000,
},
["Aspekt von Arlokk"] = {
24690,
468001,
468488,
468491,
468492,
},
["Hakkars Macht"] = {
24692,
},
["Hakkars Macht aus"] = {
24693,
},
["Murky beschwören"] = {
24939,
},
["Aura der Schlotternacht"] = {
24702,
},
["Anrufung des Weidenmanns"] = {
24705,
},
["Ninjakostüm"] = {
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
["Schrecken einjagen"] = {
24714,
24750,
},
["Süßes"] = {
24715,
},
["Zufriedenes Tier"] = {
24716,
24722,
},
["Burutransformation"] = {
24721,
},
["Lost Badge Agent of Nozdormu DND"] = {
24727,
},
["Kanonenvorbereitung"] = {
24730,
24743,
24754,
24831,
24832,
},
["Templer beschwören zufällig"] = {
24734,
},
["Magische Flügel"] = {
24742,
},
["Templer beschwören"] = {
24744,
24756,
24758,
24760,
},
["Templer beschwören, Auslöser"] = {
24745,
},
["Verkleidung eines Twilightkultisten"] = {
24746,
},
["Fürst Feuer beschwören, Auslöser"] = {
24747,
24766,
},
["Süßes oder Saures"] = {
24751,
},
["Templer Luft beschwören, Auslöser"] = {
24757,
},
["Templer Erde beschwören, Auslöser"] = {
24759,
},
["Templer Wasser beschwören, Auslöser"] = {
24761,
},
["Fürst beschwören, Auslöser"] = {
24762,
},
["Fürst beschwören zufällig"] = {
24763,
},
["Fürst beschwören"] = {
24765,
24768,
24770,
24772,
24783,
},
["Fürst Luft beschwören, Auslöser"] = {
24769,
},
["Fürst Erde beschwören, Auslöser"] = {
24771,
},
["Fürst Wasser beschwören, Auslöser"] = {
24773,
},
["Traumnebel"] = {
24777,
24780,
24956,
},
["Königlichen beschwören, zufällig"] = {
24784,
},
["Königlichen Beschwören, Auslöser"] = {
24785,
},
["Königlichen Beschwören"] = {
24786,
24788,
24789,
24790,
},
["Königlichen Feuer beschwören, Auslöser"] = {
24787,
},
["Königlichen Luft beschwören, Auslöser"] = {
24791,
},
["Königlichen Erde beschwören, Auslöser"] = {
24792,
},
["Königlichen Wasser beschwören, Auslöser"] = {
24793,
},
["Geräucherte Wüstenknödel"] = {
24801,
},
[" Geräucherte Wüstenknödel"] = {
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
["Geisterschatten sichtbar"] = {
24809,
1215375,
},
["Taerars Schemen beschwören"] = {
24841,
24842,
24843,
1214008,
1214010,
1214011,
},
["Erhöhte kritische Trefferchance für Naturzauber"] = {
24852,
},
["Moonkingestalt"] = {
24858,
},
["Blizzconpreis herstellen"] = {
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
["Pfefferminzbonbon aus Undercity"] = {
24875,
},
["Taerars Schemen freigeben"] = {
24886,
},
["Herz der Wildnis Bärengestalteffekt"] = {
24899,
},
["Herz der Wildnis Katzengestalteffekt"] = {
24900,
},
["Fauligen Pilz beschwören"] = {
24904,
1213166,
},
["Emeriss' Aura"] = {
24906,
1213165,
},
["Flaggenwache"] = {
24920,
},
["Ehrenpunkte +398"] = {
24923,
24965,
},
["Schlotternachtsüßigkeit"] = {
24924,
24925,
24926,
24927,
26387,
},
["100 Gesundheit"] = {
24931,
},
["Kanone"] = {
24933,
27766,
},
["Ferngesteuerten Panzer beschwören"] = {
24934,
24935,
},
["Panzerfernsteuerung"] = {
24936,
},
["Panzerfernsteuerung benutzen"] = {
24937,
},
["Fernsteuerung abschalten"] = {
24938,
},
["Verteidigungsstatus 2"] = {
24948,
},
["Defensive State 2 (DND)"] = {
24949,
},
["Ehrenabzeichen der Warsong herstellen (Verlierer)"] = {
24950,
},
["Ehrenabzeichen der Warsong herstellen (Sieger)"] = {
24951,
},
["Ehrenabzeichen des Arathibeckens (Verlierer)"] = {
24952,
},
["Ehrenabzeichen des Arathibeckens (Gewinner)"] = {
24953,
},
["Ehrenabzeichen des Alteractals (Verlierer)"] = {
24954,
},
["Ehrenabzeichen des Alteractals (Gewinner)"] = {
24955,
},
["Fauligen Pilz freigeben"] = {
24958,
},
["500 Gesundheit"] = {
24959,
461571,
},
["Ehrenpunkte +50"] = {
24960,
},
["Ehrenpunkte +82"] = {
24961,
},
["Ehrenpunkte +138"] = {
24962,
},
["Ehrenpunkte +228"] = {
24963,
},
["Ehrenpunkte +378"] = {
24964,
},
["Ehrenpunkte +2388"] = {
24966,
},
["Gong"] = {
24967,
},
["Gelassener Geist"] = {
24968,
},
["Süßes oder Saures aufheben"] = {
24982,
},
["Murlocbaby passiv"] = {
24983,
},
["Murlocbaby beschwören (Blau)"] = {
24985,
},
["Murlocbaby beschwören (Grün)"] = {
24986,
},
["Murlocbaby beschwören (Orange)"] = {
24987,
},
["Murlocbaby beschwören (Weiß)"] = {
24988,
},
["Murlocbaby beschwören (Rosa)"] = {
24989,
},
["Murlocbaby beschwören (Lila)"] = {
24990,
},
["Dämonische Verwandlung"] = {
24992,
1229249,
},
["Angriffskraft - Tiergestalt (+154)"] = {
24994,
},
["Malfurions Schatten"] = {
24999,
},
["Ferngesteuertes Luftschiff beschwören"] = {
25005,
25006,
},
["Wächterglut des Weidenmanns"] = {
25007,
},
["Mine legen"] = {
25024,
},
["Rakete abfeuern"] = {
25030,
},
["Geschoss abfeuern"] = {
25031,
},
["Elementar Spawn-in"] = {
25035,
},
["Blockwert 12"] = {
25036,
},
["Grüner Geist Bildeffekt"] = {
25039,
},
["Schadensschild"] = {
25059,
},
["Bedrohung erhöhen"] = {
25063,
},
["Bedrohung verringern"] = {
25070,
},
["Kobrareflexe"] = {
25077,
},
["Held verwandeln"] = {
25098,
},
["Held zurückverwandeln"] = {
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
["Merithras Erwachen"] = {
25145,
},
["Sleep Visual DND"] = {
25148,
},
["Arygos Rache"] = {
25149,
},
["Magmaregen"] = {
25150,
},
["Drohne der Vekniss beschwören"] = {
25151,
},
["Drohnen der Agro"] = {
25152,
},
["Effekt von Drohnen der Agro"] = {
25153,
},
["Quest - Selbst Mana entziehen"] = {
25157,
},
["Prismatische Barriere herbeirufen"] = {
25159,
},
["Glyphen des Zauberschutzes herbeirufen"] = {
25166,
},
["Die Uralten herbeirufen"] = {
25167,
},
["Frostgrab"] = {
25168,
},
["Feuerjustiz"] = {
25169,
461555,
},
["Time Stop Visual DND"] = {
25171,
},
["Merithra's Wake Visual DND"] = {
25172,
},
["Dreifachangriff"] = {
25175,
},
["Stärke des Ossirian"] = {
25176,
},
["Staghelm Shatters Hammer DND"] = {
25182,
},
["Superkristall"] = {
25186,
},
["Ossiriankristall beschwören"] = {
25192,
},
["Ossiriankristall verschwinden lassen"] = {
25193,
},
["Despawn Adds"] = {
25194,
},
["Weitreichender Schuss der Scharfschützen vom Silithus"] = {
25200,
},
["Anachronos Quest Credit DND"] = {
25201,
},
["Weit reichendes Zerschmettern"] = {
25322,
},
["Verzehren"] = {
25378,
25769,
25775,
26193,
436474,
},
["Feuerwerk"] = {
459153,
461477,
1234895,
1252026,
},
["Angriffsreihenfolge"] = {
25471,
25473,
},
["Feuerwerkseffekt, Mondfest"] = {
25495,
},
["ClearAll"] = {
25565,
28471,
},
["Donnergrollen"] = {
474444,
},
["Idol of Neptulon DND"] = {
25600,
},
["Hass auf zweites Ziel"] = {
25604,
},
["Sandfalle"] = {
25648,
26524,
},
["Erhöhte Ausdauer"] = {
25661,
},
["Recipe: DIRGE TEST LEARN"] = {
25666,
},
["Vereinfachtes Drachisch"] = {
25674,
},
["Sirenenlied"] = {
25678,
},
["Energiezufuhr"] = {
25685,
},
["Superschneeball"] = {
25686,
25687,
},
["Gehirnnahrung"] = {
25690,
25691,
25701,
25703,
25887,
25889,
},
["Nahrungsmittel"] = {
25695,
},
["Alter angereicherter Manakeks"] = {
25697,
},
["Schwärmer des Zaraschwarms beschwören"] = {
25708,
},
["Schwärmer des Zaraschwarms Teleportation"] = {
25709,
25825,
25826,
25827,
25828,
},
["Schwärmer des Zaraschwarms Schleife starten"] = {
25711,
},
["Selbstzwingen - Verbeugen"] = {
25716,
},
["Zauberdurchschlag"] = {
25717,
},
["Zauberdurchschlagskraft"] = {
25718,
},
["Fressen"] = {
25721,
},
["Larve des Zaraschwarms Aggroeffekt"] = {
25724,
},
["Larve des Zaraschwarms Furchteffekt"] = {
25726,
},
["Dunkles Wasser"] = {
25743,
},
["Stachelsalve"] = {
28615,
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
["Zauberdurschschlag"] = {
25766,
},
["Blutiger Tod"] = {
25770,
},
["Mentale Kontrolle"] = {
25772,
},
["Wille des Weavil"] = {
25773,
},
["Summon Narain's Special Bag DND"] = {
25784,
},
["Summon Arcanite Buoy DND"] = {
25785,
},
["Yaujbrut beschwören"] = {
25789,
},
["Xandivious' Dämonentasche"] = {
25791,
},
["Brut freigeben"] = {
25792,
},
["Ahn'Qiraj Belohnung: Stärkungszauber (Nahkampf - 20)"] = {
25794,
},
["Ahn'Qiraj Belohnung: Stärkungszauber (Nahkampf - 40)"] = {
25795,
},
["Ahn'Qiraj Belohnung: Stärkungszauber (Nahkampf - 60)"] = {
25796,
},
["Ahn'Qiraj Belohnung: Stärkungszauber (Zauberer - 20)"] = {
25797,
},
["Ahn'Qiraj Belohnung: Stärkungszauber (Zauberer - 40)"] = {
25798,
},
["Ahn'Qiraj Belohnung: Stärkungszauber (Zauberer - 60)"] = {
25799,
},
["Ahn'Qiraj Belohnung: Stärkungszauber (Auslöser - 20)"] = {
25800,
},
["Aura des Raserei"] = {
25801,
},
["Ahn'Qiraj Belohnung: Stärkungszauber (Auslöser - 40)"] = {
25802,
},
["Ahn'Qiraj Belohnung: Stärkungszauber (Auslöser - 60)"] = {
25803,
},
["Traumesriss heraufbeschwören"] = {
25813,
},
["Markieren"] = {
25824,
},
["Schwärmer des Zaraschwarms Teleportauslöser"] = {
25830,
},
["Schwärmer des Zaraschwarms Schleife 1"] = {
25833,
},
["Schwärmer des Zaraschwarms Schleife 2"] = {
25834,
},
["Schwärmer des Zaraschwarms Schleife 3"] = {
25835,
},
["Massenheilung"] = {
25839,
},
["Vollständige Heilung"] = {
25840,
1265771,
1302510,
},
["Schwärmer freigeben"] = {
25842,
},
["Späherbericht des Zoraschwarms herstellen"] = {
25843,
},
["Schwarm von Schwärmern des Zoraschwarms"] = {
25844,
},
["Späherbericht des Ashischwarms herstellen"] = {
25845,
},
["Eranikus Night Elf DND"] = {
25846,
},
["Späherbericht des Regalschwarms herstellen"] = {
25847,
},
["Test Enemy Crit Bonus - 10%"] = {
25848,
},
["Festtagskrug leeren"] = {
25850,
},
["Vollen Festtagskrug herstellen"] = {
25854,
25856,
},
["Call Scepter DND"] = {
25861,
},
["Schwarze Qirajipanzerdrohne beschwören"] = {
25863,
26655,
31700,
},
["Wird den Festtagskrug leeren"] = {
25864,
},
["Klumpen von Viscidus beschwören"] = {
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
25885,
},
["Viscidus schrumpft"] = {
25893,
27934,
},
["Viscidus wächst"] = {
25897,
},
["Waffenschaden 04"] = {
25901,
},
["Viscidus-Teleportation"] = {
25904,
},
["Selbst unsichtbar machen"] = {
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
["Frostschwäche von Viscidus"] = {
25926,
1215736,
},
["Signet Ring of the Bronze Dragonflight DPS R1 DND"] = {
25927,
},
["Signet Ring of the Bronze Dragonflight DPS R2 DND"] = {
25928,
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
["Viscidus Explosionsauslöser"] = {
25938,
},
["Betörtheit"] = {
25947,
},
["Rentierstaubeffekt"] = {
25952,
},
["Verbessertes Richturteil"] = {
25956,
},
["Erhöhte Zauberdurchschlagskraft 03"] = {
25975,
},
["Toxin"] = {
1310703,
1329328,
},
["Brut Nozdormus Fraktion +1000"] = {
25992,
},
["Membrane von Viscidus"] = {
25994,
},
["Veknis Wächterruf"] = {
25998,
},
["Schneeballwolke"] = {
26000,
},
["Ruf - Ahn'Qiraj Tempelendgegner"] = {
26001,
},
["Viscidus Selbstmord Auslöser"] = {
26003,
},
["Mistelzweig"] = {
26218,
},
["Mistelzweigantwort"] = {
26005,
},
["360°-Drehung"] = {
26009,
26136,
},
["Ruhiger mechanischer Yeti"] = {
26011,
26012,
},
["Im Schlachtfeld"] = {
26014,
},
["Schlachtfeld beendet"] = {
26015,
},
["Streben nach Gerechtigkeit"] = {
26022,
},
["Viscidus verlangsamt"] = {
26034,
},
["Gute Zeiten feiern!"] = {
26035,
},
["Viscidus mehr verlangsamt"] = {
26036,
},
["Schneemann beschwören"] = {
26045,
26468,
26531,
},
["Dreckhügel aufbrechen"] = {
26057,
},
["Ourohügel beschwören"] = {
26058,
26617,
},
["Ouroskarabäen beschwören"] = {
26060,
},
["Ouro beschwören"] = {
26061,
26642,
},
["Geburt bewirken"] = {
26062,
},
["Ouro Abtauchen Bild"] = {
26063,
},
["Panzerschild"] = {
26064,
26065,
},
["Festtagsfreude"] = {
1315217,
1315218,
},
["Ouros Gesundheit einstellen"] = {
26075,
},
["Ouros Gesundheit sichern"] = {
26076,
},
["Donnerstampfer"] = {
26094,
26189,
26190,
1264456,
},
["Muster: Kernteufelsstofftasche"] = {
26091,
},
["Erdhügel-Passiveffekt"] = {
26092,
458390,
},
[" Teufelsstofftasche"] = {
26095,
},
["Jandice Drops Journal DND"] = {
26096,
},
["Erdriss"] = {
26100,
26101,
26139,
412528,
},
["Feger"] = {
26103,
},
["Ouro Abtauchen Auslöser"] = {
26104,
},
["Starren"] = {
26105,
},
["Wiedergeburt der Genesis"] = {
26106,
},
["Finishing-Move des endlosen Lebens"] = {
26107,
},
["Ruf des Eroberers"] = {
26109,
},
["Donnerschlag des Eroberers"] = {
26110,
},
["Abfangen der Schlachtrüstung der unnachgiebigen Stärke"] = {
26111,
},
["Entrinnen des Todesboten"] = {
26112,
},
["Ausweiden des Todesboten"] = {
26113,
},
["Zerhäckseln des Emblems der Schattenschleier"] = {
26114,
},
["Schlafender Haudrauf"] = {
26115,
},
["Feuerbrand des Verdammnisrufers"] = {
26116,
},
["Begleiterbonus der Ritualroben der ungesagten Namen"] = {
26118,
},
["Copy of Increase Nature Dam 50"] = {
26120,
},
["Kettenheilung des Sturmrufers"] = {
26122,
},
["Kettenblitzschlag der Gabe der aufziehenden Stürme"] = {
26123,
},
["Ruf: Horde"] = {
26125,
},
["Ruf: Allianz"] = {
26126,
},
["Blizzard des Mysteriums"] = {
26127,
},
["Widerstand des Mysteriums"] = {
26128,
},
["Sandwurmbasis beschwören"] = {
26133,
},
["Rotationsauslöser"] = {
26137,
},
["Hakententakel beschwören"] = {
26140,
26397,
26398,
1215739,
},
["Augententakel beschwören"] = {
26144,
26145,
26146,
26147,
26148,
26149,
26150,
26151,
26152,
26769,
370187,
370188,
370189,
371047,
1214632,
1214789,
},
["Heilung erhöhen 90"] = {
26154,
},
["Panzer des C'Thun"] = {
26156,
},
["PX-238 Winterwundervolt"] = {
26157,
26272,
26273,
26274,
},
["Ruf: Gnomeregan"] = {
26159,
},
["Ruf: Ironforge"] = {
26160,
},
["Ruf: Stormwind"] = {
26161,
},
["Ruf: Orgrimmar"] = {
26162,
},
["Ruf: Darkspear"] = {
26163,
},
["Ruf: Undercity"] = {
26164,
},
["Ruf: Thunder Bluff"] = {
26165,
},
["Kollossusschlag"] = {
26167,
},
["Heilung des Orakels"] = {
26169,
},
["Verlängerte Dauer: Erneuern"] = {
26171,
},
["Schattenwort: Schmerz der unendlichen Weisheit"] = {
26172,
},
["Arkaner Schuss des Hetzers"] = {
26173,
},
["Schnellfeuern des Hetzers"] = {
26174,
},
["Erhöhte Zauberdurchschlagskraft 10"] = {
26175,
},
["Tierbonus des unsichtbaren Pfads"] = {
26176,
},
["Eingraben"] = {
26182,
26183,
},
["Riesiges Hakententakel teleportieren"] = {
26191,
371286,
},
["Dunkelmeister Gandlings Winterhauchverkleidung"] = {
26199,
},
["Winterhauchdunkelmeister Gandling"] = {
26200,
},
["Zauberdurchschlagskraft 150 Feuerwiderstand"] = {
26203,
},
["Zauberdurchschlagskraft 150 Frostwiderstand"] = {
26204,
},
["Riesiges Hakententakel teleportieren Auslöser"] = {
26205,
},
["Mistelzweig herstellen"] = {
26206,
},
["Frischen Tannenzweig herstellen"] = {
26207,
},
["Winterhauchkanonenmeister Willey"] = {
26209,
},
["Winterhauchprinz Tortheldrin"] = {
26210,
},
["Winterhauchimperator Dagran Thaurissan"] = {
26212,
},
["Riesige Hakententakel beschwören"] = {
26213,
26216,
26217,
},
["Winterhauchkriegshäuptling Rend Blackhand"] = {
26214,
},
["Winterhauchkriegsmeister Voone"] = {
26215,
},
["Magen verlassen"] = {
26221,
26224,
26230,
},
["Heilung erhöhen 121"] = {
26228,
},
["Winterhauch-Goraluk Hammerbruch"] = {
26231,
},
["C'Thun verwandeln-> Phase 2"] = {
26232,
},
["Abtauchen Bild"] = {
26234,
28819,
},
["C'Thun verwundbar"] = {
26235,
},
["Mundtentakel beschwören"] = {
26236,
26237,
26332,
1216141,
},
["Winterfeiernder - männlicher Mensch"] = {
26239,
},
["Winterfeiernder - weiblicher Mensch"] = {
26240,
},
["Winterfeiernder - männlicher Zwerg"] = {
26241,
},
["Winterfeiernder - weiblicher Zwerg"] = {
26242,
},
["Winterfeiernder -  weiblicher Goblin"] = {
26243,
},
["Winterfeiernder - männlicher Goblin"] = {
26244,
},
["Winterfeiernder - weiblicher Nachtelf"] = {
26245,
},
["Winterfeiernder - männlicher Nachtelf"] = {
26246,
},
["Winterfeiernder - weiblicher Orc"] = {
26247,
},
["Winterfeiernder - männlicher Orc"] = {
26248,
},
["Winterfeiernder - weiblicher Tauren"] = {
26249,
},
["Winterfeiernder - männlicher Tauren"] = {
26250,
},
["Winterfeiernder - weiblicher Troll"] = {
26251,
},
["Winterfeiernder - männlicher Troll"] = {
26252,
},
["Winterfeiernder - weiblicher Untoter"] = {
26253,
},
["Winterfeiernder - männlicher Untoter"] = {
26254,
},
["Check Reset"] = {
26255,
26256,
26257,
},
["Selbst freigeben"] = {
26268,
26270,
467762,
1231902,
1237638,
},
["Einschlag auf felsigem Boden"] = {
26271,
},
["PX-238 Winterwundervolt FALLE"] = {
26275,
},
["Taurenschützen beschießen"] = {
26282,
},
["Erhöhte Zauberdurchschlagskraft 5"] = {
26283,
},
["Ouro beschwören Auslöser"] = {
26284,
},
["Teleport von Ouro Auslöser"] = {
26285,
},
["Felsigen Untergrund beschwören"] = {
26287,
},
["Raketenbündel, Blau - N"] = {
26300,
},
["Raketenbündel, Blau - U"] = {
26301,
},
["Raketenbündel, Blau - SO"] = {
26302,
},
["Raketenbündel, Blau - SW"] = {
26303,
},
["Raketenbündel, Rot - U"] = {
26305,
},
["Raketenbündel, Rot - N"] = {
26306,
},
["Raketenbündel, Rot - SO"] = {
26307,
},
["Raketenbündel, Rot - SW"] = {
26308,
},
["Raketenbündel, Grün - U"] = {
26309,
},
["Raketenbündel, Grün - N"] = {
26310,
},
["Raketenbündel, Grün - SO"] = {
26311,
},
["Raketenbündel, Grün - SW"] = {
26312,
},
["Raketenbündel, Lila - U"] = {
26313,
},
["Raketenbündel, Lila - N"] = {
26314,
},
["Raketenbündel, Lila - SO"] = {
26315,
},
["Raketenbündel, Lila - SW"] = {
26316,
},
["Raketenbündel, Weiß - U"] = {
26317,
},
["Raketenbündel, Weiß - N"] = {
26318,
},
["Raketenbündel, Weiß - SO"] = {
26319,
},
["Raketenbündel, Weiß - SW"] = {
26320,
},
["Raketenbündel, Gelb - U"] = {
26321,
},
["Raketenbündel, Gelb - N"] = {
26322,
},
["Raketenbündel, Gelb - SO"] = {
26323,
},
["Raketenbündel, Gelb - SW"] = {
26324,
},
["Wut des Saurfang"] = {
26339,
26341,
},
["Elitesoldat der Kaldorei freigeben"] = {
26340,
},
["Rajaxx Ereignis - Bonusfraktion Cenarius"] = {
26342,
26523,
},
["Rakete, Blau"] = {
26344,
},
["Rakete, Grün"] = {
26345,
},
["Rakete, Lila"] = {
26346,
},
["Rakete, Rot"] = {
26347,
},
["Rakete, Weiß"] = {
26348,
},
["Rakete, Gelb"] = {
26349,
},
["Rakete, Blau Groß"] = {
26351,
},
["Rakete, Grün Groß"] = {
26352,
},
["Rakete, Lila Groß"] = {
26353,
},
["Rakete, Rot Groß"] = {
26354,
},
["Rakete, Weiß Groß"] = {
26355,
},
["Rakete, Gelb Groß"] = {
26356,
},
["Raketenbündel, Blau - O"] = {
26357,
},
["Raketenbündel, Grün - O"] = {
26358,
},
["Raketenbündel, Lila - O"] = {
26359,
},
["Raketenbündel, Rot - O"] = {
26360,
},
["Raketenbündel,  Weiß - O"] = {
26361,
},
["Raketenbündel, Gelb - O"] = {
26362,
},
["Alle entfernen"] = {
26368,
},
["Elunes Kerze"] = {
26622,
26623,
26624,
26625,
26636,
26649,
},
["Mondfesteinladung herstellen"] = {
26375,
},
["Combo PROC Test"] = {
26376,
},
["My Little PROC"] = {
26377,
},
["Nachtelfenbotin"] = {
26383,
},
["Nachtelfenverkäufer des Mondfests"] = {
26384,
},
["Omens Mondlicht"] = {
26392,
},
["Elunes Segen"] = {
26393,
26394,
},
["Portal (Grundzustand) beschwören"] = {
26396,
371119,
371121,
1214686,
},
["Tentakel freigeben"] = {
26399,
},
["Tent Port freigeben"] = {
26404,
},
["Feuerschaden erhöhen 57"] = {
26405,
},
["Hornisse des Zaraschwarms freigeben"] = {
26447,
},
["Heilung erhöhen 143"] = {
26461,
},
["Mondfestglück!"] = {
26462,
},
["Launischer Widerstandsschild"] = {
26464,
26465,
29286,
1213210,
1213211,
1213221,
},
["Mondfestteleport: Fehler"] = {
26471,
},
["Riesiges Portal (Grundzustand) beschwören"] = {
26477,
371123,
},
["Erkenntnis der Qiraji"] = {
26481,
},
["Raketenbündel, Blau Groß - U"] = {
26483,
},
["Raketenbündel, Blau Groß - N"] = {
26484,
},
["Raketenbündel, Blau Groß - SO"] = {
26485,
},
["Raketenbündel, Blau Groß - SW"] = {
26486,
},
["Raketenbündel, Blau Groß O"] = {
26487,
},
["Schlachtfeld betreten"] = {
26489,
},
["Raketenbündel, Grün Groß - U"] = {
26491,
},
["Raketenbündel, Grün Groß - N"] = {
26492,
},
["Raketenbündel, Grün Groß - SO"] = {
26493,
},
["Raketenbündel, Grün Groß - SW"] = {
26494,
},
["Raketenbündel, Grün Groß - O"] = {
26495,
},
["Raketenbündel, Lila Groß - U"] = {
26496,
},
["Raketenbündel, Lila Groß - N"] = {
26497,
},
["Raketenbündel, Lila Groß - SO"] = {
26498,
},
["Raketenbündel, Lila Groß - SW"] = {
26499,
},
["Raketenbündel, Lila Groß - O"] = {
26500,
},
["Raketenbündel, Rot Groß - U"] = {
26501,
},
["Raketenbündel, Rot Groß - N"] = {
26502,
},
["Raketenbündel, Rot Groß - SO"] = {
26503,
},
["Raketenbündel, Rot Groß - SW"] = {
26504,
},
["Raketenbündel, Rot Groß - O"] = {
26505,
},
["Raketenbündel, Weiß Groß - U"] = {
26506,
26511,
},
["Raketenbündel, Weiß Groß - N"] = {
26507,
},
["Raketenbündel, Weiß Groß - SO"] = {
26508,
},
["Raketenbündel, Weiß Groß - SW"] = {
26509,
},
["Raketenbündel, Weiß Groß - O"] = {
26510,
},
["Raketenbündel, Gelb Groß - N"] = {
26512,
},
["Raketenbündel, Gelb Groß - SO"] = {
26513,
},
["Raketenbündel, Gelb Groß - SW"] = {
26514,
},
["Raketenbündel, Gelb Groß - O"] = {
26515,
},
["Nachtelfischer Abgesandter des Mondfests"] = {
26520,
},
["Mondfestglück"] = {
26522,
},
["Rentier beschwören"] = {
26528,
26530,
},
["Helfer beschwören"] = {
26533,
26534,
26536,
26537,
},
["Larve des Zaraschwarms beschwören"] = {
26538,
26539,
},
["Omen, Selbstschaden"] = {
26544,
},
["Neutralisieren"] = {
26787,
},
["Viscidus beschwören Auslöser"] = {
26564,
},
["Prophet Skeram stirbt"] = {
26570,
},
["Toxischen Brühschleimer freigeben"] = {
26585,
},
["Wahre Erfüllung abbrechen"] = {
26589,
},
["Teleportbild"] = {
26591,
},
["Basis freigeben"] = {
26594,
},
["Immunitätseffekt: Spott & Greifmichan"] = {
26602,
},
["Zwilling initiieren"] = {
26603,
},
["Halluzinationsunsichtbarkeit"] = {
26604,
},
["Klumpfen freigeben"] = {
26608,
},
["Schlag des Ungleichgewichts"] = {
26613,
462584,
},
["Wurm freigeben"] = {
26618,
},
["Ouroskarabäen regelmäßig beschwören"] = {
26619,
},
["Manaflächenbrand"] = {
26626,
},
["Zwillingsselbstmord"] = {
26628,
},
["Spawn Jungtiere der Vekniss"] = {
26630,
26631,
26632,
},
["Klumpengeschwindigkeit"] = {
26633,
26634,
},
["Zwillingsteleport Bildeffekt"] = {
26638,
},
["Soforttöten zurücksetzen"] = {
26644,
},
["Ei von Buru Auslöser"] = {
26646,
},
["Magen wegteleportieren Effekt"] = {
26648,
},
["Bedrohung"] = {
26658,
27674,
1238678,
},
["Valentinsgruß"] = {
26663,
26923,
26924,
27541,
27547,
27548,
27549,
27550,
},
["Die Macht der Freundschaft"] = {
26664,
},
["Liebesbeweis erhalten"] = {
26665,
},
["Schadensschild 2"] = {
26666,
},
["Schaden8"] = {
26667,
27254,
},
["Zuckerherz herstellen"] = {
26668,
26670,
26671,
26672,
26673,
26674,
26675,
26676,
},
["Angebetet"] = {
26680,
},
["Get Gosssip, Test"] = {
26683,
},
["Tratsch erhalten, Mann"] = {
26684,
},
["Tratsch erhalten, Frau"] = {
26685,
},
["Heilung erhöhen 110"] = {
26690,
},
["Feuerschaden erhöhen 59"] = {
26694,
},
["Feuerschaden erhöhen 60"] = {
26695,
},
["Feuerschaden erhöhen 61"] = {
26696,
},
["Feuerschaden erhöhen 63"] = {
26697,
},
["Feuerschaden erhöhen 64"] = {
26698,
},
["Feuerschaden erhöhen 66"] = {
26699,
},
["Feuerschaden erhöhen 67"] = {
26700,
},
["Feuerschaden erhöhen 69"] = {
26701,
},
["Feuerschaden erhöhen 70"] = {
26702,
},
["Feuerschaden erhöhen 72"] = {
26703,
},
["Arkanschaden erhöhen 56"] = {
26704,
},
["Arkanschaden erhöhen 57"] = {
26705,
},
["Arkanschaden erhöhen 59"] = {
26706,
},
["Arkanschaden erhöhen 60"] = {
26707,
},
["Arkanschaden erhöhen 61"] = {
26708,
},
["Arkanschaden erhöhen 63"] = {
26709,
},
["Arkanschaden erhöhen 64"] = {
26710,
},
["Arkanschaden erhöhen 66"] = {
26711,
},
["Arkanschaden erhöhen 67"] = {
26712,
},
["Arkanschaden erhöhen 69"] = {
26713,
},
["Arkanschaden erhöhen 70"] = {
26714,
},
["Arkanschaden erhöhen 72"] = {
26715,
},
["Schattenschaden erhöhen 56"] = {
26728,
},
["Schattenschaden erhöhen 57"] = {
26729,
},
["Schattenschaden erhöhen 59"] = {
26730,
},
["Schattenschaden erhöhen 60"] = {
26731,
},
["Schattenschaden erhöhen 61"] = {
26732,
},
["Schattenschaden erhöhen 63"] = {
26733,
},
["Schattenschaden erhöhen 66"] = {
26734,
},
["Schattenschaden erhöhen 67"] = {
26735,
},
["Schattenschaden erhöhen 70"] = {
26736,
},
["Schattenschaden erhöhen 72"] = {
26737,
},
["Riesiges Augententakel beschwören"] = {
26766,
26767,
26768,
},
["Liebe entdecken"] = {
26802,
},
["Heilung erhöhen 187"] = {
26814,
28150,
},
["ImKampf-Auslöser beschwören"] = {
26837,
},
["ImKampf-Auslöser freigeben"] = {
26838,
},
["Verliebt"] = {
26869,
},
["Amorous Timer, Standard Test"] = {
26870,
},
["'Verliebt' aufheben"] = {
26879,
},
["Hass bis 75%"] = {
26886,
},
["Gebrochenes Herz"] = {
26898,
},
["Freundschaftsband vergeben"] = {
28180,
},
["Belohnung UND Questobjekt erhalten, Allgemein, Darnassus"] = {
26901,
},
["'Gebrochenes Herz' aufheben, Band herstellen"] = {
26921,
},
["Pandababy beschwören"] = {
26972,
},
["Blizzconpreis herstellen (Euro)"] = {
26973,
},
["Teilnahmepreis herstellen"] = {
26974,
},
["Schleichende Pest aus"] = {
27027,
},
["Sword Specialization (OLD)"] = {
27035,
},
["Gesundheit des Begleiters +3% erhöht"] = {
27039,
},
["Kritische Trefferchance des Begleiters +2% erhöht"] = {
27042,
},
["Schwarzer Diamant"] = {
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
["Schaden des Begleiters +3% erhöht"] = {
27205,
468267,
},
["Rüstung des Begleiters +10% erhöht"] = {
27208,
},
["Belohnung UND Questobjekt erhalten, Wache von Stormwind"] = {
27242,
},
["Belohnung UND Questobjekt erhalten, Wache von Ironforge"] = {
27244,
},
["Belohnung UND Questobjekt erhalten, Wache von Darnassus"] = {
27245,
},
["Belohnung UND Questobjekt erhalten, Wache von Undercity"] = {
27246,
},
["Belohnung UND Questobjekt erhalten, Wache von Orgrimmar"] = {
27247,
},
["Belohnung UND Questobjekt erhalten, Wache von Thunder Bluff"] = {
27248,
},
["Spektralen Assassinen beschwören"] = {
27249,
},
["Schaden9"] = {
27255,
},
["Schaden10"] = {
27258,
},
["Schaden11"] = {
27261,
},
["Energieentzug"] = {
27287,
27288,
27289,
},
["Magiestab beschwören"] = {
27291,
},
["Entschlossenheit des Kriegers"] = {
450589,
},
["Ektoplasmadestillierer"] = {
27420,
},
["Zorn des Kreuzfahrers"] = {
27498,
},
["Belohnung UND Questobjekt erhalten, Allgemein, Ironforge"] = {
27503,
},
["Questobjekt erhalten, Wache von Darnassus"] = {
27504,
},
["Belohnung UND Questobjekt erhalten, Allgemein, Orgrimmar"] = {
27505,
},
["Questobjekt erhalten, Wache von Ironforge"] = {
27506,
},
["Questobjekt erhalten, Wache von Orgrimmar"] = {
27507,
},
["Belohnung UND Questobjekt erhalten, Allgemein, Stormwind"] = {
27509,
},
["Questobjekt erhalten, Wache von Stormwind"] = {
27510,
},
["Belohnung UND Questobjekt erhalten, Allgemein, Thunder Bluff"] = {
27511,
},
["Belohnung UND Questobjekt erhalten, Allgemein, Undercity"] = {
27512,
},
["Questobjekt erhalten, Wache von Thunder Bluff"] = {
27513,
},
["Questobjekt erhalten, Wache von Undercity"] = {
27515,
},
["Erhöhte Zauberdurchschlagskraft 02"] = {
27516,
},
["Questobjekt erhalten, Allgemein, Darnassus"] = {
27519,
},
["Questobjekt erhalten, Allgemein, Ironforge"] = {
27520,
},
["Questobjekt erhalten, Allgemein, Orgrimmar"] = {
27523,
},
["Questobjekt erhalten, Allgemein, Thunder Bluff"] = {
27524,
},
["Questobjekt erhalten, Allgemein, Stormwind"] = {
27525,
},
["Questobjekt erhalten, Allgemein, Undercity"] = {
27529,
},
["Ersatz für das Amulett von Lord Valthalaks herstellen"] = {
27537,
},
["Ersatz für das obere Stück von Lord Valthalaks Amulett herstellen"] = {
27542,
},
["Ersatz für das linke Stück von Lord Valthalaks Amulett herstellen"] = {
27544,
},
["Feendrachengestalt"] = {
27546,
},
["Armors Pfeil"] = {
27552,
},
["Ersatz für  Isaliens Räuchergefäß der Beschwörung"] = {
27558,
},
["Ersatz für  Mor Grayhoofs Räuchergefäß der Beschwörung"] = {
27560,
},
["Ersatz für  Kormoks Räuchergefäß der Beschwörung"] = {
27562,
},
["Ersatz für  Jariens & Sothos' Räuchergefäß der Beschwörung"] = {
27563,
},
["Ersatz für   Lord Valthalaks Räuchergefäß der Beschwörung"] = {
27566,
},
["Picknickdecke Effekt"] = {
27568,
},
["Blütenregen"] = {
27569,
},
["Q. Pido beschwören"] = {
28960,
},
["Liebesrausch"] = {
27572,
},
["Picknickschmaus"] = {
27573,
},
["Picknickschmaus Kanal"] = {
27575,
},
["Dirks intelligentes Gift"] = {
27582,
},
["Dirk's Rememberin' Poison Effect DND"] = {
27583,
},
["Teleportieren: IF/UC"] = {
27600,
27601,
},
["Dungeon Set 2.0 Geister"] = {
27614,
},
["Drop Obsidian"] = {
27627,
27628,
27629,
27630,
27631,
},
["Geist von Jarien beschwören"] = {
27643,
},
["Geist von Sothos beschwören"] = {
27644,
},
["Jariens/Sothos' Gewinnerkiste beschwören"] = {
27645,
},
["Picknickdecke Ritualeffekt"] = {
27651,
},
["Love is in the Air Test"] = {
27654,
},
["Check end, Valentinsgruß"] = {
27657,
},
["Valentinstag, Geschenk gegeben"] = {
27663,
},
["Geheime Technik initiieren"] = {
27672,
},
["Fünf-Fettfinger-Pressur-Herzexplosionstechnik"] = {
27673,
},
["Herzexplosion"] = {
27676,
},
["Ziele neu bewerten"] = {
27678,
},
["Zu Razelikh teleportieren (Gruppe)"] = {
27686,
27694,
},
["Brotsack mit hausgemachtem Brot aus Stormwind herstellen"] = {
27705,
},
["Kiste hausgemachtes Bier von Ironforge herstellen"] = {
27707,
},
["Dunkle Versuchung"] = {
29331,
},
["Muster: Verzauberte Runenstofftasche"] = {
27727,
},
["Eisengewebte Kampfrüstung"] = {
27733,
},
["Liebe liegt in der Luft"] = {
27741,
},
["Timer für 'Verliebt', Standard"] = {
27742,
},
["Nitrobeschleuniger"] = {
27746,
},
["Dampfpanzer passiv"] = {
27747,
},
["100 Mana"] = {
27748,
},
["Panzer initiieren"] = {
27749,
},
["Ektoplasmadestillierer herstellen"] = {
27752,
},
["Extradimensionalen Geisterdetektor herstellen"] = {
27754,
},
["Banner der Provokation herstellen"] = {
27755,
},
["Unvervollständigtes Banner der Provokation herstellen"] = {
27756,
},
["Schildgenerator"] = {
27759,
},
["Buchband"] = {
27762,
},
["Totem"] = {
27763,
},
["Fetisch"] = {
27764,
},
["Beschädigter Panzer"] = {
27771,
},
["Ysida befreit - Ruf bei der Argentumdämmerung"] = {
27773,
},
["Der wilde Sturm"] = {
27774,
449935,
},
["Gabe der Natur"] = {
27781,
},
["Energiegeladene Rüstung des Jägers"] = {
27785,
},
["Energiegeladene Rüstung des Schurken"] = {
27787,
},
["Heilige Reichweite"] = {
27789,
},
["Sam's Test Spell #2"] = {
27802,
},
["Gesegnete Erholung"] = {
27811,
},
["Leerenschlag"] = {
1238309,
1238310,
1238311,
},
["Rimblat Grows Flower DND"] = {
27824,
},
["Schattenmal"] = {
27825,
},
["Pläne: Weisenklinge"] = {
27834,
},
["Beweglichkeit +25"] = {
27836,
},
["Verbesserte Vampirumarmung"] = {
27839,
},
["[PH] Cystal Bazooka"] = {
27849,
},
["[PH] Kill Summoner Buff"] = {
27852,
},
["Das Ultimatum des Barons"] = {
27861,
27863,
27864,
27865,
},
["Gallwürgerschlag"] = {
27862,
},
["Nekropolentiere beschwören"] = {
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
["Lehrling beschwören"] = {
27884,
28007,
},
["Falle für gestörte Diener, klein"] = {
27885,
},
["Dienerfalle stören, Strebe"] = {
27886,
},
["Diener Spawner, klein"] = {
27887,
},
["Dienerbeschwörer, Strebe"] = {
27888,
},
["Spawn Gallschlamm"] = {
27889,
},
["Zum Anker 1"] = {
27892,
27928,
27935,
},
["Zum Anker 2"] = {
27893,
27929,
27936,
},
["Beschwörer töten, der Boss beschwört"] = {
27894,
},
["Kristallkörper erschaffen"] = {
27895,
},
["Zufälligen Schädelhaufen wählen"] = {
27896,
27930,
27938,
},
["Zauberschutz"] = {
27900,
1215625,
},
["An Schädeln verankern"] = {
27915,
27931,
27937,
},
["Spektralen Lehrling beschwören"] = {
27921,
},
["Spektralen Ritter beschwören"] = {
27932,
},
["Unsichtbarer Pirscher"] = {
27933,
},
["Spektralen Reiter beschwören"] = {
27939,
},
["Flugroute"] = {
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
["Arkane Tarnung"] = {
28006,
},
["Ritter beschwören"] = {
28008,
28009,
},
["Berittenen Ritter beschwören"] = {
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
["Nach links teleportieren"] = {
28025,
},
["Nach rechts teleportieren"] = {
28026,
},
["Kristall bestrahlen, Bestrahler beschwören"] = {
28031,
},
["Kristall bestrahlen"] = {
28032,
},
["Aggro gegen alle in Sichtlinie"] = {
28033,
},
["Hass auf alle in Sichtlinie"] = {
28034,
},
["Gothikerscheinung zurücksetzen"] = {
28035,
},
["Kristall beschädigen"] = {
28041,
},
["Strebenfalle"] = {
28054,
},
["Kristallkörper bestrahlen"] = {
28056,
348571,
},
["Strebenkanalisierung"] = {
28078,
},
["Brust der Knochensense"] = {
28081,
},
["BRD Kill Credit Trigger"] = {
28082,
},
["BRD Kill Credit Effect"] = {
28083,
},
["Kanalisierung brechen"] = {
28087,
},
["Armschienen der Knochensense"] = {
28088,
},
["Zeitgeber für Freigabe von Dienern"] = {
28090,
},
["Freigabe, selbst"] = {
28091,
},
["Geißelaufseher beschwören"] = {
28092,
},
["Zeitgeber für Aufseher"] = {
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
["Stalaggtesla - Passiv"] = {
28097,
},
["Stalaggteslaeffekt"] = {
28098,
},
["Brustplatte der Knochensense"] = {
28107,
},
["Feugentesla - Passiv"] = {
28109,
},
["Feugenteslaeffekt"] = {
28110,
},
["Blockwert 21"] = {
28112,
},
["Didiers Mal"] = {
28114,
28115,
},
["Jariens Leiche freigeben"] = {
28116,
},
["Sothos Leiche freigeben"] = {
28117,
},
["PvP Armor Increased Critical 1"] = {
28118,
},
["Geistpartikel (violett)"] = {
28126,
},
["Filmen"] = {
28129,
},
["Schildbeschwörer herstellen"] = {
28132,
},
["Kraftwoge"] = {
28134,
415105,
415712,
440285,
468526,
},
["Feugen initiieren"] = {
28138,
},
["Stalagg - Passiv"] = {
28139,
},
["Portaleffekt: Karazhan"] = {
28147,
},
["Heilung erhöhen 280"] = {
28151,
},
["Heilung erhöhen 300"] = {
28152,
},
["Atiesh Schaden und Heilung für Priester"] = {
28155,
},
["Thadius Spawn"] = {
28160,
},
["Mutagene Injektion"] = {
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
["Ultimatum des Barons aufheben"] = {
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
["Mutationseffekt"] = {
28190,
},
["Dienerfalle erschaffen: Ghul/Skelett"] = {
28194,
},
["Dienerfalle erschaffen: Geist/Ghul"] = {
28195,
},
["Dienerfalle erschaffen: Geist/Skelett"] = {
28196,
},
["Lagertyp: Geister/Skelette"] = {
28197,
},
["Lagertyp: Geister/Ghule"] = {
28198,
},
["Lagertyp: Ghule/Skelette"] = {
28199,
},
["Überlegenheit"] = {
28204,
},
["Lagertyp auswählen"] = {
28201,
},
["Lagertyp finden"] = {
28203,
},
["Gletscherhandschuhe"] = {
1223764,
},
["Mutagene Explosion"] = {
28206,
},
["Gletscherweste"] = {
1223760,
},
["Gletscherumhang"] = {
1223762,
},
["Gletscherhandschutz"] = {
1223766,
},
["Zombiefraß beschwören"] = {
28216,
28217,
},
["Verstrahlten Schleim beschwören"] = {
28218,
},
["Polartunika"] = {
1223780,
},
["Polarhandschuhe"] = {
1223782,
},
["Polararmschienen"] = {
1223784,
},
["Eisschuppenbrustplatte"] = {
1223774,
},
["Eisschuppenstulpen"] = {
28258,
1223776,
},
["Eisschuppenarmschienen"] = {
1223778,
},
["AE Charm"] = {
28225,
},
["(DND) Summon Crystal Minion, finder"] = {
28227,
},
["Erscheinungsort für Diener"] = {
28234,
},
["Suche des Zombiefraßes"] = {
28235,
28236,
28238,
28239,
28404,
},
["Immunität Verwandlung/Furcht"] = {
28237,
},
["Eisfluchbrustplatte"] = {
28251,
1223787,
},
["Eisfluchstulpen"] = {
1223789,
},
["Eisflucharmschienen"] = {
1223791,
},
["Pläne: Eisfluchbrustplatte"] = {
28245,
},
["Beschwörer töten, Boss beschwören"] = {
28250,
},
[" Eisflucharmschienen"] = {
28252,
1223792,
},
[" Eisfluchstulpen"] = {
28253,
1223790,
},
[" Polartunika"] = {
28254,
1223781,
},
[" Polarhandschuhe"] = {
28255,
1223783,
},
[" Polararmschienen"] = {
28256,
1223785,
},
[" Eisschuppenbrustplatte"] = {
28257,
1223775,
},
[" Eisschuppenarmschienen"] = {
28259,
1223779,
},
[" Gletscherweste"] = {
28260,
1223761,
},
[" Gletscherhandschuhe"] = {
28261,
1223765,
},
[" Gletscherhandschutz"] = {
28262,
1223767,
},
[" Gletscherumhang"] = {
28263,
1223763,
},
["Traktorstrahl"] = {
28266,
},
["Kreis öffnen"] = {
28278,
},
["Schleimbombardement"] = {
28280,
},
["Bericht Lager-Melder"] = {
28281,
},
[" Verwandlung: Schwein"] = {
28285,
},
["Create Handbook DND"] = {
28287,
},
["Omarions Geheimnisse"] = {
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
["Zeitgeber für Freigabe von Dienern, selten"] = {
28292,
},
["Blitzschlagtotem"] = {
28298,
},
["Hasserfüllter Stoß - Vorbereitung"] = {
28307,
1325877,
},
["Hasserfüllter Stoß"] = {
28308,
460373,
460374,
1325876,
},
["Berührung des Flammenschockers"] = {
28314,
},
["Tent Prot (DND)"] = {
28316,
},
["Kleines Mal der Dämmerung herstellen"] = {
28319,
},
["Mal der Dämmerung herstellen"] = {
28320,
},
["Großes Mal der Dämmerung herstellen"] = {
28321,
},
["Blockwert 32"] = {
28325,
},
["Bericht, Melder-Lager"] = {
28326,
},
["Wirbelwindvorbereitung"] = {
28333,
},
["Ruhmesstoß"] = {
28336,
},
["Magnetische Anziehung"] = {
28337,
28338,
28339,
},
["Kristall herstellen"] = {
28344,
},
["Berichtauslöser"] = {
28345,
},
["Berichtzeitgeber, Lager"] = {
28346,
},
["Dimensionssauger"] = {
28348,
},
["Freigabe, andere"] = {
28349,
},
["Bericht, Lager-Melder, Tod"] = {
28351,
},
["Reaper of Souls DND"] = {
28355,
},
["Auslöser für Teslas"] = {
28359,
},
["Schaden gegen Wachen"] = {
28364,
},
["Bericht, Melder-Fernmelder"] = {
28365,
},
["Bericht, Fernmelder-Melder"] = {
28366,
},
["Bericht, Vertretung-Nekropole"] = {
28367,
},
["Bericht, Nekropole-Vertretungen"] = {
28373,
},
["Portal der Schatten"] = {
28383,
28384,
},
["Nekropole bestrahlen"] = {
28386,
},
["Portal der Schatten verschwinden lassen"] = {
28392,
},
["Ruf - Booty Bay +500"] = {
28393,
},
["Ruf - Ratchet +500"] = {
28394,
},
["Zeitgeber für Bericht, Nekropole"] = {
28395,
},
["Ruf - Everlook +500"] = {
28396,
},
["Ruf - Gadgetzan +500"] = {
28397,
},
["Arkane Neuerung"] = {
28402,
},
["Ruf des Aschenbringers"] = {
348779,
},
["Beschwörung Typ A, Auslöser"] = {
28415,
},
["Beschwörung Typ B, Auslöser"] = {
28416,
},
["Beschwörung Typ C, Auslöser"] = {
28417,
},
["Beschwörung Typ A"] = {
28421,
},
["Beschwörung Typ B"] = {
28422,
},
["Beschwörung Typ C"] = {
28423,
},
["Gesprungenen nekrotischen Kristall beschwören"] = {
28424,
},
["Beschwörung Typ A, regelmäßig (3 Sek.)"] = {
28425,
},
["Beschwörung Typ B, regelmäßig (30 Sek.)"] = {
28426,
},
["Beschwörung Typ C, regelmäßig (30 Sek.)"] = {
28427,
},
["Sofort wirkendes Gift Proc"] = {
28429,
},
["Tempo anpassen"] = {
28432,
},
["Spinnennetz"] = {
28434,
},
["Ewige Quintessenz herstellen"] = {
28439,
},
["Aschenbringereffekt 000"] = {
28441,
},
["Aschenbringereffekt 001"] = {
28442,
},
["Geist verwandeln"] = {
28443,
},
["Portaleffekt: Todesritterflügel"] = {
28444,
},
["Auslöser: alle angreifen"] = {
28446,
},
["Lager erhält Bericht"] = {
28449,
},
["Wellenmonster freigeben"] = {
28452,
},
["Beschwörung Typ D, regelmäßig"] = {
28453,
},
["Beschwörung Typ D"] = {
28454,
},
["Beschwörung Typ D, Auslöser"] = {
28455,
},
["Frostaura"] = {
28529,
},
["Schadenserhöhung für Todesmantel"] = {
28541,
},
["Nicht aufspürbar"] = {
28559,
1262574,
1326203,
},
["Arkane Widerstandsfähigkeit"] = {
28574,
},
["Spitzer Stachel"] = {
28614,
},
["Fangnetz"] = {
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
["Fangnetz beschwören"] = {
28627,
},
["Fangnetz entfernen"] = {
28628,
28629,
},
["Seuchenklaue eintauchen"] = {
28663,
},
["Erhöhter Zauberdurchschlag 06"] = {
28680,
},
["Auferweckung der Seele"] = {
28681,
},
["Sprung"] = {
28683,
},
["Heilung erhöhen 161"] = {
28686,
},
["Mograine Cometh DND"] = {
28688,
},
["Vergebung"] = {
28697,
},
["Schwachen nekrotischen Kristall beschwören"] = {
28699,
},
["Angriffskraft 100"] = {
28735,
},
["Heilung erhöhen 178"] = {
28736,
},
["Gedächtnisschwund"] = {
28737,
},
["Traumwandler"] = {
28743,
},
["Verseuchtes Herz"] = {
28746,
},
["Sofortiger Selbstmord"] = {
28748,
1245536,
},
["Spektralseite überprüfen"] = {
28749,
},
["Furor des Aschenbringers"] = {
28754,
},
["Pirscher's Freund"] = {
28756,
28757,
28758,
},
["Nicht dort"] = {
28761,
},
["Anpassungsfähige Abwehr"] = {
28764,
},
["Elementarverwundbarkeit"] = {
28771,
},
["Loathebs Abglanz"] = {
1220659,
},
["Angriff auf Spektralseite"] = {
28781,
},
["Selbstbetäubung und Immunität"] = {
28782,
},
["Häschen des Sonnenwendfeuers beschwören"] = {
28784,
},
["Heuschreckenschwarm"] = {
28785,
},
["Heilige Macht"] = {
28789,
},
["Erhöhte Zauberdurchschlagskraft 07"] = {
28799,
},
["Offenbarung"] = {
28802,
1248808,
1323377,
1323392,
1323400,
1323410,
1323418,
1323419,
},
["Enormer Stärkungszauber des Freudenfeuers"] = {
28803,
},
["Heilung erhöhen 238"] = {
28805,
},
["Brennstoff ins Freudenfeuer werfen"] = {
29437,
},
["Energierausch"] = {
28812,
28813,
},
["Schwachstelle aufdecken"] = {
28814,
28815,
},
["Energie der Totems"] = {
28818,
},
["Macht der Totems"] = {
28823,
},
["Blutsaugen"] = {
28831,
28839,
},
["Mal von Korth'azz"] = {
28832,
461155,
1226221,
},
["Mal von Blaumeux"] = {
28833,
1226219,
},
["Mal von Morgraine"] = {
28834,
1226220,
},
["Mal von Zeliek"] = {
28835,
1226218,
},
["Angriffskraft 98"] = {
28840,
},
["Erhöhte Trefferchance"] = {
28842,
},
["Zaubertrefferchance erhöhen"] = {
28843,
30441,
},
["Von der Schippe springen"] = {
28845,
28846,
400023,
400024,
},
["Reinigende Flammen"] = {
29126,
29135,
29136,
29138,
29139,
},
["Brennstoffvorrat für das Freudenfeuer des Sonnenwendfests"] = {
28860,
},
["Sonnenwendfest, Freudenfeuer entfernen"] = {
28861,
},
["Zone der Leere"] = {
431704,
},
["Leichenskarabäen beschwören (10)"] = {
28864,
28961,
},
["Verzehrung"] = {
28874,
1239255,
},
["Erhöhter Zauberdurchschlag 04"] = {
28869,
},
["Untotentöter 60"] = {
28870,
},
["Rechtschaffenes Feuer"] = {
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
["Untotentöter 99"] = {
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
["Verwesendes Fleisch"] = {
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
["Seuchenschleim (schwarz)"] = {
28987,
},
["Seuchenschleim (blau)"] = {
28988,
},
["Seuchenschleim (grün)"] = {
28989,
},
["Seuchenschleim (rot)"] = {
28990,
},
["Leichenskarabäen beschwören (Verzögerung)"] = {
28992,
28994,
},
["Schutz der Elemente"] = {
28996,
},
["Elementare Reichweite"] = {
28999,
},
["Sturmbeherrschung"] = {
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
["Auge des Sturms"] = {
29062,
},
["Erhöhter Schaden 2"] = {
29068,
},
["Erhöhter Schaden gegen Untote"] = {
29069,
},
["Waffenbeherrschung"] = {
29082,
29084,
29086,
29087,
29088,
},
["Erhöhte Rüstung des Gläubigen 200"] = {
29089,
},
["Erhöhte Rüstung der Furcht 200"] = {
29090,
},
["Erhöhte Rüstung des Magisters 200"] = {
29091,
},
["Erhöhte Rüstung der Ehre 200"] = {
29092,
},
["Erhöhte Rüstung des Lichts 200"] = {
29093,
},
["Erhöhte Rüstung des Bestienjägers 200"] = {
29094,
},
["Erhöhte Rüstung der Elemente 200"] = {
29095,
},
["Erhöhte Rüstung der Schattenkunst 200"] = {
29096,
},
["Erhöhte Rüstung des Wildherzens 200"] = {
29097,
},
["Flamme von Darnassus herstellen"] = {
29099,
},
["Flamme von Stormwind herstellen"] = {
29101,
},
["Flamme von Ironforge herstellen"] = {
29102,
},
["Anub'Rekhans Aura"] = {
29103,
29104,
},
["Leichenskarabäen beschwören (5)"] = {
29105,
},
["Unterbrechungsruf"] = {
29107,
},
["Fangnetz zerstören"] = {
29108,
},
["Wütende Reittiere beschwören"] = {
29110,
},
["Dauerfurcht"] = {
29111,
},
["Held der Dämmerung"] = {
29112,
29113,
1219521,
1219522,
},
["Weitere Häschen des Freudenfeuers"] = {
29114,
},
["Hoffnungslos"] = {
29125,
},
["Stärkungszauber des Maibaums"] = {
29127,
},
["Flamme von Orgrimmar herstellen"] = {
29130,
},
["Flamme von Thunder Bluff herstellen"] = {
29132,
},
["Flamme von Undercity herstellen"] = {
29133,
},
["Gargoylesteingestalt visuell"] = {
29153,
},
["Create iCoke Giftbox Voucher"] = {
29156,
},
["Kritischer Zauber 2 erhöht"] = {
29159,
},
["Starker Strom"] = {
29171,
},
["Sonnenbaumkanalisierung"] = {
29172,
29531,
29532,
},
["Effekt des Sonnenbaumrituals"] = {
29173,
},
["Tanz um den Sonnenbaum"] = {
29175,
},
["Teleport to Twin Emps Effect DND"] = {
29181,
},
["Zu Zwillingsimperatoren teleportieren"] = {
29182,
},
["Immunität gegen Verwandlung"] = {
29183,
},
["Natürliche Anmut"] = {
29187,
},
["Teleport in die letzte Kammer"] = {
29188,
},
["Geschick der Heilung"] = {
29189,
29191,
},
["Teleport to Final Chamber Effect DND"] = {
29190,
},
["Verbesserte Waffentotems"] = {
29192,
29193,
},
["Pfad der Heilung"] = {
29206,
},
["Feuriges Festgebräu"] = {
29220,
},
["Immunität gegen alles"] = {
29230,
},
["Teleportrückkehr"] = {
29231,
},
["Pilzwucher"] = {
29232,
1325556,
},
["Biest des unsichtbaren Pfads"] = {
29233,
},
["Spore beschwören"] = {
29234,
370364,
},
["Feuerfestverstärkung"] = {
29235,
},
["Skelette beschwören"] = {
29237,
29252,
29261,
29264,
29265,
29270,
},
["Sonnenwendhändler, weiblicher Zwerg"] = {
29241,
},
["Sonnenwendhändler, weiblicher Orc"] = {
29242,
},
["Flammenbewahrer, männlicher Troll"] = {
29243,
},
["Flammenbewahrer, weibliche Tauren"] = {
29244,
},
["Flammenbewahrer, männlicher Zwerg"] = {
29245,
},
["Flammenbewahrer, weiblicher Mensch"] = {
29246,
},
["Sapphiron DND"] = {
29250,
},
["Permanentes Totstellen"] = {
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
["Abklingzeit alle"] = {
29313,
},
["Assistenten beschwören"] = {
29316,
},
["Saphirons Flügelstoß"] = {
29327,
29328,
},
["Saphirons Flügelstoß beschwören"] = {
29329,
},
["Saphirons Flügelstoß freigeben"] = {
29330,
},
["Flügelstoß freigeben"] = {
29336,
},
["Feuerfestfuror"] = {
29338,
29846,
},
["Teilnahmepreis herstellen, Zergling"] = {
29344,
},
["Woge der Seuche Steuerung (Langsam)"] = {
29351,
},
["Saphiron stirbt"] = {
29357,
},
["Heilung erhöhen 134"] = {
29369,
},
["Gruftwachen freigeben"] = {
29379,
},
["Feuerspeien"] = {
29389,
},
["Beschwörung Typ A, regelmäßig (4 Sek.)"] = {
29391,
},
["Beschwörung Typ A, regelmäßig (2 Sek.)"] = {
29392,
},
["Beschwörung Typ B, regelmäßig (25 Sek.)"] = {
29393,
},
["Beschwörung Typ B, regelmäßig (20 Sek.)"] = {
29394,
},
["Beschwörung Typ B, regelmäßig (15 Sek.)"] = {
29398,
},
["Beschwörung Typ C, regelmäßig (40 Sek.)"] = {
29399,
},
["Beschwörung Typ C, regelmäßig (35 Sek.)"] = {
29400,
},
["Beschwörung Typ C, regelmäßig (20 Sek.)"] = {
29401,
},
["Beschwörung Typ A, regelmäßig (1 Sek.)"] = {
29409,
},
["Beschwörung Typ A, regelmäßig (5 Sek.)"] = {
29410,
},
["Beschwörung Typ B, regelmäßig (10 Sek.)"] = {
29411,
},
["Beschwörung Typ C, regelmäßig (15 Sek.)"] = {
29412,
},
["Abklingzeit für Kreaturen (10 Sek.)"] = {
29429,
},
["Abklingzeit für Kreaturen (5 Sek.)"] = {
29430,
},
["Maexxnaspinnling beschwören"] = {
29434,
30076,
},
["Magische Vereinnahmung"] = {
29442,
},
["Stärke der Geißel"] = {
29468,
1220735,
},
["Unverwüstlichkeit der Geißel"] = {
29474,
},
["Standhaftigkeit der Geißel"] = {
29481,
1220754,
},
["Macht der Geißel"] = {
29482,
1220743,
},
["Stachelstrunk"] = {
29498,
},
["Teleportauslöser"] = {
29499,
},
["Beschwörung der Mundtentakel abbrechen"] = {
29500,
},
["Frostpfeil"] = {
407813,
407821,
407822,
},
["Gruftwache beschwören"] = {
29508,
},
["Alle angreifen (nur Beschworene)"] = {
29509,
29510,
},
["Sillithus Flag Click (DND)"] = {
29518,
},
["Silithyst"] = {
29519,
},
["Aggro auf Null"] = {
29526,
},
["Sillithus Flag Capture Test (DND)"] = {
29530,
},
["Sillithus Flag Drop (DND)"] = {
29533,
},
["Spuren von Silithyst"] = {
29534,
1216566,
},
["Bosskampf zurücksetzen 1"] = {
29536,
},
["Verteidigungstaktiken"] = {
29559,
29588,
29589,
},
["Jom Gabbar"] = {
29604,
1213367,
},
["Brennende Kanonenkugel"] = {
29625,
},
["Stachelschuss"] = {
29634,
},
["Flammende Patrone"] = {
29635,
},
["Giftschuss"] = {
29636,
},
["Stich des Bewahrers"] = {
29637,
},
["Test Ribbon Pole Channel"] = {
29705,
29726,
29727,
},
["Sonnenbaumtier beschwören"] = {
29708,
},
["Test Ribbon Pole Channel Trigger"] = {
29710,
},
["Test RPole Periodic"] = {
29715,
},
["Sillithus Flaggeneroberung"] = {
29785,
},
["Fokussierte Wut"] = {
29787,
415745,
},
["wr"] = {
29820,
},
["Self Stun (DND)"] = {
29826,
},
["Eisblitzschutz"] = {
29871,
},
["Unerbittliche Seite angreifen"] = {
29874,
},
["Unerbittliche Seite überprüfen"] = {
29875,
},
["Sillithus Flag, Alliance, and speed limit (DND)"] = {
29894,
},
["Sillithus Flag, Horde, and speed limit (DND)"] = {
29895,
},
["Wächter von Eiskrone"] = {
29897,
29898,
29899,
},
["Alle Fesseln entfernen"] = {
29910,
},
["Wurmziel beschwören"] = {
29937,
},
["Bleed Spice, Missile (DND)"] = {
29945,
},
["Chess Move (DND)"] = {
30012,
},
["Gedankenerschöpfung Passiv"] = {
30025,
},
["Auslöser für Flugroute"] = {
30058,
30059,
},
["Schutz vor Sturmangriff"] = {
30082,
},
["Beschworene bannen"] = {
30097,
30228,
},
["Rasender Sturzflug"] = {
30112,
},
["Woge der Seuche Steuerung (Schnell)"] = {
30114,
},
["Woge der Seuche Effekt 1"] = {
30116,
30117,
30118,
30119,
},
["Kräftiges Heulen"] = {
30121,
},
["Abklingzeit für Kreaturen -2 (10 Sek.)"] = {
30133,
},
["Boss Adds entfernen"] = {
30134,
},
["Erschaffe Wappenrock #1 von Upperdeck"] = {
30139,
},
["Elementarverwüstung"] = {
30160,
30165,
},
["Lila Rakete"] = {
30163,
},
["ToWoW - Sillithus Pvp-Flagge"] = {
30176,
},
["Erschaffe Wappenrock #2 von Upperdeck"] = {
30182,
},
["Erschaffe Wappenrock #3 von Upperdeck"] = {
30185,
},
["Erschaffe Tigerbaby von Upperdeck"] = {
30186,
},
["Erschaffe Hippogryphenjunges von Upperdeck"] = {
30188,
},
["Erschaffe Feuerwerkschmuckstück von Upperdeck"] = {
30189,
},
["Erschaffe Verkleidungsschmuckstück von Upperdeck"] = {
30192,
},
["Erschaffe Schildkrötenreittier von Upperdeck"] = {
30193,
},
["Selbst teleportieren"] = {
30211,
1292621,
},
["Bleed Spice, Create (DND)"] = {
30227,
},
["Woge der Seuche"] = {
30243,
},
["Adlerklaue"] = {
30285,
},
["Geschärfte Sinne"] = {
30894,
},
["Erhöhte Trefferchance mit Zaubern"] = {
30440,
},
["Spiceblutung, überprüfen"] = {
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
["Wurmschwung"] = {
30732,
},
["Gunst des Cenarius"] = {
30754,
},
["aedm"] = {
30758,
},
["Angriffskraft 40 - Ehre"] = {
30770,
},
["Angriffskraft 40 - Schattenkunst"] = {
30771,
},
["Angriffskraft 40 - Bestienjäger"] = {
30772,
},
["Angriffskraft 40 - Licht"] = {
30775,
},
["Entfesselte Wut"] = {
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
["Geistige Schnelligkeit"] = {
30812,
},
["Elementarschilde"] = {
30861,
30862,
30863,
},
["Fokussierte Gedanken"] = {
30864,
30865,
30866,
},
["Segen der Natur"] = {
30867,
30868,
30869,
30870,
30871,
},
["Permanenter Umgebungsschaden 50k"] = {
30879,
},
["Tower Capture Test (DND)"] = {
30882,
},
["Kunstgriff"] = {
30892,
},
["Todbringer"] = {
30902,
},
["Waffenexperte"] = {
30919,
},
["Belohnung für Silithyst"] = {
31247,
},
["Tödliche Schnelligkeit"] = {
31255,
},
["Geistpartikel (rot, groß)"] = {
31309,
},
["Den Spieler Boss beschwören lassen"] = {
31313,
},
["Boss beschwören"] = {
31315,
},
["Stärkungszauber: Boss beschwören"] = {
31316,
},
["Explodierender Kristallstaub"] = {
31362,
},
["Schockwelle des Kristallstaubs"] = {
31363,
},
["Jeden ewig festwurzeln"] = {
31366,
},
["Wurmstoß"] = {
31378,
},
["Ehrenpunkte"] = {
31400,
},
["Ehrenpunkte +25"] = {
31415,
},
["Ehrenpunkte +41"] = {
31416,
},
["Ehrenpunkte +69"] = {
31417,
},
["Ehrenpunkte +114"] = {
31418,
},
["Ehrenpunkte +189"] = {
31419,
},
["Ehrenpunkte +199"] = {
31420,
},
["Mörserziel beschwören"] = {
31557,
},
["Sandwurmmörser auslösen"] = {
31562,
},
["Sandwurmmörser jetzt auslösen"] = {
31563,
},
["Ich kann keine 100 fahren"] = {
31565,
},
["Netherwandeln"] = {
31599,
31605,
},
["Nachtmahr beschwören"] = {
31725,
},
["Heiliges Reittier beschwören"] = {
31726,
},
["Geistpartikel (groß)"] = {
31748,
},
["Sandwurmgrund beschwören"] = {
31768,
},
["Wache Slip'kik"] = {
31770,
},
["Stärkungszauber"] = {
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
["Unerfahrenes Reiten"] = {
33388,
33389,
},
["Geübtes Reiten"] = {
33391,
33392,
},
["Aspekt der Viper"] = {
415718,
},
["Schattengeist"] = {
402843,
},
["Begleiter freigeben"] = {
36562,
},
["Gebet der Besserung"] = {
41637,
402832,
},
["Kürbis"] = {
42596,
},
["Untätig"] = {
43680,
219003,
},
["Inaktiv"] = {
43681,
219004,
},
["Ihr seid ein Zombie!"] = {
43869,
},
["Ihr seid ein...! (Effekte1)"] = {
43945,
},
["Biss!"] = {
43948,
},
["Schnapp!"] = {
43949,
55743,
},
["Würg!"] = {
43950,
48318,
51230,
},
["Ihr seid infiziert!"] = {
43958,
1327082,
},
["Galle!"] = {
43963,
56543,
},
["Infizieren!"] = {
43974,
48953,
},
["Ihr seid ein...! (Effekte2)"] = {
44305,
},
["Zombieexplosion!"] = {
44426,
56528,
},
["Ihr seid erneut infiziert!"] = {
45320,
},
["Ride Vehicle Hardcoded"] = {
46598,
},
["Ihr seid ein...! (NPC)"] = {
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
["Kampfeshitze"] = {
48108,
401724,
},
["Zombie finden"] = {
48199,
},
["Zombiebrut"] = {
50015,
56787,
},
["Rechtschaffene Säuberung"] = {
50146,
},
["Nahe Einheiten heilen"] = {
50817,
},
["ZP – Würg! (Häschenaura)"] = {
51241,
},
["ZP – Würg! (Häschen)"] = {
51242,
},
["Die Kunst des Krieges"] = {
53489,
415706,
426157,
},
["Geheiligter Schild"] = {
415703,
},
["Lichtinfusion"] = {
426065,
426179,
437063,
437877,
},
["Ihr seid ein...! (Effekte4)"] = {
54059,
},
["Ihr seid ein...! (Effekte5)"] = {
54145,
},
["Ihr seid ein...! (Effekte6)"] = {
54147,
},
["Ihr seid ein...! (Effekte7)"] = {
54162,
},
["Rufendes Jammern"] = {
56560,
},
["Herangewunken"] = {
56608,
},
["Galle, infizieren."] = {
56781,
},
["Elender Zombieheiler"] = {
57523,
},
["Schnapp! Immunitätseffekt"] = {
57526,
},
["Zerfleischen!"] = {
57596,
},
["Zombie stirbt"] = {
61454,
},
["ZP - Effekte - Bannungsmechaniken (DND)"] = {
61473,
},
["Zweite Talentspezialisierung erlernen"] = {
63624,
},
["Zweite Talentspezialisierung aktivieren"] = {
63644,
},
["Erste Talentspezialisierung aktivieren"] = {
63645,
},
["Totemischer Zorn"] = {
77746,
77747,
},
["Totem des Elementarwiderstands"] = {
79429,
},
["Horde"] = {
81744,
},
["Allianz"] = {
81748,
1263809,
},
["Reittiergeschwindigkeitsmod: Standardbodenreittier"] = {
86457,
},
["Reittiergeschwindigkeitsmod: Episches Bodenreittier"] = {
86458,
},
["PvP Rules Enabled (HARDCODED)"] = {
134735,
},
["Zufälliges Lieblingsreittier beschwören"] = {
150544,
},
["Hologrammifizieren"] = {
155059,
},
["Erfrischung"] = {
167152,
},
["Schoßtier"] = {
183260,
183261,
},
["General Trigger 4 to Self"] = {
240334,
},
["General Trigger 5 to Self"] = {
240338,
},
["Zufälliges Lieblingshaustier beschwören"] = {
243819,
},
["Untergetaucht"] = {
258096,
},
["General Trigger 6 to Self"] = {
261490,
},
["BlizzConetische Erschöpfung"] = {
285224,
},
["Hordeflagge"] = {
301089,
},
["Allianzflagge"] = {
301091,
},
["Kürzlich fallengelassene Flagge"] = {
301100,
301101,
1255229,
},
["Wind der Weisheit"] = {
335924,
},
["Teleport zur Kapelle des hoffnungsvollen Lichts"] = {
345918,
},
["Niemandsland"] = {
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
["Hilferuf"] = {
348021,
},
["Grobbulus Killed - Cleanup"] = {
348023,
},
["Combat Pulse"] = {
348180,
},
["Pet Teleport Check"] = {
348232,
},
["Razuvious Aggro Understudies"] = {
348234,
},
["Despawn Boss Adds"] = {
348243,
},
["Leash"] = {
348244,
},
["Despawn InCombat Trigger"] = {
348250,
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
["Überladener Chronostärkungsversetzer"] = {
349981,
},
["Sayges Dunkles Horoskop"] = {
353694,
},
["Das Abenteuer erwartet euch"] = {
362859,
},
["Vulkanische Unruhe"] = {
363731,
460060,
},
["Zorn der Brutmutter"] = {
363757,
},
["Eisenseele"] = {
364001,
364265,
364268,
364282,
364487,
364765,
364766,
},
["Erfahrungsschub"] = {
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
["Ohne jede Niederlage"] = {
364090,
},
["Überlebender des Feuerlords"] = {
364095,
},
["Unerbittliche Tote"] = {
364105,
364106,
364107,
364108,
},
["Namen spiegeln"] = {
364204,
1217376,
1217382,
},
["Segen von Theradras"] = {
364207,
364208,
364212,
364214,
364216,
},
["Überschattete Seele"] = {
364226,
364227,
364228,
},
["Überlebender der Schattenflamme"] = {
364339,
},
["Überlebender des alten Gottes"] = {
364340,
},
["Überlebender der Verdammten"] = {
364341,
},
["Brandmal der Schattenflamme"] = {
364455,
},
["Gestorben bei Stufe"] = {
364456,
},
["Teleport to Onyxia's Lair"] = {
364558,
},
["DIEB!"] = {
364658,
},
["Transparent"] = {
364709,
369371,
433805,
},
["Kernhund beschwören"] = {
364727,
461131,
},
["Share Health"] = {
364784,
364785,
364786,
364787,
364792,
},
["Meteor rufen"] = {
1238788,
},
["Onyxias Wärter beschwören"] = {
364849,
},
["Summon Core Hound"] = {
364878,
},
["Teleport Spawn VFX"] = {
364884,
},
["Call Meteor"] = {
365123,
},
["Elektrostatische Entladung"] = {
366643,
},
["[DNT] Tower Capture - Honor Cooldown (24 Hours)"] = {
366403,
},
["Großer Trank des Heilers"] = {
366567,
},
["Inbrunst des Seelenschinders"] = {
366586,
366587,
366588,
366590,
366591,
},
["'Inkubus beschwören' lehren"] = {
366815,
},
["Nicht angezündete Fackel"] = {
367058,
},
["Feuer"] = {
367060,
474570,
},
["Rubinessenz"] = {
367063,
},
["Smaragdessenz"] = {
367064,
},
["Azuressenz"] = {
367065,
},
["Obsidianessenz"] = {
367066,
},
["Bronzene Essenz"] = {
367067,
467005,
},
["Fackelwurf (Landung)"] = {
367068,
1294314,
},
["Artefakt erstellen"] = {
367069,
},
["Chromatikessenz"] = {
367179,
367187,
367955,
},
["Taktischer Ansturm"] = {
367369,
367383,
367418,
},
["Defekte Verkabelung"] = {
368087,
368134,
},
["Hinter Eis verstecken"] = {
367671,
369533,
},
["Frostbombe"] = {
367681,
367700,
438725,
},
["Distanzwaffe kopieren"] = {
367829,
367832,
},
["Verderbter Schuss"] = {
367883,
367889,
368288,
},
["Nahkampfwaffe kopieren"] = {
367921,
367922,
},
["Verderbtes Zerschmettern"] = {
367927,
367928,
368129,
446372,
446373,
446376,
},
["Instabiles chromatisches Ei zerstören"] = {
367968,
},
["Taktischer Schlaghagel"] = {
368007,
},
["Verderbte Spule"] = {
368209,
368215,
},
["Schattenrausch"] = {
368226,
},
["Verderbte Waffe"] = {
368228,
368632,
},
["Obsidianzorn"] = {
368371,
},
["Zum Pechschwingenhort teleportieren."] = {
368418,
368420,
},
["Brandmal des Schattens"] = {
368515,
},
["Brandmal der Flamme"] = {
368521,
},
["Heiliger Blitz"] = {
368623,
368626,
},
["Chromatischer Schild"] = {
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
["Megaunsichtbar"] = {
369378,
370091,
370092,
370093,
371054,
371060,
1248956,
},
["Gunst Nozdormus"] = {
369481,
369484,
},
["[DNT] Adventure Awaits"] = {
369525,
},
["Frost Tomb"] = {
369530,
369531,
},
["Hiding Behind Ice"] = {
369532,
},
["Berührung des Wahnsinns"] = {
369982,
},
["Visionen des Wahnsinns"] = {
370101,
},
["Echter Klon"] = {
370146,
},
["Auge von C'Thun beschwören"] = {
370171,
370172,
370175,
},
["Klauententakel beschwören"] = {
370180,
370181,
370182,
371046,
},
["Riesige Klauententakel beschwören"] = {
370190,
370191,
370192,
371048,
},
["Geringer Todesstein"] = {
370273,
},
["Unsterblicher Bezwinger"] = {
370287,
},
["Großer Todesstein"] = {
370309,
},
["Bonusschwierigkeit - Freundlich (Grün)"] = {
370290,
},
["Bonusschwierigkeit - Wohlwollend (Blau)"] = {
370293,
},
["Bonusschwierigkeit - Respektvoll (Violett)"] = {
370294,
},
["Bonusschwierigkeit - Ehrfürchtig (Rot)"] = {
370295,
},
["Todessteinkräfte"] = {
370296,
},
["Pilzsporenansammlung"] = {
370406,
},
["Maske des Todes"] = {
370427,
370431,
370434,
370435,
370863,
370864,
},
["Eingeschleimt"] = {
370439,
},
["Naxxramas"] = {
370444,
},
["Skelettartefakt"] = {
370490,
370544,
370548,
370550,
370552,
},
["Glyphe des Wahnsinns"] = {
370496,
},
["Glyphe der Dunkelheit"] = {
370497,
},
["Glyphe des Chaos"] = {
370498,
},
["Glyphe der Leere"] = {
370507,
},
["Streicheln"] = {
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
["Verderbter Wetzstein"] = {
370578,
370579,
},
["Skelettross beschwören"] = {
370637,
381598,
},
["Skelettanbindepfosten"] = {
370654,
},
["Bezwinger"] = {
370759,
370785,
},
["Thaddius' Blitzbolzen"] = {
370834,
},
["Spinne beschwören"] = {
370903,
},
["Schreckenspirscher"] = {
370905,
},
["Essenz von C'Thun beschwören"] = {
370909,
1239038,
1239077,
1239090,
},
["Illusionäre Klauententakel beschwören"] = {
371075,
371076,
371077,
371078,
},
["Illusionäre Augententakel beschwören"] = {
371081,
371082,
371084,
371100,
},
["Illusionäre riesige Klauententakel beschwören"] = {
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
["Treibsand"] = {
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
["Talente ändern"] = {
384255,
},
["Armschienen der Umleitung"] = {
398061,
},
["Pistolenheld"] = {
398196,
},
["Sturm der Schwerter"] = {
398198,
},
["Hochmuttunika"] = {
398199,
},
["Armschiene mit Rune prägen - Schwache Abwehr"] = {
398538,
},
["Runenschnitzen"] = {
398603,
},
[" Runenschnitzen"] = {
398604,
},
["Runecarving Test - Crippling Poison"] = {
398609,
},
["S03 - Runecarving Test - Sharpen Helm - Critical"] = {
399699,
},
["Brustrunenfähigkeit"] = {
399954,
},
["Tödliche Mischung"] = {
399965,
399969,
433521,
},
["Beinrunenfähigkeit"] = {
399966,
},
["Handrunenfähigkeit"] = {
399967,
},
["Vergiften"] = {
399968,
},
["Schattenschlag"] = {
399985,
400031,
},
["Shurikenwurf"] = {
399986,
400032,
},
["Zwischen die Augen"] = {
400009,
400033,
},
["Klingentanz"] = {
400012,
400038,
457351,
1228331,
1228369,
1228370,
1228371,
},
["Nur eine Fleischwunde"] = {
400014,
400039,
1217711,
},
["Schläge abschwächen"] = {
400015,
400016,
400040,
},
["Schattenschritt"] = {
400029,
1271753,
400037,
406722,
406754,
1231386,
},
["Hosen prägen - Schattenschritt"] = {
400104,
},
["Geschosssalve"] = {
400588,
401736,
},
["Arkanbeschuss"] = {
401719,
},
["Überhitzen"] = {
400615,
401737,
436695,
436741,
},
["Eislanze"] = {
401732,
},
["Eisige Finger"] = {
401741,
},
["Rasche Regeneration"] = {
1260270,
},
["Zeit zurückdrehen"] = {
401734,
},
["Hosen prägen - Schnittis Rune"] = {
401488,
},
["Schnitti - Brief gegen Rune eintauschen"] = {
401495,
},
["Frostfeuerblitz"] = {
401735,
},
["Lebende Flamme"] = {
401559,
401744,
},
["Zaubernotizen übersetzen"] = {
401683,
401684,
401699,
433780,
438938,
},
["Fortgeschrittener Schutzzauber"] = {
401726,
},
["Nähe zum vergrabenen Schatz"] = {
401798,
416297,
417410,
418598,
421423,
},
["Verbindende Heilung"] = {
402837,
},
["Schattenwort: Tod"] = {
402833,
},
["Geteilter Schmerz"] = {
401969,
402838,
},
["Seelenwehr"] = {
402000,
402834,
},
["Schmerzunterdrückung"] = {
402839,
},
["Halsabschneiderhinterhalt"] = {
402069,
},
["Sühne"] = {
402844,
},
["Teleportieren"] = {
402392,
418408,
436680,
436750,
436751,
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
["Vampirberührung"] = {
402841,
},
["Auge der Leere"] = {
402846,
},
["Homunculi"] = {
402836,
},
["Hosen prägen - Schattengeist"] = {
402861,
},
["Geißelung"] = {
402877,
403344,
},
["Wütender Schlag"] = {
402911,
425429,
},
["Wütende Regeneration"] = {
402913,
403359,
},
["Präzises Timing"] = {
402922,
415744,
},
["Siegesrausch"] = {
402927,
403434,
},
["Victorious State (DND)"] = {
402974,
},
["Siegreich"] = {
402975,
},
["Endlose Wut"] = {
403218,
403349,
},
["Wütender Donner"] = {
403219,
403356,
},
["Fleischhaken"] = {
403231,
403233,
403436,
445558,
466841,
1325975,
},
["Heldenhafter Schuss"] = {
403332,
},
["Einschreiten"] = {
403437,
},
["Hosen prägen - Befehlsruf"] = {
403446,
},
["Heimsuchung"] = {
403858,
},
["Verbessertes Entziehen"] = {
403511,
},
["Chaosblitz"] = {
403630,
403860,
},
["See des Feuers"] = {
403666,
403872,
},
["Meisterkanalisierer"] = {
403668,
403868,
},
["Metamorphose"] = {
403789,
403816,
403873,
},
["Plagegeist"] = {
403828,
442226,
442233,
1219475,
},
["Wasserbombardement"] = {
404000,
},
["Unterwasserdruck"] = {
405092,
},
["Mit Schwertkämpfer duellieren"] = {
405303,
436620,
},
["Elwynn - Wandernden Schwertkämpfer besiegt"] = {
405322,
},
["Elwynn - Belohnung des wandernden Schwertkämpfers"] = {
405325,
},
["Große Eisbarriere"] = {
405663,
},
["Springflutblasen"] = {
405695,
405717,
},
["Strudel"] = {
405951,
},
["Viktoria Woods - Koboldkopf gegen Runenfragment eintauschen"] = {
406112,
},
["Viktoria Woods - Murlockopf gegen Runenfragment eintauschen"] = {
406113,
},
["Viktoria Woods - Gnollkopf gegen Runenfragment eintauschen"] = {
406116,
},
["Belebter Hummerpanzer"] = {
406634,
},
["Stuart bekämpfen"] = {
406662,
},
["Li Bradford - Kriegerrune geben"] = {
406731,
},
["Wasserpanzer"] = {
406970,
406973,
414370,
},
["Instabile Blase"] = {
406992,
},
["Ungeschützt"] = {
407025,
},
["Dreifachbiss"] = {
407077,
407085,
448575,
448576,
},
["Rüstung zermalmen"] = {
407095,
},
["Runen erlernen"] = {
407102,
},
["Verwandelter Lehrling - Notizen geben"] = {
407264,
},
["Unbeweglichkeit"] = {
407501,
},
["[DNT] Player is in Soboz Trigger"] = {
407610,
},
["Hammer der Rechtschaffenen"] = {
409922,
},
["Hand der Abrechnung"] = {
409911,
},
["Göttlicher Sturm"] = {
407778,
409924,
},
["Zornige Vergeltung"] = {
409934,
436430,
},
["Aku'mais Wut"] = {
407791,
},
["Dreifachstich"] = {
407794,
430723,
},
["Inspirationsvorbild"] = {
409936,
},
["Wilde Stöße"] = {
407975,
407977,
409805,
433107,
},
["Wildes Brüllen"] = {
407988,
407989,
409819,
},
["Urtümlicher Biss"] = {
407995,
1238069,
1238070,
1238073,
},
["Blackfathom-Elitenspawner"] = {
408013,
},
["Blackfathom-Elite erschaffen"] = {
408014,
},
["Überlebensinstinkte"] = {
408024,
408025,
409809,
},
["Damien Kane - Seelen gegen Rune eintauschen"] = {
408035,
},
["Wildwuchs"] = {
409810,
},
["Blühendes Leben"] = {
409824,
},
["Pflege"] = {
409830,
},
["Finsternis"] = {
409813,
1286115,
},
["Traumzustand"] = {
408261,
409831,
437132,
},
["Zorn der Natur"] = {
408307,
409826,
466435,
},
["Anmut der Elune"] = {
408309,
},
["Waffe des Mahlstroms"] = {
408505,
409946,
},
["Mahlstrom bereit!"] = {
408501,
},
["Lavapeitsche"] = {
409953,
},
["Wasserschild"] = {
409941,
},
["Schildmeisterschaft"] = {
408524,
408525,
409943,
415596,
426980,
426981,
427069,
1227155,
},
["Weg der Erde"] = {
409955,
},
["Geist des Alphas"] = {
409951,
},
["Auflauern"] = {
408699,
408700,
415725,
},
["Hexenmeisterlehrer - Akolythenartefakt identifizieren"] = {
408752,
},
["Blutopfer"] = {
433879,
},
["Elwynn - Toter Akolyth - Hinweise geben"] = {
408793,
},
["Gakin - Runenbelohnung"] = {
408802,
},
["Inspiriert"] = {
408828,
},
["In der Nähe eines Ritualsteins"] = {
408889,
},
["Inspiration aufbauen"] = {
408953,
},
["Vernichtung"] = {
409073,
409075,
},
["Schmerz und Leid"] = {
413251,
415481,
},
["Verteidigerelite"] = {
409214,
409215,
},
["Dolchfächer"] = {
409239,
409240,
415457,
426570,
436608,
1231094,
},
["Kraftvolle Seele"] = {
409317,
415739,
415740,
},
["Führung der Ahnen"] = {
409944,
},
["Tierherrschaft"] = {
409368,
409962,
},
["Tötungsbefehl"] = {
409379,
409396,
409418,
},
["Meister der Treffsicherheit"] = {
409428,
409958,
},
["Schimärenschuss"] = {
409976,
},
["Tödlicher Schuss"] = {
409593,
409974,
415720,
1218178,
1218240,
},
["Furor von Sturmgrimm"] = {
409832,
414799,
461254,
},
["Flamme des Glaubens"] = {
409906,
},
["Inspiration (Richturteil)"] = {
409918,
},
["Göttliches Licht"] = {
409925,
458860,
},
["Aurenmeisterschaft"] = {
409932,
415756,
},
["Schild des Rächers"] = {
409933,
},
["Hand der Aufopferung"] = {
409935,
},
["Überladung"] = {
409945,
},
["Zuverlässiger Schuss"] = {
409957,
437123,
},
["Kobraschlächter"] = {
409960,
458393,
},
["Geist beschwören"] = {
409963,
1289213,
1289276,
1289302,
},
["Fallenschleuder"] = {
409968,
},
["Einsamer Wolf"] = {
409979,
415370,
415372,
1310684,
},
["Spielercharakter zum Wirken von 'Verzögerte Verbannung' zwingen"] = {
409988,
},
["Hosen prägen - Aurenmeisterschaft"] = {
410005,
},
["Handschuhe prägen - Lavapeitsche"] = {
410104,
},
["Schädelstoß"] = {
410176,
414621,
415759,
},
["Li Bradford - Paladinrune geben"] = {
410262,
},
["Geläuterter verwundeter Abenteurer"] = {
410272,
},
["Verwundeter Abenteurer - Paladinrune geben"] = {
410275,
},
["Reizen"] = {
410412,
1219355,
},
["Duell auf Leben und Tod"] = {
410657,
},
["Geist verbannen"] = {
410659,
},
["Verzögerte Verbannung"] = {
410662,
},
["Ada Gelhardt - Notiz geben"] = {
410718,
},
["Ada Gelhardt bekämpfen"] = {
410738,
},
["Ada Gelhardt - Belohnungen geben"] = {
410829,
},
["Geweihtes Gebiet"] = {
410881,
},
["Meditation über das Licht"] = {
410935,
417858,
},
["Meditation über die Leere"] = {
410970,
},
["Überleben des Stärkeren"] = {
411115,
411124,
415709,
},
["[DNT] Player is in Mokwa Trigger"] = {
411173,
},
["Mokwa verfolgen (1.)"] = {
411249,
},
["Mokwa verfolgen (2.)"] = {
411263,
},
["Mokwa verfolgen (3.)"] = {
411272,
},
["Stehen gegen Schwimmen tauschen"] = {
411583,
},
["Präriehund zähmen"] = {
411608,
},
["Rune des Zerlegens - Rune geben"] = {
411777,
},
["Wilderer enttarnen"] = {
411961,
416825,
418767,
421058,
},
["Schattengeschoss"] = {
412040,
426200,
426415,
426501,
},
["Blutroter Sturm"] = {
412096,
436611,
},
["Hass auf null"] = {
412107,
446357,
},
["Sprengvorräte sammeln"] = {
412278,
},
["Feuerfontäne"] = {
415460,
},
["Zaubermacht"] = {
415459,
},
["Kiefernzapfen sammeln"] = {
412365,
},
["Massenregeneration"] = {
415467,
},
["Gladiatorhaltung"] = {
412513,
415598,
},
["Zauberfrostblitz"] = {
415734,
},
["Anti-Angst-Klemmwurzel"] = {
412570,
},
["Tiefe Wunde"] = {
412609,
412613,
},
["Immerwährende Gebrechen"] = {
412689,
415604,
},
["Dämonische Taktiken"] = {
412727,
415605,
1243030,
},
["Dämonisches Wissen"] = {
412732,
412735,
415749,
1243120,
},
["Feuer und Schwefel"] = {
412751,
},
["Metamorphose: Dämonischer Ansturm"] = {
412783,
},
["Metamorphose: Dämonisches Heulen"] = {
412784,
},
["Unterbrechen"] = {
458965,
459005,
459163,
461080,
},
["Dämonischer Ansturm"] = {
412788,
},
["Dämonisches Heulen"] = {
412789,
},
["Infernalischer Schlag"] = {
412790,
},
["Tanz des Tückischen"] = {
412800,
415751,
},
["Glücksfall"] = {
413248,
415737,
},
["Gedankenbrand"] = {
415738,
},
["Kriegsmaschine"] = {
413301,
},
["Blutwoge"] = {
413380,
413399,
415743,
},
["Zielstrebiger Furor"] = {
413404,
415599,
430472,
},
["Gladiatorhaltung - Passiv"] = {
413476,
},
["Gladiatorhaltung - Schild, passiv"] = {
413479,
},
["Unterschiedlosigkeitsmodus"] = {
413548,
},
["Pfad von Arthas"] = {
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
["Gabe der Erdmutter"] = {
414673,
},
["Samenkorn des Lebens"] = {
414677,
415761,
},
["Sonnenfeuer"] = {
414692,
414696,
414700,
},
["Feuer Elunes"] = {
414719,
415762,
},
["Naturgeist beschwören"] = {
414723,
},
["Verderbtes Blitzschlagschildtotem"] = {
414782,
},
["Verderbtes Schmelzfurortotem"] = {
414786,
},
["Eingestimmt"] = {
414824,
1285995,
1285996,
1285997,
},
["Bärenwut"] = {
414827,
},
["Lightning Strike From Sky VFX"] = {
414887,
},
["Wilde Attacke (Katze)"] = {
414924,
},
["Erblühendes Satyrkraut beschwören"] = {
414952,
},
["[DNT] Lunar Stone Stalker Aura"] = {
415013,
},
["[DNT] Lunar Stone Stalker Remove Aura"] = {
415018,
},
["Galvanisches Symbol nehmen"] = {
415019,
},
["Mondsteintruhe beschwören"] = {
415028,
},
["Vom Licht behütet"] = {
415059,
415755,
},
["Kohärenz"] = {
416081,
},
["Vateya Waldhuf - Stacheleberkopf gegen Runenfragment eintauschen"] = {
415112,
},
["Vateya Waldhuf - Harpyienkopf gegen Runenfragment eintauschen"] = {
415113,
},
["Geistige Gewandtheit"] = {
415713,
},
["Brennen"] = {
415231,
415768,
1227177,
},
["Heilender Regen"] = {
415714,
},
["Flankenangriff"] = {
415320,
415326,
415327,
425757,
},
["Nahkampfspezialist"] = {
415352,
415723,
},
["Raptorenfuror"] = {
415358,
415362,
415822,
},
["Scharfschützentraining"] = {
415399,
415818,
453165,
},
["Treffsicherheit des Scharfschützen"] = {
415401,
},
["Schneller Tod"] = {
415405,
415407,
415817,
},
["Sichern und Laden"] = {
415413,
415414,
415719,
468689,
},
["Katzenhafte Reflexe"] = {
415428,
415717,
},
["Tierskalierung"] = {
415429,
},
["Taillenrunenfähigkeit"] = {
415449,
},
["Fußrunenfähigkeit"] = {
415450,
},
["Verbesserter Prankenhieb"] = {
415452,
439510,
},
["Großer Geisterwolf"] = {
415813,
425341,
},
["Flügeldrachenstoß"] = {
415816,
458436,
458479,
458481,
458482,
},
["Vahi Knochenspalter - Zentaurenkopf gegen Runenfragment eintauschen"] = {
415988,
},
["Gürtel prägen - Aspekt der Viper"] = {
416084,
},
["Gürtel prägen - Tödlicher Schuss"] = {
416087,
},
["Wasserelementarskalierung"] = {
416116,
},
["Schattengeistskalierung"] = {
416153,
},
["Ba'so - Brief gegen Rune eintauschen"] = {
416186,
},
["Dienerskalierung"] = {
416189,
},
["Tim's Test Flight Aura 2"] = {
416221,
},
["Tim's Test Flight Aura 1"] = {
416262,
},
["Hinterhalt mit Truhe aus Orgrimmar"] = {
416278,
},
["[DNT] Player is in Raluk Trigger"] = {
416441,
},
["Raluk verfolgen (3.)"] = {
416505,
},
["Raluk verfolgen (2.)"] = {
416553,
},
["Raluk verfolgen (1.)"] = {
416768,
},
["Otter zähmen"] = {
416837,
},
["König des Dschungels"] = {
417046,
424762,
},
["Natürliche Reaktion"] = {
417051,
417053,
},
["Orkanwinde"] = {
417135,
431450,
},
["Erblühen"] = {
417149,
431466,
},
["Sternensog"] = {
424715,
},
["Schlangenloa beschwören"] = {
417202,
},
["Wandgemälde von Ta'zo aufspüren"] = {
417293,
},
["Meditation über die Loa"] = {
417316,
},
["Helmrunenfähigkeit"] = {
417345,
},
["Armschienenrunenfähigkeit"] = {
417346,
},
["Umhangrunenfähigkeit"] = {
417347,
},
["Schulterrunenfähigkeit"] = {
417348,
},
["Hauen (Katze)"] = {
417437,
417448,
417450,
417453,
},
["Hauen (Bär)"] = {
417440,
417441,
},
["Nahtoderfahrung"] = {
417463,
},
["Jamie - Brief gegen Rune eintauschen"] = {
417750,
},
["Leuchtglutsicht"] = {
417803,
},
["Dorac Graves - Gnollkopf gegen Runenfragment eintauschen"] = {
418017,
},
["Dorac Graves - Murlockopf gegen Runenfragment eintauschen"] = {
418018,
},
["Dorac Graves - Fledermauskopf gegen Runenfragment eintauschen"] = {
418019,
},
["Junni Stahlpass - Herz gegen Runenfragment eintauschen"] = {
418138,
},
["Junni Stahlpass - Kopf gegen Runenfragment eintauschen"] = {
418139,
},
["Junni Stahlpass - Pfote gegen Runenfragment eintauschen"] = {
418140,
},
["Hasen zähmen"] = {
418232,
},
["Verwandelter Alchemist - Notizen geben"] = {
418358,
},
["Meditation über den Untod"] = {
418459,
},
["Grabeskühle"] = {
418460,
418548,
},
["[DNT] Player is in Jorul Trigger"] = {
418481,
},
["Jorul verfolgen (1.)"] = {
418483,
},
["Jorul verfolgen (2.)"] = {
418486,
},
["Jorul verfolgen (3.)"] = {
418487,
},
["Tiefes Verwunden"] = {
418506,
425894,
},
["Urzeitlicher Blutdurst"] = {
418508,
437716,
},
["Moa'kin-Band"] = {
418510,
},
["Schwarzratte - Brief gegen Rune eintauschen"] = {
418545,
},
["Tirisfal - Toter Akolyth - Hinweise geben"] = {
418641,
},
["Ohrenkette"] = {
419126,
437799,
},
["Meditation über Elune"] = {
419307,
},
["Segen des Mondbrunnens"] = {
419308,
},
["Siegabfrage nach Duellen auf Leben und Tod"] = {
419427,
},
["Murloc erschaffen"] = {
419649,
},
["Spielercharaktere teleportieren"] = {
419652,
452185,
},
["Verdorbenes Totem"] = {
420355,
},
["Leeres Schnappkiefernest - Rune geben"] = {
420484,
},
["Abenteuerzulassung"] = {
420576,
},
["Kriegsbanner der Horde geben"] = {
420657,
},
["Kriegsbanner der Allianz vernichten"] = {
420673,
},
["Kriegsbannerfalle von Northwatch"] = {
420687,
},
["Hungrige Gargoylestatue - Rune geben"] = {
420711,
},
["Delwynna - Eulenkopf gegen Runenfragment eintauschen"] = {
420725,
},
["Delwynna - Tigerkopf gegen Runenfragment eintauschen"] = {
420728,
},
["Delwynna - Spinnenkopf gegen Runenfragment eintauschen"] = {
420729,
},
["Altar der Dornen"] = {
420744,
},
["Altar der Dornen - Rune geben"] = {
420749,
},
["Traumgestalt"] = {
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
["Trugbild"] = {
1305356,
},
["Epische Anti-Cheat-Teleportieranvisierung für Jäger/Priester"] = {
420855,
},
["Epischer Anti-Cheat-Teleportiereffekt für Jäger/Priester"] = {
420862,
},
["Traumkopie"] = {
420868,
420872,
420873,
420990,
420993,
},
["Pulverfässchenexplosion"] = {
420901,
},
["In Nachtmahr verwandeln"] = {
421023,
},
["Puzzleaura des von 'Pfad ohne Schritte'"] = {
421041,
},
["Pfad ohne Schritte - Rune geben"] = {
421096,
},
["[DNT] Player is in Wishing Well Trigger"] = {
421188,
},
["Häretikeraltar - Rune geben"] = {
421242,
},
["Schattenwache"] = {
459709,
466269,
},
["[DNT] Player is in Mowgh Trigger"] = {
421289,
},
["Mowgh verfolgen (3.)"] = {
421299,
},
["Mowgh verfolgen (2.)"] = {
421303,
},
["Mowgh verfolgen (1.)"] = {
421304,
},
["Reh zähmen"] = {
421312,
},
["Dämon wiederbeleben"] = {
421338,
},
["Fluchtseil"] = {
421352,
449012,
449013,
463010,
463011,
463012,
463013,
1221793,
},
["Schädelklopfer"] = {
421476,
},
["Libram of Blessings Spam Prevention Dummy"] = {
421513,
},
["Libram of Justice Stun Dummy"] = {
421545,
},
["Junger Dreschadon - Rune geben"] = {
421600,
},
["Young Threshadon - Give Rune Visual"] = {
421609,
},
["Junger Riffkriecher - Rune geben"] = {
422268,
422269,
},
["Westfallackerland"] = {
422350,
},
["Götze der Tiefe - Schrecken beschwören"] = {
422390,
},
["Kojotenbau - Kojoten beschwören"] = {
422487,
},
["Segen der Sonne"] = {
422498,
},
["Zurück an die Arbeit!"] = {
422549,
},
["Auszeit für 'Zurück an die Arbeit'"] = {
422563,
},
["Fluchtplan"] = {
422598,
},
["Fluchtplan - Nahkampfeffekt"] = {
422600,
},
["Fluchtversuch"] = {
422609,
},
["Späher der Defias - Fliehen - Markiert"] = {
422612,
},
["Späher der Defias - Fliehen"] = {
422613,
},
["Feigling!"] = {
422978,
},
["Abgesandten erschaffen"] = {
423144,
},
["[DNT] Teleport to Lorgus Jett in Blackfathom Deeps"] = {
423168,
},
["Macht des Mondes"] = {
423191,
},
["Macht des Smaragdgrünen Traums"] = {
423192,
},
["Kraft der Wildnis"] = {
423194,
},
["Tim's Test Invis"] = {
423434,
},
["Tim's Test Invis Detection"] = {
423435,
},
["Kugel zerschmettern"] = {
423561,
},
["Sleep - Dream Phase"] = {
423592,
},
["Flügeldrachen zähmen"] = {
423646,
},
["Zusätzlichen Flügeldrachenzauberstab geben"] = {
423785,
},
["Zusätzliche Rune geben"] = {
423786,
424137,
424631,
},
["Rüstung des Drachentöters anlegen"] = {
423907,
},
["Ungeduldig"] = {
423953,
},
["Stapelbar"] = {
423954,
},
["Green Whelp Dummy Effect"] = {
424015,
},
["Alonsos Niederschlagen"] = {
424016,
},
["Geheimnisse des Lichts"] = {
424035,
},
["Geheimnisse von Elune"] = {
424036,
},
["Geheimnisse der Loa"] = {
424037,
},
["Geheimnisse des Untodes"] = {
424041,
},
["Kriegerrune"] = {
424160,
},
["Zwillingseulenaura"] = {
424181,
424182,
},
["Unausgewuchteter Götze"] = {
424190,
},
["Zwillingseulenbelohnung"] = {
424191,
},
[" Geheimnisse des Lichts"] = {
424250,
},
[" Geheimnisse von Elune"] = {
424251,
},
[" Geheimnisse der Loa"] = {
424252,
},
[" Geheimnisse des Untodes"] = {
424253,
},
["Verborgener Geist"] = {
424308,
},
["Augen der Eule"] = {
424310,
},
["Verderbte Geisterbestien beschwören"] = {
424397,
},
["Jäger der Finsterflossen rufen"] = {
424563,
},
["Gabe des Irrwischs"] = {
424570,
462344,
},
["Verwundet"] = {
424573,
1275511,
1277257,
},
["Außer Atem!"] = {
424574,
462238,
},
["S03 - Schurke 25 - Questbeginn"] = {
424684,
},
["Portal erschaffen"] = {
424732,
},
["Traum verlassen"] = {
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
["Säbelschlitzer"] = {
424785,
424979,
},
["Parierdolch"] = {
424919,
424982,
1289695,
1289849,
},
["Hinterhältiger Mord"] = {
424925,
424983,
},
[" 'Lebende Bombe' lehren"] = {
424941,
},
["Quest Ratschet-Waffenhändler beginnen"] = {
424976,
},
["Halsabschneider"] = {
424980,
462707,
462708,
1241810,
},
["Vergiftetes Messer"] = {
425012,
425013,
425100,
},
["Grauhaarbeschützer beschwören"] = {
425016,
},
["[DNT] Shadowfang Solo Rogue Aura"] = {
425078,
},
["Meister des hinterhältigen Angriffs"] = {
425096,
425098,
425101,
},
["Eisige Adern"] = {
425169,
},
["Arkane Woge"] = {
425168,
},
["S03 - Schurke 25 Questbelohnung"] = {
425151,
},
["Chronostatische Bewahrung"] = {
425187,
},
["Okkultismus"] = {
425198,
425210,
},
["Pest der Leere"] = {
425211,
},
["Machtwort: Barriere"] = {
425212,
},
["Machterfüllte Erneuerung"] = {
425266,
425302,
},
["Erneuerte Hoffnung"] = {
425280,
425303,
},
["Geist des Erlösers"] = {
425304,
},
["Dispersion"] = {
425294,
425307,
},
["[DNT] Player is in Statue Trigger"] = {
425301,
},
["Dämmerwaldringe - Rune geben"] = {
425321,
},
["Rasender Angriff"] = {
425412,
425442,
431046,
},
["Von Wut zerfressen"] = {
425418,
425440,
},
["Kriegstreiber"] = {
425421,
425430,
},
["Rasanter Schlag"] = {
425428,
429748,
429765,
},
["[DNT] Player is in Fishing Boat Trigger"] = {
425431,
},
["Traumfresser"] = {
425460,
451438,
452745,
},
["Dämonische Anmut"] = {
425474,
},
["Dämonischer Pakt"] = {
425464,
425466,
425467,
425473,
},
["Aegis"] = {
425589,
425615,
},
["Zurechtweisung"] = {
425609,
425616,
},
["Geheiligter Boden"] = {
425614,
458287,
},
["Zerlegen"] = {
425711,
425754,
433100,
},
["Kobrastöße"] = {
425713,
425714,
425718,
425755,
},
["Schlangenspur"] = {
425738,
425756,
},
["Erwachen der Ahnen"] = {
425879,
},
["Täuschtotem"] = {
425881,
},
["Toter Serrakis"] = {
425886,
},
["Abenteurerherausforderung"] = {
425892,
},
["Moorcheln geben"] = {
426053,
},
["Rune der Sterne geben"] = {
426068,
},
["Omnidiffusionsrüstung"] = {
426080,
459161,
459162,
},
["Massiges schützendes Eisengewebe"] = {
426084,
458902,
},
["Elektrostatischer Entladungsschild"] = {
426086,
},
["Idol of the Wild Spam Prevention Dummy"] = {
426090,
},
["Verfälschungsgeschützter Hilfsmechanismus"] = {
426097,
},
["Zentrale Erntefunktion 9000"] = {
426101,
459166,
},
["Meditation teilen"] = {
426117,
},
["Fanatismus"] = {
429250,
},
["Erleuchtete Richturteile"] = {
426173,
},
["Formbarer Schutz"] = {
426174,
458318,
},
["Phylakterium benutzen"] = {
426182,
},
["Lich beschwören"] = {
426190,
},
["Tauchhelmtest"] = {
426192,
},
["Anrufung"] = {
426243,
426442,
},
["Grimoire der Synergie"] = {
426301,
426444,
1226981,
},
["Flamme"] = {
1306579,
},
["Schatten und Flamme"] = {
426316,
426449,
},
[" Eisige Adern"] = {
426366,
},
["Anspornender Schrei"] = {
426490,
426492,
},
["Leiche durchsuchen"] = {
426571,
435083,
},
["Zerstören"] = {
1283523,
1283583,
1283593,
1283601,
1304277,
},
["Omnidiffusionsrüstung erschaffen"] = {
426598,
},
["Massiges schützendes Eisengewebe erschaffen"] = {
426599,
},
["Elektrostatischen Entladungsschild erschaffen"] = {
426600,
},
["Verfälschungsgeschützten Hilfsmechanismus beschwören"] = {
426601,
},
["Neustart"] = {
426604,
},
["[DNT] Near Bonfire"] = {
426611,
},
["Opfergabe des Blutes"] = {
426640,
},
["Gebundenen Elementar beschwören"] = {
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
["Heimsuchung des jammernden Geistes"] = {
426842,
},
["Naturgestalt"] = {
426917,
},
["Feuergestalt"] = {
426923,
},
["Verlangen nach Blut"] = {
426953,
427067,
},
["Schwert und Schild"] = {
426978,
426979,
427073,
},
["Vorräte ersetzen"] = {
430377,
435921,
435932,
435933,
435937,
435939,
},
["Abrisskommando"] = {
427065,
427074,
},
["Korrosion"] = {
427753,
},
["[DNT] Graveyard Bench Trigger A"] = {
427711,
},
["Pandemie"] = {
429283,
},
["Pyrolyse"] = {
427714,
431742,
},
["[DNT] Graveyard Bench Trigger B"] = {
427715,
},
["Instabiles Gebrechen"] = {
431748,
},
["Feuerbrandaura"] = {
431757,
},
["Teufelswache beschwören"] = {
431754,
},
["Läuterungspfütze"] = {
427752,
},
["Korrosionselementar spiegeln"] = {
427754,
427755,
},
["S03 - Schurke 35 - Questbeginn"] = {
427780,
},
["S03 - Schurke 35 - Questbelohnung"] = {
427781,
},
["Geheimnisvoller Reisender"] = {
427859,
},
["Raszel Ander"] = {
427860,
},
["Dunkles Ritualportal"] = {
428113,
},
["Dunkler Ritualpirscher"] = {
428172,
},
["Dunkles Ritual fehlgeschlagen"] = {
428279,
},
["Sickernde Schatten"] = {
428483,
},
["Leerenelementar spiegeln"] = {
428484,
428485,
},
["Ätzende Tropfen beschwören"] = {
428665,
},
["Elementare Instabilität"] = {
429547,
},
["T.N.T."] = {
428717,
431610,
},
["Hasserfüllter Biss"] = {
428723,
428724,
},
["Fokussiertes Feuer"] = {
428726,
431600,
},
["Ätzbecken"] = {
428740,
},
["Tieffrieren"] = {
429303,
},
["Glühende Rüstung"] = {
429307,
456403,
},
["Unvollständige Vorräte aufzehren"] = {
428796,
430407,
},
["Läuterungselementar beschwören"] = {
428828,
},
["Verzerrung"] = {
428861,
428863,
},
["Qualfeuerblitz"] = {
428872,
429310,
},
["Zeitanomalie"] = {
429305,
},
["Anmut des Lichts"] = {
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
["Verbessertes Refugium"] = {
429133,
429245,
},
["Reinigende Macht"] = {
429144,
429254,
},
["Verbesserter Hammer des Zorns"] = {
429259,
},
["Ätzender Schlag"] = {
429154,
429165,
429167,
429168,
},
["Ätzender Biss"] = {
429207,
},
["Verderbnis entziehen"] = {
429237,
433006,
433008,
},
["Aku'mais Phasenübergang"] = {
429314,
429315,
429327,
429328,
},
["S03 - Flag Tracking Quest - Twilight Artisan 01"] = {
429336,
},
["S03 - Gegenstand geben - Twilight-Hammer-Handwerker 02 - Schattenschuppen"] = {
429337,
},
["S03 - Flag Tracking Quest - Twilight Artisan 02"] = {
429338,
},
["Veränderliche silberne Brustplatte"] = {
429348,
},
["Leerenwaffen lehren"] = {
429349,
},
["Destroy The Box - After Phase"] = {
429350,
},
["Extraplanare Spinnenseidenstiefel"] = {
429351,
},
["Schatten entziehen"] = {
429352,
433009,
433010,
},
["Leerenberührte Lederhandschuhe"] = {
429354,
},
["S03 - Flag Tracking Quest - Twilight Artisan 03"] = {
429355,
},
["Explosion der Leere"] = {
429356,
429357,
429358,
429359,
},
["Schattenpfütze"] = {
429387,
},
["Dunkler Schutz"] = {
429541,
},
["Libram of Banishment Turn Undead  Dummy"] = {
429593,
},
["Sprengladungen"] = {
429660,
429743,
},
["Segen der Shatterspear"] = {
429671,
},
["Segensmeditation der Shatterspear"] = {
429701,
},
["Lunar Idol Moonfire Dummy"] = {
429723,
},
["Leerenberührte Lederstulpen"] = {
429869,
},
["Schrein salben"] = {
429898,
},
["Teleporter nach Blackfathom - Aktivierungsanimation"] = {
429958,
},
["Gut erholt"] = {
429959,
},
["Verfolgungsaura für 'Gut erholt'"] = {
429960,
},
["[DNT] Arcane Shard Trigger A"] = {
430134,
},
["Arkane Aufladung"] = {
430139,
},
["Arkane Splitter - Rune geben"] = {
430141,
},
["[DNT] Arcane Shard Trigger B"] = {
430182,
},
["[DNT] Arcane Shard Trigger C"] = {
430185,
},
["Sprache verstehen"] = {
430231,
},
["Schriftrolle entziffern"] = {
430236,
430419,
434744,
460923,
},
["Portal zum Zoramstrand"] = {
430373,
},
["Trefferwert-Waffe +2"] = {
430391,
},
["WoW Varietee - Gesundheitsentzug!"] = {
430491,
},
["WoW Varietee - Gesunder Wettkampf!"] = {
430492,
},
["WoW Varietee - Ungesund!"] = {
430493,
},
["WoW Varietee - Heiße Sohlen!"] = {
430494,
},
["WoW Varietee - Lethargie!"] = {
430495,
},
["WoW Varietee - Die Winde der Inspiration!"] = {
430496,
},
["WoW Varietee - Zurück zum Goldhain!"] = {
430497,
},
["WoW Varietee - Zurück zum Klingenhügel!"] = {
430499,
},
["WoW Varietee - leicht angetrunken!"] = {
430501,
},
["Fledermausloa beschwören"] = {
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
["Reputation - Merchant Faction"] = {
430984,
430989,
430990,
430991,
430996,
430999,
431000,
431001,
},
["[DNT] Player Health Modifier"] = {
431384,
},
["Verbesserte Baumrinde"] = {
431388,
431448,
},
["Verbesserte rasende Regeneration"] = {
431389,
431458,
},
["Leprawurf!"] = {
431457,
},
["Selbstgefundener Abenteurer"] = {
431567,
},
["Göttliche Aegis"] = {
431622,
431649,
},
["Gedankenstachel"] = {
431662,
},
["Woge des Lichts"] = {
431664,
431666,
431668,
},
["Verzweiflung"] = {
431675,
},
["Ungebrochener selbstgefundener Champion"] = {
431678,
},
["Gnomereganisches Schmettern"] = {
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
["Hochstufzauber"] = {
431733,
},
["Tuschelereignis"] = {
431781,
},
["Aus dem Gleichgewicht"] = {
431839,
},
["Ausrüstung werfen"] = {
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
["Desolaceritual"] = {
431990,
432155,
432216,
},
["Ereignistest"] = {
431996,
},
["Desolaceritual beginnen"] = {
432029,
},
["Transformieren"] = {
432039,
},
["Flutwellen"] = {
432042,
432233,
},
["Rollender Donner"] = {
432056,
432235,
},
["Die Klaue!"] = {
432062,
432064,
432085,
432308,
435113,
440050,
440052,
440053,
},
["Ritualopfer"] = {
432106,
},
["Schlüssel übergeben"] = {
432109,
},
["[DNT] Fight Illari"] = {
432115,
},
["Statischer Schock"] = {
432134,
432237,
},
["Automatischer Meuteverprügler"] = {
432137,
},
["Überladen"] = {
432140,
432240,
434361,
1219229,
1219234,
1219235,
1219239,
1226503,
},
["Vor Furcht erzittern"] = {
432222,
},
["Fokussierte Angriffe"] = {
432255,
432256,
432290,
},
["Kampfkraft"] = {
432259,
432260,
432292,
},
["Ehre unter Dieben"] = {
432264,
432268,
432294,
},
["In Stücke schneiden"] = {
432271,
432296,
},
["Unfairer Vorteil"] = {
432273,
432274,
432300,
},
["Massaker"] = {
432275,
432276,
432298,
462754,
},
["Rowboat"] = {
432288,
432289,
},
["Kanalisierung"] = {
1240822,
},
["Remove Self-Found Soul"] = {
432417,
},
["Verwandeln"] = {
432467,
},
["[DNT] Decayed Ancient Sapling"] = {
432773,
},
["Schwerer Regen"] = {
433248,
},
["Schamanistische Wut"] = {
433255,
},
["Sandvortex"] = {
433273,
},
["Nahen des Sturms"] = {
433357,
433366,
},
["Magnetischer Impuls"] = {
433395,
},
["Ende der Stürme"] = {
433616,
},
["Teleportation: Kamm der Schlucht der Heulenden Winde"] = {
433653,
},
["Abscheu"] = {
433672,
},
["[DNT] Give Water of Elune'ara"] = {
433699,
},
["Blut für den Blutloa"] = {
433804,
442107,
},
["Grüne Festtagsmütze"] = {
433819,
434409,
},
["Rote Festtagsmütze"] = {
433834,
434416,
},
[" Zaubermacht"] = {
433862,
},
["Blutalchemie"] = {
433887,
446676,
463555,
463557,
1215329,
},
["Spiegelbild"] = {
433912,
},
["Searing Infernal"] = {
434111,
},
["Carendin - Notizenbereinigung des Akolythen"] = {
434163,
},
["Bestrahlte Wolke"] = {
434166,
434942,
434947,
},
["Geladen"] = {
434356,
},
["Blitzschlag nutzen"] = {
434357,
434418,
},
["Bestrahlten Glibber beschwören"] = {
434373,
434374,
},
["Oger der Felsfäuste beschwören"] = {
434369,
},
["Elementar beleben"] = {
434382,
},
["Die Flammen schüren"] = {
434570,
},
["Feurige Intuition"] = {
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
["Arkanes Angeln"] = {
434753,
},
["Kontrollierte Verzerrung"] = {
434755,
},
["Flugroute: Moonglade"] = {
434856,
},
["[DNT] Amaryllis Give Rune A"] = {
434876,
},
["[DNT] Amaryllis Give Rune B"] = {
434877,
},
["Verstärkte Schaltkreise"] = {
434907,
},
["Verführerin Ceeyna beschwören"] = {
434922,
},
["Despawn Tracker"] = {
434924,
435890,
},
["Supertrogg erschaffen"] = {
434949,
},
["[DNT] Hydrate Seed Pod"] = {
434995,
},
["Verblassende feurige Intuition"] = {
435011,
},
["Wildtierbild"] = {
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
["Meditation über den Abgrund"] = {
435117,
},
["[DNT] S03 - 40 - Druid - Destroy Water Globe"] = {
435139,
},
["Schutz des Innovators"] = {
435168,
},
["[DNT] S03 - 40 - Druid - Destroy Water Globe (Globe Only)"] = {
435187,
},
["Abkühlen"] = {
1252106,
},
["Opfergabe herstellen"] = {
435213,
},
["Altar der Windgeistprüfung"] = {
435256,
},
["Grubbis' Ventil 01 Störung"] = {
435349,
},
["Grubbis' Ventil 02 Störung"] = {
435350,
},
["Grubbis' Ventil 03 Störung"] = {
435351,
},
["Grubbis - Höhle A - Welle 1"] = {
435352,
},
["Grubbis - Höhle A - Welle 2"] = {
435353,
},
["Grubbis - Höhle A - Welle 3"] = {
435354,
},
["Grubbis - Höhle B - Welle 1"] = {
435355,
},
["Grubbis - Höhle B - Welle 2"] = {
435356,
},
["Grubbis - Höhle B - Welle 3"] = {
435357,
},
["Eigene Bildwackeleffekte"] = {
435358,
},
["Mechanischer Schlächter 30"] = {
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
["Gefahr!"] = {
435428,
435546,
435548,
},
["DNT SF Phase"] = {
446150,
},
["Ventile aktivieren x1"] = {
435520,
},
["Ventile aktivieren x2"] = {
435525,
},
["Ventile aktivieren x3"] = {
435526,
},
["Verbesserte Faustwaffen"] = {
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
["Wegelagerer der Tiefentroggs erschaffen"] = {
435832,
},
["Plünderer der Tiefentroggs erschaffen"] = {
435835,
},
["[DNT] Divine Prayer Bead III"] = {
435839,
},
["S03 - Tuning and Overrides Passive - Shaman"] = {
435884,
},
["Lebendig verbrannt"] = {
435892,
},
["Gniodin-Nebenwirkungen"] = {
435893,
},
["Gluck, gluck??"] = {
435896,
},
["Fehlzündung von 'Wirbelwind'"] = {
435897,
},
["Gyroskopische Beschleunigung"] = {
435899,
},
["Vergelter"] = {
435901,
},
["[DNT] Brother Atticus Give Rune"] = {
435955,
},
["Verringerte Ausdauer 05"] = {
435974,
},
["Bestrahltes Set mit Zauberschaden 11"] = {
435975,
},
["Angriffskraft - Tiergestalt (+20)"] = {
435976,
},
["Aufgeladener Hyperleiter"] = {
435977,
},
["Geringe Meditation"] = {
435980,
},
["Aufladen"] = {
1290818,
435982,
1290819,
1290822,
1290823,
},
["Blitzschlagbonus des Sturmbringers"] = {
435983,
},
["Stark verbesserte Waffenverstärkungen [FUNKTIONIERT NICHT]"] = {
435985,
},
["[DNT] Dormant Rune Dummy"] = {
436008,
},
["[DNT] Transform Dormant Rune"] = {
436011,
},
["Grubbis sauer!"] = {
436027,
436037,
},
["Strahlung?"] = {
436068,
},
["Troggwut"] = {
436074,
436081,
},
["Blutmond"] = {
436097,
466677,
},
["Rußbedeckt"] = {
436103,
},
["Troggbeben"] = {
436168,
},
["Schwer verletzt"] = {
436189,
1279970,
},
["Gerettet!"] = {
436204,
},
["Dem Tode nah"] = {
436207,
442946,
1289931,
},
["Kritisch 1 erhöht - Alle"] = {
436239,
},
["Bleicherwurf"] = {
436333,
},
["Zandalarizauberschutz"] = {
436351,
},
["Zweihandmeisterschaft"] = {
436364,
436365,
436367,
},
["Höllenpakt"] = {
436374,
},
["Verringerte Kosten für 'Kettenheilung'"] = {
436376,
},
["Tigerbluttalisman"] = {
436378,
},
["Segen des Blutloas"] = {
446103,
},
["Wonne des Entdeckers"] = {
436412,
},
["Wonne des Entdeckers - Aura ändern"] = {
436426,
},
["Wonne des Entdeckers - Aura abbrechen"] = {
436427,
},
["Wonne des Entdeckers - Aura neu anwenden"] = {
436428,
},
["Wegzehrung"] = {
1302113,
},
["Feldmarschall"] = {
436433,
},
["Kriegsfürst"] = {
436434,
438062,
462256,
462257,
},
["Marschall"] = {
436435,
},
["Kriegsherr"] = {
436436,
},
["Rittmeister"] = {
436437,
},
["Sturmreiter"] = {
436438,
},
["Feldkommandant"] = {
436439,
},
["Feldherr"] = {
436440,
},
["Leutnant"] = {
436441,
},
["Steingardist"] = {
436442,
},
["Seele von Stromgarde"] = {
1305189,
},
["Veteran des Dritten Krieges"] = {
436444,
},
["Teleportation zu Wirdal Wunderrad"] = {
436476,
},
["Blutrindenspalten"] = {
436481,
},
["Teleportation nach Winterspring"] = {
436483,
},
["Teleportation nach Azshara"] = {
436484,
},
["Teleportation zu Fürst Hydraxis in Azshara"] = {
436485,
},
["Teleportation zu den zwei Goliaths in Desolace"] = {
436486,
},
["Teleportation zum Horn von Desolace"] = {
436487,
},
["Teleportation zum Zelt in Desolace"] = {
436488,
},
["Teleportation nach Feralas"] = {
436489,
},
["Teleportation nach Silithus"] = {
436490,
},
["Teleportation nach Tanaris"] = {
436491,
},
["Teleportation in den Süden von Tanaris"] = {
436492,
},
["Teleportation nach Ironforge"] = {
436493,
},
["Teleportation nach Theramore"] = {
436494,
},
["Teleportation zum Scharlachroten Kloster"] = {
436495,
},
["Teleportation zu Pilzen"] = {
436496,
},
["Teleportation zur Scholomance"] = {
436497,
},
["Teleportation zum Alteracgebirge"] = {
436498,
},
["Teleportation zum Thandol-Übergang"] = {
436499,
},
["Teleportation zum Zeppelin"] = {
436500,
},
["Teleportation nach Grim Batol"] = {
436501,
},
["Teleportation zu den Aussichtsklippen"] = {
436502,
},
["Teleportation zum Stonewroughtdamm"] = {
436503,
},
["Teleportation zum Altar der Stürme"] = {
436504,
},
["Teleportation zum Blackrock"] = {
436505,
},
["Teleportation zur Brennenden Steppe"] = {
436506,
},
["Teleportation zur Sengenden Schlucht"] = {
436507,
},
["TEST DEVELOPER DEBUG SPELL"] = {
436508,
436513,
436514,
436515,
},
["Teleportation nach Booty Bay"] = {
436509,
},
["Teleportation zur Alarmglocke von Booty Bay"] = {
436510,
},
["Teleportation zur Fegefeuer-Insel"] = {
436511,
},
["Teleportation zum Trolldorf"] = {
436512,
},
["Aussätzigen Gehilfen werfen"] = {
436526,
},
["S03 - Flag Tracking Quest - Scooty Pre-Req"] = {
436529,
},
["[DNT] S03 - Gnomeregan Professions - Beam me up to Wirdal"] = {
436530,
},
["Nach Feralas teleportieren"] = {
436531,
},
["Nächsten Bleicher und Lepragnome werfen und verschwinden lassen"] = {
436532,
},
["Verteidigungsprotokoll: Auf Nimmerwiedersehen"] = {
436534,
},
["GM-Ruhestein"] = {
436536,
},
["GM-Einfrieren"] = {
436537,
},
["Verzauberergugel"] = {
439103,
},
["TEST DEVELOPER DEBUG SPELL hidden stun primer"] = {
436538,
},
["Partikel der Dunkelheit erzeugen"] = {
436562,
},
["Donnerbüchse"] = {
436564,
436610,
},
["Gluck!"] = {
436570,
436739,
},
["Wandernden Schwertkämpfer besiegt"] = {
436622,
},
["Belohnung des wandernden Schwertkämpfers"] = {
436623,
},
["Blutmondkopie"] = {
436641,
},
["Gong der Witherbark"] = {
436655,
},
["Kritische Trefferchance des Begleiters um 1% erhöht."] = {
436689,
},
["Picken"] = {
436691,
},
["Explosives Ei"] = {
436692,
436693,
},
["Zurück in die Schlacht!"] = {
436770,
},
["Ritzelfeueratem"] = {
436816,
436818,
436819,
436820,
},
["Schlackenglut"] = {
436821,
},
["Zerfetzte Verkabelung"] = {
436824,
436826,
},
["Gerätesalve"] = {
436833,
436834,
440414,
},
["Nussschild"] = {
436835,
440028,
},
["Nussfestung"] = {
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
["S03 - Tuning and Overrides Passive - Druide"] = {
436895,
453124,
},
["Duellzone - Bildschirmeffekt"] = {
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
["Wehklagen des Paladins"] = {
437002,
},
["Wehklagen des Magiers"] = {
437146,
},
["Wehklagen des Kriegers"] = {
437147,
},
["Wehklagen des Priesters"] = {
437148,
},
["Ins Sengende Becken teleportieren"] = {
437280,
},
["Nach Stormwind teleportieren"] = {
437281,
},
["Nach Orgrimmar teleportieren"] = {
437283,
},
["Zorn des Träumers"] = {
437346,
},
["Rasiermesserscharfe Zahnräder"] = {
437388,
},
["Münzwurf"] = {
437698,
437699,
},
["Aasschwarm"] = {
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
["Säulen der Macht"] = {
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
["Kreischender Schrecken"] = {
437521,
437526,
1231841,
1231842,
},
["[DNT] Wendel Mathers Escape"] = {
437589,
},
["Zertrümmerndes Schmettern"] = {
437597,
437598,
437605,
437617,
450098,
},
["Die Schwachen ausbeuten"] = {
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
["Zandalarizauberschutz entfernen"] = {
437646,
},
["[DNT ] Equip Kurzen Uniform"] = {
437666,
},
["Zorn des Blutloas"] = {
437695,
440213,
},
["Bluttrieb"] = {
437711,
},
["Unterdrückende Finsternis"] = {
438170,
438185,
1231776,
1231779,
},
["Zerschrammt"] = {
437751,
438567,
},
["Aussätzigen Maschinenschmied werfen"] = {
437766,
},
["Aussätzigen Verteidiger werfen"] = {
437767,
},
["Ritualanführer"] = {
437789,
437791,
},
["Hoffnung des Lichts"] = {
437801,
437802,
1232177,
1232178,
1237045,
},
["[DNT] Captain Aransas Give Reward"] = {
437807,
},
["Kreischende Raserei"] = {
437813,
1232180,
},
["Höllenbestie beschwören"] = {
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
["Höllische Präsenz"] = {
437846,
437922,
1231898,
1232187,
},
["Schatteninfusion"] = {
437881,
},
["Regelmäßig Bombe beschwören"] = {
437888,
},
["Fressen..."] = {
437951,
1310161,
1310162,
1310163,
1310164,
1310165,
1312009,
1312010,
},
["Kreis der Herrschaft"] = {
437983,
437984,
437987,
1231843,
1231844,
1231845,
},
["Entziehen..."] = {
437995,
},
["Kräftigung"] = {
437997,
},
["Umleiten"] = {
438045,
},
["[DNT] Trigger Swamp Chest Trap"] = {
438088,
},
["Verschlingen"] = {
445551,
448545,
1247169,
},
["Flügeldrache"] = {
438219,
438220,
},
["PvP-Schmuckstück"] = {
443630,
},
["Tanzen"] = {
438279,
},
["[DNT] Kha'damu Zone Tracking Aura"] = {
438286,
},
["Dunkle Präsenz"] = {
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
["Funke der Inspiration"] = {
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
["Festmahl des Blutes"] = {
438551,
},
["Schrottwurf"] = {
438561,
},
["Vehikel beschädigt"] = {
438572,
},
["[DNT] Give Trinket"] = {
438669,
},
["Ritzelfeuerschlag"] = {
438704,
},
["Ofenwoge"] = {
438713,
438714,
438715,
438716,
},
["Muster: Purpurrote Seidenrobe"] = {
439084,
},
["Muster: Irdener Seidengürtel"] = {
439090,
},
["Muster: Purpurrote Seidenschultern"] = {
439092,
},
["Muster: Stiefel des Verzauberers"] = {
439096,
},
["Muster: Große Voodoomaske"] = {
439106,
},
["Muster: Große Voodoorobe"] = {
439109,
},
["Muster: Wächterlederarmschienen"] = {
439111,
},
["Muster: Wächtergürtel"] = {
439113,
},
["Muster: Schildkrötenschuppenhandschuhe"] = {
439119,
},
["Pläne: Goldene Schuppenstulpen"] = {
439121,
},
["Pläne: Goldene Schuppenstiefel"] = {
439123,
},
["Pläne: Goldener Schuppenkürass"] = {
439125,
},
["Pläne: Goldene Schuppenhelmkappe"] = {
439127,
},
["Pläne: Mondstahlbreitschwert"] = {
439129,
},
["Pläne: Goldene Schuppenschultern"] = {
439131,
},
["Pläne: Goldene Schuppengamaschen"] = {
439133,
},
["Wandelnde Bombe Passive Auslösung (100%)"] = {
439338,
439540,
},
["Ruf - Händlerfraktion"] = {
439624,
439626,
439627,
449995,
449996,
449997,
},
["[DNT] Punch Randomizer"] = {
439670,
},
["[DNT] Special Ability Randomizer"] = {
439671,
},
["Baum des Lebens"] = {
439733,
439745,
439766,
},
["[DNT] Jump to Ground"] = {
439885,
},
["Strahlungsüberdosis"] = {
439944,
},
["[DNT] Teleport Player Back To Crowd Pummeler's Platform"] = {
439947,
},
["Tod, Verstümmelung, Blut!"] = {
439958,
},
["Selbst reparieren"] = {
440073,
},
["Plötzlicher Tod"] = {
440113,
440114,
440495,
},
["[DNT] Despawn"] = {
440123,
},
["Klinge erfüllen"] = {
440236,
},
["S03 - Tuning and Overrides Passive - Priester"] = {
440247,
},
["[DNT] Mechanical Unit Damage Reduction"] = {
440329,
},
["Frischfleisch"] = {
440484,
440493,
},
["Umhang prägen - Schockwelle"] = {
440496,
},
["Verbesserte Salve"] = {
440520,
440561,
},
["Einfallsreichtum"] = {
440529,
},
["Drauf und weg"] = {
440531,
440533,
440564,
},
["Improvisation"] = {
440558,
},
["Sturm, Erde und Feuer"] = {
440569,
440633,
},
["Zwillingsgeheul"] = {
440589,
},
["Geisterpfoten"] = {
440591,
440610,
},
["Geisterjagd"] = {
440593,
},
["Schamanenbegleiter-Skalierung"] = {
440595,
},
["Geistersprung"] = {
440605,
},
["Schild der Rechtschaffenheit"] = {
440789,
461291,
},
["Verteidiger"] = {
440666,
},
["Gerechtes Richturteil"] = {
440672,
},
["Scootys nicht ganz so göttlicher Schild"] = {
440720,
},
["Schockierende Ehrfurcht"] = {
440791,
462832,
462834,
},
["Rechtschaffene Vergeltung"] = {
440794,
458885,
},
["Gefrorene Kugel"] = {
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
["Kessel aus Zul'Farrak"] = {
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
["S03 - 50 - Schurke 45 - Questbeginn"] = {
440856,
},
["Dezimierung"] = {
440923,
},
["Höllische Rüstung"] = {
440927,
},
["Mal des Chaos"] = {
440925,
},
["Waffenschaden 03"] = {
440981,
},
["[DNT] S03 - GNO Raid - Crowd Pummeler - Platform Area Trigger Dummy Aura"] = {
441004,
},
["Kaiju reiten"] = {
441100,
},
["Meka reiten"] = {
441215,
},
["Kampfimpuls"] = {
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
["DNT Summon SF"] = {
441532,
},
["Ausgeblutet"] = {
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
["S03 - Tuning and Overrides Passive - Magier"] = {
442543,
},
["Stangenwaffen-Spezialisierung"] = {
442892,
},
["Zauber-Spezialisierung"] = {
442893,
442894,
442895,
442896,
442897,
442898,
},
["Gestaltwandelspezialisierung"] = {
442901,
},
["Vom Licht gerettet"] = {
442945,
},
["Mir geht's viel besser, habt Dank!"] = {
442947,
},
["[DNT] Life Link"] = {
443014,
},
["Roter Strahl"] = {
443022,
},
["Lebensverbindung - 1. Initialisieren"] = {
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
["Treuer Beta"] = {
443320,
},
["Kletterseil"] = {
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
["Meerwasser herbeizaubern"] = {
443634,
},
["Ken's Test Spell"] = {
443758,
},
["Blutinfusion"] = {
443848,
1238324,
},
["Ätzender Ausfluss"] = {
443930,
},
["Blutritual"] = {
443892,
1301299,
443895,
443999,
},
["Blutflut"] = {
443916,
443917,
443923,
},
["Blubberndes Blut"] = {
443944,
443945,
},
["[DNT] Emerald Decay Visuals"] = {
443976,
444313,
},
["Wahnsinn"] = {
1234005,
},
["Blut abzapfen"] = {
1283266,
444139,
1298503,
1298506,
1283269,
},
["Kampfblender"] = {
444368,
},
["Bedrohliches Brüllen"] = {
444522,
},
["Verteidiger aktivieren"] = {
444549,
},
["S03 - Flag Tracking Quest - Paladin 50 Quest -  Aeonas Traveling (DNT"] = {
444651,
},
["S03 - Un-Flag Tracking Quest - Paladin 50 Quest -  Aeonas Traveling (DNT"] = {
444652,
},
["Schlitzer beschwören"] = {
444747,
},
["Smaragdgrüner Alptraum"] = {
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
["Avatar von Hakkar"] = {
444768,
444781,
444783,
444812,
444816,
},
["Feldbericht über den Dämmerwald erstellen"] = {
444844,
},
["S03 - Flag Tracking Quest - Paladin 50 Quest -  Spoken to Aeonas in Felwood (DNT"] = {
444890,
},
["S03 - Flag Tracking Quest - Paladin 50 Quest -  Spoken to Gregory in Felwood (DNT"] = {
444891,
},
["Tödlicher Hauch"] = {
444892,
},
["Schattenritual"] = {
444893,
},
["Blutige Tränen"] = {
444904,
444906,
},
["Parasomnie"] = {
444935,
444938,
},
["Loro beschwören"] = {
444960,
},
["Hukku beschwören"] = {
444961,
},
["Zul'Lor beschwören"] = {
444962,
},
["Mijan beschwören"] = {
444963,
},
["Zolo beschwören"] = {
444964,
},
["Statuenermächtigung"] = {
444973,
444975,
},
["Statuenzerstörung"] = {
444987,
444991,
},
["Hell und Dunkel"] = {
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
["Traum betreten"] = {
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
["Kreisende Äxte"] = {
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
["Test - Talent 'Duell' - Gruppen Talent gewähren"] = {
445461,
},
["Klärende Luft - Sapta geben"] = {
445514,
},
["Wichtel auf einer Mission"] = {
445522,
},
["Traumerwachen"] = {
445527,
445530,
445532,
445544,
445545,
445548,
},
["Säureregen"] = {
445567,
445573,
448244,
448245,
},
["Zeit zum Schlafen!"] = {
445703,
},
["[DNT] Visual Knockback"] = {
445716,
},
["Vision der moderaten Manifestationen"] = {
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
["Schlangentotem der Atal'ai"] = {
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
["Ewiger Schlaf"] = {
446034,
446138,
446144,
},
["Kleinen Groddoc zähmen"] = {
446069,
446070,
},
["Teufelsportal schließen"] = {
446074,
},
["[DNT] Groddoc Matriarch Give Rune"] = {
446087,
},
["Leylinienabstimmung"] = {
446088,
},
["Ausgelöster Effekt vom Geodenhammer"] = {
446094,
},
["S03 - Flag Tracking Quest - ST Professions -  Looted Purple Stone (DNT)"] = {
446096,
},
["Opfergabe an den Blutloa"] = {
446102,
},
["S03 - Flag Tracking Quest - ST Professions -  Spoken to Hannalah (DNT)"] = {
446120,
},
["S03 - Flag Tracking Quest - ST Professions -  Spoken to Alonso (DNT)"] = {
446160,
},
["Verbesserter Zorn/Verbessertes Sternenfeuer +3"] = {
446169,
},
["Kettenheilungsbonus (-0,1 Sek. Zauberzeit)"] = {
446170,
},
["Schulterplatten des Schreckens"] = {
446179,
},
["Paranoiamantel"] = {
446183,
},
["Kreischende Schiftung"] = {
446185,
},
["Kakofonische Kettenschulterschützer"] = {
446186,
},
["Schulterschützer des Furchtschürers"] = {
446188,
},
["Schulterpolster der Besessenheit"] = {
446189,
},
["Wehklagender Kettenmantel"] = {
446190,
},
["Elendige Schulterstücke"] = {
446191,
},
["Membran der dunklen Neurose"] = {
446192,
},
["Schulterstücke des zerrütteten Geists"] = {
446193,
},
["Mantel des Wahnsinns"] = {
446194,
},
["Schulterpolster der Verwirrten"] = {
446195,
},
["Alptraumwaffen lehren - Schmiedekunst"] = {
446214,
},
["Alptraumwaffen lehren - Lederverarbeitung"] = {
446215,
},
["Alptraumwaffen lehren - Schneiderei"] = {
446217,
},
["Fläschchen der unvergänglichen Alpträume"] = {
446226,
},
["Alptraumwaffen lehren - Alchemie"] = {
446229,
},
["Aufstieg der Schlange"] = {
446231,
},
["Auslöser des Aufstiegs der Schlange"] = {
446233,
},
["Leerenaufgeladene Unterarmschienen des Herbeirufers"] = {
446236,
},
["Leerenaufgeladene Unterarmschienen des Rächers"] = {
446237,
},
["Leerenaufgeladene Unterarmschienen des Beschützers"] = {
446238,
},
["Alptraumwaffen lehren - Ingenieurskunst"] = {
446239,
},
["Siegel der lebendigen Träume"] = {
446243,
},
[" Alptraumwaffen lehren - Verzauberkunst"] = {
446244,
},
["Herabstürzende Felsen"] = {
446267,
446269,
461464,
461465,
},
["Drachentöten 141"] = {
446278,
},
["Angriffskraft - Tiergestalt (+78)"] = {
446282,
},
["Unerbittliche Stärke"] = {
446286,
},
["Elunes Gunst"] = {
446288,
},
["Tote aufwecken"] = {
446732,
449729,
},
["Uneingeschränkte Macht"] = {
446303,
446305,
},
["Rissaufreißendes Gebrüll"] = {
447397,
},
["Zerbrechliche Rüstung"] = {
446313,
446314,
452574,
},
["Schleimzeit"] = {
446311,
448526,
},
["Voodooraserei"] = {
446335,
449409,
},
["Widerwärtiges Würgen"] = {
446696,
},
["S03 - Tuning and Overrides Passive - Jäger"] = {
446374,
462659,
},
["[DNT] Troll Object - Drum Death"] = {
446383,
},
["Belebte Flamme"] = {
446661,
},
["Pflicht des Wächters"] = {
446448,
},
["Rüstung der Zorneshämmer"] = {
446456,
},
["Wächter des Lebens"] = {
446460,
},
["Wächter des Geists"] = {
446461,
},
["Feuerkrone"] = {
446466,
449011,
450085,
451398,
},
["Mal des Wächters"] = {
446467,
},
["Feldbericht vom Hinterland erstellen"] = {
446515,
},
["Feldbericht von Ashenvale erstellen"] = {
446516,
},
["Feldbericht von Feralas erstellen"] = {
446517,
},
["Mission abgeschlossen"] = {
446536,
},
["Geheimdienstbericht von Yorgens Bauernhof erstellen"] = {
446552,
},
["Geheimdienstbericht vom Verlassenem Obstgarten erstellen"] = {
446553,
},
["Geheimdienstbericht vom Ogerhort Vul'Gol erstellen"] = {
446555,
},
["Geheimdienstbericht von Forest Song erstellen"] = {
446556,
},
["Geheimdienstbericht von Satyrnaar erstellen"] = {
446558,
},
["Geheimdienstbericht vom Holzfällerlager der Warsong erstellen"] = {
446559,
},
["Geheimdienstbericht von Agol'watha erstellen"] = {
446562,
},
["Geheimdienstbericht von Shaol'watha erstellen"] = {
446563,
},
["Geheimdienstbericht von Skulk Rock erstellen"] = {
446564,
},
["Geheimdienstbericht von Oneiros erstellen"] = {
446565,
},
["Geheimdienstbericht von den Zwillingskolossen erstellen"] = {
446566,
},
["Geheimdienstbericht von den Ruinen von Rabenwind erstellen"] = {
446567,
},
["Traumernte"] = {
446578,
},
["Schwindelerregendes Wirbeln"] = {
446586,
447301,
},
["Eskorte abgeschlossen"] = {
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
["Reinigendes Feuer - Sapta geben"] = {
446607,
},
["Säuberndes Wasser - Sapta geben"] = {
446609,
},
["Läuternde Erde - Sapta geben"] = {
446610,
},
["Echos des Verderbten"] = {
446628,
},
["Kleingeld"] = {
446631,
448156,
448160,
450005,
},
["Gereinigt"] = {
446640,
},
["S03 - Tuning and Overrides Passive - Krieger"] = {
446658,
},
["Traumwelt"] = {
446669,
446912,
},
["Alptraumsog"] = {
446677,
},
["[DNT] Morphaz Sleep Phase and Anim"] = {
446678,
},
["Blutwahnsinniger Geist"] = {
446685,
},
["Qual des Traums"] = {
446687,
},
["Eifer des Tempelforschers"] = {
446695,
446698,
},
["Kotzkomet"] = {
446697,
},
["Stinkig!"] = {
446720,
},
["[DNT] Turn Player Into Bones"] = {
446721,
},
["Drachentöten 36"] = {
446727,
},
["[DNT] Dream Fog"] = {
446762,
},
["Alter Schlüssel"] = {
446838,
},
["S03 - Tuning and Overrides Passive - Alle Klassen"] = {
446847,
},
["Krug des alptraumhaften Mojo"] = {
446851,
},
["Totemherausforderung"] = {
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
["Notizen entziffern"] = {
447051,
},
["[DNT] Head of the Obliterator"] = {
447138,
},
["[DNT] Backfire"] = {
447238,
},
["Drachentöten 24"] = {
447255,
},
["Aufgeladene Luft"] = {
447259,
},
["Satyrverderbnis"] = {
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
["Unvergänglicher Schlummer"] = {
447554,
},
["Erwachter erkrankter Waldgänger"] = {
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
["Unsterbliches Teufelsfeuer"] = {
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
["Fläschchen der ruhelosen Träume"] = {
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
["Paradeaura"] = {
448308,
},
["Kritisch erhöht 2 - Alle"] = {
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
["Overdrive"] = {
448828,
},
["[DNT] Void Zone Visual"] = {
448994,
},
["Leerensicht"] = {
449006,
},
["Leerensicht gewähren"] = {
449007,
},
[" DNT Teach EoV"] = {
449008,
},
["Fire Crown"] = {
449014,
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
["Außerhalb der Umgrenzung"] = {
449825,
471149,
1235570,
},
["Böswilligkeit"] = {
449919,
1310949,
},
["Glaube und Magie"] = {
449921,
},
["Kraftschredder"] = {
449924,
449925,
},
["Präzise Klauen"] = {
449926,
},
["Blutverderbnis"] = {
449927,
},
["Verderbendes Blut"] = {
449928,
},
["Verbannter Träumer"] = {
449929,
},
["Smaragdregen"] = {
449930,
},
["Feurige Stärke"] = {
449931,
},
["Kritische Zaubertrefferchance"] = {
449933,
461953,
},
["Troll Object - Candle Display"] = {
449958,
},
["Zusatzangriff"] = {
449970,
},
["Bruchfestes Blocken"] = {
449974,
449975,
},
["Buchband des heiligen Eifers"] = {
449982,
461294,
},
["Troll Object - Slab Display"] = {
449990,
},
["Troll Object - Mask Display"] = {
449994,
},
["Schattenfunke"] = {
450012,
450013,
},
["Schnelle Schnitte"] = {
450083,
450084,
},
["Tödliche Schüsse"] = {
450403,
462653,
462654,
462656,
462657,
462658,
},
["S03 - Angriffskraft 40, Zauberschaden 23, Heilung 40 - Wildherz"] = {
450512,
},
["S03 - Angriffskraft 40, Heilung 32 - Lichtschmiede"] = {
450516,
},
["S03 - Angriffskraft 40, Zauberschaden 23, Heilung 44 - Die Elemente"] = {
450517,
},
["S03 - Mana-Proc beim Wirken - Ornat des Magisters"] = {
450527,
},
["S03 - Mana-Proc beim Wirken - Gewänder des Gläubigen"] = {
450576,
},
["S03 - Mana-Proc beim Wirken - Rüstung des Bestienjägers"] = {
450577,
},
["S03 - Heilungs-Proc beim Wirken - Nebel der Furcht"] = {
450585,
},
["Gegenstand - Zorn des Kreuzfahrers (Proc) - Esse des Lichts"] = {
450625,
},
["Gegenstand - Der wilde Sturm (Proc)"] = {
450626,
},
["Blinzeln verbieten"] = {
450804,
},
["Schattenschlag verbieten"] = {
450811,
},
["Haltstein"] = {
450849,
},
["Trinkstein"] = {
450851,
},
["Wurfstein"] = {
450874,
450881,
},
["Schreiende Kettenschulterstücke"] = {
451706,
},
["[DNT] Threat Drop"] = {
451730,
},
["Smaragdwärter beschwören"] = {
452285,
},
["Segen des Wassers"] = {
452454,
453081,
469210,
},
["Segen der Luft"] = {
452456,
},
["Segen des Feuers"] = {
452460,
469209,
},
["Segen der Erde"] = {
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
["S03 - PvP - Schadensverringerungsaura"] = {
453593,
},
["Wildkampf-Spezialisierung"] = {
453622,
},
["Ziel: Vosh'Aranas"] = {
454204,
},
["Ziel: Cen'gar"] = {
454207,
},
["Ziel: Niskara"] = {
454208,
},
["Ziel: Zzalrukh"] = {
454209,
},
["Ziel: Evasilier"] = {
454210,
},
["Proc-Effekt: 'Geschmolzener Obsidiankern'"] = {
455595,
},
["[DNT] Swim Area Trigger"] = {
455823,
},
["S03 - Gegenstand - T1 - Druide - Gleichgewicht 2P Bonus"] = {
455852,
},
["S03 - Gegenstand - T1 - Druide - Gleichgewicht 4P Bonus"] = {
455858,
},
["S03 - Gegenstand - T1 - Druide - Gleichgewicht 6P Bonus"] = {
455859,
},
["S03 - Gegenstand - T1 - Druide - Wild 2P Bonus"] = {
455864,
},
["S03 - Gegenstand - T1 - Druide - Wild 4P Bonus"] = {
455872,
},
["S03 - Gegenstand - T1 - Druide - Wild 6P Bonus"] = {
455873,
},
["Anhaltendes Brüllen"] = {
455903,
},
["Donnerstampfen"] = {
455991,
457614,
459290,
469878,
470103,
},
["Mondsichelkracher"] = {
455994,
457613,
461352,
},
["Höhere Macht"] = {
456010,
},
["S03 - Gegenstand - T1 - Druide - Wiederherstellung 2P Bonus"] = {
456194,
},
["S03 - Gegenstand - T1 - Druide - Wiederherstellung 4P Bonus"] = {
456222,
},
["S03 - Gegenstand - T1 - Druide - Wiederherstellung 6P Bonus"] = {
456322,
},
["S03 - Gegenstand - T1 - Druide - Wächter 2P Bonus"] = {
456325,
},
["Pirscher"] = {
458403,
},
["S03 - Gegenstand - T1 - Druide - Wächter 4P Bonus"] = {
456328,
},
["S03 - Gegenstand - T1 - Druide - Wächter 6P Bonus"] = {
456332,
},
["S03 - Gegenstand - T1 - Jäger - Distanz 2P Bonus"] = {
456337,
},
["S03 - Gegenstand - T1 - Jäger - Nahkampf 4P Bonus"] = {
456341,
},
["Untotentötung"] = {
456344,
1218479,
1218587,
1219291,
1219370,
1219375,
1219485,
1226739,
},
["Drachentötung"] = {
456348,
},
["Elementartötung"] = {
456349,
},
["Dämonentötung"] = {
456352,
},
["Riesentötung"] = {
456360,
},
["Humanoidtötung"] = {
456361,
},
["S03 - Gegenstand - T1 - Jäger - Distanz 6P Bonus"] = {
456379,
},
["S03 - Gegenstand - T1 - Jäger - Nahkampf 2P Bonus"] = {
456389,
},
["Beschlichen"] = {
456393,
},
["S03 - Gegenstand - T1 - Jäger - Nahkampf 6P Bonus"] = {
456394,
},
["S03 - Gegenstand - T1 - Magier - Schaden 2P Bonus"] = {
456396,
},
["S03 - Gegenstand - T1 - Magier - Schaden 4P Bonus"] = {
456398,
},
["S03 - Gegenstand - T1 - Magier - Schaden 6P Bonus"] = {
456402,
},
["S03 - Gegenstand - T1 - Magier - Heiler 2P Bonus"] = {
456404,
},
["Epochenende"] = {
457870,
},
["S03 - Gegenstand - T1 - Magier - Heiler 4P Bonus"] = {
456477,
},
["S03 - Gegenstand - T1 - Magier - Heiler 6P Bonus"] = {
456481,
},
["S03 - Gegenstand - T1 - Paladin - Heilig, Bonus für 2 Teile"] = {
456488,
},
["S03 - Gegenstand - T1 - Paladin - Vergeltung, Bonus für 4 Teile"] = {
456489,
},
["S03 - Gegenstand - T1 - Paladin - Heilig, Bonus für 6 Teile"] = {
456492,
},
["Heilungskreis"] = {
456493,
},
["S03 - Gegenstand - T1 - Paladin - Vergeltung, Bonus für 2 Teile"] = {
456494,
},
["S03 - Gegenstand - T1 - Paladin - Vergeltung, Bonus für 6 Teile"] = {
456533,
},
["S03 - Gegenstand - T1 - Paladin - Schutz, Bonus für 2 Teile"] = {
456536,
},
["S03 - Gegenstand - T1 - Paladin - Schutz, Bonus für 4 Teile"] = {
456538,
},
["S03 - Gegenstand - T1 - Paladin - Schutz, Bonus für 6 Teile"] = {
456541,
},
["S03 - Gegenstand - T1 - Priester - Heiler, Bonus für 2 Teile"] = {
456545,
},
["S03 - Gegenstand - T1 - Priester - Heiler, Bonus für 4 Teile"] = {
456546,
},
["S03 - Gegenstand - T1 - Priester - Heiler, Bonus für 6 Teile"] = {
456547,
},
["S03 - Gegenstand - T1 - Priester - Schatten, Bonus für 2 Teile"] = {
456548,
},
["[DNT] Ice Chains Effect"] = {
456635,
},
["Ketten bannen"] = {
456677,
},
["[DNT] Dispel Chains Trigger"] = {
456692,
},
["[DNT] Frijidar Scale"] = {
456694,
456695,
},
["Splitterdieb - Seelen gegen Rune eintauschen"] = {
456740,
},
["Diplomatische Immunität"] = {
456881,
461256,
},
["[DNT] Spawn Regurgitated Carrion"] = {
457097,
},
["[DNT] Poison Dummy Visual"] = {
457107,
},
["S03 - Gegenstand - T1 - Priester - Schatten, Bonus für 4 Teile"] = {
457322,
},
["S03 - Gegenstand - T1 - Paladin - Heilig, Bonus für 4 Teile"] = {
457323,
},
["S03 - Gegenstand - T1 - Jäger - Distanzkämpfer, Bonus für 4 Teile"] = {
457324,
},
["S03 - Gegenstand - T1 - Priester - Schatten, Bonus für 6 Teile"] = {
457325,
},
["S03 - Gegenstand - T1 - Schurke - Schaden, Bonus für 2 Teile"] = {
457329,
},
["S03 - Gegenstand - T1 - Schurke - Schaden, Bonus für 4 Teile"] = {
457339,
},
["S03 - Gegenstand - T1 - Schurke - Schaden, Bonus für 6 Teile"] = {
457344,
},
["S03 - Gegenstand - T1 - Schurke - Tank, Bonus für 2 Teile"] = {
457349,
},
["S03 - Gegenstand - T1 - Schurke - Tank, Bonus für 4 Teile"] = {
457440,
},
["S03 - Gegenstand - T1 - Schurke - Tank, Bonus für 6 Teile"] = {
457464,
},
["Abgehärtet"] = {
457469,
},
["S03 - Gegenstand - T1 - Schamane - Elementar/Verstärkung/Wiederherstellung, Bonus für 2 Teile"] = {
457475,
},
["S03 - Gegenstand - T1 - Schamane - Wiederherstellung, Bonus für 4 Teile"] = {
457478,
},
["S03 - Gegenstand - T1 - Schamane - Wiederherstellung, Bonus für 6 Teile"] = {
457494,
},
["S03 - Gegenstand - T1 - Schamane - Verstärkung, Bonus für 4 Teile"] = {
457530,
},
["S03 - Gegenstand - T1 - Schamane - Verstärkung, Bonus für 6 Teile"] = {
457532,
},
["S03 - Gegenstand - T1 - Schamane - Tank, Bonus für 2 Teile"] = {
457540,
},
["S03 - Gegenstand - T1 - Schamane - Tank, Bonus für 4 Teile"] = {
457541,
},
["S03 - Gegenstand - T1 - Schamane - Tank, Bonus für 6 Teile"] = {
457544,
},
["S03 - Gegenstand - T1 - Hexenmeister - Schaden, Bonus für 2 Teile"] = {
457548,
},
["S03 - Gegenstand - T1 - Hexenmeister - Schaden, Bonus für 4 Teile"] = {
457549,
},
["S03 - Gegenstand - T1 - Hexenmeister - Schaden, Bonus für 6 Teile"] = {
457553,
},
["Frostmagiernovize - Zerrissene Zaubernotizen erhalten"] = {
457559,
457560,
457561,
457563,
},
["S03 - Gegenstand - T1 - Hexenmeister - Tank, Bonus für 2 Teile"] = {
457571,
},
["S03 - Gegenstand - T1 - Hexenmeister - Tank, Bonus für 4 Teile"] = {
457572,
},
["S03 - Gegenstand - T1 - Hexenmeister - Tank, Bonus für 6 Teile"] = {
457642,
},
["S03 - Gegenstand - T1 - Krieger - Tank, Bonus für 2 Teile"] = {
457645,
},
["S03 - Gegenstand - T1 - Krieger - Tank, Bonus für 4 Teile"] = {
457646,
},
["Innerer Furor"] = {
457648,
},
["S03 - Gegenstand - T1 - Krieger - Tank, Bonus für 6 Teile"] = {
457651,
},
["S03 - Gegenstand - T1 - Krieger - Schaden, Bonus für 2 Teile"] = {
457652,
},
["S03 - Gegenstand - T1 - Krieger - Schaden, Bonus für 4 Teile"] = {
457697,
},
["Echos der Verteidigungshaltung"] = {
457699,
},
["Echos der Kampfhaltung"] = {
457706,
},
["Echos der Berserkerhaltung"] = {
457708,
},
["Verteidigungsvorhersage"] = {
457814,
},
["Kampfvorhersage"] = {
457816,
},
["Berserkervorhersage"] = {
457817,
},
["Echos der Gladiatorhaltung"] = {
457819,
},
["S03 - Gegenstand - T1 - Krieger - Schaden, Bonus für 6 Teile"] = {
457820,
},
["Selbstüberschätzung"] = {
457851,
},
["[DNT] Stratholme Puzzle Aura"] = {
458176,
},
["Eintauchen des Sandwurms"] = {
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
["Astralleuchtsignal"] = {
458488,
461575,
},
["Ewige Mitternacht"] = {
466256,
},
["[DNT] Stratholme Clue Active"] = {
458808,
},
["[DNT] Stratholme Clue Failed"] = {
458809,
},
["Glühende Hitze"] = {
458841,
460865,
1269957,
},
["Mörderische Hitze"] = {
458842,
},
["Geschmolzene Hitze"] = {
458843,
},
["Entwaffnet"] = {
458881,
},
["Wiederverwerten"] = {
458882,
},
["Josh's General Phase and Zone Aura Update"] = {
458888,
},
["Sandbombe"] = {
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
["Kraftdämpfer"] = {
459165,
464743,
},
["Knappen verschwinden lassen"] = {
459173,
},
["Laschenkurbel verstärken"] = {
459197,
},
["Doppeldruckapparat beugen"] = {
459198,
462467,
},
["Sicherungssperre des Rundumfeldsystems"] = {
459200,
},
["Realitätswechsel"] = {
459280,
},
["Manipulationsresistente Hilfsgreifer aktivieren"] = {
459293,
},
["Verteidigungs-Spezialisierung"] = {
459312,
},
["[DNT] Edu Copperbolt - Give Sonar"] = {
459340,
},
["Hängende Fledermaus"] = {
459360,
},
["Grollender Sand"] = {
459467,
459481,
},
["[DNT] Summon Sandworm"] = {
459487,
},
["Selbstmontierende schlitzende Sichelhaken"] = {
459498,
},
["Dauer von Zurechtstutzen"] = {
459584,
},
["Schnippschnapp"] = {
459591,
459592,
},
["Entschlossenheit des Wanderers"] = {
459610,
},
["Astralsieg"] = {
459611,
},
["Perfekter Astralsieg"] = {
459612,
461355,
},
["Hingabe"] = {
459614,
459615,
463000,
1237976,
},
["Rhythmus des Krieges"] = {
459616,
},
["Vermächtnis der Ehre"] = {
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
["Schwimmen"] = {
459692,
1282571,
},
["Priestervolksfähigkeit"] = {
459695,
},
["Warmer Rumsey mit Sahne"] = {
459736,
461323,
},
["Heliath beschwören"] = {
460001,
},
["Spektrales Schreien"] = {
460084,
460086,
},
["Kriegsbrecher"] = {
460087,
},
["Tödliche Kombo"] = {
460119,
460122,
460123,
},
["Abrisskugel"] = {
460143,
460145,
460152,
460160,
460170,
460199,
},
["Wirbelwind-Rückschlag"] = {
460144,
},
["Entschluss des Verteidigers"] = {
460171,
460200,
462230,
},
["Opfer der Schattenanbeter - Notiz geben"] = {
460195,
},
["Blockwert 17"] = {
460229,
},
["Geistersturm"] = {
460248,
460254,
},
["Schimmerndes Licht"] = {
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
["Zerstörung des Vernichters"] = {
461761,
462160,
462222,
462224,
462225,
462226,
},
["Nethernova"] = {
460401,
},
["Kerosinkick"] = {
460403,
463168,
},
["Teufelsölflammen"] = {
460406,
},
["Chaosbeil"] = {
460585,
460591,
461383,
461384,
461396,
},
["Verhüllender Nebel"] = {
460545,
},
["Pilzexplosion"] = {
460557,
460560,
},
["(DNT) Despawn Animation"] = {
460567,
},
["Schreckenspilz beschwören"] = {
460577,
},
["Schreckenssamen"] = {
460607,
},
["Schreckenspeitscher beschwören"] = {
460612,
460676,
},
["(DNT) Pyranis Add Fog Stealth"] = {
460631,
},
["[DNT] Pyranis Fog"] = {
460654,
},
["Dornenpeitsche"] = {
1263260,
},
["Vergifteter Schössling"] = {
460664,
},
["Schreckenspeitschersamen"] = {
460666,
},
["Wut des Hüters"] = {
460703,
},
["Mannoroths Furor"] = {
460764,
},
["Ausbrennen"] = {
460772,
},
["Aus der Asche"] = {
460842,
},
["Feuer anziehen"] = {
460845,
460975,
461027,
461028,
461035,
461038,
461046,
461055,
},
["Feuer und Flamme"] = {
460846,
460912,
},
["(DNT) Create Magma Pool"] = {
460851,
},
["Magie reflektieren"] = {
460856,
},
["Zermalmender Stein"] = {
460866,
461345,
},
["Aufheizen"] = {
460878,
},
["Harmonisches Beben"] = {
460887,
462560,
462563,
},
["Flamme herbeizaubern"] = {
460893,
},
["Herz der Glut"] = {
460895,
},
["Herz der Asche"] = {
460898,
462685,
},
["Frostiger Strom"] = {
460899,
465108,
},
["Macht von Stormwind"] = {
460939,
460940,
},
["[DNT] Calyx - Complete Quest"] = {
460989,
},
["Glimmende Fesseln"] = {
461019,
},
["Spaltender Ruf"] = {
461043,
},
["(DNT) Check for dead Protectors"] = {
461061,
461069,
461075,
},
["Hand der Ungerechtigkeit"] = {
461165,
},
["Heißblütig"] = {
461196,
},
["Ausbruch!"] = {
461197,
},
["Wächter der Natur"] = {
1231860,
},
[" [DNT] Arcane Barrage"] = {
461239,
},
["Magmadars Rückkehr"] = {
461268,
461270,
},
["Buchband der Geweihten"] = {
461290,
},
["Buchband der Ergebenen"] = {
461309,
},
["Glimmende Aegis"] = {
461302,
461303,
},
["Schwur des Schutzes"] = {
461313,
},
["Chaos Chopper"] = {
461402,
},
["[DNT] Give Rune"] = {
461407,
},
["Zielstrebig"] = {
461470,
},
["Heilung erhöhen 76"] = {
461569,
},
["[DNT] Idol of the Huntress Dummy"] = {
461643,
},
["Scherbe der Götter"] = {
461698,
},
["Entweihung"] = {
1277364,
1277367,
1277417,
1277418,
1277430,
1277431,
},
["Aus den Feuerlanden"] = {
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
["Heilung erhöhen 112"] = {
461951,
},
["Schattenschaden erhöhen 75"] = {
461956,
},
["(DNT) Hellscream Change Color"] = {
462050,
},
["(DNT) Summon Thorn Stalker"] = {
462059,
},
["Geschliffene blaue Drachenschuppengamaschen"] = {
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
["Quest starten"] = {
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
["Felsbrocken"] = {
462871,
},
["Mantel der Schatten"] = {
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
["Taktiker"] = {
464241,
1310185,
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
["Lagerplatzzubehör erschaffen"] = {
465626,
},
["Clean Up Quel'Serrar Era to SoD [DNT]"] = {
465693,
},
["Bosskreatur für Test beschwören"] = {
465779,
},
["Winterspringüberleben - Verblassen"] = {
465841,
},
["Lagerplatzzubehör erschaffen - Fellteppich"] = {
465944,
},
["Lagerplatzzubehör erschaffen - Kleines Lagerfeuer"] = {
465945,
},
["Lagerplatzzubehör erschaffen - Ständer mit Fleisch"] = {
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
["Entdeckt!"] = {
466062,
},
["Bronzene Prüfung"] = {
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
["Rote Prüfung"] = {
466261,
},
["Blaue Prüfung"] = {
466277,
},
["(DNT) Experimental AoE - Spell School Check"] = {
466307,
},
["(DNT) Experimental Boss Buff - Strength"] = {
466312,
},
["Grüne Prüfung"] = {
466416,
},
["Toxische Lache"] = {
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
["Genesung"] = {
466655,
1248759,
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
["Rote Essenz"] = {
467012,
},
["Blaue Essenz"] = {
467013,
},
["Grüne Essenz"] = {
467015,
},
["Segen von Bethekk"] = {
467042,
467049,
},
["Schwarze Essenz"] = {
467045,
467047,
},
["S03 - Gegenstand - T2 - Druide - Gleichgewicht, Bonus für 2 Teile"] = {
467077,
},
["S03 - Gegenstand - T2 - Druide - Gleichgewicht, Bonus für 4 Teile"] = {
467084,
},
["[DNT] Elsewhen Torch Active"] = {
467085,
},
["Astrale Macht"] = {
467088,
},
["S03 - Gegenstand - T2 - Druide - Gleichgewicht, Bonus für 6 Teile"] = {
467090,
},
["Segen von Hir'eek"] = {
467101,
},
["Segen von Shirvallah"] = {
467125,
},
["Hybrid - Heilung/Schadenszauber 46/16"] = {
467142,
},
["Hybrid - Heilung/Schadenszauber 37/13"] = {
467143,
},
["Hybrid - Heilung/Schadenszauber 40/14"] = {
467144,
},
["Herzstoß"] = {
467146,
},
["Hybrid - Heilung/Schadenszauber 66/22"] = {
467166,
},
["S03 - Gegenstand - T2 - Druide - Wiederherstellung, Bonus für 4 Teile"] = {
467203,
},
["S03 - Gegenstand - T2 - Druide - Wiederherstellung, Bonus für 6 Teile"] = {
467205,
},
["S03 - Gegenstand - T2 - Druide - Wiederherstellung, Bonus für 6 Teile - Mondkin-Effekt"] = {
467206,
},
["S03 - Gegenstand - T2 - Druide - Wildheit, Bonus für 2 Teile"] = {
467207,
},
["S03 - Gegenstand - T2 - Druide - Wildheit, Bonus für 4 Teile"] = {
467208,
},
["S03 - Gegenstand - T2 - Druide - Wildheit, Bonus für 4 Teile - Effekt 'Tigerfuror'"] = {
467209,
},
["S03 - Gegenstand - T2 - Druide - Wildheit, Bonus für 6 Teile"] = {
467211,
},
["S03 - Gegenstand - T2 - Druide - Wächter, Bonus für 2 Teile"] = {
467216,
},
["S03 - Gegenstand - T2 - Druide - Wächter, Bonus für 2 Teile - Effekt 'Zermalmen'"] = {
467217,
},
["S03 - Gegenstand - T2 - Druide - Wächter, Bonus für 4 Teile"] = {
467221,
},
["S03 - Gegenstand - T2 - Druide - Wächter, Bonus für 6 Teile"] = {
467227,
},
["S03 - Gegenstand - T2 - Jäger - Distanz, Bonus für 2 Teile"] = {
467235,
},
["Segen von Shadra"] = {
467259,
467269,
},
["[DNT] Elsewhen Torch Control - Periodic"] = {
467264,
},
["Sturmheiler beschwören"] = {
467265,
467266,
467267,
467268,
},
["Sturmgewitter"] = {
467457,
},
["Brut von Shadra beschwören"] = {
467276,
467290,
},
["[DNT] Elsewhen Torch Control - Target Player"] = {
467282,
},
["S03 - Gegenstand - T2 - Jäger - Distanz, Bonus für 4 Teile"] = {
467312,
},
["Hybrid - Heilung/Schadenszauber 35/12"] = {
467318,
},
["S03 - Gegenstand - T2 - Jäger - Distanz, Bonus für 6 Teile"] = {
467326,
},
["S03 - Gegenstand - T2 - Jäger - Nahkampf, Bonus für 2 Teile"] = {
467329,
},
["Hybrid - Heilung/Schadenszauber 64/22"] = {
467330,
},
["Gewiefte Stöße"] = {
467331,
},
["Hybrid - Heilung/Schadenszauber 77/26"] = {
467332,
},
["S03 - Gegenstand - T2 - Jäger - Nahkampf, Bonus für 4 Teile"] = {
467333,
},
["S03 - Gegenstand - T2 - Jäger - Nahkampf, Bonus für 6 Teile"] = {
467334,
},
["Roter Schwarm"] = {
467362,
},
["Grüner Schwarm"] = {
467363,
},
["Sturmbeschworene"] = {
467382,
467450,
467451,
467452,
},
["S03 - Gegenstand - T2 - Magier - Schaden, Bonus für 2 Teile"] = {
467387,
},
["S03 - Gegenstand - T2 - Magier - Schaden, Bonus für 4 Teile"] = {
467388,
},
["S03 - Gegenstand - T2 - Magier - Schaden, Bonus für 6 Teile"] = {
467399,
},
["S03 - Gegenstand - T2 - Magier - Heiler, Bonus für 2 Teile"] = {
467401,
},
["S03 - Gegenstand - T2 - Magier - Heiler, Bonus für 4 Teile"] = {
467405,
},
["Hybrid - Heilung/Schadenszauber 53/18"] = {
467430,
},
["Hybrid - Heilung/Schadenszauber 62/21"] = {
467437,
},
["Hybrid - Heilung/Schadenszauber 26/9"] = {
467443,
},
["Begleiter sofort freigeben"] = {
467480,
},
["[DNT] Tempest Tracking"] = {
467488,
},
["Lauffeuer"] = {
467491,
},
["S03 - Gegenstand - T2 - Magier - Heiler, Bonus für 6 Teile"] = {
467494,
},
["S03 - Gegenstand - T2 - Paladin - Heilig, Bonus für 2 Teile"] = {
467506,
},
["S03 - Gegenstand - T2 - Paladin - Heilig, Bonus für 4 Teile"] = {
467507,
},
["S03 - Gegenstand - T2 - Paladin - Heilig, Bonus für 6 Teile"] = {
467513,
},
["S03 - Gegenstand - T2 - Paladin - Vergeltung, Bonus für 2 Teile"] = {
467518,
},
["S03 - Gegenstand - T2 - Paladin - Vergeltung, Bonus für 4 Teile"] = {
467526,
},
["S03 - Gegenstand - T2 - Paladin - Vergeltung, Bonus für 6 Teile"] = {
467529,
},
["S03 - Gegenstand - T2 - Paladin - Schutz, Bonus für 2 Teile"] = {
467531,
},
["S03 - Gegenstand - T2 - Paladin - Schutz, Bonus für 4 Teile"] = {
467532,
},
["S03 - Gegenstand - T2 - Paladin - Schutz, Bonus für 6 Teile"] = {
467536,
},
["S03 - Gegenstand - T2 - Priester - Heiler, Bonus für 2 Teile"] = {
467539,
},
["S03 - Gegenstand - T2 - Priester - Heiler, Bonus für 4 Teile"] = {
467544,
},
["Bebenrückstoß"] = {
467545,
},
["Hybrid - Heilung/Schadenszauber 75/25"] = {
467549,
},
["Hybrid - Heilung/Schadenszauber 44/15"] = {
467550,
},
["Der Sturm"] = {
467554,
},
["S03 - Gegenstand - T2 - Priester - Heiler, Bonus für 6 Teile"] = {
467586,
},
["S03 - Gegenstand - T2 - Priester - Schatten, Bonus für 2 Teile"] = {
467604,
},
["S03 - Gegenstand - T2 - Priester - Schatten, Bonus für 4 Teile"] = {
467608,
},
["S03 - Gegenstand - T2 - Priester - Schatten, Bonus für 6 Teile"] = {
467624,
},
["Hybrid - Heilung/Schadenszauber 33/11"] = {
467647,
},
["Hybrid - Heilung/Schadenszauber 22/8"] = {
467651,
},
["S03 - Gegenstand - T2 - Schurke - Schaden, Bonus für 2 Teile"] = {
467708,
},
["Aufhören!"] = {
467732,
467747,
},
["S03 - Gegenstand - T2 - Schurke - Schaden, Bonus für 4 Teile"] = {
467737,
},
["S03 - Gegenstand - T2 - Schurke - Schaden, Bonus für 6 Teile"] = {
467739,
},
["Ursegenauslöser"] = {
467743,
},
["S03 - Gegenstand - T2 - Schurke - Tank, Bonus für 2 Teile"] = {
467746,
},
["Los!"] = {
467764,
467765,
},
["S03 - Gegenstand - T2 - Schurke - Tank, Bonus für 4 Teile"] = {
467797,
},
["S03 - Gegenstand - T2 - Schurke - Tank, Bonus für 6 Teile"] = {
467803,
},
["S03 - Gegenstand - T2 - Schamane - Wiederherstellung, Bonus für 2 Teile"] = {
467804,
},
["Fatalität"] = {
467805,
1222487,
1249725,
},
["S03 - Gegenstand - T2 - Schamane - Wiederherstellung, Bonus für 4 Teile"] = {
467809,
},
["S03 - Gegenstand - T2 - Schamane - Wiederherstellung, Bonus für 6 Teile"] = {
467814,
},
["S03 - Gegenstand - T2 - Schamane - Elementar, Bonus für 2 Teile"] = {
467818,
},
["S03 - Gegenstand - T2 - Schamane - Elementar, Bonus für 4 Teile"] = {
467823,
},
["Hybrid - Heilung/Schadenszauber 29/10"] = {
467828,
},
["Hybrid - Heilung/Schadenszauber 15/5"] = {
467830,
},
["Hellebarde der Pein"] = {
467835,
},
["S03 - Gegenstand - T2 - Schamane - Elementar, Bonus für 6 Teile"] = {
467863,
},
["Regelmäßige Questzurücksetzung"] = {
467873,
},
["S03 - Gegenstand - T2 - Schamane - Verstärkung, Bonus für 2 Teile"] = {
467877,
},
["S03 - Gegenstand - T2 - Schamane - Verstärkung, Bonus für 4 Teile"] = {
467879,
},
["Sturmzorn"] = {
467880,
},
["S03 - Gegenstand - T2 - Schamane - Verstärkung, Bonus für 6 Teile"] = {
467882,
},
["S03 - Gegenstand - T2 - Schamane - Tank, Bonus für 2 Teile"] = {
467889,
},
["Magiestein - Anzeige"] = {
467896,
},
["[DNT] Lightning Strike"] = {
467899,
},
["S03 - Gegenstand - T2 - Schamane - Tank, Bonus für 4 Teile"] = {
467909,
},
["S03 - Gegenstand - T2 - Schamane - Tank, Bonus für 6 Teile"] = {
467916,
},
["S03 - Gegenstand - T2 - Hexenmeister - Schaden, Bonus für 2 Teile"] = {
467917,
},
["S03 - Gegenstand - T2 - Hexenmeister - Schaden, Bonus für 4 Teile"] = {
467983,
},
["S03 - Gegenstand - T2 - Hexenmeister - Schaden, Bonus für 6 Teile"] = {
467988,
},
["S03 - Gegenstand - T2 - Hexenmeister - Tank, Bonus für 2 Teile"] = {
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
["S03 - Gegenstand - T2 - Hexenmeister - Tank, Bonus für 4 Teile"] = {
468046,
468048,
},
["Fire Puzzle Area Trigger"] = {
468049,
},
["Frost Puzzle Area Trigger"] = {
468050,
},
["S03 - Gegenstand - T2 - Hexenmeister - Tank, Bonus für 6 Teile"] = {
468061,
},
["S03 - Gegenstand - T2 - Krieger - Schutz, Bonus für 2 Teile"] = {
468065,
},
["Rausch der Schlacht"] = {
468066,
469260,
},
["S03 - Gegenstand - T2 - Krieger - Schutz, Bonus für 4 Teile"] = {
468067,
},
["S03 - Gegenstand - T2 - Krieger - Schutz, Bonus für 6 Teile"] = {
468069,
},
["S03 - Gegenstand - T2 - Krieger - Schaden, Bonus für 2 Teile"] = {
468072,
},
["Wildtierschlächter 99"] = {
468165,
},
["Drachentöten 60"] = {
468166,
},
["Dämonentöten 141"] = {
468175,
},
["Treffer erlitten"] = {
468181,
},
["Rolle!"] = {
468197,
468198,
468594,
},
["Hybrid - Heilung/Schadenszauber 59/20"] = {
468224,
},
["S03 - Gegenstand - T2 - Krieger - Schaden, Bonus für 4 Teile"] = {
468235,
},
["S03 - Gegenstand - T2 - Krieger - Schaden, Bonus für 6 Teile"] = {
468236,
},
["Valxx Knackfeder - Erhaltet die Schriftrolle der geringen räumlichen Heilung"] = {
468240,
},
["Zwillingsklingen der Hakkari"] = {
468255,
468256,
},
["Erhöhter Begleiterschaden +2%"] = {
468269,
},
["Erhöhter Begleiterschaden +1%"] = {
468271,
},
["Erhöhte Heiligtrefferchance 3"] = {
468275,
},
["Erhöhte Trefferchance mit Zaubern 2"] = {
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
["Gleichgewicht des Animisten"] = {
468316,
},
["Jähzorn des Animisten"] = {
468320,
},
["Brüllen des Animisten"] = {
468322,
},
["Siegel des Synkretisten"] = {
468327,
},
["Wappen des Synkretisten"] = {
468331,
},
["Emblem des Synkretisten"] = {
468336,
},
["Prophetischer Fluch"] = {
468343,
},
["Vorstoß des Todes"] = {
468348,
},
["Vodouisants Umarmung"] = {
468350,
},
["Vodouisants Schleier"] = {
468352,
},
["Vodouisants Amulett"] = {
468358,
},
["Vodouisants Wachsamkeit"] = {
468361,
},
["Fluch des Hoodoo"] = {
468367,
},
["Präsenz der Tapferkeit"] = {
468375,
},
["Gefäß der Wiedergeburt beschwören"] = {
468381,
},
["Furor des Falken"] = {
468382,
},
["S03 - Gegenstand - ZG - Druide - Gleichgewicht, Bonus für 2 Teile"] = {
468395,
},
["S03 - Gegenstand - ZG - Magier - Frost, Bonus für 2 Teile"] = {
468397,
},
["S03 - Gegenstand - ZG - Priester - Disziplin, Bonus für 2 Teile"] = {
468398,
},
["S03 - Gegenstand - ZG - Hexenmeister - Dämonologie, Bonus für 2 Teile"] = {
468400,
},
["S03 - Gegenstand - ZG - Paladin - Zauberwirker, Bonus für 2 Teile"] = {
468401,
},
["S03 - Gegenstand - ZG - Jäger - Tierherrschaft, Bonus für 2 Teile"] = {
468407,
},
["S03 - Gegenstand - ZG - Schurke - Dolch, Bonus für 2 Teile"] = {
468409,
},
["S03 - Gegenstand - ZG - Schamane - Tank, Bonus für 2 Teile"] = {
468411,
},
["S03 - Gegenstand - ZG - Krieger - Gladiator, Bonus für 2 Teile"] = {
468412,
},
["S03 - Gegenstand - ZG - Druide - Gleichgewicht, Bonus für 3 Teile"] = {
468415,
},
["S03 - Gegenstand - ZG - Druide - Gleichgewicht, Bonus für 5 Teile"] = {
468416,
},
["S03 - Gegenstand - ZG - Jäger - Tierherrschaft, Bonus für 3 Teile"] = {
468417,
},
["S03 - Gegenstand - ZG - Jäger - Tierherrschaft, Bonus für 5 Teile"] = {
468418,
},
["S03 - Gegenstand - ZG - Magier - Frost, Bonus für 3 Teile"] = {
468425,
},
["S03 - Gegenstand - ZG - Magier - Frost, Bonus für 5 Teile"] = {
468427,
},
["S03 - Gegenstand - ZG - Paladin - Zauberwirker, Bonus für 3 Teile"] = {
468428,
},
["S03 - Gegenstand - ZG - Paladin - Zauberwirker, Bonus für 5 Teile"] = {
468431,
},
["S03 - Gegenstand - ZG - Priester - Disziplin, Bonus für 3 Teile"] = {
468433,
},
["S03 - Gegenstand - ZG - Priester - Disziplin, Bonus für 5 Teile"] = {
468434,
},
["S03 - Gegenstand - ZG - Schurke - Dolch, Bonus für 3 Teile"] = {
468436,
},
["S03 - Gegenstand - ZG - Schurke - Dolch, Bonus für 5 Teile"] = {
468438,
},
["S03 - Gegenstand - ZG - Schamane - Tank, Bonus für 3 Teile"] = {
468441,
},
["S03 - Gegenstand - ZG - Schamane - Tank, Bonus für 5 Teile"] = {
468445,
},
["S03 - Gegenstand - ZG - Hexenmeister - Dämonologie, Bonus für 3 Teile"] = {
468446,
},
["S03 - Gegenstand - ZG - Hexenmeister - Dämonologie, Bonus für 5 Teile"] = {
468447,
},
["S03 - Gegenstand - ZG - Krieger - Gladiator, Bonus für 3 Teile"] = {
468452,
},
["S03 - Gegenstand - ZG - Krieger - Gladiator, Bonus für 5 Teile"] = {
468453,
468455,
},
["S03 - Flag Tracking Quest"] = {
468463,
},
["Simulakrum beseitigen"] = {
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
["Hybrid - Heilung/Schadenszauber 51/17"] = {
468590,
},
["Hybrid - Heilung/Schadenszauber 42/14"] = {
468592,
},
["Hybrid - Heilung/Schadenszauber 31/11"] = {
468621,
},
["\"Die erschöpfte Sense\" beginnen"] = {
468643,
},
["Silithidflitzer"] = {
468667,
},
["Hybrid - Heilung/Schadenszauber 128/43"] = {
468688,
},
["Xirath - Verdächtige Vorräte geben"] = {
468707,
},
["Gla'sir Hybrid - Heilung/Schadenszauber 144/77"] = {
468714,
},
["Lassoziel"] = {
468733,
},
["Macht von Hakkar"] = {
468746,
},
["Heilungsspezialisierung"] = {
468758,
},
["Meditationsspezialisierung"] = {
468762,
},
["Hybrid - Heilung/Schadenszauber 55/19"] = {
468764,
},
["Erinnerung an Gri'lek"] = {
468774,
},
["Erinnerung an Hazza'rah"] = {
468775,
},
["Erinnerung an Renataki"] = {
468776,
},
["Erinnerung an Wushoolay"] = {
468777,
},
["Helden der Gurubashi beschwören"] = {
468778,
},
["Aufziehender Sturm"] = {
468781,
},
["Tim's Test Aoe Spell"] = {
468783,
},
["Schatten- und Arkanschaden erhöhen 34"] = {
468785,
},
["Wildes Zermalmen"] = {
468823,
},
["Seele des Unheils herstellen"] = {
468850,
},
["Seele der Leere herstellen"] = {
468851,
},
["Seele der Betörung herstellen"] = {
468852,
},
["Seele des Verzehrens herstellen"] = {
468854,
},
["Xirath - Quest voranschreiten"] = {
468919,
},
["Windtreffer"] = {
468971,
},
["Gefesselt"] = {
468999,
},
["<DNT> Senna's Test Spell"] = {
469005,
},
["Verlassenen Leerwandler beschwören"] = {
469009,
},
["Suzerains Zorn"] = {
469025,
},
["(DNT) Cosmetic Chains - Bear"] = {
469047,
},
["Bärthold beschwören"] = {
469049,
469266,
},
["Teufelshund beschwören"] = {
469053,
},
["Teufelsportal erschaffen"] = {
469075,
},
["Verdorbenes Blut initialisieren"] = {
469077,
},
["Katzarina beschwören"] = {
469106,
},
["Anne Tenne beschwören"] = {
469107,
},
["(DNT) Cosmetic Chains - Tiger"] = {
469112,
},
["(DNT) Cosmetic Chains - Silithid"] = {
469113,
},
["Hybrid - Heilung/Schadenszauber 68/23"] = {
469133,
},
["Wahrheitsbringer Hybrid - Heilung/Schadenszauber 144/77"] = {
469138,
},
["Wanderfalke"] = {
471487,
},
["Rasante Schläge"] = {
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
["Portal nach Alt-Andorhal"] = {
469162,
469593,
471150,
},
["Ihr seid ein Ghul!"] = {
469166,
},
["Unauffällig verhalten"] = {
469182,
},
["Hybrid - Heilung/Schadenszauber 42/22"] = {
469223,
},
["Teuflische Kräftigung"] = {
469230,
},
["Von Eis geschützt"] = {
469239,
},
["Gobmogrifiziert"] = {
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
["Hybrid - Heilung/Schadenszauber 84/28"] = {
469410,
},
["Hybrid - Heilung/Schadenszauber 70/24"] = {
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
["Hybrid - Heilung/Schadenszauber 48/16"] = {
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
["Hybrid - Heilung/Schadenszauber 90/30"] = {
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
["Große Unsichtbarkeit entdecken"] = {
469668,
},
["Vernichtung von Azgaloth"] = {
469670,
},
["Aeonas rufen"] = {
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
["Totem der wütenden Stürme"] = {
470082,
},
["Sättigung"] = {
470085,
1243845,
},
["Loa Summon"] = {
470101,
},
["Totem des Sturms und Feuers"] = {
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
["Totem der leitenden Ströme"] = {
470272,
},
["Buchband des Zorns"] = {
470271,
},
["Dämonische Ägide"] = {
1235316,
},
["[DNT] Effect"] = {
470338,
470455,
},
["Erhöhter Zauberschaden"] = {
470361,
},
["Verbesserte Heilkraft"] = {
470367,
},
["Portaleffekt: Stormwind"] = {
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
["Bindender Schatten"] = {
1223456,
},
["[DNT] Dummy Aura Warrior"] = {
470500,
},
["Netherstoß"] = {
470535,
1222207,
},
["Blitzschlag aus dem Himmel (VFX)"] = {
470614,
},
["Quest beenden"] = {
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
["Zielverfolgung beenden"] = {
472674,
},
["Schatzskarabäus zurückziehen"] = {
472686,
},
["Flieht!"] = {
472692,
},
["Rückzugsfanfare"] = {
472709,
},
["Schatzskarabäus - Erschaffen"] = {
472717,
},
["[DNT] Teleport to BWL GY"] = {
472900,
},
["Horn der Dämmerung"] = {
473387,
},
["Macht von Blackrock"] = {
473441,
},
["Geläutertes Feuerwasser"] = {
473469,
},
["Träume von Zandalar"] = {
473476,
},
["Lasso"] = {
473568,
473570,
},
["Kampftraining"] = {
473698,
},
["Hellgrüne Qirajipanzerdrohne beschwören"] = {
473848,
473853,
473855,
},
["Goldener Untergang"] = {
473849,
},
["Dunkelblaue Qirajipanzerdrohne beschwören"] = {
473858,
473859,
473860,
},
["Hellblaue Qirajipanzerdrohne beschwören"] = {
473869,
473870,
473871,
},
["Orangene Qirajipanzerdrohne beschwören"] = {
473874,
473875,
473877,
},
["Zwielichtqirajipanzerdrohne beschwören"] = {
473882,
473886,
473887,
},
["Wirre Gedanken"] = {
474146,
},
["Propheten der Qiraji"] = {
474210,
},
["Donner"] = {
474564,
},
["Hybrid - Heilung/Schadenszauber 144/47"] = {
474727,
},
["S03 - Gegenstand - TAQ - Druide - Wiederherstellung, Bonus für 2 Teile"] = {
1213159,
},
["S03 - Gegenstand - TAQ - Druide - Wiederherstellung, Bonus für 4 Teile"] = {
1213160,
},
["Genesis"] = {
1223081,
},
["S03 - Gegenstand - TAQ - Druide - Gleichgewicht, Bonus für 2 Teile"] = {
1213164,
},
["S03 - Gegenstand - TAQ - Druide - Gleichgewicht, Bonus für 4 Teile"] = {
1213167,
},
["S03 - Gegenstand - TAQ - Druide - Wildheit, Bonus für 2 Teile"] = {
1213171,
},
["Todesaura"] = {
1213172,
},
["S03 - Gegenstand - TAQ - Druide - Wildheit, Bonus für 4 Teile"] = {
1213174,
},
["Mit Klauen und Zähnen"] = {
1213176,
1213177,
},
["S03 - Gegenstand - TAQ - Druide - Wächter, Bonus für 2 Teile"] = {
1213188,
},
["Tierischer Furor"] = {
1213190,
},
["S03 - Gegenstand - TAQ - Druide - Wächter, Bonus für 4 Teile"] = {
1213196,
},
["S03 - Gegenstand - RAQ - Druide - Wildheit, Bonus für 3 Teile"] = {
1213201,
},
["Entschlossenheit der Schlachtwache"] = {
1213240,
},
["S03 - Gegenstand - TAQ - Jäger - Fernkampf, Bonus für 4 Teile"] = {
1213246,
},
["Fluch der Verzweiflung"] = {
1213254,
1213255,
},
["Fluch des Verfalls"] = {
1213257,
},
["Fluch des Wahnsinns"] = {
1213260,
1213261,
1213263,
},
["Expertise erhöht 1"] = {
1213288,
},
["Expertise erhöht 2"] = {
1213289,
1234042,
1234807,
},
["Expertise erhöht 3"] = {
1213290,
},
["S03 - Gegenstand - TAQ - Jäger - Distanzkampf, Bonus für 2 Teile"] = {
1213306,
},
["S03 - Gegenstand - TAQ - Jäger - Nahkampf, Bonus für 2 Teile"] = {
1213307,
},
["S03 - Gegenstand - TAQ - Jäger - Nahkampf, Bonus für 4 Teile"] = {
1213309,
},
["S03 - Gegenstand - RAQ - Jäger - Tierherrschaft, Bonus für 3 Teile"] = {
1213310,
},
["S03 - Gegenstand - TAQ - Magier - Arkan, Bonus für 2 Teile"] = {
1213312,
},
["S03 - Gegenstand - TAQ - Magier - Arkan, Bonus für 4 Teile"] = {
1213314,
},
["S03 - Gegenstand - TAQ - Magier - Feuer, Bonus für 2 Teile"] = {
1213318,
},
["S03 - Gegenstand - TAQ - Magier - Feuer, Bonus für 4 Teile"] = {
1213319,
},
["S03 - Gegenstand - RAQ - Magier - Feuer, Bonus für 3 Teile"] = {
1213321,
},
["Temp MC test"] = {
1213342,
},
["S03 - Gegenstand - TAQ - Paladin - Heilig, Bonus für 2 Teile"] = {
1213349,
},
["S03 - Gegenstand - TAQ - Paladin - Heilig, Bonus für 4 Teile"] = {
1213353,
},
["Test MC"] = {
1213362,
},
["Verwitterter Hieb"] = {
1213381,
},
["Verwitterter Schuss"] = {
1213393,
},
["S03 - Gegenstand - TAQ - Paladin - Vergeltung, Bonus für 2 Teile"] = {
1213397,
},
["Verwitterter Zauber"] = {
1214225,
1214239,
1214244,
1214245,
},
["Verwitterte Heilung"] = {
1214220,
},
["S03 - Gegenstand - TAQ - Paladin - Vergeltung, Bonus für 4 Teile"] = {
1213406,
},
["Verwitterte Expertise"] = {
1214218,
},
["S03 - Gegenstand - TAQ - Paladin - Schutz, Bonus für 2 Teile"] = {
1213410,
},
["S03 - Gegenstand - TAQ - Paladin - Schutz, Bonus für 4 Teile"] = {
1213413,
},
["Schutz der Rechtschaffenheit"] = {
1213461,
},
["S03 - Gegenstand - RAQ - Paladin - Vergeltung, Bonus für 3 Teile"] = {
1213467,
},
["Lebendige Werte"] = {
1213613,
},
["S03 - Gegenstand - TAQ - Priester - Heiler, Bonus für 2 Teile"] = {
1213624,
},
["S03 - Gegenstand - TAQ - Priester - Heiler, Bonus für 4 Teile"] = {
1213631,
},
["S03 - Gegenstand - TAQ - Priester - Schatten, Bonus für 2 Teile"] = {
1213675,
},
["S03 - Gegenstand - TAQ - Priester - Schatten, Bonus für 4 Teile"] = {
1213705,
},
["S03 - Gegenstand - RAQ - Priester - Schatten, Bonus für 3 Teile"] = {
1213708,
},
["S03 - Gegenstand - TAQ - Schurke - Tank, Bonus für 2 Teile"] = {
1213713,
1213754,
},
["S03 - Gegenstand - TAQ - Schurke - Schaden, Bonus für 4 Teile"] = {
1213714,
},
["Lichtsäule"] = {
1213725,
},
["S03 - Gegenstand - TAQ - Schurke - Tank, Bonus für 4 Teile"] = {
1213759,
},
["Blutbarriere"] = {
1213761,
1213762,
},
["S03 - Gegenstand - RAQ - Schurke - Schaden, Bonus für 3 Teile"] = {
1213763,
},
["S03 - Gegenstand - TAQ - Schamane - Wiederherstellung, Bonus für 2 Teile"] = {
1213810,
},
["Zauberschaden erhöhen 10"] = {
1213830,
},
["S03 - Gegenstand - TAQ - Schamane - Wiederherstellung, Bonus für 4 Teile"] = {
1213894,
},
["S03 - Gegenstand - TAQ - Schamane - Elementar, Bonus für 2 Teile"] = {
1213900,
},
["S03 - Gegenstand - TAQ - Schamane - Elementar, Bonus für 4 Teile"] = {
1213902,
},
["S03 - Gegenstand - TAQ - Schamane - Verstärkung, Bonus für 2 Teile"] = {
1213910,
},
["S03 - Gegenstand - TAQ - Schamane - Verstärkung, Bonus für 4 Teile"] = {
1213918,
},
["S03 - Gegenstand - TAQ - Schamane - Tank, Bonus für 2 Teile"] = {
1213930,
},
["Sturmgefestigt"] = {
1213934,
},
["S03 - Gegenstand - TAQ - Schamane - Tank, Bonus für 4 Teile"] = {
1213937,
},
["S03 - Gegenstand - RAQ - Schamane - Elementar, Bonus für 3 Teile"] = {
1213957,
},
["Wiederaufladen"] = {
1213968,
},
["Säureausdünstungen"] = {
1214050,
},
["Säureblitz"] = {
1214055,
},
["Unerschütterliche Aura"] = {
1214070,
},
["S03 - Gegenstand - TAQ - Hexenmeister - Schaden, Bonus für 2 Teile"] = {
1214085,
},
["S03 - Gegenstand - TAQ - Hexenmeister - Schaden, Bonus für 4 Teile"] = {
1214087,
},
["Höllenmeister"] = {
1214088,
},
["S03 - Gegenstand - TAQ - Hexenmeister - Tank, Bonus für 2 Teile"] = {
1214091,
},
["S03 - Gegenstand - TAQ - Hexenmeister - Tank, Bonus für 4 Teile"] = {
1214095,
},
["Divergierende Blitze"] = {
1214136,
},
["S03 - Gegenstand - RAQ - Hexenmeister - Tank, Bonus für 3 Teile"] = {
1214151,
},
["Grassierender Schmerz"] = {
1214156,
},
["S03 - Gegenstand - TAQ - Krieger - Schaden, Bonus für 2 Teile"] = {
1214159,
},
["S03 - Gegenstand - TAQ - Krieger - Tank, Bonus für 2 Teile"] = {
1214160,
},
["S03 - Gegenstand - TAQ - Krieger - Tank, Bonus für 4 Teile"] = {
1214162,
},
["S03 - Gegenstand - TAQ - Krieger - Schaden, Bonus für 4 Teile"] = {
1214163,
},
["S03 - Gegenstand - RAQ - Krieger - Tank, Bonus für 3 Teile"] = {
1214165,
},
["Blutrünstig"] = {
1214166,
},
["Okkultes Gift II"] = {
1214168,
},
["Hybrid - Heilung/Schadenszauber 189/63"] = {
1214204,
},
["Totem des Lebens"] = {
1214294,
},
["Hybrid - Heilung/Schadenszauber 2/1"] = {
1214389,
},
["Hybrid - Heilung/Schadenszauber 4/2"] = {
1214390,
},
["Hybrid - Heilung/Schadenszauber 7/3"] = {
1214391,
},
["Hybrid - Heilung/Schadenszauber 9/3"] = {
1214392,
},
["Hybrid - Heilung/Schadenszauber 11/4"] = {
1214393,
},
["Hybrid - Heilung/Schadenszauber 13/5"] = {
1214394,
},
["Hybrid - Heilung/Schadenszauber 18/6"] = {
1214395,
},
["Hybrid - Heilung/Schadenszauber 20/7"] = {
1214397,
},
["Hybrid - Heilung/Schadenszauber 24/8"] = {
1214398,
},
["Hybrid - Heilung/Schadenszauber 57/19"] = {
1214399,
},
["Hybrid - Heilung/Schadenszauber 73/25"] = {
1214400,
},
["Hybrid - Heilung/Schadenszauber 79/27"] = {
1214402,
},
["Hybrid - Heilung/Schadenszauber 81/27"] = {
1214403,
},
["Hybrid - Heilung/Schadenszauber 86/29"] = {
1214405,
},
["Hybrid - Heilung/Schadenszauber 88/30"] = {
1214406,
},
["Hybrid - Heilung/Schadenszauber 92/31"] = {
1214407,
},
["Hybrid - Heilung/Schadenszauber 95/32"] = {
1214408,
},
["Hybrid - Heilung/Schadenszauber 97/32"] = {
1214409,
},
["Hybrid - Heilung/Schadenszauber 99/33"] = {
1214410,
},
["Hybrid - Heilung/Schadenszauber 101/34"] = {
1214411,
},
["Hybrid - Heilung/Schadenszauber 103/35"] = {
1214413,
},
["Hybrid - Heilung/Schadenszauber 106/35"] = {
1214416,
},
["Hybrid - Heilung/Schadenszauber 108/36"] = {
1214417,
},
["Hybrid - Heilung/Schadenszauber 110/37"] = {
1214418,
},
["Hybrid - Heilung/Schadenszauber 161/54"] = {
1214421,
},
["Hybrid - Heilung/Schadenszauber 153/51"] = {
1214422,
},
["Hybrid - Heilung/Schadenszauber 136/45"] = {
1214427,
},
["Hybrid - Heilung/Schadenszauber 120/40"] = {
1214428,
},
["Hybrid - Heilung/Schadenszauber 112/37"] = {
1214432,
},
["Geistschutz"] = {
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
["Waffenschaden 02"] = {
1214917,
},
["Waffenschaden 01"] = {
1214918,
},
["Heiligschaden erhöhen 59"] = {
1214955,
},
["[DNT] Modify Health & Damage"] = {
1214958,
},
["[DNT] Curse of Decay"] = {
1215061,
},
["Hybrid - Heilung/Schadenszauber 76/26"] = {
1215198,
},
["Verwitterte Pyromantie"] = {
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
["Gesundheit teilen"] = {
1215554,
1215555,
1215557,
1215558,
1215559,
},
["[DNT] Player Death"] = {
1215578,
1216359,
},
["Hyjal betreten"] = {
1215866,
1215978,
},
["Hyjal verlassen"] = {
1215867,
1215980,
},
["Dämonische Essenz eingefangen"] = {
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
["Leitender Fackelschein"] = {
1216928,
1217185,
1223311,
1223997,
},
["Drückende Finsternis"] = {
1216932,
1220972,
1220976,
},
["Hybrid - Heilung/Schadenszauber 44/24"] = {
1216971,
},
["Im Licht"] = {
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
["Makellose gelbe Qirajipanzerdrohne beschwören"] = {
1217142,
1217143,
1217144,
},
["Makellose grüne Qirajipanzerdrohne beschwören"] = {
1217146,
1217147,
1217148,
},
["Makellose blaue Qirajipanzerdrohne beschwören"] = {
1217150,
1217151,
1217152,
},
["Makellose rote Qirajipanzerdrohne beschwören"] = {
1217154,
1217155,
1217156,
},
["Verbündeten der Holzschlundfeste beschwören"] = {
1217161,
1217164,
},
["Verbündete verschwinden lassen"] = {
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
["Teuflische Durchdringung, visuell"] = {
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
["Unkontrollierbare Lohe"] = {
1217715,
},
["Sengender Fackelschein"] = {
1217724,
},
["(DNT) Spawn Brilliant Torch"] = {
1217733,
},
["Verkohlte Haut"] = {
1217844,
},
["(DNT) Cancel Kharon Auras"] = {
1217847,
},
["(DNT) Charred Skin Periodic"] = {
1217848,
},
["Nebel des Krieges für Objekte ein/aus"] = {
1217852,
},
["Exkommunikation"] = {
1217927,
},
["Portal nach Ironforge"] = {
1217948,
},
["Portal nach Darnassus"] = {
1217949,
},
["Portal nach Undercity"] = {
1217950,
1330429,
},
["Portal nach Orgrimmar"] = {
1217951,
1330430,
},
["Furchtbare Fratze"] = {
1217952,
},
["Verblassende Hoffnung"] = {
1217959,
},
["(DNT) Remove Fading Hope"] = {
1217962,
},
["Beerdigen"] = {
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
["Grenzenlose Herrschaft"] = {
1218089,
},
["Ruhe"] = {
1218092,
},
["Stöße aus der Finsternis"] = {
1218154,
},
["(DNT) Bonus Bar Test"] = {
1218184,
},
["Abscheulicher Befall"] = {
1218198,
},
["(DNT) Summon Egg"] = {
1218209,
},
["(DNT) Force Cast Egg Summon"] = {
1218210,
},
["Unterworfene Spinner"] = {
1218216,
1218988,
},
["Autorität der Eisigen Weiten"] = {
1218232,
1218271,
1218275,
1218276,
1218283,
1224428,
},
["Gesichert und am Laden"] = {
1218285,
},
["Haltbarkeitsreparatur (PT)"] = {
1218309,
},
["Vergletscherung"] = {
1218352,
},
["Schwenken"] = {
1221075,
},
["Brennende Leitung beschwören"] = {
1218415,
},
["S03 - Gegenstand - Naxxramas - Druide - Wiederherstellung, Bonus für 2 Teile"] = {
1218423,
},
["S03 - Gegenstand - Naxxramas - Druide - Wiederherstellung, Bonus für 4 Teile"] = {
1218427,
},
["S03 - Gegenstand - Naxxramas - Druide - Wiederherstellung, Bonus für 6 Teile"] = {
1218429,
},
["S03 - Gegenstand - Naxxramas - Druide - Gleichgewicht, Bonus für 2 Teile"] = {
1218443,
},
["S03 - Gegenstand - Naxxramas - Druide - Gleichgewicht, Bonus für 4 Teile"] = {
1218444,
},
["S03 - Gegenstand - Naxxramas - Druide - Gleichgewicht, Bonus für 6 Teile"] = {
1218445,
},
["S03 - Gegenstand - Naxxramas - Druide - Wildheit, Bonus für 2 Teile"] = {
1218476,
},
["S03 - Gegenstand - Naxxramas - Druide - Wildheit, Bonus für 4 Teile"] = {
1218477,
},
["S03 - Gegenstand - Naxxramas - Druide - Wildheit, Bonus für 6 Teile"] = {
1218478,
},
["S03 - Gegenstand - Naxxramas - Druide - Wächter, Bonus für 2 Teile"] = {
1218482,
},
["S03 - Gegenstand - Naxxramas - Druide - Wächter, Bonus für 4 Teile"] = {
1218507,
},
["S03 - Gegenstand - Naxxramas - Druide - Wächter, Bonus für 6 Teile"] = {
1218509,
},
["S03 - Gegenstand - Naxxramas - Jäger - Distanzkampf, Bonus für 4 Teile"] = {
1218514,
},
["S03 - Gegenstand - Naxxramas - Jäger - Distanzkampf, Bonus für 2 Teile"] = {
1218515,
},
["[DNT] S03 - AQ Big - Tracking Message"] = {
1218569,
},
["Kritisch zielen"] = {
1218574,
},
["S03 - Gegenstand - Naxxramas - Jäger - Distanzkampf, Bonus für 6 Teile"] = {
1218575,
},
["[DNT] S03 - AQ Small - Trial Tracking Message"] = {
1218577,
},
["S03 - Gegenstand - Naxxramas - Jäger - Nahkampf, Bonus für 2 Teile"] = {
1218582,
},
["S03 - Gegenstand - Naxxramas - Jäger - Nahkampf, Bonus für 4 Teile"] = {
1218583,
},
["S03 - Gegenstand - Naxxramas - Jäger - Nahkampf, Bonus für 6 Teile"] = {
1218589,
},
["S03 - Gegenstand - Naxxramas - Magier - Arkan, Bonus für 2 Teile"] = {
1218592,
},
["S03 - Gegenstand - Naxxramas - Magier - Arkan, Bonus für 4 Teile"] = {
1218693,
},
["Übertaktet"] = {
1218695,
},
["S03 - Gegenstand - Naxxramas - Magier - Arkan, Bonus für 6 Teile"] = {
1218697,
},
["S03 - Gegenstand - Naxxramas - Magier - Schaden, Bonus für 4 Teile"] = {
1218700,
},
["Rufer"] = {
1218701,
},
["S03 - Item - Naxxramas - Mage - Damage 2P Bonus"] = {
1218993,
},
["S03 - Gegenstand - Naxxramas - Magier - Schaden, Bonus für 6 Teile"] = {
1218995,
},
["S03 - Gegenstand - Naxxramas - Paladin - Heilig, Bonus für 2 Teile"] = {
1219010,
},
["Schleichende Dunkelheit"] = {
1219020,
1264366,
},
["Spinnersprung"] = {
1219021,
1219038,
},
["Leiche pulverisieren"] = {
1219057,
},
["Marschbefehle"] = {
1219058,
1219060,
1219108,
},
["S03 - Gegenstand - Naxxramas - Paladin - Heilig, Bonus für 4 Teile"] = {
1219059,
},
["Pulverisiert"] = {
1219066,
},
["Auftrag abgeschlossen!"] = {
1219072,
},
["Kharons Erlass"] = {
1219073,
},
["Gebt mir ein paar Runden!"] = {
1219085,
},
["Strangulieren"] = {
1219090,
},
["Todesgriff"] = {
1219093,
1219110,
1219111,
},
["S03 - Gegenstand - Naxxramas - Paladin - Heilig, Bonus für 6 Teile"] = {
1219098,
},
["Fungusverderbnis"] = {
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
["Anstachelnde Sporen"] = {
1219150,
},
["Einäschern"] = {
1219176,
1219178,
1231281,
},
["S03 - Gegenstand - Naxxramas - Paladin - Vergeltung, Bonus für 2 Teile"] = {
1219189,
},
["S03 - Gegenstand - Naxxramas - Paladin - Vergeltung, Bonus für 4 Teile"] = {
1219191,
},
["S03 - Gegenstand - Naxxramas - Paladin - Vergeltung, Bonus für 6 Teile"] = {
1219193,
},
["S03 - Gegenstand - Naxxramas - Paladin - Schutz, Bonus für 2 Teile"] = {
1219205,
},
["S03 - Gegenstand - Naxxramas - Paladin - Schutz, Bonus für 4 Teile"] = {
1219225,
},
["S03 - Gegenstand - Naxxramas - Paladin - Schutz, Bonus für 6 Teile"] = {
1219226,
},
["S03 - Gegenstand - Naxxramas - Priester - Heiler, Bonus für 2 Teile"] = {
1219230,
},
["Gedankenauge"] = {
1219232,
},
["S03 - Gegenstand - Naxxramas - Priester - Heiler, Bonus für 4 Teile"] = {
1219233,
},
["S03 - Gegenstand - Naxxramas - Priester - Heiler, Bonus für 6 Teile"] = {
1219238,
},
["S03 - Gegenstand - Naxxramas - Priester - Schatten, Bonus für 2 Teile"] = {
1219242,
},
["S03 - Gegenstand - Naxxramas - Priester - Schatten, Bonus für 4 Teile"] = {
1219244,
},
["S03 - Gegenstand - Naxxramas - Priester - Schatten, Bonus für 6 Teile"] = {
1219250,
},
["S03 - Gegenstand - Naxxramas - Schurke - Schaden, Bonus für 2 Teile"] = {
1219260,
},
["Nahrung durch Schmerz"] = {
1219261,
},
["Priest Racial Ability RAQ"] = {
1219274,
},
["S03 - Gegenstand - Naxxramas - Schurke - Schaden, Bonus für 4 Teile"] = {
1219286,
},
["Der Nervenkitzel"] = {
1219288,
},
["S03 - Gegenstand - Naxxramas - Schurke - Schaden, Bonus für 6 Teile"] = {
1219293,
},
["(DNT) Sapphiron Ice Floor"] = {
1219325,
},
["Gefrorener Boden"] = {
1219338,
},
["Unbekanntes Trugbild"] = {
1219342,
},
["S03 - Gegenstand - Naxxramas - Schurke - Tank, Bonus für 2 Teile"] = {
1219356,
},
["S03 - Gegenstand - Naxxramas - Schurke - Tank, Bonus für 4 Teile"] = {
1219358,
},
["S03 - Gegenstand - Naxxramas - Schurke - Tank, Bonus für 6 Teile"] = {
1219359,
},
["S03 - Gegenstand - Naxxramas - Schamane - Wiederherstellung, Bonus für 2 Teile"] = {
1219361,
},
["(DNT) Summon Ice Floor Stalker"] = {
1219362,
},
["(DNT) Summon Frost Stalker"] = {
1219363,
},
["S03 - Gegenstand - Naxxramas - Schamane - Wiederherstellung, Bonus für 4 Teile"] = {
1219364,
},
["S03 - Gegenstand - Naxxramas - Schamane - Wiederherstellung, Bonus für 6 Teile"] = {
1219365,
},
["S03 - Gegenstand - Naxxramas - Schamane - Elementar, Bonus für 2 Teile"] = {
1219367,
},
["S03 - Gegenstand - Naxxramas - Schamane - Elementar, Bonus für 4 Teile"] = {
1219368,
},
["S03 - Gegenstand - Naxxramas - Schamane - Elementar, Bonus für 6 Teile"] = {
1219369,
},
["S03 - Gegenstand - Naxxramas - Schamane - Verstärkung, Bonus für 2 Teile"] = {
1219373,
1238149,
},
["S03 - Gegenstand - Naxxramas - Schamane - Verstärkung, Bonus für 4 Teile"] = {
1219374,
},
["S03 - Gegenstand - Naxxramas - Schamane - Verstärkung, Bonus für 6 Teile"] = {
1219376,
},
["S03 - Gegenstand - Naxxramas - Schamane - Tank, Bonus für 2 Teile"] = {
1219382,
},
["[DNT] Fiery Spawn"] = {
1219403,
},
["S03 - Gegenstand - Naxxramas - Schamane - Tank, Bonus für 4 Teile"] = {
1219413,
},
["S03 - Gegenstand - Naxxramas - Schamane - Tank, Bonus für 6 Teile"] = {
1219414,
},
["S03 - Gegenstand - Naxxramas - Hexenmeister - Schaden, Bonus für 2 Teile"] = {
1219421,
},
["S03 - Gegenstand - Naxxramas - Hexenmeister - Schaden, Bonus für 4 Teile"] = {
1219423,
},
["S03 - Gegenstand - Naxxramas - Hexenmeister - Schaden, Bonus für 6 Teile"] = {
1219462,
},
["S03 - Gegenstand - Naxxramas - Hexenmeister - Tank, Bonus für 2 Teile"] = {
1219474,
},
["S03 - Gegenstand - Naxxramas - Hexenmeister - Tank, Bonus für 4 Teile"] = {
1219476,
},
["S03 - Gegenstand - Naxxramas - Hexenmeister - Tank, Bonus für 6 Teile"] = {
1219479,
},
["S03 - Gegenstand - Naxxramas - Krieger - Schaden, Bonus für 2 Teile"] = {
1219481,
},
["S03 - Gegenstand - Naxxramas - Krieger - Schaden, Bonus für 4 Teile"] = {
1219483,
},
["S03 - Gegenstand - Naxxramas - Krieger - Schaden, Bonus für 6 Teile"] = {
1219486,
},
["Halanox beschwören"] = {
1219487,
},
["S03 - Gegenstand - Naxxramas - Krieger - Schutz, Bonus für 2 Teile"] = {
1219540,
},
["S03 - Gegenstand - Naxxramas - Krieger - Schutz, Bonus für 4 Teile"] = {
1219543,
},
["S03 - Gegenstand - Naxxramas - Krieger - Schutz, Bonus für 6 Teile"] = {
1219544,
},
["Verbündete verschwinden lassen aufheben"] = {
1219623,
},
["Ausrutschen"] = {
1219682,
},
["Eiszeitliches Schmettern"] = {
1219728,
1219729,
1219732,
},
["Seele des Taktikers"] = {
1219956,
1219957,
},
["Seele des Kriegsveteranen"] = {
1219958,
1219959,
},
["Seele des Kampfvoraussehers"] = {
1219960,
1219961,
},
["Seele des Blutsuchers"] = {
1219962,
1219963,
},
["Seele des Titanischen"] = {
1219964,
1219965,
},
["Seele des Zerstörers"] = {
1219966,
1219967,
},
["Seele des Todesgebundenen"] = {
1219968,
1219969,
},
["Seele des Bluters"] = {
1219970,
1219971,
},
["Seele des makellosen Blockers"] = {
1219972,
1219973,
1220180,
1220181,
},
["Seele des Wilden"] = {
1219974,
1219975,
1220301,
1220302,
},
["Seele der Feindseligkeit"] = {
1219976,
1219977,
},
["Seele des Parierenden"] = {
1219978,
1219979,
},
["Seele des Rächers"] = {
1219980,
1219981,
},
["Seele des Unermüdlichen"] = {
1219982,
1219983,
},
["Seele des Donnerbringers"] = {
1219984,
1219985,
},
["Seele der Schildwache"] = {
1219986,
1219987,
},
["[DNT] Torch Bearer Tracker"] = {
1219761,
},
["Seele des Rechtsauslegers"] = {
1219988,
1219989,
},
["Seele des Gladiators"] = {
1219990,
1219991,
},
["Seele des Nachbebens"] = {
1219992,
1219993,
},
["Seele des Vermeidenden"] = {
1219994,
1219995,
},
["Seele des Toxikologen"] = {
1219996,
1219997,
},
["Seele des Scharfrichters"] = {
1219998,
1219999,
},
["Seele des Opportunisten"] = {
1220000,
1220001,
},
["Seele des Schlächters"] = {
1220002,
1220003,
},
["Seele des Phantoms"] = {
1220004,
1220005,
},
["Seele des Halunken"] = {
1220006,
1220007,
},
["Seele des Abenteuerlustigen"] = {
1220008,
1220009,
},
["Seele des Messerkenners"] = {
1220010,
1220011,
},
["Seele des Pirschers"] = {
1220012,
1220013,
},
["Seele des Effizienten"] = {
1220014,
1220015,
},
["Seele des Messerjongleurs"] = {
1220016,
1220017,
},
["Seele des Schattenmeisters"] = {
1220018,
1220019,
},
["Seele des Akrobaten"] = {
1220020,
1220021,
},
["Seele des protzigen Prüglers"] = {
1220022,
1220024,
},
["Seele des schwarzen Gurts"] = {
1220023,
1220025,
},
["Seele des Fechters"] = {
1220026,
1220027,
},
["Seele des Säbelrasslers"] = {
1220028,
1220029,
},
["Seele des Blutrünstigen"] = {
1220030,
1220031,
},
["Seele des Transfusionisten"] = {
1220032,
1220033,
},
["Seele des Verfeinerten"] = {
1220034,
1220036,
1220108,
1220109,
1220198,
1220199,
1220264,
1220265,
},
["Seele des Dezimierers"] = {
1220035,
1220037,
},
["Seele des Fäulnisbringers"] = {
1220038,
1220039,
},
["Seele des Böswilligen"] = {
1220040,
1220041,
},
["Seele des Schattenbeschwörers"] = {
1220042,
1220043,
},
["Seele des Chaosherolds"] = {
1220044,
1220045,
},
["Seele des Brandstifters"] = {
1220046,
1220047,
},
["Seele des infernalen Schäfers"] = {
1220048,
1220049,
},
["Seele des Dämonenfürsten"] = {
1220050,
1220051,
},
["Seele des dämonischen Exorzisten"] = {
1220052,
1220053,
},
["Seelen des Leidenden"] = {
1220054,
1220055,
},
["Seele des Flammengespensts"] = {
1220056,
1220057,
},
["Seele des Fleischverzehrers"] = {
1220058,
1220059,
},
["Seele des Abyssals"] = {
1220060,
1220061,
},
["Seele des Leerengeborenen"] = {
1220062,
1220063,
},
["Seele der Umbralklinge"] = {
1220064,
1220065,
},
["Seele des Ritualisten"] = {
1220066,
1220067,
},
["Seele des Schmerzverbreiters"] = {
1220068,
1220069,
},
["Seele des Irreführers"] = {
1220070,
1220071,
},
["Seele des Beutesuchers"] = {
1220072,
1220073,
},
["Seele des Scharfschützen"] = {
1220074,
1220075,
},
["Seele des Gefahrenplünderers"] = {
1220076,
1220077,
},
["Seele des Wechslers"] = {
1220078,
1220079,
},
["Seele des Toxinologen"] = {
1220080,
1220081,
},
["Seele des Kopfgeldjägers"] = {
1220082,
1220083,
},
["Seele des Trickschützen"] = {
1220084,
1220085,
},
["Seele des Tierpflegers"] = {
1220086,
1220087,
},
["Seele des Hundemeisters"] = {
1220088,
1220089,
},
["Seele des Alphazähmers"] = {
1220090,
1220091,
},
["Seele des Waidmanns"] = {
1220092,
1220093,
},
["Seele des Vergelters"] = {
1220094,
1220095,
},
["Seele des Widerhalls"] = {
1220096,
1220097,
},
["Seele des tödlichen Peitschers"] = {
1220098,
1220099,
},
["Seele des Kinetikers"] = {
1220100,
1220101,
},
["Seele des Strategen"] = {
1220102,
1220103,
},
["Seele des Totschlägers"] = {
1220104,
1220105,
},
["Seele des beschleunigten Heilers"] = {
1220106,
1220107,
},
["Seele des Zelebranten"] = {
1220110,
1220111,
},
["Seele des Treuen"] = {
1220112,
1220113,
},
["Seele des Glücklichen"] = {
1220114,
1220115,
},
["Seele des Resonanten"] = {
1220116,
1220117,
},
["Seele des Verehrers"] = {
1220118,
1220119,
},
["Seele des Erzbischofs"] = {
1220120,
1220121,
},
["Seele des Bußfertigen"] = {
1220122,
1220123,
},
["Seele des Seelenwächters"] = {
1220124,
1220125,
},
["Seele des Zwielichtwandlers"] = {
1220126,
1220127,
},
["Seele des Gedankenstörers"] = {
1220128,
1220129,
},
["Seele des Todesboten"] = {
1220130,
1220131,
},
["Seele des Willensquells"] = {
1220132,
1220133,
},
["Seele des Zeloten"] = {
1220134,
1220135,
},
["Seele des unnachgiebigen Schänders"] = {
1220136,
1220137,
},
["Seele des Verächters"] = {
1220138,
1220139,
},
["Seele des Seuchenbringers"] = {
1220140,
1220141,
},
["Seele des Nachhallenden"] = {
1220142,
1220143,
},
["Seele des Chronoheilers"] = {
1220144,
1220145,
},
["Seele des Temporalverlangens"] = {
1220146,
1220147,
},
["Seele des Präkognitiven"] = {
1220148,
1220149,
},
["Seele des Arkanisten"] = {
1220150,
1220151,
},
["Seele des ewigen Hüters"] = {
1220152,
1220153,
},
["Seele des Zauberbinders"] = {
1220154,
1220155,
},
["Seele des Schutzformers"] = {
1220156,
1220157,
},
["Seele der Klauen des Winters"] = {
1220158,
1220159,
},
["Seele des Kryomanten"] = {
1220160,
1220161,
},
["Seele des Rufers"] = {
1220162,
1220163,
},
["Seele des Elementaristen"] = {
1220164,
1220165,
},
["Seele des magischen Rüstungsschmieds"] = {
1220166,
1220167,
},
["Seele des Zündlers"] = {
1220168,
1220169,
},
["Seele der feurigen Konvergenz"] = {
1220170,
1220171,
},
["Seele der immerwährenden Flamme"] = {
1220172,
1220173,
},
["Seele des Pyromanen"] = {
1220174,
1220175,
},
["Seele des Entzünders"] = {
1220176,
1220177,
},
["Seele des Facklers"] = {
1220178,
1220179,
},
["Seele des Lichthüters"] = {
1220182,
1220183,
},
["Seele des strahlenden Verteidigers"] = {
1220184,
1220185,
},
["Seele des Schildträgers"] = {
1220186,
1220187,
},
["Seele der Bastion"] = {
1220188,
1220189,
},
["Seele des Abrechners"] = {
1220190,
1220191,
},
["Seele des Gepanzerten"] = {
1220192,
1220193,
},
["Seele des Behüters"] = {
1220194,
1220195,
},
["Seele des Friedensbewahrers"] = {
1220196,
1220197,
},
["Seele des Exemplars"] = {
1220200,
1220201,
},
["Seele des Inquisitors"] = {
1220202,
1220203,
},
["Seele des Überlegenen"] = {
1220204,
1220205,
},
["Seele des Dominus"] = {
1220206,
1220207,
},
["Seele des Verteidigers"] = {
1220208,
1220209,
},
["Seele des Altruisten"] = {
1220210,
1220211,
},
["Seele des Richters"] = {
1220212,
1220213,
},
["Seele des Siegelträgers"] = {
1220214,
1220215,
},
["Seele des Vollstreckers"] = {
1220216,
1220217,
},
["Seele des Judikators"] = {
1220218,
1220219,
},
["Seele des Aszendenten"] = {
1220220,
1220221,
},
["Seele des Maßreglers"] = {
1220222,
1220223,
},
["Seele des Exkommunikators"] = {
1220224,
1220225,
},
["Seele des Lichtbringers"] = {
1220226,
1220227,
},
["Seele des Verbannten"] = {
1220228,
1220229,
},
["Seele des Templers"] = {
1220230,
1220231,
},
["Seele des Windläufers"] = {
1220232,
1220233,
},
["Seele des Schildmeisters"] = {
1220234,
1220235,
},
["Seele des Totembeschützers"] = {
1220236,
1220237,
},
["Seele des Schockabsorbers"] = {
1220238,
1220239,
},
["Seele des spirituellen Bollwerks"] = {
1220240,
1220241,
},
["Seele des Mahlstrombringers"] = {
1220242,
1220243,
},
["Seele des Lavawandlers"] = {
1220244,
1220245,
},
["Seele des wahren Alphas"] = {
1220246,
1220247,
},
["Seele des Totemhüters"] = {
1220248,
1220249,
},
["Seele der Ahnen"] = {
1220250,
1220251,
},
["Seele des Geisterwebers"] = {
1220252,
1220253,
},
["Seele des Wasserwandlers"] = {
1220254,
1220255,
},
["Seele des Sturmpflegers"] = {
1220256,
1220257,
},
["Seele des Elementarsehers"] = {
1220258,
1220259,
},
["Seele des Vitalisten"] = {
1220260,
1220261,
},
["Seele des Geisterheilers"] = {
1220262,
1220263,
},
["Seele des Häuptlings"] = {
1220266,
1220267,
},
["Seele des Zorngeladenen"] = {
1220268,
1220269,
},
["Seele des Sturmbrechers"] = {
1220270,
1220271,
},
["Seele des Orkans"] = {
1220272,
1220273,
},
["Seele des seismischen Schmetterers"] = {
1220274,
1220275,
},
["Seele des Flammenbringers"] = {
1220276,
1220277,
},
["Seele des Vulkans"] = {
1220278,
1220280,
},
["Seele der tobenden Flamme"] = {
1220279,
1220281,
},
["Seele des Elementarmeisters"] = {
1220282,
1220283,
},
["Seele des Stammesangehörigen"] = {
1220284,
1220285,
},
["Seele des Geisterführers"] = {
1220286,
1220287,
},
["Seele des Ältesten"] = {
1220288,
1220289,
},
["Seele der Elemente"] = {
1220291,
1220292,
},
["Seele des Lavaweisen"] = {
1220293,
1220294,
},
["Seele des Ahnenwächters"] = {
1220295,
1220296,
},
["Seele des Verderbten"] = {
1220297,
1220298,
},
["Seele der sanften Pfote"] = {
1220299,
1220300,
},
["Seele des Wandlers"] = {
1220303,
1220304,
},
["Seele des Territorialen"] = {
1220305,
1220306,
},
["Seele der Bestie"] = {
1220307,
1220308,
},
["Seele des Aufschlitzers"] = {
1220310,
1220311,
},
["Seele des Rasenden"] = {
1220312,
1220313,
},
["Seele des Zerfleischers"] = {
1220314,
1220315,
},
["Seele des Anregers"] = {
1220316,
1220317,
},
["Seele des Nährers"] = {
1220318,
1220319,
},
["Seele des Gelassenen"] = {
1220320,
1220321,
},
["Seele des Traumwandlers"] = {
1220322,
1220323,
},
["Seele des Hainhüters"] = {
1220324,
1220325,
},
["Seele des gefiederten Weisen"] = {
1220326,
1220327,
},
["Seele des gütigen Sehers"] = {
1220328,
1220329,
},
["Seele des Lebenswebers"] = {
1220330,
1220331,
},
["Seele des Erleuchters"] = {
1220332,
1220333,
},
["Seele der räuberischen Instinkte"] = {
1220334,
1220335,
},
["Seele des Zerfetzers"] = {
1220336,
1220337,
},
["Seele der Klaue"] = {
1220338,
1220339,
},
["Seele des Stolzes"] = {
1220340,
1220341,
},
["Seele des Barbarischen"] = {
1220342,
1220343,
},
["Seele des Fieberhaften"] = {
1220344,
1220345,
},
["Seele des Ausbluters"] = {
1220346,
1220347,
},
["Seele des Dornenhüters"] = {
1220348,
1220349,
},
["Seele des Irren"] = {
1220350,
1220351,
},
["Seele des Sternenrufers"] = {
1220352,
},
["Seele der Nacht"] = {
1220354,
1220355,
},
["Seele der Bewahrer"] = {
1220356,
1220357,
},
["Seele des Wutentbrannten"] = {
1220358,
1220359,
},
["Seele des Anmutigen"] = {
1220360,
1220361,
},
["Seele des astralen Aszendenten"] = {
1220362,
1220363,
},
["Seele des Kometenrufers"] = {
1220364,
1220365,
},
["Seele des Waldes"] = {
1220366,
1220367,
},
["Seele der animalischen Expertise"] = {
1220368,
1220369,
},
["Seelengravur"] = {
1219955,
},
["Dechiffrieren"] = {
1220400,
1220401,
1220434,
1220435,
1220436,
1220437,
1220438,
1220439,
},
["Erhöhter Schaden 1"] = {
1220422,
},
["Erhöhter Schaden 3"] = {
1220423,
},
["Erhöhter Schaden 4"] = {
1220424,
},
["Erhöhter Schaden 5"] = {
1220425,
},
["Erhöhter Schaden 6"] = {
1220426,
},
["Erhöhter Schaden 7"] = {
1220428,
},
["Erhöhter Schaden 8"] = {
1220429,
},
["Erhöhter Schaden 9"] = {
1220430,
},
["Erhöhter Schaden 10"] = {
1220432,
},
["Verblassendes Wissen"] = {
1220534,
},
["Hybrid - Heilung/Schadenszauber 179/60"] = {
1220540,
},
["Dämonen beschwören"] = {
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
["Kritisch erhöht 1%"] = {
1220596,
},
["Hybrid - Heilung/Schadenszauber 300/150"] = {
1220653,
1220756,
},
["Zaubertempo"] = {
1220654,
1220655,
1220656,
1220657,
1220658,
},
["Heulende Böe"] = {
1220680,
},
["Hybrid - Heilung/Schadenszauber 198/66"] = {
1220700,
},
["Anstürmende dunkle Reiter"] = {
1220901,
1220902,
1220903,
},
["Hybrid - Heilung/Schadenszauber 239/80"] = {
1220741,
},
["Eisfeld"] = {
1220884,
1222946,
},
["Fackel greifen"] = {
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
["Armee der Toten"] = {
1220915,
1220916,
},
["(DNT) Army of the Dead Spawn"] = {
1220917,
},
["Nachlassende Hoffnung"] = {
1220918,
},
["Nekrotischer Hauch"] = {
1220919,
1220925,
},
["(DNT) Create Dwindling Hope Area Trigger"] = {
1220923,
},
["Schleier des Phantoms"] = {
1220930,
1220931,
1220934,
},
["Astralangriff"] = {
1220935,
1220936,
1220937,
1220939,
1220940,
},
["Seelen ernten"] = {
1220941,
1220942,
1220943,
1220944,
},
["Zerschmetterte Seele"] = {
1220945,
1220946,
1220947,
},
["Mondlichtfluch"] = {
1220948,
1220949,
1220950,
1220951,
},
["Kampfrauschverfolgung"] = {
1220952,
1220953,
1220954,
1220955,
},
["Unerbittliches Anspringen"] = {
1220956,
1220957,
1220958,
},
["Ultrasicht"] = {
1220971,
},
["Schwachlichtsicht"] = {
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
["Spinnling erschaffen"] = {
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
["Schleichender Fluchzauber"] = {
1221287,
},
["Leave - DNT"] = {
1221312,
},
["(DNT) Bubble Visual"] = {
1221322,
},
["Spinnlinge beschwören"] = {
1221327,
1221328,
},
["Brennendes Sekret"] = {
1221329,
1221330,
1221332,
},
["(DNT) Force Drowned Emote"] = {
1221336,
},
["Schlecht getarnt"] = {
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
["Arachnidenviertel ermächtigen"] = {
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
["Mysteriöses Schwert"] = {
1221584,
},
["[DNT] Relic 1 Activated"] = {
1221585,
},
["Mysteriöse Sense"] = {
1221586,
},
["[DNT] Relic 2 Activated"] = {
1221587,
},
["Mysteriöser Stab"] = {
1221588,
},
["[DNT] Relic 3 Activated"] = {
1221589,
},
["Brennende Netze"] = {
1221731,
1222158,
},
["Mimikribiss"] = {
1221750,
1221762,
1221766,
1221782,
},
["[DNT] Blossoming"] = {
1221795,
},
["Blühendes Sternenlicht"] = {
1221796,
},
["Im Sternenlicht"] = {
1221797,
},
["Felsen zerstören"] = {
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
["Schnelle Verwesung"] = {
1222430,
},
["(DNT) Plague Orb Goo Visuals"] = {
1222476,
},
["(DNT) Torch Detector"] = {
1222809,
1222814,
},
["Erschaffungszauber"] = {
1222886,
},
["Gequält"] = {
1222934,
},
["Pfeife"] = {
1222937,
},
["[DNT] Summon Fire"] = {
1222940,
},
["Erhöhung für regelmäßigen Schaden"] = {
1222975,
1222976,
1222977,
1222995,
1222996,
},
["(DNT) Remove Guiding Torchlight"] = {
1222982,
},
["Erdgebunden"] = {
1222988,
},
["Verseucht"] = {
1223009,
},
["Schamanistischer Fokus"] = {
1223030,
},
["Verbesserter Sturmschlag"] = {
1223031,
},
["Skelettschlüssel"] = {
1223032,
},
["Achtsamkeit"] = {
1223033,
},
["Eintracht des Herausforderers"] = {
1223037,
},
["[DNT] Protected from Darkness"] = {
1223046,
1235793,
},
["Erhabenheit der Natur"] = {
1223082,
},
["Pracht der Natur"] = {
1223083,
},
["Instinkt der Natur"] = {
1223242,
},
["Beißen und Reißen"] = {
1223246,
},
["Kritisch erhöht 3 - Alle"] = {
1223262,
},
["Verbesserte Stangenwaffen"] = {
1223263,
},
["Lachen"] = {
1223267,
},
["Schwert"] = {
1223278,
},
["Geweiht +2"] = {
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
["Kriegsstampfen"] = {
1223459,
},
["Zornige Fäuste"] = {
1223460,
},
["(DNT) Cancel Scorching Torchlight Aura"] = {
1223476,
},
["[DNT] Find Buzzkettle"] = {
1223657,
},
["Untotentöter 198"] = {
1223687,
},
["Konzentriertes Feuer"] = {
1223755,
1242139,
},
["Die innere Bestie"] = {
1223758,
},
["Frostige Weste"] = {
1223768,
},
[" Frostige Weste"] = {
1223769,
},
["Frostige Handschuhe"] = {
1223770,
},
[" Frostige Handschuhe"] = {
1223771,
},
["Frostige Handgelenke"] = {
1223772,
},
[" Frostige Handgelenke"] = {
1223773,
},
[" Eisschuppenstulpen"] = {
1223777,
},
[" Eisfluchbrustplatte"] = {
1223788,
},
["[DNT] Summon Disease"] = {
1223805,
},
["Verdächtige Vorräte"] = {
1223914,
},
["Geweiht +1"] = {
1223973,
},
["Sorgfältiges Zielen"] = {
1223984,
},
["Rasche Erholung"] = {
1223987,
1242512,
},
["(DNT) Kharon Death Throes"] = {
1224068,
},
["(DNT) Destroy Glacial Fetters"] = {
1224101,
},
["Erwachen"] = {
1224120,
},
["[DNT] Dark Rider Charge"] = {
1224313,
},
["[DNT] Grasping Spirits"] = {
1224316,
},
["Geweihtes Licht"] = {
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
["Göttlichkeit"] = {
1224692,
},
["Heilige Pflicht"] = {
1224697,
},
["Durchbohrende Wunden"] = {
1224716,
},
["Faule Tricks"] = {
1224782,
},
["[DNT] Opera Relic Consume"] = {
1224905,
},
["[DNT] Wiggling Spider Light"] = {
1224919,
},
["Zwillingsdisziplinen"] = {
1225132,
},
["Verbessertes Gedankenschinden"] = {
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
["Verhängnis"] = {
1225177,
},
["Dämonische Energien"] = {
1225214,
},
["Verbesserter Teufelsjäger"] = {
1225217,
},
["Geschmolzene Haut"] = {
1225220,
},
["Omen der Verwüstung"] = {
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
["Wütenden Sturm beschwören"] = {
1225420,
},
["Entwaffnung"] = {
1225423,
1225428,
1236176,
1324558,
},
["(DNT) Necrotic Aura Warning"] = {
1225425,
1225430,
},
["Herz der Verdammnis"] = {
1225429,
},
["Reiche Ernte"] = {
1225435,
},
["[DNT] Improved Resolve"] = {
1225442,
},
["Überstunden machen"] = {
1225451,
},
["Meister der Köder"] = {
1225455,
},
["Leistungsbonus"] = {
1225456,
},
["Meisterkoch"] = {
1225457,
},
["Feilschen"] = {
1225459,
},
["Optimization - NYI"] = {
1225460,
},
["Salvaging - NYI"] = {
1225461,
},
["Penibel"] = {
1225465,
},
["Meistersammler"] = {
1225468,
},
["Engagiertes Studium"] = {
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
["Essenz der Innovation"] = {
1225470,
},
["Abenteuerlust"] = {
1225472,
1261483,
},
["Talentiert"] = {
1225474,
},
["Feldmedizin"] = {
1225475,
},
["Höchste Alarmstufe"] = {
1225477,
},
["Gut ausgeruht"] = {
1225478,
},
["Leitfaden"] = {
1225479,
},
["Diplomat"] = {
1225485,
},
["Wespennest"] = {
1225486,
},
["Saumagen"] = {
1225487,
},
["Vielflieger"] = {
1225490,
},
["Meisterschwimmer"] = {
1225491,
},
["Persönlicher Bankzugriff"] = {
1225493,
1261854,
},
["Zweites Zuhause"] = {
1225494,
1262044,
1262050,
},
["Verstärken"] = {
1225497,
},
["Aufsitzen"] = {
1225498,
},
["Gourmand"] = {
1225499,
},
["Schneller als der Tod"] = {
1225500,
1262229,
},
["Große Ehre"] = {
1225501,
},
["Permanenz"] = {
1225502,
},
["Reagenzwirtschaft"] = {
1225503,
},
["Fortschritt durch Chemie"] = {
1225504,
},
["Schnelle Erholung"] = {
1225505,
1262775,
},
["Siegreicher Held"] = {
1225506,
},
["Zweite Chance"] = {
1225508,
},
["Anpassungsvermögen"] = {
1225509,
},
["Boomfizz-Goblin finden"] = {
1225700,
},
["1.50 Sound - Sound Squisher - Interior Zone Tone Obliterator"] = {
1225719,
},
["Begegnung mit Balnazzar - Erfolg"] = {
1225924,
},
["Tüftelei: Teleportation"] = {
1225960,
},
["Tüftelei: Nitrobooster"] = {
1225987,
1225994,
},
["Tüftelei: Magnetversetzung"] = {
1226007,
1226013,
1226022,
},
["S03 - Gegenstand - Scharlachrote Enklave - Druide - Wiederherstellung, Bonus für 2 Teile"] = {
1226032,
},
["S03 - Gegenstand - Scharlachrote Enklave - Druide - Wiederherstellung, Bonus für 4 Teile"] = {
1226040,
},
["S03 - Gegenstand - Scharlachrote Enklave - Druide - Wiederherstellung, Bonus für 6 Teile"] = {
1226044,
},
["Entmagnetisiert"] = {
1226045,
},
["S03 - Gegenstand - Scharlachrote Enklave - Druide - Gleichgewicht, Bonus für 2 Teile"] = {
1226092,
},
["S03 - Gegenstand - Scharlachrote Enklave - Druide - Gleichgewicht, Bonus für 4 Teile"] = {
1226103,
},
["S03 - Gegenstand - Scharlachrote Enklave - Druide - Gleichgewicht, Bonus für 6 Teile"] = {
1226108,
},
["S03 - Gegenstand - Scharlachrote Enklave - Druide - Wildheit, Bonus für 2 Teile"] = {
1226109,
},
["Blutgeruch"] = {
1226113,
},
["S03 - Gegenstand - Scharlachrote Enklave - Druide - Wildheit, Bonus für 4 Teile"] = {
1226116,
},
["S03 - Item - Scarlet Enclave - Druid - Feral 6P Bonus Trigger"] = {
1226118,
},
["S03 - Gegenstand - Scharlachrote Enklave - Druide - Wildheit, Bonus für 6 Teile"] = {
1226119,
},
["S03 - Gegenstand - Scharlachrote Enklave - Druide - Wächter, Bonus für 2 Teile"] = {
1226121,
},
["S03 - Gegenstand - Scharlachrote Enklave - Druide - Wächter, Bonus für 4 Teile"] = {
1226125,
},
["S03 - Gegenstand - Scharlachrote Enklave - Druide - Wächter, Bonus für 6 Teile"] = {
1226126,
},
["Wilder Schlaghagel"] = {
1226127,
},
["S03 - Gegenstand - Scharlachrote Enklave - Jäger - Distanzkampf, Bonus für 2 Teile"] = {
1226132,
},
["Höllenschuss"] = {
1226136,
},
["S03 - Gegenstand - Scharlachrote Enklave - Jäger - Distanzkampf, Bonus für 4 Teile"] = {
1226137,
},
["S03 - Gegenstand - Scharlachrote Enklave - Jäger - Distanzkampf, Bonus für 6 Teile"] = {
1226138,
},
["Halbwegs sicherer Transporter: Neu-Avalon"] = {
1226217,
},
["[DNT] Clear Charges"] = {
1226300,
},
["S03 - Gegenstand - Scharlachrote Enklave - Jäger - Nahkampf, Bonus für 2 Teile"] = {
1226340,
},
["Verderbte Ranke"] = {
1226343,
},
["Höllisch schnell"] = {
1226357,
},
["S03 - Gegenstand - Scharlachrote Enklave - Jäger - Nahkampf, Bonus für 4 Teile"] = {
1226359,
},
["S03 - Gegenstand - Scharlachrote Enklave - Jäger - Nahkampf, Bonus für 6 Teile"] = {
1226365,
},
["Schnibbedi-Schmerzfrei"] = {
1226377,
},
["S03 - Item - Scarlet Enclave - Mage - Healer 6P Bonus"] = {
1226378,
},
["Apfel"] = {
1226388,
},
["Arkane Tunnelung"] = {
1226406,
},
["S03 - Item - Scarlet Enclave - Mage - Healer 2P Bonus"] = {
1226407,
},
["Temporaler Anker"] = {
1226414,
},
["S03 - Item - Scarlet Enclave - Mage - Healer 4P Bonus"] = {
1226415,
},
["S03 - Gegenstand - Scharlachrote Enklave - Magier - Schaden, Bonus für 2 Teile"] = {
1226423,
},
["S03 - Item - Scarlet Enclave - Mage - Damage 6P Bonus"] = {
1226432,
},
["S03 - Item - Scarlet Enclave - Mage - Damage 4P Bonus"] = {
1226446,
},
["Notfall"] = {
1226451,
},
["S03 - Gegenstand - Scharlachrote Enklave - Paladin - Heilig, Bonus für 2 Teile"] = {
1226452,
},
["S03 - Gegenstand - Scharlachrote Enklave - Paladin - Heilig, Bonus für 4 Teile"] = {
1226454,
},
["Mildtätigkeit"] = {
1226455,
},
["S03 - Gegenstand - Scharlachrote Enklave - Paladin - Heilig, Bonus für 6 Teile"] = {
1226459,
},
["S03 - Gegenstand - Scharlachrote Enklave - Paladin - Vergeltung, Bonus für 2 Teile"] = {
1226460,
},
["S03 - Gegenstand - Scharlachrote Enklave - Paladin - Vergeltung, Bonus für 4 Teile"] = {
1226462,
},
["S03 - Gegenstand - Scharlachrote Enklave - Paladin - Vergeltung, Bonus für 6 Teile"] = {
1226463,
},
["Templer"] = {
1226464,
1240574,
},
["Gerechter Schild"] = {
1226466,
},
["S03 - Gegenstand - Scharlachrote Enklave - Paladin - Schutz, Bonus für 2 Teile"] = {
1226467,
},
["S03 - Gegenstand - Scharlachrote Enklave - Paladin - Schutz, Bonus für 4 Teile"] = {
1226477,
},
["S03 - Gegenstand - Scharlachrote Enklave - Paladin - Schutz, Bonus für 6 Teile"] = {
1226479,
},
["S03 - Gegenstand - Scharlachrote Enklave - Priester - Heiler, Bonus für 2 Teile"] = {
1226499,
},
["S03 - Item - Scarlet Enclave - Priest - Healer 6P Bonus"] = {
1226501,
},
["Fass mit Fischen"] = {
1226529,
},
["Fische schleudern"] = {
1226534,
},
["Fisch beschwören"] = {
1226537,
},
["S03 - Item - Scarlet Enclave - Priest - Healer 4P Bonus"] = {
1226565,
},
["S03 - Gegenstand - Scharlachrote Enklave - Priester - Schatten, Bonus für 2 Teile"] = {
1226585,
},
["S03 - Gegenstand - Scharlachrote Enklave - Priester - Schatten, Bonus für 4 Teile"] = {
1226591,
},
["S03 - Gegenstand - Scharlachrote Enklave - Priester - Schatten, Bonus für 6 Teile"] = {
1226595,
},
["(DNT) Sword With Stone - Stone Visual"] = {
1226780,
},
["(DNT) Transform Caladboulder"] = {
1226833,
1237375,
},
["S03 - Gegenstand - Scharlachrote Enklave - Schurke - Schaden, Bonus für 2 Teile"] = {
1226843,
},
["Combo!"] = {
1226868,
},
["S03 - Gegenstand - Scharlachrote Enklave - Schurke - Schaden, Bonus für 4 Teile"] = {
1226869,
},
["S03 - Gegenstand - Scharlachrote Enklave - Schurke - Schaden, Bonus für 6 Teile"] = {
1226871,
},
["S03 - Gegenstand - Scharlachrote Enklave - Schurke - Tank, Bonus für 2 Teile"] = {
1226874,
},
["S03 - Gegenstand - Scharlachrote Enklave - Schurke - Tank, Bonus für 4 Teile"] = {
1226882,
},
["S03 - Gegenstand - Scharlachrote Enklave - Schurke - Tank, Bonus für 6 Teile"] = {
1226956,
},
["Schweben wie ein Schmetterling, stechen wie eine Biene"] = {
1226957,
},
["S03 - Gegenstand - Scharlachrote Enklave - Schamane - Elementar, Bonus für 2 Teile"] = {
1226961,
},
["S03 - Gegenstand - Scharlachrote Enklave - Schamane - Elementar, Bonus für 4 Teile"] = {
1226977,
},
["S03 - Gegenstand - Scharlachrote Enklave - Schamane - Elementar, Bonus für 6 Teile"] = {
1226978,
},
["S03 - Gegenstand - Scharlachrote Enklave - Schamane - Verstärkung, Bonus für 2 Teile"] = {
1226984,
},
["S03 - Gegenstand - Scharlachrote Enklave - Schamane - Verstärkung, Bonus für 4 Teile"] = {
1226986,
},
["S03 - Gegenstand - Scharlachrote Enklave - Schamane - Verstärkung, Bonus für 6 Teile"] = {
1226997,
},
["Teufelsberührter Schemen"] = {
1227024,
},
["S03 - Gegenstand - Scharlachrote Enklave - Schamane - Wiederherstellung, Bonus für 2 Teile"] = {
1227093,
},
["S03 - Gegenstand - Scharlachrote Enklave - Schamane - Wiederherstellung, Bonus für 4 Teile"] = {
1227099,
},
["S03 - Gegenstand - Scharlachrote Enklave - Schamane - Wiederherstellung, Bonus für 6 Teile"] = {
1227111,
},
["[DNT] Lifebloom Instant Heal Tracker"] = {
1227128,
},
["S03 - Gegenstand - Scharlachrote Enklave - Schamane - Tank, Bonus für 2 Teile"] = {
1227153,
},
["S03 - Gegenstand - Scharlachrote Enklave - Schamane - Tank, Bonus für 4 Teile"] = {
1227159,
},
["S03 - Gegenstand - Scharlachrote Enklave - Schamane - Tank, Bonus für 6 Teile"] = {
1227164,
},
["S03 - Gegenstand - Scharlachrote Enklave - Hexenmeister - Schaden, Bonus für 2 Teile"] = {
1227175,
},
["S03 - Gegenstand - Scharlachrote Enklave - Hexenmeister - Schaden, Bonus für 4 Teile"] = {
1227186,
},
["S03 - Gegenstand - Scharlachrote Enklave - Hexenmeister - Schaden, Bonus für 6 Teile"] = {
1227196,
},
["S03 - Gegenstand - Scharlachrote Enklave - Hexenmeister - Tank, Bonus für 4 Teile"] = {
1227204,
},
["S03 - Gegenstand - Scharlachrote Enklave - Hexenmeister - Tank, Bonus für 2 Teile"] = {
1227214,
},
["S03 - Gegenstand - Scharlachrote Enklave - Hexenmeister - Tank, Bonus für 6 Teile"] = {
1227228,
},
["S03 - Gegenstand - Scharlachrote Enklave - Krieger - Schaden, Bonus für 2 Teile"] = {
1227231,
},
["S03 - Gegenstand - Scharlachrote Enklave - Krieger - Schaden, Bonus für 4 Teile"] = {
1227232,
},
["S03 - Gegenstand - Scharlachrote Enklave - Krieger - Schaden, Bonus für 6 Teile"] = {
1227234,
},
["S03 - Gegenstand - Scharlachrote Enklave - Krieger - Schutz, Bonus für 2 Teile"] = {
1227237,
},
["S03 - Gegenstand - Scharlachrote Enklave - Krieger - Schutz, Bonus für 4 Teile"] = {
1227242,
},
["S03 - Gegenstand - Scharlachrote Enklave - Krieger - Schutz, Bonus für 6 Teile"] = {
1227245,
},
["Klinge herausziehen"] = {
1227298,
1227309,
1227358,
1227368,
},
["VIP-Mitgliedschaft im Gourmetclub"] = {
1227343,
},
["Schemen der Dunkelheit"] = {
1227406,
},
["Ausrottung"] = {
1227417,
},
["Kodoknochen"] = {
1227509,
},
["Play Camera Grab Scene (DNT)"] = {
1227592,
},
["Play Timeline Scene (DNT)"] = {
1227593,
},
["Geheiligter Sturzflug"] = {
1227696,
1227879,
},
["Macht von Menethil"] = {
1227820,
},
["Pfeil abfeuern"] = {
1227887,
},
["Rituallicht"] = {
1228007,
},
["Einäscherung"] = {
1228044,
1228046,
},
["Beatrix Fähigkeitsrotation - Schritt 01"] = {
1228129,
},
["Beatrix Fähigkeitsrotation - Schritt 02"] = {
1228130,
},
["Beatrix Fähigkeitsrotation - Schritt 03"] = {
1228131,
},
["Beatrix Fähigkeitsrotation - Schritt 04"] = {
1228134,
},
["Explosive Schale"] = {
1228298,
1228304,
},
["Doppelschlag"] = {
1228366,
},
["Ölfleck"] = {
1228372,
1228373,
1228374,
},
["Lunte gezündet"] = {
1228375,
},
["Schlafen"] = {
1228431,
1297748,
1311984,
},
["(DNT) Power Bar Manager"] = {
1228479,
},
["Aura der Nemesis"] = {
1228664,
},
["Permanentes Totstellen (Scharlachrote Adds)"] = {
1229007,
},
["Freund des Hündchens"] = {
1229045,
},
["Göttlicher Großbrand"] = {
1229272,
1229275,
1229370,
1229396,
},
["Die Klinge schmieden"] = {
1229337,
},
["Dawnwoven Fabric Proc [DNT]"] = {
1229374,
},
["[DNT] Tim's Test Visual"] = {
1229423,
1235492,
},
["Lagerzelt"] = {
1229432,
1229487,
1255248,
},
["Verbesserter Ruhebonus"] = {
1229451,
},
["Todesurteil"] = {
1229503,
},
["Fraktionsbanner"] = {
1229504,
1255249,
1263425,
1290398,
},
["Verbesserte Intelligenz"] = {
1229513,
},
["Lagerstuhl"] = {
1229517,
1255250,
},
["Verbesserte kritische Trefferchance"] = {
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
["Räucherkerze"] = {
1229705,
1255251,
},
["Blendendes Leuchtfeuer"] = {
1229714,
1229730,
},
["Verbesserte Willenskraft"] = {
1229718,
},
["Lagerfeuer"] = {
1229736,
},
["Einladendes Lagerfeuer"] = {
1229739,
1289723,
},
["Lagervorteile"] = {
1229741,
},
["Fischglas"] = {
1229745,
1255254,
},
["(DNT) Caldoran Phase 1 to 2 Transition Aura"] = {
1229756,
},
["Autoritäres Zerschmettern"] = {
1229760,
},
["(DNT) Ride Caldoran Vehicle"] = {
1230092,
},
["Verbesserte Grundwerte"] = {
1230098,
1230653,
},
["Reißender Hieb"] = {
1230099,
},
["Wilde Öffnung"] = {
1230105,
},
["Wilder Riss"] = {
1230106,
1231834,
},
["Verbandtasche"] = {
1230117,
},
["Verbesserte Ausdauer"] = {
1230124,
},
["Leitstein"] = {
1230161,
1255256,
},
["Verbesserte Angriffskraft"] = {
1230164,
},
["Schleifstein"] = {
1230171,
1255257,
},
["Zusätzliche Stärke"] = {
1230172,
},
["Wahrheit entfachen"] = {
1230203,
},
["(DNT) Power Up Cosmetic"] = {
1230225,
1235413,
},
["Verstrickender Schuss"] = {
1230255,
1230283,
1231085,
},
["Gol'gere töten"] = {
1230288,
},
["Profanes Inferno"] = {
1230292,
1230295,
},
["(DNT) Fire Visuals"] = {
1230312,
1230313,
},
["Rächende Wut"] = {
1230319,
},
["Gletscheraegis"] = {
1230325,
1230326,
1230328,
1230330,
},
["Portal beschwören"] = {
1230333,
},
["Strahlendes Portal"] = {
1230361,
},
["Gol'gere despawnen"] = {
1230362,
},
["Einstürzende Kathedrale"] = {
1230509,
1230510,
1230511,
1230512,
1236655,
1236656,
1236675,
},
["Gebell des Vorarbeiters"] = {
1230537,
},
["Thisalee rufen"] = {
1230538,
},
["Verbesserte Zaubermacht"] = {
1230552,
},
["[DNT] Vehicle Force Cast"] = {
1230558,
1230646,
1255770,
},
["Manabrunnen"] = {
1230564,
},
["Teleport zum Hyjal"] = {
1230578,
},
["Verbesserte Manaregeneration"] = {
1230587,
},
["Metall enthüllen"] = {
1230589,
},
["(DNT) Caldoran RP Stun"] = {
1230636,
1241465,
},
["Feurige Eruption"] = {
1230638,
},
["Verzauberte Laute"] = {
1230643,
1255260,
},
["Teleport nach Everlook"] = {
1230649,
},
["Materialbot"] = {
1230656,
1255261,
},
["Beendigung"] = {
1230695,
1230697,
},
["(DNT) Power Bar Manager Corrupted"] = {
1230705,
},
["Blutflamme"] = {
1230717,
},
["Tim's Test Weapon Visual"] = {
1230796,
},
["(DNT) Ash Weather"] = {
1230812,
1233376,
},
["Zermürbende Präsenz"] = {
1230895,
1230897,
},
["Fluggestalt"] = {
1230914,
},
["(DNT) Knights of the Crusade Cosmetic Aura"] = {
1230927,
},
["(DNT) Golden Ghost Aura"] = {
1230940,
},
["Verworfenes Experiment"] = {
1230943,
},
["Infusion der Seelen"] = {
1230948,
1232093,
1232094,
1232095,
1232096,
1232104,
},
["Dunkelzeichenklinge"] = {
1231027,
1235705,
1235708,
},
["Portiporter platzieren"] = {
1231040,
},
["Pinch of Gunpowder Area Trigger [DNT]"] = {
1231070,
},
["Lagerbruch"] = {
1232387,
},
["Ziel: Schild des Rächers"] = {
1231113,
},
["Rammbock"] = {
1231147,
1231157,
1231168,
},
["Post versenden"] = {
1231173,
},
["Scharlachrote Zusammenkunft"] = {
1231202,
1231203,
1231204,
},
["Glorreiche Verwandlung"] = {
1231212,
1231215,
},
["Wiedergeborene Inspiration"] = {
1231227,
1231230,
1231231,
},
["Flügeldrachenatem"] = {
1231245,
1231247,
},
["Klingen des Lichts"] = {
1231264,
},
["Essen werfen"] = {
1231272,
},
["Rechtschaffene Verfolgung"] = {
1231278,
},
["Zivilverhaftung"] = {
1231280,
},
["Fruchtsaft"] = {
1231284,
},
["Entflammt"] = {
1262884,
},
["Mal des Wachmanns"] = {
1231310,
},
["Strahlende Teilung"] = {
1231314,
},
["Tollwütiger Biss"] = {
1231317,
},
["Beatrix' Zauber 1"] = {
1231338,
1231347,
},
["Zerschmetterter Ansturm"] = {
1231355,
},
["Wilde Hingabe"] = {
1231380,
1231381,
},
["Göttlicher Avatar"] = {
1231383,
1236306,
},
["Pirschen"] = {
1231384,
},
["Schattenpirschen"] = {
1231385,
},
["Sehnenbeißer"] = {
1231397,
},
["Versammlungshalle"] = {
1231400,
},
["Bestechung"] = {
1231401,
},
["Umsturz"] = {
1231404,
1231416,
1231420,
1231424,
1231764,
1231765,
},
["Wurf"] = {
1231431,
},
["Ringen"] = {
1231433,
1231434,
1231435,
},
["Königsmord"] = {
1231436,
},
["Purpurroter Kreuzzug"] = {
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
["Aschenbringer beschwören"] = {
1231466,
},
["Königinnensturz"] = {
1231476,
1232182,
1232183,
},
["Gesetzeshüter"] = {
1231488,
1231489,
1231490,
},
["Gefallene Königswürde"] = {
1231491,
1231492,
1232184,
1232185,
1232186,
},
["Gnade durch Feuer"] = {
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
["Macht von Vis'era"] = {
1231541,
1232842,
},
["Zeit ist Geld"] = {
1231503,
},
["Durst von Vis'era"] = {
1231505,
},
["Trupps beschwören - Infanterist"] = {
1231510,
},
["Entblößen"] = {
1231511,
},
["Trupps beschwören - Kavallerist"] = {
1231523,
},
["Trupps beschwören - Magier"] = {
1231524,
},
["Truppen beschwören - Bogenschütze"] = {
1231525,
},
["Trupps beschwören - Priester"] = {
1231526,
},
["Trupps beschwören - Artillerie"] = {
1231530,
},
["Dämonisches Dreschen"] = {
1231552,
1231555,
1231557,
1231558,
},
["Werkzeuge der Nathrezim"] = {
1231556,
1231559,
1231560,
},
["Truppen beschwören"] = {
1231566,
},
["Gezeitenkraft"] = {
1231587,
},
["Klinge erhitzen"] = {
1234253,
},
["Bestienfokus"] = {
1231590,
1231591,
},
["Schicksalsstrang"] = {
1231595,
1231601,
1231603,
1232958,
1232959,
1232969,
1232976,
},
["Begleiter handlungsunfähig"] = {
1231602,
},
["Aufschließen"] = {
1231611,
},
["In Sicherheit teleportiert"] = {
1231615,
},
["Kanone laden"] = {
1231617,
},
["Rad, visuell"] = {
1231632,
},
["Scharlachrote Pfeile"] = {
1231642,
1231667,
1233151,
},
["(DNT) Remove Tony's God Mode"] = {
1231668,
},
["Spitze der Opferung"] = {
1231682,
1231683,
},
["Mörserkampf"] = {
1231685,
1231688,
1231705,
1231706,
1231709,
1237922,
},
["Hochwasserruf"] = {
1231686,
1231687,
},
["Donnernde Hufe"] = {
1231711,
1231712,
1231714,
1231715,
},
["Lethargie"] = {
1231752,
},
["Amboss"] = {
1231768,
1231770,
},
["Scharlachrote Phalanx"] = {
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
["(DNT) Scarlet Hollow Spawn Spell"] = {
1231863,
},
["Beichte"] = {
1231866,
1231916,
1231918,
1231920,
1231987,
},
["Stärke des Bären"] = {
1231883,
},
["Präzision der Eule"] = {
1231884,
},
["Flinkheit der Katze"] = {
1231886,
},
["Beweglichkeit des Raptors"] = {
1231888,
},
["Kraft des Gorillas"] = {
1231891,
},
["Wildheit des Krokolisken"] = {
1231894,
},
["Brillanz von Mr. Bigglesworth"] = {
1231896,
},
["Letzte Standarte"] = {
1231903,
},
["Partikel der Möglichkeiten"] = {
1231997,
1232004,
1232005,
1232200,
},
["Solistraszas Blick"] = {
1232009,
},
["Scharlachrotes Reich"] = {
1232014,
},
["Herrschaft des Aschenbringers"] = {
1232015,
},
["Aura des Schreckens"] = {
1232021,
},
["Purpurfackel"] = {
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
["Mystische Refraktion"] = {
1232030,
1232031,
},
["Portal: Anderswo"] = {
1232033,
},
["Unverwüstlichkeit der Morgendämmerung"] = {
1232037,
},
["Blaue Vereinigung"] = {
1232038,
},
["Rote Vereinigung"] = {
1232039,
},
["Violette Vereinigung"] = {
1232040,
},
["Ehrgeiz"] = {
1232043,
1232046,
},
["Hand der wiedergeborenen Gerechtigkeit"] = {
1232045,
1232050,
},
["Klassenanruf"] = {
1232049,
1232643,
1232644,
1238323,
1239114,
},
["Ehrgeiziges Ansinnen"] = {
1232051,
},
["Kopf!"] = {
1232052,
},
["Glücksdublone"] = {
1233280,
},
["Truppenzufallsgenerator"] = {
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
["Grüne Vereinigung"] = {
1232141,
},
["Gelbe Vereinigung"] = {
1232142,
},
["Orangene Vereinigung"] = {
1232144,
},
["Abgelenkt"] = {
1232146,
},
["Angriffskraft - Tiergestalt (+700)"] = {
1232151,
},
["Angriffskraft - Tiergestalt (+645)"] = {
1232152,
},
["Hybrid - Heilung/Schadenszauber 317/106"] = {
1232158,
},
["Hybrid - Heilung/Schadenszauber 294/98"] = {
1232159,
},
["Hybrid - Heilung/Schadenszauber 271/91"] = {
1232160,
},
["Hybrid - Heilung/Schadenszauber 249/83"] = {
1232161,
},
["Hybrid - Heilung/Schadenszauber 114/38"] = {
1232162,
},
["Hybrid - Heilung/Schadenszauber 117/39"] = {
1232163,
},
["Hybrid - Heilung/Schadenszauber 119/40"] = {
1232164,
},
["Hybrid - Heilung/Schadenszauber 121/41"] = {
1232165,
},
["Hybrid - Heilung/Schadenszauber 123/42"] = {
1232166,
},
["Hybrid - Heilung/Schadenszauber 125/42"] = {
1232167,
},
["Entkräftender Stoß"] = {
1232190,
1232191,
},
["Erstellen"] = {
1232202,
1234596,
1297048,
1308883,
},
["Waffenstillstand"] = {
1232218,
},
["Caladbrocken"] = {
1232235,
},
["Konvergenz"] = {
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
["Auslöser"] = {
1232279,
1235132,
},
["Anormales Aufblähen"] = {
1232333,
1232670,
},
["Seite hinzufügen"] = {
1232345,
},
["Aura der Vorherrschaft"] = {
1232383,
1232572,
},
["Wächteraura"] = {
1232384,
1232575,
},
["Aura der Befreiung"] = {
1232385,
1232581,
},
["Ruf des Kommandanten"] = {
1232386,
},
["Rosendorn"] = {
1232390,
1232639,
1233247,
},
["Coccinea Porta"] = {
1232393,
},
["Portaleffekt: Scharlachrote Enklave"] = {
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
["Verkrüppelnder Stoß"] = {
1232685,
},
["Lähmende Wunde"] = {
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
["Scharlachroter Pfeil"] = {
1232839,
},
["[DNT] Stealth"] = {
1232994,
},
["Sleep"] = {
1233025,
},
["(DNT) Hallway Corpse Beg"] = {
1233347,
},
["Göttlicher Hammer"] = {
1233348,
1233350,
1233361,
1233362,
},
["(DNT) Hallway Corpse Cry"] = {
1233369,
},
["Rechtschaffene Abrechnung"] = {
1233396,
},
["Gekonnte Schüsse"] = {
1233451,
},
["[DNT] Righteous Reckoning"] = {
1233468,
},
["Rächender Schild"] = {
1233525,
},
["Seele des Sternrufers"] = {
1233551,
},
["Stachelbewehrtes Bollwerk"] = {
1233552,
},
["Scharlachroter Griff"] = {
1233848,
},
["Rüstung des Höllenmeisters"] = {
1233988,
},
["Tollkühne Stärke"] = {
1234031,
},
["Blockwert 07"] = {
1234033,
},
["Blockwert 09"] = {
1234034,
},
["Blockwert 06"] = {
1234035,
},
["Blockwert 04"] = {
1234036,
},
["Blockwert 03"] = {
1234037,
},
["Erhöhte Trefferchance 2"] = {
1234041,
1234806,
},
["Gerissenheit des Gladiators"] = {
1234067,
},
["Stärkere Schläge"] = {
1234069,
},
["Wirbelnde Klingen"] = {
1234071,
},
["Schattenschaden erhöhen 76"] = {
1234085,
},
["Schattenschaden erhöhen 73"] = {
1234086,
},
["~DO NOT TRANSLATE"] = {
1234256,
},
["Hacken und Schmettern"] = {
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
["Geflügelgenauigkeit (Schusswaffen) - Automatischer Schuss"] = {
1234972,
},
["Geflügelgenauigkeit (Schusswaffen) - Arkaner Schuss"] = {
1234973,
},
["Geflügelgenauigkeit (Schusswaffen) - Mehrfachschuss"] = {
1234976,
},
["Geflügelgenauigkeit (Schusswaffen) - Skorpidstich"] = {
1234977,
},
["Geflügelgenauigkeit (Schusswaffen) - Schlangengift"] = {
1234978,
},
["Geflügelgenauigkeit (Schusswaffen) - Vipernbiss"] = {
1234979,
},
["Geflügelgenauigkeit (Schusswaffen) - Zuverlässiger Schuss"] = {
1234980,
},
["Geflügelgenauigkeit (Schusswaffen) - Tödlicher Schuss"] = {
1234981,
},
["Poultry Precision (Guns) 3"] = {
1234983,
},
["Geflügelgenauigkeit (Schusswaffen) - Ablenkender Schuss"] = {
1234984,
},
["Geflügelgenauigkeit (Schusswaffen) - Einlullender Schuss"] = {
1234987,
},
["Geflügelgenauigkeit (Schusswaffen) - Gezielter Schuss"] = {
1234990,
},
["Geflügelgenauigkeit (Schusswaffen) - Explosivschuss"] = {
1234991,
},
["Geflügelgenauigkeit (Schusswaffen) - Explosivschuss - Einschlag"] = {
1234992,
},
["Geflügelgenauigkeit (Schusswaffen) - Stich des Flügeldrachen"] = {
1234993,
},
["Geflügelgenauigkeit (Schusswaffen) - Fallenschleuder - Eiskältefalle"] = {
1234994,
},
["Geflügelgenauigkeit (Schusswaffen) - Fallenschleuder - Frostfalle"] = {
1234997,
},
["Geflügelgenauigkeit (Schusswaffen) - Fallenschleuder - Feuerbrandfalle"] = {
1234998,
},
["Geflügelgenauigkeit (Schusswaffen) - Fallenschleuder - Sprengfalle"] = {
1234999,
},
["Geflügelgenauigkeit (Schusswaffen) - Leuchtfeuer"] = {
1235000,
},
["Geflügelgenauigkeit (Schusswaffen) - Salve"] = {
1235002,
},
["Geflügelgenauigkeit (Schusswaffen) - Erschütternder Schuss"] = {
1235003,
},
["Geflügelgenauigkeit (Schusswaffen) - Streuschuss"] = {
1235004,
},
["Geflügelgenauigkeitszielfernrohr"] = {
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
["Greif reiten"] = {
1235140,
},
["[DNT] Eject all Passengers"] = {
1235141,
},
["Kräutersammeln"] = {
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
["Explosives Schaf"] = {
1236266,
},
["Explosives Schaf - Passiv"] = {
1236267,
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
},
["Experiment 800M"] = {
1236848,
},
["Magnetic Object [DNT]"] = {
1236922,
},
["(DNT) Energize Self"] = {
1237114,
},
["Schattenschaden erhöhen"] = {
1237162,
1237164,
1237165,
},
["Heiliges Medium"] = {
1237268,
},
["(DNT) Caldoran Berserk Timer"] = {
1237364,
},
["DO NOT TRANSLATE"] = {
1237635,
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
["Wiederbeleben"] = {
1237948,
1237949,
1237950,
1237951,
},
["Verderbter glühender Zorn"] = {
1238584,
},
["Sonnenlicht"] = {
1239543,
},
["Ziel heranteleportieren"] = {
1240062,
},
["Zeitstopp verhindern"] = {
1240113,
},
["Das Licht wiederentdecken"] = {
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
["S03 - Gegenstand - Scharlachrote Enklave - Paladin - Schockadin, Bonus für 2 Teile"] = {
1240571,
},
["S03 - Gegenstand - Scharlachrote Enklave - Paladin - Schockadin, Bonus für 6 Teile"] = {
1240573,
},
["Manamorpher"] = {
1240869,
},
["Alchemie"] = {
1240943,
1240954,
1240965,
1240977,
},
["Ruhlose Klingen"] = {
1241797,
},
["Adlergefährten beschwören"] = {
1242393,
},
["(DNT) Bloodmane Cosmetic Equipment"] = {
1242694,
},
["(DNT) Summon Implode Stalker"] = {
1243108,
},
["Ausgerutscht!"] = {
1243170,
},
["Widerstandsfähig"] = {
1243264,
1243265,
1243268,
},
["Wichtel!!"] = {
1243312,
},
["Wichtel!"] = {
1243318,
},
["(DNT) Imp Spawn Spell"] = {
1243319,
},
["Open Book Visual"] = {
1243327,
},
["Graben"] = {
1246455,
1253772,
1292570,
},
["(DNT) Bonesnout Charge Active"] = {
1243562,
1243564,
},
["Extremes Wetter"] = {
1243823,
},
["Gelindert"] = {
1243846,
},
["Gelöschter Durst"] = {
1243847,
1247183,
},
["[DNT] Vek'zol Trigger"] = {
1243958,
},
["[DNT] Summon Noxious Slimes"] = {
1243965,
},
["Satter Erfahrungsbonus"] = {
1243969,
},
["Test Krokiliskengumbo"] = {
1244245,
},
["Schwacher Heiltrank"] = {
1244431,
},
["[DNT] Leyline Rift Visual Aura"] = {
1244447,
},
["Improvisierte Waffe"] = {
1244482,
},
["Kalt serviert"] = {
1244493,
1245095,
},
["Geringer verfärbter Heiltrank"] = {
1244645,
},
["Verfärbter Heiltrank"] = {
1244646,
},
["Großer verfärbter Heiltrank"] = {
1244647,
},
["Überragender verfärbter Heiltrank"] = {
1244648,
},
["Flammenblitze"] = {
1244671,
1244674,
},
["Wiederherstellen"] = {
1244951,
},
["Schattenblitze"] = {
1245010,
1245011,
},
["Frostblitze"] = {
1245086,
1245088,
},
["Lichtblitze"] = {
1245113,
1245114,
},
["Bestialisches Brüllen"] = {
1245119,
},
["Item Script Test [DNT]"] = {
1245158,
},
["Bösartiges Zerfleischen"] = {
1245164,
},
["Schwaches Arkanelixier"] = {
1245246,
},
["Elixier der schwachen Gewalt"] = {
1245250,
},
["Kupferrute"] = {
1245287,
},
["[DNT] Summon Large Noxious Slimes"] = {
1245288,
},
["Staub zu Partikel"] = {
1245320,
},
["Übungszauberstab des Novizen"] = {
1245321,
},
["Minimus Tentakulus beschwören"] = {
1245705,
},
["Kleintiertöter"] = {
1245713,
},
["Ziel suchen"] = {
1245714,
},
["Shadow Channeling - Channel Cast Visual"] = {
1245747,
},
["Rumpler beschwören"] = {
1246059,
1246092,
},
["Purpurroter Zwang"] = {
1246453,
1246456,
},
["Tötungsdrang"] = {
1246475,
},
["Pflanzt Samen"] = {
1246989,
},
["Mal des Satyr"] = {
1247224,
},
["Profaner Schutz"] = {
1247237,
},
["Kiste befüllen"] = {
1316591,
1316595,
1316596,
1316597,
1316598,
1320922,
},
["Transmogrifikationsset anlegen"] = {
1247613,
1263886,
1283376,
},
["Rückenflossenheilbutt"] = {
1247741,
},
["(DNT) Profane Totem Death Visuals"] = {
1247916,
},
["Zurzeit angelegte Transmogrifikationen löschen"] = {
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
["Nahrhaftes Mahl"] = {
1249517,
},
["Glevenschleuder"] = {
1248471,
},
["Gleve schießen"] = {
1248473,
},
["Heilung erhöhen 100"] = {
1248637,
},
["[DNT] Rimtori Ritual Trigger"] = {
1248672,
},
["Fraxinus der Jüngere"] = {
1249183,
},
["Himmelblauer Farbstoff"] = {
1249630,
},
["Magentafarbener Farbstoff"] = {
1249631,
},
["Viridiangrüner Farbstoff"] = {
1249632,
},
["Schwefelsäure"] = {
1249633,
},
["Sandpapier"] = {
1249634,
},
["Azerothium verhütten"] = {
1249637,
},
["Beschwörungsdesorientierung"] = {
1324106,
},
["Credit Granter"] = {
1249828,
1257129,
},
["Furchtsam"] = {
1262943,
},
["Quest"] = {
1249991,
1250226,
},
["Trigger"] = {
1250201,
1255937,
1255939,
1270195,
1291979,
1294194,
1295392,
1295852,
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
["Welkende Verbindung"] = {
1250421,
},
["Der Allbalg"] = {
1250617,
1250618,
},
["Trank der Raubtierinstinkte"] = {
1250900,
},
["Brunnen aufwerten"] = {
1250834,
},
["Zelte aufwerten"] = {
1250840,
},
["Stoff aufwerten"] = {
1251214,
},
["Taxi"] = {
1251231,
},
["Feuerschaden erhöhen 73"] = {
1251380,
},
["Fallschirm"] = {
1251394,
},
["Paeonias Melodie"] = {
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
["Trocknen"] = {
1251691,
1252017,
},
["Gekühlt"] = {
1251693,
},
["Trank des ätzenden Dunstes"] = {
1252526,
},
["Trank des desorientierenden Dunstes"] = {
1252545,
},
["Erhöhte Trefferchance 1 - Imperiales Set"] = {
1251990,
},
["Kritisch erhöht 1 - Alle - Imperiales Set"] = {
1251991,
},
["Blutungstest"] = {
1252000,
},
["Kritisch erhöht 1 - Alle - Gesegnete Plattenrüstung"] = {
1252010,
},
["Zauberschaden erhöhen 21 - Gesegnete Plattenrüstung"] = {
1252012,
},
["Erhöhte Trefferchance 2 - Gesegnete Plattenrüstung"] = {
1252013,
},
["Regenflut"] = {
1252030,
1269958,
},
["1d6"] = {
1252083,
},
["(DNT) TEST Mini Visuals"] = {
1252100,
},
["Aktivieren"] = {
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
["Kabel"] = {
1252180,
1252183,
},
["(DNT) TEST Skeleton Mini Visuals"] = {
1252188,
},
["Getriebe"] = {
1252189,
},
["Windrausch"] = {
1252460,
},
["Unterer Aufzug"] = {
1252482,
1252512,
},
["Kochen vereinfachen"] = {
1252879,
},
["Portal nach Dalaran"] = {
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
["Fliegt davon!"] = {
1253200,
},
["[DNT] Head Scratcher"] = {
1253298,
},
["Einhornfestmahl"] = {
1253321,
},
["Ihr riecht nach Müll"] = {
1253348,
},
["Müllgeruch"] = {
1253351,
},
["Fest ziehen"] = {
1253365,
1253366,
},
["Spektrale Präsenz"] = {
1253375,
},
["(DNT) Raise Dead Spawn Spell"] = {
1253413,
},
["Letzter Wille"] = {
1253414,
},
["Play Stay A While Scene (DNT)"] = {
1253673,
},
["Untote beschwören"] = {
1253999,
1254002,
},
["Werkzeuge schärfen"] = {
1254090,
},
["Lasst die Würfel rollen!"] = {
1254170,
1254215,
1254217,
1254220,
1254221,
1254233,
},
["Ewige Belohnung"] = {
1254268,
1254269,
1254287,
},
["(DNT) Coin Area Trigger"] = {
1254344,
1254348,
},
["Schreckensbiss"] = {
1254442,
1254443,
1254444,
1254446,
},
["Surrende Insekten"] = {
1254492,
},
["Wilde Detonation"] = {
1254516,
1254523,
1254524,
},
["Geläutert"] = {
1254546,
},
["Auf dünnem Eis"] = {
1254562,
1254565,
},
["Piraten!"] = {
1254585,
1254586,
},
["Mal von Akir"] = {
1254832,
},
["[DNT] Complete Quest"] = {
1254837,
1259327,
},
["Winde kanalisieren"] = {
1254892,
1265896,
},
["Opfergabe aus Shen'dar"] = {
1254945,
},
["Ehrenabzeichen"] = {
1255230,
1255231,
},
["Erste-Hilfe-Kasten"] = {
1255255,
},
["Windhülle"] = {
1255945,
},
["Waldwind"] = {
1255946,
},
["Trigger Aura"] = {
1255949,
1263377,
1269707,
1286240,
1305729,
},
["Allschlag"] = {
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
["Schwerelos"] = {
1256158,
},
["Zugstrahl"] = {
1256161,
},
["Karawane reiten"] = {
1256168,
},
["Schwebende Priesterin"] = {
1256187,
},
["Pylonenschutzradius"] = {
1256522,
},
["Manastrahl"] = {
1256531,
},
["Gebändigt"] = {
1256537,
1256690,
},
["Windbrücke"] = {
1256704,
1256717,
1326608,
},
["Flatterfliegenstaub"] = {
1257014,
},
["Wütend!"] = {
1257019,
},
["Despawn"] = {
1257057,
},
["Knochen werfen"] = {
1258367,
},
["Index Esoteria beschwören"] = {
1258483,
},
["Heilung erhöhen 22 / Schaden 8"] = {
1258494,
},
["Segen von Zephras"] = {
1258510,
},
["In Sicherheit fliehen"] = {
1258518,
},
["Umgeworfen"] = {
1258519,
},
["Wasserprobe erzeugen"] = {
1258764,
1258777,
},
["Stab erschaffen"] = {
1258784,
},
["Skeleton Spawn Visual"] = {
1258819,
},
["Faladiels Notiz"] = {
1258832,
},
["Knochenbau"] = {
1258969,
},
["Gefangenen der Gelkis retten"] = {
1259002,
},
["Shen'dralas Geist"] = {
1259284,
},
["Einfache Schlammpackung"] = {
1259342,
},
["Wollabschnürbinde"] = {
1259347,
},
["Portal zu den Türmen der Rohashi"] = {
1259410,
1271396,
},
["Luftwandeln"] = {
1259417,
},
["(DNT) Cosmetic Kneel"] = {
1259487,
},
["(DNT) Cosmetic Cry"] = {
1259489,
},
["Neugeborener Kreischling"] = {
1259630,
},
["Elementareinblick"] = {
1259707,
},
["Windgesegnet"] = {
1259710,
},
["Überlebenswille"] = {
1259718,
},
["Präzision des Handwerkers"] = {
1259719,
},
["Großwildjäger"] = {
1259721,
},
["Elunes Licht"] = {
1259799,
},
["Trommeln des Krieges"] = {
1259907,
},
["Entkräftet"] = {
1260001,
},
["RP Beschwörung"] = {
1260167,
},
["Banner der Gelkis"] = {
1260168,
},
["Berührung des Grabes"] = {
1260189,
1260201,
},
["Stick Brain [DNT]"] = {
1260282,
},
["Stock werfen"] = {
1260283,
},
["Stock fangen"] = {
1260287,
},
["Brennendes Zelt"] = {
1260624,
1291434,
1291435,
1291436,
1291437,
},
["Zelt verbrennen"] = {
1260645,
},
["[DNT] Pet Run Away Test"] = {
1260743,
},
["Verfolgt"] = {
1260789,
},
["Belauschen"] = {
1261177,
},
["(DNT) Jason's Melancholy"] = {
1261190,
1261191,
},
["Gleve schleudern"] = {
1261221,
1261222,
},
["Reparieren"] = {
1261425,
},
["Charaktertitelfreischaltung"] = {
1261773,
1261774,
},
["Umschlungen"] = {
1261939,
},
["(DNT) Kathris Vehicle"] = {
1261985,
},
["(DNT) Kathris Seat Spell"] = {
1262002,
},
["Postsendung"] = {
1262139,
},
["Kleines Ziel"] = {
1262149,
},
["Blutschmaus"] = {
1262230,
1262239,
},
["Perle von Elune"] = {
1262321,
},
["Rathirils Wasserwalzer"] = {
1262528,
},
["Überlegungen zur Größenskalierung des Entwurfs"] = {
1262542,
},
["Zertrampelbar"] = {
1262920,
},
["Rachsüchtig"] = {
1262962,
},
["Felsgarten"] = {
1279455,
1279456,
1279459,
1279537,
1279538,
1279539,
},
["Kochender Schrei"] = {
1263086,
1328837,
1328865,
},
["T1 Set Piece Test"] = {
1263095,
},
["Schnellerer Angriff I"] = {
1263099,
},
["Schnellerer Angriff II"] = {
1263100,
},
["Schnellerer Angriff III"] = {
1263102,
},
["Schnellerer Angriff IV"] = {
1263104,
},
["Schnellerer Angriff V"] = {
1263107,
},
["Schnellerer Angriff VI"] = {
1263109,
},
["Schnellerer Angriff VII"] = {
1263110,
},
["Langsamerer Angriff I"] = {
1263111,
},
["Langsamerer Angriff II"] = {
1263113,
},
["Langsamerer Angriff III"] = {
1263114,
},
["Faulende Spucke"] = {
1263244,
1263726,
},
["Mit Dornen gespickt"] = {
1263261,
},
["Entzogenes Mana"] = {
1263337,
},
["Portal zur Violetten Kammer"] = {
1263296,
1297791,
1297938,
},
["T2 Set Piece Test"] = {
1263335,
},
["Versuch, untoten Verheerer zu beschwören"] = {
1263343,
},
["T3 Set Piece Test"] = {
1263349,
},
["T4 Set Piece Test"] = {
1263352,
},
["Kugelfessel"] = {
1263356,
},
["Kette brechen"] = {
1263364,
},
["(DNT) Water Dunk Cosmetics"] = {
1263380,
},
["Dramatischer Blitz"] = {
1263388,
1263389,
1263390,
1263407,
},
["Schnaubschnauze beschwören"] = {
1263443,
},
["Kampfschnauber"] = {
1263629,
},
["Objekt herstellen"] = {
1263704,
},
["Portaleffekt: Dalaran"] = {
1263986,
},
["(DNT) Water Dunk Aura"] = {
1264000,
},
["Vergessene Erinnerungen"] = {
1264340,
},
["Blaue Augen"] = {
1264377,
},
["Grüne Augen"] = {
1264400,
},
["Rote Augen"] = {
1264401,
1272112,
},
["Statuenbeben"] = {
1264413,
},
["Extrem lautes Bellen"] = {
1264437,
},
["Überschall"] = {
1264483,
1264484,
1264486,
1264487,
1264488,
},
["Abbauen"] = {
1264639,
},
["Kielwasserspritzer"] = {
1264694,
1265472,
1265484,
},
["Zwicken"] = {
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
["Meins!"] = {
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
["Wildes Verwunden"] = {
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
["Übelwindschmettern"] = {
1265416,
},
["Wachsames Auge"] = {
1265497,
1265500,
},
["Eroberer von Leichenfresser"] = {
1265557,
},
["Virulentes Blut von Agamaggan beschwören"] = {
1265854,
},
["Windkanalisierung"] = {
1265889,
},
["Geisterlicht"] = {
1265983,
},
["Die Türme der Rohashi"] = {
1266084,
},
["Zersetzender Speichel"] = {
1266240,
},
["Knochensalve"] = {
1266271,
},
["Kuriersendung sammeln"] = {
1266359,
},
["Elementares Schmettern"] = {
1266401,
},
["Dummy Aura"] = {
1266456,
},
["Schutzbrille"] = {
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
["Plünderang"] = {
1271487,
},
["Ultrasichere wiederaufladbare Batterie"] = {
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
["Ritual abgeschlossen"] = {
1267010,
},
["Instakill"] = {
1267059,
},
["Ausschlachten"] = {
1267060,
},
["Abgründiger Schild"] = {
1267113,
},
["Zurückweisung"] = {
1267193,
1291499,
},
["Arkane Übertragung"] = {
1267199,
},
["Schreckensrabengestalt"] = {
1268774,
},
["Spinnengestalt"] = {
1268815,
},
["Donnerechsengestalt"] = {
1268826,
},
["Schattenwindwald auf Zephras"] = {
1268954,
},
["Traumfall"] = {
1269045,
1269931,
},
["Konvokation der Geister"] = {
1269047,
1269509,
1269510,
1269910,
},
["Assimilierung"] = {
1269048,
1269525,
1269558,
1269573,
1269933,
},
["Prototyp eines Rekalibrators"] = {
1269140,
},
["Wildnisgestalt"] = {
1269150,
},
["Dimensionstransporter: Hyjal"] = {
1269351,
},
["Fehler des Hyjaltransporters"] = {
1269353,
},
["Cyclone Teleport Spawn VFX"] = {
1269456,
},
["Portal nach Valanaar"] = {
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
["Federkiel lagern"] = {
1269581,
1269582,
},
["Grässliches Kreischen"] = {
1269585,
},
["Hässliche Fleischwunde"] = {
1269603,
},
["Seidengrab"] = {
1269772,
},
["Wilder Ansturm"] = {
1269864,
1269865,
1269874,
},
["Wilder Rundumschlag"] = {
1269868,
1269877,
},
["Staubsturm"] = {
1269929,
},
["Krone der Himmel"] = {
1269934,
},
["Seelische Kraft"] = {
1269940,
1269945,
1270187,
},
["Teufelsasche"] = {
1269955,
1308718,
},
["Graupel"] = {
1269960,
},
["Versengende Sonne"] = {
1269962,
},
["Sturmböen"] = {
1269966,
},
["Geladener Stein"] = {
1270060,
},
["Seelenvernichtung"] = {
1270099,
},
["[DNT] Illusion"] = {
1270104,
1270105,
},
["Standarte der Allianz"] = {
1270173,
},
["Wurzelgebundene Pein"] = {
1270257,
},
["Notiz lesen"] = {
1270518,
},
["Notiz aufheben"] = {
1270590,
},
["(DNT) Mana Regen"] = {
1270623,
1270631,
},
["Instabiler Traum"] = {
1270643,
1270810,
},
["Traumloses Wachen"] = {
1270648,
},
["Wütender Bruch"] = {
1270825,
},
["Geflügelisiert!"] = {
1270942,
1270943,
1270944,
},
["(DNT) Linken' Boots of Iron"] = {
1270957,
1289413,
},
["Erdrückende Dornenranken"] = {
1271002,
},
["(DNT) Crushing Bramble Cosmetic Dummy"] = {
1271010,
},
["Luftgleiten"] = {
1271019,
1271020,
},
["Verklemmter Mechanismus"] = {
1271044,
},
["Tarnersucher"] = {
1271280,
},
["Test Dissolve"] = {
1271393,
},
["Lunarmarkierungsschutz"] = {
1271412,
},
["Verfügung des Fachmanns fälschen"] = {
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
["Bruch"] = {
1271514,
},
["Umbralmarkierungsschutz"] = {
1271565,
},
["Kupferader"] = {
1271688,
},
["Bergbauader"] = {
1271691,
1278115,
},
["(DNT) Fog of War Visual"] = {
1271819,
},
["Widerwärtiger Schlag"] = {
1271844,
},
["Die Nebel ansuchen"] = {
1271853,
1315307,
},
["Erneuernder Nebel"] = {
1271864,
1271865,
1289927,
},
["Quälende Pein"] = {
1271866,
1271868,
},
["Zinnader"] = {
1272212,
},
["Silberader"] = {
1272213,
},
["Eisenader"] = {
1272214,
},
["Goldader"] = {
1272215,
},
["Mithrilader"] = {
1272216,
},
["Echtsilberader"] = {
1272217,
},
["Dunkeleisenader"] = {
1272218,
},
["Thoriumader"] = {
1272219,
},
["Reiche Thoriumader"] = {
1272220,
},
["Schwere Thoriumader"] = {
1272221,
},
["Riesiges Kraut"] = {
1272222,
},
["Kraut sammeln"] = {
1272223,
},
["Friedensblume"] = {
1272224,
},
["Silberblatt"] = {
1272274,
},
["Erdwurzel"] = {
1272275,
},
["Maguskönigskraut"] = {
1272340,
},
["Wilddornrose"] = {
1272343,
},
["Würgetang"] = {
1272356,
},
["Ewige Bindung"] = {
1272366,
1272371,
1272446,
1272447,
},
["Beulengras"] = {
1272367,
},
["Wildstahlblume"] = {
1272368,
},
["Grabmoos"] = {
1272369,
},
["Königsblut"] = {
1272370,
},
["Lebenswurz"] = {
1272417,
},
["Blassblatt"] = {
1272418,
},
["Golddorn"] = {
1272419,
},
["Khadgars Schnurrbart"] = {
1272420,
},
["Winterbiss"] = {
1272436,
},
["Lila Lotus"] = {
1272492,
},
["Sonnengras"] = {
1272494,
},
["Geisterpilz"] = {
1272495,
},
["Goldener Sansam"] = {
1272496,
},
["Blindkraut"] = {
1272529,
},
["Traumblatt"] = {
1272530,
},
["Bergsilbersalbei"] = {
1272531,
},
["Gromsblut"] = {
1272532,
},
["Pfeilregen"] = {
1272591,
1272594,
1272606,
1323240,
1323243,
},
["Transmogrifikationsset entfernen"] = {
1272615,
1283375,
},
["Schwarzer Lotus"] = {
1272651,
},
["Pestblüte"] = {
1272655,
},
["Arthas' Tränen"] = {
1272660,
},
["Eiskappe"] = {
1272665,
},
["Mahrblatt"] = {
1272737,
},
["Dämonensalbei"] = {
1272739,
},
["Abprallen"] = {
1272758,
1272767,
},
["Geladener Schuss"] = {
1272771,
},
["Hippogryphen reiten"] = {
1272829,
1284191,
},
["Sturmsprung"] = {
1272959,
},
["Herzhafter Eintopf"] = {
1273320,
},
["Generic Ping"] = {
1273316,
},
["Sammeln"] = {
1273960,
},
["Teleport ins Rotkammgebirge"] = {
1275834,
},
["Teleport zur Flüsternden Schlucht"] = {
1275867,
},
["Blutlache"] = {
1276042,
1276061,
},
["Speerfischen"] = {
1276429,
},
["Ausruhen"] = {
1276442,
1276443,
1286090,
1321861,
1331671,
},
["(DNT) Burned Cosmetic"] = {
1276963,
},
["Kraut anpflanzen"] = {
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
["Kreatur - keine Gesundheitsregeneration"] = {
1277093,
},
["Besiegt"] = {
1277095,
},
["(DNT) Spawn Visuals"] = {
1277222,
1289279,
},
["Angelköder"] = {
1277246,
},
["Ruf des Wassers"] = {
1277346,
1277347,
},
["Göttliche Anmut"] = {
1277387,
},
["[DNT] Ping Scouts"] = {
1277397,
},
["Profanes Bollwerk"] = {
1277405,
1277406,
},
["Verwirrender Lichtblitz"] = {
1277662,
},
["Notfallplan"] = {
1277663,
},
["Coral Visual Test"] = {
1277636,
},
["Vergraben"] = {
1287813,
},
["Gärtnern"] = {
1278062,
},
["Köder und Angelzubehör"] = {
1278067,
},
["Sonnen"] = {
1278068,
},
["Singen"] = {
1278201,
1281639,
1281640,
},
["Portal der Himmelsgeborenen nach Dalaran"] = {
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
["Gebräureinigung"] = {
1279600,
},
["[DNT] Concoction Enrage"] = {
1279601,
},
["Werkzeug tragen"] = {
1280322,
},
["Ungewöhnliches Angeln"] = {
1280341,
},
["Seltenes Angeln"] = {
1280342,
},
["Menge anpingen"] = {
1280532,
},
["Trevans Waffennotizen"] = {
1280553,
},
["Fuchs Werkzeug abnehmen"] = {
1280586,
},
["Schweineschmaus"] = {
1280662,
},
["Für Bolder'ok!"] = {
1280856,
},
["Champion des Blutmeisterrings"] = {
1280857,
},
["Schatten bannen"] = {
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
["Beute geben"] = {
1281645,
},
["Führung der Natur"] = {
1281744,
},
["Kürzlich umschlungen"] = {
1281887,
},
["Renalards Büschel"] = {
1282189,
},
["Gesundheit festsetzen auf 50%"] = {
1282422,
},
["Kala'ths Bast"] = {
1282429,
},
["Shalla'kals Schnurrhaar"] = {
1282430,
},
["Himmel"] = {
1282448,
},
["Unnatürlicher Widerstand"] = {
1282495,
},
["Lehrling von Farholde anpingen"] = {
1282510,
},
["Legacy System - Create Trait Config"] = {
1282612,
},
["Saaten kreuzen"] = {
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
["Erbstück bergen"] = {
1282793,
},
["Platzieren"] = {
1282951,
},
["Aufspüren von Fleisch"] = {
1283098,
},
["Ausgeschimpft"] = {
1283101,
},
["Lagerfeuer in der Nähe"] = {
1283391,
},
["DEBUG - Projected Texture"] = {
1283620,
},
["Verbesserte Entzauberung"] = {
1283701,
},
["Dunkle Fesseln"] = {
1283792,
},
["Teufelsrauch"] = {
1283793,
},
["Kochmütze"] = {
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
["Waschechter Hexenmeister"] = {
1283919,
},
["Portal nach Stormwind"] = {
1284040,
1284041,
1330425,
},
["Hippogryphen beschwören"] = {
1284169,
1284194,
1284195,
},
["Beschwörer zwingen, Transportmittel zu benutzen"] = {
1284192,
},
["Alle Passagiere absetzen"] = {
1284193,
},
["Schweres Stampfen"] = {
1284381,
},
["[DNT] Death of Jereman"] = {
1284385,
},
["Flagge der Darkspear-Inseln"] = {
1284560,
},
["Hainwandlersaft sammeln"] = {
1284659,
},
["Muskelschmalz angewendet"] = {
1285704,
1299525,
},
["Auf den Knopf drücken"] = {
1285824,
},
["Windschreiterreiten"] = {
1285849,
1285853,
},
["Gejagt..."] = {
1285903,
},
["Gleve laden"] = {
1285919,
1285922,
},
["Heulender Wind"] = {
1285990,
1286338,
},
["Brandschuss"] = {
1285992,
},
["Revitalisierung"] = {
1286044,
1290042,
},
["Machterfülltes Brüllen"] = {
1286052,
},
["Ghost Visual"] = {
1286118,
1298827,
1299248,
},
["Blaues Licht"] = {
1286121,
},
["Portaleffekt: Der Smaragdgrüne Traum"] = {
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
["Ganz viel Liebe"] = {
1286580,
},
["Emotestatus - Tanzen"] = {
1286582,
},
["Begrüßungsbellen"] = {
1286599,
},
["Haiangriff"] = {
1286850,
1323184,
},
["[DNT] Enraged Hyjal Owl"] = {
1287051,
},
["Eingewebt!"] = {
1287080,
},
["Verzauberte Samen verstreuen"] = {
1298325,
},
["Talente zurücksetzen"] = {
1287171,
},
["[DNT] Spirit of the Stag"] = {
1287329,
},
["Schwefelfackel"] = {
1287455,
},
["[DNT] Give loot"] = {
1287541,
},
["Instabile Besessenheit"] = {
1287664,
},
["Durchdringendes Geheul"] = {
1287735,
},
["(DNT) Moonbeam Cosmetic"] = {
1287760,
},
["Geheiligtes Wasser"] = {
1287773,
},
["Übernatürliches Ausweichen"] = {
1287801,
},
["Blut der Brutmutter"] = {
1287808,
},
["Zorn der Blackhand"] = {
1287839,
1301922,
},
["Auge der Bestie"] = {
1318846,
},
["[DNT] Summon Forlorn Ghost"] = {
1287973,
},
["Phasenwechselvorbereitung"] = {
1288007,
1288008,
},
["[DNT] Summon Enraged Ghost"] = {
1288047,
},
["Traumgebunden"] = {
1288099,
},
["Testschild"] = {
1288105,
},
["[DNT] Quercus Nearby Aura"] = {
1288136,
},
["[DNT] Quercus Nearby Focus"] = {
1288142,
},
["Orcischer Handwerkswegweiser"] = {
1288242,
1288243,
1288244,
1288245,
1288246,
1288247,
1288248,
},
["Zwergischer Handwerkswegweiser"] = {
1288249,
1288250,
1288251,
1288252,
1288253,
1288254,
1288255,
},
["Gleve"] = {
1288471,
1289449,
},
["Kraft des Mondes"] = {
1288479,
},
["Wirbelnde Gleve"] = {
1288524,
},
["Chakram"] = {
1288525,
},
["Umkreisende Chakram"] = {
1288536,
},
["Blüte"] = {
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
["Smaragdgrüne Zwiesprache"] = {
1289121,
1289122,
1289123,
1289124,
},
["Terrorkatzengestalt"] = {
1289136,
},
["Ermächtigendes Brüllen"] = {
1289145,
},
["Bewegungsunfähig"] = {
1289249,
},
["Aufgespießt"] = {
1289250,
},
["Felswurf"] = {
1289255,
1289256,
1289292,
},
["Transmutieren: Roten Machtkristall zu blauem Machtkristall"] = {
1289305,
},
["Interessanter Orientierungspunkt"] = {
1289425,
},
["Zum Betrunkenen Zwerg"] = {
1289428,
},
["Gesundheit festsetzen"] = {
1289429,
},
["GP auf 1% festsetzen"] = {
1289484,
},
["[DNT] Lion Summon Trigger"] = {
1289489,
},
["Sturmkrähe"] = {
1289537,
1294212,
},
["Brüllen"] = {
1289610,
1310251,
},
["Dynamit halten"] = {
1289655,
},
["Rausch des Blutes"] = {
1289681,
1289682,
},
["Geisterhaftes Wildtier"] = {
1289894,
},
["Gesundet"] = {
1290013,
},
["Loa Ghost Visual"] = {
1290105,
},
["By'zaalis Gunst"] = {
1290120,
},
["[DNT] Can Have By'zaali's Favor"] = {
1290186,
},
["[DNT] Emote State - Dance"] = {
1290188,
1297594,
},
["Lager aufschlagen"] = {
1290211,
1304323,
1308027,
1308302,
1310090,
},
["Bluten"] = {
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
["Wachen rufen"] = {
1290481,
},
["Translokation"] = {
1290782,
},
["Flinke Finger"] = {
1290800,
},
["Hippogryph"] = {
1290955,
1290959,
},
["Spawn Cosmetics"] = {
1291225,
},
["Gegenstand wiederverwerten"] = {
1291345,
},
["Zephyriumsprengpulver"] = {
1297356,
},
["Beast Slaying 06"] = {
1291542,
},
["Reanimiert!"] = {
1291545,
},
["Toxin erschaffen"] = {
1291562,
},
["Instabiler Manariss"] = {
1291644,
1291646,
1291647,
},
["Herbalism 02"] = {
1291715,
},
["Umarmung der Viper"] = {
1291796,
1291797,
},
["Traumgift"] = {
1291807,
},
["Vor Kurzem umarmt"] = {
1291816,
},
["Aufgewühlter Wind"] = {
1291834,
},
["Mining 02"] = {
1291901,
},
["Elementartöter 09"] = {
1291904,
},
["Goldgepanzert"] = {
1291908,
},
["Teilweise verdaut"] = {
1291928,
},
["Humanoidentöten 15"] = {
1292025,
},
["Hinterhältiger Hieb"] = {
1292028,
1292029,
},
["Zauberschaden gegen Elementare erhöhen 9"] = {
1292069,
},
["Humanoidentöten 12"] = {
1292213,
},
["Gestaltwandel"] = {
1292419,
},
["Untotentöter 24"] = {
1292556,
},
["Schuldeneintreiben"] = {
1292598,
},
["Herz durchstechen"] = {
1292648,
},
["Increase Threat All 03"] = {
1292685,
},
["Increase Threat All 04"] = {
1292686,
},
["Arkan- und Schattenschaden erhöhen 9"] = {
1292705,
},
["Kurzschließen"] = {
1292781,
},
["Erinnerung des Nebels"] = {
1293689,
},
["Hydraschuss"] = {
1293020,
},
["Verstohlenheit 15"] = {
1293070,
},
["Gamaschen"] = {
1293168,
},
["Handschuhe, Schulterrüstung oder Stiefel"] = {
1293184,
},
["Schattenschaden erhöhen 28"] = {
1293185,
},
["[DNT] Ping Quest Credit"] = {
1293189,
},
["Zauberschaden gegen Untote erhöhen 16"] = {
1293190,
},
["Falke beschwören"] = {
1293241,
1293248,
1293525,
1293526,
1293527,
1312637,
1312639,
},
["Standhaftigkeit des Wächters"] = {
1293345,
},
["Schneiderfertigkeit +8"] = {
1293354,
},
["Runenstoff tränken"] = {
1293358,
},
["Herz läutern"] = {
1293515,
},
["Wächter platzieren"] = {
1293361,
},
["Auf Armschienen spezialisieren"] = {
1293393,
},
["Auf Handschuhe spezialisieren"] = {
1293394,
},
["Auf Gürtel spezialisieren"] = {
1293395,
},
["Auf Stiefel spezialisieren"] = {
1293396,
},
["Humanoidentöten 24"] = {
1293424,
},
["Untotentöter 27"] = {
1293455,
},
["Harte Hand"] = {
1293483,
},
["Hunter Guardian Hawk Pet Scaling 01"] = {
1293586,
},
["Verbesserte Erlösung"] = {
1293630,
},
["Verbesserte Auferstehung"] = {
1293631,
},
["Verbesserter Geist der Ahnen"] = {
1293635,
},
["Verbesserter Seelenstein"] = {
1293641,
},
["Verbesserte Wiedergeburt"] = {
1293644,
},
["Sprachen"] = {
1293657,
},
["Scharlachroter Wächter"] = {
1293671,
1293672,
},
["Erzürnendes Licht"] = {
1293673,
1293674,
},
["Haiangriff!"] = {
1293682,
},
["Dämonisches Brandmal"] = {
1293695,
1293699,
},
["Wildtiertöten 09"] = {
1293711,
},
["Rüstungssachverstand"] = {
1293712,
},
["(DNT) Mist Cosmetic Visual Aura"] = {
1293719,
1293727,
1293735,
},
["Wurde vor Kurzem geschützt"] = {
1293734,
},
["Shader"] = {
1307399,
1311891,
},
["Ausströmender Nebel"] = {
1293801,
},
["Humanoidentöten 27"] = {
1293802,
},
["(DNT) Mist Stealth"] = {
1293804,
},
["Echos der Erzürnten"] = {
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
["Pendel der Verdammnis"] = {
1293885,
1293886,
},
["Heftiger Rausch"] = {
1293940,
},
["(DNT) Water Ripples"] = {
1293978,
},
["Teufelsenergien konsumieren"] = {
1302937,
},
["Ewige Nacht"] = {
1293987,
1323994,
1331002,
},
["Elementartöter 15"] = {
1294021,
},
["Energetisieren"] = {
1290506,
1290507,
1290508,
1290509,
},
["Mining 04"] = {
1294032,
},
["Mining 03"] = {
1294034,
},
["Lotusklaue"] = {
1294053,
},
["Weißer Obsidian"] = {
1294058,
},
["Felswächter"] = {
1294065,
},
["Wildheit der Baumrindenfurbolgs"] = {
1294071,
},
["Naturschaden erhöhen 64"] = {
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
["Lehren der Furbolgs"] = {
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
["Zeitverlorener Pfeil"] = {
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
["Terrorbärenbeherrschung"] = {
1294199,
},
["Katzenbeherrschung"] = {
1294204,
},
["Tim's Test Dummy Aura"] = {
1294206,
},
["Mondgleve"] = {
1294213,
},
["Ruderboot"] = {
1294246,
1294248,
},
["Farrakivollstreckung"] = {
1294340,
1294343,
},
["Naturschaden erhöhen 66"] = {
1294427,
},
["Königliche Überzeugung"] = {
1294510,
},
["Aufklärer"] = {
1294613,
},
["Spawn"] = {
1294660,
},
["Druckaufbau"] = {
1294740,
},
["QA Wappenrock der gezinkten Würfel"] = {
1294788,
},
["Kleintier-Ade"] = {
1294946,
},
["Tyler Test Imbue"] = {
1295197,
},
["Piepser des Fallschirmpriesters"] = {
1295661,
},
["Gefiederte Tobsucht"] = {
1295279,
},
["Test Spell"] = {
1297909,
},
["Festmahl beschwören"] = {
1295308,
},
["Bockschuss des Haudraufs von Booty Bay"] = {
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
["Erhöhter Ehrezuwachs auf dem Schlachtfeld"] = {
1295622,
},
["Hier verankern"] = {
1295626,
},
["Ruf auf den Darkspear-Inseln - Darkspear-Räuber"] = {
1295629,
},
["Ruf auf den Darkspear-Inseln - Expeditionskorps von Theramore"] = {
1295630,
},
["Ei eines wilden Huhns beschwören"] = {
1295739,
},
["Schriftrolle verstehen"] = {
1296017,
1309965,
1309973,
1310029,
1310030,
},
["Seil"] = {
1296059,
},
["Eingefangenes Schaf"] = {
1296072,
1296076,
1328261,
},
["Schaf gefangen!"] = {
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
["Streitross der Verlassenen beschwören"] = {
1296537,
},
["Ankunft des Himmelsschiffes"] = {
1297028,
},
["Verständnisproblem"] = {
1297068,
},
["Zauberfokus"] = {
1297076,
},
["Verfinstern"] = {
1297328,
},
["Andere entladen"] = {
1297626,
},
["Teleportieren: Dalaran"] = {
1297660,
},
["Propellersturm"] = {
1297967,
},
["Gestohlene Schriftrolle"] = {
1297803,
},
["Abklingen"] = {
1297872,
},
["Verwandeln: Dockarbeiter mit Tasche"] = {
1297958,
},
["Untotentöter 18"] = {
1298225,
},
["Steingestaltschultern"] = {
1298231,
},
["Wache des Horts beschwören"] = {
1298427,
},
["Humanoidentöten 30"] = {
1298478,
},
["Sämtliche Bedrohung verringern 03"] = {
1298504,
},
["Untotentöter 09"] = {
1298519,
},
["Schattenschaden erhöhen 88"] = {
1298520,
},
["Wahnsinniges Geflüster"] = {
1298593,
},
["Stinkendes Miasma"] = {
1298671,
1298672,
},
["Zauberschaden gegen Untote erhöhen 11"] = {
1298722,
},
["(DNT) Inactive Cosmetic Aura"] = {
1298757,
},
["Ritual beginnen"] = {
1298774,
1298802,
},
["Bankzugriff bei Herstellung"] = {
1298776,
},
["Verfallender Geist"] = {
1298841,
1298845,
1298847,
},
["Königliche Missachtung"] = {
1298874,
},
["Energetisierende Winde"] = {
1299003,
},
["Raschelnde Winde"] = {
1299005,
},
["Fluch brechen"] = {
1299026,
},
["Diabolos"] = {
1299094,
},
["Luftgewehrpunkte"] = {
1299098,
},
["Drückeberger"] = {
1299099,
},
["Himmlischer Kollaps"] = {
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
["Knabbert einen Leckerfisch."] = {
1299291,
},
["(DNT) Spirit Shrink Cosmetic"] = {
1299292,
1299293,
},
["Sturmgeladen"] = {
1299303,
1299306,
},
["Meisterangler!"] = {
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
["Rangpunkte"] = {
1299382,
1299383,
1300620,
1300621,
},
["Verbesserter gezielter Schuss"] = {
1299437,
},
["Findet es!"] = {
1299449,
},
["Kräuterkunde 04"] = {
1299552,
},
["Untotentöter 21"] = {
1299586,
},
["Untotentöter 42"] = {
1299625,
},
["Erhöhte Trefferchance 00.5"] = {
1299734,
},
["Entzug des Totenbeschwörers"] = {
1299737,
},
["Increased Critical 1.5 - All"] = {
1299738,
},
["Blutkette"] = {
1299739,
1299740,
},
["Woge der Totengebeine"] = {
1299743,
},
["Zauberschaden gegen Drachkin erhöhen 11"] = {
1299754,
},
["[DNT] Node Check"] = {
1300108,
1300151,
},
["Keulen"] = {
1300211,
},
["DNT Grow Pine Tree Visual"] = {
1300441,
},
["Erster Zauberschutz"] = {
1300692,
},
["Bis auf die Knochen gehäutet."] = {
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
["Erster Zauberschutz erfolgreich"] = {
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
["Verspritzen"] = {
1301106,
},
["Dauer der Mechanik verringern - Verlangsamung/Bewegungseinschränkung 20"] = {
1301121,
},
["Beifall der Meute"] = {
1301123,
1301124,
},
["Increased Hit Chance - Ranged - 02"] = {
1301125,
},
["Transformativer Kokon"] = {
1301168,
1316048,
},
["Verderbte Katzenstatuette"] = {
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
["1.60.0 - Gegenstand - Stufe 1 - Schurke, Bonus (5 Teile) - Ausweiden und Todesmal"] = {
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
["Handwerksringe"] = {
1301805,
},
["Verzauberkunstringe"] = {
1301806,
},
["Den Nordwind rufen"] = {
1301824,
},
["Macht sammeln"] = {
1301833,
1319439,
},
["Schelmischer Zephir"] = {
1301947,
},
["Wegtreten!"] = {
1301967,
},
["Die Flammen tragen"] = {
1302353,
},
["Geladene Winde"] = {
1302127,
},
["Wachsam"] = {
1310595,
1326064,
},
["Manakanalisierung"] = {
1302350,
},
["Kaiserlicher Marsch"] = {
1302372,
},
["Eisengewebter Schutz"] = {
1302374,
},
["Laufgeschwindigkeit +08%"] = {
1302376,
},
["Zurück an den Absender"] = {
1302378,
1302380,
},
["Vor Kurzem zurückgeschickt"] = {
1302379,
},
["hh10"] = {
1302490,
},
["Bibliotheksregal"] = {
1302502,
},
["Studieren"] = {
1302508,
1302696,
},
["Wassergeysir"] = {
1302569,
1302578,
1302597,
},
["Geschaffene Schatten"] = {
1302698,
1302700,
},
["Wildes Herz"] = {
1302707,
1302708,
},
["Entfesselte Bestie"] = {
1302711,
1302712,
},
["Moment der Tapferkeit"] = {
1302720,
1302721,
},
["Schwarm beschwören"] = {
1302759,
1302764,
},
["(DNT) Cosmetic Spawn Spell"] = {
1302762,
},
["Windende Masse"] = {
1302780,
1302783,
1302785,
},
["Todeskrämpfe"] = {
1302787,
},
["Trugbild des Spiegels"] = {
1302834,
},
["Print Threat Per Target Periodic"] = {
1303140,
},
["(DNT) Sabella Cosmetic Equipment"] = {
1303278,
},
["Ritualkreis"] = {
1303315,
1322296,
},
["[DNT] Dark Purple Berry"] = {
1303351,
},
["Räucherwerk werfen"] = {
1303495,
},
["Manaleck"] = {
1303503,
},
["Massenverwandlung"] = {
1303598,
},
["Baumborkensegen"] = {
1303634,
},
["Ruhestein werfen"] = {
1303755,
},
["Gadgetzan"] = {
1303872,
},
["Verfolgung"] = {
1304281,
},
["Besucher"] = {
1304310,
},
["Macht von Sturmwind"] = {
1304678,
},
["Ausgrabungswerkzeuge verstaut"] = {
1304806,
},
["Jorells Labor"] = {
1304941,
},
["Allistarjs Entschlossenheit"] = {
1304982,
},
["Grols Wut"] = {
1304986,
},
["Besudelte Seele"] = {
1304989,
},
["Sevines Bindung"] = {
1304998,
},
["Gebiet"] = {
1305136,
},
["Betrug"] = {
1305418,
1305420,
},
["Täuschung Passiv"] = {
1305419,
},
["Getäuscht"] = {
1305422,
},
["Splitter der Schuppe"] = {
1305426,
},
["Ruf der Matrone"] = {
1305718,
},
["Trägt instabilen Trank"] = {
1305943,
1310155,
1320496,
},
["Trank geben"] = {
1305964,
},
["[DNT] Initialize Currency - Class Talent Reset Charges"] = {
1305967,
},
["[DNT] Initialize Currency - Legacy Talent Reset Charges"] = {
1305992,
},
["Schweres Thorium verhütten"] = {
1306126,
},
["Mondgewebe"] = {
1306160,
},
["Amulett von Mathystra wiederherstellen"] = {
1306384,
},
["Amulett von Mathystra"] = {
1306396,
},
["Quest beginnen"] = {
1306420,
},
["Betroffener Hieb"] = {
1306438,
},
["Verringert Block-, Ausweich- und Parierchance um 100%."] = {
1306455,
},
["Verringert Block- und Parierchance um 100%."] = {
1306456,
},
["(DNT) Teleport Corpse"] = {
1306478,
},
["Geringe Flamme"] = {
1306515,
},
["Unheilsflamme"] = {
1306572,
},
["Unheilsfrost"] = {
1306580,
},
["Große Flamme"] = {
1306581,
},
["Großer Frost"] = {
1306582,
},
["Manaklinge"] = {
1306613,
1308913,
},
["Effizienz - Mana 02"] = {
1306660,
},
["Effizienz - Mana 03"] = {
1306662,
},
["Nachsinnen"] = {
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
["Wilder Kampf"] = {
1306742,
1306798,
},
["Standhaft"] = {
1306749,
},
["Insel Zephras"] = {
1306762,
},
["Attrappe"] = {
1306781,
1313907,
1329183,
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
["Lunare Raserei"] = {
1306891,
},
["Offene Flasche"] = {
1306860,
},
["Druiden der Kralle beschwören"] = {
1306944,
1307076,
},
["Mehrfachbeschwörung von Druiden der Kralle"] = {
1306955,
},
["Mehrfachbeschwörung"] = {
1306956,
},
["Beschworenen Wächter hinzufügen"] = {
1306957,
},
["(DNT) Kathris Timer Dummy"] = {
1306961,
},
["Wächter beschwören"] = {
1306964,
1307103,
},
["Blitzaura"] = {
1307007,
},
["Terenas' Weisheit"] = {
1307068,
},
["(DNT) Wild King Intro Theater"] = {
1307072,
1324222,
},
["Druide der Klaue beschwören"] = {
1307075,
1307105,
1307107,
},
["Goazstein"] = {
1307426,
1307433,
1308526,
1308527,
},
["Belohnung"] = {
1307611,
},
["[DNT] Pain"] = {
1307694,
},
["Gewicht der Pflicht"] = {
1307762,
},
["Borke der Schuppe"] = {
1307791,
},
["Verbesserter Taschendiebstahl und Ablenken 04"] = {
1307944,
},
["Verbesserter Taschendiebstahl und Ablenken 05"] = {
1307945,
},
["Nachtsäblergamaschen"] = {
1308021,
},
["Abendblüte"] = {
1308024,
},
["Unsichtbarer Dolch"] = {
1308095,
},
["Geschwächt"] = {
1308177,
},
["Erhöhter Zauberschaden Drachkin 53"] = {
1308237,
},
["Fleisch einer heimtückischen Moderklaue"] = {
1308247,
},
["Arkanweihrauchschwenker herstellen"] = {
1308263,
},
["Willen dominieren"] = {
1308318,
1310850,
},
["Beute schieben"] = {
1308380,
},
["Vergiftete Klingen"] = {
1308473,
},
["Nur ein klitzekleiner Teleport"] = {
1308517,
},
["Handwerk"] = {
1308772,
1318922,
},
["Stillwasserschreiter"] = {
1308817,
},
["Titel: Blutsegeladmiral/in"] = {
1308836,
},
["Schild des Reisenden"] = {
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
["Eismesser"] = {
1308914,
},
["Segen des stillen Schattens der Raubkatze"] = {
1309054,
1315527,
},
["Sonnenschuppenfedern zerstören"] = {
1309120,
},
["[DNT] Can't Be Healed"] = {
1309170,
},
["(DNT) Death Warning"] = {
1309214,
1309245,
},
["Beinwickel der sammelnden Flammen"] = {
1309243,
},
["Fackel des Nachtwächters"] = {
1321139,
},
["Große Tarantel beschwören"] = {
1309513,
},
["Taugenichtssandalen"] = {
1309549,
},
["[DNT] Play Sound - Spawn Virulent Blood"] = {
1309588,
},
["Geist des Lebens"] = {
1309631,
},
["Abenteurer der Verlassenen beschwören"] = {
1309702,
},
["Axtnagel"] = {
1309718,
1309719,
},
["Beschleunigung"] = {
1309761,
1309765,
},
["Verschlingende Ansteckung"] = {
1309950,
},
["Macht im Licht"] = {
1309969,
},
["Erforschen"] = {
1310041,
},
["Schattenkanalisierung"] = {
1310046,
1322287,
1326368,
1326522,
},
["Vorzeitiges Ableben"] = {
1310076,
},
["Lose Mechanoroderklinge"] = {
1310167,
},
["Set Health % (Uses Override Points) (No Health Regen)"] = {
1310193,
},
["Aufspießender Stoß"] = {
1310222,
},
["Fluch der Satyrn"] = {
1310285,
},
["Kritische Distanztreffer +02"] = {
1310308,
},
["Frontkämpfer"] = {
1310317,
},
["[DNT] Greenhouse"] = {
1310338,
1310377,
1310418,
1310429,
1310430,
},
["Rauchen"] = {
1310387,
},
["(DNT) Flower Aura"] = {
1310424,
},
["Disziplin des Überlebenskünstlers"] = {
1310496,
},
["Beute aufspüren"] = {
1310532,
1310726,
},
["Aufschlitzende Schläge"] = {
1310533,
1310536,
},
["Tanz des Täuschers"] = {
1310612,
1310617,
},
["Vorteil des Raubtiers"] = {
1310627,
},
["Verbesserte Stiche und Bisse"] = {
1310661,
},
["Verbessertes Meucheln"] = {
1310710,
},
["Perfekte Ausführung"] = {
1310711,
},
["Tausend Schnitte"] = {
1310721,
1310723,
},
["Rasante Flucht"] = {
1310728,
1329282,
},
["Macht vereinen"] = {
1310893,
},
["Andacht"] = {
1310899,
},
["Verbesserter heiliger Stoß"] = {
1310902,
},
["Göttliche Präzision"] = {
1310904,
},
["Geweihter Boden"] = {
1310905,
},
["Lichtwacht"] = {
1311601,
},
["Schildspezialisierung"] = {
1310925,
},
["[DNT] Test Offhand Hit"] = {
1311022,
},
["Eiserner Glaube"] = {
1311033,
1311034,
},
["Gesegnetes Richturteil"] = {
1311074,
},
["Kreuzzug"] = {
1311083,
},
["Champion des Lichts"] = {
1311084,
},
["Heiliger Richter"] = {
1311087,
},
["Echo des Furors"] = {
1311701,
},
["Echo des Befehls"] = {
1311703,
},
["Echo der Rechtschaffenheit"] = {
1311704,
},
["Echo der Gerechtigkeit"] = {
1311705,
},
["Arkangefährten beschwören"] = {
1311947,
},
["Hilfspaket öffnen"] = {
1312233,
},
["Send Event"] = {
1312416,
},
["Feuersog"] = {
1312934,
},
["Rule of Rage (DND)"] = {
1313291,
1322574,
},
["Verbessertes Siegel des Furors"] = {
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
["Durchstechen"] = {
1287886,
},
["[DNT] Tim's Test Visual 3"] = {
1314368,
},
["Fingerbrecherhandstempel"] = {
1318084,
},
["Increased Critical 1 - All - Gladiator Set"] = {
1314795,
},
["Geist von Eskhandar"] = {
1314828,
1314829,
},
["Gesegnet vom Großen Katzengeist"] = {
1314842,
},
["Interaktionen aktualisieren"] = {
1323764,
1331408,
},
["Elementaranlocker erschaffen"] = {
1315283,
},
["Berührung des Mondes"] = {
1315330,
},
["Gesegnet vom Großen windgetragenen Katzengeist"] = {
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
["Schrei des Heulers"] = {
1315767,
},
["Passiver Schaden über Zeit"] = {
1315859,
},
["Zerschmettert"] = {
1317450,
1317472,
},
["Cosmetic - Sleep Zzz"] = {
1316379,
},
["Dickflüssige Fäule"] = {
1316387,
1316388,
},
["Hochlandtoxin"] = {
1316489,
},
["Hakenstoß"] = {
1316612,
},
["Todesmal"] = {
1316709,
1325756,
1325757,
1325758,
},
["Unbekannt"] = {
1316872,
1317256,
},
["Litanei des Lichts"] = {
1317006,
1317007,
},
["Jetzt macht Ihr mich wütend"] = {
1317039,
},
["Wütend"] = {
1317040,
},
["Streichertritt"] = {
1317257,
},
["Reaktion erzwingen"] = {
1317478,
},
["Lampe erleuchten"] = {
1317591,
},
["Smotts' Kompass"] = {
1317849,
},
["Lese"] = {
1317755,
},
["[DNT] Shadow Infusion"] = {
1317830,
},
["[DNT] Cage"] = {
1318022,
},
["Lydros' Inspektion"] = {
1318110,
},
["Erschüttert"] = {
1318185,
},
["Geschwindigkeit in Kalimdor"] = {
1318244,
},
["Teleport zum Purpursalon"] = {
1318270,
},
["Teleport zur Violetten Zitadelle"] = {
1318287,
},
["[DNT] Create Item"] = {
1318301,
1318304,
},
["Manaedelsteine"] = {
1318827,
},
["Anpassung der Kreatur-Trefferchance"] = {
1318987,
},
["Pfeile"] = {
1319092,
},
["DNT Green Glow"] = {
1319114,
},
["Bildwackeleffekte"] = {
1319201,
},
["Anpassung der Kreatur-Zaubertrefferchance"] = {
1319206,
},
["Druidengestalten"] = {
1319289,
},
["Druidische Auren"] = {
1319309,
},
["Duell beginnen"] = {
1319355,
},
["Abnehmender Mond"] = {
1319382,
},
["Anpassung des Kreatur-Tempos"] = {
1319446,
},
["Geheimnisvolles Festtagsgeschenk"] = {
1319456,
},
["Gegenstand erstellen"] = {
1319468,
1313504,
1319489,
1319508,
1313642,
1314266,
1314742,
1321040,
1321097,
},
["Haltungen"] = {
1319507,
},
["Grabkraut"] = {
1319539,
},
["Smaragdstasis"] = {
1319611,
1319623,
1328749,
},
["Flüche"] = {
1319652,
1319669,
},
["[DNT] Cosmetic Nature Channel"] = {
1319666,
},
["Banne"] = {
1319759,
},
["Liebt mich..."] = {
1320096,
},
["Liebt mich nicht..."] = {
1320097,
},
["Liebt mich!"] = {
1320105,
},
["Liebt mich nicht"] = {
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
["Kosmetischer Blitz"] = {
1320512,
1287127,
},
["Pylonenbeschützer beschwören"] = {
1320904,
},
["Daten sammeln"] = {
1320971,
},
["Geisterwölfe"] = {
1321197,
},
["Glänzende Silbermünze"] = {
1321323,
},
["Bereichsauslöser erschaffen"] = {
1321449,
},
["Grabesschöpfung"] = {
1321558,
1321560,
},
["Ausweichend"] = {
1321572,
},
["Fäulnisheilung"] = {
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
["Hat vor Kurzem vom Grab geschöpft."] = {
1322311,
},
["Machtverschiebung"] = {
1322605,
},
["Erobern"] = {
1322629,
},
["Verbesserte Machtverschiebung"] = {
1322670,
},
["Dummy"] = {
1322901,
1322935,
1323433,
1326363,
1330836,
1330842,
},
["Siegel"] = {
1323522,
},
["[DNT] Collapse"] = {
1323526,
},
["Kill Credit"] = {
1323548,
1323657,
},
["Erdtotems"] = {
1323772,
1323823,
},
["Lufttotems"] = {
1323825,
},
["Feuertotems"] = {
1323844,
1323849,
},
["Wassertotems"] = {
1323858,
1323859,
},
["[DNT] Generic Reset"] = {
1323958,
1323959,
},
["Zornige Präzision"] = {
1323963,
},
["Schwelende Wut"] = {
1323964,
1323965,
1323966,
},
["Blutgier"] = {
1323967,
1323968,
1323969,
},
["Aspekte"] = {
1324056,
},
["Entschlossenheit von Krol'dok"] = {
1324296,
1324298,
},
["Ogerdominanz"] = {
1324308,
1324309,
1324682,
},
["Erhöhter Arkanwiderstand 5"] = {
1324311,
},
["Violette Meditation"] = {
1324315,
1324318,
},
["Arkanelementar beschwören"] = {
1324322,
1324323,
1326099,
},
["Dampfwalze der Defias"] = {
1324683,
1324684,
},
["Hilfsmodul"] = {
1324688,
},
["Override Interact Radius"] = {
1324889,
1324891,
1324895,
1324903,
1324906,
},
["Sanctuary"] = {
1324940,
},
["Orcmaske"] = {
1325081,
},
["[DNT] Boosted Rest"] = {
1325299,
},
["Perfektionierte Form"] = {
1325508,
},
["Verbesserte Form"] = {
1325509,
},
["Pilzschwarm"] = {
1325543,
},
["Verringerte Abklingzeit"] = {
1325739,
},
["Verbannt"] = {
1325755,
},
["Unter Beobachtung"] = {
1325762,
},
["Verweis"] = {
1325764,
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
["Gnolle rufen"] = {
1325893,
},
["Samuro beschwören"] = {
1325971,
},
["Bodenkracher"] = {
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
["Dunkle Inspiration"] = {
1326159,
},
["K.I.-Wirken"] = {
1326235,
},
["(DNT) Bedrohung hinzufügen"] = {
1326850,
},
["Sieg"] = {
1326896,
},
["(DNT) Immol'thar-Begegnung - Aura aufzeichnen"] = {
1327009,
},
["Hunger..."] = {
1327064,
},
["Kosmetische Aura"] = {
1327211,
},
["Lager"] = {
1327906,
1328862,
},
["Ultrahogger"] = {
1327926,
},
["Gigahogger"] = {
1327961,
},
["Kosmischer Hogger"] = {
1327963,
},
["Ding!"] = {
1328022,
},
["Echo des Lichts"] = {
1328198,
},
["Echo der Weisheit"] = {
1328206,
},
["Violette Flammen"] = {
1328362,
1328364,
1328367,
1328371,
1328375,
1328376,
1328377,
},
["Böses vertreiben"] = {
1328370,
},
["[DNT] Questbereinigung"] = {
1328389,
},
["Schildgeschworen"] = {
1328544,
1328551,
},
["Stoizismus"] = {
1328546,
},
["Grenzenloses Licht"] = {
1328550,
},
["Heilige Bindung"] = {
1328569,
},
["Disziplin des Raubtiers"] = {
1328613,
},
["[DNT] Jäger Begleiter Scaling (Altes Testing Backup)"] = {
1328676,
},
["Kochendes Wasser"] = {
1328846,
},
["Liebeskrank"] = {
1328906,
},
["Blutspritzer"] = {
1329256,
},
["Scharfe Klinge"] = {
1329283,
1329549,
},
["Blitzender Stahl"] = {
1329284,
},
["Stiefelmesser"] = {
1329285,
1329286,
},
["Tollkühne Schwünge"] = {
1329554,
1329555,
},
["Portal nach Auberdine"] = {
1330423,
},
["Portal Southshore"] = {
1330426,
},
["Portal nach Theramore"] = {
1330427,
},
["Portal nach Menethil"] = {
1330428,
},
["Portal nach Grom'gol"] = {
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
["Arkane Markierung"] = {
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
["Eisige Tiefen"] = {
1313978,
1313983,
},
["Reinigung"] = {
1314190,
},
["Träne der Qual"] = {
1314294,
},
["Führt Eluvi'tor"] = {
1314917,
},
["Uralten Geist anlocken"] = {
1314956,
},
["Create Item"] = {
1314986,
},
["Uralte Weisheit"] = {
1315056,
1315067,
1315088,
},
["Haustier anpingen"] = {
1315246,
},
["Spektralwolfrudel"] = {
1322724,
1323449,
1323877,
},
["Geist des Spektralwolfrudels"] = {
1323476,
1323902,
1323903,
},
["[DNT] Summon Spectral Wolf"] = {
1323493,
},
["Verweigerung des Rufs"] = {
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
["Abenteurerzelt"] = {
1325147,
},
["Kampfhaustier (regelmäßig)"] = {
308853,
},
["Bell Turned On Dummy"] = {
1240568,
},
["Illusion"] = {
1267176,
},
["Eindringlinge!"] = {
1271419,
},
["Schmerzhafter Würgegriff"] = {
1271761,
},
["Gestalt zeigen"] = {
1275847,
},
["Befehl: Zubeißen!"] = {
1277741,
},
["Verwundender Wirbel"] = {
1280011,
1296130,
},
["Gehorsam erzwingen"] = {
1280081,
1280082,
1280085,
},
["Befehl: Töten!"] = {
1282076,
1282082,
},
["Muggs Zorn"] = {
1282386,
1282387,
},
["Satz Streitkolben"] = {
1282393,
},
["Satz Schlägel"] = {
1282394,
},
["Schmetterhieb"] = {
1282396,
1282397,
},
["Monströser Schlag"] = {
1282504,
},
["Unsterblicher Schwur"] = {
1282511,
},
["Verfaulter Stoß"] = {
1282517,
1282519,
},
["Harpune"] = {
1282615,
1282659,
1282746,
1282753,
},
["Einsalzen"] = {
1282845,
},
["Blutritus"] = {
1282921,
1283033,
},
["Vergiftetes Blut"] = {
1283019,
1283027,
},
["Blutgeschoss"] = {
1283034,
},
["Flut"] = {
1283233,
1283234,
1283237,
1283238,
1283241,
},
["Transfomieren"] = {
1283295,
1304773,
},
["Entsetzliche Präsenz"] = {
1283347,
1283348,
},
["Wegstoßen"] = {
1283424,
},
["Navis Mortis"] = {
1283527,
1283531,
},
["Profanes Ritual"] = {
1283586,
},
["Würfeln!"] = {
1283849,
},
["Meersalzlager"] = {
1283854,
},
["Blendende Feuersbrunst"] = {
1283855,
},
["Informationsbeschaffung"] = {
1285368,
},
["\"Wache\" stehen"] = {
1285369,
},
["Bedrohen"] = {
1287360,
},
["Dreihornansturm"] = {
1287876,
1287879,
},
["Seelenentzogen"] = {
1289280,
},
["Mächtiges Schmettern"] = {
1290463,
},
["Überschallkreischen"] = {
1290464,
},
["Kristallauswahl"] = {
1290472,
},
["Pylonmacht"] = {
1290858,
},
["(DNT) Primeval Elemental Freeze Self"] = {
1290868,
},
["Blutblitz"] = {
1290947,
},
["(DNT) Drowned City Pearl Channel Visuals"] = {
1291446,
},
["Barriere unterbrechen"] = {
1291448,
1299337,
},
["Keimen"] = {
1291517,
},
["Erneute Genesis"] = {
1291672,
1310146,
1310148,
1310151,
},
["Spieler finden"] = {
1295543,
},
["(DNT) Beam Visuals"] = {
1300699,
},
["(DNT) Unstable Components Cosmetic Aura"] = {
1300979,
},
["Instabile Komponenten"] = {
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
["Regenerationsessenz"] = {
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
["Blaue Transmutation"] = {
1308151,
1308215,
},
["Rote Transmutation"] = {
1308153,
1308220,
1308221,
},
["Gelbe Transmutation"] = {
1308154,
1308222,
1308223,
},
["Grüne Transmutation"] = {
1308155,
1308224,
1308225,
},
["Blaue Aura"] = {
1308171,
},
["Rote Aura"] = {
1308172,
},
["Gelbe Aura"] = {
1308174,
},
["Grüne Aura"] = {
1308175,
},
["Blaue Infusion"] = {
1308216,
},
["Todesstoß"] = {
1309189,
},
["Entsättigen"] = {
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
