local _, database = ...
if database.expansion ~= "Forever" or database.spellDataLoaded then return end

local spells = {
["Drenar Mana"] = {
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
["Fear (NYI)"] = {
16,
},
["Atordoar"] = {
20310,
},
["Invisibilidade Inferior"] = {
7870,
},
["Editor Test Spell"] = {
68,
},
["Aleijar"] = {
11443,
12552,
20812,
29212,
402808,
1238366,
1239241,
1250426,
},
["Bloqueio"] = {
1228000,
},
["Pedra Mágica"] = {
128,
},
["Detectar Invisibilidade"] = {
11743,
16882,
},
["Corrupção"] = {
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
["Chamado do Caos"] = {
271,
},
["Provocar"] = {
26281,
},
["Couro Sombrio"] = {
409,
},
["Couro Sombrio II"] = {
410,
},
["Couro Sombrio III"] = {
411,
},
["Reconforto Mental"] = {
453,
8192,
10953,
},
["Wyatt Test"] = {
514,
28601,
28605,
},
["Espírito Feral"] = {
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
["Palavra Sombria: Dor"] = {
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
["Controle Mental"] = {
10911,
10912,
11446,
1213332,
},
["Medo"] = {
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
["Seta Sombria"] = {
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
["Pele de Demônio"] = {
687,
20798,
},
["Evocar Diabrete"] = {
688,
11939,
23503,
462863,
1320183,
},
["Drenar Vida"] = {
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
["Evocar Caçador Vil"] = {
691,
23500,
},
["Terror (TEST)"] = {
692,
},
["Criar Pedra da Alma"] = {
20022,
20752,
20755,
20756,
20757,
},
["Evocar Emissário do Caos"] = {
697,
12746,
23501,
},
["Ritual de Evocação"] = {
698,
1229506,
1326140,
},
["Sono"] = {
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
["Maldição da Fraqueza"] = {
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
["Maldição da Temeridade"] = {
704,
7658,
7659,
11717,
16231,
1225841,
},
["Armadura Demoníaca"] = {
11733,
11734,
11735,
12956,
13787,
},
["Banir"] = {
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
["Evocar Súcubo"] = {
712,
8722,
23502,
},
["Evocar Íncubo"] = {
713,
},
["Funil de Vida"] = {
11693,
11694,
11695,
16569,
},
["Proteção Sombria"] = {
7235,
7241,
7243,
7244,
10957,
10958,
16874,
},
["Ruína da Agonia"] = {
11711,
11712,
11713,
},
["Maldição da Burrice"] = {
1010,
},
["Sacrificar"] = {
7812,
19438,
19440,
19441,
19442,
19443,
22651,
},
["Subjugar Demônio"] = {
1098,
11725,
11726,
20882,
1324468,
},
["Nova Sombria II"] = {
1112,
},
["Escudo Caótico"] = {
1116,
},
["Drenar Alma"] = {
1120,
8288,
8289,
11675,
},
["Inferno"] = {
24670,
},
["Conversão de Vida"] = {
11687,
11688,
11689,
31818,
468029,
},
["Maldição de Línguas"] = {
1302039,
11719,
12889,
13338,
15470,
25195,
402794,
444046,
},
["Visão da Mente"] = {
10909,
450108,
1221421,
1221422,
},
["Criar Pedra Mágica"] = {
17727,
17728,
},
["Toque de Fraqueza"] = {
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
["Roubar Alma"] = {
2689,
},
["Efeito de Roubar Alma"] = {
2690,
},
["Exaurir Mana"] = {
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
["Cajado Sombrio"] = {
27338,
},
["Efeito da Bomba Psíquica"] = {
2797,
},
["Peste Devoradora"] = {
2944,
19276,
19277,
19278,
19279,
19280,
},
["Sacrifício Sombrio"] = {
1277324,
1277325,
1277326,
1277327,
1277328,
},
["Maldição de Galvão"] = {
3105,
},
["Evocar Guarda de Elisa"] = {
3107,
},
["Toque da Morte"] = {
3108,
},
["Presença da Morte"] = {
3109,
},
["Toque Infeccioso"] = {
3234,
},
["Sangue Rançoso"] = {
3322,
},
["Maldição de Thule"] = {
3237,
},
["Nuvem Pestilenta"] = {
3256,
12001,
15728,
},
["Raiva Selvagem"] = {
3258,
7072,
},
["Toque de Corvinalle"] = {
3263,
},
["Bênção de Thule"] = {
3269,
},
["Fatigado"] = {
3271,
},
["Dire Wolf (TEST)"] = {
3362,
},
["Raiva de Thule"] = {
3387,
},
["Dilaceração da Alma"] = {
3405,
},
["Mente Pestilenta"] = {
3429,
1303209,
},
["Peste Errante"] = {
3436,
3439,
8247,
450606,
450607,
450640,
},
["Escravizar"] = {
3442,
},
["Furto Espiritual"] = {
3477,
},
["Lamento do Açoite Noturno"] = {
3485,
},
["Guinchado Ensurdecedor"] = {
3589,
},
["Evocar Serpente de Dalaran"] = {
3615,
},
["Flecha Negra"] = {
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
["Maldição do Ócio Passivo"] = {
3825,
},
["Efeito da Maldição do Ócio"] = {
3826,
},
["Reconstrução"] = {
10260,
},
["Raiva Debilitante"] = {
4514,
7750,
},
["Extrair Essência"] = {
4538,
},
["Toque Definhante"] = {
4974,
13483,
},
["Fugir"] = {
1243419,
1270031,
1282693,
},
["Emissário do Caos"] = {
5108,
460201,
},
["Chamado do Túmulo"] = {
5137,
12020,
17831,
},
["Atração de Cardurtiga"] = {
5219,
},
["Emissário do Caos Guardião"] = {
5252,
},
["Lâmina Amaldiçoada"] = {
5271,
462228,
},
["Uivo do Terror"] = {
5484,
17928,
},
["Escurecer Visão"] = {
5514,
},
["Criar Pedra de Vida"] = {
6201,
11729,
11730,
23813,
23814,
23815,
28023,
},
["Evocar Corcel Vil"] = {
5784,
},
["Maldição da Banshee"] = {
5884,
16867,
17105,
1306983,
},
["Nostalgia"] = {
6199,
},
["Proteção contra Sombra"] = {
11739,
11740,
},
["Totum do Dente Sangrento"] = {
6239,
},
["Pacto de Sangue"] = {
6307,
7804,
7805,
11766,
11767,
},
["Ciclo Elétrico"] = {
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
["Sedução"] = {
6358,
},
["Beijo Reconfortante"] = {
6360,
7813,
11784,
11785,
},
["Guardiões de Ilkrud"] = {
6487,
},
["Tremor da Terra"] = {
469065,
},
["Guinchado Aterrorizante"] = {
6605,
},
["Silêncio"] = {
15487,
1224125,
1324427,
},
["Sede de Sangue"] = {
446725,
},
["Marca da Vergonha"] = {
6767,
},
["Espiral da Morte"] = {
6789,
17925,
17926,
28412,
1324459,
},
["Leito da Morte"] = {
6894,
},
["Maldição dos Espinhos"] = {
6909,
6910,
16247,
16248,
1304472,
1304473,
},
["Maldição do Galhassombra"] = {
6922,
},
["Dores no Peito"] = {
6945,
447555,
},
["Maldição do Cordúmbria"] = {
6946,
},
["Efeito Secundário de Maldição do Cordúmbria"] = {
6947,
},
["Sorvo de Sangue"] = {
6958,
24437,
},
["Perícia Perdida: Espadas"] = {
7038,
},
["Perícia Perdida: Machados"] = {
7039,
},
["Perícia Perdida: Adagas"] = {
7040,
},
["Perícia Perdida: Maças"] = {
7041,
},
["Perícia Perdida: Cajados"] = {
7042,
},
["Perícia Perdida: Arcos"] = {
7043,
},
["Perícia Perdida: Armas de Fogo"] = {
7044,
},
["Perícia Perdida: Machados de 2M"] = {
7045,
},
["Perícia Perdida: Maças de 2M"] = {
7046,
},
["Perícia Perdida: Espadas de 2M"] = {
7047,
},
["Perícia Perdida: Defesa"] = {
7048,
},
["Perícia Perdida: Fogo"] = {
7049,
},
["Perícia Perdida: Gelo"] = {
7050,
},
["Perícia Perdida: Sagrado"] = {
7051,
},
["Perícia Perdida: Sombra"] = {
7053,
},
["Perícias Perdidas"] = {
7054,
},
["Espíritos Fantasmagóricos"] = {
7057,
},
["Véu de Sombras"] = {
7068,
17820,
22687,
23224,
24674,
28440,
455350,
460755,
},
["Aura Enfurecedora"] = {
7069,
},
["Gritos do Passado"] = {
7074,
},
["Intimidação"] = {
7093,
},
["Maldição de Recomposição"] = {
7098,
7099,
15730,
15731,
},
["Contágio de Putrefação"] = {
7102,
7103,
},
["Restauração Negra"] = {
7106,
},
["Evocar Worg Lupeguarda"] = {
7107,
},
["Escudo Antimagia"] = {
7121,
19645,
24021,
1301635,
},
["Transfusão de Sangue"] = {
7122,
},
["Dádiva de Arugal"] = {
7124,
},
["Vontade Oscilante"] = {
7127,
},
["Porto Sombrio"] = {
7136,
7586,
7587,
},
["Pisada Vil"] = {
7139,
},
["Expor Fraqueza"] = {
7140,
},
["Oferenda Negra"] = {
7154,
24804,
1216119,
1218375,
},
["Sifão da Alma"] = {
7290,
9373,
18371,
1286301,
},
["Drenagem da Alma"] = {
7295,
},
["Aterrorizar"] = {
7399,
},
["Raiva Uivante"] = {
7481,
7483,
7484,
},
["Drenagem Sanguinária"] = {
7485,
7486,
},
["Chamar Worg Sinistro"] = {
7487,
},
["Chamar Worg Salivante"] = {
7488,
},
["Chamar Horror Lupino"] = {
7489,
},
["Seta Caótica"] = {
7588,
21066,
22709,
1327241,
},
["Maldição de Arugal"] = {
7621,
},
["Dominar Mente"] = {
7645,
14515,
15859,
20604,
20740,
429687,
429688,
1213356,
},
["Bagata de Corvinalle"] = {
7655,
7656,
7657,
},
["Transformação"] = {
7671,
},
["Morte Lamentosa"] = {
7713,
},
["Vínculos Compartilhados"] = {
7761,
},
["Açoite da Dor"] = {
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
["Transformar Vítima"] = {
7821,
},
["Clone"] = {
7952,
14146,
27890,
},
["Pesadelo de Naralex"] = {
7967,
},
["Anular Mana"] = {
7994,
},
["Sono do Druida"] = {
8040,
},
["Sonolento"] = {
8064,
},
["Impacto Mental"] = {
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
["Grito Psíquico"] = {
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
["Estonteamento"] = {
8140,
},
["Super Invis"] = {
1221579,
},
["Queimadura em Cadeia"] = {
8211,
24684,
441450,
},
["Alargar"] = {
22710,
},
["Fuja!"] = {
8225,
},
["Sangue Amaldiçoado"] = {
8267,
8268,
},
["Tremor Mental"] = {
8272,
},
["Maldição de Sangue"] = {
8282,
1283087,
12279,
15042,
16098,
24673,
446362,
},
["Remoção da Bagata de Corvinalle"] = {
8320,
},
["Controlar Máquina"] = {
8345,
},
["Pulso Parasitário"] = {
8433,
8434,
},
["Vingança"] = {
435112,
},
["Efeito de Evocar"] = {
8677,
},
["Drenar Escravo"] = {
8809,
},
["Guarda de Zanzil Passivo"] = {
8833,
},
["Efeito da Guarda de Zanzil"] = {
8834,
},
["Bagata da Fraqueza"] = {
9035,
19281,
19282,
19283,
19284,
19285,
25816,
},
["Salva de Setas Sombrias"] = {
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
["Sono Profundo"] = {
9256,
12890,
469155,
},
["Aumentar Dano de Sombra 16"] = {
9324,
},
["Aumentar Dano de Sombra 17"] = {
9325,
},
["Aumentar Dano de Sombra 19"] = {
9326,
},
["Aumentar Dano de Sombra 20"] = {
9327,
},
["Aumentar Dano de Sombra 21"] = {
9328,
},
["Sinalizador do Abismo"] = {
9614,
462498,
},
["Carapaça Sombria"] = {
9657,
1283366,
},
["Canal de Taumaturgia"] = {
21029,
},
["Neve Derretida"] = {
10267,
},
["Dizimar"] = {
13459,
},
["Reconstruir"] = {
10345,
13951,
},
["Choque Espiritual"] = {
10794,
},
["Chamas do Caos"] = {
10857,
},
["Clamor de Ilifar"] = {
10865,
},
["Chamado de Vilcular"] = {
10867,
},
["Mordida na Alma"] = {
11016,
},
["Evocar Caçador Vil Cascasseca"] = {
11017,
},
["Guarda de Zum'rah"] = {
11088,
1294256,
1294258,
},
["Guarda de Zum'rah Passivo"] = {
11087,
},
["Morte & Decomposição"] = {
11433,
},
["Toque Definhado"] = {
11442,
},
["Armadura de Ossos"] = {
11445,
16431,
18828,
1220517,
1266680,
},
["Maldição dos Elementos"] = {
402792,
440892,
1311676,
1311677,
1311680,
},
["Criar Pedra de Vida (Elevada)"] = {
20018,
23819,
23820,
23821,
},
["Salvação de Antu'sul"] = {
11890,
},
["Desaparecimento do Guardador"] = {
11893,
},
["Lacaio de Antu'sul"] = {
11894,
},
["Maldição do Malhorrendo"] = {
11960,
11961,
},
["Debilitar"] = {
11963,
1240749,
1288558,
1290040,
},
["Escudo Sombrio"] = {
12040,
22417,
450654,
},
["Puf"] = {
12244,
},
["Amplificar Dano"] = {
12248,
12738,
},
["Maldição de Tutan'kash"] = {
12255,
},
["Bagata de Jammal'an"] = {
12479,
12480,
12483,
},
["Fragilidade"] = {
12530,
446364,
1223265,
},
["Iralisca"] = {
12545,
12546,
},
["Evocar Horda do Tesouro"] = {
12554,
},
["Visual de Evocar Horda do Tesouro"] = {
12564,
},
["Esclarecimento"] = {
12655,
},
["Consumição da Alma"] = {
12667,
},
["Guardiões de Hukkah"] = {
12790,
446360,
},
["Escudo de Mordresh"] = {
12843,
},
["Causar Insanidade"] = {
12888,
24327,
26079,
474400,
1289434,
},
["Desmoronamento do Campo de Força"] = {
13235,
},
["Tempestade de Medo Pirobucho"] = {
13488,
},
["Maldição de Lenha Morta"] = {
13583,
},
["Efeito Secundário das Dores Destruidoras"] = {
13616,
23771,
},
["Dores Destruidoras"] = {
13619,
},
["Malevolência"] = {
449920,
},
["Tempestade Sombria"] = {
14297,
26546,
26555,
},
["Choque de Aura"] = {
14538,
},
["Aumentar Dano de Sombra 23"] = {
14793,
},
["Aumentar Dano de Sombra 24"] = {
14794,
},
["Maldição da Agonia"] = {
14868,
14875,
17771,
18266,
18671,
462250,
1233077,
},
["Falha da Seta Sombria"] = {
14871,
},
["Trama Sombria"] = {
15258,
},
["Apagão"] = {
15269,
},
["Transfusão de Espírito"] = {
15271,
},
["Abraço Vampírico"] = {
15286,
15290,
461966,
1237618,
},
["Açoite Mental"] = {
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
["Forma de Sombra"] = {
15473,
16592,
22917,
426223,
1213334,
},
["Portal de Evocação"] = {
437311,
},
["Vermes Cadavéricos"] = {
16143,
},
["Corrente de Almas"] = {
16243,
22743,
},
["Toque Debilitante"] = {
16333,
},
["Assombrações Fantasmagóricas"] = {
16336,
},
["Evocar Gárgulas Petrasa"] = {
16381,
},
["Sombra Perfurante"] = {
16429,
1238321,
1238322,
},
["Transfusão de Alma"] = {
16430,
24619,
},
["Martelete do Juiz"] = {
16451,
},
["Lamento da Banshee"] = {
16565,
16868,
},
["Mente Maculada"] = {
16567,
},
["Guinchado Perfurante"] = {
16576,
},
["Choque Sombrio"] = {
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
1320509,
},
["Sussurros Sombrios"] = {
16587,
},
["Recomposição Negra"] = {
19775,
364908,
},
["Create Item Visual (DND)"] = {
16633,
},
["Recompor Dragão"] = {
16637,
},
["Fumaça"] = {
16714,
16715,
467801,
},
["Golpe Drenante"] = {
16793,
},
["Canção de Ninar Encantadora"] = {
16798,
},
["Guincho da Banshee"] = {
16838,
},
["Vingança do Ancestral"] = {
16939,
},
["Frenesi de Sangue"] = {
445286,
},
["Devorar Magia"] = {
19505,
19731,
19734,
19736,
462868,
1302511,
},
["Barreira Sombria"] = {
17151,
1238320,
1238891,
1239100,
},
["Evocar Canaz Escarlate"] = {
17164,
},
["Disparo Sombrio"] = {
17171,
1283365,
18649,
},
["Maldição da Vingança"] = {
17213,
},
["Melhorar Ziggurat"] = {
17224,
17236,
17237,
17239,
17240,
17241,
17242,
},
["Possuir"] = {
17244,
19832,
23014,
},
["Transformação de Balnazzar"] = {
17288,
1326154,
},
["Sono Negro"] = {
17446,
},
["Aura Profana"] = {
17466,
17467,
27987,
27988,
28340,
28341,
},
["Pacto da Morte"] = {
17471,
17472,
17698,
1242446,
},
["Reviver Morto"] = {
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
["Explosão de Cadáver"] = {
17616,
},
["Evocar Lacaio Revivido"] = {
17618,
},
["Lamento das Almas"] = {
17631,
28459,
28460,
},
["Projeção de Imagem"] = {
17652,
},
["Maldição de Marduk"] = {
17692,
},
["Aura Profanadora"] = {
17695,
17697,
},
["Sombras Debilitantes"] = {
17715,
17716,
24614,
24615,
},
["Pedra Mágica Maior"] = {
17729,
},
["Pedra Mágica Elevada"] = {
17730,
},
["Sofrimento"] = {
17735,
17750,
17751,
17752,
},
["Maldição do Rato Pestilento"] = {
17738,
},
["Doença"] = {
1270427,
},
["Consumir Sombras"] = {
17767,
17850,
17851,
17852,
17853,
17854,
},
["Evocar Ilusões"] = {
17773,
},
["Ruína"] = {
1221577,
},
["Vulnerabilidade à Sombra"] = {
17794,
},
["Sombra Ardente"] = {
17877,
18867,
18868,
18869,
18870,
18871,
},
["Reduzir Custo de Mana - Sombras"] = {
17912,
},
["Transe Sombrio"] = {
17941,
},
["Guarda Sombrio"] = {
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
466219,
466266,
},
["Toque Drenante"] = {
18152,
462665,
},
["Maldição da Exaustão"] = {
18223,
},
["Sifão de Vida"] = {
18265,
18879,
18880,
18881,
1242957,
},
["Amplificar Maldição"] = {
18288,
},
["Sifão da Vida"] = {
18653,
18654,
},
["Efeito da Ruína do Destino"] = {
18662,
},
["Dominância Vil"] = {
18708,
},
["Engolir Alma"] = {
18759,
18761,
},
["Sacrifício Demoníaco"] = {
18788,
},
["Vigor Vil"] = {
18790,
},
["Toque de Fogo"] = {
18791,
},
["Energia Vil"] = {
18792,
},
["OLDSoul Link Effect"] = {
18814,
},
["Energia Negra"] = {
18948,
},
["Vínculo Anímico"] = {
19028,
25228,
},
["Bloquear Feitiço"] = {
19244,
19647,
24259,
},
["Pavor Antigo"] = {
19365,
},
["Desespero Antigo"] = {
19369,
},
["Histeria Ancestral"] = {
19372,
},
["Pânico"] = {
19408,
461125,
},
["Frenesi"] = {
21340,
1327978,
},
["Sangue Maculado"] = {
19478,
19655,
19656,
19660,
},
["Efeito do Sangue Maculado"] = {
19479,
19652,
19653,
19654,
},
["Paranoia"] = {
19480,
},
["Efeito de Devorar Magia"] = {
19658,
19732,
19733,
19735,
},
["Ruína Iminente"] = {
19702,
460931,
},
["Maldição de Lúcifron"] = {
19703,
460932,
465192,
465193,
},
["Maldição de Geena"] = {
19716,
461232,
461233,
463269,
463275,
},
["Golpe Negro"] = {
19777,
22574,
},
["Roubar Vida"] = {
20004,
},
["Maldição Profana"] = {
20006,
},
["Berserk"] = {
23397,
},
["Égide de Ragnaros"] = {
20620,
},
["Aura Vampírica"] = {
20809,
20810,
},
["Maldição das Tribos"] = {
21048,
},
["Capturar Alma"] = {
21054,
},
["Marca de Kazzak"] = {
21056,
21058,
},
["Reflexão Retorcida"] = {
21064,
},
["Medo Corrompido"] = {
21330,
},
["Desvanecer Reativo"] = {
21976,
},
["Terror do Bruxo"] = {
21898,
},
["Sombras Devoradoras"] = {
27860,
},
["Raio Azul"] = {
22203,
470052,
1253931,
1270602,
},
["Disparar Raio Azul"] = {
22205,
},
["Mãos Púrpuras"] = {
22313,
},
["Maldição da Impotência"] = {
22371,
1235328,
},
["Dor Intensa"] = {
22478,
},
["Chama Sombria"] = {
22539,
22682,
22992,
22993,
368942,
426320,
1219429,
1228049,
},
["Barreira de Nefarian"] = {
22663,
},
["Lampejo Sombrio"] = {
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
["Comando Sombrio"] = {
22667,
},
["Rugido Retumbante"] = {
445498,
},
["Espírito de Rataplã"] = {
22735,
},
["Evocar Demonarca"] = {
22865,
},
["Evocar Andarilho do Éter"] = {
22876,
},
["Olho de Immol'thar"] = {
22899,
22909,
},
["Troca de Corpo"] = {
22900,
22901,
},
["Açoite da Submissão"] = {
23016,
},
["Crystal Prison Dummy DND"] = {
23019,
},
["Aura de Sino Ritual"] = {
23117,
},
["Bênção da Marcha Negra"] = {
23120,
},
["Suplício da Linhagem: Preto"] = {
23154,
},
["Evocar Corcel Medonho"] = {
23161,
},
["Frenesi Demoníaco"] = {
1221576,
},
["Desmoralizar"] = {
402811,
},
["Pavor Medonho"] = {
23275,
},
["Foice Sombria"] = {
23278,
},
["Ruína Demoníaca"] = {
23298,
},
["Copy of Shadow Bolt"] = {
23305,
},
["Sombra de Petrébano"] = {
23340,
23394,
},
["Transformação Involuntária"] = {
23398,
},
["Cura Corrompida"] = {
23401,
23402,
1310993,
},
["Magia Selvagem"] = {
23410,
},
["Paralisar"] = {
23414,
},
["Bênção do Sifão"] = {
23418,
},
["Totens Corrompidos"] = {
23424,
23425,
},
["Evocar Infernais"] = {
23426,
23427,
},
["Arma Corrompida"] = {
23436,
368228,
},
["Criar Estilhaço de Alma"] = {
23464,
},
["Criar Pedra de Vida (Menor)"] = {
23517,
23518,
23519,
},
["Criar Pedra de Vida (Inferior)"] = {
23520,
23521,
23522,
},
["Evocação da Pedra de Encontro"] = {
23598,
},
["Espiral Etérea"] = {
1237317,
},
["Previsão Sombria do Malaby de Força"] = {
23735,
1304782,
},
["Previsão Sombria de Agilidade do Malaby"] = {
23736,
},
["Previsão Sombria do Malaby de Vigor"] = {
23737,
1304778,
},
["Previsão Sombria do Malaby de Espírito"] = {
23738,
1304775,
},
["Mestre Demonologista"] = {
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
["Previsão Sombria do Malaby de Inteligência"] = {
23766,
1304772,
},
["Previsão Sombria do Malaby de Armadura"] = {
23767,
1304771,
},
["Previsão Sombria do Malaby de Dano"] = {
23768,
1304769,
},
["Previsão Sombria do Malaby de Resistência"] = {
23769,
1304767,
},
["Criar Pedra de Vida (Maior)"] = {
23816,
23817,
23818,
},
["Exaustão Mental"] = {
23958,
28727,
29051,
},
["Estouro Espiritual"] = {
24050,
24051,
},
["Evocar Espírito Vodu"] = {
24052,
},
["Chocar Ovos"] = {
24083,
},
["Lavagem Cerebral"] = {
24261,
},
["Evocar Totem de Lavagem Cerebral"] = {
24262,
},
["Ilusões de Jin'do"] = {
24306,
},
["Evocar Vulto de Jin'Do"] = {
24308,
},
["Sifão de Sangue"] = {
24324,
},
["Sangue Corrompido"] = {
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
["Resistência à Sombra"] = {
27535,
28769,
1215512,
},
["Resistência ao Arcano"] = {
28770,
},
["Funil de Sangue"] = {
24617,
},
["Evocar Emissário do Caos Insano"] = {
24622,
},
["Evocar Van'Cleef"] = {
24623,
},
["Evocar Mutanus, o Devorador"] = {
24624,
},
["Evocar Aku'mai"] = {
24625,
},
["Evocar Mestre de Canhões Gualter"] = {
24626,
},
["Evocar Chefe do Correio Malown"] = {
24627,
},
["Evocar Amnennar, o Frigífero"] = {
24628,
},
["Evocar Vulto Espiritual"] = {
24810,
1213998,
1214003,
},
["Atrair Espírito"] = {
24811,
1213996,
1214002,
},
["Redemoinho de Setas Sombrias"] = {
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
["Safira Preta"] = {
24893,
},
["Corrupção da Terra"] = {
24910,
},
["Tumba Gélida"] = {
367718,
},
["Fraqueza Sombria"] = {
25183,
},
["Asas do Desespero"] = {
25260,
},
["Ruptura Mental"] = {
25774,
},
["Corrupção da Alma"] = {
25805,
},
["Criatura de Pesadelos"] = {
25806,
},
["Guincho Assustador"] = {
25815,
},
["Aura de Medo"] = {
25820,
26641,
28313,
28315,
1294620,
},
["Olhar Negro"] = {
26029,
},
["Custo Reduzido de Seta Sombria do Arauto da Peste"] = {
26117,
},
["Bônus de Dano Mágico de Tempestária"] = {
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
["Ira Sombria"] = {
27286,
},
["Resistência ao Sagrado"] = {
27536,
1215513,
},
["Drenagem de Alma do Barão Rivendare"] = {
27640,
},
["Evocar Lacaios Descarnados"] = {
27687,
},
["Escudo Ósseo"] = {
27688,
},
["Evocar Lacaio Descarnado"] = {
27690,
27691,
27692,
27693,
},
["Evocar Magos Descarnados"] = {
27695,
},
["Evocar Mago Descarnado"] = {
27696,
27697,
27698,
27699,
},
["Fissura Sombria"] = {
27810,
},
["Impacto do Caos"] = {
27812,
},
["Copy of Wandering Plague"] = {
27857,
},
["Golpe do Flagelo"] = {
28265,
},
["Copy of Corruption"] = {
28309,
},
["Sopro de Sargeras"] = {
28342,
28352,
},
["Véu de Trevas"] = {
28350,
1236265,
1236339,
},
["Evocar Fantasma de Naxxramas"] = {
28389,
},
["Correntes de Kel'thuzad"] = {
28408,
28409,
28410,
},
["Aura de Agonia"] = {
28413,
},
["Estouro Sombrio"] = {
28447,
1219024,
},
["Impacto Negro"] = {
28457,
28458,
},
["Dreno de Vida"] = {
28542,
1266011,
},
["Test Curse of Agony"] = {
28608,
},
["Vulnerabilidade a Elemental"] = {
28772,
},
["Marca"] = {
28836,
},
["Área de Caos"] = {
28863,
431681,
431688,
431690,
1238785,
1238926,
},
["Consumição"] = {
28865,
1239256,
},
["Tapa do Lich"] = {
28873,
},
["Evocar Espírito de Mograine"] = {
28928,
},
["Evocar Espírito de Blaumeux"] = {
28931,
},
["Evocar Espírito de Korth'azz"] = {
28932,
},
["Evocar Espírito de Zeliek"] = {
28934,
},
["Mastro"] = {
29134,
29160,
},
["Pegada Estígia"] = {
29164,
1219270,
1220520,
},
["Mente Corrompida"] = {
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
["Ruína Inevitável"] = {
29204,
438501,
},
["Maldição do Pestífero"] = {
29213,
},
["Ira do Pestífero"] = {
29214,
},
["Efeito do Canal de Kel'Thuzad"] = {
29422,
},
["Canal de Kel'Thuzad"] = {
29423,
},
["Copy of Fear"] = {
30001,
},
["Peste Nauseante"] = {
30079,
30080,
30081,
},
["Diabrete Evocado"] = {
30794,
},
["Súcubo Evocado"] = {
30795,
},
["Emissário do Caos Evocado"] = {
30796,
},
["Caçador Vil Evocado"] = {
30797,
},
["Automedo"] = {
31365,
},
["Demônio das Sombras"] = {
34433,
440054,
},
["Você é um Zumbi!"] = {
43869,
},
["Morte do Zumbi"] = {
61454,
},
["Íncubo Evocado"] = {
366816,
},
["Sopro Obsidiano"] = {
366994,
367000,
367003,
367007,
},
["Teste de Projétil"] = {
367674,
367675,
},
["Área em Chamas"] = {
367717,
},
["Seta de Chama Sombria"] = {
367708,
367710,
},
["Seta Obsidiana"] = {
367870,
367871,
367872,
},
["Cinzas Cegantes"] = {
367873,
},
["Disparo Corrompido"] = {
367890,
},
["Espiral Corrompida"] = {
368216,
},
["Marca da Sombra"] = {
368519,
},
["Visões da Loucura"] = {
370066,
370067,
},
["Adaga Ritualística"] = {
370877,
},
["Filactério Infalível"] = {
370417,
},
["Amolador Corrompido"] = {
370575,
},
["Essência de C'Thun"] = {
370767,
},
["[DNT] Essence of C'Thun"] = {
370961,
},
["Serviçal do Caos"] = {
371206,
},
["Golpe Sombrio"] = {
412072,
412079,
412080,
1231011,
},
["Palavra Sombria: Morte"] = {
401955,
401962,
1309595,
1309598,
1309633,
1309635,
1309636,
},
["Manassuga"] = {
401984,
401988,
467666,
467667,
},
["Rastejar Sombrio"] = {
401990,
401991,
},
["Preto"] = {
402368,
},
["Toque Vampírico"] = {
402668,
402779,
},
["Olho do Caos"] = {
402789,
426506,
},
["Maldição da Sombra"] = {
402791,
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
["Flagelação"] = {
402906,
},
["Assombrar"] = {
403501,
403506,
434001,
1269554,
1269872,
1293693,
1293694,
},
["Seta do Caos"] = {
403629,
},
["Cutilada Sombria"] = {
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
["Modelo de Inspiração"] = {
407880,
407881,
},
["Vidência Rúnica"] = {
409064,
435450,
448995,
461272,
461333,
462504,
462509,
},
["Dor e Sofrimento"] = {
409076,
},
["Maldição das Profundezas Negras"] = {
411956,
411973,
411978,
},
["Colisão de Sombras"] = {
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
["Potencialização do Caos"] = {
412114,
412248,
412296,
412421,
412443,
413045,
429329,
430587,
},
["Marcha dos Murlocs"] = {
412270,
412272,
412427,
412456,
412466,
},
["Agonia Eterna"] = {
412698,
},
["Interromper"] = {
412787,
},
["Golpe Infernal"] = {
412790,
},
["Dança dos Perversos"] = {
412798,
},
["Calcinação Mental"] = {
413259,
413260,
},
["Pesadelo Rastejante"] = {
447585,
},
["Guarda Sombria"] = {
421248,
},
["Descoberta Amaldiçoada"] = {
421322,
},
["Estouro Indiscriminado"] = {
423253,
},
["Peste do Caos"] = {
425204,
},
["Orbes de Sombra"] = {
425234,
460750,
},
["Orbes de Visual Sombrio 2"] = {
425236,
460751,
},
["Orbes de Visual Sombrio 3"] = {
425237,
460752,
},
["Correntes Sombrias"] = {
425239,
425265,
426494,
426495,
},
["Devorador do Sonho"] = {
425462,
},
["Graça Demoníaca"] = {
425463,
430025,
},
["Amedrontado"] = {
425891,
1249834,
},
["Invocação"] = {
426241,
426246,
426247,
426331,
454197,
454427,
},
["Grimório de Sinergia"] = {
426303,
},
["Dissipar Fantasma"] = {
426429,
},
["Sonhos Manifestos"] = {
426487,
426489,
},
["Nada Além de Dor"] = {
426764,
},
["Maldição da Vulnerabilidade"] = {
427143,
},
["Pandemia"] = {
427712,
},
["Cortina de Fogo"] = {
427713,
},
["Agonia Instável"] = {
427717,
427719,
1219436,
1242971,
1242972,
},
["Evocar Guarda Vil"] = {
427733,
427748,
},
["Guarda Vil Evocado"] = {
427735,
},
["Angústia"] = {
427742,
},
["Poço Purificante"] = {
427751,
},
["Escuridão Esmagadora"] = {
427774,
},
["Infiltração Sombria"] = {
428482,
},
["Instabilidade Elemental"] = {
429390,
},
["Poça Corrosiva"] = {
428733,
},
["Presa do Caos"] = {
429353,
},
["Poça de Sombras"] = {
429391,
429394,
},
["Ramo das Sombras"] = {
429407,
},
["Aguilhão Mental"] = {
431655,
},
["Desespero"] = {
431670,
},
["Sacrifício Ritual"] = {
432106,
},
["Canal"] = {
432330,
},
["Canalizar"] = {
432439,
438262,
},
["Sacrifício de Sangue"] = {
1294645,
},
["Imagem Espelhada"] = {
433918,
},
["Ritual de Sacrifício das Sombras"] = {
434869,
469010,
},
["Desmantelar"] = {
435467,
},
["Sacrifício do Vínculo de Sangue"] = {
436343,
},
["Nova de Sangue"] = {
436346,
444050,
},
["Sacrifício do Santuário Sanguíneo"] = {
436372,
},
["Sacrifício da Tempestade de sangue"] = {
436380,
},
["Oferenda de Luz Sangrenta"] = {
436382,
},
["Tempestade de Sangue"] = {
436413,
},
["Açoite de Sangue"] = {
436471,
},
["Impacto Infernal"] = {
436479,
},
["Protocolo de Defesa: Tchau"] = {
436534,
},
["Colheita de Almas"] = {
1242853,
},
["Pesadelo Lúcido"] = {
437398,
},
["Enxame Carniceiro"] = {
437475,
437479,
1231836,
1231838,
1234722,
1234809,
},
["Medo Guinchante"] = {
437532,
1231885,
},
["Oprimir os Fracos"] = {
437648,
1231645,
},
["Escuridão Supressora"] = {
437739,
1231777,
},
["Açoite Mortal"] = {
437847,
},
["Fraqueza Agonizante"] = {
437868,
},
["Sermão Sombrio: Dor"] = {
437927,
},
["Desmanchar"] = {
442206,
},
["Morte Súbita"] = {
448779,
},
["Armadura Infernal"] = {
440882,
},
["Marca do Caos"] = {
461615,
},
["Sangue Borbulhante"] = {
443940,
443953,
},
["Correntes Espirituais"] = {
443964,
443975,
},
["Uivo Apavorante"] = {
443990,
},
["Insanidade"] = {
444039,
},
["Drenar Sangue"] = {
444132,
},
["Descarnado"] = {
444165,
},
["Incitar Loucura"] = {
445080,
},
["Loucura Ardente"] = {
445081,
},
["Pesadelo Recorrente"] = {
445867,
},
["Olho de Ysera"] = {
445870,
},
["Melancolia"] = {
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
["Barril Instável"] = {
445940,
},
["Refestelar-se no Medo"] = {
446090,
},
["Aura de Horror Paralisante"] = {
446091,
},
["O Pesadelo"] = {
446093,
},
["Cerimônia do Sangue Atal'ai"] = {
449414,
449420,
},
["Alma Liberta"] = {
446287,
},
["Murchamento Pesaroso"] = {
446292,
},
["Míssil Lampejante"] = {
446295,
},
["Acordar Morto"] = {
446296,
447588,
447890,
},
["Caos Familiar"] = {
446299,
},
["Conceitualizar Paisagens Oníricas"] = {
446301,
},
["Decomposição"] = {
446393,
446810,
449379,
},
["Ecos da Loucura"] = {
446528,
},
["Ecos da Insanidade"] = {
446541,
},
["Ecos dos Depravados"] = {
446572,
},
["Tiro Pestilento"] = {
446573,
},
["Ecos do Pavor"] = {
446577,
},
["Ceifa de Sonhos"] = {
448642,
448653,
},
["Ecos do Medo"] = {
446597,
},
["Ecos dos Malditos"] = {
446618,
},
["Ecos dos Corruptos"] = {
446630,
},
["Chamado da Arena"] = {
446722,
},
["Visual Effect (DNT)"] = {
447947,
},
["Disparo Triplo"] = {
448574,
},
["Maldição da Ruína"] = {
449432,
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
},
["Esmagamento Crescente"] = {
455994,
457613,
461352,
},
["Dor Producente"] = {
457573,
},
["Meia-noite Infinita"] = {
458590,
458872,
458877,
458878,
466169,
466255,
1235190,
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
["Ritual do Grande Sacrifício das Sombras"] = {
459837,
459845,
},
["Proteção de Kel'Thuzad"] = {
460362,
},
["Nova Etérea"] = {
460401,
},
["Aura Abissal"] = {
460402,
},
["Fúria da Chama Sombria"] = {
461252,
},
["Domínio do Espírito"] = {
467632,
},
["Para!"] = {
467748,
},
["Vá!"] = {
467766,
},
["Pancada Caótica"] = {
467839,
467840,
467841,
},
["Essência de Alma"] = {
468062,
},
["Golpe Cruel"] = {
468076,
},
["Destruição Demoníaca"] = {
468543,
},
["Foice do Caos"] = {
469220,
1219101,
},
["Caminhada no Caos"] = {
469224,
},
["Sedução das Sombras"] = {
469225,
},
["Presa Vil"] = {
469227,
469228,
},
["Caçador do Caos"] = {
469229,
},
["Égide Demoníaca"] = {
470279,
},
["Talho Umbrático"] = {
470280,
1222570,
},
["Sombra Paralisante"] = {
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
["Previsão Sombria de Dano"] = {
473450,
},
["Caldeirão de Aguardente"] = {
1217520,
1217545,
},
["Sombra"] = {
474565,
1293816,
},
["Maldição do Desespero"] = {
1213256,
1214956,
},
["Maldição da Decomposição"] = {
1220926,
},
["[DNT] Blinding Admiration"] = {
1215743,
1217289,
},
["O Amor é Cego"] = {
1215744,
1215745,
},
["Escuridão Opressora"] = {
1221278,
},
["Warlock Pet Healup [DNT]"] = {
1217350,
},
["Permeação Vil"] = {
1217424,
},
["A Morte Rubra"] = {
1217694,
},
["Quietude"] = {
1218091,
},
["Escuridão Viva"] = {
1218366,
1236340,
},
["Peste Sanguínea"] = {
1219121,
},
["Febre do Gelo"] = {
1219124,
},
["Marca de Sangue"] = {
1219153,
1219161,
},
["Desespero Esmagador"] = {
1219243,
},
["Escuridão Sufocante"] = {
1219397,
},
["Espíritos Agarradores"] = {
1219741,
1219744,
1219814,
1224315,
},
["Cavalgantes Negros Velozes"] = {
1220715,
1220900,
1223264,
1223266,
},
["Proteger Espírito Desencarnado"] = {
1220908,
},
["Ilusão do Tormento"] = {
1220912,
1220913,
1220928,
1220929,
1221134,
1221136,
1221427,
1227268,
},
["Sopro Necrótico"] = {
1220920,
1220922,
1220924,
},
["Pavor Subjugador"] = {
1220921,
},
["Investida Etérea"] = {
1220938,
},
["Trégua"] = {
1221076,
},
["História Assustadora"] = {
1221571,
},
["Marca do Mestre"] = {
1221578,
},
["Últimos Ritos"] = {
1223048,
},
["[DNT] Torment's Rage"] = {
1224324,
},
["Energias Demoníacas"] = {
1243028,
},
["Ruína Devastadora"] = {
1243339,
1324473,
},
["Aura Necrótica"] = {
1225419,
},
["Sofrimento Obstinado"] = {
1225484,
},
["Rápida e Mortal"] = {
1262243,
1262307,
1262309,
1262310,
1262312,
1262315,
1262316,
1262317,
},
["Economia de Reagentes"] = {
1262636,
1262638,
1262643,
1262647,
1262650,
1262654,
1262662,
},
["Queimar"] = {
1227180,
},
["Vil Metal"] = {
1227207,
},
["Salva Carniceira"] = {
1227421,
},
["Bloqueio 2"] = {
1228001,
},
["Recôndito Divino"] = {
1228008,
},
["Sombra da Morte"] = {
1228237,
},
["Apagar"] = {
1230206,
},
["Agarrando-se à Vida"] = {
1230579,
1230647,
},
["Chama Sangrenta"] = {
1230716,
1230809,
},
["Vapores Vis"] = {
1230992,
},
["Repreensão Tortuosa"] = {
1231010,
},
["Lâmina Necrotumular"] = {
1231027,
1235705,
1235708,
},
["Segredos Desvelados"] = {
1231095,
1231273,
},
["Legislar"] = {
1231399,
},
["Maldição da Vergonha"] = {
1231509,
},
["Doença Pútrida"] = {
1231580,
},
["Afogamento nos Baixios"] = {
1231592,
},
["Chamariz dos Baixios"] = {
1231594,
},
["Rastro de Cinzas"] = {
1231654,
},
["Quietus"] = {
1231651,
},
["Calamidade"] = {
1232291,
},
["Madeira Vil"] = {
1240692,
},
["Chamas Vis"] = {
1240710,
},
["Interrompido"] = {
1241057,
},
["Maldição da Colheita"] = {
1242913,
},
["Seta Sombria Diabrevoluída"] = {
1243064,
},
["Seta Sombria Diabrimprovisada"] = {
1243067,
},
["Seta Sombria Diabrimpressionante"] = {
1243068,
},
["Seta Sombria Diabrimprestável"] = {
1243070,
},
["Seta Sombria Diabrimpossível"] = {
1243071,
},
["Seta Sombria Diabrimprecisa"] = {
1243072,
},
["Seta Sombria Diabrimpura"] = {
1243073,
},
["Seta Sombria Diabrimportante"] = {
1243074,
},
["Seta Sombria Diabrimplausível"] = {
1243076,
},
["Seta Sombria Diabrimperfeita"] = {
1243077,
},
["Seta Sombria Diabrimpaciente"] = {
1243079,
},
["Seta Sombria Diabrimpecável"] = {
1243080,
},
["Seta Sombria Diabrimpalpável"] = {
1243081,
},
["Seta Sombria Diabrimpotente"] = {
1243082,
},
["Seta Sombria Diabrinquieta"] = {
1243083,
},
["Seta Sombria Diabrimpetuosa"] = {
1243084,
},
["Seta Sombria Diabrenérgica"] = {
1243088,
},
["Seta Sombria Diabrimprópria"] = {
1243089,
},
["Seta Sombria Diabrincerta"] = {
1243090,
},
["Afetar"] = {
1243229,
},
["Preocupado"] = {
1243461,
},
["Maldição de Noturnália"] = {
1244967,
},
["Detonação de Pesadelo"] = {
1246362,
1246364,
1246365,
1246367,
},
["FX Test Aura"] = {
1248633,
},
["Desorientação de Evocação"] = {
1249755,
},
["Portal da Fenda"] = {
1249845,
1308461,
},
["Punho do Éter"] = {
1249950,
1250419,
},
["Sair Voando!"] = {
1257055,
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
["Estudo da Pedra Erguida"] = {
1258447,
},
["Necromancia"] = {
1302109,
},
["Abrir Portal"] = {
1259412,
},
["Toque do Túmulo"] = {
1260198,
},
["Mod Pet Spell Power Test"] = {
1260248,
},
["Cuspe Putrefato"] = {
1263738,
},
["Marcado"] = {
1263807,
},
["Detecção"] = {
1263808,
},
["Fardo da Guerra"] = {
1263998,
1263999,
},
["Quadricóptero"] = {
1264001,
},
["Aparição"] = {
1264530,
1266050,
1269135,
},
["Estouro Anímico"] = {
1264600,
},
["Animação Arcana"] = {
1268813,
},
["Raio do Acobertamento"] = {
1269404,
},
["Guinchado"] = {
1269546,
},
["Rasgar Alma"] = {
1269555,
1286298,
1286299,
},
["Alma Fraturada"] = {
1269557,
},
["Corrente da Alma"] = {
1270498,
},
["Limite de Lerdeza"] = {
1270593,
},
["Fogo Umbrático"] = {
1270651,
},
["Decomposição Umbrática"] = {
1271007,
},
["Expulsão Umbrática"] = {
1271008,
},
["Ventilação Umbrática"] = {
1271047,
},
["Marca Umbrática"] = {
1271352,
1294874,
},
["Colapso Umbrático"] = {
1271567,
1294914,
1294915,
1294929,
},
["Bruma Irritante"] = {
1271816,
},
["Convergência de Meridiano"] = {
1271952,
},
["Convergência Elemental"] = {
1271953,
},
["Desgraça"] = {
1272973,
},
["Potencialização do Crepúsculo"] = {
1286699,
1322318,
},
["Laceração Espectral"] = {
1288462,
},
["[DNT] Shadow Bolt Visual"] = {
1288793,
},
["Gêiser Sombrio"] = {
1289431,
1289433,
},
["Mente Torturada"] = {
1289435,
},
["Podridão Florescente"] = {
1289531,
1289532,
},
["Maldição de Sidermar"] = {
1292602,
},
["Olho de Murloc Amaldiçoado"] = {
1292675,
},
["Fetiche Macabro"] = {
1293308,
},
["Marca Demoníaca"] = {
1293696,
1293697,
},
["Brumazela"] = {
1293928,
},
["Singularidade"] = {
1293989,
1293991,
},
["Açoite de Sombra"] = {
1294431,
},
["Último Suspiro de Theka"] = {
1294626,
},
["Sufusão Umbrática"] = {
1294692,
},
["Poço Gravitacional"] = {
1294928,
},
["Deslocamento Transdimensional"] = {
1296330,
},
["Zephras Cosmetic Vortex"] = {
1296344,
},
["Drenagem Necrópila"] = {
1299735,
},
["Surto de Ossomorte"] = {
1299746,
},
["Essência Encadeada"] = {
1300241,
},
["Umbraluna"] = {
1300437,
},
["Pavor Incapacitante"] = {
1300784,
},
["Conjurar Enxame"] = {
1302760,
},
["Previsão Sombria do Malaby de Agilidade"] = {
1304780,
},
["Maldição do Crepúsculo"] = {
1305819,
},
["Baluarte das Estações Perdidas"] = {
1306678,
1306679,
},
["Rasgo na Alma"] = {
1307288,
},
["Presa Esquerda de Umbrinoth"] = {
1309321,
},
["Presa Direita de Umbrinoth"] = {
1309323,
},
["Guincho Ensurdecedor"] = {
1309823,
},
["Açoite do Cavalgante Negro"] = {
1315077,
1330858,
},
["DpT Passivo"] = {
1315859,
},
["Destruição"] = {
1316697,
},
["Emblema Dracônico Infuso"] = {
1318930,
},
["Modificar Chance de Acerto de Feitiço da Criatura"] = {
1319206,
},
["Modificar Aceleração da Criatura"] = {
1319446,
},
["Recomposição de Podridão"] = {
1321586,
},
["Picador de Cadáveres"] = {
1322305,
},
["Inspiração Sombria"] = {
1326168,
},
["Correntes de Hogger"] = {
1326548,
1326550,
},
["Converter"] = {
1280259,
},
["Infusão Sombria"] = {
1280262,
1280265,
},
["Uivo Assustador"] = {
1282071,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
