local _, database = ...
if database.expansion ~= "Forever" or database.spellDataLoaded then return end

local spells = {
["Toque mortífero"] = {
5,
},
["Ventisca"] = {
10,
6141,
},
["Drenaje de maná"] = {
1292706,
},
["Palabra de poder: escudo"] = {
17,
592,
600,
3747,
6065,
6066,
},
["Aturdir"] = {
56,
17308,
23454,
436473,
461579,
461628,
},
["Sprint (TEST)"] = {
47,
},
["Puñalada"] = {
25300,
},
["Celeridad"] = {
65,
13494,
13533,
14824,
14825,
14826,
14827,
14828,
14829,
21165,
29413,
29414,
29415,
29416,
29417,
29418,
460455,
},
["Invisibilidad inferior"] = {
66,
3680,
20408,
},
["Golpe heroico"] = {
25286,
},
["Entorpecer"] = {
89,
18381,
},
["Desmembramiento"] = {
1324687,
},
["Paso en el tiempo"] = {
463001,
1221794,
},
["Cadenas de hielo"] = {
113,
512,
},
["Descarga de Escarcha"] = {
116,
205,
837,
7322,
13439,
25304,
},
["Polimorfia"] = {
28271,
28272,
434754,
},
["Nova de Escarcha"] = {
122,
865,
6131,
463448,
},
["Ojo de Kilrogg"] = {
126,
},
["Piedra de hechizo"] = {
1237152,
1237156,
1237159,
},
["Caída lenta"] = {
130,
12438,
},
["Respiración acuática"] = {
131,
7178,
11789,
1320643,
1324752,
},
["Detectar invisibilidad inferior"] = {
132,
6512,
},
["Bola de Fuego"] = {
133,
143,
145,
3140,
10578,
13438,
15662,
16413,
16415,
18082,
18199,
18796,
21159,
21162,
25306,
},
["Escudo de Fuego"] = {
11350,
20322,
20323,
20324,
20326,
20327,
},
["Renovar"] = {
139,
6074,
6075,
6076,
6077,
6078,
25315,
},
["Armadura de Escarcha"] = {
7300,
7301,
},
["Corrupción"] = {
172,
6222,
6223,
13530,
16985,
17510,
18088,
18656,
25311,
},
["Ralentizar"] = {
246,
6146,
},
["Invocar esqueleto"] = {
17490,
},
["Area Death (TEST)"] = {
265,
},
["Escudo de relámpagos"] = {
324,
325,
905,
945,
},
["Ola de sanación"] = {
332,
547,
913,
939,
959,
25357,
},
["Raíces enredadoras"] = {
339,
1062,
5195,
5196,
9852,
9853,
},
["Inmolar"] = {
707,
1094,
2941,
25309,
1316865,
},
["Provocar"] = {
355,
},
["Purgar"] = {
370,
},
["Descarga de relámpagos"] = {
403,
529,
548,
915,
943,
13482,
13527,
14119,
18081,
18089,
19874,
23592,
434842,
1292679,
1292851,
},
["Cadena de relámpagos"] = {
421,
16921,
21179,
461686,
461687,
463641,
463946,
468671,
},
["Beber"] = {
430,
431,
432,
1133,
1135,
1137,
22734,
24355,
29007,
468767,
1330734,
},
["Comida"] = {
433,
434,
435,
1127,
1129,
1131,
2639,
5004,
5007,
6410,
7737,
10256,
24005,
24707,
24869,
25660,
29008,
29073,
470362,
470369,
1225769,
1225771,
1225772,
},
["Restaurar maná"] = {
437,
438,
2023,
11903,
17530,
17531,
21395,
21396,
},
["Poción de sanación"] = {
439,
440,
441,
2024,
4042,
17534,
450106,
450107,
},
["Caballo marrón"] = {
458,
},
["Lobo grisáceo"] = {
459,
},
["Aura de devoción"] = {
17232,
},
["Espinas"] = {
467,
782,
1075,
15438,
1213813,
1213816,
1312955,
},
["Semental blanco"] = {
468,
16083,
},
["Semental negro"] = {
470,
},
["Semental palomino"] = {
471,
16082,
},
["Caballo pinto"] = {
472,
},
["Fracaso"] = {
5917,
},
["Eliminar maldición inferior"] = {
475,
},
["Escudo de Escarcha"] = {
476,
490,
6642,
},
["Elemental de agua"] = {
481,
766,
},
["Desbloqueo de Khadgar"] = {
491,
857,
1302297,
},
["Protección divina"] = {
498,
5573,
},
["Armadura de hielo"] = {
7302,
7320,
},
["Lobo fantasmal"] = {
519,
2645,
},
["Curar envenenamiento"] = {
526,
26677,
},
["Disipar magia"] = {
527,
988,
16908,
},
["Curar enfermedad"] = {
528,
2870,
},
["Embelesar (Poseer)"] = {
530,
},
["Voluntad implacable"] = {
533,
575,
910,
},
["Explosión de arrabio"] = {
534,
561,
900,
924,
952,
},
["Fuerza inmortal"] = {
537,
567,
},
["Anular enfermedad"] = {
2871,
},
["Resistencia al Fuego"] = {
541,
4057,
},
["Resguardo contra el Fuego"] = {
543,
},
["Caminar sobre el agua"] = {
546,
11319,
1299351,
},
["Anular veneno"] = {
550,
},
["Suprimir enfermedad"] = {
552,
},
["Regreso astral"] = {
556,
},
["Armadura de espíritu"] = {
560,
902,
},
["Redención"] = {
574,
7328,
},
["Lobo negro"] = {
578,
},
["Lobo rojo"] = {
579,
16080,
},
["Lobo gris grande"] = {
580,
},
["Lobo invernal"] = {
581,
},
["Punición"] = {
591,
598,
984,
1004,
6060,
1299631,
},
["Desvanecerse"] = {
1292765,
},
["Crear comida"] = {
587,
597,
990,
6129,
8736,
28612,
},
["Fuego interno"] = {
588,
602,
1006,
},
["Palabra de las Sombras: dolor"] = {
589,
594,
970,
992,
2767,
},
["Rezo de sanación"] = {
596,
996,
25316,
},
["Terror de fatalidad"] = {
603,
},
["Atenuar magia"] = {
604,
},
["Control mental"] = {
605,
},
["Putrefacción mental"] = {
606,
},
["Punición Sagrada"] = {
13519,
},
["Sanación inferior"] = {
2052,
2053,
},
["Palabra de las Sombras: fracaso"] = {
614,
999,
},
["Sello de poderío"] = {
626,
653,
662,
},
["Luz Sagrada"] = {
639,
647,
1026,
1042,
3472,
25292,
},
["Escudo divino"] = {
642,
1020,
},
["Hervor de sangre"] = {
650,
655,
661,
},
["Crear piedra de salud superior"] = {
657,
},
["Miedo"] = {
5782,
6213,
6215,
},
["Elixir de defensa menor"] = {
673,
},
["Desarmar"] = {
11879,
13534,
},
["Descarga de las Sombras"] = {
695,
705,
1088,
7617,
7619,
13440,
13480,
14106,
16408,
16409,
16784,
17483,
18138,
18205,
18211,
18214,
18217,
25307,
29626,
467740,
},
["Piel de demonio"] = {
696,
},
["Invocar diablillo"] = {
1366,
},
["Drenar vida"] = {
689,
699,
709,
16375,
16414,
18084,
18815,
21170,
24585,
26693,
29155,
446317,
461683,
461684,
468184,
1213862,
1213874,
1214208,
1220711,
},
["Invocar manáfago"] = {
8176,
8712,
8717,
},
["Crear piedra de alma"] = {
693,
},
["Invocar abisario"] = {
7728,
9221,
9222,
25112,
},
["Dormir"] = {
700,
1090,
3069,
9160,
448572,
461324,
},
["Descarga de fuego"] = {
461695,
1292152,
1293980,
1300753,
},
["Maldición de debilidad"] = {
702,
1108,
6205,
8552,
},
["Armadura demoníaca"] = {
706,
1086,
},
["Invocar súcubo"] = {
1403,
8674,
9223,
9224,
},
["Invocar íncubo"] = {
366881,
366894,
366902,
},
["Tranquilidad"] = {
740,
461718,
},
["Veneno"] = {
8313,
13518,
16400,
16401,
17511,
18077,
18197,
18203,
18208,
21952,
1291663,
1309315,
1317583,
},
["Primeros auxilios"] = {
746,
1159,
3267,
3268,
7926,
7927,
10838,
10839,
18608,
18610,
23567,
23568,
23569,
23696,
24412,
24413,
24414,
30020,
470345,
1290863,
1290865,
1290867,
},
["Cauce de salud"] = {
755,
3698,
3699,
3700,
},
["Piedra de fuego"] = {
758,
17945,
17947,
17949,
},
["Crea Ágata de maná"] = {
759,
},
["Fuego feérico"] = {
770,
778,
1070,
13424,
13752,
},
["Desgarrar"] = {
13318,
14118,
16403,
16406,
17153,
17504,
18075,
18078,
18200,
18202,
21949,
1294426,
1300787,
1320824,
},
["Rejuvenecimiento"] = {
774,
1058,
1430,
2090,
8070,
25299,
},
["Suprimir magia"] = {
776,
},
["Escape divino"] = {
789,
},
["Fervor"] = {
806,
},
["Hoguera básica"] = {
1307227,
},
["Meditación"] = {
1248756,
},
["Audacia"] = {
12733,
},
["Té verde"] = {
833,
},
["Armadura inferior"] = {
834,
},
["Talismán de la marea"] = {
835,
},
["Forma etérea"] = {
842,
3559,
},
["Polimorfia: oveja"] = {
851,
},
["Sello de rectitud"] = {
864,
3093,
3094,
},
["Exorcismo"] = {
879,
5614,
5615,
},
["Invisibilidad"] = {
885,
11392,
440505,
},
["Crear poción de fervor"] = {
898,
},
["Atronar"] = {
926,
6343,
13532,
},
["Resguardo contra lo Sagrado"] = {
936,
},
["Bomba mental"] = {
950,
},
["Regreso astral en grupo"] = {
967,
},
["Protección contra lo Sagrado"] = {
973,
7245,
17545,
},
["Protección contra las Sombras"] = {
976,
7242,
17548,
},
["Terror de agonía"] = {
980,
1014,
6217,
},
["Palabra de las Sombras: ofuscar"] = {
1003,
3086,
},
["Amplificar magia"] = {
1008,
},
["Bendición de protección"] = {
1022,
5599,
},
["Sello de furia"] = {
1037,
},
["Sacrificio"] = {
20381,
20382,
20383,
20384,
20385,
20386,
},
["Cauce de maná"] = {
1101,
},
["Sello de sabiduría"] = {
1105,
3713,
7327,
},
["Inferno"] = {
1122,
},
["Marca de lo Salvaje"] = {
1126,
5232,
5234,
6756,
},
["Cristal de protección"] = {
1138,
},
["Ojo frío"] = {
1139,
},
["Purificar"] = {
1152,
},
["Palabra de poder: entereza"] = {
1244,
1245,
2791,
},
["Invocar a abisario"] = {
1385,
},
["Transfusión de vida"] = {
1454,
1455,
1456,
},
["Intelecto Arcano"] = {
1459,
1460,
1461,
},
["Espíritu ardiente"] = {
3693,
},
["Domesticar bestia"] = {
1277794,
1278028,
1278029,
},
["Cargando"] = {
1538,
349858,
1223679,
},
["Bengala"] = {
10113,
},
["Atontado"] = {
13496,
},
["Enfurecer"] = {
12686,
446327,
},
["Levitar"] = {
1706,
},
["Maldición de las lenguas"] = {
1714,
},
["Sigilo"] = {
460228,
1300180,
},
["Explosión de cohetes"] = {
1940,
},
["Traslación"] = {
1953,
},
["Amago"] = {
25302,
},
["Picadura de serpiente"] = {
25295,
},
["Resurrección"] = {
2006,
2010,
},
["Espíritu ancestral"] = {
2008,
},
["Sanar"] = {
2054,
2055,
6063,
6064,
10577,
14053,
1317424,
},
["Sanación superior"] = {
2060,
25314,
},
["Tótem abrasador"] = {
8200,
},
["Visión mental"] = {
2096,
},
["Eviscerar"] = {
31016,
},
["Fogonazo"] = {
2120,
2121,
18816,
},
["Congelar"] = {
18799,
27867,
},
["Explosión de Fuego"] = {
2136,
2137,
2138,
29644,
461896,
},
["Contrahechizo"] = {
2139,
29443,
},
["Capa invernal ligera"] = {
2156,
},
["Botas invernales ligeras"] = {
2157,
},
["Botas de cuero refinado"] = {
2158,
},
["Chaleco de cuero blanco"] = {
2163,
},
["Guantes de cuero refinado"] = {
2164,
},
["Guerrera de cuero oscuro"] = {
2169,
},
["Elixir de fuerza menor"] = {
1245249,
},
["Elixir de agilidad inferior"] = {
2333,
},
["Elixir de entereza menor"] = {
2334,
},
["Poción de presteza"] = {
2335,
},
["Jarabe de las lenguas"] = {
2336,
2365,
},
["Crear piedra de hechizo"] = {
2362,
},
["Fuerza inferior"] = {
2367,
},
["Poción rejuvenecimiento"] = {
2370,
22729,
},
["Agilidad inferior"] = {
2374,
},
["Intelecto inferior"] = {
3166,
},
["Salud"] = {
2378,
},
["Velocidad"] = {
2379,
14530,
22863,
462149,
1213972,
},
["Resistencia"] = {
2380,
11364,
},
["Resistance (OLD)"] = {
2381,
},
["Toga de lino roja"] = {
2389,
},
["Toga de lana gris"] = {
2403,
},
["Pastel de hígado de Dentosangre"] = {
2542,
},
["Estofado de los Páramos de Poniente"] = {
2543,
},
["Pinza de cangrejo cocida"] = {
2545,
},
["Estofado Crestagrana"] = {
2547,
},
["Costillas de cerdo suculentas"] = {
2548,
},
["Kebab de lobo sazonado"] = {
2549,
},
["Experto cocinero"] = {
19886,
},
["Hoja afilada"] = {
2828,
},
["Choque"] = {
2606,
2607,
2608,
2609,
2610,
26415,
1213355,
},
["Tormenta de relámpagos"] = {
3087,
3088,
3214,
},
["Coraza rúnica de cobre"] = {
2667,
},
["Brazales de bronce férreos"] = {
2671,
},
["Coraza de bronce bañada en plata"] = {
2673,
},
["Machaque"] = {
1218360,
},
["Eliminar maldición"] = {
2782,
3750,
},
["Costillas de jabalí a la cerveza"] = {
2795,
},
["Cólera Sagrada"] = {
2812,
},
["Veneno mortal"] = {
2823,
},
["Veneno mortal II"] = {
2824,
},
["DONOTREUSE"] = {
2826,
2827,
},
["Hoja afilada II"] = {
2829,
},
["Hoja afilada III"] = {
2830,
},
["+8 de armadura y +1 de aguante"] = {
2831,
},
["+16 de armadura y +2 de aguante"] = {
2832,
1254738,
},
["Refuerzo para armadura pesado"] = {
2833,
},
["Ahuyentar no-muertos"] = {
2878,
5627,
},
["Suprimir veneno"] = {
2893,
14253,
},
["Fuego estelar"] = {
25298,
},
["Detectar invisibilidad"] = {
2970,
},
["Maldición de Stalvan"] = {
13524,
},
["Descarga de Fuego"] = {
9233,
13441,
13442,
15599,
18086,
18112,
18833,
20270,
20312,
20313,
20314,
20315,
20316,
23267,
1322295,
},
["Mejorar arma roma"] = {
3112,
},
["Mejorar arma roma II"] = {
3113,
},
["Mejorar arma roma III"] = {
3114,
},
["Agilidad"] = {
3160,
8115,
8116,
8117,
11328,
12174,
},
["Fuerza"] = {
3164,
8118,
8119,
8120,
12179,
},
["Intelecto"] = {
8096,
8097,
8098,
12176,
},
["Invulnerabilidad"] = {
3169,
},
["Elixir de sangre de trol menor"] = {
3219,
},
["Poción de resistencia a la magia menor"] = {
3172,
},
["Poción de limpieza contraveneno"] = {
3174,
},
["Poción de invulnerabilidad limitada"] = {
3175,
},
["Elixir de sangre de trol inferior"] = {
3222,
},
["Elixir de fuerza de ogro"] = {
3188,
},
["Llamar a espíritu"] = {
3218,
},
["Armadura"] = {
3220,
8091,
8094,
8095,
11349,
12175,
},
["Elixir de sangre de trol"] = {
3223,
3451,
},
["Elixir de agilidad menor"] = {
3230,
},
["QAEnchant Cloak +3 Agility"] = {
3231,
},
["Ignición"] = {
1300781,
},
["Forma necrófaga"] = {
1220560,
},
["Puñal de bronce mortal"] = {
3295,
},
["Martillo de hierro poderoso"] = {
3297,
},
["Jubón de anillas de cobre"] = {
3321,
},
["Guanteletes de cobre con gemas"] = {
3325,
},
["Sobrehombros de bronce bañados en plata"] = {
3330,
},
["Botas de hierro verdes"] = {
3334,
},
["Guanteletes de hierro verdes"] = {
3336,
},
["Latigazo de llamas"] = {
27656,
462385,
},
["Invocar Grifo de montar"] = {
3363,
},
["Apertura"] = {
3366,
6249,
6658,
6802,
8917,
21248,
21288,
423632,
},
["Filete de crocolisco"] = {
3370,
},
["Morcilla"] = {
3371,
},
["Sopa de aleta de múrloc"] = {
3372,
},
["Potaje de crocolisco"] = {
3373,
},
["Tortilla con un sabor curioso"] = {
3376,
},
["Pastel de araña pegajosa"] = {
3377,
},
["Vapulear"] = {
21919,
},
["Veneno corrosivo"] = {
13526,
1292657,
},
["Chuleta de oso grande"] = {
3397,
},
["Chuletillas de león picantes"] = {
3398,
},
["Filete de león sabroso"] = {
3399,
},
["Sopa de tortuga reconfortante"] = {
3400,
},
["Runa de apertura"] = {
3407,
},
["Veneno entorpecedor"] = {
3408,
11202,
},
["Aceite de las Sombras"] = {
3449,
3594,
},
["Elixir de entereza inferior"] = {
3450,
},
["Jarabe de detección de invisibilidad inferior"] = {
3453,
},
["Aceite de Escarcha"] = {
3454,
3595,
},
["Espada corta de hierro endurecido"] = {
3492,
},
["Hoja serpentina de jade"] = {
3493,
},
["Gran maza de hierro sólido"] = {
3494,
},
["Destructora de hierro dorado"] = {
3495,
},
["Espada ancha de acero lunar"] = {
3496,
439128,
},
["Hoja tigre de Escarcha"] = {
3497,
},
["Hacha de hierro macizo"] = {
3498,
},
["Hacha curva de las Sombras"] = {
3500,
},
["Almófar de escamas doradas"] = {
3503,
439126,
},
["Sobrehombros de hierro verdes"] = {
3504,
},
["Sobrehombros de escamas doradas"] = {
3505,
439130,
},
["Leotardos de escamas doradas"] = {
3507,
439132,
},
["Loriga de escamas doradas"] = {
3511,
439124,
},
["Botas de acero pulido"] = {
3513,
},
["Botas de escamas doradas"] = {
3515,
439122,
},
["Bendición del manantial sagrado"] = {
3591,
},
["Curar dolencia"] = {
3592,
},
["Salud II"] = {
3593,
},
["Liberación de Yenniku"] = {
3607,
},
["Abrir pata de Maury"] = {
3670,
},
["Enfocando"] = {
3678,
},
["Sello de expiación"] = {
3694,
3695,
},
["Tormento"] = {
20317,
20377,
20378,
20379,
20380,
446390,
450109,
},
["Colmillo de Gahz'rilla"] = {
3742,
},
["Bolsa de lana verde"] = {
3758,
},
["Jubón de cuero de montañero"] = {
3762,
},
["Guantes de cuero oscuro"] = {
3765,
},
["Cinturón de montañero"] = {
3767,
},
["Sobrehombros de cuero oscuro"] = {
3769,
},
["Guantes barbáricos"] = {
3771,
},
["Armadura de cuero verde"] = {
3772,
},
["Armadura de guardián"] = {
3773,
},
["Cinturón de guardián"] = {
3775,
439112,
},
["Brazales de cuero de guardián"] = {
3777,
439110,
},
["Cinturón de cuero con gemas incrustadas"] = {
3778,
},
["Cinturón barbárico"] = {
3779,
},
["Nube de veneno"] = {
11790,
435169,
},
["Capa de lana gruesa"] = {
3844,
},
["Botas de lana roja"] = {
3847,
},
["Sobrehombros de lana reforzada"] = {
3849,
},
["Pantalones Fénix"] = {
3851,
},
["Guantes de seda azur"] = {
3854,
},
["Zapatillas de seda de araña"] = {
3856,
},
["Capucha de encantador"] = {
3857,
439102,
},
["Caperuza de las Sombras"] = {
3858,
},
["Botas del encantador"] = {
3860,
439097,
},
["Capa helada"] = {
3862,
},
["Cinturón de araña"] = {
3863,
},
["Cinturón de estrella"] = {
3864,
},
["Guantes Fénix"] = {
3868,
},
["Camisa amarillo brillante"] = {
3869,
},
["Camisa de seda oscura"] = {
3870,
},
["Camisa de seda morada viva"] = {
3872,
},
["Camisa de espadachín negra"] = {
3873,
},
["Dinamita férrea"] = {
4054,
},
["Bomba de cobre férrea"] = {
4064,
},
["Ardilla mecánica"] = {
3928,
4055,
},
["Dinamita burda"] = {
4061,
},
["Muñeco-diana"] = {
4071,
},
["Carga de seforio pequeña"] = {
3933,
4056,
},
["Bomba grande de cobre"] = {
4065,
},
["Bocarda fabricada con amor"] = {
3939,
},
["Gafas de las Sombras"] = {
3940,
},
["Bomba de bronce pequeña"] = {
4066,
},
["Deflector de llamas"] = {
3944,
},
["Dinamita potente"] = {
4062,
},
["Bomba de bronce grande"] = {
4067,
},
["Recombobulador menor"] = {
3952,
},
["Rifle de vista lunar"] = {
3954,
},
["Oveja explosiva"] = {
4074,
},
["Deflector de hielo"] = {
3957,
},
["Rayo descombobulador"] = {
3959,
},
["Mortero de bronce portátil"] = {
3960,
},
["Granada de hierro"] = {
4068,
},
["Muñeco-diana avanzado"] = {
4072,
},
["Monóculo de artesano"] = {
3966,
},
["Bomba de hierro grande"] = {
4069,
},
["Mina terrestre goblin"] = {
3968,
4100,
},
["Dragonizo mecánico"] = {
3969,
4073,
23076,
},
["Aparato de invisibilidad gnómico"] = {
3971,
},
["Carga de seforio grande"] = {
3972,
4075,
},
["Mira rudimentaria"] = {
3974,
},
["Mira estándar"] = {
3975,
},
["Mira de precisión"] = {
3976,
3979,
},
["Discombobular"] = {
4060,
},
["Resistencia a la Escarcha"] = {
4077,
},
["Segador de la cosecha compacto"] = {
4078,
},
["Hacerse invisible"] = {
4079,
},
["Ala de águila ratonera a la parrilla"] = {
4094,
},
["Arnés de pellejo de raptor"] = {
4096,
},
["Cinturón de pellejo de raptor"] = {
4097,
},
["Desterrar exiliado ardiente"] = {
4130,
},
["Desterrar exiliado acuoso"] = {
4131,
},
["Desterrar exiliado tronador"] = {
4132,
},
["Invocar a Myzrael"] = {
4141,
},
["Detectar gemas élficas"] = {
4152,
},
["Astucia del raptor"] = {
4318,
},
["Lanzar roca"] = {
23065,
},
["Activar defensas"] = {
4239,
},
["Inmolación"] = {
21142,
460335,
},
["HECHIZO DE MISIÓN DE CHU"] = {
4506,
},
["Poción de sanación descolorida menor"] = {
4508,
1244863,
},
["Cambio de fase"] = {
20329,
},
["Lluvia de Fuego"] = {
5740,
6219,
},
["Escudo de piedra"] = {
4941,
},
["Poción de escudo de piedra inferior"] = {
4942,
},
["Invocar a Dagun"] = {
4945,
},
["Romper herramienta"] = {
4954,
},
["Puño de piedra"] = {
21951,
1294794,
},
["Crear poción de fervor (nueva)"] = {
4960,
},
["Purgar pozo Pezuña Invernal"] = {
4975,
},
["Rellenando"] = {
4976,
6609,
6610,
6611,
6803,
16073,
16077,
18397,
25855,
},
["Purgar pozo Tronacuerno"] = {
4977,
},
["Limpiar pozo Ferocrín"] = {
4978,
},
["Induciendo visión"] = {
4981,
},
["Hender pilar"] = {
4982,
},
["Limpiar"] = {
4987,
},
["Disparar"] = {
1225481,
},
["Cerveza de Trueno"] = {
5020,
},
["Cerveza trogg"] = {
5021,
},
["Huir"] = {
5024,
},
["Perturbación"] = {
5099,
},
["Ráfaga de esporas"] = {
5100,
},
["Amortiguar arremetida"] = {
5102,
},
["Apertura del cofre del botín"] = {
5107,
},
["Bomba cegadora"] = {
5134,
8243,
},
["Drenar maná"] = {
5138,
6226,
},
["Detonar"] = {
5140,
},
["Misiles Arcanos"] = {
5143,
5144,
5145,
25345,
},
["Revivir rata de madriguera"] = {
5161,
},
["Recolectar huevo silítido"] = {
5166,
},
["Disfraz de Defias"] = {
5169,
},
["Cólera"] = {
5177,
5178,
5179,
5180,
6780,
18104,
},
["Toque de sanación"] = {
5186,
5187,
5188,
5189,
6778,
25297,
},
["Plantar semillas"] = {
5206,
1282398,
1282736,
1282737,
1282738,
},
["Respiración subacuática"] = {
1316928,
},
["Grito de batalla"] = {
25289,
},
["Bolsa de pellejo de kodo"] = {
5244,
},
["Cebatruenos"] = {
5257,
},
["Disfraz de pirata de los Mares del Sur"] = {
5264,
},
["Disfraz trogg de rompecantos"] = {
5265,
},
["Disfraz de la Hermandad"] = {
5266,
},
["Disfraz de zahorí de Dalaran"] = {
5267,
},
["Disfraz de enano Hierro Negro"] = {
5268,
},
["Pluma de raptor"] = {
5316,
},
["Reponer maná"] = {
5405,
10052,
10057,
10058,
18385,
},
["Reponer maná II"] = {
9253,
},
["Rajar armadura"] = {
15280,
},
["Captar demonios"] = {
5500,
},
["Captar no-muertos"] = {
5502,
},
["Crear agua"] = {
5504,
5505,
5506,
6127,
468766,
},
["Llenar ampolla"] = {
1310594,
},
["Inmune a Enraizar/Frenado/Aturdir"] = {
5579,
},
["Furia de Bogono"] = {
5665,
},
["Invocar a Brezomadera"] = {
5666,
},
["Tótem Fuente de maná"] = {
24854,
1300667,
},
["Aliento inagotable"] = {
5697,
},
["Crear piedra de salud"] = {
5699,
},
["Piedra de salud"] = {
5720,
23472,
23473,
},
["Piedra de salud superior"] = {
5723,
23474,
23475,
},
["Arremetida aturdidora"] = {
15283,
},
["Veneno de aturdimiento mental"] = {
5761,
},
["Crear cuenco de visión"] = {
5809,
9489,
},
["Poder de Fuego"] = {
7844,
},
["Poder de Escarcha"] = {
21920,
},
["Poder de las Sombras"] = {
11474,
},
["Cerveza aguada"] = {
5909,
},
["Blandir"] = {
1218367,
},
["Invocar sable Fantasma"] = {
6084,
},
["Ponche de raptor"] = {
6114,
},
["Enfriado"] = {
16927,
},
["Resguardo contra la Escarcha"] = {
28609,
},
["Visión lejana"] = {
6196,
},
["Crear piedra de salud (inferior)"] = {
6202,
},
["Resguardo contra las Sombras"] = {
6229,
28610,
},
["Incineración"] = {
6234,
},
["Forma del Acechalunas"] = {
6298,
},
["Disparar cañón"] = {
6250,
17199,
},
["Invocar cañón Escarlata"] = {
6251,
1300668,
},
["Lanzamiento de antorcha"] = {
367062,
1293966,
},
["Piedra de salud menor"] = {
6262,
23468,
23469,
},
["Piedra de salud inferior"] = {
6263,
23470,
23471,
},
["Humus espeluznante"] = {
18289,
},
["Encantar: llamarada ígnea"] = {
6296,
},
["Pacto de sangre"] = {
20318,
20319,
20320,
20321,
20397,
},
["Hechizo de pergamino zahorí"] = {
6310,
},
["Resguardo de miedo"] = {
6346,
},
["Seducción"] = {
20407,
},
["Beso calmante"] = {
20403,
20404,
20405,
20406,
},
["Forma de fúrbolg"] = {
6405,
1214179,
},
["Kebab de araña kaldorei"] = {
6412,
},
["Sorpresa de escórpido"] = {
6413,
},
["Carne de kodo asada"] = {
6414,
},
["Filete de pez furia"] = {
6415,
},
["Estofado de zancudo"] = {
6416,
},
["Estofado de ratas de madriguera"] = {
6417,
},
["Cola de lagarto crujiente"] = {
6418,
},
["Venado magro"] = {
6419,
},
["QAEnchant Cloak +10 Shadow Resistance"] = {
6476,
},
["Sopa de almejas"] = {
6501,
},
["Martillo iridiscente"] = {
6518,
},
["Abriendo"] = {
6527,
10738,
461679,
463320,
},
["Apertura del cofre de Benedict"] = {
6529,
},
["Zurrar"] = {
13491,
},
["Revancha"] = {
25288,
},
["Ira"] = {
6612,
9174,
},
["Gran ira"] = {
6613,
},
["Acción libre"] = {
6615,
},
["Poción de ira"] = {
6617,
},
["Poción de gran ira"] = {
6618,
},
["Soltar niebla tóxica"] = {
6620,
},
["Poción de acción libre"] = {
6624,
},
["Preparar carga NG-5 (azul)"] = {
6626,
},
["Detonación remota"] = {
6627,
6656,
},
["Preparar carga NG-5 (roja)"] = {
6630,
},
["Yegua zaina"] = {
6648,
},
["Toxina instantánea"] = {
6650,
6651,
},
["Lobo temible"] = {
6653,
},
["Lobo marrón"] = {
6654,
},
["Fuegos artificiales rojos"] = {
6668,
23066,
},
["Bolsa de lino roja"] = {
6686,
},
["Bolsa de lana roja"] = {
6688,
},
["Togas de Arcana"] = {
6692,
},
["Talega de seda verde"] = {
6693,
},
["Talega de seda negra"] = {
6695,
},
["Cinturón de escamas de múrloc"] = {
6702,
},
["Coraza de escamas de múrloc"] = {
6703,
},
["Armadura múrloc gruesa"] = {
6704,
},
["Brazales de escamas de múrloc"] = {
6705,
},
["Dejar restos de león"] = {
6717,
},
["Luz de Elune"] = {
6724,
},
["Silencio"] = {
18278,
},
["Seta envenenada"] = {
6727,
},
["Fiebre de fiesta"] = {
6758,
},
["Carnero gris"] = {
6777,
},
["Sofocar"] = {
6805,
},
["Fuerza de piedra"] = {
12731,
},
["Carnero negro"] = {
6896,
17461,
},
["Carnero azul"] = {
6897,
},
["Carnero blanco"] = {
6898,
},
["Carnero marrón"] = {
6899,
},
["Resfriado"] = {
6902,
},
["Invocar husmeador taltuza"] = {
6918,
},
["Bendición de sacrificio"] = {
6940,
},
["Conexión con cámara gnómica"] = {
6974,
},
["Racha de viento"] = {
423004,
},
["Conexión con cámara goblin"] = {
7023,
},
["Toallita húmeda"] = {
7108,
},
["Pantalones de cuero refinado"] = {
7133,
},
["Leotardos barbáricos"] = {
7149,
},
["Capa de guardián"] = {
7153,
},
["Poción de sanación superior"] = {
1244434,
},
["Púa de demosaurio"] = {
7211,
},
["Almeja gigante a la brasa"] = {
7213,
},
["Espuelas de mitril"] = {
9783,
9964,
},
["Punta de escudo de hierro"] = {
7216,
7221,
},
["Contrapeso para arma"] = {
7218,
},
["Inmune a desarme"] = {
7219,
469348,
},
["Cadena para arma"] = {
7220,
},
["Contrapeso de hierro"] = {
7222,
},
["Cadena de acero"] = {
7224,
},
["Protección contra el Fuego"] = {
7233,
12561,
17543,
29432,
1220538,
},
["Protección contra la Escarcha"] = {
7239,
17544,
},
["Protección contra la Naturaleza"] = {
7254,
17546,
},
["Poción de Protección contra lo Sagrado"] = {
7255,
},
["Poción de Protección contra las Sombras"] = {
7256,
},
["Poción de Protección contra el Fuego"] = {
7257,
},
["Poción de Protección contra la Escarcha"] = {
7258,
},
["Poción de Protección contra la Naturaleza"] = {
7259,
},
["Sonar cuerno Maraudine"] = {
7285,
},
["Food (TEST)"] = {
7291,
},
["Aura de reprensión"] = {
420998,
},
["Recombobular"] = {
18805,
23064,
},
["Brillo del Fuego"] = {
7363,
},
["Encender antorcha"] = {
7364,
369463,
1235777,
},
["Aceite de hígado de pescado"] = {
7396,
},
["Test de hoja afilada"] = {
7407,
},
["Encantar brazales: aguante inferior"] = {
7418,
13501,
},
["Encantar pechera: aguante inferior"] = {
7420,
7748,
},
["Encantar pechera: amortiguación menor"] = {
7426,
},
["Encantar brazales: desvío menor"] = {
7428,
},
["Encantar pechera: intelecto menor"] = {
7443,
},
["Imbuir pechera: espíritu menor"] = {
7451,
},
["Encantar capa: resistencia menor"] = {
7454,
},
["Encantar brazales: aguante menor"] = {
7457,
},
["Espíritu aumentado 05"] = {
7499,
},
["Jubón de lino rojo"] = {
7629,
},
["Jubón de lino azul"] = {
7630,
},
["Toga de lino azul"] = {
7633,
},
["Toga de lana verde"] = {
7636,
},
["Mono azul"] = {
7639,
},
["Toga de adepto superior"] = {
7643,
},
["Poción de Bethor"] = {
7669,
},
["Añadir daño por Fuego: arma 02"] = {
7711,
},
["Añadir daño por Fuego: arma 04"] = {
7721,
},
["Experto pescador"] = {
19889,
},
["Encantar arma 2M: impacto menor"] = {
7745,
},
["Pececito luminoso"] = {
7751,
},
["Caballa de piel escurridiza"] = {
7752,
},
["Pargo de lodo boquilargo"] = {
7753,
},
["Delicia de furia del Loch Modan"] = {
7754,
},
["Siluro mostacherizo"] = {
7755,
},
["Encantar brazales: espíritu menor"] = {
7766,
},
["Encantar capa: protección menor"] = {
7771,
},
["Encantar pechera: intelecto inferior"] = {
7776,
},
["Encantar brazales: agilidad menor"] = {
7779,
},
["Encantar brazales: fuerza menor"] = {
7782,
},
["Encantar arma: Destripadora de bestias menor"] = {
7786,
},
["Encantar arma: golpear menor"] = {
7788,
},
["Encantar arma 2M: intelecto inferior"] = {
7793,
},
["Latigazo doloroso"] = {
20398,
20399,
20400,
20401,
20402,
},
["Atún blanco arco iris"] = {
7827,
},
["Bacalao piedrescama"] = {
7828,
},
["Velocidad de nado"] = {
7840,
},
["Aguante"] = {
8099,
8100,
8101,
12178,
},
["Encantar pechera: aguante"] = {
7857,
},
["Encantar brazales: espíritu inferior"] = {
7859,
},
["Encantar capa: resistencia al Fuego inferior"] = {
7861,
},
["Encantar botas: aguante menor"] = {
7863,
},
["Encantar botas: agilidad menor"] = {
7867,
},
["Camisa azul con estilo"] = {
7892,
},
["Camisa verde con estilo"] = {
7893,
},
["Capturar espíritu"] = {
7914,
},
["Experto en primeros auxilios"] = {
19903,
},
["Venda de seda gruesa"] = {
7929,
},
["Contraveneno"] = {
7932,
},
["Contraveneno fuerte"] = {
7933,
7935,
},
["Capa de escamas descarriadas"] = {
7953,
},
["Guantes de escamas descarriadas"] = {
7954,
},
["Cinturón de escamas descarriadas"] = {
7955,
},
["Dejar un colgante"] = {
8001,
},
["Ola de sanación inferior"] = {
28849,
},
["Choque de llamas"] = {
29228,
},
["Pez descarriado"] = {
8063,
},
["Tótem Fuerza de la tierra"] = {
25361,
},
["Adorno lustroso"] = {
8087,
},
["Reptadores nocturnos"] = {
8088,
},
["Atraepeces acuadinámico"] = {
8089,
},
["Adornos brillantes"] = {
8090,
},
["Espíritu"] = {
8112,
8113,
8114,
12177,
},
["Camino de la defensa"] = {
8121,
},
["Celo"] = {
8191,
},
["Tótem piel de piedra"] = {
8199,
},
["Tótem corriente de sanación"] = {
8201,
},
["Mirada de sapta"] = {
8202,
8898,
8899,
8900,
},
["Agrandar"] = {
8212,
},
["Delicia de pez descarriado sabrosa"] = {
8213,
8238,
},
["Elixir de crecimiento gigante"] = {
8240,
},
["Maleficio vudú"] = {
8277,
},
["Detección de sigilo"] = {
12608,
},
["Orden de husmeador"] = {
8283,
},
["Ilusión permanente babosa"] = {
8299,
},
["Trampa"] = {
8312,
},
["Ilusión permanente súcubo"] = {
8315,
},
["Jubón resplandor lunar"] = {
8322,
},
["Ilusión permanente ÉL cazador"] = {
8324,
},
["Dinamita para tontos"] = {
8331,
8339,
23000,
},
["Desfibrilar"] = {
8342,
22999,
435532,
},
["Mando universal"] = {
8344,
},
["Bendición de Julie"] = {
8348,
},
["Aprovechar debilidad"] = {
470497,
},
["Ilusión permanente sombra"] = {
8357,
},
["Ilusión permanente cría soñadora"] = {
8360,
},
["Cota de malla de Forjaz"] = {
8366,
},
["Coraza de Forjaz"] = {
8367,
},
["Guanteletes de Forjaz"] = {
8368,
},
["QAEnchant Gloves +5 Mining"] = {
8375,
},
["Púas"] = {
1292039,
},
["Sable de hielo rayado"] = {
8394,
},
["Raptor esmeralda"] = {
8395,
},
["Luz de Uther"] = {
8397,
},
["Apertura de la caja de seguridad"] = {
8517,
},
["Lente de pez acuadinámica"] = {
8532,
},
["Símbolo de la vida"] = {
8593,
},
["Huevo a las finas hierbas"] = {
8604,
},
["Carne de oso ahumada"] = {
8607,
},
["Desuello"] = {
1300763,
},
["Camino del rabioso"] = {
8616,
},
["Veneno instantáneo"] = {
8679,
},
["Veneno instantáneo II"] = {
8686,
},
["Veneno instantáneo III"] = {
8688,
},
["Piedra de hogar"] = {
8690,
1315212,
},
["Veneno de aturdimiento mental II"] = {
8693,
},
["Velocidad de natación 15"] = {
8747,
},
["Botas de oscuridad"] = {
8778,
},
["Manos de oscuridad"] = {
8780,
},
["Guantes de fe verdadera"] = {
8782,
},
["Armadura de seda verde"] = {
8784,
},
["Capa de seda azur"] = {
8786,
},
["Capa de seda carmesí"] = {
8789,
},
["Sobrehombros de seda carmesíes"] = {
8793,
439093,
},
["Sobrehombros azur"] = {
8795,
},
["Cinturón de seda terránea"] = {
8797,
439091,
},
["Toga de seda carmesí"] = {
8802,
439085,
},
["Tótem Gracia del aire"] = {
25359,
},
["Tibia curva"] = {
8856,
},
["Botas cohete goblin"] = {
8892,
8895,
},
["Limpieza Sagrada"] = {
8913,
},
["Llenar frasco de Jennea"] = {
8919,
},
["Fuego lunar"] = {
8921,
8924,
8925,
8926,
},
["Recrecimiento"] = {
8936,
},
["Caballo esquelético"] = {
8980,
},
["Llenar frasco de Deino"] = {
9052,
},
["Crear conjunto de tótem Secacorteza"] = {
9055,
},
["Pantalones de cuero basto"] = {
9064,
},
["Capa de cría negra"] = {
9070,
},
["Guantes de cría roja"] = {
9072,
},
["Crear arca de contención"] = {
9082,
},
["Gusano carnívoro"] = {
9092,
},
["Canto de manifestación"] = {
9095,
},
["Forzar cerraduras 5"] = {
9133,
},
["Guantes de herborista"] = {
9146,
},
["Sobrehombros de cuero terráneo"] = {
9147,
},
["Guantes de ratero"] = {
9148,
},
["Guantes terráneos gruesos"] = {
9149,
},
["Autosanación"] = {
9163,
},
["Levantar lacre"] = {
9172,
},
["Velocidad en carrera"] = {
9175,
},
["Hendida Sagrada"] = {
9176,
},
["Leotardos de cuero oscurecido"] = {
9195,
},
["Armadura de cría verde"] = {
9197,
},
["Brazales de cría verde"] = {
9202,
},
["Botas oscurecidas"] = {
9207,
},
["Botas prestas"] = {
9208,
},
["Reponer maná I"] = {
9252,
},
["Mando universal gnómico"] = {
9269,
},
["Desfibriladores goblin"] = {
9273,
},
["Colocación de trampa para osos"] = {
9437,
},
["Bola de fuego"] = {
460342,
1299850,
},
["Restaurar energía"] = {
9512,
},
["Té de cardo"] = {
9513,
},
["Invocar sabueso"] = {
9515,
1293501,
},
["Llamas abrasadoras"] = {
1227369,
},
["Bastón principal de Uldaman"] = {
9577,
},
["Muestra de agua"] = {
9583,
9584,
9586,
1269692,
1276954,
1277050,
1277112,
},
["Unir medallón con bastón"] = {
9594,
},
["Unir bastón con medallón"] = {
9595,
},
["Filotormenta"] = {
9632,
1231547,
},
["Canalización de taumaturgia"] = {
9712,
},
["Inmunidad a enraizamiento"] = {
9774,
},
["Proc sw Autosanación 22"] = {
9778,
},
["Punta de escudo de mitril"] = {
9781,
9939,
},
["Añublo"] = {
9796,
},
["Escudo Sagrado"] = {
9800,
},
["Golpe fantasma"] = {
9806,
},
["Sobrehombros barbáricos de hierro"] = {
9811,
},
["Coraza barbárica de hierro"] = {
9813,
},
["Yelmo barbárico de hierro"] = {
9814,
},
["Botas barbáricas de hierro"] = {
9818,
},
["Guantes barbáricos de hierro"] = {
9820,
},
["Hoja afilada IV"] = {
9900,
},
["Mejorar arma roma IV"] = {
9903,
},
["Pantalones de mitril pesado"] = {
9933,
},
["Brazales de placas de mitril"] = {
9937,
},
["Guantes de placas de mitril"] = {
9942,
},
["Pantalones de mitril ornamentado"] = {
9945,
},
["Guantes de mitril ornamentado"] = {
9950,
},
["Sobrehombros de mitril ornamentados"] = {
9952,
},
["Leotardos de guerra orcos"] = {
9957,
},
["Sobrehombros de placas de mitril"] = {
9966,
},
["Yelmo de mitril pesado"] = {
9970,
},
["Coraza de mitril ornamentado"] = {
9972,
},
["Polly come una G.E.A.Q."] = {
9976,
},
["Botas de mitril ornamentado"] = {
9979,
},
["Yelmo de mitril ornamentado"] = {
9980,
},
["Mareo"] = {
1307411,
},
["Hacha azul relumbrante"] = {
9995,
},
["Espada de mitril maligna"] = {
9997,
},
["Cura del toque de Zanzil"] = {
10723,
},
["Estoque de mitril deslumbrante"] = {
10005,
},
["Martillo rúnico de mitril"] = {
10009,
},
["Chafarote de ébano"] = {
10013,
},
["Portal: Ventormenta"] = {
10059,
},
["Tormenta de arena"] = {
446389,
451415,
},
["Insensatez de Fizzule"] = {
10137,
},
["Refuerzo para armadura grueso"] = {
10344,
},
["Piel de basilisco"] = {
10351,
},
["Efecto de chuchería de Scooby"] = {
10369,
},
["Laceraciones"] = {
10370,
},
["Herida fatal"] = {
10373,
16549,
18206,
21140,
467167,
1300185,
1305394,
},
["Sacrificio de hilera"] = {
10459,
},
["Sombrero de cuero cómodo"] = {
10490,
},
["Guantes de escamas de tortuga"] = {
10509,
439118,
},
["Sobrehombros Nochefugaz"] = {
10516,
},
["Toga de gran vudú"] = {
10520,
439108,
},
["Coraza de escórpido resistente"] = {
10525,
},
["Sobrehombros de cuero salvaje"] = {
10529,
},
["Máscara de gran vudú"] = {
10531,
439105,
},
["Brazales de escórpido resistentes"] = {
10533,
},
["Guantes de escórpido resistentes"] = {
10542,
},
["Jubón de cuero salvaje"] = {
10544,
},
["Casco de cuero salvaje"] = {
10546,
},
["Capa Nochefugaz"] = {
10550,
},
["Botas de escórpido resistentes"] = {
10554,
},
["Pantalones de gran vudú"] = {
10560,
},
["Capa de gran vudú"] = {
10562,
},
["Sobrehombros de escórpido resistentes"] = {
10564,
},
["Botas de cuero salvaje"] = {
10566,
},
["Leotardos de escórpido resistentes"] = {
10568,
},
["Yelmo de escórpido resistente"] = {
10570,
},
["Leotardos de cuero salvaje"] = {
10572,
},
["Capa de cuero salvaje"] = {
10574,
},
["Liberar a Garrafuria"] = {
10617,
},
["Protección elemental"] = {
10618,
},
["Yelmo cabeza de lobo"] = {
17768,
},
["Ira de las Eras"] = {
10667,
},
["Espíritu de jabalí"] = {
10668,
},
["Golpe de Scorpok"] = {
10669,
},
["Invocar a Bombay"] = {
10673,
},
["Invocar Rex Cornualles"] = {
10674,
},
["Invocar a Maine Coon"] = {
10675,
},
["Invocar Atigrado naranja"] = {
10676,
},
["Invocar Siamés"] = {
10677,
},
["Invocar Atigrado plateado"] = {
10678,
},
["Invocar Gatito blanco"] = {
10679,
},
["Invocar Carolina"] = {
10680,
},
["Invocar Papagayo azul"] = {
10682,
},
["Invocar a Guacamayo verde"] = {
10683,
},
["Invocar Senegal"] = {
10684,
},
["Invocar a Ancona"] = {
10685,
},
["Invocar Cucaracha"] = {
10688,
},
["Mente infalible"] = {
10692,
},
["Dominación espiritual"] = {
10693,
},
["Invocar Vástago oscuro"] = {
10695,
},
["Invocar Vástago azur"] = {
10696,
},
["Invocar Vástago carmesí"] = {
10697,
},
["Invocar Vástago esmeralda"] = {
10698,
},
["Invocar vástago bronce"] = {
10699,
},
["Invocar Rana de bosque"] = {
10703,
},
["Invocar Rana de árbol"] = {
10704,
},
["Invocar búho real"] = {
10705,
},
["Invocar Lechuza gavilana"] = {
10706,
},
["Invocar Búho común"] = {
10707,
},
["Invocar Perro de la pradera"] = {
10709,
},
["Invocar Conejo Pataneve"] = {
10711,
},
["Invocar liebre ártica"] = {
10712,
},
["Invocar Culebra reina negra"] = {
10714,
},
["Invocar Culebra marrón"] = {
10716,
},
["Invocar Culebra carmesí"] = {
10717,
},
["Crear barril de Weegli"] = {
10772,
},
["Pantera"] = {
10787,
},
["Leopardo"] = {
10788,
},
["Sable de hielo moteado"] = {
10789,
},
["Tigre"] = {
10790,
},
["Pantera moteada"] = {
10792,
},
["Sable de la noche rayado"] = {
10793,
},
["Raptor marfil"] = {
10795,
17450,
436289,
},
["Raptor turquesa"] = {
10796,
},
["Raptor obsidiana"] = {
10798,
},
["Raptor violeta"] = {
10799,
},
["Explosión Arcana"] = {
18091,
20883,
},
["Venda de tejido mágico"] = {
10840,
},
["Sales aromáticas potentes"] = {
10844,
10850,
},
["Artesano de primeros auxilios"] = {
19902,
},
["Mecazancudo rojo"] = {
10873,
},
["Gancho"] = {
403228,
466329,
},
["Mecazancudo azul"] = {
10969,
},
["Alcohol suave"] = {
11007,
},
["Alcohol estándar"] = {
11008,
},
["Alcohol fuerte"] = {
11009,
},
["Guarda de Zum'rah"] = {
1294255,
},
["Ola explosiva"] = {
13018,
},
["Invocar martillo de herrería"] = {
11209,
},
["Contrahechizo mejorado"] = {
24429,
},
["Agilidad superior"] = {
11334,
},
["Veneno instantáneo IV"] = {
11338,
},
["Veneno instantáneo V"] = {
11339,
},
["Veneno instantáneo VI"] = {
11340,
},
["Armadura superior"] = {
11348,
},
["Veneno mortal III"] = {
11355,
},
["Veneno mortal IV"] = {
11356,
},
["Restauración"] = {
11359,
},
["Ofrenda de Arthas"] = {
11371,
11466,
},
["Poción de atriplex salvaje"] = {
11387,
11458,
},
["Detectar no-muertos"] = {
11389,
},
["Elixir Arcano"] = {
11390,
},
["Intelecto superior"] = {
11396,
},
["Veneno de aturdimiento mental III"] = {
11399,
},
["Campana de Shay"] = {
11402,
},
["Visión onírica"] = {
11403,
},
["Fuerza superior"] = {
11405,
},
["Poción de matanza de demonios"] = {
11406,
11477,
},
["Detectar demonios"] = {
11407,
},
["Golpear el gong de Zul'Farrak"] = {
11434,
},
["Crear marra de Zul'Farrak"] = {
11435,
},
["Apertura del arca"] = {
11437,
},
["Unir trozos del mapa"] = {
11438,
},
["Armadura ósea"] = {
19409,
},
["Jarabe de caminar sobre el agua"] = {
11447,
},
["Poción de resistencia a la magia"] = {
11453,
},
["Cilindro de mitril taraceado"] = {
11454,
},
["Combustible de cohete goblin"] = {
11456,
},
["Piedra filosofal"] = {
11459,
},
["Poción de invisibilidad"] = {
11464,
},
["Jarabe de visión onírica"] = {
11468,
},
["Elixir de fuerza superior"] = {
11472,
},
["Tinte fantasmal"] = {
11473,
},
["Elixir de poder de las Sombras"] = {
11476,
},
["Transmutar: hierro a oro"] = {
11479,
},
["Transmutar: mitril a veraplata"] = {
11480,
},
["Poción de sanación excelente"] = {
1244435,
},
["Vaciar ampolla"] = {
11513,
},
["Apertura de la caja fuerte"] = {
11535,
},
["Cargar báculo de Equinex"] = {
11537,
},
["Fuegos artificiales azules"] = {
11540,
23067,
},
["Fuegos artificiales verdes"] = {
11541,
23068,
},
["Fuegos artificiales con destellos rojos"] = {
11542,
},
["Fuegos artificiales rojos, blancos y azules"] = {
11543,
},
["Fuegos artificiales amarillos y rosas"] = {
11544,
},
["Clavar pica de Nimboya"] = {
11547,
},
["Invocar al Dios araña"] = {
11548,
},
["Cámara de tortuga Gammerita"] = {
11610,
},
["Alcohol pujante"] = {
11629,
},
["Guanteletes de escamas doradas"] = {
11643,
439120,
},
["Llamada de Sul'thraze"] = {
11654,
},
["Jang'thraze"] = {
11657,
},
["Sul'thraze"] = {
11658,
},
["Piedra de salud sublime"] = {
11732,
23476,
23477,
},
["Excavando en búsqueda de cobalto"] = {
11757,
},
["Extinguir"] = {
11758,
24264,
},
["Muestra de basilisco"] = {
11759,
},
["Muestra de hiena"] = {
11760,
},
["Muestra de escórpido"] = {
11761,
},
["Pinchar armadura"] = {
17315,
434837,
1293005,
},
["Apertura de la jaula"] = {
11792,
},
["Reactivador de gigaflujo electromagnético"] = {
11826,
},
["Invocar a Edana Garfaodio"] = {
11840,
},
["Capturar antárbol"] = {
11885,
},
["Capturar lechúcico"] = {
11886,
},
["Capturar hipogrifo"] = {
11887,
},
["Capturar dragón feérico"] = {
11888,
},
["Capturar gigante montés"] = {
11889,
},
["Reparar la Hoja de héroes"] = {
11923,
},
["Socavar"] = {
462178,
},
["Detectar Ghaz'ridian"] = {
11992,
},
["Sombrero de almirante"] = {
12022,
12081,
},
["Falda de colores"] = {
12047,
},
["Jubón de tejido mágico rojo"] = {
12056,
},
["Máscara de bandido blanca"] = {
12059,
},
["Pantalones de tejido mágico rojos"] = {
12060,
},
["Pantalones de paño tormentoso"] = {
12062,
},
["Guantes de paño tormentoso"] = {
12063,
},
["Camisa marcial naranja"] = {
12064,
},
["Guantes de tejido mágico rojos"] = {
12066,
},
["Jubón de paño tormentoso"] = {
12068,
},
["Camisa de tejido mágico lavanda"] = {
12075,
},
["Sobrehombros de tejido mágico rojos"] = {
12078,
},
["Camisa de tejido mágico rosa"] = {
12080,
},
["Cinta de paño tormentoso"] = {
12083,
},
["Cinta de tejido mágico roja"] = {
12084,
},
["Camisa de esmoquin"] = {
12085,
},
["Máscara de tejido de sombra"] = {
12086,
},
["Sobrehombros de paño tormentoso"] = {
12087,
},
["Pantalones de esmoquin"] = {
12089,
},
["Botas de paño tormentoso"] = {
12090,
},
["Vestido de boda blanco"] = {
12091,
},
["Chaqueta de esmoquin"] = {
12093,
},
["Punta de escudo"] = {
1308777,
},
["Invocar a Echeyakee"] = {
12189,
},
["Invocar a Ishamuhale"] = {
12199,
},
["Invocar Gallina mecánica"] = {
12243,
},
["Extinguir llama eterna"] = {
12253,
},
["Aliento de Fuego"] = {
12257,
29388,
},
["Leotardos de bronce bañados en plata"] = {
12259,
},
["Bengala de señalización de Xiggs"] = {
12283,
},
["Desgarrar mejorado"] = {
446212,
},
["Seccionar mejorado"] = {
24428,
},
["Material para dibujar"] = {
12304,
},
["Despertar al Cazador de Almas"] = {
12346,
},
["Ataque arrasador"] = {
12347,
},
["Detección de sigilo 15"] = {
12418,
},
["Dinamita sólida"] = {
12419,
},
["Bomba de fragmentación de mitril"] = {
12421,
},
["Mira mortal"] = {
12459,
12597,
},
["Mira de francotirador"] = {
12460,
12620,
},
["Llamas de reprensión"] = {
12534,
},
["Bomba altamente explosiva"] = {
12543,
},
["La grande"] = {
12562,
12754,
},
["Gafas ojo brillante"] = {
12587,
},
["Ultragafas ojo de gato"] = {
12607,
},
["Rifle de gran calibre de mitril"] = {
12614,
},
["Gafas de poder con hechizos Xtremo"] = {
12615,
},
["Capa paracaídas"] = {
12616,
},
["Casco de inmersión"] = {
12617,
},
["Dragonizo mecánico de mitril"] = {
12624,
23075,
1317985,
},
["Bandera de Kadrak"] = {
12684,
},
["Invocar espíritu estridador"] = {
12699,
},
["Recolectando radiación"] = {
12709,
},
["Mortero goblin"] = {
13237,
451714,
},
["Casco de minero goblin"] = {
12717,
},
["Casco de albañil goblin"] = {
12718,
},
["Llenar el huevo de Hakkar"] = {
12735,
},
["Dispensador de bombas goblin"] = {
12755,
1317483,
},
["Casco de cohete goblin"] = {
12758,
},
["Rayo mortal gnómico"] = {
12759,
13278,
},
["Carga de zapador goblin"] = {
12760,
13241,
},
["Nube de esencia encadenada"] = {
12766,
},
["Obteniendo muestra de la poza de las mareas n.º 1"] = {
12802,
},
["Obteniendo muestra de la poza de las mareas n.º 2"] = {
12805,
},
["Obteniendo muestra de la poza de las mareas n.º 3"] = {
12806,
},
["Obteniendo muestra de la poza de las mareas n.º 4"] = {
12808,
},
["Liberar a los canes"] = {
12851,
},
["Visión a distancia"] = {
12883,
25247,
},
["Gafas gnómicas"] = {
12897,
},
["Rayo reductor gnómico"] = {
12899,
1317286,
},
["Proyector redomático gnómico"] = {
12902,
},
["Cinturón de prevención de daño gnómico"] = {
12903,
},
["Botas cohete gnómicas"] = {
12905,
13141,
},
["Gallo de batalla gnómico"] = {
12906,
23133,
1317479,
},
["Gorro de control mental gnómico"] = {
12907,
13180,
},
["Escopeta dragón goblin"] = {
12908,
13183,
},
["Maldición vil"] = {
12938,
},
["Rayo reductor"] = {
13006,
},
["Llamada del dragón"] = {
13049,
1318108,
},
["Redemática"] = {
13120,
},
["Invocar a Razelikh"] = {
13143,
},
["Aspecto del halcón"] = {
25296,
469145,
},
["Veneno hiriente"] = {
13219,
13225,
13226,
13227,
},
["Cinturón de prevención de daño"] = {
13234,
},
["Carga imprudente"] = {
22641,
},
["Esencia mágica superior"] = {
13361,
},
["Esencia mágica inferior"] = {
13362,
},
["Encantar escudo: aguante menor"] = {
13378,
},
["Encantar arma 2M: espíritu inferior"] = {
13380,
},
["Cultivar paquete de semillas"] = {
13399,
},
["Encantar capa: agilidad menor"] = {
13419,
},
["Encantar capa: protección inferior"] = {
13421,
},
["Encantar escudo: protección inferior"] = {
13464,
},
["Apertura del arca de reliquias"] = {
13478,
},
["Plantar la cabeza de Gor'tesh"] = {
13484,
},
["Encantar escudo: espíritu inferior"] = {
13485,
},
["Herida"] = {
13486,
14126,
16405,
16433,
17407,
18090,
18107,
21961,
1291551,
1292573,
1294226,
1314011,
1320808,
},
["Hoja aullante"] = {
13490,
},
["Esencia astral superior"] = {
13497,
},
["Esencia astral inferior"] = {
13498,
},
["Encantar arma: golpear inferior"] = {
13503,
},
["Encantar capa: resistencia a las Sombras inferior"] = {
13522,
},
["Poder decadente"] = {
13528,
},
["Encantar arma 2M: impacto inferior"] = {
13529,
},
["Encantar brazales: fuerza inferior"] = {
13536,
},
["Encantar pechera: amortiguación inferior"] = {
13538,
},
["Invocar Pollo de granja"] = {
13548,
},
["Apertura de arca oscura"] = {
13564,
},
["Apertura de la caja fuerte segura"] = {
13565,
},
["Activador de muñeco"] = {
463529,
},
["Velocidad de montura"] = {
13587,
1314065,
1315778,
},
["Encantar pechera: intelecto"] = {
13607,
},
["Encantar guantes: minería"] = {
13612,
},
["Encantar guantes: herboristería"] = {
13617,
},
["Encantar guantes: pesca"] = {
13620,
},
["Encantar brazales: intelecto inferior"] = {
13622,
},
["Encantar pechera: estadísticas menores"] = {
13626,
},
["Raspando"] = {
13630,
},
["Encantar escudo: aguante inferior"] = {
13631,
},
["Esencia mística superior"] = {
13632,
},
["Esencia mística inferior"] = {
13633,
},
["Encantar capa: defensa"] = {
13635,
},
["Encantar botas: agilidad inferior"] = {
13637,
},
["Encantar pechera: aguante superior"] = {
13640,
},
["Encantar brazales: espíritu"] = {
13642,
},
["Encantar botas: aguante inferior"] = {
13644,
},
["Encantar brazal: desvío inferior"] = {
13646,
},
["Encantar brazales: aguante"] = {
13648,
},
["Encantar arma: Destripadora de bestias inferior"] = {
13653,
},
["Encantar arma: mataelementales inferior"] = {
13655,
},
["Encantar capa: Resistencia al Fuego"] = {
13657,
},
["Encantar escudo: espíritu"] = {
13659,
},
["Encantar brazales: fuerza"] = {
13661,
},
["Encantar pechera: intelecto superior"] = {
13663,
},
["Esquivar aumentado 1"] = {
13669,
1217511,
},
["Encantar botas: espíritu inferior"] = {
13687,
},
["Encantar escudo: bloqueo inferior"] = {
13689,
},
["Encantar arma: golpear"] = {
13693,
},
["Encantar arma 2M: impacto"] = {
13695,
},
["Encantar guantes: desuello"] = {
13698,
},
["Encantar pechera: estadísticas inferiores"] = {
13700,
},
["Desvío"] = {
1294243,
},
["Crear manual del churumbele"] = {
13714,
14199,
},
["Esencia abisal superior"] = {
13739,
},
["Esencia abisal inferior"] = {
13740,
},
["Emblema llameante"] = {
13744,
},
["Encantar capa: defensa superior"] = {
13746,
},
["Patada mejorada"] = {
24434,
},
["Encantar capa: resistencia"] = {
13794,
},
["Granada de fragmentación M73"] = {
13808,
},
["Encantar guantes: agilidad"] = {
13815,
},
["Encantar escudo: aguante"] = {
13817,
},
["Encantar brazales: intelecto"] = {
13822,
},
["Encantar botas: aguante"] = {
13836,
},
["Encantar guantes: minería avanzada"] = {
13841,
},
["Encantar brazales: espíritu superior"] = {
13846,
},
["Encantar pechera: aguante excelente"] = {
13858,
},
["Encantar guantes: herboristería avanzada"] = {
13868,
},
["Encantar capa: agilidad inferior"] = {
13882,
},
["Encantar guantes: fuerza"] = {
13887,
},
["Encantar botas: velocidad menor"] = {
13890,
},
["Encantar arma: arma ígnea"] = {
13898,
},
["Encantar escudo: espíritu superior"] = {
13905,
},
["Encantar arma: matanza de demonios"] = {
13915,
},
["Encantar pechera: intelecto excelente"] = {
13917,
},
["Encantar brazal: desvío"] = {
13931,
},
["Encantar escudo: resistencia a la Escarcha"] = {
13933,
},
["Encantar botas: agilidad"] = {
13935,
},
["Encantar arma 2M: impacto superior"] = {
13937,
},
["Encantar brazales: fuerza superior"] = {
13939,
},
["Encantar pechera: estadísticas"] = {
13941,
},
["Encantar arma: golpear superior"] = {
13943,
},
["Encantar brazales: aguante superior"] = {
13945,
},
["Encantar guantes: equitación"] = {
13947,
},
["Encantar guantes: celeridad menor"] = {
13948,
},
["Carga electrostática"] = {
13959,
1216968,
1292880,
},
["Invocar a Aquamentas"] = {
13978,
},
["Esencia ígnea de Bael'Gar"] = {
13982,
},
["Cebo de Miblon"] = {
14008,
},
["Explosión de Escarcha"] = {
16407,
18092,
18204,
18276,
18398,
19260,
20869,
},
["Apertura de la caja fuerte secreta"] = {
14125,
},
["Objeto: purificar"] = {
14134,
},
["Firmando"] = {
14209,
14210,
14227,
},
["Disipar correfuego"] = {
14247,
},
["Capturar Grark"] = {
14250,
},
["Martirio"] = {
1292749,
},
["Bolsa de seis demonios"] = {
14537,
},
["Palabra de poder mejorada: escudo"] = {
24191,
468278,
},
["Liquidador de sangrepétalos"] = {
14806,
},
["Lanzar cerveza Hierro Negro"] = {
14814,
},
["Llenar vial de Nagmara"] = {
14929,
},
["Vigor"] = {
21975,
},
["Invocar a los espíritus ancestrales"] = {
15033,
},
["Invocar Bomba"] = {
15048,
},
["Invocar Robot"] = {
15049,
},
["Juego de parches mecánicos"] = {
15057,
},
["Crear PX83-Enigmatrón"] = {
15066,
},
["Invocar Prole de duende dardo"] = {
15067,
},
["Dejar restos de trillanodonte"] = {
15118,
},
["Untar glándula de seducción"] = {
15119,
},
["Cristal de restauración"] = {
15229,
},
["Fuerza de cristal"] = {
15231,
},
["Resguardo de cristal"] = {
15233,
},
["Reducción de cristal"] = {
15235,
},
["Carga de cristal"] = {
15239,
},
["Apertura de puerta de taberna"] = {
15276,
},
["Aguja de cristal"] = {
15279,
},
["Pulverizador Hierro Negro"] = {
15292,
},
["Malla Hierro Negro"] = {
15293,
},
["Taladora Hierro Negro"] = {
15294,
},
["Sobrehombros Hierro Negro"] = {
15295,
},
["Placa Hierro Negro"] = {
15296,
},
["DEBUG Crear manual del churumbele"] = {
15303,
},
["Amalgama Arcana inferior"] = {
15340,
15389,
15391,
15394,
15397,
15400,
15402,
15404,
15406,
},
["Fusión Arcana superior"] = {
15427,
15429,
15439,
15441,
15444,
15446,
15449,
15458,
},
["Amalgama Arcana legendaria"] = {
15463,
15490,
},
["Recolectar agua bendita"] = {
15491,
},
["Furia de Forjador"] = {
15494,
1301046,
},
["Revivir a Ringo"] = {
15591,
},
["Fuerza de voluntad"] = {
15594,
},
["Corazón humeante de la montaña"] = {
15596,
},
["Mano de la Justicia"] = {
15600,
},
["Espada de Lord General"] = {
15602,
},
["Segundo aliento"] = {
15604,
},
["Colocar cebo"] = {
15627,
411186,
416772,
418489,
421295,
422488,
428604,
1283137,
},
["Bombita"] = {
15628,
},
["Humillo"] = {
15633,
},
["Ráfaga de conocimiento"] = {
15646,
},
["Invocar gatito común"] = {
15647,
},
["Invocar Gatito corrupto"] = {
15648,
},
["Recolectar agua corrupta"] = {
15649,
},
["Rellenando jarro vacío"] = {
15698,
15699,
15702,
},
["Tubérculo de blancoria"] = {
15700,
},
["Aliento de Dragón nocturno"] = {
15701,
},
["Bumerán de Linken"] = {
15712,
},
["Congelar huevo de El Grajero"] = {
15748,
},
["Mecazancudo blanco"] = {
15779,
},
["Mecazancudo verde"] = {
17453,
},
["Letargo sin sueños"] = {
15822,
},
["Ají aliento de dragón"] = {
15852,
15906,
},
["Filete de lobo magro"] = {
15853,
},
["Raptor asado"] = {
15855,
},
["Costillas de lobo picantes"] = {
15856,
},
["Estofado de la selva"] = {
15861,
},
["Sorpresa de carroña"] = {
15863,
},
["Estofado misterioso"] = {
15865,
},
["Estofado de kodo pesado"] = {
15910,
},
["Chili de cangrejo especiado"] = {
15915,
},
["Tortilla gigante"] = {
15933,
},
["Ala de murciélago crujiente"] = {
15935,
},
["Recolectar huevo de El Grajero"] = {
15958,
},
["Hoja dorada abrasadora"] = {
15973,
},
["Pinchar"] = {
1314305,
1318250,
},
["Capturar cachorro de huargo"] = {
15998,
},
["Invocar Cachorro de huargo"] = {
15999,
},
["Draco-Incarcinatrix 900"] = {
16007,
},
["Congelar huevo de El Grajero: prototipo"] = {
16028,
},
["Liberar moco corrupto"] = {
16031,
},
["Dominio de alma"] = {
16053,
},
["Sable de la noche"] = {
16055,
},
["Sable de hielo"] = {
16056,
},
["Dejar lacre sin forjar"] = {
16057,
},
["Leopardo primigenio"] = {
16058,
},
["Dientes de sable leonado"] = {
16059,
},
["Dientes de sable dorado"] = {
16060,
436329,
463006,
},
["Purificar y dejar comida"] = {
16072,
},
["Lobo ártico"] = {
16081,
},
["Raptor rojo jaspeado"] = {
16084,
},
["Hoja afilada V"] = {
16138,
},
["Purificación"] = {
17550,
450105,
1314297,
},
["Crear faltriquera de hueso de codillo"] = {
16195,
},
["Vaciar faltriquera de encantamiento"] = {
16197,
},
["Escape Juju"] = {
16321,
},
["Aluvión Juju"] = {
16322,
},
["Poder Juju"] = {
16323,
},
["Escalofrío Juju"] = {
16325,
},
["Ascua Juju"] = {
16326,
},
["Astucia Juju"] = {
16327,
},
["Poderío Juju"] = {
16329,
},
["Llamado de Vaelastrasz"] = {
16349,
},
["Protección cromática"] = {
16372,
},
["Comprobando temperatura"] = {
16378,
},
["Aparición de Desafío para Urok"] = {
16447,
},
["Invocar Telabrasada"] = {
16450,
},
["Explosión abrasadora"] = {
16454,
},
["Ofrenda de piedra"] = {
16470,
},
["Dolor entumecedor"] = {
16528,
},
["Glándula de veneno inmadura"] = {
16537,
},
["Huesopúa"] = {
16550,
},
["Daga vil"] = {
16551,
},
["Cólera de llamas"] = {
16559,
461151,
461154,
},
["Lamento de alma en pena"] = {
17639,
},
["Elixir de Tragonublo"] = {
16589,
},
["Shahram"] = {
16602,
},
["Horqueta de demonio"] = {
16603,
},
["Coraza de demonio forjada"] = {
16611,
16667,
},
["Desplazar falla temporal"] = {
16613,
},
["Golpe de relámpagos"] = {
23686,
1213417,
},
["Añadir daño por relámpagos: arma 03"] = {
16615,
},
["Proc de Autoinvulnerabilidad"] = {
16620,
},
["Mejorar arma roma V"] = {
16622,
},
["Punta de escudo de torio"] = {
16623,
16651,
},
["Capturar espíritu de can manáfago"] = {
16627,
},
["Capturar espíritu infernal"] = {
16628,
},
["Atenuador armonizado"] = {
16629,
},
["Armadura de torio"] = {
16642,
},
["Cinturón de torio"] = {
16643,
},
["Brazales de torio"] = {
16644,
},
["Cinturón radiante"] = {
16645,
},
["Sobrehombros de placas imperiales"] = {
16646,
},
["Cinturón de placas imperiales"] = {
16647,
},
["Coraza radiante"] = {
16648,
},
["Brazales de placas imperiales"] = {
16649,
},
["Malla Espina Salvaje"] = {
16650,
},
["Botas de torio"] = {
16652,
},
["Yelmo de torio"] = {
16653,
},
["Guantes radiantes"] = {
16654,
1257478,
},
["Guanteletes de placas ígneas"] = {
16655,
},
["Botas radiantes"] = {
16656,
},
["Botas de placas imperiales"] = {
16657,
},
["Yelmo de placas imperiales"] = {
16658,
},
["Aro radiante"] = {
16659,
},
["Sobrehombros Albar"] = {
16660,
},
["Guanteletes de tormenta"] = {
16661,
},
["Leotardos de torio"] = {
16662,
},
["Peto de placas imperiales"] = {
16663,
},
["Sobrehombros rúnicos de placas"] = {
16664,
},
["Botas rúnicas de placas"] = {
16665,
},
["Runa demoníaca"] = {
16666,
},
["Yelmo almablanca"] = {
16724,
},
["Leotardos radiantes"] = {
16725,
},
["Yelmo de placas rúnicas"] = {
16726,
},
["Yelmo del gran jefe"] = {
16728,
},
["Yelmo corazón de león"] = {
16729,
},
["Leotardos de placas imperiales"] = {
16730,
},
["Coraza rúnica"] = {
16731,
},
["Leotardos de placas rúnicas"] = {
16732,
},
["Orbe de engaño"] = {
16739,
},
["Guanteletes bastión"] = {
16741,
},
["Yelmo de torio encantado"] = {
16742,
},
["Leotardos de torio encantado"] = {
16744,
},
["Coraza de torio encantado"] = {
16745,
},
["Malla invulnerable"] = {
16746,
},
["Combinando talismanes"] = {
16781,
},
["Invocar a Shi-Rotam"] = {
16796,
},
["Cólera mejorada"] = {
436287,
1248996,
},
["Fuego lunar mejorado"] = {
28854,
},
["Maldición leñogris"] = {
16871,
},
["Beneficios de banda"] = {
16872,
},
["Elixir Arcano superior"] = {
17539,
17573,
},
["Llamarada"] = {
16898,
},
["Huracán"] = {
1316319,
},
["Fuerza de Campeón"] = {
16916,
},
["Rompearmaduras"] = {
16928,
},
["Venganza del ancestro"] = {
1314143,
},
["Espada magna de torio"] = {
16960,
},
["Talladora de Picomadera"] = {
16965,
},
["Martillo de torio taraceado"] = {
16967,
},
["Hacha de mano de torio ornamentada"] = {
16969,
},
["Filo del Alba"] = {
16970,
},
["Hacha de batalla de torio enorme"] = {
16971,
},
["Martillo de batalla encantado"] = {
16973,
},
["Estoque llameante"] = {
16978,
},
["Filo rúnico"] = {
16980,
},
["Orbe de Fuego"] = {
16982,
},
["Serenidad"] = {
16983,
1291103,
},
["Martillo volcánico"] = {
16984,
},
["Garfa sangrienta"] = {
16986,
},
["Lanza Negra"] = {
16987,
},
["Martillo de los titanes"] = {
16988,
},
["Colocación de un estandarte"] = {
16989,
},
["Campeona de arcanita"] = {
16990,
},
["Aniquiladora"] = {
16991,
},
["Guardia de Escarcha"] = {
16992,
},
["Martillo de tormenta magistral"] = {
16993,
},
["Segadora de arcanita"] = {
16994,
},
["Buscacorazones"] = {
16995,
},
["Polvo de incendiaria"] = {
16996,
},
["Devorar magia"] = {
20426,
20427,
20428,
},
["Destruir tienda"] = {
17015,
},
["Colocación de antorcha de almenara"] = {
17016,
},
["Aguardiente Nevada"] = {
17038,
},
["Gambito del Alba"] = {
17045,
},
["Aumentar reputación"] = {
17047,
24226,
465675,
1284783,
},
["Petición del alma"] = {
17048,
1234594,
},
["Descomposición"] = {
446392,
450110,
},
["Crear muñeca de Pamela"] = {
17133,
},
["Rebanasesos"] = {
17148,
},
["Destino"] = {
17152,
},
["La torre verde"] = {
18097,
1325228,
},
["Rociar con agua purificadora"] = {
17155,
},
["Tomando muestra de la Poza de la Luna"] = {
17161,
},
["Liberar al yeti de Umi"] = {
17166,
},
["Disparo de las Sombras"] = {
29641,
},
["Llave de la jaula de pantera"] = {
17176,
},
["Favor vital"] = {
17179,
},
["Transmutar: arcanita"] = {
17187,
},
["Sauce llorón"] = {
17196,
462628,
},
["Sable de hielo de Cuna del Invierno"] = {
17229,
},
["Sobrecrecimiento"] = {
446395,
},
["Marca del Señor de los dragones"] = {
17252,
},
["Test calavera fétida"] = {
17271,
},
["Corazón de la escama"] = {
17275,
},
["Fuego de cañón"] = {
1233908,
},
["Mechero de Smokey"] = {
17283,
},
["Agua bendita de Stratholme"] = {
17291,
461632,
},
["Aura de la penitencia"] = {
17328,
},
["Hilo colgante"] = {
17330,
},
["Colmillo de la araña de cristal"] = {
17331,
},
["Beso de la araña"] = {
28866,
1219500,
},
["El Alba Argenta"] = {
17350,
},
["Vengador Argenta"] = {
17352,
},
["Libertador de Egan"] = {
17368,
},
["Apertura del buzón de Stratholme"] = {
17432,
},
["Círculo de la llama"] = {
17447,
462858,
},
["Testamento de Esperanza"] = {
17448,
},
["Mecazancudo sin pintar"] = {
17454,
},
["Mecazancudo morado"] = {
17455,
},
["Mecazancudo rojo y azul"] = {
17456,
},
["Mecazancudo verde fosforito"] = {
17458,
463005,
},
["Mecazancudo azul hielo"] = {
17459,
},
["Carnero de escarcha"] = {
17460,
},
["Caballo esquelético rojo"] = {
17462,
},
["Caballo esquelético azul"] = {
17463,
},
["Caballo esquelético marrón"] = {
17464,
},
["Caballo de guerra esquelético verde"] = {
17465,
},
["Aura profana"] = {
17625,
},
["Pez mascota"] = {
17468,
},
["Piedra mascota"] = {
17469,
},
["Levantar a muerto"] = {
1259093,
},
["Buscar trozo de reliquia"] = {
17474,
},
["Destrero de la muerte de Osahendido"] = {
17481,
},
["Estigma Forjatesta"] = {
17484,
},
["Blasón de reprensión"] = {
17495,
},
["Embate de Gassol"] = {
17500,
},
["Mano de Timmy"] = {
17505,
},
["Quebrador de almas"] = {
17506,
},
["Flautín de la llama flameante"] = {
18400,
},
["Ira poderosa"] = {
17528,
},
["Elixir de los sabios"] = {
17535,
17555,
1250787,
1250941,
},
["Despertar a Kerlonian"] = {
17536,
},
["Elixir de fuerza bruta"] = {
17537,
17557,
},
["Elixir de la mangosta"] = {
17538,
17571,
},
["Escudo de piedra superior"] = {
17540,
},
["Protección contra lo Arcano"] = {
17549,
},
["Poción de ira poderosa"] = {
17552,
},
["Poción de maná excelente"] = {
17553,
},
["Elixir de defensa superior"] = {
17554,
},
["Transmutar: aire en fuego"] = {
17559,
},
["Transmutar: fuego a tierra"] = {
17560,
},
["Transmutar: tierra a agua"] = {
17561,
},
["Transmutar: agua a aire"] = {
17562,
},
["Transmutar: no-muerte a agua"] = {
17563,
},
["Transmutar: agua a no-muerte"] = {
17564,
},
["Transmutar: vida a tierra"] = {
17565,
},
["Transmutar: tierra a vida"] = {
17566,
},
["Invocar loro de sangre"] = {
17567,
},
["Poción de escudo de piedra superior"] = {
17570,
},
["Poción de purificación"] = {
17572,
},
["Poción de Protección contra el Fuego superior"] = {
17574,
},
["Poción de Protección contra la Escarcha superior"] = {
17575,
},
["Poción de Protección contra la Naturaleza superior"] = {
17576,
},
["Poción de Protección contra lo Arcano superior"] = {
17577,
},
["Poción de Protección contra las Sombras superior"] = {
17578,
},
["Poción de Protección contra lo Sagrado superior"] = {
17579,
},
["Poción de maná sublime"] = {
17580,
},
["Piedra de alquimista"] = {
17619,
17632,
},
["Visiones del pasado"] = {
17623,
},
["Petrificación"] = {
17624,
},
["Frasco de los titanes"] = {
17626,
17635,
},
["Sabiduría destilada"] = {
17627,
},
["Poder supremo"] = {
17628,
},
["Resistencia cromática"] = {
17629,
},
["Frasco de petrificación"] = {
17634,
},
["Frasco de sabiduría destilada"] = {
17636,
},
["Frasco de poder supremo"] = {
17637,
},
["Frasco de resistencia cromática"] = {
17638,
},
["Descargas de relámpagos de Ramstein"] = {
1299443,
},
["Comisión de El Alba Argenta"] = {
17670,
},
["Invocar Panda"] = {
17707,
1310331,
},
["Invocar Diablo"] = {
17708,
1310329,
},
["Invocar Zerguezno"] = {
17709,
1310330,
},
["Sanación con piedra de vida"] = {
17712,
},
["Sufrimiento"] = {
20393,
20394,
20395,
20396,
},
["Sigilo 06"] = {
17746,
},
["Consumir Sombras"] = {
20387,
20388,
20389,
20390,
20391,
20392,
},
["Aparador afilado"] = {
17816,
},
["Ilusión Escarlata"] = {
19690,
},
["Galleta enriquecida con maná"] = {
18071,
1226814,
},
["Ocaso"] = {
23653,
},
["Fruta del sol bendita"] = {
18124,
},
["Zumo de fruta del sol bendita"] = {
18140,
},
["Kombobulador kodo"] = {
18153,
},
["Espíritu aumentado"] = {
1248751,
},
["Regeneración de maná"] = {
24363,
},
["Serviola moteada"] = {
18238,
},
["Vigorpez lustroso cocido"] = {
18239,
},
["Calamar a la parrilla"] = {
18240,
},
["Filete de branquirrojo"] = {
18241,
},
["Lubina ahumada picante"] = {
18242,
},
["Sopa de pargo nocturno"] = {
18243,
},
["Salmón Solescama pochado"] = {
18244,
},
["Estofado de langosta"] = {
18245,
},
["Filete de vigorpez"] = {
18246,
},
["Salmón al horno"] = {
18247,
},
["Artesano pescador"] = {
19890,
},
["Artesano cocinero"] = {
19887,
},
["Carga de rector"] = {
18264,
},
["Muerte por campesino"] = {
18307,
18308,
},
["Kodo de montar"] = {
18363,
},
["Capa de Fuego"] = {
18364,
18422,
},
["Sanar mascota"] = {
18386,
},
["Desvanecimiento presuroso"] = {
18388,
},
["Guerrera de tejido de Escarcha"] = {
18403,
},
["Toga de tejido de Escarcha"] = {
18404,
},
["Bolsa de paño rúnico"] = {
18405,
},
["Toga de paño rúnico"] = {
18406,
},
["Guerrera de paño rúnico"] = {
18407,
},
["Jubón de paño cenizo"] = {
18408,
},
["Capa de paño rúnico"] = {
18409,
},
["Cinturón de tejido fantasmal"] = {
18410,
},
["Guantes de tejido de Escarcha"] = {
18411,
},
["Guantes de paño cenizo"] = {
18412,
},
["Guantes de tejido fantasmal"] = {
18413,
},
["Toga de paño brillante"] = {
18414,
},
["Guantes de paño brillante"] = {
18415,
},
["Jubón de tejido fantasmal"] = {
18416,
},
["Guantes de paño rúnico"] = {
18417,
},
["Capa de paño cenizo"] = {
18418,
},
["Pantalones de tela vil"] = {
18419,
},
["Capa de paño brillante"] = {
18420,
},
["Leotardos de tejido zahorí"] = {
18421,
},
["Botas de paño rúnico"] = {
18423,
},
["Pantalones de tejido de Escarcha"] = {
18424,
},
["Pantalones de paño cenizo"] = {
18434,
},
["Toga de Noche invernal"] = {
18436,
},
["Botas de tela vil"] = {
18437,
},
["Pantalones de paño rúnico"] = {
18438,
},
["Pantalones de paño brillante"] = {
18439,
},
["Leotardos de tela lunar"] = {
18440,
},
["Pantalones de tejido fantasmal"] = {
18441,
},
["Caperuza de tela vil"] = {
18442,
},
["Cinta de paño rúnico"] = {
18444,
},
["Bolsa de tela lunar"] = {
18445,
},
["Toga de tejido zahorí"] = {
18446,
},
["Jubón de tela lunar"] = {
18447,
},
["Sobrehombros de tela lunar"] = {
18448,
},
["Sobrehombros de paño rúnico"] = {
18449,
},
["Turbante de tejido zahorí"] = {
18450,
},
["Toga de tela vil"] = {
18451,
},
["Aro de tela lunar"] = {
18452,
},
["Sobrehombros de tela vil"] = {
18453,
},
["Guantes de maestría en hechizos"] = {
18454,
},
["Bolsa sin fondo"] = {
18455,
463972,
},
["Vestimentas de fe verdadera"] = {
18456,
},
["Toga del archimago"] = {
18457,
},
["Toga del Vacío"] = {
18458,
},
["Ritual de fatalidad"] = {
18540,
},
["Pico de demonio"] = {
18559,
},
["Tela lunar"] = {
18560,
},
["Enfermedad debilitadora"] = {
18633,
},
["Succionar salud"] = {
18652,
},
["Forjando"] = {
18711,
},
["Mano de Iruxos"] = {
18762,
},
["Bendición celestial"] = {
18787,
},
["Hacha aluvión"] = {
18797,
},
["Enfoque"] = {
18803,
},
["Rajadura sagrada"] = {
1293787,
},
["Perspicacia"] = {
18820,
},
["Sacrificio de salvador"] = {
18826,
},
["Crear raíz de lirio"] = {
18831,
},
["Raíz de lirio"] = {
18832,
},
["Crear Pica cargada de Nimboya"] = {
18887,
},
["El cuerno de león de Ventormenta"] = {
20847,
},
["Apertura de la barrera de termitas"] = {
18952,
},
["Restaurar vida"] = {
18956,
18957,
},
["Invocar a Garraluna"] = {
18974,
19138,
},
["Crear paquete de reliquia"] = {
18987,
},
["Kodo gris"] = {
18989,
},
["Kodo marrón"] = {
18990,
},
["Kodo verde"] = {
18991,
},
["Kodo azulado"] = {
18992,
},
["Crear putrefacción coagulada"] = {
19029,
},
["Brazales de escórpido pesados"] = {
19048,
},
["Guanteletes de cuero maligno"] = {
19049,
},
["Coraza de dragontina verde"] = {
19050,
},
["Jubón de escórpido pesado"] = {
19051,
},
["Brazales de cuero maligno"] = {
19052,
},
["Guantes quiméricos"] = {
19053,
},
["Coraza de dragontina roja"] = {
19054,
},
["Guanteletes de cuero rúnico"] = {
19055,
},
["Refuerzo para armadura basto"] = {
19057,
},
["Leotardos volcánicos"] = {
19059,
},
["Leotardos de dragontina verde"] = {
19060,
},
["Sobrehombros vivos"] = {
19061,
},
["Sobrehombros plumahierro"] = {
19062,
},
["Botas quiméricas"] = {
19063,
},
["Guanteletes de escórpido pesados"] = {
19064,
},
["Brazales de cuero rúnico"] = {
19065,
},
["Botas de sable de hielo"] = {
19066,
},
["Pantalones de embozo de tormenta"] = {
19067,
},
["Arnés de oso de guerra"] = {
19068,
},
["Plantar habas mágicas"] = {
19069,
},
["Cinturón de escórpido pesado"] = {
19070,
},
["Cinta de cuero maligno"] = {
19071,
},
["Cinturón de cuero rúnico"] = {
19072,
},
["Leotardos quiméricos"] = {
19073,
},
["Leotardos de sable de hielo"] = {
19074,
},
["Leotardos de escórpido pesados"] = {
19075,
},
["Coraza volcánica"] = {
19076,
},
["Coraza de dragontina azul"] = {
19077,
},
["Leotardos vivos"] = {
19078,
},
["Armadura de embozo de tormenta"] = {
19079,
},
["Prendas de lana de oso de guerra"] = {
19080,
},
["Jubón quimérico"] = {
19081,
},
["Cinta de cuero rúnico"] = {
19082,
},
["Pantalones de cuero maligno"] = {
19083,
},
["Guanteletes de demosaurio"] = {
19084,
},
["Coraza de dragontina negra"] = {
19085,
},
["Coraza plumahierro"] = {
19086,
},
["Guantes de sable de hielo"] = {
19087,
},
["Yelmo de escórpido pesado"] = {
19088,
},
["Sobrehombros de dragontina azul"] = {
19089,
},
["Sobrehombros de embozo de tormenta"] = {
19090,
},
["Pantalones de cuero rúnico"] = {
19091,
},
["Cinturón de cuero maligno"] = {
19092,
},
["Capa de escamas de Onyxia"] = {
19093,
22683,
},
["Sobrehombros de dragontina negra"] = {
19094,
},
["Coraza viva"] = {
19095,
},
["Leotardos de demosaurio"] = {
19097,
},
["Armadura de cuero maligno"] = {
19098,
},
["Sobrehombros de escórpido pesados"] = {
19100,
},
["Sobrehombros volcánicos"] = {
19101,
},
["Armadura de cuero rúnico"] = {
19102,
},
["Sobrehombros de cuero rúnico"] = {
19103,
},
["Guerrera de sable de hielo"] = {
19104,
},
["Coraza de escamas de Onyxia"] = {
19106,
},
["Leotardos de dragontina negra"] = {
19107,
},
["Té con azúcar"] = {
19199,
},
["Bloqueo de hechizo"] = {
20433,
20434,
},
["Colocación de explosivos de Smokey"] = {
19250,
},
["Fingir muerte mejorado"] = {
24432,
},
["Cristal de Zin-Malor"] = {
19307,
},
["Invocar yeti mecánico"] = {
19363,
},
["Gema de la serpiente"] = {
19470,
},
["Sangre mácula"] = {
20429,
20430,
20431,
20432,
},
["Paranoia"] = {
20435,
},
["Untar bálsamo"] = {
19512,
},
["Domesticar oso zarpahelada"] = {
19548,
},
["Extraer muestra de agua"] = {
19564,
19565,
},
["Salero"] = {
19566,
},
["Aliviar mascota mejorado"] = {
23560,
},
["Dejar imán fantasma"] = {
19588,
},
["Rejuvenecimiento de maná"] = {
19634,
},
["Piedra centelleante"] = {
19638,
},
["Llave esqueleto de plata"] = {
19646,
},
["Llave esqueleto dorada"] = {
19649,
},
["Llave esqueleto de veraplata"] = {
19651,
},
["Llave esqueleto de arcanita"] = {
20709,
},
["Domesticar jabalí del risco grande"] = {
19674,
},
["Domesticar leopardo de las nieves"] = {
19687,
},
["Domesticar a zancudo de llanura adulto"] = {
19688,
},
["Domesticar acechador de pradera"] = {
19689,
},
["Domesticar aguilón"] = {
19692,
},
["Domesticar jabalí jaspeado temible"] = {
19694,
},
["Domesticar reptador de espuma"] = {
19696,
},
["Domesticar a escórpido acorazado"] = {
19697,
},
["Domesticar rondador Tejemadera"] = {
19693,
},
["Domesticar acechador sable de la noche"] = {
19699,
},
["Domesticar estridador estrígido"] = {
19700,
},
["Usar burbuja"] = {
19719,
},
["Combinar colgante"] = {
19720,
},
["Bendición de poderío"] = {
25291,
},
["Bendición de sabiduría"] = {
25290,
},
["Garfa de miedo"] = {
19755,
},
["Granada de torio"] = {
19769,
19790,
},
["Invocar Sapo casi vivo"] = {
19772,
},
["Bomba Hierro Negro"] = {
19784,
19799,
},
["Resistir al silencio 07"] = {
19786,
},
["Trasto de torio"] = {
19791,
},
["Rifle de torio"] = {
19792,
},
["Sapo mecánico casi vivo"] = {
19793,
},
["Gafas de poder con hechizos Xtremo Plus"] = {
19794,
},
["Tubo de torio"] = {
19795,
},
["Rifle Hierro Negro"] = {
19796,
},
["Proyectiles de torio"] = {
19800,
},
["Disparo tranquilizante"] = {
19801,
},
["Dragonizo de arcanita"] = {
19804,
19830,
1318325,
},
["Muñeco-diana magistral"] = {
19805,
19814,
},
["Conversor de arcanita delicado"] = {
19815,
},
["Modulador de amplificación de voz"] = {
19819,
},
["Bomba Arcana"] = {
19821,
19831,
},
["Gafas de maestro ingeniero"] = {
19825,
},
["Rifle de arcanita impecable"] = {
19833,
},
["QAEnchant Cloak +7 Fire Resistance"] = {
19932,
},
["Ilusión: dragonante negro"] = {
19937,
},
["Despertar peón"] = {
19938,
},
["Encantar brazales: Intelecto superior"] = {
20008,
},
["Encantar brazales: espíritu excelente"] = {
20009,
},
["Encantar brazales: fuerza excelente"] = {
20010,
},
["Encantar brazales: aguante excelente"] = {
20011,
},
["Encantar guantes: agilidad superior"] = {
20012,
},
["Encantar guantes: fuerza superior"] = {
20013,
},
["Encantar capa: resistencia superior"] = {
20014,
},
["Encantar capa: defensa excelente"] = {
20015,
},
["Encantar escudo: espíritu excelente"] = {
20016,
},
["Encantar escudo: aguante superior"] = {
20017,
1219581,
},
["Encantar botas: aguante superior"] = {
20020,
},
["Encantar botas: agilidad superior"] = {
20023,
},
["Encantar botas: espíritu"] = {
20024,
},
["Encantar pechera: estadísticas superiores"] = {
20025,
},
["Encantar pechera: aguante sublime"] = {
20026,
},
["Encantar pechera: intelecto sublime"] = {
20028,
},
["Encantar arma: escalofrío gélido"] = {
20029,
},
["Encantar arma 2M: impacto excelente"] = {
20030,
},
["Encantar arma: golpes excelentes"] = {
20031,
},
["Encantar arma: robo de vida"] = {
20032,
},
["Encantar arma: arma profana"] = {
20033,
},
["Encantar arma: cruzado"] = {
20034,
},
["Encantar arma 2M: espíritu sublime"] = {
20035,
},
["Encantar arma 2M: intelecto sublime"] = {
20036,
},
["Esencia eterna superior"] = {
20039,
},
["Esencia eterna inferior"] = {
20040,
},
["Vara rúnica de arcanita"] = {
20051,
},
["Oración"] = {
23236,
},
["Semilla de Gaia encantada"] = {
20269,
},
["Capturando termitas"] = {
20274,
},
["Sello del cruzado mejorado"] = {
28852,
},
["Enterrar restos de Samuel"] = {
20364,
},
["Martillo de Justicia mejorado"] = {
24188,
},
["Cristal de resonita encantado"] = {
20513,
},
["Unir capítulo 1"] = {
20529,
},
["Unir capítulo 2"] = {
20530,
},
["Unir capítulo 3"] = {
20531,
},
["Furia sangrienta"] = {
24571,
},
["Segadora de viento"] = {
20586,
},
["Copa interminable de John Andrajoso"] = {
20587,
},
["Sopa de almejas de Minahonda"] = {
20626,
},
["Faltriquera de medicinas fúrbolg"] = {
20631,
},
["Flecha abrasadora"] = {
29638,
},
["Resurrección con piedra de alma"] = {
20707,
20762,
20763,
20764,
20765,
},
["Invocar Estandarte de Karang"] = {
20737,
},
["Ayuda"] = {
20804,
},
["Recolectar agua funesta"] = {
20814,
},
["Manto Bengala del Núcleo"] = {
20848,
},
["Guantes Bengala del Núcleo"] = {
20849,
},
["Botas de can del Núcleo"] = {
20853,
},
["Yelmo de arrabio"] = {
20854,
},
["Botas de dragontina negra"] = {
20855,
},
["Faja de anillas ígneas"] = {
20872,
},
["Sobrehombros de anillas ígneas"] = {
20873,
},
["Brazales Hierro Negro"] = {
20874,
},
["Ron Rumsey"] = {
20875,
},
["Leotardos Hierro Negro"] = {
20876,
},
["Vitalidad"] = {
1220770,
},
["Espetadora Hierro Negro"] = {
20890,
},
["Destructora Hierro Negro"] = {
20897,
},
["Trucha cabeza de mitril"] = {
20916,
},
["Éxtasis melódico"] = {
21050,
},
["Eco de Archimonde"] = {
21079,
},
["Portal de Maraudon"] = {
21127,
},
["Galleta de jengibre"] = {
21143,
},
["Ponche de huevo"] = {
21144,
21149,
},
["Destripadora"] = {
21151,
461682,
},
["Sacudetierra"] = {
21152,
},
["Filo del espetahuesos"] = {
21153,
},
["Ojo de Sulfuras"] = {
21160,
460462,
},
["Martillo de Sulfuron"] = {
21161,
460460,
},
["Bola de nieve"] = {
21343,
25677,
},
["Ojo de Ryson en el cielo"] = {
21171,
21425,
},
["Invocar a Tronadora"] = {
21180,
461689,
464945,
},
["Invocar a Tenebrosa"] = {
21181,
461688,
464946,
},
["Segadora espinal"] = {
21185,
461700,
},
["Miedo corrupto"] = {
27780,
462229,
},
["Aspecto de Neptulon"] = {
21332,
},
["Colocación de la antorcha de Guse"] = {
21355,
},
["Quintaesencia acuática - Extinguir runa del Núcleo de Magma"] = {
21358,
},
["Colocación de la antorcha de Jeztor"] = {
21370,
},
["Colocación de la antorcha de Mulverick"] = {
21371,
},
["Syndicate Tracker (MURP) DND"] = {
21391,
},
["Jarabe de sanación"] = {
21393,
21394,
},
["Colocación de la antorcha de Ryson"] = {
21537,
21538,
},
["Crear trituradora"] = {
21544,
21565,
},
["Rezo de entereza"] = {
21562,
21564,
},
["Colocación de la antorcha de Ichman"] = {
21728,
},
["Colocación de la antorcha de Slidore"] = {
21729,
},
["Colocación de la antorcha de Vipore"] = {
21730,
},
["Ilusión permanente esqueleto"] = {
21751,
},
["Frostwolf Muzzle DND"] = {
21794,
},
["Muñeco de nieve"] = {
21848,
},
["Don de lo Salvaje"] = {
21849,
21850,
},
["Alterac Ram Collar DND"] = {
21866,
},
["Recolectar líquido de cristal naranja"] = {
21884,
},
["Sanar hiedravil"] = {
21885,
},
["Filo del invierno"] = {
21913,
},
["Elixir de poder de Escarcha"] = {
21923,
},
["Encantar arma: poderío del invierno"] = {
21931,
},
["Señor de las nieves 9000"] = {
21935,
21940,
},
["Guantes del Padre Invierno"] = {
21943,
},
["Camisa festiva verde"] = {
21945,
},
["Recitar las palabras de Celebras"] = {
21950,
},
["Disipar veneno"] = {
21954,
},
["Raíz de latisable"] = {
21955,
},
["Protección física"] = {
21956,
},
["Crear amuleto de Unidad"] = {
21957,
},
["Corazón recio"] = {
21958,
},
["Espíritu manifiesto"] = {
21960,
},
["Marca del elegido"] = {
21969,
},
["Trago de Sombras"] = {
21978,
},
["Dije de vínculo"] = {
21991,
},
["Trueno Furioso"] = {
21992,
468156,
},
["QAEnchant Bracer +9 Strength"] = {
22051,
},
["QAEnchant Bracer +9 Stamina"] = {
22052,
},
["QAEnchant Bracer +9 Spirit"] = {
22053,
},
["QAEnchant Bracer +7 Intellect"] = {
22054,
},
["QAEnchant Chest +100 Health"] = {
22089,
},
["QAEnchant Chest +100 Mana"] = {
22090,
},
["QAEnchant Cloak +5 Resistances"] = {
22091,
},
["QAEnchant Cloak +70 Armor"] = {
22092,
},
["QAEnchant 2H Weapon +9 Damage"] = {
22094,
},
["QAEnchant Weapon +5 Damage"] = {
22095,
},
["QAEnchant Shield +7 Stamina"] = {
22098,
},
["QAEnchant Shield +8 Frost Resistance"] = {
22099,
},
["QAEnchant Shield +9 Spirit"] = {
22100,
},
["QAEnchant Boots +7 Agility"] = {
22101,
},
["QAEnchant Boots +5 Spirit"] = {
22102,
},
["QAEnchant Boots +7 Stamina"] = {
22103,
},
["QAEnchant Gloves +7 Strength"] = {
22104,
},
["QAEnchant Gloves +7 Agility"] = {
22105,
},
["QAEnchant Gloves +1% Haste"] = {
22106,
},
["Inmersión"] = {
474127,
},
["Grito de orden"] = {
403215,
},
["Chuleta de lobo tierno"] = {
22480,
},
["Llenar ampolla amatista"] = {
22562,
},
["Regreso"] = {
22563,
22564,
},
["Invocar a Ar'lia"] = {
22567,
},
["Mordedura feroz"] = {
31018,
},
["5% bonus de velocidad"] = {
22586,
},
["8% bonus de velocidad"] = {
22587,
},
["10% bonus de velocidad"] = {
22588,
},
["13% bonus de velocidad"] = {
22589,
},
["15% bonus de velocidad"] = {
22590,
},
["Manto del Alba flamígero"] = {
22593,
},
["Manto del Alba de Escarcha"] = {
22594,
},
["Manto del alba de las Sombras"] = {
22596,
},
["Manto del Alba de Naturaleza"] = {
22597,
},
["Manto del Alba Arcano"] = {
22598,
},
["Manto del Alba cromático"] = {
22599,
},
["Disco reactivo a la fuerza"] = {
22618,
22620,
22797,
},
["Rastrillo de Eskhandar"] = {
22639,
},
["Ira de Eskhandar"] = {
22640,
1223975,
},
["Robot de reparación de campo 74A"] = {
22700,
22704,
},
["Guantes sombradermos"] = {
22711,
},
["Corcel de guerra negro"] = {
22717,
},
["Kodo de guerra negro"] = {
22718,
},
["Zancudo de batalla negro"] = {
22719,
},
["Carnero de guerra negro"] = {
22720,
},
["Raptor de guerra negro"] = {
22721,
},
["Caballo de guerra esquelético rojo"] = {
22722,
},
["Tigre de guerra negro"] = {
22723,
},
["Lobo de guerra negro"] = {
22724,
},
["Refuerzo para armadura del Núcleo"] = {
22725,
22727,
},
["Poción de rejuvenecimiento sublime"] = {
22732,
},
["Disfraz de ogro Gordok"] = {
22736,
},
["Encantar arma: poder de hechizos"] = {
22749,
},
["Encantar arma: poder de sanación"] = {
22750,
},
["Afilar arma - Golpe crítico"] = {
22756,
},
["Piedra de afilar elemental"] = {
22757,
},
["Brazaletes Bengala del Núcleo"] = {
22759,
},
["Sorpresa de tubérculo runtún"] = {
22761,
},
["Reducción de ira de seccionar"] = {
22778,
459608,
},
["Acurascopio 247x128 de Biznicks"] = {
22779,
22793,
},
["Grog verde de Gordok"] = {
22789,
},
["Cerveza negra de Kreeg"] = {
22790,
},
["Plantar espináculas"] = {
22792,
},
["Rifle de tirador del Núcleo"] = {
22795,
},
["Velocidad de lobo fantasmal"] = {
22801,
459606,
},
["Respiración acuática superior"] = {
22807,
},
["Arcanum de rapidez"] = {
22840,
},
["Arcanum de enfoque"] = {
22844,
},
["Arcanum de protección"] = {
22846,
},
["Santuario"] = {
22850,
463105,
},
["Daño de mascota de cazador aumentado"] = {
22854,
423484,
},
["Collera de Pimgib"] = {
22855,
},
["Cinturón del archimago"] = {
22866,
},
["Guantes de tela vil"] = {
22867,
},
["Guantes inferno"] = {
22868,
},
["Guantes de tela lunar"] = {
22869,
},
["Capa de amparo"] = {
22870,
},
["Eliminar control de masas pícaro"] = {
22891,
},
["Toga de tela lunar"] = {
22902,
},
["Dejar hoja sin templar"] = {
22905,
},
["Hendir la espada en Onyxia"] = {
22906,
462675,
},
["Faja de perspicacia"] = {
22921,
},
["Botas de mangosta"] = {
22922,
},
["Brazales de Vuelo presto"] = {
22923,
},
["Capa cromática"] = {
22926,
},
["Capa de fiera"] = {
22927,
},
["Capa ondeante"] = {
22928,
},
["Sellar fragmento de gangrevid"] = {
22949,
},
["La brecha"] = {
22989,
},
["La formación"] = {
22990,
},
["Confalón de batalla"] = {
23034,
23035,
23538,
23539,
},
["Roboalarma"] = {
23096,
},
["Invocar Roboalarma"] = {
23004,
},
["Carga de seforio potente"] = {
23008,
23080,
},
["Invocar huérfano"] = {
23012,
23013,
},
["Prisión de cristal"] = {
23015,
},
["Luminosidad Arcana"] = {
23028,
},
["Aumento de amortiguación del escudo de maná"] = {
23037,
459599,
},
["Llamar Anatema"] = {
23041,
461962,
1327991,
},
["Llamar Oración"] = {
23042,
461961,
1327993,
},
["Retardo de lanzamiento de Explosión mental"] = {
23043,
},
["Retardo de lanzamiento de Dolor abrasador"] = {
23046,
},
["Aumentar duración de sprint"] = {
23049,
},
["Kroshius en llamas"] = {
23054,
},
["Fix Ritual Bell (DND)"] = {
23058,
},
["Graznido de batalla"] = {
1317480,
},
["Establecer nodo ritual"] = {
23061,
},
["Fix Ritual Candle (DND)"] = {
23062,
},
["Dinamita densa"] = {
23063,
},
["Dinamita para tontos II"] = {
23069,
},
["Transformador de veraplata"] = {
23071,
},
["Reflector de hielo girohielo"] = {
23077,
},
["Desfibriladores goblin XL"] = {
23078,
},
["Recombobulador sublime"] = {
23079,
},
["Reflector de llamas hiperradiante"] = {
23081,
},
["Reflector de las Sombras ultradeslumbrante"] = {
23082,
},
["Reflector de Fuego"] = {
23097,
},
["Ojo de divinidad"] = {
23101,
},
["Amplificador de mundo"] = {
23126,
23129,
},
["Reflector de Escarcha"] = {
23131,
},
["Reflector de las Sombras"] = {
23132,
},
["Bomba goblin"] = {
23134,
},
["Bola de cuero pesado"] = {
23135,
23190,
},
["Liberar a J'eevee"] = {
23136,
},
["QAEnchant Weapon Crusader"] = {
23141,
},
["QAEnchant Weapon Icy Chill"] = {
23142,
},
["QAEnchant Weapon Spell Power"] = {
23143,
},
["QAEnchant Weapon Healing Power"] = {
23144,
},
["Equilibrio de Luz y Sombras"] = {
23151,
463008,
},
["Invocar corcel nefasto xorothiano"] = {
23152,
},
["Reducción de maná de Disparo arcano"] = {
23157,
},
["Mácula de la muerte"] = {
23179,
},
["Liberar al diablillo"] = {
23180,
},
["Formando Rhok'delar"] = {
23192,
462623,
},
["Dejar cristal de adivinación"] = {
23204,
},
["Exorcizar espíritus"] = {
23208,
},
["Detección de sigilo 10"] = {
23217,
},
["Sable de la niebla presto"] = {
23219,
},
["Sable del alba presto"] = {
23220,
},
["Sable de hielo presto"] = {
23221,
},
["Mecazancudo amarillo presto"] = {
23222,
},
["Mecazancudo blanco presto"] = {
23223,
},
["Mecazancudo verde presto"] = {
23225,
},
["Palomino presto"] = {
23227,
},
["Corcel blanco presto"] = {
23228,
},
["Corcel marrón presto"] = {
23229,
},
["Uniendo volumen I"] = {
23231,
},
["Uniendo volumen II"] = {
23232,
},
["Uniendo volumen III"] = {
23233,
},
["Carnero marrón presto"] = {
23238,
},
["Carnero gris presto"] = {
23239,
},
["Carnero blanco presto"] = {
23240,
},
["Raptor azul presto"] = {
23241,
},
["Raptor oliva presto"] = {
23242,
},
["Raptor naranja presto"] = {
23243,
},
["Caballo de guerra esquelético morado"] = {
23246,
},
["Gran kodo blanco"] = {
23247,
},
["Gran kodo gris"] = {
23248,
},
["Gran kodo marrón"] = {
23249,
},
["Lobo marrón presto"] = {
23250,
},
["Lobo gris presto"] = {
23251,
},
["Lobo grisáceo presto"] = {
23252,
},
["Alma de compensación"] = {
23254,
},
["Aura ígnea"] = {
23266,
461694,
},
["Poder efímero"] = {
23271,
461680,
},
["Inmune a Embelesar/Miedo/Polimorfia"] = {
23273,
},
["Inmune a Miedo/Polimorfia/Frenado"] = {
23274,
},
["Inmune a Miedo/Polimorfia/Aturdir"] = {
23276,
},
["Inmune a Embelesar/Miedo/Aturdir"] = {
23277,
},
["Aumento de Sello de la sentencia del cruzado"] = {
23300,
},
["Sable de la tempestad presto"] = {
23338,
},
["¡Transfigurar!"] = {
23359,
},
["Brazales barbáricos"] = {
23399,
},
["Caída suave"] = {
23409,
},
["Invocar Quijaforte albino"] = {
23428,
},
["Invocar Quijaforte Leñobeza"] = {
23429,
},
["Invocar Quijaforte oliva"] = {
23430,
},
["Invocar Quijaforte Cuerospalda"] = {
23431,
},
["Invocar Quijaforte Alconil"] = {
23432,
},
["Golpes críticos Sagrados aumentados"] = {
23435,
},
["Transportador Vista Eterna"] = {
23442,
},
["Transportador gnómico"] = {
23453,
},
["Aura de protección"] = {
23506,
},
["Fuegos artificiales serpenteantes"] = {
23507,
},
["Aullador Lobo Gélido"] = {
23509,
},
["Carnero de batalla Pico Tormenta"] = {
23510,
},
["Dejar un mensaje para Martillo Salvaje"] = {
23514,
},
["Invocar Pequeño dragón rojo"] = {
23530,
},
["Invocar Pequeño dragón verde"] = {
23531,
},
["Ración enriquecida de la Garganta Grito de Guerra"] = {
23540,
},
["Ración de hierro de la Garganta Grito de Guerra"] = {
23541,
},
["Ración de campo de la Garganta Grito de Guerra"] = {
23542,
},
["Tiempo de reutilización de Jubling"] = {
23853,
},
["Lufa"] = {
23595,
},
["Reducir amenaza"] = {
23604,
},
["Vulnerabilidad a los hechizos"] = {
23605,
},
["Cinturón Fauces de Madera pesado"] = {
23628,
},
["Botas Fauces de Madera pesadas"] = {
23629,
},
["Faja del Alba"] = {
23632,
},
["Guantes del Alba"] = {
23633,
},
["Yelmo Hierro Negro"] = {
23636,
},
["Guanteletes Hierro Negro"] = {
23637,
},
["Amnistía negra"] = {
23638,
},
["Furianegra"] = {
23639,
},
["Arena de reloj de arena"] = {
23645,
},
["Mano de ébano"] = {
23650,
},
["Guardanegra"] = {
23652,
},
["Sabiduría de los Fauces de Madera"] = {
23662,
},
["Manto de los Fauces de Madera"] = {
23663,
},
["Botas Argenta"] = {
23664,
},
["Sobrehombros Argenta"] = {
23665,
},
["Toga Bengala del Núcleo"] = {
23666,
},
["Leotardos Bengala del Núcleo"] = {
23667,
},
["Baraja de Bestias"] = {
23677,
},
["Baraja de Señores de la Guerra"] = {
23678,
},
["Baraja de Elementales"] = {
23679,
},
["Baraja de Portales"] = {
23680,
},
["Heroísmo"] = {
23689,
1213419,
},
["Vacío Abisal"] = {
23701,
1213411,
},
["Aura del dragón azul"] = {
23688,
1213421,
},
["Galleta de maná de Alterac"] = {
23692,
},
["Agua de manantial de Alterac"] = {
23698,
},
["Poderío de los Fauces de Madera"] = {
23703,
},
["Guantes de cuero Fauces de Madera"] = {
23704,
},
["Botines del Alba"] = {
23705,
},
["Manto del Alba dorado"] = {
23706,
},
["Cinturón de lava"] = {
23707,
},
["Guanteletes cromáticos"] = {
23708,
},
["Cinturón de can del Núcleo"] = {
23709,
},
["Cinturón de arrabio"] = {
23710,
},
["Furia sin domesticar"] = {
23719,
469828,
},
["Bendición del Libro Negro"] = {
23720,
467459,
},
["Infundir Arcano"] = {
23721,
467446,
},
["Estímulo mental"] = {
23723,
467141,
},
["Runa de metamorfosis"] = {
23724,
},
["Ofrenda de vida"] = {
23725,
467499,
},
["Tótem venenoso"] = {
23726,
467511,
},
["Luz cegadora"] = {
23733,
467522,
},
["Naturaleza alineada"] = {
23734,
467523,
},
["Égida de preservación"] = {
23780,
467525,
},
["Contraveneno potente"] = {
23786,
23787,
1259326,
1259341,
},
["Encantar arma: fuerza"] = {
23799,
},
["Encantar arma: agilidad"] = {
23800,
},
["Encantar brazales: regeneración de maná"] = {
23801,
},
["Encantar brazales: poder de sanación"] = {
23802,
},
["Encantar arma: espíritu poderoso"] = {
23803,
},
["Encantar arma: intelecto poderoso"] = {
23804,
},
["Invocar Jubling"] = {
23811,
},
["Empollar huevo"] = {
23851,
},
["Sello del Alba"] = {
23930,
1219539,
1219548,
1220514,
1223348,
1223349,
1223350,
1223351,
1223352,
1223353,
1223354,
1223355,
1223357,
1223367,
1223368,
1223370,
1223371,
1223372,
1223373,
1223374,
1223375,
1223376,
1223379,
1223380,
1223381,
1223382,
1223383,
1223384,
1223385,
1223386,
1223387,
},
["Objeto: velocidad de carrera menor"] = {
23990,
},
["Amortiguación de daño"] = {
23991,
25746,
25747,
25750,
},
["Recompensa de la cosecha"] = {
24006,
},
["Velocidad de movimiento menor"] = {
24090,
},
["Jubón vid de sangre"] = {
24091,
},
["Leotardos vid de sangre"] = {
24092,
},
["Botas vid de sangre"] = {
24093,
},
["Chaleco de piel de murciélago primigenio"] = {
24121,
},
["Guantes de piel de murciélago primigenio"] = {
24122,
},
["Brazales de piel de murciélago primigenio"] = {
24123,
},
["Coraza de tigre de sangre"] = {
24124,
},
["Sobrehombros de tigre de sangre"] = {
24125,
},
["Coraza de alma de sangre"] = {
24136,
},
["Sobrehombros de alma de sangre"] = {
24137,
},
["Guanteletes de alma de sangre"] = {
24138,
},
["Coraza almanegra"] = {
24139,
},
["Leotardos almanegra"] = {
24140,
},
["Sobrehombros almanegra"] = {
24141,
},
["Presencia de poderío"] = {
24149,
468373,
},
["Sigilo de Sincretista"] = {
24160,
},
["Abrazo de la Muerte"] = {
24161,
},
["Llamada del falcón"] = {
24162,
468325,
},
["Abrazo del vigilante de Vodouisant"] = {
24163,
},
["Presencia de Vista"] = {
24164,
},
["Maleficio hudú"] = {
24165,
468365,
},
["Aura profética"] = {
24167,
468342,
},
["Caricia del animista"] = {
24168,
},
["Tributo a Uther"] = {
24194,
},
["Tributo a Grom"] = {
24195,
},
["Runa del Alba"] = {
24198,
},
["Decapitar"] = {
25669,
467819,
},
["Raptor Razzashi presto"] = {
24242,
},
["Cabezas unidas"] = {
24245,
},
["Rebanada de Zulian"] = {
24251,
467738,
},
["Tigre Zulian presto"] = {
24252,
},
["Silbido de serpiente"] = {
24254,
},
["Arremetida machacante de Jeklik"] = {
24257,
467642,
},
["Desenvoltura mental Mar'li"] = {
24268,
},
["Punctured Voodoo Doll DRU DND"] = {
24279,
468559,
},
["Punctured Voodoo Doll HUN DND"] = {
24280,
468563,
},
["Punctured Voodoo Doll ROG DND"] = {
24281,
468560,
},
["Punctured Voodoo Doll MAG DND"] = {
24282,
468556,
},
["Punctured Voodoo Doll PRT DND"] = {
24284,
468558,
},
["Punctured Voodoo Doll PAL DND"] = {
24285,
468562,
},
["Punctured Voodoo Doll SHM DND"] = {
24288,
468555,
},
["Punctured Voodoo Doll WAR DND"] = {
24289,
468552,
},
["Punctured Voodoo Doll WLK DND"] = {
24290,
},
["Sedal de eternio"] = {
24302,
},
["Succión de sangre"] = {
1299948,
},
["Punto de lanzamiento de hechizo de la Peste: crear cebo de Fangoapestoso"] = {
24325,
},
["Revivir"] = {
437138,
},
["Anzuelo de Maestro pescador"] = {
24347,
},
["Resistencia al miedo 4"] = {
24351,
},
["Mirada de demosaurio"] = {
24352,
},
["Diente de demosaurio"] = {
24353,
},
["Bendición de abalorios de oración"] = {
24354,
},
["Gafas vid de sangre"] = {
24356,
},
["Lente vid de sangre"] = {
24357,
},
["Letargo sin sueños superior"] = {
24360,
},
["Elixir de sangre de trol sublime"] = {
24361,
24368,
},
["Armas de puño de 1M aumentadas"] = {
24362,
},
["Acción libre viva"] = {
24364,
},
["Elixir de sangre de mago"] = {
24365,
},
["Poción de letargo sin sueños superior"] = {
24366,
},
["Poción de acción viva"] = {
24367,
},
["Destruir presea"] = {
24377,
1213146,
},
["Espíritu de Zanza"] = {
24382,
},
["Presteza de Zanza"] = {
24383,
},
["Mango de esencia"] = {
24384,
},
["Daño cerebral"] = {
1290950,
},
["Fuego de caos"] = {
24389,
},
["Rayoscarcha"] = {
24392,
},
["Botas Hierro Negro"] = {
24399,
},
["Ración de campo de la Cuenca de Arathi"] = {
24409,
},
["Ración de hierro de la Cuenca de Arathi"] = {
24410,
},
["Ración enriquecida de la Cuenca de Arathi"] = {
24411,
},
["Brillo de Zanza"] = {
24417,
},
["Estofado de crocolisco pesado"] = {
24418,
},
["Sello Zandalar de serenidad"] = {
24420,
},
["Sello Zandalar de mojo"] = {
24421,
},
["Sello Zandalar de poderío"] = {
24422,
},
["Frasco de diamante"] = {
1318073,
},
["Lluvia de Fuego/Llamas infernales mejoradas"] = {
24430,
},
["Cólera/Fuego estelar mejorados"] = {
24433,
468260,
},
["Copy of Improved Mana/Health Totems"] = {
24436,
},
["Luz luminosa"] = {
24498,
468461,
},
["Escudo energizado"] = {
24499,
468460,
},
["Reenfoque"] = {
24531,
},
["Ráfaga de energía"] = {
24532,
468458,
},
["Toque de sanación eficaz"] = {
24542,
},
["Destrucción monumental"] = {
24543,
468540,
},
["Potencia Arcana"] = {
24544,
},
["Sanación rápida"] = {
24546,
468531,
},
["Armadura quebradiza"] = {
24574,
},
["Montura cromática"] = {
24576,
},
["Carrete roto de Pagle"] = {
24610,
468164,
},
["Poder inestable"] = {
24658,
},
["Fuerza agitada"] = {
24661,
},
["Poder de ataque: feral (+574)"] = {
24694,
},
["Invocar Murky"] = {
24696,
},
["Poder de ataque: feral (+280)"] = {
24697,
},
["Coraza de escamas oníricas"] = {
24703,
1213751,
},
["Lanzar bomba fétida"] = {
24706,
},
["Traje de pirata"] = {
24717,
},
["Traje de ninja"] = {
24718,
466596,
},
["Traje de gnomo paria"] = {
24719,
},
["Traje aleatorio"] = {
24720,
},
["Traje de esqueleto"] = {
24724,
},
["Designar Agente de Nozdormu"] = {
24726,
},
["Traje de murciélago"] = {
24733,
},
["Traje de fantasma"] = {
24737,
},
["Traje de fuego fatuo"] = {
24741,
},
["Disfraz de cultor Crepuscular"] = {
24748,
24782,
},
["Dibujar glifos ancestrales"] = {
24815,
},
["Trizar gema de alma"] = {
24828,
},
["Piedra de poderío sagrada"] = {
24833,
},
["Brazales escupefuego"] = {
24846,
1213726,
},
["Guanteletes escupefuego"] = {
24847,
1213728,
},
["Coraza escupefuego"] = {
24848,
1213731,
},
["Brazales acecharenas"] = {
24849,
1213717,
},
["Guanteletes acecharenas"] = {
24850,
1213720,
},
["Coraza acecharenas"] = {
24851,
1213723,
},
["Orbe santificado"] = {
24865,
},
["Crear blasón de señalización: fuego"] = {
24874,
},
["Sigilo terráneo"] = {
24884,
},
["Crear blasón de señalización: trueno"] = {
24885,
},
["Crear blasón de señalización: tierra"] = {
24887,
},
["Crear blasón de señalización: agua"] = {
24888,
},
["Crear sello de señalización: Fuego"] = {
24889,
},
["Crear sello de señalización: aire"] = {
24890,
},
["Crear sello de señalización: tierra"] = {
24891,
},
["Crear sello de señalización: agua"] = {
24892,
},
["Crear cetro de señalización: fuego"] = {
24895,
},
["Crear cetro de señalización: aire"] = {
24896,
},
["Crear cetro de señalización: tierra"] = {
24897,
},
["Crear cetro de señalización: agua"] = {
24898,
},
["Leotardos rúnicos estigios"] = {
24901,
},
["Cinturón rúnico estigio"] = {
24902,
},
["Botas rúnicas estigias"] = {
24903,
},
["Guanteletes runaoscura"] = {
24912,
},
["Yelmo runaoscura"] = {
24913,
},
["Coraza runaoscura"] = {
24914,
},
["Dulces de Halloween"] = {
24930,
},
["Guerrera de cría negra"] = {
24940,
},
["Eliminar bomba fétida"] = {
24973,
},
["Explosión ácida"] = {
24993,
1215377,
},
["Sanación de los Tiempos"] = {
24998,
1213147,
},
["Invocar Murki"] = {
25018,
},
["Ron Rumsey blanco"] = {
25037,
},
["Encantar guantes: amenaza"] = {
25072,
},
["Encantar guantes: Poder de las Sombras"] = {
25073,
},
["Encantar guantes: poder de Escarcha"] = {
25074,
},
["Encantar guantes: poder de Fuego"] = {
25078,
},
["Encantar guantes: poder de sanación"] = {
25079,
},
["Encantar guantes: agilidad excelente"] = {
25080,
},
["Encantar capa: resistencia al Fuego superior"] = {
25081,
},
["Encantar capa: resistencia a la Naturaleza superior"] = {
25082,
},
["Encantar capa: sigilo"] = {
25083,
},
["Encantar capa: sutileza"] = {
25084,
},
["Encantar capa: esquivar"] = {
25086,
},
["Aceite de zahorí menor"] = {
25117,
25124,
},
["Aceite de maná menor"] = {
25118,
25125,
},
["Aceite de zahorí inferior"] = {
25119,
25126,
},
["Aceite de maná inferior"] = {
25120,
25127,
},
["Aceite de zahorí"] = {
25121,
25128,
},
["Aceite de zahorí luminoso"] = {
25122,
25129,
},
["Aceite de maná luminoso"] = {
25123,
25130,
},
["Transmutar: fuego elemental"] = {
25146,
},
["Invocar Moquillo desagradable"] = {
25162,
},
["Veneno mortal V"] = {
25347,
25351,
},
["Fuegos artificiales"] = {
25465,
},
["Fabulosas chuletillas de quimerok de Dirge"] = {
25659,
},
["Energizar"] = {
1294025,
},
["¡Narain!"] = {
25688,
},
["Alimento cerebral"] = {
25692,
25693,
},
["Sabiola ahumada"] = {
25704,
},
["Unir Dracónico para torpes"] = {
25719,
},
["Dejar botín"] = {
25720,
},
["Ron Rumsey dorado"] = {
25722,
},
["Disyunción mística"] = {
25767,
},
["Colocar boya de arcanita"] = {
25783,
},
["Antorcha para invocar demonios"] = {
25793,
},
["Ron Rumsey etiqueta negra"] = {
25804,
},
["Petardos"] = {
25822,
},
["Foco"] = {
25823,
},
["Invocar Cría de tiburón"] = {
25849,
},
["Mareado"] = {
25851,
},
["Jarra festiva vacía"] = {
25853,
},
["Transformación de reno"] = {
25860,
434495,
},
["Invocar Tanque de batalla qiraji negro"] = {
26656,
},
["Golpe de tierra"] = {
25891,
1214278,
},
["Gracia de la Tierra"] = {
25892,
},
["Detonación de hechizo"] = {
25906,
1214280,
},
["Invocar Tanque de batalla qiraji azul"] = {
25953,
},
["Delicia de sabiola"] = {
25954,
},
["Pastel de macedonia y carne de Graccu"] = {
25990,
},
["Muérdago"] = {
26004,
},
["Brindis"] = {
26008,
},
["Invocar Yeti mecánico tranquilo"] = {
26010,
},
["QAEnchant Boots +8% Speed"] = {
26019,
},
["QAEnchant Gloves +5 Herbalism"] = {
26020,
},
["Bayas de flor de viento"] = {
26030,
},
["Invocar Tanque de batalla qiraji rojo"] = {
26054,
},
["Invocar Tanque de batalla qiraji amarillo"] = {
26055,
},
["Invocar Tanque de batalla qiraji verde"] = {
26056,
},
["Defensor de los Fauces de Madera"] = {
26066,
1318470,
},
["Invocar grinch mecánico"] = {
26067,
},
["Festejo de Festividad"] = {
26074,
},
["Faltriquera de almas"] = {
26085,
},
["Bolsa de tela vil"] = {
26086,
},
["Bolsa de tela vil del Núcleo"] = {
26087,
},
["Pisotón de trueno"] = {
1320498,
},
["Visión de locura"] = {
26108,
1214205,
},
["Poder de ataque: feral (+140)"] = {
26153,
},
["Perspicacia obsidiana"] = {
26166,
1214233,
},
["Púas quitinosas"] = {
26168,
1214263,
},
["Resistir al silencio 10"] = {
26208,
},
["Polenta"] = {
26263,
},
["Crear piedra elunarita"] = {
26265,
},
["Elixir de poder sagrado"] = {
26277,
},
["Guantes de embozo de tormenta"] = {
26279,
},
["Cohete rojo pequeño"] = {
26286,
26418,
},
["Cohete azul pequeño"] = {
26291,
26416,
},
["Cohete verde pequeño"] = {
26292,
26417,
},
["Cohete morado pequeño"] = {
26293,
1319154,
},
["Cohete blanco pequeño"] = {
26294,
1319155,
},
["Cohete amarillo pequeño"] = {
26295,
1319156,
},
["Crear lanzador de cohetes pirotécnicos"] = {
26298,
},
["Crear lanzador de tracas de cohetes"] = {
26299,
},
["Traca de fuegos artificiales azules"] = {
26304,
},
["Traca de fuegos artificiales verdes"] = {
26325,
},
["Traca de fuegos artificiales morados"] = {
26326,
},
["Traca de fuegos artificiales rojos"] = {
26327,
},
["Traca de fuegos artificiales blancos"] = {
26328,
},
["Traca de fuegos artificiales amarillos"] = {
26329,
},
["Cohete azul grande"] = {
26333,
26420,
},
["Cohete verde grande"] = {
26334,
26421,
},
["Cohete morado grande"] = {
26335,
1319157,
},
["Cohete rojo grande"] = {
26336,
26422,
},
["Cohete blanco grande"] = {
26337,
1319158,
},
["Cohete amarillo grande"] = {
26338,
1319159,
},
["Invitación lunar"] = {
26373,
},
["Vela de Elune"] = {
26374,
},
["Alcohol de resplandor lunar"] = {
26389,
},
["Llamada a tentáculo"] = {
26391,
1214206,
},
["Sudario Arcano"] = {
26400,
},
["Vestido de fiesta"] = {
26403,
},
["Traje de fiesta"] = {
26407,
},
["Traca de cohetes azules"] = {
26423,
},
["Traca de cohetes verdes"] = {
26424,
},
["Traca de cohetes rojos"] = {
26425,
},
["Traca de cohetes azules grandes"] = {
26426,
},
["Traca de cohetes verdes grandes"] = {
26427,
},
["Traca de cohetes rojos grandes"] = {
26428,
},
["Lanzador de fuegos artificiales"] = {
26442,
},
["Lanzatracas de fuegos de artificio"] = {
26443,
},
["Escudo mercúrico"] = {
26463,
1213209,
},
["Escudo persistente"] = {
26467,
},
["Invocar a muñeco de nieve"] = {
26469,
},
["Distintivo del Guardaenjambres"] = {
26480,
1213297,
},
["Traca de fuegos artificiales azules grandes"] = {
26488,
},
["Traca de fuegos artificiales verdes grandes"] = {
26490,
},
["Traca de fuegos artificiales morados grandes"] = {
26516,
},
["Traca de fuegos artificiales rojos grandes"] = {
26517,
},
["Traca de fuegos artificiales blancos grandes"] = {
26518,
},
["Traca de fuegos artificiales amarillos grandes"] = {
26519,
},
["Cohete lunar de la suerte"] = {
26521,
},
["Invocar Reno"] = {
26529,
},
["Invocar a ayudante"] = {
26532,
26541,
},
["Anular"] = {
1225291,
},
["Apertura del arca del escarabajo"] = {
26587,
},
["Apertura del arca del escarabajo superior"] = {
26588,
},
["Crear dulce de corazón"] = {
26678,
},
["Colonia"] = {
26681,
},
["Perfume"] = {
26682,
},
["QAEnchant Weapon +20 Spirit"] = {
26743,
},
["Fragmento de la estrella caída"] = {
26789,
1214214,
},
["QAEnchant Weapon +15 Agility"] = {
26792,
},
["QAEnchant Weapon +22 Intellect"] = {
26793,
},
["Manta de picnic"] = {
26846,
},
["Dar pulsera de amistad"] = {
26899,
},
["Sigilo 08"] = {
27037,
},
["Salud de mascota aumentada +3%"] = {
27038,
},
["Golpes críticos de mascota aumentados +2%"] = {
27043,
},
["QAEnchant Weapon +15 Strength"] = {
27093,
},
["QAEnchant Weapon Unholy"] = {
27102,
},
["QAEnchant Weapon Lifestealing"] = {
27104,
},
["QAEnchant Chest +4 Stats"] = {
27107,
},
["QAEnchant Gloves +20 Frost Damage"] = {
27108,
},
["QAEnchant Gloves +20 Fire Damage"] = {
27109,
},
["QAEnchant Gloves +20 Shadow Damage"] = {
27110,
},
["QAEnchant Gloves +30 Healing"] = {
27111,
},
["QAEnchant Gloves +15 Agility"] = {
27112,
},
["QAEnchant Gloves +2% Threat"] = {
27113,
},
["QAEnchant Gloves +5 Skinning"] = {
27114,
},
["QAEnchant Bracer +4 Mana\\5"] = {
27115,
},
["QAEnchant Bracer +24 Healing"] = {
27116,
},
["QAEnchant Shield +2% Block Chance"] = {
27117,
},
["QAEnchant Cloak +15 Fire Resistance"] = {
27118,
},
["QAEnchant Cloak +15 Nature Resistance"] = {
27119,
},
["QAEnchant Cloak +8 Stealth"] = {
27120,
},
["QAEnchant Cloak -2% Threat"] = {
27121,
},
["QAEnchant Cloak +1% Dodge"] = {
27122,
},
["Parte izquierda del amuleto de Lord Valthalak"] = {
27146,
},
["Summon Mor Grayhoof DND"] = {
27184,
},
["Summon Isalien DND"] = {
27190,
},
["Summon Jarien and Sothos DND"] = {
27191,
},
["Summon Kormok DND"] = {
27201,
},
["Summon Lord Valthalak DND"] = {
27202,
},
["Summon Various DND"] = {
27203,
},
["Daño de mascota aumentado +3%"] = {
27206,
468268,
},
["Armadura de mascota aumentada +10%"] = {
27225,
},
["Invocar Gurky"] = {
27241,
},
["Instill Lord Valthalak's Spirit DND"] = {
27360,
},
["Destilador ectoplásmico"] = {
27433,
},
["Summon Thelrin DND"] = {
27517,
},
["Reducción de daño con hechizos"] = {
27518,
1214276,
},
["Activador de drenaje de maná"] = {
27522,
1214258,
},
["Armadura de obsidiana"] = {
27539,
1215508,
},
["Activador de Silencio"] = {
27561,
1214272,
},
["Invocar a Pies rápidos"] = {
27570,
},
["Cascada de rosas"] = {
27571,
},
["Cinturón de obsidiana pesado"] = {
27585,
1213746,
},
["Escudo dentado de obsidiana"] = {
27586,
1214270,
},
["Coraza gruesa de obsidiana"] = {
27587,
1215507,
},
["Cinturón de obsidiana ligero"] = {
27588,
1213748,
},
["Garra negra del Destructor"] = {
27589,
1214257,
},
["Guerrera de malla de obsidiana"] = {
27590,
1214274,
},
["Detector de fantasmas extradimensional"] = {
27616,
},
["Elixir de resistencia"] = {
27652,
},
["Elixir de esquivez"] = {
27653,
},
["Faltriquera de tejido mágico encantada"] = {
27658,
},
["Bolsa de paño rúnico encantada"] = {
27659,
},
["Bolsa de encantamiento grande"] = {
27660,
},
["Loco de amor"] = {
27661,
},
["Lanzar flecha de cupido"] = {
27662,
},
["Ofrenda de amistad de Ventormenta"] = {
27664,
},
["Ofrenda de amistad de Forjaz"] = {
27665,
},
["Ofrenda de amistad de Darnassus"] = {
27666,
},
["Crear colección de ofrendas de la Alianza"] = {
27667,
},
["Crear colección de ofrendas de la Horda"] = {
27668,
},
["Ofrenda de amistad de Orgrimmar"] = {
27669,
},
["Ofrenda de amistad de Cima del Trueno"] = {
27670,
},
["Ofrenda de amistad de Entrañas"] = {
27671,
},
["Infusión cromática"] = {
462636,
},
["Rezo de Protección contra las Sombras"] = {
27683,
},
["Crear saco de pan casero de Ventormenta"] = {
27700,
},
["Crear fardo de tarjetas de Ventormenta"] = {
27701,
},
["Crear Promesas de lealtad de Ventormenta"] = {
27702,
},
["Crear caja de tarjetas de Forjaz"] = {
27703,
},
["Crear Promesas de lealtad de Forjaz"] = {
27704,
},
["Crear cajón de cerveza casera de Forjaz"] = {
27706,
},
["Crear caja de talla de madera de Darnassus"] = {
27708,
},
["Crear montón de tarjetas de Darnassus"] = {
27709,
},
["Crear Promesas de lealtad de Darnassus"] = {
27710,
},
["Crear paquete de tarjetas de Orgrimmar"] = {
27711,
},
["Crear caja de tartas recientes de Orgrimmar"] = {
27712,
},
["Crear Promesas de lealtad de Orgrimmar"] = {
27713,
},
["Crear cesta de flores de Cima del Trueno"] = {
27714,
},
["Crear cartera de tarjetas de Cima del Trueno"] = {
27715,
},
["Crear Promesas de lealtad de Cima del Trueno"] = {
27716,
},
["Crear Libro de poesía romántica de Entrañas"] = {
27717,
},
["Crear fajo de tarjetas de Entrañas"] = {
27718,
},
["Crear Promesas de lealtad de Entrañas"] = {
27719,
},
["Delicia de leche"] = {
27720,
},
["Crema de frutos cremosa"] = {
27721,
},
["Dulce sorpresa"] = {
27722,
},
["Deseo oscuro"] = {
27723,
},
["Bolsa de hierbas Cenarion"] = {
27724,
},
["Cartera de Cenarius"] = {
27725,
},
["Parte derecha del amuleto Lord Valthalak"] = {
27738,
},
["Parte superior del amuleto de Lord Valthalak"] = {
27739,
},
["Reducción del costo de Mareas Vivas"] = {
27797,
},
["Leotardos titánicos"] = {
27829,
},
["Persuasor"] = {
27830,
},
["Hoja sabia"] = {
27832,
},
["Encantar arma 2M: agilidad"] = {
27837,
},
["Lanzamiento de Toque de sanación más rápido"] = {
27846,
},
["Costo de Limpieza reducido"] = {
27847,
},
["Aumento de duración de Sello"] = {
27848,
},
["Reducción del costo de Purificar y Limpiar"] = {
27850,
},
["Costo de Zarpa y Arañazo reducidos"] = {
27851,
},
["Sanación de Recrecimiento aumentada"] = {
27853,
},
["Ola de sanación inferior aumentada"] = {
27855,
},
["Daño de Choque aumentado"] = {
27859,
},
["Runa oscura"] = {
27869,
},
["[PH] Get Token"] = {
27922,
},
[""] = {
1320332,
},
["[PH] Buttress Activator"] = {
28086,
},
["Poder del guardián"] = {
28142,
28143,
28144,
28145,
},
["Portal: Karazhan"] = {
28148,
},
["Poder de ataque: feral (+420)"] = {
28154,
},
["Guardia salvaje"] = {
28161,
},
["Guardiahielo"] = {
28163,
},
["Guardasombras"] = {
28165,
},
["Ascensión"] = {
28200,
},
["Guantes glaciales"] = {
28205,
},
["Jubón glacial"] = {
28207,
},
["Capa glacial"] = {
28208,
},
["Muñequeras glaciales"] = {
28209,
},
["Abrazo de Gaia"] = {
28210,
},
["Guerrera polar"] = {
28219,
},
["Guantes polares"] = {
28220,
},
["Brazales polares"] = {
28221,
},
["Coraza de escamas heladas"] = {
28222,
},
["Guanteletes de escamas heladas"] = {
28223,
},
["Brazales de escamas heladas"] = {
28224,
},
["Coraza Deliriohelado"] = {
28242,
},
["Guanteletes Deliriohelado"] = {
28243,
},
["Brazales Deliriohelado"] = {
28244,
},
["Polimorfia: vaca"] = {
28270,
},
["Crematoria"] = {
28282,
1230595,
},
["Formando armazón de Atiesh"] = {
28324,
},
["Mando de tonque de vapor"] = {
28327,
45440,
},
["Succión dimensional"] = {
28347,
},
["Exorcizar a Atiesh"] = {
28354,
},
["Llamada de la Crematoria"] = {
28414,
},
["Coraza parraférrea"] = {
28461,
1213715,
},
["Guantes parraférrea"] = {
28462,
1213711,
},
["Cinturón parraférrea"] = {
28463,
1213709,
},
["Yelmo zarzal"] = {
28472,
1213738,
},
["Botas zarzal"] = {
28473,
1213736,
},
["Cinturón zarzal"] = {
28474,
1213734,
},
["Jubón nemoroso"] = {
28480,
1213744,
},
["Corona nemorosa"] = {
28481,
1213742,
},
["Sobrehombros nemorosos"] = {
28482,
1213740,
},
["Summon Terky"] = {
28487,
},
["Summon Poley"] = {
28505,
},
["Aumento de daño por multidisparo"] = {
28539,
},
["Drenaje de vida"] = {
423304,
},
["Poder de ataque: feral (+305)"] = {
28717,
},
["Invocar Rapidín"] = {
28738,
},
["Invocar Don Cochinillo"] = {
28739,
},
["Invocar a Mostachia"] = {
28740,
},
["Misión: preparar la documentación de instrucción de campo"] = {
28745,
},
["Infusión de maná"] = {
28760,
1219506,
},
["Glifo de Desvío"] = {
28773,
1219520,
},
["Blasón de destripador"] = {
28777,
1219519,
},
["Reflejo de Loatheb"] = {
28778,
1219501,
},
["Esencia de Sapphiron"] = {
28779,
1219515,
},
["El ojo de muerto"] = {
28780,
1219513,
},
["Poder Sagrado"] = {
1310077,
},
["Palabra de deshielo"] = {
28800,
},
["Lanzar combustible a hoguera"] = {
28806,
},
["Reembolso de Toque de sanación"] = {
28847,
},
["Sanación de Destello de Luz aumentada"] = {
28851,
},
["Tratado sobre divinidad"] = {
28853,
},
["Costo de Magullar y Flagelo reducidos"] = {
28855,
},
["Aumento de cargas de Escudo de agua"] = {
28856,
},
["Daño de Relámpagos aumentado"] = {
28857,
},
["El ojo de reducción"] = {
28862,
1219503,
},
["Consumo"] = {
1231330,
},
["Invocar Espíritu del Verano"] = {
28871,
},
["Arma consagrada"] = {
28891,
469647,
1224422,
},
["Aceite de zahorí bendito"] = {
28898,
1224410,
},
["Transform to Dancer"] = {
29004,
},
["Bubbly Refreshment"] = {
29006,
},
["Fizzy Energy Drink"] = {
29029,
},
["Tasty Summer Treat"] = {
29041,
},
["Refreshing Red Apple"] = {
29055,
},
["Corcel esquelético"] = {
29059,
},
["Tostar esmorc"] = {
29116,
},
["Descarga eléctrica"] = {
29150,
1220536,
},
["Trabazón estigia"] = {
29162,
1220521,
},
["Cerveza negra Brillante"] = {
29236,
},
["Invocar elemental de ceniza"] = {
29305,
},
["Test Sapper Charge"] = {
29324,
},
["Pan tostado"] = {
29332,
},
["Salchicha de solsticio de verano"] = {
29333,
},
["Esmorc tostado"] = {
29334,
},
["Tarta de bayas de saúco"] = {
29335,
},
["Poder de la Plaga"] = {
29467,
1219510,
},
["Temple de la Plaga"] = {
29475,
1219507,
},
["Entereza de la Plaga"] = {
29480,
1219511,
},
["Poderío de la Plaga"] = {
29483,
1219512,
},
["La coraza del perforador"] = {
29506,
1213375,
},
["Jom Gabbar"] = {
29602,
1213366,
},
["Bala de cañón flameante"] = {
29639,
},
["Disparo con púas"] = {
29646,
},
["Bala flameante"] = {
29647,
},
["Disparo de tósigo"] = {
29653,
},
["Aguijón del vigilante"] = {
29655,
},
["Pastilla para la garganta Copo de cristal"] = {
30018,
},
["Venda de cristal imbuido"] = {
30021,
},
["Receta: Pastilla para la garganta Copo de cristal"] = {
30048,
},
["Marca del Alba inferior"] = {
30088,
},
["Marca del Alba"] = {
30089,
},
["Marca del Alba superior"] = {
30090,
},
["Invocar Cachorro de tigre blanco"] = {
30152,
},
["Invocar Prole de hipogrifo"] = {
30156,
},
["Fuegos artificiales morados"] = {
30161,
},
["Cóctel de zumo de pulmón perpetuo"] = {
30164,
},
["Traje de ogro morado"] = {
30167,
},
["Polvo de scorpok machacado permanente"] = {
30173,
},
["Tortuga de montar"] = {
30174,
},
["Compuesto de córtex cerebral permanente"] = {
30175,
},
["Chicle de mollejas permanente"] = {
30177,
},
["IFRDHR permanente"] = {
30178,
},
["QAEnchant Weapon - Fiery Weapon"] = {
30183,
},
["QAEnchant Gloves +5 Fishing"] = {
30187,
},
["QAEnchant Gloves - Riding Skill"] = {
30190,
},
["QAEnchant 2H Weapom +25 Agility"] = {
30229,
},
["Sentidos agudizados"] = {
30297,
},
["Brillo permanente de Zanza"] = {
30331,
},
["Espíritu permanente de Zanza"] = {
30336,
},
["Presteza permanente de Zanza"] = {
30338,
},
["Aspecto de la víbora"] = {
415423,
},
["Maligno de las Sombras"] = {
401977,
},
["Calabacino siniestro"] = {
42609,
},
["Buscar pescado"] = {
43308,
},
["Ropa de invierno verde"] = {
44950,
},
["Botas de invierno"] = {
44953,
},
["Ropa de invierno roja"] = {
44958,
},
["Aprendizaje"] = {
55884,
402265,
},
["Ravasaurio Pellejo Venenoso"] = {
64659,
},
["Invocar prole de Pellejo Venenoso"] = {
65183,
},
["Farol lunar"] = {
104047,
},
["Farol del festival"] = {
104049,
},
["Botiquín de atención al cliente"] = {
308395,
},
["Invocar panda"] = {
330659,
},
["Restaurando"] = {
349863,
},
["¡BEBE, BEBE, BEBE, BEBE!"] = {
363881,
},
["Electricidad estática"] = {
1294477,
},
["Poción de ensalmador superior"] = {
1251744,
1251946,
},
["Descarga de llama de las sombras"] = {
461253,
},
["Piedra de muerte superior"] = {
370289,
},
["Runa de teletransporte: Antecámara"] = {
370301,
},
["Orbe de corrupción"] = {
370303,
},
["Vara de Nigromancia"] = {
370308,
},
["Cúmulo de esporas fúngicas"] = {
370336,
},
["Runa de teletransporte: Guarida de vermis de escarcha"] = {
370343,
},
["Daga ritual"] = {
370347,
},
["Filacteria infalible"] = {
370391,
},
["Máscara de muerte"] = {
370423,
},
["Artefacto esquelético"] = {
370531,
},
["Runa de fortuna"] = {
370630,
},
["Invocar corcel esquelético"] = {
381599,
},
["Palenque esquelético"] = {
370647,
},
["Descargas de relámpagos de Thaddius"] = {
370831,
},
["Bendición de la Araña"] = {
370832,
},
["Invocar araña"] = {
1314364,
},
["Bolsillos con bocadillos"] = {
398117,
},
["Desenfunde rápido"] = {
398197,
},
["Runecarving Test - Crippling Poison"] = {
398608,
},
["Grabar pechera - Brebaje letal"] = {
400080,
},
["Grabar pantalones - Entre los ojos"] = {
400081,
},
["Grabar pechera - Heridas superficiales"] = {
400082,
},
["Grabar botas - Bravura ante los golpes"] = {
400093,
},
["Grabar guantes - Mutilar"] = {
400094,
},
["Grabar pechera - Desenfunde rápido"] = {
400095,
},
["Grabar cinturón - Lanzamiento de shuriken"] = {
400096,
},
["Grabar pantalones - Danza de hojas"] = {
400099,
},
["Grabar cinturón - Paso de las sombras"] = {
400101,
},
["Grabar pantalones - Envenenar"] = {
400102,
},
["Grabar guantes - Golpesombra"] = {
400105,
},
["Tallado rúnico: Aprender Grabar Runa de Navajín"] = {
401489,
},
["Desenterrar tesoro"] = {
401617,
416304,
417433,
418599,
421424,
},
["Traducir notas de hechizo"] = {
401681,
402308,
402311,
402319,
418347,
420794,
421596,
424645,
426359,
},
["Grabar capa - Tromba Arcana"] = {
401722,
},
["Grabar yelmo - Una buena racha"] = {
401749,
},
["Grabar botas - Congelación cerebral"] = {
401752,
},
["Grabar yelmo - Resguardo avanzado"] = {
401754,
},
["Grabar guantes - Explosión Arcana"] = {
401757,
},
["Grabar pechera - Incendio"] = {
401759,
},
["Grabar guantes - Lanza de hielo"] = {
401760,
},
["Grabar brazales - Retroceder en el tiempo"] = {
401761,
},
["Grabar cinturón - Descarga de Pirofrío"] = {
401762,
},
["Grabar cinturón - Tromba de misiles"] = {
401763,
},
["Grabar capa - Recalentamiento"] = {
401764,
},
["Grabar pechera - Dedos de Escarcha"] = {
401765,
},
["Grabar pechera - Regeneración"] = {
401767,
},
["Grabar pantalones - Llama viva"] = {
401768,
},
["Combinar trozos de mapa"] = {
401847,
416288,
417434,
418600,
421425,
},
["Grabar pantalones - Rezo de alivio"] = {
402848,
},
["Grabar guantes - Palabra de las Sombras: muerte"] = {
402849,
},
["Grabar capa - Amparo de alma"] = {
402850,
},
["Grabar pantalones - Homúnculos"] = {
402852,
},
["Grabar capa - Sanación conjunta"] = {
402853,
},
["Grabar pantalones - Dolor compartido"] = {
402854,
},
["Grabar botas - Supresión de dolor"] = {
402855,
},
["Grabar capa - Toque vampírico"] = {
402857,
},
["Grabar guantes - Círculo de sanación"] = {
402859,
},
["Grabar guantes - Penitencia"] = {
402862,
},
["Grabar yelmo - Ojo del Vacío"] = {
402864,
},
["Grabar botas - Regeneración iracunda"] = {
403467,
},
["Grabar guantes - Ataque de la victoria"] = {
403470,
},
["Grabar botas - Intervenir"] = {
403472,
},
["Grabar pechera - Frenesí sangriento"] = {
403474,
},
["Grabar guantes - Devastar"] = {
403475,
},
["Grabar pantalones - Rayo furioso"] = {
403476,
},
["Grabar pechera - Flagelación"] = {
403480,
},
["Grabar yelmo - Ira infinita"] = {
403489,
},
["Armadura vil"] = {
403619,
},
["Grabar guantes - Poseer"] = {
403919,
},
["Grabar capa - Succión de alma"] = {
403920,
},
["Grabar guantes - Descarga de caos"] = {
403925,
},
["Grabar pechera - Canalización maestra"] = {
403932,
},
["Grabar guantes - Salva de descarga de las Sombras"] = {
403936,
},
["Grabar pechera - Lago de fuego"] = {
403937,
},
["Grabar guantes - Metamorfosis"] = {
403938,
},
["Combinar piezas de runa"] = {
406651,
},
["Explosión de las profundidades"] = {
406746,
},
["Invocar a Soboz"] = {
407580,
417056,
417315,
418065,
},
["Cólera vengativa"] = {
407788,
},
["Sello de martirio"] = {
407798,
},
["Ofrenda de sangre"] = {
408755,
426639,
},
["Reliquia de aprendizaje"] = {
408824,
421508,
},
["Tratado sobre descubrimiento"] = {
408833,
},
["Grabar cinturón - Ira concentrada"] = {
409163,
},
["Corazón del león"] = {
409580,
},
["Reliquia de aprendizaje (Sentencia)"] = {
409920,
},
["Tratado sobre sentencia"] = {
409930,
},
["Sobrecarga"] = {
454469,
},
["Matacobras"] = {
410115,
},
["Grabar guantes - Señal de la Luz"] = {
409999,
},
["Grabar guantes - Mano de expiación"] = {
410001,
},
["Grabar guantes - Golpe de cruzado"] = {
410002,
},
["Grabar pantalones - Maestría en auras"] = {
416037,
},
["Grabar pantalones - Escudo de vengador"] = {
410008,
},
["Grabar pantalones - Mano de sacrificio"] = {
410010,
},
["Grabar pantalones - Inspiración ejemplar"] = {
410011,
},
["Grabar brazal - Martillo del honrado"] = {
410013,
},
["Grabar pechera - Tormenta divina"] = {
410014,
},
["Grabar capa - Luz divina"] = {
410015,
},
["Grabar pechera - Golpes salvajes"] = {
410021,
},
["Grabar pantalones - Rugido salvaje"] = {
410023,
},
["Grabar guantes - Destrozar"] = {
410025,
},
["Grabar botas - Instintos de supervivencia"] = {
410027,
},
["Grabar guantes - Crecimiento salvaje"] = {
410028,
},
["Grabar cinturón - Eclipse"] = {
410029,
},
["Grabar pantalones - Flor de vida"] = {
410033,
},
["Grabar cinturón - Nutrir"] = {
410059,
},
["Grabar botas - Estado onírico"] = {
410060,
},
["Grabar pechera - Furia de Tempestira"] = {
410061,
},
["Grabar cinturón - Nova de fuego"] = {
410093,
},
["Grabar pechera - Sobrecarga"] = {
410094,
},
["Grabar guantes - Ráfaga de lava"] = {
410095,
},
["Grabar pechera - Especialización en doble empuñadura"] = {
410096,
},
["Grabar guantes - Escudo de agua"] = {
410097,
},
["Grabar pechera - Maestría con escudos"] = {
410098,
},
["Grabar pantalones - Guía ancestral"] = {
410099,
},
["Grabar cinturón - Arma vorágine"] = {
410100,
},
["Grabar pantalones - Escudo de tierra"] = {
410101,
},
["Grabar botas - Espíritu del alfa"] = {
410103,
},
["Grabar brazales - Mareas Vivas"] = {
410105,
},
["Grabar pantalones - Tradición de la tierra"] = {
410107,
},
["Grabar cinturón - Disparo firme"] = {
410109,
},
["Grabar pechera - Maestría de bestias"] = {
410110,
},
["Grabar pantalones - Disparo mortal"] = {
410111,
},
["Grabar pechera - Maestro tirador"] = {
410113,
},
["Grabar cinturón - Exponer debilidad"] = {
410114,
},
["Grabar botas - Especialización en doble empuñadura"] = {
410116,
},
["Grabar botas - Lanzador de trampas"] = {
410118,
},
["Grabar guantes - Disparo de quimera"] = {
410121,
},
["Grabar pechera - Lobo solitario"] = {
410122,
},
["Grabar guantes - Disparo explosivo"] = {
410123,
},
["Aprender Runa de Recuerdo"] = {
410958,
},
["Aprender Runa de Profecía"] = {
410971,
},
["Almizcle de perro de la pradera"] = {
411622,
},
["¿Disfraz ingenioso?"] = {
412179,
},
["Crear bálsamo"] = {
412428,
},
["Filete de pescado"] = {
412718,
},
["Ícono de baluarte"] = {
413338,
},
["Ícono diádico"] = {
413429,
},
["Ícono lítico"] = {
413432,
},
["Combinar flores de la pradera"] = {
413651,
},
["Ícono kajárico"] = {
413839,
},
["Colocar corona de la pradera"] = {
414724,
},
["Ídolo de aprendizaje (Cólera osuna)"] = {
414825,
},
["Ídolo de cólera osuna"] = {
414826,
},
["Bulbo de planta"] = {
414953,
},
["Ícono clástico"] = {
415012,
},
["Ícono galvánico"] = {
415015,
},
["Exorcista"] = {
415076,
},
["Grabar capa - Tempestad carmesí"] = {
415918,
},
["Grabar capa - Trabuco"] = {
415922,
},
["Grabar botas - Acecho"] = {
415926,
},
["Grabar botas - Poder con hechizos"] = {
415934,
},
["Grabar guantes - Bomba viva"] = {
415936,
},
["Grabar pantalones - Regeneración en masa"] = {
415939,
},
["Grabar pechera - Esclarecimiento"] = {
415942,
},
["Grabar cinturón - Descarga de fríoarcano"] = {
415948,
},
["Grabar yelmo - Dolor y sufrimiento"] = {
415991,
},
["Grabar pechera - Serendipia"] = {
415995,
},
["Grabar guantes - Abrasamiento mental"] = {
415996,
},
["Grabar pechera - Fuerza del alma"] = {
415997,
},
["Grabar botas - Actitud de gladiador"] = {
416002,
},
["Grabar guantes - Furia enfilada"] = {
416003,
},
["Grabar cinturón - Oleada de sangre"] = {
416004,
},
["Grabar cinturón - Tiempo preciso"] = {
416005,
},
["Grabar pantalones - Aflicción eterna"] = {
416008,
},
["Grabar pechera - Tácticas demoníacas"] = {
416009,
},
["Grabar botas - Conocimiento demoníaco"] = {
416014,
},
["Grabar brazales - Incinerar"] = {
416015,
},
["Grabar botas - Danza de los malvados"] = {
416017,
},
["Grabar botas - Escudo sacro"] = {
416028,
},
["Grabar botas - El arte de la guerra"] = {
416031,
},
["Grabar botas - Custodiado por la Luz"] = {
416035,
},
["Grabar pechera - Supervivencia del más fuerte"] = {
416042,
},
["Grabar guantes - Fuego solar"] = {
416044,
},
["Grabar guantes - Testarazo"] = {
416046,
},
["Grabar pantalones - Lacerar"] = {
416049,
},
["Grabar pechera - Semilla viviente"] = {
416050,
},
["Grabar brazales - Fuegos de Elune"] = {
416051,
},
["Grabar cinturón - Oleada de poder"] = {
416054,
},
["Grabar yelmo - Maña mental"] = {
416055,
},
["Grabar pechera - Lluvia de sanación"] = {
416057,
},
["Grabar capa - Coherencia"] = {
416062,
},
["Grabar yelmo - Quemar"] = {
416066,
},
["Grabar yelmo - Reflejos felinos"] = {
416083,
},
["Grabar yelmo - Bloquear y cargar"] = {
416085,
},
["Grabar cinturón - Especialista cuerpo a cuerpo"] = {
416086,
},
["Grabar botas - Golpe de dracoleón"] = {
416089,
},
["Grabar yelmo - Matanza rápida"] = {
416090,
},
["Grabar pantalones - Instrucción de francotirador"] = {
416091,
},
["Grabar brazales - Furia de raptor"] = {
416093,
},
["Feromona de víboris"] = {
416861,
},
["Restauración mejorada"] = {
417123,
},
["Experiencia cercana a la muerte"] = {
424472,
},
["Elixir de Videre"] = {
417627,
},
["Falsificar documentos"] = {
417743,
},
["Almizcle de conejo"] = {
418236,
},
["Sed de sangre primigenia"] = {
418509,
},
["Debuff Fire Resist -15"] = {
418738,
},
["Ídolo lunar"] = {
419288,
},
["Un lugar muy hogareño"] = {
419417,
},
["Ídolo feroz"] = {
420493,
},
["Colocar huevo"] = {
420664,
},
["Colocar estandarte de guerra"] = {
420666,
},
["Estandarte de guerra de la Horda"] = {
420667,
},
["Alimentar con alma"] = {
420709,
},
["Forma de sueño"] = {
1234770,
},
["Ícono de tempestad"] = {
420799,
},
["Espejismo"] = {
1231806,
},
["Mano servicial"] = {
420877,
420878,
},
["Prende tonel de pólvora"] = {
420899,
},
["Arpón de pesca"] = {
420964,
},
["Pozo de los deseos - Dar runa"] = {
421197,
},
["Indigestión infernal"] = {
421262,
},
["Almizcle de ciervo"] = {
421311,
},
["Tótem de batalla"] = {
421406,
},
["Combinar flores del prado"] = {
421436,
},
["Geoda con forma de cráneo"] = {
421479,
},
["Tratado sobre bendiciones"] = {
421510,
},
["Tratado sobre justicia"] = {
421535,
},
["Alimentar con carnada"] = {
421599,
},
["Alimentar con bocadillo"] = {
422171,
},
["Plantar semillas de calabaza"] = {
422387,
},
["Arpón nudoso"] = {
422397,
},
["Crear prototipo de motor"] = {
422477,
},
["Instalar motor"] = {
422478,
},
["Azotebranquias"] = {
422746,
},
["Veneno corrosivo ancestral"] = {
422996,
},
["Poder de ataque: feral (+59)"] = {
423002,
},
["Trueno aplastante"] = {
423003,
},
["Ídolo de la luna desequilibrado"] = {
423186,
},
["Equilibrio"] = {
423187,
},
["Velocidad de nado menor"] = {
423298,
},
["Bonificación de equipo de Matabestias"] = {
423299,
},
["Protección de M'grrgl"] = {
423300,
},
["Fetiche de travesuras"] = {
423474,
},
["Varita de adiestración de dracoleones"] = {
423478,
},
["Detección de sigilo menor"] = {
423481,
},
["Imbuir varita"] = {
423549,
1234598,
},
["Ídolo de la naturaleza desequilibrado"] = {
424336,
},
["Ídolo de del Sueño desequilibrado"] = {
424339,
},
["Unidad de autorreciclaje de trituradora"] = {
424641,
},
["Grabar pantalones - Oleada de estrellas"] = {
424718,
},
["Grabar cinturón - Rabia"] = {
424760,
},
["Grabar botas - Rey de la selva"] = {
424765,
},
["Reciclar"] = {
424788,
},
["Grabar guantes - Sablazo"] = {
424984,
},
["Grabar guantes - Degollador"] = {
424988,
},
["Grabar guantes - Daga de guardamano"] = {
424990,
},
["Grabar pechera - Matanza desde las Sombra"] = {
424992,
},
["Atravesar puerta"] = {
425067,
},
["Combinar mitades de llaves"] = {
425094,
},
["Grabar cinturón - Cuchillo envenenado"] = {
425102,
},
["Grabar botas - Maestro de la sutileza"] = {
425103,
},
["Grabar pantalones - Venas heladas"] = {
425170,
},
["Grabar pantalones - Oleada Arcana"] = {
425171,
},
["Grabar botas - Preservación cronoestática"] = {
425189,
},
["Grabar brazales - Palabra de poder: barrera"] = {
425213,
},
["Grabar pechera - Fe distorsionada"] = {
425215,
},
["Grabar botas - Plaga del Vacío"] = {
425216,
},
["Invocar elemental pútrido"] = {
425285,
},
["Grabar cinturón - Renovar potenciado"] = {
425309,
},
["Grabar cinturón - Esperanza renovada"] = {
425310,
},
["Grabar botas - Espíritu del redentor"] = {
425312,
},
["Grabar botas - Dispersión"] = {
425314,
},
["Ira del clarividente"] = {
425336,
},
["Grabar pantalones - Lobo fantasmal superior"] = {
425343,
},
["Grabar guantes - Explosión de arrabio"] = {
425344,
},
["Grabar guantes - Golpe rápido"] = {
425443,
},
["Grabar pechera - Arremetida enfurecida"] = {
425444,
},
["Grabar pechera - Belisario"] = {
425445,
},
["Grabar pantalones - Consumido por la ira"] = {
425446,
},
["Grabar pantalones - Asalto frenético"] = {
425447,
},
["Comesueños"] = {
451439,
},
["Grabar pantalones - Pacto demoníaco"] = {
425476,
},
["Grabar pantalones - Gracia demoníaca"] = {
425477,
},
["Arrojar cebo"] = {
425497,
},
["Cuerno de Lordaeron"] = {
425600,
},
["Grabar pechera - Suelo santo"] = {
425618,
},
["Grabar pechera - Égida"] = {
425619,
},
["Grabar pantalones - Reprimenda"] = {
425621,
},
["Grabar guantes - Cuchillada"] = {
425758,
},
["Grabar pechera - Golpes de cobra"] = {
425759,
},
["Garbar pantalones - Propagación serpentina"] = {
425760,
},
["Grabar pantalones - Golpe lateral"] = {
425762,
},
["Fatiga de arena"] = {
425798,
},
["Grabar botas - Tótem señuelo"] = {
425882,
},
["Grabar botas - Despertar ancestral"] = {
425883,
},
["Azote de podredumbre"] = {
425887,
},
["Champiñón de pantano"] = {
426019,
},
["Ídolo de las fieras"] = {
426072,
},
["Grabar cinturón - Protección maleable"] = {
426175,
},
["Grabar cinturón - Vaina de Luz"] = {
426178,
},
["Grabar cinturón - Infusión de Luz"] = {
426180,
},
["Invocación"] = {
468830,
},
["Ícono sulfúrico"] = {
426257,
},
["Grabar cinturón - Invocación"] = {
426443,
},
["Grabar cinturón - Grimorio de sinergia"] = {
426445,
},
["Grabar cinturón - Sombra y llamas"] = {
426452,
},
["Grabar botas - Llama de las Sombras"] = {
426467,
},
["Grabar yelmo - Venganza"] = {
426470,
},
["Grabar botas - Berrido de convocación"] = {
426491,
},
["¿Hablar con los muertos?"] = {
426606,
},
["Elixir de remordimientos fusionados"] = {
426607,
},
["Elixir de conocimiento"] = {
426612,
},
["Flebotomía"] = {
426754,
},
["Remplazar suministros"] = {
427020,
428837,
428838,
428840,
428842,
428843,
428844,
428845,
428846,
428847,
428848,
428849,
428850,
428851,
428853,
428855,
428856,
428857,
428858,
},
["Manto de la Segunda Guerra"] = {
427061,
},
["Grabar yelmo - Gusto por la sangre"] = {
427076,
},
["Grabar yelmo - Vigilancia"] = {
427078,
},
["Grabar yelmo - Maestría con escudos"] = {
427080,
},
["Grabar brazales - Desenfreno"] = {
427081,
},
["Grabar brazales - Escudo y espada"] = {
427082,
},
["Grabar brazales - Equipo de demolición"] = {
427084,
},
["Contragolpe del Vacío"] = {
427144,
},
["Uniforme de iniciado Escarlata"] = {
427592,
},
["Ataduras de fénix"] = {
428424,
},
["Cambio de plano"] = {
428489,
},
["Atrapar alimaña"] = {
428567,
},
["Grabar brazales - Gracia de Luz"] = {
429242,
},
["Grabar yelmo - Santuario mejorado"] = {
429247,
},
["Grabar yelmo - Cólera"] = {
429249,
},
["Grabar yelmo - Fanatismo"] = {
429251,
},
["Grabar brazales - Poder purificador"] = {
429255,
},
["Grabar brazales - Martillo de cólera mejorado"] = {
429261,
},
["Grabar yelmo - Congelación profunda"] = {
429304,
},
["Grabar yelmo - Anomalía temporal"] = {
429306,
},
["Grabar brazales - Armadura de arrabio"] = {
429308,
},
["Grabar brazales - Desplazamiento"] = {
429309,
},
["Grabar brazales - Descarga de fuego fardo"] = {
429311,
},
["Dije de escamas cambiantes"] = {
429339,
},
["Destruir la caja"] = {
429347,
},
["Rama de las sombras"] = {
431268,
},
["Tratado sobre destierro"] = {
429578,
},
["Explosivos para demoliciones"] = {
429732,
},
["Invocar sable de la noche de las centinelas"] = {
429856,
},
["Invocar lobo escolta"] = {
429857,
},
["Locura del Vacío"] = {
429867,
429868,
},
["Desenrollar bolsa"] = {
429961,
},
["Perspicacia oscura"] = {
429972,
},
["Perspicacia primigenia"] = {
430021,
},
["Descifrar pergamino"] = {
437707,
467763,
467782,
468225,
},
["Reintegración"] = {
430318,
},
["Berrido de convocación de Vallefresno"] = {
430352,
},
["Reemplazar suministros"] = {
430374,
430375,
430376,
430378,
430380,
430383,
430385,
430387,
430388,
430389,
430393,
430394,
430395,
430396,
430399,
430401,
430402,
430403,
430404,
430405,
430771,
430773,
430776,
435912,
435913,
435914,
435915,
435916,
435917,
435918,
435919,
435920,
435922,
435923,
435924,
435925,
435926,
435927,
435928,
435929,
435930,
435931,
435934,
435935,
435936,
435938,
435940,
435941,
435942,
435943,
435944,
435945,
435946,
435947,
435948,
446132,
446133,
446134,
446135,
446140,
446141,
446142,
446147,
446153,
446156,
446158,
446159,
446162,
446163,
446164,
446165,
446166,
446167,
446168,
446171,
446172,
446173,
446174,
446176,
446177,
},
["Afilar arma - Golpe"] = {
430392,
},
["Piedra de afilar Brazanegra"] = {
430397,
},
["Regeneración de maná y golpe con hechizos aumentados"] = {
430585,
},
["Aceite de maná Brazanegra"] = {
430409,
},
["Fortalecido para la batalla"] = {
430432,
},
["Recuperación arcana"] = {
430948,
},
["Precisión arcana"] = {
430949,
},
["Protección arcana: Fuego"] = {
430950,
},
["Protección arcana: Escarcha"] = {
430951,
},
["Poder arcano"] = {
430952,
},
["Recipiente de alma"] = {
431362,
},
["Grabar yelmo - Cornada"] = {
431447,
},
["Grabar yelmo - Piel de corteza mejorada"] = {
431449,
},
["Grabar yelmo - Vientos huracanados"] = {
431451,
},
["Grabar brazales - Regeneración frenética mejorada"] = {
431461,
},
["Grabar brazales - Floración"] = {
431468,
},
["Grabar brazales - Enfocar fuego"] = {
431601,
},
["Grabar brazales - TNT"] = {
431611,
},
["Grabar yelmo - Égida divina"] = {
431650,
},
["Grabar cinturón - Púa mental"] = {
431663,
},
["Grabar brazales - Oleada de Luz"] = {
431669,
},
["Grabar brazales - Desesperación"] = {
431673,
},
["Grabar brazales - Zona de vacío"] = {
431705,
},
["Grabar yelmo - Pandemia"] = {
431743,
},
["Grabar yelmo - Explosión de humo"] = {
431745,
},
["Grabar brazales - Aflicción inestable"] = {
431747,
},
["Grabar brazales - Invocar guardia vil"] = {
431756,
},
["Grabar brazales - Aura de inmolación"] = {
431758,
},
["Moledora automática de muchedumbre"] = {
432139,
},
["Trofeo de cabeza de lobo"] = {
432190,
},
["Grabar yelmo - Maremotos"] = {
432234,
},
["Grabar brazales - Trueno ensordecedor"] = {
432236,
},
["Grabar brazales - Choque estático"] = {
432238,
},
["Grabar brazales - Sobrecarga"] = {
432241,
},
["Grabar yelmo - Ataques centrados"] = {
432291,
},
["Grabar yelmo - Potencia de combate"] = {
432293,
},
["Grabar yelmo - Honor entre ladrones"] = {
432295,
},
["Grabar brazales - Acortar"] = {
432297,
},
["Grabar brazales - Carnicería"] = {
432299,
},
["Grabar brazales - Ventaja injusta"] = {
432301,
},
["Poción rompeborrasca"] = {
433427,
},
["Dar agua"] = {
433551,
},
["Recipiente de alma inagotable"] = {
433813,
},
["Sacrificio de sangre"] = {
1294644,
},
["Alquimia de sangre"] = {
433883,
433884,
446672,
446674,
463556,
1216026,
1216027,
},
["Plantar pararrayos"] = {
434350,
},
["¡Picante!"] = {
434488,
},
["Crear rosario"] = {
434503,
},
["Pasaje liminal"] = {
434752,
},
["Mezcla"] = {
434814,
},
["Limpiar corrupción"] = {
434827,
},
["Choque de electrocutor"] = {
434839,
},
["Arcanotrituradora de Mekkatorque"] = {
434841,
},
["Evocación menor"] = {
434851,
},
["Recoger espécimen"] = {
434957,
},
["Alma del Vacío"] = {
434994,
},
["[DNT] Desiccated Seed Pod"] = {
434996,
},
["Tallado de azufre"] = {
435086,
},
["Ídolo del molesto"] = {
435097,
},
["Aprender runa"] = {
435120,
466668,
},
["Cámara de combustión miniaturizada"] = {
435167,
},
["Agua de Elune'ara"] = {
435180,
},
["Combinar notas parciales de hechizo"] = {
435185,
},
["Ofrenda al espíritu de viento"] = {
435218,
},
["Llave de jaula de pumas"] = {
435317,
},
["Endurecido hasta el núcleo"] = {
435359,
},
["DNT SF Phase"] = {
435445,
},
["Encantar arma: Desguarnecer"] = {
435481,
},
["Poder de ataque: feral (+69)"] = {
435531,
},
["Armas de puño aumentadas"] = {
439651,
},
["Comprensión"] = {
435563,
},
["Monóculo de arcanofilamento gneurovinculado"] = {
435610,
},
["[DNT] Tarnished Prayer Bead I"] = {
435818,
},
["Cuero con resplandor tenue"] = {
435819,
},
["Arcanofilamento hiperconductivo"] = {
435827,
},
["[DNT] Tarnished Prayer Bead II"] = {
435833,
},
["Cordón de invocador"] = {
435841,
},
["[DNT] Tarnished Prayer Bead III"] = {
435844,
},
["Manto de invocador"] = {
435848,
},
["Bendición de Jani"] = {
435869,
},
["Disipación de gniodino"] = {
435895,
},
["Experimento giromático 420b"] = {
435900,
},
["Encantar pechera: Reprentizador"] = {
435903,
},
["Capucha gneurovinculada con resplandor"] = {
435904,
},
["Cajasesos de veraplata reflectiva"] = {
435906,
},
["Yelmo anulainterferencias templado"] = {
435908,
},
["Placas de veraplata de bajo fondo"] = {
435910,
},
["Almófar de escamas brillantes hiperconductivo"] = {
435949,
},
["Caperuza de canalizador gneuroconductiva"] = {
435951,
},
["Caperuza de escamas resistente a la radiación"] = {
435953,
},
["Engranajes de veraplata pulidos"] = {
435956,
},
["Murotuerca de veraplata giratorio"] = {
435958,
},
["Envoltura dorada hiperconductiva"] = {
435960,
439870,
},
["Tratado sobre salvación"] = {
435962,
},
["Bomba de radiación de alto rendimiento"] = {
435963,
435964,
},
["Bomba de radiación para tontos"] = {
435966,
435968,
},
["Gniodino aislante"] = {
435969,
},
["Poción de rejuvenecimiento levemente irradiada"] = {
435971,
},
["Irradiación leve"] = {
435973,
},
["Bendiciones potenciadas"] = {
435984,
},
["Transfigurador trogg 3000"] = {
435986,
},
["Runa inerte"] = {
435994,
},
["Encogemundos"] = {
436041,
},
["Pollo de ataque domesticado"] = {
436069,
439731,
},
["Caja fuerte diminuta"] = {
436104,
},
["Golpear gong"] = {
436278,
},
["Choque sagrado mejorado"] = {
436284,
1214297,
},
["Costo reducido de Choque de llamas"] = {
436286,
},
["Raptor sanguino jaspeado"] = {
436288,
463007,
},
["Llave de jaula oxidada"] = {
436295,
},
["Viaje salvaje de Aragriar"] = {
436326,
},
["Tigre de bengala"] = {
436327,
},
["Desangramiento"] = {
436332,
},
["Talismán arbóreo con juramento de sangre"] = {
436342,
},
["Nova de sangre"] = {
436347,
},
["Grabar pechera - Maestría en dos manos"] = {
436368,
},
["Santuario sanguino"] = {
436373,
},
["Esencia de Pacto infernal"] = {
436375,
},
["Talismán de tigre sangriento"] = {
436379,
},
["Joya tormenta de sangre"] = {
436381,
},
["Ofrenda de luz sanguínea"] = {
436383,
},
["Bendición del loa de la sangre"] = {
436387,
},
["Tormenta de sangre"] = {
436414,
},
["Rastro de bocadillos"] = {
436432,
},
["Lazo sangriento"] = {
436469,
},
["Tempestad salpicada de sangre"] = {
436477,
},
["Impacto infernal"] = {
436478,
},
["Poder de ataque: feral (+80)"] = {
436480,
},
["Rajadura sangrecorteza"] = {
436482,
},
["Infusión de núcleo del vacío"] = {
436545,
},
["DNT Void Phase"] = {
436563,
},
["Grabar capa - Abanico de cuchillos"] = {
436609,
},
["Golpe crítico de mascota +1%"] = {
436690,
},
["Intelecto expandido"] = {
436949,
},
["Entereza aumentada"] = {
436951,
},
["Usar eco"] = {
436952,
437053,
437054,
437055,
458454,
461764,
461765,
461767,
461769,
461770,
461771,
461772,
},
["Salvajismo dominante"] = {
436956,
},
["Llamado totémico"] = {
437009,
},
["Cosecha de almas"] = {
437032,
},
["Costo de sello reducido"] = {
437059,
},
["Portal de invocación"] = {
437169,
},
["Inspiración cargada"] = {
437327,
},
["Resistencia a radiación radical"] = {
437340,
},
["Choque neurológico"] = {
437349,
},
["Meditación neuromántica"] = {
437357,
},
["Choque hiperconductivo"] = {
437362,
},
["Engranajes afilados"] = {
437367,
},
["Moneda de la suerte"] = {
437368,
},
["Concentración intensa"] = {
437377,
},
["Fuerza de voluntad reforzada"] = {
437382,
},
["Redirigir"] = {
438040,
},
["Reconocimiento sangriento"] = {
438105,
},
["Abalorio de JcJ"] = {
438273,
474386,
},
["Sigilo de Ariden"] = {
438295,
},
["Revelar jinete oscuro"] = {
438305,
},
["Bomba incendiaria"] = {
1237147,
},
["Sigilo de innovación"] = {
439155,
439156,
},
["Veneno sebáceo"] = {
439462,
439500,
},
["Veneno entumecedor"] = {
439464,
439505,
},
["Veneno atrófico"] = {
439465,
439503,
},
["Grabar capa - Flagelo mejorado"] = {
439765,
},
["Grabar capa - Árbol de la vida"] = {
439767,
},
["Grabar capa - Lluvia de estrellas"] = {
439770,
},
["Elixir arcano inferior"] = {
439959,
439960,
1250791,
1250971,
},
["Crioexplosión"] = {
440212,
},
["Infundir hoja"] = {
1302286,
1302293,
1302294,
},
["Grabar capa - Carne fresca"] = {
440492,
},
["Grabar capa - Muerte súbita"] = {
440494,
},
["Grabar capa - Inventiva"] = {
440557,
},
["Grabar capa - Salva mejorada"] = {
440560,
},
["Grabar capa - Doble tenebroso"] = {
440563,
},
["Grabar capa - Espíritu feral"] = {
440630,
},
["Poder de ataque: feral (+36)"] = {
440632,
},
["Grabar capa - Tormenta, Tierra y Fuego"] = {
440634,
},
["Grabar capa - Escudo de rectitud"] = {
440788,
},
["Grabar capa - Choque y terror"] = {
440790,
},
["Grabar capa - Venganza recta"] = {
440792,
},
["Lanzar brebaje"] = {
440827,
},
["Combinar ofrendas"] = {
440829,
},
["Imbuir emblema"] = {
440830,
},
["Resguardo de los muertos"] = {
440841,
},
["Grabar capa - Orbe congelado"] = {
440858,
},
["Grabar botas - Exterminación"] = {
440922,
},
["Grabar capa - Marca del caos"] = {
440924,
},
["Grabar capa - Armadura infernal"] = {
440926,
},
["DNT SF Proc"] = {
441540,
},
["Lazo infernal"] = {
443265,
447590,
},
["Semilla de renovación"] = {
443278,
},
["Furia del maestro del acero"] = {
443358,
},
["Capucha de ratero"] = {
443632,
},
["Escudo de los elementos"] = {
444509,
},
["Designar: Misión I de Bosque del Ocaso"] = {
444519,
},
["Designar: Misión II de Bosque del Ocaso"] = {
444524,
},
["Designar: Misión III de Bosque del Ocaso"] = {
444527,
},
["Designar: Misión IV de Bosque del Ocaso"] = {
444528,
},
["Designar: Misión V de Bosque del Ocaso"] = {
444530,
},
["Designar: Misión VI de Bosque del Ocaso"] = {
444531,
},
["Designar: Misión VII de Bosque del Ocaso"] = {
444532,
},
["Designar: Misión VIII de Bosque del Ocaso"] = {
444533,
},
["Designar: Misión IX de Bosque del Ocaso"] = {
444534,
},
["Designar: Misión X de Bosque del Ocaso"] = {
444535,
},
["Designar: Misión XI de Bosque del Ocaso"] = {
444537,
},
["Designar: Misión XII de Bosque del Ocaso"] = {
444539,
},
["Designar: Misión XIII de Bosque del Ocaso"] = {
444540,
},
["Designar: Misión XIV de Bosque del Ocaso"] = {
444541,
},
["Designar: Misión XV de Bosque del Ocaso"] = {
444542,
},
["Designar: Misión XVI de Bosque del Ocaso"] = {
444543,
},
["Designar: Misión XVII de Bosque del Ocaso"] = {
444544,
},
["Designar: Misión XVIII de Bosque del Ocaso"] = {
444545,
},
["Designar: Misión I de Vallefresno"] = {
444550,
},
["Designar: Misión II de Vallefresno"] = {
444551,
},
["Designar: Misión III de Vallefresno"] = {
444552,
},
["Designar: Misión IV de Vallefresno"] = {
444553,
},
["Designar: Misión V de Vallefresno"] = {
444554,
},
["Designar: Misión VI de Vallefresno"] = {
444555,
},
["Designar: Misión VII de Vallefresno"] = {
444556,
},
["Designar: Misión VIII de Vallefresno"] = {
444557,
},
["Designar: Misión IX de Vallefresno"] = {
444558,
},
["Designar: Misión X de Vallefresno"] = {
444559,
},
["Designar: Misión XI de Vallefresno"] = {
444561,
},
["Designar: Misión XII de Vallefresno"] = {
444563,
},
["Designar: Misión XIII de Vallefresno"] = {
444565,
},
["Designar: Misión XIV de Vallefresno"] = {
444566,
},
["Designar: Misión XV de Vallefresno"] = {
444567,
},
["Designar: Misión XVI de Vallefresno"] = {
444568,
},
["Designar: Misión XVII de Vallefresno"] = {
444569,
},
["Designar: Misión XVIII de Vallefresno"] = {
444570,
},
["Designar: Misión I de Tierras del Interior"] = {
444571,
},
["Designar: Misión II de Tierras del Interior"] = {
444573,
},
["Designar: Misión III de Tierras del Interior"] = {
444574,
},
["Designar: Misión IV de Tierras del Interior"] = {
444575,
},
["Designar: Misión V de Tierras del Interior"] = {
444576,
},
["Designar: Misión VI de Tierras del Interior"] = {
444577,
},
["Designar: Misión VII de Tierras del Interior"] = {
444578,
},
["Designar: Misión VIII de Tierras del Interior"] = {
444579,
},
["Designar: Misión IX de Tierras del Interior"] = {
444580,
},
["Designar: Misión X de Tierras del Interior"] = {
444581,
},
["Designar: Misión XI de Tierras del Interior"] = {
444582,
},
["Designar: Misión XII de Tierras del Interior"] = {
444583,
},
["Designar: Misión XIII de Tierras del Interior"] = {
444584,
},
["Designar: Misión XIV de Tierras del Interior"] = {
444585,
},
["Designar: Misión XV de Tierras del Interior"] = {
444586,
},
["Designar: Misión XVI de Tierras del Interior"] = {
444587,
},
["Designar: Misión XVII de Tierras del Interior"] = {
444588,
},
["Designar: Misión XVIII de Tierras del Interior"] = {
444589,
},
["Designar: Misión I de Feralas"] = {
444590,
},
["Designar: Misión II de Feralas"] = {
444591,
},
["Designar: Misión III de Feralas"] = {
444592,
},
["Designar: Misión IV de Feralas"] = {
444593,
},
["Designar: Misión V de Feralas"] = {
444594,
},
["Designar: Misión VI de Feralas"] = {
444595,
},
["Designar: Misión VII de Feralas"] = {
444596,
},
["Designar: Misión VIII de Feralas"] = {
444597,
},
["Designar: Misión IX de Feralas"] = {
444598,
},
["Designar: Misión X de Feralas"] = {
444599,
},
["Designar: Misión XI de Feralas"] = {
444600,
},
["Designar: Misión XII de Feralas"] = {
444601,
},
["Designar: Misión XIII de Feralas"] = {
444602,
},
["Designar: Misión XIV de Feralas"] = {
444603,
},
["Designar: Misión XV de Feralas"] = {
444604,
},
["Designar: Misión XVI de Feralas"] = {
444605,
},
["Designar: Misión XVII de Feralas"] = {
444606,
},
["Designar: Misión XVIII de Feralas"] = {
444607,
},
["Punición sagrada"] = {
1326019,
},
["Parasomnia"] = {
446707,
},
["Mirada de sapta turbia"] = {
445181,
446580,
446581,
446582,
},
["Diablillo explorador"] = {
445459,
},
["Combinar fragmento de aire"] = {
445748,
},
["Cerrar portal vil"] = {
448381,
},
["Martillo de geodas"] = {
446089,
},
["Protección gneuroestática"] = {
446092,
},
["Ídolo del arrastrapiés colérico"] = {
446095,
},
["Cristal de resonancia de pesadilla"] = {
446097,
},
["Palo de maleficios poco ortodoxo"] = {
446098,
},
["Inanimado"] = {
446100,
},
["Ceremonia de sangre atal'ai"] = {
446101,
},
["Roca encantada de Atal'alarion"] = {
446104,
},
["Invocar Serpiente alada esquelética"] = {
446105,
},
["Disparo de hacha pistola"] = {
446106,
},
["Unitardo de múrloc mimoaletas verde"] = {
446137,
},
["Escudo Sagrado mejorado"] = {
446213,
},
["Tótem de linaje atormentado"] = {
446220,
},
["Poder de pesadilla"] = {
446228,
},
["Sigilo de sueños vivos"] = {
446240,
},
["Mojo atal'ai de magia prohibida"] = {
446256,
},
["Fuerza implacable"] = {
446289,
},
["Poder incontenible"] = {
446297,
},
["Armadura frágil"] = {
446310,
},
["Sudario esmeralda"] = {
446322,
},
["Mojo Atal'ai de guerra"] = {
446336,
},
["Reconstrucción de Iodax"] = {
446363,
},
["Armonizado con el Vacío"] = {
446382,
},
["Baraja de Dunas"] = {
446384,
},
["Baraja de Pesadillas"] = {
446385,
},
["Baraja de Plagas"] = {
446386,
},
["Baraja de Naturaleza"] = {
446387,
},
["Mojo atal'ai de guerra"] = {
446396,
},
["Generador de arcoíris"] = {
446397,
},
["Percibir"] = {
446398,
},
["Sello atal'ai de poderío"] = {
446451,
},
["Canalizar cristales ley"] = {
446454,
},
["Sello atal'ai de mojo"] = {
446459,
},
["Sello atal'ai de serenidad"] = {
446472,
},
["Carga explosiva para tontos"] = {
446504,
},
["Hacer ofrenda"] = {
446509,
},
["Ecos de locura"] = {
446518,
},
["Ecos de demencia"] = {
446545,
},
["Ecos de los depravados"] = {
446570,
},
["Ecos de pavor"] = {
446579,
},
["Ecos de miedo"] = {
446592,
},
["Ecos de los Malditos"] = {
446620,
},
["Paño para limpiar armas"] = {
446637,
},
["Compartir sueño"] = {
446665,
},
["Succión de pesadilla"] = {
446675,
},
["Angustia del Sueño"] = {
446689,
},
["Rugido de Agamaggan"] = {
446704,
},
["Rugido del Sueño"] = {
446705,
},
["Poder de ataque: feral (+73)"] = {
446708,
},
["Rugido del guardián"] = {
446709,
},
["Rugido de la arboleda"] = {
446710,
},
["Durian de jungla"] = {
446715,
},
["Ladrón de huevo"] = {
446716,
},
["Arco de luchador de fosa gurubashi"] = {
446723,
},
["Bloodthirst Bow Health Drain Trigger"] = {
446724,
},
["Velocidad trol"] = {
446729,
},
["Tótem de precisión ígnea"] = {
446730,
},
["Lanza con púas de rebanacabezas"] = {
446731,
},
["Combinar fragmento de fuego"] = {
446802,
},
["Combinar fragmento de tierra"] = {
446803,
},
["Combinar fragmento de agua"] = {
446804,
},
["Maleficio hundido"] = {
446806,
},
["Invocar a Agamaggan"] = {
446891,
},
["Invocar abisario enfurecido"] = {
447054,
},
["Poder de ataque: feral (+67)"] = {
447274,
},
["Ídolo del enjambre"] = {
447296,
},
["Elaborar tintura"] = {
447472,
},
["Tintura de hierba de sátiro"] = {
447475,
},
["Combinar aura de inmolación"] = {
447537,
},
["Combinar bastón de naturaleza enfermiza"] = {
447556,
},
["Picadura de la serpiente"] = {
447894,
},
["Sueños inquietos"] = {
448084,
},
["Sabiduría de Hyjal"] = {
448149,
},
["Arbusto de negociación"] = {
448614,
},
["Cajón de suministros vacío"] = {
448618,
},
["Pergamino de reparación espacial"] = {
448624,
},
["Armonización con línea ley"] = {
448627,
},
["Interceptar suministros"] = {
448629,
},
["Zila Gular"] = {
448686,
},
["Poder de ataque: feral (+114)"] = {
449668,
},
["Benevolencia"] = {
1292142,
},
["Ataque extra"] = {
1223010,
},
["Tratado de prontitud sagrada"] = {
449980,
1249152,
},
["Gla'sir"] = {
452428,
453017,
},
["Rae'lar"] = {
452432,
},
["Invocar a Gla'sir"] = {
452433,
},
["Invocar a Rae'lar"] = {
452434,
},
["Terrestris"] = {
452466,
469183,
},
["Defensa de los Vuelos"] = {
452474,
},
["Poder de ataque: feral (+260)"] = {
453053,
},
["Forma astral"] = {
469271,
},
["Grabar anillo - Especialización en espadas"] = {
453635,
},
["Grabar anillo - Especialización en hachas"] = {
453688,
},
["Grabar anillo - Especialización en mazas"] = {
453689,
},
["Grabar anillo - Especialización en dagas"] = {
453690,
},
["Grabar anillo - Especialización en armas de puño"] = {
453691,
},
["Grabar anillo - Especialización en armas a distancia"] = {
453692,
},
["Grabar anillo - Especialización en armas de asta"] = {
453694,
},
["Grabar anillo - Especialización en lo Arcano"] = {
453695,
},
["Grabar anillo - Especialización en Fuego"] = {
453696,
},
["Grabar anillo - Especialización en Escarcha"] = {
453697,
},
["Grabar anillo - Especialización en Naturaleza"] = {
453698,
},
["Grabar anillo - Especialización en las Sombras"] = {
453700,
},
["Grabar anillo - Especialización Sagrada"] = {
453702,
},
["Grabar anillo - Especialización en combate Feral"] = {
453703,
},
["Redireccionar portal"] = {
454017,
454466,
},
["Núcleo obsidiano fundido"] = {
455586,
},
["Pulir"] = {
455876,
},
["Ícono voltaico"] = {
456223,
},
["Combinación de notas de hechizo rotas"] = {
456937,
},
["Revistiendo con icor"] = {
457012,
},
["Pedazo de carne rancio"] = {
457021,
},
["Veneno oculto I"] = {
458821,
458822,
},
["Invocar escudero"] = {
459170,
459207,
459232,
473384,
},
["Sonar de desierto"] = {
459217,
459221,
},
["Capturar eco"] = {
459261,
},
["Grabar anillo - Especialización en defensa"] = {
459313,
},
["Aumento de daño por Multidisparo"] = {
459593,
},
["Reducción de costo de Cambio de forma"] = {
459594,
},
["Reducción de retardo de lanzamiento de Cólera"] = {
459595,
},
["Aumento de duración de Piel de corteza"] = {
459596,
},
["Aumento de daño de Golpe de raptor"] = {
459598,
},
["Reducción de retardo de lanzamiento de Explosión arcana"] = {
459600,
},
["Aumento de daño de Sentencia"] = {
459601,
},
["Aumento de probabilidad de golpe crítico de Choque sagrado"] = {
459602,
1306429,
},
["Reducción de duración de Alma debilitada"] = {
459603,
},
["Reducción de retardo de lanzamiento de Explosión mental"] = {
459604,
},
["Aumentar duración de Sprint"] = {
459605,
},
["Reducción de retardo de lanzamiento de Dolor abrasador"] = {
459607,
},
["Acelerante de flotabilidad guiada"] = {
459613,
},
["Dedicación"] = {
1234903,
},
["Rumsey tibio con crema"] = {
460332,
},
["Fuego purificador"] = {
460338,
460340,
},
["Poder de ataque: feral (+358)"] = {
460339,
},
["Poder de ataque: feral (+124)"] = {
460343,
},
["Destruye la protección de Kel'thuzad"] = {
460363,
},
["Invocar espíritu de enano"] = {
460375,
},
["Toque de sanación débil"] = {
460928,
},
["Manto del Alba flamígero bendecido"] = {
460963,
},
["[DNT] Calyx - Complete Quest"] = {
462516,
},
["Dominio del duque"] = {
461084,
},
["Caminata acuática"] = {
461120,
},
["Responder llamado"] = {
461124,
},
["Coronación hidraxiana"] = {
461129,
},
["Juramento del mar"] = {
461137,
},
["Mano de la Injusticia"] = {
461164,
},
["Sangre contaminada por los demonios"] = {
461224,
},
["Corazón del antárbol"] = {
461226,
},
["Guardián de la naturaleza"] = {
461227,
},
["Extinguir fuego"] = {
461231,
},
["Furia de Acechalunas"] = {
461235,
},
["Cráneo de llama de las sombras"] = {
461237,
},
["Resguardo altruista"] = {
461240,
461241,
},
["Anillo de diplomático"] = {
461269,
},
["Resguardo de ilusión Diente Oscuro"] = {
461289,
},
["Tratado sobre los consagrados"] = {
463146,
},
["Tratado sobre los devotos"] = {
461292,
},
["Tótem de trueno"] = {
461295,
1249154,
},
["Tótem de fuego embravecido"] = {
461298,
},
["Tótem de vitalidad terránea"] = {
461299,
},
["Tótem de las llanuras"] = {
461301,
},
["Ídolo de desangramiento"] = {
461304,
},
["Ídolo de desangramiento (oso)"] = {
461306,
},
["Ídolo de la arboleda"] = {
461308,
},
["Juramento de protección"] = {
461314,
},
["Horquilla de Prestor"] = {
461317,
},
["Ofrenda de Gob"] = {
461318,
},
["Valor de Azeroth"] = {
461475,
},
["[DNT] Power Overwhelming"] = {
461520,
},
["Poder de ataque: feral (+172)"] = {
461580,
},
["Corcel divino"] = {
461607,
},
["Poder de ataque: feral (+109)"] = {
461629,
},
["[DNT] Idol of the Huntress"] = {
461640,
},
["[DNT] Idol of the Huntress Setup"] = {
461644,
},
["Sobrehombros de dragontina azul filosa"] = {
461645,
},
["Martillo de tormenta magistral de jinete celestial"] = {
461647,
},
["Leotardos de dragontina verde viva"] = {
461649,
},
["Guanteletes de placas ígneas de la técnica oculta"] = {
461651,
},
["Capa cromática luminosa"] = {
461653,
},
["Coraza de dragontina negra endurecida"] = {
461655,
},
["Leotardos de dragontina negra endurecida"] = {
461657,
},
["Sobrehombros de dragontina negra endurecida"] = {
461659,
},
["Coraza volcánica magistral"] = {
461661,
},
["Sobrehombros volcánicos magistrales"] = {
461663,
},
["Leotardos volcánicos magistrales"] = {
461665,
},
["Placa Hierro Negro templada"] = {
461667,
},
["Campeona de arcanita refinada"] = {
461669,
},
["Guanteletes de mayor aferramiento"] = {
461671,
},
["Coraza de dragontina azul filosa"] = {
461673,
},
["Segadora de arcanita refinada"] = {
461675,
},
["Guanteletes de dragontina verde viva"] = {
461677,
},
["Combate feral aumentado"] = {
461681,
},
["Poder de ataque: feral (+189)"] = {
461685,
},
["Capa ondeante de maestro de oficios"] = {
461690,
},
["Disfraz de ogro Gordok sintético"] = {
461692,
},
["Gracia de Geddon"] = {
461701,
},
["Avambrazos de Vuelo presto"] = {
461706,
},
["Toga de tela lunar incandescente"] = {
461708,
},
["Rifle de tirador certero de núcleo ígneo"] = {
461710,
},
["Martillo de los titanes refinado"] = {
461712,
},
["Profanación"] = {
461714,
},
["Buscacorazones mortal"] = {
461716,
},
["Coraza de dragontina verde viva"] = {
461720,
},
["Guanteletes de núcleo demoníaco"] = {
461722,
},
["Leotardos de núcleo demoníaco"] = {
461724,
},
["Bolsa de paño rúnico reforzada con cuero"] = {
461727,
},
["Guarda de Escarcha endurecida"] = {
461730,
},
["Martillo de batalla con encantamiento delicado"] = {
461733,
},
["Malla invencible"] = {
461735,
},
["Guanteletes de tempestad"] = {
461737,
},
["Cresta de guerra del gran jefe"] = {
461739,
},
["Hoja sabia del archimago"] = {
461743,
},
["Jubón de tela lunar incandescente"] = {
461747,
},
["Diadema de tela lunar incandescente"] = {
461750,
},
["Leotardos de tela lunar incandescentes"] = {
461752,
},
["Faja de perspicacia arcana"] = {
461754,
},
["Sigilo de envío"] = {
461833,
},
["Tifón"] = {
461985,
},
["Instinto primigenio"] = {
462214,
},
["Cinturón del archimago bordado"] = {
462282,
},
["Invocar cañón carmesí"] = {
462358,
},
["Bloqueo de la Madre de linaje"] = {
463564,
},
["Sigilo de aguas fluidas"] = {
463864,
463866,
},
["Recubrimiento de escudo conductor"] = {
463868,
463869,
},
["Encantar escudo - Ley de la naturaleza"] = {
463871,
},
["Add Holy Dam - Weap 04"] = {
465412,
},
["Fervor del cruzado"] = {
465414,
},
["Cambiar de actitud"] = {
465417,
465418,
},
["Crear campamento"] = {
465447,
},
["Clean Up Quel'Serrar SoD to Era [DNT]"] = {
465699,
},
["Clean Up Masterwork Volcanic Leggings in Era [DNT]"] = {
465719,
},
["Visión profética"] = {
465787,
},
["Teletransporte a otro momento"] = {
465789,
},
["Armonizar bastón de inferno"] = {
466116,
},
["Armonizar bastón de helada"] = {
466117,
},
["Armonizar bastón de orden"] = {
466118,
},
["Máscara de ninja"] = {
466513,
466565,
466653,
466745,
466747,
467348,
},
["Apuntacorazones"] = {
467145,
},
["Aliento de dragón"] = {
467271,
},
["Garra de los cromáticos"] = {
467407,
},
["The Black Book Dummy"] = {
467466,
},
["Sigilo de cambiaformas"] = {
467467,
},
["Lifegiving Gem Dummy"] = {
467508,
},
["Venomous Totem Dummy"] = {
467512,
},
["Aegis of Preservation Dummy"] = {
467528,
},
["Infestadores de cerebros de Mar'li"] = {
467720,
},
["Mar'li's Eye Dummy"] = {
467751,
},
["Ancient Cornerstone Grimoire Dummy"] = {
467753,
},
["Espíritu serpentino"] = {
467754,
},
["Ensamblar bastón de orden"] = {
467790,
},
["Triturador de Jeklik"] = {
467813,
},
["Aguijón colateral"] = {
469672,
469673,
},
["Ejecutor de pescado"] = {
467836,
467837,
},
["Imbuir esencia de fuego"] = {
468125,
},
["Comenzar esencia de fuego"] = {
468133,
},
["Añadir daño de Fuego: arma 02"] = {
468168,
468170,
},
["Cerrar falla vil creciente"] = {
468211,
},
["Limpiar runa"] = {
468252,
},
["Daño de mascota aumentado +2%"] = {
468270,
},
["Daño de mascota aumentado +1%"] = {
468272,
},
["Tiempo de reutilización de Orbe congelado reducido"] = {
468273,
},
["S03 - Item - Cutthroat Bonus Chance"] = {
468288,
},
["Tótem señuelo reducido"] = {
468289,
},
["Reducción del tiempo de reutilización de Rajar"] = {
468303,
},
["Reducción de costo de Embate con escudo"] = {
468309,
},
["Cólera de las bestias mejorada"] = {
468310,
},
["Caricia de animista"] = {
468314,
},
["Equilibrio de animista"] = {
468318,
},
["Furia de animista"] = {
468321,
},
["Rugido de animista"] = {
468323,
},
["Sello de sincretista"] = {
468328,
},
["Sigilo de sincretista"] = {
468330,
},
["Blasón de sincretista"] = {
468332,
},
["Emblema de sincretista"] = {
468339,
},
["Maldición profética"] = {
468344,
},
["Abrazo de la muerte"] = {
468347,
},
["Avance de la muerte"] = {
468349,
},
["Abrazo de Vodouisant"] = {
468351,
},
["Sudario de Vodouisant"] = {
468354,
},
["Encanto de Vodouisant"] = {
468359,
},
["Vigilancia de Vodouisant"] = {
468362,
},
["Maldición hudú"] = {
468368,
},
["Presencia de valor"] = {
468376,
},
["Presencia de vista"] = {
468380,
},
["Furia del halcón"] = {
468383,
},
["Alineado con la naturaleza"] = {
468387,
},
["Fijado"] = {
468388,
},
["Renataki's Charm of Trickery Dummy"] = {
468459,
},
["Guardia de Gri'lek"] = {
468462,
},
["Potencia de escarcha"] = {
468512,
},
["[DNT] Priest Epic Book - Cosmetic"] = {
468528,
469823,
},
["Punctured Voodoo Doll WLK  DND"] = {
468557,
},
["Imbuir esencia de escarcha"] = {
468638,
},
["Abrir suministros sospechosos"] = {
468698,
},
["Poder de ataque: feral (+338)"] = {
468700,
},
["Grabar anillo - Especialización de sanación"] = {
468761,
},
["Grabar anillo - Especialización de meditación"] = {
468763,
},
["Cólera de Wray"] = {
468768,
},
["Reflector de naturaleza"] = {
468769,
},
["Celda de relámpago"] = {
468780,
},
["Combinar guadaña del caos agotada"] = {
468836,
468837,
468838,
468839,
},
["Combinar guadaña del caos"] = {
468840,
},
["Tratado sobre asombro"] = {
468913,
},
["Poder de ataque: feral (+298)"] = {
468993,
},
["Cerrar nuevo portal vil"] = {
469020,
},
["Tallado de las sombras"] = {
469085,
},
["Suzerain, Defender of the Dragonflights"] = {
469086,
},
["Combinar trozos de sigilo"] = {
469128,
},
["Peregrino"] = {
469140,
},
["Bloody Test Visual [DNT]"] = {
469147,
},
["Cernícalo"] = {
469148,
},
["Tomo de Cassandra"] = {
469191,
},
["Enfriar llamas"] = {
469199,
},
["Encender llamas"] = {
469201,
},
["Guadaña del caos"] = {
469211,
},
["Cosecha demoníaca"] = {
469221,
},
["Despojar pergamino: AIEESNC ED SACEARCH"] = {
469231,
},
["Bastón del orden"] = {
469236,
},
["Bastón de inferno"] = {
469237,
},
["Bastón de helada blanca"] = {
469238,
},
["Goblificado"] = {
469262,
},
["Dummy Test Visual Proc Driver [DNT]"] = {
469632,
471695,
1215456,
},
["Bloodied Zin'rokh Visual [DNT]"] = {
469674,
},
["Pepe"] = {
469699,
},
["Llamar a Aeonas"] = {
469891,
},
["QAEnchant Shield Law of Nature"] = {
469753,
},
["Blackwing Lair Ahoy!"] = {
469777,
},
["Ilusión pasiva"] = {
469985,
},
["Forma felina de fuego"] = {
470037,
},
["Tratado sobre abundancia"] = {
470078,
},
["Ídolo de enfoque celestial"] = {
470079,
},
["Ídolo de enfoque felino"] = {
470080,
},
["Tótem de tormentas embravecidas"] = {
470081,
},
["Tótem de los elementos"] = {
470105,
},
["Tótem de flujo astral"] = {
470235,
},
["Tótem de corrientes conductoras"] = {
470240,
},
["Tratado sobre cólera"] = {
470246,
},
["Tratado sobre revancha"] = {
470263,
},
["Aumentar sanación de Nutrir"] = {
470266,
},
["Ídolo de crueldad"] = {
470269,
},
["Venda de paño rúnico denso"] = {
470349,
},
["Sopa de pinza oscura"] = {
470359,
},
["Branquirrojo ahumado"] = {
470370,
},
["Lustre trol magnífico"] = {
471400,
471401,
},
["Alma del demonio"] = {
471698,
},
["Cuerno del Alba"] = {
1218121,
},
["Arrullo de cantaflor"] = {
1218071,
},
["Bendición de Neptulon"] = {
1218072,
},
["Poderío de Roca Negra"] = {
1218074,
},
["Daño de fortuna de las Sombras"] = {
1218073,
},
["Caldero de aguardiente"] = {
473466,
},
["Sueños de Zandalar"] = {
1218075,
},
["Disyunción elemental"] = {
473482,
},
["Trampa de arena explosiva"] = {
473493,
},
["Rayo congelamático"] = {
473525,
},
["Escabullida"] = {
473544,
},
["Lazo"] = {
473561,
},
["Invocar anciano"] = {
473702,
},
["Invocar Tanque de batalla qiraji verde claro"] = {
473847,
},
["Invocar Tanque de batalla qiraji azul oscuro"] = {
473856,
},
["Invocar Tanque de batalla qiraji azul claro"] = {
473862,
},
["Invocar Tanque de batalla qiraji naranja"] = {
473872,
},
["Invocar Tanque de batalla qiraji crepuscular"] = {
473881,
},
["Invocar Tanque silítido domado"] = {
473900,
},
["Amuleto de Guarda del mal"] = {
474116,
},
["Pensamientos apabullantes"] = {
474142,
},
["Profetas qiraji"] = {
474196,
},
["Desequipar bastón de los Profetas qiraji"] = {
474232,
},
["Bendición de Ji'zhi"] = {
474236,
},
["Elixir sin fondo de Tragonublo"] = {
1213144,
},
["Incensario del falso profeta"] = {
1213145,
},
["Collar de Pureza"] = {
1213232,
},
["Recompuesto"] = {
1213234,
},
["Togas del Guardia de batalla"] = {
1213238,
},
["Sudario terráneo"] = {
1213335,
},
["Golpe de antaño"] = {
1213390,
},
["Disparo de antaño"] = {
1213395,
},
["Hechizo de antaño"] = {
1213398,
},
["Sanación de antaño"] = {
1213405,
},
["Pericia de antaño"] = {
1213407,
},
["Jaula de cabeza filoespina"] = {
1213481,
},
["Hombreras de placas filoespina"] = {
1213484,
},
["Placa de batalla filoespina"] = {
1213490,
},
["Atracadora de obsidiana"] = {
1213492,
},
["Adalid de obsidiana"] = {
1213498,
},
["Destructora de obsidiana"] = {
1213500,
},
["Martillo de tormenta de obsidiana"] = {
1213502,
},
["Hoja sabia de obsidiana"] = {
1213504,
},
["Defensora de obsidiana"] = {
1213506,
},
["Refuerzo para armadura de quitina resplandeciente"] = {
1213513,
},
["Refuerzo para armadura de quitina afilada"] = {
1213519,
},
["Capucha zarzafilo"] = {
1213521,
},
["Hombreras zarzafilo"] = {
1213523,
},
["Cueros zarzafilo"] = {
1213525,
},
["Capucha vampírica"] = {
1213527,
},
["Chal vampírico"] = {
1213530,
},
["Toga vampírica"] = {
1213532,
},
["Bufanda de seda qiraji"] = {
1213534,
},
["Manteo de seda qiraji"] = {
1213536,
},
["Capa de seda qiraji"] = {
1213538,
},
["Mantón de seda qiraji"] = {
1213540,
},
["Frasco de pena implacable"] = {
1213544,
1213886,
},
["Frasco de conocimiento antiguo"] = {
1213546,
1213892,
},
["Frasco de los dioses antiguos"] = {
1213548,
1213901,
},
["Frasco de locura"] = {
1213552,
1213897,
},
["Elixir del tejón mielero"] = {
1213559,
1213904,
},
["Elixir del señor de la magia"] = {
1213563,
1213914,
},
["Elixir de los Ladoférreo"] = {
1213565,
1213917,
},
["Elixir de prontitud"] = {
1213571,
1213922,
},
["Megabomba arcana"] = {
1213573,
1213924,
},
["El fumigador"] = {
1213576,
1213935,
},
["Bomba de obsidiana"] = {
1213578,
1213946,
},
["Generador BU3N 4-0ND4"] = {
1213586,
1213955,
},
["Disco reactivo a la fuerza mejorado"] = {
1213588,
1213963,
},
["Piedra de velocidad"] = {
1213593,
},
["Lágrima de la Soñadora"] = {
1213595,
},
["Magnetita de represalia"] = {
1213598,
},
["Cronómetro encantado"] = {
1213600,
},
["Broche con rubí incrustado"] = {
1213603,
},
["Pergamino: cólera del enjambre"] = {
1213607,
1214001,
},
["Repelente encantado"] = {
1213610,
1214004,
},
["Encantar pechera: Estadísticas de vida"] = {
1213616,
},
["Encantar guantes: Poder Sagrado"] = {
1213622,
},
["Encantar guantes: Poder Arcano"] = {
1213626,
},
["Tomo de rezo encantado"] = {
1213628,
1214058,
},
["Tótem encantado"] = {
1213633,
1214059,
},
["Champiñón encantado"] = {
1213635,
1214063,
},
["Barra de torio fundida con infusión de obsidiana"] = {
1213638,
},
["Piedra de pulir de obsidiana"] = {
1213643,
},
["Pólvora densa de obsidiana"] = {
1213646,
},
["Daño con hechizos +10"] = {
1213829,
},
["Escudo de daño +20"] = {
1213833,
},
["Filo de obsidiana"] = {
1214125,
1214143,
},
["Innovación desatada"] = {
1213967,
},
["Buscacorazones de obsidiana"] = {
1214137,
},
["Escopeta de obsidiana"] = {
1214145,
},
["Decadencia de antaño"] = {
1214155,
},
["Tratado sobre purificación"] = {
1214158,
},
["Veneno oculto II"] = {
1214169,
1214171,
},
["Madeja de seda qiraji"] = {
1214173,
},
["Forma de naga"] = {
1214281,
},
["Tigre espectral presto"] = {
1214283,
},
["Forma dracónida"] = {
1214284,
},
["Triturar mejorado/Mordedura feroz"] = {
1214285,
},
["Flagelo mejorado/Destrozar"] = {
1214286,
},
["Ídolo de Salud"] = {
1214289,
},
["Tótem de Vida"] = {
1214292,
},
["Cólera mejorada/Fuego lunar"] = {
1214295,
},
["Exorcismo mejorado/Golpe de cruzado"] = {
1214296,
},
["Tratado sobre santidad"] = {
1216010,
},
["Martillo del honrado mejorado/Escudo de rectitud"] = {
1214299,
},
["Golpe de tormenta mejorado/Arma Viento Furioso"] = {
1214300,
},
["Choque de Llamas mejorado/Explosión de arrabio"] = {
1214301,
},
["Descarga de relámpagos mejorada/Ráfaga de lava"] = {
1214302,
},
["Falda de escamas oníricas"] = {
1214303,
},
["Brazales de escamas oníricas"] = {
1214306,
},
["Mitones de escamas oníricas"] = {
1214307,
},
["Visor de escamas oníricas"] = {
1214309,
},
["Void-Touched Dummy [DNT]"] = {
1214883,
},
["Tocado por el Vacío"] = {
1214884,
1216319,
1216327,
1216340,
1216349,
1216350,
1216354,
1216355,
1216356,
1216357,
1216360,
1216361,
1216362,
1216363,
1216364,
1216365,
1216366,
1216367,
1216368,
1216369,
1216370,
1216371,
1216372,
1216373,
1216374,
1216375,
1216376,
1216377,
1216378,
1216379,
1216380,
1216381,
1216382,
1216383,
1216384,
1216385,
1216386,
1216387,
1216388,
1216389,
1216390,
1216844,
},
["Ataque extra."] = {
1214927,
},
["Tigre cubierto de sangre"] = {
1215378,
},
["Raptor cubierto de sangre"] = {
1215380,
},
["Piromancia de antaño"] = {
1215404,
},
["Combinar guantelete cubierto de pegote"] = {
1215615,
},
["Capturar esencia"] = {
1215969,
},
["Tratado sobre rectitud"] = {
1216005,
},
["Tratado sobre el exorcista"] = {
1216007,
},
["Tótem de trueno piroclástico"] = {
1216014,
},
["Tótem de los golpes estruendosos"] = {
1216016,
},
["Tótem de magma fluido"] = {
1216018,
},
["Ídolo de ira sideral"] = {
1216020,
},
["Ídolo de ferocidad felina"] = {
1216022,
},
["Ídolo de poder osuno"] = {
1216024,
},
["[DNT] Dummy Equip Aura"] = {
1216494,
},
["Moral inquebrantable"] = {
1216997,
},
["Jarabe de las arenas"] = {
1217084,
1218485,
},
["Tintura de herbasátiro"] = {
1217130,
},
["Invocar Tanque de batalla qiraji amarillo impecable"] = {
1217141,
},
["Invocar Tanque de batalla qiraji verde impecable"] = {
1217145,
},
["Invocar Tanque de batalla qiraji azul impecable"] = {
1217149,
},
["Invocar Tanque de batalla qiraji rojo impecable"] = {
1217153,
},
["Probar antorcha"] = {
1217157,
},
["Estandarte de guerra de los Fauces de Madera"] = {
1217160,
},
["Encantar brazales: poder de hechizos"] = {
1217189,
},
["Encantar brazales: agilidad"] = {
1217203,
1248497,
},
["Mira de obsidiana"] = {
1217206,
1217207,
},
["Piedra de trance"] = {
1217297,
},
["Oscuridad espeluznante"] = {
1219019,
},
["Pulverizar cadáver"] = {
1219043,
},
["Escudo astillado"] = {
1219083,
},
["Alma del abisal"] = {
1219799,
},
["Poder del Guardián"] = {
1219552,
1219553,
1219557,
1219558,
},
["Encantar mano izq.: intelecto excelente"] = {
1219577,
},
["Encantar mano izq.: espíritu superior"] = {
1219578,
},
["Encantar mano izq.: sabiduría"] = {
1219579,
},
["Encantar arma 2M: hechicería desbocada"] = {
1219580,
},
["Encantar capa: agilidad"] = {
1219587,
},
["Alma del táctico"] = {
1219740,
},
["Alma del veterano de guerra"] = {
1219742,
},
["Alma del augur de batalla"] = {
1219743,
},
["Alma del buscasangre"] = {
1219745,
},
["Alma del titán"] = {
1219747,
},
["Alma del destructor"] = {
1219748,
},
["Alma del lazomortal"] = {
1219749,
},
["Alma del sanguinista"] = {
1219751,
},
["Alma del bloqueador prístino"] = {
1219752,
1219861,
},
["Alma del salvaje"] = {
1219753,
},
["Alma de animosidad"] = {
1219754,
},
["Alma del deflector"] = {
1219755,
},
["Alma de revancha"] = {
1219756,
},
["Alma del incesante"] = {
1219757,
},
["Alma del portatruenos"] = {
1219758,
},
["Alma del centinela"] = {
1219760,
},
["Alma del zurdo"] = {
1219762,
},
["Alma del gladiador"] = {
1219763,
},
["Alma de la réplica"] = {
1219764,
},
["Alma del evasivo"] = {
1219766,
},
["Alma del toxicólogo"] = {
1219767,
},
["Alma del verdugo"] = {
1219768,
},
["Alma del oportunista"] = {
1219769,
},
["Alma del carnicero"] = {
1219770,
},
["Alma del fantasma"] = {
1219771,
},
["Alma del ladronzuelo"] = {
1219772,
},
["Alma del amante de la adrenalina"] = {
1219773,
},
["Alma del experto en puyazos"] = {
1219774,
},
["Alma del acechador"] = {
1219775,
},
["Alma del eficiente"] = {
1219776,
},
["Alma del malabarista de cuchillos"] = {
1219777,
},
["Alma del maestro de las sombras"] = {
1219778,
},
["Alma del equilibrista"] = {
1219779,
},
["Alma del camorrista fogueado"] = {
1219780,
},
["Alma del cinturón negro"] = {
1219781,
},
["Alma del esgrimista"] = {
1219782,
},
["Alma del espadachín"] = {
1219783,
},
["Alma del sanguinario"] = {
1219784,
},
["Alma del transfusionista"] = {
1219785,
},
["Alma del refinamiento"] = {
1219786,
1219825,
1219870,
1219903,
},
["Alma del exterminador"] = {
1219787,
},
["Alma del putrefaccionista"] = {
1219788,
},
["Alma del malévolo"] = {
1219789,
},
["Alma del sombramante"] = {
1219790,
},
["Alma del heraldo del caos"] = {
1219791,
},
["Alma del incendiario"] = {
1219792,
},
["Alma del pastor infernal"] = {
1219793,
},
["Alma del señor demoníaco"] = {
1219794,
},
["Alma del exorcista demoníaco"] = {
1219795,
},
["Alma del adolorido"] = {
1219796,
},
["Alma del ánima flamígera"] = {
1219797,
},
["Alma del devoracarnes"] = {
1219798,
},
["Alma del natovacío"] = {
1219800,
},
["Alma de la hoja umbría"] = {
1219801,
},
["Alma del ritualista"] = {
1219802,
},
["Alma del propagador de dolor"] = {
1219803,
},
["Alma del líder del engaño"] = {
1219804,
},
["Alma del buscapresas"] = {
1219805,
},
["Alma del tirador certero"] = {
1219806,
},
["Alma del asaltante agresivo"] = {
1219807,
},
["Alma del alternador"] = {
1219808,
},
["Alma del toxinólogo"] = {
1219809,
},
["Alma del cazarrecompensas"] = {
1219810,
},
["Alma del as del gatillo"] = {
1219811,
},
["Alma del protector de bestias"] = {
1219812,
},
["Alma del maestro de canes"] = {
1219813,
},
["Alma del domador alfa"] = {
1219815,
},
["Alma del montero"] = {
1219816,
},
["Alma del retaliador"] = {
1219818,
},
["Alma de ecos"] = {
1219819,
},
["Alma del azotador letal"] = {
1219820,
},
["Alma del cinético"] = {
1219821,
},
["Alma del estratega"] = {
1219822,
},
["Alma del golpeador mortal"] = {
1219823,
},
["Alma del sanador súbito"] = {
1219824,
},
["Alma del oficiante"] = {
1219826,
},
["Alma del fiel"] = {
1219827,
},
["Alma de serendipia"] = {
1219828,
},
["Alma del resonante"] = {
1219829,
},
["Alma del devoto"] = {
1219830,
},
["Alma del arzobispo"] = {
1219831,
},
["Alma del penitente"] = {
1219832,
},
["Alma del guardián del alma"] = {
1219833,
},
["Alma del errante crepuscular"] = {
1219834,
},
["Alma del rompementes"] = {
1219835,
},
["Alma del mortífero"] = {
1219836,
},
["Alma de la fuente espiritual"] = {
1219837,
},
["Alma del zelote"] = {
1219838,
},
["Alma del profanador implacable"] = {
1219839,
},
["Alma del desdeñoso"] = {
1219840,
},
["Alma del pesteador"] = {
1219841,
},
["Alma del reverberante"] = {
1219842,
},
["Alma del cronosanador"] = {
1219843,
},
["Alma del anhelo temporal"] = {
1219844,
},
["Alma del precognoscente"] = {
1219845,
},
["Alma del arcanista"] = {
1219846,
},
["Alma del cuidador eterno"] = {
1219847,
},
["Alma del conjurante"] = {
1219848,
},
["Alma del resguardador"] = {
1219849,
},
["Alma del abrazo invernal"] = {
1219850,
},
["Alma del criomante"] = {
1219851,
},
["Alma del evocador"] = {
1219852,
},
["Alma del elementalista"] = {
1219853,
},
["Alma del armero mágico"] = {
1219854,
},
["Alma del reavivador"] = {
1219855,
},
["Alma de la convergencia ardiente"] = {
1219856,
},
["Alma de la llamarada perpetua"] = {
1219857,
},
["Alma del pirómano"] = {
1219858,
},
["Alma del encendedor"] = {
1219859,
},
["Alma de la antorcha"] = {
1219860,
},
["Alma del guardián de luz"] = {
1219862,
},
["Alma del defensor radiante"] = {
1219863,
},
["Alma del portaescudos"] = {
1219864,
},
["Alma del bastión"] = {
1219865,
},
["Alma del expiador"] = {
1219866,
},
["Alma del acorazado"] = {
1219867,
},
["Alma del guardián"] = {
1219868,
},
["Alma del pacificador"] = {
1219869,
},
["Alma del ejemplar"] = {
1219871,
},
["Alma del inquisidor"] = {
1219872,
},
["Alma de soberanía"] = {
1219873,
},
["Alma del investido"] = {
1219874,
},
["Alma del vindicador"] = {
1219875,
},
["Alma del altruista"] = {
1219876,
},
["Alma del árbitro"] = {
1219877,
},
["Alma del portador de sellos"] = {
1219878,
},
["Alma del justicar"] = {
1219879,
},
["Alma del juez"] = {
1219880,
},
["Alma del ascendiente"] = {
1219881,
},
["Alma del desquite"] = {
1219882,
},
["Alma del excomulgador"] = {
1219883,
},
["Alma del iluminado"] = {
1219884,
},
["Alma del exilio"] = {
1219885,
},
["Alma del templario"] = {
1219886,
},
["Alma del viajero del viento"] = {
1219887,
},
["Alma del amo del escudo"] = {
1219888,
},
["Alma del protector totémico"] = {
1219889,
},
["Alma del aplacachoques"] = {
1219890,
},
["Alma del baluarte espiritual"] = {
1219891,
},
["Alma del empuñavorágine"] = {
1219892,
},
["Alma del zancalavas"] = {
1219893,
},
["Alma del alfa verdadero"] = {
1219894,
},
["Alma del guardián de tótems"] = {
1219895,
},
["Alma de los ancestros"] = {
1219896,
},
["Alma del tejespíritus"] = {
1219897,
},
["Alma del zancaaguas"] = {
1219898,
},
["Alma del velatormentas"] = {
1219899,
},
["Alma del vidente elemental"] = {
1219900,
},
["Alma del vitalista"] = {
1219901,
},
["Alma del sanador espiritual"] = {
1219902,
},
["Alma del jefe"] = {
1219904,
},
["Alma de carga furiosa"] = {
1219905,
},
["Alma del rompetormentas"] = {
1219906,
},
["Alma de la tempestad"] = {
1219907,
},
["Alma del destructor sísmico"] = {
1219908,
},
["Alma del clamallamas"] = {
1219909,
},
["Alma del volcán"] = {
1219910,
},
["Alma de la llama furibunda"] = {
1219911,
},
["Alma del maestro elemental"] = {
1219912,
},
["Alma del tribal"] = {
1219913,
},
["Alma del guía espiritual"] = {
1219914,
},
["Alma del ancestro"] = {
1219915,
},
["Alma de los elementos"] = {
1219916,
},
["Alma del sabio de lava"] = {
1219917,
},
["Alma del guardián ancestral"] = {
1219918,
},
["Alma del corrupto"] = {
1219919,
},
["Alma de pata suave"] = {
1219920,
},
["Alma del feroz"] = {
1219921,
},
["Alma del cambiaformas"] = {
1219922,
},
["Alma del territorial"] = {
1219923,
},
["Alma de la bestia"] = {
1219924,
},
["Alma del lacerador"] = {
1219925,
},
["Alma del furioso"] = {
1219926,
},
["Alma del destrozador"] = {
1219927,
},
["Alma del estimulador"] = {
1219928,
},
["Alma de la fuente de nutrición"] = {
1219929,
},
["Alma del sosiego"] = {
1219930,
},
["Alma del caminasueños"] = {
1219931,
},
["Alma del cuidador de arboleda"] = {
1219932,
},
["Alma del sabio emplumado"] = {
1219933,
},
["Alma del vidente benevolente"] = {
1219934,
},
["Alma del tejevidas"] = {
1219935,
},
["Alma del iluminador"] = {
1219936,
},
["Alma de instintos depredadores"] = {
1219937,
},
["Alma del destripador"] = {
1219938,
},
["Alma de la zarpa"] = {
1219939,
},
["Alma de la manada imponente"] = {
1219940,
},
["Alma del barbárico"] = {
1219941,
},
["Alma del frenético"] = {
1219942,
},
["Alma del desangrador"] = {
1219943,
},
["Alma del guardián de espinas"] = {
1219944,
},
["Alma del lunático"] = {
1219945,
},
["Alma del llamaestrellas"] = {
1219946,
},
["Alma de la noche"] = {
1219947,
},
["Alma de los protectores"] = {
1219948,
},
["Alma del colérico"] = {
1219949,
},
["Alma de gracia salvaje"] = {
1219950,
},
["Alma del ascendiente astral"] = {
1219951,
},
["Alma del llamacometas"] = {
1219952,
},
["Alma del bosque"] = {
1219953,
},
["Alma de pericia animal"] = {
1219954,
},
["Poder de ataque: feral (+423)"] = {
1220418,
},
["Agarre estigio"] = {
1220533,
},
["Forma de esqueleto"] = {
1220561,
},
["Forma humana"] = {
1220562,
},
["Forma de trol"] = {
1220563,
},
["Forma de gólem de huesos"] = {
1220564,
},
["Guerra"] = {
1220565,
},
["Conquista"] = {
1220566,
},
["Muerte"] = {
1220567,
},
["Hambruna"] = {
1220568,
},
["Encantar escudo: golpe crítico"] = {
1220623,
},
["Encantar brazales: poder con hechizos superior"] = {
1220624,
},
["Mareas Vivas mejoradas/Sanación en cadena mejorada/Escudo de tierra mejorado"] = {
1220642,
},
["Luz Sagrada mejorada/Choque sagrado mejorado/Escudo sagrado mejorado"] = {
1220645,
},
["Poder de ataque: feral (+469)"] = {
1220650,
},
["Poder de ataque: feral (+592)"] = {
1220651,
},
["Poderío profano"] = {
1220668,
1287768,
},
["Ídolo de Longevidad"] = {
1220702,
},
["Sigilo +8"] = {
1220707,
},
["Desplazado"] = {
1220708,
},
["Sensores de censura espeluznantes"] = {
1220980,
1221012,
},
["Soulfrost Seal [DNT]"] = {
1220987,
},
["Insignia Escarlata"] = {
1221309,
},
["Arbusto falso"] = {
1221337,
1228088,
},
["Llamarada encantada"] = {
1221404,
},
["Colocar equipo de colección sospechoso"] = {
1222018,
},
["Colocar compuesto neutralizador sospechoso"] = {
1222050,
},
["Aumento de daño con el tiempo"] = {
1222974,
1222994,
1222997,
},
["Inquisición Escarlata"] = {
1223341,
},
["Arma de dos manos consagrada"] = {
1223689,
},
["Caperuza de augur Escarlata"] = {
1224607,
},
["Manto de augur Escarlata"] = {
1224608,
},
["Vestimentas de augur Escarlata"] = {
1224609,
},
["Puños de augur Escarlata"] = {
1224610,
},
["Mitones de augur Escarlata"] = {
1224611,
},
["Correa de augur Escarlata"] = {
1224612,
},
["Leotardos de augur Escarlata"] = {
1224613,
},
["Suelas de augur Escarlata"] = {
1224614,
},
["Pañuelo de Infiltrado Escarlata"] = {
1224615,
},
["Hombreras de Infiltrado Escarlata"] = {
1224616,
},
["Jubón de Infiltrado Escarlata"] = {
1224617,
},
["Brazales de Infiltrado Escarlata"] = {
1224618,
},
["Guantes de Infiltrado Escarlata"] = {
1224619,
},
["Cinturón de Infiltrado Escarlata"] = {
1224620,
},
["Calzas de Infiltrado Escarlata"] = {
1224621,
},
["Zapatos de Infiltrado Escarlata"] = {
1224622,
},
["Almófar de montero Escarlata"] = {
1224623,
},
["Espaldares de montero Escarlata"] = {
1224624,
},
["Anillas de montero Escarlata"] = {
1224625,
},
["Guardamuñecas de montero Escarlata"] = {
1224626,
},
["Manoplas de montero Escarlata"] = {
1224627,
},
["Cinto de montero Escarlata"] = {
1224628,
},
["Musleras de montero Escarlata"] = {
1224629,
},
["Botas de montero Escarlata"] = {
1224630,
},
["Yelmo de soldado Escarlata"] = {
1224631,
},
["Bufas de soldado Escarlata"] = {
1224632,
},
["Peto de soldado Escarlata"] = {
1224633,
},
["Protectores de soldado Escarlata"] = {
1224635,
},
["Mandiletes de soldado Escarlata"] = {
1224636,
},
["Guardarrenes de soldado Escarlata"] = {
1224637,
},
["Quijotes de soldado Escarlata"] = {
1224638,
},
["Apisonadoras de soldado Escarlata"] = {
1224639,
},
["Núcleo elemental de aire"] = {
1225438,
},
["Condenación"] = {
1231694,
},
["Guía de campo"] = {
1262985,
1307243,
},
["Filete de merodeador"] = {
1225758,
},
["Filete de lomo"] = {
1225759,
},
["Omelette madrugador"] = {
1225760,
},
["Festín de motaletas"] = {
1225762,
1225906,
},
["Gran banquete de langostas"] = {
1225763,
1225907,
},
["Artilugio: Teletransporte"] = {
1225951,
1226210,
},
["[DNT] Heart of Doom Treasure Tracker"] = {
1225970,
},
["Artilugio: Nitropropulsores"] = {
1225982,
1226211,
},
["Artilugio: Desplazamiento magnético"] = {
1226001,
1226212,
},
["Caja de artilugios"] = {
1226206,
},
["Caja de artilugios: Teletransporte"] = {
1226207,
},
["Caja de artilugios: Nitropropulsores"] = {
1226208,
},
["Caja de artilugios: Desplazamiento magnético"] = {
1226209,
},
["Transportador semiseguro: Nuevo Avalon"] = {
1226213,
1226215,
},
["Quemadura ácida"] = {
1226310,
},
["Agitar vid corrupta"] = {
1226350,
},
["Catalejo de manzanas"] = {
1226396,
},
["Recoger manzana"] = {
1226402,
},
["Carcaj escarlata"] = {
1226689,
},
["Faltriquera de munición escarlata"] = {
1226690,
},
["Guardar en cajón"] = {
1226800,
},
["Una roca a cuestas"] = {
1226810,
},
["Combinar flores tocadas por energía vil"] = {
1227019,
},
["Visión de sombras demoníacas"] = {
1227022,
},
["Leer libro de cocina"] = {
1227080,
},
["Morral de cruzado"] = {
1227723,
},
["Bolsa tejida en alba carmesí"] = {
1227724,
},
["Voluntad de la montaña"] = {
1228025,
},
["Triangular"] = {
1228294,
},
["Arsenal: Colección tocada por los espíritus"] = {
1228332,
},
["Aerolito"] = {
1229305,
},
["Corcel Escarlata"] = {
1229308,
},
["Voluntad de la Crematoria"] = {
1229340,
},
["Leer manual de artilugios"] = {
1229402,
},
["Tienda de campamento"] = {
1307230,
},
["Estandarte de facción"] = {
1307239,
1307240,
},
["Silla de campamento"] = {
1307229,
},
["Vela de incienso"] = {
1307251,
},
["Cuenco de pescado"] = {
1307245,
},
["Equipo de primeros auxilios"] = {
1307244,
},
["Magnetita"] = {
1307254,
},
["Rueda de afilar"] = {
1307392,
},
["Pozo de maná"] = {
1307259,
},
["Imán prototipo"] = {
1230583,
},
["Laúd encantado"] = {
1307234,
},
["Robot de componentes"] = {
1307266,
},
["Reconstruir la hoja"] = {
1230671,
},
["Corazón de Luz"] = {
1230942,
},
["Experimento abandonado"] = {
1231874,
},
["Didyeridú de sir Dornel"] = {
1230944,
},
["Infusión de almas"] = {
1232103,
},
["Confalón de Stiltz"] = {
1230980,
},
["Teletranspórtate a alguna parte"] = {
1231024,
},
["Prototipo de nitropropulsores"] = {
1231091,
},
["Silbato de aves"] = {
1231123,
},
["Encantar arma: gran cruzado"] = {
1231128,
},
["Encantar arma 2M: gran arcanista"] = {
1231139,
},
["Encantar arma: gran hechicero"] = {
1231164,
},
["Baluarte escarlata"] = {
1231254,
},
["Podredumbre"] = {
1231258,
},
["¡En guardia!"] = {
1231267,
},
["Avatar de la montaña"] = {
1231289,
},
["Prender fuego"] = {
1320925,
},
["Dedicación feral"] = {
1231382,
1235681,
},
["Aluvión de puñoluz"] = {
1231402,
},
["Golpe"] = {
1231417,
},
["Cruzada carmesí"] = {
1235320,
},
["Caída de la reina"] = {
1232181,
},
["Fuego misericordioso"] = {
1235351,
},
["Poderío de Vis'era"] = {
1231502,
},
["Sed de Vis'era"] = {
1231507,
},
["Poderío sagrado"] = {
1231548,
1231551,
},
["Add Holy Dam - Weap 02"] = {
1231550,
},
["Vapuleo demoníaco"] = {
1231553,
1231554,
},
["Poción de sanación sublime descolorida"] = {
1231578,
1231583,
},
["Arma de asta de la bestia"] = {
1231586,
},
["Calentar la hoja"] = {
1231588,
},
["Enfriar la hoja"] = {
1231589,
},
["Hilo del destino"] = {
1231604,
1232946,
},
["¡¡¡EXPERIMENTO-K48UM!!!"] = {
1231605,
},
["Golpe soporífero"] = {
1231612,
},
["La caída de Tyr"] = {
1231620,
},
["Restos del rojo"] = {
1231624,
},
["Espejismo, Vara de ilusión"] = {
1231628,
},
["Enigma"] = {
1231656,
},
["Aguja de sacrificio"] = {
1231681,
},
["Lealtad"] = {
1231698,
},
["Yunque"] = {
1263041,
1307175,
},
["Bastión Escarlata"] = {
1231904,
},
["Mano de la justicia renacida"] = {
1232044,
1232047,
},
["Canalizar sabiduría"] = {
1232054,
1232077,
1232079,
1232176,
},
["Doblón de la suerte"] = {
1232057,
},
["+3% de velocidad de movimiento"] = {
1232066,
},
["Poder de ataque: feral (+756)"] = {
1232150,
},
["Fórmula: encantar arma 2M: gran inquisidor"] = {
1232172,
},
["Hilos del destino"] = {
1232193,
},
["Caladroca"] = {
1232312,
},
["Caladbolg"] = {
1232322,
},
["Agregar página"] = {
1232349,
1232351,
1232352,
1232353,
1232355,
1232356,
},
["Reparar cáliz"] = {
1232438,
},
["Bastón del claro"] = {
1232896,
},
["Probar plaga"] = {
1232989,
1232990,
},
["Activador"] = {
1232996,
},
["Pericia aumentada 2/Golpe de taumaturgo 2"] = {
1234040,
1234805,
},
["Leogan"] = {
1234299,
},
["Aplastatoria escarlata"] = {
1234326,
},
["Mira de precisión para aves de corral"] = {
1235011,
1237064,
},
["Piedra de hogar del Alba"] = {
1235126,
},
["Combo PROC test"] = {
1235493,
},
["Experiment-800M"] = {
1236813,
},
["Canalizando"] = {
1287557,
},
["Guardar mena"] = {
1241821,
},
["Salva de descarga de las sombras"] = {
1314274,
},
["Cavar"] = {
1243356,
1292560,
},
["Invocar a Vek'zol"] = {
1243960,
},
["Aguardiente destilada"] = {
1244421,
},
["Poción de sanación sublime"] = {
1244436,
},
["Absorción de línea ley"] = {
1244625,
},
["Poción de sanación descolorida inferior"] = {
1244864,
},
["Poción de sanación descolorida"] = {
1244865,
},
["Poción de sanación descolorida superior"] = {
1244866,
},
["Poción de sanación descolorida excelente"] = {
1244867,
},
["Descarga de escarcha"] = {
1293790,
1298416,
},
["Elixir arcano menor"] = {
1245244,
},
["Habilidad en minería"] = {
1245608,
},
["Habilidad en herboristería"] = {
1245609,
},
["Habilidad en desuello"] = {
1245610,
},
["Cataplasma de tierra y hierbas"] = {
1246026,
},
["Cazar kóbolds"] = {
1246031,
},
["Leer etiqueta"] = {
1247168,
},
["Cajón de reservas"] = {
1247426,
1247427,
1247428,
1247429,
1247430,
1247431,
1247432,
1247433,
1247434,
1247435,
1247436,
1247437,
1247438,
1247439,
1247440,
1247441,
1247442,
1247443,
1247446,
1247447,
1247448,
1247449,
1247450,
1247451,
1247452,
1247453,
1247454,
1247455,
1247456,
1247457,
},
["Abrir carta"] = {
1247526,
1269670,
1269671,
1269673,
1269675,
},
["Descarga de las sombras"] = {
1292155,
1292158,
1293407,
1305398,
1312438,
},
["Comida nutritiva"] = {
1248377,
1248378,
1248379,
1248380,
1248381,
1248382,
1248383,
1248384,
1248386,
1248387,
1248388,
1248389,
1248390,
1248391,
1248392,
1248393,
1248394,
1248395,
1248396,
1248397,
1248398,
1248399,
1248400,
1248401,
1248687,
1249500,
1249501,
1249502,
1249503,
1249504,
1249505,
1249506,
1249507,
1249508,
1249509,
1249510,
1249511,
1249512,
1249513,
1249514,
1249515,
1249516,
1249522,
1255415,
1294006,
1302066,
1319311,
},
["Encantar brazales: intelecto menor"] = {
1248458,
},
["Encantar brazales: poder de sanación menor"] = {
1248459,
},
["Encantar brazales: agilidad inferior"] = {
1248460,
},
["Varita abisal retorcida"] = {
1248461,
},
["Encantar brazales: poder de sanación inferior"] = {
1248498,
},
["Encantar brazales: agilidad superior"] = {
1248500,
},
["Varita eterna inferior"] = {
1248505,
},
["Varita de rama onírica"] = {
1248509,
},
["Enchant 2H Weapon - Lesser Agility"] = {
1248510,
},
["Enchant 2H Weapon - Lesser Strength"] = {
1248511,
},
["Varita eterna superior"] = {
1248515,
},
["Encantar guantes: desuello avanzado"] = {
1248528,
},
["Encantar brazales: agilidad excelente"] = {
1248599,
},
["Enchant 2H Weapon - Mighty Spell Power"] = {
1248607,
},
["Enchant 2H Weapon - Mighty Healing Power"] = {
1248636,
},
["Encantar guantes: fuerza excelente"] = {
1248640,
},
["Encantar guantes: poder natural"] = {
1248645,
},
["Varita brillante"] = {
1248650,
},
["Encantar brazales: intelecto excelente"] = {
1248661,
},
["Encantar brazales: desvío superior"] = {
1248665,
},
["Enchant 2H Weapon - Strength"] = {
1248668,
},
["Destruir sellos"] = {
1248682,
},
["Bastón resplandeciente"] = {
1248703,
},
["Bastón de almas"] = {
1248739,
},
["Orbe de perspicacia mística"] = {
1248745,
},
["Orbe de almas"] = {
1248748,
},
["Champiñón místico"] = {
1248752,
},
["Doctrina de la Mano de Plata"] = {
1248754,
},
["Ícono de madera a la deriva tallada"] = {
1248755,
},
["Encantar arma: Perspicacia"] = {
1248757,
},
["Encantar arma: Recuperación"] = {
1248760,
},
["Encantar arma: Revelación"] = {
1248805,
},
["Garfas de la furia"] = {
1248974,
},
["Reducción de costo de sello"] = {
1249005,
},
["Tratado de invocación"] = {
1249006,
},
["Tótem de protección ancestral"] = {
1249011,
1249015,
},
["Encantar collar: fuerza"] = {
1249019,
},
["Encantar collar: poder con hechizos"] = {
1249057,
},
["Encantar collar: poder de sanación"] = {
1249058,
},
["Encantar collar: agilidad"] = {
1249059,
},
["Encantar collar: desvío"] = {
1249060,
},
["Bastón radiante"] = {
1249061,
},
["Bastón onírico"] = {
1249064,
},
["Conductos de veraplata"] = {
1249069,
},
["Tarro de esencia retorcida"] = {
1249070,
},
["Encantar pechera: Absorción"] = {
1249071,
},
["Corazón de la montaña congelado"] = {
1249107,
},
["Poder ctónico"] = {
1249110,
},
["Corazón de la montaña fundido"] = {
1249112,
},
["Furia de arrabio"] = {
1249113,
},
["Corazón de la montaña dormido"] = {
1249114,
},
["Poder eterno"] = {
1249118,
},
["Ídolo del sueño"] = {
1249128,
},
["Bebida nutritiva"] = {
1249906,
1249914,
1249915,
1249916,
1249917,
1249918,
1249919,
1249920,
1249921,
1249922,
1249923,
1249924,
1249925,
},
["Té de paz"] = {
1249957,
},
["Té real"] = {
1249958,
},
["Té de raíz"] = {
1249959,
},
["Té de triaje"] = {
1249960,
},
["Té soleado"] = {
1249961,
},
["Té de sabio"] = {
1249962,
},
["Batido venenoso"] = {
1249963,
},
["Batido baboso"] = {
1249964,
},
["Bartrrldro mrrggl"] = {
1249965,
},
["Batido calcificado"] = {
1249966,
},
["Batido picante"] = {
1249967,
},
["Batido maligno"] = {
1249968,
},
["Invocar retoño de azotador"] = {
1250013,
1250014,
1250015,
1250016,
},
["Minihamburguesas de venado sabrosas"] = {
1250142,
},
["Pamplona de sabor intenso"] = {
1250143,
},
["Estofado de murciélago"] = {
1250144,
},
["Estofado de tortuga sabroso"] = {
1250145,
},
["Filete a la pimienta"] = {
1250146,
},
["Bruscitti de oso"] = {
1250147,
},
["Filete de venado al vapor"] = {
1250148,
},
["Filete de golpepresto"] = {
1250149,
},
["Costillas de raptor enfurecido"] = {
1250150,
},
["Morcillo de oso"] = {
1250151,
},
["Raptor prehistórico desmenuzado"] = {
1250152,
},
["Rinderroulade de raptor"] = {
1250153,
},
["Rebanada de raptor doblemente sazonado"] = {
1250154,
},
["Huevos revueltos gigantes"] = {
1250155,
},
["Bocados de raptor sabrosos"] = {
1250156,
},
["Omelette de desayuno"] = {
1250157,
},
["Linguini de almejas"] = {
1250158,
},
["Jarabe de revelación"] = {
1250775,
1250887,
},
["Poción de instintos depredadores"] = {
1250776,
1250889,
},
["Elixir de astucia"] = {
1250777,
1250918,
},
["Elixir de la falange"] = {
1250778,
1250920,
},
["Elixir de clérigo menor"] = {
1250779,
1250922,
},
["Elixir de clérigo inferior"] = {
1250780,
1250924,
},
["Elixir de clérigo"] = {
1250781,
1250925,
},
["Elixir de clérigo superior"] = {
1250782,
1250926,
},
["Elixir de entereza"] = {
1250783,
1250928,
},
["Elixir de entereza superior"] = {
1250784,
1250931,
},
["Elixir de regeneración endiablada"] = {
1250785,
1250932,
},
["Elixir del búho"] = {
1250786,
1250940,
},
["Elixir de sangre de mago menor"] = {
1250788,
1250942,
},
["Elixir de sangre de mago inferior"] = {
1250789,
1250944,
},
["Elixir de sangre de mago superior"] = {
1250790,
1250948,
},
["Elixir de poder de la naturaleza"] = {
1250792,
1250972,
},
["Elixir de espíritu menor"] = {
1250793,
1250974,
},
["Elixir de espíritu inferior"] = {
1250794,
1250976,
},
["Elixir de espíritu"] = {
1250795,
1250978,
},
["Elixir de espíritu superior"] = {
1250796,
1250979,
},
["Elixir de la ballena"] = {
1250797,
1250981,
},
["Elixir de fuerza"] = {
1250798,
1250984,
},
["Elixir de ferocidad"] = {
1250799,
1250985,
},
["Elixir del oso pardo"] = {
1250800,
1250986,
},
["Elixir de intelecto inferior"] = {
1250801,
1250988,
},
["Elixir de intelecto"] = {
1250802,
1250989,
},
["Paquete inestable"] = {
1251286,
},
["En tierra"] = {
1251692,
},
["Poción de hechicería explosiva menor"] = {
1251729,
1251919,
},
["Poción de hechicería explosiva inferior"] = {
1251730,
1251922,
},
["Poción de hechicería explosiva"] = {
1251731,
1251923,
},
["Poción de hechicería explosiva superior"] = {
1251732,
1251924,
},
["Poción de hechicería explosiva excelente"] = {
1251733,
1251931,
},
["Poción de hechicería explosiva sublime"] = {
1251734,
1251932,
},
["Poción frenética menor"] = {
1251735,
1251933,
},
["Poción frenética inferior"] = {
1251736,
1251935,
},
["Poción frenética"] = {
1251737,
1251936,
},
["Poción frenética superior"] = {
1251738,
1251937,
},
["Poción frenética excelente"] = {
1251739,
1251938,
},
["Poción frenética sublime"] = {
1251740,
1251940,
},
["Poción de ensalmador menor"] = {
1251741,
1251942,
},
["Poción de ensalmador inferior"] = {
1251742,
1251944,
},
["Poción de ensalmador"] = {
1251743,
1251945,
},
["Poción de ensalmador excelente"] = {
1251745,
1251947,
},
["Poción de ensalmador sublime"] = {
1251747,
1251948,
},
["Poción de sangre venenosa"] = {
1251748,
},
["Poción de esmog cáustico"] = {
1251749,
1252525,
},
["Poción de esmog desorientador"] = {
1251750,
1252544,
},
["Poción de fuego de dragón"] = {
1251751,
1252554,
},
["Poción de purificación elemental"] = {
1251752,
1252558,
},
["Poción de matanza de bestias"] = {
1251753,
1252559,
},
["Sangre venenosa"] = {
1251986,
},
["Botas de cobre enjoyadas"] = {
1252229,
},
["Botas de cobre extraño"] = {
1252230,
},
["Botas de cobre radiantes"] = {
1252231,
},
["Botas de plata esterlina"] = {
1252232,
},
["Leotardos de plata esterlina"] = {
1252233,
},
["Guantelete de plata esterlina"] = {
1252234,
},
["Sobrehombros de plata esterlina"] = {
1252235,
},
["Coraza de plata esterlina"] = {
1252236,
},
["Camisa de anillas de veterano"] = {
1252237,
},
["Camisa de anillas de guardia"] = {
1252238,
},
["Camisa de anillas de protector"] = {
1252239,
},
["Camisa de anillas de acólito"] = {
1252240,
},
["Camisa de anillas de cruzado"] = {
1252241,
},
["Leotardos de anillas de veterano"] = {
1252242,
},
["Leotardos de anillas de guardia"] = {
1252243,
},
["Leotardos de anillas de protector"] = {
1252244,
},
["Leotardos de anillas de acólito"] = {
1252245,
},
["Leotardos de anillas de cruzado"] = {
1252246,
},
["Yelmo de anillas de veterano"] = {
1252247,
},
["Yelmo de anillas de guardia"] = {
1252248,
},
["Yelmo de anillas de protector"] = {
1252249,
},
["Yelmo de anillas de acólito"] = {
1252250,
},
["Yelmo de anillas de cruzado"] = {
1252251,
},
["Botas de veterano"] = {
1252252,
},
["Botas de guardia"] = {
1252253,
},
["Botas de protector"] = {
1252254,
},
["Botas de acólito"] = {
1252255,
},
["Botas de cruzado"] = {
1252256,
},
["Guantes de veterano"] = {
1252257,
},
["Guantes de guardia"] = {
1252258,
},
["Guantes de protector"] = {
1252259,
},
["Guantes de acólito"] = {
1252260,
},
["Guantes de cruzado"] = {
1252261,
},
["Cinturón de anillas de veterano"] = {
1252262,
},
["Cinturón de anillas de guardia"] = {
1252263,
},
["Cinturón de anillas de protector"] = {
1252264,
},
["Cinturón de anillas de acólito"] = {
1252265,
},
["Cinturón de anillas de cruzado"] = {
1252266,
},
["Camisa de anillas bañada en plata de veterano"] = {
1252267,
},
["Camisa de anillas bañada en plata de guardia"] = {
1252268,
},
["Camisa de anillas bañada en plata de protector"] = {
1252269,
},
["Camisa de anillas bañada en plata de acólito"] = {
1252270,
},
["Camisa de anillas bañada en plata de cruzado"] = {
1252271,
},
["Leotardos de anillas bañados en plata de veterano"] = {
1252272,
},
["Leotardos de anillas bañados en plata de guardia"] = {
1252273,
},
["Leotardos de anillas bañados en plata de protector"] = {
1252274,
},
["Leotardos de anillas bañados en plata de acólito"] = {
1252275,
},
["Leotardos de anillas bañados en plata de cruzado"] = {
1252276,
},
["Yelmo de anillas bañado en plata de veterano"] = {
1252277,
},
["Yelmo de anillas bañado en plata de guardia"] = {
1252278,
},
["Yelmo de anillas bañado en plata de protector"] = {
1252279,
},
["Yelmo de anillas bañado en plata de acólito"] = {
1252280,
},
["Yelmo de anillas bañado en plata de cruzado"] = {
1252281,
},
["Loriga de oro duro"] = {
1252282,
},
["Botas de oro duro"] = {
1252283,
},
["Brazales de oro duro"] = {
1252284,
},
["Leotardos de oro duro"] = {
1252285,
},
["Almófar de oro duro"] = {
1252286,
},
["Guantelete de oro duro"] = {
1252287,
},
["Espaldares de oro duro"] = {
1252288,
},
["Coraza de mitril brillante"] = {
1252289,
},
["Espaldares de mitril brillante"] = {
1252290,
},
["Botas de mitril brillante"] = {
1252291,
},
["Yelmo de mitril brillante"] = {
1252292,
},
["Pantalones de mitril brillante"] = {
1252293,
},
["Guantelete de mitril brillante"] = {
1252294,
},
["Botas de oficial"] = {
1252295,
},
["Botas de centinela"] = {
1252296,
},
["Botas de depositario"] = {
1252297,
},
["Botas de prefecto"] = {
1252298,
},
["Botas de justicar"] = {
1252299,
},
["Guantes de oficial"] = {
1252300,
},
["Guantes de centinela"] = {
1252301,
},
["Guantes de depositario"] = {
1252302,
},
["Guantes de prefecto"] = {
1252303,
},
["Guantes de justicar"] = {
1252304,
},
["Cinturón de oficial"] = {
1252305,
},
["Cinturón de centinela"] = {
1252306,
},
["Cinturón de depositario"] = {
1252307,
},
["Cinturón de prefecto"] = {
1252308,
},
["Cinturón de justicar"] = {
1252309,
},
["Escarpes de oficial"] = {
1252310,
},
["Escarpes de centinela"] = {
1252311,
},
["Escarpes de depositario"] = {
1252312,
},
["Escarpes de prefecto"] = {
1252313,
},
["Escarpes de justicar"] = {
1252314,
},
["Guantelete de oficial"] = {
1252315,
},
["Guantelete de centinela"] = {
1252316,
},
["Guantelete de depositario"] = {
1252317,
},
["Guantelete de prefecto"] = {
1252318,
},
["Guantelete de justicar"] = {
1252319,
},
["Guardarrenes de oficial"] = {
1252320,
},
["Guardarrenes de centinela"] = {
1252321,
},
["Guardarrenes de depositario"] = {
1252322,
},
["Guardarrenes de prefecto"] = {
1252323,
},
["Guardarrenes de justicar"] = {
1252324,
},
["Espaldares de oficial"] = {
1252325,
},
["Espaldares de centinela"] = {
1252326,
},
["Espaldares de depositario"] = {
1252327,
},
["Espaldares de prefecto"] = {
1252328,
},
["Espaldares de justicar"] = {
1252329,
},
["Guardamuñecas de oficial"] = {
1252330,
},
["Guardamuñecas de centinela"] = {
1252331,
},
["Guardamuñecas de depositario"] = {
1252332,
},
["Guardamuñecas de prefecto"] = {
1252333,
},
["Guardamuñecas de justicar"] = {
1252334,
},
["Espaldares de placas bendecidas"] = {
1252335,
},
["Botas de placas bendecidas"] = {
1252336,
},
["Guanteletes de placas bendecidas"] = {
1252337,
},
["Guanteletes de placas imperiales"] = {
1252338,
},
["Brazales de placas bendecidas"] = {
1252339,
},
["Leotardos de placas bendecidas"] = {
1252340,
},
["Cinturón de placas bendecidas"] = {
1252341,
},
["Yelmo de placas bendecidas"] = {
1252342,
},
["Peto de placas bendecidas"] = {
1252343,
},
["Coraza de torio enriquecido"] = {
1252344,
},
["Leotardos de torio enriquecido"] = {
1252345,
},
["Yelmo de torio enriquecido"] = {
1252346,
},
["Quijotes de campeón"] = {
1252347,
},
["Yelmo inquebrantable"] = {
1252348,
},
["Quijotes de mártir"] = {
1252349,
},
["Coraza de la salvación"] = {
1252350,
},
["Nudillos de latón"] = {
1252351,
},
["Bote de bronce"] = {
1252352,
},
["Puños de hierro"] = {
1252353,
},
["Lanza de acero"] = {
1252354,
},
["Estrella de la mañana de hierro"] = {
1252355,
},
["Espada corta de mitril"] = {
1252356,
},
["Martillo de guerra de mitril"] = {
1252357,
},
["Garras de mitril"] = {
1252358,
},
["Mandoble de mitril"] = {
1252359,
},
["Estilete de mitril"] = {
1252360,
},
["Hacha de batalla de mitril cargado"] = {
1252361,
},
["Gran maza de torio"] = {
1252362,
},
["Cestus de torio"] = {
1252363,
},
["Arma de asta de torio"] = {
1252364,
},
["Puntilla osada"] = {
1252365,
},
["Tallatormentas"] = {
1252366,
},
["Bagh nakh"] = {
1252367,
},
["Guja de legionita"] = {
1252368,
},
["Delicia de descarrioaleta sabrosa"] = {
1252566,
1252576,
},
["Colocar cebo para Rascador Craneal"] = {
1253108,
},
["+16 de armadura y +4 de poder de ataque"] = {
1254740,
},
["+16 de armadura y +2 de poder con hechizos"] = {
1254742,
},
["+24 de armadura y +3 de aguante"] = {
1254747,
},
["Refuerzo para armadura pesado contundente"] = {
1254748,
1255095,
},
["Refuerzo para armadura pesado místico"] = {
1254750,
1255096,
},
["+32 de armadura y +4 de aguante"] = {
1254766,
},
["Refuerzo para armadura grueso místico"] = {
1254767,
1255074,
},
["Refuerzo para armadura grueso contundente"] = {
1254768,
1255073,
},
["Refuerzo para armadura basto místico"] = {
1254770,
1254966,
},
["+40 de armadura y +5 de aguante"] = {
1254771,
},
["Refuerzo para armadura basto contundente"] = {
1254772,
1254965,
},
["Leotardos de escórpido prístinos"] = {
1254967,
},
["Yelmo de dragontina negra"] = {
1254968,
},
["Yelmo de dragontina azul"] = {
1254969,
},
["Leotardos de dragontina roja"] = {
1254970,
},
["Botas de escórpido cargadas"] = {
1254971,
},
["Escarpes de escórpido flexible"] = {
1254972,
},
["Leotardos de escórpido cargados"] = {
1254973,
},
["Jubón de escórpido flexible"] = {
1254974,
},
["Jubón de escórpido cargado"] = {
1254975,
},
["Yelmo de escórpido flexible"] = {
1254976,
},
["Guanteletes de escórpido cargados"] = {
1254977,
},
["Cinturón de escórpido flexible"] = {
1254978,
},
["Botas de escórpido pesadas"] = {
1254979,
},
["Brazales de escórpido cargados"] = {
1254980,
},
["Sobrehombros de escórpido flexibles"] = {
1254981,
},
["Cinturón de malla de ensalmador"] = {
1254982,
},
["Cinturón de malla de hostigador"] = {
1254983,
},
["Cinturón de malla de clamacielos"] = {
1254984,
},
["Cinturón de malla de acechador"] = {
1254985,
},
["Guanteletes de malla de ensalmador"] = {
1254986,
},
["Guanteletes de malla de hostigador"] = {
1254987,
},
["Guanteletes de malla de clamacielos"] = {
1254988,
},
["Guanteletes de malla de acechador"] = {
1254989,
},
["Sobrehombros de escórpido cargados"] = {
1254990,
},
["Brazales de escórpido flexibles"] = {
1254991,
},
["Yelmo de escórpido cargado"] = {
1254992,
},
["Leotardos de escórpido flexibles"] = {
1254993,
},
["Escarpes de malla de ensalmador"] = {
1254994,
},
["Escarpes de malla de hostigador"] = {
1254995,
},
["Escarpes de malla de clamacielos"] = {
1254996,
},
["Escarpes de malla de acechador"] = {
1254997,
},
["Cinturón de escórpido cargado"] = {
1254998,
},
["Botas de escórpido flexibles"] = {
1254999,
},
["Brazales de malla de ensalmador"] = {
1255000,
},
["Brazales de malla de hostigador"] = {
1255001,
},
["Brazales de malla de clamacielos"] = {
1255002,
},
["Brazales de malla de acechador"] = {
1255003,
},
["Sobrehombros de malla de ensalmador"] = {
1255004,
},
["Sobrehombros de malla de hostigador"] = {
1255005,
},
["Sobrehombros de malla de clamacielos"] = {
1255006,
},
["Sobrehombros de malla de acechador"] = {
1255007,
},
["Botas de malla de ensalmador"] = {
1255008,
},
["Botas de malla de hostigador"] = {
1255009,
},
["Botas de malla de clamacielos"] = {
1255010,
},
["Botas de malla de acechador"] = {
1255011,
},
["Leotardos plumahierro"] = {
1255012,
},
["Yelmo de oso de guerra"] = {
1255013,
},
["Túnica fauces de madera"] = {
1255014,
},
["Armadura del alba"] = {
1255015,
},
["Corona viva"] = {
1255016,
},
["Sombrero de gamuza azul"] = {
1255017,
},
["Pantalones de cuero labrado"] = {
1255018,
},
["Brazales de gamuza azul"] = {
1255019,
},
["Cubrehombros de cuero labrado"] = {
1255020,
},
["Cinturón de gamuza azul"] = {
1255021,
},
["Brazales de cuero labrado"] = {
1255022,
},
["Sobrehombros de cuero maligno"] = {
1255023,
},
["Armadura de gamuza azul"] = {
1255024,
},
["Corona de cuero labrado"] = {
1255025,
},
["Sobrehombros de gamuza azul"] = {
1255026,
},
["Guanteletes de cuero labrado"] = {
1255027,
},
["Botas de cuero maligno"] = {
1255028,
},
["Pantalones de gamuza azul"] = {
1255029,
},
["Armadura de cuero labrado"] = {
1255030,
},
["Guardarrenes de cuero de ensalmador"] = {
1255031,
},
["Guardarrenes de cuero de clamacielos"] = {
1255032,
},
["Guardarrenes de cuero de celador"] = {
1255033,
},
["Guardarrenes de cuero de vagador"] = {
1255034,
},
["Guardarrenes de cuero de merodeador"] = {
1255035,
},
["Guanteletes de cuero de ensalmador"] = {
1255036,
},
["Guanteletes de cuero de clamacielos"] = {
1255037,
},
["Guanteletes de cuero de celador"] = {
1255038,
},
["Guanteletes de cuero de vagador"] = {
1255039,
},
["Guanteletes de cuero de merodeador"] = {
1255040,
},
["Guantes de gamuza azul"] = {
1255041,
},
["Botas de cuero labrado"] = {
1255042,
},
["Botas de cuero de ensalmador"] = {
1255043,
},
["Botas de cuero de clamacielos"] = {
1255044,
},
["Botas de cuero de celador"] = {
1255045,
},
["Botas de cuero de vagador"] = {
1255046,
},
["Botas de cuero de merodeador"] = {
1255047,
},
["Zapatos de gamuza azul"] = {
1255048,
},
["Cinturón de cuero labrado"] = {
1255049,
},
["Brazales de cuero de ensalmador"] = {
1255050,
},
["Brazales de cuero de clamacielos"] = {
1255051,
},
["Brazales de cuero de celador"] = {
1255052,
},
["Brazales de cuero de vagador"] = {
1255053,
},
["Brazales de cuero de merodeador"] = {
1255054,
},
["Sobrehombros de cuero de ensalmador"] = {
1255055,
},
["Sobrehombros de cuero de clamacielos"] = {
1255056,
},
["Sobrehombros de cuero de celador"] = {
1255057,
},
["Sobrehombros de cuero de vagador"] = {
1255058,
},
["Sobrehombros de cuero de merodeador"] = {
1255059,
},
["Zapatos de cuero de ensalmador"] = {
1255060,
},
["Zapatos de cuero de clamacielos"] = {
1255061,
},
["Zapatos de cuero de celador"] = {
1255062,
},
["Zapatos de cuero de vagador"] = {
1255063,
},
["Zapatos de cuero de merodeador"] = {
1255064,
},
["Guantes de cuero de ensalmador"] = {
1255065,
},
["Guantes de cuero de clamacielos"] = {
1255066,
},
["Guantes de cuero de hostigador"] = {
1255067,
},
["Guantes de cuero de celador"] = {
1255068,
},
["Guantes de cuero de acechador"] = {
1255069,
},
["Guantes de cuero de vagador"] = {
1255070,
},
["Guantes de cuero de merodeador"] = {
1255071,
},
["Cinturón de cuero de ensalmador"] = {
1255075,
},
["Cinturón de cuero de clamacielos"] = {
1255076,
},
["Cinturón de cuero de hostigador"] = {
1255077,
},
["Cinturón de cuero de celador"] = {
1255078,
},
["Cinturón de cuero de acechador"] = {
1255079,
},
["Cinturón de cuero de vagador"] = {
1255080,
},
["Cinturón de cuero de merodeador"] = {
1255081,
},
["Leotardos de cuero de sabiduría"] = {
1255082,
},
["Falda de cuero de jinete de la tormenta"] = {
1255083,
},
["Leotardos de cuero totémicos"] = {
1255084,
},
["Falda de cuero de defensor"] = {
1255085,
},
["Musleras de cuero de trampero"] = {
1255086,
},
["Musleras de cuero de camorrista"] = {
1255087,
},
["Yelmo de cuero de sabiduría"] = {
1255088,
},
["Yelmo de cuero de jinete de la tormenta"] = {
1255089,
},
["Yelmo de cuero totémico"] = {
1255090,
},
["Yelmo de cuero de defensor"] = {
1255091,
},
["Yelmo de cuero de trampero"] = {
1255092,
},
["Yelmo de cuero de camorrista"] = {
1255093,
},
["Túnica de cuero de sabiduría"] = {
1255097,
},
["Túnica de cuero de jinete de la tormenta"] = {
1255098,
},
["Túnica de cuero totémica"] = {
1255099,
},
["Túnica de cuero de defensor"] = {
1255100,
},
["Túnica de cuero de trampero"] = {
1255101,
},
["Túnica de cuero de camorrista"] = {
1255102,
},
["Botas de cuero de montañero"] = {
1255103,
},
["Caperuza de cuero de sabiduría"] = {
1255104,
},
["Caperuza de cuero de jinete de la tormenta"] = {
1255105,
},
["Caperuza de cuero totémica"] = {
1255106,
},
["Caperuza de cuero de defensor"] = {
1255107,
},
["Caperuza de cuero de trampero"] = {
1255108,
},
["Caperuza de cuero de camorrista"] = {
1255109,
},
["Pantalones de cuero de sabiduría"] = {
1255110,
},
["Pantalones de cuero de jinete de la tormenta"] = {
1255111,
},
["Pantalones de cuero totémicos"] = {
1255112,
},
["Pantalones de cuero de defensor"] = {
1255113,
},
["Pantalones de cuero de trampero"] = {
1255114,
},
["Pantalones de cuero de camorrista"] = {
1255115,
},
["Botas de cuero de sabiduría"] = {
1255116,
},
["Botas de cuero de jinete de la tormenta"] = {
1255117,
},
["Botas de cuero totémicas"] = {
1255118,
},
["Botas de cuero de defensor"] = {
1255119,
},
["Botas de cuero de trampero"] = {
1255120,
},
["Botas de cuero de camorrista"] = {
1255121,
},
["Refuerzo para armadura medio contundente"] = {
1255123,
},
["Refuerzo para armadura medio místico"] = {
1255124,
},
["Guantes de cuero de sabiduría"] = {
1255125,
},
["Guantes de cuero de jinete de la tormenta"] = {
1255126,
},
["Guantes de cuero totémicos"] = {
1255127,
},
["Guantes de cuero de defensor"] = {
1255128,
},
["Guantes de cuero de trampero"] = {
1255129,
},
["Guantes de cuero de camorrista"] = {
1255130,
},
["Armadura de cuero de sabiduría"] = {
1255131,
},
["Armadura de cuero de jinete de la tormenta"] = {
1255132,
},
["Armadura de cuero totémica"] = {
1255133,
},
["Armadura de cuero de defensor"] = {
1255134,
},
["Armadura de cuero de trampero"] = {
1255135,
},
["Armadura de cuero de camorrista"] = {
1255136,
},
["Cinturón de cuero de sabiduría"] = {
1255137,
},
["Cinturón de cuero de jinete de la tormenta"] = {
1255138,
},
["Cinturón de cuero totémico"] = {
1255139,
},
["Cinturón de cuero de defensor"] = {
1255140,
},
["Cinturón de cuero de trampero"] = {
1255141,
},
["Cinturón de cuero de camorrista"] = {
1255142,
},
["Botas resplandor lunar"] = {
1255143,
},
["Zapatos de escamas de múrloc"] = {
1255144,
},
["Botas de cuero oscuro"] = {
1255145,
},
["Zapatillas de cría negra"] = {
1255146,
},
["Guiso depurativo"] = {
1255241,
},
["Sonido irritante"] = {
1255924,
},
["Calor fresco"] = {
1255935,
},
["Miniencabular mímico morfológico"] = {
1255936,
},
["Invocar a Wimdy"] = {
1256151,
},
["Golpear alabatiente"] = {
1257010,
},
["Bolsa de componentes de lino"] = {
1257013,
},
["Bolsa de componentes de lana"] = {
1257017,
},
["Fajín de arcanista novicio"] = {
1257368,
},
["Fajín de candente novicio"] = {
1257369,
},
["Botas prístinas"] = {
1257370,
},
["Botas sedosas"] = {
1257371,
},
["Botas llameantes"] = {
1257372,
},
["Botas sombrías"] = {
1257373,
1257375,
},
["Botas perladas"] = {
1257374,
},
["Vestido prístino de filigrana"] = {
1257376,
},
["Vestido sedoso de filigrana"] = {
1257377,
},
["Vestido llameante de filigrana"] = {
1257378,
},
["Vestido sombrío de filigrana"] = {
1257379,
},
["Vestido perlado de filigrana"] = {
1257380,
},
["Vestido brillante de filigrana"] = {
1257381,
},
["Guantes prístinos"] = {
1257382,
},
["Guantes sedosos"] = {
1257383,
},
["Guantes llameantes"] = {
1257384,
},
["Guantes sombríos"] = {
1257385,
},
["Guantes perlados"] = {
1257386,
},
["Guantes brillantes"] = {
1257387,
},
["Fajín prístino"] = {
1257388,
},
["Fajín sedoso"] = {
1257389,
},
["Fajín llameante"] = {
1257390,
},
["Fajín sombrío"] = {
1257391,
},
["Fajín perlado"] = {
1257392,
},
["Fajín brillante"] = {
1257393,
},
["Leotardos prístinos de filigrana"] = {
1257394,
},
["Leotardos sedosos de filigrana"] = {
1257395,
},
["Leotardos llameantes de filigrana"] = {
1257396,
},
["Leotardos sombríos de filigrana"] = {
1257397,
},
["Leotardos perlados de filigrana"] = {
1257398,
},
["Leotardos brillantes de filigrana"] = {
1257399,
},
["Aro prístino"] = {
1257400,
},
["Aro sedoso"] = {
1257401,
},
["Aro llameante"] = {
1257402,
},
["Aro sombrío"] = {
1257403,
},
["Aro perlado"] = {
1257404,
},
["Aro brillante"] = {
1257405,
},
["Vestido prístino"] = {
1257406,
},
["Vestido sedoso"] = {
1257407,
},
["Vestido llameante"] = {
1257408,
},
["Vestido sombrío"] = {
1257409,
},
["Vestido perlado"] = {
1257410,
},
["Vestido brillante"] = {
1257411,
},
["Bolsa de componentes de seda"] = {
1257412,
},
["Aro prístino de filigrana"] = {
1257413,
},
["Aro sedoso de filigrana"] = {
1257414,
},
["Aro llameante de filigrana"] = {
1257415,
},
["Aro sombrío de filigrana"] = {
1257416,
},
["Aro perlado de filigrana"] = {
1257417,
},
["Aro brillante de filigrana"] = {
1257418,
},
["Leotardos prístinos"] = {
1257419,
},
["Leotardos sedosos"] = {
1257420,
},
["Leotardos llameantes"] = {
1257421,
},
["Leotardos sombríos"] = {
1257422,
},
["Leotardos perlados"] = {
1257423,
},
["Leotardos brillantes"] = {
1257424,
},
["Leotardos terráneos"] = {
1257425,
},
["Zapatillas áureas"] = {
1257426,
},
["Zapatillas espumosas"] = {
1257427,
},
["Zapatillas ígneas"] = {
1257428,
},
["Zapatillas negras"] = {
1257429,
},
["Zapatillas doradas"] = {
1257430,
},
["Zapatillas radiantes"] = {
1257431,
},
["Zapatillas de seda terránea"] = {
1257432,
},
["Caperuza de seda terránea"] = {
1257433,
},
["Guantes de seda terránea"] = {
1257434,
},
["Puños de seda terránea"] = {
1257435,
},
["Manijas áureas"] = {
1257436,
},
["Manijas rabiosas"] = {
1257437,
},
["Manijas ardientes"] = {
1257438,
},
["Manijas negras"] = {
1257439,
},
["Manijas doradas"] = {
1257440,
},
["Manijas radiantes"] = {
1257441,
},
["Sobrehombros de seda terránea"] = {
1257442,
},
["Bolsa de componentes de tejido mágico"] = {
1257443,
},
["Cordón áureo"] = {
1257444,
},
["Cordón espumoso"] = {
1257445,
},
["Cordón ígneo"] = {
1257446,
},
["Cordón negro"] = {
1257447,
},
["Cordón dorado"] = {
1257448,
},
["Cordón radiante"] = {
1257449,
},
["Sobrehombros tajoabisales"] = {
1257450,
},
["Sobrehombros abisarrábicos"] = {
1257451,
},
["Sobrehombros de llama abisal"] = {
1257452,
},
["Sobrehombros perlabisales"] = {
1257453,
},
["Sobrehombros brilloabisales"] = {
1257454,
},
["Sobrehombros de luz abisal"] = {
1257455,
},
["Puños tajoabisales"] = {
1257456,
},
["Puños abisarrábicos"] = {
1257457,
},
["Puños de llama abisal"] = {
1257458,
},
["Puños perlabisales"] = {
1257459,
},
["Puños brilloabisales"] = {
1257460,
},
["Puños de luz abisal"] = {
1257461,
},
["Cordón de tejido fantasmal"] = {
1257462,
},
["Guantes de terratejido"] = {
1257463,
},
["Cordón de terratejido"] = {
1257464,
},
["Bolsa de componentes de paño rúnico"] = {
1257465,
},
["Correa áurea"] = {
1257466,
},
["Correa rabiosa"] = {
1257467,
},
["Correa ardiente"] = {
1257468,
},
["Correa negra"] = {
1257469,
},
["Correa dorada"] = {
1257470,
},
["Correa radiante"] = {
1257471,
},
["Botas de terratejido"] = {
1257472,
},
["Guantes áureos"] = {
1257473,
},
["Guantes espumosos"] = {
1257474,
},
["Guantes ígneos"] = {
1257475,
},
["Guantes negros"] = {
1257476,
},
["Guantes dorados"] = {
1257477,
},
["Sandalias áureas"] = {
1257479,
},
["Sandalias rabiosas"] = {
1257480,
},
["Sandalias ardientes"] = {
1257481,
},
["Sandalias negras"] = {
1257482,
},
["Sandalias doradas"] = {
1257483,
},
["Sandalias radiantes"] = {
1257484,
},
["Manto de terratejido"] = {
1257485,
},
["Jubón de terratejido"] = {
1257486,
},
["Puños de paño rúnico"] = {
1257487,
},
["Leotardos de terratejido"] = {
1257488,
},
["Manto de tejido fantasmal"] = {
1257489,
},
["Botas de tejido fantasmal"] = {
1257490,
},
["Puños de terratejido"] = {
1257491,
},
["Bolsa de componentes de tela lunar"] = {
1257492,
},
["Caperuza de tejido fantasmal"] = {
1257493,
},
["Corona de terratejido"] = {
1257494,
},
["Bolsa de componentes sin fondo"] = {
1257495,
},
["Tomar muestra de agua"] = {
1258773,
},
["Nigromancia"] = {
1258812,
1302108,
},
["Colocar explosivos"] = {
1258822,
},
["Infusión de viento"] = {
1259231,
},
["Cataplasma simple"] = {
1259330,
},
["Cataplasma inteligente"] = {
1259332,
1259343,
},
["Cataplasma superior"] = {
1259333,
1259344,
},
["Cataplasma poderosa"] = {
1259334,
1259345,
},
["Torniquete de lana"] = {
1259335,
},
["Torniquete de cuero"] = {
1259336,
1259348,
},
["Torniquete quirúrgico"] = {
1259337,
1259349,
},
["Crear bastón draenetista"] = {
1259904,
},
["Disipar maldición"] = {
1260031,
},
["Levantar a Khan"] = {
1261692,
},
["Jardín rocoso"] = {
1262975,
1307386,
},
["Festín de Cocinitas"] = {
1262978,
1307257,
},
["Invernadero"] = {
1262980,
1307248,
},
["Banco de trabajo de trampero"] = {
1262982,
1307397,
},
["Expositor de pesca"] = {
1262990,
1307247,
},
["Estudio de toxinas"] = {
1262996,
1307396,
},
["Cabaña de pesca"] = {
1262998,
1307246,
},
["Laboratorio de médico de la peste"] = {
1263001,
1307265,
},
["Fermentador"] = {
1263005,
1307242,
},
["Expositor de curtido"] = {
1263031,
1307395,
},
["Rueca"] = {
1263032,
1307393,
},
["Robot de reparación"] = {
1263034,
1307385,
},
["Recuperador arcano"] = {
1263056,
1307223,
},
["Horno de hierro"] = {
1263067,
1307226,
},
["Injertador de semillas"] = {
1263070,
1307387,
},
["Fundición de magma"] = {
1263071,
1307264,
},
["Forja maestra"] = {
1263073,
1307261,
},
["Laboratorio de alquimia"] = {
1263078,
1307172,
},
["Máquina de coser"] = {
1263079,
1307391,
},
["Telar"] = {
1263080,
1307255,
},
["Forja arcana"] = {
1263082,
1307176,
},
["Banco de trabajo de anarquista"] = {
1263083,
1307174,
},
["Flag Tracking Quest"] = {
1293571,
1293576,
1293577,
1293578,
1293857,
1293858,
1293875,
1293876,
1293877,
1293878,
},
["Disipar ritual fallido"] = {
1263770,
},
["Disipar barrera"] = {
1264887,
},
["Cebo de sombrero de pesca"] = {
1265220,
},
["Botas de pesca de mar profundo"] = {
1265304,
},
["Poder antiguo"] = {
1318159,
},
["Extinguir sinosauco"] = {
1265776,
},
["Crear ramo"] = {
1265886,
},
["Restaurar página de diario"] = {
1266339,
},
["Tiras C-GUR"] = {
1266893,
},
["Dinamita C-GUR"] = {
1266905,
1269155,
},
["Bomba de cobre C-GUR"] = {
1266906,
1269161,
},
["Sobreveste para tontos"] = {
1266907,
},
["Bomba de cobre XL para tontos"] = {
1266908,
1269192,
},
["Almohadilla C-GUR antirresbalones"] = {
1266909,
},
["Bomba de bronce C-GUR"] = {
1266910,
1269216,
},
["Dinamita enorme C-GUR"] = {
1266911,
1269264,
},
["Campana C-GUR"] = {
1266912,
},
["Oveja C-GUR"] = {
1266913,
1269265,
},
["Mecha ignífuga para tontos"] = {
1266914,
},
["Mortero de bronce para tontos"] = {
1266915,
1269268,
},
["Granada para tontos"] = {
1266916,
1269270,
},
["Estuche C-GUR"] = {
1266917,
},
["Bomba C-GUR"] = {
1266918,
1269272,
},
["Camuflaje de campo de emergencia"] = {
1266919,
},
["Portaalimañas compacto"] = {
1266920,
1318024,
},
["EZ-Thro Tru-Trigger"] = {
1266921,
},
["Tru-Trigger Frag Bomb"] = {
1266922,
1269278,
},
["Paracaídas desechable C-GUR"] = {
1266923,
},
["Navaja gnómica"] = {
1266924,
},
["Despojador a distancia"] = {
1266925,
1271485,
},
["Tubo C-GUR"] = {
1266926,
},
["Dinamita ingeniosa C-GUR"] = {
1266927,
1269282,
},
["Cartucho para tontos"] = {
1266928,
},
["Granada de torio para tontos"] = {
1266929,
1269330,
},
["Bomba oscura para tontos"] = {
1266930,
1269334,
},
["Bomba de maná para tontos"] = {
1266931,
1269337,
},
["Transportador de campo para tontos: Gadgetzan"] = {
1266932,
},
["Desgarrador de emergencia C-GUR: Vista Eterna"] = {
1266933,
},
["Transportador de campo para tontos y C-GUR: Monte Hyjal"] = {
1266934,
},
["Batería recargable ultrasegura"] = {
1266935,
1270940,
},
["Transportador dimensional: Monte Hyjal"] = {
1266936,
},
["Pollotizador gnómico"] = {
1266937,
},
["Parapente goblin ultraliviano"] = {
1266938,
},
["Máquina climática gnómica"] = {
1266939,
},
["Hombre sigiloso 52"] = {
1266940,
},
["Propulsiones de nitro C-GUR"] = {
1266941,
},
["Desplazador magnético para tontos"] = {
1266942,
},
["Teletransporte C-GUR"] = {
1266943,
},
["Transportador del Monte Hyjal"] = {
1269339,
},
["Estofado de Hyjal de Ketharas"] = {
1269354,
},
["Pluma de reserva"] = {
1269577,
1269580,
},
["Falsificar recibo de entrega"] = {
1269600,
},
["Cambio de forma inteligente"] = {
1270470,
},
["Cargado con llamas"] = {
1270478,
},
["Pellejo muy grueso"] = {
1270490,
},
["Afinidad con los tótems"] = {
1270492,
},
["Galleta de alimaña"] = {
1270632,
},
["Suflé de Muro Celeste"] = {
1270633,
},
["Aperitivos de tenazas"] = {
1270635,
},
["Pollificador"] = {
1270941,
},
["(DNT) Linken' Boots of Iron"] = {
1289404,
},
["Planeando por el aire"] = {
1271049,
},
["Domesticar vuldren"] = {
1271103,
},
["Campo de sigilo"] = {
1271266,
},
["Forjar libranza del artesano"] = {
1271421,
},
["Falsificar libranza de oficial"] = {
1271422,
},
["Falsificar libranza de experto"] = {
1271423,
},
["Estofado sustancioso"] = {
1273312,
},
["Desbloqueo"] = {
1277271,
},
["Caballo esquelético verde"] = {
1277329,
},
["Caballo esquelético oscuro"] = {
1277330,
},
["Caballo esquelético púrpura"] = {
1277336,
},
["Plantar semilla"] = {
1277808,
},
["Sepultar"] = {
1277874,
},
["Rellenar"] = {
1278974,
},
["Eliminar protección"] = {
1279523,
},
["Domesticar reptador"] = {
1280003,
},
["Domesticar zancavientos"] = {
1280046,
},
["Red para cazar zorros"] = {
1280481,
},
["Invocar saltavientos musical"] = {
1281641,
},
["Herida abrasadora"] = {
1282482,
},
["Explosión Viento abrasador"] = {
1282503,
},
["Plantar carga"] = {
1282576,
},
["Abrir cofre"] = {
1282662,
},
["Sirviendo carne"] = {
1282775,
},
["Ritual de purificación"] = {
1282953,
},
["Capturar Thrall Crepuscular"] = {
1283133,
},
["Hoguera de oficial"] = {
1283400,
1307252,
},
["Invocar Uber Diablo"] = {
1283932,
},
["Rociar brebaje"] = {
1284035,
1284701,
},
["Mod Speed 05"] = {
1284734,
},
["Zancavientos empíreo presto"] = {
1286011,
},
["Zancavientos regio presto"] = {
1286021,
},
["Zancavientos tormentoso presto"] = {
1286022,
},
["Zancavientos empíreo"] = {
1286024,
},
["Zancavientos regio"] = {
1286025,
},
["Zancavientos tormentoso"] = {
1286026,
},
["Invocar lobezno de las nieves"] = {
1286629,
},
["Dispositivo para despliegue de estandarte de centauros"] = {
1286792,
},
["Pedal con forma de pezuña"] = {
1286796,
1286814,
},
["Desplegar estandarte de centauros"] = {
1286800,
},
["Obtener agua de las fuentes termales"] = {
1286953,
},
["Arrojar semillas encantadas"] = {
1287099,
},
["Colocar vela"] = {
1287321,
},
["Colocar fardo de ciervo sagrado"] = {
1287327,
},
["Poder robado"] = {
1287561,
1318002,
1318003,
1318004,
},
["Monerías"] = {
1287571,
},
["Autoridad"] = {
1287704,
1317999,
1318000,
1318001,
},
["Ojo de la bestia"] = {
1287840,
},
["Bastión de la tiranía"] = {
1287842,
},
["Faro de luz de luna"] = {
1287963,
},
["Letrero de habilidad comercial orca"] = {
1288237,
},
["Letrero de habilidad comercial enana"] = {
1288261,
},
["Agregar letrero"] = {
1288298,
},
["Firmar formulario"] = {
1288322,
},
["Recibir certificación"] = {
1289195,
1289196,
1289197,
1289198,
1289199,
1289200,
},
["Empenachar fardo de madera"] = {
1289210,
},
["Lanza punzante improvisada"] = {
1289248,
},
["Conjunto: Atuendo de magíster shen'dorei"] = {
1289402,
},
["Conjunto: Atuendo de pacificador shen'dorei"] = {
1289407,
},
["Conjunto: Atuendo de vidente del cielo shen'dorei"] = {
1289417,
},
["Conjunto: Atuendo de zelote al'aketh"] = {
1289419,
},
["Material para dibujar de la Liga de Expedicionarios"] = {
1289422,
},
["Llamado de los zancaaltas"] = {
1289490,
},
["Don del galope"] = {
1289654,
},
["Savia poderosa"] = {
1289714,
},
["Aplastar palidente"] = {
1289718,
},
["Reparar y recargar pilar"] = {
1289727,
},
["Filo fantasmal"] = {
1289866,
},
["Invocar cría de By'zaali"] = {
1290131,
},
["Aplicar venda"] = {
1290242,
},
["Ración de hierro de las Islas Lanza Negra"] = {
1290859,
},
["Ración de campo de las Islas Lanza Negra"] = {
1290860,
},
["Ración enriquecida de las Islas Lanza Negra"] = {
1290861,
},
["Reducción de tiempo de reutilización de Poder cambiante"] = {
1291059,
},
["Enfurecer ira aumentado"] = {
1291060,
},
["Duración de Enjambre de insectos aumentada"] = {
1291061,
},
["Reducción de tiempo de reutilización de Alivio presto"] = {
1291075,
1306488,
},
["Costo de Ola de sanación reducido"] = {
1291076,
},
["Duración de Choque de llamas aumentada"] = {
1291077,
},
["Descarga de relámpagos puede activar Arma vorágine"] = {
1291078,
},
["Reducción de tiempo de reutilización de Sentencia veloz"] = {
1291083,
},
["Daño de Sentencia aumentado"] = {
1291086,
},
["Reducción de costo de Luz Sagrada"] = {
1291089,
},
["Dañar sigmoide"] = {
1291097,
},
["Análisis de debilidades"] = {
1291101,
},
["Estabilizado"] = {
1291105,
},
["Hoguera de experto"] = {
1291341,
1307237,
},
["Desarmar objeto"] = {
1293242,
},
["Recoger toxina"] = {
1291549,
},
["Abrasar"] = {
1291568,
},
["Escupellamas"] = {
1291686,
},
["Esporidio tóxico"] = {
1291698,
},
["-25% de velocidad de movimiento"] = {
1291748,
},
["33% de velocidad de nado"] = {
1291749,
},
["Escapar de las raíces"] = {
1291758,
},
["Cubo de Skum"] = {
1291782,
},
["Rebanar"] = {
1291896,
},
["Placas de oro"] = {
1291906,
},
["Improved Smelting 01"] = {
1291915,
},
["Robo y Distracción 01 mejorados"] = {
1291987,
},
["Ablandado"] = {
1292008,
},
["Bastón de los Páramos de Poniente"] = {
1292011,
},
["Bolsa de huesos de brujo cenicientos"] = {
1292052,
},
["Gobernante del Castillo de Colmillo Oscuro"] = {
1292121,
},
["Piña babosa"] = {
1292139,
},
["Stealth Detection 05"] = {
1292149,
},
["Safe Fall 05"] = {
1292150,
},
["Embozo luminiscente"] = {
1292160,
},
["Resist Silence 04"] = {
1292222,
},
["Flagelo de huargen"] = {
1292252,
},
["Resist Disorient 07"] = {
1292268,
},
["Preparar pescado"] = {
1292332,
},
["Centinela de la cima"] = {
1292497,
},
["Amparo de los ancestros"] = {
1292532,
},
["Reducción de duración de mecánica: enraizamiento y frenado 10"] = {
1292546,
},
["Resist Fear 04"] = {
1292574,
},
["Vaganocturno"] = {
1292575,
},
["Lockpicking 04"] = {
1292581,
},
["Cobro de deudas"] = {
1292594,
},
["Corazón herido"] = {
1292647,
},
["Resist Sleep 05"] = {
1292652,
},
["Caparazón con púas"] = {
1292670,
},
["Ojo de múrloc maldito"] = {
1292674,
},
["Increase Threat All 01"] = {
1292683,
},
["Increase Threat All 02"] = {
1292684,
},
["Spell Damage Reduction 05"] = {
1292692,
},
["Recuerdo de la niebla"] = {
1292804,
},
["Calzas de guardia de la arboleda"] = {
1292920,
},
["Mandiletes de guardia de la arboleda"] = {
1292921,
},
["Hombreras de guardia de la arboleda"] = {
1292923,
},
["Apisonadoras de guardia de la arboleda"] = {
1292924,
},
["Falda de guardia de la arboleda"] = {
1292925,
},
["Mitones de guardia de la arboleda"] = {
1292926,
},
["Manto de guardia de la arboleda"] = {
1292927,
},
["Sandalias de guardia de la arboleda"] = {
1292928,
},
["Musleras de guardia de la arboleda"] = {
1292929,
},
["Manoplas de guardia de la arboleda"] = {
1292930,
},
["Espaldares de guardia de la arboleda"] = {
1292931,
},
["Botas de guardia de la arboleda"] = {
1292932,
},
["Leotardos de guardia de la arboleda"] = {
1292933,
},
["Guanteletes de guardia de la arboleda"] = {
1292934,
},
["Bufas de guardia de la arboleda"] = {
1292935,
},
["Botines de guardia de la arboleda"] = {
1292936,
},
["Musleras de acechafieras"] = {
1292937,
},
["Guanteletes de acechafieras"] = {
1292938,
},
["Bufas de acechafieras"] = {
1292939,
},
["Grebas de acechafieras"] = {
1292940,
},
["Pantalones de fulgor de maná"] = {
1292941,
},
["Guantes de fulgor de maná"] = {
1292942,
},
["Manto de fulgor de maná"] = {
1292943,
},
["Botas de fulgor de maná"] = {
1292944,
},
["Leotardos de la justicia"] = {
1292945,
},
["Guanteletes de la justicia"] = {
1292946,
},
["Bufas de la justicia"] = {
1292947,
},
["Grebas de la justicia"] = {
1292948,
},
["Quijotes de la justicia"] = {
1292949,
},
["Guantes de la justicia"] = {
1292950,
},
["Cubrehombros de la justicia"] = {
1292951,
},
["Botines de la justicia"] = {
1292952,
},
["Musleras de la justicia"] = {
1292953,
},
["Manoplas de la justicia"] = {
1292954,
},
["Espaldares de la justicia"] = {
1292955,
},
["Escarpes de la justicia"] = {
1292956,
},
["Pantalones de la convicción"] = {
1292957,
},
["Guantes de la convicción"] = {
1292958,
},
["Manto de la convicción"] = {
1292959,
},
["Botines de la convicción"] = {
1292960,
},
["Leotardos de la convicción"] = {
1292961,
},
["Manoplas de la convicción"] = {
1292962,
},
["Espaldares de convicción"] = {
1292963,
},
["Botas de la convicción"] = {
1292964,
},
["Pantalones hilogrís"] = {
1292965,
},
["Guantes hilogrís"] = {
1292966,
},
["Bufas hilogrís"] = {
1292967,
},
["Botas hilogrís"] = {
1292968,
},
["Leotardos de clamaespíritus"] = {
1292969,
},
["Mandiletes de clamaespíritus"] = {
1292970,
},
["Bufas de clamaespíritus"] = {
1292971,
},
["Botines de clamaespíritus"] = {
1292972,
},
["Pantalones de clamaespíritus"] = {
1292973,
},
["Guanteletes de clamaespíritus"] = {
1292974,
},
["Cubrehombros de clamaespíritus"] = {
1292975,
},
["Grebas de clamaespíritus"] = {
1292976,
},
["Leotardos de corazón demoníaco"] = {
1292977,
},
["Guantes de corazón demoníaco"] = {
1292978,
},
["Bufas de corazón de demonio"] = {
1292979,
},
["Botas de corazón demoníaco"] = {
1292980,
},
["Quijotes de gloria"] = {
1292981,
},
["Guanteletes de gloria"] = {
1292982,
},
["Sobrehombros de gloria"] = {
1292983,
},
["Grebas de gloria"] = {
1292984,
},
["Musleras de gloria"] = {
1292985,
},
["Manoplas de gloria"] = {
1292986,
},
["Espaldares de gloria"] = {
1292987,
},
["Escarpes de gloria"] = {
1292988,
},
["Sabiduría de archimagíster"] = {
1292997,
},
["Derrame de petróleo"] = {
1293003,
},
["Stealth 05"] = {
1293068,
},
["Sigilo 10"] = {
1293069,
},
["Batería 9-60"] = {
1293085,
1293088,
},
["Pincho de espinas"] = {
1293183,
},
["Garra de Agamaggan"] = {
1293199,
},
["Fetiche macabro"] = {
1293306,
},
["Cebo de Ghansurok"] = {
1293329,
},
["Thorncurse - Add Nature Dam - Weap 02"] = {
1293331,
},
["Durabilidad de guardián"] = {
1293342,
},
["Purificar corazón"] = {
1293359,
},
["Tortura"] = {
1293433,
},
["Amor rudo"] = {
1293482,
},
["Matamalezas"] = {
1293518,
1293568,
},
["Reprensión Escarlata"] = {
1293539,
},
["Reanimación mejorada"] = {
1293540,
},
["Reducción de retardo de lanzamiento de Sanación relámpago"] = {
1293542,
},
["Probabilidad de golpe crítico con Destello de luz aumentada"] = {
1293544,
},
["Frasco de precisión natural"] = {
1293559,
1293740,
1293743,
},
["Frasco de agresividad natural"] = {
1293560,
1293741,
},
["Frasco de exactitud natural"] = {
1293561,
1293742,
},
["Frasco de presteza natural"] = {
1293562,
},
["Explosión de escarcha"] = {
1293653,
},
["Silenciar"] = {
1293654,
},
["Rodela de caminapenas"] = {
1293701,
},
["Cortahechizos"] = {
1293714,
},
["Puños de puerco"] = {
1293783,
},
["Tónico de purificación de Piel de corteza"] = {
1293800,
},
["Vaina de semilla estimulante"] = {
1293805,
},
["Sello de ferocidad de celador"] = {
1293806,
},
["Sello de luminosidad de celador"] = {
1293807,
},
["Sello de cautela de celador"] = {
1293808,
},
["Sello de recuperación de celador"] = {
1293809,
},
["Reduce Mechanic Duration - Snare/Root 07"] = {
1293819,
},
["Soldado de juguete"] = {
1293820,
},
["Flecha Plumapresto"] = {
1293849,
},
["Disparo Golpepresto"] = {
1293850,
},
["Péndulo de fatalidad"] = {
1293881,
},
["Consumir energías viles"] = {
1293986,
},
["Mermelada de patadulce"] = {
1294014,
},
["Encantar guantes: Garra de loto"] = {
1294054,
},
["Obsidiana blanca"] = {
1294055,
},
["Defensor de los piel de corteza"] = {
1294063,
1318514,
},
["Centinela de piedra"] = {
1294064,
},
["Aspectos de la fatalidad"] = {
1294234,
},
["Calentadores de cascos de centauros"] = {
1294289,
},
["Refuerzos farraki"] = {
1294339,
},
["Ira de Sul'thraze"] = {
1294430,
},
["Incinerador"] = {
1294530,
},
["Último aliento de Theka"] = {
1294617,
},
["La rosa del desierto"] = {
1294646,
},
["Proc de autoenergización 88"] = {
1294668,
},
["Increased Hit Chance - Ranged - 01"] = {
1294769,
},
["Reduce Dispel Type Duration - Poison 10"] = {
1294777,
},
["Resist Charm 05"] = {
1294786,
},
["Mejorado"] = {
1294877,
1294909,
1294911,
1294913,
},
["Sable del alba rayado"] = {
1294897,
},
["Sable congelespanto"] = {
1294939,
},
["Serpentormento"] = {
1295039,
},
["Fauces de Min'loth"] = {
1295064,
},
["Corazón del primitivo"] = {
1295233,
},
["Botas empapadas"] = {
1295267,
},
["Prototipo de abrecaminos"] = {
1295270,
},
["Robot de entregas de Vista Eterna"] = {
1295271,
},
["Localizador de sacerdote con paracaídas"] = {
1295272,
1318317,
},
["Recuerdos de batalla"] = {
1295298,
},
["Caballo de guerra esquelético ocre"] = {
1295387,
},
["Vela protectora"] = {
1295608,
},
["Gases de pantano de Claros del Río"] = {
1295639,
},
["Zancavientos umbrío"] = {
1295678,
},
["Zancavientos umbrío presto"] = {
1295683,
},
["Tónico de Tessa"] = {
1295688,
},
["Imbuir llama menor"] = {
1295720,
},
["Roca Pedreg'ok"] = {
1295736,
},
["Invocar pollo salvaje"] = {
1295738,
},
["Putrefacción"] = {
1295744,
},
["Estofado de mariscos salobre"] = {
1295805,
},
["Palidente común y corriente"] = {
1295834,
},
["[DNT] Test Item Internal Only"] = {
1295904,
},
["Familiar roedor"] = {
1296202,
},
["Imbuir gelidaga"] = {
1296225,
},
["Entrenamiento envalentonado"] = {
1296317,
1296347,
1296348,
1296349,
1296350,
1296351,
1296353,
1296354,
},
["Aterraexánime"] = {
1296564,
},
["Aroma irresistible"] = {
1296664,
},
["Flamerrada"] = {
1296730,
},
["Ojo de influencia"] = {
1297085,
},
["Resguardo de cola de zorro"] = {
1297109,
},
["Guantes toxisaliva"] = {
1297120,
},
["Cordón toxisaliva"] = {
1297121,
},
["Escarpines toxisaliva"] = {
1297122,
},
["Guantes de cuidaenjambres"] = {
1297123,
},
["Cordón de cuidaenjambres"] = {
1297124,
},
["Escarpines de cuidaenjambres"] = {
1297125,
},
["Garras ampollabilis"] = {
1297126,
},
["Faja ampollabilis"] = {
1297127,
},
["Botas ampollabilis"] = {
1297128,
},
["Garras de azotacolmenas"] = {
1297129,
},
["Faja de azotacolmenas"] = {
1297130,
},
["Botas de azotacolmenas"] = {
1297131,
},
["Enyugadoras tripaescama"] = {
1297132,
},
["Cinturón tripaescama"] = {
1297133,
},
["Botines tripaescama"] = {
1297134,
},
["Enyugadoras de guardalinajes"] = {
1297135,
},
["Cinturón de guardalinajes"] = {
1297136,
},
["Botines de guardalinajes"] = {
1297137,
},
["Mandiletes cortecruento"] = {
1297138,
},
["Soporte cortecruento"] = {
1297139,
},
["Apisonadoras cortecruento"] = {
1297140,
},
["Mandiletes de señor de la nidada"] = {
1297141,
},
["Soporte de señor de la nidada"] = {
1297142,
},
["Apisonadoras de señor de la nidada"] = {
1297143,
},
["Lanza reforjada"] = {
1297357,
},
["Purificación ritual"] = {
1297370,
},
["Zarzas"] = {
1297378,
},
["Increased Fist Weapons 01"] = {
1297442,
},
["Bebida de agente de campo"] = {
1297448,
},
["Resist Charm 06"] = {
1297455,
},
["Invocar babosa agitada"] = {
1297608,
},
["Energía reciclada"] = {
1297671,
},
["Uniforme de la Hermandad"] = {
1297705,
},
["Tormenta de hélices"] = {
1297762,
},
["Percepción mágica"] = {
1297774,
},
["Cerdacono"] = {
1297910,
},
["Cremar"] = {
1297921,
},
["Sobrehombros con forma de piedra"] = {
1298230,
},
["Agitar mechón de pelaje de zorro"] = {
1298392,
},
["Rebanadora de hoja de hielo"] = {
1298413,
},
["Rellenar calabacino de bebidas"] = {
1298445,
},
["Kodo blanco"] = {
1298450,
},
["Caballo esquelético negro"] = {
1298496,
},
["Restaurar esencia"] = {
1298497,
},
["Hoja de guerra de Castel Darrow"] = {
1298500,
},
["Decrease Threat All 01"] = {
1298501,
},
["Reducción de toda amenaza 2"] = {
1298502,
},
["Reducción de toda amenaza 4"] = {
1298505,
},
["Llamador de campesino Barov"] = {
1298508,
},
["Libro de los Muertos"] = {
1298517,
},
["Rociar brebaje refinado"] = {
1298546,
},
["Esquirla rúnica explosiva"] = {
1298707,
},
["Disparo BB"] = {
1312745,
},
["¡Juego limpio!"] = {
1299095,
},
["Invocar CeboLing amargo"] = {
1299341,
},
["Demonicidio"] = {
1299440,
},
["Comecadáveres"] = {
1299869,
},
["Falda de clamaespíritus"] = {
1299914,
},
["Guantes de clamaespíritus"] = {
1299915,
},
["Manto de clamaespíritus"] = {
1299916,
},
["Botas de clamaespíritus"] = {
1299917,
},
["Resistir al sueño 03"] = {
1300001,
},
["Abrasión de escarcha"] = {
1300128,
},
["En las últimas"] = {
1300141,
},
["Cachiporrazo"] = {
1300209,
},
["Fuerza vital"] = {
1300356,
},
["Resguardado"] = {
1300364,
},
["Umbraluna"] = {
1300435,
},
["Caída segura 08"] = {
1300663,
},
["Acero afilado"] = {
1300680,
},
["Hacer seña a Jurgens"] = {
1300739,
1300740,
},
["Liberar alma"] = {
1300744,
},
["Corazón de la montaña"] = {
1300752,
},
["Esfera embrujada"] = {
1300754,
},
["Resistir al sangrado 10"] = {
1300755,
},
["Matanza"] = {
1300783,
},
["Gracia de los Siete"] = {
1300890,
},
["Resistir al embelesamiento 10"] = {
1300925,
},
["Resistir al miedo 08"] = {
1301126,
},
["Increased Hit Chance - Ranged - 03"] = {
1301127,
},
["Crisálida transformadora"] = {
1301167,
1316049,
},
["Luxivino imperecedero de Lunargenta"] = {
1301195,
},
["Malla de anillas cieloforjada nublada"] = {
1301421,
},
["Guardamuñecas cieloforjadas nubladas"] = {
1301422,
},
["Guanteletes cieloforjados nublados"] = {
1301423,
},
["Cadena cieloforjada nublada"] = {
1301424,
},
["Musleras cieloforjadas nubladas"] = {
1301425,
},
["Grebas cieloforjadas nubladas"] = {
1301426,
},
["Arnés hilavento nublado"] = {
1301427,
},
["Brazales hilavento nublados"] = {
1301428,
},
["Guantes hilavento nublados"] = {
1301429,
},
["Cinturón hilavento nublado"] = {
1301430,
},
["Calzas hilavento nubladas"] = {
1301431,
},
["Botas hilavento nubladas"] = {
1301432,
},
["Chaleco enredaviento nublado"] = {
1301433,
},
["Guardabrazos enredaviento nublados"] = {
1301434,
},
["Mitones enredaviento nublados"] = {
1301435,
},
["Correa enredaviento nublada"] = {
1301436,
},
["Pantalones enredaviento nublados"] = {
1301437,
},
["Borceguíes enredaviento nublados"] = {
1301438,
},
["Jubón tejetormentas nublado"] = {
1301439,
},
["Puños tejetormentas nublados"] = {
1301440,
},
["Manijas tejetormentas nubladas"] = {
1301441,
},
["Cordón tejetormentas nublado"] = {
1301442,
},
["Leotardos tejetormentas nublados"] = {
1301443,
},
["Zapatos tejetormentas nublados"] = {
1301444,
},
["Malla de anillas cieloforjada azur"] = {
1301445,
},
["Guardamuñecas cieloforjadas azures"] = {
1301446,
},
["Guanteletes cieloforjados azures"] = {
1301447,
},
["Cadena cieloforjada azur"] = {
1301448,
},
["Musleras cieloforjadas azures"] = {
1301449,
},
["Grebas cieloforjadas azures"] = {
1301450,
},
["Arnés hilavento azur"] = {
1301451,
},
["Brazales hilavento azures"] = {
1301452,
},
["Guantes hilavento azures"] = {
1301453,
},
["Cinturón hilavento azur"] = {
1301454,
},
["Calzas hilavento azures"] = {
1301455,
},
["Botas hilavento azures"] = {
1301456,
},
["Chaleco enredaviento azur"] = {
1301457,
},
["Guardabrazos enredaviento azures"] = {
1301458,
},
["Mitones enredaviento azures"] = {
1301459,
},
["Correa enredaviento azur"] = {
1301460,
},
["Pantalones enredaviento azures"] = {
1301461,
},
["Borceguíes enredaviento azures"] = {
1301462,
},
["Jubón tejetormentas azur"] = {
1301463,
},
["Puños tejetormentas azures"] = {
1301464,
},
["Manijas tejetormentas azures"] = {
1301465,
},
["Cordón tejetormentas azur"] = {
1301466,
},
["Leotardos tejetormentas azures"] = {
1301468,
},
["Zapatos tejetormentas azures"] = {
1301469,
},
["Yelmo cieloforjado nublado"] = {
1301526,
},
["Espaldares cieloforjados nublados"] = {
1301527,
},
["Caperuza hilavento nublada"] = {
1301528,
},
["Bufas hilavento nubladas"] = {
1301529,
},
["Cubierta enredaviento nublada"] = {
1301530,
},
["Mantón enredaviento nublado"] = {
1301531,
},
["Capucha tejetormentas nublada"] = {
1301532,
},
["Cubrehombros tejetormentas nublados"] = {
1301533,
},
["Yelmo cieloforjado azur"] = {
1301534,
},
["Espaldares cieloforjados azures"] = {
1301535,
},
["Caperuza hilavento azur"] = {
1301536,
},
["Bufas hilavento azures"] = {
1301537,
},
["Cubierta enredaviento azur"] = {
1301538,
},
["Mantón enredaviento azur"] = {
1301539,
},
["Capucha tejetormentas azur"] = {
1301540,
},
["Cubrehombros tejetormentas azures"] = {
1301541,
},
["Caminallamas"] = {
1301625,
},
["Kodo de carga"] = {
1301636,
},
["Detectataumaturgo anulacosechador"] = {
1301683,
1302161,
},
["Junco maderahelecho"] = {
1301707,
1318326,
1318327,
},
["Cargamento de entrada colocado"] = {
1301784,
},
["Llevando incienso humeante"] = {
1301818,
},
["Portar la llama"] = {
1302112,
},
["Cortaolas"] = {
1302166,
},
["Energía demoníaca"] = {
1302190,
},
["Guanteletes navaja"] = {
1302193,
},
["Invocar lobezno de pradera"] = {
1302196,
},
["Lectura mental"] = {
1302205,
},
["Imbuir impacto"] = {
1302217,
},
["Imbuir mortillama"] = {
1302219,
},
["Imbuir chispa"] = {
1302227,
},
["Comer"] = {
1302229,
},
["Add Arcane Dam - Weap 02"] = {
1302248,
},
["Alerta"] = {
1302264,
},
["Machacapiedras"] = {
1302279,
},
["Imbuir escarcha"] = {
1302283,
},
["Imbuir cuchillo de hielo"] = {
1302284,
},
["Familiar batracio"] = {
1302285,
},
["Reprimenda elemental"] = {
1302301,
},
["Familiar felino"] = {
1302303,
},
["Imbuir llama"] = {
1302304,
},
["Imbuir mortiescarcha"] = {
1302305,
},
["Imbuir puntería"] = {
1302306,
},
["Imbuir aceleración"] = {
1302307,
},
["Imbuir hojamaná"] = {
1302308,
},
["Crioexplosión superior"] = {
1302309,
},
["Imbuir precisión"] = {
1302310,
},
["Imbuir llama superior"] = {
1302311,
},
["Imbuir escarcha superior"] = {
1302312,
},
["Someter mente"] = {
1302341,
},
["Fuego xorothiano"] = {
1302343,
},
["Podadora"] = {
1302344,
},
["Robo y Distracción 02 mejorados"] = {
1302345,
},
["Resistir al miedo 10"] = {
1302346,
},
["Canalización de maná"] = {
1302348,
},
["Asesino de antárboles"] = {
1302354,
},
["Magnetizar"] = {
1302356,
},
["Magia prohibida"] = {
1302359,
},
["Resguardo de Eidolon"] = {
1302362,
},
["Aumentar daño contra no-muertos 1"] = {
1302545,
},
["Botas de anillas de cobre férreas"] = {
1302598,
},
["Bolsa de componentes de cuero ligero"] = {
1302604,
},
["Invocar cachorro de oso espectral"] = {
1302650,
},
["Oso espectral"] = {
1302661,
},
["Espejo de ilusiones"] = {
1302833,
},
["Semilla flormística"] = {
1302874,
1317283,
},
["Raciones de Vagayermo"] = {
1302968,
},
["Kodo lavanda"] = {
1303075,
},
["Kodo de caravana"] = {
1303215,
},
["Quemadura ritual"] = {
1303304,
},
["Plantar estandarte de Forjaz"] = {
1303317,
},
["Hábil"] = {
1303457,
},
["Esparcir incienso"] = {
1303509,
1310133,
},
["Fabricar incienso"] = {
1303520,
1310132,
},
["Estandarte escarlata"] = {
1303543,
},
["Arrojar piedra de hogar"] = {
1303869,
},
["Basura gnómica"] = {
1303853,
},
["Liberar polvo de tumba"] = {
1305116,
},
["Llave del reino"] = {
1305400,
},
["Grimorio Piedra angular antigua"] = {
1305405,
},
["Engaño"] = {
1305416,
},
["Fragmento de la escama"] = {
1305424,
},
["Llamado de matrona"] = {
1305732,
},
["Zancarboleda"] = {
1306076,
},
["Conjunto: Ropa para el exterior de aventurero veterano"] = {
1306128,
},
["Selentejido"] = {
1306158,
},
["Marca de viajante"] = {
1306267,
},
["Resistir al enraizamiento y frenado 15"] = {
1306362,
},
["Recupera el amuleto de Mathystra"] = {
1306410,
},
["Amuleto de Mathystra"] = {
1306411,
},
["Aumento del valor de bloqueo de Escudo Sagrado"] = {
1306433,
},
["Probabilidad de crítico de Ola de sanación inferior"] = {
1306448,
},
["Probabilidad de restablecer Lacerar y Destrozar"] = {
1306483,
},
["Antorcha de Luz"] = {
1306520,
},
["Tratado férreo"] = {
1306521,
},
["Tratado sobre infusión"] = {
1306522,
},
["Tótem de urgencia"] = {
1306523,
},
["Ídolo de presteza"] = {
1306524,
},
["Ídolo de los gemelos osuno"] = {
1306525,
},
["Correa de Flora Antigua"] = {
1306526,
},
["Collera de forajido"] = {
1306527,
},
["Pantalones de Flora Antigua"] = {
1306528,
},
["Espaldares de eternidad"] = {
1306529,
},
["Guardamuñecas pacíficos"] = {
1306530,
},
["Manoplas de luto"] = {
1306531,
},
["Refuerzo para armadura de cuero salvaje"] = {
1306532,
1306907,
},
["Hoja de maderaférrea"] = {
1306533,
},
["Hacha del defensor del bosque"] = {
1306534,
},
["Martilloverde"] = {
1306535,
},
["Escudo siempreverde"] = {
1306536,
},
["Escarpes de torio mermado"] = {
1306537,
},
["Guanteletes de torio pesados"] = {
1306538,
},
["Quijotes de azerotio"] = {
1306539,
},
["Togas de devastación ígnea"] = {
1306540,
},
["Cordón imbuido de maná"] = {
1306541,
},
["Botas incrustadas de Escarcha"] = {
1306542,
},
["Manteo vil"] = {
1306543,
},
["Capa de Tierra y cielo"] = {
1306544,
},
["Bolsa de almas sangrevil"] = {
1306545,
},
["Mira de precisión Máx. de C-GUR"] = {
1306546,
1307050,
},
["Rifle de francotirador Híper deluxe Mk XVII"] = {
1306547,
},
["Reducir la duración de tipo de disipación: enfermedad 15"] = {
1306607,
},
["Llamar centinela"] = {
1306608,
},
["Putrecuchilla"] = {
1306622,
},
["Recoger nieve"] = {
1306628,
},
["Caminante de arboleda tumbada"] = {
1306632,
},
["Eficacia: maná 1"] = {
1306650,
},
["Florespora"] = {
1306672,
},
["Baluarte de estaciones perdidas"] = {
1306676,
},
["Resistir al miedo 05"] = {
1306680,
},
["Aumento de golpe con arma de mano izquierda 02"] = {
1306681,
},
["Reflexión"] = {
1306682,
},
["Gran yelmo del Coloso"] = {
1306686,
1306687,
},
["Instrucciones"] = {
1306693,
1306695,
},
["Granito viviente"] = {
1306699,
},
["Colocar vial"] = {
1306700,
},
["Pendiente de celador del cielo"] = {
1306759,
},
["Disparo eléctrico"] = {
1306765,
},
["Tratado del cielo indómito"] = {
1306786,
},
["Mod de probabilidad de crítico con salud del objetivo al 6%"] = {
1306900,
},
["Colmillo de los desamparados"] = {
1306905,
},
["Crioerrante"] = {
1306908,
},
["Yjn'raathma, Espada del viento tranquilo"] = {
1306933,
},
["Ojo del antiguo acechador penumbroso"] = {
1307014,
},
["Aro de ecos persistentes"] = {
1307199,
1318328,
},
["Tótem de la Sotoarboleda"] = {
1307208,
},
["Desgarro de alma"] = {
1307315,
},
["Máscara de portavoz fantasma"] = {
1307334,
},
["Corte del ídolo de las fieras"] = {
1307400,
},
["Piedra Goaz"] = {
1307423,
1308528,
},
["Raíz de zarza"] = {
1307508,
},
["Estrella ardiente"] = {
1307509,
},
["Voluntad de ligarraíces"] = {
1307519,
},
["Devastación del cielo"] = {
1307696,
},
["Placa de guerra de la carga"] = {
1307760,
},
["Corteza de la escama"] = {
1307792,
},
["Luz en la oscuridad"] = {
1307940,
},
["Robo y Distracción 03 mejorados"] = {
1307943,
},
["Leotardos de sable de la noche"] = {
1308020,
},
["Acechador del bosque"] = {
1308022,
},
["Flor del alba"] = {
1308023,
},
["Semilla de la eternidad"] = {
1308118,
},
["Prisma de dualidad"] = {
1308128,
},
["Ajustador extravagante"] = {
1308178,
},
["Faja mecánica"] = {
1308179,
},
["Cordón destartalado"] = {
1308180,
},
["Correa dentada"] = {
1308182,
},
["Gafas flexibles"] = {
1308183,
},
["Gafas torcidas"] = {
1308184,
},
["Gafas trababotón"] = {
1308185,
},
["Gafas abolladas"] = {
1308186,
},
["Carne de garrapútrea maligna"] = {
1308246,
},
["Don de Cenarius"] = {
1308250,
},
["Invocar a Ardilla Ventarrosombra"] = {
1308283,
},
["Trotanieves"] = {
1308351,
1308352,
},
["Crear escrito de Dalaran"] = {
1308377,
},
["División"] = {
1308463,
},
["Frío intenso"] = {
1308511,
1308516,
},
["Guía de Ursoc"] = {
1308520,
},
["Sabiduría de Ursol"] = {
1308531,
},
["Espaldares de cimas quebradas"] = {
1308764,
},
["Guardiatalud"] = {
1308769,
1308770,
},
["Zancos de aguas tranquilas"] = {
1308816,
},
["Hexcalibur"] = {
1308843,
},
["Invocar a Gorgojo gordo y flojo"] = {
1308870,
},
["Limpieza de cintoneno"] = {
1308911,
},
["Cuidado maternal"] = {
1308917,
},
["Tótem de los ancianos"] = {
1308939,
},
["Púa Buriza-Do"] = {
1309005,
},
["Ídolo de la atracción primigenia"] = {
1309062,
},
["Mordefalla"] = {
1309191,
},
["Leozarpa cerúleo"] = {
1309208,
},
["Resistir al enraizamiento y frenado 10"] = {
1309230,
},
["Cubrepiernas de llamas reavivadas"] = {
1309241,
},
["Montura de dientes de sable celador negro"] = {
1309268,
},
["Montura de dientes de sable celador marrón"] = {
1309270,
},
["Montura de dientes de sable celador gris"] = {
1309271,
},
["Montura de dientes de sable celador blanco"] = {
1309272,
},
["!zedipaR¡"] = {
1309283,
},
["Avatar de venganza"] = {
1309318,
},
["Colmillo izquierdo de Umbrinoth"] = {
1309320,
},
["Colmillo derecho de Umbrinoth"] = {
1309322,
},
["Montura de demosaurio negro"] = {
1309346,
},
["Montura de demosaurio azul"] = {
1309347,
},
["Montura de demosaurio verde"] = {
1309348,
},
["Montura de demosaurio púrpura"] = {
1309349,
},
["Montura de demosaurio blanco"] = {
1309350,
},
["Armas de los renegados"] = {
1309369,
},
["Montura de alce de druida negro"] = {
1309377,
},
["Montura de alce de druida blanco"] = {
1309379,
},
["Montura de alce de druida verde"] = {
1309380,
},
["Montura de alce de druida gris"] = {
1309381,
},
["Acompañante leal de aventurero veterano"] = {
1309405,
},
["Antorcha del guardia nocturno"] = {
1309410,
},
["Invocar a Pachimari"] = {
1309420,
},
["Ira de la tierra"] = {
1309422,
},
["Cría de zancavientos"] = {
1309423,
},
["Invocar mascota de fúrbolg negro"] = {
1309436,
},
["Invocar mascota de fúrbolg marrón"] = {
1309437,
},
["Invocar mascota de fúrbolg gris"] = {
1309438,
},
["Invocar mascota de fúrbolg tostado"] = {
1309439,
},
["Invocar mascota de fúrbolg blanco"] = {
1309440,
},
["Garra de tormenta"] = {
1309442,
},
["Invocar mascota de ent púrpura"] = {
1309501,
},
["Invocar mascota de ent rojo"] = {
1309503,
},
["Invocar mascota de ent azul"] = {
1309504,
},
["Invocar mascota de ent gris"] = {
1309505,
},
["Invocar mascota de ent anaranjado"] = {
1309506,
},
["Invocar mascota de ent amarillo"] = {
1309507,
},
["Garra de invocamareas"] = {
1309539,
},
["Invocar cucaracha apestada"] = {
1309545,
},
["Invocar cucaracha de Entrañas"] = {
1309546,
},
["Invocar boa de la selva"] = {
1309547,
},
["Mandoble de las Dos Lunas"] = {
1309550,
},
["Pezullama escaldante"] = {
1309551,
},
["Pozo de viento shen'dorei"] = {
1309618,
},
["Talismán Rompellamas"] = {
1315878,
},
["Cartera de pociones"] = {
1309685,
},
["Invocar ardilla de suelo marrón"] = {
1309730,
},
["Invocar ardilla de suelo roja"] = {
1309736,
},
["Invocar conejo marrón"] = {
1309752,
},
["Confundir bestias"] = {
1309788,
},
["Velocidad de Krol'dok"] = {
1310015,
1319423,
1319426,
1319427,
},
["Hoja suelta de Talaclaros"] = {
1310168,
},
["Conjurar rifle"] = {
1310181,
},
["Embozo de Cuna del Invierno"] = {
1310655,
},
["Suero siseante"] = {
1310681,
},
["Velocidad de Hyjal"] = {
1311895,
},
["Explosión de forja"] = {
1312176,
},
["Piedra de hogar desmoronada"] = {
1312670,
},
["Poción de sanación restaurada"] = {
1312698,
},
["Poción de maná restaurada"] = {
1312702,
},
["Pan restaurador"] = {
1312719,
},
["Invocar cría de crocolisco"] = {
1312880,
},
["Fundir llave"] = {
1313374,
},
["Bala ardiente"] = {
1314040,
},
["Explosión de fuego"] = {
1314069,
1316039,
},
["Invocar prole de cóndor"] = {
1314120,
},
["Llama renaciente"] = {
1314412,
},
["Sello de rompededos"] = {
1314784,
},
["Aguijón de veneno"] = {
1314888,
},
["Faltriquera de aperitivos de Zarla"] = {
1315190,
1318104,
},
["Crear piedra de hogar Escarlata"] = {
1315213,
},
["Actualizar interacciones"] = {
1315226,
},
["Invocar prole de zancaalta"] = {
1315267,
},
["Toque de luna"] = {
1315339,
},
["Invocar minfernal"] = {
1315451,
},
["Embelesar"] = {
1315557,
},
["Grito de aullador"] = {
1330916,
},
["Hocico de narizpala de la suerte"] = {
1315844,
},
["Hueso de behemoth"] = {
1315849,
},
["Runa de perfección"] = {
1315969,
1315971,
1317443,
1317444,
},
["Embatido"] = {
1315972,
},
["Runa de deber"] = {
1315989,
1315990,
1317441,
1317442,
},
["Sello de asaltante"] = {
1316051,
1316052,
},
["Sello enriquecido"] = {
1316053,
1316054,
1318131,
1318132,
},
["Sello vudú Lanza Negra"] = {
1316055,
1316056,
1318124,
1318125,
},
["Sello de la suerte de voluntario"] = {
1316057,
1316058,
1318102,
1318103,
},
["Aumento de duración de Arrepentimiento"] = {
1316101,
},
["Tobillo cortado"] = {
1316346,
},
["Invocar minimula"] = {
1316778,
},
["Invocar lobo"] = {
1316847,
},
["Granada de mano sagrada"] = {
1317268,
},
["Bendecir granada"] = {
1317269,
},
["Granada sin santificar"] = {
1317270,
},
["Transmutar: legionita"] = {
1317279,
},
["El maestro de la arena"] = {
1317285,
},
["Forjagolpe"] = {
1317432,
},
["Minería cubierta de moco"] = {
1317446,
},
["Velocidad en pantano"] = {
1317486,
},
["Encender lámpara"] = {
1317605,
},
["Brújula de Smotts"] = {
1317740,
},
["Cartera de bombas de cobre"] = {
1317958,
},
["Cartera de bombas de bronce"] = {
1317959,
},
["Cartera de bombas de hierro"] = {
1317960,
},
["Cartera de bombas de hierro negro"] = {
1317961,
},
["Martillo de herrero quebrado"] = {
1317962,
},
["Martillo de herrero de mitril"] = {
1317963,
},
["Martillo de herrero de arcanita"] = {
1317964,
},
["Cartuchera de bombas pequeña"] = {
1318034,
},
["Cartuchera de bombas"] = {
1318062,
},
["Cartuchera de bombas grande"] = {
1318069,
},
["Bombas enormes"] = {
1318123,
},
["Sello de asaltante incansable"] = {
1318129,
1318130,
},
["Conmocionado"] = {
1318163,
},
["Calavera partida"] = {
1318178,
},
["Gran maestro de arena"] = {
1318318,
},
["Broche de Bosquerruna con aroma"] = {
1318323,
},
["Sello real de Eldre'Thalas"] = {
1318476,
1318477,
1318478,
1318479,
1318480,
},
["Emblema dracónico imbuido"] = {
1318931,
},
["Magnetita de contraataque"] = {
1318938,
},
["Amplitud de Puño Negro"] = {
1318944,
1318945,
},
["Golpe crítico aumentado 1 - Cuerpo a cuerpo y a distancia"] = {
1318954,
},
["Aumento en golpe crítico 1 - Hechizo"] = {
1318956,
},
["Pala de profanador"] = {
1319047,
},
["Traca de cohetes morados"] = {
1319160,
},
["Traca de cohetes blancos"] = {
1319161,
},
["Traca de cohetes amarillos"] = {
1319162,
},
["Traca de cohetes morados grandes"] = {
1319163,
},
["Traca de cohetes blancos grandes"] = {
1319164,
},
["Traca de cohetes amarillos grandes"] = {
1319165,
},
["Invocar a Cerracorvus"] = {
1319256,
},
["Pez coraza de placas"] = {
1319313,
},
["Motivado"] = {
1319421,
},
["Regalo misterioso festivo"] = {
1319453,
},
["Corazón floreciente"] = {
1320093,
},
["Rompediente"] = {
1320269,
},
["Collar de Cuerno Negro"] = {
1320330,
},
["Vientos del desierto"] = {
1320579,
},
["Liberar enjambre"] = {
1320658,
},
["Aumenta el combate feral"] = {
1320726,
},
["Invocar Engendro de Grubthor"] = {
1320758,
},
["Repara la lanza Atal'ai"] = {
1320864,
},
["Tirar corazón de cristal"] = {
1320898,
},
["Moneda de plata brillante"] = {
1321320,
},
["Forjafuego sagrado"] = {
1322218,
},
["Trituracuerpos"] = {
1322303,
},
["Vara para remover de Cocinitas"] = {
1322312,
},
["¡Qué bien!"] = {
1322587,
},
["Almuerzo de Kyle"] = {
1323075,
},
["Kill Credit"] = {
1325859,
},
["Resistir miedo 02"] = {
1324578,
},
["Robot de reparación portátil"] = {
1324661,
},
["Barrera desenterrada"] = {
1324686,
},
["Desencantador"] = {
1324981,
},
["Examina la tierra"] = {
1325180,
},
["Guantes de Poderío Sagrado"] = {
1330855,
},
["Forma mejorada"] = {
1325535,
},
["Fardo cegador"] = {
1326475,
},
["Elixir de intelecto ilimitado"] = {
1327736,
},
["Elixir de poder ilimitado"] = {
1327737,
},
["Elixir de sanación ilimitada"] = {
1327738,
},
["Elixir de rapidez ilimitada"] = {
1327751,
},
["Elixir de oportunidades ilimitadas"] = {
1327753,
},
["Pergamino de entereza ilimitada"] = {
1327754,
},
["Elixir de maná ilimitada"] = {
1328032,
},
["Elixir de crecimiento ilimitado"] = {
1328118,
},
["Pergamino de velocidad ilimitada"] = {
1328119,
},
["Elixir de experiencia ilimitada"] = {
1328127,
},
["Lanza polvo violeta"] = {
1328348,
},
["Encantar botas: velocidad"] = {
1328948,
},
["Camper's Lure"] = {
1331725,
},
["Invocar fuego fatuo shen'dorei"] = {
1313392,
},
["Arcanum de vinculación"] = {
1314331,
},
["Colocar empuñadura antigua"] = {
1314774,
},
["Espíritu de shen'dorei"] = {
1321504,
},
["Manada de lobos espectrales"] = {
1321233,
},
["Conjunto: Armadura de maestro del acero dorado"] = {
1323998,
},
["Rosi"] = {
1297823,
},
["Anciano floreciente"] = {
142880,
},
["Conjunto: Ropajes de pesca de Aguaserena"] = {
1236676,
},
["Tienda de aventurero"] = {
1325145,
},
["Tortuga marina verdeante"] = {
1321200,
},
["Branq'el"] = {
464808,
},
["Disfraz de marino de Theramore"] = {
1284543,
},
["Combinar insignias"] = {
1306734,
},
["Operativo de Alcaz"] = {
1306800,
},
["Roca más grande en la cara"] = {
1306816,
},
["Roca en la cara"] = {
1309967,
},
["Electrochoques por tierra"] = {
1311505,
},
["Agujero de gusano"] = {
1324635,
},
["Invocar a Azurky"] = {
1318286,
},
["Gallo carmesí"] = {
1321221,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
