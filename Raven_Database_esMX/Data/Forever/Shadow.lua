local _, database = ...
if database.expansion ~= "Forever" or database.spellDataLoaded then return end

local spells = {
["Fear (NYI)"] = {
16,
},
["Aturdir"] = {
20310,
},
["Invisibilidad inferior"] = {
7870,
},
["Editor Test Spell"] = {
68,
},
["Entorpecer"] = {
11443,
12552,
20812,
29212,
402808,
1238366,
1239241,
1250426,
},
["Piedra de hechizo"] = {
128,
},
["Corrupción"] = {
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
["Llamada del Vacío"] = {
271,
},
["Provocar"] = {
26281,
},
["Sombradermia"] = {
409,
},
["Sombradermia II"] = {
410,
},
["Sombradermia III"] = {
411,
},
["Calma mental"] = {
453,
8192,
10953,
},
["Wyatt Test"] = {
514,
28601,
28605,
},
["Espíritu feral"] = {
440580,
},
["Desvanecerse"] = {
586,
9578,
9579,
9592,
10941,
10942,
},
["Palabra de las Sombras: dolor"] = {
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
["Control mental"] = {
10911,
10912,
11446,
1213332,
},
["Miedo"] = {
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
["Descarga de las Sombras"] = {
686,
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
29640,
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
},
["Piel de demonio"] = {
687,
20798,
},
["Invocar diablillo"] = {
688,
11939,
23503,
462863,
1320183,
},
["Drenar vida"] = {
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
["Invocar manáfago"] = {
691,
23500,
},
["Terror (TEST)"] = {
692,
},
["Crear piedra de alma"] = {
20022,
20752,
20755,
20756,
20757,
},
["Invocar abisario"] = {
697,
12746,
23501,
},
["Ritual de invocación"] = {
698,
1229506,
1326140,
},
["Dormir"] = {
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
["Maldición de debilidad"] = {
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
["Maldición de temeridad"] = {
704,
7658,
7659,
11717,
16231,
1225841,
},
["Armadura demoníaca"] = {
11733,
11734,
11735,
12956,
13787,
},
["Desterrar"] = {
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
["Invocar súcubo"] = {
712,
8722,
23502,
},
["Invocar íncubo"] = {
713,
},
["Cauce de salud"] = {
11693,
11694,
11695,
16569,
},
["Protección contra las Sombras"] = {
7235,
7241,
7243,
7244,
10957,
10958,
16874,
},
["Terror de agonía"] = {
11711,
11712,
11713,
},
["Maldición de imbecilidad"] = {
1010,
},
["Sacrificio"] = {
7812,
19438,
19440,
19441,
19442,
19443,
22651,
},
["Subyugar demonio"] = {
1098,
11725,
11726,
20882,
1324468,
},
["Nova de las Sombras II"] = {
1112,
},
["Escudo de caos"] = {
1116,
},
["Drenar alma"] = {
1120,
8288,
8289,
11675,
},
["Inferno"] = {
24670,
},
["Transfusión de vida"] = {
11687,
11688,
11689,
31818,
468029,
},
["Maldición de las lenguas"] = {
1302039,
11719,
12889,
13338,
15470,
25195,
402794,
444046,
},
["Visión mental"] = {
10909,
450108,
1221421,
1221422,
},
["Crear piedra de hechizo"] = {
17727,
17728,
},
["Toque de debilidad"] = {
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
["Robo de alma"] = {
2689,
},
["Efecto de robo de alma"] = {
2690,
},
["Quemadura de maná"] = {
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
["Bastón de las Sombras"] = {
27338,
},
["Efecto de bomba mental"] = {
2797,
},
["Peste devoradora"] = {
2944,
19276,
19277,
19278,
19279,
19280,
},
["Sacrificio oscuro"] = {
1277324,
1277325,
1277326,
1277327,
1277328,
},
["Detectar invisibilidad"] = {
11743,
16882,
},
["Maldición de Stalvan"] = {
3105,
},
["Invocar guardia de Eliza"] = {
3107,
},
["Toque de la muerte"] = {
3108,
},
["Presencia de muerte"] = {
3109,
},
["Toque enfermizo"] = {
3234,
},
["Sangre rancia"] = {
3322,
},
["Maldición de Thule"] = {
3237,
},
["Dolor implacable"] = {
1225484,
},
["Nube de peste"] = {
3256,
12001,
15728,
},
["Ira cruel"] = {
3258,
},
["Toque de corvozarpa"] = {
3263,
},
["Bendición de Thule"] = {
3269,
},
["Fatigado"] = {
3271,
},
["Dire Wolf (TEST)"] = {
3362,
},
["Ira de Thule"] = {
3387,
},
["Desgarre de alma"] = {
3405,
},
["Mente de peste"] = {
3429,
1303209,
},
["Peste vagante"] = {
3436,
3439,
8247,
450606,
450607,
450640,
},
["Esclavizar"] = {
3442,
},
["Robar espíritu"] = {
3477,
},
["Lamento de latipesadilla"] = {
3485,
},
["Chirrido ensordecedor"] = {
3589,
},
["Invocar serpiente de Dalaran"] = {
3615,
},
["Flecha negra"] = {
3674,
14296,
20733,
},
["Tormento"] = {
3716,
7809,
7810,
7811,
11774,
11775,
446391,
1231012,
},
["Guarda de la pereza Pasivo"] = {
3825,
},
["Efecto de Guardia de Laze"] = {
3826,
},
["Ira acuciante"] = {
4514,
7750,
},
["Extraer esencia"] = {
4538,
},
["Toque marchito"] = {
4974,
13483,
},
["Huir"] = {
1243419,
1270031,
1282693,
},
["Abisario"] = {
5108,
460201,
},
["Llamada de la tumba"] = {
5137,
12020,
17831,
},
["Drenar maná"] = {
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
["Extracción de la cardortiga"] = {
5219,
},
["Guardián abisario"] = {
5252,
},
["Espada maldita"] = {
5271,
462228,
},
["Aullido de terror"] = {
5484,
17928,
},
["Oscurecer visión"] = {
5514,
},
["Crear piedra de salud"] = {
6201,
23813,
23814,
23815,
28023,
},
["Invocar Corcel vil"] = {
5784,
},
["Maldición de alma en pena"] = {
5884,
16867,
17105,
1306983,
},
["Nostalgia"] = {
6199,
},
["Crear piedra de salud (inferior)"] = {
23520,
23521,
23522,
},
["Resguardo contra las Sombras"] = {
11739,
11740,
},
["Tótem de Sangradientes"] = {
6239,
},
["Pacto de sangre"] = {
6307,
7804,
7805,
11766,
11767,
},
["Rebote"] = {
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
["Seducción"] = {
6358,
},
["Beso calmante"] = {
6360,
7813,
11784,
11785,
},
["Guardianes de Ilkrud"] = {
6487,
},
["Tremor terrenal"] = {
469065,
},
["Golpe decisivo"] = {
455987,
455989,
457191,
457612,
461330,
},
["Chirrido aterrorizador"] = {
6605,
},
["Silencio"] = {
15487,
1224125,
1324427,
},
["Marca de la vergüenza"] = {
6767,
},
["Espiral de la muerte"] = {
6789,
17925,
17926,
28412,
1324459,
},
["Lecho mortal"] = {
6894,
},
["Maldición de espinas"] = {
6909,
6910,
16247,
16248,
1304472,
1304473,
},
["Maldición del Cuerno Sombrío"] = {
6922,
},
["Dolores torácicos"] = {
6945,
447555,
},
["Maldición de los Almaumbría"] = {
6946,
},
["Proc de Maldición de los Almaumbría"] = {
6947,
},
["Parasitar sangre"] = {
6958,
24437,
},
["Habilidad de los Renegados: espadas"] = {
7038,
},
["Habilidad de los Renegados: hachas"] = {
7039,
},
["Habilidad de los Renegados: dagas"] = {
7040,
},
["Habilidad de los Renegados: mazas"] = {
7041,
},
["Habilidad de los Renegados: bastones"] = {
7042,
},
["Habilidad de los Renegados: arcos"] = {
7043,
},
["Habilidad de los Renegados: armas de fuego"] = {
7044,
},
["Habilidad de los Renegados: hachas 2M"] = {
7045,
},
["Habilidad de los Renegados: mazas 2M"] = {
7046,
},
["Habilidad de los Renegados: espadas 2M"] = {
7047,
},
["Habilidad de los Renegados: defensa"] = {
7048,
},
["Habilidad de los Renegados: Fuego"] = {
7049,
},
["Habilidad de los Renegados: Escarcha"] = {
7050,
},
["Habilidad de los Renegados: Sagrado"] = {
7051,
},
["Habilidad de los Renegados: Sombras"] = {
7053,
},
["Habilidad de los Renegados"] = {
7054,
},
["Espíritus encantados"] = {
7057,
},
["Velo de Sombras"] = {
7068,
17820,
22687,
23224,
24674,
28440,
455350,
460755,
},
["Aura enfurecedora"] = {
7069,
},
["Ira salvaje"] = {
7072,
},
["Alaridos del pasado"] = {
7074,
},
["Intimidación"] = {
7093,
},
["Maldición de alivio"] = {
7098,
7099,
15730,
15731,
},
["Contagio de putrefacción"] = {
7102,
7103,
},
["Restauración oscura"] = {
7106,
},
["Invocar huargo Guardialobo"] = {
7107,
},
["Escudo antimagia"] = {
7121,
19645,
24021,
1301635,
},
["Transfusión de sangre"] = {
7122,
},
["Ofrenda de Arugal"] = {
7124,
},
["Voluntad vacilante"] = {
7127,
},
["Puerto de las Sombras"] = {
7136,
7586,
7587,
},
["Pisotón vil"] = {
7139,
},
["Exponer debilidad"] = {
7140,
},
["Ofrenda oscura"] = {
7154,
24804,
1216119,
1218375,
},
["Succión de alma"] = {
7290,
9373,
18371,
1286301,
},
["Drenaje de alma"] = {
7295,
},
["Aterrorizar"] = {
7399,
},
["Ira aullante"] = {
7481,
7483,
7484,
},
["Drenaje asesino"] = {
7485,
7486,
},
["Llamar a huargo lóbrego"] = {
7487,
},
["Llamar a huargo babeante"] = {
7488,
},
["Llamar a un horror lupino"] = {
7489,
},
["Descarga del Vacío"] = {
7588,
21066,
22709,
1327241,
},
["Maldición de Arugal"] = {
7621,
},
["Dominar mente"] = {
7645,
14515,
15859,
20604,
20740,
429687,
429688,
1213356,
},
["Maleficio de Corvozarpa"] = {
7655,
7656,
7657,
},
["Transformación"] = {
7671,
},
["Lamento de muerto"] = {
7713,
},
["Lazos compartidos"] = {
7761,
},
["Latigazo doloroso"] = {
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
["Transformación en víctima"] = {
7821,
},
["Clon"] = {
7952,
14146,
27890,
},
["Pesadilla de Naralex"] = {
7967,
},
["Anular maná"] = {
7994,
},
["Somnolencia del druida"] = {
8040,
},
["Adormilado"] = {
8064,
},
["Explosión mental"] = {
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
["Alarido psíquico"] = {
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
["Ofuscamiento"] = {
8140,
},
["Superinvisibilidad"] = {
1221579,
},
["Quemadura en cadena"] = {
8211,
24684,
441450,
},
["Agrandar"] = {
22710,
},
["¡Corre!"] = {
8225,
},
["Sangre maldita"] = {
8267,
8268,
},
["Temblor mental"] = {
8272,
},
["Maldición de sangre"] = {
8282,
1283087,
12279,
15042,
16098,
24673,
446362,
},
["Eliminación de Maleficio de Corvozarpa"] = {
8320,
},
["Máquina de control"] = {
8345,
},
["Impulso parasitario"] = {
8433,
8434,
},
["Venganza"] = {
435112,
},
["Invocar efecto"] = {
8677,
},
["Drenar esclavo"] = {
8809,
},
["Guarda de Zanzil Pasivo"] = {
8833,
},
["Efecto de guarda de Zanzil"] = {
8834,
},
["Maleficio de debilidad"] = {
9035,
19281,
19282,
19283,
19284,
19285,
25816,
},
["Salva de descarga de las Sombras"] = {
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
},
["Sueño profundo"] = {
9256,
469155,
},
["Aumentar daño de las Sombras 16"] = {
9324,
},
["Aumentar daño de las Sombras 17"] = {
9325,
},
["Aumentar daño de las Sombras 19"] = {
9326,
},
["Aumentar daño de las Sombras 20"] = {
9327,
},
["Aumentar daño de las Sombras 21"] = {
9328,
},
["Antorcha de la falla"] = {
9614,
},
["Caparazón de las Sombras"] = {
9657,
},
["Canalización de taumaturgia"] = {
21029,
},
["Reconstruir ensamblaje"] = {
10260,
},
["Nieve derretida"] = {
10267,
},
["Diezmar"] = {
13459,
},
["Reconstruir"] = {
10345,
13951,
},
["Choque de espíritu"] = {
10794,
},
["Llamas del Caos"] = {
10857,
},
["Llamada de Ilifar"] = {
10865,
},
["Llamada de Vilnelar"] = {
10867,
},
["Mordedura del alma"] = {
11016,
},
["Invocar manáfago Secacorteza"] = {
11017,
},
["Guarda de Zum'rah"] = {
11088,
1294256,
1294258,
},
["Guarda de Zum'rah Pasivo"] = {
11087,
},
["Muerte y descomposición"] = {
11433,
},
["Toque marchitado"] = {
11442,
},
["Armadura ósea"] = {
11445,
16431,
18828,
1220517,
1266680,
},
["Maldición de los Elementos"] = {
440892,
},
["Crear piedra de salud (superior)"] = {
11729,
23816,
23817,
23818,
},
["Crear piedra de salud (sublime)"] = {
11730,
20018,
23819,
23820,
23821,
},
["Salvación de Antu'sul"] = {
11890,
},
["Desaparición depositario"] = {
11893,
},
["Esbirro de Antu'sul"] = {
11894,
},
["Maldición de los Machacamiedo"] = {
11960,
11961,
},
["Socavar"] = {
11963,
1288558,
1290040,
},
["Escudo de las Sombras"] = {
12040,
22417,
450654,
},
["Puf"] = {
12244,
},
["Amplificar daño"] = {
12248,
12738,
},
["Maldición de Tuten'kash"] = {
12255,
},
["Maleficio de Jammal'an"] = {
12479,
12480,
12483,
},
["Flaqueza"] = {
12530,
446364,
1223265,
},
["Látigo de Ira"] = {
12545,
12546,
},
["Invocar a Horda del tesoro"] = {
12554,
},
["Invocar a Horda del tesoro visual"] = {
12564,
},
["Esclarecimiento"] = {
12655,
},
["Consumo de alma"] = {
12667,
},
["Guardianes de Hukku"] = {
12790,
446360,
},
["Escudo de Mordresh"] = {
12843,
},
["Provocar demencia"] = {
12888,
24327,
26079,
474400,
1289434,
},
["Somnolencia profunda"] = {
12890,
},
["Colapso de campo de fuerza"] = {
13235,
},
["Tormenta de miedo Ardentrañas"] = {
13488,
},
["Maldición de los Muertobosque"] = {
13583,
},
["Proc de Dolores convulsivos"] = {
13616,
23771,
},
["Dolores convulsivos"] = {
13619,
},
["Tormenta de las Sombras"] = {
14297,
26546,
26555,
},
["Choque de aura"] = {
14538,
},
["Aumentar daño de las Sombras 23"] = {
14793,
},
["Aumentar daño de las Sombras 24"] = {
14794,
},
["Maldición de agonía"] = {
14868,
14875,
17771,
18266,
18671,
462250,
1233077,
},
["Lanzamiento fallido de descarga de las Sombras"] = {
14871,
},
["Tejido de las Sombras"] = {
15258,
},
["Desmayo"] = {
15269,
},
["Transfusión de espíritu"] = {
15271,
},
["Abrazo vampírico"] = {
15286,
15290,
461966,
1237618,
},
["Tortura mental"] = {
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
["Forma de las Sombras"] = {
15473,
16592,
22917,
426223,
1213334,
},
["Gusanos de cadáver"] = {
16143,
},
["Cinta de las almas"] = {
16243,
22743,
},
["Toque debilitador"] = {
16333,
},
["Fantasmas encantados"] = {
16336,
},
["Invocar gárgolas Ventorroca"] = {
16381,
},
["Sombra penetrante"] = {
16429,
1238321,
1238322,
},
["Transfusión de alma"] = {
16430,
24619,
},
["Martillo del juez"] = {
16451,
},
["Lamento de alma en pena"] = {
16565,
16868,
},
["Mente mácula"] = {
16567,
},
["Chirrido penetrante"] = {
16576,
},
["Choque de Sombras"] = {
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
},
["Susurros oscuros"] = {
16587,
},
["Alivio oscuro"] = {
19775,
364908,
},
["Create Item Visual (DND)"] = {
16633,
},
["Aliviar dragón"] = {
16637,
},
["Smokey"] = {
16714,
16715,
},
["Arremetida drenadora"] = {
16793,
},
["Arrullo de encantamiento"] = {
16798,
},
["Chillido de alma en pena"] = {
16838,
},
["Venganza del ancestro"] = {
16939,
},
["Frenesí sangriento"] = {
445286,
},
["Devorar magia"] = {
19505,
19731,
19734,
19736,
462868,
1302511,
},
["Descomposición"] = {
446393,
446810,
449379,
},
["Barrera de las Sombras"] = {
17151,
1238320,
1238891,
1239100,
},
["Invocar can escarlata"] = {
17164,
},
["Disparo de las Sombras"] = {
17171,
18649,
},
["Maldición de venganza"] = {
17213,
},
["Mejorar Zigurat"] = {
17224,
17236,
17237,
17239,
17240,
17241,
17242,
},
["Poseer"] = {
17244,
19832,
23014,
403501,
403506,
434001,
1293693,
1293694,
},
["Transformación Balnazzar"] = {
17288,
1326154,
},
["El Sueño Negro"] = {
17446,
},
["Aura profana"] = {
17466,
17467,
27987,
27988,
28340,
28341,
},
["Pacto de la Muerte"] = {
17471,
17472,
17698,
},
["Levantar a muerto"] = {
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
["Deflagración de cadáver"] = {
17616,
},
["Invocar lacayo resucitado"] = {
17618,
},
["Lamento de almas"] = {
17631,
28459,
28460,
},
["Proyección de imagen"] = {
17652,
},
["Maldición de Marduk"] = {
17692,
},
["Aura profanadora"] = {
17695,
17697,
},
["Sombras acuciantes"] = {
17715,
17716,
24614,
24615,
},
["Piedra de hechizo superior"] = {
17729,
},
["Piedra de hechizo sublime"] = {
17730,
},
["Sufrimiento"] = {
17735,
17750,
17751,
17752,
},
["Maldición de la rata de la peste"] = {
17738,
},
["Consumir Sombras"] = {
17767,
17850,
17851,
17852,
17853,
17854,
},
["Invocar ilusiones"] = {
17773,
},
["Vulnerabilidad a las sombras"] = {
17794,
},
["Quemadura de las Sombras"] = {
17877,
18867,
18868,
18869,
18870,
18871,
},
["Disminuir costo de maná: Sombras"] = {
17912,
},
["Trance de las Sombras"] = {
17941,
},
["Ruina"] = {
1272973,
},
["Guardia de las Sombras"] = {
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
["Toque drenador"] = {
18152,
462665,
},
["Maldición de agotamiento"] = {
18223,
},
["Succionar vida"] = {
18265,
18879,
18880,
18881,
1242957,
},
["Amplificar maldición"] = {
18288,
},
["Succionar salud"] = {
18653,
18654,
},
["Efecto de Terror de fatalidad"] = {
18662,
},
["Dominación vil"] = {
18708,
},
["Tragarse alma"] = {
18759,
18761,
},
["Sacrificio demoníaco"] = {
18788,
},
["Aguante vil"] = {
18790,
},
["Toque de fuego"] = {
18791,
},
["Energía vil"] = {
18792,
},
["OLDSoul Link Effect"] = {
18814,
},
["Energía oscura"] = {
18948,
},
["Enlace de alma"] = {
19028,
25228,
},
["Bloqueo de hechizo"] = {
19244,
19647,
24259,
},
["Pavor ancestral"] = {
19365,
},
["Desesperación ancestral"] = {
19369,
},
["Histeria ancestral"] = {
19372,
},
["Pánico"] = {
19408,
461125,
},
["Frenesí"] = {
21340,
1327978,
},
["Sangre mácula"] = {
19478,
19655,
19656,
19660,
},
["Efecto de Sangre mácula"] = {
19479,
19652,
19653,
19654,
},
["Paranoia"] = {
19480,
},
["Efecto de Devorar magia"] = {
19658,
19732,
19733,
19735,
},
["Fatalidad inminente"] = {
19702,
460931,
},
["Maldición de Lucifron"] = {
19703,
460932,
465192,
465193,
},
["Maldición de Gehennas"] = {
19716,
461232,
461233,
463269,
463275,
},
["Golpe oscuro"] = {
19777,
22574,
},
["Robar vida"] = {
20004,
},
["Maldición profana"] = {
20006,
},
["Auspicio de Ragnaros"] = {
20620,
},
["Aura vampírica"] = {
20809,
20810,
},
["Maldición de las tribus"] = {
21048,
},
["Capturar alma"] = {
21054,
},
["Marca de Kazzak"] = {
21056,
21058,
},
["Reflejo retorcido"] = {
21064,
},
["Miedo corrupto"] = {
21330,
},
["Desvanecimiento reactivo"] = {
21976,
},
["Terror de brujo"] = {
21898,
},
["Trago de Sombras"] = {
27860,
},
["Haz azul"] = {
22203,
470052,
1253931,
1270602,
},
["Activar rayo azul"] = {
22205,
},
["Manos moradas"] = {
22313,
},
["Maldición de impotencia"] = {
22371,
1235328,
},
["Dolor intenso"] = {
22478,
},
["Llama de las Sombras"] = {
22539,
22682,
22992,
22993,
368942,
426320,
},
["Barrera de Nefarian"] = {
22663,
},
["Destello de las Sombras"] = {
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
["Orden de las Sombras"] = {
22667,
},
["Rugido bramante"] = {
445498,
},
["Espíritu de Runn Tum"] = {
22735,
},
["Invocar guardia apocalíptico"] = {
22865,
},
["Invocar caminante abisal"] = {
22876,
},
["Ojo de Immol'thar"] = {
22899,
22909,
},
["Cambio de cuerpo"] = {
22900,
22901,
},
["Latigazo de sumisión"] = {
23016,
},
["Crystal Prison Dummy DND"] = {
23019,
},
["Aura ritual de campana"] = {
23117,
},
["Bendición de la Marcha Negra"] = {
23120,
},
["Aflicción del linaje: negro"] = {
23154,
},
["Invocar Corcel nefasto"] = {
23161,
},
["Frenesí demoníaco"] = {
1221576,
},
["Desmoralizar"] = {
402811,
},
["Susto espantoso"] = {
23275,
},
["Guadaña de las Sombras"] = {
23278,
},
["Fatalidad demoníaca"] = {
23298,
},
["Copy of Shadow Bolt"] = {
23305,
},
["Sombra de Ebanorroca"] = {
23340,
23394,
},
["Rabia"] = {
23397,
},
["Transformación involuntaria"] = {
23398,
},
["Sanación corrupta"] = {
23401,
23402,
1310993,
},
["Magia salvaje"] = {
23410,
},
["Paralizar"] = {
23414,
},
["Succionar bendición"] = {
23418,
},
["Tótems corruptos"] = {
23424,
23425,
},
["Invocar infernales"] = {
23426,
23427,
},
["Corromper arma"] = {
23436,
},
["Crear fragmento de alma"] = {
23464,
},
["Crear piedra de salud (menor)"] = {
23517,
23518,
23519,
},
["Invocación en roca de encuentro"] = {
23598,
},
["Vacío Abisal"] = {
1237317,
},
["Fuerza de fortuna de las Sombras de Sayge"] = {
23735,
1304782,
},
["Agilidad de fortuna de las Sombras de Sayge"] = {
23736,
1304780,
},
["Aguante de fortuna de las Sombras de Sayge"] = {
23737,
1304778,
},
["Espíritu de fortuna de las Sombras de Sayge"] = {
23738,
1304775,
},
["Maestro demonólogo"] = {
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
["Inteligencia de fortuna de las Sombras de Sayge"] = {
23766,
1304772,
},
["Armadura de fortuna de las Sombras de Sayge"] = {
23767,
1304771,
},
["Daño de fortuna de las Sombras de Sayge"] = {
23768,
1304769,
},
["Resistencia de fortuna de las Sombras de Sayge"] = {
23769,
1304767,
},
["Sed de sangre"] = {
446725,
},
["Extenuación mental"] = {
23958,
28727,
29051,
},
["Ráfaga de espíritu"] = {
24050,
24051,
},
["Invocar espíritu vudú"] = {
24052,
},
["Empollar huevos"] = {
24083,
},
["Lavado de cerebro"] = {
24261,
},
["Invocar Tótem Lavado de cerebro"] = {
24262,
},
["Ilusiones de Jin'do"] = {
24306,
},
["Invocar la sombra de Jin'Do"] = {
24308,
},
["Succión de sangre"] = {
24324,
},
["Sangre corrupta"] = {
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
["Resistencia a las Sombras"] = {
27535,
28769,
1215512,
},
["Resistencia a lo Arcano"] = {
28770,
},
["Cauce de sangre"] = {
24617,
},
["Invocar abisarios locos"] = {
24622,
},
["Invocar a Van'Cleef"] = {
24623,
},
["Invocar a Mutanus el Devorador"] = {
24624,
},
["Invocar a Aku'mai"] = {
24625,
},
["Invocar cañonero Jefe Willey"] = {
24626,
},
["Invocar a jefe de correos Gassol"] = {
24627,
},
["Invocar a Amnennar el Gélido"] = {
24628,
},
["Debilitar"] = {
1240749,
},
["Invocar espíritu sombrío"] = {
24810,
1213998,
1214003,
},
["Sacar espíritu"] = {
24811,
1213996,
1214002,
},
["Remolino de descarga de las Sombras"] = {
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
["Zafiro negro"] = {
24893,
},
["Corrupción de la Tierra"] = {
24910,
},
["Tumba de Escarcha"] = {
367718,
},
["Debilidad a las Sombras"] = {
25183,
},
["Alas de desesperación"] = {
25260,
},
["Despedazamiento mental"] = {
25774,
},
["Corrupción de alma"] = {
25805,
},
["Criatura de pesadilla"] = {
25806,
},
["Chillido de terror"] = {
25815,
},
["Aura de miedo"] = {
25820,
26641,
28313,
28315,
1294620,
},
["Mirada oscura"] = {
26029,
},
["Pisotón de trueno"] = {
455991,
457614,
459290,
},
["Costo reducido de clamacondenas en descarga de las Sombras"] = {
26117,
},
["Bonus de daño por lanzamiento de hechizo de clamatormentas"] = {
26119,
},
["Copy of Piercing Screech"] = {
26378,
},
["Profanar"] = {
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
["Cólera de las Sombras"] = {
27286,
},
["Resistencia a lo Sagrado"] = {
27536,
1215513,
},
["Drenar alma del Barón Osahendido"] = {
27640,
},
["Invocar esbirros de los huesos"] = {
27687,
},
["Escudo óseo"] = {
27688,
},
["Invocar esbirro osario"] = {
27690,
27691,
27692,
27693,
},
["Invocar magos de los huesos"] = {
27695,
},
["Invocar mago osario"] = {
27696,
27697,
27698,
27699,
},
["Fisura de las Sombras"] = {
27810,
},
["Explosión del Vacío"] = {
27812,
},
["Copy of Wandering Plague"] = {
27857,
},
["Golpe de la Plaga"] = {
28265,
},
["Copy of Corruption"] = {
28309,
},
["Aliento de Sargeras"] = {
28342,
28352,
},
["Velo de oscuridad"] = {
28350,
1236265,
1236339,
},
["Invocar fantasmas de Naxxramas"] = {
28389,
},
["Cadenas de Kel'Thuzad"] = {
28408,
28409,
28410,
},
["Aura de agonía"] = {
28413,
},
["Ráfaga de las Sombras"] = {
28447,
},
["Explosión oscura"] = {
28457,
28458,
},
["Drenaje de vida"] = {
28542,
1266011,
},
["Test Curse of Agony"] = {
28608,
},
["Vulnerabilidad elemental"] = {
28772,
},
["Marca"] = {
28836,
},
["Zona de vacío"] = {
28863,
431681,
431688,
431690,
1238785,
1238926,
},
["Consumo"] = {
28865,
1239256,
},
["Tunda exánime"] = {
28873,
},
["Invocar espíritu de Mograine"] = {
28928,
},
["Invocar espíritu de Blaumeux"] = {
28931,
},
["Invocar espíritu de Korth'azz"] = {
28932,
},
["Invocar espíritu de Zeliek"] = {
28934,
},
["Mástil de celebración"] = {
29134,
29160,
},
["Trabazón estigia"] = {
29164,
1219270,
1220520,
},
["Mente corrupta"] = {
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
["Fatalidad inevitable"] = {
29204,
438501,
},
["Maldición del Pesteador"] = {
29213,
},
["Cólera del Pesteador"] = {
29214,
},
["Efecto de canal de Kel'Thuzad"] = {
29422,
},
["Canal de Kel'Thuzad"] = {
29423,
},
["Copy of Fear"] = {
30001,
},
["Peste repugnante"] = {
30079,
30080,
30081,
},
["Diablillo invocado"] = {
30794,
},
["Súcubo invocado"] = {
30795,
},
["Abisario invocado"] = {
30796,
},
["Manáfago invocado"] = {
30797,
},
["Fatalidad"] = {
1221577,
},
["Automiedo"] = {
31365,
},
["Maligno de las Sombras"] = {
34433,
440054,
},
["¡Eres un zombi!"] = {
43869,
},
["Muerte de zombi"] = {
61454,
},
["Íncubo invocado"] = {
366816,
},
["Aliento de obsidiana"] = {
366994,
367000,
367003,
367007,
},
["Missile Test"] = {
367674,
367675,
},
["Zona en llamas"] = {
367717,
},
["Descarga de llama de las sombras"] = {
367708,
367710,
461252,
},
["Descarga de obsidiana"] = {
367870,
367871,
367872,
},
["Cenizas cegadoras"] = {
367873,
},
["Disparo corrupto"] = {
367890,
},
["Espiral corrupta"] = {
368216,
},
["Arma corrupta"] = {
368228,
},
["Marca de las sombras"] = {
368519,
},
["Visiones de locura"] = {
370066,
370067,
},
["Daga ritual"] = {
370877,
},
["Filacteria infalible"] = {
370417,
},
["Piedra de afilar corrupta"] = {
370575,
},
["Esencia de C'Thun"] = {
370767,
},
["[DNT] Essence of C'Thun"] = {
370961,
},
["Sirviente del Caos"] = {
371206,
},
["Cuchilla de las Sombras"] = {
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
["Palabra de las Sombras: muerte"] = {
401955,
401962,
1309595,
1309598,
1309633,
1309635,
1309636,
},
["Parasitar maná"] = {
401984,
401988,
467666,
467667,
},
["Arrastrarse por las Sombras"] = {
401990,
401991,
},
["Negro"] = {
402368,
},
["Toque vampírico"] = {
402668,
402779,
},
["Ojo del Vacío"] = {
402789,
426506,
},
["Maldición de las Sombras"] = {
402791,
},
["Maldición de los elementos"] = {
402792,
1311676,
1311677,
1311680,
},
["Homúnculos"] = {
402799,
402801,
402802,
426502,
426503,
426504,
},
["Degradar"] = {
402818,
},
["Flagelación"] = {
402906,
},
["Descarga de caos"] = {
403629,
},
["Inspiración ejemplar"] = {
407880,
407881,
},
["Adivinación de runas"] = {
409064,
435450,
448995,
461272,
461333,
462504,
462509,
},
["Dolor y sufrimiento"] = {
409076,
},
["Maldición de Brazanegra"] = {
411956,
411973,
411978,
},
["Fragor de sombra"] = {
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
["Golpe de las Sombras"] = {
412072,
412079,
412080,
1231011,
},
["Potenciación del Vacío"] = {
412114,
412248,
412296,
412421,
412443,
413045,
429329,
430587,
},
["Marcha de los múrlocs"] = {
412270,
412272,
412427,
412456,
412466,
},
["Aflicción eterna"] = {
412698,
},
["Interrumpir"] = {
412787,
},
["Golpe infernal"] = {
412790,
},
["Danza de los malvados"] = {
412798,
},
["Abrasamiento mental"] = {
413259,
413260,
},
["Quemar"] = {
1227180,
},
["Pesadilla espeluznante"] = {
447585,
},
["Descubrimiento maldito"] = {
421322,
},
["Indiscriminate Outburst"] = {
423253,
},
["Plaga del Vacío"] = {
425204,
},
["Orbes de Sombra"] = {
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
["Cadenas sombrías"] = {
425239,
425265,
426494,
426495,
},
["Comesueños"] = {
425462,
},
["Gracia demoníaca"] = {
425463,
430025,
},
["Asustado"] = {
425891,
1249834,
},
["Invocación"] = {
426241,
426246,
426247,
426331,
454197,
454427,
},
["Grimorio de sinergia"] = {
426303,
},
["Disipar fantasma"] = {
426429,
},
["Sueños manifestados"] = {
426487,
426489,
},
["Solo dolor"] = {
426764,
},
["Maldición de vulnerabilidad"] = {
427143,
},
["Pandemia"] = {
427712,
},
["Explosión de humo"] = {
427713,
},
["Aflicción inestable"] = {
427717,
427719,
1219436,
1242971,
1242972,
},
["Invocar guardia vil"] = {
427733,
427748,
},
["Guardia vil invocado"] = {
427735,
},
["Angustia"] = {
427742,
},
["Charco purificador"] = {
427751,
},
["Oscuridad aplastante"] = {
427774,
},
["Emanación de las Sombras"] = {
428482,
},
["Inestabilidad elemental"] = {
429390,
},
["Charco corrosivo"] = {
428733,
},
["Colmillo del Vacío"] = {
429353,
},
["Charco de sombra"] = {
429391,
429394,
},
["Rama de las sombras"] = {
429407,
},
["Púa mental"] = {
431655,
},
["Desesperación"] = {
431670,
},
["Sacrificio ritual"] = {
432106,
},
["Canalizar"] = {
432330,
432439,
438262,
},
["Sacrificio de sangre"] = {
1294645,
},
["Reflejo exacto"] = {
433918,
},
["Ritual de sacrificio sombrío"] = {
434869,
469010,
},
["Desguarnecer"] = {
435467,
442206,
},
["Sacrificio sanguíneo"] = {
436343,
},
["Nova de sangre"] = {
436346,
444050,
},
["Sacrificio de Santuario sanguino"] = {
436372,
},
["Sacrificio de tormenta de sangre"] = {
436380,
},
["Ofrenda de luz sanguínea"] = {
436382,
},
["Tormenta de sangre"] = {
436413,
},
["Lazo sangriento"] = {
436471,
},
["Impacto infernal"] = {
436479,
},
["Protocolo de defensa: Adiós"] = {
436534,
},
["Cosecha de almas"] = {
1242853,
},
["Portal de invocación"] = {
437311,
},
["Pesadilla lúcida"] = {
437398,
},
["Enjambre de carroña"] = {
437475,
437479,
1231836,
1231838,
1234722,
1234809,
},
["Terror estridente"] = {
437532,
1231885,
},
["Abusar de los débiles"] = {
437648,
1231645,
},
["Oscuridad sofocadora"] = {
437739,
1231777,
},
["Latigazo mortal"] = {
437847,
},
["Debilidad agonizante"] = {
437868,
},
["Sermón de las Sombras: dolor"] = {
437927,
},
["Armadura infernal"] = {
440882,
},
["Marca del caos"] = {
461615,
},
["Sangre burbujeante"] = {
443940,
443953,
},
["Cadenas espirituales"] = {
443964,
443975,
},
["Aullido aterrador"] = {
443990,
1282071,
},
["Demencia"] = {
444039,
},
["Drenar sangre"] = {
444132,
},
["Esqueleto"] = {
444165,
},
["Incitar locura"] = {
445080,
},
["Locura ardiente"] = {
445081,
},
["Pesadilla recurrente"] = {
445867,
},
["Ojo de Ysera"] = {
445870,
},
["Penumbra"] = {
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
["Tonel inestable"] = {
445940,
},
["Alimentarse de tu miedo"] = {
446090,
},
["Aura de terror paralizante"] = {
446091,
},
["La pesadilla"] = {
446093,
},
["Ceremonia de sangre atal'ai"] = {
449414,
449420,
},
["Alma desatada"] = {
446287,
},
["Marchitamiento penoso"] = {
446292,
},
["Teleproyectil"] = {
446295,
},
["Despertar muerto"] = {
446296,
447588,
447890,
448779,
},
["Caos familiar"] = {
446299,
},
["Conceptualizar escapes oníricos"] = {
446301,
},
["Ecos de locura"] = {
446528,
},
["Ecos de demencia"] = {
446541,
},
["Ecos de los depravados"] = {
446572,
},
["Disparo apestado"] = {
446573,
},
["Ecos de pavor"] = {
446577,
},
["Cosechasueños"] = {
448642,
448653,
},
["Ecos de miedo"] = {
446597,
},
["Ecos de los Malditos"] = {
446618,
},
["Ecos de los corrompidos"] = {
446630,
},
["Llamado de la arena"] = {
446722,
},
["Visual Effect (DNT)"] = {
447947,
},
["Triple descarga"] = {
448574,
},
["Maldición del Apocalipsis"] = {
449432,
},
["Malevolencia"] = {
449920,
},
["Machaque creciente"] = {
455994,
457613,
461352,
},
["Toque de dolor"] = {
457573,
},
["Medianoche infinita"] = {
458590,
458872,
458877,
458878,
466169,
466255,
1235190,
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
["Ritual de gran sacrificio sombrío"] = {
459837,
459845,
},
["Protección de Kel'thuzad"] = {
460362,
},
["Nova abisal"] = {
460401,
},
["Aura abismal"] = {
460402,
},
["Baliza de la falla"] = {
462498,
},
["Humo"] = {
467801,
},
["Usar el espíritu"] = {
467632,
},
["¡Basta!"] = {
467748,
},
["¡Ve!"] = {
467766,
},
["Asalto del Vacío"] = {
467839,
467840,
467841,
},
["Esencia de alma"] = {
468062,
},
["Golpe sañoso"] = {
468076,
},
["Destrucción demoníaca"] = {
468543,
},
["Guadaña del caos"] = {
469220,
1219101,
},
["Caminata del Vacío"] = {
469224,
},
["Seducción de las sombras"] = {
469225,
},
["Manafagocitado"] = {
469227,
469228,
},
["Cacería del caos"] = {
469229,
},
["Égida demoníaca"] = {
470279,
},
["Corte umbrío"] = {
470280,
1222570,
},
["Sombra saltarina"] = {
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
["Daño de fortuna de las Sombras"] = {
473450,
},
["Caldero de aguardiente"] = {
1217520,
1217545,
},
["Sombra"] = {
474565,
1293816,
},
["Maldición de desesperación"] = {
1213256,
1214956,
},
["Maldición de descomposición"] = {
1220926,
},
["Oscuridad agobiante"] = {
1221278,
},
["[DNT] Blinding Admiration"] = {
1215743,
1217289,
},
["Admiración cegadora"] = {
1215744,
1215745,
},
["Warlock Pet Healup [DNT]"] = {
1217350,
},
["Saturación vil"] = {
1217424,
},
["La muerte roja"] = {
1217694,
},
["Quietud"] = {
1218091,
},
["Oscuridad viva"] = {
1218366,
1236340,
},
["Estallido sombrío"] = {
1219024,
},
["Peste de sangre"] = {
1219121,
},
["Fiebre de Escarcha"] = {
1219124,
},
["Marca de sangre"] = {
1219153,
1219161,
},
["Desesperación aplastante"] = {
1219243,
},
["Oscuridad asfixiante"] = {
1219397,
},
["Llama de las sombras"] = {
1219429,
1228049,
},
["Espíritus atrapantes"] = {
1219741,
1219744,
1219814,
1224315,
},
["Jinetes oscuros impetuosos"] = {
1220715,
1220900,
1223264,
1223266,
},
["Asegurar espíritu incorpóreo"] = {
1220908,
},
["Ilusión de tormento"] = {
1220912,
1220913,
1220928,
1220929,
1221134,
1221136,
1221427,
1227268,
},
["Aliento necrótico"] = {
1220920,
1220922,
1220924,
},
["Pavor sobrecogedor"] = {
1220921,
},
["Carga etérea"] = {
1220938,
},
["Respiro"] = {
1221076,
},
["Historia aterradora"] = {
1221571,
},
["Marca del maestro"] = {
1221578,
},
["Ritos funerarios"] = {
1223048,
},
["[DNT] Torment's Rage"] = {
1224324,
},
["Energías demoníacas"] = {
1243028,
},
["Terror de caos"] = {
1243339,
1324473,
},
["Aura necrótica"] = {
1225419,
},
["Este muerto está muy vivo"] = {
1262243,
1262307,
1262309,
1262310,
1262312,
1262315,
1262316,
1262317,
},
["Ahorro de componentes"] = {
1262636,
1262638,
1262643,
1262647,
1262650,
1262654,
1262662,
},
["Lucro sucio"] = {
1227207,
},
["Salva de carroña"] = {
1227421,
},
["Lock On"] = {
1228000,
},
["Lock On 2"] = {
1228001,
},
["Alcance divino"] = {
1228008,
},
["Sombra de muerte"] = {
1228237,
},
["Apagar"] = {
1230206,
},
["Aferrarse con todo"] = {
1230579,
1230647,
},
["Llama sanguínea"] = {
1230716,
1230809,
},
["Gases viles"] = {
1230992,
},
["Reprimenda tortuosa"] = {
1231010,
},
["Hoja grabapenumbras"] = {
1231027,
1235705,
1235708,
},
["Secretos al descubierto"] = {
1231095,
1231273,
},
["Legislar"] = {
1231399,
},
["Maldición de humillación"] = {
1231509,
},
["Enfermedad fétida"] = {
1231580,
},
["Bajíos ahogantes"] = {
1231592,
},
["Señuelo de los bajíos"] = {
1231594,
},
["Despertar de las cenizas"] = {
1231654,
},
["Óbito"] = {
1231651,
},
["Calamidad"] = {
1232291,
},
["Maderas viles"] = {
1240692,
},
["Llamas viles"] = {
1240710,
},
["Interrumpido"] = {
1241057,
},
["Salva de descarga de las sombras"] = {
1242440,
1280356,
1327251,
},
["Pacto de la muerte"] = {
1242446,
},
["Maldición de cosecha"] = {
1242913,
},
["Descarga de las sombras de diabolus"] = {
1243064,
},
["Descarga diabólica de las sombras"] = {
1243067,
},
["Descarga de las sombras de la cárcel"] = {
1243068,
},
["Descarga de las sombras encarceladora"] = {
1243070,
},
["Descarga de las sombras del carcelero"] = {
1243071,
},
["Descarga de cárcel de las sombras"] = {
1243072,
},
["Descarga del diablo de las sombras"] = {
1243073,
1243084,
},
["Descarga de las sombras carcelaria"] = {
1243074,
},
["Descarga de las sombras encarceladas"] = {
1243076,
},
["Descarga de las sombras del diablo"] = {
1243077,
},
["Descarga de las sombras diablesca"] = {
1243079,
},
["Descarga de diablura de las sombras"] = {
1243080,
},
["Descarga de las sombras diabólica"] = {
1243081,
},
["Descarga de las sombras de encarcelamiento"] = {
1243082,
},
["Descarga de las sombras carcelera"] = {
1243083,
},
["Descarga de las sombras endiablada"] = {
1243088,
},
["Descarga de las sombras de cárcel diabólica"] = {
1243089,
},
["Descarga de las sombras demoníaca"] = {
1243090,
},
["Alteración diabólica"] = {
1243229,
},
["Preocupado"] = {
1243461,
},
["Maldición de santidad"] = {
1244967,
},
["Detonación de pesadilla"] = {
1246362,
1246364,
1246365,
1246367,
},
["Descarga de las sombras"] = {
1248147,
1283362,
1293421,
1302768,
1303228,
1289322,
},
["FX Test Aura"] = {
1248633,
},
["Desorientación de invocación"] = {
1249755,
},
["Portal de la Falla"] = {
1249845,
1308461,
},
["Agarre abisal"] = {
1249950,
1250419,
},
["¡Salir volando!"] = {
1257055,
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
["Estudio de piedra erguida"] = {
1258447,
},
["Nigromancia"] = {
1302109,
},
["Abrir portal"] = {
1259412,
},
["Toque de la tumba"] = {
1260198,
},
["Mod Pet Spell Power Test"] = {
1260248,
},
["Escupitajo putrefacto"] = {
1263738,
},
["Marcado"] = {
1263807,
},
["Detección"] = {
1263808,
},
["Peso de la guerra"] = {
1263998,
1263999,
},
["Cuadricóptero"] = {
1264001,
},
["Aparición"] = {
1264530,
1266050,
1269135,
},
["Estallido de ánima"] = {
1264600,
},
["Animación arcana"] = {
1268813,
},
["Descarga de velo"] = {
1269404,
},
["Chillido"] = {
1269546,
},
["Atormentar"] = {
1269554,
1269872,
},
["Destripar almas"] = {
1269555,
1286298,
1286299,
},
["Alma fracturada"] = {
1269557,
},
["Dolencia"] = {
1270427,
},
["Vínculo esencial"] = {
1270498,
},
["Límite de frenado"] = {
1270593,
},
["Fuego umbrío"] = {
1270651,
},
["Descomposición umbría"] = {
1271007,
},
["Expulsión umbría"] = {
1271008,
},
["Descarga umbría"] = {
1271047,
},
["Marca umbría"] = {
1271352,
1294874,
},
["Colapso umbrío"] = {
1271567,
1294914,
1294915,
1294929,
},
["Niebla inquietante"] = {
1271816,
},
["Convergencia de líneas ley"] = {
1271952,
},
["Convergencia elemental"] = {
1271953,
},
["Potenciación crepuscular"] = {
1286699,
1322318,
},
["Desgarro espectral"] = {
1288462,
},
["[DNT] Shadow Bolt Visual"] = {
1288793,
},
["Corriente de sombras"] = {
1289431,
1289433,
},
["Mente atormentada"] = {
1289435,
},
["Podredumbre floreciente"] = {
1289531,
1289532,
},
["Maldición de Yunquemar"] = {
1292602,
},
["Ojo de múrloc maldito"] = {
1292675,
},
["Fetiche macabro"] = {
1293308,
},
["Marca demoníaca"] = {
1293696,
1293697,
},
["Trotaniebla"] = {
1293928,
},
["Singularidad"] = {
1293989,
1293991,
},
["Latigazo de sombra"] = {
1294431,
},
["Último aliento de Theka"] = {
1294626,
},
["Infusión umbría"] = {
1294692,
},
["Pozo de gravedad"] = {
1294928,
},
["Desubicación de trasplano"] = {
1296330,
},
["Zephras Cosmetic Vortex"] = {
1296344,
},
["Drenaje necrópilo"] = {
1299735,
},
["Oleada de hueso de muerto"] = {
1299746,
},
["Esencia encadenada"] = {
1300241,
},
["Umbraluna"] = {
1300437,
},
["Pavor incapacitante"] = {
1300784,
},
["Conjurar enjambre"] = {
1302760,
},
["Maldición del crepúsculo"] = {
1305819,
},
["Baluarte de estaciones perdidas"] = {
1306678,
1306679,
},
["Desgarro de alma"] = {
1307288,
},
["Colmillo izquierdo de Umbrinoth"] = {
1309321,
},
["Colmillo derecho de Umbrinoth"] = {
1309323,
},
["Chillido ensordecedor"] = {
1309823,
},
["Latigazo del jinete oscuro"] = {
1315077,
1330858,
},
["Daño con el tiempo pasivo"] = {
1315859,
},
["Arruinar"] = {
1316697,
},
["Emblema dracónico imbuido"] = {
1318930,
},
["Mod de probabilidad de golpe con hechizos de criatura"] = {
1319206,
},
["Celeridad de criaturas modificada"] = {
1319446,
},
["Choque de sombras"] = {
1320509,
},
["Alivio podrido"] = {
1321586,
},
["Trituracuerpos"] = {
1322305,
},
["Inspiración oscura"] = {
1326168,
},
["Cadenas de Hogger"] = {
1326548,
1326550,
},
["Convertir"] = {
1280259,
},
["Infusión sombría"] = {
1280262,
1280265,
},
["Disparo de las sombras"] = {
1283365,
},
["Caparazón de las sombras"] = {
1283366,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
