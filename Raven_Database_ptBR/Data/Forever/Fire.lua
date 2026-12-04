local _, database = ...
if database.expansion ~= "Forever" or database.spellDataLoaded then return end

local spells = {
["Bola de Fogo"] = {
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
["Escudo do Fogo"] = {
134,
11966,
11968,
13376,
18268,
18968,
19626,
19627,
},
["Escudo de Fogo II"] = {
184,
},
["Caminho de Fogo Gatilho (DNC)"] = {
269,
},
["Imolação"] = {
348,
4436,
9034,
9275,
11665,
11667,
11668,
11962,
11984,
12742,
12743,
12744,
15505,
15506,
15570,
15661,
15732,
15733,
17883,
18542,
19483,
20153,
20294,
20787,
20800,
20826,
460341,
1219389,
1219425,
1222930,
1222931,
1222933,
1235317,
1282590,
},
["Impacto Derretido"] = {
15040,
15095,
425339,
},
["Resistência ao Fogo"] = {
27533,
28765,
1215509,
},
["Proteção contra Fogo"] = {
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
["Drenar Vida"] = {
462221,
},
["Seta de Fogo II"] = {
690,
},
["Evocar Emissário do Caos"] = {
1322007,
},
["Seta de Fogo"] = {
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
["Fogo do Inferno"] = {
711,
1949,
11683,
11684,
},
["Cajado de Fogo"] = {
749,
},
["Cajado de Fogo II"] = {
753,
},
["Elemental do Fogo"] = {
895,
},
["Efeito da Pedra de Fogo Inferior"] = {
1054,
},
["Seta de Fogo III"] = {
1084,
},
["Seta de Fogo IV"] = {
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
["Fogo do Inferno II"] = {
1124,
},
["Resistir ao Fogo"] = {
15123,
},
["Espírito Arcano II"] = {
1450,
},
["Espírito Arcano III"] = {
1451,
},
["Espírito Arcano IV"] = {
1452,
},
["Espírito Arcano V"] = {
1453,
},
["Sinalizador"] = {
462482,
462542,
462545,
462547,
},
["Cajado de Fogo III"] = {
1920,
},
["Cajado de Fogo IV"] = {
1921,
},
["Cajado de Fogo V"] = {
1922,
},
["Totem Calcinante"] = {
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
["Golpe Flamejante"] = {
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
["Impacto de Fogo"] = {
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
["Golpe Divino"] = {
1231493,
},
["Escudo de Fogo III"] = {
2601,
},
["Escudo de Fogo IV"] = {
2602,
},
["Damage 100 (TEST)"] = {
2653,
},
["Escudo de Fogo"] = {
2947,
8316,
8317,
11351,
11770,
11771,
13377,
},
["Calcinar"] = {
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
1291570,
},
["Fogo do Inferno III"] = {
2951,
},
["Disparo de Fogo"] = {
3011,
6979,
6980,
},
["Efeito do Escudo Ígneo"] = {
3052,
},
["Efeito do Escudo Ígneo II"] = {
3053,
},
["Efeito do Escudo Ígneo III"] = {
3054,
},
["Efeito do Escudo Ígneo IV"] = {
3055,
},
["Kev"] = {
3121,
},
["Explodir Detonador"] = {
3204,
},
["Incendiar"] = {
3261,
412538,
412545,
1234540,
},
["Açoite Flamejante"] = {
3356,
18543,
18958,
27655,
462386,
},
["Estouro da Tocha"] = {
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
["Bomba da Camarilha"] = {
3718,
},
["Explosão da Bomba de Proximidade"] = {
3822,
},
["Dinamite Granulosa"] = {
8333,
9002,
9003,
9004,
9009,
},
["Ovelha Explosiva"] = {
4050,
1236268,
},
["Detonação"] = {
4043,
9435,
11815,
25099,
436694,
1231313,
},
["Bala de Canhão"] = {
4170,
},
["Chuva de Fogo"] = {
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
["Teleporte"] = {
20534,
20618,
},
["Sopro Calcinante"] = {
5010,
},
["Chamas Vivas"] = {
5113,
},
["Derreter Minério"] = {
5159,
},
["Metal Derretido"] = {
5213,
},
["Explosão"] = {
20038,
20476,
27745,
461099,
462401,
465155,
465727,
1220830,
1231607,
},
["Efeito da Lâmina Fanática"] = {
5263,
},
["Dor Lancinante"] = {
5676,
17919,
17920,
17921,
17922,
17923,
},
["Queima da Tocha"] = {
5679,
},
["Efeito do Fogo do Inferno"] = {
5857,
11681,
11682,
},
["Disparo do Canhão dos Mares do Sul"] = {
6252,
},
["Arremesso de Tocha"] = {
6257,
},
["Encantamento de Fogo"] = {
6295,
},
["Labareda Abrasadora"] = {
6297,
},
["Estouro Flamejante"] = {
6305,
464558,
},
["Explosão Polimórfica"] = {
6345,
},
["Fogo d'Alma"] = {
6353,
17924,
},
["Criar Pedra de Fogo"] = {
6366,
17951,
17952,
17953,
},
["Teleporte de Ashcrombe"] = {
6422,
15742,
},
["Explosão do Minerador Descarnado"] = {
6469,
},
["LeCraft Test Spell"] = {
6560,
},
["Explodir Carroça"] = {
6636,
},
["Disparo Perfurante"] = {
6685,
},
["Aguilhão Flamejante"] = {
6725,
8814,
},
["Silêncio"] = {
1224125,
},
["Tiro Explosivo"] = {
15495,
1213269,
},
["Barril Explode"] = {
7082,
},
["Impacto Flamejante"] = {
7101,
},
["Proteção Ígnea"] = {
7230,
7231,
7232,
7234,
},
["Immolate Cumulative (TEST)"] = {
7288,
},
["Brilho Ígneo"] = {
1233832,
1233842,
1234862,
1234864,
1236879,
},
["Dinamite de Minas Mortas"] = {
7395,
},
["Explodir"] = {
25698,
25699,
26059,
},
["Golpe Ígneo"] = {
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
["Carapaça do Inferno"] = {
7739,
},
["Lâmina de Chamas"] = {
7806,
7807,
7808,
},
["Dádiva de Ragnaros"] = {
7891,
},
["Tiro Detonador"] = {
7896,
},
["Chamas"] = {
7897,
12796,
15643,
19628,
29115,
426311,
1252794,
},
["calor"] = {
7902,
},
["Arremessar Dinamite"] = {
7978,
1291692,
1236269,
1294260,
},
["Queimadura em Área"] = {
8000,
},
["Arma de Labaredas"] = {
8024,
8027,
8030,
16339,
16341,
16342,
461634,
},
["Ativação da Arma de Labaredas"] = {
8026,
8028,
8029,
10445,
16343,
16344,
},
["Choque Flamejante"] = {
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
["Totem de Resistência ao Gelo"] = {
8181,
10478,
10479,
},
["Totem de Magma"] = {
8187,
8190,
10579,
10580,
10581,
10585,
10586,
10587,
},
["Totem de Magma Passivo"] = {
8188,
10582,
10583,
10584,
},
["Totem de Labaredas"] = {
8227,
8230,
8249,
8250,
10521,
10526,
15036,
16387,
},
["Ativação do Totem de Labaredas"] = {
8248,
8253,
10523,
16389,
},
["Totem de Jorro de Lava"] = {
8264,
8265,
1302351,
1302352,
},
["Totem de Jorro de Lava Passivo"] = {
8266,
},
["Explosão Fora do Tempo de Dinamite Taca-fácil"] = {
8332,
23001,
},
["Nova de Fogo"] = {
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
["Tenacidade Ardente"] = {
8383,
},
["Acidente com Cequatrum Grande"] = {
8510,
},
["Acidente com Cequatrum Pequeno"] = {
8511,
},
["Dinamite"] = {
8800,
},
["Bomba"] = {
8858,
9143,
22334,
1318061,
},
["Sopro Flamejante"] = {
8873,
9573,
16390,
16396,
17294,
18435,
20712,
23461,
469259,
470016,
470017,
470018,
470026,
},
["Defeito das Botas-foguete"] = {
8893,
},
["Amplificar Chamas"] = {
9482,
},
["Chamas Calcinantes"] = {
9552,
},
["Golpes Flamejantes"] = {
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
["Autodetonação"] = {
9575,
},
["Torre Défias II"] = {
9773,
},
["Torre Défias III"] = {
9779,
},
["Autodestruição"] = {
9874,
9879,
},
["Golpe de Labaredas"] = {
10444,
16368,
29469,
29470,
},
["Implosão"] = {
10451,
},
["Spray de Chamas"] = {
10733,
441449,
},
["Estilhaçar Alma"] = {
10771,
},
["Chamas do Caos"] = {
10854,
},
["Evocar Brasas"] = {
10869,
},
["Evocar Serviçal Incandescente"] = {
10870,
},
["Cuspe de Chamas"] = {
11021,
},
["Catalisador"] = {
11069,
},
["Alma Ardente"] = {
11083,
},
["Arremesso Flamejante"] = {
11100,
},
["Impacto"] = {
11103,
12355,
1239832,
},
["Onda de Impacto"] = {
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
["Massa Crítica"] = {
11115,
},
["Poder de Fogo"] = {
11124,
},
["Combustão"] = {
11129,
28682,
412286,
1293228,
},
["Ignimpacto"] = {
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
["Deslocamento de Barata"] = {
11391,
},
["Queima de Arquivo"] = {
11481,
},
["Salva de Bolas de Fogo"] = {
11988,
11989,
15243,
15285,
16250,
17203,
22425,
23512,
364895,
462398,
464592,
1222546,
1269457,
},
["Bafo de Onça"] = {
12278,
},
["Chama de Hakkar"] = {
12354,
},
["Morteiro Goblínico"] = {
13238,
},
["Capacete-foguete Goblínico"] = {
13821,
},
["Javiltusco"] = {
12896,
},
["Visual da Aura de Fumaça"] = {
12898,
},
["Pistola Dragônica Goblínica"] = {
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
["Recarregar Explodir"] = {
13239,
},
["Explosão Defeituosa"] = {
13261,
},
["Defeito"] = {
13319,
},
["Tocha"] = {
13381,
13382,
23202,
},
["Flamejade"] = {
13578,
},
["Resistência - Fogo"] = {
13652,
1248239,
},
["Armadilha Imolante"] = {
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
["Armadilha Explosiva"] = {
13812,
13813,
14314,
14315,
14316,
14317,
},
["Borrifo de Magma"] = {
13879,
13880,
23378,
23379,
},
["Evocar Prole de Bael'Gar"] = {
13895,
},
["Arma Ígnea"] = {
13897,
},
["Tempestade de Fogo"] = {
13899,
},
["Estouro Abrasador"] = {
13900,
15668,
1294482,
},
["Piche Ardente"] = {
14796,
14797,
1228495,
},
["Fogo Sagrado"] = {
17140,
17141,
17142,
18165,
18167,
23860,
},
["Totem Chamuscante"] = {
15038,
},
["Marca de Chamas"] = {
15128,
25050,
1331324,
},
["Gota de Chamas"] = {
15529,
15538,
},
["Canhão de Chamas"] = {
15575,
},
["Avatar de Chamas"] = {
15636,
},
["Visual do Ataque Flamejante"] = {
15650,
},
["Efeito do Visual do Ataque Flamejante"] = {
15651,
},
["Quebrachamas"] = {
15743,
},
["Totem da Chama Lunar"] = {
15787,
},
["Chama Lunar"] = {
15789,
},
["Chili Bafo de Dragão"] = {
15851,
},
["Totem dos Golpes Flamejantes"] = {
15867,
},
["Visual de Imolar Passivo"] = {
16003,
},
["Maldição dos Temerários"] = {
16071,
},
["Cadáver Assolado Ardente"] = {
16146,
},
["Carne Ardente"] = {
16147,
},
["Lava"] = {
16455,
1313252,
},
["Visgo"] = {
16456,
},
["Bomba de Atordoamento"] = {
16497,
},
["Ira Chamejante"] = {
16560,
461152,
461153,
},
["Chamas de Shahram"] = {
16596,
},
["Fumaça"] = {
466647,
},
["Rompechamas"] = {
16785,
},
["Conflagração"] = {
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
["Fúria Carmesim"] = {
16843,
16844,
},
["Labareda"] = {
23972,
},
["Sopro"] = {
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
["Escaldo"] = {
17276,
},
["Disparo de Canhão"] = {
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
["Ventos Ardentes"] = {
17293,
},
["Fundir Ossos"] = {
17445,
},
["Mão de Thaurissan"] = {
17492,
},
["Acender"] = {
17667,
},
["Erupção"] = {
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
["Ataque da Pedra de Fogo Inferior"] = {
17809,
},
["Reduzir Custo de Mana - Fogo"] = {
17904,
},
["Ataque da Pedra de Fogo"] = {
17933,
},
["Ataque da Pedra de Fogo Maior"] = {
17934,
},
["Ataque da Pedra de Fogo Elevada"] = {
17935,
},
["Efeito da Pedra de Fogo"] = {
17936,
},
["Efeito da Pedra de Fogo Maior"] = {
17940,
},
["Efeito da Pedra de Fogo Elevada"] = {
17942,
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
["Apocalipse"] = {
18096,
},
["Consequência"] = {
18118,
},
["Adrenalina Ardente"] = {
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
["Manto de Fogo"] = {
18374,
},
["Superaceleração"] = {
1308733,
},
["Sombra Abrasante"] = {
18789,
},
["Diablo"] = {
18874,
},
["Efeito Simulado de Inferno"] = {
18947,
},
["Panda"] = {
19231,
},
["Explosão do Fumaça"] = {
19237,
},
["Escarro de Lava"] = {
19272,
21333,
444678,
444681,
},
["Chamas Cauterizantes"] = {
19366,
},
["Calor Definhante"] = {
19367,
},
["Queimadura da Alma"] = {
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
["Cuspe de Magma"] = {
19449,
19450,
460848,
461144,
461146,
},
["Grilhões de Magma"] = {
19496,
},
["Cone de Fogo"] = {
19630,
},
["Derreter Armadura"] = {
19631,
460890,
},
["Flor de Fogo"] = {
19637,
},
["Barragem Piroclasta"] = {
19641,
462395,
},
["Incendiar Mana"] = {
19659,
19665,
},
["Fogo Elemental"] = {
20564,
},
["Evocar Ragnaros"] = {
19774,
},
["Inspirar"] = {
19779,
},
["Mão de Ragnaros"] = {
19780,
},
["Lança Flamejante"] = {
19781,
461139,
461142,
461143,
461189,
1236884,
},
["Aniquilar"] = {
19811,
},
["Visual de Nova de Fogo"] = {
19823,
},
["Curar Ragnaros"] = {
19952,
},
["Chamas Devoradoras"] = {
20019,
20021,
},
["Efeito de Explodir Orbe"] = {
20037,
},
["Bomba Viva"] = {
20475,
400613,
400614,
461090,
461105,
462402,
465725,
},
["Armagedom"] = {
20479,
461123,
461863,
},
["Grande Erupção"] = {
20483,
},
["Calor Intenso"] = {
20532,
20533,
20676,
21155,
1309071,
1309072,
},
["Bomba Divertida"] = {
20547,
},
["Impacto de Magma"] = {
20565,
},
["Ira de Ragnaros"] = {
20566,
},
["Emersão de Ragnaros"] = {
20568,
},
["Chamas Superaquecidas"] = {
20570,
},
["Flecha Calcinante"] = {
20688,
429821,
},
["Angústia da Separação"] = {
21095,
23492,
},
["Estouro de Lava"] = {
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
["Ataque de Bomba de Atordoamento"] = {
21188,
},
["Fusão de Armadura do Retalhador"] = {
21559,
},
["Derreter Arma"] = {
21387,
21388,
},
["Incêndio Crescente"] = {
21650,
},
["Escudo de Lava"] = {
21857,
21858,
},
["Testing Totem"] = {
22047,
},
["Testing Totem Passive"] = {
22049,
},
["Chão Quente"] = {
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
["Aura Supressora"] = {
22247,
367427,
},
["Poder da Linhagem: Vermelho"] = {
22284,
22558,
},
["Poder da Linhagem: Preto"] = {
22312,
22560,
},
["Aura de Chamas"] = {
22436,
},
["Marca de Detonação"] = {
22438,
22439,
},
["Chamas Crescentes"] = {
22442,
1275553,
},
["Impacto da Mina Terrestre"] = {
22498,
},
["Chama Sombria"] = {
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
1219429,
1228049,
},
["Apo Mekhanes Theos"] = {
22694,
},
["Efeito de Inferno"] = {
22703,
},
["Vulnerabilidade ao Fogo"] = {
22959,
},
["Chamas Calorosas"] = {
23040,
},
["Suplício da Linhagem: Vermelho"] = {
23155,
23168,
},
["Aura de Vela Ritual"] = {
23226,
},
["Incendiar Carne"] = {
23315,
23316,
1234347,
},
["Totem Corrompido de Nova de Fogo"] = {
23419,
},
["Defeito de Transportador"] = {
23449,
},
["Dano da Grande Fogueira"] = {
23485,
},
["scaler test"] = {
23618,
},
["Arremessar Fogo Líquido"] = {
23970,
},
["Evocar Fogo Líquido"] = {
23971,
},
["Mistura Instável"] = {
24024,
},
["Sangue Corrompido"] = {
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
["Fogovil"] = {
24530,
},
["Nevoeiro Onírico"] = {
367723,
},
["Punição Abissal"] = {
24803,
},
["Fogo Infernal"] = {
24826,
},
["Murloquinho"] = {
24984,
},
["Ruptura de Espírito"] = {
25002,
},
["Morteiro"] = {
25003,
},
["Arremessar Objeto de Pesadelo"] = {
25004,
},
["Ativar Torreta de Metralhadora"] = {
25026,
},
["Lança-chamas"] = {
25027,
25029,
1223461,
1223462,
},
["Resistência – Resistência Maior ao Fogo"] = {
25068,
},
["Resistência – Resistência Maior à Natureza"] = {
25069,
},
["Dança do Murloquinho"] = {
25165,
},
["Tumba Gélida"] = {
367718,
},
["Fiery Death DND"] = {
25170,
},
["Fraqueza Ígnea"] = {
25177,
},
["Fraqueza Gélida"] = {
25178,
},
["Poder de Fogo Maior"] = {
26276,
},
["Fragmento da Estrela Caída"] = {
1214223,
},
["Maldição do Senhor Elemental"] = {
26977,
},
["Totem de Nova de Fogo"] = {
27623,
},
["Mina Terrestre Periódico"] = {
27999,
},
["Gatilho de Mina Terrestre"] = {
28000,
},
["Surto de Poder"] = {
415100,
},
["Visual do Relâmpago de Tádius"] = {
28136,
},
["Toque do Flamichoque"] = {
28329,
},
["Revanche do Flamichoque"] = {
28323,
},
["Visual de Flamichoque – Imolação"] = {
28330,
},
["Chamas Purificadoras"] = {
28859,
29137,
},
["Fogo da Retidão"] = {
28882,
1228267,
},
["Domínio dos Elementos"] = {
29074,
},
["Bebida Fogosa do Festival"] = {
29221,
},
["Bafo de ONça do Feriado, Efeito"] = {
29387,
},
["Bafo de Onça do Feriado, Efeito (PNJ)"] = {
29403,
},
["Bafo de Onça do Feriado, Condicional (PNJ)"] = {
29421,
},
["TEST Scorch"] = {
29515,
},
["Damage Bonfire (DND)"] = {
29831,
},
["Morteiro Picante"] = {
31364,
},
["Ajudante Mergulhe"] = {
42598,
},
["Você é um Zumbi!"] = {
43869,
},
["Morte do Zumbi"] = {
61454,
},
["Chamado dos Elementos"] = {
66842,
},
["Chamado dos Antepassados"] = {
66843,
},
["Chamado dos Espíritos"] = {
66844,
},
["Agitação Vulcânica"] = {
1236152,
1236157,
},
["Evocar Cão-magma"] = {
461266,
},
["Precipitação Viva"] = {
364820,
364842,
461098,
461103,
},
["Chamar Meteoro"] = {
364847,
},
["Rain of Fire"] = {
365100,
365128,
},
["Seta Rubi"] = {
366831,
},
["Sopro Rubi"] = {
366907,
366908,
366910,
367840,
},
["Chamas Rubi"] = {
366909,
},
["Fogo"] = {
1290047,
},
["Arremessar Tocha"] = {
1231297,
},
["Área em Chamas"] = {
367686,
367688,
367692,
367717,
},
["Seta de Chama Sombria"] = {
367708,
367710,
},
["Disparo Corrompido"] = {
367890,
},
["Destruir Dispositivo de Supressão"] = {
368156,
},
["Marca da Chama"] = {
368520,
},
["Superaquecimento"] = {
436743,
},
["Aquecendo"] = {
400624,
400625,
},
["Seta de Fogofrio"] = {
401502,
1237312,
1237313,
},
["Chama Viva"] = {
401556,
401558,
},
["Proteção Avançada"] = {
412115,
428738,
},
["Aplicando Calor"] = {
401981,
469865,
},
["Seta do Caos"] = {
403629,
},
["Lago de Fogo"] = {
403650,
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
["Chuva Torrencial"] = {
405360,
},
["Açoite de Lava"] = {
408507,
},
["Poder Mágico"] = {
412322,
},
["Fogo Solar"] = {
1280669,
},
["Totem Corrompido de Fúria Derretida"] = {
414791,
414900,
414901,
419636,
},
["Fúria Derretida Corrompida"] = {
414907,
414908,
},
["Destreza Mental"] = {
415140,
},
["Queimadura"] = {
454042,
},
["Pesadelo Rastejante"] = {
420850,
420861,
},
["Torta Malevolente"] = {
421268,
421276,
},
["Estouro Indiscriminado"] = {
423253,
},
["Preservação Cronostática"] = {
436516,
436517,
443369,
},
["Verificar Dano de Fogo"] = {
425225,
},
["Em chamas"] = {
425226,
},
["Pelagem Embaraçada Sebosa"] = {
425893,
},
["Invocação"] = {
426245,
426331,
},
["Aura de Imolação"] = {
427725,
427726,
461053,
461054,
469357,
1219390,
1234545,
},
["Armadura Derretida"] = {
428741,
428743,
},
["Seta Incendiária"] = {
428878,
},
["Sacrifício Ritual"] = {
432106,
},
["Engano Piromântico"] = {
435205,
},
["Engano Piromântico (Absorção de Gelo)"] = {
435206,
},
["Desmantelar"] = {
435467,
},
["Impacto Infernal"] = {
436479,
1222774,
},
["Protocolo de Defesa: Tchau"] = {
436534,
},
["Sopro de Fogo de Rebimboca"] = {
436817,
},
["Brasas de Escória"] = {
436822,
436823,
},
["Enxame Carniceiro"] = {
460759,
460760,
462999,
},
["Evocar Infernal"] = {
437933,
1231906,
1328069,
},
["Presença Infernal"] = {
437840,
1231897,
},
["Soco de Fogo de Rebimboca"] = {
438683,
438704,
439154,
},
["Fogo de Rebimboca"] = {
438710,
440014,
441281,
},
["Bomba Incendiária"] = {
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
["Desmanchar"] = {
442206,
},
["Dizimação"] = {
440870,
440873,
},
["Marca do Caos"] = {
440895,
},
["Laço Infernal"] = {
1312052,
},
["Trecho de Fogo"] = {
445552,
469622,
},
["Em Chamas!"] = {
445555,
469624,
1234825,
},
["Sonhos Ressequidos"] = {
446639,
},
["Olhar Calcinante"] = {
446702,
},
["Bênção do Fogo"] = {
453085,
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
["Nobre"] = {
456400,
},
["Transe do Fogo"] = {
457558,
},
["Fogo d'Alma!"] = {
457643,
},
["Tim's Test Fireball"] = {
458819,
},
["Calor Sufocante"] = {
461346,
},
["Defeito de Reimplantador"] = {
459164,
},
["Devastação do Destruidor"] = {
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
["Nova Etérea"] = {
460401,
},
["Injeção de Querosene"] = {
462258,
462260,
},
["Talha-caos"] = {
460408,
},
["Coração de Brasas"] = {
462687,
},
["Paredão de Fogo"] = {
461022,
},
["Archote Enraivecido"] = {
461056,
},
["Grilhões Calcinantes"] = {
461874,
461875,
461888,
},
["Resistência - Coroação Hidraxiana"] = {
461127,
},
["Poço de Magma"] = {
461133,
461140,
},
["Erupção!"] = {
461203,
461205,
462569,
},
["O Núcleo Derretido"] = {
461228,
461230,
},
["Fúria da Chama Sombria"] = {
461252,
},
["S03 - Núcleo Derretido - Alternar Aura de Resistência ao Fogo"] = {
461283,
},
["Totem do Fogo em Fúria"] = {
461297,
},
["Serviçal de Chamas e Escamas"] = {
464591,
},
["Feridas Fulgurantes"] = {
466195,
},
["Kris's Test Spell"] = {
467055,
},
["Caos"] = {
467345,
},
["Crepúsculo"] = {
467361,
},
["Fogo Indômito"] = {
467489,
},
["Golpe Cruel"] = {
468076,
},
["Salva de Fogo"] = {
469055,
},
["Salva de Raios"] = {
469058,
},
["Raio Prismático"] = {
469059,
},
["Deleite de Diabrete"] = {
469222,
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
["Armadilha de Areia Explosiva"] = {
473496,
},
["Em Chamas"] = {
1213915,
1213916,
1221325,
1231301,
1298896,
},
["Fio Obsidiano"] = {
1213941,
1214069,
1214115,
},
["Testar Tocha"] = {
1217158,
},
["Calor Intolerável"] = {
1217775,
1217868,
},
["Redemoinho Flamejante"] = {
1219387,
1219388,
},
["Atração dos Malditos"] = {
1219420,
},
["Sopro do Dragão"] = {
1220410,
1220411,
},
["Espiral Flamejante"] = {
1220431,
1220441,
1220829,
},
["Teias Ardentes"] = {
1222097,
},
["Orbe Incendiário"] = {
1222702,
1222709,
1222771,
},
["Colisão Incendiária"] = {
1222775,
1222776,
1222777,
},
["Luz"] = {
1222932,
1222950,
},
["Restos Ígneos"] = {
1222938,
1222939,
1222941,
},
["Pedregulho Incendiário"] = {
1222943,
},
["Pedregulho Derretido"] = {
1222944,
},
["Restos Incandescentes"] = {
1222945,
1230998,
1231000,
},
["Catástrofe"] = {
1225972,
},
["Queimar"] = {
1227180,
},
["Cápsula Explosiva"] = {
1228165,
1228170,
1228339,
1228444,
1228457,
1228467,
1228493,
},
["Óleo Incandescente"] = {
1228503,
1228509,
},
["Chama Íntegra"] = {
1229226,
},
["Conflagração Divina"] = {
1229372,
1229397,
},
["Pena de Morte"] = {
1229508,
},
["Ira da Cruzada"] = {
1230145,
},
["Incandescer"] = {
1230242,
},
["Luz Agonizante"] = {
1230270,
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
["Erupção Ígnea"] = {
1230637,
},
["Chama Sangrenta"] = {
1230716,
1230809,
},
["Armamentos Incandescentes"] = {
1230990,
1235322,
},
["Ataque Imbuído"] = {
1230996,
1235321,
},
["Decomposição Incandescente"] = {
1230997,
},
["Bacia Derretida"] = {
1231133,
1231282,
1231376,
},
["Sopro da Mantícora"] = {
1231248,
1231249,
},
["Brandir Tocha"] = {
1231293,
},
["Raios Divinos"] = {
1231487,
},
["Marca Divina"] = {
1231500,
},
["Ponto de Fusão"] = {
1231561,
},
["Rastro de Cinzas"] = {
1231618,
1231654,
},
["Chamas da Vermelha"] = {
1231625,
},
["Flechas Escarlates"] = {
1231669,
},
["Combate de Morteiros"] = {
1231703,
1231704,
1231707,
1233016,
},
["Sopro Maculado"] = {
1231993,
},
["Emanação Escaldante"] = {
1232018,
},
["Archote Carmesim"] = {
1232097,
1237171,
},
["Ambição"] = {
1232043,
},
["Caladbolg"] = {
1232323,
1232326,
1232718,
},
["Salva Radiante"] = {
1232761,
},
["Granizo"] = {
1232764,
},
["Flecha Escarlate"] = {
1232840,
},
["Mísseis Radiantes"] = {
1233078,
1233079,
},
["Torrente de Fogo"] = {
1233570,
1233571,
1233625,
},
["Garra Escarlate"] = {
1233847,
},
["Casco Explosivo"] = {
1237323,
1237324,
},
["Madeira Vil"] = {
1240694,
1240707,
},
["Estouro Solar"] = {
1242871,
},
["Esmagamento Fumegante"] = {
1243974,
},
["Setas Flamejantes"] = {
1244896,
},
["Rugido Flamejante"] = {
1245130,
},
["Célula de Combustível Instável"] = {
1251362,
},
["Erro de Disparo"] = {
1251364,
},
["Secando"] = {
1251791,
},
["Bafo Imundo"] = {
1297653,
},
["Detonação Violenta"] = {
1254518,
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
["Queimar Graveto"] = {
1260464,
},
["Pondo Fogo em Coisas"] = {
1260618,
},
["MRN Test Spell"] = {
1265376,
},
["Colisão Flamejante"] = {
1269434,
},
["Encantado"] = {
1270781,
},
["Cristal de Canalização"] = {
1285835,
},
["Calor"] = {
1289378,
},
["Evocar Assistente Ígneo"] = {
1291218,
},
["Pó Explosivo Cequatrum"] = {
1291346,
},
["Arroto de Fogo"] = {
1291662,
},
["Golpe da Hidra"] = {
1292738,
},
["Tortura"] = {
1293429,
},
["Torturado"] = {
1293451,
},
["Marca Demoníaca"] = {
1293696,
1293698,
},
["Lâmina Ardente"] = {
1294269,
},
["Armamentos Ígneos"] = {
1294270,
},
["Incinerador"] = {
1294537,
},
["Robô Entregador de Visteterna"] = {
1295633,
},
["Erupção de Lava"] = {
1297431,
},
["Nova de Impacto"] = {
1298428,
},
["Incendiar Arma"] = {
1298437,
1298438,
},
["Fragmento Rúnico Explosivo"] = {
1298856,
1299013,
1299048,
},
["Queimadura do Gelo"] = {
1300130,
},
["Ignição"] = {
1300782,
},
["Inflamável"] = {
1301928,
},
["Canalizar as Chamas"] = {
1302347,
},
["Baluarte das Estações Perdidas"] = {
1306675,
},
["Yjn'raathma, a Espada do Vento Interrompido"] = {
1306934,
},
["Presa Esquerda de Umbrinoth"] = {
1309321,
},
["Presa Direita de Umbrinoth"] = {
1309323,
},
["Labareda Renovadora"] = {
1314415,
},
["DpT Passivo"] = {
1315859,
},
["Bomba Pequena"] = {
1318031,
},
["Bomba Grande"] = {
1318068,
},
["Bomba Imensa"] = {
1318121,
},
["Modificar Chance de Acerto de Feitiço da Criatura"] = {
1319206,
},
["Modificar Aceleração da Criatura"] = {
1319446,
},
["Evocar Ajudante de Fogo"] = {
1267194,
},
["Escamas Causticantes"] = {
1271604,
},
["Garras de Fogo"] = {
1287756,
},
["Energizado"] = {
1290510,
1290511,
1290512,
1290513,
},
["Calor Irradiante"] = {
1310266,
1310267,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
