local _, database = ...
if database.expansion ~= "Forever" or database.spellDataLoaded then return end

local spells = {
["Palavra de Revocar Outro"] = {
4,
},
["Suicídio"] = {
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
["Nevasca"] = {
3068,
8428,
},
["Rapidez"] = {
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
["Drenar Mana"] = {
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
["Atordoar"] = {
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
["Portal de Vila d'Ouro"] = {
27,
},
["Teleportar para Vila d'Ouro"] = {
31,
},
["Teleportar para Cerro Oeste"] = {
33,
},
["Teleportar para Floresta do Crepúsculo"] = {
34,
},
["Teleportar para Elwynn"] = {
35,
},
["Pisada de Guerra"] = {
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
["Punhalada pelas Costas"] = {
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
["Aceleração"] = {
28701,
1213971,
1222393,
1222394,
1234792,
1234793,
1309761,
1309765,
},
["Invisibilidade Inferior"] = {
7880,
},
["Vindicação"] = {
9452,
},
["Postura de Defesa"] = {
71,
1612,
7164,
},
["Trombada com Escudo"] = {
72,
1671,
1672,
11972,
},
["Tiro Automático"] = {
75,
1583,
413446,
},
["Casco de Tartaruga"] = {
77,
},
["Golpe Heroico"] = {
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
["Pontos de Vida Baixos"] = {
84,
},
["Andavento"] = {
87,
1630,
},
["Assalto Selvagem"] = {
91,
1666,
},
["Desmembrar"] = {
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
["Rugido Desmoralizante"] = {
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
["Investida"] = {
100,
1283073,
6178,
7370,
7371,
11578,
22911,
24193,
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
["Tropeço"] = {
101,
6772,
},
["Bloqueio"] = {
107,
},
["Evade (DND)"] = {
108,
},
["Spell Deflection (NYI)"] = {
110,
},
["Passo Temporal"] = {
111,
},
["Reflect Magic (TEST)"] = {
112,
},
["Correntes de Gelo"] = {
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
["Queda Lenta"] = {
1317675,
},
["Detectar Invisibilidade"] = {
11649,
},
["Curar Ajudante"] = {
1117,
},
["Renovar"] = {
890,
28807,
},
["Armadura Gélida"] = {
1200,
},
["Corrupção"] = {
1107,
11673,
28829,
},
["Machados de Uma Mão"] = {
196,
15984,
1302994,
},
["Machados de Duas Mãos"] = {
197,
1303007,
},
["Maças de Uma Mão"] = {
198,
1302997,
},
["Maças de Duas Mãos"] = {
199,
1303001,
},
["Armas de Haste"] = {
200,
1303013,
},
["Espadas de Uma Mão"] = {
201,
1847,
1296663,
},
["Espadas de Duas Mãos"] = {
202,
1302939,
},
["Combate Desarmado"] = {
203,
},
["Defesa"] = {
204,
},
["Cajados"] = {
227,
},
["Retardar"] = {
10371,
},
["Charm (TEST)"] = {
260,
},
["Evocar Esqueleto"] = {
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
["Armas de Fogo"] = {
266,
1302996,
},
["Assalto Selvagem II"] = {
302,
1667,
},
["Escudo de Raios"] = {
28821,
},
["Onda Curativa"] = {
538,
1354,
},
["Raízes Enredantes"] = {
1281781,
},
["Imolação"] = {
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
["Expurgar"] = {
1245883,
},
["Escudo da Terra"] = {
409947,
},
["Raio"] = {
531,
1357,
15209,
370102,
},
["Golpe no Rim"] = {
408,
8643,
8644,
27615,
1324474,
1324475,
},
["Couro Sombrio"] = {
2358,
},
["Cadeia de Raios"] = {
1340,
},
["Terremoto"] = {
1348,
19798,
},
["Teleportar para o Monastério"] = {
427,
},
["Teleportar para Arroio da Lua"] = {
428,
},
["Bebida"] = {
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
["Restaurar Mana"] = {
436,
1309726,
},
["Poção de Cura"] = {
3458,
1244433,
1309725,
},
["Teleportar para Abadia de Vila Norte"] = {
442,
},
["Teleportar para o Quartel"] = {
443,
},
["Teleportar para o Farol"] = {
444,
},
["Teleportar para Vila Sombria"] = {
445,
},
["Teleportar para o Cemitério"] = {
446,
},
["Teleportar Arvoroso"] = {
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
["Espinhos"] = {
14104,
},
["Remover Maldição Inferior"] = {
1176,
},
["Reiniciar"] = {
482,
},
["Destravamento de Hadggar"] = {
493,
},
["Proteção Divina"] = {
27778,
},
["Forma de Felino"] = {
499,
768,
5759,
1230314,
1230711,
1309050,
},
["Armadura de Gelo"] = {
506,
},
["Mente Débil II"] = {
1203,
},
["Wyatt Test"] = {
11593,
12565,
},
["Evocar Verme"] = {
518,
25831,
25832,
},
["Lobo Fantasma"] = {
5389,
},
["SPELLDEFENSE (DND)"] = {
522,
},
["Curar Veneno"] = {
8947,
},
["Dissipar Magia"] = {
615,
},
["Vontade Obstinada"] = {
1306,
1307,
1308,
1364,
},
["Impacto Derretido"] = {
425340,
},
["Força Imortal"] = {
1318,
1319,
1320,
1365,
},
["Anular Doença"] = {
540,
},
["Resistência ao Fogo"] = {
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
["Proteção contra Fogo"] = {
874,
},
["Andar sobre a Água"] = {
10665,
1310296,
},
["Espírito Feral"] = {
440631,
1245338,
1245340,
},
["Armadura Espiritual"] = {
935,
1312,
1313,
1314,
2865,
},
["Redenção"] = {
7329,
},
["Desvanecer"] = {
12685,
20672,
},
["Conjurar Comida"] = {
1250,
10146,
10147,
},
["Fogo Interior"] = {
624,
1254,
},
["Palavra Sombria: Dor"] = {
616,
1260,
},
["Prece de Cura"] = {
618,
},
["Maestria em Espadas"] = {
601,
1012,
4287,
},
["Controle Mental"] = {
627,
15690,
},
["Punição Sagrada"] = {
612,
},
["Cura Inferior"] = {
613,
},
["Palavra Sombria: Deixar Escapar"] = {
1281,
1282,
},
["Maldição de Arquimonde"] = {
625,
},
["Impor as Mãos"] = {
28774,
},
["Luz Sagrada"] = {
664,
1027,
1240334,
},
["Escudo Divino"] = {
659,
},
["Sangue Fervente"] = {
6210,
6211,
6212,
},
["Medo"] = {
663,
},
["Língua Comum"] = {
668,
},
["Órquico"] = {
669,
},
["Taurahe"] = {
670,
},
["Darnassiano"] = {
671,
},
["Enânico"] = {
672,
},
["Elixir de Defesa Menor"] = {
7183,
},
["Empunhar Duas Armas"] = {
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
["Seta Sombria"] = {
721,
1089,
1406,
},
["Evocar Diabrete"] = {
1297813,
1297817,
},
["Drenar Vida"] = {
736,
},
["Golpe Zombeteiro"] = {
694,
7400,
7402,
20559,
20560,
21008,
},
["Sono"] = {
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
},
["Seta de Fogo"] = {
7832,
7833,
7834,
7835,
7886,
11764,
11765,
},
["Maldição da Fraqueza"] = {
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
["Evocar Súcubo"] = {
7729,
},
["Emaranhar"] = {
720,
731,
1121,
},
["Debuff Fire Resist (TEST)"] = {
739,
},
["Tranquilidade"] = {
8920,
},
["Pulverizar"] = {
742,
2676,
},
["Teia"] = {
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
["Primeiros Socorros"] = {
3273,
3274,
7924,
10846,
1240927,
1240928,
1240929,
1240930,
},
["Evocar Imagens"] = {
747,
},
["Golpe com Cajado II (Desativado)"] = {
748,
},
["Armadura de Placa"] = {
750,
7109,
},
["Golpe com Cajado (Desativado)"] = {
751,
},
["Golpe com Cajado IV (Desativado)"] = {
752,
},
["Funil de Vida"] = {
11698,
},
["Revés"] = {
769,
780,
1432,
1433,
6253,
6753,
8208,
9754,
9908,
12461,
18103,
27554,
411128,
439512,
1331088,
},
["Fogo Feérico"] = {
784,
1286041,
},
["Dilacerar"] = {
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
["Rejuvenescer"] = {
9842,
9843,
25972,
28716,
1242979,
},
["Forma de Árvore"] = {
22688,
},
["Abolir Magia"] = {
1437,
},
["Patada"] = {
779,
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
},
["Desvencilhar"] = {
781,
14272,
14273,
14344,
},
["Forma de Viagem"] = {
783,
},
["Inicializar Imagens"] = {
794,
},
["Cutilada"] = {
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
["Teleporte Gêmeo"] = {
799,
800,
1217328,
1217333,
},
["Fervor"] = {
445283,
445284,
},
["Exaurir Mana Periódico"] = {
812,
},
["Language Thalassian (NYI)"] = {
813,
},
["Draconic (NYI)"] = {
814,
},
["Língua Demoníaca"] = {
815,
462134,
},
["Language Titan (NYI)"] = {
816,
},
["Language Old Tongue (NYI)"] = {
817,
},
["Fogueira Básica"] = {
818,
1290,
1229737,
},
["Resistência"] = {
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
13742,
13796,
16252,
20143,
20550,
},
["Regeneração"] = {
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
["Meditação"] = {
821,
4517,
4518,
4519,
7198,
14521,
21894,
},
["Resistência à Magia"] = {
822,
},
["Resistência à Natureza"] = {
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
["Equitação"] = {
824,
6743,
},
["Cavalgar Lobo"] = {
825,
6746,
},
["Cavalgar Carneiro"] = {
826,
6744,
},
["Pesadelo de Montaria"] = {
827,
},
["Cavalgar Tigre"] = {
828,
6745,
},
["Cabeça Dura"] = {
829,
},
["Destemor"] = {
830,
},
["Swimming (NYI)"] = {
831,
},
["LOGINEFFECT"] = {
836,
},
["Forma Etérea"] = {
5390,
5392,
},
["Murro Selvagem"] = {
850,
1009,
25595,
},
["Borrão III"] = {
1224,
},
["Muralha de Escudos"] = {
871,
15062,
29061,
1277424,
},
["Fúria Elemental"] = {
16089,
},
["Exorcismo"] = {
931,
},
["Chamar Ajudante"] = {
883,
23498,
27639,
},
["Bater Carteira"] = {
921,
},
["Trovoada"] = {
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
["Defesa Sagrada"] = {
6231,
},
["Bomba Psíquica"] = {
6494,
},
["Revocação Astral em Grupo"] = {
1353,
},
["Proteção Sombria"] = {
977,
1279,
429541,
},
["Ruína da Agonia"] = {
1029,
},
["Olhos da Fera"] = {
2899,
},
["Palavra Sombria: Estontear"] = {
5705,
6070,
},
["Força Heroica"] = {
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
["Selo de Proteção"] = {
1023,
},
["Selo da Fúria"] = {
20451,
20452,
20453,
20454,
},
["Sacrificar"] = {
7885,
19439,
19444,
19445,
19446,
19447,
},
["Forma Aquática"] = {
1066,
1446,
426925,
},
["Rasgar"] = {
1079,
9492,
9493,
9752,
9894,
9896,
1289141,
},
["Garra"] = {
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
["Subjugar Demônio"] = {
11727,
11728,
},
["Funil de Mana"] = {
3710,
},
["Maestria em Esquiva"] = {
1114,
4751,
4752,
},
["Drenar Alma"] = {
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
["Marca do Indomado"] = {
5286,
5287,
8908,
},
["Acerto Crítico"] = {
1132,
},
["Borrão"] = {
1140,
},
["Aura de Inteligência"] = {
1141,
},
["Purificar"] = {
1247252,
},
["Brado Desmoralizador"] = {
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
["Brado Desafiador"] = {
1161,
},
["Empatia Gêmea"] = {
11592,
},
["Adagas"] = {
1180,
1303008,
},
["Resistir ao Fogo"] = {
1185,
1213,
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
["Conjurar: Gazua"] = {
1186,
},
["Palavra Sombria: Silêncio"] = {
1193,
1223,
},
["Borrão II"] = {
1199,
},
["Resistir ao Gelo"] = {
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
},
["Tempestade de Gelo II"] = {
1233,
},
["Invencibilidade do Tony"] = {
1234,
},
["Palavra de Poder: Fortitude"] = {
10939,
10940,
},
["Palavra Sagrada: Poder"] = {
1246,
1247,
1248,
2769,
},
["Palavra Sagrada: Proteger"] = {
1262,
1263,
1264,
2772,
2773,
},
["Queima Espiritual"] = {
1321,
},
["Queima Espiritual II"] = {
1322,
},
["Queima Espiritual III"] = {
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
["Sede de Sangue III"] = {
1330,
},
["Resistir à Natureza II"] = {
1332,
},
["Terremoto II"] = {
1349,
},
["Queima Espiritual IV"] = {
1361,
},
["Queima Espiritual V"] = {
1362,
},
["Ensinar Evocar Caçador Vil"] = {
1373,
},
["Criar Pedra da Alma (Menor)"] = {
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
["Medo II"] = {
1398,
},
["Antimagia"] = {
1399,
},
["Fender Alma"] = {
1408,
1270099,
},
["Fender Alma II"] = {
1409,
},
[" Inferno"] = {
1413,
},
["Letárgico"] = {
1417,
},
["Letargia III"] = {
1419,
},
["Agrilhoar Morto-vivo"] = {
1425,
},
["Veneno de Retardar"] = {
1426,
},
["Espírito Arcano II"] = {
1468,
},
["Conversão de Vida"] = {
1477,
4090,
28830,
},
["Batida"] = {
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
["Espírito Incandescente"] = {
1479,
13489,
},
["Intelecto Ardente III"] = {
1483,
},
["Intelecto Ardente IV"] = {
1484,
},
["Rastrear Feras"] = {
1494,
1284017,
},
["Mordida de Mangusto"] = {
1495,
14269,
14270,
14271,
14342,
14343,
},
["Armadilha Congelante"] = {
1285994,
1288851,
},
["GM Only OFF"] = {
1509,
},
["Salva"] = {
1540,
},
["Domar Fera"] = {
1579,
},
["Disparo Veloz"] = {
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
["Liberar Mestre"] = {
1528,
1568,
6969,
6970,
},
["Tirolongo II"] = {
1536,
},
["Efeito de Alimentar Ajudante"] = {
1539,
},
["Sinalizador"] = {
1603,
460880,
462543,
462546,
462548,
},
["Disparo Crítico"] = {
1544,
1545,
},
["Velocidade Máxima"] = {
1557,
},
["Tiro Lesivo II"] = {
1558,
},
["Tiro Lesivo III"] = {
1559,
},
["Tiro Lesivo IV"] = {
1560,
},
["Tiro Lesivo V"] = {
1561,
},
["Não Reutilizar"] = {
1574,
},
["Alimentar Ajudante"] = {
1584,
6991,
},
["Atualização de Ajudante"] = {
1588,
},
["Determinação do Caçador"] = {
1602,
},
["Estonteado"] = {
1604,
5101,
15571,
},
["Golpe de Duas Mãos II"] = {
1631,
},
["Golpe de Duas Mãos IV"] = {
1632,
},
["Golpe de Duas Mãos V"] = {
1633,
},
["Golpe de Duas Mãos III"] = {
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
["Golpe Desacelerador II"] = {
1647,
},
["Golpe Desacelerador III"] = {
1650,
},
["Assalto Selvagem III"] = {
1663,
1668,
},
["Assalto Selvagem IV"] = {
1664,
1669,
},
["Assalto Selvagem V"] = {
1665,
},
["Redemoinho"] = {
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
405951,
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
["Onda de Choque"] = {
1698,
440488,
440497,
1232702,
},
["Pancada Potente III"] = {
1708,
},
["Pancada Potente IV"] = {
1709,
},
["Pancada Potente II"] = {
1711,
},
["Cortar Tendão"] = {
1715,
7372,
7373,
9080,
26141,
26211,
27584,
1236177,
},
["Temeridade"] = {
1719,
13847,
},
["Distração"] = {
1725,
},
["Golpe Defensivo"] = {
1731,
},
["Golpe Defensivo II"] = {
1732,
1734,
},
["Morale Boost (NYI)"] = {
1739,
},
["Acovardar"] = {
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
["Golpe Sinistro"] = {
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
["Chute"] = {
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
["Esfaquear"] = {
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
["Furtividade"] = {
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
["Golpe Desalentador"] = {
1794,
},
["Golpe Desalentador II"] = {
1795,
},
["Golpe Desalentador III"] = {
1796,
},
["Golpe Desalentador IV"] = {
1797,
},
["Golpe Desalentador V"] = {
1798,
},
["Abrir Fechadura"] = {
1804,
6461,
6463,
},
["Arrombamento"] = {
1809,
1810,
6460,
6481,
6482,
},
["Talho Evasivo"] = {
1817,
},
["Talho Evasivo II"] = {
1818,
},
["Talho Evasivo III"] = {
1819,
},
["Talho Evasivo IV"] = {
1820,
},
["Talho Evasivo V"] = {
1821,
},
["Estraçalhar"] = {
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
["Julgamento da Sabedoria (Intermediário)"] = {
1826,
},
["Golpe Baixo"] = {
1833,
6409,
14902,
},
["Ganhando Velocidade"] = {
1834,
},
["Desarmar Armadilha"] = {
1842,
},
["Detectar Armadilhas"] = {
1846,
2836,
},
["Cântico Divinatório"] = {
1848,
},
["Arremetida"] = {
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
["Rosnar"] = {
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
["Sumir"] = {
1856,
1857,
5543,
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
["Queda Segura"] = {
1860,
18443,
1287669,
},
["Evocar Pupa Colme'Zora"] = {
1881,
},
["Selo da Fortitude"] = {
1885,
},
["Selo da de Fortitude II"] = {
1886,
},
["Selo da de Fortitude III"] = {
1887,
},
["Selo da Sombra"] = {
1893,
},
["Selo da Sombra II"] = {
1894,
},
["Selo do Fogo"] = {
1895,
},
["Selo do Fogo II"] = {
1896,
},
["Ímpeto Sagrado"] = {
1900,
},
["Ímpeto Sagrado II"] = {
1901,
},
["Ímpeto Sagrado IV"] = {
1902,
},
["Ímpeto Sagrado III"] = {
1904,
},
["Compartilhar Poderes"] = {
1905,
},
["Carga Debilitante"] = {
1906,
},
["Aura da Integridade III"] = {
1907,
},
["Golpe com Cajado III (Desativado)"] = {
1918,
},
["Golpe com Cajado V"] = {
1932,
},
["Supernova Rodopiante II"] = {
1933,
},
["Teleportar para Sidermar"] = {
1936,
},
["Diabrete do Fogo"] = {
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
["Diabrete Maior"] = {
1946,
},
["Diabrete do Fogo Maior"] = {
1948,
},
["Diabrete Etéreo"] = {
1952,
},
["Lampejo"] = {
1231199,
1231233,
1231235,
1231236,
1231237,
1231238,
1231239,
},
["Finta"] = {
1966,
6768,
8637,
11303,
25976,
},
["Bombardeio"] = {
1980,
},
["Fogo II"] = {
1981,
},
["Fogo III"] = {
1982,
},
["Fogo IV"] = {
1983,
},
["Fogo V"] = {
1984,
},
["Tiro de Franco-atirador"] = {
1985,
1310687,
1310785,
1310786,
},
["Tiro de Dispersão"] = {
1988,
19503,
23601,
462666,
1324499,
},
["Tiro de Dispersão II"] = {
1989,
},
["Tiro de Dispersão III"] = {
1990,
},
["Tiro de Dispersão IV"] = {
1991,
},
["Tiro de Dispersão V"] = {
1992,
},
["Tiro Tonteante"] = {
1993,
},
["Tiro Tonteante II"] = {
1994,
},
["Tiro Tonteante III"] = {
1995,
},
["Tiro no Quadril"] = {
1996,
1998,
},
["Tiro no Quadril II"] = {
1997,
},
["Tiro na Cabeça"] = {
2000,
},
["Tiro na Cabeça II"] = {
2001,
},
["Tiro na Cabeça III"] = {
2002,
},
["Disparo Silenciador"] = {
2004,
},
["Ferraria"] = {
2018,
3100,
3538,
9785,
1240944,
1240955,
1240966,
1240979,
},
["Ferreiro Aprendiz"] = {
2020,
},
["Ferreiro Profissional"] = {
2021,
},
["Cura Maior"] = {
25983,
28809,
1220910,
1220911,
},
["Aturdir"] = {
2070,
6770,
11297,
1324482,
1324483,
1324484,
},
["Totem Calcinante"] = {
2075,
10439,
10440,
},
["Totem de Prisão Terrena"] = {
2076,
},
["Cegar"] = {
1303286,
1305855,
},
["Raiva de Postura (+3 At/Def)"] = {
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
["Couraria"] = {
2108,
3104,
3811,
10662,
1240950,
1240961,
1240972,
1240985,
},
["Maestria em Aparar"] = {
2117,
4758,
4759,
},
["Golpe Flamejante"] = {
2125,
},
["Afinidade Sagrada"] = {
2123,
4786,
5919,
5920,
},
["Congelamento"] = {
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
["Impacto de Fogo"] = {
29633,
1318432,
},
["Contrafeitiço"] = {
3576,
},
["Recomposição"] = {
1221798,
},
["Tempestade Sombria Periódica"] = {
2148,
},
["Botas de Couro Feitas à Mão"] = {
2149,
},
["Kit de Armadura Leve"] = {
2152,
},
["Calças de Couro Feitas à Mão"] = {
2153,
2338,
},
["Couraria Profissional"] = {
2154,
},
["Couraria de Aprendiz"] = {
2155,
},
["Manto de Couro de Qualidade"] = {
2159,
},
["Colete de Couro com Relevo"] = {
2160,
},
["Botas de Couro com Relevo"] = {
2161,
},
["Manto de Couro com Relevo"] = {
2162,
},
["Kit de Armadura Média"] = {
2165,
},
["Armadura de Couro Resistente"] = {
2166,
},
["Botas de Couro Cinza"] = {
2167,
},
["Manto de Couro Escuro"] = {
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
["Alquimista Aprendiz"] = {
2275,
},
["Alquimista Profissional"] = {
2280,
},
["Elixir de Força Menor"] = {
2329,
},
["Poção Menor de Mana"] = {
2331,
2339,
},
["Poção Menor de Rejuvenescimento"] = {
2332,
},
["Poção Inferior de Cura"] = {
2341,
1244432,
},
["Receita: Elixir de Fortitude Menor"] = {
2363,
},
["Herborismo"] = {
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
["Força Inferior"] = {
3161,
3162,
13371,
},
["Poção de Rejuvenescimento"] = {
2597,
2599,
2600,
},
["Herborismo Aprendiz"] = {
2372,
},
["Herborismo Profissional"] = {
2373,
},
["Agilidade Menor"] = {
7778,
},
["Inferior de Intelecto"] = {
2376,
3165,
},
["Velocidade"] = {
17498,
1309728,
1328947,
},
["Genérico"] = {
2382,
9125,
},
["Localizar Plantas"] = {
2383,
8387,
},
["Colete Marrom de Linho"] = {
2385,
2996,
},
["Botas de Linho"] = {
2386,
},
["Manto de Linho"] = {
2387,
},
["Camisa Vermelha de Linho"] = {
2392,
},
["Camisa Branca de Linho"] = {
2393,
},
["Camisa Azul de Linho"] = {
2394,
},
["Colete de Linho Barbaresco"] = {
2395,
},
["Camisa Verde de Linho"] = {
2396,
},
["Capa Reforçada de Linho"] = {
2397,
},
["Colete de Lã Verde"] = {
2399,
},
["Transferir Poder"] = {
2400,
},
["Botas de Lã"] = {
2401,
},
["Capa de Lã"] = {
2402,
},
["Camisa de Lã Cinza"] = {
2406,
},
["Descobriram você!"] = {
2425,
466062,
},
["Furtividade Base"] = {
2426,
},
["Golpe Entorpecente"] = {
2432,
},
["Golpe Entorpecente II"] = {
2433,
},
["Golpe Entorpecente III"] = {
2434,
},
["Golpe Entorpecente IV"] = {
2435,
},
["Golpe Entorpecente V"] = {
2436,
},
["Pancada Esmagadora"] = {
2442,
},
["Pancada Esmagadora II"] = {
2443,
},
["Pancada Esmagadora III"] = {
2444,
},
["Pancada Esmagadora IV"] = {
2445,
},
["Pancada Esmagadora V"] = {
2446,
},
["Ataque Temerário"] = {
2452,
},
["Ataque Temerário II"] = {
2453,
},
["Ataque Temerário III"] = {
2454,
},
["Ataque Temerário IV"] = {
2455,
},
["Ataque Temerário V"] = {
2456,
},
["Postura de Batalha"] = {
2457,
7165,
},
["Postura de Berserker"] = {
2458,
7366,
},
["Postura de Ataque"] = {
2469,
2470,
},
["Postura de Poder II"] = {
2473,
},
["Alvo Sem Honra"] = {
2479,
},
["Disparar Arco"] = {
2480,
},
["Localizar Tesouros"] = {
2481,
},
["Pancada Atordoante"] = {
2507,
5726,
5727,
},
["Pancada Atordoante II"] = {
2508,
},
["Pancada Atordoante III"] = {
2509,
},
["Pancada Atordoante IV"] = {
2510,
},
["Pancada Atordoante V"] = {
2511,
},
["Golpe Divino"] = {
2512,
2513,
2514,
2515,
2516,
},
["Golpe do Cruzado"] = {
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
["Carne Tostada de Lobo"] = {
2538,
},
["Carne Temperada de Lobo"] = {
2539,
},
["Carne Assada de Porco"] = {
2540,
},
["Bife de Coiote"] = {
2541,
},
["Bolinho de Caranguejo"] = {
2544,
},
["Costelinhas Suínas Ressecadas"] = {
2546,
},
["Culinária"] = {
2550,
3102,
3413,
18260,
1240945,
1240956,
1240967,
1240980,
},
["Cozinheiro Aprendiz"] = {
2551,
},
["Cozinheiro Perito"] = {
2552,
},
["Esquiva!"] = {
2564,
},
["Levantar Escudo"] = {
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
["Arremesso"] = {
2567,
1303009,
},
["APARAR!"] = {
2569,
2850,
},
["Mineração"] = {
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
["Localizar Minérios"] = {
2580,
8388,
},
["Mineração Aprendiz"] = {
2581,
},
["Mineração Profissional"] = {
2582,
},
["Esperando pela Ressurreição"] = {
2584,
21989,
1234325,
},
["Eye of Kilrogg Passive (DND)"] = {
2585,
},
["Toque da Garra Preta"] = {
2596,
},
["Rejuvenation (OLD)"] = {
2598,
},
["Afiar Lâmina"] = {
2605,
},
["Choque"] = {
28159,
},
["Tempestade de Raios"] = {
2620,
2621,
6059,
},
["Golpe de Adaga (Desativado)"] = {
2627,
},
["Golpe de Adaga II (Desativado)"] = {
2628,
},
["Golpe com Adaga III (Desativado)"] = {
2629,
},
["Golpe com Adaga IV (Desabilitado)"] = {
2630,
},
["Golpe com Adaga IV"] = {
2634,
},
["Matador de Feras"] = {
2635,
4631,
4632,
4633,
4634,
4635,
4636,
7784,
},
["Golpe com Adaga V"] = {
2636,
},
["Dispensar Ajudante"] = {
2641,
},
["Tiro Múltiplo"] = {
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
["A graça de Eluna"] = {
19357,
459706,
},
["Toque de Fraqueza"] = {
19318,
19323,
459714,
},
["Summon Tamed (TEST)"] = {
2654,
},
["Fundição"] = {
2656,
},
["Fundir Cobre"] = {
2657,
},
["Fundir Prata"] = {
2658,
},
["Fundir Bronze"] = {
2659,
},
["Pedra de Afiar Rústica"] = {
2660,
},
["Cinto Encadeado de Cobre"] = {
2661,
2744,
},
["Calças Encadeadas de Cobre"] = {
2662,
2743,
},
["Braçadeiras de Cobre"] = {
2663,
},
["Braçadeiras Rúnicas de Cobre"] = {
2664,
},
["Pedra de Afiar Grosseira"] = {
2665,
},
["Cinto Rúnico de Cobre"] = {
2666,
},
["Perneiras Rústicas de Bronze"] = {
2668,
},
["Corselete Rústico de Bronze"] = {
2670,
2750,
},
["Braçadeiras Decoradas de Bronze"] = {
2672,
},
["Pedra de Afiar Pesada"] = {
2674,
},
["Peitoral de Prata Rutilante"] = {
2675,
},
["Esmagamento Sagrado"] = {
2678,
2683,
2684,
2685,
2686,
3744,
},
["Fúria Sanguinária"] = {
2687,
29131,
},
["Exaurir Mana"] = {
4091,
},
["Cajado Sagrado III"] = {
2694,
},
["Arrebentar"] = {
2698,
2703,
2704,
2705,
2706,
3598,
18944,
1331318,
},
["Cajado Espiritual"] = {
2708,
},
["Cajado Espiritual II"] = {
2713,
},
["Cajado Espiritual III"] = {
2714,
},
["Cajado Espiritual IV"] = {
2715,
},
["Cajado Espiritual V"] = {
2716,
},
["Adaga Sombria"] = {
2718,
},
["Adaga Sombria II"] = {
2723,
},
["Adaga Sombria III"] = {
2724,
},
["Adaga Sombria IV"] = {
2725,
},
["Adaga Sombria V"] = {
2726,
},
["Cajado Sombrio"] = {
2732,
},
["Cajado Sombrio II"] = {
2733,
},
["Cajado Sombrio III"] = {
2734,
},
["Cajado Sombrio IV"] = {
2735,
},
["Cajado Sombrio V"] = {
2736,
},
["Maça de Cobre"] = {
2737,
},
["Machado de Cobre"] = {
2738,
},
["Espada Curta de Cobre"] = {
2739,
},
["Maça de Bronze"] = {
2740,
},
["Machado de Bronze"] = {
2741,
},
["Espada Curta de Bronze"] = {
2742,
},
["INVIS Only ON"] = {
2763,
},
["Lançar"] = {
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
["SHOWLABEL Only ON"] = {
2765,
},
["KJORDAN (TEST)"] = {
2766,
},
["Remover Maldição"] = {
2786,
},
["Selo do Gelo"] = {
2810,
},
["Selo do Gelo II"] = {
2811,
},
["Bark of Doom"] = {
2816,
},
["Teach Bark of Doom"] = {
2817,
},
["Veneno Mortal"] = {
2835,
25974,
},
["Veneno Mortal II"] = {
2837,
},
["Kit de Armadura Pesada"] = {
3780,
3781,
},
["Trovoada Periódica"] = {
2834,
},
["Dor Gradativa"] = {
2838,
},
["Angústia Gradativa"] = {
2840,
},
["Tormento Gradativo"] = {
2841,
},
["Venenos"] = {
2842,
2995,
364159,
1298494,
},
["Cântico de Regeneração III"] = {
2857,
},
["Cântico de Regeneração V"] = {
2859,
},
["Resistir ao Fogo II"] = {
2869,
},
["Couro Leve"] = {
2881,
},
["Fogo Estelar"] = {
9877,
},
["(OLD) Magic Focus"] = {
2916,
4810,
},
["Ataque Enraizador"] = {
2923,
},
["Ataque Enraizador II"] = {
2927,
},
["Ataque Enraizador III"] = {
2928,
},
["Ataque Enraizador IV"] = {
2929,
},
["Peste Devoradora"] = {
459713,
1219275,
},
["Sacrifício Sombrio"] = {
2946,
},
["Escudo de Fogo"] = {
2949,
8318,
8319,
11772,
11773,
},
["Antissagrado"] = {
2950,
},
["Peça de Linho"] = {
2963,
},
["Peça de Lã"] = {
2964,
},
["Aura Leech (PT)"] = {
2969,
},
["Golpe do Raptor"] = {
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
["Cortar Asas"] = {
2974,
14267,
14268,
14340,
27633,
1310180,
},
["Disparada"] = {
2983,
8696,
11305,
26542,
26543,
},
["Tiro na Cabeça IV"] = {
3006,
},
["Tirolongo III"] = {
3007,
},
["Salva II"] = {
3013,
},
["Bombardeio II"] = {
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
["Usar Pedra da Alma"] = {
3026,
20758,
20759,
20760,
20761,
},
["Tiro Certeiro"] = {
3039,
3040,
3041,
3042,
3669,
},
["Tiro Rápido"] = {
28755,
1227772,
},
["Detectar"] = {
3050,
},
["Palavra Sagrada: Escudo"] = {
3084,
},
["Contrapeso Rústico"] = {
3115,
},
["Contrapeso Grosseiro"] = {
3116,
},
["Contrapeso Pesado"] = {
3117,
},
["Forma de Árvore (Passivo)"] = {
3122,
},
["Aparar"] = {
3124,
3127,
18848,
18849,
23547,
23548,
},
["Sopro Gélido"] = {
30101,
},
["Sopro Congelante"] = {
1314858,
},
["Urro Assustador"] = {
3146,
},
["Lacerar Carne"] = {
3147,
1236125,
1309069,
},
["Fratura de Crânio"] = {
3148,
9791,
16172,
},
["Uivo Furioso"] = {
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
["Hidrofobia"] = {
1231324,
},
["Fome Enlouquecida"] = {
3151,
},
["Agilidade Inferior"] = {
3157,
3158,
13364,
1248403,
},
["Agilidade"] = {
3159,
11330,
13365,
},
["Força"] = {
3163,
11331,
13372,
23793,
},
["Intelecto Inferior"] = {
7773,
13363,
},
["Intelecto"] = {
3167,
3168,
11393,
13366,
13606,
23798,
},
["Elixir de Sangue de Troll Menor"] = {
3170,
},
["Elixir de Sabedoria"] = {
3171,
},
["Poção Inferior de Mana"] = {
3173,
},
["Elixir de Sangue de Troll Inferior"] = {
3176,
},
["Elixir de Defesa Inferior"] = {
3177,
},
["Receita: Poção de Invulnerabilidade Limitada"] = {
3183,
},
["Teste de Atordoamento de Esfaquear"] = {
3232,
},
["Mau Olhado"] = {
3233,
},
["Reflexos Ágeis"] = {
3238,
5990,
6264,
},
["Explosão Sangrenta"] = {
3240,
1260685,
},
["Assolar"] = {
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
["Colheita de Vida"] = {
3243,
},
["Galinhar"] = {
3245,
},
["Galinhar Outro"] = {
3246,
},
["Dor Agonizante"] = {
3247,
},
["Bloqueio Aprimorado"] = {
3248,
3418,
3419,
3639,
446356,
},
["Despedaçar"] = {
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
["Efeito do Escudo Violento"] = {
3260,
},
["Incendiar"] = {
11119,
},
["Uivo de Sangue"] = {
3264,
448107,
},
["Bandagem de Linho"] = {
3275,
},
["Bandagem de Linho Grossa"] = {
3276,
3281,
},
["Bandagem de Lã"] = {
3277,
},
["Bandagem Grossa de Lã"] = {
3278,
},
["Socorrista Aprendiz"] = {
3279,
},
["Socorrista Profissional"] = {
3280,
},
["Escudo Violento"] = {
3284,
},
["Vincular"] = {
3286,
},
["Forma de Carniçal"] = {
3287,
},
["Espada Larga Pesada de Cobre"] = {
3292,
},
["Machado de Batalha de Cobre"] = {
3293,
},
["Machado de Guerra Grosso"] = {
3294,
3300,
},
["Maça Pesada de Bronze"] = {
3296,
},
["Fundir Estanho"] = {
3304,
},
["Fundir Ferro"] = {
3307,
},
["Fundir Ouro"] = {
3308,
},
["Botas Encadeadas de Cobre"] = {
3319,
},
["Pedra de Amolar Rústica"] = {
3320,
},
["Manoplas Rúnicas de Cobre"] = {
3323,
},
["Calças Rúnicas de Cobre"] = {
3324,
},
["Pedra de Amolar Grosseira"] = {
3326,
},
["Omoplatas Rústicas de Bronze"] = {
3328,
},
["Criatura - Forma de Sapo"] = {
3329,
},
["Botas de Bronze Prateado"] = {
3331,
},
["Manoplas de Bronze Prateado"] = {
3333,
},
["Pedra de Amolar Pesada"] = {
3337,
3348,
},
["Maldição do Olho"] = {
3360,
10651,
10653,
1308704,
1308705,
1308707,
},
["Evocação de PNJ de Teste"] = {
3361,
},
["Abrindo"] = {
3365,
1313969,
6247,
6477,
6478,
21651,
24390,
24391,
26868,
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
["Poção de Força II"] = {
3369,
},
["Carga do Javali"] = {
3385,
},
["Lanças"] = {
3386,
15990,
},
["Veneno Parasitário Mortal"] = {
3388,
},
["Proteção do Olho"] = {
3389,
},
["Rebento de Helcolar"] = {
3390,
},
["Surra"] = {
3391,
1290533,
3417,
8876,
12787,
369079,
},
["Consumir Carne"] = {
3393,
3394,
4279,
4280,
4750,
},
["Veneno Debilitante"] = {
3420,
},
["Cozinheiro Profissional"] = {
3412,
},
["Fúria Malévola"] = {
3416,
},
["Veneno Debilitante II"] = {
3421,
},
["Uivo Maculado"] = {
3424,
},
["Evocar Vermes Come-carne"] = {
3428,
},
["MACESTAFFSPECIAL (DND)"] = {
3440,
},
["Poção Inferior de Invisibilidade"] = {
3448,
},
["Poção de Mana"] = {
3452,
},
["Receita: Elixir Potente de Sangue de Troll"] = {
3456,
},
["Alquimista Perito"] = {
3465,
},
["Ressurreição de Vilstrom"] = {
3488,
},
["Raiva Frenética"] = {
3490,
},
["Faca Grande de Bronze"] = {
3491,
},
["Evocar Preguiço"] = {
3499,
},
["Braçadeiras Verdes de Ferro"] = {
3501,
},
["Elmo Verde de Ferro"] = {
3502,
},
["Perneiras Verdes de Ferro"] = {
3506,
},
["Cota Verde de Ferro"] = {
3508,
},
["Preguiça Passivo"] = {
3509,
},
["Efeito da Preguiça"] = {
3510,
},
["Lodo Passivo"] = {
3512,
},
["Lodo"] = {
3514,
},
["Evocar Lodo"] = {
3527,
},
["Lacaios de Malathrom"] = {
3537,
},
["Ferreiro Perito"] = {
3539,
},
["Memórias Enfurecedoras"] = {
3547,
},
["Racha Crânio"] = {
3551,
15621,
1318182,
},
["Teleporte: Altaforja"] = {
27597,
},
["Teleporte: Cidade Baixa"] = {
3577,
27598,
},
["Mineração Perita"] = {
3568,
},
["Fundir Aço"] = {
3569,
},
["Herborismo Perito"] = {
3571,
},
["Pele de Rocha"] = {
3574,
447892,
},
["Estouro da Tocha"] = {
3582,
},
["Guinchado Ensurdecedor"] = {
447589,
},
["Prisão Terrena"] = {
1222988,
},
["Dor Distrativa"] = {
3603,
},
["Rasgar Tendão"] = {
3604,
4284,
4285,
4770,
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
["Evocar Golem de Controle Remoto"] = {
3605,
},
["Atacar"] = {
6603,
7389,
88163,
458491,
},
["Veneno Paralisador"] = {
3609,
},
["Lacaio de Morganth"] = {
3611,
},
["Ajudante Sanguescalpo"] = {
3612,
},
["Efeito Secundário de Veneno"] = {
3616,
7276,
11919,
11959,
13299,
},
["Suicídio Silencioso"] = {
3617,
},
["Autoatordoamento"] = {
3618,
24883,
25900,
1270585,
1284384,
},
["Rachacrânio de Estimação"] = {
3621,
},
["Raiva de Fera III"] = {
3630,
},
["Olhar de Cristal"] = {
3635,
},
["Sono Cristalino"] = {
3636,
},
["Bloqueio Aprimorado III"] = {
3637,
},
["Falar com Cabeças"] = {
3644,
},
["Atirar Lama"] = {
3650,
},
["Escudo Refletor"] = {
3651,
},
["Espírito do Antigo"] = {
3653,
},
["Evocar Guarda Escudo"] = {
3655,
},
["Evocar Guarda Feitiço"] = {
3657,
},
["Evocar Teurgo"] = {
3658,
},
["Visão de Mago"] = {
3659,
},
["Criar Gema Anímica"] = {
3660,
},
["Pedra Rachada"] = {
3671,
},
["Pedra Esfacelada"] = {
3672,
},
["Reduzido a Entulhos"] = {
3673,
},
["Flecha Negra"] = {
20734,
},
["Ritual das Trevas"] = {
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
["Ritual das Trevas II"] = {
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
["Arremessar Bomba da Camarilha"] = {
3720,
},
["Teleportar Altar das Marés"] = {
3721,
},
["Evocar Espectro da Camarilha"] = {
3722,
},
["Inicializar Imagem"] = {
3730,
},
["Sopro Demoníaco"] = {
3733,
},
["Resistir ao Sagrado"] = {
3741,
4540,
4541,
4542,
4543,
4544,
4545,
4546,
},
["Cinto de Couro Feito à Mão"] = {
3753,
},
["Bolsa de Linho"] = {
3755,
},
["Luvas de Couro com Relevo"] = {
3756,
},
["Bolsa de Lã"] = {
3757,
3785,
},
["Calças de Couro com Relevo"] = {
3759,
3786,
},
["Manto do Montanhista"] = {
3760,
3787,
},
["Túnica de Couro de Qualidade"] = {
3761,
},
["Cinto de Couro de Qualidade"] = {
3763,
},
["Luvas de Couro do Montanhista"] = {
3764,
},
["Cinto de Couro Escuro"] = {
3766,
},
["Omoplatas do Montanhista"] = {
3768,
},
["Luvas de Couro Resistente"] = {
3770,
},
["Cinto de Couro Verde"] = {
3774,
},
["Braçadeiras de Couro Verde"] = {
3776,
},
["Couraria de Perito"] = {
3812,
},
["Mochila Pequena de Seda"] = {
3813,
},
["Nuvem de Veneno"] = {
1291274,
28240,
1291313,
},
["Pelego Leve Curado"] = {
3816,
3821,
},
["Pelego Médio Curado"] = {
3817,
3819,
},
["Pelego Pesado Curado"] = {
3818,
3820,
},
["Arremessar Bomba de Proximidade"] = {
3823,
},
["Maldição do Ócio"] = {
3827,
},
["Peça de Seda"] = {
3839,
},
["Luvas Pesadas de Linho"] = {
3840,
},
["Braçadeiras de Linho Verdes"] = {
3841,
},
["Culotes de Linho Feitos à Mão"] = {
3842,
},
["Luvas Pesadas de Lã"] = {
3843,
},
["Botas de Linho de Sola Macia"] = {
3845,
},
["Omoplatas de Lã em Ponto Duplo"] = {
3848,
},
["Calças Pesadas de Lã"] = {
3850,
},
["Luvas de Meditação"] = {
3852,
},
["Luvas de Seda Lazúli"] = {
8838,
},
["Botas de Sedaracna"] = {
3855,
},
["Capucho do Encantador"] = {
439103,
},
["Colete de Seda Lazúli"] = {
3859,
},
["Manto Longo Sedoso"] = {
3861,
439094,
439095,
},
["Peça de Magitrama"] = {
3865,
},
["Camisa Vermelha Estilosa"] = {
3866,
},
["Camisa Branca Formal"] = {
3871,
},
["Molde: Capuz das Sombras"] = {
3900,
},
["Molde: Cinto da Aranha"] = {
3903,
},
["Alfaiataria"] = {
3908,
3909,
3910,
12180,
1240953,
1240964,
1240976,
1240988,
},
["Alfaiataria Aprendiz"] = {
3911,
},
["Alfaiataria Profissional"] = {
3912,
},
["Alfaiataria Perita"] = {
3913,
},
["Calças de Linho Marrom"] = {
3914,
},
["Camisa de Linho Marrom"] = {
3915,
},
["Pó Explosivo Grosseiro"] = {
3918,
},
["Dinamite Grosseira"] = {
3919,
},
["Munição Leve Manufaturada"] = {
3920,
},
["Deprecated Solid Shot"] = {
3921,
},
["Punhado de Parafusos de Cobre"] = {
3922,
},
["Bomba Grosseira de Cobre"] = {
3923,
},
["Tubo de Cobre"] = {
3924,
},
["Cano de Atirar Rudimentar"] = {
3925,
},
["Modulador de Cobre"] = {
3926,
},
["Pó Explosivo Granuloso"] = {
3929,
},
["Munição Pesada Manufaturada"] = {
3930,
},
["Dinamite Granulosa"] = {
3931,
3994,
},
["Boneco-alvo"] = {
3932,
3995,
},
["Óculos de Tigre Voador"] = {
3934,
},
["Bacamarte Mortal"] = {
3936,
},
["Bomba Grande de Cobre"] = {
3937,
},
["Tubo de Bronze"] = {
3938,
4000,
},
["Bomba Pequena de Bronze"] = {
3941,
},
["Tranqueira Zumbidora de Bronze"] = {
3942,
},
["Pó Explosivo Pesado"] = {
3945,
},
["Dinamite Pesada"] = {
3946,
},
["Chumbo Maciço Manufaturado"] = {
3947,
},
["Espingarda Folheada a Prata"] = {
3949,
},
["Bomba Grande de Bronze"] = {
3950,
},
["Rebotocador Menor"] = {
4011,
},
["Estrutura de Bronze"] = {
3953,
},
["Ovelha Explosiva"] = {
3955,
8209,
1236266,
},
["Óculos Tintos de Verde"] = {
3956,
},
["Escora de Ferro"] = {
3958,
},
["Raio Abotocador"] = {
11595,
},
["Giroscronatom"] = {
3961,
},
["Granada de Ferro"] = {
3962,
},
["Kit de Ceifa-colheitas Compacto"] = {
3963,
},
["Deprecated BKP \"Impact\" Shot"] = {
3964,
},
["Boneco-alvo Avançado"] = {
3965,
4049,
},
["Bomba Grande de Ferro"] = {
3967,
},
["Mina Terrestre Goblínica"] = {
10837,
21688,
},
["Dragonete Mecânico"] = {
23051,
},
["Contato de Prata"] = {
3973,
},
["Mira Rudimentar"] = {
3977,
},
["Mira Padrão"] = {
3978,
},
["Engenharia"] = {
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
["Engenheiro Aprendiz"] = {
4039,
},
["Engenheiro Profissional"] = {
4040,
},
["Engenheiro Perito"] = {
4041,
},
["Detonação"] = {
1231292,
},
["Boneco-alvo Passivo"] = {
4044,
},
["Efeito do Boneco-alvo"] = {
4045,
},
["Boneco-alvo Passivo Avançado"] = {
4048,
},
["Ovelha Explosiva Passivo"] = {
4051,
1236267,
},
["Evocar Ovelha Explosiva"] = {
4052,
},
["Transformação Reversa"] = {
4058,
},
["Transformação do Mago das Sombras Argus"] = {
4063,
},
["Guardião"] = {
4070,
},
["Resistência ao Gelo"] = {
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
["Evasão"] = {
4086,
5277,
15087,
},
["Maldição de Fragilidade"] = {
4089,
},
["Efeito de Aparecimento do Boneco-alvo Avançado"] = {
4092,
},
["Reconstrução"] = {
4093,
},
["Mordida Enfurecedora"] = {
4101,
4731,
},
["Escornar"] = {
4102,
4733,
417145,
431446,
446699,
},
["Voo do Peregrino"] = {
4104,
4736,
},
["Galope Rápido"] = {
4105,
4766,
6017,
},
["Carapaça Grossa"] = {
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
["Contundir"] = {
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
["Banquete de Vítima"] = {
4142,
4143,
4768,
},
["Veneno de Aranha"] = {
4144,
4425,
},
["Uivo Enraivecido"] = {
4146,
4147,
4815,
},
["Urro de Fortitude"] = {
4148,
4715,
},
["Pelego Enrijecido"] = {
4149,
4734,
},
["Bicada no Olho"] = {
4150,
4317,
4737,
},
["Logro do Raptor"] = {
4153,
},
["Ferocidade"] = {
4154,
4740,
16934,
19598,
456339,
},
["Beliscão Forte"] = {
4159,
4746,
},
["Dentada Rápida"] = {
4160,
4161,
4748,
},
["Arremessar Rocha"] = {
4164,
4775,
4776,
1267143,
1294171,
},
["Arremessar Rocha II"] = {
4165,
},
["Vulnerável"] = {
4166,
4769,
470495,
},
["Teia II"] = {
4168,
},
["Teia III"] = {
4169,
},
["Agilidade Felina"] = {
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
["Vigor Grande"] = {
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
["Potente de Intelecto"] = {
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
["Língua de Cura"] = {
4807,
4808,
},
["Espírito Indomável"] = {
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
["Rugido de Fortitude"] = {
4238,
4732,
},
["Ferida Vital"] = {
4240,
4241,
4735,
},
["Incomodar"] = {
4242,
5998,
23162,
23163,
23164,
23165,
23166,
23167,
},
["Efeito de Incomodar"] = {
4243,
},
["Efeito de Ferida Aberta"] = {
4244,
},
["Ferida Aberta"] = {
4245,
4741,
6000,
1230102,
},
["Pinças Cerradas"] = {
4246,
4747,
},
["Destreza Física"] = {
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
["Acuidade Mental"] = {
4263,
4264,
4265,
4266,
4267,
4268,
4269,
4270,
},
["Pisada"] = {
4282,
4283,
4767,
12612,
25056,
27993,
1228295,
1244416,
},
["Cuspe Venenoso"] = {
4804,
},
["Maestria em Machados"] = {
4289,
4290,
},
["Maestria em Maças"] = {
4293,
4294,
},
["Maestria em Adagas"] = {
4297,
4298,
},
["Finesse com Espadas"] = {
4301,
4302,
4303,
4304,
4305,
4306,
},
["Finesse com Machados"] = {
4307,
4308,
4309,
},
["Presença do Andarilho"] = {
4312,
4814,
},
["Mandíbula Raivosa"] = {
4315,
4316,
4816,
},
["Encantar Ágata Lazúli"] = {
4319,
},
["Teste de Estase"] = {
4321,
},
["Finesse com Maça"] = {
4328,
4329,
4330,
},
["Especialização em Machado"] = {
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
["Especialização em Espada"] = {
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
["Especialização em Maça"] = {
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
["Especialização em Adaga"] = {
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
["Maestria em Machados de 2M"] = {
4398,
4400,
},
["Maestria em Maças de 2M"] = {
4402,
4405,
},
["Maestria em Espadas de 2M"] = {
4406,
4408,
},
["Maestria em Cajados"] = {
4410,
4412,
},
["Finesse com Machados de 2M"] = {
4414,
4416,
4417,
},
["Poder com Espadas de 2M"] = {
4418,
4420,
},
["Poder com Espada de 2M"] = {
4421,
4423,
},
["Finesse com Maças de 2M"] = {
4426,
4428,
4429,
},
["Finesse Corpo a Corpo"] = {
4433,
4435,
4437,
},
["Especialização em Machado de 2M"] = {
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
["Especialização em Espada de 2M"] = {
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
["Especialização em Maça de 2M"] = {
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
["Especialização em Cajado"] = {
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
["Efeito de Aparecimento do Boneco-alvo"] = {
4507,
},
["Mudança de Fase"] = {
4511,
4630,
8611,
8612,
461637,
469605,
},
["Varredura Ampla"] = {
4520,
},
["Imolação Demoníaca"] = {
4524,
},
["Imolação Demoníaca Passivo"] = {
4525,
},
["Dissipação em Massa"] = {
4526,
},
["Força das Eras"] = {
4539,
},
["Resistir à Sombra"] = {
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
["Resistir a Magias"] = {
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
["Matador de Demônios"] = {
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
["Matador de Dragões"] = {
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
["Matador de Elementais"] = {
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
["Matador de Gigantes"] = {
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
["Matador de Mortos-vivos"] = {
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
["Reflexo Relâmpago"] = {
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
["Afinidade com o Fogo"] = {
4788,
4790,
5842,
5843,
},
["Afinidade com a Natureza"] = {
4792,
4794,
5819,
5822,
5826,
},
["Afinidade com o Gelo"] = {
4796,
4798,
5872,
5873,
},
["Teleporte"] = {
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
["Cuspe Distrativo"] = {
4805,
4806,
},
["(Old) Magic Focus"] = {
4811,
},
["Especialização em Fogo"] = {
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
["Especialização em Natureza"] = {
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
["Especialização Gélida"] = {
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
["Especialização em Sombra"] = {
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
["Maestria em Arcos"] = {
4896,
4897,
},
["Maestria em Arma de Fogo"] = {
4900,
},
["Maestria em Armas de Fogo"] = {
4902,
},
["Maestria em Arremesso"] = {
4904,
4907,
},
["Finesse com Arremesso"] = {
4909,
},
["Finesse com Arremesso II"] = {
4913,
},
["Finesse com Arremesso III"] = {
4914,
},
["Poder com Arcos"] = {
4915,
4917,
4918,
4920,
},
["Poder com Armas de Fogo"] = {
4921,
4922,
4924,
},
["Poder da Arma de Fogo"] = {
4923,
},
["Evocar Exilado Vagalhante"] = {
4928,
},
["Evocar Exilado em Chamas"] = {
4929,
},
["Evocar Exilado Trovejante"] = {
4930,
},
["Evocar Exilado Tonitruante"] = {
4931,
},
["Guarda de Myzrael"] = {
4932,
},
["Forma Prismática: Fogo"] = {
4933,
},
["Forma Prismática: Terra"] = {
4934,
},
["Forma Prismática: Água"] = {
4935,
},
["Forma Prismática: Trovão"] = {
4936,
},
["Evocar Exilados Prismáticos"] = {
4937,
},
["Terremoto de Myzrael"] = {
4938,
},
["Evocar Lobo Domado"] = {
4946,
},
["Coice Mágico"] = {
4947,
},
["Evocar Marionetes de Helcolar"] = {
4950,
},
["Marionetes de Helcolar Passivo"] = {
4951,
},
["Proteção de Helcolar"] = {
4952,
},
["Punho de Pedra"] = {
4955,
},
["Teias Envolventes"] = {
4962,
24110,
},
["Extrair da Terra"] = {
4970,
},
["Manancial de Cura"] = {
4971,
5605,
6274,
11899,
438335,
},
["Manancial de Cura V Passivo"] = {
4972,
11901,
},
["Enchendo"] = {
9582,
},
["Proteção Rápida contra Chamas"] = {
4979,
},
["Proteção Rápida contra Gelo"] = {
4980,
},
["Criar Totem de Purificação"] = {
4983,
},
["Sacrifício do Pé-de-malho"] = {
4984,
},
["Evocar Espírito do Pé-de-malho"] = {
4985,
},
["Oculto"] = {
4986,
},
["Purificação"] = {
1314190,
16178,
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
["Evocação de Lotwil"] = {
5001,
},
["Evocação de Lotwil Completa"] = {
5002,
},
["Idealizar"] = {
5003,
},
["Varinhas"] = {
5009,
1303011,
},
["Bestas"] = {
5011,
1303010,
},
["Veneno do Rhinag"] = {
5012,
},
["Aura de Cura"] = {
5016,
5607,
6275,
11900,
15870,
},
["Transe Divinatório"] = {
5017,
364156,
},
["Atirar"] = {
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
["Criar Água dos Videntes"] = {
5026,
},
["Rompimento"] = {
1240830,
},
["Peçonha Menor de Escorpião"] = {
5104,
5399,
},
["Clarão de Cristal"] = {
5106,
},
["Evocar Chama Viva"] = {
5110,
},
["Chama Viva Passivo"] = {
5111,
},
["Rastreamento de Feras"] = {
5119,
10227,
},
["Rastreador de Mortos-vivos"] = {
5120,
},
["Rastreador de Gigantes"] = {
5121,
},
["Rastreador de Demônios"] = {
5122,
},
["Rastreador de Dragões"] = {
5123,
1234593,
},
["Rastreador de Elementais"] = {
5124,
},
["Interrupt (PT)"] = {
5133,
},
["Bomba de Clarão"] = {
29419,
},
["Detonar"] = {
1269507,
},
["Ejetar Sneed"] = {
5141,
},
["Forma de Trogg"] = {
5142,
},
["Mísseis Arcanos"] = {
25979,
},
["Treinamento de Feras"] = {
5149,
5300,
},
["Autoexplosão"] = {
5162,
459178,
462379,
1250053,
},
["Derrubar"] = {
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
["Disfarce"] = {
5170,
5670,
5671,
},
["Retalhar"] = {
5171,
6434,
6774,
},
["Mascote da Vela Sangrenta"] = {
5172,
},
["Ira"] = {
8906,
429248,
},
["Toque de Cura"] = {
8904,
28719,
28742,
},
["Ciclone"] = {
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
["Plantar Sementes"] = {
1282389,
1282731,
1282732,
1282734,
},
["Rugido Desafiador"] = {
5209,
},
["Trombar"] = {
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
["Abraço de Urso"] = {
5214,
},
["Espreitar"] = {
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
["Fúria do Tigre"] = {
5217,
417045,
1289238,
1312152,
},
["Capo Frenético, o Maléfico"] = {
5220,
},
["Fazer-se de Morto"] = {
5224,
19822,
},
["Rastrear Humanoides"] = {
5225,
19883,
},
["Respiração Subaquática"] = {
5227,
},
["Ripostar"] = {
5237,
6187,
6569,
14251,
},
["Quebrar Feitiço"] = {
5239,
5241,
},
["Brado de Batalha"] = {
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
["Brado Intimidador"] = {
5246,
19134,
20511,
29544,
1213465,
1270811,
},
["Raiva Interior"] = {
5248,
11562,
11563,
},
["Chamado da Milícia de Stromgarde"] = {
5250,
},
["Efeito do Chamado da Milícia de Stromgarde"] = {
5251,
},
["Explosão"] = {
5255,
12158,
12159,
13259,
},
["Capa de Garra"] = {
5256,
5398,
},
["Disarm (TEST)"] = {
5259,
},
["Distract (TEST)"] = {
5260,
},
["Lâmina Fanática"] = {
5262,
},
["Defensive State (DND)"] = {
5301,
13358,
16092,
},
["Estado Defensivo"] = {
5302,
},
["Executar"] = {
5308,
7160,
20647,
20658,
20660,
20661,
20662,
26651,
},
["Estouro Estelar"] = {
5334,
},
["Pele Grossa"] = {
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
["Julgamento da Luz (Intermediário)"] = {
5373,
},
["Torcer Mão"] = {
5376,
5377,
5383,
},
["Fingir de Morto"] = {
5384,
1225492,
1261698,
1261707,
},
["Totem de Torrente Curativa"] = {
5396,
},
["Cápsula da Morte"] = {
5395,
5397,
},
["Transformação de Gazban"] = {
5402,
},
["Forma Aquática de Gazban"] = {
5404,
},
["Reabastecer Mana II"] = {
5406,
},
["Missão - Feitiço de Sergra Espinhonegro"] = {
5408,
5409,
},
["Forma de Árvore (Passivo) 2"] = {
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
["Aperto da Garra"] = {
5424,
},
["Esquiva Rápida"] = {
5426,
},
["Finesse com Espadas de 2M"] = {
5454,
5455,
5456,
},
["Poder com Machado de 2M"] = {
5466,
5467,
5468,
},
["Cutilar Armadura"] = {
5480,
5508,
},
["Poder com Espadas"] = {
5481,
5482,
5483,
},
["Forma de Urso"] = {
5487,
5488,
19179,
1289546,
1294092,
},
["Detectar Morto-vivo"] = {
5503,
},
["Conjurar Água"] = {
10141,
10142,
10143,
},
["Poder com Machados"] = {
5509,
5510,
5511,
},
["Encher Frasco"] = {
5512,
},
["Selvageria"] = {
5515,
},
["Poder com Maça de 2M"] = {
5527,
},
["Poder com Maças de 2M"] = {
5528,
5529,
},
["Poder com Maça"] = {
5545,
5547,
},
["Poder da Maça"] = {
5546,
},
["Poder com Maças"] = {
5555,
},
["Lama Atoladora"] = {
5567,
},
["Atropelo"] = {
5568,
15550,
464279,
1240687,
1262926,
},
["Script Test"] = {
5581,
},
["Vislumbre de Instintos"] = {
5583,
},
["Poder da Adaga"] = {
5585,
5586,
5587,
5595,
},
["Ferimento Grave"] = {
5597,
5598,
},
["Manancial de Cura Passivo"] = {
5608,
},
["Selecionar Poder"] = {
5610,
},
["Especialização em Arma de Fogo"] = {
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
["Aura da Sabedoria"] = {
5644,
5647,
7326,
10276,
},
["Impacto Atordoante"] = {
5648,
5649,
},
["Passivo de Charcal"] = {
5667,
},
["Disfarce de Camponês"] = {
5668,
},
["Disfarce de Peão"] = {
5669,
},
["Totem Fonte de Mana"] = {
5678,
},
["Queima da Tocha"] = {
5680,
},
["Charge (TEST)"] = {
5696,
},
["Golpe Atordoante"] = {
5703,
},
["Regeneração da Pedra Vital"] = {
5707,
},
["Rapineiro"] = {
5708,
18144,
23919,
},
["Poder com Cajados"] = {
5715,
5716,
5717,
},
["Pedra de Vida"] = {
1326057,
},
["Maldição Debilitante"] = {
5738,
},
["Especialização em Arco"] = {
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
["Maestria em Bestas"] = {
5757,
5758,
},
["Veneno Entorpecente"] = {
5763,
},
["Urro Ameaçador"] = {
5781,
444522,
},
["Ensinar Evocar Corcel Vil"] = {
5785,
},
["Defesa com Escudo"] = {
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
["Pele Rochosa"] = {
5810,
8314,
},
["Pele Rochosa Passivo"] = {
5811,
},
["Poder com Natureza"] = {
5812,
5813,
5814,
5815,
},
["Concentração da Natureza"] = {
5816,
5817,
5818,
17063,
},
["Foco de Incêndio"] = {
5834,
5837,
5838,
},
["Poder Ígneo"] = {
5835,
5839,
5840,
5841,
},
["Concentração Gélida"] = {
5865,
5867,
5868,
11068,
},
["Poder Gélido"] = {
5866,
5869,
5870,
5871,
},
["Farnesim da Costa Negra"] = {
5888,
},
["Poder Sombrio"] = {
5896,
5898,
5899,
5900,
},
["Enlouquecido"] = {
5915,
425218,
},
["Furtividade do Assombrante"] = {
5916,
},
["Punhalada do Assombrante"] = {
5918,
},
["Poder Sagrado"] = {
5923,
28789,
1226461,
},
["Concentração Sagrada"] = {
5927,
5928,
5929,
},
["Florescer"] = {
5934,
},
["Estocada"] = {
5938,
424799,
424800,
},
["Desvio"] = {
5941,
5942,
5943,
},
["Evade (OLD)"] = {
5944,
},
["Especialização em Arremessar"] = {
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
["Evocar Sabre Fantasma"] = {
5968,
},
["Especialização em Besta"] = {
5969,
5973,
5974,
5975,
5976,
5977,
5979,
},
["Poder com Besta"] = {
5970,
},
["Poder com Bestas"] = {
5971,
5972,
},
["rf"] = {
5978,
},
["Perfurar Armadura"] = {
6016,
1291730,
12097,
1288908,
1310195,
},
["Especialização em Varinha"] = {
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
["Poder com Varinhas"] = {
6094,
6097,
},
["Maestria em Varinhas"] = {
6095,
6096,
},
["Poder com Varinha"] = {
6098,
},
["Far Sight (PT)"] = {
6115,
},
["Combat Swap (DND)"] = {
6119,
6123,
},
["Evocar Perfurador Vekniss"] = {
6122,
},
["Eagle Eye (PT)"] = {
6145,
},
["INVIS Only OFF"] = {
6147,
},
["Disparos Velozes"] = {
6150,
},
["Sorrateiro"] = {
6151,
6153,
6157,
7203,
},
["Furtivo"] = {
6155,
6156,
7204,
7205,
7206,
},
["Perspicaz"] = {
6164,
6170,
6171,
6172,
6173,
7212,
},
["Serpente Ofídea"] = {
6195,
},
["Olho de Águia"] = {
19498,
},
["Fechando"] = {
6233,
6246,
21652,
},
["Incineração"] = {
18459,
},
["Evocação de Fogo-fátuo"] = {
6235,
},
["Forma do Espreitaluna"] = {
6236,
},
["Falar com Animais"] = {
6238,
1264118,
},
["Passivo de Serpente Ofídea"] = {
6243,
},
["Force Target – Salute"] = {
6245,
},
["Disparar Canhão"] = {
24731,
},
["Pisada de Kodo"] = {
6266,
},
["Investida Impetuosa"] = {
6268,
8260,
1327726,
},
["Purificação Serpentina"] = {
6270,
},
["Despertar de Naralex"] = {
6271,
8136,
},
["Eye of Yesmur (PT)"] = {
6272,
},
["Force Target – Talk"] = {
6273,
},
["Manancial de Cura IV Passivo"] = {
6276,
},
["Bind Sight (PT)"] = {
6277,
},
["Robustez do Ajudante"] = {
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
["Batida de Rhahk'Zor"] = {
6304,
},
["Pacto de Sangue"] = {
7871,
7872,
7873,
11768,
11769,
},
["Agressão do Ajudante"] = {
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
["Nutrir Mana"] = {
6327,
},
["Recuperação do Ajudante"] = {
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
["Proteção contra Medo"] = {
459699,
},
["Ciclo Elétrico"] = {
19345,
459703,
},
["[PH] Teleport to Menethil Harbor"] = {
6348,
},
["[PH] Teleport to Auberdine"] = {
6349,
},
["Ruína da Peçonha"] = {
6354,
},
["Beber Garrafa de Moléstia"] = {
6355,
},
["Imunidade a Feitiços"] = {
6356,
6357,
},
["Sedução"] = {
6359,
},
["Beijo Reconfortante"] = {
6362,
7879,
11786,
11787,
},
["Desvanecido"] = {
6408,
},
["Veneno Escorpídeo"] = {
24584,
24588,
24589,
24641,
},
["Desbloqueio de Ashcrombe"] = {
6421,
},
["Self Visual - Sleep 30s (DND)"] = {
6431,
},
["Pisada do Castiga"] = {
6432,
},
["Reflexos Ágeis III"] = {
6433,
},
["Batida do Castiga"] = {
6435,
},
["Martelo do Castiga"] = {
6436,
},
["Empunhar Duas Armas do Castiga Passivo"] = {
6440,
},
["Cápsulas Explosivas"] = {
6441,
},
["Resistência do Ajudante"] = {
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
["Luneta Ornada"] = {
6458,
},
["Pacificado"] = {
6462,
7056,
},
["Evocar Baú Enferrujado"] = {
6464,
},
["Baú Travado"] = {
6465,
},
["Arremesso de Machado"] = {
6466,
},
["Lenhador Desarmado"] = {
6467,
},
["Berserk do Minerador Descarnado"] = {
6468,
},
["Chavinha de Bronze"] = {
6470,
},
["Chavinha de Ferro"] = {
6471,
},
["Lobo Crinavalha"] = {
6479,
1213466,
},
["[PH] Teleport to Felwood"] = {
6483,
},
["[PH] Teleport to Balthule"] = {
6484,
},
["Passivo de Elementais de Sarilus"] = {
6488,
},
["Elementais de Sarilus"] = {
6490,
},
["Efeito de Alimentar Sarilus"] = {
6497,
},
["Passivo de Alimentar Sarilus"] = {
6498,
},
["Mariscos Fervidos"] = {
6499,
},
["Marisco à la Goblin"] = {
6500,
},
["Rugido de Batalha"] = {
6507,
},
["Pó Cegante"] = {
6510,
},
["Resistir a Veneno"] = {
6513,
},
["Arma Afiada +2"] = {
6514,
},
["Arma Afiada +3"] = {
6515,
},
["Arma Afiada +5"] = {
6516,
},
["Adaga com Cabo de Madrepérola"] = {
6517,
},
["Manto com Fecho de Pérola"] = {
6521,
},
["Tremor da Terra"] = {
6524,
},
["Missão – Visual de Purgar"] = {
6528,
},
["Atirar Poeira"] = {
6530,
},
["Rede"] = {
6533,
1283364,
12024,
1303136,
},
["Nuvem Relampejante"] = {
434236,
},
["Evocar Matriarca de Fundolimo"] = {
6536,
},
["Chamado da Floresta"] = {
6537,
},
["Cavar Armadilha"] = {
6538,
6539,
},
["Saltar Alvo"] = {
6545,
},
["Murro"] = {
6552,
6554,
12555,
15615,
19639,
19640,
},
["Penalidade"] = {
364350,
},
["Golpe Decisivo"] = {
6563,
},
["Golpe Selvagem"] = {
6565,
6567,
},
["Fender"] = {
6571,
},
["Revanche"] = {
6572,
6574,
7379,
11600,
11601,
12170,
19130,
28844,
},
["Urro Intimidante"] = {
6576,
6577,
},
["Furar Tornozelo"] = {
6580,
6581,
6582,
},
["Ovo de Rastejante Silitídeo"] = {
6587,
},
["Evocar Larva Silitídea"] = {
6588,
},
["Enxame Silitídeo"] = {
6589,
10722,
},
["Enxame Silitídeo Passivo"] = {
6590,
},
["Efeito de Raiva de Postura (+3)"] = {
6591,
},
["Raiva de Postura (+5 Def)"] = {
6592,
},
["Raiva de Postura (+5 At)"] = {
6593,
},
["Efeito de Raiva de Postura (+5)"] = {
6594,
},
["Filhote da Savana"] = {
6598,
},
["Velocidade do Carrinho da Planície Salgada"] = {
6600,
},
["Carrinho Lento da Planície Salgada"] = {
6601,
},
["Carrinho Normal da Planície Salgada"] = {
6602,
},
["Self Visual - Sleep Until Cancelled  (DND)"] = {
6606,
},
["Açoitar"] = {
6607,
25852,
},
["Arma Largada"] = {
6608,
23365,
25057,
25655,
},
["Raiva"] = {
16789,
1231242,
},
["Evocar Bebê de Fundolimo"] = {
6629,
},
["Furtividade Evanescente"] = {
6634,
6718,
},
["Veneno de Lerdeza"] = {
6645,
},
["Force Target – Bow"] = {
6655,
},
["Evocar Mensageira Serpente"] = {
6657,
},
["Arnês Barbaresco"] = {
6661,
},
["Instinto de Sobrevivência"] = {
6664,
6666,
6669,
},
["Criar Pergaminho"] = {
6671,
},
["Contágio Tóxico"] = {
6672,
},
["Chamado do Enxame Silitídeo"] = {
6677,
},
["Imunidade: Doença"] = {
6681,
},
["Veste Inferior do Teurgo"] = {
6690,
},
["Portal Dimensional"] = {
6700,
},
["Desbravamento"] = {
6711,
19559,
},
["Teste da Fé"] = {
6714,
},
["Teste de Fé"] = {
6716,
},
["[PH] Teleport to Theramore"] = {
6719,
},
["Luz de Eluna"] = {
1259799,
},
["Silêncio"] = {
1224125,
},
["Cabeçada"] = {
6730,
1291712,
11650,
14102,
15652,
25788,
},
["Identificar Linhagem"] = {
6741,
},
["Sede de Sangue"] = {
23881,
23892,
23893,
23894,
437765,
438358,
1245940,
1325968,
},
["Test Combo"] = {
6747,
},
["Test Finishing"] = {
6748,
},
["Revés Amplo"] = {
6749,
},
["Revés Amplo Passivo"] = {
6750,
},
["Efeito Secundário do Veneno Fraco"] = {
6752,
},
["Tapa!"] = {
6754,
},
["Contar Piada"] = {
6755,
},
["Create House (TEST)"] = {
6757,
},
["Efeito de Febre Festeira"] = {
6759,
},
["Teste de Saber"] = {
6766,
},
["Malho"] = {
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
["Cobertura de Pelocardo"] = {
6813,
},
["Força Corrompida"] = {
6816,
},
["Agilidade Corrompida"] = {
6817,
},
["Intelecto Corrompido"] = {
6818,
},
["Vigor Corrompido"] = {
6819,
23244,
},
["Agilidade Corrompida Passivo"] = {
6820,
},
["Força Corrompida Passivo"] = {
6821,
},
["Vigor Corrompido Passivo"] = {
6822,
23245,
},
["Intelecto Corrompido Passivo"] = {
6823,
},
["Self Visual - Stun 10s (DND)"] = {
6844,
},
["Força da Pedra"] = {
6864,
},
["Criar Tubérculo"] = {
6900,
},
["Droga de Krazek"] = {
6903,
},
["Evocar Pesadelos Alucinantes"] = {
6905,
24681,
24728,
24729,
},
["Força da Natureza"] = {
1281765,
1281782,
1319550,
},
["Esconder-se"] = {
6920,
},
["Carga do Galhassombra"] = {
6921,
},
["Efeito Secundário do Urro de Fortitude"] = {
6923,
},
["Remover Polimorfia"] = {
6924,
},
["Dádiva dos Xavianos"] = {
6925,
},
["Talho do Assombrante"] = {
6927,
462586,
},
["Nalpak (TEST)"] = {
6954,
},
["Câmera de Carro Gnômico"] = {
6955,
},
["Sorvo de Sangue"] = {
11015,
11898,
22644,
437715,
},
["Efeito Secundário de Derrubar"] = {
6961,
7095,
},
["Ajudante Evocado"] = {
6962,
},
["Enfeitiçar Fera"] = {
6973,
},
["Golpe com Finta"] = {
6995,
},
["Tiro Explosivo"] = {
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
["Forma de Pedra"] = {
7020,
20594,
},
["Câmera de Carro Goblínico"] = {
7022,
},
["Tiro de Francoatirador"] = {
7030,
7031,
7032,
},
["Charm+ (TEST)"] = {
7033,
},
["Torcida da Corrida de Goblins"] = {
7035,
},
["Torcida da Corrida de Gnomos"] = {
7036,
},
["Evocar Assombração"] = {
7067,
},
["Evocar Lacaio de Tervosh"] = {
7076,
},
["Teleporte Simples"] = {
7077,
7141,
12980,
},
["Teleporte Simples Grupo"] = {
7078,
7143,
},
["Teleporte Simples Outro"] = {
7079,
},
["Enjaular"] = {
16045,
16068,
},
["Canalização do Javatusco"] = {
7083,
},
["Danificar Carro"] = {
7084,
},
["Intimidação"] = {
24394,
1324494,
},
["Dissimular"] = {
7104,
7939,
8218,
11013,
22766,
1256991,
},
["Disparo Falso"] = {
7105,
8682,
},
["Transfusão de Sangue"] = {
28470,
},
["Colete de Couro Feito à Mão"] = {
7126,
},
["Ilusão Passivo"] = {
7131,
},
["Evocar Ilusões Lupinas"] = {
7132,
},
["Calças de Couro Escuro"] = {
7135,
},
["Carga Sombria"] = {
7137,
},
["Expor Fraqueza"] = {
409504,
409507,
409959,
},
["Sono Rochoso"] = {
7144,
},
["Varredura Descendente"] = {
7145,
},
["Calças do Guardião"] = {
7147,
439114,
439115,
},
["Omoplatas Barbarescas"] = {
7151,
},
["CreatureSpecial"] = {
7155,
},
["Luvas do Guardião"] = {
7156,
},
["Tisana de Respiração Aquática"] = {
7179,
},
["Poção Maior de Cura"] = {
7182,
},
["Controle Perdido"] = {
7184,
},
["Esporas de Mithril"] = {
7215,
},
["Espigão de Escudo de Ferro"] = {
9784,
},
["Contrapeso de Arma"] = {
7217,
},
["Braçadeiras de Escama Dourada"] = {
7223,
},
["Proteção Gélida"] = {
11189,
},
["ABOUT TO SPAWN"] = {
7265,
},
["Duelar"] = {
7266,
},
["Rastejar"] = {
7267,
},
["Nuvem de Poeira"] = {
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
["Enxame Ceifador"] = {
7277,
},
["Evocar Enxame Ceifador"] = {
7278,
},
["Encolhimento"] = {
7289,
8066,
10096,
11892,
13010,
15802,
24054,
},
["Sifão da Alma"] = {
17804,
403863,
1270576,
},
["Forma de Zumbi"] = {
7293,
},
["Parada Gastronômica"] = {
7336,
7337,
7338,
7339,
},
["Gnomês"] = {
7340,
},
["Zandáli"] = {
7341,
},
["Talho Amplo"] = {
7342,
11837,
25814,
},
["Rebotocar"] = {
7344,
},
["Fogo Aconchegante"] = {
7353,
7358,
1232234,
},
["Travado"] = {
7355,
},
["Chamada da Guarda"] = {
7356,
},
["Fogueira Brilhante"] = {
7359,
7361,
25085,
},
["Acender Tocha"] = {
462387,
},
["Postura de Defesa Passiva"] = {
7376,
},
["Postura de Berserker Passiva"] = {
7381,
},
["Subjugar"] = {
7384,
7887,
11584,
11585,
14895,
17198,
24407,
1282733,
},
["Fender Armadura"] = {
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
["Localizar Irmão"] = {
7392,
},
["Talho Giratório"] = {
7394,
},
["Nascimento"] = {
7398,
20480,
26047,
26262,
26586,
1265981,
},
["Malho Pesado de Cobre"] = {
7408,
},
["Encantamento"] = {
7411,
7412,
7413,
13920,
1240946,
1240957,
1240968,
1240981,
},
["Encantamento de Aprendiz"] = {
7414,
},
["Encantamento Profissional"] = {
7415,
},
["Encantamento de Perito"] = {
7416,
},
["Vigor Reduzido"] = {
7419,
},
["Bastão Rúnico de Cobre"] = {
7421,
},
["Absorção Menor"] = {
7423,
7445,
},
["Deflexão Menor"] = {
7427,
},
["Chave de Arco Voltaico"] = {
7430,
},
["Matador Menor de Feras"] = {
7433,
},
["Imbuir Matador de Feras - Arma"] = {
7434,
},
["Quebrar Coisas"] = {
7437,
},
["Resistência Menor"] = {
7438,
7452,
},
["Imbuir Resistência Menor - Manto"] = {
7439,
},
["Intelecto Menor"] = {
7442,
7792,
},
["Absorção Inferior"] = {
7446,
7447,
},
["Imbuir Absorção Inferior - Torso"] = {
7448,
},
["Espírito Menor"] = {
7450,
7456,
},
["Vigor Menor"] = {
7455,
},
["Força Aumentada 01"] = {
7464,
},
["Força Aumentada 02"] = {
7465,
},
["Força Aumentada 03"] = {
7466,
},
["Intelecto Aumentado 01"] = {
7468,
},
["Intelecto Aumentado 02"] = {
7469,
},
["Intelecto Aumentado 03"] = {
7470,
},
["Agilidade Aumentada 01"] = {
7471,
},
["Agilidade Aumentada 02"] = {
7472,
},
["Agilidade Aumentada 03"] = {
7473,
},
["Espírito Aumentado 01"] = {
7474,
},
["Espírito Aumentado 02"] = {
7475,
},
["Espírito Aumentado 03"] = {
7476,
},
["Vigor Aumentado 01"] = {
7477,
},
["Vigor Aumentado 02"] = {
7478,
},
["Vigor Aumentado 03"] = {
7479,
},
["dano"] = {
7482,
},
["Agilidade Aumentada 04"] = {
7490,
},
["Agilidade Aumentada 05"] = {
7491,
},
["Agilidade Aumentada 06"] = {
7492,
},
["Agilidade Aumentada 07"] = {
7493,
},
["Intelecto Aumentado 04"] = {
7494,
},
["Intelecto Aumentado 05"] = {
7495,
},
["Intelecto Aumentado 06"] = {
7496,
},
["Intelecto Aumentado 07"] = {
7497,
},
["Espírito Aumentado 04"] = {
7498,
},
["Espírito Aumentado 06"] = {
7500,
},
["Espírito Aumentado 07"] = {
7501,
},
["Vigor Aumentado 04"] = {
7502,
},
["Vigor Aumentado 05"] = {
7503,
},
["Vigor Aumentado 06"] = {
7504,
},
["Vigor Aumentado 07"] = {
7505,
},
["Força Aumentada 04"] = {
7506,
},
["Força Aumentada 05"] = {
7507,
},
["Força Aumentada 06"] = {
7508,
},
["Força Aumentada 07"] = {
7509,
},
["Perícia Defesa Aumentada"] = {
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
["Perícia Espada de 1M Aumentada"] = {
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
["Perícia Espada de 2M Aumentada"] = {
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
["Perícia Maça de 1M Aumentada"] = {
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
["Perícia Adaga Aumentada"] = {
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
["Perícia Arco Aumentada"] = {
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
["Perícia Armas de Fogo Aumentada"] = {
7536,
7579,
7580,
7581,
7582,
7583,
7584,
27743,
},
["Perícia Machado de 1M Aumentada"] = {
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
["Perícia Machado de 2M Aumentada"] = {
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
["Perícia Maça de 2M Aumentada"] = {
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
["Dano Aumentado – Fera 02"] = {
7590,
},
["Dano Aumentado – Fera 04"] = {
7591,
},
["Dano Aumentado – Fera 06"] = {
7592,
},
["Dano Aumentado – Fera 08"] = {
7593,
},
["Dano Aumentado – Fera 10"] = {
7594,
},
["Dano Aumentado – Fera 12"] = {
7595,
},
["Dano Aumentado – Fera 14"] = {
7596,
},
["Crítico Aumentado 1"] = {
7597,
9132,
},
["Crítico Aumentado 2"] = {
7598,
},
["Crítico Aumentado 3"] = {
7599,
},
["Crítico Aumentado 4"] = {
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
["Veste de Linho Marrom"] = {
7623,
},
["Veste de Linho Branca"] = {
7624,
},
["Explodir"] = {
7670,
},
["Transformação"] = {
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
["Gema Etérea"] = {
7673,
},
["Aumentar Cura 2"] = {
7675,
},
["Aumentar Cura 4"] = {
7676,
},
["Aumentar Cura 7"] = {
7677,
},
["Aumentar Cura 9"] = {
7678,
},
["Aumentar Cura 11"] = {
7679,
},
["Aumentar Cura 13"] = {
7680,
},
["Aumentar Cura 15"] = {
7681,
},
["Aumentar Dano de Fogo 1"] = {
7683,
},
["Aumentar Dano de Fogo 3"] = {
7684,
},
["Aumentar Dano de Fogo 4"] = {
7685,
},
["Aumentar Dano de Fogo 6"] = {
7686,
},
["Aumentar Dano de Fogo 7"] = {
7687,
},
["Aumentar Dano de Fogo 9"] = {
7688,
},
["Aumentar Dano de Fogo 10"] = {
7689,
},
["Aumentar Dano de Natureza 1"] = {
7690,
},
["Aumentar Dano de Natureza 3"] = {
7691,
},
["Aumentar Dano de Natureza 4"] = {
7692,
},
["Aumentar Dano de Natureza 6"] = {
7693,
},
["Aumentar Dano de Natureza 7"] = {
7694,
},
["Aumentar Dano de Natureza 9"] = {
7695,
},
["Aumentar Dano de Natureza 10"] = {
7696,
},
["Aumentar Dano de Gelo 1"] = {
7697,
},
["Aumentar Dano de Gelo 3"] = {
7698,
},
["Aumentar Dano de Gelo 4"] = {
7699,
},
["Aumentar Dano de Gelo 6"] = {
7700,
},
["Aumentar Dano de Gelo 7"] = {
7701,
},
["Aumentar Dano de Gelo 9"] = {
7702,
},
["Aumentar Dano de Gelo 10"] = {
7703,
},
["Aumentar Dano de Sombra 1"] = {
7704,
},
["Aumentar Dano de Sombra 3"] = {
7705,
},
["Aumentar Dano de Sombra 4"] = {
7706,
},
["Aumentar Dano de Sombra 6"] = {
7707,
},
["Aumentar Dano de Sombra 7"] = {
7708,
},
["Aumentar Dano de Sombra 10"] = {
7709,
},
["Aumentar Dano de Sombra 9"] = {
7710,
},
["Efeito do Ritual de Evocação"] = {
7720,
},
["Adicionar Dano de Fogo: Arma 06"] = {
7722,
},
["Adicionar Dano de Fogo: Arma 08"] = {
7723,
},
["Adicionar Dano de Fogo: Arma 10"] = {
7724,
},
["Adicionar Dano de Fogo: Arma 12"] = {
7725,
},
["Adicionar Dano de Fogo: Arma 14"] = {
7726,
},
["Pescador Aprendiz"] = {
7733,
},
["Pescador Profissional"] = {
7734,
},
["Pescador Perito"] = {
7736,
},
["Varas de Pescar"] = {
7738,
},
["Demônio Evocado"] = {
7741,
},
["Estado Visual Gélido"] = {
7742,
},
["Imunidade: Sombra"] = {
7743,
},
["Determinação dos Renegados"] = {
7744,
},
["Vigor Inferior"] = {
7747,
13369,
},
["Evocar Semblante de Tertuliano"] = {
7762,
},
["Ensinar Evocar Diabrete"] = {
7763,
},
["Projeção"] = {
7765,
},
["Sabedoria Inferior"] = {
7768,
},
["Imbuir Sabedoria Menor - Braçadeiras"] = {
7769,
},
["Força Menor"] = {
7780,
},
["Bastão Rúnico de Prata"] = {
7795,
},
["Lâmina de Chamas"] = {
7829,
7874,
7875,
},
["Açoite da Dor"] = {
7876,
7877,
7878,
11781,
11782,
11783,
},
["Botas Rústicas de Bronze"] = {
7817,
},
["Bastão de Prata"] = {
7818,
},
["Perícia de Pesca +5"] = {
7823,
},
["Perícia de Ferraria +10"] = {
7824,
},
["Perícia de Pesca +15"] = {
7825,
},
["Perícia de Pesca +20"] = {
7826,
},
["Óleo de Bocanera"] = {
7836,
},
["Óleo ígneo"] = {
7837,
},
["Poção de Velocidade de Nado"] = {
7841,
},
["Bônus de Dano de Fogo"] = {
7843,
},
["Elixir de Poder de Fogo"] = {
7845,
},
["Espírito Inferior"] = {
7847,
7851,
1248237,
},
["Absorção"] = {
7848,
7849,
1249072,
1249073,
},
["Vigor"] = {
7850,
13370,
},
["Resistência Inferior - Fogo"] = {
7852,
},
["Imbuir Espírito Inferior - Torso"] = {
7853,
},
["Imbuir Absorção - Torso"] = {
7855,
},
["Imbuir Proteção Inferior - Manto"] = {
7865,
},
["Evocar Urso Domado"] = {
7903,
},
["Evocar Pássaro Domado"] = {
7904,
},
["Evocar Javali Domado"] = {
7905,
},
["Evocar Gato Domado"] = {
7906,
},
["Evocar Caranguejo Domado"] = {
7907,
},
["Evocar Crocolisco Domado"] = {
7908,
},
["Evocar Gorila Domado"] = {
7909,
},
["Evocar Raptor Domado"] = {
7910,
},
["Evocar Escorpídeo Domado"] = {
7911,
},
["Evocar Aranha Domada"] = {
7912,
},
["Evocar Moa Domado"] = {
7913,
},
["Evocar Tartaruga Domada"] = {
7915,
},
["Evocar Zevra Domada"] = {
7916,
},
["Disparar Pistola"] = {
7918,
},
["Disparar Besta"] = {
7919,
},
["Bebida Esperta do Mebok"] = {
7920,
},
["Atordoamento da Investida"] = {
7922,
411688,
},
["Estado Visual de Voo"] = {
7923,
},
["Socorrista Perito"] = {
7925,
},
["Bandagem de Seda"] = {
7928,
},
["Antipeçonha"] = {
7934,
},
["Mordida Fatal"] = {
7938,
1283327,
16495,
20539,
1295065,
},
["Imunidade: Gelo"] = {
7940,
},
["Imunidade: Natureza"] = {
7941,
},
["Imunidade: Fogo"] = {
7942,
},
["Ectoplasma Evolutivo (Vermelho)"] = {
7943,
},
["Ectoplasma Evolutivo (Azul)"] = {
7944,
},
["Ectoplasma Evolutivo (Verde)"] = {
7945,
},
["Ectoplasma Evolutivo (Preto)"] = {
7946,
},
["Pausa"] = {
7950,
},
["Pisada de Azrethoc"] = {
7961,
},
["Quebrar Coisas Grandes"] = {
7962,
},
["Bomba de Fumaça"] = {
7964,
8817,
422603,
},
["Forma de Serpente de Cobrahn"] = {
7965,
},
["Evocar Ectoplasma Evolutivo"] = {
7968,
},
["Evocar Ectoplasma do Pesadelo"] = {
7969,
},
["Evocar Trôpego Anormal"] = {
7970,
},
["Evocar Presátera Anormal"] = {
7971,
},
["Evocar Peçonhasa Anormal"] = {
7972,
},
["Evocar Víbora Anormal"] = {
7973,
},
["Voo de Azrethoc"] = {
7974,
},
["Evocar Festômato"] = {
7975,
},
["Evocar Festômato – Efeito de Evocação"] = {
7976,
},
["Mensagem do Festômato – DANCE"] = {
7977,
},
["Ceifa-colheitas Compacta"] = {
7979,
},
["Veneno Retardador"] = {
8601,
},
["Evocar Aliado Arvoroso"] = {
7993,
},
["Arma de Labaredas"] = {
8032,
436519,
},
["Choque Terreno"] = {
408693,
1219379,
},
["Choque de Raio"] = {
8061,
10593,
10594,
},
["Envigorar"] = {
28816,
28817,
437997,
},
["Hora da Festa!"] = {
8067,
},
["Totem Litopele"] = {
8073,
},
["Litopele"] = {
28995,
1251657,
},
["Perícia de Pesca +25"] = {
8082,
},
["Perícia de Pesca +50"] = {
8083,
},
["Perícia de Pesca +75"] = {
8084,
},
["Perícia de Pesca +100"] = {
8085,
},
["Pega-peixes Aquadinâmico"] = {
9271,
},
["Espírito"] = {
13368,
23797,
},
["Vinhas Agarradoras"] = {
8142,
22924,
},
["Totem Sísmico"] = {
78156,
},
["Super Invis"] = {
8149,
24235,
},
["Ataque Surpresa"] = {
8151,
},
["Forma de Coruja"] = {
8153,
},
["Totem de Purificação de Doença"] = {
8173,
},
["Vislumbre de Sapta"] = {
9735,
},
["Invisibilidade de Espírito Elemental"] = {
8203,
},
["Filhotes da Savana"] = {
8210,
},
["Alargar"] = {
8365,
16366,
25462,
},
["Lançamento Rápido"] = {
8215,
},
["Coruja Companheira"] = {
8217,
},
["Fora de Si"] = {
8219,
8220,
},
["Aaaarrrr"] = {
8221,
8222,
},
["Ops!"] = {
8223,
},
["Covardia"] = {
8224,
15709,
},
["Morte Fingida"] = {
8226,
},
["Totem de Labaredas"] = {
79431,
},
["Arma de Fúria dos Ventos"] = {
16363,
439440,
439441,
},
["Escudada"] = {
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
["Cutilada Forte"] = {
8255,
},
["Barragem Rodopiante"] = {
8259,
11410,
},
["Totem de Proteção Elemental"] = {
8262,
},
["Aura do Totem de Proteção Elemental"] = {
8263,
},
["Evocar Estrondor de Terra"] = {
8270,
},
["Evocar Vento Uivante"] = {
8271,
},
["Bônus de Esquiva"] = {
8273,
},
["Evocar Javaliço Domado"] = {
8274,
},
["Evocar Hiena Domada"] = {
8276,
},
["Detecção de Invisibilidade"] = {
8278,
9436,
},
["Detecção de Furtividade"] = {
8279,
469789,
},
["Estouro Sônico"] = {
8281,
23918,
468012,
},
["Desordem"] = {
8285,
25744,
},
["Evocar Espírito Javali"] = {
8286,
},
["dano2"] = {
8295,
},
["Fundir Cobre em Lote"] = {
8296,
},
["Ilusão de Senhor do Medo Perm."] = {
8321,
},
["Fantasma"] = {
8326,
9036,
20584,
1222773,
1278162,
},
["Fechadura de Exercício"] = {
8334,
},
["Defeito de Mobilidade"] = {
8346,
},
["Fixar Alvo"] = {
8347,
},
["Nova de Fogo"] = {
408339,
409938,
},
["Ajustar Posição"] = {
8352,
},
["Hostilidade Serena"] = {
8353,
},
["Incitar Hostilidade"] = {
8354,
},
["Explorar Fraqueza"] = {
8355,
24016,
470537,
},
["Dado por Morto"] = {
8359,
8555,
},
["Evocar Guardião Aqua"] = {
8372,
},
["Mana Shield (PT)"] = {
8373,
},
["Esmagamento em Arco"] = {
8374,
16169,
28168,
},
["Totem Agarraterra"] = {
8376,
8378,
},
["Agarraterra"] = {
8377,
1269433,
},
["Atacando"] = {
8386,
},
["Hipercovarde"] = {
8392,
},
["Evocar Moa Marfim"] = {
8396,
},
["Raio Bifurcado"] = {
407767,
407771,
},
["Vestido Simples"] = {
8465,
},
["Vestido Branco de Lã"] = {
8467,
},
["Camisa Branca do Espadachim"] = {
8483,
},
["Camisa Vermelha do Espadachim"] = {
8489,
},
["Totem de Fúria dos Ventos"] = {
8516,
10608,
10610,
78159,
},
["Grogue Cervevada"] = {
8553,
},
["Bebendo Grogue Cervevada"] = {
8554,
},
["Símbolo da Vida"] = {
1272441,
},
["Evocar Espreitaluna Raquítico"] = {
8594,
},
["Vingança"] = {
16909,
20049,
20050,
426195,
426469,
1231201,
},
["Morte do Pelocardo"] = {
8603,
},
["Receita: Ovo Assado com Ervas"] = {
8605,
},
["Evocar Ciclonium"] = {
8606,
},
["Cyclone Visual Spawn (DND)"] = {
8609,
},
["Esfolamento"] = {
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
["Esfolamento de Aprendiz"] = {
8615,
},
["Esfolamento Profissional"] = {
8619,
},
["Esfolamento de Perito"] = {
8620,
},
["Backstab (TEST)"] = {
8627,
},
["Mandar Combatente da Peleja"] = {
8645,
},
["Chute Rápido"] = {
8646,
15618,
24671,
27620,
},
["Expor Armadura"] = {
8647,
8648,
8649,
8650,
8651,
8652,
11197,
11198,
},
["Conversa do Espectador da Peleja"] = {
8654,
},
["Morte do Pata Molhada"] = {
8655,
},
["Evocar Rastejante"] = {
8656,
},
["Desafiante está Estonteado"] = {
8672,
},
["Ganhar Arma de Redemoinho"] = {
8673,
},
["Bruxo Canalizando"] = {
8675,
},
["Emboscar"] = {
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
["Veneno Instantâneo"] = {
8681,
11345,
11346,
},
["Veneno Instantâneo II"] = {
8687,
},
["Veneno Instantâneo III"] = {
8691,
},
["Pedra de Regresso"] = {
1303762,
},
["Veneno Entorpecente II"] = {
8694,
},
["Uivo Aterrorizante"] = {
8715,
},
["Revés Baixo"] = {
8716,
},
["Bênção das Profundezas Negras"] = {
430947,
431111,
},
["Canalização das Profundezas Negras"] = {
8734,
},
["Teleporte das Profundezas Negras"] = {
8735,
},
["Malha"] = {
8737,
},
["Calças de Seda Lazúli"] = {
8758,
},
["Capuz de Seda Lazúli"] = {
8760,
},
["Bandana de Seda"] = {
8762,
},
["Colete Terrano"] = {
8764,
439100,
439101,
},
["Cinto de Seda Lazúli"] = {
8766,
},
["Fivela de Ferro"] = {
8768,
},
["Veste do Poder"] = {
8770,
},
["Cinto de Seda Carmesim"] = {
8772,
439098,
439099,
},
["Omoplatas de Seda Verde"] = {
8774,
},
["Cinto de Linho"] = {
8776,
},
["Colete de Seda Carmesim"] = {
8791,
},
["Pantalonas de Seda Carmesim"] = {
8799,
},
["Luvas de Seda Carmesim"] = {
8804,
},
["Evocar Escravo Demente de Kurzen"] = {
8813,
},
["Evocar Panteras"] = {
8816,
},
["Guarda de Zanzil"] = {
8832,
},
["Totem da Graça do Ar"] = {
10628,
},
["Dobrando Osso de Canela"] = {
8854,
8855,
},
["Evocar Habitante das Ruínas"] = {
8857,
},
["Ilusão de Guarda Vil Perm."] = {
8872,
},
["Stealth (TEST)"] = {
8874,
},
["Echoes of Lordaeron UNUSED"] = {
8878,
},
["Adaga de Cobre"] = {
8880,
8881,
},
["Defeito das Botas-foguete"] = {
13158,
},
["Morte de Stromgarde"] = {
8894,
},
["Destruir Botas-foguete"] = {
8897,
},
["Bomba de Gás"] = {
8901,
8902,
},
["Escudo Profano"] = {
8909,
},
["Forjar Punho de Verigan"] = {
8912,
},
["Remover Escudo Profano"] = {
8916,
},
["Fogo Lunar"] = {
8922,
},
["Recrescimento"] = {
28744,
1306482,
},
["Evocar Elemental do Fogo"] = {
8985,
448323,
1317170,
},
["Evocar Fantasma Ilusório"] = {
8986,
},
["Pulo do Gato"] = {
9005,
9823,
9827,
},
["Investida Sangrenta"] = {
9007,
9824,
9826,
},
["Criar Cofre de Contenção Cheio"] = {
9010,
},
["Atrair Aparição do Abismo"] = {
9012,
},
["Autoatordoamento – 30 segundos"] = {
9032,
},
["Efeito de Forma Metamórfica"] = {
9033,
},
["Bagata da Fraqueza"] = {
19325,
459710,
},
["Carregar Espinheiro com Raio"] = {
9056,
},
["Manto de Couro Feito à Mão"] = {
9058,
},
["Braçadeiras de Couro Feitas à Mão"] = {
9059,
},
["Aljava de Couro Leve"] = {
9060,
},
["Bornal de Munição Pequeno de Couro"] = {
9062,
},
["Braçadeiras de Couro Leve"] = {
9065,
},
["Calças de Couro Leve"] = {
9068,
},
["Luvas Ágeis de Couro"] = {
9074,
},
["Couro"] = {
9077,
},
["Tecido"] = {
9078,
},
["Criar Fissura"] = {
9079,
},
["Salva de Setas Sombrias"] = {
403628,
403871,
},
["Capacete de Pedra Mágica"] = {
9084,
463002,
466328,
},
["Manifestação de Aparição Etérea"] = {
9096,
},
["Evocar Demônio do Orbe"] = {
9097,
},
["Agilidade Aumentada 08"] = {
9098,
},
["Agilidade Aumentada 09"] = {
9099,
},
["Agilidade Aumentada 10"] = {
9100,
},
["Agilidade Aumentada 11"] = {
9101,
},
["Agilidade Aumentada 12"] = {
9102,
},
["Força Aumentada 08"] = {
9103,
},
["Intelecto Aumentado 08"] = {
9104,
},
["Intelecto Aumentado 09"] = {
9105,
},
["Intelecto Aumentado 10"] = {
9106,
},
["Intelecto Aumentado 11"] = {
9107,
},
["Intelecto Aumentado 12"] = {
9108,
},
["Espírito Aumentado 08"] = {
9109,
},
["Espírito Aumentado 09"] = {
9110,
},
["Espírito Aumentado 10"] = {
9111,
1258496,
1324312,
},
["Espírito Aumentado 11"] = {
9112,
},
["Espírito Aumentado 12"] = {
9113,
},
["Vigor Aumentado 08"] = {
9114,
},
["Vigor Aumentado 09"] = {
9115,
},
["Escudo"] = {
9116,
},
["Vigor Aumentado 10"] = {
9117,
1324674,
},
["Vigor Aumentado 11"] = {
9118,
},
["Vigor Aumentado 12"] = {
9119,
},
["Força Aumentada 09"] = {
9120,
},
["Força Aumentada 10"] = {
9121,
},
["Força Aumentada 11"] = {
9122,
},
["Força Aumentada 12"] = {
9123,
},
["Broquel"] = {
9124,
},
["Transformar: Camponês c/ Lenha"] = {
9127,
},
["Selecionar Poderes Aleatórios"] = {
9135,
26553,
474500,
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
["Morte Massacrista"] = {
9144,
},
["Luvas do Seteiro"] = {
9145,
},
["Criar Orbe do Mago"] = {
9156,
},
["Criar Veste do Mago"] = {
9157,
},
["Guardião Anubisath FdA"] = {
9173,
},
["Sorvete de Morango de Tigule"] = {
9177,
},
["Congelamento Cerebral"] = {
401725,
},
["Aljava Pesada"] = {
9193,
},
["Bornal de Munição de Couro Pesado"] = {
9194,
},
["Armadura de Couro Crepuscular"] = {
9196,
},
["Manto de Couro Gélido"] = {
9198,
},
["Criar Sapta"] = {
1287900,
},
["Braçadeiras Crepusculares"] = {
9201,
},
["Ódio para Zero"] = {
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
["Cinto Crepuscular"] = {
9206,
},
["Ressurreição Escarlate"] = {
9232,
},
["Escarlate Ressuscitado"] = {
9235,
},
["Sono Profundo"] = {
437304,
437306,
1230239,
},
["Agilidade Aumentada 13"] = {
9258,
},
["Agilidade Aumentada 14"] = {
9259,
},
["Intelecto Aumentado 13"] = {
9260,
},
["Intelecto Aumentado 14"] = {
9261,
},
["Espírito Aumentado 13"] = {
9262,
},
["Espírito Aumentado 14"] = {
9263,
},
["Vigor Aumentado 13"] = {
9264,
},
["Vigor Aumentado 14"] = {
9265,
},
["Força Aumentada 13"] = {
9266,
},
["Força Aumentada 14"] = {
9267,
},
["Teleporte para Darnassus – Evento"] = {
9268,
},
["Aumentar Dano de Fogo 16"] = {
9294,
},
["Aumentar Dano de Fogo 17"] = {
9295,
},
["Aumentar Dano de Fogo 19"] = {
9296,
},
["Aumentar Dano de Fogo 20"] = {
9297,
},
["Aumentar Dano de Fogo 21"] = {
9298,
},
["Aumentar Cura 24"] = {
9314,
23796,
},
["Aumentar Cura 26"] = {
9315,
},
["Aumentar Cura 29"] = {
9316,
},
["Aumentar Cura 31"] = {
9317,
},
["Aumentar Cura 33"] = {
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
["Golpe Mortal"] = {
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
1309189,
},
["Aumentar Dano de Natureza 16"] = {
9357,
},
["Aumentar Dano de Natureza 17"] = {
9358,
},
["Aumentar Dano de Natureza 19"] = {
9359,
},
["Aumentar Dano de Natureza 20"] = {
9360,
1248647,
},
["Aumentar Dano de Natureza 21"] = {
9361,
},
["Urso entra em Auberdine"] = {
9372,
},
["Aumentar Dano Mágico 1"] = {
9392,
},
["Aumentar Dano Mágico 2"] = {
9393,
},
["Aumentar Dano Mágico 4"] = {
9394,
},
["Aumentar Dano Mágico 5"] = {
9395,
},
["Aumentar Dano Mágico 6"] = {
9396,
},
["Aumentar Dano Mágico 7"] = {
9397,
},
["Aumentar Dano Mágico 8"] = {
9398,
},
["Aumentar Dano de Fogo 11"] = {
9399,
},
["Aumentar Dano de Fogo 13"] = {
9400,
},
["Aumentar Dano de Fogo 14"] = {
9401,
},
["Aumentar Dano de Gelo 11"] = {
9402,
},
["Aumentar Dano de Gelo 13"] = {
9403,
},
["Aumentar Dano de Gelo 14"] = {
9404,
},
["Crítico Aumentado 5"] = {
9405,
},
["Aumentar Cura 18"] = {
9406,
446470,
},
["Aumentar Cura 20"] = {
9407,
},
["Aumentar Cura 22"] = {
9408,
},
["Aumentar Dano de Natureza 11"] = {
9409,
},
["Aumentar Dano de Natureza 13"] = {
9410,
},
["Aumentar Dano de Natureza 14"] = {
9411,
1293071,
},
["Aumentar Dano de Sombra 11"] = {
9412,
},
["Aumentar Dano de Sombra 13"] = {
9413,
},
["Aumentar Dano de Sombra 14"] = {
9414,
},
["Aumentar Dano Mágico 9"] = {
9415,
},
["Aumentar Dano Mágico 11"] = {
9416,
},
["Aumentar Dano Mágico 12"] = {
9417,
},
["Urso Capturado em Armadilha"] = {
9439,
},
["Fé Inabalável"] = {
9453,
},
["Cura de Tharnariun"] = {
9457,
},
["Nuvem de Fumaça"] = {
9458,
},
["Evocar Gosma do Pântano"] = {
9461,
},
["Fungo Lamapina"] = {
9462,
9463,
},
["Colocando Armadilha de Urso Invis"] = {
9478,
},
["Pedregulho"] = {
9483,
19701,
21071,
21832,
23391,
23392,
26616,
462871,
},
["Trancafiar"] = {
9576,
},
["Furtividade 1"] = {
9590,
},
["Spray de Tinta"] = {
9612,
},
["Evocar Viajante do Abismo"] = {
9615,
},
["Visual Fantasma"] = {
9617,
22650,
28002,
},
["Tornado de Aço"] = {
9633,
433797,
433801,
1231546,
1307066,
1307067,
},
["Forma de Urso Hediondo"] = {
9634,
1289137,
},
["Evocar Espírito do Pântano"] = {
9636,
},
["Evocar Estrondor Gelkis"] = {
9653,
},
["Fúria de Arantir"] = {
9733,
},
["Engano de Arantir"] = {
9736,
9740,
},
["Efeito da Fúria de Arantir"] = {
9737,
},
["Aparição Etérea Torna-se Visível"] = {
9738,
},
["Raiva de Arantir"] = {
9741,
},
["Delete Me"] = {
9743,
},
["Tradução do Jarkal"] = {
9744,
},
["Armadura Aumentada 10"] = {
9760,
},
["Armadura Aumentada 20"] = {
9761,
},
["Armadura Aumentada 30"] = {
9762,
},
["Armadura Aumentada 40"] = {
9763,
},
["Armadura Aumentada 50"] = {
9764,
},
["Armadura Aumentada 60"] = {
9765,
},
["Armadura Aumentada 70"] = {
9766,
},
["Armadura Aumentada 80"] = {
9767,
},
["Armadura Aumentada 90"] = {
9768,
},
["Torre Défias I"] = {
9772,
},
["Espigão de Escudo de Mithril"] = {
9782,
},
["Ferreiro Artífice"] = {
9786,
},
["Forja de Armas"] = {
9787,
},
["Ferreiro de Armaduras"] = {
9788,
},
["Armaria de Artífice"] = {
9789,
},
["Ferreiro de Armaduras Artífice"] = {
9790,
},
["Conserto de Colar do Didiê"] = {
9795,
},
["Praga"] = {
10011,
1222989,
1223047,
1302852,
},
["Olho por Olho"] = {
9799,
},
["Escudo Sagrado"] = {
415703,
},
["Toque de Zanzil"] = {
9810,
},
["Reflexão"] = {
9906,
17106,
22067,
27564,
},
["Peitoral de Aço"] = {
9916,
},
["Pedra de Afiar Maciça"] = {
9918,
},
["Pedra de Amolar Maciça"] = {
9920,
},
["Contrapeso Maciço"] = {
9921,
},
["Ombreiras Pesadas de Mithril"] = {
9926,
},
["Manoplas Pesadas de Mithril"] = {
9928,
},
["Calças de Placa de Mithril"] = {
9931,
},
["Elmo de Placa de Aço"] = {
9935,
},
["Reflexão de Feitiço"] = {
9941,
9943,
10074,
11818,
21118,
23920,
},
["Conjurar Cavalete para Ferramentas de Ladrões"] = {
9949,
},
["Manoplas Veraprata"] = {
9954,
},
["Peitoral Pesado de Mithril"] = {
9959,
},
["Coifa de Mithril"] = {
9961,
},
["Botas Pesadas de Mithril"] = {
9968,
},
["Peitoral Veraprata"] = {
9974,
},
["Conjurar B.G.A.Q. "] = {
9977,
},
["Espadão de Cobre"] = {
9983,
},
["Martelo de Guerra de Bronze"] = {
9985,
},
["Montante de Bronze"] = {
9986,
},
["Machado de Batalha de Bronze"] = {
9987,
},
["Tonto"] = {
9992,
447544,
1297449,
},
["Machado Pesado de Mithril"] = {
9993,
},
["Evocar Louro"] = {
9998,
},
["Instruções: Lâmina Maléfica de Mithril"] = {
10000,
},
["Grande Maça Preta"] = {
10001,
},
["O Despedaçador"] = {
10003,
},
["Lâmina Fantasma"] = {
10007,
},
["Campeão Veraprata"] = {
10015,
},
["100% de Bloqueio"] = {
10021,
},
["Super Furtividade"] = {
10032,
},
["Evocar Estilhaço de Obsidiana"] = {
10061,
},
["Obsidiana Lascada"] = {
10072,
},
["dano3"] = {
10073,
},
["Tempestade de Areia"] = {
10092,
10134,
25160,
},
["Ventos Rigorosos"] = {
10093,
25161,
},
["Tempestades de Areia"] = {
10094,
10132,
},
["Fundir Mithril"] = {
10097,
},
["Fundir Veraprata"] = {
10098,
},
["Repelir"] = {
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
["Rastreamento de Humanoides"] = {
10236,
10237,
},
["Rastreamento de Demônios"] = {
10238,
10239,
},
["Rastrear Mortos-vivos"] = {
10240,
10246,
19884,
},
["Rastreamento de Dragões"] = {
10241,
10244,
},
["Rastreamento de Elementais"] = {
10242,
10245,
},
["Evocar Zumbis de Zul'Farrak"] = {
10247,
},
["Mineração Artífice"] = {
10249,
},
["Despertar Guardiões Terrenos"] = {
10252,
},
["Visual do Anão Desperto Rochoso"] = {
10254,
},
["Petrificado"] = {
10255,
},
["Despertar Protetor da Abóbada"] = {
10258,
},
["Despertar Anão Terreno"] = {
10259,
},
["Self Visual - Sleep 90s (DND)"] = {
10263,
},
["Arkhaedas Morre"] = {
10264,
},
["Ruptura da Veia do Malabarista"] = {
10265,
},
["Perfuração dos Pulmões"] = {
10266,
},
["Dizimar"] = {
10268,
28375,
},
["Julgamento"] = {
10321,
},
["Agro do Chefe de Uldaman"] = {
10340,
},
["Efeito de Guardião"] = {
10342,
},
["Kit de Armadura Grossa"] = {
10487,
},
["Metralhadora"] = {
10346,
15249,
25032,
},
["Archaedas Awaken Visual (DND)"] = {
10347,
},
["Ajustar"] = {
10348,
},
["Ferida Letal"] = {
16411,
},
["Surto Elétrico"] = {
10387,
},
["Evocar Exilado Prismático"] = {
10388,
},
["Aparecimento de Fumaça"] = {
10389,
},
["Falha no Portão"] = {
10390,
},
["Feitiço de Aparecimento de Arugal"] = {
10418,
},
["Fenda Adentro"] = {
10454,
},
["Tremor Menor"] = {
10455,
},
["Pelego Grosso Curado"] = {
10482,
},
["Túnica da Escapada Noturna"] = {
10499,
},
["Bandana da Escapada Noturna"] = {
10507,
},
["Peitoral de Escama de Tartaruga"] = {
10511,
439116,
439117,
},
["Braçadeiras de Escama de Tartaruga"] = {
10518,
},
["Calças da Escapada Noturna"] = {
10548,
},
["Elmo de Escama de Tartaruga"] = {
10552,
},
["Perneiras de Escama de Tartaruga"] = {
10556,
},
["Botas da Escapada Noturna"] = {
10558,
10559,
},
["Molde: Calças do Grande Vodu"] = {
10561,
},
["Molde: Elmo Escorpídeo Resistente"] = {
10571,
},
["Uivo Perfurante"] = {
10576,
12323,
23600,
},
["Destruir Guardas Terrenos"] = {
10604,
},
["Proteção Elemental"] = {
28996,
},
["Manoplas de Escama de Dragão"] = {
10619,
10620,
},
["Elmo Cabeça de Lobo"] = {
10621,
1310990,
},
["Manoplas do Mar"] = {
10630,
},
["Elmo de Fogo"] = {
10632,
},
["Peitoral Emplumado"] = {
10647,
10648,
},
["Peitoral de Escama de Dragão"] = {
10650,
},
["Couraria Dragônica"] = {
10656,
10657,
},
["Couraria Elemental"] = {
10658,
10659,
},
["Couraria Tribal"] = {
10660,
10661,
},
["Coureiro Artífice"] = {
10663,
},
["Guardas Terrenos Destruídos"] = {
10666,
},
["Fúria das Eras"] = {
10670,
},
["Espírito de Javali"] = {
10671,
},
["Golpe do Escórpode"] = {
10672,
},
["Evocar Cacatua"] = {
10681,
},
["Evocar Galinha Selvagem"] = {
10686,
},
["Evocar Galinha d'Angola Branca"] = {
10687,
},
["Repulsão"] = {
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
["Mente Infalível"] = {
10690,
},
["Dominação Espiritual"] = {
10691,
},
["Disenchant (PT)"] = {
10694,
},
["Evocar Faelito"] = {
10700,
},
["Evocar Rã Saltadora"] = {
10701,
},
["Evocar Rã Insular"] = {
10702,
},
["Evocar Coruja da Neve"] = {
10708,
},
["Evocar Coelho-tapiti"] = {
10710,
},
["Evocar Cobra Albina"] = {
10713,
},
["Evocar Corredor Azul"] = {
10715,
},
["Evocar Cobra d'Água Verde"] = {
10718,
},
["Evocar Cobra Coral"] = {
10719,
},
["Evocar Cobra Escarlate"] = {
10720,
},
["Evocar Fogo-fátuo Élfico"] = {
10721,
},
["Queda de Pluma"] = {
10729,
},
["Pacificar"] = {
10730,
},
["Despertar Zumbi de Zul'Farrak"] = {
10731,
},
["Supercarga"] = {
10732,
},
["Anunciar Zumbi de Zul'Farrak"] = {
10747,
},
["Espírito Ascendente"] = {
10767,
},
["Esfolamento de Artífice"] = {
10769,
},
["Criar Barrica do Weegli"] = {
10770,
},
["Fragmentos Estelares"] = {
19350,
459705,
},
["Evocar Moa Marrom"] = {
10800,
},
["Evocar Moa Cinza"] = {
10801,
},
["Evocar Moa Rosa"] = {
10802,
},
["Evocar Moa Roxo"] = {
10803,
},
["Evocar Moa Turquesa"] = {
10804,
},
["Romper Grilhão"] = {
10805,
10834,
10835,
10836,
},
["Dança Fantasma"] = {
10807,
},
["Explosão de Alma"] = {
10828,
},
["Reverter para Mecano-gelâmbulo"] = {
10829,
},
["Campo Refletor"] = {
10831,
1303458,
1303459,
},
["Anulação em Massa"] = {
10832,
},
["Impacto Arcano"] = {
11242,
401729,
},
["Bandagem Grossa de Magitrama"] = {
10841,
},
[" Bandagem Grossa de Magitrama"] = {
10843,
},
["Socorrista Artífice"] = {
10847,
},
["Forma do Espreitaluna (sem invis)"] = {
10849,
},
["Agarrar Arma"] = {
10851,
},
["Rede de Batalha"] = {
10852,
},
["Evocar Inseto"] = {
10858,
},
["Criar Bastão Divinomático"] = {
10859,
},
["Conserto"] = {
10860,
1261425,
},
["Cavalgar Raptor"] = {
10861,
10863,
},
["Lágrima de Razelikh I"] = {
10864,
},
["Lágrima de Razelikh II"] = {
10866,
},
["Espanca-gente"] = {
10887,
},
["Equitação de Morto-vivo"] = {
10906,
},
["Pilotar Mecanostruz"] = {
10907,
10908,
},
["Cavalgar Cavalo Descarnado"] = {
10921,
},
["Gancho"] = {
10966,
18072,
22916,
26007,
438539,
438550,
467365,
},
["Rugido Ecoante"] = {
10967,
},
["Pairar"] = {
11010,
17131,
},
["Vigia Pétreo de Norgannon Passivo"] = {
11011,
},
["Aparecimento do Vigia Pétreo de Norgannon"] = {
11012,
},
["Evocar Prolezinhos Cascasseca"] = {
11018,
},
["Petrificar"] = {
11020,
22692,
436100,
},
["Evocar Parasitas Hazzali"] = {
11023,
},
["Repulsão 500"] = {
11027,
},
["Ilusão da Bispa Tyriona Perm."] = {
11048,
},
["Ilusão de Tyrion Perm."] = {
11067,
},
["Seta de Gelo Aprimorada"] = {
11070,
21229,
},
["Impacto de Fogo Aprimorado"] = {
11078,
},
["Guarda de Zum'rah"] = {
11086,
1294254,
},
["Transformação de Theka"] = {
11089,
},
["Proteção contra Fogo Aprimorada"] = {
11094,
},
["Calcinar Aprimorado"] = {
11095,
},
["Golpe Flamejante Aprimorado"] = {
11108,
24491,
},
["Combustão"] = {
415460,
},
[" Ensinar Perneiras de Guerra Órquicas"] = {
11132,
},
["Bigorna Abençoada"] = {
11147,
},
["Nova Congelante Aprimorada"] = {
11165,
},
["Estilhaçar"] = {
11170,
},
["Permafrio"] = {
11175,
},
["Calafrio do Inverno"] = {
11180,
},
["Nevasca Aprimorada"] = {
11185,
},
["Cone de Frio Aprimorado"] = {
11190,
},
["Derrubar Porta de Zul'Farrak"] = {
11195,
},
["Tratado Recentemente"] = {
11196,
1305047,
},
[" Ensinar Elmo Ornado de Mithril"] = {
11203,
},
[" Ensinar Botas Ornadas de Mithril"] = {
11204,
},
[" Ensinar Peitoral Ornado de Mithril"] = {
11205,
},
["Visual do Objeto do Chefe de Uldaman"] = {
11206,
},
["Canalização Aprimorada"] = {
11237,
},
["Geometria Arcana"] = {
11247,
},
["Anteparo Arcano"] = {
11252,
},
["Contrafeitiço Aprimorado"] = {
11255,
},
["Lampejo Aprimorado"] = {
11262,
12604,
},
["Grande Força"] = {
11332,
11404,
},
["Agilidade Maior"] = {
11333,
13823,
1248437,
},
["Veneno Instantâneo IV"] = {
11341,
},
["Veneno Instantâneo V"] = {
11342,
},
["Veneno Instantâneo VI"] = {
11343,
},
["Fogos de artifício vermelhos para armadilha"] = {
11352,
},
["Veneno Mortal III"] = {
11357,
},
["Veneno Mortal IV"] = {
11358,
},
["Restauração"] = {
23493,
24379,
1232203,
1235473,
1286344,
},
["Teleportar para Gnomeregan"] = {
11362,
},
["Fuga da Banda de Bly"] = {
11365,
},
["Elixir Arcano"] = {
11461,
},
["Intelecto Maior"] = {
11394,
11395,
13664,
13825,
},
["Veneno Entorpecente III"] = {
11400,
},
["Força Maior"] = {
13828,
1248444,
},
["Teleportar para Angra do Butim"] = {
11409,
439691,
},
["Missão – Explodir Navio Pirata"] = {
11440,
},
["Toque Definhado"] = {
11441,
12947,
},
["Poção Maior de Mana"] = {
11448,
},
["Elixir de Agilidade"] = {
11449,
},
["Elixir de Defesa"] = {
11450,
},
["Óleo de Imolação"] = {
11451,
},
["Poção de Restauração"] = {
11452,
},
["Tisana de Detecção de Mortos-vivos"] = {
11460,
},
["Evocar Tesouro de Pirata e Acionar Monstro"] = {
11462,
},
["Evocar Pirata Caçador de Tesouros"] = {
11463,
},
["Elixir de Intelecto Maior"] = {
11465,
},
["Elixir de Agilidade Maior"] = {
11467,
},
["Evocar Guarda de Ventobravo"] = {
11475,
},
["Tisana de Detecção de Demônios"] = {
11478,
},
["Evocar Bucaneiro Caçador de Tesouros"] = {
11485,
},
["Evocar Espadachim Caçador de Tesouros"] = {
11487,
},
["Poção Superior de Cura"] = {
11491,
},
["Efeito da Bombambulante"] = {
11504,
},
["Ativar Bomba A"] = {
11511,
},
["Criar Cartão Perfurado Amarelo"] = {
11512,
451092,
},
["Frasco Vazio"] = {
1307063,
},
["Ativar Bomba 01"] = {
11518,
},
["Ensinar Evocar Súcubo"] = {
11519,
},
["Ensinar Evocar Emissário do Caos"] = {
11520,
},
["Ativar Bomba 02"] = {
11521,
},
[" Poção de Restauração"] = {
11522,
},
["Ativar Bomba 03"] = {
11523,
},
["Ativar Bomba 04"] = {
11524,
},
["Criar Cartão Perfurado Azul"] = {
11525,
},
["Ativar Bomba 05"] = {
11526,
},
["Ativar Bomba 06"] = {
11527,
},
["Criar Cartão Perfurado Vermelho"] = {
11528,
},
["Cura da Lepra!"] = {
11534,
},
["Criar Cartão Perfurado Prismático"] = {
11545,
},
["Agro do Subchefe de Uldaman"] = {
11568,
},
["Compartilhar Informações Gêmeas"] = {
11591,
},
["Alquimista Artífice"] = {
11612,
},
["Evocar Bruto de Orgrimmar"] = {
11632,
},
["Evocar Bravo do Penhasco do Trovão"] = {
11633,
},
["Evocar Sentinela de Darnassus"] = {
11634,
},
["Evocar Montanhista de Altaforja"] = {
11635,
},
["Evocar Necroguarda da Cidade Baixa"] = {
11636,
},
["Frasco Pesado Vazio"] = {
11637,
},
["Evocar Protetor de Mulgore"] = {
11645,
},
["Chamado de Sul'Thraze"] = {
450409,
},
["Maldição dos Elementos"] = {
11723,
11724,
},
["Criar Pedra de Vida (Elevada)"] = {
11731,
},
["Evocar Guardião Sen'jin"] = {
11755,
},
["Evocar Baú Gordunni (COBALTO)"] = {
11756,
},
["Puncionar Armadura"] = {
11791,
},
["Evocar Guarda da Horda"] = {
11794,
},
["Ativar Bomba B"] = {
11795,
},
["Ativar Bomba 01B"] = {
11796,
},
["Ativar Bomba 02B"] = {
11797,
},
["Ativar Bomba 03B"] = {
11798,
},
["Ativar Bomba 04B"] = {
11799,
},
["Ativar Bomba 05B"] = {
11800,
},
["Ativar Bomba 06B"] = {
11801,
},
["Mina Terrestre Ferro Negro"] = {
11802,
},
["Evocar Sentinela de Astranaar"] = {
11803,
},
["Evocar Sentinela de Auberdine"] = {
11804,
},
["Armação da Mina Terrestre"] = {
11816,
11817,
},
["Evocar Sentinelas Mecanoides"] = {
11819,
},
["Rede Eletrificada"] = {
11820,
441453,
},
["dano4"] = {
11821,
},
["Evocar Necroguarda de Pinhaprata"] = {
11822,
},
["Evocar Montanhista de Thelsamar"] = {
11823,
},
["Efeito Secundário Passivo da Bombambulante (100%)"] = {
11830,
},
["Evocar Protetor do Povo"] = {
11855,
},
["Capturar Arvoroso"] = {
11877,
},
["Capturar Arvoroso Desaparecimento"] = {
11878,
},
["Criar Muisec de Arvoroso"] = {
11884,
},
["Batida de Gahz'rilla"] = {
11902,
},
["Evocar Escravo Zangareia"] = {
11904,
},
["Guarda Rede"] = {
11920,
},
["Debilitar"] = {
1232192,
},
["Golpear"] = {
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
["Herborismo Artífice"] = {
11994,
},
["Evocar Gosminha"] = {
12018,
12250,
},
["Aumentar Dano Mágico 18 Aleatório"] = {
12019,
},
["Fixar"] = {
12021,
463171,
1222688,
1315448,
1327368,
1327369,
1330970,
},
["Presença de Espírito"] = {
12043,
},
["Calças Simples de Linho"] = {
12044,
},
["Botas Simples de Linho"] = {
12045,
},
["Kilt Simples"] = {
12046,
},
["Colete de Magitrama Preta"] = {
12048,
439086,
439087,
},
["Perneiras de Magitrama Preta"] = {
12049,
439088,
439089,
},
["Veste de Magitrama Preta"] = {
12050,
},
["Evocação"] = {
28763,
456397,
},
["Calças de Umbratrama"] = {
12052,
},
["Luvas de Magitrama Preta"] = {
12053,
},
["Veste de Umbratrama"] = {
12055,
},
["Camisa de Magitrama Laranja"] = {
12061,
},
["Bolsa de Magitrama"] = {
12065,
},
["Luvas de Oniritrama"] = {
12067,
},
["Veste de Brasatrama"] = {
12069,
},
["Colete de Oniritrama"] = {
12070,
},
["Luvas de Umbratrama"] = {
12071,
},
["Bandana de Magitrama Preta"] = {
12072,
},
["Botas de Magitrama Preta"] = {
12073,
},
["Omoplatas de Magitrama Preta"] = {
12074,
},
["Omoplatas de Umbratrama"] = {
12076,
},
["Vestido Preto Simples"] = {
12077,
},
["Bolsa de Magitrama Vermelha"] = {
12079,
},
["Botas de Umbratrama"] = {
12082,
},
["Botas de Brasatrama"] = {
12088,
},
["Diadema de Oniritrama"] = {
12092,
},
["Evocar Espírito de Mortívago Atal'ai"] = {
12095,
},
["Espigão de Escudo"] = {
12099,
1283083,
12782,
446355,
},
["Comer Cadáver Atal'ai"] = {
12134,
},
["Consumir Cadáver"] = {
12139,
},
["Molde: Luvas de Magitrama Vermelhas"] = {
12143,
},
["Evocar Esqueleto Atal'ai"] = {
12151,
12504,
},
["Feridas Profundas"] = {
12162,
12834,
23255,
23256,
},
["Especialização em Arma de Duas Mãos"] = {
12163,
20111,
},
["Rasgar Músculos"] = {
12166,
1283405,
},
["Surpresa Moldaço Ferro Negro"] = {
12168,
},
["Alfaiataria Artífice"] = {
12181,
},
["Disparo do Atirador Perito"] = {
12198,
},
["Homem Atingido!"] = {
12218,
},
["Teleporte para os Colossos Gêmeos"] = {
12241,
12242,
},
["Jato de Teia"] = {
12252,
},
["Efeito Secundário de Veneno Virulento"] = {
12254,
16428,
21645,
22413,
},
["Add Moogly Radius (PT)"] = {
12256,
},
["Evocar Lança-sombras"] = {
12258,
},
["Colete de Cobre Grosseiro"] = {
12260,
},
["Mestre de Armas"] = {
12281,
12284,
12700,
1290261,
},
["Golpe Heroico Aprimorado"] = {
12282,
},
["Investida Aprimorada"] = {
12285,
},
["Dilacerar Aprimorado"] = {
12286,
21831,
},
["Trovoada Aprimorada"] = {
12287,
},
["Murro Aprimorado"] = {
12288,
12707,
12708,
},
["Cortar Tendão Aprimorado"] = {
12289,
23694,
},
["Subjugar Aprimorado"] = {
12290,
12963,
},
["Golpes a Esmo"] = {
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
["Proficiência Tática Aprimorada"] = {
12295,
},
["Controle de Raiva"] = {
12296,
},
["Antecipação"] = {
12297,
16254,
20096,
},
["Especialização em Escudo"] = {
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
["Fúria Sanguinária Aprimorada"] = {
12301,
},
["Provocar Aprimorado"] = {
12302,
12765,
},
["Levantar Escudo Aprimorado"] = {
12307,
12944,
12945,
},
["Fender Armadura Aprimorado"] = {
12308,
},
["Resistência em Combate"] = {
12310,
17427,
17428,
17429,
},
["Trombada com Escudo Aprimorada"] = {
12311,
},
["Muralha de Escudos Aprimorada"] = {
12312,
},
["Desarmar Aprimorado"] = {
12313,
},
["Brado de Batalha Aprimorado"] = {
12318,
12857,
12858,
12860,
12861,
},
["Ímpeto"] = {
12319,
12966,
15088,
16256,
16257,
17687,
},
["Crueldade"] = {
12320,
},
["Voz Estrondosa"] = {
12321,
},
["Ira Descontrolada"] = {
12322,
12964,
},
["Brado Desmoralizador Aprimorado"] = {
12324,
12876,
12877,
12878,
12879,
},
["Raiva Interior Aprimorada"] = {
12325,
12863,
12864,
12865,
12866,
},
["Brado Desafiador Aprimorado"] = {
12327,
12886,
},
["Desejo de Matar"] = {
12328,
},
["Cutilada Aprimorada"] = {
12329,
},
["Latórico, o Negro"] = {
12332,
},
["Atal'ai Altar Light Visual (DND)"] = {
12348,
},
["Scorch Talent Test (PT)"] = {
12379,
},
["Canalização Sombria"] = {
12380,
21157,
1300424,
1307178,
1322287,
},
["Dinamite Maciça"] = {
12586,
},
["Evocar Serviçal Descarnado"] = {
12420,
1220519,
1266681,
1322054,
},
["Bomba de Fragmentação de Mithril"] = {
12603,
},
["Evil God Counterspell"] = {
12458,
},
["Ruptura do Gelo"] = {
12472,
},
["Invisibilidade de Erânicos, o Acorrentado"] = {
12495,
},
["Totem de Esqueletos Atal'ai"] = {
12506,
12507,
446339,
},
["Canalização de Água"] = {
12508,
},
["Teleportar para Torre de Azshara"] = {
12509,
12510,
},
["Combinar Tocha"] = {
12511,
},
["Kalaran Conjura Tocha"] = {
12512,
},
["Teleportar da Torre de Azshara"] = {
12520,
12521,
},
["Visual do Vulto de Erânicos Passivo"] = {
12535,
},
["Missão – Evocar Arvoroso"] = {
12537,
},
["Garra Voraz"] = {
12538,
15608,
16553,
17470,
1327078,
1327079,
},
["Putrefação do Carniçal"] = {
12539,
12541,
16800,
},
["Bomba de Alto-explosivo"] = {
12619,
},
["Vencer Planícies"] = {
12566,
12567,
12568,
12821,
1259918,
1299038,
},
["Criar Pedra do Juramento da Revoada de Ysera"] = {
12578,
},
["Núcleo de Força de Ouro"] = {
12584,
},
["Pó Explosivo Maciço"] = {
12585,
},
["Tubo de Mithril"] = {
12589,
},
["Micro-ajustador Giromático"] = {
12590,
},
["Gatilho Instável"] = {
12591,
},
["Óculos Ígneos"] = {
12594,
},
["Bacamarte de Mithril"] = {
12595,
},
["Projéteis Mithrílicos de Alto Impacto"] = {
12596,
},
["Carcaça de Mithril"] = {
12599,
},
["Harmonização Mágica"] = {
12606,
},
["Tisana Olho de Gato"] = {
12609,
},
["Morte do Capataz Ferro Negro"] = {
12613,
},
["Óculos Cor-de-rosa"] = {
12618,
},
["Cartuchos Giroscópicos de Mithril"] = {
12621,
},
["Lente Verde"] = {
12622,
},
["Supressão"] = {
12623,
18174,
},
["Dragonete Mecânico de Mithril"] = {
12749,
23050,
},
["Evocar Hakkar"] = {
12639,
},
["Evocar Espectros Álgidos"] = {
12642,
12670,
12671,
},
["Esclarecimento"] = {
415729,
},
["Engenheiro Artífice"] = {
12657,
},
["Banir Espectros Álgidos"] = {
12660,
},
["Consumição da Alma"] = {
1289430,
},
["Gemologia de Profissional"] = {
12680,
12683,
},
["Gemology - Copper (DND)"] = {
12681,
},
["Gemology - Tin (DND)"] = {
12682,
},
["Gemologia de Perito"] = {
12687,
},
["Gemólogo Perito"] = {
12688,
},
["Gemology - Iron (DND)"] = {
12689,
},
["Gemology - Mithril (DND)"] = {
12690,
},
["Gemologia de Artífice"] = {
12691,
},
["Gemólogo Artífice"] = {
12692,
},
["Aparecimento A da Sala de Ídolo"] = {
12694,
},
["Efeito Bônus de Carregar Raiva"] = {
12695,
12696,
},
["Longa Tontura"] = {
12705,
},
["Explosão da Gema"] = {
12710,
},
["Receita de Combustível de Foguete Goblínico"] = {
12715,
},
["Morteiro Goblínico"] = {
12716,
12768,
},
["Flecha Explosiva"] = {
12719,
},
["Caixabum Goblínica"] = {
12720,
},
["Rádio Goblínico"] = {
12722,
},
["Boneco de Belnistrasz"] = {
12728,
},
["Esmagamento Terrestre"] = {
12734,
},
["Evocar Dragonete Mitrílico"] = {
12736,
},
["Evocar Serviçal Infernal"] = {
12740,
},
["Raio Gnômico da Morte"] = {
13279,
13280,
13493,
},
["(DND) Belnistrasz Idol Shutdown Visual"] = {
12774,
},
["Desafio"] = {
12792,
},
["Revanche Aprimorada"] = {
12797,
},
["Pancada de Concussão"] = {
12809,
22427,
1324556,
},
["Tremida da Câmera da Sala de Ídolo"] = {
12816,
},
["Matança de Demônios 18"] = {
12822,
},
["Matança de Demônios 36"] = {
12823,
},
["Concentração de Feitiço"] = {
12854,
1297076,
},
["Batida Aprimorada"] = {
12862,
},
["Estado de Veneno"] = {
12881,
},
["Visão ao Longe"] = {
436475,
},
["Teleportar para Razelikh"] = {
12885,
13142,
},
["Batida Circular"] = {
12887,
25322,
1309763,
},
["Instruções de Cilindro Marchetado de Mithril"] = {
12895,
},
["Alarme Móvel"] = {
12900,
},
["Radioamador Gnômico"] = {
12904,
},
["Casquete Gnômico de Controle Mental"] = {
13181,
26740,
},
["Efeito de Maldição Vil"] = {
12941,
12942,
12943,
},
["Fedor Pútrido"] = {
12946,
},
["Avatar de Hakkar Evocado"] = {
12948,
},
["Aparecimento do Chefe Final da Sala de Ídolo"] = {
12949,
},
["Determinação Férrea"] = {
12962,
},
["Último Recurso"] = {
12975,
12976,
},
["Matador de Mortos-vivos 39"] = {
12981,
},
["Criar Pergaminho de Yeh'kinya"] = {
12998,
},
["Raio Encolhedor"] = {
13003,
},
["Crescer"] = {
13004,
22788,
},
["Fúria de Amnennar"] = {
13009,
},
["Dissolver Armadura"] = {
13013,
},
["Chá de Espinheira-dourada"] = {
13028,
},
[" Chá de Espinheira-dourada"] = {
13029,
},
["Elixir Potente de Sangue de Troll"] = {
13030,
},
["Teleportar para Chão"] = {
13044,
},
["Redomático"] = {
13099,
13119,
13138,
13139,
16566,
},
["Aspecto do Falcão"] = {
25406,
},
["Frango de Batalha"] = {
13166,
},
["Fúria das Galinhas"] = {
13168,
},
["Força Aumentada 15"] = {
13198,
},
["Veneno Ferino"] = {
13220,
13221,
},
["Veneno Ferino II"] = {
13228,
},
["Veneno Ferino III"] = {
13229,
},
["Veneno Ferino IV"] = {
13230,
},
["Morteiro: Recarregado"] = {
13240,
},
["Evocar Bomba Goblínica"] = {
13258,
},
["Bomba de Estimação Passivo"] = {
13260,
},
["Desencantar"] = {
13262,
},
["Defeito"] = {
13320,
422410,
},
["Evocar Transponder"] = {
13325,
},
["Investida Impensada"] = {
13327,
22646,
},
["Arremessar Chave de Boca"] = {
13398,
15619,
},
["Furtividade Menor"] = {
13418,
},
["Vá para Casa"] = {
13461,
},
["Bloqueio Menor"] = {
13462,
},
["Evocar Mini Pragas de Pétala Sangrenta"] = {
13463,
},
["Fórmula: Encantamento Inferior de Proteção - Escudo"] = {
13465,
},
["Criar Arca de Relíquias"] = {
13487,
},
["Matança de Feras 63"] = {
13492,
},
["Suicídio Silencioso (Gelo)"] = {
13520,
},
["Resistência Inferior - Sombra"] = {
13523,
},
["Encantamento Inferior de Absorção - Torso"] = {
13539,
},
["Canalização Verde"] = {
13540,
},
["Gatilhos de Repulsão 500"] = {
13541,
13566,
},
["Evocar Ovo de Galinha"] = {
13563,
},
["Gatilho Simulado"] = {
13567,
18350,
409858,
},
["Velocidade de Montaria"] = {
1315080,
},
["Aura de Aceleração"] = {
13589,
},
["Aumentar Dano Arcano 1"] = {
13590,
},
["Aumentar Dano Arcano 3"] = {
13591,
},
["Aumentar Dano Arcano 4"] = {
13592,
},
["Aumentar Dano Arcano 6"] = {
13593,
},
["Aumentar Dano Arcano 7"] = {
13594,
},
["Aumentar Dano Arcano 9"] = {
13595,
},
["Aumentar Dano Arcano 10"] = {
13596,
},
["Aumentar Dano Arcano 11"] = {
13597,
},
["Aumentar Dano Arcano 13"] = {
13598,
},
["Aumentar Dano Arcano 14"] = {
13599,
},
["Aumentar Dano Arcano 16"] = {
13601,
},
["Aumentar Dano Arcano 17"] = {
13602,
},
["Aumentar Dano Arcano 19"] = {
13603,
},
["Aumentar Dano Arcano 20"] = {
13604,
},
["Aumentar Dano Arcano 21"] = {
13605,
},
["Rede com Ganchos"] = {
13608,
14030,
15609,
},
["Atributos Menores"] = {
13624,
},
["Atributos Inferiores"] = {
13625,
},
["Bastão Rúnico Dourado"] = {
13628,
},
["Vigor Maior"] = {
13639,
13827,
},
["Matador de Feras Inferior"] = {
13650,
},
["Matador Inferior de Elementais"] = {
13651,
},
["Aparo Aumentado 1"] = {
13665,
},
["Aparo Aumentado 2"] = {
13667,
},
["Aparo Aumentado 3"] = {
13668,
},
["Esquiva Aumentada 2"] = {
13670,
},
["Esquiva Aumentada 3"] = {
13671,
},
["Esquiva Aumentada 4"] = {
13672,
},
["Esquiva Aumentada 5"] = {
13673,
},
["Bloqueio Aumentado 1"] = {
13674,
21466,
21467,
21468,
21469,
21470,
},
["Bloqueio Aumentado 2"] = {
13675,
21471,
21472,
21473,
21474,
},
["Bloqueio Aumentado 3"] = {
13676,
21475,
21476,
21477,
},
["Bloqueio Aumentado 4"] = {
13677,
21478,
21479,
21480,
21481,
},
["Bloqueio Aumentado 6"] = {
13678,
21486,
21487,
21488,
21489,
},
["Bloqueio Inferior"] = {
13690,
},
["Urro Hediondo"] = {
13692,
},
["Fórmula: Encantamento de Esfolamento - Luvas"] = {
13699,
},
["Encantamento Inferior de Atributos - Torso"] = {
13701,
},
["Bastão Rúnico de Veraprata"] = {
13702,
},
["Precisão"] = {
13705,
20189,
456382,
1225295,
1306583,
},
["Carnificina"] = {
13706,
13709,
13960,
16459,
1290312,
},
["Especialização em Arma de Punho"] = {
13707,
13966,
13967,
13968,
13969,
442890,
},
["Deflexão"] = {
13713,
13922,
16462,
19295,
20060,
1248664,
},
["Especialização em Duas Armas"] = {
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
["Quebrar Rebimboca"] = {
13727,
},
["Golpes Eficientes"] = {
13732,
},
["Agilidade Aumentada 15"] = {
13735,
},
["Esfaquear Aprimorado"] = {
13741,
},
["Disparada Aprimorada"] = {
13743,
30918,
},
["Seta Arcana"] = {
1327505,
},
["Adrenalina"] = {
13750,
28752,
1219288,
},
["Chute Aprimorado"] = {
13754,
},
["Armadilha Imolante"] = {
1230899,
},
["Evocar Cavalo de Guerra"] = {
13820,
1279400,
},
["Atributos"] = {
13824,
},
["Espírito Maior"] = {
13826,
},
["Aumentar Dano de Fogo 29"] = {
13830,
},
["Mineração Avançada"] = {
13838,
},
["Herborismo Avançado"] = {
13839,
},
["Furtividade Inferior"] = {
13840,
},
["Vigor Superior"] = {
13862,
19985,
},
["Rajada de Lâminas"] = {
13877,
1226883,
1230700,
1234071,
},
["Efeito Secundário de Veneno Definhante"] = {
13886,
},
["Velocidade Menor"] = {
13889,
},
["Punho de Ragnaros"] = {
13902,
20277,
},
["Prece Desesperada"] = {
19338,
459702,
},
["Criar Totem de Elemental"] = {
13909,
},
["Forçar Criar Totem Elemental"] = {
13910,
},
["Aura de Agni"] = {
13913,
13914,
},
["Intelecto Superior"] = {
13918,
19987,
},
["Encantador Artífice"] = {
13921,
},
["Velocidade de Montaria Menor"] = {
13927,
},
["Aceleração Menor"] = {
13928,
},
["Deflexão Inferior"] = {
13930,
},
["Encantamento Maior de Impacto - Arma de 2M"] = {
13938,
},
["NPC PORT TEST"] = {
13954,
},
["Mestre da Enganação"] = {
13958,
},
["Criar Estandarte de Krom'zar"] = {
13965,
},
["Camuflagem"] = {
13975,
},
["Iniciativa"] = {
13976,
13977,
},
["Escorregadio"] = {
13981,
},
["Armação"] = {
13983,
15250,
},
["Poder de ataque 24"] = {
14027,
},
["Poder de ataque 40"] = {
14049,
},
["Suicídio de Missão"] = {
14050,
},
["Poder de ataque 60"] = {
14052,
},
["Poder de ataque 50"] = {
14056,
},
["Oportunidade"] = {
14057,
},
["Aturdir Aprimorado"] = {
14076,
14094,
14095,
},
["Emboscada Aprimorada"] = {
14079,
},
["Vigarice"] = {
14082,
},
["Distração Aprimorada"] = {
14084,
},
["Poder de ataque 36"] = {
14089,
},
["Sumiu"] = {
14093,
},
["Matança de Demônios 45"] = {
14097,
},
["Matança de Demônios 117"] = {
14098,
},
["Pancada Potente"] = {
14099,
1294312,
19132,
},
["Rugido Aterrorizante"] = {
14100,
1294313,
29685,
1324618,
1327713,
},
["Impacto Gélido"] = {
27808,
},
["Efeito Secundário de Veneno de Pétala Sangrenta"] = {
14111,
},
["Vinha Esfoladora"] = {
14112,
},
["Venenos Aprimorados"] = {
14113,
21881,
},
["Ácido Escavador"] = {
14120,
},
["Letalidade"] = {
14128,
},
["Febre Muculenta"] = {
14130,
},
["Efeito Secundário de Febre Muculenta"] = {
14133,
},
["Malícia"] = {
14138,
},
["Impiedade"] = {
14143,
},
["Ataques Impiedosos"] = {
14144,
},
["Malevolência"] = {
14156,
14157,
449919,
1310949,
},
["Assassinato"] = {
14158,
},
["Golpe de Misericórdia"] = {
14162,
},
["Retalhar Aprimorado"] = {
14165,
},
["Expor Armadura Aprimorado"] = {
14168,
1310697,
},
["Lâminas Serrilhadas"] = {
14171,
461327,
461328,
},
["Golpe no Rim Aprimorado"] = {
14174,
},
["Sangue Frio"] = {
14177,
},
["Golpes Implacáveis"] = {
14179,
438545,
468807,
},
["Efeito dos Golpes Implacáveis"] = {
14181,
1314102,
},
["Premeditação"] = {
14183,
},
["Preparação"] = {
14185,
422621,
},
["Selar o Destino"] = {
14186,
14189,
},
["Matança de Feras 27"] = {
14198,
},
["Ovo de Gorishi"] = {
14205,
},
["Evocar Verme Gorishi"] = {
14206,
},
["JD Explosão"] = {
14208,
},
["Evocar Morcevil Enraivecido"] = {
14252,
},
["Golpe Fantasmagórico"] = {
14278,
1329326,
},
["Guardião Anubisath Selecionado"] = {
14291,
474553,
},
["Lançar Tocha"] = {
14292,
},
["Varinha Mágica Inferior"] = {
14293,
},
["Evocar Mantícora Enraivecida"] = {
14307,
},
["Evocar Grifo Enraivecido"] = {
14313,
},
["Evocar Hipogrifo Enraivecido"] = {
14329,
},
["Agilidade Aumentada 16"] = {
14330,
},
["Dilaceração Feroz"] = {
14331,
16095,
},
["Agilidade Aumentada 17"] = {
14369,
},
["Agilidade Aumentada 18"] = {
14371,
},
["Bastão Dourado"] = {
14379,
},
["Bastão de Veraprata"] = {
14380,
},
["Agilidade Aumentada 19"] = {
14383,
},
["Agilidade Aumentada 20"] = {
14384,
},
["Agilidade Aumentada 21"] = {
14385,
},
["Agilidade Aumentada 22"] = {
14386,
},
["Agilidade Aumentada 23"] = {
14387,
},
["Agilidade Aumentada 24"] = {
14388,
},
["Agilidade Aumentada 25"] = {
14389,
},
["Agilidade Aumentada 26"] = {
14390,
},
["Agilidade Aumentada 27"] = {
14391,
},
["Agilidade Aumentada 28"] = {
14392,
},
["Agilidade Aumentada 29"] = {
14393,
},
["Agilidade Aumentada 30"] = {
14394,
},
["Agilidade Aumentada 31"] = {
14395,
},
["Agilidade Aumentada 32"] = {
14396,
},
["Agilidade Aumentada 33"] = {
14397,
},
["Agilidade Aumentada 34"] = {
14398,
},
["Agilidade Aumentada 35"] = {
14399,
},
["Agilidade Aumentada 36"] = {
14400,
},
["Agilidade Aumentada 37"] = {
14401,
},
["Agilidade Aumentada 38"] = {
14402,
},
["Agilidade Aumentada 39"] = {
14403,
},
["Agilidade Aumentada 40"] = {
14404,
},
["Intelecto Aumentado 15"] = {
14405,
},
["Intelecto Aumentado 16"] = {
14406,
},
["Intelecto Aumentado 17"] = {
14407,
},
["Intelecto Aumentado 18"] = {
14408,
},
["Intelecto Aumentado 19"] = {
14409,
},
["Intelecto Aumentado 20"] = {
14410,
},
["Intelecto Aumentado 21"] = {
14411,
},
["Intelecto Aumentado 22"] = {
14412,
},
["Intelecto Aumentado 23"] = {
14413,
},
["Intelecto Aumentado 24"] = {
14414,
},
["Intelecto Aumentado 25"] = {
14415,
},
["Intelecto Aumentado 26"] = {
14416,
},
["Intelecto Aumentado 27"] = {
14417,
},
["Intelecto Aumentado 28"] = {
14418,
},
["Intelecto Aumentado 29"] = {
14419,
},
["Intelecto Aumentado 30"] = {
14420,
},
["Intelecto Aumentado 31"] = {
14421,
},
["Intelecto Aumentado 32"] = {
14422,
},
["Intelecto Aumentado 33"] = {
14423,
},
["Intelecto Aumentado 34"] = {
14424,
},
["Intelecto Aumentado 35"] = {
14425,
},
["Intelecto Aumentado 36"] = {
14426,
},
["Intelecto Aumentado 37"] = {
14427,
},
["Intelecto Aumentado 38"] = {
14428,
},
["Intelecto Aumentado 39"] = {
14429,
},
["Intelecto Aumentado 40"] = {
14430,
},
["Espírito Aumentado 15"] = {
14433,
},
["Espírito Aumentado 16"] = {
14435,
},
["Espírito Aumentado 17"] = {
14436,
},
["Espírito Aumentado 18"] = {
14437,
},
["Espírito Aumentado 19"] = {
14438,
},
["Espírito Aumentado 20"] = {
14439,
},
["Espírito Aumentado 21"] = {
14440,
},
["Espírito Aumentado 22"] = {
14441,
},
["Espírito Aumentado 23"] = {
14442,
},
["Espírito Aumentado 24"] = {
14444,
},
["Espírito Aumentado 25"] = {
14447,
},
["Espírito Aumentado 26"] = {
14448,
},
["Espírito Aumentado 27"] = {
14449,
},
["Espírito Aumentado 28"] = {
14450,
},
["Espírito Aumentado 29"] = {
14451,
},
["Espírito Aumentado 30"] = {
14452,
},
["Espírito Aumentado 31"] = {
14453,
},
["Espírito Aumentado 32"] = {
14454,
},
["Espírito Aumentado 33"] = {
14455,
},
["Espírito Aumentado 34"] = {
14456,
},
["Espírito Aumentado 36"] = {
14457,
},
["Espírito Aumentado 37"] = {
14458,
},
["Espírito Aumentado 38"] = {
14459,
},
["Espírito Aumentado 39"] = {
14460,
},
["Espírito Aumentado 40"] = {
14461,
},
["Vigor Aumentado 15"] = {
14462,
},
["Vigor Aumentado 16"] = {
14463,
},
["Vigor Aumentado 17"] = {
14464,
},
["Vigor Aumentado 18"] = {
14465,
},
["Vigor Aumentado 19"] = {
14466,
},
["Vigor Aumentado 20"] = {
14467,
},
["Vigor Aumentado 21"] = {
14468,
},
["Vigor Aumentado 22"] = {
14469,
},
["Vigor Aumentado 23"] = {
14470,
},
["Vigor Aumentado 24"] = {
14471,
},
["Vigor Aumentado 25"] = {
14472,
},
["Vigor Aumentado 26"] = {
14473,
},
["Vigor Aumentado 27"] = {
14474,
},
["Vigor Aumentado 28"] = {
14475,
},
["Vigor Aumentado 29"] = {
14476,
},
["Vigor Aumentado 30"] = {
14477,
},
["Vigor Aumentado 31"] = {
14478,
},
["Vigor Aumentado 32"] = {
14479,
},
["Vigor Aumentado 33"] = {
14480,
},
["Vigor Aumentado 34"] = {
14481,
},
["Vigor Aumentado 35"] = {
14482,
},
["Vigor Aumentado 36"] = {
14483,
},
["Vigor Aumentado 37"] = {
14484,
},
["Vigor Aumentado 38"] = {
14485,
},
["Vigor Aumentado 39"] = {
14486,
},
["Vigor Aumentado 40"] = {
14487,
},
["Força Aumentada 16"] = {
14488,
},
["Força Aumentada 17"] = {
14489,
},
["Força Aumentada 18"] = {
14490,
},
["Força Aumentada 19"] = {
14491,
},
["Força Aumentada 20"] = {
14492,
},
["Força Aumentada 21"] = {
14493,
},
["Força Aumentada 22"] = {
14494,
},
["Força Aumentada 23"] = {
14495,
},
["Força Aumentada 24"] = {
14496,
},
["Força Aumentada 25"] = {
14497,
},
["Força Aumentada 26"] = {
14498,
},
["Força Aumentada 27"] = {
14499,
},
["Força Aumentada 28"] = {
14500,
},
["Força Aumentada 29"] = {
14501,
},
["Força Aumentada 30"] = {
14502,
},
["Força Aumentada 31"] = {
14503,
},
["Força Aumentada 32"] = {
14504,
},
["Força Aumentada 33"] = {
14505,
},
["Força Aumentada 34"] = {
14506,
},
["Força Aumentada 35"] = {
14507,
},
["Força Aumentada 36"] = {
14508,
},
["Força Aumentada 37"] = {
14509,
},
["Força Aumentada 38"] = {
14510,
},
["Força Aumentada 39"] = {
14511,
},
["Força Aumentada 40"] = {
14512,
},
["Agilidade Mental"] = {
14520,
},
["Determinação Inabalável"] = {
14522,
},
["Determinação Silenciosa"] = {
14523,
},
["Martírio"] = {
14531,
},
["Resistência ao Fogo Aumentada 01"] = {
14540,
},
["Resistência ao Gelo Aumentada 01"] = {
14541,
},
["Resistência ao Gelo Aumentada 02"] = {
14542,
},
["Resistência ao Gelo Aumentada 06"] = {
14543,
},
["Resistência ao Gelo Aumentada 03"] = {
14544,
},
["Resistência ao Gelo Aumentada 04"] = {
14545,
},
["Resistência ao Gelo Aumentada 05"] = {
14546,
},
["Resistência ao Gelo Aumentada 07"] = {
14547,
},
["Resistência ao Gelo Aumentada 08"] = {
14548,
},
["Resistência ao Gelo Aumentada 09"] = {
14549,
},
["Resistência ao Gelo Aumentada 10"] = {
14550,
},
["Resistência ao Gelo Aumentada 11"] = {
14551,
},
["Resistência ao Gelo Aumentada 12"] = {
14552,
},
["Resistência ao Gelo Aumentada 14"] = {
14553,
},
["Resistência ao Gelo Aumentada 13"] = {
14554,
},
["Resistência ao Gelo Aumentada 15"] = {
14555,
},
["Resistência ao Gelo Aumentada 16"] = {
14556,
},
["Resistência ao Gelo Aumentada 17"] = {
14557,
},
["Resistência ao Gelo Aumentada 19"] = {
14558,
},
["Resistência ao Gelo Aumentada 20"] = {
14559,
},
["Resistência ao Gelo Aumentada 21"] = {
14560,
},
["Resistência ao Gelo Aumentada 22"] = {
14561,
},
["Resistência ao Gelo Aumentada 23"] = {
14562,
},
["Resistência ao Gelo Aumentada 25"] = {
14563,
},
["Resistência ao Gelo Aumentada 26"] = {
14564,
},
["Matança de Feras 30"] = {
14565,
},
["Resistência ao Gelo Aumentada 27"] = {
14566,
},
["Resistência ao Gelo Aumentada 28"] = {
14567,
},
["Resistência ao Gelo Aumentada 29"] = {
14568,
},
["Resistência ao Gelo Aumentada 30"] = {
14569,
},
["Resistência ao Gelo Aumentada 31"] = {
14570,
},
["Resistência ao Gelo Aumentada 32"] = {
14571,
},
["Resistência ao Gelo Aumentada 33"] = {
14572,
},
["Resistência ao Gelo Aumentada 34"] = {
14573,
},
["Resistência ao Gelo Aumentada 35"] = {
14574,
},
["Resistência ao Gelo Aumentada 36"] = {
14575,
},
["Resistência ao Gelo Aumentada 37"] = {
14576,
},
["Resistência ao Gelo Aumentada 38"] = {
14577,
},
["Resistência ao Gelo Aumentada 39"] = {
14578,
},
["Resistência ao Gelo Aumentada 40"] = {
14579,
},
["Resistência ao Gelo Aumentada 18"] = {
14580,
},
["Resistência ao Gelo Aumentada 24"] = {
14581,
},
["Resistência ao Fogo Aumentada 02"] = {
14582,
},
["Resistência ao Fogo Aumentada 03"] = {
14583,
},
["Resistência ao Fogo Aumentada 04"] = {
14584,
},
["Resistência ao Fogo Aumentada 05"] = {
14585,
},
["Resistência ao Fogo Aumentada 06"] = {
14586,
},
["Resistência ao Fogo Aumentada 07"] = {
14587,
},
["Resistência ao Fogo Aumentada 08"] = {
14588,
},
["Resistência ao Fogo Aumentada 09"] = {
14589,
},
["Resistência ao Fogo Aumentada 10"] = {
14590,
1324673,
},
["Resistência ao Fogo Aumentada 11"] = {
14591,
},
["Resistência ao Fogo Aumentada 12"] = {
14592,
},
["Resistência ao Fogo Aumentada 13"] = {
14593,
},
["Resistência ao Fogo Aumentada 14"] = {
14594,
},
["Resistência ao Fogo Aumentada 15"] = {
14595,
},
["Resistência ao Fogo Aumentada 16"] = {
14596,
},
["Resistência ao Fogo Aumentada 17"] = {
14597,
},
["Resistência ao Fogo Aumentada 18"] = {
14598,
},
["Resistência ao Fogo Aumentada 19"] = {
14599,
},
["Resistência ao Fogo Aumentada 20"] = {
14600,
},
["Resistência ao Fogo Aumentada 21"] = {
14601,
},
["Resistência ao Fogo Aumentada 22"] = {
14602,
},
["Resistência ao Fogo Aumentada 23"] = {
14603,
},
["Resistência ao Fogo Aumentada 24"] = {
14604,
},
["Resistência ao Fogo Aumentada 25"] = {
14605,
460962,
},
["Resistência ao Fogo Aumentada 26"] = {
14606,
},
["Resistência ao Fogo Aumentada 27"] = {
14607,
},
["Resistência ao Fogo Aumentada 28"] = {
14608,
},
["Resistência ao Fogo Aumentada 29"] = {
14609,
},
["Resistência ao Fogo Aumentada 30"] = {
14610,
},
["Resistência ao Fogo Aumentada 31"] = {
14611,
},
["Resistência ao Fogo Aumentada 32"] = {
14612,
},
["Resistência ao Fogo Aumentada 33"] = {
14613,
},
["Resistência ao Fogo Aumentada 34"] = {
14614,
},
["Resistência ao Fogo Aumentada 35"] = {
14615,
},
["Resistência ao Fogo Aumentada 36"] = {
14616,
},
["Resistência ao Fogo Aumentada 37"] = {
14617,
},
["Resistência ao Fogo Aumentada 38"] = {
14618,
},
["Resistência ao Fogo Aumentada 39"] = {
14619,
},
["Resistência ao Fogo Aumentada 40"] = {
14620,
},
["Resistência à Natureza Aumentada 01"] = {
14622,
},
["Resistência à Natureza Aumentada 02"] = {
14623,
},
["Resistência à Natureza Aumentada 03"] = {
14624,
},
["Resistência à Natureza Aumentada 04"] = {
14625,
},
["Resistência à Natureza Aumentada 05"] = {
14626,
},
["Resistência à Natureza Aumentada 07"] = {
14627,
},
["Resistência à Natureza Aumentada 08"] = {
14628,
},
["Resistência à Natureza Aumentada 09"] = {
14629,
},
["Resistência à Natureza Aumentada 10"] = {
14630,
},
["Resistência à Natureza Aumentada 06"] = {
14631,
},
["Resistência à Natureza Aumentada 11"] = {
14632,
},
["Resistência à Natureza Aumentada 12"] = {
14633,
},
["Resistência à Natureza Aumentada 13"] = {
14634,
},
["Resistência à Natureza Aumentada 14"] = {
14635,
},
["Resistência à Natureza Aumentada 15"] = {
14636,
},
["Resistência à Natureza Aumentada 16"] = {
14637,
},
["Resistência à Natureza Aumentada 17"] = {
14638,
},
["Resistência à Natureza Aumentada 18"] = {
14639,
},
["Resistência à Natureza Aumentada 19"] = {
14640,
},
["Resistência à Natureza Aumentada 20"] = {
14641,
},
["Evocar Lacaio Canisvil"] = {
14642,
},
["Resistência à Natureza Aumentada 21"] = {
14643,
},
["Resistência à Natureza Aumentada 22"] = {
14644,
},
["Resistência à Natureza Aumentada 23"] = {
14645,
},
["Resistência à Natureza Aumentada 24"] = {
14646,
},
["Resistência à Natureza Aumentada 25"] = {
14647,
},
["Resistência à Natureza Aumentada 26"] = {
14648,
},
["Resistência à Natureza Aumentada 27"] = {
14649,
},
["Resistência à Natureza Aumentada 28"] = {
14650,
},
["Resistência à Natureza Aumentada 29"] = {
14651,
},
["Resistência à Natureza Aumentada 30"] = {
14652,
},
["Resistência à Natureza Aumentada 31"] = {
14653,
},
["Resistência à Natureza Aumentada 32"] = {
14654,
},
["Resistência à Natureza Aumentada 33"] = {
14655,
},
["Resistência à Natureza Aumentada 34"] = {
14656,
},
["Resistência à Natureza Aumentada 35"] = {
14657,
},
["Resistência à Natureza Aumentada 36"] = {
14658,
},
["Resistência à Natureza Aumentada 37"] = {
14659,
},
["Resistência à Natureza Aumentada 38"] = {
14660,
},
["Resistência à Natureza Aumentada 39"] = {
14661,
},
["Resistência à Natureza Aumentada 40"] = {
14662,
},
["Resistência à Sombra Aumentada 01"] = {
14663,
},
["Resistência ao Arcano Aumentada 01"] = {
14664,
},
["Resistência à Sombra Aumentada 02"] = {
14665,
},
["Resistência à Sombra Aumentada 03"] = {
14666,
},
["Resistência à Sombra Aumentada 04"] = {
14667,
},
["Resistência à Sombra Aumentada 05"] = {
14668,
},
["Resistência à Sombra Aumentada 06"] = {
14669,
},
["Resistência à Sombra Aumentada 07"] = {
14670,
},
["Resistência à Sombra Aumentada 08"] = {
14671,
},
["Resistência à Sombra Aumentada 09"] = {
14672,
},
["Resistência à Sombra Aumentada 10"] = {
14673,
},
["Resistência à Sombra Aumentada 11"] = {
14674,
},
["Resistência à Sombra Aumentada 12"] = {
14675,
},
["Resistência à Sombra Aumentada 13"] = {
14676,
},
["Resistência à Sombra Aumentada 14"] = {
14677,
},
["Resistência à Sombra Aumentada 15"] = {
14678,
},
["Resistência à Sombra Aumentada 16"] = {
14679,
},
["Resistência à Sombra Aumentada 17"] = {
14680,
},
["Resistência à Sombra Aumentada 18"] = {
14681,
},
["Resistência à Sombra Aumentada 19"] = {
14682,
},
["Resistência à Sombra Aumentada 20"] = {
14683,
},
["Resistência à Sombra Aumentada 21"] = {
14684,
},
["Resistência à Sombra Aumentada 22"] = {
14685,
},
["Resistência à Sombra Aumentada 23"] = {
14686,
},
["Resistência à Sombra Aumentada 24"] = {
14687,
},
["Resistência à Sombra Aumentada 25"] = {
14688,
},
["Resistência à Sombra Aumentada 26"] = {
14689,
},
["Resistência à Sombra Aumentada 27"] = {
14690,
},
["Resistência à Sombra Aumentada 28"] = {
14691,
},
["Resistência à Sombra Aumentada 29"] = {
14692,
},
["Resistência à Sombra Aumentada 30"] = {
14693,
},
["Resistência à Sombra Aumentada 31"] = {
14694,
},
["Resistência à Sombra Aumentada 32"] = {
14695,
},
["Resistência à Sombra Aumentada 33"] = {
14696,
},
["Resistência à Sombra Aumentada 35"] = {
14697,
},
["Resistência à Sombra Aumentada 36"] = {
14698,
},
["Resistência à Sombra Aumentada 37"] = {
14699,
},
["Resistência à Sombra Aumentada 38"] = {
14700,
},
["Resistência à Sombra Aumentada 39"] = {
14701,
},
["Resistência à Sombra Aumentada 40"] = {
14702,
},
["Resistência à Sombra Aumentada 34"] = {
14703,
},
["Resistência ao Arcano Aumentada 02"] = {
14704,
},
["Resistência ao Arcano Aumentada 03"] = {
14705,
},
["Resistência ao Arcano Aumentada 04"] = {
14706,
},
["Resistência ao Arcano Aumentada 05"] = {
14707,
},
["Resistência ao Arcano Aumentada 06"] = {
14708,
},
["Resistência ao Arcano Aumentada 07"] = {
14709,
},
["Resistência ao Arcano Aumentada 08"] = {
14710,
},
["Resistência ao Arcano Aumentada 09"] = {
14711,
},
["Resistência ao Arcano Aumentada 10"] = {
14712,
},
["Resistência ao Arcano Aumentada 11"] = {
14713,
},
["Resistência ao Arcano Aumentada 12"] = {
14714,
},
["Resistência ao Arcano Aumentada 13"] = {
14715,
},
["Resistência ao Arcano Aumentada 14"] = {
14716,
},
["Resistência ao Arcano Aumentada 15"] = {
14717,
},
["Resistência ao Arcano Aumentada 16"] = {
14718,
},
["Resistência ao Arcano Aumentada 17"] = {
14719,
},
["Resistência ao Arcano Aumentada 18"] = {
14720,
},
["Resistência ao Arcano Aumentada 19"] = {
14721,
},
["Resistência ao Arcano Aumentada 20"] = {
14722,
},
["Resistência ao Arcano Aumentada 21"] = {
14723,
},
["Resistência ao Arcano Aumentada 22"] = {
14724,
},
["Resistência ao Arcano Aumentada 23"] = {
14725,
},
["Resistência ao Arcano Aumentada 24"] = {
14726,
},
["Resistência ao Arcano Aumentada 25"] = {
14727,
},
["Resistência ao Arcano Aumentada 26"] = {
14728,
},
["Resistência ao Arcano Aumentada 27"] = {
14729,
},
["Resistência ao Arcano Aumentada 28"] = {
14730,
},
["Resistência ao Arcano Aumentada 29"] = {
14731,
},
["Resistência ao Arcano Aumentada 30"] = {
14732,
},
["Resistência ao Arcano Aumentada 31"] = {
14733,
},
["Resistência ao Arcano Aumentada 32"] = {
14734,
},
["Resistência ao Arcano Aumentada 33"] = {
14735,
},
["Resistência ao Arcano Aumentada 34"] = {
14736,
},
["Resistência ao Arcano Aumentada 35"] = {
14737,
},
["Resistência ao Arcano Aumentada 36"] = {
14738,
},
["Resistência ao Arcano Aumentada 37"] = {
14739,
},
["Resistência ao Arcano Aumentada 38"] = {
14740,
},
["Resistência ao Arcano Aumentada 39"] = {
14741,
},
["Resistência ao Arcano Aumentada 40"] = {
14742,
},
["Espírito Flamejante"] = {
14744,
},
["Fogo Interior Aprimorado"] = {
14747,
},
["Palavra de Poder Aprimorada: Escudo"] = {
14748,
},
["Palavra de Poder Aprimorada: Fortitude"] = {
14749,
14767,
},
["Exaurir Mana Aprimorado"] = {
14750,
},
["Concentração Interior"] = {
14751,
},
["Parado"] = {
14775,
},
["Aparecimento C da Sala de Ídolo"] = {
14801,
},
["Aparecimento B da Sala de Ídolo"] = {
14802,
},
["Armadura Aumentada 200"] = {
14803,
},
["Copy of Release Rageclaw"] = {
14804,
},
["Varinha Mágica Maior"] = {
14807,
},
["Varinha Mística Inferior"] = {
14809,
},
["Varinha Mística Maior"] = {
14810,
439134,
439135,
},
["Caneca Usada de Ferro Negro"] = {
14813,
},
["Empatia"] = {
14816,
},
["Autoatordoamento – 15 segundos"] = {
14821,
},
["Raiva da Embriaguez"] = {
14822,
14872,
22835,
},
["Bebendo"] = {
14823,
},
["Test Enchant Fire Weapon"] = {
14847,
},
["Efeito Visual de Remover Talento"] = {
14867,
},
["Estupor Ébrio"] = {
14869,
14870,
},
["Transformação Arei"] = {
14888,
},
["Especialização Sagrada"] = {
14889,
},
["Pancada Apeadora"] = {
14890,
},
["Fundir Ferro Negro"] = {
14891,
14894,
},
["Inspiração"] = {
14892,
},
["Cura Espiritual"] = {
14898,
},
["Orientação Espiritual"] = {
14901,
},
["Mestre Curador"] = {
14904,
15024,
15025,
15026,
15027,
},
["Renovar Aprimorado"] = {
14908,
},
["Luz Calcinante"] = {
14909,
},
["Cura Aprimorada"] = {
14912,
},
["Foco do Crepúsculo"] = {
14913,
},
["Self Visual - Sleep Until Cancelled (DND)"] = {
14915,
16093,
},
["Poção de Amor da Nagmara"] = {
14928,
},
["Aljava Saca-rápido"] = {
14930,
},
["Bornal para Munição de Couro Grosso"] = {
14932,
},
["Espírito Aumentado 35"] = {
14934,
},
["Agilidade Aumentada 41"] = {
14935,
},
["Agilidade Aumentada 42"] = {
14936,
},
["Agilidade Aumentada 43"] = {
14937,
},
["Agilidade Aumentada 44"] = {
14938,
},
["Agilidade Aumentada 45"] = {
14939,
},
["Agilidade Aumentada 46"] = {
14940,
},
["Intelecto Aumentado 41"] = {
14941,
},
["Intelecto Aumentado 42"] = {
14942,
},
["Intelecto Aumentado 43"] = {
14943,
},
["Intelecto Aumentado 44"] = {
14944,
},
["Intelecto Aumentado 45"] = {
14945,
},
["Intelecto Aumentado 46"] = {
14946,
},
["Espírito Aumentado 41"] = {
14947,
},
["Espírito Aumentado 42"] = {
14948,
},
["Espírito Aumentado 43"] = {
14949,
},
["Espírito Aumentado 44"] = {
14950,
},
["Espírito Aumentado 45"] = {
14951,
},
["Espírito Aumentado 46"] = {
14952,
},
["Vigor Aumentado 41"] = {
14953,
},
["Vigor Aumentado 42"] = {
14954,
},
["Vigor Aumentado 43"] = {
14955,
},
["Vigor Aumentado 44"] = {
14956,
},
["Vigor Aumentado 45"] = {
14957,
},
["Vigor Aumentado 46"] = {
14958,
},
["Força Aumentada 41"] = {
14959,
},
["Força Aumentada 42"] = {
14960,
},
["Força Aumentada 43"] = {
14961,
},
["Força Aumentada 44"] = {
14962,
},
["Força Aumentada 45"] = {
14963,
},
["Força Aumentada 46"] = {
14964,
},
["Resistência ao Arcano Aumentada 41"] = {
14965,
},
["Resistência ao Arcano Aumentada 42"] = {
14966,
},
["Resistência ao Arcano Aumentada 43"] = {
14967,
},
["Resistência ao Arcano Aumentada 44"] = {
14968,
},
["Resistência ao Arcano Aumentada 45"] = {
14969,
},
["Resistência ao Arcano Aumentada 46"] = {
14970,
},
["Resistência ao Fogo Aumentada 41"] = {
14971,
},
["Resistência ao Fogo Aumentada 42"] = {
14972,
},
["Resistência ao Fogo Aumentada 43"] = {
14973,
},
["Resistência ao Fogo Aumentada 44"] = {
14974,
},
["Resistência ao Fogo Aumentada 45"] = {
14975,
},
["Resistência ao Fogo Aumentada 46"] = {
14976,
},
["Resistência ao Gelo Aumentada 41"] = {
14977,
},
["Resistência ao Gelo Aumentada 42"] = {
14978,
},
["Resistência ao Gelo Aumentada 43"] = {
14979,
},
["Resistência ao Gelo Aumentada 44"] = {
14980,
},
["Resistência ao Gelo Aumentada 45"] = {
14981,
},
["Resistência ao Gelo Aumentada 46"] = {
14982,
},
["Viril"] = {
14983,
1310708,
},
["Resistência à Natureza Aumentada 41"] = {
14984,
},
["Resistência à Natureza Aumentada 42"] = {
14985,
},
["Resistência à Natureza Aumentada 43"] = {
14986,
},
["Resistência à Natureza Aumentada 44"] = {
14987,
},
["Resistência à Natureza Aumentada 45"] = {
14988,
},
["Resistência à Natureza Aumentada 46"] = {
14989,
},
["Resistência à Sombra Aumentada 41"] = {
14990,
},
["Resistência à Sombra Aumentada 42"] = {
14991,
},
["Resistência à Sombra Aumentada 43"] = {
14992,
},
["Resistência à Sombra Aumentada 44"] = {
14993,
},
["Resistência à Sombra Aumentada 45"] = {
14994,
},
["Resistência à Sombra Aumentada 46"] = {
14995,
},
["Enjoo de Ressurreição"] = {
15007,
},
["Psicometria"] = {
15050,
},
["Movimento de Distração"] = {
15051,
15056,
},
["Teste de Distração"] = {
15054,
15055,
},
["Instabilidade Arcana"] = {
15058,
},
["Nagmara + Pedroso"] = {
15064,
},
["Criar Transcrição de Tabuleta"] = {
15065,
},
["Evocar Emissários do Caos"] = {
15092,
15093,
15094,
},
["Evocar Ilusionários Velassonhos"] = {
15114,
},
["Lampião Cenariano"] = {
15120,
},
["Portal do Escudo Marcado"] = {
15125,
},
["Evocar Diabrete Ardente"] = {
15126,
15127,
447256,
447260,
447297,
447298,
447299,
447300,
},
["Criar Pedra Rutilante"] = {
15187,
},
["Criar Manual do Usuário da Torre de Cristal"] = {
15211,
},
["Nova Sagrada"] = {
437821,
437823,
},
["Conjurar Unguento Pérfido"] = {
15247,
},
["Canelada"] = {
15248,
15617,
},
["Armadilha de Barricas"] = {
15252,
},
["Kit de Reparos Mecânicos"] = {
15255,
},
["Trama Sombria"] = {
15257,
},
["Trevas"] = {
15259,
},
["Concentração Sombria"] = {
15260,
},
["Apagão"] = {
15268,
15323,
15324,
15325,
15326,
},
["Transfusão de Espírito"] = {
15270,
},
["Impacto Mental Aprimorado"] = {
15273,
},
["Desvanecer Aprimorado"] = {
15274,
},
["Palavra Sombria Aprimorada: Dor"] = {
15275,
},
["Enjaular Mirabrasa"] = {
15281,
},
["Mirabrasa Enjaulado"] = {
15282,
},
["Instruções: Peitoral Ferro Negro"] = {
15299,
},
["DEBUG Criar Manual da Rebimboca"] = {
15304,
},
["Afinidade com a Sombra"] = {
15318,
},
["Desaparecimento da Nagmara"] = {
15341,
},
["Criar Amoras do Botão Selvagem"] = {
15342,
},
["Criar Tubérculo de Raiz-açoite"] = {
15343,
},
["Criar Sopro de Dragão Noturno"] = {
15344,
},
["Item +Mana Leg R1"] = {
15345,
},
["Armadura Aumentada 130"] = {
15367,
},
["Item +HP Leg R1"] = {
15388,
},
["Item +AC Leg R1"] = {
15390,
},
["Grito Psíquico Aprimorado"] = {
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
["Açoite Mental"] = {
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
["Teia Envolvente"] = {
15471,
},
["Forma de Sombra"] = {
401980,
412527,
412569,
},
["Explosão de Teia"] = {
15474,
16469,
},
["Item +MANA/FR Leg R3"] = {
15488,
},
["Item +INT/SPI Leg R3"] = {
15489,
},
["Armadura Aumentada 120"] = {
15508,
},
["Petrificado – Visual de Canalizar Lançamento"] = {
15533,
},
["Conjurar Cajado de Comando "] = {
15539,
},
["Armas de punho"] = {
15590,
},
["Força de Vontade"] = {
15595,
18544,
18547,
18548,
18549,
18550,
},
["Mão da Justiça"] = {
15601,
},
["Inimigo de Ferro"] = {
15641,
15642,
},
["Acordar Princesa"] = {
15658,
},
["Princesa Resgatada"] = {
15660,
},
["Armadura Aumentada 100"] = {
15666,
1324287,
},
["Armadura Aumentada 250"] = {
15687,
},
["Matança de Feras 42"] = {
15688,
},
["Matança de Feras 105"] = {
15689,
},
["Armadura Aumentada 150"] = {
15693,
},
["Aumentar Cura 53"] = {
15696,
},
["Evocar Incendiário Lumenoide"] = {
15710,
},
["Evocar Colérico Lumenoide"] = {
15711,
},
["Bumerangue"] = {
15713,
},
["Evocar"] = {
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
["Lampejo da Arena"] = {
15737,
15739,
15740,
15741,
},
["Evocar Dragonete de Viveiro"] = {
15745,
},
["Perturbar Ovo de Viveiro"] = {
15746,
},
["Investida com Escudo"] = {
15749,
1283407,
19131,
},
["Feitiço de Aparecimento de Dragonete de Viveiro"] = {
15750,
},
["Mecanostruz Verde"] = {
15780,
},
["Mecanostruz de Aço"] = {
15781,
},
["Morte do Filhote Sabre-de-Gelo"] = {
15782,
},
["Sopro Elétrico"] = {
24845,
25013,
25014,
25015,
25016,
25017,
},
["Armadura Aumentada 1000"] = {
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
["Poção do Sono sem Sonhos"] = {
15833,
},
["Golpe com a Cauda"] = {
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
["Manancial Superior de Cura"] = {
15869,
},
["Manancial Superior de Cura Passivo"] = {
15872,
},
["Receita: Asa de Morcego Crocante"] = {
15936,
},
["Perícia de Pesca +3"] = {
15956,
},
["Armadura Aumentada 300"] = {
15957,
},
["Resistência à Magia Aumentada 10"] = {
15967,
},
["Adaga de Aço Irisado"] = {
15972,
15974,
},
["Instruções: Lâmina Dourada Calcinante"] = {
15975,
},
["Puncionar"] = {
15976,
1287886,
15978,
21911,
},
[" Machados de Duas Mãos"] = {
15985,
},
["Báculos"] = {
15989,
1302999,
},
["Armas de Punho"] = {
15992,
1303015,
},
["Biju Some"] = {
15993,
},
["Evocar Canisvil Ardente"] = {
16002,
},
["Evocar Guarda Vil Ardente"] = {
16004,
},
["Criar Essência da Reprodução"] = {
16027,
},
["Criar Ovosciloscópio"] = {
16029,
},
["Fusão das Gosmas"] = {
16032,
},
["Concussão"] = {
16035,
},
["Sonda Mental"] = {
16037,
},
["Clamor da Chama"] = {
16038,
},
["Convecção"] = {
16039,
},
["Reverberação"] = {
16040,
},
["Domínio da Terra"] = {
16043,
},
["Força Total do Mirabrasa"] = {
16047,
},
["Crescimento do Mirabrasa"] = {
16048,
16049,
},
["Barreira de Luz"] = {
16051,
},
["Transformação do Mirabrasa"] = {
16052,
},
["Chamas da Revoada Negra"] = {
16054,
},
["Ataque de Nefarius 001"] = {
16069,
},
["Aparecimento do Guarda Vil Ardente"] = {
16074,
},
["Arremessar Machado"] = {
16075,
1249731,
},
["Senhor da Guerra Voone Desarmado Passivo"] = {
16076,
},
["Desaparecimento do Mirabrasa"] = {
16078,
},
["Prova de Fogo"] = {
16086,
},
["Rugido Amedrontador"] = {
16096,
},
["Evocar Filhote de Aranha do Pináculo"] = {
16103,
16416,
16453,
448106,
},
["Cristalizar"] = {
16104,
},
["Chamado do Trovão"] = {
16120,
},
["Alteração de Fase"] = {
16121,
16122,
},
["Expressão de Pré-evocação do Evocador da Mão Negra"] = {
16134,
16135,
},
["Portal de Evocação"] = {
16136,
16139,
},
["Defunto Explosivo"] = {
16140,
16141,
},
["Vermes Cadavéricos"] = {
16142,
},
["Fundir Tório"] = {
16153,
16154,
},
["Concentração Elemental"] = {
16164,
},
["Maestria em Raio"] = {
16579,
16580,
16581,
16582,
},
["Laceral Mão Negra Monta"] = {
16167,
},
["Potencializar Vontade"] = {
16171,
},
["Concentração Totêmica"] = {
16173,
},
["Cura Ancestral"] = {
16176,
},
["Concentração das Marés"] = {
16179,
},
["Orientação da Natureza"] = {
16180,
16196,
16198,
},
["Foco de Cura"] = {
16181,
},
["Onda Curativa Aprimorada"] = {
16182,
},
["Reencarnação Aprimorada"] = {
16184,
},
["Totens Restauradores"] = {
16187,
},
["Rapidez da Natureza"] = {
16188,
17116,
29274,
},
["Proficiência Totêmica"] = {
16189,
},
["Maestria das Marés"] = {
16194,
},
["Congelar Anim"] = {
16245,
},
["Golpes Trovejantes"] = {
16255,
},
["Totens Guardiões"] = {
16258,
},
["Totens de Aprimoramento"] = {
16259,
16295,
},
["Escudo de Raios Aprimorado"] = {
16261,
},
["Lobo Fantasma Aprimorado"] = {
16262,
},
["Armas Elementais"] = {
16266,
},
["Armas Espirituais"] = {
16268,
},
["Maças e Machados de Duas Mãos"] = {
16269,
},
["Atordoamento do Cadáver"] = {
16310,
},
["Toque de Vaelastrasz"] = {
16319,
},
["Evocar Cadáver Alquebrado"] = {
16324,
},
["Evocar Laceral Mão Negra"] = {
16328,
},
["Defesa Incorpórea"] = {
16331,
},
["Toque Divino de Vaelastrasz"] = {
16332,
},
["Evocar Fantasma Rancoroso"] = {
16334,
},
["Evocar Fantasma Iracundo"] = {
16335,
},
["Criar Provisões de Mau'ari"] = {
16351,
},
["Vaelastrasz Aparece"] = {
16354,
},
["Laceral Pede Bônus"] = {
16364,
16365,
},
["Insetos"] = {
16369,
},
["Vermes"] = {
16370,
},
["Ratos"] = {
16371,
},
["Proteção Cromática: Fogo"] = {
16373,
},
["Ozzie Explode"] = {
16379,
},
["Proteção Cromática: Natureza"] = {
16391,
},
["Proteção Cromática: Gelo"] = {
16392,
},
["Banimento de Escama"] = {
16404,
},
["Escaravelhos da Cripta"] = {
16418,
16594,
16795,
1220529,
},
["Confusão do Escaravelho da Cripta"] = {
16420,
},
["Forma de Dragão de Vaelastrasz"] = {
16421,
},
["Suicídio do Escaravelho da Cripta Passivo"] = {
16423,
},
["Suicídio do Escaravelho da Cripta"] = {
16424,
},
["Alien mata Senhor"] = {
16426,
},
["Putrefação Negra"] = {
16448,
},
["Visgo de Verme"] = {
16449,
1302838,
},
["Matar Lacaio de Urok"] = {
16452,
},
["Chamar Amigos"] = {
16457,
},
["Peste do Carniçal"] = {
16458,
},
["Mordidas Purulentas"] = {
16460,
},
["Disenteria Viscosa"] = {
16461,
},
["Transformação de Kirtonos"] = {
16467,
},
["Leite Materno"] = {
16468,
},
["Urok Evocado"] = {
16473,
},
["Criar Gerador de Viveiro"] = {
16474,
},
["Fervor Sangrento"] = {
16487,
16488,
437713,
},
["União dos Ursocardos"] = {
16499,
},
["Libertar Gatinho da Winna"] = {
16502,
},
["Armadilha de Dente-de-sabre Corrompido"] = {
16507,
},
["Rugido Ameaçador"] = {
16508,
1242884,
},
["Corrupted Saber Visual (DND)"] = {
16510,
},
["Hemorragia"] = {
16511,
},
["Venenos Torpes"] = {
16513,
},
["Worg-sentinela"] = {
16527,
},
["Destroy Totems (PT)"] = {
16529,
},
["Proteção de Queimateia"] = {
16530,
},
["Evocar Esqueleto Frágil"] = {
16531,
},
["Visual do Objeto do Mirabrasa"] = {
16532,
},
["Início do Mirabrasa"] = {
16533,
},
["Bônus de Dano do Mirabrasa"] = {
16534,
},
["Bastião"] = {
16538,
},
["Ordens do Trincador"] = {
16548,
},
["Morte por Afogamento"] = {
16555,
16563,
},
["Perturbar Ovo de Viveiro (VELOZ)"] = {
16556,
},
["Destruir Lança"] = {
16557,
16558,
},
["Lacaios de Urok Somem"] = {
16562,
},
["Bílis Pútrida"] = {
16574,
16575,
},
["Diligência Elemental"] = {
16578,
},
["Elixir Nublacuca"] = {
16591,
16593,
16595,
},
["Evocar Zumbi"] = {
16590,
},
["Bênção do Chefe Guerreiro"] = {
16609,
355366,
1304594,
},
["Couro de Navalha"] = {
16610,
},
["Força de Agamaggan"] = {
16612,
},
["Golpe com Raio"] = {
1304536,
1310142,
1310516,
},
["Coração de Leão"] = {
16617,
},
["Espírito do Vento"] = {
16618,
1255944,
1297994,
1317253,
},
["Missão – Evocar Morte de Parasita Temporal"] = {
16619,
},
["Espigão de Escudo de Tório"] = {
16624,
},
["Missão – Evocar Parasita Temporal #2"] = {
16630,
},
["Missão – Evocar Parasita Temporal #3"] = {
16631,
},
["Vaelan Aparece"] = {
16634,
},
["Investida Berserker"] = {
16636,
19471,
22886,
26561,
460765,
460766,
460767,
1270802,
},
["Aumentar Dano de Natureza 34"] = {
16638,
},
["Pedra de Amolar Densa"] = {
16639,
},
["Contrapeso Denso"] = {
16640,
},
["Pedra de Afiar Densa"] = {
16641,
},
["Lépido é Fagueiro"] = {
16710,
},
["Fantasmagórico"] = {
441927,
},
["Esfolador de Lépido"] = {
16718,
},
["Evocar Gerador de Lépido"] = {
16721,
},
["Durability Damage (PT)"] = {
16722,
},
["Segurar Rifle"] = {
16723,
},
["Proficiência Arcana"] = {
16734,
16735,
16736,
16737,
16738,
},
["Recrutador de Lépido Ligado"] = {
16743,
},
["Desembainhar Rifle"] = {
16756,
},
["Alcance Ártico"] = {
16757,
},
["Cócegas de Warosh"] = {
16771,
},
["Disparo de Morteiro"] = {
16786,
},
["Teleporte de Warosh"] = {
16787,
},
["Raiva Furiosa"] = {
16791,
16792,
},
["Transformação de Warosh"] = {
16801,
},
["Conflagração"] = {
461216,
},
["Copy of Simple Teleport"] = {
16807,
},
["Aparecimento do Visgo de Bile"] = {
16809,
},
["Ira Aprimorada"] = {
16814,
1302521,
},
["Alcance da Natureza"] = {
16819,
},
["Fogo Lunar Aprimorado"] = {
16821,
},
["Metamorfo Natural"] = {
16833,
},
["Espinhos Aprimorados"] = {
16836,
16839,
16840,
},
["Brilho da Lua"] = {
16845,
},
["Fogo Estelar Aprimorado"] = {
16850,
24480,
},
["Agressão Feral"] = {
16858,
16859,
16860,
16861,
16862,
},
["Aparecimento dos Visgos de Bile"] = {
16865,
},
["Graça da Natureza"] = {
16880,
},
["Elixir dos Gigantes"] = {
16883,
},
["Pontos de Vida II"] = {
16884,
},
["Agilidade VIII"] = {
16885,
},
["Armadura IV"] = {
16887,
},
["Intelecto IX"] = {
16888,
},
["Elixir Arcano Maior"] = {
16889,
},
["Regeneração IV"] = {
16890,
},
["Fúria Lunar"] = {
16896,
},
["Armas Naturais"] = {
16902,
16903,
16904,
16905,
16906,
},
["Raízes Enredantes Aprimoradas"] = {
16918,
},
["Atordoamento do Fogo Estelar"] = {
16922,
},
["Pelego Grosso"] = {
16929,
19609,
1306459,
},
["Impacto Brutal"] = {
16940,
},
["Garras Afiadas"] = {
16942,
},
["Instinto Feral"] = {
16947,
},
["Frenesi de Sangue"] = {
16953,
16958,
16959,
403352,
412507,
445285,
},
["Ataques Retalhadores"] = {
16966,
},
["Despedaçar Aprimorado"] = {
16968,
},
["Golpes Predatórios"] = {
16972,
},
["Investida Feral (Urso)"] = {
16979,
},
["Fúria Selvagem"] = {
16998,
},
["Rapidez Feral"] = {
17002,
24867,
},
["Coração das Selvas"] = {
17003,
},
["Líder do Bando"] = {
17007,
24932,
},
["Vodu"] = {
17009,
},
["Devorar Magia"] = {
19737,
19738,
19739,
},
["Agilidade de Agamaggan"] = {
17013,
},
["Fragmentos Ósseos"] = {
17014,
},
["Aguardente Invernosa"] = {
17205,
},
["Mestre Armeiro (Espada)"] = {
17039,
364164,
},
["Mestre Armeiro (Martelo)"] = {
17040,
364167,
},
["Mestre Armeiro (Machado)"] = {
17041,
364165,
},
[" Mestre Armeiro (Espada)"] = {
17042,
},
[" Mestre Armeiro (Machado)"] = {
17043,
},
[" Mestre Armeiro (Martelo)"] = {
17044,
},
["Aumentar Reputação"] = {
27290,
434475,
434486,
},
["Marca do Indomado Aprimorada"] = {
17050,
17051,
17053,
17054,
17055,
},
["Decompor"] = {
17052,
},
["Furor"] = {
17056,
17057,
17099,
1238181,
},
["Evocar Vermes Putrefatos"] = {
17064,
},
["Naturalista"] = {
17069,
},
["Recrescimento Aprimorado"] = {
17074,
},
["Enfurecer Aprimorado"] = {
17079,
17080,
17081,
17082,
},
["Jogador Libertou Ursocardo"] = {
17085,
},
["Sopro"] = {
1297517,
},
["Dom da Natureza"] = {
17104,
},
["Rejuvenescimento Aprimorado"] = {
17111,
},
["Pó de Incendia de Magatha"] = {
17117,
},
["Subterfúgio"] = {
17118,
23545,
},
["Tranquilidade Aprimorada"] = {
17123,
},
["Armadilha para Bonecas de Pâmela"] = {
17132,
},
["Armadilha do Tomo Mofado"] = {
17134,
19150,
},
["Onyxia Trans"] = {
17136,
},
["Teleporte para Haleh"] = {
17159,
},
["Teleporte para Mazthoril"] = {
17160,
},
["Evocar Elemental da Água"] = {
17162,
},
["Remover Yeti Mecânico"] = {
17163,
},
["Revoada Azul"] = {
17167,
467360,
},
["Vontade de Haleh"] = {
17168,
},
["Evocar Escaravelho da Carniça"] = {
17169,
},
["Disparo Sombrio"] = {
29632,
},
["Audácia de Alex"] = {
17178,
},
["Dádiva da Vida"] = {
23782,
23783,
467498,
467502,
},
["Tório Encantado"] = {
17180,
},
["Couro Encantado"] = {
17181,
},
["Ras Vira um Menino!"] = {
17186,
},
["Sangue Vital de Friomúrmuro"] = {
17189,
},
["Boneco Visual de Ras Friomúrmuro"] = {
17190,
},
["Chamado do Herói"] = {
17200,
},
["Vingar"] = {
17202,
},
["Melhorar Ziggurat"] = {
17225,
17226,
},
["Reviver Escaravelho Morto-vivo"] = {
17235,
},
["Possuir"] = {
17250,
23307,
},
["Exuberância"] = {
17245,
446394,
},
["Possuído"] = {
17246,
},
["Ressurreição no Anjo da Cura"] = {
17251,
},
["Morder"] = {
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
["Criar Crânio Ressonante"] = {
17269,
},
["Criar Farinha de Osso"] = {
17270,
},
["Disparo de Canhão"] = {
1233924,
1233926,
1233927,
},
["Encantar Anais da Vila das Flechas"] = {
17285,
},
["Nocautear"] = {
17307,
},
["Evocar Espírito da Vila das Flechas"] = {
17310,
},
["Matador de Mortos-vivos 81"] = {
17319,
},
["Aumentar Cura 84"] = {
17320,
},
["Aparecimento de Espírito"] = {
17321,
},
["Alcance Sombrio"] = {
17322,
},
["Matança de Feras 132"] = {
17324,
},
["Partículas Espirituais"] = {
17327,
},
["Efeito de Portal: Ventobravo"] = {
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
["Aurora Argêntea"] = {
17351,
473666,
473687,
},
["Ataque da Tempestade"] = {
17364,
410156,
},
["Alma Libertada"] = {
17370,
},
["Aumentar Cura 44"] = {
17371,
},
["Efeito do Canhão de Ectoplasma do Egan"] = {
17372,
},
["Atordoamento de Transformação Balnazzar"] = {
17398,
},
["Ilusão de Cavaleiro da Morte Perm."] = {
17400,
},
["Evocar Alma Libertada"] = {
17408,
},
["Evocar Zanguarda Anubisath"] = {
17430,
},
["Evocar Guerreiro Anubisath"] = {
17431,
},
["Bolhas de Ar"] = {
17441,
17442,
17443,
17775,
18733,
},
["Evocar Esfera do Oráculo"] = {
17449,
},
["Reputação – Forja de Armaduras"] = {
17451,
},
["Reputação – Forja de Armas"] = {
17452,
},
["Matador de Mortos-vivos 75"] = {
17457,
},
["Pacto da Morte"] = {
1254017,
1254026,
},
["Reviver Morto"] = {
28353,
1220687,
1253408,
1259104,
1262023,
1303266,
},
["Matança de Feras 48"] = {
17482,
},
["Conhecimento Ancestral"] = {
17485,
},
["Escudo da Retribuição"] = {
17496,
},
["Surto de Força"] = {
17499,
},
["Raiz Passiva"] = {
17507,
},
["Matador de Mortos-vivos 108"] = {
17508,
},
["Flautim do Fogo Flamejante"] = {
17512,
},
["Focador Vítreo"] = {
17529,
},
["Ilusão de Porco Perm."] = {
17533,
},
["Proteção Arcana"] = {
21893,
},
["Óleo de Petrescama"] = {
17551,
},
["Receita: Poção Elevada de Cura"] = {
17586,
},
["Efeito de Portal: Altaforja"] = {
17607,
},
["Efeito de Portal: Darnassus"] = {
17608,
},
["Efeito de Portal: Orgrimmar"] = {
17609,
1325717,
},
["Efeito de Portal: Penhasco do Trovão"] = {
17610,
},
["Efeito de Portal: Cidade Baixa"] = {
17611,
},
["Armadura Aumentada 400"] = {
17617,
},
["Reputação - Castro das Flechas"] = {
17621,
17681,
},
["Fantasmas do Castro das Flechas"] = {
17622,
},
["Evocar Dragonete da Onyxia"] = {
17646,
},
["Criar Gerador de Onyxia"] = {
17647,
},
["Render-se"] = {
17648,
},
["Aceitar Rendição"] = {
17649,
},
["Projeção de Imagem"] = {
17651,
},
["Evocar Projeções Espectrais"] = {
17653,
},
["Perturbar Morteiro"] = {
17671,
},
["Evocar Essência Espectral"] = {
17672,
},
["Visual da Forma de Vulto"] = {
17673,
},
["Imune: Físico"] = {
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
["Remover Combatentes Espectrais"] = {
17678,
},
["Armadilha de Lagostim"] = {
17679,
},
["Desaparecimento de Espírito"] = {
17680,
},
["Cura Total"] = {
17683,
25840,
461992,
1222426,
1229013,
1265771,
1302510,
},
["Aumentar Dano de Fogo 39"] = {
17684,
},
["Descanso"] = {
17691,
},
["Summon Darrowshire Poltergeist (DND)"] = {
17694,
},
["Evocar Filhote de Panda"] = {
26972,
},
["Crítico Aumentado 10"] = {
17713,
},
["Erupção"] = {
458407,
},
["Sofrimento"] = {
17736,
17753,
17754,
17755,
},
["Guturalês"] = {
17737,
},
["Dormir como Um Peão"] = {
17743,
},
["Force Target – Kick"] = {
17744,
},
["Aumentar Dano de Fogo 23"] = {
17747,
},
["Chutar Peão"] = {
17748,
},
["Chutar Peão Prólogo"] = {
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
["Raiva do Elmo Cabeça de Lobo"] = {
17769,
29941,
},
["Energia do Elmo Cabeça de Lobo"] = {
17770,
29940,
},
["Espalhar"] = {
17772,
17774,
},
["Criar Comissão"] = {
17777,
},
["Cataclismo"] = {
17778,
},
["Concentração Vil"] = {
17783,
},
["Ruína"] = {
17788,
17959,
},
["Seta Sombria Aprimorada"] = {
17793,
},
["Corrupção Aprimorada"] = {
17810,
24486,
},
["Imolação Aprimorada"] = {
17815,
17833,
17834,
17835,
17836,
},
["Aumentar Dano de Natureza 29"] = {
17819,
},
["Aumentar Dano Arcano 23"] = {
17821,
},
["Aumentar Dano Arcano 24"] = {
17822,
},
["Aumentar Dano Arcano 26"] = {
17823,
},
["Aumentar Dano Arcano 27"] = {
17824,
},
["Aumentar Dano Arcano 29"] = {
17825,
},
["Aumentar Dano Arcano 30"] = {
17826,
},
["Aumentar Dano Arcano 31"] = {
17827,
},
["Aumentar Dano Arcano 33"] = {
17828,
},
["Aumentar Dano Arcano 34"] = {
17829,
},
["Aumentar Dano Arcano 36"] = {
17830,
},
["Aumentar Dano Arcano 37"] = {
17832,
},
["Aumentar Dano Arcano 39"] = {
17837,
},
["Aumentar Dano Arcano 40"] = {
17838,
},
["Aumentar Dano Arcano 41"] = {
17839,
},
["Aumentar Dano Arcano 43"] = {
17840,
},
["Aumentar Dano Arcano 44"] = {
17841,
},
["Aumentar Dano Arcano 46"] = {
17842,
},
["Aumentar Dano Arcano 47"] = {
17844,
},
["Aumentar Dano Arcano 49"] = {
17845,
},
["Aumentar Dano Arcano 50"] = {
17846,
},
["Aumentar Dano Arcano 51"] = {
17847,
},
["Aumentar Dano Arcano 53"] = {
17848,
},
["Aumentar Dano Arcano 54"] = {
17849,
},
["Portal das Sombras"] = {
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
["Aumentar Dano de Fogo 24"] = {
17866,
},
["Aumentar Dano de Fogo 26"] = {
17867,
},
["Aumentar Dano de Fogo 27"] = {
17868,
},
["Aumentar Dano de Fogo 30"] = {
17869,
},
["Aumentar Dano de Fogo 31"] = {
17870,
},
["Aumentar Dano de Fogo 33"] = {
17871,
},
["Aumentar Dano de Fogo 34"] = {
17872,
},
["Aumentar Dano de Fogo 36"] = {
17873,
},
["Aumentar Dano de Fogo 37"] = {
17874,
},
["Aumentar Dano de Fogo 40"] = {
17875,
},
["Aumentar Dano de Fogo 41"] = {
17876,
},
["Aumentar Dano de Fogo 43"] = {
17878,
},
["Aumentar Dano de Fogo 44"] = {
17879,
},
["Aumentar Dano de Fogo 46"] = {
17880,
},
["Aumentar Dano de Fogo 47"] = {
17881,
},
["Aumentar Dano de Fogo 49"] = {
17882,
},
["Aumentar Dano de Fogo 50"] = {
17884,
},
["Aumentar Dano de Fogo 51"] = {
17885,
},
["Aumentar Dano de Fogo 53"] = {
17886,
},
["Aumentar Dano de Fogo 54"] = {
17887,
},
["Alcance Destrutivo"] = {
17917,
},
["Chamas Agonizantes"] = {
17927,
},
["Tempestade Incandescente"] = {
17954,
},
["Armadilha de Ossos de Kodo"] = {
17960,
},
["Ilusão Escarlate"] = {
1231929,
},
["Cutilada Destruidora"] = {
17963,
25174,
},
["Aumentar Dano de Natureza 23"] = {
17987,
},
["Aumentar Dano de Natureza 24"] = {
17988,
},
["Aumentar Dano de Natureza 26"] = {
17989,
},
["Aumentar Dano de Natureza 27"] = {
17990,
},
["Aumentar Dano de Natureza 30"] = {
17991,
},
["Aumentar Dano de Natureza 31"] = {
17992,
},
["Aumentar Dano de Natureza 33"] = {
17993,
},
["Aumentar Dano de Natureza 36"] = {
17994,
},
["Aumentar Dano de Natureza 37"] = {
17995,
},
["Aumentar Dano de Natureza 39"] = {
17996,
},
["Aumentar Dano de Natureza 40"] = {
17997,
},
["Aumentar Dano de Natureza 41"] = {
17998,
},
["Aumentar Dano de Natureza 43"] = {
17999,
},
["Aumentar Dano de Natureza 44"] = {
18000,
},
["Aumentar Dano de Natureza 46"] = {
18001,
},
["Aumentar Dano de Natureza 47"] = {
18002,
},
["Aumentar Dano de Natureza 49"] = {
18003,
},
["Aumentar Dano de Natureza 50"] = {
18004,
},
["Aumentar Dano de Natureza 51"] = {
18005,
},
["Aumentar Dano de Natureza 53"] = {
18006,
},
["Aumentar Dano de Natureza 54"] = {
18007,
},
["Aumentar Dano de Sombra 26"] = {
18008,
},
["Aumentar Dano de Sombra 27"] = {
18009,
},
["Aumentar Dano de Sombra 29"] = {
18010,
},
["Aumentar Dano de Sombra 30"] = {
18011,
},
["Aumentar Dano de Sombra 31"] = {
18012,
},
["Aumentar Dano de Sombra 33"] = {
18013,
},
["Aumentar Dano de Sombra 34"] = {
18014,
},
["Aumentar Dano de Sombra 36"] = {
18015,
},
["Aumentar Dano de Sombra 37"] = {
18016,
},
["Aumentar Dano de Sombra 39"] = {
18017,
},
["Aumentar Dano de Sombra 40"] = {
18018,
},
["Aumentar Dano de Sombra 41"] = {
18019,
},
["Aumentar Dano de Sombra 43"] = {
18020,
},
["Aumentar Dano de Sombra 44"] = {
18021,
},
["Aumentar Dano de Sombra 46"] = {
18022,
},
["Aumentar Dano de Sombra 47"] = {
18023,
},
["Aumentar Dano de Sombra 49"] = {
18024,
},
["Aumentar Dano de Sombra 50"] = {
18025,
},
["Aumentar Dano de Sombra 51"] = {
18026,
},
["Aumentar Dano de Sombra 53"] = {
18027,
},
["Aumentar Dano de Sombra 54"] = {
18028,
},
["Aumentar Cura 35"] = {
18029,
25067,
},
["Aumentar Cura 37"] = {
18030,
},
["Aumentar Cura 40"] = {
18031,
},
["Aumentar Cura 42"] = {
18032,
},
["Aumentar Cura 46"] = {
18033,
},
["Aumentar Cura 48"] = {
18034,
},
["Aumentar Cura 51"] = {
18035,
},
["Aumentar Cura 55"] = {
18036,
22748,
},
["Aumentar Cura 57"] = {
18037,
},
["Aumentar Cura 59"] = {
18038,
},
["Aumentar Cura 62"] = {
18039,
},
["Aumentar Cura 64"] = {
18040,
},
["Aumentar Cura 66"] = {
18041,
},
["Aumentar Cura 68"] = {
18042,
},
["Aumentar Cura 70"] = {
18043,
},
["Aumentar Cura 73"] = {
18044,
},
["Aumentar Cura 75"] = {
18045,
},
["Aumentar Cura 77"] = {
18046,
},
["Aumentar Cura 79"] = {
18047,
},
["Aumentar Cura 81"] = {
18048,
},
["Poder de Ataque 200"] = {
18060,
},
["Esquiva Aumentada 8"] = {
18062,
},
["Aparo Aumentado 5"] = {
18063,
},
["Bloqueio Aumentado 20"] = {
18064,
},
["Chance de Acerto Aumentada 10"] = {
18066,
},
["Matança de Feras 45"] = {
18067,
},
["Armadura Aumentada 270"] = {
18068,
},
["Armadura Aumentada 160"] = {
18069,
},
["Ácido Furaterra"] = {
18070,
},
["Matador de Mortos-vivos 30"] = {
18074,
1298407,
},
["Matança de Feras 72"] = {
18076,
},
["Matança de Demônios 33"] = {
18079,
},
["Matança de Feras 21"] = {
18080,
},
["Matança de Demônios 78"] = {
18087,
},
["Martelo do Ocaso"] = {
18094,
},
["Matador de Mortos-vivos 45"] = {
18098,
},
["Matança de Feras 39"] = {
18109,
},
["Transformar Estudantes do Observatório"] = {
18110,
},
["Purificação de Manifestação"] = {
18113,
},
["Transformar Estudantes do Observatório - Efeito"] = {
18115,
},
["Gárgula de Kirtonos Passivo"] = {
18116,
},
["Consequência"] = {
18119,
},
["Frutassol Abençoada"] = {
18125,
},
["Seta de Fogo Aprimorada"] = {
18126,
18127,
},
["Açoite da Dor Aprimorado"] = {
18128,
18129,
},
["Devastação"] = {
18130,
},
["Intensidade"] = {
18135,
},
["Guarda Sombrio"] = {
19331,
459709,
466269,
},
["GM Only ON"] = {
18139,
},
["Suco de Frutassol Abençoada"] = {
18141,
},
["Transformação do Camponês"] = {
18142,
},
["Force Target – Kick with impact"] = {
18145,
},
["Kodoagrupandador"] = {
18172,
18269,
18362,
18377,
18793,
},
["Evocar Assolador Morto-vivo"] = {
18166,
},
["Maldição da Fraqueza Aprimorada"] = {
18179,
18180,
18181,
},
["Conversão de Vida Aprimorada"] = {
18182,
},
["Suicídio do Senhor"] = {
18184,
},
["Armadura Aumentada 180"] = {
18188,
},
["Armadura Aumentada 140"] = {
18190,
},
["Vigor Aumentado"] = {
18191,
25661,
},
["Agilidade Aumentada"] = {
18192,
},
["Espírito Aumentado"] = {
18193,
},
["Regeneração de Mana"] = {
18194,
},
["Armadura Aumentada 220"] = {
18195,
},
["Matador de Mortos-vivos 66"] = {
18198,
},
["Matança de Feras 24"] = {
18201,
},
["Matança de Feras 60"] = {
18207,
},
["Testar Crescer"] = {
18209,
},
["Encolhimento de Teste"] = {
18210,
},
["Matança de Demônios 99"] = {
18212,
},
["Borda Sinistra"] = {
18218,
},
["Regeneração de Vida"] = {
18222,
},
["Pescador Artífice"] = {
18249,
},
["Cozinheiro Artífice"] = {
18261,
},
["Chamar Olho Injetado"] = {
18262,
},
["Maestria em Sombras"] = {
18271,
},
["Armadura Aumentada 210"] = {
18281,
},
["Feitiço de Teste"] = {
18282,
},
["Maldição da Exaustão Aprimorada"] = {
18310,
18311,
18312,
18313,
},
["Brado Incapacitante"] = {
18328,
},
["Assombrado"] = {
18347,
},
["Poltergeist Periodic Schedule (DND)"] = {
18348,
},
["Poltergeist Periodic (DND)"] = {
18349,
},
["Criar Aposta da Aurora"] = {
18367,
},
["Raiz de Aynasha"] = {
18373,
},
["Flecha de Aynasha"] = {
18375,
},
["Poltergeist Despawn (DND)"] = {
18380,
},
["Feitiço Crítico Aumentado"] = {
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
["dano5"] = {
18389,
},
["dano6"] = {
18390,
},
["Estouro de Velocidade"] = {
18391,
25184,
},
["Disparo Apeador"] = {
18395,
},
["Peça de Runatrama"] = {
18401,
},
["Cinto de Runatrama"] = {
18402,
},
["Silenciado - Chute"] = {
18425,
1324485,
},
["Agressão"] = {
18427,
},
["Ronda do Dragão"] = {
18430,
},
["Gatilho Simulado 2"] = {
18433,
},
["Purgar Desaparecer"] = {
18461,
},
["Meditação Arcana"] = {
18462,
},
["Contrafeitiço - Silenciado"] = {
1324401,
1329553,
},
["Evocar Lacaio"] = {
18476,
},
["Raiva Incontrolada"] = {
18499,
},
["Bofetada de Asa"] = {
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
["Fúria Divina"] = {
18530,
},
["Ritual de Fatalidade"] = {
20700,
},
["Efeito do Ritual de Fatalidade"] = {
18541,
},
["Superaceleração"] = {
18546,
448828,
},
["Força Mental"] = {
18551,
},
["Bandagem de Runatrama"] = {
18629,
18631,
},
["Bandagem Grossa de Runatrama"] = {
18630,
},
[" Bandagem Grossa de Runatrama"] = {
18632,
},
["Boneco-alvo – Evento 001"] = {
18634,
},
["Evocar Marduk, o Tenebroso"] = {
18650,
},
["Animar Morteiro"] = {
18655,
},
["Filactério de Araj"] = {
18661,
},
["Trilharrubra Corrupto"] = {
18666,
},
["Todas as Resistências Aumentadas 01"] = {
18672,
},
["Todas as Resistências Aumentadas 02"] = {
18673,
},
["Todas as Resistências Aumentadas 03"] = {
18674,
},
["Todas as Resistências Aumentadas 04"] = {
18675,
},
["Todas as Resistências Aumentadas 05"] = {
18676,
},
["Todas as Resistências Aumentadas 06"] = {
18677,
},
["Todas as Resistências Aumentadas 07"] = {
18678,
},
["Todas as Resistências Aumentadas 08"] = {
18679,
},
["Todas as Resistências Aumentadas 09"] = {
18680,
},
["Todas as Resistências Aumentadas 10"] = {
18681,
},
["Todas as Resistências Aumentadas 11"] = {
18682,
},
["Todas as Resistências Aumentadas 12"] = {
18683,
},
["Todas as Resistências Aumentadas 13"] = {
18684,
},
["Todas as Resistências Aumentadas 14"] = {
18685,
},
["Todas as Resistências Aumentadas 15"] = {
18686,
},
["Todas as Resistências Aumentadas 16"] = {
18687,
},
["Todas as Resistências Aumentadas 17"] = {
18688,
},
["Todas as Resistências Aumentadas 18"] = {
18689,
},
["Todas as Resistências Aumentadas 19"] = {
18690,
},
["Todas as Resistências Aumentadas 20"] = {
18691,
},
["Pedra de Vida Aprimorada"] = {
18692,
18693,
},
["Diabrete Aprimorado"] = {
18694,
},
["Abraço Demoníaco"] = {
18697,
},
["Maldição do Mestre da Escuridão"] = {
18702,
},
["Funil de Vida Aprimorado"] = {
18703,
},
["Emissário do Caos Aprimorado"] = {
18705,
},
["Mestre-evocador"] = {
18709,
},
["Vitalidade Vil"] = {
18731,
},
["Blue Dragon Immunity (PT)"] = {
18747,
},
["Sayaad Aprimorado"] = {
18754,
},
["Mestre Conjurador"] = {
18757,
18758,
},
["Pedra de Fogo Aprimorada"] = {
18767,
18768,
},
["Poder Profano"] = {
18769,
},
["Pedra Mágica Aprimorada"] = {
18774,
18775,
},
["Jovem Tirion"] = {
18794,
},
["Dormir como Um Peão (Expressão de Atordoamento)"] = {
18795,
},
["Teste de Luz"] = {
18800,
},
["TESTT"] = {
18801,
},
["Sofrimento de Taelan"] = {
18810,
},
["Efeito do Sofrimento de Taelan"] = {
18811,
},
["Percepção"] = {
20600,
1299796,
},
["Subjugar Demônio Aprimorado"] = {
18821,
18822,
18823,
18824,
18825,
},
["Ruína da Agonia Aprimorada"] = {
18827,
},
["Diablo"] = {
18873,
},
["Boneco-alvo – Evento 002"] = {
18907,
},
["Dissipar Tempestade de Areia"] = {
18908,
},
["Ativar Silitídeo"] = {
18936,
},
["Ataque Duplo"] = {
18941,
18943,
19194,
19817,
19818,
469122,
469123,
},
["Trombeta Leonina de Ventobravo"] = {
18946,
},
["Detecção de Furtividade e Invisibilidade"] = {
18950,
368431,
1233736,
1234196,
},
["Partículas Espirituais (verde)"] = {
18951,
},
["Ranshalla Esperando"] = {
18953,
},
["Desaparecimento de Ranshalla"] = {
18954,
},
["Armadilha de Tocha de Ranshalla"] = {
18955,
1312128,
},
["Eliminar Agro do Rato"] = {
18959,
18967,
},
["Teleporte: Clareira da Lua"] = {
19027,
},
["Morte de Taelan"] = {
18969,
},
["Autoatordoamento – (Visual apenas)"] = {
18970,
},
["Mensagem para o Alto Inquisidor"] = {
18971,
},
["Mensagem de Tirion a Isillien"] = {
18973,
},
["Autorressurreição"] = {
18976,
},
["Resistir ao Silêncio 5"] = {
18985,
},
["Espírito de Lunagarra"] = {
18986,
},
["Criar Saco de Relíquias"] = {
18988,
},
["Armadilha de Altar de Ranshalla"] = {
18993,
},
["Ranshalla – Atar Coruscante"] = {
18994,
},
["Cavalgar Kodo"] = {
18995,
18996,
},
["Mensagem de Tirion a Isillien 002"] = {
18997,
},
["Evocar Crânio Humano"] = {
19031,
},
["Arremessar Crânio Humano"] = {
19032,
},
["Chamado do Mangracão"] = {
19033,
},
["Pelego Rústico Curado"] = {
19047,
},
["Kit de Armadura Rústica"] = {
19058,
},
["Evocar Alma Conquistada"] = {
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
["Bolsa de Demônios de Zabraxxis"] = {
19127,
},
["Tremor Enorme"] = {
19129,
},
["Avatar"] = {
19135,
24646,
},
["Seta Tempestuosa"] = {
20685,
},
["Matança de Humanoides"] = {
19151,
19152,
19153,
456361,
},
["Golpes Selvagens"] = {
19159,
407975,
407977,
409805,
433107,
},
["Molde: Perneiras Vulcânicas"] = {
19169,
},
["Cilada"] = {
19184,
19185,
465230,
},
["Efeito Secundário do Ódio para 90%"] = {
19195,
},
["Surto"] = {
19196,
25787,
464250,
},
["Molde: Manoplas de Demossauro"] = {
19204,
},
[" Molde: Manto de Escama da Onyxia"] = {
19213,
},
["Surto 2"] = {
19223,
},
["Zergnídeo"] = {
19226,
19227,
},
["Tosquiar Asas Aprimorado"] = {
19228,
19229,
},
["Panda"] = {
19230,
},
["Armadilhas Espertas"] = {
19239,
},
["Bloquear Feitiço"] = {
19648,
19650,
},
["Sobrevivencialista"] = {
19255,
},
["Coibição"] = {
19263,
},
["Escarro de Lava"] = {
444680,
444682,
},
["Fingir de Morto Aprimorado"] = {
19286,
19287,
},
["Firmeza"] = {
19290,
},
["Contra-ataque"] = {
19306,
20909,
20910,
1242634,
},
["Mordida Feroz"] = {
19319,
22568,
22827,
22828,
22829,
27557,
1263129,
1289142,
1328618,
},
["Castigar"] = {
19337,
},
["MHTest03"] = {
19362,
},
["Pisada Terrestre"] = {
19364,
462259,
1310189,
},
["Evocar Esfolamusgo Infectado"] = {
19368,
},
["Instinto Assassino"] = {
19370,
},
["Táticas de Sobrevivência"] = {
19376,
},
["Matança de Feras 33"] = {
19380,
},
["Especialização Corpo a Corpo"] = {
19381,
19382,
19383,
19384,
19385,
},
["Evocar Prole de Lava"] = {
19392,
},
["Evocar Baú Gordunni (LIXO)"] = {
19394,
},
["Armadilha Gordunni"] = {
19395,
},
["Incinerar"] = {
19396,
19397,
415750,
},
["Tiro de Concussão Aprimorado"] = {
19407,
19410,
22915,
24465,
28445,
1324511,
},
["Pânico"] = {
1230576,
},
["Bomba de Lava"] = {
19411,
20474,
},
["Eficiência"] = {
19416,
},
["Marca do Caçador Aprimorada"] = {
19421,
},
["Ataques Letais"] = {
19426,
},
["Tiro Certo"] = {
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
["Botas de Lunatrama"] = {
19435,
19437,
},
["Desaparecimento da Bomba de Lava"] = {
19436,
},
["Frenesi"] = {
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
["Ovo da Colme'Zora"] = {
19453,
},
["Tiro Arcano Aprimorado"] = {
19454,
},
["Vespa da Colme'Zora"] = {
19459,
},
["Barragem"] = {
19461,
},
["Picada de Serpente Aprimorada"] = {
19464,
24467,
},
["Feitiço de Estátua de Naga"] = {
19473,
},
["Sangue Maculado"] = {
19661,
19662,
19663,
19664,
},
["Paranoia"] = {
19481,
},
["Visual do Teleporte do Senescal"] = {
19484,
470665,
},
["Tiros Mortais"] = {
19485,
},
["Pulso Antimagia"] = {
19492,
29462,
29463,
},
["Aura de Bicho Doentio"] = {
19502,
},
["Especialização em Arma de Longo Alcance"] = {
19507,
442891,
},
["Gatilho de Enfurecer"] = {
19515,
},
["Teleporte do Senescal"] = {
19527,
},
["Aspecto do Macaco Aprimorado"] = {
19549,
},
["Aspectos Mortais"] = {
19552,
},
["Olhos da Fera Aprimorado"] = {
19557,
19558,
},
["Evocar Rangedor"] = {
19561,
},
["Refinador de Sal"] = {
19567,
},
["Divisão"] = {
19569,
19570,
},
["Destruir Imã Fantasma"] = {
19571,
},
["Curar Ajudante Aprimorado"] = {
19572,
},
["Ira Bestial"] = {
19574,
1310831,
},
["Vínculo Espiritual"] = {
20917,
20926,
24592,
1231854,
1231855,
1231858,
1231859,
},
["Treinamento de Resistência"] = {
19583,
},
["Disciplina das Feras"] = {
19590,
},
["Explosão do Ovo"] = {
19593,
},
["Rapidez Bestial"] = {
19596,
},
["Fúria Bestial"] = {
19603,
19605,
19606,
19607,
19608,
},
["Efeito de Fúria Bestial"] = {
19604,
},
["Desaparecimento de Lançador"] = {
19614,
451227,
},
["Fúria Liberada"] = {
19616,
},
["Evocar Chamas"] = {
19629,
},
["Incitar Chamas"] = {
19635,
},
["Flor de Fogo"] = {
19636,
},
["Chave-mestra de Prata"] = {
19666,
},
["Chave-mestra Dourada"] = {
19667,
},
["Chave-mestra de Veraprata"] = {
19668,
},
["Chave-mestra de Arcanita"] = {
19657,
19669,
},
["Investida Feral"] = {
19675,
414920,
414921,
414923,
414925,
1238122,
1238124,
},
["Matança de Feras 18"] = {
19691,
},
["Bem Alimentado"] = {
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
["Ódio para 50%"] = {
19707,
},
["Ressuscitar Herói"] = {
19721,
},
["Evocar Herói Escarlate"] = {
19722,
},
["Boneco-alvo Avançado – Evento 003"] = {
19723,
},
["Enviar Ping para Herói"] = {
19749,
},
["Arco de Aynasha"] = {
19767,
},
["Caravana Gizelton"] = {
19768,
19770,
},
["Mordida Serrilhada"] = {
19771,
},
["Fogo Elemental"] = {
19773,
20563,
},
["Armadura Aumentada 110"] = {
19787,
},
["Pó Explosivo Denso"] = {
19788,
},
["Conjurar Tocha da Retribuição"] = {
19797,
},
["Evocar Dragonete de Arcanita"] = {
19802,
27602,
},
["Dragonete de Arcanita"] = {
23052,
23074,
},
["Boneco-alvo Magistral"] = {
19809,
},
["Ferir-se"] = {
19806,
},
["Efeito do Boneco-alvo Magistral"] = {
19808,
},
["Ferir-se ao Aparecer"] = {
19810,
},
["Destroçar"] = {
19820,
22689,
409828,
465483,
},
["Bomba Arcana"] = {
466357,
},
["Evocar Legionário Asa Negra"] = {
19826,
},
["Evocar Mago Asa Negra"] = {
19827,
},
["Evocar Dragomorfo Garra da Morte"] = {
19828,
},
["Orbe do Dragão"] = {
19869,
23021,
462518,
1233003,
},
["Brado Intimidador Aprimorado"] = {
19870,
19871,
24456,
},
["Destruir Ovo"] = {
19873,
},
["Rastrear Demônios"] = {
19878,
},
["Rastrear Draconianos"] = {
19879,
},
["Rastrear Elementais"] = {
19880,
},
["Rastrear Gigantes"] = {
19882,
},
["Rastrear Furtivos"] = {
19885,
},
["dano7"] = {
19901,
},
["Test Enchant Weapon Flame"] = {
19927,
},
["Autopacificação"] = {
19951,
440108,
1237720,
},
["Força Superior"] = {
19984,
},
["Espírito Superior"] = {
19986,
},
["Atributos Maiores"] = {
19988,
},
["Agilidade Superior"] = {
19989,
},
["Vigor Elevado"] = {
19990,
},
["Intelecto Elevado"] = {
19991,
},
["Resistência Maior"] = {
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
["Espírito 15"] = {
20003,
},
["Chamas Devoradoras"] = {
1297589,
},
["Efeito de Imunidade: Provocar"] = {
20027,
},
["Sacrifício do Ritual de Fatalidade"] = {
20625,
},
["Broto de Tammra"] = {
20041,
},
["Bênção do Poder Aprimorada"] = {
20042,
20045,
20046,
20047,
20048,
},
["Aura da Retribuição Aprimorada"] = {
20091,
20092,
},
["Bênção"] = {
20101,
},
["BM Only OFF"] = {
20114,
},
["BM Only ON"] = {
20115,
},
["Consagração"] = {
437884,
},
["Convicção"] = {
20117,
},
["Reduto"] = {
20127,
20128,
},
["Aura de Devoção Aprimorada"] = {
20138,
},
["Evocar Dragonete Onyxiano"] = {
20172,
},
["Raid Buff Fire"] = {
20173,
},
["Estima do Guardião"] = {
20174,
},
["Ajuste de Contas"] = {
20177,
20178,
1326084,
},
["Julgamento da Luz"] = {
28775,
},
["Bênção da Salvação Aprimorada"] = {
20194,
20195,
},
["Especialização em Arma de Uma Mão"] = {
20196,
},
["Bastão de Arcanita"] = {
20201,
},
["Foco Espiritual"] = {
20205,
},
["Iluminação"] = {
20210,
20272,
1310908,
},
["Engenheiro Gnômico"] = {
20219,
},
["Engenharia Gnômica"] = {
20220,
},
["Engenharia Goblínica"] = {
20221,
},
["Engenheiro Goblin"] = {
20222,
},
["Selos Aprimorados"] = {
20224,
},
["Agro"] = {
20226,
22701,
22764,
22765,
474220,
},
["Retaliação"] = {
20230,
20240,
22857,
22858,
},
["Luz Curativa"] = {
20237,
},
["Devastar"] = {
20243,
403195,
403196,
403355,
},
["Bênção de Sabedoria Aprimorada"] = {
20244,
20245,
},
["Clarão de Luz Aprimorado"] = {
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
["Atordoamento de Interceptar"] = {
20253,
20614,
20615,
},
["Aura de Concentração Aprimorada"] = {
20254,
},
["Intelecto Divino"] = {
20257,
},
["Força Divina"] = {
20262,
},
["Evocar Jogador"] = {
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
["Selo do Cruzado Aprimorado"] = {
20335,
20336,
20337,
},
["Julgamento Duradouro"] = {
20359,
20360,
20361,
},
["Etiqueta: Nuvem Roxa"] = {
20367,
},
["Etiqueta: Caveiras Vermelhas"] = {
20368,
},
["Etiqueta: Bola Roxa"] = {
20369,
},
["Etiqueta: Brilho Vermelho"] = {
20370,
},
["Etiqueta: Verde"] = {
20371,
},
["Etiqueta: Corações"] = {
20372,
},
["Etiqueta: Sono"] = {
20373,
},
["Etiqueta: Flecha"] = {
20374,
},
["Lady Prestor Transforms DND"] = {
20409,
},
["Etiqueta: Eliminar"] = {
20410,
},
["Equipe Bêbada"] = {
20436,
},
["Windsor Death DND"] = {
20465,
},
["Lady Prestor Despawns DND"] = {
20466,
},
["Fúria Íntegra Aprimorada"] = {
20468,
},
["Bomba Viva"] = {
401731,
},
["Armagedom"] = {
20478,
461121,
461862,
},
["Penalidade de Armadura do Garr"] = {
20481,
},
["Gatilho de Erupção do Devoto do Fogo"] = {
20482,
},
["Martelo da Justiça Aprimorado"] = {
20487,
},
["Cristal de Ressonita"] = {
20492,
},
["Efeito de Acionamento do Ritual de Fatalidade"] = {
20493,
},
["Evocar Bomba de Lava 1"] = {
20494,
},
["Evocar Bomba de Lava 2"] = {
20495,
},
["Raiva Incontrolada Aprimorada"] = {
20500,
23690,
},
["Executar Aprimorado"] = {
20502,
},
["Interceptar Aprimorado"] = {
20504,
},
["Evocar Magmanoide"] = {
20506,
},
["Magmanoide Confuso"] = {
20507,
},
["Carga"] = {
20508,
22120,
24023,
24315,
24408,
25821,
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
["Encantamento de Mor'rogal"] = {
20528,
},
["Furtividade do Vanguardeiro de Vale Gris"] = {
20540,
},
["Pega!"] = {
20541,
467883,
467884,
467885,
},
["Atrair Furibundo"] = {
20544,
},
["Gatilho de Aparecimento do Infernal"] = {
20546,
},
["Enraizar a Si Mesmo"] = {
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
["Confiança de Golemagg"] = {
20553,
20556,
},
["Berserk"] = {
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
["Matança de Feras"] = {
20557,
456347,
},
["Visual da Submersão de Ragnaros"] = {
20567,
},
["Fúria Sangrenta"] = {
20572,
1254480,
},
["Robustez"] = {
20573,
},
["Selvagem"] = {
20574,
},
["Comando"] = {
20575,
20576,
21563,
},
["Canibalizar"] = {
20577,
20578,
},
["Fusão Sombria"] = {
20580,
1289453,
1294462,
1307132,
1310023,
},
["Espírito de Fogo-fátuo"] = {
20585,
},
["Caneca Interminável do João Roto"] = {
20590,
},
["Artista da Fuga"] = {
20589,
},
["Mente Expansiva"] = {
20591,
1259802,
1259803,
},
["Especialização em Engenharia"] = {
20593,
},
["Impiedoso"] = {
20597,
},
["O Espírito Humano"] = {
20598,
},
["Matador de Mortos-vivos 15"] = {
20606,
1298406,
},
["Perícia Cajado Aumentada"] = {
20607,
24921,
},
["Test Mod Water Breathing (PT)"] = {
20624,
},
["Couro Médio"] = {
20648,
},
["Couro Pesado"] = {
20649,
},
["Couro Grosso"] = {
20650,
},
["Evocar Ilusão de Fantino"] = {
20671,
},
["Evocar Elementais da Água"] = {
20681,
},
["Chuva Estelar"] = {
439768,
457845,
457846,
1294721,
},
["Flecha Calcinante"] = {
29624,
},
["Evocar Amuleto Perdido"] = {
20693,
},
["Evocar Aliados Arvorosos"] = {
20702,
447586,
},
["Estado de Expressão Pronto"] = {
20708,
},
["Coragem Interior 20"] = {
20710,
},
["Espírito da Redenção"] = {
20711,
27792,
27795,
},
["Expressar – LançarFeitiçoOmni"] = {
20715,
},
["Expressar – LançarFeitiçoDirecionado"] = {
20718,
},
["Graça Felina"] = {
20719,
},
["Matador Maior de Dragões 25"] = {
20725,
20726,
},
["Matança de Feras 15"] = {
20731,
20877,
},
["Poder de ataque 15"] = {
20732,
},
["Evocar Aura de Estandarte de Karang"] = {
20746,
},
["Destruir Estandarte de Karang"] = {
20783,
20786,
},
["Charm Tolerance (DND)"] = {
20785,
},
["Evocar Cesta de Totem Torpeflora"] = {
20818,
},
["Matança de Demônios 30"] = {
20858,
},
["Provocar de Arma Trinca-pedra"] = {
20859,
},
["Ativação da Arma Trinca-pedra"] = {
20860,
20865,
20866,
20867,
20868,
20870,
20871,
},
["Muglash Esperando"] = {
20861,
},
["Desaparecimento de Muglash"] = {
20862,
},
["Armadilha de Braseiro de Muglash"] = {
20863,
},
["Atordoamento 1% por 1 segundo"] = {
20884,
},
["Vitalidade"] = {
29140,
},
["Matador Maior de Feras 25"] = {
20891,
20893,
},
["Alma Eterna"] = {
20939,
},
["Espreita-gigantes A"] = {
20987,
},
["Aliado da Natureza"] = {
20988,
21925,
21926,
21927,
21928,
21938,
},
["Rapidez Passiva"] = {
21009,
},
["Dano da Mão Secundária Aumentado 10"] = {
21012,
},
["Poder de ataque de longo alcance 60"] = {
21013,
},
["Melodious Rapture Visual (DND)"] = {
21051,
},
["Monty Bashes Rats (DND)"] = {
21052,
},
["Capturar Alma"] = {
21053,
},
["Esmagar Armadura"] = {
21055,
22426,
},
["Evocar Estilha Theradrim"] = {
21057,
21809,
},
["Hálito Pútrido"] = {
21061,
21080,
},
["Conjure Milton (DND)"] = {
21078,
},
["Encorajamento"] = {
21086,
},
["Imunidade"] = {
21087,
},
["Intelecto Arcano Aprimorado"] = {
24489,
},
["Punição Retaliadora"] = {
21089,
},
["Campeão"] = {
21090,
436440,
},
["Angústia da Separação"] = {
21094,
23487,
},
["Calafrio"] = {
1327990,
},
["Conjurar Carta Elegante"] = {
21100,
},
["Desvanecimento da Submersão de Ragnaros"] = {
21107,
},
["Evocar Filhos das Chamas"] = {
21108,
},
["Evocar Filho das Chamas B"] = {
21110,
},
["Evocar Filho das Chamas C"] = {
21111,
},
["Evocar Filho das Chamas D"] = {
21112,
},
["Evocar Filho das Chamas E"] = {
21113,
},
["Evocar Filho das Chamas F"] = {
21114,
},
["Evocar Filho das Chamas G"] = {
21115,
},
["Evocar Filho das Chamas H"] = {
21116,
},
["Evocar Filho das Chamas A"] = {
21117,
},
["Efeito de Portal de Maraudon"] = {
21128,
},
["Aura de Batalha"] = {
21129,
21174,
},
["Firmeza de Comando"] = {
21130,
21172,
},
["Poder de Ragnaros"] = {
21154,
},
["Postura Passiva de Batalha"] = {
21156,
},
["Estouro de Lava"] = {
409952,
},
["Armadura Polida"] = {
21163,
},
["Bola de Neve"] = {
21167,
},
["Ronda do Grifo do Ninho da Águia"] = {
21173,
},
["Linguiça de Aranha"] = {
21175,
},
["Rogue Passive (DND)"] = {
21184,
},
["Ceifa-espinhaço"] = {
21186,
461699,
},
["Reputação com Lançatroz +5"] = {
21187,
},
["Bônus de Velocidade do Grifo do Ninho da Águia"] = {
21190,
},
["Molde de Alfaiataria – Botas de Lunatrama"] = {
21207,
},
["Canalização de Fogo e de Gelo"] = {
21227,
},
["Mísseis Arcanos +1"] = {
21228,
},
["Bola de Fogo Aprimorada DpT"] = {
21230,
},
["Chamado do Éter"] = {
21249,
},
["Conjurar Altar de Evocação"] = {
21267,
},
["Conjure Altar of Summoning Effect DND"] = {
21268,
},
["Conjure Lokholar the Usurper DND"] = {
21287,
},
["Expansão de Almas"] = {
21307,
},
["Evocar Zangões da Colme'Ashi"] = {
21327,
},
["Mana Reativo"] = {
21334,
21959,
},
["Visual de Elemental Dissonante"] = {
21336,
},
["Conjure Furis Felsteed DUMMY DND"] = {
21338,
},
["Prece de Cura Aprimorada"] = {
21339,
},
["Teste do Visco"] = {
21342,
},
["Resistência a Atordoamento Aumentada 01"] = {
21351,
},
["Aparo Reduzido 1"] = {
21352,
},
["Mount Speed Buff DND"] = {
21353,
},
["Resistente a Bolas de Neve"] = {
21354,
},
["Conjure Guse's Beacon DND"] = {
21356,
},
["Criar Quintessência Aquática"] = {
21357,
},
["Conjure Jeztor's Beacon DND"] = {
21368,
},
["Conjure Mulverick's Beacon DND"] = {
21372,
},
["Canalização Ígnea"] = {
21389,
21392,
},
["Syndicate Tracker (MURP) DND"] = {
21397,
},
["Create Stormpike Assault Order (DND)"] = {
21398,
},
["Pedra dos Alquimistas"] = {
21399,
21400,
},
["Olho-que-tudo-vê de Rúben"] = {
21403,
21546,
21554,
},
["Poder de ataque de longo alcance 2"] = {
21426,
},
["Poder de ataque de longo alcance 5"] = {
21427,
},
["Poder de ataque de longo alcance 7"] = {
21428,
},
["Poder de ataque de longo alcance 10"] = {
21429,
},
["Poder de ataque de longo alcance 12"] = {
21430,
},
["Poder de ataque de longo alcance 14"] = {
21431,
},
["Poder de ataque de longo alcance 17"] = {
21432,
},
["Poder de ataque de longo alcance 19"] = {
21433,
},
["Poder de ataque de longo alcance 22"] = {
21434,
},
["Poder de ataque de longo alcance 24"] = {
21435,
},
["Poder de ataque de longo alcance 26"] = {
21436,
},
["Poder de ataque de longo alcance 29"] = {
21437,
},
["Poder de ataque de longo alcance 31"] = {
21438,
},
["Poder de ataque de longo alcance 34"] = {
21439,
},
["Poder de ataque de longo alcance 36"] = {
21440,
},
["Poder de ataque de longo alcance 38"] = {
21441,
},
["Poder de ataque de longo alcance 41"] = {
21442,
},
["Poder de ataque de longo alcance 43"] = {
21443,
},
["Poder de ataque de longo alcance 46"] = {
21444,
},
["Poder de ataque de longo alcance 48"] = {
21445,
},
["Poder de ataque de longo alcance 50"] = {
21446,
},
["Poder de ataque de longo alcance 53"] = {
21447,
},
["Poder de ataque de longo alcance 55"] = {
21448,
},
["Poder de ataque de longo alcance 58"] = {
21449,
},
["Poder de ataque de longo alcance 62"] = {
21450,
},
["Poder de ataque de longo alcance 65"] = {
21451,
},
["Poder de ataque de longo alcance 67"] = {
21452,
},
["Poder de ataque de longo alcance 70"] = {
21453,
},
["Poder de ataque de longo alcance 72"] = {
21454,
},
["Poder de ataque de longo alcance 74"] = {
21455,
},
["Poder de ataque de longo alcance 77"] = {
21456,
},
["Poder de ataque de longo alcance 79"] = {
21457,
},
["Poder de ataque de longo alcance 82"] = {
21458,
},
["Poder de ataque de longo alcance 84"] = {
21459,
},
["Poder de ataque de longo alcance 86"] = {
21460,
},
["Poder de ataque de longo alcance 89"] = {
21461,
},
["Poder de ataque de longo alcance 91"] = {
21462,
},
["Teleportar para Jogador"] = {
21463,
21543,
},
["Conjure Ryson's Beacon (Horde) DND"] = {
21464,
},
["Conjure Ryson's Beacon (Alliance) DND"] = {
21465,
},
["Bloqueio Aumentado 5"] = {
21482,
21483,
21484,
21485,
},
["Bloqueio Aumentado 7"] = {
21490,
21491,
21492,
21493,
},
["Bloqueio Aumentado 8"] = {
21494,
21495,
21496,
21497,
21498,
},
["Aumentar Dano Sagrado 1"] = {
21499,
},
["Aumentar Dano Sagrado 3"] = {
21500,
},
["Aumentar Dano Sagrado 4"] = {
21501,
},
["Aumentar Dano Sagrado 6"] = {
21502,
},
["Aumentar Dano Sagrado 7"] = {
21503,
},
["Aumentar Dano Sagrado 9"] = {
21504,
},
["Aumentar Dano Sagrado 10"] = {
21505,
},
["Aumentar Dano Sagrado 11"] = {
21506,
},
["Aumentar Dano Sagrado 13"] = {
21507,
},
["Aumentar Dano Sagrado 14"] = {
21508,
},
["Aumentar Dano Sagrado 16"] = {
21509,
},
["Aumentar Dano Sagrado 17"] = {
21510,
},
["Aumentar Dano Sagrado 19"] = {
21511,
},
["Aumentar Dano Sagrado 20"] = {
21512,
},
["Aumentar Dano Sagrado 21"] = {
21513,
},
["Aumentar Dano Sagrado 23"] = {
21514,
},
["Aumentar Dano Sagrado 24"] = {
21515,
},
["Aumentar Dano Sagrado 26"] = {
21516,
},
["Aumentar Dano Sagrado 27"] = {
21517,
},
["Aumentar Dano Sagrado 29"] = {
21518,
},
["Aumentar Dano Sagrado 30"] = {
21519,
},
["Aumentar Dano Sagrado 31"] = {
21520,
},
["Aumentar Dano Sagrado 33"] = {
21521,
},
["Aumentar Dano Sagrado 34"] = {
21522,
},
["Aumentar Dano Sagrado 36"] = {
21523,
},
["Aumentar Dano Sagrado 37"] = {
21524,
},
["Aumentar Dano Sagrado 39"] = {
21525,
},
["Aumentar Dano Sagrado 40"] = {
21526,
},
["Aumentar Dano Sagrado 41"] = {
21527,
},
["Aumentar Dano Sagrado 43"] = {
21528,
},
["Aumentar Dano Sagrado 44"] = {
21529,
},
["Aumentar Dano Sagrado 46"] = {
21530,
},
["Aumentar Dano Sagrado 47"] = {
21531,
},
["Aumentar Dano Sagrado 49"] = {
21532,
},
["Aumentar Dano Sagrado 50"] = {
21533,
},
["Aumentar Dano Sagrado 51"] = {
21534,
},
["Aumentar Dano Sagrado 53"] = {
21535,
},
["Aumentar Dano Sagrado 54"] = {
21536,
},
["Valor de Bloqueio 02"] = {
21539,
},
["Valor de Bloqueio Aprimorado"] = {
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
["Nuvem de Esporos"] = {
1290052,
},
["Árvores de Esporos"] = {
21548,
},
["Controlar Retalhador"] = {
21556,
21566,
},
["Campeão Curador"] = {
21561,
},
["Conjurar Círculo de Chamamento"] = {
21646,
},
["Reputação com Lobo do Gelo +5"] = {
21647,
},
["Chamada para Ivus"] = {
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
["Evocar Proles de Tóxxico"] = {
21707,
21708,
},
["Árvore de Esporos"] = {
21709,
},
["Conjure Ichman's Beacon DND"] = {
21731,
},
["Conjure Slidore's Beacon DND"] = {
21732,
},
["Gatilho da Árvore de Esporos"] = {
21733,
},
["Conjure Vipore's Beacon DND"] = {
21734,
21735,
},
["Sabedoria de Invernacha"] = {
21736,
},
["Repelão Periódico"] = {
21737,
},
["Aliado Demoníaco"] = {
21740,
21741,
21921,
21922,
},
["Mantenedor da Lei"] = {
21747,
},
["Matar Árvores"] = {
21767,
},
["Ódio para Metade"] = {
21789,
},
["Frostwolf Muzzle Effect DND"] = {
21795,
},
["Evocar Estilhas"] = {
21808,
},
["Frostwolf Aura DND"] = {
21827,
},
["Dissipar Boneco de Aura do Lobo do Gelo"] = {
21828,
},
["Reputação com Lançatroz +2"] = {
21829,
},
["Feitiço de Desaparecimento do Lobo do Gelo"] = {
21830,
},
["Boneco de Bugitranca"] = {
21834,
},
["Efeito de Encanto do Boneco de Bugitranca"] = {
21835,
},
["Encanto do Boneco de Bugitranca"] = {
21836,
},
["Efeito do Boneco de Bugitranca"] = {
21837,
},
["Equipamento de Batalha do Poder"] = {
21838,
21840,
21841,
29478,
429863,
429864,
429865,
},
["Boneco de Neve"] = {
21847,
21980,
},
["Desvanecer Reativo"] = {
21853,
},
["Golpes Temíveis"] = {
21856,
},
["Efeito da Submersão de Ragnaros"] = {
21859,
},
["Efeito de Provocação do Boneco de Bugitranca"] = {
21860,
},
["Provocação do Boneco de Bugitranca"] = {
21861,
},
["Alterac Ram Aura DND"] = {
21863,
},
["Alterac Ram Aura Dummy Dispel DND"] = {
21864,
22838,
},
["Feitiço de Desaparecimento do Carneiro de Alterac"] = {
21865,
},
["Alterac Ram Collar Effect DND"] = {
21867,
},
["Olhar Repulsivo"] = {
21869,
},
["Duração de Rejuvenescimento Aumentada"] = {
21871,
},
["Lançamento de Recrescimento Mais Rápido"] = {
21872,
},
["Custo de Metamorfose de Druida Reduzido"] = {
21873,
},
["Sumir Aprimorado"] = {
21874,
},
["Evasion TEST"] = {
21878,
},
["Explosões Amistosas"] = {
21879,
},
["Ruptura Aprimorada"] = {
21880,
},
["Punição do Julgamento"] = {
21882,
},
["Evocar Cipó Celebriano Curado"] = {
21883,
},
["Evocar Estouro de Lava A"] = {
21886,
},
["Ira do Guerreiro"] = {
21887,
21890,
21977,
},
["Totem Terrafúria de Atributos"] = {
21891,
},
["Alcance do Totem Aumentado"] = {
21895,
},
["Zaetar's Release (DND)"] = {
21896,
},
["Terror do Bruxo"] = {
21897,
},
["Cura Encadeada Aprimorada"] = {
21899,
30872,
},
["Evocar Estouro de Lava B"] = {
21900,
},
["Evocar Estouro de Lava C"] = {
21901,
},
["Evocar Estouro de Lava D"] = {
21902,
},
["Evocar Estouro de Lava E"] = {
21903,
},
["Evocar Estouro de Lava F"] = {
21904,
},
["Evocar Estouro de Lava G"] = {
21905,
},
["Evocar Estouro de Lava H"] = {
21906,
},
["Evocar Estouro de Lava I"] = {
21907,
},
["Randomizador do Estouro de Lava"] = {
21908,
},
["Celebras Desiste da Escolta"] = {
21914,
},
["Celebras Esperando"] = {
21916,
},
["Armadilha de Pedra de Celebras"] = {
21917,
},
["Espreita-gigantes"] = {
21929,
21932,
},
["Rena"] = {
21936,
25675,
25858,
25859,
434508,
},
["Espreita-gigantes B"] = {
21937,
},
["Criar Cetro de Celebras"] = {
21939,
},
["Caçador Espreitador de Gigantes"] = {
21942,
},
["A Festa do Véu de Inverno"] = {
21953,
},
["Fim da Manifestação"] = {
21965,
},
["Espreita-dragão B"] = {
21966,
},
["Espreita-dragão A"] = {
21967,
},
["Duração de Espinhos Aprimorada"] = {
21972,
},
["Bônus de Profecia da Cura Célere"] = {
21973,
},
["Criar As Instruções do Pária"] = {
21979,
},
["Evocar Soldados de Dun Garok"] = {
21988,
},
["Concentração de Vento Etéreo"] = {
22007,
},
["Renovação de Cura Maior"] = {
22010,
},
["Remover Insígnia"] = {
22027,
},
["Boneco de Totem de Prova"] = {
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
["OLHAPRAMIM"] = {
22147,
},
["Perícia Besta Aumentada"] = {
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
["Criar Bastão de Dartol"] = {
22227,
},
["Ferido"] = {
22269,
424573,
1262779,
1266640,
1275511,
1277257,
},
["Polimorfia Maior"] = {
22274,
},
["Escudo Elemental"] = {
22276,
23646,
467910,
},
["Poder da Linhagem"] = {
22282,
},
["Poder da Linhagem: Vermelho"] = {
22283,
},
["Poder da Linhagem: Azul"] = {
22285,
},
["Poder da Linhagem: Bronze"] = {
22286,
22291,
22311,
},
["Poder da Linhagem: Preto"] = {
22287,
},
["Poder da Linhagem: Verde"] = {
22288,
},
["Couro Rústico"] = {
22331,
},
["Açoitador Dimensional (Fogo)"] = {
22352,
},
["Açoitador Dimensional (Natureza)"] = {
22353,
},
["Açoitador Dimensional (Arcano)"] = {
22354,
},
["Portal Demoníaco"] = {
22372,
22391,
},
["Evocar Guarda Vil Enraivecido"] = {
22392,
},
["Aparecimento do Guarda Vil Enraivecido"] = {
22393,
},
["Concentração Caótica"] = {
22418,
},
["Contracorrente"] = {
405168,
405194,
405321,
405324,
409954,
},
["Gêiser Enorme"] = {
22421,
},
["Marcador: Bolhas"] = {
22429,
22431,
},
["Escama da Onyxia Refinada"] = {
22430,
},
["Brado de Comando"] = {
22440,
403435,
},
["Chamas Crescentes"] = {
22441,
1275552,
},
["Círculo de Cura"] = {
23544,
402842,
456493,
},
["Evocar RaideMagoArcanoFR"] = {
22459,
},
["PvP Herald Alpha Transform (DND)"] = {
22483,
},
["Açoitador Dimensional (Gelo)"] = {
22520,
},
["Nef Trans"] = {
22538,
},
["Chama Sombria"] = {
426454,
},
["Criar Fulminadora de Pétala Sangrenta"] = {
22565,
},
["Pancada Contundente"] = {
22572,
},
["Feitiço Antizerg"] = {
22573,
},
["Potencializar Ajudante"] = {
22647,
},
["Gerador de Draconídeo"] = {
22652,
22653,
368831,
},
["Aparecimento do Draconídeo Preto"] = {
22654,
},
["Aparecimento do Draconídeo Vermelho"] = {
22655,
},
["Aparecimento do Draconídeo Verde"] = {
22656,
},
["Aparecimento do Draconídeo Bronze"] = {
22657,
},
["Aparecimento do Draconídeo Azul"] = {
22658,
},
["Aparecimento do Draconídeo"] = {
22659,
},
["Forma de Lobo Hediondo"] = {
22660,
},
["Enervar"] = {
22661,
},
["Gerador de Draconídeo Prismático"] = {
22679,
},
["Aparecimento do Draconídeo Cromático"] = {
22680,
},
["Defense TEST"] = {
22685,
},
["Rugido Retumbante"] = {
22686,
1214028,
},
["Test Charge"] = {
22690,
},
["Robô de Reparos em Campo 74A"] = {
22864,
},
["Enraizar"] = {
22707,
407501,
},
["Intelecto Aumentado"] = {
22730,
},
["Traje de Ogro Gordok"] = {
22737,
22813,
22815,
},
["Recarga Reduzida de Interceptar"] = {
22738,
},
["Super Raio Encolhedor"] = {
22742,
},
["Arma Crítica +2"] = {
22755,
},
["Resistência a Raízes Aumentada 01"] = {
22767,
},
["Bônus de Acerto de Longo Alcance +3"] = {
22780,
},
["Espinim"] = {
22781,
},
["Esporos Irritantes"] = {
22786,
22787,
},
["Rei dos Gordoks"] = {
22799,
},
["Armadilha do Gládio Cruel - Evocação"] = {
22803,
},
["Bônus de Crítico de Choque de Xamã"] = {
22804,
},
["r-h"] = {
22805,
22806,
},
["Tisana de Respiração Aquática Maior"] = {
22808,
},
["Opening - No Text"] = {
22810,
},
[" Traje de Ogro Gordok"] = {
22814,
22816,
},
["Evocar Verme Cadavérico"] = {
22825,
},
["Cuspe de Álcool"] = {
22833,
},
["Matança de Elementais 36"] = {
22836,
},
["Conjurar Esperança de Tharnariun"] = {
22837,
},
["Arcano de Rapidez"] = {
22841,
},
["Regeneração Frenética"] = {
22842,
22845,
428708,
},
["Arcano de Proteção"] = {
22847,
},
["Visual de Disco de Força Reativa"] = {
22848,
},
["Valor de Bloqueio 23"] = {
22852,
},
["Colar do Diabretão"] = {
1302363,
},
["Cutilada Mortal"] = {
22859,
},
["Chamar Aniquiladores"] = {
22860,
},
["Harmonização com o Núcleo"] = {
22877,
},
["Aleatório de Cho'rush"] = {
22879,
},
["Efeito Aleatório de Ez'Magg (Sacerdote)"] = {
22880,
},
["Efeito Aleatório de Ez'Magg (Xamã)"] = {
22881,
},
["Efeito Aleatório de Ez'Magg (Mago)"] = {
22882,
},
["Brado Empolgante do Mata-dragões"] = {
22888,
355363,
1304452,
},
["Desfazer Controle Coletivo"] = {
22890,
},
["Troca de Corpo"] = {
1232378,
},
["Heated Blade DND"] = {
22904,
},
["Valor de Bloqueio 18"] = {
22912,
},
["Agro Aleatório"] = {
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
["Fundir Elemêntio"] = {
22967,
},
["Quest - Kodo Fade Out (DND)"] = {
22969,
},
["Desaparecimento do Kodo"] = {
22970,
},
["NefTest"] = {
22971,
},
["Usar Demonarca do Bruxo"] = {
22987,
},
["Fúria de Illidan"] = {
22988,
},
["The Breaking Left Blade DND"] = {
22991,
},
["Estandarte de Batalha"] = {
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
["Alarmobô"] = {
23002,
23003,
},
["Tentáculos de Ar"] = {
23009,
23010,
466270,
466272,
},
["Prisão de Cristal"] = {
23020,
},
["Canalização Arcana"] = {
23017,
},
["Usar Orbe do Dragão"] = {
23018,
},
["Crystal Prison Conjure DND"] = {
23022,
},
["Redução de Recarga de Lampejo"] = {
23025,
},
["Cancelar Possessão de Bob"] = {
23031,
},
["Fuga das Tropas de Nefarian"] = {
23032,
},
["Aumento da Duração de Grito Psíquico"] = {
23044,
},
["Redução do Tempo de Lançamento da Imolação"] = {
23047,
},
["Recarga de Esfaquear Reduzida"] = {
23048,
},
["Infernal Conjure Dummy DND"] = {
23053,
},
["Chamar Destruidor Infernal"] = {
23056,
},
["Summon Mob Spawn Circle (DND)"] = {
23057,
},
["Create Thorium Brotherhood Contract DND"] = {
23059,
460466,
},
["Grasnido de Batalha"] = {
23060,
},
["Dinamite Densa"] = {
23070,
},
["Enter the Light DND"] = {
23107,
},
["Bênção de Nordrassil"] = {
23108,
},
["Cor do Vértice: Azul Claro"] = {
23116,
},
["Conjure Scourge Footsoldier DND"] = {
23118,
},
["Conjure Peasant DND"] = {
23119,
23121,
},
["Autógrafo da Jaina"] = {
23122,
},
["Impressão do Casco de Caerne"] = {
23123,
},
["Apito de Órfão Humano"] = {
23124,
},
["Apito de Órfão Orc"] = {
23125,
},
["Bola de Couro Pesado"] = {
1309073,
},
["Priest Event Despawner DND"] = {
23137,
},
["Jivil Evoca Objeto"] = {
23140,
},
["Mergulho"] = {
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
["Redução de Recarga de Tiro de Concussão"] = {
23158,
},
["Summon Dreadsteed Spirit (DND)"] = {
23159,
},
["Ensinar Evocar Corcel Medonho"] = {
23160,
},
["Parar o Tempo"] = {
25158,
},
["Valor de Bloqueio 10"] = {
23172,
},
["Suplício da Linhagem"] = {
23173,
},
["Mutação Cromática"] = {
23174,
23175,
23177,
},
["Summon Pirate Booty (DND)"] = {
23176,
},
["Valor de Bloqueio 24"] = {
23181,
},
["trans"] = {
23188,
},
["Formação de Rhok'delar"] = {
23194,
},
["Formação de Lok'delar"] = {
23193,
},
["Seleção da Baforada do Cão Dragão"] = {
23195,
},
["Invisibilidade de Missão"] = {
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
["Evasiva"] = {
23198,
415431,
427743,
440594,
457331,
},
["Ver Sacerdote Invis"] = {
23199,
},
["Precious Transform to Felhound DND"] = {
23200,
},
["Hunter Epic Anti-Cheat DND"] = {
23201,
},
["Valor de Bloqueio 15"] = {
23203,
},
["Espírito Assombrador de Várzea do Medo #2"] = {
23209,
},
["Evocar Corcel"] = {
23215,
},
["Velocidade de Movimento Feral Aumentada"] = {
23218,
},
["Aparecimento de Estandarte de Batalha"] = {
23235,
},
["Anátema"] = {
23237,
},
["Espírito Assombrador de Várzea do Medo #3"] = {
23253,
},
["Frenesi Demoníaco"] = {
23257,
460906,
460907,
1250423,
},
["Demonic Frenzy Cleanse DND"] = {
23258,
},
["Aguilhão Entrópico"] = {
23260,
},
["Evocar Corcel Caído de Noctilatrus"] = {
23261,
},
["Desmoralizar"] = {
23262,
},
["Aumentar Cura 106"] = {
23264,
26225,
},
["Aumentar Dano de Sombra 69"] = {
23265,
},
["Chama d'Alma"] = {
23272,
},
["Corte Mutilante"] = {
23279,
459499,
},
["Recarga de Martelo da Justiça Reduzida"] = {
23302,
},
["Ração de Cavalo Enriquecida com Maná"] = {
23304,
},
["Lapso de Tempo"] = {
23311,
1233543,
1233545,
},
["Seleção da Baforada do Cão Dragão (L1)"] = {
23317,
},
["Seleção da Baforada do Cão Dragão (L2)"] = {
23318,
},
["Seleção da Baforada do Cão Dragão (L3)"] = {
23319,
},
["Seleção da Baforada do Cão Dragão (L4)"] = {
23320,
},
["Seleção da Baforada do Cão Dragão (L5)"] = {
23321,
},
["Seleção da Baforada do Cão Dragão (R1)"] = {
23322,
},
["Seleção da Baforada do Cão Dragão (R2)"] = {
23323,
},
["Seleção da Baforada do Cão Dragão (R3)"] = {
23324,
},
["Seleção da Baforada do Cão Dragão (R4)"] = {
23325,
},
["Seleção da Baforada do Cão Dragão (R5)"] = {
23326,
},
["Disparar Armadilha"] = {
23327,
23328,
},
["Curar Pontos de Vida Máximos"] = {
23329,
465191,
},
["Sem Detecção de Furtividade"] = {
23330,
},
["trans2"] = {
23332,
},
["Bandeira Brado Guerreiro"] = {
23333,
},
["Soltar Bandeira da Horda"] = {
23334,
},
["Bandeira da Asa de Prata"] = {
23335,
},
["Soltar Bandeira da Aliança"] = {
23336,
},
["Seleção de Túnel de Nefarian"] = {
23343,
},
["Seleção de Túnel de Nefarian (E1)"] = {
23344,
},
["Seleção de Túnel de Nefarian (E2)"] = {
23345,
},
["Seleção de Túnel de Nefarian (E3)"] = {
23346,
},
["Seleção de Túnel de Nefarian (E4)"] = {
23347,
},
["Seleção de Túnel de Nefarian (E5)"] = {
23348,
},
["Seleção de Túnel de Nefarian (D1)"] = {
23349,
},
["Seleção de Túnel de Nefarian (D2)"] = {
23350,
},
["Seleção de Túnel de Nefarian (D3)"] = {
23351,
},
["Seleção de Túnel de Nefarian (D4)"] = {
23352,
},
["Seleção de Túnel de Nefarian (D5)"] = {
23353,
},
["Feed Pet (Quest Test)"] = {
23354,
},
["Feed Pet Effect (Quest Test)"] = {
23355,
},
["Lição de Treinamento"] = {
23357,
1317692,
1317695,
},
["Disparar Armadilha2"] = {
23360,
},
["Reviver Draconídeo Morto-vivo"] = {
23361,
},
["Reviver Draconídeos"] = {
23362,
},
["Gatilho de Evocar Cadáver Draconídeo"] = {
23363,
},
["Açoite de Cauda"] = {
23364,
1287872,
25654,
},
["Clique na Bandeira da Aliança"] = {
23383,
},
["Clique na Bandeira da Horda"] = {
23384,
},
["Regresso da Bandeira da Aliança (Evento)"] = {
23385,
},
["Regresso da Bandeira da Horda (Evento)"] = {
23386,
},
["Alliance Flag Capture Test"] = {
23387,
},
["Horde Flag Capture Test"] = {
23388,
},
["Captura da Bandeira da Aliança"] = {
23389,
},
["Captura da Bandeira da Horda"] = {
23390,
},
["Reiniciar Teleporte da Aliança"] = {
23405,
},
["Reiniciar Teleporte da Horda"] = {
23406,
},
["Reiniciar Teleporte"] = {
23407,
},
["Drop Pillow DND"] = {
23408,
},
["Paralisar"] = {
25725,
},
["Guerra de Travesseiros"] = {
23416,
},
["Sufocamento"] = {
23417,
},
["Arma Corrompida"] = {
368228,
368632,
},
["Feitiço Crítico de Sombras Aumentado"] = {
23440,
},
["Transportador de Geringontzan"] = {
23441,
},
["Feitiço Crítico Aumentado Sombras"] = {
23443,
},
["Defeito de Transportador"] = {
23447,
},
["Falha do Transportador de Geringontzan"] = {
23446,
},
["Chegada do Transportador"] = {
23448,
23450,
},
["Teleport to Blackwing Lair DND"] = {
23460,
},
["Criar Estilhaço de Alma"] = {
24827,
},
["Captura da Torre"] = {
23466,
31885,
},
["Bônus da Torre"] = {
23467,
},
["Remover Ossos"] = {
23479,
},
["Aumentar Dano de Fogo"] = {
23480,
23481,
23482,
23483,
},
["Dissipar Draconídeos"] = {
23484,
},
["Estripador Dimensional - Visteterna"] = {
23486,
},
["Martelo Espiritual"] = {
23488,
},
["Transportador Ultrasseguro: Geringontzan"] = {
23489,
},
[" Estripador Dimensional – Visteterna"] = {
23490,
},
[" Transportador Ultrasseguro: Geringontzan"] = {
23491,
},
["Apuro do Tolo"] = {
23504,
},
["Essência da Vermelha"] = {
23513,
},
["Valor de Bloqueio 14"] = {
23515,
},
["Valor de Bloqueio 27"] = {
23516,
},
["Bandeira CB Brado Guerreiro da Aliança"] = {
23523,
24639,
},
["Vitória CB Brado Guerreiro da Aliança"] = {
23524,
},
["Bandeira CAB Brado Guerreiro da Horda"] = {
23525,
24638,
},
["Vitória CAB Brado Guerreiro da Horda"] = {
23526,
},
["Aliança Vale Alterac"] = {
23527,
23534,
23535,
23536,
24643,
24644,
24651,
},
["Horda Vale de Alterac"] = {
23528,
23529,
23532,
23533,
24642,
24645,
24652,
},
["Área Aumentada"] = {
23549,
},
["Críticos de Prece de Cura Aumentados"] = {
23550,
},
["Custo de Sombras Reduzido"] = {
23553,
},
["Drenar Vida Aprimorado"] = {
23554,
},
["Ameaça de Destruição Reduzida"] = {
23555,
},
["Recarga Reduzida da Tranquilidade e do Furacão"] = {
23556,
},
["Dano de Espinhos Aprimorado"] = {
23557,
},
["Finta Aprimorada"] = {
23558,
},
["Aspecto do Falcão Aprimorado"] = {
23559,
},
["Fender Armadura Melhorado"] = {
23561,
},
["Valor de Bloqueio 30"] = {
23562,
28113,
},
["Brado de Batalha Melhorado"] = {
23563,
},
["Julgamento da Luz Aprimorado"] = {
23564,
},
["Alcance de Aura Aumentado"] = {
23565,
428491,
},
["Salva e Tiro Múltiplo Aprimorados"] = {
23566,
},
["Feitiço Crítico de Natureza Aumentado"] = {
23570,
},
["Surto de Mana"] = {
23571,
23572,
456224,
457479,
457480,
1303603,
},
["Onda Curativa Encadeada"] = {
23573,
},
["Dentessangue"] = {
23580,
23581,
},
["Fuga Limpa"] = {
23582,
23583,
},
["Ruína Rastejante"] = {
23589,
},
["Aumentar Cura 92"] = {
23593,
},
["Aumentar Dano de Sombra 64"] = {
23594,
},
["Bucha"] = {
1317604,
},
["Mestre da Defesa"] = {
23602,
1310316,
},
[" Botas de Couro Silvestre"] = {
23621,
},
[" Manto de Couro Silvestre"] = {
23622,
},
[" Capacete de Couro Silvestre"] = {
23623,
},
[" Perneiras de Couro Silvestre"] = {
23625,
},
[" Omoplatas de Couro Silvestre"] = {
23626,
},
[" Colete de Couro Silvestre"] = {
23627,
},
["Bandeira da Aliança Capturada"] = {
23648,
},
["Bandeira da Horda Capturada"] = {
23649,
},
["Completar Missão do Vale Alterac"] = {
23658,
},
["Completar Missão da Ravina Brado Guerreiro"] = {
23659,
23660,
},
["Criar Talismã de Mérito Asa de Prata"] = {
23661,
},
["Sabedoria dos Presamatos"] = {
1294070,
},
["Test Eng Haste"] = {
23674,
},
["Metralhadora Giratória"] = {
23675,
23676,
},
["Baralho de Feras"] = {
1216294,
},
["Baralho de Generais"] = {
1216296,
},
["Baralho de Elementais"] = {
1216287,
},
["Baralho de Portais"] = {
1216291,
},
["Remover Essência do Vermelho"] = {
23681,
},
["Espiral Etérea"] = {
23700,
1213412,
1213414,
},
["Aura do Dragão Azul"] = {
23684,
1213422,
},
["Sam's Test Spell"] = {
23685,
},
["Água da Fonte de Alterac"] = {
23697,
},
["Força Incontrolável"] = {
23699,
},
["Criar Marca de Honra do Brado Guerreiro"] = {
23702,
},
["Chance de Acerto de Feitiço Aumentada 1"] = {
23727,
},
["Chance de Acerto de Feitiço Aumentada 2"] = {
23729,
468277,
},
["Valor de Bloqueio 19"] = {
23731,
},
["Falar Dracônico"] = {
23758,
},
["Desaparecimento da Bandeira Asa de Prata"] = {
23763,
},
["Desaparecimento da Bandeira da Horda"] = {
23764,
},
["Sorte da Feira de Negraluna"] = {
23765,
},
["Bônus de Festival do Malaby"] = {
23770,
},
["Stun Forever"] = {
23775,
},
["Eliminar Possuir"] = {
23776,
},
["Zero Mana/Full Health DND"] = {
23777,
},
["Resurgence DND"] = {
23779,
},
["Agilidade +15"] = {
23794,
},
["Atrair Jubjub"] = {
23845,
},
["Test Strike W50"] = {
23848,
},
["Test Strike W35"] = {
23850,
},
["Recarga de Jublinho"] = {
23852,
},
["Bandeira da Aliança Removida da Base (Evento)"] = {
23896,
},
["Bandeira da Horda Removida da Base (Evento)"] = {
23897,
},
["Reflexão com Escudo"] = {
23921,
},
["Selo da Aurora"] = {
1223731,
1223739,
1223741,
1223793,
1223794,
1225988,
1230224,
},
["A-Med Gatilho"] = {
23932,
},
["A-Med Horda"] = {
23933,
},
["A-Med Aliança"] = {
23934,
},
["H-Med Gatilho"] = {
23935,
},
["Med Trigger"] = {
23936,
},
["ALT -N Gatilho"] = {
23937,
},
["ALT -S Gatilho"] = {
23938,
},
["ALT -N Aliança"] = {
23939,
},
["ALT -N Horda"] = {
23940,
},
["ALT -S Aliança"] = {
23941,
},
["ALT -S Horda"] = {
23942,
},
["H-Med Aliança"] = {
23943,
},
["H-Med Horda"] = {
23944,
},
["Med Aliança"] = {
23945,
},
["Med Horda"] = {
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
["Reputação com Lobo do Gelo +1"] = {
23961,
},
["Reputação com Lançatroz +1"] = {
23962,
},
["Reputação com Lobo do Gelo +2"] = {
23963,
},
["Ruína Dragônica"] = {
23967,
},
["Arremessar Fogo Líquido"] = {
23968,
23969,
},
["Evocar Morcegos Sanguinários Frenéticos"] = {
23974,
},
["Create iCoke Prize Voucher"] = {
23975,
28532,
},
["Prontidão"] = {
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
["Criar Caixa de Recursos Arathi"] = {
24017,
},
["Rajada de Machados"] = {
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
["Passeio Rodopiante"] = {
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
["Liberar Sapos"] = {
24058,
},
["Create Zul'Gurub Talisman DRU R3 DND"] = {
24059,
},
["Create Zul'Gurub Talisman DRU R4 DND"] = {
24060,
469680,
},
["Completar Missão da Bacia Arathi, 4 Bases"] = {
24061,
},
["Explosão do Sapo"] = {
24062,
24065,
24066,
},
["Completar Missão da Bacia Arathi, 5 Bases"] = {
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
["Evocar Prole de Mar'li"] = {
24081,
468017,
},
["Chocar Ovo de Aranha"] = {
24082,
},
["Visual de Transformação"] = {
24085,
},
["Crescimento"] = {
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
["Tributo dos Trolls a Grom"] = {
24101,
},
["Tributo dos Taurens a Grom"] = {
24102,
},
["Tributo dos Renegados a Grom"] = {
24103,
},
["Tributo dos Orcs a Grom"] = {
24104,
},
["Tributo Humano a Uther"] = {
24105,
},
["Tributo Gnômico a Uther"] = {
24106,
},
["Tributo Enânico a Uther"] = {
24107,
},
["Tributo Noctiélfico a Uther"] = {
24108,
},
["Presença de Poder"] = {
24148,
468372,
},
["Base da Carga de Aguilhões"] = {
24150,
26080,
},
["Signo do Sincretista"] = {
24151,
468329,
},
["Abraço da Morte"] = {
24153,
468345,
},
["Chamado do Falcão"] = {
24154,
468324,
},
["Abraço Protetor do Voduzeiro"] = {
24155,
},
["Presença de Visão"] = {
24156,
468379,
},
["Mandinga Azarenta"] = {
24157,
468363,
},
["Aura Profética"] = {
24158,
468341,
},
["Carícia do Animista"] = {
24159,
468312,
},
["Visual de Impacto de Ressurreição"] = {
24171,
},
["Gatilho de Thekal"] = {
24172,
},
["Criar Selo da Aurora"] = {
24179,
},
["Missão – Impacto de Polimorfia"] = {
24180,
},
["Horda Bacia Arathi"] = {
24181,
},
["Aliança Bacia Arathi"] = {
24182,
},
["Evocar Guardiões Zulian"] = {
24183,
},
["Criar Aura de Zul"] = {
24186,
},
["Soco de Força"] = {
24189,
},
["Talho Veloz"] = {
24192,
},
["Aumentar Dano Mágico Morto-vivo 48"] = {
24197,
},
["Repulsão 35"] = {
24199,
},
["Criar Runa da Aurora"] = {
24201,
},
["Criar Fenda do Coração de Hakkar"] = {
24202,
},
["Banimento do Coração de Hakkar"] = {
24203,
},
["Coração de Hakkar Implode"] = {
24204,
},
["Meia Cura"] = {
24205,
},
["Efeito de Meia Cura"] = {
24206,
},
["Visual do Lançamento de Fogo do Inferno"] = {
24207,
},
["Marca de Arlokk"] = {
24210,
24211,
},
["Coração de Hakkar – Molthor Arremessa o Coração"] = {
24214,
},
["Criar Explosão do Coração de Hakkar"] = {
24215,
},
["Missão - Coração de Hakkar, Visual de Lançamento do Ritual"] = {
24217,
},
["Test Power Bonus (Cat)"] = {
24218,
},
["Test Critical Bonus"] = {
24219,
},
["Missão – Remoção de Teleporte"] = {
24221,
},
["Visual de Sumir"] = {
24222,
},
["Exaustão"] = {
24225,
},
["Teleporte do Cemitério"] = {
24237,
},
["Test Rip"] = {
24238,
},
["Aparecimento – Raio Vermelho"] = {
24240,
},
["Decapitar"] = {
24241,
467820,
},
["Evocar Predador Zulian"] = {
24246,
},
["Evocar Predadores Zulian"] = {
24247,
},
["Copy of Ferocious Bite"] = {
24248,
},
["Evocar Espreitadores Zulian"] = {
24249,
},
["Evocar Espreitador Zulian"] = {
24250,
},
["Graveyard Teleport Test"] = {
24253,
},
["Bênção Primeva"] = {
24255,
467742,
},
["Primal Blessing Trigger DND"] = {
24256,
},
["Missão – Visual de Evocação de Herói Troll"] = {
24258,
},
["UNUSED Quest - Create Empowered Mojo Bundle"] = {
24263,
},
["Insânia Mojo Gurubashi"] = {
24266,
24267,
},
["Matança de Dragões 48"] = {
24291,
},
["Matança de Dragões 117"] = {
24292,
},
["Rastreamento Aprimorado"] = {
24293,
},
["Matança de Monstros"] = {
24294,
24295,
},
["Perícia de Pesca +35"] = {
24301,
},
["Missão – Criar Isca para Gambalama"] = {
24304,
},
["Vulto de Jin'do Passivo"] = {
24307,
},
["Manancial Poderoso de Cura"] = {
24309,
24310,
24311,
},
["Passar de Nível"] = {
24312,
341545,
},
["Visual de Vulto"] = {
24313,
},
["Olhar Ameaçador"] = {
24314,
},
["Guilhotina"] = {
24316,
},
["Sifão de Sangue"] = {
24322,
1299943,
},
["Batida de Gahz'ranka"] = {
24326,
},
["Sangue Corrompido"] = {
324270,
324271,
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
["Reviver"] = {
1237948,
1237949,
1237950,
1237951,
},
["Desaparecimento dos Espíritos Acorrentados"] = {
24342,
},
["Chamar Espírito Acorrentado"] = {
24343,
},
["Aura do Sangrelorde"] = {
24344,
24345,
29035,
},
["Copy of Master Angler"] = {
24346,
},
["Disparada do Guepardo"] = {
24348,
},
["Evocar Raptor do Sangrelorde"] = {
24349,
},
["Queda Segura 10"] = {
24350,
},
["Olhar de Demossauro"] = {
1300493,
1300496,
},
["Abrindo Saco Lazúli"] = {
24376,
},
["Dano Cerebral"] = {
24388,
},
["Teste de Golpe"] = {
24393,
},
["Test Pet Passive"] = {
24401,
},
["Surdo"] = {
24402,
},
["Aspectos Superiores"] = {
24416,
},
["Reflexo de Zanza"] = {
30003,
},
["Guinchado Desmoralizante"] = {
24423,
24424,
24577,
24578,
24579,
24580,
24581,
24582,
},
["Espírito de Zandalar"] = {
24425,
355365,
},
["Crítico Aumentado Feitiços Sagrados"] = {
24426,
},
["Frasco de Diamante"] = {
1318070,
},
["Redemoinho Aprimorado"] = {
24431,
1310315,
},
["Reviver Ajudante Aprimorado"] = {
24443,
1293639,
},
["Luz Sagrada Aprimorada"] = {
24457,
},
["Bênçãos Aprimoradas"] = {
24460,
},
["Choque Gélido Aprimorado"] = {
24461,
},
["Raio Aprimorado"] = {
24462,
},
["Cegar Aprimorado"] = {
24469,
},
["Eviscerar e Ruptura Aprimoradas"] = {
24471,
},
["Destruir Proteções"] = {
24474,
},
["Fogo Feérico Aprimorado"] = {
24479,
},
["Punição e Fogo Sagrado Aprimorados"] = {
24482,
},
["Controle Mental Aprimorado"] = {
24483,
},
["Espiral da Morte Aprimorada"] = {
24487,
},
["Resistência à Sombra"] = {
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
["Resistência ao Arcano"] = {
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
["Estouro de Energia"] = {
460886,
},
["Armadura Natural"] = {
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
["Armadura Frágil"] = {
24575,
24590,
29284,
446313,
446314,
452574,
},
["Esfolamento Aprimorado"] = {
24591,
1286238,
},
["Lançamento do Pontal do Pagle – Criar Borrifo e Terremoto"] = {
24593,
},
["Mesmerizar"] = {
24594,
},
["Evocar Aracnídea Razzashi"] = {
24598,
},
["Giro de Teia"] = {
24600,
},
["Comunicado – Evocar Outro Alvo"] = {
24601,
},
["Criar Círculo de Evocação do Coração de Hakkar"] = {
24602,
},
["Portal da Loucura"] = {
24620,
24621,
},
["Ficar Sóbrio"] = {
24635,
},
["Criar Fita de Consolação da Ravina Brado Guerreiro"] = {
24637,
},
["Milâminas"] = {
24649,
24767,
364098,
},
["Reputação em Darnassus"] = {
24650,
},
["TEST 100 STR DND"] = {
24653,
},
["Perneiras de Escama de Dragão Azul"] = {
24654,
},
["Manoplas de Escama de Dragão Verde"] = {
24655,
},
["Poder Instável"] = {
24659,
29275,
},
["Força Inquieta"] = {
24662,
29288,
},
["BM OFF"] = {
24675,
},
["BM ON"] = {
24676,
},
["GY Med Trigger"] = {
24677,
},
["GY Med Aliança"] = {
24678,
},
["GY Med Horda"] = {
24679,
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
["Poder de Hakkar"] = {
24692,
468746,
},
["Poder de Hakkar Desativado"] = {
24693,
},
["Evocar Murquinho"] = {
24939,
},
["Aura de Noturnália"] = {
24702,
},
["Invocação do Homem de Palha"] = {
24705,
},
["Fantasia de Ninja"] = {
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
["Travessura"] = {
24714,
24750,
},
["Gostosura"] = {
24715,
},
["Ajudante Feliz"] = {
24716,
24722,
},
["Transformação de Buru"] = {
24721,
},
["Lost Badge Agent of Nozdormu DND"] = {
24727,
},
["Preparação de Canhão"] = {
24730,
24743,
24754,
24831,
24832,
},
["Summon Templar Random"] = {
24734,
},
["Asas Mágicas"] = {
24742,
},
["Evocar Templário"] = {
24744,
24756,
},
["Summon Templar, Trigger"] = {
24745,
},
["Disfarce de Sectário do Crepúsculo"] = {
24746,
},
["Summon Templar Fire, Trigger"] = {
24747,
},
["Travessuras ou Gostosuras"] = {
24751,
},
["Summon Templar Air, Trigger"] = {
24757,
},
["Summon Templar"] = {
24758,
24760,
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
24770,
24772,
},
["Summon Duke Fire, Trigger"] = {
24766,
},
["Evocar Duque"] = {
24768,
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
["Nevoeiro Onírico"] = {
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
["Bolinhos Defumados do Deserto"] = {
24801,
},
[" Bolinhos Defumados do Deserto"] = {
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
["Visual da Vulto Espiritual"] = {
24809,
1215375,
},
["Evocar Vulto de Taerar"] = {
24841,
24842,
24843,
1214008,
1214010,
1214011,
},
["Críticos de Natureza Aumentados"] = {
24852,
},
["Forma de Luniscante"] = {
24858,
},
["Criar Prêmio da BlizzCon"] = {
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
["Balinha da Cidade Baixa"] = {
24875,
},
["Desaparecimento das Sombras de Taerar"] = {
24886,
},
["Efeito do Coração das Selvas Urso"] = {
24899,
},
["Efeito do Coração das Selvas Gato"] = {
24900,
},
["Evocar Cogumelo Pútrido"] = {
24904,
1213166,
},
["Aura de Emeriss"] = {
24906,
1213165,
},
["Guarda-bandeira"] = {
24920,
},
["Pontos de Honra +398"] = {
24923,
24965,
},
["Gostosura do Noturnália"] = {
24924,
24925,
24926,
24927,
},
["100 Pontos de Vida"] = {
24931,
},
["Canhão"] = {
24933,
27766,
},
["Evocar Tanque CR"] = {
24934,
24935,
},
["Controlar Tanque CR"] = {
24936,
},
["Usando Painel de Controle"] = {
24937,
},
["Fechar Painel de Controle"] = {
24938,
},
["Estado Defensivo 2"] = {
24948,
},
["Defensive State 2 (DND)"] = {
24949,
},
["Criar Marca de Honra do Brado Guerreiro (Perdedor)"] = {
24950,
},
["Criar Marca de Honra do Brado Guerreiro (Vencedor)"] = {
24951,
},
["Marca de Honra da Bacia Arathi (Perdedor)"] = {
24952,
},
["Marca de Honra da Bacia Arathi (Vencedor)"] = {
24953,
},
["Marca de Honra do Vale Alterac (Perdedor)"] = {
24954,
},
["Marca de Honra do Vale Alterac (Vencedor)"] = {
24955,
},
["Desaparecimento dos Cogumelos Pútridos"] = {
24958,
},
["500 Pontos de Vida"] = {
24959,
},
["Pontos de Honra +50"] = {
24960,
},
["Pontos de Honra +82"] = {
24961,
},
["Pontos de Honra +138"] = {
24962,
},
["Pontos de Honra +228"] = {
24963,
},
["Pontos de Honra +378"] = {
24964,
},
["Pontos de Honra +2388"] = {
24966,
},
["Gongo"] = {
24967,
},
["Espírito Tranquilo"] = {
24968,
},
["Remover Gostosura ou Travessura"] = {
24982,
},
["Murloquinho Passivo"] = {
24983,
},
["Evocar Murloquinho (Azul)"] = {
24985,
},
["Evocar Murloquinho (Verde)"] = {
24986,
},
["Evocar Murloquinho (Laranja)"] = {
24987,
},
["Evocar Murloquinho (Branco)"] = {
24988,
},
["Evocar Murloquinho (Rosa)"] = {
24989,
},
["Evocar Murloquinho (Roxo)"] = {
24990,
},
["Transformação Demoníaca"] = {
24992,
1229249,
},
["Poder de Ataque - Feral (+154)"] = {
24994,
},
["Vulto de Malfurion"] = {
24999,
},
["Evocar Dirigível CR"] = {
25005,
25006,
},
["Brasa do Guardião do Homem de Palha"] = {
25007,
},
["Plantar Mina"] = {
25024,
},
["Lançar Foguete"] = {
25030,
},
["Disparar Míssil"] = {
25031,
},
["Aparição do Elemental"] = {
25035,
},
["Valor de Bloqueio 12"] = {
25036,
},
["Visual Fantasma Verde"] = {
25039,
},
["Escudo de Dano"] = {
25059,
},
["Aumentar Ameaça"] = {
25063,
},
["Diminuir Ameaça"] = {
25070,
},
["Reflexos de Naja"] = {
25077,
},
["Transformar Herói"] = {
25098,
},
["Destransformar Herói"] = {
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
["Vingança de Arygos"] = {
25149,
},
["Chuva Derretida"] = {
25150,
},
["Evocar Zangão Vekniss"] = {
25151,
},
["Agro de Zangões"] = {
25152,
},
["Efeito de Agro de Zangões"] = {
25153,
},
["Missão – Autodrenar Mana"] = {
25157,
},
["Chamar Barreira Prismática"] = {
25159,
},
["Chamar Glifos de Proteção"] = {
25166,
},
["Chamar Anciãos"] = {
25167,
},
["Tumba Gélida"] = {
25168,
},
["Justiça Abrasadora"] = {
25169,
461555,
},
["Time Stop Visual DND"] = {
25171,
},
["Merithra's Wake Visual DND"] = {
25172,
},
["Ataque Triplo"] = {
25175,
},
["Força de Ossirian"] = {
25176,
},
["Staghelm Shatters Hammer DND"] = {
25182,
},
["Super Cristal"] = {
25186,
},
["Evocar Cristal de Ossirian"] = {
25192,
},
["Desaparecimento do Cristal de Ossirian"] = {
25193,
},
["Desaparecimento dos Ajudantes"] = {
25194,
},
["Disparar Carabineiro de Silithus de Longo Alcance"] = {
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
["Fogos de Artifício"] = {
459153,
461477,
1234895,
1252026,
},
["Ordem de Ataque"] = {
25471,
25473,
},
["Efeito de Fogos de Artifício, Lacaio do Festival da Lua"] = {
25495,
},
["EliminarTudo"] = {
25565,
28471,
},
["Colisão Trovejante"] = {
474444,
},
["Idol of Neptulon DND"] = {
25600,
},
["Ódio para o Segundo"] = {
25604,
},
["Ferimento Mortal"] = {
25646,
28467,
1229005,
},
["Armadilha de Areia"] = {
25648,
26524,
},
["Copy of Tail Sweep"] = {
25653,
},
["Recipe: DIRGE TEST LEARN"] = {
25666,
},
["Dracônico Inferior"] = {
25674,
},
["Canção da Sereia"] = {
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
["Super Bola de Neve"] = {
25686,
25687,
},
["Bom Pro Cérebro"] = {
25690,
25691,
25701,
25703,
25887,
25889,
},
["Biscoito de maná enriquecido velho"] = {
25697,
},
["Evocar Enxameador Colme'Zora"] = {
25708,
},
["Teleporte do Enxameador Colme'Zara"] = {
25709,
25825,
25826,
25827,
25828,
},
["Iniciar Ciclo do Enxameador Colme'Zara"] = {
25711,
},
["Force Self – Bow"] = {
25716,
},
["Penetração de Feitiço"] = {
25717,
25718,
25766,
},
["Alimentar"] = {
25721,
},
["Efeito de Agro da Larva Colme'Zara"] = {
25724,
},
["Efeito de Medo da Larva Colme'Zara"] = {
25726,
},
["Água Negra"] = {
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
["Morte Sangrenta"] = {
25770,
},
["Dominação Mental"] = {
25772,
},
["Vontade do Ívio"] = {
25773,
},
["Summon Narain's Special Bag DND"] = {
25784,
},
["Summon Arcanite Buoy DND"] = {
25785,
},
["Evocar Prole Yauj"] = {
25789,
},
["Bolsa de Demônios de Shandivious"] = {
25791,
},
["Desaparecimento da Prole"] = {
25792,
},
["Bônus de Recompensa de Ahn'Qiraj (Corpo a corpo: 20)"] = {
25794,
},
["Bônus de Recompensa de Ahn'Qiraj (Corpo a corpo: 40)"] = {
25795,
},
["Bônus de Recompensa de Ahn'Qiraj (Corpo a corpo: 60)"] = {
25796,
},
["Bônus de Recompensa de Ahn'Qiraj (Lançador: 20)"] = {
25797,
},
["Bônus de Recompensa de Ahn'Qiraj (Lançador: 40)"] = {
25798,
},
["Bônus de Recompensa de Ahn'Qiraj (Lançador: 60)"] = {
25799,
},
["Bônus de Recompensa de Ahn'Qiraj (Gatilho: 20)"] = {
25800,
},
["Aura Frenética"] = {
25801,
},
["Bônus de Recompensa de Ahn'Qiraj (Gatilho: 40)"] = {
25802,
},
["Bônus de Recompensa de Ahn'Qiraj (Gatilho: 60)"] = {
25803,
},
["Conjurar Fenda Onírica"] = {
25813,
},
["Holofote"] = {
25824,
},
["Gatilho do Teleporte do Enxameador Colme'Zara"] = {
25830,
},
["Ciclo 1 do Enxameador Colme'Zara"] = {
25833,
},
["Ciclo 2 do Enxameador Colme'Zara"] = {
25834,
},
["Ciclo 3 do Enxameador Colme'Zara"] = {
25835,
},
["Cura em Massa"] = {
25839,
},
["Desaparecimento dos Enxameadores"] = {
25842,
},
["Criar Relatório do Batedor de Colme'Zora"] = {
25843,
},
["Enxame dos Enxameadores Colme'Zara"] = {
25844,
},
["Criar Relatório do Batedor de Colme'Ashi"] = {
25845,
},
["Eranikus Night Elf DND"] = {
25846,
},
["Criar Relatório do Batedor de Colme'Régia"] = {
25847,
},
["Test Enemy Crit Bonus - 10%"] = {
25848,
},
["Esvaziar Caneca Festiva"] = {
25850,
},
["Criar Caneca Festiva Cheia"] = {
25854,
25856,
},
["Call Scepter DND"] = {
25861,
},
["Copy of Summon Skeletal Servant"] = {
25862,
},
["Evocar Tanque de Batalha Qiraji Preto"] = {
25863,
26655,
31700,
},
["Will Drain Festive Mug"] = {
25864,
},
["Evocar Glóbulo de Viscidus"] = {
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
["Evocar Globos de Viscidus"] = {
25885,
},
["Encolhimento de Viscidus"] = {
25893,
27934,
},
["Crescimento de Viscidus"] = {
25897,
},
["Dano da Arma 04"] = {
25901,
},
["Teleporte de Viscidus"] = {
25904,
},
["Invis a Si Mesmo"] = {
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
["Fraqueza Gélida de Viscidus"] = {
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
["Gatilho da Explosão de Viscidus"] = {
25938,
},
["Obsessão"] = {
25947,
},
["Efeito de Pó de Rena"] = {
25952,
},
["Julgamento Aprimorado"] = {
25956,
},
["Penetração de Feitiço Aumentada 3"] = {
25975,
},
["Facção Prole de Nozdormu +1000"] = {
25992,
},
["Membrana de Viscidus"] = {
25994,
},
["Teste de Visual de Bola de Neve"] = {
25995,
},
["Visual de Bola de Neve Persistente"] = {
25996,
},
["Chamado do Guardião Veknis"] = {
25998,
},
["Investida do Javali"] = {
25999,
},
["Nuvem de Bola de Neve"] = {
26000,
},
["Reputação – Chefe do Templo de Ahn'Qiraj"] = {
26001,
},
["Gatilho do Suicídio de Viscidus"] = {
26003,
},
["Visco"] = {
26218,
},
["Resposta do Visco"] = {
26005,
},
["Girar 360"] = {
26009,
},
["Yeti Mecânico Pacato"] = {
26011,
26012,
},
["No campo de batalha"] = {
26014,
},
["Campo de batalha finalizado"] = {
26015,
},
["Busca de Justiça"] = {
26022,
},
["Viscidus Lerdo"] = {
26034,
},
["Celebrar os Bons Momentos!"] = {
26035,
},
["Viscidus Mais Lerdo"] = {
26036,
},
["Evocar Bonequinho de Neve"] = {
26045,
},
["Estourar Monturos de Terra"] = {
26057,
},
["Evocar Monturos de Ouroboros"] = {
26058,
},
["Evocar Escaravelhos de Ouroboros"] = {
26060,
},
["Evocar Ouroboros"] = {
26061,
26642,
},
["Lançar Nascimento"] = {
26062,
},
["Visual da Submersão de Ouroboro"] = {
26063,
},
["Escudo de Carapaça"] = {
26064,
26065,
},
["Alegria das Festas"] = {
1315217,
1315218,
},
["Definir Vida de Ouroboros"] = {
26075,
},
["Guardar Vida de Ouroboros"] = {
26076,
},
["Pisada Trovejante"] = {
26094,
26189,
26190,
1264456,
},
["Molde: Bolsa Principal de Tecido Vil"] = {
26091,
},
["Monturo de Terra Passivo"] = {
26092,
458390,
},
[" Bolsa de Tecido Vil"] = {
26095,
},
["Jandice Drops Journal DND"] = {
26096,
},
["Ruptura Terrena"] = {
26100,
26101,
26139,
412528,
},
["Varredura"] = {
26103,
},
["Gatilho de Submersão de Ouroboro"] = {
26104,
},
["Ofuscamento"] = {
26105,
},
["Bônus de Renascer do Gênese"] = {
26106,
},
["Símbolos da Vida Interminável com Bônus de Finalizador"] = {
26107,
},
["Bônus de Brado do Conquistador"] = {
26109,
},
["Bônus de Trovoada do Conquistador"] = {
26110,
},
["Equipamento de Batalha da Força Obstinada com Bônus de Interceptação"] = {
26111,
},
["Bônus de Evasão do Causamortis"] = {
26112,
},
["Bônus de Eviscerar do Causamortis"] = {
26113,
},
["Emblemas das Sombras Veladas com Bônus de Retalhar"] = {
26114,
},
["Machucão Dormindo"] = {
26115,
},
["Bônus de Imolação do Arauto da Peste"] = {
26116,
},
["Implementos dos Nomes Proibidos com Bônus de Ajudante"] = {
26118,
},
["Copy of Increase Nature Dam 50"] = {
26120,
},
["Bônus de Cura Encadeada da Tempestária"] = {
26122,
},
["Dádiva da Tempestade Iminente com Bônus de Cadeia de Raios"] = {
26123,
},
["Reputação com a Horda"] = {
26125,
},
["Reputação com a Aliança"] = {
26126,
},
["Bônus de Enigma de Nevasca"] = {
26127,
},
["Bônus de Enigma de Resistência"] = {
26128,
},
["Evocar Base do Verme da Areia"] = {
26133,
31768,
},
["Girar -360"] = {
26136,
},
["Gatilho de Rotação"] = {
26137,
},
["Evocar Ganchotáculo"] = {
26140,
1215739,
},
["Evocar Tentóculo"] = {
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
["Evocar Tentóculos"] = {
26152,
26769,
370187,
370188,
370189,
371047,
},
["Aumentar Cura 90"] = {
26154,
},
["Carapaça de C'Thun"] = {
26156,
},
["Voltímato de Inverno PX-238"] = {
26157,
26272,
26273,
26274,
},
["Reputação em Gnomeregan"] = {
26159,
},
["Reputação em Altaforja"] = {
26160,
},
["Reputação em Ventobravo"] = {
26161,
},
["Reputação em Orgrimmar"] = {
26162,
},
["Reputação com Lançanegra"] = {
26163,
},
["Reputação na Cidade Baixa"] = {
26164,
},
["Reputação no Penhasco do Trovão"] = {
26165,
},
["Pancada Colossal"] = {
26167,
},
["Bônus de Cura do Oráculo"] = {
26169,
},
["Duração de Renovação Aumentada"] = {
26171,
},
["Palavra Sombria de Sabedoria Infinita: Bônus de Dor"] = {
26172,
},
["Bônus de Tiro Arcano do Atirador"] = {
26173,
},
["Bônus de Tiro Rápido do Atirador"] = {
26174,
},
["Penetração de Feitiço Aumentada 10"] = {
26175,
},
["Bônus de Ajudante de Caminho Oculto"] = {
26176,
},
["Escavar"] = {
26182,
26183,
},
["Teleportar Ganchotáculo Gigante"] = {
26191,
371286,
},
["Disfarce de Umbromestre Gandling de Natal"] = {
26199,
},
["Umbromestre Gandling de Natal"] = {
26200,
},
["Spell Penetration 150 Fire Resist"] = {
26203,
},
["Spell Penetration 150 Frost Resist"] = {
26204,
},
["Gatilho de Teleportar Ganchotáculo Gigante"] = {
26205,
},
["Criar Visco"] = {
26206,
},
["Criar Azevinho Fresco"] = {
26207,
},
["Mestre de Canhões Gualter de Natal"] = {
26209,
},
["Príncipe Tortheldrin de Natal"] = {
26210,
},
["Imperador Dagran Thaurissan de Natal"] = {
26212,
},
["Evocar Ganchotáculo Gigante"] = {
26213,
26216,
26217,
},
["Chefe Guerreiro Laceral Mão Negra de Natal"] = {
26214,
},
["Senhor da Guerra Voone de Natal"] = {
26215,
},
["Sair do Estômago"] = {
26221,
26224,
26230,
},
["Superinvisibilidade"] = {
26222,
},
["Aumentar Cura 121"] = {
26228,
},
["Goraluk Rachadastra de Natal"] = {
26231,
},
["Transformar C'Thun -> Fase 2"] = {
26232,
},
["Visual de Submersão"] = {
26234,
28819,
},
["Cthun Vulnerável"] = {
26235,
},
["Evocar Tentáculos de Boca"] = {
26236,
26237,
},
["Folião de Inverno – Humano"] = {
26239,
},
["Foliona de Inverno – Humana"] = {
26240,
},
["Folião de Inverno – Anão"] = {
26241,
},
["Foliona de Inverno – Anã"] = {
26242,
},
["Foliona de Inverno – Goblina"] = {
26243,
},
["Folião de Inverno – Goblin"] = {
26244,
},
["Foliona de Inverno – Elfa Noturna"] = {
26245,
},
["Folião de Inverno – Elfo Noturno"] = {
26246,
},
["Foliona de Inverno – Orquisa"] = {
26247,
},
["Folião de Inverno – Orc"] = {
26248,
},
["Foliona de Inverno – Taurena"] = {
26249,
},
["Folião de Inverno – Tauren"] = {
26250,
},
["Foliona de Inverno – Trolesa"] = {
26251,
},
["Folião de Inverno – Troll"] = {
26252,
},
["Foliona de Inverno – Morta-viva"] = {
26253,
},
["Folião de Inverno – Morto-vivo"] = {
26254,
},
["Verificar Reinicialização"] = {
26255,
26256,
26257,
},
["Desaparecimento"] = {
26264,
1257057,
},
["Autodesaparecimento"] = {
26268,
26270,
467762,
1231902,
1237638,
},
["Impacto do Solo Rochoso"] = {
26271,
},
["Voltímato de Inverno PX-238 ARMADILHA"] = {
26275,
},
["Atirar em Carabineiro Tauren"] = {
26282,
},
["Penetração de Feitiço Aumentada 5"] = {
26283,
},
["Gatilho de Evocar Ouroboros"] = {
26284,
},
["Gatilho de Teleportar Ouroboros"] = {
26285,
},
["Evocar Base Rochosa"] = {
26287,
},
["Foguete de Salva, AZUL – N"] = {
26300,
},
["Foguete de Salva, AZUL – B"] = {
26301,
},
["Foguete de Salva, AZUL – SE"] = {
26302,
},
["Foguete de Salva, AZUL – SO"] = {
26303,
},
["Foguete de Salva, VERMELHO – B"] = {
26305,
},
["Foguete de Salva, VERMELHO – N"] = {
26306,
},
["Foguete de Salva, VERMELHO – SE"] = {
26307,
},
["Foguete de Salva, VERMELHO – SO"] = {
26308,
},
["Foguete de Salva, VERDE – B"] = {
26309,
},
["Foguete de Salva, VERDE – N"] = {
26310,
},
["Foguete de Salva, VERDE – SE"] = {
26311,
},
["Foguete de Salva, VERDE – SO"] = {
26312,
},
["Foguete de Salva, ROXO – B"] = {
26313,
},
["Foguete de Salva, ROXO – N"] = {
26314,
},
["Foguete de Salva, ROXO – SE"] = {
26315,
},
["Foguete de Salva, ROXO – SO"] = {
26316,
},
["Foguete de Salva, BRANCO – B"] = {
26317,
},
["Foguete de Salva, BRANCO – N"] = {
26318,
},
["Foguete de Salva, BRANCO – SE"] = {
26319,
},
["Foguete de Salva, BRANCO – SO"] = {
26320,
},
["Foguete de Salva, AMARELO – B"] = {
26321,
},
["Foguete de Salva, AMARELO – N"] = {
26322,
},
["Foguete de Salva, AMARELO – SE"] = {
26323,
},
["Foguete de Salva, AMARELO – SO"] = {
26324,
},
["Evocar Tentáculo de Boca"] = {
26332,
1216141,
},
["Raiva de Saurfang"] = {
26339,
26341,
},
["Desaparecimento do Kaldorei de Elite"] = {
26340,
},
["Evento Rajaxx – Bônus de Facção Cenariana"] = {
26342,
26523,
},
["Foguete, AZUL"] = {
26344,
},
["Foguete, VERDE"] = {
26345,
},
["Foguete, ROXO"] = {
26346,
},
["Foguete, VERMELHO"] = {
26347,
},
["Foguete, BRANCO"] = {
26348,
},
["Foguete, AMARELO"] = {
26349,
},
["Foguete, AZUL GRANDE"] = {
26351,
},
["Foguete, VERDE GRANDE"] = {
26352,
},
["Foguete, ROXO GRANDE"] = {
26353,
},
["Foguete, VERMELHO GRANDE"] = {
26354,
},
["Foguete, BRANCO GRANDE"] = {
26355,
},
["Foguete, AMARELO GRANDE"] = {
26356,
},
["Foguete de Salva, AZUL – C"] = {
26357,
},
["Foguete de Salva, VERDE – C"] = {
26358,
},
["Foguete de Salva, ROXO – C"] = {
26359,
},
["Foguete de Salva, VERMELHO – C"] = {
26360,
},
["Foguete de Salva, BRANCO – C"] = {
26361,
},
["Foguete de Salva, AMARELO – C"] = {
26362,
},
["EliminarTudoo"] = {
26368,
},
["Vela de Eluna"] = {
26622,
26623,
26624,
26625,
26636,
26649,
},
["Criar Convite do Festival da Lua"] = {
26375,
},
["Combo PROC Test"] = {
26376,
},
["Meu Pequeno PROC"] = {
26377,
},
["Guincho Perfurante"] = {
26379,
},
["Precursor Elfo Noturno"] = {
26383,
},
["Comerciante Elfo Noturno do Festival da Lua"] = {
26384,
},
["Copy of Hallow's End Candy"] = {
26387,
},
["Luar de Omen"] = {
26392,
},
["Bênção de Eluna"] = {
26393,
},
["Bênção de Eluna (crédito de missão)"] = {
26394,
},
["Estado de Base de Evocar Portal"] = {
26396,
371119,
371121,
1214686,
},
["Evocar Ganchotáculos"] = {
26397,
26398,
},
["Desaparecimento dos Tentáculos"] = {
26399,
},
["Desaparecimento do Portal de Tentáculo"] = {
26404,
},
["Aumentar Dano de Fogo 57"] = {
26405,
},
["Desaparecimento dos Marimbondos Colme'Zara"] = {
26447,
},
["Aumentar Cura 143"] = {
26461,
},
["Sorte do Festival!"] = {
26462,
},
["Escudo Mercurial"] = {
26464,
26465,
29286,
1213210,
1213211,
1213221,
},
["Evocar Boneco de Neve"] = {
26468,
},
["Erro do Xerez do Festival da Lua"] = {
26471,
},
["Estado de Base de Evocar Portal Gigante"] = {
26477,
371123,
},
["Percepção do Qiraji"] = {
26481,
},
["Foguete de Salva, AZUL GRANDE – B"] = {
26483,
},
["Foguete de Salva, AZUL GRANDE – N"] = {
26484,
},
["Foguete de Salva, AZUL GRANDE – SE"] = {
26485,
},
["Foguete de Salva, AZUL GRANDE – SO"] = {
26486,
},
["Foguete de Salva, AZUL GRANDE – C"] = {
26487,
},
["Entrando no campo de batalha"] = {
26489,
},
["Foguete de Salva, VERDE GRANDE – B"] = {
26491,
},
["Foguete de Salva, VERDE GRANDE – N"] = {
26492,
},
["Foguete de Salva, VERDE GRANDE – SE"] = {
26493,
},
["Foguete de Salva, VERDE GRANDE – SO"] = {
26494,
},
["Foguete de Salva, VERDE GRANDE – C"] = {
26495,
},
["Foguete de Salva, ROXO GRANDE – B"] = {
26496,
},
["Foguete de Salva, ROXO GRANDE – N"] = {
26497,
},
["Foguete de Salva, ROXO GRANDE – SE"] = {
26498,
},
["Foguete de Salva, ROXO GRANDE – SO"] = {
26499,
},
["Foguete de Salva, ROXO GRANDE – C"] = {
26500,
},
["Foguete de Salva, VERMELHO GRANDE – B"] = {
26501,
},
["Foguete de Salva, VERMELHO GRANDE – N"] = {
26502,
},
["Foguete de Salva, VERMELHO GRANDE – SE"] = {
26503,
},
["Foguete de Salva, VERMELHO GRANDE – SO"] = {
26504,
},
["Foguete de Salva, VERMELHO GRANDE – C"] = {
26505,
},
["Foguete de Salva, BRANCO GRANDE – B"] = {
26506,
},
["Foguete de Salva, BRANCO GRANDE – N"] = {
26507,
},
["Foguete de Salva, BRANCO GRANDE – SE"] = {
26508,
},
["Foguete de Salva, BRANCO GRANDE – SO"] = {
26509,
},
["Foguete de Salva, BRANCO GRANDE – C"] = {
26510,
},
["Foguete de Salva, AMARELO GRANDE – B"] = {
26511,
},
["Foguete de Salva, AMARELO GRANDE – N"] = {
26512,
},
["Foguete de Salva, AMARELO GRANDE – SE"] = {
26513,
},
["Foguete de Salva, AMARELO GRANDE – SO"] = {
26514,
},
["Foguete de Salva, AMARELO GRANDE – C"] = {
26515,
},
["Emissário Elfo Noturno do Festival da Lua"] = {
26520,
},
["Sorte Lunar"] = {
26522,
},
["Evocar Rena"] = {
26528,
26530,
},
["Copy of Summon Snowman"] = {
26531,
},
["Evocar Ajudante"] = {
26533,
26534,
26536,
26537,
},
["Evocar Larva Colme'Zora"] = {
26538,
26539,
},
["Presságio, Dano Auto-infligido"] = {
26544,
},
["Anular"] = {
26787,
},
["Gatilho de Evocar Viscidus"] = {
26564,
},
["Morte do Profeta Skeram"] = {
26570,
},
["Desaparecimento dos Visgos Tóxicos"] = {
26585,
},
["Cancelar Satisfação Verdadeira"] = {
26589,
},
["Teleportar Imagem"] = {
26591,
},
["Desaparecimento da Base"] = {
26594,
},
["Efeito de Imunidade: Provocar & Ataque-me"] = {
26602,
},
["Inicializar Gêmeo"] = {
26603,
},
["Invisibilidade de Alucinação"] = {
26604,
},
["Desaparecimento dos Glóbulos"] = {
26608,
},
["Golpe Desequilibrante"] = {
26613,
462584,
},
["Evocar Monturo de Ouroboros"] = {
26617,
},
["Desaparecimento dos Vermes"] = {
26618,
},
["Evocar Escaravelhos de Ouroboros Periódico"] = {
26619,
},
["Área de Exaurir Mana"] = {
26626,
},
["Suicídio Gêmeo"] = {
26628,
},
["Aparecimento das Pupas Vekniss"] = {
26630,
26631,
26632,
},
["Velocidade do Glóbulo"] = {
26633,
26634,
},
["Visual de Teleporte Gêmeo"] = {
26638,
},
["Reinicialização da Morte Instantânea"] = {
26644,
},
["Efeito do Gatilho do Ovo de Buru"] = {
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
["Ameaça"] = {
26658,
27674,
403828,
442226,
442233,
1219475,
1238678,
},
["Valentim"] = {
26663,
26923,
26924,
27547,
27548,
27549,
27550,
},
["O Poder da Amizade"] = {
26664,
},
["Receber Objeto de Afeição"] = {
26665,
},
["Escudo de Dano 2"] = {
26666,
},
["dano8"] = {
26667,
27254,
},
["Criar Coração Doce"] = {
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
["Get Gossip, Male"] = {
26684,
},
["Get Gossip, Female"] = {
26685,
},
["Aumentar Cura 110"] = {
26690,
},
["Aumentar Dano de Fogo 59"] = {
26694,
},
["Aumentar Dano de Fogo 60"] = {
26695,
},
["Aumentar Dano de Fogo 61"] = {
26696,
},
["Aumentar Dano de Fogo 63"] = {
26697,
},
["Aumentar Dano de Fogo 64"] = {
26698,
},
["Aumentar Dano de Fogo 66"] = {
26699,
},
["Aumentar Dano de Fogo 67"] = {
26700,
},
["Aumentar Dano de Fogo 69"] = {
26701,
},
["Aumentar Dano de Fogo 70"] = {
26702,
},
["Aumentar Dano de Fogo 72"] = {
26703,
},
["Aumentar Dano Arcano 56"] = {
26704,
},
["Aumentar Dano Arcano 57"] = {
26705,
},
["Aumentar Dano Arcano 59"] = {
26706,
},
["Aumentar Dano Arcano 60"] = {
26707,
},
["Aumentar Dano Arcano 61"] = {
26708,
},
["Aumentar Dano Arcano 63"] = {
26709,
},
["Aumentar Dano Arcano 64"] = {
26710,
},
["Aumentar Dano Arcano 66"] = {
26711,
},
["Aumentar Dano Arcano 67"] = {
26712,
},
["Aumentar Dano Arcano 69"] = {
26713,
},
["Aumentar Dano Arcano 70"] = {
26714,
},
["Aumentar Dano Arcano 72"] = {
26715,
},
["Aumentar Dano de Sombra 56"] = {
26728,
},
["Aumentar Dano de Sombra 57"] = {
26729,
},
["Aumentar Dano de Sombra 59"] = {
26730,
},
["Aumentar Dano de Sombra 60"] = {
26731,
},
["Aumentar Dano de Sombra 61"] = {
26732,
},
["Aumentar Dano de Sombra 63"] = {
26733,
},
["Aumentar Dano de Sombra 66"] = {
26734,
},
["Aumentar Dano de Sombra 67"] = {
26735,
},
["Aumentar Dano de Sombra 70"] = {
26736,
},
["Aumentar Dano de Sombra 72"] = {
26737,
},
["Evocar Tentóculos Gigantes"] = {
26766,
26767,
26768,
},
["Detectar Amor"] = {
26802,
},
["Aumentar Cura 187"] = {
26814,
},
["Gatilho de Evocar InCombat"] = {
26837,
},
["Desaparecimento do Gatilho inCombat"] = {
26838,
348250,
},
["Amoroso"] = {
26869,
},
["Amorous Timer, Standard Test"] = {
26870,
},
["Remover Amoroso"] = {
26879,
},
["Ódio para 75%"] = {
26886,
},
["Coração Partido"] = {
26898,
},
["Receber Recompensa E Objeto da Missão, Comum, Darnassus"] = {
26901,
},
["Cancelar Coração Partido, Criar Bracelete"] = {
26921,
},
["Criar Prêmio da BlizzCon (Euro)"] = {
26973,
},
["Criar Prêmio de Participação da Coreia"] = {
26974,
},
["Cancelar Peste Gradativa"] = {
27027,
},
["Sword Specialization (OLD)"] = {
27035,
},
["Vida de Ajudante Aumentada +3%"] = {
27039,
},
["Crítico de Ajudante Aumentado +2%"] = {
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
["Dano de Ajudante Aumentado +3%"] = {
27205,
468267,
},
["Armadura de Ajudante Aumentada +10%"] = {
27208,
},
["Receber Recompensa E Objeto da Missão, Guarda de Ventobravo"] = {
27242,
},
["Receber Recompensa E Objeto da Missão, Guarda de Altaforja"] = {
27244,
},
["Receber Recompensa E Objeto da Missão, Guarda de Darnassus"] = {
27245,
},
["Receber Recompensa E Objeto da Missão, Guarda da Cidade Baixa"] = {
27246,
},
["Receber Recompensa E Objeto da Missão, Guarda de Orgrimmar"] = {
27247,
},
["Receber Recompensa E Objeto da Missão, Guarda do Penhasco do Trovão"] = {
27248,
},
["Evocar Assassino Espectral"] = {
27249,
},
["dano9"] = {
27255,
},
["dano10"] = {
27258,
},
["dano11"] = {
27261,
},
["Sifão de Energia"] = {
27287,
27288,
27289,
},
["Evocar Cajado Mágico"] = {
27291,
},
["Determinação do Guerreiro"] = {
450589,
},
["Destilador Ectoplásmico"] = {
27420,
},
["Copy of Summon Party Bot"] = {
27429,
},
["Ira do Cruzado"] = {
27498,
},
["Receber Recompensa E Objeto da Missão, Comum, Altaforja"] = {
27503,
},
["Receber Objeto da Missão, Guarda de Darnassus"] = {
27504,
},
["Receber Recompensa E Objeto da Missão, Comum, Orgrimmar"] = {
27505,
},
["Receber Objeto da Missão, Guarda de Altaforja"] = {
27506,
},
["Receber Objeto da Missão, Guarda de Orgrimmar"] = {
27507,
},
["Receber Recompensa E Objeto da Missão, Comum, Ventobravo"] = {
27509,
},
["Receber Objeto da Missão, Guarda de Ventobravo"] = {
27510,
},
["Receber Recompensa E Objeto da Missão, Comum, Penhasco do Trovão"] = {
27511,
},
["Receber Recompensa E Objeto da Missão, Comum, Cidade Baixa"] = {
27512,
},
["Receber Objeto da Missão, Guarda do Penhasco do Trovão"] = {
27513,
},
["Receber Objeto da Missão, Guarda da Cidade Baixa"] = {
27515,
},
["Penetração de Feitiço Aumentada 2"] = {
27516,
},
["Receber Objeto da Missão, Comum, Darnassus"] = {
27519,
},
["Receber Objeto da Missão, Comum, Altaforja"] = {
27520,
},
["Copy of Aura of the Blue Dragon"] = {
27521,
},
["Receber Objeto da Missão, Comum, Orgrimmar"] = {
27523,
},
["Receber Objeto da Missão, Comum, Penhasco do Trovão"] = {
27524,
},
["Receber Objeto da Missão, Comum, Ventobravo"] = {
27525,
},
["Receber Objeto da Missão, Comum, Cidade Baixa"] = {
27529,
},
["Criar Reposição do Amuleto do Lorde Valthalak"] = {
27537,
},
[" Valentim"] = {
27541,
},
["Criar Reposição da Parte Superior do Amuleto do Lorde Valthalak"] = {
27542,
},
["Criar Reposição da Parte Esquerda do Amuleto do Lorde Valthalak"] = {
27544,
},
["Forma de Dragoleta"] = {
27546,
},
["Flecha de Cupido"] = {
27552,
},
["Criar Reposição do Braseiro de Sinalização de Isalien"] = {
27558,
},
["Criar Reposição do Braseiro de Sinalização de Mor Pata Cinza"] = {
27560,
},
["Criar Reposição do Braseiro de Sinalização de Kormok"] = {
27562,
},
["Criar Reposição do Braseiro de Sinalização de Jil & Soeiro"] = {
27563,
},
["Criar Reposição do Braseiro de Sinalização do Lorde Valthalak"] = {
27566,
},
["Efeito de Toalha de Piquenique"] = {
27568,
},
["Banho de Flores"] = {
27569,
},
["Enamorado"] = {
27572,
},
["Banquete de Piquenique"] = {
27573,
},
["Canal de Banquete de Piquenique"] = {
27575,
},
["Veneno da Memória de Dirk"] = {
27582,
},
["Dirk's Rememberin' Poison Effect DND"] = {
27583,
},
["Teleporte: AF/ST"] = {
27600,
27601,
},
["Fantasmas do Conjunto de Masmorras 2.0"] = {
27614,
},
["Largar Obsidiana"] = {
27627,
27628,
27629,
27630,
27631,
},
["Copy of Increase Reputation"] = {
27642,
},
["Evocar Espírito de Jil"] = {
27643,
},
["Evocar Espírito de Sothos"] = {
27644,
},
["Evocar Caixa da Vitória de Jil/Soeiro"] = {
27645,
},
["Efeito de Ritual de Toalha de Piquenique"] = {
27651,
},
["Love is in the Air Test"] = {
27654,
},
["Verificar fim, Namorado"] = {
27657,
},
["Feriado – Valentim, presente entregue"] = {
27663,
},
["Iniciar Técnica Secreta"] = {
27672,
},
["Técnica dos Cinco Dedos Gordos da Explosão do Coração"] = {
27673,
},
["Explosão do Coração"] = {
27676,
},
["Reavaliar Alvos"] = {
27678,
},
["Teleportar para Razelikh (GRUPO)"] = {
27686,
27694,
},
["Copy of Create Stormwind Sack of Homemade Bread"] = {
27705,
},
["Copy of Create Ironforge Case of Homebrew"] = {
27707,
},
["Molde: Bolsa de Runatrama Encantada"] = {
27727,
},
["Traje de Batalha de Tramaférrea"] = {
27733,
},
["O Amor Está no Ar"] = {
27741,
},
["Temporizador Amoroso, Padrão"] = {
27742,
},
["Aceleração Nitrosa"] = {
27746,
},
["Tanque a Vapor Passivo"] = {
27747,
},
["100 Pontos de Mana"] = {
27748,
},
["Inicializar Tanque"] = {
27749,
},
["Criar Destilador Ectoplásmico"] = {
27752,
},
["Criar Revelador Extradimensional de Fantasmas"] = {
27754,
},
["Criar Estandarte da Provocação"] = {
27755,
},
["Criar Estandarte Incompleto da Provocação"] = {
27756,
},
["Copy of War Stomp"] = {
27757,
},
["Gerador de Escudo"] = {
27759,
},
["Incunábulo"] = {
27762,
},
["Totem"] = {
27763,
},
["Fetiche"] = {
27764,
},
["Tonque Danificado"] = {
27771,
},
["Ysida Libertada – Reputação na Aurora Argêntea"] = {
27773,
},
["A Tempestade Furiosa"] = {
27774,
449935,
},
["Mana Súbito"] = {
27776,
},
["Recompensa da Natureza"] = {
27781,
},
["Carregar Armadura de Caçador"] = {
27785,
},
["Carregar Armadura de Ladino"] = {
27787,
},
["Alcance Sagrado"] = {
27789,
},
["Sam's Test Spell #2"] = {
27802,
},
["Recuperação Abençoada"] = {
27811,
},
["Impacto do Caos"] = {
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
["Marca Sombria"] = {
27825,
},
["Instruções: Lâmina do Sábio"] = {
27834,
},
["Agilidade +25"] = {
27836,
},
["Abraço Vampírico Aprimorado"] = {
27839,
},
["[PH] Cystal Bazooka"] = {
27849,
},
["[PH] Kill Summoner Buff"] = {
27852,
},
["Ultimato do Barão"] = {
27861,
27863,
27864,
27865,
},
["Batida do Vomita-bile"] = {
27862,
},
["Evocar Bichos da Necrópolis"] = {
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
["Evocar Aprendiz"] = {
27884,
28007,
},
["Perturbar Armadilha para Lacaio, pequena"] = {
27885,
},
["Perturbar Armadilha para Lacaio, Suporte"] = {
27886,
},
["Gerador de Lacaio, Pequeno"] = {
27887,
},
["Gerador de Lacaio, Suporte"] = {
27888,
},
["Aparecimento do Lodo Biliar"] = {
27889,
},
["A Ancorar 1"] = {
27892,
27928,
27935,
},
["A Ancorar 2"] = {
27893,
27929,
27936,
},
["Matar Evocador, que Evocará Chefão"] = {
27894,
},
["Criar Cadáver de Cristal"] = {
27895,
},
["Selecionar Pilha de Crânios Aleatória"] = {
27896,
27930,
27938,
},
["Proteção contra Feitiços"] = {
27900,
1215625,
},
["Ancorar aos Cadáveres"] = {
27915,
27931,
27937,
},
["Evocar Aprendiz Espectral"] = {
27921,
},
["Evocar Cavaleiro Espectral"] = {
27932,
},
["Espreitador Invis"] = {
27933,
},
["Evocar Rivendare Espectral"] = {
27939,
},
[""] = {
36562,
},
["Rota de Voo"] = {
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
["Ocultação Arcana"] = {
28006,
},
["Evocar Cavaleiro"] = {
28008,
28009,
},
["Evocar Cavaleiro Montado"] = {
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
["Teleportar para Esquerda"] = {
28025,
},
["Teleportar para Direita"] = {
28026,
},
["Cristal de Fulminação, Evocar Eliminador"] = {
28031,
},
["Cristal de Fulminação"] = {
28032,
},
["Agro total em campo de visão"] = {
28033,
},
["Odiar Todos no Campo de Visão"] = {
28034,
},
["Reiniciar Evento de Gothik"] = {
28035,
},
["Danificar Cristal"] = {
28041,
},
["Suportar Armadilha"] = {
28054,
},
["Cadáver de Cristal de Fulminação"] = {
28056,
348571,
},
["Suportar Canal"] = {
28078,
},
["Peito Ceifa-ossos"] = {
28081,
},
["Gatilho de Crédito de Morte de ARN"] = {
28082,
},
["Efeito de Crédito de Morte de ARN"] = {
28083,
},
["Quebrar Canal"] = {
28087,
},
["Braçadeira Ceifa-ossos"] = {
28088,
},
["Temporizador de Desaparecimento de Lacaio"] = {
28090,
},
["Desaparecimento, si próprio"] = {
28091,
},
["Evocar Controlador do Flagelo"] = {
28092,
},
["Temporizador do Controlador"] = {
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
["Tesla de Stalagg Passivo"] = {
28097,
},
["Efeito Tesla de Stalagg"] = {
28098,
},
["Peitoral Ceifa-ossos"] = {
28107,
},
["Tesla de Feugen Passivo"] = {
28109,
},
["Efeito de Tesla de Feugen"] = {
28110,
},
["Valor de Bloqueio 21"] = {
28112,
},
["Marca de Didier"] = {
28114,
28115,
},
["Desaparecimento do Cadáver de Jil"] = {
28116,
},
["Desaparecimento do Cadáver de Soeiro"] = {
28117,
},
["Armadura JxJ Crítico Aumentado 1"] = {
28118,
},
["Partículas Espirituais (Roxo)"] = {
28126,
},
["Filmagem"] = {
28129,
},
["Criar Escudo de Evocador"] = {
28132,
},
["Surto de Poder"] = {
28134,
415105,
415712,
440285,
468526,
},
["Inicialização de Feugen"] = {
28138,
},
["Stalagg Passivo"] = {
28139,
},
["Efeito de Portal: Karazhan"] = {
28147,
},
["Copy of Increase Healing 187"] = {
28150,
},
["Aumentar Cura 280"] = {
28151,
},
["Aumentar Cura 300"] = {
28152,
},
["Sacerdote Atiesh Dano/Cura"] = {
28155,
},
["Aparecimento de Tádius"] = {
28160,
},
["Injeção Mutante"] = {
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
["Remover Ultimato do Barão"] = {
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
["Efeito de Mutação"] = {
28190,
},
["Criar Armadilha para Lacaio: Carniçal/Esqueleto"] = {
28194,
},
["Criar Armadilha para Lacaio: Fantasma/Carniçal"] = {
28195,
},
["Criar Armadilha para Lacaio: Fantasma/Esqueleto"] = {
28196,
},
["Tipo de Acampamento: Fantasma/Esqueleto"] = {
28197,
},
["Tipo de Acampamento: Fantasma/Carniçal"] = {
28198,
},
["Tipo de Acampamento: Carniçal/Esqueleto"] = {
28199,
},
["Ascendência"] = {
28204,
},
["Escolher Tipo de Acampamento"] = {
28201,
},
["Encontrar Tipo de Acampamento"] = {
28203,
},
["Luvas Glaciais"] = {
1223764,
},
["Explosão Mutagênica"] = {
28206,
},
["Colete Glacial"] = {
1223760,
},
["Manto Glacial"] = {
1223762,
},
["Pulsos Glaciais"] = {
1223766,
},
["Evocar Petisco Zumbi"] = {
28216,
28217,
},
["Evocar Lodo de Precipitação Radioativa"] = {
28218,
},
["Túnica Polar"] = {
1223780,
},
["Luvas Polares"] = {
1223782,
},
["Braçadeiras Polares"] = {
1223784,
},
["Peitoral de Escama Gelada"] = {
1223774,
},
["Manoplas de Escama Gelada"] = {
28258,
1223776,
},
["Braçadeiras de Escama Gelada"] = {
1223778,
},
["AE Charm"] = {
28225,
},
["(DND) Summon Crystal Minion, finder"] = {
28227,
},
["Aparecimento de Lacaio"] = {
28234,
},
["Busca de Petisco Zumbi"] = {
28235,
28236,
28238,
28239,
28404,
},
["Imunidade a Poli/Medo/"] = {
28237,
},
["Peitoral da Perdição Gélida"] = {
28251,
1223787,
},
["Manoplas da Perdição Gélida"] = {
1223789,
},
["Braçadeiras da Perdição Gélida"] = {
1223791,
},
["Instruções: Peitoral da Perdição Gélida"] = {
28245,
},
["Kill Summoner, Summon Boss"] = {
28250,
},
[" Braçadeiras da Perdição Gélida"] = {
28252,
1223792,
},
[" Manoplas da Perdição Gélida"] = {
28253,
1223790,
},
[" Túnica Polar"] = {
28254,
1223781,
},
[" Luvas Polares"] = {
28255,
1223783,
},
[" Braçadeiras Polares"] = {
28256,
1223785,
},
[" Peitoral de Escama Gelada"] = {
28257,
1223775,
},
[" Braçadeiras de Escama Gelada"] = {
28259,
1223779,
},
[" Colete Glacial"] = {
28260,
1223761,
},
[" Luvas Glaciais"] = {
28261,
1223765,
},
[" Pulsos Glaciais"] = {
28262,
1223767,
},
[" Manto Glacial"] = {
28263,
1223763,
},
["Raio Trator"] = {
28266,
},
["Abrir Círculo"] = {
28278,
},
["Bombardeio de Visgo"] = {
28280,
},
["Comunicado, Acampamento-para-Relé"] = {
28281,
},
[" Polimorfia: Porco"] = {
28285,
},
["Create Handbook DND"] = {
28287,
},
["Segredos de Omarion"] = {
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
["Temporizador de Desaparecimento de Lacaio, Incomum"] = {
28292,
},
["Totem de Raio"] = {
28298,
},
["Preparação do Golpe Odioso"] = {
28307,
1325877,
},
["Golpe Odioso"] = {
28308,
460373,
460374,
1325876,
},
["Toque do Flamichoque"] = {
28314,
},
["Tent Prot (DND)"] = {
28316,
},
["Copy of Shoot"] = {
28317,
},
["Criar Marca Inferior da Aurora"] = {
28319,
},
["Criar Marca da Aurora"] = {
28320,
},
["Criar Marca Maior da Aurora"] = {
28321,
},
["Valor de Bloqueio 32"] = {
28325,
},
["Comunicado, Relé-para-Acampamento"] = {
28326,
},
["Copy of Block Value 24"] = {
28331,
},
["Base de Redemoinho"] = {
28333,
},
["Disparo Glorioso"] = {
28336,
},
["Puxão Magnético"] = {
28337,
28338,
28339,
},
["Criar Cristal"] = {
28344,
},
["Gatilho do Comunicado"] = {
28345,
},
["Temporizador do Comunicado, Acampamento"] = {
28346,
},
["Sifão Dimensional"] = {
28348,
},
["Desaparecimento, outro"] = {
28349,
},
["Comunicado, Acampamento-para-Relé, Morte"] = {
28351,
},
["Reaper of Souls DND"] = {
28355,
},
["Disparar Teslas"] = {
28359,
},
["Dano contra Guardas"] = {
28364,
},
["Comunicado, Relé-para-Proxy"] = {
28365,
},
["Comunicado, Proxy-para-Relé"] = {
28366,
},
["Comunicado, Proxy-para-Necrópolis"] = {
28367,
},
["Comunicado, Necrópolis-para-Proxies"] = {
28373,
},
["Fulminar Necrópolis"] = {
28386,
},
["Desaparecimento do Portal das Sombras"] = {
28392,
},
["Reputação – Angra do Butim +500"] = {
28393,
},
["Reputação – Catraca +500"] = {
28394,
},
["Temporizador do Comunicado, Necrópolis"] = {
28395,
},
["Reputação – Visteterna +500"] = {
28396,
},
["Reputação – Geringontzan +500"] = {
28397,
},
["NOVO Talento de Arcanismo"] = {
28402,
},
["Chamado da Crematória"] = {
348779,
},
["Gatilho de Evocar Tipo A"] = {
28415,
},
["Gatilho de Evocar Tipo B"] = {
28416,
},
["Gatilho de Evocar Tipo C"] = {
28417,
},
["Evocar Tipo A"] = {
28421,
},
["Evocar Tipo B"] = {
28422,
},
["Evocar Tipo C"] = {
28423,
},
["Evocar Cristal Necrótico Rachado"] = {
28424,
},
["Periódico de Evocar Tipo A (3 s)"] = {
28425,
},
["Periódico de Evocar Tipo B (30 s)"] = {
28426,
},
["Periódico de Evocar Tipo C (30 s)"] = {
28427,
},
["Efeito Secundário de Veneno Instantâneo"] = {
28429,
},
["Definir Velocidade"] = {
28432,
},
["Teia de Aranha"] = {
28434,
},
["Copy of Cleave"] = {
28437,
},
["Criar Quintessência Eterna"] = {
28439,
},
["Efeito Incendiário 000"] = {
28441,
},
["Efeito Incendiário 001"] = {
28442,
},
["Transformar Fantasma"] = {
28443,
},
["Efeito de Portal: Ala do Cavaleiro da Morte"] = {
28444,
},
["Gatilho de Atacar Todos"] = {
28446,
},
["Acampamento Recebe Comunicado"] = {
28449,
},
["Desaparecimento dos Grupos de Monstros"] = {
28452,
},
["Periódico de Evocar Tipo D"] = {
28453,
},
["Evocar Tipo D"] = {
28454,
},
["Gatilho de Evocar Tipo D"] = {
28455,
},
["Aura Gélida"] = {
28529,
},
["Transformar"] = {
1283295,
432039,
432467,
1304773,
},
["Aumento do Dano de Espiral da Morte"] = {
28541,
},
["Não Rastreável"] = {
28559,
1262574,
1326203,
},
["Resiliência Arcana"] = {
28574,
},
["Aguilhão Pontudo"] = {
28614,
},
["Salva de Aguilhões"] = {
28615,
},
["Invólucro de Teia"] = {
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
["Evocar Invólucro de Teia"] = {
28627,
},
["Eliminar Invólucro de Teia"] = {
28628,
28629,
},
["Visual de Submersão da Garra Pestilenta"] = {
28663,
},
["Penetração de Feitiço Aumentada 6"] = {
28680,
},
["Revivescência de Almas"] = {
28681,
},
["Salto"] = {
28683,
},
["Aumentar Cura 161"] = {
28686,
},
["Mograine Cometh DND"] = {
28688,
},
["Perdão"] = {
28697,
},
["Evocar Cristal Necrótico Fugaz"] = {
28699,
},
["Poder de Ataque 100"] = {
28735,
},
["Aumentar Cura 178"] = {
28736,
},
["Amnésia"] = {
28737,
},
["Andassonho"] = {
28743,
},
["Coração Pestilento"] = {
28746,
},
["Morte Instantânea de Si Mesmo"] = {
28748,
1245536,
},
["Verificar Lado Espectral"] = {
28749,
},
["Fúria da Crematória"] = {
28754,
},
["Aliado do Espreitador"] = {
28756,
28757,
28758,
},
["Não Está Lá"] = {
28761,
},
["Proteção Adaptativa"] = {
28764,
},
["Vulnerabilidade a Elemental"] = {
28771,
},
["Reflexão de Repugnaz"] = {
1220659,
},
["Ataque Lateral Espectral"] = {
28781,
},
["Autoatordoamento + Imune"] = {
28782,
},
["Evocar Coelhos da Fogueira do Solstício"] = {
28784,
},
["Nuvem de Gafanhotos"] = {
28785,
},
["Penetração de Feitiço Aumentada 7"] = {
28799,
},
["Epifania"] = {
28802,
},
["Superbônus da Fogueira"] = {
28803,
},
["Aumentar Cura 238"] = {
28805,
},
["Ameaça Reduzida"] = {
28808,
28811,
},
["Ímpeto Cranial"] = {
28812,
28813,
},
["Falha Revelada"] = {
28814,
28815,
},
["Energia Totêmica"] = {
28818,
},
["Poder Totêmico"] = {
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
["Marca da Blaumeux"] = {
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
["Chance de Acerto Aumentada"] = {
28842,
},
[" Chance de Acerto de Feitiço Aumentada"] = {
28843,
30441,
},
["Escapar da Morte"] = {
28845,
28846,
400023,
400024,
},
["Chamas Purificadoras"] = {
29126,
29135,
29136,
29138,
29139,
},
["Evocar Contador de Combustível da Fogueira do Solstício"] = {
28860,
},
["Feriado – Solstício, Remover Fogueira"] = {
28861,
},
["Área de Caos"] = {
431704,
},
["Evocar Escaravelho de Defunto (10)"] = {
28864,
28961,
},
["Consumição"] = {
28874,
1239255,
},
["Penetração de Feitiço Aumentada 4"] = {
28869,
},
["Matador de Mortos-vivos 60"] = {
28870,
},
["Fogo da Retidão"] = {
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
["Matador de Mortos-vivos 99"] = {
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
["Putrefação de Carne"] = {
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
["Visgo Pestilento (Preto)"] = {
28987,
},
["Visgo Pestilento (Azul)"] = {
28988,
},
["Visgo Pestilento (Verde)"] = {
28989,
},
["Visgo Pestilento (Vermelho)"] = {
28990,
},
["Atraso de Evocar Escaravelho de Defunto"] = {
28992,
28994,
},
["Alcance Elemental"] = {
28999,
},
["Maestria em Tempestades"] = {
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
["Olho da Tormenta"] = {
29062,
},
["Dano Aumentado 2"] = {
29068,
},
["Dano Contra Morto-vivo Aumentado"] = {
29069,
},
["Maestria em Armas"] = {
29082,
29084,
29086,
29087,
29088,
},
["Armadura Aumentada 200 Devotado"] = {
29089,
},
["Armadura Aumentada 200 Brumedo"] = {
29090,
},
["Armadura Aumentada 200 Magíster"] = {
29091,
},
["Armadura Aumentada 200 Bravura"] = {
29092,
},
["Armadura Aumentada 200 Forja de Luz"] = {
29093,
},
["Armadura Aumentada 200 Espreitador de Feras"] = {
29094,
},
["Armadura Aumentada 200 Elementos"] = {
29095,
},
["Armadura Aumentada 200 Arte Sombria"] = {
29096,
},
["Armadura Aumentada 200 Coração Selvagem"] = {
29097,
},
["Criar Chama de Darnassus"] = {
29099,
},
["Criar Chama de Ventobravo"] = {
29101,
},
["Criar Chama de Altaforja"] = {
29102,
},
["Aura de Anub'Rekhan"] = {
29103,
29104,
},
["Evocar Escaravelho de Defunto (5)"] = {
29105,
},
["Brado Interruptivo"] = {
29107,
},
["Matar Invólucro de Teia"] = {
29108,
},
["Evocar Montarias Enraivecidas"] = {
29110,
},
["Permafear"] = {
29111,
},
["Campeão da Aurora"] = {
29112,
29113,
1219521,
1219522,
},
["Coelhinhos de Fogueira de Solstício 2"] = {
29114,
},
["Desesperado"] = {
29125,
},
["Bônus do Mastro"] = {
29127,
},
["Criar Chama de Orgrimmar"] = {
29130,
},
["Criar Chama do Penhasco do Trovão"] = {
29132,
},
["Criar Chama da Cidade Baixa"] = {
29133,
},
["Visual da Forma de Pedra da Gárgula"] = {
29153,
},
["Create iCoke Giftbox Voucher"] = {
29156,
},
["Crítico Aumentado 2 Feitiços"] = {
29159,
},
["Corrente Forte"] = {
29171,
},
["Canal do Mastro da Fita"] = {
29172,
29531,
},
["Efeito do Ritual do Mastro da Fita"] = {
29173,
},
["Dança da Fita"] = {
29175,
},
["Teleport to Twin Emps Effect DND"] = {
29181,
},
["Teleportar para Imperadores Gêmeos"] = {
29182,
},
["Imunidade a Polimorfia"] = {
29183,
},
["Graça Natural"] = {
29187,
},
["Teleportar para Câmara Final"] = {
29188,
},
["Cura Graciosa"] = {
29189,
29191,
},
["Teleport to Final Chamber Effect DND"] = {
29190,
},
["Totens de Arma Aprimorados"] = {
29192,
29193,
},
["Caminho da Cura"] = {
29206,
},
["Copy of Vanish"] = {
29215,
},
["Bebida Fogosa do Festival"] = {
29220,
},
["Imunizar Todos"] = {
29230,
},
["Retorno do Teleporte"] = {
29231,
},
["Florescer Fúngico"] = {
29232,
1325556,
},
["Fera do Caminho Oculto"] = {
29233,
},
["Evocar Esporo"] = {
29234,
370364,
},
["Fortitude do Festival do Fogo"] = {
29235,
},
["Evocar Esqueletos"] = {
29237,
29252,
29261,
29265,
29270,
},
["Mercador de Solstício – Anã"] = {
29241,
},
["Mercador de Solstício – Orquisa"] = {
29242,
},
["Guardachamas do Festival – Troll"] = {
29243,
},
["Guardachamas do Festival – Taurena"] = {
29244,
},
["Guardachamas do Festival – Anão"] = {
29245,
},
["Guardachamas do Festival – Humana"] = {
29246,
},
["Sapphiron DND"] = {
29250,
},
["Copy of Summon Skeletons"] = {
29264,
},
["Fingir de Morto Permanente"] = {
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
["RecarregaTudo"] = {
29313,
},
["Evocar Assistentes"] = {
29316,
},
["Bofetada de Asa de Sapphiron"] = {
29327,
29328,
},
["Evocar Bofetada de Asa de Sapphiron"] = {
29329,
},
["Desaparecimento da Bofetada de Asa de Sapphiron"] = {
29330,
},
["Copy of Dark Desire"] = {
29331,
},
["Desaparecimento da Investida"] = {
29336,
},
["Fúria do Festival do Fogo"] = {
29338,
29846,
},
["Criar Prêmio de Participação da Coreia, Zergnídeo"] = {
29344,
},
["Controlador da Onda Pestilenta (Lento)"] = {
29351,
},
["Morte de Sapphiron"] = {
29357,
},
["Aumentar Cura 134"] = {
29369,
},
["Desaparecimento dos Guardas da Cripta"] = {
29379,
},
["Cospefogo"] = {
29389,
},
["Periódico de Evocar Tipo A (4 s)"] = {
29391,
},
["Periódico de Evocar Tipo A (2 s)"] = {
29392,
},
["Periódico de Evocar Tipo B (25 s)"] = {
29393,
},
["Periódico de Evocar Tipo B (20 s)"] = {
29394,
},
["Periódico de Evocar Tipo B (15 s)"] = {
29398,
},
["Periódico de Evocar Tipo C (40 s)"] = {
29399,
},
["Periódico de Evocar Tipo C (35 s)"] = {
29400,
},
["Periódico de Evocar Tipo C (20 s)"] = {
29401,
},
["Feriado – Aura de Bafo de Onça (PNJ)"] = {
29402,
},
["Periódico de Evocar Tipo A (1 s)"] = {
29409,
},
["Periódico de Evocar Tipo A (5 s)"] = {
29410,
},
["Periódico de Evocar Tipo B (10 s)"] = {
29411,
},
["Periódico de Evocar Tipo C (15 s)"] = {
29412,
},
["Recarga de Criatura (10 s)"] = {
29429,
},
["Recarga de Criatura (5 s)"] = {
29430,
},
["Evocar Prole de Maexxna"] = {
29434,
30076,
},
["Jogar Combustível na Fogueira (Ativar efeito de objeto)"] = {
29437,
},
["Absorção Mágica"] = {
29442,
},
["Poder do Flagelo"] = {
29468,
29482,
1220735,
1220743,
},
["Resiliência do Flagelo"] = {
29474,
},
["Fortitude do Flagelo"] = {
29481,
1220754,
},
["Agro do Rasga-carnes"] = {
29498,
},
["Gatilho de Teleporte"] = {
29499,
},
["Cancelar Aparecimento de Bocas"] = {
29500,
},
["Flecha Gélida"] = {
407813,
407821,
407822,
},
["Evocar Guarda da Cripta"] = {
29508,
},
["Gatilho de Atacar Todos (Somente Evocados)"] = {
29509,
},
["Efeito de Atacar Todos (Somente Evocados)"] = {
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
["Gatilho do Efeito Canal do Mastro da Fita"] = {
29532,
},
["Sillithus Flag Drop (DND)"] = {
29533,
},
["Traços de Silitista"] = {
29534,
1216566,
},
["Reinicialização do combate com o chefe 1"] = {
29536,
},
["Táticas de Defesa"] = {
29559,
29588,
29589,
},
["Jom Gabbar"] = {
29604,
1213367,
},
["Bala de Canhão Flamejante"] = {
29625,
},
["Disparo de Aguilhão"] = {
29634,
},
["Cápsula Flamejante"] = {
29635,
},
["Disparo Peçonhento"] = {
29636,
},
["Aguilhão do Guardião"] = {
29637,
},
["Test Ribbon Pole Channel"] = {
29705,
29726,
29727,
},
["Evocar Bicho do Mastro da Fita"] = {
29708,
},
["Test Ribbon Pole Channel Trigger"] = {
29710,
},
["Test RPole Periodic"] = {
29715,
},
["Captura da Bandeira de Silithus"] = {
29785,
},
["Raiva Concentrada"] = {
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
["Prot do Bloco de Gelo"] = {
29871,
},
["Ataque Lateral Implacável"] = {
29874,
},
["Verificar Lado Inexorável"] = {
29875,
},
["Sillithus Flag, Alliance, and speed limit (DND)"] = {
29894,
},
["Sillithus Flag, Horde, and speed limit (DND)"] = {
29895,
},
["Guardião da Coroa de Gelo Passivo"] = {
29897,
},
["Guardião da Coroa de Gelo"] = {
29898,
29899,
},
["Remover Todos os Grilhões"] = {
29910,
},
["Evocar Alvo de Verme"] = {
29937,
},
["Bleed Spice, Missile (DND)"] = {
29945,
},
["Chess Move (DND)"] = {
30012,
},
["Exaustão Mental Passivo"] = {
30025,
},
["Disparar Rota de Voo"] = {
30058,
30059,
},
["Carregar Proteção"] = {
30082,
},
["Desaparecimento das Evocações"] = {
30097,
30228,
},
["Mergulho Frenético"] = {
30112,
},
["Controlador da Onda Pestilenta (Rápido)"] = {
30114,
},
["Efeito 1 de Onda Pestilenta"] = {
30116,
},
["Efeito 2 de Onda Pestilenta"] = {
30117,
},
["Efeito 3 de Onda Pestilenta"] = {
30118,
},
["Efeito 4 de Onda Pestilenta"] = {
30119,
},
["Uivo Vigoroso"] = {
30121,
},
["Recarga de Criatura – 2(10 s)"] = {
30133,
},
["Desaparecimento dos Ajudantes do Chefe"] = {
30134,
},
["Criar Tabardo no. 1 da Upperdeck"] = {
30139,
},
["Devastação Elemental"] = {
30160,
30165,
},
["Copy of Rocket, PURPLE"] = {
30163,
},
["ToWoW – Bandeira JxJ de Silithus"] = {
30176,
},
["Criar Tabardo no. 2 da Upperdeck"] = {
30182,
},
["Criar Tabardo no. 3 da Upperdeck"] = {
30185,
},
["Criar Filhote de Tigre da Upperdeck"] = {
30186,
},
["Criar Filhote de Hipogrifo da Upperdeck"] = {
30188,
},
["Criar Berloque de Fogos de Artifício da Upperdeck"] = {
30189,
},
["Criar Disfarce de Berloque da Upperdeck"] = {
30192,
},
["Criar Tartaruga de Montaria da Upperdeck"] = {
30193,
},
["Teleportar-se"] = {
30211,
1292621,
},
["Bleed Spice, Create (DND)"] = {
30227,
},
["Onda Pestilenta"] = {
30243,
},
["Garra de Águia"] = {
30285,
},
["Sentidos Aguçados"] = {
30894,
},
["Chance de Acerto de Feitiço Aumentada"] = {
30440,
},
["Molho de Sangramento, Verificar"] = {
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
["Varredura do Verme"] = {
30732,
},
["Favor Cenariano"] = {
30754,
},
["aedm"] = {
30758,
},
["Poder de ataque 40 – Bravura"] = {
30770,
},
["Poder de ataque 40 – Arte Sombria"] = {
30771,
},
["Poder de ataque 40 – Espreitador de Feras"] = {
30772,
},
["Poder de ataque 40 – Forja de Luz"] = {
30775,
},
["Raiva Incontida"] = {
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
["Rapidez Mental"] = {
30812,
},
["Escudos Elementais"] = {
30861,
30862,
30863,
},
["Concentração Mental"] = {
30864,
30865,
30866,
},
["Bênção da Natureza"] = {
30867,
30868,
30869,
},
["Bênção da natureza"] = {
30870,
30871,
},
["Dano de Área Permanente 50k"] = {
30879,
},
["Tower Capture Test (DND)"] = {
30882,
},
["Mão Leve"] = {
30892,
},
["Mortalidade"] = {
30902,
},
["Aptidão com Arma"] = {
30919,
},
["Recompensa do Casquete Silitista"] = {
31247,
},
["Autoatordoamento – 1 segundo, sem visual"] = {
31248,
},
["Rapidez Mortal"] = {
31255,
},
["Partículas Espirituais (Vermelho, Grande)"] = {
31309,
},
["Fazer Jogador Evocar o Chefão"] = {
31313,
},
["Evocar Chefão"] = {
31315,
},
["Evocar Bônus de Chefão"] = {
31316,
},
["Explodir o Tempero"] = {
31362,
},
["Onda de Choque Picante"] = {
31363,
},
["Enraizar Qualquer Um para Sempre"] = {
31366,
},
["Impacto do Verme"] = {
31378,
},
["Ramo de Pontos de Honra, 1-60"] = {
31400,
},
["Pontos de Honra +25"] = {
31415,
},
["Pontos de Honra +41"] = {
31416,
},
["Pontos de Honra +69"] = {
31417,
},
["Pontos de Honra +114"] = {
31418,
},
["Pontos de Honra +189"] = {
31419,
},
["Pontos de Honra +199"] = {
31420,
},
["Copy of Mana Surge"] = {
31466,
},
["Evocar Alvo de Morteiro"] = {
31557,
},
["Disparar Morteiro de Verme da Areia"] = {
31562,
},
["Disparar Morteiro de Verme da Areia AGORA"] = {
31563,
},
["Limite de Velocidade 88km/h"] = {
31565,
},
["Andar no Éter"] = {
31599,
},
["Andar no Éter, Porto até Stratholme"] = {
31605,
},
["Evocar Pesadelo"] = {
31725,
},
["Evocar Visual de Montaria Sagrada"] = {
31726,
},
["Partículas Espirituais, Grandes"] = {
31748,
},
["Gatilho do Guarda Kishutt"] = {
31770,
},
["Bônus"] = {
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
["Aprendiz de Montaria"] = {
33388,
33389,
},
["Profissional de Montaria"] = {
33391,
33392,
},
["Aspecto da Víbora"] = {
415718,
},
["Demônio das Sombras"] = {
402843,
},
["Prece da Recomposição"] = {
41637,
402832,
},
["Aboborito"] = {
42596,
},
["Ocioso"] = {
43680,
219003,
},
["Inativo"] = {
43681,
219004,
},
["Você é um Zumbi!"] = {
43869,
},
["Você é um...! (Efeitos1)"] = {
43945,
},
["Mordida!"] = {
43948,
},
["Guinada!"] = {
43949,
55743,
},
["Vômito!"] = {
43950,
48318,
51230,
},
["Você Está Infectado!"] = {
43958,
1327082,
},
["Ignóbil!"] = {
43963,
},
["Infectar!"] = {
43974,
48953,
},
["Você é um...! (Efeitos2)"] = {
44305,
},
["Explosão Zumbi!"] = {
44426,
56528,
},
["Você Foi Reinfectado!"] = {
45320,
},
["Guiar Veículo Hardcoded"] = {
46598,
},
["Você é um...! (PNJ)"] = {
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
["Embalo de Fogo"] = {
48108,
401724,
},
["Localizar Zumbi"] = {
48199,
},
["Gerar Zumbi"] = {
50015,
56787,
},
["Purga da Retidão"] = {
50146,
},
["Curar Unidades Próximas"] = {
50817,
},
["ZP - Vômito! (Aura de Coelhinho)"] = {
51241,
},
["ZP - Vômito! (Coelhinho)"] = {
51242,
},
["A Arte da Guerra"] = {
53489,
415706,
426157,
},
["Infusão de Luz"] = {
426065,
426179,
437063,
437877,
},
["Você é um...! (Efeitos4)"] = {
54059,
},
["Você é um...! (Efeitos5)"] = {
54145,
},
["Você é um...! (Efeitos6)"] = {
54147,
},
["Você é um...! (Efeitos7)"] = {
54162,
},
["Ignóbil! Está No Verificador de Névoa"] = {
56543,
},
["Gemido Atrativo"] = {
56560,
},
["Atraído"] = {
56608,
},
["Ignóbil, Infectar."] = {
56781,
},
["Zumbi Curador Vomitado"] = {
57523,
},
["Guinada! Efeito de Imunidade"] = {
57526,
},
["Destroçar!"] = {
57596,
},
["Morte do Zumbi"] = {
61454,
},
["ZP - Efeito - Mecânicas de Dissipar (DND)"] = {
61473,
},
["Aprender Segunda Especialização de Talentos"] = {
63624,
},
["Ativar Especialização Secundária"] = {
63644,
},
["Ativar Especialização Primária"] = {
63645,
},
["Ira Totêmica"] = {
77746,
77747,
},
["Totem de Resistência Elemental"] = {
79429,
},
["Horda"] = {
81744,
},
["Aliança"] = {
81748,
1263809,
},
["Velocidade de Montaria Mod: Montaria Terrestre Padrão"] = {
86457,
},
["Velocidade de Montaria Mod: Montaria Terrestre Épica"] = {
86458,
},
["PvP Rules Enabled (HARDCODED)"] = {
134735,
},
["Evocar Montaria Favorita Aleatória"] = {
150544,
},
["Hologramificar"] = {
155059,
},
["Refeição"] = {
167152,
},
["Sentar no Colo"] = {
183260,
183261,
},
["General Trigger 4 to Self"] = {
240334,
},
["General Trigger 5 to Self"] = {
240338,
},
["Evocar Mascote Favorita Aleatória"] = {
243819,
},
["Submerso"] = {
258096,
},
["General Trigger 6 to Self"] = {
261490,
},
["Exaustão da BlizzCon"] = {
285224,
},
["Bandeira da Horda"] = {
301089,
},
["Bandeira da Aliança"] = {
301091,
},
["Bandeira Recém-derrubada"] = {
301100,
301101,
1255229,
},
["Ventos da Sabedoria"] = {
335924,
},
["Teleporte para Esperança da Luz"] = {
345918,
},
["Terra de Ninguém"] = {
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
["Pedir Ajuda"] = {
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
["Deslocador Dádiva do Tempo Supercarregado"] = {
349981,
},
["Previsão Sombria do Malaby"] = {
353694,
},
["A Aventura Aguarda"] = {
362859,
},
["Agitação Vulcânica"] = {
363731,
460060,
},
["Ira da Prolemadre"] = {
363757,
},
["Alma de Ferro"] = {
364001,
364265,
364268,
364282,
364487,
364765,
364766,
},
["Estouro de Experiência"] = {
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
["Desconhece a Derrota"] = {
364090,
},
["Sobrevivente do Senhor do Fogo"] = {
364095,
},
["Morto Incansável"] = {
364105,
364106,
364107,
364108,
},
["Espelhar Nome"] = {
364204,
1217376,
1217382,
},
["Bênção de Theradras"] = {
364207,
364208,
364212,
364214,
364216,
},
["Alma Maculada"] = {
364226,
364227,
364228,
},
["Sobrevivente da Chama Sombria"] = {
364339,
},
["Sobrevivente do Deus Antigo"] = {
364340,
},
["Sobrevivente do Maldito"] = {
364341,
},
["Marca da Chama Sombria"] = {
364455,
},
["Morreu no nível"] = {
364456,
},
["Teleport to Onyxia's Lair"] = {
364558,
},
["LADRÃO!"] = {
364658,
},
["Transparent"] = {
364709,
369371,
433805,
},
["Evocar Cão-magma"] = {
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
["Chamar Meteoro"] = {
1238788,
},
["Evocar Guardador Onyxiano"] = {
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
["Descarga Eletrostática"] = {
366643,
},
["[DNT] Tower Capture - Honor Cooldown (24 Hours)"] = {
366403,
},
["Poção Maior do Reparador"] = {
366567,
},
["Fervor do Esfolador de Almas"] = {
366586,
366587,
366588,
366590,
366591,
},
["Ensinar Evocar Íncubo"] = {
366815,
},
["Tocha Apagada"] = {
367058,
},
["Fogo"] = {
367060,
474570,
},
["Essência Rubi"] = {
367063,
},
["Essência Esmeralda"] = {
367064,
},
["Essência Lazúli"] = {
367065,
},
["Essência Obsidiana"] = {
367066,
},
["Essência Bronze"] = {
367067,
467005,
},
["Arremessar Tocha (aterrissar)"] = {
367068,
1294314,
},
["Criar Artefato"] = {
367069,
},
["Gelo"] = {
367071,
1306518,
},
["Essência Cromática"] = {
367179,
367187,
367955,
},
["Investida Tática"] = {
367369,
367383,
367418,
},
["Estrutura Defeituosa"] = {
368087,
368134,
},
["Esconderijo no Gelo"] = {
367671,
369533,
},
["Bomba Gélida"] = {
367681,
367700,
438725,
},
["Copiar Arma de Longo Alcance"] = {
367829,
367832,
},
["Disparo Corrompido"] = {
367883,
367889,
368288,
},
["Copiar Arma Corpo a Corpo"] = {
367921,
367922,
},
["Batida Corrompida"] = {
367927,
367928,
368129,
446372,
446373,
446376,
},
["Destruir Ovo Cromático Instável"] = {
367968,
},
["Ímpeto Tático"] = {
368007,
},
["Espiral Corrompida"] = {
368209,
368215,
},
["Ímpeto Sombrio"] = {
368226,
},
["Fúria Obsidiana"] = {
368371,
},
["Teleporte para o Covil Asa Negra"] = {
368418,
368420,
},
["Marca da Sombra"] = {
368515,
},
["Marca da Chama"] = {
368521,
},
["Seta Sagrada"] = {
368623,
368626,
},
["Escudo Cromático"] = {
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
["Ultrainvisibilidade"] = {
369378,
370091,
370092,
370093,
371054,
371060,
1248956,
},
["Graça de Nozdormu"] = {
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
["Toque da Loucura"] = {
369982,
},
["Visões da Loucura"] = {
370101,
},
["Clone Real"] = {
370146,
},
["Evocar Olho de C'Thun"] = {
370171,
370172,
370175,
},
["Evocar Tentáculos de Garra"] = {
370180,
370181,
370182,
371046,
},
["Evocar Tentáculos de Garra Gigantes"] = {
370190,
370191,
370192,
371048,
},
["Pedra Mortal Menor"] = {
370273,
},
["Conquistador Imortal"] = {
370287,
},
["Pedra Mortal Maior"] = {
370309,
},
["Dificuldade Extra - Respeitado (Verde)"] = {
370290,
},
["Dificuldade Extra - Honrado (Azul)"] = {
370293,
},
["Dificuldade Extra - Reverenciado (Roxo)"] = {
370294,
},
["Dificuldade Extra - Exaltado (Vermelho)"] = {
370295,
},
["Poderes da Pedra Mortal"] = {
370296,
},
["Aglomerado de Esporos Fúngicos"] = {
370406,
},
["Máscara da Morte"] = {
370427,
370431,
370434,
370435,
370863,
370864,
},
["Melecado"] = {
370439,
},
["Naxxramas"] = {
370444,
},
["Artefato Esqueletal"] = {
370490,
370544,
370548,
370550,
370552,
},
["Glifo da Loucura"] = {
370496,
},
["Glifo da Escuridão"] = {
370497,
},
["Glifo do Caos"] = {
370498,
370507,
},
["Ajudante"] = {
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
["Amolador Corrompido"] = {
370578,
370579,
},
["Evocar Corcel Descarnado"] = {
370637,
381598,
},
["Poste de Amarrar Esqueletal"] = {
370654,
},
["Conquistador"] = {
370759,
370785,
},
["Raios de Thaddius"] = {
370834,
},
["Evocar Aranha"] = {
370903,
},
["Espreitadora Pavorosa"] = {
370905,
},
["Evocar Essência de C'Thun"] = {
370909,
1239038,
1239077,
1239090,
},
["Evocar Tentáculos de Garra Ilusórios"] = {
371075,
371076,
371077,
371078,
},
["Evocar Tentóculos Ilusórios"] = {
371081,
371082,
371084,
371100,
},
["Evocar Tentáculos de Garra Gigantes Ilusórios"] = {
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
["Areia Movediça"] = {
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
["Mudança de Talentos"] = {
384255,
},
["Braçadeiras do Redirecionamento"] = {
398061,
},
["Saque Rápido"] = {
398196,
},
["Tempestade de Espadas"] = {
398198,
},
["Túnica da Arrogância"] = {
398199,
},
["Runogravura Menor de Desviar - Braçadeiras"] = {
398538,
},
["Runogravura"] = {
398603,
},
[" Entalhes em Runas"] = {
398604,
},
["Runecarving Test - Crippling Poison"] = {
398609,
},
["S03 - Runecarving Test - Sharpen Helm - Critical"] = {
399699,
},
["Habilidade de Runa de Torso"] = {
399954,
},
["Mistura Mortífera"] = {
399965,
399969,
433521,
},
["Habilidade de Runa de Pernas"] = {
399966,
},
["Habilidade de Runa de Mãos"] = {
399967,
},
["Envenenar"] = {
399968,
},
["Golpe Sombrio"] = {
399985,
400031,
},
["Lançar Shuriken"] = {
399986,
400032,
},
["No Meio da Testa"] = {
400009,
400033,
},
["Dança de Lâminas"] = {
400012,
400038,
457351,
1228331,
1228369,
1228370,
1228371,
},
["Só Um Arranhão"] = {
400014,
400039,
1217711,
},
["Adaptar à Situação"] = {
400015,
400016,
400040,
},
["Passo Furtivo"] = {
400029,
1271753,
400037,
406722,
406754,
1231386,
},
["Gravar Calça - Passo Furtivo"] = {
400104,
},
["Salva de Mísseis"] = {
400588,
401736,
},
["Salva Arcana"] = {
401719,
},
["Superaquecimento"] = {
400615,
401737,
436695,
436741,
},
["Lança de Gelo"] = {
401732,
},
["Dedos Glaciais"] = {
401741,
},
["Regeneração Rápida"] = {
1260270,
},
["Retroceder Tempo"] = {
401734,
},
["Gravar Calça - Runa do Picote"] = {
401488,
},
["Picote - Trocar Carta por Runa"] = {
401495,
},
["Seta de Fogofrio"] = {
401735,
},
["Chama Viva"] = {
401559,
401744,
446661,
},
["Traduzir Anotações de Feitiços"] = {
401683,
401684,
401699,
433780,
438938,
},
["Proteção Avançada"] = {
401726,
},
["Baú Enterrado nas Proximidades"] = {
401798,
416297,
417410,
418598,
421423,
},
["Cura Vinculada"] = {
402837,
},
["Palavra Sombria: Morte"] = {
402833,
},
["Dor Compartilhada"] = {
401969,
402838,
},
["Proteção Anímica"] = {
402000,
402834,
},
["Supressão de Dor"] = {
402839,
},
["Emboscada do Degolador"] = {
402069,
},
["Penitência"] = {
402844,
},
["Toque Vampírico"] = {
402841,
},
["Olho do Caos"] = {
402846,
},
["Homúnculos"] = {
402836,
},
["Gravar Calça - Demônio das Sombras"] = {
402861,
},
["Flagelação"] = {
402877,
403344,
},
["Golpe Furioso"] = {
402911,
425429,
},
["Regeneração Enfurecida"] = {
402913,
403359,
},
["Momento Exato"] = {
402922,
415744,
},
["Ímpeto da Vitória"] = {
402927,
403434,
},
["Victorious State (DND)"] = {
402974,
},
["Vitorioso"] = {
402975,
},
["Raiva Infinita"] = {
403218,
403349,
},
["Trovão Furioso"] = {
403219,
403356,
},
["Gancho de Açougue"] = {
403231,
403233,
403436,
445558,
466841,
1325975,
},
["Tiro Heroico"] = {
403332,
},
["Comprar Briga"] = {
403437,
},
["Gravar Calça - Brado de Comando"] = {
403446,
},
["Assombrar"] = {
403858,
},
["Drenagens Aprimoradas"] = {
403511,
},
["Seta do Caos"] = {
403630,
403860,
},
["Lago de Fogo"] = {
403666,
403872,
},
["Mestre Canalizador"] = {
403668,
403868,
},
["Metamorfose"] = {
403789,
403816,
403873,
1292419,
},
["Golpe Aqua"] = {
404000,
},
["Chuva Torrencial"] = {
1252030,
1269958,
},
["Pressão Subaquática"] = {
405092,
},
["Duelar com o Espadachim"] = {
405303,
436620,
},
["Elwynn - Espadachim Errante Derrotado"] = {
405322,
},
["Elwynn - Recompensa do Espadachim Errante"] = {
405325,
},
["Barreira de Gelo Maior"] = {
405663,
},
["Bolhas da Contracorrente"] = {
405695,
405717,
},
["Viktoria Mattos - Trocar Cabeça de Kobold por Fragmento de Runa"] = {
406112,
},
["Viktoria Mattos - Trocar Cabeça de Murloc por Fragmento de Runa"] = {
406113,
},
["Viktoria Mattos - Trocar Cabeça de Gnoll por Fragmento de Runa"] = {
406116,
},
["Muda de Lagosta Ambulante"] = {
406634,
},
["Lutar com Stuart"] = {
406662,
},
["Lívia Valforte - Dar Runa a Guerreiro"] = {
406731,
},
["Carapaça Aqua"] = {
406970,
406973,
414370,
},
["Bolha Instável"] = {
406992,
},
["Exposto"] = {
407025,
},
["Mastigada Tripla"] = {
407077,
407085,
448575,
448576,
},
["Triturar Armadura"] = {
407095,
},
["Aprender Runas"] = {
407102,
},
["Aprendiz Polimorfado - Entregar Anotações"] = {
407264,
},
["[DNT] Player is in Soboz Trigger"] = {
407610,
},
["Martelo do Íntegro"] = {
409922,
},
["Ato de Bravura"] = {
409911,
},
["Tempestade Divina"] = {
407778,
409924,
},
["Ira Vingativa"] = {
409934,
436430,
},
["Ira de Aku'mai"] = {
407791,
},
["Perfuração Tripla"] = {
407794,
430723,
},
["Modelo de Inspiração"] = {
409936,
},
["Rugido Selvagem"] = {
407988,
407989,
409819,
},
["Mordida Primeva"] = {
407995,
1238069,
1238070,
1238073,
},
["Aparição Elite das Profundezas Negras"] = {
408013,
},
["Aparecimento da Elite das Profundezas Negras"] = {
408014,
},
["Instintos de Sobrevivência"] = {
408024,
408025,
409809,
},
["Deimon Kane - Trocar Almas por Runas"] = {
408035,
},
["Crescimento Silvestre"] = {
409810,
},
["Brotar da Vida"] = {
409824,
},
["Nutrir"] = {
409830,
},
["Eclipse"] = {
409813,
1286115,
},
["Estado Onírico"] = {
408261,
409831,
437132,
},
["Fúria da Natureza"] = {
408307,
409826,
466435,
},
["Graça de Eluna"] = {
408309,
1272794,
1272804,
},
["Arma da Voragem"] = {
408505,
409946,
},
["Voragem Pronta!"] = {
408501,
},
["Açoite de Lava"] = {
409953,
},
["Escudo de Água"] = {
409941,
},
["Proficiência em Escudo"] = {
408524,
408525,
409943,
415596,
426980,
426981,
427069,
1227155,
},
["Caminho Telúrico"] = {
409955,
},
["Espírito do Alfa"] = {
409951,
},
["Atocaiar"] = {
408699,
408700,
415725,
},
["Treinamento de Bruxos - Identificar Artefato de Acólito"] = {
408752,
},
["Oferenda de Sangue"] = {
426640,
},
["Elwynn - Acólito Morto - Dar Pistas"] = {
408793,
},
["Gakin - Recompensa de Runa"] = {
408802,
},
["Inspirado"] = {
408828,
},
["Pedra Ritual Próxima"] = {
408889,
},
["Inspiração para Construir"] = {
408953,
},
["Aniquilação"] = {
409073,
409075,
},
["Dor e Sofrimento"] = {
413251,
415481,
},
["Tanque de Elite"] = {
409214,
409215,
},
["Leque de Facas"] = {
409239,
409240,
415457,
426570,
436608,
1231094,
},
["Força da Alma"] = {
409317,
415739,
415740,
},
["Conselho dos Ancestrais"] = {
409944,
},
["Domínio das Feras"] = {
409368,
409962,
},
["Comando para Matar"] = {
409379,
409396,
409418,
},
["Mestre Atirador Perito"] = {
409428,
409958,
},
["Tiro Quimérico"] = {
409976,
},
["Tiro Mortal"] = {
409593,
409974,
415720,
1218178,
1218240,
},
["Fúria de Tempesfúria"] = {
409832,
414799,
461254,
},
["Foco de Luz"] = {
409906,
},
["Inspiração (Julgamento)"] = {
409918,
},
["Luz Divina"] = {
409925,
458860,
},
["Proficiência em Auras"] = {
409932,
415756,
},
["Escudo do Vingador"] = {
409933,
},
["Mão do Sacrifício"] = {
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
["Tiro Firme"] = {
409957,
437123,
},
["Exterminador de Najas"] = {
409960,
458393,
},
["Evocar Espírito"] = {
409963,
},
["Lançador de Armadilhas"] = {
409968,
},
["Lobo Solitário"] = {
409979,
415370,
415372,
1310684,
},
["Forçar Lançamento Atrasado de Banir de Jogador"] = {
409988,
},
["Gravar Calça - Proficiência em Auras"] = {
410005,
},
["Gravar Luvas - Açoite de Lava"] = {
410104,
},
["Esmagar Crânio"] = {
410176,
414621,
415759,
},
["Lívia Valforte - Dar Runa a Paladino"] = {
410262,
},
["Aventureiro Ferido Purificado"] = {
410272,
},
["Aventureiro Ferido - Dar Runa ao Paladino"] = {
410275,
},
["Caçoar"] = {
410412,
1219355,
},
["Duelo até a Morte"] = {
410657,
},
["Banir Espírito"] = {
410659,
},
["Banimento Postergado"] = {
410662,
},
["Aida Gelhardt - Dar Anotação"] = {
410718,
},
["Lutar com Aida Gelhardt"] = {
410738,
},
["Aida Gelhardt - Dar Runas de Recompensa"] = {
410829,
},
["Área Santificada"] = {
410881,
},
["Meditação da Luz"] = {
410935,
417858,
},
["Meditação do Caos"] = {
410970,
},
["A Lei da Selva"] = {
411115,
411124,
415709,
},
["[DNT] Player is in Mokwa Trigger"] = {
411173,
},
["Rastrear Mokwa (Primeiro)"] = {
411249,
},
["Rastrear Mokwa (Segundo)"] = {
411263,
},
["Rastrear Mokwa (Terceiro)"] = {
411272,
},
["Substituir Levantar por Nadar"] = {
411583,
},
["Domar Cão-da-pradaria"] = {
411608,
},
["Runa de Trinchar - Dar Runa"] = {
411777,
},
["Revelar Caçador Ilegal"] = {
411961,
416825,
418767,
421058,
},
["Colisão de Sombras"] = {
412040,
426200,
426415,
426501,
},
["Tempestade Carmesim"] = {
412096,
436611,
},
["Pegar Suprimentos de Demolição"] = {
412278,
},
["Poder Mágico"] = {
415459,
},
["Pegar Pinhocone"] = {
412365,
},
["Regeneração em Massa"] = {
415467,
},
["Postura do Gladiador"] = {
412513,
415598,
},
["Seta de Gelo Mágico"] = {
415734,
},
["Corte de Enraizamento Antimedo"] = {
412570,
},
["Ferida Profunda"] = {
412609,
412613,
},
["Agonia Eterna"] = {
412689,
415604,
},
["Táticas Demoníacas"] = {
412727,
415605,
1243030,
},
["Conhecimento Demoníaco"] = {
412732,
412735,
415749,
1243120,
},
["Fogo e Enxofre"] = {
412751,
},
["Metamorfose: Investida Demoníaca"] = {
412783,
},
["Metamorfose: Uivo Demoníaco"] = {
412784,
},
["Interromper"] = {
458965,
459005,
459163,
461080,
},
["Investida Demoníaca"] = {
412788,
},
["Uivo Demoníaco"] = {
412789,
},
["Golpe Infernal"] = {
412790,
},
["Dança dos Perversos"] = {
412800,
415751,
},
["Serendipidade"] = {
413248,
415737,
},
["Calcinação Mental"] = {
415738,
},
["Máquina de Guerra"] = {
413301,
},
["Rebentação de Sangue"] = {
413380,
413399,
415743,
},
["Fúria Obcecada"] = {
413404,
415599,
430472,
},
["Postura do Gladiador Passiva"] = {
413476,
},
["Postura do Gladiador com Escudo Passiva"] = {
413479,
},
["Modo de Desgradalização"] = {
413548,
},
["Caminho de Arthas"] = {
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
["Dádiva da Mãe-terra"] = {
414673,
},
["Semente Viva"] = {
414677,
415761,
},
["Fogo Solar"] = {
414692,
414696,
414700,
},
["Chamas de Eluna"] = {
414719,
415762,
},
["Evocar Espírito da Natureza"] = {
414723,
},
["Totem Corrompido de Escudo de Raios"] = {
414782,
},
["Totem Corrompido de Fúria Derretida"] = {
414786,
},
["Em Harmonia"] = {
414824,
1285995,
1285996,
1285997,
},
["Raiva Ursina"] = {
414827,
},
["Lightning Strike From Sky VFX"] = {
414887,
},
["Fúria Derretida Corrompida"] = {
1238584,
},
["Investida Feral (Felino)"] = {
414924,
},
["Evocar Satirídea em Flor"] = {
414952,
},
["[DNT] Lunar Stone Stalker Aura"] = {
415013,
},
["[DNT] Lunar Stone Stalker Remove Aura"] = {
415018,
},
["Coletar Ícone Galvânico"] = {
415019,
},
["Evocar Baú de Pedra Lunar"] = {
415028,
},
["Protegido pela Luz"] = {
415059,
415755,
},
["Coerência"] = {
416081,
},
["Vateya Lenhocasco - Trocar Cabeça de Javatusco por Fragmento de Runa"] = {
415112,
},
["Vateya Lenhocasco - Trocar Cabeça de Harpia por Fragmento de Runa"] = {
415113,
},
["Destreza Mental"] = {
415713,
},
["Queimadura"] = {
415231,
415768,
},
["Chuva Curativa"] = {
415714,
},
["Ataque Flanqueante"] = {
415320,
415326,
415327,
425757,
},
["Especialista em Corpo a Corpo"] = {
415352,
415723,
},
["Fúria do Raptor"] = {
415358,
415362,
415822,
},
["Treinamento de Franco-atirador"] = {
415399,
415818,
453165,
},
["Mira do Franco-atirador"] = {
415401,
},
["Matança Veloz"] = {
415405,
415407,
415817,
},
["Largar o Dedo"] = {
415413,
415414,
415719,
468689,
},
["Reflexos Felinos"] = {
415428,
415717,
},
["Ajuste de Ajudante de Caçador"] = {
415429,
},
["Habilidade de Runa de Cintura"] = {
415449,
},
["Habilidade de Runa de Pés"] = {
415450,
},
["Patada Aprimorada"] = {
415452,
439510,
},
["Lobo Fantasma Maior"] = {
415813,
425341,
},
["Golpe da Mantícora"] = {
415816,
458436,
458479,
458481,
458482,
},
["Vahi Rachaosso - Trocar Cabeça de Centauro por Fragmento de Runa"] = {
415988,
},
["Gravar Cinto - Aspecto da Víbora"] = {
416084,
},
["Gravar Cinto - Tiro Mortal"] = {
416087,
},
["Ajuste de Elemental da Água"] = {
416116,
},
["Ajuste de Demônio das Sombras"] = {
416153,
},
["Ba'so - Trocar Carta por Runa"] = {
416186,
},
["Ajuste de Ajudante de Bruxo"] = {
416189,
},
["Tim's Test Flight Aura 2"] = {
416221,
},
["Tim's Test Flight Aura 1"] = {
416262,
},
["Emboscada do Baú de Orgrimmar"] = {
416278,
},
["[DNT] Player is in Raluk Trigger"] = {
416441,
},
["Rastrear Raluk (Terceiro)"] = {
416505,
},
["Rastrear Jorul (Segundo)"] = {
416553,
418486,
},
["Rastrear Raluk (Primeiro)"] = {
416768,
},
["Domar Áspide"] = {
416837,
},
["Rei da Selva"] = {
417046,
424762,
},
["Reação Natural"] = {
417051,
417053,
},
["Tormenta"] = {
417135,
},
["Eflorescência"] = {
417149,
431466,
},
["Surto Estelar"] = {
424715,
},
["Renovação"] = {
417159,
},
["Evocar Loa Serpente"] = {
417202,
},
["Delinear Mural de Ta'zo"] = {
417293,
},
["Meditação dos Loas"] = {
417316,
},
["Habilidade de Runa de Elmo"] = {
417345,
},
["Habilidade de Runa de Braçadeiras"] = {
417346,
},
["Habilidade de Runa de Manto"] = {
417347,
},
["Habilidade de Runa de Ombros"] = {
417348,
},
["Surra (Felino)"] = {
417437,
417448,
417450,
417453,
},
["Surra (Urso)"] = {
417440,
417441,
},
["Experiência de Quase Morte"] = {
417463,
},
["Jamie - Trocar Carta por Runa"] = {
417750,
},
["Visão de Brilhâmbar"] = {
417803,
},
["Dorac Covas - Trocar Cabeça de Gnoll por Fragmento de Runa"] = {
418017,
},
["Dorac Covas - Trocar Cabeça de Murloc por Fragmento de Runa"] = {
418018,
},
["Dorac Covas - Trocar Cabeça de Morcego por Fragmento de Runa"] = {
418019,
},
["Junni Varoaço - Trocar Coração por Fragmento de Runa"] = {
418138,
},
["Junni Varoaço - Trocar Cabeça por Fragmento de Runa"] = {
418139,
},
["Junni Varoaço - Trocar Pata por Fragmento de Runa"] = {
418140,
},
["Domar Coelho"] = {
418232,
},
["Alquimista Polimorfado - Entregar Anotações"] = {
418358,
},
["Meditação da Morte-viva"] = {
418459,
},
["Frio Sepulcral"] = {
418460,
418548,
},
["[DNT] Player is in Jorul Trigger"] = {
418481,
},
["Rastrear Jorul (Primeiro)"] = {
418483,
},
["Rastrear Jorul (Terceiro)"] = {
418487,
},
["Rasgo Profundo"] = {
418506,
425894,
},
["Sede de Sangue Primeva"] = {
418508,
437716,
},
["Anel de Moa'kin"] = {
418510,
},
["Raturno - Trocar Carta por Runa"] = {
418545,
},
["Tirisfal - Acólito Morto - Dar Pistas"] = {
418641,
},
["Correia de Orelhas"] = {
419126,
437799,
},
["Meditação de Eluna"] = {
419307,
},
["Bênção do Poço Lunar"] = {
419308,
},
["Verificador de Vitória no Duelo até a Morte"] = {
419427,
},
["Gerar Murloc"] = {
419649,
},
["Teleportar Jogadores"] = {
419652,
452185,
},
["Totem Corrompido"] = {
420355,
},
["Ninho de Mordelisca Vazio - Dar Runa"] = {
420484,
},
["Admissão na Aventura"] = {
420576,
},
["Dar Estandarte de Guerra da Horda"] = {
420657,
},
["Destruir Estandarte de Guerra da Aliança"] = {
420673,
},
["Armadilha de Estandarte de Guerra da Guardanorte"] = {
420687,
},
["Estátua de Gárgula Faminta - Dar Runa"] = {
420711,
},
["Delwynna - Trocar Cabeça de Coruja por Fragmento de Runa"] = {
420725,
},
["Delwynna - Trocar Cabeça de Tigre por Fragmento de Runa"] = {
420728,
},
["Delwynna - Trocar Cabeça de Aranha por Fragmento de Runa"] = {
420729,
},
["Altar de Espinhos"] = {
420744,
},
["Altar de Espinhos - Dar Runa"] = {
420749,
},
["Forma-de-sonho"] = {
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
["Miragem"] = {
1305356,
},
["Alvo de Teleporte Antitrapaça Épico de Caçador/Sacerdote"] = {
420855,
},
["Efeito de Teleporte Antitrapaça Épico de Caçador/Sacerdote"] = {
420862,
},
["Cópia Onírica"] = {
420868,
420872,
420873,
420990,
420993,
},
["Explosão de Barril de Pólvora"] = {
420901,
},
["Transformação em Pesadelo"] = {
421023,
},
["Aura do Enigma Sem Passos"] = {
421041,
},
["Caminho Sem Passos - Dar Runa"] = {
421096,
},
["[DNT] Player is in Wishing Well Trigger"] = {
421188,
},
["Altar Herético - Dar Runa"] = {
421242,
},
["[DNT] Player is in Mowgh Trigger"] = {
421289,
},
["Rastrear Mowgh (Terceiro)"] = {
421299,
},
["Rastrear Mowgh (Segundo)"] = {
421303,
},
["Rastrear Mowgh (Primeiro)"] = {
421304,
},
["Domar Cervo"] = {
421312,
},
["Ressuscitar Demônio"] = {
421338,
},
["Corda de Retorno"] = {
421352,
},
["Pancada no Crânio"] = {
421476,
},
["Libram of Blessings Spam Prevention Dummy"] = {
421513,
},
["Libram of Justice Stun Dummy"] = {
421545,
},
["Manguadonte Jovem - Dar Runa"] = {
421600,
},
["Young Threshadon - Give Rune Visual"] = {
421609,
},
["Tiscoral Jovem - Dar Runa"] = {
422268,
422269,
},
["Fazenda de Cerro Oeste"] = {
422350,
},
["Ídolo das Profundezas - Evocar Horror"] = {
422390,
},
["Toca de Coiote - Evocar Coiote"] = {
422487,
},
["Bênção do Sol"] = {
422498,
},
["De Volta ao Trabalho!"] = {
422549,
},
["Pausa de De Volta ao Trabalho"] = {
422563,
},
["Plano de Fuga"] = {
422598,
},
["Efeito Corpo a Corpo de Plano de Fuga"] = {
422600,
},
["Tentativa de Fuga"] = {
422609,
},
["Batedor Défias - Fuga - Marcado"] = {
422612,
},
["Batedor Défias - Fuga"] = {
422613,
},
["Covarde!"] = {
422978,
},
["Abertura"] = {
423088,
},
["Gerar Emissário"] = {
423144,
},
["[DNT] Teleport to Lorgus Jett in Blackfathom Deeps"] = {
423168,
},
["Poder da Lua"] = {
423191,
},
["Poder do Sonho Esmeralda"] = {
423192,
},
["Poder da Natureza"] = {
423194,
},
["Tim's Test Invis"] = {
423434,
},
["Tim's Test Invis Detection"] = {
423435,
},
["Estilhaçar Orbe"] = {
423561,
},
["Sleep - Dream Phase"] = {
423592,
},
["Domar Mantícora"] = {
423646,
},
["Conceder Varinha de Mantícora Extra"] = {
423785,
},
["Conceder Runa Extra"] = {
423786,
424137,
424631,
},
["Equipar Armadura Mata-dragões"] = {
423907,
},
["Impaciente"] = {
423953,
},
["Acúmulo"] = {
423954,
},
["Green Whelp Dummy Effect"] = {
424015,
},
["Queda de Alonso"] = {
424016,
},
["Segredos da Luz"] = {
424035,
},
["Segredos de Eluna"] = {
424036,
},
["Segredos dos Loas"] = {
424037,
},
["Segredos da Morte-viva"] = {
424041,
},
["Runa do Guerreiro"] = {
424160,
},
["Aura da Coruja Gêmea"] = {
424181,
424182,
},
["Ídolo Desequilibrado"] = {
424190,
},
["Recompensa da Coruja Gêmea"] = {
424191,
},
[" Segredos da Luz"] = {
424250,
},
[" Segredos de Eluna"] = {
424251,
},
[" Segredos dos Loas"] = {
424252,
},
[" Segredos da Morte-viva"] = {
424253,
},
["Espírito Oculto"] = {
424308,
},
["Olhos da Coruja"] = {
424310,
},
["Evocar Fogo-fátuo"] = {
424378,
},
["Evocar Feras Espirituais Corrompidas"] = {
424397,
},
["Convocar Caçador de Barbatana Atroz"] = {
424563,
},
["Dádiva do Fogo-fátuo"] = {
424570,
462344,
},
["Sem fôlego!"] = {
424574,
462238,
},
["T03 - Iniciar Missão de Ladino 25"] = {
424684,
},
["Gerar Portal"] = {
424732,
},
["Sair do Sonho"] = {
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
["Talho de Sabre"] = {
424785,
424979,
},
["Reciclar"] = {
458882,
},
["Adaga de Bloqueio"] = {
424919,
424982,
1289695,
1289849,
},
["Atacar das Sombras"] = {
424925,
424983,
},
[" Ensinar Bomba Viva"] = {
424941,
},
["Iniciar Missão do Negociante de Armas da Vila Catraca"] = {
424976,
},
["Perfídia"] = {
424980,
462707,
462708,
1241810,
},
["Faca Envenenada"] = {
425012,
425013,
425100,
},
["Evocar Protetor Cinzento"] = {
425016,
},
["[DNT] Shadowfang Solo Rogue Aura"] = {
425078,
},
["Mestre do Subterfúgio"] = {
425096,
425098,
425101,
},
["Veias Gélidas"] = {
425169,
},
["Surto Arcano"] = {
425168,
},
["T03 - Recompensa de Missão de Ladino 25"] = {
425151,
},
["Preservação Cronostática"] = {
425187,
},
["Fé Corrompida"] = {
425198,
425210,
},
["Peste do Caos"] = {
425211,
},
["Palavra de Poder: Barreira"] = {
425212,
},
["Renovação Potencializada"] = {
425266,
425302,
},
["Esperança Renovada"] = {
425280,
425303,
},
["Espírito do Redentor"] = {
425304,
},
["Dispersão"] = {
425294,
425307,
},
["[DNT] Player is in Statue Trigger"] = {
425301,
},
["Anéis da Floresta do Crepúsculo - Dar Runa"] = {
425321,
},
["Ataque Frenético"] = {
425412,
425442,
431046,
},
["Consumido pela Raiva"] = {
425418,
425440,
},
["Armipotente"] = {
425421,
425430,
},
["Golpe Rápido"] = {
425428,
429748,
429765,
},
["[DNT] Player is in Fishing Boat Trigger"] = {
425431,
},
["Devorador do Sonho"] = {
425460,
451438,
452745,
},
["Graça Demoníaca"] = {
425474,
},
["Pacto Demoníaco"] = {
425464,
425466,
425467,
425473,
},
["Égide"] = {
425589,
425615,
},
["Repreensão"] = {
425609,
425616,
},
["Solo Consagrado"] = {
425614,
458287,
1310905,
},
["Trinchar"] = {
425711,
425754,
433100,
},
["Golpes de Naja"] = {
425713,
425714,
425718,
425755,
},
["Espalhar de Serpente"] = {
425738,
425756,
},
["Despertar Ancestral"] = {
425879,
},
["Totem Chamariz"] = {
425881,
},
["Serra'kis Morto"] = {
425886,
},
["Desafio do Aventureiro"] = {
425892,
},
["Dar Charcomelo"] = {
426053,
},
["Dar Runa das Estrelas"] = {
426068,
},
["Armadura Onidifusora"] = {
426080,
459161,
459162,
},
["Tramaférrea Protetora Robusta"] = {
426084,
458902,
},
["Escudo de Descarga Eletrostática"] = {
426086,
},
["Idol of the Wild Spam Prevention Dummy"] = {
426090,
},
["Mecanismo Antiadulteração Auxiliar"] = {
426097,
},
["Função Ceifadora Central 9000"] = {
426101,
459166,
},
["Compartilhar Meditação"] = {
426117,
},
["Fanatismo"] = {
429250,
},
["Julgamentos Esclarecidos"] = {
426173,
},
["Proteção Maleável"] = {
426174,
458318,
},
["Usar Filactério"] = {
426182,
},
["Evocar Lich"] = {
426190,
},
["Teste de Elmo de Mergulhador"] = {
426192,
},
["Invocação"] = {
426243,
426442,
},
["Grimório de Sinergia"] = {
426301,
426444,
1226981,
},
["Sombra e Chama"] = {
426316,
426449,
},
[" Veias Gélidas"] = {
426366,
},
["Brado de Convocação"] = {
426490,
426492,
},
["Revistar Cadáver"] = {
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
["Gerar Armadura Onidifusora"] = {
426598,
},
["Gerar Tramaférrea Protetora Robusta"] = {
426599,
},
["Gerar Escudo de Descarga Eletrostática"] = {
426600,
},
["Gerar Mecanismo Antiadulteração Auxiliar"] = {
426601,
},
["Reinicialização"] = {
426604,
},
["[DNT] Near Bonfire"] = {
426611,
},
["Evocar Elemental Vinculado"] = {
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
["[DNT] Arcane Shard Trigger B"] = {
430182,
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
["Assombração do Espírito Uivante"] = {
426842,
},
["Forma Natural"] = {
426917,
},
["Forma Ígnea"] = {
426923,
},
["Alvoroço"] = {
426940,
427070,
},
["Apetite por Sangue"] = {
426953,
427067,
},
["Vigilância"] = {
426972,
426975,
427068,
463518,
},
["Espada e Escudo"] = {
426978,
426979,
427073,
},
["Suprimentos de Reposição"] = {
430377,
435921,
435932,
435933,
435937,
435939,
},
["Violência Gratuita"] = {
427065,
427074,
},
["Corrosão"] = {
427753,
},
["[DNT] Graveyard Bench Trigger A"] = {
427711,
},
["Pandemia"] = {
429283,
},
["Cortina de Fogo"] = {
427714,
431742,
},
["[DNT] Graveyard Bench Trigger B"] = {
427715,
},
["Agonia Instável"] = {
431748,
},
["Aura de Imolação"] = {
431757,
},
["Evocar Guarda Vil"] = {
431754,
},
["Interceptação Atordoante"] = {
427746,
},
["Poço Purificante"] = {
427752,
},
["Elemental da Corrosão Especular"] = {
427754,
427755,
},
["T03 - Iniciar Missão de Ladino 35"] = {
427780,
},
["T03 - Recompensa de Missão de Ladino 35"] = {
427781,
},
["Viajante Misterioso"] = {
427859,
},
["Raszel Ander"] = {
427860,
},
["Portal do Ritual das Trevas"] = {
428113,
},
["Espreitador do Ritual das Trevas"] = {
428172,
},
["Ritual das Trevas falhou"] = {
428279,
},
["Infiltração Sombria"] = {
428483,
},
["Elemental do Caos Especular"] = {
428484,
428485,
},
["Evocar Gotículas Corrosivas"] = {
428665,
},
["Instabilidade Elemental"] = {
429547,
},
["T.N.T."] = {
428717,
431610,
},
["Mordida Odiosa"] = {
428723,
428724,
},
["Fogo Concentrado"] = {
428726,
431600,
},
["Poça Corrosiva"] = {
428740,
},
["Congelamento Profundo"] = {
429303,
},
["Armadura Derretida"] = {
429307,
456403,
},
["Consumir Suprimentos Parciais"] = {
428796,
430407,
},
["Evocar Elemental da Purificação"] = {
428828,
},
["Deslocamento"] = {
428861,
428863,
1290782,
},
["Seta Incendiária"] = {
428872,
429310,
},
["Anomalia Temporal"] = {
429305,
},
["Graça da Luz"] = {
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
["Santuário Aprimorado"] = {
429133,
429245,
},
["Poder Purificador"] = {
429144,
429254,
},
["Martelo da Ira Aprimorado"] = {
429259,
},
["Impacto Corrosivo"] = {
429154,
429165,
429167,
429168,
},
["Mordida Corrosiva"] = {
429207,
},
["Drenar Corrupção"] = {
429237,
433006,
433008,
},
["Transição Fásica de Aku'mai"] = {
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
["Peitoral de Prata Cambiante"] = {
429348,
},
["Ensinar Armamentos do Caos"] = {
429349,
},
["Destroy The Box - After Phase"] = {
429350,
},
["Botas de Sedaracna Extraplanares"] = {
429351,
},
["Drenar Sombras"] = {
429352,
433009,
433010,
},
["Luvas de Couro Tocadas pelo Caos"] = {
429354,
},
["S03 - Flag Tracking Quest - Twilight Artisan 03"] = {
429355,
},
["Poça de Sombras"] = {
429387,
},
["Libram of Banishment Turn Undead  Dummy"] = {
429593,
},
["Explosivos de Demolição"] = {
429660,
429743,
},
["Bênção da Lança Partida"] = {
429671,
},
["Meditação da Bênção da Lança Partida"] = {
429701,
},
["Lunar Idol Moonfire Dummy"] = {
429723,
},
["Manoplas de Couro Tocadas pelo Caos"] = {
429869,
},
["Ungir Santuário"] = {
429898,
},
["Efeito de Ativação do Teleporte das Profundezas Negras"] = {
429958,
},
["Descansado"] = {
429959,
},
["Aura de Rastreamento de Descansado"] = {
429960,
},
["[DNT] Arcane Shard Trigger A"] = {
430134,
},
["Carga Arcana"] = {
430139,
},
["Estilhaços Arcanos - Dar Runa"] = {
430141,
},
["[DNT] Arcane Shard Trigger C"] = {
430185,
},
["Compreender idioma"] = {
430231,
},
["Decifrar Pergaminho"] = {
430236,
430419,
434744,
460923,
},
["Portal para Praia de Zoram"] = {
430373,
},
["Acerto de Arma +2"] = {
430391,
},
["Show de Variedades do WoW - Drenagem de Vida!"] = {
430491,
},
["Show de Variedades do WoW - Competição Saudável!"] = {
430492,
},
["Show de Variedades do WoW - Mal das Pernas!"] = {
430493,
},
["Show de Variedades do WoW - Explosão de Velocidade!"] = {
430494,
},
["Show de Variedades do WoW - Letargia!"] = {
430495,
},
["Show de Variedades do WoW - Ventos da Inspiração!"] = {
430496,
},
["Show de Variedades do WoW - Retorno a Vila d'Ouro!"] = {
430497,
},
["Show de Variedades do WoW - Retorno ao Monte Navalha!"] = {
430499,
},
["Show de Variedades do WoW - Pilequinho de Leve!"] = {
430501,
},
["Evocar Loa Morcego"] = {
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
["Pele de Árvore Aprimorada"] = {
431388,
431448,
},
["Glifo de Regeneração Frenética Aprimorada"] = {
431389,
431458,
},
["Ventos Tormentosos"] = {
431450,
},
["Arremesso de Leproso!"] = {
431457,
},
["Aventureiro Autossuficiente"] = {
431567,
},
["Égide Divina"] = {
431622,
431649,
},
["Aguilhão Mental"] = {
431662,
},
["Torrente de Luz"] = {
431664,
431666,
431668,
},
["Desespero"] = {
431675,
},
["Campeão Autossuficiente Incólume"] = {
431678,
},
["Pancada de Gnomeregan"] = {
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
["Feitiço de Ganho de Nível"] = {
431733,
},
["Evento do Sussurro"] = {
431781,
},
["Sem Equilíbrio"] = {
431839,
},
["Arremesso de Equipamento"] = {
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
["Ritual da Desolação"] = {
431990,
432155,
432216,
},
["Teste do Evento"] = {
431996,
},
["Iniciar Ritual da Desolação"] = {
432029,
},
["Mar Revolto"] = {
432042,
432233,
},
["Eco Ribombante"] = {
432056,
432235,
},
["A Garra!"] = {
432062,
432064,
432085,
432308,
435113,
440050,
440052,
440053,
},
["Sacrifício Ritual"] = {
432106,
},
["Dar Chave"] = {
432109,
},
["[DNT] Fight Illari"] = {
432115,
},
["Choque Estático"] = {
432134,
432237,
},
["Espanca-gente Automático"] = {
432137,
},
["Temor Estremecente"] = {
432222,
},
["Ataques Concentrados"] = {
432255,
432256,
432290,
},
["Vigor em Combate"] = {
432259,
432260,
432292,
},
["Honra Entre Ladrões"] = {
432264,
432268,
432294,
},
["Ir ao Ponto"] = {
432271,
432296,
},
["Vantagem Desleal"] = {
432273,
432274,
432300,
},
["Chacina"] = {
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
["Chuva Pesada"] = {
433248,
},
["Fúria Xamanística"] = {
433255,
},
["Vórtice de Areia"] = {
433273,
},
["Tempestade à Vista"] = {
433357,
433366,
},
["Pulso Magnético"] = {
433395,
},
["Fim da Tempestade"] = {
433616,
},
["Teleporte para a beira da Garganta do Quebravento"] = {
433653,
},
["Aversão"] = {
433672,
},
["[DNT] Give Water of Elune'ara"] = {
433699,
},
["Sangue para o Loa Sangrento"] = {
433804,
442107,
},
["Visual do Chapéu Festivo Verde"] = {
433819,
434409,
},
["Visual do Chapéu Festivo Vermelho"] = {
433834,
434416,
},
[" Poder Mágico"] = {
433862,
},
["Sacrifício de Sangue"] = {
433879,
},
["Alquimia Sangrenta"] = {
433887,
446676,
463555,
463557,
1215329,
},
["Imagem Espelhada"] = {
433912,
},
["Searing Infernal"] = {
434111,
},
["Silvério - Limpeza da Nota do Acólito"] = {
434163,
},
["Nuvem Irradiada"] = {
434166,
434942,
434947,
},
["Carregado"] = {
434356,
},
["Empunhar o Raio"] = {
434357,
434418,
},
["Evocar Gosma Irradiada"] = {
434373,
434374,
},
["Sobrecarregado"] = {
434361,
},
["Evocar Ogro Punho de Pedra"] = {
434369,
},
["Animar Elemental"] = {
434382,
},
["Ventilação das Chamas"] = {
434570,
},
["Intuição Ígnea"] = {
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
["Pesca Arcana"] = {
434753,
},
["Deslocamento Controlado"] = {
434755,
},
["Rota de Voo da Clareira da Lua"] = {
434856,
},
["[DNT] Amaryllis Give Rune A"] = {
434876,
},
["[DNT] Amaryllis Give Rune B"] = {
434877,
},
["Circuito Amplificado"] = {
434907,
},
["Evocar Sedutrix Ceeyna"] = {
434922,
},
["Desaparecer Rastreador"] = {
434924,
435890,
},
["Gerar Supertrogg"] = {
434949,
},
["[DNT] Hydrate Seed Pod"] = {
434995,
},
["Intuição Ígnea Desvanecente"] = {
435011,
},
["Efígie Bestial"] = {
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
["Meditação no Abismo"] = {
435117,
},
["[DNT] S03 - 40 - Druid - Destroy Water Globe"] = {
435139,
},
["Guarda do Inovador"] = {
435168,
},
["[DNT] S03 - 40 - Druid - Destroy Water Globe (Globe Only)"] = {
435187,
},
["Montagem da Oferenda"] = {
435213,
},
["Altar da Provação do Espírito do Vento"] = {
435256,
},
["Grúdio - Duto 01 - Perturbação"] = {
435349,
},
["Grúdio - Duto 02 - Perturbação"] = {
435350,
},
["Grúdio - Duto 03 - Perturbação"] = {
435351,
},
["Grúdio - Caverna A - Onda 1"] = {
435352,
},
["Grúdio - Caverna A - Onda 2"] = {
435353,
},
["Grúdio - Caverna A - Onda 3"] = {
435354,
},
["Grúdio - Caverna B - Onda 1"] = {
435355,
},
["Grúdio - Caverna B - Onda 2"] = {
435356,
},
["Grúdio - Caverna B - Onda 3"] = {
435357,
},
["Autotremor da Tela"] = {
435358,
},
["Massacre Mecânico 30"] = {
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
["Perigo!"] = {
435428,
435546,
435548,
},
["DNT SF Phase"] = {
446150,
},
["Ativar Dutos x1"] = {
435520,
},
["Ativar Dutos x2"] = {
435525,
},
["Ativar Dutos x3"] = {
435526,
},
["Perícia Armas de Punho Aumentada"] = {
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
["Aparecimento de Emboscador de Furnafunda"] = {
435832,
},
["Aparecimento de Pilhador de Furnafunda"] = {
435835,
},
["[DNT] Divine Prayer Bead III"] = {
435839,
},
["S03 - Tuning and Overrides Passive - Shaman"] = {
435884,
},
["Queimado Vivo"] = {
435892,
},
["Efeito Colateral de Gniodina"] = {
435893,
},
["Cocó cocoricó??"] = {
435896,
},
["Redemoinho pela Culatra"] = {
435897,
},
["Aceleração Giroscópica"] = {
435899,
},
["Re-talhação"] = {
435901,
},
["[DNT] Brother Atticus Give Rune"] = {
435955,
},
["Reduzir Vigor 05"] = {
435974,
},
["Dano de Feitiço do Conjunto Irradiado 11"] = {
435975,
},
["Poder de Ataque - Feral (+20)"] = {
435976,
},
["Hipercondutor Energizado"] = {
435977,
},
["Meditação Menor"] = {
435980,
},
["Bônus do Raio de Traztormenta"] = {
435983,
},
["Aperfeiçoamentos de Arma Altamente Melhorados [NÃO FUNCIONA]"] = {
435985,
},
["[DNT] Dormant Rune Dummy"] = {
436008,
},
["[DNT] Transform Dormant Rune"] = {
436011,
},
["Grúdio Fulo!"] = {
436027,
436037,
},
["Radiação?"] = {
436068,
},
["Fúria Trogg"] = {
436074,
436081,
},
["Lua Sangrenta"] = {
436097,
466677,
},
["Fuligem"] = {
436103,
},
["Troggemoto"] = {
436168,
},
["Mortalmente Ferido"] = {
436189,
1279970,
},
["Salvo!"] = {
436204,
},
["Quase Morte"] = {
436207,
442946,
1289931,
},
["Crítico Aumentado 1 - Todos"] = {
436239,
},
["Arremesso de Branqueador"] = {
436333,
},
["Proteção Zandalari"] = {
436351,
},
["Maestria em Duas Mãos"] = {
436364,
436365,
436367,
},
["Pacto Infernal"] = {
436374,
},
["Custo de Cura Encadeada Reduzido"] = {
436376,
},
["Talismã Sangue de Tigre"] = {
436378,
},
["Bênção do Loa Sangrento"] = {
446103,
},
["Prazer da Descoberta"] = {
436412,
},
["Prazer da Descoberta - Modificar Aura"] = {
436426,
},
["Prazer da Descoberta - Cancelar Aura"] = {
436427,
},
["Prazer da Descoberta - Reaplicar Aura"] = {
436428,
},
["Petisco do Rastro"] = {
1302113,
},
["Marechal-de-campo"] = {
436433,
},
["Senhor da Guerra"] = {
436434,
438062,
462256,
462257,
},
["Marechal"] = {
436435,
},
["General"] = {
436436,
},
["Comandante"] = {
436437,
},
["Tenente-general"] = {
436438,
},
["Tenente-comandante"] = {
436439,
},
["Cavaleiro"] = {
436441,
},
["Guarda Pétreo"] = {
436442,
},
["Alma de Stromgarde"] = {
1305189,
},
["Veterano da Terceira Guerra"] = {
436444,
},
["Teleporte para Wirdal Maragiro"] = {
436476,
},
["Cutelo de Casca Sanguínea"] = {
436481,
},
["Teleporte de Hibérnia"] = {
436483,
},
["Teleporte de Azshara"] = {
436484,
},
["Teleporte do Duque Hidráxis de Azshara"] = {
436485,
},
["Teleporte dos Dois Golias da Desolação"] = {
436486,
},
["Teleporte da Trompa da Desolação"] = {
436487,
},
["Teleporte da Tenda da Desolação"] = {
436488,
},
["Teleporte de Feralas"] = {
436489,
},
["Teleporte de Silithus"] = {
436490,
},
["Teleporte de Tanaris"] = {
436491,
},
["Teleporte do Sul de Tanaris"] = {
436492,
},
["Teleporte de Altaforja"] = {
436493,
},
["Teleporte de Theramore"] = {
436494,
},
["Teleporte do Monastério Escarlate"] = {
436495,
},
["Teleporte do Cogumelo"] = {
436496,
},
["Teleporte de Scolomântia"] = {
436497,
},
["Teleporte das Montanhas de Alterac"] = {
436498,
},
["Teleporte da Ponte Thandol"] = {
436499,
},
["Teleporte do Zepelim"] = {
436500,
},
["Teleporte de Grim Batol"] = {
436501,
},
["Teleporte dos Penhascos Panorâmicos"] = {
436502,
},
["Teleporte do Dique Lapidado"] = {
436503,
},
["Teleporte do Altar das Tempestades"] = {
436504,
},
["Teleporte da Montanha Rocha Negra"] = {
436505,
},
["Teleporte das Estepes Ardentes"] = {
436506,
},
["Teleporte da Garganta Abrasadora"] = {
436507,
},
["TEST DEVELOPER DEBUG SPELL"] = {
436508,
436513,
436514,
436515,
},
["Teleporte da Angra do Butim"] = {
436509,
},
["Teleporte do Sino da Angra do Butim"] = {
436510,
},
["Teleporte da Ilha da Purgação"] = {
436511,
},
["Teleporte da Aldeia Troll"] = {
436512,
},
["Jogar Assistente Leproso"] = {
436526,
},
["S03 - Flag Tracking Quest - Scooty Pre-Req"] = {
436529,
},
["[DNT] S03 - Gnomeregan Professions - Beam me up to Wirdal"] = {
436530,
},
["Teleporte para Feralas"] = {
436531,
},
["Arremessar e Desaparecer Gnomos Leprosos e Branqueador Próximos"] = {
436532,
},
["Protocolo de Defesa: Tchau"] = {
436534,
},
["Regresso de MJ"] = {
436536,
},
["Congelamento de MJ"] = {
436537,
},
["TEST DEVELOPER DEBUG SPELL hidden stun primer"] = {
436538,
},
["Criar Partícula de Escuridão"] = {
436562,
},
["Bacamarte"] = {
436564,
436610,
},
["Cocoricó!"] = {
436570,
436739,
},
["Espadachim Errante Derrotado"] = {
436622,
},
["Recompensa do Espadachim Errante"] = {
436623,
},
["Cópia de Lua Sangrenta"] = {
436641,
},
["Gongo Cascasseca"] = {
436655,
},
["Crítico de Ajudante Aumentado +1%"] = {
436689,
},
["Bicada"] = {
436691,
},
["Ovo Explosivo"] = {
436692,
436693,
},
["Já pra Dentro!"] = {
436770,
},
["Sopro de Fogo de Rebimboca"] = {
436816,
436818,
436819,
436820,
},
["Brasas de Escória"] = {
436821,
},
["Fiação Desgastada"] = {
436824,
436826,
},
["Salva de Trecos"] = {
436833,
436834,
440414,
},
["Proteção das Nozes"] = {
436835,
440028,
},
["Fortaleza de Trecos"] = {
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
["Rapidez Felina"] = {
436892,
436893,
},
["S03 - Tuning and Overrides Passive - Druid"] = {
436895,
453124,
},
["Área de Duelo - Efeito de Tela"] = {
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
["Lamento do Paladino"] = {
437002,
},
["Lamento do Mago"] = {
437146,
},
["Lamento do Guerreiro"] = {
437147,
},
["Lamento do Sacerdote"] = {
437148,
},
["Teleporte para a Baía Abrasadora"] = {
437280,
},
["Teleporte para Ventobravo"] = {
437281,
},
["Teleporte para Orgrimmar"] = {
437283,
},
["Fúria do Sonhador"] = {
437346,
},
["Engrenagens Cortantes"] = {
437388,
},
["Cara ou Coroa"] = {
437698,
437699,
},
["Enxame Carniceiro"] = {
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
["Pilares do Poder"] = {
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
["Terror Guinchante"] = {
437521,
437526,
1231841,
1231842,
},
["[DNT] Wendel Mathers Escape"] = {
437589,
},
["Esmagamento Demolidor"] = {
437597,
437598,
437605,
437617,
450098,
},
["Oprimir os Fracos"] = {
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
["Remover Proteção Zandalari"] = {
437646,
},
["[DNT ] Equip Kurzen Uniform"] = {
437666,
},
["Fúria do Loa Sangrento"] = {
437695,
440213,
},
["Motivação Sangrenta"] = {
437711,
},
["Escuridão Supressora"] = {
438170,
438185,
1231776,
1231779,
},
["Contusão."] = {
437751,
438567,
},
["Arremessar Mecanista Leproso"] = {
437766,
},
["Arremessar Defensor Leproso"] = {
437767,
},
["Líder do Ritual"] = {
437789,
437791,
},
["Esperança da Luz"] = {
437801,
437802,
1232177,
1232178,
1237045,
},
["[DNT] Captain Aransas Give Reward"] = {
437807,
},
["Frenesi Guinchante"] = {
437813,
1232180,
},
["Evocar Infernal"] = {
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
["Presença Infernal"] = {
437846,
437922,
1231898,
1232187,
},
["Evocar Bomba"] = {
437853,
438861,
438862,
438863,
},
["Infusão de Sombra"] = {
437881,
},
["Evocar Bomba Periódica"] = {
437888,
},
["Devorando..."] = {
437951,
1310161,
1310162,
1310163,
1310164,
1310165,
1312009,
1312010,
},
["Círculo da Dominação"] = {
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
["Redirecionar"] = {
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
["Mantícora"] = {
438219,
438220,
},
["Berloque JxJ"] = {
443630,
},
["Dançar"] = {
438279,
},
["[DNT] Kha'damu Zone Tracking Aura"] = {
438286,
},
["Presença Sombria"] = {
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
["Centelha da Inspiração"] = {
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
["Banquete Sangrento"] = {
438551,
},
["Arremesso de Sucata"] = {
438561,
},
["Veículo Danificado"] = {
438572,
},
["[DNT] Give Trinket"] = {
438669,
},
["Soco de Fogo de Rebimboca"] = {
438704,
},
["Surto da Fornalha"] = {
438713,
438714,
438715,
438716,
},
["Proc Passivo da Bombambulante (100%)"] = {
438857,
439338,
439540,
},
["Molde: Veste de Seda Carmesim"] = {
439084,
},
["Molde: Cinto de Seda Terrano"] = {
439090,
},
["Molde: Omoplatas de Seda Carmesim"] = {
439092,
},
["Molde: Botas do Encantador"] = {
439096,
},
["Molde: Máscara do Grande Vodu"] = {
439106,
},
["Molde: Veste do Grande Vodu"] = {
439109,
},
["Molde: Braçadeiras de Couro do Guardião"] = {
439111,
},
["Molde: Cinto do Guardião"] = {
439113,
},
["Molde: Luvas de Escama de Tartaruga"] = {
439119,
},
["Instruções: Manoplas de Escama Dourada"] = {
439121,
},
["Instruções: Botas de Escama Dourada"] = {
439123,
},
["Instruções: Corselete de Escama Dourada"] = {
439125,
},
["Instruções: Coifa de Escama Dourada"] = {
439127,
},
["Instruções: Espada Larga de Lunaço"] = {
439129,
},
["Instruções: Omoplatas de Escama Dourada"] = {
439131,
},
["Instruções: Perneiras de Escama Dourada"] = {
439133,
},
["Reputação - Facção Mercante"] = {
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
["Árvore da Vida"] = {
439733,
439745,
439766,
},
["[DNT] Jump to Ground"] = {
439885,
},
["Overdose de Radiação"] = {
439944,
},
["[DNT] Teleport Player Back To Crowd Pummeler's Platform"] = {
439947,
},
["Mata, Mutila, Sangra!"] = {
439958,
},
["Autoconserto"] = {
440073,
},
["Morte Súbita"] = {
440113,
440114,
440495,
446732,
},
["[DNT] Despawn"] = {
440123,
},
["Imbuir Lâmina"] = {
440236,
},
["S03 - Tuning and Overrides Passive - Priest"] = {
440247,
},
["[DNT] Mechanical Unit Damage Reduction"] = {
440329,
},
["Carne Fresca"] = {
440484,
440493,
},
["Gravar Manto - Onda de Choque"] = {
440496,
},
["Salva Aprimorada"] = {
440520,
440561,
},
["Desenvoltura"] = {
440529,
440558,
},
["Bater e Correr"] = {
440531,
440533,
440564,
},
["Tempestade, Terra e Fogo"] = {
440569,
440633,
},
["Uivo Gêmeo"] = {
440589,
},
["Andar Espiritual"] = {
440591,
440610,
},
["Caçada Espiritual"] = {
440593,
},
["Ajuste de Ajudante de Xamã"] = {
440595,
},
["Salto do Espírito"] = {
440605,
},
["Escudo de Retidão"] = {
440789,
461291,
},
["Vindicante"] = {
440666,
},
["Julgamento Íntegro"] = {
440672,
},
["Escudo Não Tão Divino de Scooty"] = {
440720,
},
["Choque e Admiração"] = {
440791,
462832,
462834,
},
["Vingança Íntegra"] = {
440794,
458885,
},
["Orbe Congelado"] = {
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
["Caldeirão de Zul'Farrak"] = {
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
["Dizimação"] = {
440923,
},
["Armadura Infernal"] = {
440927,
},
["Marca do Caos"] = {
440925,
},
["Dano da Arma 03"] = {
440981,
},
["[DNT] S03 - GNO Raid - Crowd Pummeler - Platform Area Trigger Dummy Aura"] = {
441004,
},
["Andar em Kaiju"] = {
441100,
},
["Andar em Meka"] = {
441215,
},
["Pulso de Combate"] = {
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
["Sangue Drenado"] = {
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
["Especialização em Arma de Haste"] = {
442892,
},
["Especialização em Feitiço"] = {
442893,
442894,
442895,
442896,
442897,
442898,
},
["Especialização em Metamorfose"] = {
442901,
},
["Salvo pela Luz"] = {
442945,
},
["Me sentindo bem melhor. Eu agradeço!"] = {
442947,
},
["[DNT] Life Link"] = {
443014,
},
["Raio Vermelho"] = {
443022,
},
["Vínculo de Vida - 1. Inicializar"] = {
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
["Beta Leal"] = {
443320,
},
["Corda de Escalar"] = {
443395,
443518,
445185,
445189,
445201,
445202,
},
["[DNT] Grow Healing Blossom"] = {
443469,
},
["Conjurar Água do Oceano"] = {
443634,
},
["Ken's Test Spell"] = {
443758,
},
["Infusão Sanguinária"] = {
443848,
1238324,
},
["Transbordamento Cáustico"] = {
443930,
},
["Ritual de Sangue"] = {
443892,
1301299,
443895,
443999,
},
["Marés de Sangue"] = {
443916,
443917,
443923,
},
["Sangue Borbulhante"] = {
443944,
443945,
},
["[DNT] Emerald Decay Visuals"] = {
443976,
444313,
},
["Drenar Sangue"] = {
1283266,
444139,
1298503,
1298506,
1283269,
},
["Enfrentar Impostores"] = {
444368,
},
["Defensor Feral"] = {
444549,
},
["S03 - Flag Tracking Quest - Paladin 50 Quest -  Aeonas Traveling (DNT"] = {
444651,
},
["S03 - Un-Flag Tracking Quest - Paladin 50 Quest -  Aeonas Traveling (DNT"] = {
444652,
},
["Evocar Talho"] = {
444747,
},
["Pesadelo Esmeralda"] = {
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
["Avatar de Hakkar"] = {
444768,
444781,
444783,
444812,
444816,
},
["Criar Relatório de Campo da Floresta do Crepúsculo"] = {
444844,
},
["S03 - Flag Tracking Quest - Paladin 50 Quest -  Spoken to Aeonas in Felwood (DNT"] = {
444890,
},
["S03 - Flag Tracking Quest - Paladin 50 Quest -  Spoken to Gregory in Felwood (DNT"] = {
444891,
},
["Calafrio Mortal"] = {
444892,
},
["Ritual Sombrio"] = {
444893,
},
["Lágrimas Sangrentas"] = {
444904,
444906,
},
["Parassonia"] = {
444935,
444938,
},
["Evocar Lorro"] = {
444960,
},
["Evocar Hukkah"] = {
444961,
},
["Evocar Zul'Lor"] = {
444962,
},
["Evocar Mirran"] = {
444963,
},
["Evocar Zolo"] = {
444964,
},
["Potencialização da Estátua"] = {
444973,
444975,
},
["Destruição da Estátua"] = {
444987,
444991,
},
["Luz e Trevas"] = {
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
["Entrar no Sonho"] = {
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
["Machados Giratórios"] = {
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
["Teste - Talento de Duelo - Conceder Grupos de Talento"] = {
445461,
},
["Ar Purificante - Dar Sapta"] = {
445514,
},
["Diabrete em Missão"] = {
445522,
},
["Despertar do Sonho"] = {
445527,
445530,
445532,
445544,
445545,
445548,
},
["Chuva Ácida"] = {
445567,
445573,
448244,
448245,
},
["Hora de Nanar"] = {
445703,
},
["[DNT] Visual Knockback"] = {
445716,
},
["Visão de Manifestações Moderadas"] = {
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
["Totem de Serpente Atal'ai"] = {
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
["Sono Eterno"] = {
446034,
446138,
446144,
},
["Domar Groddoc Filhote"] = {
446069,
446070,
},
["Fechar Portal Vil"] = {
446074,
},
["[DNT] Groddoc Matriarch Give Rune"] = {
446087,
},
["Harmonização do Meridiano"] = {
446088,
},
["Efeito de Ativação do Martelo de Geodo"] = {
446094,
},
["S03 - Flag Tracking Quest - ST Professions -  Looted Purple Stone (DNT)"] = {
446096,
},
["Sacrifício ao Loa Sangrento"] = {
446102,
},
["S03 - Flag Tracking Quest - ST Professions -  Spoken to Hannalah (DNT)"] = {
446120,
},
["S03 - Flag Tracking Quest - ST Professions -  Spoken to Alonso (DNT)"] = {
446160,
},
["Fogo Estelar/Ira Aprimorados +3"] = {
446169,
},
["Bônus de Cura Encadeada (-0,1 s de tempo de lançamento)"] = {
446170,
},
["Placa d'Ombros do Pavor"] = {
446179,
},
["Manto da Paranoia"] = {
446183,
},
["Espaldares Guinchantes"] = {
446185,
},
["Guarda-Ombros Encadeados Cacofônicos"] = {
446186,
},
["Guarda-ombros do Atemorizador"] = {
446188,
},
["Ombreiras da Obsessão"] = {
446189,
},
["Manto da Corrente Uivante"] = {
446190,
},
["Brafoneiras Perniciosas"] = {
446191,
},
["Membrana da Neurose Sombria"] = {
446192,
},
["Brafoneiras da Mente Fraturada"] = {
446193,
},
["Manto da Insanidade"] = {
446194,
},
["Ombreiras do Delírio"] = {
446195,
},
["Ensina Ferraria do Pesadelo - Armamentos"] = {
446214,
},
["Ensina Couraria do Pesadelo - Armamentos"] = {
446215,
},
["Ensina Alfaiataria do Pesadelo - Armamentos"] = {
446217,
},
["Frasco dos Pesadelos Sempiternos"] = {
446226,
},
["Ensina Alquimia do Pesadelo - Armamentos"] = {
446229,
},
["Ascensão da Serpente"] = {
446231,
},
["Acionador da Ascensão da Serpente"] = {
446233,
},
["Avambraços do Evocador Energizados pelo Caos"] = {
446236,
},
["Avambraços do Matador Energizados pelo Caos"] = {
446237,
},
["Avambraços do Protetor Energizados pelo Caos"] = {
446238,
},
["Ensina Engenharia do Pesadelo - Armamentos"] = {
446239,
},
["Signo dos Sonhos Vivos"] = {
446243,
},
[" Ensinar Encantamento do Pesadelo - Armamentos"] = {
446244,
},
["Rochas em Queda"] = {
446267,
446269,
461464,
461465,
},
["Matança de Dragões 141"] = {
446278,
},
["Poder de Ataque: Feral (+78)"] = {
446282,
},
["Força Implacável"] = {
446286,
},
["Favor de Eluna"] = {
446288,
},
["Acordar Morto"] = {
449729,
},
["Poder Irrefreado"] = {
446303,
446305,
},
["Rugido Rasga-fendas"] = {
447397,
},
["Hora do Visgo"] = {
446311,
448526,
},
["Frenesi Vodu"] = {
446335,
449409,
},
["Vômito Repulsivo"] = {
446696,
},
["S03 - Tuning and Overrides Passive - Hunter"] = {
446374,
462659,
},
["[DNT] Troll Object - Drum Death"] = {
446383,
},
["Dever do Guardião"] = {
446448,
},
["Poder de Ataque 15"] = {
446450,
},
["Armadura Furiadastra"] = {
446456,
},
["Guardião da Vida"] = {
446460,
},
["Guardião do Espírito"] = {
446461,
},
["Coroa de Fogo"] = {
446466,
449011,
450085,
451398,
},
["Marca do Guardião"] = {
446467,
},
["Tiro pela Culatra"] = {
446489,
},
["Criar Relatório de Campo das Terras Agrestes"] = {
446515,
},
["Criar Relatório de Campo do Vale Gris"] = {
446516,
},
["Criar Relatório de Campo de Feralas"] = {
446517,
},
["Missão Cumprida"] = {
446536,
},
["Criar Relatório de Inteligência da Fazenda dos Figueira"] = {
446552,
},
["Criar Relatório de Inteligência do Horto Pútrido"] = {
446553,
},
["Criar Relatório de Inteligência da Gruta de Vul'Gol"] = {
446555,
},
["Criar Relatório de Inteligência de Cantilenda"] = {
446556,
},
["Criar Relatório de Inteligência de Satyrnaar"] = {
446558,
},
["Criar Relatório de Inteligência do Acampamento de Lenhadores Brado Guerreiro"] = {
446559,
},
["Criar Relatório de Inteligência de Agol'watha"] = {
446562,
},
["Criar Relatório de Inteligência de Shaol'watha"] = {
446563,
},
["Criar Relatório de Inteligência da Rocha Oculta"] = {
446564,
},
["Criar Relatório de Inteligência de Oneiros"] = {
446565,
},
["Criar Relatório de Inteligência dos Colossos Gêmeos"] = {
446566,
},
["Criar Relatório de Inteligência das Ruínas dos Ventos Corvejantes"] = {
446567,
},
["Ceifa de Sonhos"] = {
446578,
},
["Giro Estonteante"] = {
446586,
447301,
},
["Escolta Concluída"] = {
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
["Fogo Purificador - Dar Sapta"] = {
446607,
},
["Água Purificante - Dar Sapta"] = {
446609,
},
["Terra Expurgante - Dar Sapta"] = {
446610,
},
["Ecos dos Corruptos"] = {
446628,
},
["Trocado"] = {
446631,
448156,
448160,
450005,
},
["Limpa"] = {
446640,
},
["S03 - Tuning and Overrides Passive - Warrior"] = {
446658,
},
["Paisagem Onírica"] = {
446669,
446912,
},
["Dreno do Pesadelo"] = {
446677,
},
["[DNT] Morphaz Sleep Phase and Anim"] = {
446678,
},
["Espírito Sanguissedento"] = {
446685,
},
["Angústia do Sonho"] = {
446687,
},
["Fervor do Explorador do Templo"] = {
446695,
446698,
},
["Cometa de Vômito"] = {
446697,
},
["Beber"] = {
446714,
},
["Inhaca!"] = {
446720,
},
["[DNT] Turn Player Into Bones"] = {
446721,
},
["Matança de Dragões 36"] = {
446727,
},
["[DNT] Dream Fog"] = {
446762,
},
["Chave Antiga"] = {
446838,
},
["S03 - Tuning and Overrides Passive - All Classes"] = {
446847,
},
["Pote de Mojo Pesadelar"] = {
446851,
},
["Desafio do Totem"] = {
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
["Decifrar Anotações"] = {
447051,
},
["[DNT] Head of the Obliterator"] = {
447138,
},
["[DNT] Backfire"] = {
447238,
},
["Matança de Dragões 24"] = {
447255,
},
["Ar Carregado"] = {
447259,
},
["Corrupção dos Sátiros"] = {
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
["Sono Imorredouro"] = {
447554,
},
["Despertar Andarilho da Floresta Adoecido"] = {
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
["Fogo Vil Imorredouro"] = {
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
["Frasco dos Sonhos Inquietos"] = {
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
["Aura de Aparo"] = {
448308,
},
["Crítico Aumentado 2 - Todos"] = {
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
["Visão do Caos"] = {
449006,
},
["Conceder Visão do Caos"] = {
449007,
},
[" DNT Teach EoV"] = {
449008,
},
["Corda de Fuga"] = {
449012,
449013,
463010,
463011,
463012,
463013,
1221793,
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
["Fora dos Limites"] = {
449825,
471149,
1235570,
},
["Fé e Magia"] = {
449921,
},
["Despedaçador de Poder"] = {
449924,
449925,
},
["Garras Precisas"] = {
449926,
},
["Corrupção Sanguínea"] = {
449927,
},
["Corruptor de Sangue"] = {
449928,
},
["Sonhador Exilado"] = {
449929,
},
["Chuvas de Esmeralda"] = {
449930,
},
["Força Ardente"] = {
449931,
},
["Crítico de Feitiço"] = {
449933,
461953,
},
["Troll Object - Candle Display"] = {
449958,
},
["Ataque Extra"] = {
449970,
},
["Bloqueio Robusto"] = {
449974,
449975,
},
["Incunábulo da Diligência Sagrada"] = {
449982,
461294,
},
["Troll Object - Slab Display"] = {
449990,
},
["Troll Object - Mask Display"] = {
449994,
},
["Centelha Sombria"] = {
450012,
450013,
},
["Corte Rápido"] = {
450083,
450084,
},
["Disparos Letais"] = {
450403,
462653,
462654,
462656,
462657,
462658,
},
["S03 - Poder de Ataque 40, Dano Mágico 23, Cura 40 - Coração Selvagem"] = {
450512,
},
["S03 - Poder de Ataque 40, Cura 32 - Forja de Luz"] = {
450516,
},
["S03 - Poder de Ataque 40, Dano Mágico 23, Cura 44 - Os Elementos"] = {
450517,
},
["S03 - Efeito Secundário de Mana ao Lançar - Paramentos do Magíster"] = {
450527,
},
["S03 - Efeito Secundário de Mana ao Lançar - Vestimenta do Devoto"] = {
450576,
},
["S03 - Efeito Secundário de Mana ao Lançar - Armadura do Espreitador de Feras"] = {
450577,
},
["S03 - Efeito Secundário de Cura ao Lançar - Traje de Brumedo"] = {
450585,
},
["Item - Efeito Secundário da Ira do Cruzado - Armadura da Forja de Luz"] = {
450625,
},
["Item - Efeito Secundário da Tempestade Furiosa"] = {
450626,
},
["Impedir Lampejo"] = {
450804,
},
["Impedir Golpe Sombrio"] = {
450811,
},
["Tontear"] = {
450848,
},
["Segurar Caneco"] = {
450849,
},
["Beber Caneco"] = {
450851,
},
["Jogar Caneco"] = {
450874,
450881,
},
["Brafoneiras Encadeadas Guinchantes"] = {
451706,
},
["[DNT] Threat Drop"] = {
451730,
},
["Evocar Guardião Esmeralda"] = {
452285,
},
["Bênção da Água"] = {
452454,
453081,
469210,
},
["Bênção do Ar"] = {
452456,
},
["Bênção do Fogo"] = {
452460,
469209,
},
["Bênção da Terra"] = {
452464,
469208,
},
["Suserano"] = {
452862,
},
["[DNT] Overture"] = {
453341,
},
["[DNT] Beatdown"] = {
453342,
},
["Forma Astral"] = {
453482,
},
["S03 - JxJ - Aura de Redução de Dano"] = {
453593,
},
["Especialização em Combate Feral"] = {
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
["Efeito Secundário do Núcleo Obsidiano Derretido"] = {
455595,
},
["[DNT] Swim Area Trigger"] = {
455823,
},
["S03 - Item - T1 - Druida - Bônus de Equilíbrio de 2P"] = {
455852,
},
["S03 - Item - T1 - Druida - Bônus de Equilíbrio de 4P"] = {
455858,
},
["S03 - Item - T1 - Druida - Bônus de Equilíbrio de 6P"] = {
455859,
},
["S03 - Item - T1 - Druida - Bônus de Feral de 2P"] = {
455864,
},
["S03 - Item - T1 - Druida - Bônus de Feral de 4P"] = {
455872,
},
["S03 - Item - T1 - Druida - Bônus de Feral de 6P"] = {
455873,
},
["Rugido Contínuo"] = {
455903,
},
["Ataque Decisivo"] = {
455987,
455989,
457191,
457612,
461330,
},
["Pisada do Trovão"] = {
455991,
457614,
459290,
469878,
470103,
},
["Esmagamento Crescente"] = {
455994,
457613,
461352,
},
["Poder Superior"] = {
456010,
},
["S03 - Item - T1 - Druida - Bônus de Restauração de 2P"] = {
456194,
},
["S03 - Item - T1 - Druida - Bônus de Restauração de 4P"] = {
456222,
},
["S03 - Item - T1 - Druida - Bônus de Restauração de 6P"] = {
456322,
},
["S03 - Item - T1 - Druida - Bônus de Guardião de 2P"] = {
456325,
},
["S03 - Item - T1 - Druida - Bônus de Guardião de 4P"] = {
456328,
},
["S03 - Item - T1 - Druida - Bônus de Guardião de 6P"] = {
456332,
},
["S03 - Item - T1 - Caçador - Bônus de Longo Alcance de 2P"] = {
456337,
},
["S03 - Item - T1 - Caçador - Bônus de Corpo a Corpo de 4P"] = {
456341,
},
["Matança de Mortos-vivos"] = {
456344,
1218479,
1218587,
1219291,
1219370,
1219375,
1219485,
1226739,
},
["Matança de Dragões"] = {
456348,
},
["Matança de Elementais"] = {
456349,
},
["Matança de Demônios"] = {
456352,
},
["Matança de Gigantes"] = {
456360,
},
["S03 - Item - T1 - Caçador - Bônus de Longo Alcance de 6P"] = {
456379,
},
["S03 - Item - T1 - Caçador - Bônus de Corpo a Corpo de 2P"] = {
456389,
},
["Espreitado"] = {
456393,
},
["S03 - Item - T1 - Caçador - Bônus de Corpo a Corpo de 6P"] = {
456394,
},
["S03 - Item - T1 - Mago - Bônus de Dano de 2P"] = {
456396,
},
["S03 - Item - T1 - Mago - Bônus de Dano de 4P"] = {
456398,
},
["S03 - Item - T1 - Mago - Bônus de Dano de 6P"] = {
456402,
},
["S03 - Item - T1 - Mago - Bônus de Curador de 2P"] = {
456404,
},
["Fim das Eras"] = {
457870,
},
["S03 - Item - T1 - Mago - Bônus de Curador de 4P"] = {
456477,
},
["S03 - Item - T1 - Mago - Bônus de Curador de 6P"] = {
456481,
},
["S03 - Item - T1 - Paladino - Bônus de Sagrado de 2P"] = {
456488,
},
["S03 - Item - T1 - Paladino - Bônus de Retribuição de 4P"] = {
456489,
},
["S03 - Item - T1 - Paladino - Bônus de Sagrado de 6P"] = {
456492,
},
["S03 - Item - T1 - Paladino - Bônus de Retribuição de 2P"] = {
456494,
},
["S03 - Item - T1 - Paladino - Bônus de Retribuição de 6P"] = {
456533,
},
["S03 - Item - T1 - Paladino - Bônus de Proteção de 2P"] = {
456536,
},
["S03 - Item - T1 - Paladino - Bônus de Proteção de 4P"] = {
456538,
},
["S03 - Item - T1 - Paladino - Bônus de Proteção de 6P"] = {
456541,
},
["S03 - Item - T1 - Sacerdote - Bônus de Curador de 2P"] = {
456545,
},
["S03 - Item - T1 - Sacerdote - Bônus de Curador de 4P"] = {
456546,
},
["S03 - Item - T1 - Sacerdote - Bônus de Curador de 6P"] = {
456547,
},
["S03 - Item - T1 - Sacerdote - Bônus de Sombrio de 2P"] = {
456548,
},
["[DNT] Ice Chains Effect"] = {
456635,
},
["Dissipar Correntes"] = {
456677,
},
["[DNT] Dispel Chains Trigger"] = {
456692,
},
["[DNT] Frijidar Scale"] = {
456694,
456695,
},
["Roubestilha - Trocar Almas por Runas"] = {
456740,
},
["Imunidade Diplomática"] = {
456881,
461256,
},
["[DNT] Spawn Regurgitated Carrion"] = {
457097,
},
["[DNT] Poison Dummy Visual"] = {
457107,
},
["S03 - Item - T1 - Sacerdote - Bônus de Sombrio de 4P"] = {
457322,
},
["S03 - Item - T1 - Paladino - Bônus de Sagrado de 4P"] = {
457323,
},
["S03 - Item - T1 - Caçador - Bônus de Longo Alcance de 4P"] = {
457324,
},
["S03 - Item - T1 - Sacerdote - Bônus de Sombrio de 6P"] = {
457325,
},
["S03 - Item - T1 - Ladino - Bônus de Dano de 2P"] = {
457329,
},
["S03 - Item - T1 - Ladino - Bônus de Dano de 4P"] = {
457339,
},
["S03 - Item - T1 - Ladino - Bônus de Dano de 6P"] = {
457344,
},
["S03 - Item - T1 - Ladino - Bônus de Tanque de 2P"] = {
457349,
},
["S03 - Item - T1 - Ladino - Bônus de Tanque de 4P"] = {
457440,
},
["S03 - Item - T1 - Ladino - Bônus de Tanque de 6P"] = {
457464,
},
["Resiliente"] = {
457469,
},
["S03 - Item - T1 - Xamã - Bônus de Elemental/Aperfeiçoamento/Restauração de 2P"] = {
457475,
},
["S03 - Item - T1 - Xamã - Bônus de Restauração de 4P"] = {
457478,
},
["S03 - Item - T1 - Xamã - Bônus de Restauração de 6P"] = {
457494,
},
["S03 - Item - T1 - Xamã - Bônus de Aperfeiçoamento de 4P"] = {
457530,
},
["S03 - Item - T1 - Xamã - Bônus de Aperfeiçoamento de 6P"] = {
457532,
},
["S03 - Item - T1 - Xamã - Bônus de Tanque de 2P"] = {
457540,
},
["S03 - Item - T1 - Xamã - Bônus de Tanque de 4P"] = {
457541,
},
["S03 - Item - T1 - Xamã - Bônus de Tanque de 6P"] = {
457544,
},
["S03 - Item - T1 - Bruxo - Bônus de Dano de 2P"] = {
457548,
},
["S03 - Item - T1 - Bruxo - Bônus de Dano de 4P"] = {
457549,
},
["S03 - Item - T1 - Bruxo - Bônus de Dano de 6P"] = {
457553,
},
["Mago de Gelo Noviço - Receber Anotações de Feitiços Rasgadas"] = {
457559,
457560,
457561,
457563,
},
["S03 - Item - T1 - Bruxo - Bônus de Tanque de 2P"] = {
457571,
},
["S03 - Item - T1 - Bruxo - Bônus de Tanque de 4P"] = {
457572,
},
["S03 - Item - T1 - Bruxo - Bônus de Tanque de 6P"] = {
457642,
},
["T03 - Item - T1 - Guerreiro - Bônus de Tanque de 2P"] = {
457645,
},
["T03 - Item - T1 - Guerreiro - Bônus de Tanque de 4P"] = {
457646,
},
["Fúria Interior"] = {
457648,
},
["S03 - Item - T1 - Guerreiro - Bônus de Tanque de 6P"] = {
457651,
},
["S03 - Item - T1 - Guerreiro - Bônus de Dano de 2P"] = {
457652,
},
["S03 - Item - T1 - Guerreiro - Bônus de Dano de 4P"] = {
457697,
},
["Ecos da Postura de Defesa"] = {
457699,
},
["Ecos da Postura de Batalha"] = {
457706,
},
["Ecos da Postura de Berserker"] = {
457708,
},
["Predição Defensiva"] = {
457814,
},
["Predição da Batalha"] = {
457816,
},
["Predição do Berserker"] = {
457817,
},
["Ecos da Postura do Gladiador"] = {
457819,
},
["S03 - Item - T1 - Guerreiro - Bônus de Dano de 6P"] = {
457820,
},
["Superconfiança"] = {
457851,
},
["[DNT] Stratholme Puzzle Aura"] = {
458176,
},
["Visual de Submersão do Verme da Areia"] = {
458321,
},
["[DNT] Juvenile Sandworm - Burrow"] = {
458354,
},
["Marcar Missão de Rastreamento"] = {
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
["[DNT] Juvenile Sandworm - Summon Dirt Mound"] = {
458392,
},
["Espreitador"] = {
458403,
},
["Sinalizador Astral"] = {
458488,
461575,
},
["Meia-noite Infinita"] = {
466256,
},
["[DNT] Stratholme Clue Active"] = {
458808,
},
["[DNT] Stratholme Clue Failed"] = {
458809,
},
["Calor Sufocante"] = {
458841,
460865,
1269957,
},
["Calor Pustuloso"] = {
458842,
},
["Calor Derretido"] = {
458843,
},
["Desarmado"] = {
458881,
1303002,
},
["Josh's General Phase and Zone Aura Update"] = {
458888,
},
["Bomba de Areia"] = {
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
["Redutores de Força"] = {
459165,
464743,
},
["Desaparecimento do Escudeiro"] = {
459173,
},
["Rebites Rebimbóticos Potencializantes"] = {
459197,
},
["Aparato de Tarefa Urgente Combinado Flex"] = {
459198,
462467,
},
["Tranca Móvel do Sistema Total"] = {
459200,
},
["Transitando entre Realidades"] = {
459280,
},
["Ativar Ganchos Auxiliares Anti-interferência"] = {
459293,
},
["Especialização de Defesa"] = {
459312,
},
["[DNT] Edu Copperbolt - Give Sonar"] = {
459340,
},
["Morcego Pendurado"] = {
459360,
},
["Areia Agitada"] = {
459467,
459481,
},
["[DNT] Summon Sandworm"] = {
459487,
},
["Ganchos-foice Fatiantes Autossuficientes"] = {
459498,
},
["Duração de Cortar Asas"] = {
459584,
},
["Golpe Ceifante"] = {
459591,
459592,
},
["Determinação do Errante"] = {
459610,
},
["Vitória Astral"] = {
459611,
},
["Vitória Perfeita Astral"] = {
459612,
461355,
},
["Dedicação"] = {
459614,
459615,
463000,
1237976,
},
["Ritmo da Guerra"] = {
459616,
},
["Legado do Valor"] = {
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
["Natação"] = {
459692,
},
["Habilidade Racial de Sacerdote"] = {
459695,
},
["Rumsey Aquecido com Creme"] = {
459736,
461323,
},
["Evocar Heliath"] = {
460001,
},
["Brado Espectral"] = {
460084,
460086,
},
["Senhora da Guerra"] = {
460087,
},
["Combo Mortal"] = {
460119,
460122,
460123,
},
["O exterminador"] = {
460143,
460145,
460152,
460160,
460170,
460199,
},
["Repulsão Rodopiante"] = {
460144,
},
["Determinação do Defensor"] = {
460171,
460200,
462230,
},
["Sacrifício Devoto da Sombra - Dar Anotação"] = {
460195,
},
["Valor de Bloqueio 17"] = {
460229,
},
["Tormenta Espiritual"] = {
460248,
460254,
},
["Luz Cintilante"] = {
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
["Devastação do Destruidor"] = {
461761,
462160,
462222,
462224,
462225,
462226,
},
["Nova Etérea"] = {
460401,
},
["Injeção de Querosene"] = {
460403,
463168,
},
["Chamas Queimavil"] = {
460406,
},
["Talha-caos"] = {
460585,
460591,
461383,
461384,
461396,
},
["Nevoeiro Fechado"] = {
460545,
},
["Explosão Fúngica"] = {
460557,
460560,
},
["(DNT) Despawn Animation"] = {
460567,
},
["Evocar Fungo Medonho"] = {
460577,
},
["Semente do Pavor"] = {
460607,
},
["Evocar Açoitadeira do Pavor"] = {
460612,
460676,
},
["(DNT) Pyranis Add Fog Stealth"] = {
460631,
},
["[DNT] Pyranis Fog"] = {
460654,
},
["Broto Envenenado"] = {
460664,
},
["Evocar Semente do Pavor"] = {
460666,
},
["Raiva do Conservador"] = {
460703,
},
["Fúria de Mannoroth"] = {
460764,
},
["Esgotamento"] = {
460772,
},
["Das cinzas"] = {
460842,
},
["Fogo Drenante"] = {
460845,
460975,
461027,
461028,
461035,
461038,
461046,
461055,
},
["Abrasado"] = {
460846,
460912,
},
["(DNT) Create Magma Pool"] = {
460851,
},
["Refletir Magia"] = {
460856,
},
["Pedra Esmagadora"] = {
460866,
461345,
},
["Aquecimento"] = {
460878,
},
["Juízo Final"] = {
460885,
463903,
463911,
},
["Tremor Harmônico"] = {
460887,
462560,
462563,
},
["Conjurar Chama"] = {
460893,
},
["Coração de Brasas"] = {
460895,
},
["Coração de Cinzas"] = {
460898,
462685,
},
["Corrente Frígida"] = {
460899,
465108,
},
["Poder de Ventobravo"] = {
460939,
460940,
1304678,
},
["[DNT] Calyx - Complete Quest"] = {
460989,
},
["Grilhões Fumegantes"] = {
461019,
},
["Brado Divisor"] = {
461043,
},
["(DNT) Check for dead Protectors"] = {
461061,
461069,
461075,
},
["Mão da Injustiça"] = {
461165,
},
["Sangue Quente"] = {
461196,
},
["Erupção!"] = {
461197,
},
[" [DNT] Arcane Barrage"] = {
461239,
},
["Retorno de Magmadar"] = {
461268,
461270,
},
["Incunábulo do Consagrado"] = {
461290,
},
["Incunábulo do Devoto"] = {
461309,
},
["Égide Fumegante"] = {
461302,
461303,
},
["Vida"] = {
461312,
},
["Jura de Proteção"] = {
461313,
},
["Chaos Chopper"] = {
461402,
},
["[DNT] Give Rune"] = {
461407,
},
["Obcecado"] = {
461470,
},
["Aumentar Cura 76"] = {
461569,
},
["+500 Pontos de Vida"] = {
461571,
},
["[DNT] Idol of the Huntress Dummy"] = {
461643,
},
["Estilhaço dos Deuses"] = {
461698,
},
["Profanação"] = {
1277364,
1277367,
1277417,
1277418,
1277430,
1277431,
},
["Das Terras do Fogo"] = {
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
["Aumentar Cura 112"] = {
461951,
},
["Aumentar Dano de Sombra 75"] = {
461956,
},
["(DNT) Hellscream Change Color"] = {
462050,
},
["(DNT) Summon Thorn Stalker"] = {
462059,
},
["Perneiras de Escama de Dragão Azul Polida"] = {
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
["Iniciar Missão"] = {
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
["Matança de Elementais 75"] = {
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
["Manto das Sombras"] = {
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
["Tático"] = {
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
["Criar Acessórios de Acampamento"] = {
465626,
},
["Clean Up Quel'Serrar Era to SoD [DNT]"] = {
465693,
},
["Test Summon Boss Creature"] = {
465779,
},
["Desvanecimento de Sobrevivência de Hibérnia"] = {
465841,
},
["Criar Acessórios de Acampamento - Tapete de Pelos"] = {
465944,
},
["Criar Acessórios de Acampamento - Fogueira de Acampamento Pequena"] = {
465945,
},
["Criar Acessórios de Acampamento - Cavalete de Carne"] = {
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
["Infiltração"] = {
466061,
},
["Provação Bronze"] = {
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
["Provação Vermelha"] = {
466261,
},
["Provação Azul"] = {
466277,
},
["(DNT) Experimental AoE - Spell School Check"] = {
466307,
},
["(DNT) Experimental Boss Buff - Strength"] = {
466312,
},
["Provação Verde"] = {
466416,
},
["Poça Tóxica"] = {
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
["Convalescença"] = {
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
["Essência Vermelha"] = {
467012,
},
["Essência Azul"] = {
467013,
},
["Essência Verde"] = {
467015,
},
["Bênção de Bethekk"] = {
467042,
467049,
},
["Essência Negra"] = {
467045,
467047,
},
["S03 - Item - T2 - Druida - Bônus de Equilíbrio de 2P"] = {
467077,
},
["S03 - Item - T2 - Druida - Bônus de Equilíbrio de 4P"] = {
467084,
},
["[DNT] Elsewhen Torch Active"] = {
467085,
},
["Poder Astral"] = {
467088,
},
["S03 - Item - T2 - Druida - Bônus de Equilíbrio de 6P"] = {
467090,
},
["Bênção de Hir'eek"] = {
467101,
},
["Bênção de Shirvallah"] = {
467125,
},
["Híbrido 46/16 de Cura/Dano Mágico"] = {
467142,
},
["Híbrido 37/13 de Cura/Dano Mágico"] = {
467143,
},
["Híbrido 40/14 de Cura/Dano Mágico"] = {
467144,
},
["Furapeito"] = {
467146,
},
["Híbrido 66/22 de Cura/Dano Mágico"] = {
467166,
},
["S03 - Item - T2 - Druida - Bônus de Restauração de 4P"] = {
467203,
},
["S03 - Item - T2 - Druida - Bônus de Restauração de 6P"] = {
467205,
},
["S03 - Item - T2 - Druida - Efeito Bônus de Luniscante de Restauração de 6P"] = {
467206,
},
["S03 - Item - T2 - Druida - Bônus de Feral de 2P"] = {
467207,
},
["S03 - Item - T2 - Druida - Bônus de Feral de 4P"] = {
467208,
},
["S03 - Item - T2 - Druida - Efeito Bônus de Fúria do Tigre de Feral de 4P"] = {
467209,
},
["S03 - Item - T2 - Druida - Bônus de Feral de 6P"] = {
467211,
},
["S03 - Item - T2 - Druida - Bônus de Guardião de 2P"] = {
467216,
},
["S03 - Item - T2 - Druida - Efeito Bônus de Espancar de Guardião de 2P"] = {
467217,
},
["S03 - Item - T2 - Druida - Bônus de Guardião de 4P"] = {
467221,
},
["S03 - Item - T2 - Druida - Bônus de Guardião de 6P"] = {
467227,
},
["S03 - Item - T2 - Caçador - Bônus de Longo Alcance de 2P"] = {
467235,
},
["Bênção de Shadra"] = {
467259,
467269,
},
["[DNT] Elsewhen Torch Control - Periodic"] = {
467264,
},
["Evocar Reparador da Tempestade"] = {
467265,
467266,
467267,
467268,
},
["Tempesto"] = {
467457,
},
["Evocar Cria de Shadra"] = {
467276,
467290,
},
["[DNT] Elsewhen Torch Control - Target Player"] = {
467282,
},
["S03 - Item - T2 - Caçador - Bônus de Longo Alcance de 4P"] = {
467312,
},
["Híbrido 35/12 de Cura/Dano Mágico"] = {
467318,
},
["S03 - Item - T2 - Caçador - Bônus de Longo Alcance de 6P"] = {
467326,
},
["S03 - Item - T2 - Caçador - Bônus de Corpo a Corpo de 2P"] = {
467329,
},
["Híbrido 64/22 de Cura/Dano Mágico"] = {
467330,
},
["Golpes Espertos"] = {
467331,
},
["Híbrido 77/26 de Cura/Dano Mágico"] = {
467332,
},
["S03 - Item - T2 - Caçador - Bônus de Corpo a Corpo de 4P"] = {
467333,
},
["S03 - Item - T2 - Caçador - Bônus de Corpo a Corpo de 6P"] = {
467334,
},
["Revoada Vermelha"] = {
467362,
},
["Revoada Verde"] = {
467363,
},
["Evocações de Tormenta"] = {
467382,
467450,
467451,
467452,
},
["S03 - Item - T2 - Mago - Bônus de Dano de 2P"] = {
467387,
},
["S03 - Item - T2 - Mago - Bônus de Dano de 4P"] = {
467388,
},
["S03 - Item - T2 - Mago - Bônus de Dano de 6P"] = {
467399,
},
["S03 - Item - T2 - Mago - Bônus de Curador de 2P"] = {
467401,
},
["S03 - Item - T2 - Mago - Bônus de Curador de 4P"] = {
467405,
},
["Híbrido 53/18 de Cura/Dano Mágico"] = {
467430,
},
["Híbrido 62/21 de Cura/Dano Mágico"] = {
467437,
},
["Híbrido 26/9 de Cura/Dano Mágico"] = {
467443,
},
["Dispensar Ajudante Instantaneamente"] = {
467480,
},
["[DNT] Tempest Tracking"] = {
467488,
},
["Fogo Indômito"] = {
467491,
},
["S03 - Item - T2 - Mago - Bônus de Curador de 6P"] = {
467494,
},
["S03 - Item - T2 - Paladino - Bônus de Sagrado de 2P"] = {
467506,
},
["S03 - Item - T2 - Paladino - Bônus de Sagrado de 4P"] = {
467507,
},
["S03 - Item - T2 - Paladino - Bônus de Sagrado de 6P"] = {
467513,
},
["S03 - Item - T2 - Paladino - Bônus de Retribuição de 2P"] = {
467518,
},
["S03 - Item - T2 - Paladino - Bônus de Retribuição de 4P"] = {
467526,
},
["S03 - Item - T2 - Paladino - Bônus de Retribuição de 6P"] = {
467529,
},
["S03 - Item - T2 - Paladino - Bônus de Proteção de 2P"] = {
467531,
},
["S03 - Item - T2 - Paladino - Bônus de Proteção de 4P"] = {
467532,
},
["S03 - Item - T2 - Paladino - Bônus de Proteção de 6P"] = {
467536,
},
["S03 - Item - T2 - Sacerdote - Bônus de Curador de 2P"] = {
467539,
},
["Libertação"] = {
467543,
},
["S03 - Item - T2 - Sacerdote - Bônus de Curador de 4P"] = {
467544,
},
["Repulsão Sísmica"] = {
467545,
},
["Híbrido 75/25 de Cura/Dano Mágico"] = {
467549,
},
["Híbrido 44/15 de Cura/Dano Mágico"] = {
467550,
},
["A Tempestade"] = {
467554,
},
["S03 - Item - T2 - Sacerdote - Bônus de Curador de 6P"] = {
467586,
},
["S03 - Item - T2 - Sacerdote - Bônus de Sombrio de 2P"] = {
467604,
},
["S03 - Item - T2 - Sacerdote - Bônus de Sombrio de 4P"] = {
467608,
},
["S03 - Item - T2 - Sacerdote - Bônus de Sombrio de 6P"] = {
467624,
},
["Híbrido 33/11 de Cura/Dano Mágico"] = {
467647,
},
["Híbrido 22/8 de Cura/Dano Mágico"] = {
467651,
},
["S03 - Item - T2 - Ladino - Bônus de Dano de 2P"] = {
467708,
},
["Para!"] = {
467732,
467747,
},
["S03 - Item - T2 - Ladino - Bônus de Dano de 4P"] = {
467737,
},
["S03 - Item - T2 - Ladino - Bônus de Dano de 6P"] = {
467739,
},
["Ativação de Bênção Primeva"] = {
467743,
},
["S03 - Item - T2 - Ladino - Bônus de Tanque de 2P"] = {
467746,
},
["Vá!"] = {
467764,
467765,
},
["S03 - Item - T2 - Ladino - Bônus de Tanque de 4P"] = {
467797,
},
["S03 - Item - T2 - Ladino - Bônus de Tanque de 6P"] = {
467803,
},
["S03 - Item - T2 - Xamã - Bônus de Restauração de 2P"] = {
467804,
},
["Fatalidade"] = {
467805,
1222487,
1249725,
},
["S03 - Item - T2 - Xamã - Bônus de Restauração de 4P"] = {
467809,
},
["S03 - Item - T2 - Xamã - Bônus de Restauração de 6P"] = {
467814,
},
["S03 - Item - T2 - Xamã - Bônus de Elemental de 2P"] = {
467818,
},
["S03 - Item - T2 - Xamã - Bônus de Elemental de 4P"] = {
467823,
},
["Híbrido 29/10 de Cura/Dano Mágico"] = {
467828,
},
["Híbrido 15/5 de Cura/Dano Mágico"] = {
467830,
},
["Alabarda de Punição"] = {
467835,
},
["S03 - Item - T2 - Xamã - Bônus de Elemental de 6P"] = {
467863,
},
["Reinício da Missão Periódica"] = {
467873,
},
["S03 - Item - T2 - Xamã - Bônus de Aperfeiçoamento de 2P"] = {
467877,
},
["S03 - Item - T2 - Xamã - Bônus de Aperfeiçoamento de 4P"] = {
467879,
},
["Fúria da Tempestade"] = {
467880,
},
["S03 - Item - T2 - Xamã - Bônus de Aperfeiçoamento de 6P"] = {
467882,
},
["S03 - Item - T2 - Xamã - Bônus de Tanque de 2P"] = {
467889,
},
["Pedra Mágica - Exibir"] = {
467896,
},
["[DNT] Lightning Strike"] = {
467899,
},
["S03 - Item - T2 - Xamã - Bônus de Tanque de 4P"] = {
467909,
},
["S03 - Item - T2 - Xamã - Bônus de Tanque de 6P"] = {
467916,
},
["S03 - Item - T2 - Bruxo - Bônus de Dano de 2P"] = {
467917,
},
["S03 - Item - T2 - Bruxo - Bônus de Dano de 4P"] = {
467983,
},
["S03 - Item - T2 - Bruxo - Bônus de Dano de 6P"] = {
467988,
},
["S03 - Item - T2 - Bruxo - Bônus de Tanque de 2P"] = {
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
["S03 - Item - T2 - Bruxo - Bônus de Tanque de 4P"] = {
468046,
468048,
},
["Fire Puzzle Area Trigger"] = {
468049,
},
["Frost Puzzle Area Trigger"] = {
468050,
},
["S03 - Item - T2 - Bruxo - Bônus de Tanque de 6P"] = {
468061,
},
["S03 - Item - T2 - Guerreiro - Bônus de Proteção de 2P"] = {
468065,
},
["Calor da Batalha"] = {
468066,
469260,
},
["Tim's Test Aoe Spell"] = {
468783,
},
["S03 - Item - T2 - Guerreiro - Bônus de Proteção de 4P"] = {
468067,
},
["S03 - Item - T2 - Guerreiro - Bônus de Proteção de 6P"] = {
468069,
},
["Retaliar"] = {
468071,
},
["S03 - Item - T2 - Guerreiro - Bônus de Dano de 2P"] = {
468072,
},
["Matança de Feras 99"] = {
468165,
},
["Matança de Dragões 60"] = {
468166,
},
["Matança de Demônios 141"] = {
468175,
},
["Acerto Recebido"] = {
468181,
},
["Efeito de Frenesi"] = {
468183,
},
["Role!"] = {
468197,
468198,
468594,
},
["Híbrido 59/20 de Cura/Dano Mágico"] = {
468224,
},
["S03 - Item - T2 - Guerreiro - Bônus de Dano de 4P"] = {
468235,
},
["S03 - Item - T2 - Guerreiro - Bônus de Dano de 6P"] = {
468236,
},
["Valxx Estrepiquil - Receber Pergaminho de Recomposição Espacial Inferior"] = {
468240,
},
["Lâminas Gêmeas dos Hakkari"] = {
468255,
468256,
},
["Dano de Ajudante Aumentado +2%"] = {
468269,
},
["Dano de Ajudante Aumentado +1%"] = {
468271,
},
["Chance de Acerto Sagrado Aumentada 3"] = {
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
["Equilíbrio do Animista"] = {
468316,
},
["Fúria do Animista"] = {
468320,
},
["Rugido do Animista"] = {
468322,
},
["Selo do Sincretista"] = {
468327,
},
["Brasão do Sincretista"] = {
468331,
},
["Emblema do Sincretista"] = {
468336,
},
["Maldição Profética"] = {
468343,
},
["Avanço da Morte"] = {
468348,
},
["Abraço do Voduzeiro"] = {
468350,
},
["Mortalha do Voduzeiro"] = {
468352,
},
["Patuá do Voduzeiro"] = {
468358,
},
["Vigilância do Voduzeiro"] = {
468361,
},
["Maldição Azarenta"] = {
468367,
},
["Presença da Bravura"] = {
468375,
},
["Evocar Casulo de Renascimento"] = {
468381,
},
["Fúria do Falcão"] = {
468382,
},
["S03 - Item - ZG - Druida - Bônus de Equilíbrio de 2P"] = {
468395,
},
["S03 - Item - ZG - Mago - Bônus de Gelo de 2P"] = {
468397,
},
["S03 - Item - ZG - Sacerdote - Bônus de Disciplina de 2P"] = {
468398,
},
["S03 - Item - ZG - Bruxo - Bônus de Demonologia de 2P"] = {
468400,
},
["S03 - Item - ZG - Paladino - Bônus de Lançador de 2P"] = {
468401,
},
["S03 - Item - ZG - Caçador - Bônus de Senhor das Feras de 2P"] = {
468407,
},
["S03 - Item - ZG - Ladino - Bônus de Adaga de 2P"] = {
468409,
},
["S03 - Item - ZG - Xamã - Bônus de Tanque de 2P"] = {
468411,
},
["S03 - Item - ZG - Guerreiro - Bônus de Gladiador de 2P"] = {
468412,
},
["S03 - Item - ZG - Druida - Bônus de Equilíbrio de 3P"] = {
468415,
},
["S03 - Item - ZG - Druida - Bônus de Equilíbrio de 5P"] = {
468416,
},
["S03 - Item - ZG - Caçador - Bônus de Senhor das Feras de 3P"] = {
468417,
},
["S03 - Item - ZG - Caçador - Bônus de Senhor das Feras de 5P"] = {
468418,
},
["S03 - Item - ZG - Mago - Bônus de Gelo de 3P"] = {
468425,
},
["S03 - Item - ZG - Mago - Bônus de Gelo de 5P"] = {
468427,
},
["S03 - Item - ZG - Paladino - Bônus de Lançador de 3P"] = {
468428,
},
["S03 - Item - ZG - Paladino - Bônus de Lançador de 5P"] = {
468431,
},
["S03 - Item - ZG - Sacerdote - Bônus de Disciplina de 3P"] = {
468433,
},
["S03 - Item - ZG - Sacerdote - Bônus de Disciplina de 5P"] = {
468434,
},
["S03 - Item - ZG - Ladino - Bônus de Adaga de 3P"] = {
468436,
},
["S03 - Item - ZG - Ladino - Bônus de Adaga de 5P"] = {
468438,
},
["S03 - Item - ZG - Xamã - Bônus de Tanque de 3P"] = {
468441,
},
["S03 - Item - ZG - Xamã - Bônus de Tanque de 5P"] = {
468445,
},
["S03 - Item - ZG - Bruxo - Bônus de Demonologia de 3P"] = {
468446,
},
["S03 - Item - ZG - Bruxo - Bônus de Demonologia de 5P"] = {
468447,
},
["S03 - Item - ZG - Guerreiro - Bônus de Gladiador de 3P"] = {
468452,
},
["S03 - Item - ZG - Guerreiro - Bônus de Gladiador de 5P"] = {
468453,
468455,
},
["S03 - Flag Tracking Quest"] = {
468463,
},
["Nulificação do Simulacro"] = {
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
["Híbrido 51/17 de Cura/Dano Mágico"] = {
468590,
},
["Híbrido 42/14 de Cura/Dano Mágico"] = {
468592,
},
["Híbrido 31/11 de Cura/Dano Mágico"] = {
468621,
},
["Iniciar a Foice Esgotada"] = {
468643,
},
["Dardejante Silitídeo"] = {
468667,
},
["Híbrido 128/43 de Cura/Dano Mágico"] = {
468688,
},
["Xirath - Entregar Suprimentos Suspeitos"] = {
468707,
},
["Híbrido de Gla'sir 144/77 de Cura/Dano Mágico"] = {
468714,
},
["Alvo do Laço"] = {
468733,
},
["Especialização em Cura"] = {
468758,
},
["Especialização em Meditação"] = {
468762,
},
["Híbrido 55/19 de Cura/Dano Mágico"] = {
468764,
},
["Memória de Gri'lek"] = {
468774,
},
["Memória de Hazza'rah"] = {
468775,
},
["Memória de Renataki"] = {
468776,
},
["Memória de Vuxulai"] = {
468777,
},
["Evocar Herói Gurubashi"] = {
468778,
},
["Tempestade Iminente"] = {
468781,
},
["Aumentar Dano de Sombra e Arcano 34"] = {
468785,
},
["Espancamento Selvagem"] = {
468823,
},
["Evocando"] = {
1278934,
},
["Criar Alma de Diabrura"] = {
468850,
},
["Criar Alma do Caos"] = {
468851,
},
["Criar Alma de Enfeitiçamento"] = {
468852,
},
["Criar Alma de Devoração"] = {
468854,
},
["Xirath - Progredir Missão"] = {
468919,
},
["Golpe de Vento"] = {
468971,
},
["Amarrado"] = {
468999,
},
["<DNT> Senna's Test Spell"] = {
469005,
},
["Evocar Emissário do Caos Abandonado"] = {
469009,
},
["Raiva do Suserano"] = {
469025,
},
["(DNT) Cosmetic Chains - Bear"] = {
469047,
},
["Evocar Ursulão"] = {
469049,
469266,
},
["Evocar Canisvil"] = {
469053,
},
["Criação de Portal Vil"] = {
469075,
},
["Inicializar Sangue Corrompido"] = {
469077,
},
["Evocar Rugigre"] = {
469106,
},
["Evocar Ana Tena"] = {
469107,
},
["(DNT) Cosmetic Chains - Tiger"] = {
469112,
},
["(DNT) Cosmetic Chains - Silithid"] = {
469113,
},
["Híbrido 68/23 de Cura/Dano Mágico"] = {
469133,
},
["Híbrido de Portadora da Verdade 144/77 de Cura/Dano Mágico"] = {
469138,
},
["Peregrino"] = {
471487,
},
["Golpes Rápidos"] = {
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
["Portal para a Velha Andorhal"] = {
469162,
469593,
471150,
},
["Você é um Carniçal!"] = {
469166,
},
["Máximo de Discrição"] = {
469182,
},
["Híbrido 42/22 de Cura/Dano Mágico"] = {
469223,
},
["Envigorar Vil"] = {
469230,
},
["Proteção do Gelo"] = {
469239,
},
["Gobmogrificado"] = {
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
["Híbrido 84/28 de Cura/Dano Mágico"] = {
469410,
},
["Híbrido 70/24 de Cura/Dano Mágico"] = {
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
["Híbrido 48/16 de Cura/Dano Mágico"] = {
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
["Híbrido 90/30 de Cura/Dano Mágico"] = {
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
["Detectar Invisibilidade Maior"] = {
469668,
},
["Fim de Azgaloth"] = {
469670,
},
["Evocar Aeonas"] = {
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
["Resfriando"] = {
1252106,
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
["Totem de Tempestades Furiosas"] = {
470082,
},
["Saciado"] = {
470085,
1243845,
1243847,
1247183,
},
["Loa Summon"] = {
470101,
},
["Totem de Tempestade e Fogo"] = {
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
["Totem de Correntes Condutoras"] = {
470272,
},
["Incunábulo da Ira"] = {
470271,
},
["Égide Demoníaca"] = {
1235316,
},
["[DNT] Effect"] = {
470338,
470455,
},
["Dano Mágico Aumentado"] = {
470361,
},
["Poder Curativo Aumentado"] = {
470367,
},
["Sombra Paralisante"] = {
1223456,
},
["[DNT] Dummy Aura Warrior"] = {
470500,
},
["Golpe Etéreo"] = {
470535,
1222207,
},
["Golpe com Raio de Efeito Visual do Céu"] = {
470614,
},
["Concluir Missão"] = {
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
["Zila Amanêmodas"] = {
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
["Sair de Seleção"] = {
472674,
},
["Retirada do Escaravelho do Tesouro"] = {
472686,
},
["Fuga!"] = {
472692,
},
["Fanfarra de Retirada"] = {
472709,
},
["Escaravelho do Tesouro - Gerar"] = {
472717,
},
["[DNT] Teleport to BWL GY"] = {
472900,
},
["Trompa da Aurora"] = {
473387,
},
["Poder da Rocha Negra"] = {
473441,
},
["Aguardente Purificada"] = {
473469,
},
["Sonhos de Zandalar"] = {
473476,
},
["Laço"] = {
473568,
473570,
},
["Treino de Combate"] = {
473698,
},
["Evocar Tanque de Batalha Qiraji Verde-claro"] = {
473848,
473853,
473855,
},
["Óbito Dourado"] = {
473849,
},
["Evocar Tanque de Batalha Qiraji Azul-escuro"] = {
473858,
473859,
473860,
},
["Evocar Tanque de Batalha Qiraji Azul-claro"] = {
473869,
473870,
473871,
},
["Evocar Tanque de Batalha Qiraji Laranja"] = {
473874,
473875,
473877,
},
["Evocar Tanque de Batalha Qiraji Crepuscular"] = {
473882,
473886,
473887,
},
["Pensamentos Fervilhantes"] = {
474146,
},
["Profetas Qiraji"] = {
474210,
},
["Trovão"] = {
474564,
},
["Híbrido 144/47 de Cura/Dano Mágico"] = {
474727,
},
["S03 - Item - TAQ - Druida - Bônus de Restauração de 2P"] = {
1213159,
},
["S03 - Item - TAQ - Druida - Bônus de Restauração de 4P"] = {
1213160,
},
["Gênese"] = {
1223081,
},
["S03 - Item - TAQ - Druida - Bônus de Equilíbrio de 2P"] = {
1213164,
},
["S03 - Item - TAQ - Druida - Bônus de Equilíbrio de 4P"] = {
1213167,
},
["S03 - Item - TAQ - Druida - Bônus de Feral de 2P"] = {
1213171,
},
["Aura da Morte"] = {
1213172,
},
["S03 - Item - TAQ - Druida - Bônus de Feral de 4P"] = {
1213174,
},
["Unhas e Dentes"] = {
1213176,
1213177,
},
["S03 - Item - TAQ - Druida - Bônus de Guardião de 2P"] = {
1213188,
},
["Fúria Animal"] = {
1213190,
},
["S03 - Item - TAQ - Druida - Bônus de Guardião de 4P"] = {
1213196,
},
["S03 - Item - RAQ - Druida - Bônus de Feral de 3P"] = {
1213201,
},
["Determinação da Guarda de Batalha"] = {
1213240,
},
["S03 - Item - TAQ - Caçador - Bônus de Longo Alcance de 4P"] = {
1213246,
},
["Maldição do Desespero"] = {
1213254,
1213255,
},
["Maldição da Decomposição"] = {
1213257,
},
["Maldição da Loucura"] = {
1213260,
1213261,
1213263,
},
["Aptidão Aumentada 1"] = {
1213288,
},
["Aptidão Aumentada 2"] = {
1213289,
1234042,
1234807,
},
["Aptidão Aumentada 3"] = {
1213290,
},
["S03 - Item - TAQ - Caçador - Bônus de Longo Alcance de 2P"] = {
1213306,
},
["S03 - Item - TAQ - Caçador - Bônus de Corpo a Corpo de 2P"] = {
1213307,
},
["S03 - Item - TAQ - Caçador - Bônus de Corpo a Corpo de 4P"] = {
1213309,
},
["S03 - Item - RAQ - Caçador - Bônus de Senhor das Feras de 3P"] = {
1213310,
},
["S03 - Item - TAQ - Mago - Bônus de Arcano de 2P"] = {
1213312,
},
["S03 - Item - TAQ - Mago - Bônus de Arcano de 4P"] = {
1213314,
},
["S03 - Item - TAQ - Mago - Bônus de Fogo de 2P"] = {
1213318,
},
["S03 - Item - TAQ - Mago - Bônus de Fogo de 4P"] = {
1213319,
},
["S03 - Item - RAQ - Mago - Bônus de Fogo de 3P"] = {
1213321,
},
["Temp MC test"] = {
1213342,
},
["S03 - Item - TAQ - Paladino - Bônus de Sagrado de 2P"] = {
1213349,
},
["S03 - Item - TAQ - Paladino - Bônus de Sagrado de 4P"] = {
1213353,
},
["Test MC"] = {
1213362,
},
["Golpe Envelhecido"] = {
1213381,
},
["Disparo Envelhecido"] = {
1213393,
},
["S03 - Item - TAQ - Paladino - Bônus de Retribuição de 2P"] = {
1213397,
},
["Feitiço Envelhecido"] = {
1214225,
1214239,
1214244,
1214245,
},
["Cura Envelhecida"] = {
1214220,
},
["S03 - Item - TAQ - Paladino - Bônus de Retribuição de 4P"] = {
1213406,
},
["Aptidão Envelhecida"] = {
1214218,
},
["S03 - Item - TAQ - Paladino - Bônus de Proteção de 2P"] = {
1213410,
},
["S03 - Item - TAQ - Paladino - Bônus de Proteção de 4P"] = {
1213413,
},
["Proteção da Retidão"] = {
1213461,
},
["S03 - Item - RAQ - Paladino - Bônus de Retribuição de 3P"] = {
1213467,
},
["Atributos Vivos"] = {
1213613,
},
["S03 - Item - TAQ - Sacerdote - Bônus de Curador de 2P"] = {
1213624,
},
["S03 - Item - TAQ - Sacerdote - Bônus de Curador de 4P"] = {
1213631,
},
["S03 - Item - TAQ - Sacerdote - Bônus de Sombrio de 2P"] = {
1213675,
},
["S03 - Item - TAQ - Sacerdote - Bônus de Sombrio de 4P"] = {
1213705,
},
["S03 - Item - RAQ - Sacerdote - Bônus de Sombrio de 3P"] = {
1213708,
},
["S03 - Item - TAQ - Ladino - Bônus de Dano de 2P"] = {
1213713,
},
["S03 - Item - TAQ - Ladino - Bônus de Dano de 4P"] = {
1213714,
},
["Coluna de Luz"] = {
1213725,
},
["T03 - Item - RAQ - Ladino - Bônus de Tanque de 2P"] = {
1213754,
},
["T03 - Item - RAQ - Ladino - Bônus de Tanque de 4P"] = {
1213759,
},
["Barreira de Sangue"] = {
1213761,
1213762,
},
["S03 - Item - RAQ - Ladino - Bônus de Dano de 3P"] = {
1213763,
},
["S03 - Item - TAQ - Xamã - Bônus de Restauração de 2P"] = {
1213810,
},
["Aumentar Dano Mágico 10"] = {
1213830,
},
["S03 - Item - TAQ - Xamã - Bônus de Restauração de 4P"] = {
1213894,
},
["S03 - Item - TAQ - Xamã - Bônus de Elemental de 2P"] = {
1213900,
},
["S03 - Item - TAQ - Xamã - Bônus de Elemental de 4P"] = {
1213902,
},
["S03 - Item - TAQ - Xamã - Bônus de Aperfeiçoamento de 2P"] = {
1213910,
},
["Em Chamas"] = {
1262884,
},
["S03 - Item - TAQ - Xamã - Bônus de Aperfeiçoamento de 4P"] = {
1213918,
},
["T03 - Item - RAQ - Xamã - Bônus de Tanque de 2P"] = {
1213930,
},
["Força da Tempestade"] = {
1213934,
},
["S03 - Item - TAQ - Xamã - Bônus de Tanque de 4P"] = {
1213937,
},
["Líder da Alcateia"] = {
1213939,
},
["S03 - Item - RAQ - Xamã - Bônus de Elemental de 3P"] = {
1213957,
},
["Recarregando"] = {
1213968,
},
["Desolação"] = {
1214037,
},
["Emanações Cáusticas"] = {
1214050,
},
["Seta Cáustica"] = {
1214055,
},
["Aura Inexorável"] = {
1214070,
},
["S03 - Item - TAQ - Bruxo - Bônus de Dano de 2P"] = {
1214085,
},
["S03 - Item - TAQ - Bruxo - Bônus de Dano de 4P"] = {
1214087,
},
["Infernalista"] = {
1214088,
},
["T03 - Item - RAQ - Bruxo - Bônus de Tanque de 2P"] = {
1214091,
},
["S03 - Item - TAQ - Bruxo - Bônus de Tanque de 4P"] = {
1214095,
},
["Raio Divergente"] = {
1214136,
},
["T03 - Item - RAQ - Bruxo - Bônus de Tanque de 3P"] = {
1214151,
},
["Dor Irradiada"] = {
1214156,
},
["S03 - Item - TAQ - Guerreiro - Bônus de Dano de 2P"] = {
1214159,
},
["S03 - Item - TAQ - Guerreiro - Bônus de Tanque de 2P"] = {
1214160,
},
["S03 - Item - TAQ - Guerreiro - Bônus de Tanque de 4P"] = {
1214162,
},
["S03 - Item - TAQ - Guerreiro - Bônus de Dano de 4P"] = {
1214163,
},
["T03 - Item - RAQ - Guerreiro - Bônus de Tanque de 3P"] = {
1214165,
},
["Sedento de Sangue"] = {
1214166,
},
["Veneno Oculto II"] = {
1214168,
},
["Híbrido 189/63 de Cura/Dano Mágico"] = {
1214204,
},
["Totem da Vida"] = {
1214294,
},
["Híbrido 2/1 de Cura/Dano Mágico"] = {
1214389,
},
["Híbrido 4/2 de Cura/Dano Mágico"] = {
1214390,
},
["Híbrido 7/3 de Cura/Dano Mágico"] = {
1214391,
},
["Híbrido 9/3 de Cura/Dano Mágico"] = {
1214392,
},
["Híbrido 11/4 de Cura/Dano Mágico"] = {
1214393,
},
["Híbrido 13/5 de Cura/Dano Mágico"] = {
1214394,
},
["Híbrido 18/6 de Cura/Dano Mágico"] = {
1214395,
},
["Híbrido 20/7 de Cura/Dano Mágico"] = {
1214397,
},
["Híbrido 24/8 de Cura/Dano Mágico"] = {
1214398,
},
["Híbrido 57/19 de Cura/Dano Mágico"] = {
1214399,
},
["Híbrido 73/25 de Cura/Dano Mágico"] = {
1214400,
},
["Híbrido 79/27 de Cura/Dano Mágico"] = {
1214402,
},
["Híbrido 81/27 de Cura/Dano Mágico"] = {
1214403,
},
["Híbrido 86/29 de Cura/Dano Mágico"] = {
1214405,
},
["Híbrido 88/30 de Cura/Dano Mágico"] = {
1214406,
},
["Híbrido 92/31 de Cura/Dano Mágico"] = {
1214407,
},
["Híbrido 95/32 de Cura/Dano Mágico"] = {
1214408,
},
["Híbrido 97/32 de Cura/Dano Mágico"] = {
1214409,
},
["Híbrido 99/33 de Cura/Dano Mágico"] = {
1214410,
},
["Híbrido 101/34 de Cura/Dano Mágico"] = {
1214411,
},
["Híbrido 103/35 de Cura/Dano Mágico"] = {
1214413,
},
["Híbrido 106/35 de Cura/Dano Mágico"] = {
1214416,
},
["Híbrido 108/36 de Cura/Dano Mágico"] = {
1214417,
},
["Híbrido 110/37 de Cura/Dano Mágico"] = {
1214418,
},
["Híbrido 161/54 de Cura/Dano Mágico"] = {
1214421,
},
["Híbrido 153/51 de Cura/Dano Mágico"] = {
1214422,
},
["Híbrido 136/45 de Cura/Dano Mágico"] = {
1214427,
},
["Híbrido 120/40 de Cura/Dano Mágico"] = {
1214428,
},
["Híbrido 112/37 de Cura/Dano Mágico"] = {
1214432,
},
["Proteção Espiritual"] = {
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
["Dano da Arma 02"] = {
1214917,
},
["Dano da Arma 01"] = {
1214918,
},
["Aumentar Dano Sagrado 59"] = {
1214955,
},
["[DNT] Modify Health & Damage"] = {
1214958,
},
["[DNT] Curse of Decay"] = {
1215061,
},
["Híbrido 76/26 de Cura/Dano Mágico"] = {
1215198,
},
["Piromancia Envelhecida"] = {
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
["Compartilhar Vida"] = {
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
["Entrar em Hyjal"] = {
1215866,
1215978,
},
["Sair de Hyjal"] = {
1215867,
1215980,
},
["Essência Demoníaca Capturada"] = {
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
["Tocha Guia"] = {
1216928,
1217185,
1223311,
1223997,
},
["Escuridão Opressora"] = {
1216932,
1220972,
1220976,
},
["Híbrido 44/24 de Cura/Dano Mágico"] = {
1216971,
},
["Luz Interior"] = {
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
["Evocar Tanque de Batalha Qiraji Amarelo Impecável"] = {
1217142,
1217143,
1217144,
},
["Evocar Tanque de Batalha Qiraji Verde Impecável"] = {
1217146,
1217147,
1217148,
},
["Evocar Tanque de Batalha Qiraji Azul Impecável"] = {
1217150,
1217151,
1217152,
},
["Evocar Tanque de Batalha Qiraji Vermelho Impecável"] = {
1217154,
1217155,
1217156,
},
["Evocar Aliado Presamatos"] = {
1217161,
1217164,
},
["Desaparecimento de Aliados"] = {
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
["Visual de Permeação Vil"] = {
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
["Labareda Incontrolável"] = {
1217715,
},
["Tocha Calcinante"] = {
1217724,
},
["(DNT) Spawn Brilliant Torch"] = {
1217733,
},
["Pele Calcinada"] = {
1217844,
},
["(DNT) Cancel Kharon Auras"] = {
1217847,
},
["(DNT) Charred Skin Periodic"] = {
1217848,
},
["Alternar Objeto Bandeira do Nevoeiro de Guerra"] = {
1217852,
},
["Excomunhão"] = {
1217927,
},
["Portal para Altaforja"] = {
1217948,
},
["Portal para Darnassus"] = {
1217949,
},
["Portal para Cidade Baixa"] = {
1217950,
1330429,
},
["Portal para Orgrimmar"] = {
1217951,
1330430,
},
["Semblante Pavoroso"] = {
1217952,
},
["Esperança Desvanecente"] = {
1217959,
},
["(DNT) Remove Fading Hope"] = {
1217962,
},
["Inumar"] = {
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
["Domínio Ilimitável"] = {
1218089,
},
["Quietude"] = {
1218092,
},
["Golpes do Sinistro"] = {
1218154,
},
["(DNT) Bonus Bar Test"] = {
1218184,
},
["Infestação Aberrante"] = {
1218198,
},
["(DNT) Summon Egg"] = {
1218209,
},
["(DNT) Force Cast Egg Summon"] = {
1218210,
},
["Tecelãs Subjugadas"] = {
1218216,
1218988,
},
["Autoridade dos Ermos Gélidos"] = {
1218232,
1218271,
1218275,
1218276,
1218283,
1224428,
},
["Largando o Dedo"] = {
1218285,
},
["Conserto de Durabilidade (PT)"] = {
1218309,
},
["Cobrir com Gelo"] = {
1218352,
},
["Brandir"] = {
1221075,
},
["Conjurar Conduíte em Chamas"] = {
1218415,
},
["S03 - Item - Naxxramas - Druida - Bônus de Restauração de 2P"] = {
1218423,
},
["S03 - Item - Naxxramas - Druida - Bônus de Restauração de 4P"] = {
1218427,
},
["S03 - Item - Naxxramas - Druida - Bônus de Restauração de 6P"] = {
1218429,
},
["S03 - Item - Naxxramas - Druida - Bônus de Equilíbrio de 2P"] = {
1218443,
},
["S03 - Item - Naxxramas - Druida - Bônus de Equilíbrio de 4P"] = {
1218444,
},
["S03 - Item - Naxxramas - Druida - Bônus de Equilíbrio de 6P"] = {
1218445,
},
["S03 - Item - Naxxramas - Druida - Bônus de Feral de 2P"] = {
1218476,
},
["S03 - Item - Naxxramas - Druida - Bônus de Feral de 4P"] = {
1218477,
},
["S03 - Item - Naxxramas - Druida - Bônus de Feral de 6P"] = {
1218478,
},
["S03 - Item - Naxxramas - Druida - Bônus de Guardião de 2P"] = {
1218482,
},
["S03 - Item - Naxxramas - Druida - Bônus de Guardião de 4P"] = {
1218507,
},
["S03 - Item - Naxxramas - Druida - Bônus de Guardião de 6P"] = {
1218509,
},
["S03 - Item - Naxxramas - Caçador - Bônus de Longo Alcance de 4P"] = {
1218514,
},
["S03 - Item - Naxxramas - Caçador - Bônus de Longo Alcance de 2P"] = {
1218515,
},
["[DNT] S03 - AQ Big - Tracking Message"] = {
1218569,
},
["Precisão Crítica"] = {
1218574,
},
["S03 - Item - Naxxramas - Caçador - Bônus de Longo Alcance de 6P"] = {
1218575,
},
["[DNT] S03 - AQ Small - Trial Tracking Message"] = {
1218577,
},
["S03 - Item - Naxxramas - Caçador - Bônus de Corpo a Corpo de 2P"] = {
1218582,
},
["S03 - Item - Naxxramas - Caçador - Bônus de Corpo a Corpo de 4P"] = {
1218583,
},
["S03 - Item - Naxxramas - Caçador - Bônus de Corpo a Corpo de 6P"] = {
1218589,
},
["S03 - Item - Naxxramas - Mago - Bônus de Arcano de 2P"] = {
1218592,
},
["S03 - Item - Naxxramas - Mago - Bônus de Arcano de 4P"] = {
1218693,
},
["Overclock"] = {
1218695,
},
["S03 - Item - Naxxramas - Mago - Bônus de Arcano de 6P"] = {
1218697,
},
["S03 - Item - Naxxramas - Mago - Bônus de Dano de 4P"] = {
1218700,
},
["Conjurante"] = {
1218701,
},
["S03 - Item - Naxxramas - Mage - Damage 2P Bonus"] = {
1218993,
},
["S03 - Item - Naxxramas - Mago - Bônus de Dano de 6P"] = {
1218995,
},
["S03 - Item - Naxxramas - Paladino - Bônus de Sagrado de 2P"] = {
1219010,
},
["Escuridão Abominável"] = {
1219020,
1264366,
},
["Salto da Tecedura"] = {
1219021,
1219038,
},
["Pulverizar Cadáver"] = {
1219057,
},
["Ordens de Marcha"] = {
1219058,
1219060,
1219108,
},
["S03 - Item - Naxxramas - Paladino - Bônus de Sagrado de 4P"] = {
1219059,
},
["Pulverizado"] = {
1219066,
},
["Ordens Concluídas!"] = {
1219072,
},
["Decreto de Kharon"] = {
1219073,
},
["Circuito de Marcha!"] = {
1219085,
},
["Estrangular"] = {
1219090,
},
["Garra da Morte"] = {
1219093,
1219110,
1219111,
},
["S03 - Item - Naxxramas - Paladino - Bônus de Sagrado de 6P"] = {
1219098,
},
["Contágio Fúngico"] = {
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
["Esporos Encorajadores"] = {
1219150,
},
["Obliterar"] = {
1219176,
1219178,
1231281,
},
["S03 - Item - Naxxramas - Paladino - Bônus de Retribuição de 2P"] = {
1219189,
},
["S03 - Item - Naxxramas - Paladino - Bônus de Retribuição de 4P"] = {
1219191,
},
["S03 - Item - Naxxramas - Paladino - Bônus de Retribuição de 6P"] = {
1219193,
},
["S03 - Item - Naxxramas - Paladino - Bônus de Proteção de 2P"] = {
1219205,
},
["S03 - Item - Naxxramas - Paladino - Bônus de Proteção de 4P"] = {
1219225,
},
["S03 - Item - Naxxramas - Paladino - Bônus de Proteção de 6P"] = {
1219226,
},
["S03 - Item - Naxxramas - Sacerdote - Bônus de Curador de 2P"] = {
1219230,
},
["Olho da Mente"] = {
1219232,
},
["S03 - Item - Naxxramas - Sacerdote - Bônus de Curador de 4P"] = {
1219233,
},
["S03 - Item - Naxxramas - Sacerdote - Bônus de Curador de 6P"] = {
1219238,
},
["S03 - Item - Naxxramas - Sacerdote - Bônus de Sombrio de 2P"] = {
1219242,
},
["S03 - Item - Naxxramas - Sacerdote - Bônus de Sombrio de 4P"] = {
1219244,
},
["S03 - Item - Naxxramas - Sacerdote - Bônus de Sombrio de 6P"] = {
1219250,
},
["S03 - Item - Naxxramas - Ladino - Bônus de Dano de 2P"] = {
1219260,
},
["Sorver a Dor"] = {
1219261,
},
["Priest Racial Ability RAQ"] = {
1219274,
},
["S03 - Item - Naxxramas - Ladino - Bônus de Dano de 4P"] = {
1219286,
},
["S03 - Item - Naxxramas - Ladino - Bônus de Dano de 6P"] = {
1219293,
},
["(DNT) Sapphiron Ice Floor"] = {
1219325,
},
["Solo Congelado"] = {
1219338,
},
["Fantasma Desconhecido"] = {
1219342,
},
["S03 - Item - Naxxramas - Ladino - Bônus de Tanque de 2P"] = {
1219356,
},
["S03 - Item - Naxxramas - Ladino - Bônus de Tanque de 4P"] = {
1219358,
},
["S03 - Item - Naxxramas - Ladino - Bônus de Tanque de 6P"] = {
1219359,
},
["S03 - Item - Naxxramas - Xamã - Bônus de Restauração de 2P"] = {
1219361,
},
["(DNT) Summon Ice Floor Stalker"] = {
1219362,
},
["(DNT) Summon Frost Stalker"] = {
1219363,
},
["S03 - Item - Naxxramas - Xamã - Bônus de Restauração de 4P"] = {
1219364,
},
["S03 - Item - Naxxramas - Xamã - Bônus de Restauração de 6P"] = {
1219365,
},
["S03 - Item - Naxxramas - Xamã - Bônus de Elemental de 2P"] = {
1219367,
},
["S03 - Item - Naxxramas - Xamã - Bônus de Elemental de 4P"] = {
1219368,
},
["S03 - Item - Naxxramas - Xamã - Bônus de Elemental de 6P"] = {
1219369,
},
["S03 - Item - Naxxramas - Xamã - Bônus de Aperfeiçoamento de 2P"] = {
1219373,
1238149,
},
["S03 - Item - Naxxramas - Xamã - Bônus de Aperfeiçoamento de 4P"] = {
1219374,
},
["S03 - Item - Naxxramas - Xamã - Bônus de Aperfeiçoamento de 6P"] = {
1219376,
},
["S03 - Item - Naxxramas - Xamã - Bônus de Tanque de 2P"] = {
1219382,
},
["[DNT] Fiery Spawn"] = {
1219403,
},
["S03 - Item - Naxxramas - Xamã - Bônus de Tanque de 4P"] = {
1219413,
},
["S03 - Item - Naxxramas - Xamã - Bônus de Tanque de 6P"] = {
1219414,
},
["S03 - Item - Naxxramas - Bruxo - Bônus de Dano de 2P"] = {
1219421,
},
["S03 - Item - Naxxramas - Bruxo - Bônus de Dano de 4P"] = {
1219423,
},
["S03 - Item - Naxxramas - Bruxo - Bônus de Dano de 6P"] = {
1219462,
},
["S03 - Item - Naxxramas - Bruxo - Bônus de Tanque de 2P"] = {
1219474,
},
["S03 - Item - Naxxramas - Bruxo - Bônus de Tanque de 4P"] = {
1219476,
},
["S03 - Item - Naxxramas - Bruxo - Bônus de Tanque de 6P"] = {
1219479,
},
["S03 - Item - Naxxramas - Guerreiro - Bônus de Dano de 2P"] = {
1219481,
},
["S03 - Item - Naxxramas - Guerreiro - Bônus de Dano de 4P"] = {
1219483,
},
["S03 - Item - Naxxramas - Guerreiro - Bônus de Dano de 6P"] = {
1219486,
},
["Evocar Halanox"] = {
1219487,
},
["S03 - Item - Naxxramas - Guerreiro - Bônus de Proteção de 2P"] = {
1219540,
},
["S03 - Item - Naxxramas - Guerreiro - Bônus de Proteção de 4P"] = {
1219543,
},
["S03 - Item - Naxxramas - Guerreiro - Bônus de Proteção de 6P"] = {
1219544,
},
["Sobrepor Desaparecimento de Aliados"] = {
1219623,
},
["Deslizar"] = {
1219682,
},
["Colisão Glacial"] = {
1219728,
1219729,
1219732,
},
["Alma do Estrategista"] = {
1219956,
1219957,
1220102,
1220103,
},
["Alma do Veterano de Guerra"] = {
1219958,
1219959,
},
["Alma do Preditor de Batalhas"] = {
1219960,
1219961,
},
["Alma do Sanguinário"] = {
1219962,
1219963,
},
["Alma do Titã"] = {
1219964,
1219965,
},
["Alma do Destruidor"] = {
1219966,
1219967,
},
["Alma do Ata-morte"] = {
1219968,
1219969,
},
["Alma do Sanguinista"] = {
1219970,
1219971,
},
["Alma do Bloqueador Imaculado"] = {
1219972,
1219973,
1220180,
1220181,
},
["Alma do Selvagem"] = {
1219974,
1219975,
},
["Alma da Hostilidade"] = {
1219976,
1219977,
},
["Alma do Defletor"] = {
1219978,
1219979,
},
["Alma do Vingador"] = {
1219980,
1219981,
},
["Alma do Incessante"] = {
1219982,
1219983,
},
["Alma do Arauto do Trovão"] = {
1219984,
1219985,
},
["Alma da Sentinela"] = {
1219986,
1219987,
},
["[DNT] Torch Bearer Tracker"] = {
1219761,
},
["Alma do Canhoto"] = {
1219988,
1219989,
},
["Alma do Gladiador"] = {
1219990,
1219991,
},
["Alma do Tremor Secundário"] = {
1219992,
1219993,
},
["Alma do Evasivo"] = {
1219994,
1219995,
},
["Alma do Toxicologista"] = {
1219996,
1219997,
},
["Alma do Carrasco"] = {
1219998,
1219999,
},
["Alma do Oportunista"] = {
1220000,
1220001,
},
["Alma do Açougueiro"] = {
1220002,
1220003,
},
["Alma do Fantasma"] = {
1220004,
1220005,
},
["Alma do Biltre"] = {
1220006,
1220007,
},
["Alma do Caçador de Emoções"] = {
1220008,
1220009,
},
["Alma do Sábio da Estocada"] = {
1220010,
1220011,
},
["Alma do Espreitador"] = {
1220012,
1220013,
},
["Alma do Eficiente"] = {
1220014,
1220015,
},
["Alma do Malabarista de Facas"] = {
1220016,
1220017,
},
["Alma do Mestre das Sombras"] = {
1220018,
1220019,
},
["Alma do Equilibrista"] = {
1220020,
1220021,
},
["Alma do Brigão de Prontidão"] = {
1220022,
1220024,
},
["Alma do Faixa Preta"] = {
1220023,
1220025,
},
["Alma do Esgrimista"] = {
1220026,
1220027,
},
["Alma do Espadachim"] = {
1220028,
1220029,
},
["Alma do Sedento de Sangue"] = {
1220030,
1220031,
},
["Alma do Transfusor"] = {
1220032,
1220033,
},
["Alma do Refinado"] = {
1220034,
1220036,
1220108,
1220109,
1220198,
1220199,
1220264,
1220265,
},
["Alma do Dizimador"] = {
1220035,
1220037,
},
["Alma do Arauto da Podridão"] = {
1220038,
1220039,
},
["Alma do Malevolente"] = {
1220040,
1220041,
},
["Alma do Sombramante"] = {
1220042,
1220043,
},
["Alma do Emissário do Caos"] = {
1220044,
1220045,
},
["Alma do Incendiário"] = {
1220046,
1220047,
},
["Alma do Pastor Infernal"] = {
1220048,
1220049,
},
["Alma do Lorde-demônio"] = {
1220050,
1220051,
},
["Alma do Exorcista Demoníaco"] = {
1220052,
1220053,
},
["Alma do Aflito"] = {
1220054,
1220055,
},
["Alma do Flamespectro"] = {
1220056,
1220057,
},
["Alma do Devorador de Carne"] = {
1220058,
1220059,
},
["Alma do Abissal"] = {
1220060,
1220061,
},
["Alma do Caosnato"] = {
1220062,
1220063,
},
["Alma da Lâmina Umbrática"] = {
1220064,
1220065,
},
["Alma do Ritualista"] = {
1220066,
1220067,
},
["Alma do Dissemina-dor"] = {
1220068,
1220069,
},
["Alma do Enganador"] = {
1220070,
1220071,
},
["Alma do Rapinante"] = {
1220072,
1220073,
},
["Alma do Atirador de Elite"] = {
1220074,
1220075,
},
["Alma do Caçador de Perigo"] = {
1220076,
1220077,
},
["Alma do Alternador"] = {
1220078,
1220079,
},
["Alma do Toxinologista"] = {
1220080,
1220081,
},
["Alma do Caçador de Recompensas"] = {
1220082,
1220083,
},
["Alma do Atirador Truqueiro"] = {
1220084,
1220085,
},
["Alma do Tratador de Feras"] = {
1220086,
1220087,
},
["Alma do Mestre dos Cães"] = {
1220088,
1220089,
},
["Alma do Domador Alfa"] = {
1220090,
1220091,
},
["Alma do Guarda-caça"] = {
1220092,
1220093,
},
["Alma do Retaliador"] = {
1220094,
1220095,
},
["Alma dos Ecos"] = {
1220096,
1220097,
},
["Alma do Açoitador Letal"] = {
1220098,
1220099,
},
["Alma do Cineticista"] = {
1220100,
1220101,
},
["Alma do Golpeador Mortal"] = {
1220104,
1220105,
},
["Alma do Curador Apressado"] = {
1220106,
1220107,
},
["Alma do Celebrante"] = {
1220110,
1220111,
},
["Alma do Fiel"] = {
1220112,
1220113,
},
["Alma do Fortuito"] = {
1220114,
1220115,
},
["Alma do Ressonante"] = {
1220116,
1220117,
},
["Alma do Devoto"] = {
1220118,
1220119,
},
["Alma do Arcebispo"] = {
1220120,
1220121,
},
["Alma do Penitente"] = {
1220122,
1220123,
},
["Alma do Guardião de Almas"] = {
1220124,
1220125,
},
["Alma do Andarilho do Crepúsculo"] = {
1220126,
1220127,
},
["Alma do Rompe-mentes"] = {
1220128,
1220129,
},
["Alma do Causamortis"] = {
1220130,
1220131,
},
["Alma da Fonte Espiritual"] = {
1220132,
1220133,
},
["Alma do Zelote"] = {
1220134,
1220135,
},
["Alma do Profanador Inabalável"] = {
1220136,
1220137,
},
["Alma do Desdenhador"] = {
1220138,
1220139,
},
["Alma do Pestífero"] = {
1220140,
1220141,
},
["Alma do Reverberante"] = {
1220142,
1220143,
},
["Alma do Cronocurador"] = {
1220144,
1220145,
},
["Alma do Anseio Temporal"] = {
1220146,
1220147,
},
["Alma do Precognitivo"] = {
1220148,
1220149,
},
["Alma do Arcanista"] = {
1220150,
1220151,
},
["Alma do Zelador Eterno"] = {
1220152,
1220153,
},
["Alma do Mesmerizador"] = {
1220154,
1220155,
},
["Alma do Molda-defesa"] = {
1220156,
1220157,
},
["Alma das Garras do Inverno"] = {
1220158,
1220159,
},
["Alma do Criomante"] = {
1220160,
1220161,
},
["Alma do Conjurante"] = {
1220162,
1220163,
},
["Alma do Elementalista"] = {
1220164,
1220165,
},
["Alma do Armoreiro Mágico"] = {
1220166,
1220167,
},
["Alma do Archótius"] = {
1220168,
1220169,
},
["Alma da Convergência Ardente"] = {
1220170,
1220171,
},
["Alma da Chama Perpétua"] = {
1220172,
1220173,
},
["Alma do Piromaníaco"] = {
1220174,
1220175,
},
["Alma do Incendiante"] = {
1220176,
1220177,
},
["Alma do Ateador"] = {
1220178,
1220179,
},
["Alma do Protetor da Luz"] = {
1220182,
1220183,
},
["Alma do Defensor Radiante"] = {
1220184,
1220185,
},
["Alma do Porta-escudo"] = {
1220186,
1220187,
},
["Alma do Bastião"] = {
1220188,
1220189,
},
["Alma do Julgador"] = {
1220190,
1220191,
},
["Alma do Blindado"] = {
1220192,
1220193,
},
["Alma do Guardião"] = {
1220194,
1220195,
},
["Alma do Pacificador"] = {
1220196,
1220197,
},
["Alma do Exemplar"] = {
1220200,
1220201,
},
["Alma do Inquisidor"] = {
1220202,
1220203,
},
["Alma do Soberano"] = {
1220204,
1220205,
},
["Alma do Dominus"] = {
1220206,
1220207,
},
["Alma do Vindicante"] = {
1220208,
1220209,
},
["Alma do Altruísta"] = {
1220210,
1220211,
},
["Alma do Juiz"] = {
1220212,
1220213,
},
["Alma do Porta-selos"] = {
1220214,
1220215,
},
["Alma do Justicar"] = {
1220216,
1220217,
},
["Alma do Judicante"] = {
1220218,
1220219,
},
["Alma do Ascendente"] = {
1220220,
1220221,
},
["Alma do Retribuidor"] = {
1220222,
1220223,
},
["Alma do Excomungador"] = {
1220224,
1220225,
},
["Alma do Arauto da Luz"] = {
1220226,
1220227,
},
["Alma do Exilado"] = {
1220228,
1220229,
},
["Alma do Templário"] = {
1220230,
1220231,
},
["Alma do Andarilho do Vento"] = {
1220232,
1220233,
},
["Alma do Mestre do Escudo"] = {
1220234,
1220235,
},
["Alma do Protetor Totêmico"] = {
1220236,
1220237,
},
["Alma do Amortecedor de Choques"] = {
1220238,
1220239,
},
["Alma do Baluarte Espiritual"] = {
1220240,
1220241,
},
["Alma do Arauto da Voragem"] = {
1220242,
1220243,
},
["Alma do Andarilho da Lava"] = {
1220244,
1220245,
},
["Alma do Verdadeiro Alfa"] = {
1220246,
1220247,
},
["Alma do Guardião de Totem"] = {
1220248,
1220249,
},
["Alma dos Ancestrais"] = {
1220250,
1220251,
},
["Alma do Tece-espíritos"] = {
1220252,
1220253,
},
["Alma do Andarilho da Água"] = {
1220254,
1220255,
},
["Alma do Domador de Tempestades"] = {
1220256,
1220257,
},
["Alma do Vidente Elemental"] = {
1220258,
1220259,
},
["Alma do Vitalista"] = {
1220260,
1220261,
},
["Alma do Anjo da Cura"] = {
1220262,
1220263,
},
["Alma do Chefe"] = {
1220266,
1220267,
},
["Alma do Enfurecido"] = {
1220268,
1220269,
},
["Alma do Rompe-procelas"] = {
1220270,
1220271,
},
["Alma da Tormenta"] = {
1220272,
1220273,
},
["Alma do Esmagador Sísmico"] = {
1220274,
1220275,
},
["Alma do Flamarauto"] = {
1220276,
1220277,
},
["Alma do Vulcão"] = {
1220278,
1220280,
},
["Alma das Chamas Enraivecidas"] = {
1220279,
1220281,
},
["Alma do Mestre Elemental"] = {
1220282,
1220283,
},
["Alma do Nativo"] = {
1220284,
1220285,
},
["Alma do Espírito-guia"] = {
1220286,
1220287,
},
["Alma do Ancião"] = {
1220288,
1220289,
},
["Alma dos Elementos"] = {
1220291,
1220292,
},
["Alma do Sábio da Lava"] = {
1220293,
1220294,
},
["Alma do Guardião Ancestral"] = {
1220295,
1220296,
},
["Alma do Corrompido"] = {
1220297,
1220298,
},
["Alma da Pata Gentil"] = {
1220299,
1220300,
},
["Alma do Feroz"] = {
1220301,
1220302,
},
["Alma do Translocador"] = {
1220303,
1220304,
},
["Alma do Territorial"] = {
1220305,
1220306,
},
["Alma da Fera"] = {
1220307,
1220308,
},
["Alma do Lacerador"] = {
1220310,
1220311,
},
["Alma do Furioso"] = {
1220312,
1220313,
},
["Alma do Destroçador"] = {
1220314,
1220315,
},
["Alma do Inervador"] = {
1220316,
1220317,
},
["Alma do Alimentador"] = {
1220318,
1220319,
},
["Alma do Tranquilo"] = {
1220320,
1220321,
},
["Alma do Andassonho"] = {
1220322,
1220323,
},
["Alma da Mantenedora do Bosque"] = {
1220324,
1220325,
},
["Alma do Sábio Emplumado"] = {
1220326,
1220327,
},
["Alma do Vidente Benevolente"] = {
1220328,
1220329,
},
["Alma do Tece-vidas"] = {
1220330,
1220331,
},
["Alma do Iluminador"] = {
1220332,
1220333,
},
["Alma dos Instintos Predatórios"] = {
1220334,
1220335,
},
["Alma do Estripador"] = {
1220336,
1220337,
},
["Alma da Garra"] = {
1220338,
1220339,
},
["Alma do Orgulhoso"] = {
1220340,
1220341,
},
["Alma do Bárbaro"] = {
1220342,
1220343,
},
["Alma do Frenético"] = {
1220344,
1220345,
},
["Alma do Dessangrador"] = {
1220346,
1220347,
},
["Alma do Guardião dos Espinhos"] = {
1220348,
1220349,
},
["Alma do Lunático"] = {
1220350,
1220351,
},
["Alma do Arauto Estelar"] = {
1220352,
1233551,
},
["Alma da Noite"] = {
1220354,
1220355,
},
["Alma dos Guardiões"] = {
1220356,
1220357,
},
["Alma do Irascível"] = {
1220358,
1220359,
},
["Alma do Gracioso"] = {
1220360,
1220361,
},
["Alma do Ascendente Astral"] = {
1220362,
1220363,
},
["Alma do Evocador de Cometas"] = {
1220364,
1220365,
},
["Alma da Floresta"] = {
1220366,
1220367,
},
["Alma de Aptidão Animalesca"] = {
1220368,
1220369,
},
["Gravura Anímica"] = {
1219955,
},
["Decifrar"] = {
1220400,
1220401,
1220434,
1220435,
1220436,
1220437,
1220438,
1220439,
},
["Dano Aumentado 1"] = {
1220422,
},
["Dano Aumentado 3"] = {
1220423,
},
["Dano Aumentado 4"] = {
1220424,
},
["Dano Aumentado 5"] = {
1220425,
},
["Dano Aumentado 6"] = {
1220426,
},
["Dano Aumentado 7"] = {
1220428,
},
["Dano Aumentado 8"] = {
1220429,
},
["Dano Aumentado 9"] = {
1220430,
},
["Dano Aumentado 10"] = {
1220432,
},
["Conhecimento Desvanecente"] = {
1220534,
},
["Híbrido 179/60 de Cura/Dano Mágico"] = {
1220540,
},
["Evocar Demônios"] = {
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
["Crítico Aumentado 1%"] = {
1220596,
},
["Híbrido 300/150 de Cura/Dano Mágico"] = {
1220653,
1220756,
},
["Aceleração de Feitiço"] = {
1220654,
1220655,
1220656,
1220657,
1220658,
},
["Impacto Uivante"] = {
1220680,
},
["Híbrido 198/66 de Cura/Dano Mágico"] = {
1220700,
},
["Cavalgantes Negros Velozes"] = {
1220901,
1220902,
1220903,
},
["Híbrido 239/80 de Cura/Dano Mágico"] = {
1220741,
},
["Campo de Gelo"] = {
1220884,
1222946,
},
["Pegar Tocha"] = {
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
["Exército dos Mortos"] = {
1220915,
1220916,
},
["(DNT) Army of the Dead Spawn"] = {
1220917,
},
["Esperança Definhante"] = {
1220918,
},
["Sopro Necrótico"] = {
1220919,
1220925,
},
["(DNT) Create Dwindling Hope Area Trigger"] = {
1220923,
},
["Véu Fantasma"] = {
1220930,
1220931,
1220934,
},
["Investida Etérea"] = {
1220935,
1220936,
1220937,
1220939,
1220940,
},
["Ceifar Almas"] = {
1220941,
1220942,
1220943,
1220944,
},
["Alma Estilhaçada"] = {
1220945,
1220946,
1220947,
},
["Maldição Enluarada"] = {
1220948,
1220949,
1220950,
1220951,
},
["Perseguição Sanguissedenta"] = {
1220952,
1220953,
1220954,
1220955,
},
["Bote Implacável"] = {
1220956,
1220957,
1220958,
},
["Ultravisão"] = {
1220971,
},
["Visão de Baixa Luminosidade"] = {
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
["Gerar Aranita"] = {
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
["Feitiço de Praga Sorrateira"] = {
1221287,
},
["Leave - DNT"] = {
1221312,
},
["(DNT) Bubble Visual"] = {
1221322,
},
["Evocar Filhotes de Aranha"] = {
1221327,
1221328,
},
["Ícor Ardente"] = {
1221329,
1221330,
1221332,
},
["(DNT) Force Drowned Emote"] = {
1221336,
},
["Camuflagem Meia-boca"] = {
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
["Potencializar Distrito dos Aracnídeos"] = {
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
["Espada Misteriosa"] = {
1221584,
},
["[DNT] Relic 1 Activated"] = {
1221585,
},
["Foice Misteriosa"] = {
1221586,
},
["[DNT] Relic 2 Activated"] = {
1221587,
},
["Cajado Misterioso"] = {
1221588,
},
["[DNT] Relic 3 Activated"] = {
1221589,
},
["Teias Ardentes"] = {
1221731,
1222158,
},
["Mordida do Mímico"] = {
1221750,
1221762,
1221766,
1221782,
},
["[DNT] Blossoming"] = {
1221795,
},
["Luz Estelar Florescente"] = {
1221796,
},
["No Interior da Luz Estelar"] = {
1221797,
},
["Destruição de Pedregulho"] = {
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
["Decomposição Rápida"] = {
1222430,
},
["(DNT) Plague Orb Goo Visuals"] = {
1222476,
},
["(DNT) Torch Detector"] = {
1222809,
1222814,
},
["Gerar Feitiço"] = {
1222886,
},
["Atormentado"] = {
1222934,
},
["Apito"] = {
1222937,
},
["[DNT] Summon Fire"] = {
1222940,
},
["Aumento do Dano ao Longo do Tempo"] = {
1222975,
1222976,
1222977,
1222995,
1222996,
},
["(DNT) Remove Guiding Torchlight"] = {
1222982,
},
["Doente"] = {
1223009,
},
["Concentração Xamanística"] = {
1223030,
},
["Ataque da Tempestade Aprimorado"] = {
1223031,
},
["Chave-mestra"] = {
1223032,
},
["Atenção Plena"] = {
1223033,
},
["Consonância do Desafiante"] = {
1223037,
},
["[DNT] Protected from Darkness"] = {
1223046,
1235793,
},
["Majestade da Natureza"] = {
1223082,
},
["Esplendor da Natureza"] = {
1223083,
},
["Instinto Natural"] = {
1223242,
},
["Rasgar e Despedaçar"] = {
1223246,
},
["Crítico Aumentado 3 - Todos"] = {
1223262,
},
["Armas de Haste Aumentadas"] = {
1223263,
},
["Rir"] = {
1223267,
},
["Espada"] = {
1223278,
},
["Santificação +2"] = {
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
["Punhos Furiosos"] = {
1223460,
},
["(DNT) Cancel Scorching Torchlight Aura"] = {
1223476,
},
["[DNT] Find Buzzkettle"] = {
1223657,
},
["Matador de Mortos-vivos 198"] = {
1223687,
},
["Fogo Focalizado"] = {
1223755,
1242139,
},
["A Fera Interior"] = {
1223758,
},
["Colete Gélido"] = {
1223768,
},
[" Colete Gélido"] = {
1223769,
},
["Luvas Gélidas"] = {
1223770,
},
[" Luvas Gélidas"] = {
1223771,
},
["Pulsos Gélidos"] = {
1223772,
},
[" Pulsos Gélidos"] = {
1223773,
},
[" Manoplas de Escama Gelada"] = {
1223777,
},
[" Peitoral da Perdição Gélida"] = {
1223788,
},
["[DNT] Summon Disease"] = {
1223805,
},
["Suprimentos Suspeitos"] = {
1223914,
},
["Santificação +1"] = {
1223973,
},
["Mira Cuidadosa"] = {
1223984,
},
["Recuperação Veloz"] = {
1223987,
1242512,
},
["(DNT) Kharon Death Throes"] = {
1224068,
},
["(DNT) Destroy Glacial Fetters"] = {
1224101,
},
["Despertar"] = {
1224120,
},
["[DNT] Dark Rider Charge"] = {
1224313,
},
["[DNT] Grasping Spirits"] = {
1224316,
},
["Luz Santificada"] = {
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
["Divindade"] = {
1224692,
},
["Dever Sagrado"] = {
1224697,
},
["Feridas Perfurantes"] = {
1224716,
},
["Truques Sujos"] = {
1224782,
},
["[DNT] Opera Relic Consume"] = {
1224905,
},
["[DNT] Wiggling Spider Light"] = {
1224919,
},
["Disciplinas Gêmeas"] = {
1225132,
},
["Açoite Mental Aprimorado"] = {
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
["Imprecação"] = {
1225177,
},
["Energias Demoníacas"] = {
1225214,
},
["Caçador Vil Aprimorado"] = {
1225217,
},
["Pele Derretida"] = {
1225220,
},
["Ruína Devastadora"] = {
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
["Evocar Tempesto Enfurecido"] = {
1225420,
},
["(DNT) Necrotic Aura Warning"] = {
1225425,
1225430,
},
["Coração da Ruína"] = {
1225429,
},
["Colheita Farta"] = {
1225435,
},
["[DNT] Improved Resolve"] = {
1225442,
},
["Hora Extra"] = {
1225451,
},
["Mestre das Iscas"] = {
1225455,
},
["Bônus de Desempenho"] = {
1225456,
},
["Mestre Chef"] = {
1225457,
},
["Pechincha"] = {
1225459,
},
["Optimization - NYI"] = {
1225460,
},
["Salvaging - NYI"] = {
1225461,
},
["Meticulosidade"] = {
1225465,
},
["Mestre do Forrageamento"] = {
1225468,
},
["Estudo Dedicado"] = {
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
["Essência da Inovação"] = {
1225470,
},
["Emoção da Aventura"] = {
1225472,
1261483,
},
["Talento é para quem tem"] = {
1225474,
},
["Medicina de Campo"] = {
1225475,
},
["Nível Alto de Alerta"] = {
1225477,
},
["Bem Descansado"] = {
1225478,
},
["Guia de Campo"] = {
1225479,
},
["Diplomata"] = {
1225485,
},
["Vespeiro"] = {
1225486,
},
["Estômago de Ferro"] = {
1225487,
},
["Voador Frequente"] = {
1225490,
},
["Mestre da Natação"] = {
1225491,
},
["Banco Pessoal"] = {
1225493,
1261854,
},
["Segundo Lar"] = {
1225494,
1262044,
1262050,
},
["Reforçar"] = {
1225497,
},
["Montar"] = {
1225498,
},
["Glutão"] = {
1225499,
},
["Rápida e Mortal"] = {
1225500,
1262229,
},
["Por Grande Honra"] = {
1225501,
},
["Permanência"] = {
1225502,
},
["Economia de Reagentes"] = {
1225503,
},
["A Poção que Desce Redondo"] = {
1225504,
},
["Recuperação Ligeira"] = {
1225505,
1262775,
},
["Herói Conquistador"] = {
1225506,
},
["Segunda Chance"] = {
1225508,
},
["Adaptabilidade"] = {
1225509,
},
["Achar Goblin Estronts"] = {
1225700,
},
["1.50 Sound - Sound Squisher - Interior Zone Tone Obliterator"] = {
1225719,
},
["Confronto com Balnazzar - Sucesso"] = {
1225924,
},
["Gambiarra: Teleporte"] = {
1225960,
},
["Gambiarra: Aceleração Nitrosa"] = {
1225987,
1225994,
},
["Gambiarra: Deslocamento Magnético"] = {
1226007,
1226013,
1226022,
},
["S03 - Item - Enclave Escarlate - Druida - Bônus de Restauração de 2P"] = {
1226032,
},
["S03 - Item - Enclave Escarlate - Druida - Bônus de Restauração de 4P"] = {
1226040,
},
["S03 - Item - Enclave Escarlate - Druida - Bônus de Restauração de 6P"] = {
1226044,
},
["Desmagnetizado"] = {
1226045,
},
["S03 - Item - Enclave Escarlate - Druida - Bônus de Equilíbrio de 2P"] = {
1226092,
},
["S03 - Item - Enclave Escarlate - Druida - Bônus de Equilíbrio de 4P"] = {
1226103,
},
["S03 - Item - Enclave Escarlate - Druida - Bônus de Equilíbrio de 6P"] = {
1226108,
},
["S03 - Item - Enclave Escarlate - Druida - Bônus de Feral de 2P"] = {
1226109,
},
["Cheiro de Sangue"] = {
1226113,
},
["S03 - Item - Enclave Escarlate - Druida - Bônus de Feral de 4P"] = {
1226116,
},
["S03 - Item - Scarlet Enclave - Druid - Feral 6P Bonus Trigger"] = {
1226118,
},
["S03 - Item - Enclave Escarlate - Druida - Bônus de Feral de 6P"] = {
1226119,
},
["S03 - Item - Enclave Escarlate - Druida - Bônus de Guardião de 2P"] = {
1226121,
},
["S03 - Item - Enclave Escarlate - Druida - Bônus de Guardião de 4P"] = {
1226125,
},
["S03 - Item - Enclave Escarlate - Druida - Bônus de Guardião de 6P"] = {
1226126,
},
["Ímpeto Selvagem"] = {
1226127,
},
["S03 - Item - Enclave Escarlate - Caçador - Bônus de Longo Alcance de 2P"] = {
1226132,
},
["Tiro Perverso"] = {
1226136,
},
["S03 - Item - Enclave Escarlate - Caçador - Bônus de Longo Alcance de 4P"] = {
1226137,
},
["S03 - Item - Enclave Escarlate - Caçador - Bônus de Longo Alcance de 6P"] = {
1226138,
},
["Transportador Semisseguro: Nova Avalon"] = {
1226217,
},
["[DNT] Clear Charges"] = {
1226300,
},
["S03 - Item - Enclave Escarlate - Caçador - Bônus de Corpo a Corpo 2P"] = {
1226340,
},
["Cipó Corrompido"] = {
1226343,
},
["Velocidade Insana"] = {
1226357,
},
["S03 - Item - Enclave Escarlate - Caçador - Bônus de Corpo a Corpo de 4P"] = {
1226359,
},
["S03 - Item - Enclave Escarlate - Caçador - Bônus de Corpo a Corpo de 6P"] = {
1226365,
},
["Curatividade Temporal"] = {
1226377,
},
["S03 - Item - Scarlet Enclave - Mage - Healer 6P Bonus"] = {
1226378,
},
["Maçã"] = {
1226388,
},
["Direcionamento Arcano"] = {
1226406,
},
["S03 - Item - Scarlet Enclave - Mage - Healer 2P Bonus"] = {
1226407,
},
["Âncora Temporal"] = {
1226414,
},
["S03 - Item - Scarlet Enclave - Mage - Healer 4P Bonus"] = {
1226415,
},
["S03 - Item - Enclave Escarlate - Mago - Bônus de Dano de 2P"] = {
1226423,
},
["S03 - Item - Scarlet Enclave - Mage - Damage 6P Bonus"] = {
1226432,
},
["S03 - Item - Scarlet Enclave - Mage - Damage 4P Bonus"] = {
1226446,
},
["Emergência"] = {
1226451,
},
["S03 - Item - Enclave Escarlate - Paladino - Bônus de Sagrado de 2P"] = {
1226452,
},
["S03 - Item - Enclave Escarlate - Paladino - Bônus de Sagrado de 4P"] = {
1226454,
},
["Caridade"] = {
1226455,
},
["S03 - Item - Enclave Escarlate - Paladino - Bônus de Sagrado de 6P"] = {
1226459,
},
["S03 - Item - Enclave Escarlate - Paladino - Bônus de Retribuição de 2P"] = {
1226460,
},
["S03 - Item - Enclave Escarlate - Paladino - Bônus de Retribuição de 4P"] = {
1226462,
},
["S03 - Item - Enclave Escarlate - Paladino - Bônus de Retribuição de 6P"] = {
1226463,
},
["Templário"] = {
1226464,
1240574,
},
["Escudo Íntegro"] = {
1226466,
},
["S03 - Item - Enclave Escarlate - Paladino - Bônus de Proteção de 2P"] = {
1226467,
},
["S03 - Item - Enclave Escarlate - Paladino - Bônus de Proteção de 4P"] = {
1226477,
},
["S03 - Item - Enclave Escarlate - Paladino - Bônus de Proteção de 6P"] = {
1226479,
},
["S03 - Item - Enclave Escarlate - Sacerdote - Bônus de Curador de 2P"] = {
1226499,
},
["S03 - Item - Scarlet Enclave - Priest - Healer 6P Bonus"] = {
1226501,
},
["Barril de Peixe"] = {
1226529,
},
["Atirar Peixe"] = {
1226534,
},
["Evocar Peixe"] = {
1226537,
},
["S03 - Item - Scarlet Enclave - Priest - Healer 4P Bonus"] = {
1226565,
},
["S03 - Item - Enclave Escarlate - Sacerdote - Bônus de Sombra de 2P"] = {
1226585,
},
["S03 - Item - Enclave Escarlate - Sacerdote - Bônus de Sombra de 4P"] = {
1226591,
},
["S03 - Item - Enclave Escarlate - Sacerdote - Bônus de Sombra de 6P"] = {
1226595,
},
["(DNT) Sword With Stone - Stone Visual"] = {
1226780,
},
["(DNT) Transform Caladboulder"] = {
1226833,
1237375,
},
["S03 - Item - Enclave Escarlate - Ladino - Bônus de Dano de 2P"] = {
1226843,
},
["Combo!"] = {
1226868,
},
["S03 - Item - Enclave Escarlate - Ladino - Bônus de Dano de 4P"] = {
1226869,
},
["S03 - Item - Enclave Escarlate - Ladino - Bônus de Dano de 6P"] = {
1226871,
},
["S03 - Item - Enclave Escarlate - Ladino - Bônus de Tanque de 2P"] = {
1226874,
},
["S03 - Item - Enclave Escarlate - Ladino - Bônus de Tanque de 4P"] = {
1226882,
},
["S03 - Item - Enclave Escarlate - Ladino - Bônus de Tanque de 6P"] = {
1226956,
},
["Leve Feito Borboleta, Ferroa Feito Abelha"] = {
1226957,
},
["S03 - Item - Enclave Escarlate - Xamã - Bônus de Elemental de 2P"] = {
1226961,
},
["S03 - Item - Enclave Escarlate - Xamã - Bônus de Elemental de 4P"] = {
1226977,
},
["S03 - Item - Enclave Escarlate - Xamã - Bônus de Elemental de 6P"] = {
1226978,
},
["S03 - Item - Enclave Escarlate - Xamã - Bônus de Aperfeiçoamento de 2P"] = {
1226984,
},
["S03 - Item - Enclave Escarlate - Xamã - Bônus de Aperfeiçoamento de 4P"] = {
1226986,
},
["S03 - Item - Enclave Escarlate - Xamã - Bônus de Aperfeiçoamento de 6P"] = {
1226997,
},
["Vulto Maculado pela Vileza"] = {
1227024,
},
["S03 - Item - Enclave Escarlate - Xamã - Bônus de Restauração de 2P"] = {
1227093,
},
["S03 - Item - Enclave Escarlate - Xamã - Bônus de Restauração de 4P"] = {
1227099,
},
["S03 - Item - Enclave Escarlate - Xamã - Bônus de Restauração de 6P"] = {
1227111,
},
["[DNT] Lifebloom Instant Heal Tracker"] = {
1227128,
},
["S03 - Item - Enclave Escarlate - Xamã - Bônus de Tanque de 2P"] = {
1227153,
},
["S03 - Item - Enclave Escarlate - Xamã - Bônus de Tanque de 4P"] = {
1227159,
},
["S03 - Item - Enclave Escarlate - Xamã - Bônus de Tanque de 6P"] = {
1227164,
},
["S03 - Item - Enclave Escarlate - Bruxo - Bônus de Dano de 2P"] = {
1227175,
},
["Queimar"] = {
1227177,
},
["S03 - Item - Enclave Escarlate - Bruxo - Bônus de Dano de 4P"] = {
1227186,
},
["S03 - Item - Enclave Escarlate - Bruxo - Bônus de Dano de 6P"] = {
1227196,
},
["Perversão"] = {
1227200,
},
["S03 - Item - Enclave Escarlate - Bruxo - Bônus de Tanque de 4P"] = {
1227204,
},
["S03 - Item - Enclave Escarlate - Bruxo - Bônus de Tanque de 2P"] = {
1227214,
},
["S03 - Item - Enclave Escarlate - Bruxo - Bônus de Tanque de 6P"] = {
1227228,
},
["S03 - Item - Enclave Escarlate - Guerreiro - Bônus de Dano de 2P"] = {
1227231,
},
["S03 - Item - Enclave Escarlate - Guerreiro - Bônus de Dano de 4P"] = {
1227232,
},
["S03 - Item - Enclave Escarlate - Guerreiro - Bônus de Dano de 6P"] = {
1227234,
},
["S03 - Item - Enclave Escarlate - Guerreiro - Bônus de Proteção de 2P"] = {
1227237,
},
["S03 - Item - Enclave Escarlate - Guerreiro - Bônus de Proteção de 4P"] = {
1227242,
},
["S03 - Item - Enclave Escarlate - Guerreiro - Bônus de Proteção de 6P"] = {
1227245,
},
["Retirar a Espada"] = {
1227298,
1227309,
1227358,
1227368,
},
["Título de Sócio VIP do Clube Granfa"] = {
1227343,
},
["Vultos da Escuridão"] = {
1227406,
},
["Erradicação"] = {
1227417,
},
["Ossos de Kodo"] = {
1227509,
},
["Play Camera Grab Scene (DNT)"] = {
1227592,
},
["Play Timeline Scene (DNT)"] = {
1227593,
},
["Mergulho Santificado"] = {
1227696,
1227879,
},
["Poder de Menethil"] = {
1227820,
},
["Disparar Flecha"] = {
1227887,
},
["Luz do Ritual"] = {
1228007,
},
["Cremação"] = {
1228044,
1228046,
},
["Ciclo de Habilidades de Beatrix - Passo 01"] = {
1228129,
},
["Ciclo de Habilidades de Beatrix - Passo 02"] = {
1228130,
},
["Ciclo de Habilidades de Beatrix - Passo 03"] = {
1228131,
},
["Ciclo de Habilidades de Beatrix - Passo 04"] = {
1228134,
},
["Cápsula Explosiva"] = {
1228298,
1228304,
},
["Golpe Duplo"] = {
1228366,
},
["Derramamento de Óleo"] = {
1228372,
1228373,
1228374,
},
["Pavio Aceso"] = {
1228375,
},
["Dormindo"] = {
1228431,
1311984,
},
["(DNT) Power Bar Manager"] = {
1228479,
},
["Aura da Nêmesis"] = {
1228664,
},
["Fingir de Morto Permanente (Ajudantes Escarlates)"] = {
1229007,
},
["Amizade com Chorrinho"] = {
1229045,
},
["Bote"] = {
1229228,
1258520,
1264548,
},
["Conflagração Divina"] = {
1229272,
1229275,
1229370,
1229396,
},
["Forjando a Lâmina"] = {
1229337,
},
["Dawnwoven Fabric Proc [DNT]"] = {
1229374,
},
["[DNT] Tim's Test Visual"] = {
1229423,
1235492,
},
["Barraca de Acampamento"] = {
1229432,
1229487,
1255248,
},
["Descanso Melhorado"] = {
1229451,
},
["Pena de Morte"] = {
1229503,
},
["Estandarte de Facção"] = {
1229504,
1255249,
1263425,
1290398,
},
["Intelecto Melhorado"] = {
1229513,
},
["Cadeira de Acampamento"] = {
1229517,
1255250,
},
["Chance de Acerto Crítico Melhorada"] = {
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
["Vela de Incenso"] = {
1229705,
1255251,
},
["Fulgor Ofuscante"] = {
1229714,
1229730,
},
["Espírito Melhorado"] = {
1229718,
},
["Fogueira"] = {
1229736,
},
["Fogueira Acolhedora"] = {
1229739,
1289723,
},
["Benefícios de Acampamento"] = {
1229741,
},
["Aquário"] = {
1229745,
1255254,
},
["Pescar"] = {
1229754,
},
["(DNT) Caldoran Phase 1 to 2 Transition Aura"] = {
1229756,
},
["Pancada Autoritária"] = {
1229760,
},
["(DNT) Ride Caldoran Vehicle"] = {
1230092,
},
["Atributos Melhorados"] = {
1230098,
1230653,
},
["Talho Dilacerante"] = {
1230099,
},
["Fenda Selvagem"] = {
1230105,
},
["Fissura Selvagem"] = {
1230106,
1231834,
},
["Kit de Primeiros Socorros"] = {
1230117,
1255255,
},
["Vigor Melhorado"] = {
1230124,
},
["Magnetita"] = {
1230161,
1255256,
},
["Poder de Ataque Melhorado"] = {
1230164,
},
["Roda de Afiar"] = {
1230171,
1255257,
},
["Força Adicional"] = {
1230172,
},
["Incitar a Verdade"] = {
1230203,
},
["(DNT) Power Up Cosmetic"] = {
1230225,
1235413,
},
["Disparo Emaranhante"] = {
1230255,
1230283,
1231085,
},
["Morte de Gol'gere"] = {
1230288,
},
["Inferno Profano"] = {
1230292,
1230295,
},
["(DNT) Fire Visuals"] = {
1230312,
1230313,
},
["Raiva Vingativa"] = {
1230319,
},
["Égide Glacial"] = {
1230325,
1230326,
1230328,
1230330,
},
["Conjurar Portal"] = {
1230333,
},
["Portal Radiante"] = {
1230361,
},
["Desaparecimento de Gol'gere"] = {
1230362,
},
["Catedral Colapsante"] = {
1230509,
1230510,
1230511,
1230512,
1236655,
1236656,
1236675,
},
["Encarregado Bark"] = {
1230537,
},
["Chamar Tessália"] = {
1230538,
},
["Poder Mágico Melhorado"] = {
1230552,
},
["[DNT] Vehicle Force Cast"] = {
1230558,
1230646,
1255770,
},
["Poço de Mana"] = {
1230564,
1255259,
},
["Teleporte de Hyjal"] = {
1230578,
},
["Regeneração de Mana Melhorada"] = {
1230587,
},
["Revelar Metal"] = {
1230589,
},
["(DNT) Caldoran RP Stun"] = {
1230636,
1241465,
},
["Erupção Ígnea"] = {
1230638,
},
["Alaúde Encantado"] = {
1230643,
1255260,
},
["Teleporte de Visteterna"] = {
1230649,
},
["Robô de Reagentes"] = {
1230656,
1255261,
},
["Cessação"] = {
1230695,
1230697,
},
["(DNT) Power Bar Manager Corrupted"] = {
1230705,
},
["Chama Sangrenta"] = {
1230717,
},
["Tim's Test Weapon Visual"] = {
1230796,
},
["(DNT) Ash Weather"] = {
1230812,
1233376,
},
["Presença Ruinosa"] = {
1230895,
1230897,
},
["Forma Voadora"] = {
1230914,
},
["(DNT) Knights of the Crusade Cosmetic Aura"] = {
1230927,
},
["(DNT) Golden Ghost Aura"] = {
1230940,
},
["Experimento Abandonado"] = {
1230943,
},
["Infusão de Almas"] = {
1230948,
1232093,
1232094,
1232095,
1232096,
1232104,
},
["Lâmina Necrotumular"] = {
1231027,
1235705,
1235708,
},
["Pôr Porteflex"] = {
1231040,
},
["Pinch of Gunpowder Area Trigger [DNT]"] = {
1231070,
},
["Golpe Devastador"] = {
1232387,
},
["Alvo: Escudo do Vingador"] = {
1231113,
},
["Aríete"] = {
1231147,
1231157,
1231168,
},
["Enviar carta"] = {
1231173,
},
["Reagrupamento Escarlate"] = {
1231202,
1231203,
1231204,
},
["Polimorfia Gloriosa"] = {
1231212,
1231215,
},
["Inspiração Renascida"] = {
1231227,
1231230,
1231231,
},
["Sopro da Mantícora"] = {
1231245,
1231247,
},
["Lâminas da Luz"] = {
1231264,
},
["Lançar Comida"] = {
1231272,
},
["Busca da Retidão"] = {
1231278,
},
["Prisão por Qualquer do Povo"] = {
1231280,
},
["Soco Frutado"] = {
1231284,
},
["Marca do Vigia"] = {
1231310,
},
["Divisão Radiante"] = {
1231314,
},
["Mordida Hidrófoba"] = {
1231317,
},
["Feitiço de Beatrix 1"] = {
1231338,
1231347,
},
["Massacre Penoso"] = {
1231355,
},
["Dedicação Feral"] = {
1231380,
1231381,
},
["Avatar Divino"] = {
1231383,
1236306,
},
["Sombras Espreitadoras"] = {
1231385,
},
["Mascar Tendão"] = {
1231397,
},
["Saguão"] = {
1231400,
},
["Suborno"] = {
1231401,
},
["Golpe"] = {
1231404,
1231416,
1231420,
1231424,
1231764,
1231765,
},
["Jogar"] = {
1231431,
},
["Laçar"] = {
1231433,
1231434,
1231435,
},
["Regicídio"] = {
1231436,
},
["Cruzada Carmesim"] = {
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
["Evocar Crematória"] = {
1231466,
},
["Ruína da Rainha"] = {
1231476,
1232182,
1232183,
},
["Imposição da Lei"] = {
1231488,
1231489,
1231490,
},
["Realeza Caída"] = {
1231491,
1231492,
1232184,
1232185,
1232186,
},
["Misericórdia do Fogo"] = {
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
["Poder de Vis'era"] = {
1231541,
1232842,
},
["Tempo é Dinheiro"] = {
1231503,
},
["Sede de Vis'era"] = {
1231505,
},
["Evocar Tropas - Infantaria"] = {
1231510,
},
["Expor"] = {
1231511,
},
["Evocar Tropas - Cavalaria"] = {
1231523,
},
["Evocar Tropas - Mago"] = {
1231524,
},
["Evocar Tropas - Arqueiro"] = {
1231525,
},
["Evocar Tropas - Sacerdote"] = {
1231526,
},
["Evocar Tropas - Artilharia"] = {
1231530,
},
["Surra Demoníaca"] = {
1231552,
1231555,
1231557,
1231558,
},
["Ferramentas dos Nathrezim"] = {
1231556,
1231559,
1231560,
},
["Evocar Tropas"] = {
1231566,
},
["Força das Marés"] = {
1231587,
},
["Aquecer a Lâmina"] = {
1234253,
},
["Concentração Bestial"] = {
1231590,
1231591,
},
["Fio do Destino"] = {
1231595,
1231601,
1231603,
1232958,
1232959,
1232969,
1232976,
},
["Ajudante Incapacitado"] = {
1231602,
},
["Desbloquear"] = {
1231611,
},
["Teleportado para Local Seguro"] = {
1231615,
},
["Carregar Canhão"] = {
1231617,
},
["Visual da Roda"] = {
1231632,
},
["Disparos de Canhão"] = {
1231639,
},
["Flechas Escarlates"] = {
1231642,
1231667,
1233151,
},
["(DNT) Remove Tony's God Mode"] = {
1231668,
},
["Pináculo do Sacrifício"] = {
1231682,
1231683,
},
["Combate de Morteiros"] = {
1231685,
1231688,
1231705,
1231706,
1231709,
1237922,
},
["Chamado da Maré Alta"] = {
1231686,
1231687,
},
["Cascos Trovejantes"] = {
1231711,
1231712,
1231714,
1231715,
},
["Letargia"] = {
1231752,
},
["Bigorna"] = {
1231768,
1231770,
},
["Falange Escarlate"] = {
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
["Guardiões da Natureza"] = {
1231860,
},
["(DNT) Scarlet Hollow Spawn Spell"] = {
1231863,
},
["Confissão"] = {
1231866,
1231916,
1231918,
1231920,
1231987,
},
["Força do Urso"] = {
1231883,
},
["Precisão da Coruja"] = {
1231884,
},
["Velocidade do Felino"] = {
1231886,
},
["Agilidade do Raptor"] = {
1231888,
},
["Poder do Gorila"] = {
1231891,
},
["Ferocidade do Crocolisco"] = {
1231894,
},
["Inteligência do Sr. Bigglesworth"] = {
1231896,
},
["Último Estandarte"] = {
1231903,
},
["Grânulo de Possibilidade"] = {
1231997,
1232004,
1232005,
1232200,
},
["Mirada de Solistrasza"] = {
1232009,
},
["Domínio Escarlate"] = {
1232014,
},
["Domínio da Crematória"] = {
1232015,
},
["Aura de Horror"] = {
1232021,
},
["Archote Carmesim"] = {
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
["Refração Mística"] = {
1232030,
1232031,
},
["Portal: Outro Lugar"] = {
1232033,
},
["Resiliência da Aurora"] = {
1232037,
},
["Coalescência Azul"] = {
1232038,
},
["Coalescência Vermelha"] = {
1232039,
},
["Coalescência Violeta"] = {
1232040,
},
["Ambição"] = {
1232043,
1232046,
},
["Mão da Justiça Renascida"] = {
1232045,
1232050,
},
["Convocação de Classe"] = {
1232049,
1232643,
1232644,
1238323,
1239114,
},
["Busca Ambiciosa"] = {
1232051,
},
["Cara!"] = {
1232052,
},
["Dobrão da Sorte"] = {
1233280,
},
["Randomizador de Tropas"] = {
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
["Coalescência Verde"] = {
1232141,
},
["Coalescência Amarela"] = {
1232142,
},
["Coalescência Laranja"] = {
1232144,
},
["Distraído"] = {
1232146,
},
["Poder de Ataque: Feral (+700)"] = {
1232151,
},
["Poder de Ataque: Feral (+645)"] = {
1232152,
},
["Híbrido 317/106 de Cura/Dano Mágico"] = {
1232158,
},
["Híbrido 294/98 de Cura/Dano Mágico"] = {
1232159,
},
["Híbrido 271/91 de Cura/Dano Mágico"] = {
1232160,
},
["Híbrido 249/83 de Cura/Dano Mágico"] = {
1232161,
},
["Híbrido 114/38 de Cura/Dano Mágico"] = {
1232162,
},
["Híbrido 117/39 de Cura/Dano Mágico"] = {
1232163,
},
["Híbrido 119/40 de Cura/Dano Mágico"] = {
1232164,
},
["Híbrido 121/41 de Cura/Dano Mágico"] = {
1232165,
},
["Híbrido 123/42 de Cura/Dano Mágico"] = {
1232166,
},
["Híbrido 125/42 de Cura/Dano Mágico"] = {
1232167,
},
["Golpe Debilitante"] = {
1232190,
1232191,
},
["Criar"] = {
1232202,
1234596,
1297048,
1308883,
},
["Armistício"] = {
1232218,
},
["Caladfraga"] = {
1232235,
},
["Convergência"] = {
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
["Gatilho"] = {
1232279,
1235132,
},
["Inchaço Aberrante"] = {
1232333,
1232670,
},
["Adicionar Página"] = {
1232345,
},
["Aura de Dominação"] = {
1232383,
1232572,
},
["Aura Guardiã"] = {
1232384,
1232575,
},
["Aura de Libertação"] = {
1232385,
1232581,
},
["Chamado do Comandante"] = {
1232386,
},
["Espinho da Rosa"] = {
1232390,
1232639,
1233247,
},
["Pórtico Escarlate"] = {
1232393,
},
["Efeito de Portal: Enclave Escarlate"] = {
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
["Golpe Incapacitante"] = {
1232685,
},
["Ferida Mutilante"] = {
1232686,
},
["Estouro"] = {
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
["Flecha Escarlate"] = {
1232839,
},
["[DNT] Stealth"] = {
1232994,
},
["Sleep"] = {
1233025,
},
["Grito de Batalha"] = {
1233293,
},
["(DNT) Hallway Corpse Beg"] = {
1233347,
},
["Martelo Divino"] = {
1233348,
1233350,
1233361,
1233362,
},
["(DNT) Hallway Corpse Cry"] = {
1233369,
},
["Desforra Íntegra"] = {
1233396,
},
["Tiros de Mestre"] = {
1233451,
},
["[DNT] Righteous Reckoning"] = {
1233468,
},
["Escudo Vingativo"] = {
1233525,
},
["Baluarte Espinhento"] = {
1233552,
},
["Garra Escarlate"] = {
1233848,
},
["Armadura Infernalista"] = {
1233988,
},
["Batidão"] = {
1234005,
},
["Força Temerária"] = {
1234031,
},
["Valor de Bloqueio 07"] = {
1234033,
},
["Valor de Bloqueio 09"] = {
1234034,
},
["Valor de Bloqueio 06"] = {
1234035,
},
["Valor de Bloqueio 04"] = {
1234036,
},
["Valor de Bloqueio 03"] = {
1234037,
},
["Chance de Acerto Aumentada 2"] = {
1234041,
1234806,
},
["Astúcia do Gladiador"] = {
1234067,
},
["Soco Mais Forte"] = {
1234069,
},
["Aumentar Dano de Sombra 76"] = {
1234085,
},
["Aumentar Dano de Sombra 73"] = {
1234086,
},
["DO NOT TRANSLATE"] = {
1234256,
1237635,
},
["Fatiar e Esmagar"] = {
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
["Precisão Aviária (Armas) - Tiro Automático"] = {
1234972,
},
["Precisão Aviária (Armas) - Tiro Arcano"] = {
1234973,
},
["Precisão Aviária (Armas) - Tiro Múltiplo"] = {
1234976,
},
["Precisão Aviária (Armas) - Picada de Escorpídeo"] = {
1234977,
},
["Precisão Aviária (Armas) - Picada de Serpente"] = {
1234978,
},
["Precisão Aviária (Armas) - Picada de Víbora"] = {
1234979,
},
["Precisão Aviária (Armas) - Tiro Firme"] = {
1234980,
},
["Precisão Aviária (Armas) - Tiro Mortal"] = {
1234981,
},
["Poultry Precision (Guns) 3"] = {
1234983,
},
["Precisão Aviária (Armas) - Tiro Distrativo"] = {
1234984,
},
["Precisão Aviária (Armas) - Tiro Tranquilizante"] = {
1234987,
},
["Precisão Aviária (Armas) - Tiro Certo"] = {
1234990,
},
["Precisão Aviária (Armas) - Tiro Explosivo"] = {
1234991,
},
["Precisão Aviária (Armas) - Impacto de Tiro Explosivo"] = {
1234992,
},
["Precisão Aviária (Armas) - Picada de Mantícora"] = {
1234993,
},
["Precisão Aviária (Armas) - Lançador de Armadilha Congelante"] = {
1234994,
},
["Precisão Aviária (Armas) - Lançador de Armadilha Gélida"] = {
1234997,
},
["Precisão Aviária (Armas) - Lançador de Armadilha Imolante"] = {
1234998,
},
["Precisão Aviária (Armas) - Lançador de Armadilha Explosiva"] = {
1234999,
},
["Precisão Aviária (Armas) - Sinalizador"] = {
1235000,
},
["Precisão Aviária (Armas) - Salva"] = {
1235002,
},
["Precisão Aviária (Armas) - Tiro de Concussão"] = {
1235003,
},
["Precisão Aviária (Armas) - Tiro de Dispersão"] = {
1235004,
},
["Mira de Precisão Aviária"] = {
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
["Montar no Grifo"] = {
1235140,
},
["[DNT] Eject all Passengers"] = {
1235141,
},
["Colher Plantas"] = {
1235236,
},
["(DNT) Screen Shake"] = {
1235537,
1235539,
},
["[DNT] Frozen Emote"] = {
1235805,
},
["Corda de Escalada"] = {
1235880,
1235882,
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
},
["Experimento-800M"] = {
1236848,
},
["Magnetic Object [DNT]"] = {
1236922,
},
["(DNT) Energize Self"] = {
1237114,
},
["Aumentar Dano de Sombra"] = {
1237162,
1237164,
1237165,
},
["Conduíte Sagrado"] = {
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
["Luz do Sol"] = {
1239543,
},
["Teleportar Alvo Até Si"] = {
1240062,
},
["Prevenir Congelamento de Tempo"] = {
1240113,
},
["Redescobrindo a Luz"] = {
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
["S03 - Item - Enclave Escarlate - Paladino - Bônus de Paladino Curador Agressivo de 2P"] = {
1240571,
},
["S03 - Item - Enclave Escarlate - Paladino - Bônus de Paladino Curador Agressivo de 6P"] = {
1240573,
},
["Canalizando"] = {
1240822,
},
["Manamorfo"] = {
1240869,
},
["Lâminas Inquietas"] = {
1241797,
},
["Evocar Companheira Águia"] = {
1242393,
},
["(DNT) Bloodmane Cosmetic Equipment"] = {
1242694,
},
["(DNT) Summon Implode Stalker"] = {
1243108,
},
["De Bunda no Chão!"] = {
1243170,
},
["Diabrimpérvio"] = {
1243264,
1243265,
1243268,
},
["Diabretes!"] = {
1243312,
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
1292570,
},
["(DNT) Bonesnout Charge Active"] = {
1243562,
1243564,
},
["Investida Selvagem"] = {
1243805,
1269864,
1269865,
1269874,
},
["Clima Rigoroso"] = {
1243823,
},
["Tratado"] = {
1243846,
},
["[DNT] Vek'zol Trigger"] = {
1243958,
},
["[DNT] Summon Noxious Slimes"] = {
1243965,
},
["Bônus de EXP de Bem Alimentado"] = {
1243969,
},
["Bobó de Crocolisco Teste"] = {
1244245,
},
["Poção Menor de Cura"] = {
1244431,
},
["[DNT] Leyline Rift Visual Aura"] = {
1244447,
},
["Arma Improvisada"] = {
1244482,
},
["Um Prato que se Come Frio"] = {
1244493,
1245095,
},
["Poção Inferior Descolorida de Cura"] = {
1244645,
},
["Poção Descolorida de Cura"] = {
1244646,
},
["Poção Maior Descolorida de Cura"] = {
1244647,
},
["Poção Superior Descolorida de Cura"] = {
1244648,
},
["Setas Flamejantes"] = {
1244671,
1244674,
},
["Restaurar"] = {
1244951,
},
["Setas Sombrias"] = {
1245010,
1245011,
},
["Setas de Gelo"] = {
1245086,
1245088,
},
["Raios"] = {
1245113,
1245114,
},
["Rugido Bestial"] = {
1245119,
},
["Item Script Test [DNT]"] = {
1245158,
},
["Malho Cruel"] = {
1245164,
},
["Elixir Arcano Menor"] = {
1245246,
},
["Elixir de Potência Menor"] = {
1245250,
},
["Bastão de Cobre"] = {
1245287,
},
["[DNT] Summon Large Noxious Slimes"] = {
1245288,
},
["Pó em Grânulos"] = {
1245320,
},
["Varinha de Treino do Noviço"] = {
1245321,
},
["Evocar Tentaculus Minimus"] = {
1245705,
},
["Matador de Bichos"] = {
1245713,
},
["Localizar Alvo"] = {
1245714,
},
["Shadow Channeling - Channel Cast Visual"] = {
1245747,
},
["Evocar Estrondor"] = {
1246059,
},
["Evocar Estrondores"] = {
1246092,
},
["Magnetismo Carmesim"] = {
1246453,
1246456,
},
["Necessidade de Matar"] = {
1246475,
},
["Plantando Semente"] = {
1246989,
},
["Marca dos Sátiros"] = {
1247224,
},
["Proteção Profana"] = {
1247237,
},
["Abastecer Caixote"] = {
1316591,
1316595,
1316596,
1316597,
1316598,
},
["Equipar Roupa de Transmogrificação"] = {
1247613,
1263886,
1283376,
},
["Halibute Espinhapina"] = {
1247741,
},
["(DNT) Profane Totem Death Visuals"] = {
1247916,
},
["Remover Transmogrificações Atuais"] = {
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
["Comida Nutritiva"] = {
1249517,
},
["Lançador de Glaives"] = {
1248471,
},
["Disparar Glaive"] = {
1248473,
},
["Aumentar Cura 100"] = {
1248637,
},
["[DNT] Rimtori Ritual Trigger"] = {
1248672,
},
["Recuperação"] = {
1248759,
},
["Revelação"] = {
1248808,
1323377,
1323392,
1323400,
1323410,
1323418,
1323419,
},
["Fraxinus, o Jovem"] = {
1249183,
},
["Pigmento Cerúleo"] = {
1249630,
},
["Pigmento Magenta"] = {
1249631,
},
["Pigmento Viridiano"] = {
1249632,
},
["Ácido Sulfúrico"] = {
1249633,
},
["Lixa"] = {
1249634,
},
["Forjar Azerótio"] = {
1249637,
},
["Desorientação de Evocação"] = {
1324106,
},
["Credit Granter"] = {
1249828,
1257129,
},
["Missão"] = {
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
["Vínculo Definhante"] = {
1250421,
},
["Os Onipeludos"] = {
1250617,
1250618,
},
["Poção de Sentidos Predatórios"] = {
1250900,
},
["Aprimorar o Poço"] = {
1250834,
},
["Aprimorar as Tendas"] = {
1250840,
},
["Aprimorar o Tecido"] = {
1251214,
},
["Táxi"] = {
1251231,
},
["Aumentar Dano de Fogo 73"] = {
1251380,
},
["Paraquedas"] = {
1251394,
},
["Melodia de Peiônia"] = {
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
["Resfriado"] = {
1251693,
},
["Poção de Névoa Cáustica"] = {
1252526,
},
["Poção de Névoa Desorientadora"] = {
1252545,
},
["Secando"] = {
1252017,
},
["Sangue Peçonhento"] = {
1251993,
},
["Chance de Acerto Aumentada 1 - Conjunto Imperial"] = {
1251990,
},
["Crítico Aumentado 1 - Todos - Conjunto Imperial"] = {
1251991,
},
["Testar Sangramento"] = {
1252000,
},
["Crítico Aumentado 1 - Todos - Conjunto de Placas Abençoadas"] = {
1252010,
},
["Aumentar Dano Mágico 21 - Conjunto de Placas Abençoadas"] = {
1252012,
},
["Chance de Acerto Aumentada 2 - Conjunto de Placas Abençoadas"] = {
1252013,
},
["1d6"] = {
1252083,
},
["(DNT) TEST Mini Visuals"] = {
1252100,
},
["Ativar"] = {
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
["Cabo"] = {
1252180,
1252183,
},
["(DNT) TEST Skeleton Mini Visuals"] = {
1252188,
},
["Engrenagens"] = {
1252189,
},
["Vento Súbito"] = {
1252460,
},
["Descer Plataforma"] = {
1252482,
1252512,
},
["Atalho de Culinária"] = {
1252879,
},
["Portal para Dalaran"] = {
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
["Sair Voando!"] = {
1253200,
},
["[DNT] Head Scratcher"] = {
1253298,
},
["Banquete do Unicórnio"] = {
1253321,
},
["Você Fede a Lixo"] = {
1253348,
},
["Fedor de Lixo"] = {
1253351,
},
["Puxão Forte"] = {
1253365,
1253366,
},
["Presença Espectral"] = {
1253375,
},
["(DNT) Raise Dead Spawn Spell"] = {
1253413,
},
["Última Vontade"] = {
1253414,
},
["Play Stay A While Scene (DNT)"] = {
1253673,
},
["Cavando"] = {
1253772,
},
["Evocar Morto-vivo"] = {
1253999,
1254002,
},
["Afiar as Ferramentas"] = {
1254090,
},
["Jogar os Dados!"] = {
1254170,
1254215,
1254217,
1254220,
1254221,
1254233,
},
["Recompensa Eterna"] = {
1254268,
1254269,
1254287,
},
["(DNT) Coin Area Trigger"] = {
1254344,
1254348,
},
["Mordida Medonha"] = {
1254442,
1254443,
1254444,
1254446,
},
["Insetos Zumbidores"] = {
1254492,
},
["Detonação Violenta"] = {
1254516,
1254523,
1254524,
},
["Purificado"] = {
1254546,
},
["Sobre Gelo Fino"] = {
1254562,
1254565,
},
["Piratas!"] = {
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
["Canalizar Ventos"] = {
1254892,
1265896,
},
["Oferenda de Shen'dar"] = {
1254945,
},
["Marca de Honra"] = {
1255230,
1255231,
},
["Abantesma do Vento"] = {
1255945,
},
["Ventania da Floresta"] = {
1255946,
},
["Trigger Aura"] = {
1255949,
1263377,
1269707,
1286240,
1305729,
},
["Golpe Total"] = {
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
["Sem Peso"] = {
1256158,
},
["Raio Rebocador"] = {
1256161,
},
["Montar na Caravana"] = {
1256168,
},
["Levitação da Sacerdotisa"] = {
1256187,
},
["Raio de Proteção do Pilar"] = {
1256522,
},
["Feixe de Mana"] = {
1256531,
},
["Laçado"] = {
1256537,
1256690,
},
["Ponte de Vento"] = {
1256704,
1256717,
1326608,
},
["Pó de Asaleve"] = {
1257014,
},
["Zangado!"] = {
1257019,
},
["Arremessar Osso"] = {
1258367,
},
["Evocar Cartapácio Esotérico"] = {
1258483,
},
["Aumentar Cura 22 / Dano 8"] = {
1258494,
},
["Bênção de Zefras"] = {
1258510,
},
["Fugir para Local Seguro"] = {
1258518,
},
["Derrubado"] = {
1258519,
},
["Criar Amostra de Água"] = {
1258764,
1258777,
},
["Criar Cajado"] = {
1258784,
},
["Skeleton Spawn Visual"] = {
1258819,
},
["Bilhete de Faladiel"] = {
1258832,
},
["Toca Óssea"] = {
1258969,
},
["Resgatar Prisioneiro Gelkis"] = {
1259002,
},
["Fantasma de Shen'dralas"] = {
1259284,
},
["Cataplasma Simples"] = {
1259342,
},
["Torniquete de Lã"] = {
1259347,
},
["Portal para Pináculos de Rohashi"] = {
1259410,
1271396,
},
["Andando no ar"] = {
1259417,
},
["(DNT) Cosmetic Kneel"] = {
1259487,
},
["(DNT) Cosmetic Cry"] = {
1259489,
},
["Guinchote Recém-nascido"] = {
1259630,
},
["Percepção Elemental"] = {
1259707,
},
["Benção do Vento"] = {
1259710,
},
["Desejo de Sobreviver"] = {
1259718,
},
["Precisão do Artífice"] = {
1259719,
},
["A Grande Caçada"] = {
1259721,
},
["Tambores da Guerra"] = {
1259907,
},
["Debilitado"] = {
1260001,
},
["Evocação de RP"] = {
1260167,
},
["Estandarte Gelkis"] = {
1260168,
},
["Toque do Túmulo"] = {
1260189,
1260201,
},
["Stick Brain [DNT]"] = {
1260282,
},
["Arremessar Graveto"] = {
1260283,
},
["Pegar Graveto"] = {
1260287,
},
["Queimando Tenda"] = {
1260624,
1291434,
1291435,
1291436,
1291437,
},
["Queimar Tenda"] = {
1260645,
},
["[DNT] Pet Run Away Test"] = {
1260743,
},
["Rastreado"] = {
1260789,
},
["Espionar"] = {
1261177,
},
["(DNT) Jason's Melancholy"] = {
1261190,
1261191,
},
["Lançar Glaive"] = {
1261221,
1261222,
},
["Desbloqueio de Título de Personagem"] = {
1261773,
1261774,
},
["Emaranhado"] = {
1261939,
},
["(DNT) Kathris Vehicle"] = {
1261985,
},
["(DNT) Kathris Seat Spell"] = {
1262002,
},
["Remessa de Correspondência"] = {
1262139,
},
["Alvo Pequeno"] = {
1262149,
},
["Sangrentauro"] = {
1262230,
1262239,
},
["Pérola de Eluna"] = {
1262321,
},
["Valsa Aquática de Rathiril"] = {
1262528,
},
["Considerações do Projeto sobre Escala"] = {
1262542,
},
["Pisoteável"] = {
1262920,
},
["Temível"] = {
1262943,
},
["Vingativo"] = {
1262962,
},
["Jardim de Pedras"] = {
1279455,
1279456,
1279459,
1279537,
1279538,
1279539,
},
["Grito Fervente"] = {
1263086,
1328837,
1328865,
},
["T1 Set Piece Test"] = {
1263095,
},
["Ataque Mais Rápido I"] = {
1263099,
},
["Ataque Mais Rápido II"] = {
1263100,
},
["Ataque Mais Rápido III"] = {
1263102,
},
["Ataque Mais Rápido IV"] = {
1263104,
},
["Ataque Mais Rápido V"] = {
1263107,
},
["Ataque Mais Rápido VI"] = {
1263109,
},
["Ataque Mais Rápido VII"] = {
1263110,
},
["Ataque Mais Lento I"] = {
1263111,
},
["Ataque Mais Lento II"] = {
1263113,
},
["Ataque Mais Lento III"] = {
1263114,
},
["Cuspe Putrefato"] = {
1263244,
1263726,
},
["Chicote de Espinhos"] = {
1263260,
},
["Espinhos Cravados"] = {
1263261,
},
["Mana Sifonado"] = {
1263337,
},
["Portal para a Câmara Violeta"] = {
1263296,
1297791,
1297938,
},
["T2 Set Piece Test"] = {
1263335,
},
["Tentar Evocar um Assolador Morto-vivo"] = {
1263343,
},
["T3 Set Piece Test"] = {
1263349,
},
["T4 Set Piece Test"] = {
1263352,
},
["Bola e Corrente"] = {
1263356,
},
["Quebrar Corrente"] = {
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
["Raio Teatral"] = {
1263388,
1263389,
1263390,
1263407,
},
["Evocar Bufafuça"] = {
1263443,
},
["Bufada de Batalha"] = {
1263629,
},
["Criar Objeto"] = {
1263704,
},
["Efeito de Portal: Dalaran"] = {
1263986,
},
["(DNT) Water Dunk Aura"] = {
1264000,
},
["Memórias Esquecidas"] = {
1264340,
},
["Olhos Azuis"] = {
1264377,
},
["Olhos Verdes"] = {
1264400,
},
["Olhos Vermelhos"] = {
1264401,
1272112,
},
["Sacudidela de Estátua"] = {
1264413,
},
["Latido Extremamente Alto"] = {
1264437,
},
["Impacto Sônico"] = {
1264483,
1264484,
1264486,
1264487,
1264488,
},
["Rastro de Respingo"] = {
1264694,
1265472,
1265484,
},
["Beliscão"] = {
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
["Peguei!"] = {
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
["Dilaceração Selvagem"] = {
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
["Batida de Malevento"] = {
1265416,
},
["Olho Vigilante"] = {
1265497,
1265500,
},
["Conquista de Comecorpos"] = {
1265557,
},
["Evocar Sangue de Agamaggan Virulento"] = {
1265854,
},
["Canalização de Vento"] = {
1265889,
},
["Luz Fantasma"] = {
1265983,
},
["Pináculos Rohashi"] = {
1266084,
},
["Cuspe Corrosivo"] = {
1266240,
},
["Salva de Ossos"] = {
1266271,
},
["Coletar Carregamento do Mensageiro"] = {
1266359,
},
["Punição Elemental"] = {
1266401,
},
["Dummy Aura"] = {
1266456,
},
["Óculos de Segurança"] = {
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
["Saque-o-rangue"] = {
1271487,
},
["Bateria Recarregável Ultrassegura"] = {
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
["Ritual Completo"] = {
1267010,
},
["Morte Instantânea"] = {
1267059,
},
["Coletando"] = {
1267060,
},
["Escudo Abissal"] = {
1267113,
},
["Rejeição"] = {
1267193,
},
["Transferência Arcana"] = {
1267199,
},
["Forma de Corvo Medonho"] = {
1268774,
},
["Forma de Aranha"] = {
1268815,
},
["Forma de Lagarto Trovejante"] = {
1268826,
},
["Floresta Umbréola de Zefras"] = {
1268954,
},
["Queda Onírica"] = {
1269045,
1269931,
},
["Convocar Espíritos"] = {
1269047,
1269509,
1269510,
1269910,
},
["Assimilação"] = {
1269048,
1269525,
1269558,
1269573,
1269933,
},
["Protótipo de Recalibrador"] = {
1269140,
},
["Forma Selvagem"] = {
1269150,
},
["Transportador do Monte Hyjal"] = {
1269351,
},
["Falha no Transportador do Monte Hyjal"] = {
1269353,
},
["Cyclone Teleport Spawn VFX"] = {
1269456,
},
["Portal para Valanaar"] = {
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
["Guardar Pena"] = {
1269581,
1269582,
},
["Guincho Medonho"] = {
1269585,
},
["Laceração Atroz"] = {
1269603,
},
["Tumba Sedosa"] = {
1269772,
},
["Batida Selvagem"] = {
1269868,
1269877,
},
["Tempestade de Poeira"] = {
1269929,
},
["Coroa dos Céus"] = {
1269934,
},
["Vigor da Alma"] = {
1269940,
1269945,
1270187,
},
["Cinza Vil"] = {
1269955,
1308718,
},
["Neve com Granizo"] = {
1269960,
},
["Sol Calcinante"] = {
1269962,
},
["Ventos de Tormenta"] = {
1269966,
},
["Pedra Carregada"] = {
1270060,
},
["[DNT] Illusion"] = {
1270104,
1270105,
},
["Estandarte da Aliança"] = {
1270173,
},
["Agonia Enraizada"] = {
1270257,
},
["Ler Bilhete"] = {
1270518,
},
["Pegar Bilhete"] = {
1270590,
},
["(DNT) Mana Regen"] = {
1270623,
1270631,
},
["Sonho Instável"] = {
1270643,
1270810,
},
["Despertar sem Sonhos"] = {
1270648,
},
["Fenda Furiosa"] = {
1270825,
},
["Engalinhaitorado!"] = {
1270942,
1270943,
1270944,
},
["(DNT) Linken' Boots of Iron"] = {
1270957,
1289413,
},
["Espinheiras Esmagadoras"] = {
1271002,
},
["(DNT) Crushing Bramble Cosmetic Dummy"] = {
1271010,
},
["Planando no Ar"] = {
1271019,
1271020,
},
["Mecanismo Emperrado"] = {
1271044,
},
["Rastreador Furtivex"] = {
1271280,
},
["Dissolver de Teste"] = {
1271393,
},
["Proteção da Marca Lunar"] = {
1271412,
},
["Forjar Édito de Artífice"] = {
1271424,
},
["Busca Periódica por Marca Lunar"] = {
1271427,
},
["(DNT) Ancient Wisp Test Spawn Visuals"] = {
1271430,
},
["(DNT) Ancient Wisp Test Mount Vehicle"] = {
1271443,
},
["Proteção da Marca Umbrática"] = {
1271565,
},
["Filão de Cobre"] = {
1271688,
},
["Filão de Mineração"] = {
1271691,
1278115,
},
["(DNT) Fog of War Visual"] = {
1271819,
},
["Golpe Revoltante"] = {
1271844,
},
["Suplício às Névoas"] = {
1271853,
1315307,
},
["Nevoeiro Renovador"] = {
1271864,
1271865,
1289927,
},
["Agonia Contorcente"] = {
1271866,
1271868,
},
["Filão de Estanho"] = {
1272212,
},
["Filão de Prata"] = {
1272213,
},
["Filão de Ferro"] = {
1272214,
},
["Filão de Ouro"] = {
1272215,
},
["Filão de Mithril"] = {
1272216,
},
["Filão de Veraprata"] = {
1272217,
},
["Filão de Ferro Negro"] = {
1272218,
},
["Filão de Tório"] = {
1272219,
},
["Filão de Tório Abundante"] = {
1272220,
},
["Filão de Tório Pesado"] = {
1272221,
},
["Planta Enorme"] = {
1272222,
},
["Coletando Planta"] = {
1272223,
},
["Botão-da-paz"] = {
1272224,
},
["Folha-prata"] = {
1272274,
},
["Raiz-telúrica"] = {
1272275,
},
["Magi-real"] = {
1272340,
},
["Cravespinho"] = {
1272343,
},
["Estrangulalga"] = {
1272356,
},
["Vínculo Perpétuo"] = {
1272366,
1272371,
1272446,
1272447,
},
["Ervamossa"] = {
1272367,
},
["Ácera-agreste"] = {
1272368,
},
["Musgo-de-tumba"] = {
1272369,
},
["Sangue-real"] = {
1272370,
},
["Raiz-da-vida"] = {
1272417,
},
["Some-folha"] = {
1272418,
},
["Espinheira-dourada"] = {
1272419,
},
["Bigode-de-Hadggar"] = {
1272420,
},
["Boquinha-do-inverno"] = {
1272436,
},
["Ignídea"] = {
1272490,
},
["Lótus Roxo"] = {
1272492,
},
["Ervassol"] = {
1272494,
},
["Cogumelo-fantasma"] = {
1272495,
},
["Sonsona-dourada"] = {
1272496,
},
["Ervacega"] = {
1272529,
},
["Folha-de-sonho"] = {
1272530,
},
["Sálvia-prata-da-montanha"] = {
1272531,
},
["Sangue-de-grom"] = {
1272532,
},
["Chuva de Flechas"] = {
1272591,
1272594,
1272606,
1323240,
1323243,
},
["Remover Roupa de Transmogrificação"] = {
1272615,
1283375,
},
["Lótus Preto"] = {
1272651,
},
["Pragônia"] = {
1272655,
},
["Lágrimas-de-Arthas"] = {
1272660,
},
["Chapéu-de-gelo"] = {
1272665,
},
["Marefolha"] = {
1272737,
},
["Demonissálvia"] = {
1272739,
},
["Ricochete"] = {
1272758,
1272767,
},
["Tiro Carregado"] = {
1272771,
},
["Cavalgar Hipogrifo"] = {
1272829,
1284191,
},
["Salto da Tempestade"] = {
1272959,
},
["Ensopado Substancial"] = {
1273320,
},
["Generic Ping"] = {
1273316,
},
["Colhendo"] = {
1273960,
},
["Teleportar para Cristarrubra"] = {
1275834,
},
["Teleportar para a Garganta do Sussurro Sombrio"] = {
1275867,
},
["Acúmulo de Sangue"] = {
1276042,
1276061,
},
["Depravar"] = {
1276379,
},
["Pegar Peixe com Lança"] = {
1276429,
},
["Descansar"] = {
1276442,
1276443,
1286090,
1321861,
1331671,
},
["(DNT) Burned Cosmetic"] = {
1276963,
},
["Erva em Crescimento"] = {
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
["Criatura - Sem Regeneração de Vida"] = {
1277093,
},
["Derrotado"] = {
1277095,
},
["(DNT) Spawn Visuals"] = {
1277222,
1289279,
},
["Isca de Pesca"] = {
1277246,
},
["Clamor da Água"] = {
1277346,
1277347,
},
["Graça Divina"] = {
1277387,
},
["[DNT] Ping Scouts"] = {
1277397,
},
["Baluarte Profano"] = {
1277405,
1277406,
},
["Clarão Desconcertante"] = {
1277662,
},
["Plano de Contingência"] = {
1277663,
},
["Coral Visual Test"] = {
1277636,
},
["Enterrando"] = {
1287813,
},
["Jardinagem"] = {
1278062,
},
["Isca e Apetrechos"] = {
1278067,
},
["Curtimento"] = {
1278068,
},
["Cantar"] = {
1278201,
1281639,
1281640,
},
["Portal Celonato para Dalaran"] = {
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
["Purificação com Mistura"] = {
1279600,
},
["[DNT] Concoction Enrage"] = {
1279601,
},
["Carregar Ferramenta"] = {
1280322,
},
["Pesca de Incomuns"] = {
1280341,
},
["Pesca de Raros"] = {
1280342,
},
["Ping Multidão"] = {
1280532,
},
["Anotações de Trevano sobre Armas"] = {
1280553,
},
["Pegar Ferramenta da Raposa"] = {
1280586,
},
["Deleite do Javali"] = {
1280662,
},
["Pelos Bolder'ok!"] = {
1280856,
},
["Campeão do Ringue do Mestre do Sangue"] = {
1280857,
},
["Dissipar Sombra"] = {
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
["Dar Saque"] = {
1281645,
},
["Orientação Natural"] = {
1281744,
},
["Emaranhado Recentemente"] = {
1281887,
},
["Tufo de Renalard"] = {
1282189,
},
["Definir Vida em 50%"] = {
1282422,
},
["Veludo de Kala'th"] = {
1282429,
},
["Bigode de Shalla'kal"] = {
1282430,
},
["Céu"] = {
1282448,
},
["Resistência Antinatural"] = {
1282495,
},
["Ping Aprendiz de Ermoforte"] = {
1282510,
},
["Nadar"] = {
1282571,
},
["Legacy System - Create Trait Config"] = {
1282612,
},
["Misturar Sementes"] = {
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
["Recuperar Herança"] = {
1282793,
},
["Posicionando"] = {
1282951,
},
["Rastreamento de Carne"] = {
1283098,
},
["Repreendido"] = {
1283101,
},
["Fogueira Próxima"] = {
1283391,
},
["DEBUG - Projected Texture"] = {
1283620,
},
["Desencantamento Melhorado"] = {
1283701,
},
["Vínculo Negro"] = {
1283792,
},
["Fumaça Vil"] = {
1283793,
},
["Chapéu de Mestre-cuca"] = {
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
["Um Bruxo com Certeza"] = {
1283919,
},
["Portal para Ventobravo"] = {
1284040,
1284041,
1330425,
},
["Evocar Hipogrifo"] = {
1284169,
1284194,
1284195,
},
["Forçar Evocador a Guiar Veículo"] = {
1284192,
},
["Ejetar Todos os Passageiros"] = {
1284193,
},
["Pisada Forte"] = {
1284381,
},
["[DNT] Death of Jereman"] = {
1284385,
},
["Estase"] = {
1284450,
},
["Bandeira das Ilhas Lançanegra"] = {
1284560,
},
["Coletar Seiva de Andarilho do Bosque"] = {
1284659,
},
["Esforço Realizado"] = {
1285704,
1299525,
},
["Apertando o Botão"] = {
1285824,
},
["Montaria de Vagaventos"] = {
1285849,
1285853,
},
["Sendo Caçado..."] = {
1285903,
},
["Carregar Glaive"] = {
1285919,
1285922,
},
["Vento Uivante"] = {
1285990,
1286338,
},
["Disparo Incendiário"] = {
1285992,
},
["Revitalização"] = {
1286044,
1290042,
},
["Rugido Potencializado"] = {
1286052,
},
["Ghost Visual"] = {
1286118,
1298827,
1299248,
},
["Luz Azul"] = {
1286121,
},
["Efeito de Portal: Sonho Esmeralda"] = {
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
["Muito Amor"] = {
1286580,
},
["Estado de Expressão - Dançar"] = {
1286582,
},
["Latido de Saudação"] = {
1286599,
},
["Ataque de Tubarão"] = {
1286850,
1323184,
},
["[DNT] Enraged Hyjal Owl"] = {
1287051,
},
["Enredado!"] = {
1287080,
},
["Jogar Sementes Encantadas"] = {
1298325,
},
["Reiniciar Talentos"] = {
1287171,
},
["Pisando"] = {
1287234,
},
["[DNT] Spirit of the Stag"] = {
1287329,
},
["Sinalizador Sulfúreo"] = {
1287455,
},
["[DNT] Give loot"] = {
1287541,
},
["Drenado"] = {
1287573,
1323390,
},
["Possessão Instável"] = {
1287664,
},
["Descansando"] = {
1287672,
},
["Gemido Penetrante"] = {
1287735,
},
["(DNT) Moonbeam Cosmetic"] = {
1287760,
},
["Água Benta"] = {
1287773,
},
["Evasão Anormal"] = {
1287801,
},
["Sangue da Prolemadre"] = {
1287808,
},
["Fúria do Mão Negra"] = {
1287839,
1301922,
},
["Olho da Fera"] = {
1318846,
},
["[DNT] Summon Forlorn Ghost"] = {
1287973,
},
["Preparação para Transição de Fase"] = {
1288007,
1288008,
},
["[DNT] Summon Enraged Ghost"] = {
1288047,
},
["Atado aos Sonhos"] = {
1288099,
},
["Placa de Teste"] = {
1288105,
},
["[DNT] Quercus Nearby Aura"] = {
1288136,
},
["[DNT] Quercus Nearby Focus"] = {
1288142,
},
["Placa de Profissões Órquica"] = {
1288242,
1288243,
1288244,
1288245,
1288246,
1288247,
1288248,
},
["Placa de Profissões Enânicas"] = {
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
["Força Lunar"] = {
1288479,
},
["Glaive Giratória"] = {
1288524,
},
["Chakram"] = {
1288525,
},
["Chakram Orbitante"] = {
1288536,
},
["Florir"] = {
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
["Comunhão Esmeralda"] = {
1289121,
1289122,
1289123,
1289124,
},
["Forma de Felino Hediondo"] = {
1289136,
},
["Rugido Encorajador"] = {
1289145,
},
["Enraizado"] = {
1289249,
},
["Empalado"] = {
1289250,
},
["Arremesso de Rocha"] = {
1289255,
1289256,
1289292,
},
["Transmutar: Cristal de Poder Vermelho em Cristal de Poder Azul"] = {
1289305,
},
["Marco Interessante"] = {
1289425,
},
["O Anão Embriagado"] = {
1289428,
},
["Definir Vida"] = {
1289429,
},
["Definir Vida em 1%"] = {
1289484,
},
["[DNT] Lion Summon Trigger"] = {
1289489,
},
["Corvo da Tormenta"] = {
1289537,
1294212,
},
["Rugido"] = {
1289610,
1310251,
},
["Segurar Dinamite"] = {
1289655,
},
["Euforia Sanguínea"] = {
1289681,
1289682,
},
["Fera Fantasmagórica"] = {
1289894,
},
["Recobrando"] = {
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
["Acampamento"] = {
1290211,
1328862,
1304323,
1308027,
1308302,
1310090,
1327906,
},
["Moléstia"] = {
1290235,
},
["Sangramento"] = {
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
["Chamar Guardas"] = {
1290481,
},
["Dedos Ágeis"] = {
1290800,
},
["Hipogrifo"] = {
1290955,
1290959,
},
["Spawn Cosmetics"] = {
1291225,
},
["Desmanchar Item"] = {
1291345,
},
["Pó Explosivo Cequatrum"] = {
1297356,
},
["Beast Slaying 06"] = {
1291542,
},
["Reanimado!"] = {
1291545,
},
["Criar Toxina"] = {
1291562,
},
["Fenda de Mana Instável"] = {
1291644,
1291646,
1291647,
},
["Herbalism 02"] = {
1291715,
},
["Abraço da Víbora"] = {
1291796,
1291797,
},
["Peçonha Onírica"] = {
1291807,
},
["Recém-abraçado"] = {
1291816,
},
["Vento Turbulento"] = {
1291834,
},
["Mining 02"] = {
1291901,
},
["Matança de Elementais 09"] = {
1291904,
},
["Com Placas de Ouro"] = {
1291908,
},
["Digestão Parcial"] = {
1291928,
},
["Matança de Humanoides 15"] = {
1292025,
},
["Golpe Traiçoeiro"] = {
1292028,
1292029,
},
["Aumentar Dano Mágico a Elemental: 9"] = {
1292069,
},
["Matança de Humanoides 12"] = {
1292213,
},
["Matador de Mortos-vivos 24"] = {
1292556,
},
["Cobrança de Dívidas"] = {
1292598,
},
["Trespassar Coração"] = {
1292648,
},
["Increase Threat All 03"] = {
1292685,
},
["Increase Threat All 04"] = {
1292686,
},
["Aumentar Dano Arcano e de Sombra 9"] = {
1292705,
},
["Curto-circuito"] = {
1292781,
},
["Memória da Bruma"] = {
1293689,
},
["Disparo da Hidra"] = {
1293020,
},
["Furtividade 15"] = {
1293070,
},
["Perneiras"] = {
1293168,
},
["Luvas, Omoplatas ou Botas"] = {
1293184,
},
["Aumentar Dano de Sombra: 28"] = {
1293185,
},
["[DNT] Ping Quest Credit"] = {
1293189,
},
["Aumentar Dano Mágico a Morto-vivo: 16"] = {
1293190,
},
["Evocar Falcão"] = {
1293241,
1293248,
1293525,
1293526,
1293527,
1312637,
1312639,
},
["Durabilidade do Guardião"] = {
1293345,
},
["Perícia em Alfaiataria +8"] = {
1293354,
},
["Encharcar Runatrama"] = {
1293358,
},
["Purificar Coração"] = {
1293515,
},
["Posicionar Sentinela"] = {
1293361,
},
["Especializar-se em Braçadeiras"] = {
1293393,
},
["Especializar-se em Luvas"] = {
1293394,
},
["Especializar-se em Cintos"] = {
1293395,
},
["Especializar-se em Botas"] = {
1293396,
},
["Matança de Humanoides 24"] = {
1293424,
},
["Matador de Mortos-vivos 27"] = {
1293455,
},
["Carinho e Disciplina"] = {
1293483,
},
["Hunter Guardian Hawk Pet Scaling 01"] = {
1293586,
},
["Redenção Aprimorada"] = {
1293630,
},
["Ressurreição Aprimorada"] = {
1293631,
},
["Espírito Ancestral Aprimorado"] = {
1293635,
},
["Pedra da Alma Aprimorada"] = {
1293641,
},
["Renascimento Aprimorado"] = {
1293644,
},
["Línguas"] = {
1293657,
},
["Guardião Escarlate"] = {
1293671,
1293672,
},
["Luz Enfurecedora"] = {
1293673,
1293674,
},
["Ataque de Tubarão!"] = {
1293682,
},
["Marca Demoníaca"] = {
1293695,
1293699,
},
["Matança de Feras 9"] = {
1293711,
},
["Proficiência com Armadura"] = {
1293712,
},
["(DNT) Mist Cosmetic Visual Aura"] = {
1293719,
1293727,
1293735,
},
["Recém-protegido"] = {
1293734,
},
["Sombreador"] = {
1307399,
1311891,
},
["Bruma Emanante"] = {
1293801,
},
["Matança de Humanoides 27"] = {
1293802,
},
["(DNT) Mist Stealth"] = {
1293804,
},
["Ecos dos Enfurecidos"] = {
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
["Pêndulo da Perdição"] = {
1293885,
1293886,
},
["Avanço Feroz"] = {
1293940,
},
["(DNT) Water Ripples"] = {
1293978,
},
["Consumindo Energias Vis"] = {
1302937,
},
["Noite Eterna"] = {
1293987,
1323994,
1331002,
},
["Matança de Elementais 15"] = {
1294021,
},
["Mining 04"] = {
1294032,
},
["Mining 03"] = {
1294034,
},
["Garra de Lótus"] = {
1294053,
},
["Obsidiana Branca"] = {
1294058,
},
["Sentinela de Pedra"] = {
1294065,
},
["Ferocidade dos Pele de Árvore"] = {
1294071,
},
["Aumentar Dano de Natureza: 64"] = {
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
["Ensinamentos dos Pelursos"] = {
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
["Flecha Perdida no Tempo"] = {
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
["Maestria de Urso Hediondo"] = {
1294199,
},
["Maestria Felina"] = {
1294204,
},
["Tim's Test Dummy Aura"] = {
1294206,
},
["Glaive Lunar"] = {
1294213,
},
["Barco a Remo"] = {
1294246,
1294248,
},
["Justiça Farraki"] = {
1294340,
1294343,
},
["Aumentar Dano de Natureza 66"] = {
1294427,
},
["Convicção Majestosa"] = {
1294510,
},
["Avistador"] = {
1294613,
},
["Gerar"] = {
1294660,
},
["Repressurização"] = {
1294740,
},
["QA Tabardo dos Dados Viciados"] = {
1294788,
},
["Espanta-bichos"] = {
1294946,
},
["Tyler Test Imbue"] = {
1295197,
},
["Pager de Sacerdote-paraquedas"] = {
1295661,
},
["Fúria Emplumada"] = {
1295279,
},
["Test Spell"] = {
1297909,
},
["Evocar Banquete"] = {
1295308,
},
["Chumbo Grosso de Bordoeiro da Angra do Butim"] = {
1295313,
},
["Reiniciar Verificação"] = {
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
["CB - Aumento de Honra Ganha"] = {
1295622,
},
["Ancorar Aqui"] = {
1295626,
},
["Reputação com Ilhas Lançanegra - Saqueadores Lançanegra"] = {
1295629,
},
["Reputação com Ilhas Lançanegra - Força Expedicionária de Theramore"] = {
1295630,
},
["Evocar Ovo de Galinha Selvagem"] = {
1295739,
},
["Compreender Pergaminho"] = {
1296017,
1309965,
1309973,
1310029,
1310030,
},
["Corda"] = {
1296059,
},
["Ovelha Capturada"] = {
1296072,
1296076,
1328261,
},
["Carneiro Capturado!"] = {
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
["Evocar Corcel Renegado"] = {
1296537,
},
["Erupção de Lava"] = {
1296959,
1297001,
},
["Chegada da Nau Celeste"] = {
1297028,
},
["Falha de Compreensão"] = {
1297068,
},
["Desvanecer Sombrio"] = {
1297328,
},
["Descarregar Outro"] = {
1297626,
},
["Teleporte: Dalaran"] = {
1297660,
},
["Test"] = {
1297670,
},
["Turbilhão Propulsor"] = {
1297967,
},
["Pergaminho Roubado"] = {
1297803,
},
["Recarga"] = {
1297872,
},
["Transformar: Estivador com Bolsa"] = {
1297958,
},
["Matador de Mortos-vivos 18"] = {
1298225,
},
["Omoplatas Feitas de Pedra"] = {
1298231,
},
["Evocar Guarda do Covil"] = {
1298427,
},
["Matança de Humanoides 30"] = {
1298478,
},
["Reduzir Ameaça Total 3"] = {
1298504,
},
["Matador de Mortos-vivos 9"] = {
1298519,
},
["Aumentar Dano de Sombra: 88"] = {
1298520,
},
["Sussurros Delirantes"] = {
1298593,
},
["Miasma Hediondo"] = {
1298671,
1298672,
},
["Aumentar Dano Mágico a Morto-vivo: 11"] = {
1298722,
},
["(DNT) Inactive Cosmetic Aura"] = {
1298757,
},
["Iniciar Ritual"] = {
1298774,
1298802,
},
["Criar com Reagentes do Banco"] = {
1298776,
},
["Espírito em Decomposição"] = {
1298841,
1298845,
1298847,
},
["Revolta Real"] = {
1298874,
},
["Ventos Energizantes"] = {
1299003,
},
["Ventos Farfalhantes"] = {
1299005,
},
["Estilhaçar Maldição"] = {
1299026,
},
["Tiro de Chumbinho"] = {
1299094,
},
["Pontuação do Rifle de Ar"] = {
1299098,
},
["Desistente"] = {
1299099,
},
["Colapso Paradisíaco"] = {
1299171,
},
["Modificador de Teste - Bônus de Armadura por Defesa"] = {
1299202,
},
["(DNT) Legendary Ritual Success"] = {
1299243,
},
["(DNT) Summon Ghost"] = {
1299246,
},
["Petiscando Papa-fina"] = {
1299291,
},
["(DNT) Spirit Shrink Cosmetic"] = {
1299292,
1299293,
},
["Carregado pela Tempestade"] = {
1299303,
1299306,
},
["Mestre Pescador!"] = {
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
["Pontos de Ranque"] = {
1299382,
1299383,
1300620,
1300621,
},
["Tiro Certo Aprimorado"] = {
1299437,
},
["Ache!"] = {
1299449,
},
["Herborismo 4"] = {
1299552,
},
["Matador de Mortos-vivos 21"] = {
1299586,
},
["Matador de Mortos-vivos 42"] = {
1299625,
},
["Chance de Acerto Aumentada em 00,5"] = {
1299734,
},
["Drenagem Necrópila"] = {
1299737,
},
["Increased Critical 1.5 - All"] = {
1299738,
},
["Malha Sangrenta"] = {
1299739,
1299740,
},
["Surto de Ossomorte"] = {
1299743,
},
["Aumentar Dano Mágico a Draconiano: 11"] = {
1299754,
},
["[DNT] Node Check"] = {
1300108,
1300151,
},
["Porrete"] = {
1300211,
},
["DNT Grow Pine Tree Visual"] = {
1300441,
},
["Primeira Proteção"] = {
1300692,
},
["Esfolado até o Osso"] = {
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
["Sucesso na Primeira Proteção"] = {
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
["Salpico"] = {
1301106,
},
["Reduz Duração Mecânica - Lerdeza/Raízes 20"] = {
1301121,
},
["Alarido da Multidão"] = {
1301123,
1301124,
},
["Increased Hit Chance - Ranged - 02"] = {
1301125,
},
["Casulo Transformador"] = {
1301168,
1316048,
},
["Estatueta de Gato Corrompida"] = {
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
["1.60.0 - Item - Série 1 - Bônus de 5P de Ladino - Eviscerar e Marca da Morte"] = {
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
["Anéis de Criação"] = {
1301805,
},
["Anéis de Encantamento"] = {
1301806,
},
["Chamado do Vento Norte"] = {
1301824,
},
["Acumular Poder"] = {
1301833,
1319439,
},
["Zéfiro Encrenqueiro"] = {
1301947,
},
["Pontapé!"] = {
1301967,
},
["Empunhando a Chama"] = {
1302353,
},
["Ventos Carregados"] = {
1302127,
},
["Vigilante"] = {
1310595,
1326064,
},
["Canalização de Mana"] = {
1302350,
},
["Marcha Imperial"] = {
1302372,
},
["Proteção Tramaférrea"] = {
1302374,
},
["Velocidade de Corrida +8%"] = {
1302376,
},
["Devolver ao Remetente"] = {
1302378,
1302380,
},
["Devolvido Recentemente"] = {
1302379,
},
["hh10"] = {
1302490,
},
["Prateleira da Biblioteca"] = {
1302502,
},
["Estudar"] = {
1302508,
1302696,
},
["Gêiser de Água"] = {
1302569,
1302578,
1302597,
},
["Recompor"] = {
1302605,
1302606,
},
["Sombras Fabricadas"] = {
1302698,
1302700,
},
["Coração Selvagem"] = {
1302707,
1302708,
},
["Fera à Solta"] = {
1302711,
1302712,
},
["Momento de Bravura"] = {
1302720,
1302721,
},
["Conjurar Enxame"] = {
1302759,
1302764,
},
["(DNT) Cosmetic Spawn Spell"] = {
1302762,
},
["Massa Trêmula"] = {
1302780,
1302783,
1302785,
},
["Espasmos Agonizantes"] = {
1302787,
},
["Miragem do Espelho"] = {
1302834,
},
["Exibir Ameaça por Alvo Periódico"] = {
1303140,
},
["(DNT) Sabella Cosmetic Equipment"] = {
1303278,
},
["Círculo Ritual"] = {
1303315,
1322296,
},
["[DNT] Dark Purple Berry"] = {
1303351,
},
["Lançar Incenso"] = {
1303495,
},
["Vazamento de Mana"] = {
1303503,
},
["Polimorfia em Massa"] = {
1303598,
},
["Bênção dos Pele de Árvore"] = {
1303634,
},
["Arremessar Pedra de Regresso"] = {
1303755,
},
["Geringontzan"] = {
1303872,
},
["Rastreando"] = {
1304281,
},
["Visitante"] = {
1304310,
},
["Ferramentas de Escavação guardadas"] = {
1304806,
},
["Laboratório de Jorel"] = {
1304941,
},
["Determinação de Allistarj"] = {
1304982,
},
["Raiva de Grol"] = {
1304986,
},
["Alma Profanada"] = {
1304989,
},
["Amarra de Sevine"] = {
1304998,
},
["Área"] = {
1305136,
},
["Trapaça"] = {
1305418,
1305420,
},
["Enganação Passiva"] = {
1305419,
},
["Enganado"] = {
1305422,
},
["Estilhaço da Escama"] = {
1305426,
},
["Chamado da Matriarca"] = {
1305718,
},
["Portando Poção Instável"] = {
1305943,
1310155,
1320496,
},
["Dar Poção"] = {
1305964,
},
["[DNT] Initialize Currency - Class Talent Reset Charges"] = {
1305967,
},
["[DNT] Initialize Currency - Legacy Talent Reset Charges"] = {
1305992,
},
["Fundir Tório Pesado"] = {
1306126,
},
["Tramaluna"] = {
1306160,
},
["Restaurar Amuleto de Mathistra"] = {
1306384,
},
["Amuleto de Mathistra"] = {
1306396,
},
["Golpe Lúgubre"] = {
1306438,
},
["Reduzir em 100% a Chance de Bloquear, Esquivar e Aparar"] = {
1306455,
},
["Reduzir em 100% a Chance de Bloquear e Aparar"] = {
1306456,
},
["(DNT) Teleport Corpse"] = {
1306478,
},
["Chama Inferior"] = {
1306515,
},
["Ruinaflama"] = {
1306572,
},
["Exatidão"] = {
1306578,
},
["Chama"] = {
1306579,
},
["Ruína Gélida"] = {
1306580,
},
["Chama Maior"] = {
1306581,
},
["Gelo Maior"] = {
1306582,
},
["Chamar Sentinela"] = {
1306665,
},
["Fagulha"] = {
1306610,
1307644,
},
["Lâmina de Mana"] = {
1306613,
1308913,
},
["Eficiência - Mana 2"] = {
1306660,
},
["Eficiência - Mana 3"] = {
1306662,
},
["Ruminação"] = {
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
["Combate Feral"] = {
1306742,
1306798,
},
["Constante"] = {
1306749,
},
["Ilha de Zefras"] = {
1306762,
},
["Boneco"] = {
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
["Raiva Lunar"] = {
1306891,
},
["Garrafa Aberta"] = {
1306860,
},
["Evocar Druida do Gadanho"] = {
1306944,
1307076,
},
["Evocar Druida do Gadanho Adicional"] = {
1306955,
},
["Adicionar Evocações"] = {
1306956,
},
["Evocar Sentinela Adicional"] = {
1306957,
},
["(DNT) Kathris Timer Dummy"] = {
1306961,
},
["Evocar Sentinela"] = {
1306964,
1307103,
},
["Raio de Aura"] = {
1307007,
},
["Sabedoria de Terenas"] = {
1307068,
},
["(DNT) Wild King Intro Theater"] = {
1307072,
1324222,
},
["Evocar Druida da Garra"] = {
1307075,
1307105,
1307107,
},
["Pedra de Goaz"] = {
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
["Peso do Dever"] = {
1307762,
},
["Casca da Escama"] = {
1307791,
},
["Bater Carteira e Distração Aprimorados 4"] = {
1307944,
},
["Bater Carteira e Distração Aprimorados 5"] = {
1307945,
},
["Perneiras de Sabre-da-noite"] = {
1308021,
},
["Floralvor"] = {
1308024,
},
["Adaga Invisível"] = {
1308095,
},
["Enfraquecido"] = {
1308177,
},
["Aumentar Dano Mágico a Draconiano: 53"] = {
1308237,
},
["Carne de Patapodre Maligno"] = {
1308247,
},
["Criar Incensório Arcano"] = {
1308263,
},
["Dominar Vontade"] = {
1308318,
1310850,
},
["Forçar Saque"] = {
1308380,
},
["Lâminas Envenenadas"] = {
1308473,
},
["Teleportar Só um Pouquinho"] = {
1308517,
},
["Criando"] = {
1308772,
1318922,
},
["Botas de Águas Paradas"] = {
1308817,
},
["Título de Almirante da Vela Sangrenta"] = {
1308836,
},
["Placa do Viajante"] = {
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
["Faca de Gelo"] = {
1308914,
},
["Ataque"] = {
1308935,
},
["Bênção Felina da Sombra Silenciosa"] = {
1309054,
1315527,
},
["Destruir Penas de Helióscamo"] = {
1309120,
},
["[DNT] Can't Be Healed"] = {
1309170,
},
["(DNT) Death Warning"] = {
1309214,
1309245,
},
["Culotes da Chama Crescente"] = {
1309243,
},
["Tocha do Vigia Noturno"] = {
1321139,
},
["Evocar Grande Tarântula"] = {
1309513,
},
["Sandálias do Pé-frio"] = {
1309549,
},
["[DNT] Play Sound - Spawn Virulent Blood"] = {
1309588,
},
["Espírito Vivo"] = {
1309631,
},
["Gerar Aventureiro Renegado"] = {
1309702,
},
["Prender com Machado"] = {
1309718,
1309719,
},
["Contágio Devorador"] = {
1309950,
},
["Poder na Luz"] = {
1309969,
},
["Pesquisa"] = {
1310041,
},
["Canalizar Sombras"] = {
1310046,
1326368,
1326522,
},
["Morte Prematura"] = {
1310076,
},
["Lâmina de Fio-afiado Solta"] = {
1310167,
},
["Proficiência Tática"] = {
1310185,
},
["Set Health % (Uses Override Points) (No Health Regen)"] = {
1310193,
},
["Golpe Lanceador"] = {
1310222,
},
["Maldição do Sátiro"] = {
1310285,
},
["Bônus de Crítico de Longo Alcance +2"] = {
1310308,
},
["Vanguarda"] = {
1310317,
},
["[DNT] Greenhouse"] = {
1310338,
1310377,
1310418,
1310429,
1310430,
},
["Fumaçando"] = {
1310387,
},
["(DNT) Flower Aura"] = {
1310424,
},
["Disciplina de Sobrevivencialista"] = {
1310496,
},
["Expor Presa"] = {
1310532,
1310726,
},
["Ataques Lacerantes"] = {
1310533,
1310536,
},
["Dança do Trapaceiro"] = {
1310612,
1310617,
},
["Gume do Predador"] = {
1310627,
},
["Picadas Aprimoradas"] = {
1310661,
},
["Peçonha"] = {
1310703,
1329328,
},
["Punhalada pelas Costas Aprimorada"] = {
1310710,
},
["Execução Impecável"] = {
1310711,
},
["Mil Cortes"] = {
1310721,
1310723,
},
["Fuga Rápida"] = {
1310728,
1329282,
},
["Ira Desatada"] = {
1310735,
},
["Combinar Poder"] = {
1310893,
},
["Reverência"] = {
1310899,
},
["Golpe Sagrado Aprimorado"] = {
1310902,
},
["Precisão Divina"] = {
1310904,
},
["Luz Zelosa"] = {
1311601,
},
["[DNT] Test Offhand Hit"] = {
1311022,
},
["Doutrina do Ferro"] = {
1311033,
1311034,
},
["Julgamento Santificado"] = {
1311074,
},
["Cruzada"] = {
1311083,
},
["Campeão da Luz"] = {
1311084,
},
["Arbítrio Sagrado"] = {
1311087,
},
["Eco da Fúria"] = {
1311701,
},
["Eco de Comando"] = {
1311703,
},
["Eco da Retidão"] = {
1311704,
},
["Eco da Justiça"] = {
1311705,
},
["Evocar Ajudante Arcano"] = {
1311947,
},
["Abrir Pacote de Suprimentos"] = {
1312233,
},
["Send Event"] = {
1312416,
},
["Caminho de Fogo"] = {
1312934,
},
["Rule of Rage (DND)"] = {
1313291,
1322574,
},
["Selo da Fúria Aprimorado"] = {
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
["Selo do Quebra-dedos"] = {
1318084,
},
["Increased Critical 1 - All - Gladiator Set"] = {
1314795,
},
["Espírito de Eskhandar"] = {
1314828,
1314829,
},
["Abençoado pelo Espírito do Grande Felino"] = {
1314842,
},
["Atualizar Interações"] = {
1323764,
1331408,
},
["Criar Captador Elemental"] = {
1315283,
},
["Toque da Lua"] = {
1315330,
},
["Abençoado pelo Grande Espírito Felino Pairavento"] = {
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
["Grito do Uivador"] = {
1315767,
},
["DpT Passivo"] = {
1315859,
},
["Esmagado"] = {
1317450,
1317472,
},
["Cosmetic - Sleep Zzz"] = {
1316379,
},
["Podridão Muculenta"] = {
1316387,
1316388,
},
["Peçonha Planaltina"] = {
1316489,
},
["Empurrão com Gancho"] = {
1316612,
},
["Marca da Morte"] = {
1316709,
1325756,
1325757,
1325758,
},
["Desconhecido"] = {
1316872,
1317256,
},
["Litania da Luz"] = {
1317006,
1317007,
},
["Aumentar Força 22"] = {
1317038,
},
["Agora você tá me irritando"] = {
1317039,
},
["Zangado"] = {
1317040,
},
["Chute de Moa"] = {
1317257,
},
["Forçar Reação"] = {
1317478,
},
["Acender Lâmpada"] = {
1317591,
},
["Bússola de Smotts"] = {
1317849,
},
["Lendo"] = {
1317755,
},
["[DNT] Shadow Infusion"] = {
1317830,
},
["[DNT] Cage"] = {
1318022,
},
["Inspeção de Lydros"] = {
1318110,
},
["Concutido"] = {
1318185,
},
["Velocidade de Kalimdor"] = {
1318244,
},
["Teleportar para o Salão Púrpura"] = {
1318270,
},
["Teleporte para Cidadela Violeta"] = {
1318287,
},
["[DNT] Create Item"] = {
1318301,
1318304,
},
["Gemas de Mana"] = {
1318827,
},
["Modificar Chance de Acerto da Criatura"] = {
1318987,
},
["Flechas"] = {
1319092,
},
["DNT Green Glow"] = {
1319114,
},
["Balanço de Tela"] = {
1319201,
},
["Modificar Chance de Acerto de Feitiço da Criatura"] = {
1319206,
},
["Formas de Druida"] = {
1319289,
},
["Auras Druídicas"] = {
1319309,
},
["Iniciar Duelo"] = {
1319355,
},
["Lua Minguante"] = {
1319382,
},
["Modificar Aceleração da Criatura"] = {
1319446,
},
["Presente Festivo Misterioso"] = {
1319456,
},
["Criar Item"] = {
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
["Posturas"] = {
1319507,
},
["Erva de Tumba"] = {
1319539,
},
["Estase Esmeraldina"] = {
1319611,
1319623,
1328749,
},
["Maldições"] = {
1319652,
1319669,
},
["[DNT] Cosmetic Nature Channel"] = {
1319666,
},
["Ruínas"] = {
1319759,
},
["Bem me quer..."] = {
1320096,
},
["Mal me quer..."] = {
1320097,
},
["Bem me Quer!"] = {
1320105,
},
["Mal me Quer"] = {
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
["Raio Cosmético"] = {
1320512,
1287127,
},
["Conjurar Protetor do Pilar"] = {
1320904,
},
["Estocar Caixote"] = {
1320922,
},
["Coletar Dados"] = {
1320971,
},
["Lobos Espirituais"] = {
1321197,
},
["Moeda de Prata Brilhante"] = {
1321323,
},
["Criar Gatilho de Área"] = {
1321449,
},
["Sifonar o Túmulo"] = {
1321558,
1321560,
},
["Ação Evasiva"] = {
1321572,
},
["Recomposição de Podridão"] = {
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
["Sifonou o Túmulo Recentemente"] = {
1322311,
},
["Poder Cambiante"] = {
1322605,
},
["Capturando"] = {
1322629,
},
["Poder Cambiante Aprimorado"] = {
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
["Selos"] = {
1323522,
},
["[DNT] Collapse"] = {
1323526,
},
["Kill Credit"] = {
1323548,
1323657,
},
["Totens da Terra"] = {
1323772,
1323823,
},
["Totens do Ar"] = {
1323825,
},
["Totens do Fogo"] = {
1323844,
1323849,
},
["Totens da Água"] = {
1323858,
1323859,
},
["[DNT] Generic Reset"] = {
1323958,
1323959,
},
["Precisão Furiosa"] = {
1323963,
},
["Raiva Duradoura"] = {
1323964,
1323965,
1323966,
},
["Bebedor de Sangue"] = {
1323967,
1323968,
1323969,
},
["Aspectos"] = {
1324056,
},
["Determinação de Krol'Dok"] = {
1324296,
1324298,
},
["Domínio Ôgrico"] = {
1324308,
1324309,
1324682,
},
["Resistência ao Arcano Aumentada 5"] = {
1324311,
},
["Meditação Violeta"] = {
1324315,
1324318,
},
["Evocar Elemental Arcano"] = {
1324322,
1324323,
1326099,
},
["Défias Implacável"] = {
1324683,
1324684,
},
["Módulo de Assistência"] = {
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
["Máscara de Orc"] = {
1325081,
},
["[DNT] Boosted Rest"] = {
1325299,
},
["Forma Aperfeiçoada"] = {
1325508,
},
["Forma Ascendente"] = {
1325509,
},
["Enxame Fúngico"] = {
1325543,
},
["Redução de Recarga"] = {
1325739,
},
["Chamar Guarda"] = {
1325753,
1325754,
},
["Banido"] = {
1325755,
},
["Sendo Observado"] = {
1325762,
},
["Dispensa"] = {
1325764,
1291499,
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
["Chamar Gnolls"] = {
1325893,
},
["Prole de Samuro"] = {
1325971,
},
["Batida Terrestre"] = {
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
["Inspiração Sombria"] = {
1326159,
},
["Lançamento por IA"] = {
1326235,
},
["(DNT) Add Threat"] = {
1326850,
},
["Vitória"] = {
1326896,
},
["(DNT) Immol'thar Encounter Record Aura"] = {
1327009,
},
["Fome..."] = {
1327064,
},
["Aura Cosmética"] = {
1327211,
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
["Ding!"] = {
1328022,
},
["Eco de Luz"] = {
1328198,
},
["Eco de Sabedoria"] = {
1328206,
},
["Chamas Violeta"] = {
1328362,
1328364,
1328367,
1328371,
1328375,
1328376,
1328377,
},
["Esconjurar o Mal"] = {
1328370,
},
["[DNT] Quest Cleanup"] = {
1328389,
},
["Juramentado do Escudo"] = {
1328544,
1328551,
},
["Estoicismo"] = {
1328546,
},
["Luz Irrestrita"] = {
1328550,
},
["Vínculo Sagrado"] = {
1328569,
},
["Disciplina Predatória"] = {
1328613,
},
["[DNT] Hunter Pet Scaling (Old Testing Backup)"] = {
1328676,
},
["Presteza"] = {
1328825,
1328826,
1328827,
1328829,
1330741,
1330746,
1330763,
1330765,
},
["Água Fervente"] = {
1328846,
},
["Enlouquecido de Amor"] = {
1328906,
},
["Borrifada de Sangue"] = {
1329256,
},
["Compostura"] = {
1329265,
},
["Estocar"] = {
1329283,
1329549,
},
["Clarão de Aço"] = {
1329284,
},
["Faca de Bota"] = {
1329285,
1329286,
},
["Golpes Imprudentes"] = {
1329554,
1329555,
},
["Portal para Auberdine"] = {
1330423,
},
["Portal para Costa Sul"] = {
1330426,
},
["Portal para Theramore"] = {
1330427,
},
["Portal para Menethil"] = {
1330428,
},
["Portal para Grom'gol"] = {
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
["Marcador Arcano"] = {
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
["Profundezas Frígidas"] = {
1313978,
1313983,
},
["Lágrima da Angústia"] = {
1314294,
},
["Empunhar Eluvi'tor"] = {
1314917,
},
["Vinculação"] = {
1314923,
1314931,
},
["Chamar Espírito Antigo"] = {
1314956,
},
["Create Item"] = {
1314986,
},
["Sabedoria Ancestral"] = {
1315056,
1315067,
1315088,
},
["Sinalizar Mascote"] = {
1315246,
},
["Alcateia de Lobos Espectrais"] = {
1322724,
1323449,
1323877,
},
["Espírito da Alcateia de Lobos Espectrais"] = {
1323476,
1323902,
1323903,
},
["[DNT] Summon Spectral Wolf"] = {
1323493,
},
["Recusar Chamado"] = {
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
["Barraca do Aventureiro"] = {
1325147,
},
["Mascote de Batalha Periódico"] = {
308853,
},
["Bell Turned On Dummy"] = {
1240568,
},
["Ilusão"] = {
1267176,
},
["Intrusos!"] = {
1271419,
},
["Garrote Atroz"] = {
1271761,
},
["Revelar Forma"] = {
1275847,
},
["Comando: Morder!"] = {
1277741,
},
["Giro Dilacerante"] = {
1280011,
1296130,
},
["Forçar Obediência"] = {
1280081,
1280082,
1280085,
},
["Comando: Matar!"] = {
1282076,
1282082,
},
["Fúria de Mugg"] = {
1282386,
1282387,
},
["Conjunto de Maças"] = {
1282393,
},
["Conjunto de Malhos"] = {
1282394,
},
["Batida Esmagadora"] = {
1282396,
1282397,
},
["Batida Monstruosa"] = {
1282504,
},
["Juramento Imortal"] = {
1282511,
},
["Golpe Apodrecido"] = {
1282517,
1282519,
},
["Arpão"] = {
1282615,
1282659,
1282746,
1282753,
},
["Ensalmourar"] = {
1282845,
},
["Rito de Sangue"] = {
1282921,
1283033,
},
["Sangue Envenenado"] = {
1283019,
1283027,
},
["Seta de Sangue"] = {
1283034,
1290947,
},
["Dilúvio"] = {
1283233,
1283234,
1283237,
1283238,
1283241,
},
["Presença Horrenda"] = {
1283347,
1283348,
},
["Navis Mortis"] = {
1283527,
1283531,
},
["Ritual Profano"] = {
1283586,
},
["Jogar Dado!"] = {
1283849,
},
["Cerveja de Sal Marinho"] = {
1283854,
},
["Conflagração Brilhante"] = {
1283855,
},
["Obtendo Informações"] = {
1285368,
},
["Montar \"Guarda\""] = {
1285369,
},
["Comendo"] = {
1287151,
},
["Ameaçador"] = {
1287360,
},
["Investida Tricorne"] = {
1287876,
1287879,
},
["Conjurar Espírito"] = {
1289213,
1289276,
1289302,
},
["Alma Drenada"] = {
1289280,
},
["Batida Poderosa"] = {
1290463,
},
["Guincho Sônico"] = {
1290464,
},
["Seleção de Cristal"] = {
1290472,
},
["Energizando"] = {
1290818,
1290819,
1290822,
1290823,
},
["Potencializado por Pilar"] = {
1290858,
},
["(DNT) Primeval Elemental Freeze Self"] = {
1290868,
},
["(DNT) Drowned City Pearl Channel Visuals"] = {
1291446,
},
["Interromper Barreira"] = {
1291448,
1299337,
},
["Germinar"] = {
1291517,
},
["Regênese"] = {
1291672,
1310146,
1310148,
1310151,
},
["Encontrar Jogadores"] = {
1295543,
},
["(DNT) Beam Visuals"] = {
1300699,
},
["(DNT) Unstable Components Cosmetic Aura"] = {
1300979,
},
["Componentes Instáveis"] = {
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
["Essência Restauradora"] = {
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
["Transmutação Azul"] = {
1308151,
1308215,
},
["Transmutação Vermelha"] = {
1308153,
1308220,
1308221,
},
["Transmutação Amarela"] = {
1308154,
1308222,
1308223,
},
["Transmutação Verde"] = {
1308155,
1308224,
1308225,
},
["Aura Azul"] = {
1308171,
},
["Aura Vermelha"] = {
1308172,
},
["Aura Amarela"] = {
1308174,
},
["Aura Verde"] = {
1308175,
},
["Infusão Azul"] = {
1308216,
},
["Dessaturar"] = {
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
