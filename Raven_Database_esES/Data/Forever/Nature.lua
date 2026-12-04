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
["Pisotón de guerra"] = {
1327245,
},
["Zone Recall (OLD)"] = {
50,
},
["Invisibilidad inferior"] = {
12845,
},
["Respiración acuática"] = {
16881,
51244,
},
["Sanar mascota"] = {
136,
3111,
3661,
3662,
13542,
13543,
13544,
},
["Polimorfia: gallina"] = {
228,
},
["Escudo de relámpagos"] = {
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
["Onda de curación"] = {
331,
8005,
10395,
10396,
11986,
12491,
12492,
15982,
26097,
},
["Enredaderas"] = {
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
},
["Irritar"] = {
28140,
},
["Purgar"] = {
8012,
25756,
27626,
462667,
},
["Escudo de tierra"] = {
379,
974,
408514,
408519,
},
["Descarga de relámpagos"] = {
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
469372,
1244981,
1247998,
1248152,
1271521,
1292879,
},
["Cadena de relámpagos"] = {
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
26093,
},
["Reponer espíritu"] = {
455,
},
["Mente débil"] = {
457,
},
["Espinas"] = {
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
["Torpeza"] = {
474,
},
["Forma felina"] = {
27545,
},
["Torpeza II"] = {
507,
},
["Mente débil II"] = {
509,
},
["Elemental de tierra"] = {
513,
},
["Lobo fantasmal"] = {
415233,
1238640,
},
["Curar veneno"] = {
8946,
},
["Ansia de sangre II"] = {
553,
},
["Espíritu feral"] = {
555,
},
["Dormir"] = {
24004,
24778,
468591,
469146,
},
["Garrote"] = {
28369,
},
["Enredar"] = {
22994,
1240688,
1259338,
},
["Tranquilidad"] = {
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
["Telaraña"] = {
28991,
1265843,
1265878,
1265880,
1265881,
1265883,
},
["Fuego feérico"] = {
6950,
9749,
9907,
16498,
20656,
21670,
1288561,
1289452,
},
["Rejuvenecimiento"] = {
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
1236307,
1280564,
1308568,
1310499,
1310502,
1317516,
},
["Forma de árbol"] = {
775,
},
["Consecucién veraz"] = {
785,
2313,
26525,
},
["Bicho mutante"] = {
802,
},
["Explotar insecto"] = {
804,
},
["Talismán de la marea"] = {
1317288,
},
["Prisa II"] = {
839,
},
["Armadura elemental"] = {
849,
},
["Mente débil III"] = {
855,
},
["Nublar III"] = {
863,
},
["Torpeza III"] = {
867,
},
["Furia elemental"] = {
877,
},
["Robar"] = {
420535,
},
["Trueno"] = {
8078,
8147,
8732,
15548,
15588,
23931,
26554,
},
["Reponer espíritu II"] = {
932,
},
["Espíritu feral II"] = {
968,
},
["Revivir mascota"] = {
982,
23499,
439956,
},
["Ojos de la bestia"] = {
1002,
},
["Veneno de acción lenta II"] = {
1056,
},
["Curación en cadena"] = {
1064,
10622,
10623,
14900,
15799,
16367,
},
["Marca de lo salvaje"] = {
8907,
9884,
9885,
16878,
24752,
364163,
},
["Forma de oso (Pasivo)"] = {
1178,
},
["Garra de la bestia"] = {
1179,
},
["Veneno de acción lenta"] = {
3332,
1294208,
},
["Intelecto Arcano"] = {
13326,
},
["Tradición de bestias"] = {
1462,
},
["Bestia temible"] = {
1513,
14326,
14327,
},
["Domesticar bestia"] = {
1515,
13481,
13535,
411624,
411631,
469277,
469301,
469306,
},
["Huracán"] = {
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
["Ola de choque"] = {
25425,
},
["Garra de la bestia II"] = {
1849,
},
["Traslación"] = {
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
["Aguijón de serpiente"] = {
1978,
13549,
13550,
13551,
13552,
13553,
13554,
13555,
},
["Espíritu ancestral"] = {
20609,
20610,
20776,
20777,
1326619,
},
["Tótem Nexo Terrestre"] = {
2484,
15786,
1213480,
},
["Ceguera"] = {
2094,
21060,
447563,
1324477,
},
["Efecto de éxtasis"] = {
2140,
},
["Sanación"] = {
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
1320930,
},
["Prec Descarga de relámpagos V"] = {
2626,
},
["Hibernar"] = {
2637,
18657,
18658,
},
["Multidisparo"] = {
1293958,
},
["Veneno mortal"] = {
2818,
3583,
10022,
13582,
21787,
21788,
434312,
},
["Veneno mortal II"] = {
2819,
434313,
},
["Ahuyentar a no-muerto"] = {
10326,
19725,
},
["Bear Form (PT) (NYI)"] = {
2882,
},
["Calmar animal"] = {
2908,
8955,
9901,
},
["Forma felina (Pasivo)"] = {
3025,
},
["Forma de explorador"] = {
3033,
},
["Picadura de víbora"] = {
3034,
14279,
14280,
},
["Aguijón de escorpido"] = {
3043,
18545,
},
["Aura de podredumbre"] = {
3106,
25818,
25819,
1319792,
},
["Garra de la bestia III"] = {
3133,
},
["Orden frenética"] = {
3136,
},
["Suprimir efecto venenoso"] = {
3137,
},
["Rabia animal"] = {
3150,
},
["Ansia de sangre rápida"] = {
3229,
},
["Sangre rancia"] = {
3235,
},
["Nube de la Peste"] = {
12002,
30122,
},
["Ocultar musgo"] = {
3288,
8852,
},
["Barroso oscuro"] = {
3335,
},
["Moco rancio"] = {
3338,
},
["Efecto de moco rancio"] = {
3339,
},
["Veneno parasitario"] = {
3358,
8382,
1312869,
},
["Veneno corrosivo"] = {
3396,
24111,
},
["Veneno entorpecedor"] = {
3409,
11201,
25809,
},
["Herida infectada"] = {
3427,
17230,
29306,
29307,
},
["Prontitud encantada"] = {
3443,
},
["Fango"] = {
434433,
434434,
440664,
},
["Red Naraxis"] = {
3542,
},
["Infección volátil"] = {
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
["Nexo Terrestre"] = {
3600,
},
["Furor de batalla"] = {
3631,
},
["Fuera de fase"] = {
3648,
},
["Nube de veneno"] = {
3815,
23861,
24840,
25198,
},
["Resistencia a la Escarcha"] = {
8182,
10476,
10477,
},
["Veneno de araña"] = {
4940,
410140,
},
["Gapo envenenado"] = {
4286,
},
["Forma de oso de Kinelory"] = {
4948,
},
["Efecto de veneno menor de escorpión"] = {
5105,
},
["Control de batalla"] = {
5115,
},
["Aspecto del guepardo"] = {
5118,
},
["Detonar"] = {
20789,
1269508,
},
["Cólera"] = {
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
["Toque curativo"] = {
5185,
8903,
9758,
9888,
9889,
11431,
20790,
23381,
27527,
},
["Ciclón"] = {
1289916,
},
["Harpón envenenado"] = {
5208,
},
["Polymorph (TEST)"] = {
5254,
},
["Crinesnavaja"] = {
5280,
},
["Gracia de Echeyakee"] = {
5320,
},
["Ira de Ishamuhale"] = {
5321,
},
["Trueno de Lakota'mani"] = {
5322,
},
["Velocidad de Owatanka"] = {
5323,
},
["Determinación de Washte Pawne"] = {
5324,
},
["Fuerza de Isha Awak"] = {
5325,
},
["Golpe marchito"] = {
5337,
},
["Descarga de lagartija"] = {
5401,
6255,
15611,
15612,
},
["Efecto de Segra Espinoscura"] = {
5407,
},
["Equilibrio del fracaso natural"] = {
5412,
},
["Catalizador nocivo"] = {
5413,
18151,
},
["Equilibrio de la naturaleza"] = {
5414,
},
["Gapo de veneno"] = {
5416,
6917,
8257,
15664,
16552,
16866,
17158,
23862,
24011,
25053,
25497,
27806,
},
["Forma de viaje (Pasivo)"] = {
5419,
},
["Forma acuática (Pasivo)"] = {
5421,
},
["Forma de oso"] = {
7090,
18309,
19030,
27543,
426694,
},
["Enjambre de insectos"] = {
5570,
24974,
24975,
24976,
24977,
},
["Venganza Tuercepinos"] = {
5628,
},
["Corriente curativa"] = {
5672,
6371,
6372,
10460,
10461,
},
["Fuente de maná"] = {
5677,
10491,
10493,
10494,
24853,
},
["Tótem Garra de piedra Pasivo"] = {
5728,
6397,
6398,
6399,
10425,
10426,
},
["Efecto de tótem Garra de piedra"] = {
5729,
6393,
6394,
6395,
10423,
10424,
},
["Tótem Garra de piedra"] = {
5730,
6390,
6391,
6392,
10427,
10428,
},
["Veneno de aturdimiento mental"] = {
5760,
25810,
},
["piel de piedra"] = {
8072,
8156,
8157,
10403,
10404,
10405,
},
["Camuflage de dríade"] = {
5858,
},
["Detonador de fuego fatuo"] = {
6237,
447582,
447584,
},
["Deshechizar Sangradientes"] = {
6240,
},
["Descarga en cadena"] = {
6254,
8292,
11085,
14200,
15549,
},
["Humus espeluznante"] = {
6278,
},
["Salpicadura ácida"] = {
6306,
},
["Veneno de escórpido"] = {
6411,
24583,
24586,
24587,
24640,
},
["Tótem Nexo Terrestre pasivo"] = {
6474,
},
["Tótem centinela"] = {
6495,
},
["Fuera de fase Pasivo"] = {
6523,
},
["Veneno de sobrestante"] = {
6531,
},
["Nube de relámpagos"] = {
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
["Desaventajar"] = {
6558,
},
["Golpe decisivo"] = {
455987,
455989,
457191,
457612,
461330,
},
["Maldición de Jin'Zil"] = {
6584,
},
["Veneno de acción rápida"] = {
6647,
},
["Silencio"] = {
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
["Vientos envolventes"] = {
6728,
15535,
23103,
25189,
},
["Ansia de sangre"] = {
6742,
16170,
21049,
23951,
24185,
27689,
468408,
1222564,
},
["Venéno débil"] = {
6751,
},
["Toxina fangosa"] = {
6814,
1233884,
},
["Manos cubiertas de musgo"] = {
6866,
},
["Prec de Manos cubiertas de musgo"] = {
6867,
},
["Caída"] = {
6869,
},
["Pies cubiertos de musgo"] = {
6870,
},
["Prec de Pies cubiertos de musgo"] = {
6871,
},
["Babosa enferma"] = {
6907,
},
["Fuerza de la Naturaleza"] = {
6913,
21962,
21963,
21964,
447587,
467079,
469142,
1281778,
},
["Fetidez sobrecogedor"] = {
6942,
},
["Fuerza deteriorada"] = {
6951,
},
["Fuerza Peloescarcha"] = {
6957,
},
["Barrera de relámpagos"] = {
6960,
},
["Racha de viento"] = {
6982,
},
["Intimidación"] = {
19577,
},
["Saliva tóxica"] = {
7125,
},
["Protección contra la Naturaleza"] = {
7250,
7251,
7252,
7253,
},
["Nube de polvo"] = {
7272,
26072,
},
["Lomorrayo"] = {
7273,
},
["Fango negro"] = {
7279,
},
["Puñalada venenosa"] = {
7357,
1283416,
15656,
},
["Botella de veneno"] = {
7365,
22335,
},
["Mordida infectada"] = {
7367,
16128,
24339,
},
["Curar hermano"] = {
7393,
},
["Odor hediondo"] = {
7667,
7668,
},
["Explotar"] = {
28433,
},
["Transformación"] = {
28533,
},
["Sabiduría de Agamaggan"] = {
7764,
},
["Pisada de trueno"] = {
7803,
},
["Agilidad deteriorada"] = {
7901,
},
["Toxina localizada"] = {
7947,
},
["Regeneración salvaje"] = {
7948,
9616,
},
["Invocar a víbora"] = {
7949,
},
["Gapo tóxico"] = {
7951,
19452,
},
["Predicción sobre Azrethoc"] = {
7960,
},
["Aura de espinas"] = {
7966,
8148,
1288548,
1330887,
},
["Pez ralentizante"] = {
7992,
14897,
},
["Poderío de zapar"] = {
7997,
},
["Cobertura de hollín"] = {
7998,
7999,
},
["Onda inferior de curación"] = {
8004,
8008,
8010,
10466,
10467,
10468,
27624,
},
["Tetanus"] = {
8014,
},
["Descomponer el alma"] = {
8016,
},
["Arma comerrocas"] = {
8017,
8018,
8019,
10399,
16314,
16315,
16316,
},
["Forma de serpiente"] = {
8041,
},
["Choque de tierra"] = {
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
["Espíritu saludable"] = {
8068,
},
["Tótem piel de piedra"] = {
8071,
8154,
8155,
10406,
10407,
10408,
},
["Tótem Fuerza de la tierra"] = {
8075,
8160,
8161,
10442,
},
["Fuerza de la Tierra"] = {
8076,
8162,
8163,
10441,
25362,
},
["Viruela silítida"] = {
8137,
},
["Hongos Mirkfallon"] = {
8138,
},
["Fatiga afiebrada"] = {
8139,
11964,
18847,
},
["Tótem de tremor"] = {
8143,
},
["Tótem de tremor Pasivo"] = {
8145,
},
["Efecto de tótem de tremor"] = {
8146,
},
["Rompetrueno"] = {
8150,
1271522,
},
["Tótem de purificación de veneno"] = {
8166,
},
["Tótem de purificación de veneno Pasivo"] = {
8167,
},
["Efecto de tótem de purificación de veneno"] = {
8168,
},
["Tótem purgador de enfermedades"] = {
8170,
},
["Efecto de tótem purgador de enfermedades"] = {
8171,
},
["Tótem purgador de enfermedades Pasivo"] = {
8172,
},
["Tótem derribador"] = {
8177,
8178,
},
["Tótem derribador Pasivo"] = {
8179,
},
["Arma tótem Viento Furioso"] = {
8232,
8233,
8235,
8236,
10484,
10486,
16361,
16362,
},
["Ácido corrosivo"] = {
8245,
23313,
23314,
},
["Toxina letal"] = {
8256,
},
["Disparo de veneno"] = {
8275,
8806,
1323656,
},
["¡Defibrilado!"] = {
8338,
23055,
},
["Parásito"] = {
8363,
},
["Pillaterra"] = {
440574,
},
["Viento veloz"] = {
8385,
},
["Púas"] = {
8393,
9464,
},
["Relámpago bifurcado"] = {
8435,
11828,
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
["Tótem Viento Furioso"] = {
8512,
10613,
10614,
27621,
},
["Tótem Viento furioso"] = {
8515,
10609,
10612,
},
["Explosión de relámpagos"] = {
8598,
},
["Peste de fiebre"] = {
8600,
16186,
},
["Venganza"] = {
8602,
25164,
25790,
26331,
27650,
},
["Veneno instantáneo"] = {
8680,
28428,
},
["Veneno instantáneo II"] = {
8685,
},
["Veneno instantáneo III"] = {
8689,
},
["Veneno de aturdimiento mental II"] = {
8692,
},
["Frenesí profano"] = {
8699,
24672,
27995,
462872,
1303264,
},
["Almizcle sobrecogedor"] = {
8713,
8714,
},
["Tótem gracia del aire"] = {
8835,
10627,
},
["Gracia del aire"] = {
8836,
10626,
25360,
},
["Recrecimiento"] = {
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
["Invisibilidad de la aparición de grieta"] = {
9093,
},
["\"Desplumado\" mantiene forma humana"] = {
9192,
},
["Poder de ataque %"] = {
9199,
},
["Crear sapta"] = {
9200,
},
["\"Desplumado\" mantiene forma de pollo"] = {
9220,
},
["Armor Debuff (TEST)"] = {
9234,
},
["Aumentar daño por Fuego 20"] = {
25065,
},
["Aumentar daño por Sombras 20"] = {
25064,
},
["Aumentar daño por hechizo 13"] = {
9342,
},
["Aumentar daño por hechizo 14"] = {
9343,
},
["Aumentar daño por hechizo 15"] = {
9344,
},
["Aumentar daño por hechizo 16"] = {
9345,
},
["Aumentar daño por hechizo 18"] = {
9346,
},
["Aumentar daño por hechizo 95"] = {
28693,
},
["Curar a Tharnariun 1"] = {
9456,
},
["Moco corrosivo"] = {
9459,
9460,
},
["Camuflaje de Onin"] = {
9572,
},
["Poción mágica"] = {
9587,
},
["Gapo ácido"] = {
9591,
15653,
20657,
20821,
21059,
24334,
25052,
26050,
28969,
},
["Forma de oso nefasto (Pasivo)"] = {
9635,
},
["Relámpago impetuoso"] = {
9654,
},
["Radiación"] = {
9769,
9770,
9798,
21862,
},
["Descarga de radiación"] = {
9771,
},
["Irradiado"] = {
9775,
9776,
},
["Toque de Zanzil"] = {
9991,
},
["Empatía de piedra"] = {
9930,
},
["Cura del toque de Zanzil"] = {
9999,
},
["Tormenta de arena"] = {
446388,
449288,
},
["Dolencia Magenta"] = {
10136,
},
["Infección de sapobilis"] = {
10251,
},
["Diezmar"] = {
28374,
},
["Nube de radiación"] = {
10341,
},
["Arma comerrocas (Pasivo)"] = {
10400,
15567,
15568,
15569,
16311,
16312,
16313,
},
["Tótem de resistencia a la naturaleza"] = {
10595,
10600,
10601,
},
["Resistencia a la naturaleza"] = {
10596,
10598,
10599,
27538,
28768,
},
["Retraso"] = {
10855,
},
["Nexo mortal"] = {
10856,
},
["Suprimir efecto de enfermedad"] = {
10872,
},
["Aleteo"] = {
11019,
12882,
442620,
},
["Megavoltio"] = {
11082,
},
["Tranformación de Theka"] = {
24169,
},
["Veneno instantáneo IV"] = {
11335,
},
["Veneno instantáneo V"] = {
11336,
},
["Veneno instantáneo VI"] = {
11337,
},
["Veneno mortal III"] = {
11353,
434314,
},
["Veneno mortal IV"] = {
11354,
434315,
},
["Regalo de Arthas"] = {
11374,
},
["Disparo enfermo"] = {
11397,
},
["Veneno de aturdimiento mental III"] = {
11398,
},
["Toxina mortal IV"] = {
11469,
},
["Toxina mortal III"] = {
11470,
},
["Toxina mortal II"] = {
11471,
},
["Torre de Lordaeron"] = {
11515,
},
["Toxina mortal"] = {
11539,
},
["Radiación venenosa"] = {
11638,
},
["Maleficio"] = {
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
["Red electrificada"] = {
11825,
},
["Barrera estática"] = {
11841,
},
["Vaporizador"] = {
11983,
},
["Peste oscura"] = {
12038,
18270,
1302767,
},
["Nube enfermiza"] = {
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
["Espina infectada"] = {
12245,
12246,
},
["Veneno virulento"] = {
12251,
16427,
22412,
},
["Ácido de Hakkar"] = {
12280,
},
["Garganta ácida"] = {
12533,
12884,
12891,
24839,
},
["Conjuro libre"] = {
16870,
},
["Fragmento de Afrasa"] = {
12732,
},
["Nube de esencia encadenada"] = {
1300240,
1318807,
},
["Somnolencia profunda"] = {
437301,
437324,
437410,
437424,
450091,
450092,
1230545,
},
["Crecer"] = {
1277018,
1300087,
},
["Aspecto de la manada"] = {
13159,
},
["Aspecto de la bestia"] = {
13161,
1299445,
1299446,
1299447,
},
["Aspecto del mono"] = {
13163,
},
["Aspecto del halcón"] = {
13165,
14318,
14319,
14320,
14321,
14322,
},
["Envenenar herida"] = {
13218,
13222,
13223,
13224,
},
["Canalización natural"] = {
13236,
},
["Aumentar daño Arcano 20"] = {
1213625,
},
["Aumentar daño por hechizo 29"] = {
13881,
},
["Veneno marchitante"] = {
13884,
},
["Aumentar daño por hechizo 23"] = {
14047,
},
["Aumentar daño por hechizo 27"] = {
14054,
},
["Aumentar daño por hechizo 35"] = {
14055,
},
["Tósigo de piel venenosa"] = {
14108,
14792,
14795,
},
["Veneno pétalo de sangre"] = {
14110,
},
["Aumentar daño por hechizo 28"] = {
14127,
},
["Babosa ácida"] = {
14147,
},
["Espadas dentadas"] = {
1233853,
1233854,
},
["Alquitrán pegajoso"] = {
14178,
14180,
},
["Aumentar daño por hechizo 21"] = {
14248,
},
["Aumentar daño por hechizo 19"] = {
14254,
},
["Veneno de trepador"] = {
14532,
},
["Disyunción"] = {
14533,
},
["Aguijón puoso"] = {
14534,
},
["Dolencia dragante"] = {
14535,
},
["Encima pútrido"] = {
14539,
},
["Aumentar daño por hechizo 30"] = {
14798,
22747,
},
["Aumentar daño por hechizo 20"] = {
14799,
},
["Tótem muro de viento"] = {
15107,
15111,
15112,
},
["Muro de viento"] = {
15108,
15109,
15110,
},
["Frenesí de Windsor"] = {
15167,
},
["Furia de Ragnaros"] = {
15288,
},
["Serenata Cantaflor"] = {
15366,
473477,
1304690,
},
["Veneno aterrador"] = {
15475,
},
["Aumentar daño por hechizo 22"] = {
15714,
},
["Aumentar daño por hechizo 25"] = {
15715,
},
["Aliento de relámpagos"] = {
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
["Erupción degenerativa"] = {
15848,
},
["Moco ralentizante"] = {
16050,
},
["Maestría de Relámpago"] = {
16166,
},
["Entereza ancestral"] = {
16177,
},
["Marea de maná"] = {
16191,
17355,
17360,
1325257,
},
["Aliento de ácido corrosivo"] = {
16359,
20667,
449869,
},
["Bruma de la Peste"] = {
16432,
},
["Babosa"] = {
28801,
},
["Ordeño perverso"] = {
16472,
},
["Descarga tóxica"] = {
16554,
},
["Golpe de gárgola"] = {
16564,
16997,
},
["Bilis pútrida"] = {
16573,
},
["Golpe de relámpago"] = {
16614,
23687,
},
["Gracia de la naturaleza"] = {
16689,
16810,
16811,
16812,
16813,
16886,
17329,
},
["Augurio de claridad"] = {
16864,
},
["Poderío Arcano"] = {
17150,
},
["La torre verde"] = {
17154,
},
["Aguijón fatal"] = {
17170,
},
["Gusano Goo"] = {
17197,
},
["Aumentar daño por hechizo 43"] = {
17280,
},
["Beso de la araña"] = {
17332,
17333,
},
["Aumentar daño por hechizo 32"] = {
17367,
},
["Aumentar daño por hechizo 44"] = {
17493,
},
["Deflagración de cadáver"] = {
1302497,
},
["Petrificación"] = {
435195,
470108,
},
["Descarga de relámpagos Ramstein"] = {
17668,
17669,
},
["Ácido mortal"] = {
17686,
17688,
},
["Ráfaga virósica"] = {
17689,
17690,
},
["Erupción"] = {
29371,
30244,
458399,
},
["Maldición del tonto"] = {
17734,
},
["Enfermedad"] = {
17739,
},
["Nube enfermante"] = {
17742,
},
["Gapo enfermo"] = {
17745,
},
["Reducir coste de maná: Naturaleza"] = {
17913,
},
["Aumentar daño por hechizo 26"] = {
18049,
},
["Aumentar daño por hechizo 33"] = {
18050,
},
["Aumentar daño por hechizo 34"] = {
18052,
},
["Aumentar daño por hechizo 36"] = {
18053,
},
["Aumentar daño por hechizo 37"] = {
18054,
},
["Aumentar daño por hechizo 39"] = {
18055,
},
["Aumentar daño por hechizo 40"] = {
18056,
},
["Aumentar daño por hechizo 41"] = {
18057,
},
["Aumentar daño por hechizo 42"] = {
18058,
},
["Celeridad 10"] = {
18065,
},
["Guardia de las Sombras"] = {
28166,
},
["Campo estático"] = {
18147,
18148,
28135,
},
["Arreglo rápido"] = {
18562,
},
["Recrecimiento fungal"] = {
18764,
},
["Veneno Atal'ai"] = {
18949,
},
["Relámpagos"] = {
18979,
18980,
},
["Curar al matar"] = {
18983,
},
["Descarga tormentosa"] = {
19136,
},
["Gapo de ácido corrosivo"] = {
19463,
21047,
},
["Mente envenenada"] = {
19469,
},
["Domesticar oso zarpahelada"] = {
19597,
},
["Sanar mascota mejorado"] = {
24406,
},
["Vínculo de espíritu"] = {
19578,
24529,
1310725,
},
["Efecto de la Peste"] = {
19594,
26557,
},
["Domesticar jabalí del risco grande"] = {
19677,
},
["Domesticar leopardo de la nieve"] = {
19676,
},
["Domesticar a zancudo de llanura adulto"] = {
19678,
},
["Domesticar acechador de pradera"] = {
19679,
},
["Domesticar aguilón"] = {
19680,
},
["Domesticar jabalí jaspeado feroz"] = {
19681,
},
["Domesticar correspuma"] = {
19682,
},
["Domesticar a escórpido acorazado"] = {
19683,
},
["Domesticar rondador Tejemadera"] = {
19684,
},
["Domesticar acechador sable de la noche"] = {
19685,
},
["Domesticar estridador estrígido"] = {
19686,
},
["Invocar a elemental de Tierra"] = {
19704,
},
["Miasma acuática"] = {
19727,
},
["Disparo tranquilizante"] = {
1218134,
},
["Calmar a dragonante"] = {
19872,
},
["Aspecto salvaje"] = {
20043,
20190,
},
["Renacer"] = {
20484,
20739,
20742,
20747,
20748,
},
["Peste espeluznante"] = {
20512,
},
["Conducto estático"] = {
20542,
},
["Reencarnación"] = {
20608,
21169,
27740,
},
["Gapo de veneno corrosivo"] = {
20629,
},
["Pielcorteza"] = {
20655,
22812,
},
["Noctambulear"] = {
20668,
446733,
},
["Vitalidad"] = {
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
["Daño con hechizos a no-muertos aumentado 20"] = {
21010,
},
["Daños por hechizos de demonios 14 aumentados"] = {
21011,
},
["Chispa"] = {
21027,
},
["Aliento pútrido"] = {
21062,
},
["Descarga de veneno"] = {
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
["Baba de larva"] = {
21069,
},
["Nube nociva"] = {
21070,
},
["Forma de oso (Pasivo2)"] = {
21178,
},
["Aleteo de grifón"] = {
21189,
},
["Aumentar daño Sagrado 20"] = {
1213619,
},
["Nube de esporas"] = {
21547,
22948,
24871,
1213169,
1290054,
},
["Lluvia tóxica"] = {
21687,
25812,
},
["Lluvia de espinas"] = {
21748,
21749,
},
["Tranquilidad retorcida"] = {
21793,
447548,
},
["Campo de polvo"] = {
21868,
21909,
},
["Golpe crítico de Naturaleza aumentad"] = {
21870,
},
["Fuerzas corruptas de la Naturaleza"] = {
21968,
},
["Tornado"] = {
21990,
},
["Furiatrueno"] = {
27648,
},
["Poder del enjambre: verde"] = {
22289,
22561,
},
["Reacción venenosa"] = {
22595,
22638,
24112,
25993,
28741,
1312870,
},
["Disco reactivo a la fuerza"] = {
22600,
22619,
},
["Enervar"] = {
29166,
1230200,
},
["Marchitar"] = {
22662,
1288560,
},
["Endurecer piel"] = {
22693,
},
["Esporas asfixiantes"] = {
22802,
},
["Ferocidad de Fengus"] = {
22817,
1304759,
},
["Asertividad Mol'dar"] = {
22818,
},
["Sentido común de Slip'kik"] = {
22820,
1304751,
},
["Esporas Alabeo"] = {
22821,
},
["Arcano de enfoque"] = {
22843,
},
["Daños por hechizos de no-muertos 35 aumentados"] = {
22849,
},
["Peste"] = {
22997,
26556,
},
["Lágrimas del Hijo del Viento"] = {
23011,
},
["Plaga iracunda"] = {
23072,
},
["Puerta de la Muerte"] = {
23127,
},
["Aflicción del enjambre: verde"] = {
23169,
},
["Beso de tentadora"] = {
23205,
},
["Aumentar daño por hechizo 57"] = {
23213,
},
["Trauma por aguijón"] = {
23299,
},
["Copia de Carga electrostática"] = {
23306,
},
["Lección de doma"] = {
23356,
},
["Tótem piel de piedra corrupto"] = {
23420,
},
["Tótem corrupto Viento furioso"] = {
23423,
414730,
},
["Fallo en transportador"] = {
23444,
23456,
23457,
},
["Gemelo malvado"] = {
23445,
},
["Vacío Abisal"] = {
23683,
},
["Aumentar daño por hechizo 84"] = {
23728,
},
["Aumentar daño por hechizo 64"] = {
23730,
},
["Aumentar daño por hechizo 56"] = {
23732,
},
["Wilt"] = {
23772,
},
["Sufrimiento de sanidad"] = {
23773,
},
["Reacción del sistema"] = {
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
["Transformación venóxica"] = {
23849,
},
["Revitalizar"] = {
23863,
23864,
1232117,
1232119,
},
["Serpiente parasitaria"] = {
23865,
23867,
468473,
468474,
},
["Invocar a serpiente parasitaria"] = {
23866,
},
["Aumentar daño por hechizo 71"] = {
23929,
},
["Transformación de Jeklik"] = {
23966,
},
["Veneno tranquilizante"] = {
24002,
24003,
},
["Mejunje inestable"] = {
1233849,
1233852,
},
["Transformación Mar'li"] = {
24084,
},
["Salva de descarga de veneno"] = {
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
["Raices hierbales"] = {
24152,
},
["Maraña hierbal"] = {
24170,
},
["Transformación Arlokk"] = {
24190,
},
["Aumentar daño por hechizo 47"] = {
24196,
},
["Aumentar daño por hechizo 840"] = {
24243,
},
["¡Abejas asesinas!"] = {
24265,
},
["Invocar nube de veneno"] = {
24319,
26590,
1215091,
1287496,
},
["Sangre envenenada"] = {
24320,
24321,
26744,
},
["Sifón de sangre"] = {
24323,
},
["Aguijón de dracoleón"] = {
24335,
24336,
26180,
26233,
},
["Frasco de diamante"] = {
24427,
363880,
},
["Aumentar daño por hechizo 24"] = {
24595,
},
["Veneno intoxicante"] = {
24596,
1233883,
},
["Aspecto de Mar'li"] = {
24686,
},
["Aspecto de Venoxis"] = {
24688,
},
["Debilitar"] = {
24725,
1288447,
1293874,
1307882,
},
["Niebla del sueño"] = {
24779,
24781,
367720,
367721,
367724,
367728,
},
["Invocar a espíritu de druida demente"] = {
24795,
24796,
1214082,
1214086,
},
["Niebla envolvente"] = {
24813,
24814,
},
["Respiración nociva"] = {
24818,
1213170,
},
["Ola de relámpagos"] = {
24819,
},
["Forma de lechúcico lunar (Pasivo)"] = {
24905,
},
["Aura de lechúcico lunar"] = {
24907,
},
["Trampa fétida"] = {
24918,
},
["Nauseabundo"] = {
24919,
},
["Tótem espiritual"] = {
25000,
25001,
},
["Marca de la naturaleza"] = {
25040,
25041,
25042,
},
["Aura de la naturaleza"] = {
25044,
},
["Corriente"] = {
25060,
},
["Aumentar daño por hielo 20"] = {
25066,
},
["Reflejos de cobra"] = {
25076,
},
["Maestría en Agua"] = {
25102,
},
["Aumentar daño con hechizos 8"] = {
25109,
},
["Aumentar daño con hechizos 16"] = {
25110,
},
["Aumentar daño con hechizos 24"] = {
25111,
},
["Aumentar daño por hechizo 36 y 1% crítico"] = {
25113,
},
["Aura asquerosa de moquito"] = {
25163,
},
["Debilidad natural"] = {
25180,
},
["Debilidad Arcana"] = {
25181,
},
["Picar"] = {
25185,
26077,
},
["Catalizador Colmen'Zara"] = {
25187,
},
["Carga de aguijonero"] = {
25190,
25191,
26081,
26082,
},
["Frog Self (TEST)"] = {
25199,
},
["Gapo abominable"] = {
25262,
},
["Veneno mortal V"] = {
25349,
434316,
},
["Copia de Veneno mortal IV"] = {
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
["Escupir"] = {
25383,
27919,
},
["Chocatrueno"] = {
25599,
},
["Trampa de arena"] = {
25656,
},
["Aguijonero de veneno"] = {
25748,
},
["Pulverizador de aguijonero"] = {
25749,
},
["Vapores tóxicos"] = {
25786,
},
["Arena de extinción"] = {
25838,
},
["Viscido refundido"] = {
25896,
},
["Aire sosegado"] = {
25909,
},
["Toxina"] = {
25989,
26575,
},
["Veneno nocivo"] = {
26053,
1215752,
1233901,
},
["Catalizador Vekniss"] = {
26078,
},
["Pisotón de trueno"] = {
26090,
26187,
26188,
1264455,
},
["Ruptura terrenal"] = {
26478,
371049,
},
["Explosión de arena"] = {
26102,
},
["Cólera del clamatormentas"] = {
26121,
},
["Respuesta al enigma"] = {
26129,
},
["Bonus de juicio de vengador"] = {
26130,
},
["Bonus de escudo de maná por Ajuar de los Secretos ocultos"] = {
26131,
},
["Haz ocular"] = {
26134,
341722,
370179,
},
["Armadura de batalla de justicia eterna"] = {
26135,
},
["Aumentar daño por hechizo 53"] = {
26142,
},
["Aumentar daño por hechizo 59"] = {
26155,
},
["Aumentar daño por hechizo 60"] = {
26158,
},
["Excavar"] = {
26382,
},
["Ácido digestivo"] = {
26220,
26476,
26479,
},
["Mordedura de viuda"] = {
26226,
},
["Aumentar daño por hechizo 68"] = {
26227,
},
["Aumentar daño por hechizo 72"] = {
26395,
1232477,
},
["Rocío ácido"] = {
26419,
},
["Explosión de choque"] = {
26458,
},
["Aumentar daño por hechizo 80"] = {
26459,
},
["Aumentar daño por hechizo 76"] = {
26460,
},
["Escudo persistente"] = {
26470,
},
["Anular"] = {
26552,
468078,
},
["Invocar a babosa tóxica"] = {
26577,
26584,
},
["Símbolos de vida inagotable"] = {
26976,
},
["Vómitos de bilis"] = {
27807,
469537,
},
["Detonar maná"] = {
27819,
},
["Detonación de maná"] = {
27820,
},
["Sacudida virósica"] = {
27891,
},
["Carga positiva"] = {
28059,
28062,
29659,
370835,
370852,
},
["Carga negativa"] = {
28084,
28085,
29660,
370836,
370854,
},
["Cambio de polaridad"] = {
28089,
},
["Cadena de Stalagg"] = {
28096,
},
["Cadenade Telsa"] = {
28108,
},
["Cadena Feugen"] = {
28111,
},
["Destello"] = {
28127,
},
["Rastro de babosa"] = {
28137,
},
["Aumentar daño por hechizo 150"] = {
28141,
},
["Pulverizador de babosa"] = {
28157,
},
["Guardia salvaje"] = {
28162,
},
["Guardia de hielo"] = {
28164,
},
["Aumentar daño por hechizo 46"] = {
28264,
},
["Tótem de relámpagos"] = {
28294,
28297,
},
["Bola de relámpagos"] = {
28299,
},
["Copia de Onda de curación"] = {
28304,
},
["Descarga de babosa"] = {
28311,
32309,
},
["Disparo de babosa"] = {
28318,
},
["Nube embalsamadora"] = {
28322,
},
["Copia de Nube enfermiza"] = {
28356,
28357,
},
["Aumentar daño por hechizo 49"] = {
28360,
},
["Gas tóxico"] = {
28370,
30074,
418442,
},
["Carga de veneno"] = {
28431,
},
["Aumentar daño por hechizo 132"] = {
28530,
},
["Trampa arácnida"] = {
28622,
},
["Aumentar daño por hechizo 85"] = {
28687,
},
["Abrazo de la viuda"] = {
28797,
},
["Caminasueños"] = {
437416,
437418,
},
["Bendición de la zarpa"] = {
28750,
},
["Aumentar daño por hechizo 51"] = {
28767,
},
["Veneno necrótico"] = {
28776,
1291932,
},
["Enjambre de langostas"] = {
28786,
},
["Aumentar daño por hechizo 126"] = {
28792,
},
["Poder totémico"] = {
28824,
28825,
28826,
28827,
1220683,
1220684,
1220685,
1220686,
},
["Aumentar daño por hechizo 113"] = {
28841,
},
["Daños por hechizos de no-muertos 26 aumentados"] = {
28876,
},
["Daño con hechizos a no-muertos aumentado 58"] = {
28890,
},
["Descarga eléctrica"] = {
29151,
1220535,
},
["Copia de Lluvia de descarga de veneno"] = {
29169,
},
["Copia de Traslación"] = {
29207,
},
["Florecer fungal"] = {
370337,
},
["Lluvia ácida"] = {
29325,
445571,
445575,
448223,
448246,
},
["Ola de la Peste"] = {
29350,
},
["Pulverizador de telaraña"] = {
29484,
},
["Flecha de Escarcha"] = {
29501,
},
["Llamar a todos los zombis destripados"] = {
29681,
29682,
},
["Torbellino"] = {
466799,
},
["Aura de veneno"] = {
29865,
},
["Fiebre decrépita"] = {
29998,
1235327,
},
["Pulverizador de veneno"] = {
30043,
},
["Gas"] = {
30075,
},
["Ráfaga de babosa"] = {
30109,
},
["Esporas mutadas"] = {
30110,
30111,
},
["Mordedura pútrida"] = {
30113,
},
["Copy of Increase Spell Dam 23"] = {
30776,
},
["Aumentar daño con hechizos 23 - Magíster"] = {
30777,
},
["Aumentar daño con hechizos 23 - Calígine"] = {
30778,
},
["Aumentar daño con hechizos 23 - Devoción"] = {
30779,
},
["Aumentar daño con hechizos 23 - Elementos"] = {
30780,
},
["Bendición de la Naturaleza"] = {
1315427,
},
["QATest +1000 Spell Dmg"] = {
31750,
},
["Aspecto de la víbora"] = {
34074,
415424,
},
["Regreso totémico"] = {
36936,
39104,
1323420,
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
["Electricidad estática"] = {
366305,
366541,
369292,
},
["Descarga electroestática"] = {
366315,
366645,
},
["[DNT] Static Pulse"] = {
366720,
},
["Aliento de esmeralda"] = {
366966,
366967,
366969,
366970,
},
["Cableado defectuoso"] = {
367476,
367507,
368000,
368003,
368130,
368136,
},
["Aliento de sueño"] = {
367884,
367886,
367887,
367888,
367897,
},
["Descarga saltarina"] = {
368238,
368261,
},
["Zarzas de la Pesadilla"] = {
368324,
368329,
},
["Pulso de relámpagos"] = {
368615,
368616,
},
["[DNT] Firemaw Cosmetic Electricity"] = {
368720,
},
["[DNT] Faulty Wiring"] = {
368716,
},
["Sobrecarga estática"] = {
368724,
},
["Podredumbre ilusoria"] = {
370100,
},
["Máscara de muerte"] = {
370436,
},
["Descarga de caos"] = {
403629,
},
["Chaparrón torrencial"] = {
404433,
405953,
429984,
},
["Mareas vivas"] = {
408521,
1239242,
1239243,
},
["Golpe descontrolado"] = {
407973,
},
["Crecimiento salvaje"] = {
408120,
1238214,
1238215,
},
["Flor de vida"] = {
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
["Furia de la naturaleza"] = {
466436,
},
["Sobrecarga de relámpagos"] = {
408438,
},
["Arma vorágine"] = {
408498,
},
["Escudo de agua"] = {
408510,
408511,
},
["Camino de la tierra"] = {
408531,
408680,
},
["Espíritu del alfa"] = {
408696,
},
["Guía ancestral"] = {
409324,
409333,
409337,
},
["Disparo de quimera"] = {
409433,
},
["Disparo de quimera: serpiente"] = {
409493,
436393,
436394,
436395,
},
["Disparo de quimera: víbora"] = {
409494,
},
["Disparo de quimera: escórpido"] = {
409495,
},
["Corazón del león"] = {
409583,
},
["Furia de Tempestira"] = {
414800,
},
["Defensa salvaje"] = {
410144,
},
["Infección necrótica"] = {
410163,
},
["Ola de sanación"] = {
411210,
1282611,
411220,
411239,
438019,
438338,
438339,
450603,
1289998,
1283422,
1283680,
},
["Atronar"] = {
1213464,
},
["Semilla viviente"] = {
414680,
414683,
},
["Fuego solar"] = {
414684,
414687,
414689,
},
["Tótem Viento Furioso corrupto"] = {
414691,
414739,
},
["Espíritu durmiente"] = {
414722,
},
["Tótem Escudo de relámpagos corrupto"] = {
414760,
414763,
414783,
},
["Summon Lightning VFX"] = {
415093,
},
["Coherencia"] = {
415096,
},
["Maña mental"] = {
415144,
},
["Lluvia de sanación"] = {
415236,
415240,
415242,
},
["Vida terrestre"] = {
415292,
},
["Floración"] = {
417146,
417147,
417148,
1288559,
1290041,
1328622,
},
["Lepra invasora"] = {
418441,
},
["En marcha"] = {
420543,
},
["Lanza de relámpagos"] = {
420684,
},
["Daga de guardamano"] = {
462752,
},
["Picadura de serpiente"] = {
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
["Despertar ancestral"] = {
425858,
425861,
425864,
},
["Tótem señuelo"] = {
425874,
425876,
436390,
436391,
},
["Inspiración de campo de batalla"] = {
426811,
434446,
},
["Toque de sanación"] = {
426821,
462585,
},
["Genio del campo de batalla"] = {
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
["Maestro de batalla supremo"] = {
427089,
427090,
427091,
},
["T03 - Evento JcJ de Vallefresno - Beneficio de área de líder - Control de poder de la Alianza"] = {
427123,
},
["Corrosión"] = {
427625,
},
["Invocar gotitas corrosivas"] = {
428700,
},
["Inestabilidad elemental"] = {
428710,
428761,
429543,
},
["Piel de corteza"] = {
428713,
1289128,
},
["Charco corrosivo"] = {
428732,
},
["T03 - Evento JcJ de Vallefresno - Muerte de líder de la Alianza"] = {
429432,
434436,
434698,
},
["T03 - Evento JcJ de Vallefresno - Muerte de líder de la Horda"] = {
429436,
434435,
},
["Lluvia de estrellas"] = {
457844,
457847,
458684,
},
["Maremotos"] = {
432041,
},
["Trueno ondulante"] = {
432129,
452154,
},
["Honor entre ladrones"] = {
432266,
},
["Arco estático"] = {
433251,
442222,
442223,
442225,
442241,
},
["Explosión torrencial"] = {
433254,
},
["Saliendo de la tormenta"] = {
433354,
433559,
},
["Pulso magnético"] = {
433355,
433359,
433363,
433368,
460773,
461156,
461188,
1253371,
},
["Protocolo de confusión"] = {
433398,
},
["Quemadura por radiación"] = {
433546,
},
["Nube irradiada"] = {
434165,
434167,
434168,
434948,
},
["Cargado"] = {
441448,
1270893,
},
["Invocar pringue irradiado"] = {
434358,
434370,
434371,
434372,
434762,
},
["Emisión tóxica"] = {
434398,
434399,
},
["Mareo por radiación"] = {
434724,
438727,
},
["Radiación ambiental"] = {
434725,
434927,
},
["Vigor tóxico"] = {
434941,
},
["Desmantelar"] = {
435467,
439164,
442206,
},
["Bomba de radiación de alto rendimiento"] = {
443813,
},
["Raíces enredadoras"] = {
435991,
460690,
1213253,
1263640,
1294112,
1303308,
1316480,
1320095,
},
["¿Radiación?"] = {
436059,
},
["Tormenta de sangre"] = {
436413,
},
["Alma de Stromgarde"] = {
436443,
},
["Tajo cortezasanguina"] = {
436481,
},
["Protocolo de defensa: adiós"] = {
436534,
},
["Cableado pelado"] = {
436825,
436827,
},
["Balido binario"] = {
436828,
},
["Lana estática"] = {
436829,
436830,
436831,
},
["Aliento corrosivo"] = {
437353,
1294601,
},
["Veneno letárgico"] = {
437390,
437425,
},
["Enjambre carroñero"] = {
460758,
460761,
460762,
460763,
},
["Vigorización"] = {
437999,
},
["Cuadrícula eléctrica"] = {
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
["Dardo envenenado"] = {
438089,
1263989,
},
["Devorar"] = {
438101,
447037,
448824,
},
["Gas nauseabundo"] = {
438130,
438136,
446925,
},
["Porquería"] = {
438142,
},
["Martillo peligroso"] = {
438726,
439342,
439343,
},
["Bomba radioactiva"] = {
438730,
439672,
441282,
},
["Ventilación tóxica"] = {
438732,
440471,
441455,
},
["¡Alto voltaje!"] = {
438735,
440486,
440656,
},
["Arma Viento Furioso"] = {
439431,
461636,
},
["Veneno sebáceo"] = {
439471,
},
["Veneno entumecedor"] = {
439472,
},
["Veneno atrófico"] = {
439473,
},
["Árbol de vida (pasiva)"] = {
439734,
},
["Ingenio"] = {
1242688,
},
["Caza de espíritu"] = {
440609,
},
["Aliento de ácido"] = {
442622,
},
["Sacudida de alas"] = {
442623,
443766,
443793,
},
["Sacudida de alas retardada"] = {
442625,
443827,
443830,
},
["Semilla de renovación"] = {
443678,
},
["Resguardo esmeralda"] = {
443302,
},
["Forma de lechúcico lunar (pasiva)"] = {
443359,
},
["Flor de sanación"] = {
443464,
},
["Haz de estatua"] = {
443540,
},
["Efecto de Semilla de renovación"] = {
443631,
},
["Desbordamiento cáustico"] = {
443856,
},
["[DNT] Safe zone"] = {
443910,
},
["Sueño lúcido"] = {
445158,
445235,
},
["Disparo ácido"] = {
445517,
},
["¡Ardiendo!"] = {
445555,
},
["Tonel inestable"] = {
445940,
},
["Gritos de linaje corrupto"] = {
446219,
},
["Desprendimiento de rocas"] = {
446265,
446270,
461463,
461466,
},
["Niebla onírica"] = {
446274,
446275,
449879,
},
["Aliento virulento"] = {
446294,
},
["Rugido desgarrafallas"] = {
446298,
447280,
447282,
447283,
},
["Triple descarga"] = {
446319,
},
["Arcadas repugnantes"] = {
446348,
449203,
},
["Animar llama"] = {
446410,
446444,
},
["Aumentar daño con hechizos +9"] = {
446458,
},
["Lamento del soñador"] = {
446468,
},
["Aliento corrupto"] = {
446487,
},
["Corrupción propagadora"] = {
446506,
},
["Disparo apestado"] = {
446573,
},
["Sueños desecados"] = {
446639,
},
["Ojos atentos"] = {
446703,
},
["Rugido de la arboleda"] = {
446711,
446712,
},
["[DNT] Spawn Nightmare Vines"] = {
447032,
447033,
},
["Acumulación estática"] = {
447267,
},
["Ensueño lúcido"] = {
449422,
},
["Flema de ácido"] = {
450663,
1215757,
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
["Debilidad revelada"] = {
455868,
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
["Estimular"] = {
456195,
},
["Agazapar"] = {
456333,
},
["Lanzamiento libre"] = {
457342,
467735,
},
["S03 - Item - T1 - Shaman - Elemental 4P Bonus"] = {
457520,
},
["S03 - Item - T1 - Shaman - Elemental 6P Bonus"] = {
457524,
},
["Cruzado"] = {
458112,
},
["Efecto de túmulo de barro"] = {
458389,
},
["Veneno oculto I"] = {
458820,
462286,
},
["Bomba de arena"] = {
458979,
458996,
},
["Devastación del Destructor"] = {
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
["Lágrimas corruptas"] = {
460509,
460510,
460512,
460514,
460515,
},
["Explosión de hongos"] = {
460560,
},
["Látigo espinoso"] = {
460658,
},
["Piel demoníaca"] = {
460673,
},
["Agarre de la Naturaleza"] = {
460684,
1294111,
},
["Toque de sanación débil"] = {
1286951,
},
["Lanza flamígera"] = {
461047,
},
["Charco de magma"] = {
461140,
},
["Tótem de vitalidad terránea"] = {
461300,
},
["Arma Muerdepiedras"] = {
461635,
},
["Aumentar daño con hechizos 29"] = {
461697,
},
["Ley de la naturaleza"] = {
463873,
},
["Zarcillos del aire"] = {
466211,
},
["Poza tóxica"] = {
466448,
1215421,
1233911,
},
["Vientos de ciclón"] = {
466774,
1289941,
},
["Céfiro"] = {
466870,
},
["Bendición de Hethiss"] = {
466903,
466909,
},
["Aumentar daño con hechizos 77"] = {
466938,
},
["Borrasca"] = {
466987,
472870,
},
["Bendición de Hir'eek"] = {
467103,
},
["Bendición de Shirvallah"] = {
467127,
},
["Gracia de sanación"] = {
467204,
},
["Tempestad"] = {
467275,
467468,
},
["Relámpago"] = {
467366,
467827,
467829,
467831,
1310385,
},
["Aumentar daño con hechizos 86"] = {
467432,
},
["Fulminación"] = {
467611,
468503,
},
["Relámpago con toma de tierra"] = {
467810,
},
["Picadura colateral"] = {
467826,
},
["¡Tráeme una cosita!"] = {
468027,
},
["Trueno Furioso"] = {
468157,
},
["¡Rueda!"] = {
468195,
468199,
},
["Invocar serpiente parasitaria"] = {
468472,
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
["Tormenta desatada"] = {
468782,
},
["Babosa cáustica"] = {
468925,
},
["Salva de Tierra"] = {
469057,
},
["Veneno de cría"] = {
469132,
},
["Sacudida vírica"] = {
469548,
},
["Pisotón atronador"] = {
469878,
470103,
},
["Ídolo de enfoque felino"] = {
470270,
},
["Aumenta 36 p. el daño con hechizos y un 1% el golpe crítico"] = {
471402,
},
["Arrullo Cantaflor"] = {
473399,
},
["Bendición de Neptulon"] = {
473403,
},
["Inmerso"] = {
474126,
},
["Enjambre de pensamientos"] = {
474148,
},
["Visiones del profeta"] = {
474198,
474214,
},
["Génesis"] = {
1213163,
},
["Determinación del Guardia de batalla"] = {
1213241,
},
["Maldición de descomposición"] = {
1213258,
1213259,
},
["Sudario terráneo"] = {
1220675,
1220678,
},
["Compañero de la baliza"] = {
1213377,
},
["Golpe de relámpagos"] = {
1213418,
1268650,
},
["Disco reactivo de potencia afinado"] = {
1213964,
},
["Innovación desatada"] = {
1213970,
},
["Aumentar el daño con hechizos 45 y 1% crítico"] = {
1214006,
},
["Relámpago divergente"] = {
1214440,
},
["Veneno oculto II"] = {
1214170,
},
["Ídolo de salud"] = {
1214290,
},
["Aumentar daño con hechizos 81"] = {
1214376,
},
["Aumentar daño con hechizos 50"] = {
1214377,
},
["Aumentar daño con hechizos 49"] = {
1214378,
},
["Aumentar daño con hechizos 54"] = {
1214379,
},
["Aumentar daño con hechizos 55"] = {
1214380,
1248606,
},
["Aumentar daño con hechizos 61"] = {
1214381,
},
["Aumentar daño con hechizos 62"] = {
1214382,
},
["Aumentar daño con hechizos 63"] = {
1214383,
},
["Aumentar daño con hechizos 65"] = {
1214384,
},
["Aumentar daño con hechizos 67"] = {
1214385,
},
["Aumentar daño con hechizos 69"] = {
1214386,
},
["Aumentar daño con hechizos 70"] = {
1214387,
},
["Aumentar daño con hechizos 82"] = {
1214388,
},
["Ráfaga nociva"] = {
1215202,
1220637,
},
["Resistencia a la Naturaleza"] = {
1215511,
},
["Picadura de dracoleón"] = {
1215753,
},
["[DNT] Frenzy Ramp"] = {
1215756,
},
["Aliento nocivo"] = {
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
["Hunter Pet Healup [DNT]"] = {
1217353,
},
["Erupción de saco de huevos"] = {
1218212,
},
["Frenesí rabioso"] = {
1218358,
},
["Ráfaga de hongos"] = {
1219166,
},
["(DNT) Proximity Check"] = {
1219289,
1219290,
},
["Aumentar daño con hechizos 96"] = {
1219415,
1220666,
},
["Aumentar daño con hechizos 106"] = {
1220635,
},
["Aumentar daño con hechizos 127"] = {
1220738,
},
["Vinculado a la tierra"] = {
1238289,
},
["Golpe de tormenta mejorado"] = {
1238931,
},
["Daño con hechizos a no-muertos aumentado 61"] = {
1223795,
},
["Floración presta"] = {
1226035,
},
["Rejuveneciendo"] = {
1226038,
},
["Rejuvenecimiento salvaje"] = {
1226046,
},
["Oleada solar"] = {
1226105,
},
["Oleada lunar"] = {
1226106,
},
["Absolución"] = {
1226500,
},
["Tierra presta"] = {
1227088,
},
["Olas de sanación"] = {
1227108,
},
["Chispa de vida"] = {
1227160,
},
["Fisura salvaje"] = {
1230123,
},
["Disparo enredador"] = {
1230279,
},
["Gran cruzado"] = {
1231126,
},
["Putrefacción"] = {
1231261,
1315449,
},
["Comer manzana"] = {
1231444,
},
["Veneno veloz"] = {
1231579,
},
["Fuerza de la marea"] = {
1231585,
},
["Aumentar daño con hechizos 169"] = {
1232153,
},
["Aumentar daño con hechizos 157"] = {
1232155,
},
["Aumentar daño con hechizos 144"] = {
1232157,
},
["Gran inquisidor"] = {
1232170,
},
["Aumentar daño con hechizos 133"] = {
1232188,
},
["Aumentar daño con hechizos 74"] = {
1232478,
},
["Aumentar daño con hechizos 75"] = {
1232479,
},
["Aumentar daño con hechizos 78"] = {
1232480,
},
["[DNT] Retribution Aura"] = {
1232706,
},
["Trueno y lava"] = {
1233835,
},
["Coagulante tóxico"] = {
1233880,
},
["Charco tóxico"] = {
1234708,
},
["Maderas viles"] = {
1240694,
1240706,
1240707,
1263985,
},
["Maldición de la cosecha"] = {
1242913,
},
["Aliviado"] = {
1252716,
},
["Habilidad en minería"] = {
1265945,
1265947,
},
["Habilidad en herboristería"] = {
1265953,
1265956,
},
["Habilidad en desuello"] = {
1265955,
1265957,
},
["Detonación de pesadilla"] = {
1246364,
1246365,
},
["Púa de viento"] = {
1248802,
1301968,
},
["Babas contaminadas de energía vil"] = {
1248947,
},
["Furia de los ancestros"] = {
1249012,
},
["Enfermedad vil persistente"] = {
1249033,
},
["Poción de humo cáustico"] = {
1252543,
},
["Poción de humo desorientador"] = {
1252546,
},
["Aumentar daño con hechizos 94"] = {
1251890,
},
["Aumentar fuerza 20 - Conjunto imperial"] = {
1251984,
},
["Sangre venenosa"] = {
1251995,
},
["Aumentar agilidad 18 - Conjunto imperial"] = {
1251987,
},
["Salva hedionda"] = {
1253552,
},
["Aliento repugnante"] = {
1253722,
1297653,
},
["Golpear un tambor"] = {
1253916,
1253958,
},
["Ascensor"] = {
1254021,
},
["Claro"] = {
1254290,
},
["Pulverizador de mofeta"] = {
1255938,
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
["(DNT) Mushrooms Visual Aura"] = {
1258381,
},
["Caminar sobre el aire"] = {
1259416,
1308663,
},
["Descarga"] = {
1259652,
},
["Visión cielonata"] = {
1259686,
},
["Bendición elemental"] = {
1259688,
},
["¡Eureka!"] = {
1259812,
1259813,
1259817,
1259821,
1259823,
},
["Explosión de viento"] = {
1260576,
},
["Flema putrefacta"] = {
1263733,
},
["Cuchilla de viento"] = {
1263979,
},
["Explosión sónica"] = {
1264478,
1264479,
1264480,
1264481,
1264482,
},
["Caída onírica"] = {
1269185,
1327341,
},
["Asimilación"] = {
1269532,
},
["Malignidad"] = {
1269624,
},
["Tumba de seda"] = {
1269632,
1269767,
1269770,
},
["Tormenta de polvo"] = {
1316382,
},
["Cólera cósmica"] = {
1270178,
},
["Agonía enraizada"] = {
1270260,
},
["Rayo esmeralda"] = {
1270262,
1296416,
},
["Ataque de viento"] = {
1270400,
},
["Ramas aplastantes"] = {
1270998,
1271000,
1271001,
},
["Arrebato angustiado"] = {
1271091,
},
["Domesticar vuldren"] = {
1271102,
},
["Flema de tósigo"] = {
1271513,
1303309,
},
["Sollozo truculento"] = {
1271848,
},
["Agonía dolorosa"] = {
1271867,
},
["Regalo de Halaan"] = {
1272014,
},
["Salto tormentoso"] = {
1272962,
},
["Aplicar cataplasma"] = {
1276047,
1311523,
},
["Domesticar jabalí"] = {
1277851,
},
["Domesticar lobo"] = {
1278060,
},
["Domesticar oso"] = {
1278061,
},
["Domesticar reptador"] = {
1280004,
},
["Domesticar zancavendavales"] = {
1280044,
},
["Cristal de canalización"] = {
1285983,
},
["Viento aullador"] = {
1286358,
},
["Aflicción prismática"] = {
1286043,
1288607,
},
["Fuerza de la luna"] = {
1307848,
},
["Debilidad esmeralda"] = {
1289126,
},
["Influencia esmeralda"] = {
1289127,
},
["Debilidad astral"] = {
1289131,
},
["Influencia astral"] = {
1289132,
},
["Enjambre de insectos masivo"] = {
1289133,
},
["Guía lunar"] = {
1289134,
1289135,
},
["Guía salvaje"] = {
1289138,
1289139,
},
["Enraizado"] = {
1312340,
},
["Mordedura infectada"] = {
1290060,
},
["Venganza sigmoidea"] = {
1291099,
},
["Marca de lo Salvaje"] = {
1291335,
1310503,
},
["Veneno onírico"] = {
1291806,
},
["Nova de peste"] = {
1293327,
},
["Malaespina"] = {
1293333,
},
["Visión lejana de Farsen"] = {
1293681,
},
["Puños de puerco"] = {
1293782,
},
["Lanza venenosa"] = {
1294189,
},
["Trampa de veneno"] = {
1295579,
},
["Poder reciclado"] = {
1297672,
},
["Aumentar daño con hechizos a no-muertos 32"] = {
1298518,
},
["Miasma apestosa"] = {
1298627,
1298630,
},
["Electrocución"] = {
1299444,
},
["Energía demoníaca"] = {
1302191,
},
["Magnetizar"] = {
1302357,
},
["Electrocutar"] = {
1302717,
1302718,
},
["Fotosintético"] = {
1302875,
},
["Fuga de maná"] = {
1303505,
},
["Asertividad de Mol'dar"] = {
1304753,
},
["Baluarte de estaciones perdidas"] = {
1306677,
},
["Aura de relámpagos"] = {
1307008,
1307018,
},
["Marca de Ala'ro"] = {
1307370,
},
["Voluntad del vincularraíces"] = {
1307520,
},
["Prisma de dualidad"] = {
1308131,
},
["Hojas envenenadas"] = {
1308474,
},
["Despertando"] = {
1312364,
},
["Aliento de descomposición"] = {
1315237,
},
["Deflagración de esporas"] = {
1315458,
},
["Daño en el tiempo pasivo"] = {
1315859,
},
["Electrochoque con toma de tierra"] = {
1315996,
},
["Cólera contundente"] = {
1316680,
},
["Broche del Bosque de las Runas perfumado"] = {
1318324,
},
["Probabilidad de golpear con hechizos de criaturas modificada"] = {
1319206,
},
["Celeridad de criaturas modificada"] = {
1319446,
},
["Vientos del desierto"] = {
1320580,
},
["Arreglar piedra de viento"] = {
1320965,
},
["Recopilar datos"] = {
1320972,
},
["Asustar bestia"] = {
1324506,
1324507,
1324510,
},
["Ahuyentar a no-muertos"] = {
1324543,
1324545,
1324546,
},
["Barrera desenterrada"] = {
1324685,
},
["L70 ETC Earthquake"] = {
1325800,
},
["Resguardo del Pacto Endrino"] = {
1326056,
},
["Ahuyentar el mal"] = {
1328372,
1328373,
1328374,
},
["Arcanum de vinculación"] = {
1314330,
},
["Poner en salmuera"] = {
1282842,
1282843,
1282844,
},
["Germinar"] = {
1291515,
1291548,
},
["Esporas"] = {
1291516,
},
["Cegado"] = {
1291554,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
