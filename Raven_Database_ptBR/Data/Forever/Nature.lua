local _, database = ...
if database.expansion ~= "Forever" or database.spellDataLoaded then return end

local spells = {
["Word of Recall (OLD)"] = {
1,
},
["Word of Mass Recall (OLD)"] = {
3,
},
["Rapidez"] = {
11,
},
["Zone Recall (OLD)"] = {
50,
},
["Invisibilidade Inferior"] = {
12845,
},
["Respiração Aquática"] = {
16881,
51244,
},
["Curar Ajudante"] = {
136,
3111,
3661,
3662,
13542,
13543,
13544,
},
["Polimorfia: Galinha"] = {
228,
},
["Escudo de Raios"] = {
8134,
8788,
10431,
10432,
12550,
13585,
15507,
19514,
20545,
23551,
23552,
25020,
26363,
26364,
26365,
26366,
26367,
26369,
26370,
26545,
27635,
432143,
432144,
432145,
432146,
432147,
432148,
432149,
466739,
470743,
470744,
470745,
470746,
470748,
470749,
470753,
1213479,
1270462,
},
["Onda Curativa"] = {
331,
1282611,
8005,
10395,
10396,
11986,
12491,
12492,
15982,
26097,
411210,
411220,
411239,
438019,
438338,
438339,
450603,
1227108,
1289998,
1283422,
1283680,
},
["Raízes Enredantes"] = {
11922,
12747,
19970,
19971,
19972,
19973,
19974,
19975,
20654,
20699,
21331,
22127,
22415,
22800,
24648,
26071,
28858,
435991,
460690,
1213253,
1263640,
1294112,
1303308,
1316480,
1320095,
},
["Provocar"] = {
28140,
},
["Expurgar"] = {
8012,
25756,
27626,
462667,
},
["Escudo da Terra"] = {
379,
974,
408514,
408519,
},
["Raio"] = {
1283421,
6041,
8246,
9532,
10391,
10392,
12167,
14109,
15207,
15208,
15234,
15801,
16782,
18979,
18980,
20295,
20802,
20805,
20824,
22414,
26098,
370156,
408439,
408440,
408441,
408442,
408443,
408472,
408473,
408474,
408475,
408477,
411282,
411284,
434838,
450602,
466740,
467366,
467827,
467829,
467831,
469372,
1244981,
1247998,
1248152,
1271521,
1292879,
1310385,
},
["Cadeia de Raios"] = {
1283681,
930,
2860,
10605,
12058,
15117,
15305,
15659,
16006,
16033,
20831,
22355,
23106,
23206,
24680,
25021,
27567,
28167,
28293,
408479,
408481,
408482,
408484,
429825,
446338,
450601,
465700,
468670,
1213477,
1244396,
1245324,
1257106,
1269904,
1270201,
1303551,
1321196,
1328034,
1291380,
1310513,
},
["Terremoto"] = {
424,
},
["Reabastecer Espírito"] = {
455,
},
["Mente Débil"] = {
457,
},
["Espinhos"] = {
8914,
9756,
9910,
16877,
21335,
21337,
22128,
22351,
22696,
25640,
25777,
438294,
438326,
1213834,
1236308,
1291338,
},
["Deixar Escapar"] = {
474,
},
["Forma de Felino"] = {
27545,
},
["Deixar Escapar II"] = {
507,
},
["Mente Débil II"] = {
509,
},
["Elemental da Terra"] = {
513,
},
["Lobo Fantasma"] = {
415233,
1238640,
},
["Curar Veneno"] = {
8946,
},
["Sede de Sangue II"] = {
553,
},
["Espírito Feral"] = {
555,
},
["Desvanecer"] = {
3648,
},
["Sono"] = {
24004,
24778,
468591,
469146,
},
["Emaranhar"] = {
22994,
1240688,
1259338,
},
["Tranquilidade"] = {
8918,
9862,
9863,
21791,
25817,
367070,
1253568,
1280634,
1324542,
},
["Veneno"] = {
744,
1291301,
11918,
13298,
17183,
17292,
19448,
24097,
25605,
25645,
28158,
28241,
348005,
468475,
},
["Teia"] = {
28991,
1265843,
1265878,
1265880,
1265881,
1265883,
},
["Fogo Feérico"] = {
6950,
9749,
9907,
16498,
20656,
21670,
1288561,
1289452,
},
["Rejuvenescer"] = {
2091,
3627,
8910,
9839,
9840,
9841,
12160,
15981,
20664,
20701,
27532,
417057,
417058,
417059,
417060,
417061,
417062,
417063,
417064,
417065,
417066,
417068,
1226038,
1236307,
1280564,
1308568,
1310499,
1310502,
1317516,
},
["Forma de Árvore"] = {
775,
},
["Satisfação Verdadeira"] = {
785,
2313,
26525,
},
["Imutar Inseto"] = {
802,
},
["Explodir Inseto"] = {
804,
},
["Resistência à Natureza"] = {
10596,
10598,
10599,
27538,
28768,
1215511,
},
["Patuá das Marés"] = {
1317288,
},
["Aceleração II"] = {
839,
},
["Armadura Elemental"] = {
849,
},
["Mente Débil III"] = {
855,
},
["Borrão III"] = {
863,
},
["Deixar Escapar III"] = {
867,
},
["Fúria Elemental"] = {
877,
},
["Bater Carteira"] = {
420535,
},
["Trovoada"] = {
8078,
8147,
8732,
15548,
15588,
23931,
26554,
1213464,
},
["Reabastecer Espírito II"] = {
932,
},
["Espírito Feral II"] = {
968,
},
["Reviver Ajudante"] = {
982,
23499,
439956,
},
["Olhos da Fera"] = {
1002,
},
["Veneno de Retardar II"] = {
1056,
},
["Cura Encadeada"] = {
1064,
10622,
10623,
14900,
15799,
16367,
},
["Marca do Indomado"] = {
8907,
9884,
9885,
16878,
24752,
364163,
1291335,
1310503,
},
["Forma de Urso (Passivo)"] = {
1178,
},
["Garras de Fera"] = {
1179,
},
["Veneno de Retardar"] = {
3332,
1294208,
},
["Intelecto Arcano"] = {
13326,
},
["Tradição das Feras"] = {
1462,
},
["Assustar Fera"] = {
1513,
14326,
14327,
1324506,
1324507,
1324510,
},
["Domar Fera"] = {
1515,
13481,
13535,
411624,
411631,
469277,
469301,
469306,
},
["Redemoinho"] = {
466799,
},
["Onda de Choque"] = {
25425,
},
["Acovardar"] = {
456333,
},
["Garras de Fera II"] = {
1849,
},
["Lampejo"] = {
14514,
21655,
28391,
28401,
29208,
29209,
29210,
29211,
368188,
1236175,
1324299,
1324301,
1326189,
},
["Picada de Serpente"] = {
1978,
13549,
13550,
13551,
13552,
13553,
13554,
13555,
425728,
425729,
425730,
425732,
425733,
425734,
425735,
425736,
425737,
1232979,
1232980,
1232981,
1232982,
1264747,
1287976,
},
["Espírito Ancestral"] = {
20609,
20610,
20776,
20777,
1326619,
},
["Totem de Prisão Terrena"] = {
2484,
15786,
1213480,
},
["Cegar"] = {
2094,
21060,
447563,
1324477,
},
["Efeito de Estase"] = {
2140,
},
["Recomposição"] = {
2147,
},
["Tracking (TEST)"] = {
2361,
},
["Choque"] = {
11084,
11824,
12553,
15236,
15306,
15500,
15605,
16034,
23104,
28099,
429827,
1259652,
1320930,
},
["Raio Efeito Secundário V"] = {
2626,
},
["Hibernar"] = {
2637,
18657,
18658,
},
["Tiro Múltiplo"] = {
1293958,
},
["Veneno Mortal"] = {
2818,
3583,
10022,
13582,
21787,
21788,
434312,
},
["Veneno Mortal II"] = {
2819,
434313,
},
["Esconjurar Morto-vivo"] = {
10326,
19725,
1324543,
1324545,
1324546,
},
["Bear Form (PT) (NYI)"] = {
2882,
},
["Acalmar Animal"] = {
2908,
8955,
9901,
},
["Forma de Felino (Passivo)"] = {
3025,
},
["Forma de Batedor"] = {
3033,
},
["Picada de Víbora"] = {
3034,
14279,
14280,
},
["Picada de Escorpídeo"] = {
3043,
18545,
},
["Aura de Putrefação"] = {
3106,
25818,
25819,
1319792,
},
["Garras de Fera III"] = {
3133,
},
["Comando Frenético"] = {
3136,
},
["Efeito de Abolir Veneno"] = {
3137,
},
["Hidrofobia"] = {
3150,
},
["Sede de Sangue Rápida"] = {
3229,
},
["Sangue Rançoso"] = {
3235,
},
["Nuvem Pestilenta"] = {
12002,
29350,
30122,
},
["Pelego de Musgo"] = {
3288,
8852,
},
["Lodo Negro"] = {
3335,
7279,
},
["Gosma Rançosa"] = {
3338,
},
["Efeito de Gosma Rançosa"] = {
3339,
},
["Veneno Parasitário"] = {
3358,
8382,
1312869,
},
["Veneno Corrosivo"] = {
3396,
24111,
},
["Veneno Debilitante"] = {
3409,
11201,
25809,
},
["Ferida Infectada"] = {
3427,
17230,
29306,
29307,
},
["Rapidez Encantada"] = {
3443,
},
["Lodo"] = {
434433,
434434,
440664,
},
["Teia de Naraxis"] = {
3542,
},
["Infecção Volátil"] = {
3584,
3585,
3586,
3587,
12094,
18149,
18150,
24928,
24929,
450642,
450643,
450644,
1213155,
1213175,
},
["Prisão Terrena"] = {
3600,
1238289,
},
["Fúria de Batalha"] = {
3631,
},
["Nuvem de Veneno"] = {
3815,
23861,
24840,
25198,
},
["Resistência ao Gelo"] = {
8182,
10476,
10477,
},
["Veneno de Aranha"] = {
4940,
},
["Cuspe Venenoso"] = {
4286,
},
["Forma de Urso de Kinelory"] = {
4948,
},
["Efeito da Peçonha Menor de Escorpião"] = {
5105,
},
["Comando de Batalha"] = {
5115,
},
["Aspecto do Guepardo"] = {
5118,
},
["Detonar"] = {
20789,
1269508,
},
["Ira"] = {
5176,
8905,
9739,
9912,
17144,
20698,
21667,
21807,
460671,
462580,
469143,
1213248,
1289451,
1289530,
1316677,
1331071,
},
["Toque de Cura"] = {
5185,
8903,
9758,
9888,
9889,
11431,
20790,
23381,
27527,
426821,
462585,
},
["Ciclone"] = {
1289916,
},
["Arpão Envenenado"] = {
5208,
},
["Polymorph (TEST)"] = {
5254,
},
["Juba Espinhosa"] = {
5280,
},
["Graça de Echeyaki"] = {
5320,
},
["Raiva de Ishamuhale"] = {
5321,
},
["Trovão de Lakota'mani"] = {
5322,
},
["Velocidade de Owatanka"] = {
5323,
},
["Determinação de Anhan Guera"] = {
5324,
},
["Força de Isha Awak"] = {
5325,
},
["Golpe Definhante"] = {
5337,
},
["Raio do Lagarto"] = {
5401,
6255,
15611,
15612,
},
["Efeito de Sergra Espinhonegro"] = {
5407,
},
["Falha do Equilíbrio da Natureza"] = {
5412,
},
["Catalisador Nóxio"] = {
5413,
18151,
},
["Equilíbrio da Natureza"] = {
5414,
},
["Aguilhão Peçonhento"] = {
5416,
8257,
},
["Forma de Viagem (Passiva)"] = {
5419,
},
["Forma Aquática (Passivo)"] = {
5421,
},
["Forma de Urso"] = {
7090,
18309,
19030,
27543,
426694,
},
["Nuvem de Insetos"] = {
5570,
24974,
24975,
24976,
24977,
},
["Vingança do Masca-pinho"] = {
5628,
},
["Torrente Curativa"] = {
5672,
6371,
6372,
10460,
10461,
},
["Fonte de Mana"] = {
5677,
10491,
10493,
10494,
24853,
},
["Totem da Garra de Pedra Passivo"] = {
5728,
6397,
6398,
6399,
10425,
10426,
},
["Efeito do Totem da Garra de Pedra"] = {
5729,
6393,
6394,
6395,
10423,
10424,
},
["Totem da Garra de Pedra"] = {
5730,
6390,
6391,
6392,
10427,
10428,
},
["Veneno Entorpecente"] = {
5760,
25810,
439472,
},
["Camuflagem de Dríade"] = {
5858,
},
["Detonação do Fogo-fátuo"] = {
6237,
447582,
447584,
},
["Remover Dente Sangrento"] = {
6240,
},
["Raio Encadeado"] = {
6254,
14200,
15549,
},
["Mofo Gradativo"] = {
6278,
},
["Borrifo de Ácido"] = {
6306,
},
["Veneno Escorpídeo"] = {
6411,
24583,
24586,
24587,
24640,
},
["Totem de Prisão Terrena Passivo"] = {
6474,
},
["Totem-sentinela"] = {
6495,
},
["Desvanecer Passivo"] = {
6523,
},
["Veneno do Feitor"] = {
6531,
},
["Nuvem Relampejante"] = {
6535,
8293,
19513,
22946,
23105,
24683,
25033,
26550,
434223,
466738,
467280,
470836,
470866,
1269323,
1301404,
},
["Penalidade"] = {
6558,
},
["Golpe Selvagem"] = {
407973,
},
["Maldição de Jin'Zil"] = {
6584,
},
["Veneno de Ação Rápida"] = {
6647,
},
["Silêncio"] = {
6726,
8988,
12528,
18327,
22666,
23207,
26069,
27559,
29943,
30225,
1214273,
1224125,
1304401,
},
["Ventos Envolventes"] = {
6728,
15535,
23103,
25189,
},
["Sede de Sangue"] = {
6742,
16170,
21049,
23951,
24185,
27689,
468408,
1222564,
},
["Veneno Fraco"] = {
6751,
},
["Toxina de Lodo"] = {
6814,
1233884,
},
["Mãos Cobertas de Musgo"] = {
6866,
},
["Efeito Secundário das Mãos Cobertas de Musgo"] = {
6867,
},
["Cair"] = {
6869,
},
["Pés Cobertos de Musgo"] = {
6870,
},
["Efeito Secundário dos Pés Cobertos de Musgo"] = {
6871,
},
["Visgo Infeccioso"] = {
6907,
},
["Força da Natureza"] = {
6913,
21962,
21963,
21964,
447587,
467079,
469142,
1281778,
},
["Cuspe de Peçonha"] = {
6917,
15664,
16552,
16866,
17158,
23862,
24011,
25053,
25497,
27806,
1271513,
1303309,
},
["Fedor Subjugador"] = {
6942,
},
["Decomposição de Força"] = {
6951,
},
["Força Jubafria"] = {
6957,
},
["Barreira de Raios"] = {
6960,
},
["Rajada de Vento"] = {
6982,
},
["Intimidação"] = {
19577,
},
["Saliva Tóxica"] = {
7125,
},
["Proteção Natural"] = {
7250,
7251,
7252,
7253,
},
["Nuvem de Poeira"] = {
7272,
26072,
},
["Pelego de Relâmpago"] = {
7273,
},
["Punhalada Venenosa"] = {
7357,
1283416,
15656,
},
["Garrafa de Veneno"] = {
7365,
22335,
},
["Mordida Infectada"] = {
7367,
16128,
24339,
1290060,
},
["Curar Irmão"] = {
7393,
},
["Odor Pútrido"] = {
7667,
7668,
},
["Explodir"] = {
28433,
},
["Sabedoria de Agamaggan"] = {
7764,
},
["Choque Trovejante"] = {
7803,
},
["Decomposição de Agilidade"] = {
7901,
},
["Toxina Localizada"] = {
7947,
},
["Regeneração Selvagem"] = {
7948,
9616,
},
["Evocar Víbora"] = {
7949,
},
["Cuspe Tóxico"] = {
7951,
19452,
},
["Augurar Azrethoc"] = {
7960,
},
["Aura de Espinhos"] = {
7966,
8148,
1288548,
1330887,
},
["Veneno Retardador"] = {
7992,
14897,
},
["Extração de Poder"] = {
7997,
},
["Cobertura de Fuligem"] = {
7998,
7999,
},
["Onda Curativa Menor"] = {
8004,
8008,
8010,
10466,
10467,
10468,
27624,
},
["Tétano"] = {
8014,
},
["Decomposição do Espírito"] = {
8016,
},
["Arma Trinca-pedra"] = {
8017,
8018,
8019,
10399,
16314,
16315,
16316,
461635,
},
["Forma de Serpente"] = {
8041,
},
["Choque Terreno"] = {
8042,
8044,
8045,
8046,
10412,
10413,
10414,
13281,
13728,
15501,
22885,
23114,
24685,
25025,
26194,
408681,
408683,
408685,
408687,
408688,
408689,
408690,
1220744,
1220746,
1220747,
1220748,
1220749,
1220750,
1220751,
},
["Envigorar"] = {
437999,
},
["Espírito Saudável"] = {
8068,
},
["Totem Litopele"] = {
8071,
8154,
8155,
10406,
10407,
10408,
},
["Litopele"] = {
8072,
8156,
8157,
10403,
10404,
10405,
},
["Totem da Força da Terra"] = {
8075,
8160,
8161,
10442,
},
["Força da Terra"] = {
8076,
8162,
8163,
10441,
25362,
},
["Varicela Silitídea"] = {
8137,
},
["Fungo Mirkfallon"] = {
8138,
},
["Fatiga Febril"] = {
8139,
11964,
18847,
},
["Totem Sísmico"] = {
8143,
},
["Totem Sísmico Passivo"] = {
8145,
},
["Efeito do Totem Sísmico"] = {
8146,
},
["Ruptura Trovejante"] = {
8150,
1271522,
},
["Totem Antiveneno"] = {
8166,
},
["Passivo do Totem Antiveneno"] = {
8167,
},
["Efeito do Totem Antiveneno"] = {
8168,
},
["Totem de Purificação de Doença"] = {
8170,
},
["Efeito do Totem de Purificação de Doença"] = {
8171,
},
["Passivo do Totem de Purificação de Doença"] = {
8172,
},
["Totem de Aterramento"] = {
8177,
8178,
},
["Passivo do Totem de Aterramento"] = {
8179,
},
["Arma de Fúria dos Ventos"] = {
8232,
8233,
8235,
8236,
10484,
10486,
16361,
16362,
439431,
461636,
},
["Ácido Corrosivo"] = {
8245,
23313,
23314,
},
["Toxina Letal"] = {
8256,
},
["Disparo Envenenado"] = {
8275,
8806,
1323656,
},
["Raio em Cadeia"] = {
8292,
11085,
},
["Desfibrilado!"] = {
8338,
23055,
},
["Parasita"] = {
8363,
},
["Agarraterra"] = {
440574,
},
["Vento Veloz"] = {
8385,
},
["Farpas"] = {
8393,
9464,
},
["Raio Bifurcado"] = {
8435,
12549,
20299,
22945,
24682,
25034,
407653,
407667,
407720,
407736,
407745,
},
["Totem de Fúria dos Ventos"] = {
8512,
8515,
10609,
10612,
10613,
10614,
27621,
},
["Impacto de Raios"] = {
8598,
},
["Peste Febril"] = {
8600,
16186,
},
["Vingança"] = {
8602,
25164,
25790,
26331,
27650,
},
["Veneno Instantâneo"] = {
8680,
28428,
},
["Veneno Instantâneo II"] = {
8685,
},
["Veneno Instantâneo III"] = {
8689,
},
["Veneno Entorpecente II"] = {
8692,
},
["Frenesi Profano"] = {
8699,
24672,
27995,
462872,
1303264,
},
["Almíscar Subjugador"] = {
8713,
8714,
},
["Totem da Graça do Ar"] = {
8835,
10627,
},
["Graça do Ar"] = {
8836,
10626,
25360,
},
["Recrescimento"] = {
8938,
8939,
8940,
8941,
9750,
9856,
9857,
9858,
16561,
20665,
22373,
22695,
27637,
436937,
436938,
436939,
436940,
436942,
436943,
436944,
436945,
436946,
},
["Invisibilidade de Aparição Etérea"] = {
9093,
},
["\"Depenado\" Retorna à Forma Humana"] = {
9192,
},
["Poder de Ataque %"] = {
9199,
},
["Criar Sapta"] = {
9200,
},
["\"Depenado\" Retorna à Forma de Galinha"] = {
9220,
},
["Armor Debuff (TEST)"] = {
9234,
},
["Sono Profundo"] = {
437301,
437324,
437410,
437424,
450091,
450092,
1230545,
},
["Aumentar Dano de Fogo 20"] = {
25065,
},
["Aumentar Dano de Gelo 20"] = {
25066,
},
["Aumentar Dano de Sombra 20"] = {
25064,
},
["Aumentar Dano Mágico 13"] = {
9342,
},
["Aumentar Dano Mágico 14"] = {
9343,
},
["Aumentar Dano Mágico 15"] = {
9344,
},
["Aumentar Dano Mágico 16"] = {
9345,
25110,
},
["Aumentar Dano Mágico 18"] = {
9346,
},
["Aumentar Dano Mágico 8"] = {
25109,
},
["Remédio de Tharnariun 1"] = {
9456,
},
["Gosma Corrosiva"] = {
9459,
9460,
},
["Camuflagem do Onin"] = {
9572,
},
["Poção Mágica"] = {
9587,
},
["Cuspe Ácido"] = {
9591,
15653,
20657,
20821,
21059,
24334,
25052,
26050,
28969,
450663,
1215757,
},
["Forma de Urso Hediondo (Passivo)"] = {
9635,
},
["Raio Saltador"] = {
9654,
},
["Radiação"] = {
9769,
9770,
9798,
21862,
},
["Seta Radioativa"] = {
9771,
},
["Irradiado"] = {
9775,
9776,
},
["Toque de Zanzil"] = {
9991,
},
["Empatia de Pedra"] = {
9930,
},
["Toque de Cura de Zanzil"] = {
9999,
},
["Tempestade de Areia"] = {
446388,
449288,
},
["Doença de Campânula Magenta"] = {
10136,
},
["Infecção do Sapofel"] = {
10251,
},
["Dizimar"] = {
28374,
},
["Nuvem Radioativa"] = {
10341,
},
["Arma Trinca-pedra (Passivo)"] = {
10400,
15567,
15568,
15569,
16311,
16312,
16313,
},
["Totem de Resistência à Natureza"] = {
10595,
10600,
10601,
},
["Atraso"] = {
10855,
},
["Desconectado"] = {
10856,
},
["Efeito de Abolir Doença"] = {
10872,
},
["Batida de Asa"] = {
11019,
12882,
442620,
},
["Megavolt"] = {
11082,
},
["Veneno Instantâneo IV"] = {
11335,
},
["Veneno Instantâneo V"] = {
11336,
},
["Veneno Instantâneo VI"] = {
11337,
},
["Veneno Mortal III"] = {
11353,
434314,
},
["Veneno Mortal IV"] = {
11354,
434315,
},
["Dádiva de Arthas"] = {
11374,
},
["Disparo Infeccioso"] = {
11397,
},
["Veneno Entorpecente III"] = {
11398,
},
["Toxina Mortal IV"] = {
11469,
},
["Toxina Mortal III"] = {
11470,
},
["Toxina Mortal II"] = {
11471,
},
["Torre de Lordaeron"] = {
11515,
},
["Toxina Mortal"] = {
11539,
},
["Envenenamento por Radiação"] = {
11638,
},
["Bagata"] = {
11641,
1283409,
16097,
16707,
16708,
16709,
17172,
18503,
22566,
24053,
450600,
},
["Rede Eletrificada"] = {
11825,
},
["Luz Bifurcada"] = {
11828,
},
["Barreira Estática"] = {
11841,
},
["Debilitar"] = {
24725,
1288447,
1293874,
1307882,
},
["Jato de Vapor"] = {
11983,
},
["Peste Negra"] = {
12038,
18270,
1302767,
},
["Poder Arcano"] = {
17150,
},
["Nuvem Infecciosa"] = {
12187,
12188,
12625,
12626,
12627,
16345,
16346,
16577,
24063,
27793,
28153,
28156,
28358,
28361,
28362,
1325571,
1325573,
},
["Espinho Infectado"] = {
12245,
12246,
},
["Veneno Virulento"] = {
12251,
16427,
22412,
},
["Jato de Teia"] = {
29484,
},
["Ácido de Hakkar"] = {
12280,
},
["Sopro Ácido"] = {
12533,
12884,
12891,
24839,
442622,
},
["Abstração"] = {
16870,
457342,
467735,
},
["Estilhaço de Afrasa"] = {
12732,
},
["Nuvem da Essência Encadeada"] = {
1300240,
1318807,
},
["Crescer"] = {
1277018,
1300087,
},
["Aspecto da Matilha"] = {
13159,
},
["Aspecto da Fera"] = {
13161,
1299445,
1299446,
1299447,
},
["Aspecto do Macaco"] = {
13163,
},
["Aspecto do Falcão"] = {
13165,
14318,
14319,
14320,
14321,
14322,
},
["Veneno Ferino"] = {
13218,
13222,
13223,
13224,
},
["Canalização Natural"] = {
13236,
},
["Aumentar Dano Arcano 20"] = {
1213625,
},
["Aumentar Dano Mágico 29"] = {
13881,
461697,
},
["Veneno Definhante"] = {
13884,
},
["Aumentar Dano Mágico 23"] = {
14047,
},
["Aumentar Dano Mágico 27"] = {
14054,
},
["Aumentar Dano Mágico 35"] = {
14055,
},
["Veneno de Pelenoso"] = {
14108,
14792,
14795,
},
["Veneno de Pétala Sangrenta"] = {
14110,
},
["Aumentar Dano Mágico 28"] = {
14127,
},
["Visgo Ácido"] = {
14147,
},
["Lâminas Serrilhadas"] = {
1233853,
1233854,
},
["Piche Grudento"] = {
14178,
14180,
},
["Aumentar Dano Mágico 21"] = {
14248,
},
["Aumentar Dano Mágico 19"] = {
14254,
},
["Peçonha de Rastejante"] = {
14532,
},
["Disjunção"] = {
14533,
},
["Aguilhão Farpado"] = {
14534,
},
["Arrasto Infeccioso"] = {
14535,
},
["Enzima Pútrida"] = {
14539,
},
["Aumentar Dano Mágico 30"] = {
14798,
22747,
},
["Aumentar Dano Mágico 20"] = {
14799,
},
["Totem da Barreira de Vento"] = {
15107,
15111,
15112,
},
["Barreira de Vento"] = {
15108,
15109,
15110,
},
["Frenesi de Vilasboas"] = {
15167,
},
["Fúria de Ragnaros"] = {
15288,
},
["Serenata Flor da Canção"] = {
15366,
473477,
1304690,
},
["Veneno Funesto"] = {
15475,
},
["Aumentar Dano Mágico 22"] = {
15714,
},
["Aumentar Dano Mágico 25"] = {
15715,
},
["Sopro Elétrico"] = {
15797,
17157,
20535,
20536,
20543,
20627,
20630,
24844,
25008,
25009,
25010,
25011,
25012,
1270197,
},
["Erupção Purulenta"] = {
15848,
},
["Gosma Retardadora"] = {
16050,
},
["Maestria em Raio"] = {
16166,
},
["Fortitude Ancestral"] = {
16177,
},
["Vagalhão de Mana"] = {
16191,
17355,
17360,
1325257,
},
["Sopro Ácido Corrosivo"] = {
16359,
20667,
449869,
},
["Névoa Pestilenta"] = {
16432,
},
["Visgo"] = {
28801,
},
["Ordenha Perversa"] = {
16472,
},
["Seta Tóxica"] = {
16554,
},
["Golpe da Gárgula"] = {
16564,
16997,
},
["Bílis Pútrida"] = {
16573,
},
["Golpe com Raio"] = {
16614,
23687,
1213418,
1268650,
},
["Coração de Leão"] = {
409583,
},
["Enredamento"] = {
16689,
16810,
16811,
16812,
16813,
17329,
},
["Presságio de Clareza"] = {
16864,
},
["Graça da Natureza"] = {
16886,
},
["Furacão"] = {
16914,
17401,
17402,
27530,
1278759,
1278965,
1278968,
1289129,
1289130,
1328040,
1328041,
},
["Guardafria"] = {
28164,
},
["A Torre Verde"] = {
17154,
},
["Aguilhão Fatal"] = {
17170,
},
["Meleca de Verme"] = {
17197,
},
["Aumentar Dano Mágico 43"] = {
17280,
},
["Beijo da Aranha"] = {
17332,
17333,
},
["Aumentar Dano Mágico 32"] = {
17367,
},
["Aumentar Dano Mágico 44"] = {
17493,
},
["Explosão de Cadáver"] = {
1302497,
},
["Petrificação"] = {
435195,
470108,
},
["Raios de Ramstein"] = {
17668,
},
["Parafusos Eletrificados de Ramstein"] = {
17669,
},
["Ácido Mortal"] = {
17686,
17688,
},
["Estouro Infeccioso"] = {
17689,
17690,
},
["Erupção"] = {
29371,
30244,
458399,
},
["Maldição do Tolo"] = {
17734,
},
["Doença"] = {
17739,
},
["Nuvem da Enfermidade"] = {
17742,
},
["Cuspe Infeccioso"] = {
17745,
},
["Reduzir Custo de Mana - Natureza"] = {
17913,
},
["Aumentar Dano Mágico 26"] = {
18049,
},
["Aumentar Dano Mágico 33"] = {
18050,
},
["Aumentar Dano Mágico 34"] = {
18052,
},
["Aumentar Dano Mágico 36"] = {
18053,
},
["Aumentar Dano Mágico 37"] = {
18054,
},
["Aumentar Dano Mágico 39"] = {
18055,
},
["Aumentar Dano Mágico 40"] = {
18056,
},
["Aumentar Dano Mágico 41"] = {
18057,
},
["Aumentar Dano Mágico 42"] = {
18058,
},
["Aceleração 10"] = {
18065,
},
["Campo de Estática"] = {
18147,
18148,
28135,
},
["Bofetada de Asa"] = {
442623,
443766,
443793,
},
["Recomposição Rápida"] = {
18562,
},
["Recrescimento do Limo"] = {
18764,
},
["Veneno Atal'ai"] = {
18949,
},
["Cura ao Matar"] = {
18983,
},
["Seta Tempestuosa"] = {
19136,
},
["Cuspe Ácido Corrosivo"] = {
19463,
21047,
},
["Mente Venenosa"] = {
19469,
},
["Domar Urso Garra de Gelo"] = {
19597,
},
["Curar Ajudante Aprimorado"] = {
24406,
},
["Vínculo Espiritual"] = {
19578,
24529,
1310725,
},
["Efeito Pestilento"] = {
19594,
26557,
},
["Domar Rochetusco Grande"] = {
19677,
},
["Domar Leopardo da Neve"] = {
19676,
},
["Domar Pinote Adulto"] = {
19678,
},
["Domar Espreitador-da-pradaria"] = {
19679,
},
["Domar Rapineiro"] = {
19680,
},
["Domar Mosquetusco Hediondo"] = {
19681,
},
["Domar Surfatisco"] = {
19682,
},
["Domar Escorpídeo Encouraçado"] = {
19683,
},
["Domar Tocaieira Lenhateia"] = {
19684,
},
["Domar Espreitador Sabre-da-noite"] = {
19685,
},
["Domar Guinchadora Estrígida"] = {
19686,
},
["Evocar Elemental da Terra"] = {
19704,
},
["Miasma Aquático"] = {
19727,
},
["Lança Flamejante"] = {
461047,
},
["Tiro Tranquilizante"] = {
1218134,
},
["Adormecer Draconiano"] = {
19872,
},
["Aspecto do Indomado"] = {
20043,
20190,
},
["Renascimento"] = {
20484,
20739,
20742,
20747,
20748,
},
["Peste Gradativa"] = {
20512,
},
["Pega!"] = {
468027,
},
["Conduto Estático"] = {
20542,
},
["Reencarnação"] = {
20608,
21169,
27740,
},
["Cuspe de Peçonha Corrosivo"] = {
20629,
},
["Pele de Árvore"] = {
20655,
22812,
428713,
1289128,
},
["Sonambulismo"] = {
20668,
446733,
},
["Chuva Estelar"] = {
457844,
457847,
458684,
},
["Vitalidade"] = {
20885,
20969,
21109,
21168,
21345,
21346,
21347,
21348,
21349,
21350,
21587,
21588,
21589,
21590,
21592,
21593,
21594,
21595,
21596,
21597,
21598,
21599,
21600,
21601,
21602,
21603,
21604,
21605,
21606,
21607,
21608,
21609,
21610,
21611,
21612,
21613,
21614,
21615,
21616,
21617,
23210,
461696,
469499,
},
["Aumentar Dano Mágico a Morto-vivo 20"] = {
21010,
},
["Aumentar Dano Mágico Demônios 14"] = {
21011,
},
["Centelha"] = {
21027,
},
["Hálito Pútrido"] = {
21062,
},
["Seta Venenosa"] = {
21067,
21971,
22937,
25424,
25811,
26052,
26601,
469433,
1215888,
1237938,
},
["Meleca de Larva"] = {
21069,
},
["Nuvem Nóxia"] = {
21070,
},
["Forma de Urso (Passivo2)"] = {
21178,
},
["Batida de Asa da Fênix"] = {
21189,
},
["Aumentar Dano Sagrado 20"] = {
1213619,
},
["Nuvem de Esporos"] = {
21547,
22948,
24871,
1213169,
1290054,
},
["Salva Tóxica"] = {
21687,
25812,
},
["Salva de Espinhos"] = {
21748,
21749,
},
["Tranquilidade Retorcida"] = {
21793,
447548,
},
["Campo de Poeira"] = {
21868,
21909,
},
["Crítico de Natureza Aumentado"] = {
21870,
},
["Forças da Natureza Corrompidas"] = {
21968,
},
["Tornado"] = {
21990,
},
["Tormentária"] = {
27648,
468157,
},
["Poder da Linhagem: Verde"] = {
22289,
22561,
},
["Contracorrente"] = {
408521,
1239242,
1239243,
},
["Choque Venenoso"] = {
22595,
22638,
24112,
25993,
28741,
1312870,
},
["Disco de Força Reativa"] = {
22600,
22619,
},
["Enervar"] = {
1230200,
},
["Murchar"] = {
22662,
23772,
1288560,
},
["Endurecer Pele"] = {
22693,
},
["Esporos Asfixiantes"] = {
22802,
},
["Ferocidade de Fengus"] = {
22817,
1304759,
},
["Valentia do Mol'dar"] = {
22818,
1304753,
},
["Malandragem do Kishutt"] = {
22820,
1304751,
},
["Esporos de Lenhatorta"] = {
22821,
},
["Arcano de Concentração"] = {
22843,
},
["Aumentar Dano Mágico Morto-vivo 35"] = {
22849,
},
["Peste"] = {
22997,
26556,
},
["Tentáculos de Ar"] = {
466211,
},
["Lágrimas do Busca-ventos"] = {
23011,
},
["Peste Fervente"] = {
23072,
},
["Porta da Morte"] = {
23127,
},
["Suplício da Linhagem: Verde"] = {
23169,
},
["Beijo da Tentadora"] = {
23205,
},
["Aumentar Dano Mágico 57"] = {
23213,
},
["Trauma Pungente"] = {
23299,
},
["Copy of Electrostatic Charge"] = {
23306,
},
["Lição de Adestramento"] = {
23356,
},
["Totem Litopele Corrompido"] = {
23420,
},
["Totem de Fúria dos Ventos Corrompido"] = {
23423,
414691,
414730,
414739,
},
["Defeito de Transportador"] = {
23444,
23456,
23457,
},
["Gêmeo Mau"] = {
23445,
},
["Espiral Etérea"] = {
23683,
},
["Aumentar Dano Mágico 84"] = {
23728,
},
["Aumentar Dano Mágico 64"] = {
23730,
},
["Aumentar Dano Mágico 56"] = {
23732,
},
["Sofrimento de Sanidade"] = {
23773,
},
["Choque de Sistema"] = {
23774,
},
["Stoneclaw Totem TEST"] = {
23789,
},
["Stoneclaw Totem Effect TEST"] = {
23790,
},
["Stoneclaw Totem Passive TEST"] = {
23792,
},
["Transformação de Venoxis"] = {
23849,
},
["Revitalizar"] = {
23863,
23864,
1232117,
1232119,
},
["Serpente Parasitária"] = {
23865,
23867,
468473,
468474,
},
["Evocar Serpente Parasitária"] = {
23866,
468472,
},
["Aumentar Dano Mágico 71"] = {
23929,
},
["Transformação de Jeklik"] = {
23966,
},
["Veneno Tranquilizante"] = {
24002,
24003,
},
["Mistura Instável"] = {
1233849,
1233852,
},
["Transformação de Mar'li"] = {
24084,
},
["Salva de Setas Venenosas"] = {
24099,
1283313,
25991,
28796,
467561,
467562,
467563,
467566,
1310365,
},
["Raízes de Chicotalga"] = {
24152,
},
["Transformação de Thekal"] = {
24169,
},
["Emaranhada de Chicotalga"] = {
24170,
},
["Transformação Arlokk"] = {
24190,
},
["Aumentar Dano Mágico 47"] = {
24196,
},
["Increase Spell Dam 840"] = {
24243,
},
["Abelhas Assassinas!"] = {
24265,
},
["Evocar Nuvem de Veneno"] = {
24319,
26590,
1215091,
1287496,
},
["Sangue Venenoso"] = {
24320,
24321,
26744,
},
["Sifão de Sangue"] = {
24323,
},
["Picada de Mantícora"] = {
24335,
24336,
26180,
26233,
1215753,
},
["Frasco de Diamante"] = {
24427,
363880,
},
["Aumentar Dano Mágico 24"] = {
24595,
25111,
},
["Peçonha Intoxicante"] = {
24596,
1233883,
},
["Aspecto de Mar'li"] = {
24686,
},
["Aspecto de Venoxis"] = {
24688,
},
["Nevoeiro Onírico"] = {
24779,
24781,
367720,
367721,
367724,
367728,
446274,
446275,
449879,
},
["Evocar Espírito Druida Demente"] = {
24795,
24796,
1214082,
1214086,
},
["Nevoeiro Infiltrante"] = {
24813,
24814,
},
["Hálito Nóxio"] = {
24818,
1213170,
1216479,
1216480,
1216481,
1216482,
1216483,
1216484,
1216485,
1216486,
1216487,
},
["Onda de Raios"] = {
24819,
},
["Forma de Luniscante (Passivo)"] = {
24905,
443359,
},
["Aura de Luniscante"] = {
24907,
},
["Armadilha Fedida"] = {
24918,
},
["Nauseabundo"] = {
24919,
},
["Totem de Espírito"] = {
25000,
25001,
},
["Marca da Natureza"] = {
25040,
25041,
25042,
},
["Aura de Natureza"] = {
25044,
},
["Corrente"] = {
25060,
},
["Reflexos de Naja"] = {
25076,
},
["Maestria em Água"] = {
25102,
},
["Aumentar Dano Mágico 36 e Crít 1%"] = {
25113,
},
["Aura Nojenta da Gosmícula"] = {
25163,
},
["Fraqueza Natural"] = {
25180,
},
["Fraqueza Arcana"] = {
25181,
},
["Sarna"] = {
25185,
26077,
},
["Catalisador de Colme'Zara"] = {
25187,
},
["Carga de Aguilhões"] = {
25190,
25191,
26081,
26082,
},
["Frog Self (TEST)"] = {
25199,
},
["Cuspe da Abominação"] = {
25262,
},
["Veneno Mortal V"] = {
25349,
434316,
},
["Copy of Deadly Poison IV"] = {
25348,
},
["Consumir"] = {
25371,
25373,
25374,
25410,
26196,
437764,
442299,
},
["Cuspir"] = {
25383,
},
["Colisão Trovejante"] = {
25599,
},
["Armadilha de Areia"] = {
25656,
},
["Aguilhoador Venenoso"] = {
25748,
},
["Spray do Aguilhante"] = {
25749,
},
["Vapores Tóxicos"] = {
25786,
},
["Areias Sufocantes"] = {
25838,
},
["Reunir-se a Viscidus"] = {
25896,
},
["Ar Sereno"] = {
25909,
},
["Toxina"] = {
25989,
26575,
},
["Veneno Nóxio"] = {
26053,
1215752,
1233901,
},
["Catalisador Vekniss"] = {
26078,
},
["Pisada Trovejante"] = {
26090,
26187,
26188,
1264455,
},
["Tremor"] = {
26093,
},
["Ruptura Terrena"] = {
26478,
371049,
},
["Impacto de Areia"] = {
26102,
},
["Ira da Tempestária"] = {
26121,
},
["Resposta do Enigma"] = {
26129,
},
["Bônus do Julgamento do Vingador"] = {
26130,
},
["Ornamentos dos Segredos Obscuros com Bônus de Escudo de Mana"] = {
26131,
},
["Raio do Olho"] = {
26134,
},
["Equipamento de Batalha da Justiça Eterna"] = {
26135,
},
["Aumentar Dano Mágico 53"] = {
26142,
},
["Aumentar Dano Mágico 59"] = {
26155,
},
["Aumentar Dano Mágico 60"] = {
26158,
},
["Escavar"] = {
26382,
},
["Ácido Digestivo"] = {
26220,
26476,
26479,
},
["Mordida da Viúva"] = {
26226,
},
["Aumentar Dano Mágico 68"] = {
26227,
},
["Aumentar Dano Mágico 72"] = {
26395,
1232477,
},
["Spray de Ácido"] = {
26419,
},
["Impacto de Choque"] = {
26458,
},
["Aumentar Dano Mágico 80"] = {
26459,
},
["Aumentar Dano Mágico 76"] = {
26460,
},
["Escudo Persistente"] = {
26470,
},
["Anular"] = {
26552,
468078,
},
["Evocar Visgo Tóxico"] = {
26577,
26584,
},
["Símbolos da Vida Interminável"] = {
26976,
},
["Vômito de Bile"] = {
27807,
469537,
},
["Detonar Mana"] = {
27819,
},
["Detonação de Mana"] = {
27820,
},
["Bofetada Infecciosa"] = {
27891,
469548,
},
["Cuspe"] = {
27919,
},
[""] = {
1320580,
},
["Carga Positiva"] = {
28059,
28062,
29659,
370835,
370852,
},
["Carga Negativa"] = {
28084,
28085,
29660,
370836,
370854,
},
["Alteração de Polaridade"] = {
28089,
},
["Corrente de Stalagg"] = {
28096,
},
["Corrente de Tesla"] = {
28108,
},
["Corrente de Feugen"] = {
28111,
},
["Clarão"] = {
28127,
},
["Torrente Viscosa"] = {
28137,
},
["Aumentar Dano Mágico 150"] = {
28141,
},
["Spray Viscoso"] = {
28157,
},
["Guarda Selvagem"] = {
28162,
},
["Guardassombra"] = {
28166,
},
["Aumentar Dano Mágico 46"] = {
28264,
},
["Totem de Raio"] = {
28294,
28297,
},
["Esfera de Raios"] = {
28299,
},
["Copy of Healing Wave"] = {
28304,
},
["Seta Viscosa"] = {
28311,
32309,
},
["Disparo Viscoso"] = {
28318,
},
["Nuvem Impregnante"] = {
28322,
},
["Copy of Disease Cloud"] = {
28356,
28357,
},
["Aumentar Dano Mágico 49"] = {
28360,
1214378,
},
["Gás"] = {
28369,
30075,
},
["Gás Tóxico"] = {
28370,
30074,
418442,
},
["Carga Venenosa"] = {
28431,
},
["Aumentar Dano Mágico 132"] = {
28530,
},
["Transformar"] = {
28533,
},
["Invólucro de Teia"] = {
28622,
},
["Aumentar Dano Mágico 85"] = {
28687,
},
["Aumentar Dano Mágico 95"] = {
28693,
},
["Abraço da Viúva"] = {
28797,
},
["Andassonho"] = {
437416,
437418,
},
["Bênção da Garra"] = {
28750,
},
["Aumentar Dano Mágico 51"] = {
28767,
},
["Veneno Necrótico"] = {
28776,
1291932,
},
["Nuvem de Gafanhotos"] = {
28786,
},
["Aumentar Dano Mágico 126"] = {
28792,
},
["Poder Totêmico"] = {
28824,
28825,
28826,
28827,
1220683,
1220684,
1220685,
1220686,
},
["Aumentar Dano Mágico 113"] = {
28841,
},
["Aumentar Dano Mágico Morto-vivo 26"] = {
28876,
},
["Aumentar Dano Mágico a Morto-vivo 58"] = {
28890,
},
["Descarga Elétrica"] = {
29151,
1220535,
},
["Avivar"] = {
29166,
456195,
},
["Copy of Poison Bolt Volley"] = {
29169,
},
["Cura Graciosa"] = {
467204,
},
["Copy of Blink"] = {
29207,
},
["Florescer Fúngico"] = {
370337,
},
["Salva Ácida"] = {
29325,
},
["Flecha Gélida"] = {
29501,
},
["Chamar Todos os Petiscos Zumbis"] = {
29681,
29682,
},
["Aura de Veneno"] = {
29865,
},
["Febre Decrépita"] = {
29998,
1235327,
},
["Spray Venenoso"] = {
30043,
},
["Estouro Viscoso"] = {
30109,
},
["Esporos Mutantes"] = {
30110,
30111,
},
["Mordida Pútrida"] = {
30113,
},
["Copy of Increase Spell Dam 23"] = {
30776,
},
["Aumentar Dano Mágico 23 – Magíster"] = {
30777,
},
["Aumentar Dano Mágico 23 – Brumedo"] = {
30778,
},
["Aumentar Dano Mágico 23 – Devotado"] = {
30779,
},
["Aumentar Dano Mágico 23 – Elementos"] = {
30780,
},
["Bênção da Natureza"] = {
1315427,
},
["QATest +1000 Spell Dmg"] = {
31750,
},
["Aspecto da Víbora"] = {
34074,
415424,
},
["Revocação Totêmica"] = {
36936,
39104,
1323420,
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
["Raio Ocular"] = {
341722,
370179,
},
["Eletricidade Estática"] = {
366305,
366541,
369292,
},
["Descarga Eletrostática"] = {
366315,
366645,
},
["[DNT] Static Pulse"] = {
366720,
},
["Sopro Esmeralda"] = {
366966,
366967,
366969,
366970,
},
["Estrutura Defeituosa"] = {
367476,
367507,
368000,
368003,
368130,
368136,
},
["Sopro Onírico"] = {
367884,
367886,
367887,
367888,
367897,
},
["Seta Propagante"] = {
368238,
368261,
},
["Espinheira do Pesadelo"] = {
368324,
},
["Espinheiras do Pesadelo"] = {
368329,
},
["Raio Pulsante"] = {
368615,
368616,
},
["[DNT] Firemaw Cosmetic Electricity"] = {
368720,
},
["[DNT] Faulty Wiring"] = {
368716,
},
["Estática Sobrecarregada"] = {
368724,
},
["Putrefação Ilusória"] = {
370100,
},
["Máscara da Morte"] = {
370436,
},
["Chama Viva"] = {
446410,
446444,
},
["Seta do Caos"] = {
403629,
},
["Chuva Torrencial"] = {
404433,
405953,
429984,
},
["Crescimento Silvestre"] = {
408120,
1238214,
1238215,
},
["Brotar da Vida"] = {
408124,
408245,
},
["Nutrir"] = {
408247,
},
["Eclipse"] = {
408255,
441260,
},
["Fúria da Natureza"] = {
466436,
},
["Raios Sobrecarregados"] = {
408438,
},
["Arma da Voragem"] = {
408498,
},
["Escudo de Água"] = {
408510,
408511,
},
["Caminho Telúrico"] = {
408531,
408680,
},
["Espírito do Alfa"] = {
408696,
},
["Conselho dos Ancestrais"] = {
409324,
409333,
409337,
},
["Tiro Quimérico"] = {
409433,
},
["Tiro Quimérico - Serpente"] = {
409493,
436393,
436394,
436395,
},
["Tiro Quimérico - Víbora"] = {
409494,
},
["Tiro Quimérico - Escorpídeo"] = {
409495,
},
["Fúria de Tempesfúria"] = {
414800,
},
["Peçonha de Aranha"] = {
410140,
},
["Defesa Selvagem"] = {
410144,
},
["Infecção Necrótica"] = {
410163,
},
["Semente Viva"] = {
414680,
414683,
},
["Fogo Solar"] = {
414684,
414687,
414689,
},
["Espírito Adormecido"] = {
414722,
},
["Totem Corrompido de Escudo de Raios"] = {
414760,
414763,
414783,
},
["Summon Lightning VFX"] = {
415093,
},
["Coerência"] = {
415096,
},
["Destreza Mental"] = {
415144,
},
["Chuva Curativa"] = {
415236,
415240,
415242,
},
["Terraviva"] = {
415292,
},
["Eflorescência"] = {
417146,
417147,
417148,
},
["Lepra Alastrante"] = {
418441,
},
["Em Movimento"] = {
420543,
},
["Lança de Raios"] = {
420684,
},
["Adaga de Bloqueio"] = {
462752,
},
["Despertar Ancestral"] = {
425858,
425861,
425864,
},
["Totem Chamariz"] = {
425874,
425876,
436390,
436391,
},
["Inspiração no Campo de Batalha"] = {
426811,
434446,
},
["Gênio do Campo de Batalha"] = {
427086,
427087,
427088,
427116,
427117,
427118,
427119,
427120,
427121,
},
["Mestre de Batalha Supremo"] = {
427089,
427090,
427091,
},
["S03 - Ashenvale PvP Event - Leader Area Buff - Alliance Power Level Controller"] = {
427123,
},
["Corrosão"] = {
427625,
},
["Evocar Gotículas Corrosivas"] = {
428700,
},
["Instabilidade Elemental"] = {
428710,
428761,
429543,
},
["Poça Corrosiva"] = {
428732,
},
["S03 - Ashenvale PvP Event - Alliance Leader Death"] = {
429432,
434436,
434698,
},
["S03 - Ashenvale PvP Event - Horde Leader Death"] = {
429436,
434435,
},
["Mar Revolto"] = {
432041,
},
["Eco Ribombante"] = {
432129,
452154,
},
["Honra Entre Ladrões"] = {
432266,
},
["Arco Estático"] = {
433251,
442222,
442223,
442225,
442241,
},
["Estouro Torrencial"] = {
433254,
},
["Tempestade à Vista"] = {
433354,
433559,
},
["Pulso Magnético"] = {
433355,
433359,
433363,
433368,
460773,
461156,
461188,
1253371,
},
["Protocolo de Abotocamento"] = {
433398,
},
["Queimadura por Radiação"] = {
433546,
},
["Nuvem Irradiada"] = {
434165,
434167,
434168,
434948,
},
["Carregado"] = {
441448,
1270893,
},
["Evocar Gosma Irradiada"] = {
434358,
434370,
434371,
434372,
434762,
},
["Emissão Tóxica"] = {
434398,
434399,
},
["Enjoo de Radiação"] = {
434724,
438727,
},
["Radiação Ambiente"] = {
434725,
434927,
},
["Vigor Tóxico"] = {
434941,
},
["Desmantelar"] = {
435467,
},
["Bomba Radioativa de Alta Potência"] = {
443813,
},
["Radiação?"] = {
436059,
},
["Tempestade de Sangue"] = {
436413,
},
["Alma de Stromgarde"] = {
436443,
},
["Cutelo de Casca Sanguínea"] = {
436481,
},
["Protocolo de Defesa: Tchau"] = {
436534,
},
["Fiação Desgastada"] = {
436825,
436827,
},
["Balido Binário"] = {
436828,
},
["Velocino Estático"] = {
436829,
436830,
436831,
},
["Sopro Corrosivo"] = {
437353,
1294601,
},
["Veneno Letárgico"] = {
437390,
437425,
},
["Enxame Carniceiro"] = {
460758,
460761,
460762,
460763,
},
["Grid Elétrico"] = {
438032,
438078,
438079,
439822,
439823,
439824,
439826,
440636,
440637,
440638,
440639,
440640,
440641,
440642,
440643,
},
["Dardo Envenenado"] = {
438089,
1263989,
},
["Devorar"] = {
438101,
447037,
448824,
},
["Gás Nauseabundo"] = {
438130,
438136,
446925,
},
["Meleca"] = {
438142,
},
["Martelo Deletério"] = {
438726,
439342,
439343,
},
["Bomba Radioativa"] = {
438730,
439672,
441282,
},
["Ventilação Tóxica"] = {
438732,
440471,
441455,
},
["Alta Voltagem"] = {
438735,
440486,
440656,
},
["Desmanchar"] = {
439164,
442206,
},
["Veneno Sebáceo"] = {
439471,
},
["Veneno Atrófico"] = {
439473,
},
["Árvore da Vida (Passiva)"] = {
439734,
},
["Desenvoltura"] = {
1242688,
},
["Caçada Espiritual"] = {
440609,
},
["Bofetada de Asa Atrasada"] = {
442625,
443827,
443830,
},
["Semente de Renovação"] = {
443678,
},
["Proteção Esmeralda"] = {
443302,
},
["Flor Curativa"] = {
443464,
},
["Feixe da Estátua"] = {
443540,
},
["Efeito da Semente de Renovação"] = {
443631,
},
["Transbordamento Cáustico"] = {
443856,
},
["[DNT] Safe zone"] = {
443910,
},
["Sonho Lúcido"] = {
445158,
445235,
449422,
},
["Disparo Ácido"] = {
445517,
},
["Em Chamas!"] = {
445555,
},
["Chuva Ácida"] = {
445571,
445575,
448223,
448246,
},
["Barril Instável"] = {
445940,
},
["Lamentos da Ancestralidade Corrompida"] = {
446219,
},
["Rochas em Queda"] = {
446265,
446270,
461463,
461466,
},
["Sopro Virulento"] = {
446294,
},
["Rugido Rasga-fendas"] = {
446298,
447280,
447282,
447283,
},
["Projétil Triplo"] = {
446319,
},
["Vômito Repulsivo"] = {
446348,
449203,
},
["Aumentar Dano Mágico +9"] = {
446458,
},
["Lamento do Sonhador"] = {
446468,
},
["Sopro Corrompido"] = {
446487,
},
["Corrupção Disseminante"] = {
446506,
},
["Tiro Pestilento"] = {
446573,
},
["Sonhos Ressequidos"] = {
446639,
},
["Olhos Abertos"] = {
446703,
},
["Rugido do Bosque"] = {
446711,
446712,
},
["[DNT] Spawn Nightmare Vines"] = {
447032,
447033,
},
["Acúmulo de Estática"] = {
447267,
},
["Gla'sir"] = {
452424,
453009,
453021,
453028,
},
["Rae'lar"] = {
452430,
},
["Fraqueza Revelada"] = {
455868,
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
["S03 - Item - T1 - Xamã - Bônus de Elemental de 4P"] = {
457520,
},
["S03 - Item - T1 - Xamã - Bônus de Elemental de 6P"] = {
457524,
},
["Cruzado"] = {
458112,
},
["Efeito de Monturo de Terra"] = {
458389,
},
["Veneno Oculto I"] = {
458820,
462286,
},
["Bomba de Areia"] = {
458979,
458996,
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
["Lágrimas Corrompidas"] = {
460509,
460510,
460512,
460514,
460515,
},
["Explosão Fúngica"] = {
460560,
},
["Açoite Espinhoso"] = {
460658,
},
["Demopele"] = {
460673,
},
["Aperto da Natureza"] = {
460684,
1294111,
},
["Toque de Cura Fraco"] = {
1286951,
},
["Poço de Magma"] = {
461140,
},
["Totem da Vitalidade Terrena"] = {
461300,
},
["Lei da Natureza"] = {
463873,
},
["Poça Tóxica"] = {
466448,
1215421,
1233911,
1234708,
},
["Ventos Ciclônicos"] = {
466774,
1289941,
},
["Zéfiro"] = {
466870,
},
["Bênção de Hethiss"] = {
466903,
466909,
},
["Aumentar Dano Mágico 77"] = {
466938,
},
["Rajada"] = {
466987,
472870,
},
["Bênção de Hir'eek"] = {
467103,
},
["Bênção de Shirvallah"] = {
467127,
},
["Tempesto"] = {
467275,
467468,
},
["Aumentar Dano Mágico 86"] = {
467432,
},
["Fulminação"] = {
467611,
468503,
},
["Raio Aterrado"] = {
467810,
},
["Ferroada Colateral"] = {
467826,
},
["Role!"] = {
468195,
468199,
},
["(DNT) Stop Cast"] = {
468509,
},
["(DNT) Go Cast"] = {
468513,
},
["[DNT] Demitrian Summon"] = {
468710,
},
["Tempestade Incontida"] = {
468782,
},
["Visgo Cáustico"] = {
468925,
},
["Golpe de Vento"] = {
1270400,
},
["Salva Telúrica"] = {
469057,
},
["Peçonha da Ninhada"] = {
469132,
},
["Ídolo de Concentração Felina"] = {
470270,
},
["Aumentar Dano Mágico 36 e 1% Crítico"] = {
471402,
},
["Acalanto da Flor da Canção"] = {
473399,
},
["Bênção de Neptulon"] = {
473403,
},
["Imerso"] = {
474126,
},
["Pensamentos Fervilhantes"] = {
474148,
},
["Visões do Profeta"] = {
474198,
474214,
},
["Gênese"] = {
1213163,
},
["Determinação da Guarda de Batalha"] = {
1213241,
},
["Maldição da Decomposição"] = {
1213258,
1213259,
},
["Mortalha Terrana"] = {
1220675,
1220678,
},
["Companheiro do Foco"] = {
1213377,
},
["Disco de Força Reativa Ajustado"] = {
1213964,
},
["Inovação Incontida"] = {
1213970,
},
["Aumentar Dano Mágico 45 e Crít 1%"] = {
1214006,
},
["Raio Divergente"] = {
1214440,
},
["Veneno Oculto II"] = {
1214170,
},
["Ídolo da Saúde"] = {
1214290,
},
["Aumentar Dano Mágico 81"] = {
1214376,
},
["Aumentar Dano Mágico 50"] = {
1214377,
},
["Aumentar Dano Mágico 54"] = {
1214379,
},
["Aumentar Dano Mágico 55"] = {
1214380,
1248606,
},
["Aumentar Dano Mágico 61"] = {
1214381,
},
["Aumentar Dano Mágico 62"] = {
1214382,
},
["Aumentar Dano Mágico 63"] = {
1214383,
},
["Aumentar Dano Mágico 65"] = {
1214384,
},
["Aumentar Dano Mágico 67"] = {
1214385,
},
["Aumentar Dano Mágico 69"] = {
1214386,
},
["Aumentar Dano Mágico 70"] = {
1214387,
},
["Aumentar Dano Mágico 82"] = {
1214388,
},
["Impacto Nóxio"] = {
1215202,
1220637,
},
["[DNT] Frenzy Ramp"] = {
1215756,
},
["Hunter Pet Healup [DNT]"] = {
1217353,
},
["Erupção de Bolsa de Ovos"] = {
1218212,
},
["Frenesi Raivoso"] = {
1218358,
},
["Estouro Fúngico"] = {
1219166,
},
["(DNT) Proximity Check"] = {
1219289,
1219290,
},
["Aumentar Dano Mágico 96"] = {
1219415,
1220666,
},
["Aumentar Dano Mágico 106"] = {
1220635,
},
["Aumentar Dano Mágico 127"] = {
1220738,
},
["Luz"] = {
1254290,
},
["Ataque da Tempestade Aprimorado"] = {
1238931,
},
["Aumentar Dano Mágico a Morto-vivo 61"] = {
1223795,
},
["Despertar"] = {
1312364,
},
["Florescer Célere"] = {
1226035,
},
["Rejuvenescimento Selvagem"] = {
1226046,
},
["Surto Solar"] = {
1226105,
},
["Surto Lunar"] = {
1226106,
},
["Absolvição"] = {
1226500,
},
["Terra Célere"] = {
1227088,
},
["Centelha de Vida"] = {
1227160,
},
["Fissura Selvagem"] = {
1230123,
},
["Disparo Emaranhante"] = {
1230279,
},
["Grande Cruzado"] = {
1231126,
},
["Podridão"] = {
1231261,
},
["Comer Maçã"] = {
1231444,
},
["Veneno Rápido"] = {
1231579,
},
["Força das Marés"] = {
1231585,
},
["Aumentar Dano Mágico 169"] = {
1232153,
},
["Aumentar Dano Mágico 157"] = {
1232155,
},
["Aumentar Dano Mágico 144"] = {
1232157,
},
["Grande Inquisidor"] = {
1232170,
},
["Aumentar Dano Mágico 133"] = {
1232188,
},
["Aumentar Dano Mágico 74"] = {
1232478,
},
["Aumentar Dano Mágico 75"] = {
1232479,
},
["Aumentar Dano Mágico 78"] = {
1232480,
},
["[DNT] Retribution Aura"] = {
1232706,
},
["Trovão e Lava"] = {
1233835,
},
["Coagulante Tóxico"] = {
1233880,
},
["Madeira Vil"] = {
1240694,
1240706,
1240707,
1263985,
},
["Maldição da Colheita"] = {
1242913,
},
["Tratado"] = {
1252716,
},
["Perícia em Mineração"] = {
1265945,
1265947,
},
["Perícia em Herborismo"] = {
1265953,
1265956,
},
["Perícia em Esfolamento"] = {
1265955,
1265957,
},
["Detonação de Pesadelo"] = {
1246364,
1246365,
},
["Esporão de Vento"] = {
1248802,
1301968,
},
["Saliva com Mácula Vil"] = {
1248947,
},
["Fúria dos Antepassados"] = {
1249012,
},
["Doença Vil Persistente"] = {
1249033,
},
["Poção de Névoa Cáustica"] = {
1252543,
},
["Poção de Névoa Desorientadora"] = {
1252546,
},
["Aumentar Dano Mágico 94"] = {
1251890,
},
["Aumentar Força 20 - Conjunto Imperial"] = {
1251984,
},
["Sangue Peçonhento"] = {
1251995,
},
["Aumentar Agilidade 18 - Conjunto Imperial"] = {
1251987,
},
["Salva Imunda"] = {
1253552,
},
["Bafo Imundo"] = {
1253722,
1297653,
},
["Tocar um Tambor"] = {
1253916,
1253958,
},
["Levantar"] = {
1254021,
},
["Borrifo de Gambá"] = {
1255938,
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
["(DNT) Mushrooms Visual Aura"] = {
1258381,
},
["Andar no Ar"] = {
1259416,
1308663,
},
["Visão do Céu"] = {
1259686,
},
["Bênção Elemental"] = {
1259688,
},
["Eureca!"] = {
1259812,
1259813,
1259817,
1259821,
1259823,
},
["Impacto Eólico"] = {
1260576,
},
["Cuspe Putrefato"] = {
1263733,
},
["Cutilada de Vento"] = {
1263979,
},
["Impacto Sônico"] = {
1264478,
1264479,
1264480,
1264481,
1264482,
},
["Queda Onírica"] = {
1269185,
1327341,
},
["Assimilação"] = {
1269532,
},
["Malignidade"] = {
1269624,
},
["Tumba Sedosa"] = {
1269632,
1269767,
1269770,
},
["Tempestade de Poeira"] = {
1316382,
},
["Ira Cósmica"] = {
1270178,
},
["Agonia Enraizada"] = {
1270260,
},
["Relâmpago de Esmeralda"] = {
1270262,
1296416,
},
["Espinheiras Esmagadoras"] = {
1270998,
1271000,
1271001,
},
["Estouro Angustiado"] = {
1271091,
},
["Domar Vuldren"] = {
1271102,
},
["Uivo Repulsivo"] = {
1271848,
},
["Agonia Contorcente"] = {
1271867,
},
["Dádiva de Halaan"] = {
1272014,
},
["Salto da Tempestade"] = {
1272962,
},
["Aplicar Cataplasma"] = {
1276047,
1311523,
},
["Domar Javali"] = {
1277851,
},
["Domar Lobo"] = {
1278060,
},
["Domar Urso"] = {
1278061,
},
["Domar Rastejante"] = {
1280004,
},
["Domar Vagaventos"] = {
1280044,
},
["Cristal de Canalização"] = {
1285983,
},
["Vento Uivante"] = {
1286358,
},
["Aflição Prismática"] = {
1286043,
1288607,
},
["Força Lunar"] = {
1307848,
},
["Florir"] = {
1288559,
1290041,
1328622,
},
["Fraqueza Esmeraldina"] = {
1289126,
},
["Influência Esmeraldina"] = {
1289127,
},
["Fraqueza Astral"] = {
1289131,
},
["Influência Astral"] = {
1289132,
},
["Nuvem de Insetos em Massa"] = {
1289133,
},
["Orientação Lunar"] = {
1289134,
1289135,
},
["Orientação Selvagem"] = {
1289138,
1289139,
},
["Enraizado"] = {
1312340,
},
["Revanche Sigmoide"] = {
1291099,
},
["Peçonha Onírica"] = {
1291806,
},
["Nova Pestilenta"] = {
1293327,
},
["Pragacardo"] = {
1293333,
},
["Visão Distante de Farsen"] = {
1293681,
},
["Punhos de Javali"] = {
1293782,
},
["Lança Envenenada"] = {
1294189,
},
["Armadilha Venenosa"] = {
1295579,
},
["Putrefação"] = {
1315449,
},
["Poder Reciclado"] = {
1297672,
},
["Aumentar Dano Mágico a Morto-vivo: 32"] = {
1298518,
},
["Miasma Hediondo"] = {
1298627,
1298630,
},
["Eletrocutado"] = {
1299444,
},
["Energia Demoníaca"] = {
1302191,
},
["Magnetizar"] = {
1302357,
},
["Eletrocutar"] = {
1302717,
1302718,
},
["Em Fotossíntese"] = {
1302875,
},
["Vazamento de Mana"] = {
1303505,
},
["Baluarte das Estações Perdidas"] = {
1306677,
},
["Raio de Aura"] = {
1307008,
1307018,
},
["Marca de Ala'ro"] = {
1307370,
},
["Vontade do Tece-raízes"] = {
1307520,
},
["Prisma da Dualidade"] = {
1308131,
},
["Lâminas Envenenadas"] = {
1308474,
},
["Sopro da Decomposição"] = {
1315237,
},
["Explosão de Esporos"] = {
1315458,
},
["DpT Passivo"] = {
1315859,
},
["Eletrochoque Aterrado"] = {
1315996,
},
["Ira Vigorosa"] = {
1316680,
},
["Broche de Pau-rúnico Aromático"] = {
1318324,
},
["Modificar Chance de Acerto de Feitiço da Criatura"] = {
1319206,
},
["Modificar Aceleração da Criatura"] = {
1319446,
},
["Recompor Pedra Eólica"] = {
1320965,
},
["Coletar Dados"] = {
1320972,
},
["Barreira Desenterrada"] = {
1324685,
},
["L70 ETC Earthquake"] = {
1325800,
},
["Proteção dos Aguilhanegra"] = {
1326056,
},
["Pisoteada de Guerra"] = {
1327245,
},
["Esconjurar o Mal"] = {
1328372,
1328373,
1328374,
},
["Arcano da Vinculação"] = {
1314330,
},
["Ensalmourar"] = {
1282842,
1282843,
1282844,
},
["Germinar"] = {
1291515,
1291548,
},
["Esporos"] = {
1291516,
},
["Cego"] = {
1291554,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
