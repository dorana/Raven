local _, database = ...
if database.expansion ~= "Forever" or database.spellDataLoaded then return end

local spells = {
["Mot de rappel (autre)"] = {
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
["Rapidité"] = {
4281,
4777,
20582,
},
["Hot Foot (TEST)"] = {
12,
},
["Swim Speed (TEST)"] = {
13,
},
["Drain de mana"] = {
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
["Etourdir"] = {
25,
2880,
9179,
24647,
27880,
},
["Bind Self (TEST)"] = {
26,
},
["Portail de Comté-de-l’Or"] = {
27,
},
["Téléportation à Comté-de-l’Or"] = {
31,
},
["Téléportation à la marche de l'Ouest"] = {
33,
},
["Téléportation au bois de la Pénombre"] = {
34,
},
["Téléportation à Elwynn"] = {
35,
},
["Choc martial"] = {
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
["Attaque sournoise"] = {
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
["Hâte"] = {
28701,
1213971,
1222393,
1222394,
1234792,
1234793,
},
["Invisibilité inférieure"] = {
7880,
},
["Justification"] = {
9452,
},
["Posture défensive"] = {
71,
1612,
5302,
7164,
},
["Coup de bouclier"] = {
72,
1671,
1672,
11972,
},
["Tir automatique"] = {
75,
1583,
413446,
},
["Carapace de tortue"] = {
77,
},
["Frappe héroïque"] = {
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
["Esquiver"] = {
81,
5941,
5942,
5943,
25071,
},
["Points de vie faibles"] = {
84,
},
["Marche-vent"] = {
87,
1630,
},
["Assaut sauvage"] = {
91,
1666,
},
["Démembrer"] = {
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
["Rugissement démoralisant"] = {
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
434356,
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
["Croc-en-jambe"] = {
101,
6772,
},
["Bloquer"] = {
107,
},
["Evade (DND)"] = {
108,
},
["Spell Deflection (NYI)"] = {
110,
},
["Arrêt du temps"] = {
111,
25158,
},
["Reflect Magic (TEST)"] = {
112,
},
["Chaînes de glace"] = {
520,
},
["Métamorphose"] = {
13323,
14621,
15534,
27760,
29848,
403789,
403816,
403873,
1236174,
1236290,
1320379,
1324187,
1324188,
1324189,
},
["Chute lente"] = {
1317675,
},
["Respiration aquatique"] = {
5227,
},
["Détection de l'invisibilité"] = {
8278,
9436,
11649,
},
["Bouclier de feu"] = {
2949,
8318,
8319,
11772,
11773,
},
["Guérison du familier"] = {
1117,
},
["Rénovation"] = {
890,
28807,
},
["Armure de givre"] = {
1200,
},
["Corruption"] = {
1107,
11673,
28829,
},
["Haches à une main"] = {
196,
15984,
1302994,
},
["Haches à deux mains"] = {
197,
1303007,
},
["Masses à une main"] = {
198,
1302997,
},
["Masses à deux mains"] = {
199,
1303001,
},
["Armes d'hast"] = {
200,
},
["Epées à une main"] = {
201,
1847,
},
["Epées à deux mains"] = {
202,
},
["Mains nues"] = {
203,
1303002,
},
["Défense"] = {
204,
},
["Bâtons"] = {
227,
15989,
1302999,
},
["Lenteur"] = {
10371,
},
["Charm (TEST)"] = {
260,
},
["Invocation d'un squelette"] = {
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
["Arcs"] = {
264,
15994,
1302995,
},
["Armes à feu"] = {
266,
1302996,
},
["Assaut sauvage II"] = {
302,
1667,
},
["Bouclier de foudre"] = {
28821,
},
["Vague de soins"] = {
538,
1354,
},
["Sarments"] = {
1281781,
},
["Immolation"] = {
8981,
9276,
},
["Provocation"] = {
3196,
29060,
467346,
473701,
1219541,
},
["Bouclier de terre"] = {
409947,
},
["Eclair"] = {
531,
1357,
15209,
},
["Aiguillon perfide"] = {
408,
8643,
8644,
27615,
1324474,
1324475,
},
["Peau d'ombre"] = {
2358,
},
["Chaîne d'éclairs"] = {
1340,
},
["Séisme"] = {
1348,
19798,
},
["Téléportation au Monastère"] = {
427,
},
["Téléportation à Ruisselune"] = {
428,
},
["Boisson"] = {
10250,
25696,
26261,
26402,
26473,
26475,
446714,
},
["Nourriture"] = {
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
["Restauration du mana"] = {
436,
1309726,
},
["Potion de soins"] = {
3458,
1244433,
1309725,
},
["Téléportation à l'abbaye de Comté-du-Nord"] = {
442,
},
["Téléportation à la caserne"] = {
443,
},
["Téléportation au phare"] = {
444,
},
["Téléportation à Darkshire"] = {
445,
},
["Téléportation au cimetière"] = {
446,
24237,
},
["Téléportation au tréant"] = {
447,
},
["Editor test spell 2"] = {
448,
},
["Fast Cast (NYI)"] = {
450,
},
["Apaisement"] = {
1243846,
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
["Délivrance de la malédiction mineure"] = {
1176,
},
["Réinitialisation"] = {
482,
},
["Déverrouillage de Khadgar"] = {
493,
},
["Protection divine"] = {
27778,
},
["Forme de félin"] = {
499,
768,
5759,
1230314,
1230711,
1309050,
},
["Armure de glace"] = {
506,
},
["Stupidité II"] = {
1203,
},
["Wyatt Test"] = {
11593,
12565,
},
["Invocation d'un ver"] = {
518,
25831,
25832,
},
["Loup fantôme"] = {
5389,
},
["SPELLDEFENSE (DND)"] = {
522,
},
["Guérison du poison"] = {
8947,
},
["Dissipation de la magie"] = {
615,
},
["Volonté inflexible"] = {
1306,
1307,
1308,
1364,
14522,
},
["Force permanente"] = {
1318,
1319,
1320,
1365,
},
["Annuler maladie"] = {
540,
},
["Résistance au Feu"] = {
1185,
1213,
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
},
["Gardien de feu"] = {
874,
},
["Marche sur l’eau"] = {
1310296,
},
["Esprit farouche"] = {
440631,
1245338,
1245340,
},
["Armure spirituelle"] = {
935,
1312,
1313,
1314,
2865,
},
["Rédemption"] = {
7329,
},
["Châtiment"] = {
19337,
},
["Oubli"] = {
12685,
20672,
},
["Invocation de nourriture"] = {
1250,
10146,
10147,
},
["Feu intérieur"] = {
624,
1254,
},
["Mot de l'ombre : Douleur"] = {
616,
1260,
},
["Prière de soins"] = {
618,
},
["Maîtrise de l'épée"] = {
601,
1012,
4287,
},
["Contrôle mental"] = {
627,
15690,
},
["Châtiment sacré"] = {
612,
},
["Soins inférieurs"] = {
613,
},
["Mot de l'ombre : Maladresse"] = {
1281,
1282,
},
["Malédiction d’Archimonde"] = {
625,
},
["Imposition des mains"] = {
28774,
},
["Lumière sacrée"] = {
664,
1027,
1240334,
},
["Bouclier divin"] = {
659,
},
["Ebullition"] = {
6210,
6211,
6212,
},
["Peur"] = {
663,
1262943,
},
["Commun"] = {
668,
},
["Orc"] = {
669,
},
["Taurahe"] = {
670,
},
["Darnassien"] = {
671,
},
["Nain"] = {
672,
},
["Ambidextrie"] = {
674,
413031,
1300344,
},
["Désarmement"] = {
676,
6713,
8379,
15752,
22691,
27581,
445282,
458880,
458881,
1225423,
1225428,
1236176,
1324558,
},
["Trait de l'ombre"] = {
721,
1089,
1406,
},
["Drain de vie"] = {
736,
},
["Coup railleur"] = {
694,
7400,
7402,
20559,
20560,
21008,
},
["Sommeil"] = {
423133,
423135,
423140,
423415,
425465,
425480,
450852,
460930,
1227435,
1228431,
1297748,
1311984,
},
["Eclair de feu"] = {
7832,
7833,
7834,
7835,
7886,
11764,
11765,
},
["Malédiction de faiblesse"] = {
1109,
},
["Garrot"] = {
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
["Invocation d'une succube"] = {
7729,
},
["Enchevêtrement"] = {
720,
731,
1121,
},
["Debuff Fire Resist (TEST)"] = {
739,
},
["Tranquillité"] = {
8920,
},
["Pulvérisation"] = {
742,
2676,
},
["Rets"] = {
745,
4167,
4782,
4783,
4785,
6027,
6028,
12023,
},
["Premiers soins"] = {
3273,
3274,
7924,
10846,
},
["Invocation d'images"] = {
747,
},
["Coup de bâton II (Désactivé)"] = {
748,
},
["Armure en plaques"] = {
750,
7109,
},
["Coup de bâton (Désactivé)"] = {
751,
},
["Coup de bâton IV (Désactivé)"] = {
752,
},
["Captation de vie"] = {
11698,
},
["Balayage"] = {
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
["Lucioles"] = {
784,
1286041,
},
["Pourfendre"] = {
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
["Récupération"] = {
9842,
9843,
25972,
28716,
1242979,
1248759,
1267060,
1290013,
},
["Forme d'arbre"] = {
22688,
},
["Abolir la magie"] = {
1437,
},
["Désengagement"] = {
781,
14272,
14273,
14344,
},
["Forme de voyage"] = {
783,
},
["Initialiser les Images"] = {
794,
},
["Enchaînement"] = {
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
["Téléportation des jumeaux"] = {
799,
800,
1217328,
1217333,
},
["Ferveur"] = {
445283,
445284,
},
["Brûlure de mana périodique"] = {
812,
},
["Language Thalassian (NYI)"] = {
813,
},
["Draconic (NYI)"] = {
814,
},
["Langue démoniaque"] = {
815,
462134,
},
["Language Titan (NYI)"] = {
816,
},
["Language Old Tongue (NYI)"] = {
817,
},
["Feu de camp basique"] = {
818,
1290,
1229737,
},
["Résistance"] = {
819,
4527,
4528,
4529,
4530,
4531,
4532,
4533,
11363,
12299,
13796,
16252,
20143,
},
["Régénération"] = {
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
["Méditation"] = {
821,
4517,
4518,
4519,
7198,
14521,
21894,
},
["Résistance à la magie"] = {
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
["Résistance à la Nature"] = {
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
},
["Equitation"] = {
824,
6743,
},
["Monte de loup"] = {
825,
6746,
},
["Monte de bélier"] = {
826,
6744,
},
["Monte d'un Destrier infernal"] = {
827,
},
["Monte de tigre"] = {
828,
6745,
},
["Crâne dur"] = {
829,
},
["Intrépide"] = {
830,
},
["Swimming (NYI)"] = {
831,
},
["EFFET DE CONNEXION"] = {
836,
},
["Forme éthérée"] = {
5390,
5392,
},
["Volée de coups sauvage"] = {
850,
1009,
25595,
},
["Buée III"] = {
1224,
},
["Mur protecteur"] = {
871,
15062,
29061,
1277424,
},
["Fureur élémentaire"] = {
16089,
},
["Exorcisme"] = {
931,
},
["Appel du familier"] = {
883,
23498,
27639,
},
["Elémentaire de feu"] = {
19773,
20563,
},
["Vol à la tire"] = {
921,
},
["Coup de tonnerre"] = {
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
["Gardien sacré"] = {
6231,
},
["Explosion mentale"] = {
6494,
},
["Rappel astral (groupe)"] = {
1353,
},
["Protection contre l'Ombre"] = {
977,
1279,
},
["Oeil de la bête"] = {
2899,
},
["Mot de l'ombre : Désarroi"] = {
5705,
6070,
},
["Force héroïque"] = {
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
["Plaie d’agonie"] = {
1029,
},
["Sceau de protection"] = {
1023,
},
["Sceau de fureur"] = {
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
["Forme aquatique"] = {
1066,
1446,
},
["Déchirure"] = {
1079,
9492,
9493,
9752,
9894,
9896,
1289141,
},
["Griffe"] = {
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
["Subjugation de démon"] = {
11727,
11728,
},
["Captation de mana"] = {
3710,
},
["Maîtrise de l’esquive"] = {
1114,
4751,
4752,
},
["Inferno"] = {
19695,
364837,
366430,
461087,
461108,
461110,
},
["Marque du fauve"] = {
5286,
5287,
8908,
},
["Coup critique"] = {
1132,
},
["Buée"] = {
1140,
},
["Aura d'illumination"] = {
1141,
},
["Purification"] = {
1314190,
16178,
1247252,
},
["Cri démoralisant"] = {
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
["Cri de défi"] = {
1161,
},
["Empathie des jumeaux"] = {
11592,
},
["Dagues"] = {
1180,
1303008,
},
["Invocation de rossignol"] = {
1186,
},
["Mot de l'ombre : Silence"] = {
1193,
1223,
},
["Buée II"] = {
1199,
},
["Résistance au Givre"] = {
1217,
1299,
3560,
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
},
["Tempête de glace II"] = {
1233,
},
["Mode Dieu de Tony"] = {
1234,
},
["Mot de pouvoir : Robustesse"] = {
10939,
10940,
},
["Mot sacré : Puissance"] = {
1246,
1247,
1248,
2769,
},
["Mot sacré : Protection"] = {
1262,
1263,
1264,
2772,
2773,
},
["Brûlure spirituelle"] = {
1321,
},
["Brûlure spirituelle II"] = {
1322,
},
["Brûlure spirituelle III"] = {
1323,
},
["Estropier"] = {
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
["Furie sanguinaire III"] = {
1330,
},
["Résistance à la Nature II"] = {
1332,
},
["Séisme II"] = {
1349,
},
["Brûlure spirituelle IV"] = {
1361,
},
["Brûlure spirituelle V"] = {
1362,
},
["Apprendre Invocation d'un chasseur corrompu"] = {
1373,
},
["Création de Pierre d'âme (mineure)"] = {
1377,
},
["Echos de Lordaeron"] = {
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
["Peur II"] = {
1398,
},
["Anti-Magie"] = {
1399,
},
["Fraction d'âme"] = {
1408,
},
["Fraction d'âme II"] = {
1409,
},
[" Inferno"] = {
1413,
},
["Léthargie"] = {
1417,
},
["Léthargie III"] = {
1419,
},
["Entraves des morts-vivants"] = {
1425,
},
["Poison lent"] = {
1426,
},
["Esprit des arcanes II"] = {
1468,
},
["Connexion"] = {
1477,
4090,
28830,
},
["Heurtoir"] = {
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
["Esprit ardent"] = {
1479,
13489,
14744,
},
["Abrutissement III"] = {
1483,
},
["Abrutissement IV"] = {
1484,
},
["Pistage des bêtes"] = {
1494,
5119,
1284017,
},
["Morsure de la mangouste"] = {
1495,
14269,
14270,
14271,
14342,
14343,
},
["Piège givrant"] = {
1285994,
1288851,
},
["GM Only OFF"] = {
1509,
},
["Salve"] = {
1540,
},
["Apprivoise une bête"] = {
1579,
},
["Tir réflexe"] = {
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
["Libérer le Maître"] = {
1528,
1568,
6969,
6970,
},
["Tir distant II"] = {
1536,
},
["Effet Nourrir le familier"] = {
1539,
},
["Fusée éclairante"] = {
1603,
},
["Tir critique"] = {
1544,
1545,
},
["Pleine vitesse"] = {
1557,
},
["Tir de lésion II"] = {
1558,
},
["Tir de lésion III"] = {
1559,
},
["Tir de lésion IV"] = {
1560,
},
["Tir de lésion V"] = {
1561,
},
["Ne pas réutiliser"] = {
1574,
},
["Nourrir le familier"] = {
1584,
6991,
},
["Amélioration du familier"] = {
1588,
},
["Résolution du chasseur"] = {
1602,
},
["Hébétement"] = {
1604,
5101,
15571,
450848,
},
["Coup à deux mains II"] = {
1631,
},
["Coup à deux mains IV"] = {
1632,
},
["Coup à deux mains V"] = {
1633,
},
["Coup à deux mains III"] = {
1634,
},
["Enrager"] = {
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
["Figeur II"] = {
1647,
},
["Figeur III"] = {
1650,
},
["Assaut sauvage III"] = {
1663,
1668,
},
["Assaut sauvage IV"] = {
1664,
1669,
},
["Assaut sauvage V"] = {
1665,
},
["Tourbillon"] = {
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
["Onde de choc"] = {
1698,
12734,
440488,
440497,
1232702,
},
["Coup puissant III"] = {
1708,
},
["Coup puissant IV"] = {
1709,
},
["Coup puissant II"] = {
1711,
},
["Brise-genou"] = {
1715,
7372,
7373,
9080,
26141,
26211,
27584,
1236177,
},
["Témérité"] = {
1719,
13847,
},
["Distraction"] = {
1725,
1232146,
},
["Coup défensif"] = {
1731,
},
["Coup défensif II"] = {
1732,
1734,
},
["Morale Boost (NYI)"] = {
1739,
},
["Dérobade"] = {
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
["Attaque pernicieuse"] = {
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
["Coup de pied"] = {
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
["Suriner"] = {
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
["Camouflage"] = {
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
["Frappe déstabilisante"] = {
1794,
},
["Frappe déstabilisante II"] = {
1795,
},
["Frappe déstabilisante III"] = {
1796,
},
["Frappe déstabilisante IV"] = {
1797,
},
["Frappe déstabilisante V"] = {
1798,
},
["Crochetage"] = {
1804,
1809,
1810,
6460,
6461,
6463,
6481,
6482,
},
["Attaque évasive"] = {
1817,
},
["Attaque évasive II"] = {
1818,
},
["Attaque évasive III"] = {
1819,
},
["Attaque évasive IV"] = {
1820,
},
["Attaque évasive V"] = {
1821,
},
["Griffure"] = {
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
["Jugement de sagesse intermédiaire"] = {
1826,
},
["Coup bas"] = {
1833,
6409,
14902,
},
["Prise de vitesse"] = {
1834,
},
["Désarmement de piège"] = {
1842,
},
["Détection des pièges"] = {
1846,
2836,
},
["Chant divinatoire"] = {
1848,
},
["Célérité"] = {
1850,
9821,
23099,
23100,
23109,
23110,
23111,
23112,
},
["Rendu muet"] = {
1852,
},
["Grondement"] = {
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
["Disparition"] = {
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
457437,
1231389,
1257057,
1285372,
},
["Chute amortie"] = {
1860,
18443,
1287669,
},
["Invocation d'un jeune de la Ruche'Zara"] = {
1881,
},
["Sceau de robustesse (NSE)"] = {
1885,
},
["Sceau de robustesse II (NSE)"] = {
1886,
},
["Sceau de robustesse III (NSE)"] = {
1887,
},
["Sceau de l'ombre"] = {
1893,
},
["Sceau de l'ombre II"] = {
1894,
},
["Sceau de feu *(NSE)"] = {
1895,
},
["Sceau de feu II *(NSE)"] = {
1896,
},
["Rafale sacrée"] = {
1900,
},
["Rafale sacrée II"] = {
1901,
},
["Rafale sacrée IV"] = {
1902,
},
["Rafale sacrée III"] = {
1904,
},
["Partage des pouvoirs"] = {
1905,
},
["Charge débilitante"] = {
1906,
},
["Aura de piété III"] = {
1907,
},
["Coup de bâton III (Désactivé)"] = {
1918,
},
["Coup de bâton V"] = {
1932,
},
["Nova tourbillonnante II"] = {
1933,
},
["Téléportation à Courbenclume"] = {
1936,
},
["Diablotin de feu"] = {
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
19569,
19570,
1271514,
1272982,
},
["Grand diablotin"] = {
1946,
},
["Grand diablotin de feu"] = {
1948,
},
["Diablotin du néant"] = {
1952,
},
["Transfert"] = {
1231199,
1231233,
1231235,
1231236,
1231237,
1231238,
1231239,
},
["Feinte"] = {
1966,
6768,
6995,
8637,
11303,
25976,
},
["Bombardement"] = {
1980,
},
["Feu II"] = {
1981,
},
["Feu III"] = {
1982,
},
["Feu IV"] = {
1983,
},
["Feu V"] = {
1984,
},
["Tir de précision"] = {
1985,
7030,
7031,
7032,
1310687,
1310785,
1310786,
},
["Flèche de dispersion"] = {
1988,
19503,
23601,
462666,
1324499,
},
["Flèche de dispersion II"] = {
1989,
},
["Flèche de dispersion III"] = {
1990,
},
["Flèche de dispersion IV"] = {
1991,
},
["Flèche de dispersion V"] = {
1992,
},
["Flèche assommante"] = {
1993,
},
["Flèche assommante II"] = {
1994,
},
["Flèche assommante III"] = {
1995,
},
["Tir à la hanche"] = {
1996,
},
["Tir à la hanche II"] = {
1997,
},
["Tir à la hanche III"] = {
1998,
},
["Tir à la tête"] = {
2000,
},
["Tir à la tête II"] = {
2001,
},
["Tir à la tête III"] = {
2002,
},
["Flèche-baîllon"] = {
2004,
},
["Forge"] = {
2018,
3100,
3538,
9785,
1240944,
1240955,
1240966,
1240979,
},
["Forgeron (Apprenti)"] = {
2020,
},
["Forgeron (compagnon)"] = {
2021,
},
["Soins supérieurs"] = {
25983,
28809,
1220910,
1220911,
},
["Assommer"] = {
2070,
6770,
11297,
1324482,
1324483,
1324484,
},
["Totem incendiaire"] = {
2075,
10439,
10440,
},
["Totem de lien terrestre"] = {
2076,
},
["Cécité"] = {
1303286,
1305855,
},
["Posture Rage (+3 Off/Déf)"] = {
2095,
},
["Eviscération"] = {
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
},
["Travail du cuir"] = {
2108,
3104,
3811,
10662,
1240950,
1240961,
1240972,
1240985,
},
["Maîtrise de la parade"] = {
2117,
4758,
4759,
},
["Choc de flammes"] = {
2125,
},
["Affinité avec le Sacré"] = {
2123,
4786,
5919,
5920,
},
["Gel"] = {
2132,
9454,
},
["Gel II"] = {
2133,
},
["Gel III"] = {
2134,
},
["Gel IV"] = {
2135,
},
["Trait de feu"] = {
29633,
1318432,
},
["Contresort"] = {
3576,
},
["Guérison"] = {
1221798,
1302605,
1302606,
},
["Tempête d'ombre périodique"] = {
2148,
},
["Bottes en cuir cousu main"] = {
2149,
},
["Renfort d'armure léger"] = {
2152,
},
["Pantalon en cuir cousu main"] = {
2153,
2338,
},
["Travail du cuir (compagnon)"] = {
2154,
},
["Apprenti artisan du cuir"] = {
2155,
},
["Cape élégante en cuir"] = {
2159,
},
["Gilet en cuir estampé"] = {
2160,
},
["Bottes en cuir estampé"] = {
2161,
},
["Cape en cuir estampé"] = {
2162,
},
["Renfort d'armure moyen"] = {
2165,
},
["Armure en cuir raffermi"] = {
2166,
},
["Bottes en cuir gris"] = {
2167,
},
["Cape noire en cuir"] = {
2168,
},
["Alchimie"] = {
2259,
3101,
3464,
11611,
1240943,
1240954,
1240965,
1240977,
},
["Apprenti alchimiste"] = {
2275,
},
["Alchimiste (compagnon)"] = {
2280,
},
["Élixir de Force mineure"] = {
2329,
1245250,
},
["Potion de mana mineure"] = {
2331,
2339,
},
["Potion de régénération mineure"] = {
2332,
},
["Potion de soins inférieure"] = {
2341,
1244432,
},
["Recette : Elixir de Robustesse mineure"] = {
2363,
},
["Herboristerie"] = {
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
["Force inférieure"] = {
3161,
3162,
13371,
},
["Potion de régénération"] = {
2597,
2599,
2600,
},
["Herboristerie d’apprenti"] = {
2372,
},
["Herboristerie de compagnon"] = {
2373,
},
["Agilité inférieure"] = {
3157,
3158,
13364,
1248403,
},
["Intelligence inférieure"] = {
2376,
3165,
7773,
13363,
},
["Vie"] = {
461312,
},
["Vitesse"] = {
17498,
1309728,
1328947,
},
["Générique"] = {
2382,
9125,
},
["Découverte d'herbes"] = {
2383,
8387,
},
["Gilet marron en lin"] = {
2385,
2996,
},
["Bottes en lin"] = {
2386,
},
["Cape en lin"] = {
2387,
},
["Chemise rouge en lin"] = {
2392,
},
["Chemise blanche en lin"] = {
2393,
},
["Chemise bleue en lin"] = {
2394,
},
["Gilet barbare en lin"] = {
2395,
},
["Chemise verte en lin"] = {
2396,
},
["Cape en lin renforcé"] = {
2397,
},
["Gilet vert en laine"] = {
2399,
},
["Transfert du pouvoir"] = {
2400,
},
["Bottes en laine"] = {
2401,
},
["Cape en laine"] = {
2402,
},
["Chemise grise en laine"] = {
2406,
},
["Repéré"] = {
2425,
},
["Camouflage de base"] = {
2426,
},
["Diversion"] = {
2432,
},
["Diversion II"] = {
2433,
},
["Diversion III"] = {
2434,
},
["Diversion IV"] = {
2435,
},
["Diversion V"] = {
2436,
},
["Coup fracassant"] = {
2442,
},
["Coup fracassant II"] = {
2443,
},
["Coup fracassant III"] = {
2444,
},
["Coup fracassant IV"] = {
2445,
},
["Coup fracassant V"] = {
2446,
},
["Assaut téméraire"] = {
2452,
},
["Assaut téméraire II"] = {
2453,
},
["Assaut téméraire III"] = {
2454,
},
["Assaut téméraire IV"] = {
2455,
},
["Assaut téméraire V"] = {
2456,
},
["Posture de combat"] = {
2457,
7165,
},
["Posture berserker"] = {
2458,
7366,
},
["Posture offensive"] = {
2469,
2470,
},
["Posture agressive II"] = {
2473,
},
["Cible sans honneur"] = {
2479,
},
["Tir à l'arc"] = {
2480,
},
["Découverte de trésors"] = {
2481,
},
["Coup étourdissant"] = {
2507,
5726,
5727,
},
["Coup étourdissant II"] = {
2508,
},
["Coup étourdissant III"] = {
2509,
},
["Coup étourdissant IV"] = {
2510,
},
["Coup étourdissant V"] = {
2511,
},
["Frappe divine"] = {
2512,
2513,
2514,
2515,
2516,
},
["Inquisition"] = {
2537,
8823,
8824,
10336,
10337,
14517,
14518,
17281,
1234893,
1236182,
},
["Viande de loup grillée"] = {
2538,
},
["Viande de loup épicée"] = {
2539,
},
["Viande de sanglier rôtie"] = {
2540,
},
["Steak de coyote"] = {
2541,
},
["Beignet de crabe"] = {
2544,
},
["Côtes de porc séchées"] = {
2546,
},
["Cuisine"] = {
2550,
3102,
3413,
18260,
1240945,
1240956,
1240967,
1240980,
},
["Apprenti cuisinier"] = {
2551,
},
["Cuisinier (expert)"] = {
2552,
},
["Esquiver !"] = {
2564,
},
["Maîtrise du blocage"] = {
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
["Armes de jet"] = {
2567,
1303009,
},
["Parade !"] = {
2569,
2850,
},
["Minage"] = {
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
["Découverte de gisements"] = {
2580,
8388,
},
["Minage d’apprenti"] = {
2581,
},
["Minage de compagnon"] = {
2582,
},
["Attente de résurrection"] = {
2584,
21989,
1234325,
},
["Eye of Kilrogg Passive (DND)"] = {
2585,
},
["Toucher de la Griffe noire"] = {
2596,
},
["Rejuvenation (OLD)"] = {
2598,
},
["Affûtage de lame"] = {
2605,
},
["Horion"] = {
28159,
},
["Tempête de foudre"] = {
2620,
2621,
6059,
},
["Estocade (Désactivé)"] = {
2627,
},
["Estocade II (Désactivé)"] = {
2628,
},
["Estocade III (Désactivé)"] = {
2629,
},
["Estocade IV (Désactivé)"] = {
2630,
},
["Estocade IV"] = {
2634,
},
["Tueur de bête"] = {
2635,
4631,
4632,
4633,
4634,
4635,
4636,
},
["Estocade V"] = {
2636,
},
["Renvoyer le familier"] = {
2641,
},
["Flèches multiples"] = {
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
["Grâce d'Elune"] = {
19357,
},
["Toucher de faiblesse"] = {
19318,
19323,
459714,
},
["Summon Tamed (TEST)"] = {
2654,
},
["Fondre"] = {
2656,
},
["Fonte du cuivre"] = {
2657,
},
["Fonte de l'argent"] = {
2658,
},
["Fonte du bronze"] = {
2659,
},
["Pierre à aiguiser brute"] = {
2660,
},
["Ceinture en anneaux de cuivre"] = {
2661,
2744,
},
["Pantalon en anneaux de cuivre"] = {
2662,
2743,
},
["Bracelets en cuivre"] = {
2663,
},
["Brassards runiques en cuivre"] = {
2664,
},
["Pierre à aiguiser grossière"] = {
2665,
},
["Ceinture runique en cuivre"] = {
2666,
},
["Jambières grossières en bronze"] = {
2668,
},
["Cuirasse grossière en bronze"] = {
2670,
2750,
},
["Brassards guillochés en bronze"] = {
2672,
},
["Pierre à aiguiser lourde"] = {
2674,
},
["Cuirasse en argent lumineux"] = {
2675,
},
["Marteau sacré"] = {
2678,
2683,
2684,
2685,
2686,
3744,
},
["Rage sanguinaire"] = {
2687,
29131,
},
["Brûlure de mana"] = {
4091,
},
["Bâton sacré III"] = {
2694,
},
["Choc"] = {
2698,
2703,
2704,
2705,
2706,
3598,
18944,
1331318,
},
["Bâton spirituel"] = {
2708,
},
["Bâton spirituel II"] = {
2713,
},
["Bâton spirituel III"] = {
2714,
},
["Bâton spirituel IV"] = {
2715,
},
["Bâton spirituel V"] = {
2716,
},
["Dague de l'ombre"] = {
2718,
},
["Dague de l'ombre II"] = {
2723,
},
["Dague de l'ombre III"] = {
2724,
},
["Dague de l'ombre IV"] = {
2725,
},
["Dague de l'ombre V"] = {
2726,
},
["Bâton de l'ombre"] = {
2732,
},
["Bâton de l'ombre II"] = {
2733,
},
["Bâton de l'ombre III"] = {
2734,
},
["Bâton de l'ombre IV"] = {
2735,
},
["Bâton de l'ombre V"] = {
2736,
},
["Masse en cuivre"] = {
2737,
},
["Hache en cuivre"] = {
2738,
},
["Epée courte en cuivre"] = {
2739,
},
["Masse en bronze"] = {
2740,
},
["Hache en bronze"] = {
2741,
},
["Epée courte en bronze"] = {
2742,
},
["INVIS Only ON"] = {
2763,
},
["Lancer"] = {
2764,
10277,
15607,
15795,
16000,
19785,
22887,
1231431,
},
["SHOWLABEL Only ON"] = {
2765,
},
["KJORDAN (TEST)"] = {
2766,
},
["Délivrance de la malédiction"] = {
2786,
},
["Sceau de givre"] = {
2810,
},
["Sceau de givre II"] = {
2811,
},
["Barque du destin"] = {
2816,
},
["Apprendre Barque du destin"] = {
2817,
},
["Poison mortel"] = {
2835,
25974,
},
["Poison mortel II"] = {
2837,
},
["Coup de tonnerre périodique"] = {
2834,
},
["Douleur progressive"] = {
2838,
},
["Angoisse progressive"] = {
2840,
},
["Tourment progressif"] = {
2841,
},
["Poisons"] = {
2842,
2995,
364159,
1298494,
},
["Chant de régénération III"] = {
2857,
},
["Chant de régénération V"] = {
2859,
},
["Résistance au Feu II"] = {
2869,
},
["Cuir léger"] = {
2881,
},
["Feu stellaire"] = {
9877,
},
["(OLD) Magic Focus"] = {
2916,
4810,
},
["Attaque paralysante"] = {
2923,
},
["Attaque paralysante II"] = {
2927,
},
["Attaque paralysante III"] = {
2928,
},
["Attaque paralysante IV"] = {
2929,
},
["Peste dévorante"] = {
459713,
1219275,
},
["Sombre sacrifice"] = {
2946,
},
["Brûlure"] = {
1227177,
},
["Anti-Sacré"] = {
2950,
},
["Rouleau d'étoffe de lin"] = {
2963,
},
["Rouleau d'étoffe de laine"] = {
2964,
},
["Aura Leech (PT)"] = {
2969,
},
["Attaque du raptor"] = {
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
["Coupure d'ailes"] = {
2974,
14267,
14268,
14340,
27633,
},
["Sprint"] = {
2983,
8696,
11305,
26542,
26543,
},
["Tir à la tête IV"] = {
3006,
},
["Tir distant III"] = {
3007,
},
["Flèche de feu"] = {
29624,
},
["Salve II"] = {
3013,
},
["Bombardement II"] = {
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
["Ut. Pierre d'âme"] = {
3026,
20758,
20759,
20760,
20761,
},
["Précision"] = {
3039,
3040,
3041,
3042,
3669,
13705,
20189,
456382,
1225295,
1306578,
1306583,
},
["Tir rapide"] = {
28755,
1227772,
},
["Détection"] = {
3050,
},
["Mot sacré : Bouclier"] = {
3084,
},
["Caillou brut"] = {
3115,
},
["Caillou grossier"] = {
3116,
},
["Caillou lourd"] = {
3117,
},
["Forme d'arbre (passif)"] = {
3122,
},
["Parade"] = {
3124,
3127,
18848,
18849,
23547,
23548,
},
["Souffle de givre"] = {
30101,
},
["Souffle glacial"] = {
1314858,
},
["Grognement d'intimidation"] = {
3146,
},
["Pourfendre la chair"] = {
3147,
1236125,
1309069,
},
["Trépanation"] = {
3148,
9791,
16172,
},
["Hurlement furieux"] = {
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
["Rage"] = {
16789,
1231242,
1231324,
},
["Faim insatiable"] = {
3151,
},
["Agilité"] = {
3159,
11330,
13365,
},
["Force"] = {
3163,
11331,
13372,
23793,
},
["Intelligence"] = {
3167,
3168,
11393,
13366,
13606,
23798,
},
["Élixir de sang de Troll mineur"] = {
3170,
},
["Elixir de Sagesse"] = {
3171,
},
["Potion de mana inférieure"] = {
3173,
},
["Élixir de sang de Troll inférieur"] = {
3176,
},
["Élixir de défense inférieure"] = {
3177,
},
["Recette : Potion d'invulnérabilité limitée"] = {
3183,
},
["Suriner Immobiliser Test"] = {
3232,
},
["Mauvais oeil"] = {
3233,
},
["Réflexes vifs"] = {
3238,
5990,
6264,
},
["Explosion sanglante"] = {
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
["Collecte de vie"] = {
3243,
},
["Poulet"] = {
3245,
},
["Poulet autre"] = {
3246,
},
["Douleur déchirante"] = {
3247,
},
["Blocage amélioré"] = {
3248,
3418,
3419,
3639,
446356,
},
["Lambeau"] = {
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
["Effet Bouclier de fracas"] = {
3260,
},
["Enflammer"] = {
11119,
},
["Hurlement sanguinaire"] = {
3264,
448107,
},
["Bandage en lin"] = {
3275,
},
["Bandage épais en lin"] = {
3276,
3281,
},
["Bandage en laine"] = {
3277,
},
["Bandage épais en laine"] = {
3278,
},
["Apprenti secouriste"] = {
3279,
},
["Premiers soins (compagnon)"] = {
3280,
},
["Bouclier de fracas"] = {
3284,
},
["Lier"] = {
3286,
},
["Forme de goule"] = {
3287,
},
["Lourde épée large en cuivre"] = {
3292,
},
["Hache de guerre en cuivre"] = {
3293,
},
["Hache de guerre lourde"] = {
3294,
3300,
},
["Masse lourde en bronze"] = {
3296,
},
["Fonte de l'étain"] = {
3304,
},
["Fonte du fer"] = {
3307,
},
["Fonte de l'or"] = {
3308,
},
["Bottes en anneaux de cuivre"] = {
3319,
},
["Silex à aiguiser brut"] = {
3320,
},
["Gantelets runiques en cuivre"] = {
3323,
},
["Pantalon runique en cuivre"] = {
3324,
},
["Silex à aiguiser grossier"] = {
3326,
},
["Epaulières grossières en bronze"] = {
3328,
},
["Créature - Forme de Grenouille"] = {
3329,
},
["Bottes en bronze argenté"] = {
3331,
},
["Gantelets en bronze argenté"] = {
3333,
},
["Silex à aiguiser lourd"] = {
3337,
3348,
},
["Malédiction de l’oeil"] = {
3360,
10651,
10653,
},
["Invocation d’un faux PNJ"] = {
3361,
},
["Ouverture"] = {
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
["Potion de force II"] = {
3369,
},
["Boutoir"] = {
3385,
25999,
},
["Lances"] = {
3386,
15990,
},
["Poison de drain mortel"] = {
3388,
},
["Gardien de l'oeil"] = {
3389,
},
["Apparition d'Helcular"] = {
3390,
},
["Rosser"] = {
3391,
1290533,
3417,
8876,
12787,
},
["Dévoreur de chair"] = {
3393,
3394,
4279,
4280,
4750,
},
["Poison affaiblissant"] = {
3420,
},
["Cuisinier (compagnon)"] = {
3412,
},
["Fureur démoniaque"] = {
3416,
},
["Poison affaiblissant II"] = {
3421,
},
["Hurlement corrompu"] = {
3424,
},
["Invocation de vers mangeurs de chair"] = {
3428,
},
["MACESTAFFSPECIAL (DND)"] = {
3440,
},
["Potion d'Invisibilité inférieure"] = {
3448,
},
["Potion de mana"] = {
3452,
},
["Recette : élixir de sang de troll puissant"] = {
3456,
},
["Alchimiste (expert)"] = {
3465,
},
["Résurrection de Gangretrombe"] = {
3488,
},
["Rage frénétique"] = {
3490,
},
["Grand couteau en bronze"] = {
3491,
},
["Invocation de paresse"] = {
3499,
},
["Bracelets en fer émeraude"] = {
3501,
},
["Heaume en fer émeraude"] = {
3502,
},
["Jambières en fer émeraude"] = {
3506,
},
["Haubert en fer émeraude"] = {
3508,
},
["Sloth passif"] = {
3509,
},
["Effet Sloth"] = {
3510,
},
["Limace passive"] = {
3512,
},
["Mélasse"] = {
3514,
},
["Invocation d'une limace"] = {
3527,
},
["Servants de Malathrom"] = {
3537,
},
["Forgeron (expert)"] = {
3539,
},
["Souvenirs enrageants"] = {
3547,
},
["Tape-crâne"] = {
3551,
15621,
1318182,
},
["Téléportation : Forgefer"] = {
27597,
},
["Téléportation : Fossoyeuse"] = {
3577,
27598,
},
["Minage d’expert"] = {
3568,
},
["Fonte de l'acier"] = {
3569,
},
["Herboristerie d’expert"] = {
3571,
},
["Peau de roche"] = {
3574,
447892,
},
["Retour de flammes"] = {
3582,
446489,
},
["Hurlement assourdissant"] = {
447589,
},
["Douleur accablante"] = {
3603,
},
["Déchirure du tendon"] = {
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
["Invocation d'un golem télécommandé"] = {
3605,
},
["Attaque"] = {
6603,
7389,
8386,
88163,
458491,
},
["Poison paralysant"] = {
3609,
},
["Serviteur de Morganth"] = {
3611,
},
["Familier Bloodscalp"] = {
3612,
},
["Poison Proc"] = {
3616,
7276,
11919,
11959,
13299,
},
["Suicide silencieux"] = {
3617,
},
["Auto-immobilisation"] = {
3618,
20548,
23973,
24883,
25900,
1270585,
1290732,
},
["Familier Skullsplitter"] = {
3621,
},
["Rage bestiale III"] = {
3630,
},
["Regard de cristal"] = {
3635,
},
["Léthargie cristalline"] = {
3636,
},
["Blocage amélioré III"] = {
3637,
},
["Parler avec les têtes"] = {
3644,
},
["Boue projetée"] = {
3650,
},
["Bouclier réflecteur"] = {
3651,
10831,
},
["Esprit d'antan"] = {
3653,
},
["Invocation d'un défenseur"] = {
3655,
},
["Invocation d'un garde des sorts"] = {
3657,
},
["Invocation d'un théurge"] = {
3658,
},
["Vision de mage"] = {
3659,
},
["Créer une Gemme d'âme"] = {
3660,
},
["Pierre brisante"] = {
3671,
},
["Pierre effritée"] = {
3672,
},
["Réduit en gravats"] = {
3673,
},
["Flèche noire"] = {
20734,
},
["Rituel des ténèbres"] = {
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
["Rituel des ténèbres II"] = {
3715,
},
["Tourment"] = {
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
["Lancer une Bombe du Syndicat"] = {
3720,
},
["Téléportation Autel des Marées"] = {
3721,
},
["Invocation d'un spectre du syndicat"] = {
3722,
},
["Initialiser l'Image"] = {
3730,
},
["Respiration démoniaque"] = {
3733,
},
["Résistance au Sacré"] = {
3741,
4540,
4541,
4542,
4543,
4544,
4545,
4546,
},
["Ceinture en cuir cousu main"] = {
3753,
},
["Sac en lin"] = {
3755,
},
["Gants en cuir estampé"] = {
3756,
},
["Sac en laine"] = {
3757,
3785,
},
["Pantalon en cuir estampé"] = {
3759,
3786,
},
["Cape d'homme des collines"] = {
3760,
3787,
},
["Tunique élégante en cuir"] = {
3761,
},
["Ceinture élégante en cuir"] = {
3763,
},
["Gants d'homme des collines en cuir"] = {
3764,
},
["Ceinture noire en cuir"] = {
3766,
},
["Epaulières d'homme des collines"] = {
3768,
},
["Gants en cuir raffermi"] = {
3770,
},
["Ceinture verte en cuir"] = {
3774,
},
["Brassards verts en cuir"] = {
3776,
},
["Renfort d'armure lourd"] = {
3780,
3781,
},
["Travail du cuir (expert)"] = {
3812,
},
["Petit sac en soie"] = {
3813,
},
["Nuage empoisonné"] = {
1291274,
28240,
1291313,
},
["Peau légère traitée"] = {
3816,
3821,
},
["Peau moyenne traitée"] = {
3817,
3819,
},
["Peau lourde traitée"] = {
3818,
3820,
},
["Lancer Bombe de proximité"] = {
3823,
},
["Garde de Laze"] = {
3827,
},
["Rouleau d'étoffe de soie"] = {
3839,
},
["Gants en lin épais"] = {
3840,
},
["Brassards verts en lin"] = {
3841,
},
["Culottes en lin cousu main"] = {
3842,
},
["Gants en laine épaisse"] = {
3843,
},
["Bottes en lin à semelle souple"] = {
3845,
},
["Epaulières à double couture en laine"] = {
3848,
},
["Pantalon en laine épaisse"] = {
3850,
},
["Gants de méditation"] = {
3852,
},
["Gants azur en soie"] = {
8838,
},
["Bottes en soie d'araignée"] = {
3855,
},
["Gilet azur en soie"] = {
3859,
},
["Longue cape en soie"] = {
3861,
439094,
439095,
},
["Rouleau de tisse-mage"] = {
3865,
},
["Chemise rouge d'apparat"] = {
3866,
},
["Chemise blanche habillée"] = {
3871,
},
["Patron : Chaperon des ombres"] = {
3900,
},
["Patron : Ceinture de l'araignée"] = {
3903,
},
["Couture"] = {
3908,
3909,
3910,
12180,
1240953,
1240964,
1240976,
1240988,
},
["Couture d’apprenti"] = {
3911,
},
["Couture de compagnon"] = {
3912,
},
["Couture d’expert"] = {
3913,
},
["Pantalon marron en lin"] = {
3914,
},
["Chemise marron en lin"] = {
3915,
},
["Poudre d'explosion basique"] = {
3918,
},
["Dynamite basique"] = {
3919,
},
["Balle légère fabriquée"] = {
3920,
},
["PÉRIMÉ Projectile durci"] = {
3921,
},
["Poignée de boulons en cuivre"] = {
3922,
},
["Bombe grossière en cuivre"] = {
3923,
},
["Tube en cuivre"] = {
3924,
},
["Espingole grossière"] = {
3925,
},
["Modulateur en cuivre"] = {
3926,
},
["Poudre d'explosion grossière"] = {
3929,
},
["Balle lourde fabriquée"] = {
3930,
},
["Dynamite grossière"] = {
3931,
3994,
},
["Leurre"] = {
3932,
1313907,
3995,
1306781,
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
["Lunettes de tigre volant"] = {
3934,
},
["Tromblon mortel"] = {
3936,
},
["Grande bombe en cuivre"] = {
3937,
},
["Tube de bronze"] = {
3938,
4000,
},
["Petite bombe en bronze"] = {
3941,
},
["Bidule bourdonnant en bronze"] = {
3942,
},
["Poudre d'explosion majeure"] = {
3945,
},
["Dynamite puissante"] = {
3946,
},
["Balle dure fabriquée"] = {
3947,
},
["Fusil plaqué argent"] = {
3949,
},
["Grande bombe en bronze"] = {
3950,
},
["Recombobulateur mineur"] = {
4011,
},
["Structure en bronze"] = {
3953,
},
["Mouton explosif"] = {
3955,
8209,
1236266,
},
["Lunettes teintées vertes"] = {
3956,
},
["Contrefiche en fer"] = {
3958,
},
["Rayon discombobulateur"] = {
11595,
},
["Gyrochronatome"] = {
3961,
},
["Grenade en fer"] = {
3962,
},
["Kit de moissonneur compact"] = {
3963,
},
["PÉRIMÉ BKP \"Impact\""] = {
3964,
},
["Leurre perfectionné"] = {
3965,
4049,
},
["Grande bombe en fer"] = {
3967,
},
["Mine gobeline"] = {
10837,
21688,
},
["Petit dragon mécanique"] = {
23051,
},
["Contact en argent"] = {
3973,
},
["Lunette basique"] = {
3977,
},
["Lunette standard"] = {
3978,
},
["Ingénieur"] = {
4036,
4037,
4038,
12656,
},
["Apprenti ingénieur"] = {
4039,
},
["Ingénieur  (compagnon)"] = {
4040,
},
["Ingénieur (expert)"] = {
4041,
},
["Détonation"] = {
1231292,
},
["Leurre passif"] = {
4044,
},
["Effet Leurre"] = {
4045,
},
["Leurre perfectionné passif"] = {
4048,
},
["Mouton explosif passif"] = {
4051,
1236267,
},
["Invocation d'un mouton explosif"] = {
4052,
},
["Annuler Transformation"] = {
4058,
},
["Transformation du mage de l'ombre d'Argus"] = {
4063,
},
["Gardien"] = {
4070,
},
["Moissonneur compact"] = {
7979,
},
["Evasion"] = {
4086,
5277,
15087,
},
["Malédiction de fragilité"] = {
4089,
},
["Effet Apparition Leurre perfectionné"] = {
4092,
},
["Reconstruction"] = {
4093,
},
["Morsure enragée"] = {
4101,
4731,
1231317,
},
["Encorner"] = {
4102,
4733,
417145,
},
["Vol du faucon pèlerin"] = {
4104,
4736,
},
["Galop rapide"] = {
4105,
4766,
6017,
},
["Carapace"] = {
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
["Contusion"] = {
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
437751,
438567,
},
["Festin"] = {
4142,
4143,
4768,
},
["Poison de l’araignée"] = {
4144,
4425,
},
["Hurlement enragé"] = {
4146,
4147,
4815,
},
["Grondement puissant"] = {
4148,
4715,
},
["Cuir épais"] = {
4149,
4734,
20650,
},
["Aveugleur"] = {
4150,
4317,
4737,
},
["La ruse du raptor"] = {
4153,
},
["Férocité"] = {
4154,
4740,
16934,
456339,
},
["Pinces acérées"] = {
4159,
4746,
},
["Morsure éclair"] = {
4160,
4161,
4748,
},
["Lancer de rocher"] = {
4164,
4775,
4776,
1267143,
1294171,
},
["Lancer de rocher II"] = {
4165,
},
["Vulnérable"] = {
4166,
4769,
470495,
},
["Rets II"] = {
4168,
},
["Rets III"] = {
4169,
},
["Agilité du chat"] = {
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
["Endurance supérieure"] = {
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
["Intelligence renforcée"] = {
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
["Langue guérisseuse"] = {
4807,
4808,
},
["Esprit indomptable"] = {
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
["Rugissement puissant"] = {
4238,
4732,
22686,
1214028,
},
["Blessure mortelle"] = {
4240,
4241,
4735,
16411,
25646,
28467,
1229005,
},
["Harcèlement"] = {
4242,
5998,
23162,
23163,
23164,
23165,
23166,
23167,
},
["Effet Harcèlement"] = {
4243,
},
["Effet Plaie ouverte"] = {
4244,
},
["Plaie ouverte"] = {
4245,
4741,
6000,
1230102,
},
["Pinces de saisie"] = {
4246,
4747,
},
["Prouesse physique"] = {
4247,
4248,
4249,
4250,
4251,
4252,
4253,
4262,
},
["OLDProuesse physique"] = {
4254,
},
["Acuité mentale"] = {
4263,
4264,
4265,
4266,
4267,
4268,
4269,
4270,
},
["Piétinement"] = {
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
["Taille-tendon"] = {
4284,
4285,
4770,
},
["Crachat empoisonné"] = {
4804,
},
["Maîtrise de la hache"] = {
4289,
4290,
},
["Maîtrise de la masse"] = {
4293,
4294,
},
["Maîtrise de la Dague"] = {
4297,
4298,
},
["Habileté à l’épée"] = {
4301,
4302,
4303,
4304,
4305,
4306,
},
["Habileté à la hache"] = {
4307,
4308,
4309,
},
["Présence du trotteur"] = {
4312,
4814,
},
["Gueule enragée"] = {
4315,
4316,
4816,
},
["Enchantement de l’agate azur"] = {
4319,
},
["Test de Stase"] = {
4321,
},
["Habileté à la masse"] = {
4328,
4329,
4330,
},
["Spécialisation Hache"] = {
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
["Spécialisation Epée"] = {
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
},
["Spécialisation Masse"] = {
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
["Spécialisation Dague"] = {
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
["Maîtrise de la Hache 2M"] = {
4398,
4400,
},
["Maîtrise de la Masse 2M"] = {
4402,
4405,
},
["Maîtrise de l'Epée 2M"] = {
4406,
4408,
},
["Maîtrise du Bâton"] = {
4410,
4412,
},
["Habileté à la Hache 2M"] = {
4414,
4416,
4417,
},
["Puissance d'attaque (Epée 2M)"] = {
4418,
4420,
4421,
4423,
},
["Habileté à la Masse 2M"] = {
4426,
4428,
4429,
},
["Habileté en mêlée"] = {
4433,
4435,
4437,
},
["Spécialisation Hache 2M"] = {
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
["Spécialisation Epée 2M"] = {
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
["Spécialisation Masse 2M"] = {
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
["Spécialisation Bâton"] = {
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
["Effet Apparition Leurre"] = {
4507,
},
["Changement de phase"] = {
4511,
4630,
8611,
8612,
461637,
469605,
},
["Grand balayage"] = {
4520,
6749,
},
["Immolation démoniaque"] = {
4524,
},
["Immolation démoniaque passive"] = {
4525,
},
["Dissipation de groupe"] = {
4526,
},
["Force des âges"] = {
4539,
},
["Résistance à l'Ombre"] = {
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
},
["Beast Slayer (OLD)"] = {
4637,
},
["Tueur de démon"] = {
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
["Tueur de dragons"] = {
4661,
4662,
4663,
4664,
4665,
4666,
456348,
},
["Dragon Slayer (OLD)"] = {
4667,
4668,
},
["Tueur d’élémentaires"] = {
4678,
4680,
4681,
4683,
4684,
4685,
24991,
456349,
},
["Elemental Slayer (OLD)"] = {
4687,
4688,
},
["Tueur de géant"] = {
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
["Tueur de morts-vivants"] = {
4714,
4717,
4718,
4719,
4720,
4721,
4722,
456344,
1218479,
1218587,
1219291,
1219370,
1219375,
1219485,
1226739,
},
["Undead Slayer (OLD)"] = {
4723,
},
["Réflexes éclairs"] = {
4778,
4780,
5682,
5683,
5684,
5685,
5686,
5687,
19168,
},
["Affinité avec le Feu"] = {
4788,
4790,
5842,
5843,
},
["Affinité avec la Nature"] = {
4792,
4794,
5819,
5822,
5826,
},
["Affinité avec le Givre"] = {
4796,
4798,
5872,
5873,
},
["Téléportation"] = {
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
["Crachat de diversion"] = {
4805,
4806,
},
["(Old) Magic Focus"] = {
4811,
},
["Spécialisation (Feu)"] = {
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
},
["Spécialisation (Nature)"] = {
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
["Spécialisation (Givre)"] = {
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
},
["Spécialisation (Ombre)"] = {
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
["Maîtrise de l'Arc"] = {
4896,
4897,
},
["Maîtrise des Armes à feu"] = {
4900,
4902,
},
["Maîtrise des Armes de jet"] = {
4904,
4907,
},
["Habileté à l'Arme de jet"] = {
4909,
},
["Habileté à l'Arme de jet II"] = {
4913,
},
["Habileté à l'Arme de jet III"] = {
4914,
},
["Puissance d'attaque (Arc)"] = {
4915,
4917,
4918,
4920,
},
["Puissance d'attaque (Arme à feu)"] = {
4921,
4922,
4923,
4924,
},
["Invocation d'un exilé grimpeur"] = {
4928,
},
["Invocation d'un exilé ardent"] = {
4929,
},
["Invocation d'un exilé foudroyant"] = {
4930,
},
["Invocation d'un exilé grondant"] = {
4931,
},
["Gardien de Myzrael"] = {
4932,
},
["Forme prismatique : Feu"] = {
4933,
},
["Forme prismatique : Terre"] = {
4934,
},
["Forme prismatique : Eau"] = {
4935,
},
["Forme prismatique : Tonnerre"] = {
4936,
},
["Invocation des exilés prismatiques"] = {
4937,
},
["Séisme de Myzrael"] = {
4938,
},
["Invocation d'un loup apprivoisé"] = {
4946,
},
["Coup sournois magique"] = {
4947,
},
["Invocation des marionnettes d'Helcular"] = {
4950,
},
["Marionnettes d'Helcular (passif)"] = {
4951,
},
["Gardien d'Helcular"] = {
4952,
},
["Poing de pierre"] = {
4955,
},
["Rets enveloppants"] = {
4962,
},
["Extraire de la terre"] = {
4970,
},
["Gardien guérisseur"] = {
4971,
5605,
6274,
11899,
438335,
},
["Gardien guérisseur V (passif)"] = {
4972,
11901,
},
["Remplissage"] = {
9582,
},
["Gardien de flammes rapide"] = {
4979,
},
["Gardien de givre rapide"] = {
4980,
},
["Créer un Totem de purification"] = {
4983,
},
["Sacrifice d’Hammertoe"] = {
4984,
},
["Invocation de l’esprit d’Hammertoe"] = {
4985,
},
["Invisible"] = {
4986,
14093,
},
["Epuration"] = {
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
["[PH] Téléportation à Fossoyeuse"] = {
5000,
},
["Invocation de Lotwil"] = {
5001,
},
["Invocation de Lotwil terminée"] = {
5002,
},
["Bunyaniser"] = {
5003,
},
["Baguettes"] = {
5009,
1303011,
},
["Arbalètes"] = {
5011,
1303010,
},
["Poison de Rhinag"] = {
5012,
},
["Aura de soins"] = {
5016,
5607,
6275,
11900,
15870,
},
["Transe divinatoire"] = {
5017,
364156,
},
["Tir"] = {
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
["Création de l'Eau des Prophètes"] = {
5026,
},
["Perturbation"] = {
1240830,
},
["Venin de scorpion mineur"] = {
5104,
5399,
},
["Eclair de cristal"] = {
5106,
},
["Invocation d'une flamme vive"] = {
5110,
},
["Flamme vive (passif)"] = {
5111,
},
["Pistage des morts-vivants"] = {
5120,
10240,
10246,
19884,
},
["Pistage des géants"] = {
5121,
19882,
},
["Pistage des démons"] = {
5122,
10238,
10239,
19878,
},
["Pistage des dragons"] = {
5123,
10241,
10244,
1234593,
},
["Pistage des élémentaires"] = {
5124,
10242,
10245,
19880,
},
["Interrupt (PT)"] = {
5133,
},
["Bombe éclairante"] = {
29419,
},
["Explosion"] = {
5255,
12158,
12159,
13259,
1269507,
},
["Ejecte Sneed"] = {
5141,
},
["Forme de trogg"] = {
5142,
},
["Projectiles des arcanes"] = {
25979,
},
["Dressage des bêtes"] = {
5149,
5300,
},
["Auto-explosion"] = {
5162,
459178,
462379,
1250053,
},
["Renverser"] = {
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
["Se déguiser"] = {
5170,
5670,
5671,
},
["Débiter"] = {
5171,
6434,
6774,
},
["Compagnon de la Voile sanglante"] = {
5172,
},
["Colère"] = {
8906,
429248,
1317040,
},
["Toucher guérisseur"] = {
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
["Alliés de VanCleef"] = {
5200,
},
["MHTest01"] = {
5202,
},
["Test - Warrior 40"] = {
5205,
},
["Rugissement provocateur"] = {
5209,
},
["Sonner"] = {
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
["Danse de l'ours"] = {
5214,
},
["Rôder"] = {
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
["Fureur du tigre"] = {
5217,
417045,
1289238,
1312152,
},
["Capo le Mauvais frénétique"] = {
5220,
},
["Faire le mort"] = {
5224,
19822,
1225492,
1261698,
1261707,
},
["Pistage des humanoïdes"] = {
5225,
10236,
10237,
19883,
},
["Riposte"] = {
5237,
6187,
6569,
14251,
},
["Interruption de sort"] = {
5239,
5241,
},
["Cri de guerre"] = {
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
["Cri d’intimidation"] = {
5246,
19134,
20511,
29544,
1213465,
1270811,
},
["Rage intérieure"] = {
5248,
11562,
11563,
},
["Appel de la milice de Stromgarde"] = {
5250,
},
["Effet Appel de la milice de Stromgarde"] = {
5251,
},
["Pinces bouclier"] = {
5256,
5398,
},
["Disarm (TEST)"] = {
5259,
},
["Distract (TEST)"] = {
5260,
},
["Lame fanatique"] = {
5262,
},
["Defensive State (DND)"] = {
5301,
13358,
16092,
},
["Exécution"] = {
5308,
7160,
20647,
20658,
20660,
20661,
20662,
26651,
},
["Clair d'étoiles"] = {
5334,
},
["Peau dure"] = {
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
["Jugement de lumière intermédiaire"] = {
5373,
},
["Morsure de la main"] = {
5376,
5377,
5383,
},
["Feindre la mort"] = {
5384,
8226,
},
["Totem guérisseur"] = {
5396,
},
["Capsule de léthargie"] = {
5395,
5397,
},
["Transformation en Gazban"] = {
5402,
},
["Forme aquatique de Gazban"] = {
5404,
},
["Récupération du mana II"] = {
5406,
},
["Quête - Sort de Segra Darkthorn"] = {
5408,
5409,
},
["Forme d'arbre (passif) 2"] = {
5420,
},
["Lacérer"] = {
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
["Poignée griffue"] = {
5424,
},
["Esquive rapide"] = {
5426,
},
["Habileté à l’Epée 2M"] = {
5454,
5455,
5456,
},
["Puissance d'attaque (Hache 2M)"] = {
5466,
5467,
5468,
},
["Fendre armure"] = {
5480,
5508,
},
["Puissance Epée"] = {
5481,
5482,
5483,
},
["Forme d’ours"] = {
5487,
5488,
19179,
1289546,
1294092,
},
["Détection des morts-vivants"] = {
5503,
},
["Invocation d'eau"] = {
10141,
10142,
10143,
},
["Puissance d'attaque (Hache)"] = {
5509,
5510,
5511,
},
["Remplir fiole"] = {
5512,
},
["Sauvagerie"] = {
5515,
20574,
},
["Puissance d'attaque (Masse 2M)"] = {
5527,
5528,
5529,
},
["Disparaître"] = {
5543,
},
["Puissance d'attaque (Masse)"] = {
5545,
5546,
5547,
5555,
},
["Bourbier"] = {
5567,
},
["Piétiner"] = {
5568,
15550,
464279,
1240687,
1262926,
},
["Script Test"] = {
5581,
},
["Divination instinctive"] = {
5583,
},
["Puissance d'attaque (Dague)"] = {
5585,
5586,
5587,
5595,
},
["Plaie sérieuse"] = {
5597,
5598,
},
["Gardien guérisseur (passif)"] = {
5608,
},
["Choix du pouvoir"] = {
5610,
},
["Spécialisation Armes à feu"] = {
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
["Aura de sagesse"] = {
5644,
5647,
7326,
10276,
},
["Explosion paralysante"] = {
5648,
5649,
},
["Bogling (passif)"] = {
5667,
},
["Déguisement de Paysan"] = {
5668,
},
["Déguisement de Péon"] = {
5669,
},
["Totem Fontaine de mana"] = {
5678,
},
["Brûlure de torche"] = {
5680,
},
["Charge (TEST)"] = {
5696,
},
["Frappe étourdissante"] = {
5703,
},
["Régénération de Pierre de vie"] = {
5707,
},
["Rapace"] = {
5708,
18144,
23919,
},
["Puissance d'attaque (Bâton)"] = {
5715,
5716,
5717,
},
["Malédiction rampante"] = {
5738,
},
["Spécialisation Arc"] = {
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
["Maîtrise de l’Arbalète"] = {
5757,
5758,
},
["Poison de distraction mentale"] = {
5763,
},
["Grondement menaçant"] = {
5781,
},
["Apprendre Invocation d'un Palefroi corrompu"] = {
5785,
},
["Défense au bouclier"] = {
5786,
5787,
5788,
5789,
5790,
5791,
5807,
},
["OLDDéfense au bouclier"] = {
5792,
5793,
},
["Peau de pierre"] = {
5810,
8314,
28995,
1251657,
},
["Peau de pierre passive"] = {
5811,
},
["Puissance de la nature"] = {
5812,
5813,
5814,
5815,
},
["Focalisation de la nature"] = {
5816,
5817,
5818,
17063,
},
["Focalisation du feu"] = {
5834,
5837,
5838,
428726,
431600,
},
["Puissance du feu"] = {
5835,
5839,
5840,
5841,
},
["Focalisation du givre"] = {
5865,
5867,
5868,
11068,
},
["Puissance du givre"] = {
5866,
5869,
5870,
5871,
},
["Frénésie de Sombrivage"] = {
5888,
},
["Puissance de l'ombre"] = {
5896,
5898,
5899,
5900,
},
["Hystérique"] = {
5915,
},
["Camouflage Traqueur de l'ombre"] = {
5916,
},
["Poignarder Traqueur de l'ombre"] = {
5918,
},
["Puissance sacrée"] = {
5923,
28789,
1226461,
},
["Focalisation du sacré"] = {
5927,
5928,
5929,
},
["Fioriture"] = {
5934,
},
["Kriss"] = {
5938,
424799,
424800,
},
["Evade (OLD)"] = {
5944,
},
["Spécialisation Armes de jet"] = {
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
["Invocation d'un sabre-fantôme"] = {
5968,
},
["Spécialisation Arbalète"] = {
5969,
5973,
5974,
5975,
5976,
5977,
5979,
},
["Puissance d’attaque (Arbalète)"] = {
5970,
5971,
5972,
},
["rf"] = {
5978,
},
["Perce-armure"] = {
6016,
1291730,
11791,
12097,
1288908,
1310195,
},
["Spécialisation Baguette"] = {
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
["Puissance d'attaque (Baguette)"] = {
6094,
6097,
6098,
},
["Maîtrise de la Baguette"] = {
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
["Invocation de fouisseuse vekniss"] = {
6122,
},
["Eagle Eye (PT)"] = {
6145,
},
["INVIS Only OFF"] = {
6147,
},
["Tirs accélérés"] = {
6150,
},
["Furtif"] = {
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
["Perspicace"] = {
6164,
6170,
6171,
6172,
6173,
7212,
},
["Reptile Fleur de serpent"] = {
6195,
},
["Fermeture"] = {
6233,
6246,
21652,
},
["Incinération"] = {
18459,
},
["Invocation d’un Feu follet"] = {
6235,
},
["Forme de traquelune"] = {
6236,
},
["Parler avec les animaux"] = {
6238,
},
["Reptile Fleur de serpent (passif)"] = {
6243,
},
["Injonction - Salut"] = {
6245,
},
["Tir du canon"] = {
24731,
},
["Revers"] = {
6253,
6753,
8208,
12461,
18103,
},
["Piétinement de kodo"] = {
6266,
},
["Assaut fulgurant"] = {
6268,
8260,
1327726,
},
["Purification de serpentine"] = {
6270,
},
["Réveil de Naralex"] = {
6271,
8136,
},
["Eye of Yesmur (PT)"] = {
6272,
},
["Injonction – Parler"] = {
6273,
},
["Gardien guérisseur IV (passif)"] = {
6276,
},
["Bind Sight (PT)"] = {
6277,
},
["Robustesse du familier"] = {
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
["Frappe de Rhahk'Zor"] = {
6304,
},
["Pacte de sang"] = {
7871,
7872,
7873,
11768,
11769,
},
["Agressivité du familier"] = {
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
["Festin de mana"] = {
6327,
},
["Rétablissement du familier"] = {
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
["Gardien de peur"] = {
459699,
},
["Réaction"] = {
19345,
459703,
},
["[PH] Teleport to Menethil Harbor"] = {
6348,
},
["[PH] Teleport to Auberdine"] = {
6349,
},
["Fléau du venin"] = {
6354,
},
["Boire à la Bouteille des maladies"] = {
6355,
},
["Immunité aux sorts"] = {
6356,
6357,
},
["Séduction"] = {
6359,
},
["Baiser apaisant"] = {
6362,
7879,
11786,
11787,
},
["Diffuse"] = {
6408,
},
["Poison de scorpide"] = {
24584,
24588,
24589,
24641,
},
["Déverrouillage d’Ashcrombe"] = {
6421,
},
["Self Visual - Sleep 30s (DND)"] = {
6431,
},
["Martèlement violent"] = {
6432,
},
["Réflexes vifs III"] = {
6433,
},
["Puissant soufflet"] = {
6435,
},
["Marteau de Smite"] = {
6436,
},
["Double coup de Smite Passif"] = {
6440,
},
["Cartouches explosives"] = {
6441,
},
["Résistance du familier"] = {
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
["Longue-vue ornée"] = {
6458,
},
["Pacifié"] = {
6462,
7056,
},
["Invocation d'un coffre rouillé"] = {
6464,
},
["Coffre piégé"] = {
6465,
},
["Lancer de hache"] = {
6466,
1249731,
},
["Bûcheron désarmé"] = {
6467,
},
["Mineur squelettique berserker"] = {
6468,
},
["Petite clé en bronze"] = {
6470,
},
["Petite clé en fer"] = {
6471,
},
["Loup Tranchecrin"] = {
6479,
1213466,
},
["[PH] Teleport to Felwood"] = {
6483,
},
["[PH] Teleport to Balthule"] = {
6484,
},
["Elémentaires de Sarilus (passif)"] = {
6488,
},
["Elémentaires de Sarilus"] = {
6490,
},
["Effet Nourrir Sarilus"] = {
6497,
},
["Nourrir Sarilus (passif)"] = {
6498,
},
["Palourdes bouillies"] = {
6499,
},
["Palourdes gobelines"] = {
6500,
},
["Rugissement de bataille"] = {
6507,
},
["Poudre aveuglante"] = {
6510,
},
["Résistance au poison"] = {
6513,
},
["Affûtage d’arme +2"] = {
6514,
},
["Affûtage d’arme +3"] = {
6515,
},
["Affûtage d’arme +5"] = {
6516,
},
["Dague à perles"] = {
6517,
},
["Cape brodée de perles"] = {
6521,
},
["Tremblement de terre"] = {
6524,
},
["Quête - Expiation visuelle"] = {
6528,
},
["Poussière projetée"] = {
6530,
},
["Filet"] = {
6533,
1283364,
10852,
12024,
1303136,
},
["Invocation d'une matriarche des mousses profondes"] = {
6536,
},
["Appel de la forêt"] = {
6537,
},
["Embuscade"] = {
6538,
6539,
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
["Bondir sur la cible"] = {
6545,
},
["Volée de coups"] = {
6552,
6554,
12555,
15615,
19639,
19640,
},
["Affaiblissement"] = {
364350,
1308177,
},
["Coup décisif"] = {
6563,
457191,
457612,
},
["Frappe sauvage"] = {
6565,
6567,
},
["Fracas"] = {
6571,
},
["Vengeance"] = {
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
1262962,
},
["Grondement d’intimidation"] = {
6576,
6577,
},
["Percer cheville"] = {
6580,
6581,
6582,
},
["Oeuf de rampant silithide"] = {
6587,
},
["Invocation d'une larve silithide"] = {
6588,
},
["Essaim de silithides"] = {
6589,
10722,
},
["Essaim de silithides (passif)"] = {
6590,
},
["Effet Posture Rage (+3)"] = {
6591,
},
["Posture Rage (+ 5 Déf)"] = {
6592,
},
["Posture Rage (+ 5 Off)"] = {
6593,
},
["Effet Posture Rage (+5)"] = {
6594,
},
["Jeune lion des savanes"] = {
6598,
},
["Bateau de course des salines - Rapide"] = {
6600,
},
["Bateau de course des salines - Lent"] = {
6601,
},
["Bateau de course des salines - Normal"] = {
6602,
},
["Hurlement terrifiant"] = {
8715,
},
["Self Visual - Sleep Until Cancelled  (DND)"] = {
6606,
},
["Fouet"] = {
6607,
25852,
},
["Désarmé"] = {
6608,
23365,
25057,
25655,
},
["Invocation d'un bébé des mousses profondes"] = {
6629,
},
["Camouflage éclipsant"] = {
6634,
6718,
},
["Appât poison"] = {
6645,
},
["Injonction – S’incliner"] = {
6655,
},
["Invocation d'un serpent messager"] = {
6657,
},
["Harnais barbare"] = {
6661,
},
["Instinct de survie"] = {
6664,
6666,
6669,
},
["Créer un Parchemin"] = {
6671,
},
["Contagion toxique"] = {
6672,
},
["Appel d'un essaim de silithides"] = {
6677,
},
["Immunité : maladies"] = {
6681,
},
["Robe de sorcier inférieur"] = {
6690,
},
["Portail dimensionnel"] = {
6700,
},
["Science des chemins"] = {
6711,
19559,
},
["L'Epreuve de la Foi"] = {
6714,
6716,
},
["[PH] Teleport to Theramore"] = {
6719,
},
["Silence"] = {
18498,
1224125,
1324551,
},
["Coup de tête"] = {
6730,
11650,
25788,
},
["Identifier la progéniture"] = {
6741,
},
["Furie sanguinaire"] = {
1245940,
1325968,
},
["Test - Combo"] = {
6747,
},
["Test - Fin"] = {
6748,
},
["Grand balayage (passif)"] = {
6750,
},
["Poison faible (proc)"] = {
6752,
},
["Gifle !"] = {
6754,
},
["Raconter une blague"] = {
6755,
},
["Create House (TEST)"] = {
6757,
},
["Effet Fièvre collective"] = {
6759,
},
["Epreuve de la Connaissance"] = {
6766,
},
["Voile mortel"] = {
444892,
},
["Mutiler"] = {
6807,
6808,
6809,
7092,
8972,
9745,
9880,
9881,
12161,
17156,
20751,
27553,
1242907,
1289144,
},
["Manteau de Crin-de-Chardon"] = {
6813,
},
["Force altérée"] = {
6816,
},
["Agilité altérée"] = {
6817,
},
["Intelligence altérée"] = {
6818,
},
["Endurance altérée"] = {
6819,
23244,
},
["Agilité altérée (passif)"] = {
6820,
},
["Force altérée (passif)"] = {
6821,
},
["Endurance altérée (passif)"] = {
6822,
23245,
},
["Intelligence altérée (passif)"] = {
6823,
},
["Self Visual - Stun 10s (DND)"] = {
6844,
},
["Force de pierre"] = {
6864,
},
["Créer un Tubercule"] = {
6900,
},
["Drogue de Krazek"] = {
6903,
},
["Invocation d'un destrier infernal illusoire"] = {
6905,
},
["Force de la nature"] = {
1281765,
1281782,
1319550,
},
["Se cacher"] = {
6920,
},
["Assaut de la corne noire"] = {
6921,
},
["Grondement puissant (proc)"] = {
6923,
},
["Annuler Métamorphose"] = {
6924,
},
["Don du Xavian"] = {
6925,
},
["Entaille Traqueur de l'ombre"] = {
6927,
},
["Nalpak (TEST)"] = {
6954,
},
["Caméra auto de gnome"] = {
6955,
},
["Sangsue"] = {
11015,
11898,
22644,
437715,
},
["Renverser (proc)"] = {
6961,
7095,
},
["RÉUTILISER"] = {
6962,
},
["Charme des bêtes"] = {
6973,
},
["Bourrasque"] = {
12809,
22427,
1324556,
},
["Flèche de givre"] = {
407813,
407821,
407822,
},
["Flèche explosive"] = {
6997,
12719,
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
["Forme de pierre"] = {
7020,
20594,
},
["Caméra du véhicule gobelin"] = {
7022,
},
["Charm+ (TEST)"] = {
7033,
},
["Encouragement d'un coureur gobelin"] = {
7035,
},
["Encouragement d'un coureur gnome"] = {
7036,
},
["Invocation d'un esprit hanteur"] = {
7067,
},
["Invocation d'un serviteur de Tervosh"] = {
7076,
},
["Téléportation simple"] = {
7077,
7141,
12980,
},
["Téléportation simple (groupe)"] = {
7078,
7143,
},
["Téléportation simple (autre)"] = {
7079,
},
["Mise en cage"] = {
16045,
16068,
},
["Canalisation des hurans"] = {
7083,
},
["Endommager le véhicule"] = {
7084,
},
["Intimidation"] = {
24394,
1324494,
},
["Furtivité"] = {
7104,
7939,
8218,
11013,
22766,
1256991,
},
["Coup factice"] = {
7105,
8682,
},
["Drain sanglant"] = {
1283266,
28470,
1298503,
1298506,
1283269,
},
["Gilet en cuir cousu main"] = {
7126,
},
["Illusion (passif)"] = {
7131,
},
["Invocation d'une illusion lupine"] = {
7132,
},
["Pantalon noir en cuir"] = {
7135,
},
["Assaut d'ombre"] = {
7137,
},
["Coup tordu"] = {
1224782,
},
["Perce-faille"] = {
409504,
409507,
409959,
},
["Léthargie de pierre"] = {
7144,
},
["Piqué"] = {
7145,
},
["Pantalon de gardien"] = {
7147,
439114,
439115,
},
["Epaulières barbares"] = {
7151,
},
["CréatureSpécial"] = {
7155,
},
["Gants de gardien"] = {
7156,
},
["Breuvage de respiration aquatique"] = {
7179,
},
["Potion de soins supérieure"] = {
7182,
},
["Elixir de défense mineure"] = {
7183,
},
["Perte de contrôle"] = {
7184,
},
["Eperons en mithril"] = {
7215,
},
["Pointe de bouclier en fer"] = {
9784,
},
["Contrepoids d’arme"] = {
7217,
},
["Brassards en écailles dorées"] = {
7223,
},
["Protection contre le Givre"] = {
11189,
},
["SUR LE POINT D'APPARAITRE"] = {
7265,
},
["Duel"] = {
7266,
},
["Ramper"] = {
7267,
},
["Nuage de poussière"] = {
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
["Essaim des moissons"] = {
7277,
},
["Invocation d'une nuée des moissons"] = {
7278,
},
["Rapetisser"] = {
7289,
8066,
10096,
11892,
13010,
15802,
24054,
},
["Siphon d’âme"] = {
17804,
403863,
1270576,
},
["Forme de zombie"] = {
7293,
},
["Drain d’âme"] = {
1289280,
1284382,
1326042,
},
["Nourriture libre"] = {
7336,
7337,
7338,
7339,
},
["Gnome"] = {
7340,
},
["Troll"] = {
7341,
},
["Balafre"] = {
7342,
11837,
25814,
},
["Recombobuler"] = {
7344,
},
["Feu douillet"] = {
7353,
7358,
1232234,
},
["Bloqué"] = {
7355,
},
["Appel de la garde"] = {
7356,
},
["Feu de camp éclatant"] = {
7359,
7361,
25085,
},
["Torche légère"] = {
462387,
},
["Posture défensive (passif)"] = {
7376,
},
["Posture berserker (passif)"] = {
7381,
},
["Fulgurance"] = {
7384,
7887,
11584,
11585,
14895,
17198,
24407,
1282733,
},
["Fracasser armure"] = {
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
["Trouver frère"] = {
7392,
},
["Entaille tourbillon"] = {
7394,
},
["Naissance"] = {
7398,
20480,
26047,
26262,
26586,
1265981,
},
["Grand maillet en cuivre"] = {
7408,
},
["Enchantement"] = {
7411,
7412,
7413,
13920,
1240946,
1240957,
1240968,
1240981,
},
["Apprenti enchanteur"] = {
7414,
},
["Enchanteur (compagnon)"] = {
7415,
},
["Enchanteur (expert)"] = {
7416,
},
["Endurance médiocre"] = {
7419,
},
["Bâtonnet runique en cuivre"] = {
7421,
},
["Absorption mineure"] = {
7423,
7445,
},
["Déviation mineure"] = {
7427,
},
["Clé plate"] = {
7430,
},
["Tueur de bête mineur"] = {
7433,
},
["Imprégnation d'une arme – Tueur de bêtes"] = {
7434,
},
["Détérioration"] = {
7437,
},
["Résistance mineure"] = {
7438,
7452,
},
["Imprégnation de cape – Résistance mineure"] = {
7439,
},
["Intelligence mineure"] = {
7442,
7792,
},
["Absorption inférieure"] = {
7446,
7447,
},
["Imprégnation de plastron – Absorption inférieure"] = {
7448,
},
["Esprit mineur"] = {
7450,
7456,
},
["Endurance mineur"] = {
7455,
},
["Force augmentée 01"] = {
7464,
},
["Force augmentée 02"] = {
7465,
},
["Force augmentée 03"] = {
7466,
},
["Intelligence augmentée 01"] = {
7468,
},
["Intelligence augmentée 02"] = {
7469,
},
["Intelligence augmentée 03"] = {
7470,
},
["Agilité augmentée 01"] = {
7471,
},
["Agilité augmentée 02"] = {
7472,
},
["Agilité augmentée 03"] = {
7473,
},
["Esprit augmenté 01"] = {
7474,
},
["Esprit augmenté 02"] = {
7475,
},
["Esprit augmenté 03"] = {
7476,
},
["Endurance augmentée 01"] = {
7477,
},
["Endurance augmentée 02"] = {
7478,
},
["Endurance augmentée 03"] = {
7479,
},
["dgt"] = {
7482,
},
["Agilité augmentée 04"] = {
7490,
},
["Agilité augmentée 05"] = {
7491,
},
["Agilité augmentée 06"] = {
7492,
},
["Agilité augmentée 07"] = {
7493,
},
["Intelligence augmentée 04"] = {
7494,
},
["Intelligence augmentée 05"] = {
7495,
},
["Intelligence augmentée 06"] = {
7496,
},
["Intelligence augmentée 07"] = {
7497,
},
["Esprit augmenté 04"] = {
7498,
},
["Esprit augmenté 06"] = {
7500,
},
["Esprit augmenté 07"] = {
7501,
},
["Endurance augmentée 04"] = {
7502,
},
["Endurance augmentée 05"] = {
7503,
},
["Endurance augmentée 06"] = {
7504,
},
["Endurance augmentée 07"] = {
7505,
},
["Force augmentée 04"] = {
7506,
},
["Force augmentée 05"] = {
7507,
},
["Force augmentée 06"] = {
7508,
},
["Force augmentée 07"] = {
7509,
},
["Défense augmentée"] = {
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
["Epée 1M augmentée"] = {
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
},
["Epée 2M augmentée"] = {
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
["Masse 1M augmentée"] = {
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
["Dague augmentée"] = {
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
["Arc augmenté"] = {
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
["Armes à feu augmentée"] = {
7536,
7579,
7580,
7581,
7582,
7583,
7584,
27743,
},
["Hache 1M augmentée"] = {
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
["Hache 2M augmentée"] = {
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
["Masse 2M augmentée"] = {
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
["Dégâts accrus – Bête 02"] = {
7590,
},
["Dégâts accrus – Bête 04"] = {
7591,
},
["Dégâts accrus – Bête 06"] = {
7592,
},
["Dégâts accrus – Bête 08"] = {
7593,
},
["Dégâts accrus – Bête 10"] = {
7594,
},
["Dégâts accrus – Bête 12"] = {
7595,
},
["Dégâts accrus – Bête 14"] = {
7596,
},
["Critique augmenté 1"] = {
7597,
},
["Critique augmenté 2"] = {
7598,
},
["Critique augmenté 3"] = {
7599,
},
["Critique augmenté 4"] = {
7600,
},
["Pêche"] = {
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
["Robe marron en lin"] = {
7623,
},
["Robe blanche en lin"] = {
7624,
},
["Exploser"] = {
7670,
},
["Transformation"] = {
1283295,
16794,
432039,
432467,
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
1304773,
},
["Gemme du néant"] = {
7673,
},
["Augmente les soins de 2"] = {
7675,
},
["Augmente les soins de 4"] = {
7676,
},
["Augmente les soins de 7"] = {
7677,
},
["Augmente les soins de 9"] = {
7678,
},
["Augmente les soins de 11"] = {
7679,
},
["Augmente les soins de 13"] = {
7680,
},
["Augmente les soins de 15"] = {
7681,
},
["Augmente les dégâts de feu de 1"] = {
7683,
},
["Augmente les dégâts de feu de 3"] = {
7684,
},
["Augmente les dégâts de feu de 4"] = {
7685,
},
["Augmente les dégâts de feu de 6"] = {
7686,
},
["Augmente les dégâts de feu de 7"] = {
7687,
},
["Augmente les dégâts de feu de 9"] = {
7688,
},
["Augmente les dégâts de feu de 10"] = {
7689,
},
["Augmente les dégâts de nature de 1"] = {
7690,
},
["Augmente les dégâts de nature de 3"] = {
7691,
},
["Augmente les dégâts de nature de 4"] = {
7692,
},
["Augmente les dégâts de nature de 6"] = {
7693,
},
["Augmente les dégâts de nature de 7"] = {
7694,
},
["Augmente les dégâts de nature de 9"] = {
7695,
},
["Augmente les dégâts de nature de 10"] = {
7696,
},
["Augmente les dégâts de givre de 1"] = {
7697,
},
["Augmente les dégâts de givre de 3"] = {
7698,
},
["Augmente les dégâts de givre de 4"] = {
7699,
},
["Augmente les dégâts de givre de 6"] = {
7700,
},
["Augmente les dégâts de givre de 7"] = {
7701,
},
["Augmente les dégâts de givre de 9"] = {
7702,
},
["Augmente les dégâts de givre de 10"] = {
7703,
},
["Augmente les dégâts d'ombre de 1"] = {
7704,
},
["Augmente les dégâts d'ombre de 3"] = {
7705,
23594,
},
["Augmente les dégâts d'ombre de 4"] = {
7706,
},
["Augmente les dégâts d'ombre de 6"] = {
7707,
},
["Augmente les dégâts d'ombre de 7"] = {
7708,
},
["Augmente les dégâts d'ombre de 10"] = {
7709,
},
["Augmente les dégâts d'ombre de 9"] = {
7710,
},
["Effet Rituel d'invocation"] = {
7720,
},
["Ajoute des dégâts de Feu – Arme 06"] = {
7722,
},
["Ajoute des dégâts de Feu – Arme 08"] = {
7723,
},
["Ajoute des dégâts de Feu – Arme 10"] = {
7724,
},
["Ajoute des dégâts de Feu – Arme 12"] = {
7725,
},
["Ajoute des dégâts de Feu – Arme 14"] = {
7726,
},
["Pêche (Apprenti)"] = {
7733,
},
["Pêche (compagnon)"] = {
7734,
},
["Pêche (expert)"] = {
7736,
},
["Cannes à pêche"] = {
7738,
},
["Démon invoqué"] = {
7741,
},
["Etat visuel Givre"] = {
7742,
},
["Immunité : Ombre"] = {
7743,
},
["Volonté des Réprouvés"] = {
7744,
},
["Endurance inférieure"] = {
7747,
13369,
},
["Invocation du visage de Gunther"] = {
7762,
},
["Apprendre Invocation d'un diablotin"] = {
7763,
},
["Projection"] = {
7765,
},
["Sagesse inférieure"] = {
7768,
},
["Imprégnation de bracelets (Sagesse mineure) OLD"] = {
7769,
},
["Agilité mineure"] = {
7778,
},
["Force mineure"] = {
7780,
},
["Tranche-bêtes"] = {
7784,
},
["Bâtonnet runique en argent"] = {
7795,
},
["Lame enflammée"] = {
7829,
7874,
7875,
},
["Fouet de la douleur"] = {
7876,
7877,
7878,
11781,
11782,
11783,
},
["Bottes grossières en bronze"] = {
7817,
},
["Bâtonnet d'argent"] = {
7818,
},
["Compétence de pêche +5"] = {
7823,
},
["Compétence de forge +10"] = {
7824,
},
["Compétence de pêche +15"] = {
7825,
},
["Compétence de pêche +20"] = {
7826,
},
["Huile de bouche-noire"] = {
7836,
},
["Huile de feu"] = {
7837,
},
["Potion de Nage rapide"] = {
7841,
},
["Bonus de dégâts de Feu"] = {
7843,
},
["Élixir de puissance du feu"] = {
7845,
},
["Esprit inférieur"] = {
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
["Endurance"] = {
7850,
13370,
20550,
},
["Résistance inférieure - Feu"] = {
7852,
},
["Imprégnation de plastron – Esprit inférieur"] = {
7853,
},
["Imprégner un plastron - Absorber"] = {
7855,
},
["Imprégnation de cape – Protection inférieure"] = {
7865,
},
["Invocation d'un ours apprivoisé"] = {
7903,
},
["Invocation d'un oiseau apprivoisé"] = {
7904,
},
["Invocation d'un sanglier apprivoisé"] = {
7905,
},
["Invocation d'un félin apprivoisé"] = {
7906,
},
["Invocation d'un crabe apprivoisé"] = {
7907,
},
["Invocation d'un crocilisque apprivoisé"] = {
7908,
},
["Invocation d'un gorille apprivoisé"] = {
7909,
},
["Invocation d'un raptor apprivoisé"] = {
7910,
},
["Invocation d'un scorpide apprivoisé"] = {
7911,
},
["Invocation d'une araignée apprivoisée"] = {
7912,
},
["Invocation d'un haut-trotteur apprivoisé"] = {
7913,
},
["Invocation d'une tortue apprivoisée"] = {
7915,
},
["Invocation d'un zhévra apprivoisé"] = {
7916,
},
["Tir avec une arme à feu"] = {
7918,
},
["Tir à l’arbalète"] = {
7919,
},
["Boisson psychoénergétique de Mebok"] = {
7920,
},
["Charge étourdissante"] = {
7922,
411688,
},
["Etat visuel Vol"] = {
7923,
},
["Premiers soins (expert)"] = {
7925,
},
["Bandage en soie"] = {
7928,
},
["Anti-venin"] = {
7934,
},
["Morsure fatale"] = {
7938,
1283327,
16495,
20539,
1295065,
},
["Immunité : Givre"] = {
7940,
},
["Immunité : Nature"] = {
7941,
},
["Immunité : Feu"] = {
7942,
},
["Ectoplasme grandissant (Rouge)"] = {
7943,
},
["Ectoplasme changeant (Bleu)"] = {
7944,
},
["Ectoplasme grandissant (Vert)"] = {
7945,
},
["Ectoplasme grandissant (Noir)"] = {
7946,
},
["Pause"] = {
7950,
},
["Piétinement d’Azrethoc"] = {
7961,
},
["Casser le Grand Truc"] = {
7962,
},
["Bombe fumigène"] = {
7964,
8817,
422603,
},
["Forme de serpent de Cobrahn"] = {
7965,
},
["Invocation d'un ectoplasme changeant"] = {
7968,
},
["Invocation d'un ectoplasme cauchemardesque"] = {
7969,
},
["Invocation d'un glacial déviant"] = {
7970,
},
["Invocation d'un croc-d'effroi deviant"] = {
7971,
},
["Invocation d'un venimeux des airs déviant"] = {
7972,
},
["Invocation d'une vipère déviante"] = {
7973,
},
["Vol d’Azrethoc"] = {
7974,
},
["Invocation d'un robot de fête"] = {
7975,
},
["Invocation d'un robot de fête – effet d’invocation"] = {
7976,
},
["Message de robot de fête - DANSER"] = {
7977,
},
["Poison engourdissant"] = {
8601,
},
["Invocation d'un tréant allié"] = {
7993,
},
["Arme Langue de feu"] = {
8032,
436519,
},
["Horion de terre"] = {
408693,
1219379,
},
["Horion de foudre"] = {
8061,
10593,
10594,
},
["Revigorer"] = {
28816,
28817,
},
["Temps de faire la fête !"] = {
8067,
},
["Totem de Peau de pierre"] = {
8073,
},
["Compétence de pêche +25"] = {
8082,
},
["Compétence de pêche +50"] = {
8083,
},
["Compétence de pêche +75"] = {
8084,
},
["Compétence de pêche +100"] = {
8085,
},
["Attracteur de poissons aquadynamique"] = {
9271,
},
["Esprit"] = {
13368,
23797,
},
["Lianes avides"] = {
8142,
22924,
},
["Super Invis"] = {
8149,
24235,
26222,
},
["Attaque surprise"] = {
8151,
},
["Forme de Hibou"] = {
8153,
},
["Totem de Purification des maladies"] = {
8173,
},
["Vision du sapta"] = {
9735,
},
["Invisibilité de l'Esprit élémentaire"] = {
8203,
},
["Jeunes lions des savanes"] = {
8210,
},
["Agrandir"] = {
8365,
16366,
25462,
},
["Incantation rapide"] = {
8215,
},
["Compagnon Hibou"] = {
8217,
},
["Piquer une crise"] = {
8219,
8220,
},
["Yaaarrrr"] = {
8221,
8222,
},
["Oups !"] = {
8223,
},
["Lâcheté"] = {
8224,
15709,
},
["Totem Langue de feu"] = {
79431,
},
["Arme Furie-des-vents"] = {
16363,
439440,
439441,
},
["Heurt de bouclier"] = {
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
["Grand enchaînement"] = {
8255,
},
["Barrage tourbillonnant"] = {
8259,
11410,
},
["Totem de Protection élémentaire"] = {
8262,
},
["Aura de Totem de protection élémentaire"] = {
8263,
},
["Invocation d'un grondeur terrestre"] = {
8270,
},
["Invocation d'un hurleur des vents"] = {
8271,
},
["Bonus d’esquive"] = {
8273,
},
["Invocation d'un sanglier de guerre apprivoisé"] = {
8274,
},
["Invocation d'une hyène apprivoisée"] = {
8276,
},
["Détection du camouflage"] = {
8279,
469789,
},
["Explosion sonore"] = {
8281,
23918,
468012,
},
["Saccager"] = {
8285,
25744,
426940,
427070,
},
["Invocation de l'esprit du sanglier"] = {
8286,
},
["dmg2"] = {
8295,
},
["Fonte du cuivre en masse OLD"] = {
8296,
},
["Piège"] = {
19184,
19185,
465230,
},
["Seigneur de l’effroi Illusion permanente"] = {
8321,
},
["Fantôme"] = {
8326,
9036,
20584,
1222773,
1278162,
},
["Serrure d'entraînement"] = {
8334,
},
["Problème de mobilité"] = {
8346,
},
["Verrouillage de la cible"] = {
8347,
},
["Nova de feu"] = {
408339,
409938,
},
["Modifier le comportement"] = {
8352,
},
["Calmer hostilité"] = {
8353,
},
["Provoquer hostilité"] = {
8354,
},
["Exploiter faiblesse"] = {
8355,
24016,
},
["Laissé pour mort"] = {
8359,
8555,
},
["Invocation d'un gardien d'eau"] = {
8372,
},
["Mana Shield (PT)"] = {
8373,
},
["Frappe en arc de cercle"] = {
8374,
16169,
28168,
},
["Totem de Poignée de terre"] = {
8376,
8378,
},
["Poignée de terre"] = {
8377,
},
["Hyper Lâche"] = {
8392,
},
["Invocation d'un haut-trotteur ivoire"] = {
8396,
},
["Jupe simple"] = {
8465,
},
["Robe blanche en laine"] = {
8467,
},
["Chemise blanche de bretteur"] = {
8483,
},
["Chemise rouge de bretteur"] = {
8489,
},
["Totem Furie-des-vents"] = {
8516,
10608,
10610,
78159,
},
["Barleybrew Scalder"] = {
8553,
},
["Boire un Barleybrew Scalder"] = {
8554,
},
["Symbole de vie"] = {
1272441,
},
["Invocation d'un traquelune chétif"] = {
8594,
},
["Mort de Crin-de-Chardon"] = {
8603,
},
["Recette : Oeufs aux herbes"] = {
8605,
},
["Invocation d'un cyclonien"] = {
8606,
},
["Cyclone Visual Spawn (DND)"] = {
8609,
},
["Dépeçage"] = {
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
["Dépeçage (Apprenti)"] = {
8615,
},
["Dépeçage (compagnon)"] = {
8619,
},
["Dépeçage (expert)"] = {
8620,
},
["Backstab (TEST)"] = {
8627,
},
["Envoyer des Combattants cupides"] = {
8645,
},
["Coup de pied rapide"] = {
8646,
15618,
24671,
27620,
},
["Exposer l'armure"] = {
8647,
8648,
8649,
8650,
8651,
8652,
11197,
11198,
},
["Conversation de spectateurs"] = {
8654,
},
["Mort de Rivepatte"] = {
8655,
},
["Invocation d'un clampant"] = {
8656,
},
["L’Adversaire est hébété"] = {
8672,
},
["Gain d'une arme de tourbillon"] = {
8673,
},
["Canalisation du démoniste"] = {
8675,
},
["Poison instantané"] = {
8681,
11345,
11346,
},
["Poison instantané II"] = {
8687,
},
["Poison instantané III"] = {
8691,
},
["Pierre de foyer"] = {
1303762,
},
["Poison de distraction mentale II"] = {
8694,
},
["Petit Balayage"] = {
8716,
},
["Canalisation de Brassenoire"] = {
8734,
},
["Téléportation à Brassenoire"] = {
8735,
},
["Mailles"] = {
8737,
},
["Pantalon azur en soie"] = {
8758,
},
["Chaperon azur en soie"] = {
8760,
},
["Bandeau en soie"] = {
8762,
},
["Gilet terrestre"] = {
8764,
439100,
439101,
},
["Ceinture azur en soie"] = {
8766,
},
["Boucle en fer"] = {
8768,
},
["Robe de puissance"] = {
8770,
},
["Ceinture cramoisie en soie"] = {
8772,
439098,
439099,
},
["Epaulières vertes en soie"] = {
8774,
},
["Ceinture en lin"] = {
8776,
},
["Gilet cramoisi en soie"] = {
8791,
},
["Culotte cramoisie en soie"] = {
8799,
},
["Gants cramoisis en soie"] = {
8804,
},
["Invocation d'un esclave de Kurzen"] = {
8813,
},
["Invocation de panthères"] = {
8816,
},
["Garde de Zanzil"] = {
8832,
},
["Totem de Grâce aérienne"] = {
10628,
},
["Tibia courbé"] = {
8854,
8855,
},
["Invocation d'une créature des tourbières"] = {
8857,
},
["Illusion permanente Gangregarde"] = {
8872,
},
["Stealth (TEST)"] = {
8874,
},
["Echoes of Lordaeron UNUSED"] = {
8878,
},
["Dague en cuivre"] = {
8880,
8881,
},
["Défaillance des bottes-fusées"] = {
13158,
},
["Mort de Stromgarde"] = {
8894,
},
["Détruire les Bottes-fusées"] = {
8897,
},
["Bombe de gaz"] = {
8901,
8902,
},
["Bouclier impie"] = {
8909,
},
["Forger Poing de Verigan"] = {
8912,
},
["Annuler Bouclier impie"] = {
8916,
},
["Eclat lunaire"] = {
8922,
},
["Rétablissement"] = {
28744,
1306482,
},
["Invocation d'un élémentaire de feu"] = {
8985,
},
["Invocation d'une illusion impalpable"] = {
8986,
},
["Traquenard"] = {
9005,
9823,
9827,
1229228,
1258520,
1264548,
},
["Traquenard sanglant"] = {
9007,
9824,
9826,
},
["Créer un Coffre rempli"] = {
9010,
},
["Attirer un rejeton de la faille"] = {
9012,
},
["Auto-immobilisation - 30 secondes"] = {
9032,
},
["Effet Changeforme"] = {
9033,
},
["Maléfice de faiblesse"] = {
19325,
459710,
},
["Roncier de foudre"] = {
9056,
},
["Cape en cuir cousu main"] = {
9058,
},
["Brassards en cuir cousu main"] = {
9059,
},
["Carquois en cuir léger"] = {
9060,
},
["Petite giberne en cuir"] = {
9062,
},
["Brassards en cuir léger"] = {
9065,
},
["Pantalon en cuir léger"] = {
9068,
},
["Gants d'agilité en cuir"] = {
9074,
},
["Cuir"] = {
9077,
},
["Tissu"] = {
9078,
},
["Création d’une faille"] = {
9079,
},
["Cercle de pierres magiques"] = {
9084,
463002,
466328,
},
["Manifestation du rejeton de la faille"] = {
9096,
},
["Invocation d'un démon de l'Orbe"] = {
9097,
},
["Agilité augmentée 08"] = {
9098,
},
["Agilité augmentée 09"] = {
9099,
},
["Agilité augmentée 10"] = {
9100,
},
["Agilité augmentée 11"] = {
9101,
},
["Agilité augmentée 12"] = {
9102,
},
["Force augmentée 08"] = {
9103,
},
["Intelligence augmentée 08"] = {
9104,
},
["Intelligence augmentée 09"] = {
9105,
},
["Intelligence augmentée 10"] = {
9106,
},
["Intelligence augmentée 11"] = {
9107,
},
["Intelligence augmentée 12"] = {
9108,
},
["Esprit augmenté 08"] = {
9109,
},
["Esprit augmenté 09"] = {
9110,
},
["Esprit augmenté 10"] = {
9111,
},
["Esprit augmenté 11"] = {
9112,
},
["Esprit augmenté 12"] = {
9113,
},
["Endurance augmentée 08"] = {
9114,
},
["Endurance augmentée 09"] = {
9115,
},
["Bouclier"] = {
9116,
},
["Endurance augmentée 10"] = {
9117,
},
["Endurance augmentée 11"] = {
9118,
},
["Endurance augmentée 12"] = {
9119,
},
["Force augmentée 09"] = {
9120,
},
["Force augmentée 10"] = {
9121,
},
["Force augmentée 11"] = {
9122,
},
["Force augmentée 12"] = {
9123,
},
["Bouclier de poing"] = {
9124,
},
["Transformation : Paysans avec fagot"] = {
9127,
},
["Critique augmenté : 1"] = {
9132,
},
["Choix de pouvoirs aléatoires"] = {
9135,
26553,
474500,
},
["Puissance d'attaque : 02"] = {
9136,
},
["Puissance d'attaque : 04"] = {
9137,
},
["Puissance d'attaque : 06"] = {
9138,
},
["Puissance d'attaque : 08"] = {
9139,
},
["Puissance d'attaque : 10"] = {
9140,
},
["Puissance d'attaque : 12"] = {
9141,
},
["Puissance d'attaque : 14"] = {
9142,
},
["Mort de Cassecrête"] = {
9144,
},
["Gants de fabricant d'arcs"] = {
9145,
},
["Créer une Sphère de mage"] = {
9156,
},
["Créer une Robe de mage"] = {
9157,
},
["Zone d'effet Gardien Anubisath"] = {
9173,
},
["Glace à la fraise d’Aguilor"] = {
9177,
},
["Gel mental"] = {
401725,
},
["Carquois lourd"] = {
9193,
},
["Giberne en cuir lourd"] = {
9194,
},
["Armure en cuir mat"] = {
9196,
},
["Cape de givre en cuir"] = {
9198,
},
["Créer un sapta"] = {
1287900,
},
["Brassards mats"] = {
9201,
},
["Agressivité nulle"] = {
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
["Ceinture mate"] = {
9206,
},
["Résurrection écarlate"] = {
9232,
},
["Ressuscité par la Croisade"] = {
9235,
},
["Agilité augmentée 13"] = {
9258,
},
["Agilité augmentée 14"] = {
9259,
},
["Intelligence augmentée 13"] = {
9260,
},
["Intelligence augmentée 14"] = {
9261,
},
["Esprit augmenté 13"] = {
9262,
},
["Esprit augmenté 14"] = {
9263,
},
["Endurance augmentée 13"] = {
9264,
},
["Endurance augmentée 14"] = {
9265,
},
["Force augmentée 13"] = {
9266,
},
["Force augmentée 14"] = {
9267,
},
["Téléportation à Darnassus - Evénément"] = {
9268,
},
["Augmente les dégâts de feu de 16"] = {
9294,
},
["Augmente les dégâts de feu de 17"] = {
9295,
},
["Augmente les dégâts de feu de 19"] = {
9296,
},
["Augmente les dégâts de feu de 20"] = {
9297,
},
["Augmente les dégâts de feu de 21"] = {
9298,
},
["Augmente les soins de 24"] = {
9314,
23796,
},
["Augmente les soins de 26"] = {
9315,
},
["Augmente les soins de 29"] = {
9316,
},
["Augmente les soins de 31"] = {
9317,
},
["Augmente les soins de 33"] = {
9318,
},
["Puissance d'attaque : 16"] = {
9329,
},
["Puissance d'attaque : 18"] = {
9330,
},
["Puissance d'attaque : 20"] = {
9331,
},
["Puissance d'attaque : 22"] = {
9332,
},
["Puissance d'attaque : 48"] = {
9333,
},
["Puissance d'attaque : 26"] = {
9334,
},
["Puissance d'attaque : 28"] = {
9335,
},
["Puissance d'attaque : 30"] = {
9336,
},
["Frappe mortelle"] = {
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
["Augmente les dégâts de nature de 16"] = {
9357,
},
["Augmente les dégâts de nature de 17"] = {
9358,
},
["Augmente les dégâts de nature de 19"] = {
9359,
},
["Augmente les dégâts de nature de 20"] = {
9360,
1248647,
},
["Augmente les dégâts de nature de 21"] = {
9361,
},
["L’ours entre dans Auberdine"] = {
9372,
},
["Augmente les dégâts des sorts de 1"] = {
9392,
},
["Augmente les dégâts des sorts de 2"] = {
9393,
},
["Augmente les dégâts des sorts de 4"] = {
9394,
},
["Augmente les dégâts des sorts de 5"] = {
9395,
},
["Augmente les dégâts des sorts de 6"] = {
9396,
},
["Augmente les dégâts des sorts de 7"] = {
9397,
},
["Augmente les dégâts des sorts de 8"] = {
9398,
},
["Augmente les dégâts de feu de 11"] = {
9399,
},
["Augmente les dégâts de feu de 13"] = {
9400,
},
["Augmente les dégâts de feu de 14"] = {
9401,
},
["Augmente les dégâts de givre de 11"] = {
9402,
},
["Augmente les dégâts de givre de13"] = {
9403,
},
["Augmente les dégâts de givre de 14"] = {
9404,
},
["Critique augmenté 5"] = {
9405,
},
["Augmente les soins de 18"] = {
9406,
446470,
},
["Augmente les soins de 20"] = {
9407,
},
["Augmente les soins de 22"] = {
9408,
},
["Augmente les dégâts de nature de 11"] = {
9409,
},
["Augmente les dégâts de nature de 13"] = {
9410,
},
["Augmente les dégâts de nature de 14"] = {
9411,
1293071,
},
["Augmente les dégâts d'ombre de 11"] = {
9412,
},
["Augmente les dégâts d'ombre de 13"] = {
9413,
},
["Augmente les dégâts d'ombre de 14"] = {
9414,
},
["Augmente les dégâts des sorts de 9"] = {
9415,
},
["Augmente les dégâts des sorts de 11"] = {
9416,
},
["Augmente les dégâts des sorts de 12"] = {
9417,
},
["Ours pris au piège"] = {
9439,
},
["Foi inflexible"] = {
9453,
},
["Soin de Tharnariun"] = {
9457,
},
["Nuage de fumée"] = {
9458,
},
["Invocation d'un limon des marais"] = {
9461,
},
["Champignon d'Aileron boueux"] = {
9462,
9463,
},
["Piège à ours invisible placé"] = {
9478,
},
["Rocher"] = {
9483,
19701,
21071,
21832,
23391,
23392,
26616,
462871,
},
["Verrouillage"] = {
9576,
},
["Camouflage 1"] = {
9590,
},
["Jet d'encre"] = {
9612,
},
["Invocation d'un voyageur de la faille"] = {
9615,
},
["Vision fantôme"] = {
9617,
22650,
28002,
},
["Tempête de lames"] = {
9633,
433797,
433801,
1231546,
1307066,
1307067,
},
["Forme d’ours redoutable"] = {
9634,
1289137,
},
["Invocation d'un esprit du marais"] = {
9636,
},
["Invocation d'un grondeur gelkis"] = {
9653,
},
["Colère d'Arantir"] = {
9733,
},
["Ruse d'Arantir"] = {
9736,
9740,
},
["Effet Colère d'Arantir"] = {
9737,
},
["Le rejeton de la faille devient visible"] = {
9738,
},
["Rage d'Arantir"] = {
9741,
},
["Delete Me"] = {
9743,
},
["Traduction de Jarkal"] = {
9744,
},
["Armure augmentée de 10"] = {
9760,
},
["Armure augmentée de 20"] = {
9761,
},
["Armure augmentée de 30"] = {
9762,
},
["Armure augmentée de 40"] = {
9763,
},
["Armure augmentée de 50"] = {
9764,
},
["Armure augmentée de 60"] = {
9765,
},
["Armure augmentée de 70"] = {
9766,
},
["Armure augmentée de 80"] = {
9767,
},
["Armure augmentée de 90"] = {
9768,
},
["Tour des Défias I"] = {
9772,
},
["Pointe de bouclier en mithril"] = {
9782,
},
["Artisan forgeron"] = {
9786,
},
["Fabricant d'armes"] = {
9787,
},
["Fabricant d'armures"] = {
9788,
},
["Artisan forgeur d'armes"] = {
9789,
},
["Artisan armurier"] = {
9790,
},
["Réparer le Collier de Talvash"] = {
9795,
},
["Corruptrice"] = {
10011,
},
["Oeil pour oeil"] = {
9799,
},
["Toucher de Zanzil"] = {
9810,
},
["Renvoi"] = {
9906,
1291499,
17106,
22067,
27564,
1267193,
1325764,
},
["Cuirasse en acier"] = {
9916,
},
["Pierre à aiguiser solide"] = {
9918,
},
["Silex à aiguiser solide"] = {
9920,
},
["Caillou solide"] = {
9921,
},
["Epaulières lourdes en mithril"] = {
9926,
},
["Gantelets lourds en mithril"] = {
9928,
},
["Jambières en plaques de mithril"] = {
9931,
},
["Heaume en plaques d'acier"] = {
9935,
},
["Renvoi de sort"] = {
9941,
9943,
10074,
11818,
21118,
23920,
},
["Invocation d'une trousse d'outils de voleur"] = {
9949,
},
["Gantelets en vrai-argent"] = {
9954,
},
["Cuirasse lourde en mithril"] = {
9959,
},
["Camail en mithril"] = {
9961,
},
["Bottes lourdes en mithril"] = {
9968,
},
["Cuirasse en vrai-argent"] = {
9974,
},
["Invocation du B.G.A.C."] = {
9977,
},
["Claymore en cuivre"] = {
9983,
},
["Marteau de guerre en bronze"] = {
9985,
},
["Epée de guerre en bronze"] = {
9986,
},
["Hache de guerre en bronze"] = {
9987,
},
["Etourdi"] = {
9992,
},
["Hache lourde en mithril"] = {
9993,
},
["Invocation de Polly Jr."] = {
9998,
},
["Plans : Lame corrompue en mithril"] = {
10000,
},
["Grande masse noire"] = {
10001,
},
["Le Briseur"] = {
10003,
},
["Lame fantôme"] = {
10007,
},
["Championne en vrai-argent"] = {
10015,
},
["Parade 100%"] = {
10021,
},
["Camouflage supérieur"] = {
10032,
},
["Invocation d'un éclat d'obsidienne"] = {
10061,
},
["Obsidienne brisée"] = {
10072,
},
["dmg3"] = {
10073,
},
["Tempête de sable"] = {
10092,
10134,
25160,
},
["Vents cinglants"] = {
10093,
25161,
},
["Tempêtes de sable"] = {
10094,
10132,
},
["Fonte du mithril"] = {
10097,
},
["Fonte du vrai-argent"] = {
10098,
},
["Repousser au loin"] = {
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
["Pistage (des bêtes)"] = {
10227,
},
["Invisibilité supérieure"] = {
369378,
370091,
370092,
370093,
371054,
371060,
1248956,
},
["Invocation de zombies de Zul'Farrak"] = {
10247,
},
["Minage d’artisan"] = {
10249,
},
["Réveiller les Gardiens terrestres"] = {
10252,
},
["Visuel de réveil du nain de pierre"] = {
10254,
},
["Saoul"] = {
10255,
},
["Réveiller le Garde de la Banque"] = {
10258,
},
["Réveiller le nain terrestre"] = {
10259,
},
["Self Visual - Sleep 90s (DND)"] = {
10263,
},
["Archaedas meurt"] = {
10264,
},
["Rupture de la veine jugulaire"] = {
10265,
},
["Perce-poumon"] = {
10266,
},
["Décimer"] = {
10268,
28375,
},
["Jugement"] = {
10321,
},
["Agro du Boss Uldaman"] = {
10340,
},
["Effet Gardien"] = {
10342,
},
["Mitrailleuse"] = {
10346,
15249,
25032,
},
["Archaedas Awaken Visual (DND)"] = {
10347,
},
["Régler"] = {
10348,
},
["Explosion de foudre"] = {
10387,
},
["Invocation d'un exilé prismatique"] = {
10388,
},
["Apparition de la fumée"] = {
10389,
},
["Echec de portail"] = {
10390,
},
["Sort d'apparition d'Arugal"] = {
10418,
},
["Dans la faille"] = {
10454,
},
["Séisme mineur"] = {
10455,
},
["Peau épaisse traitée"] = {
10482,
},
["Renfort d'armure épais"] = {
10487,
},
["Tunique de la nuit"] = {
10499,
},
["Bandeau de la nuit"] = {
10507,
},
["Cuirasse en écailles de tortue"] = {
10511,
439116,
439117,
},
["Brassards en écailles de tortue"] = {
10518,
},
["Pantalon de la nuit"] = {
10548,
},
["Casque en écailles de tortue"] = {
10552,
},
["Jambières en écailles de tortue"] = {
10556,
},
["Bottes de la nuit"] = {
10558,
10559,
},
["Patron : Pantalon du grand vaudou"] = {
10561,
},
["Patron : Casque armé du scorpide scorpide résistant"] = {
10571,
},
["Hurlement perçant"] = {
10576,
12323,
23600,
},
["Détruire les Gardiens terrestres"] = {
10604,
},
["Gantelets en écailles de dragon"] = {
10619,
10620,
},
["Casque tête-de-loup"] = {
10621,
1310990,
},
["Gantelets de la mer"] = {
10630,
},
["Casque de feu"] = {
10632,
},
["Cuirasse de plumes"] = {
10647,
10648,
},
["Cuirasse en écailles de dragon"] = {
10650,
},
["Travail du cuir d'écailles de dragon"] = {
10656,
10657,
},
["Travail du cuir élémentaire"] = {
10658,
10659,
},
["Travail du cuir tribal"] = {
10660,
10661,
},
["Artisan du cuir (artisan)"] = {
10663,
},
["Marche sur l'eau"] = {
10665,
},
["Gardiens terrestres détruits"] = {
10666,
},
["La colère des âges"] = {
10670,
},
["Esprit du sanglier"] = {
10671,
},
["Frappe du scorpok"] = {
10672,
},
["Invocation d'un cacatoès"] = {
10681,
},
["Invocation d'un poulet des prairies"] = {
10686,
},
["Invocation d'un roc de Plymouth blanc"] = {
10687,
},
["Repousser"] = {
10689,
19813,
26027,
28405,
28438,
30056,
448717,
467548,
467551,
1266453,
},
["Un esprit infaillible"] = {
10690,
},
["Domination spirituelle"] = {
10691,
},
["Disenchant (PT)"] = {
10694,
},
["Invocation d'un faeling"] = {
10700,
},
["Invocation d'une grenouille cracheuse"] = {
10701,
},
["Invocation d'une grenouille insulaire"] = {
10702,
},
["Invocation d'une chouette blanche"] = {
10708,
},
["Invocation d'un lapin"] = {
10710,
},
["Invocation d'un serpent albinos"] = {
10713,
},
["Invocation d'un coureur bleu"] = {
10715,
},
["Invocation d'un mocassin d'eau"] = {
10718,
},
["Invocation d'un jeune serpent"] = {
10719,
},
["Invocation d'un serpent écarlate"] = {
10720,
},
["Invocation d'un feu follet elfique"] = {
10721,
},
["Chute de Plumes"] = {
10729,
},
["Pacifier"] = {
10730,
},
["Eveil d'un zombie de Zul'Farrak"] = {
10731,
},
["Supercharge"] = {
10732,
},
["Annoncer le zombie de Zul'Farrak"] = {
10747,
},
["L'essor de l'esprit"] = {
10767,
},
["Artisan dépeceur"] = {
10769,
},
["Création du Tonneau de Weegli"] = {
10770,
},
["Eclats stellaires"] = {
19350,
},
["Invocation d'un haut-trotteur brun"] = {
10800,
},
["Invocation d'un haut-trotteur gris"] = {
10801,
},
["Invocation d'un haut-trotteur rose"] = {
10802,
},
["Invocation d'un haut-trotteur violet"] = {
10803,
},
["Invocation d'un haut-trotteur turquoise"] = {
10804,
},
["Briser les chaînes"] = {
10805,
10834,
10835,
10836,
},
["Danse fantôme"] = {
10807,
},
["Explosion d'âme"] = {
10828,
},
["Mécano-Glaceur inversé"] = {
10829,
},
["Annulation de masse"] = {
10832,
},
["Déflagration des arcanes"] = {
401729,
},
["Bandage épais en tisse-mage"] = {
10841,
},
[" Bandage épais en tisse-mage"] = {
10843,
},
["Artisan secouriste"] = {
10847,
},
["Forme de traquelune (pas invisible)"] = {
10849,
},
["Attraper une arme"] = {
10851,
},
["Invocation d'une blatte mécanique"] = {
10858,
},
["Création de Bâtonnet divino-matic"] = {
10859,
},
["Mise à jour"] = {
10860,
},
["Monte de raptor"] = {
10861,
10863,
},
["Larme de Razelikh I"] = {
10864,
},
["Larme de Razelikh II"] = {
10866,
},
["Faucher la foule"] = {
10887,
},
["Monte de cheval squelette"] = {
10906,
10921,
},
["Pilotage de mécanotrotteur"] = {
10907,
10908,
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
["Echo de rugissement"] = {
10967,
},
["Planer"] = {
11010,
17131,
},
["Gardien des pierres de Norgannon (passif)"] = {
11011,
},
["Gardien des pierres du Rejeton de Norgannon"] = {
11012,
},
["Invocation d'un sanglant Witherbark"] = {
11018,
},
["Pétrifier"] = {
11020,
22692,
436100,
},
["Invocation d'un parasite hazzali"] = {
11023,
},
["Repousseur 500"] = {
11027,
},
["Illusion permanente : prêtresse Tyriona"] = {
11048,
},
["Illusion permanente Tyrion"] = {
11067,
},
["Eclair de givre amélioré"] = {
11070,
},
["Trait de feu amélioré"] = {
11078,
},
["Garde de Zum'rah"] = {
11086,
},
["Métamorphose de Theka"] = {
11089,
},
["Gardien de feu amélioré"] = {
11094,
},
["Brûlure améliorée"] = {
11095,
},
["Choc de flammes amélioré"] = {
11108,
24491,
},
[" Apprendre Jambières de guerre orques"] = {
11132,
},
["Enclume bénie"] = {
11147,
},
["Nova de givre améliorée"] = {
11165,
},
["Fracasser"] = {
11170,
},
["Gel prolongé"] = {
11175,
},
["Froid hivernal"] = {
11180,
},
["Blizzard amélioré"] = {
11185,
},
["Cône de froid amélioré"] = {
11190,
},
["Détruire la porte de Zul'Farrak"] = {
11195,
},
["Un bandage a été appliqué récemment"] = {
11196,
},
[" Apprendre Heaume orné en mithril"] = {
11203,
},
[" Apprendre Bottes ornées en mithril"] = {
11204,
},
[" Apprendre Cuirasse ornée en mithril"] = {
11205,
},
["Objet visuel du Boss Uldaman"] = {
11206,
},
["Canalisation améliorée"] = {
11237,
},
["Impact des arcanes"] = {
11242,
},
["Géométrie des arcanes"] = {
11247,
},
["Sauvegarde des arcanes"] = {
11252,
},
["Contresort amélioré"] = {
11255,
},
["Transfert amélioré"] = {
11262,
12604,
},
["Force supérieure"] = {
11332,
11404,
13828,
1248444,
},
["Agilité supérieure"] = {
11333,
13823,
1248437,
},
["Poison instantané IV"] = {
11341,
},
["Poison instantané V"] = {
11342,
},
["Poison instantané VI"] = {
11343,
},
["Fusée rouge pour piège"] = {
11352,
},
["Poison mortel III"] = {
11357,
},
["Poison mortel IV"] = {
11358,
},
["Restauration"] = {
23493,
24379,
1232203,
1235473,
1286344,
},
["Téléportation à Gnomeregan"] = {
11362,
},
["La fuite du Bly's Band"] = {
11365,
},
["Elixir des arcanes"] = {
11461,
},
["Intelligence supérieure"] = {
11394,
11395,
13664,
13825,
},
["Poison de distraction mentale III"] = {
11400,
},
["Téléportation à Baie-du-Butin"] = {
11409,
436509,
439691,
},
["Quête - détruire le bateau pirate"] = {
11440,
},
["Toucher de Flétrissure"] = {
11441,
12947,
},
["Potion de mana supérieure"] = {
11448,
},
["Elixir d'Agilité"] = {
11449,
},
["Élixir de défense"] = {
11450,
},
["Huile d'immolation"] = {
11451,
},
["Potion de Restauration"] = {
11452,
},
["Cylindre damasquiné en mithril"] = {
12895,
},
["Breuvage de détection des morts-vivants"] = {
11460,
},
["Invoque le trésor du pirate et déclenche l'apparition du monstre."] = {
11462,
},
["Appel de pirate chasseur de trésors"] = {
11463,
},
["Elixir d'Intelligence supérieure"] = {
11465,
},
["Elixir d'Agilité supérieure"] = {
11467,
},
["Invocation de garde de Hurlevent"] = {
11475,
},
["Breuvage de détection des démons"] = {
11478,
},
["Invocation d'un boucanier chasseur de trésor"] = {
11485,
},
["Appel de bretteur chasseur de trésors"] = {
11487,
},
["Potion de soins excellente"] = {
11491,
},
["Effet Bombe ambulante"] = {
11504,
},
["Activer la Bombe A"] = {
11511,
},
["Crée une Carte perforée jaune"] = {
11512,
},
["Flasque vide"] = {
1307063,
},
["Activer la bombe 01"] = {
11518,
},
["Apprendre Invocation d'une succube"] = {
11519,
},
["Apprendre Invocation d'un marcheur du Vide"] = {
11520,
},
["Activer la bombe 02"] = {
11521,
},
[" Potion de restauration"] = {
11522,
},
["Activer la bombe 03"] = {
11523,
},
["Activer la bombe 04"] = {
11524,
},
["Crée une Carte perforée bleue"] = {
11525,
},
["Activer la bombe 05"] = {
11526,
},
["Activer la bombe 06"] = {
11527,
},
["Crée une Carte perforée rouge"] = {
11528,
},
["Remède contre la lèpre !"] = {
11534,
},
["Crée une Carte perforée prismatique"] = {
11545,
},
["Uldaman Sub-Boss Agro"] = {
11568,
},
["Partage d'informations des jumeaux"] = {
11591,
},
["Artisan alchimiste"] = {
11612,
},
["Invocation de grunt d'Orgrimmar"] = {
11632,
},
["Invocation d'un brave de Thunderbluff"] = {
11633,
},
["Appel de sentinelle de Darnassus"] = {
11634,
},
["Appel de montagnard de Forgefer"] = {
11635,
},
["Invocation d'un garde noir de Fossoyeuse"] = {
11636,
},
["Flasque lourde vide"] = {
11637,
},
["Invocation de protecteur de Mulgore"] = {
11645,
},
["Malédiction des éléments"] = {
11723,
11724,
},
["Création de Pierre de soins (majeure)"] = {
11731,
},
["Appel de gardien sen'jin"] = {
11755,
},
["Invocation du coffre de Gordunni (COBALT)"] = {
11756,
},
["Invocation de garde de la Horde"] = {
11794,
},
["Activer la Bombe B"] = {
11795,
},
["Activer la Bombe 01B"] = {
11796,
},
["Activer la Bombe 02B"] = {
11797,
},
["Activer la Bombe 03B"] = {
11798,
},
["Activer la Bombe 04B"] = {
11799,
},
["Activer la Bombe 05B"] = {
11800,
},
["Activer la Bombe 06B"] = {
11801,
},
["Mine terrestre sombrefer"] = {
11802,
},
["Invocation de sentinelle d'Astranaar"] = {
11803,
},
["Appel de sentinelle d'Auberdine"] = {
11804,
},
["Mine armée"] = {
11816,
11817,
},
["Invocation de sentinelles mécaniques"] = {
11819,
},
["Filet électrifié"] = {
11820,
441453,
},
["dmg4"] = {
11821,
},
["Invocation de garde noir des Pins argentés"] = {
11822,
},
["Invocation d'un montagnard de Thelsamar"] = {
11823,
},
["Proc passif de Bombe ambulante (100%)"] = {
11830,
},
["Invocation d'un protecteur du peuple"] = {
11855,
},
["Capturer un tréant"] = {
11877,
},
["Capturer un tréant (disparition)"] = {
11878,
},
["Créer un tréant miniaturisé"] = {
11884,
},
["Heurtoir de Gahz'rilla"] = {
11902,
},
["Appel d'esclave Sandfury"] = {
11904,
},
["Garde du filet"] = {
11920,
},
["Frappe"] = {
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
1308935,
},
["Herboristerie d’artisan"] = {
11994,
},
["Invocation d'un suinteux"] = {
12018,
12250,
},
["Augmente les dégâts des sorts de 18 aléatoire"] = {
12019,
},
["Fixer"] = {
12021,
463171,
},
["Présence spirituelle"] = {
12043,
},
["Pantalon en lin écru"] = {
12044,
},
["Bottes en lin écru"] = {
12045,
},
["Kilt simple"] = {
12046,
},
["Gilet noir en tisse-mage"] = {
12048,
439086,
439087,
},
["Pantalon noir en tisse-mage"] = {
12049,
},
["Robe noire en tisse-mage"] = {
12050,
},
["Evocation"] = {
28763,
},
["Pantalon en tisse-ombre"] = {
12052,
},
["Gants noirs en tisse-mage"] = {
12053,
},
["Robe en tisse-ombre"] = {
12055,
},
["Chemise orange en tisse-mage"] = {
12061,
},
["Sac en tisse-mage"] = {
12065,
},
["Gants en tisse-rêve"] = {
12067,
},
["Robe en étoffe cendrée"] = {
12069,
},
["Gilet en tisse-rêve"] = {
12070,
},
["Gants en tisse-ombre"] = {
12071,
},
["Bandeau noir en tisse-mage"] = {
12072,
},
["Bottes noires en tisse-mage"] = {
12073,
},
["Epaulières noires en tisse-mage"] = {
12074,
},
["Epaulières en tisse-ombre"] = {
12076,
},
["Robe noire simple"] = {
12077,
},
["Sac rouge en tisse-mage"] = {
12079,
},
["Bottes en tisse-ombre"] = {
12082,
},
["Bottes en étoffe cendrée"] = {
12088,
},
["Diadème en tisse-rêve"] = {
12092,
},
["Invocation de l'esprit de marche-mort atal'ai"] = {
12095,
},
["Pointe de bouclier"] = {
12099,
1283083,
12782,
446355,
},
["Charognard atal'ai"] = {
12134,
},
["Festin macabre"] = {
12139,
},
["Patron : Gants rouges en tisse-mage"] = {
12143,
},
["Invocation d'un squelette atal'ai"] = {
12151,
12504,
},
["Blessures profondes"] = {
12162,
12834,
23255,
23256,
},
["Spécialisation Arme 2M"] = {
12163,
20111,
},
["Déchirure musculaire"] = {
12166,
1283405,
},
["Surprise du trancheur Sombrefer"] = {
12168,
},
["Couture d’artisan"] = {
12181,
},
["Attaque du Tireur de précision"] = {
12198,
},
["Un homme à terre !"] = {
12218,
},
["Téléportation des Colosses jumeaux"] = {
12241,
12242,
},
["Jet de rets"] = {
12252,
},
["Poison virulent (proc)"] = {
12254,
16428,
21645,
22413,
},
["Add Moogly Radius (PT)"] = {
12256,
},
["Invocation d'un exhalombre"] = {
12258,
},
["Haubergeon grossier en cuivre"] = {
12260,
},
["Maître d’armes"] = {
12281,
12284,
12700,
1290261,
},
["Frappe héroïque améliorée"] = {
12282,
},
["Charge améliorée"] = {
12285,
},
["Pourfendre amélioré"] = {
12286,
21831,
},
["Coup de tonnerre amélioré"] = {
12287,
},
["Volée de coups améliorée"] = {
12288,
12707,
12708,
},
["Brise-genou amélioré"] = {
12289,
23694,
},
["Fulgurance améliorée"] = {
12290,
12963,
},
["Attaques circulaires"] = {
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
["Maîtrise tactique améliorée"] = {
12295,
},
["Maîtrise de la Rage"] = {
12296,
},
["Anticipation"] = {
12297,
16254,
20096,
},
["Spécialisation Bouclier"] = {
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
["Rage sanguinaire améliorée"] = {
12301,
},
["Provocation améliorée"] = {
12302,
12765,
},
["Maîtrise du blocage améliorée"] = {
12307,
12944,
12945,
},
["Fracasser armure amélioré"] = {
12308,
},
["Endurance de combat"] = {
12310,
17427,
17428,
17429,
},
["Coup de bouclier amélioré"] = {
12311,
},
["Mur protecteur amélioré"] = {
12312,
},
["Désarmement amélioré"] = {
12313,
},
["Cri de guerre amélioré"] = {
12318,
12857,
12858,
12860,
12861,
},
["Rafale"] = {
12319,
12966,
15088,
16256,
16257,
17687,
},
["Cruauté"] = {
12320,
},
["Voix tonitruante"] = {
12321,
},
["Colère déchaînée"] = {
12322,
12964,
},
["Cri démoralisant amélioré"] = {
12324,
12876,
12877,
12878,
12879,
},
["Rage intérieure améliorée"] = {
12325,
12863,
12864,
12865,
12866,
},
["Cri de défi amélioré"] = {
12327,
12886,
},
["Souhait mortel"] = {
12328,
},
["Enchaînement amélioré"] = {
12329,
},
["Lathoric le Noir"] = {
12332,
},
["Atal'ai Altar Light Visual (DND)"] = {
12348,
},
["Scorch Talent Test (PT)"] = {
12379,
},
["Canalisation de l'ombre"] = {
12380,
},
["Dynamite solide"] = {
12586,
},
["Invocation d'un serviteur squelettique"] = {
12420,
},
["Bombe explosive en mithril"] = {
12603,
},
["Evil God Counterspell"] = {
12458,
},
["Morsure du froid"] = {
12472,
},
["Invisibilité d'Eranikus l'Enchaîné"] = {
12495,
},
["Totem de squelette atal'ai"] = {
12506,
12507,
},
["Canalisation de l'eau"] = {
12508,
},
["Téléporte à la Tour d'Azshara"] = {
12509,
12510,
},
["Combinaison de torche"] = {
12511,
},
["Kalaran invoque une torche"] = {
12512,
},
["Téléportation à partir de la Tour d'Azshara"] = {
12520,
12521,
},
["Ombre d'Eranikus (effet visuel passif)"] = {
12535,
},
["Quête - Invocation d'un Tréant"] = {
12537,
},
["Griffe vorace"] = {
12538,
15608,
16553,
17470,
1327078,
1327079,
},
["Pourriture de la goule"] = {
12539,
12541,
16800,
},
["Bombe explosive"] = {
12619,
},
["Course dans les plaines"] = {
12566,
12567,
12568,
12821,
1259918,
1299038,
},
["Création de Pierre de voeu des dragons d'Ysera"] = {
12578,
},
["Batterie en or"] = {
12584,
},
["Poudre noire solide"] = {
12585,
},
["Tube en mithril"] = {
12589,
},
["Micro-ajusteur gyromatique"] = {
12590,
},
["Déclencheur instable"] = {
12591,
},
["Lunettes de feu"] = {
12594,
},
["Tromblon en mithril"] = {
12595,
},
["Balles perçantes en mithril"] = {
12596,
},
["Caisse en mithril"] = {
12599,
},
["Harmonisation de la magie"] = {
12606,
},
["Breuvage d’œil de chat"] = {
12609,
},
["Mort du sous-chef Sombrefer"] = {
12613,
},
["Lunettes roses"] = {
12618,
},
["Balle gyroscopique en mithril"] = {
12621,
},
["Lentille verte"] = {
12622,
},
["Suppression"] = {
12623,
18174,
},
["Petit dragon mécanique en mithril"] = {
12749,
23050,
},
["Invocation d'Hakkar"] = {
12639,
},
["Invocation d'un spectre de givre"] = {
12642,
12670,
12671,
},
["Illumination"] = {
20210,
20272,
415729,
1310908,
},
["Artisan ingénieur"] = {
12657,
},
["Bannir les Spectres de givre"] = {
12660,
},
["Gemmologie (compagnon)"] = {
12680,
},
["Gemology - Copper (DND)"] = {
12681,
},
["Gemology - Tin (DND)"] = {
12682,
},
["Gemmologue (compagnon)"] = {
12683,
},
["Gemmologie (expert)"] = {
12687,
},
["Gemmologue (expert)"] = {
12688,
},
["Gemology - Iron (DND)"] = {
12689,
},
["Gemology - Mithril (DND)"] = {
12690,
},
["Artisan (gemmologie)"] = {
12691,
},
["Artisan gemmologue"] = {
12692,
},
["Point d'apparition A de la salle de l'idole"] = {
12694,
},
["Effet Bonus de Rage de la Charge"] = {
12695,
12696,
},
["Hébétement prolongé"] = {
12705,
},
["Explosion de gemmes"] = {
12710,
},
["Recette du carburant de fusée gobelin"] = {
12715,
},
["Mortier des gobelins"] = {
12716,
12768,
},
["Boîte à \"Boum\" des gobelins"] = {
12720,
},
["Radio des gobelins"] = {
12722,
},
["Faux Belnistrasz"] = {
12728,
},
["Invocation d'un petit dragon mécanique en mithril"] = {
12736,
},
["Invocation d'un serviteur Infernal"] = {
12740,
},
["Rayon mortel gnome"] = {
13279,
13280,
13493,
},
["(DND) Belnistrasz Idol Shutdown Visual"] = {
12774,
},
["Défi"] = {
12792,
},
["Vengeance améliorée"] = {
12797,
},
["Tremblement de la caméra de la salle de l'idole"] = {
12816,
},
["Tueur de démons 18"] = {
12822,
},
["Tueur de démons 36"] = {
12823,
},
["Focalisation de sort"] = {
12854,
},
["Heurtoir amélioré"] = {
12862,
},
["Etat d'empoisonnement"] = {
12881,
},
["Longue-vue"] = {
436475,
},
["Téléportation à Razelikh"] = {
12885,
13142,
},
["Heurtoir circulaire"] = {
12887,
1309763,
},
["Léthargie profonde"] = {
437304,
437306,
1230239,
},
["Alarme mobile"] = {
12900,
},
["Petite radio gnome"] = {
12904,
},
["Coiffe de contrôle mental gnome"] = {
13181,
26740,
},
["Effet de Malédiction de Fel"] = {
12941,
12942,
12943,
},
["Puanteur pourrie"] = {
12946,
},
["L'Avatar d'Hakkar est invoqué"] = {
12948,
},
["Point d'apparition du boss de fin de la salle de l'idole"] = {
12949,
},
["Volonté de fer"] = {
12962,
},
["Dernier rempart"] = {
12975,
12976,
},
["Tueur de morts-vivants 39"] = {
12981,
},
["Créer le Parchemin de Yeh'kinya"] = {
12998,
},
["Rayon réducteur"] = {
13003,
},
["Croissance"] = {
13004,
22788,
24086,
24087,
468478,
468479,
},
["Colère d'Amnennar"] = {
13009,
},
["Dissoudre l'armure"] = {
13013,
},
["Thé de dorépine"] = {
13028,
},
[" Thé de dorépine"] = {
13029,
},
["Élixir de sang de troll puissant"] = {
13030,
},
["Téléportation au sol"] = {
13044,
},
["Lance-filet automatique"] = {
13099,
13119,
13138,
13139,
16566,
},
["Aspect du faucon"] = {
25406,
},
["Coq de combat"] = {
13166,
},
["Fureur du poulet"] = {
13168,
},
["Force augmentée 15"] = {
13198,
},
["Poison douloureux"] = {
13220,
13221,
},
["Poison douloureux II"] = {
13228,
},
["Poison douloureux III"] = {
13229,
},
["Poison douloureux IV"] = {
13230,
},
["Le mortier : rechargé"] = {
13240,
},
["Invocation de bombe des gobelins"] = {
13258,
},
["Familier explosif (passif)"] = {
13260,
},
["Désenchanter"] = {
13262,
},
["Disfonctionnement"] = {
13320,
},
["Invocation d'un Transpondeur"] = {
13325,
},
["Charge furieuse"] = {
13327,
22646,
},
["Lancer la clé"] = {
13398,
15619,
},
["Camouflage mineur"] = {
13418,
},
["Rentrer à la maison"] = {
13461,
},
["Blocage mineur"] = {
13462,
},
["Invocation de minuscules parasites Pétale-de-sang"] = {
13463,
},
["Formule : Ench. de bouclier (Protection inférieure)"] = {
13465,
},
["Créer la caisse du coffret à reliques"] = {
13487,
},
["Tueur de bêtes 63"] = {
13492,
},
["Suicide silencieux (Givre)"] = {
13520,
},
["Résistance inférieure (Ombre)"] = {
13523,
},
["Ench. de plastron (Absorption inférieure)"] = {
13539,
},
["Canalisation verte"] = {
13540,
},
["Déclencheurs Repousseur 500"] = {
13541,
13566,
},
["Invocation d'un oeuf de poule"] = {
13563,
},
["Faux déclencheur"] = {
13567,
18350,
409858,
},
["Vitesse de la monture"] = {
1315080,
},
["Aura de hâte"] = {
13589,
},
["Augmente les dégâts des arcanes de 1"] = {
13590,
},
["Augmente les dégâts des arcanes de 3"] = {
13591,
},
["Augmente les dégâts des arcanes de 4"] = {
13592,
},
["Augmente les dégâts des arcanes de 6"] = {
13593,
},
["Augmente les dégâts des arcanes de 7"] = {
13594,
},
["Augmente les dégâts des arcanes de 9"] = {
13595,
},
["Augmente les dégâts des arcanes de 10"] = {
13596,
},
["Augmente les dégâts des arcanes de 11"] = {
13597,
},
["Augmente les dégâts des arcanes de 13"] = {
13598,
},
["Augmente les dégâts des arcanes de 14"] = {
13599,
},
["Augmente les dégâts des arcanes de 16"] = {
13601,
},
["Augmente les dégâts des arcanes de 17"] = {
13602,
},
["Augmente les dégâts des arcanes de 19"] = {
13603,
},
["Augmente les dégâts des arcanes de 20"] = {
13604,
},
["Augmente les dégâts des arcanes de 21"] = {
13605,
},
["Filet lesté"] = {
13608,
14030,
15609,
},
["Caractéristiques mineures"] = {
13624,
},
["Caractéristiques inférieures"] = {
13625,
},
["Bâtonnet runique en or"] = {
13628,
},
["Tueur de bête inférieur"] = {
13650,
},
["Tueur d'élémentaire inférieur"] = {
13651,
},
["Parade augmentée : 1"] = {
13665,
},
["Parade augmentée : 2"] = {
13667,
},
["Parade augmentée : 3"] = {
13668,
},
["Esquive augmentée 2"] = {
13670,
},
["Esquive augmentée 3"] = {
13671,
},
["Esquive augmentée 4"] = {
13672,
},
["Esquive augmentée 5"] = {
13673,
},
["Blocage augmenté de 1"] = {
13674,
21466,
21467,
21468,
21469,
21470,
},
["Blocage augmenté de 2"] = {
13675,
21471,
21472,
21473,
21474,
},
["Blocage augmenté de 3"] = {
13676,
21475,
21476,
21477,
},
["Blocage augmenté de 4"] = {
13677,
21478,
21479,
21480,
21481,
},
["Bloquer augmenté de 6"] = {
13678,
},
["Blocage inférieur"] = {
13690,
},
["Grondement redoutable"] = {
13692,
},
["Formule : Ench. de gants (Dépeçage)"] = {
13699,
},
["Ench. de plastron (Caract. inférieures)"] = {
13701,
},
["Bâtonnet runique en vrai-argent"] = {
13702,
},
["Taillader et trancher"] = {
13706,
13709,
13960,
16459,
1290312,
},
["Spécialisation Arme de pugilat"] = {
13707,
13966,
13967,
13968,
13969,
442890,
},
["Réflexes-éclairs"] = {
13712,
},
["Déviation"] = {
13713,
13922,
16462,
19295,
20060,
1248664,
},
["Spécialisation Ambidextrie"] = {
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
["Casser le Samophlange"] = {
13727,
},
["Attaques optimisées"] = {
13732,
},
["Agilité augmentée : 15"] = {
13735,
},
["Suriner amélioré"] = {
13741,
},
["Endurcissement"] = {
13742,
},
["Sprint amélioré"] = {
13743,
30918,
},
["Poussée d'adrénaline"] = {
13750,
28752,
},
["Coup de pied amélioré"] = {
13754,
},
["Piège d’immolation"] = {
1230899,
},
["Invocation d'un cheval de guerre"] = {
13820,
},
["Caractéristiques"] = {
13824,
},
["Esprit supérieur"] = {
13826,
},
["Augmente les dégâts de feu de 29"] = {
13830,
},
["Minage avancé"] = {
13838,
},
["Herboristerie avancée"] = {
13839,
},
["Camouflage inférieur"] = {
13840,
},
["Endurance excellente"] = {
13862,
19985,
},
["Déluge de lames"] = {
13877,
1226883,
1230700,
},
["Poison d'affliction (proc)"] = {
13886,
},
["Vitesse mineure"] = {
13889,
},
["Poing de Ragnaros"] = {
13902,
20277,
},
["Prière du désespoir"] = {
19338,
459702,
},
["Créer un Totem élémentaire"] = {
13909,
},
["Forcer la création d'un Totem élémentaire"] = {
13910,
},
["Aura de Blazerunner"] = {
13913,
13914,
},
["Intelligence excellente"] = {
13918,
19987,
},
["Artisan enchanteur"] = {
13921,
},
["Vitesse de monture mineure"] = {
13927,
},
["Hâte mineure"] = {
13928,
},
["Déviation inférieure"] = {
13930,
},
["Ench. d'arme 2M (Impact supérieur)"] = {
13938,
},
["NPC PORT TEST"] = {
13954,
},
["Maître des illusions"] = {
13958,
},
["Créer la Bannière de Krom'zar"] = {
13965,
},
["Dissimulation"] = {
13975,
},
["Initiative"] = {
13976,
13977,
},
["Insaisissable"] = {
13981,
},
["Préparatifs"] = {
13983,
15250,
},
["Puissance d'attaque : 24"] = {
14027,
},
["Puissance d'attaque : 40"] = {
14049,
},
["Quête suicidaire"] = {
14050,
},
["Puissance d'attaque : 60"] = {
14052,
},
["Puissance d'attaque : 50"] = {
14056,
},
["Opportunité"] = {
14057,
},
["Assommer amélioré"] = {
14076,
14094,
14095,
},
["Embuscade améliorée"] = {
14079,
},
["Coups fourrés"] = {
14082,
},
["Distraction améliorée"] = {
14084,
},
["Puissance d'attaque : 36"] = {
14089,
},
["Tueur de démons 45"] = {
14097,
},
["Tueur de démons 117"] = {
14098,
},
["Coup puissant"] = {
14099,
1294312,
19132,
},
["Rugissement terrifiant"] = {
14100,
1294313,
29685,
1324618,
1327713,
},
["Fracasse-tête"] = {
14102,
1291712,
15652,
},
["Pointes"] = {
14104,
},
["Trait de givre"] = {
27808,
},
["Poison Pétale-de-sang (proc)"] = {
14111,
},
["Vigne flagellante"] = {
14112,
},
["Poisons améliorés"] = {
14113,
21881,
},
["Acide de tunnelier"] = {
14120,
},
["Mortalité"] = {
14128,
},
["Fièvre torride"] = {
14130,
},
["Fièvre torride (proc)"] = {
14133,
},
["Malice"] = {
14138,
},
["Impitoyable"] = {
14143,
},
["Attaques impitoyables"] = {
14144,
},
["Némésis"] = {
14156,
14157,
},
["Meurtre"] = {
14158,
},
["Achèvement"] = {
14162,
},
["Débiter amélioré"] = {
14165,
},
["Exposer l'armure amélioré"] = {
14168,
},
["Lames dentelées"] = {
14171,
461327,
461328,
},
["Aiguillon perfide amélioré"] = {
14174,
},
["Sang froid"] = {
14177,
},
["Frappes implacables"] = {
14179,
438545,
468807,
},
["Effet Frappes implacables"] = {
14181,
},
["Préméditation"] = {
14183,
},
["Préparation"] = {
14185,
422621,
},
["Scelle le destin"] = {
14186,
14189,
},
["Tueur de bêtes 27"] = {
14198,
},
["Oeuf Gorishi"] = {
14205,
},
["Invocation de larve Gorishi"] = {
14206,
},
["Explosion JD"] = {
14208,
},
["Invocation de chauve-souris déchue enragée"] = {
14252,
},
["Frappe fantomatique"] = {
14278,
1329326,
},
["Gardien Anubisath ciblé"] = {
14291,
},
["Jet de torche"] = {
14292,
},
["Baguette magique inférieure"] = {
14293,
},
["Invocation d'une wyverne enragée"] = {
14307,
},
["Invocation d'un gryphon enragé"] = {
14313,
},
["Invocation d'un hippogryphe enragé"] = {
14329,
},
["Agilité augmentée : 16"] = {
14330,
},
["Fendoir vicieux"] = {
14331,
16095,
},
["Agilité augmentée : 17"] = {
14369,
},
["Agilité augmentée : 18"] = {
14371,
},
["Bâtonnet doré"] = {
14379,
},
["Bâtonnet en vrai-argent"] = {
14380,
},
["Agilité augmentée : 19"] = {
14383,
},
["Agilité augmentée : 20"] = {
14384,
},
["Agilité augmentée : 21"] = {
14385,
},
["Agilité augmentée : 22"] = {
14386,
},
["Agilité augmentée : 23"] = {
14387,
},
["Agilité augmentée : 24"] = {
14388,
},
["Agilité augmentée : 25"] = {
14389,
},
["Agilité augmentée : 26"] = {
14390,
},
["Agilité augmentée : 27"] = {
14391,
},
["Agilité augmentée : 28"] = {
14392,
},
["Agilité augmentée : 29"] = {
14393,
},
["Agilité augmentée : 30"] = {
14394,
},
["Agilité augmentée : 31"] = {
14395,
},
["Agilité augmentée : 32"] = {
14396,
},
["Agilité augmentée : 33"] = {
14397,
},
["Agilité augmentée : 34"] = {
14398,
},
["Agilité augmentée : 35"] = {
14399,
},
["Agilité augmentée : 36"] = {
14400,
},
["Agilité augmentée : 37"] = {
14401,
},
["Agilité augmentée : 38"] = {
14402,
},
["Agilité augmentée : 39"] = {
14403,
},
["Agilité augmentée : 40"] = {
14404,
},
["Intelligence augmentée : 15"] = {
14405,
},
["Intelligence augmentée : 16"] = {
14406,
},
["Intelligence augmentée : 17"] = {
14407,
},
["Intelligence augmentée : 18"] = {
14408,
},
["Intelligence augmentée : 19"] = {
14409,
},
["Intelligence augmentée : 20"] = {
14410,
},
["Intelligence augmentée : 21"] = {
14411,
},
["Intelligence augmentée : 22"] = {
14412,
},
["Intelligence augmentée : 23"] = {
14413,
},
["Intelligence augmentée : 24"] = {
14414,
},
["Intelligence augmentée : 25"] = {
14415,
},
["Intelligence augmentée : 26"] = {
14416,
},
["Intelligence augmentée : 27"] = {
14417,
},
["Intelligence augmentée : 28"] = {
14418,
},
["Intelligence augmentée : 29"] = {
14419,
},
["Intelligence augmentée : 30"] = {
14420,
},
["Intelligence augmentée : 31"] = {
14421,
},
["Intelligence augmentée : 32"] = {
14422,
},
["Intelligence augmentée : 33"] = {
14423,
},
["Intelligence augmentée : 34"] = {
14424,
},
["Intelligence augmentée : 35"] = {
14425,
},
["Intelligence augmentée : 36"] = {
14426,
},
["Intelligence augmentée : 37"] = {
14427,
},
["Intelligence augmentée : 38"] = {
14428,
},
["Intelligence augmentée : 39"] = {
14429,
},
["Intelligence augmentée : 40"] = {
14430,
},
["Esprit augmenté : 15"] = {
14433,
},
["Esprit augmenté : 16"] = {
14435,
},
["Esprit augmenté : 17"] = {
14436,
},
["Esprit augmenté : 18"] = {
14437,
},
["Esprit augmenté : 19"] = {
14438,
},
["Esprit augmenté : 20"] = {
14439,
},
["Esprit augmenté : 21"] = {
14440,
},
["Esprit augmenté : 22"] = {
14441,
},
["Esprit augmenté : 23"] = {
14442,
},
["Esprit augmenté : 24"] = {
14444,
},
["Esprit augmenté : 25"] = {
14447,
},
["Esprit augmenté : 26"] = {
14448,
},
["Esprit augmenté : 27"] = {
14449,
},
["Esprit augmenté : 28"] = {
14450,
},
["Esprit augmenté : 29"] = {
14451,
},
["Esprit augmenté : 30"] = {
14452,
},
["Esprit augmenté : 31"] = {
14453,
},
["Esprit augmenté : 32"] = {
14454,
},
["Esprit augmenté : 33"] = {
14455,
},
["Esprit augmenté : 34"] = {
14456,
},
["Esprit augmenté : 36"] = {
14457,
},
["Esprit augmenté : 37"] = {
14458,
},
["Esprit augmenté : 38"] = {
14459,
},
["Esprit augmenté : 39"] = {
14460,
},
["Esprit augmenté : 40"] = {
14461,
},
["Endurance augmentée : 15"] = {
14462,
},
["Endurance augmentée : 16"] = {
14463,
},
["Endurance augmentée : 17"] = {
14464,
},
["Endurance augmentée : 18"] = {
14465,
},
["Endurance augmentée : 19"] = {
14466,
},
["Endurance augmentée : 20"] = {
14467,
},
["Endurance augmentée : 21"] = {
14468,
},
["Endurance augmentée : 22"] = {
14469,
},
["Endurance augmentée : 23"] = {
14470,
},
["Endurance augmentée : 24"] = {
14471,
},
["Endurance augmentée : 25"] = {
14472,
},
["Endurance augmentée : 26"] = {
14473,
},
["Endurance augmentée : 27"] = {
14474,
},
["Endurance augmentée : 28"] = {
14475,
},
["Endurance augmentée : 29"] = {
14476,
},
["Endurance augmentée : 30"] = {
14477,
},
["Endurance augmentée : 31"] = {
14478,
},
["Endurance augmentée : 32"] = {
14479,
},
["Endurance augmentée : 33"] = {
14480,
},
["Endurance augmentée : 34"] = {
14481,
},
["Endurance augmentée : 35"] = {
14482,
},
["Endurance augmentée : 36"] = {
14483,
},
["Endurance augmentée : 37"] = {
14484,
},
["Endurance augmentée : 38"] = {
14485,
},
["Endurance augmentée : 39"] = {
14486,
},
["Endurance augmentée : 40"] = {
14487,
},
["Force augmentée : 16"] = {
14488,
},
["Force augmentée : 17"] = {
14489,
},
["Force augmentée : 18"] = {
14490,
},
["Force augmentée : 19"] = {
14491,
},
["Force augmentée : 20"] = {
14492,
},
["Force augmentée : 21"] = {
14493,
},
["Force augmentée : 22"] = {
14494,
},
["Force augmentée : 23"] = {
14495,
},
["Force augmentée : 24"] = {
14496,
},
["Force augmentée : 25"] = {
14497,
},
["Force augmentée : 26"] = {
14498,
},
["Force augmentée : 27"] = {
14499,
},
["Force augmentée : 28"] = {
14500,
},
["Force augmentée : 29"] = {
14501,
},
["Force augmentée : 30"] = {
14502,
},
["Force augmentée : 31"] = {
14503,
},
["Force augmentée : 32"] = {
14504,
},
["Force augmentée : 33"] = {
14505,
},
["Force augmentée : 34"] = {
14506,
},
["Force augmentée : 35"] = {
14507,
},
["Force augmentée : 36"] = {
14508,
},
["Force augmentée : 37"] = {
14509,
},
["Force augmentée : 38"] = {
14510,
},
["Force augmentée : 39"] = {
14511,
},
["Force augmentée : 40"] = {
14512,
},
["Sagacité"] = {
14520,
},
["Résolution silencieuse"] = {
14523,
},
["Martyre"] = {
14531,
},
["Résistance au Feu augmentée : 01"] = {
14540,
},
["Résistance au Givre augmentée : 01"] = {
14541,
},
["Résistance au Givre augmentée : 02"] = {
14542,
},
["Résistance au Givre augmentée : 06"] = {
14543,
},
["Résistance au Givre augmentée : 03"] = {
14544,
},
["Résistance au Givre augmentée : 04"] = {
14545,
},
["Résistance au Givre augmentée : 05"] = {
14546,
},
["Résistance au Givre augmentée : 07"] = {
14547,
},
["Résistance au Givre augmentée : 08"] = {
14548,
},
["Résistance au Givre augmentée : 09"] = {
14549,
},
["Résistance au Givre augmentée : 10"] = {
14550,
},
["Résistance au Givre augmentée : 11"] = {
14551,
},
["Résistance au Givre augmentée : 12"] = {
14552,
},
["Résistance au Givre augmentée : 14"] = {
14553,
},
["Résistance au Givre augmentée : 13"] = {
14554,
},
["Résistance au Givre augmentée : 15"] = {
14555,
},
["Résistance au Givre augmentée : 16"] = {
14556,
},
["Résistance au Givre augmentée : 17"] = {
14557,
},
["Résistance au Givre augmentée : 19"] = {
14558,
},
["Résistance au Givre augmentée : 20"] = {
14559,
},
["Résistance au Givre augmentée : 21"] = {
14560,
},
["Résistance au Givre augmentée : 22"] = {
14561,
},
["Résistance au Givre augmentée : 23"] = {
14562,
},
["Résistance au Givre augmentée : 25"] = {
14563,
},
["Résistance au Givre augmentée : 26"] = {
14564,
},
["Tueur de bêtes 30"] = {
14565,
},
["Résistance au Givre augmentée : 27"] = {
14566,
},
["Résistance au Givre augmentée : 28"] = {
14567,
},
["Résistance au Givre augmentée : 29"] = {
14568,
},
["Résistance au Givre augmentée : 30"] = {
14569,
},
["Résistance au Givre augmentée : 31"] = {
14570,
},
["Résistance au Givre augmentée : 32"] = {
14571,
},
["Résistance au Givre augmentée : 33"] = {
14572,
},
["Résistance au Givre augmentée : 34"] = {
14573,
},
["Résistance au Givre augmentée : 35"] = {
14574,
},
["Résistance au Givre augmentée : 36"] = {
14575,
},
["Résistance au Givre augmentée : 37"] = {
14576,
},
["Résistance au Givre augmentée : 38"] = {
14577,
},
["Résistance au Givre augmentée : 39"] = {
14578,
},
["Résistance au Givre augmentée : 40"] = {
14579,
},
["Résistance au Givre augmentée : 18"] = {
14580,
},
["Résistance au Givre augmentée : 24"] = {
14581,
},
["Résistance au Feu augmentée : 02"] = {
14582,
},
["Résistance au Feu augmentée : 03"] = {
14583,
},
["Résistance au Feu augmentée : 04"] = {
14584,
},
["Résistance au Feu augmentée : 05"] = {
14585,
},
["Résistance au Feu augmentée : 06"] = {
14586,
},
["Résistance au Feu augmentée : 07"] = {
14587,
},
["Résistance au Feu augmentée : 08"] = {
14588,
},
["Résistance au Feu augmentée : 09"] = {
14589,
},
["Résistance au Feu augmentée : 10"] = {
14590,
},
["Résistance au Feu augmentée : 11"] = {
14591,
},
["Résistance au Feu augmentée : 12"] = {
14592,
},
["Résistance au Feu augmentée : 13"] = {
14593,
},
["Résistance au Feu augmentée : 14"] = {
14594,
},
["Résistance au Feu augmentée : 15"] = {
14595,
},
["Résistance au Feu augmentée : 16"] = {
14596,
},
["Résistance au Feu augmentée : 17"] = {
14597,
},
["Résistance au Feu augmentée : 18"] = {
14598,
},
["Résistance au Feu augmentée : 19"] = {
14599,
},
["Résistance au Feu augmentée : 20"] = {
14600,
},
["Résistance au Feu augmentée : 21"] = {
14601,
},
["Résistance au Feu augmentée : 22"] = {
14602,
},
["Résistance au Feu augmentée : 23"] = {
14603,
},
["Résistance au Feu augmentée : 24"] = {
14604,
},
["Résistance au Feu augmentée : 25"] = {
14605,
},
["Résistance au Feu augmentée : 26"] = {
14606,
},
["Résistance au Feu augmentée : 27"] = {
14607,
},
["Résistance au Feu augmentée : 28"] = {
14608,
},
["Résistance au Feu augmentée : 29"] = {
14609,
},
["Résistance au Feu augmentée : 30"] = {
14610,
},
["Résistance au Feu augmentée : 31"] = {
14611,
},
["Résistance au Feu augmentée : 32"] = {
14612,
},
["Résistance au Feu augmentée : 33"] = {
14613,
},
["Résistance au Feu augmentée : 34"] = {
14614,
},
["Résistance au Feu augmentée : 35"] = {
14615,
},
["Résistance au Feu augmentée : 36"] = {
14616,
},
["Résistance au Feu augmentée : 37"] = {
14617,
},
["Résistance au Feu augmentée : 38"] = {
14618,
},
["Résistance au Feu augmentée : 39"] = {
14619,
},
["Résistance au Feu augmentée : 40"] = {
14620,
},
["Résistance à la Nature augmentée : 01"] = {
14622,
},
["Résistance à la Nature augmentée : 02"] = {
14623,
},
["Résistance à la Nature augmentée : 03"] = {
14624,
},
["Résistance à la Nature augmentée : 04"] = {
14625,
},
["Résistance à la Nature augmentée : 05"] = {
14626,
},
["Résistance à la Nature augmentée : 07"] = {
14627,
},
["Résistance à la Nature augmentée : 08"] = {
14628,
},
["Résistance à la Nature augmentée : 09"] = {
14629,
},
["Résistance à la Nature augmentée : 10"] = {
14630,
},
["Résistance à la Nature augmentée : 06"] = {
14631,
},
["Résistance à la Nature augmentée : 11"] = {
14632,
},
["Résistance à la Nature augmentée : 12"] = {
14633,
},
["Résistance à la Nature augmentée : 13"] = {
14634,
},
["Résistance à la Nature augmentée : 14"] = {
14635,
},
["Résistance à la Nature augmentée : 15"] = {
14636,
},
["Résistance à la Nature augmentée : 16"] = {
14637,
},
["Résistance à la Nature augmentée : 17"] = {
14638,
},
["Résistance à la Nature augmentée : 18"] = {
14639,
},
["Résistance à la Nature augmentée : 19"] = {
14640,
},
["Résistance à la Nature augmentée : 20"] = {
14641,
},
["Invocation d'un gangrechien séide"] = {
14642,
},
["Résistance à la Nature augmentée : 21"] = {
14643,
},
["Résistance à la Nature augmentée : 22"] = {
14644,
},
["Résistance à la Nature augmentée : 23"] = {
14645,
},
["Résistance à la Nature augmentée : 24"] = {
14646,
},
["Résistance à la Nature augmentée : 25"] = {
14647,
},
["Résistance à la Nature augmentée : 26"] = {
14648,
},
["Résistance à la Nature augmentée : 27"] = {
14649,
},
["Résistance à la Nature augmentée : 28"] = {
14650,
},
["Résistance à la Nature augmentée : 29"] = {
14651,
},
["Résistance à la Nature augmentée : 30"] = {
14652,
},
["Résistance à la Nature augmentée : 31"] = {
14653,
},
["Résistance à la Nature augmentée : 32"] = {
14654,
},
["Résistance à la Nature augmentée : 33"] = {
14655,
},
["Résistance à la Nature augmentée : 34"] = {
14656,
},
["Résistance à la Nature augmentée : 35"] = {
14657,
},
["Résistance à la Nature augmentée : 36"] = {
14658,
},
["Résistance à la Nature augmentée : 37"] = {
14659,
},
["Résistance à la Nature augmentée : 38"] = {
14660,
},
["Résistance à la Nature augmentée : 39"] = {
14661,
},
["Résistance à la Nature augmentée : 40"] = {
14662,
},
["Résistance à l'Ombre augmentée : 01"] = {
14663,
},
["Résistance aux Arcanes augmentée : 01"] = {
14664,
},
["Résistance à l'Ombre augmentée : 02"] = {
14665,
},
["Résistance à l'Ombre augmentée : 03"] = {
14666,
},
["Résistance à l'Ombre augmentée : 04"] = {
14667,
},
["Résistance à l'Ombre augmentée : 05"] = {
14668,
},
["Résistance à l'Ombre augmentée : 06"] = {
14669,
},
["Résistance à l'Ombre augmentée : 07"] = {
14670,
},
["Résistance à l'Ombre augmentée : 08"] = {
14671,
},
["Résistance à l'Ombre augmentée : 09"] = {
14672,
},
["Résistance à l'Ombre augmentée : 10"] = {
14673,
},
["Résistance à l'Ombre augmentée : 11"] = {
14674,
},
["Résistance à l'Ombre augmentée : 12"] = {
14675,
},
["Résistance à l'Ombre augmentée : 13"] = {
14676,
},
["Résistance à l'Ombre augmentée : 14"] = {
14677,
},
["Résistance à l'Ombre augmentée : 15"] = {
14678,
},
["Résistance à l'Ombre augmentée : 16"] = {
14679,
},
["Résistance à l'Ombre augmentée : 17"] = {
14680,
},
["Résistance à l'Ombre augmentée : 18"] = {
14681,
},
["Résistance à l'Ombre augmentée : 19"] = {
14682,
},
["Résistance à l'Ombre augmentée : 20"] = {
14683,
},
["Résistance à l'Ombre augmentée : 21"] = {
14684,
},
["Résistance à l'Ombre augmentée : 22"] = {
14685,
},
["Résistance à l'Ombre augmentée : 23"] = {
14686,
},
["Résistance à l'Ombre augmentée : 24"] = {
14687,
},
["Résistance à l'Ombre augmentée : 25"] = {
14688,
},
["Résistance à l'Ombre augmentée : 26"] = {
14689,
},
["Résistance à l'Ombre augmentée : 27"] = {
14690,
},
["Résistance à l'Ombre augmentée : 28"] = {
14691,
},
["Résistance à l'Ombre augmentée : 29"] = {
14692,
},
["Résistance à l'Ombre augmentée : 30"] = {
14693,
},
["Résistance à l'Ombre augmentée : 31"] = {
14694,
},
["Résistance à l'Ombre augmentée : 32"] = {
14695,
},
["Résistance à l'Ombre augmentée : 33"] = {
14696,
},
["Résistance à l'Ombre augmentée : 35"] = {
14697,
},
["Résistance à l'Ombre augmentée : 36"] = {
14698,
},
["Résistance à l'Ombre augmentée : 37"] = {
14699,
},
["Résistance à l'Ombre augmentée : 38"] = {
14700,
},
["Résistance à l'Ombre augmentée : 39"] = {
14701,
},
["Résistance à l'Ombre augmentée : 40"] = {
14702,
},
["Résistance à l'Ombre augmentée : 34"] = {
14703,
},
["Résistance aux Arcanes augmentée : 02"] = {
14704,
},
["Résistance aux Arcanes augmentée : 03"] = {
14705,
},
["Résistance aux Arcanes augmentée : 04"] = {
14706,
},
["Résistance aux Arcanes augmentée : 05"] = {
14707,
},
["Résistance aux Arcanes augmentée : 06"] = {
14708,
},
["Résistance aux Arcanes augmentée : 07"] = {
14709,
},
["Résistance aux Arcanes augmentée : 08"] = {
14710,
},
["Résistance aux Arcanes augmentée : 09"] = {
14711,
},
["Résistance aux Arcanes augmentée : 10"] = {
14712,
},
["Résistance aux Arcanes augmentée : 11"] = {
14713,
},
["Résistance aux Arcanes augmentée : 12"] = {
14714,
},
["Résistance aux Arcanes augmentée : 13"] = {
14715,
},
["Résistance aux Arcanes augmentée : 14"] = {
14716,
},
["Résistance aux Arcanes augmentée : 15"] = {
14717,
},
["Résistance aux Arcanes augmentée : 16"] = {
14718,
},
["Résistance aux Arcanes augmentée : 17"] = {
14719,
},
["Résistance aux Arcanes augmentée : 18"] = {
14720,
},
["Résistance aux Arcanes augmentée : 19"] = {
14721,
},
["Résistance aux Arcanes augmentée : 20"] = {
14722,
},
["Résistance aux Arcanes augmentée : 21"] = {
14723,
},
["Résistance aux Arcanes augmentée : 22"] = {
14724,
},
["Résistance aux Arcanes augmentée : 23"] = {
14725,
},
["Résistance aux Arcanes augmentée : 24"] = {
14726,
},
["Résistance aux Arcanes augmentée : 25"] = {
14727,
},
["Résistance aux Arcanes augmentée : 26"] = {
14728,
},
["Résistance aux Arcanes augmentée : 27"] = {
14729,
},
["Résistance aux Arcanes augmentée : 28"] = {
14730,
},
["Résistance aux Arcanes augmentée : 29"] = {
14731,
},
["Résistance aux Arcanes augmentée : 30"] = {
14732,
},
["Résistance aux Arcanes augmentée : 31"] = {
14733,
},
["Résistance aux Arcanes augmentée : 32"] = {
14734,
},
["Résistance aux Arcanes augmentée : 33"] = {
14735,
},
["Résistance aux Arcanes augmentée : 34"] = {
14736,
},
["Résistance aux Arcanes augmentée : 35"] = {
14737,
},
["Résistance aux Arcanes augmentée : 36"] = {
14738,
},
["Résistance aux Arcanes augmentée : 37"] = {
14739,
},
["Résistance aux Arcanes augmentée : 38"] = {
14740,
},
["Résistance aux Arcanes augmentée : 39"] = {
14741,
},
["Résistance aux Arcanes augmentée : 40"] = {
14742,
},
["Feu intérieur amélioré"] = {
14747,
},
["Mot de pouvoir : Bouclier amélioré"] = {
14748,
},
["Mot de pouvoir : Robustesse amélioré"] = {
14749,
14767,
},
["Brûlure de mana améliorée"] = {
14750,
},
["Focalisation améliorée"] = {
14751,
},
["Retenu"] = {
14775,
},
["Point d'apparition C de la salle de l'idole"] = {
14801,
},
["Point d'apparition B de la salle de l'idole"] = {
14802,
},
["Armure augmentée de 200"] = {
14803,
},
["Copie de Libérer Grifferage"] = {
14804,
},
["Baguette magique supérieure"] = {
14807,
},
["Baguette mystique inférieure"] = {
14809,
},
["Baguette mystique supérieure"] = {
14810,
439134,
439135,
},
["Chope d'ivrogne sombrefer"] = {
14813,
},
["Empathie"] = {
14816,
},
["Auto-immobilisation - 15 secondes"] = {
14821,
},
["Rage éthylique"] = {
14822,
14872,
22835,
},
["Boire"] = {
14823,
},
["Test Enchant Fire Weapon"] = {
14847,
},
["Effet visuel sans talent"] = {
14867,
},
["Stupeur éthylique"] = {
14869,
14870,
},
["Transformation d'Arei"] = {
14888,
},
["Spécialisation (Sacré)"] = {
14889,
},
["Coup désarçonnant"] = {
14890,
},
["Fonte du sombrefer"] = {
14891,
14894,
},
["Inspiration"] = {
14892,
},
["Soins spirituels"] = {
14898,
},
["Direction spirituelle"] = {
14901,
},
["Maître guérisseur"] = {
14904,
15024,
15025,
15026,
15027,
},
["Rénovation améliorée"] = {
14908,
},
["Lumière incendiaire"] = {
14909,
},
["Soin amélioré"] = {
14912,
},
["Concentration crépusculaire"] = {
14913,
},
["Self Visual - Sleep Until Cancelled (DND)"] = {
14915,
16093,
},
["Philtre d'amour de Nagmara"] = {
14928,
},
["Carquois de tir rapide"] = {
14930,
},
["Giberne en cuir épais"] = {
14932,
},
["Esprit augmenté : 35"] = {
14934,
},
["Agilité augmentée : 41"] = {
14935,
},
["Agilité augmentée : 42"] = {
14936,
},
["Agilité augmentée : 43"] = {
14937,
},
["Agilité augmentée : 44"] = {
14938,
},
["Agilité augmentée : 45"] = {
14939,
},
["Agilité augmentée : 46"] = {
14940,
},
["Intelligence augmentée : 41"] = {
14941,
},
["Intelligence augmentée : 42"] = {
14942,
},
["Intelligence augmentée : 43"] = {
14943,
},
["Intelligence augmentée : 44"] = {
14944,
},
["Intelligence augmentée : 45"] = {
14945,
},
["Intelligence augmentée : 46"] = {
14946,
},
["Esprit augmenté : 41"] = {
14947,
},
["Esprit augmenté : 42"] = {
14948,
},
["Esprit augmenté : 43"] = {
14949,
},
["Esprit augmenté : 44"] = {
14950,
},
["Esprit augmenté : 45"] = {
14951,
},
["Esprit augmenté : 46"] = {
14952,
},
["Endurance augmentée : 41"] = {
14953,
},
["Endurance augmentée : 42"] = {
14954,
},
["Endurance augmentée : 43"] = {
14955,
},
["Endurance augmentée : 44"] = {
14956,
},
["Endurance augmentée : 45"] = {
14957,
},
["Endurance augmentée : 46"] = {
14958,
},
["Force augmentée : 41"] = {
14959,
},
["Force augmentée : 42"] = {
14960,
},
["Force augmentée : 43"] = {
14961,
},
["Force augmentée : 44"] = {
14962,
},
["Force augmentée : 45"] = {
14963,
},
["Force augmentée : 46"] = {
14964,
},
["Résistance aux Arcanes augmentée : 41"] = {
14965,
},
["Résistance aux Arcanes augmentée : 42"] = {
14966,
},
["Résistance aux Arcanes augmentée : 43"] = {
14967,
},
["Résistance aux Arcanes augmentée : 44"] = {
14968,
},
["Résistance aux Arcanes augmentée : 45"] = {
14969,
},
["Résistance aux Arcanes augmentée : 46"] = {
14970,
},
["Résistance au Feu augmentée : 41"] = {
14971,
},
["Résistance au Feu augmentée : 42"] = {
14972,
},
["Résistance au Feu augmentée : 43"] = {
14973,
},
["Résistance au Feu augmentée : 44"] = {
14974,
},
["Résistance au Feu augmentée : 45"] = {
14975,
},
["Résistance au Feu augmentée : 46"] = {
14976,
},
["Résistance au Givre augmentée : 41"] = {
14977,
},
["Résistance au Givre augmentée : 42"] = {
14978,
},
["Résistance au Givre augmentée : 43"] = {
14979,
},
["Résistance au Givre augmentée : 44"] = {
14980,
},
["Résistance au Givre augmentée : 45"] = {
14981,
},
["Résistance au Givre augmentée : 46"] = {
14982,
},
["Vigueur"] = {
14983,
1310708,
},
["Résistance à la Nature augmentée : 41"] = {
14984,
},
["Résistance à la Nature augmentée : 42"] = {
14985,
},
["Résistance à la Nature augmentée : 43"] = {
14986,
},
["Résistance à la Nature augmentée : 44"] = {
14987,
},
["Résistance à la Nature augmentée : 45"] = {
14988,
},
["Résistance à la Nature augmentée : 46"] = {
14989,
},
["Résistance à l'Ombre augmentée : 41"] = {
14990,
},
["Résistance à l'Ombre augmentée : 42"] = {
14991,
},
["Résistance à l'Ombre augmentée : 43"] = {
14992,
},
["Résistance à l'Ombre augmentée : 44"] = {
14993,
},
["Résistance à l'Ombre augmentée : 45"] = {
14994,
},
["Résistance à l'Ombre augmentée : 46"] = {
14995,
},
["Mal de la résurrection"] = {
15007,
},
["Psychométrie"] = {
15050,
},
["Mouvement de distraction"] = {
15051,
15056,
},
["Test de distraction"] = {
15054,
15055,
},
["Instabilité des arcanes"] = {
15058,
},
["Nagmara + Rocknot"] = {
15064,
},
["Créer la Transcription de la tablette"] = {
15065,
},
["Invocation de marcheurs du Vide"] = {
15092,
15093,
15094,
},
["Invocation des gardiens des rêves illusoires"] = {
15114,
},
["Balise cénarienne"] = {
15120,
},
["Portail du Bouclier balafré"] = {
15125,
},
["Invocation d'un diablotin ardent"] = {
15126,
15127,
},
["Création de Pierre étincelante"] = {
15187,
},
["Créer le Manuel d'utilisateur du Pilon"] = {
15211,
},
["Nova sacrée"] = {
437821,
437823,
},
["Invocation d'une Salve infernale"] = {
15247,
},
["Jambe"] = {
15248,
15617,
},
["Tonneau piège"] = {
15252,
},
["Trousse de réparation mécanique"] = {
15255,
},
["Tissage de l'ombre"] = {
15257,
},
["Ténèbres"] = {
15259,
},
["Focalisation de l'ombre"] = {
15260,
},
["Aveuglement"] = {
15268,
15323,
15324,
15325,
15326,
},
["Connexion spirituelle"] = {
15270,
},
["Attaque mentale améliorée"] = {
15273,
},
["Oubli amélioré"] = {
15274,
},
["Mot de l'ombre : Douleur amélioré"] = {
15275,
},
["Enfermer le Prophète ardent"] = {
15281,
},
["Prophète ardent enfermé"] = {
15282,
},
["Plans : Harnois en sombrefer"] = {
15299,
},
["DEBUG Créer le manuel du Samophlange"] = {
15304,
},
["Affinité avec l'Ombre"] = {
15318,
},
["Disparition de Nagmara"] = {
15341,
},
["Créer des baies de fleur-de-vent"] = {
15342,
},
["Créer des tubercules de navetille"] = {
15343,
},
["Créer un Souffle de dragon nocturne"] = {
15344,
},
["Objet +Mana Jambe R1"] = {
15345,
},
["Armure augmentée de 130"] = {
15367,
},
["Objet +PV Jambe R1"] = {
15388,
},
["Objet +CA Jambe R1"] = {
15390,
},
["Cri psychique amélioré"] = {
15392,
},
["Objet +RF Jambe R1"] = {
15393,
},
["Objet +FOR Jambe R1"] = {
15396,
},
["Objet +END Jambe R1"] = {
15399,
},
["Objet +AGI Jambe R1"] = {
15401,
},
["Objet +INT Jambe R1"] = {
15403,
},
["Objet +ESP Jambe R1"] = {
15405,
},
["Fouet mental"] = {
368320,
},
["Objet +MANA/RF Jambe R2"] = {
15408,
},
["Objet +PV/RF Jambe R2"] = {
15428,
},
["Objet +CA/RF Jambe R2"] = {
15437,
},
["Objet +FOR/RF Jambe R2"] = {
15440,
},
["Objet +END/RF Jambe R2"] = {
15442,
},
["Objet +AGI/RF Jambe R2"] = {
15445,
},
["Objet +INT/RF Jambe R2"] = {
15447,
},
["Objet +ESP/RF Jambe R2"] = {
15456,
},
["Objet +FOR/END Jambe R3"] = {
15461,
},
["Objet +CA/RF Jambe R3"] = {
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
["Linceul de toiles"] = {
15471,
},
["Explosion de rets"] = {
15474,
16469,
},
["Objet +MANA/RF Jambe R3"] = {
15488,
},
["Objet +INT/ESP Jambe R3"] = {
15489,
},
["Armure augmentée de 120"] = {
15508,
},
["Saoul - Effet Visuel d'Incantation canalisée"] = {
15533,
},
["Invocation d'un Bâton de commandement"] = {
15539,
},
["Armes de pugilat"] = {
15590,
15992,
1303015,
},
["Force de volonté"] = {
15595,
18544,
18547,
18548,
18549,
18550,
},
["Main de justice"] = {
15601,
},
["Hostefer"] = {
15641,
15642,
},
["Réveille la princesse"] = {
15658,
},
["Princesse sauvée"] = {
15660,
},
["Armure augmentée de 100"] = {
15666,
1324287,
},
["Armure augmentée de 250"] = {
15687,
},
["Tueur de bêtes 42"] = {
15688,
},
["Tueur de bêtes 105"] = {
15689,
},
["Armure augmentée de 150"] = {
15693,
},
["Augmente les soins de 53"] = {
15696,
},
["Invocation d'un flammide incendiaire"] = {
15710,
},
["Invocation d'un flammide enragé"] = {
15711,
},
["Boomerang"] = {
15713,
},
["Invocation"] = {
15734,
464847,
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
["Flash de l'arène"] = {
15737,
15739,
15740,
15741,
},
["Invocation d'un dragonnet de la colonie"] = {
15745,
},
["Déranger l'Oeuf de la colonie"] = {
15746,
},
["Charge de bouclier"] = {
15749,
1283407,
19131,
},
["Sort d'apparition du dragonnet de la colonie"] = {
15750,
},
["Mécanotrotteur vert"] = {
15780,
},
["Mécanotrotteur acier"] = {
15781,
},
["Mort du Jeune sabre-de-givre"] = {
15782,
},
["Maillet"] = {
15793,
},
["Souffle de foudre"] = {
24845,
25013,
25014,
25015,
25016,
25017,
},
["Armure augmentée de 1000"] = {
15805,
},
["Puissance d'attaque : 34"] = {
15806,
},
["Puissance d'attaque : 32"] = {
15807,
},
["Puissance d'attaque : 38"] = {
15808,
},
["Puissance d'attaque : 42"] = {
15809,
},
["Puissance d'attaque : 44"] = {
15810,
},
["Puissance d'attaque : 46"] = {
15811,
},
["Puissance d'attaque : 52"] = {
15812,
},
["Puissance d'attaque : 54"] = {
15813,
},
["Puissance d'attaque : 56"] = {
15814,
},
["Puissance d'attaque : 58"] = {
15815,
},
["Puissance d'attaque : 62"] = {
15816,
},
["Puissance d'attaque : 64"] = {
15817,
},
["Puissance d'attaque : 66"] = {
15818,
},
["Puissance d'attaque : 68"] = {
15819,
},
["Puissance d'attaque : 70"] = {
15820,
},
["Puissance d'attaque : 72"] = {
15821,
},
["Puissance d'attaque : 74"] = {
15823,
},
["Puissance d'attaque : 76"] = {
15824,
},
["Puissance d'attaque : 78"] = {
15825,
},
["Puissance d'attaque : 80"] = {
15826,
},
["Puissance d'attaque : 82"] = {
15827,
},
["Puissance d'attaque : 84"] = {
15828,
},
["Puissance d'attaque : 86"] = {
15829,
},
["Puissance d'attaque : 88"] = {
15830,
},
["Puissance d'attaque : 90"] = {
15831,
},
["Puissance d'attaque : 92"] = {
15832,
},
["Potion de sommeil sans rêve"] = {
15833,
},
["Coup de queue"] = {
15847,
437375,
449890,
474742,
},
["Empaler"] = {
15860,
16001,
16493,
24049,
26025,
26548,
28783,
},
["Gardien guérisseur excellent"] = {
15869,
15872,
},
["Recette : Aile de chauve-souris croustillante"] = {
15936,
},
["Compétence de pêche +3"] = {
15956,
},
["Armure augmentée de 300"] = {
15957,
},
["Résistance à la magie 10 augmentée"] = {
15967,
},
["Dague d'acier luisante"] = {
15972,
15974,
},
["Plans : Lame dorée flamboyante"] = {
15975,
},
["Percer"] = {
15976,
1287886,
15978,
21911,
},
[" Haches à deux mains"] = {
15985,
},
["Disparition de Bijou"] = {
15993,
},
["Invocation d'un gangrechien ardent"] = {
16002,
},
["Invocation d'un gangregarde ardent"] = {
16004,
},
["Crée une Essence de Rejeton"] = {
16027,
},
["Créer un Oeufilloscope"] = {
16029,
},
["Mélange les Limons"] = {
16032,
},
["Commotion"] = {
16035,
1318185,
},
["Sonde mentale"] = {
16037,
},
["Appel des flammes"] = {
16038,
},
["Convection"] = {
16039,
},
["Réverbération"] = {
16040,
},
["Emprise de la terre"] = {
16043,
},
["Prophète ardent en pleine forme"] = {
16047,
},
["Croissance du Prophète ardent"] = {
16048,
16049,
},
["Barrière de lumière"] = {
16051,
},
["Transformation du Prophète ardent"] = {
16052,
},
["Flammes des dragons noirs"] = {
16054,
},
["Attaque Nefarius 001"] = {
16069,
},
["Apparition de Gangregarde ardent"] = {
16074,
},
["Lancer de Hache"] = {
16075,
},
["Maître de guerre Voone, non armé passif"] = {
16076,
},
["Disparition du Prophète ardent"] = {
16078,
},
["Épreuve du feu"] = {
16086,
},
["Grondement ébranleur"] = {
16096,
},
["Invocation d'une jeune araignée aiguillon"] = {
16103,
16416,
16453,
},
["Cristalliser"] = {
16104,
},
["Appel de la foudre"] = {
16120,
},
["Eclipse"] = {
16121,
16122,
},
["Emote de préinvocation de l'invocateur de Blackhand"] = {
16134,
16135,
},
["Invocation d'un portail"] = {
16136,
16139,
},
["Cadavre explosif"] = {
16140,
16141,
},
["Cadavre véreux"] = {
16142,
},
["Fonte du thorium"] = {
16153,
16154,
},
["Focalisation élémentaire"] = {
16164,
},
["Maîtrise de la foudre"] = {
16579,
16580,
16581,
16582,
434357,
434418,
},
["Rend Blackhand monté"] = {
16167,
},
["Volonté renforcée"] = {
16171,
},
["Focalisation totémique"] = {
16173,
},
["Guérison des anciens"] = {
16176,
},
["Focalisation des flots"] = {
16179,
},
["Soutien de la nature"] = {
16180,
16196,
16198,
},
["Focalisation des soins"] = {
16181,
},
["Vague de soins améliorée"] = {
16182,
},
["Réincarnation améliorée"] = {
16184,
},
["Totems de restauration"] = {
16187,
},
["Rapidité de la nature"] = {
16188,
17116,
29274,
},
["Maîtrise totémique"] = {
16189,
},
["Maîtrise des flots"] = {
16194,
},
["Animation d'Entraves de glace"] = {
16245,
},
["Frappe foudroyante"] = {
16255,
},
["Totems gardiens"] = {
16258,
},
["Totems renforcés"] = {
16259,
16295,
},
["Bouclier de foudre amélioré"] = {
16261,
},
["Loup fantôme amélioré"] = {
16262,
},
["Armes élémentaires"] = {
16266,
},
["Armes spirituelles"] = {
16268,
},
["Haches et masses à deux mains"] = {
16269,
},
["Assommoir cadavérique"] = {
16310,
},
["Toucher de Vaelastrasz"] = {
16319,
},
["Invocation d'un cadavre démembré"] = {
16324,
},
["Invocation de Rend Blackhand"] = {
16328,
},
["Défense incorporelle"] = {
16331,
},
["Toucher divin de Vaelastrasz"] = {
16332,
},
["Invocation d'un fantôme malveillant"] = {
16334,
},
["Invocation d'un fantôme de colère"] = {
16335,
},
["Créer la Cache de Mau'ari"] = {
16351,
},
["Apparition de Vaelastrasz"] = {
16354,
},
["Rend demande des enchantements"] = {
16364,
16365,
},
["Insectes"] = {
16369,
},
["Vers"] = {
16370,
},
["Rats"] = {
16371,
},
["Protection chromatique : Feu"] = {
16373,
},
["Ozzie explose"] = {
16379,
},
["Protection chromatique : Nature"] = {
16391,
},
["Protection chromatique : Givre"] = {
16392,
},
["Bannissement de l'Ecaille"] = {
16404,
},
["Scarabées des cryptes"] = {
16418,
16594,
16795,
1220529,
},
["Scarabée des cryptes confus"] = {
16420,
},
["Forme de dragon de Vaelastrasz"] = {
16421,
},
["Suicide du Scarabée des cryptes passif"] = {
16423,
},
["Suicide du Scarabée des cryptes"] = {
16424,
},
["Un Alien tue un Sire"] = {
16426,
},
["Pourriture noire"] = {
16448,
},
["Gelée urticante"] = {
16449,
1302838,
},
["Tuer le sbire d'Urok"] = {
16452,
},
["Appeler des amis"] = {
16457,
},
["Peste de goule"] = {
16458,
},
["Morsures purulentes"] = {
16460,
},
["Dysenterie des Gelées"] = {
16461,
},
["Transformation de Kirtonos"] = {
16467,
},
["Lait matriarcal"] = {
16468,
},
["Urok invoqué"] = {
16473,
},
["Crée un déclencheur de la colonie"] = {
16474,
},
["Folie sanguinaire"] = {
16487,
16488,
437713,
},
["Affinité des chardons"] = {
16499,
},
["Libérer le chaton de Winna"] = {
16502,
},
["Piège de Tigre à dents de sabre corrompu"] = {
16507,
},
["Rugissement d'intimidation"] = {
16508,
},
["Corrupted Saber Visual (DND)"] = {
16510,
},
["Hémorragie"] = {
16511,
1290240,
},
["Poisons abominables"] = {
16513,
},
["Sentinelle worg"] = {
16527,
},
["Destroy Totems (PT)"] = {
16529,
},
["Protection de la Couveuse"] = {
16530,
},
["Invocation d'un squelette fragile"] = {
16531,
},
["Objet visuel Prophète ardent"] = {
16532,
},
["Début Prophète ardent"] = {
16533,
},
["Bonus aux dégâts du prophète ardent"] = {
16534,
},
["Bastion"] = {
16538,
},
["Ordres de Goretooth"] = {
16548,
},
["Etouffement"] = {
16555,
16563,
},
["Déranger l'Oeuf de la colonie (RAPIDE)"] = {
16556,
},
["Détruire la Lance"] = {
16557,
16558,
},
["Les sbires d'Urok disparaissent"] = {
16562,
},
["Bile putride"] = {
16574,
16575,
},
["Empressement élémentaire"] = {
16578,
},
["Elixir Noggenfogger"] = {
16591,
16593,
16595,
},
["Invocation d'un zombie"] = {
16590,
},
["Bénédiction du chef de guerre"] = {
16609,
355366,
1304594,
},
["Peau tranchante"] = {
16610,
},
["La force d’Agammagan"] = {
16612,
},
["Foudre"] = {
1304536,
1310142,
1310516,
},
["Coeur de lion"] = {
16617,
},
["L'esprit du vent"] = {
16618,
},
["Quête - Invocation de Parasite temporel lors de la mort"] = {
16619,
},
["Pointe de bouclier en thorium"] = {
16624,
},
["Quête - Invocation d'un parasite temporel n°2"] = {
16630,
},
["Quête - Invocation d'un parasite temporel n°3"] = {
16631,
},
["Vaelan apparaît"] = {
16634,
},
["Charge du berserker"] = {
16636,
19471,
22886,
26561,
460765,
460766,
460767,
1270802,
},
["Augmente les dégâts de nature de 34"] = {
16638,
},
["Silex à aiguiser dense"] = {
16639,
},
["Caillou dense"] = {
16640,
},
["Pierre à aiguiser dense"] = {
16641,
},
["Pépin est Preste-Jugeote"] = {
16710,
},
["Fantomatique"] = {
441927,
},
["Projeter"] = {
16716,
16717,
},
["Dépeceuse de Pépin"] = {
16718,
},
["Invocation du générateur de Pépin"] = {
16721,
},
["Durability Damage (PT)"] = {
16722,
},
["Tient un fusil"] = {
16723,
},
["Maîtrise des arcanes"] = {
16734,
16735,
16736,
16737,
16738,
},
["Pépin donneur de quête activé"] = {
16743,
},
["Dégainer le fusil"] = {
16756,
},
["Allonge arctique"] = {
16757,
},
["Chatouilles de Warosh"] = {
16771,
},
["Tir de mortier"] = {
16786,
},
["Téléportation de Warosh"] = {
16787,
},
["Colère furieuse"] = {
16791,
16792,
},
["Transformation de Warosh"] = {
16801,
},
["Déflagration"] = {
461216,
},
["Copie de Téléportation simple"] = {
16807,
},
["Apparition de Gelée bilieuse"] = {
16809,
},
["Colère améliorée"] = {
16814,
1302521,
},
["Allonge de la Nature"] = {
16819,
},
["Eclat lunaire amélioré"] = {
16821,
},
["Changeforme naturel"] = {
16833,
},
["Epines améliorées"] = {
16836,
16839,
16840,
},
["Lueur de la lune"] = {
16845,
},
["Feu stellaire amélioré"] = {
16850,
24480,
},
["Agressivité farouche"] = {
16858,
16859,
16860,
16861,
16862,
},
["Apparition de Gelées bilieuses"] = {
16865,
},
["Grâce de la nature"] = {
16880,
},
["Elixir des géants"] = {
16883,
},
["Santé II"] = {
16884,
},
["Agilité VIII"] = {
16885,
},
["Armure IV"] = {
16887,
},
["Intelligence IX"] = {
16888,
},
["Elixir des arcanes supérieur"] = {
16889,
},
["Régénération IV"] = {
16890,
},
["Fureur lunaire"] = {
16896,
},
["Armes naturelles"] = {
16902,
16903,
16904,
16905,
16906,
},
["Sarments améliorés"] = {
16918,
},
["Feu stellaire étourdissant"] = {
16922,
},
["Peau épaisse"] = {
16929,
19609,
1306459,
},
["Impact brutal"] = {
16940,
},
["Griffes aiguisées"] = {
16942,
},
["Instinct farouche"] = {
16947,
},
["Frénésie sanglante"] = {
16953,
16958,
16959,
403352,
412507,
445285,
},
["Attaques lacérantes"] = {
16966,
},
["Lambeau amélioré"] = {
16968,
},
["Frappes de prédateur"] = {
16972,
},
["Charge farouche (ours)"] = {
16979,
},
["Furie sauvage"] = {
16998,
},
["Célérité farouche"] = {
17002,
24867,
},
["Cœur de fauve"] = {
17003,
},
["Chef de la meute"] = {
17007,
24932,
},
["Vaudou"] = {
17009,
},
["Dévorer la magie"] = {
19737,
19738,
19739,
},
["L'agilité d'Agammagan"] = {
17013,
},
["Eclats d'os"] = {
17014,
},
["Eau de feu des Tombe-hiver"] = {
17205,
},
["Maître Fabricant d'épées"] = {
17039,
},
["Maître Fabricant de marteaux"] = {
17040,
},
["Maître fabricant de haches"] = {
17041,
364165,
},
[" Maître fabricant d’épées"] = {
17042,
},
[" Maître fabricant de haches"] = {
17043,
},
[" Maître fabricant de marteaux"] = {
17044,
},
["Augmenter la réputation"] = {
27290,
434475,
434486,
},
["Marque du fauve améliorée"] = {
17050,
17051,
17053,
17054,
17055,
},
["Décomposition"] = {
17052,
},
["Fureur"] = {
17056,
17057,
17099,
1238181,
},
["Invocation de vers pourrissants"] = {
17064,
},
["Naturaliste"] = {
17069,
},
["Rétablissement amélioré"] = {
17074,
},
["Enrager amélioré"] = {
17079,
17080,
17081,
17082,
},
["Joueur libère l'Ours des chardons"] = {
17085,
},
["Don de la Nature"] = {
17104,
},
["Récupération améliorée"] = {
17111,
},
["Poudre d'Incendia de Magatha"] = {
17117,
},
["Discrétion"] = {
17118,
23545,
},
["Tranquillité améliorée"] = {
17123,
},
["Piège de la Poupée de Pamela"] = {
17132,
},
["Piège du Tome moisi"] = {
17134,
19150,
},
["Onyxia Trans"] = {
17136,
},
["Téléportation vers Haleh"] = {
17159,
},
["Téléportation vers Mazthoril"] = {
17160,
},
["Invocation d'un élémentaire d'eau"] = {
17162,
},
["Renvoyer le yéti mécanique"] = {
17163,
},
["Vol bleu"] = {
17167,
467360,
},
["Volonté d'Haleh"] = {
17168,
},
["Invocation d'un scarabée putride"] = {
17169,
},
["Tir de l'ombre"] = {
29632,
},
["Résistance aux Arcanes"] = {
24493,
24495,
24497,
24500,
24501,
24508,
24509,
24510,
},
["Audace d'Alex"] = {
17178,
},
["Thorium enchanté"] = {
17180,
},
["Cuir enchanté"] = {
17181,
},
["Ras devient un garçon !"] = {
17186,
},
["Sang de vie de Murmegivre"] = {
17189,
},
["Faux visuel de Ras Murmegivre"] = {
17190,
},
["Appel du Héros"] = {
17200,
},
["Venger"] = {
17202,
},
["Améliorer une Ziggourat"] = {
17225,
17226,
},
["Ranimer un Scarabée mort-vivant"] = {
17235,
},
["Possession"] = {
17250,
23307,
},
["Lacis"] = {
17245,
},
["Possédé"] = {
17246,
},
["Résurrection par le Gardien des âmes"] = {
17251,
},
["Morsure"] = {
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
["Créer un Crâne résonant"] = {
17269,
},
["Créer de la Poussière d'os"] = {
17270,
},
["Tir de canon"] = {
1231639,
1233924,
1233926,
1233927,
},
["Enchanter les Annales de Darrowshire"] = {
17285,
},
["Mise KO"] = {
17307,
},
["Invocation d'un esprit de Darrowshire"] = {
17310,
},
["Tueur de morts-vivants 81"] = {
17319,
},
["Augmente les soins de 84"] = {
17320,
},
["Point d'apparition des Esprits"] = {
17321,
},
["Allonge de l'Ombre"] = {
17322,
},
["Tueur de bêtes 132"] = {
17324,
},
["Particules spirituelles"] = {
17327,
},
["Effet portail : Hurlevent"] = {
17334,
},
["Aube d'argent"] = {
17351,
},
["Courroux naturel"] = {
17364,
},
["Ame libérée"] = {
17370,
},
["Augmente les soins de 44"] = {
17371,
},
["Effet du Libérateur d'Egan"] = {
17372,
},
["Etourdissement de la Transformation de Balnazzar"] = {
17398,
},
["Illusion permanente de Chevalier de la mort"] = {
17400,
},
["Invocation d'une âme libérée"] = {
17408,
},
["Invocation d'un garde-essaim anubisath"] = {
17430,
},
["Invocation d'un guerrier anubisath"] = {
17431,
},
["Bulles d'air"] = {
17441,
17442,
17443,
17775,
18733,
},
["Invocation d'une sphère de l'oracle"] = {
17449,
},
["Réputation - Fabricant d'armures"] = {
17451,
},
["Réputation - Fabricant d'armes"] = {
17452,
},
["Tueur de morts-vivants 75"] = {
17457,
},
["Pacte mortel"] = {
1254017,
1254026,
},
["Réanimation morbide"] = {
28353,
1220687,
1253408,
1259104,
1262023,
1303266,
},
["Tueur de bêtes 48"] = {
17482,
},
["Connaissance ancestrale"] = {
17485,
},
["Ecu de vindicte"] = {
17496,
},
["Vague de force"] = {
17499,
},
["Enracinement passif"] = {
17507,
},
["Tueur de morts-vivants 108"] = {
17508,
},
["Piccolo des feux ardents"] = {
17512,
},
["Focalisateur vitré"] = {
17529,
},
["Illusion permanente de Cochon"] = {
17533,
},
["Protection des arcanes"] = {
21893,
},
["Huile de pierre-écaille"] = {
17551,
},
["Recette : Potion de soins majeure"] = {
17586,
},
["Effet portail : Forgefer"] = {
17607,
},
["Effet portail : Darnassus"] = {
17608,
},
["Effet portail : Orgrimmar"] = {
17609,
},
["Effet portail : Thunder Bluff"] = {
17610,
},
["Effet portail : Fossoyeuse"] = {
17611,
},
["Armure augmentée de 400"] = {
17617,
},
["Réputation - Caer Darrow"] = {
17621,
17681,
},
["Fantômes de Caer Darrow"] = {
17622,
},
["Invocation d'un dragonnet d'Onyxia"] = {
17646,
},
["Créer un reproducteur d'Onyxia"] = {
17647,
},
["Reddition"] = {
17648,
},
["Accepter la reddition"] = {
17649,
},
["Projection d'image"] = {
17651,
},
["Invocation de projections spectrales"] = {
17653,
},
["Perturbation du mortier"] = {
17671,
},
["Invocation d'une essence spectrale"] = {
17672,
},
["Visuel Forme d'Ombre"] = {
17673,
},
["Insensible : dégâts physiques"] = {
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
["Disparition des Combattants spectraux"] = {
17678,
},
["Casier à crustacés"] = {
17679,
},
["Point de disparition des Esprits"] = {
17680,
},
["Guérison complète"] = {
17683,
25840,
461992,
1222426,
1229013,
1265771,
1302510,
},
["Augmente les dégâts de feu de 39"] = {
17684,
},
["Pandémie"] = {
429283,
},
["Temps écoulé"] = {
17691,
},
["Summon Darrowshire Poltergeist (DND)"] = {
17694,
},
["Augmente les dégâts des critiques de 10"] = {
17713,
},
["Souffrance"] = {
17736,
17753,
17754,
17755,
},
["Bas-parler"] = {
17737,
},
["Maladie"] = {
1290235,
},
["Péon dormant"] = {
17743,
},
["Forcer Cible - Coup de pied"] = {
17744,
},
["Augmente les dégâts de feu de 23"] = {
17747,
},
["Donner un coup de pied au Péon"] = {
17748,
},
["Prologue du coup de pied au Péon"] = {
17749,
},
["Consumer les ombres"] = {
17776,
17855,
17856,
17857,
17859,
17860,
},
["Casque tête-de-loup - Rage"] = {
17769,
29941,
},
["Casque tête-de-loup - Energie"] = {
17770,
29940,
},
["Répandre"] = {
17772,
17774,
},
["Créer un brevet"] = {
17777,
},
["Cataclysme"] = {
17778,
},
["Concentration corrompue"] = {
17783,
},
["Fléau"] = {
17788,
},
["Trait de l'ombre amélioré"] = {
17793,
},
["Corruption améliorée"] = {
17810,
24486,
},
["Immolation améliorée"] = {
17815,
17833,
17834,
17835,
17836,
},
["Augmente les dégâts de nature de 29"] = {
17819,
},
["Augmente les dégâts des arcanes de 23"] = {
17821,
},
["Augmente les dégâts des arcanes de 24"] = {
17822,
},
["Augmente les dégâts des arcanes de 26"] = {
17823,
},
["Augmente les dégâts des arcanes de 27"] = {
17824,
},
["Augmente les dégâts des arcanes de 29"] = {
17825,
},
["Augmente les dégâts des arcanes de 30"] = {
17826,
},
["Augmente les dégâts des arcanes de 31"] = {
17827,
},
["Augmente les dégâts des arcanes de 33"] = {
17828,
},
["Augmente les dégâts des arcanes de 34"] = {
17829,
},
["Augmente les dégâts des arcanes de 36"] = {
17830,
},
["Augmente les dégâts des arcanes de 37"] = {
17832,
},
["Augmente les dégâts des arcanes de 39"] = {
17837,
},
["Augmente les dégâts des arcanes de 40"] = {
17838,
},
["Augmente les dégâts des arcanes de 41"] = {
17839,
},
["Augmente les dégâts des arcanes de 43"] = {
17840,
},
["Augmente les dégâts des arcanes de 44"] = {
17841,
},
["Augmente les dégâts des arcanes de 46"] = {
17842,
},
["Augmente les dégâts des arcanes de 47"] = {
17844,
},
["Augmente les dégâts des arcanes de 49"] = {
17845,
},
["Augmente les dégâts des arcanes de 50"] = {
17846,
},
["Augmente les dégâts des arcanes de 51"] = {
17847,
},
["Augmente les dégâts des arcanes de 53"] = {
17848,
},
["Augmente les dégâts des arcanes de 54"] = {
17849,
},
["Portail de l'ombre"] = {
17863,
17939,
17943,
17944,
17946,
17948,
17950,
},
["Augmente les dégâts de feu de 24"] = {
17866,
},
["Augmente les dégâts de feu de 26"] = {
17867,
},
["Augmente les dégâts de feu de 27"] = {
17868,
},
["Augmente les dégâts de feu de 30"] = {
17869,
},
["Augmente les dégâts de feu de 31"] = {
17870,
},
["Augmente les dégâts de feu de 33"] = {
17871,
},
["Augmente les dégâts de feu de 34"] = {
17872,
},
["Augmente les dégâts de feu de 36"] = {
17873,
},
["Augmente les dégâts de feu de 37"] = {
17874,
},
["Augmente les dégâts de feu de 40"] = {
17875,
},
["Augmente les dégâts de feu de 41"] = {
17876,
},
["Augmente les dégâts de feu de 43"] = {
17878,
},
["Augmente les dégâts de feu de 44"] = {
17879,
},
["Augmente les dégâts de feu de 46"] = {
17880,
},
["Augmente les dégâts de feu de 47"] = {
17881,
},
["Augmente les dégâts de feu de 49"] = {
17882,
},
["Augmente les dégâts de feu de 50"] = {
17884,
},
["Augmente les dégâts de feu de 51"] = {
17885,
},
["Augmente les dégâts de feu de 53"] = {
17886,
},
["Augmente les dégâts de feu de 54"] = {
17887,
},
["Allonge de destruction"] = {
17917,
},
["Flammes déchirantes"] = {
17927,
},
["Tempête ardente"] = {
17954,
},
["Ruine"] = {
17959,
},
["Pièges d'os de kodo"] = {
17960,
},
["Illusion écarlate"] = {
1231929,
},
["Pourfendeur fracassant"] = {
17963,
25174,
},
["Augmente les dégâts de nature de 23"] = {
17987,
},
["Augmente les dégâts de nature de 24"] = {
17988,
},
["Augmente les dégâts de nature de 26"] = {
17989,
},
["Augmente les dégâts de nature de 27"] = {
17990,
},
["Augmente les dégâts de nature de 30"] = {
17991,
},
["Augmente les dégâts de nature de 31"] = {
17992,
},
["Augmente les dégâts de nature de 33"] = {
17993,
},
["Augmente les dégâts de nature de 36"] = {
17994,
},
["Augmente les dégâts de nature de 37"] = {
17995,
},
["Augmente les dégâts de nature de 39"] = {
17996,
},
["Augmente les dégâts de nature de 40"] = {
17997,
},
["Augmente les dégâts de nature de 41"] = {
17998,
},
["Augmente les dégâts de nature de 43"] = {
17999,
},
["Augmente les dégâts de nature de 44"] = {
18000,
},
["Augmente les dégâts de nature de 46"] = {
18001,
},
["Augmente les dégâts de nature de 47"] = {
18002,
},
["Augmente les dégâts de nature de 49"] = {
18003,
},
["Augmente les dégâts de nature de 50"] = {
18004,
},
["Augmente les dégâts de nature de 51"] = {
18005,
},
["Augmente les dégâts de nature de 53"] = {
18006,
},
["Augmente les dégâts de nature de 54"] = {
18007,
},
["Augmente les dégâts d'ombre de 26"] = {
18008,
},
["Augmente les dégâts d'ombre de 27"] = {
18009,
},
["Augmente les dégâts d'ombre de 29"] = {
18010,
},
["Augmente les dégâts d'ombre de 30"] = {
18011,
},
["Augmente les dégâts d'ombre de 31"] = {
18012,
},
["Augmente les dégâts d'ombre de 33"] = {
18013,
},
["Augmente les dégâts d'ombre de 34"] = {
18014,
},
["Augmente les dégâts d'ombre de 36"] = {
18015,
},
["Augmente les dégâts d'ombre de 37"] = {
18016,
},
["Augmente les dégâts d'ombre de 39"] = {
18017,
},
["Augmente les dégâts d'ombre de 40"] = {
18018,
},
["Augmente les dégâts d'ombre de 41"] = {
18019,
},
["Augmente les dégâts d'ombre de 43"] = {
18020,
},
["Augmente les dégâts d'ombre de 44"] = {
18021,
},
["Augmente les dégâts d'ombre de 46"] = {
18022,
},
["Augmente les dégâts d'ombre de 47"] = {
18023,
},
["Augmente les dégâts d'ombre de 49"] = {
18024,
},
["Augmente les dégâts d'ombre de 50"] = {
18025,
},
["Augmente les dégâts d'ombre de 51"] = {
18026,
},
["Augmente les dégâts d'ombre de 53"] = {
18027,
},
["Augmente les dégâts d'ombre de 54"] = {
18028,
},
["Augmente les soins de 35"] = {
18029,
25067,
},
["Augmente les soins de 37"] = {
18030,
},
["Augmente les soins de 40"] = {
18031,
},
["Augmente les soins de 42"] = {
18032,
},
["Augmente les soins de 46"] = {
18033,
},
["Augmente les soins de 48"] = {
18034,
},
["Augmente les soins de 51"] = {
18035,
},
["Augmente les soins de 55"] = {
18036,
},
["Augmente les soins de 57"] = {
18037,
},
["Augmente les soins de 59"] = {
18038,
},
["Augmente les soins de 62"] = {
18039,
},
["Augmente les soins de 64"] = {
18040,
},
["Augmente les soins de 66"] = {
18041,
},
["Augmente les soins de 68"] = {
18042,
},
["Augmente les soins de 70"] = {
18043,
},
["Augmente les soins de 73"] = {
18044,
},
["Augmente les soins de 75"] = {
18045,
},
["Augmente les soins de 77"] = {
18046,
},
["Augmente les soins de 79"] = {
18047,
},
["Augmente les soins de 81"] = {
18048,
},
["Puissance d'attaque : 200"] = {
18060,
},
["Esquive augmentée 8"] = {
18062,
},
["Parade augmentée : 5"] = {
18063,
},
["Bloquer augmenté de 20"] = {
18064,
},
["Augmente les chances de toucher de 10"] = {
18066,
},
["Tueur de bêtes 45"] = {
18067,
},
["Armure augmentée de 270"] = {
18068,
},
["Armure augmentée de 160"] = {
18069,
},
["Acide de Fouisseur"] = {
18070,
},
["Tueur de morts-vivants 30"] = {
18074,
1298407,
},
["Tueur de bêtes 72"] = {
18076,
},
["Tueur de démons 33"] = {
18079,
},
["Tueur de bêtes 21"] = {
18080,
},
["Tueur de démons 78"] = {
18087,
},
["Crépuscule"] = {
18094,
},
["Apocalypse"] = {
460885,
463903,
463911,
},
["Tueur de morts-vivants 45"] = {
18098,
},
["Tueur de bêtes 39"] = {
18109,
},
["Transformation des Etudiants de la Chambre des visions"] = {
18110,
},
["Purification de la Manifestation"] = {
18113,
},
["Transformation des Etudiants de la Chambre des visions - Effet"] = {
18115,
},
["Gargouille Kirtonos passive"] = {
18116,
},
["Conséquences"] = {
18119,
},
["Fruit solaire béni"] = {
18125,
},
["Eclair de feu amélioré"] = {
18126,
18127,
},
["Fouet de la douleur amélioré"] = {
18128,
18129,
},
["Dévastation"] = {
18130,
},
["Intensité"] = {
18135,
},
["Garde de l'ombre"] = {
19331,
},
["GM Only ON"] = {
18139,
},
["Jus de Fruit solaire béni"] = {
18141,
},
["Transformation de paysan"] = {
18142,
},
["Forcer Cible - Coup de pied avec impact"] = {
18145,
},
["Kombobulateur kodo"] = {
18172,
18269,
18362,
18377,
18793,
},
["Invocation d’un ravageur mort-vivant"] = {
18166,
},
["Malédiction de faiblesse améliorée"] = {
18179,
18180,
18181,
},
["Connexion améliorée"] = {
18182,
},
["Suicide du Sire"] = {
18184,
},
["Armure augmentée de 180"] = {
18188,
},
["Armure augmentée de 140"] = {
18190,
},
["Endurance augmentée"] = {
18191,
25661,
},
["Agilité augmentée"] = {
18192,
},
["Esprit augmenté"] = {
18193,
},
["Régénération de mana"] = {
18194,
},
["Armure augmentée de 220"] = {
18195,
},
["Tueur de morts-vivants 66"] = {
18198,
},
["Tueur de bêtes 24"] = {
18201,
},
["Tueur de bêtes 60"] = {
18207,
},
["Test Croissance"] = {
18209,
},
["Test miniaturisation"] = {
18210,
},
["Tueur de démons 99"] = {
18212,
},
["Allonge sinistre"] = {
18218,
},
["Régénération de vie"] = {
18222,
},
["Artisan pêcheur"] = {
18249,
},
["Artisan cuisinier"] = {
18261,
},
["Appel de Sanguin"] = {
18262,
},
["Maîtrise de l'ombre"] = {
18271,
},
["Armure augmentée de 210"] = {
18281,
},
["Faux sort"] = {
18282,
},
["Malédiction de fatigue améliorée"] = {
18310,
18311,
18312,
18313,
},
["Cri incapacitant"] = {
18328,
},
["Hanté"] = {
18347,
},
["Poltergeist Periodic Schedule (DND)"] = {
18348,
},
["Poltergeist Periodic (DND)"] = {
18349,
},
["Création du Gambit de l'aube"] = {
18367,
},
["Racine d'Aynasha"] = {
18373,
},
["Flèche d'Aynasha"] = {
18375,
},
["Poltergeist Despawn (DND)"] = {
18380,
},
["Effets de sort critique augmentés"] = {
18382,
18384,
23433,
23434,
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
["Gain de vitesse"] = {
18391,
25184,
},
["Tir désarçonnant"] = {
18395,
},
["Rouleau d'étoffe runique"] = {
18401,
},
["Ceinture en étoffe runique"] = {
18402,
},
["Silence – Coup de pied"] = {
18425,
1324485,
},
["Agressivité"] = {
18427,
},
["Vol de dragon"] = {
18430,
},
["Faux déclencheur 2"] = {
18433,
},
["Expiation de disparition"] = {
18461,
},
["Méditation des arcanes"] = {
18462,
},
["Invocation d'un serviteur"] = {
18476,
},
["Rage berserker"] = {
18499,
},
["Frappe des ailes"] = {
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
["Fureur divine"] = {
18530,
},
["Rituel de malédiction"] = {
20700,
},
["Effet Rituel de malédiction"] = {
18541,
},
["Surmultiplicateur"] = {
18546,
448828,
},
["Force mentale"] = {
18551,
},
["Bandage en étoffe runique"] = {
18629,
18631,
},
["Bandage épais en étoffe runique"] = {
18630,
},
[" Bandage épais en étoffe runique"] = {
18632,
},
["Leurre - Evénement 001"] = {
18634,
},
["Invocation de Marduk le Noir"] = {
18650,
},
["Mortier animé"] = {
18655,
},
["Phylactère d’Araj"] = {
18661,
},
["Redpath corrompu"] = {
18666,
},
["Augmente toutes les résistances de 1"] = {
18672,
},
["Augmente toutes les résistances de 2"] = {
18673,
},
["Augmente toutes les résistances de 3"] = {
18674,
},
["Augmente toutes les résistances de 4"] = {
18675,
},
["Augmente toutes les résistances de 5"] = {
18676,
},
["Augmente toutes les résistances de 6"] = {
18677,
},
["Augmente toutes les résistances de 7"] = {
18678,
},
["Augmente toutes les résistances de 8"] = {
18679,
},
["Augmente toutes les résistances de 9"] = {
18680,
},
["Augmente toutes les résistances de 10"] = {
18681,
},
["Augmente toutes les résistances de 11"] = {
18682,
},
["Augmente toutes les résistances de 12"] = {
18683,
},
["Augmente toutes les résistances de 13"] = {
18684,
},
["Augmente toutes les résistances de 14"] = {
18685,
},
["Augmente toutes les résistances de 15"] = {
18686,
},
["Augmente toutes les résistances de 16"] = {
18687,
},
["Augmente toutes les résistances de 17"] = {
18688,
},
["Augmente toutes les résistances de 18"] = {
18689,
},
["Augmente toutes les résistances de 19"] = {
18690,
},
["Augmente toutes les résistances de 20"] = {
18691,
},
["Pierre de soins améliorée"] = {
18692,
18693,
},
["Diablotin amélioré"] = {
18694,
},
["Baiser démoniaque"] = {
18697,
},
["Malédiction du Sombre maître"] = {
18702,
},
["Captation de vie améliorée"] = {
18703,
},
["Marcheur du Vide amélioré"] = {
18705,
},
["Maître invocateur"] = {
18709,
},
["Vitalité gangrenée"] = {
18731,
},
["Blue Dragon Immunity (PT)"] = {
18747,
},
["Sayaad amélioré"] = {
18754,
},
["Maître conjurateur"] = {
18757,
18758,
},
["Pierre de feu améliorée"] = {
18767,
18768,
},
["Puissance impie"] = {
18769,
},
["Pierre de sort améliorée"] = {
18774,
18775,
},
["Jeune Tirion"] = {
18794,
},
["Péon dormant (Emote d'étourdissement)"] = {
18795,
},
["Test lumière"] = {
18800,
},
["TESTT"] = {
18801,
},
["La Souffrance de Taelan"] = {
18810,
},
["Effet de souffrance de Taelan"] = {
18811,
},
["Clairvoyance"] = {
1299796,
},
["Subjugation de démon améliorée"] = {
18821,
18822,
18823,
18824,
18825,
},
["Plaie d’agonie améliorée"] = {
18827,
},
["Diablo"] = {
18873,
},
["Leurre - Evénement 002"] = {
18907,
},
["Dissipation de Tempête de sable"] = {
18908,
},
["Déclencheur silithide"] = {
18936,
},
["Attaque double"] = {
18941,
18943,
19194,
19817,
19818,
469122,
469123,
},
["La Corne du lion de Hurlevent"] = {
18946,
},
["Détection de l'invisibilité et du camouflage"] = {
18950,
},
["Particules spirituelles (vertes)"] = {
18951,
},
["Attente de Ranshalla"] = {
18953,
},
["Disparition de Ranshalla"] = {
18954,
},
["Piège de flammes de Ranshalla"] = {
18955,
1312128,
},
["Plus de menace Rats"] = {
18959,
18967,
},
["Téléportation : Reflet-de-Lune"] = {
19027,
},
["Mort de Taelan"] = {
18969,
},
["Auto-immobilisation - (Visuel uniquement)"] = {
18970,
},
["Message au Grand Inquisiteur"] = {
18971,
},
["Message de Tirion à Isillien"] = {
18973,
},
["Résurrection personnelle"] = {
18976,
},
["Givre"] = {
367071,
1306518,
},
["Résistance aux effets de silence 05"] = {
18985,
},
["Esprit de Lunegriffe"] = {
18986,
},
["Crée une Liasse de reliques"] = {
18988,
},
["Piège de l'Autel de Ranshalla"] = {
18993,
},
["Ranshalla - Lier un Indomptable"] = {
18994,
},
["Monte de kodo"] = {
18995,
18996,
},
["Message de Tirion à Isillien 002"] = {
18997,
},
["Invocation d'un crâne humain"] = {
19031,
},
["Lancer un Crâne humain"] = {
19032,
},
["Appel de chien chancreux"] = {
19033,
},
["Peau robuste traitée"] = {
19047,
},
["Renfort d'armure robuste"] = {
19058,
},
["Invocation de l'âme conquise"] = {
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
["Sac démon de Xabraxxis"] = {
19127,
},
["Secousse violente"] = {
19129,
},
["Avatar"] = {
19135,
24646,
},
["Eclair de tempête"] = {
20685,
},
["Tueur d'humanoïdes"] = {
19151,
19152,
19153,
},
["Frappes sauvages"] = {
19159,
},
["Patron : Jambières volcaniques"] = {
19169,
},
["Agressivité à 90%"] = {
19195,
},
["Afflux"] = {
19196,
25787,
464250,
},
["Patron : Gantelets diablosaure"] = {
19204,
},
[" Patron : cape en écailles d’Onyxia"] = {
19213,
},
["Afflux 2"] = {
19223,
},
["Zergling"] = {
19226,
19227,
},
["Coupure d'ailes améliorée"] = {
19228,
19229,
},
["Panda"] = {
19230,
},
["Pièges astucieux"] = {
19239,
},
["Verrou magique"] = {
19648,
19650,
},
["Survivant"] = {
19255,
},
["Dissuasion"] = {
19263,
},
["Souffle de lave"] = {
444680,
444682,
},
["Feindre la mort amélioré"] = {
19286,
19287,
},
["Pied sûr"] = {
19290,
},
["Contre-attaque"] = {
19306,
20909,
20910,
1242634,
},
["Morsure vicieuse"] = {
19319,
1263129,
},
["MHTest03"] = {
19362,
},
["Choc terrestre"] = {
19364,
462259,
1310189,
},
["Invocation d'un Mossflayer infecté"] = {
19368,
},
["Instinct du tueur"] = {
19370,
},
["Tactique de survie"] = {
19376,
},
["Tueur de bêtes 33"] = {
19380,
},
["Spécialisation Mêlée"] = {
19381,
19382,
19383,
19384,
19385,
},
["Invocation d'une engeance de lave"] = {
19392,
},
["Invocation du coffre de Gordunni (CAMELOTE)"] = {
19394,
},
["Piège de Gordunni"] = {
19395,
},
["Incinérer"] = {
19396,
19397,
415750,
},
["Trait de choc amélioré"] = {
19407,
19410,
22915,
24465,
28445,
1324511,
},
["Panique"] = {
1230576,
},
["Bombe de lave"] = {
19411,
20474,
},
["Efficacité"] = {
19416,
},
["Marque du chasseur améliorée"] = {
19421,
},
["Attaques mortelles"] = {
19426,
},
["Visée"] = {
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
["Bottes en étoffe lunaire"] = {
19435,
19437,
},
["Disparition de la Bombe de lave"] = {
19436,
},
["Frénésie"] = {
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
["Oeuf de la Ruche'Zora"] = {
19453,
},
["Tir des arcanes amélioré"] = {
19454,
},
["Guêpe de la Ruche'Zora"] = {
19459,
},
["Barrage"] = {
19461,
},
["Morsure de serpent améliorée"] = {
19464,
24467,
},
["Sort de Statue de naga"] = {
19473,
},
["Corruption sanguine"] = {
19661,
19662,
19663,
19664,
449928,
},
["Paranoïa"] = {
19481,
},
["Visuel de téléportation du Majordome"] = {
19484,
},
["Coups mortels"] = {
19485,
},
["Impulsion anti-magique"] = {
19492,
29462,
29463,
},
["Oeil de faucon"] = {
19498,
},
["Aura de bestiole maladive"] = {
19502,
},
["Spécialisation Armes à distance"] = {
19507,
442891,
},
["Déclencheur enragé"] = {
19515,
},
["Téléportation du majordome"] = {
19527,
},
["Aspect du singe amélioré"] = {
19549,
},
["Aspects mortels"] = {
19552,
},
["Oeil de la bête amélioré"] = {
19557,
19558,
},
["Invocation de Grince-mâchoires"] = {
19561,
},
["Tamis à sel"] = {
19567,
},
["Détruire l'Aimant fantôme"] = {
19571,
},
["Guérison du familier améliorée"] = {
19572,
},
["Courroux bestial"] = {
19574,
1310831,
},
["Engagement spirituel"] = {
20917,
20926,
24592,
1231854,
1231855,
1231858,
1231859,
},
["Entraînement à l'Endurance"] = {
19583,
},
["Discipline bestiale"] = {
19590,
},
["Explosion de l'œuf"] = {
19593,
},
["Rapidité bestiale"] = {
19596,
},
["Ferocité"] = {
19598,
},
["Fureur bestiale"] = {
19603,
19605,
19606,
19607,
19608,
},
["Effet de Fureur bestiale"] = {
19604,
},
["Disparition du lanceur de sorts"] = {
19614,
},
["Fureur libérée"] = {
19616,
},
["Invocation de flammes"] = {
19629,
460893,
},
["Inciter les Flammes"] = {
19635,
},
["Fleur de feu"] = {
19636,
1272490,
},
["Passe-partout en argent"] = {
19666,
},
["Passe-partout en or"] = {
19667,
},
["Passe-partout en vrai-argent"] = {
19668,
},
["Passe-partout en arcanite"] = {
19657,
19669,
},
["Charge farouche"] = {
19675,
414920,
414921,
414923,
414925,
1238122,
1238124,
},
["Tueur de bêtes 18"] = {
19691,
},
["Bien nourri"] = {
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
1319310,
},
["Agressivité à 50%"] = {
19707,
},
["Rappelle le soldat à la vie"] = {
19721,
},
["Invocation d'un soldat écarlate"] = {
19722,
},
["Leurre perfectionné - Evénement 003"] = {
19723,
},
["Soldat Ping"] = {
19749,
},
["Arc d'Aynasha"] = {
19767,
},
["La caravane de Gizelton"] = {
19768,
19770,
},
["Morsure lacérante"] = {
19771,
},
["Armure augmentée de 110"] = {
19787,
},
["Poudre d'explosion dense"] = {
19788,
},
["Invocation d'une Torche de châtiment"] = {
19797,
},
["Invocation d'un petit dragon en arcanite"] = {
19802,
27602,
},
["Petit dragon en arcanite"] = {
23052,
23074,
},
["Blessé"] = {
19806,
22269,
424573,
1262779,
1266640,
},
["Effet Leurre ouvragé"] = {
19808,
},
["Leurre ouvragé passif"] = {
19809,
},
["Blessé à l'apparition"] = {
19810,
},
["Annihilation"] = {
409073,
409075,
},
["Mutilation"] = {
19820,
22689,
409828,
465483,
},
["Bombe des arcanes"] = {
466357,
},
["Invocation d'un légionnaire de l'Aile noire"] = {
19826,
},
["Invocation d'un mage de l'Aile noire"] = {
19827,
},
["Invocation d'un draconide Griffemort"] = {
19828,
},
["Orbe dragon"] = {
19869,
23021,
462518,
1233003,
},
["Cri d’intimidation amélioré"] = {
19870,
19871,
},
["Détruire l'Oeuf"] = {
19873,
},
["Pistage des draconiens"] = {
19879,
},
["Pistage des camouflés"] = {
19885,
},
["dmg7"] = {
19901,
},
["Test Enchant Weapon Flame"] = {
19927,
},
["Auto-apaisement"] = {
19951,
440108,
1237720,
},
["Force excellente"] = {
19984,
},
["Esprit excellent"] = {
19986,
},
["Caractéristiques supérieures"] = {
19988,
},
["Agilité excellente"] = {
19989,
},
["Endurance majeure"] = {
19990,
},
["Intelligence majeure"] = {
19991,
},
["Résistance supérieure"] = {
19992,
},
["Windsor Dismisses Horse DND"] = {
20000,
},
["Mercutio Horse Dummy DND"] = {
20001,
},
["Intelligence 15"] = {
20002,
},
["Esprit 15"] = {
20003,
},
["Linceul de flammes"] = {
1297589,
},
["Effet d'insensibilité : Provocation"] = {
20027,
},
["Plant de Tammra"] = {
20041,
},
["Bénédiction de puissance améliorée"] = {
20042,
20045,
20046,
20047,
20048,
},
["Aura de vindicte améliorée"] = {
20091,
20092,
},
["Bénédiction"] = {
20101,
},
["BM Only OFF"] = {
20114,
},
["BM Only ON"] = {
20115,
},
["Consécration"] = {
437884,
},
["Conviction"] = {
20117,
},
["Redoute"] = {
20127,
20128,
},
["Aura de dévotion améliorée"] = {
20138,
},
["Invocation d'un dragonnet d'onyx"] = {
20172,
},
["Feu de Raid"] = {
20173,
},
["Faveur du Gardien"] = {
20174,
},
["Rétribution"] = {
20177,
20178,
1326084,
},
["Jugement de lumière"] = {
28775,
},
["Bénédiction de salut améliorée"] = {
20194,
20195,
},
["Spécialisation Arme 1M"] = {
20196,
},
["Bâtonnet en arcanite"] = {
20201,
},
["Focalisation spirituelle"] = {
20205,
},
["Ingénieur gnome"] = {
20219,
},
["Ingénierie gnome"] = {
20220,
},
["Ingénierie gobeline"] = {
20221,
},
["Ingénieur gobelin"] = {
20222,
},
["Sceaux améliorés"] = {
20224,
},
["Aggro"] = {
20226,
22701,
22764,
22765,
474220,
},
["Représailles"] = {
20230,
20240,
22857,
22858,
468071,
},
["Lumière guérisseuse"] = {
20237,
},
["Dévaster"] = {
20243,
403195,
403196,
403355,
},
["Bénédiction de sagesse améliorée"] = {
20244,
20245,
},
["Eclair lumineux amélioré"] = {
20249,
20250,
20251,
},
["Interception"] = {
20252,
20616,
20617,
27577,
27826,
427745,
},
["Interception étourdissante"] = {
20253,
20614,
20615,
427746,
},
["Aura de concentration améliorée"] = {
20254,
},
["Intelligence divine"] = {
20257,
},
["Force divine"] = {
20262,
},
["Invocation d'un personnage"] = {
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
},
["Sceau du Croisé amélioré"] = {
20335,
20336,
20337,
},
["Jugement durable"] = {
20359,
20360,
20361,
},
["Etiquette : Nuage violet"] = {
20367,
},
["Etiquette : Crânes rouges"] = {
20368,
},
["Etiquette : Boule violette"] = {
20369,
},
["Etiquette : Halo rouge"] = {
20370,
},
["Etiquette : Halo vert"] = {
20371,
},
["Etiquette : Coeurs"] = {
20372,
},
["Etiquette : Sommeil"] = {
20373,
},
["Etiquette : Flèche"] = {
20374,
},
["Lady Prestor Transforms DND"] = {
20409,
},
["Etiquette : Effacer"] = {
20410,
},
["Equipage ivre"] = {
20436,
},
["Windsor Death DND"] = {
20465,
},
["Lady Prestor Despawns DND"] = {
20466,
},
["Fureur vertueuse améliorée"] = {
20468,
},
["Bombe vivante"] = {
401731,
},
["Armageddon"] = {
20478,
461121,
461862,
},
["Sortilège d'armure de Garr"] = {
20481,
},
["Déclencheur de l'éruption d'un lige du feu"] = {
20482,
},
["Marteau de la justice amélioré"] = {
20487,
},
["Cristal de resonite"] = {
20492,
},
["Effet déclencheur du Rituel de malédiction"] = {
20493,
},
["Invocation d'une bombe de lave 1"] = {
20494,
},
["Invocation d'une bombe de lave 2"] = {
20495,
},
["Rage berserker améliorée"] = {
20500,
},
["Exécution améliorée"] = {
20502,
},
["Interception améliorée"] = {
20504,
},
["Invocation d'un être du magma"] = {
20506,
},
["Distraction de l'Etre du magma"] = {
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
["Enchantement de Mor'rogal"] = {
20528,
},
["Furtivité de l'estafette d'Ashenvale"] = {
20540,
},
["Allez !"] = {
20541,
},
["Attirer un Rageur"] = {
20544,
},
["Déclencheur d'apparition de l'Infernal"] = {
20546,
},
["Culture"] = {
20552,
1312643,
1312650,
},
["La confiance de Golemagg"] = {
20553,
20556,
},
["Berserker"] = {
20554,
23505,
24378,
1286304,
},
["Tueur de bêtes"] = {
20557,
456347,
},
["Visuel de Ragnaros (submergé)"] = {
20567,
},
["Fureur sanguinaire"] = {
20572,
},
["Solidité"] = {
20573,
},
["Ordre"] = {
20575,
20576,
21563,
},
["Cannibalisme"] = {
20577,
20578,
},
["Camouflage dans l'ombre"] = {
20580,
},
["Esprit feu follet"] = {
20585,
},
["Chope sans fin de John le Loqueteux"] = {
20590,
},
["Maître de l'évasion"] = {
20589,
},
["Pensée expansive"] = {
20591,
1259802,
1259803,
},
["Spécialisation (Ingénierie)"] = {
20593,
},
["Impitoyabilité"] = {
20597,
},
["L'esprit humain"] = {
20598,
},
["Perception"] = {
20600,
},
["Tueur de morts-vivants 15"] = {
20606,
1298406,
},
["Bâton augmenté"] = {
20607,
24921,
},
["Test Mod Water Breathing (PT)"] = {
20624,
},
["Sacrifice du Rituel de malédiction"] = {
20625,
},
["Cuir moyen"] = {
20648,
},
["Cuir lourd"] = {
20649,
},
["Invocation de l'illusion de Phantim"] = {
20671,
},
["Invocation d'élémentaires d'eau"] = {
20681,
},
["Météores"] = {
439768,
457845,
457846,
1294721,
},
["Invocation de l'amulette perdue"] = {
20693,
},
["Invocation de tréants alliés"] = {
20702,
447586,
},
["Emote Etat prêt"] = {
20708,
},
["Courage intime 20"] = {
20710,
},
["Esprit de rédemption"] = {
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
["Grâce féline"] = {
20719,
},
["Tueur de dragons supérieur 25"] = {
20725,
20726,
},
["Tueur de bêtes 15"] = {
20731,
20877,
},
["Puissance d'attaque : 15"] = {
20732,
},
["Invocation d'une aura de bannière de Karang"] = {
20746,
},
["Détruire la Bannière de Karang"] = {
20783,
20786,
},
["Charm Tolerance (DND)"] = {
20785,
},
["Invocation du panier du totem Vile-sylve"] = {
20818,
},
["Tueur de démons 30"] = {
20858,
},
["Provocation avec une Arme Croque-roc"] = {
20859,
},
["Effet aléatoire d'Arme Croque-roc"] = {
20860,
20865,
20866,
20867,
20868,
20870,
20871,
},
["Attente de Muglash"] = {
20861,
},
["Disparition de Muglash"] = {
20862,
},
["Brasero piégé de Muglash"] = {
20863,
},
["Etourdir 1% pour 1 sec"] = {
20884,
},
["Vitalité"] = {
29140,
},
["Tueur de bêtes supérieur 25"] = {
20891,
20893,
},
["Ame immortelle"] = {
20939,
},
["Traqueur de géant A"] = {
20987,
},
["Allié de la nature"] = {
20988,
21925,
21926,
21927,
21928,
21938,
},
["Rapidité (passif)"] = {
21009,
},
["Augmentation des dégâts d’arme de main gauche de 10"] = {
21012,
},
["Puissance d'attaque à distance 60"] = {
21013,
},
["Melodious Rapture Visual (DND)"] = {
21051,
},
["Monty Bashes Rats (DND)"] = {
21052,
},
["Capture une âme"] = {
21053,
},
["Ecraser armure"] = {
21055,
22426,
},
["Invocation d'un éclaté Theradrim"] = {
21057,
},
["Souffle putride"] = {
21061,
21080,
},
["Conjure Milton (DND)"] = {
21078,
},
["Encouragement"] = {
21086,
},
["Immunité"] = {
21087,
},
["Intelligence des arcanes améliorée"] = {
24489,
},
["Frappe de vindicte"] = {
21089,
},
["Champion"] = {
21090,
436440,
},
["Anxiété de la séparation"] = {
21094,
23487,
},
["Transir"] = {
1327990,
},
["Invocation d'une Lettre élégante"] = {
21100,
},
["Disparition de Ragnaros (submergé)"] = {
21107,
},
["Invocation des fils de la flamme"] = {
21108,
},
["Invocation du Fils de la Flamme B"] = {
21110,
},
["Invocation du fils de la flamme C"] = {
21111,
},
["Invocation du fils de la flamme D"] = {
21112,
},
["Invocation du fils de la flamme E"] = {
21113,
},
["Invocation du fils de la flamme F"] = {
21114,
},
["Invocation du fils de la flamme G"] = {
21115,
},
["Invocation du fils de la flamme H"] = {
21116,
},
["Invocation du Fils de la Flamme A"] = {
21117,
},
["Effet du portail de Maraudon"] = {
21128,
},
["Aura de bataille"] = {
21129,
21174,
},
["Poigne d'autorité"] = {
21130,
21172,
},
["Puissance de Ragnaros"] = {
21154,
},
["Posture de combat (passive)"] = {
21156,
},
["Canalisation des ténèbres"] = {
21157,
1300424,
1307178,
},
["Explosion de lave"] = {
409952,
},
["Armure polie"] = {
21163,
},
["Boule de neige"] = {
21167,
},
["Vol d'un gryphon du Nid-de-l'Aigle"] = {
21173,
},
["Saucisse d'araignée"] = {
21175,
},
["Rogue Passive (DND)"] = {
21184,
},
["Arrache-moelle"] = {
21186,
},
["Réputation +5 (Foudrepique)"] = {
21187,
},
["Bonus de vitesse des gryphons de Nid-de-l'Aigle"] = {
21190,
},
["Patron : Bottes en étoffe lunaire"] = {
21207,
},
["Canalisation de Feu et de Glace"] = {
21227,
},
["Projectiles des arcanes +1"] = {
21228,
},
["Eclair de givre, Amélioré"] = {
21229,
},
["Boule de feu, DsD Améliorés"] = {
21230,
},
["Appel du néant"] = {
21249,
},
["Invocation de l'Autel des invocations"] = {
21267,
},
["Conjure Altar of Summoning Effect DND"] = {
21268,
},
["Conjure Lokholar the Usurper DND"] = {
21287,
},
["Houle des âmes"] = {
21307,
},
["Invocation de bourdons de la Ruche'Ashi"] = {
21327,
},
["Mana réactif"] = {
21334,
21959,
},
["Visuel de la vague discordante"] = {
21336,
},
["Conjure Furis Felsteed DUMMY DND"] = {
21338,
},
["Prière de soins améliorée"] = {
21339,
},
["Test du Gui"] = {
21342,
},
["Résistance aux étourdissements augmentée 01"] = {
21351,
},
["Parade réduite 1"] = {
21352,
},
["Mount Speed Buff DND"] = {
21353,
},
["Résistant aux Boules de neige"] = {
21354,
},
["Conjure Guse's Beacon DND"] = {
21356,
},
["Créer la Quintessence aquatique"] = {
21357,
},
["Conjure Jeztor's Beacon DND"] = {
21368,
},
["Conjure Mulverick's Beacon DND"] = {
21372,
},
["Canalisation du Feu"] = {
21389,
21392,
},
["Syndicate Tracker (MURP) DND"] = {
21397,
},
["Créer l'Ordre d'attaque de Foudrepique (DND)"] = {
21398,
},
["Pierre des alchimistes"] = {
21399,
21400,
},
["Oeil-qui-voit-tout de Ryson"] = {
21403,
21546,
21554,
},
["Puissance d'attaque à distance 2"] = {
21426,
},
["Puissance d'attaque à distance 5"] = {
21427,
},
["Puissance d'attaque à distance 7"] = {
21428,
},
["Puissance d'attaque à distance 10"] = {
21429,
},
["Puissance d'attaque à distance 12"] = {
21430,
},
["Puissance d'attaque à distance 14"] = {
21431,
},
["Puissance d'attaque à distance 17"] = {
21432,
},
["Puissance d'attaque à distance 19"] = {
21433,
},
["Puissance d'attaque à distance 22"] = {
21434,
},
["Puissance d'attaque à distance 24"] = {
21435,
},
["Puissance d'attaque à distance 26"] = {
21436,
},
["Puissance d'attaque à distance 29"] = {
21437,
},
["Puissance d'attaque à distance 31"] = {
21438,
},
["Puissance d'attaque à distance 34"] = {
21439,
},
["Puissance d'attaque à distance 36"] = {
21440,
},
["Puissance d'attaque à distance 38"] = {
21441,
},
["Puissance d'attaque à distance 41"] = {
21442,
},
["Puissance d'attaque à distance 43"] = {
21443,
},
["Puissance d'attaque à distance 46"] = {
21444,
},
["Puissance d'attaque à distance 48"] = {
21445,
},
["Puissance d'attaque à distance 50"] = {
21446,
},
["Puissance d'attaque à distance 53"] = {
21447,
},
["Puissance d'attaque à distance 55"] = {
21448,
},
["Puissance d'attaque à distance 58"] = {
21449,
},
["Puissance d'attaque à distance 62"] = {
21450,
},
["Puissance d'attaque à distance 65"] = {
21451,
},
["Puissance d'attaque à distance 67"] = {
21452,
},
["Puissance d'attaque à distance 70"] = {
21453,
},
["Puissance d'attaque à distance 72"] = {
21454,
},
["Puissance d'attaque à distance 74"] = {
21455,
},
["Puissance d'attaque à distance 77"] = {
21456,
},
["Puissance d'attaque à distance 79"] = {
21457,
},
["Puissance d'attaque à distance 82"] = {
21458,
},
["Puissance d'attaque à distance 84"] = {
21459,
},
["Puissance d'attaque à distance 86"] = {
21460,
},
["Puissance d'attaque à distance 89"] = {
21461,
},
["Puissance d'attaque à distance 91"] = {
21462,
},
["Téléportation jusqu'au personnage"] = {
21463,
21543,
},
["Conjure Ryson's Beacon (Horde) DND"] = {
21464,
},
["Conjure Ryson's Beacon (Alliance) DND"] = {
21465,
},
["Blocage augmenté de 5"] = {
21482,
21483,
21484,
21485,
},
["Blocage augmenté de 6"] = {
21486,
21487,
21488,
21489,
},
["Blocage augmenté de 7"] = {
21490,
21491,
21492,
21493,
},
["Blocage augmenté de 8"] = {
21494,
21495,
21496,
21497,
21498,
},
["Augmente les dégâts du Sacré de 1"] = {
21499,
},
["Augmente les dégâts du Sacré de 3"] = {
21500,
},
["Augmente les dégâts du Sacré de 4"] = {
21501,
},
["Augmente les dégâts du Sacré de 6"] = {
21502,
},
["Augmente les dégâts du Sacré de 7"] = {
21503,
},
["Augmente les dégâts du Sacré de 9"] = {
21504,
},
["Augmente les dégâts du Sacré de 10"] = {
21505,
},
["Augmente les dégâts du Sacré de 11"] = {
21506,
},
["Augmente les dégâts du Sacré de 13"] = {
21507,
},
["Augmente les dégâts du Sacré de 14"] = {
21508,
},
["Augmente les dégâts du Sacré de 16"] = {
21509,
},
["Augmente les dégâts du Sacré de 17"] = {
21510,
},
["Augmente les dégâts du Sacré de 19"] = {
21511,
},
["Augmente les dégâts du Sacré de 20"] = {
21512,
},
["Augmente les dégâts du Sacré de 21"] = {
21513,
},
["Augmente les dégâts du Sacré de 23"] = {
21514,
},
["Augmente les dégâts du Sacré de 24"] = {
21515,
},
["Augmente les dégâts du Sacré de 26"] = {
21516,
},
["Augmente les dégâts du Sacré de 27"] = {
21517,
},
["Augmente les dégâts du Sacré de 29"] = {
21518,
},
["Augmente les dégâts du Sacré de 30"] = {
21519,
},
["Augmente les dégâts du Sacré de 31"] = {
21520,
},
["Augmente les dégâts du Sacré de 33"] = {
21521,
},
["Augmente les dégâts du Sacré de 34"] = {
21522,
},
["Augmente les dégâts du Sacré de 36"] = {
21523,
},
["Augmente les dégâts du Sacré de 37"] = {
21524,
},
["Augmente les dégâts du Sacré de 39"] = {
21525,
},
["Augmente les dégâts du Sacré de 40"] = {
21526,
},
["Augmente les dégâts du Sacré de 41"] = {
21527,
},
["Augmente les dégâts du Sacré de 43"] = {
21528,
},
["Augmente les dégâts du Sacré de 44"] = {
21529,
},
["Augmente les dégâts du Sacré de 46"] = {
21530,
},
["Augmente les dégâts du Sacré de 47"] = {
21531,
},
["Augmente les dégâts du Sacré de 49"] = {
21532,
},
["Augmente les dégâts du Sacré de 50"] = {
21533,
},
["Augmente les dégâts du Sacré de 51"] = {
21534,
},
["Augmente les dégâts du Sacré de 53"] = {
21535,
},
["Augmente les dégâts du Sacré de 54"] = {
21536,
},
["Score de blocage 02"] = {
21539,
},
["Score de blocage amélioré"] = {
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
["Nuage de spores"] = {
1290052,
},
["Arbres à spores"] = {
21548,
},
["Contrôler un Déchiqueteur"] = {
21556,
21566,
},
["Champion guérisseur"] = {
21561,
},
["Invocation du Cercle des appels"] = {
21646,
},
["Réputation +5 (Loup-de-Givre)"] = {
21647,
},
["Appeler Ivus"] = {
21648,
},
["Ivus Teleport Visual DND"] = {
21649,
},
["Vipore Cat Form DND"] = {
21653,
},
["Créer l'Ordre d'attaque de Loup-de-Givre (DND)"] = {
21654,
},
["Invocation de rejetons de Noxxion"] = {
21707,
21708,
},
["Arbre à spores"] = {
21709,
},
["Conjure Ichman's Beacon DND"] = {
21731,
},
["Conjure Slidore's Beacon DND"] = {
21732,
},
["Déclencheur de l'Arbre à spores"] = {
21733,
},
["Conjure Vipore's Beacon DND"] = {
21734,
21735,
},
["Sagesse des Winterax"] = {
21736,
},
["Repousser au loin périodique"] = {
21737,
},
["Allié démoniaque"] = {
21740,
21741,
21921,
21922,
},
["Judiciaire"] = {
21747,
},
["Tuer les arbres"] = {
21767,
},
["Demi-agressivité"] = {
21789,
},
["Effet de la Muselière de Loup-de-Givre DND"] = {
21795,
},
["Invocation des épineux"] = {
21808,
},
["Invocation d'un épineux Theradrim"] = {
21809,
},
["Aura de Loup-de-Givre DND"] = {
21827,
},
["Dissipation de la Cible de l'Aura de Loup-de-Givre"] = {
21828,
},
["Réputation +2 (Foudrepique)"] = {
21829,
},
["Sort de disparition de Loup-de-Givre"] = {
21830,
},
["Leurre de Gizlock"] = {
21834,
},
["Effet de Charme du Mannequin de Gizlock"] = {
21835,
},
["Charme du Mannequin de Gizlock"] = {
21836,
},
["Effet du Mannequin de Gizlock"] = {
21837,
},
["Armure de puissance"] = {
21838,
21840,
21841,
29478,
},
["Bonhomme de neige"] = {
21847,
21980,
},
["Oubli réactif"] = {
21853,
},
["Frappes menaçantes"] = {
21856,
},
["Effet de Ragnaros (submergé)"] = {
21859,
},
["Effet de Provocation du Mannequin de Gizlock"] = {
21860,
},
["Provocation du Mannequin de Gizlock"] = {
21861,
},
["Alterac Ram Aura DND"] = {
21863,
},
["Alterac Ram Aura Dummy Dispel DND"] = {
21864,
22838,
},
["Sort de disparition du bélier d'Alterac"] = {
21865,
},
["Alterac Ram Collar Effect DND"] = {
21867,
},
["Regard repoussant"] = {
21869,
},
["Durée de récupération augmentée"] = {
21871,
},
["Incantation de Rétablissement plus rapide"] = {
21872,
},
["Changeforme du druide moins coûteux"] = {
21873,
},
["Disparition améliorée"] = {
21874,
},
["Evasion TEST"] = {
21878,
},
["Sorts offensifs alliés"] = {
21879,
},
["Rupture améliorée"] = {
21880,
},
["Frappe du jugement"] = {
21882,
},
["Invocation d'une vigne guérie de Celebrian"] = {
21883,
},
["Invocation d'une explosion de lave A"] = {
21886,
},
["Colère du guerrier"] = {
21887,
21890,
21977,
},
["Caractéristiques du Totem de Fureur terrestre"] = {
21891,
},
["Rayon de Totem augmenté"] = {
21895,
},
["Zaetar's Release (DND)"] = {
21896,
},
["Terreur du démoniste"] = {
21897,
},
["Salve de guérison améliorée"] = {
21899,
30872,
},
["Invocation d'une explosion de lave B"] = {
21900,
},
["Invocation d'une explosion de lave C"] = {
21901,
},
["Invocation d'une explosion de lave D"] = {
21902,
},
["Invocation d'une explosion de lave E"] = {
21903,
},
["Invocation d'une explosion de lave F"] = {
21904,
},
["Invocation d'une explosion de lave G"] = {
21905,
},
["Invocation d'une explosion de lave H"] = {
21906,
},
["Invocation d'une explosion de lave I"] = {
21907,
},
["Effet aléatoire d'Explosion de lave"] = {
21908,
},
["Fin d'escorte de Celebras"] = {
21914,
},
["Attente de Celebras"] = {
21916,
},
["Piège de la Pierre de Celebras"] = {
21917,
},
["Traqueur de géant"] = {
21929,
21932,
},
["Renne"] = {
21936,
25675,
25858,
25859,
434508,
},
["Traqueur de géant B"] = {
21937,
},
["Crée le Sceptre de Celebras"] = {
21939,
},
["Robustesse des familiers"] = {
21942,
},
["La fête du Voile d'hiver"] = {
21953,
},
["Fin de la manifestation"] = {
21965,
},
["Traqueur de dragon B"] = {
21966,
},
["Traqueur de dragon A"] = {
21967,
},
["Epines durée améliorée"] = {
21972,
},
["Bonus de la Prophétie : Soins rapides"] = {
21973,
},
["Crée les instructions du Paria"] = {
21979,
},
["Invocation des soldats de Dun Garok"] = {
21988,
},
["Focalisation de Vent du néant"] = {
22007,
},
["Soins supérieurs et Rénovation"] = {
22010,
},
["Enlever l'insigne"] = {
22027,
},
["Totem d'épreuve (leurre)"] = {
22050,
},
["rfo"] = {
22068,
},
["Invocation d'insigne Loup-de-Givre grade 1 DND"] = {
22108,
},
["Invocation d'insigne Loup-de-Givre grade 2 DND"] = {
22109,
},
["Invocation d'insigne Loup-de-Givre grade 3 DND"] = {
22110,
},
["Invocation d'insigne Loup-de-Givre grade 4 DND"] = {
22111,
},
["Invocation d'insigne Loup-de-Givre grade 5 DND"] = {
22112,
},
["Invocation d'insigne Loup-de-Givre grade 6 DND"] = {
22113,
},
["Invocation d'insigne Foudrepique grade 1 DND"] = {
22114,
},
["Invocation d'insigne Foudrepique grade 2 DND"] = {
22115,
},
["Invocation d'insigne Foudrepique grade 3 DND"] = {
22116,
},
["Invocation d'insigne Foudrepique grade 4 DND"] = {
22117,
},
["Invocation d'insigne Foudrepique grade 5 DND"] = {
22118,
},
["Invocation d'insigne Foudrepique grade 6 DND"] = {
22119,
},
["CHECKMEOUT"] = {
22147,
},
["Arbalète augmentée"] = {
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
["Création du Bâtonnet de Dartol"] = {
22227,
},
["Métamorphose supérieure"] = {
22274,
},
["Bouclier élémentaire"] = {
22276,
23646,
467910,
},
["Pouvoir d'espèce"] = {
22282,
},
["Pouvoir d'espèce : Rouge"] = {
22283,
},
["Pouvoir d'espèce : Bleu"] = {
22285,
},
["Pouvoir d'espèce : Bronze"] = {
22286,
22291,
22311,
},
["Pouvoir d'espèce : Noir"] = {
22287,
},
["Pouvoir d'espèce : Vert"] = {
22288,
},
["Cuir robuste"] = {
22331,
},
["Flagellant phasique (Feu)"] = {
22352,
},
["Flagellant phasique (Nature)"] = {
22353,
},
["Flagellant phasique (Arcane)"] = {
22354,
},
["Portail démoniaque"] = {
22372,
22391,
},
["Invocation d'un gangregarde enragé"] = {
22392,
},
["Apparition de Gangregarde enragé"] = {
22393,
},
["Focalisation chaotique"] = {
22418,
},
["Remous"] = {
405168,
405194,
405321,
405324,
409954,
},
["Geyser massif"] = {
22421,
},
["Etiquette : Bulles"] = {
22429,
22431,
},
["Ecaille d'Onyxia raffinée"] = {
22430,
},
["Cri de commandement"] = {
22440,
403435,
},
["Flammes grandissantes"] = {
22441,
1275552,
},
["Cercle de guérison"] = {
23544,
456493,
},
["Invocation de RaidMageArcaneFR"] = {
22459,
},
["PvP Herald Alpha Transform (DND)"] = {
22483,
},
["Flagellant phasique (givre)"] = {
22520,
},
["Transformation en Nef"] = {
22538,
},
["Création de baguette Pétale-de-sang"] = {
22565,
},
["Morsure féroce"] = {
22568,
22827,
22828,
22829,
27557,
1289142,
1328618,
},
["Meurtrissure"] = {
22572,
},
["Sorcelet antizerg"] = {
22573,
},
["Familier renforcé"] = {
22647,
},
["Générateur de drakônide"] = {
22652,
22653,
368831,
},
["Apparition de drakônide noir"] = {
22654,
},
["Apparition de drakônide rouge"] = {
22655,
},
["Apparition de drakônide vert"] = {
22656,
},
["Apparition de drakônide bronze"] = {
22657,
},
["Apparition de drakônide bleu"] = {
22658,
},
["Apparition de drakônide"] = {
22659,
},
["Forme de loup redoutable"] = {
22660,
},
["Amollir"] = {
22661,
},
["Générateur de drakônide prismatique"] = {
22679,
},
["Apparition de drakônide chromatique"] = {
22680,
},
["Defense TEST"] = {
22685,
},
["Test Charge"] = {
22690,
},
["Robot réparateur 74A"] = {
22864,
},
["Enraciné"] = {
22707,
},
["Intelligence augmentée"] = {
22730,
},
["Tenue d'ogre gordok"] = {
22737,
22813,
22815,
},
["Rechage d'Interception réduite"] = {
22738,
},
["Super rayon réducteur"] = {
22742,
},
["Augmente les soins de 56"] = {
22748,
},
["Critique d'arme +2"] = {
22755,
},
["Résistance à l'immobilisation 01"] = {
22767,
},
["Bonus d'att. à distance +3"] = {
22780,
},
["Epineux"] = {
22781,
},
["Spores irritantes"] = {
22786,
22787,
},
["Roi des Gordok"] = {
22799,
},
["Piège de Hache-tripes - Invocation"] = {
22803,
},
["Bonus aux critiques des Horions du chaman"] = {
22804,
},
["r-h"] = {
22805,
22806,
},
["Breuvage de respiration aquatique supérieure"] = {
22808,
},
["Opening - No Text"] = {
22810,
},
[" Tenue d’ogre gordok"] = {
22814,
22816,
},
["Invocation d'un ver cadavérique"] = {
22825,
},
["Crachat de gnôle"] = {
22833,
},
["Tueur d'élémentaire 36"] = {
22836,
},
["Invocation de l'Espoir de Thanarium"] = {
22837,
},
["Arcanum de rapidité"] = {
22841,
},
["Régénération frénétique"] = {
22842,
22845,
428708,
},
["Arcanum de protection"] = {
22847,
},
["Visuel du Disque de force réactif"] = {
22848,
},
["Score de blocage 23"] = {
22852,
},
["Collier de Pimgib"] = {
1302363,
},
["Enchaînement mortel"] = {
22859,
},
["Appel des ravageurs"] = {
22860,
},
["Harmonisation avec le Cœur du magma"] = {
22877,
},
["Cho'Rush aléatoire"] = {
22879,
},
["Effet Cho'Rush aléatoire (prêtre)"] = {
22880,
},
["Effet Cho'Rush aléatoire (chaman)"] = {
22881,
},
["Effet Cho'Rush aléatoire (mage)"] = {
22882,
},
["Cri de ralliement du tueur de dragon"] = {
22888,
355363,
1304452,
},
["Annulation du contrôle des foules"] = {
22890,
},
["Heated Blade DND"] = {
22904,
},
["Score de blocage 18"] = {
22912,
},
["Aggro aléatoire"] = {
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
["Planté"] = {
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
["Fonte de l'élémentium"] = {
22967,
},
["Quest - Kodo Fade Out (DND)"] = {
22969,
},
["Disparition de kodo"] = {
22970,
},
["NefTest"] = {
22971,
},
["Garde funeste de démoniste - Tap"] = {
22987,
},
["Fureur d'Illidan"] = {
22988,
},
["The Breaking Left Blade DND"] = {
22991,
},
["Etendard de bataille"] = {
22996,
22998,
23005,
23006,
23033,
23036,
23574,
23576,
},
["Peste"] = {
474571,
},
["Robot d'alarme"] = {
23002,
23003,
},
["Vrilles d'air"] = {
23009,
23010,
},
["Canalisation des arcanes"] = {
23017,
},
["Utilisation de l'Orbe dragon"] = {
23018,
},
["Emprisonnement dans le cristal"] = {
23020,
},
["Crystal Prison Conjure DND"] = {
23022,
},
["Recharge de Transfert réduite"] = {
23025,
},
["Annulation de la possession de Bob"] = {
23031,
},
["Fuite des troupes de Nefarian"] = {
23032,
},
["Augmentation de la durée de Cri psychique"] = {
23044,
},
["Réduction du temps d'incantation d'Immolation"] = {
23047,
},
["Recharge de Suriner réduite"] = {
23048,
},
["Infernal Conjure Dummy DND"] = {
23053,
},
["Appel d'un Destructeur Infernal"] = {
23056,
},
["Summon Mob Spawn Circle (DND)"] = {
23057,
},
["Create Thorium Brotherhood Contract DND"] = {
23059,
460466,
},
["Caquètement de guerre"] = {
23060,
},
["Dynamite dense"] = {
23070,
},
["Enter the Light DND"] = {
23107,
},
["Bénédiction de Nordrassil"] = {
23108,
},
["Couleur de vertex : bleu clair"] = {
23116,
},
["Conjure Scourge Footsoldier DND"] = {
23118,
},
["Conjure Peasant DND"] = {
23119,
23121,
},
["Autographe de Jaina"] = {
23122,
},
["Empreinte de sabot de Cairne"] = {
23123,
},
["Sifflet d'orphelin humain"] = {
23124,
},
["Sifflet d'orphelin orc"] = {
23125,
},
["Priest Event Despawner DND"] = {
23137,
},
["J'eevee invoque un objet"] = {
23140,
},
["Plongeon"] = {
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
["Réduction du temps de recharge du Trait de choc"] = {
23158,
},
["Summon Dreadsteed Spirit (DND)"] = {
23159,
},
["Apprendre Invocation d'un Destrier de l'effroi"] = {
23160,
},
["Score de blocage 10"] = {
23172,
},
["Affliction de l'espèce"] = {
23173,
},
["Mutation chromatique"] = {
23174,
23175,
23177,
},
["Summon Pirate Booty (DND)"] = {
23176,
},
["Score de blocage 24"] = {
23181,
},
["Aura de givre"] = {
28529,
},
["trans"] = {
23188,
},
["Création de Rhok'delar"] = {
23194,
},
["Création de Lok'delar"] = {
23193,
},
["Choix du souffle (chien dragon)"] = {
23195,
},
["Invisibilité de quête"] = {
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
["Copie de Visions du passé"] = {
23197,
},
["Evitement"] = {
23198,
},
["Voir le prêtre Invis"] = {
23199,
},
["Precious Transform to Felhound DND"] = {
23200,
},
["Hunter Epic Anti-Cheat DND"] = {
23201,
},
["Score de blocage 15"] = {
23203,
},
["Esprit malin de Val-Terreur n°2"] = {
23209,
},
["Invocation de destrier"] = {
23215,
},
["Vitesse de déplacement farouche augmentée"] = {
23218,
},
["Apparition d'Etendard de bataille"] = {
23235,
},
["Anathème"] = {
23237,
},
["Esprit malin de Val-Terreur n°3"] = {
23253,
},
["Frénésie démoniaque"] = {
23257,
460906,
460907,
1250423,
},
["Demonic Frenzy Cleanse DND"] = {
23258,
},
["Aiguillon entropique"] = {
23260,
},
["Invocation du destrier déchu de Ravassombre"] = {
23261,
},
["Démoralisation"] = {
23262,
},
["Augmente les soins de 106"] = {
23264,
26225,
},
["Augmente les dégâts d'ombre de 69"] = {
23265,
},
["Flamme de l'âme"] = {
23272,
},
["Coupure mutilante"] = {
23279,
459499,
},
["Recharge de Marteau de la justice réduite"] = {
23302,
},
["Fourrage enrichi en manne"] = {
23304,
},
["Trou de temps"] = {
23311,
1233543,
1233545,
},
["Choix du souffle (chien dragon, G1)"] = {
23317,
},
["Choix du souffle (chien dragon, G2)"] = {
23318,
},
["Choix du souffle (chien dragon, G3)"] = {
23319,
},
["Choix du souffle (chien dragon, G4)"] = {
23320,
},
["Choix du souffle (chien dragon, G5)"] = {
23321,
},
["Choix du souffle (chien dragon, D1)"] = {
23322,
},
["Choix du souffle (chien dragon, D2)"] = {
23323,
},
["Choix du souffle (chien dragon, D3)"] = {
23324,
},
["Choix du souffle (chien dragon, D4)"] = {
23325,
},
["Choix du souffle (chien dragon, D5)"] = {
23326,
},
["Déclenchement du piège"] = {
23327,
23328,
},
["Guérison (points de vie maximum)"] = {
23329,
},
["Pas de détection du camouflage"] = {
23330,
},
["trans2"] = {
23332,
},
["Drapeau des Chanteguerres"] = {
23333,
},
["Lâcher le drapeau de la Horde"] = {
23334,
},
["Drapeau d'Aile-argent"] = {
23335,
},
["Lâcher le drapeau de l'Alliance"] = {
23336,
},
["Choix des tunnels de Nefarian"] = {
23343,
},
["Choix des tunnels de Nefarian (G1)"] = {
23344,
},
["Choix des tunnels de Nefarian (G2)"] = {
23345,
},
["Choix des tunnels de Nefarian (G3)"] = {
23346,
},
["Choix des tunnels de Nefarian (G4)"] = {
23347,
},
["Choix des tunnels de Nefarian (G5)"] = {
23348,
},
["Choix des tunnels de Nefarian (D1)"] = {
23349,
},
["Choix des tunnels de Nefarian (D2)"] = {
23350,
},
["Choix des tunnels de Nefarian (D3)"] = {
23351,
},
["Choix des tunnels de Nefarian (D4)"] = {
23352,
},
["Choix des tunnels de Nefarian (D5)"] = {
23353,
},
["Feed Pet (Quest Test)"] = {
23354,
},
["Feed Pet Effect (Quest Test)"] = {
23355,
},
["Cours de dressage"] = {
23357,
1317692,
1317695,
},
["Déclenchement du piège2"] = {
23360,
},
["Réanimation d'un drakônide mort-vivant"] = {
23361,
},
["Réanimation de drakônides"] = {
23362,
},
["Déclenche l'invocation de cadavres de drakônides"] = {
23363,
},
["Fouette-queue"] = {
23364,
25654,
},
["Drapeau de l'Alliance clic"] = {
23383,
},
["Drapeau de la Horde clic"] = {
23384,
},
["Retour du drapeau de l'Alliance (Evénement)"] = {
23385,
},
["Retour du drapeau de la Horde (Evénement)"] = {
23386,
},
["Alliance Flag Capture Test"] = {
23387,
},
["Horde Flag Capture Test"] = {
23388,
},
["Capture du drapeau de l'Alliance"] = {
23389,
},
["Capture du drapeau de la Horde"] = {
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
["Réinitialisation téléportation Alliance"] = {
23405,
},
["Réinitialisation téléportation Horde"] = {
23406,
},
["Réinitialisation téléportation"] = {
23407,
},
["Drop Pillow DND"] = {
23408,
},
["Paralysie"] = {
25725,
},
["Bataille de polochons"] = {
23416,
},
["Etouffer"] = {
23417,
},
["Arme corrompue"] = {
368228,
368632,
},
["Coups critiques de l'Ombre augmentés"] = {
23440,
23443,
},
["Transporteur (Gadgetzan)"] = {
23441,
},
["Défaillance du transporteur"] = {
23447,
},
["Panne de transporteur (Gadgetzan)"] = {
23446,
},
["Arrivée de transporteur"] = {
23448,
23450,
},
["Teleport to Blackwing Lair DND"] = {
23460,
},
["Création de fragment d'âme"] = {
24827,
},
["Capture de la tour"] = {
23466,
31885,
},
["Amélioration de tour"] = {
23467,
},
["Pierre de soins"] = {
1326057,
},
["Retirer les os"] = {
23479,
},
["Augmente les dégâts de feu"] = {
23480,
23481,
23482,
23483,
},
["Dissipation de drakônides"] = {
23484,
},
["Déchiqueteur dimensionnel - Long-guet"] = {
23486,
},
["Marteau spirituel"] = {
23488,
},
["Transporteur ultra-sécurisé : Gadgetzan"] = {
23489,
},
[" Déchiqueteur dimensionnel – Long-Guet"] = {
23490,
},
[" Transporteur ultra-sécurisé : Gadgetzan"] = {
23491,
},
["Désespoir de l'idiot"] = {
23504,
},
["Essence du Rouge"] = {
23513,
},
["Score de blocage 14"] = {
23515,
},
["Score de blocage 27"] = {
23516,
},
["Alliance Chanteguerre CTF Drapeau"] = {
23523,
24639,
},
["Alliance Chanteguerre CTF Victoire"] = {
23524,
},
["Horde Chanteguerre CTF Drapeau"] = {
23525,
24638,
},
["Horde Chanteguerre  CTF Victoire"] = {
23526,
},
["Vallée d'Alterac Alliance"] = {
23527,
23534,
23535,
23536,
24643,
24644,
24651,
},
["Vallée d'Alterac Horde"] = {
23528,
23529,
23532,
23533,
24642,
24645,
24652,
},
["Zone augmentée"] = {
23549,
},
["Critiques de Prière de soins augmentée"] = {
23550,
},
["Réduction de coût de l'Ombre"] = {
23553,
},
["Drain de vie amélioré"] = {
23554,
},
["Menace de Destruction réduite"] = {
23555,
},
["Recharge de Tranquillité et Ouragan réduite"] = {
23556,
},
["Dégâts d'Epines améliorés"] = {
23557,
},
["Feinte améliorée"] = {
23558,
},
["Aspect du faucon amélioré"] = {
23559,
},
["Fracasser armure amplifié"] = {
23561,
},
["Score de blocage 30"] = {
23562,
28113,
},
["Cri de guerre amplifié"] = {
23563,
},
["Jugement de lumière amélioré"] = {
23564,
},
["Rayon d'Aura augmenté"] = {
23565,
},
["Salve et flèches multiples améliorés"] = {
23566,
},
["Coups critiques des sorts de Nature augmentés"] = {
23570,
},
["Eruption de mana"] = {
23571,
23572,
},
["Salve de Vague de soins"] = {
23573,
},
["Rougecroc"] = {
23580,
23581,
},
["Evasion impeccable"] = {
23582,
23583,
},
["Mort rampante"] = {
23589,
},
["Augmente les soins de 92"] = {
23593,
},
["Chiffon"] = {
1317604,
},
["Maîtrise de la défense"] = {
23602,
1310316,
},
[" Bottes en cuir sauvage"] = {
23621,
},
[" Cape en cuir sauvage"] = {
23622,
},
[" Casque en cuir sauvage"] = {
23623,
},
[" Jambières en cuir sauvage"] = {
23625,
},
[" Épaulières en cuir sauvage"] = {
23626,
},
[" Gilet en cuir sauvage"] = {
23627,
},
["Drapeau de l'Alliance capturé"] = {
23648,
},
["Drapeau de la Horde capturé"] = {
23649,
},
["Quête de la vallée d'Alterac terminée"] = {
23658,
},
["Quête du goulet des Chanteguerres terminée"] = {
23659,
23660,
},
["Créer le Talisman de vaillance d'Aile-argent"] = {
23661,
},
["Sagesse des Grumegueules"] = {
1294070,
},
["Test Eng Haste"] = {
23674,
},
["Mini-canon"] = {
23675,
23676,
},
["Suite de Fauves"] = {
1216294,
},
["Suite de Seigneurs de guerre"] = {
1216296,
},
["Suite de Portails"] = {
1216291,
},
["Effacer Essence du Rouge"] = {
23681,
},
["Néant distordu"] = {
23700,
1213412,
1213414,
},
["Aura du dragon bleu"] = {
23684,
1213422,
},
["Sam's Test Spell"] = {
23685,
},
["Rage de berserker améliorée"] = {
23690,
},
["Eau de source d'Alterac"] = {
23697,
},
["Force irrésistible"] = {
23699,
},
["Créer la Marque d'honneur des Chanteguerres"] = {
23702,
},
["Don de vie"] = {
23782,
23783,
467498,
467502,
},
["Chances de toucher des sorts augm. de 1"] = {
23727,
},
["Chances de toucher des sorts augm. de 2"] = {
23729,
468277,
},
["Score de blocage 19"] = {
23731,
},
["Parler le draconique"] = {
23758,
},
["Disparition du drapeau d'Aile-argent"] = {
23763,
},
["Disparition du drapeau de la Horde"] = {
23764,
},
["Prédiction de la foire de Sombrelune"] = {
23765,
},
["Amélioration des forains de Sayge"] = {
23770,
},
["Etourdissement constant"] = {
23775,
},
["Possession claire"] = {
23776,
},
["Zero Mana/Full Health DND"] = {
23777,
},
["Resurgence DND"] = {
23779,
},
["Agilité +15"] = {
23794,
},
["Attirer Jubjub"] = {
23845,
},
["Test Strike W50"] = {
23848,
},
["Test Strike W35"] = {
23850,
},
["Recharge de jubelin"] = {
23852,
},
["Sanguinaire"] = {
23881,
23892,
23893,
23894,
437765,
438358,
},
["Drapeau de l'Alliance enlevé de sa base (Evénement)"] = {
23896,
},
["Drapeau de la Horde enlevé de sa base (Evénement)"] = {
23897,
},
["Bouclier de renvoi"] = {
23921,
},
["A-Central Déclencheur"] = {
23932,
},
["A-Central Horde"] = {
23933,
},
["A-Central Alliance"] = {
23934,
},
["H-Central Déclencheur"] = {
23935,
},
["Central Déclencheur"] = {
23936,
},
["ALT -N Déclencheur"] = {
23937,
},
["ALT -S Déclencheur"] = {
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
["H-Central Alliance"] = {
23943,
},
["H-Central Horde"] = {
23944,
},
["Central Alliance"] = {
23945,
},
["Central Horde"] = {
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
["Réputation +1 (Loup-de-Givre)"] = {
23961,
},
["Réputation +1 (Foudrepique)"] = {
23962,
},
["Réputation +2 (Loup-de-Givre)"] = {
23963,
},
["Plaie du dragon"] = {
23967,
},
["Lancer Feu liquide"] = {
23968,
23969,
},
["Invocation de chauve-souris sanguinaires frénétiques"] = {
23974,
},
["Create iCoke Prize Voucher"] = {
23975,
28532,
},
["Promptitude"] = {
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
["Création d'une Caisse de ressources d'Arathi"] = {
24017,
},
["Déluge de haches"] = {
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
["Test Mutiler"] = {
24042,
},
["Test Fureur"] = {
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
["Croc-en-jambe circulaire"] = {
24048,
},
["Create Zul'Gurub Talisman DRU R1 DND"] = {
24055,
},
["Create Zul'Gurub Talisman DRU R2 DND"] = {
24056,
},
["Confusion"] = {
24057,
},
["Libération des crapauds"] = {
24058,
},
["Create Zul'Gurub Talisman DRU R3 DND"] = {
24059,
},
["Create Zul'Gurub Talisman DRU R4 DND"] = {
24060,
469680,
},
["Achèvemement de la quête du bassin d'Arathi, 4 bases"] = {
24061,
},
["Explosion de crapaud"] = {
24062,
24065,
24066,
},
["Achèvemement de la quête du bassin d'Arathi, 5 bases"] = {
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
["Invocation d'un rejeton de Mar'li"] = {
24081,
},
["Eclosion de l'œuf d'araignée"] = {
24082,
},
["Visuel de transformation"] = {
24085,
},
["Taille adulte"] = {
24088,
24089,
468481,
},
["Copie de Lier"] = {
24098,
},
["Offrande de Grom (trolls)"] = {
24101,
},
["Offrande de Grom (taurens)"] = {
24102,
},
["Offrande de Grom (Réprouvés)"] = {
24103,
},
["Offrande de Grom (orcs)"] = {
24104,
},
["Offrande d'Uther (humains)"] = {
24105,
},
["Offrande d'Uther (gnomes)"] = {
24106,
},
["Offrande d'Uther (nains)"] = {
24107,
},
["Offrande d'Uther (elfes de la nuit)"] = {
24108,
},
["Toiles collantes"] = {
24110,
},
["Présence de la puissance"] = {
24148,
468372,
},
["Pré-charge de l'aiguillonneur"] = {
24150,
26080,
},
["Signe du syncrétiste"] = {
24151,
},
["Etreinte de la mort"] = {
24153,
},
["Appel de l'épervier"] = {
24154,
},
["Etreinte vigilante du vaudouisan"] = {
24155,
},
["Présence de la vision"] = {
24156,
468379,
},
["Maléfice porte-guigne"] = {
24157,
468363,
},
["Aura prophétique"] = {
24158,
468341,
},
["Caresse de l'animiste"] = {
24159,
},
["Visuel d'impact de résurrection"] = {
24171,
},
["Déclencheur de Thekal"] = {
24172,
},
["Création du Sceau de l'Aube"] = {
24179,
},
["Quête - Impact de métamorphose"] = {
24180,
},
["Bassin d'Arathi Horde"] = {
24181,
},
["Bassin d'Arathi Alliance"] = {
24182,
},
["Invocation de gardiens zuliens"] = {
24183,
},
["Créer l'Aura de Zul"] = {
24186,
},
["Poing de force"] = {
24189,
},
["Entaille rapide"] = {
24192,
},
["Augmente de 48 les dégâts des sorts infligés aux morts-vivants"] = {
24197,
},
["Repousser 35"] = {
24199,
},
["Création de la Rune de l'Aube"] = {
24201,
},
["Création de la faille du Cœur d'Hakkar"] = {
24202,
},
["Bannissement du Cœur d'Hakkar"] = {
24203,
},
["Implosion du Cœur d'Hakkar"] = {
24204,
},
["Demi-soins"] = {
24205,
},
["Effet Demi-soins"] = {
24206,
},
["Visuel d'incantation de Flammes infernales"] = {
24207,
},
["Marque d'Arlokk"] = {
24210,
24211,
},
["Cœur d'Hakkar - Molthor brise le cœur"] = {
24214,
},
["Création de l'explosion du Cœur d'Hakkar"] = {
24215,
},
["Quête - Cœur d'Hakkar, visuel du rituel"] = {
24217,
},
["Test Power Bonus (Cat)"] = {
24218,
},
["Test Critical Bonus"] = {
24219,
},
["Quête - fin de téléportation"] = {
24221,
},
["Visuel de Disparition"] = {
24222,
},
["Epuisement"] = {
24225,
},
["Test Rip"] = {
24238,
},
["Apparition - foudre rouge"] = {
24240,
},
["Décapitation"] = {
24241,
467820,
},
["Invocation d'un rôdeur zulien"] = {
24246,
},
["Invocation de rodeurs zuliens"] = {
24247,
},
["Copie de Morsure féroce"] = {
24248,
},
["Invocation de traqueurs zuliens"] = {
24249,
},
["Invocation d'un traqueur zulien"] = {
24250,
},
["Graveyard Teleport Test"] = {
24253,
},
["Bénédiction primordiale"] = {
24255,
467742,
},
["Primal Blessing Trigger DND"] = {
24256,
},
["Quête - Visuel d'invocation du héros troll"] = {
24258,
},
["UNUSED Quest - Create Empowered Mojo Bundle"] = {
24263,
},
["Extinction"] = {
460772,
},
["Folie mojo des Gurubashi"] = {
24266,
24267,
},
["Tueur de dragons 48"] = {
24291,
},
["Tueur de dragons 117"] = {
24292,
},
["Pistage amélioré"] = {
24293,
},
["Tueur de monstres"] = {
24294,
24295,
},
["Compétence de Pêche +35"] = {
24301,
},
["Quête - Créer un Appât au Puant de vase"] = {
24304,
},
["Ombre de Jin'do passive"] = {
24307,
},
["Gardien guérisseur puissant"] = {
24309,
24310,
24311,
},
["Prise de niveau"] = {
24312,
},
["Visuel de l'ombre"] = {
24313,
},
["Regard menaçant"] = {
24314,
},
["Guillotine"] = {
24316,
},
["Sang empoisonné"] = {
1283019,
1283027,
},
["Siphon de sang"] = {
24322,
1299943,
},
["Coup de Gahz'ranka"] = {
24326,
},
["Sang vicié"] = {
324270,
324271,
460768,
460769,
469091,
},
["Météore"] = {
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
["Ressusciter"] = {
1237948,
1237949,
1237950,
1237951,
},
["Disparition des esprits enchaînés"] = {
24342,
},
["Appel d'un esprit enchaîné"] = {
24343,
},
["Aura du Seigneur sanglant"] = {
24344,
24345,
},
["Copie de Maître pêcheur"] = {
24346,
},
["Sprint du guépard"] = {
24348,
},
["Invocation du raptor du seigneur sanglant"] = {
24349,
},
["Chute amortie 10"] = {
24350,
},
["Œil noir du diablosaure"] = {
1300493,
1300496,
},
["Ouverture du Sac azur"] = {
24376,
},
["Lésions cérébrales"] = {
24388,
},
["Test Frappe"] = {
24393,
},
["Test Pet Passive"] = {
24401,
},
["Assourdi"] = {
24402,
},
["Aspects supérieurs"] = {
24416,
},
["Brillance de Zanza"] = {
30003,
},
["Hurlement démoralisant"] = {
24423,
24424,
24577,
24578,
24579,
24580,
24581,
24582,
},
["Esprit des Zandalar"] = {
24425,
355365,
},
["Critiques des sorts du Sacré augmentés"] = {
24426,
},
["Tourbillon amélioré"] = {
24431,
1310315,
},
["Ressusciter le familier amélioré"] = {
24443,
1293639,
},
["Cri d'intimidation amélioré"] = {
24456,
},
["Lumière sacrée améliorée"] = {
24457,
},
["Bénédictions améliorées"] = {
24460,
},
["Horion de givre amélioré"] = {
24461,
},
["Eclair amélioré"] = {
24462,
},
["Cécité améliorée"] = {
24469,
},
["Eviscération et Rupture améliorées"] = {
24471,
},
["Détruire les gardiens"] = {
24474,
},
["Lucioles améliorées"] = {
24479,
},
["Châtiment et Flammes sacrées améliorés"] = {
24482,
},
["Contrôle mental amélioré"] = {
24483,
},
["Voile mortel amélioré"] = {
24487,
},
["Armure naturelle"] = {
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
["Armure fragile"] = {
24575,
24590,
29284,
446313,
446314,
452574,
},
["Dépeçage amélioré"] = {
24591,
1286238,
},
["Lancer de la pointe de Pagle - Créer Eclaboussure et Tremblement"] = {
24593,
},
["Envoûtement"] = {
24594,
},
["Invocation d'une glisseuse razzashi"] = {
24598,
},
["Tissage de toile"] = {
24600,
},
["Communication - invocation d'une autre cible"] = {
24601,
},
["Créer Cercle d'invocation du cœur d'Hakkar"] = {
24602,
},
["Portail vers la folie"] = {
24620,
24621,
},
["Dégrisement"] = {
24635,
},
["Créer ruban de consolation du goulet des Chanteguerres"] = {
24637,
},
["Mille lames"] = {
24649,
24767,
364098,
},
["Réputation auprès de Darnassus"] = {
24650,
},
["TEST 100 STR DND"] = {
24653,
},
["Jambières en écailles de dragon bleu"] = {
24654,
},
["Gantelets en écailles de dragon vert"] = {
24655,
},
["Puissance instable"] = {
24659,
29275,
},
["Force inconstante"] = {
24662,
29288,
},
["BM OFF"] = {
24675,
},
["BM ON"] = {
24676,
},
["Déclencheur GY, médian"] = {
24677,
},
["Alliance, GY médian"] = {
24678,
},
["Horde, GY médian"] = {
24679,
},
["Invocation d'illusions cauchemardesques"] = {
24681,
24728,
24729,
},
["Aspect de Jeklik"] = {
24687,
467995,
},
["Aspect de Venoxis"] = {
467997,
},
["Aspect de Thekal"] = {
24689,
468000,
},
["Aspect d'Arlokk"] = {
24690,
},
["Pouvoir d'Akkar"] = {
24692,
},
["Pouvoir d'Akkar affaibli"] = {
24693,
},
["Invocation de Bourbie"] = {
24939,
},
["Aura de la Sanssaint"] = {
24702,
},
["Magie de l'homme d'osier"] = {
24705,
},
["Costume de ninja"] = {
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
["Blague"] = {
24714,
24750,
},
["Bonbon"] = {
24715,
},
["Familier heureux"] = {
24716,
24722,
},
["Transformation de Buru"] = {
24721,
},
["Débiliter"] = {
1232192,
},
["Lost Badge Agent of Nozdormu DND"] = {
24727,
},
["Préparation du canon"] = {
24730,
24743,
24754,
24831,
24832,
},
["Invocation de templier aléatoire"] = {
24734,
},
["Ailes magiques"] = {
24742,
},
["Invocation de templier"] = {
24744,
24756,
24758,
24760,
},
["Déclencheur, invocation de templier"] = {
24745,
},
["Déguisement en sectateur du crépuscule"] = {
24746,
},
["Déclencheur, invocation templier Feu"] = {
24747,
},
["Un bonbon ou une blague"] = {
24751,
},
["Déclencheur, invocation templier Air"] = {
24757,
},
["Déclencheur, invocation templier Terre"] = {
24759,
},
["Déclencheur, invocation templier Eau"] = {
24761,
},
["Invocation de duc, déclencheur"] = {
24762,
},
["Invocation de duc, aléatoire"] = {
24763,
},
["Invocation de duc"] = {
24765,
24768,
24770,
24772,
},
["Déclencheur, invocation duc Feu"] = {
24766,
},
["Déclencheur, invocation duc Air"] = {
24769,
},
["Déclencheur, invocation duc Terre"] = {
24771,
},
["Déclencheur, invocation duc Eau"] = {
24773,
},
["Brume onirique"] = {
24777,
24780,
24956,
},
["Copie d'invocation de duc"] = {
24783,
},
["Invocation de noble, aléatoire"] = {
24784,
},
["Déclencheur, invocation royauté"] = {
24785,
},
["Invocation royauté"] = {
24786,
24788,
24789,
24790,
},
["Déclencheur, invocation royauté Feu"] = {
24787,
},
["Déclencheur, invocation royauté Air"] = {
24791,
},
["Déclencheur, invocation royauté Terre"] = {
24792,
},
["Déclencheur, invocation royauté Eau"] = {
24793,
},
["Boulettes fumées du désert"] = {
24801,
},
[" Boulettes fumées du désert"] = {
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
["Visuel d'Ombre spirituelle"] = {
24809,
},
["Invocation de l'ombre de Taerar"] = {
24841,
24842,
24843,
},
["Coups critiques de la Nature augmentés"] = {
24852,
},
["Forme de sélénien"] = {
24858,
},
["Créer le cadeau de la BlizzCon"] = {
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
["Bonbon à la menthe de Fossoyeuse"] = {
24875,
},
["Disparition des ombres de Taerar"] = {
24886,
},
["Effet de Cœur de fauve (ours)"] = {
24899,
},
["Effet de Cœur de fauve (félin)"] = {
24900,
},
["Invocation d'un champignon putride"] = {
24904,
},
["Aura d'Emeriss"] = {
24906,
},
["Garde du drapeau"] = {
24920,
},
["Points d'honneur +398"] = {
24923,
24965,
},
["Bonbon de la Sanssaint"] = {
24924,
24925,
24926,
24927,
},
["100 points de vie"] = {
24931,
},
["Canon"] = {
24933,
27766,
},
["Invocation d'un char télécommandé"] = {
24934,
24935,
},
["Commandes du char télécommandé"] = {
24936,
},
["Utilisation de la console de contrôle"] = {
24937,
},
["Fermer la console de contrôle"] = {
24938,
},
["Posture défensive 2"] = {
24948,
},
["Defensive State 2 (DND)"] = {
24949,
},
["Créer la Marque d'honneur des Chanteguerres (Perdant)"] = {
24950,
},
["Créer la Marque d'honneur des Chanteguerres (Vainqueur)"] = {
24951,
},
["Marque d'honneur du bassin d'Arathi (Perdant)"] = {
24952,
},
["Marque d'honneur du bassin d'Arathi (Vainqueur)"] = {
24953,
},
["Marque d'honneur de la vallée d'Alterac (Perdant)"] = {
24954,
},
["Marque d'honneur de la vallée d'Alterac (Vainqueur)"] = {
24955,
},
["Disparition des Champignons putrides"] = {
24958,
},
["500 points de vie"] = {
24959,
},
["Points d'honneur +50"] = {
24960,
},
["Points d'honneur +82"] = {
24961,
},
["Points d'honneur +138"] = {
24962,
},
["Points d'honneur +228"] = {
24963,
},
["Points d'honneur +378"] = {
24964,
},
["Points d'honneur +2388"] = {
24966,
},
["Gong"] = {
24967,
},
["Tranquillité de l'esprit"] = {
24968,
},
["Annuler bonbon ou blague"] = {
24982,
},
["Bébé murloc Passif"] = {
24983,
},
["Invocation d'un bébé murloc (bleu)"] = {
24985,
},
["Invocation d'un bébé murloc (vert)"] = {
24986,
},
["Invocation d'un bébé murloc (orange)"] = {
24987,
},
["Invocation d'un bébé murloc (blanc)"] = {
24988,
},
["Invocation d'un bébé murloc (rose)"] = {
24989,
},
["Invocation d'un bébé murloc (violet)"] = {
24990,
},
["Transformation démoniaque"] = {
24992,
1229249,
},
["Puissance d'attaque - Farouche (+154)"] = {
24994,
},
["Ombre de Malfurion"] = {
24999,
},
["Invocation d'un dirigeable télécommandé"] = {
25005,
25006,
},
["Braise du Gardien de l'homme d'osier"] = {
25007,
},
["Déposer une mine"] = {
25024,
},
["Tirer une roquette"] = {
25030,
},
["Tirer un missile"] = {
25031,
},
["Point d'apparition des Elémentaires"] = {
25035,
},
["Score de blocage 12"] = {
25036,
},
["Visuel de fantôme vert"] = {
25039,
},
["Bouclier Dmg"] = {
25059,
},
["Augmente la menace"] = {
25063,
},
["Diminuer la menace"] = {
25070,
},
["Réflexes du cobra"] = {
25077,
},
["Transformation du Héros"] = {
25098,
},
["Annulation de la transformation du Héros"] = {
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
["Réveil de Merithra"] = {
25145,
},
["Sleep Visual DND"] = {
25148,
},
["Vengeance d'Arygos"] = {
25149,
},
["Pluie de lave"] = {
25150,
},
["Invocation d'un bourdon vekniss"] = {
25151,
},
["Agro bourdons"] = {
25152,
},
["Effet agro bourdons"] = {
25153,
},
["Quête - Auto-drain de mana"] = {
25157,
},
["Appel de barrière prismatique"] = {
25159,
},
["Appel des glyphes de sauvegarde"] = {
25166,
},
["Appel des Anciens"] = {
25167,
},
["Tombeau de givre"] = {
25168,
},
["Justice ardente"] = {
25169,
461555,
},
["Time Stop Visual DND"] = {
25171,
},
["Merithra's Wake Visual DND"] = {
25172,
},
["Triple attaque"] = {
25175,
},
["Force d'Ossirian"] = {
25176,
},
["Staghelm Shatters Hammer DND"] = {
25182,
},
["Super cristal"] = {
25186,
},
["Invocation du cristal d'Ossirian"] = {
25192,
},
["Disparition du cristal d'Ossirian"] = {
25193,
},
["Disparition des adds"] = {
25194,
},
["Tir fusilier Silithus (portée longue)"] = {
25200,
},
["Anachronos Quest Credit DND"] = {
25201,
},
["Coup circulaire"] = {
25322,
},
["Consumer"] = {
25378,
25769,
25775,
26193,
},
["Ordre d'attaque"] = {
25471,
25473,
},
["Effet du feu d'artifice, serviteur de la Fête lunaire"] = {
25495,
},
["EffacerTout"] = {
25565,
28471,
},
["Grondement du tonnerre"] = {
474444,
},
["Idol of Neptulon DND"] = {
25600,
},
["Agressivité envers le second"] = {
25604,
},
["Piège de sable"] = {
25648,
26524,
},
["Copie de Coup de queue"] = {
25653,
},
["Recipe: DIRGE TEST LEARN"] = {
25666,
},
["Draconique inférieur"] = {
25674,
},
["Chant de la sirène"] = {
25678,
},
["Dynamiser"] = {
25685,
},
["Super boule de neige"] = {
25686,
25687,
},
["Nourriture cérébrale"] = {
25690,
25691,
25701,
25703,
25887,
25889,
},
["Vieux biscuit enrichi en manne"] = {
25697,
},
["Invocation d'un grouillant de la Ruche'Zara"] = {
25708,
},
["Téléportation Grouillant de la Ruche'Zara"] = {
25709,
25825,
25826,
25827,
25828,
},
["Boucle départ Grouillant de la Ruche'Zara"] = {
25711,
},
["Force Soi - Arc"] = {
25716,
},
["Pénétration des sorts"] = {
25717,
25718,
25766,
},
["Nourrir"] = {
25721,
409830,
},
["Effet aggro Larve de la Ruche'Zara"] = {
25724,
},
["Effet peur Larve de la Ruche'Zara"] = {
25726,
},
["Eau sombre"] = {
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
["Mort sanglante"] = {
25770,
},
["Domination mentale"] = {
25772,
},
["Volonté de Weavil"] = {
25773,
},
["Summon Narain's Special Bag DND"] = {
25784,
},
["Summon Arcanite Buoy DND"] = {
25785,
},
["Invocation d'un rejeton de Yauj"] = {
25789,
},
["Sac démoniaque de Xandivious"] = {
25791,
},
["Disparition du rejeton"] = {
25792,
},
["Amélioration Récompense Ahn'Qiraj (Mêlee - 20)"] = {
25794,
},
["Amélioration Récompense Ahn'Qiraj (Mêlee - 40)"] = {
25795,
},
["Amélioration Récompense Ahn'Qiraj (Mêlee - 60)"] = {
25796,
},
["Amélioration Récompense Ahn'Qiraj (Lanceur - 20)"] = {
25797,
},
["Amélioration Récompense Ahn'Qiraj (Lanceur - 40)"] = {
25798,
},
["Amélioration Récompense Ahn'Qiraj (Lanceur - 60)"] = {
25799,
},
["Amélioration Récompense Ahn'Qiraj (Déclencheur - 20)"] = {
25800,
},
["Aura de frénésie"] = {
25801,
},
["Amélioration Récompense Ahn'Qiraj (Déclencheur - 40)"] = {
25802,
},
["Amélioration Récompense Ahn'Qiraj (Déclencheur - 60)"] = {
25803,
},
["Invocation d'une faille du Rêve"] = {
25813,
},
["Tache lumineuse"] = {
25824,
},
["Déclencheur Téléportation Grouillant de la Ruche'Zara"] = {
25830,
},
["Boucle 1 Grouillant de la Ruche'Zara"] = {
25833,
},
["Boucle 2 Grouillant de la Ruche'Zara"] = {
25834,
},
["Boucle 3 Grouillant de la Ruche'Zara"] = {
25835,
},
["Soins de masse"] = {
25839,
},
["Disparition des grouillants"] = {
25842,
},
["Création du Rapport de reconnaissance de la Ruche'Zora"] = {
25843,
},
["Essaim de grouillants de la Ruche'Zara"] = {
25844,
},
["Création du Rapport de reconnaissance de la Ruche'Ashi"] = {
25845,
},
["Eranikus Night Elf DND"] = {
25846,
},
["Création du Rapport de reconnaissance de la Ruche'Regal"] = {
25847,
},
["Test Enemy Crit Bonus - 10%"] = {
25848,
},
["Vider la chope de fête"] = {
25850,
},
["Création d'une Chope de fête remplie"] = {
25854,
25856,
},
["Call Scepter DND"] = {
25861,
},
["Copie d'Invocation d'un Serviteur squelettique"] = {
25862,
},
["Invocation d'un char d'assaut qiraji noir"] = {
25863,
26655,
31700,
},
["Va vider la chope de fête"] = {
25864,
},
["Invocation d'un globule de Viscidus"] = {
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
["Invocation de globules de Viscidus"] = {
25885,
},
["Viscidus rétrécit"] = {
25893,
27934,
},
["Viscidus grandit"] = {
25897,
},
["Dégâts des armes 04"] = {
25901,
},
["Téléportation Viscidus"] = {
25904,
},
["Auto Invis"] = {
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
["Faiblesse givre Viscidus"] = {
25926,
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
["Déclencheur explosion Viscidus"] = {
25938,
},
["Engouement"] = {
25947,
},
["Effet de la poudre de renne"] = {
25952,
},
["Jugement amélioré"] = {
25956,
},
["Pénétration des sorts augmentée de 3"] = {
25975,
},
["Toxine"] = {
1310703,
1329328,
},
["Faction Progéniture de Nozdormu +1000"] = {
25992,
},
["Membrane de Viscidus"] = {
25994,
},
["Visuel Boule de neige Test"] = {
25995,
},
["Visuel durée Boule de neige"] = {
25996,
},
["Appel Gardien vekniss"] = {
25998,
},
["Nuage de boules de neige"] = {
26000,
},
["Réputation - Boss Temple Ahn'Qiraj"] = {
26001,
},
["Déclencheur suicide Viscidus"] = {
26003,
},
["Gui"] = {
26218,
},
["Réaction gui"] = {
26005,
},
["Rotation 360"] = {
26009,
},
["Yéti mécanique paisible"] = {
26011,
26012,
},
["Dans le champ de bataille"] = {
26014,
},
["Champ de bataille terminé"] = {
26015,
},
["Poursuite de la justice"] = {
26022,
},
["Viscidus ralenti"] = {
26034,
},
["Fêtez les bons moments !"] = {
26035,
},
["Viscidus ralenti davantage"] = {
26036,
},
["Invocation d'un bonhomme de neige"] = {
26045,
26468,
},
["Apparition de monticules de terre"] = {
26057,
},
["Invocation de monticules d'Ouro"] = {
26058,
},
["Invocation de scarabées d'Ouro"] = {
26060,
},
["Invocation d'Ouro"] = {
26061,
26642,
},
["Lancer Naissance"] = {
26062,
},
["Visuel de Submerger Ouro"] = {
26063,
},
["Carapace bouclier"] = {
26064,
26065,
},
["Esprit des fêtes"] = {
1315217,
1315218,
},
["Réglage des points de vie d'Ouro"] = {
26075,
},
["Sauvegarder les points de vie d'Ouro"] = {
26076,
},
["Grondeterre"] = {
26094,
26189,
26190,
1264456,
},
["Patron : Sac en gangrétoffe du Magma"] = {
26091,
},
["Monticule de terre (passif)"] = {
26092,
458390,
},
[" Sac en gangrétoffe"] = {
26095,
},
["Jandice Drops Journal DND"] = {
26096,
},
["Rupture du sol"] = {
26100,
26101,
26139,
412528,
},
["Balayer"] = {
26103,
},
["Déclencheur de Submerger Ouro"] = {
26104,
},
["Regard furieux"] = {
26105,
},
["Bonus à la Renaissance de la genèse"] = {
26106,
},
["Bonus aux coups de grâce des Symboles de vie interminable"] = {
26107,
},
["Bonus au Cri du Conquérant"] = {
26109,
},
["Bonus au Coup de tonnerre du Conquérant"] = {
26110,
},
["Bonus à l'Interception de la Tenue de combat de force inflexible"] = {
26111,
},
["Bonus à l'Evasion de dispensateur de mort"] = {
26112,
},
["Bonus à l'Eviscération de dispensateur de mort"] = {
26113,
},
["Bonus à la technique Débiter des Emblèmes des ombres voilées"] = {
26114,
},
["Cogneur dormant"] = {
26115,
},
["Bonus à l'Immolation d'implorateur funeste"] = {
26116,
},
["Bonus de l'Ensemble des noms inexprimés (pour le familier)"] = {
26118,
},
["Copie d'Augmente les dégâts de Nature de 50"] = {
26120,
},
["Bonus à la Salve de Guérison d'implorateur de tempête"] = {
26122,
},
["Bonus à la Chaîne d'éclairs du Don de la tempête imminente"] = {
26123,
},
["Réputation auprès de la Horde"] = {
26125,
},
["Réputation auprès de l'Alliance"] = {
26126,
},
["Bonus au Blizzard de l'Enigme"] = {
26127,
},
["Bonus à la résistance de l'Enigme"] = {
26128,
},
["Invocation de base de ver des sables"] = {
26133,
31768,
},
["Rotation -360"] = {
26136,
},
["Déclencheur rotation"] = {
26137,
},
["Invocation d'un tentacule crochu"] = {
26140,
},
["Invocation d'un tentacule oculaire"] = {
26144,
26145,
26146,
26147,
26148,
26149,
26150,
26151,
1214789,
},
["Invocation de tentacules oculaires"] = {
26152,
26769,
370187,
370188,
370189,
371047,
},
["Augmente les soins de 90"] = {
26154,
},
["Carapace de C'Thun"] = {
26156,
},
["Fabulovolt PX-238 Hiver"] = {
26157,
26272,
26273,
26274,
},
["Réputation auprès de Gnomeregan"] = {
26159,
},
["Réputation auprès de Forgefer"] = {
26160,
},
["Réputation auprès de Hurlevent"] = {
26161,
},
["Réputation auprès d'Orgrimmar"] = {
26162,
},
["Réputation auprès des Darkspear"] = {
26163,
},
["Réputation auprès de Fossoyeuse"] = {
26164,
},
["Réputation auprès de Thunderbluff"] = {
26165,
},
["Choc colossal"] = {
26167,
},
["Bonus aux soins de l'Oracle"] = {
26169,
},
["Durée de Rénovation augmentée"] = {
26171,
},
["Bonus au Mot de l'ombre : Douleur de Sagesse infinie"] = {
26172,
},
["Bonus au Tir des Arcanes du Frappeur"] = {
26173,
},
["Bonus au Tir rapide du Frappeur"] = {
26174,
},
["Pénétration des sorts augmentée de 10"] = {
26175,
},
["Bonus du sentier invisible (pour le familier)"] = {
26176,
},
["Fouir"] = {
26182,
26183,
},
["Téléportation de Tentacule crochu géant"] = {
26191,
371286,
},
["Déguisement de Noël du Sombre Maître Gandling"] = {
26199,
},
["Sombre Maître Gandling de Noël"] = {
26200,
},
["Pénétration des sorts 150 Résistance au Feu"] = {
26203,
},
["Pénétration des sorts 150 Résistance au Givre"] = {
26204,
},
["Déclencheur téléportation Tentacule crochu géant"] = {
26205,
},
["Création de gui"] = {
26206,
},
["Création de houx frais"] = {
26207,
},
["Maître canonnier Willey de Noël"] = {
26209,
},
["Prince Tortheldrin de Noël"] = {
26210,
},
["Empereur Dagran Thaurissan de Noël"] = {
26212,
},
["Invocation de tentacules crochus géants"] = {
26213,
26216,
26217,
},
["Chef de guerre Rend Blackhand de Noël"] = {
26214,
},
["Maître de guerre Voone de Noël"] = {
26215,
},
["Sortir de l'estomac"] = {
26221,
26224,
26230,
},
["Augmente les soins de 121"] = {
26228,
},
["Goraluk Anvilcrack de Noël"] = {
26231,
},
["Transformation de C'Thun -> Phase 2"] = {
26232,
},
["Visuel de Submerger"] = {
26234,
28819,
},
["Cthun Vulnérable"] = {
26235,
},
["Invocation de tentacules buccaux"] = {
26236,
26237,
},
["Fêtard de l'Hiver - Humain"] = {
26239,
},
["Fêtarde de l'Hiver - Humaine"] = {
26240,
},
["Fêtard de l'Hiver - Nain"] = {
26241,
},
["Fêtarde de l'Hiver - Naine"] = {
26242,
},
["Fêtarde de l'Hiver - Gobeline"] = {
26243,
},
["Fêtard de l'Hiver - Gobelin"] = {
26244,
},
["Fêtarde de l'Hiver - Elfe de la nuit"] = {
26245,
},
["Fêtard de l'Hiver - Elfe de la nuit"] = {
26246,
},
["Fêtarde de l'Hiver - Orque"] = {
26247,
},
["Fêtard de l'Hiver - Orc"] = {
26248,
},
["Fêtarde de l'Hiver - Taurène"] = {
26249,
},
["Fêtard de l'Hiver - Tauren"] = {
26250,
},
["Fêtarde de l'Hiver - Trollesse"] = {
26251,
},
["Fêtard de l'Hiver - Troll"] = {
26252,
},
["Fêtarde de l'Hiver - Morte-vivante"] = {
26253,
},
["Fêtard de l'Hiver - Mort-vivant"] = {
26254,
},
["Vérifier Réinitialisation"] = {
26255,
26256,
26257,
},
["Auto-disparition"] = {
26268,
26270,
467762,
1231902,
1237638,
},
["Impact sol rocailleux"] = {
26271,
},
["Fabulovolt PX-238 Hiver PIEGE"] = {
26275,
},
["Tir Fusilier Tauren"] = {
26282,
},
["Pénétration des sorts augmentée de 5"] = {
26283,
},
["Déclencheur Invocation Ouro"] = {
26284,
},
["Déclencheur Téléportation Ouro"] = {
26285,
},
["Invocation d'une base rocheuse"] = {
26287,
},
["Comète de chapelet, BLEUE - N"] = {
26300,
},
["Comète de chapelet, BLEUE - BAS"] = {
26301,
},
["Comète de chapelet, BLEUE - SE"] = {
26302,
},
["Comète de chapelet, BLEUE - SO"] = {
26303,
},
["Comète de chapelet, ROUGE - BAS"] = {
26305,
},
["Comète de chapelet, ROUGE - N"] = {
26306,
},
["Comète de chapelet, ROUGE - SE"] = {
26307,
},
["Comète de chapelet, ROUGE - SO"] = {
26308,
},
["Comète de chapelet, VERTE - BAS"] = {
26309,
},
["Comète de chapelet, VERTE - N"] = {
26310,
},
["Comète de chapelet, VERTE - SE"] = {
26311,
},
["Comète de chapelet, VERTE - SO"] = {
26312,
},
["Comète de chapelet, VIOLETTE - BAS"] = {
26313,
},
["Comète de chapelet, VIOLETTE - N"] = {
26314,
},
["Comète de chapelet, VIOLETTE - SE"] = {
26315,
},
["Comète de chapelet, VIOLETTE - SO"] = {
26316,
},
["Comète de chapelet, BLANCHE - BAS"] = {
26317,
},
["Comète de chapelet, BLANCHE - N"] = {
26318,
},
["Comète de chapelet, BLANCHE - SE"] = {
26319,
26508,
},
["Comète de chapelet, BLANCHE - SO"] = {
26320,
26509,
},
["Comète de chapelet, JAUNE - BAS"] = {
26321,
},
["Comète de chapelet, JAUNE - N"] = {
26322,
},
["Comète de chapelet, JAUNE - SE"] = {
26323,
},
["Comète de chapelet, JAUNE - SO"] = {
26324,
},
["Invocation d'un tentacule buccal"] = {
26332,
},
["Rage de Saurfang"] = {
26339,
26341,
},
["Disparition Elite kaldorei"] = {
26340,
},
["Evénement de Rajaxx - Bonus Faction cénarienne"] = {
26342,
},
["Comète, BLEUE"] = {
26344,
},
["Comète, VERTE"] = {
26345,
},
["Comète, VIOLETTE"] = {
26346,
},
["Comète, ROUGE"] = {
26347,
},
["Comète, BLANCHE"] = {
26348,
},
["Comète, JAUNE"] = {
26349,
},
["Comète, BLEUE GRANDE"] = {
26351,
},
["Comète, VERTE GRANDE"] = {
26352,
},
["Comète, VIOLETTE GRANDE"] = {
26353,
},
["Comète, ROUGE GRANDE"] = {
26354,
},
["Comète, BLANCHE GRANDE"] = {
26355,
},
["Comète, JAUNE GRANDE"] = {
26356,
},
["Comète de chapelet, BLEUE - HAUT"] = {
26357,
},
["Comète de chapelet, VERTE - HAUT"] = {
26358,
},
["Comète de chapelet, VIOLETTE - HAUT"] = {
26359,
},
["Comète de chapelet, ROUGE - HAUT"] = {
26360,
},
["Comète de chapelet, BLANCHE - HAUT"] = {
26361,
26510,
},
["Comète de chapelet, JAUNE - HAUT"] = {
26362,
},
["EffacerTout (Autres)"] = {
26368,
},
["Chandelle d'Elune"] = {
26622,
26623,
26624,
26625,
26636,
26649,
},
["Création d'une Invitation à la Fête lunaire"] = {
26375,
},
["Combo PROC Test"] = {
26376,
},
["Mon petit PROC"] = {
26377,
},
["Cri perçant"] = {
26379,
},
["Messager elfe de la nuit"] = {
26383,
},
["Marchand de la fête lunaire elfe de la nuit"] = {
26384,
},
["Copie de Bonbon de la Sanssaint"] = {
26387,
},
["Lumière lunaire de Présage"] = {
26392,
},
["Bénédiction d'Elune"] = {
26393,
},
["Bénédiction d'Elune (bénéfice de la quête)"] = {
26394,
},
["Invocation de portail état au sol"] = {
26396,
371119,
371121,
1214686,
},
["Invocation de tentacules crochus"] = {
26397,
26398,
},
["Disparition des Tentacules"] = {
26399,
},
["Disparition Tent Port"] = {
26404,
},
["Augmente les dégâts de Feu de 57"] = {
26405,
},
["Disparition des frelons de la Ruche'Zara"] = {
26447,
},
["Augmente les soins de 143"] = {
26461,
},
["Bonne fortune de la Fête !"] = {
26462,
},
["Bouclier mercurien"] = {
26464,
26465,
29286,
1213210,
1213211,
1213221,
},
["Erreur de port de la Fête de la lune"] = {
26471,
},
["Invocation de portail géant état au sol"] = {
26477,
371123,
},
["Clairvoyance des Qiraji"] = {
26481,
},
["Comète de chapelet, BLEUE GRANDE - BAS"] = {
26483,
26487,
},
["Comète de chapelet, BLEUE GRANDE - N"] = {
26484,
},
["Comète de chapelet, BLEUE GRANDE - SE"] = {
26485,
},
["Comète de chapelet, BLEUE GRANDE - SO"] = {
26486,
},
["Entrée dans le champ de bataille"] = {
26489,
},
["Comète de chapelet, VERTE GRANDE - BAS"] = {
26491,
},
["Comète de chapelet, VERTE GRANDE - N"] = {
26492,
},
["Comète de chapelet, VERTE GRANDE - SE"] = {
26493,
},
["Comète de chapelet, VERTE GRANDE - SO"] = {
26494,
},
["Comète de chapelet, VERTE GRANDE - HAUT"] = {
26495,
},
["Comète de chapelet, VIOLETTE GRANDE - BAS"] = {
26496,
},
["Comète de chapelet, VIOLETTE GRANDE - N"] = {
26497,
},
["Comète de chapelet, VIOLETTE GRANDE - SE"] = {
26498,
},
["Comète de chapelet, VIOLETTE GRANDE - SO"] = {
26499,
},
["Comète de chapelet, VIOLETTE GRANDE - HAUT"] = {
26500,
},
["Comète de chapelet, ROUGE GRANDE - BAS"] = {
26501,
},
["Comète de chapelet, ROUGE GRANDE - N"] = {
26502,
},
["Comète de chapelet, ROUGE GRANDE - SE"] = {
26503,
},
["Comète de chapelet, ROUGE GRANDE - SO"] = {
26504,
},
["Comète de chapelet, ROUGE GRANDE - HAUT"] = {
26505,
},
["Comète de chapelet, BLANCHE GRANDE - BAS"] = {
26506,
},
["Comète de chapelet, BLANCHE GRANDE - N"] = {
26507,
},
["Comète de chapelet, JAUNE GRANDE - BAS"] = {
26511,
},
["Comète de chapelet, JAUNE GRANDE - N"] = {
26512,
},
["Comète de chapelet, JAUNE GRANDE - SE"] = {
26513,
},
["Comète de chapelet, JAUNE GRANDE - SO"] = {
26514,
},
["Comète de chapelet, JAUNE GRANDE - HAUT"] = {
26515,
},
["Emissaire de la fête lunaire elfe de la nuit"] = {
26520,
},
["Bonne fortune lunaire"] = {
26522,
},
["Evénément de Rajaxx - Bonus Faction cénarienne"] = {
26523,
},
["Invocation d'un renne"] = {
26528,
26530,
},
["Copie d'Invocation d'un bonhomme de neige"] = {
26531,
},
["Invocation d'un assistant"] = {
26533,
26534,
},
["Invocation d'une assistante"] = {
26536,
26537,
},
["Invocation d'une larve de la Ruche'Zara"] = {
26538,
26539,
},
["Présage, auto-mutilation"] = {
26544,
},
["Annuler"] = {
26787,
},
["Invocation du déclencheur de Viscidus"] = {
26564,
},
["Mort du Prophète Skeram"] = {
26570,
},
["Disparition d'une Gelée toxique"] = {
26585,
},
["Annulation d'Accomplissement véritable"] = {
26589,
},
["Téléportation de l'image"] = {
26591,
},
["Disparition de la base"] = {
26594,
},
["Effet d'insensibilité : Provocation & Attaque-moi"] = {
26602,
},
["Initialisation du jumeau"] = {
26603,
},
["Invisibilité hallucinatoire"] = {
26604,
},
["Disparition des Globules"] = {
26608,
},
["Frappe déséquilibrante"] = {
26613,
462584,
},
["Invocation d'un monticule d'Ouro"] = {
26617,
},
["Disparition des vers"] = {
26618,
},
["Invocation de scarabées d'Ouro (périodique)"] = {
26619,
},
["Zone de brûlure de mana"] = {
26626,
},
["Suicide des jumeaux"] = {
26628,
},
["Apparition de Jeunes Vekniss"] = {
26630,
26631,
26632,
},
["Vitesse du globule"] = {
26633,
26634,
},
["Visuel de téléportation des jumeaux"] = {
26638,
},
["Réinitialisation de mort instantanée"] = {
26644,
},
["Effet du Déclencheur de l'œuf de Buru"] = {
26646,
},
["Effet de Téléportation hors estomac"] = {
26648,
},
["Copie de Frappe mortelle"] = {
26652,
},
["Copie d'Attaques circulaires"] = {
26653,
},
["Menace"] = {
26658,
1287360,
27674,
403828,
442226,
442233,
1219475,
1238678,
},
["Valentin"] = {
26663,
26923,
26924,
27541,
27547,
27548,
27549,
27550,
},
["La puissance de l'amour"] = {
26664,
},
["Recevoir Objet aimé"] = {
26665,
},
["Bouclier Dégâts 2"] = {
26666,
},
["dmg8"] = {
26667,
27254,
},
["Création de Coeur en sucre"] = {
26668,
26670,
26671,
26672,
26673,
26674,
26675,
26676,
},
["Adoré(e)"] = {
26680,
},
["Get Gosssip, Test"] = {
26683,
},
["Obtention du texte de conversation, masculin"] = {
26684,
},
["Obtention du texte de conversation, féminin"] = {
26685,
},
["Augmente les soins de 110"] = {
26690,
},
["Augmente les dégâts du feu de 59"] = {
26694,
},
["Augmente les dégâts du feu de 60"] = {
26695,
},
["Augmente les dégâts du feu de 61"] = {
26696,
},
["Augmente les dégâts du feu de 63"] = {
26697,
},
["Augmente les dégâts du feu de 64"] = {
26698,
},
["Augmente les dégâts du feu de 66"] = {
26699,
},
["Augmente les dégâts du feu de 67"] = {
26700,
},
["Augmente les dégâts du feu de 69"] = {
26701,
},
["Augmente les dégâts du feu de 70"] = {
26702,
},
["Augmente les dégâts du feu de 72"] = {
26703,
},
["Augmente les dégâts des arcanes de 56"] = {
26704,
},
["Augmente les dégâts des arcanes de 57"] = {
26705,
},
["Augmente les dégâts des arcanes de 59"] = {
26706,
},
["Augmente les dégâts des arcanes de 60"] = {
26707,
},
["Augmente les dégâts des arcanes de 61"] = {
26708,
},
["Augmente les dégâts des arcanes de 63"] = {
26709,
},
["Augmente les dégâts des arcanes de 64"] = {
26710,
},
["Augmente les dégâts des arcanes de 66"] = {
26711,
},
["Augmente les dégâts des arcanes de 67"] = {
26712,
},
["Augmente les dégâts des arcanes de 69"] = {
26713,
},
["Augmente les dégâts des arcanes de 70"] = {
26714,
},
["Augmente les dégâts des arcanes de 72"] = {
26715,
},
["Augmente les dégâts de l'ombre de 56"] = {
26728,
},
["Augmente les dégâts de l'ombre de 57"] = {
26729,
},
["Augmente les dégâts de l'ombre de 59"] = {
26730,
},
["Augmente les dégâts d'Ombre de 60"] = {
26731,
},
["Augmente les dégâts d'Ombre de 61"] = {
26732,
},
["Augmente les dégâts d'Ombre de 63"] = {
26733,
},
["Augmente les dégâts d'Ombre de 66"] = {
26734,
},
["Augmente les dégâts d'Ombre de 67"] = {
26735,
},
["Augmente les dégâts d'Ombre de 70"] = {
26736,
},
["Augmente les dégâts d'Ombre de 72"] = {
26737,
},
["Invocation de tentacules oculaires géants"] = {
26766,
26767,
26768,
},
["Détection d'Amore"] = {
26802,
},
["Augmente les soins de 187"] = {
26814,
},
["Invocation du Déclencheur enCombat"] = {
26837,
},
["Disparition du Déclencheur enCombat"] = {
26838,
348250,
},
["Amoureux"] = {
26869,
},
["Amorous Timer, Standard Test"] = {
26870,
},
["Supprimer Amoureux"] = {
26879,
},
["Haine à 75%"] = {
26886,
},
["Coeur brisé"] = {
26898,
},
["Recevoir Objet de quête, commun, Darnassus"] = {
26901,
27519,
},
["Annuler Coeur brisé"] = {
26921,
},
["Invocation d'un bébé panda"] = {
26972,
},
["Créer le cadeau de la BlizzCon (Euro)"] = {
26973,
},
["Créer le cadeau pour l'invitation (Corée)"] = {
26974,
},
["Annuler Peste progressive"] = {
27027,
},
["Sword Specialization (OLD)"] = {
27035,
},
["Points de vie maximum du familier augmentés +3%"] = {
27039,
},
["Coups critiques du familier augmentés +2%"] = {
27042,
},
["Test Diamant noir"] = {
27057,
},
["Test Black Diamond AGAIN"] = {
27058,
},
["Test Black Diamond Debug"] = {
27059,
},
["Profanation"] = {
1277364,
1277367,
1277417,
1277418,
1277430,
1277431,
},
["QADebug Instant Cast"] = {
27204,
},
["Dégâts du familier augmentés +3%"] = {
27205,
},
["Armure du familier augmentée +10%"] = {
27208,
},
["Recevoir Récompense ET Objet de quête, Garde de Hurlevent"] = {
27242,
},
["Recevoir Récompense ET Objet de quête, Garde de Forgefer"] = {
27244,
},
["Recevoir Récompense ET Objet de quête, Garde de Darnassus"] = {
27245,
},
["Recevoir Récompense ET Objet de quête, Garde de Fossoyeuse"] = {
27246,
},
["Recevoir Récompense ET Objet de quête, Garde d'Orgrimmar"] = {
27247,
},
["Recevoir Récompense ET Objet de quête, Garde de Thunder Bluff"] = {
27248,
},
["Invocation d'un assassin spectral"] = {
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
["Siphon d'énergie"] = {
27287,
27288,
27289,
},
["Invocation de bâton magique"] = {
27291,
},
["Fermeté du guerrier"] = {
450589,
},
["Alambic ectoplasmique"] = {
27420,
},
["Copie d'Invocation d'un robot de fête"] = {
27429,
},
["Colère du croisé"] = {
27498,
},
["Recevoir Récompense ET Objet de quête, commun, Forgefer"] = {
27503,
},
["Recevoir Objet de quête, Garde de Darnassus"] = {
27504,
},
["Recevoir Récompense ET Objet de quête, commun, Orgrimmar"] = {
27505,
},
["Recevoir Objet de quête, Garde de Forgefer"] = {
27506,
},
["Recevoir Objet de quête, Garde d'Orgrimmar"] = {
27507,
},
["Recevoir Récompense ET Objet de quête, commun, Hurlevent"] = {
27509,
},
["Recevoir Objet de quête, Garde de Hurlevent"] = {
27510,
},
["Recevoir Récompense ET Objet de quête, commun, Thunder Bluff"] = {
27511,
},
["Recevoir Récompense ET Objet de quête, commun, Fossoyeuse"] = {
27512,
},
["Recevoir Objet de quête, garde de Thunder Bluff"] = {
27513,
},
["Recevoir Objet de quête, Garde de Fossoyeuse"] = {
27515,
},
["Pénétration des sorts augmentée de 2"] = {
27516,
},
["Recevoir Objet de quête, commun, Forgefer"] = {
27520,
},
["Copie de l'Aura du dragon bleu"] = {
27521,
},
["Recevoir Objet de quête, commun, Orgrimmar"] = {
27523,
},
["Recevoir Objet de quête, commun, Thunder Bluff"] = {
27524,
},
["Recevoir Objet de quête, commun, Hurlevent"] = {
27525,
},
["Recevoir Objet de quête, commun, Fossoyeuse"] = {
27529,
},
["Créer nouvelle Amulette du seigneur Valthalak"] = {
27537,
},
["Créer nouveau Morceau supérieur de l'amulette du seigneur Valthalak"] = {
27542,
},
["Créer nouveau Morceau gauche de l'amulette du seigneur Valthalak"] = {
27544,
},
["Forme de dragon féérique"] = {
27546,
},
["Flèche de Cupidon"] = {
27552,
},
["Créer nouveau Brasero de signal d'Isalien"] = {
27558,
},
["Créer nouveau Brasero de signal de Mor Grayhoof"] = {
27560,
},
["Créer nouveau Brasero de signal de Kormok"] = {
27562,
},
["Créer nouveau Brasero de signal de Jarien & Sotho"] = {
27563,
},
["Créer nouveau Brasero de signal du seigneur Valthalak"] = {
27566,
},
["Effet de Couverture de pique-nique"] = {
27568,
},
["Pluie de fleurs"] = {
27569,
},
["Transi(e) d'amour"] = {
27572,
},
["Pique-nique somptueux"] = {
27573,
},
["Canal de Pique-nique somptueux"] = {
27575,
},
["Poison du souvenir de Dirk"] = {
27582,
},
["Dirk's Rememberin' Poison Effect DND"] = {
27583,
},
["Téléportation : IF/UC"] = {
27600,
27601,
},
["Ensemble donjon 2.0 Fantômes"] = {
27614,
},
["Lâcher une obsidienne"] = {
27627,
27628,
27629,
27630,
27631,
},
["Copie d'Augmenter la réputation"] = {
27642,
},
["Invocation de l'esprit de Jarien"] = {
27643,
},
["Invocation de l'esprit de Sothos"] = {
27644,
},
["Invocation de Jarien/Sothos Boîte Vainqueur"] = {
27645,
},
["Effet du Rituel Couverture de pique-nique"] = {
27651,
},
["Love is in the Air Test"] = {
27654,
},
["Vérifier fin, Saint-Valentin"] = {
27657,
},
["Fête - Saint-Valentin,  cadeau donné"] = {
27663,
},
["Lancer la technique secrète"] = {
27672,
},
["Technique du cœur explosé par le gros doigt à cinq points"] = {
27673,
},
["Explosion du cœur"] = {
27676,
},
["Réévaluation des cibles"] = {
27678,
},
["Téléportation à Razelikh (GROUPE)"] = {
27686,
27694,
},
["Copie de Création d'un Sac de pain artisanal de Hurlevent"] = {
27705,
},
["Copie de Création d'une Caisse de bière artisanale de Forgefer"] = {
27707,
},
["Patron : Sac enchanté en étoffe runique"] = {
27727,
},
["Tenue de bataille Tisse-fer"] = {
27733,
},
["De l'amour dans l'air"] = {
27741,
},
["Décompte Amoureux, standard"] = {
27742,
},
["Propulseur nitreux"] = {
27746,
},
["Char à vapeur passif"] = {
27747,
},
["Mana 100"] = {
27748,
},
["Initialisation du char"] = {
27749,
},
["Création d'un Alambic ectoplasmique"] = {
27752,
},
["Création de Révélateur de fantômes extradimensionnel"] = {
27754,
},
["Création d'une Bannière de provocation"] = {
27755,
},
["Création d'une Bannière de provocation incomplète"] = {
27756,
},
["Copie de Choc martial"] = {
27757,
},
["Générateur de bouclier"] = {
27759,
},
["Libram"] = {
27762,
},
["Totem"] = {
27763,
},
["Fétiche"] = {
27764,
},
["Chariotte endommagée"] = {
27771,
},
["Ysida libérée - Réputation auprès de l'Aube d'argent"] = {
27773,
},
["La tempête furieuse"] = {
27774,
449935,
},
["Montée de mana"] = {
27776,
},
["Bonté de la nature"] = {
27781,
},
["Dynamiser (Armure chasseur)"] = {
27785,
},
["Dynamiser (Armure voleur)"] = {
27787,
},
["Allonge du Sacré"] = {
27789,
},
["Sam's Test Spell #2"] = {
27802,
},
["Rétablissement béni"] = {
27811,
},
["Trait de Vide"] = {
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
["Marque de l'ombre"] = {
27825,
},
["Plans : Lame feuille-de-saule"] = {
27834,
},
["Agilité +25"] = {
27836,
},
["Etreinte vampirique améliorée"] = {
27839,
},
["[PH] Cystal Bazooka"] = {
27849,
},
["[PH] Kill Summoner Buff"] = {
27852,
},
["L'ultimatum du baron"] = {
27861,
27863,
27864,
27865,
},
["Heurtoir du Vomisseur de bile"] = {
27862,
},
["Invocation de bestioles de la nécropole"] = {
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
["Invocation d'une jeune recrue"] = {
27884,
28007,
},
["Déranger piège serviteur, petit"] = {
27885,
},
["Déranger piège serviteur, arc-boutant"] = {
27886,
},
["Générateur de serviteur, petit"] = {
27887,
},
["Générateur de serviteur, Arc-boutant"] = {
27888,
},
["Apparition de Vase bilieuse"] = {
27889,
},
["Vers ancrage 1"] = {
27892,
27928,
27935,
},
["Vers ancrage 2"] = {
27893,
27929,
27936,
},
["Tuer Invocateur, qui Invoquera Boss"] = {
27894,
},
["Création cadavre Cristal"] = {
27895,
},
["Choix pile de crânes aléatoire"] = {
27896,
27930,
27938,
},
["Protection contre les sorts"] = {
27900,
1215625,
},
["Ancrage vers Crânes"] = {
27915,
27931,
27937,
},
["Invocation d'une jeune recrue spectrale"] = {
27921,
},
["Invocation d'un chevalier monté"] = {
27932,
28010,
28011,
},
["Traqueur invisible"] = {
27933,
},
["Invocation de Rivendare spectral"] = {
27939,
},
[""] = {
36562,
},
["Trajet aérien"] = {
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
["Occultation arcanique"] = {
28006,
},
["Invocation d'un chevalier"] = {
28008,
28009,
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
["Téléportation Gauche"] = {
28025,
},
["Téléportation Droite"] = {
28026,
},
["Zapper Cristal, Invocation du zappeur"] = {
28031,
},
["Zapper Cristal"] = {
28032,
},
["Aggro tous dans le champ de vision"] = {
28033,
},
["Agressivité envers tous ceux dans le champ de vision"] = {
28034,
},
["Réinitialisation de l'événement Gothik"] = {
28035,
},
["Dégâts Cristal"] = {
28041,
},
["Piège arc-boutant"] = {
28054,
},
["Zapper Cristal cadavre"] = {
28056,
},
["Canal de l'arc-boutant"] = {
28078,
},
["Coffre de la faucheuse d'os"] = {
28081,
},
["BRD Kill Credit Trigger"] = {
28082,
},
["BRD Kill Credit Effect"] = {
28083,
},
["Rompre le canal"] = {
28087,
},
["Brassard de la faucheuse d'os"] = {
28088,
},
["Décompte Générateur de serviteur"] = {
28090,
},
["Disparition, auto"] = {
28091,
},
["Invocation d'un contrôleur du Fléau"] = {
28092,
},
["Décompte contrôleur"] = {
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
["Tesla de Stalagg passif"] = {
28097,
},
["Effet Tesla de Stalagg"] = {
28098,
},
["Cuirasse de la faucheuse d'os"] = {
28107,
},
["Tesla de Feugen passif"] = {
28109,
},
["Effet Tesla de Feugen"] = {
28110,
},
["Score de blocage 21"] = {
28112,
},
["Marque de Didier"] = {
28114,
28115,
},
["Disparition du cadavre de Jarien"] = {
28116,
},
["Disparition du cadavre de Sothos"] = {
28117,
},
["Armure JcJ Critique augmenté 1"] = {
28118,
},
["Particules spirituelles (violettes)"] = {
28126,
},
["Enregistrement"] = {
28129,
},
["Création d'un Bouclier d'invocateur"] = {
28132,
},
["Vague de puissance"] = {
28134,
415105,
415712,
440285,
468526,
},
["Initialisation de Feugen"] = {
28138,
},
["Effet passif de Stalagg"] = {
28139,
},
["Effet portail : Karazhan"] = {
28147,
},
["Copie de Augmente les soins de 187"] = {
28150,
},
["Augmente les soins de 280"] = {
28151,
},
["Augmente les soins de 300"] = {
28152,
},
["Atiesh prêtre dégâts/soins"] = {
28155,
},
["Point d'apparition de Thadius"] = {
28160,
},
["Injection mutante"] = {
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
["Copie de Donner Bracelet d'amitié"] = {
28180,
},
["Supprimer l'ultimatum du baron"] = {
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
["Effet de mutation"] = {
28190,
},
["Créer un piège de séide : Goule/Squelette"] = {
28194,
},
["Créer un piège de séide : Fantôme/Goule"] = {
28195,
},
["Créer un piège de séide : Fantôme/Squelette"] = {
28196,
},
["Type de camp : Fantôme/Squelette"] = {
28197,
},
["Type de camp : Fantôme/Goule"] = {
28198,
},
["Type de camp : Goule/Squelette"] = {
28199,
},
["Ascendance"] = {
28204,
},
["Choix du type de camp"] = {
28201,
},
["Trouver type de camp"] = {
28203,
},
["Gants glaciaires"] = {
1223764,
},
["Explosion mutagène"] = {
28206,
},
["Gilet glaciaire"] = {
1223760,
},
["Cape glaciaire"] = {
1223762,
},
["Poignets glaciaires"] = {
1223766,
},
["Invocation d'un croq'zombie"] = {
28216,
28217,
},
["Invocation d'une gelée polluée"] = {
28218,
},
["Tunique polaire"] = {
1223780,
},
["Gants polaires"] = {
1223782,
},
["Brassards polaires"] = {
1223784,
},
["Cuirasse glacécaille"] = {
1223774,
},
["Gantelets glacécaille"] = {
28258,
1223776,
},
["Brassards glacécaille"] = {
1223778,
},
["AE Charme"] = {
28225,
},
["(DND) Summon Crystal Minion, finder"] = {
28227,
},
["Point d'apparition des séides"] = {
28234,
},
["Recherche de croq'zombie"] = {
28235,
28236,
28238,
28239,
28404,
},
["Immunité : Métamorphose/Peur/"] = {
28237,
},
["Cuirasse plaie-de-glace"] = {
28251,
1223787,
},
["Gantelets plaie-de-glace"] = {
1223789,
},
["Brassards plaie-de-glace"] = {
1223791,
},
["Plans : Cuirasse plaie-de-glace"] = {
28245,
},
["Tuer Invocateur, Invoquer Boss"] = {
28250,
},
[" Brassards plaie-de-glace"] = {
28252,
1223792,
},
[" Gantelets plaie-de-glace"] = {
28253,
1223790,
},
[" Tunique polaire"] = {
28254,
1223781,
},
[" Gants polaires"] = {
28255,
1223783,
},
[" Brassards polaires"] = {
28256,
1223785,
},
[" Cuirasse glacécaille"] = {
28257,
1223775,
},
[" Brassards glacécaille"] = {
28259,
1223779,
},
[" Gilet glaciaire"] = {
28260,
1223761,
},
[" Gants glaciaires"] = {
28261,
1223765,
},
[" Poignets glaciaires"] = {
28262,
1223767,
},
[" Cape glaciaire"] = {
28263,
1223763,
},
["Rayon tracteur"] = {
28266,
},
["Cercle ouvert"] = {
28278,
},
["Bombardement de gelée"] = {
28280,
},
["Communication Camp-Relais"] = {
28281,
},
[" Métamorphose : cochon"] = {
28285,
},
["Create Handbook DND"] = {
28287,
},
["Secrets d'Omarion"] = {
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
["Décompte Générateur de serviteur, Inhabituel"] = {
28292,
},
["Totem de foudre"] = {
28298,
},
["Pré-charge Frappe haineuse"] = {
28307,
},
["Frappe haineuse"] = {
28308,
460373,
460374,
1325876,
},
["Toucher du Bouteflammes"] = {
28314,
},
["Tent Prot (DND)"] = {
28316,
},
["Copie de Tir"] = {
28317,
},
["Création d'une Marque de l'Aube inférieure"] = {
28319,
},
["Création d'une Marque de l'Aube"] = {
28320,
},
["Création d'une Marque de l'Aube supérieure"] = {
28321,
},
["Score de blocage 32"] = {
28325,
},
["Communication Relais-Camp"] = {
28326,
},
["Copie de score de blocage 24"] = {
28331,
},
["Pré-charge de Tourbillon"] = {
28333,
},
["Coup glorieux"] = {
28336,
},
["Attraction magnétique"] = {
28337,
28338,
28339,
},
["Création de Cristal"] = {
28344,
},
["Déclencheur Communication"] = {
28345,
},
["Décompte Communication, camp"] = {
28346,
},
["Siphon dimensionnel"] = {
28348,
},
["Disparition, autre"] = {
28349,
},
["Communication Camp-Relais, Mort"] = {
28351,
},
["Reaper of Souls DND"] = {
28355,
},
["Déclencheur Teslas"] = {
28359,
},
["Dégâts contre les Gardes"] = {
28364,
},
["Communication Relais-Mandataire"] = {
28365,
},
["Communication Mandataire-Relais"] = {
28366,
},
["Communication Mandataire-Nécropole"] = {
28367,
},
["Communication Nécropole-Mandataires"] = {
28373,
},
["Portail des ombres"] = {
28383,
28384,
},
["Zapper Nécropole"] = {
28386,
},
["Disparition de Portail des ombres"] = {
28392,
},
["Réputation - Baie-du-Butin +500"] = {
28393,
},
["Réputation - Ratchet +500"] = {
28394,
},
["Décompte Communication, Nécropole"] = {
28395,
},
["Réputation - Long-Guet +500"] = {
28396,
},
["Réputation - Gadgetzan +500"] = {
28397,
},
["NOUVEAU Talent des arcanes"] = {
28402,
},
["Appel du Porte-cendres"] = {
348779,
},
["Déclencheur d'invocation de type A"] = {
28415,
},
["Déclencheur d'invocation de type B"] = {
28416,
},
["Déclencheur d'invocation de type C"] = {
28417,
},
["Invocation de type A"] = {
28421,
},
["Invocation de type B"] = {
28422,
},
["Invocation de type C"] = {
28423,
},
["Invocation de cristal nécrotique fêlé"] = {
28424,
},
["Invocation de type A périodique (3 sec.)"] = {
28425,
},
["Invocation de type B périodique (30 sec.)"] = {
28426,
},
["Invocation de type C périodique (30 sec.)"] = {
28427,
},
["Poison instantané (proc)"] = {
28429,
},
["Fixe la vitesse"] = {
28432,
},
["Toile d'araignée"] = {
28434,
},
["Copie d'Enchaînement"] = {
28437,
},
["Créer la Quintessence éternelle"] = {
28439,
},
["Effet PC 000"] = {
28441,
},
["Effet PC 001"] = {
28442,
},
["Transformation de Fantôme"] = {
28443,
},
["Effet de portail : aile des chevaliers de la mort"] = {
28444,
},
["Déclencheur Attaquer tout"] = {
28446,
},
["Camp reçoit communication"] = {
28449,
},
["Disparition Vague de monstres"] = {
28452,
},
["Invocation de type D périodique"] = {
28453,
},
["Invocation de type D"] = {
28454,
},
["Invocation de type D déclencheur"] = {
28455,
},
["Augmentation des dégâts de Voile mortel"] = {
28541,
},
["Impistable"] = {
28559,
1262574,
1326203,
},
["Résistance des arcanes"] = {
28574,
},
["Pointe acérée"] = {
28614,
},
["Salve de pointes"] = {
28615,
},
["Entoilage"] = {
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
["Invocation d'entoilage"] = {
28627,
},
["Effacer Entoilage"] = {
28628,
28629,
},
["Visuel Griffe de la peste Submerger"] = {
28663,
},
["Pénétration des sorts augmentée – 06"] = {
28680,
},
["Renaissance de l'âme"] = {
28681,
},
["Bondir"] = {
28683,
},
["Augmente les soins de 161"] = {
28686,
},
["Mograine Cometh DND"] = {
28688,
},
["Pardon"] = {
28697,
},
["Invocation d'un cristal nécrotique voilé"] = {
28699,
},
["Puissance d'attaque : 100"] = {
28735,
},
["Augmente les soins de 178"] = {
28736,
},
["Amnésie"] = {
28737,
},
["Marcherêve"] = {
28743,
},
["Pestecoeur"] = {
28746,
},
["Suicide instantané"] = {
28748,
1245536,
},
["Contrôler côté spectral"] = {
28749,
},
["Fureur du Porte-cendres"] = {
28754,
},
["Allié du Traqueur"] = {
28756,
28757,
28758,
},
["Absent"] = {
28761,
},
["Protection adaptative"] = {
28764,
},
["Vulnérabilité élémentaire"] = {
28771,
},
["Attaque spectrale de côté"] = {
28781,
},
["Auto-immobilisation + Immunité"] = {
28782,
},
["Invocation des petits lapins du feu de joie du solstice d'été"] = {
28784,
},
["Nuée de sauterelles"] = {
28785,
},
["Pénétration des sorts augmentée de 7"] = {
28799,
},
["Epiphanie"] = {
28802,
},
["Super-amélioration Feu de joie"] = {
28803,
},
["Augmente les soins de 238"] = {
28805,
},
["Menace réduite"] = {
28808,
28811,
},
["Impétuosité"] = {
28812,
28813,
},
["Défaut révélé"] = {
28814,
28815,
},
["Energie totémique"] = {
28818,
},
["Puissance totémique"] = {
28823,
},
["Vampirisme"] = {
28831,
28839,
},
["Marque de Korth'azz"] = {
28832,
},
["Marque de Blaumeux"] = {
28833,
1226219,
},
["Marque de Mograine"] = {
28834,
1226220,
},
["Marque de Zeliek"] = {
28835,
1226218,
},
["Puissance d'attaque : 98"] = {
28840,
},
["Chances de toucher augmentées"] = {
28842,
},
["Chances de toucher des sorts augmentées"] = {
28843,
30440,
30441,
},
["Trompe-la-mort"] = {
28845,
28846,
400023,
400024,
},
["Flammes de la purification"] = {
29126,
29135,
29136,
29138,
29139,
},
["Invocation de marqueur de combustible de feu de joie du solstice"] = {
28860,
},
["Fête - Solstice d'été, enlever Feu de joie"] = {
28861,
},
["Invocation de scarabées mange-cadavres (10)"] = {
28864,
28961,
},
["Consomption"] = {
28874,
1239255,
},
["Pénétration des sorts augmentée – 04"] = {
28869,
},
["Tueur de morts-vivants 60"] = {
28870,
},
["Feu vertueux"] = {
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
["Copie de Tueur de morts-vivants 108"] = {
28888,
},
["Tueur de morts-vivants 99"] = {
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
["Copie de Garrot"] = {
28911,
},
["Putréfaction de la chair"] = {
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
["Copie d'Invocation de Colportecoeur"] = {
28960,
},
["Gelée du Fléau (noire)"] = {
28987,
},
["Gelée du Fléau (bleue)"] = {
28988,
},
["Gelée du Fléau (verte)"] = {
28989,
},
["Gelée du Fléau (rouge)"] = {
28990,
},
["Invocation de scarabées mange-cadavres Délai"] = {
28992,
28994,
},
["Protection contre les éléments"] = {
28996,
},
["Allonge élémentaire"] = {
28999,
},
["Maîtrise des orages"] = {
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
["Aura du seigneur sanglant"] = {
29035,
},
["Summon Drape of Unyielding Strength DND"] = {
29036,
},
["Oeil du cyclone"] = {
29062,
},
["Dégâts augmentés 2"] = {
29068,
},
["Dégâts contre les morts-vivants augmentés"] = {
29069,
},
["Maîtrise des armes"] = {
29082,
29084,
29086,
29087,
29088,
},
["Armure augmentée de 200 Dévot"] = {
29089,
},
["Armure augmentée de 200 Brume-funeste"] = {
29090,
},
["Armure augmentée de 200 Magistère"] = {
29091,
},
["Armure augmentée de 200 Vaillance"] = {
29092,
},
["Armure augmentée de 200 Sancteforge"] = {
29093,
},
["Armure augmentée de 200 Bestiaire"] = {
29094,
},
["Armure augmentée de 200 Éléments"] = {
29095,
},
["Armure augmentée de 200 Sombreruse"] = {
29096,
},
["Armure augmentée de 200 Coeur-sauvage"] = {
29097,
},
["Création de la Flamme de Darnassus"] = {
29099,
},
["Création de la Flamme de Hurlevent"] = {
29101,
},
["Création de la Flamme de Forgefer"] = {
29102,
},
["Aura d'Anub'Rekhan"] = {
29103,
29104,
},
["Invocation de scarabées mange-cadavres (5)"] = {
29105,
},
["Cri perturbant"] = {
29107,
},
["Tuer Entoilage"] = {
29108,
},
["Invocation de montures enragées"] = {
29110,
},
["Peur prolongée"] = {
29111,
},
["Champion de l'Aube"] = {
29112,
29113,
},
["Petits lapins du feu de joie du solstice d'été 2"] = {
29114,
},
["Désespéré"] = {
29125,
},
["Amélioration du Mât du solstice d'été"] = {
29127,
},
["Création de la Flamme d'Orgrimmar"] = {
29130,
},
["Création de la Flamme de Thunder Bluff"] = {
29132,
},
["Création de la Flamme de Fossoyeuse"] = {
29133,
},
["Visuel gargouille forme de pierre"] = {
29153,
},
["Create iCoke Giftbox Voucher"] = {
29156,
},
["Effets des sorts critiques augmentés 2"] = {
29159,
},
["Courant puissant"] = {
29171,
},
["Canal mât enrubanné"] = {
29172,
29531,
},
["Effet Rituel mât enrubanné"] = {
29173,
},
["Danse des rubans"] = {
29175,
},
["Teleport to Twin Emps Effect DND"] = {
29181,
},
["Téléportation vers les Empereurs jumeaux"] = {
29182,
},
["Immunité aux métamorphoses"] = {
29183,
},
["Grâce naturelle"] = {
29187,
},
["Téléportation dans la dernière chambre"] = {
29188,
},
["Grâce guérisseuse"] = {
29189,
29191,
},
["Teleport to Final Chamber Effect DND"] = {
29190,
},
["Totems d'armes améliorés"] = {
29192,
29193,
},
["Flots de soins"] = {
29206,
},
["Copie de Disparition"] = {
29215,
},
["Breuvage de feu"] = {
29220,
},
["Immunité à tout"] = {
29230,
},
["Téléportation retour"] = {
29231,
},
["Floraison fongique"] = {
29232,
1325556,
},
["Bête du sentier invisible"] = {
29233,
},
["Invocation de spore"] = {
29234,
370364,
},
["Robustesse de la fête du feu"] = {
29235,
},
["Invocation de squelettes"] = {
29237,
29252,
29261,
29265,
29270,
},
["Marchande du solstice - Naine"] = {
29241,
},
["Marchande du solstice - Orque"] = {
29242,
},
["Gardien des flammes de la fête - troll"] = {
29243,
},
["Gardienne des flammes de la fête - tauren"] = {
29244,
},
["Gardien des flammes de la fête - nain"] = {
29245,
},
["Gardienne des flammes de la fête - humaine"] = {
29246,
},
["Sapphiron DND"] = {
29250,
},
["Copie d'invocation de squelettes"] = {
29264,
},
["Feindre la mort permanent"] = {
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
["TempsDeRechargeTous"] = {
29313,
},
["Invocation d'assistants"] = {
29316,
},
["Coup d'aile de Sapphiron"] = {
29327,
29328,
},
["Invocation de coup d'aile de Sapphiron"] = {
29329,
},
["Disparition de Coup d'aile de Sapphiron"] = {
29330,
},
["Copie de Désir noir"] = {
29331,
},
["Disparition du coup"] = {
29336,
},
["Fureur de la fête du feu"] = {
29338,
29846,
},
["Créer le cadeau pour l'invitation (Corée), zergling"] = {
29344,
},
["Contrôleur de la vague de peste (lent)"] = {
29351,
},
["Sapphiron meurt"] = {
29357,
},
["Augmente les soins de 134"] = {
29369,
},
["Disparition des gardiens des cryptes"] = {
29379,
},
["Cracher le feu"] = {
29389,
},
["Invocation de type A périodique (4 sec.)"] = {
29391,
},
["Invocation de type A périodique (2 sec.)"] = {
29392,
},
["Invocation de type B périodique (25 sec.)"] = {
29393,
},
["Invocation de type B périodique (20 sec.)"] = {
29394,
},
["Invocation de type B périodique (15 sec.)"] = {
29398,
},
["Invocation de type C périodique (40 sec.)"] = {
29399,
},
["Invocation de type C périodique (35 sec.)"] = {
29400,
},
["Invocation de type C périodique (20 sec.)"] = {
29401,
},
["Fête - Aura de souffle de feu (PNJ)"] = {
29402,
},
["Invocation de type A périodique (1 sec.)"] = {
29409,
},
["Invocation de type A périodique (5 sec.)"] = {
29410,
},
["Invocation de type B périodique (10 sec.)"] = {
29411,
},
["Invocation de type C périodique (15 sec.)"] = {
29412,
},
["Temps de recharge créature (10 sec)"] = {
29429,
},
["Temps de recharge créature (5 sec)"] = {
29430,
},
["Invocation d'une jeune araignée de Maexxna"] = {
29434,
30076,
},
["Jeter du combustible sur le feu de joie (Active un effet d'objet)"] = {
29437,
},
["Absorption de magie"] = {
29442,
},
["Puissance du Fléau"] = {
29468,
1220735,
},
["Résistance du Fléau"] = {
29474,
},
["Robustesse du Fléau"] = {
29481,
1220754,
},
["Pouvoir du Fléau"] = {
29482,
1220743,
},
["Aggro Déchire-chair"] = {
29498,
},
["Déclencheur téléportation"] = {
29499,
},
["Annuler apparitions de la bouche"] = {
29500,
},
["Invocation d'un gardien des cryptes"] = {
29508,
},
["Déclencheur Attaquer tous (Invoqués seulement)"] = {
29509,
},
["Effet Attaquer tous (Invoqués seulement)"] = {
29510,
},
["Sillithus Flag Click (DND)"] = {
29518,
},
["Silithyste"] = {
29519,
},
["Sillithus Flag Capture Test (DND)"] = {
29530,
},
["Déclencheur effet canal mât enrubanné"] = {
29532,
},
["Sillithus Flag Drop (DND)"] = {
29533,
},
["Traces de silithyste"] = {
29534,
1216566,
},
["Réinitialisation combat boss 1"] = {
29536,
},
["Tactique défensive"] = {
29559,
29588,
29589,
},
["Jom Gabbar"] = {
29604,
1213367,
},
["Boulet de canon enflammé"] = {
29625,
},
["Tir d'épines"] = {
29634,
},
["Obus incendiaire"] = {
29635,
},
["Tir de venin"] = {
29636,
},
["Piqûre du gardien"] = {
29637,
},
["Test Ribbon Pole Channel"] = {
29705,
29726,
29727,
},
["Invocation de bestioles du mât enrubanné"] = {
29708,
},
["Test Ribbon Pole Channel Trigger"] = {
29710,
},
["Test RPole Periodic"] = {
29715,
},
["Capture du drapeau de Silithus"] = {
29785,
},
["Rage focalisée"] = {
29787,
},
["wr"] = {
29820,
},
["Copie d'Auto-immobilisation - 30 secondes"] = {
29825,
},
["Self Stun (DND)"] = {
29826,
},
["Prot Eclair de glace"] = {
29871,
},
["Attaque côté tenace"] = {
29874,
},
["Contrôler côté tenace"] = {
29875,
},
["Sillithus Flag, Alliance, and speed limit (DND)"] = {
29894,
},
["Sillithus Flag, Horde, and speed limit (DND)"] = {
29895,
},
["Gardien de la Couronne de glace (passif)"] = {
29897,
},
["Gardien de la Couronne de glace"] = {
29898,
29899,
},
["Effacer toutes les entraves"] = {
29910,
},
["Invocation d'une cible à ver"] = {
29937,
},
["Bleed Spice, Missile (DND)"] = {
29945,
},
["Chess Move (DND)"] = {
30012,
},
["Epuisement de l'esprit (passif)"] = {
30025,
},
["Déclencheur trajet aérien"] = {
30058,
30059,
},
["Protection de la charge"] = {
30082,
},
["Disparition des invoqués"] = {
30097,
30228,
},
["Plongeon frénétique"] = {
30112,
},
["Contrôleur de la vague de peste (rapide)"] = {
30114,
},
["Effet vague de peste 1"] = {
30116,
},
["Effet vague de peste 2"] = {
30117,
},
["Effet vague de peste 3"] = {
30118,
},
["Effet vague de peste 4"] = {
30119,
},
["Hurlement énergique"] = {
30121,
},
["Temps de recharge créature - 2(10 sec)"] = {
30133,
},
["Disparition des aides du boss"] = {
30134,
},
["Création de tabard d'Upperdeck n°2"] = {
30139,
},
["Dévastation élémentaire"] = {
30160,
30165,
},
["Copie de Comète, VIOLETTE"] = {
30163,
},
["ToWoW - Drapeau JcJ Silithus"] = {
30176,
},
["Création de tabard d'Upperdeck n°3"] = {
30182,
},
["Création de tabard d'Upperdeck n°4"] = {
30185,
},
["Création d'un Bébé tigre d'Upperdeck"] = {
30186,
},
["Création d'un Jeune hippogryphe d'Upperdeck"] = {
30188,
},
["Création d'un feu d'artifice d'Upperdeck"] = {
30189,
},
["Création d'un déguisement d'Upperdeck"] = {
30192,
},
["Création d'une Tortue de monte d'Upperdeck"] = {
30193,
},
["Auto-téléportation"] = {
30211,
1292621,
},
["Bleed Spice, Create (DND)"] = {
30227,
},
["Vague de peste"] = {
30243,
},
["Griffe d'aigle"] = {
30285,
},
["Sens amplifiés"] = {
30894,
},
["Saignement d'épice, Vérifier"] = {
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
["Balayage de ver"] = {
30732,
},
["Faveur cénarienne"] = {
30754,
},
["aedm"] = {
30758,
},
["Puissance d'attaque : 40 - Vaillance"] = {
30770,
},
["Puissance d'attaque : 40 - Sombreruse"] = {
30771,
},
["Puissance d'attaque : 40 - Bestiaire"] = {
30772,
},
["Puissance d'attaque : 40 - Sancteforge"] = {
30775,
},
["Rage libérée"] = {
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
["Rapidité mentale"] = {
30812,
},
["Boucliers élémentaires"] = {
30861,
30862,
30863,
},
["Esprit focalisé"] = {
30864,
30865,
30866,
},
["Bénédiction de la nature"] = {
30867,
30868,
30869,
30870,
30871,
},
["Dégâts de zone permanent 50k"] = {
30879,
},
["Tower Capture Test (DND)"] = {
30882,
},
["Passe-passe"] = {
30892,
},
["Meurtrier"] = {
30902,
},
["Expertise en armes"] = {
30919,
},
["Maximum de récompense silithyste"] = {
31247,
},
["Auto-immobilisation - 1 seconde, sans visuel"] = {
31248,
},
["Rapidité mortelle"] = {
31255,
},
["Particules spirituelles (rouges, grosses)"] = {
31309,
},
["Forcer PJ à invoquer boss"] = {
31313,
},
["Invocation d'un boss"] = {
31315,
},
["Amélioration de l'invocation d'un boss"] = {
31316,
},
["Explosion de l'épice"] = {
31362,
},
["Onde de choc d'épice"] = {
31363,
},
["Enraciner quelqu'un pour toujours"] = {
31366,
},
["Explosion de ver"] = {
31378,
},
["Branche de points d'honneur, 1-60"] = {
31400,
},
["Points d'honneur +25"] = {
31415,
},
["Points d'honneur +41"] = {
31416,
},
["Points d'honneur +69"] = {
31417,
},
["Points d'honneur +114"] = {
31418,
},
["Points d'honneur +189"] = {
31419,
},
["Points d'honneur +199"] = {
31420,
},
["Copie d'Eruption de mana"] = {
31466,
},
["Invocation d'une cible de mortier"] = {
31557,
},
["Déclencheur de mortier de ver des sables"] = {
31562,
},
["Déclencheur de mortier de ver des sables MAINTENANT"] = {
31563,
},
["I can't drive 55"] = {
31565,
},
["Marche du Néant"] = {
31599,
},
["Marche du Néant, Téléportation à Strathholme"] = {
31605,
},
["Invocation d'une cavale de cauchemar"] = {
31725,
},
["Effet visuel d'invocation d'une monture sacrée"] = {
31726,
},
["Particules spirituelles (grosses)"] = {
31748,
},
["Déclencheur du garde Slip'kik"] = {
31770,
},
["Amélioration"] = {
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
["Apprenti cavalier"] = {
33388,
33389,
},
["Compagnon cavalier"] = {
33391,
33392,
},
["Aspect de la vipère"] = {
415718,
},
["Ombrefiel"] = {
402843,
},
["Prière de guérison"] = {
41637,
402832,
},
["Sprotchelin"] = {
42596,
},
["Inactif"] = {
43680,
43681,
219003,
219004,
},
["Vous êtes un zombie !"] = {
43869,
},
["Vous êtes un… ! (Effects1)"] = {
43945,
},
["Morsure !"] = {
43948,
},
["Bond affamé"] = {
43949,
55743,
},
["Vomissure !"] = {
43950,
48318,
51230,
},
["Vous souffrez d’une infection !"] = {
43958,
1327082,
},
["Vomi !"] = {
43963,
},
["Infecter !"] = {
43974,
48953,
},
["Vous êtes un… ! (Effects2)"] = {
44305,
},
["Explosion de zombie !"] = {
44426,
56528,
},
["Vous souffrez à nouveau d’une infection !"] = {
45320,
},
["Ride Vehicle Hardcoded"] = {
46598,
},
["Vous êtes un… ! (NPC)"] = {
47913,
55720,
55721,
55722,
55723,
},
["Chaleur continue"] = {
48108,
},
["Trouver un zombie"] = {
48199,
},
["Apparition de zombie"] = {
50015,
56787,
},
["Purge vertueuse"] = {
50146,
},
["Guérison des unités proches"] = {
50817,
},
["ZP - Retch! (Bunny Aura)"] = {
51241,
},
["ZP - Retch! (Bunny)"] = {
51242,
},
["L'art de la guerre"] = {
53489,
},
["Bouclier saint"] = {
415703,
},
["Imprégnation de lumière"] = {
426065,
426179,
437063,
437877,
},
["Vous êtes un… ! (Effects4)"] = {
54059,
},
["Vous êtes un… ! (Effects5)"] = {
54145,
},
["Vous êtes un… ! (Effects6)"] = {
54147,
},
["Vous êtes un… ! (Effects7)"] = {
54162,
},
["Vous êtes un… ! (PNJ)"] = {
55724,
55725,
55726,
55727,
},
["Wretched! IsIn Fog Checker"] = {
56543,
},
["Grognement de signal"] = {
56560,
},
["Appel"] = {
56608,
},
["Vomi, infection"] = {
56781,
},
["Zombie décharné soigneur"] = {
57523,
},
["Effet d’immunité de Bond affamé"] = {
57526,
},
["Mutilation !"] = {
57596,
},
["Mort de zombie"] = {
61454,
},
["ZP - Effects - Dispel Mechanics (DND)"] = {
61473,
},
["Apprendre une seconde spécialisation des talents"] = {
63624,
},
["Activer la spécialisation secondaire"] = {
63644,
},
["Activer la spécialisation principale"] = {
63645,
},
["Colère totémique"] = {
77746,
77747,
},
["Totem de séisme"] = {
78156,
},
["Totem de résistance élémentaire"] = {
79429,
},
["Horde"] = {
81744,
},
["Alliance"] = {
81748,
1263809,
},
["Modification de vitesse de monture : monture terrestre standard"] = {
86457,
},
["Modification de vitesse de monture : monture terrestre épique"] = {
86458,
},
["PvP Rules Enabled (HARDCODED)"] = {
134735,
},
["Invocation d’une monture favorite aléatoire"] = {
150544,
},
["Hologrammification"] = {
155059,
},
["Rafraîchissement"] = {
167152,
},
["S’asseoir sur les genoux"] = {
183260,
183261,
},
["General Trigger 4 to Self"] = {
240334,
},
["General Trigger 5 to Self"] = {
240338,
},
["Invocation d’une mascotte favorite aléatoire"] = {
243819,
},
["Submergement"] = {
258096,
},
["General Trigger 6 to Self"] = {
261490,
},
["Epuisement de la BlizzCon"] = {
285224,
},
["Drapeau de la Horde"] = {
301089,
},
["Drapeau de l'Alliance"] = {
301091,
},
["Drapeau lâché récemment"] = {
301100,
301101,
1255229,
},
["Vents de la sagesse"] = {
335924,
},
["Gain de niveau"] = {
341545,
},
["Téléportation à l’Espoir de Lumière"] = {
345918,
},
["No Man’s Land"] = {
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
["Appel à l’aide"] = {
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
["Holiday - Scourge Invasion,  Despawn Summoners"] = {
348406,
},
["Cadavre de Zapper Cristal"] = {
348571,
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
["Déplaceur de chronochance surchargé"] = {
349981,
},
["Sombre prédiction de Sayge"] = {
353694,
},
["L’aventure vous attend"] = {
362859,
},
["Instabilité volcanique"] = {
363731,
},
["Courroux de la Mère des couvées"] = {
363757,
},
["Flacon de diamant"] = {
1318070,
},
["Âme de fer"] = {
364001,
364265,
364268,
364282,
364487,
364765,
364766,
},
["Gain d’expérience"] = {
364043,
364060,
364061,
364062,
364063,
364064,
1217679,
1217680,
},
["Invaincu"] = {
364090,
},
["Survivant du seigneur du Feu"] = {
364095,
},
["Mort implacable"] = {
364105,
364106,
364107,
364108,
},
["Maître fabricant d’épées"] = {
364164,
},
["Maître fabricant de marteaux"] = {
364167,
},
["Reflet du nom"] = {
364204,
1217376,
1217382,
},
["Bénédiction de Theradras"] = {
364207,
364208,
364212,
364214,
364216,
},
["Âme ternie"] = {
364226,
364227,
364228,
},
["Survivant de la Flamme d’ombre"] = {
364339,
},
["Survivant du Dieu très ancien"] = {
364340,
},
["Survivant des damnés"] = {
364341,
},
["Marque de la Flamme d’ombre"] = {
364455,
},
["Mort au niveau"] = {
364456,
},
["Teleport to Onyxia's Lair"] = {
364558,
},
["AU VOLEUR !"] = {
364658,
},
["Transparent"] = {
364709,
369371,
433805,
},
["Invocation d’un chien du Magma"] = {
364727,
},
["Share Health"] = {
364784,
364785,
364786,
364787,
364792,
},
["Appeler un météore"] = {
1238788,
},
["Invocation d’un gardien onyxien"] = {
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
["Gain d'expérience"] = {
365762,
},
["Décharge électrostatique"] = {
366643,
},
["[DNT] Tower Capture - Honor Cooldown (24 Hours)"] = {
366403,
},
["Potion de soigneur supérieure"] = {
366567,
},
["Ferveur de l'écorcheur d'âmes"] = {
366586,
366587,
366588,
366590,
366591,
},
["Apprendre Invocation d’incube"] = {
366815,
},
["Torche éteinte"] = {
367058,
},
["Feu"] = {
367060,
474570,
},
["Essence de rubis"] = {
367063,
},
["Essence d’émeraude"] = {
367064,
},
["Essence d’azur"] = {
367065,
},
["Essence d’obsidienne"] = {
367066,
},
["Essence de bronze"] = {
367067,
467005,
},
["Lancer de torche (atterrissage)"] = {
367068,
1294314,
},
["Création d’artéfact"] = {
367069,
},
["Essence chromatique"] = {
367179,
367187,
367955,
},
["Charge tactique"] = {
367369,
367383,
367418,
},
["Branchement défectueux"] = {
368087,
368134,
},
["Se cacher derrière un bloc de glace"] = {
367671,
369533,
},
["Bombe de givre"] = {
367681,
367700,
438725,
},
["Copier arme à distance"] = {
367829,
367832,
},
["Tir corrompu"] = {
367883,
367889,
368288,
},
["Copier arme de mêlée"] = {
367921,
367922,
},
["Heurtoir corrompu"] = {
367927,
367928,
368129,
446372,
446373,
446376,
},
["Destruction d’œuf chromatique instable"] = {
367968,
},
["Déluge tactique"] = {
368007,
},
["Anneaux corrompus"] = {
368209,
368215,
},
["Ruée de l’ombre"] = {
368226,
},
["Fureur d’obsidienne"] = {
368371,
},
["Téléportation au repaire de l’Aile noire"] = {
368418,
368420,
},
["Détection de l’invisibilité et du camouflage"] = {
368431,
1233736,
1234196,
},
["Marque de l’Ombre"] = {
368515,
},
["Marque de flamme"] = {
368521,
},
["Éclair sacré"] = {
368623,
368626,
},
["Bouclier chromatique"] = {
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
["Agitation"] = {
369079,
},
["BWL - Double Dragons - Force Player to Kill Dragons"] = {
369298,
},
["Faveur de Nozdormu"] = {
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
["Toucher de la folie"] = {
369982,
},
["Visions de folie"] = {
370101,
},
["Éclair"] = {
370102,
},
["Clone réel"] = {
370146,
},
["Invocation de l’œil de C’Thun"] = {
370171,
370172,
370175,
},
["Invocation de tentacules griffus"] = {
370180,
370181,
370182,
371046,
},
["Invocation de tentacules griffus géants"] = {
370190,
370191,
370192,
371048,
},
["Pierre de mort inférieure"] = {
370273,
},
["Récipiendaire immuable"] = {
370287,
},
["Pierre de mort supérieure"] = {
370309,
},
["Difficulté bonus - $gAmical:Amicale; (vert)"] = {
370290,
},
["Difficulté bonus - $gHonoré:Honorée; (bleu)"] = {
370293,
},
["Difficulté bonus - $gRévéré:Révérée; (violet)"] = {
370294,
},
["Difficulté bonus - $gExalté:Exaltée; (rouge)"] = {
370295,
},
["Pouvoirs des pierres de mort"] = {
370296,
},
["Amas de spores fongiques"] = {
370406,
},
["Masque funéraire"] = {
370427,
370431,
370434,
370435,
370863,
370864,
},
["$gRecouvert:Recouverte; de substance visqueuse"] = {
370439,
},
["Naxxramas"] = {
370444,
},
["Relique squelette"] = {
370490,
370544,
370548,
370550,
370552,
},
["Glyphe de démence"] = {
370496,
},
["Glyphe des ténèbres"] = {
370497,
},
["Glyphe du chaos"] = {
370498,
},
["Glyphe du Vide"] = {
370507,
},
["Caresser"] = {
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
["Pierre à aiguiser corrompue"] = {
370578,
370579,
},
["Invocation d’un palefroi squelettique"] = {
370637,
381598,
},
["Barre d’attache squelettique"] = {
370654,
},
["Récipiendaire"] = {
370759,
370785,
},
["Éclairs de Thaddius"] = {
370834,
},
["Invocation d’une araignée"] = {
370903,
},
["Traqueur de l’effroi"] = {
370905,
},
["Invocation de l’essence de C’Thun"] = {
370909,
1239038,
1239077,
1239090,
},
["Invocation de tentacules griffus illusoires"] = {
371075,
371076,
371077,
371078,
},
["Invocation de tentacules oculaires illusoires"] = {
371081,
371082,
371084,
371100,
},
["Invocation de tentacules griffus géants illusoires"] = {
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
["Sables de célérité"] = {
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
["Modification des talents"] = {
384255,
},
["Brassards de redirection"] = {
398061,
},
["Tireur rapide"] = {
398196,
},
["Tempête d’épées"] = {
398198,
},
["Tunique de fatuité"] = {
398199,
},
["Gravure de brassard (Déviation mineure)"] = {
398538,
},
["Gravure runique"] = {
398603,
},
[" Gravure runique"] = {
398604,
},
["Runecarving Test - Crippling Poison"] = {
398609,
},
["S03 - Runecarving Test - Sharpen Helm - Critical"] = {
399699,
},
["Technique de rune de torse"] = {
399954,
},
["Breuvage mortel"] = {
399965,
399969,
433521,
},
["Technique de rune de pantalon"] = {
399966,
},
["Technique de rune de gants"] = {
399967,
},
["Envenimer"] = {
399968,
},
["Frappe-ténèbres"] = {
399985,
400031,
},
["Lancer de shuriken"] = {
399986,
400032,
},
["Entre les deux yeux"] = {
400009,
400033,
},
["Danse des lames"] = {
400012,
400038,
457351,
1228331,
1228369,
1228370,
1228371,
},
["Juste une égratignure"] = {
400014,
400039,
1217711,
},
["Encaisser les coups"] = {
400015,
400016,
400040,
},
["Pas de l’ombre"] = {
400029,
1271753,
400037,
406722,
406754,
1231386,
},
["Gravure de pantalon (Pas de l’ombre)"] = {
400104,
},
["Barrage de projectiles"] = {
400588,
401736,
},
["Barrage des arcanes"] = {
401719,
},
["Surchauffe"] = {
400615,
401737,
436695,
436741,
},
["Javelot de glace"] = {
401732,
},
["Doigts de givre"] = {
401741,
},
["Régénération rapide"] = {
1260270,
},
["Remonter le temps"] = {
401734,
},
["Gravure de pantalon (Rune de Cutty)"] = {
401488,
},
["Cutty – Lettre d’échange de runes"] = {
401495,
},
["Éclair de givrefeu"] = {
401735,
},
["Flamme vivante"] = {
401559,
401744,
},
["Traduire les notes de sort"] = {
401683,
401684,
401699,
433780,
438938,
},
["Bonne série"] = {
401724,
},
["Protection avancée"] = {
401726,
},
["Nouvelle cache enfouie"] = {
401798,
},
["Soins de lien"] = {
402837,
},
["Cercle de soins"] = {
402842,
},
["Mot de l’ombre : Mort"] = {
402833,
},
["Souffrance partagée"] = {
401969,
402838,
},
["Forme d’ombre"] = {
401980,
},
["Protection de l’âme"] = {
402000,
402834,
},
["Suppression de la douleur"] = {
402839,
},
["Embuscade du Coupe-gorge"] = {
402069,
},
["Pénitence"] = {
402844,
},
["Toucher vampirique"] = {
402841,
},
["Œil du Vide"] = {
402846,
},
["Homoncules"] = {
402836,
},
["Gravure de pantalon (Ombrefiel)"] = {
402861,
},
["Flagellation"] = {
402877,
403344,
},
["Coup déchaîné"] = {
402911,
425429,
},
["Régénération enragée"] = {
402913,
403359,
},
["Moment exact"] = {
402922,
415744,
},
["Ivresse de la victoire"] = {
402927,
403434,
},
["Victorious State (DND)"] = {
402974,
},
["Élan victorieux"] = {
402975,
},
["Rage infinie"] = {
403218,
403349,
},
["Tonnerre furieux"] = {
403219,
403356,
},
["Crochet à viande"] = {
403231,
403233,
403436,
445558,
466841,
1325975,
},
["Tir héroïque"] = {
403332,
},
["Intervention"] = {
403437,
},
["Gravure de pantalon (Cri de commandement)"] = {
403446,
},
["Hanter"] = {
403858,
},
["Drains améliorés"] = {
403511,
},
["Salve de Traits de l’ombre"] = {
403628,
403871,
},
["Trait du chaos"] = {
403630,
403860,
},
["Lac de feu"] = {
403666,
403872,
},
["Maîtrise de la canalisation"] = {
403668,
403868,
},
["Frappe aquatique"] = {
404000,
},
["Pression sous-marine"] = {
405092,
},
["Affronter l’épéiste en duel"] = {
405303,
436620,
},
["Elwynn – Épéiste errant défait"] = {
405322,
},
["Elwynn – Récompense de l’épéiste errant"] = {
405325,
},
["Barrière de glace supérieure"] = {
405663,
},
["Bulles de la marée"] = {
405695,
405717,
},
["Tourbillon océanique"] = {
405951,
},
["Viktoria Desbois – Échanger des têtes de Kobolds contre des fragments de runes"] = {
406112,
},
["Viktoria Desbois – Échanger des têtes de Murlocs contre des fragments de runes"] = {
406113,
},
["Viktoria Desbois – Échanger des têtes de Gnolls contre des fragments de runes"] = {
406116,
},
["Mue de homard animée"] = {
406634,
},
["Combattre Stuart"] = {
406662,
},
["Liv Bradford - Donner une rune de guerrier"] = {
406731,
},
["Carapace aquatique"] = {
406970,
406973,
414370,
},
["Bulle instable"] = {
406992,
},
["Exposé"] = {
407025,
},
["Triple mâchouillage"] = {
407077,
407085,
448575,
448576,
},
["Broie armure"] = {
407095,
},
["Apprendre des runes"] = {
407102,
},
["Apprenti métamorphosé – Donner les notes"] = {
407264,
},
["Immobilisation"] = {
407501,
1289249,
},
["[DNT] Player is in Soboz Trigger"] = {
407610,
},
["Marteau du vertueux"] = {
409922,
},
["Fourche d’éclairs"] = {
407767,
407771,
},
["Main de rétribution"] = {
409911,
},
["Tempête divine"] = {
407778,
409924,
},
["Courroux vengeur"] = {
409934,
436430,
},
["Rage d’Aku’mai"] = {
407791,
},
["Triple perforation"] = {
407794,
430723,
},
["Source d’inspiration"] = {
409936,
},
["Frappes féroces"] = {
407975,
407977,
409805,
433107,
},
["Rugissement sauvage"] = {
407988,
407989,
409819,
},
["Morsure primordiale"] = {
407995,
1238069,
1238070,
1238073,
},
["Générateur d’élite de Brassenoire"] = {
408013,
},
["Faire apparaître une élite de Brassenoire"] = {
408014,
},
["Instincts de survie"] = {
408024,
408025,
409809,
},
["Damien Kane – Échanger des âmes contre la rune"] = {
408035,
},
["Croissance sauvage"] = {
409810,
},
["Fleur de vie"] = {
409824,
},
["Éclipse"] = {
409813,
1286115,
},
["État de rêve"] = {
408261,
409831,
437132,
},
["Fureur de la nature"] = {
408307,
409826,
466435,
},
["Grâce d’Élune"] = {
408309,
1272794,
1272804,
},
["Arme du Maelström"] = {
408505,
409946,
},
["Maelström prêt !"] = {
408501,
},
["Fouet de lave"] = {
409953,
},
["Bouclier d’eau"] = {
409941,
},
["Maîtrise du bouclier"] = {
408524,
408525,
409943,
415596,
426980,
426981,
427069,
1227155,
},
["Voie de la terre"] = {
409955,
},
["Esprit de l’alpha"] = {
409951,
},
["Affût"] = {
408699,
408700,
415725,
},
["Maître des démonistes : identifier l’artéfact de l’acolyte"] = {
408752,
},
["Offrande de sang"] = {
426640,
},
["Elwynn – Acolyte mort – Donner indices"] = {
408793,
},
["Gakin – Récompense de runes"] = {
408802,
},
["Exalté"] = {
408828,
},
["Près d’une pierre rituelle"] = {
408889,
},
["Accumuler l’inspiration"] = {
408953,
},
["Douleur et souffrance"] = {
413251,
415481,
},
["Élite de protection"] = {
409214,
409215,
},
["Éventail de couteaux"] = {
409239,
409240,
415457,
426570,
436608,
1231094,
},
["Force d’âme"] = {
409317,
415739,
415740,
},
["Soutien ancestral"] = {
409944,
},
["Maîtrise des bêtes"] = {
409368,
409962,
},
["Ordre de tuer"] = {
409379,
409396,
409418,
},
["Maître tireur"] = {
409428,
409958,
},
["Tir de la chimère"] = {
409976,
},
["Tir mortel"] = {
409593,
409974,
415720,
1218178,
1218240,
},
["Fureur de Hurlorage"] = {
409832,
414799,
461254,
},
["Guide de lumière"] = {
409906,
},
["Frappe du croisé"] = {
409914,
},
["Inspiration (Jugement)"] = {
409918,
},
["Lumière divine"] = {
409925,
458860,
},
["Maîtrise des auras"] = {
409932,
415756,
},
["Bouclier du vengeur"] = {
409933,
},
["Main de sacrifice"] = {
409935,
},
["Surcharge"] = {
409945,
1219229,
1219234,
1219235,
1219239,
},
["Tir assuré"] = {
409957,
437123,
},
["Pourfendeur de cobras"] = {
409960,
458393,
},
["Invocation d’un esprit"] = {
409963,
1289213,
1289276,
1289302,
},
["Lance-piège"] = {
409968,
},
["Loup solitaire"] = {
409979,
415370,
415372,
1310684,
},
["Lancement forcé de Bannissement retardé de personnage-joueur"] = {
409988,
},
["Gravure de pantalon (Maîtrise des auras)"] = {
410005,
},
["Gravure de gants (Fouet de lave)"] = {
410104,
},
["Frappe-tempête"] = {
410156,
},
["Coup de crâne"] = {
410176,
414621,
415759,
},
["Liv Bradford - Donner une rune de paladin"] = {
410262,
},
["Aventurier blessé purifié"] = {
410272,
},
["Aventurier blessé – donner la rune de paladin"] = {
410275,
},
["Persifler"] = {
410412,
1219355,
},
["Duel à mort"] = {
410657,
},
["Bannir l’esprit"] = {
410659,
},
["Bannissement retardé"] = {
410662,
},
["Ada Gelhardt – Donner la note"] = {
410718,
},
["Affronter Ada Gelhardt"] = {
410738,
},
["Ada Gelhardt – Donner les récompenses"] = {
410829,
},
["Zone sanctifiée"] = {
410881,
},
["Méditation sur la Lumière"] = {
410935,
417858,
},
["Méditation sur le Vide"] = {
410970,
},
["Survie du plus fort"] = {
411115,
411124,
415709,
},
["[DNT] Player is in Mokwa Trigger"] = {
411173,
},
["Pister Mokwa (Premier)"] = {
411249,
},
["Pister Mokwa (Deuxième)"] = {
411263,
},
["Pister Mokwa (Troisième)"] = {
411272,
},
["Remplacer debout par nager"] = {
411583,
},
["Apprivoiser un chien de prairie"] = {
411608,
},
["Rune de découpe – Donner la rune"] = {
411777,
},
["Révéler le braconnier"] = {
411961,
416825,
418767,
421058,
},
["Déferlante d’ombre"] = {
412040,
426200,
426415,
426501,
},
["Tempête cramoisie"] = {
412096,
436611,
},
["Collecte des fournitures pour dynamitage"] = {
412278,
},
["Ardeur épuisante"] = {
415460,
},
["Puissance des sorts"] = {
415459,
},
["Ramasser des pommes de pin"] = {
412365,
},
["Régénération de masse"] = {
415467,
},
["Posture du gladiateur"] = {
412513,
415598,
},
["Forme d’Ombre"] = {
412527,
412569,
},
["Trait givre-sort"] = {
415734,
},
["Immobilisation limite anti peur"] = {
412570,
},
["Blessure profonde"] = {
412609,
412613,
},
["Affliction éternelle"] = {
412689,
415604,
},
["Tactique démoniaque"] = {
412727,
415605,
},
["Connaissance démoniaque"] = {
412732,
412735,
415749,
1243120,
},
["Feu et soufre"] = {
412751,
},
["Métamorphose : Charge du démon"] = {
412783,
},
["Métamorphose : Hurlement du démon"] = {
412784,
},
["Charge du démon"] = {
412788,
},
["Hurlement du démon"] = {
412789,
},
["Frappe infernale"] = {
412790,
},
["Danse des malveillants"] = {
412800,
415751,
},
["Heureux hasard"] = {
413248,
415737,
},
["Incandescence mentale"] = {
415738,
},
["Machine de guerre"] = {
413301,
},
["Vague de sang"] = {
413380,
413399,
415743,
},
["Fureur obsessionnelle"] = {
413404,
415599,
430472,
},
["Posture du gladiateur (passive)"] = {
413476,
},
["Passif bouclier Posture du gladiateur"] = {
413479,
},
["Mode sans degré"] = {
413548,
},
["Voie d’Arthas"] = {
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
["Don de la Terre-mère"] = {
414673,
},
["Graine de vie"] = {
414677,
415761,
},
["Éclat solaire"] = {
414692,
414696,
414700,
},
["Feux d’Élune"] = {
414719,
415762,
},
["Invocation d’un esprit de la nature"] = {
414723,
},
["Totem de bouclier de foudre corrompu"] = {
414782,
},
["Totem de fureur de lave corrompu"] = {
414786,
},
["Harmonisation"] = {
414824,
1285995,
1285996,
1285997,
},
["Rage ursine"] = {
414827,
},
["Lightning Strike From Sky VFX"] = {
414887,
},
["Fureur de lave corrompue"] = {
1238584,
},
["Charge farouche (félin)"] = {
414924,
},
["Invocation de satyrienne florissante"] = {
414952,
},
["[DNT] Lunar Stone Stalker Aura"] = {
415013,
},
["[DNT] Lunar Stone Stalker Remove Aura"] = {
415018,
},
["Collecter l’icône galvanique"] = {
415019,
},
["Invocation de coffre en pierre lunaire"] = {
415028,
},
["Gardé par la Lumière"] = {
415059,
415755,
},
["Cohérence"] = {
416081,
},
["Vateya Sabot-de-Bois - Échanger la tête de huran contre un fragment de rune"] = {
415112,
},
["Vateya Sabot-de-Bois - Échanger la tête de harpie contre un fragment de rune"] = {
415113,
},
["Dextérité mentale"] = {
415713,
},
["Brûler"] = {
415231,
415768,
},
["Pluie guérisseuse"] = {
415714,
},
["Frappe latérale"] = {
415320,
415326,
415327,
425757,
},
["Spécialiste de la mêlée"] = {
415352,
415723,
},
["Fureur du raptor"] = {
415358,
415362,
415822,
},
["Entraînement de sniper"] = {
415399,
415818,
453165,
},
["Visée du sniper"] = {
415401,
},
["Tueur rapide"] = {
415405,
415407,
415817,
},
["Prêt à tirer"] = {
415413,
415414,
415719,
468689,
},
["Réflexes félins"] = {
415428,
415717,
},
["Évolution de familier de chasseur"] = {
415429,
},
["Évitement"] = {
415431,
427743,
440594,
457331,
},
["Technique de rune de taille"] = {
415449,
},
["Technique de rune de pieds"] = {
415450,
},
["Balayage amélioré"] = {
415452,
439510,
},
["L’art de la guerre"] = {
415706,
426157,
},
["Rage concentrée"] = {
415745,
},
["Loup fantôme supérieur"] = {
415813,
425341,
},
["Frappe de wyverne"] = {
415816,
458436,
458479,
458481,
458482,
},
["Vahi Craquossement - Échanger la tête de centaure contre un fragment de rune"] = {
415988,
},
["Gravure de ceinture (Aspect de la vipère)"] = {
416084,
},
["Gravure de ceinture (Tir mortel)"] = {
416087,
},
["Évolution de l’élémentaire d’eau"] = {
416116,
},
["Évolution de l’ombrefiel"] = {
416153,
},
["Ba’so - Échanger la lettre contre une rune"] = {
416186,
},
["Évolution de familier de démoniste"] = {
416189,
},
["Tim's Test Flight Aura 2"] = {
416221,
},
["Tim's Test Flight Aura 1"] = {
416262,
},
["Embuscade du coffre d’Orgrimmar"] = {
416278,
},
["Cache enfouie proche"] = {
416297,
417410,
418598,
421423,
},
["[DNT] Player is in Raluk Trigger"] = {
416441,
},
["Pister Raluk (Troisième)"] = {
416505,
},
["Pister Raluk (Deuxième)"] = {
416553,
},
["Pister Raluk (Premier)"] = {
416768,
},
["Apprivoiser l’aspic"] = {
416837,
},
["Roi de la jungle"] = {
417046,
424762,
},
["Réaction naturelle"] = {
417051,
417053,
},
["Grands vents"] = {
417135,
431450,
},
["Efflorescence"] = {
417149,
431466,
},
["Éruption stellaire"] = {
424715,
},
["Renouveau"] = {
417159,
},
["Invocation du Loa du Serpent"] = {
417202,
},
["Tracer la fresque de Ta’zo"] = {
417293,
},
["Méditation sur les Loas"] = {
417316,
},
["Technique de rune de casque"] = {
417345,
},
["Technique de rune de brassard"] = {
417346,
},
["Technique de rune de cape"] = {
417347,
},
["Technique de rune d’épaule"] = {
417348,
},
["Rosser (Félin)"] = {
417437,
417448,
417450,
417453,
},
["Rosser (Ours)"] = {
417440,
417441,
},
["Expérience de quasi-mort"] = {
417463,
},
["Jamie - Échanger la lettre contre une rune"] = {
417750,
},
["Vision de Braiseluise"] = {
417803,
},
["Dorac Graves - Échanger la tête de Gnoll contre un fragment de rune"] = {
418017,
},
["Dorac Graves - Échanger la tête de Murloc contre un fragment de rune"] = {
418018,
},
["Dorac Graves - Échanger la tête de chauve-souris contre un fragment de rune"] = {
418019,
},
["Junni Colacier - Échanger le cœur contre un fragment de rune"] = {
418138,
},
["Junni Colacier - Échanger la tête contre un fragment de rune"] = {
418139,
},
["Junni Colacier - Échanger la patte contre un fragment de rune"] = {
418140,
},
["Apprivoiser le lapin"] = {
418232,
},
["Alchimiste métamorphosé - Donner les notes"] = {
418358,
},
["Méditation sur la non-mort"] = {
418459,
},
["Froid de la tombe"] = {
418460,
418548,
},
["[DNT] Player is in Jorul Trigger"] = {
418481,
},
["Pister Jorul (Premier)"] = {
418483,
},
["Pister Jorul (Deuxième)"] = {
418486,
},
["Pister Jorul (Troisième)"] = {
418487,
},
["Pourfendre en profondeur"] = {
418506,
425894,
},
["Sanguinaire primordial"] = {
418508,
437716,
},
["Anneau Moa’kin"] = {
418510,
},
["Rat noir - Lettre d’échange de rune"] = {
418545,
},
["Tirisfal - Acolyte mort - Donner indice"] = {
418641,
},
["Collier d’oreilles"] = {
419126,
437799,
},
["Méditations sur Élune"] = {
419307,
},
["Bénédiction de puits de lune"] = {
419308,
},
["Vérification de victoire de duel à mort"] = {
419427,
},
["Apparition de murloc"] = {
419649,
},
["Téléportation des personnages-joueurs"] = {
419652,
452185,
},
["Totem corrompu"] = {
420355,
},
["Nid de gueule d’acier vide - Donner la rune"] = {
420484,
},
["Entrée pour l’aventure"] = {
420576,
},
["Donner la bannière de guerre de la Horde"] = {
420657,
},
["Destruction de la bannière de guerre de l’Alliance"] = {
420673,
},
["Piège de la bannière de guerre de Guet-du-Nord"] = {
420687,
},
["Statue de gargouille affamée - Donner la rune"] = {
420711,
},
["Delwynna – échanger la tête de chouette contre un fragment de rune"] = {
420725,
},
["Delwynna – échanger la tête de tigre contre un fragment de rune"] = {
420728,
},
["Delwynna – échanger la tête d’araignée contre un fragment de rune"] = {
420729,
},
["Autel des épines"] = {
420744,
},
["Autel des épines - Donner la rune"] = {
420749,
},
["Forme onirique"] = {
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
["Ciblage de téléportation anti-triche épique chasseur/prêtre"] = {
420855,
},
["Effet de téléportation anti-triche épique chasseur/prêtre"] = {
420862,
},
["Copie onirique"] = {
420868,
420872,
420873,
420990,
420993,
},
["Explosion de baril de poudre"] = {
420901,
},
["Transformation en cauchemar"] = {
421023,
},
["Aura énigme Sans-Étape"] = {
421041,
},
["Sentier Sans-Étape - Donner la rune"] = {
421096,
},
["[DNT] Player is in Wishing Well Trigger"] = {
421188,
},
["Autel hérétique - Donner la rune"] = {
421242,
},
["Garde de l’ombre"] = {
459709,
466269,
},
["[DNT] Player is in Mowgh Trigger"] = {
421289,
},
["Pister Mowgh (Troisième)"] = {
421299,
},
["Pister Mowgh (Deuxième)"] = {
421303,
},
["Pister Mowgh (Premier)"] = {
421304,
},
["Apprivoiser le daim"] = {
421312,
},
["Résurrection de démon"] = {
421338,
},
["Corde d’évasion"] = {
421352,
449012,
449013,
463010,
463011,
463012,
463013,
1221793,
},
["Coup sourd sur le crâne"] = {
421476,
},
["Libram of Blessings Spam Prevention Dummy"] = {
421513,
},
["Libram of Justice Stun Dummy"] = {
421545,
},
["Jeune battrodon - Donner la rune"] = {
421600,
},
["Young Threshadon - Give Rune Visual"] = {
421609,
},
["Jeune clampant des récifs - Donner la rune"] = {
422268,
422269,
},
["Ferme de la marche de l’Ouest"] = {
422350,
},
["Idole des profondeurs - Invocation d’horreur"] = {
422390,
},
["Défaillance"] = {
422410,
},
["Tanière de coyotes - Invocation de coyotes"] = {
422487,
},
["Bénédiction du soleil"] = {
422498,
},
["Retour au travail !"] = {
422549,
},
["Pause de retour au travail"] = {
422563,
},
["Plan d’évasion"] = {
422598,
},
["Effet en mêlée du plan d’évasion"] = {
422600,
},
["Tentative de fuite"] = {
422609,
},
["Éclaireur défias - Fuir - Marqué"] = {
422612,
},
["Éclaireur défias - Fuir"] = {
422613,
},
["Pleutre !"] = {
422978,
},
["Apparition d’émissaire"] = {
423144,
},
["[DNT] Teleport to Lorgus Jett in Blackfathom Deeps"] = {
423168,
},
["Pouvoir de la lune"] = {
423191,
},
["Puissance du Rêve d’émeraude"] = {
423192,
},
["Puissance du fauve"] = {
423194,
},
["Tim's Test Invis"] = {
423434,
},
["Tim's Test Invis Detection"] = {
423435,
},
["Fracassement d’orbe"] = {
423561,
},
["Sleep - Dream Phase"] = {
423592,
},
["Apprivoiser la wyverne"] = {
423646,
},
["Don de baguette de wyverne supplémentaire"] = {
423785,
},
["Don de rune supplémentaire"] = {
423786,
424137,
424631,
},
["S’équiper d’armure de tueur de dragons"] = {
423907,
},
["Impatient"] = {
423953,
},
["Cumul"] = {
423954,
},
["Green Whelp Dummy Effect"] = {
424015,
},
["Renversement Alonso"] = {
424016,
},
["Les secrets de la Lumière"] = {
424035,
},
["Les secrets d’Élune"] = {
424036,
},
["Les secrets des Loas"] = {
424037,
},
["Les secrets de non-mort"] = {
424041,
},
["Rune de guerrier"] = {
424160,
},
["Aura des chouettes jumelles"] = {
424181,
424182,
},
["Idole déséquilibrée"] = {
424190,
},
["Récompense des chouettes jumelles"] = {
424191,
},
[" Les secrets de la Lumière"] = {
424250,
},
[" Les secrets d’Élune"] = {
424251,
},
[" Les secrets des Loas"] = {
424252,
},
[" Les secrets de la non-mort"] = {
424253,
},
["Esprit caché"] = {
424308,
},
["Yeux de la chouette"] = {
424310,
},
["Invocation d’un feu follet"] = {
424378,
},
["Invocation d’esprit de bête corrompue"] = {
424397,
},
["Appel du chasseur Aileron noir"] = {
424563,
},
["Don du feu follet"] = {
424570,
462344,
},
["À bout de souffle !"] = {
424574,
462238,
},
["S03 – Début de quête de voleur/voleuse 25"] = {
424684,
},
["Portail d’apparition"] = {
424732,
},
["Quitter le Rêve"] = {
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
["Coup de sabre"] = {
424785,
424979,
},
["Recyclage"] = {
458882,
},
["Main gauche"] = {
424919,
424982,
1289695,
1289849,
},
["Ombres meurtrières"] = {
424925,
424983,
},
[" Apprendre Bombe vivante"] = {
424941,
},
["Commencer la quête de vendeur d’armes de Cabestan"] = {
424976,
},
["Coupe-gorge"] = {
424980,
462707,
462708,
1241810,
},
["Couteau empoisonné"] = {
425012,
425013,
425100,
},
["Invocation d’un protecteur grisonnant"] = {
425016,
},
["[DNT] Shadowfang Solo Rogue Aura"] = {
425078,
},
["Maître de la discrétion"] = {
425096,
425098,
425101,
},
["Veines glaciales"] = {
425169,
},
["Éruption d’arcanes"] = {
425168,
},
["S03 – Récompense de quête de voleur/voleuse 25"] = {
425151,
},
["Préservation chronostatique"] = {
425187,
},
["Foi distordue"] = {
425198,
425210,
},
["Fléau du Vide"] = {
425211,
},
["Mot de pouvoir : Barrière"] = {
425212,
},
["Dément"] = {
425218,
},
["Rénovation surpuissante"] = {
425266,
425302,
},
["Regain d’espoir"] = {
425280,
425303,
},
["Esprit du rédempteur"] = {
425304,
},
["Dispersion"] = {
425294,
425307,
},
["[DNT] Player is in Statue Trigger"] = {
425301,
},
["Anneaux du bois de la Pénombre - Donner une rune"] = {
425321,
},
["Éclair de lave"] = {
425340,
},
["Assaut frénétique"] = {
425412,
425442,
431046,
},
["Consumé par la rage"] = {
425418,
425440,
},
["Porteguerre"] = {
425421,
425430,
},
["Frappe rapide"] = {
425428,
429748,
429765,
},
["[DNT] Player is in Fishing Boat Trigger"] = {
425431,
},
["Mangeur de rêves"] = {
425460,
451438,
452745,
},
["Grâce démoniaque"] = {
425474,
},
["Pacte démoniaque"] = {
425464,
425466,
425467,
425473,
},
["Egide"] = {
425589,
425615,
},
["Réprimandes"] = {
425609,
425616,
},
["Sol sacré"] = {
425614,
458287,
},
["Écharper"] = {
425711,
425754,
433100,
},
["Frappes de cobra"] = {
425713,
425714,
425718,
425755,
},
["Propagation du serpent"] = {
425738,
425756,
},
["Éveil ancestral"] = {
425879,
},
["Totem de leurre"] = {
425881,
},
["Mort de Serrakis"] = {
425886,
},
["Défi de l’aventurier"] = {
425892,
},
["Donner un champifond"] = {
426053,
},
["Donner une Rune des astres"] = {
426068,
},
["Armure d’omni-diffusion"] = {
426080,
459161,
459162,
},
["Trame de fer protectrice encombrante"] = {
426084,
458902,
},
["Bouclier de décharge électrostatique"] = {
426086,
},
["Idol of the Wild Spam Prevention Dummy"] = {
426090,
},
["Mécanisme auxiliaire anti-perturbation"] = {
426097,
},
["Fonction de fauchage centrale 9000"] = {
426101,
459166,
},
["Préméditation partagée"] = {
426117,
},
["Fanatisme"] = {
429250,
},
["Jugements éclairés"] = {
426173,
},
["Protection malléable"] = {
426174,
458318,
},
["Utilisation de phylactère"] = {
426182,
},
["Invocation de liche"] = {
426190,
},
["Test de casque de plongée"] = {
426192,
},
["Évocation"] = {
426243,
426442,
456397,
},
["Grimoire de synergie"] = {
426301,
426444,
1226981,
},
["Flamme"] = {
1306579,
},
["Ombre et flammes"] = {
426316,
426449,
},
["Ombreflamme"] = {
426454,
},
[" Veines glaciales"] = {
426366,
},
["Cri de ralliement"] = {
426490,
426492,
},
["Fouiller le cadavre"] = {
426571,
435083,
},
["Détruire"] = {
1283523,
1283583,
1283593,
1283601,
1304277,
},
["Apparition d’armure d’omni-diffusion"] = {
426598,
},
["Apparition de trame de fer protectrice encombrante"] = {
426599,
},
["Apparition de bouclier de Décharge électrostatique"] = {
426600,
},
["Apparition de mécanisme auxiliaire anti-perturbation"] = {
426601,
},
["Redémarrage"] = {
426604,
},
["[DNT] Near Bonfire"] = {
426611,
},
["Invocation d’un élémentaire lié"] = {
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
["Carnage"] = {
432275,
432276,
432298,
462754,
},
["[DNT] S03 - BFD Raid - Teleport 06 - Aku'mai"] = {
426832,
},
["Hantise de l’esprit hurleur"] = {
426842,
},
["Forme de nature"] = {
426917,
},
["Forme de feu"] = {
426923,
},
["Forme d’eau"] = {
426925,
},
["Goût du sang"] = {
426953,
427067,
},
["Vigilance"] = {
426972,
426975,
427068,
463518,
1310595,
1326064,
},
["Épée et bouclier"] = {
426978,
426979,
427073,
},
["Remplacer les fournitures"] = {
430377,
435921,
435932,
435933,
435937,
435939,
},
["Démolisseurs"] = {
427065,
427074,
},
["Corrosion"] = {
427753,
},
["[DNT] Graveyard Bench Trigger A"] = {
427711,
},
["Explosion de fumées"] = {
427714,
431742,
},
["[DNT] Graveyard Bench Trigger B"] = {
427715,
},
["Affliction instable"] = {
431748,
},
["Aura d’immolation"] = {
431757,
},
["Invocation d’un gangregarde"] = {
431754,
},
["Bassin de purification"] = {
427752,
},
["Élémentaire de corrosion miroir"] = {
427754,
427755,
},
["S03 – Début de quête de voleur/voleuse 35"] = {
427780,
},
["S03 – Récompense de quête de voleur/voleuse 35"] = {
427781,
},
["Voyageur mystérieux"] = {
427859,
},
["Raszel Ander"] = {
427860,
},
["Portail du rituel des ténèbres"] = {
428113,
},
["Traqueur du rituel des ténèbres"] = {
428172,
},
["Échec du rituel des ténèbres"] = {
428279,
},
["Suintement d’ombre"] = {
428483,
},
["Élémentaire du Vide miroir"] = {
428484,
428485,
},
["Rayon d’Aura augmenté"] = {
428491,
},
["Invocation de gouttelettes corrosives"] = {
428665,
},
["Instabilité élémentaire"] = {
429547,
},
["T.N.T."] = {
428717,
431610,
},
["Morsure haineuse"] = {
428723,
428724,
},
["Bassin corrosif"] = {
428740,
},
["Congélation"] = {
429303,
},
["Armure de la fournaise"] = {
429307,
456403,
},
["Consommer des fournitures partielles"] = {
428796,
430407,
},
["Invocation d’un élémentaire de purification"] = {
428828,
},
["Déplacement"] = {
428861,
428863,
},
["Trait de bûcher"] = {
428872,
429310,
},
["Anomalie temporelle"] = {
429305,
},
["Grâce de la Lumière"] = {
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
["Sanctuaire amélioré"] = {
429133,
429245,
},
["Puissance purifiante"] = {
429144,
429254,
},
["Étourdissement"] = {
1289143,
1310438,
},
["Marteau de courroux amélioré"] = {
429259,
},
["Explosion caustique"] = {
429154,
429165,
429167,
429168,
},
["Morsure corrosive"] = {
429207,
},
["Corruption siphonnée"] = {
429237,
433006,
433008,
},
["Phase transitoire d’Aku’mai"] = {
429314,
429315,
429327,
429328,
},
["S03 - Flag Tracking Quest - Twilight Artisan 01"] = {
429336,
},
["S03 – Donner l’objet – Artisan du Crépuscule 02 – Écailles des ténèbres"] = {
429337,
},
["S03 - Flag Tracking Quest - Twilight Artisan 02"] = {
429338,
},
["Cuirasse changeante en argent"] = {
429348,
},
["Apprendre armes du Vide"] = {
429349,
},
["Destroy The Box - After Phase"] = {
429350,
},
["Bottes en soie d’araignée extraplanaires"] = {
429351,
},
["Siphon des ombres"] = {
429352,
433009,
433010,
},
["Gants en cuir touché par le Vide"] = {
429354,
},
["S03 - Flag Tracking Quest - Twilight Artisan 03"] = {
429355,
},
["Bassin des ombres"] = {
429387,
},
["Sombre protection"] = {
429541,
},
["Libram of Banishment Turn Undead  Dummy"] = {
429593,
},
["Explosifs de démolition"] = {
429660,
429743,
},
["Bénédiction briselance"] = {
429671,
},
["Méditation de la bénédiction briselance"] = {
429701,
},
["Lunar Idol Moonfire Dummy"] = {
429723,
},
["Tenue de combat de puissance"] = {
429863,
429864,
429865,
},
["Gantelets en cuir touché par le Vide"] = {
429869,
},
["Oindre le sanctuaire"] = {
429898,
},
["Visuel d’activation de téléporteur de Brassenoire"] = {
429958,
},
["Bien reposé"] = {
429959,
1225478,
},
["Bien reposé – Aura de suivi"] = {
429960,
},
["[DNT] Arcane Shard Trigger A"] = {
430134,
},
["Charge arcanique"] = {
430139,
},
["Fragments d’arcane – Don de rune"] = {
430141,
},
["[DNT] Arcane Shard Trigger B"] = {
430182,
},
["[DNT] Arcane Shard Trigger C"] = {
430185,
},
["Compréhension linguistique"] = {
430231,
},
["Déchiffrage de parchemin"] = {
430236,
430419,
434744,
460923,
},
["Portail vers la grève de Zoram"] = {
430373,
},
["Toucher de l’arme +2"] = {
430391,
},
["Spectacle de variétés WoW - Perte de santé !"] = {
430491,
},
["Spectacle de variétés WoW - Saine compétition !"] = {
430492,
},
["Spectacle de variétés WoW - État maladif !"] = {
430493,
},
["Spectacle de variétés WoW - Vitesse flamboyante !"] = {
430494,
},
["Spectacle de variétés WoW - Atonie !"] = {
430495,
},
["Spectacle de variétés WoW - Les vents de l’inspiration !"] = {
430496,
},
["Spectacle de variétés WoW - Retour à Comté-de-l’Or !"] = {
430497,
},
["Spectacle de variétés WoW - Retour à Tranchecolline !"] = {
430499,
},
["Spectacle de variétés WoW - Légèrement pompette !"] = {
430501,
},
["Invocation de Loa chauve-souris"] = {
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
["Bienfait de Brassenoire"] = {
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
},
["[DNT] Player Health Modifier"] = {
431384,
},
["Écorce améliorée"] = {
431388,
431448,
},
["Régénération frénétique améliorée"] = {
431389,
431458,
},
["Étripage"] = {
431446,
446699,
},
["Lancer de lèpre !"] = {
431457,
},
["Aventurier autonome"] = {
431567,
},
["Égide divine"] = {
431622,
431649,
},
["Pointe mentale"] = {
431662,
},
["Vague de Lumière"] = {
431664,
431666,
431668,
},
["Désespoir"] = {
431675,
},
["Champion intact autonome"] = {
431678,
},
["Zone de Vide"] = {
431704,
},
["Choc de Gnomeregan"] = {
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
["Sort de gain de niveau"] = {
431733,
},
["Évènement de murmure"] = {
431781,
},
["En déséquilibre"] = {
431839,
},
["Lancer d’équipement"] = {
431946,
431957,
432407,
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
["Rituel de Désolace"] = {
431990,
432155,
432216,
},
["Test d’évènement"] = {
431996,
},
["Début du rituel de Désolace"] = {
432029,
},
["Raz-de-marée"] = {
432042,
432233,
},
["Tonnerre grondant"] = {
432056,
432235,
},
["La Griffe !"] = {
432062,
432064,
432085,
432308,
435113,
440050,
440052,
440053,
},
["Sacrifice rituel"] = {
432106,
},
["Donner la clé"] = {
432109,
},
["[DNT] Fight Illari"] = {
432115,
},
["Horion statique"] = {
432134,
432237,
},
["Roueur automatique"] = {
432137,
},
["Surchargé"] = {
432140,
432240,
1226503,
},
["Tremblement de peur"] = {
432222,
},
["Attaques focalisées"] = {
432255,
432256,
432290,
},
["Toute-puissance de combat"] = {
432259,
432260,
432292,
},
["Honneur des voleurs"] = {
432264,
432268,
432294,
},
["Tailler dans le vif"] = {
432271,
432296,
},
["Avantage déloyal"] = {
432273,
432274,
432300,
},
["Rowboat"] = {
432288,
432289,
},
["Canalisation"] = {
1240822,
},
["Remove Self-Found Soul"] = {
432417,
},
["[DNT] Decayed Ancient Sapling"] = {
432773,
},
["Grosse pluie"] = {
433248,
},
["Rage du chaman"] = {
433255,
},
["Vortex de sable"] = {
433273,
},
["L’arrivée de la tempête"] = {
433357,
433366,
},
["Pulsation magnétique"] = {
433395,
},
["Fin de l’orage"] = {
433616,
},
["Téléportation vers la crête du canyon de Brisevent"] = {
433653,
},
["Dégoût"] = {
433672,
},
["[DNT] Give Water of Elune'ara"] = {
433699,
},
["Du sang pour le Loa du sang"] = {
433804,
442107,
},
["Visuel de chapeau vert de fête"] = {
433819,
434409,
},
["Visuel de chapeau rouge de fête"] = {
433834,
434416,
},
[" Puissance des sorts"] = {
433862,
},
["Sacrifice de sang"] = {
433879,
},
["Alchimie de sang"] = {
433887,
446676,
463555,
463557,
1215329,
},
["Image miroir"] = {
433912,
},
["Searing Infernal"] = {
434111,
},
["Carendin – Nettoyer la note d’acolyte"] = {
434163,
},
["Nuage irradié"] = {
434166,
434942,
434947,
},
["Nuage d’éclairs"] = {
434236,
},
["Invocation de masse visqueuse irradiée"] = {
434373,
434374,
},
["En surcharge"] = {
434361,
},
["Invocation d’Ogre rochepoing"] = {
434369,
},
["Animation d’élémentaire"] = {
434382,
},
["Attiser les flammes"] = {
434570,
},
["Intuition ardente"] = {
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
["Pêche arcanique"] = {
434753,
},
["Déplacement contrôlé"] = {
434755,
},
["Trajet aérien de Reflet-de-Lune"] = {
434856,
},
["[DNT] Amaryllis Give Rune A"] = {
434876,
},
["[DNT] Amaryllis Give Rune B"] = {
434877,
},
["Circuits amplifiés"] = {
434907,
},
["Invocation de séductrice Ceeyna"] = {
434922,
},
["Suivi de disparition"] = {
434924,
435890,
},
["Apparition de super Trogg"] = {
434949,
},
["[DNT] Hydrate Seed Pod"] = {
434995,
},
["Intuition ardente déclinante"] = {
435011,
},
["Effigie bestiale"] = {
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
["Méditation sur l’abîme"] = {
435117,
},
["[DNT] S03 - 40 - Druid - Destroy Water Globe"] = {
435139,
},
["Garde de l’innovatrice"] = {
435168,
},
["[DNT] S03 - 40 - Druid - Destroy Water Globe (Globe Only)"] = {
435187,
},
["Refroidissement"] = {
1252106,
1297872,
},
["Assembler l’offrande"] = {
435213,
},
["Épreuve de l’autel de l’esprit du vent"] = {
435256,
},
["Grubbis Aération 01 Perturbation"] = {
435349,
},
["Grubbis Aération 02 Perturbation"] = {
435350,
},
["Grubbis Aération 03 Perturbation"] = {
435351,
},
["Grubbis – Grotte A – Vague 1"] = {
435352,
},
["Grubbis – Grotte A – Vague 2"] = {
435353,
},
["Grubbis – Grotte A – Vague 3"] = {
435354,
},
["Grubbis – Grotte B – Vague 1"] = {
435355,
},
["Grubbis – Grotte B – Vague 2"] = {
435356,
},
["Grubbis – Grotte B – Vague 3"] = {
435357,
},
["Tremblement d’écran auto"] = {
435358,
},
["Mécano-abattage 30"] = {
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
["Danger !"] = {
435428,
435546,
435548,
},
["DNT SF Phase"] = {
446150,
},
["Activer bouches d’aération x1"] = {
435520,
},
["Activer bouches d’aération x2"] = {
435525,
},
["Activer bouches d’aération x3"] = {
435526,
},
["Armes de pugilat augmentées"] = {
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
["Apparition d’embusqué des Basses-cavernes"] = {
435832,
},
["Apparition de pilleur des Basses-Cavernes"] = {
435835,
},
["[DNT] Divine Prayer Bead III"] = {
435839,
},
["S03 – Harmonisation et remplacement de passif – Chaman"] = {
435884,
},
["Brûlé vif"] = {
435892,
},
["Effet secondaire de gniode"] = {
435893,
},
["Cot cot codec ?"] = {
435896,
},
["Dysfonctionnement de tourbillon"] = {
435897,
},
["Accélération gyroscopique"] = {
435899,
},
["Électrocution vengeresse"] = {
435901,
},
["[DNT] Brother Atticus Give Rune"] = {
435955,
},
["Réduire Endurance 05"] = {
435974,
},
["Radiations fixent Dég sorts à 11"] = {
435975,
},
["Puissance d’attaque - Farouche (+20)"] = {
435976,
},
["Hyperconducteur énergisé"] = {
435977,
},
["Méditation mineure"] = {
435980,
},
["Energiser"] = {
435982,
},
["Bonus d’Éclair de Porte-tempête"] = {
435983,
},
["Améliorations d’arme fortement augmentée [NE FONCTIONNE PAS]"] = {
435985,
},
["[DNT] Dormant Rune Dummy"] = {
436008,
},
["[DNT] Transform Dormant Rune"] = {
436011,
},
["Grubbis en colère !"] = {
436027,
436037,
},
["Radiation ?"] = {
436068,
},
["Rage de trogg"] = {
436074,
436081,
},
["Lune de sang"] = {
436097,
466677,
},
["Couche de suie"] = {
436103,
},
["Trogglement de terre"] = {
436168,
},
["Blessure grave"] = {
436189,
1279970,
},
["Sauvetage réussi !"] = {
436204,
},
["À l’agonie"] = {
436207,
442946,
1289931,
},
["Critique augmenté 1 - Tout"] = {
436239,
},
["Exsanguination"] = {
441785,
},
["Lancer de gradin"] = {
436333,
},
["Sceau zandalarien"] = {
436351,
},
["Maîtrise à deux mains"] = {
436364,
436365,
436367,
},
["Pacte infernal"] = {
436374,
},
["Coût de Salve de guérison réduit"] = {
436376,
},
["Talisman tigre-sang"] = {
436378,
},
["Bénédiction du Loa du sang"] = {
446103,
},
["Délice du découvreur"] = {
436412,
},
["Délice du découvreur – Modification d’aura"] = {
436426,
},
["Délice du découvreur – Annulation d’aura"] = {
436427,
},
["Délice du découvreur – Réapplication d’aura"] = {
436428,
},
["Provisions de piste"] = {
1302113,
},
["Grand maréchal"] = {
436433,
},
["Seigneur de guerre"] = {
436434,
438062,
462256,
462257,
},
["Maréchal"] = {
436435,
},
["Général"] = {
436436,
},
["Commandant"] = {
436437,
},
["Lieutenant-général"] = {
436438,
},
["Lieutenant-commandant"] = {
436439,
},
["Chevalier"] = {
436441,
},
["Garde de pierre"] = {
436442,
},
["Âme de Stromgarde"] = {
1305189,
},
["Vétéran de la Troisième guerre"] = {
436444,
},
["Consommer"] = {
436474,
},
["Téléportation vers Wirdal Fabutronique"] = {
436476,
},
["Enchaînement écorce-sang"] = {
436481,
},
["Téléportation au Berceau-de-l’Hiver"] = {
436483,
},
["Téléportation à Azshara"] = {
436484,
},
["Téléportation chez le Duc Hydraxis à Azshara."] = {
436485,
},
["Téléportation aux deux goliaths de Désolace"] = {
436486,
},
["Téléportation à la corne de Désolace"] = {
436487,
},
["Téléportation à la tente de Désolace"] = {
436488,
},
["Téléportation en Feralas"] = {
436489,
},
["Téléportation en Silithus"] = {
436490,
},
["Téléportation en Tanaris"] = {
436491,
},
["Téléportation au sud de Tanaris"] = {
436492,
},
["Téléportation à Forgefer"] = {
436493,
},
["Téléportation à Theramore"] = {
436494,
},
["Téléportation au monastère écarlate"] = {
436495,
},
["Téléportation au champignon"] = {
436496,
},
["Téléportation à la Scholomance"] = {
436497,
},
["Téléportation aux montagnes d’Alterac"] = {
436498,
},
["Téléportation au viaduc de Thandol"] = {
436499,
},
["Téléportation au zeppelin"] = {
436500,
},
["Téléportation vers Grim Batol"] = {
436501,
},
["Téléportation aux Hauts-Surplombs"] = {
436502,
},
["Téléportation au barrage de Formepierre"] = {
436503,
},
["Téléportation à l’Autel des tempêtes"] = {
436504,
},
["Téléportation au mont Rochenoire"] = {
436505,
},
["Téléportation aux Steppes ardentes"] = {
436506,
},
["Téléportation à la gorge des Vents brûlants"] = {
436507,
},
["TEST DEVELOPER DEBUG SPELL"] = {
436508,
436513,
436514,
436515,
},
["Téléportation à la cloche de Baie-du-Butin"] = {
436510,
},
["Téléportation à l’île de la purification"] = {
436511,
},
["Téléportation au village des trolls"] = {
436512,
},
["Lancer d’assistant lépreux"] = {
436526,
},
["S03 - Flag Tracking Quest - Scooty Pre-Req"] = {
436529,
},
["[DNT] S03 - Gnomeregan Professions - Beam me up to Wirdal"] = {
436530,
},
["Téléporte en Feralas"] = {
436531,
},
["Projection et disparition des gradins gnomes et gnomes lépreux"] = {
436532,
},
["Protocole de défense : bye-bye"] = {
436534,
},
["Foyer MJ"] = {
436536,
},
["Gel MJ"] = {
436537,
},
["TEST DEVELOPER DEBUG SPELL hidden stun primer"] = {
436538,
},
["Crée un granule de ténèbres"] = {
436562,
},
["Tromblon"] = {
436564,
436610,
},
["Cot-cot-codec !"] = {
436570,
436739,
},
["Épéiste errant défait"] = {
436622,
},
["Récompense de l’épéiste errant"] = {
436623,
},
["Copie de Lune de sang"] = {
436641,
},
["Gong fânécorce"] = {
436655,
},
["Coups critiques du familier +1 %"] = {
436689,
},
["Coup de bec"] = {
436691,
},
["Œuf explosif"] = {
436692,
436693,
},
["C’est là-bas que ça se passe !"] = {
436770,
},
["Souffle de dracorouage"] = {
436816,
436818,
436819,
436820,
},
["Braises de scories"] = {
436821,
},
["Câble endommagé"] = {
436824,
436826,
},
["Salve de bidules"] = {
436833,
436834,
440414,
},
["Bouclier noisette"] = {
436835,
440028,
},
["Widget de forteresse"] = {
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
["Rapidité féline"] = {
436892,
436893,
},
["S03 – Harmonisation et remplacement de passif – Druide"] = {
436895,
453124,
},
["Zone de duel - Effet d’écran"] = {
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
["Lamentation du paladin"] = {
437002,
},
["Lamentation du mage"] = {
437146,
},
["Lamentation du guerrier"] = {
437147,
},
["Lamentation du prêtre"] = {
437148,
},
["Téléportation vers le bassin Incandescent"] = {
437280,
},
["Téléportation vers Hurlevent"] = {
437281,
},
["Téléportation vers Orgrimmar"] = {
437283,
},
["Furie de la rêveuse"] = {
437346,
},
["Rouages tranchants"] = {
437388,
},
["Pile ou face"] = {
437698,
437699,
},
["Vol de charognards"] = {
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
["Piliers de puissance"] = {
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
["Terreur hurlante"] = {
437521,
437526,
1231841,
1231842,
},
["[DNT] Wendel Mathers Escape"] = {
437589,
},
["Choc démolissant"] = {
437597,
437598,
437605,
437617,
450098,
},
["Proie affaiblie"] = {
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
["Retirer le sceau zandalarien"] = {
437646,
},
["[DNT ] Equip Kurzen Uniform"] = {
437666,
},
["Fureur du Loa du sang"] = {
437695,
440213,
},
["Élan sanguinaire"] = {
437711,
},
["Ténèbres étouffantes"] = {
438170,
438185,
1231776,
1231779,
},
["Lancer de forgeur de machines lépreux"] = {
437766,
},
["Lancer de défenseur lépreux"] = {
437767,
},
["Chef de rituel"] = {
437789,
437791,
},
["Espoir de Lumière"] = {
437801,
437802,
1232177,
1232178,
1237045,
},
["[DNT] Captain Aransas Give Reward"] = {
437807,
},
["Frénésie hurlante"] = {
437813,
1232180,
},
["Invocation : infernal"] = {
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
["Présence infernale"] = {
437846,
437922,
1231898,
1232187,
},
["Invocation d’une bombe"] = {
437853,
438861,
438862,
438863,
},
["Imprégnation d’ombre"] = {
437881,
},
["Invocation de bombe périodique"] = {
437888,
},
["En train de manger..."] = {
437951,
1310161,
1310162,
1310163,
1310164,
1310165,
1312009,
1312010,
},
["Cercle de la domination"] = {
437983,
437984,
437987,
1231843,
1231844,
1231845,
},
["Drain..."] = {
437995,
},
["Revigoration"] = {
437997,
},
["Redirection"] = {
438045,
},
["[DNT] Trigger Swamp Chest Trap"] = {
438088,
},
["Dévorer"] = {
445551,
448545,
1247169,
},
["Wyverne"] = {
438219,
438220,
},
["Bijou JcJ"] = {
443630,
},
["Danse"] = {
438279,
},
["[DNT] Kha'damu Zone Tracking Aura"] = {
438286,
},
["Sombre présence"] = {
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
["Étincelle d’inspiration"] = {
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
["Festin de sang"] = {
438551,
1262230,
1262239,
},
["Jet de ferraille"] = {
438561,
},
["Véhicule endommagé"] = {
438572,
},
["[DNT] Give Trinket"] = {
438669,
},
["Coup de dracorouage"] = {
438704,
},
["Afflux du fourneau"] = {
438713,
438714,
438715,
438716,
},
["Proc effet passif Bombe ambulante (100 %)"] = {
438857,
439338,
439540,
},
["Patron : Robe cramoisie en soie"] = {
439084,
},
["Jambières noires en tisse-mage"] = {
439088,
439089,
},
["Patron : Ceinture terrestre en soie"] = {
439090,
},
["Patron : Épaulières cramoisies en soie"] = {
439092,
},
["Patron : Bottes de l’enchanteur"] = {
439096,
},
["Capuche d’enchanteur"] = {
439103,
},
["Patron : Masque du grand vaudou"] = {
439106,
},
["Patron : Robe du grand vaudou"] = {
439109,
},
["Patron : Brassards de gardien en cuir"] = {
439111,
},
["Patron : Ceinture de gardien"] = {
439113,
},
["Patron : Gants en écailles de tortue"] = {
439119,
},
["Plans : Gantelets en écailles dorées"] = {
439121,
},
["Plans : Bottes en écailles dorées"] = {
439123,
},
["Plans : Cuirasse en écailles dorées"] = {
439125,
},
["Plans : Camail en écailles dorées"] = {
439127,
},
["Plans : Épée large en acier lunaire"] = {
439129,
},
["Plans : Épaulières en écailles dorées"] = {
439131,
},
["Plans : Jambières en écailles dorées"] = {
439133,
},
["Réputation (Faction des marchands)"] = {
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
["Arbre de vie"] = {
439733,
439745,
439766,
},
["[DNT] Jump to Ground"] = {
439885,
},
["Surdose de radiations"] = {
439944,
},
["[DNT] Teleport Player Back To Crowd Pummeler's Platform"] = {
439947,
},
["Tuer, mutiler, saigner !"] = {
439958,
},
["Auto-réparation"] = {
440073,
},
["Lancer de rouage"] = {
440080,
440092,
440093,
},
["Mort soudaine"] = {
440113,
440114,
440495,
},
["[DNT] Despawn"] = {
440123,
},
["Imprégnation de lame"] = {
440236,
},
["S03 – Harmonisation et remplacement de passif – Prêtre ou prêtresse"] = {
440247,
},
["[DNT] Mechanical Unit Damage Reduction"] = {
440329,
},
["Viande fraîche"] = {
440484,
440493,
},
["Gravure de cape (Onde de choc)"] = {
440496,
},
["Salve améliorée"] = {
440520,
440561,
},
["Ingéniosité"] = {
440529,
440558,
},
["Attaque éclair"] = {
440531,
440533,
440564,
},
["Tempête, terre et feu"] = {
440569,
440633,
},
["Poigne de terre"] = {
1269433,
},
["Hurlements jumeaux"] = {
440589,
},
["Marche de l’esprit"] = {
440591,
440610,
},
["Chasse des Esprits"] = {
440593,
},
["Évolution de familier de chaman"] = {
440595,
},
["Bond spirituel"] = {
440605,
},
["Bouclier de piété"] = {
440789,
461291,
},
["Vindicateur"] = {
440666,
},
["Jugement vertueux"] = {
440672,
},
["Bouclier pas tout à fait divin de Scooty"] = {
440720,
},
["Choc et effroi"] = {
440791,
},
["Vengeance vertueuse"] = {
440794,
458885,
},
["Orbe gelé"] = {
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
["Chaudron de Zul’Farrak"] = {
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
["S03 – 50 – Début de quête de voleur/voleuse 45"] = {
440856,
},
["Décimation"] = {
440923,
},
["Armure infernale"] = {
440927,
},
["Marque du chaos"] = {
440925,
},
["Dégâts d’arme 03"] = {
440981,
},
["[DNT] S03 - GNO Raid - Crowd Pummeler - Platform Area Trigger Dummy Aura"] = {
441004,
},
["Chevaucher Kaiju"] = {
441100,
},
["Chevaucher Meka"] = {
441215,
},
["Pulsation de combat"] = {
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
["[DNT] S03 - 40 - Druid Teleport Trigger"] = {
441924,
},
["[DNT] Drained of Blood (Ghost)"] = {
442153,
},
["[DNT] Drained of Blood (Death)"] = {
442188,
},
["S03 – Harmonisation et remplacement de passif – Mage"] = {
442543,
},
["Spécialisation Épée"] = {
442813,
1257049,
},
["Spécialisation Armes d’hast"] = {
442892,
},
["Spécialisation magique"] = {
442893,
442894,
442895,
442896,
442897,
442898,
},
["Spécialisation Changement de forme"] = {
442901,
},
["Sauvé par la Lumière"] = {
442945,
},
["Je me sens bien mieux, merci !"] = {
442947,
},
["[DNT] Life Link"] = {
443014,
},
["Rayon rouge"] = {
443022,
},
["Lien de vie - 1. Initialisation"] = {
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
["Loyauté de bêta"] = {
443320,
},
["Corde d’escalade"] = {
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
["Invocation d’eau océanique"] = {
443634,
},
["Ken's Test Spell"] = {
443758,
},
["Infusion de sang"] = {
443848,
1238324,
},
["Débordement caustique"] = {
443930,
},
["Rituel de sang"] = {
443892,
1301299,
443895,
443999,
},
["Marées de sang"] = {
443916,
443917,
443923,
},
["Sang en ébullition"] = {
443944,
443945,
},
["[DNT] Emerald Decay Visuals"] = {
443976,
444313,
},
["Drain de sang"] = {
444139,
},
["Combat contre l’imposture"] = {
444368,
},
["Rugissement menaçant"] = {
444522,
},
["Activation de défenseur"] = {
444549,
},
["S03 - Flag Tracking Quest - Paladin 50 Quest -  Aeonas Traveling (DNT"] = {
444651,
},
["S03 - Un-Flag Tracking Quest - Paladin 50 Quest -  Aeonas Traveling (DNT"] = {
444652,
},
["Invocation de Balafreur"] = {
444747,
},
["Cauchemar d’émeraude"] = {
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
["Avatar d’Hakkar"] = {
444768,
444781,
444783,
444812,
444816,
},
["Création de rapport de terrain du bois de la Pénombre"] = {
444844,
},
["S03 - Flag Tracking Quest - Paladin 50 Quest -  Spoken to Aeonas in Felwood (DNT"] = {
444890,
},
["S03 - Flag Tracking Quest - Paladin 50 Quest -  Spoken to Gregory in Felwood (DNT"] = {
444891,
},
["Rituel d’ombre"] = {
444893,
},
["Larmes de sang"] = {
444904,
444906,
},
["Parasomnie"] = {
444935,
444938,
},
["Invocation de Loro"] = {
444960,
},
["Invocation de Hukku"] = {
444961,
},
["Invocation de Zul’Lor"] = {
444962,
},
["Invocation de Mijan"] = {
444963,
},
["Invocation de Zolo"] = {
444964,
},
["Renforcement de statue"] = {
444973,
444975,
},
["Destruction de statue"] = {
444987,
444991,
},
["Lumière et ombre"] = {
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
["Entrer dans le Rêve"] = {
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
["Haches tournoyantes"] = {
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
["Test – Talent de duel – Octroie des groupes de talents"] = {
445461,
},
["Air purifié – Don de sapta"] = {
445514,
},
["Diablotin en mission"] = {
445522,
},
["Éveil onirique"] = {
445527,
445530,
445532,
445544,
445545,
445548,
},
["Pluie acide"] = {
445567,
445573,
448244,
448245,
},
["Période de sommeil"] = {
445703,
},
["[DNT] Visual Knockback"] = {
445716,
},
["Vision de manifestations modérées"] = {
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
["Totem du serpent atal’ai"] = {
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
["Sommeil éternel"] = {
446034,
446138,
446144,
447554,
},
["Apprivoisement d’enfant Groddoc"] = {
446069,
446070,
},
["Fermeture de portail gangrené"] = {
446074,
},
["[DNT] Groddoc Matriarch Give Rune"] = {
446087,
},
["Harmonisation aux lignes telluriques"] = {
446088,
},
["Effet à déclenchement de Marteau de la géode"] = {
446094,
},
["S03 - Flag Tracking Quest - ST Professions -  Looted Purple Stone (DNT)"] = {
446096,
},
["Sacrifice au Loa du sang"] = {
446102,
},
["S03 - Flag Tracking Quest - ST Professions -  Spoken to Hannalah (DNT)"] = {
446120,
},
["S03 - Flag Tracking Quest - ST Professions -  Spoken to Alonso (DNT)"] = {
446160,
},
["Colère augmentée/Feu stellaire amélioré +3"] = {
446169,
},
["Bonus à la Salve de Guérison (-0,1 s au temps d’incantation)"] = {
446170,
},
["Plaques d’épaule d’effroi"] = {
446179,
},
["Mantelet de paranoïa"] = {
446183,
},
["Spallières hurleuses"] = {
446185,
},
["Garde-épaules cacophoniques en anneaux"] = {
446186,
},
["Garde-épaules d’épouvantement"] = {
446188,
},
["Protège-épaules d’obsession"] = {
446189,
},
["Mantelet gémissant en anneaux"] = {
446190,
},
["Espauliers maléfiques"] = {
446191,
},
["Membrane de sombre névrose"] = {
446192,
},
["Espauliers d’esprit fracturé"] = {
446193,
},
["Mantelet de la démence"] = {
446194,
},
["Protège-épaules des dérangés"] = {
446195,
},
["Apprendre Armement de cauchemar – Forge"] = {
446214,
},
["Apprendre Armement de cauchemar – Travail du cuir"] = {
446215,
},
["Apprendre Armement de cauchemar – Couture"] = {
446217,
},
["Flasque de cauchemars éternels"] = {
446226,
},
["Apprendre Armement de cauchemar – Alchimie"] = {
446229,
},
["Ascension du serpent"] = {
446231,
},
["Déclencheur d’ascension du serpent"] = {
446233,
},
["Protège-bras d’invocatrice alimentés par le Vide"] = {
446236,
},
["Protège-bras de tueur alimentés par le Vide"] = {
446237,
},
["Protège-bras de protecteur alimentés par le Vide"] = {
446238,
},
["Apprendre Armement de cauchemar – Ingénierie"] = {
446239,
},
["Cachet des rêves vivants"] = {
446243,
},
[" Apprendre Armement de cauchemar – Enchantement"] = {
446244,
},
["Éboulement"] = {
446267,
446269,
461464,
461465,
},
["Tueur de dragons 141"] = {
446278,
},
["Puissance d’attaque – Farouche (+78)"] = {
446282,
},
["Force implacable"] = {
446286,
},
["Faveur d’Élune"] = {
446288,
},
["Réveil des morts"] = {
446732,
449729,
},
["Puissance débridée"] = {
446303,
446305,
},
["Rugissement des failles"] = {
447397,
},
["Période de gelée"] = {
446311,
448526,
},
["Frénésie vaudou"] = {
446335,
449409,
},
["Totem de squelette atal’ai"] = {
446339,
},
["Haut-le-cœur répugnant"] = {
446696,
},
["S03 – Harmonisation et remplacement de passif – Chasseur ou chasseresse"] = {
446374,
},
["[DNT] Troll Object - Drum Death"] = {
446383,
},
["Surcroissance"] = {
446394,
},
["Animer la flamme"] = {
446661,
},
["Devoir du gardien"] = {
446448,
},
["Puissance d’attaque 15"] = {
446450,
},
["Armure ragenclume"] = {
446456,
},
["Gardien de la vie"] = {
446460,
},
["Gardien des esprits"] = {
446461,
},
["Couronne de feu"] = {
446466,
449011,
450085,
451398,
},
["Marque du gardien"] = {
446467,
},
["Création de rapport de terrain des Hinterlands"] = {
446515,
},
["Création de rapport de terrain d’Ashenvale"] = {
446516,
},
["Création de rapport de terrain de Feralas"] = {
446517,
},
["Mission terminée"] = {
446536,
},
["Création d’un rapport de surveillance sur la ferme des Yorgen"] = {
446552,
},
["Création d’un rapport de surveillance sur le verger Pourrissant"] = {
446553,
},
["Création d’un rapport de surveillance sur le tertre des ogres Vul’Gol"] = {
446555,
},
["Création d’un rapport de surveillance sur le Chant des forêts"] = {
446556,
},
["Création d’un rapport de surveillance sur Satyrnaar"] = {
446558,
},
["Création d’un rapport de surveillance sur le camp de bûcherons chanteguerre"] = {
446559,
},
["Création d’un rapport de surveillance sur Agol’watha"] = {
446562,
},
["Création d’un rapport de surveillance sur Shaol’watha"] = {
446563,
},
["Création d’un rapport de surveillance sur le rocher de l’Affût"] = {
446564,
},
["Création d’un rapport de surveillance sur Oneiros"] = {
446565,
},
["Création d’un rapport de surveillance sur les Colosses jumeaux"] = {
446566,
},
["Création d’un rapport de surveillance sur les ruines de Vent-du-Corbeau"] = {
446567,
},
["Récolte de rêve"] = {
446578,
},
["Pirouette vertigineuse"] = {
446586,
447301,
},
["Escorte terminée"] = {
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
["Purification du feu – Don de sapta"] = {
446607,
},
["Nettoyage de l’eau – Don de sapta"] = {
446609,
},
["Purge de la terre – Don de sapta"] = {
446610,
},
["Échos des corrompus"] = {
446628,
},
["Monnaie de secours"] = {
446631,
448156,
448160,
450005,
},
["Nettoyée"] = {
446640,
},
["S03 – Harmonisation et remplacement de passif – Guerrier ou guerrière"] = {
446658,
},
["Paysage onirique"] = {
446669,
446912,
},
["Siphon cauchemardesque"] = {
446677,
},
["[DNT] Morphaz Sleep Phase and Anim"] = {
446678,
},
["Esprit sanguinaire"] = {
446685,
},
["Angoisse du Rêve"] = {
446687,
},
["Ferveur de l’explorateur du temple"] = {
446695,
446698,
},
["Comète de vomi"] = {
446697,
},
["Ça pue !"] = {
446720,
},
["[DNT] Turn Player Into Bones"] = {
446721,
},
["Tueur de dragons 36"] = {
446727,
},
["[DNT] Dream Fog"] = {
446762,
},
["Vieille clé"] = {
446838,
},
["S03 – Harmonisation et remplacement de passif – Toutes les classes"] = {
446847,
},
["Jarre de mojo cauchemardesque"] = {
446851,
},
["Défi du totem"] = {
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
["Déchiffrer les notes"] = {
447051,
},
["[DNT] Head of the Obliterator"] = {
447138,
},
["[DNT] Backfire"] = {
447238,
},
["Tueur de dragons 24"] = {
447255,
},
["Invocation d’un diablotin ardent"] = {
447256,
447260,
447297,
447298,
447299,
447300,
},
["Air chargé"] = {
447259,
},
["Corruption de satyre"] = {
447483,
1217128,
1217988,
1218576,
},
["Pris de vertige"] = {
447544,
},
["[DNT]Jabbey Give Rune"] = {
447551,
},
["[DNT] Trigger Bat Chest Trap"] = {
447553,
},
["Éveil de marcheur des bois malade"] = {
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
["Feu gangrené immortel"] = {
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
["Flacon des rêves troublés"] = {
448085,
},
["Invocation de jeune araignée aiguillon"] = {
448106,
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
["Aura de parade"] = {
448308,
},
["Invocation d’un élémentaire de feu"] = {
448323,
1317170,
},
["Critique augmenté 2 – Tout"] = {
448324,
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
["Vision du Vide"] = {
449006,
},
["Conférer Vision du Vide"] = {
449007,
},
[" DNT Teach EoV"] = {
449008,
},
["Fire Crown"] = {
449014,
},
["Teleport"] = {
449162,
449165,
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
["Hors limites"] = {
449825,
471149,
1235570,
},
["Malveillance"] = {
449919,
1310949,
},
["Foi et magie"] = {
449921,
},
["Lacérations à la chaîne"] = {
449924,
449925,
},
["Griffes précises"] = {
449926,
},
["Corruption de sang"] = {
449927,
},
["Rêveur exilé"] = {
449929,
},
["Pluies d’émeraude"] = {
449930,
},
["Force ardente"] = {
449931,
},
["Chances de coup critique des sorts"] = {
449933,
461953,
},
["Troll Object - Candle Display"] = {
449958,
},
["Attaque supplémentaire"] = {
449970,
},
["Blocage infrangible"] = {
449974,
449975,
},
["Libram de la sainte rapidité"] = {
449982,
461294,
},
["Troll Object - Slab Display"] = {
449990,
},
["Troll Object - Mask Display"] = {
449994,
},
["Étincelle d’ombre"] = {
450012,
450013,
},
["Découpe rapide"] = {
450083,
450084,
},
["Coups fatals"] = {
450403,
462653,
462654,
462656,
462657,
462658,
},
["Appel de Sul’thraze"] = {
450409,
},
["S03 – Puissance d’attaque 40, dégâts des sorts 23, soins 40 – Coeur-sauvage"] = {
450512,
},
["S03 – Puissance d’attaque 40, soins 32 – Sancteforge"] = {
450516,
},
["S03 – Puissance d’attaque 40, dégâts des sorts 23, soins 44 – Les Éléments"] = {
450517,
},
["S03 – Déclenchement de mana lors de l’incantation – Tenue de parade de magistère"] = {
450527,
},
["S03 – Déclenchement de mana lors de l’incantation – Habits du dévot"] = {
450576,
},
["S03 – Déclenchement de mana lors de l’incantation – Armure de bestiaire"] = {
450577,
},
["S03 – Déclenchement de soins lors de l’incantation – Grande tenue de Brume-funeste"] = {
450585,
},
["Invocation d’un personnage-joueur"] = {
450588,
},
["Objet – Déclenchement de Colère du croisé – Armure de Sancteforge"] = {
450625,
},
["Objet – Déclenchement de La tempête furieuse"] = {
450626,
},
["Désactiver Transfert"] = {
450804,
},
["Désactiver Frappe-ténèbres"] = {
450811,
},
["Tenir le bock"] = {
450849,
},
["Boire le bock"] = {
450851,
},
["Jeter le bock"] = {
450874,
450881,
},
["Crée une carte perforée jaune"] = {
451092,
},
["Disparition du lanceur"] = {
451227,
},
["Espauliers hurlants en anneaux"] = {
451706,
},
["[DNT] Threat Drop"] = {
451730,
},
["Invocation de gardien émeraude"] = {
452285,
},
["Bienfait de l’eau"] = {
452454,
453081,
469210,
},
["Bienfait de l’air"] = {
452456,
},
["Bienfait du feu"] = {
452460,
469209,
},
["Bienfait de la terre"] = {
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
["Forme astrale"] = {
453482,
},
["S03 – JcJ – Aura de réduction de dégâts"] = {
453593,
},
["Spécialisation Combat farouche"] = {
453622,
},
["Destination : Vosh’Aranas"] = {
454204,
},
["Destination : Cen’gar"] = {
454207,
},
["Destination : Niskara"] = {
454208,
},
["Destination : Zzalrukh"] = {
454209,
},
["Destination : Evasilier"] = {
454210,
},
["Effet de déclenchement de noyau d’obsidienne en fusion"] = {
455595,
},
["[DNT] Swim Area Trigger"] = {
455823,
},
["S03 – Objet – P1 – Druide – Bonus Équilibre 2P"] = {
455852,
},
["S03 – Objet – P1 – Druide – Bonus Équilibre 4P"] = {
455858,
},
["S03 – Objet – P1 – Druide – Bonus Équilibre 6P"] = {
455859,
},
["S03 – Objet – P1 – Druide – Bonus Farouche 2P"] = {
455864,
},
["S03 – Objet – P1 – Druide – Bonus Farouche 4P"] = {
455872,
},
["S03 – Objet – P1 – Druide – Bonus Farouche 6P"] = {
455873,
},
["Rugissement continu"] = {
455903,
},
["Frappe décisive"] = {
455987,
455989,
461330,
},
["Piétinement de tonnerre"] = {
455991,
457614,
459290,
469878,
470103,
},
["Choc de croissant"] = {
455994,
457613,
461352,
},
["Puissance supérieure"] = {
456010,
},
["S03 – Objet – P1 – Druide – Bonus Restauration 2P"] = {
456194,
},
["S03 – Objet – P1 – Druide – Bonus Restauration 4P"] = {
456222,
},
["Éruption de mana"] = {
456224,
457479,
457480,
1303603,
},
["S03 – Objet – P1 – Druide – Bonus Restauration 6P"] = {
456322,
},
["S03 – Objet – P1 – Druide – Bonus Gardien 2P"] = {
456325,
},
["S03 – Objet – P1 – Druide – Bonus Gardien 4P"] = {
456328,
},
["S03 – Objet – P1 – Druide – Bonus Gardien 6P"] = {
456332,
},
["S03 – Objet – P1 – Chasseur – Bonus à distance 2P"] = {
456337,
},
["S03 – Objet – P1 – Chasseur – Bonus de mêlée 4P"] = {
456341,
},
["Tueur de démons"] = {
456352,
},
["Tueur de géants"] = {
456360,
},
["Tueur d’humanoïdes"] = {
456361,
},
["S03 – Objet – P1 – Chasseur – Bonus à distance 6P"] = {
456379,
},
["S03 – Objet – P1 – Chasseur – Bonus de mêlée 2P"] = {
456389,
},
["Traque"] = {
456393,
},
["S03 – Objet – P1 – Chasseur – Bonus de mêlée 6P"] = {
456394,
},
["S03 – Objet – P1 – Mage – Bonus de dégâts 2P"] = {
456396,
},
["S03 – Objet – P1 – Mage – Bonus de dégâts 4P"] = {
456398,
},
["S03 – Objet – P1 – Mage – Bonus de dégâts 6P"] = {
456402,
},
["S03 – Objet – P1 – Mage – Bonus de soigneur 2P"] = {
456404,
},
["Fin d’une époque"] = {
457870,
},
["S03 – Objet – P1 – Mage – Bonus de soigneur 4P"] = {
456477,
},
["S03 – Objet – P1 – Mage – Bonus de soigneur 6P"] = {
456481,
},
["S03 – Objet – P1 – Paladin – Bonus Sacré 2P"] = {
456488,
},
["S03 – Objet – P1 – Paladin – Bonus Rétribution 4P"] = {
456489,
},
["S03 – Objet – P1 – Paladin – Bonus Sacré 6P"] = {
456492,
},
["S03 – Objet – P1 – Paladin – Bonus Rétribution 2P"] = {
456494,
},
["S03 – Objet – P1 – Paladin – Bonus Rétribution 6P"] = {
456533,
},
["S03 – Objet – P1 – Paladin – Bonus Protection 2P"] = {
456536,
},
["S03 – Objet – P1 – Paladin – Bonus Protection 4P"] = {
456538,
},
["S03 – Objet – P1 – Paladin – Bonus Protection 6P"] = {
456541,
},
["S03 – Objet – P1 – Prêtre – Bonus de soigneur 2P"] = {
456545,
},
["S03 – Objet – P1 – Prêtre – Bonus de soigneur 4P"] = {
456546,
},
["S03 – Objet – P1 – Prêtre – Bonus de soigneur 6P"] = {
456547,
},
["S03 – Objet – P1 – Prêtre – Bonus Ombre 2P"] = {
456548,
},
["[DNT] Ice Chains Effect"] = {
456635,
},
["Dissipation de chaînes"] = {
456677,
},
["[DNT] Dispel Chains Trigger"] = {
456692,
},
["[DNT] Frijidar Scale"] = {
456694,
456695,
},
["Dérobéclat – Échanger des âmes contre la rune"] = {
456740,
},
["Immunité diplomatique"] = {
456881,
461256,
},
["[DNT] Spawn Regurgitated Carrion"] = {
457097,
},
["[DNT] Poison Dummy Visual"] = {
457107,
},
["S03 – Objet – P1 – Prêtre – Bonus Ombre 4P"] = {
457322,
},
["S03 – Objet – P1 – Paladin – Bonus Sacré 4P"] = {
457323,
},
["S03 – Objet – P1 – Chasseur – Bonus à distance 4P"] = {
457324,
},
["S03 – Objet – P1 – Prêtre – Bonus Ombre 6P"] = {
457325,
},
["S03 – Objet – P1 – Voleur – Bonus de dégâts 2P"] = {
457329,
},
["S03 – Objet – P1 – Voleur – Bonus de dégâts 4P"] = {
457339,
},
["S03 – Objet – P1 – Voleur – Bonus de dégâts 6P"] = {
457344,
},
["S03 – Objet – P1 – Voleur – Bonus de tank 2P"] = {
457349,
},
["S03 – Objet – P1 – Voleur – Bonus de tank 4P"] = {
457440,
},
["S03 – Objet – P1 – Voleur – Bonus de tank 6P"] = {
457464,
},
["Résilient"] = {
457469,
},
["S03 – Objet – P1 – Chaman – Bonus Élementaire/Amélioration/Restauration 2P"] = {
457475,
},
["S03 – Objet – P1 – Chaman – Bonus Restauration 4P"] = {
457478,
},
["S03 – Objet – P1 – Chaman – Bonus Restauration 6P"] = {
457494,
},
["S03 – Objet – P1 – Chaman – Bonus Amélioration 4P"] = {
457530,
},
["S03 – Objet – P1 – Chaman – Bonus Amélioration 6P"] = {
457532,
},
["S03 – Objet – P1 – Chaman – Bonus de tank 2P"] = {
457540,
},
["S03 – Objet – P1 – Chaman – Bonus de tank 4P"] = {
457541,
},
["S03 – Objet – P1 – Chaman – Bonus de tank 6P"] = {
457544,
},
["S03 – Objet – P1 – Démoniste – Bonus de dégâts 2P"] = {
457548,
},
["S03 – Objet – P1 – Démoniste – Bonus de dégâts 4P"] = {
457549,
},
["S03 – Objet – P1 – Démoniste – Bonus de dégâts 6P"] = {
457553,
},
["Mage de Givre novice – Recevoir des notes de sorts déchirées"] = {
457559,
457560,
457561,
457563,
},
["S03 – Objet – P1 – Démoniste – Bonus de tank 2P"] = {
457571,
},
["S03 – Objet – P1 – Démoniste – Bonus de tank 4P"] = {
457572,
},
["S03 – Objet – P1 – Démoniste – Bonus de tank 6P"] = {
457642,
},
["S03 – Objet – P1 – Guerrier – Bonus de tank 2P"] = {
457645,
},
["S03 – Objet – P1 – Guerrier – Bonus de tank 4P"] = {
457646,
},
["Fureur intérieure"] = {
457648,
},
["S03 – Objet – P1 – Guerrier – Bonus de tank 6P"] = {
457651,
},
["S03 – Objet – P1 – Guerrier – Bonus de dégâts 2P"] = {
457652,
},
["S03 – Objet – P1 – Guerrier – Bonus de dégâts 4P"] = {
457697,
},
["Échos de Posture défensive"] = {
457699,
},
["Échos de Posture de combat"] = {
457706,
},
["Échos de Posture berserker"] = {
457708,
},
["Perspectives défensives"] = {
457814,
},
["Perspectives de combat"] = {
457816,
},
["Perspectives de berserker"] = {
457817,
},
["Échos de Posture du gladiateur"] = {
457819,
},
["S03 – Objet – P1 – Guerrier – Bonus de dégâts 6P"] = {
457820,
},
["Excès de confiance"] = {
457851,
},
["[DNT] Stratholme Puzzle Aura"] = {
458176,
},
["Visuel de ver des sables (submergé)"] = {
458321,
},
["[DNT] Juvenile Sandworm - Burrow"] = {
458354,
},
["Balise de suivi de quête"] = {
458355,
459107,
461335,
461336,
468469,
469247,
1229332,
},
["[DNT] Juvenile Sandworm - Summon Dirt Mound"] = {
458392,
},
["Éruption"] = {
458407,
},
["Traqueur"] = {
458403,
},
["Balise astrale"] = {
458488,
461575,
},
["Minuit infini"] = {
466256,
},
["[DNT] Stratholme Clue Active"] = {
458808,
},
["[DNT] Stratholme Clue Failed"] = {
458809,
},
["Chaleur étouffante"] = {
458841,
460865,
1269957,
},
["Chaleur ardente"] = {
458842,
},
["Chaleur du magma"] = {
458843,
},
["Josh's General Phase and Zone Aura Update"] = {
458888,
},
["Interruption"] = {
458965,
459005,
459163,
461080,
},
["Bombe de sable"] = {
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
["Feux d’artifice"] = {
459153,
461477,
1234895,
1252026,
},
["Amortisseurs de force"] = {
459165,
464743,
},
["Renvoyer l’écuyer"] = {
459173,
},
["Gaine de soutien avec boulons d’ancrage"] = {
459197,
},
["Appareil de pressage en tandem flexible"] = {
459198,
462467,
},
["Système omni-champ avec loquet de rabat"] = {
459200,
},
["Déplacement entre les réalités"] = {
459280,
},
["Activation des grappins auxiliaires de lutte contre le sabotage"] = {
459293,
},
["Spécialisation Défense"] = {
459312,
},
["[DNT] Edu Copperbolt - Give Sonar"] = {
459340,
},
["Chauve-souris suspendue"] = {
459360,
},
["Sable grondant"] = {
459467,
459481,
},
["[DNT] Summon Sandworm"] = {
459487,
},
["Crochets-tranchants autonomes"] = {
459498,
},
["Durée de Coupure d’ailes"] = {
459584,
},
["Moissonnage"] = {
459591,
459592,
},
["Résolution d’errance"] = {
459610,
},
["Victoire astrale"] = {
459611,
},
["Victoire astrale parfaite"] = {
459612,
461355,
},
["Détermination"] = {
459614,
459615,
463000,
1237976,
},
["Rythme de guerre"] = {
459616,
},
["L’héritage de la bravoure"] = {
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
["Nage"] = {
459692,
},
["Technique raciale de prêtre"] = {
459695,
},
["Éclats stellaires"] = {
459705,
},
["Grâce d’Elune"] = {
459706,
},
["Rumsey chaud à la crème"] = {
459736,
461323,
},
["Invocation d’Heliath"] = {
460001,
},
["Agitation volcanique"] = {
460060,
},
["Cri spectral"] = {
460084,
460086,
},
["Brise-Guerre"] = {
460087,
},
["Combo mortel"] = {
460119,
460122,
460123,
},
["Boulet de démolition"] = {
460143,
460145,
460152,
460160,
460170,
460199,
},
["Tourbillon renversant"] = {
460144,
},
["Détermination de défenseur"] = {
460171,
460200,
462230,
},
["Sacrifice lige d’ombre - Donner la note"] = {
460195,
},
["Valeur de blocage 17"] = {
460229,
},
["Tempête spirituelle"] = {
460248,
460254,
},
["Lumière chatoyante"] = {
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
["Nova du Néant"] = {
460401,
},
["Coup de pied kérosène"] = {
460403,
463168,
},
["Flammes de gangre-carburant."] = {
460406,
},
["Couperet du Chaos"] = {
460585,
460591,
461383,
461384,
461396,
},
["Brouillard enveloppant"] = {
460545,
},
["Explosion de champignon"] = {
460557,
460560,
},
["(DNT) Despawn Animation"] = {
460567,
},
["Invocation d’un Champignon de l’effroi"] = {
460577,
},
["Graine de l’effroi"] = {
460607,
},
["Invocation d’un Flagellant de l’effroi"] = {
460612,
460676,
},
["(DNT) Pyranis Add Fog Stealth"] = {
460631,
},
["[DNT] Pyranis Fog"] = {
460654,
},
["Arbrisseau empoisonné"] = {
460664,
},
["Invocation d’une Graine de l’effroi"] = {
460666,
},
["Rage tendre"] = {
460703,
},
["Fureur de Mannoroth"] = {
460764,
},
["Tiré des cendres"] = {
460842,
},
["Attirement ardent"] = {
460845,
460975,
461027,
461028,
461035,
461038,
461046,
461055,
},
["En feu"] = {
460846,
460912,
},
["(DNT) Create Magma Pool"] = {
460851,
},
["Renvoi de magie"] = {
460856,
},
["Broyage de pierres"] = {
460866,
461345,
},
["Montée en température"] = {
460878,
},
["Flamboiement"] = {
460880,
462543,
462546,
462548,
},
["Explosion d’énergie"] = {
460886,
},
["Tremblement harmonique"] = {
460887,
462560,
462563,
},
["Cœur de braise"] = {
460895,
},
["Cœur de cendre"] = {
460898,
462685,
},
["Courant glacial"] = {
460899,
465108,
},
["Puissance de Hurlevent"] = {
460939,
460940,
1304678,
},
["Résistance au Feu augmentée : 25"] = {
460962,
},
["[DNT] Calyx - Complete Quest"] = {
460989,
},
["Entraves ardentes"] = {
461019,
},
["Cri fracassant"] = {
461043,
},
["(DNT) Check for dead Protectors"] = {
461061,
461069,
461075,
},
["Invocation d’un chien du magma"] = {
461131,
},
["Marque de Korth’azz"] = {
461155,
1226221,
},
["Main d’injustice"] = {
461165,
},
["Sang chaud"] = {
461196,
},
["Éruption !"] = {
461197,
},
[" [DNT] Arcane Barrage"] = {
461239,
},
["Retour de Magmadar"] = {
461268,
461270,
},
["Libram du consacré"] = {
461290,
},
["Libram du dévoué"] = {
461309,
},
["Égide fumante"] = {
461302,
461303,
},
["Serment de protection"] = {
461313,
},
["Chaos Chopper"] = {
461402,
},
["[DNT] Give Rune"] = {
461407,
},
["Obsession"] = {
461470,
},
["Augmente les soins de 76"] = {
461569,
},
["+500 points de vie"] = {
461571,
},
["[DNT] Idol of the Huntress Dummy"] = {
461643,
},
["Éclat des dieux"] = {
461698,
},
["Faucheuse spinale"] = {
461699,
},
["Dévastation du Destructeur"] = {
461761,
462160,
462222,
462224,
462225,
462226,
},
["Depuis les terres de Feu"] = {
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
["Augmente les soins de 112"] = {
461951,
},
["Augmente les dégâts d’ombre de 75"] = {
461956,
},
["(DNT) Hellscream Change Color"] = {
462050,
},
["(DNT) Summon Thorn Stalker"] = {
462059,
},
["Jambières en écailles de dragon bleu affûtées"] = {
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
["Entaille de traqueur de l’ombre"] = {
462586,
},
["Lancer la quête"] = {
462594,
},
["(DNT) Ash and Cinder Cover Spell"] = {
462634,
},
["S03 – Harmonisation et remplacement de passif – Chasseur"] = {
462659,
},
["(DNT) Remove Heart Buffs"] = {
462701,
},
["[DNT] Teleport to Tainted Scar Exterior"] = {
462744,
},
["Tueur d’élémentaire 75"] = {
462746,
},
["[DNT] Demon Fall Canyon Portal Effect"] = {
462781,
462787,
},
["S03 – Harmonisation et remplacement de passif – Paladin"] = {
462814,
466503,
},
["(DNT) Heat Level 25 Screen Effect"] = {
462831,
},
["Retentissement"] = {
462832,
462834,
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
["Cape d’ombre"] = {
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
["Tacticien"] = {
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
["Rendre tous les points de vie"] = {
465191,
},
["(DNT) Core Hound Summon Stalker"] = {
465273,
},
["(DNT) Dual Spec"] = {
465546,
},
["Création d’accessoires de campement"] = {
465626,
},
["Clean Up Quel'Serrar Era to SoD [DNT]"] = {
465693,
},
["Test d’invocation d’une créature de type Boss"] = {
465779,
},
["Disparition de survie en Berceau-de-l’Hiver"] = {
465841,
},
["Création d’accessoires de campement – Tapis en fourrure"] = {
465944,
},
["Création d’accessoires de campement – Petit feu de camp"] = {
465945,
},
["Création d’accessoires de campement – Étal de viande"] = {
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
["Repéré !"] = {
466062,
},
["Épreuve de bronze"] = {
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
["Vrilles d’air"] = {
466270,
466272,
},
["Épreuve rouge"] = {
466261,
},
["Épreuve bleue"] = {
466277,
},
["(DNT) Experimental AoE - Spell School Check"] = {
466307,
},
["(DNT) Experimental Boss Buff - Strength"] = {
466312,
},
["Épreuve verte"] = {
466416,
},
["Bassin toxique"] = {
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
["Fumée"] = {
1310387,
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
["Essence rouge"] = {
467012,
},
["Essence bleue"] = {
467013,
},
["Essence verte"] = {
467015,
},
["Bénédiction de Bethekk"] = {
467042,
467049,
},
["Essence noire"] = {
467045,
467047,
},
["S03 – Item – T2 – Druid – Balance 2P Bonus"] = {
467077,
},
["S03 – Item – T2 – Druid – Balance 4P Bonus"] = {
467084,
},
["[DNT] Elsewhen Torch Active"] = {
467085,
},
["Puissance astrale"] = {
467088,
},
["S03 – Item – T2 – Druid – Balance 6P Bonus"] = {
467090,
},
["Bénédiction de Hir’eek"] = {
467101,
},
["Bénédiction de Shirvallah"] = {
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
["Frappe-coeur"] = {
467146,
},
["Hybrid Healing/Spell Dam 66/22"] = {
467166,
},
["S03 – Item – T2- Druid – Restoration 4P Bonus"] = {
467203,
},
["S03 – Item – T2- Druid – Restoration 6P Bonus"] = {
467205,
},
["S03 – Item – T2- Druid – Restoration 6P Bonus Moonkin Effect"] = {
467206,
},
["S03 – Item – T2- Druid – Feral 2P Bonus"] = {
467207,
},
["S03 – Item – T2- Druid – Feral 4P Bonus"] = {
467208,
},
["S03 – Item – T2- Druid – Feral 4P Bonus Tiger’s Fury Effect"] = {
467209,
},
["S03 – Item – T2- Druid – Feral 6P Bonus"] = {
467211,
},
["S03 – Item – T2- Druid – Guardian 2P Bonus"] = {
467216,
},
["S03 – Item – T2- Druid – Guardian 2P Bonus Maul Effect"] = {
467217,
},
["S03 – Item – T2- Druid – Guardian 4P Bonus"] = {
467221,
},
["S03 – Item – T2- Druid – Guardian 6P Bonus"] = {
467227,
},
["S03 – Item – T2- Hunter – Ranged 2P Bonus"] = {
467235,
},
["Bénédiction de Shadra"] = {
467259,
467269,
},
["[DNT] Elsewhen Torch Control - Periodic"] = {
467264,
},
["Invocation de soigneur de tempête"] = {
467265,
467266,
467267,
467268,
},
["Tempête"] = {
467457,
},
["Invocation d’un rejeton de Shadra"] = {
467276,
467290,
},
["[DNT] Elsewhen Torch Control - Target Player"] = {
467282,
},
["S03 – Item – T2- Hunter – Ranged 4P Bonus"] = {
467312,
},
["Hybrid Healing/Spell Dam 35/12"] = {
467318,
},
["S03 – Item – T2- Hunter – Ranged 6P Bonus"] = {
467326,
},
["S03 – Item – T2- Hunter – Melee 2P Bonus"] = {
467329,
},
["Hybrid Healing/Spell Dam 64/22"] = {
467330,
},
["Frappes rusées"] = {
467331,
},
["Hybrid Healing/Spell Dam 77/26"] = {
467332,
},
["S03 – Item – T2- Hunter – Melee 4P Bonus"] = {
467333,
},
["S03 – Item – T2- Hunter – Melee 6P Bonus"] = {
467334,
},
["Vol rouge"] = {
467362,
},
["Vol vert"] = {
467363,
},
["Invocation de Tempêtes"] = {
467382,
467450,
467451,
467452,
},
["S03 – Item – T2 – Mage – Damage 2P Bonus"] = {
467387,
},
["S03 – Item – T2 – Mage – Damage 4P Bonus"] = {
467388,
},
["S03 – Item – T2 – Mage – Damage 6P Bonus"] = {
467399,
},
["S03 – Item – T2 – Mage – Healer 2P Bonus"] = {
467401,
},
["S03 – Item – T2 – Mage – Healer 4P Bonus"] = {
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
["Renvoi instantané du familier"] = {
467480,
},
["[DNT] Tempest Tracking"] = {
467488,
},
["Feu de brousse"] = {
467491,
},
["S03 – Item – T2 – Mage – Healer 6P Bonus"] = {
467494,
},
["S03 – Item – T2 – Paladin – Holy 2P Bonus"] = {
467506,
},
["S03 – Item – T2 – Paladin – Holy 4P Bonus"] = {
467507,
},
["S03 – Item – T2 – Paladin – Holy 6P Bonus"] = {
467513,
},
["S03 – Item – T2 – Paladin – Retribution 2P Bonus"] = {
467518,
},
["S03 – Item – T2 – Paladin – Retribution 4P Bonus"] = {
467526,
},
["S03 – Item – T2 – Paladin – Retribution 6P Bonus"] = {
467529,
},
["Rugissement de l’animiste"] = {
468322,
},
["S03 – Item – T2 – Paladin – Protection 2P Bonus"] = {
467531,
},
["S03 – Item – T2 – Paladin – Protection 4P Bonus"] = {
467532,
},
["S03 – Item – T2 – Paladin – Protection 6P Bonus"] = {
467536,
},
["S03 – Item – T2 – Priest – Healer 2P Bonus"] = {
467539,
},
["Délivrance"] = {
467543,
},
["S03 – Item – T2 – Priest – Healer 4P Bonus"] = {
467544,
},
["Repoussement de Secousse"] = {
467545,
},
["Hybrid Healing/Spell Dam 75/25"] = {
467549,
},
["Hybrid Healing/Spell Dam 44/15"] = {
467550,
},
["La Tempête"] = {
467554,
},
["S03 – Item – T2 – Priest – Healer 6P Bonus"] = {
467586,
},
["S03 – Item – T2 – Priest – Shadow 2P Bonus"] = {
467604,
},
["S03 – Item – T2 – Priest – Shadow 4P Bonus"] = {
467608,
},
["S03 – Item – T2 – Priest – Shadow 6P Bonus"] = {
467624,
},
["Hybrid Healing/Spell Dam 33/11"] = {
467647,
},
["Hybrid Healing/Spell Dam 22/8"] = {
467651,
},
["S03 – Item – T2 – Rogue – Damage 2P Bonus"] = {
467708,
},
["Arrêtez !"] = {
467732,
467747,
},
["S03 – Item – T2 – Rogue – Damage 4P Bonus"] = {
467737,
},
["S03 – Item – T2 – Rogue – Damage 6P Bonus"] = {
467739,
},
["Déclenchement de la bénédiction primordiale"] = {
467743,
},
["S03 – Item – T2 – Rogue – Tank 2P Bonus"] = {
467746,
},
["Allez !"] = {
467764,
467765,
},
["S03 – Item – T2 – Rogue – Tank 4P Bonus"] = {
467797,
},
["S03 – Item – T2 – Rogue – Tank 6P Bonus"] = {
467803,
},
["S03 – Item – T2 – Shaman – Restoration 2P Bonus"] = {
467804,
},
["Fatalité"] = {
467805,
1222487,
1249725,
},
["S03 – Item – T2 – Shaman – Restoration 4P Bonus"] = {
467809,
},
["S03 – Item – T2 – Shaman – Restoration 6P Bonus"] = {
467814,
},
["S03 – Item – T2 – Shaman – Elemental 2P Bonus"] = {
467818,
},
["S03 – Item – T2 – Shaman – Elemental 4P Bonus"] = {
467823,
},
["Hybrid Healing/Spell Dam 29/10"] = {
467828,
},
["Hybride soins/dég sorts 15/5"] = {
467830,
},
["Hallebarde de châtiment"] = {
467835,
},
["S03 – Item – T2 – Shaman – Elemental 6P Bonus"] = {
467863,
},
["Réinitialisation de la quête périodique"] = {
467873,
},
["S03 – Item – T2 – Shaman – Enhancement 2P Bonus"] = {
467877,
},
["S03 – Item – T2 – Shaman – Enhancement 4P Bonus"] = {
467879,
},
["Furie-des-tempêtes"] = {
467880,
},
["S03 – Item – T2 – Shaman – Enhancement 6P Bonus"] = {
467882,
},
["Va chercher !"] = {
467883,
467884,
467885,
},
["S03 – Item – T2 – Shaman – Tank 2P Bonus"] = {
467889,
},
["Pierre magique – Afficher"] = {
467896,
},
["[DNT] Lightning Strike"] = {
467899,
},
["S03 – Item – T2 – Shaman – Tank 4P Bonus"] = {
467909,
},
["S03 – Item – T2 – Shaman – Tank 6P Bonus"] = {
467916,
},
["S03 – Item – T2 – Warlock – Damage 2P Bonus"] = {
467917,
},
["S03 – Item – T2 – Warlock – Damage 4P Bonus"] = {
467983,
},
["S03 – Item – T2 – Warlock – Damage 6P Bonus"] = {
467988,
},
["Aspect de Mar’li"] = {
467999,
},
["Aspect d’Arlokk"] = {
468001,
468488,
468491,
468492,
},
["Invocation d’un rejeton de Mar’li"] = {
468017,
},
["S03 – Item – T2 – Warlock – Tank 2P Bonus"] = {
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
["S03 – Item – T2 – Warlock – Tank 4P Bonus"] = {
468046,
468048,
},
["Fire Puzzle Area Trigger"] = {
468049,
},
["Frost Puzzle Area Trigger"] = {
468050,
},
["S03 – Item – T2 – Warlock – Tank 6P Bonus"] = {
468061,
},
["S03 – Item – T2 – Warrior – Protection 2P Bonus"] = {
468065,
},
["Ivresse du combat"] = {
468066,
469260,
},
["S03 – Item – T2 – Warrior – Protection 4P Bonus"] = {
468067,
},
["S03 – Item – T2 – Warrior – Protection 6P Bonus"] = {
468069,
},
["S03 – Item – T2 – Warrior – Damage 2P Bonus"] = {
468072,
},
["Tueur de bêtes 99"] = {
468165,
},
["Tueur de dragons 60"] = {
468166,
},
["Tueur de démon 141"] = {
468175,
},
["Coup reçu"] = {
468181,
},
["Effet de frénésie"] = {
468183,
},
["Viens ici !"] = {
468197,
468198,
468594,
},
["Hybrid Healing/Spell Dam 59/20"] = {
468224,
},
["S03 – Objet – P2 – Guerrier – Bonus de dégâts 4P"] = {
468235,
},
["S03 – Objet – P2 – Guerrier – Bonus de dégâts 6P"] = {
468236,
},
["Valxx Craqueplume – Recevoir le parchemin de guérison spatiale mineure"] = {
468240,
},
["Lames-jumelles des Hakkari"] = {
468255,
468256,
},
["Dégâts du familier augmentés +3 %"] = {
468267,
},
["Dégâts du familier augmentés +2 %"] = {
468269,
},
["Dégâts du familier augmentés +1 %"] = {
468271,
},
["Chances de toucher avec les sorts du sacré augmentées 3"] = {
468275,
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
["Caresse de l’animiste"] = {
468312,
},
["Équilibre de l’animiste"] = {
468316,
},
["Fureur de l’animiste"] = {
468320,
},
["Appel de l’épervier"] = {
468324,
},
["Sceau du syncrétiste"] = {
468327,
},
["Cachet du syncrétiste"] = {
468329,
},
["Écu du syncrétiste"] = {
468331,
},
["Emblème du syncrétiste"] = {
468336,
},
["Malédiction prophétique"] = {
468343,
},
["Caresse de la mort"] = {
468345,
},
["Avancée de la mort"] = {
468348,
},
["Caresse du vaudouisan"] = {
468350,
},
["Linceul du vaudouisan"] = {
468352,
},
["Charme du vaudouisan"] = {
468358,
},
["Vigilance du vaudouisan"] = {
468361,
},
["Malédiction vaudou"] = {
468367,
},
["Présence de la vaillance"] = {
468375,
},
["Invocation d’un calice de la renaissance"] = {
468381,
},
["Fureur de l’épervier"] = {
468382,
},
["S03 – Item – ZG – Druid – Balance 2P Bonus"] = {
468395,
},
["S03 – Item – ZG – Mage – Frost 2P Bonus"] = {
468397,
},
["S03 – Item – ZG – Priest – Discipline 2P Bonus"] = {
468398,
},
["S03 – Item – ZG – Warlock – Demonology 2P Bonus"] = {
468400,
},
["S03 – Item – ZG – Paladin – Caster 2P Bonus"] = {
468401,
},
["S03 – Item – ZG – Hunter – Beastmaster 2P Bonus"] = {
468407,
},
["S03 – Item – ZG – Rogue – Dagger 2P Bonus"] = {
468409,
},
["S03 – Item – ZG – Shaman – Tank 2P Bonus"] = {
468411,
},
["S03 – Item – ZG – Warrior – Gladiator 2P Bonus"] = {
468412,
},
["S03 – Item – ZG – Druid – Balance 3P Bonus"] = {
468415,
},
["S03 – Item – ZG – Druid – Balance 5P Bonus"] = {
468416,
},
["S03 – Item – ZG – Hunter – Beastmaster 3P Bonus"] = {
468417,
},
["S03 – Item – ZG – Hunter – Beastmaster 5P Bonus"] = {
468418,
},
["S03 – Item – ZG – Mage – Frost 3P Bonus"] = {
468425,
},
["S03 – Item – ZG – Mage – Frost 5P Bonus"] = {
468427,
},
["S03 – Item – ZG – Paladin – Caster 3P Bonus"] = {
468428,
},
["S03 – Item – ZG – Paladin – Caster 5P Bonus"] = {
468431,
},
["S03 – Item – ZG – Priest – Discipline 3P Bonus"] = {
468433,
},
["S03 – Item – ZG – Priest – Discipline 5P Bonus"] = {
468434,
},
["S03 – Item – ZG – Rogue – Dagger 3P Bonus"] = {
468436,
},
["S03 – Item – ZG – Rogue – Dagger 5P Bonus"] = {
468438,
},
["S03 – Item – ZG – Shaman – Tank 3P Bonus"] = {
468441,
},
["S03 – Item – ZG – Shaman – Tank 5P Bonus"] = {
468445,
},
["S03 – Item – ZG – Warlock – Demonology 3P Bonus"] = {
468446,
},
["S03 – Item – ZG – Warlock – Demonology 5P Bonus"] = {
468447,
},
["S03 – Item – ZG – Warrior – Gladiator 3P Bonus"] = {
468452,
},
["S03 – Item – ZG – Warrior – Gladiator 5P Bonus"] = {
468453,
468455,
},
["S03 - Flag Tracking Quest"] = {
468463,
},
["Défaire le simulacre"] = {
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
["Démarrer La faux épuisée"] = {
468643,
},
["Dard silithide"] = {
468667,
},
["Hybrid Healing/Spell Dam 128/43"] = {
468688,
},
["Xirath – Donner les fournitures suspectes"] = {
468707,
},
["Gla’sir Hybrid Healing/Spell Dam 144/77"] = {
468714,
},
["Cible du lasso"] = {
468733,
},
["Puissance d’Hakkar"] = {
468746,
},
["Spécialisation en soins"] = {
468758,
},
["Spécialisation en méditation"] = {
468762,
},
["Hybrid Healing/Spell Dam 55/19"] = {
468764,
},
["Souvenir de Gri’lek"] = {
468774,
},
["Souvenir de Hazza’rah"] = {
468775,
},
["Souvenir de Renataki"] = {
468776,
},
["Souvenir de Wushoolay"] = {
468777,
},
["Invocation d’un héros gurubashi"] = {
468778,
},
["Tempête grandissante"] = {
468781,
},
["Tim's Test Aoe Spell"] = {
468783,
},
["Augmente les dégâts d’ombre et des arcanes de 34"] = {
468785,
},
["Mutilation sauvage"] = {
468823,
},
["Créer une âme de malice"] = {
468850,
},
["Créer une âme du Vide"] = {
468851,
},
["Créer une âme d’ensorcellement"] = {
468852,
},
["Créer une âme de dévoreur"] = {
468854,
},
["Xirath – Progression de la quête"] = {
468919,
},
["Frappe-vent"] = {
468971,
},
["Attaché"] = {
468999,
},
["<DNT> Senna's Test Spell"] = {
469005,
},
["Invocation de marcheur du Vide abandonné"] = {
469009,
},
["Rage de Suzerain"] = {
469025,
},
["(DNT) Cosmetic Chains - Bear"] = {
469047,
},
["Invocation de Bouris"] = {
469049,
469266,
},
["Invocation de gangrechien"] = {
469053,
},
["Création de portail gangrené"] = {
469075,
},
["Initialisation du sang vicié"] = {
469077,
},
["Invocation de Graou"] = {
469106,
},
["Invocation de Hen Thenne"] = {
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
["Faucon pèlerin"] = {
471487,
},
["Frappes rapides"] = {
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
["Rituel"] = {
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
["Portail vers l’Andorhal d’antan"] = {
469162,
469593,
471150,
},
["Vous êtes une goule !"] = {
469166,
},
["Profil bas"] = {
469182,
},
["Hybrid Healing/Spell Dam 42/22"] = {
469223,
},
["Revigoration gangrenée"] = {
469230,
},
["Protection glaciaire"] = {
469239,
},
["Transgobification"] = {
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
["Détection de l’invisibilité supérieure"] = {
469668,
},
["La fin d’Azgaloth"] = {
469670,
},
["Appeler Aeonas"] = {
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
["Immobilisation personnelle"] = {
470009,
},
["(DNT) Flare Breath Area Trigger Visuals"] = {
470029,
},
["[DNT] Riosus"] = {
470036,
470051,
},
["Totem des tempêtes enragées"] = {
470082,
},
["Rassasié"] = {
470085,
},
["Loa Summon"] = {
470101,
},
["Totem de la tempête et du feu"] = {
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
["Totem des courants conducteurs"] = {
470272,
},
["Libram de colère"] = {
470271,
},
["Égide démoniaque"] = {
1235316,
},
["[DNT] Effect"] = {
470338,
470455,
},
["Secourisme"] = {
1240927,
1240928,
1240929,
1240930,
},
["Dégâts des sorts augmentés"] = {
470361,
},
["Puissance de soins augmentée"] = {
470367,
},
["Effet portail : Hurlevent"] = {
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
["Ombre bondissante"] = {
1223456,
},
["Exploiter une faiblesse"] = {
470537,
},
["[DNT] Dummy Aura Warrior"] = {
470500,
},
["Frappe du Néant"] = {
470535,
1222207,
},
["Effet de foudre depuis le ciel"] = {
470614,
},
["Visuel de téléportation du Chambellan"] = {
470665,
},
["Terminer la quête"] = {
470713,
},
["Spécialisation Givre"] = {
470788,
},
["Spécialisation Feu"] = {
470789,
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
["Annuler le ciblage"] = {
472674,
},
["Trésor scarabée – Fuite"] = {
472686,
},
["Fuyez !"] = {
472692,
},
["Fanfare de fuite"] = {
472709,
},
["Trésor scarabée – Apparition"] = {
472717,
},
["[DNT] Teleport to BWL GY"] = {
472900,
},
["Cor de l’Aube"] = {
473387,
},
["Puissance de Rochenoire"] = {
473441,
},
["Eau de feu purifiée"] = {
473469,
},
["Rêves de Zandalar"] = {
473476,
},
["Lasso"] = {
473568,
473570,
},
["Aube d’argent"] = {
473666,
473687,
},
["Entraînement au combat"] = {
473698,
},
["Invocation d’un char d’assaut qiraji vert clair"] = {
473848,
473853,
473855,
},
["Mort dorée"] = {
473849,
},
["Invocation d’un char d’assaut qiraji bleu foncé"] = {
473858,
473859,
473860,
},
["Invocation d’un char d’assaut qiraji bleu clair"] = {
473869,
473870,
473871,
},
["Invocation d’un char d’assaut qiraji orange"] = {
473874,
473875,
473877,
},
["Invocation d’un char d’assaut qiraji du crépuscule"] = {
473882,
473886,
473887,
},
["Pensées foisonnantes"] = {
474146,
},
["Prophètes qiraji"] = {
474210,
},
["Gardien anubisath ciblé"] = {
474553,
},
["Tonnerre"] = {
474564,
},
["Ombre"] = {
1307399,
1311891,
},
["Hybrid Healing/Spell Dam 144/47"] = {
474727,
},
["S03 – Objet – TAQ – Druide – Bonus Restauration 2P"] = {
1213159,
},
["S03 – Objet – TAQ – Druide – Bonus Restauration 4P"] = {
1213160,
},
["Genèse"] = {
1223081,
},
["S03 – Objet – TAQ – Druide – Bonus Équilibre 2P"] = {
1213164,
},
["Aura d’Emeriss"] = {
1213165,
},
["Invocation d’un champignon putride"] = {
1213166,
},
["S03 – Objet – TAQ – Druide – Bonus Équilibre 4P"] = {
1213167,
},
["S03 – Objet – TAQ – Druide – Bonus Farouche 2P"] = {
1213171,
},
["Aura de mort"] = {
1213172,
},
["S03 – Objet – TAQ – Druide – Bonus Farouche 4P"] = {
1213174,
},
["Griffes et crocs"] = {
1213176,
1213177,
},
["S03 – Objet – TAQ – Druide – Bonus Gardien 2P"] = {
1213188,
},
["Fureur animale"] = {
1213190,
},
["S03 – Objet – TAQ – Druide – Bonus Gardien 4P"] = {
1213196,
},
["S03 – Objet – RAQ – Druide – Bonus Farouche 3P"] = {
1213201,
},
["Résolution du garde de guerre"] = {
1213240,
},
["S03 – Objet – TAQ – Chasseur – Bonus Distance 4P"] = {
1213246,
},
["Malédiction de désespoir"] = {
1213254,
1213255,
},
["Malédiction de décomposition"] = {
1213257,
},
["Malédiction de folie"] = {
1213260,
1213261,
1213263,
},
["Expertise augmentée 1"] = {
1213288,
},
["Expertise augmentée 2"] = {
1213289,
},
["Expertise augmentée 3"] = {
1213290,
},
["S03 – Objet – TAQ – Chasseur – Bonus Distance 2P"] = {
1213306,
},
["S03 – Objet – TAQ – Chasseur – Bonus Mêlée 2P"] = {
1213307,
},
["S03 – Objet – TAQ – Chasseur – Bonus Mêlée 4P"] = {
1213309,
},
["S03 – Objet – RAQ – Chasseur – Bonus Belluaire 3P"] = {
1213310,
},
["S03 – Objet – TAQ – Mage – Bonus Arcanes 2P"] = {
1213312,
},
["S03 – Objet – TAQ – Mage – Bonus Arcanes 4P"] = {
1213314,
},
["S03 – Objet – TAQ – Mage – Bonus Feu 2P"] = {
1213318,
},
["S03 – Objet – TAQ – Mage – Bonus Feu 4P"] = {
1213319,
},
["S03 – Objet – RAQ – Mage – Bonus Feu 3P"] = {
1213321,
},
["Temp MC test"] = {
1213342,
},
["S03 – Objet – TAQ – Paladin – Bonus Sacré 2P"] = {
1213349,
},
["S03 – Objet – TAQ – Paladin – Bonus Sacré 4P"] = {
1213353,
},
["Test MC"] = {
1213362,
},
["Frappe usée par le temps"] = {
1213381,
},
["Tir usé par le temps"] = {
1213393,
},
["S03 – Objet – TAQ – Paladin – Bonus Vindicte 2P"] = {
1213397,
},
["Sort usé par le temps"] = {
1214225,
1214239,
1214244,
1214245,
},
["Soins usés par le temps"] = {
1214220,
},
["S03 – Objet – TAQ – Paladin – Bonus Vindicte 4P"] = {
1213406,
},
["Expertise usée par le temps"] = {
1214218,
},
["S03 – Objet – TAQ – Paladin – Bonus Protection 2P"] = {
1213410,
},
["S03 – Objet – TAQ – Paladin – Bonus Protection 4P"] = {
1213413,
},
["Protection pieuse"] = {
1213461,
},
["S03 – Objet – RAQ – Paladin – Bonus Vindicte 3P"] = {
1213467,
},
["Caractéristiques vivantes"] = {
1213613,
},
["S03 – Objet – TAQ – Prêtre – Bonus Soigneur 2P"] = {
1213624,
},
["S03 – Objet – TAQ – Prêtre – Bonus Soigneur 4P"] = {
1213631,
},
["S03 – Objet – TAQ – Prêtre – Bonus Ombre 2P"] = {
1213675,
},
["S03 – Objet – TAQ – Prêtre – Bonus Ombre 4P"] = {
1213705,
},
["S03 – Objet – RAQ – Prêtre – Bonus Ombre 3P"] = {
1213708,
},
["S03 – Objet – TAQ – Voleur – Bonus Dégâts 2P"] = {
1213713,
},
["S03 – Objet – TAQ – Voleur – Bonus Dégâts 4P"] = {
1213714,
},
["Colonne de Lumière"] = {
1213725,
},
["S03 – Objet – TAQ – Voleur – Bonus Tank 2P"] = {
1213754,
},
["S03 – Objet – TAQ – Chaman – Bonus Tank 4P"] = {
1213759,
1213937,
},
["Barrière de sang"] = {
1213761,
1213762,
},
["S03 – Objet – RAQ – Voleur – Bonus Dégâts 3P"] = {
1213763,
},
["S03 – Objet – TAQ – Chaman – Bonus Restauration 2P"] = {
1213810,
},
["Dégâts des sorts augm. de 10"] = {
1213830,
},
["S03 – Objet – TAQ – Chaman – Bonus Restauration 4P"] = {
1213894,
},
["S03 – Objet – TAQ – Chaman – Bonus Élémentaire 2P"] = {
1213900,
},
["S03 – Objet – TAQ – Chaman – Bonus Élémentaire 4P"] = {
1213902,
},
["S03 – Objet – TAQ – Chaman – Bonus Amélioration 2P"] = {
1213910,
},
["S03 – Objet – TAQ – Chaman – Bonus Amélioration 4P"] = {
1213918,
},
["S03 – Objet – TAQ – Chaman – Bonus Tank 2P"] = {
1213930,
},
["Protection tempétueuse"] = {
1213934,
},
["Chef de meute"] = {
1213939,
},
["S03 – Objet – RAQ – Chaman – Bonus Élémentaire 3P"] = {
1213957,
},
["Recharge en cours"] = {
1213968,
},
["Invocation de l’ombre de Taerar"] = {
1214008,
1214010,
1214011,
},
["Désolation"] = {
1214037,
},
["Émanations caustiques"] = {
1214050,
},
["Trait caustique"] = {
1214055,
},
["Aura inflexible"] = {
1214070,
},
["S03 – Item – TAQ – Warlock – Damage 2P Bonus"] = {
1214085,
},
["S03 – Item – TAQ – Warlock – Damage 4P Bonus"] = {
1214087,
},
["Infernaliste"] = {
1214088,
},
["S03 – Item – TAQ – Warlock – Tank 2P Bonus"] = {
1214091,
},
["S03 – Item – TAQ – Warlock – Tank 4P Bonus"] = {
1214095,
},
["Éclair divergent"] = {
1214136,
},
["S03 – Item – RAQ – Warlock – Tank 3P Bonus"] = {
1214151,
},
["Douleur contagieuse"] = {
1214156,
},
["S03 – Item – TAQ – Warrior – Damage 2P Bonus"] = {
1214159,
},
["S03 – Item – TAQ – Warrior – Tank 2P Bonus"] = {
1214160,
},
["S03 – Item – TAQ – Warrior – Tank 4P Bonus"] = {
1214162,
},
["S03 – Item – TAQ – Warrior – Damage 4P Bonus"] = {
1214163,
},
["S03 – Item – RAQ – Warrior – Tank 3P Bonus"] = {
1214165,
},
["Assoiffé de sang"] = {
1214166,
},
["Poison occulte II"] = {
1214168,
},
["Hybrid Healing/Spell Dam 189/63"] = {
1214204,
},
["Totem de vie"] = {
1214294,
},
["Hybride soins/dég sorts 2/1"] = {
1214389,
},
["Hybride soins/dég sorts 4/2"] = {
1214390,
},
["Hybride soins/dég sorts 7/3"] = {
1214391,
},
["Hybride soins/dég sorts 9/3"] = {
1214392,
},
["Hybride soins/dég sorts 11/4"] = {
1214393,
},
["Hybride soins/dég sorts 13/5"] = {
1214394,
},
["Hybride soins/dég sorts 18/6"] = {
1214395,
},
["Hybride soins/dég sorts 20/7"] = {
1214397,
},
["Hybride soins/dég sorts 24/8"] = {
1214398,
},
["Hybride soins/dég sorts 57/19"] = {
1214399,
},
["Hybride soins/dég sorts 73/25"] = {
1214400,
},
["Hybride soins/dég sorts 79/27"] = {
1214402,
},
["Hybride soins/dég sorts 81/27"] = {
1214403,
},
["Hybride soins/dég sorts 86/29"] = {
1214405,
},
["Hybride soins/dég sorts 88/30"] = {
1214406,
},
["Hybride soins/dég sorts 92/31"] = {
1214407,
},
["Hybride soins/dég sorts 95/32"] = {
1214408,
},
["Hybride soins/dég sorts 97/32"] = {
1214409,
},
["Hybride soins/dég sorts 99/33"] = {
1214410,
},
["Hybride soins/dég sorts 101/34"] = {
1214411,
},
["Hybride soins/dég sorts 103/35"] = {
1214413,
},
["Hybride soins/dég sorts 106/35"] = {
1214416,
},
["Hybride soins/dég sorts 108/36"] = {
1214417,
},
["Hybride soins/dég sorts 110/37"] = {
1214418,
},
["Hybride soins/dég sorts 161/54"] = {
1214421,
},
["Hybride soins/dég sorts 153/51"] = {
1214422,
},
["Hybride soins/dég sorts 136/45"] = {
1214427,
},
["Hybride soins/dég sorts 120/40"] = {
1214428,
},
["Hybride soins/dég sorts 112/37"] = {
1214432,
},
["Protection spirituelle"] = {
1214451,
1215358,
1234812,
},
["Invocation d’un tentacule oculaire"] = {
1214632,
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
["Dégâts des armes 02"] = {
1214917,
},
["Dégâts des armes 01"] = {
1214918,
},
["Augmente les dégâts du sacré de 59"] = {
1214955,
},
["[DNT] Modify Health & Damage"] = {
1214958,
},
["[DNT] Curse of Decay"] = {
1215061,
},
["Hybride soins/dég sorts 76/26"] = {
1215198,
},
["Visuel d’ombre spirituelle"] = {
1215375,
},
["Pyromancie usée par le temps"] = {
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
["Résistance au feu"] = {
1296597,
},
["Résistance au givre"] = {
1296598,
},
["Résistance à la nature"] = {
1296599,
},
["Résistance à l’ombre"] = {
1296601,
},
["Résistance aux arcanes"] = {
1296596,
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
["Vie partagée"] = {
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
["Sensibilité au givre de Viscidus"] = {
1215736,
},
["Invocation d’un tentacule crochu"] = {
1215739,
},
["Entrer dans le mont Hyjal"] = {
1215866,
1215978,
},
["Quitter le mont Hyjal"] = {
1215867,
1215980,
},
["Essence démoniaque capturée"] = {
1215983,
},
["[DNT] Test Sound"] = {
1216034,
1241930,
1313382,
},
["Invocation d’un tentacule buccal"] = {
1216141,
},
["Suite d’Élémentaires"] = {
1216287,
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
["Torche directrice"] = {
1216928,
1217185,
1223311,
1223997,
},
["Ténèbres oppressantes"] = {
1216932,
1220972,
1220976,
},
["Hybrid Healing/Spell Dam 44/24"] = {
1216971,
},
["Dans la lumière"] = {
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
["Invocation d’un char d’assaut qiraji jaune sans défaut"] = {
1217142,
1217143,
1217144,
},
["Invocation d’un char d’assaut qiraji vert sans défaut"] = {
1217146,
1217147,
1217148,
},
["Invocation d’un char d’assaut qiraji bleu sans défaut"] = {
1217150,
1217151,
1217152,
},
["Invocation d’un char d’assaut qiraji rouge sans défaut"] = {
1217154,
1217155,
1217156,
},
["Invocation d’un allié des Grumegueules"] = {
1217161,
1217164,
},
["Disparition des alliés"] = {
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
["Visuel d’Inhibition gangrenée"] = {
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
["Brasier irrépressible"] = {
1217715,
},
["Torche ardente"] = {
1217724,
},
["(DNT) Spawn Brilliant Torch"] = {
1217733,
},
["Peau calcinée"] = {
1217844,
},
["(DNT) Cancel Kharon Auras"] = {
1217847,
},
["(DNT) Charred Skin Periodic"] = {
1217848,
},
["Activer/désactiver Brouillard de guerre"] = {
1217852,
},
["Excommunication"] = {
1217927,
},
["Portail pour Forgefer"] = {
1217948,
},
["Portail pour Darnassus"] = {
1217949,
},
["Portail pour Fossoyeuse"] = {
1217950,
},
["Portail pour Orgrimmar"] = {
1217951,
},
["Visage effroyable"] = {
1217952,
},
["Espoir en déclin"] = {
1217959,
},
["(DNT) Remove Fading Hope"] = {
1217962,
},
["Inhumation"] = {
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
["Domination infinie"] = {
1218089,
},
["Quiétude"] = {
1218092,
},
["Assaut pernicieux"] = {
1218154,
},
["(DNT) Bonus Bar Test"] = {
1218184,
},
["Infestation abjecte"] = {
1218198,
},
["(DNT) Summon Egg"] = {
1218209,
},
["(DNT) Force Cast Egg Summon"] = {
1218210,
},
["Tisseuses subjuguées"] = {
1218216,
1218988,
},
["Autorité des terres gelées"] = {
1218232,
1218271,
1218275,
1218276,
1218283,
1224428,
},
["Bientôt prêt à tirer"] = {
1218285,
},
["Réparation de durabilité (PT)"] = {
1218309,
},
["Glaciation"] = {
1218352,
},
["Brandir"] = {
1221075,
},
["Invocation de conduit enflammé"] = {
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
["Précision critique"] = {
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
["Suralimenté"] = {
1218695,
},
["S03 - Item - Naxxramas - Mage - Arcane 6P Bonus"] = {
1218697,
},
["S03 – Objet – Naxxramas – Mage – Bonus dégâts 4P"] = {
1218700,
},
["Évocateur"] = {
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
["Ténèbres rampantes"] = {
1219020,
1264366,
},
["Bond de tisseuse"] = {
1219021,
1219038,
},
["Pulvérisation de cadavre"] = {
1219057,
},
["Ordres de marche"] = {
1219058,
1219060,
1219108,
},
["S03 - Item - Naxxramas - Paladin - Holy 4P Bonus"] = {
1219059,
},
["Pulvérisé"] = {
1219066,
},
["Ordres exécutés !"] = {
1219072,
},
["Décret de Kharon"] = {
1219073,
},
["Bougez et plus vite que ça !"] = {
1219085,
},
["Strangulation"] = {
1219090,
},
["Poigne de la mort"] = {
1219093,
1219110,
1219111,
},
["S03 - Item - Naxxramas - Paladin - Holy 6P Bonus"] = {
1219098,
},
["Contagion fongique"] = {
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
["Spores galvanisantes"] = {
1219150,
},
["Anéantissement"] = {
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
["Vue de l’esprit"] = {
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
["Alimenter par la douleur"] = {
1219261,
},
["Priest Racial Ability RAQ"] = {
1219274,
},
["S03 - Item - Naxxramas - Rogue - Damage 4P Bonus"] = {
1219286,
},
["Le frisson"] = {
1219288,
},
["S03 - Item - Naxxramas - Rogue - Damage 6P Bonus"] = {
1219293,
},
["(DNT) Sapphiron Ice Floor"] = {
1219325,
},
["Sol gelé"] = {
1219338,
},
["Fantasme inconnu"] = {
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
["Invocation d’Halanox"] = {
1219487,
},
["Reflet d’Horreb"] = {
1220659,
},
["Champion de l’Aube"] = {
1219521,
1219522,
},
["Sceau de l’Aube"] = {
1225988,
1230224,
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
["Annulation de la disparition des alliés"] = {
1219623,
},
["Glisser"] = {
1219682,
},
["Écrasement glacial"] = {
1219728,
1219729,
1219732,
},
["Âme de tactique"] = {
1219956,
1219957,
},
["Âme d’ancien combattant"] = {
1219958,
1219959,
},
["Âme de prédiction de combat"] = {
1219960,
1219961,
},
["Âme de sanguinaire"] = {
1219962,
1219963,
},
["Âme de titan"] = {
1219964,
1219965,
},
["Âme de destruction"] = {
1219966,
1219967,
},
["Âme de lien par la mort"] = {
1219968,
1219969,
},
["Âme de sanguinité"] = {
1219970,
1219971,
},
["Âme de blocage parfait"] = {
1219972,
1219973,
1220180,
1220181,
},
["Âme de sauvagerie"] = {
1219974,
1219975,
},
["Âme d’inimitié"] = {
1219976,
1219977,
},
["Âme de déflexion"] = {
1219978,
1219979,
},
["Âme de revanche"] = {
1219980,
1219981,
},
["Âme d’assaut incessant"] = {
1219982,
1219983,
},
["Âme de portefoudre"] = {
1219984,
1219985,
},
["Âme de sentinelle"] = {
1219986,
1219987,
},
["[DNT] Torch Bearer Tracker"] = {
1219761,
},
["Âme de gaucher"] = {
1219988,
1219989,
},
["Âme de gladiateur"] = {
1219990,
1219991,
},
["Âme des répliques"] = {
1219992,
1219993,
},
["Âme d’évitement"] = {
1219994,
1219995,
},
["Âme de toxicologue"] = {
1219996,
1219997,
},
["Âme d’exécution"] = {
1219998,
1219999,
},
["Âme d’opportuniste"] = {
1220000,
1220001,
},
["Âme de boucherie"] = {
1220002,
1220003,
},
["Âme de fantôme"] = {
1220004,
1220005,
},
["Âme de vaurien"] = {
1220006,
1220007,
},
["Âme des sensations fortes"] = {
1220008,
1220009,
},
["Âme de scientifique du coutelas"] = {
1220010,
1220011,
},
["Âme de la traque"] = {
1220012,
1220013,
},
["Âme d’efficacité"] = {
1220014,
1220015,
},
["Âme de jongleur de couteau"] = {
1220016,
1220017,
},
["Âme de maîtrise des ombres"] = {
1220018,
1220019,
},
["Âme d’équilibriste"] = {
1220020,
1220021,
},
["Âme de préparation à la bagarre"] = {
1220022,
1220024,
},
["Âme de ceinture noire"] = {
1220023,
1220025,
},
["Âme de fourgue"] = {
1220026,
1220027,
},
["Âme de bretteur"] = {
1220028,
1220029,
},
["Âme de soif de sang"] = {
1220030,
1220031,
},
["Âme de transfusion"] = {
1220032,
1220033,
},
["Âme de raffinement"] = {
1220034,
1220036,
1220108,
1220109,
1220198,
1220199,
1220264,
1220265,
},
["Âme de décimation"] = {
1220035,
1220037,
},
["Âme de putrescence"] = {
1220038,
1220039,
},
["Âme de malveillance"] = {
1220040,
1220041,
},
["Âme de ténébromancie"] = {
1220042,
1220043,
},
["Âme de messager du chaos"] = {
1220044,
1220045,
},
["Âme d’incendiaire"] = {
1220046,
1220047,
},
["Âme de berger infernal"] = {
1220048,
1220049,
},
["Âme de seigneur démoniaque"] = {
1220050,
1220051,
},
["Âme d’exorcisme démoniaque"] = {
1220052,
1220053,
},
["Âme de souffrance"] = {
1220054,
1220055,
},
["Âme de flamme spectrale"] = {
1220056,
1220057,
},
["Âme de dévorechair"] = {
1220058,
1220059,
},
["Âme de l’abysse"] = {
1220060,
1220061,
},
["Âme d’engeance du Vide"] = {
1220062,
1220063,
},
["Âme de lame ombreuse"] = {
1220064,
1220065,
},
["Âme de ritualiste"] = {
1220066,
1220067,
},
["Âme d’épandage de douleur"] = {
1220068,
1220069,
},
["Âme de duperie"] = {
1220070,
1220071,
},
["Âme de chercheproie"] = {
1220072,
1220073,
},
["Âme de tir de précision"] = {
1220074,
1220075,
},
["Âme de harcèlement périlleux"] = {
1220076,
1220077,
},
["Âme d’alternateur"] = {
1220078,
1220079,
},
["Âme de toxinologue"] = {
1220080,
1220081,
},
["Âme de chasseur de primes"] = {
1220082,
1220083,
},
["Âme de tir d’adresse"] = {
1220084,
1220085,
},
["Âme de soins des bêtes"] = {
1220086,
1220087,
},
["Âme de maîtrise des molosses"] = {
1220088,
1220089,
},
["Âme de domptage des alphas"] = {
1220090,
1220091,
},
["Âme de vénerie"] = {
1220092,
1220093,
},
["Âme de représailles"] = {
1220094,
1220095,
},
["Âme des échos"] = {
1220096,
1220097,
},
["Âme de flagellation mortelle"] = {
1220098,
1220099,
},
["Âme de cinétiste"] = {
1220100,
1220101,
},
["Âme de stratège"] = {
1220102,
1220103,
},
["Âme de frappe létale"] = {
1220104,
1220105,
},
["Âme de prompte guérison"] = {
1220106,
1220107,
},
["Âme de noces"] = {
1220110,
1220111,
},
["Âme de fidélité"] = {
1220112,
1220113,
},
["Âme de bon augure"] = {
1220114,
1220115,
},
["Âme de résonance"] = {
1220116,
1220117,
},
["Âme de dévotion"] = {
1220118,
1220119,
},
["Âme d’archevêque"] = {
1220120,
1220121,
},
["Âme de pénitence"] = {
1220122,
1220123,
},
["Âme de garde des âmes"] = {
1220124,
1220125,
},
["Âme d’arpenteur du crépuscule"] = {
1220126,
1220127,
},
["Âme de brise-esprits"] = {
1220128,
1220129,
},
["Âme de dispensateur de mort"] = {
1220130,
1220131,
},
["Âme des fonts des esprits"] = {
1220132,
1220133,
},
["Âme de zélote"] = {
1220134,
1220135,
},
["Âme de profanateur inébranlable"] = {
1220136,
1220137,
},
["Âme de contemption"] = {
1220138,
1220139,
},
["Âme de porte-peste"] = {
1220140,
1220141,
},
["Âme de réverbération"] = {
1220142,
1220143,
},
["Âme de chronosoins"] = {
1220144,
1220145,
},
["Âme d’aspiration temporelle"] = {
1220146,
1220147,
},
["Âme de précognition"] = {
1220148,
1220149,
},
["Âme d’arcaniste"] = {
1220150,
1220151,
},
["Âme de responsabilité éternelle"] = {
1220152,
1220153,
},
["Âme de lien de sorts"] = {
1220154,
1220155,
},
["Âme de taille-charme"] = {
1220156,
1220157,
},
["Âme d’emprise de l’hiver"] = {
1220158,
1220159,
},
["Âme de cryomancie"] = {
1220160,
1220161,
},
["Âme d’évocation"] = {
1220162,
1220163,
},
["Âme d’élémentaliste"] = {
1220164,
1220165,
},
["Âme d’armurerie magique"] = {
1220166,
1220167,
},
["Âme de boutefeu"] = {
1220168,
1220169,
},
["Âme de convergence embrasée"] = {
1220170,
1220171,
},
["Âme de brasier perpétuel"] = {
1220172,
1220173,
},
["Âme de pyromanie"] = {
1220174,
1220175,
},
["Âme d’ignition"] = {
1220176,
1220177,
},
["Âme d’embrasement"] = {
1220178,
1220179,
},
["Âme de gardelumière"] = {
1220182,
1220183,
},
["Âme de défense radieuse"] = {
1220184,
1220185,
},
["Âme de porte-bouclier"] = {
1220186,
1220187,
},
["Âme de bastion"] = {
1220188,
1220189,
},
["Âme de rétribution"] = {
1220190,
1220191,
},
["Âme de cuirassé"] = {
1220192,
1220193,
},
["Âme de la garde"] = {
1220194,
1220195,
},
["Âme de garde-paix"] = {
1220196,
1220197,
},
["Âme d’exemple"] = {
1220200,
1220201,
},
["Âme d’inquisition"] = {
1220202,
1220203,
},
["Âme du souverain"] = {
1220204,
1220205,
},
["Âme de dominus"] = {
1220206,
1220207,
},
["Âme de vindication"] = {
1220208,
1220209,
},
["Âme d’altruisme"] = {
1220210,
1220211,
},
["Âme d’arbitre"] = {
1220212,
1220213,
},
["Âme de porte-sceaux"] = {
1220214,
1220215,
},
["Âme de justicier"] = {
1220216,
1220217,
},
["Âme de judicature"] = {
1220218,
1220219,
},
["Âme d’ascendance"] = {
1220220,
1220221,
},
["Âme de vindicte"] = {
1220222,
1220223,
},
["Âme d’excommunication"] = {
1220224,
1220225,
},
["Âme du Porteur de Lumière"] = {
1220226,
1220227,
},
["Âme de l’exil"] = {
1220228,
1220229,
},
["Âme de templier"] = {
1220230,
1220231,
},
["Âme de marche-vent"] = {
1220232,
1220233,
},
["Âme de maîtrise du bouclier"] = {
1220234,
1220235,
},
["Âme de protection totémique"] = {
1220236,
1220237,
},
["Âme d’absorption des chocs"] = {
1220238,
1220239,
},
["Âme de rempart spirituel"] = {
1220240,
1220241,
},
["Âme de porteur de Maelström"] = {
1220242,
1220243,
},
["Âme de marche-lave"] = {
1220244,
1220245,
},
["Âme d’alpha véritable"] = {
1220246,
1220247,
},
["Âme de garde-totem"] = {
1220248,
1220249,
},
["Âme des ancêtres"] = {
1220250,
1220251,
},
["Âme de tisse-esprit"] = {
1220252,
1220253,
},
["Âme de marche-vagues"] = {
1220254,
1220255,
},
["Âme de soins des tempêtes"] = {
1220256,
1220257,
},
["Âme de prophétie élémentaire"] = {
1220258,
1220259,
},
["Âme de vitaliste"] = {
1220260,
1220261,
},
["Âme de soignesprit"] = {
1220262,
1220263,
},
["Âme de chef"] = {
1220266,
1220267,
},
["Âme de fureur chargée"] = {
1220268,
1220269,
},
["Âme de brise-tempête"] = {
1220270,
1220271,
},
["Âme de la tempête"] = {
1220272,
1220273,
},
["Âme de fracas sismique"] = {
1220274,
1220275,
},
["Âme de porte-flamme"] = {
1220276,
1220277,
},
["Âme de volcan"] = {
1220278,
1220280,
},
["Âme de la flamme violente"] = {
1220279,
1220281,
},
["Âme de maîtrise élémentaire"] = {
1220282,
1220283,
},
["Âme de tribu"] = {
1220284,
1220285,
},
["Âme de guide spirituel"] = {
1220286,
1220287,
},
["Âme de l’ancien"] = {
1220288,
1220289,
},
["Âme des éléments"] = {
1220291,
1220292,
},
["Âme de sage de lave"] = {
1220293,
1220294,
},
["Âme de garde ancestral"] = {
1220295,
1220296,
},
["Âme de corruption"] = {
1220297,
1220298,
},
["Âme de la patte douce"] = {
1220299,
1220300,
},
["Âme de férocité"] = {
1220301,
1220302,
},
["Âme de métamorphose"] = {
1220303,
1220304,
},
["Âme de territoire"] = {
1220305,
1220306,
},
["Âme de bête"] = {
1220307,
1220308,
},
["Âme de lacération"] = {
1220310,
1220311,
},
["Âme de furie"] = {
1220312,
1220313,
},
["Âme de mutilation"] = {
1220314,
1220315,
},
["Âme d’innervation"] = {
1220316,
1220317,
},
["Âme de nourrice"] = {
1220318,
1220319,
},
["Âme de tranquillité"] = {
1220320,
1220321,
},
["Âme de marcherêve"] = {
1220322,
1220323,
},
["Âme de sylvenier du Bosquet"] = {
1220324,
1220325,
},
["Âme de sage à plumes"] = {
1220326,
1220327,
},
["Âme de bienveillance prophétique"] = {
1220328,
1220329,
},
["Âme de tisse-vie"] = {
1220330,
1220331,
},
["Âme d’illumination"] = {
1220332,
1220333,
},
["Âme des instincts prédateurs"] = {
1220334,
1220335,
},
["Âme de déchirure"] = {
1220336,
1220337,
},
["Âme de la griffe"] = {
1220338,
1220339,
},
["Âme de l’orgueil"] = {
1220340,
1220341,
},
["Âme de barbarie"] = {
1220342,
1220343,
},
["Âme de frénésie"] = {
1220344,
1220345,
},
["Âme d’exsanguination"] = {
1220346,
1220347,
},
["Âme de garde-ronces"] = {
1220348,
1220349,
},
["Âme de lunatique"] = {
1220350,
1220351,
},
["Âme de mande-étoiles"] = {
1220352,
1233551,
},
["Âme de la nuit"] = {
1220354,
1220355,
},
["Âme des gardiens"] = {
1220356,
1220357,
},
["Âme du courroux"] = {
1220358,
1220359,
},
["Âme de grâce"] = {
1220360,
1220361,
},
["Âme d’ascendance astrale"] = {
1220362,
1220363,
},
["Âme de mande-comète"] = {
1220364,
1220365,
},
["Âme de la forêt"] = {
1220366,
1220367,
},
["Âme d’expertise animaliste"] = {
1220368,
1220369,
},
["Gravure d’âme"] = {
1219955,
},
["Déchiffrage"] = {
1220400,
1220401,
1220434,
1220435,
1220436,
1220437,
1220438,
1220439,
},
["Dégâts augmentés 1"] = {
1220422,
},
["Dégâts augmentés 3"] = {
1220423,
},
["Dégâts augmentés 4"] = {
1220424,
},
["Dégâts augmentés 5"] = {
1220425,
},
["Dégâts augmentés 6"] = {
1220426,
},
["Dégâts augmentés 7"] = {
1220428,
},
["Dégâts augmentés 8"] = {
1220429,
},
["Dégâts augmentés 9"] = {
1220430,
},
["Dégâts augmentés 10"] = {
1220432,
},
["Achever la quête"] = {
1220499,
1220559,
1220883,
},
["Sceau de l’aube"] = {
1223731,
1223739,
1223741,
1223793,
1223794,
},
["Invocation d’un serviteur squelettique"] = {
1220519,
1266681,
1322054,
},
["Connaissances en déclin"] = {
1220534,
},
["Hybride soins/dég sorts 179/60"] = {
1220540,
},
["Invocation de démons"] = {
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
["Critique augmenté 1 %"] = {
1220596,
},
["Hybride soins/dég sorts 300/150"] = {
1220653,
1220756,
},
["Hâte des sorts"] = {
1220654,
1220655,
1220656,
1220657,
1220658,
},
["Rafale hurlante"] = {
1220680,
},
["Hybride soins/dég sorts 198/66"] = {
1220700,
},
["Charge des Cavaliers noirs"] = {
1220901,
1220902,
1220903,
},
["Hybride soins/dég sorts 239/80"] = {
1220741,
},
["Champ de glace"] = {
1220884,
1222946,
},
["Saisir la torche"] = {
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
["Armée des morts"] = {
1220915,
1220916,
},
["(DNT) Army of the Dead Spawn"] = {
1220917,
},
["Espoir déclinant"] = {
1220918,
},
["Souffle nécrotique"] = {
1220919,
1220925,
},
["(DNT) Create Dwindling Hope Area Trigger"] = {
1220923,
},
["Voile spectral"] = {
1220930,
1220931,
1220934,
},
["Charge éthérée"] = {
1220935,
1220936,
1220937,
1220939,
1220940,
},
["Fauchage d’âmes"] = {
1220941,
1220942,
1220943,
1220944,
},
["Âme brisée"] = {
1220945,
1220946,
1220947,
},
["Malédiction du clair de lune"] = {
1220948,
1220949,
1220950,
1220951,
},
["Poursuite sanguinaire"] = {
1220952,
1220953,
1220954,
1220955,
},
["Bond implacable"] = {
1220956,
1220957,
1220958,
},
["Ultravision"] = {
1220971,
},
["Vision par faible luminosité"] = {
1220983,
},
["(DNT) Player Detection Periodic Trigger"] = {
1221026,
},
["(DNT) Player Detection Despawn"] = {
1221027,
},
["Portail"] = {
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
["Apparition de jeune araignée"] = {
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
["Sort de maldicio perfide"] = {
1221287,
},
["Leave - DNT"] = {
1221312,
},
["(DNT) Bubble Visual"] = {
1221322,
},
["Invocation de jeunes araignées"] = {
1221327,
1221328,
},
["Ichor ardent"] = {
1221329,
1221330,
1221332,
},
["(DNT) Force Drowned Emote"] = {
1221336,
},
["Camouflage de fortune"] = {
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
["Renforcement du quartier des Arachnides"] = {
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
["Épée mystérieuse"] = {
1221584,
},
["[DNT] Relic 1 Activated"] = {
1221585,
},
["Faux mystérieuse"] = {
1221586,
},
["[DNT] Relic 2 Activated"] = {
1221587,
},
["Bâton mystérieux"] = {
1221588,
},
["[DNT] Relic 3 Activated"] = {
1221589,
},
["Toiles brûlantes"] = {
1221731,
1222158,
},
["Morsure d’imitation"] = {
1221750,
1221762,
1221766,
1221782,
},
["[DNT] Blossoming"] = {
1221795,
},
["Lumière stellaire en fleurs"] = {
1221796,
},
["Dans la lumière stellaire"] = {
1221797,
},
["Destruction de rocher"] = {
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
["Décomposition rapide"] = {
1222430,
},
["(DNT) Plague Orb Goo Visuals"] = {
1222476,
},
["Fixation"] = {
1222688,
1315448,
1327368,
1327369,
1330970,
},
["(DNT) Torch Detector"] = {
1222809,
1222814,
},
["Sort d’apparition"] = {
1222886,
},
["Tourmenté"] = {
1222934,
},
["Sifflet"] = {
1222937,
},
["[DNT] Summon Fire"] = {
1222940,
},
["Augmentation des dégâts sur la durée"] = {
1222975,
1222976,
1222977,
1222995,
1222996,
},
["(DNT) Remove Guiding Torchlight"] = {
1222982,
},
["Lien terrestre"] = {
1222988,
},
["Chancre"] = {
1222989,
1223047,
1302852,
},
["Infectieux"] = {
1223009,
},
["Focalisation chamanique"] = {
1223030,
},
["Frappe-tempête amélioré"] = {
1223031,
},
["Clé squelette"] = {
1223032,
},
["Pleine conscience"] = {
1223033,
},
["Harmonie du compétiteur"] = {
1223037,
},
["[DNT] Protected from Darkness"] = {
1223046,
1235793,
},
["Majesté de la nature"] = {
1223082,
},
["Splendeur de la nature"] = {
1223083,
},
["Instinct naturel"] = {
1223242,
},
["Pourfendre et déchirer"] = {
1223246,
},
["Critique augmenté 3 – Tout"] = {
1223262,
},
["Armes d’hast augmentées"] = {
1223263,
},
["Rire"] = {
1223267,
},
["Épée"] = {
1223278,
},
["Sanctifié +2"] = {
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
["Effets critiques des sorts augmentés"] = {
1223455,
},
["[DNT] Bounding Shadow Periodic"] = {
1223457,
},
["Poings furieux"] = {
1223460,
},
["(DNT) Cancel Scorching Torchlight Aura"] = {
1223476,
},
["[DNT] Find Buzzkettle"] = {
1223657,
},
["Tueur de morts-vivants 198"] = {
1223687,
},
["Feu focalisé"] = {
1223755,
1242139,
},
["La bête intérieure"] = {
1223758,
},
["Gilet givré"] = {
1223768,
},
[" Gilet givré"] = {
1223769,
},
["Gants givrés"] = {
1223770,
},
[" Gants givrés"] = {
1223771,
},
["Poignets givrés"] = {
1223772,
},
[" Poignets givrés"] = {
1223773,
},
[" Gantelets glacécaille"] = {
1223777,
},
[" Cuirasse plaie-de-glace"] = {
1223788,
},
["[DNT] Summon Disease"] = {
1223805,
},
["Fournitures suspectes"] = {
1223914,
},
["Sanctifié +1"] = {
1223973,
},
["Visée minutieuse"] = {
1223984,
},
["Recouvrement rapide"] = {
1223987,
1242512,
},
["(DNT) Kharon Death Throes"] = {
1224068,
},
["(DNT) Destroy Glacial Fetters"] = {
1224101,
},
["Éveil"] = {
1224120,
},
["[DNT] Dark Rider Charge"] = {
1224313,
},
["[DNT] Grasping Spirits"] = {
1224316,
},
["Lumière sanctifiée"] = {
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
["Divinité"] = {
1224692,
},
["Devoir sacré"] = {
1224697,
},
["Blessures transperçantes"] = {
1224716,
},
["[DNT] Opera Relic Consume"] = {
1224905,
},
["[DNT] Wiggling Spider Light"] = {
1224919,
},
["Disciplines jumelles"] = {
1225132,
},
["Fouet mental amélioré"] = {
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
["Malédiction"] = {
1225177,
},
["Énergie démoniaque"] = {
1225214,
},
["Chasseur corrompu amélioré"] = {
1225217,
},
["Peau de la fournaise"] = {
1225220,
},
["Plaie de tumulte"] = {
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
["Invocation de tempête enragée"] = {
1225420,
},
["(DNT) Necrotic Aura Warning"] = {
1225425,
1225430,
},
["Cœur du Destin funeste"] = {
1225429,
},
["Récolte généreuse"] = {
1225435,
},
["[DNT] Improved Resolve"] = {
1225442,
},
["Heures supplémentaires"] = {
1225451,
},
["Maître des appâts"] = {
1225455,
},
["Bonus de performance"] = {
1225456,
},
["Cordon bleu"] = {
1225457,
},
["Marchandage"] = {
1225459,
},
["Optimization - NYI"] = {
1225460,
},
["Salvaging - NYI"] = {
1225461,
},
["Méticulosité"] = {
1225465,
},
["Maître fourrageur"] = {
1225468,
},
["Étude assidue"] = {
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
["Essence de l’innovation"] = {
1225470,
},
["Frisson de l’aventure"] = {
1225472,
1261483,
},
["Talent"] = {
1225474,
},
["Médecine de terrain"] = {
1225475,
},
["Alerte avancée"] = {
1225477,
},
["Guide de terrain"] = {
1225479,
},
["Diplomatie"] = {
1225485,
},
["Nid de guêpes"] = {
1225486,
},
["Estomac de fer"] = {
1225487,
},
["Vols fréquents"] = {
1225490,
},
["Maître de la nage"] = {
1225491,
},
["Banque personnelle"] = {
1225493,
1261854,
},
["Second foyer"] = {
1225494,
1262044,
1262050,
},
["Renforcer"] = {
1225497,
},
["En selle"] = {
1225498,
},
["Gourmand"] = {
1225499,
},
["Mort et vif"] = {
1225500,
1262229,
},
["Pour un grand honneur"] = {
1225501,
},
["Permanence"] = {
1225502,
},
["Économie des composants"] = {
1225503,
},
["La chimie pour une vie meilleure"] = {
1225504,
},
["Récupération rapide"] = {
1225505,
1262775,
},
["Héroïsme conquérant"] = {
1225506,
},
["Seconde chance"] = {
1225508,
},
["Adaptabilité"] = {
1225509,
},
["Trouver un membre des Boumbulle"] = {
1225700,
},
["1.50 Sound - Sound Squisher - Interior Zone Tone Obliterator"] = {
1225719,
},
["Combat avec Balnazzar (réussi)"] = {
1225924,
},
["Bricolage : téléporteur"] = {
1225960,
},
["Bricolage : nitro-survolteurs"] = {
1225987,
1225994,
},
["Bricolage : déplacement magnétique"] = {
1226007,
1226013,
1226022,
},
["S03 – Objet – Enclave Écarlate – Druide – Bonus Restauration 2P"] = {
1226032,
},
["S03 – Objet – Enclave Écarlate – Druide – Bonus Restauration 4P"] = {
1226040,
},
["S03 – Objet – Enclave Écarlate – Druide – Bonus Restauration 6P"] = {
1226044,
},
["Démagnétisation"] = {
1226045,
},
["S03 – Objet – Enclave Écarlate – Druide – Bonus Équilibre 2P"] = {
1226092,
},
["S03 – Objet – Enclave Écarlate – Druide – Bonus Équilibre 4P"] = {
1226103,
},
["S03 – Objet – Enclave Écarlate – Druide – Bonus Équilibre 6P"] = {
1226108,
},
["S03 – Objet – Enclave Écarlate – Druide – Bonus Farouche 2P"] = {
1226109,
},
["Odeur du sang"] = {
1226113,
},
["S03 – Objet – Enclave Écarlate – Druide – Bonus Farouche 4P"] = {
1226116,
},
["S03 - Item - Scarlet Enclave - Druid - Feral 6P Bonus Trigger"] = {
1226118,
},
["S03 – Objet – Enclave Écarlate – Druide – Bonus Farouche 6P"] = {
1226119,
},
["S03 – Objet – Enclave Écarlate – Druide – Bonus Gardien 2P"] = {
1226121,
},
["S03 – Objet – Enclave Écarlate – Druide – Bonus Gardien 4P"] = {
1226125,
},
["S03 – Objet – Enclave Écarlate – Druide – Bonus Gardien 6P"] = {
1226126,
},
["Rafale sauvage"] = {
1226127,
},
["S03 – Objet – Enclave Écarlate – Chasseur – Bonus À distance 2P"] = {
1226132,
},
["Tir pernicieux"] = {
1226136,
},
["S03 – Objet – Enclave Écarlate – Chasseur – Bonus À distance 4P"] = {
1226137,
},
["S03 – Objet – Enclave Écarlate – Chasseur – Bonus À distance 6P"] = {
1226138,
},
["Transporteur semi-sécurisé : Nouvelle-Avalon"] = {
1226217,
},
["[DNT] Clear Charges"] = {
1226300,
},
["S03 – Objet – Enclave Écarlate – Chasseur – Bonus Mêlée 2P"] = {
1226340,
},
["Liane corrompue"] = {
1226343,
},
["Vitesse pernicieuse"] = {
1226357,
},
["S03 – Objet – Enclave Écarlate – Chasseur – Bonus Mêlée 4P"] = {
1226359,
},
["S03 – Objet – Enclave Écarlate – Chasseur – Bonus Mêlée 6P"] = {
1226365,
},
["Soins éternels"] = {
1226377,
},
["S03 - Item - Scarlet Enclave - Mage - Healer 6P Bonus"] = {
1226378,
},
["Pomme"] = {
1226388,
},
["Focalisation profonde des arcanes"] = {
1226406,
},
["S03 - Item - Scarlet Enclave - Mage - Healer 2P Bonus"] = {
1226407,
},
["Ancre temporelle"] = {
1226414,
},
["S03 - Item - Scarlet Enclave - Mage - Healer 4P Bonus"] = {
1226415,
},
["S03 – Objet – Enclave Écarlate – Mage – Bonus Dégâts 2P"] = {
1226423,
},
["S03 - Item - Scarlet Enclave - Mage - Damage 6P Bonus"] = {
1226432,
},
["S03 - Item - Scarlet Enclave - Mage - Damage 4P Bonus"] = {
1226446,
},
["Urgence"] = {
1226451,
},
["S03 – Objet – Enclave Écarlate – Paladin – Bonus Sacré 2P"] = {
1226452,
},
["S03 – Objet – Enclave Écarlate – Paladin – Bonus Sacré 4P"] = {
1226454,
},
["Charité"] = {
1226455,
},
["S03 – Objet – Enclave Écarlate – Paladin – Bonus Sacré 6P"] = {
1226459,
},
["S03 – Objet – Enclave Écarlate – Paladin – Bonus Vindicte 2P"] = {
1226460,
},
["S03 – Objet – Enclave Écarlate – Paladin – Bonus Vindicte 4P"] = {
1226462,
},
["S03 – Objet – Enclave Écarlate – Paladin – Bonus Vindicte 6P"] = {
1226463,
},
["Templier"] = {
1226464,
1240574,
},
["Bouclier vertueux"] = {
1226466,
},
["S03 – Objet – Enclave Écarlate – Paladin – Bonus Protection 2P"] = {
1226467,
},
["S03 – Objet – Enclave Écarlate – Paladin – Bonus Protection 4P"] = {
1226477,
},
["S03 – Objet – Enclave Écarlate – Paladin – Bonus Protection 6P"] = {
1226479,
},
["S03 – Objet – Enclave Écarlate – Prêtre – Bonus Soigneur 2P"] = {
1226499,
},
["S03 - Item - Scarlet Enclave - Priest - Healer 6P Bonus"] = {
1226501,
},
["Tonneau de poissons"] = {
1226529,
},
["Lancer de poisson"] = {
1226534,
},
["Invocation du poisson"] = {
1226537,
},
["S03 - Item - Scarlet Enclave - Priest - Healer 4P Bonus"] = {
1226565,
},
["S03 – Objet – Enclave Écarlate – Prêtre – Bonus Ombre 2P"] = {
1226585,
},
["S03 – Objet – Enclave Écarlate – Prêtre – Bonus Ombre 4P"] = {
1226591,
},
["S03 – Objet – Enclave Écarlate – Prêtre – Bonus Ombre 6P"] = {
1226595,
},
["(DNT) Sword With Stone - Stone Visual"] = {
1226780,
},
["(DNT) Transform Caladboulder"] = {
1226833,
1237375,
},
["S03 – Objet – Enclave Écarlate – Voleur – Bonus Dégâts 2P"] = {
1226843,
},
["Combo !"] = {
1226868,
},
["S03 – Objet – Enclave Écarlate – Voleur – Bonus Dégâts 4P"] = {
1226869,
},
["S03 – Objet – Enclave Écarlate – Voleur – Bonus Dégâts 6P"] = {
1226871,
},
["S03 – Objet – Enclave Écarlate – Voleur – Bonus Tank 2P"] = {
1226874,
},
["S03 – Objet – Enclave Écarlate – Voleur – Bonus Tank 4P"] = {
1226882,
},
["S03 – Objet – Enclave Écarlate – Voleur – Bonus Tank 6P"] = {
1226956,
},
["Flotte comme un papillon, pique comme une abeille"] = {
1226957,
},
["S03 – Objet – Enclave Écarlate – Chaman – Bonus Élémentaire 2P"] = {
1226961,
},
["S03 – Objet – Enclave Écarlate – Chaman – Bonus Élémentaire 4P"] = {
1226977,
},
["S03 – Objet – Enclave Écarlate – Chaman – Bonus Élémentaire 6P"] = {
1226978,
},
["S03 – Objet – Enclave Écarlate – Chaman – Bonus Amélioration 2P"] = {
1226984,
},
["S03 – Objet – Enclave Écarlate – Chaman – Bonus Amélioration 4P"] = {
1226986,
},
["S03 – Objet – Enclave Écarlate – Chaman – Bonus Amélioration 6P"] = {
1226997,
},
["Ombre gangrenée"] = {
1227024,
},
["S03 – Objet – Enclave Écarlate – Chaman – Bonus Restauration 2P"] = {
1227093,
},
["S03 – Objet – Enclave Écarlate – Chaman – Bonus Restauration 4P"] = {
1227099,
},
["S03 – Objet – Enclave Écarlate – Chaman – Bonus Restauration 6P"] = {
1227111,
},
["[DNT] Lifebloom Instant Heal Tracker"] = {
1227128,
},
["S03 – Objet – Enclave Écarlate – Chaman – Bonus Tank 2P"] = {
1227153,
},
["S03 – Objet – Enclave Écarlate – Chaman – Bonus Tank 4P"] = {
1227159,
},
["S03 – Objet – Enclave Écarlate – Chaman – Bonus Tank 6P"] = {
1227164,
},
["S03 – Objet – Enclave Écarlate – Démoniste – Bonus Dégâts 2P"] = {
1227175,
},
["S03 – Objet – Enclave Écarlate – Démoniste – Bonus Dégâts 4P"] = {
1227186,
},
["S03 – Objet – Enclave Écarlate – Démoniste – Bonus Dégâts 6P"] = {
1227196,
},
["Méchanceté"] = {
1227200,
},
["S03 – Objet – Enclave Écarlate – Démoniste – Bonus Tank 4P"] = {
1227204,
},
["S03 – Objet – Enclave Écarlate – Démoniste – Bonus Tank 2P"] = {
1227214,
},
["S03 – Objet – Enclave Écarlate – Démoniste – Bonus Tank 6P"] = {
1227228,
},
["S03 – Objet – Enclave Écarlate – Guerrier – Bonus Dégâts 2P"] = {
1227231,
},
["S03 – Objet – Enclave Écarlate – Guerrier – Bonus Dégâts 4P"] = {
1227232,
},
["S03 – Objet – Enclave Écarlate – Guerrier – Bonus Dégâts 6P"] = {
1227234,
},
["S03 – Objet – Enclave Écarlate – Guerrier – Bonus Protection 2P"] = {
1227237,
},
["S03 – Objet – Enclave Écarlate – Guerrier – Bonus Protection 4P"] = {
1227242,
},
["S03 – Objet – Enclave Écarlate – Guerrier – Bonus Protection 6P"] = {
1227245,
},
["Retirer la lame"] = {
1227298,
1227309,
1227358,
1227368,
},
["Membre VIP du club de la Haute"] = {
1227343,
},
["Ombre des ténèbres"] = {
1227406,
},
["Éradication"] = {
1227417,
},
["Os de kodo"] = {
1227509,
},
["Play Camera Grab Scene (DNT)"] = {
1227592,
},
["Play Timeline Scene (DNT)"] = {
1227593,
},
["Plongeon béni"] = {
1227696,
1227879,
},
["Puissance de Menethil"] = {
1227820,
},
["Tir de flèche"] = {
1227887,
},
["Lumière rituelle"] = {
1228007,
},
["Crémation"] = {
1228044,
1228046,
},
["Cycle des aptitudes de Beatrix (Étape01)"] = {
1228129,
},
["Cycle des aptitudes de Beatrix (Étape 02)"] = {
1228130,
},
["Cycle des aptitudes de Beatrix (Étape 03)"] = {
1228131,
},
["Cycle des aptitudes de Beatrix (Étape 04)"] = {
1228134,
},
["Cartouche explosive"] = {
1228298,
1228304,
},
["Coup double"] = {
1228366,
},
["Nappe de pétrole"] = {
1228372,
1228373,
1228374,
},
["Mèche allumée"] = {
1228375,
},
["(DNT) Power Bar Manager"] = {
1228479,
},
["Aura de Némésis"] = {
1228664,
},
["Feindre la mort permanent (adversaires écarlates)"] = {
1229007,
},
["Camarade de Chienchien"] = {
1229045,
},
["Déflagration divine"] = {
1229272,
1229275,
1229370,
1229396,
},
["Forger la lame"] = {
1229337,
},
["Dawnwoven Fabric Proc [DNT]"] = {
1229374,
},
["[DNT] Tim's Test Visual"] = {
1229423,
1235492,
},
["Tente du camp"] = {
1229432,
1229487,
1255248,
},
["Repos amplifié"] = {
1229451,
},
["Condamnation à mort"] = {
1229503,
},
["Bannière de faction"] = {
1229504,
1255249,
1263425,
1290398,
},
["Intelligence amplifiée"] = {
1229513,
},
["Chaise du camp"] = {
1229517,
1255250,
},
["Chances de coup critique amplifiées"] = {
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
["Bougie d’encens"] = {
1229705,
1255251,
},
["Fusée aveuglante"] = {
1229714,
1229730,
},
["Esprit amplifié"] = {
1229718,
},
["Feu de camp"] = {
1229736,
},
["Feu de camp accueillant"] = {
1229739,
1289723,
},
["Avantages du camp"] = {
1229741,
},
["Bocal à poisson"] = {
1229745,
1255254,
},
["Poisson"] = {
1229754,
},
["(DNT) Caldoran Phase 1 to 2 Transition Aura"] = {
1229756,
},
["Frappe autoritaire"] = {
1229760,
},
["(DNT) Ride Caldoran Vehicle"] = {
1230092,
},
["Caractéristiques amplifiées"] = {
1230098,
1230653,
},
["Entaille étripeuse"] = {
1230099,
},
["Ouverture sauvage"] = {
1230105,
},
["Fissure sauvage"] = {
1230106,
1231834,
},
["Trousse de premiers soins"] = {
1230117,
1255255,
},
["Endurance amplifiée"] = {
1230124,
},
["Magnétite"] = {
1230161,
1255256,
},
["Puissance d’attaque amplifiée"] = {
1230164,
},
["Meule à aiguiser"] = {
1230171,
1255257,
},
["Force supplémentaire"] = {
1230172,
},
["Pousser à la vérité"] = {
1230203,
},
["(DNT) Power Up Cosmetic"] = {
1230225,
1235413,
},
["Tir enchevêtrant"] = {
1230255,
1230283,
1231085,
},
["Mort de Gol’gere"] = {
1230288,
},
["Inferno profane"] = {
1230292,
1230295,
},
["(DNT) Fire Visuals"] = {
1230312,
1230313,
},
["Rage de la vengeance"] = {
1230319,
},
["Égide glaciaire"] = {
1230325,
1230326,
1230328,
1230330,
},
["Invocation de portail"] = {
1230333,
},
["Portail radieux"] = {
1230361,
},
["Disparition de Gol’gere"] = {
1230362,
},
["Effondrement de la cathédrale"] = {
1230509,
1230510,
1230511,
1230512,
1236655,
1236656,
1236675,
},
["Contremaître Bark"] = {
1230537,
},
["Appeler Thisalee"] = {
1230538,
},
["Puissance des sorts amplifiée"] = {
1230552,
},
["[DNT] Vehicle Force Cast"] = {
1230558,
1230646,
1255770,
},
["Puits de mana"] = {
1230564,
1255259,
},
["Téléportation vers Hyjal"] = {
1230578,
},
["Régénération de mana amplifiée"] = {
1230587,
},
["Attirer le métal"] = {
1230589,
},
["(DNT) Caldoran RP Stun"] = {
1230636,
1241465,
},
["Éruption ardente"] = {
1230638,
},
["Luth enchanté"] = {
1230643,
1255260,
},
["Téléportation vers Long-Guet"] = {
1230649,
},
["Robot vendeur de composants"] = {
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
["Flammesang"] = {
1230717,
},
["Tim's Test Weapon Visual"] = {
1230796,
},
["(DNT) Ash Weather"] = {
1230812,
1233376,
},
["Présence désastreuse"] = {
1230895,
1230897,
},
["Forme de vol"] = {
1230914,
},
["(DNT) Knights of the Crusade Cosmetic Aura"] = {
1230927,
},
["(DNT) Golden Ghost Aura"] = {
1230940,
},
["Expérience abandonnée"] = {
1230943,
},
["Infusion d’âmes"] = {
1230948,
1232093,
1232094,
1232095,
1232096,
1232104,
},
["Lame sombregravure"] = {
1231027,
1235705,
1235708,
},
["Placement du portiporteur"] = {
1231040,
},
["Pinch of Gunpowder Area Trigger [DNT]"] = {
1231070,
},
["Rupture de stock"] = {
1232387,
},
["Cible : Bouclier du vengeur"] = {
1231113,
},
["Bélier ravageur"] = {
1231147,
1231157,
1231168,
},
["Envoyer un message"] = {
1231173,
},
["Ralliement écarlate"] = {
1231202,
1231203,
1231204,
},
["Métamorphose glorieuse"] = {
1231212,
1231215,
},
["Inspiration retrouvée"] = {
1231227,
1231230,
1231231,
},
["Souffle de wyverne"] = {
1231245,
1231247,
},
["Lames de lumière"] = {
1231264,
},
["Lancer de la nourriture"] = {
1231272,
},
["Poursuite vertueuse"] = {
1231278,
},
["Arrestation citoyenne"] = {
1231280,
},
["Coup de poing fruité"] = {
1231284,
},
["Marque de guetteur"] = {
1231310,
},
["Division radieuse"] = {
1231314,
},
["Sort de Beatrix 1"] = {
1231338,
1231347,
},
["Assaut fracassant"] = {
1231355,
},
["Dévouement farouche"] = {
1231380,
1231381,
},
["Avatar divin"] = {
1231383,
1236306,
},
["Parler"] = {
1231384,
},
["Traque des ombres"] = {
1231385,
},
["Morsure brise-genou"] = {
1231397,
},
["Salon"] = {
1231400,
},
["Pot-de-vin"] = {
1231401,
},
["Coup d’état"] = {
1231404,
1231416,
1231420,
1231424,
1231764,
1231765,
},
["Querelle"] = {
1231433,
1231434,
1231435,
},
["Régicide"] = {
1231436,
},
["Grenade écarlate"] = {
1231456,
1232893,
},
["Invocation de Porte-Cendres"] = {
1231466,
},
["Réginicide"] = {
1231476,
1232182,
1232183,
},
["Application de la loi"] = {
1231488,
1231489,
1231490,
},
["Royauté déchue"] = {
1231491,
1231492,
1232184,
1232185,
1232186,
},
["Miséricorde par le feu"] = {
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
["Puissance de Vis’era"] = {
1231541,
1232842,
},
["Le temps, c’est de l’argent"] = {
1231503,
},
["Soif de Vis’era"] = {
1231505,
},
["Invocation de troupes (infanterie)"] = {
1231510,
},
["Révélation"] = {
1231511,
1248808,
1323377,
1323392,
1323400,
1323410,
1323418,
1323419,
},
["Invocation de troupes (cavalerie)"] = {
1231523,
},
["Invocation de troupes (mage)"] = {
1231524,
},
["Invocation de troupes (archer)"] = {
1231525,
},
["Invocation de troupes (prêtre)"] = {
1231526,
},
["Invocation de troupes (artillerie)"] = {
1231530,
},
["Rossée démoniaque"] = {
1231552,
1231555,
1231557,
1231558,
},
["Outils des nathrezims"] = {
1231556,
1231559,
1231560,
},
["Invocation de troupes"] = {
1231566,
},
["Force des flots"] = {
1231587,
},
["Chauffer la lame"] = {
1234253,
},
["Focalisation bestiale"] = {
1231590,
1231591,
},
["Filament du destin"] = {
1231595,
1231601,
1231603,
1232958,
1232959,
1232969,
1232976,
},
["Compagnon stupéfié"] = {
1231602,
},
["Débloquer"] = {
1231611,
},
["Téléportation vers un lieu sûr"] = {
1231615,
},
["Armement du canon"] = {
1231617,
},
["Visuel de roue"] = {
1231632,
},
["Flèches écarlates"] = {
1231642,
1231667,
1233151,
},
["(DNT) Remove Tony's God Mode"] = {
1231668,
},
["Cime de sacrifice"] = {
1231682,
1231683,
},
["Combat au mortier"] = {
1231685,
1231688,
1231705,
1231706,
1231709,
1237922,
},
["Appel de la marée haute"] = {
1231686,
1231687,
},
["Sabots fulminants"] = {
1231711,
1231712,
1231714,
1231715,
},
["Atonie"] = {
1231752,
},
["Enclume"] = {
1231768,
1231770,
},
["Phalange écarlate"] = {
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
["Gardiens de la nature"] = {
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
["Force de l’ours"] = {
1231883,
},
["Précision de la chouette"] = {
1231884,
},
["Vitesse du félin"] = {
1231886,
},
["Agilité du raptor"] = {
1231888,
},
["Puissance du gorille"] = {
1231891,
},
["Férocité du crocilisque"] = {
1231894,
},
["Illumination de M. Bigglesworth"] = {
1231896,
},
["Dernier étendard"] = {
1231903,
},
["Particule de possibilité"] = {
1231997,
1232004,
1232005,
1232200,
},
["Regard de Solistrasza"] = {
1232009,
},
["Domination écarlate"] = {
1232014,
},
["Territoire du Porte-Cendres"] = {
1232015,
},
["Aura d’effroi"] = {
1232021,
},
["Flamboiement écarlate"] = {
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
["Réfraction mystique"] = {
1232030,
1232031,
},
["Portail : ailleurs"] = {
1232033,
},
["Résilience de l’Aube"] = {
1232037,
},
["Coalescence bleue"] = {
1232038,
},
["Coalescence rouge"] = {
1232039,
},
["Coalescence pourpre"] = {
1232040,
},
["Ambition"] = {
1232043,
1232046,
},
["Main de la justice renaissante"] = {
1232045,
1232050,
},
["Appel de classe"] = {
1232049,
1232643,
1232644,
1238323,
1239114,
},
["Poursuite ambitieuse"] = {
1232051,
},
["Face"] = {
1232052,
},
["Doublon porte-bonheur"] = {
1233280,
},
["Revitalisation"] = {
1286044,
1290042,
},
["Troupes aléatoires"] = {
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
["Coalescence verte"] = {
1232141,
},
["Coalescence jaune"] = {
1232142,
},
["Coalescence orange"] = {
1232144,
},
["Puissance d’attaque – Farouche (+700)"] = {
1232151,
},
["Puissance d’attaque – Farouche (+645)"] = {
1232152,
},
["Hybride soins/dég sorts 317/106"] = {
1232158,
},
["Hybride soins/dég sorts 294/98"] = {
1232159,
},
["Hybride soins/dég sorts 271/91"] = {
1232160,
},
["Hybride soins/dég sorts 249/83"] = {
1232161,
},
["Hybride soins/dég sorts 114/38"] = {
1232162,
},
["Hybride soins/dég sorts 117/39"] = {
1232163,
},
["Hybride soins/dég sorts 119/40"] = {
1232164,
},
["Hybride soins/dég sorts 121/41"] = {
1232165,
},
["Hybride soins/dég sorts 123/42"] = {
1232166,
},
["Hybride soins/dég sorts 125/42"] = {
1232167,
},
["Frappe débilitante"] = {
1232190,
1232191,
},
["Créer"] = {
1232202,
1297048,
1308883,
},
["Armistice"] = {
1232218,
},
["Caladroche"] = {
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
["Détonateur"] = {
1232279,
},
["Boursouflage aberrant"] = {
1232333,
1232670,
},
["Ajout de page"] = {
1232345,
},
["Échange de corps"] = {
1232378,
},
["Aura de domination"] = {
1232383,
1232572,
},
["Aura de gardien"] = {
1232384,
1232575,
},
["Aura de libération"] = {
1232385,
1232581,
},
["Appel du commandant"] = {
1232386,
},
["Épine de rose"] = {
1232390,
1232639,
1233247,
},
["Portails écarlates"] = {
1232393,
},
["Effet portail : enclave Écarlate"] = {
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
["Choc affaiblissant"] = {
1232685,
},
["Blessure affaiblissante"] = {
1232686,
},
["Ruée"] = {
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
["Flèche écarlate"] = {
1232839,
},
["[DNT] Stealth"] = {
1232994,
},
["Gâchette"] = {
1235132,
},
["Sleep"] = {
1233025,
},
["Cri de bataille"] = {
1233293,
},
["(DNT) Hallway Corpse Beg"] = {
1233347,
},
["Marteau divin"] = {
1233348,
1233350,
1233361,
1233362,
},
["(DNT) Hallway Corpse Cry"] = {
1233369,
},
["Rétribution vertueuse"] = {
1233396,
},
["Tirs piégés"] = {
1233451,
},
["[DNT] Righteous Reckoning"] = {
1233468,
},
["Bouclier vengeur"] = {
1233525,
},
["Rempart à pointes"] = {
1233552,
},
["Emprise écarlate"] = {
1233848,
},
["Armure d’infernaliste"] = {
1233988,
},
["Ça va heurter"] = {
1234005,
},
["Force téméraire"] = {
1234031,
},
["Score de blocage 7"] = {
1234033,
},
["Score de blocage 9"] = {
1234034,
},
["Score de blocage 6"] = {
1234035,
},
["Score de blocage 4"] = {
1234036,
},
["Score de blocage 3"] = {
1234037,
},
["Chances de toucher augmentées 2"] = {
1234041,
1234806,
},
["Expertise augmentée 2"] = {
1234042,
1234807,
},
["Ruse du gladiateur"] = {
1234067,
},
["Frapper plus fort"] = {
1234069,
},
["Lames déferlantes"] = {
1234071,
},
["Augmente les dégâts d’ombre de 76"] = {
1234085,
},
["Augmente les dégâts d’ombre de 73"] = {
1234086,
},
["DO NOT TRANSLATE"] = {
1234256,
1237635,
},
["Taillader et détruire"] = {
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
["Création"] = {
1234596,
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
["Précision avicole (fusils) : Tir automatique"] = {
1234972,
},
["Précision avicole (fusils) : Tir des arcanes"] = {
1234973,
},
["Précision avicole (fusils) : Flèches multiples"] = {
1234976,
},
["Précision avicole (fusils) : Piqûre de scorpide"] = {
1234977,
},
["Précision avicole (fusils) : Morsure de serpent"] = {
1234978,
},
["Précision avicole (fusils) : Morsure de vipère"] = {
1234979,
},
["Précision avicole (fusils) : Tir assuré"] = {
1234980,
},
["Précision avicole (fusils) : Tir mortel"] = {
1234981,
},
["Poultry Precision (Guns) 3"] = {
1234983,
},
["Précision avicole (fusils) : Trait provocateur"] = {
1234984,
},
["Précision avicole (fusils) : Tir tranquillisant"] = {
1234987,
},
["Précision avicole (fusils) : Visée"] = {
1234990,
},
["Précision avicole (fusils) : Tir explosif"] = {
1234991,
},
["Précision avicole (fusils) : Impact de Tir explosif"] = {
1234992,
},
["Précision avicole (fusils) : Piqûre de wyverne"] = {
1234993,
},
["Précision avicole (fusils) : Lance-piège givrant"] = {
1234994,
},
["Précision avicole (fusils) : Lance-piège de givre"] = {
1234997,
},
["Précision avicole (fusils) : Lance-piège d’immolation"] = {
1234998,
},
["Précision avicole (fusils) : Lance-piège explosif"] = {
1234999,
},
["Précision avicole (fusils) : Fusée éclairante"] = {
1235000,
},
["Précision avicole (fusils) : Salve"] = {
1235002,
},
["Précision avicole (fusils) : Trait de choc"] = {
1235003,
},
["Précision avicole (fusils) : Tir de dispersion"] = {
1235004,
},
["Lunette de précision avicole"] = {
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
["Chevaucher le gryphon"] = {
1235140,
},
["[DNT] Eject all Passengers"] = {
1235141,
},
["Cueillette"] = {
1235236,
},
["Ingénierie"] = {
1235244,
1240947,
1240958,
1240969,
1240982,
},
["Croisade écarlate"] = {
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
["Météo extrême"] = {
1243823,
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
},
["800M-Expérimental"] = {
1236848,
},
["Magnetic Object [DNT]"] = {
1236922,
},
["(DNT) Energize Self"] = {
1237114,
},
["Augmente les dégâts d’ombre"] = {
1237162,
1237164,
1237165,
},
["Conduit sacré"] = {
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
["Étourdir"] = {
1238096,
1323500,
},
["S03 – Objet – Naxxramas – Chaman – Amélioration (bonus pour 2 pièces)"] = {
1238149,
},
["Lumière du soleil"] = {
1239543,
},
["Téléportation de la cible à soi"] = {
1240062,
},
["Critique augmenté 2 – Tout"] = {
1240071,
},
["Empêcher le gel du temps"] = {
1240113,
},
["Redécouverte de la Lumière"] = {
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
["S03 – Objet – Enclave Écarlate – Paladin – Bonus Palafoudre 2P"] = {
1240571,
},
["S03 – Objet – Enclave Écarlate – Paladin – Bonus Palafoudre 6P"] = {
1240573,
},
["Éclair des arcanes"] = {
1327505,
},
["Manamorphose"] = {
1240869,
},
["Lames sans repos"] = {
1241797,
},
["Invocation d’un compagnon aigle"] = {
1242393,
},
["(DNT) Bloodmane Cosmetic Equipment"] = {
1242694,
},
["Rugissement d’intimidation"] = {
1242884,
},
["Tactiques démoniaques"] = {
1243030,
},
["(DNT) Summon Implode Stalker"] = {
1243108,
},
["Glissé !"] = {
1243170,
},
["Diablement étanche"] = {
1243264,
1243265,
1243268,
},
["Diablotins !!"] = {
1243312,
1243318,
},
["(DNT) Imp Spawn Spell"] = {
1243319,
},
["Open Book Visual"] = {
1243327,
},
["Creuser"] = {
1246455,
1253772,
1292570,
},
["(DNT) Bonesnout Charge Active"] = {
1243562,
1243564,
},
["Charge sauvage"] = {
1243805,
1269864,
1269865,
1269874,
},
["Faim rassasiée"] = {
1243845,
},
["Soif étanchée"] = {
1243847,
1247183,
},
["[DNT] Vek'zol Trigger"] = {
1243958,
},
["[DNT] Summon Noxious Slimes"] = {
1243965,
},
["Bien nourri – bonus d’EXP"] = {
1243969,
},
["Test de gombo de crocilisque"] = {
1244245,
},
["Potion de soins mineure"] = {
1244431,
},
["[DNT] Leyline Rift Visual Aura"] = {
1244447,
},
["Arme improvisée"] = {
1244482,
},
["Froide revanche"] = {
1244493,
1245095,
},
["Potion de soins inférieure décolorée"] = {
1244645,
},
["Potion de soins décolorée"] = {
1244646,
},
["Potion de soins supérieure décolorée"] = {
1244647,
},
["Potion de soins excellente décolorée"] = {
1244648,
},
["Traits de flamme"] = {
1244671,
1244674,
},
["Restaurer"] = {
1244951,
},
["Traits de l’ombre"] = {
1245010,
1245011,
},
["Traits de givre"] = {
1245086,
1245088,
},
["Traits de foudre"] = {
1245113,
1245114,
},
["Rugissement bestial"] = {
1245119,
},
["Item Script Test [DNT]"] = {
1245158,
},
["Mutilation vicieuse"] = {
1245164,
},
["Élixir des arcanes mineur"] = {
1245246,
},
["Bâtonnet en cuivre"] = {
1245287,
},
["[DNT] Summon Large Noxious Slimes"] = {
1245288,
},
["De poussière à granules"] = {
1245320,
},
["Baguette d’entraînement de novice"] = {
1245321,
},
["Invocation de Minimus Tentaculus"] = {
1245705,
},
["Chasse aux nuisibles"] = {
1245713,
},
["Trouver cible"] = {
1245714,
},
["Shadow Channeling - Channel Cast Visual"] = {
1245747,
},
["Purge"] = {
1245883,
},
["Invocation de grondeur"] = {
1246059,
},
["Invocation de grondeurs"] = {
1246092,
},
["Extirpation cramoisie"] = {
1246453,
1246456,
},
["Envie de tuer"] = {
1246475,
},
["Plantation de graine"] = {
1246989,
},
["Marque des satyres"] = {
1247224,
},
["Protection profane"] = {
1247237,
},
["Remplir la caisse"] = {
1316591,
1316595,
1316596,
1316597,
1316598,
},
["Équiper la tenue de transmogrification"] = {
1247613,
1263886,
1283376,
},
["Flétan épineux"] = {
1247741,
},
["(DNT) Profane Totem Death Visuals"] = {
1247916,
},
["Effacer les transmogrifications actuelles"] = {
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
["Denrée nutritive"] = {
1249517,
},
["Lanceur de glaive"] = {
1248471,
},
["Tir de glaive"] = {
1248473,
},
["Augmente les soins de 100"] = {
1248637,
},
["[DNT] Rimtori Ritual Trigger"] = {
1248672,
},
["Fraxinus le Jeune"] = {
1249183,
},
["Teinture céruléenne"] = {
1249630,
},
["Teinture magenta"] = {
1249631,
},
["Teinture viridienne"] = {
1249632,
},
["Acide sulfurique"] = {
1249633,
},
["Papier de verre"] = {
1249634,
},
["Fonte d’azerothium"] = {
1249637,
},
["Désorientation d’invocation"] = {
1324106,
},
["Credit Granter"] = {
1249828,
1257129,
},
["Quête"] = {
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
["Lien faiblissant"] = {
1250421,
},
["Le Tout-fourrure"] = {
1250617,
1250618,
},
["Potion de sens de prédateur"] = {
1250900,
},
["Amélioration du puits"] = {
1250834,
},
["Amélioration des tentes"] = {
1250840,
},
["Amélioration d’étoffe"] = {
1251214,
},
["Transport"] = {
1251231,
},
["Augmente les dégâts de feu de 73"] = {
1251380,
},
["Parachute"] = {
1251394,
},
["Mélodie de Paeonia"] = {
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
["Séchage complet"] = {
1251691,
},
["Fraîcheur"] = {
1251693,
},
["Potion de brume caustique"] = {
1252526,
},
["Potion de brume déroutante"] = {
1252545,
},
["Séchage"] = {
1252017,
},
["Sang envenimé"] = {
1251993,
},
["Chances de toucher augmentées 1 – ensemble impérial"] = {
1251990,
},
["Critique augmenté 1 – tout – ensemble impérial"] = {
1251991,
},
["Test de saignement"] = {
1252000,
},
["Critique augmenté 1 – tout – ensemble béni en plaques"] = {
1252010,
},
["Augmente les dégâts des sorts de 21 – ensemble béni en plaques"] = {
1252012,
},
["Chances de toucher augmentées 2 – ensemble béni en plaques"] = {
1252013,
},
["Pluie torrentielle"] = {
1252030,
1269958,
},
["1d6"] = {
1252083,
},
["(DNT) TEST Mini Visuals"] = {
1252100,
},
["Activation"] = {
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
["Câble"] = {
1252180,
1252183,
},
["(DNT) TEST Skeleton Mini Visuals"] = {
1252188,
},
["Rouages"] = {
1252189,
},
["Bouffée de vent"] = {
1252460,
},
["Descendre l’ascenseur"] = {
1252482,
1252512,
},
["Raccourci culinaire"] = {
1252879,
},
["Portail vers Dalaran"] = {
1253127,
1330181,
},
["Chronomètre"] = {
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
["Fuite !"] = {
1253200,
},
["[DNT] Head Scratcher"] = {
1253298,
},
["Festin de licorne"] = {
1253321,
},
["Vous dégagez une odeur d’ordures"] = {
1253348,
},
["Odeur d’ordures"] = {
1253351,
},
["Traction forte"] = {
1253365,
1253366,
},
["Présence spectracle"] = {
1253375,
},
["(DNT) Raise Dead Spawn Spell"] = {
1253413,
},
["Volonté déclinante"] = {
1253414,
},
["Play Stay A While Scene (DNT)"] = {
1253673,
},
["Invocation d’un mort-vivant"] = {
1253999,
1254002,
},
["Affûter les outils"] = {
1254090,
},
["Lancer les dés !"] = {
1254170,
1254215,
1254217,
1254220,
1254221,
1254233,
},
["Récompense éternelle"] = {
1254268,
1254269,
1254287,
},
["(DNT) Coin Area Trigger"] = {
1254344,
1254348,
},
["Morsure de l’angoisse"] = {
1254442,
1254443,
1254444,
1254446,
},
["Rouge furie"] = {
1254480,
},
["Insectes bourdonnants"] = {
1254492,
},
["Détonation sauvage"] = {
1254516,
1254523,
1254524,
},
["Épuration"] = {
1254546,
},
["En terrain glissant"] = {
1254562,
1254565,
},
["Des pirates !"] = {
1254585,
1254586,
},
["Marque d’Akir"] = {
1254832,
},
["[DNT] Complete Quest"] = {
1254837,
1259327,
},
["Canalisation des vents"] = {
1254892,
1265896,
},
["Offrande de Shen’dar"] = {
1254945,
},
["Marque d’honneur"] = {
1255230,
1255231,
},
["Esprit du vent"] = {
1255944,
1297994,
1317253,
},
["Creux du vent"] = {
1255945,
},
["Bourrasque en forêt"] = {
1255946,
},
["Trigger Aura"] = {
1255949,
1263377,
1269707,
1286240,
1305729,
},
["Frappe-tout"] = {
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
["Poids plume"] = {
1256158,
},
["Rayon de traction"] = {
1256161,
},
["Caravane en selle"] = {
1256168,
},
["Lévitation de prêtresse"] = {
1256187,
},
["Rayon de protection du pylône"] = {
1256522,
},
["Rayon de mana"] = {
1256531,
},
["Dompté"] = {
1256537,
1256690,
},
["Pont venteux"] = {
1256704,
1256717,
1326608,
},
["Poussière de voltemouche"] = {
1257014,
},
["En colère !"] = {
1257019,
},
["Lancer d’os"] = {
1258367,
},
["Invocation de l’Index Esoteria"] = {
1258483,
},
["Augmente les soins de 22 et les dégâts de 8"] = {
1258494,
},
["Esprit augmenté 10"] = {
1258496,
},
["Bénédiction de Zéphras"] = {
1258510,
},
["Fuite vers un lieu sûr"] = {
1258518,
},
["À terre"] = {
1258519,
},
["Créer un échantillon d’eau"] = {
1258764,
1258777,
},
["Création de bâton"] = {
1258784,
},
["Skeleton Spawn Visual"] = {
1258819,
},
["Note de Faladiel"] = {
1258832,
},
["Enfouissement osseux"] = {
1258969,
},
["Secours du captif gelkis"] = {
1259002,
},
["Fantôme de Shen’dralas"] = {
1259284,
},
["Cataplasme simple"] = {
1259342,
},
["Garrot en laine"] = {
1259347,
},
["Portail vers les flèches Rohashi"] = {
1259410,
1271396,
},
["Marche sur l’air"] = {
1259417,
},
["(DNT) Cosmetic Kneel"] = {
1259487,
},
["(DNT) Cosmetic Cry"] = {
1259489,
},
["Criailleuse nouveau-née"] = {
1259630,
},
["Connaissance élémentaire"] = {
1259707,
},
["Bénédiction du vent"] = {
1259710,
},
["Volonté de survie"] = {
1259718,
},
["Précision artisanale"] = {
1259719,
},
["Chasseur de gros gibier"] = {
1259721,
},
["Lumière d’Élune"] = {
1259799,
},
["Tambours de guerre"] = {
1259907,
},
["Affaibli"] = {
1260001,
},
["Invocation RP"] = {
1260167,
},
["Bannière gelkis"] = {
1260168,
},
["Toucher du tombeau"] = {
1260189,
1260201,
},
["Stick Brain [DNT]"] = {
1260282,
},
["Lancer de bâton"] = {
1260283,
},
["Attraper le bâton"] = {
1260287,
},
["Tente enflammée"] = {
1260624,
1291434,
1291435,
1291436,
1291437,
},
["Brûler la tente"] = {
1260645,
},
["[DNT] Pet Run Away Test"] = {
1260743,
},
["Pistage"] = {
1260789,
1304281,
},
["Espionnage"] = {
1261177,
},
["(DNT) Jason's Melancholy"] = {
1261190,
1261191,
},
["Lancer de glaive"] = {
1261221,
1261222,
},
["Réparation"] = {
1261425,
},
["Déblocage de titre de personnage"] = {
1261773,
1261774,
},
["Emmêlée"] = {
1261939,
},
["(DNT) Kathris Vehicle"] = {
1261985,
},
["(DNT) Kathris Seat Spell"] = {
1262002,
},
["Paquet de lettres"] = {
1262139,
},
["Petite cible"] = {
1262149,
},
["Repoussement"] = {
1262207,
1262670,
},
["Perle d’Élune"] = {
1262321,
},
["Valse aquatique de Rathiril"] = {
1262528,
},
["Examen des dimensions"] = {
1262542,
},
["Embraser"] = {
1262884,
},
["Écrabouillable"] = {
1262920,
},
["Jardin de pierres"] = {
1279455,
1279456,
1279459,
1279537,
1279538,
1279539,
},
["Cri bouillant"] = {
1263086,
1328837,
1328865,
},
["T1 Set Piece Test"] = {
1263095,
},
["Attaque rapide I"] = {
1263099,
},
["Attaque rapide II"] = {
1263100,
},
["Attaque rapide III"] = {
1263102,
},
["Attaque rapide IV"] = {
1263104,
},
["Attaque rapide V"] = {
1263107,
},
["Attaque rapide VI"] = {
1263109,
},
["Attaque rapide VII"] = {
1263110,
},
["Attaque lente I"] = {
1263111,
},
["Attaque lente II"] = {
1263113,
},
["Attaque lente III"] = {
1263114,
},
["Crachat putride"] = {
1263244,
1263726,
},
["Fouettépine"] = {
1263260,
},
["Épines enchâssées"] = {
1263261,
},
["Mana siphonné"] = {
1263337,
},
["Portail vers la chambre Pourpre"] = {
1263296,
1297791,
1297938,
},
["T2 Set Piece Test"] = {
1263335,
},
["Tentative d’invocation d’un ravageur mort-vivant"] = {
1263343,
},
["T3 Set Piece Test"] = {
1263349,
},
["T4 Set Piece Test"] = {
1263352,
},
["Boulets et chaînes"] = {
1263356,
},
["Briser la chaîne"] = {
1263364,
},
["Flag Tracking Quest"] = {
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
["(DNT) Water Dunk Cosmetics"] = {
1263380,
},
["Foudre théâtrale"] = {
1263388,
1263389,
1263390,
1263407,
},
["Invocation d’un grognegroin"] = {
1263443,
},
["Rire de guerre"] = {
1263629,
},
["Création d’objet"] = {
1263704,
1313504,
1319468,
1319489,
1319508,
1313642,
1314266,
1314742,
},
["Effet portail : Dalaran"] = {
1263986,
},
["(DNT) Water Dunk Aura"] = {
1264000,
},
["Parler aux animaux"] = {
1264118,
},
["Souvenirs oubliés"] = {
1264340,
},
["Yeux bleus"] = {
1264377,
},
["Yeux verts"] = {
1264400,
},
["Yeux rouges"] = {
1264401,
1272112,
},
["Secousse de statue"] = {
1264413,
},
["Aboiement extrêmement bruyant"] = {
1264437,
},
["Déflagration sonore"] = {
1264483,
1264484,
1264486,
1264487,
1264488,
},
["Apparition"] = {
1294660,
},
["Éclaboussure funeste"] = {
1264694,
1265472,
1265484,
},
["Pincer"] = {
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
["À moi !"] = {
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
["Pourfendeur sauvage"] = {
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
["Heurt de mauvais vent"] = {
1265416,
},
["Œil attentif"] = {
1265497,
1265500,
},
["Conquérant de Nécrobi"] = {
1265557,
},
["Toile"] = {
1265887,
1265888,
1265890,
1265891,
1265892,
},
["Invocation de sang virulent d’Agamaggan"] = {
1265854,
},
["Canalisation du vent"] = {
1265889,
},
["Lumière fantôme"] = {
1265983,
},
["Flèches Rohashi"] = {
1266084,
},
["Crachat de corrosion"] = {
1266240,
},
["Volée d’os"] = {
1266271,
},
["Récupérer la cargaison de messager"] = {
1266359,
},
["Châtiment élémentaire"] = {
1266401,
},
["Dummy Aura"] = {
1266456,
},
["Lunettes de sécurité"] = {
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
["Plumerang"] = {
1271487,
},
["Batterie rechargeable super sûre"] = {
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
["Rituel terminé"] = {
1267010,
},
["Mort instantanée"] = {
1267059,
},
["Bouclier abyssal"] = {
1267113,
},
["Redirection des arcanes"] = {
1267199,
},
["Forme de corbeau de l’effroi"] = {
1268774,
},
["Forme d’araignée"] = {
1268815,
},
["Forme de lézard-tonnerre"] = {
1268826,
},
["Forêt de Trombenoire de Zéphras"] = {
1268954,
},
["Chuterêve"] = {
1269045,
1269931,
},
["Convoquer les esprits"] = {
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
["Recalibrateur de prototype"] = {
1269140,
},
["Forme sauvage"] = {
1269150,
},
["Transporteur du mont Hyjal"] = {
1269351,
},
["Panne de transporteur (mont Hyjal)"] = {
1269353,
},
["Cyclone Teleport Spawn VFX"] = {
1269456,
},
["Portail vers Valanaar"] = {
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
["Ranger la plume"] = {
1269581,
1269582,
},
["Hurlement effroyable"] = {
1269585,
},
["Lacération redoutable"] = {
1269603,
},
["Tombeau soyeux"] = {
1269772,
},
["Heurt sauvage"] = {
1269868,
1269877,
},
["Tempête de poussière"] = {
1269929,
},
["Couronne des cieux"] = {
1269934,
},
["Vigueur de l’âme"] = {
1269940,
1269945,
1270187,
},
["Cendres gangrenées"] = {
1269955,
1308718,
},
["Neige fondante"] = {
1269960,
},
["Soleil brûlant"] = {
1269962,
},
["Vent violent"] = {
1269966,
},
["Pierre chargée"] = {
1270060,
},
["Scission de l’âme"] = {
1270099,
},
["[DNT] Illusion"] = {
1270104,
1270105,
},
["Étendard de l’Alliance"] = {
1270173,
},
["Agonie ligeracine"] = {
1270257,
},
["Lire la note"] = {
1270518,
},
["Ramasser la note"] = {
1270590,
},
["(DNT) Mana Regen"] = {
1270623,
1270631,
},
["Rêve instable"] = {
1270643,
1270810,
},
["Réveil sans rêve"] = {
1270648,
},
["Brèche furieuse"] = {
1270825,
},
["Pouletisation !"] = {
1270942,
1270943,
1270944,
},
["(DNT) Linken' Boots of Iron"] = {
1270957,
1289413,
},
["Ronces écrasantes"] = {
1271002,
},
["(DNT) Crushing Bramble Cosmetic Dummy"] = {
1271010,
},
["Vol fluide"] = {
1271019,
1271020,
},
["Mécanisme coincé"] = {
1271044,
},
["Suivi du Camoufleur"] = {
1271280,
},
["Test de dissolution"] = {
1271393,
},
["Protection de la marque lunaire"] = {
1271412,
},
["Falsifier le certificat d’artisanat"] = {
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
["Éviscération"] = {
1271520,
},
["Protection de la marque ombreuse"] = {
1271565,
},
["Veine de cuivre"] = {
1271688,
},
["Extraction d’une veine"] = {
1271691,
1278115,
},
["(DNT) Fog of War Visual"] = {
1271819,
},
["Frappe révoltante"] = {
1271844,
},
["Implorer les brumes"] = {
1271853,
1315307,
},
["Brouillard de rénovation"] = {
1271864,
1271865,
1289927,
},
["Agonie frémissante"] = {
1271866,
1271868,
},
["Veine d’étain"] = {
1272212,
},
["Veine d’argent"] = {
1272213,
},
["Veine de fer"] = {
1272214,
},
["Veine d’or"] = {
1272215,
},
["Veine de mithril"] = {
1272216,
},
["Veine de vrai-argent"] = {
1272217,
},
["Veine de sombrefer"] = {
1272218,
},
["Veine de thorium"] = {
1272219,
},
["Veine de thorium riche"] = {
1272220,
},
["Veine de thorium lourd"] = {
1272221,
},
["Herbe énorme"] = {
1272222,
},
["Cueillette d’herbes"] = {
1272223,
},
["Pacifique"] = {
1272224,
},
["Feuillargent"] = {
1272274,
},
["Terrestrine"] = {
1272275,
},
["Mage royal"] = {
1272340,
},
["Églantine"] = {
1272343,
},
["Étouffante"] = {
1272356,
},
["Lien immuable"] = {
1272366,
1272371,
1272446,
1272447,
},
["Doulourante"] = {
1272367,
},
["Aciérite sauvage"] = {
1272368,
},
["Tombeline"] = {
1272369,
},
["Sang-royal"] = {
1272370,
},
["Vietérule"] = {
1272417,
},
["Pâlerette"] = {
1272418,
},
["Dorépine"] = {
1272419,
},
["Moustache de Khadgar"] = {
1272420,
},
["Hivernale"] = {
1272436,
},
["Lotus pourpre"] = {
1272492,
},
["Soleillette"] = {
1272494,
},
["Champignon fantôme"] = {
1272495,
},
["Sansam doré"] = {
1272496,
},
["Aveuglette"] = {
1272529,
},
["Feuillerêve"] = {
1272530,
},
["Sauge-argent des montagnes"] = {
1272531,
},
["Gromsang"] = {
1272532,
},
["Pluie de flèches"] = {
1272591,
1272594,
1272606,
1323240,
1323243,
},
["Effacer la tenue de transmogrification"] = {
1272615,
1283375,
},
["Lotus noir"] = {
1272651,
},
["Fleur de peste"] = {
1272655,
},
["Larmes d’Arthas"] = {
1272660,
},
["Chapeglace"] = {
1272665,
},
["Hantefeuille"] = {
1272737,
},
["Sauge démoniaque"] = {
1272739,
},
["Ricochet"] = {
1272758,
1272767,
},
["Tir chargé"] = {
1272771,
},
["Chevaucher un hippogriffe"] = {
1272829,
1284191,
},
["Bond tempétueux"] = {
1272959,
},
["Ragoût copieux"] = {
1273320,
},
["Generic Ping"] = {
1273316,
},
["Récolte"] = {
1273960,
},
["Victime d’une blessure"] = {
1275511,
1277257,
},
["Téléportation aux Carmines"] = {
1275834,
},
["Téléportation vers la gorge du Sombre murmure"] = {
1275867,
},
["Mare de sang"] = {
1276042,
1276061,
},
["Dépravation"] = {
1276379,
},
["Harponner le poisson"] = {
1276429,
},
["Au repos"] = {
1276442,
1276443,
1286090,
1321861,
1331671,
},
["(DNT) Burned Cosmetic"] = {
1276963,
},
["Culture d’herbes"] = {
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
["Créature – Aucune régénération des points de vie"] = {
1277093,
},
["Défaite"] = {
1277095,
},
["(DNT) Spawn Visuals"] = {
1277222,
1289279,
},
["Appât de pêche"] = {
1277246,
},
["Appel de l’eau"] = {
1277346,
1277347,
},
["Grâce divine"] = {
1277387,
},
["[DNT] Ping Scouts"] = {
1277397,
},
["Rempart profane"] = {
1277405,
1277406,
},
["Éclair déconcertant"] = {
1277662,
},
["Plan d’urgence"] = {
1277663,
},
["Coral Visual Test"] = {
1277636,
},
["Enfouissement"] = {
1287813,
},
["Jardinage"] = {
1278062,
},
["Appât appâteur"] = {
1278067,
},
["Tannage"] = {
1278068,
},
["Chant"] = {
1278201,
1281639,
1281640,
},
["Portail éolide vers Dalaran"] = {
1278902,
1278903,
},
["Always Injured"] = {
1278910,
},
["1.60.0 ALPHA RIDING TEMP (DO NOT TRANSLATE)"] = {
1278991,
},
["Invocation d’un cheval de guerre"] = {
1279400,
},
["Color Test"] = {
1279522,
},
["Épuration de mixture"] = {
1279600,
},
["[DNT] Concoction Enrage"] = {
1279601,
},
["Porter un outil"] = {
1280322,
},
["Pêche peu commune"] = {
1280341,
},
["Pêche rare"] = {
1280342,
},
["Ping de foule"] = {
1280532,
},
["Notes sur les armes de Trevan"] = {
1280553,
},
["Prendre l’outil au renard"] = {
1280586,
},
["Friandise pour sanglier"] = {
1280662,
},
["Pour Bolder’ok !"] = {
1280856,
},
["Triomphe dans l’arène du maître du sang"] = {
1280857,
},
["Dissipation d’ombre"] = {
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
["Donner le butin"] = {
1281645,
},
["Guide naturel"] = {
1281744,
},
["Récemment enchevêtré"] = {
1281887,
},
["Touffe de Renalard"] = {
1282189,
},
["Planter les graines"] = {
1282389,
1282731,
1282732,
1282734,
},
["PV à 50 %"] = {
1282422,
},
["Velours de Kala’th"] = {
1282429,
},
["Moustache de Shalla’kal"] = {
1282430,
},
["Ciel"] = {
1282448,
},
["Résilience aberrante"] = {
1282495,
},
["Ping de recrue de Fort-Lointain"] = {
1282510,
},
["Nager"] = {
1282571,
},
["Legacy System - Create Trait Config"] = {
1282612,
},
["Croiser les graines"] = {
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
["Récupérer l’héritage"] = {
1282793,
},
["Placement"] = {
1282951,
},
["Personnage bien nourri"] = {
1283082,
1294007,
1302064,
},
["Pistage de viande"] = {
1283098,
},
["Réprimande"] = {
1283101,
},
["Feu de camp proche"] = {
1283391,
},
["DEBUG - Projected Texture"] = {
1283620,
},
["Désenchantement amplifié"] = {
1283701,
},
["Lien des ténèbres"] = {
1283792,
},
["Fumée gangrenée"] = {
1283793,
},
["Toque de chef"] = {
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
["Définitivement démoniste"] = {
1283919,
},
["Portail vers Hurlevent"] = {
1284040,
1284041,
1330425,
},
["Invocation d’un hippogriffe"] = {
1284169,
1284194,
1284195,
},
["Force Summoner to Ride Vehicle"] = {
1284192,
},
["Éjection de tous les passagers"] = {
1284193,
},
["Piétinement lourd"] = {
1284381,
},
["Auto-étourdissement"] = {
1284384,
},
["[DNT] Death of Jereman"] = {
1284385,
},
["Stase"] = {
1284450,
},
["Drapeau des îles des Sombrelances"] = {
1284560,
},
["Récupérer de la sève de marcheur du bosquet"] = {
1284659,
},
["Huile de coude ajoutée"] = {
1285704,
1299525,
},
["Appuyer sur le bouton"] = {
1285824,
},
["Monte de trotteur des trombes"] = {
1285849,
1285853,
},
["Cible de chasse…"] = {
1285903,
},
["Charger un glaive"] = {
1285919,
1285922,
},
["Vent hurlant"] = {
1285990,
1286338,
},
["Tir incendiaire"] = {
1285992,
},
["Rugissement surpuissant"] = {
1286052,
1289145,
},
["Ghost Visual"] = {
1286118,
1298827,
1299248,
},
["Lumière bleue"] = {
1286121,
},
["Effet portail : Rêve d’émeraude"] = {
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
["Amour débordant"] = {
1286580,
},
["État d’emote (Danse)"] = {
1286582,
},
["Aboiement de salut"] = {
1286599,
},
["Attaque de requin"] = {
1286850,
1323184,
},
["[DNT] Enraged Hyjal Owl"] = {
1287051,
},
["Entoilage !"] = {
1287080,
},
["Lancer des graines enchantées"] = {
1298325,
},
["Réinitialiser les talents"] = {
1287171,
},
["[DNT] Spirit of the Stag"] = {
1287329,
},
["Fusée éclairante de soufre"] = {
1287455,
},
["[DNT] Give loot"] = {
1287541,
},
["Exténuation"] = {
1287573,
1323390,
},
["Possession instable"] = {
1287664,
},
["En pause"] = {
1287672,
},
["Geignement perçant"] = {
1287735,
},
["(DNT) Moonbeam Cosmetic"] = {
1287760,
},
["Eau bénite"] = {
1287773,
},
["Évasion surnaturelle"] = {
1287801,
},
["Sang de la mère des couvées"] = {
1287808,
},
["Fureur Blackhand"] = {
1287839,
1301922,
},
["Œil de la bête"] = {
1318846,
},
["[DNT] Summon Forlorn Ghost"] = {
1287973,
},
["Amorce de transition de phase"] = {
1288007,
1288008,
},
["[DNT] Summon Enraged Ghost"] = {
1288047,
},
["Rêve"] = {
1288099,
},
["Panneau de test"] = {
1288105,
},
["[DNT] Quercus Nearby Aura"] = {
1288136,
},
["[DNT] Quercus Nearby Focus"] = {
1288142,
},
["Panneau d’artisanat orc"] = {
1288242,
1288243,
1288244,
1288245,
1288246,
1288247,
1288248,
},
["Panneau d’artisanat nain"] = {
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
["Force de la lune"] = {
1288479,
},
["Glaive tournoyant"] = {
1288524,
},
["Chakram"] = {
1288525,
},
["Chakram volant"] = {
1288536,
},
["Floraison"] = {
1328621,
},
["[DNT] Anim Replacement Template"] = {
1288700,
},
["[DNT] Anim Replacement Despawn -> Stand"] = {
1288702,
},
["RAF – Aucune réévaluation d’IA"] = {
1288899,
1289999,
},
["Communion d’émeraude"] = {
1289121,
1289122,
1289123,
1289124,
},
["Forme de félin redoutable"] = {
1289136,
},
["Empalement"] = {
1289250,
},
["Lancer de pierre"] = {
1289255,
1289256,
1289292,
},
["Transmutation : cristal de puissance rouge en cristal de puissance bleu"] = {
1289305,
},
["Site intéressant"] = {
1289425,
},
["Le Nain ivre"] = {
1289428,
},
["Définir les points de vie"] = {
1289429,
},
["Consomption d’âmes"] = {
1289430,
},
["Camouflage dans l’ombre"] = {
1289453,
1294462,
1307132,
1310023,
},
["PV à 1 %"] = {
1289484,
},
["[DNT] Lion Summon Trigger"] = {
1289489,
},
["Corbeau des tempêtes"] = {
1289537,
1294212,
},
["Rugissement"] = {
1289610,
1310251,
},
["Porter de la dynamite"] = {
1289655,
},
["Exaltation sanguinaire"] = {
1289681,
1289682,
},
["Bête fantomatique"] = {
1289894,
},
["Loa Ghost Visual"] = {
1290105,
},
["Faveur de By’zaali"] = {
1290120,
},
["[DNT] Can Have By'zaali's Favor"] = {
1290186,
},
["[DNT] Emote State - Dance"] = {
1290188,
1297594,
},
["Campement"] = {
1290211,
1328862,
1304323,
1308027,
1308302,
1310090,
1327906,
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
["Appel des gardes"] = {
1290481,
},
["Transposition"] = {
1290782,
},
["Doigts agiles"] = {
1290800,
},
["Hippogriffe"] = {
1290955,
1290959,
},
["Spawn Cosmetics"] = {
1291225,
},
["Recycler l’objet"] = {
1291345,
},
["Poudre d’explosion d’hydroglycérine"] = {
1297356,
},
["Beast Slaying 06"] = {
1291542,
},
["Réanimation !"] = {
1291545,
},
["Création de toxine"] = {
1291562,
},
["Faille de mana instable"] = {
1291644,
1291646,
1291647,
},
["Herbalism 02"] = {
1291715,
},
["Étreinte de la vipère"] = {
1291796,
1291797,
},
["Venin des rêves"] = {
1291807,
},
["Étreinte récente"] = {
1291816,
},
["Vent tourbillonnant"] = {
1291834,
},
["Mining 02"] = {
1291901,
},
["Élimination d’élémentaires – 9"] = {
1291904,
},
["Plaqué or"] = {
1291908,
},
["Digestion partielle"] = {
1291928,
},
["Tueur d’humanoïdes 15"] = {
1292025,
},
["Frappe sournoise"] = {
1292028,
1292029,
},
["Augmente les dégâts des sorts infligés aux élémentaires – 09"] = {
1292069,
},
["Tueur d’humanoïdes 12"] = {
1292213,
},
["Changeforme"] = {
1292419,
},
["Tueur de morts-vivants 24"] = {
1292556,
},
["Collecte de dettes"] = {
1292598,
},
["Perforation cardiaque"] = {
1292648,
},
["Increase Threat All 03"] = {
1292685,
},
["Increase Threat All 04"] = {
1292686,
},
["Augmente les dégâts des arcanes et d’ombre de 9."] = {
1292705,
},
["Court-circuit"] = {
1292781,
},
["Souvenir de la brume"] = {
1293689,
},
["Tir de l’hydre"] = {
1293020,
},
["Camouflage – 15"] = {
1293070,
},
["Jambières"] = {
1293168,
},
["Gants, épaulières ou bottes"] = {
1293184,
},
["Augmenter les dégâts d’ombre – 28"] = {
1293185,
},
["[DNT] Ping Quest Credit"] = {
1293189,
},
["Augmenter les dégâts des sorts – morts-vivants 16"] = {
1293190,
},
["Invocation de faucon"] = {
1293241,
1293248,
1293525,
1293526,
1293527,
1312637,
1312639,
},
["Durabilité de gardien"] = {
1293345,
},
["Compétence en couture +8"] = {
1293354,
},
["Tremper l’étoffe runique"] = {
1293358,
},
["Purifier le cœur"] = {
1293515,
},
["Installer une sentinelle"] = {
1293361,
},
["Spécialisation – Brassards"] = {
1293393,
},
["Spécialisation – Gants"] = {
1293394,
},
["Spécialisation – Ceintures"] = {
1293395,
},
["Spécialisation – Bottes"] = {
1293396,
},
["Tueur d’humanoïdes 24"] = {
1293424,
},
["Tueur de morts-vivants 27"] = {
1293455,
},
["Méthode douce... mais ferme"] = {
1293483,
},
["Hunter Guardian Hawk Pet Scaling 01"] = {
1293586,
},
["Rédemption améliorée"] = {
1293630,
},
["Résurrection améliorée"] = {
1293631,
},
["Esprit ancestral amélioré"] = {
1293635,
},
["Pierre d’âme améliorée"] = {
1293641,
},
["Renaissance améliorée"] = {
1293644,
},
["Langues"] = {
1293657,
},
["Patrouilleur écarlate"] = {
1293671,
1293672,
},
["Lumière enrageante"] = {
1293673,
1293674,
},
["Attaque de requin !"] = {
1293682,
},
["Marque démoniaque"] = {
1293695,
1293699,
},
["Tueur de bêtes 09"] = {
1293711,
},
["Expertise en armurerie"] = {
1293712,
},
["(DNT) Mist Cosmetic Visual Aura"] = {
1293719,
1293727,
1293735,
},
["Protection récente"] = {
1293734,
},
["Écoulement de brume"] = {
1293801,
},
["Tueur d’humanoïdes 27"] = {
1293802,
},
["(DNT) Mist Stealth"] = {
1293804,
},
["Échos des enragés"] = {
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
["Pendule du destin"] = {
1293885,
1293886,
},
["Ruée féroce"] = {
1293940,
},
["(DNT) Water Ripples"] = {
1293978,
},
["Consommation des énergies gangrenées"] = {
1302937,
},
["Nuit éternelle"] = {
1293987,
1323994,
1331002,
},
["Tueur d’élémentaire 15"] = {
1294021,
},
["Dynamisation"] = {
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
["Griffe du lotus"] = {
1294053,
},
["Obsidienne blanche"] = {
1294058,
},
["Sentinelle de roche"] = {
1294065,
},
["Férocité des Peau-d’écorce"] = {
1294071,
},
["Augmenter les dégâts de nature – 64"] = {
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
["Enseignements des Furbolgs"] = {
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
["Flèche perdue dans le temps"] = {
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
["Maîtrise d’ours redoutable"] = {
1294199,
},
["Maîtrise féline"] = {
1294204,
},
["Tim's Test Dummy Aura"] = {
1294206,
},
["Glaive lunaire"] = {
1294213,
},
["Chaloupe"] = {
1294246,
1294248,
},
["Garde de Zum’rah"] = {
1294254,
},
["Exécution farraki"] = {
1294340,
1294343,
},
["Augmente les dégâts de nature de 66"] = {
1294427,
},
["Conviction royale"] = {
1294510,
},
["Guetteur"] = {
1294613,
},
["Remise sous pression"] = {
1294740,
},
["QA Tabard de dé pipé"] = {
1294788,
},
["Repousse-bestioles"] = {
1294946,
},
["Tyler Test Imbue"] = {
1295197,
},
["Bipeur de prêtre parachutiste"] = {
1295661,
},
["Fureur de plumes"] = {
1295279,
},
["Test Spell"] = {
1297909,
},
["Invocation d’un festin"] = {
1295308,
},
["Chevrotine de cogneur de Baie-du-Butin"] = {
1295313,
},
["Vérification de la réinitialisation"] = {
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
["Augmentation des gains d’honneur en fond"] = {
1295622,
},
["Ancrage ici"] = {
1295626,
},
["Réputation des îles des Sombrelances – chevaucheurs et chevaucheuses sombrelances"] = {
1295629,
},
["Réputation des îles des Sombrelances – troupe d’intervention de Theramore"] = {
1295630,
},
["Invocation d’un œuf de poule sauvage"] = {
1295739,
},
["Compréhension de parchemin"] = {
1296017,
1309965,
1309973,
1310029,
1310030,
},
["Corde"] = {
1296059,
},
["Attraper le mouton"] = {
1296072,
1296076,
1328261,
},
["Mouton attrapé !"] = {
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
["Invocation d’un destrier des Réprouvés"] = {
1296537,
},
["Épées à une main"] = {
1296663,
},
["Éruption de lave"] = {
1296959,
1297001,
},
["Arrivée de vaisseau volant"] = {
1297028,
},
["Incompréhension"] = {
1297068,
},
["Focalisateur de sort"] = {
1297076,
},
["Fondu au noir"] = {
1297328,
},
["Vertige"] = {
1297449,
},
["Souffle"] = {
1297517,
},
["Décharger l’autre"] = {
1297626,
},
["Téléportation : Dalaran"] = {
1297660,
},
["Test"] = {
1297670,
},
["Souffle-hélice"] = {
1297967,
},
["Parchemin volé"] = {
1297803,
},
["Invocation de diablotin"] = {
1297813,
1297817,
},
["Transformation : portefaix avec sac"] = {
1297958,
},
["Tueur de morts-vivants 18"] = {
1298225,
},
["Épaulières de forme-pierre"] = {
1298231,
},
["Invocation d’un garde du repaire"] = {
1298427,
},
["Tueur d’humanoïdes 30"] = {
1298478,
},
["Réduire toute la menace – 03"] = {
1298504,
},
["Tueur de morts-vivants 09"] = {
1298519,
},
["Augmenter les dégâts d’ombre – 88"] = {
1298520,
},
["Murmures délirants"] = {
1298593,
},
["Miasme nauséabond"] = {
1298671,
1298672,
},
["Augmenter les dégâts des sorts – morts-vivants 11"] = {
1298722,
},
["(DNT) Inactive Cosmetic Aura"] = {
1298757,
},
["Commencer le rituel"] = {
1298774,
1298802,
},
["Fabriquer à partir de la banque"] = {
1298776,
},
["Esprit déclinant"] = {
1298841,
1298845,
1298847,
},
["Résistance royale"] = {
1298874,
},
["Vents énergisants"] = {
1299003,
},
["Vents bruyants"] = {
1299005,
},
["Bris de malédictions"] = {
1299026,
},
["Tir au pigeon"] = {
1299094,
},
["Score à la carabine à air comprimé"] = {
1299098,
},
["Poule mouillée"] = {
1299099,
},
["Effondrement céleste"] = {
1299171,
},
["Test – Modificateur de bonus d’armure par la défense"] = {
1299202,
},
["(DNT) Legendary Ritual Success"] = {
1299243,
},
["(DNT) Summon Ghost"] = {
1299246,
},
["Délice de courbine"] = {
1299291,
},
["(DNT) Spirit Shrink Cosmetic"] = {
1299292,
1299293,
},
["Charge tempétueuse"] = {
1299303,
1299306,
},
["Pêche magistrale !"] = {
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
["Points de rang"] = {
1299382,
1299383,
1300620,
1300621,
},
["Visée améliorée"] = {
1299437,
},
["À la chasse !"] = {
1299449,
},
["Herboristerie 04"] = {
1299552,
},
["Tueur de morts-vivants 21"] = {
1299586,
},
["Tueur de morts-vivants 42"] = {
1299625,
},
["Chances de toucher augmentées – 0,5"] = {
1299734,
},
["Drain nécropile"] = {
1299737,
},
["Increased Critical 1.5 - All"] = {
1299738,
},
["Cotte de sang"] = {
1299739,
1299740,
},
["Déferlement d’ossements"] = {
1299743,
},
["Augmenter les dégâts des sorts – draconiens 11"] = {
1299754,
},
["[DNT] Node Check"] = {
1300108,
1300151,
},
["Matraquer"] = {
1300211,
},
["DNT Grow Pine Tree Visual"] = {
1300441,
},
["Première protection"] = {
1300692,
},
["Dépeçage à vif"] = {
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
["Première protection réussie"] = {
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
["Éclaboussement"] = {
1301106,
},
["Réduire la durée d’effets – ralentissement/immobilisation 20"] = {
1301121,
},
["Rugissement du public"] = {
1301123,
1301124,
},
["Increased Hit Chance - Ranged - 02"] = {
1301125,
},
["Cocon de métamorphose"] = {
1301168,
1316048,
},
["Figurine de chat corrompue"] = {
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
["1.60.0 – Objet – Niveau 1 – Bonus d’équipement (5 pièces) du voleur – Éviscération et Marque de mort"] = {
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
["Anneaux d’artisanat"] = {
1301805,
},
["Anneaux d’enchantement"] = {
1301806,
},
["Appeler le vent du nord"] = {
1301824,
},
["Collecte de puissance"] = {
1301833,
1319439,
},
["Zéphyr espiègle"] = {
1301947,
},
["Coup de volée !"] = {
1301967,
},
["Port de la flamme"] = {
1302353,
},
["Vents chargés"] = {
1302127,
},
["Canalisation de mana"] = {
1302350,
},
["Marche impériale"] = {
1302372,
},
["Protection en tisse-fer"] = {
1302374,
},
["Vitesse de course +08 %"] = {
1302376,
},
["Retour à l’envoyeur"] = {
1302378,
1302380,
},
["Retour trop récent"] = {
1302379,
},
["hh10"] = {
1302490,
},
["Étagère de livres"] = {
1302502,
},
["Étudier"] = {
1302508,
1302696,
},
["Geyser d’eau"] = {
1302569,
1302578,
1302597,
},
["Ombres façonnées"] = {
1302698,
1302700,
},
["Cœur farouche"] = {
1302707,
1302708,
},
["Bête déchaînée"] = {
1302711,
1302712,
},
["Moment de vaillance"] = {
1302720,
1302721,
},
["Invocation d’un essaim"] = {
1302759,
1302764,
},
["(DNT) Cosmetic Spawn Spell"] = {
1302762,
},
["Masse grouillante"] = {
1302780,
1302783,
1302785,
},
["Affres funestes"] = {
1302787,
},
["Mirage du miroir"] = {
1302834,
},
["Épées à deux mains"] = {
1302939,
},
["Armes d’hast"] = {
1303013,
},
["Affichage périodique de menace par cible"] = {
1303140,
},
["(DNT) Sabella Cosmetic Equipment"] = {
1303278,
},
["Cercle rituel"] = {
1303315,
1322296,
},
["[DNT] Dark Purple Berry"] = {
1303351,
},
["Champ réflecteur"] = {
1303458,
1303459,
},
["Lancer d’encens"] = {
1303495,
},
["Fuite de mana"] = {
1303503,
},
["Métamorphose de masse"] = {
1303598,
},
["Bénédiction peau-d’écorce"] = {
1303634,
},
["Lancer une pierre de foyer"] = {
1303755,
},
["Gadgetzan"] = {
1303872,
},
["En visite"] = {
1304310,
},
["Outils d’excavation rangés"] = {
1304806,
},
["Laboratoire de Jorell"] = {
1304941,
},
["Résolution d’Allistarj"] = {
1304982,
},
["Rage de Grol"] = {
1304986,
},
["Âme profanée"] = {
1304989,
},
["Longe de Sevine"] = {
1304998,
},
["Bandage appliqué récemment"] = {
1305047,
},
["Zone"] = {
1305136,
},
["Tromperie"] = {
1305418,
1305420,
},
["Tromperie (passif)"] = {
1305419,
},
["Victime de tromperie"] = {
1305422,
},
["Éclat de l’écaille"] = {
1305426,
},
["Appel de la matrone"] = {
1305718,
},
["Transport de potion instable"] = {
1305943,
1310155,
1320496,
},
["Donner la potion"] = {
1305964,
},
["Frappe sacrée améliorée"] = {
1310902,
},
["[DNT] Initialize Currency - Class Talent Reset Charges"] = {
1305967,
},
["[DNT] Initialize Currency - Legacy Talent Reset Charges"] = {
1305992,
},
["Fonte de thorium lourd"] = {
1306126,
},
["Tisse-lune"] = {
1306160,
},
["Restauration d’amulette de Mathystra"] = {
1306384,
},
["Amulette de Mathystra"] = {
1306396,
},
["Commencer la quête"] = {
1306420,
},
["Coup mélancolique"] = {
1306438,
},
["Réduction de 100 % – Bloquer, esquiver et parer"] = {
1306455,
},
["Réduction de 100 % – Bloquer et parer"] = {
1306456,
},
["(DNT) Teleport Corpse"] = {
1306478,
},
["Flamme inférieure"] = {
1306515,
},
["Flammosphère"] = {
1306572,
},
["Torvegivre"] = {
1306580,
},
["Flamme supérieure"] = {
1306581,
},
["Givre supérieur"] = {
1306582,
},
["Appeler une sentinelle"] = {
1306665,
},
["Étincelle"] = {
1306610,
1307644,
},
["Lame de mana"] = {
1306613,
1308913,
},
["Efficacité – mana 02"] = {
1306660,
},
["Efficacité – mana 03"] = {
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
["Combat farouche"] = {
1306742,
1306798,
},
["Inébranlable"] = {
1306749,
},
["Île de Zéphras"] = {
1306762,
},
["Rage lunaire"] = {
1306891,
},
["Ouvrir la bouteille"] = {
1306860,
},
["Invocation d’un druide de la Serre"] = {
1306944,
1307076,
},
["Ajout d’invocation d’un druide de la Serre"] = {
1306955,
},
["Ajout d’invocation"] = {
1306956,
},
["Ajout d’invocation de sentinelle"] = {
1306957,
},
["(DNT) Kathris Timer Dummy"] = {
1306961,
},
["Invocation d’une sentinelle"] = {
1306964,
1307103,
},
["Aura de foudre"] = {
1307007,
},
["Sagesse de Terenas"] = {
1307068,
},
["(DNT) Wild King Intro Theater"] = {
1307072,
1324222,
},
["Invocation d’un druide de la Griffe"] = {
1307075,
1307105,
1307107,
},
["Pierre de Goaz"] = {
1307426,
1307433,
1308526,
1308527,
},
["Récompense"] = {
1307611,
},
["[DNT] Pain"] = {
1307694,
},
["Poids du devoir"] = {
1307762,
},
["Jappement de l’écaille"] = {
1307791,
},
["Distraction et vol à la tire améliorés – 4"] = {
1307944,
},
["Distraction et vol à la tire améliorés – 5"] = {
1307945,
},
["Jambières sabre-de-nuit"] = {
1308021,
},
["Fleur-de-l’aube"] = {
1308024,
},
["Dague invisible"] = {
1308095,
},
["Augmenter les dégâts des sorts – draconiens 53"] = {
1308237,
},
["Chair de griffe pourrie malveillante"] = {
1308247,
},
["Création d’encensoir arcanique"] = {
1308263,
},
["Domination de la volonté"] = {
1308318,
1310850,
},
["Attribution de butin"] = {
1308380,
},
["Lames empoisonnées"] = {
1308473,
},
["Téléportation juste un poil"] = {
1308517,
},
["Malédiction de l’œil"] = {
1308704,
1308705,
1308707,
},
["Artisanat"] = {
1308772,
1318922,
},
["Trotteuses d’eau-plate"] = {
1308817,
},
["Titre d’amiral de la Voile sanglante"] = {
1308836,
},
["Panneau de voyageur"] = {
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
["Couteau de glace"] = {
1308914,
},
["Bénédiction féline de l’ombre furtive"] = {
1309054,
1315527,
},
["Balle en cuir lourde"] = {
1309073,
},
["Destruction de plume solécaille"] = {
1309120,
},
["[DNT] Can't Be Healed"] = {
1309170,
},
["(DNT) Death Warning"] = {
1309214,
1309245,
},
["Jambards des flammes grandissantes"] = {
1309243,
},
["Invocation d’une grande tarentule"] = {
1309513,
},
["Sandales pitoyables"] = {
1309549,
},
["[DNT] Play Sound - Spawn Virulent Blood"] = {
1309588,
},
["Esprit vif"] = {
1309631,
},
["Apparition de personnage aventurier réprouvé"] = {
1309702,
},
["Hache épinglante"] = {
1309718,
1309719,
},
["Vivacité"] = {
1309761,
1309765,
},
["Contagion dévorante"] = {
1309950,
},
["Puissance de la Lumière"] = {
1309969,
},
["Recherches"] = {
1310041,
},
["Canalisation d’ombre"] = {
1310046,
1326368,
1326522,
},
["Trépas prématuré"] = {
1310076,
},
["Lame de déboiseur desserrée"] = {
1310167,
},
["Coupure d’ailes"] = {
1310180,
},
["Maîtrise tactique"] = {
1310185,
},
["Set Health % (Uses Override Points) (No Health Regen)"] = {
1310193,
},
["Frappe transperçante"] = {
1310222,
},
["Malédiction des Satyres"] = {
1310285,
},
["Bonus de crit. à distance +2"] = {
1310308,
},
["Avant-garde"] = {
1310317,
},
["[DNT] Greenhouse"] = {
1310338,
1310377,
1310418,
1310429,
1310430,
},
["(DNT) Flower Aura"] = {
1310424,
},
["Discipline de survivaliste"] = {
1310496,
},
["Exposition de proie"] = {
1310532,
1310726,
},
["Frappes lacérantes"] = {
1310533,
1310536,
},
["Danse d’entourloupeur"] = {
1310612,
1310617,
},
["Tranchant de prédateur"] = {
1310627,
},
["Morsures et piqûres améliorées"] = {
1310661,
},
["Exposer l’armure amélioré"] = {
1310697,
},
["Attaque sournoise améliorée"] = {
1310710,
},
["Exécution parfaite"] = {
1310711,
},
["Mille coupures"] = {
1310721,
1310723,
},
["Fuite rapide"] = {
1310728,
1329282,
},
["Courroux descellé"] = {
1310735,
},
["Puissance combinée"] = {
1310893,
},
["Révérence"] = {
1310899,
},
["Précision divine"] = {
1310904,
},
["Terre consacrée"] = {
1310905,
},
["Vigile de Lumière"] = {
1311601,
},
["[DNT] Test Offhand Hit"] = {
1311022,
},
["Credo de fer"] = {
1311033,
1311034,
},
["Jugement sanctifié"] = {
1311074,
},
["Croisade"] = {
1311083,
},
["Champion de la lumière"] = {
1311084,
},
["Sentence sacrée"] = {
1311087,
},
["Écho de fureur"] = {
1311701,
},
["Écho d’autorité"] = {
1311703,
},
["Écho de piété"] = {
1311704,
},
["Écho de la justice"] = {
1311705,
},
["Invocation de compagnon des arcanes"] = {
1311947,
},
["Ouvrir le paquetage"] = {
1312233,
},
["Send Event"] = {
1312416,
},
["Sillage de feu"] = {
1312934,
},
["Rule of Rage (DND)"] = {
1313291,
1322574,
},
["Effet de Frappes implacables"] = {
1314102,
},
["Sceau de fureur amélioré"] = {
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
["Cachet brise-doigts"] = {
1318084,
},
["Increased Critical 1 - All - Gladiator Set"] = {
1314795,
},
["Esprit d’Eskhandar"] = {
1314828,
1314829,
},
["Bénédiction de l’esprit du Grand félin"] = {
1314842,
},
["Mettre à jour les interactions"] = {
1323764,
1331408,
},
["Créer un attracteur élémentaire"] = {
1315283,
},
["Toucher de la lune"] = {
1315330,
},
["Bénédiction de l’esprit du Grand félin du vent"] = {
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
["Cri du hurleur"] = {
1315767,
},
["Dégâts sur la durée passifs"] = {
1315859,
},
["Heurt"] = {
1317450,
1317472,
},
["Cosmetic - Sleep Zzz"] = {
1316379,
},
["Mucus putréfié"] = {
1316387,
1316388,
},
["Venin des hautes-terres"] = {
1316489,
},
["Bousculade du crochet"] = {
1316612,
},
["Marque de mort"] = {
1316709,
1325756,
1325757,
1325758,
},
["Inconnu"] = {
1316872,
1317256,
},
["Litanie de Lumière"] = {
1317006,
1317007,
},
["Force augmentée : 22"] = {
1317038,
},
["Ça va barder"] = {
1317039,
},
["Coup de trotteur"] = {
1317257,
},
["Forcer la réaction"] = {
1317478,
},
["Allumage des lampes"] = {
1317591,
},
["Boussole de Smotts"] = {
1317849,
},
["Lecture"] = {
1317755,
},
["[DNT] Shadow Infusion"] = {
1317830,
},
["[DNT] Cage"] = {
1318022,
},
["Inspection de Lydros"] = {
1318110,
},
["Vitesse de Kalimdor"] = {
1318244,
},
["Téléportation vers le salon Violet"] = {
1318270,
},
["Téléportation vers la citadelle Pourpre"] = {
1318287,
},
["[DNT] Create Item"] = {
1318301,
1318304,
},
["Gemmes de mana"] = {
1318827,
},
["Chances de toucher de la créature"] = {
1318987,
},
["Flèches"] = {
1319092,
},
["DNT Green Glow"] = {
1319114,
},
["Tremblement d’écran"] = {
1319201,
},
["Chances de toucher avec les sorts de la créature"] = {
1319206,
},
["Formes de druide"] = {
1319289,
},
["Auras druidiques"] = {
1319309,
},
["Commencer le duel"] = {
1319355,
},
["Lune décroissante"] = {
1319382,
},
["Hâte de la créature"] = {
1319446,
},
["Cadeau de fête mystère"] = {
1319456,
},
["Postures"] = {
1319507,
},
["Herbe sépulcrale"] = {
1319539,
},
["Stase d’émeraude"] = {
1319611,
1319623,
1328749,
},
["Malédictions"] = {
1319652,
1319669,
},
["[DNT] Cosmetic Nature Channel"] = {
1319666,
},
["Plaies"] = {
1319759,
},
["On m’aime…"] = {
1320096,
},
["On ne m’aime pas…"] = {
1320097,
},
["On m’aime !"] = {
1320105,
},
["On ne m’aime pas"] = {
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
["Éclair ornemental"] = {
1320512,
1287127,
},
["Invocation de protecteur de pylône"] = {
1320904,
},
["Caisse de réserve"] = {
1320922,
},
["Collecte de données"] = {
1320971,
},
["Torche du garde de nuit"] = {
1321139,
},
["Esprits du loup"] = {
1321197,
},
["Pièce d’argent brillante"] = {
1321323,
},
["Create Area Trigger"] = {
1321449,
},
["Siphon tombal"] = {
1321558,
1321560,
},
["Esquive"] = {
1321572,
},
["Soins de pourriture"] = {
1321587,
},
["[DNT]Avatar of Hakkar Player Checker"] = {
1322065,
},
["[DNT]Avatar of Hakkar Player Checker Ping"] = {
1322067,
},
["Canalisation de l’ombre"] = {
1322287,
},
["(DNT) Mod Armor No Mods"] = {
1322297,
},
["(DNT) Mod Resistance by Bonus Defense"] = {
1322299,
},
["Siphon tombal récemment utilisé"] = {
1322311,
},
["Puissance fluctuante"] = {
1322605,
},
["Capture"] = {
1322629,
},
["Puissance fluctuante améliorée"] = {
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
["Sceaux"] = {
1323522,
},
["[DNT] Collapse"] = {
1323526,
},
["Kill Credit"] = {
1323548,
1323657,
},
["Totems de terre"] = {
1323772,
1323823,
},
["Totems d’air"] = {
1323825,
},
["Totems de feu"] = {
1323844,
1323849,
},
["Totems d’eau"] = {
1323858,
1323859,
},
["[DNT] Generic Reset"] = {
1323958,
1323959,
},
["Précision furieuse"] = {
1323963,
},
["Rage rémanente"] = {
1323964,
1323965,
1323966,
},
["Tripes désaltérantes"] = {
1323967,
1323968,
1323969,
},
["Aspects"] = {
1324056,
},
["Détermination de Krol’dok"] = {
1324296,
1324298,
},
["Domination ogre"] = {
1324308,
1324309,
1324682,
},
["Résistance aux arcanes augmentée : 5"] = {
1324311,
},
["Esprit augmenté de 10"] = {
1324312,
},
["Méditation pourpre"] = {
1324315,
1324318,
},
["Invocation d’élémentaire des arcanes"] = {
1324322,
1324323,
},
["Contresort – Silence"] = {
1324401,
1329553,
},
["Résistance au feu augmentée : 10"] = {
1324673,
},
["Endurance augmentée 10"] = {
1324674,
},
["Épée à une main augmentée"] = {
1324675,
},
["Mastodonte défias"] = {
1324683,
1324684,
},
["Module de secours"] = {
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
["Masque d’Orc"] = {
1325081,
},
["[DNT] Boosted Rest"] = {
1325299,
},
["Forme parfaite"] = {
1325508,
},
["Forme en perfectionnement"] = {
1325509,
},
["Essaim fongique"] = {
1325543,
},
["Effet portail : Orgrimmar"] = {
1325717,
},
["Réduction de temps de recharge"] = {
1325739,
},
["Appel de garde"] = {
1325753,
1325754,
},
["Bannissement"] = {
1325755,
},
["Sous surveillance"] = {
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
["Amorce de Frappe haineuse"] = {
1325877,
},
["Appel des Gnolls"] = {
1325893,
},
["Apparition de Samuro"] = {
1325971,
},
["Heurt terrestre"] = {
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
["Invocation d’un élémentaire des arcanes"] = {
1326099,
},
["Sombre inspiration"] = {
1326159,
},
["Incantation IA"] = {
1326235,
},
["(DNT) Add Threat"] = {
1326850,
},
["Victoire"] = {
1326896,
},
["(DNT) Immol'thar Encounter Record Aura"] = {
1327009,
},
["Faim…"] = {
1327064,
},
["Aura cosmétique"] = {
1327211,
},
["Ultra Lardeur"] = {
1327926,
},
["Giga Lardeur"] = {
1327961,
},
["Lardeur cosmique"] = {
1327963,
},
["Ding !"] = {
1328022,
},
["Écho de la Lumière"] = {
1328198,
},
["Écho de sagesse"] = {
1328206,
},
["Flammes pourpres"] = {
1328362,
1328364,
1328367,
1328371,
1328375,
1328376,
1328377,
},
["Renvoi du mal"] = {
1328370,
},
["[DNT] Quest Cleanup"] = {
1328389,
},
["Serment du bouclier"] = {
1328544,
1328551,
},
["Stoïcisme"] = {
1328546,
},
["Lumière illimitée"] = {
1328550,
},
["Lien sacré"] = {
1328569,
},
["Discipline prédatrice"] = {
1328613,
},
["[DNT] Hunter Pet Scaling (Old Testing Backup)"] = {
1328676,
},
["En garde"] = {
1328825,
1328826,
1328827,
1328829,
1330741,
1330746,
1330763,
1330765,
},
["Eau bouillante"] = {
1328846,
},
["Ivre d’amour"] = {
1328906,
},
["Giclée de sang"] = {
1329256,
},
["Sang-froid"] = {
1329265,
},
["Surin"] = {
1329283,
1329549,
},
["L’éclat de l’acier"] = {
1329284,
},
["Couteau de jet"] = {
1329285,
1329286,
},
["Frappes téméraires"] = {
1329554,
1329555,
},
["Portail vers Auberdine"] = {
1330423,
},
["Portail vers Austrivage"] = {
1330426,
},
["Portail vers Theramore"] = {
1330427,
},
["Portail vers Menethil"] = {
1330428,
},
["Portail vers Fossoyeuse"] = {
1330429,
},
["Portail vers Orgrimmar"] = {
1330430,
},
["Portail vers Grom’gol"] = {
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
["Marqueur arcanique"] = {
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
["Profondeurs glaciales"] = {
1313978,
1313983,
},
["Larme d’angoisse"] = {
1314294,
},
["Brandir Eluvi’tor"] = {
1314917,
},
["Lien"] = {
1314923,
1314931,
},
["Appel de l’ancien esprit"] = {
1314956,
},
["Create Item"] = {
1314986,
},
["Sagesse antique"] = {
1315056,
1315067,
1315088,
},
["Ping de familier"] = {
1315246,
},
["Créer un objet"] = {
1321040,
1321097,
},
["Meute de loups spectrale"] = {
1322724,
1323449,
1323877,
},
["Esprit de la meute de loups spectrale"] = {
1323476,
1323902,
1323903,
},
["[DNT] Summon Spectral Wolf"] = {
1323493,
},
["Refus de l’appel"] = {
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
["Tente d’aventurier"] = {
1325147,
},
["Effet périodique de mascotte de combat"] = {
308853,
},
["Bell Turned On Dummy"] = {
1240568,
},
["Illusion"] = {
1267176,
},
["Des intrus !"] = {
1271419,
},
["Garrot grave"] = {
1271761,
},
["Révélation de forme"] = {
1275847,
},
["Ordre : mords !"] = {
1277741,
},
["Tourbillon tranchant"] = {
1280011,
1296130,
},
["Obéissance forcée"] = {
1280081,
1280082,
1280085,
},
["Ordre : Tue !"] = {
1282076,
1282082,
},
["Fureur de Mugg"] = {
1282386,
1282387,
},
["Ensemble de masses"] = {
1282393,
},
["Ensemble de maillets"] = {
1282394,
},
["Heurt écrasant"] = {
1282396,
1282397,
},
["Heurt monstrueux"] = {
1282504,
},
["Serment immortel"] = {
1282511,
},
["Frappe moisie"] = {
1282517,
1282519,
},
["Harpon"] = {
1282615,
1282659,
1282746,
1282753,
},
["Saumure"] = {
1282845,
},
["Rite de sang"] = {
1282921,
1283033,
},
["Éclair de sang"] = {
1283034,
},
["Déluge"] = {
1283233,
1283234,
1283237,
1283238,
1283241,
},
["Présence horrifiante"] = {
1283347,
1283348,
},
["Navis Mortis"] = {
1283527,
1283531,
},
["Rituel sacrilège"] = {
1283586,
},
["Lancer les dés"] = {
1283849,
},
["Brune d’eau de mer"] = {
1283854,
},
["Déflagration brillante"] = {
1283855,
},
["Chasse aux renseignements"] = {
1285368,
},
["« Aux aguets »"] = {
1285369,
},
["En train de manger"] = {
1287151,
},
["Fouetté caudal"] = {
1287872,
},
["Charge de tricorne"] = {
1287876,
1287879,
},
["Heurtoir puissant"] = {
1290463,
},
["Hurlement sonore"] = {
1290464,
},
["Sélection de cristaux"] = {
1290472,
},
["Acquisition de puissance"] = {
1290818,
1290819,
1290822,
1290823,
},
["Pylône activé"] = {
1290858,
},
["(DNT) Primeval Elemental Freeze Self"] = {
1290868,
},
["Trait de sang"] = {
1290947,
},
["(DNT) Drowned City Pearl Channel Visuals"] = {
1291446,
},
["Déstabilisation de la barrière"] = {
1291448,
1299337,
},
["Germination"] = {
1291517,
},
["Reviviscence"] = {
1291672,
1310146,
1310148,
1310151,
},
["Trouver les personnages-joueurs"] = {
1295543,
},
["(DNT) Beam Visuals"] = {
1300699,
},
["(DNT) Unstable Components Cosmetic Aura"] = {
1300979,
},
["Composants instables"] = {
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
["Essence de restauration"] = {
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
["Transmutation bleue"] = {
1308151,
1308215,
},
["Transmutation rouge"] = {
1308153,
1308220,
1308221,
},
["Transmutation jaune"] = {
1308154,
1308222,
1308223,
},
["Transmutation verte"] = {
1308155,
1308224,
1308225,
},
["Aura bleue"] = {
1308171,
},
["Aura rouge"] = {
1308172,
},
["Aura jaune"] = {
1308174,
},
["Aura verte"] = {
1308175,
},
["Infusion bleue"] = {
1308216,
},
["Coup définitif"] = {
1309189,
},
["Désaturation"] = {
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
