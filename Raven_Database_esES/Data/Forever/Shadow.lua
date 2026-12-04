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
["Inutilizar"] = {
11443,
12552,
20812,
29212,
},
["Piedra de hechizos"] = {
128,
},
["Detectar invisibilidad"] = {
11743,
16882,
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
["Llamada del vacío"] = {
271,
},
["Irritar"] = {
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
["Desvanecer"] = {
586,
9578,
9579,
9592,
10941,
10942,
},
["Palabra de las Sombras: Dolor"] = {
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
1248147,
1293421,
1302768,
1303228,
1289322,
},
["Piel de demonio"] = {
687,
20798,
},
["Invocar a diablillo"] = {
688,
11939,
23503,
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
["Invocar a manáfago"] = {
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
["Invocar a abisario"] = {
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
["Maldición de Temeridad"] = {
704,
7658,
7659,
11717,
16231,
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
["Invocar a súcubo"] = {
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
["Protección de las Sombras"] = {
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
["Escudo del caos"] = {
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
["Sueño profundo"] = {
9256,
469155,
},
["Transfusión de vida"] = {
11687,
11688,
11689,
31818,
468029,
},
["Maldición de la lengua"] = {
11719,
12889,
13338,
15470,
25195,
},
["Visión mental"] = {
10909,
450108,
1221421,
1221422,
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
["Quemar maná"] = {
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
["Maldición de Stalvan"] = {
3105,
},
["Invocar a guardia de Eliza"] = {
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
["Maldición de espinas"] = {
3237,
6909,
6910,
16247,
16248,
1304472,
1304473,
},
["Nube de la Peste"] = {
3256,
12001,
15728,
},
["Cólera salvaje"] = {
3258,
},
["Toque de corvozarpa"] = {
3263,
},
["Bendición de Thula"] = {
3269,
},
["Fatigado"] = {
3271,
},
["Dire Wolf (TEST)"] = {
3362,
},
["Cólera de Thule"] = {
3387,
},
["Desgarre de alma"] = {
3405,
},
["Mente de la Peste"] = {
3429,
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
["Invocar a serpiente de Dalaran"] = {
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
["Guardia de Laze Pasivo"] = {
3825,
},
["Guardia de Laze efecto"] = {
3826,
},
["Consumir furia"] = {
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
11729,
11730,
23813,
23814,
23815,
28023,
},
["Invocar a corcel nefasto"] = {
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
["Custodia de las Sombras"] = {
11739,
11740,
},
["Tótum de Sangradientes"] = {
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
["Chirrido terrorífico"] = {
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
["Espiral mortal"] = {
6789,
17925,
17926,
28412,
},
["Lecho mortal"] = {
6894,
},
["Maldición del Cuerno Sombrío"] = {
6922,
},
["Dolores torácicos"] = {
6945,
447555,
},
["Prec de Maldición del Corazón Agrio"] = {
6946,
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
["Habilidad de los Renegados: Bastones"] = {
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
28350,
28440,
455350,
460755,
1236265,
1236339,
},
["Aura iracunda"] = {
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
["Maldición de remiendos"] = {
7098,
7099,
15730,
15731,
},
["Contagio de putrefacción"] = {
7102,
7103,
},
["Recuperación oscura"] = {
7106,
},
["Invocar a lupo Guardialobo"] = {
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
["Regalo de Arugal"] = {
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
["Oferta oscura"] = {
7154,
24804,
1216119,
},
["Protección contra las Sombras"] = {
7235,
7241,
7243,
7244,
},
["Sifón de alma"] = {
7290,
9373,
18371,
},
["Denaje de alma"] = {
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
["Llamar a lupo lóbrego"] = {
7487,
},
["Llamar a lupo esclavizante"] = {
7488,
},
["Llamar a un horror lupino"] = {
7489,
},
["Descarga abisal"] = {
7588,
21066,
22709,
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
["Maleficio de Jammal'an"] = {
7655,
7656,
7657,
12479,
12480,
12483,
},
["Transformación"] = {
7671,
},
["Lamento de muerto"] = {
7713,
},
["Vínculos compartidos"] = {
7761,
},
["Látigo doloroso"] = {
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
["Maná de anulación"] = {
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
["Fuego en cadena"] = {
8211,
24684,
},
["Ensanchar"] = {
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
["Eliminación de maleficio de Jammal'an"] = {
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
["Denar exclavo"] = {
8809,
},
["Guardia de Zanzil Pasivo"] = {
8833,
},
["Efecto de guardia de Zanzil"] = {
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
1242440,
1280356,
1327251,
},
["Aumentar daño por Sombras 16"] = {
9324,
},
["Aumentar daño por Sombras 17"] = {
9325,
},
["Aumentar daño por Sombras 19"] = {
9326,
},
["Aumentar daño por Sombras 20"] = {
9327,
},
["Aumentar daño por Sombras 21"] = {
9328,
},
["Antorcha de la falla"] = {
9614,
462498,
},
["Escudo de las Sombras"] = {
9657,
12040,
22417,
450654,
},
["Canización de taumaturgia"] = {
21029,
},
["Reconstruir"] = {
10260,
10345,
13951,
},
["Nieve derretida"] = {
10267,
},
["Diezmar"] = {
13459,
},
["Reacción de espíritu"] = {
10794,
},
["Llamas del Caos"] = {
10857,
},
["Llamada de Ilifar"] = {
10865,
},
["Llamada de Felcular"] = {
10867,
},
["Mordisco del alma"] = {
11016,
},
["Invocar a manáfago Secacorteza"] = {
11017,
},
["Guardia de Zum'rah"] = {
11088,
1294256,
1294258,
},
["Guardia de Zum'rah Pasivo"] = {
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
402792,
440892,
1311676,
1311677,
1311680,
},
["Crear piedra de salud (sublime)"] = {
20018,
23819,
23820,
23821,
},
["Extinguir"] = {
1230206,
},
["Salvación de Antu'sul"] = {
11890,
},
["Desparición guarda"] = {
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
["Endeblez"] = {
12530,
},
["Vilazote"] = {
12545,
12546,
},
["Invocar a Horda del tesoro"] = {
12554,
},
["Invocar a Horda del tesoro visual"] = {
12564,
},
["Ilustración"] = {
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
["Provocar locura"] = {
12888,
24327,
26079,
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
["Prec de Dolores convulsivos"] = {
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
["Aumentar daño por Sombras 23"] = {
14793,
},
["Aumentar daño por Sombras 24"] = {
14794,
},
["Maldición de Agonía"] = {
14868,
14875,
17771,
18266,
18671,
},
["Lanzamiento fallado de descarga de las Sombras"] = {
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
["Unirse a vampírica"] = {
15286,
15290,
},
["Despelleje mental"] = {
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
["Invocar a gárgolas Ventorroca"] = {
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
["Llanto de alma en pena"] = {
16565,
16868,
},
["Mente mácula"] = {
16567,
},
["Alarido penetrante"] = {
16576,
},
["Reacción a las Sombras"] = {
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
},
["Susurros oscuros"] = {
16587,
},
["Remiendo oscuro"] = {
19775,
364908,
},
["Create Item Visual (DND)"] = {
16633,
},
["Sanar dragón"] = {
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
["Grito de alma en pena"] = {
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
["Barrera de de las Sombras"] = {
17151,
},
["Invocar a can Escarlata"] = {
17164,
},
["Disparo de las Sombras"] = {
17171,
1283365,
18649,
},
["Maldición de venganza"] = {
17213,
},
["Zigguraut mejorado"] = {
17224,
17236,
17237,
17239,
17240,
17241,
17242,
},
["Posesión"] = {
17244,
19832,
23014,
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
["Levantar a los muertos"] = {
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
["Invocar a lacayo resucitado"] = {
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
["Consumiendo Sombras"] = {
17715,
17716,
24614,
24615,
},
["Crear piedra de hechizo"] = {
17727,
17728,
},
["Piedra de hechizos superior"] = {
17729,
},
["Piedra de hechizos sublime"] = {
17730,
},
["Sufrimiento"] = {
17735,
17750,
17751,
17752,
},
["Maldición de la rata de la Peste"] = {
17738,
},
["Consumir sombras"] = {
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
["Vulnerabilidad de las Sombras"] = {
17794,
},
["Succión de alma"] = {
1286301,
},
["Quemadura de las Sombras"] = {
17877,
18867,
18868,
18869,
18870,
18871,
},
["Reducir coste de maná: Sombras"] = {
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
["Abosorver salud"] = {
18653,
18654,
},
["Efecto de Terror de fatalidad"] = {
18662,
},
["Dominio de lo maldito"] = {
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
["Vínculo de alma"] = {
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
["Efecto de sangre mácula"] = {
19479,
19652,
19653,
19654,
},
["Paranoia"] = {
19480,
},
["Devorar efecto mágico"] = {
19658,
19732,
19733,
19735,
},
["Condena inminente"] = {
19702,
},
["Maldición de Lucifrón"] = {
19703,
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
["Llamas envolventes"] = {
27860,
},
["Calor intenso"] = {
22478,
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
["Refracción retorcida"] = {
21064,
},
["Miedo corrupto"] = {
21330,
},
["Desaparición reactiva"] = {
21976,
},
["Terror de brujo"] = {
21898,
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
["Llama de las Sombras"] = {
22539,
22682,
22992,
22993,
368942,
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
["Espíritu de Runn Tum"] = {
22735,
},
["Invocar a guardia apocalíptico"] = {
22865,
},
["Invocar a infracaminante"] = {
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
["Azote de sumisión"] = {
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
["Aflicción del enjambre: negro"] = {
23154,
},
["Invocar a corcel de la muerte"] = {
23161,
},
["Desmoralizar"] = {
402811,
},
["Susto atroz"] = {
23275,
},
["Guadaña de las Sombras"] = {
23278,
},
["Apocalipsis demoníaco"] = {
23298,
},
["Copia de Descarga de las Sombras"] = {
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
["Curación corrupta"] = {
23401,
23402,
},
["Magia salvaje"] = {
23410,
},
["Paralizar"] = {
23414,
},
["Absorver bendición"] = {
23418,
},
["Tótems corruptos"] = {
23424,
23425,
},
["Invocar a infernos"] = {
23426,
23427,
},
["Arma corrupta"] = {
23436,
368228,
},
["Crear fragmento de alma"] = {
23464,
},
["Crear piedra de salud (menor)"] = {
23517,
23518,
23519,
},
["Crear piedra de salud (inferior)"] = {
23520,
23521,
23522,
},
["Invocación de rocas de encuentro"] = {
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
["Maestro demonogista"] = {
23759,
23760,
23761,
23762,
23784,
23785,
23830,
23831,
23832,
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
["Crear piedra de salud (superior)"] = {
23816,
23817,
23818,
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
["Invocar espíritu de vudú"] = {
24052,
},
["Empollar huevos"] = {
24083,
},
["Lavado de cerebro"] = {
24261,
},
["Invocar tótem de lavado mental"] = {
24262,
},
["Ilusiones de Jin'do"] = {
24306,
},
["Invocar a la somrbra de Jin'Do"] = {
24308,
},
["Sifón de sangre"] = {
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
["Resistencia Arcana"] = {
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
["Invocar a maestro de cañones Willey"] = {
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
["Invocar a espíritu de la sombra"] = {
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
["Safiro negro"] = {
24893,
},
["Corrupción de la Tierra"] = {
24910,
},
["Tumba escarchada"] = {
367718,
},
["Debilidad a las Sombras"] = {
25183,
},
["Alas de desesperación"] = {
25260,
},
["Despedazado mental"] = {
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
["Coste reducido de clamacondenas en descarga de las Sombras"] = {
26117,
},
["Bonus de daño por lanzamiento de hechizo de clamatormentas"] = {
26119,
},
["Copia de Alarido penetrante"] = {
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
["Resistencia Sagrada"] = {
27536,
1215513,
},
["Drenar alma del Barón Osahendido"] = {
27640,
},
["Invocar a esbirros de los huesos"] = {
27687,
},
["Escudo óseo"] = {
27688,
},
["Invocar a esbirro de los huesos"] = {
27690,
27691,
27692,
27693,
},
["Invocar a magos de los huesos"] = {
27695,
},
["Invocar a mago de los huesos"] = {
27696,
27697,
27698,
27699,
},
["Fisura de las Sombras"] = {
27810,
},
["Explosión abisal"] = {
27812,
},
["Copia de Peste vagante"] = {
27857,
},
["Golpe de la Plaga"] = {
28265,
},
["Copia de Corrupción"] = {
28309,
},
["Respiración de Sargeras"] = {
28342,
28352,
},
["Invocar a fantasmas de Naxxramas"] = {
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
["Zona abisal"] = {
28863,
},
["Consumo"] = {
28865,
1239256,
},
["Tunda exánime"] = {
28873,
},
["Invocar a espíritu de Mograine"] = {
28928,
},
["Invocar a espíritu de Blaumeux"] = {
28931,
},
["Invocar a espíritu de Korth'azz"] = {
28932,
},
["Invocar a espíritu de Zeliek"] = {
28934,
},
["Efecto de canal de Kel'Thuzad"] = {
29422,
},
["Mástil de celebración"] = {
29134,
29160,
},
["Garra stigia"] = {
29164,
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
["Condena inevitable"] = {
29204,
},
["Maldición del pesteador"] = {
29213,
},
["Cólera del pesteador"] = {
29214,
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
["Choque de Sombras"] = {
30138,
1320509,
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
["Automiedo"] = {
31365,
},
["Maligno de las Sombras"] = {
34433,
440054,
},
["¡Te has transformado en zombi!"] = {
43869,
},
["Zombi muere"] = {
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
["Prueba de misil"] = {
367674,
367675,
},
["Zona en llamas"] = {
367717,
},
["Descarga de Pirosombra"] = {
367708,
367710,
},
["Descarga de obsidiana"] = {
367870,
367871,
367872,
},
["Ceniza cegadora"] = {
367873,
},
["Disparo corrupto"] = {
367890,
},
["Espiral corrupta"] = {
368216,
},
["Marca de sombra"] = {
368519,
},
["Visiones de locura"] = {
370066,
370067,
},
["Daga ritual"] = {
370877,
},
["Filacteria de seguridad"] = {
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
["Siervo del caos"] = {
371206,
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
["Maldición de las lenguas"] = {
402794,
1302039,
444046,
},
["Homúnculos"] = {
402799,
402801,
402802,
426502,
426503,
426504,
},
["Entorpecer"] = {
402808,
1238366,
1239241,
1250426,
},
["Degradar"] = {
402818,
},
["Flagelación"] = {
402906,
},
["Poseer"] = {
403501,
403506,
434001,
1269554,
1269872,
1293693,
1293694,
},
["Descarga de caos"] = {
403629,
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
["Inspiración ejemplar"] = {
407880,
407881,
},
["Escudriñar runas"] = {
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
["Fragor de las Sombras"] = {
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
["Tortura mental"] = {
412526,
474204,
474268,
1215740,
},
["Aflicción eterna"] = {
412698,
},
["Perturbar"] = {
412787,
},
["Golpe infernal"] = {
412790,
},
["Danza de los malditos"] = {
412798,
},
["Abrasamiento mental"] = {
413259,
413260,
},
["Pesadilla espeluznante"] = {
447585,
},
["Descubrimiento maldito"] = {
421322,
},
["Estallido indiscriminado"] = {
423253,
},
["Plaga del Vacío"] = {
425204,
},
["Orbes de sombra"] = {
425234,
460750,
},
["Visual 2 de Orbes de sombra"] = {
425236,
460751,
},
["Visual 3 de Orbes de sombra"] = {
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
["Pirosombra"] = {
426320,
1219429,
1228049,
},
["Disipar fantasma"] = {
426429,
},
["Sueños manifiestos"] = {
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
["Invocar a guardia vil"] = {
427733,
427748,
},
["Guardia vil invocado"] = {
427735,
},
["Maestro demonólogo"] = {
427739,
},
["Angustia"] = {
427742,
},
["Poza de purificación"] = {
427751,
},
["Oscuridad aplastante"] = {
427774,
},
["Filtración sombría"] = {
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
["Charco de las Sombras"] = {
429391,
429394,
},
["Rama de sombras"] = {
429407,
},
["Púa mental"] = {
431655,
},
["Desesperación"] = {
431670,
},
["Zona de vacío"] = {
431681,
431688,
431690,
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
["Desmantelar"] = {
435467,
442206,
},
["Sacrificio vinculasangre"] = {
436343,
},
["Nova de sangre"] = {
436346,
444050,
},
["Sacrificio de santuario sanguino"] = {
436372,
},
["Sacrificio de tormenta de sangre"] = {
436380,
},
["Ofrenda de luz de sangre"] = {
436382,
},
["Tormenta de sangre"] = {
436413,
},
["Azotasangre"] = {
436471,
},
["Impacto infernal"] = {
436479,
},
["Protocolo de defensa: adiós"] = {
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
["Enjambre carroñero"] = {
437475,
437479,
1231836,
1231838,
1234722,
1234809,
},
["Miedo estridente"] = {
437532,
1231885,
},
["Abusar de los débiles"] = {
437648,
1231645,
},
["Oscuridad dominante"] = {
437739,
1231777,
},
["Latigazo letal"] = {
437847,
},
["Debilidad agonizante"] = {
437868,
},
["Sermón de las Sombras: dolor"] = {
437927,
},
["Fatalidad inevitable"] = {
438501,
},
["Armadura infernal"] = {
440882,
},
["Marca de caos"] = {
461615,
},
["Quemadura en cadena"] = {
441450,
},
["Sangre burbujeante"] = {
443940,
443953,
},
["Cadenas del Espíritu"] = {
443964,
443975,
},
["Aullido espeluznante"] = {
443990,
1282071,
},
["Demencia"] = {
444039,
},
["Drenar sangre"] = {
444132,
},
["Esquelético"] = {
444165,
},
["Incitar a la locura"] = {
445080,
},
["Locura ardiente"] = {
445081,
},
["Rugido bramante"] = {
445498,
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
["Festín de tu miedo"] = {
446090,
},
["Aura de terror paralizante"] = {
446091,
},
["La Pesadilla"] = {
446093,
},
["Ceremonia de sangre Atal'ai"] = {
449414,
449420,
},
["Alma desatada"] = {
446287,
},
["Marchitamiento triste"] = {
446292,
},
["Misil de traslación"] = {
446295,
},
["Despertar sin vida"] = {
446296,
447588,
447890,
448779,
},
["Caos familiar"] = {
446299,
},
["Conceptualizar paisajes oníricos"] = {
446301,
},
["Triple descarga"] = {
448574,
},
["Flaqueza"] = {
446364,
1223265,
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
["Ecos de terror"] = {
446577,
},
["Cosecha del Sueño"] = {
448642,
448653,
},
["Ecos de miedo"] = {
446597,
},
["Ecos de los condenados"] = {
446618,
},
["Ecos de los corruptos"] = {
446630,
},
["Llamada de la arena"] = {
446722,
},
["Visual Effect (DNT)"] = {
447947,
},
["Maldición de fatalidad"] = {
449432,
},
["Malevolencia"] = {
449920,
},
["Palabra de las Sombras: dolor"] = {
450646,
1226589,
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
["Toque doloroso"] = {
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
["Turbotornillos de conexión"] = {
459197,
},
["Sistema flexiprensador"] = {
459198,
462467,
},
["Cierre de sistema de campo completo"] = {
459200,
},
["Ritual de gran sacrificio sombrío"] = {
459837,
459845,
},
["Protección de Kel'Thuzad"] = {
460362,
},
["Nova abisal"] = {
460401,
},
["Aura abismal"] = {
460402,
},
["Frenesí demoníaco"] = {
1221576,
},
["Fatalidad inminente"] = {
460931,
},
["Maldición de Lucifron"] = {
460932,
465192,
465193,
},
["Furia de Pirosombra"] = {
461252,
},
["Abrazo vampírico"] = {
461966,
1237618,
},
["Maldición de agonía"] = {
462250,
1233077,
},
["Invocar diablillo"] = {
462863,
1320183,
},
["Humo"] = {
467801,
},
["Canalizar el espíritu"] = {
467632,
},
["¡Para!"] = {
467748,
},
["¡Ve!"] = {
467766,
},
["Fatalidad"] = {
1221577,
},
["Embate del Vacío"] = {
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
["Caminar por el Vacío"] = {
469224,
},
["Seducción de las Sombras"] = {
469225,
},
["Cazado por lo vil"] = {
469227,
469228,
},
["Cazador del caos"] = {
469229,
},
["Égida demoníaca"] = {
470279,
},
["Tajo umbrío"] = {
470280,
1222570,
},
["Sombra destinada"] = {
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
["Fortuna oscura de daño"] = {
473450,
},
["Caldera de piroagua"] = {
1217520,
1217545,
},
["Provocar demencia"] = {
474400,
1289434,
},
["Sombras"] = {
474565,
},
["Maldición de desesperación"] = {
1213256,
1214956,
},
["Maldición de descomposición"] = {
1220926,
},
["[DNT] Blinding Admiration"] = {
1215743,
1217289,
},
["Admiración ciega"] = {
1215744,
1215745,
},
["Oscuridad opresiva"] = {
1221278,
},
["Warlock Pet Healup [DNT]"] = {
1217350,
},
["Dominio vil"] = {
1217424,
},
["La muerte roja"] = {
1217694,
},
["Quietud"] = {
1218091,
},
["Oscuridad viviente"] = {
1218366,
1236340,
},
["Ofrenda oscura"] = {
1218375,
},
["Ráfaga sombría"] = {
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
["Trabazón estigia"] = {
1219270,
1220520,
},
["Oscuridad asfixiante"] = {
1219397,
},
["Espíritus enredadores"] = {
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
["Ilusión del tormento"] = {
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
["Descanso"] = {
1221076,
},
["Conocimiento atemorizador"] = {
1221571,
},
["Marca del maestro"] = {
1221578,
},
["Superinvisibilidad"] = {
1221579,
},
["Últimos ritos"] = {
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
["Dolor implacable"] = {
1225484,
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
["Maldición de temeridad"] = {
1225841,
},
["Quemadura"] = {
1227180,
},
["Vil metal"] = {
1227207,
},
["Salva de carroña"] = {
1227421,
},
["Fijar objetivo"] = {
1228000,
},
["Fijar objetivo 2"] = {
1228001,
},
["Alcance divino"] = {
1228008,
},
["Sombra de muerte"] = {
1228237,
},
["Aferrarse a la vida"] = {
1230579,
1230647,
},
["Llama sanguínea"] = {
1230716,
1230809,
},
["Emanaciones viles"] = {
1230992,
},
["Reprimenda retorcida"] = {
1231010,
},
["Hoja de oscuridad grabada"] = {
1231027,
1235705,
1235708,
},
["Secretos descubiertos"] = {
1231095,
1231273,
},
["Legislar"] = {
1231399,
},
["Maldición de la vergüenza"] = {
1231509,
},
["Enfermedad infecta"] = {
1231580,
},
["Bajíos asfixiantes"] = {
1231592,
},
["Atracción de los bajíos"] = {
1231594,
},
["Estela de cenizas"] = {
1231654,
},
["Quietus"] = {
1231651,
},
["Calamidad"] = {
1232291,
},
["Barrera de las Sombras"] = {
1238320,
1238891,
1239100,
},
["Zona de Vacío"] = {
1238785,
1238926,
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
["Pacto de la muerte"] = {
1242446,
},
["Maldición de la cosecha"] = {
1242913,
},
["Descarga de las Sombras diablósfera"] = {
1243064,
},
["Descarga de las Sombras diablizadora"] = {
1243067,
},
["Descarga de las Sombras diablógena"] = {
1243068,
},
["Descarga de las Sombras diablérrima"] = {
1243070,
},
["Descarga de las Sombras diabliforme"] = {
1243071,
},
["Descarga de las Sombras diablívora"] = {
1243072,
},
["Descarga de las Sombras diablífera"] = {
1243073,
},
["Descarga de las Sombras diaboscoide"] = {
1243074,
},
["Descarga de las Sombras diabilizante"] = {
1243076,
},
["Descarga de las Sombras diabolizante"] = {
1243077,
},
["Descarga de las Sombras diablesca"] = {
1243079,
},
["Descarga de las Sombras diabolesca"] = {
1243080,
},
["Descarga de las Sombras impalpable"] = {
1243081,
},
["Descarga de las Sombras diabalística"] = {
1243082,
},
["Descarga de las Sombras diablativa"] = {
1243083,
},
["Descarga de las Sombras diablante"] = {
1243084,
},
["Descarga de las Sombras diabólica"] = {
1243088,
},
["Descarga de las Sombras diablórea"] = {
1243089,
},
["Descarga de las Sombras diablosa"] = {
1243090,
},
["Diatriba"] = {
1243229,
},
["Preocupado"] = {
1243461,
},
["Maldición de lo sacro"] = {
1244967,
},
["Detonación de pesadilla"] = {
1246362,
1246364,
1246365,
1246367,
},
["FX Test Aura"] = {
1248633,
},
["Desorientación de invocación"] = {
1249755,
},
["Portal de falla"] = {
1249845,
1308461,
},
["Presa abisal"] = {
1249950,
1250419,
},
["¡Sal volando!"] = {
1257055,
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
["Estudio de piedra vertical"] = {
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
["Flema putrefacta"] = {
1263738,
},
["Marcado"] = {
1263807,
},
["Detección"] = {
1263808,
},
["Carga de guerra"] = {
1263998,
1263999,
},
["Cuadrucóptero"] = {
1264001,
},
["Aparición"] = {
1264530,
1266050,
1269135,
},
["Ráfaga de almas"] = {
1264600,
},
["Animación Arcana"] = {
1268813,
},
["Rayo envolvente"] = {
1269404,
},
["Graznido"] = {
1269546,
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
["Atadura de alma"] = {
1270498,
},
["Límite de trampas"] = {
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
["Ventilación umbría"] = {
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
["Convergencia de líneas Ley"] = {
1271952,
},
["Convergencia elemental"] = {
1271953,
},
["Potenciación Crepuscular"] = {
1286699,
1322318,
},
["Desgarro espectral"] = {
1288462,
},
["[DNT] Shadow Bolt Visual"] = {
1288793,
},
["Fumarola de las Sombras"] = {
1289431,
1289433,
},
["Mente torturada"] = {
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
["Fetiche nefasto"] = {
1293308,
},
["Marca demoníaca"] = {
1293696,
1293697,
},
["Sombra"] = {
1293816,
},
["Podreniebla"] = {
1293928,
},
["Singularidad"] = {
1293989,
1293991,
},
["Latigazo de las Sombras"] = {
1294431,
},
["Último aliento de Theka"] = {
1294626,
},
["Impregnar umbrío"] = {
1294692,
},
["Pozo de gravedad"] = {
1294928,
},
["Traslado transplanar"] = {
1296330,
},
["Zephras Cosmetic Vortex"] = {
1296344,
},
["Drenaje necrópilo"] = {
1299735,
},
["Crecida de hueso de muerto"] = {
1299746,
},
["Esencia encadenada"] = {
1300241,
},
["Umbraluna"] = {
1300437,
},
["Pavor entorpecedor"] = {
1300784,
},
["Conjurar enjambre"] = {
1302760,
},
["Mente de peste"] = {
1303209,
},
["Maldición del Crepúsculo"] = {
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
["Graznido ensordecedor"] = {
1309823,
},
["Sanación corrupta"] = {
1310993,
},
["Latigazo del jinete oscuro"] = {
1315077,
1330858,
},
["Daño en el tiempo pasivo"] = {
1315859,
},
["Arruinar"] = {
1316697,
},
["Emblema dracónico imbuido"] = {
1318930,
},
["Probabilidad de golpear con hechizos de criaturas modificada"] = {
1319206,
},
["Celeridad de criaturas modificada"] = {
1319446,
},
["Asepsia"] = {
1321586,
},
["Trituracuerpos"] = {
1322305,
},
["Espiral de la muerte"] = {
1324459,
},
["Inspiración macabra"] = {
1326168,
},
["Cadenas de Hogger"] = {
1326548,
1326550,
},
["Descarga del Vacío"] = {
1327241,
},
["Convertir"] = {
1280259,
},
["Infusión de Sombras"] = {
1280262,
1280265,
},
["Caparazón de las Sombras"] = {
1283366,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
