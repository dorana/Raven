local _, database = ...
if database.expansion ~= "Forever" or database.spellDataLoaded then return end

local spells = {
["Palabra de regreso de otro"] = {
4,
},
["Suicidio"] = {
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
["Ventisca"] = {
3068,
8428,
},
["Hot Foot (TEST)"] = {
12,
},
["Swim Speed (TEST)"] = {
13,
},
["Drenaje de maná"] = {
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
["Aturdir"] = {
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
["Portal a Villadorada"] = {
27,
},
["Teletransporte a Villadorada"] = {
31,
},
["Teletransporte a los Páramos de Poniente"] = {
33,
},
["Teletransporte a Bosque del Ocaso"] = {
34,
},
["Teletransporte a Elwynn"] = {
35,
},
["Pisotón de guerra"] = {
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
["Puñalada"] = {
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
["Celeridad"] = {
28701,
1213971,
1222393,
1222394,
1234792,
1234793,
},
["Invisibilidad inferior"] = {
7880,
},
["Vindicación"] = {
9452,
},
["Actitud defensiva"] = {
71,
1612,
7164,
},
["Azote de escudo"] = {
72,
1671,
1672,
11972,
},
["Disparo automático"] = {
75,
1583,
413446,
},
["Caparazón de tortuga"] = {
77,
},
["Golpe heroico"] = {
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
["Esquivar"] = {
81,
25071,
},
["Poca salud"] = {
84,
},
["Caminaviento"] = {
87,
1630,
},
["Asalto cruel"] = {
91,
1666,
},
["Desmembramiento"] = {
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
["Rugido desmoralizador"] = {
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
["Cargar"] = {
100,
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
},
["Tropiezo"] = {
101,
6772,
},
["Bloqueo"] = {
107,
},
["Evade (DND)"] = {
108,
},
["Spell Deflection (NYI)"] = {
110,
},
["Paso en el tiempo"] = {
111,
},
["Reflect Magic (TEST)"] = {
112,
},
["Cadenas de hielo"] = {
520,
},
["Polimorfia"] = {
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
["Caída lenta"] = {
1317675,
},
["Escudo de Fuego"] = {
2949,
8318,
8319,
11772,
11773,
},
["Aliviar mascota"] = {
1117,
},
["Renovar"] = {
890,
28807,
},
["Armadura de Escarcha"] = {
1200,
},
["Corrupción"] = {
1107,
11673,
28829,
},
["Hachas de una mano"] = {
196,
15984,
1302994,
},
["Hachas de dos manos"] = {
197,
1303007,
},
["Mazas de una mano"] = {
198,
1302997,
},
["Mazas de dos manos"] = {
199,
1303001,
},
["Armas de asta"] = {
200,
1303013,
},
["Espadas de una mano"] = {
201,
1847,
1296663,
},
["Espadas de dos manos"] = {
202,
1302939,
},
["Desarmado"] = {
203,
458881,
1303002,
},
["Defensa"] = {
204,
},
["Bastones"] = {
227,
15989,
1302999,
},
["Ralentizar"] = {
10371,
},
["Charm (TEST)"] = {
260,
},
["Invocar esqueleto"] = {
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
["Arcos"] = {
264,
15994,
1302995,
},
["Armas de Fuego"] = {
266,
},
["Asalto cruel II"] = {
302,
1667,
},
["Escudo de relámpagos"] = {
28821,
},
["Ola de sanación"] = {
538,
1354,
},
["Raíces enredadoras"] = {
1281781,
},
["Inmolar"] = {
8981,
9276,
},
["Provocar"] = {
3196,
29060,
467346,
473701,
1219541,
},
["Purgar"] = {
1245883,
},
["Escudo de tierra"] = {
409947,
},
["Descarga de relámpagos"] = {
531,
1357,
15209,
370102,
},
["Golpe en los riñones"] = {
408,
8643,
8644,
27615,
1324474,
1324475,
},
["Sombradermia"] = {
2358,
},
["Cadena de relámpagos"] = {
1340,
},
["Terremoto"] = {
1348,
19798,
},
["Teletransporte monasterio"] = {
427,
},
["Teletransporte Arroyo de la Luna"] = {
428,
},
["Beber"] = {
10250,
25696,
26261,
26402,
26473,
26475,
},
["Comida"] = {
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
["Restaurar maná"] = {
436,
1309726,
},
["Poción de sanación"] = {
3458,
1244433,
1309725,
},
["Teletransporte a Abadía de Villanorte"] = {
442,
},
["Teletransporte a los cuarteles"] = {
443,
},
["Teletransporte faro"] = {
444,
},
["Teletransporte Villa Oscura"] = {
445,
},
["Teletransporte cementerio"] = {
446,
},
["Teletransporte a antárbol"] = {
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
["MOSTRARETIQUETA Solo DESACT."] = {
456,
},
["Aura Overlap TEST 1"] = {
463,
},
["Aura Overlap TEST 2"] = {
464,
},
["Eliminar maldición inferior"] = {
1176,
},
["Recomenzar"] = {
482,
},
["Desbloqueo de Khadgar"] = {
493,
},
["Protección divina"] = {
27778,
},
["Forma felina"] = {
499,
768,
5759,
1230314,
1230711,
1309050,
},
["Armadura de hielo"] = {
506,
},
["Mente débil II"] = {
1203,
},
["Wyatt Test"] = {
11593,
12565,
},
["Invocar gusano"] = {
518,
25831,
25832,
},
["Lobo fantasmal"] = {
5389,
},
["SPELLDEFENSE (DND)"] = {
522,
},
["Curar envenenamiento"] = {
8947,
},
["Disipar magia"] = {
615,
},
["Voluntad implacable"] = {
1306,
1307,
1308,
},
["Explosión de arrabio"] = {
425340,
},
["Fuerza inmortal"] = {
1318,
1319,
1320,
1365,
},
["Anular enfermedad"] = {
540,
},
["Resistencia al Fuego"] = {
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
["Resguardo contra el Fuego"] = {
874,
},
["Caminar sobre el agua"] = {
1310296,
},
["Espíritu feral"] = {
440631,
1245338,
1245340,
},
["Armadura de espíritu"] = {
935,
1312,
1313,
1314,
2865,
},
["Redención"] = {
7329,
},
["Desvanecerse"] = {
12685,
20672,
},
["Crear comida"] = {
1250,
10146,
10147,
},
["Fuego interno"] = {
624,
1254,
},
["Palabra de las Sombras: dolor"] = {
616,
1260,
},
["Rezo de sanación"] = {
618,
},
["Maestría con espada"] = {
601,
1012,
4287,
},
["Control mental"] = {
627,
15690,
},
["Punición Sagrada"] = {
612,
},
["Sanación inferior"] = {
613,
},
["Palabra de las Sombras: fracaso"] = {
1281,
1282,
},
["Maldición de Archimonde"] = {
625,
},
["Imposición de manos"] = {
28774,
},
["Luz Sagrada"] = {
664,
1027,
},
["Escudo divino"] = {
659,
},
["Hervor de sangre"] = {
6210,
6211,
6212,
},
["Miedo"] = {
663,
},
["Lengua común"] = {
668,
},
["Orco"] = {
669,
},
["Taurahe"] = {
670,
},
["Darnassiano"] = {
671,
},
["Enano"] = {
672,
},
["Elixir de defensa menor"] = {
7183,
},
["Doble empuñadura"] = {
674,
413031,
1300344,
},
["Desarmar"] = {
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
["Descarga de las Sombras"] = {
721,
1089,
1406,
},
["Invocar diablillo"] = {
1297813,
1297817,
},
["Drenar vida"] = {
736,
},
["Falsa arremetida"] = {
694,
7400,
7402,
20559,
20560,
21008,
},
["Dormir"] = {
423133,
423135,
423140,
423415,
425465,
425480,
450852,
460930,
1227435,
1297748,
1311984,
},
["Maldición de debilidad"] = {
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
["Invocar súcubo"] = {
7729,
},
["Enredar"] = {
720,
731,
1121,
},
["Debuff Fire Resist (TEST)"] = {
739,
},
["Tranquilidad"] = {
8920,
},
["Pulverizar"] = {
742,
2676,
},
["Veneno"] = {
1310703,
1329328,
},
["Telaraña"] = {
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
["Primeros auxilios"] = {
3273,
3274,
7924,
10846,
1240927,
1240928,
1240929,
1240930,
},
["Invocar imágenes"] = {
747,
},
["Golpe con bastón (desactivado)"] = {
748,
751,
},
["Malla de placas"] = {
750,
7109,
},
["Golpe con bastón IV (desactivado)"] = {
752,
},
["Cauce de salud"] = {
11698,
},
["Flagelo"] = {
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
["Fuego feérico"] = {
784,
1286041,
},
["Desgarrar"] = {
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
["Rejuvenecimiento"] = {
9842,
9843,
25972,
28716,
1242979,
},
["Forma de árbol"] = {
22688,
},
["Suprimir magia"] = {
1437,
},
["Separación"] = {
781,
14272,
14273,
14344,
},
["Forma de viaje"] = {
783,
},
["Inicializar imágenes"] = {
794,
},
["Rajar"] = {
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
["Teletransporte gemelo"] = {
799,
800,
1217328,
1217333,
},
["Fervor"] = {
445283,
445284,
},
["Quemadura periódica de maná"] = {
812,
},
["Language Thalassian (NYI)"] = {
813,
},
["Draconic (NYI)"] = {
814,
},
["Demoníaco"] = {
815,
462134,
},
["Language Titan (NYI)"] = {
816,
},
["Language Old Tongue (NYI)"] = {
817,
},
["Hoguera básica"] = {
818,
1290,
1229737,
},
["Consistencia"] = {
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
["Regeneración"] = {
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
["Meditación"] = {
821,
4517,
4518,
4519,
7198,
14521,
21894,
},
["Resistencia a la magia"] = {
822,
},
["Resistencia natural"] = {
823,
},
["Equitación"] = {
824,
6743,
},
["Montar lobo"] = {
825,
6746,
},
["Montar carnero"] = {
826,
6744,
},
["Cabalgata de pesadilla"] = {
827,
},
["Montar tigre"] = {
828,
6745,
},
["Testagruesa"] = {
829,
},
["Audacia"] = {
830,
},
["Swimming (NYI)"] = {
831,
},
["EFECTOCONEXIÓN"] = {
836,
},
["Forma etérea"] = {
5390,
5392,
},
["Paliza cruel"] = {
850,
1009,
25595,
},
["Nublar III"] = {
1224,
},
["Muro de escudo"] = {
871,
15062,
29061,
1277424,
},
["Furia elemental"] = {
16089,
},
["Exorcismo"] = {
931,
},
["Llamar a mascota"] = {
883,
23498,
27639,
},
["Robar"] = {
921,
},
["Atronar"] = {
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
["Resguardo contra lo Sagrado"] = {
6231,
},
["Bomba mental"] = {
6494,
},
["Regreso astral en grupo"] = {
1353,
},
["Protección contra las Sombras"] = {
977,
1279,
},
["Terror de agonía"] = {
1029,
},
["Ojos de la bestia"] = {
2899,
},
["Palabra de las Sombras: ofuscar"] = {
5705,
6070,
},
["Fuerza heroica"] = {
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
["Sello de protección"] = {
1023,
},
["Sello de furia"] = {
20451,
20452,
20453,
20454,
},
["Sacrificio"] = {
7885,
19439,
19444,
19445,
19446,
19447,
},
["Forma acuática"] = {
1066,
1446,
426925,
},
["Destripar"] = {
1079,
9492,
9493,
9752,
9894,
9896,
1289141,
},
["Zarpa"] = {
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
["Subyugar demonio"] = {
11727,
11728,
},
["Cauce de maná"] = {
3710,
},
["Maestría en esquivar"] = {
1114,
4751,
4752,
},
["Drenar alma"] = {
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
["Marca de lo Salvaje"] = {
5286,
5287,
8908,
},
["Golpe crítico"] = {
1132,
},
["Nublar"] = {
1140,
},
["Aura de luminosidad"] = {
1141,
},
["Purificar"] = {
1247252,
},
["Grito desmoralizador"] = {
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
["Grito desafiante"] = {
1161,
},
["Empatía gemela"] = {
11592,
},
["Dagas"] = {
1180,
1303008,
},
["Resistir al Fuego"] = {
1185,
1213,
},
["Crear: ganzúa"] = {
1186,
},
["Palabra de las Sombras: silencio"] = {
1193,
1223,
},
["Nublar II"] = {
1199,
},
["Resistir a la Escarcha"] = {
1217,
3560,
},
["Tormenta de hielo II"] = {
1233,
},
["Modo invencible de Tony"] = {
1234,
},
["Palabra de poder: entereza"] = {
10939,
10940,
},
["Palabra Sagrada: poderío"] = {
1246,
1247,
1248,
2769,
},
["Palabra Sagrada: proteger"] = {
1262,
1263,
1264,
2772,
2773,
},
["Resistir Escarcha"] = {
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
["Quemadura de espíritu"] = {
1321,
},
["Quemadura de espíritu II"] = {
1322,
},
["Quemadura de espíritu III"] = {
1323,
},
["Mutilar"] = {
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
["Ansia de sangre III"] = {
1330,
},
["Resistir a la Naturaleza II"] = {
1332,
},
["Terremoto II"] = {
1349,
},
["Quemadura de espíritu IV"] = {
1361,
},
["Quemadura de espíritu V"] = {
1362,
},
["Voluntad férrea"] = {
1364,
},
["Enseñar Invocar manáfago"] = {
1373,
},
["Crear piedra de alma (menor)"] = {
1377,
},
["Ecos de Lordaeron"] = {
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
["Miedo II"] = {
1398,
},
["Antimagia"] = {
1399,
},
["Hender alma"] = {
1408,
},
["Hender alma II"] = {
1409,
},
[" Inferno"] = {
1413,
},
["Somnolencia"] = {
1417,
},
["Somnolencia III"] = {
1419,
},
["Encadenar no-muerto"] = {
1425,
},
["Veneno de acción lenta"] = {
1426,
},
["Espíritu Arcano II"] = {
1468,
},
["Transfusión de vida"] = {
1477,
4090,
28830,
},
["Embate"] = {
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
["Espíritu ardiente"] = {
1479,
13489,
14744,
},
["Intelecto ardiente III"] = {
1483,
},
["Intelecto ardiente IV"] = {
1484,
},
["Rastrear bestias"] = {
1494,
1284017,
},
["Mordedura de mangosta"] = {
1495,
14269,
14270,
14271,
14342,
14343,
},
["Trampa congelante"] = {
1285994,
1288851,
},
["Solo MJ desact."] = {
1509,
},
["Salva"] = {
1540,
},
["Domesticar bestia"] = {
1579,
},
["Disparo presuroso"] = {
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
["Liberar al maestro"] = {
1528,
1568,
6969,
6970,
},
["Tiro largo II"] = {
1536,
},
["Efecto de Alimentar mascota"] = {
1539,
},
["Bengala"] = {
1603,
},
["Disparo crítico"] = {
1544,
1545,
},
["Velocidad máxima"] = {
1557,
},
["Disparo hiriente II"] = {
1558,
},
["Disparo hiriente III"] = {
1559,
},
["Disparo hiriente IV"] = {
1560,
},
["Disparo hiriente V"] = {
1561,
},
["Don't Reuse"] = {
1574,
},
["Alimentar mascota"] = {
1584,
6991,
},
["Mejora de mascota"] = {
1588,
},
["Resistir Fuego"] = {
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
["Voluntad del cazador"] = {
1602,
},
["Atontado"] = {
1604,
5101,
15571,
},
["Golpe a dos manos II"] = {
1631,
},
["Golpe a dos manos IV"] = {
1632,
},
["Golpe a dos manos V"] = {
1633,
},
["Golpe a dos manos III"] = {
1634,
},
["Enfurecer"] = {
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
["Golpe ralentizante II"] = {
1647,
},
["Golpe ralentizante III"] = {
1650,
},
["Asalto cruel III"] = {
1663,
1668,
},
["Asalto cruel IV"] = {
1664,
1669,
},
["Asalto cruel V"] = {
1665,
},
["Torbellino"] = {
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
["Ola de choque"] = {
1698,
440488,
440497,
1232702,
},
["Arremetida poderosa III"] = {
1708,
},
["Arremetida poderosa IV"] = {
1709,
},
["Arremetida poderosa II"] = {
1711,
},
["Seccionar"] = {
1715,
7372,
7373,
9080,
26141,
26211,
27584,
1236177,
},
["Temeridad"] = {
1719,
13847,
},
["Distraer"] = {
1725,
},
["Golpe defensivo"] = {
1731,
},
["Golpe defensivo II"] = {
1732,
1734,
},
["Morale Boost (NYI)"] = {
1739,
},
["Agazapar"] = {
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
["Golpe siniestro"] = {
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
["Patada"] = {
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
["Gubia"] = {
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
["Sigilo"] = {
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
["Arremetida descorazonadora"] = {
1794,
},
["Arremetida descorazonadora II"] = {
1795,
},
["Arremetida descorazonadora III"] = {
1796,
},
["Arremetida descorazonadora IV"] = {
1797,
},
["Arremetida descorazonadora V"] = {
1798,
},
["Forzar cerradura"] = {
1804,
6461,
6463,
},
["Forzar cerraduras"] = {
1809,
1810,
6460,
6481,
6482,
},
["Tajo evasivo"] = {
1817,
},
["Tajo evasivo II"] = {
1818,
},
["Tajo evasivo III"] = {
1819,
},
["Tajo evasivo IV"] = {
1820,
},
["Tajo evasivo V"] = {
1821,
},
["Arañazo"] = {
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
["Sentencia de sabiduría intermedia"] = {
1826,
},
["Golpe bajo"] = {
1833,
6409,
14902,
},
["Aumentando velocidad"] = {
1834,
},
["Desactivar trampa"] = {
1842,
},
["Detectar trampas"] = {
1846,
2836,
},
["Canto de zahorí"] = {
1848,
},
["Carrerilla"] = {
1850,
9821,
23099,
23100,
23109,
23110,
23111,
23112,
},
["Silenciado"] = {
1852,
18498,
1324551,
},
["Bramido"] = {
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
["Esfumarse"] = {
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
["Caída segura"] = {
1860,
18443,
1287669,
},
["Invocar prole de Colmen'Zara"] = {
1881,
},
["Sello de entereza (NSE)"] = {
1885,
},
["Sellos de entereza II (NSE)"] = {
1886,
},
["Sellos de entereza III (NSE)"] = {
1887,
},
["Sello de las Sombras"] = {
1893,
},
["Sello de las Sombras II"] = {
1894,
},
["Sello de Fuego * (NSE)"] = {
1895,
},
["Sello de Fuego II * (NSE)"] = {
1896,
},
["Aluvión Sagrado"] = {
1900,
},
["Aluvión Sagrado II"] = {
1901,
},
["Aluvión Sagrado IV"] = {
1902,
},
["Aluvión Sagrado III"] = {
1904,
},
["Compartir poderes"] = {
1905,
},
["Carga debilitadora"] = {
1906,
},
["Aura recta III"] = {
1907,
},
["Golpe con bastón III (desactivado)"] = {
1918,
},
["Golpe con bastón V"] = {
1932,
},
["Golpe nova giratorio II"] = {
1933,
},
["Teletransporte Yunquemar"] = {
1936,
},
["Diablillo de Fuego"] = {
1942,
},
["Ruptura"] = {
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
["Diablillo superior"] = {
1946,
},
["Diablillo de Fuego superior"] = {
1948,
},
["Diablillo abisal"] = {
1952,
},
["Traslación"] = {
1231199,
1231233,
1231235,
1231236,
1231237,
1231238,
1231239,
},
["Amago"] = {
1966,
6768,
8637,
11303,
25976,
},
["Bombardeo"] = {
1980,
},
["Fuego II"] = {
1981,
},
["Fuego III"] = {
1982,
},
["Fuego IV"] = {
1983,
},
["Fuego V"] = {
1984,
},
["Disparo de francotirador"] = {
1985,
7030,
7031,
7032,
1310687,
1310785,
1310786,
},
["Disparo de dispersión"] = {
1988,
19503,
23601,
462666,
1324499,
},
["Disparo de dispersión II"] = {
1989,
},
["Disparo de dispersión III"] = {
1990,
},
["Disparo de dispersión IV"] = {
1991,
},
["Disparo de dispersión V"] = {
1992,
},
["Disparo de mareo"] = {
1993,
},
["Disparo de mareo II"] = {
1994,
},
["Disparo de mareo III"] = {
1995,
},
["Disparo de cadera"] = {
1996,
},
["Disparo de cadera II"] = {
1997,
},
["Disparo de cadera III"] = {
1998,
},
["Disparo a la cabeza"] = {
2000,
},
["Disparo a la cabeza II"] = {
2001,
},
["Disparo a la cabeza III"] = {
2002,
},
["Disparo silenciador"] = {
2004,
},
["Herrería"] = {
2018,
3100,
3538,
9785,
1240944,
1240955,
1240966,
1240979,
},
["Aprendiz herrero"] = {
2020,
},
["Oficial herrero"] = {
2021,
},
["Sanación superior"] = {
25983,
28809,
1220910,
1220911,
},
["Porrazo"] = {
2070,
6770,
11297,
1324482,
1324483,
1324484,
},
["Tótem abrasador"] = {
2075,
10439,
10440,
},
["Tótem Nexo terrestre"] = {
2076,
},
["Ceguera"] = {
1303286,
1305855,
},
["Actitud de ira (+3 ata/def)"] = {
2095,
},
["Eviscerar"] = {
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
["Peletería"] = {
2108,
3104,
3811,
10662,
1240950,
1240961,
1240972,
1240985,
},
["Maestría en parar"] = {
2117,
4758,
4759,
},
["Fogonazo"] = {
2125,
},
["Afinidad Sagrada"] = {
2123,
4786,
5919,
5920,
},
["Congelar"] = {
2132,
9454,
},
["Congelar II"] = {
2133,
},
["Congelar III"] = {
2134,
},
["Congelar IV"] = {
2135,
},
["Explosión de Fuego"] = {
29633,
1318432,
},
["Contrahechizo"] = {
3576,
},
["Aliviar"] = {
1221798,
1302605,
1302606,
},
["Tormenta de las Sombras periódica"] = {
2148,
},
["Botas de cuero cosidas a mano"] = {
2149,
},
["Refuerzo para armadura ligero"] = {
2152,
},
["Pantalones de cuero cosidos a mano"] = {
2153,
2338,
},
["Oficial de peletería"] = {
2154,
},
["Aprendiz de peletería"] = {
2155,
},
["Capa de cuero refinado"] = {
2159,
},
["Jubón de cuero estampado"] = {
2160,
},
["Botas de cuero estampado"] = {
2161,
},
["Capa de cuero estampado"] = {
2162,
},
["Refuerzo para armadura medio"] = {
2165,
},
["Armadura de cuero fortalecido"] = {
2166,
},
["Botas de cuero gris"] = {
2167,
},
["Capa de cuero oscuro"] = {
2168,
},
["Alquimia"] = {
2259,
3101,
3464,
11611,
1240943,
1240954,
1240965,
1240977,
},
["Aprendiz alquimista"] = {
2275,
},
["Oficial alquimista"] = {
2280,
},
["Elixir de fuerza menor"] = {
2329,
1245250,
},
["Poción de maná menor"] = {
2331,
2339,
},
["Poción de Rejuvenecimiento menor"] = {
2332,
},
["Poción de sanación inferior"] = {
2341,
1244432,
},
["Receta: elixir de entereza menor"] = {
2363,
},
["Herboristería"] = {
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
["Fuerza inferior"] = {
3161,
3162,
13371,
},
["Poción rejuvenecimiento"] = {
2597,
2599,
2600,
},
["Aprendiz de herboristería"] = {
2372,
},
["Oficial de herboristería"] = {
2373,
},
["Agilidad inferior"] = {
3157,
3158,
13364,
1248403,
},
["Intelecto inferior"] = {
2376,
3165,
7773,
13363,
},
["Salud"] = {
461312,
},
["Velocidad"] = {
17498,
1309728,
1328947,
},
["Resistencia"] = {
11363,
13796,
},
["Genérico"] = {
2382,
9125,
},
["Buscar hierbas"] = {
2383,
8387,
},
["Jubón de lino marrón"] = {
2385,
2996,
},
["Botas de lino"] = {
2386,
},
["Capa de lino"] = {
2387,
},
["Camisa de lino roja"] = {
2392,
},
["Camisa de lino blanca"] = {
2393,
},
["Camisa de lino azul"] = {
2394,
},
["Jubón de lino barbárico"] = {
2395,
},
["Camisa de lino verde"] = {
2396,
},
["Manteo de lino reforzado"] = {
2397,
},
["Jubón de lana verde"] = {
2399,
},
["Poder de transferencia"] = {
2400,
},
["Botas de lana"] = {
2401,
},
["Manteo de lana"] = {
2402,
},
["Camisa de lana gris"] = {
2406,
},
["Moteado"] = {
2425,
},
["Sigilo de base"] = {
2426,
},
["Golpe entumecedor"] = {
2432,
},
["Golpe entumecedor II"] = {
2433,
},
["Golpe entumecedor III"] = {
2434,
},
["Golpe entumecedor IV"] = {
2435,
},
["Golpe entumecedor V"] = {
2436,
},
["Arremetida machacante"] = {
2442,
},
["Arremetida machacante II"] = {
2443,
},
["Arremetida machacante III"] = {
2444,
},
["Arremetida machacante IV"] = {
2445,
},
["Arremetida machacante V"] = {
2446,
},
["Asalto imprudente"] = {
2452,
},
["Asalto imprudente II"] = {
2453,
},
["Asalto imprudente III"] = {
2454,
},
["Asalto imprudente IV"] = {
2455,
},
["Asalto imprudente V"] = {
2456,
},
["Actitud de batalla"] = {
2457,
7165,
},
["Actitud rabiosa"] = {
2458,
7366,
},
["Actitud ofensiva"] = {
2469,
2470,
},
["Actitud de poder II"] = {
2473,
},
["Objetivo sin honor"] = {
2479,
},
["Disparar arco"] = {
2480,
},
["Encontrar tesoro"] = {
2481,
},
["Machaque aturdidor"] = {
2507,
},
["Machaque aturdidor II"] = {
2508,
},
["Machaque aturdidor III"] = {
2509,
},
["Machaque aturdidor IV"] = {
2510,
},
["Machaque aturdidor V"] = {
2511,
},
["Golpe divino"] = {
2512,
2513,
2514,
2515,
2516,
},
["Golpe de cruzado"] = {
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
["Carne de lobo carbonizada"] = {
2538,
},
["Carne de lobo especiada"] = {
2539,
},
["Carne de jabalí asada"] = {
2540,
},
["Filete de coyote"] = {
2541,
},
["Pastel de cangrejo"] = {
2544,
},
["Costillas de cerdo secas"] = {
2546,
},
["Cocina"] = {
2550,
3102,
3413,
18260,
1240945,
1240956,
1240967,
1240980,
},
["Aprendiz cocinero"] = {
2551,
},
["Experto cocinero"] = {
2552,
},
["¡Esquivar!"] = {
2564,
},
["Bloqueo con escudo"] = {
2565,
2570,
4760,
4762,
4763,
5794,
5795,
5796,
467891,
},
["Arrojadizas"] = {
2567,
},
["¡Parado!"] = {
2569,
2850,
},
["Minería"] = {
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
},
["Buscar minerales"] = {
2580,
8388,
},
["Aprendiz de minería"] = {
2581,
},
["Oficial de minería"] = {
2582,
},
["Esperando resurrección"] = {
2584,
21989,
1234325,
},
["Eye of Kilrogg Passive (DND)"] = {
2585,
},
["Toque de la Garra Oscura"] = {
2596,
},
["Rejuvenation (OLD)"] = {
2598,
},
["Hoja afilada"] = {
2605,
},
["Choque"] = {
28159,
},
["Tormenta de relámpagos"] = {
2620,
2621,
6059,
},
["Golpe con dagas (desactivado)"] = {
2627,
},
["Golpe con dagas II (desactivado)"] = {
2628,
},
["Golpe con dagas III (desactivado)"] = {
2629,
},
["Golpe con dagas IV (desactivado)"] = {
2630,
},
["Golpe con dagas IV"] = {
2634,
},
["Matabestias"] = {
2635,
4631,
4632,
4633,
4634,
4635,
4636,
},
["Golpe con dagas V"] = {
2636,
},
["Retirar mascota"] = {
2641,
},
["Multidisparo"] = {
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
["Gracia de Elune"] = {
19357,
408309,
459706,
1272794,
1272804,
},
["Toque de debilidad"] = {
19318,
19323,
459714,
},
["Summon Tamed (TEST)"] = {
2654,
},
["Fundición"] = {
2656,
},
["Fundir cobre"] = {
2657,
},
["Fundir plata"] = {
2658,
},
["Fundir bronce"] = {
2659,
},
["Piedra de afilar férrea"] = {
2660,
},
["Cinturón de anillas de cobre"] = {
2661,
2744,
},
["Pantalones de anillas de cobre"] = {
2662,
2743,
},
["Brazales de cobre"] = {
2663,
},
["Brazales rúnicos de cobre"] = {
2664,
},
["Piedra de afilar burda"] = {
2665,
},
["Cinturón rúnico de cobre"] = {
2666,
},
["Leotardos de bronce férreos"] = {
2668,
},
["Loriga de bronce férrea"] = {
2670,
},
["Brazales de bronce estampados"] = {
2672,
},
["Piedra de afilar pesada"] = {
2674,
},
["Coraza de plata resplandeciente"] = {
2675,
},
["Machaque Sagrado"] = {
2678,
2683,
2684,
2685,
2686,
3744,
},
["Ira sangrienta"] = {
2687,
29131,
},
["Quemadura de maná"] = {
4091,
},
["Bastón Sagrado III"] = {
2694,
},
["Machaque"] = {
2698,
2703,
2704,
2705,
2706,
3598,
18944,
1331318,
},
["Bastón de espíritu"] = {
2708,
},
["Bastón de espíritu II"] = {
2713,
},
["Bastón de espíritu III"] = {
2714,
},
["Bastón de espíritu IV"] = {
2715,
},
["Bastón de espíritu V"] = {
2716,
},
["Daga de las Sombras"] = {
2718,
},
["Daga de las Sombras II"] = {
2723,
},
["Daga de las Sombras III"] = {
2724,
},
["Daga de las Sombras IV"] = {
2725,
},
["Daga de las Sombras V"] = {
2726,
},
["Bastón de las Sombras"] = {
2732,
},
["Bastón de las Sombras II"] = {
2733,
},
["Bastón de las Sombras III"] = {
2734,
},
["Bastón de las Sombras IV"] = {
2735,
},
["Bastón de las Sombras V"] = {
2736,
},
["Maza de cobre"] = {
2737,
},
["Hacha de cobre"] = {
2738,
},
["Espada corta de cobre"] = {
2739,
},
["Maza de bronce"] = {
2740,
},
["Hacha de bronce"] = {
2741,
},
["Espada corta de bronce"] = {
2742,
},
["Coraza de bronce férrea"] = {
2750,
},
["Solo INVIS activ."] = {
2763,
},
["Lanzar"] = {
2764,
10277,
15607,
15795,
16000,
16716,
16717,
19785,
22887,
},
["MOSTRARETIQUETA Solo ACTIV."] = {
2765,
},
["KJORDAN (TEST)"] = {
2766,
},
["Eliminar maldición"] = {
2786,
},
["Sello de Escarcha"] = {
2810,
},
["Sello de Escarcha II"] = {
2811,
},
["Ladrido de la fatalidad"] = {
2816,
},
["Enseñar Ladrido de la fatalidad"] = {
2817,
},
["Veneno mortal"] = {
2835,
25974,
},
["Veneno mortal II"] = {
2837,
},
["Refuerzo para armadura pesado"] = {
3780,
3781,
},
["Atronar periódicamente"] = {
2834,
},
["Dolor espeluznante"] = {
2838,
},
["Angustia espeluznante"] = {
2840,
},
["Tormento espeluznante"] = {
2841,
},
["Venenos"] = {
2842,
2995,
364159,
1298494,
},
["Cántico de regeneración III"] = {
2857,
},
["Cántico de regeneración V"] = {
2859,
},
["Resistir al Fuego II"] = {
2869,
},
["Cuero ligero"] = {
2881,
},
["Fuego estelar"] = {
9877,
16922,
},
["(OLD) Magic Focus"] = {
2916,
4810,
},
["Ataque enraizado"] = {
2923,
},
["Ataque enraizado II"] = {
2927,
},
["Ataque enraizado III"] = {
2928,
},
["Ataque enraizado IV"] = {
2929,
},
["Peste devoradora"] = {
459713,
1219275,
},
["Sacrificio oscuro"] = {
2946,
},
["Profanidad"] = {
2950,
},
["Madeja de paño de lino"] = {
2963,
},
["Madeja de paño de lana"] = {
2964,
},
["Aura Leech (PT)"] = {
2969,
},
["Detectar invisibilidad"] = {
11649,
},
["Golpe de raptor"] = {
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
["Cortar alas"] = {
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
["Disparo a la cabeza IV"] = {
3006,
},
["Tiro largo III"] = {
3007,
},
["Salva II"] = {
3013,
},
["Bombardeo II"] = {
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
["Usar piedra de alma"] = {
3026,
20758,
20759,
20760,
20761,
},
["Disparo certero"] = {
3039,
3040,
3041,
3042,
3669,
},
["Fuego rápido"] = {
28755,
1227772,
},
["Detectar"] = {
3050,
},
["Palabra Sagrada: escudo"] = {
3084,
},
["Descarga de Fuego"] = {
7832,
7833,
7834,
7835,
7886,
11764,
11765,
},
["Contrapeso férreo"] = {
3115,
},
["Contrapeso burdo"] = {
3116,
},
["Contrapeso pesado"] = {
3117,
},
["Forma de árbol (pasivo)"] = {
3122,
},
["Parar"] = {
3124,
3127,
16268,
18848,
18849,
23547,
23548,
},
["Aliento de Escarcha"] = {
30101,
},
["Aliento escalofriante"] = {
1314858,
},
["Bramido desalentador"] = {
3146,
},
["Descuartizar"] = {
3147,
1236125,
1309069,
},
["Rotura craneal"] = {
3148,
9791,
16172,
},
["Aullido furioso"] = {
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
["Rabia animal"] = {
1231324,
},
["Hambre enloquecedora"] = {
3151,
},
["Agilidad"] = {
3159,
11330,
13365,
},
["Fuerza"] = {
3163,
11331,
13372,
23793,
},
["Intelecto"] = {
3167,
3168,
11393,
13366,
13606,
23798,
},
["Elixir de sangre de trol menor"] = {
3170,
},
["Elixir de sabiduría"] = {
3171,
},
["Poción de maná inferior"] = {
3173,
},
["Elixir de sangre de trol inferior"] = {
3176,
},
["Elixir de defensa inferior"] = {
3177,
},
["Receta: poción de invulnerabilidad limitada"] = {
3183,
},
["Prueba de Gubia"] = {
3232,
},
["Ojo malvado"] = {
3233,
},
["Reflejos eficaces"] = {
3238,
5990,
6264,
},
["Deflagración sangrienta"] = {
3240,
1260685,
},
["Devastar"] = {
3242,
3446,
6785,
6787,
8391,
9866,
9867,
20243,
24213,
24333,
403195,
403196,
403355,
1302500,
},
["Cosechar vida"] = {
3243,
},
["Pollo"] = {
3245,
},
["Pollo otro"] = {
3246,
},
["Dolor implacable"] = {
3247,
},
["Bloqueo mejorado"] = {
3248,
3418,
3419,
3639,
446356,
},
["Triturar"] = {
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
["Efecto de escudo violento"] = {
3260,
},
["Ignición"] = {
11119,
},
["Aullido sangriento"] = {
3264,
448107,
},
["Venda de lino"] = {
3275,
},
["Venda de lino gruesa"] = {
3276,
3281,
},
["Venda de lana"] = {
3277,
},
["Venda de lana gruesa"] = {
3278,
},
["Aprendiz de primeros auxilios"] = {
3279,
},
["Oficial de primeros auxilios"] = {
3280,
},
["Escudo violento"] = {
3284,
},
["Atar"] = {
3286,
},
["Forma necrófaga"] = {
3287,
},
["Espada ancha de cobre pesada"] = {
3292,
},
["Hacha de batalla de cobre"] = {
3293,
},
["Gran hacha de guerra"] = {
3294,
3300,
},
["Maza de bronce pesada"] = {
3296,
},
["Fundir estaño"] = {
3304,
},
["Fundir hierro"] = {
3307,
},
["Fundir oro"] = {
3308,
},
["Botas de anillas de cobre"] = {
3319,
},
["Piedra de pulir férrea"] = {
3320,
},
["Guanteletes rúnicos de cobre"] = {
3323,
},
["Pantalones rúnicos de cobre"] = {
3324,
},
["Piedra de pulir burda"] = {
3326,
},
["Sobrehombros de bronce férreos"] = {
3328,
},
["Criatura - Forma de rana"] = {
3329,
},
["Botas de bronce bañadas en plata"] = {
3331,
},
["Guanteletes de bronce bañados en plata"] = {
3333,
},
["Piedra de pulir pesada"] = {
3337,
3348,
},
["Maldición del Ojo"] = {
3360,
10651,
10653,
1308704,
1308705,
1308707,
},
["Invocación PNJ muñeco"] = {
3361,
},
["Apertura"] = {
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
1234592,
1269930,
1308379,
1309310,
1309978,
1310156,
1310491,
},
["Poción de fuerza II"] = {
3369,
},
["Carga de jabalí"] = {
3385,
25999,
},
["Lanzas"] = {
3386,
15990,
},
["Veneno parasitario mortal"] = {
3388,
},
["Guarda del ojo"] = {
3389,
},
["Aparición de Helcular"] = {
3390,
},
["Vapulear"] = {
3391,
1290533,
3417,
8876,
12787,
369079,
},
["Consumir carne"] = {
3393,
3394,
4279,
4280,
4750,
},
["Veneno entorpecedor"] = {
3420,
},
["Oficial cocinero"] = {
3412,
},
["Furia desalmada"] = {
3416,
},
["Veneno entorpecedor II"] = {
3421,
},
["Aullido máculo"] = {
3424,
},
["Invocar gusanos carnívoros"] = {
3428,
},
["MACESTAFFSPECIAL (DND)"] = {
3440,
},
["Poción de invisibilidad inferior"] = {
3448,
},
["Poción de maná"] = {
3452,
},
["Receta: elixir de sangre de trol poderoso"] = {
3456,
},
["Experto alquimista"] = {
3465,
},
["Resurrección de Yelestrón"] = {
3488,
},
["Ira frenética"] = {
3490,
},
["Cuchillo de bronce grande"] = {
3491,
},
["Invocar a Perezoso"] = {
3499,
},
["Brazales de hierro verdes"] = {
3501,
},
["Yelmo de hierro verde"] = {
3502,
},
["Leotardos de hierro verdes"] = {
3506,
},
["Camisote de hierro verde"] = {
3508,
},
["Pereza Pasivo"] = {
3509,
},
["Efecto de pereza"] = {
3510,
},
["Fango Pasivo"] = {
3512,
},
["Fango"] = {
3514,
},
["Invocar a Fangoso"] = {
3527,
},
["Esbirros de Malathrom"] = {
3537,
},
["Experto herrero"] = {
3539,
},
["Recuerdos enfurecedores"] = {
3547,
},
["Machacar cráneos"] = {
3551,
15621,
1318182,
},
["Teletransporte a: Forjaz"] = {
27597,
},
["Teletransporte a: Entrañas"] = {
3577,
27598,
},
["Experto en minería"] = {
3568,
},
["Fundir acero"] = {
3569,
},
["Experto en herboristería"] = {
3571,
},
["Rocadermia"] = {
3574,
447892,
},
["Ráfaga de antorcha"] = {
3582,
},
["Chirrido ensordecedor"] = {
447589,
},
["Salud II"] = {
16884,
},
["Dolor de distracción"] = {
3603,
},
["Desgarre de tendón"] = {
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
["Invocar gólem teledirigido"] = {
3605,
},
["Atacar"] = {
6603,
7389,
88163,
458491,
},
["Veneno paralizante"] = {
3609,
},
["Esbirro de Morganth"] = {
3611,
},
["Mascota Sangrapellejo"] = {
3612,
},
["Proc de Veneno"] = {
3616,
7276,
11919,
11959,
13299,
},
["Suicidio silencioso"] = {
3617,
},
["Autoaturdimiento"] = {
3618,
24883,
25900,
1270585,
1284384,
},
["Mascota Machacacráneos"] = {
3621,
},
["Ira de bestias III"] = {
3630,
},
["Mirada de cristal"] = {
3635,
},
["Somnolencia cristalina"] = {
3636,
},
["Bloqueo mejorado III"] = {
3637,
},
["Habla con las cabezas"] = {
3644,
},
["Lanzar lodo"] = {
3650,
},
["Escudo de reflejo"] = {
3651,
},
["Espíritu de lo antiguo"] = {
3653,
},
["Invocar guardia escudero"] = {
3655,
},
["Invocar guardián de hechizos"] = {
3657,
},
["Invocar teúrgo"] = {
3658,
},
["Vista de mago"] = {
3659,
},
["Crear gema de alma"] = {
3660,
},
["Piedra de rotura"] = {
3671,
},
["Roca desmenuzadora"] = {
3672,
},
["Reducido a escombros"] = {
3673,
},
["Flecha negra"] = {
20734,
},
["Ritual oscuro"] = {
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
["Ritual oscuro II"] = {
3715,
},
["Tormento"] = {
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
["Lanzar bomba de la Hermandad"] = {
3720,
},
["Teletransporte Altar de las Olas"] = {
3721,
},
["Invocar espectro de la Hermandad"] = {
3722,
},
["Inicializar imagen"] = {
3730,
},
["Aliento demoníaco"] = {
3733,
},
["Resistir lo Sagrado"] = {
3741,
4540,
4541,
4542,
4543,
4544,
4545,
4546,
},
["Cinturón de cuero cosido a mano"] = {
3753,
},
["Bolsa de lino"] = {
3755,
},
["Guantes de cuero estampado"] = {
3756,
},
["Bolsa de lana"] = {
3757,
3785,
},
["Pantalones de cuero estampado"] = {
3759,
3786,
},
["Capa de montañero"] = {
3760,
3787,
},
["Guerrera de cuero refinado"] = {
3761,
},
["Cinturón de cuero refinado"] = {
3763,
},
["Guantes de cuero de montañero"] = {
3764,
},
["Cinturón de cuero oscuro"] = {
3766,
},
["Sobrehombros de montañero"] = {
3768,
},
["Guantes de cuero fortalecido"] = {
3770,
},
["Cinturón de cuero verde"] = {
3774,
},
["Brazales de cuero verdes"] = {
3776,
},
["Peletería experta"] = {
3812,
},
["Talega de seda pequeña"] = {
3813,
},
["Nube de veneno"] = {
1291274,
28240,
1291313,
},
["Pellejo ligero curtido"] = {
3816,
},
["Pellejo medio curtido"] = {
3817,
},
["Pellejo pesado curtido"] = {
3818,
},
["Pellejo medio curado"] = {
3819,
},
["Pellejo pesado curado"] = {
3820,
},
["Pellejo ligero curado"] = {
3821,
},
["Lanzar bomba de proximidad"] = {
3823,
},
["Guarda de la pereza"] = {
3827,
},
["Madeja de paño de seda"] = {
3839,
},
["Guantes de lino gruesos"] = {
3840,
},
["Brazales de lino verdes"] = {
3841,
},
["Calzones de lino cosidos a mano"] = {
3842,
},
["Guantes de lana gruesos"] = {
3843,
},
["Botas de lino de suela suave"] = {
3845,
},
["Sobrehombros de lana con doble pespunte"] = {
3848,
},
["Pantalones de lana gruesos"] = {
3850,
},
["Guantes de meditación"] = {
3852,
},
["Guantes de seda azur"] = {
8838,
},
["Botas de seda de araña"] = {
3855,
},
["Capucha de encantador"] = {
439103,
},
["Jubón de seda azur"] = {
3859,
},
["Capa larga de seda"] = {
3861,
439094,
439095,
},
["Madeja de tejido mágico"] = {
3865,
},
["Camisa roja con estilo"] = {
3866,
},
["Camisa blanca formal"] = {
3871,
},
["Patrón: caperuza de las Sombras"] = {
3900,
},
["Patrón: cinturón de araña"] = {
3903,
},
["Sastrería"] = {
3908,
3909,
3910,
12180,
1240953,
1240964,
1240976,
1240988,
},
["Aprendiz de sastrería"] = {
3911,
},
["Oficial de sastrería"] = {
3912,
},
["Experto en sastrería"] = {
3913,
},
["Pantalones de lino marrones"] = {
3914,
},
["Camisa de lino marrón"] = {
3915,
},
["Pólvora férrea"] = {
3918,
},
["Dinamita férrea"] = {
3919,
},
["Proyectil artesanal ligero"] = {
3920,
},
["Deprecated Solid Shot"] = {
3921,
},
["Puñado de tornillos de cobre"] = {
3922,
},
["Bomba de cobre férrea"] = {
3923,
},
["Tubo de cobre"] = {
3924,
},
["Bocarda férrea"] = {
3925,
},
["Modulador de cobre"] = {
3926,
},
["Pólvora burda"] = {
3929,
},
["Proyectil artesanal pesado"] = {
3930,
},
["Dinamita burda"] = {
3931,
3994,
},
["Muñeco-diana"] = {
3932,
3995,
},
["Gafas de tigre volador"] = {
3934,
},
["Trabuco mortal"] = {
3936,
},
["Bomba grande de cobre"] = {
3937,
},
["Tubo de bronce"] = {
3938,
4000,
},
["Bomba de bronce pequeña"] = {
3941,
},
["Cacharros zumbones de bronce"] = {
3942,
},
["Pólvora potente"] = {
3945,
},
["Dinamita potente"] = {
3946,
},
["Proyectil artesanal sólido"] = {
3947,
},
["Escopeta de chapa de plata"] = {
3949,
},
["Bomba de bronce grande"] = {
3950,
},
["Recombobulador menor"] = {
4011,
},
["Marco de bronce"] = {
3953,
},
["Oveja explosiva"] = {
3955,
8209,
1236266,
},
["Gafas tintadas de verde"] = {
3956,
},
["Tornapunta de hierro"] = {
3958,
},
["Rayo descombobulador"] = {
11595,
},
["Girocronátomo"] = {
3961,
},
["Granada de hierro"] = {
3962,
},
["Juego de segador de la cosecha compacto"] = {
3963,
},
["Deprecated BKP \"Impact\" Shot"] = {
3964,
},
["Muñeco-diana avanzado"] = {
3965,
4049,
},
["Bomba de hierro grande"] = {
3967,
},
["Mina terrestre goblin"] = {
10837,
21688,
},
["Dragonizo mecánico"] = {
23051,
},
["Contacto de plata"] = {
3973,
},
["Mira rudimentaria"] = {
3977,
},
["Mira estándar"] = {
3978,
},
["Ingeniería"] = {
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
["Aprendiz ingeniero"] = {
4039,
},
["Oficial ingeniero"] = {
4040,
},
["Experto ingeniero"] = {
4041,
},
["Detonación"] = {
1231292,
},
["Muñeco-diana Pasivo"] = {
4044,
},
["Efecto de muñeco-diana"] = {
4045,
},
["Muñeco-diana avanzado Pasivo"] = {
4048,
},
["Oveja explosiva pasiva"] = {
4051,
},
["Invocar oveja explosiva"] = {
4052,
},
["Transformación inversa"] = {
4058,
},
["Transformación Mago de las Sombras Argus"] = {
4063,
},
["Guardián"] = {
4070,
},
["Resistencia a la Escarcha"] = {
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
["Segador de la cosecha compacto"] = {
7979,
},
["Evasión"] = {
4086,
5277,
15087,
415431,
},
["Maldición de flaqueza"] = {
4089,
},
["Efecto de aparición de muñeco-diana avanzado"] = {
4092,
},
["Reconstrucción"] = {
4093,
},
["Mordedura enfurecedora"] = {
4101,
4731,
},
["Cornada"] = {
4102,
4733,
417145,
431446,
446699,
},
["Vuelo del peregrino"] = {
4104,
4736,
},
["Galope rápido"] = {
4105,
4766,
6017,
},
["Caparazón consistente"] = {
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
["Magulladura"] = {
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
["Festín de presas"] = {
4142,
4143,
4768,
},
["Veneno de araña"] = {
4144,
4425,
},
["Aullido enfurecido"] = {
4146,
4147,
},
["Bramido de entereza"] = {
4148,
4715,
},
["Pellejo fortalecido"] = {
4149,
4734,
},
["Picar ojos"] = {
4150,
4317,
4737,
},
["Astucia del raptor"] = {
4153,
},
["Ferocidad"] = {
4154,
4740,
16934,
19598,
456339,
},
["Pinzamiento agudo"] = {
4159,
4746,
},
["Mordisco presuroso"] = {
4160,
4161,
4748,
},
["Lanzar roca"] = {
4164,
4775,
4776,
1267143,
1294171,
},
["Lanzar roca II"] = {
4165,
},
["Vulnerable"] = {
4166,
4769,
470495,
},
["Telaraña II"] = {
4168,
},
["Telaraña III"] = {
4169,
},
["Agilidad felina"] = {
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
["Gran aguante"] = {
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
["Intelecto poderoso"] = {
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
["Lengua de sanación"] = {
4807,
4808,
},
["Espíritu indomable"] = {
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
["Rugido de entereza"] = {
4238,
4732,
},
["Herida vital"] = {
4240,
4241,
4735,
},
["Molestar"] = {
4242,
5998,
},
["Efecto molesto"] = {
4243,
},
["Efecto de herida abierta"] = {
4244,
},
["Herida abierta"] = {
4245,
4741,
6000,
1230102,
},
["Pinzamiento"] = {
4246,
4747,
},
["Proeza física"] = {
4247,
4248,
4249,
4250,
4251,
4252,
4253,
4254,
4262,
},
["Agudeza mental"] = {
4263,
4264,
4265,
4266,
4267,
4268,
4269,
4270,
},
["Presura"] = {
4281,
4777,
20582,
},
["Pisotón"] = {
4282,
4283,
4767,
12612,
25056,
27993,
1228295,
1244416,
},
["Tajo de tendón"] = {
4284,
4285,
4770,
},
["Flema venenosa"] = {
4804,
},
["Maestría en hachas"] = {
4289,
4290,
},
["Maestría con mazas"] = {
4293,
4294,
},
["Maestría en dagas"] = {
4297,
4298,
},
["Refinamiento con espada"] = {
4301,
4302,
4303,
4304,
4305,
4306,
},
["Refinamiento con hachas"] = {
4307,
4308,
4309,
},
["Presencia de zancudo"] = {
4312,
4814,
},
["Fauces rabiosas"] = {
4315,
4316,
4816,
},
["Encantar ágata azur"] = {
4319,
},
["Stasis Test"] = {
4321,
},
["Refinamiento en mazas"] = {
4328,
4329,
4330,
},
["Especialización en hachas"] = {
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
["Especialización en espada"] = {
4350,
4351,
4353,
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
["Especialización en espadas"] = {
4352,
4354,
442813,
1257049,
},
["Especialización en mazas"] = {
4366,
4368,
442881,
},
["Especialización con mazas"] = {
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
},
["Especialización en dagas"] = {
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
["Maestría con hachas 2M"] = {
4398,
4400,
},
["Maestría con mazas 2M"] = {
4402,
4405,
},
["Maestría con espadas 2M"] = {
4406,
4408,
},
["Maestría con bastón"] = {
4410,
4412,
},
["Refinamiento con hachas 2M"] = {
4414,
4416,
4417,
},
["Poder con espadas 2M"] = {
4418,
4420,
4421,
4423,
},
["Refinamiento con mazas 2M"] = {
4426,
4428,
4429,
},
["Refinamiento cuerpo a cuerpo"] = {
4433,
4435,
4437,
},
["Especialización con hachas 2M"] = {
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
["Especialización con espadas 2M"] = {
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
["Especialización con mazas 2M"] = {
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
["Especialización en bastones"] = {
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
["Efecto de aparición muñeco-diana"] = {
4507,
},
["Cambio de fase"] = {
4511,
4630,
8611,
8612,
461637,
469605,
},
["Barrido extenso"] = {
4520,
},
["Inmolación demoníaca"] = {
4524,
},
["Inmolación demoníaca Pasivo"] = {
4525,
},
["Disipación en masa"] = {
4526,
},
["Fuerza de los tiempos"] = {
4539,
},
["Resistir la Naturaleza"] = {
4548,
4558,
4559,
4560,
4561,
4562,
4563,
4564,
},
["Resistir a las Sombras"] = {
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
["Resistir magia"] = {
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
["Matademonios"] = {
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
["Matadragones"] = {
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
["Mataelementales"] = {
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
["Matagigantes"] = {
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
["Asesino de no-muertos"] = {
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
["Reflejos de relámpago"] = {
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
["Afinidad al Fuego"] = {
4788,
4790,
5842,
5843,
},
["Afinidad natural"] = {
4792,
4794,
5819,
5822,
5826,
},
["Afinidad a la Escarcha"] = {
4796,
4798,
5872,
5873,
},
["Teletransporte"] = {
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
["Flema de distracción"] = {
4805,
4806,
},
["(Old) Magic Focus"] = {
4811,
},
["Aullido iracundo"] = {
4815,
},
["Especialización en Fuego"] = {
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
["Especialización en Naturaleza"] = {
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
["Especialización en Escarcha"] = {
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
["Especialización en las Sombras"] = {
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
["Maestría en arcos"] = {
4896,
4897,
},
["Maestría en armas de fuego"] = {
4900,
4902,
},
["Maestría con armas arrojadizas"] = {
4904,
4907,
},
["Refinamiento con armas arrojadizas"] = {
4909,
},
["Refinamiento con armas arrojadizas II"] = {
4913,
},
["Refinamiento con armas arrojadizas III"] = {
4914,
},
["Poder de arcos"] = {
4915,
4917,
4918,
4920,
},
["Poder de arma de Fuego"] = {
4921,
4922,
4923,
4924,
},
["Invocar exiliado acuoso"] = {
4928,
},
["Invocar exiliado ardiente"] = {
4929,
},
["Invocar exiliado tronador"] = {
4930,
},
["Invocar exiliado resonador"] = {
4931,
},
["Guarda de Myzrael"] = {
4932,
},
["Forma centelleante: Fuego"] = {
4933,
},
["Forma centelleante: tierra"] = {
4934,
},
["Forma centelleante: agua"] = {
4935,
},
["Forma centelleante: trueno"] = {
4936,
},
["Invocar exiliados centelleantes"] = {
4937,
},
["Terremoto de Myzrael"] = {
4938,
},
["Invocar lobo domesticado"] = {
4946,
},
["Contragolpe mágico"] = {
4947,
},
["Invocar marionetas de Helcular"] = {
4950,
},
["Marionetas de Helcular Pasivo"] = {
4951,
},
["Guarda de Helcular"] = {
4952,
},
["Puño de piedra"] = {
4955,
},
["Redes atrapantes"] = {
4962,
},
["Extraer de la Tierra"] = {
4970,
},
["Guarda de sanación"] = {
4971,
5605,
6274,
11899,
438335,
},
["Guarda de sanación V Pasivo"] = {
4972,
11901,
},
["Rellenando"] = {
9582,
},
["Guarda de llama presurosa"] = {
4979,
},
["Resguardo contra la Escarcha presuroso"] = {
4980,
},
["Crear tótem de limpieza"] = {
4983,
},
["Sacrificio de Piemartillo"] = {
4984,
},
["Invocar espíritu de Piemartillo"] = {
4985,
},
["Oculto"] = {
4986,
},
["Limpiar"] = {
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
["Invocación de Lotwil"] = {
5001,
},
["Invocación de Lotwil completada"] = {
5002,
},
["Idealizar"] = {
5003,
},
["Varitas"] = {
5009,
1303011,
},
["Ballestas"] = {
5011,
1303010,
},
["Veneno de Rhinag"] = {
5012,
},
["Aura de sanación"] = {
5016,
5607,
6275,
11900,
15870,
},
["Trance zahorí"] = {
5017,
364156,
},
["Disparar"] = {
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
1323246,
},
["Crear agua de los Videntes"] = {
5026,
},
["Perturbación"] = {
1240830,
},
["Veneno de escorpión menor"] = {
5104,
5399,
},
["Destello de cristal"] = {
5106,
},
["Invocar llama viva"] = {
5110,
},
["Pasivo de Llama viva"] = {
5111,
},
["Rastreo de bestias"] = {
5119,
10227,
},
["Rastreador no-muerto"] = {
5120,
},
["Rastreagitantes"] = {
5121,
},
["Rastreador de demonios"] = {
5122,
},
["Rastreadragones"] = {
5123,
1234593,
},
["Rastreador elemental"] = {
5124,
},
["Interrupt (PT)"] = {
5133,
},
["Bomba cegadora"] = {
29419,
},
["Detonar"] = {
1269507,
},
["Expulsar vestigio"] = {
5141,
},
["Forma de trogg"] = {
5142,
},
["Misiles Arcanos"] = {
25979,
},
["Adiestramiento de bestias"] = {
5149,
5300,
},
["Autodeflagración"] = {
5162,
459178,
462379,
1250053,
},
["Derribo"] = {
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
["Disfrazar"] = {
5170,
5670,
5671,
},
["Hacer picadillo"] = {
5171,
6434,
6774,
},
["Acompañante Velasangre"] = {
5172,
},
["Cólera"] = {
8906,
429248,
},
["Toque de sanación"] = {
8904,
28719,
28742,
},
["Ciclón"] = {
5197,
5199,
1286042,
1289914,
},
["Aliados de VanCleef"] = {
5200,
},
["MHTest01"] = {
5202,
},
["Test - Warrior 40"] = {
5205,
},
["Plantar semillas"] = {
1282389,
1282731,
1282732,
1282734,
},
["Rugido desafiante"] = {
5209,
},
["Azote"] = {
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
["Abrazo de oso"] = {
5214,
},
["Acechar"] = {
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
1231384,
1264489,
},
["Furia del tigre"] = {
5217,
417045,
1289238,
1312152,
},
["Capo el Miserable frenético"] = {
5220,
},
["Hacerse el muerto"] = {
5224,
19822,
1225492,
1261698,
1261707,
},
["Rastrear humanoides"] = {
5225,
19883,
},
["Respiración subacuática"] = {
5227,
},
["Contestación"] = {
5237,
6187,
6569,
14251,
},
["Romper hechizo"] = {
5239,
5241,
},
["Grito de batalla"] = {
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
["Grito intimidador"] = {
5246,
19134,
20511,
29544,
1213465,
1270811,
},
["Ira interna"] = {
5248,
11562,
11563,
},
["Llamada a la Milicia de Stromgarde"] = {
5250,
},
["Efecto de llamada a la Milicia de Stromgarde"] = {
5251,
},
["Deflagración"] = {
5255,
12158,
12159,
13259,
460880,
462543,
462546,
462548,
},
["Cubrezarpas"] = {
5256,
5398,
},
["Disarm (TEST)"] = {
5259,
},
["Distract (TEST)"] = {
5260,
},
["Espada fanática"] = {
5262,
},
["Defensive State (DND)"] = {
5301,
13358,
16092,
},
["Estado defensivo"] = {
5302,
},
["Ejecutar"] = {
5308,
7160,
20647,
20658,
20660,
20661,
20662,
26651,
},
["Ráfaga estelar"] = {
5334,
},
["Piel gruesa"] = {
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
["Sentencia de Luz intermedia"] = {
5373,
},
["Morder mano"] = {
5376,
5377,
5383,
},
["Fingir muerte"] = {
5384,
},
["Tótem Corriente de sanación"] = {
5396,
},
["Cápsula de la muerte"] = {
5395,
},
["Cápsula de la Muerte"] = {
5397,
},
["Transformación de Gazban"] = {
5402,
},
["Forma acuática de Gazban"] = {
5404,
},
["Reponer maná II"] = {
5406,
},
["Misión hechizo de Sergra Espinoscura"] = {
5408,
5409,
},
["Forma de árbol (pasivo) 2"] = {
5420,
},
["Lacerar"] = {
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
["Zarpa inmovilizadora"] = {
5424,
},
["Paso lateral presuroso"] = {
5426,
},
["Refinamiento con espadas 2M"] = {
5454,
5455,
5456,
},
["Poder con hachas 2M"] = {
5466,
5467,
5468,
},
["Rajar armadura"] = {
5480,
5508,
},
["Poder de espada"] = {
5481,
5482,
5483,
},
["Forma de oso"] = {
5487,
5488,
19179,
1289546,
1294092,
},
["Captar no-muertos"] = {
5503,
},
["Crear agua"] = {
10141,
10142,
10143,
},
["Poder de hachas"] = {
5509,
5510,
5511,
},
["Llenar ampolla"] = {
5512,
},
["Salvajismo"] = {
5515,
},
["Poder con mazas 2M"] = {
5527,
5528,
5529,
},
["Mutis"] = {
5543,
},
["Poder con mazas"] = {
5545,
5546,
5547,
5555,
},
["Lodo fangoso"] = {
5567,
},
["Atropello"] = {
5568,
15550,
464279,
},
["Script Test"] = {
5581,
},
["Visión de instintos"] = {
5583,
},
["Poder de daga"] = {
5585,
5586,
5587,
5595,
},
["Herida grave"] = {
5597,
5598,
},
["Guarda de sanación Pasivo"] = {
5608,
},
["Elegir poder"] = {
5610,
},
["Especialización en armas de fuego"] = {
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
["Aura de sabiduría"] = {
5644,
5647,
7326,
10276,
},
["Explosión aturdidora"] = {
5648,
5649,
},
["Patidifusión Pasivo"] = {
5667,
},
["Disfraz de campesino"] = {
5668,
},
["Disfraz de peón"] = {
5669,
},
["Tótem Fuente de maná"] = {
5678,
},
["Antorcha ardiendo"] = {
5680,
},
["Charge (TEST)"] = {
5696,
},
["Golpe aturdidor"] = {
5703,
},
["Regeneración con piedra de vida"] = {
5707,
},
["Descenso en picado"] = {
5708,
18144,
23919,
},
["Poder de bastón"] = {
5715,
5716,
5717,
},
["Piedra de salud"] = {
1326057,
},
["Arremetida aturdidora"] = {
5726,
5727,
},
["Maldición entorpecedora"] = {
5738,
},
["Especialización en arcos"] = {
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
["Maestría en ballestas"] = {
5757,
5758,
},
["Veneno de aturdimiento mental"] = {
5763,
},
["Bramido amenazante"] = {
5781,
},
["Enseñar Invocar Corcel vil"] = {
5785,
},
["Defensa de escudo"] = {
5786,
5787,
5788,
5789,
5790,
5791,
5792,
5793,
5807,
},
["Piel de piedra"] = {
5810,
28995,
1251657,
},
["Piel de piedra Pasivo"] = {
5811,
},
["Poder de la Naturaleza"] = {
5812,
5813,
5814,
5815,
},
["Enfoque natural"] = {
5816,
5817,
5818,
},
["Enfoque de Fuego"] = {
5834,
5837,
5838,
},
["Poder de Fuego"] = {
5835,
5839,
5840,
5841,
},
["Enfoque de Escarcha"] = {
5865,
5867,
5868,
11068,
},
["Poder de Escarcha"] = {
5866,
5869,
5870,
5871,
},
["Locura de Costa Oscura"] = {
5888,
},
["Poder de las Sombras"] = {
5896,
5898,
5899,
5900,
},
["Enloquecido"] = {
5915,
425218,
},
["Sigilo de acechasombras"] = {
5916,
},
["Cuchillada de acechasombras"] = {
5918,
},
["Poder sagrado"] = {
5923,
1226461,
},
["Enfoque Sagrado"] = {
5927,
5928,
5929,
},
["Blandir"] = {
5934,
1221075,
},
["Puyazo"] = {
5938,
424799,
424800,
},
["Evadir"] = {
5941,
5942,
5943,
},
["Evade (OLD)"] = {
5944,
},
["Especialización en lanzamiento"] = {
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
["Invocar sable Fantasma"] = {
5968,
},
["Especialización en ballestas"] = {
5969,
5973,
5974,
5975,
5976,
5977,
5979,
},
["Poder de ballesta"] = {
5970,
5971,
5972,
},
["rf"] = {
5978,
},
["Perforar armadura"] = {
6016,
1291730,
12097,
1288908,
1310195,
},
["Especialización en varitas"] = {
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
["Poder de varita"] = {
6094,
6097,
6098,
},
["Maestría en varitas"] = {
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
["Invocar cavapozos Vekniss"] = {
6122,
},
["Eagle Eye (PT)"] = {
6145,
},
["Solo INVIS desact."] = {
6147,
},
["Disparos presurosos"] = {
6150,
},
["Escurridizo"] = {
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
["Agudeza"] = {
6164,
6170,
6171,
6172,
6173,
7212,
},
["Serpiente reptilia"] = {
6195,
},
["Cerrando"] = {
6233,
6246,
21652,
},
["Invocar fuego fatuo"] = {
6235,
424378,
},
["Forma del Acechalunas"] = {
6236,
},
["Habla con los animales"] = {
6238,
1264118,
},
["Culebra brotaserpiente Pasivo"] = {
6243,
},
["Forzar objetivo: saludar"] = {
6245,
},
["Disparar cañón"] = {
24731,
},
["Revés"] = {
6253,
6753,
8208,
12461,
18103,
},
["Pisotón de kodo"] = {
6266,
},
["Carga impetuosa"] = {
6268,
8260,
1327726,
},
["Limpieza serpenteante"] = {
6270,
},
["Despertar de Naralex"] = {
6271,
8136,
},
["Eye of Yesmur (PT)"] = {
6272,
},
["Forzar objetivo: hablar"] = {
6273,
},
["Guarda de sanación IV Pasivo"] = {
6276,
},
["Bind Sight (PT)"] = {
6277,
},
["Firmeza de mascota"] = {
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
["Puñetazo de Rhahk'Zor"] = {
6304,
},
["Pacto de sangre"] = {
7871,
7872,
7873,
11768,
11769,
},
["Agresión de mascota"] = {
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
["Alimentar maná"] = {
6327,
},
["Recuperación de mascota"] = {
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
["Resguardo de miedo"] = {
459699,
},
["Rebote"] = {
19345,
459703,
1272758,
1272767,
},
["[PH] Teleport to Menethil Harbor"] = {
6348,
},
["[PH] Teleport to Auberdine"] = {
6349,
},
["Pesadilla venenosa"] = {
6354,
},
["Beber botella de enfermedad"] = {
6355,
},
["Inmunidad a hechizos"] = {
6356,
6357,
},
["Seducción"] = {
6359,
},
["Beso calmante"] = {
6362,
7879,
11786,
11787,
},
["Desvanecido"] = {
6408,
},
["Veneno de escórpido"] = {
24584,
24588,
24589,
24641,
},
["Desbloqueo de Ashcrombe"] = {
6421,
},
["Self Visual - Sleep 30s (DND)"] = {
6431,
},
["Pisotón de Mamporro"] = {
6432,
},
["Reflejos eficaces III"] = {
6433,
},
["Embate de Mamporro"] = {
6435,
},
["Mamporro con martillo"] = {
6436,
},
["Doble escudo de mamporro Pasivo"] = {
6440,
},
["Proyectiles explosivos"] = {
6441,
},
["Resistencia de mascota"] = {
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
["Catalejo ornamentado"] = {
6458,
},
["Pacificado"] = {
6462,
7056,
},
["Invocar cofre oxidado"] = {
6464,
},
["Cofre atrapado"] = {
6465,
},
["Lanzamiento de hachas"] = {
6466,
},
["Trabajador lanar desarmado"] = {
6467,
},
["Rabia de minero esquelético"] = {
6468,
},
["Llave pequeña de bronce"] = {
6470,
},
["Pequeña llave de hierro"] = {
6471,
},
["Lobo Crines de Acero"] = {
6479,
1213466,
},
["[PH] Teleport to Felwood"] = {
6483,
},
["[PH] Teleport to Balthule"] = {
6484,
},
["Elementales de Sarilus Pasivo"] = {
6488,
},
["Elementales de Sarilus"] = {
6490,
},
["Efecto de alimentar a Sarilus"] = {
6497,
},
["Alimentar a Sarilus Pasivo"] = {
6498,
},
["Almejas hervidas"] = {
6499,
},
["Almejas picantes a la goblin"] = {
6500,
},
["Rugido de batalla"] = {
6507,
},
["Partículas cegadoras"] = {
6510,
},
["Resistir al veneno"] = {
6513,
},
["Arma afilada +2"] = {
6514,
},
["Arma afilada +3"] = {
6515,
},
["Arma afilada +5"] = {
6516,
},
["Daga con empuñadura de perla"] = {
6517,
},
["Capa con broche de perlas"] = {
6521,
},
["Tremor terrenal"] = {
6524,
},
["Abriendo"] = {
1221363,
1221732,
1236393,
},
["Misión: purga visual"] = {
6528,
},
["Lanzar tierra"] = {
6530,
},
["Red"] = {
6533,
1283364,
12024,
1303136,
},
["Nube de relámpagos"] = {
434236,
},
["Invocar matriarca Musgondo"] = {
6536,
},
["Llamada del bosque"] = {
6537,
},
["Trampa pozo"] = {
6538,
6539,
},
["Objetivo de salto"] = {
6545,
},
["Zurrar"] = {
6552,
6554,
12555,
15615,
19639,
19640,
},
["Perjuicio"] = {
364350,
},
["Golpe decisivo"] = {
6563,
455987,
455989,
457191,
457612,
461330,
},
["Arremetida cruel"] = {
6565,
6567,
},
["Hender"] = {
6571,
},
["Revancha"] = {
6572,
6574,
7379,
11600,
11601,
12170,
19130,
28844,
},
["Bramido intimidador"] = {
6576,
6577,
},
["Perforar tobillo"] = {
6580,
6581,
6582,
},
["Huevo de trepador silítido"] = {
6587,
},
["Invocar larva silítida"] = {
6588,
},
["Enjambre silítido"] = {
6589,
10722,
},
["Enjambre silítido Pasivo"] = {
6590,
},
["Efecto de actitud de ira (+3)"] = {
6591,
},
["Actitud de ira (+5 def)"] = {
6592,
},
["Actitud de ira (+5 ata)"] = {
6593,
},
["Efecto de actitud de ira (+5)"] = {
6594,
},
["Cachorro de la sabana"] = {
6598,
},
["Coche rápido del Desierto de Sal"] = {
6600,
},
["Coche lento del Desierto de Sal"] = {
6601,
},
["Coche normal del Desierto de Sal"] = {
6602,
},
["Self Visual - Sleep Until Cancelled  (DND)"] = {
6606,
},
["Latigazo"] = {
6607,
25852,
},
["Arma soltada"] = {
6608,
23365,
25057,
25655,
},
["Ira"] = {
16789,
1231242,
},
["Invocar bebé Musgondo"] = {
6629,
},
["Sigilo por fases"] = {
6634,
6718,
},
["Veneno trampa"] = {
6645,
},
["Forzar objetivo: reverencia"] = {
6655,
},
["Invocar mensajero serpiente"] = {
6657,
},
["Arnés barbárico"] = {
6661,
},
["Instinto de supervivencia"] = {
6664,
6666,
6669,
},
["Crear pergamino"] = {
6671,
},
["Contagio tóxico"] = {
6672,
},
["Llamada de enjambre silítido"] = {
6677,
},
["Inmunidad: enfermedad"] = {
6681,
},
["Toga de zahorí inferior"] = {
6690,
},
["Portal dimensional"] = {
6700,
},
["Encontrar camino"] = {
6711,
19559,
},
["Prueba de fe"] = {
6714,
6716,
},
["[PH] Teleport to Theramore"] = {
6719,
},
["Luz de Elune"] = {
1259799,
},
["Silencio"] = {
1224125,
},
["Golpe craneal"] = {
6730,
11650,
25788,
},
["Identificar linaje"] = {
6741,
},
["Ansia de sangre"] = {
1245940,
1325968,
},
["Test combo"] = {
6747,
},
["Finalizando Test"] = {
6748,
},
["Gran flagelo"] = {
6749,
},
["Gran flagelo Pasivo"] = {
6750,
},
["Proc de Veneno débil"] = {
6752,
},
["¡Zas!"] = {
6754,
},
["Contar un chiste"] = {
6755,
},
["Create House (TEST)"] = {
6757,
},
["Efecto de fiebre de fiesta"] = {
6759,
},
["Prueba de conocimiento"] = {
6766,
},
["Magullar"] = {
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
["Pelaje de Piel de Cardo"] = {
6813,
},
["Fuerza corrupta"] = {
6816,
},
["Agilidad corrupta"] = {
6817,
},
["Intelecto corrupto"] = {
6818,
},
["Aguante corrupto"] = {
6819,
23244,
},
["Agilidad corrupta Pasivo"] = {
6820,
},
["Fuerza corrupta Pasivo"] = {
6821,
},
["Aguante corrupto Pasivo"] = {
6822,
23245,
},
["Intelecto corrupto Pasivo"] = {
6823,
},
["Self Visual - Stun 10s (DND)"] = {
6844,
},
["Fuerza de piedra"] = {
6864,
},
["Crear tubérculo"] = {
6900,
},
["Droga de Krazek"] = {
6903,
},
["Invocar pesadilla ilusoria"] = {
6905,
},
["Fuerza de la Naturaleza"] = {
1281765,
1281782,
1319550,
},
["Ocultar"] = {
6920,
},
["Carga de cuernosombrío"] = {
6921,
},
["Proc de Bramido de entereza"] = {
6923,
},
["Eliminar polimorfia"] = {
6924,
},
["Ofrendas de los Xavian"] = {
6925,
},
["Tajo de acechasombras"] = {
6927,
462586,
},
["Nalpak (TEST)"] = {
6954,
},
["Cámara gnómica para vehículo"] = {
6955,
},
["Parasitar sangre"] = {
11015,
11898,
22644,
437715,
},
["Proc de Derribo"] = {
6961,
7095,
},
["Mascota invocada"] = {
6962,
},
["Embelesar bestia"] = {
6973,
},
["Golpe con amago"] = {
6995,
},
["Disparo explosivo"] = {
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
["Forma de piedra"] = {
7020,
20594,
},
["Cámara goblin para vehículo"] = {
7022,
},
["Charm+ (TEST)"] = {
7033,
},
["Ánimo al corredor goblin"] = {
7035,
},
["Ánimo al corredor gnomo"] = {
7036,
},
["Invocar espíritu encantado"] = {
7067,
},
["Invocar esbirro de Tervosh"] = {
7076,
},
["Teletransporte sencillo"] = {
7077,
7141,
12980,
},
["Grupo de teletransporte sencillo"] = {
7078,
7143,
},
["Otro de teletransporte sencillo"] = {
7079,
},
["Enjaular"] = {
16045,
16068,
},
["Canalización de jabaespines"] = {
7083,
},
["Dañar vehículo"] = {
7084,
},
["Intimidación"] = {
24394,
1324494,
},
["Escabullirse"] = {
7104,
7939,
8218,
11013,
22766,
1256991,
},
["Disparo falso"] = {
7105,
8682,
},
["Transfusión de sangre"] = {
28470,
},
["Jubón de cuero cosido a mano"] = {
7126,
},
["Ilusión Pasivo"] = {
7131,
},
["Invocar delusiones lupinas"] = {
7132,
},
["Pantalones de cuero oscuro"] = {
7135,
},
["Carga de las Sombras"] = {
7137,
},
["Exponer debilidad"] = {
409504,
409507,
409959,
},
["Somnolencia pétrea"] = {
7144,
},
["Barrido profundo"] = {
7145,
},
["Pantalones de guardián"] = {
7147,
439114,
439115,
},
["Sobrehombros barbáricos"] = {
7151,
},
["EspecialCriatura"] = {
7155,
},
["Guantes de guardián"] = {
7156,
},
["Jarabe de respiración acuática"] = {
7179,
},
["Poción de sanación superior"] = {
7182,
},
["Control perdido"] = {
7184,
},
["Espuelas de mitril"] = {
7215,
},
["Punta de escudo de hierro"] = {
9784,
},
["Contrapeso para arma"] = {
7217,
},
["Brazales de escamas doradas"] = {
7223,
},
["A PUNTO DE APARECER"] = {
7265,
},
["Duelo"] = {
7266,
},
["Humillación"] = {
7267,
},
["Nube de polvo"] = {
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
["Recolectar enjambre"] = {
7277,
},
["Invocar cosechaenjambres"] = {
7278,
},
["Encoger"] = {
7289,
8066,
10096,
11892,
13010,
15802,
24054,
},
["Succión de alma"] = {
17804,
403863,
1270576,
},
["Forma de zombi"] = {
7293,
},
["Parada gastronómica"] = {
7336,
7337,
7338,
7339,
},
["Gnomótico"] = {
7340,
},
["Trol"] = {
7341,
},
["Tajo profundo"] = {
7342,
11837,
25814,
},
["Recombobular"] = {
7344,
},
["Fuego acogedor"] = {
7353,
7358,
1232234,
},
["Atascado"] = {
7355,
},
["Llamada al guardia"] = {
7356,
},
["Hoguera brillante"] = {
7359,
7361,
25085,
},
["Encender antorcha"] = {
462387,
},
["Actitud defensiva pasiva"] = {
7376,
},
["Actitud rabiosa pasiva"] = {
7381,
},
["Abrumar"] = {
7384,
7887,
11584,
11585,
14895,
17198,
24407,
1282733,
},
["Hender armadura"] = {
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
["Buscar hermano"] = {
7392,
},
["Tajo circular"] = {
7394,
},
["Nacimiento"] = {
7398,
20480,
26047,
26262,
26586,
1265981,
},
["Gran maza de cobre pesada"] = {
7408,
},
["Encantamiento"] = {
7411,
7412,
7413,
13920,
1240946,
1240957,
1240968,
1240981,
},
["Aprendiz de encantamiento"] = {
7414,
},
["Oficial de encantamiento"] = {
7415,
},
["Encantamiento experto"] = {
7416,
},
["Aguante menor"] = {
7419,
7455,
},
["Vara rúnica de cobre"] = {
7421,
},
["Amortiguación menor"] = {
7423,
7445,
},
["Desvío menor"] = {
7427,
},
["Llave de tuerca arcoluz"] = {
7430,
},
["Matanza de bestias menor"] = {
7433,
},
["Imbuir arma: Destripadora de bestias"] = {
7434,
},
["Romper cosa"] = {
7437,
},
["Resistencia menor"] = {
7438,
7452,
},
["Imbuir capa: resistencia menor"] = {
7439,
},
["Intelecto menor"] = {
7442,
7792,
},
["Amortiguación inferior"] = {
7446,
7447,
},
["Imbuir pechera: amortiguación inferior"] = {
7448,
},
["Espíritu menor"] = {
7450,
7456,
},
["Fuerza aumentada 01"] = {
7464,
},
["Fuerza aumentada 02"] = {
7465,
},
["Fuerza aumentada 03"] = {
7466,
},
["Intelecto aumentado 01"] = {
7468,
},
["Intelecto aumentado 02"] = {
7469,
},
["Intelecto aumentado 03"] = {
7470,
},
["Agilidad aumentada 01"] = {
7471,
},
["Agilidad aumentada 02"] = {
7472,
},
["Agilidad aumentada 03"] = {
7473,
},
["Espíritu aumentado 01"] = {
7474,
},
["Espíritu aumentado 02"] = {
7475,
},
["Espíritu aumentado 03"] = {
7476,
},
["Aguante aumentado 01"] = {
7477,
},
["Aguante aumentado 02"] = {
7478,
},
["Aguante aumentado 03"] = {
7479,
},
["daño"] = {
7482,
},
["Agilidad aumentada 04"] = {
7490,
},
["Agilidad aumentada 05"] = {
7491,
},
["Agilidad aumentada 06"] = {
7492,
},
["Agilidad aumentada 07"] = {
7493,
},
["Intelecto aumentado 04"] = {
7494,
},
["Intelecto aumentado 05"] = {
7495,
},
["Intelecto aumentado 06"] = {
7496,
},
["Intelecto aumentado 07"] = {
7497,
},
["Espíritu aumentado 04"] = {
7498,
},
["Espíritu aumentado 06"] = {
7500,
},
["Espíritu aumentado 07"] = {
7501,
},
["Aguante aumentado 04"] = {
7502,
},
["Aguante aumentado 05"] = {
7503,
},
["Aguante aumentado 06"] = {
7504,
},
["Aguante aumentado 07"] = {
7505,
},
["Fuerza aumentada 04"] = {
7506,
},
["Fuerza aumentada 05"] = {
7507,
},
["Fuerza aumentada 06"] = {
7508,
},
["Fuerza aumentada 07"] = {
7509,
},
["Defensa aumentada"] = {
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
["Espadas 1M aumentadas"] = {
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
["Espadas 2M aumentadas"] = {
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
["Mazas 1M aumentadas"] = {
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
["Dagas aumentadas"] = {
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
["Arcos aumentados"] = {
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
["Armas de fuego aumentadas"] = {
7536,
7579,
7580,
7581,
7582,
7583,
7584,
27743,
},
["Hachas 1M aumentadas"] = {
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
["Hachas 2M aumentadas"] = {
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
["Mazas 2M aumentadas"] = {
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
["Daño aumentado: bestias 02"] = {
7590,
},
["Daño aumentado: bestias 04"] = {
7591,
},
["Daño aumentado: bestias 06"] = {
7592,
},
["Daño aumentado: bestias 08"] = {
7593,
},
["Daño aumentado: bestias 10"] = {
7594,
},
["Daño aumentado: bestias 12"] = {
7595,
},
["Daño aumentado: bestias 14"] = {
7596,
},
["Golpe crítico aumentado 1"] = {
7597,
9132,
},
["Golpe crítico aumentado 2"] = {
7598,
},
["Golpe crítico aumentado 3"] = {
7599,
},
["Golpe crítico aumentado 4"] = {
7600,
},
["Pesca"] = {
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
["Toga de lino marrón"] = {
7623,
},
["Toga de lino blanca"] = {
7624,
},
["Explotar"] = {
7670,
},
["Transformación"] = {
1283295,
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
1304773,
},
["Gema abisal"] = {
7673,
},
["Aumentar sanación 2"] = {
7675,
},
["Aumentar sanación 4"] = {
7676,
},
["Aumentar sanación 7"] = {
7677,
},
["Aumentar sanación 9"] = {
7678,
},
["Aumentar sanación 11"] = {
7679,
},
["Aumentar sanación 13"] = {
7680,
},
["Aumentar sanación 15"] = {
7681,
},
["Aumentar daño por Fuego 1"] = {
7683,
},
["Aumentar daño por Fuego 3"] = {
7684,
},
["Aumentar daño por Fuego 4"] = {
7685,
},
["Aumentar daño por Fuego 6"] = {
7686,
},
["Aumentar daño por Fuego 7"] = {
7687,
},
["Aumentar daño por Fuego 9"] = {
7688,
},
["Aumentar daño por Fuego 10"] = {
7689,
},
["Aumentar daño por Naturaleza 1"] = {
7690,
},
["Aumentar daño por Naturaleza 3"] = {
7691,
},
["Aumentar daño por Naturaleza 4"] = {
7692,
},
["Aumentar daño por Naturaleza 6"] = {
7693,
},
["Aumentar daño por Naturaleza 7"] = {
7694,
},
["Aumentar daño por Naturaleza 9"] = {
7695,
},
["Aumentar daño por Naturaleza 10"] = {
7696,
},
["Aumentar daño por Escarcha 1"] = {
7697,
},
["Aumentar daño por Escarcha 3"] = {
7698,
},
["Aumentar daño por Escarcha 4"] = {
7699,
},
["Aumentar daño por Escarcha 6"] = {
7700,
},
["Aumentar daño por Escarcha 7"] = {
7701,
},
["Aumentar daño por Escarcha 9"] = {
7702,
},
["Aumentar daño por Escarcha 10"] = {
7703,
},
["Aumentar daño de las Sombras 1"] = {
7704,
},
["Aumentar daño de las Sombras 3"] = {
7705,
},
["Aumentar daño de las Sombras 4"] = {
7706,
},
["Aumentar daño de las Sombras 6"] = {
7707,
},
["Aumentar daño de las Sombras 7"] = {
7708,
},
["Aumentar daño de las Sombras 10"] = {
7709,
},
["Aumentar daño de las Sombras 9"] = {
7710,
},
["Efecto de Ritual de invocación"] = {
7720,
},
["Añadir daño por Fuego: arma 06"] = {
7722,
},
["Añadir daño por Fuego: arma 08"] = {
7723,
},
["Añadir daño por Fuego: arma 10"] = {
7724,
},
["Añadir daño por Fuego: arma 12"] = {
7725,
},
["Añadir daño por Fuego: arma 14"] = {
7726,
},
["Aprendiz de pesca"] = {
7733,
},
["Oficial pescador"] = {
7734,
},
["Experto pescador"] = {
7736,
},
["Cañas de pescar"] = {
7738,
},
["Demonio invocado"] = {
7741,
},
["Estado visual de Escarcha"] = {
7742,
},
["Inmunidad: Sombras"] = {
7743,
},
["Voluntad de los Renegados"] = {
7744,
},
["Aguante inferior"] = {
7747,
13369,
},
["Invocar efigie de Gunther"] = {
7762,
},
["Enseñar Invocar diablillo"] = {
7763,
},
["Proyección"] = {
7765,
},
["Sabiduría inferior"] = {
7768,
},
["Imbuir brazales: sabiduría menor VIEJO"] = {
7769,
},
["Agilidad menor"] = {
7778,
},
["Fuerza menor"] = {
7780,
},
["Destripadora de bestias"] = {
7784,
},
["Vara rúnica de plata"] = {
7795,
},
["Filollamas"] = {
7829,
7874,
7875,
},
["Latigazo doloroso"] = {
7876,
7877,
7878,
11781,
11782,
11783,
},
["Botas de bronce férreas"] = {
7817,
},
["Vara de plata"] = {
7818,
},
["Habilidad en pesca +5"] = {
7823,
},
["Habilidad en herrería +10"] = {
7824,
},
["Habilidad en pesca +15"] = {
7825,
},
["Habilidad en pesca +20"] = {
7826,
},
["Aceite de bocanegra"] = {
7836,
},
["Aceite de Fuego"] = {
7837,
},
["Poción de velocidad de nado"] = {
7841,
},
["Bonificación de daño de Fuego"] = {
7843,
},
["Elixir de poder de fuego"] = {
7845,
},
["Espíritu inferior"] = {
7847,
7851,
1248237,
},
["Amortiguación"] = {
7848,
7849,
},
["Aguante"] = {
7850,
13370,
},
["Resistencia inferior: Fuego"] = {
7852,
},
["Imbuir pechera: espíritu inferior"] = {
7853,
},
["Imbuir pechera: amortiguación"] = {
7855,
},
["Imbuir capa: protección inferior"] = {
7865,
},
["Invocar oso domesticado"] = {
7903,
},
["Invocar pájaro domesticado"] = {
7904,
},
["Invocar jabalí domesticado"] = {
7905,
},
["Invocar felino domesticado"] = {
7906,
},
["Invocar cangrejo domesticado"] = {
7907,
},
["Invocar crocolisco domesticado"] = {
7908,
},
["Invocar gorila domesticado"] = {
7909,
},
["Invocar raptor domesticado"] = {
7910,
},
["Invocar escórpido domesticado"] = {
7911,
},
["Invocar araña domesticada"] = {
7912,
},
["Invocar zancaalta domesticado"] = {
7913,
},
["Invocar tortuga domesticada"] = {
7915,
},
["Invocar zhebra domesticada"] = {
7916,
},
["Disparar arma de fuego"] = {
7918,
},
["Disparar ballesta"] = {
7919,
},
["Bebida inteligente de Mebok"] = {
7920,
},
["Carga aturdidora"] = {
7922,
411688,
},
["Estado visual de vuelo"] = {
7923,
},
["Experto en primeros auxilios"] = {
7925,
},
["Venda de seda"] = {
7928,
},
["Contraveneno"] = {
7934,
},
["Mordedura fatal"] = {
7938,
1283327,
16495,
20539,
1295065,
},
["Inmunidad: Escarcha"] = {
7940,
},
["Inmunidad: Naturaleza"] = {
7941,
},
["Inmunidad: Fuego"] = {
7942,
},
["Ectoplasma en desarrollo (rojo)"] = {
7943,
},
["Ectoplasma en desarrollo (azul)"] = {
7944,
},
["Ectoplasma en desarrollo (verde)"] = {
7945,
},
["Ectoplasma en desarrollo (negro)"] = {
7946,
},
["Pausa"] = {
7950,
},
["Pisotón de Azrethoc"] = {
7961,
},
["Romper cosa grande"] = {
7962,
},
["Bomba de humo"] = {
7964,
8817,
422603,
},
["Forma de serpiente de Cobrahn"] = {
7965,
},
["Invocar ectoplasma en desarrollo"] = {
7968,
},
["Invocar ectoplasma pesadilla"] = {
7969,
},
["Invocar arrastrado descarriado"] = {
7970,
},
["Invocar colminferno descarriado"] = {
7971,
},
["Invocar venala descarriada"] = {
7972,
},
["Invocar víbora descarriada"] = {
7973,
},
["Vuelo de Azrethoc"] = {
7974,
},
["Invocar robot de grupo"] = {
7975,
},
["Invocar robot de grupo - efecto de invocación"] = {
7976,
},
["Mensaje de robot de grupo - BAILAR"] = {
7977,
},
["Veneno ralentizante"] = {
8601,
},
["Invocar aliado Antárbol"] = {
7993,
},
["Arma Lengua de Fuego"] = {
8032,
436519,
},
["Choque de tierra"] = {
408693,
1219379,
},
["Choque de relámpagos"] = {
8061,
10593,
10594,
},
["Vigorizar"] = {
28816,
28817,
},
["¡Fiesta de grupo!"] = {
8067,
},
["Tótem Piel de piedra"] = {
8073,
},
["Habilidad en pesca +25"] = {
8082,
},
["Habilidad en pesca +50"] = {
8083,
},
["Habilidad en pesca +75"] = {
8084,
},
["Habilidad en pesca +100"] = {
8085,
},
["Atraepeces acuadinámico"] = {
9271,
},
["Espíritu"] = {
13368,
23797,
},
["Vides enredadoras"] = {
8142,
22924,
},
["Tótem de tremor"] = {
78156,
},
["Superinvisibilidad"] = {
8149,
24235,
26222,
},
["Ataque por sorpresa"] = {
8151,
},
["Forma de búho"] = {
8153,
},
["Tótem de limpieza de enfermedades"] = {
8173,
},
["Mirada de sapta"] = {
9735,
},
["Invisibilidad de espíritu elemental"] = {
8203,
},
["Cachorros de la sabana"] = {
8210,
},
["Agrandar"] = {
8365,
16366,
25462,
},
["Lanzamiento de hechizo rápido"] = {
8215,
},
["Búho de compañía"] = {
8217,
},
["Delirio"] = {
8219,
8220,
},
["Yaaarrrr"] = {
8221,
8222,
},
["¡Oh, oh!"] = {
8223,
},
["Cobardía"] = {
8224,
15709,
},
["Muerte falsa"] = {
8226,
},
["Tótem Lengua de Fuego"] = {
79431,
},
["Arma Viento Furioso"] = {
16363,
439440,
439441,
},
["Embate con escudo"] = {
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
["Mella profunda"] = {
8255,
},
["Tromba giratoria"] = {
8259,
11410,
},
["Tótem de protección elemental"] = {
8262,
},
["Aura de tótem Protección elemental"] = {
8263,
},
["Invocar estruendor de tierra"] = {
8270,
},
["Invocar aullavientos"] = {
8271,
},
["Bonus por esquivar"] = {
8273,
},
["Invocar jabaguerrero domesticado"] = {
8274,
},
["Invocar hiena domesticada"] = {
8276,
},
["Detección de invisibilidad"] = {
8278,
9436,
},
["Detección de sigilo"] = {
8279,
469789,
},
["Ráfaga sónica"] = {
8281,
23918,
468012,
},
["Desenfreno"] = {
8285,
25744,
426940,
427070,
},
["Invocar espíritu de jabalí"] = {
8286,
},
["daño2"] = {
8295,
},
["Fundición de cobre en masa OLD"] = {
8296,
},
["Piel de roca"] = {
8314,
},
["Ilusión permanente Señor del Terror"] = {
8321,
},
["Fantasma"] = {
8326,
9036,
20584,
1222773,
1278162,
},
["Cerradura de prácticas"] = {
8334,
},
["Fallo de movilidad"] = {
8346,
},
["Bloquear objetivo"] = {
8347,
},
["Nova de Fuego"] = {
408339,
409938,
},
["Ajustar actitud"] = {
8352,
},
["Calmar hostilidad"] = {
8353,
},
["Incitar hostilidad"] = {
8354,
},
["Aprovechar debilidad"] = {
8355,
24016,
470537,
},
["Dejado a muerte"] = {
8359,
8555,
},
["Invocar guardián de agua"] = {
8372,
},
["Mana Shield (PT)"] = {
8373,
},
["Machaque arqueado"] = {
8374,
16169,
28168,
},
["Tótem Pillaterra"] = {
8376,
8378,
},
["Pillaterra"] = {
8377,
1269433,
},
["Atacando"] = {
8386,
},
["Hipercobarde"] = {
8392,
},
["Invocar zancaalta de ébano"] = {
8396,
},
["Relámpago bifurcado"] = {
407767,
407771,
},
["Vestido sencillo"] = {
8465,
},
["Vestido de lana blanco"] = {
8467,
},
["Camisa de espadachín blanca"] = {
8483,
},
["Camisa de espadachín roja"] = {
8489,
},
["Tótem Viento Furioso"] = {
8516,
10608,
10610,
78159,
},
["Brebaje de Cebadiz"] = {
8553,
},
["Beber brebaje de Cebadiz"] = {
8554,
},
["Símbolo de la vida"] = {
1272441,
},
["Invocar cachorro acechalunas"] = {
8594,
},
["Venganza"] = {
16909,
20049,
20050,
426195,
426469,
1231201,
},
["Muerte de piel de cardo"] = {
8603,
},
["Receta: huevo a las finas hierbas"] = {
8605,
},
["Invocar a Ciclonio"] = {
8606,
},
["Cyclone Visual Spawn (DND)"] = {
8609,
},
["Desuello"] = {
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
["Aprendiz de desuello"] = {
8615,
},
["Oficial de desuello"] = {
8619,
},
["Desuello experto"] = {
8620,
},
["Backstab (TEST)"] = {
8627,
},
["Enviar a combatiente exaltado"] = {
8645,
},
["Patada mordedora"] = {
8646,
15618,
24671,
27620,
},
["Exponer armadura"] = {
8647,
8648,
8649,
8650,
8651,
8652,
11197,
11198,
},
["Converso espectador fraile"] = {
8654,
},
["Muerte Zarparrío"] = {
8655,
},
["Invocar reptador"] = {
8656,
},
["El contendiente está atontado"] = {
8672,
},
["Ganar arma torbellino"] = {
8673,
},
["Canalización de brujo"] = {
8675,
},
["Emboscada"] = {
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
["Veneno instantáneo"] = {
8681,
11345,
11346,
},
["Veneno instantáneo II"] = {
8687,
},
["Veneno instantáneo III"] = {
8691,
},
["Piedra de hogar"] = {
1303762,
},
["Veneno de aturdimiento mental II"] = {
8694,
},
["Aullido aterrorizador"] = {
8715,
},
["Flagelo bajo"] = {
8716,
},
["Canalización brazanegra"] = {
8734,
},
["Teletransporte a Brazanegra"] = {
8735,
},
["Malla"] = {
8737,
},
["Pantalones de seda azur"] = {
8758,
},
["Caperuza de seda azur"] = {
8760,
},
["Cinta de seda"] = {
8762,
},
["Jubón terráneo"] = {
8764,
439100,
439101,
},
["Cinturón de seda azur"] = {
8766,
},
["Hebilla de hierro"] = {
8768,
},
["Toga de poder"] = {
8770,
},
["Cinturón de seda carmesí"] = {
8772,
439098,
439099,
},
["Sobrehombros de seda verdes"] = {
8774,
},
["Cinturón de lino"] = {
8776,
},
["Jubón de seda carmesí"] = {
8791,
},
["Bombachos de seda carmesíes"] = {
8799,
},
["Guantes de seda carmesíes"] = {
8804,
},
["Invocar esclavo mental de Kurzen"] = {
8813,
},
["Invocar panteras"] = {
8816,
},
["Guarda de Zanzil"] = {
8832,
},
["Tótem Gracia del aire"] = {
10628,
},
["Tibia curva"] = {
8854,
8855,
},
["Invocar habitante del pantano"] = {
8857,
},
["Ilusión permanente guardia vil"] = {
8872,
},
["Stealth (TEST)"] = {
8874,
},
["Echoes of Lordaeron UNUSED"] = {
8878,
},
["Daga de cobre"] = {
8880,
8881,
},
["Fallo en las botas cohete"] = {
13158,
},
["Muerte de Stromgarde"] = {
8894,
},
["Destruir botas cohete"] = {
8897,
},
["Bomba de gas"] = {
8901,
8902,
},
["Escudo profano"] = {
8909,
},
["Forjar Puño de Verigan"] = {
8912,
},
["Eliminar escudo profano"] = {
8916,
},
["Fuego lunar"] = {
8922,
},
["Recrecimiento"] = {
28744,
1306482,
},
["Invocar elemental de fuego"] = {
8985,
448323,
1317170,
},
["Invocar fantasma ilusorio"] = {
8986,
},
["Abalanzarse"] = {
9005,
9823,
9827,
1229228,
1258520,
1264548,
},
["Abalanzarse al desgarre"] = {
9007,
9824,
9826,
},
["Crear arca de contención llena"] = {
9010,
},
["Atraer aparición de falla"] = {
9012,
},
["Autoaturdimiento - 30 segundos"] = {
9032,
},
["Efecto de cambio de forma"] = {
9033,
},
["Maleficio de debilidad"] = {
19325,
459710,
},
["Zarza electrificada"] = {
9056,
},
["Capa de cuero cosida a mano"] = {
9058,
},
["Brazales de cuero cosidos a mano"] = {
9059,
},
["Carcaj de cuero ligero"] = {
9060,
},
["Faltriquera de munición de cuero pequeña"] = {
9062,
},
["Brazales de cuero ligero"] = {
9065,
},
["Pantalones de cuero ligero"] = {
9068,
},
["Guantes de cuero livianos"] = {
9074,
},
["Cuero"] = {
9077,
},
["Paño"] = {
9078,
},
["Crear falla"] = {
9079,
},
["Salva de descarga de las Sombras"] = {
403628,
403871,
},
["Yelmo de piedra mágico"] = {
9084,
463002,
466328,
},
["Manifestación de aparición de falla"] = {
9096,
},
["Invocar demonio del orbe"] = {
9097,
},
["Agilidad aumentada 08"] = {
9098,
},
["Agilidad aumentada 09"] = {
9099,
},
["Agilidad aumentada 10"] = {
9100,
},
["Agilidad aumentada 11"] = {
9101,
},
["Agilidad aumentada 12"] = {
9102,
},
["Fuerza aumentada 08"] = {
9103,
},
["Intelecto aumentado 08"] = {
9104,
},
["Intelecto aumentado 09"] = {
9105,
},
["Intelecto aumentado 10"] = {
9106,
},
["Intelecto aumentado 11"] = {
9107,
},
["Intelecto aumentado 12"] = {
9108,
},
["Espíritu aumentado 08"] = {
9109,
},
["Espíritu aumentado 09"] = {
9110,
},
["Espíritu aumentado 10"] = {
9111,
1258496,
1324312,
},
["Espíritu aumentado 11"] = {
9112,
},
["Espíritu aumentado 12"] = {
9113,
},
["Aguante aumentado 08"] = {
9114,
},
["Aguante aumentado 09"] = {
9115,
},
["Escudo"] = {
9116,
},
["Aguante aumentado 10"] = {
9117,
1324674,
},
["Aguante aumentado 11"] = {
9118,
},
["Aguante aumentado 12"] = {
9119,
},
["Fuerza aumentada 09"] = {
9120,
},
["Fuerza aumentada 10"] = {
9121,
},
["Fuerza aumentada 11"] = {
9122,
},
["Fuerza aumentada 12"] = {
9123,
},
["Rodela"] = {
9124,
},
["Transformación: campesino con madera"] = {
9127,
},
["Elegir poderes aleatorios"] = {
9135,
26553,
},
["Poder de ataque 02"] = {
9136,
},
["Poder de ataque 04"] = {
9137,
},
["Poder de ataque 06"] = {
9138,
},
["Poder de ataque 08"] = {
9139,
},
["Poder de ataque 10"] = {
9140,
},
["Poder de ataque 12"] = {
9141,
},
["Poder de ataque 14"] = {
9142,
},
["Muerte Aplastacresta"] = {
9144,
},
["Guantes de flechero"] = {
9145,
},
["Crear orbe de mago"] = {
9156,
},
["Crear toga de mago"] = {
9157,
},
["Guardián Anubisath"] = {
9173,
},
["Helado de fresa de Tigule"] = {
9177,
},
["Congelación cerebral"] = {
401725,
},
["Carcaj pesado"] = {
9193,
},
["Faltriquera para munición de cuero pesado"] = {
9194,
},
["Armadura de cuero oscurecido"] = {
9196,
},
["Capa de cuero de Escarcha"] = {
9198,
},
["Crear sapta"] = {
1287900,
},
["Brazales oscurecidos"] = {
9201,
},
["Odio a cero"] = {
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
["Cinturón oscurecido"] = {
9206,
},
["Resurrección Escarlata"] = {
9232,
},
["Resucitado Escarlata"] = {
9235,
},
["Agilidad aumentada 13"] = {
9258,
},
["Agilidad aumentada 14"] = {
9259,
},
["Intelecto aumentado 13"] = {
9260,
},
["Intelecto aumentado 14"] = {
9261,
},
["Espíritu aumentado 13"] = {
9262,
},
["Espíritu aumentado 14"] = {
9263,
},
["Aguante aumentado 13"] = {
9264,
},
["Aguante aumentado 14"] = {
9265,
},
["Fuerza aumentada 13"] = {
9266,
},
["Fuerza aumentada 14"] = {
9267,
},
["Teletransporte a Darnassus: Evento"] = {
9268,
},
["Aumentar daño por Fuego 16"] = {
9294,
},
["Aumentar daño por Fuego 17"] = {
9295,
},
["Aumentar daño por Fuego 19"] = {
9296,
},
["Aumentar daño por Fuego 20"] = {
9297,
},
["Aumentar daño por Fuego 21"] = {
9298,
},
["Aumentar sanación 24"] = {
9314,
23796,
},
["Aumentar sanación 26"] = {
9315,
},
["Aumentar sanación 29"] = {
9316,
},
["Aumentar sanación 31"] = {
9317,
},
["Aumentar sanación 33"] = {
9318,
},
["Poder de ataque 16"] = {
9329,
},
["Poder de ataque 18"] = {
9330,
},
["Poder de ataque 20"] = {
9331,
},
["Poder de ataque 22"] = {
9332,
},
["Poder de ataque 48"] = {
9333,
},
["Poder de ataque 26"] = {
9334,
},
["Poder de ataque 28"] = {
9335,
},
["Poder de ataque 30"] = {
9336,
},
["Golpe mortal"] = {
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
["Aumentar daño por Naturaleza 16"] = {
9357,
},
["Aumentar daño por Naturaleza 17"] = {
9358,
},
["Aumentar daño por Naturaleza 19"] = {
9359,
},
["Aumentar daño por Naturaleza 20"] = {
9360,
1248647,
},
["Aumentar daño por Naturaleza 21"] = {
9361,
},
["Oso entra en Auberdine"] = {
9372,
},
["Aumentar daño con hechizos 1"] = {
9392,
},
["Aumentar daño con hechizos 2"] = {
9393,
},
["Aumentar daño con hechizos 4"] = {
9394,
},
["Aumentar daño con hechizos 5"] = {
9395,
},
["Aumentar daño con hechizos 6"] = {
9396,
},
["Aumentar daño con hechizos 7"] = {
9397,
},
["Aumentar daño con hechizos 8"] = {
9398,
},
["Aumentar daño por Fuego 11"] = {
9399,
},
["Aumentar daño por Fuego 13"] = {
9400,
},
["Aumentar daño por Fuego 14"] = {
9401,
},
["Aumentar daño por Escarcha 11"] = {
9402,
},
["Aumentar daño por Escarcha 13"] = {
9403,
},
["Aumentar daño por Escarcha 14"] = {
9404,
},
["Golpe crítico aumentado 5"] = {
9405,
},
["Aumentar sanación 18"] = {
9406,
446470,
},
["Aumentar sanación 20"] = {
9407,
},
["Aumentar sanación 22"] = {
9408,
},
["Aumentar daño por Naturaleza 11"] = {
9409,
},
["Aumentar daño por Naturaleza 13"] = {
9410,
},
["Aumentar daño por Naturaleza 14"] = {
9411,
1293071,
},
["Aumentar daño de las Sombras 11"] = {
9412,
},
["Aumentar daño de las Sombras 13"] = {
9413,
},
["Aumentar daño de las Sombras 14"] = {
9414,
},
["Aumentar daño con hechizos 9"] = {
9415,
},
["Aumentar daño con hechizos 11"] = {
9416,
},
["Aumentar daño con hechizos 12"] = {
9417,
},
["Oso capturado en trampa"] = {
9439,
},
["Fe implacable"] = {
9453,
},
["La sanación de Tharnariun"] = {
9457,
},
["Nube de humo"] = {
9458,
},
["Invocar moco del pantano"] = {
9461,
},
["Hongos Ancalodo"] = {
9462,
9463,
},
["Invis colocando trampa para osos"] = {
9478,
},
["Roca"] = {
9483,
19701,
21071,
21832,
23391,
23392,
26616,
462871,
},
["Encierro"] = {
9576,
},
["Sigilo 1"] = {
9590,
},
["Pulverizador de tinta"] = {
9612,
},
["Invocar viajero de fallas"] = {
9615,
},
["Fantasma visual"] = {
9617,
22650,
28002,
},
["Filotormenta"] = {
9633,
433797,
433801,
1231546,
1307066,
1307067,
},
["Forma de oso temible"] = {
9634,
1289137,
},
["Invocar espíritu del pantano"] = {
9636,
},
["Invocar estruendor Gelkis"] = {
9653,
},
["Inquina de Arantir"] = {
9733,
},
["Engaño de Arantir"] = {
9736,
9740,
},
["Efecto de inquina de Arantir"] = {
9737,
},
["Aparición de falla que se vuelve invisible"] = {
9738,
},
["Ira de Arantir"] = {
9741,
},
["Delete Me"] = {
9743,
},
["Traducción de Jarkal"] = {
9744,
},
["Armadura aumentada 10"] = {
9760,
},
["Armadura aumentada 20"] = {
9761,
},
["Armadura aumentada 30"] = {
9762,
},
["Armadura aumentada 40"] = {
9763,
},
["Armadura aumentada 50"] = {
9764,
},
["Armadura aumentada 60"] = {
9765,
},
["Armadura aumentada 70"] = {
9766,
},
["Armadura aumentada 80"] = {
9767,
},
["Armadura aumentada 90"] = {
9768,
},
["Torre Defias I"] = {
9772,
},
["Punta de escudo de mitril"] = {
9782,
},
["Artesano herrero"] = {
9786,
},
["Forjador de armas"] = {
9787,
},
["Forjador de armaduras"] = {
9788,
},
["Forjador de armas artesano"] = {
9789,
},
["Forjador de armaduras artesano"] = {
9790,
},
["Reparación de collar de Talvash"] = {
9795,
},
["Añublo"] = {
10011,
},
["Ojo por ojo"] = {
9799,
},
["Toque de Zanzil"] = {
9810,
},
["Reflejo"] = {
9906,
17106,
22067,
27564,
},
["Coraza de acero"] = {
9916,
},
["Piedra de afilar sólida"] = {
9918,
},
["Piedra de pulir sólida"] = {
9920,
},
["Contrapeso sólido"] = {
9921,
},
["Sobrehombros de mitril pesado"] = {
9926,
},
["Guanteletes de mitril pesado"] = {
9928,
},
["Pantalones de placas de mitril"] = {
9931,
},
["Yelmo de placas de acero"] = {
9935,
},
["Reflejo de hechizos"] = {
9941,
9943,
10074,
11818,
21118,
23920,
},
["Conjuro de conjunto de herramientas de pícaro"] = {
9949,
},
["Guanteletes de veraplata"] = {
9954,
},
["Coraza de mitril pesado"] = {
9959,
},
["Almófar de mitril"] = {
9961,
},
["Botas de mitril pesado"] = {
9968,
},
["Coraza de veraplata"] = {
9974,
},
["Crear G.E.A.Q. "] = {
9977,
},
["Mandoble de cobre"] = {
9983,
},
["Martillo de guerra de bronce"] = {
9985,
},
["Espada magna de bronce"] = {
9986,
},
["Hacha de batalla de bronce"] = {
9987,
},
["Mareo"] = {
9992,
447544,
1297449,
},
["Hacha de mitril pesado"] = {
9993,
},
["Invocar a Polly Jr."] = {
9998,
},
["Diseño: hoja de mitril maligna"] = {
10000,
},
["Maza negra grande"] = {
10001,
},
["El Despedazador"] = {
10003,
},
["Hoja fantasma"] = {
10007,
},
["Campeón de veraplata"] = {
10015,
},
["100% bloquear"] = {
10021,
},
["Uber Sigilo"] = {
10032,
},
["Invocar fragmento de obsidiana"] = {
10061,
},
["Obsidiana astillada"] = {
10072,
},
["daño3"] = {
10073,
},
["Tormenta de arena"] = {
10092,
10134,
25160,
},
["Vientos violentos"] = {
10093,
25161,
},
["Tormentas de arena"] = {
10094,
10132,
},
["Fundir mitril"] = {
10097,
},
["Fundir veraplata"] = {
10098,
},
["Empujar"] = {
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
["Rastreo de humanoides"] = {
10236,
10237,
},
["Rastreo de demonios"] = {
10238,
10239,
},
["Rastreo de no-muertos"] = {
10240,
10246,
},
["Rastreo de dragones"] = {
10241,
10244,
},
["Rastreo de elementales"] = {
10242,
10245,
},
["Invocar zombis de Zul'Farrak"] = {
10247,
},
["Artesano de minería"] = {
10249,
},
["Despertar guardianes terráneos"] = {
10252,
},
["Despertar de enano pétreo visual"] = {
10254,
},
["Petrificado"] = {
10255,
},
["Despertar al Depositario de la cámara acorazada"] = {
10258,
},
["Despertar enano terráneo"] = {
10259,
},
["Self Visual - Sleep 90s (DND)"] = {
10263,
},
["Archaedas muere"] = {
10264,
},
["Cortar yugular"] = {
10265,
},
["Agujero pulmonar"] = {
10266,
},
["Diezmar"] = {
10268,
28375,
},
["Sentencia"] = {
10321,
},
["Agro del jefe de Uldaman"] = {
10340,
},
["Efecto de guardián"] = {
10342,
},
["Refuerzo para armadura grueso"] = {
10487,
},
["Ametralladora"] = {
10346,
15249,
25032,
},
["Archaedas Awaken Visual (DND)"] = {
10347,
},
["Puesta a punto"] = {
10348,
},
["Herida fatal"] = {
16411,
},
["Oleada de relámpagos"] = {
10387,
},
["Invocar exiliado centelleante"] = {
10388,
},
["Aparición de humo"] = {
10389,
},
["Fallo del portal"] = {
10390,
},
["Conjuro de aparición de Arugal"] = {
10418,
},
["En la falla"] = {
10454,
},
["Temblor menor"] = {
10455,
},
["Pellejo grueso curtido"] = {
10482,
},
["Guerrera Nochefugaz"] = {
10499,
},
["Cinta Nochefugaz"] = {
10507,
},
["Coraza de escamas de tortuga"] = {
10511,
439116,
439117,
},
["Brazales de escamas de tortuga"] = {
10518,
},
["Pantalones Nochefugaz"] = {
10548,
},
["Yelmo de escamas de tortuga"] = {
10552,
},
["Leotardos de escamas de tortuga"] = {
10556,
},
["Botas Nochefugaz"] = {
10558,
10559,
},
["Patrón: pantalones de gran vudú"] = {
10561,
},
["Patrón: Yelmo de escórpido resistente"] = {
10571,
},
["Aullido perforador"] = {
10576,
12323,
23600,
},
["Resistencia a la Naturaleza"] = {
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
["Destruir guardias terráneos"] = {
10604,
},
["Guanteletes de dragontina"] = {
10619,
},
["Guanteletes de escamas de dragón"] = {
10620,
},
["Yelmo cabeza de lobo"] = {
10621,
1310990,
},
["Guanteletes del mar"] = {
10630,
},
["Yelmo de fuego"] = {
10632,
},
["Coraza de plumas"] = {
10647,
10648,
},
["Coraza de dragontina"] = {
10650,
},
["Peletería dragontina"] = {
10656,
10657,
},
["Peletería elemental"] = {
10658,
10659,
},
["Peletería tribal"] = {
10660,
10661,
},
["Artesano de peletería"] = {
10663,
},
["Camino sobre el agua"] = {
10665,
},
["Guardias terráneos destruidos"] = {
10666,
},
["Ira de las Eras"] = {
10670,
},
["Espíritu de jabalí"] = {
10671,
},
["Golpe de Scorpok"] = {
10672,
},
["Invocar cacatúa"] = {
10681,
},
["Invocar gallina de pradera"] = {
10686,
},
["Invocar roca blanca Plymouth"] = {
10687,
},
["Rechazar"] = {
10689,
19813,
26027,
28405,
28438,
30056,
448717,
467548,
467551,
},
["Mente infalible"] = {
10690,
},
["Dominación espiritual"] = {
10691,
},
["Disenchant (PT)"] = {
10694,
},
["Invocar feegón"] = {
10700,
},
["Invocar rana flecha"] = {
10701,
},
["Invocar rana de la isla"] = {
10702,
},
["Invocar lechuza de las nieves"] = {
10708,
},
["Invocar conejo cola de algodón"] = {
10710,
},
["Invocar Serpiente albina"] = {
10713,
},
["Invocar culebra corredora"] = {
10715,
},
["Invocar Culebra de agua verde"] = {
10718,
},
["Invocar Serpiente rayada"] = {
10719,
},
["Invocar Culebra escarlata"] = {
10720,
},
["Invocar fuego fatuo élfico"] = {
10721,
},
["Caída de pluma"] = {
10729,
},
["Pacificar"] = {
10730,
},
["Despertar zombi de Zul'Farrak"] = {
10731,
},
["Supercarga"] = {
10732,
},
["Anuncio Zombi de Zul'Farrak"] = {
10747,
},
["Espíritu erguido"] = {
10767,
},
["Artesano de desuello"] = {
10769,
},
["Crear barril de Weegli"] = {
10770,
},
["Fragmentos estelares"] = {
19350,
459705,
},
["Invocar zancaalta marrón"] = {
10800,
},
["Invocar zancaalta gris"] = {
10801,
},
["Invocar zancaalta rosa"] = {
10802,
},
["Invocar zancaalta morado"] = {
10803,
},
["Invocar zancaalta tortuga"] = {
10804,
},
["Pedazo de grillete"] = {
10805,
10834,
10835,
10836,
},
["Baile de fantasma"] = {
10807,
},
["Deflagración de alma"] = {
10828,
},
["Reversión a caminaescarcha mecanizado"] = {
10829,
},
["Campo de reflejo"] = {
10831,
1303458,
1303459,
},
["Anulación en masa"] = {
10832,
},
["Explosión Arcana"] = {
401729,
},
["Venda de tejido mágico gruesa"] = {
10841,
},
[" Venda de tejido mágico gruesa"] = {
10843,
},
["Artesano de primeros auxilios"] = {
10847,
},
["Forma del Acechalunas (sin invis)"] = {
10849,
},
["Quitar arma"] = {
10851,
},
["Red de batalla"] = {
10852,
},
["Invocar chinche engañosa"] = {
10858,
},
["Crear vara divinomática"] = {
10859,
},
["Parche"] = {
10860,
},
["Cabalgar raptor"] = {
10861,
10863,
},
["Lágrima de Razelikh I"] = {
10864,
},
["Lágrima de Razelikh II"] = {
10866,
},
["Paliza general"] = {
10887,
},
["Adiestrador de caballos no-muerto"] = {
10906,
},
["Pilotaje de mecazancudo"] = {
10907,
10908,
},
["Montar caballo esquelético"] = {
10921,
},
["Gancho"] = {
10966,
18072,
22916,
26007,
403231,
403233,
403436,
438539,
438550,
445558,
466841,
467365,
1325975,
},
["Rugido resonante"] = {
10967,
},
["Rondar"] = {
11010,
17131,
},
["Vigía de piedra de Norgannon Pasivo"] = {
11011,
},
["Aparición de vigía de piedra de Norgannon"] = {
11012,
},
["Invocar sangrador Secacorteza"] = {
11018,
},
["Petrificar"] = {
11020,
22692,
436100,
},
["Invocar parásitos Hazzali"] = {
11023,
},
["Rechazar 500"] = {
11027,
},
["Ilusión permanente superiora Tyriona"] = {
11048,
},
["Ilusión permanente Tyrion"] = {
11067,
},
["Descarga de Escarcha mejorada"] = {
11070,
21229,
},
["Explosión de fuego mejorada"] = {
11078,
},
["Guarda de Zum'rah"] = {
11086,
1294254,
},
["Transformación de Theka"] = {
11089,
},
["Resguardo contra el fuego mejorado"] = {
11094,
},
["Agostar mejorado"] = {
11095,
},
["Impacto"] = {
1308935,
},
["Fogonazo mejorado"] = {
11108,
24491,
},
[" Enseñar leotardos de combate orcos"] = {
11132,
},
["Yunque bendito"] = {
11147,
},
["Nova de Escarcha mejorada"] = {
11165,
},
["Trizar"] = {
11170,
},
["Escarcha permanente"] = {
11175,
},
["Escalofrío invernal"] = {
11180,
},
["Ventisca mejorada"] = {
11185,
},
["Amparo de Escarcha"] = {
11189,
},
["Cono de frío mejorado"] = {
11190,
},
["Reventar puerta de Zul'Farrak"] = {
11195,
},
["Vendaje reciente"] = {
11196,
1305047,
},
[" Enseñar yelmo de mitril ornamentado"] = {
11203,
},
[" Enseñar botas de mitril ornamentado"] = {
11204,
},
[" Enseñar coraza de mitril ornamentado"] = {
11205,
},
["Jefe de Uldaman objeto visual"] = {
11206,
},
["Canalización mejorada"] = {
11237,
},
["Explosión arcana mejorada"] = {
11242,
},
["Geometría Arcana"] = {
11247,
},
["Protección Arcana"] = {
11252,
},
["Contrahechizo mejorado"] = {
11255,
},
["Traslación mejorada"] = {
11262,
12604,
},
["Gran fuerza"] = {
11332,
11404,
},
["Agilidad superior"] = {
11333,
13823,
1248437,
},
["Veneno instantáneo IV"] = {
11341,
},
["Veneno instantáneo V"] = {
11342,
},
["Veneno instantáneo VI"] = {
11343,
},
["Fuegos artificiales rojos para trampa"] = {
11352,
},
["Veneno mortal III"] = {
11357,
},
["Veneno mortal IV"] = {
11358,
},
["Restauración"] = {
23493,
24379,
1232203,
1235473,
1286344,
},
["Teletransporte a Gnomeregan"] = {
11362,
},
["Escape de la banda de Bly"] = {
11365,
},
["Elixir Arcano"] = {
11461,
},
["Intelecto superior"] = {
11394,
11395,
13664,
13825,
},
["Veneno de aturdimiento mental III"] = {
11400,
},
["Fuerza superior"] = {
13828,
1248444,
},
["Teletransporte a Bahía del Botín"] = {
11409,
436509,
439691,
},
["Misión: reventar el barco pirata"] = {
11440,
},
["Toque marchitado"] = {
11441,
12947,
},
["Poción de maná superior"] = {
11448,
},
["Elixir de agilidad"] = {
11449,
},
["Elixir de defensa"] = {
11450,
},
["Aceite de inmolación"] = {
11451,
},
["Poción restauradora"] = {
11452,
},
["Jarabe de detección de no-muertos"] = {
11460,
},
["Invocar tesoro del pirata y activador de grupo"] = {
11462,
},
["Invocar pirata cazatesoros"] = {
11463,
},
["Elixir de intelecto superior"] = {
11465,
},
["Elixir de agilidad superior"] = {
11467,
},
["Invocar guardia de la ciudad de Ventormenta"] = {
11475,
},
["Jarabe de detección de demonios"] = {
11478,
},
["Invocar bucanero cazatesoros"] = {
11485,
},
["Invocar espadachín cazatesoros"] = {
11487,
},
["Poción de sanación excelente"] = {
11491,
},
["Efecto de bomba caminante"] = {
11504,
},
["Activar bomba A"] = {
11511,
},
["Crear tarjeta perforada amarilla"] = {
11512,
451092,
},
["Vaciar ampolla"] = {
1307063,
},
["Activar bomba 01"] = {
11518,
},
["Enseñar Invocar súcubo"] = {
11519,
},
["Enseñar Invocar abisario"] = {
11520,
},
["Activar bomba 02"] = {
11521,
},
[" Poción restauradora"] = {
11522,
},
["Activar bomba 03"] = {
11523,
},
["Activar bomba 04"] = {
11524,
},
["Crear tarjeta perforada azul"] = {
11525,
},
["Activar bomba 05"] = {
11526,
},
["Activar bomba 06"] = {
11527,
},
["Crear tarjeta perforada roja"] = {
11528,
},
["¡Cura de la lepra!"] = {
11534,
},
["Crear tarjeta perforada centelleante"] = {
11545,
},
["Agro de subjefe de Uldaman"] = {
11568,
},
["Compartir información pareja"] = {
11591,
},
["Artesano alquimista"] = {
11612,
},
["Invocar Bruto de Orgrimmar"] = {
11632,
},
["Invocar valiente de Cima del Trueno"] = {
11633,
},
["Invocar centinela de Darnassus"] = {
11634,
},
["Invocar montaraz de Forjaz"] = {
11635,
},
["Invocar guardia de la Muerte de Entrañas"] = {
11636,
},
["Vaciar ampolla pesada"] = {
11637,
},
["Invocar protector de Mulgore"] = {
11645,
},
["Llamada de Sul'thraze"] = {
450409,
},
["Maldición de los Elementos"] = {
11723,
11724,
},
["Crear piedra de salud (sublime)"] = {
11731,
},
["Invocar guardián de Sen'jin"] = {
11755,
},
["Invocar cofre de Gordunni (COBALTO)"] = {
11756,
},
["Extinguir"] = {
23417,
},
["Pinchar armadura"] = {
11791,
},
["Invocar guardia de la Horda"] = {
11794,
},
["Activar bomba B"] = {
11795,
},
["Activar bomba 01B"] = {
11796,
},
["Activar bomba 02B"] = {
11797,
},
["Activar bomba 03B"] = {
11798,
},
["Activar bomba 04B"] = {
11799,
},
["Activar bomba 05B"] = {
11800,
},
["Activar bomba 06B"] = {
11801,
},
["Mina terrestre Hierro Negro"] = {
11802,
},
["Invocar centinela de Astranaar"] = {
11803,
},
["Invocar centinela de Auberdine"] = {
11804,
},
["Armar mina terrestre"] = {
11816,
11817,
},
["Invocar avizor mecanizado"] = {
11819,
},
["Red electrificada"] = {
11820,
441453,
},
["daño4"] = {
11821,
},
["Invocar guardia de la Muerte del Bosque de Argénteos"] = {
11822,
},
["Invocar montaraz de Thelsamar"] = {
11823,
},
["Proc de Bomba caminante Pasivo (100%)"] = {
11830,
},
["Invocar protector del pueblo"] = {
11855,
},
["Capturar antárbol"] = {
11877,
},
["Capturar antárbol Desaparición"] = {
11878,
},
["Crear antárbol Muisak"] = {
11884,
},
["Embate de Gahz'rilla"] = {
11902,
},
["Invocar esclavo Furiarena"] = {
11904,
},
["Guarda de red"] = {
11920,
},
["Golpear"] = {
11976,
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
["Artesano de herboristería"] = {
11994,
},
["Invocar moquito"] = {
12018,
12250,
},
["Aumentar daño con hechizos 18 aleatorio"] = {
12019,
},
["Fijar"] = {
12021,
463171,
1222688,
1315448,
1327368,
1327369,
1330970,
},
["Presencia mental"] = {
12043,
},
["Pantalones de lino sencillos"] = {
12044,
},
["Botas de lino sencillas"] = {
12045,
},
["Falda sencilla"] = {
12046,
},
["Jubón de tejido mágico negro"] = {
12048,
439086,
439087,
},
["Leotardos de tejido mágico negros"] = {
12049,
439088,
439089,
},
["Toga de tejido mágico negra"] = {
12050,
},
["Evocación"] = {
28763,
456397,
},
["Pantalones de tejido de sombra"] = {
12052,
},
["Guantes de tejido mágico negros"] = {
12053,
},
["Toga de tejido de sombra"] = {
12055,
},
["Camisa de tejido mágico naranja"] = {
12061,
},
["Bolsa de tejido mágico"] = {
12065,
},
["Guantes de tejido onírico"] = {
12067,
},
["Toga de paño cenizo"] = {
12069,
},
["Jubón de tejido onírico"] = {
12070,
},
["Guantes de tejido de sombra"] = {
12071,
},
["Cinta de tejido mágico negra"] = {
12072,
},
["Botas de tejido mágico negras"] = {
12073,
},
["Sobrehombros de tejido mágico negros"] = {
12074,
},
["Sobrehombros de tejido de sombra"] = {
12076,
},
["Vestido negro sencillo"] = {
12077,
},
["Bolsa de tejido mágico roja"] = {
12079,
},
["Botas de tejido de sombra"] = {
12082,
},
["Botas de paño cenizo"] = {
12088,
},
["Diadema de tejido onírico"] = {
12092,
},
["Invocar espíritu de Caminamuerte Atal'ai"] = {
12095,
},
["Punta de escudo"] = {
12099,
1283083,
12782,
446355,
},
["Comer cadáver Atal'ai"] = {
12134,
},
["Consumir cadáver"] = {
12139,
},
["Patrón: guantes de tejido mágico rojos"] = {
12143,
},
["Invocar esqueleto Atal'ai"] = {
12151,
12504,
},
["Heridas profundas"] = {
12162,
12834,
23255,
23256,
},
["Especialización en armas de dos manos"] = {
12163,
20111,
},
["Rotura muscular"] = {
12166,
1283405,
},
["Sorpresa acerador Hierro Negro"] = {
12168,
},
["Bloquear con escudo"] = {
12169,
},
["Artesano de sastrería"] = {
12181,
},
["Golpe de tirador"] = {
12198,
},
["¡Hombre abatido!"] = {
12218,
},
["Teletransporte de colosos gemelos"] = {
12241,
12242,
},
["Pulverizador de telaraña"] = {
12252,
},
["Proc de Veneno virulento"] = {
12254,
16428,
21645,
22413,
},
["Add Moogly Radius (PT)"] = {
12256,
},
["Invocar taumaturgo umbrío"] = {
12258,
},
["Jubón de cobre férreo"] = {
12260,
},
["Maestro de armas"] = {
12281,
12284,
12700,
1290261,
},
["Golpe heroico mejorado"] = {
12282,
},
["Cargar mejorado"] = {
12285,
},
["Desgarrar mejorado"] = {
12286,
21831,
},
["Atronar mejorado"] = {
12287,
},
["Paliza mejorada"] = {
12288,
12707,
12708,
},
["Seccionar mejorado"] = {
12289,
23694,
},
["Abrumar mejorado"] = {
12290,
12963,
},
["Golpes de barrido"] = {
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
["Maestría táctica mejorada"] = {
12295,
},
["Control de inquina"] = {
12296,
},
["Anticipación"] = {
12297,
16254,
20096,
},
["Especialización en escudos"] = {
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
["Ira sangrienta mejorada"] = {
12301,
},
["Provocar mejorado"] = {
12302,
12765,
},
["Bloqueo con escudo mejorado"] = {
12307,
12944,
12945,
},
["Hender armadura mejorado"] = {
12308,
},
["Robustez en combate"] = {
12310,
17427,
17428,
17429,
},
["Azote de escudo mejorado"] = {
12311,
},
["Muro de escudo mejorado"] = {
12312,
},
["Desarmar mejorado"] = {
12313,
},
["Grito de batalla mejorado"] = {
12318,
12857,
12858,
12860,
12861,
},
["Aluvión"] = {
12319,
12966,
15088,
16256,
16257,
17687,
},
["Crueldad"] = {
12320,
14156,
14157,
},
["Voz retumbante"] = {
12321,
},
["Cólera desbocada"] = {
12322,
12964,
},
["Grito desmoralizador mejorado"] = {
12324,
12876,
12877,
12878,
12879,
},
["Ira interna mejorada"] = {
12325,
12863,
12864,
12865,
12866,
},
["Grito desafiante mejorado"] = {
12327,
12886,
},
["Deseo de muerte"] = {
12328,
},
["Rajar mejorado"] = {
12329,
},
["Lathoric el Negro"] = {
12332,
},
["Atal'ai Altar Light Visual (DND)"] = {
12348,
},
["Scorch Talent Test (PT)"] = {
12379,
},
["Canalización de las Sombras"] = {
12380,
1322287,
},
["Dinamita sólida"] = {
12586,
},
["Invocar sirviente esquelético"] = {
12420,
1220519,
},
["Bomba de fragmentación de mitril"] = {
12603,
},
["Evil God Counterspell"] = {
12458,
},
["Mordedura de frío"] = {
12472,
},
["Invisibilidad de Eranikus el encadenado"] = {
12495,
},
["Tótem de esqueletos Atal'ai"] = {
12506,
12507,
},
["Canalización de agua"] = {
12508,
},
["Teletransporte a la Torre de Azshara"] = {
12509,
12510,
},
["Combinar antorcha"] = {
12511,
},
["Kalaran crea una antorcha"] = {
12512,
},
["Teletransporte desde la torre de Azshara"] = {
12520,
12521,
},
["Sombra de Eranikus Pasivo visual"] = {
12535,
},
["Misión: invocar antárbol"] = {
12537,
},
["Garra famélica"] = {
12538,
15608,
16553,
17470,
1327078,
1327079,
},
["Necropodredumbre"] = {
12539,
12541,
16800,
},
["Bomba altamente explosiva"] = {
12619,
},
["Correr planicies"] = {
12566,
12567,
12568,
12821,
1259918,
1299038,
},
["Crear piedra del juramento del Vuelo de Ysera"] = {
12578,
},
["Núcleo de poder de oro"] = {
12584,
},
["Pólvora sólida"] = {
12585,
},
["Tubo de mitril"] = {
12589,
},
["Microajustador giromático"] = {
12590,
},
["Activador inestable"] = {
12591,
},
["Gafas de Fuego"] = {
12594,
},
["Trabuco de mitril"] = {
12595,
},
["Balas de mitril de gran impacto"] = {
12596,
},
["Envoltura de mitril"] = {
12599,
},
["Armonización mágica"] = {
12606,
},
["Jarabe de ojo de gato"] = {
12609,
},
["Muerte de Capataz Hierro Negro"] = {
12613,
},
["Gafas tintadas de rosa"] = {
12618,
},
["Girotiro de mitril"] = {
12621,
},
["Lente verde"] = {
12622,
},
["Supresión"] = {
12623,
18174,
},
["Dragonizo mecánico de mitril"] = {
12749,
23050,
},
["Invocar a Hakkar"] = {
12639,
},
["Invocar espectros de la Escarcha"] = {
12642,
12670,
12671,
},
["Esclarecimiento"] = {
415729,
},
["Artesano ingeniero"] = {
12657,
},
["Desterrar espectros de Escarcha"] = {
12660,
},
["Consumo de alma"] = {
1289430,
},
["Oficial en gemología"] = {
12680,
},
["Gemology - Copper (DND)"] = {
12681,
},
["Gemology - Tin (DND)"] = {
12682,
},
["Oficial gemólogo"] = {
12683,
},
["Gemología experta"] = {
12687,
},
["Experto gemólogo"] = {
12688,
},
["Gemology - Iron (DND)"] = {
12689,
},
["Gemology - Mithril (DND)"] = {
12690,
},
["Gemología artesanal"] = {
12691,
},
["Artesano gemólogo"] = {
12692,
},
["Sala del ídolo Aparición A"] = {
12694,
},
["Efecto de bonus de cargar ira"] = {
12695,
12696,
},
["Atontamiento largo"] = {
12705,
},
["Deflagración de gema"] = {
12710,
},
["Receta de combustible de cohete goblin"] = {
12715,
},
["Mortero goblin"] = {
12716,
12768,
},
["Flecha explosiva"] = {
12719,
},
["Caja goblin \"Bum\""] = {
12720,
},
["Radio goblin"] = {
12722,
},
["Muñeco Belnistrasz"] = {
12728,
},
["Golpe en el suelo"] = {
12734,
},
["Invocar dragonizo de mitril"] = {
12736,
},
["Invocar sirviente infernal"] = {
12740,
},
["Rayo mortal gnómico"] = {
13279,
13280,
13493,
},
["(DND) Belnistrasz Idol Shutdown Visual"] = {
12774,
},
["Desafío"] = {
12792,
},
["Revancha mejorada"] = {
12797,
},
["Arremetida de conmoción"] = {
12809,
22427,
1324556,
},
["Temblor de cámara en sala del ídolo"] = {
12816,
},
["Matanza de demonios 18"] = {
12822,
},
["Matanza de demonios 36"] = {
12823,
},
["Enfoque de hechizo"] = {
12854,
1297076,
},
["Embate mejorado"] = {
12862,
},
["Estado envenenado"] = {
12881,
},
["Visión a distancia"] = {
436475,
},
["Teletransporte a Razelikh"] = {
12885,
13142,
},
["Embate de barrido"] = {
12887,
25322,
1309763,
},
["Somnolencia profunda"] = {
437304,
437306,
1230239,
},
["Diseño de cilindro de mitril taraceado"] = {
12895,
},
["Alarma móvil"] = {
12900,
},
["Radio gnómica"] = {
12904,
},
["Gorro de control mental gnómico"] = {
13181,
26740,
},
["Efecto de Maldición vil"] = {
12941,
12942,
12943,
},
["Hedor pútrido"] = {
12946,
},
["Se ha invocado al Avatar de Hakkar"] = {
12948,
},
["Sala del ídolo Aparición Jefe final"] = {
12949,
},
["Voluntad de hierro"] = {
12962,
},
["Última carga"] = {
12975,
12976,
},
["Asesino de no-muertos 39"] = {
12981,
},
["Crear pergamino de Yeh'kinya"] = {
12998,
},
["Rayo reductor"] = {
13003,
},
["Crecer"] = {
13004,
22788,
},
["Cólera de Amnennar"] = {
13009,
},
["Disolver armadura"] = {
13013,
},
["Té de espina de oro"] = {
13028,
},
[" Té de espina de oro"] = {
13029,
},
["Elixir de sangre de trol poderoso"] = {
13030,
},
["Teletransporte a tierra"] = {
13044,
},
["Redemática"] = {
13099,
13119,
13138,
13139,
16566,
},
["Aspecto del halcón"] = {
25406,
},
["Gallo de batalla"] = {
13166,
},
["Furia del pollo"] = {
13168,
},
["Fuerza aumentada 15"] = {
13198,
},
["Veneno hiriente"] = {
13220,
13221,
},
["Veneno hiriente II"] = {
13228,
},
["Veneno hiriente III"] = {
13229,
},
["Veneno hiriente IV"] = {
13230,
},
["El mortero: recargado"] = {
13240,
},
["Invocar bomba goblin"] = {
13258,
},
["Bomba de mascota Pasivo"] = {
13260,
},
["Desencantar"] = {
13262,
},
["Fallo"] = {
13320,
},
["Invocar transpondedor"] = {
13325,
},
["Carga imprudente"] = {
13327,
22646,
},
["Lanzar llave"] = {
13398,
15619,
},
["Sigilo menor"] = {
13418,
},
["Vuelve a casa"] = {
13461,
},
["Bloqueo menor"] = {
13462,
},
["Invocar minipestes Sangrepétalo"] = {
13463,
},
["Fórmula: encantar escudo: protección inferior"] = {
13465,
},
["Crear cofre de arca de reliquia"] = {
13487,
},
["Matanza de bestias 63"] = {
13492,
},
["Suicidio silencioso (Escarcha)"] = {
13520,
},
["Resistencia inferior: Sombras"] = {
13523,
},
["Encantar pechera: amortiguación inferior"] = {
13539,
},
["Canalización verde"] = {
13540,
},
["Rechazar 500 Activadores"] = {
13541,
13566,
},
["Invocar huevo de gallina"] = {
13563,
},
["Activador de muñeco"] = {
13567,
18350,
409858,
},
["Velocidad de montura"] = {
1315080,
},
["Aura de celeridad"] = {
13589,
},
["Aumentar daño Arcano 1"] = {
13590,
},
["Aumentar daño Arcano 3"] = {
13591,
},
["Aumentar daño Arcano 4"] = {
13592,
},
["Aumentar daño Arcano 6"] = {
13593,
},
["Aumentar daño Arcano 7"] = {
13594,
},
["Aumentar daño Arcano 9"] = {
13595,
},
["Aumentar daño Arcano 10"] = {
13596,
},
["Aumentar daño Arcano 11"] = {
13597,
},
["Aumentar daño Arcano 13"] = {
13598,
},
["Aumentar daño Arcano 14"] = {
13599,
},
["Aumentar daño Arcano 16"] = {
13601,
},
["Aumentar daño Arcano 17"] = {
13602,
},
["Aumentar daño Arcano 19"] = {
13603,
},
["Aumentar daño Arcano 20"] = {
13604,
},
["Aumentar daño Arcano 21"] = {
13605,
},
["Red con ganchos"] = {
13608,
14030,
15609,
},
["Estadísticas menores"] = {
13624,
},
["Estadísticas inferiores"] = {
13625,
},
["Vara rúnica de oro"] = {
13628,
},
["Aguante superior"] = {
13639,
13827,
},
["Matanza de bestias inferior"] = {
13650,
},
["Mataelementales inferior"] = {
13651,
},
["Parar aumentado 1"] = {
13665,
},
["Parar aumentado 2"] = {
13667,
},
["Parar aumentado 3"] = {
13668,
},
["Esquivar aumentado 2"] = {
13670,
},
["Esquivar aumentado 3"] = {
13671,
},
["Esquivar aumentado 4"] = {
13672,
},
["Esquivar aumentado 5"] = {
13673,
},
["Bloqueo aumentado 1"] = {
13674,
21466,
21467,
21468,
21469,
21470,
},
["Bloqueo aumentado 2"] = {
13675,
21471,
21472,
21473,
21474,
},
["Bloqueo aumentado 3"] = {
13676,
21475,
21476,
21477,
},
["Bloqueo aumentado 4"] = {
13677,
21478,
21479,
21480,
21481,
},
["Bloqueo aumentado 6"] = {
13678,
21486,
21487,
21488,
21489,
},
["Bloqueo inferior"] = {
13690,
},
["Bramido temible"] = {
13692,
},
["Fórmula: encantar guantes: desuello"] = {
13699,
},
["Encantar pechera: estadísticas inferiores"] = {
13701,
},
["Vara rúnica de veraplata"] = {
13702,
},
["Precisión"] = {
13705,
20189,
456382,
1225295,
1306578,
1306583,
},
["Cortar y rebanar"] = {
13706,
13709,
13960,
16459,
1290312,
},
["Especialización en armas de puño"] = {
13707,
13966,
13967,
13968,
13969,
442890,
},
["Desvío"] = {
13713,
13922,
16462,
19295,
20060,
1248664,
},
["Especialización en doble empuñadura"] = {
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
["Romper churumbele"] = {
13727,
},
["Golpes eficientes"] = {
13732,
},
["Agilidad aumentada 15"] = {
13735,
},
["Gubia mejorada"] = {
13741,
},
["Robustez"] = {
13742,
20550,
},
["Sprint mejorado"] = {
13743,
30918,
},
["Subidón de adrenalina"] = {
13750,
28752,
},
["Patada mejorada"] = {
13754,
},
["Trampa de inmolación"] = {
1230899,
},
["Invocar caballo de guerra"] = {
1279400,
},
["Invocar Caballo de guerra"] = {
13820,
},
["Estadísticas"] = {
13824,
},
["Espíritu superior"] = {
13826,
},
["Aumentar daño por Fuego 29"] = {
13830,
},
["Minería avanzada"] = {
13838,
},
["Herboristería avanzada"] = {
13839,
},
["Sigilo inferior"] = {
13840,
},
["Aguante excelente"] = {
13862,
19985,
},
["Aluvión de acero"] = {
13877,
1226883,
1230700,
},
["Proc de Veneno fulminante"] = {
13886,
},
["Velocidad menor"] = {
13889,
},
["Puño de Ragnaros"] = {
13902,
20277,
},
["Rezo desesperado"] = {
19338,
459702,
},
["Crear tótem elemental"] = {
13909,
},
["Forzar crear tótem elemental"] = {
13910,
},
["Aura del correfuego"] = {
13913,
13914,
},
["Intelecto excelente"] = {
13918,
19987,
},
["Artesano de encantamiento"] = {
13921,
},
["Velocidad de montura menor"] = {
13927,
},
["Celeridad menor"] = {
13928,
},
["Desvío inferior"] = {
13930,
},
["Encantar arma 2M: impacto superior"] = {
13938,
},
["TEST PUERTO PNJ"] = {
13954,
},
["Maestro del engaño"] = {
13958,
},
["Crear estandarte de Krom'zar"] = {
13965,
},
["Camuflaje"] = {
13975,
},
["Iniciativa"] = {
13976,
13977,
},
["Elusión"] = {
13981,
},
["Establecer"] = {
13983,
15250,
},
["Poder de ataque 24"] = {
14027,
},
["Poder de ataque 40"] = {
14049,
},
["Misión suicida"] = {
14050,
},
["Poder de ataque 60"] = {
14052,
},
["Poder de ataque 50"] = {
14056,
},
["Oportunidad"] = {
14057,
},
["Porrazo mejorado"] = {
14076,
14094,
14095,
},
["Emboscada mejorada"] = {
14079,
},
["Actos reprobables"] = {
14082,
},
["Distraer mejorado"] = {
14084,
},
["Poder de ataque 36"] = {
14089,
},
["Esfumado"] = {
14093,
},
["Matanza de demonios 45"] = {
14097,
},
["Matanza de demonios 117"] = {
14098,
},
["Arremetida poderosa"] = {
14099,
1294312,
19132,
},
["Rugido aterrorizador"] = {
14100,
1294313,
29685,
1324618,
1327713,
},
["Machaque en la cabeza"] = {
14102,
1291712,
15652,
},
["Puntas"] = {
14104,
},
["Explosión de Escarcha"] = {
27808,
},
["Proc de Veneno Sangrepétalo"] = {
14111,
},
["Vides despellejadoras"] = {
14112,
},
["Venenos mejorados"] = {
14113,
21881,
},
["Ácido tunelador"] = {
14120,
},
["Letalidad"] = {
14128,
},
["Fiebre muculenta"] = {
14130,
},
["Proc de Fiebre muculenta"] = {
14133,
},
["Malicia"] = {
14138,
},
["Sin remordimientos"] = {
14143,
},
["Ataques sin remordimientos"] = {
14144,
},
["Asesino"] = {
14158,
},
["Golpe de gracia"] = {
14162,
},
["Hacer picadillo mejorado"] = {
14165,
},
["Exponer armadura mejorado"] = {
14168,
1310697,
},
["Espadas dentadas"] = {
14171,
461327,
461328,
},
["Golpe en los riñones mejorado"] = {
14174,
},
["Sangre fría"] = {
14177,
},
["Golpes despiadados"] = {
14179,
438545,
468807,
},
["Efecto de Golpes despiadados"] = {
14181,
1314102,
},
["Premeditación"] = {
14183,
},
["Preparación"] = {
14185,
422621,
},
["Sellar destino"] = {
14186,
14189,
},
["Matanza de bestias 27"] = {
14198,
},
["Huevo Gorishi"] = {
14205,
},
["Invocar larva Gorishi"] = {
14206,
},
["Deflagración JD"] = {
14208,
},
["Invocar murciélago vil iracundo"] = {
14252,
},
["Golpe fantasmal"] = {
14278,
1329326,
},
["Guardián Anubisath objetivo"] = {
14291,
},
["Antorcha arrojadiza"] = {
14292,
},
["Varita mágica inferior"] = {
14293,
},
["Invocar dracoleón iracundo"] = {
14307,
},
["Invocar grifo iracundo"] = {
14313,
},
["Invocar hipogrifo iracundo"] = {
14329,
},
["Agilidad aumentada 16"] = {
14330,
},
["Desgarradura sañosa"] = {
14331,
16095,
},
["Agilidad aumentada 17"] = {
14369,
},
["Agilidad aumentada 18"] = {
14371,
},
["Vara dorada"] = {
14379,
},
["Vara de veraplata"] = {
14380,
},
["Agilidad aumentada 19"] = {
14383,
},
["Agilidad aumentada 20"] = {
14384,
},
["Agilidad aumentada 21"] = {
14385,
},
["Agilidad aumentada 22"] = {
14386,
},
["Agilidad aumentada 23"] = {
14387,
},
["Agilidad aumentada 24"] = {
14388,
},
["Agilidad aumentada 25"] = {
14389,
},
["Agilidad aumentada 26"] = {
14390,
},
["Agilidad aumentada 27"] = {
14391,
},
["Agilidad aumentada 28"] = {
14392,
},
["Agilidad aumentada 29"] = {
14393,
},
["Agilidad aumentada 30"] = {
14394,
},
["Agilidad aumentada 31"] = {
14395,
},
["Agilidad aumentada 32"] = {
14396,
},
["Agilidad aumentada 33"] = {
14397,
},
["Agilidad aumentada 34"] = {
14398,
},
["Agilidad aumentada 35"] = {
14399,
},
["Agilidad aumentada 36"] = {
14400,
},
["Agilidad aumentada 37"] = {
14401,
},
["Agilidad aumentada 38"] = {
14402,
},
["Agilidad aumentada 39"] = {
14403,
},
["Agilidad aumentada 40"] = {
14404,
},
["Intelecto aumentado 15"] = {
14405,
},
["Intelecto aumentado 16"] = {
14406,
},
["Intelecto aumentado 17"] = {
14407,
},
["Intelecto aumentado 18"] = {
14408,
},
["Intelecto aumentado 19"] = {
14409,
},
["Intelecto aumentado 20"] = {
14410,
},
["Intelecto aumentado 21"] = {
14411,
},
["Intelecto aumentado 22"] = {
14412,
},
["Intelecto aumentado 23"] = {
14413,
},
["Intelecto aumentado 24"] = {
14414,
},
["Intelecto aumentado 25"] = {
14415,
},
["Intelecto aumentado 26"] = {
14416,
},
["Intelecto aumentado 27"] = {
14417,
},
["Intelecto aumentado 28"] = {
14418,
},
["Intelecto aumentado 29"] = {
14419,
},
["Intelecto aumentado 30"] = {
14420,
},
["Intelecto aumentado 31"] = {
14421,
},
["Intelecto aumentado 32"] = {
14422,
},
["Intelecto aumentado 33"] = {
14423,
},
["Intelecto aumentado 34"] = {
14424,
},
["Intelecto aumentado 35"] = {
14425,
},
["Intelecto aumentado 36"] = {
14426,
},
["Intelecto aumentado 37"] = {
14427,
},
["Intelecto aumentado 38"] = {
14428,
},
["Intelecto aumentado 39"] = {
14429,
},
["Intelecto aumentado 40"] = {
14430,
},
["Espíritu aumentado 15"] = {
14433,
},
["Espíritu aumentado 16"] = {
14435,
},
["Espíritu aumentado 17"] = {
14436,
},
["Espíritu aumentado 18"] = {
14437,
},
["Espíritu aumentado 19"] = {
14438,
},
["Espíritu aumentado 20"] = {
14439,
},
["Espíritu aumentado 21"] = {
14440,
},
["Espíritu aumentado 22"] = {
14441,
},
["Espíritu aumentado 23"] = {
14442,
},
["Espíritu aumentado 24"] = {
14444,
},
["Espíritu aumentado 25"] = {
14447,
},
["Espíritu aumentado 26"] = {
14448,
},
["Espíritu aumentado 27"] = {
14449,
},
["Espíritu aumentado 28"] = {
14450,
},
["Espíritu aumentado 29"] = {
14451,
},
["Espíritu aumentado 30"] = {
14452,
},
["Espíritu aumentado 31"] = {
14453,
},
["Espíritu aumentado 32"] = {
14454,
},
["Espíritu aumentado 33"] = {
14455,
},
["Espíritu aumentado 34"] = {
14456,
},
["Espíritu aumentado 36"] = {
14457,
},
["Espíritu aumentado 37"] = {
14458,
},
["Espíritu aumentado 38"] = {
14459,
},
["Espíritu aumentado 39"] = {
14460,
},
["Espíritu aumentado 40"] = {
14461,
},
["Aguante aumentado 15"] = {
14462,
},
["Aguante aumentado 16"] = {
14463,
},
["Aguante aumentado 17"] = {
14464,
},
["Aguante aumentado 18"] = {
14465,
},
["Aguante aumentado 19"] = {
14466,
},
["Aguante aumentado 20"] = {
14467,
},
["Aguante aumentado 21"] = {
14468,
},
["Aguante aumentado 22"] = {
14469,
},
["Aguante aumentado 23"] = {
14470,
},
["Aguante aumentado 24"] = {
14471,
},
["Aguante aumentado 25"] = {
14472,
},
["Aguante aumentado 26"] = {
14473,
},
["Aguante aumentado 27"] = {
14474,
},
["Aguante aumentado 28"] = {
14475,
},
["Aguante aumentado 29"] = {
14476,
},
["Aguante aumentado 30"] = {
14477,
},
["Aguante aumentado 31"] = {
14478,
},
["Aguante aumentado 32"] = {
14479,
},
["Aguante aumentado 33"] = {
14480,
},
["Aguante aumentado 34"] = {
14481,
},
["Aguante aumentado 35"] = {
14482,
},
["Aguante aumentado 36"] = {
14483,
},
["Aguante aumentado 37"] = {
14484,
},
["Aguante aumentado 38"] = {
14485,
},
["Aguante aumentado 39"] = {
14486,
},
["Aguante aumentado 40"] = {
14487,
},
["Fuerza aumentada 16"] = {
14488,
},
["Fuerza aumentada 17"] = {
14489,
},
["Fuerza aumentada 18"] = {
14490,
},
["Fuerza aumentada 19"] = {
14491,
},
["Fuerza aumentada 20"] = {
14492,
},
["Fuerza aumentada 21"] = {
14493,
},
["Fuerza aumentada 22"] = {
14494,
1317038,
},
["Fuerza aumentada 23"] = {
14495,
},
["Fuerza aumentada 24"] = {
14496,
},
["Fuerza aumentada 25"] = {
14497,
},
["Fuerza aumentada 26"] = {
14498,
},
["Fuerza aumentada 27"] = {
14499,
},
["Fuerza aumentada 28"] = {
14500,
},
["Fuerza aumentada 29"] = {
14501,
},
["Fuerza aumentada 30"] = {
14502,
},
["Fuerza aumentada 31"] = {
14503,
},
["Fuerza aumentada 32"] = {
14504,
},
["Fuerza aumentada 33"] = {
14505,
},
["Fuerza aumentada 34"] = {
14506,
},
["Fuerza aumentada 35"] = {
14507,
},
["Fuerza aumentada 36"] = {
14508,
},
["Fuerza aumentada 37"] = {
14509,
},
["Fuerza aumentada 38"] = {
14510,
},
["Fuerza aumentada 39"] = {
14511,
},
["Fuerza aumentada 40"] = {
14512,
},
["Agilidad mental"] = {
14520,
},
["Voluntad inquebrantable"] = {
14522,
},
["Resolución silenciosa"] = {
14523,
},
["Martirio"] = {
14531,
},
["Resistencia al Fuego aumentada 01"] = {
14540,
},
["Resistencia a la Escarcha aumentada 01"] = {
14541,
},
["Resistencia a la Escarcha aumentada 02"] = {
14542,
},
["Resistencia a la Escarcha aumentada 06"] = {
14543,
},
["Resistencia a la Escarcha aumentada 03"] = {
14544,
},
["Resistencia a la Escarcha aumentada 04"] = {
14545,
},
["Resistencia a la Escarcha aumentada 05"] = {
14546,
},
["Resistencia a la Escarcha aumentada 07"] = {
14547,
},
["Resistencia a la Escarcha aumentada 08"] = {
14548,
},
["Resistencia a la Escarcha aumentada 09"] = {
14549,
},
["Resistencia a la Escarcha aumentada 10"] = {
14550,
},
["Resistencia a la Escarcha aumentada 11"] = {
14551,
},
["Resistencia a la Escarcha aumentada 12"] = {
14552,
},
["Resistencia a la Escarcha aumentada 14"] = {
14553,
},
["Resistencia a la Escarcha aumentada 13"] = {
14554,
},
["Resistencia a la Escarcha aumentada 15"] = {
14555,
},
["Resistencia a la Escarcha aumentada 16"] = {
14556,
},
["Resistencia a la Escarcha aumentada 17"] = {
14557,
},
["Resistencia a la Escarcha aumentada 19"] = {
14558,
},
["Resistencia a la Escarcha aumentada 20"] = {
14559,
},
["Resistencia a la Escarcha aumentada 21"] = {
14560,
},
["Resistencia a la Escarcha aumentada 22"] = {
14561,
},
["Resistencia a la Escarcha aumentada 23"] = {
14562,
},
["Resistencia a la Escarcha aumentada 25"] = {
14563,
},
["Resistencia a la Escarcha aumentada 26"] = {
14564,
},
["Matanza de bestias 30"] = {
14565,
},
["Resistencia a la Escarcha aumentada 27"] = {
14566,
},
["Resistencia a la Escarcha aumentada 28"] = {
14567,
},
["Resistencia a la Escarcha aumentada 29"] = {
14568,
},
["Resistencia a la Escarcha aumentada 30"] = {
14569,
},
["Resistencia a la Escarcha aumentada 31"] = {
14570,
},
["Resistencia a la Escarcha aumentada 32"] = {
14571,
},
["Resistencia a la Escarcha aumentada 33"] = {
14572,
},
["Resistencia a la Escarcha aumentada 34"] = {
14573,
},
["Resistencia a la Escarcha aumentada 35"] = {
14574,
},
["Resistencia a la Escarcha aumentada 36"] = {
14575,
},
["Resistencia a la Escarcha aumentada 37"] = {
14576,
},
["Resistencia a la Escarcha aumentada 38"] = {
14577,
},
["Resistencia a la Escarcha aumentada 39"] = {
14578,
},
["Resistencia a la Escarcha aumentada 40"] = {
14579,
},
["Resistencia a la Escarcha aumentada 18"] = {
14580,
},
["Resistencia a la Escarcha aumentada 24"] = {
14581,
},
["Resistencia al Fuego aumentada 02"] = {
14582,
},
["Resistencia al Fuego aumentada 03"] = {
14583,
},
["Resistencia al Fuego aumentada 04"] = {
14584,
},
["Resistencia al Fuego aumentada 05"] = {
14585,
},
["Resistencia al Fuego aumentada 06"] = {
14586,
},
["Resistencia al Fuego aumentada 07"] = {
14587,
},
["Resistencia al Fuego aumentada 08"] = {
14588,
},
["Resistencia al Fuego aumentada 09"] = {
14589,
},
["Resistencia al Fuego aumentada 10"] = {
14590,
1324673,
},
["Resistencia al Fuego aumentada 11"] = {
14591,
},
["Resistencia al Fuego aumentada 12"] = {
14592,
},
["Resistencia al Fuego aumentada 13"] = {
14593,
},
["Resistencia al Fuego aumentada 14"] = {
14594,
},
["Resistencia al Fuego aumentada 15"] = {
14595,
},
["Resistencia al Fuego aumentada 16"] = {
14596,
},
["Resistencia al Fuego aumentada 17"] = {
14597,
},
["Resistencia al Fuego aumentada 18"] = {
14598,
},
["Resistencia al Fuego aumentada 19"] = {
14599,
},
["Resistencia al Fuego aumentada 20"] = {
14600,
},
["Resistencia al Fuego aumentada 21"] = {
14601,
},
["Resistencia al Fuego aumentada 22"] = {
14602,
},
["Resistencia al Fuego aumentada 23"] = {
14603,
},
["Resistencia al Fuego aumentada 24"] = {
14604,
},
["Resistencia al Fuego aumentada 25"] = {
14605,
460962,
},
["Resistencia al Fuego aumentada 26"] = {
14606,
},
["Resistencia al Fuego aumentada 27"] = {
14607,
},
["Resistencia al Fuego aumentada 28"] = {
14608,
},
["Resistencia al Fuego aumentada 29"] = {
14609,
},
["Resistencia al Fuego aumentada 30"] = {
14610,
},
["Resistencia al Fuego aumentada 31"] = {
14611,
},
["Resistencia al Fuego aumentada 32"] = {
14612,
},
["Resistencia al Fuego aumentada 33"] = {
14613,
},
["Resistencia al Fuego aumentada 34"] = {
14614,
},
["Resistencia al Fuego aumentada 35"] = {
14615,
},
["Resistencia al Fuego aumentada 36"] = {
14616,
},
["Resistencia al Fuego aumentada 37"] = {
14617,
},
["Resistencia al Fuego aumentada 38"] = {
14618,
},
["Resistencia al Fuego aumentada 39"] = {
14619,
},
["Resistencia al Fuego aumentada 40"] = {
14620,
},
["Resistencia a la Naturaleza aumentada 01"] = {
14622,
},
["Resistencia a la Naturaleza aumentada 02"] = {
14623,
},
["Resistencia a la Naturaleza aumentada 03"] = {
14624,
},
["Resistencia a la Naturaleza aumentada 04"] = {
14625,
},
["Resistencia a la Naturaleza aumentada 05"] = {
14626,
},
["Resistencia a la Naturaleza aumentada 07"] = {
14627,
},
["Resistencia a la Naturaleza aumentada 08"] = {
14628,
},
["Resistencia a la Naturaleza aumentada 09"] = {
14629,
},
["Resistencia a la Naturaleza aumentada 10"] = {
14630,
},
["Resistencia a la Naturaleza aumentada 06"] = {
14631,
},
["Resistencia a la Naturaleza aumentada 11"] = {
14632,
},
["Resistencia a la Naturaleza aumentada 12"] = {
14633,
},
["Resistencia a la Naturaleza aumentada 13"] = {
14634,
},
["Resistencia a la Naturaleza aumentada 14"] = {
14635,
},
["Resistencia a la Naturaleza aumentada 15"] = {
14636,
},
["Resistencia a la Naturaleza aumentada 16"] = {
14637,
},
["Resistencia a la Naturaleza aumentada 17"] = {
14638,
},
["Resistencia a la Naturaleza aumentada 18"] = {
14639,
},
["Resistencia a la Naturaleza aumentada 19"] = {
14640,
},
["Resistencia a la Naturaleza aumentada 20"] = {
14641,
},
["Invocar esbirro can manáfago"] = {
14642,
},
["Resistencia a la Naturaleza aumentada 21"] = {
14643,
},
["Resistencia a la Naturaleza aumentada 22"] = {
14644,
},
["Resistencia a la Naturaleza aumentada 23"] = {
14645,
},
["Resistencia a la Naturaleza aumentada 24"] = {
14646,
},
["Resistencia a la Naturaleza aumentada 25"] = {
14647,
},
["Resistencia a la Naturaleza aumentada 26"] = {
14648,
},
["Resistencia a la Naturaleza aumentada 27"] = {
14649,
},
["Resistencia a la Naturaleza aumentada 28"] = {
14650,
},
["Resistencia a la Naturaleza aumentada 29"] = {
14651,
},
["Resistencia a la Naturaleza aumentada 30"] = {
14652,
},
["Resistencia a la Naturaleza aumentada 31"] = {
14653,
},
["Resistencia a la Naturaleza aumentada 32"] = {
14654,
},
["Resistencia a la Naturaleza aumentada 33"] = {
14655,
},
["Resistencia a la Naturaleza aumentada 34"] = {
14656,
},
["Resistencia a la Naturaleza aumentada 35"] = {
14657,
},
["Resistencia a la Naturaleza aumentada 36"] = {
14658,
},
["Resistencia a la Naturaleza aumentada 37"] = {
14659,
},
["Resistencia a la Naturaleza aumentada 38"] = {
14660,
},
["Resistencia a la Naturaleza aumentada 39"] = {
14661,
},
["Resistencia a la Naturaleza aumentada 40"] = {
14662,
},
["Resistencia a las Sombras aumentada 01"] = {
14663,
},
["Resistencia a lo Arcano aumentada 01"] = {
14664,
},
["Resistencia a las Sombras aumentada 02"] = {
14665,
},
["Resistencia a las Sombras aumentada 03"] = {
14666,
},
["Resistencia a las Sombras aumentada 04"] = {
14667,
},
["Resistencia a las Sombras aumentada 05"] = {
14668,
},
["Resistencia a las Sombras aumentada 06"] = {
14669,
},
["Resistencia a las Sombras aumentada 07"] = {
14670,
},
["Resistencia a las Sombras aumentada 08"] = {
14671,
},
["Resistencia a las Sombras aumentada 09"] = {
14672,
},
["Resistencia a las Sombras aumentada 10"] = {
14673,
},
["Resistencia a las Sombras aumentada 11"] = {
14674,
},
["Resistencia a las Sombras aumentada 12"] = {
14675,
},
["Resistencia a las Sombras aumentada 13"] = {
14676,
},
["Resistencia a las Sombras aumentada 14"] = {
14677,
},
["Resistencia a las Sombras aumentada 15"] = {
14678,
},
["Resistencia a las Sombras aumentada 16"] = {
14679,
},
["Resistencia a las Sombras aumentada 17"] = {
14680,
},
["Resistencia a las Sombras aumentada 18"] = {
14681,
},
["Resistencia a las Sombras aumentada 19"] = {
14682,
},
["Resistencia a las Sombras aumentada 20"] = {
14683,
},
["Resistencia a las Sombras aumentada 21"] = {
14684,
},
["Resistencia a las Sombras aumentada 22"] = {
14685,
},
["Resistencia a las Sombras aumentada 23"] = {
14686,
},
["Resistencia a las Sombras aumentada 24"] = {
14687,
},
["Resistencia a las Sombras aumentada 25"] = {
14688,
},
["Resistencia a las Sombras aumentada 26"] = {
14689,
},
["Resistencia a las Sombras aumentada 27"] = {
14690,
},
["Resistencia a las Sombras aumentada 28"] = {
14691,
},
["Resistencia a las Sombras aumentada 29"] = {
14692,
},
["Resistencia a las Sombras aumentada 30"] = {
14693,
},
["Resistencia a las Sombras aumentada 31"] = {
14694,
},
["Resistencia a las Sombras aumentada 32"] = {
14695,
},
["Resistencia a las Sombras aumentada 33"] = {
14696,
},
["Resistencia a las Sombras aumentada 35"] = {
14697,
},
["Resistencia a las Sombras aumentada 36"] = {
14698,
},
["Resistencia a las Sombras aumentada 37"] = {
14699,
},
["Resistencia a las Sombras aumentada 38"] = {
14700,
},
["Resistencia a las Sombras aumentada 39"] = {
14701,
},
["Resistencia a las Sombras aumentada 40"] = {
14702,
},
["Resistencia a las Sombras aumentada 34"] = {
14703,
},
["Resistencia a lo Arcano aumentada 02"] = {
14704,
},
["Resistencia a lo Arcano aumentada 03"] = {
14705,
},
["Resistencia a lo Arcano aumentada 04"] = {
14706,
},
["Resistencia a lo Arcano aumentada 05"] = {
14707,
},
["Resistencia a lo Arcano aumentada 06"] = {
14708,
},
["Resistencia a lo Arcano aumentada 07"] = {
14709,
},
["Resistencia a lo Arcano aumentada 08"] = {
14710,
},
["Resistencia a lo Arcano aumentada 09"] = {
14711,
},
["Resistencia a lo Arcano aumentada 10"] = {
14712,
},
["Resistencia a lo Arcano aumentada 11"] = {
14713,
},
["Resistencia a lo Arcano aumentada 12"] = {
14714,
},
["Resistencia a lo Arcano aumentada 13"] = {
14715,
},
["Resistencia a lo Arcano aumentada 14"] = {
14716,
},
["Resistencia a lo Arcano aumentada 15"] = {
14717,
},
["Resistencia a lo Arcano aumentada 16"] = {
14718,
},
["Resistencia a lo Arcano aumentada 17"] = {
14719,
},
["Resistencia a lo Arcano aumentada 18"] = {
14720,
},
["Resistencia a lo Arcano aumentada 19"] = {
14721,
},
["Resistencia a lo Arcano aumentada 20"] = {
14722,
},
["Resistencia a lo Arcano aumentada 21"] = {
14723,
},
["Resistencia a lo Arcano aumentada 22"] = {
14724,
},
["Resistencia a lo Arcano aumentada 23"] = {
14725,
},
["Resistencia a lo Arcano aumentada 24"] = {
14726,
},
["Resistencia a lo Arcano aumentada 25"] = {
14727,
},
["Resistencia a lo Arcano aumentada 26"] = {
14728,
},
["Resistencia a lo Arcano aumentada 27"] = {
14729,
},
["Resistencia a lo Arcano aumentada 28"] = {
14730,
},
["Resistencia a lo Arcano aumentada 29"] = {
14731,
},
["Resistencia a lo Arcano aumentada 30"] = {
14732,
},
["Resistencia a lo Arcano aumentada 31"] = {
14733,
},
["Resistencia a lo Arcano aumentada 32"] = {
14734,
},
["Resistencia a lo Arcano aumentada 33"] = {
14735,
},
["Resistencia a lo Arcano aumentada 34"] = {
14736,
},
["Resistencia a lo Arcano aumentada 35"] = {
14737,
},
["Resistencia a lo Arcano aumentada 36"] = {
14738,
},
["Resistencia a lo Arcano aumentada 37"] = {
14739,
},
["Resistencia a lo Arcano aumentada 38"] = {
14740,
},
["Resistencia a lo Arcano aumentada 39"] = {
14741,
},
["Resistencia a lo Arcano aumentada 40"] = {
14742,
},
["Fuego interno mejorado"] = {
14747,
},
["Palabra de poder mejorada: escudo"] = {
14748,
},
["Palabra de poder mejorada: entereza"] = {
14749,
14767,
},
["Quemadura de maná mejorada"] = {
14750,
},
["Enfoque interno"] = {
14751,
},
["Quieto"] = {
14775,
},
["Sala del ídolo Aparición C"] = {
14801,
},
["Sala del ídolo Aparición B"] = {
14802,
},
["Armadura aumentada 200"] = {
14803,
},
["Copy of Release Rageclaw"] = {
14804,
},
["Varita mágica superior"] = {
14807,
},
["Varita mística inferior"] = {
14809,
},
["Varita mística superior"] = {
14810,
439134,
439135,
},
["Jarra Hierro Negro de borrachera"] = {
14813,
},
["Empatía"] = {
14816,
},
["Autoaturdimiento - 15 segundos"] = {
14821,
},
["Ira de embriaguez"] = {
14822,
14872,
22835,
},
["Bebiendo"] = {
14823,
},
["Test Enchant Fire Weapon"] = {
14847,
},
["Efecto visual de eliminación de talento"] = {
14867,
},
["Estupor de embriaguez"] = {
14869,
14870,
},
["Transformación Arei"] = {
14888,
},
["Especialización Sagrada"] = {
14889,
},
["Arremetida desmontadora"] = {
14890,
},
["Fundir hierro negro"] = {
14891,
14894,
},
["Inspiración"] = {
14892,
},
["Sanación espiritual"] = {
14898,
},
["Guía espiritual"] = {
14901,
},
["Maestro sanador"] = {
14904,
15024,
15025,
15026,
15027,
},
["Renovar mejorado"] = {
14908,
},
["Luz abrasadora"] = {
14909,
},
["Sanación mejorada"] = {
14912,
},
["Enfoque crepuscular"] = {
14913,
},
["Self Visual - Sleep Until Cancelled (DND)"] = {
14915,
16093,
},
["Poción de amor de Nagmara"] = {
14928,
},
["Carcaj rápido"] = {
14930,
},
["Faltriquera de munición de cuero grueso"] = {
14932,
},
["Espíritu aumentado 35"] = {
14934,
},
["Agilidad aumentada 41"] = {
14935,
},
["Agilidad aumentada 42"] = {
14936,
},
["Agilidad aumentada 43"] = {
14937,
},
["Agilidad aumentada 44"] = {
14938,
},
["Agilidad aumentada 45"] = {
14939,
},
["Agilidad aumentada 46"] = {
14940,
},
["Intelecto aumentado 41"] = {
14941,
},
["Intelecto aumentado 42"] = {
14942,
},
["Intelecto aumentado 43"] = {
14943,
},
["Intelecto aumentado 44"] = {
14944,
},
["Intelecto aumentado 45"] = {
14945,
},
["Intelecto aumentado 46"] = {
14946,
},
["Espíritu aumentado 41"] = {
14947,
},
["Espíritu aumentado 42"] = {
14948,
},
["Espíritu aumentado 43"] = {
14949,
},
["Espíritu aumentado 44"] = {
14950,
},
["Espíritu aumentado 45"] = {
14951,
},
["Espíritu aumentado 46"] = {
14952,
},
["Aguante aumentado 41"] = {
14953,
},
["Aguante aumentado 42"] = {
14954,
},
["Aguante aumentado 43"] = {
14955,
},
["Aguante aumentado 44"] = {
14956,
},
["Aguante aumentado 45"] = {
14957,
},
["Aguante aumentado 46"] = {
14958,
},
["Fuerza aumentada 41"] = {
14959,
},
["Fuerza aumentada 42"] = {
14960,
},
["Fuerza aumentada 43"] = {
14961,
},
["Fuerza aumentada 44"] = {
14962,
},
["Fuerza aumentada 45"] = {
14963,
},
["Fuerza aumentada 46"] = {
14964,
},
["Resistencia a lo Arcano aumentada 41"] = {
14965,
},
["Resistencia a lo Arcano aumentada 42"] = {
14966,
},
["Resistencia a lo Arcano aumentada 43"] = {
14967,
},
["Resistencia a lo Arcano aumentada 44"] = {
14968,
},
["Resistencia a lo Arcano aumentada 45"] = {
14969,
},
["Resistencia a lo Arcano aumentada 46"] = {
14970,
},
["Resistencia al Fuego aumentada 41"] = {
14971,
},
["Resistencia al Fuego aumentada 42"] = {
14972,
},
["Resistencia al Fuego aumentada 43"] = {
14973,
},
["Resistencia al Fuego aumentada 44"] = {
14974,
},
["Resistencia al Fuego aumentada 45"] = {
14975,
},
["Resistencia al Fuego aumentada 46"] = {
14976,
},
["Resistencia a la Escarcha aumentada 41"] = {
14977,
},
["Resistencia a la Escarcha aumentada 42"] = {
14978,
},
["Resistencia a la Escarcha aumentada 43"] = {
14979,
},
["Resistencia a la Escarcha aumentada 44"] = {
14980,
},
["Resistencia a la Escarcha aumentada 45"] = {
14981,
},
["Resistencia a la Escarcha aumentada 46"] = {
14982,
},
["Vigor"] = {
14983,
1310708,
},
["Resistencia a la Naturaleza aumentada 41"] = {
14984,
},
["Resistencia a la Naturaleza aumentada 42"] = {
14985,
},
["Resistencia a la Naturaleza aumentada 43"] = {
14986,
},
["Resistencia a la Naturaleza aumentada 44"] = {
14987,
},
["Resistencia a la Naturaleza aumentada 45"] = {
14988,
},
["Resistencia a la Naturaleza aumentada 46"] = {
14989,
},
["Resistencia a las Sombras aumentada 41"] = {
14990,
},
["Resistencia a las Sombras aumentada 42"] = {
14991,
},
["Resistencia a las Sombras aumentada 43"] = {
14992,
},
["Resistencia a las Sombras aumentada 44"] = {
14993,
},
["Resistencia a las Sombras aumentada 45"] = {
14994,
},
["Resistencia a las Sombras aumentada 46"] = {
14995,
},
["Dolencia de resurrección"] = {
15007,
},
["Psicometría"] = {
15050,
},
["Movimiento de distracción"] = {
15051,
15056,
},
["Prueba de distracción"] = {
15054,
15055,
},
["Inestabilidad Arcana"] = {
15058,
},
["Nagmara + Sinroca"] = {
15064,
},
["Crear trascripción de tablilla"] = {
15065,
},
["Invocar abisarios"] = {
15092,
15093,
15094,
},
["Invocar vigías de los sueños ilusorios"] = {
15114,
},
["Antorcha Cenarion"] = {
15120,
},
["Portal del Escudo del Estigma"] = {
15125,
},
["Invocar diablillo ardiente"] = {
15126,
15127,
447256,
447260,
447297,
447298,
447299,
447300,
},
["Crear piedra chispeante"] = {
15187,
},
["Crear Manual de usuario de Pylon"] = {
15211,
},
["Crear bálsamo vil"] = {
15247,
},
["Punzar"] = {
15248,
15617,
1329283,
1329549,
},
["Barril trampa"] = {
15252,
},
["Equipo de reparación mecánica"] = {
15255,
},
["Tejido de las Sombras"] = {
15257,
},
["Oscuridad"] = {
15259,
},
["Enfoque de las Sombras"] = {
15260,
},
["Desmayo"] = {
15268,
15323,
15324,
15325,
15326,
},
["Transfusión de espíritu"] = {
15270,
},
["Explosión mental mejorada"] = {
15273,
},
["Desvanecerse mejorado"] = {
15274,
},
["Palabra de las Sombras: dolor mejorada"] = {
15275,
},
["Enjaular brasadivino"] = {
15281,
},
["Brasadivino enjaulado"] = {
15282,
},
["Diseño: placa Hierro Negro"] = {
15299,
},
["DEBUG Crear manual del churumbele"] = {
15304,
},
["Afinidad de las sombras"] = {
15318,
},
["Esfumación de Nagmara"] = {
15341,
},
["Crear frambuesas de flor del viento"] = {
15342,
},
["Crear tubérculos de blancoria"] = {
15343,
},
["Crear aliento de Dragón nocturno"] = {
15344,
},
["Objeto +Maná pierna R1"] = {
15345,
},
["Armadura aumentada 130"] = {
15367,
},
["Objeto +PS pierna R1"] = {
15388,
},
["Objeto +PA pierna R1"] = {
15390,
},
["Alarido psíquico mejorado"] = {
15392,
},
["Objeto +RF pierna R1"] = {
15393,
},
["Objeto +FRZ pierna R1"] = {
15396,
},
["Objeto +AGN pierna R1"] = {
15399,
},
["Objeto +AGI pierna R1"] = {
15401,
},
["Objeto +INT pierna R1"] = {
15403,
},
["Objeto +ESP pierna R1"] = {
15405,
},
["Tortura mental"] = {
368320,
},
["Objeto +MANÁ/RF pierna R2"] = {
15408,
},
["Objeto +PS/RF pierna R2"] = {
15428,
},
["Objeto +PA/RF pierna R2"] = {
15437,
},
["Objeto +FRZ/RF pierna R2"] = {
15440,
},
["Objeto +AGN/RF pierna R2"] = {
15442,
},
["Objeto +AGI/RF pierna R2"] = {
15445,
},
["Objeto +INT/RF pierna R2"] = {
15447,
},
["Objeto +ESP/RF pierna R2"] = {
15456,
},
["Objeto +FRZ/AGN pierna R3"] = {
15461,
},
["Objeto +PA/RF pierna R3"] = {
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
["Tela envolvente"] = {
15471,
},
["Forma de las Sombras"] = {
401980,
412527,
412569,
},
["Deflagración de telaraña"] = {
15474,
16469,
},
["Objeto +MANÁ/RF pierna R3"] = {
15488,
},
["Objeto +INT/ESP pierna R3"] = {
15489,
},
["Armadura aumentada 120"] = {
15508,
},
["Petrificado: Canalizar lanzamiento visual"] = {
15533,
},
["Crear Bastón de mando "] = {
15539,
},
["Armas de puño"] = {
15590,
15992,
1303015,
},
["Fuerza de voluntad"] = {
15595,
18544,
18547,
18548,
18549,
18550,
},
["Mano de la Justicia"] = {
15601,
},
["Ferromazo"] = {
15641,
15642,
},
["Despertar princesa"] = {
15658,
},
["Princesa salvada"] = {
15660,
},
["Armadura aumentada 100"] = {
15666,
1324287,
},
["Armadura aumentada 250"] = {
15687,
},
["Matanza de bestias 42"] = {
15688,
},
["Matanza de bestias 105"] = {
15689,
},
["Armadura aumentada 150"] = {
15693,
},
["Aumentar sanación 53"] = {
15696,
},
["Invocar incendiario flamante"] = {
15710,
},
["Invocar furibundo flamante"] = {
15711,
},
["Bumerán"] = {
15713,
},
["Invocar"] = {
15734,
464847,
17272,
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
["Destello de la arena"] = {
15737,
15739,
15740,
15741,
},
["Invocar cría de el Grajero"] = {
15745,
},
["Perturbar huevo del Grajero"] = {
15746,
},
["Carga con escudo"] = {
15749,
1283407,
19131,
},
["Hechizo de aparición de cría de El Grajero"] = {
15750,
},
["Mecazancudo verde"] = {
15780,
},
["Mecazancudo de acero"] = {
15781,
},
["Cachorro muerto de dable de hielo"] = {
15782,
},
["Aliento de relámpagos"] = {
24845,
25013,
25014,
25015,
25016,
25017,
},
["Armadura aumentada 1000"] = {
15805,
},
["Poder de ataque 34"] = {
15806,
},
["Poder de ataque 32"] = {
15807,
},
["Poder de ataque 38"] = {
15808,
},
["Poder de ataque 42"] = {
15809,
},
["Poder de ataque 44"] = {
15810,
},
["Poder de ataque 46"] = {
15811,
},
["Poder de ataque 52"] = {
15812,
},
["Poder de ataque 54"] = {
15813,
},
["Poder de ataque 56"] = {
15814,
},
["Poder de ataque 58"] = {
15815,
},
["Poder de ataque 62"] = {
15816,
},
["Poder de ataque 64"] = {
15817,
},
["Poder de ataque 66"] = {
15818,
},
["Poder de ataque 68"] = {
15819,
},
["Poder de ataque 70"] = {
15820,
},
["Poder de ataque 72"] = {
15821,
},
["Poder de ataque 74"] = {
15823,
},
["Poder de ataque 76"] = {
15824,
},
["Poder de ataque 78"] = {
15825,
},
["Poder de ataque 80"] = {
15826,
},
["Poder de ataque 82"] = {
15827,
},
["Poder de ataque 84"] = {
15828,
},
["Poder de ataque 86"] = {
15829,
},
["Poder de ataque 88"] = {
15830,
},
["Poder de ataque 90"] = {
15831,
},
["Poder de ataque 92"] = {
15832,
},
["Poción de letargo sin sueños"] = {
15833,
},
["Barrido de cola"] = {
15847,
437375,
449890,
474742,
},
["Empalar"] = {
15860,
16001,
16493,
24049,
26025,
26548,
28783,
},
["Guarda de sanación excelente"] = {
15869,
},
["Guarda de sanación excelente Pasivo"] = {
15872,
},
["Receta: ala de murciélago crujiente"] = {
15936,
},
["Habilidad en pesca +3"] = {
15956,
},
["Armadura aumentada 300"] = {
15957,
},
["Resistencia a la magia aumentada 10"] = {
15967,
},
["Daga de acero destellante"] = {
15972,
15974,
},
["Diseño: hoja dorada abrasadora"] = {
15975,
},
["Pinchar"] = {
15976,
1287886,
15978,
21911,
},
[" Hachas de dos manos"] = {
15985,
},
["Esfumación de Bijou"] = {
15993,
},
["Invocar can manáfago ardiente"] = {
16002,
},
["Invocar guardia vil ardiente"] = {
16004,
},
["Crear esencia de cría"] = {
16027,
},
["Crear huevociliscopio"] = {
16029,
},
["Mocos fusionados"] = {
16032,
},
["Conmoción"] = {
16035,
},
["Sonda mental"] = {
16037,
},
["Llamada de las llamas"] = {
16038,
},
["Convección"] = {
16039,
},
["Reverberación"] = {
16040,
},
["Trabazón con la Tierra"] = {
16043,
},
["Fuerza completa de Brasadivino"] = {
16047,
},
["Crecimiento de Brasadivino"] = {
16048,
16049,
},
["Barrera de Luz"] = {
16051,
},
["Transformación de Brasadivino"] = {
16052,
},
["Llamas del Vuelo Negro"] = {
16054,
},
["Ataque de Nefarius 001"] = {
16069,
},
["Aparición de guardia vil ardiente"] = {
16074,
},
["Lanzar hacha"] = {
16075,
1249731,
},
["Maestro de Guerra desarmado Voone Pasivo"] = {
16076,
},
["Desaparición de Brasadivino"] = {
16078,
},
["Prueba de fuego"] = {
16086,
},
["Rugido pavoroso"] = {
16096,
},
["Invocar arañita de la cumbre"] = {
16103,
16416,
16453,
448106,
},
["Cristalizar"] = {
16104,
},
["Llamada del trueno"] = {
16120,
},
["En fase"] = {
16121,
16122,
},
["Invocador Puño Negro Emotexto preinvocación"] = {
16134,
16135,
},
["Invocando portal"] = {
16136,
16139,
},
["Cadáver detonante"] = {
16140,
16141,
},
["Gusanos de cadáver"] = {
16142,
},
["Fundir torio"] = {
16153,
16154,
},
["Enfoque elemental"] = {
16164,
},
["Maestría en relámpagos"] = {
16579,
16580,
16581,
16582,
},
["Rend Puño Negro monta"] = {
16167,
},
["Deseo de legitimación"] = {
16171,
},
["Enfoque totémico"] = {
16173,
},
["Sanación ancestral"] = {
16176,
},
["Purificación"] = {
16178,
1314190,
},
["Enfoque de las mareas"] = {
16179,
},
["Guía de la naturaleza"] = {
16180,
16196,
16198,
},
["Enfoque de sanación"] = {
16181,
},
["Ola de sanación mejorada"] = {
16182,
},
["Reencarnación mejorada"] = {
16184,
},
["Tótems restauradores"] = {
16187,
},
["Presteza de la Naturaleza"] = {
16188,
17116,
29274,
},
["Maestría totémica"] = {
16189,
},
["Dominio de las mareas"] = {
16194,
},
["Anim Congelar"] = {
16245,
},
["Golpes atronadores"] = {
16255,
},
["Tótems de guardián"] = {
16258,
},
["Tótems de mejoría"] = {
16259,
16295,
},
["Escudo de relámpagos mejorado"] = {
16261,
},
["Lobo fantasmal mejorado"] = {
16262,
},
["Armas elementales"] = {
16266,
},
["Hachas y mazas de dos manos"] = {
16269,
},
["Aturdir cadáver"] = {
16310,
},
["Toque de Vaelastrasz"] = {
16319,
},
["Invocar cadáver deshecho"] = {
16324,
},
["Invocar a Rend Puño Negro"] = {
16328,
},
["Defensa incorpórea"] = {
16331,
},
["Toque divino de Vaelastrasz"] = {
16332,
},
["Invocar aparición maliciosa"] = {
16334,
},
["Invocar aparición de cólera"] = {
16335,
},
["Crear caché de Mau'ari"] = {
16351,
},
["Aparición de Vaelastrasz"] = {
16354,
},
["Revocar petición de beneficio"] = {
16364,
16365,
},
["Bichos"] = {
16369,
},
["Cresas"] = {
16370,
},
["Ratas"] = {
16371,
},
["Protección cromática: Fuego"] = {
16373,
},
["Oci explota"] = {
16379,
},
["Protección cromática: Naturaleza"] = {
16391,
},
["Protección cromática: Escarcha"] = {
16392,
},
["Destierro de escama"] = {
16404,
},
["Escarabajos de la cripta"] = {
16418,
16594,
16795,
1220529,
},
["Confusión de escarabajo de la cripta"] = {
16420,
},
["Forma de dragón de Vaelastrasz"] = {
16421,
},
["Suicidio de escarabajo de la cripta Pasivo"] = {
16423,
},
["Suicidio de escarabajo de la cripta"] = {
16424,
},
["Alienígena mata a Sire"] = {
16426,
},
["Podredumbre negra"] = {
16448,
},
["Cresa babosa"] = {
16449,
1302838,
},
["Matar a esbirro de Urok"] = {
16452,
},
["Llamar a amigos"] = {
16457,
},
["Peste necrófaga"] = {
16458,
},
["Mordeduras degenerativas"] = {
16460,
},
["Disentería de babosa"] = {
16461,
},
["Transformación de Kirtonos"] = {
16467,
},
["Leche materna"] = {
16468,
},
["Urok invocado"] = {
16473,
},
["Crear reproductor de El Grajero"] = {
16474,
},
["Manía sangrienta"] = {
16487,
16488,
437713,
},
["Parentesco con el cardo"] = {
16499,
},
["Liberar al gatito de Winna"] = {
16502,
},
["Trampa para Sable corrupto"] = {
16507,
},
["Rugido intimidador"] = {
16508,
1242884,
},
["Corrupted Saber Visual (DND)"] = {
16510,
},
["Hemorragia"] = {
16511,
},
["Venenos inmundos"] = {
16513,
},
["Huargo avizor"] = {
16527,
},
["Destroy Totems (PT)"] = {
16529,
},
["Protección de Telabrasada"] = {
16530,
},
["Invocar esqueleto endeble"] = {
16531,
},
["Objeto Brasadivino visual"] = {
16532,
},
["Comienzo de Brasadivino"] = {
16533,
},
["Bonus de daño de Brasadivino"] = {
16534,
},
["Bastión"] = {
16538,
},
["Órdenes de Dientegore"] = {
16548,
},
["Muerte asfixiante"] = {
16555,
16563,
},
["Interrumpir huevo de El Grajero (RAUDO)"] = {
16556,
},
["Destruir lanza"] = {
16557,
16558,
},
["Esfumación de esbirros de Urok"] = {
16562,
},
["Bilis pútrida"] = {
16574,
16575,
},
["Prontitud elemental"] = {
16578,
},
["Elixir de Tragonublo"] = {
16591,
16593,
16595,
},
["Invocar zombi"] = {
16590,
},
["Bendición del Jefe de Guerra"] = {
16609,
355366,
1304594,
},
["Ocultafilo"] = {
16610,
},
["Fuerza de Agamaggan"] = {
16612,
},
["Golpe de relámpagos"] = {
1304536,
1310142,
1310516,
},
["Corazón de león"] = {
16617,
},
["Espíritu del viento"] = {
16618,
1255944,
1297994,
1317253,
},
["Misión: invocar parásito temporal muerto"] = {
16619,
},
["Punta de escudo de torio"] = {
16624,
},
["Misión: invocar parásito temporal n 2"] = {
16630,
},
["Misión: invocar parásito temporal n 3"] = {
16631,
},
["Aparición de Vaelan"] = {
16634,
},
["Carga rabiosa"] = {
16636,
19471,
22886,
26561,
460765,
460766,
460767,
1270802,
},
["Aumentar daño por Naturaleza 34"] = {
16638,
},
["Piedra de pulir densa"] = {
16639,
},
["Contrapeso denso"] = {
16640,
},
["Piedra de afilar densa"] = {
16641,
},
["Pip es Perspicaz"] = {
16710,
},
["Despellejador de Pip"] = {
16718,
},
["Invocar generador Pip"] = {
16721,
},
["Durability Damage (PT)"] = {
16722,
},
["Preparar rifle"] = {
16723,
},
["Maestría Arcana"] = {
16734,
16735,
16736,
16737,
16738,
},
["Pip asignador de misiones activado"] = {
16743,
},
["Sacar rifle"] = {
16756,
},
["Alcance ártico"] = {
16757,
},
["Cosquilla de Warosh"] = {
16771,
},
["Disparo de mortero"] = {
16786,
},
["Teletransporte de Warosh"] = {
16787,
},
["Inquina furiosa"] = {
16791,
16792,
},
["Transformación de Warosh"] = {
16801,
},
["Conflagración"] = {
461216,
},
["Copy of Simple Teleport"] = {
16807,
},
["Aparición de babosa bílica"] = {
16809,
},
["Cólera mejorada"] = {
16814,
1302521,
},
["Alcance de la naturaleza"] = {
16819,
},
["Fuego lunar mejorado"] = {
16821,
},
["Cambio de forma natural"] = {
16833,
},
["Espinas mejoradas"] = {
16836,
16839,
16840,
},
["Resplandor lunar"] = {
16845,
},
["Fuego estelar mejorado"] = {
16850,
24480,
},
["Agresión feral"] = {
16858,
16859,
16860,
16861,
16862,
},
["Aparición de babosas bílicas"] = {
16865,
},
["Gracia de la Naturaleza"] = {
16880,
},
["Elixir de los gigantes"] = {
16883,
},
["Agilidad VIII"] = {
16885,
},
["Armadura IV"] = {
16887,
},
["Intelecto IX"] = {
16888,
},
["Elixir Arcano superior"] = {
16889,
},
["Regeneración IV"] = {
16890,
},
["Furia de luna"] = {
16896,
},
["Armas naturales"] = {
16902,
16903,
16904,
16905,
16906,
},
["Raíces enredadoras mejorado"] = {
16918,
},
["Pellejo grueso"] = {
16929,
19609,
1306459,
},
["Impacto brutal"] = {
16940,
},
["Garras afiladas"] = {
16942,
},
["Instinto feral"] = {
16947,
},
["Frenesí sangriento"] = {
16953,
16958,
16959,
403352,
412507,
445285,
},
["Triturar mejorado"] = {
16966,
16968,
},
["Golpes depredadores"] = {
16972,
},
["Carga feral (oso)"] = {
16979,
},
["Furia salvaje"] = {
16998,
},
["Presteza feral"] = {
17002,
24867,
},
["Corazón de lo Salvaje"] = {
17003,
},
["Líder de la manada"] = {
17007,
24932,
},
["Vudú"] = {
17009,
},
["Devorar magia"] = {
19737,
19738,
19739,
},
["Agilidad de Agamaggan"] = {
17013,
},
["Fragmentos óseos"] = {
17014,
},
["Aguardiente Nevada"] = {
17205,
},
["Maestro forjador de espadas"] = {
17039,
364164,
},
["Maestro forjador de martillos"] = {
17040,
364167,
},
["Maestro forjador de hachas"] = {
17041,
364165,
},
[" Maestro forjador de espadas"] = {
17042,
},
[" Maestro forjador de hachas"] = {
17043,
},
[" Maestro forjador de martillos"] = {
17044,
},
["Aumentar reputación"] = {
27290,
434475,
434486,
},
["Marca de lo Salvaje mejorada"] = {
17050,
17051,
17053,
17054,
17055,
},
["Descomposición"] = {
17052,
},
["Furor"] = {
17056,
17057,
17099,
1238181,
},
["Enfoque de la Naturaleza"] = {
17063,
},
["Invocar gusanos pútridos"] = {
17064,
},
["Naturalista"] = {
17069,
},
["Recrecimiento mejorado"] = {
17074,
},
["Enfurecer mejorado"] = {
17079,
17080,
17081,
17082,
},
["Oso cardo liberado por el jugador"] = {
17085,
},
["Aliento"] = {
1297517,
},
["Don de la naturaleza"] = {
17104,
},
["Rejuvenecimiento mejorado"] = {
17111,
},
["Polvo de incendiaria Magatha"] = {
17117,
},
["Sutileza"] = {
17118,
23545,
},
["Tranquilidad mejorada"] = {
17123,
},
["Trampa de la muñeca de Pamela"] = {
17132,
},
["Trampa de escrito mohoso"] = {
17134,
19150,
},
["Onyxia Trans"] = {
17136,
},
["Teletransportarse a Haleh"] = {
17159,
},
["Teletransportarse a Mazthoril"] = {
17160,
},
["Invocar elemental de agua"] = {
17162,
},
["Retirar yeti mecánico"] = {
17163,
},
["Vuelo Azul"] = {
17167,
467360,
},
["Voluntad de Haleh"] = {
17168,
},
["Invocar escarabajo carroñero"] = {
17169,
},
["Disparo de las Sombras"] = {
29632,
},
["Audacia de Álex"] = {
17178,
},
["Torio encantado"] = {
17180,
},
["Cuero encantado"] = {
17181,
},
["¡Ras se vuelve un niño!"] = {
17186,
},
["Sangrevida de Murmuhielo"] = {
17189,
},
["Muñeco de Ras Murmuhielo visual"] = {
17190,
},
["Llamada del héroe"] = {
17200,
},
["Vengar"] = {
17202,
},
["Mejorar Zigurat"] = {
17225,
17226,
},
["Levantar escarabajo muerto"] = {
17235,
},
["Poseer"] = {
17250,
23307,
403858,
},
["Sobrecrecimiento"] = {
17245,
446394,
},
["Poseído"] = {
17246,
},
["Res ángel de la Resurrección"] = {
17251,
},
["Mordedura"] = {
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
["Crear calavera resonadora"] = {
17269,
},
["Crear polvo óseo"] = {
17270,
},
["Fuego de cañón"] = {
1231639,
1233924,
1233926,
1233927,
},
["Encantar Anales de Villa Darrow"] = {
17285,
},
["Noquear"] = {
17307,
},
["Invocar espíritu de Villa Darrow"] = {
17310,
},
["Asesino de no-muertos 81"] = {
17319,
},
["Aumentar sanación 84"] = {
17320,
},
["Aparición de espíritu"] = {
17321,
},
["Alcance de las sombras"] = {
17322,
},
["Matanza de bestias 132"] = {
17324,
},
["Partículas de espíritu"] = {
17327,
},
["Efecto de portal: Ventormenta"] = {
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
["El Alba Argenta"] = {
17351,
473666,
473687,
},
["Golpe de tormenta"] = {
17364,
410156,
},
["Libertad de alma"] = {
17370,
},
["Aumentar sanación 44"] = {
17371,
},
["Efecto de Libertador de Egan"] = {
17372,
},
["Aturdimiento de transformación Balnazzar"] = {
17398,
},
["Ilusión permanente caballero de la Muerte"] = {
17400,
},
["Invocar alma liberada"] = {
17408,
},
["Invocar guardaenjambre Anubisath"] = {
17430,
},
["Invocar guerrero Anubisath"] = {
17431,
},
["Burbujas de aire"] = {
17441,
17442,
17443,
17775,
18733,
},
["Invocar esfera de oráculo"] = {
17449,
},
["Reputación - forjador de armas"] = {
17451,
17452,
},
["Asesino de no-muertos 75"] = {
17457,
},
["Levantar a muerto"] = {
28353,
1220687,
1253408,
1259104,
1262023,
1303266,
},
["Matanza de bestias 48"] = {
17482,
},
["Conocimiento ancestral"] = {
17485,
},
["Blasón de reprensión"] = {
17496,
},
["Oleada de fuerza"] = {
17499,
},
["Enraizar Pasivo"] = {
17507,
},
["Asesino de no-muertos 108"] = {
17508,
},
["Flautín de la llama flameante"] = {
17512,
},
["Enfocador vítreo"] = {
17529,
},
["Ilusión permanente cerdo"] = {
17533,
},
["Protección contra lo Arcano"] = {
21893,
},
["Aceite de escama pétrea"] = {
17551,
},
["Receta: poción de sanación sublime"] = {
17586,
},
["Efecto de portal: Forjaz"] = {
17607,
},
["Efecto de portal: Darnassus"] = {
17608,
},
["Efecto de portal: Orgrimmar"] = {
17609,
1325717,
},
["Efecto de portal: Cima del Trueno"] = {
17610,
},
["Efecto de portal: Entrañas"] = {
17611,
},
["Armadura aumentada 400"] = {
17617,
},
["Piedra de alquimista"] = {
21399,
21400,
},
["Reputación - Castel Darrow"] = {
17621,
17681,
},
["Fantasmas de Castel Darrow"] = {
17622,
},
["Invocar cría de Onyxia"] = {
17646,
20172,
},
["Crear aparicionador de Onyxia"] = {
17647,
},
["Rendirse"] = {
17648,
},
["Aceptar rendición"] = {
17649,
},
["Proyección de imagen"] = {
17651,
},
["Invocar proyecciones espectrales"] = {
17653,
},
["Perturbar mortero"] = {
17671,
},
["Invocar esencia espectral"] = {
17672,
},
["Forma de sombra visual"] = {
17673,
},
["Inmune: daño físico"] = {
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
["Desaparición de combatientes espectrales"] = {
17678,
},
["Trampa de marisco"] = {
17679,
},
["Desaparición de espíritu"] = {
17680,
},
["Sanación completa"] = {
17683,
25840,
461992,
1222426,
1229013,
1265771,
1302510,
},
["Aumentar daño por Fuego 39"] = {
17684,
},
["Tiempo finalizado"] = {
17691,
},
["Summon Darrowshire Poltergeist (DND)"] = {
17694,
},
["Golpe crítico aumentado 10"] = {
17713,
},
["Erupción"] = {
458407,
},
["Sufrimiento"] = {
17736,
17753,
17754,
17755,
},
["Viscerálico"] = {
17737,
},
["Enfermedad"] = {
1290235,
},
["Peón durmiendo"] = {
17743,
},
["Forzar objetivo: patada"] = {
17744,
},
["Aumentar daño por Fuego 23"] = {
17747,
},
["Patear peón"] = {
17748,
},
["Prólogo de patear peón"] = {
17749,
},
["Consumir Sombras"] = {
17776,
17855,
17856,
17857,
17859,
17860,
},
["Ira del yelmo cabeza de lobo"] = {
17769,
29941,
},
["Energía del yelmo cabeza de lobo"] = {
17770,
29940,
},
["Esparcir"] = {
17772,
17774,
},
["Crear comisión"] = {
17777,
},
["Cataclismo"] = {
17778,
},
["Concentración vil"] = {
17783,
},
["Aterrar"] = {
17788,
},
["Descarga de las sombras mejorada"] = {
17793,
},
["Corrupción mejorada"] = {
17810,
24486,
},
["Inmolar mejorado"] = {
17815,
17833,
17834,
17835,
17836,
},
["Aumentar daño por Naturaleza 29"] = {
17819,
},
["Aumentar daño Arcano 23"] = {
17821,
},
["Aumentar daño Arcano 24"] = {
17822,
},
["Aumentar daño Arcano 26"] = {
17823,
},
["Aumentar daño Arcano 27"] = {
17824,
},
["Aumentar daño Arcano 29"] = {
17825,
},
["Aumentar daño Arcano 30"] = {
17826,
},
["Aumentar daño Arcano 31"] = {
17827,
},
["Aumentar daño Arcano 33"] = {
17828,
},
["Aumentar daño Arcano 34"] = {
17829,
},
["Aumentar daño Arcano 36"] = {
17830,
},
["Aumentar daño Arcano 37"] = {
17832,
},
["Aumentar daño Arcano 39"] = {
17837,
},
["Aumentar daño Arcano 40"] = {
17838,
},
["Aumentar daño Arcano 41"] = {
17839,
},
["Aumentar daño Arcano 43"] = {
17840,
},
["Aumentar daño Arcano 44"] = {
17841,
},
["Aumentar daño Arcano 46"] = {
17842,
},
["Aumentar daño Arcano 47"] = {
17844,
},
["Aumentar daño Arcano 49"] = {
17845,
},
["Aumentar daño Arcano 50"] = {
17846,
},
["Aumentar daño Arcano 51"] = {
17847,
},
["Aumentar daño Arcano 53"] = {
17848,
},
["Aumentar daño Arcano 54"] = {
17849,
},
["Portal de las Sombras"] = {
17863,
17939,
17943,
17944,
17946,
17948,
17950,
28383,
28384,
},
["Aumentar daño por Fuego 24"] = {
17866,
},
["Aumentar daño por Fuego 26"] = {
17867,
},
["Aumentar daño por Fuego 27"] = {
17868,
},
["Aumentar daño por Fuego 30"] = {
17869,
},
["Aumentar daño por Fuego 31"] = {
17870,
},
["Aumentar daño por Fuego 33"] = {
17871,
},
["Aumentar daño por Fuego 34"] = {
17872,
},
["Aumentar daño por Fuego 36"] = {
17873,
},
["Aumentar daño por Fuego 37"] = {
17874,
},
["Aumentar daño por Fuego 40"] = {
17875,
},
["Aumentar daño por Fuego 41"] = {
17876,
},
["Aumentar daño por Fuego 43"] = {
17878,
},
["Aumentar daño por Fuego 44"] = {
17879,
},
["Aumentar daño por Fuego 46"] = {
17880,
},
["Aumentar daño por Fuego 47"] = {
17881,
},
["Aumentar daño por Fuego 49"] = {
17882,
},
["Aumentar daño por Fuego 50"] = {
17884,
},
["Aumentar daño por Fuego 51"] = {
17885,
},
["Aumentar daño por Fuego 53"] = {
17886,
},
["Aumentar daño por Fuego 54"] = {
17887,
},
["Alcance destructivo"] = {
17917,
},
["Llamas agonizantes"] = {
17927,
},
["Tormenta de brasas"] = {
17954,
},
["Ruina"] = {
17959,
},
["Trampa de huesos de kodo"] = {
17960,
},
["Ilusión Escarlata"] = {
1231929,
},
["Mella hendida"] = {
17963,
25174,
},
["Aumentar daño por Naturaleza 23"] = {
17987,
},
["Aumentar daño por Naturaleza 24"] = {
17988,
},
["Aumentar daño por Naturaleza 26"] = {
17989,
},
["Aumentar daño por Naturaleza 27"] = {
17990,
},
["Aumentar daño por Naturaleza 30"] = {
17991,
},
["Aumentar daño por Naturaleza 31"] = {
17992,
},
["Aumentar daño por Naturaleza 33"] = {
17993,
},
["Aumentar daño por Naturaleza 36"] = {
17994,
},
["Aumentar daño por Naturaleza 37"] = {
17995,
},
["Aumentar daño por Naturaleza 39"] = {
17996,
},
["Aumentar daño por Naturaleza 40"] = {
17997,
},
["Aumentar daño por Naturaleza 41"] = {
17998,
},
["Aumentar daño por Naturaleza 43"] = {
17999,
},
["Aumentar daño por Naturaleza 44"] = {
18000,
},
["Aumentar daño por Naturaleza 46"] = {
18001,
},
["Aumentar daño por Naturaleza 47"] = {
18002,
},
["Aumentar daño por Naturaleza 49"] = {
18003,
},
["Aumentar daño por Naturaleza 50"] = {
18004,
},
["Aumentar daño por Naturaleza 51"] = {
18005,
},
["Aumentar daño por Naturaleza 53"] = {
18006,
},
["Aumentar daño por Naturaleza 54"] = {
18007,
},
["Aumentar daño de las Sombras 26"] = {
18008,
},
["Aumentar daño de las Sombras 27"] = {
18009,
},
["Aumentar daño de las Sombras 29"] = {
18010,
},
["Aumentar daño de las Sombras 30"] = {
18011,
},
["Aumentar daño de las Sombras 31"] = {
18012,
},
["Aumentar daño de las Sombras 33"] = {
18013,
},
["Aumentar daño de las Sombras 34"] = {
18014,
},
["Aumentar daño de las Sombras 36"] = {
18015,
},
["Aumentar daño de las Sombras 37"] = {
18016,
},
["Aumentar daño de las Sombras 39"] = {
18017,
},
["Aumentar daño de las Sombras 40"] = {
18018,
},
["Aumentar daño de las Sombras 41"] = {
18019,
},
["Aumentar daño de las Sombras 43"] = {
18020,
},
["Aumentar daño de las Sombras 44"] = {
18021,
},
["Aumentar daño de las Sombras 46"] = {
18022,
},
["Aumentar daño de las Sombras 47"] = {
18023,
},
["Aumentar daño de las Sombras 49"] = {
18024,
},
["Aumentar daño de las Sombras 50"] = {
18025,
},
["Aumentar daño de las Sombras 51"] = {
18026,
},
["Aumentar daño de las Sombras 53"] = {
18027,
},
["Aumentar daño de las Sombras 54"] = {
18028,
},
["Aumentar sanación 35"] = {
18029,
25067,
},
["Aumentar sanación 37"] = {
18030,
},
["Aumentar sanación 40"] = {
18031,
},
["Aumentar sanación 42"] = {
18032,
},
["Aumentar sanación 46"] = {
18033,
},
["Aumentar sanación 48"] = {
18034,
},
["Aumentar sanación 51"] = {
18035,
},
["Aumentar sanación 55"] = {
18036,
22748,
},
["Aumentar sanación 57"] = {
18037,
},
["Aumentar sanación 59"] = {
18038,
},
["Aumentar sanación 62"] = {
18039,
},
["Aumentar sanación 64"] = {
18040,
},
["Aumentar sanación 66"] = {
18041,
},
["Aumentar sanación 68"] = {
18042,
},
["Aumentar sanación 70"] = {
18043,
},
["Aumentar sanación 73"] = {
18044,
},
["Aumentar sanación 75"] = {
18045,
},
["Aumentar sanación 77"] = {
18046,
},
["Aumentar sanación 79"] = {
18047,
},
["Aumentar sanación 81"] = {
18048,
},
["Poder de ataque 200"] = {
18060,
},
["Esquivar aumentado 8"] = {
18062,
},
["Parar aumentado 5"] = {
18063,
},
["Bloqueo aumentado 20"] = {
18064,
},
["Probabilidad de golpe aumentada 10"] = {
18066,
},
["Matanza de bestias 45"] = {
18067,
},
["Armadura aumentada 270"] = {
18068,
},
["Armadura aumentada 160"] = {
18069,
},
["Ácido perforatierra"] = {
18070,
},
["Asesino de no-muertos 30"] = {
18074,
1298407,
},
["Matanza de bestias 72"] = {
18076,
},
["Matanza de demonios 33"] = {
18079,
},
["Matanza de bestias 21"] = {
18080,
},
["Matanza de demonios 78"] = {
18087,
},
["Ocaso"] = {
18094,
},
["Asesino de no-muertos 45"] = {
18098,
},
["Matanza de bestias 39"] = {
18109,
},
["Transformación estudiantes de sala de observación"] = {
18110,
},
["Limpieza de manifestación"] = {
18113,
},
["Transformación de sala de observación de estudiantes - Efecto"] = {
18115,
},
["Gárgola de Kirtonos Pasivo"] = {
18116,
},
["Secuelas"] = {
18119,
},
["Fruta del sol bendita"] = {
18125,
},
["Descarga de fuego mejorada"] = {
18126,
18127,
},
["Latigazo doloroso mejorado"] = {
18128,
18129,
},
["Devastación"] = {
18130,
},
["Intensidad"] = {
18135,
},
["Guardia de las Sombras"] = {
19331,
459709,
466269,
},
["GM Only ON"] = {
18139,
},
["Zumo de fruta del sol bendita"] = {
18141,
},
["Transformación en campesino"] = {
18142,
},
["Forzar objetivo: patada con impacto"] = {
18145,
},
["Kombobulador kodo"] = {
18172,
18269,
18362,
18377,
18793,
},
["Invocar devastador no-muerto"] = {
18166,
},
["Maldición de debilidad mejorada"] = {
18179,
18180,
18181,
},
["Transfusión de vida mejorada"] = {
18182,
},
["Suicidio de sirenas"] = {
18184,
},
["Armadura aumentada 180"] = {
18188,
},
["Armadura aumentada 140"] = {
18190,
},
["Aguante aumentado"] = {
18191,
25661,
},
["Agilidad aumentada"] = {
18192,
},
["Espíritu aumentado"] = {
18193,
},
["Regeneración de maná"] = {
18194,
},
["Armadura aumentada 220"] = {
18195,
},
["Asesino de no-muertos 66"] = {
18198,
},
["Matanza de bestias 24"] = {
18201,
},
["Matanza de bestias 60"] = {
18207,
},
["Test crecimiento"] = {
18209,
},
["Test de reducción"] = {
18210,
},
["Matanza de demonios 99"] = {
18212,
},
["Alcance macabro"] = {
18218,
},
["Regeneración de salud"] = {
18222,
},
["Artesano pescador"] = {
18249,
},
["Artesano cocinero"] = {
18261,
},
["Llamar a Tirosangre"] = {
18262,
},
["Maestría de las Sombras"] = {
18271,
},
["Armadura aumentada 210"] = {
18281,
},
["Hechizo muñeco"] = {
18282,
},
["Maldición de agotamiento mejorada"] = {
18310,
18311,
18312,
18313,
},
["Grito incapacitador"] = {
18328,
},
["Encantado"] = {
18347,
},
["Poltergeist Periodic Schedule (DND)"] = {
18348,
},
["Poltergeist Periodic (DND)"] = {
18349,
},
["Crear Gambito del Alba"] = {
18367,
},
["Raíz de Aynasha"] = {
18373,
},
["Flecha de Aynasha"] = {
18375,
},
["Poltergeist Despawn (DND)"] = {
18380,
},
["Golpe crítico con hechizos aumentado"] = {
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
["daño5"] = {
18389,
},
["daño6"] = {
18390,
},
["Ráfaga de velocidad"] = {
18391,
25184,
},
["Disparo desmontador"] = {
18395,
},
["Madeja de paño rúnico"] = {
18401,
},
["Cinturón de paño rúnico"] = {
18402,
},
["Silenciado: patada"] = {
18425,
},
["Agresión"] = {
18427,
},
["Ronda dracónica"] = {
18430,
},
["Activador de muñeco 2"] = {
18433,
},
["Incinerar"] = {
18459,
19396,
19397,
415750,
},
["Purgar Esfumarse"] = {
18461,
},
["Meditación Arcana"] = {
18462,
},
["Contrahechizo - Silenciado"] = {
1324401,
1329553,
},
["Invocar esbirro"] = {
18476,
},
["Ira rabiosa"] = {
18499,
},
["Sacudida de alas"] = {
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
["Furia divina"] = {
18530,
},
["Ritual de fatalidad"] = {
20700,
},
["Efecto de Ritual de fatalidad"] = {
18541,
},
["Ultravelocidad"] = {
18546,
448828,
},
["Fuerza mental"] = {
18551,
},
["Venda de paño rúnico"] = {
18629,
18631,
},
["Venda de paño rúnico gruesa"] = {
18630,
},
[" Venda de paño rúnico gruesa"] = {
18632,
},
["Muñeco-diana - Evento 001"] = {
18634,
},
["Invocar a Marduk el Negro"] = {
18650,
},
["Animar mortero"] = {
18655,
},
["Filacteria de Araj"] = {
18661,
},
["Corromper a Rutagrana"] = {
18666,
},
["Todas las resistencias aumentadas 01"] = {
18672,
},
["Todas las resistencias aumentadas 02"] = {
18673,
},
["Todas las resistencias aumentadas 03"] = {
18674,
},
["Todas las resistencias aumentadas 04"] = {
18675,
},
["Todas las resistencias aumentadas 05"] = {
18676,
},
["Todas las resistencias aumentadas 06"] = {
18677,
},
["Todas las resistencias aumentadas 07"] = {
18678,
},
["Todas las resistencias aumentadas 08"] = {
18679,
},
["Todas las resistencias aumentadas 09"] = {
18680,
},
["Todas las resistencias aumentadas 10"] = {
18681,
},
["Todas las resistencias aumentadas 11"] = {
18682,
},
["Todas las resistencias aumentadas 12"] = {
18683,
},
["Todas las resistencias aumentadas 13"] = {
18684,
},
["Todas las resistencias aumentadas 14"] = {
18685,
},
["Todas las resistencias aumentadas 15"] = {
18686,
},
["Todas las resistencias aumentadas 16"] = {
18687,
},
["Todas las resistencias aumentadas 17"] = {
18688,
},
["Todas las resistencias aumentadas 18"] = {
18689,
},
["Todas las resistencias aumentadas 19"] = {
18690,
},
["Todas las resistencias aumentadas 20"] = {
18691,
},
["Piedra de salud mejorada"] = {
18692,
18693,
},
["Diablillo mejorado"] = {
18694,
},
["Abrazo demoníaco"] = {
18697,
},
["Maldición del maestro oscuro"] = {
18702,
},
["Cauce de salud mejorado"] = {
18703,
},
["Abisario mejorado"] = {
18705,
},
["Maestro invocador"] = {
18709,
},
["Vitalidad vil"] = {
18731,
},
["Blue Dragon Immunity (PT)"] = {
18747,
},
["Sayaad con mejora"] = {
18754,
},
["Conjurador maestro"] = {
18757,
18758,
},
["Piedra de fuego mejorada"] = {
18767,
18768,
},
["Poder profano"] = {
18769,
},
["Piedra de hechizo mejorada"] = {
18774,
18775,
},
["Tirion joven"] = {
18794,
},
["Peón durmiendo (emotexto aturdido)"] = {
18795,
},
["Test de Luz"] = {
18800,
},
["TESTT"] = {
18801,
},
["Sufrimiento de Taelan"] = {
18810,
},
["Efecto de sufrimiento de Taelan"] = {
18811,
},
["Perspicacia"] = {
1299796,
},
["Subyugar demonio mejorado"] = {
18821,
18822,
18823,
18824,
18825,
},
["Terror de agonía mejorado"] = {
18827,
},
["Diablo"] = {
18873,
},
["Muñeco-diana - Evento 002"] = {
18907,
},
["Disipar tormenta de arena"] = {
18908,
},
["Activar silítido"] = {
18936,
},
["Ataque doble"] = {
18941,
18943,
19194,
19817,
19818,
469122,
469123,
},
["El cuerno de león de Ventormenta"] = {
18946,
},
["Detección de invisibilidad y sigilo"] = {
18950,
368431,
1233736,
1234196,
},
["Partículas de espíritu (verdes)"] = {
18951,
},
["Espera de Ranshalla"] = {
18953,
},
["Desovación de Ranshalla"] = {
18954,
},
["Trampa de la antorcha de Ranshalla"] = {
18955,
1312128,
},
["Eliminar agro de rata"] = {
18959,
18967,
},
["Teletransporte a: Claro de la Luna"] = {
19027,
},
["Muerte de Taelan"] = {
18969,
},
["Autoaturdimiento (solo visual)"] = {
18970,
},
["Mensaje para el Gran Inquisidor"] = {
18971,
},
["Mensaje de Tition para Isillien"] = {
18973,
},
["Autorresurrección"] = {
18976,
},
["Escarcha"] = {
367071,
1306518,
},
["Resistir al silencio 05"] = {
18985,
},
["Espíritu de Garraluna"] = {
18986,
},
["Crear paquete de reliquia"] = {
18988,
},
["Trampa del altar de Ranshalla"] = {
18993,
},
["Ranshalla: vincular lechúcico salvaje"] = {
18994,
},
["Montar kodo"] = {
18995,
18996,
},
["Mensaje de Tition para Isillien 002"] = {
18997,
},
["Invocar cráneo humano"] = {
19031,
},
["Lanzar cráneo humano"] = {
19032,
},
["Llamada al can de añublo"] = {
19033,
},
["Pellejo basto curtido"] = {
19047,
},
["Refuerzo para armadura basto"] = {
19058,
},
["Invocar alma conquistada"] = {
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
["Bolsa de demonio Xabraxxis"] = {
19127,
},
["Temblor monumental"] = {
19129,
},
["Avatar"] = {
19135,
24646,
},
["Descarga tormentosa"] = {
20685,
},
["Matanza de humanoides"] = {
19151,
19152,
19153,
456361,
},
["Golpes salvajes"] = {
19159,
},
["Patrón: leotardos volcánicos"] = {
19169,
},
["Atrapar"] = {
19184,
19185,
465230,
},
["Odio al 90%"] = {
19195,
},
["Oleada"] = {
19196,
25787,
464250,
},
["Patrón: guanteletes de demosaurio"] = {
19204,
},
[" Patrón: capa de escamas de Onyxia"] = {
19213,
},
["Oleada 2"] = {
19223,
},
["Zerguezno"] = {
19226,
19227,
},
["Cortar alas mejorado"] = {
19228,
19229,
},
["Panda"] = {
19230,
},
["Trampas inteligentes"] = {
19239,
},
["Bloqueo de hechizo"] = {
19648,
19650,
},
["Superviviente"] = {
19255,
},
["Disuasión"] = {
19263,
},
["Aliento de lava"] = {
444680,
444682,
},
["Fingir muerte mejorado"] = {
19286,
19287,
},
["Pies de plomo"] = {
19290,
},
["Contraataque"] = {
19306,
20909,
20910,
1242634,
},
["Mordedura sañosa"] = {
19319,
1263129,
},
["Castigar"] = {
19337,
},
["MHTest03"] = {
19362,
},
["Pisotón en la tierra"] = {
19364,
462259,
1310189,
},
["Invocar Fustamusgo infectado"] = {
19368,
},
["Instinto asesino"] = {
19370,
},
["Tácticas de supervivencia"] = {
19376,
},
["Matanza de bestias 33"] = {
19380,
},
["Especialización cuerpo a cuerpo"] = {
19381,
19382,
19383,
19384,
19385,
},
["Invocar príncipe de lava"] = {
19392,
},
["Invocar cofre de Gordunni (BASURA)"] = {
19394,
},
["Trampa Gordunni"] = {
19395,
},
["Disparo de conmoción mejorado"] = {
19407,
19410,
22915,
24465,
28445,
1324511,
},
["Pánico"] = {
1230576,
},
["Bomba de lava"] = {
19411,
20474,
},
["Eficacia"] = {
19416,
},
["Marca del cazador mejorada"] = {
19421,
},
["Ataques letales"] = {
19426,
},
["Disparo de puntería"] = {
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
["Botas de tela lunar"] = {
19435,
19437,
},
["Desaparición de bomba de lava"] = {
19436,
},
["Frenesí"] = {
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
["Huevo de Colmen'Zora"] = {
19453,
},
["Disparo arcano mejorado"] = {
19454,
},
["Avispa de Colmen'Zora"] = {
19459,
},
["Tromba"] = {
19461,
},
["Picadura de serpiente mejorada"] = {
19464,
24467,
},
["Hechizo de estatua naga"] = {
19473,
},
["Sangre mácula"] = {
19661,
19662,
19663,
19664,
},
["Paranoia"] = {
19481,
},
["Teletransporte de mayordomo visual"] = {
19484,
},
["Disparos mortales"] = {
19485,
},
["Impulso antimagia"] = {
19492,
29462,
29463,
},
["Ojo de halcón"] = {
19498,
},
["Aura de alimaña enfermiza"] = {
19502,
},
["Especialización en armas a distancia"] = {
19507,
442891,
},
["Activador de Enfurecer"] = {
19515,
},
["Teletransporte de mayordomo"] = {
19527,
},
["Aspecto del mono mejorado"] = {
19549,
},
["Aspectos mortales"] = {
19552,
},
["Ojos de la bestia mejorado"] = {
19557,
19558,
},
["Invocar a Rechinador"] = {
19561,
},
["Salero"] = {
19567,
},
["Partir"] = {
19569,
19570,
},
["Destruir magneto fantasma"] = {
19571,
},
["Aliviar mascota mejorado"] = {
19572,
},
["Cólera de las bestias"] = {
19574,
1310831,
},
["Vínculo de espíritu"] = {
20917,
20926,
24592,
1231854,
1231855,
1231858,
1231859,
},
["Entrenamiento de robustez"] = {
19583,
},
["Disciplina de las bestias"] = {
19590,
},
["Deflagración de huevo"] = {
19593,
},
["Presteza bestial"] = {
19596,
},
["Furia de las bestias"] = {
19603,
19605,
19606,
19607,
19608,
},
["Efecto de furia de las bestias"] = {
19604,
},
["Desaparición de taumaturgo"] = {
19614,
},
["Furia desatada"] = {
19616,
1310735,
},
["Invocar llamas"] = {
19629,
},
["Incitar llamas"] = {
19635,
},
["Fuego creciente"] = {
19636,
},
["Llave esqueleto de plata"] = {
19666,
},
["Llave esqueleto dorada"] = {
19667,
},
["Llave esqueleto de veraplata"] = {
19668,
},
["Llave esqueleto de arcanita"] = {
19657,
19669,
},
["Carga feral"] = {
19675,
414920,
414921,
414923,
414925,
1238122,
1238124,
},
["Matanza de bestias 18"] = {
19691,
},
["Bien alimentado"] = {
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
["Odio al 50%"] = {
19707,
},
["Resucitar soldado"] = {
19721,
},
["Invocar soldado de caballería Escarlata"] = {
19722,
},
["Muñeco-diana avanzado: Evento 003"] = {
19723,
},
["Código de tropista"] = {
19749,
},
["Arco de Aynasha"] = {
19767,
},
["Caravana Gizelton"] = {
19768,
19770,
},
["Mordedura serrada"] = {
19771,
},
["Fuego elemental"] = {
19773,
20563,
},
["Armadura aumentada 110"] = {
19787,
},
["Pólvora densa"] = {
19788,
},
["Crear antorcha de reprensión"] = {
19797,
},
["Invocar dragonizo de arcanita"] = {
19802,
27602,
},
["Dragonizo de arcanita"] = {
23052,
23074,
},
["Autolastimarse"] = {
19806,
},
["Efecto del muñeco-diana magistral"] = {
19808,
},
["Muñeco-diana magistral pasivo"] = {
19809,
},
["Autolastimarse al aparecer"] = {
19810,
},
["Destrozar"] = {
19820,
22689,
409828,
465483,
},
["Bomba Arcana"] = {
466357,
},
["Invocar legionario Alanegra"] = {
19826,
},
["Invocar mago Alanegra"] = {
19827,
},
["Invocar dragauro Garramortal"] = {
19828,
},
["Orbe de dragón"] = {
19869,
23021,
462518,
1233003,
},
["Grito intimidador mejorado"] = {
19870,
19871,
24456,
},
["Destruir huevo"] = {
19873,
},
["Rastrear demonios"] = {
19878,
},
["Rastrear dragonantes"] = {
19879,
},
["Rastrear elementales"] = {
19880,
},
["Rastrear gigantes"] = {
19882,
},
["Rastrear no-muertos"] = {
19884,
},
["Rastrear lo oculto"] = {
19885,
},
["daño7"] = {
19901,
},
["Test Enchant Weapon Flame"] = {
19927,
},
["Autopacificación"] = {
19951,
440108,
1237720,
},
["Fuerza excelente"] = {
19984,
},
["Espíritu excelente"] = {
19986,
},
["Estadísticas superiores"] = {
19988,
},
["Agilidad excelente"] = {
19989,
},
["Aguante sublime"] = {
19990,
},
["Intelecto sublime"] = {
19991,
},
["Resistencia superior"] = {
19992,
},
["Windsor Dismisses Horse DND"] = {
20000,
},
["Mercutio Horse Dummy DND"] = {
20001,
},
["Intelecto 15"] = {
20002,
},
["Espíritu 15"] = {
20003,
},
["Llamas engullidoras"] = {
1297589,
},
["Efecto de inmunidad: irritar"] = {
20027,
},
["Pimpollo Tammra"] = {
20041,
},
["Bendición de poderío mejorada"] = {
20042,
20045,
20046,
20047,
20048,
},
["Aura de reprensión mejorada"] = {
20091,
20092,
},
["Oración"] = {
20101,
},
["MB solo desactivado"] = {
20114,
},
["MB solo activado"] = {
20115,
},
["Consagración"] = {
437884,
},
["Convicción"] = {
20117,
},
["Baluarte"] = {
20127,
20128,
},
["Aura de devoción mejorada"] = {
20138,
},
["Beneficio de Fuego de banda"] = {
20173,
},
["Favor del Guardián"] = {
20174,
},
["Expiación"] = {
20177,
20178,
1326084,
},
["Sentencia de Luz"] = {
28775,
},
["Bendición de salvación mejorada"] = {
20194,
20195,
},
["Especialización en armas de una mano"] = {
20196,
},
["Vara de arcanita"] = {
20201,
},
["Enfoque espiritual"] = {
20205,
},
["Iluminación"] = {
20210,
20272,
1310908,
},
["Ingeniero gnómico"] = {
20219,
},
["Ingeniería gnómica"] = {
20220,
},
["ingeniería goblin"] = {
20221,
},
["Ingeniero goblin"] = {
20222,
},
["Sellos mejorados"] = {
20224,
},
["Agro"] = {
20226,
22701,
22764,
22765,
},
["Represalias"] = {
20230,
20240,
22857,
22858,
},
["Luz sanadora"] = {
20237,
},
["Bendición de sabiduría mejorada"] = {
20244,
20245,
},
["Destello de Luz mejorado"] = {
20249,
20250,
20251,
},
["Interceptar"] = {
20252,
20616,
20617,
27577,
27826,
427745,
},
["Aturdimiento de Interceptar"] = {
20253,
20615,
427746,
},
["Aura de concentración mejorada"] = {
20254,
},
["Intelecto divino"] = {
20257,
},
["Fuerza divina"] = {
20262,
},
["Invocar jugador"] = {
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
["Sello del cruzado mejorado"] = {
20335,
20336,
20337,
},
["Sentencia duradera"] = {
20359,
20360,
20361,
},
["Etiqueta: nube morada"] = {
20367,
},
["Etiqueta: calaveras rojas"] = {
20368,
},
["Etiqueta: bola morada"] = {
20369,
},
["Etiqueta: resplandor rojo"] = {
20370,
},
["Etiqueta: resplandor verde"] = {
20371,
},
["Etiqueta: corazones"] = {
20372,
},
["Etiqueta: dormir"] = {
20373,
},
["Etiqueta: flecha"] = {
20374,
},
["Lady Prestor Transforms DND"] = {
20409,
},
["Etiqueta: limpio"] = {
20410,
},
["Tripulación borracha del foso"] = {
20436,
},
["Windsor Death DND"] = {
20465,
},
["Lady Prestor Despawns DND"] = {
20466,
},
["Furia recta mejorada"] = {
20468,
},
["Bomba viva"] = {
401731,
},
["Armagedón"] = {
20478,
461121,
461862,
},
["Perjuicio de armadura de Garr"] = {
20481,
},
["Activador de erupción de Jurafuegos"] = {
20482,
},
["Martillo de Justicia mejorado"] = {
20487,
},
["Cristal de resonita"] = {
20492,
},
["Efecto activador de Ritual de fatalidad"] = {
20493,
},
["Invocar bomba de lava 1"] = {
20494,
},
["Invocar bomba de lava 2"] = {
20495,
},
["Ira rabiosa mejorada"] = {
20500,
23690,
},
["Ejecutar mejorado"] = {
20502,
},
["Interceptar mejorado"] = {
20504,
},
["Invocar magmeante"] = {
20506,
},
["Magmeante confuso"] = {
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
["Encantamiento Mor'rogal"] = {
20528,
},
["La escapada de la avanzada de Vallefresno"] = {
20540,
},
["¡Alcance!"] = {
20541,
},
["Atraer furibundo"] = {
20544,
},
["Activador de aparición de Infernal"] = {
20546,
},
["Enraizarse"] = {
20548,
23973,
470009,
1290732,
},
["Cultivo"] = {
20552,
1312643,
1312650,
},
["Confianza de Golemagg"] = {
20553,
20556,
},
["Rabiar"] = {
20554,
23505,
24378,
1286304,
},
["Matanza de bestias"] = {
20557,
456347,
},
["Sumersión de Ragnaros visual"] = {
20567,
},
["Furia sangrienta"] = {
20572,
1254480,
},
["Firmeza"] = {
20573,
},
["Salvaje"] = {
20574,
},
["Ordenar"] = {
20575,
20576,
21563,
},
["Canibalismo"] = {
20577,
20578,
},
["Fusión de las Sombras"] = {
20580,
},
["Espíritu de fuego fatuo"] = {
20585,
},
["Copa interminable de John Andrajoso"] = {
20590,
},
["Artista del escape"] = {
20589,
},
["Mente expansiva"] = {
20591,
1259802,
1259803,
},
["Especialización de ingeniería"] = {
20593,
},
["Sin piedad"] = {
20597,
},
["El espíritu humano"] = {
20598,
},
["Percepción"] = {
20600,
},
["Asesino de no-muertos 15"] = {
20606,
1298406,
},
["Bastones aumentados"] = {
20607,
24921,
},
["Aturdimiento de intercepción"] = {
20614,
},
["Test Mod Water Breathing (PT)"] = {
20624,
},
["Sacrificio de Ritual de fatalidad"] = {
20625,
},
["Cuero medio"] = {
20648,
},
["Cuero pesado"] = {
20649,
},
["Cuero grueso"] = {
20650,
},
["Invocar ilusión de Phantim"] = {
20671,
},
["Invocar elementales de agua"] = {
20681,
},
["Lluvia de estrellas"] = {
439768,
457845,
457846,
1294721,
},
["Flecha abrasadora"] = {
29624,
},
["Invocar al amuleto perdido"] = {
20693,
},
["Invocar aliados Antárbol"] = {
20702,
},
["Estado de emotexto listo"] = {
20708,
},
["Coraje interno 20"] = {
20710,
},
["Espíritu redentor"] = {
20711,
27792,
27795,
},
["Emotexto: OmniLanzaHechizos"] = {
20715,
},
["Emotexto: DirecciónLanzaHechizos"] = {
20718,
},
["Gracia felina"] = {
20719,
},
["Matadragones superior 25"] = {
20725,
20726,
},
["Matanza de bestias 15"] = {
20731,
20877,
},
["Poder de ataque 15"] = {
20732,
446450,
},
["Invocar aura de estandarte de Karang"] = {
20746,
},
["Destruir estandarte de Karang"] = {
20783,
20786,
},
["Charm Tolerance (DND)"] = {
20785,
},
["Recoger cesta de tótem de los Maderiza"] = {
20818,
},
["Matanza de demonios 30"] = {
20858,
},
["Provocación de arma de Muerdepiedras"] = {
20859,
},
["Proc de Arma Muerdepiedras"] = {
20860,
20865,
20866,
20867,
20868,
20870,
20871,
},
["Espera de Muglash"] = {
20861,
},
["Desaparición de Muglash"] = {
20862,
},
["Trampa de blandón de Muglash"] = {
20863,
},
["Aturdimiento de 1% durante 1 s"] = {
20884,
},
["Vitalidad"] = {
29140,
},
["Matanza de bestias superior 25"] = {
20891,
20893,
},
["Alma inmortal"] = {
20939,
},
["Acechagigantes A"] = {
20987,
},
["Aliado de la Naturaleza"] = {
20988,
21925,
21926,
21927,
21928,
21938,
},
["Presura pasiva"] = {
21009,
},
["Daño con arma de mano izquierda aumentado 10"] = {
21012,
},
["Poder de ataque a distancia 60"] = {
21013,
},
["Chispa"] = {
1306610,
1307644,
},
["Melodious Rapture Visual (DND)"] = {
21051,
},
["Monty Bashes Rats (DND)"] = {
21052,
},
["Capturar alma"] = {
21053,
},
["Machacar armadura"] = {
21055,
22426,
},
["Invocar fragmentizo Theradrim"] = {
21057,
21809,
},
["Aliento pútrido"] = {
21061,
21080,
},
["Escudo de daño"] = {
25059,
},
["Conjure Milton (DND)"] = {
21078,
},
["Ánimo"] = {
21086,
},
["Inmunidad"] = {
21087,
},
["Intelecto Arcano mejorado"] = {
24489,
},
["Punición retributiva"] = {
21089,
},
["Campeón"] = {
21090,
436440,
},
["Ansiedad de separación"] = {
21094,
23487,
},
["Escalofrío"] = {
1327990,
},
["Crear carta elegante"] = {
21100,
},
["Fusión de sumersión de Ragnaros"] = {
21107,
},
["Invocar hijos de la llama"] = {
21108,
},
["Invocar hijo de la llama B"] = {
21110,
},
["Invocar hijo de la llama C"] = {
21111,
},
["Invocar hijo de la llama D"] = {
21112,
},
["Invocar hijo de la llama E"] = {
21113,
},
["Invocar hijo de la llama F"] = {
21114,
},
["Invocar hijo de la llama G"] = {
21115,
},
["Invocar hijo de la llama H"] = {
21116,
},
["Invocar hijo de la llama A"] = {
21117,
},
["Efecto de portal de Maraudon"] = {
21128,
},
["Aura de batalla"] = {
21129,
21174,
},
["Agarre de orden"] = {
21130,
21172,
},
["Poder de Ragnaros"] = {
21154,
},
["Actitud de batalla Pasivo"] = {
21156,
},
["Canalización oscura"] = {
21157,
1300424,
1307178,
},
["Ráfaga de lava"] = {
409952,
},
["Armadura pulida"] = {
21163,
},
["Bola de nieve"] = {
21167,
},
["Ronda grifo de Aerie"] = {
21173,
},
["Salchicha de araña"] = {
21175,
},
["Rogue Passive (DND)"] = {
21184,
},
["Segadora espinal"] = {
21186,
461699,
},
["Reputación en Pico Tormenta +5"] = {
21187,
},
["Beneficio de velocidad de grifo de Aerie"] = {
21190,
},
["Patrón de sastrería: botas de tela lunar"] = {
21207,
},
["Canalización de Fuego y Hielo"] = {
21227,
},
["Misiles Arcanos +1"] = {
21228,
},
["Bola de Fuego, DeT mejorado"] = {
21230,
},
["Llamada del infierno"] = {
21249,
},
["Crear altar de invocación"] = {
21267,
},
["Conjure Altar of Summoning Effect DND"] = {
21268,
},
["Conjure Lokholar the Usurper DND"] = {
21287,
},
["Marejada de almas"] = {
21307,
},
["Invocar zángano Colmen'Ashi"] = {
21327,
},
["Maná reactivo"] = {
21334,
21959,
},
["Oleada discordante visual"] = {
21336,
},
["Conjure Furis Felsteed DUMMY DND"] = {
21338,
},
["Rezo de sanación mejorado"] = {
21339,
},
["Prueba de muérdago"] = {
21342,
},
["Resistencia a Aturdir aumentada 01"] = {
21351,
},
["Parar disminuido 1"] = {
21352,
},
["Mount Speed Buff DND"] = {
21353,
},
["Bola de nieve resistente"] = {
21354,
},
["Conjure Guse's Beacon DND"] = {
21356,
},
["Crear quintaesencia acuosa"] = {
21357,
},
["Conjure Jeztor's Beacon DND"] = {
21368,
},
["Conjure Mulverick's Beacon DND"] = {
21372,
},
["Canalización de Fuego"] = {
21389,
21392,
},
["Syndicate Tracker (MURP) DND"] = {
21397,
},
["Create Stormpike Assault Order (DND)"] = {
21398,
},
["Ojo que todo lo ve de Ryson"] = {
21403,
21546,
21554,
},
["Poder de ataque a distancia 2"] = {
21426,
},
["Poder de ataque a distancia 5"] = {
21427,
},
["Poder de ataque a distancia 7"] = {
21428,
},
["Poder de ataque a distancia 10"] = {
21429,
},
["Poder de ataque a distancia 12"] = {
21430,
},
["Poder de ataque a distancia 14"] = {
21431,
},
["Poder de ataque a distancia 17"] = {
21432,
},
["Poder de ataque a distancia 19"] = {
21433,
},
["Poder de ataque a distancia 22"] = {
21434,
},
["Poder de ataque a distancia 24"] = {
21435,
},
["Poder de ataque a distancia 26"] = {
21436,
},
["Poder de ataque a distancia 29"] = {
21437,
},
["Poder de ataque a distancia 31"] = {
21438,
},
["Poder de ataque a distancia 34"] = {
21439,
},
["Poder de ataque a distancia 36"] = {
21440,
},
["Poder de ataque a distancia 38"] = {
21441,
},
["Poder de ataque a distancia 41"] = {
21442,
},
["Poder de ataque a distancia 43"] = {
21443,
},
["Poder de ataque a distancia 46"] = {
21444,
},
["Poder de ataque a distancia 48"] = {
21445,
},
["Poder de ataque a distancia 50"] = {
21446,
},
["Poder de ataque a distancia 53"] = {
21447,
},
["Poder de ataque a distancia 55"] = {
21448,
},
["Poder de ataque a distancia 58"] = {
21449,
},
["Poder de ataque a distancia 62"] = {
21450,
},
["Poder de ataque a distancia 65"] = {
21451,
},
["Poder de ataque a distancia 67"] = {
21452,
},
["Poder de ataque a distancia 70"] = {
21453,
},
["Poder de ataque a distancia 72"] = {
21454,
},
["Poder de ataque a distancia 74"] = {
21455,
},
["Poder de ataque a distancia 77"] = {
21456,
},
["Poder de ataque a distancia 79"] = {
21457,
},
["Poder de ataque a distancia 82"] = {
21458,
},
["Poder de ataque a distancia 84"] = {
21459,
},
["Poder de ataque a distancia 86"] = {
21460,
},
["Poder de ataque a distancia 89"] = {
21461,
},
["Poder de ataque a distancia 91"] = {
21462,
},
["Teletransporte a jugador"] = {
21463,
21543,
},
["Conjure Ryson's Beacon (Horde) DND"] = {
21464,
},
["Conjure Ryson's Beacon (Alliance) DND"] = {
21465,
},
["Bloqueo aumentado 5"] = {
21482,
21483,
21484,
21485,
},
["Bloqueo aumentado 7"] = {
21490,
21491,
21492,
21493,
},
["Bloqueo aumentado 8"] = {
21494,
21495,
21496,
21497,
21498,
},
["Aumentar daño Sagrado 1"] = {
21499,
},
["Aumentar daño Sagrado 3"] = {
21500,
},
["Aumentar daño Sagrado 4"] = {
21501,
},
["Aumentar daño Sagrado 6"] = {
21502,
},
["Aumentar daño Sagrado 7"] = {
21503,
},
["Aumentar daño Sagrado 9"] = {
21504,
},
["Aumentar daño Sagrado 10"] = {
21505,
},
["Aumentar daño Sagrado 11"] = {
21506,
},
["Aumentar daño Sagrado 13"] = {
21507,
},
["Aumentar daño Sagrado 14"] = {
21508,
},
["Aumentar daño Sagrado 16"] = {
21509,
},
["Aumentar daño Sagrado 17"] = {
21510,
},
["Aumentar daño Sagrado 19"] = {
21511,
},
["Aumentar daño Sagrado 20"] = {
21512,
},
["Aumentar daño Sagrado 21"] = {
21513,
},
["Aumentar daño Sagrado 23"] = {
21514,
},
["Aumentar daño Sagrado 24"] = {
21515,
},
["Aumentar daño Sagrado 26"] = {
21516,
},
["Aumentar daño Sagrado 27"] = {
21517,
},
["Aumentar daño Sagrado 29"] = {
21518,
},
["Aumentar daño Sagrado 30"] = {
21519,
},
["Aumentar daño Sagrado 31"] = {
21520,
},
["Aumentar daño Sagrado 33"] = {
21521,
},
["Aumentar daño Sagrado 34"] = {
21522,
},
["Aumentar daño Sagrado 36"] = {
21523,
},
["Aumentar daño Sagrado 37"] = {
21524,
},
["Aumentar daño Sagrado 39"] = {
21525,
},
["Aumentar daño Sagrado 40"] = {
21526,
},
["Aumentar daño Sagrado 41"] = {
21527,
},
["Aumentar daño Sagrado 43"] = {
21528,
},
["Aumentar daño Sagrado 44"] = {
21529,
},
["Aumentar daño Sagrado 46"] = {
21530,
},
["Aumentar daño Sagrado 47"] = {
21531,
},
["Aumentar daño Sagrado 49"] = {
21532,
},
["Aumentar daño Sagrado 50"] = {
21533,
},
["Aumentar daño Sagrado 51"] = {
21534,
},
["Aumentar daño Sagrado 53"] = {
21535,
},
["Aumentar daño Sagrado 54"] = {
21536,
},
["Valor de bloqueo 02"] = {
21539,
},
["Valor de bloqueo mejorado"] = {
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
["Nube de esporas"] = {
1290052,
},
["Árboles de esporas"] = {
21548,
},
["Triturador de control"] = {
21556,
21566,
},
["Campeón sanador"] = {
21561,
},
["Crear Círculo de llamamiento"] = {
21646,
},
["Reputación con los Lobo Gélido +5"] = {
21647,
},
["Llamada a Ivus"] = {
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
["Invocar apariciones de Noxxion"] = {
21707,
21708,
},
["Árbol de esporas"] = {
21709,
},
["Conjure Ichman's Beacon DND"] = {
21731,
},
["Conjure Slidore's Beacon DND"] = {
21732,
},
["Activador de árbol de esporas"] = {
21733,
},
["Conjure Vipore's Beacon DND"] = {
21734,
21735,
},
["Sabiduría Hacha Invernal"] = {
21736,
},
["Guantazo periódico"] = {
21737,
},
["Aliado demoníaco"] = {
21740,
21741,
21921,
21922,
},
["Justiciero"] = {
21747,
},
["Matar árboles"] = {
21767,
},
["Odio a la mitad"] = {
21789,
},
["Frostwolf Muzzle Effect DND"] = {
21795,
},
["Invocar Fragmentizos"] = {
21808,
},
["Frostwolf Aura DND"] = {
21827,
},
["Aura de Lobo Gélido Muñeco Disipar"] = {
21828,
},
["Reputación en Pico Tormenta +2"] = {
21829,
},
["Hechizo de desaparición de Lobo Gélido"] = {
21830,
},
["Muñeco de Gizlock"] = {
21834,
},
["Efecto del muñeco talismán de Gizlock"] = {
21835,
},
["Muñeco talismán de Gizlock"] = {
21836,
},
["Efecto del muñeco de Gizlock"] = {
21837,
},
["Armadura de batalla de poderío"] = {
21838,
21840,
21841,
29478,
429863,
429864,
429865,
},
["Muñeco de nieve"] = {
21847,
21980,
},
["Desvanecimiento reactivo"] = {
21853,
},
["Golpes amenazantes"] = {
21856,
},
["Efecto de sumersión de Ragnaros"] = {
21859,
},
["Efecto de provocación del muñeco de Gizlock"] = {
21860,
},
["Provocación del muñeco de Gizlock"] = {
21861,
},
["Alterac Ram Aura DND"] = {
21863,
},
["Alterac Ram Aura Dummy Dispel DND"] = {
21864,
22838,
},
["Hechizo de desaparición de carnero de Alterac"] = {
21865,
},
["Alterac Ram Collar Effect DND"] = {
21867,
},
["Mirada repulsiva"] = {
21869,
},
["Duración de Rejuvenecimiento aumentada"] = {
21871,
},
["Lanzamiento de recrecimiento más rauda"] = {
21872,
},
["Cambio de forma de druida más barata"] = {
21873,
},
["Esfumarse mejorado"] = {
21874,
},
["Evasion TEST"] = {
21878,
},
["Nukes amistosos"] = {
21879,
},
["Ruptura mejorada"] = {
21880,
},
["Punición de sentencia"] = {
21882,
},
["Invocar vid de Celebrian sanada"] = {
21883,
},
["Invocar ráfaga de lava A"] = {
21886,
},
["Cólera del guerrero"] = {
21887,
21890,
21977,
},
["Tótem Estado Furia terrenal"] = {
21891,
},
["Radio de tótem aumentado"] = {
21895,
},
["Zaetar's Release (DND)"] = {
21896,
},
["Terror de brujo"] = {
21897,
},
["Sanación en cadena mejorada"] = {
21899,
30872,
},
["Invocar ráfaga de lava B"] = {
21900,
},
["Invocar ráfaga de lava C"] = {
21901,
},
["Invocar ráfaga de lava D"] = {
21902,
},
["Invocar ráfaga de lava E"] = {
21903,
},
["Invocar ráfaga de lava F"] = {
21904,
},
["Invocar ráfaga de lava G"] = {
21905,
},
["Invocar ráfaga de lava H"] = {
21906,
},
["Invocar ráfaga de lava I"] = {
21907,
},
["Aleatorizador de ráfaga de lava"] = {
21908,
},
["Abandonar escolta de Celebras"] = {
21914,
},
["Celebras a la espera"] = {
21916,
},
["Trampa pétrea de Celebras"] = {
21917,
},
["Acechagigantes"] = {
21929,
21932,
},
["Reno"] = {
21936,
25675,
25858,
25859,
434508,
},
["Acechagigantes B"] = {
21937,
},
["Crear Cetro de Celebras"] = {
21939,
},
["Cazador acechagigantes"] = {
21942,
},
["El festín del Festival de Invierno"] = {
21953,
},
["Fin de manifestación"] = {
21965,
},
["Acechadragón B"] = {
21966,
},
["Acechadragón A"] = {
21967,
},
["Duración de Espinas mejorada"] = {
21972,
},
["Bonus de sanación relámpago de profecía"] = {
21973,
},
["Crear instrucciones de El Paria"] = {
21979,
},
["Invocar soldados Dun Garok"] = {
21988,
},
["Enfoque de viento abisal"] = {
22007,
},
["Renovación de sanación superior"] = {
22010,
},
["Quitar insignia"] = {
22027,
},
["Tótem muñeco de pruebas"] = {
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
["ÉCHAMEUNOJO"] = {
22147,
},
["Ballestas aumentadas"] = {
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
["Crear Vara de Dartol"] = {
22227,
},
["Herido"] = {
22269,
424573,
1262779,
1266640,
1275511,
1277257,
},
["Polimorfia superior"] = {
22274,
},
["Escudo elemental"] = {
22276,
23646,
467910,
},
["Poder del linaje"] = {
22282,
},
["Poder del linaje: rojo"] = {
22283,
},
["Poder del linaje: azul"] = {
22285,
},
["Poder del linaje: bronce"] = {
22286,
22291,
22311,
},
["Poder del linaje: negro"] = {
22287,
},
["Poder del linaje: verde"] = {
22288,
},
["Cuero basto"] = {
22331,
},
["Azotador de fase (Fuego)"] = {
22352,
},
["Azotador de fase (Naturaleza)"] = {
22353,
},
["Azotador de fase (Arcano)"] = {
22354,
},
["Portal de demonios"] = {
22372,
22391,
},
["Invocar guardia vil iracundo"] = {
22392,
},
["Aparición de guardia vil iracundo"] = {
22393,
},
["Enfoque caótico"] = {
22418,
},
["Mareas Vivas"] = {
405168,
405194,
405321,
405324,
409954,
},
["Géiser monumental"] = {
22421,
},
["Etiqueta: burbujas"] = {
22429,
22431,
},
["Escama de Onyxia refinada"] = {
22430,
},
["Grito de orden"] = {
22440,
403435,
},
["Llamas incipientes"] = {
22441,
1275552,
},
["Círculo de sanación"] = {
23544,
402842,
456493,
},
["Invocar GrupoMagoArcanoFR"] = {
22459,
},
["PvP Herald Alpha Transform (DND)"] = {
22483,
},
["Azotador de fase (Escarcha)"] = {
22520,
},
["Transformación Nef"] = {
22538,
},
["Llama de las Sombras"] = {
426454,
},
["Crear liquidador de pétalos de sangre"] = {
22565,
},
["Mordedura feroz"] = {
22568,
22827,
22828,
22829,
27557,
1289142,
1328618,
},
["Arremetida dolorosa"] = {
22572,
},
["Comodín Anti-zerg"] = {
22573,
},
["Potenciar mascota"] = {
22647,
},
["Engendrador de dracónido"] = {
22652,
22653,
368831,
},
["Aparición de dracónido negro"] = {
22654,
},
["Aparición de dracónido rojo"] = {
22655,
},
["Aparición de dracónido verde"] = {
22656,
},
["Aparición de dracónido de bronce"] = {
22657,
},
["Aparición de dracónido azul"] = {
22658,
},
["Aparición de dracónido"] = {
22659,
},
["Forma de lobo temible"] = {
22660,
},
["Enervar"] = {
22661,
},
["Engendrador de dracónido  centelleante"] = {
22679,
},
["Aparición de dracónido cromático"] = {
22680,
},
["Defense TEST"] = {
22685,
},
["Rugido bramante"] = {
22686,
1214028,
},
["Test Charge"] = {
22690,
},
["Robot de reparación de campo 74A"] = {
22864,
},
["Enraizar"] = {
22707,
},
["Intelecto aumentado"] = {
22730,
},
["Disfraz de ogro Gordok"] = {
22737,
22813,
22815,
},
["Reducción de tiempo de reutilización de Interceptar"] = {
22738,
},
["Superrayo reductor"] = {
22742,
},
["Arma crítica +2"] = {
22755,
},
["Resistencia a Enraizar aumentada 01"] = {
22767,
},
["Bonus de golpe a distancia +3"] = {
22780,
},
["Espinácula"] = {
22781,
},
["Esporas irritantes"] = {
22786,
22787,
},
["Rey de los Gordok"] = {
22799,
},
["Trampa de La Masacre: Invocar"] = {
22803,
},
["Bonus crítico de choque de chamán"] = {
22804,
},
["r-h"] = {
22805,
22806,
},
["Jarabe de respiración acuática superior"] = {
22808,
},
["Opening - No Text"] = {
22810,
},
[" Disfraz de ogro Gordok"] = {
22814,
22816,
},
["Invocar gusano cadavérico"] = {
22825,
},
["Gapo alcohólico"] = {
22833,
},
["Matanza de elementales 36"] = {
22836,
},
["Crear Esperanza de Tharnarium"] = {
22837,
},
["Arcanum de rapidez"] = {
22841,
},
["Regeneración frenética"] = {
22842,
22845,
428708,
},
["Arcanum de protección"] = {
22847,
},
["Disco reactivo de fuerza visual"] = {
22848,
},
["Valor de bloqueo 23"] = {
22852,
},
["Collera de Pimgib"] = {
1302363,
},
["Cuchilla mortal"] = {
22859,
},
["Llamar a atracador"] = {
22860,
},
["Armonización con el Núcleo"] = {
22877,
},
["Cho'Rush aleatorio"] = {
22879,
},
["Efecto aleatorio Cho'Rush (sacerdote)"] = {
22880,
},
["Efecto aleatorio Cho'Rush (chamán)"] = {
22881,
},
["Efecto aleatorio Cho'Rush (mago)"] = {
22882,
},
["Berrido de convocación del matadragones"] = {
22888,
355363,
1304452,
},
["Eliminar control de masas"] = {
22890,
},
["Cambio de cuerpo"] = {
1232378,
},
["Heated Blade DND"] = {
22904,
},
["Valor de bloqueo 18"] = {
22912,
},
["Agro aleatorio"] = {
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
["Plantado"] = {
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
["Fundir elementium"] = {
22967,
},
["Quest - Kodo Fade Out (DND)"] = {
22969,
},
["Desaparición de kodo"] = {
22970,
},
["NefTest"] = {
22971,
},
["Transfusión de guardia apocalíptico de brujo"] = {
22987,
},
["Furia de Illidan"] = {
22988,
},
["The Breaking Left Blade DND"] = {
22991,
},
["Confalón de batalla"] = {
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
1222989,
1223047,
1302852,
},
["Roboalarma"] = {
23002,
23003,
},
["Zarcillos del aire"] = {
23009,
23010,
466270,
466272,
},
["Canalización Arcana"] = {
23017,
},
["Usar orbe de dragón"] = {
23018,
},
["Aprisionamiento de cristal"] = {
23020,
},
["Crystal Prison Conjure DND"] = {
23022,
},
["Reducción del tiempo de reutilización de Traslación"] = {
23025,
},
["Cancelar Posesión cebo"] = {
23031,
},
["Huida de tropas de Nefarian"] = {
23032,
},
["Aumento de duración de alarido psíquico"] = {
23044,
},
["Reducción de tiempo de lanzamiento de Inmolar"] = {
23047,
},
["Reducción de tiempo de reutilización de Gubia"] = {
23048,
},
["Infernal Conjure Dummy DND"] = {
23053,
},
["Llamar a destructor infernal"] = {
23056,
},
["Summon Mob Spawn Circle (DND)"] = {
23057,
},
["Create Thorium Brotherhood Contract DND"] = {
23059,
460466,
},
["Graznido de batalla"] = {
23060,
},
["Dinamita densa"] = {
23070,
},
["Enter the Light DND"] = {
23107,
},
["Bendición de Nordrassil"] = {
23108,
},
["Color de vértice: azul claro"] = {
23116,
},
["Conjure Scourge Footsoldier DND"] = {
23118,
},
["Conjure Peasant DND"] = {
23119,
23121,
},
["Autógrafo de Jaina"] = {
23122,
},
["Marca de la pezuña de Cairne"] = {
23123,
},
["Silbato de huérfano humano"] = {
23124,
},
["Silbato de huérfano orco"] = {
23125,
},
["Bola de cuero pesado"] = {
1309073,
},
["Priest Event Despawner DND"] = {
23137,
},
["J'eevee invoca un objeto"] = {
23140,
},
["En picado"] = {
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
["Reducción de reutilización de Disparo de conmoción"] = {
23158,
},
["Summon Dreadsteed Spirit (DND)"] = {
23159,
},
["Enseñar Invocar Corcel nefasto"] = {
23160,
},
["Hostigar"] = {
23162,
23163,
23164,
23165,
23166,
23167,
},
["Detener tiempo"] = {
25158,
},
["Valor de bloqueo 10"] = {
23172,
},
["Aflicción del linaje"] = {
23173,
},
["Mutación cromática"] = {
23174,
23175,
23177,
},
["Summon Pirate Booty (DND)"] = {
23176,
},
["Valor de bloqueo 24"] = {
23181,
},
["Aura de Escarcha"] = {
28529,
},
["trans"] = {
23188,
},
["Formando Rhok'delar"] = {
23194,
},
["Formando Lok'delar"] = {
23193,
},
["Selección de aliento de dragoncán"] = {
23195,
},
["Misión de invisibilidad"] = {
23196,
417684,
425147,
1250418,
1250425,
1256293,
1263806,
},
["Copy of Visions of the Past"] = {
23197,
},
["Eludir"] = {
23198,
427743,
440594,
457331,
},
["Ver sacerdote invisible"] = {
23199,
},
["Precious Transform to Felhound DND"] = {
23200,
},
["Hunter Epic Anti-Cheat DND"] = {
23201,
},
["Valor de bloqueo 15"] = {
23203,
},
["Caza de espíritus en Valle del Terror n.º 2"] = {
23209,
},
["Invocar destrero"] = {
23215,
},
["Aumento de velocidad de movimiento feral"] = {
23218,
},
["Aparición de confalón de batalla"] = {
23235,
},
["Anatema"] = {
23237,
},
["Caza de espíritus en Valle del Terror n.º 3"] = {
23253,
},
["Frenesí demoníaco"] = {
23257,
460906,
460907,
1250423,
},
["Demonic Frenzy Cleanse DND"] = {
23258,
},
["Picadura entrópica"] = {
23260,
},
["Invocar destrero caído de atracoscuro"] = {
23261,
},
["Desmoralizar"] = {
23262,
},
["Aumentar sanación 106"] = {
23264,
26225,
},
["Aumentar daño de las Sombras 69"] = {
23265,
},
["Llama de alma"] = {
23272,
},
["Corte entorpecedor"] = {
23279,
459499,
},
["Reducción del tiempo de reutilización del Martillo de Justicia"] = {
23302,
},
["Alimento para caballos enriquecido con maná"] = {
23304,
},
["Lapso de tiempo"] = {
23311,
1233543,
1233545,
},
["Selección de aliento de dragoncán (L1)"] = {
23317,
},
["Selección de aliento de dragoncán (L2)"] = {
23318,
},
["Selección de aliento de dragoncán (L3)"] = {
23319,
},
["Selección de aliento de dragoncán (L4)"] = {
23320,
},
["Selección de aliento de dragoncán (L5)"] = {
23321,
},
["Selección de aliento de dragoncán (R1)"] = {
23322,
},
["Selección de aliento de dragoncán (R2)"] = {
23323,
},
["Selección de aliento de dragoncán (R3)"] = {
23324,
},
["Selección de aliento de dragoncán (R4)"] = {
23325,
},
["Selección de aliento de dragoncán (R5)"] = {
23326,
},
["Activar prueba"] = {
23327,
23328,
},
["Sanar a máxima salud"] = {
23329,
},
["Detección sin sigilo"] = {
23330,
},
["trans 2"] = {
23332,
},
["Bandera Grito de Guerra"] = {
23333,
},
["Bandera de la Horda soltada"] = {
23334,
},
["Bandera de Ala de Plata"] = {
23335,
},
["Soltar bandera de la Alianza"] = {
23336,
},
["Selección de túnel de Nefarian"] = {
23343,
},
["Selección de túnel de Nefarian (L1)"] = {
23344,
},
["Selección de túnel de Nefarian (L2)"] = {
23345,
},
["Selección de túnel de Nefarian (L3)"] = {
23346,
},
["Selección de túnel de Nefarian (L4)"] = {
23347,
},
["Selección de túnel de Nefarian (L5)"] = {
23348,
},
["Selección de túnel de Nefarian (R1)"] = {
23349,
},
["Selección de túnel de Nefarian (R2)"] = {
23350,
},
["Selección de túnel de Nefarian (R3)"] = {
23351,
},
["Selección de túnel de Nefarian (R4)"] = {
23352,
},
["Selección de túnel de Nefarian (R5)"] = {
23353,
},
["Feed Pet (Quest Test)"] = {
23354,
},
["Feed Pet Effect (Quest Test)"] = {
23355,
},
["Lección de adiestramiento"] = {
23357,
1317692,
1317695,
},
["Activar prueba\""] = {
23360,
},
["Levantar dracónido muerto"] = {
23361,
},
["Levantar dracónidos"] = {
23362,
},
["Invocar activador de cadáver dracónido"] = {
23363,
},
["Latigazo de cola"] = {
23364,
1287872,
25654,
},
["Clic en la bandera de la Alianza"] = {
23383,
},
["Clic en la bandera de la Horda"] = {
23384,
},
["Recuperaciones de bandera de la Alianza (Evento)"] = {
23385,
},
["Recuperaciones de la bandera de la Horda (Evento)"] = {
23386,
},
["Alliance Flag Capture Test"] = {
23387,
},
["Horde Flag Capture Test"] = {
23388,
},
["Capturar bandera de la Alianza"] = {
23389,
},
["Captura de la bandera Horda"] = {
23390,
},
["Rabia"] = {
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
["Reiniciar teletransporte de la Alianza"] = {
23405,
},
["Reinicio de teletransporte de la Horda"] = {
23406,
},
["Recomenzar teletransporte"] = {
23407,
},
["Drop Pillow DND"] = {
23408,
},
["Paralizar"] = {
25725,
},
["Lucha de almohadas"] = {
23416,
},
["Golpe crítico con hechizos de las Sombras aumentado"] = {
23440,
23443,
},
["Transportador a Gadgetzan"] = {
23441,
},
["Fallo en transportador"] = {
23447,
},
["Fallo del transportador a Gadgetzan"] = {
23446,
},
["Llegada del transportador"] = {
23448,
23450,
},
["Teleport to Blackwing Lair DND"] = {
23460,
},
["Crear fragmento de alma"] = {
24827,
},
["Capturar torre"] = {
23466,
31885,
},
["Beneficio de torre"] = {
23467,
},
["Eliminar huesos"] = {
23479,
},
["Aumentar daño por Fuego"] = {
23480,
23481,
23482,
23483,
},
["Disipar dracónidos"] = {
23484,
},
["Desgarrador dimensional: Vista Eterna"] = {
23486,
},
["Martillo del espíritu"] = {
23488,
},
["Transportador ultraseguro: Gadgetzan"] = {
23489,
},
[" Destripador de dimensión: Vista eterna"] = {
23490,
},
[" Transportador ultraseguro: Gadgetzan"] = {
23491,
},
["Aflicción del tonto"] = {
23504,
},
["Esencia de lo Rojo"] = {
23513,
},
["Valor de bloqueo 14"] = {
23515,
},
["Valor de bloqueo 27"] = {
23516,
},
["Bandera CLB Grito de Guerra de la Alianza"] = {
23523,
24639,
},
["Victoria CLB Grito de Guerra de la Alianza"] = {
23524,
},
["Bandera de la Horda CLB Grito de Guerra"] = {
23525,
24638,
},
["Victoria CLB Grito de Guerra de la Horda"] = {
23526,
},
["Alianza Valle de Alterac"] = {
23527,
23534,
23535,
23536,
24643,
24644,
24651,
},
["Horda Valle de Alterac"] = {
23528,
23529,
23532,
23533,
24642,
24645,
24652,
},
["Área aumentada"] = {
23549,
},
["Golpes críticos de Rezo de sanación aumentados"] = {
23550,
},
["Reducción de costo de hechizo de las Sombras"] = {
23553,
},
["Drenar vida mejorado"] = {
23554,
},
["Amenaza de destrucción disminuida"] = {
23555,
},
["Tiempo de reutilización de Jubling"] = {
23852,
},
["Tiempos de reutilización de Tranquilidad y Huracán reducidos"] = {
23556,
},
["Daño de Espinas mejorado"] = {
23557,
},
["Amago mejorado"] = {
23558,
},
["Aspecto del halcón mejorado"] = {
23559,
},
["Hender armadura depurado"] = {
23561,
},
["Valor de bloqueo 30"] = {
23562,
28113,
},
["Grito de batalla depurado"] = {
23563,
},
["Sentencia de Luz mejorada"] = {
23564,
},
["Radio de aura aumentado"] = {
23565,
428491,
},
["Salva y multidisparo mejorados"] = {
23566,
},
["Golpe crítico con hechizos de naturaleza aumentado"] = {
23570,
},
["Oleada de maná"] = {
23571,
23572,
456224,
457479,
457480,
1303603,
},
["Ola de sanación en cadena"] = {
23573,
},
["Colmillo de sangre"] = {
23580,
23581,
},
["Escape limpio"] = {
23582,
23583,
},
["Fatalidad espeluznante"] = {
23589,
},
["Aumentar sanación 92"] = {
23593,
},
["Aumentar daño de las Sombras 64"] = {
23594,
},
["Lufa"] = {
1317604,
},
["Maestría en defensa"] = {
23602,
1310316,
},
[" Botas de cuero salvaje"] = {
23621,
},
[" Capa de cuero salvaje"] = {
23622,
},
[" Casco de cuero salvaje"] = {
23623,
},
[" Leotardos de cuero salvaje"] = {
23625,
},
[" Sobrehombros de cuero salvaje"] = {
23626,
},
[" Jubón de cuero salvaje"] = {
23627,
},
["Bandera de la Alianza capturada"] = {
23648,
},
["Bandera de la Horda capturada"] = {
23649,
},
["Completar la misión del Valle de Alterac"] = {
23658,
},
["Completar misión de la Garganta Grito de Guerra"] = {
23659,
23660,
},
["Crear dije del mérito Ala de Plata"] = {
23661,
},
["Sabiduría de los Fauces de Madera"] = {
1294070,
},
["Test Eng Haste"] = {
23674,
},
["Minipistola"] = {
23675,
23676,
},
["Baraja de Bestias"] = {
1216294,
},
["Baraja de Señores de la Guerra"] = {
1216296,
},
["Baraja de Elementales"] = {
1216287,
},
["Baraja de Portales"] = {
1216291,
},
["Despejar Esencia de lo Rojo"] = {
23681,
},
["Vacío Abisal"] = {
23700,
1213412,
1213414,
},
["Aura del dragón azul"] = {
23684,
1213422,
},
["Sam's Test Spell"] = {
23685,
},
["Agua de manantial de Alterac"] = {
23697,
},
["Fuerza imparable"] = {
23699,
},
["Crear marca de Honor Grito de Guerra"] = {
23702,
},
["Ofrenda de vida"] = {
23782,
23783,
467498,
467502,
},
["Probabilidad de golpe con hechizos aumentada 1"] = {
23727,
},
["Probabilidad de golpe con hechizos aumentada 2"] = {
23729,
468277,
},
["Valor de bloqueo 19"] = {
23731,
},
["Habla en dracónico"] = {
23758,
},
["Desaparición de bandera Ala de Plata"] = {
23763,
},
["Desaparición de bandera de la Horda"] = {
23764,
},
["Fortuna de la Feria de la Luna Negra"] = {
23765,
},
["Beneficio de Sayge Carnie"] = {
23770,
},
["Aturdir para siempre"] = {
23775,
},
["Despejar Poseer"] = {
23776,
},
["Zero Mana/Full Health DND"] = {
23777,
},
["Resurgence DND"] = {
23779,
},
["Agilidad +15"] = {
23794,
},
["Atraer Jubjub"] = {
23845,
},
["Test Strike W50"] = {
23848,
},
["Test Strike W35"] = {
23850,
},
["Sed de sangre"] = {
23881,
23892,
23893,
23894,
437765,
438358,
},
["Bandera de la Alianza robada de la base (Evento)"] = {
23896,
},
["Bandera de la Horda robada de la base (Evento)"] = {
23897,
},
["Reflejo de escudo"] = {
23921,
},
["Sello del Alba"] = {
1223731,
1223739,
1223741,
1223793,
1223794,
1225988,
1230224,
},
["A-Med Activador"] = {
23932,
},
["A-Med Horda"] = {
23933,
},
["A-Med Alianza"] = {
23934,
},
["H-Med Activador"] = {
23935,
},
["El centro del disparador"] = {
23936,
},
["ALT -N Activador"] = {
23937,
},
["ALT -S Activador"] = {
23938,
},
["ALT -N Alianza"] = {
23939,
},
["ALT -N Horda"] = {
23940,
},
["ALT -S Alianza"] = {
23941,
},
["ALT -S Horda"] = {
23942,
},
["H-Med Alianza"] = {
23943,
},
["H-Med Horda"] = {
23944,
},
["El centro de la Alianza"] = {
23945,
},
["El centro de la Horda"] = {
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
["Reputación con los Lobo Gélido +1"] = {
23961,
},
["Reputación en Pico Tormenta +1"] = {
23962,
},
["Reputación con los Lobo Gélido +2"] = {
23963,
},
["Terror dracónico"] = {
23967,
},
["Lanza Fuego líquido"] = {
23968,
23969,
},
["Invocar murciélagos buscasangre dementes"] = {
23974,
},
["Create iCoke Prize Voucher"] = {
23975,
28532,
},
["Disposición"] = {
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
["Crear caja de recursos de Arathi"] = {
24017,
},
["Aluvión con hachas"] = {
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
["Test machaque"] = {
24042,
},
["Test furia"] = {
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
["Viaje giratorio"] = {
24048,
},
["Create Zul'Gurub Talisman DRU R1 DND"] = {
24055,
},
["Create Zul'Gurub Talisman DRU R2 DND"] = {
24056,
},
["Confuso"] = {
24057,
},
["Liberar sapos"] = {
24058,
},
["Create Zul'Gurub Talisman DRU R3 DND"] = {
24059,
},
["Create Zul'Gurub Talisman DRU R4 DND"] = {
24060,
469680,
},
["Completar la misión de la Cuenca de Arathi, 4 bases"] = {
24061,
},
["Explosión de sapos"] = {
24062,
24065,
24066,
},
["Completar la misión de la Cuenca de Arathi, 5 bases"] = {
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
["Invocar engendro de Mar'li"] = {
24081,
468017,
},
["Empollar huevo de araña"] = {
24082,
},
["Transformación visual"] = {
24085,
},
["Crecimiento"] = {
24086,
24087,
468478,
468479,
},
["Maduro"] = {
24088,
24089,
468481,
},
["Copy of Bind"] = {
24098,
},
["Tributo trol a Grom"] = {
24101,
},
["Tributo tauren a Grom"] = {
24102,
},
["Tributo renegado a Grom"] = {
24103,
},
["Tributo orco a Grom"] = {
24104,
},
["Homenaje al humano Uther"] = {
24105,
},
["Homenaje al gnomo Uther"] = {
24106,
},
["Homenaje al enano Uther"] = {
24107,
},
["Homenaje al elfo de la noche Uther"] = {
24108,
},
["Telas envolventes"] = {
24110,
},
["Presencia de poderío"] = {
24148,
468372,
},
["Cebo de carga de aguijonero"] = {
24150,
26080,
},
["Sigilo de Sincretista"] = {
24151,
},
["Abrazo de la Muerte"] = {
24153,
},
["Llamada del falcón"] = {
24154,
468324,
},
["Abrazo del vigilante de Vodouisant"] = {
24155,
},
["Presencia de Vista"] = {
24156,
},
["Maleficio hudú"] = {
24157,
468363,
},
["Aura profética"] = {
24158,
468341,
},
["Caricia del animista"] = {
24159,
},
["Impacto de resurrección visual"] = {
24171,
},
["Activador Theka"] = {
24172,
},
["Crear Sello del Alba"] = {
24179,
},
["Misión: impacto polimorfo"] = {
24180,
},
["Horda Cuenca de Arathi"] = {
24181,
},
["Alianza Cuenca de Arathi"] = {
24182,
},
["Invocar guardianes Zulian"] = {
24183,
},
["Crear aura de Zul"] = {
24186,
},
["Puñetazo de fuerza"] = {
24189,
},
["Tajo veloz"] = {
24192,
},
["Aumentar daño con hechizos de no-muertos 48"] = {
24197,
},
["Rechazar 35"] = {
24199,
},
["Crear Runa del Alba"] = {
24201,
},
["Crear falla corazón de Hakkar"] = {
24202,
},
["Destierro de corazón de Hakkar"] = {
24203,
},
["Implosión de corazón de Hakkar"] = {
24204,
},
["Media sanación"] = {
24205,
},
["Efecto de media sanación"] = {
24206,
},
["Lanzamiento de Llamas infernales visual"] = {
24207,
},
["Marca de Arlokk"] = {
24210,
24211,
},
["Corazón de Hakkar:"] = {
24214,
},
["Crear deflagración del corazón de Hakkar"] = {
24215,
},
["Misión: corazón de Hakkar, ritual de hechizo visual"] = {
24217,
},
["Test Power Bonus (Cat)"] = {
24218,
},
["Test Critical Bonus"] = {
24219,
},
["Misión: crear teletransporte"] = {
24221,
},
["Esfumarse visual"] = {
24222,
},
["Agotamiento"] = {
24225,
},
["Teletransporte al cementerio"] = {
24237,
},
["Test Rip"] = {
24238,
},
["Aparición - relámpagos rojos"] = {
24240,
},
["Decapitar"] = {
24241,
467820,
},
["Invocar merodeador Zulian"] = {
24246,
},
["Invocar merodeadores Zulian"] = {
24247,
},
["Copy of Ferocious Bite"] = {
24248,
},
["Invocar acechadores Zulian"] = {
24249,
},
["Invocar acechador Zulian"] = {
24250,
},
["Graveyard Teleport Test"] = {
24253,
},
["Bendición primigenia"] = {
24255,
467742,
},
["Primal Blessing Trigger DND"] = {
24256,
},
["Misión: invocación de héroe trol visual"] = {
24258,
},
["UNUSED Quest - Create Empowered Mojo Bundle"] = {
24263,
},
["Locura de mojo Gurubashi"] = {
24266,
24267,
},
["Matanza de dragones 48"] = {
24291,
},
["Matanza de dragones 117"] = {
24292,
},
["Rastreo mejorado"] = {
24293,
},
["Matanza de monstruos"] = {
24294,
24295,
},
["Habilidad en pesca +35"] = {
24301,
},
["Misión: crear cebo de Fangoapestoso"] = {
24304,
},
["Sombra de Jin'do Pasivo"] = {
24307,
},
["Guarda de sanación potente"] = {
24309,
24310,
24311,
},
["Subir nivel"] = {
24312,
341545,
},
["Visual de sombra"] = {
24313,
},
["Mirada amenazante"] = {
24314,
},
["Guillotina"] = {
24316,
},
["Sangre envenenada"] = {
1283019,
1283027,
},
["Succión de sangre"] = {
24322,
1299943,
},
["Embate de Gahz'ranka"] = {
24326,
},
["Sangre corrupta"] = {
324270,
324271,
449928,
460768,
460769,
469091,
},
["Meteoro"] = {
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
["Revivir"] = {
1237948,
1237949,
1237950,
1237951,
},
["Desaparición de espíritus encadenados"] = {
24342,
},
["Llamar a espíritu encadenado"] = {
24343,
},
["Aura del señor sangriento"] = {
24344,
24345,
29035,
},
["Copy of Master Angler"] = {
24346,
},
["Sprint de guepardo"] = {
24348,
},
["Invocar raptor del Señor de la Sangre"] = {
24349,
},
["Caída segura 10"] = {
24350,
},
["Mirada de demosaurio"] = {
1300493,
1300496,
},
["Apertura de bolsa azur"] = {
24376,
},
["Daño cerebral"] = {
24388,
},
["Test de golpe"] = {
24393,
},
["Test Pet Passive"] = {
24401,
},
["Ensordecido"] = {
24402,
},
["Aspectos excelentes"] = {
24416,
},
["Brillo de Zanza"] = {
30003,
},
["Chirrido desmoralizador"] = {
24423,
24424,
24577,
24578,
24579,
24580,
24581,
24582,
},
["Espíritu de Zandalar"] = {
24425,
355365,
},
["Golpe crítico con hechizos Sagrados aumentado"] = {
24426,
},
["Frasco de diamante"] = {
1318070,
},
["Torbellino mejorado"] = {
24431,
1310315,
},
["Revivir mascota mejorado"] = {
24443,
1293639,
},
["Luz Sagrada mejorada"] = {
24457,
},
["Bendiciones mejoradas"] = {
24460,
},
["Choque de Escarcha mejorado"] = {
24461,
},
["Descarga de relámpagos mejorada"] = {
24462,
},
["Ceguera mejorada"] = {
24469,
},
["Eviscerar y ruptura mejorado"] = {
24471,
},
["Destruir resguardos"] = {
24474,
},
["Fuego feérico mejorado"] = {
24479,
},
["Punición y Fuego Sagrado mejorados"] = {
24482,
},
["Control mental mejorado"] = {
24483,
},
["Espiral de la muerte mejorada"] = {
24487,
},
["Resistencia a las Sombras"] = {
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
["Resistencia a lo Arcano"] = {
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
["Ráfaga de energía"] = {
460886,
},
["Armadura natural"] = {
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
["Armadura quebradiza"] = {
24575,
24590,
29284,
},
["Desuello mejorado"] = {
24591,
1286238,
},
["Punto de lanzamiento de hechizo de la Peste: crear salpicadura y temblor"] = {
24593,
},
["Cautivar"] = {
24594,
},
["Invocar arácnida Razzashi"] = {
24598,
},
["Remolino de telaraña"] = {
24600,
},
["Comunicación - invocar a otro objetivo"] = {
24601,
},
["Crear círculo de invocación del corazón de Hakkar"] = {
24602,
},
["Portal de la locura"] = {
24620,
24621,
},
["Volver a estar sobrio"] = {
24635,
},
["Crear galón de consolación de la Garganta Grito de Guerra"] = {
24637,
},
["Mil hojas"] = {
24649,
24767,
364098,
},
["Reputación en Darnassus"] = {
24650,
},
["TEST 100 STR DND"] = {
24653,
},
["Leotardos de dragontina azul"] = {
24654,
},
["Guanteletes de dragontina verde"] = {
24655,
},
["Poder inestable"] = {
24659,
29275,
},
["Fuerza agitada"] = {
24662,
29288,
},
["MB desactivado"] = {
24675,
},
["MB activado"] = {
24676,
},
["GY Med Activador"] = {
24677,
},
["GY Med Alianza"] = {
24678,
},
["GY Med Horda"] = {
24679,
},
["Invocar ilusiones de pesadilla"] = {
24681,
24728,
24729,
},
["Aspecto de Mar'li"] = {
467999,
},
["Aspecto de Jeklik"] = {
24687,
467995,
},
["Aspecto de Venoxis"] = {
467997,
},
["Aspecto de Thekal"] = {
24689,
468000,
},
["Aspecto de Arlokk"] = {
24690,
468001,
468488,
468491,
468492,
},
["Poder Hakkar"] = {
24692,
},
["Poder Hakkar fallido"] = {
24693,
},
["Aura de Halloween"] = {
24702,
},
["Invocación del Hombre de Mimbre"] = {
24705,
},
["Traje de ninja"] = {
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
["Truco"] = {
24714,
24750,
},
["Trato"] = {
24715,
},
["Mascota feliz"] = {
24716,
24722,
},
["Transformación buru"] = {
24721,
},
["Debilitar"] = {
1232192,
},
["Lost Badge Agent of Nozdormu DND"] = {
24727,
},
["Prep cañón"] = {
24730,
24743,
24754,
24831,
24832,
},
["Invocar templario, Aleatorio"] = {
24734,
},
["Alas mágicas"] = {
24742,
},
["Invocar templario"] = {
24744,
24756,
24758,
24760,
},
["Invocar templario, Activador"] = {
24745,
},
["Disfraz de cultor Crepuscular"] = {
24746,
},
["Invocar templario del Fuego, Activador"] = {
24747,
},
["Truco o trato"] = {
24751,
},
["Invocar templario del Aire, Activador"] = {
24757,
},
["Invocar templario de la Tierra Activador"] = {
24759,
},
["Invocar templario del Agua, Activador"] = {
24761,
},
["Invocar al Duque, Activador"] = {
24762,
},
["Invocar al Duque Aleatorio"] = {
24763,
},
["Invocar al Duque"] = {
24765,
24768,
24770,
24772,
},
["Invocar al Duque del Fuego, Activador"] = {
24766,
},
["Invocar al Duque del Aire, Activador"] = {
24769,
},
["Invocar al Duque de la Tierra, Activador"] = {
24771,
},
["Invocar al Duque del Agua, Activador"] = {
24773,
},
["Niebla onírica"] = {
24777,
24780,
24956,
},
["Copy of Summon Duke"] = {
24783,
},
["Invocar Real, Aleatorio"] = {
24784,
},
["Invocar Real, Activador"] = {
24785,
},
["Invocar Real"] = {
24786,
24788,
24789,
24790,
},
["Invocar Fuego Real, Activador"] = {
24787,
},
["Invocar Aire Real, Activador"] = {
24791,
},
["Invocar Tierra Real, Activador"] = {
24792,
},
["Invocar Agua Real, Activador"] = {
24793,
},
["Albóndigas del desierto ahumadas"] = {
24801,
},
[" Albóndigas del desierto ahumadas"] = {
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
["Sombra de espíritu visual"] = {
24809,
1215375,
},
["Niebla envolvente"] = {
460545,
},
["Invocar sombra de Taerar"] = {
24841,
24842,
24843,
1214008,
1214010,
1214011,
},
["Golpes críticos de Naturaleza aumentados"] = {
24852,
},
["Forma de lechúcico lunar"] = {
24858,
},
["Crear premio de la BlizzCon"] = {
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
["Menta de Entrañas"] = {
24875,
},
["Desaparición de sombras de Taerar"] = {
24886,
},
["Efecto en oso de Corazón de lo Salvaje"] = {
24899,
},
["Efecto en felino de Corazón de lo Salvaje"] = {
24900,
},
["Invocar champiñón pútrido"] = {
24904,
1213166,
},
["Aura de Emeriss"] = {
24906,
1213165,
},
["Guardia de bandera"] = {
24920,
},
["Puntos de honor +398"] = {
24923,
24965,
},
["Dulces de Halloween"] = {
24924,
24925,
24926,
24927,
},
["100 salud"] = {
24931,
},
["Cañón"] = {
24933,
27766,
},
["Invocar tanque teledirigido"] = {
24934,
24935,
},
["Tanque teledirigido"] = {
24936,
},
["Usar consola de control"] = {
24937,
},
["Consola de control cercano"] = {
24938,
},
["Invocar murky"] = {
24939,
},
["Estado defensivo 2"] = {
24948,
},
["Defensive State 2 (DND)"] = {
24949,
},
["Crear marca de Honor Grito de Guerra (perdedor)"] = {
24950,
},
["Crear marca de Honor Grito de Guerra (ganador)"] = {
24951,
},
["Marca de Honor de la Cuenca de Arathi (perdedor)"] = {
24952,
},
["Marca de Honor de la Cuenca de Arathi (ganador)"] = {
24953,
},
["Marca de Honor del Valle de Alterac (perdedor)"] = {
24954,
},
["Marca de Honor del Valle de Alterac (ganador)"] = {
24955,
},
["Desaparición de champiñones pútridos"] = {
24958,
},
["500 p. salud"] = {
24959,
},
["Puntos de honor +50"] = {
24960,
},
["Puntos de honor +82"] = {
24961,
},
["Puntos de honor +138"] = {
24962,
},
["Puntos de honor +228"] = {
24963,
},
["Puntos de honor +378"] = {
24964,
},
["Puntos de honor +2388"] = {
24966,
},
["Gong"] = {
24967,
},
["Espíritu tranquilo"] = {
24968,
},
["Eliminar truco o trato"] = {
24982,
},
["Bebé múrloc Pasivo"] = {
24983,
},
["Invocar múrloc bebé (azul)"] = {
24985,
},
["Invocar múrloc bebé (verde)"] = {
24986,
},
["Invocar múrloc bebé (naranja)"] = {
24987,
},
["Invocar múrloc bebé (blanco)"] = {
24988,
},
["Invocar múrloc bebé (rosa)"] = {
24989,
},
["Invocar múrloc bebé (morado)"] = {
24990,
},
["Transformación demoníaca"] = {
24992,
1229249,
},
["Poder de ataque: feral (+154)"] = {
24994,
},
["Sombra de Malfurion"] = {
24999,
},
["Invocar zeppelín teledirigido"] = {
25005,
25006,
},
["Brasa guardiana del Hombre de Mimbre"] = {
25007,
},
["Emplazar mina"] = {
25024,
},
["Disparar cohete"] = {
25030,
},
["Disparar misil"] = {
25031,
},
["Aparición elemental"] = {
25035,
},
["Valor de bloqueo 12"] = {
25036,
},
["Fantasma verde visual"] = {
25039,
},
["Aumentar amenaza"] = {
25063,
},
["Disminuir amenaza"] = {
25070,
},
["Reflejos de cobra"] = {
25077,
},
["Transformación héroe"] = {
25098,
},
["Destransformar héroe"] = {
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
["Despertar de Merithra"] = {
25145,
},
["Sleep Visual DND"] = {
25148,
},
["Venganza de Arygos"] = {
25149,
},
["Lluvia de arrabio"] = {
25150,
},
["Invocar zángano Vekniss"] = {
25151,
},
["Zánganos campestres"] = {
25152,
},
["Efecto de zánganos campestres"] = {
25153,
},
["Misión: autodrenaje de maná"] = {
25157,
},
["Llamar a barrera centelleante"] = {
25159,
},
["Llamar a Glifos de amparo"] = {
25166,
},
["Llamar a los ancestros"] = {
25167,
},
["Tumba de Escarcha"] = {
25168,
},
["Justicia ígnea"] = {
25169,
461555,
},
["Time Stop Visual DND"] = {
25171,
},
["Merithra's Wake Visual DND"] = {
25172,
},
["Ataque triple"] = {
25175,
},
["Fuerza de Ossirian"] = {
25176,
},
["Staghelm Shatters Hammer DND"] = {
25182,
},
["Supercristal"] = {
25186,
},
["Invocar cristal de Ossirian"] = {
25192,
},
["Desaparición de cristal osirio"] = {
25193,
},
["Desaparición de ayudantes"] = {
25194,
},
["Disparar Fusilero de Silithus de largo alcance"] = {
25200,
},
["Anachronos Quest Credit DND"] = {
25201,
},
["Consumir"] = {
25378,
25769,
25775,
26193,
436474,
},
["Fuegos artificiales"] = {
459153,
461477,
1234895,
1252026,
},
["Orden de ataque"] = {
25471,
25473,
},
["Efecto de fuego artificial, esbirro del Festival Lunar"] = {
25495,
},
["DespejarTodo"] = {
25565,
28471,
},
["Chocatrueno"] = {
474444,
},
["Idol of Neptulon DND"] = {
25600,
},
["Odio al segundo"] = {
25604,
},
["Herida mortal"] = {
25646,
28467,
1229005,
},
["Trampa de arena"] = {
25648,
26524,
},
["Copy of Tail Sweep"] = {
25653,
},
["Recipe: DIRGE TEST LEARN"] = {
25666,
},
["Dracónico inferior"] = {
25674,
},
["Canción de sirena"] = {
25678,
},
["Energizar"] = {
25685,
1290506,
435982,
1290507,
1290508,
1290509,
},
["Superbola de nieve"] = {
25686,
25687,
},
["Alimento cerebral"] = {
25690,
25691,
25701,
25703,
25887,
25889,
},
["Galleta enriquecida con maná vieja"] = {
25697,
},
["Invocar a Enjambrista Colmen'Zara"] = {
25708,
},
["Teletransporte de enjambrista Colmen'Zara"] = {
25709,
25825,
25826,
25827,
25828,
},
["Comienzo de bucle de enjambrista Colmen'Zara"] = {
25711,
},
["Autoforzarse: reverencia"] = {
25716,
},
["Penetración de hechizos"] = {
25717,
25718,
25766,
},
["Alimentar"] = {
25721,
},
["Efecto de agro en larva Colmen'Zara"] = {
25724,
},
["Efecto de miedo en Larva Colmen'Zara"] = {
25726,
},
["Agua oscura"] = {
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
["Muerte sangrienta"] = {
25770,
},
["Dominación mental"] = {
25772,
},
["Voluntad de Weavil"] = {
25773,
},
["Summon Narain's Special Bag DND"] = {
25784,
},
["Summon Arcanite Buoy DND"] = {
25785,
},
["Invocar linaje de Yauj"] = {
25789,
},
["Bolsa de demonio Xandivious"] = {
25791,
},
["Desaparición de linaje"] = {
25792,
},
["Beneficio recompensa de Ahn'Qiraj (cuerpo a cuerpo: 20)"] = {
25794,
},
["Beneficio recompensa de Ahn'Qiraj (cuerpo a cuerpo: 40)"] = {
25795,
},
["Beneficio recompensa de Ahn'Qiraj (cuerpo a cuerpo: 60)"] = {
25796,
},
["Beneficio recompensa de Ahn'Qiraj (hechizo: 20)"] = {
25797,
},
["Beneficio recompensa de Ahn'Qiraj (hechizo: 40)"] = {
25798,
},
["Beneficio recompensa de Ahn'Qiraj (hechizo: 60)"] = {
25799,
},
["Beneficio recompensa de Ahn'Qiraj (activador: 20)"] = {
25800,
},
["Aura de frenesí"] = {
25801,
},
["Beneficio recompensa de Ahn'Qiraj (activador: 40)"] = {
25802,
},
["Beneficio recompensa de Ahn'Qiraj (activador: 60)"] = {
25803,
},
["Crear falla del sueño"] = {
25813,
},
["Foco"] = {
25824,
},
["Activador de teletransporte de enjambrista Colmen'Zara"] = {
25830,
},
["Bucle 1 de enjambrista Colmen'Zara"] = {
25833,
},
["Bucle 2 de enjambrista Colmen'Zara"] = {
25834,
},
["Bucle 3 de enjambrista Colmen'Zara"] = {
25835,
},
["Sanación en masa"] = {
25839,
},
["Desaparición de enjambristas"] = {
25842,
},
["Crear informe de exploración de Colmen'Zora"] = {
25843,
},
["Enjambre de enjambristas Colmen'Zara"] = {
25844,
},
["Crear informe de exploración Colmen'Ashi"] = {
25845,
},
["Eranikus Night Elf DND"] = {
25846,
},
["Crear informe de exploración Colmen'Regal"] = {
25847,
},
["Test Enemy Crit Bonus - 10%"] = {
25848,
},
["Vaciar jarra festiva"] = {
25850,
},
["Crear jarra festiva llena"] = {
25854,
25856,
},
["Call Scepter DND"] = {
25861,
},
["Copy of Summon Skeletal Servant"] = {
25862,
},
["Invocar Tanque de batalla qiraji negro"] = {
25863,
26655,
31700,
},
["Jarra festiva de drenaje de voluntad"] = {
25864,
},
["Invocar pegote de Viscidus"] = {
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
["Invocar pegotes de Viscidus"] = {
25885,
},
["Víscido encogiendo"] = {
25893,
27934,
},
["Crecimiento víscido"] = {
25897,
},
["Daño con arma 04"] = {
25901,
},
["Teletransportar víscido"] = {
25904,
},
["Invisibilizarse"] = {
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
["Debilidad víscida de Escarcha"] = {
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
["Activar explosión víscida"] = {
25938,
},
["Encaprichamiento"] = {
25947,
},
["Efecto de polvo de reno"] = {
25952,
},
["Sentencia mejorada"] = {
25956,
},
["Penetración de hechizos mejorada 03"] = {
25975,
},
["linaje de Nozdormu +1000"] = {
25992,
},
["Membrana de Viscidus"] = {
25994,
},
["Bola de nieve prueba visual"] = {
25995,
},
["Bola de nieve duradera visual"] = {
25996,
},
["Llamar a guardián Vekniss"] = {
25998,
},
["Nube de bolas de nieve"] = {
26000,
},
["Reputación - Jefe del templo de Ahn'Qiraj"] = {
26001,
},
["Activador de suicido de víscido"] = {
26003,
},
["Muérdago"] = {
26218,
},
["Respuesta al muérdago"] = {
26005,
},
["Rotar 360º"] = {
26009,
},
["Yeti mecánico tranquilo"] = {
26011,
26012,
},
["Desertor"] = {
1299099,
},
["En campo de batalla"] = {
26014,
},
["Campo de batalla finalizado"] = {
26015,
},
["Búsqueda de justicia"] = {
26022,
},
["Víscido ralentizado"] = {
26034,
},
["¡Celebra los buenos tiempos!"] = {
26035,
},
["Víscida más ralentizado"] = {
26036,
},
["Invocar Muñeco de nieve"] = {
26045,
},
["Túmulos sucios reventados"] = {
26057,
},
["Invocar túmulos de Ouro"] = {
26058,
},
["Invocar escarabajos de Ouro"] = {
26060,
},
["Invocar a Ouro"] = {
26061,
26642,
},
["Lanzar nacimiento"] = {
26062,
},
["Ouro sumergido visual"] = {
26063,
},
["Escudo de caparazón"] = {
26064,
26065,
},
["Establecer salud Ouro"] = {
26075,
},
["Guardar salud Ouro"] = {
26076,
},
["Patrón: bolsa de tela vil del Núcleo"] = {
26091,
},
["Túmulo sucio Pasivo"] = {
26092,
},
["Pisotón de trueno"] = {
26094,
26189,
26190,
455991,
457614,
459290,
469878,
470103,
1264456,
},
[" Bolsa de tela vil"] = {
26095,
},
["Jandice Drops Journal DND"] = {
26096,
},
["Ruptura terrenal"] = {
26100,
26101,
26139,
412528,
},
["Barrido"] = {
26103,
},
["Activador sumergido de Ouro"] = {
26104,
},
["Mirada"] = {
26105,
},
["Bonus de renacimiento de Génesis"] = {
26106,
},
["Bonus de finalización de símbolos de vida inagotable"] = {
26107,
},
["Bonus de Grito del conquistador"] = {
26109,
},
["Bonus de Atronar del conquistador"] = {
26110,
},
["Bonus de intercepción de armadura de batalla de fuerza implacable"] = {
26111,
},
["Bonus de evasión de mortífero"] = {
26112,
},
["Bonus de evisceración de mortífero"] = {
26113,
},
["Bonus de emblemas de las sombras ocultas para Hacer picadillo"] = {
26114,
},
["Truhán durmiente"] = {
26115,
},
["Bonus por inmolación de clamacondenas"] = {
26116,
},
["Bonus de mascota por implementos de los nombres prohibidos"] = {
26118,
},
["Copy of Increase Nature Dam 50"] = {
26120,
},
["Bonus de Sanación en cadena de clamatormentas"] = {
26122,
},
["Bonus de Ofrenda de tormenta de recolección para Cadena de relámpagos"] = {
26123,
},
["Reputación con la Horda"] = {
26125,
},
["Reputación con la Alianza"] = {
26126,
},
["Bonus de ventisca del enigma"] = {
26127,
},
["Bonus de resistencia del enigma"] = {
26128,
},
["Invocar base de gusano de arena"] = {
26133,
31768,
},
["Rotar -360º"] = {
26136,
},
["Rotar activador"] = {
26137,
},
["Invocar tentáculo gárfico"] = {
26140,
},
["Invocar tentáculo ocular"] = {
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
["Invocar tentáculos oculares"] = {
26152,
26769,
370187,
370188,
370189,
371047,
},
["Aumentar sanación 90"] = {
26154,
},
["Caparazón de C'Thun"] = {
26156,
},
["PX-238 Maravoltio Invernal"] = {
26157,
26272,
26273,
26274,
},
["Reputación con Gnomeregan"] = {
26159,
},
["Reputación con Forjaz"] = {
26160,
},
["Reputación en Ventormenta"] = {
26161,
},
["Reputación de Orgrimmar"] = {
26162,
},
["Reputación en Lanza Negra"] = {
26163,
},
["Reputación en Entrañas"] = {
26164,
},
["Reputación en Cima del Trueno"] = {
26165,
},
["Machaque colosal"] = {
26167,
},
["Bonus de sanación de oráculo"] = {
26169,
},
["Duración de Renovar aumentada"] = {
26171,
},
["Palabra de las Sombras de sabiduría infinita: bonus de dolor"] = {
26172,
},
["Bonus de disparo Arcano de asediador"] = {
26173,
},
["Bonus por disparo de Fuego rápido de asediador"] = {
26174,
},
["Penetración de hechizos mejorada 10"] = {
26175,
},
["Bonus de mascota de sendero no visto"] = {
26176,
},
["Excavar"] = {
26182,
26183,
},
["Teletransportar tentáculo gárfico gigante"] = {
26191,
371286,
},
["Disfraz navideño de Maestro Oscuro Gandling"] = {
26199,
},
["Maestro oscuro navideño Gandling"] = {
26200,
},
["Penetración de hechizos 150 resistencia al Fuego"] = {
26203,
},
["Penetración de hechizos 150 resistencia a la Escarcha"] = {
26204,
},
["Teletransportar tentáculo gárfico gigante activador"] = {
26205,
},
["Crear muérdago"] = {
26206,
},
["Crear baya fresca"] = {
26207,
},
["Maestro cañonero de Navidad Willey"] = {
26209,
},
["Príncipe navideño Tortheldrin"] = {
26210,
},
["Emperador navideño Dagran Thaurissan"] = {
26212,
},
["Invocar tentáculos gárficos gigantes"] = {
26213,
26216,
26217,
},
["Jefe de Guerra Rend Puño Negro navideño"] = {
26214,
},
["Maestro de guerra navideño Voone"] = {
26215,
},
["Salir del estómago"] = {
26221,
26224,
26230,
},
["Aumentar sanación 121"] = {
26228,
},
["Goraluk Yunquegrieta navideño"] = {
26231,
},
["Transformación C'Thun - > Fase 2"] = {
26232,
},
["Sumersión visual"] = {
26234,
28819,
},
["Cthun vulnerable"] = {
26235,
},
["Invocar tentáculos bucales"] = {
26236,
26237,
},
["Juerguista invernal: humano"] = {
26239,
},
["Juerguista invernal: humana"] = {
26240,
},
["Juerguista invernal: enano"] = {
26241,
},
["Juerguista invernal: enana"] = {
26242,
},
["Juerguista invernal: goblin hembra"] = {
26243,
},
["Juerguista invernal: goblin macho"] = {
26244,
},
["Juerguista invernal: elfa"] = {
26245,
},
["Juerguista invernal: elfo"] = {
26246,
},
["Juerguista invernal: orco hembra"] = {
26247,
},
["Juerguista invernal: orco macho"] = {
26248,
},
["Juerguista invernal: tauren hembra"] = {
26249,
},
["Juerguista invernal: tauren macho"] = {
26250,
},
["Juerguista invernal: trol hembra"] = {
26251,
},
["Juerguista invernal: trol macho"] = {
26252,
},
["Juerguista invernal: no-muerta"] = {
26253,
},
["Juerguista invernal: No-muerto"] = {
26254,
},
["Comprobar restablecimiento"] = {
26255,
26256,
26257,
},
["Desaparición"] = {
26264,
1257057,
},
["Autodesaparición"] = {
26268,
26270,
467762,
1231902,
1237638,
},
["Impacto de suelo rocoso"] = {
26271,
},
["PX-238 Maravoltio Invernal TRAP"] = {
26275,
},
["Disparar a fusilero tauren"] = {
26282,
},
["Penetración de hechizos mejorada 05"] = {
26283,
},
["Invocar activador Ouro"] = {
26284,
},
["Teletransporte activador Ouro"] = {
26285,
},
["Invocar base rocosa"] = {
26287,
},
["Traca de cohetes, azul: N"] = {
26300,
},
["Traca de cohetes, azul: D"] = {
26301,
},
["Traca de cohetes, azul: SE"] = {
26302,
},
["Traca de cohetes, azul: SO"] = {
26303,
},
["Traca de cohetes, roja: D"] = {
26305,
},
["Traca de cohetes, roja: N"] = {
26306,
},
["Traca de cohetes, roja: SE"] = {
26307,
},
["Traca de cohetes, roja: SO"] = {
26308,
},
["Traca de cohetes, verde: D"] = {
26309,
},
["Traca de cohetes, verde: N"] = {
26310,
},
["Traca de cohetes, verde: SE"] = {
26311,
},
["Traca de cohetes, verde: SO"] = {
26312,
},
["Traca de cohetes, morada: D"] = {
26313,
},
["Traca de cohetes, morada: N"] = {
26314,
},
["Traca de cohetes, morada: SE"] = {
26315,
},
["Traca de cohetes, morada: SO"] = {
26316,
},
["Traca de cohetes, blanca: D"] = {
26317,
},
["Traca de cohetes, blanca: N"] = {
26318,
},
["Traca de cohetes, blanca: SE"] = {
26319,
},
["Traca de cohetes, blanca: SO"] = {
26320,
},
["Traca de cohetes, amarilla: D"] = {
26321,
},
["Traca de cohetes, amarilla: N"] = {
26322,
},
["Traca de cohetes, amarilla: SE"] = {
26323,
},
["Traca de cohetes, amarilla: SO"] = {
26324,
},
["Invocar tentáculo bucal"] = {
26332,
1216141,
},
["Ira de Colmillosauro"] = {
26339,
26341,
},
["Desaparición de élite kaldorei"] = {
26340,
},
["Evento Rajaxx - Bonus de facción cenario"] = {
26342,
26523,
},
["Cohete, AZUL"] = {
26344,
},
["Cohete, VERDE"] = {
26345,
},
["Cohete, MORADO"] = {
26346,
},
["Cohete, ROJO"] = {
26347,
},
["Cohete, BLANCO"] = {
26348,
},
["Cohete, AMARILLO"] = {
26349,
},
["Cohete, GRANDE AZUL"] = {
26351,
},
["Cohete, GRANDE VERDE"] = {
26352,
},
["Cohete, GRANDE MORADO"] = {
26353,
},
["Cohete, GRANDE ROJO"] = {
26354,
},
["Cohete, GRANDE BLANCO"] = {
26355,
},
["Cohete, GRANDE AMARILLO"] = {
26356,
},
["Traca de cohetes, azul: U"] = {
26357,
},
["Traca de cohetes, verde: U"] = {
26358,
},
["Traca de cohetes, morada: U"] = {
26359,
},
["Traca de cohetes, roja: U"] = {
26360,
},
["Traca de cohetes, blanca: U"] = {
26361,
},
["Traca de cohetes, amarilla: U"] = {
26362,
},
["DespejTodoDemás"] = {
26368,
},
["Vela de Elune"] = {
26622,
26623,
26624,
26625,
26636,
26649,
},
["Crear invitación al Festival Lunar"] = {
26375,
},
["Combo PROC Test"] = {
26376,
},
["Mi pequeño PROC"] = {
26377,
},
["Chillido penetrante"] = {
26379,
},
["Presagista elfo de la noche"] = {
26383,
},
["Vendedor elfo de la noche del Festival lunar"] = {
26384,
},
["Copy of Hallow's End Candy"] = {
26387,
},
["Luz lunar del augurio"] = {
26392,
},
["Bendición de Elune"] = {
26393,
},
["Bendición de Elune (crédito de misión)"] = {
26394,
},
["Invocar portal de estado de base"] = {
26396,
},
["Invocar tentáculos gárficos"] = {
26397,
26398,
},
["Desaparición de tentáculos"] = {
26399,
},
["Desaparición de portal de tienda"] = {
26404,
},
["Aumentar daño por Fuego 57"] = {
26405,
},
["Desaparición de avispón Colmen'Zara"] = {
26447,
},
["Aumentar sanación 143"] = {
26461,
},
["¡Suerte del Festival!"] = {
26462,
},
["Escudo mercúrico"] = {
26464,
26465,
29286,
1213210,
1213211,
1213221,
},
["Invocar a muñeco de nieve"] = {
26468,
},
["Error de teletransporte al Festival Lunar"] = {
26471,
},
["Invocar portal gigante de estado de base"] = {
26477,
},
["Perspicacia de los qiraji"] = {
26481,
},
["Traca de cohetes, azul grande: D"] = {
26483,
},
["Traca de cohetes, azul grande: N"] = {
26484,
},
["Traca de cohetes, azul grande: SE"] = {
26485,
},
["Traca de cohetes, azul grande: SO"] = {
26486,
},
["Traca de cohetes, azul grande: U"] = {
26487,
},
["Entrando a campo de batalla"] = {
26489,
},
["Traca de cohetes, verde grande: D"] = {
26491,
},
["Traca de cohetes, verde grande: N"] = {
26492,
},
["Traca de cohetes, verde grande: SE"] = {
26493,
},
["Traca de cohetes, verde grande: SO"] = {
26494,
},
["Traca de cohetes, verde grande: U"] = {
26495,
},
["Traca de cohetes, morada grande: D"] = {
26496,
},
["Traca de cohetes, morada grande: N"] = {
26497,
},
["Traca de cohetes, morada grande: SE"] = {
26498,
},
["Traca de cohetes, morada grande: SO"] = {
26499,
},
["Traca de cohetes, morada grande: U"] = {
26500,
},
["Traca de cohetes, roja grande: D"] = {
26501,
},
["Traca de cohetes, roja grande: N"] = {
26502,
},
["Traca de cohetes, roja grande: SE"] = {
26503,
},
["Traca de cohetes, roja grande: SO"] = {
26504,
},
["Traca de cohetes, roja grande: u"] = {
26505,
},
["Traca de cohetes, blanca grande: D"] = {
26506,
},
["Traca de cohetes, blanca grande: N"] = {
26507,
},
["Traca de cohetes, blanca grande: SE"] = {
26508,
},
["Traca de cohetes, blanca grande: SO"] = {
26509,
},
["Traca de cohetes, blanca grande: U"] = {
26510,
},
["Traca de cohetes, amarilla grande: D"] = {
26511,
},
["Traca de cohetes, amarilla grande: N"] = {
26512,
},
["Traca de cohetes, amarilla grande: SE"] = {
26513,
},
["Traca de cohetes, amarilla grande: SO"] = {
26514,
},
["Traca de cohetes, amarilla grande: U"] = {
26515,
},
["Emisario elfo de la noche del Festival lunar"] = {
26520,
},
["Fortuna Lunar"] = {
26522,
},
["Invocar a reno"] = {
26528,
26530,
},
["Copy of Summon Snowman"] = {
26531,
},
["Invocar a ayudante"] = {
26533,
26534,
26536,
26537,
},
["Invocar larva Colmen'Zara"] = {
26538,
26539,
},
["Augurio, autoinflexión"] = {
26544,
},
["Anular"] = {
26787,
},
["Invocar activador Viscidus"] = {
26564,
},
["Muerte del profeta Skeram"] = {
26570,
},
["Desaparición de babosas tóxicas"] = {
26585,
},
["Cancelar satisfacción plena"] = {
26589,
},
["Teletransporte imagen"] = {
26591,
},
["Desaparición de base"] = {
26594,
},
["Efecto de inmunidad: irritar y atacarme"] = {
26602,
},
["Inicializar gemelo"] = {
26603,
},
["Invisibilidad de Alucinación"] = {
26604,
},
["Desaparición de Pegote"] = {
26608,
},
["Golpe desequilibrante"] = {
26613,
462584,
},
["Invocar túmulo de Ouro"] = {
26617,
},
["Desaparición de gusanos"] = {
26618,
},
["Invocar escarabajos de Ouro periódicos"] = {
26619,
},
["Área de quemadura de maná"] = {
26626,
},
["Suicidio gemelo"] = {
26628,
},
["Aparición de crías Vekniss"] = {
26630,
26631,
26632,
},
["Velocidad de pegote"] = {
26633,
26634,
},
["Teletransporte gemelo visual"] = {
26638,
},
["Reinicio de muerte instantánea"] = {
26644,
},
["Efecto activador de huevo buru"] = {
26646,
},
["Efecto de estómago reventado"] = {
26648,
},
["Copy of Mortal Strike"] = {
26652,
},
["Copy of Sweeping Strikes"] = {
26653,
},
["Amenaza"] = {
26658,
27674,
403828,
442226,
442233,
1219475,
1238678,
},
["Valentín"] = {
26663,
26923,
26924,
27547,
27548,
27549,
27550,
},
["El poder de la amistad"] = {
26664,
},
["Recibir objeto de afecto"] = {
26665,
},
["Escudo de daño2"] = {
26666,
},
["dmg8"] = {
26667,
},
["Crear dulce de corazón"] = {
26668,
26670,
26671,
26672,
26673,
26674,
26675,
26676,
},
["Adorado"] = {
26680,
},
["Get Gosssip, Test"] = {
26683,
},
["Chismorreo, hombre"] = {
26684,
},
["Chismorreo, mujer"] = {
26685,
},
["Aumentar sanación 110"] = {
26690,
},
["Aumentar daño por Fuego 59"] = {
26694,
},
["Aumentar daño por Fuego 60"] = {
26695,
},
["Aumentar daño por Fuego 61"] = {
26696,
},
["Aumentar daño por Fuego 63"] = {
26697,
},
["Aumentar daño por Fuego 64"] = {
26698,
},
["Aumentar daño por Fuego 66"] = {
26699,
},
["Aumentar daño por Fuego 67"] = {
26700,
},
["Aumentar daño por Fuego 69"] = {
26701,
},
["Aumentar daño por Fuego 70"] = {
26702,
},
["Aumentar daño por Fuego 72"] = {
26703,
},
["Aumentar daño Arcano 56"] = {
26704,
},
["Aumentar daño Arcano 57"] = {
26705,
},
["Aumentar daño Arcano 59"] = {
26706,
},
["Aumentar daño Arcano 60"] = {
26707,
},
["Aumentar daño Arcano 61"] = {
26708,
},
["Aumentar daño Arcano 63"] = {
26709,
},
["Aumentar daño Arcano 64"] = {
26710,
},
["Aumentar daño Arcano 66"] = {
26711,
},
["Aumentar daño Arcano 67"] = {
26712,
},
["Aumentar daño Arcano 69"] = {
26713,
},
["Aumentar daño Arcano 70"] = {
26714,
},
["Aumentar daño Arcano 72"] = {
26715,
},
["Aumentar daño de las Sombras 56"] = {
26728,
},
["Aumentar daño de las Sombras 57"] = {
26729,
},
["Aumentar daño de las Sombras 59"] = {
26730,
},
["Aumentar daño de las Sombras 60"] = {
26731,
},
["Aumentar daño de las Sombras 61"] = {
26732,
},
["Aumentar daño de las Sombras 63"] = {
26733,
},
["Aumentar daño de las Sombras 66"] = {
26734,
},
["Aumentar daño de las Sombras 67"] = {
26735,
},
["Aumentar daño de las Sombras 70"] = {
26736,
},
["Aumentar daño de las Sombras 72"] = {
26737,
},
["Invocar tentáculos oculares gigantes"] = {
26766,
26767,
26768,
},
["Detectar amor"] = {
26802,
},
["Aumentar sanación 187"] = {
26814,
},
["Invocar activador en combate"] = {
26837,
},
["Desaparición de activador en combate"] = {
26838,
348250,
},
["Amoroso"] = {
26869,
},
["Amorous Timer, Standard Test"] = {
26870,
},
["Eliminar la pasión"] = {
26879,
},
["Odio al 75%"] = {
26886,
},
["Descorazonado"] = {
26898,
},
["Recibir recompensa Y objeto de misión, común, Darnassus"] = {
26901,
},
["Cancelar Corazón roto, crear pulsera"] = {
26921,
},
["Invocar osito panda"] = {
26972,
},
["Crear premio de la BlizzCon (Euro)"] = {
26973,
},
["Crear premio invitación de Corea"] = {
26974,
},
["Cancelar Peste espeluznante"] = {
27027,
},
["Sword Specialization (OLD)"] = {
27035,
},
["Salud de mascota aumentada +3%"] = {
27039,
},
["Golpes críticos de mascota aumentados +2%"] = {
27042,
},
["Test diamante negro"] = {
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
["Daño de mascota aumentado +3%"] = {
27205,
468267,
},
["Armadura de mascota aumentada +10%"] = {
27208,
},
["Recibir recompensa Y objeto de misión, guardia de Ventormenta"] = {
27242,
},
["Recibir recompensa Y objeto de misión, guardia de Forjaz"] = {
27244,
},
["Recibir recompensa Y objeto de misión, guardia de Darnassus"] = {
27245,
},
["Recibir recompensa Y objeto de misión, guardia de Entrañas"] = {
27246,
},
["Recibir recompensa Y objeto de misión, guardia de Orgrimmar"] = {
27247,
},
["Recibir recompensa Y objeto de misión, guardia de Cima del Trueno"] = {
27248,
},
["Invocar asesino espectral"] = {
27249,
},
["daño8"] = {
27254,
},
["daño9"] = {
27255,
},
["daño10"] = {
27258,
},
["daño11"] = {
27261,
},
["Succión de energía"] = {
27287,
27288,
27289,
},
["Invocar bastón mágico"] = {
27291,
},
["Determinación de guerrero"] = {
450589,
},
["Destilador ectoplásmico"] = {
27420,
},
["Copy of Summon Party Bot"] = {
27429,
},
["Cólera del Cruzado"] = {
27498,
},
["Recibir recompensa Y objeto de misión, común, Forjaz"] = {
27503,
},
["Recibir objeto de misión, guardia de Darnassus"] = {
27504,
},
["Recibir recompensa Y objeto de misión, común, Orgrimmar"] = {
27505,
},
["Recibir objeto de misión, guardia de Forjaz"] = {
27506,
},
["Recibir objeto de misión, guardia Orgrimmar"] = {
27507,
},
["Recibir recompensa Y objeto de misión, común, Ventormenta"] = {
27509,
},
["Recibir objeto de misión, guardia de Ventormenta"] = {
27510,
},
["Recibir recompensa Y objeto de misión, común, Cima del Trueno"] = {
27511,
},
["Recibir recompensa Y objeto de misión, común, Entrañas"] = {
27512,
},
["Recibir objeto de misión, guardia de Cima del Trueno"] = {
27513,
},
["Recibir objeto de misión, guardia de Entrañas"] = {
27515,
},
["Penetración de hechizos mejorada 02"] = {
27516,
},
["Recibir objeto de misión, común, Darnassus"] = {
27519,
},
["Recibir objeto de misión, común, Forjaz"] = {
27520,
},
["Copy of Aura of the Blue Dragon"] = {
27521,
},
["Recibir objeto de misión, común, Orgrimmar"] = {
27523,
},
["Recibir objeto de misión, común, Cima del Trueno"] = {
27524,
},
["Recibir objeto de misión, común, Ventormenta"] = {
27525,
},
["Recibir objeto de misión, común, Entrañas"] = {
27529,
},
["Crear Reemplazo del Amuleto de Lord Valthalak"] = {
27537,
},
[" Valentín"] = {
27541,
},
["Crear Reemplazo de pieza superior del Amuleto de Lord Valthalak"] = {
27542,
},
["Crear Reemplazo de parte izquierda del Amuleto de Lord Valthalak"] = {
27544,
},
["Forma de dragón feérico"] = {
27546,
},
["Flecha de Cupido"] = {
27552,
},
["Crear reemplazo del blandón de señalización de Isalien"] = {
27558,
},
["Crear reemplazo del blandón de señalización de Mor Pezuña Gris"] = {
27560,
},
["Crear reemplazo del blandón de señalización de Kormok"] = {
27562,
},
["Crear reemplazo del blandón de señalización de Jarien y Sothos"] = {
27563,
},
["Crear reemplazo del blandón de señalización de Lord Valthalak"] = {
27566,
},
["Efecto de manta de picnic"] = {
27568,
},
["Lluvia de pétalos"] = {
27569,
},
["Locamente enamorado"] = {
27572,
},
["Fiesta de picnic"] = {
27573,
},
["Canal de fiesta de picnic"] = {
27575,
},
["Veneno de la memoria de Dirk"] = {
27582,
},
["Dirk's Rememberin' Poison Effect DND"] = {
27583,
},
["Teletransporte a Forj/Entr"] = {
27600,
27601,
},
["Conjunto de mazmorra 2.0 Fantasmas"] = {
27614,
},
["Soltar obsidiana"] = {
27627,
27628,
27629,
27630,
27631,
},
["Copy of Increase Reputation"] = {
27642,
},
["Invocar espíritu de Jarien"] = {
27643,
},
["Invocar espíritu de Sothos"] = {
27644,
},
["Invocar caja de ganador Jaren/Sothos"] = {
27645,
},
["Efecto ritual de manta de picnic"] = {
27651,
},
["Love is in the Air Test"] = {
27654,
},
["Comprobar final, Valentín"] = {
27657,
},
["Festividad: San Valentín, obsequio entregado"] = {
27663,
},
["Iniciar técnica secreta"] = {
27672,
},
["Técnica de cinco dedos gordos de detonación cardiaca"] = {
27673,
},
["Corazón detonante"] = {
27676,
},
["Objetivos reevaluados"] = {
27678,
},
["Teletransporte a Razelikh (GRUPO)"] = {
27686,
27694,
},
["Copy of Create Stormwind Sack of Homemade Bread"] = {
27705,
},
["Copy of Create Ironforge Case of Homebrew"] = {
27707,
},
["Patrón: bolsa de paño rúnico encantada"] = {
27727,
},
["Traje de batalla de tejido de hierro"] = {
27733,
},
["Amor en el aire"] = {
27741,
},
["Temporizador amoroso, estándar"] = {
27742,
},
["Aceleración nitrosa"] = {
27746,
},
["Tanque de vapor Pasivo"] = {
27747,
},
["100 maná"] = {
27748,
},
["Inicializar tanque"] = {
27749,
},
["Crear destilador ectoplásmico"] = {
27752,
},
["Crear detector de fantasmas extradimensional"] = {
27754,
},
["Crear estandarte de provocación"] = {
27755,
},
["Crear estandarte de provocación incompleta"] = {
27756,
},
["Copy of War Stomp"] = {
27757,
},
["Generador de escudo"] = {
27759,
},
["Tratado"] = {
27762,
},
["Tótem"] = {
27763,
},
["Fetiche"] = {
27764,
},
["Tonque dañado"] = {
27771,
},
["(DND) Summon Crystal Minion, Ghoul"] = {
28179,
},
["Liberación de Ysida - Reputación de El Alba Argenta"] = {
27773,
},
["La tormenta furiosa"] = {
27774,
449935,
},
["Maná en oleada"] = {
27776,
},
["Obsequio de la Naturaleza"] = {
27781,
},
["Energizar armadura de cazador"] = {
27785,
},
["Energizar armadura de pícaro"] = {
27787,
},
["Alcance Sagrado"] = {
27789,
},
["Sam's Test Spell #2"] = {
27802,
},
["Recuperación bendita"] = {
27811,
},
["Explosión del Vacío"] = {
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
["Marca de las Sombras"] = {
27825,
},
["Diseño: hoja sabia"] = {
27834,
},
["Agilidad +25"] = {
27836,
},
["Abrazo vampírico mejorado"] = {
27839,
},
["[PH] Cystal Bazooka"] = {
27849,
},
["[PH] Kill Summoner Buff"] = {
27852,
},
["El ultimátum del barón"] = {
27861,
27863,
27864,
27865,
},
["Embate de arcadano bílico"] = {
27862,
},
["Invocar alimañas de la Necrópolis"] = {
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
["Invocar practicante"] = {
27884,
28007,
},
["Interrumpir trampa para esbirro, pequeña"] = {
27885,
},
["Interrumpir trampa para esbirro, contrafuerte"] = {
27886,
},
["Aparición de esbirro, pequeño"] = {
27887,
},
["Aparición esbirro, contrafuerte"] = {
27888,
},
["Aparición de lodo bílico"] = {
27889,
},
["Anclaje 1"] = {
27892,
27928,
27935,
},
["Anclaje 2"] = {
27893,
27929,
27936,
},
["Matar a invocador que invocará a jefe"] = {
27894,
},
["Crear cadáver de cristal"] = {
27895,
},
["Elegir pila de cráneos aleatoria"] = {
27896,
27930,
27938,
},
["Amparo de hechizos"] = {
27900,
1215625,
},
["Ancla a calaveras"] = {
27915,
27931,
27937,
},
["Invocar practicante espectral"] = {
27921,
},
["Invocar caballero espectral"] = {
27932,
},
["Acechador invis"] = {
27933,
},
["Invocar a Osahendido espectral"] = {
27939,
},
[""] = {
36562,
},
["Ruta de vuelo"] = {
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
["Velo Arcano"] = {
28006,
},
["Invocar caballero"] = {
28008,
28009,
},
["Invocar caballero a caballo"] = {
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
["Teletransporte izquierda"] = {
28025,
},
["Teletransporte derecha"] = {
28026,
},
["Cristal de arrasamiento, invocar irradiador"] = {
28031,
},
["Cristal de arrasamiento"] = {
28032,
},
["Agro a discreción"] = {
28033,
},
["Odio a discreción"] = {
28034,
},
["Recomenzar evento de Gothik"] = {
28035,
},
["Dañar cristal"] = {
28041,
},
["Reforzar trampa"] = {
28054,
},
["Cadáver de cristal de arrasamiento"] = {
28056,
348571,
},
["Reforzar canal"] = {
28078,
},
["Pechera Segahuesos"] = {
28081,
},
["PPN matar Activador de crédito"] = {
28082,
},
["PPN matar Efecto de crédito"] = {
28083,
},
["Romper canal"] = {
28087,
},
["Brazal Segahuesos"] = {
28088,
},
["Reloj de desaparición de esbirros"] = {
28090,
},
["Desaparición, propia"] = {
28091,
},
["Invocar controlador de la Plaga"] = {
28092,
},
["Temporizador de controlador"] = {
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
["Stalagg Tesla Pasivo"] = {
28097,
},
["Efecto Stalagg Tesla"] = {
28098,
},
["Coraza Segahuesos"] = {
28107,
},
["Tesla Feugen Pasivo"] = {
28109,
},
["Efecto Testa Feugen"] = {
28110,
},
["Valor de bloqueo 21"] = {
28112,
},
["Marca de Didier"] = {
28114,
28115,
},
["Desaparición de cadáver de Jarien"] = {
28116,
},
["Desaparición de cadáver de Sothos"] = {
28117,
},
["Armadura JcJ - Golpe crítico aumentado 1"] = {
28118,
},
["Partículas de espíritu (moradas)"] = {
28126,
},
["Grabación"] = {
28129,
},
["Crear escudo de invocador"] = {
28132,
},
["Oleada de poder"] = {
28134,
415105,
415712,
440285,
468526,
},
["Iniciar Feugen"] = {
28138,
},
["Stalagg Pasivo"] = {
28139,
},
["Efecto de portal: Karazhan"] = {
28147,
},
["Copy of Increase Healing 187"] = {
28150,
},
["Aumentar sanación 280"] = {
28151,
},
["Aumentar sanación 300"] = {
28152,
},
["Sacerdote Atiesh Daño/Sanación"] = {
28155,
},
["Aparición Thadius"] = {
28160,
},
["Inyección mutante"] = {
28169,
},
["(DND) Summon Crystal Minion, Ghost"] = {
28175,
},
["(DND) Summon Crystal Minion, Skeleton"] = {
28177,
},
["Copy of Give Friendship Bracelet"] = {
28180,
},
["Eliminar el ultimátum del Barón"] = {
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
["Efecto mutante"] = {
28190,
},
["Crear trampa para esbirro: necrófago/esqueleto"] = {
28194,
},
["Crear trampa para esbirro: fantasma/necrófago"] = {
28195,
},
["Crear trampa para esbirro: fantasma/esqueleto"] = {
28196,
},
["Tipo de campamento: fantasma/esqueleto"] = {
28197,
},
["Tipo de campamento: fantasma/necrófago"] = {
28198,
},
["Tipo de campamento: necrófago/esqueleto"] = {
28199,
},
["Ascensión"] = {
28204,
},
["Elegir tipo de campamento"] = {
28201,
},
["Buscar tipo de campamento"] = {
28203,
},
["Guantes glaciales"] = {
1223764,
},
["Deflagración de mutagén"] = {
28206,
},
["Jubón glacial"] = {
1223760,
},
["Capa glacial"] = {
1223762,
},
["Muñequeras glaciales"] = {
1223766,
},
["Invocar zombi destripado"] = {
28216,
28217,
},
["Invocar babosa radiactiva"] = {
28218,
},
["Guerrera polar"] = {
1223780,
},
["Guantes polares"] = {
1223782,
},
["Brazales polares"] = {
1223784,
},
["Coraza de escamas heladas"] = {
1223774,
},
["Guanteletes de escamas heladas"] = {
28258,
1223776,
},
["Brazales de escamas heladas"] = {
1223778,
},
["Talismán AE"] = {
28225,
},
["(DND) Summon Crystal Minion, finder"] = {
28227,
},
["Esbirro aparición"] = {
28234,
},
["Buscar zombi destripado"] = {
28235,
28236,
28238,
28239,
28404,
},
["Inmune a polimorfia/miedo/"] = {
28237,
},
["Coraza Deliriohelado"] = {
28251,
1223787,
},
["Guanteletes Deliriohelado"] = {
1223789,
},
["Brazales Deliriohelado"] = {
1223791,
},
["Diseño: coraza Deliriohelado"] = {
28245,
},
["Matar a invocador, invocar jefe"] = {
28250,
},
[" Brazales Deliriohelado"] = {
28252,
1223792,
},
[" Guanteletes Deliriohelado"] = {
28253,
1223790,
},
[" Guerrera polar"] = {
28254,
1223781,
},
[" Guantes polares"] = {
28255,
1223783,
},
[" Brazales polares"] = {
28256,
1223785,
},
[" Coraza de escamas heladas"] = {
28257,
1223775,
},
[" Brazales de escamas heladas"] = {
28259,
1223779,
},
[" Jubón glacial"] = {
28260,
1223761,
},
[" Guantes glaciales"] = {
28261,
1223765,
},
[" Muñequeras glaciales"] = {
28262,
1223767,
},
[" Capa glacial"] = {
28263,
1223763,
},
["Haz tractor"] = {
28266,
},
["Círculo abierto"] = {
28278,
},
["Limo bombardero"] = {
28280,
},
["Comunicación, campamento a relevo"] = {
28281,
},
[" Polimorfia: cerdo"] = {
28285,
},
["Create Handbook DND"] = {
28287,
},
["Secretos de Omarion"] = {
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
["Reloj de desaparición de esbirros, Inusual"] = {
28292,
},
["Tótem de relámpagos"] = {
28298,
},
["Cebo de golpe de odio"] = {
28307,
1325877,
},
["Golpe de odio"] = {
28308,
460373,
460374,
1325876,
},
["Toque del Chocallamas"] = {
28314,
},
["Tent Prot (DND)"] = {
28316,
},
["Copy of Shoot"] = {
28317,
},
["Crear marca del Alba inferior"] = {
28319,
},
["Crear marca del Alba"] = {
28320,
},
["Crear marca del Alba superior"] = {
28321,
},
["Valor de bloqueo 32"] = {
28325,
},
["Comunicación, relevo a campamento"] = {
28326,
},
["Copy of Block Value 24"] = {
28331,
},
["Cebo de Torbellino"] = {
28333,
},
["Disparo de gloria"] = {
28336,
},
["Atracción magnética"] = {
28337,
28338,
28339,
},
["Crear cristal"] = {
28344,
},
["Activador de comunicación"] = {
28345,
},
["Tiempo de comunicación, campamento"] = {
28346,
},
["Succión dimensional"] = {
28348,
},
["Desaparición, otro"] = {
28349,
},
["Comunicación, campamento a relevo, muerto"] = {
28351,
},
["Reaper of Souls DND"] = {
28355,
},
["Activar Teslas"] = {
28359,
},
["Daño contra guardias"] = {
28364,
},
["Comunicación, relevo a representante"] = {
28365,
},
["Comunicación, representante a relevo"] = {
28366,
},
["Comunicación, representante a necrópolis"] = {
28367,
},
["Comunicación, necrópolis a representante"] = {
28373,
},
["Arrasar necrópolis"] = {
28386,
},
["Desaparición de portal de las Sombras"] = {
28392,
},
["Reputación - Bahía del Botín +500"] = {
28393,
},
["Reputación - Trinquete +500"] = {
28394,
},
["Tiempo de comunicación, necrópolis"] = {
28395,
},
["Reputación - Vista Eterna +500"] = {
28396,
},
["Reputación - Gadgetzan +500"] = {
28397,
},
["NEW Talento Arcano"] = {
28402,
},
["Invocar tipo A Activador"] = {
28415,
},
["Invocar tipo B Activador"] = {
28416,
},
["Invocar tipo C Activador"] = {
28417,
},
["Invocar tipo A"] = {
28421,
},
["Invocar tipo B"] = {
28422,
},
["Invocar tipo C"] = {
28423,
},
["Invocar cristal necrótico rajado"] = {
28424,
},
["Invocar tipo A periódico (3 s)"] = {
28425,
},
["Invocar tipo B periódico (30 s)"] = {
28426,
},
["Invocar tipo C periódico (30 s)"] = {
28427,
},
["Proc de Veneno instantáneo"] = {
28429,
},
["Establecer velocidad"] = {
28432,
},
["Tela de araña"] = {
28434,
},
["Copy of Cleave"] = {
28437,
},
["Crear quintaesencia eterna"] = {
28439,
},
["Efecto Crematoria 000"] = {
28441,
},
["Efecto Crematoria 001"] = {
28442,
},
["Transformación fantasma"] = {
28443,
},
["Efecto de portal: Facción caballero de la Muerte"] = {
28444,
},
["Atacar activar todas"] = {
28446,
},
["Campamento recibe comunicado"] = {
28449,
},
["Desaparición de grupos en oleada"] = {
28452,
},
["Invocar tipo D periódico"] = {
28453,
},
["Invocar tipo D"] = {
28454,
},
["Invocar tipo D Activador"] = {
28455,
},
["Transformar"] = {
432039,
432467,
},
["Aumento de daño de Espiral de la muerte"] = {
28541,
},
["Imposible de rastrear"] = {
28559,
1262574,
1326203,
},
["Temple Arcano"] = {
28574,
},
["Punta puntiaguda"] = {
28614,
},
["Salva de puntas"] = {
28615,
},
["Trampa arácnida"] = {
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
["Invocar Trampa arácnida"] = {
28627,
},
["Despejar Trampa arácnida"] = {
28628,
28629,
},
["Garra de peste sumergida visual"] = {
28663,
},
["Penetración de hechizos mejorada 06"] = {
28680,
},
["Reavivación de alma"] = {
28681,
},
["Saltar"] = {
28683,
},
["Aumentar sanación 161"] = {
28686,
},
["Mograine Cometh DND"] = {
28688,
},
["Perdón"] = {
28697,
},
["Invocar cristal necrótico tenue"] = {
28699,
},
["Poder de ataque 100"] = {
28735,
},
["Aumentar sanación 178"] = {
28736,
},
["Amnesia"] = {
28737,
},
["Caminasueños"] = {
28743,
},
["Corazón de peste"] = {
28746,
},
["Automuerte instantánea"] = {
28748,
1245536,
},
["Comprobar lado espectral"] = {
28749,
},
["Furia de la Crematoria"] = {
28754,
},
["Aliado de acechador"] = {
28756,
28757,
28758,
},
["No está ahí"] = {
28761,
},
["Amparo adaptable"] = {
28764,
},
["Vulnerabilidad elemental"] = {
28771,
},
["Reflejo de Loatheb"] = {
1220659,
},
["Asalto lateral espectral"] = {
28781,
},
["Autoaturdimiento + inmunidad"] = {
28782,
},
["Invocar conejito de la hoguera de solsticio de verano"] = {
28784,
},
["Enjambre de langostas"] = {
28785,
},
["Poder Sagrado"] = {
28789,
},
["Penetración de hechizos mejorada 07"] = {
28799,
},
["Epifanía"] = {
28802,
},
["Superbeneficio de hoguera"] = {
28803,
},
["Aumentar sanación 238"] = {
28805,
},
["Amenaza reducida"] = {
28808,
28811,
},
["Ataque craneal"] = {
28812,
28813,
},
["Error revelado"] = {
28814,
28815,
},
["Energía totémica"] = {
28818,
},
["Poder totémico"] = {
28823,
},
["Vampirismo"] = {
28831,
28839,
},
["Marca de Korth'azz"] = {
28832,
461155,
1226221,
},
["Marca de Blaumeux"] = {
28833,
1226219,
},
["Marca de Mograine"] = {
28834,
1226220,
},
["Marca de Zeliek"] = {
28835,
1226218,
},
["Poder de ataque 98"] = {
28840,
},
["Probabilidad de golpear aumentada"] = {
28842,
},
["Probabilidad de golpear con hechizos aumentada"] = {
28843,
30440,
30441,
},
["Burlar a la muerte"] = {
28845,
28846,
400023,
},
["Llamas purificadoras"] = {
29126,
29135,
29136,
29138,
29139,
},
["Invocar medidor de combustible de la hoguera de solsticio de verano"] = {
28860,
},
["Festividad: Solsticio de verano, quitar hoguera"] = {
28861,
},
["Zona de vacío"] = {
431704,
},
["Invocar cadáver de escarabajo (10)"] = {
28864,
},
["Consumo"] = {
28874,
1239255,
},
["Penetración de hechizos mejorada 04"] = {
28869,
},
["Asesino de no-muertos 60"] = {
28870,
},
["Fuego de los justos"] = {
28881,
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
["Asesino de no-muertos 99"] = {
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
["Putrefacción de carne"] = {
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
["Invocar Cadáveres de escarabajo (10)"] = {
28961,
},
["Babosa de peste (negra)"] = {
28987,
},
["Babosa de peste (azul)"] = {
28988,
},
["Babosa de peste (verde)"] = {
28989,
},
["Babosa de peste (roja)"] = {
28990,
},
["Invocar cadáver de escarabajo Retraso"] = {
28992,
28994,
},
["Amparo elemental"] = {
28996,
},
["Alcance elemental"] = {
28999,
},
["Maestría en tormentas"] = {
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
["Ojo de la tormenta"] = {
29062,
},
["Daño aumentado 2"] = {
29068,
},
["Daño contra no-muertos aumentado"] = {
29069,
},
["Maestría en armas"] = {
29082,
29084,
29086,
29087,
29088,
},
["Armadura de devoto aumentada 200"] = {
29089,
},
["Armadura calígine aumentada 200"] = {
29090,
},
["Armadura de magister aumentada 200"] = {
29091,
},
["Armadura valor aumentada 200"] = {
29092,
},
["Armadura forjaluz aumentada 200"] = {
29093,
},
["Armadura acechabestias aumentada 200"] = {
29094,
},
["Armadura de elementos aumentada 200"] = {
29095,
},
["Armadura arte sombrío aumentada 200"] = {
29096,
},
["Armadura corazón salvaje aumentada 200"] = {
29097,
},
["Crear llama de Darnassus"] = {
29099,
},
["Crear llama de Ventormenta"] = {
29101,
},
["Crear llama de Forjaz"] = {
29102,
},
["Aura de Anub'Rekhan"] = {
29103,
29104,
},
["Invocar cadáver de escarabajo (5)"] = {
29105,
},
["Grito perturbador"] = {
29107,
},
["Matar a Trampa arácnida"] = {
29108,
},
["Invocar monturas iracundas"] = {
29110,
},
["Miedo permanente"] = {
29111,
},
["Campeón del Alba"] = {
29112,
29113,
1219521,
1219522,
},
["Conejito 2 de la hoguera del solsticio de verano"] = {
29114,
},
["Desesperanza"] = {
29125,
},
["Gamuza de mástil de celebración"] = {
29127,
},
["Crear llama de Orgrimmar"] = {
29130,
},
["Crear llama de Cima del Trueno"] = {
29132,
},
["Crear llama de Entrañas"] = {
29133,
},
["Forma de piedra de gárgola visual"] = {
29153,
},
["Create iCoke Giftbox Voucher"] = {
29156,
},
["Golpe crítico con hechizos aumentado 2"] = {
29159,
},
["Corriente fuerte"] = {
29171,
},
["Canal del poste de las cintas"] = {
29172,
29531,
},
["Efecto ritual del poste de las cintas"] = {
29173,
},
["Danza de las cintas"] = {
29175,
},
["Teleport to Twin Emps Effect DND"] = {
29181,
},
["Teletransporte a los emperadores gemelos"] = {
29182,
},
["Inmunidad a polimorfia"] = {
29183,
},
["Gracia natural"] = {
29187,
},
["Teletransporte a la cámara final"] = {
29188,
},
["Gracia de sanación"] = {
29189,
29191,
},
["Teleport to Final Chamber Effect DND"] = {
29190,
},
["Tótems de armas mejorados"] = {
29192,
29193,
},
["Camino de sanación"] = {
29206,
},
["Copy of Vanish"] = {
29215,
},
["Brebaje festivo ígneo"] = {
29220,
},
["Inmune a todo"] = {
29230,
},
["Teletransporte volver"] = {
29231,
},
["Flor de hongo"] = {
29232,
},
["Bestia del camino desconocido"] = {
29233,
},
["Invocar espora"] = {
29234,
370364,
},
["Entereza del Festival de Fuego"] = {
29235,
},
["Invocar esqueletos"] = {
29237,
29252,
29261,
29265,
29270,
},
["Mercader del solsticio de verano - Enana"] = {
29241,
},
["Mercader del solsticio de verano - Mujer orco"] = {
29242,
},
["Guardián de la llama del Festival: trol macho"] = {
29243,
},
["Guardián de la llama del Festival: tauren hembra"] = {
29244,
},
["Guardián de la llama del Festival: enano"] = {
29245,
},
["Guardián de la llama del Festival: humano"] = {
29246,
},
["Sapphiron DND"] = {
29250,
},
["Copy of Summon Skeletons"] = {
29264,
},
["Fingir muerte permanente"] = {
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
["Reutilización_todo"] = {
29313,
},
["Invocar asistentes"] = {
29316,
},
["Sacudida de alas de Sapphiron"] = {
29327,
29328,
},
["Invocar sacudida de alas de Sapphiron"] = {
29329,
},
["Aparición de Sacudida de alas de Sapphiron"] = {
29330,
},
["Copy of Dark Desire"] = {
29331,
},
["Desaparición de Sacudida"] = {
29336,
},
["Furia del Festival de Fuego"] = {
29338,
29846,
},
["Create Korea Invitational Prize, Zergling"] = {
29344,
},
["Controlador de Ola de peste (Lento)"] = {
29351,
},
["Sapphiron muere"] = {
29357,
},
["Aumentar sanación 134"] = {
29369,
},
["Desaparición de guardias de cripta"] = {
29379,
},
["Respiración de Fuego"] = {
29389,
},
["Invocar tipo A periódico (4 s)"] = {
29391,
},
["Invocar tipo A periódico (2 s)"] = {
29392,
},
["Invocar tipo B periódico (25 s)"] = {
29393,
},
["Invocar tipo B periódico (20 s)"] = {
29394,
},
["Invocar tipo B periódico (15 s)"] = {
29398,
},
["Invocar tipo C periódico (40 s)"] = {
29399,
},
["Invocar tipo C periódico (35 s)"] = {
29400,
},
["Invocar tipo C periódico (20 s)"] = {
29401,
},
["Festividad: Aliento del Aura del Fuego (NPC)"] = {
29402,
},
["Invocar tipo A periódico (1 s)"] = {
29409,
},
["Invocar tipo A periódico (5 s)"] = {
29410,
},
["Invocar tipo B periódico (10 s)"] = {
29411,
},
["Invocar tipo C periódico (15 s)"] = {
29412,
},
["Tiempo de reutilización de criatura (10 s)"] = {
29429,
},
["Tiempo de reutilización de criatura (5 s)"] = {
29430,
},
["Invocar arañita de Maexxna"] = {
29434,
30076,
},
["Lanzar combustible a hoguera (activar efecto de objeto)"] = {
29437,
},
["Amortiguación mágica"] = {
29442,
},
["Poder de la Plaga"] = {
29468,
1220735,
},
["Temple de la Plaga"] = {
29474,
},
["Entereza de la Plaga"] = {
29481,
1220754,
},
["Poderío de la Plaga"] = {
29482,
1220743,
},
["Agro de desgarrador de carne"] = {
29498,
},
["Activador de teletransporte"] = {
29499,
},
["Cancelar Aparición de bocas"] = {
29500,
},
["Flecha de Escarcha"] = {
407813,
407821,
407822,
},
["Invocar guardia de la cripta"] = {
29508,
},
["Activar atacar todo (solo invocadas)"] = {
29509,
},
["Efecto atacar todo (solo invocadas)"] = {
29510,
},
["Sillithus Flag Click (DND)"] = {
29518,
},
["Silitista"] = {
29519,
},
["Sillithus Flag Capture Test (DND)"] = {
29530,
},
["Activador de efecto canal del poste de las cintas"] = {
29532,
},
["Sillithus Flag Drop (DND)"] = {
29533,
},
["Rastros de silitista"] = {
29534,
1216566,
},
["Lucha de Jefe restablecer 1"] = {
29536,
},
["Tácticas defensivas"] = {
29559,
29588,
29589,
},
["Jom Gabbar"] = {
29604,
1213367,
},
["Bala de cañón flameante"] = {
29625,
},
["Disparo con púas"] = {
29634,
},
["Bala flameante"] = {
29635,
},
["Disparo de tósigo"] = {
29636,
},
["Aguijón del vigilante"] = {
29637,
},
["Test Ribbon Pole Channel"] = {
29705,
29726,
29727,
},
["Invocar alimaña del poste de las cintas"] = {
29708,
},
["Test Ribbon Pole Channel Trigger"] = {
29710,
},
["Test RPole Periodic"] = {
29715,
},
["Capturar bandera de Silithus"] = {
29785,
},
["Ira concentrada"] = {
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
["Prot de descarga de hielo"] = {
29871,
},
["Asalto de implacabilidad"] = {
29874,
},
["Comprobar continuidad lateral"] = {
29875,
},
["Sillithus Flag, Alliance, and speed limit (DND)"] = {
29894,
},
["Sillithus Flag, Horde, and speed limit (DND)"] = {
29895,
},
["Guardián de Corona de Hielo Pasivo"] = {
29897,
},
["Guardián de Corona de Hielo"] = {
29898,
29899,
},
["Despejar todos los encadenamientos"] = {
29910,
},
["Invocar objetivo de gusano"] = {
29937,
},
["Bleed Spice, Missile (DND)"] = {
29945,
},
["Chess Move (DND)"] = {
30012,
},
["Extenuación mental Pasivo"] = {
30025,
},
["Activar ruta de vuelo"] = {
30058,
30059,
},
["Cargar protección"] = {
30082,
},
["Desaparición de invocaciones"] = {
30097,
30228,
},
["En picado frenético"] = {
30112,
},
["Controlador de Ola de peste (Raudo)"] = {
30114,
},
["Efecto de Ola de peste 1"] = {
30116,
},
["Efecto de Ola de peste 2"] = {
30117,
},
["Efecto de Ola de peste 3"] = {
30118,
},
["Efecto de Ola de peste 4"] = {
30119,
},
["Aullido enérgico"] = {
30121,
},
["Tiempo de reutilización de criatura - 2(10 s)"] = {
30133,
},
["Desaparición de ayudantes del Jefe"] = {
30134,
},
["Crear tabardo de Upperdeck n.º 1"] = {
30139,
},
["Devastación elemental"] = {
30160,
30165,
},
["Copy of Rocket, PURPLE"] = {
30163,
},
["ToWoW - bandera Sillithus JcJ"] = {
30176,
},
["Crear tabardo de Upperdeck n.º 2"] = {
30182,
},
["Crear tabardo de Upperdeck n.º 3"] = {
30185,
},
["Crear cachorro de tigre de Upperdeck"] = {
30186,
},
["Crear prole de hipogrifo de Upperdeck"] = {
30188,
},
["Crear fuego artificial de abalorio de Upperdeck"] = {
30189,
},
["Crear disfraz de abalorio de Upperdeck"] = {
30192,
},
["Crear tortuga de montar de Upperdeck"] = {
30193,
},
["Teletransporte propio"] = {
30211,
1292621,
},
["Bleed Spice, Create (DND)"] = {
30227,
},
["Ola de peste"] = {
30243,
},
["Garra de águila"] = {
30285,
},
["Sentidos agudizados"] = {
30894,
},
["Especia sangrante, comprobar"] = {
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
["Barrido de gusanos"] = {
30732,
},
["Favor de Cenarius"] = {
30754,
},
["aedm"] = {
30758,
},
["Poder de ataque 40 - Valor"] = {
30770,
},
["Poder de ataque 40 - Arte sombrío"] = {
30771,
},
["Poder de ataque 40 - Acechabestias"] = {
30772,
},
["Poder de ataque 40 - Forjaluz"] = {
30775,
},
["Ira desatada"] = {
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
["Presura mental"] = {
30812,
},
["Escudos elementales"] = {
30861,
30862,
30863,
},
["Mente centrada"] = {
30864,
30865,
30866,
},
["Bendición de la Naturaleza"] = {
30867,
30868,
30869,
30870,
30871,
},
["Área de daño permanente 50k"] = {
30879,
},
["Tower Capture Test (DND)"] = {
30882,
},
["Prestidigitación"] = {
30892,
},
["Fatalidad"] = {
30902,
467805,
1222487,
1249725,
},
["Pericia con arma"] = {
30919,
},
["Recompensa de silitista"] = {
31247,
},
["Autoaturdimiento - 1 segundo, no visual"] = {
31248,
},
["Presteza mortal"] = {
31255,
},
["Partículas de espíritu (rojas, grandes)"] = {
31309,
},
["Instar a jugador a Invocar Jefe"] = {
31313,
},
["Invocar jefe"] = {
31315,
},
["Invocar beneficio de jefe"] = {
31316,
},
["Explotar especia"] = {
31362,
},
["Ola de choque picante"] = {
31363,
},
["Enraizar a todos para siempre"] = {
31366,
},
["Explosión de gusanos"] = {
31378,
},
["Rama de puntos de honor, 1-60"] = {
31400,
},
["Puntos de honor +25"] = {
31415,
},
["Puntos de honor +41"] = {
31416,
},
["Puntos de honor +69"] = {
31417,
},
["Puntos de honor +114"] = {
31418,
},
["Puntos de honor +189"] = {
31419,
},
["Puntos de honor +199"] = {
31420,
},
["Copy of Mana Surge"] = {
31466,
},
["Invocar objetivo de mortero"] = {
31557,
},
["Activar mortero de gusano de arena"] = {
31562,
},
["Activar mortero de gusano de arena AHORA"] = {
31563,
},
["No puedo ir más rápido"] = {
31565,
},
["Infracamino"] = {
31599,
},
["Infracamino, teletransportarse a Stratholme"] = {
31605,
},
["Invocar pesadilla"] = {
31725,
},
["Invocar montura Sagrada visual"] = {
31726,
},
["Partículas de espíritu, grandes"] = {
31748,
},
["Activador de guardia Slip'kik"] = {
31770,
},
["Beneficio"] = {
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
["Aprendiz jinete"] = {
33388,
33389,
},
["Oficial jinete"] = {
33391,
33392,
},
["Aspecto de la víbora"] = {
415718,
},
["Maligno de las Sombras"] = {
402843,
},
["Rezo de alivio"] = {
41637,
402832,
},
["Calabacino"] = {
42596,
},
["Inactivo"] = {
43680,
43681,
219003,
219004,
},
["¡Eres un zombi!"] = {
43869,
},
["¡Eres...! (Efectos1)"] = {
43945,
},
["¡Morder!"] = {
43948,
},
["¡Bandazos!"] = {
43949,
55743,
},
["¡Vomitar!"] = {
43950,
48318,
51230,
},
["¡Te han infectado!"] = {
43958,
1327082,
},
["¡Desdichado!"] = {
43963,
},
["¡Infectar!"] = {
43974,
48953,
},
["¡Eres...! (Efectos2)"] = {
44305,
},
["¡Explosión zombi!"] = {
44426,
56528,
},
["¡Te han reinfectado!"] = {
45320,
},
["Ride Vehicle Hardcoded"] = {
46598,
},
["¡Eres...! (PNJ)"] = {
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
["Una buena racha"] = {
48108,
401724,
},
["Fuego recto"] = {
48198,
},
["Encontrar zombi"] = {
48199,
},
["Aparición de zombi"] = {
50015,
56787,
},
["Purga virtuosa"] = {
50146,
},
["Curar unidades cercanas"] = {
50817,
},
["ZP - ¡Vomitar! (Aura de conejito)"] = {
51241,
},
["ZP - ¡Vomitar! (Conejito)"] = {
51242,
},
["El arte de la guerra"] = {
53489,
415706,
426157,
},
["Escudo sacro"] = {
415703,
},
["Infusión de Luz"] = {
426065,
426179,
437063,
437877,
},
["¡Eres...! (Efectos4)"] = {
54059,
},
["¡Eres...! (Efectos5)"] = {
54145,
},
["¡Eres...! (Efectos6)"] = {
54147,
},
["¡Eres...! (Efectos7)"] = {
54162,
},
["¡Desdichado! en indicador de niebla"] = {
56543,
},
["Gruñido atrayente"] = {
56560,
},
["Convocado"] = {
56608,
},
["Desdichado e infeccioso."] = {
56781,
},
["Sanador zombi desdichado"] = {
57523,
},
["Efecto de inmunidad a ¡Bandazos!"] = {
57526,
},
["¡Destrozar!"] = {
57596,
},
["Muerte de zombi"] = {
61454,
},
["ZP - Efectos - Mecánicas de disipación (DND)"] = {
61473,
},
["Aprender segunda especialización de talentos"] = {
63624,
},
["Activar especialización secundaria"] = {
63644,
},
["Activar especialización principal"] = {
63645,
},
["Cólera totémica"] = {
77746,
77747,
},
["Tótem de resistencia elemental"] = {
79429,
},
["Horda"] = {
81744,
},
["Alianza"] = {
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
["Invocar montura favorita aleatoria"] = {
150544,
},
["Hologramizar"] = {
155059,
},
["Refrigerio"] = {
167152,
},
["Sentarse en el regazo"] = {
183260,
183261,
},
["General Trigger 4 to Self"] = {
240334,
},
["General Trigger 5 to Self"] = {
240338,
},
["Invocar mascota favorita aleatoria"] = {
243819,
},
["Sumergido"] = {
258096,
},
["General Trigger 6 to Self"] = {
261490,
},
["BlizzCon Exhaustion"] = {
285224,
},
["Bandera de la Horda"] = {
301089,
},
["Bandera de la Alianza"] = {
301091,
},
["Bandera recién soltada"] = {
301100,
301101,
1255229,
},
["Alas de sabiduría"] = {
335924,
},
["Teletransporte a Esperanza de la Luz"] = {
345918,
},
["Tierra de nadie"] = {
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
["Pedido de ayuda"] = {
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
["Invocación de la Crematoria"] = {
348779,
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
["Desplazador de cronobeneficios supercargado"] = {
349981,
},
["Fortuna de las Sombras de Sayge"] = {
353694,
},
["La aventura espera"] = {
362859,
},
["Agitación volcánica"] = {
363731,
460060,
},
["Ira de la madre del linaje"] = {
363757,
},
["Alma de hierro"] = {
364001,
364265,
364268,
364282,
364487,
364765,
364766,
},
["Ráfaga de experiencia"] = {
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
["Nunca conoció la derrota"] = {
364090,
},
["Supervivientes del Señor del Fuego"] = {
364095,
},
["Muertos incansables"] = {
364105,
364106,
364107,
364108,
},
["Nombre de espejo"] = {
364204,
1217376,
1217382,
},
["Bendición de Theradras"] = {
364207,
364208,
364212,
364214,
364216,
},
["Alma deslustrada"] = {
364226,
364227,
364228,
},
["Superviviente de la Llama de las Sombras"] = {
364339,
},
["Superviviente del dios antiguo"] = {
364340,
},
["Superviviente de los Condenados"] = {
364341,
},
["Marca de la Llama de las Sombras"] = {
364455,
},
["Pereció en nivel"] = {
364456,
},
["Teleport to Onyxia's Lair"] = {
364558,
},
["Antihurto"] = {
364658,
},
["Transparent"] = {
364709,
369371,
433805,
},
["Invocar can del núcleo"] = {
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
["Invocar meteoro"] = {
1238788,
},
["Invocar depositario de Onyxia"] = {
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
["Descarga electrostática"] = {
366643,
},
["[DNT] Tower Capture - Honor Cooldown (24 Hours)"] = {
366403,
},
["Poción de ensalmador superior"] = {
366567,
},
["Fervor del Cazador de Almas"] = {
366586,
366587,
366588,
366590,
366591,
},
["Enseñar Invocar íncubo"] = {
366815,
},
["Antorcha apagada"] = {
367058,
},
["Fuego"] = {
367060,
474570,
},
["Esencia de rubí"] = {
367063,
},
["Esencia de esmeralda"] = {
367064,
},
["Esencia azur"] = {
367065,
},
["Esencia obsidiana"] = {
367066,
},
["Esencia bronce"] = {
367067,
467005,
},
["Lanzamiento de antorcha (tierra)"] = {
367068,
1294314,
},
["Crear artefacto"] = {
367069,
},
["Esencia cromática"] = {
367179,
367187,
367955,
},
["Carga táctica"] = {
367369,
367383,
367418,
},
["Cableado defectuoso"] = {
368087,
368134,
436824,
436826,
},
["Oculto detrás del hielo"] = {
367671,
369533,
},
["Bomba de escarcha"] = {
367681,
367700,
438725,
},
["Copiar arma a distancia"] = {
367829,
367832,
},
["Disparo corrupto"] = {
367883,
367889,
368288,
},
["Copiar arma cuerpo a cuerpo"] = {
367921,
367922,
},
["Embate corrupto"] = {
367927,
367928,
368129,
446372,
446373,
446376,
},
["Destruir huevo cromático inestable"] = {
367968,
},
["Aluvión táctico"] = {
368007,
},
["Espiral corrupta"] = {
368209,
368215,
},
["Acometida sombría"] = {
368226,
},
["Arma corrupta"] = {
368228,
368632,
},
["Furia obsidiana"] = {
368371,
},
["Teletransporte a Guarida de Alanegra"] = {
368418,
368420,
},
["Marca de las sombras"] = {
368515,
},
["Marca de la llama"] = {
368521,
},
["Descarga sagrada"] = {
368623,
368626,
},
["Escudo cromático"] = {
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
["Ultrainvisibilidad"] = {
369378,
370091,
370092,
370093,
371054,
371060,
1248956,
},
["Favor de Nozdormu"] = {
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
["Toque de locura"] = {
369982,
},
["Visiones de locura"] = {
370101,
},
["Clon real"] = {
370146,
},
["Invocar ojo de C'Thun"] = {
370171,
370172,
370175,
},
["Invocar tentáculos garrales"] = {
370180,
370181,
370182,
371046,
},
["Invocar tentáculos garrales gigantes"] = {
370190,
370191,
370192,
371048,
},
["Piedra de muerte inferior"] = {
370273,
},
["Vencedor imperecedero"] = {
370287,
},
["Piedra de muerte superior"] = {
370309,
},
["Dificultad adicional - Aliado (verde)"] = {
370290,
},
["Dificultad adicional - Honrado (azul)"] = {
370293,
},
["Dificultad adicional - Venerado (morado)"] = {
370294,
},
["Dificultad adicional - Exaltado (rojo)"] = {
370295,
},
["Poderes de piedra de muerte"] = {
370296,
},
["Cúmulo de esporas fúngicas"] = {
370406,
},
["Máscara de muerte"] = {
370427,
370431,
370434,
370435,
370863,
370864,
},
["Pringoso"] = {
370439,
},
["Naxxramas"] = {
370444,
},
["Artefacto esquelético"] = {
370490,
370544,
370548,
370550,
370552,
},
["Glifo de la Locura"] = {
370496,
},
["Glifo de la Oscuridad"] = {
370497,
},
["Glifo del Caos"] = {
370498,
},
["Glifo del Vacío"] = {
370507,
},
["Acariciar"] = {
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
["Piedra de afilar corrupta"] = {
370578,
370579,
},
["Invocar corcel esquelético"] = {
370637,
381598,
},
["Palenque esquelético"] = {
370654,
},
["Vencedor"] = {
370759,
370785,
},
["Descargas de relámpagos de Thaddius"] = {
370834,
},
["Invocar araña"] = {
370903,
},
["Acechador aterrador"] = {
370905,
},
["Invocar esencia de C'Thun"] = {
370909,
1239038,
1239077,
1239090,
},
["Invocar tentáculos garrales ilusorios"] = {
371075,
371076,
371077,
371078,
},
["Invocar tentáculos oculares ilusorios"] = {
371081,
371082,
371084,
371100,
},
["Invocar tentáculos garrales gigantes ilusorios"] = {
371102,
371104,
371105,
371106,
},
["Invocar estado terrestre de portal"] = {
371119,
371121,
1214686,
},
["Invocar estado terrestre de portal gigante"] = {
371123,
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
["Arenas movedizas"] = {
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
["Cambiar talentos"] = {
384255,
},
["Brazales de reorientación"] = {
398061,
},
["Desenfunde rápido"] = {
398196,
},
["Huracán de espadas"] = {
398198,
},
["Túnica de soberbia"] = {
398199,
},
["Brazal de tallado rúnico - Desvío menor"] = {
398538,
},
["Tallado rúnico"] = {
398603,
},
[" Tallado rúnico"] = {
398604,
},
["Runecarving Test - Crippling Poison"] = {
398609,
},
["S03 - Runecarving Test - Sharpen Helm - Critical"] = {
399699,
},
["Habilidad de runa de torso"] = {
399954,
},
["Brebaje letal"] = {
399965,
399969,
433521,
},
["Habilidad de runa de piernas"] = {
399966,
},
["Habilidad de runa de manos"] = {
399967,
},
["Envenenar"] = {
399968,
},
["Golpesombra"] = {
399985,
400031,
},
["Lanzamiento de shuriken"] = {
399986,
400032,
},
["Entre los ojos"] = {
400009,
400033,
},
["Danza de hojas"] = {
400012,
400038,
457351,
1228331,
1228369,
1228370,
1228371,
},
["Heridas superficiales"] = {
400014,
400039,
1217711,
},
["Bravura ante los golpes"] = {
400015,
400016,
400040,
},
["Burlando a la muerte"] = {
400024,
},
["Paso de las Sombras"] = {
400029,
400037,
406722,
406754,
1231386,
},
["Grabar pantalones - Paso de las Sombras"] = {
400104,
},
["Tromba de misiles"] = {
400588,
401736,
},
["Tromba Arcana"] = {
401719,
},
["Recalentamiento"] = {
400615,
401737,
436695,
436741,
460772,
},
["Calentamiento"] = {
460878,
},
["Lanza de hielo"] = {
401732,
},
["Dedos de Escarcha"] = {
401741,
},
["Regeneración rápida"] = {
1260270,
},
["Retroceder en el tiempo"] = {
401734,
},
["Grabar pantalones - Runa de Navajín"] = {
401488,
},
["Navajín - Cambiar carta por runa"] = {
401495,
},
["Descarga de Pirofrío"] = {
401735,
},
["Llama viva"] = {
401559,
401744,
},
["Traducir notas de hechizo"] = {
401683,
401684,
401699,
433780,
438938,
},
["Resguardo avanzado"] = {
401726,
},
["Alijo casi enterrado"] = {
401798,
416297,
417410,
418598,
421423,
},
["Sanación conjunta"] = {
402837,
},
["Palabra de las Sombras: muerte"] = {
402833,
},
["Dolor compartido"] = {
401969,
402838,
},
["Amparo de alma"] = {
402000,
402834,
},
["Supresión de dolor"] = {
402839,
},
["Emboscada asesina"] = {
402069,
},
["Penitencia"] = {
402844,
},
["Toque vampírico"] = {
402841,
},
["Ojo del Vacío"] = {
402846,
},
["Homúnculos"] = {
402836,
},
["Grabar pantalones - Maligno de las Sombras"] = {
402861,
},
["Flagelación"] = {
402877,
403344,
},
["Arremetida enfurecida"] = {
402911,
425429,
},
["Regeneración iracunda"] = {
402913,
403359,
},
["Tiempo preciso"] = {
402922,
415744,
},
["Ataque de la victoria"] = {
402927,
403434,
},
["Victorious State (DND)"] = {
402974,
},
["Victorioso"] = {
402975,
},
["Ira infinita"] = {
403218,
403349,
},
["Rayo furioso"] = {
403219,
403356,
},
["Disparo heroico"] = {
403332,
},
["Intervenir"] = {
403437,
},
["Grabar pantalones - Grito de orden"] = {
403446,
},
["Drenajes mejorados"] = {
403511,
},
["Descarga de caos"] = {
403630,
403860,
},
["Lago de fuego"] = {
403666,
403872,
},
["Canalización maestra"] = {
403668,
403868,
},
["Metamorfosis"] = {
403789,
403816,
403873,
},
["Golpe acuático"] = {
404000,
},
["Presión subacuática"] = {
405092,
},
["Enfrentar al espadachín en un duelo"] = {
405303,
436620,
},
["Elwynn - Espadachín deambulante derrotado"] = {
405322,
},
["Elwynn - Recompensa del espadachín deambulante"] = {
405325,
},
["Barrera de hielo mayor"] = {
405663,
},
["Marea de burbujas"] = {
405695,
405717,
},
["Remolino"] = {
405951,
},
["Viktoria Arbolada - Intercambiar cabeza de kóbold por fragmento de runa"] = {
406112,
},
["Viktoria Arbolada - Intercambiar cabeza de múrloc por fragmento de runa"] = {
406113,
},
["Viktoria Arbolada - Intercambiar cabeza de gnoll por fragmento de runa"] = {
406116,
},
["Muda de langosta animada"] = {
406634,
},
["Luchar contra Stuart"] = {
406662,
},
["Liv Badford - Dar runa de guerrero"] = {
406731,
},
["Protección acuática"] = {
406970,
406973,
414370,
},
["Burbuja inestable"] = {
406992,
},
["Expuesto"] = {
407025,
},
["Dentellada triple"] = {
407077,
407085,
448575,
448576,
},
["Aplastar armadura"] = {
407095,
},
["Aprender Runas"] = {
407102,
},
["Aprendiz polimorfado - Dar notas"] = {
407264,
},
["Root"] = {
407501,
},
["[DNT] Player is in Soboz Trigger"] = {
407610,
},
["Martillo del honrado"] = {
409922,
},
["Mano de expiación"] = {
409911,
},
["Tormenta divina"] = {
407778,
409924,
},
["Cólera vengativa"] = {
409934,
436430,
},
["Ira de Aku'mai"] = {
407791,
},
["Perforación triple"] = {
407794,
430723,
},
["Inspiración ejemplar"] = {
409936,
},
["Golpes feroces"] = {
407975,
407977,
409805,
433107,
},
["Rugido salvaje"] = {
407988,
407989,
409819,
},
["Mordedura primigenia"] = {
407995,
1238069,
1238070,
1238073,
},
["Engendrador de Brazanegra de élite"] = {
408013,
},
["Aparición de brazanegra de élite"] = {
408014,
},
["Instintos de supervivencia"] = {
408024,
408025,
409809,
},
["Damien Kane - Cambiar almas por runa"] = {
408035,
},
["Crecimiento salvaje"] = {
409810,
},
["Flor de vida"] = {
409824,
},
["Nutrir"] = {
409830,
},
["Eclipse"] = {
409813,
1286115,
},
["Estado onírico"] = {
408261,
409831,
437132,
},
["Furia de la naturaleza"] = {
408307,
409826,
466435,
},
["Arma vorágine"] = {
408505,
409946,
},
["¡Vorágine lista!"] = {
408501,
},
["Latigazo de lava"] = {
409953,
},
["Escudo de agua"] = {
409941,
},
["Maestría con escudos"] = {
408524,
408525,
409943,
415596,
426980,
426981,
427069,
1227155,
},
["Tradición de tierra"] = {
409955,
},
["Espíritu del alfa"] = {
409951,
},
["Acecho"] = {
408699,
408700,
415725,
},
["Instructores de brujos - Identificar artefacto de acólito"] = {
408752,
},
["Ofrenda de sangre"] = {
426640,
},
["Elwynn - Acólito muerto - Dar pistas"] = {
408793,
},
["Gakin - Recompensa de runa"] = {
408802,
},
["Inspirado"] = {
408828,
},
["Piedra de ritual cercana"] = {
408889,
},
["Proceso de inspiración"] = {
408953,
},
["Aniquilación"] = {
409073,
409075,
},
["Dolor y sufrimiento"] = {
413251,
415481,
},
["Tanque contra élite"] = {
409214,
409215,
},
["Abanico de cuchillos"] = {
409239,
409240,
415457,
426570,
436608,
1231094,
},
["Fuerza del alma"] = {
409317,
415739,
415740,
},
["Guía ancestral"] = {
409944,
},
["Maestría de bestias"] = {
409368,
409962,
},
["Matar"] = {
409379,
409396,
409418,
},
["Maestro Tirador"] = {
409428,
409958,
},
["Disparo de quimera"] = {
409976,
},
["Disparo mortal"] = {
409593,
409974,
415720,
1218178,
1218240,
},
["Furia de Tempestira"] = {
409832,
414799,
461254,
},
["Señal de la Luz"] = {
409906,
},
["Inspiración (Sentencia)"] = {
409918,
},
["Luz divina"] = {
409925,
458860,
},
["Maestría en auras"] = {
409932,
415756,
},
["Escudo de vengador"] = {
409933,
},
["Mano de sacrificio"] = {
409935,
},
["Sobrecarga"] = {
409945,
432140,
432240,
1219229,
1219234,
1219235,
1219239,
1226503,
},
["Disparo firme"] = {
409957,
437123,
},
["Matacobras"] = {
409960,
458393,
},
["Invocar espíritu"] = {
409963,
},
["Lanzador de trampas"] = {
409968,
},
["Lobo solitario"] = {
409979,
415370,
415372,
1310684,
},
["Force Player Cast Delayed Banish"] = {
409988,
},
["Grabar pantalones - Maestría en auras"] = {
410005,
},
["Grabar guantes - Latigazo de lava"] = {
410104,
},
["Testarazo"] = {
410176,
414621,
415759,
},
["Liv Bradford - Dar runa de paladín"] = {
410262,
},
["Aventurero herido purificado"] = {
410272,
},
["Aventurero herido - Dar runa de paladín"] = {
410275,
},
["Burla"] = {
410412,
1219355,
},
["Duelo a muerte"] = {
410657,
},
["Desterrar espíritu"] = {
410659,
},
["Destierro tardío"] = {
410662,
},
["Ada Gelhardt - Dar nota"] = {
410718,
},
["Luchar contra Ada Gelhardt"] = {
410738,
},
["Ada Gelhardt - Dar recompensas de runas"] = {
410829,
},
["Área santificada"] = {
410881,
},
["Meditaciones sobre la Luz"] = {
410935,
417858,
},
["Meditaciones sobre el vacío"] = {
410970,
},
["Supervivencia del más fuerte"] = {
411115,
411124,
415709,
},
["[DNT] Player is in Mokwa Trigger"] = {
411173,
},
["Rastrear a Mokwa (Primero)"] = {
411249,
},
["Rastrear a Mokwa (Segundo)"] = {
411263,
},
["Rastrear a Mokwa (Tercero)"] = {
411272,
},
["Reemplaza Pararse con Nado"] = {
411583,
},
["Domesticar perro de la pradera"] = {
411608,
},
["Runa de Cuchillada - Dar runa"] = {
411777,
},
["Revelar cazador furtivo"] = {
411961,
416825,
418767,
421058,
},
["Fragor de sombra"] = {
412040,
426200,
426415,
426501,
},
["Tempestad carmesí"] = {
412096,
436611,
},
["Recoger suministros explosivos"] = {
412278,
},
["Incendio"] = {
415460,
},
["Poder con hechizos"] = {
415459,
},
["Recoger piña"] = {
412365,
},
["Regeneración en masa"] = {
415467,
},
["Actitud de gladiador"] = {
412513,
415598,
},
["Descarga de fríoarcano"] = {
415734,
},
["Anti Fear Clip Root"] = {
412570,
},
["Herida profunda"] = {
412609,
412613,
},
["Aflicción eterna"] = {
412689,
415604,
},
["Tácticas demoníacas"] = {
412727,
415605,
1243030,
},
["Conocimiento demoníaco"] = {
412732,
412735,
415749,
1243120,
},
["Fuego y azufre"] = {
412751,
},
["Metamorfosis: Carga de demonio"] = {
412783,
},
["Metamorfosis: Aullido demoníaco"] = {
412784,
},
["Interrumpir"] = {
458965,
459005,
459163,
461080,
},
["Carga de demonio"] = {
412788,
},
["Aullido demoníaco"] = {
412789,
},
["Golpe infernal"] = {
412790,
},
["Danza de los malvados"] = {
412800,
415751,
},
["Serendipia"] = {
413248,
415737,
},
["Abrasamiento mental"] = {
415738,
},
["Máquina de guerra"] = {
413301,
},
["Oleada de sangre"] = {
413380,
413399,
415743,
},
["Furia enfilada"] = {
413404,
415599,
430472,
},
["Actitud de gladiador pasiva"] = {
413476,
},
["Escudo de actitud de gladiador pasiva"] = {
413479,
},
["Modo Ilimitado"] = {
413548,
},
["Camino de Arthas"] = {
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
["Don de la Madre Tierra"] = {
414673,
},
["Semilla viviente"] = {
414677,
415761,
},
["Fuego solar"] = {
414692,
414696,
414700,
},
["Fuegos de Elune"] = {
414719,
415762,
},
["Invocar espíritu de la naturaleza"] = {
414723,
},
["Tótem Escudo de relámpagos corrupto"] = {
414782,
},
["Tótem Furia de arrabio corrupta"] = {
414786,
},
["Armonizado"] = {
414824,
1285995,
1285996,
1285997,
},
["Ira osuna"] = {
414827,
},
["Lightning Strike From Sky VFX"] = {
414887,
470614,
},
["Furia de arrabio corrupta"] = {
1238584,
},
["Carga feral (felino)"] = {
414924,
},
["Invocar herbasátiro floreciente"] = {
414952,
},
["[DNT] Lunar Stone Stalker Aura"] = {
415013,
},
["[DNT] Lunar Stone Stalker Remove Aura"] = {
415018,
},
["Recoger ícono galvánico"] = {
415019,
},
["Invocar cofre de piedra lunar"] = {
415028,
},
["Custodiado por la Luz"] = {
415059,
415755,
},
["Coherencia"] = {
416081,
},
["Vateya Troncouña - Intercambiar cabeza de jabaespín por fragmento de runa"] = {
415112,
},
["Vateya Troncouña - Intercambiar cabeza de arpía por fragmento de runa"] = {
415113,
},
["Maña mental"] = {
415713,
},
["Quemar"] = {
415231,
415768,
1227177,
},
["Lluvia de sanación"] = {
415714,
},
["Golpe lateral"] = {
415320,
415326,
415327,
425757,
},
["Especialista cuerpo a cuerpo"] = {
415352,
415723,
},
["Furia de raptor"] = {
415358,
415362,
415822,
},
["Instrucción de francotirador"] = {
415399,
415818,
453165,
},
["Puntería de francotirador"] = {
415401,
},
["Matanza rápida"] = {
415405,
415407,
415817,
},
["Bloquear y cargar"] = {
415413,
415414,
415719,
468689,
},
["Reflejos felinos"] = {
415428,
415717,
},
["Hunter Pet Scaling"] = {
415429,
},
["Habilidad de runa de cintura"] = {
415449,
},
["Habilidad de runa de pies"] = {
415450,
},
["Flagelo mejorado"] = {
415452,
439510,
},
["Lobo fantasmal superior"] = {
415813,
425341,
},
["Golpe de dracoleón"] = {
415816,
458436,
458479,
458481,
458482,
},
["Vahi Partehuesos - Intercambiar cabeza de centauro por fragmento de runa"] = {
415988,
},
["Grabar cinturón - Aspecto de la víbora"] = {
416084,
},
["Grabar cinturón - Disparo mortal"] = {
416087,
},
["Water Elemental Scaling"] = {
416116,
},
["Shadowfiend Scaling"] = {
416153,
},
["Ba'so - Cambiar carta por runa"] = {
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
["Emboscada de cofre de Orgrimmar"] = {
416278,
},
["[DNT] Player is in Raluk Trigger"] = {
416441,
},
["Rastrear a Raluk (Tercero)"] = {
416505,
},
["Rastrear a Raluk (Segundo)"] = {
416553,
},
["Rastrear a Raluk (Primero)"] = {
416768,
},
["Domesticar víboris"] = {
416837,
},
["Rey de la selva"] = {
417046,
424762,
},
["Reacción natural"] = {
417051,
417053,
},
["Vientos huracanados"] = {
417135,
431450,
},
["Floración"] = {
417149,
431466,
},
["Oleada de estrellas"] = {
424715,
},
["Renovación"] = {
417159,
},
["Invocar loa serpiente"] = {
417202,
},
["Trazar mural de Ta'zo"] = {
417293,
},
["Meditaciones sobre los loa"] = {
417316,
},
["Habilidad de runa de yelmo"] = {
417345,
},
["Habilidad de runa de brazal"] = {
417346,
},
["Habilidad de runa de capa"] = {
417347,
},
["Habilidad de runa de hombros"] = {
417348,
},
["Vapulear (Felino)"] = {
417437,
417448,
417450,
417453,
},
["Vapulear (Oso)"] = {
417440,
417441,
},
["Experiencia cercana a la muerte"] = {
417463,
},
["Jamie - Cambiar carta por runa"] = {
417750,
},
["Visión de destello de brasas"] = {
417803,
},
["Dorac Tumbas - Cambiar cabeza de gnoll por fragmento de runa"] = {
418017,
},
["Dorac Tumbas - Cambiar cabeza de múrloc por fragmento de runa"] = {
418018,
},
["Dorac Tumbas - Cambiar cabeza de murciélago por fragmento de runa"] = {
418019,
},
["Junni Pasoacero - Cambiar corazón por fragmento de runa"] = {
418138,
},
["Junni Pasoacero - Cambiar cabeza por fragmento de runa"] = {
418139,
},
["Junni Pasoacero - Cambiar pata por fragmento de runa"] = {
418140,
},
["Domesticar conejo"] = {
418232,
},
["Alquimista polimorfado - Dar notas"] = {
418358,
},
["Meditaciones sobre la no-muerte"] = {
418459,
},
["Escalofrío de la tumba"] = {
418460,
418548,
},
["[DNT] Player is in Jorul Trigger"] = {
418481,
},
["Rastrear a Jorul (Primero)"] = {
418483,
},
["Rastrear a Jorul (Segundo)"] = {
418486,
},
["Rastrear a Jorul (Tercero)"] = {
418487,
},
["Desgarro profundo"] = {
418506,
425894,
},
["Sed de sangre primigenia"] = {
418508,
437716,
},
["Sortija moa'kin"] = {
418510,
},
["Ratanegra - Cambiar carta por runa"] = {
418545,
},
["Tirisfal - Acólito muerto - Dar pistas"] = {
418641,
},
["Ristra de orejas"] = {
419126,
437799,
},
["Meditaciones sobre Elune"] = {
419307,
},
["Bendición de la Poza de la Luna"] = {
419308,
},
["Verificador de victoria de duelo a muerte"] = {
419427,
},
["Aparición de múrloc"] = {
419649,
},
["Teletransportar jugadores"] = {
419652,
452185,
},
["Tótem corrupto"] = {
420355,
},
["Nido de quijafortes vacío - Dar runa"] = {
420484,
},
["Entrada de aventuras"] = {
420576,
},
["Dar Estandarte de guerra de la Horda"] = {
420657,
},
["Destruir estandarte de guerra de la Alianza"] = {
420673,
},
["Trampa de estandarte de guerra de Fuerte del Norte"] = {
420687,
},
["Estatua de gárgola hambrienta - Dar runa"] = {
420711,
},
["Delwynna - Intercambiar cabeza de búho por fragmento de runa"] = {
420725,
},
["Delwynna - Intercambiar cabeza de tigre por fragmento de runa"] = {
420728,
},
["Delwynna - Intercambiar cabeza de araña por fragmento de runa"] = {
420729,
},
["Altar de espinas"] = {
420744,
},
["Altar de espinas - Dar runa"] = {
420749,
},
["Forma de sueño"] = {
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
["Espejismo"] = {
1305356,
},
["Hunter/Priest Epic Anti-Cheat Teleport Targeting"] = {
420855,
},
["Hunter/Priest Epic Anti-Cheat Teleport Effect"] = {
420862,
},
["Copia de sueño"] = {
420868,
420872,
420873,
420990,
420993,
},
["Explosión de barril de pólvora"] = {
420901,
},
["Transformar en pesadilla"] = {
421023,
},
["No Steps Puzzle Aura"] = {
421041,
},
["Camino sin Pasos - Dar runa"] = {
421096,
},
["[DNT] Player is in Wishing Well Trigger"] = {
421188,
},
["Altar herético - Dar runa"] = {
421242,
},
["[DNT] Player is in Mowgh Trigger"] = {
421289,
},
["Rastrear a Mowgh (Tercero)"] = {
421299,
},
["Rastrear a Mowgh (Segundo)"] = {
421303,
},
["Rastrear a Mowgh (Primero)"] = {
421304,
},
["Domesticar ciervo"] = {
421312,
},
["Resucitar demonio"] = {
421338,
},
["Cuerda de escape"] = {
421352,
449012,
449013,
463010,
463011,
463012,
463013,
1221793,
},
["Golpe de cráneo"] = {
421476,
},
["Libram of Blessings Spam Prevention Dummy"] = {
421513,
},
["Libram of Justice Stun Dummy"] = {
421545,
},
["Joven trillanodonte - Dar runa"] = {
421600,
},
["Young Threshadon - Give Rune Visual"] = {
421609,
},
["Reptador de arrecife joven - Dar runa"] = {
422268,
422269,
},
["Campo de Páramos de Poniente"] = {
422350,
},
["Ídolo de las profundidades - Invocar horror"] = {
422390,
},
["Descompuesto"] = {
422410,
},
["Cubil de coyotes - Invocar coyote"] = {
422487,
},
["Bendición del sol"] = {
422498,
},
["¡A trabajar!"] = {
422549,
},
["Back to Work Timeout"] = {
422563,
},
["Plan de escape"] = {
422598,
},
["Efecto cuerpo a cuerpo de plan de escape"] = {
422600,
},
["Intento de huida"] = {
422609,
},
["Explorador Defias - Huir - Marcado"] = {
422612,
},
["Explorador Defias - Huir"] = {
422613,
},
["¡Cobarde!"] = {
422978,
},
["Aparición de emisario"] = {
423144,
},
["[DNT] Teleport to Lorgus Jett in Blackfathom Deeps"] = {
423168,
},
["Poder lunar"] = {
423191,
},
["Poder del Sueño Esmeralda"] = {
423192,
},
["Poder salvaje"] = {
423194,
},
["Tim's Test Invis"] = {
423434,
},
["Tim's Test Invis Detection"] = {
423435,
},
["Romper orbe"] = {
423561,
},
["Sleep - Dream Phase"] = {
423592,
},
["Domesticar dracoleón"] = {
423646,
},
["Dar varita de dracoleones extra"] = {
423785,
},
["Dar runa extra"] = {
423786,
424137,
424631,
},
["Equipar armadura de matadragones"] = {
423907,
},
["Impatient"] = {
423953,
},
["Apilando"] = {
423954,
},
["Green Whelp Dummy Effect"] = {
424015,
},
["Derribo de Alonso"] = {
424016,
},
["Secretos de la Luz"] = {
424035,
},
["Secretos de Elune"] = {
424036,
},
["Secretos de los loa"] = {
424037,
},
["Secretos de la no-muerte"] = {
424041,
},
["Runa de guerrero"] = {
424160,
},
["Aura de búho gemelo"] = {
424181,
424182,
},
["Ídolo desequilibrado"] = {
424190,
},
["Recompensa de búho gemelos"] = {
424191,
},
[" Secretos de la Luz"] = {
424250,
},
[" Secretos de Elune"] = {
424251,
},
[" Secretos de los loa"] = {
424252,
},
[" Secretos de la no-muerte"] = {
424253,
},
["Espíritu oculto"] = {
424308,
},
["Ojos del búho"] = {
424310,
},
["Invocar bestias espíritu corruptas"] = {
424397,
},
["Llamar cazador anca vil"] = {
424563,
},
["Don del fuego fatuo"] = {
424570,
462344,
},
["¡Sin aire!"] = {
424574,
462238,
},
["S03 - Rogue 25 Quest Start"] = {
424684,
},
["Engendrar portal"] = {
424732,
},
["Salir del Sueño"] = {
424735,
430959,
445280,
1215639,
1215699,
1215700,
1215701,
},
["Sablazo"] = {
424785,
424979,
},
["Reciclar"] = {
458882,
},
["Daga de guardamano"] = {
424919,
424982,
1289695,
1289849,
},
["Matanza desde las Sombras"] = {
424925,
424983,
},
[" Enseñar Bomba viva"] = {
424941,
},
["Begin Ratchet Arms Dealer Quest"] = {
424976,
},
["Degollador"] = {
424980,
462707,
462708,
1241810,
},
["Cuchillo envenenado"] = {
425012,
425013,
425100,
},
["Invocar protector pardo"] = {
425016,
},
["[DNT] Shadowfang Solo Rogue Aura"] = {
425078,
},
["Maestro de la sutileza"] = {
425096,
425098,
425101,
},
["Venas heladas"] = {
425169,
},
["Oleada Arcana"] = {
425168,
},
["S03 - Rogue 25 Quest Reward"] = {
425151,
},
["Preservación cronoestática"] = {
425187,
},
["Fe distorsionada"] = {
425198,
425210,
},
["Plaga del Vacío"] = {
425211,
},
["Palabra de poder: barrera"] = {
425212,
},
["Renovar potenciado"] = {
425266,
425302,
},
["Esperanza renovada"] = {
425280,
425303,
},
["Espíritu del redentor"] = {
425304,
},
["Dispersión"] = {
425294,
425307,
},
["[DNT] Player is in Statue Trigger"] = {
425301,
},
["Anillos del Bosque del Ocaso - Entregar runa"] = {
425321,
},
["Asalto frenético"] = {
425412,
425442,
431046,
},
["Consumido por la ira"] = {
425418,
425440,
},
["Belisario"] = {
425421,
425430,
},
["Golpe rápido"] = {
425428,
429748,
429765,
},
["[DNT] Player is in Fishing Boat Trigger"] = {
425431,
},
["Comesueños"] = {
425460,
451438,
452745,
},
["Gracia demoníaca"] = {
425474,
},
["Pacto demoníaco"] = {
425464,
425466,
425467,
425473,
},
["Égida"] = {
425589,
425615,
},
["Reprimenda"] = {
425609,
425616,
},
["Suelo santo"] = {
425614,
458287,
},
["Cuchillada"] = {
425711,
425754,
433100,
},
["Golpes de cobra"] = {
425713,
425714,
425718,
425755,
},
["Propagación serpentina"] = {
425738,
425756,
},
["Despertar ancestral"] = {
425879,
},
["Tótem señuelo"] = {
425881,
},
["Serrakis muerto"] = {
425886,
},
["Desafío de aventurero"] = {
425892,
},
["Entregar champiñón"] = {
426053,
},
["Invisibilidad de misión"] = {
426062,
462593,
468882,
1298956,
1308462,
},
["Entregar runa de estrellas"] = {
426068,
},
["Armadura de omnidifusión"] = {
426080,
459161,
459162,
},
["Malla de hierro protectora abultada"] = {
426084,
458902,
},
["Escudo de descarga electrostática"] = {
426086,
},
["Idol of the Wild Spam Prevention Dummy"] = {
426090,
},
["Mecanismo antimanipulación auxiliar"] = {
426097,
},
["Función de cosecha central 9000"] = {
426101,
459166,
},
["Compartir meditación"] = {
426117,
},
["Fanatismo"] = {
429250,
},
["Sentencias iluminadas"] = {
426173,
},
["Protección maleable"] = {
426174,
458318,
},
["Usar filacteria"] = {
426182,
},
["Invocar exánime"] = {
426190,
},
["Diver Helm Test"] = {
426192,
},
["Invocación"] = {
426243,
426442,
435571,
468298,
468299,
1278934,
},
["Grimorio de sinergia"] = {
426301,
426444,
1226981,
},
["Llama"] = {
1306579,
},
["Sombras y llamas"] = {
426316,
426449,
},
[" Venas heladas"] = {
426366,
},
["Berrido de convocación"] = {
426490,
426492,
},
["Inspeccionar cadáver"] = {
426571,
435083,
},
["Destruir"] = {
1283523,
1283583,
1283593,
1283601,
1304277,
},
["Engendrar Armadura de omnidifusión"] = {
426598,
},
["Engendrar Malla de hierro protectora abultada"] = {
426599,
},
["Engendrar Escudo de descarga electrostática"] = {
426600,
},
["Generar mecanismo antimanipulación auxiliar"] = {
426601,
},
["Reiniciando"] = {
426604,
},
["[DNT] Near Bonfire"] = {
426611,
},
["Invocar elemental atado"] = {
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
["Tormento de espíritu gemebundo"] = {
426842,
},
["Forma de naturaleza"] = {
426917,
},
["Forma de Fuego"] = {
426923,
},
["Gusto por la sangre"] = {
426953,
427067,
1289681,
1289682,
},
["Vigilancia"] = {
426972,
426975,
427068,
463518,
},
["Escudo y espada"] = {
426978,
426979,
427073,
},
["Equipo de demolición"] = {
427065,
427074,
},
["Corrosión"] = {
427753,
},
["[DNT] Graveyard Bench Trigger A"] = {
427711,
},
["Pandemia"] = {
429283,
},
["Explosión de humo"] = {
427714,
431742,
},
["[DNT] Graveyard Bench Trigger B"] = {
427715,
},
["Aflicción inestable"] = {
431748,
},
["Aura de inmolación"] = {
431757,
},
["Invocar guardia vil"] = {
431754,
},
["Charco purificador"] = {
427752,
},
["Elemental corrosivo espejo"] = {
427754,
427755,
},
["S03 - Rogue 35 Quest Start"] = {
427780,
},
["S03 - Rogue 35 Quest Reward"] = {
427781,
},
["Viajero misterioso"] = {
427859,
},
["Raszel Ander"] = {
427860,
},
["Portal de ritual oscuro"] = {
428113,
},
["Acechador de ritual oscuro"] = {
428172,
},
["Ritual oscuro fallido"] = {
428279,
},
["Emanación de las Sombras"] = {
428483,
},
["Elemental de Vacío espejo"] = {
428484,
428485,
},
["Invocar gotas corrosivas"] = {
428665,
},
["Inestabilidad elemental"] = {
429547,
},
["TNT"] = {
428717,
431610,
},
["Mordedura odiosa"] = {
428723,
428724,
},
["Enfocar fuego"] = {
428726,
431600,
},
["Charco corrosivo"] = {
428740,
},
["Congelación profunda"] = {
429303,
},
["Armadura de arrabio"] = {
429307,
456403,
},
["Consumir suministros parciales"] = {
428796,
430407,
},
["Invocar elemental purificador"] = {
428828,
},
["Desplazamiento"] = {
428861,
428863,
},
["Descarga de fuego fardo"] = {
428872,
429310,
},
["Anomalía temporal"] = {
429305,
},
["Gracia de Luz"] = {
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
["Santuario mejorado"] = {
429133,
429245,
},
["Poder purificador"] = {
429144,
429254,
},
["Martillo de cólera mejorado"] = {
429259,
},
["Explosión corrosiva"] = {
429154,
429165,
429167,
429168,
},
["Mordedura corrosiva"] = {
429207,
},
["Succión de corrupción"] = {
429237,
433006,
433008,
},
["Transición de fase de Aku'mai"] = {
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
["Coraza de plata cambiante"] = {
429348,
},
["Enseñar Armamentos del Vacío"] = {
429349,
},
["Destroy The Box - After Phase"] = {
429350,
},
["Botas de seda de araña extrabidimensionales"] = {
429351,
},
["Succión de sombras"] = {
429352,
433009,
433010,
},
["Guantes de cuero tocados por el Vacío"] = {
429354,
},
["S03 - Flag Tracking Quest - Twilight Artisan 03"] = {
429355,
},
["Charco de sombra"] = {
429387,
},
["Protección oscura"] = {
429541,
},
["Libram of Banishment Turn Undead  Dummy"] = {
429593,
},
["Explosivos para demoliciones"] = {
429660,
429743,
},
["Bendición rompelanzas"] = {
429671,
},
["Meditación de bendición rompelanzas"] = {
429701,
},
["Lunar Idol Moonfire Dummy"] = {
429723,
},
["Guanteletes de cuero tocados por el Vacío"] = {
429869,
},
["Consagrar santuario"] = {
429898,
},
["Blackfathom Teleporter Activation Visual"] = {
429958,
},
["Bien descansado"] = {
429959,
1225478,
},
["Aura de rastreo de Bien descansado"] = {
429960,
},
["[DNT] Arcane Shard Trigger A"] = {
430134,
},
["Carga Arcana"] = {
430139,
},
["Fragmentos arcanos - Dar runa"] = {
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
["Descifrar pergamino"] = {
430236,
430419,
434744,
460923,
},
["Portal a la Ensenada de Zoram"] = {
430373,
},
["Reemplazar suministros"] = {
430377,
435921,
435932,
435933,
435937,
435939,
},
["Golpe de arma +2"] = {
430391,
},
["Variety Show de WoW - ¡Drenaje de salud!"] = {
430491,
},
["Variety Show de WoW - ¡Competencia sana!"] = {
430492,
},
["Variety Show de WoW - ¡Poco saludable!"] = {
430493,
},
["Variety Show de WoW - ¡Velocidad llameante!"] = {
430494,
},
["Variety Show de WoW - ¡Letargo!"] = {
430495,
},
["Variety Show de WoW - ¡Vientos de inspiración!"] = {
430496,
},
["Variety Show de WoW - ¡Regreso a Villadorada!"] = {
430497,
},
["Variety Show de WoW - ¡Regreso a Cerrotajo!"] = {
430499,
},
["Variety Show de WoW - ¡Ligeramente mareado!"] = {
430501,
},
["Invocar loa murciélago"] = {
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
["Favor de Brazanegra"] = {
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
["Piel de corteza mejorada"] = {
431388,
431448,
},
["Regeneración frenética mejorada"] = {
431389,
431458,
},
["¡Lanzamiento de paria!"] = {
431457,
},
["Trotamundos autosuficiente"] = {
431567,
},
["Égida divina"] = {
431622,
431649,
},
["Púa mental"] = {
431662,
},
["Oleada de Luz"] = {
431664,
431666,
431668,
},
["Desesperación"] = {
431675,
},
["Adalid autosuficiente inquebrantable"] = {
431678,
},
["Machaque de Gnomeregan"] = {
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
["Desequilibrado"] = {
431839,
},
["Lanzamiento de equipo"] = {
431946,
431957,
432407,
},
["[DNT] Tauren Rogue Questgiver Invisibility"] = {
431980,
},
["[DNT] Tauren Rogue Questgiver Grant Visibility"] = {
431981,
},
["Ritual de Desolace"] = {
431990,
432155,
432216,
},
["Event Test"] = {
431996,
},
["Comenzar ritual de Desolace"] = {
432029,
},
["Maremotos"] = {
432042,
432233,
},
["Trueno ensordecedor"] = {
432056,
432235,
},
["¡La garra!"] = {
432062,
432064,
432085,
432308,
435113,
440050,
440052,
440053,
},
["Sacrificio ritual"] = {
432106,
},
["Entregar llave"] = {
432109,
},
["[DNT] Fight Illari"] = {
432115,
},
["Choque estático"] = {
432134,
432237,
},
["Moledora automática de muchedumbre"] = {
432137,
},
["Temblar de miedo"] = {
432222,
},
["Ataques centrados"] = {
432255,
432256,
432290,
},
["Potencia de combate"] = {
432259,
432260,
432292,
},
["Honor entre ladrones"] = {
432264,
432268,
432294,
},
["Acortar"] = {
432271,
432296,
},
["Ventaja injusta"] = {
432273,
432274,
432300,
},
["Carnicería"] = {
432275,
432276,
432298,
462754,
},
["Rowboat"] = {
432288,
432289,
},
["Remove Self-Found Soul"] = {
432417,
},
["[DNT] Decayed Ancient Sapling"] = {
432773,
},
["Lluvia intensa"] = {
433248,
},
["Ira del chamán"] = {
433255,
},
["Vórtice de arena"] = {
433273,
},
["Llegada de la tormenta"] = {
433357,
433366,
},
["Pulso magnético"] = {
433395,
},
["Fin de la tormenta"] = {
433616,
},
["Teletransporte a risco de Cañón Rompevientos"] = {
433653,
},
["Desprecio"] = {
433672,
},
["[DNT] Give Water of Elune'ara"] = {
433699,
},
["Sangre para el loa de la sangre"] = {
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
[" Poder con hechizos"] = {
433862,
},
["Sacrificio de sangre"] = {
433879,
},
["Alquimia de sangre"] = {
433887,
446676,
463555,
463557,
1215329,
},
["Reflejo exacto"] = {
433912,
},
["Searing Infernal"] = {
434111,
},
["Carendin - Limpieza de nota de acólito"] = {
434163,
},
["Nube irradiada"] = {
434166,
434942,
434947,
},
["Cargado"] = {
434356,
},
["Recolectar relámpago"] = {
434357,
434418,
},
["Invocar pegote irradiado"] = {
434373,
434374,
},
["Sobrecargado"] = {
434361,
},
["Invocar ogro Puño de Roca"] = {
434369,
},
["Animar elemental"] = {
434382,
},
["Avivar la llama"] = {
434570,
},
["Intuición de llamas"] = {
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
["Pesca arcana"] = {
434753,
},
["Desplazamiento controlado"] = {
434755,
},
["Ruta de vuelo de Claro de la Luna"] = {
434856,
},
["[DNT] Amaryllis Give Rune A"] = {
434876,
},
["[DNT] Amaryllis Give Rune B"] = {
434877,
},
["Sistema de circuitos amplificado"] = {
434907,
},
["Invocar seductora Ceeyna"] = {
434922,
},
["Despawn Tracker"] = {
434924,
435890,
},
["Engendrar supertrogg"] = {
434949,
},
["[DNT] Hydrate Seed Pod"] = {
434995,
},
["Intuición de llamas desvaneciente"] = {
435011,
},
["Efigie bestial"] = {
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
["Meditación en el abismo"] = {
435117,
},
["[DNT] S03 - 40 - Druid - Destroy Water Globe"] = {
435139,
},
["Protección del innovador"] = {
435168,
},
["[DNT] S03 - 40 - Druid - Destroy Water Globe (Globe Only)"] = {
435187,
},
["Montar la ofrenda"] = {
435213,
},
["Prueba de altar del espíritu de viento"] = {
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
["Vibración de pantalla propia"] = {
435358,
},
["Masacre mecánica 30"] = {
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
["¡Peligro!"] = {
435428,
435546,
435548,
},
["DNT SF Phase"] = {
446150,
},
["Activar conductos x1"] = {
435520,
},
["Activar conductos x2"] = {
435525,
},
["Activar conductos x3"] = {
435526,
},
["Armas de puño aumentadas"] = {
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
["Engendrar emboscador Cueva Honda"] = {
435832,
},
["Engendrar saqueador Cueva Honda"] = {
435835,
},
["[DNT] Divine Prayer Bead III"] = {
435839,
},
["S03 - Tuning and Overrides Passive - Shaman"] = {
435884,
},
["Quemado vivo"] = {
435892,
},
["Efecto secundario del gniodino"] = {
435893,
},
["¿¿Cloc cloc??"] = {
435896,
},
["Efecto indeseado de torbellino"] = {
435897,
},
["Aceleración giroscópica"] = {
435899,
},
["Reprentizador"] = {
435901,
},
["[DNT] Brother Atticus Give Rune"] = {
435955,
},
["Reducir aguante 05"] = {
435974,
},
["Irradiated Set Spell Dam 11"] = {
435975,
},
["Poder de ataque: feral (+20)"] = {
435976,
},
["Hiperconductor energizado"] = {
435977,
},
["Meditación menor"] = {
435980,
},
["Bonificación de extiendetormentas para Descarga de relámpagos"] = {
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
["¡Grubbis enojado!"] = {
436027,
436037,
},
["¿Radiación?"] = {
436068,
},
["Ira de trogg"] = {
436074,
436081,
},
["Luna de sangre"] = {
436097,
466677,
},
["Hollín revelador"] = {
436103,
},
["Terremoto trogg"] = {
436168,
},
["Herido de gravedad"] = {
436189,
},
["¡Salvado!"] = {
436204,
},
["Al borde de la muerte"] = {
436207,
442946,
1289931,
},
["Aumento en golpe crítico 1 - Todos"] = {
436239,
},
["Lanzamiento para la tribuna"] = {
436333,
},
["Resguardo zandalari"] = {
436351,
},
["Maestría en dos manos"] = {
436364,
436365,
436367,
},
["Pacto infernal"] = {
436374,
},
["Costo de Sanación en cadena reducido"] = {
436376,
},
["Talismán de tigre sangriento"] = {
436378,
},
["Bendición del loa de la sangre"] = {
446103,
},
["Delicia de descubridor"] = {
436412,
},
["Delicia de descubridor: modificar aura"] = {
436426,
},
["Delicia de descubridor: cancelar aura"] = {
436427,
},
["Delicia de descubridor: reaplicar aura"] = {
436428,
},
["Mariscal de campo"] = {
436433,
},
["Señor de la Guerra"] = {
436434,
438062,
462256,
462257,
},
["Mariscal"] = {
436435,
},
["Gran general"] = {
436436,
},
["Comandante"] = {
436437,
},
["General"] = {
436438,
},
["Teniente coronel"] = {
436439,
},
["Caballero"] = {
436441,
},
["Guardia de piedra"] = {
436442,
},
["Alma de Stromgarde"] = {
1305189,
},
["Veterano de la Tercera Guerra"] = {
436444,
},
["Teletransporte a Perdal Piñontástico"] = {
436476,
},
["Rajadura sangrecorteza"] = {
436481,
},
["Teletransporte a Cuna del Invierno"] = {
436483,
},
["Teletransporte a Azshara"] = {
436484,
},
["Teletransporte a Azshara, duque Hydraxis"] = {
436485,
},
["Teletransporte a Desolace, dos goliats"] = {
436486,
},
["Teletransporte a Desolace, cuerno"] = {
436487,
},
["Teletransporte a Desolace, tienda"] = {
436488,
},
["Teletransporte a Feralas"] = {
436489,
436531,
},
["Teletransporte a Silithus"] = {
436490,
},
["Teletransporte a Tanaris"] = {
436491,
},
["Teletransporte a Tanaris del Sur"] = {
436492,
},
["Teletransporte a Forjaz"] = {
436493,
},
["Teletransporte a Theramore"] = {
436494,
},
["Teletransporte a Monasterio Escarlata"] = {
436495,
},
["Teletransporte a champiñón"] = {
436496,
},
["Teletransporte a Scholomance"] = {
436497,
},
["Teletransporte a Montaña de Alterac"] = {
436498,
},
["Teletransporte a Puente Thandol"] = {
436499,
},
["Teletransporte a zepelín"] = {
436500,
},
["Teletransporte a Grim Batol"] = {
436501,
},
["Teletransporte a Los Acantilados Dominantes"] = {
436502,
},
["Teletransporte a Presa de las Tres Cabezas"] = {
436503,
},
["Teletransporte a Altar de la Tempestad"] = {
436504,
},
["Teletransporte a Montaña Roca Negra"] = {
436505,
},
["Teletransporte a Estepas Ardientes"] = {
436506,
},
["Teletransporte a La Garganta de Fuego"] = {
436507,
},
["TEST DEVELOPER DEBUG SPELL"] = {
436508,
436513,
436514,
436515,
},
["Teletransporte a Bahía del Botín, campana"] = {
436510,
},
["Teletransporte a Isla del Purgatorio"] = {
436511,
},
["Teletransporte a aldea trol"] = {
436512,
},
["Lanzamiento de asistente leproso"] = {
436526,
},
["S03 - Flag Tracking Quest - Scooty Pre-Req"] = {
436529,
},
["[DNT] S03 - Gnomeregan Professions - Beam me up to Wirdal"] = {
436530,
},
["Lanzamiento y desaparición de tribuna y gnomos parias más cercanos"] = {
436532,
},
["Protocolo de defensa: Adiós"] = {
436534,
},
["Hogar de MJ"] = {
436536,
},
["Congelación de MJ"] = {
436537,
},
["TEST DEVELOPER DEBUG SPELL hidden stun primer"] = {
436538,
},
["Crear mota de oscuridad"] = {
436562,
},
["Trabuco"] = {
436564,
436610,
},
["¡Cocoó!"] = {
436570,
436739,
},
["Espadachín deambulante derrotado"] = {
436622,
},
["Recompensa del espadachín deambulante"] = {
436623,
},
["Copia de la Luna de sangre"] = {
436641,
},
["Gong secacorteza"] = {
436655,
},
["Golpe crítico de mascota +1%"] = {
436689,
},
["Picotear"] = {
436691,
},
["Huevo explosivo"] = {
436692,
436693,
},
["¡Vuelve para allá!"] = {
436770,
},
["Aliento de fuego dentado"] = {
436816,
436818,
436819,
436820,
},
["Ascuas de escoria"] = {
436821,
},
["Widget Volley"] = {
436833,
436834,
440414,
},
["Escudo de nuez"] = {
436835,
440028,
},
["Fortaleza ingeniosa"] = {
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
["Presteza felina"] = {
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
["Lamento de paladín"] = {
437002,
},
["Lamento de mago"] = {
437146,
},
["Lamento de guerrero"] = {
437147,
},
["Lamento de sacerdote"] = {
437148,
},
["Teletransporte a la Cuenca Abrasadora"] = {
437280,
},
["Teletransporte a Ventormenta"] = {
437281,
},
["Teletransporte a Orgrimmar"] = {
437283,
},
["Furia del soñador"] = {
437346,
},
["Engranajes afilados"] = {
437388,
},
["Moneda de la suerte"] = {
437698,
437699,
},
["Enjambre de carroña"] = {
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
["Pilares de poder"] = {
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
["Terror chirriante"] = {
437521,
437526,
1231841,
1231842,
},
["[DNT] Wendel Mathers Escape"] = {
437589,
},
["Estruendo demoledor"] = {
437597,
437598,
437605,
437617,
450098,
},
["Abusar de los débiles"] = {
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
["Eliminar resguardo zandalari"] = {
437646,
},
["[DNT ] Equip Kurzen Uniform"] = {
437666,
},
["Furia del loa de la sangre"] = {
437695,
440213,
},
["Impulso sangriento"] = {
437711,
},
["Oscuridad sofocadora"] = {
438170,
438185,
1231776,
1231779,
},
["Moretones"] = {
437751,
438567,
},
["Lanzamiento de maquinista leproso"] = {
437766,
},
["Lanzamiento de defensor leproso"] = {
437767,
},
["Líder del ritual"] = {
437789,
437791,
},
["Esperanza de la Luz"] = {
437801,
437802,
1232177,
1232178,
1237045,
},
["[DNT] Captain Aransas Give Reward"] = {
437807,
},
["Frenesí estridente"] = {
437813,
1232180,
},
["Nova sagrada"] = {
437821,
437823,
},
["Invocar infernal"] = {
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
["Presencia infernal"] = {
437846,
437922,
1231898,
1232187,
},
["Invocar bomba"] = {
437853,
438861,
438862,
438863,
},
["Infusión de Sombras"] = {
437881,
},
["Invocar bomba periódica"] = {
437888,
},
["Comiendo..."] = {
437951,
1310161,
1310162,
1310163,
1310164,
1310165,
1312009,
1312010,
},
["Círculo de dominación"] = {
437983,
437984,
437987,
1231843,
1231844,
1231845,
},
["Drenando..."] = {
437995,
},
["Vigorización"] = {
437997,
},
["Redirigir"] = {
438045,
},
["[DNT] Trigger Swamp Chest Trap"] = {
438088,
},
["Devorar"] = {
445551,
448545,
1247169,
},
["Dracoleón"] = {
438219,
438220,
},
["Abalorio de JcJ"] = {
443630,
},
["Bailar"] = {
438279,
},
["[DNT] Kha'damu Zone Tracking Aura"] = {
438286,
},
["Presencia oscura"] = {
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
["Chispa de inspiración"] = {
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
["Festín de sangre"] = {
438551,
1262230,
1262239,
},
["Lanzamiento de chatarra"] = {
438561,
},
["Vehículo dañado"] = {
438572,
},
["[DNT] Give Trinket"] = {
438669,
},
["Puñetazo de fuego dentado"] = {
438704,
},
["Intensificación de horno"] = {
438713,
438714,
438715,
438716,
},
["Walking Bomb Passive Proc (100%)"] = {
438857,
439338,
439540,
},
["Patrón: toga de seda carmesí"] = {
439084,
},
["Patrón: cinturón de seda terránea"] = {
439090,
},
["Patrón: sobrehombros de seda carmesíes"] = {
439092,
},
["Patrón: botas del encantador"] = {
439096,
},
["Patrón: máscara de gran vudú"] = {
439106,
},
["Patrón: toga de gran vudú"] = {
439109,
},
["Patrón: brazales de cuero de guardián"] = {
439111,
},
["Patrón: cinturón de guardián"] = {
439113,
},
["Patrón: guantes de escamas de tortuga"] = {
439119,
},
["Diseño: guanteletes de escamas doradas"] = {
439121,
},
["Diseño: botas de escamas doradas"] = {
439123,
},
["Diseño: loriga de escamas doradas"] = {
439125,
},
["Diseño: almófar de escamas doradas"] = {
439127,
},
["Diseño: espada ancha de acero lunar"] = {
439129,
},
["Diseño: sobrehombros de escamas doradas"] = {
439131,
},
["Diseño: leotardos de escamas doradas"] = {
439133,
},
["Reputación - Facción de mercaderes"] = {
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
["Árbol de la vida"] = {
439733,
439745,
439766,
},
["[DNT] Jump to Ground"] = {
439885,
},
["Sobredosis de radiación"] = {
439944,
},
["[DNT] Teleport Player Back To Crowd Pummeler's Platform"] = {
439947,
},
["¡Muerte, sangre, terror!"] = {
439958,
},
["Fantasmal"] = {
441927,
},
["Autorreparación"] = {
440073,
},
["Lanzamiento de engranaje"] = {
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
["Muerte súbita"] = {
440113,
440114,
440495,
},
["[DNT] Despawn"] = {
440123,
},
["Infundir hoja"] = {
440236,
},
["S03 - Tuning and Overrides Passive - Priest"] = {
440247,
},
["[DNT] Mechanical Unit Damage Reduction"] = {
440329,
},
["Carne fresca"] = {
440484,
440493,
},
["Grabar capa - Ola de choque"] = {
440496,
},
["Salva mejorada"] = {
440520,
440561,
},
["Inventiva"] = {
440529,
440558,
},
["Doble tenebroso"] = {
440531,
440533,
440564,
},
["Tormenta, Tierra y Fuego"] = {
440569,
440633,
},
["Aullido gemelo"] = {
440589,
},
["Camino de espíritu"] = {
440591,
440610,
},
["Caza de espíritu"] = {
440593,
},
["Shaman Pet Scaling"] = {
440595,
},
["Salto de espíritu"] = {
440605,
},
["Escudo de rectitud"] = {
440789,
461291,
},
["Vindicador"] = {
440666,
},
["Sentencia recta"] = {
440672,
},
["Escudo no tan divino de Scooty"] = {
440720,
},
["Choque y terror"] = {
440791,
462832,
462834,
},
["Venganza recta"] = {
440794,
458885,
},
["Orbe congelado"] = {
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
["Caldero de Zul'Farrak"] = {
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
["Exterminación"] = {
440923,
},
["Armadura infernal"] = {
440927,
},
["Marca del caos"] = {
440925,
},
["Daño con arma 03"] = {
440981,
},
["[DNT] S03 - GNO Raid - Crowd Pummeler - Platform Area Trigger Dummy Aura"] = {
441004,
},
["Montar kaiju"] = {
441100,
},
["Montar meka"] = {
441215,
},
["Pulso de combate"] = {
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
["Sangre drenada"] = {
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
["Especialización en armas de asta"] = {
442892,
},
["Especialización en hechizos"] = {
442893,
442894,
442895,
442896,
442897,
442898,
},
["Especialización en cambio de forma"] = {
442901,
},
["Salvado por la Luz"] = {
442945,
},
["Me siento mucho mejor, ¡gracias!"] = {
442947,
},
["[DNT] Life Link"] = {
443014,
},
["Haz rojo"] = {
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
["Beta leal"] = {
443320,
},
["Cuerda de escalar"] = {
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
["Crear agua de océano"] = {
443634,
},
["Ken's Test Spell"] = {
443758,
},
["Infusión de sangre"] = {
443848,
1238324,
},
["Derrame cáustico"] = {
443930,
},
["Ritual de sangre"] = {
443892,
1301299,
443895,
443999,
},
["Mareas de sangre"] = {
443916,
443917,
443923,
},
["Sangre burbujeante"] = {
443944,
443945,
},
["[DNT] Emerald Decay Visuals"] = {
443976,
444313,
},
["Drenar sangre"] = {
1283266,
444139,
1298503,
1298506,
1283269,
},
["Combatir impostores"] = {
444368,
},
["Rugido amenazador"] = {
444522,
},
["Activar defensor"] = {
444549,
},
["S03 - Flag Tracking Quest - Paladin 50 Quest -  Aeonas Traveling (DNT"] = {
444651,
},
["S03 - Un-Flag Tracking Quest - Paladin 50 Quest -  Aeonas Traveling (DNT"] = {
444652,
},
["Invocar a Gasher"] = {
444747,
},
["Pesadilla esmeralda"] = {
444758,
444759,
444760,
444762,
446860,
1223095,
},
["Hakkar"] = {
444761,
},
["Avatar de Hakkar"] = {
444768,
444781,
444783,
444812,
444816,
},
["Crear informe de campo de Bosque del Ocaso"] = {
444844,
},
["S03 - Flag Tracking Quest - Paladin 50 Quest -  Spoken to Aeonas in Felwood (DNT"] = {
444890,
},
["S03 - Flag Tracking Quest - Paladin 50 Quest -  Spoken to Gregory in Felwood (DNT"] = {
444891,
},
["Escalofrío mortal"] = {
444892,
},
["Ritual de las sombras"] = {
444893,
},
["Lágrimas de sangre"] = {
444904,
444906,
},
["Parasomnia"] = {
444935,
444938,
},
["Invocar a Loro"] = {
444960,
},
["Invocar a Hukku"] = {
444961,
},
["Invocar a Zul'Lor"] = {
444962,
},
["Invocar a Mijan"] = {
444963,
},
["Invocar a Zolo"] = {
444964,
},
["Potenciación de estatua"] = {
444973,
444975,
},
["Destrucción de estatua"] = {
444987,
444991,
},
["Luz y oscuridad"] = {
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
["Entrar al Sueño"] = {
445279,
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
["Hachas giratorias"] = {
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
["Aire purificador - Dar sapta"] = {
445514,
},
["Diablillo con una misión"] = {
445522,
},
["Despertar de sueño"] = {
445527,
445530,
445532,
445544,
445545,
445548,
},
["Lluvia ácida"] = {
445567,
445573,
448244,
448245,
},
["A dormir"] = {
445703,
},
["[DNT] Visual Knockback"] = {
445716,
},
["Visión de manifestaciones moderadas"] = {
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
["Tótem de serpiente atal'ai"] = {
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
["Sueño eterno"] = {
446034,
446138,
446144,
},
["Domesticar infante groddoc"] = {
446069,
446070,
},
["Cerrar portal vil"] = {
446074,
},
["[DNT] Groddoc Matriarch Give Rune"] = {
446087,
},
["Armonía de línea ley"] = {
446088,
},
["Geode Hammer Proc Effect"] = {
446094,
},
["S03 - Flag Tracking Quest - ST Professions -  Looted Purple Stone (DNT)"] = {
446096,
},
["Sacrificio para el loa de la sangre"] = {
446102,
},
["S03 - Flag Tracking Quest - ST Professions -  Spoken to Hannalah (DNT)"] = {
446120,
},
["S03 - Flag Tracking Quest - ST Professions -  Spoken to Alonso (DNT)"] = {
446160,
},
["Cólera/Fuego estelar mejorados +3"] = {
446169,
},
["Bonificación de Sanación en cadena (-0.1 s de tiempo de lanzamiento)"] = {
446170,
},
["Hombreras de pavor"] = {
446179,
},
["Manto de paranoia"] = {
446183,
},
["Bufas chillonas"] = {
446185,
},
["Guardahombros de anillas cacófonos"] = {
446186,
},
["Guardahombros aterrorizadores"] = {
446188,
},
["Hombreras de obsesión"] = {
446189,
},
["Manto de anillas gemebundo"] = {
446190,
},
["Espaldares torvos"] = {
446191,
},
["Membrana de neurosis oscura"] = {
446192,
},
["Espaldares de mente fracturada"] = {
446193,
},
["Manto de demencia"] = {
446194,
},
["Hombreras del trastornado"] = {
446195,
},
["Enseñar Armamentos de pesadilla: herrería"] = {
446214,
},
["Enseñar Armamentos de pesadilla: peletería"] = {
446215,
},
["Enseñar Armamentos de pesadilla: sastrería"] = {
446217,
},
["Frasco de pesadillas perpetuas"] = {
446226,
},
["Enseñar Armamentos de pesadilla: alquimia"] = {
446229,
},
["Ascenso de la serpiente"] = {
446231,
},
["Activador de Ascenso de la serpiente"] = {
446233,
},
["Avambrazos de invocador potenciados por el Vacío"] = {
446236,
},
["Avambrazos de destripador potenciados por el Vacío"] = {
446237,
},
["Avambrazos de protector potenciados por el Vacío"] = {
446238,
},
["Enseñar Armamentos de pesadilla: ingeniería"] = {
446239,
},
["Sigilo de sueños vivos"] = {
446243,
},
[" Enseñar Armamentos de pesadilla: encantamiento"] = {
446244,
},
["Rocas en caída"] = {
446267,
446269,
461464,
461465,
},
["Matanza de dragones 141"] = {
446278,
},
["Poder de ataque: feral (+78)"] = {
446282,
},
["Fuerza implacable"] = {
446286,
},
["Favor de Elune"] = {
446288,
},
["Despertar muerto"] = {
446732,
449729,
},
["Poder incontenible"] = {
446303,
446305,
},
["Rugido desgarrafallas"] = {
447397,
},
["Armadura frágil"] = {
446313,
446314,
452574,
},
["Hora de la baba"] = {
446311,
448526,
},
["Frenesí vudú"] = {
446335,
449409,
},
["Tótem de esqueletos atal'ai"] = {
446339,
},
["Náuseas vomitivas"] = {
446696,
},
["S03 - Tuning and Overrides Passive - Hunter"] = {
446374,
462659,
},
["[DNT] Troll Object - Drum Death"] = {
446383,
},
["Animar llama"] = {
446661,
},
["Deber del celador"] = {
446448,
},
["Armadura Yunque Colérico"] = {
446456,
},
["Celador de la vida"] = {
446460,
},
["Celador del espíritu"] = {
446461,
},
["Corona de fuego"] = {
446466,
449011,
450085,
451398,
},
["Marca del celador"] = {
446467,
},
["Fuego de retaguardia"] = {
446489,
},
["Crear informe de campo de Tierras del Interior"] = {
446515,
},
["Crear informe de campo de Vallefresno"] = {
446516,
},
["Crear informe de campo de Feralas"] = {
446517,
},
["Misión completada"] = {
446536,
},
["Crear informe de inteligencia de Hacienda Yorgen"] = {
446552,
},
["Crear informe de inteligencia de El Vergel Pútrido"] = {
446553,
},
["Crear informe de inteligencia de Túmulo de Vul'Gol"] = {
446555,
},
["Crear informe de inteligencia de Canción del Bosque"] = {
446556,
},
["Crear informe de inteligencia de Satyrnaar"] = {
446558,
},
["Crear informe de inteligencia del Aserradero Grito de Guerra"] = {
446559,
},
["Crear informe de inteligencia de Agol'watha"] = {
446562,
},
["Crear informe de inteligencia de Shaol'watha"] = {
446563,
},
["Crear informe de inteligencia de Roca Oculta"] = {
446564,
},
["Crear informe de inteligencia de Oneiros"] = {
446565,
},
["Crear informe de inteligencia de Los Dos Colosos"] = {
446566,
},
["Crear informe de inteligencia de las Ruinas de Viento Azabache"] = {
446567,
},
["Cosechasueños"] = {
446578,
},
["Giro desorientador"] = {
446586,
},
["Escolta completada"] = {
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
["Fuego purificador - Dar sapta"] = {
446607,
},
["Agua de limpieza - Dar sapta"] = {
446609,
},
["Tierra purgadora: Dar sapta"] = {
446610,
},
["Entrar en el Sueño"] = {
446621,
446622,
446623,
},
["Salir del sueño"] = {
446624,
446625,
446627,
},
["Ecos de los corrompidos"] = {
446628,
},
["Monedas de sobra"] = {
446631,
450005,
},
["Limpia"] = {
446640,
},
["S03 - Tuning and Overrides Passive - Warrior"] = {
446658,
},
["Paraje onírico"] = {
446669,
446912,
},
["Succión de pesadilla"] = {
446677,
},
["[DNT] Morphaz Sleep Phase and Anim"] = {
446678,
},
["Espíritu enloquecido por la sangre"] = {
446685,
},
["Angustia del Sueño"] = {
446687,
},
["Fervor del explorador de templo"] = {
446695,
446698,
},
["Cometa de vómito"] = {
446697,
},
["Bebida"] = {
446714,
},
["¡Maloliente!"] = {
446720,
},
["[DNT] Turn Player Into Bones"] = {
446721,
},
["Matanza de dragones 36"] = {
446727,
},
["[DNT] Dream Fog"] = {
446762,
},
["Llave vieja"] = {
446838,
},
["S03 - Tuning and Overrides Passive - All Classes"] = {
446847,
},
["Tarro de mojo de pesadilla"] = {
446851,
},
["Desafío de tótem"] = {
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
["Descifrar notas"] = {
447051,
},
["[DNT] Head of the Obliterator"] = {
447138,
},
["[DNT] Backfire"] = {
447238,
},
["Matanza de dragones 24"] = {
447255,
},
["Aire cargado"] = {
447259,
},
["Giro mareante"] = {
447301,
},
["Pesadilla Esmeralda"] = {
447302,
447409,
447550,
},
["Corrupción de sátiro"] = {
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
["Letargo inmortal"] = {
447554,
},
["Despertar a caminabosques enfermo"] = {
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
["Invocar antárboles aliados"] = {
447586,
},
["Fuego vil inmortal"] = {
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
["Frasco de sueños inquietos"] = {
448085,
},
["[DNT] Tanaris Arena Bounds"] = {
448152,
},
["Calderilla"] = {
448156,
448160,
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
["Aumento en golpe crítico 2 - Todos"] = {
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
["Mirada del Vacío"] = {
449006,
},
["Otorga Mirada del Vacío"] = {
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
["Fuera de límites"] = {
449825,
471149,
1235570,
},
["Malevolencia"] = {
449919,
1310949,
},
["Fe y magia"] = {
449921,
},
["Trituradora poderosa"] = {
449924,
449925,
},
["Garras precisas"] = {
449926,
},
["Corrupción sanguínea"] = {
449927,
},
["Exilio del soñador"] = {
449929,
},
["Lluvia esmeralda"] = {
449930,
},
["Fuerza feroz"] = {
449931,
},
["Golpe crítico con hechizos"] = {
449933,
461953,
},
["Troll Object - Candle Display"] = {
449958,
},
["Ataque extra"] = {
449970,
},
["Bloqueo incondicional"] = {
449974,
449975,
},
["Tratado de prontitud sagrada"] = {
449982,
461294,
},
["Troll Object - Slab Display"] = {
449990,
},
["Troll Object - Mask Display"] = {
449994,
},
["Chispa ensombrecida"] = {
450012,
450013,
},
["Corte rápido"] = {
450083,
450084,
},
["Disparos letales"] = {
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
["No permitir Traslación"] = {
450804,
},
["No permitir Golpesombra"] = {
450811,
},
["Atontar"] = {
450848,
},
["Sostener jarra"] = {
450849,
},
["Tomar jarra"] = {
450851,
},
["Lanzar jarra"] = {
450874,
450881,
},
["Despawn Caster"] = {
451227,
},
["Espaldares de anillas vociferantes"] = {
451706,
},
["[DNT] Threat Drop"] = {
451730,
},
["Invocar celador esmeralda"] = {
452285,
},
["Favor de Agua"] = {
452454,
453081,
469210,
},
["Favor de Aire"] = {
452456,
},
["Favor de Fuego"] = {
452460,
469209,
},
["Favor de Tierra"] = {
452464,
469208,
},
["Soberanía"] = {
452862,
},
["[DNT] Overture"] = {
453341,
},
["[DNT] Beatdown"] = {
453342,
},
["Forma astral"] = {
453482,
},
["S03 - PvP - Damage Reduction Aura"] = {
453593,
},
["Especialización en combate Feral"] = {
453622,
},
["Destino: Vosh'Aranas"] = {
454204,
},
["Destino: Cen'gar"] = {
454207,
},
["Destino: Niskara"] = {
454208,
},
["Destino: Zzalrukh"] = {
454209,
},
["Destino: Evasilier"] = {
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
["Rugido sostenido"] = {
455903,
},
["Machaque creciente"] = {
455994,
457613,
461352,
},
["Poder superior"] = {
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
["Matanza de no-muertos"] = {
456344,
1218479,
1218587,
1219291,
1219370,
1219375,
1219485,
1226739,
},
["Matanza de dragones"] = {
456348,
},
["Matanza de elementales"] = {
456349,
},
["Matanza de demonios"] = {
456352,
},
["Matanza de gigantes"] = {
456360,
},
["S03 - Item - T1 - Hunter - Ranged 6P Bonus"] = {
456379,
},
["S03 - Item - T1 - Hunter - Melee 2P Bonus"] = {
456389,
},
["Acechado"] = {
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
["Fin de época"] = {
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
["Disipar cadenas"] = {
456677,
},
["[DNT] Dispel Chains Trigger"] = {
456692,
},
["[DNT] Frijidar Scale"] = {
456694,
456695,
},
["Robaesquirlas - Cambiar almas por runa"] = {
456740,
},
["Inmunidad diplomática"] = {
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
["Temple"] = {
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
["Mago de escarcha novato - Recibir notas de hechizo rotas"] = {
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
["Furia interna"] = {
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
["Ecos de Actitud defensiva"] = {
457699,
},
["Ecos de Actitud de batalla"] = {
457706,
},
["Ecos de Actitud rabiosa"] = {
457708,
},
["Presagio defensivo"] = {
457814,
},
["Presagio de batalla"] = {
457816,
},
["Presagio rabioso"] = {
457817,
},
["Ecos de Actitud de gladiador"] = {
457819,
},
["S03 - Item - T1 - Warrior - Damage 6P Bonus"] = {
457820,
},
["Exceso de confianza"] = {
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
["Misión de rastreo de bandera"] = {
458355,
459107,
461335,
461336,
468469,
469247,
1229332,
1302355,
1309871,
},
["Dirt Mound Passive"] = {
458390,
},
["[DNT] Juvenile Sandworm - Summon Dirt Mound"] = {
458392,
},
["Acechador"] = {
458403,
},
["Baliza astral"] = {
458488,
461575,
},
["Medianoche infinita"] = {
466256,
},
["[DNT] Stratholme Clue Active"] = {
458808,
},
["[DNT] Stratholme Clue Failed"] = {
458809,
},
["Calor sofocante"] = {
458841,
460865,
1269957,
},
["Calor virulento"] = {
458842,
},
["Calor fundido"] = {
458843,
},
["Josh's General Phase and Zone Aura Update"] = {
458888,
},
["Bomba de arena"] = {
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
["Reguladores de potencia"] = {
459165,
464743,
},
["Desaparición de escudero"] = {
459173,
},
["Tuercas anilladas con cabezal"] = {
459197,
},
["Aparato de tarea de prensa flexible en tándem"] = {
459198,
462467,
},
["Pestillo de sistema de campo completo"] = {
459200,
},
["Realidades transitorias"] = {
459280,
},
["Activar sujetadores antimanipulación auxiliares"] = {
459293,
},
["Especialización en defensa"] = {
459312,
},
["[DNT] Edu Copperbolt - Give Sonar"] = {
459340,
},
["Murciélago colgante"] = {
459360,
},
["Arena estrepitosa"] = {
459467,
459481,
},
["[DNT] Summon Sandworm"] = {
459487,
},
["Ganchos de guadaña cortantes autosuficientes"] = {
459498,
},
["Duración de Cortar alas"] = {
459584,
},
["Cortefusta"] = {
459591,
459592,
},
["Resolución del errante"] = {
459610,
},
["Victoria astral"] = {
459611,
},
["Victoria astral perfecta"] = {
459612,
461355,
},
["Dedicación"] = {
459614,
459615,
463000,
1237976,
},
["Ritmo de la guerra"] = {
459616,
},
["Legado de valor"] = {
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
["Nadando"] = {
459692,
},
["Habilidad racial de sacerdote"] = {
459695,
},
["Rumsey tibio con crema"] = {
459736,
461323,
},
["Invocar a Heliath"] = {
460001,
},
["Grito espectral"] = {
460084,
460086,
},
["Belicista"] = {
460087,
},
["Combo mortal"] = {
460119,
460122,
460123,
},
["Bola de demolición"] = {
460143,
460145,
460152,
460160,
460170,
460199,
},
["Repulsión de Torbellino"] = {
460144,
},
["Determinación de defensor"] = {
460171,
460200,
462230,
},
["Sacrificio Sombra Jurada - Entregar nota"] = {
460195,
},
["Valor de bloqueo 17"] = {
460229,
},
["Tormenta espiritual"] = {
460248,
460254,
},
["Luz fulgurante"] = {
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
["Devastación del destructor"] = {
461761,
462160,
462222,
462224,
462225,
462226,
},
["Nova abisal"] = {
460401,
},
["Patada de querosén"] = {
460403,
463168,
},
["Llamas de vileza"] = {
460406,
},
["Rebanacaos"] = {
460585,
460591,
461383,
461384,
461396,
},
["Explosión de hongos"] = {
460557,
460560,
},
["(DNT) Despawn Animation"] = {
460567,
},
["Invocar hongo aterrador"] = {
460577,
},
["Semilla aterradora"] = {
460607,
},
["Invocar azotador aterrador"] = {
460612,
460676,
},
["(DNT) Pyranis Add Fog Stealth"] = {
460631,
},
["[DNT] Pyranis Fog"] = {
460654,
},
["Látigo de espinas"] = {
1263260,
},
["Retoño envenenado"] = {
460664,
},
["Invocar semilla aterradora"] = {
460666,
},
["Ira del cuidador"] = {
460703,
},
["Furia de Mannoroth"] = {
460764,
},
["Desde las cenizas"] = {
460842,
},
["Fuego llameante"] = {
460845,
},
["En llamas"] = {
460846,
460912,
},
["(DNT) Create Magma Pool"] = {
460851,
},
["Reflejar magia"] = {
460856,
},
["Piedra aplastante"] = {
460866,
461345,
},
["Día del juicio final"] = {
460885,
463903,
463911,
},
["Temblor armónico"] = {
460887,
462560,
462563,
},
["Crear llama"] = {
460893,
},
["Corazón de carbón"] = {
460895,
},
["Corazón de ceniza"] = {
460898,
462685,
},
["Corriente gélida"] = {
460899,
465108,
},
["Poderío de Ventormenta"] = {
460939,
460940,
},
["Dispersión de fuego"] = {
460975,
461027,
461028,
461035,
461038,
461046,
461055,
},
["[DNT] Calyx - Complete Quest"] = {
460989,
},
["Grilletes humeantes"] = {
461019,
},
["Grito hendiente"] = {
461043,
},
["(DNT) Check for dead Protectors"] = {
461061,
461069,
461075,
},
["Mano de la Injusticia"] = {
461165,
},
["Sangre caliente"] = {
461196,
},
["¡Erupción!"] = {
461197,
},
[" [DNT] Arcane Barrage"] = {
461239,
},
["Regreso de Magmadar"] = {
461268,
461270,
},
["Tratado sobre los consagrados"] = {
461290,
},
["Tratado sobre los devotos"] = {
461309,
},
["Égida humeante"] = {
461302,
461303,
},
["Juramento de protección"] = {
461313,
},
["Chaos Chopper"] = {
461402,
},
["[DNT] Give Rune"] = {
461407,
},
["Enfilado"] = {
461470,
},
["Aumentar sanación 76"] = {
461569,
},
["500 p. de salud"] = {
461571,
},
["[DNT] Idol of the Huntress Dummy"] = {
461643,
},
["Fragmentos de los Dioses"] = {
461698,
},
["Profanación"] = {
1277364,
1277367,
1277417,
1277418,
1277430,
1277431,
},
["De las Tierras de Fuego"] = {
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
["Aumentar sanación 112"] = {
461951,
},
["Aumentar daño de las Sombras 75"] = {
461956,
},
["(DNT) Hellscream Change Color"] = {
462050,
},
["(DNT) Summon Thorn Stalker"] = {
462059,
},
["Leotardos de dragontina azul filosa"] = {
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
["Iniciar misión"] = {
462594,
1306420,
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
["Matanza de elementales 75"] = {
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
["Capa de las Sombras"] = {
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
["Táctico"] = {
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
["Restablecer salud máxima"] = {
465191,
},
["(DNT) Core Hound Summon Stalker"] = {
465273,
},
["(DNT) Dual Spec"] = {
465546,
},
["Crear accesorios de campamento"] = {
465626,
},
["Clean Up Quel'Serrar Era to SoD [DNT]"] = {
465693,
},
["Test Summon Boss Creature"] = {
465779,
},
["Desvanecimiento de supervivencia de Cuna del Invierno"] = {
465841,
},
["Crear accesorios de campamento: alfombra de piel"] = {
465944,
},
["Crear accesorios de campamento: hoguera pequeña"] = {
465945,
},
["Crear accesorios de campamento: expositor de carne"] = {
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
["Infiltración"] = {
466061,
},
["¡Te vieron!"] = {
466062,
},
["Prueba bronce"] = {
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
["Prueba roja"] = {
466261,
},
["Prueba azul"] = {
466277,
},
["(DNT) Experimental AoE - Spell School Check"] = {
466307,
},
["(DNT) Experimental Boss Buff - Strength"] = {
466312,
},
["Prueba verde"] = {
466416,
},
["Charco tóxico"] = {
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
["Convalecencia"] = {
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
["Esencia roja"] = {
467012,
},
["Esencia azul"] = {
467013,
},
["Esencia verde"] = {
467015,
},
["Bendición de Bethekk"] = {
467042,
467049,
},
["Esencia negra"] = {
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
["Poder astral"] = {
467088,
},
["S03 - Item - T2 - Druid - Balance 6P Bonus"] = {
467090,
},
["Bendición de Hir'eek"] = {
467101,
},
["Bendición de Shirvallah"] = {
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
["Apuntacorazones"] = {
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
["Bendición de Shadra"] = {
467259,
467269,
},
["[DNT] Elsewhen Torch Control - Periodic"] = {
467264,
},
["Invocar ensalmador de tormentas"] = {
467265,
467266,
467267,
467268,
},
["Tempestad"] = {
467457,
},
["Invocar engendro de Shadra"] = {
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
["Golpes astutos"] = {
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
["Vuelo Rojo"] = {
467362,
},
["Vuelo Verde"] = {
467363,
},
["Invocaciones de tempestad"] = {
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
["Descartar mascota al instante"] = {
467480,
},
["[DNT] Tempest Tracking"] = {
467488,
},
["Fuego salvaje"] = {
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
["Salvación"] = {
467543,
},
["S03 - Item - T2 - Priest - Healer 4P Bonus"] = {
467544,
},
["Repulsión de temblor"] = {
467545,
},
["Hybrid Healing/Spell Dam 75/25"] = {
467549,
},
["Hybrid Healing/Spell Dam 44/15"] = {
467550,
},
["La tormenta"] = {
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
["¡Para!"] = {
467732,
},
["S03 - Item - T2 - Rogue - Damage 4P Bonus"] = {
467737,
},
["S03 - Item - T2 - Rogue - Damage 6P Bonus"] = {
467739,
},
["Activador de Bendición primigenia"] = {
467743,
},
["S03 - Item - T2 - Rogue - Tank 2P Bonus"] = {
467746,
},
["¡Basta!"] = {
467747,
},
["¡Ve!"] = {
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
["Sanación/daño de hechizos híbrido 15/5"] = {
467830,
},
["Alabarda de golpeo"] = {
467835,
},
["S03 - Item - T2 - Shaman - Elemental 6P Bonus"] = {
467863,
},
["Reinicio periódico de misión"] = {
467873,
},
["S03 - Item - T2 - Shaman - Enhancement 2P Bonus"] = {
467877,
},
["S03 - Item - T2 - Shaman - Enhancement 4P Bonus"] = {
467879,
},
["Furia de tormenta"] = {
467880,
},
["S03 - Item - T2 - Shaman - Enhancement 6P Bonus"] = {
467882,
},
["¡Ve a buscarlo!"] = {
467883,
467884,
467885,
},
["S03 - Item - T2 - Shaman - Tank 2P Bonus"] = {
467889,
},
["Piedra mágica - Visualización"] = {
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
["Emoción de la batalla"] = {
468066,
469260,
},
["S03 - Item - T2 - Warrior - Protection 4P Bonus"] = {
468067,
},
["S03 - Item - T2 - Warrior - Protection 6P Bonus"] = {
468069,
},
["Represalia"] = {
468071,
},
["S03 - Item - T2 - Warrior - Damage 2P Bonus"] = {
468072,
},
["Matanza de bestias 99"] = {
468165,
},
["Matanza de dragones 60"] = {
468166,
},
["Matanza de demonios 141"] = {
468175,
},
["Golpeado"] = {
468181,
},
["Efecto de frenesí"] = {
468183,
},
["¡Rueda!"] = {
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
["Valxx Crepiplum - Recibir pergamino de reparación espacial menor"] = {
468240,
},
["Hojas gemelas de los hakkari"] = {
468255,
468256,
},
["Daño de mascota aumentado +2%"] = {
468269,
},
["Daño de mascota aumentado +1%"] = {
468271,
},
["Probabilidad de golpe sagrado aumentada 3"] = {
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
["Caricia de animista"] = {
468312,
},
["Equilibrio de animista"] = {
468316,
},
["Furia de animista"] = {
468320,
},
["Rugido de animista"] = {
468322,
},
["Sello de sincretista"] = {
468327,
},
["Sigilo de sincretista"] = {
468329,
},
["Blasón de sincretista"] = {
468331,
},
["Emblema de sincretista"] = {
468336,
},
["Maldición profética"] = {
468343,
},
["Abrazo de la muerte"] = {
468345,
},
["Avance de la muerte"] = {
468348,
},
["Abrazo de Vodouisant"] = {
468350,
},
["Sudario de Vodouisant"] = {
468352,
},
["Encanto de Vodouisant"] = {
468358,
},
["Vigilancia de Vodouisant"] = {
468361,
},
["Maldición hudú"] = {
468367,
},
["Presencia de valor"] = {
468375,
},
["Presencia de vista"] = {
468379,
},
["Invocar vasija de renacer"] = {
468381,
},
["Furia del halcón"] = {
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
["S03 - Objeto - ZG - Sacerdote - Bonificación de Disciplina 5P"] = {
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
["Desmantelar el simulacro"] = {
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
["Iniciar La guadaña agotada"] = {
468643,
},
["Lanzadardos silítido"] = {
468667,
},
["Hybrid Healing/Spell Dam 128/43"] = {
468688,
},
["Xirath - Dar suministros sospechosos"] = {
468707,
},
["Gla'sir Hybrid Healing/Spell Dam 144/77"] = {
468714,
},
["Objetivo de lazo"] = {
468733,
},
["Poder de Hakkar"] = {
468746,
},
["Especialización de sanación"] = {
468758,
},
["Especialización de meditación"] = {
468762,
},
["Hybrid Healing/Spell Dam 55/19"] = {
468764,
},
["Recuerdo de Gri'lek"] = {
468774,
},
["Recuerdo de Hazza'rah"] = {
468775,
},
["Recuerdo de Renataki"] = {
468776,
},
["Recuerdo de Wushoolay"] = {
468777,
},
["Invocación de héroe gurubashi"] = {
468778,
},
["Tormenta inminente"] = {
468781,
},
["Tim's Test Aoe Spell"] = {
468783,
},
["Aumentar daño de las Sombras y daño Arcano 34"] = {
468785,
},
["Magulladura salvaje"] = {
468823,
},
["Crear alma de travesuras"] = {
468850,
},
["Crear alma del Vacío"] = {
468851,
},
["Crear alma de encantamiento"] = {
468852,
},
["Crear alma de devoración"] = {
468854,
},
["Xirath - Misión de progreso"] = {
468919,
},
["Cortavientos"] = {
468971,
},
["Atado"] = {
468999,
},
["<DNT> Senna's Test Spell"] = {
469005,
},
["Invocar abisario abandonado"] = {
469009,
},
["Ira de Soberanía"] = {
469025,
},
["(DNT) Cosmetic Chains - Bear"] = {
469047,
},
["Invocar a Ursold"] = {
469049,
469266,
},
["Invocar can manáfago"] = {
469053,
},
["Creación de portal vil"] = {
469075,
},
["Iniciar Sangre corrupta"] = {
469077,
},
["Invocar a Rugín"] = {
469106,
},
["Invocar a Anna Tenna"] = {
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
["Peregrino"] = {
471487,
},
["Golpes rápidos"] = {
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
["Portal al viejo Andorhal"] = {
469162,
469593,
471150,
},
["¡Eres un necrófago!"] = {
469166,
},
["Desapercibido"] = {
469182,
},
["Hybrid Healing/Spell Dam 42/22"] = {
469223,
},
["Vigorización vil"] = {
469230,
},
["Protección helada"] = {
469239,
},
["Goblificado"] = {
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
["Detectar invisibilidad superior"] = {
469668,
},
["Combate contra Azgaloth"] = {
469670,
},
["Llamar a Aeonas"] = {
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
["Tótem de tormentas embravecidas"] = {
470082,
},
["Saciado"] = {
470085,
},
["Loa Summon"] = {
470101,
},
["Tótem de tormenta y fuego"] = {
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
["Tótem de corrientes conductoras"] = {
470272,
},
["Tratado sobre cólera"] = {
470271,
},
["Égida demoníaca"] = {
1235316,
},
["[DNT] Effect"] = {
470338,
470455,
},
["Daño con hechizos aumentado"] = {
470361,
},
["Aumentar poder de sanación"] = {
470367,
},
["Sombra saltarina"] = {
1223456,
},
["[DNT] Dummy Aura Warrior"] = {
470500,
},
["Golpe del abismo"] = {
470535,
1222207,
},
["Visual de teletransporte de mayordomo"] = {
470665,
},
["Completar misión"] = {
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
["Romper fijación de objetivo"] = {
472674,
},
["Retirada de escarabajo tesoro"] = {
472686,
},
["¡Escape!"] = {
472692,
},
["Fanfarria de retirada"] = {
472709,
},
["Escarabajo tesoro - Aparición"] = {
472717,
},
["[DNT] Teleport to BWL GY"] = {
472900,
},
["Cuerno del Alba"] = {
473387,
},
["Poderío de Roca Negra"] = {
473441,
},
["Aguardiente purificada"] = {
473469,
},
["Sueños de Zandalar"] = {
473476,
},
["Lazo"] = {
473568,
473570,
},
["Entrenamiento de combate"] = {
473698,
},
["Invocar Tanque de batalla qiraji verde claro"] = {
473848,
473853,
473855,
},
["Deceso dorado"] = {
473849,
},
["Invocar Tanque de batalla qiraji azul oscuro"] = {
473858,
473859,
473860,
},
["Invocar Tanque de batalla qiraji azul claro"] = {
473869,
473870,
473871,
},
["Invocar Tanque de batalla qiraji naranja"] = {
473874,
473875,
473877,
},
["Invocar Tanque de batalla qiraji crepuscular"] = {
473882,
473886,
473887,
},
["Pensamientos apabullantes"] = {
474146,
},
["Profetas qiraji"] = {
474210,
},
["Aggro"] = {
474220,
},
["Selección de poderes aleatorios"] = {
474500,
},
["Objetivo de Guardián Anubisath"] = {
474553,
},
["Trueno"] = {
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
["Génesis"] = {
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
["Aura de muerte"] = {
1213172,
},
["S03 - Item - TAQ - Druid - Feral 4P Bonus"] = {
1213174,
},
["Garras y dientes"] = {
1213176,
1213177,
},
["S03 - Item - TAQ - Druid - Guardian 2P Bonus"] = {
1213188,
},
["Furia animal"] = {
1213190,
},
["S03 - Item - TAQ - Druid - Guardian 4P Bonus"] = {
1213196,
},
["S03 - Item - RAQ - Druid - Feral 3P Bonus"] = {
1213201,
},
["Togas del Guardia de batalla"] = {
1213240,
},
["S03 - Item - TAQ - Hunter - Ranged 4P Bonus"] = {
1213246,
},
["Maldición de desesperación"] = {
1213254,
1213255,
},
["Maldición de descomposición"] = {
1213257,
},
["Maldición de locura"] = {
1213260,
1213261,
1213263,
},
["Pericia aumentada 1"] = {
1213288,
},
["Pericia aumentada 2"] = {
1213289,
1234042,
1234807,
},
["Pericia aumentada 3"] = {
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
["Golpe de antaño"] = {
1213381,
},
["Disparo de antaño"] = {
1213393,
},
["S03 - Item - TAQ - Paladin - Retribution 2P Bonus"] = {
1213397,
},
["Hechizo de antaño"] = {
1214225,
1214239,
1214244,
1214245,
},
["Sanación de antaño"] = {
1214220,
},
["S03 - Item - TAQ - Paladin - Retribution 4P Bonus"] = {
1213406,
},
["Pericia de antaño"] = {
1214218,
},
["S03 - Item - TAQ - Paladin - Protection 2P Bonus"] = {
1213410,
},
["S03 - Item - TAQ - Paladin - Protection 4P Bonus"] = {
1213413,
},
["Protección de rectitud"] = {
1213461,
},
["S03 - Item - RAQ - Paladin - Retribution 3P Bonus"] = {
1213467,
},
["Estadísticas de vida"] = {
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
["Columna de luz"] = {
1213725,
},
["S03 - Item - TAQ - Rogue - Tank 2P Bonus"] = {
1213754,
},
["S03 - Item - TAQ - Rogue - Tank 4P Bonus"] = {
1213759,
},
["Barrera de sangre"] = {
1213761,
1213762,
},
["S03 - Item - RAQ - Rogue - Damage 3P Bonus"] = {
1213763,
},
["S03 - Item - TAQ - Shaman - Restoration 2P Bonus"] = {
1213810,
},
["Aumento del daño de hechizo 10"] = {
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
["Refuerzo tormentoso"] = {
1213934,
},
["S03 - Item - TAQ - Shaman - Tank 4P Bonus"] = {
1213937,
},
["Líder de manada"] = {
1213939,
},
["S03 - Item - RAQ - Shaman - Elemental 3P Bonus"] = {
1213957,
},
["Recargando"] = {
1213968,
},
["Desolación"] = {
1214037,
},
["Emanaciones cáusticas"] = {
1214050,
},
["Saeta cáustica"] = {
1214055,
},
["Aura implacable"] = {
1214070,
},
["S03 - Item - TAQ - Warlock - Damage 2P Bonus"] = {
1214085,
},
["S03 - Item - TAQ - Warlock - Damage 4P Bonus"] = {
1214087,
},
["Infernalista"] = {
1214088,
},
["S03 - Item - TAQ - Warlock - Tank 2P Bonus"] = {
1214091,
},
["S03 - Item - TAQ - Warlock - Tank 4P Bonus"] = {
1214095,
},
["Relámpagos divergentes"] = {
1214136,
},
["S03 - Item - RAQ - Warlock - Tank 3P Bonus"] = {
1214151,
},
["Propagación de dolor"] = {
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
["Oscuridad agobiante"] = {
1216932,
1220972,
1220976,
},
["S03 - Item - TAQ - Warrior - Damage 4P Bonus"] = {
1214163,
},
["S03 - Item - RAQ - Warrior - Tank 3P Bonus"] = {
1214165,
},
["Sanguinario"] = {
1214166,
},
["Veneno oculto II"] = {
1214168,
},
["Hybrid Healing/Spell Dam 189/63"] = {
1214204,
},
["Tótem de Vida"] = {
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
["Protección espiritual"] = {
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
["Daño con arma 02"] = {
1214917,
},
["Daño con arma 01"] = {
1214918,
},
["Aumentar daño Sagrado 59"] = {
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
["Piromancia de antaño"] = {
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
["Compartir salud"] = {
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
["Debilidad a la Escarcha de Viscidus"] = {
1215736,
},
["Invocar tentáculo de gancho"] = {
1215739,
},
["Entra a Hyjal"] = {
1215866,
1215978,
},
["Sal de Hyjal"] = {
1215867,
1215980,
},
["Esencia demoníaca capturada"] = {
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
["Luz de antorcha orientadora"] = {
1216928,
1217185,
1223311,
1223997,
},
["Hybrid Healing/Spell Dam 44/24"] = {
1216971,
},
["A la luz"] = {
1216982,
},
["(DNT) Ignore Fog of War"] = {
1217085,
},
["[DNT] Satyrweed Tincture Quest Dummy"] = {
1217127,
},
["Invocar Tanque de batalla qiraji amarillo impecable"] = {
1217142,
1217143,
1217144,
},
["Invocar Tanque de batalla qiraji verde impecable"] = {
1217146,
1217147,
1217148,
},
["Invocar Tanque de batalla qiraji azul impecable"] = {
1217150,
1217151,
1217152,
},
["Invocar Tanque de batalla qiraji rojo impecable"] = {
1217154,
1217155,
1217156,
},
["Invocar a aliado Fauces de Madera"] = {
1217161,
1217164,
},
["Desaparición de aliados"] = {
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
["Visual de Saturación vil"] = {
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
["Llamarada incontenible"] = {
1217715,
},
["Luz de antorcha abrasadora"] = {
1217724,
},
["(DNT) Spawn Brilliant Torch"] = {
1217733,
},
["Piel chamuscada"] = {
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
["Excomunión"] = {
1217927,
},
["Portal a Forjaz"] = {
1217948,
},
["Portal a Darnassus"] = {
1217949,
},
["Portal a Entrañas"] = {
1217950,
1330429,
},
["Portal a Orgrimmar"] = {
1217951,
1330430,
},
["Semblante espantoso"] = {
1217952,
},
["Esperanza efímera"] = {
1217959,
},
["(DNT) Remove Fading Hope"] = {
1217962,
},
["Inhumar"] = {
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
["Dominio ilimitado"] = {
1218089,
},
["Quietud"] = {
1218092,
},
["Golpes de lo siniestro"] = {
1218154,
},
["(DNT) Bonus Bar Test"] = {
1218184,
},
["Infestación abominable"] = {
1218198,
},
["(DNT) Summon Egg"] = {
1218209,
},
["(DNT) Force Cast Egg Summon"] = {
1218210,
},
["Hilanderos subyugados"] = {
1218216,
1218988,
},
["Autoridad de los Páramos Congelados"] = {
1218232,
1218271,
1218275,
1218276,
1218283,
1224428,
},
["Bloqueando y cargando"] = {
1218285,
},
["Durability Repair (PT)"] = {
1218309,
},
["Helar"] = {
1218352,
},
["Conjurar conducto ardiente"] = {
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
["Puntería crítica"] = {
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
["Revolucionado"] = {
1218695,
},
["S03 - Item - Naxxramas - Mage - Arcane 6P Bonus"] = {
1218697,
},
["S03 - Item - Naxxramas - Mage - Damage 4P Bonus"] = {
1218700,
1219483,
},
["Evocador"] = {
1218701,
},
["S03 - Item - Naxxramas - Mage - Damage 2P Bonus"] = {
1218993,
},
["S03 - Item - Naxxramas - Mage - Damage 6P Bonus"] = {
1218995,
1219486,
},
["S03 - Item - Naxxramas - Paladin - Holy 2P Bonus"] = {
1219010,
},
["Oscuridad espeluznante"] = {
1219020,
1264366,
},
["Salto hilador"] = {
1219021,
1219038,
},
["Pulverizar cadáver"] = {
1219057,
},
["Órdenes de marcha"] = {
1219058,
1219060,
1219108,
},
["S03 - Item - Naxxramas - Paladin - Holy 4P Bonus"] = {
1219059,
},
["Pulverizado"] = {
1219066,
},
["¡Órdenes acatadas!"] = {
1219072,
},
["Decreto de Kharon"] = {
1219073,
},
["¡En marcha!"] = {
1219085,
},
["Estrangular"] = {
1219090,
},
["Agarre letal"] = {
1219093,
1219110,
1219111,
},
["S03 - Item - Naxxramas - Paladin - Holy 6P Bonus"] = {
1219098,
},
["Contagio fúngico"] = {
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
["Esporas fortalecedoras"] = {
1219150,
},
["Asolar"] = {
1219176,
1219178,
1231281,
},
["S03 - Item - Naxxramas - Paladin - Retribution 2P Bonus"] = {
1219189,
},
["Alma del abisal"] = {
1220060,
1220061,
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
["Ojo de la mente"] = {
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
["Alimentación a base de dolor"] = {
1219261,
},
["Priest Racial Ability RAQ"] = {
1219274,
},
["S03 - Item - Naxxramas - Rogue - Damage 4P Bonus"] = {
1219286,
},
["La emoción"] = {
1219288,
},
["S03 - Item - Naxxramas - Rogue - Damage 6P Bonus"] = {
1219293,
},
["(DNT) Sapphiron Ice Floor"] = {
1219325,
},
["Suelo congelado"] = {
1219338,
},
["Fantasma desconocido"] = {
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
1219414,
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
["Invocar a Halanox"] = {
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
["Anulación de desaparición de aliados"] = {
1219623,
},
["Resbalar"] = {
1219682,
},
["Estrellamiento glacial"] = {
1219728,
1219729,
1219732,
},
["Alma del táctico"] = {
1219956,
1219957,
},
["Alma del veterano de guerra"] = {
1219958,
1219959,
},
["Alma del augur de batalla"] = {
1219960,
1219961,
},
["Alma del buscasangre"] = {
1219962,
1219963,
},
["Alma del titán"] = {
1219964,
1219965,
},
["Alma del destructor"] = {
1219966,
1219967,
},
["Alma del lazomortal"] = {
1219968,
1219969,
},
["Alma del sanguinista"] = {
1219970,
1219971,
},
["Alma del bloqueador prístino"] = {
1219972,
1219973,
1220180,
1220181,
},
["Alma del salvaje"] = {
1219974,
1219975,
},
["Alma de animosidad"] = {
1219976,
1219977,
},
["Alma del deflector"] = {
1219978,
1219979,
},
["Alma de revancha"] = {
1219980,
1219981,
},
["Alma del incesante"] = {
1219982,
1219983,
},
["Alma del portatruenos"] = {
1219984,
1219985,
},
["Alma del centinela"] = {
1219986,
1219987,
},
["[DNT] Torch Bearer Tracker"] = {
1219761,
},
["Alma del zurdo"] = {
1219988,
1219989,
},
["Alma del gladiador"] = {
1219990,
1219991,
},
["Alma de la réplica"] = {
1219992,
1219993,
},
["Alma del evasivo"] = {
1219994,
1219995,
},
["Alma del toxicólogo"] = {
1219996,
1219997,
},
["Alma del verdugo"] = {
1219998,
1219999,
},
["Alma del oportunista"] = {
1220000,
1220001,
},
["Alma del carnicero"] = {
1220002,
1220003,
},
["Alma del fantasma"] = {
1220004,
1220005,
},
["Alma del ladronzuelo"] = {
1220006,
1220007,
},
["Alma del amante de la adrenalina"] = {
1220008,
1220009,
},
["Alma del experto en puyazos"] = {
1220010,
1220011,
},
["Alma del acechador"] = {
1220012,
1220013,
},
["Alma del eficiente"] = {
1220014,
1220015,
},
["Alma del malabarista de cuchillos"] = {
1220016,
1220017,
},
["Alma del maestro de las sombras"] = {
1220018,
1220019,
},
["Alma del equilibrista"] = {
1220020,
1220021,
},
["Alma del camorrista fogueado"] = {
1220022,
1220024,
},
["Alma del cinturón negro"] = {
1220023,
1220025,
},
["Alma del esgrimista"] = {
1220026,
1220027,
},
["Alma del espadachín"] = {
1220028,
1220029,
},
["Alma del sanguinario"] = {
1220030,
1220031,
},
["Alma del transfusionista"] = {
1220032,
1220033,
},
["Alma del refinamiento"] = {
1220034,
1220036,
1220108,
1220109,
1220198,
1220199,
1220264,
1220265,
},
["Alma del exterminador"] = {
1220035,
1220037,
},
["Alma del putrefaccionista"] = {
1220038,
1220039,
},
["Alma del malévolo"] = {
1220040,
1220041,
},
["Alma del sombramante"] = {
1220042,
1220043,
},
["Alma del heraldo del caos"] = {
1220044,
1220045,
},
["Alma del incendiario"] = {
1220046,
1220047,
},
["Alma del pastor infernal"] = {
1220048,
1220049,
},
["Alma del señor demoníaco"] = {
1220050,
1220051,
},
["Alma del exorcista demoníaco"] = {
1220052,
1220053,
},
["Alma del adolorido"] = {
1220054,
1220055,
},
["Alma del ánima flamígera"] = {
1220056,
1220057,
},
["Alma del devoracarnes"] = {
1220058,
1220059,
},
["Alma del natovacío"] = {
1220062,
1220063,
},
["Alma de la hoja umbría"] = {
1220064,
1220065,
},
["Alma del ritualista"] = {
1220066,
1220067,
},
["Alma del propagador de dolor"] = {
1220068,
1220069,
},
["Alma del líder del engaño"] = {
1220070,
1220071,
},
["Alma del buscapresas"] = {
1220072,
1220073,
},
["Alma del tirador certero"] = {
1220074,
1220075,
},
["Alma del asaltante agresivo"] = {
1220076,
1220077,
},
["Alma del alternador"] = {
1220078,
1220079,
},
["Alma del toxinólogo"] = {
1220080,
1220081,
},
["Alma del cazarrecompensas"] = {
1220082,
1220083,
},
["Alma del as del gatillo"] = {
1220084,
1220085,
},
["Alma del protector de bestias"] = {
1220086,
1220087,
},
["Alma del maestro de canes"] = {
1220088,
1220089,
},
["Alma del domador alfa"] = {
1220090,
1220091,
},
["Alma del montero"] = {
1220092,
1220093,
},
["Alma del retaliador"] = {
1220094,
1220095,
},
["Alma del azotador letal"] = {
1220098,
1220099,
},
["Alma del cinético"] = {
1220100,
1220101,
},
["Alma del estratega"] = {
1220102,
1220103,
},
["Alma del golpeador mortal"] = {
1220104,
1220105,
},
["Alma del sanador súbito"] = {
1220106,
1220107,
},
["Alma del oficiante"] = {
1220110,
1220111,
},
["Alma del fiel"] = {
1220112,
1220113,
},
["Alma de serendipia"] = {
1220114,
1220115,
},
["Alma del resonante"] = {
1220116,
1220117,
},
["Alma del devoto"] = {
1220118,
1220119,
},
["Alma del arzobispo"] = {
1220120,
1220121,
},
["Alma del penitente"] = {
1220122,
1220123,
},
["Alma del guardián del alma"] = {
1220124,
1220125,
},
["Alma del errante crepuscular"] = {
1220126,
1220127,
},
["Alma del rompementes"] = {
1220128,
1220129,
},
["Alma del mortífero"] = {
1220130,
1220131,
},
["Alma de la fuente espiritual"] = {
1220132,
1220133,
},
["Alma del zelote"] = {
1220134,
1220135,
},
["Alma del profanador implacable"] = {
1220136,
1220137,
},
["Alma del desdeñoso"] = {
1220138,
1220139,
},
["Alma del pesteador"] = {
1220140,
1220141,
},
["Alma del reverberante"] = {
1220142,
1220143,
},
["Alma del cronosanador"] = {
1220144,
1220145,
},
["Alma del anhelo temporal"] = {
1220146,
1220147,
},
["Alma del precognoscente"] = {
1220148,
1220149,
},
["Alma del arcanista"] = {
1220150,
1220151,
},
["Alma del cuidador eterno"] = {
1220152,
1220153,
},
["Alma del conjurante"] = {
1220154,
1220155,
},
["Alma del resguardador"] = {
1220156,
1220157,
},
["Alma del abrazo invernal"] = {
1220158,
1220159,
},
["Alma del criomante"] = {
1220160,
1220161,
},
["Alma del evocador"] = {
1220162,
1220163,
},
["Alma del elementalista"] = {
1220164,
1220165,
},
["Alma del armero mágico"] = {
1220166,
1220167,
},
["Alma del reavivador"] = {
1220168,
1220169,
},
["Alma de la convergencia ardiente"] = {
1220170,
1220171,
},
["Alma de la llamarada perpetua"] = {
1220172,
1220173,
},
["Alma del pirómano"] = {
1220174,
1220175,
},
["Alma del encendedor"] = {
1220176,
1220177,
},
["Alma de la antorcha"] = {
1220178,
1220179,
},
["Alma del guardián de luz"] = {
1220182,
1220183,
},
["Alma del defensor radiante"] = {
1220184,
1220185,
},
["Alma del portaescudos"] = {
1220186,
1220187,
},
["Alma del bastión"] = {
1220188,
1220189,
},
["Alma del expiador"] = {
1220190,
1220191,
},
["Alma del acorazado"] = {
1220192,
1220193,
},
["Alma del guardián"] = {
1220194,
1220195,
},
["Alma del pacificador"] = {
1220196,
1220197,
},
["Alma del ejemplar"] = {
1220200,
1220201,
},
["Alma del inquisidor"] = {
1220202,
1220203,
},
["Alma de soberanía"] = {
1220204,
1220205,
},
["Alma del investido"] = {
1220206,
1220207,
},
["Alma del vindicador"] = {
1220208,
1220209,
},
["Alma del altruista"] = {
1220210,
1220211,
},
["Alma del árbitro"] = {
1220212,
1220213,
},
["Alma del portador de sellos"] = {
1220214,
1220215,
},
["Alma del justicar"] = {
1220216,
1220217,
},
["Alma del juez"] = {
1220218,
1220219,
},
["Alma del ascendiente"] = {
1220220,
1220221,
},
["Alma del desquite"] = {
1220222,
1220223,
},
["Alma del excomulgador"] = {
1220224,
1220225,
},
["Alma del iluminado"] = {
1220226,
1220227,
},
["Alma del exilio"] = {
1220228,
1220229,
},
["Alma del templario"] = {
1220230,
1220231,
},
["Alma del viajero del viento"] = {
1220232,
1220233,
},
["Alma del amo del escudo"] = {
1220234,
1220235,
},
["Alma del protector totémico"] = {
1220236,
1220237,
},
["Alma del aplacachoques"] = {
1220238,
1220239,
},
["Alma del baluarte espiritual"] = {
1220240,
1220241,
},
["Alma del empuñavorágine"] = {
1220242,
1220243,
},
["Alma del zancalavas"] = {
1220244,
1220245,
},
["Alma del alfa verdadero"] = {
1220246,
1220247,
},
["Alma del guardián de tótems"] = {
1220248,
1220249,
},
["Alma de los ancestros"] = {
1220250,
1220251,
},
["Alma del tejespíritus"] = {
1220252,
1220253,
},
["Alma del zancaaguas"] = {
1220254,
1220255,
},
["Alma del velatormentas"] = {
1220256,
1220257,
},
["Alma del vidente elemental"] = {
1220258,
1220259,
},
["Alma del vitalista"] = {
1220260,
1220261,
},
["Alma del sanador espiritual"] = {
1220262,
1220263,
},
["Alma del jefe"] = {
1220266,
1220267,
},
["Alma de carga furiosa"] = {
1220268,
1220269,
},
["Alma del rompetormentas"] = {
1220270,
1220271,
},
["Alma de la tempestad"] = {
1220272,
1220273,
},
["Alma del destructor sísmico"] = {
1220274,
1220275,
},
["Alma del clamallamas"] = {
1220276,
1220277,
},
["Alma del volcán"] = {
1220278,
1220280,
},
["Alma de la llama furibunda"] = {
1220279,
1220281,
},
["Alma del maestro elemental"] = {
1220282,
1220283,
},
["Alma del tribal"] = {
1220284,
1220285,
},
["Alma del guía espiritual"] = {
1220286,
1220287,
},
["Alma del ancestro"] = {
1220288,
1220289,
},
["Alma de los elementos"] = {
1220291,
1220292,
},
["Alma del sabio de lava"] = {
1220293,
1220294,
},
["Alma del guardián ancestral"] = {
1220295,
1220296,
},
["Alma del corrupto"] = {
1220297,
1220298,
},
["Alma de pata suave"] = {
1220299,
1220300,
},
["Alma del feroz"] = {
1220301,
1220302,
},
["Alma del cambiaformas"] = {
1220303,
1220304,
},
["Alma del territorial"] = {
1220305,
1220306,
},
["Alma de la bestia"] = {
1220307,
1220308,
},
["Alma del lacerador"] = {
1220310,
1220311,
},
["Alma del furioso"] = {
1220312,
1220313,
},
["Alma del destrozador"] = {
1220314,
1220315,
},
["Alma del estimulador"] = {
1220316,
1220317,
},
["Alma de la fuente de nutrición"] = {
1220318,
1220319,
},
["Alma del sosiego"] = {
1220320,
1220321,
},
["Alma del caminasueños"] = {
1220322,
1220323,
},
["Alma del cuidador de arboleda"] = {
1220324,
1220325,
},
["Alma del sabio emplumado"] = {
1220326,
1220327,
},
["Alma del vidente benevolente"] = {
1220328,
1220329,
},
["Alma del tejevidas"] = {
1220330,
1220331,
},
["Alma del iluminador"] = {
1220332,
1220333,
},
["Alma de instintos depredadores"] = {
1220334,
1220335,
},
["Alma del destripador"] = {
1220336,
1220337,
},
["Alma de la zarpa"] = {
1220338,
1220339,
},
["Alma de la manada imponente"] = {
1220340,
1220341,
},
["Alma del barbárico"] = {
1220342,
1220343,
},
["Alma del frenético"] = {
1220344,
1220345,
},
["Alma del desangrador"] = {
1220346,
1220347,
},
["Alma del guardián de espinas"] = {
1220348,
1220349,
},
["Alma del lunático"] = {
1220350,
1220351,
},
["Alma del llamaestrellas"] = {
1220352,
1233551,
},
["Alma de la noche"] = {
1220354,
1220355,
},
["Alma de los protectores"] = {
1220356,
1220357,
},
["Alma del colérico"] = {
1220358,
1220359,
},
["Alma de gracia salvaje"] = {
1220360,
1220361,
},
["Alma del ascendiente astral"] = {
1220362,
1220363,
},
["Alma del llamacometas"] = {
1220364,
1220365,
},
["Alma del bosque"] = {
1220366,
1220367,
},
["Alma de pericia animal"] = {
1220368,
1220369,
},
["Grabado de almas"] = {
1219955,
},
["Alma de los ecos"] = {
1220096,
1220097,
},
["Descifrar"] = {
1220400,
1220401,
1220434,
1220435,
1220436,
1220437,
1220438,
1220439,
},
["Daño aumentado 1"] = {
1220422,
},
["Daño aumentado 3"] = {
1220423,
},
["Daño aumentado 4"] = {
1220424,
},
["Daño aumentado 5"] = {
1220425,
},
["Daño aumentado 6"] = {
1220426,
},
["Daño aumentado 7"] = {
1220428,
},
["Daño aumentado 8"] = {
1220429,
},
["Daño aumentado 9"] = {
1220430,
},
["Daño aumentado 10"] = {
1220432,
},
["Conocimiento inestable"] = {
1220534,
},
["Hybrid Healing/Spell Dam 179/60"] = {
1220540,
},
["Invocar demonios"] = {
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
["Golpe crítico aumentado 1%"] = {
1220596,
},
["Hybrid Healing/Spell Dam 300/150"] = {
1220653,
1220756,
},
["Celeridad con hechizos"] = {
1220654,
1220655,
1220656,
1220657,
1220658,
},
["Explosión aullante"] = {
1220680,
},
["Hybrid Healing/Spell Dam 198/66"] = {
1220700,
},
["Jinetes oscuros impetuosos"] = {
1220901,
1220902,
1220903,
},
["Hybrid Healing/Spell Dam 239/80"] = {
1220741,
},
["Campo de hielo"] = {
1220884,
1222946,
},
["Agarrar antorcha"] = {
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
["Ejército de muertos"] = {
1220915,
1220916,
},
["(DNT) Army of the Dead Spawn"] = {
1220917,
},
["Esperanza menguante"] = {
1220918,
},
["Aliento necrótico"] = {
1220919,
1220925,
},
["(DNT) Create Dwindling Hope Area Trigger"] = {
1220923,
},
["Velo del fantasma"] = {
1220930,
1220931,
1220934,
},
["Carga etérea"] = {
1220935,
1220936,
1220937,
1220939,
1220940,
},
["Segar almas"] = {
1220941,
1220942,
1220943,
1220944,
},
["Alma destrozada"] = {
1220945,
1220946,
1220947,
},
["Maldición lunar"] = {
1220948,
1220949,
1220950,
1220951,
},
["Persecución despiadada"] = {
1220952,
1220953,
1220954,
1220955,
},
["Salto inexorable"] = {
1220956,
1220957,
1220958,
},
["Ultravisión"] = {
1220971,
},
["Visión con poca luz"] = {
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
["Invocar arañita"] = {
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
["En la Luz"] = {
1221215,
1221216,
1221217,
1222772,
},
["Hechizo de maleficio acechante"] = {
1221287,
},
["Leave - DNT"] = {
1221312,
},
["(DNT) Bubble Visual"] = {
1221322,
},
["Invocar arañitas"] = {
1221327,
1221328,
},
["Icor ardiente"] = {
1221329,
1221330,
1221332,
},
["(DNT) Force Drowned Emote"] = {
1221336,
},
["Mal camuflado"] = {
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
["Potenciar Arrabal Arácnido"] = {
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
["Espada misteriosa"] = {
1221584,
},
["[DNT] Relic 1 Activated"] = {
1221585,
},
["Guadaña misteriosa"] = {
1221586,
},
["[DNT] Relic 2 Activated"] = {
1221587,
},
["Bastón misterioso"] = {
1221588,
},
["[DNT] Relic 3 Activated"] = {
1221589,
},
["Telarañas ardientes"] = {
1221731,
1222158,
},
["Mordedura de mímico"] = {
1221750,
1221762,
1221766,
1221782,
},
["[DNT] Blossoming"] = {
1221795,
},
["Luz estelar floreciente"] = {
1221796,
},
["Luz estelar interior"] = {
1221797,
},
["Destrucción de roca"] = {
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
["Descomposición rápida"] = {
1222430,
},
["(DNT) Plague Orb Goo Visuals"] = {
1222476,
},
["(DNT) Torch Detector"] = {
1222809,
1222814,
},
["Hechizo de aparición"] = {
1222886,
},
["Atormentado"] = {
1222934,
},
["Silbato"] = {
1222937,
},
["[DNT] Summon Fire"] = {
1222940,
},
["En la luz"] = {
1222951,
},
["Aumento de daño con el tiempo"] = {
1222975,
1222976,
1222977,
1222995,
1222996,
},
["(DNT) Remove Guiding Torchlight"] = {
1222982,
},
["Vinculado a la tierra"] = {
1222988,
},
["Enfermo"] = {
1223009,
},
["Enfoque chamanístico"] = {
1223030,
},
["Golpe de tormenta mejorado"] = {
1223031,
},
["Llave esqueleto"] = {
1223032,
},
["Conciencia plena"] = {
1223033,
},
["Concordia del retador"] = {
1223037,
},
["[DNT] Protected from Darkness"] = {
1223046,
1235793,
},
["Majestad de la Naturaleza"] = {
1223082,
},
["Esplendor de la Naturaleza"] = {
1223083,
},
["Instinto natural"] = {
1223242,
},
["Desgarrar y romper"] = {
1223246,
},
["Aumento en golpe crítico 3 - Todos"] = {
1223262,
},
["Armas de asta mejoradas"] = {
1223263,
},
["Risa"] = {
1223267,
},
["Espada"] = {
1223278,
},
["Santificado +2"] = {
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
["Puños furiosos"] = {
1223460,
},
["(DNT) Cancel Scorching Torchlight Aura"] = {
1223476,
},
["[DNT] Find Buzzkettle"] = {
1223657,
},
["Asesino de no-muertos 198"] = {
1223687,
},
["Fuego enfocado"] = {
1223755,
1242139,
},
["Bestia interna"] = {
1223758,
},
["Jubón escarchado"] = {
1223768,
},
[" Jubón escarchado"] = {
1223769,
},
["Guantes escarchados"] = {
1223770,
},
[" Guantes escarchados"] = {
1223771,
},
["Muñequeras escarchadas"] = {
1223772,
},
[" Muñequeras escarchadas"] = {
1223773,
},
[" Guanteletes de escamas heladas"] = {
1223777,
},
[" Coraza Deliriohelado"] = {
1223788,
},
["[DNT] Summon Disease"] = {
1223805,
},
["Suministros sospechosos"] = {
1223914,
},
["Santificado +1"] = {
1223973,
},
["Afinar la puntería"] = {
1223984,
},
["Recuperación rápida"] = {
1223987,
1242512,
},
["(DNT) Kharon Death Throes"] = {
1224068,
},
["(DNT) Destroy Glacial Fetters"] = {
1224101,
},
["Despierto"] = {
1224120,
},
["[DNT] Dark Rider Charge"] = {
1224313,
},
["[DNT] Grasping Spirits"] = {
1224316,
},
["Luz santificada"] = {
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
["Divinidad"] = {
1224692,
},
["Deber sagrado"] = {
1224697,
},
["Heridas perforantes"] = {
1224716,
},
["Jugarreta"] = {
1224782,
},
["[DNT] Opera Relic Consume"] = {
1224905,
},
["[DNT] Wiggling Spider Light"] = {
1224919,
},
["Disciplinas gemelas"] = {
1225132,
},
["Tortura mental mejorada"] = {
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
["Imprecación"] = {
1225177,
},
["Energías demoníacas"] = {
1225214,
},
["Manáfago mejorado"] = {
1225217,
},
["Piel de arrabio"] = {
1225220,
},
["Terror de caos"] = {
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
["Invocar tempestad iracunda"] = {
1225420,
},
["(DNT) Necrotic Aura Warning"] = {
1225425,
1225430,
},
["Corazón de fatalidad"] = {
1225429,
},
["Cosecha abundante"] = {
1225435,
},
["[DNT] Improved Resolve"] = {
1225442,
},
["Horas extra"] = {
1225451,
},
["Maestro del cebo"] = {
1225455,
},
["Bonificación de desempeño"] = {
1225456,
},
["Maestro cocinero"] = {
1225457,
},
["Regateo"] = {
1225459,
},
["Optimization - NYI"] = {
1225460,
},
["Salvaging - NYI"] = {
1225461,
},
["Meticuloso"] = {
1225465,
},
["Maestro batidor"] = {
1225468,
},
["Estudio dedicado"] = {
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
["Esencia de innovación"] = {
1225470,
},
["Pasión por la aventura"] = {
1225472,
1261483,
},
["Talentoso"] = {
1225474,
},
["Medicamento de campo"] = {
1225475,
},
["Alerta máxima"] = {
1225477,
},
["Guía de campo"] = {
1225479,
},
["Diplomático"] = {
1225485,
},
["Nido de avispas"] = {
1225486,
},
["Estómago de hierro"] = {
1225487,
},
["Volador frecuente"] = {
1225490,
},
["Maestro nadador"] = {
1225491,
},
["Banca personal"] = {
1225493,
1261854,
},
["Segundo hogar"] = {
1225494,
1262044,
1262050,
},
["Refuerzo"] = {
1225497,
},
["Montar"] = {
1225498,
},
["Gastronomía"] = {
1225499,
},
["Este muerto está muy vivo"] = {
1225500,
1262229,
},
["Cuestión de honor"] = {
1225501,
},
["Permanencia"] = {
1225502,
},
["Ahorro de componentes"] = {
1225503,
},
["Es cuestión de química"] = {
1225504,
},
["Pronta recuperación"] = {
1225505,
1262775,
},
["Héroe conquistador"] = {
1225506,
},
["Segunda oportunidad"] = {
1225508,
},
["Adaptabilidad"] = {
1225509,
},
["Encontrar goblin Burbubum"] = {
1225700,
},
["1.50 Sound - Sound Squisher - Interior Zone Tone Obliterator"] = {
1225719,
},
["Encuentro con Balnazzar: Éxito"] = {
1225924,
},
["Artilugio: Teletransporte"] = {
1225960,
},
["Artilugio: Nitropropulsores"] = {
1225987,
1225994,
},
["Artilugio: Desplazamiento magnético"] = {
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
["Desmagnetizado"] = {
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
["Aroma de sangre"] = {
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
["Aluvión salvaje"] = {
1226127,
},
["S03 - Item - Scarlet Enclave - Hunter - Ranged 2P Bonus"] = {
1226132,
},
["Disparo malvado"] = {
1226136,
},
["S03 - Item - Scarlet Enclave - Hunter - Ranged 4P Bonus"] = {
1226137,
},
["S03 - Item - Scarlet Enclave - Hunter - Ranged 6P Bonus"] = {
1226138,
},
["Transportador semiseguro: Nuevo Avalon"] = {
1226217,
},
["[DNT] Clear Charges"] = {
1226300,
},
["S03 - Item - Scarlet Enclave - Hunter - Melee 2P Bonus"] = {
1226340,
},
["Vid corrupta"] = {
1226343,
},
["Velocidad desenfrenada"] = {
1226357,
},
["S03 - Item - Scarlet Enclave - Hunter - Melee 4P Bonus"] = {
1226359,
},
["S03 - Item - Scarlet Enclave - Hunter - Melee 6P Bonus"] = {
1226365,
},
["Salvación oportuna"] = {
1226377,
},
["S03 - Item - Scarlet Enclave - Mage - Healer 6P Bonus"] = {
1226378,
},
["Manzana"] = {
1226388,
},
["Tunelado arcano"] = {
1226406,
},
["S03 - Item - Scarlet Enclave - Mage - Healer 2P Bonus"] = {
1226407,
},
["Anclaje temporal"] = {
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
["Emergencia"] = {
1226451,
},
["S03 - Item - Scarlet Enclave - Paladin - Holy 2P Bonus"] = {
1226452,
},
["S03 - Item - Scarlet Enclave - Paladin - Holy 4P Bonus"] = {
1226454,
},
["Caridad"] = {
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
["Templario"] = {
1226464,
1240574,
},
["Escudo recto"] = {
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
["Barril de pescado"] = {
1226529,
},
["Arrojar pez"] = {
1226534,
},
["Invocar pez"] = {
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
["¡Combo!"] = {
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
["Vuela como mariposa, pica como abeja"] = {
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
["Sombra tocada por energía vil"] = {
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
["Perversidad"] = {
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
["Extraer la espada"] = {
1227298,
1227309,
1227358,
1227368,
},
["Membresía VIP del Club Alcurnia"] = {
1227343,
},
["Sombras de oscuridad"] = {
1227406,
},
["Erradicación"] = {
1227417,
},
["Huesos de kodo"] = {
1227509,
},
["Play Camera Grab Scene (DNT)"] = {
1227592,
},
["Play Timeline Scene (DNT)"] = {
1227593,
},
["Zambullida sacralizada"] = {
1227696,
1227879,
},
["Poderío de Menethil"] = {
1227820,
},
["Disparar flecha"] = {
1227887,
},
["Luz de ritual"] = {
1228007,
},
["Cremación"] = {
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
["Cartucho explosivo"] = {
1228298,
1228304,
},
["Doble golpe"] = {
1228366,
},
["Vertido de petróleo"] = {
1228372,
1228373,
1228374,
},
["Mecha encendida"] = {
1228375,
},
["Durmiendo"] = {
1228431,
},
["(DNT) Power Bar Manager"] = {
1228479,
},
["Aura de némesis"] = {
1228664,
},
["Fingir muerte permanente (Scarlet Adds)"] = {
1229007,
},
["Amigo de Cachorrón"] = {
1229045,
},
["Conflagración divina"] = {
1229272,
1229275,
1229370,
1229396,
},
["Forjar la espada"] = {
1229337,
},
["Dawnwoven Fabric Proc [DNT]"] = {
1229374,
},
["[DNT] Tim's Test Visual"] = {
1229423,
1235492,
},
["Tienda de campamento"] = {
1229432,
1229487,
1255248,
},
["Descanso mejorado"] = {
1229451,
},
["Sentencia de ejecución"] = {
1229503,
},
["Estandarte de facción"] = {
1229504,
1255249,
1263425,
1290398,
},
["Intelecto mejorado"] = {
1229513,
},
["Silla de campamento"] = {
1229517,
1255250,
},
["Probabilidad de crítico mejorada"] = {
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
["Vela de incienso"] = {
1229705,
1255251,
},
["Resplandor cegador"] = {
1229714,
1229730,
},
["Espíritu mejorado"] = {
1229718,
},
["Hoguera"] = {
1229736,
},
["Hoguera acogedora"] = {
1229739,
1289723,
},
["Beneficios de campamento"] = {
1229741,
},
["Cuenco de pescado"] = {
1229745,
1255254,
},
["Pescar"] = {
1229754,
},
["(DNT) Caldoran Phase 1 to 2 Transition Aura"] = {
1229756,
},
["Embate autoritario"] = {
1229760,
},
["(DNT) Ride Caldoran Vehicle"] = {
1230092,
},
["Estadísticas mejoradas"] = {
1230098,
1230653,
},
["Tajo desgarrador"] = {
1230099,
},
["Apertura salvaje"] = {
1230105,
},
["Fisura salvaje"] = {
1230106,
1231834,
},
["Equipo de primeros auxilios"] = {
1230117,
1255255,
},
["Aguante mejorado"] = {
1230124,
},
["Magnetita"] = {
1230161,
1255256,
},
["Poder de ataque mejorado"] = {
1230164,
},
["Rueda de afilar"] = {
1230171,
1255257,
},
["Fuerza adicional"] = {
1230172,
},
["Sonsacar verdad"] = {
1230203,
},
["(DNT) Power Up Cosmetic"] = {
1230225,
1235413,
},
["Disparo enredador"] = {
1230255,
1230283,
1231085,
},
["Muerte de Gol'gere"] = {
1230288,
},
["Inferno profano"] = {
1230292,
1230295,
},
["(DNT) Fire Visuals"] = {
1230312,
1230313,
},
["Ira vengativa"] = {
1230319,
},
["Égida glacial"] = {
1230325,
1230326,
1230328,
1230330,
},
["Conjurar portal"] = {
1230333,
},
["Portal radiante"] = {
1230361,
},
["Desaparición de Gol'gere"] = {
1230362,
},
["Catedral en derrumbe"] = {
1230509,
1230510,
1230511,
1230512,
1236655,
1236656,
1236675,
},
["Rugido de supervisor"] = {
1230537,
},
["Llamar a Thisalee"] = {
1230538,
},
["Poder con hechizos mejorado"] = {
1230552,
},
["[DNT] Vehicle Force Cast"] = {
1230558,
1230646,
1255770,
},
["Pozo de maná"] = {
1230564,
1255259,
},
["Teletransporte a Hyjal"] = {
1230578,
},
["Regeneración de maná mejorada"] = {
1230587,
},
["Revelar metal"] = {
1230589,
},
["(DNT) Caldoran RP Stun"] = {
1230636,
1241465,
},
["Erupción ígnea"] = {
1230638,
},
["Laúd encantado"] = {
1230643,
1255260,
},
["Teletransporte a Vista Eterna"] = {
1230649,
},
["Robot de componentes"] = {
1230656,
1255261,
},
["Cese"] = {
1230695,
1230697,
},
["(DNT) Power Bar Manager Corrupted"] = {
1230705,
},
["Llama sanguínea"] = {
1230717,
},
["Tim's Test Weapon Visual"] = {
1230796,
},
["(DNT) Ash Weather"] = {
1230812,
1233376,
},
["Presencia ruinosa"] = {
1230895,
1230897,
},
["Forma de vuelo"] = {
1230914,
},
["(DNT) Knights of the Crusade Cosmetic Aura"] = {
1230927,
},
["(DNT) Golden Ghost Aura"] = {
1230940,
},
["Experimento abandonado"] = {
1230943,
},
["Infusión de almas"] = {
1230948,
1232093,
1232094,
1232095,
1232096,
1232104,
},
["Hoja grabapenumbras"] = {
1231027,
1235705,
1235708,
},
["Colocar transportátil"] = {
1231040,
},
["Pinch of Gunpowder Area Trigger [DNT]"] = {
1231070,
},
["Interrupción de suministros"] = {
1232387,
},
["Objetivo: Escudo de vengador"] = {
1231113,
},
["Ariete"] = {
1231147,
1231157,
1231168,
},
["Enviar mensaje"] = {
1231173,
},
["Arenga Escarlata"] = {
1231202,
1231203,
1231204,
},
["Polimorfia gloriosa"] = {
1231212,
1231215,
},
["Inspiración renacida"] = {
1231227,
1231230,
1231231,
},
["Aliento de dracoleón"] = {
1231245,
1231247,
},
["Hojas de luz"] = {
1231264,
},
["Lanzar comida"] = {
1231272,
},
["Persecución recta"] = {
1231278,
},
["Arresto ciudadano"] = {
1231280,
},
["Puñetazo frutal"] = {
1231284,
},
["Prender fuego"] = {
1262884,
},
["Marca de velador"] = {
1231310,
},
["División radiante"] = {
1231314,
},
["Mordedura rabiosa"] = {
1231317,
},
["Hechizo de Beatrix 1"] = {
1231338,
1231347,
},
["Acometida fragmentada"] = {
1231355,
},
["Dedicación feral"] = {
1231380,
1231381,
},
["Avatar divino"] = {
1231383,
1236306,
},
["Sombras acechantes"] = {
1231385,
},
["Morder tendón"] = {
1231397,
},
["Vestíbulo"] = {
1231400,
},
["Sobornar"] = {
1231401,
},
["Golpe"] = {
1231404,
1283076,
1231416,
1231420,
1231424,
1231764,
1231765,
},
["Arrojar"] = {
1231431,
},
["Sin escape"] = {
1231433,
1231434,
1231435,
},
["Regicidio"] = {
1231436,
},
["Cruzada carmesí"] = {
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
["Invocar Crematoria"] = {
1231466,
},
["Caída de la reina"] = {
1231476,
1232182,
1232183,
},
["El peso de la ley"] = {
1231488,
1231489,
1231490,
},
["Realeza caída"] = {
1231491,
1231492,
1232184,
1232185,
1232186,
},
["Fuego misericordioso"] = {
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
["Poderío de Vis'era"] = {
1231541,
1232842,
},
["El tiempo es oro"] = {
1231503,
},
["Sed de Vis'era"] = {
1231505,
},
["Invocar tropas - Infantería"] = {
1231510,
},
["Exponer"] = {
1231511,
},
["Invocar tropas - Caballería"] = {
1231523,
},
["Invocar tropas - Mago"] = {
1231524,
},
["Invocar tropas - Arquero"] = {
1231525,
},
["Invocar tropas - Sacerdote"] = {
1231526,
},
["Invocar tropas - Artillería"] = {
1231530,
},
["Vapuleo demoníaco"] = {
1231552,
1231555,
1231557,
1231558,
},
["Herramientas de los Nathrezim"] = {
1231556,
1231559,
1231560,
},
["Invocar tropas"] = {
1231566,
},
["Fuerza de la marea"] = {
1231587,
},
["Calentar la hoja"] = {
1234253,
},
["Enfoque bestial"] = {
1231590,
1231591,
},
["Hilo del destino"] = {
1231595,
1231601,
1231603,
1232958,
1232959,
1232969,
1232976,
},
["Compañero incapacitado"] = {
1231602,
},
["Desbloquear"] = {
1231611,
},
["Teletransportado a un lugar seguro"] = {
1231615,
},
["Cargar cañón"] = {
1231617,
},
["Wheel Visual"] = {
1231632,
},
["Flechas escarlata"] = {
1231642,
1231667,
1233151,
},
["(DNT) Remove Tony's God Mode"] = {
1231668,
},
["Aguja de sacrificio"] = {
1231682,
1231683,
},
["Combate con mortero"] = {
1231685,
1231688,
1231705,
1231706,
1231709,
1237922,
},
["Llamado de marea alta"] = {
1231686,
1231687,
},
["Pezuñas atronadoras"] = {
1231711,
1231712,
1231714,
1231715,
},
["Letargo"] = {
1231752,
},
["Yunque"] = {
1231768,
1231770,
},
["Falange escarlata"] = {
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
["Guardianes de la naturaleza"] = {
1231860,
},
["(DNT) Scarlet Hollow Spawn Spell"] = {
1231863,
},
["Confesión"] = {
1231866,
1231916,
1231918,
1231920,
1231987,
},
["Fuerza del oso"] = {
1231883,
},
["Precisión del búho"] = {
1231884,
},
["Velocidad del gato"] = {
1231886,
},
["Agilidad del raptor"] = {
1231888,
},
["Poder del gorila"] = {
1231891,
},
["Ferocidad del crocolisco"] = {
1231894,
},
["Luminosidad de Baldomero"] = {
1231896,
},
["Último estandarte"] = {
1231903,
},
["Mota de posibilidad"] = {
1231997,
1232004,
1232005,
1232200,
},
["Mirada de Solistrasza"] = {
1232009,
},
["Dominio escarlata"] = {
1232014,
},
["Dominio de la Crematoria"] = {
1232015,
},
["Aura de terror"] = {
1232021,
},
["Llamarada carmesí"] = {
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
["Refracción mística"] = {
1232030,
1232031,
},
["Portal: A otro lugar"] = {
1232033,
},
["Resiliencia del alba"] = {
1232037,
},
["Coalescencia azul"] = {
1232038,
},
["Coalescencia roja"] = {
1232039,
},
["Coalescencia violeta"] = {
1232040,
},
["Ambición"] = {
1232043,
1232046,
},
["Mano de la justicia renacida"] = {
1232045,
1232050,
},
["Llamado de clase"] = {
1232049,
1232643,
1232644,
1238323,
1239114,
},
["Persecución ambiciosa"] = {
1232051,
},
["¡Cara!"] = {
1232052,
},
["Doblón de la suerte"] = {
1233280,
},
["Aleatorizador de tropas"] = {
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
["Coalescencia verde"] = {
1232141,
},
["Coalescencia amarilla"] = {
1232142,
},
["Coalescencia naranja"] = {
1232144,
},
["Distraído"] = {
1232146,
},
["Poder de ataque: feral (+700)"] = {
1232151,
},
["Poder de ataque: feral (+645)"] = {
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
["Golpe debilitador"] = {
1232190,
1232191,
},
["Crear"] = {
1232202,
1234596,
1297048,
1308883,
},
["Armisticio"] = {
1232218,
},
["Caladroca"] = {
1232235,
},
["Convergencia"] = {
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
["Activación"] = {
1232279,
},
["Hinchazón aberrante"] = {
1232333,
1232670,
},
["Agregar página"] = {
1232345,
},
["Aura de dominancia"] = {
1232383,
1232572,
},
["Aura guardiana"] = {
1232384,
1232575,
},
["Aura de liberación"] = {
1232385,
1232581,
},
["Llamada de la comandante"] = {
1232386,
},
["Espina de rosa"] = {
1232390,
1232639,
1233247,
},
["Portalis Escarlata"] = {
1232393,
},
["Efecto de portal: Enclave Escarlata"] = {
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
["Golpe incapacitante"] = {
1232685,
},
["Herida incapacitante"] = {
1232686,
},
["Estampida"] = {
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
["Flecha escarlata"] = {
1232839,
},
["[DNT] Stealth"] = {
1232994,
},
["Activador"] = {
1235132,
},
["Sleep"] = {
1233025,
},
["(DNT) Hallway Corpse Beg"] = {
1233347,
},
["Martillo divino"] = {
1233348,
1233350,
1233361,
1233362,
},
["(DNT) Hallway Corpse Cry"] = {
1233369,
},
["Expiación recta"] = {
1233396,
},
["Disparos con truco"] = {
1233451,
},
["[DNT] Righteous Reckoning"] = {
1233468,
},
["Escudo vengativo"] = {
1233525,
},
["Baluarte con pinchos"] = {
1233552,
},
["Agarre escarlata"] = {
1233848,
},
["Armadura de infernalista"] = {
1233988,
},
["Lluvia de embates"] = {
1234005,
},
["Fuerza temeraria"] = {
1234031,
},
["Valor de bloqueo 7"] = {
1234033,
},
["Valor de bloqueo 9"] = {
1234034,
},
["Valor de bloqueo 6"] = {
1234035,
},
["Valor de bloqueo 4"] = {
1234036,
},
["Valor de bloqueo 3"] = {
1234037,
},
["Probabilidad de golpe aumentada 2"] = {
1234041,
1234806,
},
["Astucia del gladiador"] = {
1234067,
},
["Golpea más fuerte"] = {
1234069,
},
["Aluvión de hojas"] = {
1234071,
},
["Aumentar daño de las Sombras 76"] = {
1234085,
},
["Aumentar daño de las Sombras 73"] = {
1234086,
},
["DO NOT TRANSLATE"] = {
1234256,
1237635,
},
["Cortar y machacar"] = {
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
["Precisión de aves de corral (Armas de fuego) - Disparo automático"] = {
1234972,
},
["Precisión de aves de corral (Armas de fuego) - Disparo arcano"] = {
1234973,
},
["Precisión de aves de corral (Armas de fuego) - Multidisparo"] = {
1234976,
},
["Precisión de aves de corral (Armas de fuego) - Picadura de escórpido"] = {
1234977,
},
["Precisión de aves de corral (Armas de fuego) - Picadura de serpiente"] = {
1234978,
},
["Precisión de aves de corral (Armas de fuego) - Picadura de víbora"] = {
1234979,
},
["Precisión de aves de corral (Armas de fuego) - Disparo firme"] = {
1234980,
},
["Precisión de aves de corral (Armas de fuego) - Disparo mortal"] = {
1234981,
},
["Poultry Precision (Guns) 3"] = {
1234983,
},
["Precisión de aves de corral (Armas de fuego) - Disparo de distracción"] = {
1234984,
},
["Precisión de aves de corral (Armas de fuego) - Disparo tranquilizante"] = {
1234987,
},
["Precisión de aves de corral (Armas de fuego) - Disparo de puntería"] = {
1234990,
},
["Precisión de aves de corral (Armas de fuego) - Disparo explosivo"] = {
1234991,
},
["Precisión de aves de corral (Armas de fuego) - Disparo explosivo - Impacto"] = {
1234992,
},
["Precisión de aves de corral (Armas de fuego) - Picadura de dracoleón"] = {
1234993,
},
["Precisión de aves de corral (Armas de fuego) - Lanzador de trampas - Congelación"] = {
1234994,
},
["Precisión de aves de corral (Armas de fuego) - Lanzador de trampas - Escarcha"] = {
1234997,
},
["Precisión de aves de corral (Armas de fuego) - Lanzador de trampas - Inmolación"] = {
1234998,
},
["Precisión de aves de corral (Armas de fuego) - Lanzador de trampas - Explosión"] = {
1234999,
},
["Precisión de aves de corral (Armas de fuego) - Bengala"] = {
1235000,
},
["Precisión de aves de corral (Armas de fuego) - Salva"] = {
1235002,
},
["Precisión de aves de corral (Armas de fuego) - Disparo de conmoción"] = {
1235003,
},
["Precisión de aves de corral (Armas de fuego) - Disparo de dispersión"] = {
1235004,
},
["Mira de precisión para aves de corral"] = {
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
["Montar grifo"] = {
1235140,
},
["[DNT] Eject all Passengers"] = {
1235141,
},
["Recolectar hierbas"] = {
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
["Pasiva de Oveja explosiva"] = {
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
["Descargas de relámpagos"] = {
1245113,
1245114,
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
["Experimento-K48UM"] = {
1236848,
},
["Magnetic Object [DNT]"] = {
1236922,
},
["(DNT) Energize Self"] = {
1237114,
},
["Aumentar daño de las Sombras"] = {
1237162,
1237164,
1237165,
},
["Conducto Sagrado"] = {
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
["Luz solar"] = {
1239543,
},
["Teletransportar objetivo hacia el taumaturgo"] = {
1240062,
},
["Impedir Congelación de tiempo"] = {
1240113,
},
["Redescubrimiento de la Luz"] = {
1240330,
},
["Luz sagrada"] = {
1240334,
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
["Pisotear"] = {
1240687,
1262926,
1287234,
},
["Canalizando"] = {
1240822,
},
["Manamorfia"] = {
1240869,
},
["Hojas inquietas"] = {
1241797,
},
["Invocar compañera águila"] = {
1242393,
},
["Pacto de la muerte"] = {
1254017,
1254026,
},
["(DNT) Bloodmane Cosmetic Equipment"] = {
1242694,
},
["(DNT) Summon Implode Stalker"] = {
1243108,
},
["¡Resbalón!"] = {
1243170,
},
["Impasibilidad diabólica"] = {
1243264,
1243265,
1243268,
},
["¡¡Diablillos!!"] = {
1243312,
},
["¡Diablillos!"] = {
1243318,
},
["(DNT) Imp Spawn Spell"] = {
1243319,
},
["Open Book Visual"] = {
1243327,
},
["Cavar"] = {
1246455,
1253772,
1292570,
},
["(DNT) Bonesnout Charge Active"] = {
1243562,
1243564,
},
["Carga salvaje"] = {
1243805,
},
["Mal tiempo"] = {
1243823,
},
["Hambre saciada"] = {
1243845,
},
["Irritación aliviada"] = {
1243846,
},
["Sed saciada"] = {
1243847,
1247183,
},
["[DNT] Vek'zol Trigger"] = {
1243958,
},
["[DNT] Summon Noxious Slimes"] = {
1243965,
},
["Aumento de PE por estar bien alimentado"] = {
1243969,
},
["Potaje de crocolisco de prueba"] = {
1244245,
},
["Poción de sanación menor"] = {
1244431,
},
["[DNT] Leyline Rift Visual Aura"] = {
1244447,
},
["Arma improvisada"] = {
1244482,
},
["Plato frío"] = {
1244493,
1245095,
},
["Poción de sanación descolorida inferior"] = {
1244645,
},
["Poción de sanación descolorida"] = {
1244646,
},
["Poción de sanación descolorida superior"] = {
1244647,
},
["Poción de sanación descolorida excelente"] = {
1244648,
},
["Descargas llameantes"] = {
1244671,
1244674,
},
["Restaurar"] = {
1244951,
},
["Descargas de las sombras"] = {
1245010,
1245011,
},
["Descargas de escarcha"] = {
1245086,
1245088,
},
["Rugido bestial"] = {
1245119,
},
["Item Script Test [DNT]"] = {
1245158,
},
["Magulladura sañosa"] = {
1245164,
},
["Elixir arcano menor"] = {
1245246,
},
["Vara de cobre"] = {
1245287,
},
["[DNT] Summon Large Noxious Slimes"] = {
1245288,
},
["Polvo a motas"] = {
1245320,
},
["Varita de práctica de novicio"] = {
1245321,
},
["Invocar a Pequeñus Tentaculus"] = {
1245705,
},
["Asesino de alimañas"] = {
1245713,
},
["Encontrar objetivo"] = {
1245714,
},
["Shadow Channeling - Channel Cast Visual"] = {
1245747,
},
["Invocar a estruendor"] = {
1246059,
},
["Invoca a estruendores"] = {
1246092,
},
["Lucha carmesí"] = {
1246453,
1246456,
},
["Deseo de matar"] = {
1246475,
},
["Plantando semilla"] = {
1246989,
},
["Marca del sátiro"] = {
1247224,
},
["Protección profana"] = {
1247237,
},
["Cajón de reservas"] = {
1316591,
1316595,
1316596,
1316597,
1316598,
1320922,
},
["Equipar atuendo transfigurado"] = {
1247613,
1263886,
1283376,
},
["Mero espinoso"] = {
1247741,
},
["(DNT) Profane Totem Death Visuals"] = {
1247916,
},
["Quitar transfiguraciones actuales"] = {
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
["Comida nutritiva"] = {
1249517,
},
["Lanzagujas"] = {
1248471,
},
["Guja de fuego"] = {
1248473,
},
["Aumentar sanación 100"] = {
1248637,
},
["[DNT] Rimtori Ritual Trigger"] = {
1248672,
},
["Recuperación"] = {
1248759,
},
["Revelación"] = {
1248808,
1323377,
1323392,
1323400,
1323410,
1323418,
1323419,
},
["Absorción"] = {
1249072,
1249073,
},
["Fraxinus, el joven"] = {
1249183,
},
["Tinte cerúleo"] = {
1249630,
},
["Tinte magenta"] = {
1249631,
},
["Tinte verde esmeralda"] = {
1249632,
},
["Ácido sulfúrico"] = {
1249633,
},
["Lija"] = {
1249634,
},
["Fundir azerotio"] = {
1249637,
},
["Desorientación de invocación"] = {
1324106,
},
["Credit Granter"] = {
1249828,
1257129,
},
["Misión"] = {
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
["Vincular fulminador"] = {
1250421,
},
["Los Alfur"] = {
1250617,
1250618,
},
["Poción de instintos depredadores"] = {
1250900,
},
["Mejorar el pozo"] = {
1250834,
},
["Mejorar las tiendas"] = {
1250840,
},
["Mejorar el paño"] = {
1251214,
},
["Taxi"] = {
1251231,
},
["Aumentar daño por Fuego 73"] = {
1251380,
},
["Paracaídas"] = {
1251394,
},
["Melodía de Paeonia"] = {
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
["Secar"] = {
1251691,
},
["Cuerpo refrescado"] = {
1251693,
},
["Poción de esmog cáustico"] = {
1252526,
},
["Poción de esmog desorientador"] = {
1252545,
},
["Secándose"] = {
1252017,
},
["Sangre venenosa"] = {
1251993,
},
["Probabilidad de golpe aumentada 1 - Conjunto imperial"] = {
1251990,
},
["Golpe crítico aumentado 1 - Todos - Conjunto imperial"] = {
1251991,
},
["Sangrado de prueba"] = {
1252000,
},
["Golpe crítico aumentado 1 - Todos - Conjunto de placas bendecidas"] = {
1252010,
},
["Aumentar daño con hechizos 21 - Conjunto de placas bendecidas"] = {
1252012,
},
["Probabilidad de golpe aumentada 2 - Conjunto de placas bendecidas"] = {
1252013,
},
["Lluvia torrencial"] = {
1252030,
1269958,
},
["1d6"] = {
1252083,
},
["(DNT) TEST Mini Visuals"] = {
1252100,
},
["Refrescándose"] = {
1252106,
},
["Activar"] = {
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
["Engranajes"] = {
1252189,
},
["Ráfaga de viento"] = {
1252460,
},
["Elevador inferior"] = {
1252482,
1252512,
},
["Truco de cocina"] = {
1252879,
},
["Portal a Dalaran"] = {
1253127,
1330181,
},
["Temporizador"] = {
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
["¡Salir volando!"] = {
1253200,
},
["[DNT] Head Scratcher"] = {
1253298,
},
["Festín del unicornio"] = {
1253321,
},
["Hueles a basura"] = {
1253348,
},
["Olor a basura"] = {
1253351,
},
["Tirón intenso"] = {
1253365,
1253366,
},
["Presencia espectral"] = {
1253375,
},
["(DNT) Raise Dead Spawn Spell"] = {
1253413,
},
["Última voluntad"] = {
1253414,
},
["Play Stay A While Scene (DNT)"] = {
1253673,
},
["Invocar no-muerto"] = {
1253999,
1254002,
},
["Afilar las herramientas"] = {
1254090,
},
["¡Tira los dados!"] = {
1254170,
1254215,
1254217,
1254220,
1254221,
1254233,
},
["Recompensa eterna"] = {
1254268,
1254269,
1254287,
},
["(DNT) Coin Area Trigger"] = {
1254344,
1254348,
},
["Mordedura aterradora"] = {
1254442,
1254443,
1254444,
1254446,
},
["Insectos zumbantes"] = {
1254492,
},
["Detonación salvaje"] = {
1254516,
1254523,
1254524,
},
["Purificado"] = {
1254546,
},
["Terreno helado"] = {
1254562,
1254565,
},
["¡Piratas!"] = {
1254585,
1254586,
},
["Marca de Akir"] = {
1254832,
},
["[DNT] Complete Quest"] = {
1254837,
1259327,
},
["Canalización de viento"] = {
1254892,
1265889,
1265896,
},
["Ofrenda de Shen'dar"] = {
1254945,
},
["Marca de Honor"] = {
1255230,
1255231,
},
["Hoya del viento"] = {
1255945,
},
["Vendaval del bosque"] = {
1255946,
},
["Trigger Aura"] = {
1255949,
1263377,
1269707,
1286240,
1305729,
},
["Barridazo"] = {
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
["Ligereza"] = {
1256158,
},
["Haz de arrastre"] = {
1256161,
},
["Montar en caravana"] = {
1256168,
},
["Levitación de sacerdotisa"] = {
1256187,
},
["Radio de protección del pilar"] = {
1256522,
},
["Haz de maná"] = {
1256531,
},
["Arreado"] = {
1256537,
1256690,
},
["Puente de viento"] = {
1256704,
1256717,
1326608,
},
["Polvo de alabatiente"] = {
1257014,
},
["¡Enfadado!"] = {
1257019,
},
["Lanzar hueso"] = {
1258367,
},
["Invocar Index Esoteria"] = {
1258483,
},
["Aumentar Sanación 22/ Daño 8"] = {
1258494,
},
["Bendición de Zephras"] = {
1258510,
},
["Huida a un lugar seguro"] = {
1258518,
},
["Derribado"] = {
1258519,
},
["Obtener muestra de agua"] = {
1258764,
1258777,
},
["Crear bastón"] = {
1258784,
},
["Skeleton Spawn Visual"] = {
1258819,
},
["Nota de Faladiel"] = {
1258832,
},
["Enterrar hueso"] = {
1258969,
},
["Rescatar Gelkis cautivo"] = {
1259002,
},
["Fantasma de Shen'dralas"] = {
1259284,
},
["Cataplasma simple"] = {
1259342,
},
["Torniquete de lana"] = {
1259347,
},
["Portal a Pináculos Rohashi"] = {
1259410,
1271396,
},
["Caminando en el aire"] = {
1259417,
},
["(DNT) Cosmetic Kneel"] = {
1259487,
},
["(DNT) Cosmetic Cry"] = {
1259489,
},
["Chillín recién nacido"] = {
1259630,
},
["Perspicacia elemental"] = {
1259707,
},
["Bendición del viento"] = {
1259710,
},
["Voluntad de sobrevivir"] = {
1259718,
},
["Precisión artesanal"] = {
1259719,
},
["Caza mayor"] = {
1259721,
},
["Tambores de guerra"] = {
1259907,
},
["Debilitado"] = {
1260001,
1308177,
},
["Invocar JR"] = {
1260167,
},
["Estandarte de los Gelkis"] = {
1260168,
},
["Toque de la tumba"] = {
1260189,
1260201,
},
["Stick Brain [DNT]"] = {
1260282,
},
["Lanzar palo"] = {
1260283,
},
["Atrapar paro"] = {
1260287,
},
["Quemando tienda"] = {
1260624,
1291434,
1291435,
1291436,
1291437,
},
["Quemar tienda"] = {
1260645,
},
["[DNT] Pet Run Away Test"] = {
1260743,
},
["Rastreado"] = {
1260789,
},
["Escuchar a escondidas"] = {
1261177,
},
["(DNT) Jason's Melancholy"] = {
1261190,
1261191,
},
["Arrojar guja"] = {
1261221,
1261222,
},
["Reparación"] = {
1261425,
},
["Desbloqueo de título de personaje"] = {
1261773,
1261774,
},
["Enredado"] = {
1261939,
},
["(DNT) Kathris Vehicle"] = {
1261985,
},
["(DNT) Kathris Seat Spell"] = {
1262002,
},
["Caja postal"] = {
1262139,
},
["Objetivo pequeño"] = {
1262149,
},
["Repeler"] = {
1262207,
1262670,
1266453,
},
["Perla de Elune"] = {
1262321,
},
["Vals de agua de Rathiril"] = {
1262528,
},
["Consideraciones sobre el diseño a escala"] = {
1262542,
},
["Aplastable"] = {
1262920,
},
["Temible"] = {
1262943,
},
["Vengativo"] = {
1262962,
},
["Jardín rocoso"] = {
1279455,
1279456,
1279459,
1279537,
1279538,
1279539,
},
["Grito hirviente"] = {
1263086,
1328837,
1328865,
},
["T1 Set Piece Test"] = {
1263095,
},
["Ataque más rápido I"] = {
1263099,
},
["Ataque más rápido II"] = {
1263100,
},
["Ataque más rápido III"] = {
1263102,
},
["Ataque más rápido IV"] = {
1263104,
},
["Ataque más rápido V"] = {
1263107,
},
["Ataque más rápido VI"] = {
1263109,
},
["Ataque más rápido VII"] = {
1263110,
},
["Ataque más lento I"] = {
1263111,
},
["Ataque más lento II"] = {
1263113,
},
["Ataque más lento III"] = {
1263114,
},
["Escupitajo putrefacto"] = {
1263244,
1263726,
},
["Espinas incrustadas"] = {
1263261,
},
["Maná succionado"] = {
1263337,
},
["Portal a la Cámara Violeta"] = {
1263296,
1297791,
1297938,
},
["T2 Set Piece Test"] = {
1263335,
},
["Intenta invocar un devastador no-muerto."] = {
1263343,
},
["T3 Set Piece Test"] = {
1263349,
},
["T4 Set Piece Test"] = {
1263352,
},
["Bola y cadena"] = {
1263356,
},
["Romper cadena"] = {
1263364,
},
["Flag Tracking Quest"] = {
1263372,
1263980,
1294277,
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
["Iluminación del teatro"] = {
1263388,
1263389,
1263390,
1263407,
},
["Invocar bufatrompa"] = {
1263443,
},
["Bufido de batalla"] = {
1263629,
},
["Crear objeto"] = {
1263704,
1313504,
1319468,
1319489,
1319508,
1313642,
1314266,
1314742,
1321040,
1321097,
},
["Efecto de portal: Dalaran"] = {
1263986,
},
["(DNT) Water Dunk Aura"] = {
1264000,
},
["Recuerdos olvidados"] = {
1264340,
},
["Ojos azules"] = {
1264377,
},
["Ojos verdes"] = {
1264400,
},
["Ojos rojos"] = {
1264401,
1272112,
},
["Sacudida de estatua"] = {
1264413,
},
["Ladrido extremadamente potente"] = {
1264437,
},
["Explosión sónica"] = {
1264483,
1264484,
1264486,
1264487,
1264488,
},
["Aparición"] = {
1294660,
},
["Salpicadura de estela"] = {
1264694,
1265472,
1265484,
},
["Pellizco"] = {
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
["¡Mío!"] = {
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
["Desgarro salvaje"] = {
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
["Embate de Malvento"] = {
1265416,
},
["Ojo atento"] = {
1265497,
1265500,
},
["Conquista del Comecarroña"] = {
1265557,
},
["Invocar sangre de Agamaggan virulenta"] = {
1265854,
},
["Luz de fantasma"] = {
1265983,
},
["Pináculos Rohashi"] = {
1266084,
},
["Escupitajo corrosivo"] = {
1266240,
},
["Salva de huesos"] = {
1266271,
},
["Recoger envío de mensajero"] = {
1266359,
},
["Punición elemental"] = {
1266401,
},
["Dummy Aura"] = {
1266456,
},
["Invocar a sirviente esquelético"] = {
1266681,
1322054,
},
["Gafas de seguridad"] = {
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
["Despojador a distancia"] = {
1271487,
},
["Batería recargable ultrasegura"] = {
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
["Ritual completo"] = {
1267010,
},
["Muerte instantánea"] = {
1267059,
},
["Hurgando"] = {
1267060,
},
["Escudo abisal"] = {
1267113,
},
["Retirada"] = {
1267193,
1291499,
},
["Transferencia arcana"] = {
1267199,
},
["Forma de cuervo aterrador"] = {
1268774,
},
["Forma de araña"] = {
1268815,
},
["Forma de truenagarto"] = {
1268826,
},
["Bosque Ventarrosombra de Zephras"] = {
1268954,
},
["Azotasueño"] = {
1269045,
1269931,
},
["Convocar los espíritus"] = {
1269047,
1269509,
1269510,
1269910,
},
["Asimilación"] = {
1269048,
1269525,
1269558,
1269573,
1269933,
},
["Prototipo de recalibrador"] = {
1269140,
},
["Forma salvaje"] = {
1269150,
},
["Transportador del Monte Hyjal"] = {
1269351,
},
["Fallo del transportador a Monte Hyjal"] = {
1269353,
},
["Cyclone Teleport Spawn VFX"] = {
1269456,
},
["Portal a Valanaar"] = {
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
["Pluma de reserva"] = {
1269581,
1269582,
},
["Chirrido aterrador"] = {
1269585,
},
["Laceración temible"] = {
1269603,
},
["Tumba de seda"] = {
1269772,
},
["Arremetida salvaje"] = {
1269864,
1269865,
1269874,
},
["Azote salvaje"] = {
1269868,
1269877,
},
["Tormenta de polvo"] = {
1269929,
},
["Corona de los cielos"] = {
1269934,
},
["Vigor de almas"] = {
1269940,
1269945,
1270187,
},
["Ceniza vil"] = {
1269955,
1308718,
},
["Aguanieve"] = {
1269960,
},
["Sol agostador"] = {
1269962,
},
["Viento huracanado"] = {
1269966,
},
["Piedra cargada"] = {
1270060,
},
["Desgarralmas"] = {
1270099,
},
["[DNT] Illusion"] = {
1270104,
1270105,
},
["Confalón de la Alianza"] = {
1270173,
},
["Agonía lazorraíz"] = {
1270257,
},
["Leer nota"] = {
1270518,
},
["Recoger nota"] = {
1270590,
},
["(DNT) Mana Regen"] = {
1270623,
1270631,
},
["Sueño inestable"] = {
1270643,
1270810,
},
["Despertar sin sueños"] = {
1270648,
},
["Grieta furiosa"] = {
1270825,
},
["¡Pollificación!"] = {
1270942,
1270943,
1270944,
},
["(DNT) Linken' Boots of Iron"] = {
1270957,
1289413,
},
["Zarzas aplastantes"] = {
1271002,
},
["(DNT) Crushing Bramble Cosmetic Dummy"] = {
1271010,
},
["Planeando por el aire"] = {
1271019,
1271020,
},
["Mecanismo atascado"] = {
1271044,
},
["Rastreador de hombre sigiloso"] = {
1271280,
},
["Test Dissolve"] = {
1271393,
},
["Protección de marca lunar"] = {
1271412,
},
["Falsificar libranza de fabricante"] = {
1271424,
},
["Búsqueda periódica de Marca lunar"] = {
1271427,
},
["(DNT) Ancient Wisp Test Spawn Visuals"] = {
1271430,
},
["(DNT) Ancient Wisp Test Mount Vehicle"] = {
1271443,
},
["Protección de marca umbría"] = {
1271565,
},
["Filón de cobre"] = {
1271688,
},
["Minar filón"] = {
1271691,
1278115,
},
["(DNT) Fog of War Visual"] = {
1271819,
},
["Golpe repulsivo"] = {
1271844,
},
["Súplica a las nieblas"] = {
1271853,
1315307,
},
["Neblina renovadora"] = {
1271864,
1271865,
1289927,
},
["Agonía torturadora"] = {
1271866,
1271868,
},
["Extrayendo"] = {
1272073,
},
["Filón de estaño"] = {
1272212,
},
["Filón de plata"] = {
1272213,
},
["Filón de hierro"] = {
1272214,
},
["Filón de oro"] = {
1272215,
},
["Filón de mitril"] = {
1272216,
},
["Filón de veraplata"] = {
1272217,
},
["Filón de hierro negro"] = {
1272218,
},
["Filón de torio"] = {
1272219,
},
["Filón de torio enriquecido"] = {
1272220,
},
["Filón de torio pesado"] = {
1272221,
},
["Hierba enorme"] = {
1272222,
},
["Recolectando hierba"] = {
1272223,
},
["Flor de paz"] = {
1272224,
},
["Hojaplata"] = {
1272274,
},
["Raíz de tierra"] = {
1272275,
},
["Marregal"] = {
1272340,
},
["Brezospina"] = {
1272343,
},
["Alga estranguladora"] = {
1272356,
},
["Lazo eterno"] = {
1272366,
1272371,
1272446,
1272447,
},
["Hierba cardenal"] = {
1272367,
},
["Acérita salvaje"] = {
1272368,
},
["Musgo de tumba"] = {
1272369,
},
["Sangrerregia"] = {
1272370,
},
["Vidarraíz"] = {
1272417,
},
["Pálida"] = {
1272418,
},
["Espina de oro"] = {
1272419,
},
["Mostacho de Khadgar"] = {
1272420,
},
["Invernalia"] = {
1272436,
},
["Flor de fuego"] = {
1272490,
},
["Loto cárdeno"] = {
1272492,
},
["Solea"] = {
1272494,
},
["Champiñón fantasma"] = {
1272495,
},
["Sansam dorado"] = {
1272496,
},
["Carolina"] = {
1272529,
},
["Hojasueño"] = {
1272530,
},
["Salviargenta de montaña"] = {
1272531,
},
["Gromsanguina"] = {
1272532,
},
["Lluvia de flechas"] = {
1272591,
1272594,
1272606,
1323240,
1323243,
},
["Quitar atuendo transfigurado"] = {
1272615,
1283375,
},
["Loto negro"] = {
1272651,
},
["Flor de plaga"] = {
1272655,
},
["Lágrimas de Arthas"] = {
1272660,
},
["Setelo"] = {
1272665,
},
["Hojapesadilla"] = {
1272737,
},
["Salvia demoníaca"] = {
1272739,
},
["Disparo cargado"] = {
1272771,
},
["Montar hipogrifo"] = {
1272829,
1284191,
},
["Salto de tormenta"] = {
1272959,
},
["Estofado sustancioso"] = {
1273320,
},
["Generic Ping"] = {
1273316,
},
["Recolección"] = {
1273960,
},
["Teletransporte a Crestagrana"] = {
1275834,
},
["Teletransporte a Garganta Negro Rumor"] = {
1275867,
},
["Charco de sangre"] = {
1276042,
1276061,
},
["Pervertir"] = {
1276379,
},
["Pescar con lanza"] = {
1276429,
},
["Descanso"] = {
1276442,
1276443,
1286090,
1321861,
1331671,
},
["(DNT) Burned Cosmetic"] = {
1276963,
},
["Hierba en crecimiento"] = {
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
["Criatura sin regeneración de salud"] = {
1277093,
},
["Derrotado"] = {
1277095,
},
["(DNT) Spawn Visuals"] = {
1277222,
1289279,
},
["Cebo de pesca"] = {
1277246,
},
["La llamada del agua"] = {
1277346,
1277347,
},
["Gracia divina"] = {
1277387,
},
["[DNT] Ping Scouts"] = {
1277397,
},
["Baluarte profano"] = {
1277405,
1277406,
},
["Destello desconcertante"] = {
1277662,
},
["Plan de contingencia"] = {
1277663,
},
["Coral Visual Test"] = {
1277636,
},
["Sepultar"] = {
1287813,
},
["Jardinería"] = {
1278062,
},
["Artículos de pesca"] = {
1278067,
},
["Curtido"] = {
1278068,
},
["Cantar"] = {
1278201,
1281639,
1281640,
},
["Portal cielonato a Dalaran"] = {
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
["Purificación de brebajes"] = {
1279600,
},
["[DNT] Concoction Enrage"] = {
1279601,
},
["Herida de gravedad"] = {
1279970,
},
["Llevar herramienta"] = {
1280322,
},
["Pesca inusual"] = {
1280341,
},
["Pesca rara"] = {
1280342,
},
["Marcar multitud"] = {
1280532,
},
["Apuntes sobre armas de Trevan"] = {
1280553,
},
["Tomar herramienta del zorro"] = {
1280586,
},
["Delicia para la jabalí"] = {
1280662,
},
["¡Por Pedreg'ok!"] = {
1280856,
},
["Campeón de la Arena del Arconte de Sangre"] = {
1280857,
},
["Disipar sombra"] = {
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
["Dar botín"] = {
1281645,
},
["Guía natural"] = {
1281744,
},
["Recién enredado"] = {
1281887,
},
["Mechón de Renalard"] = {
1282189,
},
["Fijar salud al 50%"] = {
1282422,
},
["Terciopelo de Kala'th"] = {
1282429,
},
["Bigote de Shalla'kal"] = {
1282430,
},
["Cielo"] = {
1282448,
},
["Resiliencia antinatural"] = {
1282495,
},
["Marcar aprendiz de Farholde"] = {
1282510,
},
["Nadar"] = {
1282571,
},
["Legacy System - Create Trait Config"] = {
1282612,
},
["Injertar semillas"] = {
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
["Obtener reliquia"] = {
1282793,
},
["Colocando"] = {
1282951,
},
["Rastreo de carne"] = {
1283098,
},
["Regañado"] = {
1283101,
},
["Hoguera cercana"] = {
1283391,
},
["DEBUG - Projected Texture"] = {
1283620,
},
["Desencantamiento mejorado"] = {
1283701,
},
["Vínculo oscuro"] = {
1283792,
},
["Humo vil"] = {
1283793,
},
["Gorro de cocinero"] = {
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
["Que los hay, los hay"] = {
1283919,
},
["Portal a Ventormenta"] = {
1284040,
1284041,
1330425,
},
["Invocar hipogrifo"] = {
1284169,
1284194,
1284195,
},
["Forzar a invocador a montar en vehículo"] = {
1284192,
},
["Eyectar a todos los pasajeros"] = {
1284193,
},
["Pisotón pesado"] = {
1284381,
},
["[DNT] Death of Jereman"] = {
1284385,
},
["Estasis"] = {
1284450,
},
["Bandera de las Islas Lanza Negra"] = {
1284560,
},
["Recoger savia zancarboleda"] = {
1284659,
},
["Esfuerzo intenso aplicado"] = {
1285704,
1299525,
},
["Presiona el botón"] = {
1285824,
},
["Montar zancavientos"] = {
1285849,
1285853,
},
["Bajo acecho..."] = {
1285903,
},
["Cargar guja"] = {
1285919,
1285922,
},
["Viento aullador"] = {
1285990,
1286338,
},
["Disparo incendiario"] = {
1285992,
},
["Revitalización"] = {
1286044,
1290042,
},
["Rugido potenciado"] = {
1286052,
},
["Ghost Visual"] = {
1286118,
1298827,
1299248,
},
["Luz azul"] = {
1286121,
},
["Efecto de portal: Sueño Esmeralda"] = {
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
["Un montón de amor"] = {
1286580,
},
["Estado de gesto: Bailar"] = {
1286582,
},
["Ladrido de bienvenida"] = {
1286599,
},
["Ataque de tiburón"] = {
1286850,
1323184,
},
["[DNT] Enraged Hyjal Owl"] = {
1287051,
},
["¡Atrapado por la red!"] = {
1287080,
},
["Arrojar semillas encantadas"] = {
1298325,
},
["Restablecer talentos"] = {
1287171,
},
["[DNT] Spirit of the Stag"] = {
1287329,
},
["Bengala de azufre"] = {
1287455,
},
["[DNT] Give loot"] = {
1287541,
},
["Utilizado"] = {
1287573,
1323390,
},
["Posesión inestable"] = {
1287664,
},
["En descanso"] = {
1287672,
},
["Gemido perforador"] = {
1287735,
},
["(DNT) Moonbeam Cosmetic"] = {
1287760,
},
["Agua bendita"] = {
1287773,
},
["Evasión sobrenatural"] = {
1287801,
},
["Sangre de la madre de linaje"] = {
1287808,
},
["Furia de Puño Negro"] = {
1287839,
1301922,
},
["Ojo de la bestia"] = {
1318846,
},
["[DNT] Summon Forlorn Ghost"] = {
1287973,
},
["Manual de transición de fase"] = {
1288007,
1288008,
},
["[DNT] Summon Enraged Ghost"] = {
1288047,
},
["Atasueños"] = {
1288099,
},
["Letrero de prueba"] = {
1288105,
},
["[DNT] Quercus Nearby Aura"] = {
1288136,
},
["[DNT] Quercus Nearby Focus"] = {
1288142,
},
["Letrero de habilidad comercial orca"] = {
1288242,
1288243,
1288244,
1288245,
1288246,
1288247,
1288248,
},
["Letrero de habilidad comercial enana"] = {
1288249,
1288250,
1288251,
1288252,
1288253,
1288254,
1288255,
},
["Guja"] = {
1288471,
1289449,
},
["Fuerza de la luna"] = {
1288479,
},
["Guja giratoria"] = {
1288524,
},
["Chakram"] = {
1288525,
},
["Chakram en órbita"] = {
1288536,
},
["Florecer"] = {
1328621,
},
["[DNT] Anim Replacement Template"] = {
1288700,
},
["[DNT] Anim Replacement Despawn -> Stand"] = {
1288702,
},
["EAS Sin IA. Reevaluar"] = {
1288899,
1289999,
},
["Comunión esmeralda"] = {
1289121,
1289122,
1289123,
1289124,
},
["Forma felina temible"] = {
1289136,
},
["Rugido poderoso"] = {
1289145,
},
["Enraizado"] = {
1289249,
},
["Empalado"] = {
1289250,
},
["Lanzamiento de roca"] = {
1289255,
1289256,
1289292,
},
["Transmutar: Cristal de poder rojo en cristal de poder azul"] = {
1289305,
},
["Punto interesante"] = {
1289425,
},
["El Enano Borracho"] = {
1289428,
},
["Fijar salud"] = {
1289429,
},
["Fusión de las sombras"] = {
1289453,
1294462,
1307132,
1310023,
},
["Establece un 1% de PS"] = {
1289484,
},
["[DNT] Lion Summon Trigger"] = {
1289489,
},
["Cuervo tormentoso"] = {
1289537,
1294212,
},
["Rugido"] = {
1289610,
1310251,
},
["Sostener dinamita"] = {
1289655,
},
["Bestia fantasmal"] = {
1289894,
},
["Recuperándose"] = {
1290013,
},
["Loa Ghost Visual"] = {
1290105,
},
["Favor de By'zaali"] = {
1290120,
},
["[DNT] Can Have By'zaali's Favor"] = {
1290186,
},
["[DNT] Emote State - Dance"] = {
1290188,
1297594,
},
["Campamento"] = {
1290211,
1328862,
1304323,
1308027,
1308302,
1310090,
1327906,
},
["Sangrado"] = {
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
["Llamar guardias"] = {
1290481,
},
["Traslado"] = {
1290782,
},
["Dedos ágiles"] = {
1290800,
},
["Hipogrifo"] = {
1290955,
1290959,
},
["Spawn Cosmetics"] = {
1291225,
},
["Desarmar objeto"] = {
1291345,
},
["Pólvora explosiva de seforio"] = {
1297356,
},
["Beast Slaying 06"] = {
1291542,
},
["¡Reanimado!"] = {
1291545,
},
["Crear toxina"] = {
1291562,
},
["Falla de maná inestable"] = {
1291644,
1291646,
1291647,
},
["Herbalism 02"] = {
1291715,
},
["Abrazo de la víbora"] = {
1291796,
1291797,
},
["Veneno onírico"] = {
1291807,
},
["Abrazo reciente"] = {
1291816,
},
["Viento arremolinado"] = {
1291834,
},
["Mining 02"] = {
1291901,
},
["Matanza de elementales 09"] = {
1291904,
},
["Placas de oro"] = {
1291908,
},
["Parcialmente digerido"] = {
1291928,
},
["Matanza de humanoides 15"] = {
1292025,
},
["Golpe enrevesado"] = {
1292028,
1292029,
},
["Aumentar daño con hechizos contra elementales 9"] = {
1292069,
},
["Matanza de humanoides 12"] = {
1292213,
},
["Cambio de forma"] = {
1292419,
},
["Asesino de no-muertos 24"] = {
1292556,
},
["Cobro de deudas"] = {
1292598,
},
["Corazón herido"] = {
1292648,
},
["Increase Threat All 03"] = {
1292685,
},
["Increase Threat All 04"] = {
1292686,
},
["Aumenta 9 p. el daño Arcano y de las Sombras"] = {
1292705,
},
["Cortocircuito"] = {
1292781,
},
["Recuerdo de la niebla"] = {
1293689,
},
["Disparo de hidra"] = {
1293020,
},
["Sigilo 15"] = {
1293070,
},
["Leotardos"] = {
1293168,
},
["Guantes, sobrehombros o botas"] = {
1293184,
},
["Aumentar daño de las Sombras 28"] = {
1293185,
},
["[DNT] Ping Quest Credit"] = {
1293189,
},
["Aumentar daño con hechizos contra no-muertos 16"] = {
1293190,
},
["Invocar halcón"] = {
1293241,
1293248,
1293525,
1293526,
1293527,
1312637,
1312639,
},
["Durabilidad de guardián"] = {
1293345,
},
["Habilidad en sastrería +8"] = {
1293354,
},
["Remojo de paño rúnico"] = {
1293358,
},
["Purificar corazón"] = {
1293515,
},
["Mandar centinela"] = {
1293361,
},
["Especialización en brazales"] = {
1293393,
},
["Especialización en guantes"] = {
1293394,
},
["Especialización en cinturones"] = {
1293395,
},
["Especialización en botas"] = {
1293396,
},
["Matanza de humanoides 24"] = {
1293424,
},
["Asesino de no-muertos 27"] = {
1293455,
},
["Amor rudo"] = {
1293483,
},
["Hunter Guardian Hawk Pet Scaling 01"] = {
1293586,
},
["Redención mejorada"] = {
1293630,
},
["Resurrección mejorada"] = {
1293631,
},
["Espíritu ancestral mejorado"] = {
1293635,
},
["Piedra de alma mejorada"] = {
1293641,
},
["Renacer mejorado"] = {
1293644,
},
["Idiomas"] = {
1293657,
},
["Guardián Escarlata"] = {
1293671,
1293672,
},
["Luz enfurecedora"] = {
1293673,
1293674,
},
["¡Ataque de tiburón!"] = {
1293682,
},
["Marca demoníaca"] = {
1293695,
1293699,
},
["Matanza de bestias 9"] = {
1293711,
},
["Pericia en armadura"] = {
1293712,
},
["(DNT) Mist Cosmetic Visual Aura"] = {
1293719,
1293727,
1293735,
},
["Guardia reciente"] = {
1293734,
},
["Sombreador"] = {
1307399,
1311891,
},
["Emanación de niebla"] = {
1293801,
},
["Matanza de humanoides 27"] = {
1293802,
},
["(DNT) Mist Stealth"] = {
1293804,
},
["Ecos de los iracundos"] = {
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
["Péndulo de fatalidad"] = {
1293885,
1293886,
},
["Carga feroz"] = {
1293940,
},
["(DNT) Water Ripples"] = {
1293978,
},
["Consumir energías viles"] = {
1302937,
},
["Noche eterna"] = {
1293987,
1323994,
1331002,
},
["Matanza de elementales 15"] = {
1294021,
},
["Mining 04"] = {
1294032,
},
["Mining 03"] = {
1294034,
},
["Garra de loto"] = {
1294053,
},
["Obsidiana blanca"] = {
1294058,
},
["Centinela de piedra"] = {
1294065,
},
["Ferocidad de los Piel de Corteza"] = {
1294071,
},
["Aumentar daño por Naturaleza 64"] = {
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
["Enseñanzas de los fúrbolgs"] = {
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
["Flecha perdida en el tiempo"] = {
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
["Maestría de oso temible"] = {
1294199,
},
["Maestría felina"] = {
1294204,
},
["Tim's Test Dummy Aura"] = {
1294206,
},
["Guja lunar"] = {
1294213,
},
["Bote de remos"] = {
1294246,
1294248,
},
["Refuerzos farraki"] = {
1294340,
1294343,
},
["Aumentar daño por Naturaleza 66"] = {
1294427,
},
["Convicción regia"] = {
1294510,
},
["Avistador"] = {
1294613,
},
["Represurización"] = {
1294740,
},
["QA Tabardo del dado cargado"] = {
1294788,
},
["Busca la alimañera"] = {
1294946,
},
["Tyler Test Imbue"] = {
1295197,
},
["Localizador de sacerdote con paracaídas"] = {
1295661,
},
["Furia con plumas"] = {
1295279,
},
["Test Spell"] = {
1297909,
},
["Invocar festín"] = {
1295308,
},
["Escopeta de truhan de Bahía del Botín"] = {
1295313,
},
["Verificación de reinicio"] = {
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
["Aumento de la obtención de honor en CB"] = {
1295622,
},
["Anclar aquí"] = {
1295626,
},
["Reputación de las Islas Lanza Negra - Asaltantes Lanza Negra"] = {
1295629,
},
["Reputación de las Islas Lanza Negra - Fuerza Expedicionaria de Theramore"] = {
1295630,
},
["Invocar huevo de pollo salvaje"] = {
1295739,
},
["Analizar pergamino"] = {
1296017,
1309965,
1309973,
1310029,
1310030,
},
["Cuerda"] = {
1296059,
},
["Oveja capturada"] = {
1296072,
1296076,
1328261,
},
["¡Oveja capturada!"] = {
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
["Invocar destrero renegado"] = {
1296537,
},
["Erupción de lava"] = {
1296959,
1297001,
},
["Llegada de la nave aérea"] = {
1297028,
},
["Fallo de comprensión"] = {
1297068,
},
["Fundido a negro"] = {
1297328,
},
["Decharge Other"] = {
1297626,
},
["Teletransporte a: Dalaran"] = {
1297660,
},
["Test"] = {
1297670,
},
["Tormenta de hélices"] = {
1297967,
},
["Pergamino robado"] = {
1297803,
},
["Enfriamiento"] = {
1297872,
},
["Transformación: trabajador del muelle con bolsa"] = {
1297958,
},
["Asesino de no-muertos 18"] = {
1298225,
},
["Sobrehombros con forma de piedra"] = {
1298231,
},
["Invocar guardia de la Guarida"] = {
1298427,
},
["Matanza de humanoides 30"] = {
1298478,
},
["Reducción de toda amenaza 3"] = {
1298504,
},
["Asesino de no-muertos 9"] = {
1298519,
},
["Aumentar daño de las Sombras 88"] = {
1298520,
},
["Susurros delirantes"] = {
1298593,
},
["Miasma hediondo"] = {
1298671,
1298672,
},
["Aumentar daño con hechizos contra no-muertos 11"] = {
1298722,
},
["(DNT) Inactive Cosmetic Aura"] = {
1298757,
},
["Comenzar ritual"] = {
1298774,
1298802,
},
["Fabricar en el banco"] = {
1298776,
},
["Espíritu en descomposición"] = {
1298841,
1298845,
1298847,
},
["Resistencia real"] = {
1298874,
},
["Vientos energizantes"] = {
1299003,
},
["Vientos susurrantes"] = {
1299005,
},
["Romper maldición"] = {
1299026,
},
["Disparo BB"] = {
1299094,
},
["Puntuación de rifle de aire comprimido"] = {
1299098,
},
["Colapso celestial"] = {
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
["Comer pezricos"] = {
1299291,
},
["(DNT) Spirit Shrink Cosmetic"] = {
1299292,
1299293,
},
["Carga tormentosa"] = {
1299303,
1299306,
},
["¡Maestro pescador!"] = {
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
["Puntos de rango"] = {
1299382,
1299383,
1300620,
1300621,
},
["Disparo de puntería mejorado"] = {
1299437,
},
["¡A buscar!"] = {
1299449,
},
["Herboristería 4"] = {
1299552,
},
["Asesino de no-muertos 21"] = {
1299586,
},
["Asesino de no-muertos 42"] = {
1299625,
},
["Probabilidad de golpear aumentada 00.5"] = {
1299734,
},
["Drenaje necrópilo"] = {
1299737,
},
["Increased Critical 1.5 - All"] = {
1299738,
},
["Mallasangre"] = {
1299739,
1299740,
},
["Oleada de hueso de muerto"] = {
1299743,
},
["Aumentar daño con hechizos contra dragonantes 11"] = {
1299754,
},
["[DNT] Node Check"] = {
1300108,
1300151,
},
["Cachiporrazo"] = {
1300211,
},
["DNT Grow Pine Tree Visual"] = {
1300441,
},
["Primer resguardo"] = {
1300692,
},
["Desollado hasta los huesos"] = {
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
["Primer resguardo exitoso"] = {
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
["Salpicadura"] = {
1301106,
},
["Reducción de duración de mecánica: enraizamiento y frenado 20"] = {
1301121,
},
["Rugido de la multitud"] = {
1301123,
1301124,
},
["Increased Hit Chance - Ranged - 02"] = {
1301125,
},
["Crisálida transformadora"] = {
1301168,
1316048,
},
["Figurilla de gato corrupto"] = {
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
["1.60.0 - Objeto - Nivel 1 - Bonificación de pícaro 5P - Eviscerar y Marca mortal"] = {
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
["Anillos de creación"] = {
1301805,
},
["Anillos de encantamiento"] = {
1301806,
},
["Invocar el Viento del Norte"] = {
1301824,
},
["Reunir poder"] = {
1301833,
1319439,
},
["Céfiro travieso"] = {
1301947,
},
["¡Puntapié!"] = {
1301967,
},
["Portar la llama"] = {
1302353,
},
["Aperitivo de sendero"] = {
1302113,
},
["Vientos cargados"] = {
1302127,
},
["Alerta"] = {
1310595,
1326064,
},
["Canalización de maná"] = {
1302350,
},
["Marcha imperial"] = {
1302372,
},
["Protección de tejido de hierro"] = {
1302374,
},
["+8% de velocidad de carrera"] = {
1302376,
},
["Devolver al remitente"] = {
1302378,
1302380,
},
["Se devolvió recientemente"] = {
1302379,
},
["hh10"] = {
1302490,
},
["Estante de biblioteca"] = {
1302502,
},
["Estudiar"] = {
1302508,
1302696,
},
["Géiser de agua"] = {
1302569,
1302578,
1302597,
},
["Sombras trabajadas"] = {
1302698,
1302700,
},
["Corazón salvaje"] = {
1302707,
1302708,
},
["Bestia liberada"] = {
1302711,
1302712,
},
["Momento de valor"] = {
1302720,
1302721,
},
["Conjurar enjambre"] = {
1302759,
1302764,
},
["(DNT) Cosmetic Spawn Spell"] = {
1302762,
},
["Masa aviesa"] = {
1302780,
1302783,
1302785,
},
["Dolor agónico"] = {
1302787,
},
["Ilusión del espejo"] = {
1302834,
},
["Armas de fuego"] = {
1302996,
},
["Armas arrojadizas"] = {
1303009,
},
["Imprimir amenaza por objetivo - Periódico"] = {
1303140,
},
["(DNT) Sabella Cosmetic Equipment"] = {
1303278,
},
["Círculo ritual"] = {
1303315,
1322296,
},
["[DNT] Dark Purple Berry"] = {
1303351,
},
["Lanzar incienso"] = {
1303495,
},
["Filtración de maná"] = {
1303503,
},
["Polimorfia en masa"] = {
1303598,
},
["Bendición de piel de corteza"] = {
1303634,
},
["Arrojar piedra de hogar"] = {
1303755,
},
["Gadgetzan"] = {
1303872,
},
["Rastrear"] = {
1304281,
},
["Visitante"] = {
1304310,
},
["Poder de Ventormenta"] = {
1304678,
},
["Herramientas de excavación almacenadas"] = {
1304806,
},
["Laboratorio de Jorell"] = {
1304941,
},
["Resolución de Allistarj"] = {
1304982,
},
["Ira de Grol"] = {
1304986,
},
["Alma profanada"] = {
1304989,
},
["Atadura de Sevine"] = {
1304998,
},
["Área"] = {
1305136,
},
["Engaño"] = {
1305418,
1305420,
},
["Pasiva engañosa"] = {
1305419,
},
["Engañado"] = {
1305422,
},
["Fragmento de la escama"] = {
1305426,
},
["Llamado de matrona"] = {
1305718,
},
["Llevando poción inestable"] = {
1305943,
1310155,
1320496,
},
["Dar poción"] = {
1305964,
},
["[DNT] Initialize Currency - Class Talent Reset Charges"] = {
1305967,
},
["[DNT] Initialize Currency - Legacy Talent Reset Charges"] = {
1305992,
},
["Fundir torio pesado"] = {
1306126,
},
["Tejeluna"] = {
1306160,
},
["Recupera el amuleto de Mathystra"] = {
1306384,
},
["Amuleto de Mathystra"] = {
1306396,
},
["Arremetida afligida"] = {
1306438,
},
["Reduce la probabilidad de esquivar, bloquear y parar un 100%"] = {
1306455,
},
["Reduce la probabilidad de bloquear y parar un 100%"] = {
1306456,
},
["(DNT) Teleport Corpse"] = {
1306478,
},
["Llama menor"] = {
1306515,
},
["Fardollama"] = {
1306572,
},
["Mortiescarcha"] = {
1306580,
},
["Llama superior"] = {
1306581,
},
["Escarcha superior"] = {
1306582,
},
["Llamar centinela"] = {
1306665,
},
["Hojamaná"] = {
1306613,
1308913,
},
["Eficacia: maná 2"] = {
1306660,
},
["Eficacia: maná 3"] = {
1306662,
},
["Reflexión"] = {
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
["Combate feral"] = {
1306742,
1306798,
},
["Imperturbable"] = {
1306749,
},
["Isla Zephras"] = {
1306762,
},
["Muñeco"] = {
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
["Ira lunar"] = {
1306891,
},
["Abrir botella"] = {
1306860,
},
["Invocar a druida de la Garfa"] = {
1306944,
1307076,
},
["Agrega Invocar a druida de la Garfa"] = {
1306955,
},
["Agregar Invocar"] = {
1306956,
},
["Agregar Invocar a centinela"] = {
1306957,
},
["(DNT) Kathris Timer Dummy"] = {
1306961,
},
["Invocar centinela"] = {
1306964,
1307103,
},
["Aura de relámpagos"] = {
1307007,
},
["Sabiduría de Terenas"] = {
1307068,
},
["(DNT) Wild King Intro Theater"] = {
1307072,
1324222,
},
["Invocar a druida de la Zarpa"] = {
1307075,
1307105,
1307107,
},
["Piedra Goaz"] = {
1307426,
1307433,
1308526,
1308527,
},
["Recompensa"] = {
1307611,
},
["[DNT] Pain"] = {
1307694,
},
["Peso del deber"] = {
1307762,
},
["Corteza de la escama"] = {
1307791,
},
["Robo y Distracción 04 mejorados"] = {
1307944,
},
["Robo y Distracción 05 mejorados"] = {
1307945,
},
["Leotardos de sable de la noche"] = {
1308021,
},
["Flor del alba"] = {
1308024,
},
["Daga invisible"] = {
1308095,
},
["Aumentar daño con hechizos contra dragonantes 53"] = {
1308237,
},
["Carne de garrapútrea maligna"] = {
1308247,
},
["Crear incensario arcano"] = {
1308263,
},
["Dominar voluntad"] = {
1308318,
1310850,
},
["Empujar botín"] = {
1308380,
},
["Hojas envenenadas"] = {
1308473,
},
["Teletranspórtate un ratito"] = {
1308517,
},
["Fabricación"] = {
1308772,
1318922,
},
["Zancos de aguas tranquilas"] = {
1308817,
},
["Título de almirante Velasangre"] = {
1308836,
},
["Señal de viajante"] = {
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
["Cuchillo de hielo"] = {
1308914,
},
["Bendición felina de la sombra silenciosa"] = {
1309054,
1315527,
},
["Destruir plumas de Solescama"] = {
1309120,
},
["[DNT] Can't Be Healed"] = {
1309170,
},
["(DNT) Death Warning"] = {
1309214,
1309245,
},
["Cubrepiernas de llamas reavivadas"] = {
1309243,
},
["Antorcha del guardia nocturno"] = {
1321139,
},
["Invocar tarántula superior"] = {
1309513,
},
["Sandalias desdichadas"] = {
1309549,
},
["[DNT] Play Sound - Spawn Virulent Blood"] = {
1309588,
},
["Espíritu vivo"] = {
1309631,
},
["Engendrar aventurero Renegado"] = {
1309702,
},
["Punzón de hacha"] = {
1309718,
1309719,
},
["Aceleración"] = {
1309761,
1309765,
},
["Contagio devorador"] = {
1309950,
},
["Poder de la Luz"] = {
1309969,
},
["Investigar"] = {
1310041,
},
["Canal de las Sombras"] = {
1310046,
},
["Muerte temprana"] = {
1310076,
},
["Hoja suelta de Talaclaros"] = {
1310167,
},
["Maestría táctica"] = {
1310185,
},
["Set Health % (Uses Override Points) (No Health Regen)"] = {
1310193,
},
["Golpe de lanza"] = {
1310222,
},
["Maldición del sátiro"] = {
1310285,
},
["Bonus crít. A distancia +02"] = {
1310308,
},
["Vanguardia"] = {
1310317,
},
["[DNT] Greenhouse"] = {
1310338,
1310377,
1310418,
1310429,
1310430,
},
["Humear"] = {
1310387,
},
["(DNT) Flower Aura"] = {
1310424,
},
["Disciplina de superviviente"] = {
1310496,
},
["Exponer presa"] = {
1310532,
1310726,
},
["Golpes cortantes"] = {
1310533,
1310536,
},
["Baile del timador"] = {
1310612,
1310617,
},
["Filo de depredador"] = {
1310627,
},
["Picaduras mejoradas"] = {
1310661,
},
["Puñalada mejorada"] = {
1310710,
},
["Ejecución impecable"] = {
1310711,
},
["Mil cortes"] = {
1310721,
1310723,
},
["Escape rápido"] = {
1310728,
1329282,
},
["Combinar poder"] = {
1310893,
},
["Reverencia"] = {
1310899,
},
["Golpe Sagrado mejorado"] = {
1310902,
},
["Precisión divina"] = {
1310904,
},
["Terreno consagrado"] = {
1310905,
},
["Vigilia de la Luz"] = {
1311601,
},
["[DNT] Test Offhand Hit"] = {
1311022,
},
["Credo de hierro"] = {
1311033,
1311034,
},
["Sentencia santificada"] = {
1311074,
},
["Cruzada"] = {
1311083,
},
["Campeón de la Luz"] = {
1311084,
},
["Árbitro sagrado"] = {
1311087,
},
["Eco de furia"] = {
1311701,
},
["Eco de orden"] = {
1311703,
},
["Eco de rectitud"] = {
1311704,
},
["Eco de justicia"] = {
1311705,
},
["Invocar compañero arcano"] = {
1311947,
},
["Abrir paquete de provisiones"] = {
1312233,
},
["Send Event"] = {
1312416,
},
["Despertar del fuego"] = {
1312934,
},
["Rule of Rage (DND)"] = {
1313291,
1322574,
},
["Sello de furia mejorado"] = {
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
["Sello de rompededos"] = {
1318084,
},
["Increased Critical 1 - All - Gladiator Set"] = {
1314795,
},
["Espíritu de Eskhandar"] = {
1314828,
1314829,
},
["Bendecido por el gran espíritu felino."] = {
1314842,
},
["Júbilo festivo"] = {
1315217,
1315218,
},
["Actualizar interacciones"] = {
1323764,
1331408,
},
["Crear atractor elemental"] = {
1315283,
},
["Toque de luna"] = {
1315330,
},
["Bendecido por el gran espíritu felino natoviento"] = {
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
["Grito de aullador"] = {
1315767,
},
["Daño con el tiempo pasivo"] = {
1315859,
},
["Embatido"] = {
1317450,
1317472,
},
["Cosmetic - Sleep Zzz"] = {
1316379,
},
["Putrefacción muculenta"] = {
1316387,
1316388,
},
["Veneno de las Tierras Altas"] = {
1316489,
},
["Disparo"] = {
1316579,
},
["Empujón de gancho"] = {
1316612,
},
["Marca mortal"] = {
1316709,
1325756,
1325757,
1325758,
},
["Desconocido"] = {
1316872,
1317256,
},
["Letanía de la Luz"] = {
1317006,
1317007,
},
["Me estás haciendo enojar"] = {
1317039,
},
["Furioso"] = {
1317040,
},
["Patada de zancudo"] = {
1317257,
},
["Reacción a la fuerza"] = {
1317478,
},
["Encender lámpara"] = {
1317591,
},
["Brújula de Smotts"] = {
1317849,
},
["Lectura"] = {
1317755,
},
["[DNT] Shadow Infusion"] = {
1317830,
},
["[DNT] Cage"] = {
1318022,
},
["Inspección de Lydros"] = {
1318110,
},
["Conmocionado"] = {
1318185,
},
["Velocidad en Kalimdor"] = {
1318244,
},
["Teletransporte al Salón Púrpura"] = {
1318270,
},
["Teletransporte a la Ciudadela Violeta"] = {
1318287,
},
["[DNT] Create Item"] = {
1318301,
1318304,
},
["Gemas de maná"] = {
1318827,
},
["Mod de probabilidad de golpe de criatura"] = {
1318987,
},
["Flechas"] = {
1319092,
},
["DNT Green Glow"] = {
1319114,
},
["Vibración de pantalla"] = {
1319201,
},
["Mod de probabilidad de golpe con hechizos de criatura"] = {
1319206,
},
["Formas de druida"] = {
1319289,
},
["Auras druídicas"] = {
1319309,
},
["Iniciar duelo"] = {
1319355,
},
["Luna menguante"] = {
1319382,
},
["Celeridad de criaturas modificada"] = {
1319446,
},
["Regalo misterioso festivo"] = {
1319456,
},
["Actitudes"] = {
1319507,
},
["Tumbalíseas"] = {
1319539,
},
["Estasis esmeralda"] = {
1319611,
1319623,
1328749,
},
["Maldiciones"] = {
1319652,
1319669,
},
["[DNT] Cosmetic Nature Channel"] = {
1319666,
},
["Azotes"] = {
1319759,
},
["Me quiere..."] = {
1320096,
},
["No me quiere..."] = {
1320097,
},
["¡Me quiere!"] = {
1320105,
},
["No me quiere"] = {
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
["Iluminación cosmética"] = {
1320512,
1287127,
},
["Conjurar protector del pilar"] = {
1320904,
},
["Recolectar datos"] = {
1320971,
},
["Espíritus de lobos"] = {
1321197,
},
["Moneda de plata brillante"] = {
1321323,
},
["Crear activador de área"] = {
1321449,
},
["Succionar la tumba"] = {
1321558,
1321560,
},
["Evasivo"] = {
1321572,
},
["Alivio podrido"] = {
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
["Tumba recién succionada"] = {
1322311,
},
["Poder cambiante"] = {
1322605,
},
["Captura"] = {
1322629,
},
["Poder cambiante mejorado"] = {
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
["Sellos"] = {
1323522,
},
["[DNT] Collapse"] = {
1323526,
},
["Kill Credit"] = {
1323548,
1323657,
},
["Tótems de tierra"] = {
1323772,
1323823,
},
["Tótems de aire"] = {
1323825,
},
["Tótems de fuego"] = {
1323844,
1323849,
},
["Tótems de agua"] = {
1323858,
1323859,
},
["[DNT] Generic Reset"] = {
1323958,
1323959,
},
["Precisión furiosa"] = {
1323963,
},
["Ira persistente"] = {
1323964,
1323965,
1323966,
},
["Bebesangre"] = {
1323967,
1323968,
1323969,
},
["Aspectos"] = {
1324056,
},
["Determinación de Krol'dok"] = {
1324296,
1324298,
},
["Dominio de ogro"] = {
1324308,
1324309,
1324682,
},
["Resistencia a lo Arcano aumentada 5"] = {
1324311,
},
["Meditación violeta"] = {
1324315,
1324318,
},
["Invocar elemental de arcano"] = {
1324322,
1324323,
},
["Silenciado: Patada"] = {
1324485,
},
["Fuerza irresistible de Defias"] = {
1324683,
1324684,
},
["Módulo de asistencia"] = {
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
["Máscara de orco"] = {
1325081,
},
["[DNT] Boosted Rest"] = {
1325299,
},
["Forma perfeccionada"] = {
1325508,
},
["Forma mejorada"] = {
1325509,
},
["Enjambre fúngico"] = {
1325543,
},
["Florecimiento fúngico"] = {
1325556,
},
["Reducción de tiempo de reutilización"] = {
1325739,
},
["Llamar a guardia"] = {
1325753,
1325754,
},
["Desterrado"] = {
1325755,
},
["Te observan"] = {
1325762,
},
["Rechazo"] = {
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
["Llamar a Gnolls"] = {
1325893,
},
["Aparición de Samuro"] = {
1325971,
},
["Embate en el suelo"] = {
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
["Invocar elemental arcano"] = {
1326099,
},
["Inspiración oscura"] = {
1326159,
},
["Lanzamiento de IA"] = {
1326235,
},
["Canal de las sombras"] = {
1326368,
1326522,
},
["(DNT) Add Threat"] = {
1326850,
},
["Victoria"] = {
1326896,
},
["(DNT) Immol'thar Encounter Record Aura"] = {
1327009,
},
["Hambre..."] = {
1327064,
},
["Aura estética"] = {
1327211,
},
["Descarga arcana"] = {
1327505,
},
["Ultra Hogger"] = {
1327926,
},
["Giga Hogger"] = {
1327961,
},
["Hogger Cósmico"] = {
1327963,
},
["¡Ding!"] = {
1328022,
},
["Carga"] = {
1328028,
1283073,
},
["Eco de luz"] = {
1328198,
},
["Eco de sabiduría"] = {
1328206,
},
["Llamas violetas"] = {
1328362,
1328364,
1328367,
1328371,
1328375,
1328376,
1328377,
},
["Ahuyentar el mal"] = {
1328370,
},
["[DNT] Quest Cleanup"] = {
1328389,
},
["Escudo juramentado"] = {
1328544,
1328551,
},
["Estoicismo"] = {
1328546,
},
["Luz infinita"] = {
1328550,
},
["Vinculación sagrada"] = {
1328569,
},
["Disciplina depredadora"] = {
1328613,
},
["[DNT] Hunter Pet Scaling (Old Testing Backup)"] = {
1328676,
},
["Presto"] = {
1328825,
1328826,
1328827,
1328829,
1330741,
1330746,
1330763,
1330765,
},
["Agua hirviendo"] = {
1328846,
},
["Ceguera de amor"] = {
1328906,
},
["Salpicadura de sangre"] = {
1329256,
},
["Compostura"] = {
1329265,
},
["Destello de acero"] = {
1329284,
},
["Cuchillo de bota"] = {
1329285,
1329286,
},
["Golpes temerarios"] = {
1329554,
1329555,
},
["Portal a Auberdine"] = {
1330423,
},
["Portal a Costasur"] = {
1330426,
},
["Portal a Theramore"] = {
1330427,
},
["Portal a Menethil"] = {
1330428,
},
["Portal a Grom'gol"] = {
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
["Marcador arcano"] = {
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
["Profundidades frígidas"] = {
1313978,
1313983,
},
["Lágrima de angustia"] = {
1314294,
},
["Empuñar a Eluvi'tor"] = {
1314917,
},
["Vinculación"] = {
1314923,
1314931,
},
["Invoca al espíritu antiguo"] = {
1314956,
},
["Create Item"] = {
1314986,
},
["Sabiduría antigua"] = {
1315056,
1315067,
1315088,
},
["Marcar mascota"] = {
1315246,
},
["Manada de lobos espectrales"] = {
1322724,
1323449,
1323877,
},
["Espíritu de la manada de lobos espectrales"] = {
1323476,
1323902,
1323903,
},
["[DNT] Summon Spectral Wolf"] = {
1323493,
},
["Renuncia al llamado"] = {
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
["Tienda de aventurero"] = {
1325147,
},
["Periódico de mascota de duelo"] = {
308853,
},
["Bell Turned On Dummy"] = {
1240568,
},
["Ilusión"] = {
1267176,
},
["¡Intrusos!"] = {
1271419,
},
["Paso de las sombras"] = {
1271753,
},
["Garrote doloroso"] = {
1271761,
},
["Revelar forma"] = {
1275847,
},
["Orden: ¡Mordedura!"] = {
1277741,
},
["Giro desgarrador"] = {
1280011,
1296130,
},
["Cumplimiento forzoso"] = {
1280081,
1280082,
1280085,
},
["Orden: ¡Matar!"] = {
1282076,
1282082,
},
["Furia de Mugg"] = {
1282386,
1282387,
},
["Conjunto de mazas"] = {
1282393,
},
["Conjunto de mazas grandes"] = {
1282394,
},
["Embate aplastante"] = {
1282396,
1282397,
},
["Embate monstruoso"] = {
1282504,
},
["Juramento inmortal"] = {
1282511,
},
["Golpe putrefacto"] = {
1282517,
1282519,
},
["Arpón"] = {
1282615,
1282659,
1282746,
1282753,
},
["Sumergir"] = {
1282845,
},
["Rito sangriento"] = {
1282921,
1283033,
},
["Descarga de sangre"] = {
1283034,
1290947,
},
["Inundación"] = {
1283233,
1283234,
1283237,
1283238,
1283241,
},
["Presencia horripilante"] = {
1283347,
1283348,
},
["Navis Mortis"] = {
1283527,
1283531,
},
["Ritual profano"] = {
1283586,
},
["¡Tirar dados!"] = {
1283849,
},
["Cerveza de sal marina"] = {
1283854,
},
["Conflagración brillante"] = {
1283855,
},
["Recolección de información"] = {
1285368,
},
["Haciendo \"guardia\""] = {
1285369,
},
["Comiendo"] = {
1287151,
},
["Amenazante"] = {
1287360,
},
["Carga de tres cuernos"] = {
1287876,
1287879,
},
["Conjurar espíritu"] = {
1289213,
1289276,
1289302,
},
["Alma drenada"] = {
1289280,
},
["Embate poderoso"] = {
1290463,
},
["Chirrido sónico"] = {
1290464,
},
["Selección de cristal"] = {
1290472,
},
["Potenciación"] = {
1290818,
1290819,
1290822,
1290823,
},
["Potenciado por pilón"] = {
1290858,
},
["(DNT) Primeval Elemental Freeze Self"] = {
1290868,
},
["(DNT) Drowned City Pearl Channel Visuals"] = {
1291446,
},
["Interrumpir barrera"] = {
1291448,
1299337,
},
["Germinar"] = {
1291517,
},
["Regénesis"] = {
1291672,
1310146,
1310148,
1310151,
},
["Buscar jugadores"] = {
1295543,
},
["(DNT) Beam Visuals"] = {
1300699,
},
["(DNT) Unstable Components Cosmetic Aura"] = {
1300979,
},
["Componentes inestables"] = {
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
["Esencia reconstituyente"] = {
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
["Transmutación azul"] = {
1308151,
1308215,
},
["Transmutación roja"] = {
1308153,
1308220,
1308221,
},
["Transmutación amarilla"] = {
1308154,
1308222,
1308223,
},
["Transmutación verde"] = {
1308155,
1308224,
1308225,
},
["Aura azul"] = {
1308171,
},
["Aura roja"] = {
1308172,
},
["Aura amarilla"] = {
1308174,
},
["Aura verde"] = {
1308175,
},
["Infusión azul"] = {
1308216,
},
["Arremetida mortal"] = {
1309189,
},
["Desaturar"] = {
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
