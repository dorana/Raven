local _, database = ...
if database.expansion ~= "Forever" or database.spellDataLoaded then return end

local spells = {
["Bola de Fuego"] = {
8400,
8401,
8402,
9053,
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
},
["Escudo de Fuego"] = {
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
["Escudo de fuego II"] = {
184,
},
["Caminata de fuego activador (DND)"] = {
269,
},
["Inmolar"] = {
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
["Explosión de arrabio"] = {
15040,
15095,
425339,
},
["Resistencia al Fuego"] = {
27533,
28765,
1215509,
},
["Resguardo contra el Fuego"] = {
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
["Drenar vida"] = {
462221,
},
["Descarga de Fuego II"] = {
690,
},
["Invocar abisario"] = {
1322007,
},
["Descarga de fuego"] = {
701,
469370,
},
["Llamas infernales"] = {
711,
1949,
11683,
11684,
},
["Bastón de Fuego"] = {
749,
},
["Bastón de Fuego II"] = {
753,
},
["Elemental de Fuego"] = {
895,
},
["Efecto de piedra de fuego inferior"] = {
1054,
},
["Descarga de Fuego III"] = {
1084,
},
["Descarga de Fuego IV"] = {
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
["Llamas infernales II"] = {
1124,
},
["Resistir al Fuego"] = {
15123,
},
["Espíritu Arcano II"] = {
1450,
},
["Espíritu Arcano III"] = {
1451,
},
["Espíritu Arcano IV"] = {
1452,
},
["Espíritu Arcano V"] = {
1453,
},
["Bastón de Fuego III"] = {
1920,
},
["Bastón de Fuego IV"] = {
1921,
},
["Bastón de Fuego V"] = {
1922,
},
["Tótem abrasador"] = {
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
["Fogonazo"] = {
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
["Explosión de Fuego"] = {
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
["Golpe divino"] = {
1231493,
},
["Escudo de fuego III"] = {
2601,
},
["Escudo de fuego IV"] = {
2602,
},
["Damage 100 (TEST)"] = {
2653,
},
["Agostar"] = {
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
["Llamas infernales III"] = {
2951,
},
["Disparo de Fuego"] = {
3011,
6979,
6980,
},
["Efecto de Escudo de Fuego"] = {
3052,
},
["Efecto de escudo de fuego II"] = {
3053,
},
["Efecto de escudo de fuego III"] = {
3054,
},
["Efecto de Escudo de Fuego IV"] = {
3055,
},
["Descarga de Fuego"] = {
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
},
["Kev"] = {
3121,
},
["Detonación zapadora"] = {
3204,
},
["Ignición"] = {
3261,
412538,
412545,
1234540,
1300782,
},
["Latigazo de llamas"] = {
3356,
18543,
18958,
27655,
462386,
},
["Ráfaga de antorcha"] = {
3602,
},
["Atacar"] = {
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
["Bomba de la Hermandad"] = {
3718,
},
["Explosión de bomba de proximidad"] = {
3822,
},
["Dinamita burda"] = {
8333,
9002,
9003,
9004,
9009,
},
["Oveja explosiva"] = {
4050,
1236268,
},
["Detonación"] = {
4043,
9435,
11815,
25099,
436694,
1231313,
},
["Bala de cañón"] = {
4170,
},
["Inmolación"] = {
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
["Lluvia de Fuego"] = {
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
365188,
365196,
369330,
460692,
460698,
460699,
460700,
469990,
1213451,
},
["Teletransporte"] = {
20534,
20618,
},
["Aliento agostador"] = {
5010,
},
["Llamas vivas"] = {
5113,
},
["Fundir mineral"] = {
5159,
},
["Metal de arrabio"] = {
5213,
},
["Deflagración"] = {
20038,
20476,
27745,
461099,
462482,
462542,
462545,
462547,
1231607,
},
["Efecto de espada fanática"] = {
5263,
},
["Dolor abrasador"] = {
5676,
17919,
17920,
17921,
17922,
17923,
},
["Antorcha ardiendo"] = {
5679,
},
["Efecto de Llamas infernales"] = {
5857,
11681,
11682,
},
["Fuego de cañón de los Mares del Sur"] = {
6252,
},
["Lanzamiento de antorcha"] = {
6257,
},
["Encantamiento ígneo"] = {
6295,
},
["Llamarada ígnea"] = {
6297,
},
["Ráfaga de llamas"] = {
6305,
464558,
},
["Deflagración polimorfa"] = {
6345,
},
["Fuego de alma"] = {
6353,
17924,
},
["Crear piedra de fuego (inferior)"] = {
6366,
},
["Teletransporte de Ashcrombe"] = {
6422,
15742,
},
["Explosión de minero esquelético"] = {
6469,
},
["LeCraft Test Spell"] = {
6560,
},
["Golpe decisivo"] = {
455987,
455989,
457191,
457612,
461330,
},
["Explosión de vagón"] = {
6636,
},
["Disparo penetrante"] = {
6685,
},
["Pica llameante"] = {
6725,
8814,
},
["Silencio"] = {
1224125,
},
["Disparo explosivo"] = {
15495,
1213269,
},
["Explosión de barril"] = {
7082,
},
["Explosión de llamas"] = {
7101,
},
["Protección contra el Fuego"] = {
7230,
7231,
7232,
7234,
},
["Immolate Cumulative (TEST)"] = {
7288,
},
["Brillo del Fuego"] = {
1233832,
1233842,
1234862,
1234864,
1236879,
},
["Dinamita de las Minas de la Muerte"] = {
7395,
},
["Explotar"] = {
25698,
25699,
26059,
},
["Golpe de Fuego"] = {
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
["Caparazón inferno"] = {
7739,
},
["Filollamas"] = {
7806,
7807,
7808,
},
["Ofrenda de Ragnaros"] = {
7891,
},
["Proyectil detonante"] = {
7896,
},
["Llamas"] = {
7897,
12796,
15643,
19628,
29115,
1252794,
},
["Calor"] = {
7902,
},
["Lanzar dinamita"] = {
7978,
1291692,
1236269,
1294260,
},
["Incendiar área"] = {
8000,
},
["Arma Lengua de Fuego"] = {
8024,
8027,
8030,
16339,
16341,
16342,
461634,
},
["Proc de Arma Lengua de Fuego"] = {
8026,
8028,
8029,
10445,
16343,
16344,
},
["Choque de llamas"] = {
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
["Tótem de resistencia a la Escarcha"] = {
8181,
10478,
10479,
},
["Tótem de Magma"] = {
8187,
8190,
},
["Tótem de Magma Pasivo"] = {
8188,
},
["Tótem Lengua de Fuego"] = {
8227,
8230,
8249,
8250,
10521,
10526,
15036,
16387,
},
["Proc de Tótem Lengua de Fuego"] = {
8248,
8253,
10523,
16389,
},
["Tótem emanador de lava"] = {
8264,
8265,
1302351,
1302352,
},
["Tótem emanador de lava Pasivo"] = {
8266,
},
["Detonación de dinamita para tontos"] = {
8332,
23001,
},
["Nova de Fuego"] = {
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
},
["Tenacidad ardiente"] = {
8383,
},
["Detonación de seforio grande"] = {
8510,
},
["Detonación pequeña de seforio"] = {
8511,
},
["Dinamita"] = {
8800,
},
["Bomba"] = {
8858,
9143,
22334,
1318061,
},
["Aliento de llamas"] = {
8873,
9573,
16390,
16396,
17294,
18435,
20712,
23461,
},
["Fallo en las botas cohete"] = {
8893,
},
["Amplificar llamas"] = {
9482,
},
["Bola de fuego"] = {
9487,
1283086,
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
["Llamas abrasadoras"] = {
9552,
},
["Sacudida de llamas"] = {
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
["Autodetonación"] = {
9575,
},
["Torre Defias II"] = {
9773,
},
["Torre Defias III"] = {
9779,
},
["Autodestrucción"] = {
9874,
9879,
},
["Ataque de Lengua de Fuego"] = {
10444,
16368,
29469,
29470,
},
["Implosión"] = {
10451,
},
["Tótem de magma"] = {
10579,
10580,
10581,
10585,
10586,
10587,
},
["Tótem de magma Pasivo"] = {
10582,
10583,
10584,
},
["Pulverizador de llamas"] = {
10733,
441449,
},
["Granizo"] = {
1232764,
},
["Despedazar alma"] = {
10771,
},
["Llamas del Caos"] = {
10854,
},
["Invocar brasales"] = {
10869,
},
["Invocar sirviente ardiente"] = {
10870,
},
["Flema de llamas"] = {
11021,
},
["Acelerante"] = {
11069,
},
["Alma ardiente"] = {
11083,
},
["Lanzamiento de llamas"] = {
11100,
},
["Impacto"] = {
11103,
12355,
1239832,
},
["Ola explosiva"] = {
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
["Masa crítica"] = {
11115,
},
["Poder de fuego"] = {
11124,
},
["Combustión"] = {
11129,
28682,
},
["Piroexplosión"] = {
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
["Cambio a carpa"] = {
11391,
},
["TWEEP"] = {
11481,
},
["Salva de bolas de Fuego"] = {
11988,
11989,
15243,
15285,
16250,
17203,
22425,
23512,
1269457,
},
["Aliento de Fuego"] = {
12278,
},
["Llama de Hakkar"] = {
12354,
},
["Mortero goblin"] = {
13238,
},
["Casco de cohete goblin"] = {
13821,
},
["Jabinferno"] = {
12896,
},
["Aura de humo visual"] = {
12898,
},
["Escopeta dragón goblin"] = {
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
["Recargar explosión"] = {
13239,
},
["Deflagración fallida"] = {
13261,
},
["Fallo"] = {
13319,
},
["Antorcha"] = {
13381,
13382,
23202,
},
["Fuego de jade"] = {
13578,
},
["Resistencia - Fuego"] = {
13652,
1248239,
},
["Trampa de inmolación"] = {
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
["Trampa explosiva"] = {
13812,
13813,
14314,
14315,
14316,
14317,
},
["Salpicadura de magma"] = {
13879,
13880,
23378,
23379,
},
["Invocar engendro de Bael'Gar"] = {
13895,
},
["Arma ígnea"] = {
13897,
},
["Tormenta de Fuego"] = {
13899,
},
["Ráfaga ígnea"] = {
13900,
15668,
1294482,
},
["Alquitrán ardiente"] = {
14796,
14797,
},
["Fuego Sagrado"] = {
17140,
17141,
17142,
18165,
18167,
23860,
},
["Tótem agostador"] = {
15038,
},
["Marca de las llamas"] = {
15128,
25050,
1331324,
},
["Gota de llamas"] = {
15529,
15538,
},
["Cañón de llamas"] = {
15575,
},
["Avatar de la Llama"] = {
15636,
},
["Ataque de la llama visual"] = {
15650,
},
["Efecto visual de ataque de la llama"] = {
15651,
},
["Abrellamas"] = {
15743,
},
["Tótem Centella lunar"] = {
15787,
},
["Centella lunar"] = {
15789,
},
["Ají aliento de dragón"] = {
15851,
},
["Tótem Sacudida de llamas"] = {
15867,
},
["Inmolar visual pasivo"] = {
16003,
},
["Maldición de los Pirotigma"] = {
16071,
},
["Cadáver estragado ardiente"] = {
16146,
},
["Carne ardiente"] = {
16147,
},
["Lava"] = {
16455,
1313252,
},
["Babosa"] = {
16456,
},
["Bomba de aturdimiento"] = {
16497,
},
["Cólera de llamas"] = {
16560,
461152,
461153,
},
["Llamas de Shahram"] = {
16596,
},
["Rompellamas"] = {
16785,
},
["Conflagración"] = {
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
["Furia Carmesí"] = {
16843,
16844,
},
["Llamarada"] = {
23972,
},
["Aliento"] = {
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
["Escaldar"] = {
17276,
},
["Fuego de cañón"] = {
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
["Vientos ardientes"] = {
17293,
},
["Fundir huesos"] = {
17445,
},
["Mano de Thaurissan"] = {
17492,
},
["Luz en Fuego"] = {
17667,
},
["Erupción"] = {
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
["Ataque de piedra de fuego inferior"] = {
17809,
},
["Disminuir costo de maná: Fuego"] = {
17904,
},
["Ataque de piedra de fuego"] = {
17933,
},
["Ataque de piedra de fuego superior"] = {
17934,
},
["Ataque de piedra de fuego sublime"] = {
17935,
},
["Efecto de piedra de fuego"] = {
17936,
},
["Efecto de piedra de fuego superior"] = {
17940,
},
["Efecto de piedra de fuego sublime"] = {
17942,
},
["Crear piedra de fuego"] = {
17951,
},
["Crear piedra de fuego (superior)"] = {
17952,
},
["Crear piedra de fuego (sublime)"] = {
17953,
},
["Conflagrar"] = {
17962,
18930,
18931,
18932,
1293817,
1293818,
},
["Piroestruendo"] = {
18073,
18093,
1293803,
},
["Apocalipsis"] = {
18096,
},
["Secuelas"] = {
18118,
},
["Adrenalina ardiente"] = {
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
["Capa de Fuego"] = {
18374,
},
["Incinerar"] = {
23308,
23309,
412758,
429838,
462400,
1293812,
1293813,
},
["Ultravelocidad"] = {
1308733,
},
["Sombra ardiente"] = {
18789,
},
["Diablo"] = {
18874,
},
["Efecto muñeco de Inferno"] = {
18947,
},
["Panda"] = {
19231,
},
["Deflagración de Smokey"] = {
19237,
},
["Aliento de lava"] = {
19272,
21333,
444678,
444681,
},
["Llamas cauterizantes"] = {
19366,
},
["Calor agostador"] = {
19367,
},
["Quemadura de alma"] = {
19393,
},
["Flema de magma"] = {
19449,
19450,
460848,
461144,
461146,
},
["Grilletes de magma"] = {
19496,
},
["Cono de Fuego"] = {
19630,
},
["Fundir armadura"] = {
19631,
460890,
},
["Fuego creciente"] = {
19637,
},
["Tromba piroclasta"] = {
19641,
462395,
},
["Ignición de maná"] = {
19659,
19665,
},
["Fuego elemental"] = {
20564,
},
["Invocar a Ragnaros"] = {
19774,
},
["Inspirar"] = {
19779,
},
["Mano de Ragnaros"] = {
19780,
},
["Lanza flamígera"] = {
19781,
461142,
461143,
461189,
},
["Aniquilar"] = {
19811,
},
["Nova de Fuego visual"] = {
19823,
},
["Sanar a Ragnaros"] = {
19952,
},
["Llamas engullidoras"] = {
20019,
20021,
},
["Efecto de explosión de orbe"] = {
20037,
},
["Bomba viva"] = {
20475,
400613,
400614,
461090,
461105,
462402,
465725,
},
["Armagedón"] = {
20479,
461123,
461863,
},
["Erupción monumental"] = {
20483,
},
["Calor intenso"] = {
20532,
20533,
20676,
21155,
1309071,
1309072,
},
["Bomba divertida"] = {
20547,
},
["Explosión de magma"] = {
20565,
},
["Cólera de Ragnaros"] = {
20566,
},
["Emersión de Ragnaros"] = {
20568,
},
["Llamas superachicharradas"] = {
20570,
},
["Flecha abrasadora"] = {
20688,
429821,
},
["Ansiedad de separación"] = {
21095,
23492,
},
["Ráfaga de lava"] = {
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
["Ataque con bomba de aturdimiento"] = {
21188,
},
["Fundir arma"] = {
21387,
21388,
},
["Fusión de armadura trituradora"] = {
21559,
},
["Fuego de edificación"] = {
21650,
},
["Escudo de lava"] = {
21857,
21858,
},
["Testing Totem"] = {
22047,
},
["Testing Totem Passive"] = {
22049,
},
["Suelo caliente"] = {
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
["Aura de supresión"] = {
22247,
367427,
},
["Poder del linaje: rojo"] = {
22284,
22558,
},
["Poder del linaje: negro"] = {
22312,
22560,
},
["Aura de llamas"] = {
22436,
},
["Marca de detonación"] = {
22438,
22439,
},
["Llamas incipientes"] = {
22442,
1275553,
},
["Impactar mina terrestre"] = {
22498,
},
["Llama de las Sombras"] = {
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
426320,
426325,
},
["Apo Mekhanes Theos"] = {
22694,
},
["Efecto de Inferno"] = {
22703,
},
["Vulnerabilidad al fuego"] = {
22959,
},
["Llamas calurosas"] = {
23040,
},
["Aflicción del linaje: rojo"] = {
23155,
23168,
},
["Aura ritual e vela"] = {
23226,
},
["Encender carne"] = {
23315,
23316,
1234347,
},
["Tótem Nova de Fuego corrupto"] = {
23419,
},
["Fallo en transportador"] = {
23449,
},
["Daño por gran hoguera"] = {
23485,
},
["scaler test"] = {
23618,
},
["Lanza Fuego líquido"] = {
23970,
},
["Invocar fuego líquido"] = {
23971,
},
["Mejunje inestable"] = {
24024,
},
["Sangre corrupta"] = {
460770,
460771,
},
["Meteoro"] = {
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
["Fuego vil"] = {
24530,
},
["Niebla onírica"] = {
367723,
},
["Castigo Abisal"] = {
24803,
},
["Fuego infernal"] = {
24826,
},
["Bebé múrloc"] = {
24984,
},
["Perturbación del espíritu"] = {
25002,
},
["Mortero"] = {
25003,
},
["Lanzar objeto de pesadilla"] = {
25004,
},
["Activar torreta MJ"] = {
25026,
},
["Lanzallamas"] = {
25027,
25029,
1223461,
1223462,
},
["Resistencia: Resistencia al Fuego superior"] = {
25068,
},
["Resistencia: Resistencia a la Naturaleza superior"] = {
25069,
},
["Baile bebé múrloc"] = {
25165,
},
["Tumba de Escarcha"] = {
367718,
},
["Fiery Death DND"] = {
25170,
},
["Debilidad de Fuego"] = {
25177,
},
["Debilidad a la Escarcha"] = {
25178,
},
["Pisotón de trueno"] = {
455991,
457614,
459290,
},
["Poder de Fuego superior"] = {
26276,
},
["Fragmento de la estrella caída"] = {
1214223,
},
["Maldición del señor elemental"] = {
26977,
},
["Tótem Nova de Fuego"] = {
27623,
},
["Mina terrestre periódica"] = {
27999,
},
["Activador de mina terrestre"] = {
28000,
},
["Oleada de poder"] = {
415100,
},
["Relámpago Thadius visual"] = {
28136,
},
["Toque del Chocallamas"] = {
28329,
},
["Revancha del Chocallamas"] = {
28323,
},
["Chocallamas: inmolar visual"] = {
28330,
},
["Llamas purificadoras"] = {
28859,
29137,
},
["Fuego de los justos"] = {
28882,
1228267,
},
["Maestro de los elementos"] = {
29074,
},
["Brebaje festivo ígneo"] = {
29221,
},
["Aliento de Fuego de Festividad, efecto"] = {
29387,
},
["Aliento de Fuego de Festividad, efecto (NPC)"] = {
29403,
},
["Aliento de Fuego de Festividad, condicional (NPC)"] = {
29421,
},
["TEST Scorch"] = {
29515,
},
["Damage Bonfire (DND)"] = {
29831,
},
["Mortero picante"] = {
31364,
},
["Sumergir mascota"] = {
42598,
},
["¡Eres un zombi!"] = {
43869,
},
["Muerte de zombi"] = {
61454,
},
["Llamada de los elementos"] = {
66842,
},
["Llamada de los ancestros"] = {
66843,
},
["Llamada de los espíritus"] = {
66844,
},
["Agitación volcánica"] = {
1236152,
1236157,
},
["Fulgor viviente"] = {
364820,
364842,
461098,
461103,
},
["Invocar meteoro"] = {
364847,
},
["Salva de bolas de fuego"] = {
364895,
462398,
464592,
1222546,
},
["Rain of Fire"] = {
365100,
365128,
},
["Descarga de rubí"] = {
366831,
},
["Aliento de rubí"] = {
366907,
366908,
366910,
367840,
},
["Llamas de rubí"] = {
366909,
},
["Fuego"] = {
1290047,
},
["Zona en llamas"] = {
367686,
367688,
367692,
367717,
},
["Descarga de llama de las sombras"] = {
367708,
367710,
461252,
},
["Disparo corrupto"] = {
367890,
},
["Destruir aparato de supresión"] = {
368156,
},
["Marca de la llama"] = {
368520,
},
["Recalentamiento"] = {
436743,
},
["Calentamiento"] = {
400624,
400625,
},
["Descarga de Pirofrío"] = {
401502,
},
["Llama viva"] = {
401556,
401558,
},
["Resguardo avanzado"] = {
412115,
428738,
},
["Aplicando calor"] = {
401981,
469865,
},
["Descarga de caos"] = {
403629,
},
["Lago de fuego"] = {
403650,
},
["Diluvio torrencial"] = {
405360,
},
["Latigazo de lava"] = {
408507,
},
["Incendio"] = {
412286,
},
["Poder con hechizos"] = {
412322,
},
["Fuego solar"] = {
1280669,
},
["Tótem Furia de arrabio corrupta"] = {
414791,
414900,
414901,
419636,
},
["Furia de arrabio corrupta"] = {
414907,
414908,
},
["Maña mental"] = {
415140,
},
["Quemar"] = {
454042,
1227180,
},
["Pesadilla espeluznante"] = {
420850,
420861,
},
["Pastel malévolo"] = {
421268,
421276,
},
["Indiscriminate Outburst"] = {
423253,
},
["Preservación cronoestática"] = {
436516,
436517,
443369,
},
["Fire Damage Check"] = {
425225,
},
["Burning"] = {
425226,
},
["Pelaje enmarañado grasoso"] = {
425893,
},
["Invocación"] = {
426245,
426331,
},
["Llama"] = {
426311,
},
["Aura de inmolación"] = {
427725,
427726,
461053,
461054,
469357,
1219390,
1234545,
},
["Armadura de arrabio"] = {
428741,
428743,
},
["Descarga de fuego fardo"] = {
428878,
},
["Sacrificio ritual"] = {
432106,
},
["Avivar la llama"] = {
1230242,
},
["Traspié piromántico"] = {
435205,
},
["Traspié piromántico (absorción de escarcha)"] = {
435206,
},
["Desguarnecer"] = {
435467,
442206,
},
["Impacto infernal"] = {
436479,
},
["Protocolo de defensa: Adiós"] = {
436534,
},
["Aliento de fuego dentado"] = {
436817,
},
["Ascuas de escoria"] = {
436822,
436823,
},
["Enjambre de carroña"] = {
460759,
460760,
462999,
},
["Invocar infernal"] = {
437933,
1231906,
1328069,
},
["Presencia infernal"] = {
437840,
1231897,
},
["Puñetazo de fuego dentado"] = {
438683,
438704,
439154,
},
["Fuego dentado"] = {
438710,
440014,
441281,
},
["Bomba incendiaria"] = {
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
["Exterminación"] = {
440870,
440873,
},
["Marca del caos"] = {
440895,
},
["Lazo infernal"] = {
1312052,
},
["Parche de fuego"] = {
445552,
469622,
},
["¡¡En llamas!!"] = {
445555,
},
["Sueños disecados"] = {
446639,
},
["Mirada abrasadora"] = {
446702,
},
["Favor de Fuego"] = {
453085,
},
["Machaque creciente"] = {
455994,
457613,
461352,
},
["Noble"] = {
456400,
},
["Trance de fuego"] = {
457558,
},
["¡Fuego de alma!"] = {
457643,
},
["Tim's Test Fireball"] = {
458819,
},
["Calor sofocante"] = {
461346,
},
["Error de reembaucador"] = {
459164,
},
["Devastación del destructor"] = {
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
["Nova abisal"] = {
460401,
},
["Patada de querosén"] = {
462258,
462260,
},
["Rebanacaos"] = {
460408,
},
["En llamas"] = {
1298896,
},
["Corazón de carbón"] = {
462687,
},
["Muro de llamas"] = {
461022,
},
["Lanza de llamas"] = {
461139,
1236884,
},
["Llamarada enfurecida"] = {
461056,
},
["Grilletes abrasadores"] = {
461874,
461875,
461888,
},
["Charco de fuego"] = {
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
["Resistencia - Coronación hidraxiana"] = {
461127,
},
["Charco de magma"] = {
461133,
461140,
},
["¡Erupción!"] = {
461203,
461205,
462569,
},
["El Núcleo de Magma"] = {
461228,
461230,
},
["Invocar can del Núcleo"] = {
461266,
},
["S03 - Molten Core - Alternate Fire Resist Aura"] = {
461283,
},
["Tótem de fuego embravecido"] = {
461297,
},
["Explosión"] = {
462401,
465155,
465727,
1220830,
},
["Sirviente de la Llama y Escama"] = {
464591,
},
["Heridas ardientes"] = {
466195,
},
["Humo"] = {
466647,
},
["Kris's Test Spell"] = {
467055,
},
["Aliento de dragón"] = {
1220410,
1220411,
},
["Del Vacío"] = {
467345,
},
["Crepuscular"] = {
467361,
},
["Fuego salvaje"] = {
467489,
},
["Golpe sañoso"] = {
468076,
},
["Salva de fuego"] = {
469055,
},
["Salva de relámpagos"] = {
469058,
},
["Descarga prismática"] = {
469059,
},
["Deleite de diablillo"] = {
469222,
},
["Aliento de deflagración"] = {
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
["¡En llamas!"] = {
469624,
1234825,
},
["Trampa de arena explosiva"] = {
473496,
},
["Ardiendo"] = {
1213915,
1213916,
1221325,
},
["Filo de obsidiana"] = {
1213941,
1214069,
1214115,
},
["Probar antorcha"] = {
1217158,
},
["Calor intolerable"] = {
1217775,
1217868,
},
["Remolino de llamas"] = {
1219387,
1219388,
},
["Atracción de los condenados"] = {
1219420,
},
["Llama de las sombras"] = {
1219429,
1228049,
},
["Corona de llamas"] = {
1220431,
1220441,
1220829,
},
["Telarañas ardientes"] = {
1222097,
},
["Orbe incendiario"] = {
1222702,
1222709,
1222771,
},
["Colisión inferno"] = {
1222774,
},
["Colisión incendiaria"] = {
1222775,
1222776,
1222777,
},
["Luz"] = {
1222932,
1222950,
},
["Resto ardiente"] = {
1222938,
1222939,
1222941,
},
["Roca incendiaria"] = {
1222943,
},
["Roca fundida"] = {
1222944,
},
["Restos fundidos"] = {
1222945,
},
["Catástrofe"] = {
1225972,
},
["Cartucho explosivo"] = {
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
["Brea ardiente"] = {
1228495,
},
["Aceite ardiente"] = {
1228503,
1228509,
},
["Llama de rectitud"] = {
1229226,
},
["Conflagración divina"] = {
1229372,
1229397,
},
["Sentencia de ejecución"] = {
1229508,
},
["Cólera de la Cruzada"] = {
1230145,
},
["Luz moribunda"] = {
1230270,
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
["Erupción ígnea"] = {
1230637,
},
["Llama sanguínea"] = {
1230716,
1230809,
},
["Armamentos fundidos"] = {
1230990,
1235322,
},
["Asalto infundido"] = {
1230996,
1235321,
},
["Descomposición fundida"] = {
1230997,
},
["Remanente fundido"] = {
1230998,
1231000,
},
["Cuenco fundido"] = {
1231133,
1231282,
1231376,
},
["Aliento de dracoleón"] = {
1231248,
1231249,
},
["Agitar antorcha"] = {
1231293,
},
["Lanzar antorcha"] = {
1231297,
},
["Prender fuego"] = {
1231301,
},
["Rayos divinos"] = {
1231487,
},
["Marca divina"] = {
1231500,
},
["Punto de fusión"] = {
1231561,
},
["Despertar de las cenizas"] = {
1231618,
1231654,
},
["Flamas del rojo"] = {
1231625,
},
["Flechas escarlata"] = {
1231669,
},
["Combate con mortero"] = {
1231703,
1231704,
1231707,
1233016,
},
["Aliento opaco"] = {
1231993,
},
["Ventilación abrasadora"] = {
1232018,
},
["Llamarada carmesí"] = {
1232097,
1237171,
},
["Ambición"] = {
1232043,
},
["Caladbolg"] = {
1232323,
1232326,
1232718,
},
["Salva radiante"] = {
1232761,
},
["Flecha escarlata"] = {
1232840,
},
["Misiles radiantes"] = {
1233078,
1233079,
},
["Torrente de fuego"] = {
1233570,
1233571,
1233625,
},
["Agarre escarlata"] = {
1233847,
},
["Descarga de pirofrío"] = {
1237312,
1237313,
},
["Maderas viles"] = {
1240694,
1240707,
},
["Ráfaga solar"] = {
1242871,
},
["Machaque abrasadora"] = {
1243974,
},
["Descargas llameantes"] = {
1244896,
},
["Rugido de llamas"] = {
1245130,
},
["Nova de fuego"] = {
1248008,
},
["Celda de combustible inestable"] = {
1251362,
},
["Lanzamiento fallado"] = {
1251364,
},
["Secándose"] = {
1251791,
},
["Aliento fétido"] = {
1297653,
},
["Detonación salvaje"] = {
1254518,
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
["Quemar palo"] = {
1260464,
},
["Quemando cosas"] = {
1260618,
},
["MRN Test Spell"] = {
1265376,
},
["Colisión de llamas"] = {
1269434,
},
["Bajo encantamiento"] = {
1270781,
},
["Energizado"] = {
1290510,
1290511,
1290512,
1290513,
},
["Lluvia de fuego"] = {
1282380,
1282381,
1282383,
1282384,
1282385,
},
["Cristal de canalización"] = {
1285835,
},
["Calidez"] = {
1289378,
},
["Invocar asistente en llamas"] = {
1291218,
},
["Pólvora explosiva de seforio"] = {
1291346,
},
["Abrasar"] = {
1291570,
},
["Escupellamas"] = {
1291662,
},
["Ataque de hidra"] = {
1292738,
},
["Entrar en combustión"] = {
1293228,
},
["Tortura"] = {
1293429,
},
["Torturado"] = {
1293451,
},
["Marca demoníaca"] = {
1293696,
1293698,
},
["Filo ardiente"] = {
1294269,
},
["Armamentos ígneos"] = {
1294270,
},
["Incinerador"] = {
1294537,
},
["Robot de entregas de Vista Eterna"] = {
1295633,
},
["Erupción de lava"] = {
1297431,
},
["Nova explosiva"] = {
1298428,
},
["Ignición de arma"] = {
1298437,
1298438,
},
["Esquirla rúnica explosiva"] = {
1298856,
1299013,
1299048,
},
["Abrasión de escarcha"] = {
1300130,
},
["Inflamable"] = {
1301928,
},
["Canalizar las llamas"] = {
1302347,
},
["Baluarte de estaciones perdidas"] = {
1306675,
},
["Yjn'raathma, Espada del viento tranquilo"] = {
1306934,
},
["Colmillo izquierdo de Umbrinoth"] = {
1309321,
},
["Colmillo derecho de Umbrinoth"] = {
1309323,
},
["Llamarada renovadora"] = {
1314415,
},
["Daño con el tiempo pasivo"] = {
1315859,
},
["Bomba pequeña"] = {
1318031,
},
["Bomba grande"] = {
1318068,
},
["Bomba enorme"] = {
1318121,
},
["Mod de probabilidad de golpe con hechizos de criatura"] = {
1319206,
},
["Celeridad de criaturas modificada"] = {
1319446,
},
["Invocar compañero ardiente"] = {
1267194,
},
["Escamas abrasadoras"] = {
1271604,
},
["Garfas ígneas"] = {
1287756,
},
["Calor irradiante"] = {
1310266,
1310267,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
