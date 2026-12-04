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
["Prisa"] = {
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
},
["Invisibilidad inferior"] = {
66,
3680,
20408,
},
["Golpe heroico"] = {
25286,
},
["Inutilizar"] = {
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
1293790,
1298416,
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
["Detectar invisibilidad"] = {
132,
2970,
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
460342,
1299850,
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
["Invocar a esqueleto"] = {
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
["Onda de curación"] = {
332,
547,
913,
939,
959,
25357,
},
["Enredaderas"] = {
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
["Irritar"] = {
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
["Terremoto"] = {
1214278,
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
["Recuperar maná"] = {
437,
438,
2023,
11903,
17530,
17531,
21395,
21396,
},
["Poción de curación"] = {
439,
440,
441,
2024,
4042,
17534,
},
["Caballo marrón"] = {
458,
},
["Lobo gris"] = {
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
["Torpeza"] = {
5917,
},
["Deshacer maldición inferior"] = {
475,
},
["Escudo de Escarcha"] = {
476,
490,
6642,
},
["Elemental de Agua"] = {
481,
766,
},
["Desbloqueo de Khadgar"] = {
491,
857,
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
["Curar veneno"] = {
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
["Voluntad férrea"] = {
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
5697,
},
["Enfermedad de anulación"] = {
2871,
},
["Resistir Fuego"] = {
541,
},
["Custodia de Fuego"] = {
543,
},
["Caminar sobre el agua"] = {
546,
11319,
461120,
1299351,
},
["Veneno de anulación"] = {
550,
},
["Suprimir enfermedad"] = {
552,
},
["Viaje astral"] = {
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
["Gran lobo maderero"] = {
580,
},
["Lobo Invernal"] = {
581,
},
["Acometida"] = {
591,
598,
984,
1004,
6060,
},
["Conjurar comida"] = {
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
["Palabra de las Sombras: Dolor"] = {
589,
594,
970,
992,
2767,
},
["Rezo de curación"] = {
596,
996,
25316,
},
["Terror de fatalidad"] = {
603,
},
["Empapar magia"] = {
604,
},
["Control mental"] = {
605,
},
["Putrefacción mental"] = {
606,
},
["Acometida Sagrada"] = {
13519,
},
["Curación inferior"] = {
2052,
2053,
},
["Palabra de las Sombras: Torpeza"] = {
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
["Crear piedra superior de salud"] = {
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
["Desactivar"] = {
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
1292155,
1292158,
1293407,
1305398,
1312438,
},
["Piel de demonio"] = {
696,
},
["Invocar a diablillo"] = {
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
["Invocar a manáfago"] = {
8176,
8712,
8717,
},
["Crear piedra de alma"] = {
693,
},
["Invocar a abisario"] = {
1385,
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
461695,
1292152,
1293980,
1300753,
1322295,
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
["Invocar a súcubo"] = {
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
["Conjurar ágata de maná"] = {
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
8191,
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
["Trueno"] = {
926,
6343,
13532,
},
["Custodia Sagrada"] = {
936,
},
["Bomba mental"] = {
950,
},
["Viaje astral en grupo"] = {
967,
},
["Protección Sagrada"] = {
973,
},
["Protección de las Sombras"] = {
976,
},
["Terror de agonía"] = {
980,
1014,
6217,
},
["Palabra de las Sombras: Confunsión"] = {
1003,
3086,
},
["Amplificar magia"] = {
1008,
},
["Bendición de Protección"] = {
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
["Marca de lo salvaje"] = {
1126,
5232,
5234,
6756,
},
["Protección de cristal"] = {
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
["Huracán"] = {
1316319,
},
["Levitar"] = {
1706,
},
["Maldición de la lengua"] = {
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
["Aguijón de serpiente"] = {
25295,
},
["Resurrección"] = {
2006,
2010,
},
["Espíritu ancestral"] = {
2008,
},
["Curar"] = {
2054,
2055,
6063,
6064,
10577,
14053,
},
["Curación superior"] = {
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
["Congelación"] = {
18799,
27867,
},
["Explosión de Fuego"] = {
2136,
2137,
2138,
29644,
461896,
1314069,
1316039,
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
["Botas finas de cuero"] = {
2158,
},
["Chaleco blanco de cuero"] = {
2163,
},
["Guantes finos de cuero"] = {
2164,
},
["Túnica oscura de cuero"] = {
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
["Poción de rapidez"] = {
2335,
},
["Jarabe de lenguas"] = {
2336,
2365,
},
["Santuario"] = {
22850,
463105,
},
["Crear piedra de hechizos"] = {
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
["Toga roja de lino"] = {
2389,
},
["Toga de lana gris"] = {
2403,
},
["Pastel de hígado de dentosangre"] = {
2542,
},
["Estofado de Páramos de Poniente"] = {
2543,
},
["Pinza de cangrejo cocida"] = {
2545,
},
["Estofado de Crestagrana"] = {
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
["Filo cortante"] = {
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
["Peto de cobre rúnico"] = {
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
["Deshacer maldición"] = {
2782,
3750,
},
["Costillas de jabalí rociadas con cerveza"] = {
2795,
},
["Cólera sagrada"] = {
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
["Filo cortante II"] = {
2829,
},
["Filo cortante III"] = {
2830,
},
["+8 p. de armadura, +1 p. de aguante"] = {
2831,
},
["+16 armadura, +2 aguante"] = {
2832,
1254738,
},
["Complemento pesado para armadura"] = {
2833,
},
["Resistencia al Fuego"] = {
4057,
},
["Ahuyentar a no-muerto"] = {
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
["Maldición de Stalvan"] = {
13524,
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
["Poción menor de resistencia a la magia"] = {
3172,
},
["Poción de purificación de veneno"] = {
3174,
},
["Poción limitada de invulnerabilidad"] = {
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
["Puñal mortal de bronce"] = {
3295,
},
["Martillo de hierro poderoso"] = {
3297,
},
["Jubón anillado de cobre"] = {
3321,
},
["Guanteletes de cobre con gemas"] = {
3325,
},
["Sobrehombros de bronce bañados en plata"] = {
3330,
},
["Botas de hierro verde"] = {
3334,
},
["Guanteletes de hierro verde"] = {
3336,
},
["Látigo de llamas"] = {
27656,
},
["Invocar a grifo de montar"] = {
3363,
},
["Abriendo"] = {
3366,
6249,
6527,
6658,
6802,
8917,
10738,
21248,
21288,
463320,
1277271,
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
["Sopa de crocolisco"] = {
3373,
},
["Tortilla con un sabor curioso"] = {
3376,
},
["Pastel pegajoso de araña"] = {
3377,
},
["Vapulear"] = {
21919,
},
["Veneno corrosivo"] = {
13526,
1292657,
},
["Chuleta grande de oso"] = {
3397,
},
["Chuletillas de león picantes"] = {
3398,
},
["Chuletón de león suculento"] = {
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
["Destructor de hierro dorado"] = {
3495,
},
["Espada ancha de acero lunar"] = {
3496,
439128,
},
["Espada escarchada del tigre"] = {
3497,
},
["Hacha de hierro gigante"] = {
3498,
},
["Hacha creciente de las Sombras"] = {
3500,
},
["Toca de escamas doradas"] = {
3503,
},
["Hombreras de hierro verde"] = {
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
["Coraza de escamas doradas"] = {
3511,
},
["Botas de acero lustrosas"] = {
3513,
},
["Botas de escamas doradas"] = {
3515,
439122,
},
["Bendición de la fuente Sagrada"] = {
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
["Liberar pie de Maury"] = {
3670,
},
["Enfocando"] = {
3678,
},
["Sello de señalización"] = {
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
["Bolsa verde de lana"] = {
3758,
},
["Jubón de cuero del montañero"] = {
3762,
},
["Guantes oscuros de cuero"] = {
3765,
},
["Cinturón del montañero"] = {
3767,
},
["Hombreras oscuras de cuero"] = {
3769,
},
["Guantes primitivos"] = {
3771,
},
["Armadura verde de cuero"] = {
3772,
},
["Armadura del Guardián"] = {
3773,
},
["Cinturón del Guardián"] = {
3775,
},
["Brazales de cuero del Guardián"] = {
3777,
},
["Cinturón de cuero con gemas incrustadas"] = {
3778,
},
["Cinturón primitivo"] = {
3779,
},
["Nube de veneno"] = {
11790,
435169,
},
["Capa pesada de lana"] = {
3844,
},
["Botas rojas de lana"] = {
3847,
},
["hombreras reforzadas de lana"] = {
3849,
},
["Pantalones de fénix"] = {
3851,
},
["Guantes de seda azur"] = {
3854,
},
["Zapatillas de seda de araña"] = {
3856,
},
["Capucha del Encantador"] = {
3857,
},
["Caperuza de las Sombras"] = {
3858,
},
["Botas del encantador"] = {
3860,
439097,
},
["Capa gélida"] = {
3862,
},
["Cinturón de araña"] = {
3863,
},
["Cinturón de estrella"] = {
3864,
},
["Guantes de fénix"] = {
3868,
},
["Camisa amarillo brillante"] = {
3869,
},
["Camisa negra de seda"] = {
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
["Dinamita gruesa"] = {
4061,
},
["Muñeco-diana"] = {
4071,
},
["Carga pequeña de seforio"] = {
3933,
4056,
},
["Bomba grande de cobre"] = {
4065,
},
["Trabuco hecho con amor"] = {
3939,
},
["Gafas de las Sombras"] = {
3940,
},
["Bomba pequeña de bronce"] = {
4066,
},
["Deflector de llamas"] = {
3944,
},
["Dinamita pesada"] = {
4062,
},
["Bomba grande de bronce"] = {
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
["Monóculo del artesano"] = {
3966,
},
["Bomba grande de hierro"] = {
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
["Mirilla estándar"] = {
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
["Cobertura"] = {
4079,
},
["Alas de águila ratonera a la parrilla"] = {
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
["Desterrar exiliado de trueno"] = {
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
1278974,
},
["Purgar pozo Tronacuerno"] = {
4977,
},
["Purgar pozo Bravacrín"] = {
4978,
},
["Induciendo visión"] = {
4981,
},
["Hender pilar"] = {
4982,
},
["Purgación"] = {
4987,
},
["Disparar"] = {
1225481,
},
["Brebaje del trueno"] = {
5020,
},
["Brebaje trogg"] = {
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
["Absorber golpe"] = {
5102,
},
["Abriendo cofre del botín"] = {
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
["Revivir rata de excavación"] = {
5161,
},
["Recolectar huevo silítido"] = {
5166,
},
["Disfraz defias"] = {
5169,
},
["Cólera"] = {
5177,
5178,
5179,
5180,
6612,
6780,
9174,
18104,
},
["Toque curativo"] = {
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
["Grito de guerra"] = {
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
["Disfraz del Sindicato"] = {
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
["Tótem Corriente de sanación"] = {
8201,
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
["Mellar armadura"] = {
15280,
},
["Captar demonios"] = {
5500,
},
["Captar no-muertes"] = {
5502,
},
["Conjurar agua"] = {
5504,
5505,
5506,
6127,
},
["Inmune a raíces/cepos/aturdimiento"] = {
5579,
},
["Furia del Bogling"] = {
5665,
},
["Invocar a maderor"] = {
5666,
},
["Tótem Fuente de maná"] = {
24854,
1300667,
},
["Crear piedra de salud"] = {
5699,
6202,
},
["Piedra de salud"] = {
5720,
23472,
23473,
},
["Piedra superior de salud"] = {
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
["Poder Sagrado"] = {
1310077,
},
["Invocar a dientes de sable fantasma"] = {
6084,
},
["Ponche de raptor"] = {
6114,
},
["Gélido"] = {
16927,
},
["Custodia de Escarcha"] = {
28609,
},
["Visión lejana"] = {
6196,
},
["Custodia de las Sombras"] = {
6229,
28610,
},
["Incineración"] = {
6234,
},
["Forma del Acechalunas"] = {
6298,
},
["Cañón de Fuego"] = {
6250,
17199,
},
["Invocar cañón Escarlata"] = {
6251,
1300668,
},
["Piedra de salud menor"] = {
6262,
23468,
23469,
},
["Piedra inferior de salud"] = {
6263,
23470,
23471,
},
["Humus espeluznante"] = {
18289,
},
["Encantar: llamarada abrasadora"] = {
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
["Custodia de miedo"] = {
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
["Kebab de araña Kaldorei"] = {
6412,
},
["Sorpresa de escórpido"] = {
6413,
},
["Carne de kodo a la brasa"] = {
6414,
},
["Filete de pez furia"] = {
6415,
},
["Estofado de zancudo"] = {
6416,
},
["Estofado de ratas de excavación"] = {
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
["Detectar invisibilidad inferior"] = {
6512,
},
["Martillo iridiscente"] = {
6518,
},
["Abriendo cofre de Benedict"] = {
6529,
},
["Zurrar"] = {
13491,
},
["Revancha"] = {
25288,
},
["Gran furia"] = {
6613,
},
["Acción libre"] = {
6615,
},
["Poción de cólera"] = {
6617,
},
["Poción de gran furia"] = {
6618,
},
["Solta niebla tóxica"] = {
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
["Lobo funesto"] = {
6653,
},
["Lobo marrón"] = {
6654,
},
["Fuegos artificiales rojos"] = {
6668,
23066,
},
["Bolsa roja de lino"] = {
6686,
},
["Bolsa roja de lana"] = {
6688,
},
["Togas de Arcana"] = {
6692,
},
["Talega de seda verde"] = {
6693,
},
["Mochila negra de seda"] = {
6695,
},
["Cinturón de escamas de múrloc"] = {
6702,
},
["Peto de escamas de múrloc"] = {
6703,
},
["Armadura gruesa de múrloc"] = {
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
1293654,
},
["Seta envenenada"] = {
6727,
},
["Fiebre de grupo"] = {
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
["Invocar a suenanariz"] = {
6918,
},
["Bendición de Sacrificio"] = {
6940,
},
["Conexión con cámara gnoma"] = {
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
["Pantalones finos de cuero"] = {
7133,
},
["Leotardos primitivos"] = {
7149,
},
["Capa del Guardián"] = {
7153,
},
["Púa de devilsaurio"] = {
7211,
},
["Almeja gigante a la brasa"] = {
7213,
},
["Espuelas de mitril"] = {
9783,
9964,
},
["Pica de escudo de hierro"] = {
7216,
7221,
},
["Contrapeso arma"] = {
7218,
},
["Inmune a desarme"] = {
7219,
469348,
},
["Cadena arma"] = {
7220,
},
["Contrapeso de hierro"] = {
7222,
},
["Cadena de lucha de acero"] = {
7224,
},
["Protección al Fuego"] = {
7233,
12561,
17543,
29432,
},
["Protección contra las Sombras"] = {
7242,
17548,
},
["Protección a la Escarcha"] = {
7239,
17544,
},
["Protección contra lo Sagrado"] = {
7245,
17545,
},
["Protección contra la Naturaleza"] = {
7254,
17546,
},
["Poción de protección Sagrada"] = {
7255,
},
["Poción de protección de las Sombras"] = {
7256,
},
["Poción de Protección al Fuego"] = {
7257,
},
["Poción de Protección a la Escarcha"] = {
7258,
},
["Poción de protección de la naturaleza"] = {
7259,
},
["Sonar cuerno Maraudine"] = {
7285,
},
["Food (TEST)"] = {
7291,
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
["Encantar brazales: aguante menor"] = {
7418,
},
["Encantar torso: aguante menor"] = {
7420,
},
["Encantar pechera: absorción menor"] = {
7426,
},
["Encantar brazal: desvío menor"] = {
7428,
},
["Encantar torso: intelecto menor"] = {
7443,
},
["Imbuir pechera: espíritu menor"] = {
7451,
},
["Encantar capa: resistencia menor"] = {
7454,
},
["Encantar brazal: aguante menor"] = {
7457,
},
["Espíritu aumentado 05"] = {
7499,
},
["Jubón rojo de lino"] = {
7629,
},
["Jubón azul de lino"] = {
7630,
},
["Toga azul de lino"] = {
7633,
},
["Toga verde de lana"] = {
7636,
},
["Bata azul"] = {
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
468168,
468170,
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
["Encantar torso: aguante inferior"] = {
7748,
},
["Pececito brillante"] = {
7751,
},
["Caballa de piel escurridiza"] = {
7752,
},
["Pargo de lodo boquilargo"] = {
7753,
},
["Delicia de merluza del Loch"] = {
7754,
},
["Siluro mostacherizo"] = {
7755,
},
["Encantar brazal: espíritu menor"] = {
7766,
},
["Encantar capa: protección menor"] = {
7771,
},
["Encantar torso: intelecto inferior"] = {
7776,
},
["Encantar brazal: agilidad menor"] = {
7779,
},
["Encantar brazal: fuerza menor"] = {
7782,
},
["Encantar arma: bestiacida menor"] = {
7786,
},
["Encantar arma: golpear menor"] = {
7788,
},
["Encantar arma 2M: intelecto inferior"] = {
7793,
},
["Látigo doloroso"] = {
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
["Encantar torso: aguante"] = {
7857,
},
["Encantar brazal: espíritu inferior"] = {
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
["Camisa azul estilosa"] = {
7892,
},
["Camisa verde estilosa"] = {
7893,
},
["Capturar espíritu"] = {
7914,
},
["Experto en primeros auxilios"] = {
19903,
},
["Vendaje pesado de seda"] = {
7929,
},
["Antídoto"] = {
7932,
},
["Antídoto fuerte"] = {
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
["Dejando colgante"] = {
8001,
},
["Onda inferior de curación"] = {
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
["Adorno brillante"] = {
8087,
},
["Reptanoches"] = {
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
["Tótem Piel de piedra"] = {
8199,
},
["Mirada de sapta"] = {
8202,
8898,
8899,
8900,
},
["Ensanchar"] = {
8212,
},
["Delicia de pez descarriado sabrosa"] = {
8213,
},
["Delicia sobrosa retorcida"] = {
8238,
},
["Elixir de crecimiento gigante"] = {
8240,
},
["Maldición vudú"] = {
8277,
},
["Detección de sigilo"] = {
12608,
},
["Orden de sonar la nariz"] = {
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
["Jubón de brillo lunar"] = {
8322,
},
["Ilusión permanente ÉL cazador"] = {
8324,
},
["Dinamita Ez-Thro"] = {
8331,
8339,
23000,
},
["Defibrilar"] = {
8342,
22999,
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
["Ilusión permanente cría dormida"] = {
8360,
},
["Anillas de Forjaz"] = {
8366,
},
["Peto de Forjaz"] = {
8367,
},
["Guanteletes de Forjaz"] = {
8368,
},
["QAEnchant Gloves +5 Mining"] = {
8375,
},
["Sable de Hielo a rayas"] = {
8394,
},
["Raptor esmeralda"] = {
8395,
},
["Luz de Uther"] = {
8397,
},
["Abriendo caja de seguridad"] = {
8517,
},
["Lentes de pesca acuadinámicas"] = {
8532,
},
["Símbolo de la vida"] = {
8593,
},
["Huevo cocido con hierbas"] = {
8604,
},
["Carne de oso"] = {
8607,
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
["Descorazonado"] = {
8690,
},
["Veneno de aturdimiento mental II"] = {
8693,
},
["Velocidad de nado 15"] = {
8747,
},
["Botas de la oscuridad"] = {
8778,
},
["Mano de la oscuridad"] = {
8780,
},
["Guantes de la fe verdadera"] = {
8782,
},
["Armadura verde de seda"] = {
8784,
},
["Capa de seda azur"] = {
8786,
},
["Capa carmesí de seda"] = {
8789,
},
["Sobrehombros de seda carmesí"] = {
8793,
},
["Hombreras azur"] = {
8795,
},
["Cinturón de seda terránea"] = {
8797,
439091,
},
["Toga carmesí de seda"] = {
8802,
},
["Tótem gracia del aire"] = {
25359,
},
["Tibia curva"] = {
8856,
},
["Botas cohete goblin"] = {
8892,
8895,
},
["Purgación Sagrada"] = {
8913,
},
["Llenar frasco de Jennea"] = {
8919,
},
["Fuegolunar"] = {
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
["Capa negra de cría"] = {
9070,
},
["Guantes de cría de dragón rojo"] = {
9072,
},
["Salva de descarga de las Sombras"] = {
1314274,
},
["Crear arca de contención"] = {
9082,
},
["Gusano carnívoro"] = {
9092,
},
["Cántico de manifestación"] = {
9095,
},
["Ganzúa 5"] = {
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
["Autocuración"] = {
9163,
},
["Levantar sello"] = {
9172,
},
["Velocidad en carrera"] = {
9175,
},
["Hendida Sagrada"] = {
9176,
},
["Leotardos de cuero oscuros"] = {
9195,
},
["Armadura de cría verde"] = {
9197,
},
["Brazales de cría verde"] = {
9202,
},
["Botas oscuras"] = {
9207,
},
["Botas veloces"] = {
9208,
},
["Reponer maná I"] = {
9252,
},
["Mando universal gnómico"] = {
9269,
},
["Cables resucitadores goblin"] = {
9273,
23078,
},
["Colocando trampa para osos"] = {
9437,
},
["Energía restauradora"] = {
9512,
},
["Te de cardo"] = {
9513,
},
["Invocar a sabueso"] = {
9515,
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
["Canización de taumaturgia"] = {
9712,
},
["Inmune a raíces"] = {
9774,
},
["Prec sw Autocuración 22"] = {
9778,
},
["Punta de escudo de mitril"] = {
9781,
9939,
},
["Toxicidad"] = {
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
["Filo cortante IV"] = {
9900,
},
["Mejorar arma roma IV"] = {
9903,
},
["Pantalones pesados de mitril"] = {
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
["Guantes de mitril ornamentados"] = {
9950,
},
["Hombreras de mitril ornamentado"] = {
9952,
},
["Leotardos de guerra orcos"] = {
9957,
},
["Hombreras de placas de mitril"] = {
9966,
},
["Yelmo pesado de mitril"] = {
9970,
},
["Peto de mitril ornamentado"] = {
9972,
},
["Polly come a G.E.A.Q."] = {
9976,
},
["Botas de mitril ornamentadas"] = {
9979,
},
["Yelmo de mitril ornamentado"] = {
9980,
},
["Hacha azul reluciente"] = {
9995,
},
["Filo perverso de mitril"] = {
9997,
},
["Cura del toque de Zanzil"] = {
10723,
},
["Estocada atontadora de mitril"] = {
10005,
},
["Martillo de mitril rúnico"] = {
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
["Complemento grueso para armadura"] = {
10344,
},
["Piel de basilisco"] = {
10351,
},
["Efecto de galleta de Scooby"] = {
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
["Hilandera de sacrificios"] = {
10459,
},
["Sombrero de cuero cómodo"] = {
10490,
},
["Guantes de escamas de tortuga"] = {
10509,
439118,
},
["Hombreras Nochefugaz"] = {
10516,
},
["Toga de gran vudú"] = {
10520,
439108,
},
["Coraza de escórpido resistente"] = {
10525,
},
["Hombreras de cuero salvaje"] = {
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
["Yelmo de cuero salvaje"] = {
10546,
},
["Capa Nochefugaz"] = {
10550,
},
["Botas de escórpido resistentes"] = {
10554,
},
["Pantalones de gran vudú  "] = {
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
["Liberar zarpa de cólera"] = {
10617,
},
["Protección elemental"] = {
10618,
},
["Yelmo de Cabezalobo"] = {
17768,
},
["Cólera de los tiempos"] = {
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
["Invocar a rex córnico"] = {
10674,
},
["Invocar a Maine Coon"] = {
10675,
},
["Invocar felino naranja"] = {
10676,
},
["Invocar a Siamés"] = {
10677,
},
["Invocar a felino plateado"] = {
10678,
},
["Invocar a gatito blanco"] = {
10679,
},
["Invocar a Cockatiel"] = {
10680,
},
["Invocar a papagayo Hyacinth"] = {
10682,
},
["Invocar a guacamayo de alas verdes"] = {
10683,
},
["Invocar a Senegal"] = {
10684,
},
["Invocar a Ancona"] = {
10685,
},
["Invocar a Cockroach"] = {
10688,
},
["Mente infalible"] = {
10692,
},
["Dominio espiritual"] = {
10693,
},
["Invocar a crío oscura"] = {
10695,
},
["Invocar a cría azur"] = {
10696,
},
["Invocar cría carmansí"] = {
10697,
},
["Invocar a cría esmeralda"] = {
10698,
},
["Invocar a cría de bonce"] = {
10699,
},
["Invocar a rana maderera"] = {
10703,
},
["Invocar a rana de árbol"] = {
10704,
},
["Invocar a aguila lechuáguila"] = {
10705,
},
["Invocar lechuhalcón"] = {
10706,
},
["Invocar a gran cornolechuza"] = {
10707,
},
["Invocar a perro de pradera"] = {
10709,
},
["Invocar a conejo Pataneve"] = {
10711,
},
["Invocar liebre ártica"] = {
10712,
},
["Invocar serpiente reina negra"] = {
10714,
},
["Invocar a serpiente marrón"] = {
10716,
},
["Invocar a serpiente carmesí"] = {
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
["Sable de Hielo moteado"] = {
10789,
},
["Tigre"] = {
10790,
},
["Pantera moteada"] = {
10792,
},
["Sable de la Nche a rayas"] = {
10793,
},
["Raptor de marfil"] = {
10795,
17450,
},
["Raptor de turquesa"] = {
10796,
},
["Raptor obsidiano"] = {
10798,
},
["Raptor violeta"] = {
10799,
},
["Explosión Arcana"] = {
18091,
20883,
},
["Vendaje de tejido mágico"] = {
10840,
},
["Sales aromáticas potentes"] = {
10844,
10850,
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
["Alcohol débil"] = {
11007,
},
["Alcohol estándar"] = {
11008,
},
["Alcohol fuerte"] = {
11009,
},
["Guardia de Zum'rah"] = {
1294255,
},
["Ola explosiva"] = {
13018,
},
["Invocar martillo de herrería"] = {
11209,
},
["Protección Arcana"] = {
17549,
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
["Regalo de Arthas"] = {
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
["Crear maza de Zul'Farrak"] = {
11435,
},
["Abriendo arca"] = {
11437,
},
["Unir pedazos del mapa"] = {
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
["Cilindro incrustado de mitril"] = {
11454,
},
["Gasolina de cohete goblin"] = {
11456,
},
["Piedra de filósofo"] = {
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
["Tintura fantasmal"] = {
11473,
},
["Elixir de poder de las sombras"] = {
11476,
},
["Transmutar: hierro a oro"] = {
11479,
},
["Transmutar: mitril a veraplata"] = {
11480,
},
["Vaciar ampolla"] = {
11513,
},
["Abriendo caja fuerte"] = {
11535,
},
["Cargar Bastón de Equinex"] = {
11537,
},
["Fuego artificial azul"] = {
11540,
23067,
},
["Fuegos artificiales verdes"] = {
11541,
23068,
},
["Racha de fuegos artificales rojos"] = {
11542,
},
["Fuegos artificiales rojos, blanco sy azules"] = {
11543,
},
["Fuegos artificiales rosas y amarillos"] = {
11544,
},
["Lanza de Nimboya"] = {
11547,
},
["Invocar al Dios araña"] = {
11548,
},
["Cámara de tortuga Gammerita"] = {
11610,
},
["Alcohol potente"] = {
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
["Abriendo caja"] = {
11792,
},
["Reactivador de gigaflujo electromagnético"] = {
11826,
},
["Invocar a Edana Garraodio"] = {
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
["Capturar gigante de la montaña"] = {
11889,
},
["Reparar la Espada de los héroes"] = {
11923,
},
["Socavar"] = {
462178,
},
["Detectar Ghaz'ridian"] = {
11992,
},
["Sombrero del almirante"] = {
12022,
12081,
},
["Poder Arcano"] = {
430952,
},
["Kilt colorido"] = {
12047,
},
["Jubón de tejido mágico rojo"] = {
12056,
},
["Máscara blanca de bandido"] = {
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
["Camisa naranja marcial"] = {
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
["Hombreras de paño tormentoso"] = {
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
["Chaqueta der esmoquin"] = {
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
["Invocar a gallina mecánica"] = {
12243,
},
["Extinguir llama eterna"] = {
12253,
},
["Garganta de Fuego"] = {
12257,
29388,
},
["Leotardos de bronce plateadas"] = {
12259,
},
["Señal de bengala de Xiggs"] = {
12283,
},
["Seccionar mejorado"] = {
24428,
},
["Equipo de dibujo"] = {
12304,
},
["Despertar al Rompealmas"] = {
12346,
},
["Ataque arrasador"] = {
12347,
},
["Detección de sigilo 15"] = {
12418,
},
["Dinamita pura"] = {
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
["Llamas de Retribución"] = {
12534,
},
["Bomba altamente explosiva"] = {
12543,
},
["El grande"] = {
12562,
12754,
},
["Gafas Brillojo"] = {
12587,
},
["Ultragafas Ojodegato"] = {
12607,
},
["Rifle pesado de mitril"] = {
12614,
},
["Gafas hechizorosas extremas"] = {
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
["Invocar a espíritu estridador"] = {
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
["Casco goblin de construcción"] = {
12718,
},
["Llenar el huevo de Hakkar"] = {
12735,
},
["Dispensador de bombas goblin"] = {
12755,
1317483,
},
["Casco cohete goblin"] = {
12758,
},
["Rayo mortal gnomo"] = {
12759,
13278,
},
["Carga zapadora goblin"] = {
12760,
13241,
},
["Nube de esencia encadenada"] = {
12766,
},
["Obteniendo muestra de la poza de las mareas #1"] = {
12802,
},
["Obteniendo muestra de la poza de las mareas #2"] = {
12805,
},
["Obteniendo muestra de la poza de las mareas #3"] = {
12806,
},
["Obteniendo muestra de la poza de las mareas #4"] = {
12808,
},
["Liberar a los canes"] = {
12851,
},
["Visión a distancia"] = {
12883,
25247,
},
["Gafas gnomas"] = {
12897,
},
["Rayo encogedor gnomo"] = {
12899,
},
["Proyector redomático gnomo"] = {
12902,
},
["Cinturón gnomo de prevención de daños"] = {
12903,
},
["Botas cohete gnomas"] = {
12905,
13141,
},
["Gallo de batalla gnómico"] = {
12906,
23133,
1317479,
},
["Gorra de control mental gnoma"] = {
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
["Rayo encogedor"] = {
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
},
["Envenenar herida"] = {
13219,
13225,
13226,
13227,
},
["Cinturón de prevención de daños"] = {
13234,
},
["Embestida imprudente"] = {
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
["Abriendo arca de reliquias"] = {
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
["Espada aullante"] = {
13490,
},
["Esencia astral superior"] = {
13497,
},
["Esencia astral inferior"] = {
13498,
},
["Encantar brazal: aguante inferior"] = {
13501,
},
["Encantar arma: golpear inferior"] = {
13503,
},
["Encantar capa: resistencia a las sombras inferior"] = {
13522,
},
["Poder deteriorado"] = {
13528,
},
["Encantar arma 2M: impacto inferior"] = {
13529,
},
["Encantar brazal: fuerza inferior"] = {
13536,
},
["Encantar pechera: absorción inferior"] = {
13538,
},
["Invocar a gallina de corral"] = {
13548,
},
["Abriendo arca oscura"] = {
13564,
},
["Abriendo caja fuerte segura"] = {
13565,
},
["Muñeco activador"] = {
463529,
},
["Velocidad de montura"] = {
13587,
1314065,
1315778,
},
["Encantar torso: intelecto"] = {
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
["Encantar brazal: intelecto inferior"] = {
13622,
},
["Encantar pechera: estadísticas menores"] = {
13626,
},
["Peleando"] = {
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
["Encantar torso: aguante superior"] = {
13640,
},
["Encantar brazal: espíritu"] = {
13642,
},
["Encantar botas: aguante inferior"] = {
13644,
},
["Encantar brazal: desvío inferior"] = {
13646,
},
["Encantar brazal: aguante"] = {
13648,
},
["Encantar arma: bestiacida inferior"] = {
13653,
},
["Encantar arma: mataelementales inferior"] = {
13655,
},
["Encantar capa: resistencia al Fuego"] = {
13657,
},
["Encantar escudo: espíritu"] = {
13659,
},
["Encantar brazal: fuerza"] = {
13661,
},
["Encantar torso: intelecto superior"] = {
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
["Crear churumbele manual"] = {
13714,
14199,
},
["Esencia superior infernal"] = {
13739,
},
["Esencia inferior infernal"] = {
13740,
},
["Emblema ardiente"] = {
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
["Encantar brazal: intelecto"] = {
13822,
},
["Encantar botas: aguante"] = {
13836,
},
["Encantar guantes: minería avanzada"] = {
13841,
},
["Encantar brazal: espíritu superior"] = {
13846,
},
["Encantar torso: aguante excelente"] = {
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
["Encantar arma: arma abrasadora"] = {
13898,
},
["Encantar escudo: espíritu superior"] = {
13905,
},
["Encantar arma: matanza de demonios"] = {
13915,
},
["Encantar torso: intelecto excelente"] = {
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
["Encantar brazal: fuerza superior"] = {
13939,
},
["Encantar pechera: estadísticas"] = {
13941,
},
["Encantar arma: golpear superior"] = {
13943,
},
["Encantar brazal: aguante superior"] = {
13945,
},
["Encantar guantes: equitación"] = {
13947,
},
["Encantar guantes: velocidad menor"] = {
13948,
},
["Carga electroestática"] = {
13959,
},
["Invocar a Aquementas"] = {
13978,
},
["Esencia abrasadora de Bael'Gar"] = {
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
1293653,
},
["Abriendo caja fuerte secreta"] = {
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
["Poder de la palabra mejorado: escudo"] = {
24191,
},
["Irradior pétalo de sangre"] = {
14806,
},
["Lanzar cerveza Hierro Negro"] = {
14814,
},
["Llenar ampolla de Nagmara"] = {
14929,
},
["Vigor"] = {
21975,
},
["Invocar a los espíritus ancestrales"] = {
15033,
},
["Invocar bomba"] = {
15048,
},
["Invocar a robot"] = {
15049,
},
["Juego de parches mecánicos"] = {
15057,
},
["Crear PX83-Enigmatrón"] = {
15066,
},
["Invocar a duendecejo dardo"] = {
15067,
},
["Dejar restos de trillanodonte"] = {
15118,
},
["Untar glándula de seducción"] = {
15119,
},
["Recuperar cristal"] = {
15229,
},
["Fuerza de cristal"] = {
15231,
},
["Custodia de cristal"] = {
15233,
},
["Rendimiento de cristal"] = {
15235,
},
["Carga de cristal"] = {
15239,
},
["Abriendo puerta de taberna"] = {
15276,
},
["Aguja de cristal"] = {
15279,
},
["Pulverizador Hierro Negro"] = {
15292,
},
["Mallas Hierro Negro"] = {
15293,
},
["Hendedor Hierro Negro"] = {
15294,
},
["Hombreras Hierro Negro"] = {
15295,
},
["Armadura de placas Hierro Negro"] = {
15296,
},
["DEBUG Crear manual de churumbele"] = {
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
["Fuerza de la voluntad"] = {
15594,
},
["Corazón fumeante de la montaña"] = {
15596,
},
["Mano de justicia"] = {
15600,
},
["Espada del Lord General"] = {
15602,
},
["Segundo viento"] = {
15604,
},
["Colocar cebo"] = {
15627,
},
["Bombardeo de mascota"] = {
15628,
},
["Humillo"] = {
15633,
},
["Ráfaga de sabiduría"] = {
15646,
},
["Invocar a gatito común"] = {
15647,
},
["Invocar a gatito corrupto"] = {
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
["Tubérculo blancoria"] = {
15700,
},
["Hálito de dragón de la noche"] = {
15701,
},
["Bumerán de Linken"] = {
15712,
},
["Congelar huevo grajero"] = {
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
["Chili de aliento de dragón"] = {
15852,
15906,
},
["Filete de lobo magro"] = {
15853,
},
["Raptor a la brasa"] = {
15855,
},
["Costillas de lobo cocidas"] = {
15856,
},
["Estofado de la selva"] = {
15861,
},
["Sorpresa de carroña"] = {
15863,
},
["Guisado misterioso"] = {
15865,
},
["Estofado pesado de kodo"] = {
15910,
},
["cangrejo al chili picante"] = {
15915,
},
["Mezcolanza de mosntruo"] = {
15933,
},
["Ala crocante de murciélago"] = {
15935,
},
["Recolectar huevo grajero"] = {
15958,
},
["Espada dorada punzante"] = {
15973,
},
["Pinchar"] = {
1314305,
1318250,
},
["Capturar cachorro de lupo"] = {
15998,
},
["Invocar a mascolupo"] = {
15999,
},
["Draco-encarcenadora 900"] = {
16007,
},
["Congelar huevo grajero: prototipo"] = {
16028,
},
["Liberar moco corrupto"] = {
16031,
},
["Dominio del alma"] = {
16053,
},
["Sable de la noche"] = {
16055,
},
["Sable de hielo"] = {
16056,
},
["Dejar sello sin forjar"] = {
16057,
},
["Leopardo primigenio"] = {
16058,
},
["Dientes de sable pardo"] = {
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
["Filo cortante V"] = {
16138,
},
["Purificación"] = {
17550,
450105,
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
["Ámbar Juju"] = {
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
["Invocar a telabrasada"] = {
16450,
},
["Explosión punzante"] = {
16454,
},
["Regalo de piedra"] = {
16470,
},
["Dolor entumecerdor"] = {
16528,
},
["Saco venenoso inmaduro"] = {
16537,
},
["Huesopúa"] = {
16550,
},
["Paliza"] = {
16551,
},
["Cólera llameante"] = {
16559,
},
["Elixir Tragonublo"] = {
16589,
},
["Shahram"] = {
16602,
},
["Demodesvío"] = {
16603,
},
["Peto demonoforjado"] = {
16611,
16667,
},
["Desplazar fisura temporal"] = {
16613,
},
["Golpe de relámpago"] = {
23686,
},
["Añadir daño por relámpagos: arma 03"] = {
16615,
},
["Prec de Autoinvulnerabilidad"] = {
16620,
},
["Mejorar arma roma V"] = {
16622,
},
["Punta de escudo de torio"] = {
16623,
16651,
},
["Capturar espíritu de manáfago"] = {
16627,
},
["Capturar espíritu infernal"] = {
16628,
},
["Empapador afinado"] = {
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
["Hombreras imperiales de placas"] = {
16646,
},
["Cinturón imperial de placas"] = {
16647,
},
["Peto radiante"] = {
16648,
},
["Brazales imperiales de placas"] = {
16649,
},
["Malla espinavestre"] = {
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
["Guanteletes abrasadores de placas"] = {
16655,
},
["Botas radiantes"] = {
16656,
},
["Botas imperiales de placas"] = {
16657,
},
["Yelmo imperial de placas"] = {
16658,
},
["Aro radiante"] = {
16659,
},
["Hombreras Albar"] = {
16660,
},
["Guanteletes de tormenta"] = {
16661,
},
["Leotardos de torio"] = {
16662,
},
["Pechera imperial de placas"] = {
16663,
},
["Sobrehombros rúnicos de placas"] = {
16664,
},
["Botas de chapa rúnica"] = {
16665,
},
["Runa demoníaca"] = {
16666,
},
["Yelmo Almablanca"] = {
16724,
},
["Leotardos radiantes"] = {
16725,
},
["Yelmo de chapa rúnica"] = {
16726,
},
["Yelmo del Gran Jefe"] = {
16728,
},
["Yelmo Corazón de león"] = {
16729,
},
["Leotardos imperiales de placas"] = {
16730,
},
["Peto rúnico"] = {
16731,
},
["Leotardos de chapa rúnica"] = {
16732,
},
["Orbe de la decepción"] = {
16739,
},
["Guanteletes de fortaleza"] = {
16741,
},
["Yelmo de torio encantado"] = {
16742,
},
["Leotardos de torio encantado"] = {
16744,
},
["Peto de torio encantado"] = {
16745,
},
["Malla invulnerable"] = {
16746,
},
["Combinando talismanes"] = {
16781,
},
["Invocar a Vergonzoso-Rotam"] = {
16796,
},
["Cólera mejorada"] = {
436287,
1248996,
},
["Fuegolunar mejorado"] = {
28854,
},
["Maldición leñogris"] = {
16871,
},
["Ventajas de banda"] = {
16872,
},
["Elixir superior Arcano"] = {
17539,
17573,
},
["Llamarada"] = {
16898,
},
["Fuerza de campeón"] = {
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
["Tallado Maderagria"] = {
16965,
},
["Martillo incrustado de torio"] = {
16967,
},
["Hacha de mano ornamentado"] = {
16969,
},
["Frontera del Alba"] = {
16970,
},
["Hacha de batalla enorme de torio"] = {
16971,
},
["Martillo de batalla encantado"] = {
16973,
},
["Estocada ardiente"] = {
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
["Garra sangrienta"] = {
16986,
},
["Lanza Negra"] = {
16987,
},
["Martillo de los Titanes"] = {
16988,
},
["Colocando estandarte"] = {
16989,
},
["Campeona de arcanita"] = {
16990,
},
["Aniquilador"] = {
16991,
},
["Guardia de Escarcha"] = {
16992,
},
["Martillo de tormenta obra maestra"] = {
16993,
},
["Segadora de arcanita"] = {
16994,
},
["Buscacorazones"] = {
16995,
},
["Polvo de incenciaria"] = {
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
["Colocando antorcha de almenara"] = {
17016,
},
["Piroagua de los Nevada"] = {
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
["Cogiendo muestra de poza de la luna"] = {
17161,
},
["Liberar al yeti de Umi"] = {
17166,
},
["Disparo de las Sombras"] = {
29641,
},
["Llave de jaula de pantera"] = {
17176,
},
["Favor vital"] = {
17179,
},
["Transmutar: arcanita"] = {
17187,
},
["Sauce envolvente"] = {
17196,
},
["Sable de Hielo de la Cuna del Invierno"] = {
17229,
},
["Sobrecrecimiento"] = {
446395,
},
["Marca de Señor de los dragones"] = {
17252,
},
["Test calavera fétida"] = {
17271,
},
["Corazón de la Escala"] = {
17275,
},
["Fuego de cañón"] = {
1233908,
},
["Encendedor de Smokey"] = {
17283,
},
["Agua Sagrada de Stratholme"] = {
17291,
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
["Alba Argenta"] = {
17350,
},
["Vengador Argenta"] = {
17352,
},
["Racha de Egan"] = {
17368,
},
["Abriendo buzón de Stratholme"] = {
17432,
},
["Círculo de la llama"] = {
17447,
462858,
},
["Testamento"] = {
17448,
},
["Mecazancudo despintado"] = {
17454,
},
["Mecazancudo morado"] = {
17455,
},
["Mecazancudo rojo y azul"] = {
17456,
},
["Mecazancudo verde fluorescente"] = {
17458,
},
["Mecazancudo azul de hielo"] = {
17459,
},
["Carnero de Escarcha"] = {
17460,
},
["Caballo rojo esquelético"] = {
17462,
},
["Caballo esquelético azul"] = {
17463,
},
["Caballo esquelético marrón"] = {
17464,
},
["Corcel de guerra esquelético verde"] = {
17465,
},
["Aura profana"] = {
17625,
},
["Pez mascota"] = {
17468,
},
["Piedra de mascota"] = {
17469,
},
["Levantar a los muertos"] = {
1259093,
},
["Buscar fragmento de reliquia"] = {
17474,
},
["Destrero de la muerte de Osahendido"] = {
17481,
},
["Estigma Forjatesta"] = {
17484,
},
["Emblema de castigo"] = {
17495,
},
["Embate Malown"] = {
17500,
},
["Mano de Timmy"] = {
17505,
},
["Quebrador de almas"] = {
17506,
},
["Piccolo de la llama ardiente"] = {
18400,
},
["Furia poderosa"] = {
17528,
},
["Elixir de los sabios"] = {
17535,
17555,
1250787,
1250941,
},
["Kerlonian despierto"] = {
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
["Petrescudo superior"] = {
17540,
},
["Poción de furia poderosa"] = {
17552,
},
["Poción excelente de maná"] = {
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
["Invocar a loro de sangre"] = {
17567,
},
["Poción de escudo de piedra superior"] = {
17570,
},
["Poción de purificación"] = {
17572,
},
["Poción superior de protección de Fuego"] = {
17574,
},
["Poción superior de protección a la Escarcha"] = {
17575,
},
["Poción superior de protección a la Naturaleza"] = {
17576,
},
["Poción superior de protección Arcana"] = {
17577,
},
["Poción superior de protección a las Sombras"] = {
17578,
},
["Poción superior de protección Sagrada"] = {
17579,
},
["poción sublime de maná"] = {
17580,
},
["Piedra de alquimista"] = {
17619,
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
["Piedra del alquimista"] = {
17632,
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
["Lamento de alma en pena"] = {
17639,
},
["Comisión del Alba Argenta"] = {
17670,
},
["Invocar a panda"] = {
17707,
330659,
1310331,
},
["Invocar a Diablo"] = {
17708,
1310329,
},
["Invocar a Zergling"] = {
17709,
},
["Curación con piedra de vida"] = {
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
["Consumir sombras"] = {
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
["Galleta enriquecida de maná"] = {
18071,
},
["Ocaso"] = {
23653,
},
["Fruta del sol bendita"] = {
18124,
},
["Guardia de las Sombras"] = {
28165,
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
["Vigorpez brilloso cocinado"] = {
18239,
},
["Calamar asado"] = {
18240,
},
["Filete de Agallarroja"] = {
18241,
},
["Perca ahumada"] = {
18242,
},
["Sopa de pargo nocturno"] = {
18243,
},
["Salmón solescamas salvaje"] = {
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
["Embestida del director"] = {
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
["Curar mascota"] = {
18386,
},
["Desvanecimiento rápido"] = {
18388,
},
["Túnica tejescarcha"] = {
18403,
},
["Toga tejescarcha"] = {
18404,
},
["Bolsa de paño rúnico"] = {
18405,
},
["Toga de paño rúnico"] = {
18406,
},
["Túnica de paño rúnico"] = {
18407,
},
["Jubón de paño cenizo"] = {
18408,
},
["Capa de paño rúnico"] = {
18409,
},
["Cinturón telafantasma"] = {
18410,
},
["Guantes tejescarcha"] = {
18411,
},
["Guantes de paño cenizo"] = {
18412,
},
["Guantes telafantasma"] = {
18413,
},
["Toga de paño brillante"] = {
18414,
},
["Guantes de paño brillante"] = {
18415,
},
["Jubón telafantasma"] = {
18416,
},
["Guantes de paño rúnico"] = {
18417,
},
["Capa de paño cenizo"] = {
18418,
},
["Pantalones de tela de inferi"] = {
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
["Pantalones tejescarcha"] = {
18424,
},
["Pantalones de paño cenizo"] = {
18434,
},
["Toga de la noche Invernal"] = {
18436,
},
["Botas de tela de inferi"] = {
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
["Pantalones telafantasma"] = {
18441,
},
["Capucha de tela de inferi"] = {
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
["Hombreras de tela lunar"] = {
18448,
},
["Hombreras de paño rúnico"] = {
18449,
},
["Turbante de tejido zahorí"] = {
18450,
},
["Toga de tela de inferi"] = {
18451,
},
["Aro de tela lunar"] = {
18452,
},
["Hombreras de tela de inferi"] = {
18453,
},
["Guantes de maestría en hechizos"] = {
18454,
},
["Bolsa sin fondo"] = {
18455,
463972,
},
["Vestimentas de la fe verdadera"] = {
18456,
},
["Toga del archimago"] = {
18457,
},
["Toga del vacío"] = {
18458,
},
["Ritual de condena"] = {
18540,
},
["Púa de demonio"] = {
18559,
},
["Tela lunar"] = {
18560,
},
["Dolencia debilitadora"] = {
18633,
},
["Abosorver salud"] = {
18652,
},
["Forjando"] = {
18711,
},
["Mano de Iruxos"] = {
18762,
},
["Bendicion celestial"] = {
18787,
},
["Hacha aluviona"] = {
18797,
},
["Enfoque"] = {
18803,
},
["Perspicacia"] = {
18820,
},
["Sacrificio de salvador"] = {
18826,
},
["Conjurar raíz de lirio"] = {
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
["Abriendo barrera de termitas"] = {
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
["Crear raíz coagulada"] = {
19029,
},
["Brazales de escórpido pesados"] = {
19048,
},
["Guanteletes de cuero maligno"] = {
19049,
},
["Peto de escamas de dragón verde"] = {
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
["Peto de escamas de dragón rojo"] = {
19054,
},
["Guanteletes de cuero rúnico"] = {
19055,
},
["Complemento basto para armadura"] = {
19057,
},
["Leotardos volcánicos"] = {
19059,
},
["Leotardos de escamas de dragón verde"] = {
19060,
},
["Hombreras vivientes"] = {
19061,
},
["Hombreras Plumahierro"] = {
19062,
},
["Botas quiméricas"] = {
19063,
},
["Guanteletes escórpidos pesados"] = {
19064,
},
["Brazales de cuero rúnico"] = {
19065,
},
["Botas sable de hielo"] = {
19066,
},
["Pantalones velotormenta"] = {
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
["Leotardos sable de hielo"] = {
19074,
},
["Leotardos de escórpido pesados"] = {
19075,
},
["Peto volcánico"] = {
19076,
},
["Peto de escamas de dragón azul"] = {
19077,
},
["Leotardos vivientes"] = {
19078,
},
["Armadura velotormenta"] = {
19079,
},
["Ropa interior de oso de guerra"] = {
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
["Guanteletes de devilsaurio"] = {
19084,
},
["Peto negro de escamas de dragón"] = {
19085,
},
["Peto Plumahierro"] = {
19086,
},
["Guantes sable de hielo"] = {
19087,
},
["Yelmo de escórpido pesado"] = {
19088,
},
["Hombreras de escamas de dragón azul"] = {
19089,
},
["Hombreras velotormenta"] = {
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
["Hombreras negras de escamas de dragón"] = {
19094,
},
["Peto viviente"] = {
19095,
},
["Leotardos de devilsaurio"] = {
19097,
},
["Armadura de cuero maligno"] = {
19098,
},
["Sobrehombros de escórpido pesados"] = {
19100,
},
["Hombreras volcánicas"] = {
19101,
},
["Armadura de cuero rúnico"] = {
19102,
},
["Hombreras de cuero rúnico"] = {
19103,
},
["Túnica sable de hielo"] = {
19104,
},
["Peto de escamas Onyxia"] = {
19106,
},
["Leotardos negros de escamas de dragón"] = {
19107,
},
["Te con azúcar"] = {
19199,
},
["Bloqueo de hechizo"] = {
20433,
20434,
},
["Colocando explosivos de Smokey"] = {
19250,
},
["Fingir muerte mejorado"] = {
24432,
},
["Cristal de Zin-Malor"] = {
19307,
},
["Invocar a yeti mecánico"] = {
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
["Sanar mascota mejorado"] = {
23560,
},
["Dejar imán fantasma"] = {
19588,
},
["Rejuvenecimiento de maná"] = {
19634,
},
["Piedra prisma"] = {
19638,
},
["Llave esqueleto de plata"] = {
19646,
},
["Llave esquelética dorada"] = {
19649,
},
["Llave esqueleto de veraplata"] = {
19651,
},
["Llave esquelética arcanita"] = {
20709,
},
["Domesticar jabalí del risco grande"] = {
19674,
},
["Domesticar leopardo de la nieve"] = {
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
["Domesticar jabalí jaspeado feroz"] = {
19694,
},
["Domesticar correspuma"] = {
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
["Bendición del poderío"] = {
25291,
},
["Bendición de Sabiduría"] = {
25290,
},
["Garramiedo"] = {
19755,
},
["Grabada de torio"] = {
19769,
19790,
},
["Invocar sapo quasi-real"] = {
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
["Sapo mecánico semivivo"] = {
19793,
},
["Gafas hechizorosas extremas plus"] = {
19794,
},
["Tubo de torio"] = {
19795,
},
["Rifle Hierro Negro"] = {
19796,
},
["Balas de torio"] = {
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
["Muñeco-diana obra maestra"] = {
19805,
19814,
},
["Convertidor arcanita delicado"] = {
19815,
},
["Modulador de amplificación de voz"] = {
19819,
},
["Bomba Arcana"] = {
19821,
19831,
},
["Protección de ingeniero jefe"] = {
19825,
},
["Rifle arcanita impecable"] = {
19833,
},
["Cocina artesanal"] = {
19887,
},
["Pesca artesanal"] = {
19890,
},
["Primeros auxilios artesanales"] = {
19902,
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
["Encantar brazal: intelecto superior"] = {
20008,
},
["Encantar brazal: espíritu excelente"] = {
20009,
},
["Encantar brazal: fuerza excelente"] = {
20010,
},
["Encantar brazal: aguante excelente"] = {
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
},
["Llamas envolventes"] = {
21978,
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
["Encantar torso: aguante sublime"] = {
20026,
},
["Encantar torso: intelecto sublime"] = {
20028,
},
["Encantar arma: escalofrío gélido"] = {
20029,
},
["Encantar arma 2M: impacto excelente"] = {
20030,
},
["Encantar arma: golpear excelente"] = {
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
["Vara de arcanita rúnica"] = {
20051,
},
["Oración"] = {
23236,
},
["Semilla de Gaea encnatada"] = {
20269,
},
["Capturando termitas"] = {
20274,
},
["Sello del Cruzado mejorado"] = {
28852,
},
["Enterrar restos de Samuel"] = {
20364,
},
["Martillo de justicia mejorado"] = {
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
["Segavientos"] = {
20586,
},
["Copa sin fondo ajada de John"] = {
20587,
},
["Sopa de almejas debilitadora"] = {
20626,
},
["Faltriquera medicinal fúrbolg"] = {
20631,
},
["Resurrección con piedra de alma"] = {
20707,
20762,
20763,
20764,
20765,
},
["Invocar estandarte de Karang"] = {
20737,
},
["Ayuda"] = {
20804,
},
["Recolectar agua nefasta"] = {
20814,
},
["Manto Nucleobengala"] = {
20848,
},
["Guantes Nucleobengala"] = {
20849,
},
["Botas del Can del núcleo"] = {
20853,
},
["Yelmo de arrabio"] = {
20854,
},
["Botas negras de escama de dragón"] = {
20855,
},
["Faja abrasadora de anillas"] = {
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
["Atracador Hierro Negro"] = {
20890,
},
["Destructor Hierro Negro"] = {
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
["Portal de Maraudón"] = {
21127,
},
["Galleta de jengibre"] = {
21143,
},
["Huevo cocido"] = {
21144,
21149,
},
["Destripador sanguinario"] = {
21151,
},
["Sacudida de tierra"] = {
21152,
},
["Filo del machacahuesos"] = {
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
["Aspecto de Neptulón"] = {
21332,
},
["Colocando la antorcha de Guse"] = {
21355,
},
["Quintaesencia acuática - Buscar runa del Núcleo de Magma"] = {
21358,
},
["Colocando la antorcha de Jeztor"] = {
21370,
},
["Colocando la antorcha de Mulverick"] = {
21371,
},
["Syndicate Tracker (MURP) DND"] = {
21391,
},
["Sequía curativa"] = {
21393,
21394,
},
["Colocando la antorcha de Ryson"] = {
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
["Colocando la antorcha de Ichman"] = {
21728,
},
["Colocando la antorcha de Slidore"] = {
21729,
},
["Colocando la antorcha de Vipore"] = {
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
["Regalo de lo salvaje"] = {
21849,
21850,
},
["Alterac Ram Collar DND"] = {
21866,
},
["Recolectar líquido de cristal naranja"] = {
21884,
},
["Curar hiedra tallovil"] = {
21885,
},
["Extremo del Invierno"] = {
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
["Guantes del abuelo"] = {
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
["Raiz latisable"] = {
21955,
},
["Protección física"] = {
21956,
},
["Crear amuleto de unión"] = {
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
["Talismán del vínculo"] = {
21991,
},
["Furiatrueno"] = {
21992,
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
["Chuletón de lobo tierno"] = {
22480,
},
["Llenar ampolla amatista"] = {
22562,
},
["Rellamar"] = {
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
["Manto del Alba de las Sombras"] = {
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
["Cólera de Eskhandar"] = {
22639,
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
["Caballo de combate rojo esquelético"] = {
22722,
},
["Tigre de guerra negro"] = {
22723,
},
["Lobo de guerra negro"] = {
22724,
},
["Complemento para armadura del Núcleo"] = {
22725,
},
["Conjunto de armadura del núcleo"] = {
22727,
},
["Poción sublime de rejuvenecimiento"] = {
22732,
},
["Disfraz de ogro Gordok"] = {
22736,
},
["Encantar arma: poder con hechizos"] = {
22749,
},
["Encantar arma: poder de sanación"] = {
22750,
},
["Afilar arma: crítica"] = {
22756,
},
["Piedra de afilar elemental"] = {
22757,
},
["Brazaletes Nucleobengala"] = {
22759,
},
["Sorpresa de tubérculo Runn Tum"] = {
22761,
},
["Reducción de ira de seccionar"] = {
22778,
},
["Acurascopio 247x128 Biznicks"] = {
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
["Rifle de precisión del núcleo"] = {
22795,
},
["Velocidad de lobo fantasmal"] = {
22801,
459606,
},
["Respiración acuática superior"] = {
22807,
},
["Arcano de prontitud"] = {
22840,
},
["Arcano de enfoque"] = {
22844,
},
["Arcano de protección"] = {
22846,
},
["Daño de mascota de cazador aumentado"] = {
22854,
423484,
},
["Collar de Pimgib"] = {
22855,
},
["Cinturón del archimago"] = {
22866,
},
["Guatnes de tela de inferi"] = {
22867,
},
["Guantes inferno"] = {
22868,
},
["Guantes de tela lunar"] = {
22869,
},
["Capa de custodia"] = {
22870,
},
["Deshacer control de masas pícaro"] = {
22891,
},
["Toga de tela lunar"] = {
22902,
},
["Dejar espada sin templar"] = {
22905,
},
["Hendiendo la espada en Onyxia"] = {
22906,
},
["Faja de perspicacia"] = {
22921,
},
["Botas de mangosta"] = {
22922,
},
["Brazales voladores rápidos"] = {
22923,
},
["Capa cromática"] = {
22926,
},
["Pellejo de lo salvaje"] = {
22927,
},
["Capa cambiante"] = {
22928,
},
["Fragmento de sello grangrevid"] = {
22949,
},
["La brecha"] = {
22989,
},
["La formación"] = {
22990,
},
["Estandarte de batalla"] = {
23034,
23035,
23538,
23539,
},
["Roboalarma"] = {
23096,
},
["Invocar a Roboalarma"] = {
23004,
},
["Carga potente de seforio"] = {
23008,
23080,
},
["Invocar a huérfano"] = {
23012,
23013,
},
["Prisión de cristal"] = {
23015,
},
["Resplandor Arcano"] = {
23028,
},
["Incremento de abosorción del escudo de maná"] = {
23037,
},
["Llamar Anatema"] = {
23041,
461962,
1327991,
},
["Llamar Bendición"] = {
23042,
1327993,
},
["Explosión mental con reducción de reacción"] = {
23043,
},
["Reducción de reacción al lanzar hechizo de dolor abrasador"] = {
23046,
},
["Aumentar duración de Correr"] = {
23049,
459605,
},
["Kroshius inflamado"] = {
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
["Dinamita EZ-Thro II"] = {
23069,
},
["Transformador de veraplata"] = {
23071,
},
["Reflector de hielo girocongelador"] = {
23077,
},
["Recombobulador sublime"] = {
23079,
},
["Reflector de llamas hiper-radiante"] = {
23081,
},
["Reflector de las Sombras ultradeslumbrante"] = {
23082,
},
["Reflexión del Fuego"] = {
23097,
},
["Ojo de divinidad"] = {
23101,
},
["Agrandador de mundo"] = {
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
["Invocar a corcel de la muerte de Xorothian"] = {
23152,
},
["Reducción de maná para tiro Arcano"] = {
23157,
},
["Mácula de la muerte"] = {
23179,
},
["Liberar al Imp"] = {
23180,
},
["Formando Rhok'delar"] = {
23192,
462623,
},
["Dejar augurador"] = {
23204,
},
["Exorcisar espíritus"] = {
23208,
},
["Detección de sigilo 10"] = {
23217,
},
["Sable de la Niebla veloz"] = {
23219,
},
["Sable del Alba veloz"] = {
23220,
},
["Sable de Hielo veloz"] = {
23221,
},
["Mecazancudo amarillo veloz"] = {
23222,
},
["Mecazancudo blanco veloz"] = {
23223,
},
["Mecazancudo verde veloz"] = {
23225,
},
["Palomino veloz"] = {
23227,
},
["Corcel blanco veloz"] = {
23228,
},
["Corcel marrón veloz"] = {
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
["Carnero marrón veloz"] = {
23238,
},
["Carnero gris veloz"] = {
23239,
},
["Carnero blanco veloz"] = {
23240,
},
["Raptor azul veloz"] = {
23241,
},
["Raptor oliva veloz"] = {
23242,
},
["Raptor naranja veloz"] = {
23243,
},
["Caballo de combate esquelético morado"] = {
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
["Lobo marrón veloz"] = {
23250,
},
["Lobo maderero veloz"] = {
23251,
},
["Lobo gris veloz"] = {
23252,
},
["Alma de compensación"] = {
23254,
},
["Aura abrasadora"] = {
23266,
},
["Poder efímero"] = {
23271,
461680,
},
["Inmune a embelesamiento/miedo/polimorfia"] = {
23273,
},
["Inmune a miedo/polimorfia/cepo"] = {
23274,
},
["Inmune a miedo/polimorfia/aturdimiento"] = {
23276,
},
["Inmune a embelesamiento/miedo/aturdimiento"] = {
23277,
},
["Incremento de sello de la sentencia del Cruzado"] = {
23300,
},
["Sable de la Tempestad veloz"] = {
23338,
},
["¡Transmogrifar!"] = {
23359,
},
["Brazales primitivos"] = {
23399,
},
["Caída suave"] = {
23409,
},
["Invocar a quijaforte"] = {
23428,
},
["Invocar a quijaforte leñobeza"] = {
23429,
},
["Invocar quijaforte oliva"] = {
23430,
},
["Invocar a quijaforte cuerospalda"] = {
23431,
},
["Invocar a quijaforte alconil"] = {
23432,
},
["Golpes críticos Sagrados aumentados"] = {
23435,
},
["Transportador Vista Eterna"] = {
23442,
},
["Transportdor gnomo"] = {
23453,
},
["Aura de protección"] = {
23506,
},
["Fuegos artificiales de ráfaga de serpiente"] = {
23507,
},
["Aullador Lobo Gélido"] = {
23509,
},
["Cargador de batalla de Pico Tormenta"] = {
23510,
},
["Dejando un mensaje para Martillo Salvaje"] = {
23514,
},
["Invocar a pequeño dragón rojo"] = {
23530,
},
["Invocar a pequeño dragón verde"] = {
23531,
},
["Ración eneiquecida de Garganta Grito de Guerra"] = {
23540,
},
["Ración de hierro de Garganta Grito de Guerra"] = {
23541,
},
["Ración de campo de Garganta Grito de Guerra"] = {
23542,
},
["Luffa"] = {
23595,
},
["Reducir amenaza"] = {
23604,
},
["Vulnerabilidad a los hechizos"] = {
23605,
},
["Cinturón pesado Fauces de Madera"] = {
23628,
},
["Botas pesadas Fauces de Madera"] = {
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
["Mano de Ebon"] = {
23650,
},
["Guardanegro"] = {
23652,
},
["Sabiduría de los Fauces de Madera"] = {
23662,
},
["Manto de Fauces de Madera"] = {
23663,
},
["Botas Argenta"] = {
23664,
},
["Hombreras Argenta"] = {
23665,
},
["Toga Nucleobengala"] = {
23666,
},
["Leotardos Nucleobengala"] = {
23667,
},
["Baraja de las bestias"] = {
23677,
},
["Baraja de Señor de la Guerra"] = {
23678,
},
["Baraja de elementales"] = {
23679,
},
["Baraja de los Portales"] = {
23680,
},
["Vacío Abisal"] = {
23701,
1213411,
},
["Aura del dragón azul"] = {
23688,
1213421,
},
["Heroísmo"] = {
23689,
1213419,
},
["Galleta de maná de Alterac"] = {
23692,
},
["Agua de manantial de Alterac"] = {
23698,
},
["Poder de los Fauces de Madera"] = {
23703,
},
["Camorrista Fauces de Madera"] = {
23704,
},
["Alpargatas del Alba"] = {
23705,
},
["Manto dorado del Alba"] = {
23706,
},
["Cinturón de lava"] = {
23707,
},
["Guanteletes cromáticos"] = {
23708,
},
["Cinturón del Can del núcleo"] = {
23709,
},
["Cinturón de arrabio"] = {
23710,
},
["Furia sin doma"] = {
23719,
},
["Bendición del Libro Negro"] = {
23720,
467459,
},
["Infusión Arcana"] = {
23721,
},
["Aceleración mental"] = {
23723,
},
["Runa de metamorfosis"] = {
23724,
},
["Regalo de la vida"] = {
23725,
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
["Auspicio de conservación"] = {
23780,
},
["Antídoto potente"] = {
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
["Encantar brazal: regeneración de maná"] = {
23801,
},
["Encantar brazal: poder de curación"] = {
23802,
},
["Encantar arma: espíritu poderoso"] = {
23803,
},
["Encantar arma: intelecto poderoso"] = {
23804,
},
["Invocar a Jubling"] = {
23811,
},
["Empollar huevo"] = {
23851,
},
["Tiempo de reutilización de Jubling"] = {
23853,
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
["Objeto: velocidad menor de carrera"] = {
23990,
},
["Absorción de daño"] = {
23991,
25746,
25747,
25750,
},
["Botín de la cosecha"] = {
24006,
},
["Velocidad menor de movimiento"] = {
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
["Chaleco primigenio de piel de murciélago"] = {
24121,
},
["Guantes primigenios de piel de murciélago"] = {
24122,
},
["Brazales primigenios de piel de murciélago"] = {
24123,
},
["Peto de tigre sangriento"] = {
24124,
},
["Hombreras de tigre sangrientas"] = {
24125,
},
["Peto Almasangre"] = {
24136,
},
["Hombreras Almasangre"] = {
24137,
},
["Guanteletes Almasangre"] = {
24138,
},
["Peto Almanegra"] = {
24139,
},
["Leotardos Almanegra"] = {
24140,
},
["Hombreras Almanegra"] = {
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
468347,
},
["Llamada del halcón"] = {
24162,
},
["Abrazo del vigilante de Vodouisant"] = {
24163,
},
["Presencia de visión"] = {
24164,
},
["Maleficio de mala suerte"] = {
24165,
},
["Aura profética"] = {
24167,
468342,
},
["Caricia del animista"] = {
24168,
},
["Homenaje a Uther"] = {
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
["Raptor Razzashi veloz"] = {
24242,
},
["Cabezas unidas"] = {
24245,
},
["Rebanada de Zulian"] = {
24251,
467738,
},
["Tigre Zulian veloz"] = {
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
["Hilo de pesca de Eternium"] = {
24302,
},
["Punto de lanzamiento de hechizo de la Peste: crear anzuelo lodósico"] = {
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
["Rezo de cuentas de rosario"] = {
24354,
},
["Gafas vid de sangre"] = {
24356,
},
["Lentes vid de sangre"] = {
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
["Acción libre viviente"] = {
24364,
},
["Elixir de sangre de mago"] = {
24365,
},
["Poción superior de letargo sin sueños"] = {
24366,
},
["Poción de acción viviente"] = {
24367,
},
["Destruir Bijou"] = {
24377,
},
["Espíritu de Zanza"] = {
24382,
},
["Rapidez de Zanza"] = {
24383,
},
["Esencia de mango"] = {
24384,
},
["Daño cerebral"] = {
1290950,
},
["Fuego del caos"] = {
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
["Guiso de crocolisco"] = {
24418,
},
["Sortija Zandalar de la serenidad"] = {
24420,
},
["Sortija Zandalar del mojo"] = {
24421,
},
["Sortija Zandalar del poderío"] = {
24422,
},
["Frasco de diamante"] = {
1318073,
},
["Lluvia de Fuego/Piroinferno mejorados"] = {
24430,
},
["Cólera mejorada/Fuego estelar"] = {
24433,
},
["Copia de Tótems de maná/salud mejorados"] = {
24436,
},
["Bendiciones mejoradas"] = {
435984,
},
["Luz brillante"] = {
24498,
},
["Energizar escudo"] = {
24499,
},
["Reenfoque"] = {
24531,
},
["Ráfaga de energía"] = {
24532,
468458,
},
["Toque eficaz de curación"] = {
24542,
},
["Destrucción monumental"] = {
24543,
468540,
},
["Potencia Arcana"] = {
24544,
},
["Curación rápida"] = {
24546,
},
["Armadura frágil"] = {
24574,
446310,
},
["Montura cromática"] = {
24576,
},
["Carrete roto de la Peste"] = {
24610,
},
["Poder inestable"] = {
24658,
},
["Fuerza agitada"] = {
24661,
},
["Poder de ataque: Feral (+574)"] = {
24694,
},
["Invocar a Murky"] = {
24696,
},
["Poder de ataque: Feral (+280)"] = {
24697,
},
["Peto de escamas del sueño"] = {
24703,
},
["Lanzar bomba fétida"] = {
24706,
},
["Disfraz de pirata"] = {
24717,
},
["Disfraz de ninja"] = {
24718,
},
["Disfraz de gnomo paria"] = {
24719,
},
["Disfraz aleatorio"] = {
24720,
},
["Disfraz de esqueleto"] = {
24724,
},
["Designar Agente de Nozdormu"] = {
24726,
},
["Traje de murciélago"] = {
24733,
},
["Disfraz de fantasma"] = {
24737,
},
["Drisfaz de fuego fatuo"] = {
24741,
},
["disfraz de fiel Crepuscular"] = {
24748,
24782,
},
["Sacar glifo ancestral"] = {
24815,
},
["Trizar gema de alma"] = {
24828,
},
["Piedra sagrada del poderío"] = {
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
["Peto escupefuego"] = {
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
["Peto acecharenas"] = {
24851,
1213723,
},
["Orbe santificado"] = {
24865,
},
["Crear emblema de señalización: Fuego"] = {
24874,
},
["Sigilo terráneo"] = {
24884,
},
["Crear emblema de señalización: Aire"] = {
24885,
},
["Crear emblema de señalización: Tierra"] = {
24887,
},
["Crear emblema de señalización: Agua"] = {
24888,
},
["Crear Sello de Señalización: Fuego"] = {
24889,
},
["Crear Sello de Señalización: aire"] = {
24890,
},
["Crear Sello de Señalización: tierra"] = {
24891,
},
["Crear Sello de Señalización: agua"] = {
24892,
},
["Crear Cetro de Señalización: Fuego"] = {
24895,
},
["Crear Cetro de Señalización: aire"] = {
24896,
},
["Crear Cetro de Señalización: tierra"] = {
24897,
},
["Crear Cetro de Señalización: agua"] = {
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
["Guanteletes Runanegra"] = {
24912,
},
["Yelmo Runanegra"] = {
24913,
},
["Peto Runanegra"] = {
24914,
},
["Dulces del final de Halloween"] = {
24930,
},
["Túnica negra de cría"] = {
24940,
},
["Eliminar bomba fétida"] = {
24973,
},
["Explosión ácida"] = {
24993,
1215377,
},
["Curación de los tiempos"] = {
24998,
1213147,
},
["Invocar a Murki"] = {
25018,
},
["Ron Rumsey blanco"] = {
25037,
},
["Encantar guantes: amenaza"] = {
25072,
},
["Encantar guantes: poder de las Sombras"] = {
25073,
},
["Encantar guantes: poder de Escarcha"] = {
25074,
},
["Encantar guantes: poder de Fuego"] = {
25078,
},
["Encantar guantes: poder de curación"] = {
25079,
},
["Encantar guantes: agilidad excelente"] = {
25080,
},
["Encantar capa: resistencia al Fuego superior"] = {
25081,
},
["Encantar capa: resistencia a la naturaleza superior"] = {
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
["Aceite menor de maná"] = {
25118,
25125,
},
["Aceite de zahorí inferior"] = {
25119,
25126,
},
["Aceite inferior de maná"] = {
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
["Aceite de maná resplandeciente"] = {
25123,
25130,
},
["Transmutar: fuego elemental"] = {
25146,
},
["Invocar a moquito repulsivo"] = {
25162,
},
["Veneno mortal V"] = {
25347,
25351,
},
["Fuego artificial"] = {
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
["Ron Rumsey tostado"] = {
25722,
},
["Disyuncción mística"] = {
25767,
},
["Colocar boya Arcana"] = {
25783,
},
["Antorcha de invocación demoníaca"] = {
25793,
},
["Ron Rumsey etiqueta negra"] = {
25804,
},
["Petardos"] = {
25822,
},
["Farol"] = {
25823,
},
["Invocar a cría de tiburón"] = {
25849,
},
["Mareado"] = {
25851,
1307411,
},
["Vaciar jarra festiva"] = {
25853,
},
["Transformación de reno"] = {
25860,
434495,
},
["Invocar tanque de batalla negro Quiraji"] = {
26656,
},
["Golpeterra"] = {
25891,
},
["Gracia de la Tierra"] = {
25892,
},
["Explosión de hechizo"] = {
25906,
1214280,
},
["Invocar tanque de batalla azul Quiraji"] = {
25953,
},
["Delicia de sabiola"] = {
25954,
},
["Pastel de fruta y carne picada de Graccu"] = {
25990,
},
["Muérdago"] = {
26004,
},
["Brindis"] = {
26008,
},
["Invocar a yeti mecánico tranquilo"] = {
26010,
},
["QAEnchant Boots +8% Speed"] = {
26019,
},
["QAEnchant Gloves +5 Herbalism"] = {
26020,
},
["Vayas de flor de viento"] = {
26030,
},
["Invocar a muñeco de nieve"] = {
26469,
},
["Invocar tanque de batalla rojo Qiraji"] = {
26054,
},
["Invocar tanque de batalla amarillo Qiraji"] = {
26055,
},
["Invocar tanque de batalla ver de Qiraji"] = {
26056,
},
["Defensor de los Fauces de Madera"] = {
26066,
1318470,
},
["Invocar a grinch mecánico"] = {
26067,
},
["Festejo de Festividad"] = {
26074,
},
["Faltriquera de alma"] = {
26085,
},
["Bolsa de tela de inferi"] = {
26086,
},
["Bolsa de tela de inferi del núcleo"] = {
26087,
},
["Pisotón de trueno"] = {
1320498,
},
["Visión de locura"] = {
26108,
1214205,
},
["Poder de ataque: Feral (+140)"] = {
26153,
},
["Perspicacia obsidiana"] = {
26166,
},
["Púas quitinosas"] = {
26168,
},
["Resistir al silencio 10"] = {
26208,
},
["Polenta"] = {
26263,
},
["Crear piedra de Elune"] = {
26265,
},
["Elixir de poder Sagrado"] = {
26277,
},
["Guantes velotormenta"] = {
26279,
},
["Cohete pequeño rojo"] = {
26286,
26418,
},
["Cohete pequeño azul"] = {
26291,
26416,
},
["Cohete pequeño verde"] = {
26292,
26417,
},
["Cohete pequeño morado"] = {
26293,
},
["Cohete pequeño blanco"] = {
26294,
},
["Cohete pequeño amarillo"] = {
26295,
},
["Crear lanzacohetes de Fuegos artificiales"] = {
26298,
},
["Crear conjunto de lanzacohetes"] = {
26299,
},
["Conjunto de fuegos artificiales azules"] = {
26304,
},
["Conjunto de fuegos artificiales verdes"] = {
26325,
},
["Conjunto de Fuegos artificiales morados"] = {
26326,
},
["Conjunto de Fuegos artificiales rojos"] = {
26327,
},
["Conjunto de fuegos artificiales blancos"] = {
26328,
},
["Conjunto de fuegos artificiales amarillos"] = {
26329,
},
["Cohete grande azul"] = {
26333,
26420,
},
["Cohete grande verde"] = {
26334,
26421,
},
["Cohete grande violeta"] = {
26335,
},
["Cohete grande rojo"] = {
26336,
26422,
},
["Gran cohete blanco"] = {
26337,
},
["Gran cohete amarillo"] = {
26338,
},
["Invitación Lunar"] = {
26373,
},
["Vela de Elune"] = {
26374,
},
["Alcohol de brillo lunar"] = {
26389,
},
["Llamada a tenáculo"] = {
26391,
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
["Conjunto de cohetes azules"] = {
26423,
},
["Conjunto de cohetes verdes"] = {
26424,
},
["Conjunto de cohetes rojos"] = {
26425,
},
["Conjunto de cohetes grandes azules"] = {
26426,
},
["Conjunto de cohetes grandes verdes"] = {
26427,
},
["Conjunto de cohetes grandes rojos"] = {
26428,
},
["Lanzador de fuegos artificiales"] = {
26442,
},
["LanzaFuegos artificiales"] = {
26443,
},
["Escudo mercúrico"] = {
26463,
1213209,
},
["Escudo persistente"] = {
26467,
},
["Placa del Guardaenjambres"] = {
26480,
},
["Conjunto de fuegos artificiales grandes azules"] = {
26488,
},
["Conjunto de fuegos artificiales grandes verdes"] = {
26490,
},
["Conjunto de fuegos artificiales grandes violetas"] = {
26516,
},
["Conjunto de fuegos artificiales grandes rojos"] = {
26517,
},
["Gran conjunto de fuegos artificiales blancos"] = {
26518,
},
["Gran conjunto de fuegos artificiales amarillos"] = {
26519,
},
["Cohete lunar de la suerte"] = {
26521,
},
["Invocar a ciervo"] = {
26529,
},
["Invocar a ayudante"] = {
26532,
26541,
},
["Anular"] = {
1225291,
},
["Abriendo arca de escarabajo"] = {
26587,
},
["Abriendo gran arca de escarabajo"] = {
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
["Dar brazalete de la amistad"] = {
26899,
},
["Sigilo 08"] = {
27037,
},
["Salud de mascota aumentada +3%"] = {
27038,
},
["Críticos de mascota aumentados +2%"] = {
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
["Pieza izquierda del amuleto de Lord Valthalak"] = {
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
["Invocar a Gurky"] = {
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
["Reducción de daño de hechizo"] = {
27518,
},
["Activador de vaciado de maná"] = {
27522,
},
["Armadura obsidiana"] = {
27539,
1215508,
},
["Activador de silencio"] = {
27561,
1214272,
},
["Invocar a mercachifle"] = {
27570,
},
["Cascada de rosas"] = {
27571,
},
["Cinturón de obsidiana pesado"] = {
27585,
1213746,
},
["Escudo obsidiano irregular"] = {
27586,
},
["Peto grueso de obsidiana"] = {
27587,
},
["Cinturón de obsidiana ligero"] = {
27588,
1213748,
},
["Garras negras del destructor"] = {
27589,
1214257,
},
["Túnica de malla obsidiana"] = {
27590,
},
["Detector de fantasmas extradimensional"] = {
27616,
},
["Elixir de resistencia"] = {
27652,
},
["Elixir de esquivación"] = {
27653,
},
["Faltriquera de tejido mágico encantada"] = {
27658,
},
["Bolsa de paño rúnico encantada"] = {
27659,
},
["Bolsa grande de encantamiento"] = {
27660,
},
["Tonto enamorado"] = {
27661,
},
["Lanzar flecha de cupido"] = {
27662,
},
["Regalo de amistad de Ventormenta"] = {
27664,
},
["Regalo de amistad de Forjaz"] = {
27665,
},
["Regalo de amistad de Darnassus"] = {
27666,
},
["Crear colección de regalos de la Alianza"] = {
27667,
},
["Crear colección de regalos de la Horda"] = {
27668,
},
["Regalo de amistad de Orgrimmar"] = {
27669,
},
["Regalo de amistad de Cima del Trueno"] = {
27670,
},
["Regalo de amistad de Entrañas"] = {
27671,
},
["Infusión cromática"] = {
462636,
},
["Rezo de protección de las sombras"] = {
27683,
},
["Crear saco de pan casero de Ventormenta"] = {
27700,
},
["Crear paquete de naipes de Ventormenta"] = {
27701,
},
["Crear Promesas de lealtad de Ventormenta"] = {
27702,
},
["Crear paquete de naipes de Forjaz"] = {
27703,
},
["Crear Promesas de lealtad de Forjaz"] = {
27704,
},
["Crear cajón de cerveza casera de Forjaz"] = {
27706,
},
["Crear caja de artesanía en madera de Darnassus"] = {
27708,
},
["Crear baraja de naipes de Darnassus"] = {
27709,
},
["Crear Promesas de lealtad de Darnassus"] = {
27710,
},
["Crear paquete de naipes de Orgrimmar"] = {
27711,
},
["Crear caja de pasteles frescos de Orgrimmar"] = {
27712,
},
["Crear Promesas de lealtad de Orgrimmar"] = {
27713,
},
["Crear ramo de flores de Cima del Trueno"] = {
27714,
},
["Crear cartera de naipes de Cima del Trueno"] = {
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
["Delicia mantecada"] = {
27720,
},
["Crema muy aframbuesada"] = {
27721,
},
["Sorpresa dulce"] = {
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
["Parte derecha del amuleto de Lord Valthalak"] = {
27738,
},
["Parte superior de amuleto de Lord Valthalak"] = {
27739,
},
["Coste de Mareas vivas reducido"] = {
27797,
},
["Leotardos titánicos"] = {
27829,
},
["Convencedor"] = {
27830,
},
["Espadasabia"] = {
27832,
},
["Encantar arma 2M: agilidad"] = {
27837,
},
["Conjuración de Toque curativo más rápida"] = {
27846,
},
["Coste de purgación reducido"] = {
27847,
},
["Aumento de duración de sellos"] = {
27848,
},
["Coste de Purificar y Limpiar reducido"] = {
27850,
},
["Reducción de coste por garra y arañazo"] = {
27851,
},
["Sanación de Recrecimiento aumentada"] = {
27853,
},
["Onda inferior de curación incrementada"] = {
27855,
},
["Daño de choque aumentado"] = {
27859,
},
["Runa negra"] = {
27869,
},
["[PH] Get Token"] = {
27922,
},
["[PH] Buttress Activator"] = {
28086,
},
["Poder del guardián"] = {
28142,
28143,
28144,
28145,
1219552,
1219553,
1219557,
1219558,
},
["Portal: Karazhan"] = {
28148,
},
["Poder de ataque: Feral (+420)"] = {
28154,
},
["Guardia salvaje"] = {
28161,
},
["Guardia de hielo"] = {
28163,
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
[" Muñequeras glaciales"] = {
28209,
},
["Abrazo de Gaea"] = {
28210,
},
["Túnica polar"] = {
28219,
},
["Guantes polares"] = {
28220,
},
["Brazales polares"] = {
28221,
},
["Peto de escamas gélidas"] = {
28222,
},
["Guanteletes de escamas gélidas"] = {
28223,
},
["Brazales de escamas gélidas"] = {
28224,
},
["Peto Deliriohelado"] = {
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
["Mando de tonque a vapor"] = {
28327,
},
["Absorción dimensional"] = {
28347,
},
["Exorcisar Atiesh"] = {
28354,
},
["Llamada de la Crematoria"] = {
28414,
},
["Peto Parraférrea"] = {
28461,
},
["Guantes Parraférrea"] = {
28462,
},
["Cinturón Parraférrea"] = {
28463,
},
["Yelmo boscarbusto"] = {
28472,
},
["Botas boscarbusto"] = {
28473,
},
["Cinturón boscarbusto"] = {
28474,
},
["Jubón nemoroso"] = {
28480,
1213744,
},
["Corona nemorosa"] = {
28481,
1213742,
},
["Hombreras nemorosas"] = {
28482,
1213740,
},
["Summon Terky"] = {
28487,
},
["Summon Poley"] = {
28505,
},
["Incremento de daño por multidisparo"] = {
28539,
},
["Drenaje de vida"] = {
423304,
},
["Recuperación Arcana"] = {
430948,
},
["Poder de ataque: Feral (+305)"] = {
28717,
},
["Invocar a Rapidín"] = {
28738,
},
["Invocar al Sr. Contono"] = {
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
["Abalorio de tanque Nax"] = {
28773,
},
["Verdugo del penacho"] = {
28777,
},
["Abalorio de resistencia Nax"] = {
28778,
},
["Esencia de Sapphiron"] = {
28779,
1219515,
},
["El ojo de muerto"] = {
28780,
},
["Palabra de deshielo"] = {
28800,
},
["[PH] Lanzar gasolina a hoguera"] = {
28806,
},
["Reembolso de toque curativo"] = {
28847,
},
["Destello de Luz curativa aumentado"] = {
28851,
},
["Tratado sobre divinidad"] = {
28853,
},
["Reducción de coste por machaque y flagelo"] = {
28855,
},
["Cargas de Escudo de agua aumentadas"] = {
28856,
},
["Daño de relámpago aumentado"] = {
28857,
},
["El ojo de reducción"] = {
28862,
1219503,
},
["Consumo"] = {
1231330,
},
["Invocar a espíritu del verano"] = {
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
["Tostar smorc"] = {
29116,
},
["Descarga eléctrica"] = {
29150,
1220536,
},
["Garra stigia"] = {
29162,
},
["Cerveza negra Brillante"] = {
29236,
},
["Invocar a elemental de ceniza"] = {
29305,
},
["Test Sapper Charge"] = {
29324,
},
["Panecillo a fuego lento"] = {
29332,
},
["Salchicha de solsticio de verano"] = {
29333,
},
["Smorc tostado"] = {
29334,
},
["Pastel de bayas"] = {
29335,
},
["Poder de la Plaga"] = {
29467,
29483,
1219510,
},
["Drenaje de maná"] = {
1292706,
},
["Temple de la Plaga"] = {
29475,
},
["Entereza de la Plaga"] = {
29480,
1219511,
},
["La coraza del hurgador"] = {
29506,
},
["Jom Gabbar"] = {
29602,
1213366,
},
["Flecha abrasadora"] = {
29638,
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
["Disparo venenoso"] = {
29653,
},
["Aguijón del vigilante"] = {
29655,
},
["Pastilla de cristal para la garganta"] = {
30018,
},
["Venda de cristal imbuido"] = {
30021,
},
["Receta: pastilla de cristal para la garganta"] = {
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
["Invocar a cachorro de tigre blanco"] = {
30152,
},
["Invocar a hipogrifillo"] = {
30156,
},
["Fuego de artificio morado"] = {
30161,
},
["Cóctel de zumo de pulmón perpetuo"] = {
30164,
},
["Disfraz de ogro morado"] = {
30167,
},
["Polvo de scorpok permanente"] = {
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
["Mando de tonque de vapor"] = {
45440,
},
["Aprendizaje"] = {
55884,
},
["Ravasaurio pellejo venenoso"] = {
64659,
},
["Invocar prole de pellejo venenoso"] = {
65183,
},
["Farol lunar"] = {
104047,
},
["Farol del festival"] = {
104049,
},
["Pack de atención al cliente"] = {
308395,
},
["Restableciendo"] = {
349863,
},
["¡TRAGA! ¡TRAGA! ¡TRAGA! ¡TRAGA!"] = {
363881,
},
["Electricidad estática"] = {
1294477,
},
["Poción de ensalmador superior"] = {
1251744,
1251946,
},
["Lanzar antorcha"] = {
367062,
1293966,
},
["Piedra de muerte superior"] = {
370289,
},
["Runa de Teletransporte: Antecámara"] = {
370301,
},
["Orbe de corrupción"] = {
370303,
},
["Vara de necromancia"] = {
370308,
},
["Cúmulo de esporas fúngicas"] = {
370336,
},
["Runa de Teletransporte: Guarida de la Vermis de Escarcha"] = {
370343,
},
["Daga ritual"] = {
370347,
},
["Filacteria de seguridad"] = {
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
["Amarradero esquelético"] = {
370647,
},
["Descargas de relámpagos de Thaddius"] = {
370831,
},
["Don de la araña"] = {
370832,
},
["Invocar araña"] = {
1314364,
},
["Bolsillos de golosinas"] = {
398117,
},
["Desenvainado rápido"] = {
398197,
},
["Runecarving Test - Crippling Poison"] = {
398608,
},
["Grabar pechera: Brebaje letal"] = {
400080,
},
["Grabar pantalones: Entre ceja y ceja"] = {
400081,
},
["Grabar pechera: Una simple herida superficial"] = {
400082,
},
["Grabar botas: Improvisación defensiva"] = {
400093,
},
["Grabar guantes: Mutilar"] = {
400094,
},
["Grabar pechera: Desenvainado rápido"] = {
400095,
},
["Grabar cinturón: Lanzamiento de shuriken"] = {
400096,
},
["Grabar pantalones: Danza de hojas"] = {
400099,
},
["Grabar cinturón: Paso de las Sombras"] = {
400101,
},
["Grabar pantalones: Envenenar"] = {
400102,
},
["Grabar guantes: Tenebrosa"] = {
400105,
},
["Talla de runas: Aprender runa de Cutty"] = {
401489,
},
["Excavar tesoro"] = {
401617,
416304,
417433,
418599,
421424,
},
["Traducir notas sobre hechizos"] = {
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
["Grabar capa: Tromba Arcana"] = {
401722,
},
["Grabar yelmo: Buena racha"] = {
401749,
},
["Grabar botas: Congelación cerebral"] = {
401752,
},
["Grabar yelmo: Protección avanzada"] = {
401754,
},
["Grabar guantes: Explosión Arcana"] = {
401757,
},
["Grabar pechera: Consunción"] = {
401759,
},
["Grabar guantes: Lanza de hielo"] = {
401760,
},
["Grabar brazales: Retroceder en el tiempo"] = {
401761,
},
["Grabar cinturón: Descarga de Pirofrío"] = {
401762,
},
["Grabar cinturón: Tromba de misiles"] = {
401763,
},
["Grabar capa: Recalentamiento"] = {
401764,
},
["Grabar pechera: Dedos de Escarcha"] = {
401765,
},
["Grabar pechera: Regeneración"] = {
401767,
},
["Grabar pantalones: Llama viva"] = {
401768,
},
["Combinar trozos de mapa"] = {
401847,
416288,
417434,
418600,
421425,
},
["Aprendiendo"] = {
402265,
},
["Grabar pantalones: Rezo de alivio"] = {
402848,
},
["Grabar guantes: Palabra de las Sombras: muerte"] = {
402849,
},
["Grabar capa: Amparo de alma"] = {
402850,
},
["Grabar pantalones: Homúnculos"] = {
402852,
},
["Grabar capa: Sanación conjunta"] = {
402853,
},
["Grabar pantalones: Dolor compartido"] = {
402854,
},
["Grabar botas: Supresión de dolor"] = {
402855,
},
["Grabar capa: Toque vampírico"] = {
402857,
},
["Grabar guantes: Círculo de sanación"] = {
402859,
},
["Grabar guantes: Penitencia"] = {
402862,
},
["Grabar yelmo: Ojo del Vacío"] = {
402864,
},
["Grabar botas: Regeneración iracunda"] = {
403467,
},
["Grabar guantes: Ataque de la victoria"] = {
403470,
},
["Grabar Botas: Intervenir"] = {
403472,
},
["Grabar pechera: Frenesí sangriento"] = {
403474,
},
["Grabar guantes: Devastar"] = {
403475,
},
["Grabar pantalones: Trueno de furia"] = {
403476,
},
["Grabar pechera: Flagelación"] = {
403480,
},
["Grabar yelmo: Ira interminable"] = {
403489,
},
["Armadura vil"] = {
403619,
},
["Grabar guantes: Poseer"] = {
403919,
},
["Grabar capa: Succión de alma"] = {
403920,
},
["Grabar guantes: Descarga de caos"] = {
403925,
},
["Grabar pechera: Maestro canalizador"] = {
403932,
},
["Grabar guantes: Salva de descarga de las Sombras"] = {
403936,
},
["Grabar pechera: Lago de Fuego"] = {
403937,
},
["Grabar guantes: Metamorfosis"] = {
403938,
},
["Combinar trozos de runa"] = {
406651,
},
["Estallabraza"] = {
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
["Aprender reliquia"] = {
408824,
421508,
},
["Tratado de descubrimiento"] = {
408833,
},
["Grabar cinturón: Ira enfocada"] = {
409163,
},
["Corazón del león"] = {
409580,
},
["Aprender reliquia (Sentencia)"] = {
409920,
},
["Tratado de sentencia"] = {
409930,
},
["Sobrecarga"] = {
454469,
},
["Destripacobras"] = {
410115,
},
["Grabar guantes: Señal de la Luz"] = {
409999,
},
["Grabar guantes: Mano de expiación"] = {
410001,
},
["Grabar guantes: Golpe de cruzado"] = {
410002,
},
["Grabar pantalones: Escudo de vengador"] = {
410008,
},
["Grabar pantalones: Mano de sacrificio"] = {
410010,
},
["Grabar pantalones: Inspiración ejemplar"] = {
410011,
},
["Grabar brazales: Martillo del honrado"] = {
410013,
},
["Grabar pechera: Tormenta divina"] = {
410014,
},
["Grabar capa: Luz divina"] = {
410015,
},
["Grabar pechera: Golpes descontrolados"] = {
410021,
},
["Grabar pantalones: Rugido salvaje"] = {
410023,
},
["Grabar guantes: Destrozar"] = {
410025,
},
["Grabar botas: Instintos de supervivencia"] = {
410027,
},
["Grabar guantes: Crecimiento salvaje"] = {
410028,
},
["Grabar cinturón: Eclipse"] = {
410029,
},
["Grabar pantalones: Flor de vida"] = {
410033,
},
["Grabar cinturón: Nutrir"] = {
410059,
},
["Grabar botas: Estado onírico"] = {
410060,
},
["Grabar pechera: Furia de Tempestira"] = {
410061,
},
["Grabar cinturón: Nova de Fuego"] = {
410093,
},
["Grabar pechera: Sobrecarga"] = {
410094,
},
["Grabar guantes: Ráfaga de lava"] = {
410095,
},
["Grabar pechera: Especialización en doble empuñadura"] = {
410096,
},
["Grabar guantes: Escudo de agua"] = {
410097,
},
["Grabar pechera: Maestría con escudos"] = {
410098,
},
["Grabar pantalones: Guía ancestral"] = {
410099,
},
["Grabar cinturón: Arma vorágine"] = {
410100,
},
["Grabar pantalones: Escudo de tierra"] = {
410101,
},
["Grabar botas: Espíritu del alfa"] = {
410103,
},
["Grabar brazales: Mareas vivas"] = {
410105,
},
["Grabar pantalones: Camino de la tierra"] = {
410107,
},
["Grabar cinturón: Disparo firme"] = {
410109,
},
["Grabar pechera: Maestría en bestias"] = {
410110,
},
["Grabar pantalones: Disparo mortal"] = {
410111,
},
["Grabar pechera: Maestro tirador"] = {
410113,
},
["Grabar cinturón: Exponer debilidad"] = {
410114,
},
["Grabar botas: Especialización en doble empuñadura"] = {
410116,
},
["Grabar botas: Lanzador de trampas"] = {
410118,
},
["Grabar guantes: Disparo de quimera"] = {
410121,
},
["Grabar pechera: Lobo solitario"] = {
410122,
},
["Grabar guantes: Disparo explosivo"] = {
410123,
},
["Aprender runa de un recuerdo"] = {
410958,
},
["Aprender runa de una profecía"] = {
410971,
},
["Poner cebo"] = {
411186,
416772,
418489,
421295,
422488,
428604,
1283137,
},
["Almizcle de perro de la pradera"] = {
411622,
},
["¿Disfraz astuto?"] = {
412179,
},
["Crear ungüento"] = {
412428,
},
["Filete de pescado"] = {
412718,
},
["Icono de baluarte"] = {
413338,
},
["Icono diádico"] = {
413429,
},
["Icono lítico"] = {
413432,
},
["Combinar flores de las praderas"] = {
413651,
},
["Icono kajárico"] = {
413839,
},
["Colocar corona de la pradera"] = {
414724,
},
["Aprender ídolo (Ira osuna)"] = {
414825,
},
["Ídolo de ira osuna"] = {
414826,
},
["Sembrar bulbo"] = {
414953,
},
["Potenciado"] = {
1294877,
1294909,
1294911,
1294913,
},
["Icono clástico"] = {
415012,
},
["Icono galvánico"] = {
415015,
},
["Exorcista"] = {
415076,
},
["Grabar capa: Tempestad carmesí"] = {
415918,
},
["Grabar capa: Trabuco"] = {
415922,
},
["Grabar botas: Artimaña"] = {
415926,
},
["Grabar botas: Poder con hechizos"] = {
415934,
},
["Grabar guantes: Bomba viva"] = {
415936,
},
["Grabar pantalones: Regeneración en masa"] = {
415939,
},
["Grabar pechera: Esclarecimiento"] = {
415942,
},
["Grabar cinturón: Descarga de Fríoarcano"] = {
415948,
},
["Grabar yelmo: Dolor y sufrimiento"] = {
415991,
},
["Grabar pechera: Serendipia"] = {
415995,
},
["Grabar guantes: Abrasamiento mental"] = {
415996,
},
["Grabar pechera: Fuerza del alma"] = {
415997,
},
["Grabar botas: Actitud de gladiador"] = {
416002,
},
["Grabar guantes: Furia enfocada"] = {
416003,
},
["Grabar cinturón: Oleada sangrienta"] = {
416004,
},
["Perspicacia primigenia"] = {
430021,
},
["Grabar cinturón: Sincronización precisa"] = {
416005,
},
["Grabar pantalones: Aflicción eterna"] = {
416008,
},
["Grabar pechera: Tácticas demoníacas"] = {
416009,
},
["Grabar botas: Conocimiento demoníaco"] = {
416014,
},
["Grabar brazales: Incinerar"] = {
416015,
},
["Grabar botas: Danza de los malditos"] = {
416017,
},
["Grabar botas: Escudo sacro"] = {
416028,
},
["Grabar botas - El arte de la guerra"] = {
416031,
},
["Grabar botas: Custodiado por la Luz"] = {
416035,
},
["Grabar pantalones: Maestría de aura"] = {
416037,
},
["Grabar pechera: Supervivencia del más fuerte"] = {
416042,
},
["Grabar guantes: Fuego solar"] = {
416044,
},
["Grabar guantes: Testarazo"] = {
416046,
},
["Grabar pantalones: Lacerar"] = {
416049,
},
["Grabar pechera: Semilla viviente"] = {
416050,
},
["Grabar brazales: Fuegos de Elune"] = {
416051,
},
["Grabar cinturón: Oleada de poder"] = {
416054,
},
["Grabar yelmo: Maña mental"] = {
416055,
},
["Grabar pechera: Lluvia de sanación"] = {
416057,
},
["Grabar capa: Coherencia"] = {
416062,
},
["Grabar yelmo: Quemar"] = {
416066,
},
["Grabar yelmo: Reflejos felinos"] = {
416083,
},
["Grabar yelmo: Bloquear y cargar"] = {
416085,
},
["Grabar cinturón: Especialista cuerpo a cuerpo"] = {
416086,
},
["Grabar botas: Golpe de dracoleón"] = {
416089,
},
["Grabar yelmo: Matanza rápida"] = {
416090,
},
["Grabar pantalones: Instrucción de francotirador"] = {
416091,
},
["Grabar brazales: Furia de raptor"] = {
416093,
},
["Feromonas de víboris"] = {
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
["Reducir resistencia al Fuego -15"] = {
418738,
},
["Ídolo lunar"] = {
419288,
},
["Un lugar muy hogareño"] = {
419417,
},
["Ídolo de ferocidad"] = {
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
["Alimentar alma"] = {
420709,
},
["Icono de tempestad"] = {
420799,
},
["Espejismo"] = {
1231806,
},
["Mano amiga"] = {
420877,
420878,
},
["Prender tonel de pólvora"] = {
420899,
},
["Arpón de pesca"] = {
420964,
},
["Aura de reprensión"] = {
420998,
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
["Combinar flores del claro"] = {
421436,
},
["Geoda con forma de cráneo"] = {
421479,
},
["Tratado de bendiciones"] = {
421510,
},
["Tratado de justicia"] = {
421535,
},
["Dar carnaza"] = {
421599,
},
["Dar chuchería"] = {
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
["Branquiflagelo"] = {
422746,
},
["Veneno corrosivo antiguo"] = {
422996,
},
["Poder de ataque: feral (+59)"] = {
423002,
},
["Trueno aplastante"] = {
423003,
},
["Apertura"] = {
423632,
461679,
},
["Luna de ídolo desequilibrado"] = {
423186,
},
["Equilibrio"] = {
423187,
},
["Velocidad de nado menor"] = {
423298,
},
["Bonus de equipación de Bestiacida"] = {
423299,
},
["Protección de M'grrgl"] = {
423300,
},
["Fetiche de travesuras"] = {
423474,
},
["Varita de doma de dracoleones"] = {
423478,
},
["Detección de sigilo menor"] = {
423481,
},
["Imbuir varita"] = {
423549,
1234598,
},
["Salvaje de ídolo desequilibrado"] = {
424336,
},
["Sueño de ídolo desequilibrado"] = {
424339,
},
["Unidad de autorreciclaje de la trituradora"] = {
424641,
},
["Grabar pantalones: Oleada de estrellas"] = {
424718,
},
["Grabar cinturón: Rabia"] = {
424760,
},
["Grabar botas: Rey de la selva"] = {
424765,
},
["Rescatar"] = {
424788,
},
["Grabar guantes: Tajo de sable"] = {
424984,
},
["Grabar guantes: Degollador"] = {
424988,
},
["Grabar guantes: Daga de guardamano"] = {
424990,
},
["Grabar pechera: Matanza desde las Sombras"] = {
424992,
},
["Romper puerta"] = {
425067,
},
["Combinar mitades de llave"] = {
425094,
},
["Grabar cinturón: Cuchillo envenenado"] = {
425102,
},
["Grabar botas: Maestro de la sutileza"] = {
425103,
},
["Grabar pantalones: Venas heladas"] = {
425170,
},
["Grabar pantalones: Oleada Arcana"] = {
425171,
},
["Grabar botas: Preservación cronostática"] = {
425189,
},
["Grabar brazales: Palabra de poder: barrera"] = {
425213,
},
["Grabar pechera: Fe retorcida"] = {
425215,
},
["Grabar botas: Plaga del Vacío"] = {
425216,
},
["Invocar elemental descompuesto"] = {
425285,
},
["Grabar cinturón: Renovar potenciado"] = {
425309,
},
["Grabar cinturón: Esperanza renovada"] = {
425310,
},
["Grabar botas: Espíritu del redentor"] = {
425312,
},
["Grabar botas: Dispersión"] = {
425314,
},
["Ira del clarividente"] = {
425336,
},
["Grabar pantalones: Lobo fantasmal superior"] = {
425343,
},
["Grabar guantes: Explosión de arrabio"] = {
425344,
},
["Grabar guantes: Golpe rápido"] = {
425443,
},
["Grabar pechera: Arremetida enfurecida"] = {
425444,
},
["Grabar pechera: Belisario"] = {
425445,
},
["Grabar pantalones: Consumido por la ira"] = {
425446,
},
["Grabar pantalones: Asalto frenético"] = {
425447,
},
["Comesueños"] = {
451439,
},
["Grabar pantalones: Pacto demoníaco"] = {
425476,
},
["Grabar pantalones: Gracia demoníaca"] = {
425477,
},
["Lanzar cebo"] = {
425497,
},
["Cuerno de Lordaeron"] = {
425600,
},
["Grabar pechera: Suelo sacralizado"] = {
425618,
},
["Grabar pechera: Égida"] = {
425619,
},
["Grabar pantalones: Reprimenda"] = {
425621,
},
["Grabar guantes: Trinchar"] = {
425758,
},
["Grabar pechera: Golpes de cobra"] = {
425759,
},
["Grabar pantalones: Propagar serpientes"] = {
425760,
},
["Grabar pantalones: Golpe de flanco"] = {
425762,
},
["Fatiga de arena"] = {
425798,
},
["Grabar botas: Tótem señuelo"] = {
425882,
},
["Grabar botas: Despertar ancestral"] = {
425883,
},
["Terror putrefacto"] = {
425887,
},
["Hongociénaga"] = {
426019,
},
["Ídolo de las fieras"] = {
426072,
},
["Grabar cinturón: Protección maleable"] = {
426175,
},
["Grabar cinturón: Vaina de Luz"] = {
426178,
},
["Grabar cinturón: Infusión de Luz"] = {
426180,
},
["Icono sulfuroso"] = {
426257,
},
["Grabar cinturón: Invocación"] = {
426443,
},
["Grabar cinturón: Grimorio de sinergia"] = {
426445,
},
["Grabar cinturón: Sombras y llamas"] = {
426452,
},
["Grabar botas: Pirosombra"] = {
426467,
},
["Grabar yelmo: Venganza"] = {
426470,
},
["Grabar botas: Berrido de convocación"] = {
426491,
},
["¿Hablar con los muertos?"] = {
426606,
},
["Elixir de arrepentimiento fusionado"] = {
426607,
},
["Elixir de perspicacia"] = {
426612,
},
["Flebotomía"] = {
426754,
},
["Reemplazar suministros"] = {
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
["Manto de la Segunda Guerra"] = {
427061,
},
["Grabar yelmo: Gusto por la sangre"] = {
427076,
},
["Grabar yelmo: Vigilancia"] = {
427078,
},
["Grabar yelmo: Maestría con escudos"] = {
427080,
},
["Grabar brazales: Desenfreno"] = {
427081,
},
["Grabar brazales: Escudo y espada"] = {
427082,
},
["Grabar brazales: Equipo de demolición"] = {
427084,
},
["Contragolpe del Vacío"] = {
427144,
},
["Uniforme de iniciado Escarlata"] = {
427592,
},
["Ataduras de Fénix"] = {
428424,
},
["Cambio de plano"] = {
428489,
},
["Atrapar alimaña"] = {
428567,
},
["Grabar brazales: Gracia de Luz"] = {
429242,
},
["Grabar yelmo: Salvaguardia mejorada"] = {
429247,
},
["Grabar yelmo: Cólera"] = {
429249,
},
["Grabar yelmo: Fanatismo"] = {
429251,
},
["Grabar brazales: Poder purificador"] = {
429255,
},
["Grabar brazales: Martillo de cólera mejorado"] = {
429261,
},
["Grabar yelmo: Congelación profunda"] = {
429304,
},
["Grabar yelmo: Anomalía temporal"] = {
429306,
},
["Grabar brazales: Armadura de arrabio"] = {
429308,
},
["Grabar brazales: Desplazamiento"] = {
429309,
},
["Grabar brazales: Descarga de Fuegotorvo"] = {
429311,
},
["Dije de escamas cambiante"] = {
429339,
},
["Destruir la caja"] = {
429347,
},
["Rama de sombras"] = {
431268,
},
["Tratado de Destierro"] = {
429578,
},
["Explosivos de demolición"] = {
429732,
},
["Invocar sable de la noche de centinela"] = {
429856,
},
["Invocar lobo escolta"] = {
429857,
},
["Locura del Vacío"] = {
429867,
429868,
},
["Desenrollar saco"] = {
429961,
},
["Perspicacia oscura"] = {
429972,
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
["Afilar arma: golpe"] = {
430392,
},
["Piedra de afilar Brazanegra"] = {
430397,
},
["Regeneración de maná e índice de golpe con hechizos aumentados"] = {
430585,
},
["Aceite de maná Brazanegra"] = {
430409,
},
["Curtido en combate"] = {
430432,
},
["Precisión Arcana"] = {
430949,
},
["Protección contra lo Arcano: Fuego"] = {
430950,
},
["Protección contra lo Arcano: Escarcha"] = {
430951,
},
["Receptáculo de almas"] = {
431362,
},
["Grabar yelmo: Cornada"] = {
431447,
},
["Grabar yelmo: Piel de corteza mejorada"] = {
431449,
},
["Grabar yelmo: Viento huracanado"] = {
431451,
},
["Grabar brazales: Regeneración frenética mejorada"] = {
431461,
},
["Grabar brazales: Floración"] = {
431468,
},
["Grabar brazales: Enfocar Fuego"] = {
431601,
},
["Grabar brazales: TNT"] = {
431611,
},
["Grabar yelmo: Égida divina"] = {
431650,
},
["Grabar cinturón: Púa mental"] = {
431663,
},
["Grabar brazales: Oleada de Luz"] = {
431669,
},
["Grabar brazales: Desesperación"] = {
431673,
},
["Grabar brazales: Zona de vacío"] = {
431705,
},
["Grabar yelmo: Pandemia"] = {
431743,
},
["Grabar yelmo: Explosión de humo"] = {
431745,
},
["Grabar brazales: Aflicción inestable"] = {
431747,
},
["Grabar brazales: Invocar a guardia vil"] = {
431756,
},
["Grabar brazales: Aura de Inmolación"] = {
431758,
},
["Moledora automática de muchedumbres"] = {
432139,
},
["Trofeo de cabeza de lobo"] = {
432190,
},
["Grabar yelmo: Maremotos"] = {
432234,
},
["Grabar brazales: Trueno ondulante"] = {
432236,
},
["Grabar brazales: Choque estático"] = {
432238,
},
["Grabar brazales: Sobrecargado"] = {
432241,
},
["Grabar yelmo: Ataques centrados"] = {
432291,
},
["Grabar yelmo: Potencia de combate"] = {
432293,
},
["Grabar yelmo: Honor entre ladrones"] = {
432295,
},
["Grabar brazales: Acortar"] = {
432297,
},
["Grabar brazales: Carnicería"] = {
432299,
},
["Grabar brazales: Ventaja desleal"] = {
432301,
},
["Poción rompeborrascas"] = {
433427,
},
["Dar agua"] = {
433551,
},
["Receptáculo de almas inagotable"] = {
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
["¡Qué picante!"] = {
434488,
},
["Crear rosario"] = {
434503,
},
["Pasaje liminal"] = {
434752,
},
["Mezclar"] = {
434814,
},
["Purgar corrupción"] = {
434827,
},
["Descarga del Electrocutor"] = {
434839,
},
["Arcanotriturador de Mekkatorque"] = {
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
["Talla de azufre"] = {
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
["Combinar notas sobre hechizos parciales"] = {
435185,
},
["Ofrenda al espíritu de viento"] = {
435218,
},
["Llave de jaula de puma"] = {
435317,
},
["Duro hasta la médula"] = {
435359,
},
["DNT SF Phase"] = {
435445,
},
["Encantar arma: desmantelar"] = {
435481,
},
["Poder de ataque: feral (+69)"] = {
435531,
},
["Desfibrilar"] = {
435532,
},
["Armas de puño de aumentadas"] = {
439651,
},
["Comprensión"] = {
435563,
},
["Monóculo de filamento Arcano gneurovinculado"] = {
435610,
},
["[DNT] Tarnished Prayer Bead I"] = {
435818,
},
["Cuero de tenue resplandor"] = {
435819,
},
["Filamento Arcano hiperconductor"] = {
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
["Disipación de la gniodina"] = {
435895,
},
["Experimento giromático 420b"] = {
435900,
},
["Encantar pechera: Retribucionismo"] = {
435903,
},
["Capucha gneurovinculada brillante"] = {
435904,
},
["Jaula cerebral de veraplata reflectante"] = {
435906,
},
["Casco antiinterferencias templado"] = {
435908,
},
["Placas de veraplata de fondo bajo"] = {
435910,
},
["Almófar de escamas hiperconductoras brillante"] = {
435949,
},
["Caperuza de canalizador gneuroconductora"] = {
435951,
},
["Caperuza de escamas resistente a la radiación"] = {
435953,
},
["Engranajes de veraplata pulidos"] = {
435956,
},
["Bastión de veraplata giratorio"] = {
435958,
},
["Cinturón dorado hiperconductor"] = {
435960,
439870,
},
["Tratado de Liberación"] = {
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
["Gniodina aislante"] = {
435969,
},
["Poción de rejuvenecimiento ligeramente irradiada"] = {
435971,
},
["Radiación leve"] = {
435973,
},
["Transfiguratroggs 3000"] = {
435986,
},
["Runa durmiente"] = {
435994,
},
["Encogemundos"] = {
436041,
},
["Pollo de combate domesticado"] = {
436069,
439731,
},
["Caja fuerte diminuta"] = {
436104,
},
["Golpear gong"] = {
436278,
},
["Choque Sagrado mejorado"] = {
436284,
1214297,
},
["Coste de Choque de llamas reducido"] = {
436286,
},
["Raptor de sangre jaspeado"] = {
436288,
463007,
},
["Raptor marfil"] = {
436289,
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
["Dije de la arboleda vinculasangre"] = {
436342,
},
["Nova de sangre"] = {
436347,
},
["Grabar pechera: Maestría con arma a dos manos"] = {
436368,
},
["Santuario sanguino"] = {
436373,
},
["Esencia de pacto infernal"] = {
436375,
},
["Dije de sangre de tigre"] = {
436379,
},
["Joya de tormenta de sangre"] = {
436381,
},
["Ofrenda de luz de sangre"] = {
436383,
},
["Bendición del loa de la sangre"] = {
436387,
},
["Tormenta de sangre"] = {
436414,
},
["Rastro de aperitivos"] = {
436432,
},
["Azotasangre"] = {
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
["Tajo cortezasanguina"] = {
436482,
},
["Imbuyendo núcleo del Vacío"] = {
436545,
},
["DNT Void Phase"] = {
436563,
},
["Grabar capa: Abanico de cuchillos"] = {
436609,
},
["Golpes críticos de mascota aumentados +1%"] = {
436690,
},
["Intelecto ampliado"] = {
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
["El corazón de lo salvaje"] = {
436956,
},
["Llamada totémica"] = {
437009,
},
["Cosecha de almas"] = {
437032,
},
["Reducción de coste de lacre"] = {
437059,
},
["Portal de invocación"] = {
437169,
},
["Inspiración energizada"] = {
437327,
},
["Resistencia a la radiación radical"] = {
437340,
},
["Descarga gneurológica"] = {
437349,
},
["Meditación gneuromántica"] = {
437357,
},
["Descarga hiperconductora"] = {
437362,
},
["Engranajes afiladísimos"] = {
437367,
},
["Tirar la moneda"] = {
437368,
},
["Concentración intensa"] = {
437377,
},
["Voluntad reforzada"] = {
437382,
},
["Punición"] = {
1299631,
},
["Redirigir"] = {
438040,
},
["Mención honorífica sangrienta"] = {
438105,
},
["Abalorio JcJ"] = {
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
["Toga de seda carmesí"] = {
439085,
},
["Sobrehombros de seda carmesíes"] = {
439093,
},
["Capucha de encantador"] = {
439102,
},
["Brazales de cuero de guardián"] = {
439110,
},
["Cinturón de guardián"] = {
439112,
1252307,
},
["Loriga de escamas doradas"] = {
439124,
},
["Almófar de escamas doradas"] = {
439126,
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
["Grabar capa: Flagelo mejorado"] = {
439765,
},
["Grabar capa: Árbol de vida"] = {
439767,
},
["Grabar capa: Lluvia de estrellas"] = {
439770,
},
["Elixir Arcano inferior"] = {
439959,
439960,
1250791,
1250971,
},
["Crioexplosión"] = {
440212,
},
["Imbuir hoja"] = {
1302286,
1302293,
1302294,
},
["Grabar capa: Carne fresca"] = {
440492,
},
["Grabar capa: Muerte súbita"] = {
440494,
},
["Grabar capa: Ingenio"] = {
440557,
},
["Grabar capa: Salva mejorada"] = {
440560,
},
["Grabar capa: Ataque fugaz"] = {
440563,
},
["Grabar capa: Espíritu feral"] = {
440630,
},
["Poder de ataque: feral (+36)"] = {
440632,
},
["Grabar capa: Tormenta, Tierra y Fuego"] = {
440634,
},
["Grabar capa: Escudo de rectitud"] = {
440788,
},
["Grabar capa: Conmoción y terror"] = {
440790,
},
["Grabar capa: Venganza recta"] = {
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
["Grabar capa: Orbe congelado"] = {
440858,
},
["Grabar botas: Exterminación"] = {
440922,
},
["Grabar capa: Marca de caos"] = {
440924,
},
["Grabar capa: Armadura infernal"] = {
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
["Capucha de afanador"] = {
443632,
},
["Escudo de los elementos"] = {
444509,
},
["Designar: misión I del Bosque del Ocaso"] = {
444519,
},
["Designar: misión II del Bosque del Ocaso"] = {
444524,
},
["Designar: misión III del Bosque del Ocaso"] = {
444527,
},
["Designar: misión IV del Bosque del Ocaso"] = {
444528,
},
["Designar: misión V del Bosque del Ocaso"] = {
444530,
},
["Designar: misión VI del Bosque del Ocaso"] = {
444531,
},
["Designar: misión VII del Bosque del Ocaso"] = {
444532,
},
["Designar: misión VIII del Bosque del Ocaso"] = {
444533,
},
["Designar: misión IX del Bosque del Ocaso"] = {
444534,
},
["Designar: misión X del Bosque del Ocaso"] = {
444535,
},
["Designar: misión XI del Bosque del Ocaso"] = {
444537,
},
["Designar: misión XII del Bosque del Ocaso"] = {
444539,
},
["Designar: misión XIII del Bosque del Ocaso"] = {
444540,
},
["Designar: misión XIV del Bosque del Ocaso"] = {
444541,
},
["Designar: misión XV del Bosque del Ocaso"] = {
444542,
},
["Designar: misión XVI del Bosque del Ocaso"] = {
444543,
},
["Designar: misión XVII del Bosque del Ocaso"] = {
444544,
},
["Designar: misión XVIII del Bosque del Ocaso"] = {
444545,
},
["Designar: misión I de Vallefresno"] = {
444550,
},
["Designar: misión II de Vallefresno"] = {
444551,
},
["Designar: misión III de Vallefresno"] = {
444552,
},
["Designar: misión IV de Vallefresno"] = {
444553,
},
["Designar: misión V de Vallefresno"] = {
444554,
},
["Designar: misión VI de Vallefresno"] = {
444555,
},
["Designar: misión VII de Vallefresno"] = {
444556,
},
["Designar: misión VIII de Vallefresno"] = {
444557,
},
["Designar: misión IX de Vallefresno"] = {
444558,
},
["Designar: misión X de Vallefresno"] = {
444559,
},
["Designar: misión XI de Vallefresno"] = {
444561,
},
["Designar: misión XII de Vallefresno"] = {
444563,
},
["Designar: misión XIII de Vallefresno"] = {
444565,
},
["Designar: misión XIV de Vallefresno"] = {
444566,
},
["Designar: misión XV de Vallefresno"] = {
444567,
},
["Designar: misión XVI de Vallefresno"] = {
444568,
},
["Designar: misión XVII de Vallefresno"] = {
444569,
},
["Designar: misión XVIII de Vallefresno"] = {
444570,
},
["Designar: misión I de las Tierras del Interior"] = {
444571,
},
["Designar: misión II de las Tierras del Interior"] = {
444573,
},
["Designar: misión III de las Tierras del Interior"] = {
444574,
},
["Designar: misión IV de las Tierras del Interior"] = {
444575,
},
["Designar: misión V de las Tierras del Interior"] = {
444576,
},
["Designar: misión VI de las Tierras del Interior"] = {
444577,
},
["Designar: misión VII de las Tierras del Interior"] = {
444578,
},
["Designar: misión VIII de las Tierras del Interior"] = {
444579,
},
["Designar: misión IX de las Tierras del Interior"] = {
444580,
},
["Designar: misión X de las Tierras del Interior"] = {
444581,
},
["Designar: misión XI de las Tierras del Interior"] = {
444582,
},
["Designar: misión XII de las Tierras del Interior"] = {
444583,
},
["Designar: misión XIII de las Tierras del Interior"] = {
444584,
},
["Designar: misión XIV de las Tierras del Interior"] = {
444585,
},
["Designar: misión XV de las Tierras del Interior"] = {
444586,
},
["Designar: misión XVI de las Tierras del Interior"] = {
444587,
},
["Designar: misión XVII de las Tierras del Interior"] = {
444588,
},
["Designar: misión XVIII de las Tierras del Interior"] = {
444589,
},
["Designar: misión I de Feralas"] = {
444590,
},
["Designar: misión II de Feralas"] = {
444591,
},
["Designar: misión III de Feralas"] = {
444592,
},
["Designar: misión IV de Feralas"] = {
444593,
},
["Designar: misión V de Feralas"] = {
444594,
},
["Designar: misión VI de Feralas"] = {
444595,
},
["Designar: misión VII de Feralas"] = {
444596,
},
["Designar: misión VIII de Feralas"] = {
444597,
},
["Designar: misión IX de Feralas"] = {
444598,
},
["Designar: misión X de Feralas"] = {
444599,
},
["Designar: misión XI de Feralas"] = {
444600,
},
["Designar: misión XII de Feralas"] = {
444601,
},
["Designar: misión XIII de Feralas"] = {
444602,
},
["Designar: misión XIV de Feralas"] = {
444603,
},
["Designar: misión XV de Feralas"] = {
444604,
},
["Designar: misión XVI de Feralas"] = {
444605,
},
["Designar: misión XVII de Feralas"] = {
444606,
},
["Designar: misión XVIII de Feralas"] = {
444607,
},
["Mojo Atal'ai de guerra"] = {
446336,
},
["Punición Sagrada"] = {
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
["Protección gneurostática"] = {
446092,
},
["Ídolo de arrastrapiés furibundo"] = {
446095,
},
["Cristal de resonancia de la Pesadilla"] = {
446097,
},
["Vara de brujería heterodoxa"] = {
446098,
},
["Inanimado"] = {
446100,
},
["Ceremonia de sangre Atal'ai"] = {
446101,
},
["Peñasco encantado de Atal'alarion"] = {
446104,
},
["Invocar serpiente alada esquelética"] = {
446105,
},
["Disparo de pistolahacha"] = {
446106,
},
["Mono de múrloc abrazaleta verde"] = {
446137,
},
["Destripar mejorado"] = {
446212,
},
["Escudo Sagrado mejorado"] = {
446213,
},
["Tótem de linaje atormentado"] = {
446220,
},
["Poder de la Pesadilla"] = {
446228,
},
["Sigilo de sueños vivos"] = {
446240,
},
["Mojo Atal'ai de magia prohibida"] = {
446256,
},
["Fuerza incansable"] = {
446289,
},
["Poder irrefrenable"] = {
446297,
},
["Sudario esmeralda"] = {
446322,
},
["Reconstruir a Iodax"] = {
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
["Baraja Salvaje"] = {
446387,
},
["Mojo Atal'ai de vida"] = {
446396,
},
["Generador de arcoíris"] = {
446397,
},
["Percibir"] = {
446398,
},
["Sello Atal'ai de poderío"] = {
446451,
},
["Canalizar cristales Ley"] = {
446454,
},
["Sello Atal'ai de mojo"] = {
446459,
},
["Sello Atal'ai de serenidad"] = {
446472,
},
["Carga explosiva para tontos"] = {
446504,
},
["Realizar ofrenda"] = {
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
["Ecos de terror"] = {
446579,
},
["Ecos de miedo"] = {
446592,
},
["Ecos de los condenados"] = {
446620,
},
["Paño para limpiar armas"] = {
446637,
},
["Compartir el Sueño"] = {
446665,
},
["Succión de la Pesadilla"] = {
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
["Bebida"] = {
1330734,
},
["Durian de la selva"] = {
446715,
},
["Ladrón de huevos"] = {
446716,
},
["Arco de luchador de foso Gurubashi"] = {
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
["Maleficio sumergido"] = {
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
["Preparar tintura"] = {
447472,
},
["Tintura de hierba de sátiro"] = {
447475,
1217130,
},
["Combinar Aura de Inmolación"] = {
447537,
},
["Combinar bastón de naturaleza enfermo"] = {
447556,
},
["Picadura de la serpiente"] = {
447894,
},
["Sueños Inquietos"] = {
448084,
},
["Sabiduría de Hyjal"] = {
448149,
},
["Arbusto de los tratos"] = {
448614,
},
["Cajón de suministros vacío"] = {
448618,
},
["Pergamino de alivio espacial"] = {
448624,
},
["Armonizar con línea Ley"] = {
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
1214927,
1223010,
},
["Tratado sobre prontitud sagrada"] = {
449980,
1249152,
},
["Poción de sanación"] = {
450106,
450107,
},
["Sanar"] = {
1317424,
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
["Grabar anillo: Especialización en espadas"] = {
453635,
},
["Grabar anillo: Especialización en hachas"] = {
453688,
},
["Grabar anillo: Especialización en mazas"] = {
453689,
},
["Grabar anillo: Especialización en dagas"] = {
453690,
},
["Grabar anillo: Especialización en armas de puño"] = {
453691,
},
["Grabar anillo: Especialización en armas a distancia"] = {
453692,
},
["Grabar anillo: Especialización en armas de asta"] = {
453694,
},
["Grabar anillo: Especialización en lo Arcano"] = {
453695,
},
["Grabar anillo: Especialización en Fuego"] = {
453696,
},
["Grabar anillo: Especialización en Escarcha"] = {
453697,
},
["Grabar anillo: Especialización en Naturaleza"] = {
453698,
},
["Grabar anillo: Especialización en las Sombras"] = {
453700,
},
["Grabar anillo: Especialización Sagrada"] = {
453702,
},
["Grabar anillo: Especialización en combate feral"] = {
453703,
},
["Redirigir portal"] = {
454017,
454466,
},
["Núcleo de obsidiana fundido"] = {
455586,
},
["Pulir"] = {
455876,
},
["Icono voltaico"] = {
456223,
},
["Combinar notas sobre hechizos rasgadas"] = {
456937,
},
["Revestimiento de icor"] = {
457012,
},
["Trozo de carne rancio"] = {
457021,
},
["Veneno oculto I"] = {
458821,
458822,
},
["Invocar a escudero"] = {
459170,
459207,
459232,
473384,
},
["Sonar del desierto"] = {
459217,
459221,
},
["Capturar eco"] = {
459261,
},
["Grabar anillo: Especialización en defensa"] = {
459313,
},
["Aumento de daño por multidisparo"] = {
459593,
},
["Reducción de coste de hechizo de Cambio de forma"] = {
459594,
},
["Retardo de lanzamiento de Cólera"] = {
459595,
},
["Aumento de duración de Piel de corteza"] = {
459596,
},
["Aumento de daño de Golpe de raptor"] = {
459598,
},
["Aumento de amortiguación del escudo de maná"] = {
459599,
},
["Retardo de lanzamiento de Explosión Arcana"] = {
459600,
},
["Aumentar daño de Sentencia"] = {
459601,
},
["Aumentar probabilidad de crítico de Choque Sagrado"] = {
459602,
},
["Reducción de duración de Alma debilitada"] = {
459603,
},
["Retardo de lanzamiento de Explosión mental"] = {
459604,
},
["Retardo de lanzamiento de Dolor abrasador"] = {
459607,
},
["Reducción de ira de Seccionar"] = {
459608,
},
["Acelerante de flotabilidad guiada"] = {
459613,
},
["Dedicación"] = {
1234903,
},
["Rumsey caliente con nata"] = {
460332,
},
["Fuego purgador"] = {
460338,
460340,
},
["Poder de ataque: feral (+358)"] = {
460339,
},
["Poder de ataque: feral (+124)"] = {
460343,
},
["Destruir la Protección de Kel'Thuzad"] = {
460363,
},
["Invocar espíritu de enano"] = {
460375,
},
["Celeridad"] = {
460455,
},
["Toque de sanación débil"] = {
460928,
},
["Manto del alba flamígero bendito"] = {
460963,
},
["[DNT] Calyx - Complete Quest"] = {
462516,
},
["Dominio del duque"] = {
461084,
},
["Responder a la llamada"] = {
461124,
},
["Coronación de Hydraxis"] = {
461129,
},
["Juramento del mar"] = {
461137,
},
["Cólera de llamas"] = {
461151,
461154,
},
["Mano de la Injusticia"] = {
461164,
},
["Sangre corrompida por los demonios"] = {
461224,
},
["Corazón del antárbol"] = {
461226,
},
["Guardián de la Naturaleza"] = {
461227,
},
["Extinguir fuego"] = {
461231,
},
["Furia de Acechalunas"] = {
461235,
},
["Cráneo de Pirosombra"] = {
461237,
},
["Resguardo altruista"] = {
461240,
461241,
},
["Furia de Pirosombra"] = {
461253,
},
["Anillo diplomático"] = {
461269,
},
["Resguardo de ilusión diente oscuro"] = {
461289,
},
["Tratado del consagrado"] = {
463146,
},
["Tratado del devoto"] = {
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
["Valor de Azeroth."] = {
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
["Agua bendita de Stratholme"] = {
461632,
},
["[DNT] Idol of the Huntress"] = {
461640,
},
["[DNT] Idol of the Huntress Setup"] = {
461644,
},
["Sobrehombros de escamas de dragón azul pulidos"] = {
461645,
},
["Martillo de tormenta magistral de jinete celeste"] = {
461647,
},
["Leotardos de escamas de dragón verde vivientes"] = {
461649,
},
["Guanteletes de placas ígneas de la técnica oculta"] = {
461651,
},
["Capa cromática brillante"] = {
461653,
},
["Coraza de escamas de dragón negro endurecida"] = {
461655,
},
["Leotardos de escamas de dragón negro endurecidos"] = {
461657,
},
["Sobrehombros de escamas de dragón negro endurecidos"] = {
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
["Guanteletes de bastión recios"] = {
461671,
},
["Coraza de escamas de dragón azul pulida"] = {
461673,
},
["Segadora de arcanita refinada"] = {
461675,
},
["Guanteletes de escamas de dragón verde vivientes"] = {
461677,
},
["Combate feral aumentado"] = {
461681,
1320726,
},
["Destripadora"] = {
461682,
},
["Poder de ataque: feral (+189)"] = {
461685,
},
["Capa cambiante magistral"] = {
461690,
},
["Disfraz de ogro Gordok sintético"] = {
461692,
},
["Aura ígnea"] = {
461694,
},
["Gracia de Geddon"] = {
461701,
},
["Avambrazos de vuelo presto"] = {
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
["Buscacorazones letal"] = {
461716,
},
["Coraza de escamas de dragón verde viviente"] = {
461720,
},
["Guanteletes de núcleo demoníaco"] = {
461722,
},
["Leotardos de núcleo demoníaco"] = {
461724,
},
["Bolsa de paño rúnico reforzada de cuero"] = {
461727,
},
["Guardia de Escarcha endurecida"] = {
461730,
},
["Martillo de batalla encantado con pericia"] = {
461733,
},
["Malla invencible"] = {
461735,
},
["Guanteletes de tempestad"] = {
461737,
},
["Cimera del gran jefe"] = {
461739,
},
["Hoja sabia del archimago"] = {
461743,
},
["Jubón de tela lunar incandescente"] = {
461747,
},
["Aro de tela lunar incandescente"] = {
461750,
},
["Leotardos de tela lunar incandescente"] = {
461752,
},
["Faja de perspicacia Arcana"] = {
461754,
},
["Sigilo de envío"] = {
461833,
},
["Llamar Oración"] = {
461961,
},
["Tifón"] = {
461985,
},
["Instinto primigenio"] = {
462214,
},
["Cinturón bordado del archimago"] = {
462282,
},
["Invocar cañón carmesí"] = {
462358,
},
["Latigazo de llamas"] = {
462385,
},
["Sauce llorón"] = {
462628,
},
["Hendir la espada en Onyxia"] = {
462675,
},
["Mecazancudo verde fosforito"] = {
463005,
},
["Bloqueo de madre de linaje"] = {
463564,
},
["Sigilo de agua corriente"] = {
463864,
463866,
},
["Revestimiento de escudo conductivo"] = {
463868,
463869,
},
["Encantar escudo: ley de la naturaleza"] = {
463871,
},
["Añadir daño Sagrado: arma 04"] = {
465412,
},
["Fervor de cruzado"] = {
465414,
},
["Cambiar actitud"] = {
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
["Conocimiento profético"] = {
465787,
},
["Teletransporte a: Otro Momento"] = {
465789,
},
["Armonizar bastón infernal"] = {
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
["Traje de ninja"] = {
466596,
},
["Acelerador mental"] = {
467141,
},
["Golpe en el corazón"] = {
467145,
},
["Aliento de dragón"] = {
467271,
},
["Garra del cromático"] = {
467407,
},
["Infundir Arcano"] = {
467446,
},
["The Black Book Dummy"] = {
467466,
},
["Sigilo de cambiaformas"] = {
467467,
},
["Ofrenda de vida"] = {
467499,
},
["Lifegiving Gem Dummy"] = {
467508,
},
["Venomous Totem Dummy"] = {
467512,
},
["Égida de preservación"] = {
467525,
},
["Aegis of Preservation Dummy"] = {
467528,
},
["Rugido de animista"] = {
468323,
},
["Infestadores cerebrales de Mar'li"] = {
467720,
},
["Mar'li's Eye Dummy"] = {
467751,
},
["Ancient Cornerstone Grimoire Dummy"] = {
467753,
},
["Espíritu serpenteante"] = {
467754,
},
["Combinar bastón de orden"] = {
467790,
},
["Triturador de Jeklik"] = {
467813,
},
["Picadura colateral"] = {
469672,
469673,
},
["Exterminador de peces"] = {
467836,
467837,
},
["Imbuir esencia de Fuego"] = {
468125,
},
["Iniciar esencia de Fuego"] = {
468133,
},
["Trueno Furioso"] = {
468156,
},
["Carrete roto de Pagle"] = {
468164,
},
["Cerrar falla vil creciente"] = {
468211,
},
["Borrar runa"] = {
468252,
},
["Cólera/Fuego estelar mejorados"] = {
468260,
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
["Palabra de poder mejorada: escudo"] = {
468278,
},
["T03 - Objeto - Probabilidad adicional de Degollar"] = {
468288,
},
["Tótem señuelo reducido"] = {
468289,
},
["Tiempo de reutilización de Rajar reducido"] = {
468303,
},
["Coste de Embate con escudo reducido"] = {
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
["Llamada del falcón"] = {
468325,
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
["Avance de la Muerte"] = {
468349,
},
["Abrazo de Vodouisant"] = {
468351,
},
["Sudario de Vodouisant"] = {
468354,
},
["Talismán de Vodouisant"] = {
468359,
},
["Vigilancia de Vodouisant"] = {
468362,
},
["Maleficio hudú"] = {
468365,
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
["Furia del falcón"] = {
468383,
},
["Alinearse con la Naturaleza"] = {
468387,
},
["Fijado"] = {
468388,
},
["Renataki's Charm of Trickery Dummy"] = {
468459,
},
["Escudo energizado"] = {
468460,
},
["Luz luminosa"] = {
468461,
},
["Guardia de Gri'lek"] = {
468462,
},
["Potencia de Escarcha"] = {
468512,
},
["[DNT] Priest Epic Book - Cosmetic"] = {
468528,
469823,
},
["Sanación rápida"] = {
468531,
},
["Punctured Voodoo Doll WLK  DND"] = {
468557,
},
["Imbuir esencia de Escarcha"] = {
468638,
},
["Abrir suministros sospechosos"] = {
468698,
},
["Poder de ataque: feral (+338)"] = {
468700,
},
["Grabar anillo: Especialización en sanación"] = {
468761,
},
["Grabar anillo: Especialización en meditación"] = {
468763,
},
["Crear agua"] = {
468766,
},
["Cólera de Wray"] = {
468768,
},
["Reflector de Naturaleza"] = {
468769,
},
["Celda del relámpago"] = {
468780,
},
["Invocando"] = {
468830,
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
["Tratado sobre conmoción"] = {
468913,
},
["Poder de ataque: feral (+298)"] = {
468993,
},
["Cerrar nuevo portal vil"] = {
469020,
},
["Talla de las Sombras"] = {
469085,
},
["Suzerain, Defender of the Dragonflights"] = {
469086,
},
["Combinar fragmentos de sigilo"] = {
469128,
},
["Peregrino"] = {
469140,
},
["Aspecto del falcón"] = {
469145,
},
["Bloody Test Visual [DNT]"] = {
469147,
},
["Cernícalo"] = {
469148,
},
["Escrito de Cassandra"] = {
469191,
},
["Enfriar llamas"] = {
469199,
},
["Prender llamas"] = {
469201,
},
["Guadaña del caos"] = {
469211,
},
["Cosecha demoníaca"] = {
469221,
},
["Despojar pergamino: SEIENACS ED AHCSCAER"] = {
469231,
},
["Bastón de orden"] = {
469236,
},
["Bastón infernal"] = {
469237,
},
["Bastón de helada"] = {
469238,
},
["Goblinomorfizado"] = {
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
["Furia sin domesticar"] = {
469828,
},
["Pasiva de ilusión"] = {
469985,
},
["Forma felina ígnea"] = {
470037,
},
["Tratado sobre plenitud"] = {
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
["Tratado de cólera"] = {
470246,
},
["Tratado de venganza"] = {
470263,
},
["Sanación de Nutrir aumentada"] = {
470266,
},
["Ídolo de crueldad"] = {
470269,
},
["Venda de paño rúnico densa"] = {
470349,
},
["Sopa de Garranegra"] = {
470359,
},
["Branquirrojo ahumado"] = {
470370,
},
["Abrillantador trol magnífico"] = {
471400,
471401,
},
["Alma del demonio"] = {
471698,
},
["Cuerno del Alba"] = {
1218121,
},
["Arrullo Cantaflor"] = {
1218071,
},
["Bendición de Neptulon"] = {
1218072,
},
["Poderío de Roca Negra"] = {
1218074,
},
["Fortuna oscura de daño"] = {
1218073,
},
["Caldera de piroagua"] = {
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
["Rayo congelante"] = {
473525,
},
["Acechando"] = {
473544,
},
["Lazo"] = {
473561,
},
["Invocar a anciano"] = {
473702,
},
["Invocar tanque de batalla Qiraji verde claro"] = {
473847,
},
["Invocar tanque de batalla Qiraji azul oscuro"] = {
473856,
},
["Invocar tanque de batalla Qiraji azul claro"] = {
473862,
},
["Invocar tanque de batalla Qiraji naranja"] = {
473872,
},
["Invocar tanque de batalla Qiraji crepuscular"] = {
473881,
},
["Invocar tanque silítido domado"] = {
473900,
},
["Amuleto de guardia contra aves"] = {
474116,
},
["Enjambre de pensamientos"] = {
474142,
},
["Profetas Qiraji"] = {
474196,
},
["Dejar de llevar el bastón de los Profetas Qiraji"] = {
474232,
},
["Bendición de Ji'zhi"] = {
474236,
},
["Elixir de Tragonublo sin fondo"] = {
1213144,
},
["Incensario del falso profeta"] = {
1213145,
},
["Destruir joya"] = {
1213146,
},
["Collar de Pureza"] = {
1213232,
},
["Recompuesto"] = {
1213234,
},
["Determinación del Guardia de batalla"] = {
1213238,
},
["Insignia del Guardaenjambre"] = {
1213297,
},
["Sudario terráneo"] = {
1213335,
},
["La coraza del escarbador"] = {
1213375,
},
["Golpe vetusto"] = {
1213390,
},
["Disparo vetusto"] = {
1213395,
},
["Hechizo vetusto"] = {
1213398,
},
["Sanación vetusta"] = {
1213405,
},
["Pericia vetusta"] = {
1213407,
},
["Golpe de relámpagos"] = {
1213417,
},
["Jaula de cabeza de zarzapúa"] = {
1213481,
},
["Hombreras de zarzapúa"] = {
1213484,
},
["Placa de batalla de zarzapúa"] = {
1213490,
},
["Atracadora de obsidiana"] = {
1213492,
},
["Campeón de obsidiana"] = {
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
["Capucha de filozarza"] = {
1213521,
},
["Hombreras de filozarza"] = {
1213523,
},
["Cuero de filozarza"] = {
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
["Bufanda de seda Qiraji"] = {
1213534,
},
["Manteo de seda Qiraji"] = {
1213536,
},
["Capa de seda Qiraji"] = {
1213538,
},
["Mantón de seda Qiraji"] = {
1213540,
},
["Frasco de pesar implacable"] = {
1213544,
1213886,
},
["Frasco de conocimiento ancestral"] = {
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
["Elixir de tejón"] = {
1213559,
1213904,
},
["Elixir del señor de la magia"] = {
1213563,
1213914,
},
["Elixir de brazo de hierro"] = {
1213565,
1213917,
},
["Elixir de prontitud"] = {
1213571,
1213922,
},
["Megabomba Arcana"] = {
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
["Generador BU3 N4V1-BR4"] = {
1213586,
1213955,
},
["Disco reactivo de potencia afinado"] = {
1213588,
1213963,
},
["Piedraveloz"] = {
1213593,
},
["Lágrima del soñador"] = {
1213595,
},
["Magnetita de la represalia"] = {
1213598,
},
["Cronómetro encantado"] = {
1213600,
},
["Broche incrustado de rubíes"] = {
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
["Encantar pechera: estadísticas vivientes"] = {
1213616,
},
["Encantar guantes: poder sagrado"] = {
1213622,
},
["Encantar guantes: poder Arcano"] = {
1213626,
},
["Libro de plegarias encantado"] = {
1213628,
1214058,
},
["Tótem encantado"] = {
1213633,
1214059,
},
["Seta encantada"] = {
1213635,
1214063,
},
["Fundir lingote de torio imbuido de obsidiana"] = {
1213638,
},
["Piedra de pulir de obsidiana"] = {
1213643,
},
["Pólvora de obsidiana"] = {
1213646,
},
["Cinturón parraférrea"] = {
1213709,
},
["Guantes parraférrea"] = {
1213711,
},
["Peto parraférrea"] = {
1213715,
},
["Cinturón zarzal"] = {
1213734,
},
["Botas zarzal"] = {
1213736,
},
["Yelmo zarzal"] = {
1213738,
},
["Peto de escamas oníricas"] = {
1213751,
},
["Daño con hechizos +10"] = {
1213829,
},
["Escudo de daños +20"] = {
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
["Descomposición vetusta"] = {
1214155,
},
["Tratado sobre Purificación"] = {
1214158,
},
["Veneno oculto II"] = {
1214169,
1214171,
},
["Madeja de seda Qiraji"] = {
1214173,
},
["Llamada a tentáculo"] = {
1214206,
},
["Perspicacia de obsidiana"] = {
1214233,
},
["Activador de drenaje de maná"] = {
1214258,
},
["Pinchos quitinosos"] = {
1214263,
},
["Escudo dentado de obsidiana"] = {
1214270,
},
["Túnica de malla de obsidiana"] = {
1214274,
},
["Reducción de daño con hechizos"] = {
1214276,
},
["Forma naga"] = {
1214281,
},
["Tigre espectral presto"] = {
1214283,
},
["Forma de dracónido"] = {
1214284,
},
["Triturar/Mordedura feroz mejorados"] = {
1214285,
},
["Flagelo/Destrozar mejorados"] = {
1214286,
},
["Ídolo de salud"] = {
1214289,
},
["Tótem de vida"] = {
1214292,
},
["Cólera/Fuego lunar mejorados"] = {
1214295,
},
["Exorcismo/Golpe del cruzado mejorados"] = {
1214296,
},
["Tratado sobre Santidad"] = {
1216010,
},
["Martillo del honrado/Escudo de rectitud mejorados"] = {
1214299,
},
["Golpe de tormenta/Arma Viento Furioso mejorados"] = {
1214300,
},
["Choque de llamas/Explosión de arrabio mejorados"] = {
1214301,
},
["Descarga de relámpagos/Ráfaga de lava mejoradas"] = {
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
["Tigre ensangrentado"] = {
1215378,
},
["Raptor ensangrentado"] = {
1215380,
},
["Piromancia vetusta"] = {
1215404,
},
["Peto obsidiano grueso"] = {
1215507,
},
["Combinar guantelete cubierto de baba"] = {
1215615,
},
["Capturar esencia"] = {
1215969,
},
["Tratado sobre Rectitud"] = {
1216005,
},
["Tratado del exorcista"] = {
1216007,
},
["Tótem de trueno piroclástico"] = {
1216014,
},
["Tótem de golpes atronadores"] = {
1216016,
},
["Tótem de magma fluyente"] = {
1216018,
},
["Ídolo de cólera sideral"] = {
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
["Carga electrostática"] = {
1216968,
1292880,
},
["Moral inquebrantable"] = {
1216997,
},
["Jarabe de las arenas"] = {
1217084,
1218485,
},
["Invocar tanque de batalla qiraji amarillo impecable"] = {
1217141,
},
["Invocar tanque de batalla qiraji verde impecable"] = {
1217145,
},
["Invocar tanque de batalla qiraji azul impecable"] = {
1217149,
},
["Invocar tanque de batalla qiraji rojo impecable"] = {
1217153,
},
["Antorcha de prueba"] = {
1217157,
},
["Estandarte de guerra de los Fauces de Madera"] = {
1217160,
},
["Encantar brazales: poder con hechizos"] = {
1217189,
},
["Encantar brazales: agilidad"] = {
1217203,
1248497,
},
["Mirilla de obsidiana"] = {
1217206,
1217207,
},
["Piedra de trance"] = {
1217297,
},
["Blandir"] = {
1218367,
},
["Oscuridad reptante"] = {
1219019,
},
["Pulverizar cadáver"] = {
1219043,
},
["Escudo astillado"] = {
1219083,
},
["Trabazón estigia"] = {
1220521,
},
["Reflexión de Loatheb"] = {
1219501,
},
["Recuperación de la Plaga"] = {
1219507,
},
["Poderío de la Plaga"] = {
1219512,
},
["El ojo de los muertos"] = {
1219513,
},
["Emblema de destripador"] = {
1219519,
},
["Glifo de Desvío"] = {
1219520,
},
["Encantar mano izq.: intelecto excelente"] = {
1219577,
},
["Encantar mano izq.: espíritu excelente"] = {
1219578,
},
["Encantar mano izq.: sabiduría"] = {
1219579,
},
["Encantar arma 2M: explosión de hechizos"] = {
1219580,
},
["Encantar escudo: aguante excelente"] = {
1219581,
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
["Alma del pronosticador de batalla"] = {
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
["Alma del vinculado a la muerte"] = {
1219749,
},
["Alma del sanguinista"] = {
1219751,
},
["Alma del bloqueador inmaculado"] = {
1219752,
1219861,
},
["Alma del salvaje"] = {
1219753,
},
["Alma de enemistad"] = {
1219754,
},
["Alma del deflector"] = {
1219755,
},
["Alma del desfacedor"] = {
1219756,
},
["Alma del incesante"] = {
1219757,
},
["Alma del atronador"] = {
1219758,
},
["Alma del centinela"] = {
1219760,
},
["Alma del zarpasur"] = {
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
["Alma del malandrín"] = {
1219772,
},
["Alma del amante de la adrenalina"] = {
1219773,
},
["Alma del sabio del cuchillo"] = {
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
["Alma del camorrista preparado"] = {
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
["Alma del transfusor"] = {
1219785,
},
["Alma del refinado"] = {
1219786,
1219825,
1219870,
1219903,
},
["Alma del diezmador"] = {
1219787,
},
["Alma del sembrador de podredumbre"] = {
1219788,
},
["Alma del malévolo"] = {
1219789,
},
["Alma del sombramántico"] = {
1219790,
},
["Alma del presagista del caos"] = {
1219791,
},
["Alma del prendellamas"] = {
1219792,
},
["Alma del pastor infernal"] = {
1219793,
},
["Alma del señor de los demonios"] = {
1219794,
},
["Alma del exorcista de demonios"] = {
1219795,
},
["Alma del dolorido"] = {
1219796,
},
["Alma del espectro de llama"] = {
1219797,
},
["Alma del devoracarne"] = {
1219798,
},
["Alma del abisal"] = {
1219799,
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
["Alma del embaucador"] = {
1219804,
},
["Alma del buscapresas"] = {
1219805,
},
["Alma del tirador certero"] = {
1219806,
},
["Alma del hostigador de peligros"] = {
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
["Alma del tirador diestro"] = {
1219811,
},
["Alma del cuidador de bestias"] = {
1219812,
},
["Alma del maestro de canes"] = {
1219813,
},
["Alma del domador de alfas"] = {
1219815,
},
["Alma del montero"] = {
1219816,
},
["Alma del vengador"] = {
1219818,
},
["Alma de los ecos"] = {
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
["Alma del golpeador mortífero"] = {
1219823,
},
["Alma del sanador apresurado"] = {
1219824,
},
["Alma del celebrante"] = {
1219826,
},
["Alma del fiel"] = {
1219827,
},
["Alma del fortuito"] = {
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
["Alma del guarda del alma"] = {
1219833,
},
["Alma del caminador del crepúsculo"] = {
1219834,
},
["Alma del rompementes"] = {
1219835,
},
["Alma del mortífero"] = {
1219836,
},
["Alma de la fuente de espíritus"] = {
1219837,
},
["Alma del fanático"] = {
1219838,
},
["Alma del profanador inflexible"] = {
1219839,
},
["Alma del desacatador"] = {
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
["Alma del precognitivo"] = {
1219845,
},
["Alma del arcanista"] = {
1219846,
},
["Alma del cuidador eterno"] = {
1219847,
},
["Alma del conminahechizos"] = {
1219848,
},
["Alma del forjarresguardos"] = {
1219849,
},
["Alma de la conquista del invierno"] = {
1219850,
},
["Alma del criomántico"] = {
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
["Alma del calcinante"] = {
1219855,
},
["Alma de la convergencia abrasadora"] = {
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
["Alma del incendiario"] = {
1219860,
},
["Alma del celador de la Luz"] = {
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
["Alma del ajustador de cuentas"] = {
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
["Alma del parangón"] = {
1219871,
},
["Alma del inquisidor"] = {
1219872,
},
["Alma del soberano"] = {
1219873,
},
["Alma del dominador"] = {
1219874,
},
["Alma del vindicador"] = {
1219875,
},
["Alma del altruista"] = {
1219876,
},
["Alma del enjuiciador"] = {
1219877,
},
["Alma del portador del sello"] = {
1219878,
},
["Alma del justicar"] = {
1219879,
},
["Alma del adjudicador"] = {
1219880,
},
["Alma del ascendiente"] = {
1219881,
},
["Alma del reprensor"] = {
1219882,
},
["Alma del excomulgador"] = {
1219883,
},
["Alma del iluminado"] = {
1219884,
},
["Alma del exiliado"] = {
1219885,
},
["Alma del templario"] = {
1219886,
},
["Alma del viajero del viento"] = {
1219887,
},
["Alma del maestro de escudos"] = {
1219888,
},
["Alma del protector totémico"] = {
1219889,
},
["Alma del amortiguador de choques"] = {
1219890,
},
["Alma del baluarte espiritual"] = {
1219891,
},
["Alma del invocador de vorágines"] = {
1219892,
},
["Alma del caminante de lava"] = {
1219893,
},
["Alma del verdadero alfa"] = {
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
["Alma del caminante de las aguas"] = {
1219898,
},
["Alma del cuidador de las tormentas"] = {
1219899,
},
["Alma del sabio elemental"] = {
1219900,
},
["Alma del vitalista"] = {
1219901,
},
["Alma del sanador espiritual"] = {
1219902,
},
["Alma del jefe de la tribu"] = {
1219904,
},
["Alma cargada de furia"] = {
1219905,
},
["Alma del rompetormentas"] = {
1219906,
},
["Alma de la tempestad"] = {
1219907,
},
["Alma del machacador sísmico"] = {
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
["Alma del maestro de los elementos"] = {
1219912,
},
["Alma del miembro de la tribu"] = {
1219913,
},
["Alma del espíritu guía"] = {
1219914,
},
["Alma del anciano"] = {
1219915,
},
["Alma de los elementos"] = {
1219916,
},
["Alma del sabio de lava"] = {
1219917,
},
["Alma del celador ancestral"] = {
1219918,
},
["Alma del corrupto"] = {
1219919,
},
["Alma de la pata ligera"] = {
1219920,
},
["Alma del feroz"] = {
1219921,
},
["Alma del cambiante"] = {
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
["Alma del mutilador"] = {
1219927,
},
["Alma del enervador"] = {
1219928,
},
["Alma del nutricio"] = {
1219929,
},
["Alma del calmado"] = {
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
["Alma del profeta benevolente"] = {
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
["Alma del orgulloso"] = {
1219940,
},
["Alma del bárbaro"] = {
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
["Alma de los guardianes"] = {
1219948,
},
["Alma del colérico"] = {
1219949,
},
["Alma del distinguido"] = {
1219950,
},
["Alma del ascendiente astral"] = {
1219951,
},
["Alma del invocador de cometas"] = {
1219952,
},
["Alma del bosque"] = {
1219953,
},
["Alma de experiencia animal"] = {
1219954,
},
["Poder de ataque: Feral (+423)"] = {
1220418,
},
["Agarre estigio"] = {
1220533,
},
["Protección contra el Fuego"] = {
1220538,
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
["Mejora de Mareas vivas/Sanación en cadena/Escudo de tierra"] = {
1220642,
},
["Mejora de Luz Sagrada/Choque Sagrado/Escudo sacro"] = {
1220645,
},
["Poder de ataque: Feral (+469)"] = {
1220650,
},
["Poder de ataque: Feral (+592)"] = {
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
["Sensores de censor aterradores"] = {
1220980,
1221012,
},
["Soulfrost Seal [DNT]"] = {
1220987,
},
["Insignia Escarlata"] = {
1221309,
},
["Arbusto desplegable"] = {
1221337,
1228088,
},
["Bengala encantada"] = {
1221404,
},
["Colocar colección de equipo sospechosa"] = {
1222018,
},
["Colocar compuesto neutralizador sospechoso"] = {
1222050,
},
["Aumento del daño en el tiempo"] = {
1222974,
1222994,
1222997,
},
["Inquisición Escarlata"] = {
1223341,
},
["Arma a dos manos consagrada"] = {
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
["Bandana de infiltrado Escarlata"] = {
1224615,
},
["Hombreras de infiltrado Escarlata"] = {
1224616,
},
["Jubón de infiltrado Escarlata"] = {
1224617,
},
["Brazales de infiltrado Escarlata"] = {
1224618,
},
["Guantes de infiltrado Escarlata"] = {
1224619,
},
["Cinturón de infiltrado Escarlata"] = {
1224620,
},
["Pantalones de infiltrado Escarlata"] = {
1224621,
},
["Zapatos de infiltrado Escarlata"] = {
1224622,
},
["Almófar de cazador Escarlata"] = {
1224623,
},
["Espaldares de cazador Escarlata"] = {
1224624,
},
["Cadena de cazador Escarlata"] = {
1224625,
},
["Guardamuñecas de cazador Escarlata"] = {
1224626,
},
["Manoplas de cazador Escarlata"] = {
1224627,
},
["Cinto de cazador Escarlata"] = {
1224628,
},
["Musleras de cazador Escarlata"] = {
1224629,
},
["Botas de cazador Escarlata"] = {
1224630,
},
["Casco de soldado Escarlata"] = {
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
["Núcleo de elemental de aire"] = {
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
["Filete de falda"] = {
1225759,
},
["Tortilla del alba"] = {
1225760,
},
["Festín de pez moteado"] = {
1225762,
1225906,
},
["Gran festín de langostas"] = {
1225763,
1225907,
},
["Modificación: teletransporte"] = {
1225951,
1226210,
},
["[DNT] Heart of Doom Treasure Tracker"] = {
1225970,
},
["Modificación: propulsiones de nitro"] = {
1225982,
1226211,
},
["Modificación: desplazamiento magnético"] = {
1226001,
1226212,
},
["Caja de manitas"] = {
1226206,
},
["Caja de manitas: teletransporte"] = {
1226207,
},
["Caja de manitas: propulsiones de nitro"] = {
1226208,
},
["Caja de manitas: desplazamiento magnético"] = {
1226209,
},
["Transportador cuasiseguro: Nuevo Avalon"] = {
1226213,
1226215,
},
["Quemadura ácida"] = {
1226310,
},
["Agitar parra corrupta"] = {
1226350,
},
["Mira de manzana"] = {
1226396,
},
["Coger manzana"] = {
1226402,
},
["Carcaj Escarlata"] = {
1226689,
},
["Faltriquera de munición Escarlata"] = {
1226690,
},
["Objeto de cajón"] = {
1226800,
},
["Peñasco en tu hombro"] = {
1226810,
},
["Galleta de maná enriquecido"] = {
1226814,
},
["Combinar flores vilificadas"] = {
1227019,
},
["Visión de sombra demoníaca"] = {
1227022,
},
["Leer libro de cocina"] = {
1227080,
},
["Llamas abrasadoras"] = {
1227369,
},
["Morral de cruzado"] = {
1227723,
},
["Bolsa de tela del Alba Carmesí"] = {
1227724,
},
["Voluntad de la Montaña"] = {
1228025,
},
["Triangular"] = {
1228294,
},
["Arsenal: colección tocada por los espíritus"] = {
1228332,
},
["Vertido de petróleo"] = {
1293003,
},
["Climeligro"] = {
1229305,
},
["Corcel Escarlata"] = {
1229308,
},
["La Voluntad de la Crematoria"] = {
1229340,
},
["Leer manual de manitas"] = {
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
["Cuenco con pescado"] = {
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
["Prototipo de imán"] = {
1230583,
},
["Laúd encantado"] = {
1307234,
},
["Robot de componentes"] = {
1307266,
},
["Reformar la hoja"] = {
1230671,
},
["Corazón de Luz"] = {
1230942,
},
["Experimento abandonado"] = {
1231874,
},
["Didgeridoo de sir Dornel"] = {
1230944,
},
["Infusión de almas"] = {
1232103,
},
["Confalón de Stiltz"] = {
1230980,
},
["Teletransporte a alguna parte"] = {
1231024,
},
["Prototipo de propulsiones de nitro"] = {
1231091,
},
["Silbato para aves"] = {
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
["Baluarte Escarlata"] = {
1231254,
},
["Putrefacción"] = {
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
["Golpe de Estado"] = {
1231417,
},
["Cruzada carmesí"] = {
1235320,
},
["Caída de la reina"] = {
1232181,
},
["Misericordia ígnea"] = {
1235351,
},
["Poder de Vis'era"] = {
1231502,
},
["Sed de Vis'era"] = {
1231507,
},
["Poderío Sagrado"] = {
1231548,
1231551,
},
["Añadir daño Sagrado: arma 2"] = {
1231550,
},
["Vapuleo demoníaco"] = {
1231553,
1231554,
},
["Poción curativa descolorida sublime"] = {
1231578,
},
["Poción de sanación descolorida sublime"] = {
1231583,
},
["Arma de asta de la bestia"] = {
1231586,
},
["Calentando la espada"] = {
1231588,
},
["Templar la espada"] = {
1231589,
},
["Hebra del destino"] = {
1231604,
1232946,
},
["¡EXPERIMENTO-8OOM!"] = {
1231605,
},
["Golpe soporífero"] = {
1231612,
},
["Caída de Tyr"] = {
1231620,
},
["Remanentes del rojo"] = {
1231624,
},
["Espejismo, varita ilusoria"] = {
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
["Basílica Escarlata"] = {
1231904,
},
["Mano de justicia renacida"] = {
1232044,
1232047,
},
["Canalizar perspicacia"] = {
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
["Poder de ataque: Feral (+756)"] = {
1232150,
},
["Encantar arma 2M: gran inquisidor"] = {
1232172,
},
["Cordeles del destino"] = {
1232193,
},
["Caladbajopiedra"] = {
1232312,
},
["Caladbolg"] = {
1232322,
},
["Añadir página"] = {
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
["Prueba de la plaga"] = {
1232989,
1232990,
},
["Activador"] = {
1232996,
},
["Pericia 2/Golpe con hechizos 2 aumentados"] = {
1234040,
1234805,
},
["Leogan"] = {
1234299,
},
["Aplastadora Escarlata"] = {
1234326,
},
["Forma onírica"] = {
1234770,
},
["Mira de precisión avícola"] = {
1235011,
1237064,
},
["Piedra de hogar del Alba"] = {
1235126,
},
["Prueba de activación de combo"] = {
1235493,
},
["Experiment-800M"] = {
1236813,
},
["Piedra de hechizo"] = {
1237152,
1237156,
1237159,
},
["Canalizando"] = {
1287557,
},
["Desuello"] = {
1300763,
},
["Mena de suministros"] = {
1241821,
},
["Cavar"] = {
1243356,
1292560,
},
["Invocar a Vek'zol"] = {
1243960,
},
["Piroagua destilada"] = {
1244421,
},
["Poción de sanación superior"] = {
1244434,
},
["Poción de sanación excelente"] = {
1244435,
},
["Poción de sanación sublime"] = {
1244436,
},
["Absorción de línea Ley"] = {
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
["Elixir Arcano menor"] = {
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
["A la caza del kóbold"] = {
1246031,
},
["Leer etiqueta"] = {
1247168,
},
["Cajón de suministros"] = {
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
["Encantar brazal: intelecto menor"] = {
1248458,
},
["Encantar brazal: poder de sanación menor"] = {
1248459,
},
["Encantar brazal: agilidad inferior"] = {
1248460,
},
["Varita del Vacío Abisal"] = {
1248461,
},
["Encantar brazal: poder de sanación inferior"] = {
1248498,
},
["Encantar brazales: agilidad superior"] = {
1248500,
},
["Varita eterna inferior"] = {
1248505,
},
["Varita de Ramaoniria"] = {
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
["Encantar brazal: agilidad excelente"] = {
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
["Encantar guantes: poder de la Naturaleza"] = {
1248645,
},
["Varita brillante"] = {
1248650,
},
["Encantar brazal: intelecto excelente"] = {
1248661,
},
["Encantar brazal: desvío excelente"] = {
1248665,
},
["Enchant 2H Weapon - Strength"] = {
1248668,
},
["Destruir sellos"] = {
1248682,
},
["Bastón de luz trémula"] = {
1248703,
},
["Bastón de las almas"] = {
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
["Principios de la Mano de Plata"] = {
1248754,
},
["Icono de madera a la deriva pulido"] = {
1248755,
},
["Encantar arma: perspicacia"] = {
1248757,
},
["Encantar arma: recuperación"] = {
1248760,
},
["Encantar arma: revelación"] = {
1248805,
},
["Garfas de Cólera"] = {
1248974,
},
["Reducción de coste de sello"] = {
1249005,
},
["Tratado sobre invocación"] = {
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
["Bastonsueño"] = {
1249064,
},
["Conducto de veraplata"] = {
1249069,
},
["Tarro de esencia sinuosa"] = {
1249070,
},
["Encantar torso: absorción"] = {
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
["Corazón de la montaña durmiente"] = {
1249114,
},
["Poder eterno"] = {
1249118,
},
["Ídolo del Sueño"] = {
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
["Té regio"] = {
1249958,
},
["Té de raíz"] = {
1249959,
},
["Té reconstituyente"] = {
1249960,
},
["Té soleado"] = {
1249961,
},
["Té de salvia"] = {
1249962,
},
["Batido venenoso"] = {
1249963,
},
["Batido baboso"] = {
1249964,
},
["Mrrgltido"] = {
1249965,
},
["Batido calcificado"] = {
1249966,
},
["Batido picante"] = {
1249967,
},
["Batido perverso"] = {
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
["Pamplona rasante"] = {
1250143,
},
["Hachee de murciélago"] = {
1250144,
},
["Estofado de tortuga sabroso"] = {
1250145,
},
["Carne de falda au Poivre"] = {
1250146,
},
["Bruscitti de oso"] = {
1250147,
},
["Filete de venado humeante"] = {
1250148,
},
["Filete Golpeveloz"] = {
1250149,
},
["Costillas de raptor picantes"] = {
1250150,
},
["Costilla de oso"] = {
1250151,
},
["Carne mechada de raptor prehistórico"] = {
1250152,
},
["Rollo de carne de raptor"] = {
1250153,
},
["Filete de raptor con dos especias"] = {
1250154,
},
["Huevos gigantes revueltos"] = {
1250155,
},
["Pinchitos de raptor sabrosos"] = {
1250156,
},
["Tortilla de desayuno"] = {
1250157,
},
["Linguini de almejas"] = {
1250158,
},
["Jarabe revelador"] = {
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
["Elixir de regeneración perversa"] = {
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
["Elixir de poder de la Naturaleza"] = {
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
["Elixir de los pardos"] = {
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
["Toma de tierra"] = {
1251692,
},
["Poción de explosión de hechizos menor"] = {
1251729,
1251919,
},
["Poción de explosión de hechizos inferior"] = {
1251730,
1251922,
},
["Poción de explosión de hechizos"] = {
1251731,
1251923,
},
["Poción de explosión de hechizos superior"] = {
1251732,
1251924,
},
["Poción de explosión de hechizos excelente"] = {
1251733,
1251931,
},
["Poción de explosión de hechizos sublime"] = {
1251734,
1251932,
},
["Poción de frenesí menor"] = {
1251735,
1251933,
},
["Poción de frenesí inferior"] = {
1251736,
1251935,
},
["Poción de frenesí"] = {
1251737,
1251936,
},
["Poción de frenesí superior"] = {
1251738,
1251937,
},
["Poción de frenesí excelente"] = {
1251739,
1251938,
},
["Poción de frenesí sublime"] = {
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
["Poción de humo cáustico"] = {
1251749,
1252525,
},
["Poción de humo desorientador"] = {
1251750,
1252544,
},
["Poción de fuego de dragón"] = {
1251751,
1252554,
},
["Poción de purga elemental"] = {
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
["Botas de cobre con gemas"] = {
1252229,
},
["Botas de cobre extrañas"] = {
1252230,
},
["Botas de cobre resplandecientes"] = {
1252231,
},
["Botas de plata de ley"] = {
1252232,
},
["Leotardos de plata de ley"] = {
1252233,
},
["Guanteletes de plata de ley"] = {
1252234,
},
["Hombreras de plata de ley"] = {
1252235,
},
["Coraza de plata de ley"] = {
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
["Loriga de oro dura"] = {
1252282,
},
["Botas de oro duras"] = {
1252283,
},
["Brazales de oro duros"] = {
1252284,
},
["Leotardos de oro duros"] = {
1252285,
},
["Almófar de oro duro"] = {
1252286,
},
["Guanteletes de oro duros"] = {
1252287,
},
["Espaldares de oro duros"] = {
1252288,
},
["Coraza de mitril brillante"] = {
1252289,
},
["Espaldares de mitril brillantes"] = {
1252290,
},
["Botas de mitril brillantes"] = {
1252291,
},
["Yelmo de mitril brillante"] = {
1252292,
},
["Pantalones de mitril brillantes"] = {
1252293,
},
["Guanteletes de mitril brillantes"] = {
1252294,
},
["Botas de oficial"] = {
1252295,
},
["Botas de centinela"] = {
1252296,
},
["Botas de guardián"] = {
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
["Guantes de guardián"] = {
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
["Escarpes de guardián"] = {
1252312,
},
["Escarpes de prefecto"] = {
1252313,
},
["Escarpes de justicar"] = {
1252314,
},
["Guanteletes de oficial"] = {
1252315,
},
["Guanteletes de centinela"] = {
1252316,
},
["Guanteletes de guardián"] = {
1252317,
},
["Guanteletes de prefecto"] = {
1252318,
},
["Guanteletes de justicar"] = {
1252319,
},
["Guardarrenes de oficial"] = {
1252320,
},
["Guardarrenes de centinela"] = {
1252321,
},
["Guardarrenes de guardián"] = {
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
["Espaldares de guardián"] = {
1252327,
},
["Espaldares de prefecto"] = {
1252328,
},
["Espaldares de justicar"] = {
1252329,
},
["Muñequeras de oficial"] = {
1252330,
},
["Muñequeras de centinela"] = {
1252331,
},
["Muñequeras de guardián"] = {
1252332,
},
["Muñequeras de prefecto"] = {
1252333,
},
["Muñequeras de justicar"] = {
1252334,
},
["Espaldares de placas benditos"] = {
1252335,
},
["Botas de placas benditas"] = {
1252336,
},
["Guanteletes de placas benditos"] = {
1252337,
},
["Guanteletes de placas imperiales"] = {
1252338,
},
["Brazales de placas benditos"] = {
1252339,
},
["Leotardos de placas benditos"] = {
1252340,
},
["Cinturón de placas bendito"] = {
1252341,
},
["Yelmo de placas bendito"] = {
1252342,
},
["Torso de placas bendito"] = {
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
["Yelmo incondicional"] = {
1252348,
},
["Quijotes de mártir"] = {
1252349,
},
["Coraza de salvación"] = {
1252350,
},
["Nudillos de latón"] = {
1252351,
},
["Doru de bronce"] = {
1252352,
},
["Puños de hierro"] = {
1252353,
},
["Lanza de acero"] = {
1252354,
},
["Lucero del alba de hierro"] = {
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
["Hacha de batalla de mitril cargada"] = {
1252361,
},
["Maza suprema de torio"] = {
1252362,
},
["Cestus de torio"] = {
1252363,
},
["Arma de asta de torio"] = {
1252364,
},
["Puntilla llamativa"] = {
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
["Delicia de aletantojo sabrosa"] = {
1252566,
1252576,
},
["Colocar cebo de Rascacabezas"] = {
1253108,
},
["+16 armadura, +4 poder de ataque"] = {
1254740,
},
["+16 armadura, +2 poder con hechizos"] = {
1254742,
},
["+24 armadura, +3 aguante"] = {
1254747,
},
["Complemento pesado para armadura fuerte"] = {
1254748,
1255095,
},
["Complemento pesado para armadura místico"] = {
1254750,
1255096,
},
["+32 armadura, +4 aguante"] = {
1254766,
},
["Complemento grueso para armadura místico"] = {
1254767,
1255074,
},
["Complemento grueso para armadura fuerte"] = {
1254768,
1255073,
},
["Complemento basto para armadura místico"] = {
1254770,
1254966,
},
["+40 armadura, +5 aguante"] = {
1254771,
},
["Complemento basto para armadura fuerte"] = {
1254772,
1254965,
},
["Leotardos de escórpido prístinos"] = {
1254967,
},
["Yelmo de escamas de dragón negro"] = {
1254968,
},
["Yelmo de escamas de dragón azul"] = {
1254969,
},
["Leotardos de escamas de dragón rojo"] = {
1254970,
},
["Botas de escórpido cargadas"] = {
1254971,
},
["Escarpes de escórpido flexibles"] = {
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
["Hombreras de escórpido flexibles"] = {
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
["Hombreras de escórpido electrificadas"] = {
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
["Hombreras de malla de ensalmador"] = {
1255004,
},
["Hombreras de malla de tramador"] = {
1255005,
},
["Hombreras de malla de clamacielos"] = {
1255006,
},
["Hombreras de malla de acechador"] = {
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
["Leotardos Plumahierro"] = {
1255012,
},
["Yelmo de oso de guerra"] = {
1255013,
},
["Guerrera de los Fauces de Madera"] = {
1255014,
},
["Armadura del Alba"] = {
1255015,
},
["Corona viva"] = {
1255016,
},
["Sombrero de gamuza azul"] = {
1255017,
},
["Pantalones de cuero trabajado"] = {
1255018,
},
["Brazales de gamuza azul"] = {
1255019,
},
["Cubrehombros de cuero trabajado"] = {
1255020,
},
["Cinturón de gamuza azul"] = {
1255021,
},
["Brazales de cuero trabajado"] = {
1255022,
},
["Hombreras de cuero maligno"] = {
1255023,
},
["Armadura de gamuza azul"] = {
1255024,
},
["Corona de cuero trabajado"] = {
1255025,
},
["Hombreras de gamuza azul"] = {
1255026,
},
["Guanteletes de cuero trabajado"] = {
1255027,
},
["Botas de cuero maligno"] = {
1255028,
},
["Pantalones de gamuza azul"] = {
1255029,
},
["Armadura de cuero trabajado"] = {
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
["Botas de cuero trabajado"] = {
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
["Cinturón de cuero trabajado"] = {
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
["Hombreras de cuero de ensalmador"] = {
1255055,
},
["Hombreras de cuero de clamacielos"] = {
1255056,
},
["Hombreras de cuero de celador"] = {
1255057,
},
["Hombreras de cuero de vagador"] = {
1255058,
},
["Hombreras de cuero de merodeador"] = {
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
["Leotardos de cuero de la sabiduría"] = {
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
["Yelmo de cuero de la sabiduría"] = {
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
["Guerrera de cuero de la sabiduría"] = {
1255097,
},
["Guerrera de cuero de jinete de la tormenta"] = {
1255098,
},
["Guerrera de cuero totémica"] = {
1255099,
},
["Guerrera de cuero de defensor"] = {
1255100,
},
["Guerrera de cuero de trampero"] = {
1255101,
},
["Guerrera de cuero de camorrista"] = {
1255102,
},
["Botas de cuero de montañero"] = {
1255103,
},
["Caperuza de cuero de la sabiduría"] = {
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
["Pantalones de cuero de la sabiduría"] = {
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
["Botas de cuero de la sabiduría"] = {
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
["Complemento medio para armadura fuerte"] = {
1255123,
},
["Complemento medio para armadura místico"] = {
1255124,
},
["Guantes de cuero de la sabiduría"] = {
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
["Armadura de cuero de la sabiduría"] = {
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
["Cinturón de cuero de la sabiduría"] = {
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
["Botas de resplandor lunar"] = {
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
["Estofado purificador"] = {
1255241,
},
["Irritante auditivo"] = {
1255924,
},
["Calor fresco"] = {
1255935,
},
["Encabular mimético morfológico en miniatura"] = {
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
["Fajín de ferviente novicio"] = {
1257369,
},
["Botas prístinas"] = {
1257370,
},
["Botas sedosas"] = {
1257371,
},
["Botas de llamas"] = {
1257372,
},
["Botas de las Sombras"] = {
1257373,
},
["Botas nacaradas"] = {
1257374,
},
["Botas brillantes"] = {
1257375,
},
["Gonela prístina de filigrana"] = {
1257376,
},
["Gonela sedosa de filigrana"] = {
1257377,
},
["Gonela de llamas de filigrana"] = {
1257378,
},
["Gonela de las Sombras de filigrana"] = {
1257379,
},
["Gonela nacarada de filigrana"] = {
1257380,
},
["Gonela brillante de filigrana"] = {
1257381,
},
["Guantes prístinos"] = {
1257382,
},
["Guantes sedosos"] = {
1257383,
},
["Guantes de llamas"] = {
1257384,
},
["Guantes de las Sombras"] = {
1257385,
},
["Guantes nacarados"] = {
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
["Fajín de llamas"] = {
1257390,
},
["Fajín de las Sombras"] = {
1257391,
},
["Fajín nacarado"] = {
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
["Leotardos de llamas de filigrana"] = {
1257396,
},
["Leotardos de las Sombras de filigrana"] = {
1257397,
},
["Leotardos nacarados de filigrana"] = {
1257398,
},
["Leotardos brillantes de filigrana"] = {
1257399,
},
["Diadema prístina"] = {
1257400,
},
["Diadema sedosa"] = {
1257401,
},
["Diadema de llamas"] = {
1257402,
},
["Diadema de las Sombras"] = {
1257403,
},
["Diadema nacarada"] = {
1257404,
},
["Diadema brillante"] = {
1257405,
},
["Gonela prístina"] = {
1257406,
},
["Gonela sedosa"] = {
1257407,
},
["Gonela de llamas"] = {
1257408,
},
["Gonela de las Sombras"] = {
1257409,
},
["Gonela nacarada"] = {
1257410,
},
["Gonela brillante"] = {
1257411,
},
["Bolsa de componentes de seda"] = {
1257412,
},
["Diadema prístina de filigrana"] = {
1257413,
},
["Diadema sedosa de filigrana"] = {
1257414,
},
["Diadema de llamas de filigrana"] = {
1257415,
},
["Diadema de las Sombras de filigrana"] = {
1257416,
},
["Diadema nacarada de filigrana"] = {
1257417,
},
["Diadema brillante de filigrana"] = {
1257418,
},
["Leotardos prístinos"] = {
1257419,
},
["Leotardos sedosos"] = {
1257420,
},
["Leotardos de llamas"] = {
1257421,
},
["Leotardos de las Sombras"] = {
1257422,
},
["Leotardos nacarados"] = {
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
["Zapatillas rabiosas"] = {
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
["Manijas ígneas"] = {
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
["Hombreras de seda terránea"] = {
1257442,
},
["Bolsa de componentes de tejido mágico"] = {
1257443,
},
["Cordón áureo"] = {
1257444,
},
["Cordón rabioso"] = {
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
["Hombreras de diezmo abisal"] = {
1257450,
},
["Hombreras de rabia abisal"] = {
1257451,
},
["Hombreras de llama abisal"] = {
1257452,
},
["Hombreras de perla abisal"] = {
1257453,
},
["Hombreras de brillo abisal"] = {
1257454,
},
["Hombreras de Luz Abisal"] = {
1257455,
},
["Puños de diezmo abisal"] = {
1257456,
},
["Puños de rabia abisal"] = {
1257457,
},
["Puños de llama abisal"] = {
1257458,
},
["Puños de perla abisal"] = {
1257459,
},
["Puños de brillo abisal"] = {
1257460,
},
["Puños de Luz Abisal"] = {
1257461,
},
["Cordón Telafantasma"] = {
1257462,
},
["Guantes de tejido terráneo"] = {
1257463,
},
["Cordón de tejido terráneo"] = {
1257464,
},
["Bolsa de componentes de paño rúnico"] = {
1257465,
},
["Ceñidor áureo"] = {
1257466,
},
["Ceñidor rabioso"] = {
1257467,
},
["Ceñidor ígneo"] = {
1257468,
},
["Ceñidor negro"] = {
1257469,
},
["Ceñidor dorado"] = {
1257470,
},
["Ceñidor radiante"] = {
1257471,
},
["Botas de tejido terráneo"] = {
1257472,
},
["Guantes áureos"] = {
1257473,
},
["Guantes rabiosos"] = {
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
["Sandalias ígneas"] = {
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
["Manto de tejido terráneo"] = {
1257485,
},
["Jubón de tejido terráneo"] = {
1257486,
},
["Puños de paño rúnico"] = {
1257487,
},
["Leotardos de tejido terráneo"] = {
1257488,
},
["Manto Telafantasma"] = {
1257489,
},
["Botas Telafantasma"] = {
1257490,
},
["Puños de tejido terráneo"] = {
1257491,
},
["Bolsa de componentes de tela lunar"] = {
1257492,
},
["Caperuza Telafantasma"] = {
1257493,
},
["Corona de tejido terráneo"] = {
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
["Cataplasma sencilla"] = {
1259330,
},
["Cataplasma ingeniosa"] = {
1259332,
1259343,
},
["Cataplasma excelente"] = {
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
["Crear bastón de draenetista"] = {
1259904,
},
["Disipar maldición"] = {
1260031,
},
["Resucitar khan"] = {
1261692,
},
["Jardín de piedra"] = {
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
["Estudio sobre toxinas"] = {
1262996,
1307396,
},
["Cabaña de pesca"] = {
1262998,
1307246,
},
["Laboratorio de doctor de peste"] = {
1263001,
1307265,
},
["Fermentador"] = {
1263005,
1307242,
},
["Bastidor para pieles"] = {
1263031,
1307395,
},
["Rueca"] = {
1263032,
1307393,
},
["Robot de reparaciones"] = {
1263034,
1307385,
},
["Recuperador Arcano"] = {
1263056,
1307223,
},
["Horno de hierro"] = {
1263067,
1307226,
},
["Hibridador de semillas"] = {
1263070,
1307387,
},
["Fundición de magma"] = {
1263071,
1307264,
},
["Forja de maestro"] = {
1263073,
1307261,
},
["Laboratorio de alquimia"] = {
1263078,
1307172,
},
["Máquina de costura"] = {
1263079,
1307391,
},
["Telar"] = {
1263080,
1307255,
},
["Forja Arcana"] = {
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
["Perniles de las profundidades marinas"] = {
1265304,
},
["Extinguir ánima del bosque"] = {
1265776,
},
["Crear ramo"] = {
1265886,
},
["Restaurar página de diario"] = {
1266339,
},
["SECUR-lengüetas"] = {
1266893,
},
["SECUR-dinamita"] = {
1266905,
1269155,
},
["SECUR-bomba de cobre"] = {
1266906,
1269161,
},
["Envoltura Ez-Thro"] = {
1266907,
},
["Bomba de cobre EZ-Thro XL"] = {
1266908,
1269192,
},
["SECUR-relleno antideslizante"] = {
1266909,
},
["SECUR-bomba de bronce"] = {
1266910,
1269216,
},
["SECUR-dinamita gigante"] = {
1266911,
1269264,
},
["SECUR-campana"] = {
1266912,
},
["Oveja de seguridad"] = {
1266913,
1269265,
},
["Mecha a prueba de fuego EZ-Thro"] = {
1266914,
},
["Mortero de bronce EZ-Thro"] = {
1266915,
1269268,
},
["Granada EZ-Thro"] = {
1266916,
1269270,
},
["SECUR-carcasa"] = {
1266917,
},
["SECUR-bomba"] = {
1266918,
1269272,
},
["Capa de campo de emergencia"] = {
1266919,
},
["Transportador de alimañas compacto"] = {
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
["SECUR-paracaídas desechable"] = {
1266923,
},
["Navaja gnómica"] = {
1266924,
},
["Despojador a distancia"] = {
1266925,
1271485,
},
["SECUR-tubo"] = {
1266926,
},
["SECUR-dinamita ingeniosa"] = {
1266927,
1269282,
},
["Casquillo EZ-Thro"] = {
1266928,
},
["Granada de torio EZ-Thro"] = {
1266929,
1269330,
},
["Bomba oscura EZ-Thro"] = {
1266930,
1269334,
},
["Bomba de maná EZ-Thro"] = {
1266931,
1269337,
},
["Transportador de campo EZ-Thro: Gadgetzan"] = {
1266932,
},
["SECUR-desgarrador de emergencia: Vista Eterna"] = {
1266933,
},
["SECUR-transportador de campo Ez-Thro: Monte Hyjal"] = {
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
["Parapente goblin ultraligero"] = {
1266938,
},
["Máquina de clima gnómica"] = {
1266939,
},
["Sigilador 52"] = {
1266940,
},
["SECUR-propulsiones de nitro"] = {
1266941,
},
["Desplazador magnético EZ-Thro"] = {
1266942,
},
["SECUR-teletransporte"] = {
1266943,
},
["Transportador del Monte Hyjal"] = {
1269339,
},
["Estofado de Hyjal de Ketharas"] = {
1269354,
},
["Pluma de tienda"] = {
1269577,
1269580,
},
["Crear albarán falsificado"] = {
1269600,
},
["Cambiaformas talentoso"] = {
1270470,
},
["Llama cargada"] = {
1270478,
},
["Pellejo más grueso"] = {
1270490,
},
["Afinidad con los tótems"] = {
1270492,
},
["Galleta con forma de alimaña"] = {
1270632,
},
["Suflé del Muro Celeste"] = {
1270633,
},
["Pinchitos de cangrejo"] = {
1270635,
},
["Pollificador"] = {
1270941,
},
["(DNT) Linken' Boots of Iron"] = {
1289404,
},
["Planeando en el aire"] = {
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
["Crear falsificación de libranza del oficial"] = {
1271422,
},
["Crear falsificación de libranza del experto"] = {
1271423,
},
["Estofado suculento"] = {
1273312,
},
["Caballo esquelético verde"] = {
1277329,
},
["Caballo esquelético oscuro"] = {
1277330,
},
["Caballo esquelético morado"] = {
1277336,
},
["Plantar semilla"] = {
1277808,
},
["Enterrando"] = {
1277874,
},
["Eliminar protección"] = {
1279523,
},
["Domesticar reptador"] = {
1280003,
},
["Domesticar zancavendavales"] = {
1280046,
},
["Red para cazar zorros"] = {
1280481,
},
["Invocar brincarráfagas musical"] = {
1281641,
},
["Herida abrasadora"] = {
1282482,
},
["Explosión Viento abrasador"] = {
1282503,
},
["Colocar carga"] = {
1282576,
},
["Abrir cofre"] = {
1282662,
},
["Sirviendo carne"] = {
1282775,
},
["Ritual de limpieza"] = {
1282953,
},
["Capturar siervo Crepuscular"] = {
1283133,
},
["Hoguera de oficial"] = {
1283400,
1307252,
},
["Invocar a Uberdiablo"] = {
1283932,
},
["Rociar brebaje"] = {
1284035,
1284701,
},
["Mod Speed 05"] = {
1284734,
},
["Zancavendavales empíreo presto"] = {
1286011,
},
["Zancavendavales regio presto"] = {
1286021,
},
["Zancavendavales tormentoso presto"] = {
1286022,
},
["Zancavendavales empíreo"] = {
1286024,
},
["Zancavendavales regio"] = {
1286025,
},
["Surcavendavales tormentoso"] = {
1286026,
},
["Invocar lobato de las nieves"] = {
1286629,
},
["Dispositivo de despliegue de estandarte centauro"] = {
1286792,
},
["Pedal de pie con forma de pezuña"] = {
1286796,
1286814,
},
["Desplegar estandarte de los centauros"] = {
1286800,
},
["Recoger agua de los baños"] = {
1286953,
},
["Lanzar semillas encantadas"] = {
1287099,
},
["Colocando vela"] = {
1287321,
},
["Colocar fardo de venado sacro"] = {
1287327,
},
["Poder robado"] = {
1287561,
1318002,
1318003,
1318004,
},
["Plátanos explosivos"] = {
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
["Bastión de tiranía"] = {
1287842,
},
["Baliza de luz de luna"] = {
1287963,
},
["Letrero de habilidad comercial de los orcos"] = {
1288237,
},
["Letrero de habilidad comercial de los enanos"] = {
1288261,
},
["Añadir cartel"] = {
1288298,
},
["Formulario para firmar"] = {
1288322,
},
["Canjear certificado"] = {
1289195,
1289196,
1289197,
1289198,
1289199,
1289200,
},
["Montón de madera para flechas"] = {
1289210,
},
["Lanza trinchadora improvisada"] = {
1289248,
},
["Indumentaria: Atuendo de magister shen'dorei"] = {
1289402,
},
["Indumentaria: Atuendo de pacificador shen'dorei"] = {
1289407,
},
["Indumentaria: Atuendo de vidente del cielo shen'dorei"] = {
1289417,
},
["Indumentaria: Atuendo de zelote Al'Aketh"] = {
1289419,
},
["Equipo de dibujo de la Liga de Expedicionarios"] = {
1289422,
},
["Llamada del zancaalta"] = {
1289490,
},
["Don del galope"] = {
1289654,
},
["Savia poderosa"] = {
1289714,
},
["Aplastar colmipálido"] = {
1289718,
},
["Reparar y recargar pilón"] = {
1289727,
},
["Hoja fantasmal"] = {
1289866,
},
["Invocar hijo de By'zaali"] = {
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
["Reducción del tiempo de reutilización de Poder cambiante"] = {
1291059,
},
["Ira de Enfurecer aumentada"] = {
1291060,
},
["Duración de Enjambre de insectos aumentada"] = {
1291061,
},
["Reducción del tiempo de reutilización de Alivio presto"] = {
1291075,
1306488,
},
["Coste de Ola de sanación reducido"] = {
1291076,
},
["Duración de Choque de llamas aumentada"] = {
1291077,
},
["Descarga de relámpagos puede activar Arma vorágine"] = {
1291078,
},
["Reducción del tiempo de reutilización de Juicio presto"] = {
1291083,
},
["Daño de Sentencia aumentado"] = {
1291086,
},
["Reducción de coste de maná de Luz Sagrada"] = {
1291089,
},
["Daño sigmoideo"] = {
1291097,
},
["Analizando debilidad"] = {
1291101,
},
["Estabilizado"] = {
1291105,
},
["Hoguera de experto"] = {
1291341,
1307237,
},
["Convertir objeto en chatarra"] = {
1293242,
},
["Obtener toxina"] = {
1291549,
},
["Abrasamiento"] = {
1291568,
},
["Eructo de Fuego"] = {
1291686,
},
["Esporidium tóxico"] = {
1291698,
},
["-25% de velocidad de movimiento"] = {
1291748,
},
["Velocidad de nado 33%"] = {
1291749,
},
["Eludir enraizamiento"] = {
1291758,
},
["Cubo de Skum"] = {
1291782,
},
["Cortando en pedazos"] = {
1291896,
},
["Bañado en oro"] = {
1291906,
},
["Improved Smelting 01"] = {
1291915,
},
["Robar y Distraer mejorados 1"] = {
1291987,
},
["Ablandado"] = {
1292008,
},
["Bastón de los Páramos de Poniente"] = {
1292011,
},
["Pinchos"] = {
1292039,
},
["Bolsa de huesos de brujo cinéreo"] = {
1292052,
},
["Señor del Castillo de Colmillo Oscuro"] = {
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
["Velo lunar"] = {
1292160,
},
["Resist Silence 04"] = {
1292222,
},
["Aterrahuargen"] = {
1292252,
},
["Resist Disorient 07"] = {
1292268,
},
["Preparar pescado"] = {
1292332,
},
["Centinela de la cumbre"] = {
1292497,
},
["Resguardo ancestral"] = {
1292532,
},
["Reducir duración de mecánica - Frenado/Enraizamiento 10"] = {
1292546,
},
["Resist Fear 04"] = {
1292574,
},
["Vagador nocturno"] = {
1292575,
},
["Lockpicking 04"] = {
1292581,
},
["Cobro de deudas"] = {
1292594,
},
["Perforar corazón"] = {
1292647,
},
["Resist Sleep 05"] = {
1292652,
},
["Caparazón con pinchos"] = {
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
["Desvanecerse"] = {
1292765,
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
["Musleras de acechador salvaje"] = {
1292937,
},
["Guanteletes de acechador salvaje"] = {
1292938,
},
["Bufas de acechador salvaje"] = {
1292939,
},
["Grebas de acechador salvaje"] = {
1292940,
},
["Pantalones de bengala de maná"] = {
1292941,
},
["Guantes de bengala de maná"] = {
1292942,
},
["Manto de bengala de maná"] = {
1292943,
},
["Botas de bengala de maná"] = {
1292944,
},
["Leotardos de justicia"] = {
1292945,
},
["Guanteletes de justicia"] = {
1292946,
},
["Bufas de justicia"] = {
1292947,
},
["Grebas de justicia"] = {
1292948,
},
["Quijotes de justicia"] = {
1292949,
},
["Guantes de justicia"] = {
1292950,
},
["Cubrehombros de justicia"] = {
1292951,
},
["Botines de justicia"] = {
1292952,
},
["Musleras de justicia"] = {
1292953,
},
["Manoplas de justicia"] = {
1292954,
},
["Espaldares de justicia"] = {
1292955,
},
["Escarpes de justicia"] = {
1292956,
},
["Pantalones de convicción"] = {
1292957,
},
["Guantes de convicción"] = {
1292958,
},
["Manto de convicción"] = {
1292959,
},
["Botines de convicción"] = {
1292960,
},
["Leotardos de convicción"] = {
1292961,
},
["Manoplas de convicción"] = {
1292962,
},
["Espaldares de convicción"] = {
1292963,
},
["Botas de convicción"] = {
1292964,
},
["Pantalones de costura nefasta"] = {
1292965,
},
["Guantes de costura nefasta"] = {
1292966,
},
["Bufas de costura nefasta"] = {
1292967,
},
["Botas de costura nefasta"] = {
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
["Bufas de corazón demoníaco"] = {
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
["Sabiduría de archimagister"] = {
1292997,
},
["Stealth 05"] = {
1293068,
},
["Sigilo 10"] = {
1293069,
},
["Paquete de baterías 9-60"] = {
1293085,
1293088,
},
["Pincho de espinas"] = {
1293183,
},
["Garra de Agamaggan"] = {
1293199,
},
["Fetiche nefasto"] = {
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
["El amor duele"] = {
1293482,
},
["Invocar sabueso"] = {
1293501,
},
["Asesino de hierba"] = {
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
["Probabilidad de golpe crítico con Destello de Luz aumentada"] = {
1293544,
},
["Frasco de acierto natural"] = {
1293559,
1293740,
1293743,
},
["Frasco de agresividad natural"] = {
1293560,
1293741,
},
["Frasco de precisión natural"] = {
1293561,
1293742,
},
["Frasco de presteza natural"] = {
1293562,
},
["Rodela de caminadolor"] = {
1293701,
},
["Cercenahechizos"] = {
1293714,
},
["Puños de puerco"] = {
1293783,
},
["Cuchilla Sagrada"] = {
1293787,
},
["Tónico de purificación Pielcorteza"] = {
1293800,
},
["Vaina de semilla reanimadora"] = {
1293805,
},
["Sello de ferocidad de celador"] = {
1293806,
},
["Sello de luminosidad de celador"] = {
1293807,
},
["Sello de cuidado de celador"] = {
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
["Flecha Plumaveloz"] = {
1293849,
},
["Bala golpeveloz"] = {
1293850,
},
["Péndulo de Fatalidad"] = {
1293881,
},
["Consumir energías viles"] = {
1293986,
},
["Mermelada patadulce"] = {
1294014,
},
["Encantar guantes: garra de loto"] = {
1294054,
},
["Obsidiana blanca"] = {
1294055,
},
["Defensor de los Pielcorteza"] = {
1294063,
1318514,
},
["Centinela de roca"] = {
1294064,
},
["Aspectos de condena"] = {
1294234,
},
["Desviando"] = {
1294243,
},
["Calientapezuñas de centauro"] = {
1294289,
},
["Autoridad Farraki"] = {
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
["Proc de Autoenergizar 88"] = {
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
["Sable del alba rayado"] = {
1294897,
},
["Sable terroescarcha"] = {
1294939,
},
["Aterraserpientes"] = {
1295039,
},
["Fauces de Min'loth"] = {
1295064,
},
["Corazón del primigenio"] = {
1295233,
},
["Botas empapadas"] = {
1295267,
},
["Prototipo de tallacaminos"] = {
1295270,
},
["Robot repartidor de Vista Eterna"] = {
1295271,
},
["Busca de sacerdote paracaidista"] = {
1295272,
1318317,
},
["Recuerdos de batalla"] = {
1295298,
},
["Caballo de guerra esquelético ocre"] = {
1295387,
},
["Vela de amparo"] = {
1295608,
},
["Gas del Pantano de Clarofluvial"] = {
1295639,
},
["Zancavendavales umbrío"] = {
1295678,
},
["Zancavendavales umbrío presto"] = {
1295683,
},
["Tónico de Tessa"] = {
1295688,
},
["Imbuir llama inferior"] = {
1295720,
},
["Peñasco Bolder'ok"] = {
1295736,
},
["Invocar pollo salvaje"] = {
1295738,
},
["Pudrir"] = {
1295744,
},
["Estofado de marisco salobre"] = {
1295805,
},
["Colmillopálido sencillo"] = {
1295834,
},
["[DNT] Test Item Internal Only"] = {
1295904,
},
["Familiar rata"] = {
1296202,
},
["Imbuir cuchillo escalofriante"] = {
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
["Guantes de vómito venenoso"] = {
1297120,
},
["Cordón de vómito venenoso"] = {
1297121,
},
["Escarpines de vómito venenoso"] = {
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
["Garras de ampollabilis"] = {
1297126,
},
["Faja de ampollabilis"] = {
1297127,
},
["Botas de ampollabilis"] = {
1297128,
},
["Garras de descarnacolmenas"] = {
1297129,
},
["Faja de descarnacolmenas"] = {
1297130,
},
["Botas de descarnacolmenas"] = {
1297131,
},
["Apretadoras de escamatripa"] = {
1297132,
},
["Cinturón de escamatripa"] = {
1297133,
},
["Botines de escamatripa"] = {
1297134,
},
["Apretadoras de guardacrías"] = {
1297135,
},
["Cinturón de guardacrías"] = {
1297136,
},
["Botines de guardacrías"] = {
1297137,
},
["Mandiletes acuchillavísceras"] = {
1297138,
},
["Ajustador acuchillavísceras"] = {
1297139,
},
["Apisonadoras acuchillavísceras"] = {
1297140,
},
["Mandiletes de señor del nido"] = {
1297141,
},
["Ajustador de señor del nido"] = {
1297142,
},
["Apisonadoras de señor del nido"] = {
1297143,
},
["Lanza reforjada"] = {
1297357,
},
["Ritual de purificación"] = {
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
["Invocar cieno excitable"] = {
1297608,
},
["Poder reciclado"] = {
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
["Conobarba"] = {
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
["Rellenar calabacino para beber"] = {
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
["Reducir toda la amenaza 02"] = {
1298502,
},
["Reducir toda la amenaza 04"] = {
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
["Fragmento de runa explosivo"] = {
1298707,
},
["Disparo de aire comprimido"] = {
1312745,
},
["¡Todo vale!"] = {
1299095,
},
["Invocar cebito amargo"] = {
1299341,
},
["Azote demoníaco"] = {
1299440,
},
["Descargas de relámpagos de Ramstein"] = {
1299443,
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
["Succión de sangre"] = {
1299948,
},
["Resistir sueño 03"] = {
1300001,
},
["Abrasión de Escarcha"] = {
1300128,
},
["Al borde de la desesperación"] = {
1300141,
},
["Cachiporrazo"] = {
1300209,
},
["Fuerza de vida"] = {
1300356,
},
["En guardia"] = {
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
["Enviar señal a Jurgens"] = {
1300739,
1300740,
},
["Alma liberadora"] = {
1300744,
},
["El corazón de la montaña"] = {
1300752,
},
["Esfera embrujada"] = {
1300754,
},
["Resistir sangrado 10"] = {
1300755,
},
["Matanza"] = {
1300783,
},
["Gracia de los Siete"] = {
1300890,
},
["Resistir embelesamiento 10"] = {
1300925,
},
["Resistir miedo 08"] = {
1301126,
},
["Increased Hit Chance - Ranged - 03"] = {
1301127,
},
["Crisálida transformadora"] = {
1301167,
1316049,
},
["Fulgorvino de Lunargenta perpetuo"] = {
1301195,
},
["Malla nublada cieloforjada"] = {
1301421,
},
["Muñequeras nubladas cieloforjadas"] = {
1301422,
},
["Guanteletes nublados cieloforjados"] = {
1301423,
},
["Cadena nublada cieloforjada"] = {
1301424,
},
["Musleras nubladas cieloforjadas"] = {
1301425,
},
["Grebas nubladas cieloforjadas"] = {
1301426,
},
["Arnés nublado tejido por el viento"] = {
1301427,
},
["Brazales nublados tejidos por el viento"] = {
1301428,
},
["Guantes nublados tejidos por el viento"] = {
1301429,
},
["Cinturón nublado tejido por el viento"] = {
1301430,
},
["Calzas nubladas tejidas por el viento"] = {
1301431,
},
["Botas nubladas tejidas por el viento"] = {
1301432,
},
["Chaleco nublado hilado por el viento"] = {
1301433,
},
["Guardabrazos nublados hilados por el viento"] = {
1301434,
},
["Mitones nublados hilados por el viento"] = {
1301435,
},
["Correa nublada hilada por el viento"] = {
1301436,
},
["Pantalones nublados hilados por el viento"] = {
1301437,
},
["Borceguíes nublados hilados por el viento"] = {
1301438,
},
["Jubón nublado cosido por la tormenta"] = {
1301439,
},
["Puños nublados cosidos por la tormenta"] = {
1301440,
},
["Manijas nubladas cosidas por la tormenta"] = {
1301441,
},
["Cordón nublado cosido por la tormenta"] = {
1301442,
},
["Leotardos nublados cosidos por la tormenta"] = {
1301443,
},
["Zapatos nublados cosidos por la tormenta"] = {
1301444,
},
["Malla de anillas azur cieloforjada"] = {
1301445,
},
["Muñequeras azures cieloforjadas"] = {
1301446,
},
["Guanteletes azures cieloforjados"] = {
1301447,
},
["Cadena azur cieloforjada"] = {
1301448,
},
["Musleras azures cieloforjadas"] = {
1301449,
},
["Grebas azures cieloforjadas"] = {
1301450,
},
["Arnés azur tejido por el viento"] = {
1301451,
},
["Brazales azures tejidos por el viento"] = {
1301452,
},
["Guantes azures tejidos por el viento"] = {
1301453,
},
["Cinturón azur tejido por el viento"] = {
1301454,
},
["Calzas azures tejidas por el viento"] = {
1301455,
},
["Botas azures tejidas por el viento"] = {
1301456,
},
["Chaleco azur hilado por el viento"] = {
1301457,
},
["Guardabrazos azures hilados por el viento"] = {
1301458,
},
["Mitones azures hilados por el viento"] = {
1301459,
},
["Correa azur hilada por el viento"] = {
1301460,
},
["Pantalones azures hilados por el viento"] = {
1301461,
},
["Borceguíes azures hilados por el viento"] = {
1301462,
},
["Jubón azur cosido por la tormenta"] = {
1301463,
},
["Puños azures cosidos por la tormenta"] = {
1301464,
},
["Manijas azures cosidas por la tormenta"] = {
1301465,
},
["Cordón azur cosido por la tormenta"] = {
1301466,
},
["Leotardos azures cosidos por la tormenta"] = {
1301468,
},
["Zapatos azures cosidos por la tormenta"] = {
1301469,
},
["Yelmo nublado cieloforjado"] = {
1301526,
},
["Espaldares nublados cieloforjados"] = {
1301527,
},
["Caperuza nublada tejida por el viento"] = {
1301528,
},
["Bufas nubladas tejidas por el viento"] = {
1301529,
},
["Cobertura nublada hilada por el viento"] = {
1301530,
},
["Mantones nublados hilados por el viento"] = {
1301531,
},
["Capucha nublada cosida por la tormenta"] = {
1301532,
},
["Cubrehombros nublados cosidos por la tormenta"] = {
1301533,
},
["Yelmo azur cieloforjado"] = {
1301534,
},
["Espaldares azures cieloforjados"] = {
1301535,
},
["Caperuza azur tejida por el viento"] = {
1301536,
},
["Bufas azures tejidas por el viento"] = {
1301537,
},
["Cobertura azur hilada por el viento"] = {
1301538,
},
["Mantones azures hilados por el viento"] = {
1301539,
},
["Capucha azur cosida por la tormenta"] = {
1301540,
},
["Cubrehombros azures cosidos por la tormenta"] = {
1301541,
},
["Caminante de las llamas"] = {
1301625,
},
["Kodo de carga"] = {
1301636,
},
["Emisor de anulación de cosechador"] = {
1301683,
1302161,
},
["Junco maderahelecho"] = {
1301707,
1318326,
1318327,
},
["Envío a la torre de entrada colocado"] = {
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
["Invocar lobato de pradera"] = {
1302196,
},
["Lectura mental"] = {
1302205,
},
["Imbuir ataque"] = {
1302217,
},
["Imbuir fardollama"] = {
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
["Vigilante"] = {
1302264,
},
["Machacapiedras"] = {
1302279,
},
["Imbuir Escarcha"] = {
1302283,
},
["Imbuir cuchillo helado"] = {
1302284,
},
["Familiar rana"] = {
1302285,
},
["Liberación de Khadgar"] = {
1302297,
},
["Reprimenda elemental"] = {
1302301,
},
["Familiar gato"] = {
1302303,
},
["Imbuir llama"] = {
1302304,
},
["Imbuir fardoescarcha"] = {
1302305,
},
["Imbuir precisión"] = {
1302306,
1302310,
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
["Imbuir llama superior"] = {
1302311,
},
["Imbuir escarcha superior"] = {
1302312,
},
["Tallar mente"] = {
1302341,
},
["Fuego xorothiano"] = {
1302343,
},
["Podadora"] = {
1302344,
},
["Robar y Distraer mejorados 02"] = {
1302345,
},
["Resistir miedo 10"] = {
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
["Aumentar daño a no-muertos 01"] = {
1302545,
},
["Botas de anillas de cobre toscas"] = {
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
["Reflejo de espejismo"] = {
1302833,
},
["Semilla de flor mística"] = {
1302874,
1317283,
},
["Raciones de Vagayermos"] = {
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
["Habilidoso"] = {
1303457,
},
["Incienso esparcido"] = {
1303509,
1310133,
},
["Crear incienso"] = {
1303520,
1310132,
},
["Estandarte Escarlata"] = {
1303543,
},
["Lanzar piedra de hogar"] = {
1303869,
},
["Piedra de hogar"] = {
1315212,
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
["Fragmento de la Escama"] = {
1305424,
},
["Llamada de la matrona"] = {
1305732,
},
["Caminarboledas"] = {
1306076,
},
["Indumentaria: Ropa para exteriores de aventurero veterano"] = {
1306128,
},
["Luna tejida"] = {
1306158,
},
["Marca de viajero"] = {
1306267,
},
["Resistir frenado/enraizamiento 15"] = {
1306362,
},
["Restaurar amuleto de Mathystra"] = {
1306410,
},
["Amuleto de Mathystra"] = {
1306411,
},
["Aumentar probabilidad de golpe crítico de Choque Sagrado"] = {
1306429,
},
["Aumento de valor de bloqueo de Escudo Sagrado"] = {
1306433,
},
["Probabilidad de crítico de Ola de sanación inferior"] = {
1306448,
},
["Probabilidad de que Lacerar reinicie Destrozar"] = {
1306483,
},
["Antorcha de luz"] = {
1306520,
},
["Tratado sobre firmeza"] = {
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
["Ídolo de los gemelos osunos"] = {
1306525,
},
["Ceñidor de Saucoancestro"] = {
1306526,
},
["Collera de forajido"] = {
1306527,
},
["Pantalones de Saucoancestro"] = {
1306528,
},
["Espaldares de la eternidad"] = {
1306529,
},
["Guardamuñecas tranquilos"] = {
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
["Hacha de defensor del bosque"] = {
1306534,
},
["Martilloverde"] = {
1306535,
},
["Escudo siempreverde"] = {
1306536,
},
["Escarpes de torio agotados"] = {
1306537,
},
["Guanteletes de torio pesados"] = {
1306538,
},
["Quijotes de azerothium"] = {
1306539,
},
["Togas de devastación ígnea"] = {
1306540,
},
["Cordón imbuido de maná"] = {
1306541,
},
["Botas incrustadas de helada"] = {
1306542,
},
["Capa vil"] = {
1306543,
},
["Capa de tierra y cielo"] = {
1306544,
},
["Bolsa de almas de sangrevil"] = {
1306545,
},
["SECUR-mira de ultraprecisión"] = {
1306546,
1307050,
},
["Rifle de francotirador hiperlujoso Mk XVII"] = {
1306547,
},
["Reducir duración de tipo de disipación - Enfermedad 15"] = {
1306607,
},
["Convocar centinela"] = {
1306608,
},
["Pudrecuchilla"] = {
1306622,
},
["Recogiendo nieve"] = {
1306628,
},
["Caminante de arboleda caído"] = {
1306632,
},
["Eficiencia - Maná 01"] = {
1306650,
},
["Florespora"] = {
1306672,
},
["Baluarte de estaciones perdidas"] = {
1306676,
},
["Resistir miedo 05"] = {
1306680,
},
["Aumentar golpe con mano izquierda 2"] = {
1306681,
},
["Reflexión"] = {
1306682,
},
["Gran yelmo del coloso"] = {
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
["Colgante del Celador del Cielo"] = {
1306759,
},
["Disparo de tormenta"] = {
1306765,
},
["Tratado del cielo salvaje"] = {
1306786,
},
["Mod. de probabilidad de crítico según salud del objetivo 06%"] = {
1306900,
},
["Colmillo del desolado"] = {
1306905,
},
["Zancaescarcha"] = {
1306908,
},
["Yjn'raathma, Espada del Viento Quedo"] = {
1306933,
},
["Ojo del Viejo Acechapenumbras"] = {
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
["Máscara de hablafantasmas"] = {
1307334,
},
["Ídolo de la Corte Salvaje"] = {
1307400,
},
["Piedra de Goaz"] = {
1307423,
1308528,
},
["Raíz enredadora"] = {
1307508,
},
["Estrella llameante"] = {
1307509,
},
["Voluntad del vincularraíces"] = {
1307519,
},
["Devastador del cielo"] = {
1307696,
},
["Placa de guerra de carga"] = {
1307760,
},
["Corteza de la escama"] = {
1307792,
},
["Luz en la oscuridad"] = {
1307940,
},
["Robar y Distraer mejorados 3"] = {
1307943,
},
["Leotardos de sable de la noche"] = {
1308020,
},
["Acechabosques"] = {
1308022,
},
["Albaflor"] = {
1308023,
},
["Semilla de la eternidad"] = {
1308118,
},
["Prisma de dualidad"] = {
1308128,
},
["Ajustador caprichoso"] = {
1308178,
},
["Faja de cacharros"] = {
1308179,
},
["Cordón ruidoso"] = {
1308180,
},
["Correa dentada"] = {
1308182,
},
["Gafas moldeables"] = {
1308183,
},
["Gafas dobladas"] = {
1308184,
},
["Gafas con un botón atascado"] = {
1308185,
},
["Gafas abolladas"] = {
1308186,
},
["Carne de garrapútrea maligno"] = {
1308246,
},
["Don de Cenarius"] = {
1308250,
},
["Invocar ardilla ventosombra"] = {
1308283,
},
["Correnieves"] = {
1308351,
1308352,
},
["Crear escrito de Dalaran"] = {
1308377,
},
["División"] = {
1308463,
},
["Frío extremo"] = {
1308511,
1308516,
},
["Guía de Ursoc"] = {
1308520,
},
["Sabiduría de Ursol"] = {
1308531,
},
["Espaldares de cumbres quebradas"] = {
1308764,
},
["Guardatalud"] = {
1308769,
1308770,
},
["Zancos de Aguaserena"] = {
1308816,
},
["Malexcalibur"] = {
1308843,
},
["Invocar a Weevil K. Neevil"] = {
1308870,
},
["Purificación de agarreveneno"] = {
1308911,
},
["Guardia de la madre"] = {
1308917,
},
["Tótem de los ancianos"] = {
1308939,
},
["Púa de Buriza-Do"] = {
1309005,
},
["Ídolo de atracción primordial"] = {
1309062,
},
["Mordedura de Falla"] = {
1309191,
},
["Garramanada cerúleo"] = {
1309208,
},
["Resistir frenado/enraizamiento 10"] = {
1309230,
},
["Perneras de la llama de la cosecha"] = {
1309241,
},
["Montura sable de celador negro"] = {
1309268,
},
["Montura sable de celador marrón"] = {
1309270,
},
["Montura sable de celador gris"] = {
1309271,
},
["Montura sable de celador blanco"] = {
1309272,
},
["!deepS"] = {
1309283,
},
["Avatar de la venganza"] = {
1309318,
},
["Colmillo izquierdo de Umbrinoth"] = {
1309320,
},
["Colmillo derecho de Umbrinoth"] = {
1309322,
},
["Montura demosaurio negro"] = {
1309346,
},
["Montura demosaurio azul"] = {
1309347,
},
["Montura demosaurio verde"] = {
1309348,
},
["Montura demosaurio morado"] = {
1309349,
},
["Montura demosaurio blanco"] = {
1309350,
},
["Armas de los Renegados"] = {
1309369,
},
["Montura alce de druida negro"] = {
1309377,
},
["Montura alce de druida blanco"] = {
1309379,
},
["Montura alce de druida verde"] = {
1309380,
},
["Montura alce de druida gris"] = {
1309381,
},
["Compañero fiel de aventurero veterano"] = {
1309405,
},
["Antorcha de vigilante nocturno"] = {
1309410,
},
["Invocar a Pachimari"] = {
1309420,
},
["Ira de la Tierra"] = {
1309422,
},
["Cría de zancavendavales"] = {
1309423,
},
["Invocar mascota fúrbolg negro"] = {
1309436,
},
["Invocar mascota fúrbolg marrón"] = {
1309437,
},
["Invocar mascota fúrbolg gris"] = {
1309438,
},
["Invocar mascota fúrbolg canela"] = {
1309439,
},
["Invocar mascota fúrbolg blanco"] = {
1309440,
},
["Presa de la tormenta"] = {
1309442,
},
["Invocar mascota ent morado"] = {
1309501,
},
["Invocar mascota ent rojo"] = {
1309503,
},
["Invocar mascota ent azul"] = {
1309504,
},
["Invocar mascota ent gris"] = {
1309505,
},
["Invocar mascota ent naranja"] = {
1309506,
},
["Invocar mascota ent amarillo"] = {
1309507,
},
["Garra de invocamareas"] = {
1309539,
},
["Invocar cucaracha apestada"] = {
1309545,
},
["Invocar curiana de Entrañas"] = {
1309546,
},
["Invocar boa de la selva"] = {
1309547,
},
["Mandoble de las dos lunas"] = {
1309550,
},
["Pezuñallama hirviente"] = {
1309551,
},
["Pozo de viento shen'dorei"] = {
1309618,
},
["Talismán rompellamas"] = {
1315878,
},
["Cartera de pociones"] = {
1309685,
},
["Invocar ardilla de campo marrón"] = {
1309730,
},
["Invocar ardilla de campo roja"] = {
1309736,
},
["Invocar conejo marrón"] = {
1309752,
},
["Confundir bestia"] = {
1309788,
},
["Velocidad de Krol'Dok"] = {
1310015,
},
["Hoja de cortador suelta"] = {
1310168,
},
["Conjurar rifle"] = {
1310181,
},
["Invocar zergling"] = {
1310330,
},
["Rellenando ampolla"] = {
1310594,
},
["Sudario de Cuna del Invierno"] = {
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
["Caparazón ardiente"] = {
1314040,
},
["Invocar a prole de cóndor"] = {
1314120,
},
["Llama renovadora"] = {
1314412,
},
["Sello de rompededos"] = {
1314784,
},
["Aguijón venenoso"] = {
1314888,
},
["Faltriquera de aperitivos de Zarla"] = {
1315190,
1318104,
},
["Crear piedra de hogar escarlata"] = {
1315213,
},
["Actualizar interacciones"] = {
1315226,
},
["Invocar prole de zancaalta"] = {
1315267,
},
["Toque lunar"] = {
1315339,
},
["Invocar minfernal"] = {
1315451,
},
["Talismán"] = {
1315557,
},
["Llanto de aullador"] = {
1330916,
},
["Hocico de morropala de la suerte"] = {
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
["Embate doble"] = {
1315972,
},
["Runa del deber"] = {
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
["Sello de vudú Lanza Negra"] = {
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
["Tobillo rajado"] = {
1316346,
},
["Invocar minimulo"] = {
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
["Maestro de arena"] = {
1317285,
},
["Rayo reductor gnómico"] = {
1317286,
},
["Golpe forjador"] = {
1317432,
},
["Mina cubierta de moco"] = {
1317446,
},
["Velocidad de pantano"] = {
1317486,
},
["Encender lámpara"] = {
1317605,
},
["Brújula de Smotts"] = {
1317740,
},
["Bolsa de bombas de cobre"] = {
1317958,
},
["Bolsa de bombas de bronce"] = {
1317959,
},
["Bolsa de bombas de hierro"] = {
1317960,
},
["Bolsa de bombas Hierro Negro"] = {
1317961,
},
["Martillo de herrería resquebrajado"] = {
1317962,
},
["Martillo de herrería de mitril"] = {
1317963,
},
["Martillo de herrería de arcanita"] = {
1317964,
},
["Bolsa de bombas pequeña"] = {
1318034,
},
["Bolsa de bombas"] = {
1318062,
},
["Bolsa de bombas grande"] = {
1318069,
},
["Bombas enormes"] = {
1318123,
},
["Sello incansable de asaltante"] = {
1318129,
1318130,
},
["Poder ancestral"] = {
1318159,
},
["Conmocionado"] = {
1318163,
},
["Cráneo agrietado"] = {
1318178,
},
["Gran maestro de arena"] = {
1318318,
},
["Broche del Bosque de las Runas perfumado"] = {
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
["Golpe crítico aumentado 1: cuerpo a cuerpo y a distancia"] = {
1318954,
},
["Golpe crítico aumentado 1: hechizos"] = {
1318956,
},
["Pala de asaltatumbas"] = {
1319047,
},
["Cohete morado pequeño"] = {
1319154,
},
["Cohete blanco pequeño"] = {
1319155,
},
["Cohete amarillo pequeño"] = {
1319156,
},
["Cohete morado grande"] = {
1319157,
},
["Cohete blanco grande"] = {
1319158,
},
["Cohete amarillo grande"] = {
1319159,
},
["Ristra de cohetes morados"] = {
1319160,
},
["Traca de cohetes blancos"] = {
1319161,
},
["Ristra de cohetes amarillos"] = {
1319162,
},
["Traca de cohetes morados grandes"] = {
1319163,
},
["Ristra de cohetes blancos grandes"] = {
1319164,
},
["Ristra de cohetes amarillos grandes"] = {
1319165,
},
["Invocar a Cerracuervo"] = {
1319256,
},
["Pez coraza de placas"] = {
1319313,
},
["Motivado"] = {
1319421,
},
["Velocidad de Krol'dok"] = {
1319423,
1319426,
1319427,
},
["Obsequio festivo misterioso"] = {
1319453,
},
["Corazón floreciente"] = {
1320093,
},
["Partedientes"] = {
1320269,
},
["Collar de cuerno negro"] = {
1320330,
1320332,
},
["Vientos del desierto"] = {
1320579,
},
["Liberar enjambre"] = {
1320658,
},
["Invocar engendro de Grubthor"] = {
1320758,
},
["Repara la lanza de Atal'ai."] = {
1320864,
},
["Lanzar corazón de cristal"] = {
1320898,
},
["Moneda de plata brillante"] = {
1321320,
},
["Fuego de la Fundición Sagrado"] = {
1322218,
},
["Trituracuerpos"] = {
1322303,
},
["Vara para remover de Cocinitas"] = {
1322312,
},
["¡Bien!"] = {
1322587,
},
["Almuerzo de Kyle"] = {
1323075,
},
["Kill Credit"] = {
1325859,
},
["Resistir al miedo 2"] = {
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
["Remover tierra"] = {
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
["Elixir de intelecto interminable"] = {
1327736,
},
["Elixir de poder interminable"] = {
1327737,
},
["Elixir de sanación interminable"] = {
1327738,
},
["Elixir de rapidez interminable"] = {
1327751,
},
["Elixir de oportunidad interminable"] = {
1327753,
},
["Pergamino de entereza interminable"] = {
1327754,
},
["Elixir de maná interminable"] = {
1328032,
},
["Elixir de crecimiento interminable"] = {
1328118,
},
["Pergamino de velocidad interminable"] = {
1328119,
},
["Elixir de experiencia interminable"] = {
1328127,
},
["Lanzar polvo violeta"] = {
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
["Purificando"] = {
1314297,
},
["Arcanum de vinculación"] = {
1314331,
},
["Colocar empuñadura ancestral"] = {
1314774,
},
["Espíritu shen'dorei"] = {
1321504,
},
["Manada de lobos espectrales"] = {
1321233,
},
["Indumentaria: armadura dorada del maestro del acero"] = {
1323998,
},
["Rosita"] = {
1297823,
},
["Anciano floreciente"] = {
142880,
},
["Indumentaria: ropajes de pescador de Aguasmansas"] = {
1236676,
},
["Tienda de aventurero"] = {
1325145,
},
["Tortuga marina verde"] = {
1321200,
},
["Gill'el"] = {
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
["Pedrada más grande en la cara"] = {
1306816,
},
["Pedrada en la cara"] = {
1309967,
},
["Electrochoques con toma de tierra"] = {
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
