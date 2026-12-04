local _, database = ...
if database.expansion ~= "Forever" or database.spellDataLoaded then return end

local spells = {
["Bola de Fuego"] = {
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
["Escudo de Fuego II"] = {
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
["Custodia de Fuego"] = {
8457,
8458,
10223,
10225,
15041,
},
["Drenar vida"] = {
462221,
},
["Descarga de Fuego II"] = {
690,
},
["Descarga de Fuego"] = {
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
["Piroinferno"] = {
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
["Efecto de pirorroca inferior"] = {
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
461088,
461111,
1220927,
},
["Piroinferno II"] = {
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
["Bengala"] = {
462482,
462542,
462545,
462547,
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
["Escudo de Fuego III"] = {
2601,
},
["Escudo de Fuego IV"] = {
2602,
},
["Damage 100 (TEST)"] = {
2653,
},
["Resistencia al Fuego"] = {
27533,
28765,
1215509,
},
["Chamuscar"] = {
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
["Piroinferno III"] = {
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
["Efecto de Escudo de Fuego II"] = {
3053,
},
["Efecto de Escudo de Fuego III"] = {
3054,
},
["Efecto de Escudo de Fuego IV"] = {
3055,
},
["Kev"] = {
3121,
},
["Explosión zapadora"] = {
3204,
},
["Ignición"] = {
3261,
412538,
412545,
1234540,
1300782,
},
["Látigo de llamas"] = {
3356,
18543,
18958,
27655,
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
["Bomba del Sindicato"] = {
3718,
},
["Explota bomvba de proximidad"] = {
3822,
},
["Dinamita gruesa"] = {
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
1282380,
1282381,
1282383,
1282384,
1282385,
},
["Teletransporte"] = {
20534,
20618,
},
["Aliento chamuscador"] = {
5010,
},
["Llamas vivientes"] = {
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
462401,
465155,
465727,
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
["Poder de Fuego"] = {
11124,
},
["Efecto de piroinferno"] = {
5857,
11681,
11682,
},
["Cañon de disparo del Mar Sur"] = {
6252,
},
["Lanzamiento de antorcha"] = {
6257,
},
["Encantamiento abrasador"] = {
6295,
},
["Llamarada abrasadora"] = {
6297,
},
["Rágada de llamas"] = {
6305,
},
["Deflagración polimórfica"] = {
6345,
},
["Fuego de alma"] = {
6353,
17924,
},
["Crear piedra de fuego"] = {
6366,
17952,
17953,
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
["Protección al Fuego"] = {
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
["Balas inferno"] = {
7739,
},
["Filollamas"] = {
7806,
7807,
7808,
},
["Regalo de Ragnaros"] = {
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
["calor"] = {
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
["Arma lengua de Fuego"] = {
8024,
8027,
8030,
16339,
16341,
16342,
},
["Prec de Arma lengua de Fuego"] = {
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
["Tótem de magma"] = {
8187,
8190,
10579,
10580,
10581,
10585,
10586,
10587,
},
["Tótem de magma Pasivo"] = {
8188,
10582,
10583,
10584,
},
["Tótem lengua de Fuego"] = {
8227,
8249,
10526,
16387,
},
["Tótem Lengua de Fuego"] = {
8230,
8250,
10521,
15036,
},
["Prec de Tótem lengua de Fuego"] = {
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
["Detonación de dinamita Ez-Thro"] = {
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
1248008,
},
["Tenacidad ardiente"] = {
8383,
},
["Fuego trasero de gran marforio"] = {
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
["Aliento de llamarada"] = {
8873,
9573,
16390,
16396,
17294,
18435,
20712,
23461,
},
["Fallo en aceleración de cohetes"] = {
8893,
},
["Fuegolunar"] = {
15789,
},
["Amplificar llamas"] = {
9482,
},
["Llamas punzantes"] = {
9552,
},
["Sacudón de llamas"] = {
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
["Torre defias II"] = {
9773,
},
["Torre defias III"] = {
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
["Pulverizallamas"] = {
10733,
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
["Invocar ascuas"] = {
10869,
},
["Invocar a sirviente ardiente"] = {
10870,
},
["Escupellamas"] = {
11021,
},
["Acelerante"] = {
11069,
},
["Alma ardiente"] = {
11083,
},
["Lanzallamas"] = {
11100,
1223461,
1223462,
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
["Lluvia de bolas de Fuego"] = {
11988,
11989,
15243,
15285,
16250,
17203,
22425,
23512,
364895,
},
["Garganta de Fuego"] = {
12278,
},
["Llama de Hakkar"] = {
12354,
},
["Mortero goblin"] = {
13238,
},
["Casco cohete goblin"] = {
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
["Fuego de Jade"] = {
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
["Gapo de magma"] = {
13879,
13880,
23378,
23379,
},
["Invocar a aparición de Bael'Gar"] = {
13895,
},
["Arma abrasadora"] = {
13897,
},
["Tormenta de Fuego"] = {
13899,
},
["Ráfaga abrasadora"] = {
13900,
15668,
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
["Tótem chamuscador"] = {
15038,
},
["Marca de las llamas"] = {
15128,
25050,
1331324,
},
["Gota de llama"] = {
15529,
15538,
},
["Cañón de llamas"] = {
15575,
},
["Avatar de la Llama"] = {
15636,
},
["Visualización de ataque de la llama"] = {
15650,
},
["Efecto de visualización de ataque de la llama"] = {
15651,
},
["Abrellamas"] = {
15743,
},
["Tótem de llama de luna"] = {
15787,
},
["Chili de aliento de dragón"] = {
15851,
},
["Tótem Sacudida de llamas"] = {
15867,
},
["Visualización de inmolación Pasivo"] = {
16003,
},
["Maldición de los Pirotigma"] = {
16071,
},
["Cadáver enfurecido ardiente"] = {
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
["Cólera llameante"] = {
16560,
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
["Furia carmesí"] = {
16843,
16844,
},
["Llamarada"] = {
23972,
},
["Respiración"] = {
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
["Ataque pirorroca inferior"] = {
17809,
},
["Reducir coste de maná: Fuego"] = {
17904,
},
["Ataque pirorroca"] = {
17933,
},
["Ataque pirorroca superior"] = {
17934,
},
["Ataque sublimede piropiedra"] = {
17935,
},
["Efecto pirorroca"] = {
17936,
},
["Efecto de pirorroca superior"] = {
17940,
},
["Efecto sublime de piropiedra"] = {
17942,
},
["Crear pirorroca"] = {
17951,
},
["Conflagrar"] = {
17962,
18930,
18931,
18932,
1293817,
1293818,
},
["Piroclasma"] = {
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
["Encantado"] = {
1270781,
},
["Capa de Fuego"] = {
18374,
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
["Efecto cebo de Inferno"] = {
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
["Calor marchitante"] = {
19367,
},
["Quemadura de alma"] = {
19393,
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
["Chorro de magma"] = {
19449,
19450,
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
["Barrera piroclasta"] = {
19641,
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
["Lanza llameante"] = {
19781,
},
["Aniquilar"] = {
19811,
},
["Visualización de Nova de Fuego"] = {
19823,
},
["Curar a Ragnaros"] = {
19952,
},
["Llamas envolventes"] = {
20019,
20021,
},
["Efecto de explosión de orbe"] = {
20037,
},
["Bomba viviente"] = {
20475,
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
["Ragnaros se yergue"] = {
20568,
},
["Llamas superachicharradas"] = {
20570,
},
["Flecha punzante"] = {
20688,
},
["Anxiedad de separación"] = {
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
["Fusión de armadura disgregada"] = {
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
["Poder del enjambre: rojo"] = {
22284,
22558,
},
["Poder del enjambre: negro"] = {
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
},
["Apo Mekhanes Theos"] = {
22694,
},
["Efecto de inferno"] = {
22703,
},
["Vulnerabilidad de Fuego"] = {
22959,
},
["Llamas calurosas"] = {
23040,
},
["Aflicción del enjambre: rojo"] = {
23155,
23168,
},
["Aura ritual e vela"] = {
23226,
},
["Ignición de la carne"] = {
23315,
23316,
1234347,
},
["Tótem corrupto de nova de Fuego"] = {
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
["Pirovil"] = {
24530,
},
["Niebla del sueño"] = {
367723,
},
["Castigo abisal"] = {
24803,
},
["Fuego infernal"] = {
24826,
},
["Bebé múrloc"] = {
24984,
},
["Transtorno del espíritu"] = {
25002,
},
["Mortero"] = {
25003,
},
["Lanzar objeto de pesadilla"] = {
25004,
},
["Activar torreta"] = {
25026,
},
["Lanzafuegos"] = {
25027,
25029,
},
["Resistencia - Gran resistencia al Fuego"] = {
25068,
},
["Resistencia - Gran resistencia a la Naturaleza"] = {
25069,
},
["Baile bebé múrloc"] = {
25165,
},
["Tumba escarchada"] = {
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
["Poder superior de Fuego"] = {
26276,
},
["Fragmento de la estrella caída"] = {
1214223,
},
["Maldición del Señor Elemental"] = {
26977,
},
["Tótem Nova de Fuego"] = {
27623,
},
["Periodicidad de mina terrestre"] = {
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
["Venganza del Chocallamas"] = {
28323,
},
["Chocallamas: visualización de inmolar"] = {
28330,
},
["Llamas purgadoras"] = {
28859,
29137,
},
["Fuego justo"] = {
28882,
1228267,
},
["Maestro de los elementos"] = {
29074,
},
["Cebada abrasadora del Festival"] = {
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
["Flecha abrasadora"] = {
429821,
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
["¡Te has transformado en zombi!"] = {
43869,
},
["Zombi muere"] = {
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
["Invocar can del Núcleo"] = {
461266,
},
["Radiación viviente"] = {
364820,
364842,
461098,
461103,
},
["Infierno"] = {
364838,
},
["Meteorito"] = {
364844,
460883,
462582,
462778,
462779,
462780,
463661,
},
["Llamar meteorito"] = {
364847,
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
["Llamas rubí"] = {
366909,
},
["Fuego"] = {
1290047,
},
["Lanzar antorcha"] = {
1231297,
},
["Zona en llamas"] = {
367686,
367688,
367692,
367717,
},
["Descarga de Pirosombra"] = {
367708,
367710,
},
["Disparo corrupto"] = {
367890,
},
["Destruir instrumento de supresión"] = {
368156,
},
["Marca de llama"] = {
368520,
},
["Bomba viva"] = {
400613,
400614,
461090,
461105,
462402,
465725,
},
["Calentamiento"] = {
400624,
400625,
},
["Descarga de Pirofrío"] = {
401502,
1237312,
1237313,
},
["Llama viva"] = {
401556,
401558,
},
["Protección avanzada"] = {
412115,
428738,
},
["Aplicar calor"] = {
401981,
},
["Descarga de caos"] = {
403629,
},
["Lago de Fuego"] = {
403650,
},
["Chaparrón torrencial"] = {
405360,
},
["Latigazo de lava"] = {
408507,
},
["Resguardo contra el Fuego"] = {
412214,
412218,
412230,
412231,
412232,
},
["Consunción"] = {
412286,
},
["Poder con hechizos"] = {
412322,
},
["Fuego solar"] = {
1280669,
},
["Tótem Furia de arrabio corrupto"] = {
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
},
["Pesadilla espeluznante"] = {
420850,
420861,
},
["Pastel malévolo"] = {
421268,
421276,
},
["Estallido indiscriminado"] = {
423253,
},
["Preservación cronostática"] = {
436516,
436517,
443369,
},
["Comprobación de daño de Fuego"] = {
425225,
},
["Ardiendo"] = {
425226,
1213915,
1213916,
1221325,
1298896,
},
["Pelaje grasiento"] = {
425893,
},
["Invocación"] = {
426245,
426331,
},
["Llama"] = {
426311,
},
["Pirosombra"] = {
426320,
426325,
1219429,
1228049,
},
["Aura de Inmolación"] = {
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
["Descarga de Fuegotorvo"] = {
428878,
},
["Sacrificio ritual"] = {
432106,
},
["Percance piromántico"] = {
435205,
},
["Percance piromántico (absorción de Escarcha)"] = {
435206,
},
["Desmantelar"] = {
435467,
442206,
},
["Impacto infernal"] = {
436479,
},
["Arma Lengua de Fuego"] = {
461634,
},
["Protocolo de defensa: adiós"] = {
436534,
},
["Sobrecalentamiento"] = {
436743,
},
["Aliento de fuegocohete"] = {
436817,
},
["Ascuas de escoria"] = {
436822,
436823,
},
["Enjambre carroñero"] = {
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
["Puñetazo de fuegocohete"] = {
438683,
438704,
439154,
},
["Fuegocohete"] = {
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
["Exterminio"] = {
440870,
440873,
},
["Marca de caos"] = {
440895,
},
["Pulverizador de llamas"] = {
441449,
},
["Lazo infernal"] = {
1312052,
},
["Zona de fuego"] = {
445552,
469622,
},
["¡Ardiendo!"] = {
445555,
469624,
1234825,
},
["Sueños desecados"] = {
446639,
},
["Mirada abrasadora"] = {
446702,
},
["Favor de Fuego"] = {
453085,
},
["Pisotón trueno"] = {
455991,
457614,
459290,
},
["Machaque creciente"] = {
455994,
457613,
461352,
},
["Noble"] = {
456400,
},
["Trance ígneo"] = {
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
["Avería del replanificador"] = {
459164,
},
["Devastación del Destructor"] = {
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
["Patada de queroseno"] = {
462258,
462260,
},
["Trituradora del caos"] = {
460408,
},
["Flema de magma"] = {
460848,
461144,
461146,
},
["Corazón de ceniza"] = {
462687,
},
["Muro ígneo"] = {
461022,
},
["Lanza flamígera"] = {
461139,
461142,
461143,
461189,
1236884,
},
["Bengala enfurecida"] = {
461056,
},
["Cadenas agostadoras"] = {
461874,
461875,
461888,
},
["Charco de Fuego"] = {
461062,
462272,
462273,
462274,
},
["Resistencia - Coronación de Hydraxis"] = {
461127,
},
["Charco de magma"] = {
461133,
461140,
},
["Cólera de llamas"] = {
461152,
461153,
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
["Furia de Pirosombra"] = {
461252,
},
["S03 - Núcleo de magma - Aura de resistencia al Fuego alternativa"] = {
461283,
},
["Tótem de fuego embravecido"] = {
461297,
},
["Charco de fuego"] = {
461798,
461812,
1310497,
1326144,
1326146,
},
["Latigazo de llamas"] = {
462386,
},
["Tromba piroclástica"] = {
462395,
},
["Salva de bolas de Fuego"] = {
462398,
464592,
1222546,
1269457,
},
["Ráfaga de llamas"] = {
464558,
},
["Sirviente de la llama y la escama"] = {
464591,
},
["Heridas llameantes"] = {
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
["Vacío"] = {
467345,
},
["Crepusculín"] = {
467361,
},
["Fuego salvaje"] = {
467489,
},
["Golpe sañoso"] = {
468076,
},
["Salva de Fuego"] = {
469055,
},
["Salva de relámpagos"] = {
469058,
},
["Descarga centelleante"] = {
469059,
},
["Deleite de diablillo"] = {
469222,
},
["Aliento de bengala"] = {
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
["Aplicando calor"] = {
469865,
},
["Trampa de arena explosiva"] = {
473496,
},
["Filo de obsidiana"] = {
1213941,
1214069,
1214115,
},
["Antorcha de prueba"] = {
1217158,
},
["Calor insoportable"] = {
1217775,
1217868,
},
["Remolino de llamas"] = {
1219387,
1219388,
},
["Arrastre de los Malditos"] = {
1219420,
},
["Corona de llamas"] = {
1220431,
1220441,
1220829,
},
["Explosión"] = {
1220830,
1231607,
},
["Redes ardientes"] = {
1222097,
},
["Orbe incendiario"] = {
1222702,
1222709,
1222771,
},
["Colisión del infierno"] = {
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
["Remanente ígneo"] = {
1222938,
1222939,
1222941,
},
["Peñasco incendiario"] = {
1222943,
},
["Roca fundida"] = {
1222944,
},
["Restos de magma"] = {
1222945,
},
["Catástrofe"] = {
1225972,
},
["Quemadura"] = {
1227180,
},
["Concha explosiva"] = {
1228165,
1228170,
1228339,
1228444,
1228457,
1228467,
1228493,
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
["Ira de la Cruzada"] = {
1230145,
},
["Incendiar"] = {
1230242,
},
["Luz moribunda"] = {
1230270,
},
["Catedral en colapso"] = {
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
["Armamento de magma"] = {
1230990,
1235322,
},
["Asalto imbuido"] = {
1230996,
1235321,
},
["Descomposición de magma"] = {
1230997,
},
["Remanente de magma"] = {
1230998,
1231000,
},
["Cuenco de arrabio"] = {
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
["Prender fuego"] = {
1231301,
},
["Descargas divinas"] = {
1231487,
},
["Marca divina"] = {
1231500,
},
["Punto de fusión"] = {
1231561,
},
["Estela de cenizas"] = {
1231618,
1231654,
},
["Llamas del rojo"] = {
1231625,
},
["Flechas Escarlata"] = {
1231669,
},
["Combate con mortero"] = {
1231703,
1231704,
1231707,
1233016,
},
["Aliento deslustrado"] = {
1231993,
},
["Respiradero abrasador"] = {
1232018,
},
["Bengala carmesí"] = {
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
["Flecha Escarlata"] = {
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
["Agarre Escarlata"] = {
1233847,
},
["Cartucho explosivo"] = {
1237323,
1237324,
},
["Disparo de cañón"] = {
1239456,
},
["Maderas viles"] = {
1240694,
1240707,
},
["Ráfaga solar"] = {
1242871,
},
["Machaque humeante"] = {
1243974,
},
["Descargas llameantes"] = {
1244896,
},
["Rugido de llamas"] = {
1245130,
},
["Célula de combustible inestable"] = {
1251362,
},
["Fallar lanzamiento"] = {
1251364,
},
["Secándote"] = {
1251791,
},
["Aliento repugnante"] = {
1297653,
},
["Detonación salvaje"] = {
1254518,
},
["Omnigolpe"] = {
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
["Energizado"] = {
1290510,
1290511,
1290512,
1290513,
},
["Cristal de canalización"] = {
1285835,
},
["Calidez"] = {
1289378,
},
["Invocar ayudante ígneo"] = {
1291218,
},
["Pólvora de seforio"] = {
1291346,
},
["Abrasamiento"] = {
1291570,
},
["Eructo de Fuego"] = {
1291662,
},
["Golpe de hidra"] = {
1292738,
},
["Entrar en combustión"] = {
1293228,
},
["Tortura"] = {
1293429,
},
["Bajo tortura"] = {
1293451,
},
["Marca demoníaca"] = {
1293696,
1293698,
},
["Filo Ardiente"] = {
1294269,
},
["Armamentos ígneos"] = {
1294270,
},
["Ráfaga ígnea"] = {
1294482,
},
["Incinerador"] = {
1294537,
},
["Robot repartidor de Vista Eterna"] = {
1295633,
},
["Erupción de lava"] = {
1297431,
},
["Aliento"] = {
1297588,
},
["Nova explosiva"] = {
1298428,
},
["Ignición de arma"] = {
1298437,
1298438,
},
["Fragmento de runa explosivo"] = {
1298856,
1299013,
1299048,
},
["Abrasión de Escarcha"] = {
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
["Yjn'raathma, Espada del Viento Quedo"] = {
1306934,
},
["Colmillo izquierdo de Umbrinoth"] = {
1309321,
},
["Colmillo derecho de Umbrinoth"] = {
1309323,
},
["Llamarada de renovación"] = {
1314415,
},
["Daño en el tiempo pasivo"] = {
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
["Probabilidad de golpear con hechizos de criaturas modificada"] = {
1319206,
},
["Celeridad de criaturas modificada"] = {
1319446,
},
["Invocar abisario"] = {
1322007,
},
["Invocar compañero ígneo"] = {
1267194,
},
["Escamas abrasadoras"] = {
1271604,
},
["Garfas ígneas"] = {
1287756,
},
["Calor radiante"] = {
1310266,
1310267,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
