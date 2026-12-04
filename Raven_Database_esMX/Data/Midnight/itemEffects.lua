local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Toque mortífero"] = {
5,
},
["Suicidio"] = {
7,
},
["Aturdir"] = {
56,
17308,
23454,
},
["Celeridad"] = {
13533,
21165,
28507,
44484,
44598,
67683,
74198,
74199,
91173,
107983,
107984,
107987,
107989,
109710,
109712,
109743,
109745,
109775,
109777,
109788,
109790,
109803,
109805,
144238,
165531,
166354,
245705,
340087,
},
["Invisibilidad"] = {
11392,
155167,
168223,
175833,
},
["Vanguardia"] = {
395117,
},
["Esquivar"] = {
13931,
25086,
44489,
46594,
},
["Desmembramiento"] = {
310689,
},
["Descarga de Escarcha"] = {
13439,
144251,
},
["Polimorfia"] = {
28271,
61025,
61305,
61721,
61780,
126819,
161353,
161354,
161355,
277787,
277792,
389324,
391622,
460392,
},
["Ojo de Kilrogg"] = {
145731,
},
["Caída lenta"] = {
12438,
},
["Bola de Fuego"] = {
133,
10578,
13438,
16413,
16415,
18082,
18199,
21162,
49512,
},
["Escudo de Fuego"] = {
11350,
},
["Corrupción"] = {
13530,
16985,
17510,
18656,
},
["Defensa"] = {
3220,
13635,
},
["Invocar esqueleto"] = {
17490,
69206,
},
["Muerte de área (TEST)"] = {
265,
},
["Escudo de tierra"] = {
377874,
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
27089,
29007,
34291,
43154,
43182,
43183,
43706,
52911,
80166,
80167,
94468,
105209,
105221,
105232,
113703,
118358,
148922,
160599,
303634,
303680,
314646,
348436,
369161,
369162,
394350,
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
5005,
5006,
5007,
6410,
7737,
10256,
10257,
18229,
18230,
18232,
18233,
18234,
22731,
24005,
24707,
24800,
24869,
25660,
27094,
29008,
29073,
32112,
33253,
33255,
33258,
33260,
33262,
33264,
33266,
33269,
33725,
35270,
35271,
40543,
40768,
41030,
43180,
43763,
43777,
45548,
46683,
46812,
46898,
53283,
58886,
61874,
64056,
65418,
65419,
65420,
65421,
65422,
71068,
71071,
71073,
71074,
80168,
80169,
87544,
87566,
87567,
87568,
87570,
87571,
87572,
87573,
87577,
87584,
87586,
87587,
87588,
87594,
87595,
87597,
87599,
87601,
87602,
87604,
87636,
87637,
104235,
105233,
108029,
108033,
108034,
114726,
160598,
182080,
185785,
191876,
192000,
192126,
215752,
217878,
225737,
226803,
226806,
227229,
254065,
262265,
262569,
274910,
274911,
281605,
281606,
314648,
348439,
354058,
359070,
369156,
369159,
396917,
410668,
427553,
452276,
452319,
1269922,
1286535,
1290925,
1290926,
1291822,
1291825,
1291827,
1291838,
1291839,
1291840,
1291841,
1291842,
1291843,
1291844,
1291845,
1291847,
1291848,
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
28499,
41617,
41618,
43186,
78990,
105709,
},
["Poción de sanación"] = {
439,
440,
441,
2024,
4042,
17534,
28495,
41619,
41620,
43185,
53670,
78989,
105708,
139493,
1251230,
},
["Caballo marrón"] = {
458,
},
["Lobo grisáceo"] = {
459,
},
["Espinas"] = {
15438,
429001,
},
["Semental blanco"] = {
16083,
},
["Semental negro"] = {
470,
},
["Palomino"] = {
16082,
},
["Pinto"] = {
472,
},
["Eliminar maldición"] = {
192438,
},
["Aprendiendo"] = {
483,
55884,
152461,
155868,
155870,
155872,
156520,
156521,
156522,
156523,
156524,
156769,
161384,
161386,
161387,
161388,
161389,
161390,
161391,
161392,
161787,
161788,
161825,
161854,
161855,
161856,
161857,
161996,
161997,
162001,
162002,
162003,
162005,
162006,
162007,
162008,
162009,
162010,
162012,
162013,
162014,
162015,
162016,
162017,
162018,
162019,
162020,
162021,
162022,
162023,
162024,
162025,
162030,
162031,
162032,
162033,
162034,
162035,
162036,
162037,
162038,
162039,
162040,
162041,
162042,
162043,
162044,
162045,
162046,
162047,
162048,
162049,
162050,
165730,
171206,
171210,
171211,
171212,
171213,
171214,
171215,
171216,
171217,
171218,
171219,
171220,
171544,
171546,
171547,
185609,
213820,
341427,
354484,
397825,
397826,
409007,
412282,
425955,
},
["Disipar magia"] = {
16908,
},
["Caminar sobre el agua"] = {
11319,
391890,
},
["Lobo negro"] = {
64658,
},
["Lobo rojo"] = {
16080,
},
["Lobo gris"] = {
580,
},
["Lobo invernal"] = {
581,
},
["Desvanecerse"] = {
12685,
},
["Armadura menor"] = {
673,
},
["Descarga de las Sombras"] = {
7617,
7619,
13480,
14106,
18138,
18205,
18214,
18217,
29626,
69211,
69212,
144246,
144250,
144258,
144268,
144271,
144272,
144320,
},
["Invocar manáfago"] = {
691,
8176,
8712,
},
["Invocar abisario"] = {
697,
7728,
9221,
9222,
25112,
30208,
},
["Ritual de invocación"] = {
67829,
74793,
},
["Dormir"] = {
700,
1090,
9160,
},
["Maldición de debilidad"] = {
8552,
},
["Invocar súcubo"] = {
712,
8674,
9223,
9224,
},
["Veneno"] = {
13518,
16400,
16401,
17330,
18077,
18197,
18208,
38615,
144248,
144265,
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
27030,
27031,
45543,
45544,
51809,
51827,
74553,
74554,
74555,
102694,
102695,
161255,
170401,
202850,
202852,
221409,
232495,
267198,
267199,
310944,
310945,
410220,
430836,
462162,
462167,
1229384,
1293411,
},
["Desgarrar"] = {
13318,
17153,
17504,
18078,
18200,
144263,
144264,
472175,
},
["Rejuvenecimiento"] = {
8070,
93932,
},
["Separación"] = {
361151,
396706,
441303,
441304,
},
["Fervor"] = {
806,
429389,
436460,
},
["Equitación"] = {
13947,
},
["Té verde"] = {
833,
},
["Talismán de la marea"] = {
835,
},
["Rajar"] = {
146136,
148233,
},
["Muro de escudo"] = {
372406,
},
["Robar"] = {
192986,
},
["Sacrificio"] = {
140271,
},
["Sanación en cadena"] = {
1064,
},
["Destripar"] = {
1251228,
},
["Golpe crítico"] = {
74201,
74230,
165540,
165542,
},
["Ojo frío"] = {
1139,
},
["Joe's God Mode"] = {
1234,
},
["Rastrear bestias"] = {
210065,
},
["Cargando"] = {
1538,
1238250,
1238251,
1238252,
1238256,
1238257,
1238258,
1238259,
},
["Bengala"] = {
10113,
183685,
},
["Atontado"] = {
13496,
},
["Sigilo"] = {
25083,
70456,
1224598,
},
["Esfumarse"] = {
131364,
361061,
397209,
397301,
397302,
441490,
441491,
},
["Explosión de cohetes"] = {
1940,
},
["Ruptura"] = {
46700,
},
["Fuego infernal"] = {
376361,
397667,
397669,
397671,
},
["Traslación"] = {
361137,
427053,
436455,
439081,
},
["Disparo a la cabeza"] = {
201360,
},
["Sanar"] = {
10577,
14053,
59195,
62352,
181867,
},
["Fogonazo"] = {
18816,
145727,
},
["Contrahechizo"] = {
29443,
},
["Aliviar"] = {
74195,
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
["Elixir de agilidad inferior"] = {
2333,
},
["Poción de presteza"] = {
2335,
},
["Elixir de lenguas"] = {
2336,
},
["Fuerza de león"] = {
2367,
},
["Poción rejuvenecimiento"] = {
2370,
22729,
28517,
53761,
78992,
},
["Agilidad menor"] = {
2374,
7779,
7867,
13419,
},
["Entereza menor"] = {
2378,
},
["Velocidad"] = {
2379,
14530,
53908,
60609,
74193,
126599,
},
["Toga de lino roja"] = {
2389,
},
["Toga de lana gris"] = {
2403,
},
["Encontrar tesoro"] = {
166352,
},
["Pastel de hígado de dentosangre"] = {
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
["Cocina"] = {
109659,
113957,
},
["Bloquear con escudo"] = {
394809,
},
["Minería"] = {
13612,
},
["Buscar minerales"] = {
2580,
},
["Choque"] = {
26415,
},
["Lobo fantasmal"] = {
361620,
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
["Lanzar"] = {
44012,
303328,
320670,
351306,
},
["Costillas de jabalí a la cerveza"] = {
2795,
},
["Hoja afilada"] = {
2828,
29452,
29453,
},
["Hoja afilada II"] = {
2829,
},
["Hoja afilada III"] = {
2830,
},
["Aplicar refuerzo para armadura"] = {
2831,
2832,
2833,
10344,
19057,
32397,
44968,
50906,
50909,
78165,
324064,
324068,
},
["Cuero ligero"] = {
163206,
},
["Calmar"] = {
32599,
32641,
35352,
},
["Sprint"] = {
427030,
436458,
439083,
},
["Maldición de Stalvan"] = {
13524,
},
["Descarga de Fuego"] = {
9233,
13442,
18086,
18833,
23267,
},
["Mejorar arma roma"] = {
3112,
34339,
},
["Mejorar arma roma II"] = {
3113,
},
["Mejorar arma roma III"] = {
3114,
},
["Agilidad inferior"] = {
3160,
13637,
13882,
},
["Fuerza de ogro"] = {
3164,
},
["Sabiduría"] = {
3166,
47899,
},
["Invulnerabilidad"] = {
3169,
},
["Poción de curación"] = {
3174,
},
["Poción de invulnerabilidad limitada"] = {
3175,
},
["Elixir de sangre de trol fuerte"] = {
3222,
},
["Elixir de fuerza de ogro"] = {
3188,
},
["Sangre de trol débil"] = {
3219,
},
["Elixir de sangre de trol sublime"] = {
3223,
3451,
},
["Elixir de agilidad menor"] = {
3230,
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
},
["Beber poción"] = {
220939,
},
["Draco abisal"] = {
3363,
},
["Abriendo"] = {
3366,
6478,
6658,
8917,
39220,
39264,
45137,
54530,
91261,
103864,
117500,
144528,
171051,
178134,
181952,
208057,
227022,
242113,
245414,
246394,
247060,
252694,
257232,
263148,
263149,
263150,
263151,
263152,
263153,
263154,
263155,
263156,
263157,
263315,
268310,
274612,
288658,
291198,
292445,
300415,
300464,
302865,
303579,
307596,
308036,
310142,
311333,
311806,
316387,
316390,
316391,
316392,
316393,
318045,
320139,
328630,
328634,
328635,
329044,
329997,
331656,
331657,
332171,
334725,
337509,
340291,
344498,
346000,
351857,
353227,
354767,
354851,
355192,
356539,
358761,
359911,
361695,
361696,
361697,
361698,
361699,
361700,
361702,
361703,
361704,
361705,
361707,
361839,
361864,
362293,
363989,
366949,
367879,
368069,
368089,
368090,
368092,
368093,
368094,
368095,
368096,
368098,
368099,
368100,
368920,
368921,
376196,
376635,
376808,
387538,
393518,
393536,
398409,
401840,
404320,
405269,
405669,
405674,
405680,
405682,
405683,
405684,
405687,
407192,
409451,
412574,
412740,
426196,
426293,
432479,
436324,
438787,
439051,
440078,
440081,
445454,
457036,
461223,
467260,
468888,
1237086,
1260504,
1265461,
1268983,
1289856,
1293532,
1294017,
1307536,
1308284,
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
},
["Peste vagante"] = {
184983,
},
["Aceite de las Sombras"] = {
3449,
3594,
},
["Elixir de entereza"] = {
3450,
3593,
},
["Elixir de detección de invisibilidad inferior"] = {
3453,
},
["Aceite de Escarcha"] = {
3454,
3595,
55647,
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
},
["Sobrehombros de hierro verdes"] = {
3504,
},
["Sobrehombros de escamas doradas"] = {
3505,
},
["Leotardos de escamas doradas"] = {
3507,
},
["Loriga de escamas doradas"] = {
3511,
},
["Botas de acero pulido"] = {
3513,
},
["Botas de escamas doradas"] = {
3515,
},
["Teletransporte a: Ventormenta"] = {
89157,
197107,
1221359,
1221360,
},
["Teletransporte a: Orgrimmar"] = {
89158,
197104,
},
["Teletransporte a: Dalaran"] = {
54406,
220989,
},
["Bendición del manantial sagrado"] = {
3591,
},
["Curar dolencia"] = {
3592,
},
["Tótem abrasador"] = {
3599,
},
["Liberación de Yenniku"] = {
3607,
},
["Enfocando"] = {
3678,
},
["Invisibilidad inferior"] = {
3680,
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
},
["Brazales de cuero de guardián"] = {
3777,
},
["Cinturón de cuero con gemas incrustadas"] = {
3778,
},
["Cinturón barbárico"] = {
3779,
},
["Nube de veneno"] = {
12766,
93740,
245749,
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
},
["Caperuza de las Sombras"] = {
3858,
},
["Botas del encantador"] = {
3860,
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
["El amuleto de Bruja Osaria"] = {
3921,
},
["Bomba de cobre férrea"] = {
4064,
},
["Caja de ardilla mecánica"] = {
3928,
},
["Dinamita burda"] = {
4061,
},
["Muñeco-diana"] = {
4071,
154490,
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
390580,
},
["Dragonizo mecánico"] = {
3969,
4073,
},
["Aparato de invisibilidad gnómico"] = {
3971,
253513,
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
["Ingeniería"] = {
161836,
},
["Ardilla mecánica"] = {
4055,
},
["Resistencia al Fuego"] = {
4057,
},
["Discombobular"] = {
4060,
},
["Guardián"] = {
4070,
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
["Activar defensas"] = {
4239,
},
["Salto a chorro"] = {
4336,
},
["Inmolación"] = {
21142,
144317,
211918,
},
["Poción de sanación descolorida"] = {
4508,
},
["Teletransporte"] = {
63826,
216138,
231054,
361475,
361616,
361748,
418322,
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
258993,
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
41920,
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
["Apertura del cofre del botín"] = {
5107,
},
["Bomba cegadora"] = {
5134,
8243,
},
["Detonar"] = {
5140,
163886,
},
["Transformación de reno"] = {
25860,
},
["Revivir rata de madriguera"] = {
5161,
},
["Derribo"] = {
1222739,
},
["Recolectar huevo de silítido"] = {
5166,
},
["Cólera"] = {
18104,
454795,
},
["Plantar semillas"] = {
5206,
68355,
336256,
},
["Bolsa de pellejo de kodo"] = {
5244,
},
["Grito intimidante"] = {
372405,
397242,
397243,
397244,
},
["Cerveza Cebatruenos"] = {
5257,
},
["Congelar"] = {
18799,
27867,
},
["Colocar pluma de raptor"] = {
5316,
},
["Fingir muerte"] = {
361063,
397279,
397280,
397281,
},
["Tótem Corriente de sanación"] = {
5394,
220170,
},
["Reponer maná"] = {
5405,
18385,
71565,
71574,
},
["Rajar armadura"] = {
15280,
},
["Orbe de ilusión"] = {
5513,
},
["Salvajismo"] = {
27971,
},
["Furia de Bogono"] = {
5665,
},
["Invocar a Brezomadera"] = {
5666,
},
["Regeneración con piedra de vida"] = {
5707,
},
["Arremetida aturdidora"] = {
15283,
},
["Crear cuenco de visión"] = {
5809,
9489,
},
["Piel de piedra"] = {
313060,
},
["Fracaso"] = {
5917,
},
["Invocar sable Fantasma"] = {
6084,
},
["Perforar armadura"] = {
80532,
},
["Ponche de raptor"] = {
6114,
},
["Enfriado"] = {
16927,
},
["Visión lejana"] = {
6196,
},
["Piedra de alma"] = {
20707,
},
["Incineración"] = {
6234,
},
["Forma del Acechalunas"] = {
6298,
},
["Disparar cañón"] = {
17199,
},
["Lanzamiento de antorcha"] = {
45732,
},
["Piedra de salud"] = {
6262,
},
["Humus espeluznante"] = {
18289,
},
["Encantar: llamarada ígnea"] = {
6296,
},
["Hechizo de pergamino zahorí"] = {
6310,
},
["Forma de fúrbolg"] = {
6405,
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
["Sopa de almejas"] = {
6501,
},
["Vejiga de sangre"] = {
6509,
},
["Detectar invisibilidad inferior"] = {
6512,
},
["Martillo iridiscente"] = {
6518,
},
["Desatando"] = {
6527,
10738,
77533,
143917,
145690,
176342,
178964,
188889,
204992,
210002,
227316,
},
["Red"] = {
342261,
},
["Salto heroico"] = {
361141,
427033,
436456,
439054,
},
["Zurrar"] = {
13491,
},
["Ira"] = {
6612,
67695,
194618,
236326,
},
["Gran ira"] = {
6613,
},
["Acción libre"] = {
6615,
172160,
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
215648,
},
["Silencio"] = {
18278,
},
["Seta envenenada"] = {
6727,
},
["¡Zas!"] = {
456414,
},
["Fiebre de fiesta"] = {
6758,
},
["Carnero gris"] = {
6777,
},
["Espiral mortal"] = {
361064,
},
["Instalando"] = {
6802,
299676,
},
["Sofocar"] = {
6805,
234110,
279531,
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
["Fuego feérico"] = {
13424,
13752,
},
["Fuerza deteriorada"] = {
13528,
},
["Racha de viento"] = {
361149,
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
["Respiración acuática"] = {
7178,
11789,
44235,
48719,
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
28511,
29432,
53911,
},
["Protección contra la Escarcha"] = {
7239,
17544,
28512,
53913,
},
["Protección contra las Sombras"] = {
7242,
17548,
28537,
53915,
},
["Protección contra lo Sagrado"] = {
7245,
17545,
28538,
},
["Protección contra la Naturaleza"] = {
7254,
17546,
28513,
53914,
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
["Succión de alma"] = {
334295,
},
["Drenaje de alma"] = {
266467,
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
133564,
},
["Aceite de hígado de pescado"] = {
7396,
},
["Salud menor"] = {
7418,
7420,
},
["Amortiguación menor"] = {
7426,
},
["Esquivar menor"] = {
7428,
},
["Llave de tuerca arcoluz"] = {
401219,
},
["Runa de destino de vigor sin par"] = {
7434,
},
["Maná menor"] = {
7443,
},
["Amortiguación inferior"] = {
13538,
},
["Aguante menor"] = {
7457,
7863,
13378,
},
["Pesca"] = {
13620,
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
["Transformación"] = {
418584,
},
["Añadir daño por Fuego: arma 02"] = {
7711,
},
["Añadir daño por Fuego: arma 04"] = {
7721,
},
["Impacto menor"] = {
7745,
},
["Salud inferior"] = {
7748,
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
["Versatilidad menor"] = {
7766,
},
["Protección menor"] = {
7771,
},
["Maná inferior"] = {
7776,
},
["Fuerza menor"] = {
7782,
},
["Destripadora de bestias menor"] = {
7786,
},
["Golpear menor"] = {
7788,
},
["Intelecto inferior"] = {
7793,
13622,
},
["+5 en pesca"] = {
7823,
},
["+7 de pesca"] = {
7825,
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
["Poder de Fuego"] = {
7844,
25078,
},
["Salud"] = {
7857,
},
["Menor versatilidad"] = {
7859,
13380,
13485,
13687,
},
["Runa de destino de cuasi-invencibilidad"] = {
7865,
},
["Camisa azul con estilo"] = {
7892,
},
["Camisa verde con estilo"] = {
7893,
},
["Calor"] = {
441110,
441115,
},
["Capturar espíritu"] = {
7914,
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
["Bomba de humo"] = {
49075,
361150,
397312,
397313,
397314,
437229,
},
["Lanzar dinamita"] = {
429418,
443259,
},
["Dejar un colgante"] = {
8001,
},
["Pez descarriado"] = {
8063,
},
["+5 de pesca"] = {
8083,
174479,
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
["Armadura"] = {
8091,
8094,
8095,
11349,
12175,
33079,
43196,
44383,
58452,
58453,
89344,
},
["Intelecto"] = {
8096,
8097,
8098,
12176,
13822,
27945,
33078,
43195,
48099,
48100,
74202,
89347,
},
["Aguante"] = {
8099,
8100,
8101,
12178,
13648,
13817,
13836,
33081,
43198,
48101,
48102,
74200,
89345,
},
["versatilidad"] = {
8112,
8113,
8114,
12177,
13642,
13659,
20024,
33080,
43197,
48103,
48104,
89342,
},
["Agilidad"] = {
8115,
8116,
8117,
11328,
12174,
13815,
13935,
23800,
27837,
33077,
43194,
58450,
58451,
89343,
96264,
},
["Fuerza"] = {
8118,
8119,
8120,
12179,
13661,
13887,
23799,
33082,
43199,
58448,
58449,
89346,
},
["Vides enredadoras"] = {
327827,
},
["Tótem derribador"] = {
372519,
397324,
397325,
397326,
},
["Celo"] = {
8191,
},
["Mirada de sapta"] = {
8202,
8898,
8899,
8900,
33019,
},
["Crecimiento gigante"] = {
8212,
},
["Pez descarriado cocido"] = {
8213,
},
["Delicia de pez descarriado sabrosa"] = {
8238,
},
["Elixir de crecimiento gigante"] = {
8240,
},
["Descarga de relámpagos"] = {
13527,
23592,
59199,
308688,
},
["Maleficio vudú"] = {
8277,
},
["Detección de sigilo"] = {
12418,
23217,
38551,
},
["Orden de husmeador"] = {
8283,
},
["Trampa"] = {
8312,
},
["Jubón resplandor lunar"] = {
8322,
},
["Dinamita para tontos"] = {
8331,
8339,
23000,
},
["Desfibrilar"] = {
8342,
22999,
54732,
89022,
164729,
},
["Mando universal"] = {
8344,
},
["Bendición de Julie"] = {
8348,
},
["Pureza"] = {
335056,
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
["Atacando"] = {
176468,
},
["Sable de hielo rayado"] = {
8394,
},
["Raptor de esmeralda"] = {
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
["Enfurecer"] = {
12686,
},
["Venganza"] = {
351195,
},
["Huevo a las finas hierbas"] = {
8604,
},
["Carne de oso ahumada"] = {
8607,
},
["Desuello"] = {
13698,
253059,
262315,
},
["Piedra de hogar"] = {
8690,
401802,
},
["Crear comida"] = {
8736,
},
["Velocidad de natación (TEST)"] = {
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
["Escudo de relámpagos"] = {
82910,
},
["Capa de seda carmesí"] = {
8789,
},
["Sobrehombros de seda carmesíes"] = {
8793,
},
["Sobrehombros azur"] = {
8795,
},
["Cinturón de seda terránea"] = {
8797,
},
["Toga de seda carmesí"] = {
8802,
},
["Tibia curva"] = {
8856,
},
["Botas cohete goblin"] = {
8892,
},
["Limpieza Sagrada"] = {
8913,
82130,
},
["Llenar frasco de Jennea"] = {
8919,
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
["Energizar"] = {
9174,
59198,
70537,
291068,
},
["Velocidad en carrera"] = {
9175,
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
["Reponer maná II"] = {
9253,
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
["Punición Sagrada"] = {
13519,
},
["Leer pergamino"] = {
334036,
},
["Restaurar energía"] = {
9512,
},
["Té de cardo"] = {
9513,
220668,
},
["Invocar sabueso"] = {
9515,
},
["Llamas abrasadoras"] = {
318293,
},
["Bastón principal de Uldaman"] = {
9577,
},
["Muestra de agua"] = {
9583,
9584,
9586,
},
["Unir medallón con bastón"] = {
9594,
},
["Unir bastón con medallón"] = {
9595,
},
["Filotormenta"] = {
9632,
35131,
222634,
},
["Canalización de taumaturgia"] = {
9712,
},
["Libertad"] = {
9774,
429026,
444082,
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
10011,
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
["Brazales de escamas de mitril"] = {
9937,
},
["Guantes de escamas de mitril"] = {
9942,
},
["Reflejo de hechizos"] = {
361062,
397294,
397295,
397296,
},
["Pantalones de mitril ornamentado"] = {
9945,
},
["Guantes de mitril ornamentado"] = {
9950,
},
["Sobrehombros de mitril ornamentado"] = {
9952,
},
["Leotardos de guerra orcos"] = {
9957,
},
["Sobrehombros de escamas de mitril"] = {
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
["Hacha azul relumbrante"] = {
9995,
},
["Espada de mitril maligna"] = {
9997,
},
["Cura del toque de Zanzil"] = {
10723,
},
["El Despedazador"] = {
10003,
},
["Estoque de mitril deslumbrante"] = {
10005,
},
["Hoja fantasma"] = {
10007,
},
["Martillo rúnico de mitril"] = {
10009,
},
["Chafarote de ébano"] = {
10013,
},
["Campeón de veraplata"] = {
10015,
},
["Infusión de poder"] = {
187958,
},
["Insensatez de Fizzule"] = {
10137,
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
16411,
21140,
454794,
},
["Sacrificio de hilera"] = {
10459,
},
["Sombrero de cuero cómodo"] = {
10490,
},
["Guantes de escamas de tortuga"] = {
10509,
},
["Sobrehombros Nochefugaz"] = {
10516,
},
["Toga de gran vudú"] = {
10520,
},
["Coraza de escórpido resistente"] = {
10525,
},
["Sobrehombros de cuero salvaje"] = {
10529,
},
["Máscara de gran vudú"] = {
10531,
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
["Gato bombay"] = {
10673,
},
["Rex Cornualles"] = {
10674,
},
["Gato atigrado negro"] = {
10675,
},
["Atigrado naranja"] = {
10676,
},
["Siamés"] = {
10677,
},
["Atigrado plateado"] = {
10678,
},
["Gatito blanco"] = {
10679,
},
["Carolina"] = {
10680,
},
["Papagayo azul"] = {
10682,
},
["Guacamayo rojo"] = {
10683,
},
["Senegal"] = {
10684,
},
["Pollo de Ancona"] = {
10685,
},
["Curiana de Entrañas"] = {
10688,
},
["Mente infalible"] = {
10692,
},
["Dominación espiritual"] = {
10693,
},
["Vástago oscuro"] = {
10695,
},
["Vástago azur"] = {
10696,
},
["Vástago carmesí"] = {
10697,
},
["Vástago esmeralda"] = {
10698,
},
["Invocar vástago bronce"] = {
10699,
},
["Rana de bosque"] = {
10703,
},
["Rana de árbol"] = {
10704,
},
["Lechuza gavilana"] = {
10706,
},
["Búho común"] = {
10707,
},
["Perro de la pradera marrón"] = {
10709,
},
["Conejo Pataneve"] = {
10711,
},
["Serpiente albina"] = {
10713,
},
["Culebra reina negra"] = {
10714,
},
["Culebra marrón"] = {
10716,
},
["Culebra carmesí"] = {
10717,
},
["Plantar explosivos"] = {
10772,
},
["Sable de la noche negro"] = {
16055,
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
["Raptor de marfil"] = {
17450,
},
["Raptor de turquesa"] = {
10796,
},
["Raptor violeta"] = {
10799,
},
["Explosión Arcana"] = {
20883,
227171,
},
["Venda de tejido mágico"] = {
10840,
},
["Mecazancudo rojo"] = {
10873,
},
["Mecazancudo azul"] = {
10969,
},
["Alcohol suave"] = {
11007,
42254,
42255,
42256,
42257,
42258,
42259,
42260,
42261,
42263,
42264,
43864,
43959,
43961,
305433,
},
["Alcohol estándar"] = {
11008,
236818,
305436,
305438,
},
["Alcohol fuerte"] = {
11009,
46927,
279600,
305431,
305432,
},
["Invocar martillo de herrería"] = {
11209,
},
["Agilidad superior"] = {
11334,
20012,
20023,
34004,
42620,
104391,
},
["Armadura superior"] = {
11348,
},
["Restauración"] = {
11359,
168935,
375361,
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
20008,
60653,
74240,
},
["Campana de Shay"] = {
11402,
},
["Visión onírica"] = {
11403,
},
["Elixir de los gigantes"] = {
11405,
},
["Elixir de matanza de demonios"] = {
11406,
11477,
},
["Detectar demonios"] = {
11407,
},
["Crear marra de Zul'Farrak"] = {
11435,
},
["Apertura del arca"] = {
11437,
},
["Entorpecer"] = {
18381,
},
["Encadenar no-muerto"] = {
58251,
},
["Armadura ósea"] = {
19409,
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
["Elixir de Visión onírica"] = {
11468,
},
["Elixir de gigantes"] = {
11472,
},
["Tinte fantasmal"] = {
11473,
},
["Poder de las Sombras"] = {
11474,
25073,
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
["Vaciar ampolla"] = {
11513,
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
305434,
305435,
},
["Maleficio"] = {
210873,
211004,
211010,
211015,
269352,
277778,
277784,
309328,
},
["Guanteletes de escamas doradas"] = {
11643,
},
["Llamada de Sul'thraze"] = {
11654,
},
["Jang'thraze"] = {
258907,
},
["Sul'thraze"] = {
11658,
258933,
472302,
},
["Excavando en búsqueda de cobalto"] = {
11757,
},
["Extinguir"] = {
11758,
24264,
68283,
},
["Pinchar armadura"] = {
11791,
17315,
144260,
},
["Apertura de la jaula"] = {
11792,
},
["Reactivador de gigaflujo electromagnético"] = {
245708,
},
["Invocar a Edana Garfaodio"] = {
11840,
},
["Capturar antárbol"] = {
11885,
},
["Capturar bestia"] = {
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
["Golpear"] = {
13693,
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
["Evocación"] = {
45052,
},
["Jubón de tejido mágico rojo"] = {
12056,
},
["Cadena de relámpagos"] = {
16921,
21179,
144230,
144240,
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
["Invocar a Echeyakee"] = {
12189,
},
["Invocar a Ishamuhale"] = {
12199,
},
["Gallina mecánica"] = {
12243,
},
["Aliento de Fuego"] = {
12257,
59197,
},
["Leotardos de bronce bañados en plata"] = {
12259,
},
["Bengala de señalización de Xiggs"] = {
12283,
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
},
["Gafas ojo brillante"] = {
12587,
},
["Ultragafas ojo de gato"] = {
12607,
},
["Elixir de ojo de gato"] = {
12608,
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
12749,
},
["Esclarecimiento"] = {
29601,
},
["Bandera de Kadrak"] = {
12684,
},
["Drenar vida"] = {
16375,
18815,
21170,
24585,
26693,
29155,
34696,
71838,
71839,
144231,
144237,
144241,
358831,
},
["Invocar espíritu estridador"] = {
12699,
},
["Recolectando radiación"] = {
12709,
},
["Mortero goblin"] = {
13237,
},
["Insignia de mitril"] = {
12733,
},
["Llenar el huevo de Hakkar"] = {
12735,
},
["Rayo mortal gnómico"] = {
13278,
},
["Carga de zapador goblin"] = {
13241,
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
321547,
},
["Botas cohete gnómicas"] = {
13141,
},
["Gallo de batalla gnómico"] = {
23133,
},
["Gorro de control mental gnómico"] = {
13180,
},
["Pistola de dragón goblin"] = {
13183,
},
["Maldición vil"] = {
12938,
},
["Destrozar"] = {
454609,
454683,
454684,
454685,
},
["Rayo reductor"] = {
13006,
},
["Té de espina de oro"] = {
13028,
},
["Llamada del dragón"] = {
250093,
},
["Redemática"] = {
13120,
},
["Disco de amplificación mental"] = {
67799,
},
["Cinturón de prevención de daño"] = {
13234,
},
["Desencantar"] = {
101985,
424039,
},
["Carga imprudente"] = {
22641,
},
["Explosión de Fuego"] = {
29633,
60871,
},
["Esencia mágica superior"] = {
13361,
},
["Esencia mágica inferior"] = {
13362,
},
["Espíritu"] = {
419273,
},
["Aguante inferior"] = {
13501,
13631,
13644,
},
["Fuerza inferior"] = {
13536,
},
["Antorcha"] = {
43057,
1280636,
},
["Lanzar llave"] = {
38134,
},
["Cultivar paquete de semillas"] = {
13399,
},
["Protección inferior"] = {
13421,
13464,
},
["Apertura del arca de reliquias"] = {
13478,
},
["Herida"] = {
13486,
14126,
16405,
17407,
18107,
144244,
454667,
},
["Hoja aullante"] = {
13490,
},
["Golpear inferior"] = {
13503,
},
["Impacto inferior"] = {
13529,
},
["Pollo de los Páramos de Poniente"] = {
13548,
},
["Apertura de arca oscura"] = {
13564,
},
["Velocidad de montura"] = {
48776,
48777,
377117,
},
["Maná"] = {
13607,
},
["Herboristería"] = {
13617,
},
["Estadísticas menores"] = {
13626,
},
["Estadísticas inferiores"] = {
13700,
},
["Raspando"] = {
13630,
},
["Salud superior"] = {
13640,
},
["Esquivar inferior"] = {
13646,
27944,
},
["Mataelementales inferior"] = {
13655,
},
["Destripadora de bestias inferior"] = {
13653,
},
["Maná superior"] = {
13663,
},
["Parada inferior"] = {
13689,
},
["Impacto"] = {
13695,
},
["Crear manual del churumbele"] = {
13714,
14199,
},
["Emblema llameante"] = {
13744,
},
["Defensa superior"] = {
13746,
},
["Granada de fragmentación M73"] = {
13808,
},
["Estadísticas"] = {
13941,
27905,
},
["Aguante superior"] = {
13945,
20017,
20020,
74251,
},
["Fuerza superior"] = {
13939,
20013,
},
["Minería avanzada"] = {
13841,
},
["Mayor versatilidad"] = {
13846,
13905,
28509,
44508,
44509,
},
["Salud excelente"] = {
13858,
},
["Herboristería avanzada"] = {
13868,
},
["Velocidad menor"] = {
13890,
},
["Arma ígnea"] = {
13898,
},
["Destripamiento de demonios"] = {
13915,
},
["Maná excelente"] = {
13917,
},
["Celeridad menor"] = {
13948,
},
["Impacto superior"] = {
13937,
},
["Golpear superior"] = {
13943,
},
["Carga electrostática"] = {
13959,
245739,
},
["Invocar a Aquamentas"] = {
13978,
},
["Esencia ígnea de Bael'Gar"] = {
13982,
},
["Misión suicida"] = {
14050,
},
["Matanza de demonios"] = {
14097,
14098,
18079,
18087,
18212,
37651,
37652,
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
["Suprimir veneno"] = {
14253,
},
["Antorcha arrojadiza"] = {
46747,
},
["Bolsa de seis demonios"] = {
14537,
},
["Liquidador de Sangrepétalo"] = {
14806,
},
["Lanzar cerveza Hierro Negro"] = {
14814,
},
["Bebiendo"] = {
74431,
206548,
206807,
},
["Luz abrasadora"] = {
220164,
436586,
436589,
},
["Llenar vial de Nagmara"] = {
14929,
},
["Invocar a los espíritus ancestrales"] = {
15033,
},
["Bombita"] = {
15048,
15628,
},
["Humillo"] = {
15049,
15633,
},
["Juego de parches mecánicos"] = {
15057,
},
["Crear PX83-Enigmatrón"] = {
15066,
},
["Prole de duende dardo"] = {
15067,
},
["Aluvión"] = {
454844,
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
202594,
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
["Amalgama Arcana inferior"] = {
15340,
15389,
15391,
15397,
15400,
15402,
15404,
15406,
},
["Recolectar agua bendita"] = {
15491,
},
["Revivir a Ringo"] = {
15591,
},
["Fuerza de voluntad"] = {
15594,
242640,
469932,
},
["Corazón humeante de la montaña"] = {
15596,
},
["Mano de la Justicia"] = {
15600,
469927,
},
["Espada de Lord General"] = {
248278,
470639,
},
["Alambique de poder infernal"] = {
15603,
},
["Segundo aliento"] = {
15604,
469930,
},
["Colocar cebo"] = {
15627,
75535,
88449,
123799,
},
["Ráfaga de conocimiento"] = {
15646,
469925,
},
["Invocar gatito común"] = {
15647,
},
["Gatito corrupto"] = {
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
["Invocar"] = {
1315377,
1295724,
},
["Carga con escudo"] = {
177259,
},
["Mecazancudo blanco modelo B"] = {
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
["Empalar"] = {
34580,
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
["+3 en pesca"] = {
15956,
},
["Recolectar huevo de El Grajero"] = {
15958,
},
["Hoja dorada abrasadora"] = {
15973,
},
["Capturar cachorro de huargo"] = {
15998,
},
["Cachorro de huargo"] = {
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
["Sable de hielo anciano"] = {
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
["Diente de sable dorado"] = {
16060,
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
["Protección cromática"] = {
16372,
},
["Comprobando temperatura"] = {
16378,
},
["Invisibilidad superior"] = {
203613,
},
["Explosión de Escarcha"] = {
16407,
18092,
18204,
18398,
19260,
20869,
144254,
},
["Aparición de Desafío para Urok"] = {
16447,
},
["Prole de Telabrasada"] = {
16450,
},
["Explosión abrasadora"] = {
16454,
},
["Ofrenda de piedra"] = {
16470,
309411,
470645,
},
["Glándula de veneno inmadura"] = {
16537,
},
["Huesopúa"] = {
16550,
},
["Daga vil"] = {
265083,
},
["Cólera de llamas"] = {
248175,
470641,
},
["Lamento de alma en pena"] = {
17639,
},
["Elixir de Tragonublo"] = {
16589,
},
["Shahram"] = {
345875,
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
107995,
109722,
109725,
},
["Añadir daño por relámpagos: arma 03"] = {
16615,
},
["Corazón de león"] = {
34513,
144232,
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
["Congelación apresurada"] = {
288164,
},
["Llamarada"] = {
16898,
266949,
},
["Huracán"] = {
74223,
89086,
},
["Fuerza de Campeón"] = {
16916,
144239,
},
["Rompearmaduras"] = {
16928,
},
["Venganza del ancestro"] = {
144243,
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
["Carga salvaje"] = {
441560,
441561,
},
["Filo rúnico"] = {
16980,
},
["Orbe de Fuego"] = {
16982,
},
["Serenidad"] = {
16983,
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
["Destruir tienda"] = {
17015,
},
["Colocación de antorcha de almenara"] = {
17016,
},
["Aguardiente Nevada"] = {
17038,
},
["Gambito de Alexi"] = {
17045,
},
["Aumentar reputación"] = {
17047,
24226,
},
["Petición del alma"] = {
17048,
},
["Crear muñeca de Pamela"] = {
17133,
},
["Rebanasesos"] = {
17148,
},
["Poderío Arcano"] = {
32980,
},
["Destino"] = {
17152,
},
["La torre verde"] = {
18097,
},
["Rociar con agua purificadora"] = {
17155,
},
["Cogiendo muestra de Poza de la Luna"] = {
17161,
},
["Liberar al yeti de Umi"] = {
17166,
},
["Disparo de las Sombras"] = {
29632,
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
265408,
},
["Sable de hielo de Cuna del Invierno"] = {
17229,
449133,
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
["Mechero de Smokey"] = {
17283,
},
["Agua bendita de Stratholme"] = {
17291,
},
["Noquear"] = {
149813,
},
["Asesino de no-muertos"] = {
17319,
},
["Colmillo de la araña de cristal"] = {
17331,
},
["Beso de la araña"] = {
28866,
},
["El Alba Argenta"] = {
17350,
},
["Vengador Argenta"] = {
265167,
},
["Libertador de Egan"] = {
17368,
},
["Dominación"] = {
359526,
359593,
},
["Círculo de la llama"] = {
17447,
470626,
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
},
["Mecazancudo azul hielo modelo A"] = {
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
["Buscar trozo de reliquia"] = {
17474,
},
["Destrero de la muerte de Osahendido"] = {
17481,
},
["Reprensión"] = {
17495,
},
["Embate de Gassol"] = {
364917,
472303,
},
["Quebrador de almas"] = {
472174,
},
["Poción de ira poderosa"] = {
17552,
},
["Ira poderosa"] = {
17528,
},
["Elixir de los sabios"] = {
17535,
17555,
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
["Elixir Arcano superior"] = {
17539,
17573,
},
["Escudo de piedra superior"] = {
17540,
},
["Protección contra lo Arcano"] = {
17549,
28536,
53910,
},
["Purificación"] = {
17550,
},
["Poción de maná excelente"] = {
17553,
},
["Elixir de defensa excelente"] = {
17554,
},
["Poción de sanación sublime"] = {
17556,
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
1257698,
},
["Petrificación"] = {
17624,
240888,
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
["Poción de petrificación"] = {
17634,
},
["Frasco de sabiduría destilada"] = {
17636,
},
["Frasco de poder supremo"] = {
17637,
},
["Descargas de relámpagos de Ramstein"] = {
17668,
},
["Comisión de El Alba Argenta"] = {
17670,
},
["Sanación completa"] = {
184914,
},
["Tiempo finalizado"] = {
96104,
},
["Osito panda"] = {
17707,
},
["Mini Diablo"] = {
17708,
},
["Zerguezno"] = {
17709,
},
["Sanación con piedra de vida"] = {
17712,
},
["Sigilo 5"] = {
17746,
},
["Aparador afilado"] = {
17816,
},
["Ilusión Escarlata"] = {
19690,
},
["Galleta enriquecida con maná"] = {
18071,
},
["Asesino de no-muertos 30"] = {
18074,
},
["Asesino de no-muertos 45"] = {
18098,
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
["Asesino de no-muertos 66"] = {
18198,
},
["Matanza de bestias 60"] = {
18207,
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
["Artesano cocinero"] = {
19887,
},
["Carga de rector"] = {
18264,
},
["Llamar a grifo osario"] = {
18277,
},
["Muerte por campesino"] = {
18307,
18308,
93742,
},
["Encantado"] = {
53768,
170950,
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
["Guerrera de paño rúnico"] = {
18407,
},
["Jubón de paño cenizo"] = {
18408,
},
["Guantes de tejido de Escarcha"] = {
18411,
},
["Guantes de paño cenizo"] = {
18412,
},
["Capa de paño cenizo"] = {
18418,
},
["Pantalones de tela vil"] = {
18419,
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
["Pantalones de paño brillante"] = {
18439,
},
["Leotardos de tela lunar"] = {
18440,
},
["Caperuza de tela vil"] = {
18442,
},
["Bolsa de tela lunar"] = {
18445,
},
["Jubón de tela lunar"] = {
18447,
},
["Sobrehombros de tela lunar"] = {
18448,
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
["Enfoque"] = {
90900,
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
["Montar kodo"] = {
45875,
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
["Precisión"] = {
44488,
59619,
60340,
74232,
74236,
104398,
},
["Té con azúcar"] = {
19199,
},
["Colocación de explosivos de Smokey"] = {
19250,
},
["Pies de plomo"] = {
27954,
},
["Invocar yeti mecánico"] = {
19363,
},
["Matanza de bestias 33"] = {
19380,
},
["Gema de la serpiente"] = {
19470,
},
["Untar bálsamo"] = {
19512,
62644,
220415,
},
["Domesticar oso zarpahelada"] = {
19548,
},
["Extraer muestra de agua"] = {
19564,
19565,
},
["Dejar imán fantasma"] = {
19588,
},
["Velocidad de jabalí"] = {
34008,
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
["Matanza de bestias 18"] = {
19691,
144340,
},
["Inferno"] = {
165988,
},
["Bien alimentado"] = {
134094,
165802,
168349,
174062,
174077,
174078,
174079,
174080,
267948,
267949,
267950,
267951,
308629,
327707,
327714,
327860,
327877,
340111,
},
["Usar burbuja"] = {
19719,
},
["Combinar colgante"] = {
19720,
},
["Garfa de miedo"] = {
19755,
},
["Granada de torio"] = {
19769,
19790,
},
["Sapo casi vivo"] = {
19772,
},
["Inspirar"] = {
325942,
},
["Lanza flamígera"] = {
66588,
},
["Bomba Hierro Negro"] = {
19784,
19799,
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
["Disparo tranquilizante"] = {
19801,
},
["Dragonizo de arcanita"] = {
19804,
19830,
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
["Hacerse el muerto"] = {
65535,
209997,
1222737,
},
["Gafas de maestro ingeniero"] = {
19825,
},
["Rifle de arcanita impecable"] = {
19833,
},
["Experto cocinero"] = {
19886,
},
["Ilusión: dragonante negro"] = {
19937,
},
["Despertar peón"] = {
19938,
268033,
},
["Fuerza excelente"] = {
20010,
},
["Aguante excelente"] = {
20011,
104397,
},
["Intelecto excelente"] = {
74235,
104403,
},
["Estadísticas superiores"] = {
20025,
44616,
},
["Agilidad excelente"] = {
25080,
44500,
44589,
},
["Salud sublime"] = {
20026,
},
["Maná sublime"] = {
20028,
},
["Versatilidad superior"] = {
20009,
},
["Defensa excelente"] = {
20015,
},
["Vitalidad"] = {
20016,
20885,
21593,
21595,
21596,
21599,
27948,
},
["Escalofrío gélido"] = {
20029,
},
["Impacto excelente"] = {
20030,
},
["Golpear excelente"] = {
20031,
},
["Robo de vida"] = {
20032,
},
["Arma profana"] = {
20033,
},
["Cruzado"] = {
20034,
},
["Versatilidad sublime"] = {
20035,
33990,
44593,
},
["Intelecto sublime"] = {
20036,
27968,
34001,
104445,
},
["Esencia eterna superior"] = {
20039,
},
["Esencia eterna inferior"] = {
20040,
},
["Nulificador de Lord comandante"] = {
20211,
},
["Semilla de Gaia encantada"] = {
20269,
},
["Capturando termitas"] = {
20274,
},
["Enterrar restos de Samuel"] = {
20364,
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
["Robustez"] = {
428914,
},
["Regeneración"] = {
38325,
},
["Furia sangrienta"] = {
24571,
},
["Resistencia a las Sombras"] = {
302356,
},
["Segadora de viento"] = {
265236,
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
29624,
},
["Invocar estandarte"] = {
20737,
},
["Ayuda"] = {
20804,
},
["Aura vampírica"] = {
225130,
334547,
443855,
445046,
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
["Daño de espinas +1"] = {
20888,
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
["Red de Anuniaq"] = {
21014,
},
["Éxtasis melódico"] = {
21050,
},
["Eco de Archimonde"] = {
21079,
},
["Escalofrío"] = {
428644,
},
["Galleta de jengibre"] = {
21143,
},
["Ponche de huevo del Festival de Invierno"] = {
21144,
},
["Ponche de huevo"] = {
21149,
},
["Destripadora"] = {
21151,
69180,
69181,
},
["Sacudetierra"] = {
21152,
},
["Filo del espetahuesos"] = {
21153,
},
["Ojo de Sulfuras"] = {
21160,
},
["Martillo de Sulfuron"] = {
21161,
265240,
},
["Bola de nieve"] = {
21343,
25677,
401751,
},
["Ojo de Ryson en el cielo"] = {
21171,
21425,
},
["Invocar a Tronadora"] = {
21180,
},
["Invocar a Tenebrosa"] = {
21181,
},
["Segadora espinal"] = {
21185,
},
["Aspecto de Neptulon"] = {
21332,
},
["Colocación de la antorcha de Guse"] = {
21355,
},
["Quintaesencia acuática - Buscar runa del Núcleo de Magma"] = {
21358,
},
["Colocación de la antorcha de Jeztor"] = {
21370,
},
["Colocación de la antorcha de Mulverick"] = {
21371,
},
["Rastreador de la Hermandad (MURP) DND"] = {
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
["Nube de esporas"] = {
32642,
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
["Bozal Lobo Gélido"] = {
21794,
},
["Derrumblo"] = {
74246,
},
["Muñeco de nieve"] = {
21848,
},
["Bandera de desafío"] = {
21855,
},
["Collar de carnero de Alterac"] = {
21866,
},
["Cambio de forma de druida más barata"] = {
38314,
},
["Recolectar líquido de cristal naranja"] = {
21884,
},
["Sanar hiedravil"] = {
21885,
},
["Meditación"] = {
343141,
},
["Filo del invierno"] = {
21913,
},
["Poder de Escarcha"] = {
21920,
25074,
},
["Elixir de poder de Escarcha"] = {
21923,
},
["Poderío invernal"] = {
21931,
},
["Señor de las nieves 9000"] = {
21935,
21940,
},
["Reno"] = {
25675,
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
["Espíritu manifiesto"] = {
21960,
},
["Marca del elegido"] = {
21969,
},
["Trueno Furioso"] = {
21992,
},
["Chuleta de lobo tierno"] = {
22480,
},
["Llenar ampolla amatista"] = {
22562,
},
["Regreso"] = {
196079,
196080,
},
["Invocar a Ar'lia"] = {
22567,
},
["Brillantín (negro)"] = {
22578,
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
244041,
},
["Ira de Eskhandar"] = {
22640,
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
["Reducción de duración de Desarmar"] = {
43588,
},
["Poder con hechizos"] = {
22749,
27917,
32956,
35337,
36432,
39201,
47816,
48875,
51984,
62959,
144130,
},
["Poder de sanación"] = {
22750,
23802,
25079,
28491,
36347,
},
["Furia de los Lobo Gélido"] = {
175618,
},
["Piedra de afilar elemental"] = {
22756,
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
},
["Respiración acuática superior"] = {
22807,
175844,
},
["Fragmentos estelares"] = {
184876,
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
["Aumenta el daño con hechizos de no-muertos 35"] = {
22849,
},
["Daño de mascota de cazador aumentado"] = {
22854,
},
["Daño de Descarga de Fuego de diablillo aumentado"] = {
22855,
},
["Represalias"] = {
52423,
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
["Hendir la espada en Onyxia"] = {
22906,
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
["Fundir elementium encantado"] = {
22967,
},
["Furia de Illidan"] = {
22988,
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
170479,
170482,
},
["Roboalarma gnómico"] = {
23096,
},
["Invocar roboalarma gnómico"] = {
23004,
},
["Carga de seforio potente"] = {
23008,
23080,
},
["Invocar huérfano"] = {
23012,
23013,
282839,
283612,
1228497,
1230155,
1230183,
1230185,
},
["Prisión de cristal"] = {
23015,
},
["Aumento de amortiguación del escudo de maná"] = {
23037,
144318,
144319,
},
["Llamar Anatema"] = {
23041,
},
["Llamar Oración"] = {
23042,
},
["Retardo de lanzamiento de Explosión mental"] = {
23043,
},
["Aumento de duración de alarido psíquico"] = {
23044,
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
["Establecer campana ritual (DND)"] = {
23058,
},
["Establecer nodo ritual"] = {
23061,
},
["Establecer vela ritual (DND)"] = {
23062,
},
["Dinamita densa"] = {
23063,
},
["Lanzar roca"] = {
23065,
47005,
55818,
409277,
462168,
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
["Puerta de la Muerte"] = {
48810,
},
["Reflector de Escarcha"] = {
23131,
},
["Reflector de las Sombras"] = {
23132,
172691,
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
["Equilibrio de Luz y Sombras"] = {
23151,
},
["Invocar corcel nefasto xorothiano"] = {
23152,
},
["Reducción de foco de Disparo Arcano"] = {
23157,
},
["Mácula de la muerte"] = {
23179,
},
["Liberar al diablillo"] = {
23180,
213451,
},
["Formando Rhok'delar"] = {
23192,
},
["Dejar cristal de adivinación"] = {
23204,
},
["Exorcizar espíritus"] = {
23208,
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
["Oración"] = {
23236,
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
},
["Poder efímero"] = {
23271,
},
["Aumento de Sello de la sentencia del cruzado"] = {
23300,
144306,
144307,
144308,
144309,
144310,
144311,
},
["Estandarte de la Espada de Ébano"] = {
23301,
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
["Magia salvaje"] = {
53909,
},
["Quijaforte albino"] = {
23428,
},
["Quijaforte Leñobeza"] = {
23429,
},
["Quijaforte oliva"] = {
23430,
},
["Quijaforte Cuerospalda"] = {
23431,
},
["Quijaforte Alconil"] = {
23432,
},
["Transportador Vista Eterna"] = {
23442,
},
["Transportador gnómico"] = {
23453,
},
["Rabiar"] = {
59621,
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
308250,
},
["Dejar un mensaje para Martillo Salvaje"] = {
23514,
},
["Dragón Rojo diminuto"] = {
23530,
},
["Pequeño dragón Verde"] = {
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
["Sutileza"] = {
25084,
},
["Lufa"] = {
23595,
},
["Disparo de dispersión"] = {
191164,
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
265270,
},
["Guardanegra"] = {
23652,
},
["Ocaso"] = {
23653,
213782,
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
32955,
39200,
413922,
},
["Vacío Abisal"] = {
23701,
},
["Aura del dragón Azul"] = {
23688,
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
},
["Bendición del Libro Negro"] = {
23720,
},
["Infundir Arcano"] = {
23721,
},
["Estímulo mental"] = {
23723,
},
["Runa de metamorfosis"] = {
23724,
},
["Ofrenda de vida"] = {
23725,
339643,
378283,
},
["Tótem venenoso"] = {
23726,
},
["Luz cegadora"] = {
23733,
},
["Naturaleza alineada"] = {
23734,
},
["Égida de preservación"] = {
23780,
},
["Contraveneno potente"] = {
23786,
23787,
},
["Versatilidad argenta"] = {
23801,
},
["Versatilidad poderosa"] = {
23803,
53764,
104393,
},
["Intelecto poderoso"] = {
23804,
60344,
96262,
},
["Jubling"] = {
23811,
},
["Empollar huevo"] = {
23851,
},
["Tiempo de reutilización de Jubling"] = {
23853,
},
["Sed de sangre"] = {
183846,
},
["Sello del Alba"] = {
23930,
},
["Poder antiguo"] = {
35733,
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
},
["Sigilo de Sincretista"] = {
24160,
},
["Abrazo de la Muerte"] = {
24161,
},
["Llamada del falcón"] = {
24162,
},
["Abrazo del vigilante de Vodouisant"] = {
24163,
},
["Presencia de Vista"] = {
24164,
},
["Maleficio hudú"] = {
24165,
},
["Aura profética"] = {
24167,
},
["Caricia del animista"] = {
24168,
},
["Martillo de Justicia mejorado"] = {
24188,
},
["Palabra de poder mejorada: escudo"] = {
24191,
},
["Tributo a Uther"] = {
24194,
},
["Tributo a Grom"] = {
24195,
},
["Aumenta el daño con hechizos de no-muertos 48"] = {
24197,
},
["Runa del Alba"] = {
24198,
},
["Decapitar"] = {
25669,
},
["Raptor Razzashi presto"] = {
24242,
},
["Cabezas unidas"] = {
24245,
},
["Rebanada zulian"] = {
24251,
},
["Tigre zulian presto"] = {
24252,
},
["Silbido de serpiente"] = {
24254,
},
["Arremetida machacante de Jeklik"] = {
24257,
},
["Desenvoltura mental Mar'li"] = {
24268,
},
["Muñeco de vudú agujereado DRU DND"] = {
24279,
},
["Muñeco de vudú agujereado CAZ DND"] = {
24280,
},
["Muñeco de vudú agujereado PÍC DND"] = {
24281,
},
["Muñeco de vudú agujereado MAG DND"] = {
24282,
},
["Muñeco de vudú agujereado SAC DND"] = {
24284,
},
["Muñeco de vudú agujereado PAL DND"] = {
24285,
},
["Muñeco de vudú agujereado CHA DND"] = {
24288,
},
["Muñeco de vudú agujereado GUE DND"] = {
24289,
},
["Muñeco de vudú agujereado BRU DND"] = {
24290,
},
["Matanza de dragones 48"] = {
24291,
},
["Matanza de dragones 117"] = {
24292,
},
["+14 de pesca"] = {
24301,
174481,
},
["Sedal de eternio"] = {
24302,
},
["Sombra"] = {
107905,
246105,
},
["Guillotina"] = {
1291728,
},
["Succión de sangre"] = {
264108,
273516,
},
["Punto de lanzamiento de hechizo de la Peste: crear cebo de Fangoapestoso"] = {
24325,
},
["Sangre corrupta"] = {
253927,
},
["Mojo"] = {
24346,
43918,
},
["Gran rape"] = {
24347,
},
["Resistencia al miedo 4"] = {
24351,
},
["Furia de demosaurio"] = {
24352,
},
["Instinto primigenio"] = {
50708,
273987,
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
["Elixir de sangre de trol poderoso"] = {
24361,
24368,
},
["Elixir de sangre de mago"] = {
24363,
24365,
},
["Acción libre viva"] = {
24364,
},
["Poción de letargo sin sueños superior"] = {
24366,
},
["Poción de acción viva"] = {
24367,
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
24388,
35409,
308776,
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
24427,
},
["Seccionar mejorado"] = {
24428,
},
["Contrahechizo mejorado"] = {
24429,
},
["Lluvia de Fuego/Llamas infernales mejoradas"] = {
24430,
},
["Fingir muerte mejorado"] = {
24432,
},
["Patada mejorada"] = {
24434,
},
["Luz luminosa"] = {
24498,
},
["Escudo energizado"] = {
24499,
},
["Reenfoque"] = {
24531,
},
["Ráfaga de energía"] = {
24532,
},
["Toque de sanación eficaz"] = {
24542,
},
["Destrucción monumental"] = {
24543,
},
["Potencia Arcana"] = {
24544,
},
["Sanación rápida"] = {
24546,
},
["Armadura quebradiza"] = {
24574,
},
["Carrete roto de Pagle"] = {
24610,
},
["Poder inestable"] = {
24658,
},
["Fuerza agitada"] = {
24661,
},
["Murky"] = {
24696,
},
["Coraza de escamas oníricas"] = {
24703,
},
["Lanzar bomba fétida"] = {
24706,
},
["Traje de pirata"] = {
24717,
},
["Disfraz de ninja"] = {
24718,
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
["Debilitar"] = {
75192,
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
["Dibujar glifos ancestrales"] = {
24815,
95168,
},
["Piedra de poderío sagrada"] = {
24833,
},
["Brazales escupefuego"] = {
24846,
},
["Guanteletes escupefuego"] = {
24847,
},
["Coraza escupefuego"] = {
24848,
},
["Brazales acecharenas"] = {
24849,
},
["Guanteletes acecharenas"] = {
24850,
},
["Coraza acecharenas"] = {
24851,
},
["Tótem Fuente de maná"] = {
24854,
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
96030,
97187,
100052,
},
["Lurky"] = {
24988,
},
["Mataelementales"] = {
74211,
},
["Explosión ácida"] = {
24993,
},
["Sanación de los Tiempos"] = {
24998,
},
["Tótem de espíritu"] = {
79614,
},
["Murki"] = {
25018,
},
["Lanzallamas"] = {
65308,
76420,
78141,
273279,
417740,
472625,
},
["Ron Rumsey blanco"] = {
25037,
},
["Amenaza"] = {
25072,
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
["Moquillo desagradable"] = {
25162,
},
["Amuleto de la Luna"] = {
25207,
25339,
},
["Collar de batalla dorado pesado"] = {
25211,
25320,
},
["Joyería"] = {
196067,
},
["Anillo de piedra lunar maligno"] = {
25323,
},
["Fuegos artificiales"] = {
25465,
127933,
},
["Colgante del escudo de ágata"] = {
25606,
25610,
},
["Colgante de jade de Detonación"] = {
25607,
25618,
},
["Colgante de citrino de sanación dorada"] = {
25608,
25622,
},
["Nudillos de hierro pesados"] = {
25612,
},
["Colgante rosa de plata"] = {
25614,
},
["Anillo de citrino llameante"] = {
25617,
},
["El ojo de jade"] = {
25619,
},
["Fabulosas chuletillas de quimerok de Dirge"] = {
25659,
},
["¡Narain!"] = {
25688,
},
["Alimento cerebral"] = {
25690,
25691,
25692,
25693,
42309,
},
["Sabiola ahumada"] = {
25704,
},
["Unir Dracónico para principiantes"] = {
25719,
},
["Dejar botín"] = {
25720,
},
["Ron Rumsey dorado"] = {
25722,
},
["Energía primigenia"] = {
1225835,
},
["Disyunción mística"] = {
25767,
},
["Colocar boya Arcana"] = {
25783,
},
["Antorcha para invocar demonios"] = {
25793,
},
["Ron Rumsey etiqueta negra"] = {
25804,
},
["Disipar"] = {
441153,
},
["Petardos"] = {
25822,
},
["Foco"] = {
25823,
},
["Cría de tiburón"] = {
25849,
},
["Mareado"] = {
25851,
},
["Jarra festiva vacía"] = {
25853,
},
["Tanque de batalla qiraji negro"] = {
26656,
},
["Golpe de tierra"] = {
25891,
},
["Gracia de la Tierra"] = {
25892,
},
["Daño con arma"] = {
25901,
26596,
26598,
33488,
40723,
},
["Detonación de hechizo"] = {
25906,
},
["Tanque de batalla qiraji azul"] = {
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
["Yeti mecánico tranquilo"] = {
26010,
26011,
},
["Vindicación"] = {
441092,
441093,
},
["Búsqueda de justicia"] = {
441564,
441565,
441566,
},
["Bayas de flor de viento"] = {
26030,
},
["Muñeco de nieve diminuto"] = {
26045,
},
["Tanque de batalla qiraji rojo"] = {
26054,
},
["Tanque de batalla qiraji amarillo"] = {
26055,
},
["Tanque de batalla qiraji verde"] = {
26056,
},
["Defensor de los Fauces de Madera"] = {
26066,
},
["Invocar grinch mecánico"] = {
26067,
},
["Ovación festiva"] = {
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
["Temblor"] = {
398873,
},
["Visión de locura"] = {
26108,
},
["Reputación en Ventormenta"] = {
420226,
},
["Reputación de Orgrimmar"] = {
420225,
},
["Perspicacia obsidiana"] = {
26166,
},
["Púas quitinosas"] = {
26168,
},
["Polenta"] = {
26263,
},
["Crear piedra elunarita"] = {
26265,
},
["Poder de Fuego superior"] = {
26276,
},
["Elixir de poder de Fuego superior"] = {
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
},
["Cohete blanco pequeño"] = {
26294,
},
["Cohete amarillo pequeño"] = {
26295,
},
["Lanzador de fuegos artificiales"] = {
26298,
26442,
129586,
},
["Lanzatracas"] = {
26299,
26443,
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
},
["Cohete rojo grande"] = {
26336,
26422,
},
["Cohete blanco grande"] = {
26337,
},
["Cohete amarillo grande"] = {
26338,
},
["Invitación Lunar"] = {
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
463301,
},
["Bendición de Elune"] = {
247066,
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
["Escudo mercúrico"] = {
26463,
},
["Escudo persistente"] = {
26467,
},
["Distintivo del guardaenjambre"] = {
26480,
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
["Reno invernal"] = {
26529,
},
["Ayudante del Padre Invierno"] = {
26533,
},
["Pequeña ayudante del Invierno"] = {
26541,
},
["Búho de jade"] = {
26551,
120501,
131897,
},
["Invocar Puerta de Arete"] = {
26560,
},
["Colgante del Guerrero de aguamarina"] = {
26562,
},
["Liebre dorada"] = {
26571,
},
["Pantera de perla negra"] = {
26576,
},
["Sigilo 3"] = {
26578,
},
["Cangrejo de veraplata"] = {
26581,
},
["Apertura del arca del escarabajo"] = {
26587,
},
["Apertura del arca del escarabajo superior"] = {
26588,
},
["Jabalí de veraplata"] = {
26593,
},
["Serpiente de rubí"] = {
26599,
},
["Búho de esmeralda"] = {
26600,
},
["Corona de sangre"] = {
26605,
26920,
},
["Cangrejo de diamante negro"] = {
26609,
},
["Escórpido de hierro negro"] = {
26614,
},
["Curar envenenamiento"] = {
26677,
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
["Madeja de tejido abisal imbuido"] = {
26747,
},
["Bolsa de tejido abisal imbuido"] = {
26749,
},
["Madeja de paño de alma"] = {
26750,
},
["Tela lunar primigenia"] = {
26751,
},
["Cinturón de fuego de hechizo"] = {
26752,
},
["Guantes de fuego de hechizo"] = {
26753,
},
["Toga de fuego de hechizo"] = {
26754,
},
["Bolsa de fuego de hechizo"] = {
26755,
},
["Sobrehombros de tejido de sombra congelado"] = {
26756,
},
["Botas de tejido de sombra congelado"] = {
26757,
},
["Toga de tejido de sombra congelado"] = {
26758,
},
["Bolsa de las Sombras de ébano"] = {
26759,
},
["Cinturón de tela lunar primigenia"] = {
26760,
},
["Sobrehombros de tela lunar primigenia"] = {
26761,
},
["Toga de tela lunar primigenia"] = {
26762,
},
["Bolsa de tela lunar primigenia"] = {
26763,
},
["Toga de tejido abisal"] = {
26773,
},
["Guerrera de tejido abisal"] = {
26774,
},
["Pantalones de tejido abisal imbuido"] = {
26775,
},
["Botas de tejido abisal imbuido"] = {
26776,
},
["Toga de tejido abisal imbuido"] = {
26777,
},
["Guerrera de tejido abisal imbuido"] = {
26778,
},
["Guantes de paño de alma"] = {
26779,
},
["Sobrehombros de paño de alma"] = {
26780,
},
["Jubón de paño de alma"] = {
26781,
},
["Brazales de tejido Arcano"] = {
26782,
},
["Botas de tejido Arcano"] = {
26783,
},
["Toga de tejido Arcano"] = {
26784,
},
["Fragmento de la estrella caída"] = {
26789,
},
["Manta de picnic"] = {
26846,
},
["Figurilla: liebre dorada"] = {
26873,
},
["Figurilla: pantera de perla negra"] = {
26875,
},
["Corona de rubí de restauración"] = {
26878,
},
["Figurilla: cangrejo de veraplata"] = {
26881,
},
["Figurilla: jabalí de veraplata"] = {
26882,
},
["La protección aguamarina"] = {
26887,
},
["Sortija con incrustaciones de gemas"] = {
26896,
},
["Collar de ópalo de impacto"] = {
26897,
},
["Descorazonado"] = {
71909,
},
["Dar pulsera de amistad"] = {
26899,
},
["Figurilla: serpiente de rubí"] = {
26900,
},
["Corona de esmeralda de destrucción"] = {
26906,
},
["Figurilla: búho de esmeralda"] = {
26909,
},
["Anillo de sombras amargas"] = {
26910,
},
["Figurilla: cangrejo de diamante negro"] = {
26912,
},
["Figurilla: escórpido de hierro negro"] = {
26914,
},
["Collar de la torre de diamantes"] = {
26915,
},
["Colgante de espada de arcanita"] = {
26918,
},
["Venda de tejido abisal"] = {
27032,
},
["Venda de tejido abisal gruesa"] = {
27033,
},
["Sigilo +8"] = {
27037,
},
["Salud de mascota aumentada +3%"] = {
27038,
},
["Golpes críticos de mascota aumentados +2%"] = {
27043,
},
["Parte izquierda del amuleto de Lord Valthalak"] = {
27146,
},
["Invocar a Mor Pezuña Gris DND"] = {
27184,
},
["Invocar a Isalien DND"] = {
27190,
},
["Invocar a Jaren y Sothos DND"] = {
27191,
},
["Invocar a Kormok DND"] = {
27201,
},
["Invocar a Lord Valthalak DND"] = {
27202,
},
["Invocar a varios DND"] = {
27203,
},
["Daño de mascota aumentado +3%"] = {
27206,
},
["Armadura de mascota aumentada +10%"] = {
27225,
},
["Gurky"] = {
27241,
},
["Succión de energía"] = {
65008,
},
["Inculcar espíritu de Lord Valthalak DND"] = {
27360,
},
["Destilador ectoplásmico"] = {
27433,
},
["Invocar a Thelrin DND"] = {
27517,
},
["Reducción de daño con hechizos"] = {
27518,
},
["Activador de drenaje de maná"] = {
27522,
},
["Armadura de obsidiana"] = {
27539,
},
["Activador de Silencio"] = {
27561,
},
["Pies Rápidos"] = {
27570,
},
["Cascada de rosas"] = {
27571,
},
["Cinturón de obsidiana pesado"] = {
27585,
},
["Escudo de obsidiana dentado"] = {
27586,
},
["Coraza gruesa de obsidiana"] = {
27587,
},
["Cinturón de obsidiana ligero"] = {
27588,
},
["Garra negra del Destructor"] = {
27589,
},
["Guerrera de malla de obsidiana"] = {
27590,
},
["Detector de fantasmas extradimensional"] = {
27616,
},
["Bloque de hielo"] = {
361059,
397291,
397292,
397293,
},
["Cortar alas"] = {
105759,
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
27675,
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
["Detonar maná"] = {
92601,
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
["Runa oscura"] = {
27869,
},
["Mole"] = {
27899,
},
["Esquivar superior"] = {
27906,
47051,
47766,
},
["Vara disciplinaria"] = {
27907,
},
["Sanación excelente"] = {
27911,
},
["Versatilidad primordial"] = {
27913,
33991,
},
["Entereza"] = {
27914,
27950,
67699,
67753,
},
["[PH] Obtener muestra"] = {
27922,
},
["Parada"] = {
27946,
},
["Maña"] = {
27951,
},
["Salud excepcional"] = {
27957,
},
["Maná excepcional"] = {
27958,
},
["Estadísticas excepcionales"] = {
27960,
},
["Armadura sublime"] = {
27961,
28502,
33992,
},
["Golpear sublime"] = {
27967,
},
["Potencia"] = {
27972,
268523,
},
["Poder con hechizos sublime"] = {
27975,
33997,
},
["Agilidad sublime"] = {
27977,
44529,
54494,
60663,
74213,
},
["Fuego solar"] = {
27981,
},
["Escarcha de alma"] = {
27982,
},
["Mangosta"] = {
27984,
},
["Oleada de hechizos"] = {
28003,
},
["Maestro de batalla"] = {
28004,
},
["Aceite de maná excelente"] = {
28013,
28016,
},
["Aceite de zahorí excelente"] = {
28017,
28019,
},
["Polvo Arcano"] = {
28021,
},
["Fragmento centelleante grande"] = {
28022,
},
["Velocidad de relámpago"] = {
60346,
},
["Crear aire primigenio"] = {
28100,
},
["Crear tierra primigenia"] = {
28101,
},
["Crear fuego primigenio"] = {
28102,
},
["Crear agua primigenia"] = {
28103,
},
["Crear sombra primigenia"] = {
28104,
},
["Crear maná primigenio"] = {
28105,
},
["Crear vida primigenia"] = {
28106,
},
["Destello"] = {
333976,
452222,
},
["Oleada de poder"] = {
29271,
29308,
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
455394,
455482,
458573,
463095,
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
["Invocar a Aquantion"] = {
28226,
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
["Colocar cristal imbuido"] = {
28247,
},
["Sorpresa de araña crujiente"] = {
28267,
},
["Cardo de sangre"] = {
28273,
},
["Crematoria"] = {
28282,
265170,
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
["Quemar restos de trol momificado"] = {
28451,
},
["Explosión oscura"] = {
215444,
},
["Coraza Parraférrea"] = {
28461,
},
["Guantes Parraférrea"] = {
28462,
},
["Cinturón Parraférrea"] = {
28463,
},
["Yelmo zarzal"] = {
28472,
},
["Botas zarzal"] = {
28473,
},
["Cinturón zarzal"] = {
28474,
},
["Jubón nemoroso"] = {
28480,
},
["Corona nemorosa"] = {
28481,
},
["Sobrehombros nemorosos"] = {
28482,
},
["Jarabe finiquiplaga"] = {
28486,
},
["Terky"] = {
28487,
},
["Infusión finiquiplaga"] = {
28488,
},
["Camuflaje"] = {
28489,
259332,
},
["Fuerza sublime"] = {
28490,
33995,
96261,
},
["Escabullida"] = {
28492,
},
["Poder de Escarcha sublime"] = {
28493,
},
["Poción de fuerza demente"] = {
28494,
28550,
},
["Detección de sigilo superior"] = {
28496,
},
["Agilidad poderosa"] = {
28497,
95471,
},
["Poder de Fuego sublime"] = {
28501,
},
["Poder de las Sombras sublime"] = {
28503,
},
["Letargo sin sueños sublime"] = {
28504,
},
["Poley"] = {
28505,
},
["Poción de los héroes"] = {
28506,
},
["Destrucción"] = {
28508,
},
["Potenciación"] = {
134870,
},
["Escudo de hierro"] = {
28515,
},
["Torrente de La Fuente del Sol"] = {
28516,
},
["Frasco de fortificación"] = {
28518,
},
["Frasco de versatilidad poderosa"] = {
28519,
},
["Frasco de asalto incansable"] = {
28520,
},
["Frasco de Luz cegadora"] = {
28521,
},
["Flor vil"] = {
28527,
},
["Aumento de daño por multidisparo"] = {
28539,
},
["Frasco de muerte pura"] = {
28540,
},
["Elixir de camuflaje"] = {
28543,
},
["Poción de Escabullida"] = {
28546,
},
["Velo"] = {
28548,
},
["Elixir de poder de Escarcha sublime"] = {
28549,
},
["Elixir del ojo escrutador"] = {
28552,
},
["Elixir de agilidad sublime"] = {
28553,
},
["Poción de velo"] = {
28554,
79528,
},
["Superpoción de maná"] = {
28555,
},
["Elixir de poder de Fuego sublime"] = {
28556,
},
["Elixir de defensa sublime"] = {
28557,
},
["Elixir de poder de las Sombras sublime"] = {
28558,
},
["Poción de letargo sin sueños sublime"] = {
28562,
},
["Poción de heroicidad"] = {
28563,
},
["Poción de celeridad"] = {
28564,
},
["Poción de destrucción"] = {
28565,
},
["Transmutar: aire primigenio a fuego primigenio"] = {
28566,
},
["Transmutar: tierra primigenia a agua primigenia"] = {
28567,
},
["Transmutar: fuego primigenio a tierra primigenia"] = {
28568,
},
["Transmutar: agua primigenia a aire primigenio"] = {
28569,
},
["Elixir de sangre de mago sublime"] = {
28570,
},
["Poción de Protección contra el Fuego sublime"] = {
28571,
},
["Poción de Protección contra la Escarcha sublime"] = {
28572,
},
["Poción de Protección contra la Naturaleza sublime"] = {
28573,
},
["Poción de Protección contra lo Arcano sublime"] = {
28575,
},
["Poción de Protección contra las Sombras sublime"] = {
28576,
},
["Poción de Protección contra lo Sagrado sublime"] = {
28577,
},
["Elixir de potenciación"] = {
28578,
},
["Poción de escudo de hierro"] = {
28579,
},
["Sanar a superviviente draenei"] = {
28624,
},
["Propagar agente neutralizador"] = {
28700,
},
["Copo de llamas"] = {
28714,
},
["Semilla de pesadilla"] = {
28726,
},
["Rapidín"] = {
28738,
},
["Don Cochinillo"] = {
28739,
},
["Mostachia la Rata"] = {
28740,
},
["Misión: preparar la documentación de instrucción de campo"] = {
28745,
},
["Infusión de maná"] = {
28760,
227414,
},
["Blasón de destripador"] = {
28777,
},
["Reflejo de Loatheb"] = {
28778,
},
["Esencia de Sapphiron"] = {
28779,
},
["El ojo de muerto"] = {
28780,
},
["Palabra de deshielo"] = {
28800,
},
["Lanzar combustible a hoguera"] = {
28806,
},
["Probabilidad de golpe crítico aumentada"] = {
180962,
},
["El ojo de reducción"] = {
28862,
},
["Consumo"] = {
214837,
},
["Asesino de no-muertos 60"] = {
28870,
},
["Espíritu de verano"] = {
28871,
},
["Increase Spell Dam Undead 26"] = {
28876,
},
["Arma consagrada"] = {
28891,
37360,
},
["Aceite de zahorí bendito"] = {
28898,
},
["Granate de sangre luminoso"] = {
28903,
},
["Granate de sangre llamativo"] = {
28905,
},
["Espesartita de llamas con inscripciones"] = {
28910,
},
["Espesartita de llamas temeraria"] = {
28912,
},
["Draenita de sombras destellante"] = {
28914,
},
["Espesartita de llamas pujante"] = {
28915,
},
["Peridoto intenso radiante"] = {
28916,
},
["Peridoto intenso dentado"] = {
28917,
},
["Peridoto intenso regio"] = {
28918,
},
["Draenita de sombras intemporal"] = {
28925,
},
["Draenita de sombras purificada"] = {
28927,
},
["Draenita de sombras cambiante"] = {
28933,
},
["Draenita de sombras soberana"] = {
28936,
},
["Draenita dorada lisa"] = {
28944,
},
["Draenita dorada sutil"] = {
28947,
},
["Piedra lunar azur rígida"] = {
28948,
},
["Piedra lunar azur maciza"] = {
28950,
},
["Piedra lunar azur chispeante"] = {
28953,
},
["Piedra lunar azur tormentosa"] = {
28955,
},
["Transformar en bailarín"] = {
29004,
},
["Refresco efervescente"] = {
29006,
},
["Bebida energética con burbujas"] = {
29029,
},
["Golosina de verano rica"] = {
29041,
},
["Desactivar cristal lunar de elfo de la noche"] = {
29049,
},
["Manzana roja refrescante"] = {
29055,
},
["Destrero de la muerte de Naxxramas"] = {
29059,
},
["Vara soberana"] = {
29070,
},
["Campeón del Alba"] = {
29112,
29113,
},
["Tostar esmorcs"] = {
29116,
},
["Láser de dolor de ojos"] = {
30740,
},
["Descarga eléctrica"] = {
29150,
},
["Trabazón estigia"] = {
29162,
},
["Purificar carne de jabinferno"] = {
29200,
},
["Brebaje festivo ígneo"] = {
47175,
},
["Cerveza negra Brillante"] = {
29236,
217498,
},
["Azotador enriquecido"] = {
29251,
},
["Residuo de maná cristalizado"] = {
29276,
},
["Objeto - Colocar gema de señalización"] = {
29279,
},
["Vial de limpieza"] = {
29297,
},
["Invocar elemental de ceniza"] = {
29305,
},
["Polvo de maná condensado"] = {
29312,
},
["Quest - Healing Salve"] = {
29314,
},
["Test carga de zapador"] = {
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
["Retirar cristal santificado"] = {
29343,
},
["Cerveza especial de Bruma Dorada"] = {
29348,
},
["Encapsular a abisario"] = {
29364,
},
["Señal de luz"] = {
29384,
},
["Capturar cría de kaliri hembra"] = {
29435,
},
["Invitación a la fiesta del Refugio de Saltheril"] = {
29451,
},
["Punta de escudo de acero vil"] = {
29454,
29657,
},
["Poder de la Plaga"] = {
29467,
},
["Temple de la Plaga"] = {
29475,
},
["Entereza de la Plaga"] = {
29480,
},
["Poderío de la Plaga"] = {
29483,
},
["Flecha de Escarcha"] = {
29501,
},
["La coraza del perforador"] = {
29506,
},
["Resguardo de escudo inferior"] = {
29507,
29728,
},
["Veneno de boticario"] = {
29517,
},
["Inocular buhíco Cubrebosque"] = {
29528,
},
["Rellena ampolla azur"] = {
29542,
},
["Gran maza de adamantita"] = {
29566,
},
["Cuchilla de adamantita"] = {
29568,
},
["Daga de adamantita"] = {
29569,
},
["Estoque de adamantita"] = {
29571,
},
["Jom Gabbar"] = {
29602,
},
["Brazales de placas de adamantita"] = {
29603,
},
["Guantes de placas de adamantita"] = {
29605,
},
["Coraza de adamantita"] = {
29606,
},
["Cinturón de adamantita encantada"] = {
29608,
},
["Coraza de adamantita encantada"] = {
29610,
},
["Botas de adamantita encantada"] = {
29611,
},
["Leotardos de adamantita encantada"] = {
29613,
},
["Brazales Aterrallamas"] = {
29614,
},
["Yelmo Aterrallamas"] = {
29615,
},
["Guantes Aterrallamas"] = {
29616,
},
["Coraza Aterrallamas"] = {
29617,
},
["Guantes de acero vil"] = {
29619,
},
["Leotardos de acero vil"] = {
29620,
},
["Yelmo de acero vil"] = {
29621,
},
["Guanteletes de la Torre de Hierro"] = {
29622,
},
["Bala de cañón flameante"] = {
29625,
},
["Cinturón de korio"] = {
29628,
},
["Pantalones de korio"] = {
29629,
},
["Botas de korio"] = {
29630,
},
["Disparo con púas"] = {
29634,
},
["Bala flameante"] = {
29635,
},
["Aguijón del vigilante"] = {
29637,
},
["Guantes de acerira"] = {
29642,
},
["Yelmo de acerira"] = {
29643,
},
["Coraza de acerira"] = {
29645,
},
["Guantes de acero presto"] = {
29648,
},
["Coraza de paz terrenal"] = {
29649,
},
["Piedra de afilar vil"] = {
194484,
},
["Piedra de afilar de adamantita"] = {
29656,
},
["Guanteletes de furia vil"] = {
29658,
},
["Guanteletes de presacero"] = {
29662,
},
["Yelmo de tormenta"] = {
29663,
},
["Yelmo de adepto defensor"] = {
29664,
},
["Yelmo de El Guardián del Juramento"] = {
29668,
},
["Brazales de acero vil negros"] = {
29669,
},
["Brazales de la Fortaleza Verde"] = {
29671,
},
["Brazales benditos"] = {
29672,
},
["Transmutar: poderío primigenio"] = {
29688,
},
["Hoja larga de acero vil"] = {
29692,
},
["Campeón de korio"] = {
29693,
},
["Hacha de batalla vil afilada"] = {
29694,
},
["Segadora de acero vil"] = {
29695,
},
["Martillo rúnico"] = {
29696,
},
["Gran maza vil endurecida"] = {
29697,
},
["Hoja rúnica de eternio"] = {
29698,
},
["Réquiem"] = {
29699,
},
["Mano de la eternidad"] = {
29700,
},
["Resguardo de escudo superior"] = {
29720,
29729,
},
["Llamar a espíritu de lobo ancestral"] = {
29731,
},
["Orbe de Avruu"] = {
29764,
},
["Sobrecarga"] = {
84973,
},
["Plantar semillas de árbol"] = {
29773,
},
["Usar el sombrero de bebidas de Mirren"] = {
29830,
},
["Presencia intangible"] = {
230080,
},
["Flor de muerte"] = {
275974,
},
["Lanzar red de pescar"] = {
29866,
},
["Maná suelto"] = {
230140,
},
["Esposas elfas"] = {
29909,
},
["Alimentar animal capturado"] = {
29917,
},
["Buche enorme"] = {
275968,
},
["Corona de llamas"] = {
230257,
},
["Polimorfia en masa"] = {
361095,
},
["Aliento de dragón"] = {
371846,
397233,
397234,
397235,
},
["Invocar robot"] = {
30009,
},
["Invocar a Naias"] = {
30015,
},
["Reprensión de Carinda"] = {
30077,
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
["Profanar tumba de Uther"] = {
30098,
},
["Domesticar dracohalcón enloquecido"] = {
30099,
},
["Domesticar garragil anciano"] = {
30102,
},
["Domesticar murciélago brumoso"] = {
30105,
},
["Ash'ana"] = {
30152,
},
["Prole de hipogrifo"] = {
30156,
},
["Fuegos artificiales morados"] = {
30161,
},
["Traje de ogro rojo"] = {
30167,
},
["Tortuga de montar"] = {
30174,
},
["Quemar efigie del Hombre de Mimbre"] = {
30212,
},
["Bomba de hierro vil"] = {
30216,
},
["Granada de adamantita"] = {
30217,
},
["Muestra de agua pura"] = {
30226,
},
["Recuperar ascuas viles"] = {
30230,
},
["Hipervisión"] = {
30249,
},
["Mira de adamantita"] = {
30250,
30329,
},
["Mira de korio"] = {
30252,
30332,
},
["Mira de eternio estabilizada"] = {
30260,
30334,
},
["Invocar robot luchador"] = {
30261,
},
["Bengala de humo blanco"] = {
30262,
30341,
},
["Bengala de humo rojo"] = {
30263,
30342,
},
["Bengala de humo verde"] = {
30264,
30344,
},
["Bengala de humo azul"] = {
30265,
30343,
},
["Sentidos agudizados"] = {
30297,
221748,
},
["Disfraz de árbol"] = {
30298,
},
["Rifle de adamantita"] = {
30313,
},
["Bocarda de acero vil"] = {
30314,
},
["Rifle de korio ornamentado"] = {
30315,
},
["Gafas Volopiñón"] = {
30316,
},
["Gafas de amplificación de poder"] = {
30317,
},
["Gafas de detección ultraespectrópicas"] = {
30318,
},
["Gafas de hipervisión"] = {
30325,
},
["Robotito triturador"] = {
30337,
},
["Caja de herramientas de hierro vil"] = {
30348,
},
["Caja de herramientas de titanio"] = {
30349,
},
["Infusión Arcana"] = {
51987,
},
["Apertura de la jaula de Brazolanudo"] = {
30406,
},
["Verter el agua más pura"] = {
30408,
},
["Manual de idioma fúrbolg"] = {
30419,
},
["Extraer gas"] = {
30427,
48929,
},
["Carga de seforio elemental"] = {
30434,
30547,
},
["Agrandar alimaña"] = {
30435,
},
["Botas cohete calzadas"] = {
51582,
},
["Cuasi-invulnerabilidad"] = {
30458,
},
["La más grande"] = {
30461,
},
["Supercarga de zapador"] = {
30486,
},
["Visión de vidente"] = {
30489,
},
["Pollificador"] = {
30507,
},
["Casco reforzado de supervisor"] = {
30519,
},
["Torreta de llamas"] = {
30526,
},
["Extractor de motas de zapacelerador"] = {
30548,
},
["Redención del Caído"] = {
30550,
228859,
},
["Inyector de poción de sanación"] = {
30551,
67486,
},
["Inyector de poción de maná"] = {
30552,
67487,
},
["Cólera de los titanes"] = {
30557,
228916,
},
["Botas cohete Xtremo"] = {
30556,
},
["Legado del rey de la montaña"] = {
30562,
228807,
},
["Tormento del huargen"] = {
30567,
228849,
},
["Crear calco de monumento"] = {
30602,
},
["Extraer muestra de cristal"] = {
30611,
30612,
30617,
},
["Aplastar"] = {
313033,
},
["Colocar comida"] = {
30635,
312271,
312272,
312273,
312274,
312275,
312276,
312277,
312278,
312279,
312280,
312281,
312282,
312283,
312284,
312285,
312286,
312287,
312288,
312289,
},
["Rastrear nube de gas"] = {
30645,
},
["Domesticar reptador con púas"] = {
30646,
},
["Domesticar maderazancudo superior"] = {
30653,
},
["Domesticar acechador nocturno"] = {
30654,
},
["Infusión vil"] = {
40396,
244176,
},
["Abrir jaula"] = {
30767,
},
["Activador de invocar al elekk de Kessel"] = {
30840,
},
["Vitalidad del rastreador"] = {
30845,
},
["Perspicacia del rastreador"] = {
30847,
},
["Ferocidad del rastreador"] = {
30848,
},
["Marcar múrloc"] = {
30877,
},
["Invocar aspecto de Keanna"] = {
30978,
},
["Colocar estandarte draenei"] = {
30988,
},
["Amortiguación de Escarcha"] = {
30994,
},
["Amortiguación de Fuego"] = {
30997,
},
["Amortiguación de Naturaleza"] = {
30999,
},
["Amortiguación de las Sombras"] = {
31000,
},
["Amortiguación Arcana"] = {
31002,
},
["Apertura de la jaula de la princesa Semprepino"] = {
31003,
},
["Collar de acero vil grueso"] = {
31023,
31067,
},
["Colgante de rubí vivo"] = {
31024,
31068,
},
["Cadena de eternio trenzada"] = {
31025,
31070,
},
["Abrazo del alba"] = {
31026,
31072,
},
["Ojo de la noche"] = {
31033,
31071,
},
["Cadena del búho Crepuscular"] = {
31035,
31076,
},
["Llama verdeante"] = {
32981,
},
["Jabalí de acero vil"] = {
31038,
},
["Cangrejo de piedra del alba"] = {
31039,
},
["Serpiente de rubí vivo"] = {
31040,
},
["Búho de talasita"] = {
31045,
},
["Pantera de ojo de noche"] = {
31047,
},
["Sortija de korio de las Sombras"] = {
31053,
},
["Sortija de korio de Escarcha"] = {
31054,
},
["Sortija de korio del infierno"] = {
31055,
},
["Sortija de korio de hojas"] = {
31056,
},
["Sortija de korio Arcana"] = {
31057,
},
["Anillo de acero vil pesado"] = {
31058,
},
["Anillo de eternio delicado"] = {
31060,
},
["Sortija de eternio llameante"] = {
31061,
},
["Colgante de la llama helada"] = {
31062,
},
["Colgante de deshielo"] = {
31063,
},
["Colgante de fulminación"] = {
31064,
},
["Colgante del final de las Sombras"] = {
31065,
},
["Colgante de la runa anodina"] = {
31066,
},
["Nimbo de la llama verdeante"] = {
31077,
},
["Aro de poderío Arcano"] = {
31078,
},
["Figurilla: jabalí de acero vil"] = {
31079,
},
["Figurilla: cangrejo de piedra del alba"] = {
31080,
},
["Figurilla: serpiente de rubí vivo"] = {
31081,
},
["Figurilla: búho de talasita"] = {
31082,
},
["Figurilla: pantera de ojo de noche"] = {
31083,
},
["Rubí vivo llamativo"] = {
31084,
},
["Rubí vivo delicado"] = {
31085,
},
["Rubí vivo luminoso"] = {
31088,
},
["Piedra del alba sutil"] = {
31090,
},
["Rubí vivo ostentoso"] = {
31091,
},
["Estrella de Elune sólida"] = {
31092,
},
["Estrella de Elune tormentosa"] = {
31095,
},
["Piedra del alba lisa"] = {
31097,
},
["Estrella de Elune rígida"] = {
31098,
},
["Piedra del alba mística"] = {
31101,
},
["Ojo de noche soberano"] = {
31102,
},
["Ojo de noche cambiante"] = {
31103,
},
["Ojo de noche intemporal"] = {
31104,
},
["Topacio noble con inscripciones"] = {
31106,
},
["Topacio noble pujante"] = {
31107,
},
["Topacio noble temerario"] = {
31108,
},
["Ojo de noche destellante"] = {
31109,
},
["Talasita radiante"] = {
31111,
},
["Ojo de noche purificado"] = {
31112,
},
["Talasita dentada"] = {
31113,
},
["Diario de Medivh"] = {
31114,
},
["Marcar la Eclíptica"] = {
31118,
},
["Registrar constelaciones"] = {
31120,
},
["Trazar órbitas"] = {
31121,
},
["Estrella de Elune chispeante"] = {
31149,
},
["Reunir energía de luz"] = {
45351,
},
["Vasija refulgente"] = {
31225,
},
["Incinerando huesos de dragón"] = {
31268,
},
["Enjambre de carroña"] = {
225131,
},
["Bengala de señalización"] = {
31333,
77488,
163878,
195071,
},
["Red de tejido abisal"] = {
31367,
},
["Red de tejido abisal pesada"] = {
31368,
31461,
},
["Hilo de hechizo de plata"] = {
31369,
31431,
},
["Hilo de hechizo de oro"] = {
31370,
31433,
},
["Hilo de hechizo místico"] = {
31371,
31430,
},
["Hilo de hechizo rúnico"] = {
31372,
31432,
},
["Paño de hechizos"] = {
31373,
},
["Brazales implacables"] = {
31434,
},
["Brazales del caos"] = {
31435,
},
["Brazales golpenegro"] = {
31437,
},
["Capa del vacío negro"] = {
31438,
},
["Capa de eternidad"] = {
31440,
},
["Manteo blanco de enmienda"] = {
31441,
},
["Faja implacable"] = {
31442,
},
["Faja de ruina"] = {
31443,
},
["Cinturón negro de sabiduría"] = {
31444,
},
["Manteo de resolución"] = {
31448,
},
["Sobrevesta de venganza"] = {
31449,
},
["Capa de tejido de maná"] = {
31450,
},
["Pantalones con remiendos blancos"] = {
31451,
},
["Pantalones de golpe de hechizo"] = {
31452,
},
["Pantalones de conjuro de batalla"] = {
31453,
},
["Caperuza con remiendos blancos"] = {
31454,
},
["Caperuza de golpe de hechizo"] = {
31455,
},
["Caperuza de conjuro de batalla"] = {
31456,
},
["Bolsa de joyas"] = {
31459,
},
["Summon Black Morass Dragon Helper"] = {
31479,
},
["Sofocar llama eterna"] = {
31497,
},
["Muestra de agua de Bruma de Sangre"] = {
31549,
},
["Amuleto de cuervo tormentoso"] = {
31606,
},
["Volver a Templar"] = {
31613,
},
["Desactivar fuente de alimentación"] = {
31614,
},
["Fuerza de la tierra"] = {
273461,
},
["Caparazón antimagia"] = {
371909,
397272,
397273,
397274,
},
["Extraña sensación"] = {
31694,
},
["Decreto de La Cámara de las Sombras"] = {
31696,
},
["Carga estática"] = {
136082,
443663,
443670,
},
["Semillas de Parraférrea"] = {
31736,
},
["Lanzamiento de lanza"] = {
156304,
231976,
},
["Descarga Sagrada"] = {
230015,
},
["Caparazón de disuasión"] = {
31771,
},
["Mente centrada"] = {
31794,
},
["Atiesh visual"] = {
31796,
},
["Cereza de Nagrand"] = {
31920,
},
["Fuego viviente"] = {
31927,
},
["Invocar jaula para múrlocs"] = {
31949,
},
["Activador de bomba de Fuego"] = {
31958,
},
["Lanzar roca de Gordawg"] = {
32001,
},
["Bengala de expedición"] = {
32027,
},
["Abrazo de Elune"] = {
32028,
},
["Invocar a Gurok"] = {
32036,
},
["Colocar Tótem de Feropantano"] = {
32037,
},
["Ilusión de espíritu de pájaro"] = {
32038,
},
["Cristal de visión violeta"] = {
32042,
},
["Favor de Thrallmar"] = {
32096,
},
["Favor del Bastión del Honor"] = {
32098,
},
["Musgo de pantano medicinal"] = {
32125,
},
["Dije de la Horda"] = {
32140,
},
["Fuego líquido"] = {
32146,
},
["Colocar confalón de batalla de Mag'har"] = {
32205,
},
["Eludir"] = {
32600,
146343,
},
["Grifo dorado"] = {
32235,
},
["Grifo de ébano"] = {
32239,
},
["Grifo nevado"] = {
32240,
},
["Grifo azul presto"] = {
32242,
},
["Jinete del viento leonado"] = {
32243,
},
["Jinete del viento azul"] = {
32244,
},
["Jinete del viento verde"] = {
32245,
},
["Jinete del viento rojo presto"] = {
32246,
},
["Apertura de la prisión de Corki"] = {
32249,
32255,
32384,
},
["Estatua de piedra férrea"] = {
32254,
},
["Runa de amparo inferior"] = {
32274,
},
["Runa de amparo superior"] = {
32282,
32285,
},
["Grifo rojo presto"] = {
32289,
},
["Grifo verde presto"] = {
32290,
},
["Grifo morado presto"] = {
32292,
},
["Jinete del viento verde presto"] = {
32295,
},
["Jinete del viento amarillo presto"] = {
32296,
},
["Jinete del viento morado presto"] = {
32297,
},
["Cría abisal"] = {
32298,
},
["Champiñón tallolargo"] = {
32304,
},
["Toxina de hongos"] = {
32305,
},
["Clavar estandarte ogro Mazo de Guerra"] = {
32307,
},
["Plantar estandarte de Mata'penas"] = {
32314,
},
["Apertura de la prisión Mazo de Guerra"] = {
32347,
},
["Poder enfocado"] = {
32355,
},
["Odio ardiente"] = {
32362,
},
["Poder de rezo"] = {
32367,
},
["Refuerzo para armadura de vindicador"] = {
32398,
32457,
},
["Refuerzo para armadura de magister"] = {
32399,
32458,
},
["Hacer señales de humo"] = {
32408,
},
["Plantillas cómodas"] = {
32426,
32482,
},
["Neutralize Veil Shalas Defenses"] = {
32446,
},
["Cuero de pellejo nudoso"] = {
163205,
},
["Cuero de pellejo nudoso grueso"] = {
32455,
},
["Fusta"] = {
32461,
47103,
},
["Sombrero morado a la moda"] = {
32485,
},
["Sombrero de aventurero a la moda"] = {
32487,
},
["Sombrero carmesí a la moda"] = {
32488,
},
["Sombrero de la jungla a la moda"] = {
32489,
},
["Guantes de cuero vil"] = {
32490,
},
["Botas de cuero vil"] = {
32493,
},
["Leotardos de cuero vil"] = {
32494,
},
["Jubón de uñagrieta pesado"] = {
32495,
},
["Leotardos de uñagrieta pesados"] = {
32496,
},
["Botas de uñagrieta pesadas"] = {
32497,
},
["Cinturón de acechador vil"] = {
32498,
},
["Brazales de acechador vil"] = {
32499,
},
["Coraza de acechador vil"] = {
32500,
},
["Cinturón de furia abisal"] = {
32501,
},
["Leotardos de furia abisal"] = {
32502,
},
["Botas de furia abisal"] = {
32503,
},
["Esquema de bomba Arcana, página 1 (Alianza)"] = {
32574,
},
["Esquema de bomba Arcana, página 2 (Alianza)"] = {
32575,
},
["Esquema de bomba Arcana, página 3 (Alianza)"] = {
32576,
},
["Esquema de bomba Arcana, página 4 (Alianza)"] = {
32577,
},
["Ungüento de Gor'drek"] = {
32578,
},
["Fetiche poderoso desalmado"] = {
32580,
},
["Purificar altar"] = {
32633,
},
["Hechizo de adivinación"] = {
34717,
},
["Extracto del más allá"] = {
32646,
},
["Comunión con los ancestros"] = {
32649,
},
["Perforar"] = {
277673,
},
["Colocación de una bomba incendiaria"] = {
32744,
},
["Transmutar: diamante de tormenta de tierra"] = {
32765,
},
["Transmutar: diamante de fuego celeste"] = {
32766,
},
["Estatua de piedra burda"] = {
32802,
},
["Estatua de piedra pesada"] = {
32803,
},
["Estatua de piedra sólida"] = {
32804,
},
["Estatua de piedra densa"] = {
32805,
},
["Estatua de piedra primigenia"] = {
32806,
32810,
},
["Bengala de humo morado"] = {
32812,
32814,
},
["Redimir restos de draenei"] = {
32834,
},
["Restauración de maná"] = {
33511,
},
["Diamante de tormenta de tierra potente"] = {
32866,
},
["Diamante de tormenta de tierra vigorizante"] = {
32867,
},
["Diamante de tormenta de tierra tenaz"] = {
32868,
},
["Diamante de tormenta de tierra brutal"] = {
32869,
},
["Diamante de tormenta de tierra perspicaz"] = {
32870,
},
["Diamante de fuego celeste destructor"] = {
32871,
},
["Diamante de fuego celeste místico"] = {
32872,
},
["Diamante de fuego celeste presto"] = {
32873,
},
["Diamante de fuego celeste enigmático"] = {
32874,
},
["Mirada"] = {
195503,
},
["Estoicismo"] = {
32957,
},
["Bonus de alcance de Choque de chamán"] = {
32973,
},
["Esencia bidimensional superior"] = {
32977,
},
["Esencia bidimensional inferior"] = {
32978,
},
["Ignición de la máquina de asedio de la Horda"] = {
32979,
},
["Consumir esencia"] = {
33012,
},
["Consumir vida"] = {
33014,
},
["Bonus de Escudo de relámpagos chamán"] = {
33020,
},
["Cigala mágica"] = {
33050,
},
["Pide un deseo"] = {
33060,
},
["Reducción de tiempo de reutilización de Círculo demoníaco"] = {
33063,
},
["Bonus de alcance de Explosión de Fuego de mago"] = {
33066,
},
["Ignición de la máquina de asedio de la Alianza"] = {
33067,
},
["Vigilancia del Coloso"] = {
33089,
},
["Determinación"] = {
411126,
},
["Chuleta de lince"] = {
33276,
},
["Solomillo de venado lunar asado"] = {
33277,
},
["Bocadillos de murciélago"] = {
33278,
},
["Pinchito de águila ratonera"] = {
33279,
},
["Perrito de devastador"] = {
33284,
},
["Basilisco ennegrecido"] = {
33286,
},
["Uñagrieta asado"] = {
33287,
},
["Hamburguesa de distorsión"] = {
33288,
},
["Chuleta de talbuk"] = {
33289,
},
["Trucha ennegrecida"] = {
33290,
},
["Delicias de colavil"] = {
33291,
},
["Pescado con esporas ennegrecido"] = {
33292,
},
["Pezfango a la parrilla"] = {
33293,
},
["Pezazul pochado"] = {
33294,
},
["Palitos de pez dorado"] = {
33295,
},
["Cigala picante"] = {
33296,
},
["Frenesí de hongos"] = {
33297,
},
["Sanación sublime"] = {
33999,
34010,
},
["Maestro cocinero"] = {
33361,
},
["Alivio acelerado"] = {
33400,
},
["Bala de adamantita"] = {
33479,
},
["Hate Monster (Spar Buddy) (30 sec)"] = {
33486,
},
["Velocidad cegadora"] = {
33489,
},
["Restauración de salud"] = {
33510,
},
["Restauración de maná 2"] = {
33522,
},
["Cañón vil: Odio"] = {
33531,
},
["Cañón vil: Miedo"] = {
33532,
},
["Collar de relámpagos"] = {
452883,
},
["Reflejo de Tormento"] = {
33648,
101288,
127926,
194607,
},
["Ira del Desenredador"] = {
60066,
},
["Soltar el modulador del vacío"] = {
33655,
},
["Halcón zancudo rosa presto"] = {
33660,
},
["Energía Arcana"] = {
33662,
144073,
144108,
},
["Ferocidad"] = {
33667,
144074,
},
["Tenacidad"] = {
33668,
40538,
45049,
},
["Lanzar explosivos"] = {
33670,
},
["Teletransporte a: Shattrath"] = {
46149,
},
["Llave de Nekrogg"] = {
33715,
},
["Elixir de acometida"] = {
33720,
},
["Elixir de poder con hechizos"] = {
33721,
},
["Elixir de maestría"] = {
33726,
},
["Elixir de adepto"] = {
54452,
},
["Champiñón imbuido de energía"] = {
33759,
},
["Dropping Fat Gnome and Little Elf"] = {
33744,
},
["Champiñón imbuido de esencia"] = {
33746,
},
["Frondas de sotoesporas eternas"] = {
33770,
},
["Vaina de sotoespora"] = {
33772,
},
["Quemar"] = {
206680,
302242,
},
["Ábaco de probabilidades agresivas"] = {
33807,
},
["Launching Reaver Buster"] = {
33824,
},
["Dije de la Alianza"] = {
33828,
},
["Aumento de alcance de Ciclón"] = {
33830,
},
["Soltar bomba pesada"] = {
33836,
},
["Usando el mando del tonque de vapor"] = {
45257,
},
["Chamuscar"] = {
345705,
},
["Esencia de vida"] = {
33953,
101290,
127914,
195008,
},
["Enterrar colgante"] = {
33980,
},
["Reventar"] = {
33993,
},
["Golpes precisos"] = {
33994,
48847,
},
["Asalto"] = {
33996,
60606,
60616,
},
["La piedra del arcanista"] = {
34000,
},
["Asalto inferior"] = {
34002,
},
["Poder JcJ"] = {
34003,
},
["Ligereza felina"] = {
34007,
},
["Aguante sublime"] = {
34009,
62256,
},
["Matar"] = {
429378,
436464,
},
["Espejo de alma"] = {
34063,
95007,
},
["Mente dubitativa"] = {
273559,
},
["Coraje implacable"] = {
34106,
},
["Explosión de ascuas"] = {
343538,
},
["Colocar escrito de Belmara"] = {
34140,
},
["Colocar hoja de Dathric"] = {
34141,
},
["Colocar manto de Luminrath"] = {
34142,
},
["Colocar sombrero de Cohlien"] = {
34144,
},
["Protección melancólica"] = {
34199,
},
["Bendiciones infinitas"] = {
34210,
},
["Cargando batería"] = {
34219,
},
["Llamada de El Nexo"] = {
34320,
},
["Equilibrar arma"] = {
34340,
322761,
322763,
},
["Ira de la Naturaleza"] = {
423862,
},
["Succionar gema de sangre"] = {
34367,
},
["Habla con el archimago Vargoth"] = {
34372,
},
["Detonar piedras rúnicas"] = {
34387,
},
["Elekk marrón"] = {
34406,
},
["Gran elekk de élite"] = {
34407,
},
["Armadura de las Sombras"] = {
44631,
},
["Desplazamiento"] = {
38351,
225823,
},
["Maestro táctico"] = {
92188,
},
["Valor"] = {
34511,
40724,
144300,
345743,
},
["Resistencia al miedo 5"] = {
34514,
},
["Resistencia al miedo 8"] = {
34515,
},
["Protección abisal"] = {
34518,
},
["Favor del tiempo"] = {
34519,
},
["Extractor de energía elemental"] = {
34520,
},
["Quemar equipo de elfo de sangre"] = {
34526,
},
["Martillo de puñodraco"] = {
265274,
},
["Faucedraco"] = {
265276,
},
["Trueno"] = {
445822,
},
["Trueno profundo"] = {
265278,
},
["Golpe de amor"] = {
34584,
},
["Veneno de Romulo"] = {
34586,
},
["Granate de sangre delicado"] = {
34590,
},
["Toga de taumaturgo de Karazhan"] = {
34598,
},
["Disfraz de Furia del Sol"] = {
34603,
},
["Contrapeso de adamantita"] = {
34608,
},
["Cuerno implacable de Fuego Infernal"] = {
34622,
},
["Atracador desguazador X6000"] = {
34630,
},
["Activar runa de Kirin'Var"] = {
34646,
},
["Administrar antídoto"] = {
34665,
265510,
269938,
},
["Visión de las Sombras"] = {
170183,
},
["Poder recurrente"] = {
34749,
},
["Distintivo del protector"] = {
34750,
},
["Abalorio de cuerpo a cuerpo Magtheridon"] = {
34774,
},
["Talbuk de guerra oscuro"] = {
34790,
},
["Halcón zancudo rojo"] = {
34795,
},
["Punto de triangulación uno"] = {
34830,
},
["Punto de triangulación dos"] = {
34857,
},
["Invocar falla de distorsión"] = {
34888,
},
["Warp Rifts - Gather Warp Nether"] = {
34893,
},
["Desafiar a Veraku"] = {
34895,
},
["Talbuk de guerra cobalto"] = {
34896,
},
["Talbuk de guerra blanco"] = {
34897,
},
["Talbuk de guerra plateado"] = {
34898,
},
["Talbuk de guerra canela"] = {
34899,
},
["Crear blasón de inquisidor"] = {
34990,
},
["Invocar a Ekkorash"] = {
34992,
},
["Halcón zancudo morado"] = {
35018,
1250370,
},
["Halcón zancudo azul"] = {
35020,
},
["Halcón zancudo negro"] = {
35022,
},
["Halcón zancudo verde presto"] = {
35025,
},
["Halcón zancudo morado presto"] = {
35027,
},
["Zancudo de guerra presto"] = {
35028,
},
["Invocar falla de distorsión de Cresta del Vacío"] = {
35036,
},
["Sortija del defensor eterno"] = {
35077,
},
["Sortija del campeón eterno"] = {
35080,
},
["Sortija del sabio eterno"] = {
35083,
},
["Sortija del restaurador eterno"] = {
35086,
},
["Medición de distorsión"] = {
35113,
},
["Resistencia a Silencio 20%"] = {
35126,
},
["Cerveza Machacasangre aterrabrutos"] = {
35129,
},
["Bum"] = {
400190,
},
["Lanzar bomba de fatalidad de Bum"] = {
35139,
},
["Vermizo de maná"] = {
35156,
},
["Bendición de media luna de plata"] = {
35163,
194645,
},
["Esencia del mártir"] = {
35165,
194637,
},
["Deseo de batalla"] = {
35166,
194632,
194638,
},
["Matademonios"] = {
35175,
},
["Venda"] = {
72925,
372009,
},
["Ola de calor"] = {
1315083,
},
["Conejo marrón"] = {
35239,
},
["Colocar marcador de reconocimiento"] = {
35246,
},
["Quemadura solar"] = {
1249369,
},
["Electrocutor vil"] = {
35282,
},
["Herida sangrante"] = {
58279,
318272,
1227291,
},
["Apertura de prisión de El Etereum"] = {
35349,
},
["Falla temporal"] = {
35353,
},
["Inscripción de amparo"] = {
35355,
},
["Encendedor del Protectorado"] = {
35372,
},
["Inscripción de amparo superior"] = {
35402,
},
["Inscripción de fe"] = {
35403,
},
["Inscripción de fe superior"] = {
35404,
},
["Inscripción de disciplina"] = {
35405,
},
["Inscripción de disciplina superior"] = {
35406,
},
["Inscripción de venganza"] = {
35407,
},
["Semilla de revitalización"] = {
35413,
},
["Inscripción de venganza superior"] = {
35417,
},
["Inscripción del caballero"] = {
35432,
},
["Inscripción del caballero superior"] = {
35433,
},
["Inscripción del oráculo"] = {
35434,
},
["Inscripción del oráculo superior"] = {
35435,
},
["Inscripción del orbe"] = {
35436,
},
["Inscripción del orbe superior"] = {
35437,
},
["Inscripción de la hoja"] = {
35438,
},
["Inscripción de la hoja superior"] = {
35439,
},
["Inscripción de robustez"] = {
35441,
},
["Furia de los ancianos Zarrapucha"] = {
35460,
},
["Tambores de pánico"] = {
35474,
35538,
},
["Tambores de guerra"] = {
35475,
310463,
},
["Tambores de batalla"] = {
35476,
35543,
},
["Tambores de velocidad"] = {
35477,
35544,
},
["Tambores de restauración"] = {
35478,
35539,
},
["Armadura para piernas de pellejo de cobra"] = {
35488,
35549,
},
["Armadura para piernas de pellejo grieta"] = {
35489,
35555,
},
["Armadura para piernas cobra abisal"] = {
35490,
35554,
},
["Armadura para piernas grieta abisal"] = {
35495,
35557,
},
["Chorro de agua"] = {
213385,
},
["Destruir"] = {
1270421,
1289909,
},
["Leotardos de escamas viles encantados"] = {
35525,
},
["Guantes de escamas viles encantados"] = {
35526,
},
["Botas de escamas viles encantadas"] = {
35527,
},
["Botas de flamaescama"] = {
35528,
},
["Leotardos de flamaescama"] = {
35529,
},
["Bolsa de minero reforzada"] = {
35530,
},
["Cinturón de flamaescama"] = {
35531,
},
["Leotardos de uñagrieta encantados"] = {
35532,
},
["Guantes de uñagrieta encantados"] = {
35533,
},
["Botas de uñagrieta encantadas"] = {
35534,
},
["Pantalones antiexplosión"] = {
35535,
},
["Botas antiexplosión"] = {
35536,
},
["Cinturón antiexplosión"] = {
35537,
},
["Caperuza de escamas de cobra"] = {
35558,
},
["Guantes de escamas de cobra"] = {
35559,
},
["Caperuza de escamas de viento"] = {
35560,
},
["Caperuza de vida primigenia"] = {
35561,
},
["Guantes del toque viviente"] = {
35562,
},
["Guantes destripaviento"] = {
35563,
},
["Yelmo de dragontina viviente"] = {
35564,
},
["Botas de escamas abisales terráneas"] = {
35567,
},
["Guantes de golpe de viento"] = {
35568,
},
["Yelmo de draco abisal"] = {
35572,
},
["Guantes de draco abisal"] = {
35573,
},
["Coraza de escamas abisales gruesa"] = {
35574,
},
["Azotar a terroadicto"] = {
35673,
},
["Colocación de perturbador del protectorado"] = {
35683,
},
["Terapia de electrochoque"] = {
35685,
},
["Apertura de la prisión de Tyralius"] = {
35707,
},
["Elekk gris"] = {
35710,
},
["Elekk morado"] = {
35711,
},
["Gran elekk verde"] = {
35712,
},
["Gran elekk azul"] = {
35713,
},
["Gran elekk morado"] = {
35714,
},
["Lanzar antorcha"] = {
35724,
45819,
69228,
72940,
85600,
214114,
254058,
265957,
268665,
273646,
273860,
331621,
430764,
443565,
1227633,
},
["Apertura de Cámara de Estasis de El Etereum"] = {
35725,
41267,
},
["Soltar perturbador de fase"] = {
35734,
},
["Detonar cañón vil"] = {
35738,
},
["Cerrar puerta de Legión Ardiente"] = {
35739,
},
["Piedra de Socrethar"] = {
35745,
},
["Tomar diagnóstico de generador del Ecodomo"] = {
35755,
},
["Marcar a talbuk subyugado"] = {
35771,
},
["Modulador de campo de energía"] = {
35772,
},
["Polilla azul"] = {
35907,
},
["Polilla roja"] = {
35909,
},
["Polilla amarilla"] = {
35910,
},
["Polilla blanca"] = {
35911,
},
["Introducir código final"] = {
35936,
},
["Prole de dracohalcón dorado"] = {
36027,
},
["Prole de dracohalcón roja"] = {
36028,
},
["Prole de dracohalcón plateado"] = {
36029,
},
["Rama de Rina"] = {
36030,
},
["Prole de dracohalcón azul"] = {
36031,
},
["Luciérnaga"] = {
36034,
},
["Cuorevaja"] = {
36041,
},
["Poder del Rey del Sol"] = {
36070,
},
["Llamar a Tótem de espíritus"] = {
36107,
},
["Rompemundos"] = {
36111,
},
["Hoja terraforjada ligera"] = {
36125,
},
["Estoque ventoforjado"] = {
36131,
},
["Mandoble de forja de piedra"] = {
36133,
},
["Hacha Tronaforjado"] = {
36134,
},
["Gran hacha cieloforjada"] = {
36135,
},
["Martillo de guerra lavaforjado"] = {
36136,
},
["Gran martillo terraforjado"] = {
36137,
},
["Sierra"] = {
258946,
},
["Barrita de almeja"] = {
36210,
},
["Golpe de aire"] = {
244161,
},
["Heraldo de la tormenta"] = {
265282,
},
["Polvo de disminución de Rina"] = {
36310,
},
["La presencia del vidente"] = {
36314,
},
["Cinturón de detonación"] = {
36315,
},
["Cinturón del largo camino"] = {
36316,
},
["Botas de detonación"] = {
36317,
},
["Botas del largo camino"] = {
36318,
},
["Lanzar supercohete"] = {
36342,
},
["Cinturón de poder natural"] = {
36349,
},
["Cinturón de sombra profunda"] = {
36351,
},
["Cinturón del águila negra"] = {
36352,
},
["Cinturón de monzón"] = {
36353,
},
["Botas de gracia natural"] = {
36355,
},
["Botas de oscuridad absoluta"] = {
36357,
},
["Botas del halcón carmesí"] = {
36358,
},
["Botas de huracán"] = {
36359,
},
["Falange"] = {
36372,
},
["Invocar bengala de humo"] = {
36374,
},
["Cinturón del guardián"] = {
36389,
},
["Cinturón de batalla rojo"] = {
36390,
},
["Botas del protector"] = {
36391,
},
["Botas de caos rojas"] = {
36392,
},
["Disparos mortales"] = {
36413,
},
["Transportador ultra-desconsolidador"] = {
36460,
},
["Infusión de velocidad"] = {
36479,
},
["Campo de protección mental"] = {
36480,
},
["Barrera Arcana"] = {
36481,
},
["Perturbación de armadura"] = {
36482,
},
["Protección infernal"] = {
36488,
},
["Estandarte del clan Aguja del Filo"] = {
36532,
},
["Sangre de agujero borboteante"] = {
36546,
},
["Apertura del cofre Coliskar"] = {
36548,
},
["Combinación de cristales"] = {
36565,
},
["Ojo invidente"] = {
254568,
},
["Silbato de tubérculos"] = {
36652,
},
["Explosión de muerte"] = {
419278,
419282,
},
["Toga de llama abisal"] = {
36665,
},
["Cinturón de llama abisal"] = {
36667,
},
["Botas de llama abisal"] = {
36668,
},
["Leotardos sangrevida"] = {
36669,
},
["Cinturón de sangrevida"] = {
36670,
},
["Brazales de sangrevida"] = {
36672,
},
["Paño de las Sombras"] = {
36686,
},
["Caballo de guerra ígneo"] = {
36702,
},
["Choque eléctrico"] = {
450902,
},
["Barrera de choque"] = {
337825,
},
["Perturbación Arcana"] = {
49590,
},
["Desafío con la espada de Bethod"] = {
36851,
},
["Transportador del Área 52"] = {
36890,
},
["Canalización de Lashh'an"] = {
36904,
},
["Firma de renuncia"] = {
36923,
},
["Transportador de la Estación de Toshley"] = {
36941,
},
["Draco abisal presto"] = {
37015,
},
["Activar Comunicador de la Legión"] = {
37020,
},
["Destruir infernales del Bastión de la Legión"] = {
37055,
},
["Whisky Halaani"] = {
37058,
},
["Colocar un puñado de cardos de sangre"] = {
37062,
},
["Cadáver de Trachela"] = {
37065,
},
["Ilusión de elfo de sangre"] = {
37096,
160331,
},
["Disfraz de caja"] = {
37097,
},
["Potenciar"] = {
190668,
},
["Acumulador magnético protovoltáico"] = {
37136,
},
["Imbuir cristal"] = {
37172,
},
["Penetración de armadura"] = {
37173,
},
["Daño con hechizos"] = {
37197,
},
["La decapitadora"] = {
37208,
},
["Energizado"] = {
38553,
},
["Control de cristal"] = {
37221,
37320,
37322,
37323,
},
["Oleada de sanación mejorada"] = {
298690,
},
["Pronunciando las palabras de Condenación"] = {
37236,
},
["Volver a ganar maná"] = {
37247,
},
["Interrumpir ritual de invocación"] = {
37285,
},
["Abalorio con forma de druida"] = {
37336,
},
["Convertidor de energía"] = {
37346,
},
["Escáner de frecuencia oscilante"] = {
37390,
},
["Invocar presagista del Cuervo"] = {
37426,
},
["Gemas de maná mejoradas"] = {
37447,
},
["Resucitar"] = {
50662,
},
["Abrir la caja fuerte del doctor"] = {
37452,
},
["Sanación"] = {
1223190,
},
["Espectróculos"] = {
37468,
37495,
39841,
},
["Atracción de almas"] = {
37475,
},
["Martillo de tormenta"] = {
56448,
},
["Disparos mejorados"] = {
37507,
},
["Grito de batalla mejorado"] = {
37536,
},
["Marca de Luz"] = {
1250582,
},
["Descuento de sanación"] = {
37705,
},
["Modulador de fase temporal"] = {
37573,
},
["Resolución heroica"] = {
232043,
},
["Illdari Bane"] = {
37649,
},
["Bonus de reg de maná"] = {
37655,
49622,
},
["Capacitador de relámpagos"] = {
37657,
},
["Elixir de Sombras"] = {
37678,
162358,
},
["Invocar can de guardia vil"] = {
1269298,
},
["Search Poo"] = {
37822,
},
["Esfera de magneto repolarizado"] = {
37830,
},
["Anular destierro de Azaloth"] = {
37834,
},
["Anillo de protección Arcana"] = {
37855,
},
["Capa de evasión Arcana"] = {
37873,
},
["Bendición de fe"] = {
37877,
},
["Brazales de corazón de llamas"] = {
37882,
},
["Guantes de corazón de llamas"] = {
37883,
},
["Jubón de corazón de llamas"] = {
37884,
},
["Paracaídas"] = {
55001,
},
["Derramar sangre"] = {
37898,
},
["Trampa de luz multiespectral"] = {
37899,
},
["Clavar lanza"] = {
37904,
404841,
},
["Libro de Nombres Viles"] = {
37906,
},
["Templar hoja de pesadilla Illidari"] = {
37984,
},
["Desgarrar carne"] = {
221767,
},
["Llamando al jinete del viento Kor'kron"] = {
38119,
},
["Crear disfraz de sobrestante"] = {
38156,
},
["Disfraz de sobrestante"] = {
38157,
},
["Caballeros implacables"] = {
38164,
},
["Veleta giratoria abisal"] = {
38170,
},
["Invocar espíritu"] = {
38173,
272707,
},
["Red de cría negra"] = {
38177,
},
["Calentar molde"] = {
38202,
},
["Abrir rastrillo de hierro pesado"] = {
38214,
},
["Llamando al jinete de grifos Martillo Salvaje"] = {
38249,
},
["Abrir el cofre eclipsiano"] = {
38273,
},
["La canción de la hoja"] = {
38282,
},
["Destino cumplido"] = {
38284,
},
["Bendición de Santos"] = {
38290,
},
["Sanación periódica"] = {
38299,
},
["La oscuridad de la noche"] = {
38307,
},
["Conocimiento olvidado"] = {
38319,
},
["Transformación: cría negra"] = {
38318,
},
["Crítico de reducción de amenaza cuerpo a cuerpo"] = {
38326,
},
["Crítico de reducción de amenaza con hechizos"] = {
38327,
},
["Bendición de vida"] = {
38332,
},
["Brazalete de bendiciones infinitas"] = {
38334,
},
["Colocar incienso ceremonial"] = {
38336,
},
["Encender antorcha del Foso Sangrante"] = {
38345,
},
["Proc de daño con hechizos crítico"] = {
38347,
},
["Fuerza del oleaje"] = {
280402,
},
["Silbato de Bufar"] = {
38362,
},
["Succionar esencia"] = {
40291,
101140,
244330,
},
["Colocando carcasa de despellejador Uñarroca"] = {
38439,
},
["Energizar celada"] = {
38444,
},
["Máscara de gas jurapenas"] = {
38448,
},
["Amasar menudillos"] = {
38453,
},
["Coraza de guardia salvaje"] = {
38473,
},
["Leotardos de guardia salvaje"] = {
38475,
},
["Yelmo de guardia salvaje"] = {
38476,
},
["Coraza de guardia de hielo"] = {
38477,
},
["Leotardos de guardia de hielo"] = {
38478,
},
["Yelmo de guardia de hielo"] = {
38479,
},
["Interrumpir ritual del cónclave oscuro"] = {
38482,
},
["Shaman Healing Surge Crit Chance"] = {
38501,
},
["El ojo helado"] = {
38503,
},
["El resguardo natural"] = {
38504,
},
["Polvos somníferos de Sablecrín"] = {
38510,
},
["Probabilidad de golpe crítico con Destello de Luz aumentada"] = {
38522,
},
["Esencia de draco"] = {
38543,
},
["Engañar a marmota"] = {
38544,
},
["Sigilo mejorado"] = {
38552,
},
["Absorber Ojo de Grillok"] = {
38554,
},
["Pluma de exorcismo"] = {
38606,
},
["Plumas nacientes atroces - crear pluma de exorcismo"] = {
38612,
},
["Orbe de Grishnath - crear pluma de exorcismo"] = {
38613,
},
["Crear muestra de tela lunar primigenia"] = {
38614,
},
["Barril de veneno"] = {
173793,
},
["Sintonizando"] = {
38707,
},
["Vara de purificación"] = {
38736,
},
["Llave de Campamento de Inquina"] = {
38746,
},
["Fuerza de Neltharaku"] = {
38762,
},
["Apertura de la jaula de Velo Skith"] = {
38779,
},
["Tótem Llamada de espíritu"] = {
38780,
},
["Señal para druida"] = {
38782,
},
["Liberar cadenas de Zuluhed"] = {
38790,
},
["Tanque mortero teledirigido de juguete"] = {
38842,
},
["Tótem colector de orbes"] = {
38862,
},
["Costillitas de Mok'Nathal"] = {
38867,
},
["Serpiente crujiente"] = {
38868,
},
["Poción de regeneración vil"] = {
38908,
38962,
},
["Interferencia mental"] = {
38915,
},
["Maná vil"] = {
38929,
},
["Elixir de fuerza vil"] = {
38954,
38960,
},
["Poción de maná vil"] = {
38961,
},
["Desafío de la Horda"] = {
39010,
},
["Ola de las Sombras"] = {
215089,
},
["Abrir arqueta"] = {
39040,
},
["Cristal de sombras profundas"] = {
39094,
},
["Activar señal de ánima abisal"] = {
39105,
},
["Botarang"] = {
40742,
},
["Drop Totem"] = {
39161,
},
["[DND]Rescue Wyvern"] = {
39163,
},
["Cotorrilla"] = {
39181,
},
["Crear reliquia anacoreta"] = {
39183,
},
["Antorcha Sha'tari"] = {
39189,
},
["Cañón vil de la Puerta de la Muerte"] = {
39219,
},
["Llamar a Rexxar"] = {
39223,
},
["Llamar a Sablecrín"] = {
39224,
},
["Varita de Soto Eterno"] = {
39226,
},
["Brújula Agussian"] = {
39228,
},
["Tambor"] = {
39238,
39246,
},
["Invocar dragón no-muerto"] = {
39239,
},
["Invocar a Zeppit"] = {
39242,
},
["Talbuk de montar cobalto"] = {
39315,
},
["Talbuk de montar oscuro"] = {
39316,
},
["Talbuk de montar plateado"] = {
39317,
},
["Talbuk de montar canela"] = {
39318,
},
["Talbuk de montar blanco"] = {
39319,
},
["Abalorios de oración"] = {
39371,
},
["Aura de la Cruzada"] = {
39438,
39440,
},
["Aura de Cólera"] = {
39442,
},
["Aura de venganza"] = {
39444,
},
["Aura de locura"] = {
39446,
},
["Draenita de sombras velada"] = {
39466,
},
["Espesartita de llamas mortal"] = {
39467,
},
["Ojo de noche velado"] = {
39470,
},
["Topacio noble mortal"] = {
39471,
},
["Llamar a Salandria"] = {
39478,
},
["Llamar a Dornaa"] = {
39479,
},
["Baraja de Bendiciones"] = {
39480,
},
["Baraja de Tormentas"] = {
39481,
},
["Baraja de Furias"] = {
39483,
},
["Baraja de Locuras"] = {
39484,
},
["Artimaña Lengua de ceniza"] = {
39527,
},
["Elixir de entereza sublime"] = {
39625,
},
["Elixir terráneo"] = {
39626,
39637,
},
["Elixir de sabiduría draénica"] = {
39627,
},
["Elixir de piel de hierro"] = {
39628,
39639,
},
["Apertura Cámara de Estasis de El Etereum Alfa"] = {
39629,
},
["Apertura de Camára de estasis de las Tumbas de Maná"] = {
39640,
},
["Apertura de la Cámara de Estasis de Shaffar"] = {
39677,
},
["Invocar tonque goblin"] = {
39681,
},
["Invocar tonque gnómico"] = {
39684,
},
["Espinela carmesí llamativa"] = {
39705,
},
["Espinela carmesí delicada"] = {
39706,
},
["Wolpertinger"] = {
39709,
},
["Espinela carmesí luminosa"] = {
39711,
},
["Ojo de león sutil"] = {
39713,
},
["Espinela carmesí ostentosa"] = {
39714,
},
["Zafiro empíreo sólido"] = {
39715,
},
["Zafiro empíreo chispeante"] = {
39716,
},
["Zafiro empíreo tormentoso"] = {
39718,
},
["Ojo de león liso"] = {
39720,
},
["Zafiro empíreo rígido"] = {
39721,
},
["Ojo de león místico"] = {
39724,
},
["Amatista Cantosombrío soberana"] = {
39727,
},
["Amatista Cantosombrío cambiante"] = {
39728,
},
["Amatista Cantosombrío intemporal"] = {
39731,
},
["Piropiedra con inscripciones"] = {
39733,
},
["Piropiedra pujante"] = {
39734,
},
["Amatista Cantosombrío destellante"] = {
39736,
},
["Amatista Cantosombrío velada"] = {
39737,
},
["Piropiedra mortal"] = {
39738,
},
["Esmeralda de espuma marina regia"] = {
39739,
},
["Esmeralda de espuma marina radiante"] = {
39740,
},
["Amatista Cantosombrío purificada"] = {
39741,
},
["Esmeralda de espuma marina dentada"] = {
39742,
},
["Aumentar vista"] = {
39750,
},
["Llamar a gavilán Cenarion"] = {
39793,
},
["Raya abisal de montar verde"] = {
39798,
},
["Raya abisal de montar roja"] = {
39800,
},
["Raya abisal de montar morada"] = {
39801,
},
["Raya abisal de montar plateada"] = {
39802,
},
["Raya abisal de montar azul"] = {
39803,
},
["Red para gavilanes"] = {
39810,
},
["Carga explosiva de la Guardia del cielo"] = {
39844,
},
["Cableado de fusibles"] = {
39895,
},
["Hogar dulce hogar"] = {
39937,
},
["Lanzar espinazo"] = {
39948,
69466,
},
["Diamante de tormenta de tierra incansable"] = {
39961,
},
["Diamante de fuego celeste del trueno"] = {
39963,
},
["Granada de Escarcha"] = {
39965,
},
["Barril de cerveza ogra de Filospada"] = {
39980,
},
["Botas de almas encadenadas"] = {
39997,
},
["Grebas de almas encadenadas"] = {
40001,
},
["Guardarrenes de almas encadenadas"] = {
40002,
},
["Mocasines de alma redimida"] = {
40003,
},
["Guardamuñecas de alma redimida"] = {
40004,
},
["Musleras de alma redimida"] = {
40005,
},
["Cincho de alma redimida"] = {
40006,
},
["Zapatillas de guarda de almas"] = {
40020,
},
["Brazales de guarda de almas"] = {
40021,
},
["Leotardos de guarda de almas"] = {
40023,
},
["Faja de guarda de almas"] = {
40024,
},
["Zuecos de acero de sombras"] = {
40033,
},
["Brazales de acero de sombras"] = {
40034,
},
["Grebas de acero de sombras"] = {
40035,
},
["Faja de acero de sombras"] = {
40036,
},
["Introspección"] = {
307531,
},
["Fin de la Noche"] = {
40060,
},
["Invocar a Dios Cuervo"] = {
40098,
},
["Puñetazo de arrabio"] = {
163762,
},
["Lanzar bomba"] = {
40160,
71024,
89892,
},
["Invocar fetiche"] = {
40164,
},
["Cenizas de Al'ar"] = {
40192,
},
["Poseer demonio"] = {
40309,
},
["Suertudo"] = {
40319,
40405,
59125,
},
["Cantata de Vim'gol"] = {
40328,
},
["Resistencia a Aturdir aumentada +10%"] = {
40386,
},
["Descuento de cuervo"] = {
40389,
},
["Brasas de Azzinoth"] = {
40393,
244193,
},
["Meditación profunda"] = {
40402,
},
["Escudo tanque de Illidan"] = {
40407,
},
["Priest Tier 6 Trinket"] = {
40438,
},
["Druid Tier 6 Trinket"] = {
40442,
},
["Bendición de Cenarius"] = {
420830,
},
["Vigor de protector"] = {
40464,
244189,
},
["Warrior Tier 6 Trinket"] = {
40458,
},
["Rogue Tier 6 Trinket"] = {
40460,
},
["Shaman Tier 6 Trinket"] = {
40463,
},
["Añojo envenenado"] = {
40468,
},
["Paladin Tier 6 Trinket"] = {
40470,
},
["Abalorio cuerpo a cuerpo del Templo Oscuro"] = {
40475,
},
["Warlock Tier 6 Trinket"] = {
40478,
},
["Mage Tier 6 Trinket"] = {
40482,
},
["Hunter Tier 6 Trinket"] = {
40485,
},
["Diablillo en botella"] = {
40527,
},
["Picnic"] = {
40530,
},
["Crear foco de cristal cargado"] = {
40548,
},
["Plátanos"] = {
40549,
},
["Frasco inestable del bandido"] = {
40567,
},
["Frasco inestable del anciano"] = {
40568,
},
["Frasco inestable de la bestia"] = {
40572,
},
["Frasco inestable del médico"] = {
40573,
},
["Frasco inestable del soldado"] = {
40575,
},
["Frasco inestable del hechicero"] = {
40576,
},
["Willy"] = {
40613,
},
["Egbert"] = {
40614,
},
["Presteza"] = {
191644,
},
["Cacahuete"] = {
40634,
},
["Haz Arcano"] = {
225826,
},
["Reflejos realzados"] = {
40729,
},
["Infusión de cristal de ápices"] = {
40744,
40747,
40748,
40749,
40752,
40753,
40754,
40755,
40756,
40757,
},
["Coser escamas"] = {
40764,
40765,
40766,
40767,
},
["Aliado Ala Abisal"] = {
40811,
40815,
},
["Invocar Portal desterrador"] = {
40817,
},
["Lazo"] = {
40856,
173686,
174070,
1218551,
},
["Veneno destructivo"] = {
167569,
},
["Llamar a gavilán de Arthorn"] = {
40889,
},
["Golpe rápido"] = {
429373,
436463,
454883,
470696,
},
["Varita de Escarcha de Malister"] = {
40969,
},
["Bonus de sanación"] = {
40971,
},
["Petardos de Feknut"] = {
40978,
},
["Cuesqui"] = {
40990,
},
["Zumo de teropiña enriquecido"] = {
41031,
},
["Devolver"] = {
201826,
221474,
228539,
240138,
241501,
241504,
241515,
241516,
241517,
},
["Brazales de acero presto"] = {
41132,
},
["Sobrehombros de acero presto"] = {
41133,
},
["Brazales de albacero"] = {
41134,
},
["Sobrehombros de albacero"] = {
41135,
},
["Brazales de Vida renovada"] = {
41156,
},
["Hombreras de vida renovada"] = {
41157,
},
["Brazales Golpepresto"] = {
41158,
},
["Sobrehombros Golpepresto"] = {
41160,
},
["Ataduras de reflejos de relámpago"] = {
41161,
},
["Sobrehombros de reflejos de relámpago"] = {
41162,
},
["Ataduras Tierra Viva"] = {
41163,
},
["Sobrehombros Tierra Viva"] = {
41164,
},
["Disfraz arakkoa desgastado"] = {
41181,
},
["Brazales de pensamiento ágil"] = {
41205,
},
["Manto de pensamiento ágil"] = {
41206,
},
["Brazaletes Sanapresto"] = {
41207,
},
["Manto Sanapresto"] = {
41208,
},
["Colonia tosca"] = {
41233,
},
["Teletransporte a: Templo Oscuro"] = {
41234,
1248491,
},
["Foco de cristal cargado"] = {
41237,
},
["Lord Cuervo"] = {
41252,
},
["Propósito de Aviana"] = {
41260,
},
["Voluntad de Aviana"] = {
41262,
},
["Cañón de almas"] = {
41291,
},
["Figurilla tiempo perdido"] = {
41301,
},
["Brebaje azul"] = {
41304,
},
["Brebaje rojo"] = {
41306,
},
["Liberar a Lucille"] = {
41423,
},
["Caldera de Protección contra lo Arcano sublime"] = {
41443,
},
["Caldera de Protección contra el Fuego sublime"] = {
41494,
},
["Caldera de Protección contra la Escarcha sublime"] = {
41495,
},
["Caldera de Protección contra la Naturaleza sublime"] = {
41497,
},
["Caldera de Protección contra las Sombras sublime"] = {
41498,
},
["Draco Ala Abisal ónice"] = {
41513,
},
["Draco Ala Abisal azur"] = {
41514,
},
["Draco Ala Abisal cobalto"] = {
41515,
},
["Draco Ala Abisal morado"] = {
41516,
},
["Draco Ala Abisal veridiana"] = {
41517,
},
["Draco Ala Abisal violeta"] = {
41518,
},
["Marca de Vashj"] = {
320291,
},
["Poder supremo de Shattrath"] = {
41611,
},
["Restauración poderosa de Shattrath"] = {
41610,
},
["Asalto despiadado de Shattrath"] = {
41608,
},
["Fortificación de Shattrath"] = {
41609,
},
["Red de wolpertinger"] = {
41621,
},
["Temple"] = {
410530,
},
["Usar jarra de la Fiesta de la Cerveza llena"] = {
41921,
41943,
41944,
41945,
41946,
},
["Rayo de dispersión de elekk"] = {
41985,
},
["Puños de furia"] = {
99439,
},
["Furia de las olas batientes"] = {
42083,
},
["Jinete decapitado - Fire Extinguish (with missile)"] = {
42114,
},
["Jinete decapitado - Create Fire Node"] = {
42118,
},
["Jinete decapitado - Start Fire"] = {
42132,
},
["Gafas de cerveza"] = {
42156,
43944,
},
["Polvo reflectante"] = {
42169,
},
["Resistencia a Silencio 10%"] = {
42184,
},
["Protección"] = {
53763,
74207,
74234,
},
["Almuerzo de Kyle"] = {
42222,
},
["Equipo de buceo reparado"] = {
42275,
},
["Rescatar restos de naufragio"] = {
42287,
},
["Abalorio JcJ"] = {
42292,
},
["Combinar notas de Tótem Siniestro"] = {
42301,
},
["Abrir jaula Pezuñanegra"] = {
42323,
},
["Capturar raptor"] = {
42325,
},
["Cubo de agua"] = {
42336,
},
["Carnada de raptor"] = {
42338,
},
["Lanzar cubo"] = {
42340,
257171,
},
["Lanzar cráneo"] = {
276057,
},
["Quemar Puesto Cuernoatroz"] = {
42356,
},
["Traje de múrloc"] = {
42365,
190824,
},
["Cráneo de vudú"] = {
42383,
},
["Poner corona"] = {
42390,
},
["Lanzar alcohol"] = {
42391,
},
["Bombas de racimo de Petrov"] = {
42406,
},
["Tótem de Brogg"] = {
42411,
},
["Redimir cadáver"] = {
42418,
},
["Plantar estandarte Quebrantarrocas"] = {
42425,
},
["¡Beber!"] = {
42436,
},
["Plantar tótem capturado"] = {
42452,
},
["Sofocar llamas"] = {
272332,
},
["Cargarse moco estando energizado"] = {
42489,
},
["Luz de antorcha ruinabruja"] = {
42521,
},
["Tiene la jarra de Fiesta de la Cerveza"] = {
42533,
},
["Capa de oscuridad"] = {
42546,
},
["Corazón de Don Julio"] = {
42558,
},
["Antorcha de llama eterna"] = {
42564,
},
["Rosa de Kailee"] = {
42588,
},
["Sol carmesí"] = {
42589,
},
["Estrella fugaz"] = {
42590,
},
["Piedra tajadera"] = {
42591,
},
["Sangre de ámbar"] = {
42592,
},
["Faceta de eternidad"] = {
42593,
},
["Calabacino siniestro"] = {
42609,
},
["Pasta de pescado de Pagle"] = {
42644,
},
["Sobrehombros de acerira"] = {
42662,
},
["Cadena de adamantita"] = {
42687,
42688,
},
["Dinamita para tontos de Aro de Acero"] = {
42703,
},
["Machaque oscuro"] = {
220115,
},
["Coselete de merodeador de las Sombras"] = {
42731,
},
["Tetera de potaje goblin"] = {
42753,
},
["Potaje goblin"] = {
42760,
},
["Silla para pescar"] = {
42766,
},
["Liberar can de peste"] = {
42769,
},
["Crear golosinas de calabaza (apilable)"] = {
42775,
},
["Tigre espectral"] = {
42776,
},
["Tigre espectral presto"] = {
42777,
},
["Eco de Ymiron"] = {
42786,
43466,
},
["Alimentar a can de peste"] = {
42788,
},
["Quemar cuerpo"] = {
42793,
},
["La marca de los Illidari"] = {
42801,
},
["Cuerno de clamavermis"] = {
42817,
},
["Apertura de jaula de Gjalerbron"] = {
42822,
},
["Apertura de Gjalerbron grande"] = {
42836,
},
["Dulce de Halloween"] = {
44436,
},
["¡Arre!"] = {
42924,
},
["Verdugo"] = {
42974,
},
["Apertura de jaula de los Desuelladragones"] = {
42981,
},
["Desmembrar cadáver"] = {
43036,
},
["Insignia de mando de la Guardia Oeste"] = {
43042,
},
["Catalejo"] = {
43051,
401432,
},
["Marcar cañón"] = {
43076,
},
["Pergamino de ascensión vrykul"] = {
43089,
},
["Emblema de Pezuña Invernal"] = {
43102,
},
["Invocar espíritu de lobo"] = {
69390,
},
["Vial de peste"] = {
43115,
},
["Bote de peste de Tillinghast"] = {
43157,
},
["Infusión de alma"] = {
345806,
345807,
},
["Carne apestada de Tillinghast"] = {
43172,
},
["Plantar estandarte de los Renegados"] = {
43178,
},
["Probar cuerno"] = {
43189,
},
["Dejar carne de carnero"] = {
43209,
},
["Escopeta de balines"] = {
43210,
},
["Combinar carne de carnero"] = {
43214,
},
["Invocar can de peste rastreador"] = {
43232,
},
["Quemar estructura"] = {
43233,
},
["Usar la Sierrahuesos de Grick"] = {
43286,
},
["Lanzar botella"] = {
51661,
382038,
},
["Buscar pescado"] = {
43308,
},
["Insulto vrykul"] = {
43315,
},
["Disparar peste"] = {
43333,
},
["Colgante de Lurielle"] = {
49624,
},
["Núcleo de hielo encantado"] = {
43354,
},
["Disfraz de huargo"] = {
43369,
},
["Llenar frasco"] = {
43373,
43973,
},
["Mezclar sangre"] = {
43972,
},
["Mezcla de sangre vrykul"] = {
43375,
},
["Spray de peste"] = {
43381,
},
["Mezcla especial de Peppy"] = {
43386,
},
["Montar abominación"] = {
43392,
},
["Bombas de precisión de Martillo de Mena"] = {
43403,
},
["Lanzar lanza"] = {
137660,
},
["Crear el libro de las Runas"] = {
43490,
},
["Talasita firme"] = {
43493,
},
["Crear runaoscura"] = {
43521,
},
["Lanzar hielo"] = {
56099,
},
["Tizona de cobre pesada"] = {
43549,
},
["Runa de mando"] = {
49859,
},
["Vacío"] = {
1244254,
1245052,
1253220,
},
["Desactivar runas"] = {
43666,
},
["Oso de guerra Amani"] = {
43688,
},
["Comparar runas"] = {
43692,
},
["Dientecitos"] = {
43697,
},
["Malaliento"] = {
43698,
},
["Cebo de sombrero de pesca"] = {
43699,
128587,
},
["Sopa de pez calavera"] = {
43707,
},
["Remedio diabólico"] = {
43710,
},
["Locura de mojo"] = {
43712,
},
["Piel endurecida"] = {
43713,
71586,
},
["Llamada del rabioso"] = {
43716,
},
["Estofado de kaliri"] = {
43718,
},
["Sorpresa diabólica a la parrilla"] = {
43723,
},
["Sopa espiritual"] = {
43724,
},
["Electrificado"] = {
43730,
},
["Eliminar maldición Amani"] = {
43732,
},
["Costillas de truenos"] = {
43758,
},
["Sangraleta a la parrilla"] = {
43761,
},
["Talbuk con guindillas"] = {
43765,
},
["Chuchería para mascotas"] = {
43771,
142205,
},
["Tapitas de Kibler"] = {
43772,
},
["Pastel de chocolate delicioso"] = {
43779,
},
["Cuñete de la Fiesta de la Cerveza"] = {
43808,
},
["Talismán del flebotomista"] = {
43816,
},
["Talismán de mojo poderoso"] = {
43818,
},
["Talismán del médico brujo"] = {
43820,
},
["Talismán del defensor enfurecido"] = {
43822,
},
["Agonía de Escarcha"] = {
43827,
},
["Aumentar salud"] = {
218194,
},
["Martillo de poderío recto"] = {
43846,
},
["Carcajada del Jinete decapitado"] = {
43873,
},
["Mando de cristal apestador"] = {
50133,
},
["Carnero de la Fiesta de la Cerveza"] = {
43899,
},
["Carnero de la Fiesta de la Cerveza presto"] = {
43900,
},
["Hipogrifo de guerra Cenarion"] = {
43927,
},
["Bocado fresco de rascacio"] = {
43955,
},
["Talismán con plumas"] = {
43969,
},
["Muerte por gnomo de vudú"] = {
43995,
98275,
},
["Usar cañón de arpón vrykul"] = {
44002,
},
["Propulsores"] = {
316042,
},
["Cazaestrellas"] = {
44010,
},
["Disfraz de pirata"] = {
44018,
},
["Tiene la pelota"] = {
44021,
},
["Entereza tremenda"] = {
44055,
55915,
67596,
84960,
92223,
99714,
99737,
102438,
105144,
126697,
137211,
144129,
},
["Relay Race - Has Portable Keg"] = {
44066,
},
["Bebida de la Fiesta de la Cerveza"] = {
44107,
44109,
44110,
44111,
44112,
44113,
44114,
44115,
44116,
65363,
69560,
69561,
},
["Colocación de estandarte de la Alianza"] = {
44117,
},
["Esencia cósmica inferior"] = {
44122,
},
["Esencia cósmica superior"] = {
44123,
},
["Lanzar cohete"] = {
46567,
273417,
},
["Máquina voladora turboalimentada"] = {
44151,
},
["Máquina voladora"] = {
44153,
},
["Refrigerio"] = {
44166,
57070,
57085,
57096,
57098,
57101,
57106,
57110,
57138,
57285,
57287,
57289,
57324,
57326,
57328,
57331,
57333,
57335,
57341,
57343,
57344,
57354,
57355,
57357,
57359,
57362,
57364,
57366,
57370,
57372,
58067,
59227,
64354,
95197,
104263,
104266,
104284,
104285,
104286,
104287,
104288,
104289,
104290,
104291,
104292,
104293,
104294,
104295,
104296,
124239,
124240,
124241,
124242,
124243,
124245,
124246,
124247,
124248,
124249,
125073,
125074,
125107,
125109,
125114,
125116,
128701,
130359,
130360,
130361,
130362,
130363,
130364,
130365,
130366,
130367,
130368,
130369,
130370,
130371,
130372,
131829,
142273,
142281,
142287,
145266,
145267,
145300,
145301,
145302,
145303,
148720,
148744,
148745,
148747,
148749,
160506,
160723,
160725,
160727,
160777,
160794,
160830,
160840,
160846,
160865,
160867,
160869,
160872,
160877,
160879,
160880,
160881,
160884,
160887,
160890,
160894,
160896,
160898,
160901,
160903,
167152,
174303,
174304,
174305,
174306,
174307,
174665,
177934,
180751,
180752,
180753,
180754,
180755,
180756,
188536,
188841,
193397,
201213,
201329,
201331,
201333,
201335,
201349,
225607,
225608,
225609,
225610,
225611,
225613,
225614,
225615,
225616,
225617,
230058,
232419,
232493,
232494,
257409,
257411,
257414,
257417,
257419,
257421,
257423,
257425,
272818,
286124,
288073,
288076,
294361,
296453,
297042,
297043,
297044,
297045,
297050,
308431,
308435,
308475,
308489,
308505,
308507,
308510,
308515,
308521,
308526,
382218,
382221,
382222,
382223,
382224,
382225,
382226,
382227,
382228,
382229,
382237,
382239,
382240,
382241,
382242,
382243,
382250,
382252,
382312,
398453,
403012,
428639,
428654,
428657,
454087,
454149,
454495,
455318,
455368,
456405,
456409,
456968,
457136,
457282,
457286,
457287,
457288,
457289,
457290,
457291,
457292,
457293,
457294,
457295,
457296,
457297,
457298,
457299,
457300,
1219187,
1227060,
1232246,
1232249,
1232250,
1232251,
1232252,
1232253,
1232256,
1232257,
1232481,
1232483,
1232484,
1232485,
1232486,
1232487,
1232488,
1232489,
1232901,
1232902,
1232903,
1232905,
1232906,
1232907,
1232908,
1232909,
1232910,
1232913,
1232914,
1232915,
1232916,
1232917,
1232919,
1232925,
1232926,
1232927,
1232928,
1269305,
},
["¡Toma calabaza!"] = {
44212,
},
["Has Large Jack-o'-Lantern LOOT"] = {
44245,
},
["Tubo de respiración"] = {
50002,
},
["Buoy"] = {
208890,
},
["Alarido psíquico mejorado"] = {
44297,
},
["Golpe de cruzado mejorado"] = {
44300,
},
["Reduced Blink GCD"] = {
44301,
},
["Draco abisal despiadado"] = {
44744,
},
["Caza de halcón"] = {
44323,
44407,
50019,
},
["Paquidermo rosa tamaño pinta"] = {
44369,
},
["Robot de reparación de campo 110G"] = {
44389,
44391,
},
["Hurgar"] = {
304621,
},
["Sopa de colmipala"] = {
44438,
},
["Peces de arrecife ricos"] = {
44454,
},
["Poción de recuperación de buceador"] = {
44467,
},
["Salud poderosa"] = {
44492,
},
["Recolector"] = {
44506,
},
["Versatilidad excepcional"] = {
44510,
74231,
74237,
},
["Asalto superior"] = {
44513,
44575,
60763,
},
["Rompehielo"] = {
44524,
},
["Entereza superior"] = {
44528,
},
["Alcohol Hierro Negro"] = {
44540,
},
["Intelecto excepcional"] = {
44555,
},
["Resguardo de vida"] = {
44576,
},
["Poder menor"] = {
44582,
},
["Vitalidad superior"] = {
44584,
},
["Armadura excepcional"] = {
44588,
},
["Esquivar excelente"] = {
44591,
74229,
},
["Poder con hechizos excepcional"] = {
44592,
44629,
},
["Finiquiplaga"] = {
44595,
},
["Reventar superior"] = {
44612,
},
["Caminante del hielo"] = {
60623,
},
["Matagigantes"] = {
44621,
},
["Superestadísticas"] = {
44623,
},
["Armero"] = {
44625,
},
["Salvajismo superior"] = {
44630,
},
["Agilidad excepcional"] = {
44633,
},
["Poder con hechizos superior"] = {
44635,
62948,
},
["Reno volador"] = {
44655,
},
["Coloca estandarte de Kael"] = {
44740,
},
["Copos de nieve"] = {
44755,
},
["Refuerzos de guantes"] = {
44769,
},
["Diamante de fuego celeste caótico"] = {
44794,
},
["Lanzar pelota"] = {
465265,
},
["Comiendo"] = {
455289,
},
["Dispositivo de fase de Bash'ir"] = {
44856,
},
["Centella viva"] = {
44879,
},
["Embelesar devastador"] = {
44881,
},
["Succión vil"] = {
44937,
},
["Dejar bandera pirata"] = {
44942,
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
["Quest - Sunwell Daily - Crystal Ward Credit"] = {
44969,
},
["Transformar avizor"] = {
44997,
},
["Bebida de vacaciones"] = {
45019,
45020,
},
["Sidra de manzana caliente"] = {
45022,
},
["Empalar emisario"] = {
45030,
},
["Teletransportador de la Legión"] = {
45038,
},
["Círculo de poder"] = {
45042,
},
["Poción de alquimista loco"] = {
45051,
45061,
},
["Desdén"] = {
45354,
},
["Aumentar dolor"] = {
45054,
},
["Maniobras evasivas"] = {
45057,
},
["Vasija de los naaru"] = {
45059,
45064,
},
["Cargas Arcanas"] = {
45072,
},
["Esporiélago diminuto"] = {
45082,
},
["Picnic romántico"] = {
45094,
},
["Orbe de control múrloc"] = {
45109,
},
["Quest - Sunwell Daily - Ship Bombing Run Bomb"] = {
45115,
},
["Bolsa de muchos pellejos"] = {
45117,
},
["Gallina cohete"] = {
45125,
},
["Cometa de dragón"] = {
45127,
},
["Lanzar zepelín de papel"] = {
45129,
65357,
},
["Crear avión de papel, zepelín"] = {
45131,
},
["Lanzar girocóptero de papel"] = {
45133,
},
["Crear avión de papel, girocóptero"] = {
45135,
},
["Crear avión de papel"] = {
45136,
},
["Limpiar armamento de Ata'mal"] = {
45149,
},
["Lanzar fuegos artificiales"] = {
45153,
336211,
},
["Cerdo de oro"] = {
45174,
},
["Cerdo de plata"] = {
45175,
},
["Campo de muestra de línea Ley"] = {
45191,
},
["Caracola del Rey vacía"] = {
45274,
},
["Traje de muda del rey Mrgl-Mrgl"] = {
45278,
},
["Devolver artefacto vrykul"] = {
45323,
},
["Tocado por las llamas"] = {
184924,
},
["Item - T7 Melee Trinket Base"] = {
45355,
},
["Baya de sangre"] = {
45373,
},
["Respirar fuego del Festival"] = {
45385,
},
["Revestimiento de armas bendito"] = {
45395,
},
["Revestimiento de armas recto"] = {
45397,
},
["Calcular lecturas sísmicas"] = {
45414,
},
["Pies de llamas"] = {
45416,
},
["Ducha de flores de verano"] = {
45417,
},
["Danza del Fuego"] = {
45418,
},
["Blandón de llamas bailarinas"] = {
45426,
},
["Apertura de Prisión Arcana"] = {
45441,
},
["Antorcha de Puñofuria"] = {
45474,
},
["Cólera de luz"] = {
208011,
214858,
},
["Collar de taumaturgo exaltado con La Fuente del Sol"] = {
45481,
},
["Collar cuerpo a cuerpo de exaltado con La Fuente del Sol"] = {
45482,
},
["Collar de tanque exaltado con Fuente del Sol"] = {
45483,
},
["Collar de sanador exaltado con La Fuente del Sol"] = {
45484,
},
["Colocación de carga de profundidad de seforio"] = {
45503,
},
["Liberar espíritu de Kashala"] = {
45504,
},
["Completar ritual del ancestro"] = {
45536,
},
["Venda de tejido de Escarcha gruesa"] = {
45546,
},
["Estofado de orca suculento"] = {
45547,
},
["Gran festín"] = {
57301,
},
["Comida de megamamut"] = {
45555,
},
["Filete de colmipala tierno"] = {
45556,
},
["Hamburguesa de gusano especiada"] = {
45557,
},
["Huargo muy quemado"] = {
45558,
},
["Perritos de rinoceronte poderosos"] = {
45559,
},
["Pez escorpión del norte pochado"] = {
45567,
},
["Salmón petardo"] = {
45568,
},
["Filete de manta imperial"] = {
45570,
},
["Medusa azul picante"] = {
45571,
},
["Lanzar granada gnómica"] = {
45583,
},
["Primordial de Imperean"] = {
45594,
},
["Fetiche de Kajanishu"] = {
45606,
},
["Cadenas Arcanas"] = {
45611,
},
["Sudario de la Plaga"] = {
45614,
},
["Aguja neural"] = {
45634,
},
["Dejar tótem de la sabia Aeire"] = {
45653,
},
["Llamada de la niebla"] = {
145430,
},
["Rayo reductor prototípico ultraavanzado de Ingeniosa"] = {
51912,
},
["Usar antorcha colmillarr"] = {
45692,
},
["Cerveza del capitán Rumsey"] = {
45694,
45695,
},
["Sedal de veraplata"] = {
45697,
},
["Llamada del viejo marinero"] = {
45703,
},
["Lanzar flor de tierra"] = {
45729,
},
["Anzuelo afilado"] = {
45731,
},
["Plantar estandarte Grito de Guerra"] = {
45742,
},
["Disfraz de orco Grito de Guerra"] = {
45759,
178305,
},
["Fragmentar cristal de vacío"] = {
45765,
},
["Lanzar detonador de escudo de Berilo"] = {
45780,
},
["Apertura de jaula de la Plaga"] = {
45807,
},
["Semillas de purificación de Altamesa"] = {
45834,
},
["Polvo de inhibición de Bixie"] = {
45835,
},
["Inspeccionar sumideros"] = {
45853,
},
["Agostizo abrasador"] = {
45890,
},
["Golpe sangriento"] = {
240936,
},
["Abrir adorno de Borbogluglú"] = {
45932,
},
["Abrir adorno de Gorgogluglú"] = {
45933,
},
["Invocar a Alluvius"] = {
45942,
},
["Señal para la Alianza"] = {
45958,
},
["Inyección de transmateria remaldeciente"] = {
45980,
},
["Recoger petróleo"] = {
45990,
},
["Ruina de sanguiespora"] = {
45995,
46010,
},
["Oscuridad"] = {
184902,
361628,
397309,
397310,
397311,
},
["Invocar Vibro-Motor"] = {
46017,
},
["El destornillador ultrasónico"] = {
46023,
},
["Visión virtuosa"] = {
46078,
},
["Colocar pellejos falsos"] = {
46085,
},
["Gafas de sol curamaravilla XT68"] = {
46106,
},
["Gafas de la Justiciera 3000"] = {
46107,
},
["Lente de supersanación 9000"] = {
46108,
},
["Gafas de la luna de hiperamplificación"] = {
46109,
},
["Gafas armonizadas con lo primigenio"] = {
46110,
},
["Hologafas de aniquilador"] = {
46111,
},
["Gafas con grabados de relámpagos"] = {
46112,
},
["Gafas de golpe seguro v3.0"] = {
46113,
},
["Gafas de proyección de caos"] = {
46114,
},
["Gafas de korio duro"] = {
46115,
},
["Gafas de arremetida mortal cuádruple X44"] = {
46116,
},
["Lazada de poder forjado"] = {
46122,
},
["Anillo de caudal de vida"] = {
46123,
},
["Sortija de korio duro"] = {
46124,
},
["Colgante de fuego solar"] = {
46125,
},
["Amuleto de caudal de vida"] = {
46126,
},
["Gargantilla de korio duro"] = {
46127,
},
["Manijas de fuego solar"] = {
46128,
},
["Manos de Luz eterna"] = {
46129,
},
["Toga de fuego solar"] = {
46130,
},
["Toga de Luz eterna"] = {
46131,
},
["Guanteletes de cuero del sol"] = {
46132,
},
["Guantes del Fénix de flechero"] = {
46133,
},
["Guantes de anochecer inmortal"] = {
46134,
},
["Guantes de escamas caladas de sol"] = {
46135,
},
["Coselete de cuero del sol"] = {
46136,
},
["Abrazo del Fénix"] = {
46137,
},
["Caparazón de sol y sombra"] = {
46138,
},
["Coselete de escamas caladas de sol"] = {
46139,
},
["Guanteletes bendecidos por el sol"] = {
46140,
},
["Puños de batalla de korio duro"] = {
46141,
},
["Coraza bendecida por el sol"] = {
46142,
},
["Placa de batalla de korio duro"] = {
46144,
},
["Galleta de mascota"] = {
46168,
},
["Hundir los restos de la máquina voladora"] = {
46171,
},
["Cohete abisal X-51"] = {
46197,
},
["Cohete abisal X-51 X-TREMO"] = {
46199,
},
["Machacar trampa de mamut"] = {
46201,
},
["Máquina de clima goblin"] = {
46203,
},
["Gafas multifase"] = {
46273,
},
["Tomar lectura multifase"] = {
46281,
},
["Disfraz de cangrejo"] = {
46337,
},
["Invocar a Jenny"] = {
46338,
},
["Fundir korio endurecido"] = {
46353,
},
["Red reforzada"] = {
46361,
},
["Sonar cuerno Cenarion"] = {
46368,
},
["Plantar tótem alma de viento"] = {
46379,
},
["Curar piel de caribú"] = {
46387,
},
["Piedra del alba rápida"] = {
46403,
},
["Talasita fuerte"] = {
46405,
},
["Poder de la tormenta"] = {
46432,
},
["Gruñi"] = {
46425,
},
["Chuck"] = {
46426,
},
["El cazador de almas de la Abuela"] = {
46485,
},
["Activar refabricación interdimensional"] = {
46547,
},
["Quemar grano"] = {
46574,
},
["Escarcha letal"] = {
46578,
},
["Resucitar muerto"] = {
372826,
},
["Ninja Grenade [PH]"] = {
46590,
},
["Diamante de tormenta de tierra eterno"] = {
46597,
},
["Prole de fénix"] = {
46599,
},
["Diamante de fuego celeste de ascuas"] = {
46601,
},
["Arpón para dracos"] = {
46607,
},
["Halcón zancudo blanco presto"] = {
46628,
},
["Guadaña de Escarcha"] = {
46643,
},
["Bola de nieve enorme"] = {
46661,
},
["Kebab de oso carbonizado"] = {
46684,
},
["Hamburguesa de oso jugosa"] = {
46688,
},
["Botas cohete Xtremo ligeras"] = {
46697,
},
["No necesita munición"] = {
46699,
},
["Abrir prisión arcana"] = {
46760,
},
["Fuego líquido de Elune"] = {
46770,
},
["Figurilla: tortuga empírea"] = {
46775,
},
["Figurilla: jabalí de korio"] = {
46776,
},
["Figurilla: serpiente carmesí"] = {
46777,
},
["Figurilla: pantera Cantosombrío"] = {
46778,
},
["Figurilla: albatros de espuma marina"] = {
46779,
},
["Tortuga empírea"] = {
46780,
},
["Jabalí de korio"] = {
46782,
},
["Serpiente carmesí"] = {
46783,
},
["Pantera Cantosombrío"] = {
46784,
},
["Albatros de espuma marina"] = {
46785,
},
["Activar foco de poder Arcano"] = {
46793,
},
["Quest - Borean Tundra - Set Explosives Cart"] = {
46797,
},
["Talasita regia"] = {
46803,
},
["Cólera de Elune"] = {
202911,
202916,
},
["Muerte pura de Shattrath"] = {
46837,
},
["Luz cegadora de Shattrath"] = {
46839,
},
["Bengala de Raelorasz"] = {
46849,
},
["Cohete pirotécnico rojo"] = {
47004,
},
["Reconstruir diario"] = {
47039,
},
["Montar jaula"] = {
47042,
},
["Piedra de alquimista de guardián"] = {
47046,
},
["Piedra de alquimista de hechicero"] = {
47048,
},
["Piedra de alquimista de redentor"] = {
47049,
},
["Piedra de alquimista de asesino"] = {
47050,
},
["Esmeralda de espuma marina fuerte"] = {
47053,
},
["Esmeralda de espuma marina firme"] = {
47054,
},
["Piropiedra temeraria"] = {
47055,
},
["Ojo de león rápido"] = {
47056,
},
["Piedra angular rúnica"] = {
47058,
},
["Teletransportador de la Aguja de Flujo"] = {
47097,
},
["Invocar imagen de Drakuru"] = {
47110,
},
["Baliza totémica"] = {
47129,
},
["Desplegar sismógrafo"] = {
47130,
},
["Cebo de Tu'u'gwar"] = {
47159,
},
["Convertir recolector de cosecha"] = {
47166,
},
["Empalar Leviroth"] = {
47170,
},
["Arrasar con fuego"] = {
47207,
},
["Infusión rúnica"] = {
47215,
48846,
},
["Ira espumosa"] = {
47217,
},
["Paracaídas de prácticas de Palanqueta"] = {
47228,
},
["Carta ardiendo"] = {
47256,
},
["Invocar a Escabroso"] = {
47276,
},
["Recolectando sangre negra de Yogg-Saron"] = {
47291,
},
["Confalón de batalla Grito de Guerra"] = {
47304,
},
["Cargas explosivas potentes"] = {
47305,
},
["Tiene cerveza de la Camarera Hierro Negro"] = {
47331,
},
["Cerveza de la Camarera Hierro Negro"] = {
47371,
},
["Anillo de control de foco de línea Ley"] = {
47374,
},
["Bendición de Kurun"] = {
47394,
},
["Abriendo prisión Anub'ar"] = {
47412,
},
["Llamar a jinete de guerra Kor'kron"] = {
47423,
},
["Indigesto"] = {
47430,
},
["Capturar engendro jormungar"] = {
47431,
},
["Raspar flema corrosiva"] = {
47435,
},
["Invocar a miembro de tribu colmillarr"] = {
47455,
},
["Amuleto de control de foco de línea Ley"] = {
47469,
},
["Invocar máquina topo"] = {
265404,
},
["Captar demonios"] = {
47524,
},
["Corteza de los caminantes"] = {
47530,
},
["Extraer poder"] = {
47542,
},
["Dispersión"] = {
373016,
397275,
397276,
397278,
},
["Romperrunas de Gavrock"] = {
47604,
},
["Inocular vida salvaje"] = {
47627,
},
["Talismán de control de foco de línea Ley"] = {
47634,
},
["Aguante poderoso"] = {
47672,
},
["Tocar gongs"] = {
47701,
},
["Unión profana"] = {
47702,
},
["Extracción de Escarcha"] = {
47722,
},
["Pozo de gravedad"] = {
89496,
},
["Tirar dados"] = {
47770,
},
["Lanzar los huesos"] = {
47776,
95214,
},
["Quitar nieve"] = {
47778,
},
["Invocar gólem de guerra"] = {
47794,
},
["Rabia impresionante"] = {
47806,
},
["Enfoque de sanación"] = {
47807,
},
["Velocidad superior"] = {
47898,
74256,
},
["Supersalud"] = {
47900,
},
["Vitalidad de Colmillarr"] = {
47901,
},
["Aceite de maná excepcional"] = {
47904,
},
["Invocar gólem de guerra cargado"] = {
47910,
},
["Llamar a trituradora de Xink"] = {
47919,
},
["Aturdido"] = {
1222735,
},
["Destruir batería"] = {
47935,
},
["Sangre de Loguhn"] = {
47970,
},
["Escoba mágica"] = {
47977,
},
["Abrir jaula de Dun Argol"] = {
47978,
},
["Cristal de armonización de línea Ley"] = {
48021,
},
["Montura de El Jinete decapitado"] = {
48025,
},
["Elekk de guerra negro"] = {
48027,
},
["Invocar a La Camarera"] = {
48041,
68270,
101286,
178422,
},
["Invocar a La Camarera Negra"] = {
48042,
68271,
101285,
},
["Usar cámara"] = {
48046,
},
["Imbuir ofrenda"] = {
48052,
},
["Colocar ofrenda"] = {
50564,
121172,
},
["Summon Offering Bunny"] = {
48061,
},
["Disfraz de sobrestante Runaférrea"] = {
48064,
},
["Pergamino de regreso"] = {
48129,
60320,
60321,
},
["Frasco de añublo"] = {
48188,
},
["Recoger muestras de energía"] = {
48218,
},
["Baraja de Pícaros"] = {
48221,
48234,
48235,
},
["Baraja de Espadas"] = {
48239,
48240,
48242,
48244,
},
["Prototipo de Aguja neural"] = {
48252,
},
["Contenedor de ratas"] = {
48268,
},
["Fusta del Embate"] = {
48290,
},
["Invocar a Grom'thar el Portador del Trueno"] = {
48328,
},
["Volverse mono"] = {
48332,
},
["Bombas de herrero de asedio"] = {
48345,
},
["Pellejo bombona de Tua'kea"] = {
48359,
},
["Llamar a grifo de Hibergarde"] = {
48388,
},
["Zanahoria pinchada en un palo"] = {
48401,
},
["Espíritu de competición"] = {
48406,
},
["Esencia de competición"] = {
48408,
},
["Termitas de la familia Levine"] = {
48427,
},
["Agua de fuego de la boticaria"] = {
48455,
},
["Antorcha verdeante"] = {
48481,
},
["Cenizas de Vordrassil"] = {
48549,
},
["Hierro de marcar del sumo ejecutor"] = {
48603,
},
["Revolucionar"] = {
446764,
},
["Recolectando mena extraña"] = {
48625,
},
["Espejo mágico de alma en pena"] = {
48679,
},
["Pet Toy - Fetch Ball- Throw Ball"] = {
48650,
173368,
173388,
173409,
},
["Imbuir poder"] = {
300968,
},
["Resguardo destructivo"] = {
48711,
},
["Vara de coacción"] = {
48712,
},
["Correa de cuerda de mascota"] = {
48722,
},
["Buscabot de Quartoflash"] = {
48731,
},
["Primer interviniente Aleta Invernal"] = {
48739,
},
["Colocando una bomba de la Mina de Hibergarde"] = {
48741,
},
["Llama de Neltharion"] = {
48790,
},
["Lanzar red"] = {
48794,
66474,
77682,
},
["Inyector de sanación rúnica"] = {
48807,
67489,
},
["Renovar hostigador"] = {
48812,
},
["Kill Credit"] = {
156630,
228175,
314808,
331854,
345728,
369381,
369383,
372732,
},
["Renovar infantería"] = {
48845,
},
["Furia feral"] = {
48848,
},
["Puridad sanadora"] = {
48855,
},
["Aura de los Olvidados"] = {
48864,
},
["Gracia perfumada"] = {
48865,
},
["Canción de Orik"] = {
48866,
},
["Zarandeo enajenado"] = {
48867,
},
["Presteza de Clamacielos"] = {
48868,
48874,
},
["Bola de canela de piroexplosión"] = {
48889,
},
["C.H.U.C.H.E.G."] = {
48890,
},
["Caramelo de menta refrescante"] = {
48891,
},
["Caramelo masticable vil"] = {
48892,
},
["Zhebra presta"] = {
48954,
49322,
},
["Llamada del Portaocaso"] = {
140453,
},
["Quemar cadáver"] = {
48974,
58515,
85555,
136711,
},
["Sonrisa radiante"] = {
49007,
},
["Experiencia extracorporal"] = {
49097,
},
["Levantar necrófago"] = {
217050,
},
["Dardo sedante"] = {
49134,
286378,
465183,
474272,
1217095,
},
["Inestabilidad perpetua"] = {
49163,
},
["Draco abisal vengativo"] = {
49193,
},
["Crear aire eterno"] = {
49234,
},
["Crear fuego eterno"] = {
49244,
},
["Crear agua eterna"] = {
49245,
},
["Crear sombra eterna"] = {
49246,
},
["Crear vida eterna"] = {
49247,
},
["Crear tierra eterna"] = {
49248,
},
["Colgar zanahoria silvestre"] = {
49266,
},
["Asustar a caballo mesteño de las Tierras Altas"] = {
49319,
},
["Llamar a draco esmeralda"] = {
49345,
},
["Plantar bellota rubí"] = {
49349,
},
["Control del autito chocón"] = {
49352,
},
["Kodo de montar de la Fiesta de la Cerveza"] = {
49378,
},
["Gran kodo de la Fiesta de la Cerveza"] = {
49379,
},
["Llamar a draco ámbar"] = {
49461,
},
["Llamar a draco rubí"] = {
49462,
},
["Volver a estar sobrio"] = {
177784,
},
["Ojos de águila"] = {
49546,
},
["Mudas de pelo de Garfacielo"] = {
49566,
},
["Atracción letal"] = {
361126,
397224,
397225,
397226,
},
["Semillas de cólera de la Naturaleza"] = {
49587,
},
["Bengala de Valiente"] = {
49625,
},
["Bengala de Sargento"] = {
49634,
},
["Riendas de grifo de acometida"] = {
49642,
},
["Zapatos para vestido"] = {
49677,
},
["Mixtura experimental"] = {
49736,
},
["Granadas goblin de propulsión a cohete"] = {
49761,
},
["Visión de Zelig"] = {
49817,
},
["Usando control remoto de Cerveza Temible"] = {
49844,
},
["Reloj de arena de eternidad"] = {
49890,
60808,
},
["Comerciante de almas etéreo"] = {
49964,
},
["Juramento de sangre"] = {
50141,
},
["Gafas de sol de lujo"] = {
50009,
},
["Soltar momia"] = {
50032,
},
["Invocar soldados calabaza"] = {
50070,
177944,
},
["Vara del despertar"] = {
50165,
},
["Sangre de huargo"] = {
50166,
},
["Bolsa de botánica de Mycah"] = {
50194,
},
["Cosmetic - Right Hand Sparkle"] = {
50200,
},
["Senda de Illidan"] = {
50247,
},
["Extracción de sangre"] = {
50251,
},
["Lanza envenenada"] = {
205736,
},
["Dedos diestros"] = {
50261,
},
["Presura del marinero"] = {
50263,
},
["Lanzar reliquia"] = {
50282,
},
["Invocar bola de discoteca"] = {
50317,
},
["Control de arpón vrykul"] = {
50331,
},
["Combinar planos del gólem"] = {
50342,
},
["Licor etéreo"] = {
50369,
},
["Esencia de El Etereum diluida"] = {
50425,
},
["Llamar a vencedor del Reposo del Dragón"] = {
50426,
},
["Eslabón de elemental de agua"] = {
50427,
},
["Zona antimagia"] = {
361629,
397306,
397307,
397308,
},
["Esfera de esencia etérea"] = {
50477,
},
["Cadena al plano del agua"] = {
50632,
},
["Chaqueta de jaliscan"] = {
50644,
},
["Pantalones de jaliscan"] = {
50647,
},
["Mojo modificado"] = {
50706,
},
["Machacar manzana"] = {
50749,
},
["Runa de destino de energía primigenia"] = {
50781,
},
["Aceite de murlhígado"] = {
50809,
},
["Hervor de sangre"] = {
229102,
},
["Atravesar"] = {
315277,
315281,
315282,
},
["Rata de Zul'Drak"] = {
50894,
},
["Armadura para piernas de jormungar"] = {
50901,
},
["Armadura nerubiana para piernas"] = {
50902,
},
["Armadura para piernas de escamas de vermis"] = {
50913,
},
["Protección contra las bestias"] = {
50929,
},
["Armadura para piernas de pellejo de escarcha"] = {
60581,
},
["Armadura para piernas de escama de hielo"] = {
60582,
},
["Mochila de viaje de trampero"] = {
50970,
},
["Bolsa de minero descomunal"] = {
50971,
},
["Sombrero grisáceo"] = {
55248,
},
["Almete del norte"] = {
55247,
},
["Sombrero de piel de mapache cómodo"] = {
55246,
},
["El tirador basto"] = {
55245,
},
["Badanudillos asustado"] = {
50979,
},
["Chupito de Sulfuron"] = {
50986,
},
["Materia oscura"] = {
65025,
},
["Moler"] = {
210219,
},
["Cerveza temible"] = {
51010,
},
["Tienes nudorraíz"] = {
51047,
},
["Tienes huevo de águila escabechado"] = {
51056,
},
["Consigues guano moteado"] = {
51058,
},
["Consigues alas de murciélago mustias"] = {
51060,
},
["Consigues sidra hidra condimentada"] = {
51063,
},
["Consigues dientes de gárgola pulverizados"] = {
51065,
},
["Tienes gusano de fango"] = {
51068,
},
["Tener huevo de araña pinchuda"] = {
51070,
},
["Tienes cabeza de arenque peludo"] = {
51075,
},
["Consigues transpiración de pirata pútrida"] = {
51078,
},
["Consigues agua de Corona de Hielo embotellada"] = {
51080,
},
["Consigues alas de avispa"] = {
51082,
},
["Consigues mojo prismático"] = {
51084,
},
["Consigues la garra de raptor"] = {
51086,
},
["Consigues grano ámbar"] = {
51088,
},
["Consigues hielo ardiente"] = {
51090,
},
["Consigues garras de dragón reducidas"] = {
51092,
},
["Consigues moco de serpiente frío"] = {
51094,
},
["Consigues mocos de cerdo cristalizados"] = {
51096,
},
["Consigues cristales de basilisco machacados"] = {
51098,
},
["Consigues aterratrols"] = {
51101,
},
["Consigues icor de araña congelado"] = {
51104,
},
["Invocar a espíritu de coyote"] = {
51149,
},
["Dejar cristales Trecho Celestial"] = {
51151,
},
["Lanzamadeja enredada"] = {
51165,
},
["Invocar a Goregek el Cazador de Pinocerdas"] = {
51186,
},
["Invocar a Dajik el cazador de avispas"] = {
51188,
},
["Invoca a Zepik el cazador de Gorlok"] = {
51189,
},
["Invocar a Lafoo"] = {
51190,
},
["Invocar a Jaloot"] = {
51191,
},
["Invocar a Moodle"] = {
51192,
},
["Usar el incienso de Soo-liloquio"] = {
51210,
},
["Dejar estandarte"] = {
51247,
156222,
},
["Incinerar cadáver"] = {
51276,
},
["Voluntad inquebrantable"] = {
335629,
},
["Disfraz de helecho de arena"] = {
51319,
},
["Disparar RJR"] = {
51330,
},
["Buscar un tesoro"] = {
51333,
},
["¡Paliza a Ventura y Cía.!"] = {
51346,
51352,
},
["Brillo de Ventura y Cía."] = {
51349,
51359,
},
["Lanzaarpones"] = {
51355,
},
["Deslizarse"] = {
51358,
},
["Lanzar granada"] = {
51381,
181987,
255011,
255248,
},
["Llave de cristal de ritual"] = {
51404,
},
["Oso de batalla grande"] = {
51412,
},
["Venomous Breath Aura"] = {
51414,
},
["Tormenta de truenos"] = {
372532,
397265,
397266,
397267,
},
["Puño de hierro"] = {
134832,
},
["G.R.A.N.A.D.A. de fiesta"] = {
51510,
},
["Leotardos árticos oscuros"] = {
51569,
},
["Pechera ártica oscura"] = {
51570,
},
["Taunt Flag Targeting"] = {
51640,
},
["Colocar arnés"] = {
51659,
},
["Raya abisal pequeña"] = {
51716,
},
["Engalanar hojarruna"] = {
51737,
51769,
},
["Alaridos de los muertos"] = {
214798,
214817,
},
["Descarga estática"] = {
245745,
},
["Alma perdida"] = {
333801,
},
["Crecimiento cristalino"] = {
196783,
},
["Complete Tenris Mirkblood Quest (ITEM)"] = {
51812,
},
["Tifón"] = {
91341,
144205,
371793,
},
["Resguardo de Freya"] = {
51845,
},
["Murciabadejo vampírico"] = {
51851,
},
["Dar patada a Nass"] = {
51866,
},
["Bigote de Har'koa"] = {
51895,
},
["Suerte de Hierro Negro"] = {
51952,
},
["Hierba para pipa Hierro Negro"] = {
51953,
},
["Entusiasmado"] = {
51954,
},
["Borrachuzo temible"] = {
51955,
},
["Llamada del guardián de vida"] = {
51957,
},
["Teletransporte a: Zul'Farrak"] = {
51958,
},
["Red para pollos"] = {
51959,
},
["Ofrecer ponche salvaje"] = {
51962,
},
["Incienso de torturador"] = {
51964,
},
["Disfraz de la Plaga"] = {
51966,
},
["Baba Jormungar"] = {
51978,
},
["Ojos que ven en la distancia"] = {
51985,
},
["Mutagén etéreo"] = {
52009,
},
["Invocar cuenco"] = {
52023,
},
["La llamada de El Etimidiano"] = {
52066,
},
["Cuchillo de Ahunae"] = {
52090,
},
["Ojo de la Luna Negra"] = {
132789,
},
["Red de murciélago"] = {
52151,
},
["El famoso sombrero de don Carlos"] = {
52172,
},
["Descifrar"] = {
104581,
},
["Diluir caldera de añublo"] = {
52227,
},
["Palo de maleficios de Quetz'lun"] = {
52251,
},
["Canalizar embelesar"] = {
52252,
52389,
52487,
53102,
},
["Invocar a Kartak"] = {
52276,
},
["Recoger muestra de esputo"] = {
52308,
},
["Dejar cargas"] = {
52315,
},
["Invocar a Soo-brada"] = {
52333,
},
["Ritual de Quetz'lun"] = {
52366,
},
["Colocar carga de seforio"] = {
52410,
},
["Llevar seforio"] = {
52418,
66271,
},
["Desvío"] = {
52420,
},
["Ofrenda del Cosechador"] = {
52481,
},
["Medallón de Mam'toth"] = {
52596,
},
["Carámbano"] = {
52615,
170225,
170293,
},
["Escudo de vacío"] = {
177268,
},
["Quitamaleficios de Tiki"] = {
52655,
},
["Espada de Yara"] = {
52668,
},
["Ceremonia de derviche Tiki"] = {
52669,
},
["Tiki de Drek'Maz"] = {
52673,
},
["Conjuro mágico de Tiri"] = {
52674,
},
["Teleporter Scepter Aura"] = {
52678,
},
["Brebaje especial de Noth"] = {
52697,
},
["Relámpago cargado"] = {
202887,
},
["Brazales de almas encadenadas"] = {
52733,
},
["Tintura de Ensalmador Oscuro"] = {
52741,
},
["Golpe persuasivo"] = {
52781,
},
["Llave del señor de la guerra Zol'Maz"] = {
52815,
},
["Victoria"] = {
96908,
97121,
},
["Canción de viento y agua"] = {
52892,
},
["Canto de limpieza"] = {
52941,
},
["Convocación de profeta de Akali"] = {
52956,
},
["Recoger agua Toquesol"] = {
52963,
},
["Crear corazón de sangre Toquesol"] = {
52967,
},
["Ensangrentar la espada de Rejek"] = {
52992,
},
["Bandera de duelo"] = {
1269623,
},
["Cuerno de fecundidad"] = {
53020,
},
["Paracaídas de cruzado"] = {
53031,
},
["Didgeridoo de contemplación"] = {
53038,
},
["Kungaloosh"] = {
53056,
},
["Refugio"] = {
53061,
},
["Bomba de pinchos"] = {
53075,
},
["Trampa volátil"] = {
53079,
},
["Trampa enredadora"] = {
53078,
},
["Mini Tyrael"] = {
53082,
},
["Lanzar explosivos de Ventura y Cía."] = {
53145,
},
["Tienes baba de necrófago"] = {
53146,
},
["Tienes tripas de abominación"] = {
53147,
},
["Tienes cristal de añublo"] = {
53149,
},
["Invocar a los Razaescarcha"] = {
53173,
},
["Apocalipsis"] = {
202618,
214839,
},
["Granada de saronita"] = {
54466,
},
["Cristal de puño congelado"] = {
53279,
},
["Cristal de la tormenta violenta"] = {
53286,
},
["Cristal de energía inestable"] = {
53287,
},
["Calavera fantasmal"] = {
53316,
},
["Lanzar carnada de lobo"] = {
53326,
},
["Fuerza del Corazón frenético"] = {
53355,
},
["Poder de los Magnos"] = {
53371,
},
["Cerveza fuerte de Cebatruenos"] = {
53373,
},
["Mezclar fuerza secreta del Corazón Frenético"] = {
53392,
},
["Energizar cristal pulido"] = {
53416,
},
["Destripadora de arcanita"] = {
53440,
},
["WotLK Prologue Frozen Shade Summon Aura"] = {
53459,
},
["Llamas chisporroteantes"] = {
219832,
},
["Infusión de Luz"] = {
251479,
},
["Dardo"] = {
259758,
},
["Elixir de cólera"] = {
53746,
},
["Elixir de versatilidad"] = {
53747,
},
["Fuerza poderosa"] = {
53748,
74254,
},
["Elixir de gurú"] = {
53749,
},
["Poción de alquimista demente"] = {
53750,
},
["Elixir de entereza poderosa"] = {
53751,
},
["Elixir de consistencia inferior"] = {
53752,
},
["Sueño de pesadilla"] = {
53753,
},
["Frasco de la vermis de escarcha"] = {
53755,
},
["Frasco de sangrepiedra"] = {
53758,
},
["Frasco de ira infinita"] = {
53760,
},
["Indestructible"] = {
53762,
},
["Aceite de pigmeo"] = {
53808,
},
["Rubí escarlata llamativo"] = {
53830,
},
["Cristal de sol místico"] = {
53857,
},
["Cristal de sombras misterioso"] = {
53865,
},
["Cristal de sombras del defensor"] = {
53869,
},
["Citrino enorme rutilante"] = {
53875,
},
["Citrino enorme mortal"] = {
53877,
},
["Citrino enorme luciente"] = {
53879,
},
["Citrino enorme empecinado"] = {
53884,
},
["Citrino enorme temerario"] = {
53885,
},
["Jade oscuro liviano"] = {
53917,
},
["Jade oscuro resistente"] = {
53919,
},
["Cristal de sombras purificado"] = {
53921,
},
["Jade oscuro turbio"] = {
53924,
},
["Jade oscuro radiante"] = {
53932,
},
["Jade oscuro destrozado"] = {
53933,
},
["Poción de Protección contra lo Arcano poderosa"] = {
53936,
},
["Poción de Protección contra la Escarcha poderosa"] = {
53937,
},
["Poción de Protección contra las Sombras poderosa"] = {
53938,
},
["Poción de Protección contra el Fuego poderosa"] = {
53939,
},
["Poción de Protección contra la Naturaleza poderosa"] = {
53942,
},
["Calcedonia tormentosa"] = {
53943,
},
["Rubí escarlata delicado"] = {
53945,
},
["Rubí escarlata luminoso"] = {
53946,
},
["Brillo del otoño sutil"] = {
53948,
},
["Rubí escarlata ostentoso"] = {
53949,
},
["Rubí escarlata preciso"] = {
53951,
},
["Zafiro celestial sólido"] = {
53952,
},
["Zafiro celestial chispeante"] = {
53954,
},
["Zafiro celestial tormentoso"] = {
53955,
},
["Brillo del otoño pulido"] = {
53957,
},
["Zafiro celestial rígido"] = {
53958,
},
["Brillo del otoño místico"] = {
53960,
},
["Brillo del otoño rápido"] = {
53961,
},
["Ópalo crepuscular soberano"] = {
53962,
},
["Ópalo crepuscular cambiante"] = {
53963,
},
["Ópalo crepuscular intemporal"] = {
53965,
},
["Ópalo crepuscular purificado"] = {
53966,
},
["Ópalo crepuscular misterioso"] = {
53968,
},
["Ópalo crepuscular del defensor"] = {
53972,
},
["Ópalo crepuscular de guardián"] = {
53974,
},
["Topacio monarca con inscripciones"] = {
53975,
},
["Ópalo crepuscular con grabados"] = {
53976,
},
["Topacio monarca de Campeón"] = {
53977,
},
["Topacio monarca rutilante"] = {
53978,
},
["Topacio monarca mortal"] = {
53988,
},
["Ópalo crepuscular destellante"] = {
53980,
},
["Topacio monarca luciente"] = {
53981,
},
["Topacio monarca pujante"] = {
53984,
},
["Ópalo crepuscular velado"] = {
53985,
},
["Topacio monarca empecinado"] = {
53986,
},
["Topacio monarca temerario"] = {
53987,
},
["Topacio monarca diestro"] = {
53991,
},
["Topacio monarca incondicional"] = {
53993,
},
["Ópalo crepuscular de precisión"] = {
53994,
},
["Esmeralda del bosque dentada"] = {
53996,
},
["Esmeralda del bosque liviana"] = {
53997,
},
["Esmeralda del bosque regia"] = {
53998,
},
["Esmeralda del bosque resistente"] = {
54000,
},
["Esmeralda del bosque fuerte"] = {
54001,
},
["Esmeralda del bosque brumosa"] = {
54003,
},
["Esmeralda del bosque turbia"] = {
54005,
},
["Esmeralda del bosque de relámpagos"] = {
54009,
},
["Esmeralda del bosque energizada"] = {
54011,
},
["Esmeralda del bosque radiante"] = {
54012,
},
["Esmeralda del bosque destrozada"] = {
54014,
},
["Topacio monarca fiero"] = {
54019,
},
["Topacio monarca resuelto"] = {
54023,
},
["Encender lámpara"] = {
60535,
},
["Juego de caza de monstruos"] = {
54092,
},
["Robot cohete de cuerda"] = {
54187,
},
["Succionar sangrevida"] = {
54191,
},
["Vuelo en clima frío"] = {
54197,
},
["Frasco de mojo puro"] = {
54212,
},
["Explosión de agua"] = {
77571,
450908,
},
["WotLK Prologue Dual-plagued Brain Summon Aura"] = {
54295,
},
["Invocar a matriarca Osoguerra"] = {
54301,
56345,
},
["Invocar a caballero Argenta"] = {
54308,
},
["Estandarte de El Alba Argenta"] = {
54329,
},
["Señuelo explosivo"] = {
54359,
},
["Piedra de la Plaga"] = {
54403,
},
["Argent Tome Bunny Spawn"] = {
54418,
},
["Armadura inferior"] = {
54497,
},
["Sudario de oscuridad"] = {
220110,
},
["Mina terrestre mejorada"] = {
54536,
},
["Apertura de baúl de El Embate Escarlata"] = {
54544,
},
["Lanzar D.E.D.I"] = {
54577,
},
["Explosivo inestable"] = {
54584,
},
["Subastadora a vapor"] = {
54614,
},
["Abrir prisión de alma"] = {
54669,
},
["Prender fuego"] = {
118103,
},
["Item - Death Knight's Anguish Base"] = {
54695,
},
["Rastrear mecánicos"] = {
229533,
},
["Sonic Awareness (DND)"] = {
54707,
},
["MOL-E"] = {
54710,
},
["Robot chatarra"] = {
54711,
},
["Corcel alado de la Espada de Ébano"] = {
54729,
},
["Generador de PEM"] = {
54736,
},
["Estrella de Luz"] = {
54738,
},
["Oso polar blanco"] = {
54753,
},
["Vrykul de escarcha de reacción a la fuerza"] = {
54784,
},
["Escudo sónico"] = {
54808,
},
["Espíritu purificado"] = {
54838,
},
["Condensador de truenos"] = {
54841,
},
["Gafas de rayos X"] = {
54844,
},
["Propulsiones de nitro"] = {
55016,
},
["Marca de la orca"] = {
54872,
},
["Traje mecánico ZX-5103"] = {
54903,
},
["Arpón Hyldnir"] = {
54933,
},
["Bomba que hace tic tac"] = {
175631,
},
["Célula de energía de teletransportador"] = {
54963,
},
["Invocar y montar un can de escarcha"] = {
54964,
},
["Sobrehombros de cobalto reforzado"] = {
54978,
},
["Yelmo de cobalto reforzado"] = {
54979,
},
["Quijotes de cobalto reforzado"] = {
54980,
},
["Pechera de cobalto reforzado"] = {
54981,
},
["Base de tejido flexible"] = {
55002,
},
["Extintor"] = {
55037,
},
["Contactar con Brann"] = {
61122,
},
["Generador de relámpagos gnómico"] = {
55039,
},
["Birujillo"] = {
55068,
},
["Mira solar"] = {
55076,
},
["Abrir grillete"] = {
55083,
103878,
103879,
103880,
},
["Destrero luminoso"] = {
55115,
},
["Mira buscacorazones"] = {
55135,
},
["Recuperar datos"] = {
55161,
},
["Combinar fragmentos de disco"] = {
55165,
},
["Disco cargado"] = {
55197,
},
["Avalancha"] = {
74197,
},
["Beber vino"] = {
55296,
},
["Hambre voraz"] = {
331624,
},
["Lentes de enfoque de jade oscuro"] = {
55346,
},
["Succionar poder"] = {
299104,
},
["Invocar a Stefan"] = {
55368,
},
["Diamante de llama celeste protegido"] = {
55384,
},
["Diamante de llama celeste incansable"] = {
55386,
},
["Diamante de llama celeste de desamparo"] = {
55387,
},
["Diamante de llama celeste impasible"] = {
55388,
},
["Diamante de llama celeste caótico"] = {
55389,
},
["Diamante de llama celeste destructor"] = {
55390,
},
["Diamante de llama celeste de ascuas"] = {
55392,
},
["Diamante de llama celeste enigmático"] = {
55393,
},
["Diamante de llama celeste presto"] = {
55394,
},
["Diamante de llama celeste del trueno"] = {
55395,
},
["Diamante de asedio de tierra perspicaz"] = {
55396,
},
["Diamante de asedio de tierra vigorizante"] = {
55397,
},
["Diamante de asedio de tierra eterno"] = {
55398,
},
["Diamante de asedio de tierra potente"] = {
55399,
},
["Diamante de asedio de tierra incansable"] = {
55400,
},
["Diamante de asedio de tierra austero"] = {
55401,
},
["Diamante de asedio de tierra persistente"] = {
55402,
},
["Diamante de asedio de tierra mordaz"] = {
55403,
},
["Diamante de asedio de tierra vigorizador"] = {
55404,
},
["Diamante de asedio de tierra flamante"] = {
55405,
},
["Diamante de llama celeste revitalizante"] = {
55407,
},
["Fuegos artificiales de Dalaran"] = {
55420,
},
["Invocar flor"] = {
61818,
},
["Dejar fardo explosivo"] = {
55522,
},
["Reventar cerrojo de Gymer"] = {
55525,
},
["Meca-jarly"] = {
55531,
60866,
433865,
},
["Red de tejido de Escarcha"] = {
55536,
},
["Limpia"] = {
55592,
},
["Hilo de hechizo resplandeciente"] = {
55630,
},
["Hilo de hechizo luminoso"] = {
55631,
56009,
},
["Hilo de hechizo azur"] = {
55632,
},
["Hilo de hechizo de zafiro"] = {
55634,
56011,
},
["Hebilla eterna"] = {
55655,
},
["Minar tierra encantada"] = {
55705,
},
["Disparo gélido"] = {
55735,
},
["Furia Argenta"] = {
55747,
},
["Arremetida escalofriante"] = {
55755,
},
["Cataplasma telúrica"] = {
55797,
},
["Cadena de titanio"] = {
55836,
},
["Vórtice"] = {
398870,
},
["Forzar reacción de los Hijos de Hodir"] = {
55953,
},
["Merecido descanso"] = {
55983,
},
["Camisa de leñador roja"] = {
55993,
},
["Camisa de leñador azul"] = {
55994,
},
["Camisa de leñador amarilla"] = {
55995,
},
["Camisa de leñador verde"] = {
55996,
},
["Camisa de obrero roja"] = {
55997,
},
["Camisa de obrero azul"] = {
55998,
},
["Camisa de obrero rústica"] = {
55999,
},
["Camisa de obrero verde"] = {
56000,
},
["Velo lunar"] = {
56001,
},
["Tejido de ébano"] = {
56002,
},
["Tejido de hechizos"] = {
56003,
},
["Bolsa abisal"] = {
56004,
},
["Bolsa glacial"] = {
56005,
},
["Bolsa misteriosa"] = {
56006,
},
["Bolsa de tejido de Escarcha"] = {
56007,
},
["Capa de fuego fatuo"] = {
56016,
},
["Capa Fríomortal"] = {
56017,
},
["Sombrero de fatalidad invernal"] = {
56018,
},
["Botas de fragmento de hielo sedosas"] = {
56019,
},
["Pantalones Luna Helada"] = {
56021,
},
["Mitones benditos ligeros"] = {
56022,
},
["Zapatillas aurora"] = {
56023,
},
["Toga de velo lunar"] = {
56024,
},
["Guantes de velo lunar"] = {
56025,
},
["Toga de tejido de ébano"] = {
56026,
},
["Guantes de tejido de ébano"] = {
56027,
},
["Toga de tejido de hechizos"] = {
56028,
},
["Guantes de tejido de hechizos"] = {
56029,
},
["Vara disciplinante"] = {
56033,
},
["Agua cristalizada"] = {
56040,
},
["Tierra cristalizada"] = {
56041,
},
["Fuego cristalizado"] = {
56042,
},
["Vida cristalizada"] = {
56043,
},
["Sombra cristalizada"] = {
56044,
},
["Aire cristalizado"] = {
56045,
},
["Ojo de dragón llamativo"] = {
56049,
},
["Ojo de dragón delicado"] = {
56052,
},
["Ojo de dragón luminoso"] = {
56053,
},
["Ojo de dragón sutil"] = {
56055,
},
["Ojo de dragón ostentoso"] = {
56056,
},
["Ojo de dragón místico"] = {
56079,
},
["Ojo de dragón preciso"] = {
56081,
},
["Ojo de dragón rápido"] = {
56083,
},
["Ojo de dragón rígido"] = {
56084,
},
["Ojo de dragón liso"] = {
56085,
},
["Ojo de dragón sólido"] = {
56086,
},
["Ojo de dragón chispeante"] = {
56087,
},
["Ojo de dragón tormentoso"] = {
56088,
},
["Liebre rubí"] = {
56121,
},
["Cerveza - Controlador de bebida"] = {
56128,
},
["Serpiente Crepuscular"] = {
56184,
},
["Búho de zafiro"] = {
56186,
},
["Jabalí de esmeralda"] = {
56188,
},
["Tocar cuerno de guerra"] = {
56189,
},
["Lentes de enfoque de cristal de sombras"] = {
56190,
},
["Lentes de enfoque de jade de las Sombras"] = {
56191,
},
["Abrir jaula de Jotunheim"] = {
56192,
},
["Saquear cadáver"] = {
56227,
},
["Pastel de celebración de chocolate"] = {
56245,
},
["Pastel precioso"] = {
56255,
},
["Tarta de bayas grande"] = {
56261,
},
["Bomba de Pedruscón"] = {
56275,
},
["Leer dictamen"] = {
56278,
},
["Guardia vil"] = {
56285,
},
["Invocar huargo etéreo"] = {
56313,
},
["Bomba de saronita"] = {
56350,
},
["Punta de escudo de titanio"] = {
56353,
},
["Alimentar a águila de Las Cumbres Tormentosas"] = {
56393,
},
["Inyector de maná rúnico"] = {
56403,
67490,
},
["El juramento terráneo"] = {
56409,
},
["Fe ciega"] = {
355893,
364828,
},
["Bomba de fragmentación de cobalto"] = {
67769,
},
["Carga de zapador termoglobal"] = {
56488,
},
["Sortija impactante de titanio"] = {
56496,
},
["Anillo de guardia de tierra de titanio"] = {
56497,
},
["Anillo de choque de hechizo de titanio"] = {
56498,
},
["Gargantilla impactante de titanio"] = {
56499,
},
["Cadena de guardia de tierra de titanio"] = {
56500,
},
["Collar de choque de hechizo de titanio"] = {
56501,
},
["Activar banco de datos móvil"] = {
56510,
},
["Trinchar costillar de oso"] = {
56562,
},
["Atraer a Jorcuttar"] = {
56573,
},
["Huevo de cloqueadora salvaje"] = {
56576,
},
["Forma de alimaña"] = {
56599,
},
["Lanza de Hodir"] = {
56671,
},
["Campeón Argenta"] = {
57819,
},
["Diente de Arngrim"] = {
56727,
},
["Beber alcohol"] = {
91292,
},
["Tótem del cabecilla"] = {
56765,
},
["Dejar huevos robados"] = {
56788,
},
["Detección"] = {
210108,
},
["Vendaval"] = {
452221,
},
["Conviértete en Pezuña Tempestuosa"] = {
56863,
},
["Cuerno de Furia Elemental"] = {
56893,
},
["Invocar a clarividente de la Luna Negra"] = {
56894,
},
["Baraja de Señores"] = {
57310,
57311,
57312,
57313,
57314,
57315,
57316,
57317,
},
["Cuerno de invierno"] = {
224678,
},
["Naipe de la Luna Negra: Grandeza"] = {
57345,
},
["Recuperando"] = {
303591,
441033,
},
["Llevar un GG-PC"] = {
57348,
},
["Barrera ilusoria"] = {
57350,
},
["¡Rabioso!"] = {
57351,
},
["Naipe de la Luna Negra: Muerte"] = {
57352,
},
["Bonus de experiencia de reliquia +10%"] = {
57353,
},
["Minas terrestres"] = {
57375,
},
["Llevar un ILM"] = {
57378,
},
["Aperitivo para alimañas"] = {
57388,
},
["Festín de pescado"] = {
57423,
57426,
251254,
251258,
},
["Arrebato"] = {
364002,
364639,
},
["Arenque frito picante"] = {
57433,
},
["Filete de gusano rinolicioso"] = {
57434,
},
["Aperitivos para alimañas"] = {
57435,
},
["Rinoceronte suculento"] = {
57436,
},
["Pargo extremo"] = {
57437,
},
["Filete de huargo ennegrecido"] = {
57438,
},
["Filete de calamar"] = {
57439,
},
["Delicias de mamut especiado"] = {
57440,
},
["Aletadragón ennegrecido"] = {
57441,
},
["Filete de aletadragón"] = {
57442,
},
["Aperitivo de rastreador"] = {
57443,
},
["La bomba desnuda"] = {
57489,
},
["Escapar de Voltarus"] = {
57553,
},
["Cuenco de manzanas de Dalaran"] = {
57653,
},
["Runa de destino de propósito nocivo"] = {
57672,
},
["Pastel de carne de champiñones imbuidos"] = {
57686,
},
["Saciado"] = {
375330,
1239149,
},
["Runa de destino de pies de flota"] = {
57727,
},
["Fuente de queso y vino"] = {
57729,
},
["Cesta de perritos de mostaza"] = {
57760,
},
["Estofado de verduras"] = {
57768,
},
["Activación de cristal de control"] = {
57804,
},
["Rocíar agua bendita"] = {
57806,
},
["Tiene tabardo"] = {
57818,
},
["Campeón de ébano"] = {
57820,
},
["Campeón del Kirin Tor"] = {
57821,
},
["Campeón de Reposo del Dragón"] = {
57822,
},
["Almeja Aguaoscura"] = {
57844,
},
["Bastón de maestro invocador"] = {
57853,
},
["Tamaño inferior"] = {
58188,
},
["Cuerno de guerra de Acherus"] = {
57906,
},
["Manchar paño"] = {
57908,
},
["Armonizar el martillo de conocimiento"] = {
57939,
},
["Dejar orbe de mirada de la Muerte"] = {
57957,
},
["Clavar estandarte bendecido"] = {
58013,
},
["Amuleto de jade de sangre"] = {
58069,
},
["Figurilla de marfil resplandeciente"] = {
58073,
},
["Broche de sol maligno"] = {
58074,
},
["Figurilla de hueso intrincada"] = {
58075,
},
["Reliquia de armadura brillante"] = {
58076,
},
["Bibelot de sol cambiante"] = {
58077,
},
["Fundir fragmentos dentados"] = {
58085,
},
["Collar de calcedonia hermoso"] = {
58115,
},
["Inscripción de disciplina mayor"] = {
58126,
},
["Inscripción de Filoescarcha"] = {
58128,
},
["Inscripción de reyes"] = {
58129,
},
["Anillo de poder terráneo"] = {
58147,
},
["Anillo de sombras escarlatas"] = {
58148,
},
["Sortija quemaviento"] = {
58149,
},
["Anillo de lágrimas del norte"] = {
58150,
},
["Acechador ágil subyugado"] = {
58151,
},
["El camaleón Ursol"] = {
58158,
},
["Almeja jaggal"] = {
58160,
},
["Almeja de boca grande"] = {
58165,
},
["Almeja de coraza gruesa"] = {
58168,
},
["Percebe pequeño"] = {
58172,
},
["Venganza alada"] = {
58244,
},
["Fuego de los cielos"] = {
58247,
},
["Lobo espectral"] = {
58261,
92232,
},
["Pozo de alma"] = {
58275,
},
["Victoria aplastante"] = {
58281,
},
["Cerveza Avalancha"] = {
58441,
},
["Cerveza rubia aérea"] = {
58442,
},
["Cerveza de harina de avena de diente de huargo"] = {
58444,
},
["Cerveza picante Pirodraco"] = {
58454,
},
["Festín gigante"] = {
58465,
58527,
},
["Festín pequeño"] = {
58474,
58528,
},
["Anillo de titanio salvaje"] = {
58492,
},
["¡Mohicanizado!"] = {
58493,
},
["Triste"] = {
58496,
},
["Feliz"] = {
58499,
},
["Enfadado"] = {
58500,
},
["Petaca de hierro"] = {
58501,
},
["Asustado"] = {
58502,
},
["Sortija de titanio salvaje"] = {
58507,
},
["Lanzar manzana podrida"] = {
135445,
},
["Pastelito sabroso"] = {
58512,
},
["Lanzar plátano podrido"] = {
135447,
},
["Mamut de la semana pasada"] = {
58521,
},
["Almejas estropeadas"] = {
58523,
},
["Arenque embrujado"] = {
58525,
},
["Cadáver de vigía"] = {
58539,
},
["Draco abisal brutal"] = {
58615,
},
["Antorcha de Olakin"] = {
58641,
},
["Geist"] = {
58707,
},
["Manada impía"] = {
58723,
},
["Sencillamente magnífico"] = {
58783,
},
["Reanimar al cruzado Olakin"] = {
58856,
},
["Lágrimas de angustia"] = {
58901,
},
["Anillo de guardia de Escarcha de titanio"] = {
58954,
},
["Gran oso de Blizzard"] = {
58983,
},
["Invocar muñeco"] = {
59036,
},
["Elixir de cólera roto"] = {
59042,
},
["La noche más oscura"] = {
59043,
},
["Elixir de poder con hechizos roto"] = {
59066,
},
["Elixir de Tragonublo roto"] = {
59070,
},
["Golosina de mascota feliz"] = {
59090,
},
["+1000 en pesca"] = {
59188,
},
["Regio"] = {
59191,
},
["Inteligente"] = {
59202,
},
["Rata de cloaca gigante"] = {
59250,
},
["Teletransportado"] = {
59317,
},
["Disgusto"] = {
59345,
},
["Certificado de propiedad"] = {
59387,
},
["Rebuscar tela"] = {
59390,
},
["Llave esqueleto de titanio"] = {
59403,
},
["Llave esqueleto de cobalto"] = {
59404,
},
["Invocar abominación reanimada"] = {
59565,
},
["Draco azur"] = {
59567,
},
["Draco azul"] = {
59568,
},
["Draco bronce"] = {
59569,
246836,
},
["Draco rojo"] = {
59570,
},
["Draco Crepuscular"] = {
59571,
},
["Oso polar negro"] = {
59572,
},
["Oso polar marrón"] = {
59573,
},
["Cohete antiaéreo"] = {
459838,
},
["Magia negra"] = {
59625,
},
["Elixir de Los Bajos Fondos"] = {
59640,
},
["Crear líquido de espina pustulosa"] = {
59648,
},
["Draco negro"] = {
59650,
},
["Neutralizar peste"] = {
59655,
},
["Valor Argenta"] = {
59657,
},
["Heroísmo Argenta"] = {
59658,
},
["+13 de pesca"] = {
59731,
},
["Furia Corazón Frenético"] = {
59755,
59818,
},
["Figurilla: cangrejo monarca"] = {
59757,
},
["Inscripción de triunfo"] = {
59771,
},
["Inscripción de dominancia"] = {
59773,
},
["Propiedad de Oráculo"] = {
59776,
},
["Mamut de guerra negro"] = {
59785,
59788,
},
["Abluciones del Oráculo"] = {
59787,
},
["Mamut lanudo"] = {
59791,
59793,
},
["Mamut de hielo"] = {
59797,
59799,
},
["Gran mamut de hielo"] = {
61469,
61470,
},
["Zumbaespada"] = {
182395,
},
["Mano presta de justicia"] = {
59906,
},
["Ojo de la bestia exigente"] = {
59915,
},
["Construir barricada"] = {
59925,
},
["Cuero boreal"] = {
59926,
},
["Inscripción de la tormenta"] = {
59927,
},
["Inscripción del risco"] = {
59928,
},
["Inscripción del hacha"] = {
59929,
},
["Inscripción del pináculo"] = {
59932,
},
["Inscripción del hacha superior"] = {
59934,
},
["Inscripción del risco superior"] = {
59936,
},
["Inscripción de la tormenta superior"] = {
59937,
},
["Inscripción del pináculo superior"] = {
59941,
},
["Baraja de Magos"] = {
59953,
59956,
59957,
59958,
59959,
},
["Protodraco rojo"] = {
59961,
},
["Baraja de Demonios"] = {
59962,
59964,
59966,
59967,
59968,
},
["Protodraco negro"] = {
59976,
},
["Protodraco azul"] = {
59996,
},
["Protodraco Tiempo Perdido"] = {
60002,
},
["Protodraco apestado"] = {
60021,
},
["Protodraco violeta"] = {
60024,
},
["Draco albino"] = {
60025,
},
["Runa de distorsión"] = {
60036,
},
["Medalla al valor de la Primera Guerra"] = {
60054,
194625,
},
["Cabeza en las nubes"] = {
60060,
},
["Flujo del tiempo"] = {
60061,
},
["¡Es el momento!"] = {
60063,
101292,
127924,
194626,
},
["Disparar SGM-3"] = {
60079,
},
["Pistola de dardos de fuego"] = {
60100,
},
["Especias viejas"] = {
60106,
},
["Grifo prestado"] = {
64749,
},
["Oso marrón acorazado"] = {
60114,
60116,
},
["Oso de guerra negro"] = {
60118,
60119,
},
["Especias de bebé"] = {
60122,
},
["Resuelto"] = {
60180,
234793,
},
["Sello del Panteón"] = {
60214,
},
["Talismán de Lavanthor"] = {
60215,
},
["Esencia de delicadez"] = {
60221,
},
["Loro de sangre Despawn Aura"] = {
60244,
},
["Baraja de Prismas"] = {
60245,
},
["Baraja de Nobles"] = {
60255,
},
["Recoger muestra"] = {
60256,
},
["Runa de repulsión"] = {
60258,
},
["Baraja de Caos"] = {
60265,
},
["Baraja de No-muertos"] = {
60276,
},
["Código del defensor"] = {
60286,
},
["Fragmento de incisivo"] = {
60299,
},
["Piedra de afilar de meteorito"] = {
60301,
},
["Combinar esencias"] = {
60304,
},
["Corazón de un dragón"] = {
60305,
},
["Vestigio de Haldor"] = {
60306,
},
["Lanzar masa aviesa"] = {
60310,
},
["Discernimiento oscuro"] = {
60311,
},
["Furia de los cinco grupos"] = {
60313,
},
["Sello de Edward el Extraño"] = {
60317,
},
["Marca de Norgannon"] = {
60319,
256827,
},
["Golpes letales"] = {
60341,
},
["Defensa poderosa"] = {
60343,
},
["Pensamientos poderosos"] = {
60347,
},
["Chopper de mekigeniero"] = {
60424,
60867,
},
["Ácido volátil"] = {
60428,
},
["Tañido siniestro"] = {
60436,
},
["Sombra de Loatheb"] = {
60439,
},
["Insignia de bandido"] = {
60442,
},
["Lanzar moneda"] = {
138170,
173930,
},
["¡Prueba suerte!"] = {
60458,
},
["Escrito sobre fenómenos Arcanos"] = {
60471,
},
["Ascua de forja"] = {
60473,
},
["Marca del prisionero de guerra"] = {
60480,
},
["Péndulo de corrientes telúricas"] = {
60482,
},
["Ilustración del Alma de dragón"] = {
60485,
},
["Extracto de poder de nigromante"] = {
60487,
},
["Abrazo de la araña"] = {
60490,
},
["Maldición de muerte"] = {
60493,
},
["Conservador de almas"] = {
60510,
},
["Dije de divinidad trol"] = {
60517,
},
["Chispa de vida"] = {
60519,
},
["Dije alado"] = {
60521,
},
["Figurilla de dragón majestuosa"] = {
60524,
},
["Cristales de hielo vivos"] = {
60526,
},
["Flujo de esencia"] = {
60527,
},
["Vara de succión"] = {
60528,
},
["Talismán de previsión"] = {
60529,
},
["Alma de los muertos"] = {
60537,
},
["Potencia superior"] = {
60621,
},
["Triturador"] = {
60668,
188235,
},
["Crear tesis"] = {
60679,
60680,
60681,
},
["Masacre"] = {
60691,
},
["Estadísticas potentes"] = {
60692,
},
["Máscara facial de eviscerador"] = {
60697,
},
["Hombreras de eviscerador"] = {
60702,
},
["Coselete de eviscerador"] = {
60703,
},
["Ataduras de eviscerador"] = {
60704,
},
["Guanteletes de eviscerador"] = {
60705,
},
["Guardarrenes de eviscerador"] = {
60706,
},
["Potencia excelente"] = {
60707,
},
["Musleras de eviscerador"] = {
60711,
},
["Botines de eviscerador"] = {
60712,
},
["Poder con hechizos poderoso"] = {
60714,
},
["Protegecabezas encapotado"] = {
60715,
},
["Bufas encapotadas"] = {
60716,
},
["Coselete encapotado"] = {
60718,
},
["Brazales encapotados"] = {
60720,
},
["Manijas encapotadas"] = {
60721,
},
["Cinturón encapotado"] = {
60723,
},
["Leotardos encapotados"] = {
60725,
},
["Botas encapotadas"] = {
60727,
},
["Yelmo Flechapresta"] = {
60728,
},
["Guardahombros Flechapresta"] = {
60729,
},
["Camisote Flechapresta"] = {
60730,
},
["Brazales Flechapresta"] = {
60731,
},
["Guanteletes Flechapresta"] = {
60732,
},
["Cinturón Flechapresta"] = {
60734,
},
["Leotardos Flechapresta"] = {
60735,
},
["Botas Flechapresta"] = {
60737,
},
["Corona de Tormentero"] = {
60743,
},
["Sobrehombros de Tormentero"] = {
60746,
},
["Camisote de Tormentero"] = {
60747,
},
["Guardamuñecas de Tormentero"] = {
60748,
},
["Puños de Tormentero"] = {
60749,
},
["Cinturón de Tormentero"] = {
60750,
},
["Musleras de Tormentero"] = {
60751,
},
["Apisonadoras de Tormentero"] = {
60752,
},
["Musleras de mutilación gigante"] = {
60754,
},
["Brazales de mutilación gigante"] = {
60755,
},
["Coraza del aparecido"] = {
60756,
},
["Botas del aparecido"] = {
60757,
},
["Bufas de tejido de trol"] = {
60758,
},
["Faja de tejido de trol"] = {
60759,
},
["Musleras dadoras de tierra"] = {
60760,
},
["Botas dadoras de tierra"] = {
60761,
},
["Poder con hechizos excelente"] = {
60767,
},
["Crear restos de Alumeth"] = {
60820,
60822,
60823,
60824,
},
["Restos de Alumeth"] = {
60831,
},
["Gorila de cuerda de juguete"] = {
60832,
},
["Corredor de cobre de confianza"] = {
60838,
},
["Abrasar"] = {
219594,
},
["Alfombra voladora"] = {
61451,
},
["Alfombra voladora magnífica"] = {
61309,
},
["Bengala brillante"] = {
60983,
},
["Medallón de Heroísmo"] = {
60986,
},
["Jubón polar"] = {
60996,
},
["Cordón polar"] = {
60997,
},
["Botas polares"] = {
60998,
},
["Coselete de escamas heladas"] = {
60999,
},
["Cinturón de escamas heladas"] = {
61000,
},
["Botas de escamas heladas"] = {
61002,
},
["Corredor de cobre de gasolina"] = {
61021,
},
["Corredor de cobre pesado"] = {
61022,
},
["Conjunto de trenes de juguete"] = {
61031,
},
["Rueda de queso añejo de Dalaran envejecido"] = {
61033,
},
["Rueda de queso curado de Dalaran"] = {
61035,
},
["Pan de Dalaran fresco"] = {
61038,
},
["Botella de vino tinto de Dalaran"] = {
61045,
},
["Botella de vino blanco de Dalaran"] = {
61047,
},
["Botella de vino tinto de Dalaran de crianza"] = {
61050,
},
["Tonel de vino blanco de Dalaran"] = {
61052,
},
["Tonel de vino tinto de Dalaran"] = {
61053,
},
["Tonel de vino tinto de Dalaran de crianza"] = {
61057,
},
["Botella de gran vino tinto de Dalaran"] = {
61063,
},
["Tonel de gran vino tinto de Dalaran"] = {
61067,
},
["Caperuza de cultor"] = {
61131,
},
["Extinguir fuego"] = {
78369,
119443,
},
["Grifo nevado acorazado"] = {
61229,
},
["Jinete del viento azul acorazado"] = {
61230,
},
["Poción de sanación intravenosa"] = {
61247,
},
["Daño de Amputar"] = {
61252,
},
["Reducción de tiempo de reutilización de Trampa"] = {
61255,
},
["Escoba prestada"] = {
61289,
},
["Protodraco verde"] = {
61294,
},
["Distintivo de mención del Kirin Tor"] = {
61306,
},
["Distintivo de mención del Reposo del Dragón"] = {
61308,
},
["Distintivo de mención de la Cruzada Argenta"] = {
61311,
},
["Distintivo de mención de la Espada de Ébano"] = {
61312,
420223,
},
["Brebaje de Corazón Frenético"] = {
61340,
},
["Prole de estornino"] = {
61348,
},
["Prole de estornino blanca"] = {
61349,
},
["Cría de protodraco"] = {
61350,
},
["Prole de cobra"] = {
61351,
},
["Pengu"] = {
61357,
},
["Cascada de pétalos de ébano"] = {
61415,
},
["Fundición"] = {
312692,
332413,
},
["Mamut de tundra de viajero"] = {
61425,
61447,
},
["Espíritu infinito"] = {
61426,
},
["Velocidad infinita"] = {
61427,
},
["Poder infinito"] = {
61428,
1250552,
1250717,
1250750,
1250751,
1250753,
1250757,
1250760,
1257586,
},
["Familiar del Kirin Tor"] = {
61472,
},
["Gran mamut de guerra negro"] = {
61465,
61467,
},
["Mira refractaria de corte de diamante"] = {
61468,
},
["Resistencia a la Escarcha aumentada 20"] = {
61477,
},
["Estandarte de la Alianza"] = {
133808,
},
["Estandarte de la Horda"] = {
133801,
},
["Resplandor cálido"] = {
61617,
},
["Tentáculos"] = {
61618,
},
["Corazón sangrante"] = {
61620,
},
["Aspecto del camaleón"] = {
61648,
},
["Rama en flor"] = {
61717,
},
["Conejo primaveral"] = {
61725,
},
["Conejito del Jardín Noble"] = {
227113,
},
["Crear fragmento onírico"] = {
61755,
},
["Pavo cebado"] = {
61773,
},
["Garras guadaña"] = {
61778,
},
["Plumas de pavo"] = {
61781,
},
["A la caza del huevo"] = {
61810,
},
["¡Brota!"] = {
61815,
},
["¡Manacaponeado!"] = {
61819,
},
["Huevo de colores vivos"] = {
61820,
1216789,
},
["Osezno de Blizzard"] = {
61855,
},
["Correa de lazo rojo para mascota"] = {
61856,
},
["Disparar rifle de aire comprimido"] = {
67533,
},
["[PH] Squirt Gun"] = {
61868,
},
["Poder sobrecogedor"] = {
266180,
},
["Almeja blanda"] = {
61898,
},
["Vestido elegante"] = {
61980,
},
["Cervatillo"] = {
61991,
},
["Dracohalcón azul"] = {
61996,
},
["Dracohalcón rojo"] = {
61997,
},
["Llamapavos"] = {
62012,
},
["Colapso"] = {
234142,
},
["Frío cortante"] = {
334678,
},
["Muñeca de trapo verde diminuta"] = {
62040,
},
["Tarta de calabaza"] = {
62044,
66036,
},
["Pavo a fuego lento"] = {
62045,
66037,
},
["Crear pavo entero"] = {
62047,
},
["Fatalihalcón Illidari"] = {
62048,
},
["Chatni de arándanos"] = {
62049,
66035,
},
["Relleno de pan de especias"] = {
62050,
66038,
},
["Batata confitada"] = {
62051,
66034,
},
["Montura de vacaciones festiva"] = {
62061,
},
["Montura de vacaciones de la Fiesta de la Cerveza"] = {
62062,
},
["Invocar mula fiel"] = {
62067,
},
["Mula de carga"] = {
62076,
},
["Brazales de ciclón demente"] = {
62081,
},
["Prueba de fuerza"] = {
275529,
},
["Astucia de infiltrado"] = {
62088,
},
["Crear fardo de hierbas benditas"] = {
62090,
},
["Fardo de hierbas benditas"] = {
62092,
},
["Cerbatana de To'kini"] = {
62105,
},
["Flujo de conocimiento"] = {
62114,
},
["Fuerza de los titanes"] = {
62115,
},
["Estrellas"] = {
62134,
},
["Abrir jaula de animal"] = {
62143,
},
["Botas de desgarrador del viento"] = {
62176,
},
["Leotardos de desgarrador del viento"] = {
62177,
},
["Blindaje de titanio"] = {
62201,
62202,
},
["Protección de titanes"] = {
62257,
},
["Chispa de Raelorasz"] = {
62272,
},
["Filete tártaro de huargo"] = {
62350,
},
["Quebradizo"] = {
436578,
436582,
},
["Inscripción de Gladiador superior"] = {
62384,
},
["Aceite etéreo"] = {
62408,
},
["Avivar las llamas"] = {
102522,
},
["Absorber fuego"] = {
62430,
},
["Armadura terránea para piernas"] = {
62447,
},
["Poder rúnico de Cadenas de hielo"] = {
62459,
},
["Ventisquero"] = {
398721,
398735,
398737,
398739,
433364,
433373,
433374,
433375,
},
["Recargar munición"] = {
77313,
},
["Rebrote de Teldrassil"] = {
62491,
},
["Botella de fuego salvaje"] = {
62506,
},
["Cachorro de Dun Morogh"] = {
62508,
},
["Murciabadejo de Tirisfal"] = {
62510,
},
["Escorpión de Durotar"] = {
62513,
},
["Alarmibot"] = {
62514,
},
["Cordero de Elwynn"] = {
62516,
},
["Presencia de Elune"] = {
62517,
},
["Prole de Mulgore"] = {
62542,
},
["Reptador de playa"] = {
62561,
},
["Retoño de azotador del Valle Ammen"] = {
62562,
},
["Escoba encantada"] = {
62564,
},
["Cacao antipupas"] = {
62574,
},
["Furia de la naturaleza"] = {
65455,
248083,
354161,
364931,
},
["Lanza de la Dríade"] = {
62599,
},
["Feromonas"] = {
335177,
},
["Prender fuego a los suministros de los Rompelanzas"] = {
62624,
},
["Presentar ofrenda"] = {
62629,
},
["Encadenar"] = {
88797,
},
["Latigazo de relámpagos"] = {
78460,
},
["Mecanopío"] = {
62674,
},
["Estandarte de Ventormenta"] = {
62736,
},
["Estandarte de Forjaz"] = {
62737,
},
["Estandarte de Sen'jin"] = {
62738,
},
["Estandarte de Darnassus"] = {
62739,
},
["Estandarte de El Exodar"] = {
62740,
},
["Estandarte de Gnomeregan"] = {
62741,
},
["Estandarte de Orgrimmar"] = {
62742,
},
["Estandarte de Entrañas"] = {
62743,
},
["Estandarte de la Ciudad de Lunargenta"] = {
62744,
},
["Estandarte de Cima del Trueno"] = {
62745,
},
["Romper Maldición de hielo"] = {
62767,
},
["Invocar espíritu de Gorat"] = {
62772,
},
["Invocar destrero de torneo"] = {
62774,
62780,
},
["Lanzar jabalina"] = {
311792,
373924,
},
["Invocar carnero de torneo"] = {
62779,
},
["Invocar elekk de torneo"] = {
62781,
},
["Invocar mecazancudo de torneo"] = {
62782,
},
["Invocar lobo de torneo"] = {
62783,
},
["Invocar raptor de torneo"] = {
62784,
},
["Invocar kodo de torneo"] = {
62785,
},
["Invocar halcón zancudo de torneo"] = {
62786,
},
["Invocar caballo de guerra de torneo"] = {
62787,
},
["Luz estelar"] = {
1238333,
},
["Formando Val'anyr, Martillo de los antiguos reyes"] = {
62812,
},
["Capa de Cenarius"] = {
62817,
},
["Abrir jaula de torturador"] = {
62820,
},
["Laza equipada"] = {
62853,
},
["Tigre balancín"] = {
62857,
107926,
135007,
135008,
135009,
},
["Escachatrenes de cuerda"] = {
62949,
},
["¡EN GUARDIA!"] = {
62972,
},
["Ataque con espada de gomaespuma"] = {
62973,
},
["Brebaje sin sumergir"] = {
62981,
},
["Expositor para espadas de gomaespuma"] = {
62985,
},
["Cortar árbol"] = {
62990,
64605,
},
["Investigar tumba"] = {
63070,
},
["Incapacitar a Maloric"] = {
63124,
},
["Colocar brida encantada"] = {
63163,
},
["Maestría en sastrería"] = {
63166,
},
["Cinturón de los titanes"] = {
63187,
},
["Botas de placas de señor de la batalla"] = {
63188,
},
["Faja de placas de honradez"] = {
63189,
},
["Botines de destino"] = {
63190,
},
["Faja de placas indestructible"] = {
63191,
},
["Mortíferos claveteados"] = {
63192,
},
["Cinturón de dragones"] = {
63194,
},
["Botas de escama viva"] = {
63195,
},
["Cinturón de caos azul"] = {
63196,
},
["Botas de relámpagos con toma de tierra"] = {
63197,
},
["Cinturón caldeado de muerte"] = {
63198,
},
["Escarpines de silencio"] = {
63199,
},
["Cinturón de vida yerta"] = {
63200,
},
["Botas de robustez invernal"] = {
63201,
},
["Fajín de Poder antiguo"] = {
63203,
},
["Zapatillas de lanzahechizos"] = {
63204,
},
["Cordón del alba blanca"] = {
63205,
},
["Zapatillas de salvador"] = {
63206,
},
["Corcel de Ventormenta"] = {
63232,
},
["Destrero de Ventormenta fiel"] = {
63234,
},
["Gloria de ajustador"] = {
63251,
},
["Anzuelo"] = {
212355,
},
["Murkimus el Gladiador"] = {
63318,
},
["Cincel goblin"] = {
63381,
},
["Oscuridad profunda"] = {
443760,
},
["Extraer fuego vil"] = {
63565,
},
["Rama de Gnarl"] = {
63578,
},
["Camiseta morada épica de cachas"] = {
63604,
},
["Raptor Lanza Negra"] = {
63635,
},
["Carnero de Forjaz"] = {
63636,
},
["Sable de la noche darnassiano"] = {
63637,
},
["Mecazancudo de Gnomeregan"] = {
63638,
},
["Elekk de El Exodar"] = {
63639,
},
["Lobo de Orgrimmar"] = {
63640,
},
["Kodo de Cima del Trueno"] = {
63641,
},
["Halcón zancudo de Lunargenta"] = {
63642,
},
["Caballo de guerra Renegado"] = {
63643,
},
["Invocar destrero Argenta de torneo"] = {
63663,
},
["Invocar destrero de la muerte de torneo"] = {
63664,
},
["Combinar espíritus incólumes"] = {
63682,
},
["Recoger el corazón del bosque"] = {
63697,
},
["Fetiche de Sen'jin"] = {
63712,
},
["Precisión menor"] = {
63729,
},
["Precisión inferior"] = {
63746,
},
["Elegante"] = {
63751,
303346,
},
["Cabeza de Mimiron"] = {
63796,
},
["Lanzar sangre"] = {
63797,
},
["Poniendo trampa de Babacolmillo"] = {
63828,
},
["Lanzar polvos de santo y seña"] = {
63829,
},
["Distintivo de mención de Darnassus"] = {
63832,
},
["Distintivo de mención de El Exodar"] = {
63833,
},
["Distintivo de mención de Gnomeregan"] = {
63834,
},
["Distintivo de mención de Forjaz"] = {
63835,
},
["Distintivo de mención de Ventormenta"] = {
63836,
},
["Distintivo de mención de Orgrimmar"] = {
63837,
},
["Distintivo de mención de Sen'jin"] = {
63838,
},
["Distintivo de mención de Lunargenta"] = {
63839,
},
["Distintivo de mención de Cima del Trueno"] = {
63840,
},
["Distintivo de mención de Entrañas"] = {
63841,
},
["Hipogrifo Argenta"] = {
63844,
},
["Disfraz"] = {
63899,
},
["Bolsa esmeralda"] = {
63924,
},
["Destierro carmesí"] = {
63943,
},
["Protodraco vinculahierro"] = {
63956,
},
["Protodraco herrumbroso"] = {
63963,
},
["Quest Phase 1"] = {
64000,
},
["Luna nueva"] = {
64046,
64047,
64048,
64049,
64052,
214842,
419393,
},
["Rituales de la Luna nueva"] = {
64051,
},
["Lanzar mena detestable"] = {
64074,
},
["En las fauces del dios antiguo"] = {
64184,
},
["Almeja Aguaoscura gigante"] = {
64202,
},
["Quest Phase 2"] = {
64504,
},
["Llamar a ent marchito"] = {
64306,
},
["Libro sobre maestría en glifos"] = {
64323,
},
["Esfuerzos combinados"] = {
64347,
},
["Ensamblaje robótico XP-001"] = {
64351,
},
["Espeztro"] = {
64366,
},
["Lanzar barril"] = {
69094,
434376,
},
["Girando"] = {
64385,
},
["Gusano de luz"] = {
64401,
},
["Efecto de equipar- Val'anyr, Martillo de los antiguos reyes"] = {
64415,
},
["Núcleo magnético"] = {
64444,
},
["Amparo de hojas"] = {
64441,
},
["Discos de batalla de platino"] = {
64524,
},
["Discos de brujería de platino"] = {
64525,
},
["Discos de presteza de platino"] = {
64527,
},
["Lanzar cubo de agua"] = {
64558,
113949,
},
["Drenador de sangre"] = {
64579,
},
["Pulverizador de agua"] = {
80199,
},
["Caballo de guerra esquelético azul"] = {
64656,
},
["Kodo blanco"] = {
64657,
},
["Ravasaurio Pellejo Venenoso"] = {
64659,
},
["Jinete del viento prestado"] = {
64762,
},
["Escama de fortunas"] = {
64707,
},
["Llama viva"] = {
64712,
},
["Llama de los cielos"] = {
64714,
},
["Tortuga marina"] = {
64731,
},
["Prueba de fe"] = {
64738,
},
["Petición de Pandora"] = {
64742,
},
["Corazón de hierro"] = {
64763,
},
["El corazón del General"] = {
64764,
},
["Estela del cometa"] = {
64786,
},
["Sangre del dios antiguo"] = {
64792,
},
["Piedra de cólera"] = {
64800,
},
["Vermis de escarcha de Gladiador mortal"] = {
64927,
},
["Caballo esquelético negro"] = {
64977,
},
["Invocar tentáculo derrotado aleatorio"] = {
64981,
282131,
},
["Inspiración meteórica"] = {
64999,
},
["Trenza de pelo orco"] = {
65001,
},
["Recuerdo de Sif"] = {
65002,
},
["Prontitud de los elementos"] = {
65005,
},
["Ojo de la madre de linaje"] = {
65007,
},
["Reducción de coste de hechizos"] = {
65010,
91171,
},
["Piedra de caldera"] = {
65011,
},
["Sello real del rey Llane"] = {
65012,
},
["Infusión de pirita"] = {
65013,
},
["Piedra rúnica de Mjolnir"] = {
65020,
},
["[DND] Tournament Brew Aura"] = {
65041,
},
["Marchituelo"] = {
65046,
},
["Don de la Tierra"] = {
65115,
},
["Capturando"] = {
332571,
1231088,
1280652,
},
["Invocar prole de Pellejo Venenoso"] = {
65183,
},
["Protección de Costaoscura"] = {
65188,
},
["Crear aceite de Brumazote"] = {
65196,
},
["Alimentar prole de Pellejo Venenoso"] = {
65200,
65258,
65265,
},
["Desbaratar el artefacto"] = {
65207,
},
["Extinguir llamas"] = {
74359,
103160,
},
["Muy bien alimentado"] = {
65247,
},
["Agujero de gusano"] = {
67833,
163830,
},
["Mezcla de ira infinita"] = {
65252,
},
["Mezcla de la vermis de escarcha"] = {
65253,
},
["Mezcla de mojo puro"] = {
65254,
},
["Mezcla de sangrepiedra"] = {
65255,
},
["Construir"] = {
65273,
190713,
191189,
191190,
191191,
},
["Marcar para artefacto"] = {
65300,
},
["Llamar a huérfano Oráculo"] = {
65352,
},
["Llamar a huérfano wolvar"] = {
65353,
},
["Gata tricolor"] = {
65358,
},
["Invocar tótem reconfortante energizado"] = {
65361,
},
["Prole de Oráculo curiosa"] = {
65381,
},
["Cachorro wolvar curioso"] = {
65382,
},
["Flores de los muertos"] = {
65393,
},
["Merodear"] = {
65426,
},
["Lanzar explosivo de Rotagiro"] = {
65433,
},
["Reconstruir artefacto"] = {
65435,
},
["Vermis de escarcha de Gladiador furioso"] = {
65439,
},
["Utilizando controlador de minizepelín"] = {
65451,
},
["Pan de muerto"] = {
65454,
},
["Vela de espíritu"] = {
65460,
},
["Lanzar explosivo"] = {
117631,
},
["Limpiar lágrima de Elune"] = {
65514,
},
["Invocar cazadora centinela"] = {
65517,
},
["Red de Grol'dom"] = {
65580,
},
["Invocar Crines de Acero atado"] = {
65595,
},
["Gafas birratizadoras"] = {
65607,
},
["Vara de Dartol"] = {
65622,
65752,
},
["Soleado"] = {
333570,
},
["Gran elekk rojo"] = {
65637,
},
["Sable de la luna presto"] = {
65638,
},
["Halcón zancudo rojo presto"] = {
65639,
},
["Corcel gris presto"] = {
65640,
},
["Gran kodo dorado"] = {
65641,
},
["Turbozancudo"] = {
65642,
},
["Carnero violeta presto"] = {
65643,
},
["Raptor morado presto"] = {
65644,
},
["Caballo de guerra esquelético blanco"] = {
65645,
},
["Lobo burdeos presto"] = {
65646,
},
["Combustible de guerra azul"] = {
65673,
},
["Guerra-bot"] = {
65682,
},
["Combustible de guerra rojo"] = {
65683,
},
["Esencia de la Luz"] = {
220356,
},
["The Last Stand: Quest Complete"] = {
65731,
},
["Rayo de detección de elfos de Jinx"] = {
65739,
},
["Colocar estandarte Sangradientes"] = {
65740,
},
["Senda de Cenarius"] = {
65745,
},
["Invocar guía de Tonga"] = {
65751,
},
["Bola de chicle rosa"] = {
65780,
},
["Piñata ogra"] = {
65783,
},
["Luz desatada"] = {
177264,
334447,
},
["Plantar estandarte de la Horda"] = {
248105,
},
["Plantar cultivo de hongos"] = {
65849,
},
["Luz de luna"] = {
299283,
},
["Gallo mágico"] = {
65917,
},
["Toque de la Luz"] = {
125561,
},
["Invocar can de sangre gilneano"] = {
65953,
},
["Experiencia"] = {
180419,
225517,
255249,
347495,
347496,
347497,
347498,
347499,
357445,
357447,
357448,
362986,
},
["Grunty"] = {
66030,
},
["Lúpulo enano fresco"] = {
66050,
},
["Lúpulo goblin fresco"] = {
66051,
},
["Lúpulo de la Fiesta de la Cerveza fresco"] = {
66052,
},
["Hipogrifo de El Pacto de Plata"] = {
66087,
},
["Dracohalcón Atracasol"] = {
66088,
},
["Corcel Quel'dorei"] = {
66090,
},
["Halcón zancudo Atracasol"] = {
66091,
},
["Vermizo fulgurante"] = {
66096,
},
["Colocar bomba lapa"] = {
66165,
},
["Marioneta macabra"] = {
66175,
},
["Sonar cuerno de señales de pirata"] = {
66204,
},
["Insignia Lobo Gélido"] = {
66214,
},
["Teletransporte a: Torneo Argenta"] = {
66238,
},
["Estandarte del cruzado Argenta"] = {
66241,
},
["Colocar una bomba de seforio"] = {
66268,
},
["Codocad tdampa de daptod"] = {
66280,
},
["Traje de peregrino"] = {
66303,
},
["Sombrero de peregrino"] = {
66304,
},
["Ojo de Zul regio"] = {
66338,
},
["Dar la extremaunción"] = {
66390,
},
["Rolling with my Homies: Summon Hot Rod"] = {
66393,
},
["Ojo de Zul resistente"] = {
66428,
},
["Ojo de Zul liviano"] = {
66429,
},
["Ojo de Zul dentado"] = {
66431,
},
["Piedra de terror intemporal"] = {
66432,
},
["Ojo de Zul fuerte"] = {
66434,
},
["Ojo de Zul brumoso"] = {
66435,
},
["Ojo de Zul de relámpagos"] = {
66439,
},
["Ojo de Zul radiante"] = {
66441,
},
["Ojo de Zul energizado"] = {
66442,
},
["Ojo de Zul destrozado"] = {
66443,
},
["Ojo de Zul turbio"] = {
66445,
},
["Rubí cárdeno luminoso"] = {
66446,
},
["Rubí cárdeno llamativo"] = {
66447,
},
["Rubí cárdeno delicado"] = {
66448,
},
["Rubí cárdeno preciso"] = {
66450,
},
["Ámbar del rey sutil"] = {
66452,
},
["Rubí cárdeno ostentoso"] = {
66453,
},
["Festín generoso"] = {
66476,
66486,
},
["Festín"] = {
290464,
},
["Circón majestuoso sólido"] = {
66497,
},
["Circón majestuoso chispeante"] = {
66498,
},
["Circón majestuoso tormentoso"] = {
66499,
},
["Circón majestuoso rígido"] = {
66501,
},
["Ámbar del rey liso"] = {
66502,
},
["Ámbar del rey místico"] = {
66505,
},
["Ámbar del rey rápido"] = {
66506,
},
["Aporrear tambor"] = {
66512,
},
["Tigre de jade"] = {
66520,
},
["Abrir jaula negra"] = {
66531,
},
["Cohete incendiario"] = {
246445,
273728,
},
["Piedra de terror soberana"] = {
66554,
},
["Piedra de terror purificada"] = {
66556,
},
["Piedra de terror cambiante"] = {
66557,
},
["Piedra de terror del defensor"] = {
66560,
},
["Piedra de terror de guardián"] = {
66561,
},
["Piedra de terror misteriosa"] = {
66562,
},
["Ametrino con inscripciones"] = {
66567,
},
["Ametrino mortal"] = {
66568,
},
["Ametrino pujante"] = {
66569,
},
["Piedra de terror velada"] = {
66570,
},
["Ametrino empecinado"] = {
66571,
},
["Piedra de terror con grabados"] = {
66572,
},
["Piedra de terror destellante"] = {
66573,
},
["Ametrino temerario"] = {
66574,
},
["Piedra de terror de precisión"] = {
66576,
},
["Ametrino de Campeón"] = {
66579,
},
["Ametrino incondicional"] = {
66581,
},
["Ametrino rutilante"] = {
66582,
},
["Ametrino fiero"] = {
66583,
},
["Ametrino diestro"] = {
66584,
},
["Ametrino luciente"] = {
66585,
},
["Ametrino resuelto"] = {
66586,
},
["Invocar al Clamaneblina"] = {
66621,
},
["Cuerno de guerra Kvaldir"] = {
66642,
},
["Mostrar estandarte capturado"] = {
66661,
},
["Colocar una bomba de seforio enorme"] = {
66674,
},
["Bendición de paz"] = {
66719,
},
["Arrojar carnaza"] = {
66741,
},
["Caballo de guerra esquelético ocre"] = {
66846,
},
["Sable del alba rayado"] = {
66847,
},
["Radiancia"] = {
455393,
},
["Destrero Argenta"] = {
66906,
},
["Caballo de guerra Argenta"] = {
67466,
},
["Espumoso"] = {
301975,
},
["Otorgar poni Argenta"] = {
67056,
},
["Toga de velo lunar real"] = {
67064,
67144,
},
["Brazales de velo lunar real"] = {
67065,
67147,
},
["Toga de Merlín"] = {
67066,
67146,
},
["Brazales de zahorí con joyas"] = {
67079,
67145,
},
["Coraza nerubiana embrujada"] = {
67080,
67136,
},
["Brazales de quitina negra"] = {
67081,
67137,
},
["Coraza de dragontina de cruzado"] = {
67082,
67138,
},
["Brazales de dragontina de cruzado"] = {
67083,
67143,
},
["Togas de eclipse lunar"] = {
67084,
67140,
},
["Guardabrazos Sombra Lunar"] = {
67085,
67141,
},
["Caparazón de perdición de Caballero"] = {
67086,
67142,
},
["Brazales de muerte presta"] = {
67087,
67139,
},
["Coraza del Caballero Blanco"] = {
67091,
67130,
},
["Rompepuntas de saronita"] = {
67092,
67131,
},
["Coraza de cuchillas de titanio"] = {
67093,
67132,
},
["Guardamuñecas con pinchos de titanio"] = {
67094,
67133,
},
["Coraza forjada con sol"] = {
67095,
67134,
},
["Brazales forjados con sol"] = {
67096,
67135,
},
["Recoger"] = {
218934,
},
["Soldador láser goblin"] = {
67324,
},
["Vermis de escarcha de Gladiador incansable"] = {
67336,
},
["Recarnificación"] = {
67362,
},
["Exprimir melones"] = {
67402,
},
["Invocar vórtice fatuo"] = {
67410,
},
["Prole flechada"] = {
67413,
},
["Prole descarriada"] = {
67414,
},
["Prole de Gundrak"] = {
67415,
},
["Prole saltarina"] = {
67416,
},
["Prole obsidiana"] = {
67417,
},
["Prole de ravasaurio"] = {
67418,
},
["Prole Tajobuche"] = {
67419,
},
["Prole Razzashi"] = {
67420,
},
["Almete de estupidez de cateto ingenioso de Hobart"] = {
67435,
},
["Invocar vórtice enfurecido"] = {
67501,
},
["Pantera de ónice"] = {
67527,
},
["Restaurar munición"] = {
67538,
},
["Gorro de cocinero"] = {
67556,
},
["Invocar perito goblin"] = {
67569,
},
["Coliseum 5 Tank Trinket"] = {
67653,
},
["Coliseum 5 Healer Trinket"] = {
67667,
},
["Poder esquivo"] = {
71579,
},
["Coliseum 5 CasterTrinket"] = {
67670,
},
["Coliseum 5 Melee Trinket"] = {
67672,
},
["Bombas Kabum"] = {
67682,
},
["Hospitalidad"] = {
67684,
},
["Tácticas defensivas"] = {
67694,
},
["Item - Coliseum 25 Normal Healer Trinket"] = {
67698,
},
["Item - Coliseum 25 Normal Melee Trinket"] = {
67702,
},
["Item - Coliseum 25 Normal Caster Trinket"] = {
67712,
},
["Poder en aumento"] = {
67726,
67740,
},
["Endurecer armadura"] = {
67728,
67742,
153674,
},
["Ofrecer sacrificio"] = {
67733,
},
["Poder volátil"] = {
67736,
67744,
},
["Furia en aumento"] = {
67738,
67747,
},
["Item - Coliseum 25 Heroic Healer Trinket"] = {
67752,
},
["Item - Coliseum 25 Heroic Caster Trinket"] = {
67758,
},
["Item - Coliseum 25 Heroic Melee Trinket"] = {
67771,
},
["Ritual de guerra de Elune"] = {
67785,
},
["Invocar mastín gilneano"] = {
67807,
},
["Jeeves"] = {
67826,
68067,
},
["Colocar huevo de aguilón"] = {
94215,
},
["Plátanos de nitropotasio"] = {
67917,
},
["Invocar Carga arcana"] = {
67922,
},
["Objetivo de tromba de mortero"] = {
67923,
},
["Lanzar a un sacerdote desde el aire"] = {
68007,
},
["Lobo de la Horda presto"] = {
68056,
},
["Corcel de la Alianza presto"] = {
68057,
},
["Disfraz de naga"] = {
68167,
},
["Golpe atronador"] = {
68163,
},
["Slitherblade Trident Aura"] = {
68171,
},
["Slitherblade Staff Aura"] = {
68181,
},
["Caballo de guerra blanco de cruzado"] = {
68187,
},
["Caballo de guerra negro de cruzado"] = {
68188,
},
["Crear tablilla de Neptulon"] = {
68201,
},
["Segador de malas hierbas"] = {
68211,
},
["Lágrima de pesadilla"] = {
68253,
},
["KTC Fotoflash"] = {
68280,
},
["Infestación de sanguijuelas"] = {
68290,
},
["Invocar brebaje de kodo"] = {
68304,
},
["Lentes focales infrarrojas"] = {
69303,
77396,
78049,
},
["Llevar seforio enorme"] = {
68377,
},
["¡Esponjoso!"] = {
68413,
},
["Wrapping Paper - Dummy Spell"] = {
68417,
},
["Empty Wrapper - Dummy Spell"] = {
68418,
},
["Invocar señor Aguarviente"] = {
68422,
},
["Evasión ebria"] = {
68443,
101293,
127967,
},
["Destruir reliquias profanadas"] = {
68490,
},
["Dominar al demonio"] = {
68524,
213463,
},
["Perfume inmune"] = {
68529,
},
["Colonia inmune"] = {
68530,
},
["Sombrero de zahorí deslucido"] = {
68531,
},
["Paquete propulsor"] = {
68645,
73077,
77814,
},
["Llamar a mastines de ataque"] = {
68682,
},
["Cometa colmillarr"] = {
68767,
},
["Semental blanco pequeño"] = {
68768,
},
["Raptor de marfil pequeño"] = {
68769,
},
["Invocar tronadora restituida"] = {
68787,
},
["Cachorro de tigre espectral"] = {
68810,
},
["Almas gemebundas"] = {
242609,
},
["Invocar elfo de la noche mohicano"] = {
68887,
},
["Vástago de Onyxia"] = {
69002,
},
["Tromba explosiva"] = {
432333,
433361,
},
["Disfraz de embajador"] = {
69054,
},
["Cementerio de púas osarias"] = {
273088,
},
["Lente de congelación 16 criomática"] = {
69230,
},
["Abrir jaula Crepuscular"] = {
69217,
},
["Bengala del Escuadrón Gob"] = {
69310,
},
["Invocar espíritu de águila"] = {
69340,
},
["Barca del amor"] = {
227150,
},
["Draco de Onyxia"] = {
69395,
},
["Invocar tronadora reforzada"] = {
69419,
},
["Corazón de Arkkoroc"] = {
69437,
},
["Pringue de perfume"] = {
69445,
},
["Cachorro de can del Núcleo"] = {
69452,
},
["Calmar a espíritu de tierra"] = {
69453,
},
["Muestra de chocolate"] = {
69489,
},
["Coleccionista de talismanes"] = {
69510,
},
["Crear pulsera de talismanes preciosos"] = {
69531,
},
["Prole de grifo"] = {
69535,
},
["Cachorro de jinete del viento"] = {
69536,
},
["Tigre zipao"] = {
69539,
},
["Monje pandaren"] = {
69541,
},
["Pringue de colonia"] = {
69563,
},
["Tirar lanza"] = {
71466,
},
["Lanzar agua"] = {
401112,
},
["Invocar sacerdote del aire"] = {
69624,
},
["Reclamar propiedad en la playa"] = {
69648,
},
["Brea ardiente"] = {
71030,
},
["Mini K.T."] = {
69677,
},
["GCS"] = {
69743,
},
["Generador de campo de sigilo"] = {
69744,
},
["Distintivo de mención de los Hijos de Hodir"] = {
69757,
},
["Crear fuegos artificiales morados perpetuos"] = {
69773,
},
["Crear ídolo de ogro tallado"] = {
69777,
},
["Reforjar Quel'Delar"] = {
69838,
},
["Sanar montaraz herido"] = {
69855,
},
["Estandarte de Koroth robado"] = {
69858,
},
["Lanzar artefacto de valor incalculable"] = {
434661,
},
["Templar Quel'Delar"] = {
69922,
},
["Invocar guijarro de basalto"] = {
69947,
},
["Luminosidad"] = {
429007,
444109,
},
["Coacción de Quel'Delar"] = {
70013,
},
["Soplar cuerno de desafío"] = {
70155,
},
["Análisis de fragancia en el aire"] = {
70192,
},
["Perfume \"VICTORIA\""] = {
70233,
},
["Perfume \"Encantadora\""] = {
70234,
},
["Perfume \"Para siempre\""] = {
70235,
},
["Colonia \"Bravura\""] = {
70242,
},
["Colonia \"INCONDICIONAL\""] = {
70243,
},
["Colonia \"Hechicería\""] = {
70244,
},
["Invisibilidad de Tuerceganzúas"] = {
70287,
},
["Cajasesos"] = {
70313,
},
["Cinta de Precioso"] = {
72968,
},
["Semillas reconfortantes"] = {
70458,
},
["Rituales funerarios"] = {
70476,
},
["Limpiar Quel'Delar"] = {
70477,
70548,
},
["Kaja'Cola"] = {
70478,
201134,
},
["Leotardos de tejido de muerte"] = {
70550,
},
["Botas de Escarcha letal"] = {
70551,
},
["Leotardos de tejido de luz"] = {
70552,
},
["Sandalias de Consagración"] = {
70553,
},
["Ataduras de naturaleza desatada"] = {
70554,
},
["Botas Cenarion benditas"] = {
70555,
},
["Leotardos natoespada"] = {
70556,
},
["Escarpines de Muerte inminente"] = {
70557,
},
["Leotardos imbuidos de relámpago"] = {
70558,
},
["Botas de alma terrestre"] = {
70559,
},
["Musleras partehuesos dracónicas"] = {
70560,
},
["Botines de firmeza de roca"] = {
70561,
},
["Quijotes de acero puro"] = {
70562,
},
["Protectores de la vida"] = {
70563,
},
["Quijotes de muerte dolorosa"] = {
70565,
},
["Crujehuesos de hielo infernal"] = {
70566,
},
["Pilares de poder"] = {
70567,
},
["Botas de agitación regia"] = {
70568,
},
["Corazón de caramelo"] = {
70574,
70575,
70576,
70577,
70578,
70579,
70580,
70581,
},
["Venganza de la Luz"] = {
1253867,
1253868,
1253869,
1253870,
},
["Perrito faldero"] = {
70613,
},
["Agitar antorcha"] = {
70631,
424546,
},
["Liberación"] = {
254830,
},
["Tarjeta preciosa"] = {
70771,
70774,
70777,
70779,
},
["Talismán de Belysra"] = {
70797,
},
["Desmembrar"] = {
70813,
},
["Silbato de Garrasangre"] = {
70874,
},
["Escuela de mascotas"] = {
70884,
},
["Disparo de gancho"] = {
70885,
87937,
},
["Cuerda de raptor"] = {
70927,
},
["Cuerno de Tal'doren"] = {
71061,
},
["Rosa preciosa"] = {
71087,
},
["Ansia insaciable"] = {
71168,
},
["Fuegos artificiales teledirigidos"] = {
71170,
},
["Orbe congelado"] = {
361372,
397646,
397710,
397712,
},
["Rompecorazones X-45"] = {
71342,
},
["Capturar semilla de azotador"] = {
71349,
},
["Bonus de experiencia de reliquia +5%"] = {
71354,
},
["Estoque de los patriotas gilneanos"] = {
71388,
},
["Item - Icecrown 25 Emblem Melee Trinket"] = {
71397,
},
["Item - Icecrown 10 Normal Melee Trinket"] = {
71402,
},
["Item - Icecrown Dungeon Melee Trinket"] = {
71404,
},
["Condensador de inquina"] = {
71406,
71545,
},
["Abrir coco"] = {
71421,
},
["+10 de pesca"] = {
71435,
},
["Teletransporte a: Bahía del Botín"] = {
71436,
},
["Item - Icecrown 25 Normal Melee Trinket"] = {
71519,
},
["Item - Icecrown 10 Heroic Melee Trinket"] = {
71540,
},
["Item - Icecrown 25 Heroic Melee Trinket"] = {
71562,
},
["Precisión mortal"] = {
71563,
},
["Item - Icecrown Dungeon Healer Trinket"] = {
71567,
},
["Urgencia"] = {
71568,
},
["Entereza aumentada"] = {
71569,
},
["Item - Icecrown 10 Normal Caster Trinket"] = {
71571,
},
["Item - Icecrown 10 Heroic Caster Trinket"] = {
71573,
},
["Item - Icecrown 10 Normal Tank Trinket"] = {
71576,
},
["Item - Icecrown 10 Heroic Tank Trinket"] = {
71578,
},
["Icecrown - Reputation Ring - Caster Path"] = {
71581,
},
["Item - Icecrown 25 Emblem Healer Trinket"] = {
71585,
},
["Item - Icecrown 25 Normal Caster Trinket 1 Base"] = {
71602,
},
["Item - Icecrown 25 Normal Caster Trinket 2"] = {
71606,
},
["Liberación de Luz"] = {
71607,
71646,
},
["Item - Icecrown 25 Normal Healer Trinket 2"] = {
71611,
},
["Item - Icecrown 25 Normal Tank Trinket 1"] = {
71634,
},
["Égida de Dalaran"] = {
71635,
71638,
},
["Item - Icecrown 25 Heroic Caster Trinket 2"] = {
71637,
},
["Item - Icecrown 25 Heroic Tank Trinket 1"] = {
71640,
},
["Item - Icecrown 25 Heroic Healer Trinket 2"] = {
71642,
},
["Item - Icecrown 25 Heroic Caster Trinket 1 Base"] = {
71645,
},
["Mecatiburón Vapor-X"] = {
71648,
},
["Icecrown - Reputation Ring - Melee Path"] = {
71650,
},
["Icecrown - Reputation Ring - Tank Path"] = {
71653,
},
["Icecrown - Reputation Ring - Healer Path"] = {
71655,
},
["Buscafósiles 3000"] = {
71684,
},
["Pescador"] = {
71692,
},
["Desenterrar hueso de dinosaurio enorme"] = {
71697,
},
["Bomba artesana"] = {
71755,
},
["Lanzar carne"] = {
71775,
},
["Vermis de escarcha de Gladiador colérico"] = {
71810,
},
["Item - Icecrown 25 Normal Ranged Weapon Proc"] = {
71835,
},
["Item - Icecrown 25 Heroic Ranged Weapon Proc"] = {
71836,
},
["Desperdicio tóxico"] = {
71840,
},
["Item - Icecrown 25 Normal Caster Weapon Proc"] = {
71845,
},
["Item - Icecrown 25 Heroic Caster Weapon Proc"] = {
71846,
},
["Item - Icecrown 25 Normal Healer Weapon Proc"] = {
71865,
},
["Item - Icecrown 25 Heroic Healer Weapon Proc"] = {
71868,
},
["Item - Icecrown 25 Normal Tank Weapon Proc"] = {
71871,
},
["Item - Icecrown 25 Heroic Tank Weapon Proc"] = {
71873,
},
["Item - Icecrown 25 Normal Dagger Proc"] = {
71880,
},
["Item - Icecrown 25 Heroic Dagger Proc"] = {
71892,
},
["Ofrenda funeraria"] = {
71898,
},
["Item - Shadowmourne Legendary"] = {
71903,
},
["Poni flotador irresistible"] = {
71914,
},
["Marca de gas visual (morada)"] = {
71947,
},
["Raspar alquitrán pegajoso"] = {
71969,
71978,
},
["Emanaciones inmundas"] = {
71988,
},
["Tormenta de nieve"] = {
278541,
341821,
},
["Colocar fetiche territorial"] = {
72070,
},
["Invencible"] = {
72286,
},
["Item - Icecrown Reputation Ring Melee"] = {
72413,
},
["Item - Icecrown Reputation Ring Tank Trigger"] = {
72415,
},
["Item - Icecrown Reputation Ring Caster Trigger"] = {
72417,
},
["Item - Icecrown Reputation Ring Healer Trigger"] = {
72419,
},
["Infusión de vida"] = {
72424,
},
["Lanzar ron ardiente"] = {
72520,
},
["Llamar a Megs"] = {
72547,
},
["Body And Soul: Yngwie's Body - Master"] = {
72652,
},
["Lanzar trozo de hiena"] = {
72659,
},
["Aroma de sangre"] = {
213887,
277679,
},
["¡Abracadáver!"] = {
72770,
},
["Vencedor Razaescarcha vinculado al hielo"] = {
72807,
},
["Vencedor Razaescarcha bañado en sangre"] = {
72808,
},
["Colocar ofrendas benditas"] = {
72853,
},
["Botas con súper cohetes propulsores"] = {
72891,
},
["Botas cohetes imbuidas con polvo del Rock"] = {
72971,
},
["Disfraz de ogro reformado"] = {
72984,
},
["Botazuca"] = {
73066,
},
["Lanzar bocadito"] = {
73068,
},
["Desplegar Radiageigatrón"] = {
73082,
},
["Correa de múrloc"] = {
73108,
95847,
},
["Zarzarita"] = {
73141,
},
["Vigilancia"] = {
454679,
},
["Cornalina ostentosa"] = {
73224,
},
["Cefirita tormentosa"] = {
73229,
},
["Alicita sutil"] = {
73231,
},
["Piedra nocturna del defensor"] = {
73242,
},
["Piedra nocturna de guardián"] = {
73244,
},
["Piedra nocturna purificada"] = {
73245,
},
["Piedra nocturna reprensiva"] = {
73248,
},
["Grosularia pulida"] = {
73258,
},
["Grosularia con inscripciones"] = {
73260,
},
["Grosularia mortal"] = {
73262,
},
["Grosularia pujante"] = {
73263,
},
["Grosularia fiera"] = {
73264,
},
["Grosularia diestra"] = {
73265,
},
["Grosularia temeraria"] = {
73266,
},
["Grosularia refinada"] = {
73269,
},
["Grosularia cortante"] = {
73271,
},
["Jaspe regio"] = {
73272,
},
["Jaspe liviano"] = {
73273,
},
["Jaspe penetrante"] = {
73275,
},
["Jaspe resistente"] = {
73276,
},
["Jaspe fuerte"] = {
73277,
},
["Jaspe de relámpagos"] = {
73278,
},
["Jaspe zen"] = {
73280,
},
["Colocar vela de señalización"] = {
73287,
},
["Destrero de la muerte carmesí"] = {
73313,
},
["Ilusión Natoescarcha"] = {
73320,
},
["Portal: Dalaran"] = {
73324,
},
["Salto de fe"] = {
384975,
441471,
441472,
},
["Tabardo del Iluminado"] = {
73326,
},
["Lamento de los Altonato"] = {
73331,
},
["Rubí inferno llamativo"] = {
73335,
},
["Rubí inferno delicado"] = {
73336,
},
["Rubí inferno ostentoso"] = {
73337,
},
["Rubí inferno luminoso"] = {
73338,
},
["Rubí inferno preciso"] = {
73339,
},
["Zafiro oceánico sólido"] = {
73340,
},
["Zafiro oceánico chispeante"] = {
73341,
},
["Zafiro oceánico tormentoso"] = {
73343,
},
["Zafiro oceánico rígido"] = {
73344,
},
["Ambarina sutil"] = {
73345,
},
["Ambarina lisa"] = {
73346,
},
["Ambarina mística"] = {
73347,
},
["Ambarina rápida"] = {
73348,
},
["Ambarina fracturada"] = {
73349,
},
["Ojo de demonio soberano"] = {
73350,
},
["Ojo de demonio cambiante"] = {
73351,
},
["Ojo de demonio del defensor"] = {
73352,
},
["Ojo de demonio intemporal"] = {
73353,
},
["Ojo de demonio de guardián"] = {
73354,
},
["Ojo de demonio purificado"] = {
73355,
},
["Ojo de demonio con grabados"] = {
73356,
},
["Ojo de demonio destellante"] = {
73357,
},
["Ojo de demonio reprensivo"] = {
73358,
},
["Ojo de demonio velado"] = {
73359,
},
["Ojo de demonio de precisión"] = {
73360,
},
["Topacio de ascuas pulido"] = {
73361,
},
["Topacio de ascuas resuelto"] = {
73362,
},
["Topacio de ascuas con inscripciones"] = {
73364,
},
["Topacio de ascuas mortal"] = {
73365,
},
["Topacio de ascuas pujante"] = {
73366,
},
["Topacio de ascuas fiero"] = {
73367,
},
["Topacio de ascuas diestro"] = {
73368,
},
["Topacio de ascuas temerario"] = {
73369,
},
["Topacio de ascuas habilidoso"] = {
73370,
},
["Topacio de ascuas adepto"] = {
73371,
},
["Topacio de ascuas refinado"] = {
73372,
},
["Topacio de ascuas sagaz"] = {
73373,
},
["Topacio de ascuas cortante"] = {
73374,
},
["Esmeralda onírica regia"] = {
73375,
},
["Esmeralda onírica liviana"] = {
73376,
},
["Esmeralda onírica dentada"] = {
73377,
},
["Esmeralda onírica penetrante"] = {
73378,
},
["Esmeralda onírica resistente"] = {
73379,
},
["Esmeralda onírica fuerte"] = {
73380,
},
["Esmeralda onírica de relámpagos"] = {
73381,
},
["Esmeralda onírica enjundiosa"] = {
73382,
},
["Esmeralda onírica zen"] = {
73383,
},
["Esmeralda onírica de sensei"] = {
73384,
},
["Ajústales los hierros"] = {
73387,
},
["Ojo de quimera llamativo"] = {
73396,
},
["Ojo de quimera delicado"] = {
73397,
},
["Ojo de quimera ostentoso"] = {
73398,
},
["Ojo de quimera luminoso"] = {
73399,
},
["Ojo de quimera preciso"] = {
73400,
},
["Ojo de quimera sólido"] = {
73401,
},
["Ojo de quimera chispeante"] = {
73402,
},
["Ojo de quimera tormentoso"] = {
73403,
},
["Ojo de quimera rígido"] = {
73404,
},
["Ojo de quimera sutil"] = {
73405,
},
["Ojo de quimera liso"] = {
73406,
},
["Ojo de quimera místico"] = {
73407,
},
["Ojo de quimera rápido"] = {
73408,
},
["Ojo de quimera fracturado"] = {
73409,
},
["Cartera de granadas"] = {
73417,
},
["Domesticar murciumbrío vampírico"] = {
73461,
},
["Domesticar oso pardusco apestado"] = {
73462,
},
["Domesticar nocturácnida sañosa"] = {
73463,
},
["Diamante de espíritu de las Sombras apresurado"] = {
73464,
},
["Diamante de espíritu de las Sombras caótico"] = {
73465,
},
["Diamante de espíritu de las Sombras vigorizante"] = {
73466,
},
["Diamante de espíritu de las Sombras eterno"] = {
73467,
},
["Diamante de espíritu de las Sombras austero"] = {
73468,
},
["Diamante de espíritu de las Sombras refulgente"] = {
73469,
},
["Diamante de espíritu de las Sombras de ascuas"] = {
73470,
},
["Diamante de espíritu de las Sombras revitalizante"] = {
73471,
},
["Diamante de espíritu de las Sombras destructor"] = {
73472,
},
["Diamante de espíritu de las Sombras potente"] = {
73473,
},
["Diamante de espíritu de las Sombras enigmático"] = {
73474,
},
["Diamante de espíritu de las Sombras impasible"] = {
73475,
},
["Diamante de espíritu de las Sombras de desamparo"] = {
73476,
},
["Sortija de espadas"] = {
73498,
},
["Almeja abisal"] = {
73500,
},
["Anillo de elementos enfrentados"] = {
73502,
},
["Cinta de Moebius de elementium"] = {
73503,
},
["Gargantilla de elementium entrelazada"] = {
73504,
},
["Ojo de muchas muertes"] = {
73505,
},
["Guardián de elementium"] = {
73506,
},
["Haz de piedra nocturna"] = {
73507,
},
["Escape de vapor"] = {
452882,
},
["Anillo de destructor de elementium"] = {
73520,
},
["Medallón de elementium broncíneo"] = {
73521,
},
["Rey de los jabalíes"] = {
73522,
},
["Pantera demoníaca"] = {
73549,
},
["Guardián terráneo"] = {
73550,
},
["Serpiente con joyas"] = {
73551,
},
["Búho onírico"] = {
73552,
},
["Bomba de espíritu"] = {
191332,
},
["Kaja'Cola Zero-Uno"] = {
73583,
},
["Polvo estelar"] = {
73619,
229110,
},
["Gafas de sol con bisutería"] = {
73623,
},
["Monóculo zafiro de joyero"] = {
73624,
73626,
},
["Monóculo rubí de joyero"] = {
73625,
},
["Monóculo de ámbar de joyero"] = {
73627,
},
["Recolectar almas"] = {
284447,
},
["Polvo estelar nº. 2"] = {
73667,
},
["Tótem de extracción de veneno"] = {
73673,
},
["Piedra de alma de Bombaumbro"] = {
73702,
},
["Catalejo de Thonk"] = {
73817,
},
["Motivar"] = {
74035,
},
["Icecrown - Reputation Ring - Strength Path"] = {
73961,
},
["Adiestramiento mental"] = {
73984,
},
["Colocar cartel"] = {
74033,
74098,
},
["Incienso ardiente"] = {
74075,
},
["Invocar espíritu de Lo'Gosh"] = {
74475,
},
["Invocar espíritu de Goldrinn"] = {
74474,
},
["Noquear recluta"] = {
74087,
},
["Maestría"] = {
74132,
74226,
74238,
104338,
165485,
165535,
},
["Invocar engendro de Arderos"] = {
74138,
},
["Alimentar a engendro de Arderos"] = {
74142,
},
["Dar discurso"] = {
74148,
74222,
},
["Hacer pompa"] = {
74151,
77825,
},
["Desplegar Robocarnicero"] = {
74175,
},
["Flamanza Crepuscular equipada"] = {
74180,
},
["Aletear"] = {
164862,
},
["Esencia celestial superior"] = {
74186,
},
["Esencia celestial inferior"] = {
74187,
},
["Crear fragmento celestial"] = {
74188,
},
["Vitalidad terránea"] = {
74189,
},
["Estadísticas poderosas"] = {
74191,
},
["Poder inferior"] = {
74192,
},
["Fuerza excepcional"] = {
74212,
104390,
},
["Armadura poderosa"] = {
74214,
},
["Celeridad superior"] = {
74220,
74239,
104407,
104416,
104417,
},
["Cardicanto"] = {
74225,
},
["Torrente de poder"] = {
74242,
},
["Surcar el viento"] = {
74244,
},
["Golpe crítico superior"] = {
74247,
74248,
},
["Estadísticas incomparables"] = {
74250,
},
["Pasos del asesino"] = {
74252,
},
["Corredor de lava"] = {
74253,
},
["Maestría superior"] = {
74255,
},
["Disfraz del culto"] = {
74267,
},
["Sellar portal onírico"] = {
74409,
},
["Capturar alma de Gordok"] = {
74415,
},
["Mensajero del día del Juicio Final"] = {
74491,
},
["Cuero salvaje"] = {
74493,
},
["Alimentar con bayas"] = {
74513,
},
["Crisis de identidad"] = {
74589,
},
["Al rescate"] = {
254276,
},
["Convocar hipogrifo salvaje"] = {
74674,
},
["Convocar fuego fatuo salvaje"] = {
74738,
},
["Convocar antárbol"] = {
74756,
},
["Botella de grog"] = {
75541,
75542,
},
["Subyugar"] = {
74763,
},
["Bomba de pintura"] = {
74797,
},
["Invocar a Verinias"] = {
74804,
},
["Sobretodo de Gnomeregan"] = {
74842,
},
["Hipogrifo llameante"] = {
74856,
},
["Estatua instantánea"] = {
74890,
},
["Armonizar"] = {
74903,
},
["Rinoceronte blanco lanudo"] = {
74918,
},
["Escarchizo gélido"] = {
74932,
},
["Inspiración"] = {
227098,
},
["Marcar"] = {
192411,
},
["¡Ranas fuera!"] = {
74977,
},
["Colocar Tótem Nexo Terrestre modificado"] = {
74994,
},
["Subyugar naga"] = {
75005,
},
["Tambores de guerra de Vol'jin"] = {
75102,
},
["Colocar tótem Garra de piedra modificado"] = {
75089,
},
["Colocar tótem Fuerza de la tierra modificado"] = {
75090,
},
["Colocar tótem Piel de piedra modificado"] = {
75091,
},
["Control del autito chocón azul"] = {
75111,
},
["Robot cohete de cuerda azul"] = {
75134,
},
["Muñeca de trapo azul diminuta"] = {
75135,
},
["Portal etéreo"] = {
75136,
},
["Red de seda de ascuas"] = {
75148,
},
["Hilo de hechizo fantasmal"] = {
75149,
},
["Hilo de hechizo encantado fantasmal"] = {
75150,
75310,
},
["Hilo de hechizo encantado"] = {
75151,
},
["Hilo de hechizo encantado potente"] = {
75152,
75309,
},
["Montar sobre tortuga marina"] = {
75189,
},
["Divisor de llamas"] = {
75206,
},
["Caballito de mar Vashj'ir"] = {
75207,
},
["Vestido de seda de ascuas negro"] = {
75288,
},
["Chistera de la alta sociedad"] = {
75289,
},
["Cinturón de las profundidades"] = {
75298,
},
["Cinturón sin sueños"] = {
75299,
},
["Calzones de pesadillas recompuestas"] = {
75300,
},
["Bombachos soplallamas"] = {
75301,
},
["Pantalones de tejido de fuego sañoso"] = {
75302,
},
["Toga de tejido de fuego sañoso"] = {
75303,
},
["Capucha de tejido de fuego sañoso"] = {
75304,
},
["Toga de seda de ascuas sañosa"] = {
75305,
},
["Capucha de seda de ascuas sañosa"] = {
75306,
},
["Pantalones de seda de ascuas sañosa"] = {
75307,
},
["Bolsa ilusionaria"] = {
75308,
},
["Tsunami"] = {
89183,
},
["Lanza cazadora de Toshe"] = {
75342,
},
["Inflar globo aerostático"] = {
75346,
},
["Pugilismo"] = {
394019,
},
["Cebo de tiburón"] = {
75400,
},
["Convocar"] = {
433115,
},
["Item - Chamber of Aspects 25 Melee Trinket"] = {
75455,
},
["Item - Chamber of Aspects 25 Heroic Melee Trinket"] = {
75457,
},
["Item - Chamber of Aspects 25 Nuker Trinket"] = {
75465,
},
["Item - Chamber of Aspects 25 Heroic Nuker Trinket"] = {
75474,
},
["Item - Chamber of Aspects 25 Tank Trinket"] = {
75475,
},
["Item - Chamber of Aspects 25 Heroic Tank Trinket"] = {
75481,
},
["Ojos crepusculares"] = {
75490,
75495,
},
["Red pegajosa"] = {
341750,
},
["Orgullo de Gnomeregan"] = {
75531,
},
["Orgullo de los Lanza Negra"] = {
75532,
},
["Arenas movedizas"] = {
393985,
},
["Ascendencia de llamas"] = {
75554,
},
["Lanzar orbe acuático"] = {
75564,
},
["Romper magnetita"] = {
75594,
},
["Alfombra voladora helada"] = {
75596,
75597,
},
["Dragón celestial"] = {
75613,
},
["Corcel celestial"] = {
75614,
},
["Escafandra del Barcódromo"] = {
75651,
},
["Drenar esencia"] = {
444401,
},
["Marcar guardia"] = {
75682,
},
["Palanqueta de pirata"] = {
75689,
},
["Sobretodo de los Lanza Negra"] = {
75693,
},
["Semillas de discordia"] = {
75724,
},
["Paquete de cohetes de emergencia"] = {
162896,
},
["Crecimiento desenfrenado"] = {
278515,
},
["Barco fluvial"] = {
76203,
},
["Extracción de químicos de anémona"] = {
75868,
},
["Mini XT"] = {
75906,
},
["Cohete de paseo X-53"] = {
75973,
},
["Florecer"] = {
126605,
176160,
184879,
},
["Aplicar químicos de anémona"] = {
76033,
},
["Herida ardiente"] = {
346279,
},
["Llevando un oso"] = {
76119,
},
["Potencia del fuego"] = {
76139,
},
["Potencia de la tierra"] = {
76142,
},
["Potencia del viento"] = {
76145,
},
["Potencia del agua"] = {
76148,
},
["Hebilla de acero de ébano"] = {
76168,
76439,
},
["Guanteletes de obsidium endurecido"] = {
76180,
},
["Cinturón de obsidium endurecido"] = {
76181,
},
["Botas de obsidium endurecido"] = {
76182,
},
["Furia del lobo"] = {
76201,
97498,
97605,
},
["Invocar tejedor de fuego esmeralda"] = {
76212,
},
["Destruir núcleo"] = {
76241,
},
["Sobrehombros de obsidium endurecido"] = {
76258,
},
["Musleras de obsidium endurecido"] = {
76259,
},
["Yelmo de obsidium endurecido"] = {
76260,
},
["Coraza de obsidium endurecido"] = {
76261,
},
["Brazales de acero rojo"] = {
76262,
},
["Guanteletes de acero rojo"] = {
76263,
},
["Cinturón de acero rojo"] = {
76264,
},
["Botas de acero rojo"] = {
76265,
},
["Sobrehombros de acero rojo"] = {
76266,
},
["Musleras de acero rojo"] = {
76267,
},
["Yelmo de acero rojo"] = {
76269,
},
["Coraza de acero rojo"] = {
76270,
},
["Brazales Tronaforjado"] = {
76280,
},
["Guanteletes Tronaforjado"] = {
76281,
},
["Cinturón Tronaforjado"] = {
76283,
},
["Botas Tronaforjado"] = {
76285,
},
["Sobrehombros Tronaforjado"] = {
76286,
},
["Musleras Tronaforjado"] = {
76287,
},
["Yelmo Tronaforjado"] = {
76288,
},
["Coraza Tronaforjado"] = {
76289,
},
["Escudo de obsidium endurecido"] = {
76291,
},
["Escudo Tronaforjado"] = {
76293,
},
["Pulmoespiral"] = {
76350,
},
["Poner cebo a orca"] = {
76382,
},
["Cuerno de Cenarius"] = {
76421,
},
["Navaja de decapitador"] = {
76433,
},
["Corvo forjado en frío"] = {
76434,
},
["Daga con grabados de fuego"] = {
76435,
},
["Martillo de fuerza de vida"] = {
76436,
},
["Verdugo de obsidium"] = {
76437,
},
["Llave esqueleto de obsidium"] = {
76438,
94574,
},
["Punta de escudo de pirium"] = {
76440,
92437,
},
["Punta de escudo de elementium"] = {
76441,
92433,
},
["Cadena de pirium"] = {
76442,
93448,
},
["Camisote de elementium endurecido"] = {
76443,
},
["Faja de elementium endurecido"] = {
76444,
},
["Placamuerte de elementium"] = {
76445,
},
["Faja de dolor de elementium"] = {
76446,
},
["Coselete de elementium ligero"] = {
76447,
},
["Cinturón de elementium ligero"] = {
76448,
},
["Hoja de hechizo de elementium"] = {
76449,
},
["Martillo de elementium"] = {
76450,
},
["Arma de asta de elementium"] = {
76451,
},
["Partehuesos de elementium"] = {
76452,
},
["Faca de elementium"] = {
76453,
},
["Guardatierra de elementium"] = {
76454,
},
["Escudo de tormenta de elementium"] = {
76455,
},
["Brazales de pirium sañoso"] = {
76456,
},
["Guanteletes de pirium sañoso"] = {
76457,
},
["Cinturón de pirium sañoso"] = {
76458,
},
["Botas de pirium sañoso"] = {
76459,
},
["Sobrehombros de pirium sañoso"] = {
76461,
},
["Musleras de pirium sañoso"] = {
76462,
},
["Yelmo de pirium sañoso"] = {
76463,
},
["Coraza de pirium sañoso"] = {
76464,
},
["Brazales de pirium ornamentado sañoso"] = {
76465,
},
["Guanteletes de pirium ornamentado sañoso"] = {
76466,
},
["Cinturón de pirium ornamentado sañoso"] = {
76467,
},
["Botas de pirium ornamentado sañoso"] = {
76468,
},
["Sobrehombros de pirium ornamentado sañoso"] = {
76469,
},
["Musleras de pirium ornamentado sañoso"] = {
76470,
},
["Yelmo de pirium ornamentado sañoso"] = {
76471,
},
["Coraza de pirium ornamentado sañoso"] = {
76472,
},
["Lanza de filo de obsidium"] = {
76474,
},
["Tesoro falso"] = {
76488,
},
["Crear aperitivo marino encantado"] = {
76536,
},
["Lanzar aperitivo marino"] = {
76550,
},
["Dejar calavera de draco"] = {
76559,
},
["Entrañas de cangrejo"] = {
76581,
},
["Tambores del dios tortuga"] = {
76607,
},
["Crear medallón de La-La"] = {
76644,
},
["Liberar cebo"] = {
76694,
},
["Ofrenda"] = {
76724,
},
["Apertura de jaula de la Horda"] = {
76734,
},
["Llamando a Blaithe"] = {
76759,
},
["Apertura de jaula de la cazadora Illiona"] = {
76762,
},
["Ajustar cadena"] = {
76795,
},
["Palo de alma"] = {
76873,
},
["Disolver mineral"] = {
76958,
},
["Rascador de incendicita"] = {
77020,
},
["Interrumpir ritual"] = {
87026,
87142,
},
["Arrancar armadura"] = {
77231,
},
["Aporrear peltre"] = {
77275,
},
["Hoja de la doncella de batalla Naz'jar"] = {
77292,
},
["Equipo para calcar rudimentario"] = {
77295,
},
["Prisión de Altonato"] = {
77306,
},
["Quemar tótem de constricción"] = {
77314,
},
["Enseña de Pezuña Quebrada"] = {
77327,
},
["Explosivos improvisados"] = {
264955,
468988,
},
["Cohete de señalización"] = {
77346,
},
["Examinando"] = {
214263,
},
["Adivinación"] = {
86382,
},
["Cuchillo de piedra"] = {
77380,
},
["Lanzar piedra"] = {
163085,
185980,
},
["Establecer plataforma petrolífera"] = {
77390,
},
["Una oración por Aviana"] = {
77394,
},
["Colocación de carga de dinamita"] = {
77416,
},
["Recogiendo granito carbonizado"] = {
77420,
},
["Lanzar cajón de armas de la Alianza"] = {
77526,
},
["Ritual de sangre"] = {
187395,
},
["Sobrecargar bomba"] = {
77585,
},
["Silbato de hipogrifo de Thal'darah"] = {
77631,
},
["Ping Bunny"] = {
122816,
},
["Lanzar cuerda"] = {
77664,
398591,
},
["Remolino de fuego"] = {
361451,
397207,
397715,
397717,
431777,
432746,
432748,
432750,
},
["Piedra de aliento"] = {
77671,
},
["Centella de rescate"] = {
77741,
},
["Rugido de estampida"] = {
441497,
441498,
},
["Caparazón de Tortolla"] = {
77770,
},
["Dar runa de retorno"] = {
77819,
},
["Buscar un artefacto"] = {
77821,
},
["Confalón de la Alianza"] = {
77935,
},
["Confalón de la Horda"] = {
77951,
},
["Armando mina terrestre"] = {
77976,
},
["Cebo"] = {
78047,
81945,
},
["Refuerzo para armadura salvaje pesado"] = {
78166,
78437,
},
["Armadura para piernas agostada"] = {
78169,
78419,
},
["Armadura para piernas Crepuscular"] = {
78170,
78420,
},
["Armadura para piernas de dragontina"] = {
78171,
78477,
},
["Armadura para piernas de carboescamas"] = {
78172,
78478,
},
["Trinchar carne"] = {
82563,
},
["Cero absoluto"] = {
334692,
},
["Invocar dispositivo anguilexplosivo"] = {
78277,
78514,
},
["Dominar criatura"] = {
78287,
},
["Azótalos"] = {
78315,
},
["Poder de vudú"] = {
78336,
},
["Soplar cuerno de guerra kóbold"] = {
78341,
},
["Bomba de gas natural"] = {
78348,
},
["Equipo de lucha contra el fuego"] = {
78363,
},
["Tótem de confinamiento de Erunak"] = {
78365,
},
["Capa salvaje"] = {
78380,
},
["Mini thor"] = {
78381,
},
["Brazales tsunami"] = {
78388,
},
["Plantar estandarte de Forjaz"] = {
78395,
},
["Cinturón tsunami"] = {
78396,
},
["Brazales Marca Oscura"] = {
78398,
},
["Guantes Marca Oscura"] = {
78399,
},
["Brazales ligados al aire"] = {
78400,
},
["Guantes ligados al aire"] = {
78401,
},
["Brazales Conchafilada"] = {
78402,
},
["Sobrehombros Conchafilada"] = {
78404,
},
["Capa de escamas endurecidas"] = {
78405,
},
["Guantes tsunami"] = {
78406,
},
["Botas Marca Oscura"] = {
78407,
},
["Botas ligadas al aire"] = {
78408,
},
["Botas Conchafilada"] = {
78409,
},
["Botas tsunami"] = {
78410,
},
["Sobrehombros Marca Oscura"] = {
78411,
},
["Cinturón ligado al aire"] = {
78413,
},
["Guantes Conchafilada"] = {
78414,
},
["Sobrehombros tsunami"] = {
78415,
},
["Cinturón Marca Oscura"] = {
78416,
},
["Sobrehombros ligados al aire"] = {
78417,
},
["Cinturón Conchafilada"] = {
78418,
},
["Coselete tsunami"] = {
78423,
},
["Yelmo Marca Oscura"] = {
78424,
},
["Leotardos ligados al aire"] = {
78425,
},
["Yelmo Conchafilada"] = {
78426,
},
["Leotardos tsunami"] = {
78427,
},
["Coselete Marca Oscura"] = {
78428,
},
["Pechera ligada al aire"] = {
78429,
},
["Leotardos Conchafilada"] = {
78430,
},
["Yelmo tsunami"] = {
78432,
},
["Leotardos Marca Oscura"] = {
78433,
},
["Yelmo ligado al aire"] = {
78434,
},
["Pechera Conchafilada"] = {
78435,
},
["Cuero salvaje pesado"] = {
78436,
},
["Capa de las bestias"] = {
78438,
},
["Capa de guerra"] = {
78439,
},
["Brazales de pellejo de vermis sañoso"] = {
78444,
},
["Cinturón de pellejo de vermis sañoso"] = {
78445,
},
["Brazales de cuero sañoso"] = {
78446,
},
["Guantes de cuero sañoso"] = {
78447,
},
["Brazales de carboescamas sañosas"] = {
78448,
},
["Guantes de carboescamas sañosas"] = {
78449,
},
["Brazales de dragontina sañosa"] = {
78450,
},
["Sobrehombros de dragontina sañosa"] = {
78451,
},
["Guantes de pellejo de vermis sañoso"] = {
78452,
},
["Botas de pellejo de vermis sañoso"] = {
78453,
},
["Botas de cuero sañoso"] = {
78454,
},
["Sobrehombros de cuero sañoso"] = {
78455,
},
["Botas de carboescamas sañosas"] = {
78456,
},
["Cinturón de carboescamas sañosas"] = {
78457,
},
["Botas de dragontina sañosa"] = {
78458,
},
["Guantes de dragontina sañosa"] = {
78459,
},
["Cinturón de susurros nefarios"] = {
78461,
},
["Fajín Cuerotormenta"] = {
78462,
},
["Cinturón de víbora atado"] = {
78463,
},
["Sobrehombros de pellejo de vermis sañoso"] = {
78464,
},
["Pechera de pellejo de vermis sañoso"] = {
78467,
},
["Cinturón de cuero sañoso"] = {
78468,
},
["Yelmo de cuero sañoso"] = {
78469,
},
["Sobrehombros de carboescamas sañosas"] = {
78470,
},
["Pantalones de carboescamas sañosas"] = {
78471,
},
["Cinturón de dragontina sañosa"] = {
78473,
},
["Yelmo de dragontina sañosa"] = {
78474,
},
["Capa afilada"] = {
78475,
},
["Capa de dragontina Crepuscular"] = {
78476,
},
["Pantalones de pellejo de vermis sañoso"] = {
78479,
},
["Yelmo de pellejo de vermis sañoso"] = {
78480,
},
["Pechera de cuero sañoso"] = {
78481,
},
["Pantalones de cuero sañoso"] = {
78482,
},
["Pechera de carboescamas sañosas"] = {
78483,
},
["Yelmo de carboescamas sañosas"] = {
78484,
},
["Pantalones de dragontina sañosa"] = {
78485,
},
["Pechera de dragontina sañosa"] = {
78486,
},
["Coselete de furia de la Naturaleza"] = {
78487,
},
["Peto de asesino"] = {
78488,
},
["Coselete de escamas Crepuscular"] = {
78489,
},
["Túnica de asesino de dragones"] = {
78490,
},
["Bomba de martillo de hierro"] = {
78499,
},
["Extraer aceite"] = {
78547,
},
["Lazo de caballito de mar"] = {
78612,
},
["Aceite Piedraprofunda"] = {
78640,
},
["Detener"] = {
78628,
},
["Mini ave de justa azul"] = {
78683,
},
["Mini ave de justa dorada"] = {
78685,
},
["Poción misteriosa"] = {
78778,
},
["Granada de mano de Saucebotón"] = {
78811,
},
["Surtidor de vómito"] = {
78830,
},
["Flecha explosiva de Enohar"] = {
78838,
},
["Invocar a enfermero goblin"] = {
78922,
},
["Faltriquera de pellejo máculo"] = {
78978,
},
["Pata de acechador nocturno aplastada"] = {
78979,
},
["Pasta de cerebro de estridador"] = {
78980,
},
["Mezcla demoníaca"] = {
78981,
78983,
},
["Vasija demoníaca"] = {
78982,
78984,
},
["Romper trance de Marl"] = {
78985,
},
["Concentración"] = {
78993,
},
["Piedra rúnica armonizada de Vínculo"] = {
79045,
},
["Tótem de encogimiento de Valoren"] = {
79127,
},
["Botas de Bum"] = {
79160,
},
["Gracia del caminaespíritus"] = {
441619,
441620,
},
["Sandbag Visual [DND]"] = {
79252,
},
["Invocar la casa de Lou"] = {
79262,
},
["Invocar figura enigmática"] = {
167449,
},
["Tambores Sañadiente"] = {
79402,
},
["Despertar gólem de la cosecha"] = {
79436,
},
["Ofrecer estofado de los Páramos de Poniente"] = {
79450,
},
["Elixir de fantasma"] = {
79468,
},
["Frasco de piel de acero"] = {
79469,
},
["Frasco de la mente dracónica"] = {
79470,
},
["Frasco de los vientos"] = {
79471,
},
["Frasco de fuerza titánica"] = {
79472,
},
["Elixir de los nagas"] = {
79474,
},
["Armadura terránea"] = {
79475,
},
["Poder volcánico"] = {
79476,
},
["Elixir de la cobra"] = {
79477,
},
["Elixir del interior de la tierra"] = {
79480,
},
["Precisión imposible"] = {
79481,
},
["Controlar Akil'darah"] = {
79500,
},
["Antorcha Tiki"] = {
79513,
},
["Manía sangrienta"] = {
268605,
},
["Lanza"] = {
79572,
},
["Visión del pasado"] = {
79586,
},
["Veneno mortisangre"] = {
79625,
},
["Velocidad poderosa"] = {
79632,
},
["Agilidad Tol'vir"] = {
79633,
},
["Fuerza del gólem"] = {
79634,
},
["Elixir del maestro"] = {
79635,
},
["A Lashtail Hatchling: Summon Questgiver Hatchling"] = {
79648,
},
["Rezón de elementium"] = {
79688,
},
["Proclamación del Anillo de la Tierra"] = {
79715,
},
["Destruir mecanotanque"] = {
79751,
},
["Cegar a centinela"] = {
79781,
},
["Lustrar zapatos"] = {
192930,
},
["Seleccionar"] = {
80101,
},
["Ramita ardiente"] = {
80108,
},
["Calavera Gurubashi"] = {
80114,
},
["Manguera"] = {
430811,
},
["Faltriquera de comida de raptor"] = {
80210,
},
["Cuerno de los ancestros"] = {
80230,
},
["Teletransporte a: Infralar"] = {
80256,
},
["Poción de búsqueda de tesoros"] = {
80263,
},
["Poción de ilusión"] = {
80265,
},
["Machacar cadena"] = {
80351,
},
["Desplazamiento temporal"] = {
299894,
},
["Ilusión"] = {
131784,
},
["Compuesto de enlace explosivo"] = {
80413,
},
["Estudiar"] = {
371146,
375086,
375750,
375805,
375806,
375813,
375819,
375827,
375835,
376061,
376067,
376068,
377674,
377675,
377677,
377678,
377682,
377683,
377684,
377685,
377686,
377688,
384364,
384369,
384370,
384371,
384372,
384373,
384375,
384418,
384421,
384422,
384423,
384424,
384426,
384427,
384428,
384891,
385483,
386533,
386534,
386535,
391591,
392923,
393123,
393125,
393129,
393133,
393135,
393141,
393144,
393153,
393154,
393155,
393156,
393157,
393158,
393159,
393160,
393161,
393162,
393163,
393224,
393225,
393226,
393227,
393228,
393229,
393230,
393231,
393232,
393233,
393234,
393235,
393236,
393237,
393238,
393239,
393240,
393241,
393242,
393243,
393244,
393245,
393328,
394217,
394221,
394222,
394223,
394224,
394225,
394226,
394227,
394228,
394229,
394230,
394232,
394233,
394234,
409559,
409561,
409562,
409563,
409566,
409567,
409568,
409570,
409571,
409573,
409575,
410035,
410036,
410037,
410038,
410039,
410040,
410041,
410042,
410043,
410044,
410045,
410046,
410047,
410048,
410049,
410050,
410051,
410052,
410053,
410054,
410055,
410056,
450698,
450793,
450818,
450819,
450821,
450824,
450827,
450828,
450835,
450836,
450840,
452259,
452260,
453371,
453372,
453440,
453443,
453444,
453447,
453448,
453450,
453452,
453453,
453454,
453455,
453456,
453880,
454023,
454355,
454358,
457715,
457717,
457718,
457719,
457720,
457721,
457722,
457723,
457724,
457725,
457726,
458432,
458477,
458681,
458690,
458719,
458722,
458726,
458728,
458729,
458731,
458733,
458734,
458738,
459885,
459886,
459887,
459888,
459889,
459890,
459891,
459892,
459893,
459894,
459895,
459896,
459897,
459898,
459899,
459900,
459901,
459902,
459903,
459904,
459905,
459906,
459907,
459908,
459909,
459910,
459911,
459912,
459913,
459914,
459915,
459916,
459917,
460234,
460240,
460258,
462138,
462141,
462142,
462143,
462144,
462146,
462902,
462903,
462904,
462905,
462906,
462907,
462908,
462909,
462910,
462911,
462912,
462913,
462914,
462915,
462916,
462917,
463199,
463200,
463201,
463202,
463203,
463204,
463205,
470728,
470729,
470730,
470731,
470732,
470733,
470735,
470736,
470737,
470738,
470739,
1215496,
1218643,
1218644,
1218645,
1218646,
1218647,
1218648,
1218649,
1218650,
1218651,
1218652,
1218653,
1223243,
1223324,
1225342,
1225344,
1225358,
1225644,
1225646,
1225652,
1225655,
1225656,
1225658,
1225660,
1225662,
1225666,
1225667,
1225668,
1225669,
1241733,
1241734,
1241735,
1241736,
1241737,
1241738,
1241739,
1241740,
1241741,
1241742,
1241743,
1241745,
1241747,
1241748,
1241749,
1241751,
1250888,
1251165,
1251166,
1251168,
1251672,
1251673,
1251674,
1251675,
1261784,
1261829,
1263262,
1263265,
1264572,
1264601,
1264602,
1264604,
1264607,
1264608,
1264609,
1264610,
1269210,
1269211,
1269212,
1270530,
1270531,
1270532,
1270533,
1270534,
1270535,
1270536,
1270537,
1270538,
1270539,
1270540,
1280988,
1280992,
1282284,
1282300,
1282301,
1282302,
1282303,
1282304,
1282305,
1282306,
1282307,
1282308,
1282309,
1294335,
1294806,
1294808,
1294809,
1294810,
1294812,
1294813,
1294818,
1294819,
1309200,
1309202,
},
["Compuesto de cristal de jade"] = {
80462,
},
["Ritual de Shadra"] = {
80469,
},
["Elixir centelleante"] = {
134873,
},
["Poción de sanación mítica"] = {
80498,
},
["Invocar compuesto de cristal de jade"] = {
80524,
},
["Cebo de gusano"] = {
80534,
1250232,
},
["Invocar contendiente Gurubashi"] = {
80598,
82594,
},
["Filetear rape real"] = {
80615,
},
["Stonefather's Boon: Stonefather's Banner - Cover"] = {
80670,
},
["Componente de desprendimiento de rocas"] = {
80675,
},
["Controlar ettin"] = {
80704,
},
["Pastel sucio de los Páramos del Poniente"] = {
80760,
},
["Alimentar picovaja adiestrado"] = {
80782,
},
["Cebo de ojo de venado"] = {
80868,
},
["Liberar a Danforth"] = {
80887,
},
["Cuchillo para filetear de Razgar"] = {
80948,
},
["Matar pez piedra dorado"] = {
80962,
},
["Fetiche de Chabal"] = {
80985,
},
["Juego de parches Venaprofunda"] = {
80987,
},
["Convocar dragón feérico"] = {
80989,
},
["Convocar gigante montés salvaje"] = {
80995,
},
["Cueracero"] = {
426512,
},
["Floración"] = {
220184,
},
["Paquete de campo de la Compañía Bravo"] = {
82580,
82587,
},
["Corazón helado"] = {
235592,
288424,
},
["Our Mortal Enemies: Summon Dead-Eye"] = {
81490,
},
["Abriendo cercado de Roca Negra"] = {
81515,
},
["Abrir resguardo de Ilgalar"] = {
81776,
},
["Invocar hipogrifo"] = {
311750,
},
["Update Interactions"] = {
81882,
107829,
161006,
},
["Mira de rayos X gnómica"] = {
81932,
},
["Buscamenazas R19"] = {
81933,
},
["Equipo de retirada de seguro"] = {
81934,
},
["Destruyemundos personal"] = {
81937,
},
["Llamar a Stalvan"] = {
82029,
},
["Tótem de fuego de Minaoro"] = {
82044,
},
["Pipeta de Harris"] = {
82058,
},
["Compañero mecánico sin armas"] = {
82173,
},
["Nube de incienso reconfortante"] = {
82194,
},
["Ingeniero Jr."] = {
82204,
},
["Virotes explosivos"] = {
82207,
},
["Actualizar cambio de fase"] = {
82238,
},
["Golpear cristal resonador"] = {
82260,
},
["Invocar a Emerine"] = {
82269,
},
["Felicidad"] = {
291561,
},
["Fetiche de Maywiki"] = {
82540,
},
["Dragonizo de elementium"] = {
82645,
},
["Teletransportar con error"] = {
82674,
},
["El hacha de hendimiento terrestre"] = {
82747,
},
["Astuto disfraz de planta"] = {
82788,
},
["Feromonas de múrloc potentes"] = {
82799,
},
["Granada de mano"] = {
83108,
},
["Colocar tambor de Dithers"] = {
83176,
},
["Liberar esclavo"] = {
83522,
},
["Evocación dracónica"] = {
83660,
},
["Cajón trogg"] = {
83699,
},
["Llena una bolsa de brotes milagrosos de Verlok"] = {
83792,
},
["Colocar carne de basilisco"] = {
83851,
},
["Interrumpir puerta"] = {
83883,
},
["Liberar pollo de matorral mutante malsano"] = {
83902,
},
["Plantar estandarte del Anillo de la Tierra"] = {
83934,
},
["Refuerzo"] = {
336010,
},
["Llamas bailarinas"] = {
246654,
},
["Liberar gárgola de ébano"] = {
84009,
},
["Llamamiento a las armas"] = {
356684,
364858,
},
["Invocar tótem mermado"] = {
84169,
},
["Baraja de Oficios"] = {
84193,
},
["Glifo de Desvío"] = {
84212,
},
["Ingenuidad gnoma"] = {
84213,
194543,
},
["Garra trepadora"] = {
84263,
},
["Tonel de pólvora"] = {
119033,
},
["Paquexplosivo de seforio volátil"] = {
84340,
},
["Despojador a distancia"] = {
84342,
225762,
},
["Rayo de relaciones"] = {
84343,
},
["Turíbulo sagrado"] = {
84375,
},
["Bendición de Uther"] = {
85752,
},
["Asesino de cartón"] = {
84425,
},
["Cebo giratorio tratado con calor"] = {
95244,
},
["Crear bastón de las estrellas"] = {
84446,
},
["Guijarro"] = {
84492,
243631,
},
["Barril de cerveza explosiva"] = {
84514,
},
["Fanatismo"] = {
278615,
},
["Raptor fosilizado"] = {
84751,
},
["Prole fosilizada"] = {
84752,
},
["Maestría con escudos"] = {
184927,
},
["Artefactos Shu'halo"] = {
84925,
},
["Semilla de Rayne"] = {
84964,
},
["Llamada de victoria"] = {
84966,
92224,
99713,
99740,
102434,
105133,
126679,
},
["Llamada de dominancia"] = {
84968,
92225,
99712,
99741,
102437,
105134,
126683,
},
["Llamada de conquista"] = {
84969,
92226,
99711,
99739,
102441,
105132,
126690,
},
["Oleada de conquista"] = {
85011,
92221,
99718,
99749,
102440,
105136,
126708,
182060,
190028,
},
["Oleada de dominancia"] = {
85024,
92219,
99720,
99743,
102436,
105138,
126706,
182058,
190030,
},
["Oleada de victoria"] = {
85034,
92217,
99722,
99747,
102433,
105140,
126702,
182063,
190029,
},
["Disfraz de cultor de la Muerte"] = {
85141,
},
["Recoger muestra de líquido"] = {
85144,
},
["Enterrar hoja"] = {
85252,
},
["Prueba de la cripta"] = {
85308,
},
["Invocar portal"] = {
389588,
},
["Sorpresa de la caja de regalos de Landro"] = {
85325,
},
["Destruir cuerpo de Thresh'jin"] = {
85327,
},
["Aliento de globo"] = {
91722,
},
["Plantar semilla de rubí"] = {
85389,
},
["Bengala de Alaocaso"] = {
85431,
},
["Bengala de artillería"] = {
85478,
85481,
},
["Invocar hojarasca de extinción"] = {
85551,
},
["Invocar Pozo de Luz Argenta"] = {
85590,
},
["Piedra de hogar de Gidwin"] = {
85609,
},
["Tarot de alquimia"] = {
85621,
85857,
85858,
85859,
85860,
},
["Hamburguesa especial de Yance"] = {
85624,
},
["Vista de zafiro"] = {
85697,
},
["Señal de ataque"] = {
85720,
},
["Invocar Heth'Jatar"] = {
85784,
},
["Baraja de Volcanes"] = {
86043,
},
["Abrir"] = {
229273,
231932,
339586,
355776,
356030,
363810,
368867,
383606,
404574,
421833,
421860,
421862,
465320,
467241,
1313734,
},
["Brisa calmante"] = {
184907,
},
["Baraja de Huracanes"] = {
86217,
},
["Baraja de Terremotos"] = {
86229,
},
["Baraja de Tsunamis"] = {
86241,
},
["Activar baliza de teletransporte"] = {
86264,
},
["Deconstruyendo"] = {
86416,
},
["Explosión de macho cabrío"] = {
86425,
},
["Tormenta de viento"] = {
433256,
433263,
433264,
433265,
},
["El hacha de elementium"] = {
86466,
},
["Agua de vida"] = {
86499,
},
["Babosa de origami"] = {
86644,
89211,
},
["Roca de origami"] = {
86645,
89201,
},
["Alfazaque de origami"] = {
86646,
89188,
},
["Leer proclamación del Rey"] = {
86767,
},
["Energía salvaje"] = {
1225834,
},
["Arrestar cultor"] = {
86839,
87355,
},
["Inscripción de cuarzo irrompible"] = {
86847,
},
["Inscripción de cuarzo irrompible superior"] = {
86854,
},
["Recogiendo"] = {
278104,
},
["Controlador de portal de fuego"] = {
86873,
},
["Inscripción de magnetita cargada"] = {
86898,
},
["Inscripción de magnetita cargada superior"] = {
86899,
},
["Inscripción de piedra dentada"] = {
86900,
},
["Inscripción de piedra dentada superior"] = {
86901,
},
["Inscripción de cristal destrozado"] = {
86909,
},
["Inscripción de cristal destrozado superior"] = {
86907,
},
["Leer diario"] = {
86939,
},
["Ritual de portales"] = {
86986,
87149,
},
["Invocar proyector holográfico"] = {
87020,
},
["Triciclo goblin"] = {
87090,
},
["Turbo triciclo goblin"] = {
87091,
},
["Leer la proclamación del Jefe de Guerra"] = {
87140,
},
["Mitigar fuego"] = {
87250,
161761,
},
["Tiene el cubo de agua"] = {
87268,
},
["Marcado para la recuperación"] = {
87293,
87296,
},
["Cuerno de Ramkahen"] = {
87298,
},
["Mini Alamuerte"] = {
87344,
},
["Codificador de meca-control"] = {
87368,
},
["Crear dispositivo de activación titánico"] = {
87585,
},
["Activar guardián"] = {
87623,
},
["Galleta de la fortuna"] = {
88019,
},
["Festín de dragón a la parrilla"] = {
87643,
88011,
},
["Festín de marisco magnífico"] = {
87644,
88036,
},
["Cebo de plumas"] = {
87646,
88017,
},
["Bebedizo de fuego estelar"] = {
87648,
88045,
},
["Satisfecho"] = {
87649,
},
["Tótem de tormenta"] = {
304673,
},
["Ráfaga de viento"] = {
214812,
},
["Comer el huevo"] = {
87863,
},
["Festín de barbacoa goblin"] = {
87915,
},
["Disparar LPAC"] = {
87996,
},
["Pez de roca al horno"] = {
88003,
},
["Pastel de hígado de basilisco"] = {
88004,
},
["Crocolisco a la cerveza"] = {
88005,
},
["Tónico de nado de Brochargento"] = {
88026,
},
["Trucha de montaña a la parrilla"] = {
88012,
},
["Galleta de chocolate"] = {
88013,
},
["Crocolisco gratinado"] = {
88014,
},
["Cola de sabiola deliciosa"] = {
88016,
},
["Fritura de pescado"] = {
88018,
},
["Dragón a la parrilla"] = {
88020,
},
["Sopa de marisco suculenta"] = {
88021,
},
["Licor de las Tierras Altas"] = {
88022,
},
["Filete de lavesco"] = {
88024,
},
["Sopa minestrone de lavesco"] = {
88025,
},
["Rondador medio frito"] = {
88028,
},
["Almuerzo de rondador"] = {
88030,
},
["Pezfango con salsa de champiñones"] = {
88031,
},
["Lebistes escabechado"] = {
88033,
},
["Sushi de panzanegra"] = {
88034,
},
["Ojo salado"] = {
88035,
},
["Cangrejo sazonado"] = {
88037,
},
["Cabeza de sabiola cortada"] = {
88039,
},
["Pincho de anguila"] = {
88042,
},
["Té helado Isla Sur"] = {
88044,
},
["Tortuga al horno tierna"] = {
88046,
},
["Potaje de crestablanca"] = {
88047,
},
["Limpieza"] = {
303509,
355046,
},
["Uniforme de soldado reformado"] = {
88236,
},
["Lanzar miel"] = {
88254,
},
["Crear tripetricina Crepuscular"] = {
88259,
},
["Saco de diablillo encantado"] = {
88354,
},
["Draco de piedra volcánico"] = {
88331,
},
["Draco del viento del Este"] = {
88335,
},
["Teletransporte a: Tol Barad"] = {
89597,
89598,
},
["Llenar petaca de horno"] = {
88418,
},
["Recolector de chatarra magnetizado"] = {
88434,
},
["Desplazado"] = {
88438,
170295,
170298,
},
["Criocañón E-lado"] = {
88452,
},
["Freezing the Pipes: I-Scream Cryocannon Backpack"] = {
88454,
},
["Cosechar"] = {
474631,
},
["Tripeticina consagrada"] = {
88547,
},
["Abrir cofre de caravana Crepuscular"] = {
88553,
},
["Quemar heno"] = {
88646,
},
["Tajo de Tichondrius"] = {
88697,
},
["Herbuflaje"] = {
88728,
},
["Draco de piedra fosforescente"] = {
88718,
},
["Draco del viento del Oeste"] = {
88741,
},
["Draco del viento del Norte"] = {
88742,
},
["Draco del viento del Sur"] = {
88744,
},
["Draco de piedra vítreo"] = {
88746,
},
["Champiñón salvaje"] = {
361724,
},
["Camello marrón de montar"] = {
88748,
},
["Camello de montar canela"] = {
88749,
},
["Camello de montar gris"] = {
88750,
},
["Disfraz del Baluarte"] = {
88796,
},
["Drenar veneno"] = {
88882,
},
["Anzuelos de cazavermis"] = {
88914,
},
["Nulificador elemental"] = {
88928,
},
["Reino espiritual"] = {
188023,
},
["Luz purificadora"] = {
88983,
},
["Fénix oscuro"] = {
88990,
},
["Llama materna"] = {
89008,
},
["Prole de fénix oscuro"] = {
89039,
},
["Lágrima de Alexstrasza"] = {
89040,
},
["Reflector de Tol Barad"] = {
89054,
},
["Poción de sanación de Baradin"] = {
89078,
},
["Poción de maná de Baradin"] = {
89083,
},
["Volcán"] = {
89088,
},
["Pala"] = {
89089,
},
["7ª ranura del banco de hermandad"] = {
89145,
},
["8ª ranura del banco de hermandad"] = {
89146,
},
["Venda de Morapecado"] = {
89151,
},
["Terremoto poderoso"] = {
89181,
},
["Disfraz de Roca Negra"] = {
89261,
},
["Mostrar etiqueta de oreja"] = {
89297,
},
["Orbe de las estrellas"] = {
89314,
},
["Restaurar vitela"] = {
89375,
},
["Llenar vial"] = {
89402,
385010,
427351,
427628,
427630,
427631,
427632,
427633,
},
["Agua de la Poza de la Luna"] = {
89406,
},
["¡Marra!"] = {
89431,
},
["Púa de escórpido afilada"] = {
89447,
},
["Gaviota de Monrojo"] = {
89472,
},
["Cuerno de los clamadores"] = {
89477,
},
["Confalón de batalla de hermandad"] = {
89479,
90626,
90628,
90631,
90632,
90633,
},
["Derribadracos cargado a hombros"] = {
89557,
},
["Cayada de disciplina Roca Negra"] = {
89562,
},
["Venda de Tol Barad"] = {
89595,
},
["Invocar arco iris"] = {
89622,
132610,
},
["Gran Papá"] = {
89637,
},
["Cachorro de armadillo"] = {
89670,
},
["Vela encendida"] = {
1280853,
1281709,
},
["Recoger espécimen"] = {
89752,
},
["Serrahuargos"] = {
89776,
},
["Quemar libro Crepuscular"] = {
89777,
},
["Fragmento de meteorito"] = {
245729,
265353,
},
["Megabengala"] = {
89809,
},
["Vara de Helcular"] = {
89821,
},
["Agarrar globo de aceite"] = {
89822,
},
["Engrasar trituradora"] = {
89828,
},
["Mención de honor de los celadores de Baradin"] = {
89835,
},
["Mención de honor del Mando de Grito Infernal"] = {
89836,
},
["Aliento de Cenarius"] = {
89914,
},
["Indomable"] = {
108007,
109785,
109786,
},
["Llama de el Vuelo Rojo"] = {
90079,
},
["Capturar fuego fatuo"] = {
90114,
90156,
},
["Embozo de los creadores"] = {
90139,
},
["Send Event 27246"] = {
90283,
},
["Liberar guardia de fuego"] = {
90292,
},
["Destruir arma"] = {
90332,
},
["Envenenar suministros de grano"] = {
90417,
},
["Olas impetuosas"] = {
278713,
},
["Gnomo de relojería"] = {
90523,
},
["Rey dorado"] = {
90621,
},
["Vulpix"] = {
90637,
},
["Bendición de Nochealba"] = {
90679,
},
["Confalón de batalla de los celadores de Baradin"] = {
90687,
},
["Confalón de batalla del Mando de Grito Infernal"] = {
90688,
},
["Flecha mental"] = {
90842,
},
["Item - Proc Spell Power"] = {
90848,
90897,
90990,
90993,
91048,
},
["Item - Stacking Spell Power"] = {
90855,
},
["Llamada de alma en pena"] = {
90976,
},
["Item - Proc Haste Rating"] = {
90886,
91142,
91822,
92044,
92125,
92343,
92350,
},
["Reloj de arena de brujería"] = {
90888,
},
["Furia de los terráneos"] = {
90889,
},
["Item - Proc Crit Rating"] = {
90892,
92054,
92127,
92353,
144202,
},
["Beso de la muerte"] = {
336133,
},
["Zarcillos de oscuridad"] = {
90899,
},
["Item - Proc Stacking Spell Power"] = {
90943,
91031,
92326,
},
["Vientos de los muertos"] = {
90986,
},
["Llegada de los Naaru"] = {
91752,
},
["Crescendo de sufrimiento"] = {
91003,
},
["Canto de aflicción"] = {
90998,
},
["Item - Proc Spell Power On Dmg"] = {
91011,
92319,
},
["Poder de almas"] = {
91019,
},
["Item - Proc Mastery"] = {
91025,
92322,
},
["Juicio del corazón"] = {
91041,
92328,
},
["Invocar a Mau'ari"] = {
91073,
},
["Item - Proc Wandering DoT"] = {
91080,
},
["Colocar arma nuclear de bolsillo goblin"] = {
91085,
},
["Leviatán"] = {
91135,
179830,
},
["Sabiduría del leviatán"] = {
91136,
},
["Item - Proc Versatility On Crit"] = {
91137,
},
["Lágrimas purificadoras"] = {
91140,
},
["Cantolluvia"] = {
91144,
},
["Item - Proc Versatility"] = {
91148,
91150,
91186,
92333,
146316,
},
["Alma expansiva"] = {
91155,
},
["Item - Proc Intellect"] = {
91193,
126268,
138896,
146183,
},
["La hija del tabernero"] = {
94719,
},
["Alma ardiente"] = {
337547,
},
["Distintivo de valor Ramkahen"] = {
91290,
},
["Cáscara de huevo"] = {
91296,
91308,
},
["Item - Proc Stacking Versatility"] = {
91321,
92330,
},
["Punto ciego"] = {
91322,
92331,
},
["Levantamiento de pesos"] = {
91336,
},
["Item - Proc Stacking Strength"] = {
91339,
91811,
138758,
},
["Bendición del cazamareas"] = {
91340,
},
["Araña de esquisto diminuta"] = {
91343,
},
["¡Batalla!"] = {
91344,
},
["Favorecido"] = {
91345,
},
["Polarización"] = {
91351,
91352,
},
["Item - Proc Haste On Crit"] = {
91353,
92056,
},
["Item - Proc Strength"] = {
91361,
91817,
92346,
126583,
138701,
138871,
146247,
146251,
148901,
},
["Alentado"] = {
91365,
},
["Item - Proc Strength On Crit"] = {
91366,
91369,
},
["Destreza de batalla"] = {
91374,
91376,
},
["Ofrecer agua"] = {
91400,
},
["Finalización"] = {
340089,
},
["Sobrecarga de tótem"] = {
91647,
},
["Fuente de conocimiento"] = {
91743,
},
["Elevar campanilla"] = {
91749,
},
["Recibir la Bendición del dios antiguo"] = {
91754,
},
["Susurro"] = {
91756,
},
["Aguantar la transformación"] = {
91760,
},
["Forma de fuego fatuo"] = {
91771,
},
["Colocar explosivos de Cierrasílex"] = {
91787,
},
["Emoción de la victoria"] = {
91828,
},
["Item - Proc Stacking Activator (5)"] = {
91833,
},
["Furia forjada"] = {
91836,
},
["Colocar bengala de señalización"] = {
91957,
},
["Colocar explosivos de Tictac"] = {
91976,
},
["Cancelar aura de trampa"] = {
92028,
},
["Poder de enfoque"] = {
92045,
},
["Última llave"] = {
92093,
},
["Item - Proc Agility"] = {
92070,
126552,
138700,
146309,
146311,
148895,
148904,
},
["Liviano"] = {
92071,
},
["Gracia"] = {
92090,
},
["Item - Proc Stacking Agility"] = {
92086,
92105,
138757,
},
["Gracia del Heraldo"] = {
92088,
},
["Item - Proc Agility On Crit"] = {
92095,
92097,
},
["Pensamiento veloz"] = {
92098,
92099,
},
["Item - Proc Increased Attack Power"] = {
92114,
},
["Enigma"] = {
92123,
},
["Tajo ígneo"] = {
1249338,
},
["Tormenta de escarabajos"] = {
92146,
},
["Tanque de batalla qiraji ultramarino"] = {
92155,
},
["Mentalmente preparado"] = {
92162,
},
["Item - Proc Mastery Rating"] = {
92164,
95878,
144204,
},
["Caparazón endurecido"] = {
129787,
},
["Gran fortaleza"] = {
92172,
},
["Adaptación carcinizada"] = {
92175,
},
["Blindaje de plomo"] = {
92185,
},
["Item - Proc Armor"] = {
92180,
126237,
126534,
},
["Entereza increíble"] = {
92186,
92187,
1256126,
},
["Maestro del acero"] = {
92199,
92200,
},
["Duelista"] = {
92207,
},
["Item - Proc Dodge"] = {
92209,
},
["Memoria de invencibilidad"] = {
92213,
92357,
},
["Imagen de inmortalidad"] = {
92222,
},
["Corcel espectral"] = {
92231,
},
["Item - Proc Dodge Below 35%"] = {
92234,
},
["Item - Proc Mastery Below 35%"] = {
92236,
92356,
},
["Cinta explosiva"] = {
92245,
},
["Item - Collecting Mana"] = {
92272,
},
["Poni flotador de emergencia"] = {
92317,
},
["Invocar lacayo caído"] = {
92336,
},
["Invocar bruto caído"] = {
92337,
},
["Paje de hermandad"] = {
92395,
92396,
},
["Heraldo de hermandad"] = {
92397,
92398,
},
["Explosión de vida"] = {
277667,
},
["Caldera de batalla"] = {
92643,
92649,
},
["Caldera de batalla grande"] = {
92688,
92712,
},
["Frasco de batalla"] = {
92679,
},
["Colocar tictac de Ricket"] = {
92786,
},
["Espiando"] = {
442490,
},
["Sombrero elegante de Burgy Corazón Negro"] = {
93095,
},
["Abrazo de la Luz"] = {
95216,
},
["Fuerza del molino de viento"] = {
93225,
},
["Aliento moribundo"] = {
93229,
},
["Cuerno del traidor"] = {
93248,
},
["Draco de arenisca"] = {
93326,
},
["Sepultar"] = {
463196,
},
["Vial de las arenas"] = {
93328,
},
["Campeón de Ramkahen"] = {
93337,
},
["Campeón de El Anillo de la Tierra"] = {
93339,
},
["Campeón de los Guardianes de Hyjal"] = {
93341,
},
["Campeón de Therazane"] = {
93347,
},
["Campeón del Clan Martillo Salvaje"] = {
93368,
},
["Cerrar teseracto"] = {
93392,
},
["Update Zone Auras"] = {
93425,
344479,
},
["Volver a Haleh"] = {
93445,
},
["Mini XT de Landro"] = {
93624,
},
["Ejecución pospuesta"] = {
96988,
97145,
},
["Arenas del tiempo"] = {
225124,
246822,
246874,
},
["Draco jaspeado"] = {
93623,
},
["Hoguera macabra"] = {
93636,
},
["Aniquilador Kor'kron"] = {
93644,
},
["Sr. Oruga"] = {
93739,
},
["Felicitación de ñoño"] = {
93749,
},
["Cercado de pigmeos de Sullah"] = {
93753,
},
["Cebo de hiena"] = {
93770,
},
["Ajustar punto de vista"] = {
93773,
},
["Pilar"] = {
93791,
},
["Campeón de Ventormenta"] = {
93795,
},
["Campeón de Forjaz"] = {
93805,
},
["Campeón de Darnassus"] = {
93806,
},
["Generador de arco iris"] = {
203534,
},
["Campeón de El Exodar"] = {
93811,
},
["Moscallama diminuta"] = {
93813,
},
["Burbuja"] = {
93815,
},
["Campeón de Gilneas"] = {
93816,
},
["Scooter el caracolillo"] = {
93817,
},
["Lizzy"] = {
93818,
},
["Campeón de Gnomeregan"] = {
93821,
},
["Girasol cantarín"] = {
93823,
},
["Campeón de Orgrimmar"] = {
93825,
},
["Campeón Lanza Negra"] = {
93827,
},
["Campeón de Lunargenta"] = {
93828,
},
["Campeón Pantoque"] = {
93830,
},
["Linterna encantada"] = {
93836,
93841,
},
["Lámpara mágica"] = {
93837,
93843,
},
["Geoda de elementium"] = {
93838,
},
["Update Zone Auras and Phase Shift"] = {
105815,
},
["Dummy Self"] = {
294870,
},
["¡Abejas!"] = {
441135,
},
["Alamurky"] = {
94070,
},
["Campeón del Clan Faucedraco"] = {
94158,
},
["Frasco de agua corriente"] = {
94160,
},
["Encadenar camello"] = {
94428,
},
["Campeón de Entrañas"] = {
94462,
},
["Campeón de Cima del Trueno"] = {
94463,
},
["Condensador electrostático"] = {
94559,
},
["Danza de espadas"] = {
94690,
},
["Rebanatripas de elementium"] = {
94718,
},
["Aplastamentes de elementium forjado"] = {
94732,
},
["Jarabe del Señor del Fuego"] = {
94826,
},
["Disfraz de huevo"] = {
95035,
},
["Vista más allá de la vista"] = {
95061,
},
["Cría de Rhea"] = {
95185,
},
["Reductor de Borlallave"] = {
95227,
},
["+3 en minería"] = {
95521,
},
["Disparo"] = {
262125,
302571,
},
["Increased Fear Break Threshold"] = {
95677,
},
["La noche más profunda"] = {
95678,
127890,
},
["Topacio de ascuas empecinado"] = {
95754,
},
["Topacio de ascuas luciente"] = {
95755,
},
["Topacio de ascuas rutilante"] = {
95756,
},
["Prole de lechúcico lunar"] = {
95786,
95909,
247429,
},
["Mini Ragnaros"] = {
95787,
},
["Limpiador de caramelo"] = {
95853,
},
["Abrir cofre de la Horda sumergido"] = {
95864,
},
["Relámpagos embotellados"] = {
95870,
},
["Imán de meteorito"] = {
95871,
},
["Llamas inmortales"] = {
95872,
},
["Palabras abrasadoras"] = {
95874,
235007,
},
["Corazón encendido"] = {
95875,
},
["Canción de La-La"] = {
95877,
},
["Estómago de devorador"] = {
95879,
},
["Reloj de emisario"] = {
95880,
},
["Regalo de Omarion"] = {
95881,
},
["Mandíbula de infraseñor"] = {
95882,
},
["Cancel See Invis"] = {
99648,
},
["Agente sofocador"] = {
95964,
96022,
},
["Alimentar cachorro de sableinvernal"] = {
95968,
95994,
},
["Invocar cachorro de Cuna del Invierno"] = {
95971,
},
["+12 de pesca"] = {
96043,
},
["Montar juguete de sableinvernal"] = {
96048,
},
["Lanzar juguete de sableinvernal"] = {
96059,
},
["Alimentado"] = {
96087,
123803,
},
["Succionar petróleo"] = {
96107,
},
["Desplegar aparato salvavidas"] = {
96125,
},
["Morronroneo hirviente"] = {
96133,
},
["Aumento de alcance de raíces"] = {
96148,
},
["Cáscara de huevo corrupto"] = {
96173,
},
["Esmeralda onírica intensa"] = {
96226,
},
["Inscripción de intelecto salvaje superior"] = {
96249,
},
["Inscripción de fuerza salvaje superior"] = {
96250,
},
["Inscripción de agilidad salvaje superior"] = {
96251,
},
["Diamante de espíritu de las Sombras ágil"] = {
96255,
},
["Diamante de espíritu de las Sombras resonante"] = {
96256,
},
["Diamante de espíritu de las Sombras ardiente"] = {
96257,
},
["+1 en pesca"] = {
96285,
},
["Sedal reforzado"] = {
96286,
},
["Guardapelo embrujado de Kalytha"] = {
96312,
},
["Piedra de hogar de héroe"] = {
96333,
},
["Piedra de hogar de veterano"] = {
96334,
},
["Summon Firebeak Enabler"] = {
96352,
},
["Riendas a prueba de fuego"] = {
96354,
},
["Raptor Razzashi acorazado"] = {
96491,
},
["Pantera zulian presta"] = {
96499,
},
["Dracohalcón Amani"] = {
96503,
},
["Ojos de serpiente"] = {
275846,
},
["Cachorro de pantera"] = {
96571,
},
["Buscar"] = {
125050,
},
["Mundo de los espíritus"] = {
155161,
},
["Fuego salvaje"] = {
288755,
398872,
432445,
433356,
},
["Lanzar veneno"] = {
196039,
},
["Exanimato de Landro"] = {
96817,
},
["Cachorro sable de la noche"] = {
96819,
},
["Usar paquete de dos cometas de dragón"] = {
96864,
97584,
},
["Fuego enfocado"] = {
278531,
},
["Peso de pluma"] = {
96879,
97117,
},
["Inclinar la balanza"] = {
96880,
},
["Condensador de relámpagos de pulso variable"] = {
96887,
97119,
},
["Hambriento"] = {
96910,
97126,
},
["Caparazón de Tooga"] = {
96919,
},
["Artefacto de Khaz'goroth"] = {
96924,
},
["Bendición de Khaz'goroth"] = {
96934,
97127,
},
["Sino protector"] = {
96947,
97130,
},
["Foco nigromántico"] = {
96963,
97132,
},
["Ojo de Poder llameante"] = {
96967,
97137,
},
["Estabilizador de matriz"] = {
96976,
97138,
},
["Vasija de aceleración"] = {
96981,
97143,
},
["Marca del Señor del Fuego"] = {
97007,
97146,
},
["Quintaesencia ígnea"] = {
97008,
97176,
},
["Semilla petrificada antigua"] = {
97009,
97177,
},
["Esencia de la llama eterna"] = {
97010,
97179,
},
["Bastón de guardián"] = {
97012,
},
["Comer cono de frío"] = {
97020,
97602,
},
["Máscara de elfa de sangre"] = {
97026,
},
["Máscara de elfo de sangre"] = {
97030,
},
["Máscara de draenei hembra"] = {
97033,
},
["Máscara de draenei macho"] = {
97034,
},
["Máscara de enana"] = {
97035,
},
["Máscara de enano"] = {
97054,
},
["Máscara de gnoma"] = {
97055,
},
["Máscara de gnomo"] = {
97056,
},
["Máscara de goblin hembra"] = {
97057,
},
["Máscara de goblin macho"] = {
97058,
},
["Máscara de humana"] = {
97059,
},
["Máscara de humano"] = {
97061,
},
["Máscara de elfa de la noche"] = {
97062,
},
["Máscara de elfo de la noche"] = {
97063,
},
["Máscara de orco hembra"] = {
97096,
},
["Máscara de orco macho"] = {
97097,
},
["Máscara de tauren hembra"] = {
97107,
},
["Máscara de tauren macho"] = {
97108,
},
["Máscara de trol hembra"] = {
97109,
},
["Máscara de trol macho"] = {
97111,
},
["Máscara de no-muerta"] = {
97112,
},
["Máscara de no-muerto"] = {
97113,
},
["Máscara de huargen hembra"] = {
97115,
},
["Máscara de huargen macho"] = {
97116,
},
["Máscara de múrloc hembra"] = {
97150,
},
["Máscara de múrloc macho"] = {
97159,
},
["Máscara de naga hembra"] = {
97162,
},
["Máscara de naga macho"] = {
97163,
},
["Máscara de ogra"] = {
97165,
},
["Máscara de ogro"] = {
97166,
},
["Máscara de mujer vrykul"] = {
97167,
},
["Máscara de hombre vrykul"] = {
97169,
},
["Pluma de la Reina pájaro"] = {
97241,
97324,
},
["Campeón de hermandad"] = {
97340,
97341,
},
["HMC - Test Spell"] = {
97343,
},
["Hipogrifo guardallamas"] = {
97359,
},
["Amarradero de destacamento de guerra"] = {
97394,
},
["Halcón de fuego purasangre"] = {
97493,
},
["Halcón fuego vil"] = {
97501,
},
["Bendición de Aessina"] = {
97517,
},
["Oro de tontos"] = {
97555,
},
["Halcón de fuego corrupto"] = {
97560,
},
["Raptor salvaje"] = {
97581,
},
["Cachorro de Cuna del Invierno"] = {
97638,
},
["Quemado"] = {
303899,
},
["Bálsamo encantado"] = {
97670,
},
["Ojo intemporal"] = {
97708,
},
["Prole de colazote"] = {
97779,
},
["Pistola de bengalas"] = {
230007,
230342,
268951,
},
["[DND] Ring Master"] = {
97866,
},
["Patitas"] = {
98079,
446048,
},
["Lanzar rata"] = {
98181,
},
["Oso de batalla Amani"] = {
98204,
},
["Tiene rata"] = {
98208,
},
["El mal trago"] = {
98261,
},
["Hambre ardiente"] = {
364454,
},
["[DND] Has Direhammer's Boots"] = {
98356,
},
["Cabeza aletazur cortada"] = {
98414,
},
["Cuerno de beber vrykul"] = {
98444,
},
["Atrapado en ámbar"] = {
98445,
},
["Tambor de guerra embrujado"] = {
98447,
},
["Termómetro de Tholo"] = {
98511,
},
["Cría de pterrordáctilo"] = {
98571,
},
["Figurilla vudú"] = {
98587,
},
["Recoger esencia de Ala Abisal"] = {
98592,
},
["Aguijón de indeseadas"] = {
98628,
},
["Huevo de halcón de fuego"] = {
98638,
},
["Caja gorjeante"] = {
98681,
},
["Caballito de mar subyugado"] = {
98718,
},
["Guardián alado"] = {
98727,
},
["Cachorro guardián"] = {
98736,
},
["Corcho de pesca de cristal"] = {
98849,
},
["Anillo de castigador"] = {
98921,
},
["Corazón de fuego"] = {
126260,
},
["Invocar globo verde"] = {
99104,
},
["Llama cauterizante"] = {
405068,
405098,
},
["Invocar globo amarillo"] = {
99159,
},
["Druida de las llamas"] = {
99245,
99246,
},
["Roca fundida"] = {
402380,
402436,
402442,
402449,
},
["Alimentar gusano de seda"] = {
99294,
},
["Destrozar puerta"] = {
313978,
},
["Ofrecer costillas"] = {
99307,
},
["Cocinar costillas"] = {
99309,
},
["Cebo de gusano de cadáver"] = {
99315,
},
["Filetear siluro gigante"] = {
99334,
},
["Restauración crepuscular"] = {
339547,
},
["Exponer quijahierro joven"] = {
99429,
},
["Alimentar a Quejidos"] = {
99431,
},
["Cebo de Grimnur"] = {
99435,
},
["Filetear cavernoso ciego"] = {
99438,
},
["Manoplas de elementium eternas"] = {
99440,
},
["Guanteletes de llamas sagrados"] = {
99441,
},
["Guantes de fuego de dragón"] = {
99443,
},
["Guantes de llamas despiadadas"] = {
99445,
},
["Garras del mal"] = {
99446,
},
["Guantes de la luna celestiales"] = {
99447,
},
["Mandiletes de realidad alterada"] = {
99448,
},
["Mitones infernales de Don Tayo"] = {
99449,
},
["Botas de guerra de señores poderosos"] = {
99452,
},
["Botas reflejadas"] = {
99453,
},
["Botas de elementium forjadas con ascuas"] = {
99454,
},
["Escarpes de escamas terráneos"] = {
99455,
},
["Borceguíes de fuego sofocado"] = {
99456,
},
["Botines del oficio"] = {
99457,
},
["Pisadas etéreas"] = {
99458,
},
["Botos del sueño sin fin"] = {
99459,
},
["Botas de la llama negra"] = {
99460,
},
["Crear cebomática gnómica"] = {
99474,
},
["Ofrecer raciones"] = {
99479,
},
["Abrir piña de Mulgore"] = {
99500,
},
["Lanzar rana"] = {
99508,
},
["Simular presencia de la Alianza"] = {
99511,
},
["Hornear pan de especias de Mulgore"] = {
99512,
},
["Prole Cenarion"] = {
99578,
},
["Lanzalimañas de Cierrasílex"] = {
99623,
100587,
},
["Tajasesos"] = {
99652,
},
["Hoja de hechizo de elementium magistral"] = {
99653,
},
["Martillo de elementium forjado con luz"] = {
99654,
},
["Trasquiladora con filo de elementium"] = {
99655,
},
["Resguardo contra hechizos de pirium"] = {
99656,
},
["Guardiana irrompible"] = {
99657,
},
["Hojamuerte de elementium magistral"] = {
99658,
},
["Silla de champiñón"] = {
99659,
},
["Cosechador del cazador de brujas"] = {
99660,
},
["Osito de Hyjal"] = {
99663,
},
["Azotador carmesí"] = {
99668,
},
["Hora de la cena"] = {
335105,
},
["Llamada de Mylune"] = {
99732,
},
["Hombre de mimbre pequeño"] = {
99767,
},
["Lanzamiento de tronco"] = {
99915,
193346,
203689,
400788,
},
["Traje de calabacino"] = {
99976,
},
["Trampolín"] = {
99985,
},
["Fundir"] = {
393995,
},
["Aura de Animado"] = {
100309,
},
["Familiar felino"] = {
100330,
},
["Corcel de guerra sañoso"] = {
100332,
},
["Lobo de guerra sañoso"] = {
100333,
},
["Canción festiva"] = {
100343,
},
["Comida generosa"] = {
100365,
100374,
100376,
100379,
},
["Invocar Poza de la Luna"] = {
100612,
},
["Enfoque de piroconcha mate"] = {
100463,
},
["Enfoque de riolita mate"] = {
100464,
},
["Enfoque de quitina mate"] = {
100465,
},
["Enfoque de piedra ígnea mate"] = {
100466,
},
["Colocar enfoque de riolita mate"] = {
100475,
},
["Colocar enfoque de piedra ígnea mate"] = {
100488,
},
["Colocar enfoque de quitina mate"] = {
100489,
},
["Colocar enfoque de piroconcha mate"] = {
100491,
},
["Abrir portal de fuego"] = {
100528,
101067,
101068,
101069,
},
["Mini Tarecgosa"] = {
100576,
},
["Cartera de escriba real"] = {
100583,
},
["Bolsa de gemas de seda lujosa"] = {
100585,
},
["Bolsa de minero con triple refuerzo"] = {
100586,
},
["Cajón espeluznante"] = {
100684,
},
["Perforadora de impacto extremo"] = {
100687,
},
["Weapon Pickup Credit"] = {
100706,
},
["Main Hand Weapon Equipped Credit"] = {
100707,
},
["Libranza de honor de Gilneas"] = {
100764,
},
["Libranza de honor Pantoque"] = {
100765,
},
["Coleccionista de trofeos"] = {
100775,
},
["Aura de susurro maestro"] = {
100785,
},
["Aura de susurro maestro II"] = {
100873,
},
["8º aniversario de WoW"] = {
100951,
},
["Poni cervecero"] = {
100959,
},
["Piñones"] = {
100970,
},
["Cólera de Tarecgosa"] = {
101056,
},
["Master Whisper Aura FINAL"] = {
101151,
},
["Guardapelo de Leyara"] = {
101184,
},
["Draco Crepuscular de Gladiador sañoso"] = {
101282,
},
["Kaliri brillante"] = {
101424,
},
["Invocar agua salpicada"] = {
101492,
},
["Pez globo morado"] = {
101493,
},
["Estrella marina arrojadiza"] = {
101498,
},
["Crear estrella marina arrojadiza"] = {
101500,
},
["Golpes cargados"] = {
101515,
},
["Garfa de fuego de Alysrazor"] = {
101542,
},
["Patada del dragón volador"] = {
373231,
397680,
397683,
397686,
},
["Zancaorillas presto"] = {
101573,
},
["Disfrutando de una fresquita"] = {
101582,
},
["Trampolín MII"] = {
101586,
},
["Armadura para piernas de pellejo de draco"] = {
101598,
101599,
},
["Diablurky"] = {
101606,
},
["¡Golpea al gnoll!"] = {
101612,
},
["Efigie de Tarecgosa"] = {
101641,
407555,
},
["Lanzamiento de anillo"] = {
102058,
},
["Mono de la Luna Negra"] = {
101733,
},
["Iolita de Infralar rígida"] = {
101735,
},
["Iolita de Infralar tormentosa"] = {
101740,
},
["Iolita de Infralar chispeante"] = {
101741,
},
["Iolita de Infralar sólida"] = {
101742,
},
["Peridoto élfico brumoso"] = {
101743,
},
["Peridoto élfico penetrante"] = {
101744,
},
["Peridoto élfico de relámpagos"] = {
101745,
},
["Peridoto élfico de sensei"] = {
101746,
},
["Peridoto élfico imbuido"] = {
101747,
},
["Peridoto élfico zen"] = {
101748,
},
["Peridoto élfico equilibrado"] = {
101749,
},
["Peridoto élfico intenso"] = {
101750,
},
["Peridoto élfico turbio"] = {
101751,
},
["Peridoto élfico radiante"] = {
101752,
},
["Peridoto élfico destrozado"] = {
101753,
},
["Peridoto élfico energizado"] = {
101754,
},
["Peridoto élfico dentado"] = {
101755,
},
["Peridoto élfico regio"] = {
101756,
},
["Peridoto élfico fuerte"] = {
101757,
},
["Peridoto élfico liviano"] = {
101758,
},
["Peridoto élfico enjundioso"] = {
101759,
},
["Peridoto élfico resistente"] = {
101760,
},
["Coral de lava mortal"] = {
101761,
},
["Coral de lava artesano"] = {
101762,
},
["Coral de lava pujante"] = {
101763,
},
["Coral de lava con inscripciones"] = {
101764,
},
["Coral de lava pulido"] = {
101765,
},
["Coral de lava resuelto"] = {
101766,
},
["Coral de lava incondicional"] = {
101767,
},
["Coral de lava de Campeón"] = {
101768,
},
["Coral de lava diestro"] = {
101769,
},
["Coral de lava maligno"] = {
101770,
},
["Coral de lava temerario"] = {
101771,
},
["Coral de lava fiero"] = {
101772,
},
["Coral de lava adepto"] = {
101773,
},
["Coral de lava cortante"] = {
101774,
},
["Coral de lava sagaz"] = {
101775,
},
["Coral de lava refinado"] = {
101776,
},
["Coral de lava habilidoso"] = {
101777,
},
["Coral de lava luciente"] = {
101778,
},
["Coral de lava tenue"] = {
101779,
},
["Coral de lava empecinado"] = {
101780,
},
["Coral de lava espléndido"] = {
101781,
},
["Coral de lava rutilante"] = {
101782,
},
["Espinela de sombras destellante"] = {
101783,
},
["Espinela de sombras de precisión"] = {
101784,
},
["Espinela de sombras velada"] = {
101785,
},
["Espinela de sombras reprensiva"] = {
101786,
},
["Espinela de sombras con grabados"] = {
101787,
},
["Espinela de sombras misteriosa"] = {
101788,
},
["Espinela de sombras purificada"] = {
101789,
},
["Espinela de sombras cambiante"] = {
101790,
},
["Espinela de sombras de guardián"] = {
101791,
},
["Espinela de sombras intemporal"] = {
101792,
},
["Espinela de sombras del defensor"] = {
101793,
},
["Espinela de sombras soberana"] = {
101794,
},
["Granate de la reina delicado"] = {
101795,
},
["Granate de la reina preciso"] = {
101796,
},
["Granate de la reina luminoso"] = {
101797,
},
["Granate de la reina ostentoso"] = {
101798,
},
["Granate de la reina llamativo"] = {
101799,
},
["Piedraluz lisa"] = {
101800,
},
["Piedraluz sutil"] = {
101801,
},
["Piedraluz rápida"] = {
101802,
},
["Piedraluz fracturada"] = {
101803,
},
["Piedraluz mística"] = {
101804,
},
["Tomo de descubrimiento"] = {
101805,
},
["Draco Crepuscular de Gladiador implacable"] = {
101821,
},
["Reparar tonque dañado"] = {
101838,
},
["Crear herradura"] = {
101845,
},
["Herrar a Peque"] = {
101847,
},
["Moler hierbas exóticas"] = {
101863,
},
["Inscribir fortuna de Sayge"] = {
101868,
},
["Crear premio de la Luna Negra"] = {
101874,
},
["Sanar a feriante herido"] = {
101883,
},
["Pantalones del ensalmador del mundo"] = {
101920,
},
["Ataduras de temblor de lava"] = {
101921,
},
["Envoltura onírica de la Luz"] = {
101922,
},
["Brazales de poder invicto"] = {
101923,
},
["Ataduras de pirium de maldad purificada"] = {
101924,
},
["Ataduras de destructor imparable"] = {
101925,
},
["Fundamentos de coraje"] = {
101928,
},
["Brazales de redentor de almas"] = {
101929,
},
["Brazales de fuerza destructiva"] = {
101931,
},
["Muñequeras con protección de titanes"] = {
101932,
},
["Leotardos de campeón de la naturaleza"] = {
101933,
},
["Leotardos Muertescama"] = {
101934,
},
["Leotardos Filosombra"] = {
101935,
},
["Leotardos terrestres jironados"] = {
101936,
},
["Brazales de serenidad fluida"] = {
101937,
},
["Guardamuñecas Muertescama del trueno"] = {
101939,
},
["Guardamuñecas Filosombra"] = {
101940,
},
["Brazales del cazador-asesino"] = {
101941,
},
["Globo de la Alianza"] = {
101986,
},
["Mezclar cava de baya lunar"] = {
101988,
},
["Globo de la Horda"] = {
101989,
},
["Levantar estandarte de la Luna Negra"] = {
101992,
},
["Crear estandarte de la Luna Negra"] = {
101993,
},
["Ranas empanadas"] = {
102050,
},
["Cocinar rana crujiente"] = {
102053,
},
["Invocar aire viviente"] = {
106299,
},
["Crea una \"gema\" chispeante"] = {
102221,
},
["Grell gregario"] = {
102317,
},
["¡Marcado!"] = {
264919,
},
["Zancudo del bosque presto"] = {
102346,
},
["Zancudo primaveral presto"] = {
102349,
},
["Periquito presto"] = {
102350,
},
["Escarabajo de arena"] = {
102353,
},
["Traje de ogro mago rojo"] = {
102362,
},
["Sarcófago espurio"] = {
102365,
},
["Cuero de neblina"] = {
102366,
},
["Escupir sidra"] = {
102375,
},
["Camello de montar blanco"] = {
102488,
},
["Hipogrifo corrupto"] = {
102514,
},
["Flecha de tiempo"] = {
102658,
},
["Rosario de la Luz"] = {
102661,
110008,
203691,
},
["Obsequio hediondo"] = {
102663,
109908,
},
["Broche de Varo'then"] = {
102665,
},
["Velo de mentiras"] = {
102666,
},
["Fuerza del coraje"] = {
102775,
},
["Elusión de la serpiente"] = {
102778,
},
["Maestría de vivacidad"] = {
102776,
},
["Agilidad del tigre"] = {
102743,
},
["Celeridad de la mangosta"] = {
102745,
102777,
},
["Espíritu de la sabiduría"] = {
102780,
},
["Intelecto del sabio"] = {
102779,
},
["Corrupción de Alamuerte"] = {
102797,
},
["En el embrollo"] = {
102953,
},
["Tortuga de la Luna Negra"] = {
103074,
},
["Globo de la Luna Negra"] = {
103076,
140218,
},
["Oso bailarín de la Luna Negra"] = {
103081,
},
["Atrae al espíritu del agua"] = {
103116,
},
["Burujo"] = {
103125,
},
["Llenando barrica"] = {
103126,
},
["Caballo de montaña"] = {
103195,
},
["Caballo de montaña presto"] = {
103196,
},
["Invocar dinamita improvisada"] = {
103205,
},
["Update Zone Auras, Phase Shift, and Interactions"] = {
103261,
},
["Activar dispensador de zánganos"] = {
103366,
},
["Tonque de la Luna Negra"] = {
103544,
},
["Zepelín de la Luna Negra"] = {
103549,
},
["Poni de mar"] = {
103588,
},
["Purificado"] = {
310362,
},
["Magigolpe"] = {
109888,
},
["Fuegos artificiales de la Luna Negra"] = {
103740,
},
["Crepúsculo"] = {
243499,
},
["Crear fragmento etéreo"] = {
103850,
},
["Placa de cocción craneal"] = {
103977,
},
["Farol lunar"] = {
104047,
},
["Farol del festival"] = {
104049,
},
["Lanzar veneno de Kiryn"] = {
104238,
},
["Efecto de hierba serenadora"] = {
104244,
},
["Bebida"] = {
172786,
192001,
192128,
201312,
215753,
225738,
227227,
236393,
236817,
236819,
236820,
236823,
236824,
236825,
236826,
236827,
236879,
262568,
274913,
274914,
396919,
396920,
428659,
452382,
452384,
1269919,
1290929,
1291791,
1291831,
1291949,
1291950,
},
["Filete de tigre a la brasa"] = {
104298,
},
["Pescado de Flor Eterna"] = {
104299,
},
["Costillas a la pimienta negra con gambas"] = {
104300,
},
["Zanahorias salteadas"] = {
104301,
},
["Revuelto del valle"] = {
104302,
},
["Tallarines de arroz Niebla Marina"] = {
104303,
},
["Sopa de niebla espiral"] = {
104304,
},
["Tortuga estofada"] = {
104305,
},
["Guiso de pescado mogu"] = {
104306,
},
["Empanadillas de gambas"] = {
104307,
},
["Salmón de espíritu de fuego"] = {
104308,
},
["Sorpresa de cangrejo al vapor"] = {
104309,
},
["Ave silvestre asada"] = {
104310,
},
["Fuente de peces gemelos"] = {
104311,
},
["Rollitos de primavera de Chun Tian"] = {
104312,
},
["Esquivar sublime"] = {
104385,
},
["Superintelecto"] = {
104389,
},
["Superarmadura"] = {
104392,
},
["Estadísticas gloriosas"] = {
104395,
},
["Protección superior"] = {
104401,
},
["Golpe crítico excelente"] = {
104404,
},
["Precisión superior"] = {
104408,
},
["Velocidad borrosa"] = {
104409,
},
["Paso del pandaren"] = {
104414,
},
["Superfuerza"] = {
104419,
},
["Maestría excelente"] = {
104420,
},
["Son del viento"] = {
104425,
},
["Espíritu de jade"] = {
104427,
},
["Fuerza elemental"] = {
104430,
},
["Acero danzante"] = {
104434,
},
["Coloso"] = {
104440,
},
["Canto del río"] = {
104442,
},
["Llamada del sabio espiritual"] = {
104596,
},
["Lanzar botella de espíritus"] = {
104737,
},
["Hoja incrustada"] = {
422303,
},
["Birravil"] = {
104895,
},
["Festín pandaren"] = {
104958,
105190,
},
["Meditar"] = {
104973,
},
["Lazo para pandas rojos"] = {
104962,
},
["Invocar elemental"] = {
267535,
},
["Odio hirviente"] = {
444410,
},
["Cachorro de la Luna Negra"] = {
105122,
},
["Espejo de veramira"] = {
105147,
},
["Gran festín pandaren"] = {
105193,
105194,
},
["Echar un trago"] = {
105222,
},
["Globo verde"] = {
105228,
},
["Globo amarillo"] = {
105229,
},
["Tempestad helada"] = {
278487,
},
["Reata de ranchero"] = {
105355,
},
["Conducto de relámpagos"] = {
275388,
},
["Limpieza de orquídeas"] = {
105383,
},
["Aceite electrificado"] = {
105406,
},
["Colocar trampa"] = {
105447,
189038,
},
["Caja abierta"] = {
105518,
},
["Entregar semillas de loto"] = {
105553,
},
["Piedra de alquimista zen"] = {
105574,
},
["Frasco de alquimista"] = {
105617,
},
["Fetiche chamán"] = {
105633,
},
["Elixir mántide"] = {
105681,
},
["Elixir de hozen loco"] = {
105682,
},
["Elixir de armamento"] = {
105683,
},
["Elixir de los rápidos"] = {
105684,
},
["Elixir de paz"] = {
105685,
},
["Elixir de perfección"] = {
105686,
},
["Elixir de espejos"] = {
105687,
},
["Elixir de monje"] = {
105688,
},
["Frasco de flores primaverales"] = {
105689,
},
["Frasco del sol cálido"] = {
105691,
},
["Frasco de hojas otoñales"] = {
105693,
},
["Frasco de la Tierra"] = {
105694,
},
["Frasco de inclemencia invernal"] = {
105696,
},
["Mordisco de mur"] = {
105697,
},
["Poción de las montañas"] = {
105698,
},
["Poción de enfoque"] = {
105701,
1246673,
},
["Poción del Dragón de Jade"] = {
105702,
},
["Rejuvenecimiento de alquimista"] = {
105704,
},
["Poción de poder mogu"] = {
105706,
},
["Poción Aguaoscura"] = {
105707,
},
["Signal Flare Initialize"] = {
105960,
},
["Lanzar bomba de pesca goblin"] = {
105999,
},
["Grog de Nazgrim"] = {
106243,
},
["Lanzar naba pintada de naranja"] = {
106263,
},
["Li Li's Day Off: Summon Li Li"] = {
106276,
},
["Reuniendo agua fangosa"] = {
106318,
},
["Oscuridad amenazante"] = {
1253327,
},
["Explosión de cerveza"] = {
239177,
},
["Abrazo del Destructor"] = {
107082,
},
["Destrero de Tyrael"] = {
107203,
},
["Succionar energía"] = {
406981,
},
["Rodar"] = {
361138,
427026,
436457,
439082,
},
["Grifo espectral"] = {
107516,
},
["Jinete del viento espectral"] = {
107517,
},
["Diamante primigenio ágil"] = {
107753,
},
["Diamante primigenio austero"] = {
107754,
},
["Diamante primigenio ardiente"] = {
107756,
},
["Diamante primigenio destructivo"] = {
107757,
},
["Diamante primigenio refulgente"] = {
107758,
},
["Diamante primigenio de ascuas"] = {
107759,
},
["Diamante primigenio enigmático"] = {
107760,
},
["Diamante primigenio eterno"] = {
107762,
},
["Diamante primigenio apresurado"] = {
107763,
},
["Diamante primigenio de desamparo"] = {
107764,
},
["Diamante primigenio impasible"] = {
107765,
},
["Diamante primigenio potente"] = {
107766,
},
["Diamante primigenio resonante"] = {
107767,
},
["Diamante primigenio revitalizante"] = {
107768,
},
["Item - Dragon Soul - Proc - Agi Melee 1H Axe"] = {
107786,
},
["Item - Dragon Soul - Proc - Int Versatile Staff"] = {
107805,
},
["Item - Dragon Soul - Proc - Str Melee 2H Sword"] = {
107810,
},
["Item - Dragon Soul - Proc - Agi Ranged Gun"] = {
107822,
},
["Item - Dragon Soul - Proc - Agi Melee Polearm"] = {
107824,
},
["Item - Dragon Soul - Proc - Int Hit Dagger"] = {
107832,
},
["Item - Dragon Soul - Proc - Int Spirit Mace 1H"] = {
107836,
},
["Draco llameante"] = {
107842,
},
["Presagista Crepuscular"] = {
107844,
},
["Fámula de la Protectora"] = {
107845,
},
["Item - Dragon Soul - Proc - Str Tank Sword"] = {
107895,
},
["Ágil"] = {
107947,
109714,
109715,
},
["Poder definitivo"] = {
107948,
109791,
109792,
},
["Fuerza titánica"] = {
107949,
109746,
109747,
},
["Esquivo"] = {
107951,
109778,
109779,
},
["Item - Dragon Soul Stacking Agility Trinket"] = {
107961,
109718,
109720,
},
["Item - Dragon Soul Stacking Healer Trinket"] = {
107963,
109812,
109814,
},
["Item - Dragon Soul Stacking Strength Trinket"] = {
107967,
109749,
109751,
},
["Item - Dragon Soul Stacking Dodge Trinket"] = {
107969,
109781,
109783,
},
["Item - Dragon Soul Stacking Caster Trinket"] = {
107971,
109794,
109796,
},
["Fauce giratoria"] = {
107998,
109753,
109755,
},
["Justo a tiempo"] = {
108002,
109823,
109826,
428803,
},
["Salva de Descarga de las Sombras"] = {
108006,
109799,
109801,
},
["Arpón"] = {
377081,
},
["Enchant Weapon - Ninja (TEST VERSION)"] = {
108115,
},
["Regar plantas"] = {
108129,
},
["Abrazo de Sanguino"] = {
374050,
397268,
397269,
397270,
},
["Pacto oscuro"] = {
441744,
441745,
},
["Desesperación"] = {
202863,
},
["Liberar luchador de polillas"] = {
108811,
},
["Lanzar mantra"] = {
108863,
},
["Espectro"] = {
468317,
},
["Alterar el tiempo"] = {
361147,
397315,
397316,
397317,
},
["Dragonizo pandaren"] = {
109078,
},
["Mira de fatalidad de Lord Bombington"] = {
109086,
},
["Mira de espejo"] = {
109093,
},
["Barril de pólvora del cerrajero"] = {
109094,
},
["Terraburón G91"] = {
124199,
},
["Off Hand Weapon Equipped Credit"] = {
109239,
},
["Máscara de la Duda"] = {
109705,
},
["Item - Dragon Soul - Proc - Str Tank Sword LFR"] = {
109829,
},
["Item - Dragon Soul - Proc - Str Tank Sword Heroic"] = {
109832,
},
["Item - Dragon Soul - Proc - Str Melee 2H Sword LFR"] = {
109839,
},
["Item - Dragon Soul - Proc - Str Melee 2H Sword Heroic"] = {
109841,
},
["Item - Dragon Soul - Proc - Int Versatile Staff LFR"] = {
109843,
},
["Item - Dragon Soul - Proc - Int Versatile Staff Heroic"] = {
109846,
},
["Item - Dragon Soul - Proc - Int Spirit Mace 1H LFR"] = {
109848,
},
["Item - Dragon Soul - Proc - Int Spirit Mace 1H Heroic"] = {
109850,
},
["Item - Dragon Soul - Proc - Int Hit Dagger LFR"] = {
109853,
},
["Item - Dragon Soul - Proc - Int Hit Dagger Heroic"] = {
109855,
},
["Item - Dragon Soul - Proc - Agi Ranged Gun LFR"] = {
109857,
},
["Item - Dragon Soul - Proc - Agi Ranged Gun Heroic"] = {
109859,
},
["Item - Dragon Soul - Proc - Agi Melee Polearm LFR"] = {
109862,
},
["Item - Dragon Soul - Proc - Agi Melee Polearm Heroic"] = {
109865,
},
["Item - Dragon Soul - Proc - Agi Melee 1H Axe LFR"] = {
109866,
},
["Item - Dragon Soul - Proc - Agi Melee 1H Axe Heroic"] = {
109873,
},
["Aguardiente de la Luna Negra"] = {
109933,
185562,
},
["Geoda cristalina"] = {
109946,
},
["Geoda cubierta de elementium"] = {
109947,
},
["Geoda perfecta"] = {
109948,
},
["Descubrir las sombras"] = {
109954,
},
["Maestro luchador de fosa"] = {
109996,
},
["Luchador de fosa"] = {
109995,
},
["Llama de la Atalaya de Zhu"] = {
110027,
},
["Alma de los Aspectos"] = {
110029,
},
["Experimento 12-B"] = {
110039,
},
["Corazón de los Aspectos"] = {
110051,
},
["Aplicar máscara"] = {
110169,
110697,
115092,
},
["Cuerda de seda"] = {
110171,
},
["Resbaladizo"] = {
280619,
},
["Hojas pesadas"] = {
110211,
},
["Semilla misteriosa"] = {
110366,
},
["Crear cepillo de águila pescadora"] = {
110434,
},
["Respiración de róbalo"] = {
110450,
},
["Alimentar prole"] = {
110455,
},
["Crear carne de caparazón salino"] = {
110456,
},
["Lanzar balón"] = {
110557,
},
["Máscara de calavera caprichosa"] = {
110648,
},
["Plantar repollo verde"] = {
111102,
},
["Regadera oxidada"] = {
111108,
251780,
},
["Yugo gélido"] = {
278542,
},
["Muro de hielo"] = {
352278,
397239,
397240,
397241,
},
["Revivir enviado de Villarroca"] = {
111446,
},
["Angustia desatada"] = {
295427,
},
["Portal demoníaco"] = {
113902,
},
["Dar regalo"] = {
1249821,
},
["Comida refrescante"] = {
111842,
},
["Baraja del Tigre"] = {
111860,
},
["Baraja del Buey"] = {
111868,
},
["Baraja de la grulla"] = {
111876,
},
["Baraja del Dragón"] = {
111884,
},
["Fuegos artificiales recogepomas"] = {
111915,
},
["Cielos"] = {
112660,
},
["Festín del halcón"] = {
112792,
},
["Cólera ardiente"] = {
112793,
},
["Ojo de la Legión"] = {
112994,
},
["Lanzar cubo de comida para perros carnosa"] = {
113029,
},
["Inscripción de perla de dragón secreta"] = {
113044,
},
["Inscripción de ala de grulla secreta"] = {
113045,
},
["Inscripción de garra de tigre secreta"] = {
113046,
},
["Inscripción de colmillo de tigre secreta"] = {
113047,
},
["Inscripción de cuerno de buey secreta"] = {
113048,
},
["Porte de cazador de demonios"] = {
113095,
},
["Draco vil"] = {
113120,
},
["Dragón nimbo de jade"] = {
113199,
},
["Combinar restos"] = {
113282,
},
["Dit Da Jow"] = {
113285,
},
["Disipación"] = {
265007,
},
["Destello cegador"] = {
219679,
},
["Colocar fuegos artificiales"] = {
113897,
},
["Estatuilla de quilen"] = {
130486,
},
["Muñeco anatómico"] = {
130505,
},
["Máscara Qu Mo"] = {
114033,
},
["Alga regeneradora"] = {
114060,
},
["Conejo de la Luna Negra"] = {
114090,
},
["Estudiando"] = {
353692,
},
["Colocación de reliquia"] = {
114245,
},
["Llamar a perro"] = {
124927,
},
["Forma de antárbol"] = {
114282,
},
["Energía pura"] = {
114297,
},
["Plantar esporas"] = {
114430,
},
["Curar dolor de estómago"] = {
114450,
},
["La bendición de la arpillera"] = {
128081,
},
["La llama del maestro"] = {
114610,
},
["Incienso de jazmín"] = {
114612,
},
["Incienso de salviargenta"] = {
114619,
127771,
},
["Pócima del bosque"] = {
114648,
},
["New Holy Hand Grenade of the Resistance"] = {
114706,
},
["Aceite profanado"] = {
127563,
},
["Huevo de grulla prístino"] = {
115027,
},
["Llenar de petróleo"] = {
115029,
},
["Forma de montura"] = {
210053,
},
["Viaje herbal de Ling-Ting"] = {
115037,
},
["Kill Credit - Pristine Crane Egg"] = {
115044,
},
["Coraje ardiente"] = {
115079,
},
["Poner huevo"] = {
340188,
},
["Plantar repollo verde orgánico"] = {
115347,
},
["Travesuras"] = {
225761,
},
["Pescar con lanza"] = {
115369,
},
["Colocar explosivos"] = {
115437,
},
["Pulverizador de insectos añoso"] = {
115481,
},
["Barril de explosivos"] = {
115550,
},
["Barrels of Fun: Wear Barrel Visual"] = {
115553,
},
["Abrir grifo de cerveza"] = {
115732,
},
["Sabiduría de los cuatro vientos"] = {
115913,
},
["Bomba de pesca goblin"] = {
116111,
},
["Puños de relámpagos"] = {
124643,
},
["Lanzar semillas de repollo verde"] = {
116356,
},
["Arado maestro"] = {
116357,
},
["Medallón del grillo cantarín"] = {
117652,
},
["Medallón de víbora de la arboleda"] = {
117653,
},
["Medallón de víboris de coral"] = {
117654,
},
["Medallón de Aguardiente"] = {
117655,
},
["Ídolo Brasacielo"] = {
117656,
},
["Emblema Rastroseda"] = {
117657,
},
["Emblema de zapatero diáfano"] = {
117658,
},
["Brotes de vida"] = {
117660,
},
["Ídolo de jade brumoso"] = {
117661,
},
["El plátano de oro"] = {
116484,
},
["Activar trampa Hojarrío"] = {
116500,
},
["Push Daisy Aura"] = {
116684,
},
["Medallón de carroñero"] = {
116763,
},
["Emblema de carroñero"] = {
116764,
},
["Medalla de carroñero"] = {
116765,
},
["Insignia de carroñero"] = {
116766,
},
["Distintivo de carroñero"] = {
116767,
},
["Regaining Honor: Carrying Zhen's Banner"] = {
116800,
},
["Subidón de kafa"] = {
117164,
},
["Casco de inmersión avanzado"] = {
117053,
},
["Dojani Eel Zap"] = {
117434,
},
["Jarabe de sanación pandaren"] = {
117472,
},
["Ídolo Zarpaverde"] = {
117659,
},
["Comer"] = {
213306,
213392,
276030,
},
["Plantar estandarte"] = {
272019,
292178,
375846,
1218068,
},
["Bastión de poder"] = {
287377,
},
["Zancudo acuático azur"] = {
118089,
},
["Incienso de lirio de las nieves"] = {
127772,
},
["Activación"] = {
386198,
},
["Lanzar perla"] = {
118222,
},
["Grandy"] = {
118276,
},
["Colocar tótem de armonía"] = {
118330,
118527,
},
["Espinete"] = {
118414,
},
["Vientos congelantes"] = {
327364,
},
["Ojo malvado"] = {
161940,
},
["Carne en piedra"] = {
127249,
},
["Medallón de encarnación de niebla"] = {
118616,
},
["Medallón de Puntazul"] = {
118617,
},
["Medallón de nutria"] = {
118618,
},
["Medallón de aplastador"] = {
118619,
},
["Medallón de cantante del claro"] = {
118620,
},
["Talla de engendro de seda"] = {
118621,
},
["Emblema de archivista"] = {
118622,
},
["Pluma de pescador de carpas"] = {
118623,
},
["Pluma de punzador del claro"] = {
118624,
},
["Ídolo de cazadora de la jungla"] = {
118625,
},
["Cometa pandaren"] = {
118737,
130985,
},
["Medallón del bosque desvaído"] = {
118762,
},
["Emblema del bosque desvaído"] = {
118763,
},
["Medalla del bosque desvaído"] = {
118764,
},
["Insignia del bosque desvaído"] = {
118765,
},
["Distintivo del bosque desvaído"] = {
118766,
},
["Pata de Cola Saltarina de la suerte"] = {
118876,
},
["Hoja de maicillo"] = {
118877,
},
["Cola de zorro sombrío"] = {
118878,
},
["Cuerno de mushan"] = {
118879,
},
["Diente de Colmilargo"] = {
118880,
},
["Ala de engendro de seda"] = {
118881,
},
["Pluma de halcón de la llanura"] = {
118882,
},
["Pata de \"conejo\" de la suerte"] = {
118883,
},
["Caparazón de pinzatuerca"] = {
118884,
},
["Cornamenta leonada"] = {
118885,
},
["Tótem capacitador"] = {
362919,
397230,
397231,
397232,
},
["Hablar con los espíritus"] = {
118927,
},
["Trampa de ira cegadora"] = {
118938,
},
["Meteorito vil"] = {
214054,
214057,
243232,
},
["Antorcha de contendiente"] = {
119303,
},
["Bengala del Shadopan"] = {
119431,
123193,
},
["It Takes A Village Quest Credit"] = {
119636,
},
["Olla de fuego"] = {
119743,
},
["Leche de yak"] = {
119892,
},
["Ofrecer comida"] = {
417648,
},
["Poza de vida"] = {
119920,
119921,
},
["Invocar a Riendas"] = {
120108,
},
["Pantera de ónice con joyas"] = {
120043,
120045,
},
["Lazo de yak"] = {
120084,
},
["Antiguo teletransporte a: Dalaran"] = {
120145,
},
["Antiguo portal: Dalaran"] = {
120146,
},
["Moneda de bendiciones"] = {
120181,
},
["Moneda de serendipia"] = {
120182,
},
["Moneda de suerte"] = {
120183,
},
["Moneda de buena fortuna"] = {
120184,
},
["Moneda grisgrís"] = {
120185,
},
["Marca del eremita"] = {
120186,
},
["Emblema del eremita"] = {
120187,
},
["Sigilo del eremita"] = {
120188,
},
["Medallón del eremita"] = {
120189,
},
["Insignia del eremita"] = {
120190,
},
["Marca de escalamontañas"] = {
120259,
},
["Medalla de escalamontañas"] = {
120260,
},
["Emblema de escalamontañas"] = {
120261,
},
["Insignia de escalamontañas"] = {
120262,
},
["Distintivo de escalamontañas"] = {
120263,
},
["Tortuga dragón verde"] = {
120395,
},
["Lanzar orbe volátil"] = {
128225,
},
["Cachorro de zafiro"] = {
120507,
131898,
},
["Venda cítrica"] = {
120573,
},
["Bronce"] = {
1254431,
},
["Pistola de dragón del Shadopan"] = {
120754,
129115,
},
["Amplificación"] = {
146051,
},
["Incansable"] = {
336128,
},
["Gran tortuga dragón roja"] = {
120822,
},
["Sha"] = {
148071,
},
["Contemplación"] = {
121183,
},
["Inscripción de colmillo de tigre superior"] = {
121192,
},
["Inscripción de garra de tigre superior"] = {
121193,
},
["Inscripción de cuerno de buey superior"] = {
121194,
},
["Inscripción de ala de grulla superior"] = {
121195,
},
["Bendición del orador del agua"] = {
216528,
},
["Diapasón Klaxxi"] = {
121527,
122779,
126372,
},
["Calcetines"] = {
121717,
},
["Alanoche obsidiana"] = {
121820,
},
["Colocar cristal resonador Klaxxi"] = {
121833,
},
["Pantera de zafiro"] = {
121836,
121842,
},
["Pantera de jade"] = {
121837,
121844,
},
["Pantera de rubí"] = {
121838,
121841,
},
["Pantera de piedrasol"] = {
121839,
121843,
},
["Prisión de ámbar"] = {
127266,
},
["Jarra recogida"] = {
121906,
},
["Bomba de playa"] = {
122080,
},
["Bamburizado"] = {
122099,
},
["Bengala de cañón"] = {
122101,
},
["Aceleración"] = {
214120,
},
["Apoyo de Rikkitun"] = {
122153,
},
["Garras de acero"] = {
122157,
},
["Morral de cerveza pandaren"] = {
122159,
},
["Remedio hozen antiguo"] = {
122190,
},
["Reliquia del páramo"] = {
122273,
},
["Sigilo del páramo"] = {
122274,
},
["Emblema del páramo"] = {
122275,
},
["Insignia del páramo"] = {
122276,
},
["Distintivo del páramo"] = {
122277,
},
["Marca de las catacumbas"] = {
122319,
},
["Sigilo de las catacumbas"] = {
122320,
},
["Emblema de las catacumbas"] = {
122321,
},
["Medallón de las catacumbas"] = {
122322,
},
["Símbolo de las catacumbas"] = {
122323,
},
["Sigilo de compasión"] = {
122324,
},
["Sigilo de fidelidad"] = {
122325,
},
["Sigilo de gracia"] = {
122326,
},
["Sigilo de paciencia"] = {
122327,
},
["Sigilo de devoción"] = {
122328,
},
["Armadura para piernas de escamas de hierro"] = {
122386,
124128,
},
["Armadura para piernas Cuerosombrío"] = {
122387,
124129,
},
["Armadura para piernas Odiocrín"] = {
122388,
124127,
},
["Hilo de hechizo cerúleo superior"] = {
122392,
125555,
},
["Hilo de hechizo perlescente superior"] = {
122393,
125554,
},
["Arrojar"] = {
291784,
291786,
295851,
353878,
359951,
361739,
399007,
448217,
465406,
},
["Quemar cadáver de mántide"] = {
122523,
},
["Yelmo de guardaespíritus magistral"] = {
122592,
},
["Sobrehombros de guardaespíritus magistrales"] = {
122593,
},
["Coraza de guardaespíritus magistral"] = {
122594,
},
["Guanteletes de guardaespíritus magistrales"] = {
122595,
},
["Quijotes de guardaespíritus magistrales"] = {
122596,
},
["Brazales de guardaespíritus magistrales"] = {
122597,
},
["Botas de guardaespíritus magistrales"] = {
122598,
},
["Cinturón de guardaespíritus magistral"] = {
122599,
},
["Yelmo de regreso de contendiente"] = {
122616,
},
["Sobrehombros de regreso de contendiente"] = {
122617,
},
["Coraza de regreso de contendiente"] = {
122618,
},
["Guanteletes de regreso de contendiente"] = {
122619,
},
["Quijotes de regreso de contendiente"] = {
122620,
},
["Brazales de regreso de contendiente"] = {
122621,
},
["Botas de regreso de contendiente"] = {
122622,
},
["Cinturón de regreso de contendiente"] = {
122623,
},
["Yelmo de espíritu de contendiente"] = {
122624,
},
["Sobrehombros de espíritu de contendiente"] = {
122625,
},
["Coraza de espíritu de contendiente"] = {
122626,
},
["Guanteletes de espíritu de contendiente"] = {
122627,
},
["Quijotes de espíritu de contendiente"] = {
122628,
},
["Brazales de espíritu de contendiente"] = {
122629,
},
["Botas de espíritu de contendiente"] = {
122630,
},
["Cinturón de espíritu de contendiente"] = {
122631,
},
["Hebilla de acero vivo"] = {
122632,
131467,
},
["Llave esqueleto fantasmal"] = {
130100,
},
["Escudo de acero ligero magistral"] = {
122642,
},
["Escudo de guardaespíritus magistral"] = {
122643,
},
["Hacha Forjalambre magistral"] = {
122644,
},
["Hoja de forja fantasma magistral"] = {
122645,
},
["Martillo fantasmal magistral"] = {
122646,
},
["Exterminador hojaespíritu magistral"] = {
122647,
},
["Fragmento de fantasma magistral"] = {
122648,
},
["Coraza del atracador fantasma"] = {
122649,
},
["Guanteletes del atracador fantasma"] = {
122650,
},
["Coraza de acero vivo"] = {
122651,
},
["Guanteletes de acero vivo"] = {
122652,
},
["Coraza de acero antiguo"] = {
122653,
},
["Guanteletes de acero antiguo"] = {
122654,
},
["Reliquia de aterrasierpe"] = {
122696,
},
["Talismán de diez canciones"] = {
122697,
},
["Trenza de diez canciones"] = {
122698,
},
["Nudo de diez canciones"] = {
122699,
},
["Distintivo de aterrasierpe"] = {
122700,
},
["Reliquia de Kypari Zar"] = {
122701,
},
["Sigilo de Kypari Zar"] = {
122702,
},
["Emblema de Kypari Zar"] = {
122703,
},
["Insignia de Kypari Zar"] = {
122704,
},
["Distintivo de Kypari Zar"] = {
122705,
},
["Yak de gran expedición"] = {
122708,
},
["Jade Raccoon Despawn Aura - HW"] = {
122732,
},
["Pececillo"] = {
122748,
},
["Venda del Shadopan"] = {
122829,
},
["Reliquia arácnida"] = {
122901,
},
["Sigilo arácnido"] = {
122902,
},
["Emblema arácnido"] = {
122903,
},
["Insignia arácnida"] = {
122904,
},
["Distintivo arácnido"] = {
122905,
},
["Reliquia del sueño dorado"] = {
122922,
},
["Sigilo del sueño dorado"] = {
122923,
},
["Emblema del sueño dorado"] = {
122924,
},
["Insignia del sueño dorado"] = {
122925,
},
["Distintivo del sueño dorado"] = {
122926,
},
["Lingüista Arcano"] = {
210086,
},
["Cerveza del pavor"] = {
123145,
},
["Grulla de montar carmesí"] = {
123160,
},
["Yak de kafa"] = {
123182,
},
["Lanzar barril explosivo"] = {
123199,
},
["Himno de batalla"] = {
298717,
},
["Horquilla de perdición"] = {
123226,
},
["Quemar estandarte Shao-Tien"] = {
123301,
},
["Desenjaular mascota"] = {
123302,
},
["Plantar zanahoria Jugoasaz"] = {
123361,
},
["Lanzar semillas de zanahoria Jugoasaz"] = {
123362,
},
["Plantar cebolletas"] = {
123388,
},
["Lanzar semillas de cebolleta"] = {
123389,
},
["Plantar calabaza mogu"] = {
123485,
},
["Lanzar semillas de calabaza mogu"] = {
123486,
},
["Ámbar viviente"] = {
123498,
291556,
},
["Plantar puerro Rojaflor"] = {
123535,
},
["Lanzar semillas de puerro Rojaflor"] = {
123537,
},
["Plantar naba rosa"] = {
123565,
},
["Lanzar semillas de naba rosa"] = {
123566,
},
["Lanzar semillas de naba blanca"] = {
123567,
},
["Plantar naba blanca"] = {
123568,
},
["Reformar"] = {
260384,
},
["Plantar semilla de culebraíz"] = {
123773,
},
["Plantar semilla enigma"] = {
123774,
},
["Plantar semilla de bulbomago"] = {
123775,
},
["Plantar semilla agorera"] = {
123777,
},
["Naba terrible"] = {
123778,
},
["Estela llameante"] = {
123780,
},
["Plantar árbol de flor otoñal"] = {
123782,
},
["Grillo rojo"] = {
123784,
},
["Quemar huevos de araña Telaceniza"] = {
123873,
},
["Escorpión de ámbar"] = {
123886,
},
["Plantar árbol de flor de primavera"] = {
123890,
},
["Plantar árbol de flor invernal"] = {
123891,
},
["Plantar árbol joven de flor otoñal"] = {
123892,
},
["Plantar árbol joven de flor invernal"] = {
123894,
},
["Trampa de culebra comecaras"] = {
123913,
},
["Trampa de humos vagos"] = {
123917,
},
["Alimentando"] = {
255363,
280093,
},
["Dragón nimbo azur"] = {
123992,
},
["Dragón nimbo dorado"] = {
123993,
},
["Relámpago crepitante del tigre"] = {
125932,
},
["Pez de colores diminuto"] = {
124000,
},
["Sopa de pinzatuerca"] = {
124029,
},
["Buñuelos de Krasarang"] = {
124032,
},
["+8 de pesca"] = {
124034,
},
["Balsa de pesca de pescador"] = {
124036,
},
["Refuerzo para armadura de sha"] = {
124091,
},
["Armadura para piernas fortalecida"] = {
124116,
},
["Armadura para piernas influenciada por el sha"] = {
124118,
},
["Armadura para piernas brutal"] = {
124119,
},
["Cría de mur feral"] = {
124152,
},
["Quemar tienda Shao-Tien"] = {
124174,
},
["Abrir jaula de Shao-Tien"] = {
124178,
},
["+4 en desuello"] = {
124181,
},
["Reservar transformación"] = {
124281,
},
["Beber vial"] = {
124282,
124298,
124299,
},
["Avance de la muerte"] = {
441751,
441752,
},
["Colocar bomba de gas"] = {
124301,
},
["Recoger ojo"] = {
124323,
},
["+4 p. de habilidad en minería"] = {
124349,
},
["+4 en herboristería"] = {
124353,
},
["Dragón nimbo de jade tronador"] = {
124408,
},
["Apagar fuegos de blandón"] = {
124528,
},
["Draco Crepuscular de Gladiador cataclísmico"] = {
124550,
},
["Yelmo de pellejo de vermis de contendiente"] = {
124587,
},
["Sobrehombros de pellejo de vermis de contendiente"] = {
124588,
},
["Coselete de pellejo de vermis de contendiente"] = {
124589,
},
["Guantes de pellejo de vermis de contendiente"] = {
124590,
},
["Leotardos de pellejo de vermis de contendiente"] = {
124591,
},
["Brazales de pellejo de vermis de contendiente"] = {
124592,
},
["Botas de pellejo de vermis de contendiente"] = {
124593,
},
["Cinturón de pellejo de vermis de contendiente"] = {
124594,
},
["Yelmo de escamas de contendiente"] = {
124595,
},
["Sobrehombros de escamas de contendiente"] = {
124596,
},
["Coselete de escamas de contendiente"] = {
124597,
},
["Guantes de escamas de contendiente"] = {
124598,
},
["Leotardos de escamas de contendiente"] = {
124599,
},
["Brazales de escamas de contendiente"] = {
124600,
},
["Botas de escamas de contendiente"] = {
124601,
},
["Cinturón de escamas de contendiente"] = {
124602,
},
["Yelmo de cuero de contendiente"] = {
124603,
},
["Sobrehombros de cuero de contendiente"] = {
124604,
},
["Coselete de cuero de contendiente"] = {
124605,
},
["Guantes de cuero de contendiente"] = {
124606,
},
["Leotardos de cuero de contendiente"] = {
124607,
},
["Brazales de cuero de contendiente"] = {
124608,
},
["Botas de cuero de contendiente"] = {
124609,
},
["Cinturón de cuero de contendiente"] = {
124610,
},
["Yelmo de dragontina de contendiente"] = {
124611,
},
["Sobrehombros de dragontina de contendiente"] = {
124612,
},
["Coselete de dragontina de contendiente"] = {
124613,
},
["Guantes de dragontina de contendiente"] = {
124614,
},
["Leotardos de dragontina de contendiente"] = {
124615,
},
["Brazales de dragontina de contendiente"] = {
124616,
},
["Botas de dragontina de contendiente"] = {
124617,
},
["Cinturón de dragontina de contendiente"] = {
124618,
},
["Coselete de sombragrís"] = {
124619,
},
["Guantes de sombragrís"] = {
124620,
},
["Jubón de sangre brava"] = {
124621,
},
["Guantes de sangre brava"] = {
124622,
},
["Toga del conservador de vida"] = {
124623,
},
["Guantes del conservador de vida"] = {
124624,
},
["Coselete de armonía terránea"] = {
124625,
},
["Guantes de armonía terránea"] = {
124626,
},
["Coselete de némesis"] = {
124638,
},
["Guantes de asesino"] = {
124639,
},
["Toga de fuego nocturno"] = {
124640,
},
["Guantes de cuero runavital"] = {
124641,
},
["Coselete de rompetormentas"] = {
124642,
},
["Vestiduras de sangre y hueso"] = {
124644,
},
["Guantes de Lord Cuervo"] = {
124645,
},
["Poción de aliento de Mazu"] = {
124657,
},
["Quilen imperial"] = {
124659,
},
["Cachorro Quilen de la Suerte"] = {
124660,
},
["Extracto de ámbar"] = {
124679,
},
["Emisión sónica"] = {
124729,
},
["Barril de fuegos artificiales"] = {
443465,
},
["Apagar fuego de tejado"] = {
124907,
},
["Cerveza pandaren"] = {
124950,
131798,
},
["Boya de emergencia de El Saltanieblas"] = {
124960,
},
["Extraer dientes de trillador"] = {
125055,
},
["Lanzarredes"] = {
172775,
},
["Salmón picante"] = {
125120,
},
["Verduras crujientes picantes"] = {
125123,
},
["Festín a la parrilla"] = {
125141,
126492,
},
["Gran festín a la parrilla"] = {
125142,
126494,
},
["Tigre del sol naciente"] = {
125152,
},
["Talismán de pesca pandaren antiguo"] = {
125167,
},
["Empujón de kafa"] = {
125282,
450669,
1289374,
},
["Revivir mascotas"] = {
133994,
},
["Fragmento de espíritu"] = {
221873,
},
["Capucha de seda de contendiente"] = {
125531,
},
["Amito de seda de contendiente"] = {
125532,
},
["Vestimenta de seda de contendiente"] = {
125533,
},
["Manijas de seda de contendiente"] = {
125534,
},
["Pantalones de seda de contendiente"] = {
125535,
},
["Puños de seda de contendiente"] = {
125536,
},
["Borceguíes de seda de contendiente"] = {
125537,
},
["Cinturón de seda de contendiente"] = {
125538,
},
["Capucha de satén de contendiente"] = {
125539,
},
["Amito de satén de contendiente"] = {
125540,
},
["Vestimenta de satén de contendiente"] = {
125541,
},
["Manijas de satén de contendiente"] = {
125542,
},
["Pantalones de satén de contendiente"] = {
125543,
},
["Puños de satén de contendiente"] = {
125544,
},
["Borceguíes de satén de contendiente"] = {
125545,
},
["Cinturón de satén de contendiente"] = {
125546,
},
["Gran toga de tuercehechizos"] = {
125547,
},
["Guantes de tuercehechizos"] = {
125548,
},
["Togas de creación"] = {
125549,
},
["Guantes de creación"] = {
125550,
},
["Hilo de hechizo perlescente"] = {
131863,
},
["Hilo de hechizo cerúleo"] = {
131862,
},
["Cartera real"] = {
125556,
},
["Toga de reinado eterno"] = {
125558,
},
["Guantes de seda imperial"] = {
125559,
},
["Legado del Emperador"] = {
125560,
},
["Festín de wok"] = {
125594,
126495,
},
["Gran festín de wok"] = {
125595,
126496,
},
["Festín de guisos"] = {
125596,
126497,
},
["Gran festín de guisos"] = {
125597,
126498,
},
["Festín al vapor"] = {
125598,
126499,
},
["Gran festín al vapor"] = {
125599,
126500,
},
["Festín de asados"] = {
125600,
126501,
},
["Gran festín de asados"] = {
125601,
126502,
},
["Festín de brebajes"] = {
125602,
126503,
},
["Gran festín de brebajes"] = {
125603,
126504,
},
["Llamar a Nomi"] = {
125634,
},
["Invocar a Kovok"] = {
125989,
},
["Ron con plátano"] = {
125686,
},
["Fuegos artificiales de Cho"] = {
125700,
125923,
},
["Honor"] = {
125739,
},
["Disfraz de oveja"] = {
125748,
},
["test"] = {
127469,
},
["Pose de lucha"] = {
125874,
},
["Pan fresco"] = {
125879,
},
["Vuelo zen"] = {
125883,
},
["Libro de cocina de aprendiz"] = {
125889,
},
["Cólera del manipulador"] = {
128853,
},
["¡Filete delicioso!"] = {
126058,
},
["Moneda de distracción"] = {
126109,
},
["Dardo de letargo"] = {
126118,
},
["Confesión"] = {
126123,
},
["Brebaje de los Cuatro Sentidos"] = {
126144,
126654,
},
["Fusionar fragmentos de cielo"] = {
126180,
},
["Eliminar protecciones"] = {
126182,
},
["Martillo de los Diez Truenos"] = {
126207,
},
["Hoja imbuida de jade"] = {
126208,
},
["Fuego yaungol"] = {
126212,
},
["Brinquitos"] = {
126247,
},
["Zancudo acuático"] = {
126249,
},
["Molinillo"] = {
126251,
},
["Vial de sangre icorosa"] = {
126270,
},
["Quest - Townlong Steppes - Flag Wu Kao Loot Tracking Quest"] = {
126286,
},
["Pistola de dragón goblin, versión 2"] = {
126294,
},
["Soplar cuerno"] = {
126318,
},
["Maestro batidor"] = {
126342,
},
["Parapente goblin"] = {
126389,
},
["Campeón Tushui"] = {
126434,
},
["Campeón Huojin"] = {
126436,
},
["Aliento del Príncipe Negro"] = {
126448,
},
["Perforaniebla"] = {
126457,
},
["Joyatrón 4000"] = {
126459,
},
["Yunque térmico"] = {
126462,
},
["Item - Proc Mana Energize"] = {
126468,
},
["Depredación"] = {
126473,
},
["Congelación instantánea"] = {
126478,
},
["Item - Attacks Proc Haste"] = {
126482,
165821,
},
["Brillos de acero"] = {
126484,
245998,
},
["Item - Attack Crits Proc Agi"] = {
126490,
250075,
},
["Cohete de kiparium agotado"] = {
126507,
},
["Recorremundos geosincrónico"] = {
126508,
},
["Item - Attacks Proc Crit"] = {
126516,
},
["Lecciones del maestro oscuro"] = {
126519,
250047,
},
["Sobras perpetuas"] = {
126547,
},
["Campanilla de viento yaungol"] = {
126555,
},
["Invocar a familiar arcano"] = {
126589,
},
["Invocar a familiar ígneo"] = {
126587,
},
["Invocar a familiar helado"] = {
126586,
},
["Crear familiar"] = {
126578,
},
["Item - Periodics Proc Int"] = {
126579,
},
["Item - Heals Proc Int"] = {
126590,
146315,
148912,
},
["Figurilla de señor de la guerra de jade"] = {
126597,
},
["Pergamino de ancestros reverenciados"] = {
126606,
},
["Objeto - Sana Proc Versatilidad"] = {
126641,
},
["Intocable"] = {
295277,
},
["Item - Hits Proc Dodge"] = {
126647,
},
["Item - Hits Proc Critical Strike"] = {
126650,
},
["Ron con banana"] = {
126655,
},
["Item - Hits Proc Haste"] = {
126658,
146295,
},
["Item - Spell Hits Proc Haste"] = {
126660,
138704,
},
["La Val'kyr"] = {
126695,
},
["Agujero de gusano: Pandaria"] = {
126755,
},
["Hojas del Ungido"] = {
126787,
126843,
},
["Amigos sombríos"] = {
126797,
},
["Campo de atenuación"] = {
407428,
},
["Perturbación sónica"] = {
126825,
},
["Muestra de savia Shek'zeer"] = {
126845,
},
["Placa sangrienta implacable"] = {
126850,
},
["Guanteletes de orden de combate"] = {
126851,
},
["Placa de batalla del maestro ornamentada"] = {
126852,
},
["Puños de guerra forjados con sangre"] = {
126853,
},
["Peto de fe ilimitada"] = {
126854,
},
["Guanteletes de devoción desatada"] = {
126855,
},
["Dragonizo pandaren mecánico"] = {
126885,
},
["Enseñanzas ancestrales del monasterio"] = {
337172,
},
["Embalar artefacto restaurado"] = {
126935,
196451,
196452,
},
["Magnetita del eremita"] = {
126956,
},
["Mapa del eremita"] = {
126957,
},
["Cerveza de Ella"] = {
126987,
127141,
},
["Grulla de origami"] = {
130918,
},
["Rana de origami"] = {
130957,
},
["Cometa de Yu'lon"] = {
127006,
},
["Cometa de Chi-Ji"] = {
127008,
},
["Inscripción de cuerno de buey"] = {
127012,
},
["Inscripción de ala de grulla"] = {
127013,
},
["Inscripción de garra de tigre"] = {
127014,
},
["Inscripción de colmillo de tigre"] = {
127015,
},
["Fardo de provisiones"] = {
127031,
127032,
127033,
127034,
127035,
127036,
127037,
127038,
127039,
127040,
127042,
127043,
127044,
127045,
127046,
127051,
127052,
127053,
127054,
127055,
127056,
127057,
127058,
127059,
127060,
127062,
},
["Barril de maestro cervecero honorario"] = {
127145,
},
["Dragón nimbo ónice"] = {
127154,
},
["Dragón nimbo carmesí"] = {
127156,
},
["Dragón nimbo ónice célico"] = {
127158,
},
["Dragón nimbo carmesí célico"] = {
127161,
},
["Dragón nimbo dorado célico"] = {
127164,
},
["Yu'lei, hija de Jade"] = {
127165,
},
["Dragón nimbo azur célico"] = {
127169,
},
["Dragón nimbo astral"] = {
127170,
},
["Abrir alijo Guo-Lai antiguo"] = {
127173,
},
["Grulla de montar azur"] = {
127174,
},
["Grulla de montar dorada"] = {
127176,
435123,
},
["Grulla de montar regia"] = {
127177,
},
["Grulla de montar de la selva"] = {
127178,
},
["Grulla de montar albina"] = {
127180,
},
["Memoria de Don Mamporro"] = {
127207,
},
["Yak de montar negro"] = {
127209,
},
["Yak de expedición modesta"] = {
127213,
},
["Yak de montar gris"] = {
127216,
},
["Yak de montar rubio"] = {
127220,
},
["Visiones de locura"] = {
127230,
},
["Liberar cachorros"] = {
127233,
234639,
},
["Invocar guerrero de terracota"] = {
127247,
},
["Vínculo de piedra"] = {
127261,
},
["Ritual antiguo"] = {
129861,
},
["Invocar Torbellino de espadas"] = {
127265,
},
["Frenesí eterno"] = {
127269,
},
["Zancudo acuático carmesí"] = {
127271,
},
["Zancudo acuático naranja"] = {
127272,
},
["Zancudo acuático de jade"] = {
127274,
},
["Zancudo acuático dorado"] = {
127278,
},
["Desatar tornado"] = {
127282,
},
["Agua refulgente"] = {
127285,
},
["Tortuga dragón negra"] = {
127286,
},
["Tortuga dragón azul"] = {
127287,
},
["Tortuga dragón marrón"] = {
127288,
},
["Tortuga dragón morada"] = {
127289,
},
["Tortuga dragón roja"] = {
127290,
},
["Visión acuática"] = {
127292,
},
["Gran tortuga dragón verde"] = {
127293,
},
["Gran tortuga dragón negra"] = {
127295,
},
["Gran tortuga dragón azul"] = {
127302,
},
["Gran tortuga dragón marrón"] = {
127308,
},
["Gran tortuga dragón morada"] = {
127310,
},
["Imagen de reflejo celeste"] = {
129803,
},
["Brisa suave"] = {
127318,
},
["Plátano mágico"] = {
127320,
},
["Ofrenda de paz"] = {
127322,
},
["Holgazán de playa"] = {
127323,
},
["Invocar a Útil Wikky"] = {
127325,
},
["Invocar proles de Quelícera"] = {
127326,
},
["Deflagrador de cadáveres"] = {
127344,
},
["Piedra del zancudo acuático"] = {
127354,
},
["Suero inestable"] = {
170336,
},
["Invocar a Martar"] = {
127464,
},
["Tinta encarnada"] = {
127475,
},
["Granada experimental de Korven"] = {
127506,
},
["Munificencia"] = {
127549,
},
["Resplandeciente"] = {
127569,
},
["Susurro de espíritus"] = {
127570,
177592,
},
["Item - Healing Proc Spellpower"] = {
127573,
},
["Perfección"] = {
127575,
},
["Última palabra"] = {
127577,
},
["Sandía bomba"] = {
127721,
128520,
},
["Embelesar criatura de los bosques"] = {
127757,
},
["Atrapado por la red"] = {
127763,
},
["Subidón de Kafa Grano Sabio"] = {
127770,
},
["Tarta grúmel"] = {
127843,
},
["Barril de verano de Aguardiente"] = {
127789,
},
["Barril de reserva de Cerveza Colérica"] = {
127793,
},
["Naba de boxeo"] = {
127800,
},
["Pistola pintanabas"] = {
127803,
},
["Prole de dragón tronador"] = {
127813,
},
["Grillo cantarín"] = {
127815,
},
["Cría de grulla de jade"] = {
127816,
},
["Naba pintada"] = {
127819,
128522,
},
["Marmota repudiable"] = {
127829,
},
["Aura del taumaturgo"] = {
127850,
},
["Barril explosivo"] = {
127858,
128274,
},
["Barril pateable"] = {
127864,
},
["Escupidera de Shushen"] = {
127874,
},
["Delicia retorcida"] = {
127882,
},
["Mirada abrasadora del miko"] = {
128018,
},
["Rompesuelos"] = {
389113,
},
["Alteraciones quirúrgicas"] = {
129023,
},
["Caparazón de Gokk'lok"] = {
128150,
},
["Tótem de armonía"] = {
128180,
},
["Explosión de pistola de Nurong"] = {
128191,
},
["Fuegos artificiales de Corazón del Dragón"] = {
128227,
128262,
},
["Fuegos artificiales de gran celebración"] = {
128228,
128261,
},
["Fuegos artificiales celestiales"] = {
128229,
128260,
1246888,
},
["Cremar"] = {
128275,
},
["Cadena de acero vivo"] = {
128286,
131929,
},
["Picnic pandaren"] = {
128321,
},
["Hozenita"] = {
128290,
},
["Cerveza fermentada tres veces"] = {
128295,
},
["Cerveza de Jin Barril Caliente"] = {
128320,
},
["Bebedizo burbujeante"] = {
128307,
},
["Agua con gas"] = {
128308,
},
["Lanzar licor Panza Férrea"] = {
128327,
},
["Máscara de Ken-Ken"] = {
128328,
},
["Invocar lanza de pescar colmillarr"] = {
128329,
},
["Taza de kafa"] = {
128337,
},
["Lobo disecado"] = {
128363,
},
["Zorro disecado"] = {
128364,
},
["Bomba de Ban"] = {
128365,
},
["Diario de pesca de Nat"] = {
128366,
},
["Galletas de Chao"] = {
128367,
},
["Veneno mántide"] = {
128387,
},
["Vegetrón 4000"] = {
128507,
},
["Día al sol"] = {
128396,
},
["Reliquia de Xuen"] = {
128445,
128989,
},
["Subidón de azúcar"] = {
306453,
},
["Hilera de Alevón"] = {
128525,
},
["Flamelager Kegwell Despawn Aura"] = {
128529,
},
["Achievement Credit"] = {
171631,
},
["Suministros despojados"] = {
438517,
},
["Vuélcala"] = {
129339,
},
["Invocar zorrocóptero"] = {
128797,
},
["Guardia"] = {
385212,
},
["Velocidad del Guardaenjambres"] = {
128887,
},
["Furia del Cruento"] = {
128896,
},
["Apertura de cámara antigua"] = {
128908,
},
["Tintura de sangre de tigre"] = {
128940,
},
["Portallama"] = {
419127,
},
["Protección de los Celestiales"] = {
128988,
},
["Reliquia de Yu'lon"] = {
128990,
},
["Reliquia de Chi-Ji"] = {
128991,
},
["Repeler"] = {
435286,
435292,
435296,
435298,
},
["Medir nivel de sha"] = {
129089,
},
["Pasar por el aro"] = {
129312,
},
["Summon Race Flag"] = {
129336,
129435,
},
["Summon Race Finish Line"] = {
129337,
129436,
},
["Colocar miel"] = {
129350,
},
["Crear espíritu de armonía"] = {
129352,
},
["Colocar explosivo Wu Kao"] = {
129362,
},
["Correa de cadenas para mascota"] = {
129417,
},
["Ámbar restaurador"] = {
129498,
},
["Fénix pandaren carmesí"] = {
129552,
},
["Runa de parálisis mogu"] = {
129554,
},
["¡Sube de nivel!"] = {
173490,
},
["Plantar semilla de cactus Cortaviento"] = {
129623,
},
["Estandarte de Theramore"] = {
129624,
},
["Plantar semilla de hojarraptor"] = {
129628,
},
["Minibomba de maná"] = {
129635,
},
["Invocar lanzador de fuegos artificiales"] = {
129694,
},
["Vellocino de oro principal"] = {
129737,
},
["Hambre"] = {
129812,
},
["Melodía de zampoña"] = {
129836,
},
["Plantar semilla de cantaflor"] = {
129863,
},
["Distracción de Salyin"] = {
129864,
},
["Tablas de bambú rompibles"] = {
129892,
129893,
},
["Montón de bloques rompibles"] = {
129894,
},
["Dragón nimbo augusto tronador"] = {
129918,
},
["Tigre de montar del Shadopan verde"] = {
129932,
},
["Tigre de montar del Shadopan azul"] = {
129934,
},
["Tigre de montar del Shadopan rojo"] = {
129935,
},
["Flujo"] = {
398871,
},
["Plantar morujas"] = {
129974,
},
["Plantar calabacín de jade"] = {
129976,
},
["Plantar melón a rayas"] = {
129978,
},
["Terracotta Warrior Despawn Aura"] = {
130067,
},
["Whirlwind of Blades Despawn Aura"] = {
130070,
},
["Cabra de montar marrón"] = {
130086,
},
["Nube voladora roja"] = {
130092,
},
["Martar Despawn Aura"] = {
130108,
},
["Feverbite Despawn Aura"] = {
130112,
},
["Kidnapped Puppies Despawn Aura"] = {
130119,
},
["Moneda de la suerte de Meigo"] = {
130121,
},
["Cabra de montar blanca"] = {
130137,
},
["Cabra de montar negra"] = {
130138,
},
["+10 en Cocina de Pandaria"] = {
130145,
130147,
},
["Invocar brote tranquilo"] = {
130146,
},
["Tranquil Sprout Despawn Aura"] = {
130156,
},
["Plantar árbol joven de flor primaveral"] = {
130170,
},
["Llamando ataque aéreo"] = {
130373,
},
["Pintar objetivo"] = {
170526,
466882,
},
["Pistola de bengalas de Nazgrim"] = {
130415,
130871,
},
["Pistola de bengalas de Sully"] = {
130469,
130546,
},
["Quilen Statuette Despawn Aura"] = {
130484,
},
["Espíritu de vida"] = {
130649,
},
["Espíritu de agua"] = {
130650,
},
["Behemoth alterado"] = {
130678,
},
["Tentáculo de jade"] = {
130726,
},
["Cabra enloquecida por el kafa"] = {
130730,
},
["Intentar equipar bolsa"] = {
130747,
},
["Fuerza excepcional (escalar)"] = {
130749,
},
["Parada superior"] = {
130758,
},
["Venus"] = {
130759,
},
["Apagar llamas"] = {
258814,
},
["Podredumbre"] = {
1245051,
1245055,
1253222,
},
["Yak furioso"] = {
130895,
},
["Hijo de Galeón"] = {
130965,
},
["Tentáculos del vacío"] = {
189421,
},
["Sujetando pulverizador de insectos añoso"] = {
131063,
},
["Sujetando regadera"] = {
131064,
},
["Sujetando arado"] = {
131065,
},
["Lanzar semillas de moruja"] = {
131093,
},
["Lanzar semillas de calabacín de jade"] = {
131094,
},
["Lanzar semillas de melón a rayas"] = {
131095,
},
["Mordedura de tiburón"] = {
268624,
},
["Marca del guepardo"] = {
131151,
},
["Espantapájaros pandaren"] = {
131171,
},
["Eliminar cultivo"] = {
131187,
},
["Sujetando pala"] = {
131188,
},
["Fuegos artificiales de flores de jade"] = {
131200,
131258,
},
["Fuegos artificiales de flores de otoño"] = {
131210,
131256,
},
["Recoger agua milenaria"] = {
131230,
},
["Hacia las sombras"] = {
183666,
},
["Minichuche mágica"] = {
131307,
},
["Fuegos artificiales de la Alianza"] = {
131317,
171072,
},
["Fuegos artificiales de la Horda"] = {
131318,
171073,
},
["Punta de escudo de hierro fantasma"] = {
131464,
131928,
},
["M.A.P.S."] = {
131493,
},
["Destierro sin control"] = {
131510,
},
["Picadora"] = {
131585,
},
["Collar de valvas"] = {
131582,
},
["Invocar al Señor de la tenaza"] = {
131583,
},
["Espíritu de agua pandaren"] = {
131590,
},
["Uetzi"] = {
131650,
},
["Golpe venenoso"] = {
259006,
},
["Ojo de sierpe"] = {
131776,
},
["Yelmo cervecero"] = {
131785,
},
["Maloliente"] = {
331462,
},
["Impulso del viento"] = {
235019,
288391,
},
["Dragón nimbo rubí tronador"] = {
132036,
},
["Fénix pandaren cinéreo"] = {
132117,
},
["Fénix pandaren esmeralda"] = {
132118,
},
["Fénix pandaren violeta"] = {
132119,
},
["Reliquia de Guo-Lai"] = {
132278,
},
["Reliquia del Rey del Trueno"] = {
132279,
},
["Canto del laúd solar"] = {
132452,
},
["Lanzar balón de rugby"] = {
132480,
},
["Dar patada al balón de fútbol"] = {
132563,
1221338,
},
["Tocar silbato de la Luna Negra"] = {
132568,
},
["Polilla imperial"] = {
132574,
},
["Gusano de seda imperial"] = {
132580,
},
["Increased PVP Power (2H PVP Weapon Budget)"] = {
132586,
},
["Maligno de las Sha-mbras"] = {
132602,
},
["Fruta podrida"] = {
132690,
},
["9º aniversario de WoW"] = {
132700,
},
["Cachorro espectral"] = {
132759,
},
["Prole de la Luna Negra"] = {
132762,
},
["Hojas afiladas"] = {
272911,
},
["Alebrilla de la Luna Negra"] = {
132785,
},
["Invocar a Ogudei"] = {
132826,
},
["Bomba pegajosa"] = {
220931,
},
["Cometa pandaren de jade"] = {
133023,
},
["Tubérculo de brío"] = {
133024,
},
["Plantar fragmento de portal inestable"] = {
133036,
},
["Fragmento de portal de Orgrimmar"] = {
136259,
},
["Fragmento de portal de Ventormenta"] = {
136258,
},
["Fragmento de portal de Cima del Trueno"] = {
136257,
},
["Fragmento de portal de Entrañas"] = {
136256,
},
["Fragmento de portal de Lunargenta"] = {
136253,
},
["Fragmento de portal de Forjaz"] = {
136255,
},
["Fragmento de portal de Darnassus"] = {
136254,
},
["Fragmento de portal de El Exodar"] = {
136252,
},
["Invocar venado apilable"] = {
133371,
},
["Bien suministrado"] = {
134104,
},
["Quemar suministros"] = {
133406,
},
["Supremacía de la Horda"] = {
134956,
},
["Supremacía de la Alianza"] = {
134946,
},
["Excavabot anulado"] = {
133476,
},
["El molotov Pantoque"] = {
133505,
},
["Colocar centinela"] = {
344266,
464277,
},
["Contratar mago"] = {
133574,
133781,
},
["Contratar paladín"] = {
133575,
133782,
},
["Contratar sacerdote"] = {
133577,
133783,
},
["Contratar druida"] = {
133579,
133784,
},
["Contratar guerrero"] = {
133580,
133785,
},
["Contratar pícaro"] = {
133581,
133786,
},
["Contratar chamán"] = {
133582,
133787,
},
["Combustible para portal: Avanzada de Chispamisil"] = {
133584,
},
["Combustible para portal: Orgrimmar"] = {
133585,
},
["Combustible para portal: Santuario de las Dos Lunas"] = {
133586,
},
["Festín del Punto de Dominio"] = {
133590,
},
["Item - Attacks Proc Mastery"] = {
133631,
146313,
165825,
},
["Trabajo manual"] = {
133632,
},
["Contratar guardias"] = {
133695,
133696,
133697,
133698,
134404,
134405,
},
["Festín del Desembarco del León"] = {
133791,
},
["Crear portal: Abrasacielos"] = {
133788,
},
["Crear portal: Santuario de las Siete Estrellas."] = {
133789,
},
["Crear portal: Ventormenta"] = {
133790,
},
["Abrir escrito"] = {
133806,
},
["Lentes focales infrarrojas \"nuevas\" y \"mejoradas\""] = {
133937,
},
["Mando universal explosivo"] = {
133955,
},
["Recuerdo de Sombraluna"] = {
134013,
140217,
},
["Recuerdo de Filospada"] = {
134023,
140216,
},
["Piedra de hogar de Vol'jin"] = {
134026,
},
["Recuerdo de Tormenta Abisal"] = {
134039,
140215,
},
["Estandartes de la Horda"] = {
134141,
},
["Cajón de roedores"] = {
134142,
134148,
},
["Obelisco de engaño"] = {
134143,
134149,
},
["Altar de visión mental"] = {
134144,
134150,
},
["Excavabots anulados"] = {
134146,
134151,
},
["Estandartes de la Alianza"] = {
134147,
},
["Cargado y listo"] = {
134155,
},
["Fuente dorada"] = {
1264100,
},
["Abrir cofre"] = {
332582,
},
["Gólem aéreo"] = {
134359,
139192,
},
["Corriente inferior"] = {
214340,
},
["Plumas"] = {
286474,
341515,
},
["Piedra de duelo impecable de Elemental"] = {
134448,
},
["Piedra de duelo impecable de Bestia"] = {
134482,
},
["Piedra de duelo impecable de Alimaña"] = {
134484,
},
["Piedra de duelo impecable de Volador"] = {
134486,
},
["Piedra de duelo impecable de Magia"] = {
134487,
},
["Piedra de duelo impecable de Agua"] = {
134488,
},
["Piedra de duelo impecable de Máquina"] = {
134489,
},
["Piedra de duelo impecable de No-muerto"] = {
134490,
},
["Piedra de duelo impecable de Humanoide"] = {
134491,
},
["Piedra de duelo impecable de Dragonante"] = {
134492,
},
["Piedra de duelo pulida de Elemental"] = {
134494,
},
["Piedra de duelo pulida de Bestia"] = {
134495,
},
["Piedra de duelo pulida"] = {
134496,
},
["Piedra de duelo pulida de Volador"] = {
134497,
},
["Piedra de duelo pulida de Magia"] = {
134498,
},
["Piedra de duelo pulida de Agua"] = {
134499,
},
["Piedra de duelo pulida de Máquina"] = {
134501,
},
["Piedra de duelo pulida de No-muerto"] = {
134502,
},
["Piedra de duelo pulida de Humanoide"] = {
134503,
},
["Piedra de duelo pulida de Dragonante"] = {
134504,
},
["Emoción pura"] = {
333802,
},
["Gatito de ceniza"] = {
134538,
},
["Corcel del viento presto"] = {
134573,
},
["Llenar barril"] = {
134641,
396616,
396698,
396699,
},
["Piedra de duelo impecable"] = {
134644,
},
["Escaneando"] = {
381410,
},
["Abastecer caldera"] = {
134673,
134684,
134923,
},
["Crear disfraz Kor'kron"] = {
134731,
},
["Disfraz Kor'kron"] = {
134734,
141886,
},
["Piedra de duelo pulida de Alimaña"] = {
134761,
},
["Drenar"] = {
322065,
},
["Memory Wine Scene: Init"] = {
134868,
},
["Disfraz de grúmel"] = {
134886,
},
["Espíritu de fuego pandaren"] = {
134892,
},
["Espíritu de aire pandaren"] = {
134894,
},
["Espíritu de tierra pandaren"] = {
134895,
},
["Determinación de lacayo"] = {
134944,
},
["Entrenamiento de la IV:7"] = {
134945,
},
["Tenacidad de bruto"] = {
134953,
},
["Élite Kor'kron"] = {
134954,
},
["Micrófono camuflado con ingenio"] = {
134970,
},
["Poción de poder de luchador"] = {
134986,
},
["Poción de astucia de luchador"] = {
134987,
},
["Poción de ardid de luchador"] = {
134989,
},
["Descifrando"] = {
134993,
167981,
303556,
430506,
431005,
},
["Poción de sanación de luchador"] = {
134998,
},
["Iniciador de incorporealidad incompleto"] = {
135002,
},
["Solución de kafa química de aceleración de Helix"] = {
135011,
},
["Lanzar fruta podrida"] = {
135014,
},
["Dragón de carrusel"] = {
135022,
},
["Grifo de carrusel"] = {
135023,
},
["Múrloc de carrusel"] = {
135025,
},
["Cohete de carrusel"] = {
135026,
},
["Dracoleón de carrusel"] = {
135027,
},
["Poción de sanación de luchador megapotente"] = {
135081,
},
["Favor amistoso"] = {
135082,
},
["Generador de algoritmos de predicción de ataques"] = {
135088,
},
["Motor de combustión externo"] = {
135149,
},
["Aparejo"] = {
135156,
},
["Campo de sigilo"] = {
156136,
},
["Pulverizador de insectos infalible"] = {
135224,
},
["Araña osaria gigante"] = {
135254,
},
["Abominación fúngica"] = {
135255,
},
["Baldomero"] = {
135256,
},
["Cachorro cosido"] = {
135257,
},
["Presagista de la Llama"] = {
135258,
},
["Diablillo de fuego de núcleo"] = {
135259,
},
["Núcleo de piedraceniza"] = {
135261,
},
["Prole indomada"] = {
135263,
},
["Crominius"] = {
135264,
},
["Guardia de crías Garramortal"] = {
135265,
},
["Glóbulo de Viscidus"] = {
135266,
},
["Ídolo Anubisath"] = {
135267,
},
["Mini destripamentes"] = {
135268,
},
["Lágrima de los sin'dorei"] = {
135330,
},
["Embotellado"] = {
135376,
},
["Polvo somnoliento encantado"] = {
135388,
},
["Gran grifo acorazado"] = {
135416,
},
["Gran dracoleón acorazado"] = {
135418,
},
["Choque remoto reconfigurado"] = {
135422,
},
["Lanzar sandía podrida"] = {
135446,
},
["Lanzar explosivo inestable"] = {
135458,
},
["Juegos mentales"] = {
440339,
},
["Bomba de relámpagos"] = {
257531,
},
["Pierre"] = {
138824,
139196,
},
["Gran mención de Los Pescadores"] = {
135704,
},
["Laborer's Tool Boss Emote"] = {
135708,
},
["Gran mención de la Operación: Muro de escudos"] = {
135710,
},
["Gran mención de la Ofensiva de Dominancia"] = {
135711,
},
["Gran mención de Los Eremitas"] = {
135712,
},
["Gran mención de la Orden del Dragón Nimbo"] = {
135713,
},
["Gran mención de Los Labradores"] = {
135714,
},
["Gran mención del Shadopan"] = {
135715,
},
["Gran mención de Los Augustos Celestiales"] = {
135716,
},
["Gran mención del Loto Dorado"] = {
135717,
},
["Gran mención de Los Klaxxi"] = {
135719,
},
["Battle Rations Boss Emote"] = {
135721,
},
["Brittle Roots Boss Emote"] = {
135724,
},
["Jungle Hops Boss Emote"] = {
135729,
},
["Krasari Iron Boss Emote"] = {
135736,
},
["Liquid Fire Boss Emote"] = {
135740,
},
["Meaty Haunch Boss Emote"] = {
135744,
},
["Misplaced Keg Boss Emote"] = {
135747,
},
["Snake Oil Boss Emote"] = {
135751,
},
["Spirit-Kissed Water Boss Emote"] = {
135756,
},
["Unexploded Cannonball Boss Emote"] = {
135761,
},
["Adorned Sceptre Boss Emote"] = {
135765,
},
["Soggy Journal Boss Emote"] = {
135768,
},
["Inevitabilidad"] = {
278683,
},
["Invocar a Fennie"] = {
135912,
},
["Aperitivo para alimañas de Ella"] = {
135935,
},
["Aguja e hilo"] = {
136083,
},
["Sentir debilidad"] = {
136084,
},
["Carga de vapor"] = {
136085,
},
["Gracia del arquero"] = {
136086,
},
["Reconstituyente"] = {
136087,
},
["Mortojo"] = {
136088,
175633,
},
["Vista Arcana"] = {
136089,
},
["Talismán del ensalmador"] = {
136090,
},
["Valor caballeresco"] = {
136091,
},
["Durabilidad superior"] = {
136092,
},
["Invitación empapada de sangre"] = {
136149,
},
["Gran grifo"] = {
136163,
},
["Gran dracoleón"] = {
136164,
},
["Wrathion - OCL - Add Prismatic Socket Effect"] = {
136213,
},
["Vociferador de cielos acorazado"] = {
136400,
},
["Polimorfia: cabra"] = {
136426,
},
["Engendro de Horridonte"] = {
136471,
},
["Llamando a la bestia"] = {
136483,
},
["Grimorio de Ráfaga"] = {
136484,
},
["Destrero espantoso"] = {
136505,
},
["Portal Oscuro"] = {
136508,
},
["Chistera de la Luna Negra"] = {
136583,
},
["Gorro de pesca de la Luna Negra"] = {
136600,
},
["Emancipación Arcana"] = {
136798,
},
["Asalto glacial"] = {
279854,
},
["Conjuro de Gura"] = {
136909,
},
["Tirar al trepador"] = {
136950,
},
["Succión de resonancia"] = {
136970,
},
["Pararrayos"] = {
443471,
443498,
},
["Relámpago enfocado"] = {
215630,
},
["Moganita cargada"] = {
137257,
},
["Panda rojo"] = {
137568,
},
["Completar misión"] = {
295644,
},
["Arenizo viviente"] = {
137977,
},
["Realizar ritual"] = {
423935,
423936,
423937,
},
["Succión de cristal"] = {
138072,
},
["Microavizor Atracasol"] = {
138082,
},
["Gurrumino Zandalari"] = {
138087,
},
["Conjuro de Haqin"] = {
138110,
},
["Hijo de Animus"] = {
138161,
},
["Bolsa de superviviente"] = {
138215,
},
["Purificador"] = {
300990,
},
["Espinete espectral"] = {
138285,
},
["Cuernoatroz enano"] = {
138287,
},
["Chisporroteo"] = {
212637,
},
["Alter Item Test"] = {
138369,
},
["Panda azafrán"] = {
138380,
},
["Panda de las nieves"] = {
138381,
},
["Panda de montaña"] = {
138382,
},
["Insignia del Shadopan robada"] = {
138417,
},
["Insignia de los Klaxxi robada"] = {
138418,
},
["Insignia celestial robada"] = {
138419,
},
["Insignia del Loto Dorado robada"] = {
138420,
},
["Cuernoatroz primario de cobalto"] = {
138423,
},
["Cuernoatroz primario de ámbar"] = {
138424,
},
["Cuernoatroz primario de pizarra"] = {
138425,
},
["Cuernoatroz primario de jade"] = {
138426,
},
["Furia rabiosa"] = {
222266,
},
["Conocimiento Zandalari antiguo"] = {
138430,
},
["Balancín"] = {
144399,
},
["Conjuro de Deng"] = {
138487,
},
["Rare Drop Tracking Quest"] = {
138545,
},
["Capturar"] = {
317224,
},
["Raptor primigenio albino"] = {
138640,
},
["Raptor primigenio rojo"] = {
138641,
},
["Raptor primigenio negro"] = {
138642,
},
["Raptor primigenio verde"] = {
138643,
},
["Succionar ánima"] = {
315393,
},
["Lingote de acero del relámpago"] = {
138646,
},
["Rare Ritual Stone Flagquest, OnLoot"] = {
138670,
},
["Disfraz de cuernoatroz"] = {
138686,
},
["Sangre de vida"] = {
138724,
295078,
295165,
},
["Cambio de táctica"] = {
138728,
},
["Item - Proc Stacking Intellect"] = {
138790,
},
["Cuernoatroz pigmeo"] = {
138825,
},
["Item - Proc Mana Per Time"] = {
138849,
},
["Item - Proc Mastery On Dodge"] = {
138865,
},
["El filo bidimensional perfeccionado"] = {
138876,
},
["Hacha curva lunar perfeccionada"] = {
138877,
},
["Martillo de puñodraco perfeccionado"] = {
138882,
},
["Trueno perfeccionado"] = {
138883,
},
["Guardia de fuego perfeccionada"] = {
138888,
},
["Hoja de corazón de león perfeccionada"] = {
138889,
},
["Item - Proc Haste"] = {
138894,
177090,
177104,
},
["Engendro de G'nathus"] = {
138913,
},
["Item - Proc Absorb"] = {
138924,
},
["Amparo Zandalari"] = {
138925,
},
["Esencia ardiente"] = {
138927,
},
["Item - Attacks Proc Agility and Voodoo Gnomes"] = {
138939,
},
["Item - Proc Charges For Strength Transform"] = {
138957,
},
["Item - Spell Damage Proc 100% Critical Strike"] = {
138964,
},
["Item - Proc Charges For Use Absorb"] = {
138968,
},
["Item - Proc Heal Below 35%"] = {
138972,
},
["Barrera de alma"] = {
138979,
},
["Item - Attacks Proc Highest Rating"] = {
139116,
},
["Item - Crits Proc Intellect"] = {
139134,
},
["Prole de Ji Kun"] = {
139148,
},
["Cachorro de cuernoatroz"] = {
139153,
},
["Item - Crits Proc Stacking Crit"] = {
139171,
},
["Fuente de energía peculiar de Jard"] = {
139176,
143743,
},
["Destierro eterno"] = {
228196,
},
["Item - Proc Charges For Smart Heal"] = {
139190,
},
["Unidad de refrigeración avanzada"] = {
139197,
},
["Orbe del Guardián de la Puerta"] = {
139274,
},
["Carpa roja diminuta"] = {
139361,
},
["Carpa azul diminuta"] = {
139362,
},
["Carpa verde diminuta"] = {
139363,
},
["Carpa blanca diminuta"] = {
139365,
},
["Dragón nimbo de Gladiador malévolo"] = {
139407,
},
["Teletransporte a: Arena Liza'gar"] = {
139432,
},
["Teletransporte a: Club de Lucha de Bizmo"] = {
139437,
},
["Dragón nimbo de cobalto tronador"] = {
139442,
},
["Tormenta de meteoritos"] = {
432402,
433358,
},
["Cría de Ji Kun"] = {
139448,
},
["Motriz Arcana"] = {
139459,
},
["Polvo de sueño"] = {
139488,
},
["Desbloqueando portón antiguo"] = {
139489,
},
["Trampa de runa de Escarcha"] = {
139490,
},
["Poción de pasos ligeros"] = {
139492,
},
["Una roca común"] = {
139495,
},
["Pescar con lanza Hojaescoria"] = {
139505,
},
["Silbido"] = {
327618,
},
["Alasangre acorazado"] = {
139595,
},
["Destruir colector de maná Atracasol"] = {
139603,
},
["Encantar arma: tiranía gloriosa"] = {
139631,
},
["Conjuro de Vu"] = {
139657,
},
["Destruir foco de maná del Kirin Tor"] = {
139736,
},
["Apertura de cofre tormentoso"] = {
139770,
},
["Alfeñique Zandalari"] = {
139932,
},
["Monicaco Zandalari"] = {
139933,
},
["Gorgojo Zandalari"] = {
139934,
},
["Lanzar semillas de cantaflor"] = {
139975,
},
["Lanzar semillas de culebraíz"] = {
139977,
},
["Lanzar semillas enigma"] = {
139978,
},
["Lanzar semillas de bulbomago"] = {
139981,
},
["Lanzar semillas de cactus Cortaviento"] = {
139983,
},
["Lanzar semillas de hojarraptor"] = {
139986,
},
["Magnificencia de cuero"] = {
140040,
},
["Magnificencia de escamas"] = {
140041,
},
["Corazón del Dragón"] = {
140050,
},
["Diamante primigenio"] = {
140060,
},
["Insignia del Embate de los Atracasol"] = {
140143,
},
["Insignia superior del Embate de los Atracasol"] = {
140144,
},
["Insignia de la Ofensiva del Kirin Tor"] = {
140145,
},
["Insignia superior de la Ofensiva del Kirin Tor"] = {
140147,
},
["Insignia del Asalto del Shadopan"] = {
140152,
},
["Desbloqueando tesoro funerario de Lei Shen"] = {
140156,
},
["Summon Image of Wrathion"] = {
140195,
},
["Gran mención de la Ofensiva del Kirin Tor"] = {
140226,
},
["Gran mención del Embate de los Atracasol"] = {
140228,
},
["Gran mención del Asalto del Shadopan"] = {
140235,
},
["Cuernoatroz primigenio dorado"] = {
140249,
},
["Cuernoatroz primigenio carmesí"] = {
140250,
},
["Baliza del Kirin Tor"] = {
140295,
},
["Baliza Atracasol"] = {
140300,
},
["Barril de cerveza"] = {
422465,
},
["Estandarte de la Ofensiva del Kirin Tor"] = {
140365,
},
["Estandarte del Embate de los Atracasol"] = {
140370,
},
["Crear mena de hierro fantasma"] = {
141363,
},
["Crear kyparita"] = {
141406,
},
["Pequeño lobo feroz"] = {
141433,
},
["Custodio de bestias"] = {
141434,
},
["Abisal del Espacio Abisal"] = {
141435,
},
["Saltamareas"] = {
141436,
},
["Cabrilla corrupta"] = {
141437,
},
["Acechador Colmillo Torcido"] = {
141446,
},
["Atracador de bolsillo"] = {
141447,
},
["Clamavacío inferior"] = {
141448,
},
["Prole de halcón fénix"] = {
141449,
},
["Tito"] = {
141450,
},
["Diablillo maligno"] = {
141451,
},
["Invisible"] = {
250873,
307195,
},
["Arma"] = {
423956,
423957,
423958,
423959,
423960,
},
["Crear hoja de té verde"] = {
141656,
},
["Crear amapola de lluvia"] = {
141657,
},
["Crear hierbaseda"] = {
141658,
},
["Crear lirio de las nieves"] = {
141659,
},
["Crear seta del inocente"] = {
141660,
},
["Crear hierba profanada"] = {
141661,
},
["Ira primigenia"] = {
289520,
},
["Gahz'rooki"] = {
141789,
},
["Infundir armadura - Cinturón"] = {
141843,
},
["Científico loco"] = {
433079,
},
["Infundir armadura - Coraza"] = {
141861,
},
["Infundir armadura - Botas"] = {
141863,
},
["Infundir armadura - Guantes"] = {
141864,
},
["Infundir armadura - Yelmo"] = {
141865,
},
["Infundir armadura - Leotardos"] = {
141866,
},
["Infundir armadura - Sobrehombros"] = {
141867,
},
["Reductor de cuerpo entero"] = {
141917,
},
["Irisado"] = {
141930,
},
["Tambores de espíritu de Sen'jin"] = {
141970,
},
["Fluido viviente"] = {
142028,
},
["Horror viscoso"] = {
142029,
},
["Pequeña inmundicia"] = {
142030,
},
["Pegaso"] = {
142073,
},
["5.3 Heroic Scenario Loot"] = {
142116,
},
["Chuchería inferior para mascotas"] = {
142204,
},
["Campeón luchador"] = {
143625,
},
["Val'kyr nonata"] = {
1294046,
},
["Dracohalcón rojo acorazado"] = {
142266,
},
["Empacho de Birraguita"] = {
142278,
},
["Pistola géiser del Shadopan"] = {
142325,
},
["Controlar a Jerry"] = {
142372,
},
["5.3 Scenario - Heroic - Push Loot"] = {
142397,
},
["Encantar arma: Acero danzante sangriento"] = {
142468,
},
["Encantar arma: Espíritu de conquista"] = {
142469,
},
["Dracohalcón azul acorazado"] = {
142478,
},
["Caravana errante de cuidahogar"] = {
142515,
},
["Bestia mushan fornida de luchador"] = {
142641,
},
["Pulso"] = {
215264,
},
["Nova"] = {
1272755,
},
["Dragón hada encantado"] = {
142878,
},
["Anciano floreciente"] = {
142880,
},
["5.3 Scenario - Heroic - Push Loot (Guaranteed Loot)"] = {
142901,
},
["Amarradero de hierro"] = {
142905,
},
["Caballo de guerra fantasmal vinculahierro"] = {
142910,
},
["Confalón de batalla Lanza Negra"] = {
142915,
},
["Flauta de Xan'tish"] = {
142917,
},
["Palo de lluvia"] = {
142920,
},
["Dejar cajón de suministros"] = {
142933,
},
["Listo para explotar"] = {
275892,
},
["Clavar estandarte Lobo Gélido"] = {
143414,
151088,
},
["Paño celestial y sus usos"] = {
143626,
},
["Invocar a Zeradar"] = {
143637,
},
["Pellejo magnífico endurecido y sus usos"] = {
143644,
},
["Lingote de trillium equilibrado y sus usos"] = {
143646,
},
["Lanzar Antorcha de llama salvaje"] = {
143654,
},
["Robopillo"] = {
143703,
143714,
},
["Sagacillo"] = {
143732,
},
["Pira funeraria"] = {
447565,
447567,
},
["Thunderlord Cache Quest Credit"] = {
143926,
},
["Agua restauradora"] = {
405097,
},
["Orgullo"] = {
166361,
},
["Marca de arrogancia"] = {
429241,
436461,
},
["Quest - Default Interact Objective Placement Visual State"] = {
144373,
},
["Llama ancestral"] = {
403545,
408821,
},
["Pequeño Dienteluna"] = {
144761,
},
["Embozo de Dienteluna"] = {
144787,
},
["Quilen guardián"] = {
435115,
},
["Sopa de fideos"] = {
149026,
},
["Sopa de fideos Deluxe"] = {
144959,
},
["Sopa de fideos Tesoro Pandaren"] = {
144960,
},
["Kit de carrito de fideos"] = {
145038,
},
["Kit de carrito de fideos Deluxe"] = {
145061,
},
["Kit de carrito de fideos Tesoro Pandaren"] = {
145062,
},
["Carrito de fideos"] = {
145166,
},
["Carrito de fideos Deluxe"] = {
145169,
},
["Carrito de fideos Tesoro Pandaren"] = {
145196,
},
["Dienteluna"] = {
145133,
},
["Kit de carrito de fideos Maxi"] = {
145167,
},
["Kit de carrito de fideos Maxi Deluxe"] = {
145170,
},
["Kit de carrito de fideos Maxi Tesoro Pandaren"] = {
145197,
},
["Aspecto de Dienteluna"] = {
145255,
},
["Cortes de poma sazonada"] = {
145305,
},
["Sopa de flores especiada"] = {
145307,
},
["Helado de mango"] = {
145308,
},
["Delicia de granjero"] = {
145309,
},
["Champiplenos rellenos"] = {
145310,
},
["Tortilla de huevos de Plumaseda esponjosa"] = {
145311,
},
["Reunir brebaje"] = {
145333,
},
["Xu Fu, cachorro de Xuen"] = {
145696,
},
["Chi-Zi, cría de Chi-Ji"] = {
145697,
},
["Yu'la, estirpe de Yu'lon"] = {
145698,
},
["Zao, cría de Niuzao"] = {
145699,
},
["Glifo de ángeles"] = {
148275,
},
["Pergamino de resurrección"] = {
442201,
},
["Arrogancia"] = {
234113,
},
["Disposición"] = {
145955,
146019,
146025,
},
["Item - Attacks Proc Intellect"] = {
146047,
148898,
148907,
},
["Robustez de Niuzao"] = {
146193,
},
["Aluvión de Xuen"] = {
146195,
},
["Esencia de Yu'lon"] = {
146197,
440836,
},
["Espíritu de Chi-Ji"] = {
146199,
},
["Item - Spells Proc Crit"] = {
146219,
},
["Crear cinturón"] = {
146236,
146259,
146268,
146276,
168682,
168705,
168718,
168731,
168744,
168757,
181719,
185216,
187906,
187918,
187926,
187934,
240417,
242854,
252887,
254631,
254632,
254633,
254778,
294412,
400676,
421766,
},
["Crear botas"] = {
146237,
146260,
146269,
146277,
252884,
254624,
254625,
254626,
254780,
400678,
421756,
469460,
},
["Crear pechera"] = {
146238,
146261,
146270,
240412,
242856,
252891,
254641,
254642,
254645,
254775,
400668,
421761,
},
["Crear guantes"] = {
146239,
146263,
146271,
146279,
400682,
421758,
},
["Crear yelmo"] = {
146240,
146264,
146272,
146280,
168685,
168708,
168721,
168734,
168747,
168760,
181725,
185213,
187903,
187915,
187923,
187931,
240414,
242859,
252895,
254646,
254648,
254649,
254783,
400665,
421763,
},
["Crear leotardos"] = {
146241,
146265,
146273,
146281,
400671,
421764,
},
["Crear sobrehombros"] = {
146242,
146266,
146274,
146282,
168683,
168706,
168719,
168732,
168745,
168758,
181731,
},
["Crear brazal"] = {
146243,
146267,
146275,
146283,
168084,
168712,
168725,
168738,
168751,
168764,
181721,
185205,
187899,
187911,
187919,
187927,
240411,
242842,
252890,
254617,
254622,
254623,
254776,
294418,
},
["Crear anillo"] = {
146244,
168103,
168681,
168704,
168717,
168730,
168743,
168756,
181730,
185217,
187907,
240418,
242862,
252883,
254781,
400686,
421773,
},
["Crear capa"] = {
146246,
168679,
168702,
168715,
168728,
168741,
168754,
181723,
185219,
187909,
240420,
242857,
252892,
254774,
294408,
400684,
421753,
},
["Crear togas"] = {
146278,
},
["Item - Proc Critical Strike"] = {
146286,
177071,
},
["Contemplación interior"] = {
146323,
},
["Maniobras defensivas"] = {
146344,
},
["Recoger grano"] = {
146349,
},
["Táctico"] = {
146395,
},
["Esencia de Wrathion"] = {
146428,
},
["Tambores de ira"] = {
146555,
146613,
},
["Llave esqueleto"] = {
146589,
},
["Arco de explosión"] = {
389082,
},
["Shadowmoonwell: Quest Completion"] = {
146611,
},
["Sable de guerra kaldorei sañoso"] = {
146615,
},
["Caballo de guerra esquelético sañoso"] = {
146622,
},
["Medallón de tenacidad artesanal de Gladiador malévolo"] = {
146638,
},
["Glifo de Esqueleto"] = {
148266,
},
["Glifo de Evaporación"] = {
148271,
},
["Tótem del vacío"] = {
176274,
},
["Trampa para el alma de Gul'dan"] = {
146915,
},
["Elixir de sabiduría duradero"] = {
146939,
},
["Glifo de Pilar de luz"] = {
148274,
},
["Glifo del Maestro de armas"] = {
148292,
},
["Glifo de Elemental desatado"] = {
148270,
},
["Forjando la trampa para el alma de Gul'dan"] = {
147002,
},
["Cristal canto"] = {
147055,
},
["Glifo de Himnos inspirados"] = {
148278,
},
["Mini Joyatrón"] = {
147124,
},
["Libro de las Eras"] = {
147226,
},
["Resguardo espiritual"] = {
1294330,
},
["Entereza de Niuzao"] = {
440838,
},
["Lanzar desafío"] = {
147286,
},
["Pluma de Viento"] = {
148521,
},
["Carga de eternidad"] = {
147343,
},
["Maestro de armas"] = {
148114,
},
["Bocado"] = {
1229382,
},
["Elixir de espíritus deambulantes"] = {
147412,
},
["Uno con la Naturaleza"] = {
147420,
},
["Crear yelmo de clase"] = {
147433,
147434,
147435,
},
["Rocío de mañana eterna"] = {
147476,
},
["Destruyendo"] = {
347129,
},
["Cuervo tormentoso"] = {
147595,
},
["Abrir alijo de armaduras"] = {
147597,
148099,
148103,
148104,
},
["Faltriquera de monedas intemporales"] = {
147598,
},
["Gorila"] = {
446434,
},
["Abriendo tesoro hundido"] = {
147604,
},
["Yelmo de bisoño maldito"] = {
147643,
},
["Lluvia de ranas"] = {
147709,
},
["Cabeza cercenada de escama carmesí"] = {
147728,
},
["Glifo del Sha"] = {
148276,
},
["Glifo de Espìritus de raptores"] = {
148281,
},
["Glifo de Ancestros persistentes"] = {
148282,
},
["Activando"] = {
302513,
302624,
309460,
312743,
335664,
351760,
390961,
},
["Esqueleto"] = {
147963,
},
["Elemental desatado"] = {
147970,
},
["Evaporación"] = {
147971,
},
["Pilar de luz"] = {
147974,
},
["Reloj de bronce curioso"] = {
147985,
147988,
},
["Invocar barco aterrador Vazuvius"] = {
148026,
},
["Duendecillo Hojaniza"] = {
148046,
},
["Cría de grulla azur"] = {
148047,
},
["Bombita Mechanegra"] = {
148049,
},
["Chiribita rubí"] = {
148050,
},
["Parrandero de achicoria"] = {
148051,
},
["Prole de víboris mortal"] = {
148052,
},
["Brote de Y'Shaarj"] = {
148058,
},
["Brote de sha pegajoso"] = {
148059,
},
["Bailarín de niebla jade"] = {
148060,
},
["Kovok"] = {
148061,
},
["Llama agorera"] = {
148062,
},
["Elemental de cerveza apestosa"] = {
148063,
},
["Cangrejo Pinzaespina"] = {
148066,
},
["Ranita tragona"] = {
148067,
},
["Himnos inspirados"] = {
148074,
},
["Espìritu de raptor"] = {
148079,
},
["Ancestros persistentes"] = {
148080,
},
["Invocar familiar elemental"] = {
148118,
},
["\"Caballero gentil\""] = {
148206,
},
["Consumir comida asquerosa de ogros"] = {
148238,
},
["\"Princesita\""] = {
148244,
},
["\"Pirata aterrador\""] = {
148245,
},
["Gran lazo rosa"] = {
148246,
},
["Máscara de la ira"] = {
148361,
},
["Máscara de la duda"] = {
148365,
},
["Máscara del miedo"] = {
148366,
},
["Máscara del odio"] = {
148367,
},
["Máscara de la violencia"] = {
148368,
},
["Defensor celestial"] = {
149228,
},
["Majara"] = {
148373,
},
["Incensario de agonía eterna"] = {
148385,
},
["Ceniza negra"] = {
148386,
},
["Ceniza blanca"] = {
148388,
},
["Engendro de Galakras"] = {
148392,
},
["Lobo de guerra Kor'kron"] = {
148396,
},
["Gigante Kor'kron"] = {
148417,
},
["Espinete vengativo"] = {
148427,
},
["Bestia mushan de pellejo de ceniza"] = {
148428,
},
["Juramento de vigía del fuego"] = {
148429,
},
["Vientos del tiempo"] = {
148446,
},
["Dragón nimbo de ónice tronador"] = {
148476,
},
["Niebla de jade"] = {
148523,
},
["Hierba con resplandor tenue"] = {
148525,
},
["Seda pegajosa"] = {
148526,
},
["Cría de plaga de Gu'chi"] = {
148527,
},
["Caparazón del hundidor"] = {
148528,
},
["Rima del marinero perdido en el tiempo"] = {
148529,
},
["Espinete armonioso"] = {
148530,
},
["Palabra de arrabio de Ordos"] = {
148533,
},
["Campanilla de muerte Ordon"] = {
148534,
},
["Llama caída"] = {
148537,
},
["Dagas de llama negra"] = {
148538,
},
["Piedra de lluvia"] = {
148547,
},
["Piedra de ventisca"] = {
148548,
},
["Piedra cinérea"] = {
148549,
},
["Piedra de ocaso"] = {
148550,
},
["Espíritu Fuego de Jade"] = {
148552,
},
["Fogón eterno"] = {
148553,
},
["Esporas extrañas"] = {
148554,
},
["Musgo de oro"] = {
148558,
},
["Grog espectral"] = {
148565,
},
["Pequeño ayudante podrido"] = {
148567,
},
["Utilizando controlador de volador"] = {
148577,
},
["Going Undercover: Force Reaction"] = {
148593,
},
["Barnacle Crew Despawn Aura"] = {
148596,
},
["Invocar tripulación del Percebe"] = {
148597,
},
["Dragón nimbo de Gladiador tiránico"] = {
148618,
},
["Dragón nimbo de Gladiador severo"] = {
148619,
},
["Dragón nimbo de Gladiador orgulloso"] = {
148620,
},
["Núcleo cauterizador"] = {
148623,
},
["Mushan de pellejo de ceniza furioso"] = {
148626,
},
["Señal de advertencia"] = {
148627,
},
["Farolillo volador"] = {
148684,
},
["Invocar maestro cervecero espectral"] = {
148732,
},
["Invocar viajero del viento espectral"] = {
148733,
},
["Invocar tejedor de niebla espectral"] = {
148734,
},
["Crear collarín"] = {
148740,
},
["Crear bibelot"] = {
148746,
},
["Parapente dorado"] = {
148773,
},
["Force Cast - Journal 1 Response"] = {
148863,
},
["Force Cast - Journal 2 Response"] = {
148864,
},
["Force Cast - Journal 3 Response"] = {
148866,
},
["Cubo de manzanas"] = {
1315433,
},
["Chispas"] = {
219574,
},
["Item - Heals Proc Intellect"] = {
148909,
},
["Beber brebaje del mono marchoso"] = {
305441,
},
["Danger Detector Jump"] = {
149013,
},
["Carrerilla peligrosa"] = {
149018,
},
["P.E.D.O. de dragón"] = {
149023,
},
["Invocando el Corazón de Fernus"] = {
149073,
},
["Crear cristal de sha"] = {
149087,
},
["Extraer"] = {
170978,
},
["Faltriquera de sabiduría duradera"] = {
149222,
},
["Faltriquera descomunal de sabiduría duradera"] = {
149223,
},
["Vision of Time Scene 1"] = {
149370,
},
["Vision of Time Scene 2"] = {
149371,
},
["Vision of Time Scene 3"] = {
149372,
},
["Vision of Time Scene 4"] = {
149373,
},
["Vision of Time Scene 5"] = {
149374,
},
["Vision of Time Scene 6"] = {
149375,
},
["Pólvora de Roca Negra"] = {
149511,
},
["Sabotear cañón"] = {
149517,
},
["Can de trasiego de Alterac"] = {
149787,
},
["Bengala de D'kaan"] = {
149791,
},
["Murquijote"] = {
149792,
},
["Hacha de Garloc"] = {
149797,
},
["Hipogrifo esmeralda"] = {
149801,
},
["Goblin del tesoro"] = {
149810,
},
["Jog"] = {
149821,
},
["Alas de agua"] = {
149855,
},
["Espada de Kroga"] = {
149882,
},
["Martillo de Rakish"] = {
149926,
},
["Damage Absorber - Gives Speed Boost"] = {
149935,
},
["Far From Invulnerable: Garloc's Axe Picked Up"] = {
150065,
},
["Far From Invulnerable: Kroga's Blade Picked Up"] = {
150066,
},
["Make Powerup Near Mineral Nodes"] = {
150081,
},
["Far From Invulnerable: Rakish's Hammer Picked Up"] = {
150093,
},
["Cancel Aura"] = {
272922,
},
["Agarre de Señor del Trueno"] = {
150258,
},
["Sello de Karabor"] = {
150317,
},
["OnDamage Proc Detector"] = {
150355,
},
["Espíritu de furia de fuego"] = {
150806,
},
["QA Test Spell -  [DNT]"] = {
150808,
},
["Prisión de vacío"] = {
181098,
},
["Cavando"] = {
259523,
},
["Pulverizador de rabia de jabalí"] = {
150916,
},
["Power Lobber Missile - Tripwire"] = {
150929,
},
["Haz de cristal de melosita"] = {
151050,
151536,
151724,
},
["10.º aniversario de WoW"] = {
150986,
},
["Grieta del Vacío"] = {
472696,
472852,
472859,
472866,
},
["Talismanes de vinculación"] = {
151085,
},
["Huevo vacío"] = {
456505,
},
["Vínculo elemental"] = {
399242,
400128,
},
["Teletransporte a: Minas de escoria machacasangre"] = {
151895,
},
["Adaptación"] = {
336135,
},
["Sabotear máquina de guerra"] = {
152324,
},
["Témpano gélido de Bipsi"] = {
152421,
},
["Armas de la Horda de Hierro"] = {
152666,
152675,
},
["Agonía mortal"] = {
278659,
},
["Send Event"] = {
225483,
},
["Secuestrar gronn de hierro"] = {
152823,
},
["Atrapa-potenciadores"] = {
316043,
},
["Solución de Gazlowe"] = {
152958,
},
["Los últimos ritos"] = {
304129,
},
["RRP Test Spell"] = {
153061,
193616,
},
["Invocar ancestros"] = {
1264356,
},
["Aura"] = {
425472,
},
["Atracacielos férreo"] = {
153489,
},
["Crear mena de hierro draénico"] = {
153702,
},
["Volátil"] = {
335282,
},
["Crear mena de plata"] = {
153811,
},
["Crear mena de estaño"] = {
153812,
},
["Crear mena de oro"] = {
153813,
},
["Crear mena de hierro"] = {
153814,
},
["Crear mena de torio"] = {
153815,
},
["Crear mena de veraplata"] = {
153816,
},
["Crear mena de mitril"] = {
153817,
},
["Crear mena de hierro vil"] = {
153818,
},
["Crear mena de adamantita"] = {
153819,
},
["Crear mena de eternio"] = {
153820,
},
["Crear mena de korio"] = {
153821,
},
["Crear mena de cobalto"] = {
153822,
},
["Crear mena de saronita"] = {
153823,
},
["Crear mena de obsidium"] = {
153824,
},
["Crear mena de elementium"] = {
153825,
},
["Crear mena de pirita"] = {
153826,
},
["Granada pegajosa"] = {
168655,
},
["Crear lengua de víboris"] = {
153838,
},
["Crear liquen antiguo"] = {
153839,
},
["Crear velo de Azshara"] = {
153841,
},
["Crear carolina"] = {
153842,
},
["Crear brezospina"] = {
153843,
},
["Crear hierba cardenal"] = {
153844,
},
["Crear flor de ceniza"] = {
153845,
},
["Crear ortiga mortal"] = {
153846,
},
["Crear dientes de dragón"] = {
153847,
},
["Crear hojasueño"] = {
153848,
},
["Crear gloria de ensueño"] = {
153849,
},
["Crear raíz de tierra"] = {
153850,
},
["Crear pálida"] = {
153851,
},
["Crear pasto vil"] = {
153852,
},
["Crear hoja de fuego"] = {
153853,
},
["Crear flor de fuego"] = {
153854,
},
["Crear champiñón fantasma"] = {
153855,
},
["Crear trébol de oro"] = {
153856,
},
["Crear sansam dorado"] = {
153857,
},
["Crear espina de oro"] = {
153858,
},
["Crear musgo de tumba"] = {
153859,
},
["Crear gromsanguina"] = {
153860,
},
["Crear flor de corazón"] = {
153861,
},
["Crear setelo"] = {
153862,
},
["Crear espina de hielo"] = {
153863,
},
["Crear mostacho de Khadgar"] = {
153864,
},
["Crear sangrerregia"] = {
153865,
},
["Crear flor exánime"] = {
153866,
},
["Crear vidarraíz"] = {
153867,
},
["Crear marregal"] = {
153868,
},
["Crear cardo de maná"] = {
153869,
},
["Crear salviargenta de montaña"] = {
153870,
},
["Crear flor abisal"] = {
153871,
},
["Crear vid pesadilla"] = {
153872,
},
["Crear loto cárdeno"] = {
153873,
},
["Crear velada"] = {
153874,
},
["Crear musgopena"] = {
153875,
},
["Crear viñaviento"] = {
153876,
},
["Crear alga estranguladora"] = {
153877,
},
["Crear solea"] = {
153878,
},
["Crear cardopresto"] = {
153879,
},
["Crear rosa de Talandra"] = {
153880,
},
["Crear teropiña"] = {
153881,
},
["Crear lirio atigrado"] = {
153882,
},
["Crear jazmín Crepuscular"] = {
153883,
},
["Crear colátigo"] = {
153884,
},
["Crear acérita salvaje"] = {
153885,
},
["Crear mena de titanio"] = {
153890,
},
["Debug - Garrison - Spellbar- Parent"] = {
153915,
},
["Dar arma"] = {
267594,
326069,
},
["Zancaalta mecánica"] = {
153982,
},
["Llamar a Thaelin Yunqueoscuro"] = {
154042,
},
["Crear un lingote de acero draénico"] = {
154161,
},
["Aprender especialización de fortaleza: Portal de regreso"] = {
154471,
},
["Update Player Phase/Auras After 0.5 Sec"] = {
154665,
},
["Seguidor: Forjadora de armas Na'Shra"] = {
154672,
},
["Ruedita chocona"] = {
154694,
},
["Topadorita chocona"] = {
154696,
},
["Cañoncito chocón"] = {
154697,
},
["Morterito chocón"] = {
154698,
},
["Lanzallamitas chocón"] = {
154699,
},
["Crear tonque inferno"] = {
154701,
},
["Sal de roca"] = {
154807,
},
["Administrando antídoto"] = {
154883,
},
["Invocar Portal Oscuro miniatura"] = {
154919,
},
["Abriendo cofre"] = {
155038,
168128,
170675,
411436,
},
["Cuerno de guerra del Maestro de arena"] = {
155042,
},
["Liberando"] = {
340096,
},
["Holograma personal"] = {
155111,
162214,
},
["Cuerpo ardiente"] = {
194067,
},
["Refinar meteorito"] = {
155445,
},
["Colmillo Elekk acorazado"] = {
155447,
},
["Champiñón del destino"] = {
155449,
},
["Ardilla hervida al vacío"] = {
155485,
},
["Suero rejuvenecedor"] = {
326376,
},
["enchant gloves - test"] = {
155692,
},
["Cuervo aterrador"] = {
155741,
},
["Prole aterradora"] = {
155748,
},
["Estrellita de hierro"] = {
155838,
},
["Gorra de buceo de piel de rana"] = {
155853,
},
["Mina de tropiezo de la Horda de Hierro"] = {
155918,
},
["Avivar la llama"] = {
432442,
433362,
},
["Machacamisiles de Oglethorpe"] = {
156050,
162202,
},
["Filamento de megavatios"] = {
156061,
162203,
},
["Frasco de agilidad draénico superior"] = {
156064,
156569,
},
["Frasco de versatilidad de Draenor"] = {
156067,
156072,
},
["Frasco Draenor de celeridad"] = {
156069,
},
["Frasco de intelecto draénico"] = {
156070,
156563,
},
["Frasco de fuerza draénico"] = {
156071,
156564,
},
["Frasco de agilidad draénico"] = {
156073,
156561,
},
["Frasco Draenor de armadura"] = {
156074,
156567,
},
["La solución inmediata de Thaelin"] = {
156075,
},
["Frasco de aguante draénico"] = {
156077,
156568,
},
["Frasco Draenor de celeridad superior"] = {
156078,
},
["Frasco de intelecto draénico superior"] = {
156079,
156571,
},
["Frasco de fuerza draénico superior"] = {
156080,
156572,
},
["Frasco de versatilidad de Draenor superior"] = {
156081,
},
["Frasco Draenor de espíritu superior"] = {
156082,
},
["UNUSED"] = {
156083,
156481,
156562,
156565,
156566,
156570,
156573,
156574,
156575,
},
["Frasco de aguante draénico superior"] = {
156084,
156576,
},
["Ráfaga de bomba de alquitrán"] = {
156101,
},
["Sombras convulsivas"] = {
176874,
},
["Encogemundos"] = {
156132,
162206,
},
["Choque de lava"] = {
273448,
},
["Poción de agilidad draénica"] = {
156423,
156577,
},
["Poción de intelecto draénica"] = {
156426,
156578,
},
["Poción de fuerza draénica"] = {
156428,
156579,
},
["Poción de versatilidad draénica"] = {
156430,
156580,
},
["Poción de maná canalizado draénica"] = {
156432,
156581,
},
["Poción de maná draénica"] = {
156436,
156582,
},
["Tónico sanador"] = {
156438,
172540,
},
["Poción de rejuvenecimiento draénica"] = {
156445,
156584,
},
["Estrella de la oscuridad"] = {
369774,
397632,
397634,
397636,
},
["Piedra filosofal draénica"] = {
156560,
157136,
},
["Aceite creciente"] = {
156585,
},
["Caldera del alquimista"] = {
160434,
},
["Catalizador alquímico"] = {
156587,
},
["Catalizador alquímico - Epilobio"] = {
156588,
},
["Catalizador alquímico - Atrapamoscas"] = {
156589,
},
["Catalizador alquímico - Borraja"] = {
156590,
},
["Alquimia primigenia"] = {
156591,
},
["Catalizador alquímico - Orquídea"] = {
156592,
},
["Catalizador alquímico - Loto"] = {
156593,
},
["Un tratado sobre la alquimia de Draenor"] = {
156614,
},
["Suero de mutación"] = {
156624,
},
["Recuerdo del veterano de Lobo Gélido"] = {
156654,
},
["Buzón gomoso"] = {
156756,
},
["Silenciador neural"] = {
156779,
},
["Newer Holy Hand Grenade of the Resistance"] = {
156899,
},
["Romper sello"] = {
356221,
},
["modelo"] = {
157016,
},
["Tallo roto de hierbaescarcha"] = {
157022,
},
["Tallo roto de epilobio"] = {
157023,
},
["Icor de atrapamoscas de Gorgrond"] = {
157024,
},
["Pétalo de borraja"] = {
157025,
},
["Pétalo de florflechada de Nagrand"] = {
157027,
},
["Pétalo de orquídea de Talador"] = {
157028,
},
["Veredicto final"] = {
337247,
},
["Walter"] = {
157066,
},
["Seforio de Roca Negra"] = {
157067,
},
["Fragmento de Roca Negra"] = {
157516,
},
["Pepita de hierro genuino"] = {
157517,
},
["Sombrero de fruta hipnotizante"] = {
157737,
},
["Cebo para rata"] = {
157933,
},
["Triturador de almas"] = {
176602,
},
["Cebo para vagador agnato"] = {
158031,
},
["Tomando la temperatura"] = {
158033,
},
["Cebo para durmiente gordo"] = {
158034,
},
["Cebo para esturión ciego de lago"] = {
158035,
},
["Cebo para amonita de fuego"] = {
158036,
},
["Cebo para escorpión marino"] = {
158037,
},
["Cebo para anguila tragona abisal"] = {
158038,
},
["Cebo para pez cola de látigo de aguas negras"] = {
158039,
},
["Invocación"] = {
168459,
},
["Pequeabominación"] = {
158261,
},
["Purificar el alma"] = {
158278,
},
["Item - Dummy - 6.0 Ilvl Example Aura"] = {
158316,
},
["Item - Dummy - 6.0 Ilvl Example Aura [Wordy]"] = {
158352,
},
["Sombrero de safari salvaje"] = {
158474,
},
["Forzar celebración"] = {
158483,
},
["Patata caliente de goblin"] = {
158484,
},
["Sombrero de safari"] = {
158486,
},
["Competencia goblin de físicoculturismo"] = {
158490,
},
["Pelota de playa de cuero"] = {
158515,
},
["Sorpresa de oso polar"] = {
158526,
},
["Emboscar libélula"] = {
158533,
},
["Controlador de mentes"] = {
158581,
},
["Disipación Arcana"] = {
158647,
},
["Liberar las llamas"] = {
158653,
},
["Debug - Cuartel - Evento de ataque - Barra de hechizos"] = {
158680,
},
["Feromonas de pez"] = {
158693,
},
["Soplo de golpe crítico"] = {
158877,
158880,
158892,
158907,
},
["Soplo de celeridad"] = {
158878,
158893,
158895,
158908,
},
["Soplo de maestría"] = {
158879,
158894,
158909,
158910,
},
["Aliento de versatilidad"] = {
158881,
158896,
158911,
},
["Regalo de golpe crítico"] = {
158884,
158887,
158899,
158914,
},
["Regalo de celeridad"] = {
158885,
158900,
158902,
158915,
},
["Regalo de maestría"] = {
158886,
158901,
158916,
158917,
},
["Regalo de versatilidad"] = {
158889,
158903,
158918,
},
["Desechos de pellejo de animal crudo"] = {
159069,
},
["Caza"] = {
1245050,
1245054,
1253219,
},
["Marca del Señor del Trueno"] = {
159235,
},
["Marca de la Mano Destrozada"] = {
159236,
},
["Restos pequeños"] = {
159296,
},
["Monta el viento"] = {
390783,
},
["Zanahoria loca"] = {
159581,
},
["Hambre insaciable"] = {
183942,
353699,
364752,
},
["Marca de Grito de guerra"] = {
159671,
},
["Marca de Lobo Gélido"] = {
159672,
},
["Marca de Sombraluna"] = {
159673,
},
["Marca de Roca Negra"] = {
159674,
},
["Aluvión congelado"] = {
159904,
},
["Mapa de tesoro: Cresta Pirofrío"] = {
159960,
},
["Flores misteriosas"] = {
160093,
},
["Seguidor: Lokra"] = {
160096,
},
["Invoca equipo de morteros enano"] = {
160178,
},
["Un tratado sobre minería en Draenor"] = {
160315,
},
["Un compendio de las hierbas de Draenor"] = {
160319,
},
["Una guía para desollar en Draenor"] = {
160321,
},
["Guía de pesca para Draenor"] = {
160326,
},
["Introducción a la cocina de Draenor"] = {
160360,
},
["Susurros irritantes"] = {
222046,
},
["Pico de hacha mecánico"] = {
160403,
162209,
},
["Alma atormentada"] = {
1306916,
},
["Crear reliquia"] = {
243074,
253033,
254785,
254786,
254787,
254788,
254789,
254790,
254791,
254792,
254793,
254794,
},
["Llamas inestables"] = {
279899,
},
["Botas humeantes"] = {
160688,
},
["Garrison - Event - Roll Random Event, Stage 1 (Force Alternate Stage 1 Attack)"] = {
160713,
},
["Festín de sangre"] = {
160740,
173978,
},
["Alcohol excepcional"] = {
160748,
},
["Objeto - Ataques Proc Golpe crítico"] = {
160819,
},
["Garrison Attack - Debug Event - Begin"] = {
160870,
},
["Garrison Attack - Debug Event - Start Stage 1"] = {
160871,
},
["Fortaleza - Ataque - Limpieza de ataque"] = {
160875,
},
["Garrison Attack - Debug Event - Progress - Stage 1 and 2"] = {
160876,
},
["Debug - Garrison - Spellbar - Attack Debug Event"] = {
160878,
},
["Festín marino"] = {
160914,
173979,
},
["Suculento filete de elekk"] = {
160958,
},
["Jamón de Roca Negra"] = {
160962,
},
["Talbuk salteado"] = {
160966,
},
["Bestia del río estofada"] = {
160968,
},
["Crepas de rylak"] = {
160969,
},
["Salchichas de uñagrieta"] = {
160971,
},
["Escorpión al vapor"] = {
160973,
},
["Tragona a la parrilla"] = {
160978,
},
["Estofado de esturión"] = {
160979,
},
["Pasteles de durmiente gordo"] = {
160981,
},
["Calamares picantes"] = {
160982,
},
["Sopa de pez vagador"] = {
160983,
},
["Platillo de mar y tierra de Talador"] = {
160984,
},
["Barbacoa de Roca Negra"] = {
160986,
},
["Estofado gélido"] = {
160987,
},
["Sorpresa de durmiente"] = {
160989,
},
["Crepas de calamares"] = {
160999,
},
["Sopa de pescado de Gorgrond"] = {
161000,
},
["Pez sable curvado pequeño"] = {
161131,
},
["Elixir de claridad"] = {
161135,
},
["Pez sable curvado"] = {
161225,
},
["Pez sable curvado enorme"] = {
161226,
},
["Vagador sin quijada pequeño"] = {
161230,
},
["Esturión ciego de lago pequeño"] = {
161231,
},
["Durmiente gordo pequeño"] = {
161232,
},
["Amonita de fuego pequeña"] = {
161234,
},
["Escorpión marino pequeño"] = {
161237,
},
["Anguila tragona abisal pequeña"] = {
161241,
},
["Pez colátigo de Aguasnegras pequeño"] = {
161261,
},
["Pez colátigo de Aguasnegras"] = {
161266,
},
["Anguila tragona abisal"] = {
161267,
},
["Escorpión marino"] = {
161269,
},
["Amonita de fuego"] = {
161270,
},
["Esturión ciego de lago"] = {
161272,
},
["Durmiente gordo"] = {
161273,
},
["Vagador sin quijada"] = {
161274,
},
["Pez colátigo de Aguasnegras enorme"] = {
161275,
},
["Anguila tragona abisal enorme"] = {
161276,
},
["Escorpión marino enorme"] = {
161277,
},
["Amonita de fuego enorme"] = {
161279,
},
["Esturión ciego de lago enorme"] = {
161281,
},
["Durmiente gordo enorme"] = {
161283,
},
["Vagador sin quijada enorme"] = {
161284,
},
["Arma de fuego S.N.U.R.F."] = {
161398,
},
["Intercambio"] = {
161399,
},
["Joyatrón 5000"] = {
161414,
162218,
},
["Tubérculo de estrellacoria"] = {
161495,
},
["Polluelo real"] = {
161643,
},
["Extractor de gas goren"] = {
161775,
},
["Un tratado sobre la inscripción de Draenor"] = {
161789,
},
["Weapon Visual"] = {
377318,
},
["Antorcha llameante"] = {
244846,
},
["Guía: Separación"] = {
162116,
},
["Jabagélido mecánico casi vivo"] = {
162135,
162210,
},
["Gafas mecanizadas cibergenéticas"] = {
162195,
},
["Gafas mecanizadas para visión nocturna"] = {
162196,
},
["Gafas mecanizadas de plasma"] = {
162197,
},
["Gafas mecanizadas rajaguardia"] = {
162198,
},
["Trituradora de Hierrotriturado"] = {
162199,
},
["Equipo de parapente goblin"] = {
162204,
},
["Despojador a distancia de Findle"] = {
162205,
},
["Hombre sigiloso 54"] = {
162207,
},
["Navaja gnómica suprema"] = {
162208,
},
["Centrifugador agujero de gusano"] = {
162216,
},
["Cañón de trueque"] = {
162217,
},
["Armadura abrasadora"] = {
334456,
},
["Transmorfado"] = {
162313,
},
["Granada de humo"] = {
162334,
},
["Convertir a recursos de la fortaleza"] = {
162367,
170888,
175836,
176549,
189386,
},
["Perla brillante"] = {
162402,
},
["Tintura transmórfica"] = {
162403,
},
["Shiny Bauble Buff TEST"] = {
162426,
},
["Fetiche samedi"] = {
162495,
},
["Aprender especialización de fortaleza: Envío de pescados"] = {
162527,
},
["Munición incendiaria"] = {
264762,
265099,
},
["Gran Elixir de Sombras"] = {
162565,
},
["Pergamino de teletransportación en masa"] = {
162568,
164202,
164203,
},
["Amputando"] = {
162618,
},
["Training Battle-Stone of Testing"] = {
162784,
},
["Baraja de Hierro"] = {
162887,
},
["Baraja de la Luna"] = {
162889,
},
["Baraja de Guerra"] = {
162890,
},
["Baraja de Visiones"] = {
162891,
},
["Polvo encantado"] = {
162906,
},
["Reloj de arena alado"] = {
162914,
},
["Cráneo de guerra"] = {
162916,
},
["Distintivo de caballero"] = {
162918,
},
["Faltriquera del Cuco"] = {
162920,
},
["Amarradero de tormento"] = {
162979,
},
["Bestia de batalla - Piedra de entrenamiento"] = {
162984,
},
["Tormento de guerra"] = {
163024,
},
["Atracador sonriente"] = {
163025,
},
["Dragontina ennegrecida"] = {
163164,
},
["Escama marfunda"] = {
163168,
},
["Escama prismática"] = {
163171,
},
["Dragontina helada"] = {
163179,
},
["Quitina nerubiana"] = {
163186,
214492,
},
["Escama de jormungar"] = {
163188,
},
["Cuero de uñagrieta grueso"] = {
163190,
},
["Cuero impregnado de cristales"] = {
163191,
},
["Escamas viles"] = {
163193,
},
["Pellejo vil"] = {
163195,
},
["Dragontinas abisales"] = {
163202,
},
["Escamas de cobra"] = {
163203,
},
["Escamas de viento"] = {
163204,
},
["Prisma reflector"] = {
163219,
170731,
},
["Naipe de la Luna Negra de Draenor"] = {
163294,
},
["Pirorrelámpago"] = {
163349,
},
["Abrir la puerta"] = {
163381,
},
["Garrison Ambient, Axe Sticks, For Players, Check Target"] = {
163427,
},
["Lente de enfoque prismático"] = {
163441,
170732,
},
["Bomba fétida de penumbra"] = {
163522,
},
["Objeto - 2H Arma proc de daño instantáneo"] = {
163721,
},
["Objeto - 2H Arma proc de daño instantáneo AoE"] = {
163722,
},
["Objeto - Abalorio Proc que invocar al guardián"] = {
163727,
},
["Aprender especialización de fortaleza: Pescando cebo"] = {
163738,
},
["Aprender especialización de fortaleza: Morador de cuevas"] = {
163739,
},
["Mordedura fría"] = {
163759,
},
["Guardián de helada blanca"] = {
163764,
},
["Lanzar pez"] = {
163769,
},
["Vendaje"] = {
258650,
267467,
297415,
303713,
401534,
436889,
},
["C5"] = {
163879,
},
["Haz destellante"] = {
163909,
},
["Lanzallamas QR58"] = {
163949,
},
["Cohete destrozador G-14"] = {
164197,
},
["Prole Terogarra"] = {
164212,
},
["Contrata a Ka'la de los Lobo Gélido"] = {
164268,
},
["Contratar a Daleera Dienteluna"] = {
164316,
},
["Crea un disfraz Sargerei"] = {
164321,
},
["Comunión con Drek'Thar"] = {
164326,
},
["Disfraz goren"] = {
172033,
175832,
},
["Disfraz Sargerei"] = {
164352,
176567,
},
["Invocar a Vexin"] = {
164433,
},
["Iniciar conversación"] = {
262222,
262258,
},
["Garras afiladas"] = {
268517,
},
["Invocar demonio"] = {
180284,
463942,
},
["Aliento robado"] = {
169291,
},
["Anillo de espinas"] = {
164987,
},
["Coloca Efigies de ilusión"] = {
165110,
},
["Traje de goren"] = {
165120,
},
["Encanto Garrasangre"] = {
165185,
},
["Comunión con Nobundo"] = {
165306,
},
["Invocar a Rexxar"] = {
460306,
},
["Versatilidad"] = {
165534,
165543,
},
["Item - 1H Weapon Proc Instant Damage"] = {
165678,
},
["Latigazo del Vacío"] = {
317290,
},
["Aprender especialización de fortaleza: Guardias de la mina"] = {
165728,
},
["Runa de voracidad infinita"] = {
165787,
},
["Vara de fuego de Maestro de guerra"] = {
165804,
},
["Item - Attacks Proc Critical Strike"] = {
165835,
},
["Mejorar armadura"] = {
225158,
225160,
225161,
239242,
},
["Item - Attacks Proc Versatility"] = {
165840,
},
["Aprender especialización de fortaleza: Carros de minería"] = {
165930,
},
["Activar"] = {
352830,
},
["Reparar objeto"] = {
166030,
166153,
166156,
166460,
166481,
166487,
166507,
166509,
166513,
166520,
166526,
166529,
166531,
166574,
166578,
166582,
166586,
166589,
166593,
166599,
166600,
166606,
166611,
166619,
166739,
166744,
166764,
166770,
166788,
166796,
166800,
166801,
166900,
166905,
166909,
166915,
166980,
166985,
167089,
167096,
},
["Mapa del tesoro: Valle Sombraluna"] = {
170681,
},
["Mapa del tesoro: Gorgrond"] = {
170682,
},
["Mapa del tesoro: Talador"] = {
170683,
},
["Mapa del tesoro: Pináculos de Arak"] = {
170684,
},
["Peluche de elekk"] = {
166071,
168849,
},
["Plantando baliza"] = {
166074,
},
["Carnicero"] = {
200554,
},
["Equilibrio"] = {
286027,
},
["Mordedura rabiosa"] = {
328273,
},
["Piedra de hielo"] = {
166301,
},
["Rondador del Vacío"] = {
408063,
},
["Aprender especialización de fortaleza: triturador de rocas"] = {
166323,
},
["Robaalmas"] = {
166353,
},
["Grifo de poder"] = {
166355,
},
["Bastón de hechizos de fuego cristalizado"] = {
166356,
},
["Sangre de ogro"] = {
166357,
},
["Bastón de guerra con hoja grabada"] = {
166359,
},
["Escrito de las Sombras"] = {
166363,
},
["Cristal de arma"] = {
166366,
},
["Cristal grabado"] = {
166430,
},
["Cristal volátil"] = {
166432,
},
["Voltear carta"] = {
166550,
},
["Kit de pulido de la armadura del vindicador"] = {
166592,
},
["Invocar Panza de rana"] = {
166717,
},
["Espectrogrificador 12000"] = {
166806,
},
["Pelando"] = {
315240,
},
["Llave de grillete"] = {
167020,
},
["Quemar cadáver de anciano"] = {
169216,
},
["Cenizas de A'kumbo"] = {
167253,
},
["Petroglífico Lobo Gélido Obsidiano"] = {
167262,
},
["Flor generosa de Ba'ruun"] = {
167268,
},
["Susurros de Rai'vosh"] = {
167273,
},
["Espíritu de Shinri"] = {
174004,
},
["Langostrokmancia"] = {
167326,
},
["Mordedura de denteviento"] = {
167329,
},
["Zomstrok"] = {
167336,
},
["Estrella de hierro pequeña"] = {
167362,
},
["Rebrote otoñal"] = {
167389,
},
["Rebrote del bosque"] = {
167390,
},
["Rebrote de alga"] = {
167392,
},
["Rebrote de Sombranoche"] = {
167394,
},
["Rebrote pícaro"] = {
167395,
},
["Rebrote de sol"] = {
167397,
},
["Haz como un árbol"] = {
167399,
},
["Trampa de hierro"] = {
180609,
},
["Niño espantoso"] = {
167731,
},
["Hipnotizar alimaña"] = {
167839,
},
["Murmullo de Murmur"] = {
167865,
},
["Investigación: Tinta de vinculaguerra"] = {
167948,
},
["Filo dentado"] = {
344311,
},
["Brebaje delicioso"] = {
167982,
},
["Entrega"] = {
311517,
441165,
441166,
},
["Excavación"] = {
455799,
},
["Crear guante"] = {
168115,
168686,
168709,
168722,
168735,
168748,
168761,
181724,
185212,
187902,
187914,
187922,
187930,
240422,
242858,
252889,
254634,
254635,
254636,
254777,
294406,
},
["El delicado ensamblaje de Didi"] = {
168121,
169078,
},
["Establecer nivel"] = {
168143,
168150,
168151,
168242,
168243,
168244,
168389,
},
["Aumentar nivel"] = {
168154,
168155,
168157,
168235,
168236,
168238,
189387,
},
["Reciclar"] = {
168178,
168179,
168180,
174798,
220971,
220972,
220973,
},
["Cohete guiado X-57 \"En el blanco\""] = {
168207,
378089,
},
["Rayo descombobulador preservado"] = {
168224,
},
["Invocar máquina voladora de bolsillo desechable"] = {
168232,
170407,
},
["Fuelle elemental"] = {
184919,
},
["Abalorio artesanal"] = {
168339,
},
["Sistema de entrega personal de \"Aterracielos\""] = {
168343,
},
["Micro-mochila cohete GG-117"] = {
168362,
},
["Pez pescado"] = {
1239108,
},
["Robogallo"] = {
168407,
},
["Capataz"] = {
471902,
},
["Explorador"] = {
374678,
},
["Bruto"] = {
177004,
},
["Carnada de aguijón muelehielo"] = {
168448,
},
["Torretas centinela"] = {
168551,
},
["Guanteletes de poder neumático"] = {
168555,
168653,
},
["Contrata a Ulna Trilladora"] = {
168643,
},
["Contrata Bruma Piedrapresta"] = {
168645,
},
["Vara de burbujas"] = {
168657,
},
["Cría trotacampos"] = {
168668,
},
["Crear arma"] = {
168677,
168700,
168713,
168726,
168739,
168752,
181733,
185222,
187910,
400693,
421776,
},
["Crear abalorio"] = {
168678,
168701,
168714,
168727,
168740,
168753,
181732,
185220,
240421,
242864,
252882,
254782,
400691,
421775,
},
["Crear cuello"] = {
168680,
168703,
168716,
168729,
168742,
168755,
181729,
185218,
187908,
},
["Crear piernas"] = {
168684,
168707,
168720,
168733,
168746,
168759,
181726,
185214,
187904,
187916,
187924,
187932,
240415,
242860,
252886,
254628,
254629,
254630,
254779,
294414,
},
["Crear bota"] = {
168687,
168710,
168723,
168736,
168749,
168762,
181720,
185210,
187901,
187913,
187921,
187929,
240413,
242855,
294416,
},
["Crear cofre"] = {
168688,
168711,
168724,
168737,
168750,
168763,
181722,
185209,
187900,
187912,
187920,
187928,
},
["Rooby galleta"] = {
168697,
},
["Activar conversación"] = {
294854,
},
["Sigilo de Atracción letal"] = {
168793,
},
["Escrito sobre Traslación"] = {
168795,
},
["Libro de Forma de vuelo"] = {
168796,
},
["Pergamino del Toque de fatalidad"] = {
168797,
},
["Vademécum de carterista"] = {
168798,
},
["Tablilla de Lobo fantasmal"] = {
168799,
},
["Grimorio de Convertir demonio"] = {
168800,
},
["Manual de Salto heroico"] = {
168801,
},
["El tratado del carcelero"] = {
168802,
},
["El códice de la ascensión"] = {
168803,
},
["Tela tejemaleficios"] = {
168835,
},
["Bordados tejemaleficios"] = {
168836,
168864,
},
["Manto tejemaleficios"] = {
168837,
},
["Capucha tejemaleficios"] = {
168838,
},
["Leotardos tejemaleficios"] = {
168839,
},
["Guantes tejemaleficios"] = {
168840,
},
["Toga tejemaleficios"] = {
168841,
},
["Brazales tejemaleficios"] = {
168842,
},
["Zapatillas tejemaleficios"] = {
168843,
},
["Cinturón tejemaleficios"] = {
168844,
},
["Capa tejemaleficios potente"] = {
168845,
},
["Capa tejemaleficios liviana"] = {
168846,
},
["Capa tejemaleficios brillante"] = {
168847,
},
["Bolsa tejemaleficios"] = {
168848,
},
["Alfombra reptadora"] = {
168850,
169952,
},
["Alfombra voladora en miniatura"] = {
168851,
},
["Capucha lujosa"] = {
168852,
},
["Toga lujosa"] = {
168853,
},
["Leotardos lujosos"] = {
168854,
},
["Esencia tejemaleficios"] = {
168855,
},
["Cebo de zarpa Cascaluna"] = {
168868,
},
["Cría marina"] = {
168977,
},
["Prototipo de chopper de mekigeniero"] = {
169029,
},
["Prototipo de meca-jarly"] = {
169037,
},
["Piñón de bloqueo Grasenlace"] = {
169076,
},
["Piezas de resorte de engranaje"] = {
169080,
},
["Fragmento luminoso"] = {
169091,
},
["Cristal temporal"] = {
169092,
},
["Fuente de vida"] = {
279875,
},
["Prole Miramuerte"] = {
169220,
},
["Bandera de botas de Tanaan"] = {
169254,
},
["Bandera de anillo de Tanaan"] = {
169255,
},
["Bandera de manos de Tanaan"] = {
169256,
},
["Bandera de muñeca de Tanaan"] = {
169257,
},
["Salvar armadura"] = {
169335,
},
["Serenata Cantaflor pura"] = {
169356,
},
["REUSE"] = {
256010,
},
["Trampa de hierro mejorada"] = {
180610,
},
["Trampa de hierro mortal"] = {
180606,
},
["Misiva de la Legión Ardiente"] = {
169464,
},
["Mapa de estrellas"] = {
177938,
},
["Mochila cohete goblin"] = {
169489,
},
["Imbuir paño"] = {
169508,
170566,
},
["Interrumpe el encanto de Escarcha."] = {
169515,
},
["Microdefensor draenei"] = {
169666,
},
["Guisado de elekk completo"] = {
169692,
},
["Corgi de magma"] = {
169695,
},
["Filete de elekk marinado"] = {
169697,
},
["Entrecot de elekk sazonado"] = {
169701,
},
["Abriendo un cofre de suministros de la Alianza"] = {
169760,
},
["Abriendo un cofre de suministros de la Horda"] = {
169761,
},
["Herrería de Draenor"] = {
169923,
},
["Sastrería de Draenor"] = {
169924,
},
["Peletería de Draenor"] = {
169925,
},
["Joyería de Draenor"] = {
169926,
},
["Interrumpe el encantamiento de tiempo en el objetivo"] = {
169973,
},
["Trozo de elemental"] = {
170221,
},
["Cerdos"] = {
170267,
},
["Chispa de odio el Pequeño"] = {
170268,
},
["Engendro abisal, Engendro del Engendro abisal"] = {
170269,
},
["Ikky"] = {
170270,
},
["Alevín del cielo"] = {
170271,
},
["Diente de león aterrador"] = {
170272,
},
["Cría de hidra"] = {
170273,
},
["Cachorro de fantasma Lobo Gélido"] = {
170274,
},
["Ojo de observación"] = {
170275,
},
["Alma de la Forja"] = {
170276,
177169,
},
["Hijo de Sethe"] = {
170277,
},
["Sirviente de Demidos"] = {
170278,
},
["Terror de pozas"] = {
170279,
},
["Comemenas"] = {
170280,
},
["Cachorro Lobo Gélido"] = {
170281,
},
["Triturapiedras"] = {
170282,
},
["Prole vigilavelo"] = {
170283,
},
["Cazador de frutas"] = {
170285,
},
["Avispa ósea"] = {
170286,
},
["Cría de río albina"] = {
170287,
},
["Escórpido mecánico"] = {
170288,
176732,
},
["Alatormenta"] = {
170289,
},
["Alafuego"] = {
170291,
},
["Cielo Bo"] = {
170292,
},
["Crear una caja bum"] = {
170296,
},
["Can del Núcleo"] = {
170347,
},
["Adaptación rápida"] = {
170397,
182073,
},
["Caja de música de Kowalski"] = {
170398,
},
["Poción de salud de Ashran"] = {
170403,
},
["Mensajero cohete personal"] = {
170406,
},
["Aspecto de asesino de árboles"] = {
170425,
},
["Crear fragmento luminoso"] = {
170440,
},
["Crear cristal temporal"] = {
170443,
},
["Grabadora de LeBlanc"] = {
170453,
178408,
},
["Combinar runas elementales"] = {
170470,
},
["Sujeto al honor"] = {
170493,
},
["Fusta veloz"] = {
170495,
},
["Gafas de rayos X endebles"] = {
170522,
},
["Poción arremolinada de Ashran"] = {
170530,
},
["Suero milagroso de Krixel"] = {
170554,
},
["Bengala de Penny"] = {
170555,
},
["Bengala de auxilio"] = {
285052,
},
["Invocar al maestro de peones/leñadores"] = {
170612,
},
["Gloria de los Señor del Trueno"] = {
170627,
},
["Gloria de los Sombraluna"] = {
170628,
},
["Gloria de los Roca Negra"] = {
170629,
},
["Gloria de los Grito de Guerra"] = {
170630,
},
["Gloria de los Lobo Gélido"] = {
170631,
},
["Quebrándote"] = {
170648,
},
["Recristalizador de taladita"] = {
170701,
173016,
},
["Amplificador de taladita"] = {
170702,
},
["Sortija de hierro resplandeciente"] = {
170704,
},
["Sortija de hierro cambiante"] = {
170705,
},
["Sortija de hierro susurrante"] = {
170706,
},
["Gargantilla de hierro resplandeciente"] = {
170707,
},
["Gargantilla de hierro cambiante"] = {
170708,
},
["Gargantilla de hierro susurrante"] = {
170709,
},
["Sortija Roca Negra resplandeciente"] = {
170710,
},
["Sortija Roca Negra cambiante"] = {
170711,
},
["Sortija Roca Negra susurrante"] = {
170712,
},
["Anillo de taladita resplandeciente"] = {
170713,
},
["Anillo de taladita cambiante"] = {
170714,
},
["Anillo de taladita susurrante"] = {
170715,
},
["Pendiente de taladita resplandeciente"] = {
170716,
},
["Pendiente de taladita cambiante"] = {
170717,
},
["Pendiente de taladita susurrante"] = {
170718,
},
["Taladita de Golpe crítico"] = {
170719,
},
["Taladita de Celeridad"] = {
170720,
},
["Taladita de maestría"] = {
170721,
},
["Taladita de Versatilidad"] = {
170723,
},
["Taladita de Aguante"] = {
170724,
},
["Taladita de Golpe crítico superior"] = {
170725,
},
["Taladita de Celeridad superior"] = {
170726,
},
["Taladita de maestría superior"] = {
170727,
},
["Taladita de Versatilidad superior"] = {
170729,
},
["Taladita de Aguante superior"] = {
170730,
},
["Disfraz de reptador de magma"] = {
170755,
},
["Lar el Calamar"] = {
170774,
},
["Anillo de las promesas rota"] = {
170788,
},
["Paranoia de Zorkra"] = {
170830,
},
["Soplo de Talador"] = {
170833,
},
["Ilusión de reptador de magma"] = {
170839,
},
["Alas flameantes"] = {
170869,
},
["Grasa luminosa"] = {
170876,
},
["Hilo de pescar de la suerte de Rook"] = {
170886,
},
["Piedra del hechicero de Ango'rosh"] = {
170895,
},
["Comida y bebida"] = {
192002,
195472,
257427,
257428,
279739,
308429,
308433,
360640,
369166,
396921,
452389,
460938,
462179,
470480,
1290927,
1290928,
1291851,
1291855,
1291857,
1291859,
},
["Almuerzo sabroso de Talador"] = {
170908,
},
["Envuelto en telarañas."] = {
170932,
},
["Veneno de Talador"] = {
170935,
},
["Bebida saberon"] = {
170937,
},
["Vivacidad"] = {
454857,
455391,
463611,
},
["Fuegos artificiales de Serpiente"] = {
171074,
171083,
},
["Globo de agua"] = {
225183,
},
["Prole de periquito"] = {
171118,
},
["Trineo de madera rojo"] = {
171164,
192060,
},
["Libertador alegre"] = {
171182,
},
["Pellejo removido."] = {
171204,
},
["Ramo de retoño místico"] = {
171222,
},
["Pergamino cuenta cuentos"] = {
171234,
},
["Pergamino de invisibilidad"] = {
171245,
},
["Pergamino del portal del pueblo"] = {
171247,
},
["Pergamino de protección"] = {
171249,
},
["Pergamino de velocidad"] = {
171250,
},
["Piedra de hogar de la fortaleza"] = {
171253,
},
["Yelmo de viaje"] = {
171260,
},
["Togas de viaje"] = {
171261,
},
["Pantalones de viaje"] = {
171262,
},
["Yelmo itinerante"] = {
171263,
},
["Túnica itinerante"] = {
171264,
},
["Leotardos itinerantes"] = {
171265,
},
["Juego de cuero renovado"] = {
171266,
},
["Capa bruñida potente"] = {
171267,
},
["Capa bruñida liviana"] = {
171268,
},
["Capa bruñida brillante"] = {
171269,
},
["Guardahombros flexibles"] = {
171270,
},
["Yelmo flexible"] = {
171271,
},
["Leotardos flexibles"] = {
171272,
},
["Guantes flexibles"] = {
171273,
},
["Chaleco flexible"] = {
171274,
},
["Brazales flexibles"] = {
171275,
},
["Botas flexibles"] = {
171276,
},
["Guardarrenes flexibles"] = {
171277,
},
["Guardahombros del caminante"] = {
171278,
},
["Yelmo del caminante"] = {
171279,
},
["Leotardos del caminante"] = {
171280,
},
["Guantes del caminante"] = {
171281,
},
["Guerrera del caminante"] = {
171282,
},
["Brazales del caminante"] = {
171283,
},
["Botas del caminante"] = {
171284,
},
["Cinturón del caminante"] = {
171285,
},
["Esencia pulida"] = {
171286,
},
["Bolsa de cuero pulido"] = {
171288,
},
["Bolsa de minería pulida"] = {
171289,
},
["Bolsa de inscripción pulida"] = {
171290,
},
["Arnés para montar"] = {
171291,
},
["Camino de magma"] = {
171352,
},
["Huevo pintado"] = {
171361,
171363,
171376,
},
["Prisión Arcana"] = {
171366,
},
["Bomba botín"] = {
171439,
},
["Gronnito Zancacrúor"] = {
171436,
},
["Disfraz de \"alquimista loco\""] = {
171470,
},
["Disfraz de \"pequeña estrella\""] = {
171479,
},
["Pollo de matorral"] = {
171500,
},
["6.0 Pet Battles - Pandaren Pet Supplies"] = {
171513,
178508,
},
["Batalla acuática - Piedra de entrenamiento"] = {
171515,
},
["Batalla de dragón murciélago - Piedra de entrenamiento"] = {
171516,
},
["Batalla humanoide - Piedra de entrenamiento"] = {
171517,
},
["Batalla aérea - Piedra de entrenamiento"] = {
171518,
},
["Batalla de los no-muertos - Piedra de entrenamiento"] = {
171519,
},
["Batalla de alimaña - Piedra de entrenamiento"] = {
171520,
},
["Batalla mágica - Piedra de entrenamiento"] = {
171521,
},
["Batalla elemental - Piedra de entrenamiento"] = {
171522,
},
["Batalla mecánica - Piedra de entrenamiento"] = {
171523,
},
["Batalla perfecta - Piedra de entrenamiento"] = {
171525,
},
["Fogata acogedora"] = {
171549,
},
["Reptador de brasas llameante"] = {
171552,
},
["Defensor ardiente"] = {
171554,
},
["Espíritu de venganza"] = {
171567,
},
["Trampa de púas repleto de retoños"] = {
171571,
},
["Espíritu de pena"] = {
171573,
},
["Espíritu de paz"] = {
171574,
},
["Espíritu de ansiedad"] = {
171575,
},
["Desarme rápido"] = {
171604,
},
["Rayo de amor"] = {
171607,
},
["Fuegos artificiales encantadores"] = {
171615,
},
["Trotacantilados pelajemarchito"] = {
171616,
},
["Cascohielo entrenado"] = {
171617,
},
["Piel de cuero anciano"] = {
171618,
},
["Cascohielo de la tundra"] = {
171619,
},
["Toro Pezuña de Sangre"] = {
171620,
},
["Destructor Patahierro"] = {
171621,
},
["Trotacampos moteado"] = {
171622,
},
["Trotacampos entrenado"] = {
171623,
},
["Dentoperla Pielsombra"] = {
171624,
},
["Rocapiel polvoriento"] = {
171625,
},
["Colmihierro acorazado"] = {
171626,
},
["Jabaguerrero de acero negro"] = {
171627,
},
["Jabaguerrero Rocamuela"] = {
171628,
},
["Jabaescarcha acorazado"] = {
171629,
},
["Picovaja acorazado"] = {
171630,
},
["Jabaguerrero de las llanuras congeladas"] = {
171632,
},
["Dentosangre salvaje"] = {
171633,
},
["Picovaja domesticado"] = {
171634,
},
["Morrofrío gigante"] = {
171635,
},
["Gran Colmigris"] = {
171636,
},
["Rocamuela entrenado"] = {
171637,
},
["Revolcarríos entrenado"] = {
171638,
},
["Yelmo ardiente"] = {
171691,
},
["Coraza ardiente"] = {
171692,
},
["Grebas ardientes"] = {
171693,
},
["Gran hacha de forja de acero"] = {
171694,
},
["Sable de forja de acero"] = {
171695,
},
["Daga de forja de acero"] = {
171696,
},
["Martillo de forja de acero"] = {
171697,
},
["Escudo de forja de acero"] = {
171698,
},
["Molinillo de acero verdadero"] = {
171699,
173347,
},
["Espaldares de acero puro"] = {
171700,
},
["Yelmo de acero puro"] = {
171701,
},
["Grebas de acero puro"] = {
171702,
},
["Guanteletes de acero puro"] = {
171703,
},
["Coraza de acero puro"] = {
171704,
},
["Guardabrazos de acero puro"] = {
171705,
},
["Botas de acero puro"] = {
171706,
},
["Guardarrenes de acero puro"] = {
171707,
},
["Esencia de acero verdadero"] = {
171708,
},
["Esencia de forja de acero"] = {
171710,
},
["Varita de neutralización"] = {
171722,
},
["Varita de robo de maná"] = {
171723,
},
["Varita de Escudo de relámpagos"] = {
171725,
},
["Cebo de Disparo de anzuelo de Nat"] = {
171740,
},
["Ritual del Vacío"] = {
318286,
318479,
318480,
1227314,
},
["Elemental corpulento"] = {
171758,
},
["Parrilla para salchichas de Estación de vapor"] = {
171760,
},
["Estandarte de la Fiesta de la Cerveza"] = {
171761,
},
["Leyendo"] = {
172694,
},
["Cañón Blixthraz"] = {
171772,
},
["Cojín del salón Piña"] = {
171775,
},
["Cojín del salón Pelusa Verde"] = {
171776,
},
["Cojín del salón Zebra"] = {
171779,
},
["Cojín del salón Safari"] = {
171780,
},
["Control de la trituradorita chocona"] = {
171782,
},
["Positiva"] = {
171804,
},
["Bestia de río zafiro"] = {
171824,
},
["Revolcarríos Pellejomusgo"] = {
171825,
},
["Bestia de río Lomofango"] = {
171826,
},
["Infernal fuego infernal"] = {
171827,
},
["Halconguja Solar"] = {
171828,
},
["Destrero Sombramelena"] = {
171829,
},
["Zancabrisa presto"] = {
171830,
},
["Pielplateada entrenado"] = {
171831,
},
["Semental Zancabrisa"] = {
171832,
},
["Raspaespina pálido"] = {
171833,
},
["Carnero de guerra feroz"] = {
171834,
},
["Raptor de guerra feroz"] = {
171835,
},
["Garn Fauceacero"] = {
171836,
},
["Colmitemible Grito de Guerra"] = {
171837,
},
["Lobo gélido acorazado"] = {
171838,
},
["Lobo de guerra Lomoférreo"] = {
171839,
},
["Infernal llamafría"] = {
171840,
},
["Gruñidor entrenado"] = {
171841,
},
["Lobo Gélido presto"] = {
171842,
},
["Lobo temible humeante"] = {
171843,
},
["Lobo temible Polvomelena"] = {
171844,
},
["Rueda mortal del Señor de la Guerra"] = {
171845,
},
["Motocuchilla del campeón"] = {
171846,
},
["Destrero Crin cinérea"] = {
171847,
},
["Yeti de guerra del contendiente"] = {
171848,
},
["Gronnito Pellejosol"] = {
171849,
},
["Merodeador Llothien"] = {
171850,
},
["Aullanoches Garn"] = {
171851,
},
["El Sol"] = {
171891,
},
["Birman maldito"] = {
171912,
},
["Comosellame de los difuntos"] = {
171915,
},
["Disfraz de \"Yipp-Saron\""] = {
171930,
},
["Aprender planos"] = {
171936,
},
["Terminar edificios"] = {
171942,
},
["Disfraz exquisito del Rey Exánime."] = {
171958,
},
["Disfraz de babosa"] = {
172004,
},
["Disfraz de necrófago"] = {
172006,
},
["Disfraz de abominación"] = {
172009,
},
["Disfraz de geist"] = {
172017,
},
["Veneno de Colaguijón"] = {
172023,
},
["Disfraz de araña"] = {
172022,
},
["Rosa floreciente"] = {
172027,
},
["Fantasma morado"] = {
172047,
},
["Sol de Santo"] = {
172049,
},
["Demonio de la noche"] = {
172052,
},
["Lechuza de las nieves"] = {
172053,
},
["Bocarda Bum"] = {
172074,
},
["Pico de minero del peón"] = {
172100,
},
["Activar a Ziri'ak"] = {
172102,
},
["Agarre gentil de Pétalo sangriento"] = {
172107,
},
["Fragmentos del Vacío"] = {
176875,
1235136,
},
["Ojo de Anzu"] = {
172318,
172665,
},
["Vientos furiosos"] = {
184920,
},
["Contravenenos de Aguasnegras"] = {
172368,
172541,
},
["Aceite de amonita de fuego"] = {
172376,
172542,
},
["Vademécum: Esfumarse"] = {
172399,
},
["Vacío imbuido"] = {
220335,
},
["Tienda de brea"] = {
172413,
172501,
172502,
172503,
172504,
172505,
172507,
172508,
172509,
172510,
172511,
172512,
172513,
172514,
172515,
172516,
172517,
172518,
172519,
172520,
172521,
172522,
172523,
},
["Huevo de vermis de escarcha"] = {
172445,
},
["Guardián del nido ancestral"] = {
172632,
},
["Pergamino de Reposición"] = {
172548,
},
["Infestación subversiva"] = {
172609,
},
["Vara de la muerte"] = {
172641,
},
["Magnetita de arqueólogo de Draenor"] = {
172644,
},
["Mapa de arqueólogo de Draenor"] = {
172645,
},
["Reflector de Pirofrío"] = {
172693,
},
["Tiburón de tierra"] = {
172695,
},
["Pepe"] = {
181943,
242014,
},
["Encender fogata"] = {
172809,
},
["Reliquia de Rukhmar"] = {
172929,
},
["Engendrito de lanticora"] = {
172998,
},
["¡Abejas! ¡ABEJAS! ¡ABEJAAAAAAAAAAAS!"] = {
173102,
},
["Tormenta de escarcha"] = {
173120,
363535,
364544,
},
["AUGH"] = {
173125,
},
["Escudo escudotrónico"] = {
173260,
173309,
},
["Cohete de mecaexplosión"] = {
173266,
173308,
},
["Buscacorazones de Hemet"] = {
173287,
173289,
},
["Marca del Foso Sangrante"] = {
173323,
},
["Remoldeador de acero verdadero"] = {
173353,
173355,
},
["Bomba de hielo"] = {
173357,
214584,
},
["Ogro aterrador"] = {
173359,
},
["Juego de reacondicionamiento de cuero"] = {
173362,
},
["Pet Toy - Fetch Ball - Throw Ball (Murloc Plush)"] = {
173397,
},
["Pelota de fútbol pequeña"] = {
173416,
},
["Solapa del comandante vigía Branson"] = {
173520,
},
["Espora de Zangar"] = {
173532,
},
["Espora carmesí"] = {
173542,
},
["Espora Umbropantano"] = {
173543,
},
["Espora acuática"] = {
173544,
},
["Espora brillante"] = {
173547,
},
["Confalón de batalla temible"] = {
173703,
175087,
},
["Ilusión: agilidad"] = {
173716,
},
["Ilusión: maestro de batalla"] = {
173717,
},
["Ilusión: rabiar"] = {
173718,
},
["Ilusión: poder con hechizos superior"] = {
173719,
},
["Ilusión: cruzado"] = {
173720,
},
["Ilusión: fuerza elemental"] = {
173721,
},
["Ilusión: verdugo"] = {
173722,
217253,
},
["Ilusión: arma ígnea"] = {
173723,
},
["Ilusión: oculto"] = {
173724,
},
["Ilusión: Derrumblo"] = {
173725,
},
["Ilusión: robo de vida"] = {
173726,
},
["Ilusión: mangosta"] = {
173727,
217255,
},
["Ilusión: envenenado"] = {
173728,
217768,
},
["Ilusión: torrente de poder"] = {
173729,
217263,
},
["Ilusión: oleada de hechizos"] = {
173730,
},
["Ilusión: golpear"] = {
173731,
},
["Ilusión: profano"] = {
173732,
},
["Pergamino de texto de Aluneth 01"] = {
173767,
},
["Pergamino de texto de Aluneth 02"] = {
173774,
},
["Pergamino de texto de Aluneth 03"] = {
173775,
},
["Pergamino de texto de Aluneth 04"] = {
173776,
},
["Pergamino de texto de Aluneth 05"] = {
173777,
},
["MACHAQUE DE ROLKOR"] = {
173835,
},
["Libro de planos de fortaleza"] = {
173838,
},
["Petrificar alimaña"] = {
173893,
},
["Espíritu de Bashiok"] = {
173895,
},
["Equipo cervecero ogro"] = {
173910,
},
["Aplastalópago"] = {
173914,
},
["Disfraz de pirata de la Horda de Hierro"] = {
173956,
},
["Llamada de la madre lobo"] = {
173982,
},
["Fragmento del vacío"] = {
174014,
},
["Poción de visión pálida"] = {
174018,
},
["Traición resonante"] = {
174021,
},
["Ofrenda a la Madre Cuervo"] = {
174031,
},
["Summon Snarler-In-Training"] = {
174216,
},
["Invocar cascohielo en entrenamiento"] = {
174218,
},
["Summon Meadowstomper-In-Training"] = {
174219,
},
["Summon Riverwallow-In-Training"] = {
174220,
},
["Summon Rocktusk-In-Training"] = {
174221,
},
["Summon Silverpelt-In-Training"] = {
174222,
},
["Reentrenar seguidor"] = {
174254,
},
["Tiro mortal"] = {
272935,
},
["Combina el Módulo de cristal arcano"] = {
174418,
},
["Gusano supremo"] = {
174471,
},
["Combina el Módulo de control de subasta"] = {
174513,
},
["Une el módulo de idioma universal"] = {
174515,
},
["Une el módulo de súper enfriamiento"] = {
174521,
},
["Une el módulo de poder cíclico"] = {
174522,
},
["¡Genial!"] = {
174524,
},
["Amargador"] = {
174528,
},
["Hueva de pez"] = {
174551,
},
["Despertar comerciante"] = {
174569,
},
["El cuerno perdido de Nesingwary"] = {
174650,
},
["Pergamino de convocar a Yu'lon, el Dragón de Jade"] = {
174662,
},
["Legión Ají"] = {
174707,
},
["Cuerno de señales"] = {
174760,
},
["Aprende a bailar"] = {
174828,
},
["Profesional de Hearthstone"] = {
174829,
},
["¡Gracias!"] = {
174841,
},
["Piraña salvaje cruda"] = {
174862,
},
["¡Potenciar!"] = {
174914,
},
["Ilusión: drenar sangre"] = {
174979,
217262,
},
["Prueba de frasco"] = {
175021,
},
["Ilusión: espíritu de jade"] = {
175070,
217266,
},
["Ilusión: estigma de Escarcha"] = {
175071,
217448,
},
["Ilusión: lengua de fuego"] = {
175072,
217447,
},
["Ilusión: viento furioso"] = {
175074,
217450,
},
["Ilusión: vida terrestre"] = {
175076,
217446,
},
["Ilusión: muerdepiedras"] = {
175078,
217449,
},
["Ilusión: aliviar"] = {
175085,
217264,
},
["Ilusión: canto del río"] = {
175086,
},
["Ilusión: llamas de Ragnaros"] = {
217451,
},
["Festín salvaje"] = {
175215,
},
["Encanto de Nat"] = {
175369,
},
["Aumento fuerte"] = {
175439,
},
["Híper aumento"] = {
175456,
},
["Aumento de enfoque"] = {
175457,
},
["Carta de Hearthstone autografiada"] = {
175513,
},
["Ascender a Aguja del Filo"] = {
175604,
},
["Ascender a Karabor"] = {
175608,
},
["Valor del Consejo"] = {
175623,
},
["Garra de los desterrados"] = {
175630,
},
["Calavera burlona"] = {
175632,
},
["Estandarte de batalla inspirador"] = {
175637,
176300,
},
["Draco esmeralda"] = {
175700,
},
["Item - 6.0 Reputation - Frostwolf Orcs - Honored - Trinket Proc Summon Guardian"] = {
175724,
},
["Item - 6.0 Reputation - Council of Exarchs - Honored - Trinket Proc Summon Guardian"] = {
175732,
},
["Item - 6.0 Reputation - Outcast Arakkoa - Honored - Trinket Proc Summon Guardian"] = {
175734,
},
["Item - 6.0 Reputation - Steamwheedle Preservation Society - Honored - Trinket Proc Summon Guardian"] = {
175736,
},
["Item - 6.0 Reputation - Laughing Skull Orcs - Honored - Trinket Proc Summon Guardian"] = {
175738,
},
["Item - 6.0 Reputation - Sha'tari Defense - Honored - Trinket Proc Summon Guardian"] = {
175740,
},
["El salvaje viaje de Tenacitas"] = {
175754,
},
["Tictac"] = {
175759,
},
["Ídolo arakkoa"] = {
175761,
},
["Notas del cartógrafo draénico"] = {
175764,
},
["6.0 Pet Battles - Pet Supplies (Bulging)"] = {
175767,
},
["Alas de los desterrados"] = {
175771,
},
["Embate colosal"] = {
225132,
},
["Poción de presteza draénica"] = {
175790,
},
["Poción de acción viva draénico"] = {
175817,
},
["Ira pura"] = {
175821,
},
["Camino sobre el agua draénico"] = {
175841,
},
["Robasangre"] = {
175877,
},
["Secretos de la alquimia de Draenor"] = {
175880,
},
["Obtener mapa del tesoro: Pirofrío"] = {
175887,
},
["Obtener mapa del tesoro: Valle Sombraluna"] = {
175894,
},
["Obtener mapa del tesoro: Gorgrond"] = {
175895,
},
["Obtener mapa del tesoro: Talador"] = {
175896,
},
["Obtener mapa del tesoro: Pináculos de Arak"] = {
175897,
},
["Obtener mapa del tesoro: Nagrand"] = {
175898,
},
["El silbato del Capitán"] = {
175914,
},
["Colmillos venenosos"] = {
274590,
},
["Libro del renacimiento"] = {
176021,
},
["Café de minero"] = {
176049,
},
["Brebaje elegante de Grob"] = {
176057,
},
["Secretos de la sastrería de Draenor"] = {
176058,
},
["Manía desatada"] = {
176059,
},
["Pico de minería preservado"] = {
176061,
},
["Esporas siniestras"] = {
176064,
},
["Secretos de la joyería de Draenor"] = {
176087,
},
["Los secretos de la peletería de Draenor"] = {
176089,
},
["El secreto de la herrería de Draenor"] = {
176090,
},
["Poción de agilidad draénica de Camorrista"] = {
176107,
},
["Poción de intelecto draénica de Camorrista"] = {
176108,
},
["Poción de fuerza draénica de Camorrista"] = {
176109,
},
["Tónico sanador de Camorrista"] = {
176114,
},
["Polluelo Sempibrote"] = {
176137,
},
["Compañero de centinela"] = {
176140,
},
["Susurros demenciales"] = {
176151,
},
["Invocar clamavacío"] = {
176166,
},
["Aura de desaparición del clamavacío"] = {
176168,
},
["Espíritu heroico de Gamon"] = {
176179,
},
["Duplicar molino"] = {
176180,
},
["Barril misterioso"] = {
176212,
},
["Pluma de Aviana"] = {
176282,
},
["Señal de advertencia de Lilian"] = {
176310,
},
["Tiene el brebaje cabeza nublada"] = {
176372,
},
["Bebe el brebaje cabeza nublada"] = {
176378,
},
["[DND]Anillo de mejora"] = {
176394,
176906,
177059,
177068,
177072,
177073,
178030,
178031,
178032,
178033,
178034,
178035,
178036,
178037,
178038,
},
["El famoso pulidor de Moroes"] = {
176438,
},
["Lanzar manzana"] = {
176457,
},
["La insensata perseverancia de Kyb"] = {
176460,
},
["Combinar"] = {
176482,
176483,
176484,
176485,
176486,
176487,
176488,
176489,
176490,
176491,
176934,
420286,
463482,
1276358,
},
["Desde las sombras"] = {
184918,
},
["Asalto aplastante"] = {
278751,
},
["Toque de los Naaru"] = {
176594,
},
["Tótem de furia de fuego"] = {
176595,
},
["Cráneo Ríefeliz"] = {
176665,
},
["Tótem hace cosquillas"] = {
176669,
},
["Ojo demoníaco"] = {
211911,
},
["Inhalación de alma"] = {
176681,
},
["Invoca al cristal de defensa de Shattrath"] = {
176706,
},
["Torbellino negro"] = {
176750,
},
["Goren \"Tronco\" Rodante"] = {
176759,
},
["Rodillo de Estrella de Hierro"] = {
176762,
},
["Regreso arriesgado"] = {
176766,
},
["Salvalmas"] = {
176785,
},
["Terror de tensor"] = {
176873,
},
["Visión del Cíclope"] = {
176876,
},
["Lub-Dub"] = {
176878,
},
["Sanación cáustica"] = {
176879,
},
["Emblema turbulento"] = {
176881,
},
["Cristal de enfoque turbulento"] = {
176882,
},
["Vial de toxina turbulento"] = {
176883,
},
["Reliquia de mendacidad turbulenta"] = {
176884,
},
["Sello de desafío turbulento"] = {
176885,
},
["Carta furiosa de la Fiesta de la Cerveza"] = {
176887,
},
["Tablero de Hearthstone"] = {
176888,
},
["Carta de Hearthstone dorada: Lord Jaraxxus"] = {
176889,
},
["Mano ganadora"] = {
176890,
},
["Invocar pincho"] = {
176893,
},
["Diario de Farondis"] = {
176894,
},
["Bandera de victoria del señor de la Guerra"] = {
176897,
},
["Gnomobulación"] = {
176898,
},
["Estandarte de gladiador"] = {
176899,
176900,
},
["Objeto - Ataques Proc Maestría [Locura de Chispobang]"] = {
176904,
},
["Bomba brillante superpegajosa"] = {
176905,
},
["Item - Attacks Proc Strength [Bajheric Bangle]"] = {
176913,
},
["Item - Attacks Proc Haste [Everblooming Thorny Hibiscus]"] = {
176915,
},
["Item - Attacks Proc Agility [Pajeet-Nov's Perpetual Puzzle]"] = {
176918,
},
["Objeto - Ataques Proc Versatilidad [Estatua de elekk de bronce]"] = {
176930,
},
["Objeto - Ataques Proc Maestría [Colmillo formidable]"] = {
176936,
},
["Item - Attacks Proc Haste [Formidable Relic of Blood]"] = {
176938,
},
["Item - Attacks Proc Mastery [Formidable Jar of Doom]"] = {
176940,
},
["Item - Attacks Proc Mastery [Formidable Orb of Putrescence]"] = {
176942,
},
["Item - Attacks Proc Haste [Formidable Censer of Faith]"] = {
176944,
},
["Delvar Puño de Hierro"] = {
176948,
},
["Comando Kaalya"] = {
176949,
},
["Rangari Chel"] = {
176950,
},
["Roona"] = {
176951,
},
["Artífice Romuul"] = {
176952,
},
["Vindicadora Onaala"] = {
176953,
},
["Artificiero Andren"] = {
176954,
},
["Shelly Hamby"] = {
176955,
},
["Qiana Umbraluna"] = {
176956,
},
["Daleera Dienteluna"] = {
176957,
},
["Rulkan"] = {
176958,
},
["Fiona"] = {
176959,
},
["Almirante Taylor"] = {
176960,
},
["Defensora Illona"] = {
176961,
},
["Albóndiga"] = {
176962,
},
["Dagg"] = {
176963,
},
["Nat Pagle"] = {
176964,
},
["Archimago Vargoth"] = {
176965,
},
["Phylarch el Siempreverde"] = {
176966,
},
["Aknor Liberacero"] = {
176967,
},
["Tormmok"] = {
176969,
},
["Blook"] = {
176970,
},
["Molino Tormenta de maná"] = {
176971,
},
["Lantresor del Filo"] = {
176972,
},
["Crindorada"] = {
176973,
},
["Abu'gar"] = {
176975,
},
["Item - Attacks Proc Versatility [Mote of the Mountain]"] = {
176976,
},
["Croman"] = {
176977,
},
["Item - Attacks Proc Critical Strike [Immaculate Living Mushroom]"] = {
176979,
},
["Item - Attacks Proc Haste [Heart of the Fury]"] = {
176981,
},
["Item - Attacks Proc Critical Strike [Stoneheart Idol]"] = {
176983,
},
["Kimzee Silbapellizco"] = {
176985,
},
["Kurekk"] = {
176986,
},
["Objeto - Ataques Proc Celeridad [Medallón de déspota Corazón Negro]"] = {
176987,
},
["Sacerdote de la Garra Ishaal"] = {
176988,
},
["Ziri'ak"] = {
176990,
},
["Leorajh"] = {
176991,
},
["Robo-placer 8000"] = {
176992,
},
["Vinculadora de almas Tuulani"] = {
176993,
},
["Ahm"] = {
176994,
},
["Leeroy Jenkins"] = {
176996,
},
["Choluna"] = {
176997,
},
["Thisalee Cuervo"] = {
176998,
},
["Alexi Barov"] = {
176999,
},
["Weldon Barov"] = {
177000,
},
["Penny Apaleanalgas"] = {
177002,
},
["Glirin"] = {
177003,
},
["Luchador de foso Vaandaam"] = {
177005,
},
["Espíritu de Xuk Huesudo"] = {
177006,
},
["Rangari Erdanii"] = {
177007,
},
["Clérigo Maluuf"] = {
177008,
},
["Karg Furia Sangrienta"] = {
177009,
},
["Profesora Vilexplosión"] = {
177010,
},
["Buscalba Rukaryx"] = {
177011,
},
["Hueso Carcajo"] = {
177012,
},
["Vindicadora Heluun"] = {
177013,
},
["Forestal oscura Velonara"] = {
177014,
},
["Hulda Hoja de las Sombras"] = {
177015,
},
["Magister Krelas"] = {
177017,
},
["Magister Serena"] = {
177018,
},
["Vivianne"] = {
177019,
},
["Lokra"] = {
177020,
},
["Maestra del acero Na'Shra"] = {
177021,
},
["Acechagronns Rokas"] = {
177022,
},
["Mulverick"] = {
177024,
},
["Ka'la"] = {
177025,
},
["Olin Pellejocre"] = {
177027,
},
["Cazador de las Sombras Rala"] = {
177028,
},
["Kaz la Aulladora"] = {
177029,
},
["Benjamin Gibb"] = {
177030,
},
["Aeda Alba Brillante"] = {
177031,
},
["Item - Attacks Proc Haste [Meaty Dragonspine Trophy]"] = {
177036,
},
["Objeto - Ataques Proc Maestría [Destino equilibrado]"] = {
177039,
},
["Item - Attacks Proc Critical Strike [Tectus' Beating Heart]"] = {
177041,
},
["Secretos del encantamiento de Draenor"] = {
177043,
},
["Item - Attacks Proc Mastery [Screaming Spirits]"] = {
177044,
},
["Secretos de la inscripción de Draenor"] = {
177045,
},
["Item - Attacks Proc Critical Strike [Howling Soul]"] = {
177047,
},
["Item - Attacks Proc Haste [Instability]"] = {
177052,
},
["Secretos de la ingeniería de Draenor"] = {
177054,
},
["Objeto - Ataques Proc Versatilidad [Ojo contemplativo]"] = {
177055,
},
["Alto horno"] = {
188252,
},
["Item - Attacks Proc Mastery [Blast Furnace]"] = {
177057,
},
["Item - Attacks Proc Spirit [Squeak Squeak]"] = {
177062,
},
["Objeto - Ataques Proc Golpe crítico [Escudo elemental]"] = {
177064,
},
["Detonando"] = {
189134,
},
["Objeto - Proc Maestría"] = {
177085,
177098,
},
["Remedio salvaje"] = {
177154,
},
["Item - Attacks Proc Archmage's Incandescence"] = {
177163,
},
["Item - Attacks Proc Archmage's Greater Incandescence"] = {
177171,
},
["Técnica de espada"] = {
177189,
},
["Morketh Aullidofiloso"] = {
177190,
},
["Miall"] = {
177191,
},
["Medallón del defensor Sha'tari"] = {
177192,
},
["Camino del Vacío"] = {
177206,
},
["Camuflaje botani"] = {
177207,
},
["Quimerizo albino"] = {
177212,
},
["Camino de llamas"] = {
177214,
},
["Cría de kaliri"] = {
177215,
},
["Vaca pigmea"] = {
177216,
},
["Mordedor"] = {
177217,
},
["Talbuk joven"] = {
177218,
},
["Pezuñitas"] = {
177219,
},
["Céfiro travieso"] = {
177221,
},
["Gélido juguetón"] = {
177222,
},
["Anguila choquedesliz"] = {
177223,
},
["Pétreo risueño"] = {
177224,
},
["Llama jocosa"] = {
177225,
},
["Flor de cardomaleza"] = {
177226,
},
["Fuego solar kaliri"] = {
177227,
},
["Escórpido muertaguijón"] = {
177228,
},
["Tiritón valvarena"] = {
177229,
},
["Cachorro de yesca"] = {
177230,
},
["Nudillatroz falso"] = {
177231,
},
["Argi"] = {
177232,
},
["Baúles"] = {
177233,
},
["Grommloc"] = {
177234,
},
["Escarpezuñas joven"] = {
177235,
},
["Arañuelo pirorred"] = {
177236,
},
["Reptador de la arena chisparazón"] = {
177237,
},
["Serpiente ósea"] = {
177238,
},
["Tintón"] = {
177239,
},
["Alevín octópodo"] = {
177240,
},
["Poro"] = {
177241,
},
["Barnaby"] = {
177242,
},
["Capitán Plumín"] = {
177243,
},
["Escurridizo"] = {
177244,
},
["Máquina de asedio sobrecargada"] = {
177246,
},
["Demoledor sobrecargado"] = {
177247,
},
["Puñetazo en el estómago"] = {
177248,
},
["Calzado de entrenamiento"] = {
177250,
},
["Ruedas de entrenamiento"] = {
177257,
},
["Cabeza de ogro gigante"] = {
177258,
},
["Ácido horrible"] = {
177260,
},
["Redirección mágica"] = {
177261,
},
["Cortaalmas"] = {
177262,
},
["Tejido de almas"] = {
177263,
},
["Agilidad de los arakkoa"] = {
177265,
},
["Puñalada mejorada"] = {
177266,
},
["Proclamación heroica"] = {
177267,
},
["Disparo certero"] = {
177269,
},
["Sempibrote"] = {
177270,
},
["Cuchilla para miembros"] = {
177271,
},
["Defensa titánica"] = {
177272,
},
["Daga arrojadiza"] = {
177273,
},
["Usar efigie"] = {
177301,
},
["Crear efigie"] = {
177302,
},
["Zumo de sombrafructus"] = {
177304,
},
["Farol del Vacío"] = {
177305,
},
["Cañón antialimaña"] = {
177309,
},
["Activador de hierro genuino"] = {
177363,
},
["Claridad repentina"] = {
177594,
},
["Voltereta \"afortunada\""] = {
177597,
},
["Apariencia de guerrero Kor'kron"] = {
177655,
},
["Bandera de victoria"] = {
177739,
177759,
},
["Insignia de la lanza de Vol'jin"] = {
177780,
},
["Insignia de la Vanguardia de Wrynn"] = {
177781,
},
["Abriendo la puerta oxidada de la bóveda"] = {
177956,
},
["Poder acumulado"] = {
178122,
},
["Ráfaga de experiencia"] = {
178188,
223985,
227183,
227184,
227186,
227187,
227188,
227189,
227190,
227191,
227192,
227193,
227194,
227196,
227197,
227198,
227199,
227200,
233567,
241413,
286218,
287057,
1303631,
},
["Tambores de furia"] = {
178207,
178208,
},
["Pechera de hierro"] = {
178209,
178217,
178225,
178227,
},
["Pantalones de hierro"] = {
178210,
178218,
178221,
178228,
},
["Guantes de hierro"] = {
178211,
178219,
178222,
178229,
},
["Yelmo de hierro"] = {
178212,
178216,
178224,
178226,
},
["Hombreras de hierro"] = {
178213,
178220,
178223,
178230,
},
["Hacha de forja de acero"] = {
178243,
},
["Égida de forja de acero"] = {
178245,
},
["Tarot hechizado"] = {
178248,
},
["Mezcla de espíritu"] = {
178251,
178252,
178253,
178254,
},
["Ilusión: tiranía gloriosa"] = {
217454,
},
["Ilusión: victoria primigenia"] = {
217455,
},
["Algo que hay que hacer: Crédito por muerte de Reúne restos de Recoger artefacto"] = {
178397,
},
["Caldo tibio de asado de yak"] = {
178398,
},
["Crea una mejora de armadura"] = {
178444,
212000,
},
["Crear impulso de arma"] = {
178445,
},
["Energía abisal"] = {
224153,
},
["Mejorar seguidor"] = {
178473,
},
["Comida de luchador"] = {
193399,
201514,
201541,
201561,
},
["Guía: puntería certera"] = {
178545,
},
["Cristal encantado de congelación"] = {
178651,
},
["Cristal encantado de reposición"] = {
178653,
},
["Vial duradero de presteza"] = {
178660,
},
["Gema de alma"] = {
178787,
},
["Invocar barril de pañuelos"] = {
179001,
},
["Montón de armas"] = {
179071,
281937,
},
["Togas de la Academia Nar'thalas"] = {
179186,
},
["Sombrero de la Academia Nar'thalas"] = {
179187,
},
["Varita de la Academia Nar'thalas"] = {
179188,
},
["Libro de la Academia Nar'thalas"] = {
179189,
},
["\"Combustible nitro\" Silbapellizco"] = {
179198,
},
["Invocar Chauffer"] = {
179244,
179245,
},
["Crédito"] = {
179340,
179708,
179722,
179723,
179726,
179728,
179729,
179730,
179736,
179754,
179757,
179759,
179789,
179931,
179932,
179933,
179940,
180027,
180095,
180096,
180097,
},
["Granizada"] = {
436565,
436571,
},
["Garfa del vacío de la estrella de la oscuridad"] = {
179478,
},
["Sellando la falla"] = {
179501,
},
["Cenizas a las cenizas"] = {
179546,
363677,
364370,
},
["Reemplazar Ataque desarmado"] = {
189023,
},
["Hediondo"] = {
315304,
},
["Grotesco"] = {
179811,
},
["Abyssius"] = {
179831,
},
["Fragmento de ira"] = {
179832,
},
["Fragmento de sufrimiento"] = {
179833,
},
["Fragmento de deseo"] = {
179834,
},
["Hermana de la tentación"] = {
179835,
},
["Putrepeste"] = {
179836,
},
["Fuego fatuo de Hyjal"] = {
179837,
},
["Microdefensor Filosol"] = {
179838,
},
["Cachorro del caos"] = {
179839,
},
["Sirviente miserable"] = {
179840,
},
["K'ute"] = {
179841,
},
["Cancelar aura de apoyo"] = {
179856,
},
["Mirada de la Luna Negra"] = {
179869,
},
["Pluma de arakkoa maldita dos veces"] = {
179872,
},
["Observador Luna Negra"] = {
179873,
},
["Arrojar anillos"] = {
179880,
},
["Control del tonquito chocón"] = {
179892,
},
["Abuela Geyah"] = {
179922,
},
["Kal'gor el Honorable"] = {
179923,
},
["Bruma Piedrapresta"] = {
179925,
},
["Letrero de atracción"] = {
179942,
},
["Vial de tragafuegos"] = {
179950,
},
["Minizepelín de carreras"] = {
179954,
},
["Bandera a cuadros"] = {
179969,
},
["Cañón Luna Negra"] = {
179971,
},
["Pluma de Rukhmar tocada por el sol"] = {
180420,
},
["El recuerdo sagrado de Rukhmar"] = {
180441,
},
["Resucitando"] = {
426874,
},
["Tigre de runas místico"] = {
180545,
},
["Estimulante de combate"] = {
180550,
},
["Bendición de Aggramar"] = {
197102,
},
["Dispositivo de miniaturización de guardaespaldas"] = {
181642,
},
["Desbloquear \"Leyendas de Azeroth\""] = {
180698,
},
["Reentrenar habilidad de seguidor"] = {
180702,
},
["Reentrenar característica de seguidor"] = {
180703,
},
["Desbloquear \"La Legión Ardiente\""] = {
180706,
},
["Hielo resbaladizo"] = {
327508,
},
["Mejora"] = {
180733,
180734,
180735,
180736,
246711,
247249,
247251,
},
["Órdenes de misión perdidas"] = {
180744,
},
["Rollo de calamar salado"] = {
180757,
},
["Anguila al escabeche"] = {
180758,
},
["Lobo de mar Jumbo"] = {
180759,
},
["Filete de colátigo"] = {
180760,
},
["Esturión en mantequilla"] = {
180761,
},
["Sushi de durmiente"] = {
180762,
},
["Informe de explorador de la fortaleza"] = {
180833,
},
["Recuperando la Crematoria"] = {
180850,
225110,
},
["Contaminación vil"] = {
471316,
},
["Pedido urgente: granja"] = {
180905,
},
["Pedido urgente: aserradero"] = {
180906,
},
["Sangre de Malinoth"] = {
180953,
},
["Sanación aumentada recibida"] = {
180959,
},
["Salud aumentada"] = {
180960,
},
["Regeneración de salud aumentada"] = {
180961,
},
["Celeridad aumentada"] = {
180963,
},
["Daño de golpe crítico aumentado"] = {
180964,
},
["Velocidad de carrera aumentada"] = {
180965,
},
["Daño físico recibido reducido"] = {
180966,
},
["CC reducido"] = {
180967,
},
["Daño periódico aumentado"] = {
180968,
},
["Daño de mascota aumentado"] = {
180969,
},
["Poder aumentado"] = {
180970,
},
["Entrenamiento de batalla definitivo"] = {
181062,
},
["Drenador"] = {
181068,
},
["Brebaje volátil de Reshad"] = {
181071,
},
["Corazón de Roble"] = {
181072,
},
["Gran piedra rúnica"] = {
181083,
},
["Estandarte de la Horda de Hierro ensangrentado"] = {
181084,
},
["Tumbas"] = {
181086,
},
["Baliza de la legión"] = {
181088,
},
["Reliquia de Gran Magullador arcana"] = {
181095,
},
["Pedido urgente: búnker enano"] = {
181215,
},
["Pedido urgente: molino de guerra"] = {
181217,
},
["Pedido urgente: cargamento del jardín"] = {
181219,
181220,
},
["Pedido urgente: cargamento de minería"] = {
181221,
181222,
},
["Pedido urgente: laboratorio de alquimia"] = {
181228,
181229,
181507,
},
["Pedido urgente: la forja"] = {
181230,
181231,
181520,
},
["Pedido urgente: estudio del encantador"] = {
181232,
181233,
181524,
},
["Pedido urgente: obras de ingeniería"] = {
181234,
181235,
181525,
},
["Pedido urgente: scriptorium"] = {
181236,
181237,
181519,
},
["Pedido urgente: boutique de gemas"] = {
181238,
181239,
181522,
},
["Pedido urgente: la peletería"] = {
181240,
181241,
181518,
},
["Pedido urgente: emporio de sastrería"] = {
181242,
181243,
181521,
},
["Pedido urgente: sagrario del Gladiador"] = {
181244,
},
["Pedido urgente: puesto de venta"] = {
181245,
181246,
},
["Pedido urgente: meca-taller gnómico"] = {
181249,
},
["Pedido urgente: taller goblin"] = {
181250,
},
["Pedidos para completar misiones"] = {
181253,
},
["Desbloquear \"Wrath of the Lich King\""] = {
181277,
},
["Desbloquear \"Devastación\""] = {
181280,
},
["6.1 Duelos de mascotas - Suministros para mascotas (del viajero)"] = {
181405,
},
["Aprender Amigo ogro"] = {
181523,
},
["Aprender Cuidador de aves"] = {
181529,
},
["Aprender Salvaje"] = {
181530,
},
["Aprender Loco por las máquinas"] = {
181531,
},
["Desbloquear \"El Corazón de Pandaria\""] = {
181570,
},
["Desbloquear \"Asedio de Mundos\""] = {
181575,
},
["Desbloquear \"Ventormenta\""] = {
181576,
},
["Desbloquear \"Mareas Altas\""] = {
181577,
},
["Desbloquear \"Forjaz\""] = {
181578,
},
["Desbloquear \"Montaña Helada\""] = {
181579,
},
["Desbloquear \"Canción Nocturna\""] = {
181580,
},
["Desbloquear \"Gnomeregan\""] = {
181581,
},
["Desbloquear \"Ciudad Manitas\""] = {
181583,
},
["Desbloquear \"Exodar\""] = {
181584,
},
["Desbloquear \"Maldición de los huargen\""] = {
181585,
},
["Desbloquear \"Orgrimmar\""] = {
181586,
},
["Desbloquear \"Marcha de guerra\""] = {
181587,
},
["Desbloquear \"Entrañas\""] = {
181588,
},
["Desbloquear \"Cima del Trueno\""] = {
181589,
},
["Desbloquear \"Llanuras de Mulgore\""] = {
181590,
},
["Desbloquear \"Vudú en Zul'Gurub\""] = {
181591,
},
["Desbloquear \"Los Zandalari\""] = {
181592,
},
["Desbloquear \"Lunargenta\""] = {
181596,
},
["Desbloquear \"Rescate del Jefe de Guerra\""] = {
181598,
},
["Desbloquear \"Senda del monje\""] = {
181599,
},
["Desbloquear \"La canción de Liu Lang\""] = {
181600,
},
["Desbloquear \"Angelical\""] = {
181601,
},
["Desbloquear \"Fantasma\""] = {
181602,
},
["Desbloquear \"Montañas\""] = {
181603,
},
["Desbloquear \"Magia\""] = {
181604,
},
["Desbloquear \"El Templo Oscuro\""] = {
181605,
},
["Desbloquear \"Invencible\""] = {
181607,
},
["Desbloquear \"Casa de la ópera de Karazhan\""] = {
181609,
},
["Desbloquear \"El Torneo Argenta\""] = {
181611,
},
["Invocar Espíritu de sangre"] = {
181626,
},
["Escrito de los elementos de hechicería"] = {
181638,
},
["Transmutar: Sangre salvaje"] = {
181643,
},
["Escrito de las piedras elementales"] = {
181651,
},
["Misión de exploración "] = {
181652,
},
["Desbloquear \"Lamento de los Altonato\""] = {
181654,
},
["Desbloquear \"Dragón feérico\""] = {
181655,
},
["Desbloquear \"Tótem de los Fauceparda\""] = {
181656,
},
["Desbloquear \"Montañas de Trueno\""] = {
181657,
},
["Desbloquear \"Carrusel de la Luna Negra\""] = {
181658,
},
["Desbloquear \"Isla Shalandis\""] = {
181659,
},
["Disfraz de kvaldir"] = {
193226,
},
["Entereza salvaje"] = {
181706,
},
["Cámara S.E.L.F.I.E."] = {
181765,
},
["Farol de Helira"] = {
181790,
},
["Fuerza de las Sombras"] = {
308914,
},
["Equipo de mejora para lentes S.E.L.F.I.E."] = {
181883,
},
["Cámara S.E.L.F.I.E. MkII"] = {
181884,
},
["Invocar audiófono portátil"] = {
182015,
},
["Bendición de Elothir"] = {
182111,
},
["Enigma de acero puro"] = {
182116,
},
["Soldadura primigenia"] = {
182120,
},
["Trabajo en cuero espiritual"] = {
182121,
},
["Tejido primigenio"] = {
182123,
},
["El espíritu de guerra"] = {
182125,
},
["Talla de gemas primigenia"] = {
182127,
},
["Atadura temporal"] = {
182129,
},
["Maldito"] = {
341767,
},
["Cachorro vil"] = {
184480,
},
["Anzuelo hueso filoso"] = {
182226,
},
["Múrloc profundo"] = {
182284,
},
["Flautín de la llama flameante"] = {
182346,
},
["Foto B.O.M.B."] = {
182512,
},
["Agua de la poza de la Luna"] = {
182536,
},
["Llamado de Odyn"] = {
182568,
},
["Aspecto de Ursol"] = {
182665,
},
["Aspecto de Shakama"] = {
182723,
},
["Aspecto de Elune"] = {
182724,
},
["Armamento pesado"] = {
401772,
},
["_JKL Objeto de prueba en lanzamiento de hechizo"] = {
182810,
},
["Invocar Infernal"] = {
182831,
},
["Aniquiladora de Acero vil"] = {
182912,
},
["Guardabrazos de piedra Ley"] = {
182928,
182962,
182970,
},
["Guardarrenes de piedra Ley"] = {
182929,
182963,
182971,
},
["Espaldares de piedra Ley"] = {
182930,
182964,
182972,
},
["Grebas de piedra ley"] = {
182931,
182965,
191931,
},
["Yelmo de piedra ley"] = {
182932,
182966,
191929,
},
["Guanteletes de piedra ley"] = {
182933,
182967,
191930,
},
["Botas de piedra ley"] = {
182934,
182968,
191928,
},
["Coraza de piedra ley"] = {
182935,
182969,
182973,
},
["7.0 Vignette PH Fake Rares"] = {
182939,
},
["Guardabrazos de acero demoníaco"] = {
182944,
182974,
182982,
},
["Guardarrenes de acero demoníaco"] = {
182945,
182975,
182983,
},
["Espaldares de acero demoníaco"] = {
182946,
182976,
182984,
},
["Grabas de acero demoníaco"] = {
182947,
182977,
182985,
},
["Yelmo de acero demoníaco"] = {
182948,
182978,
182986,
},
["Guanteletes de acero demoníaco"] = {
182949,
182979,
182987,
},
["Botas de acero demoníaco"] = {
182950,
182980,
182988,
},
["Coraza de acero demoníaco"] = {
182951,
182981,
182989,
},
["Tesoros de Stormheim"] = {
182957,
},
["Tesoros de Azsuna"] = {
182958,
},
["Placas de piedra ley para pezuñas"] = {
182993,
182999,
},
["Alatemible corrupto"] = {
183117,
},
["Usar forja"] = {
183149,
},
["Conjunto de armadura de piedra ley"] = {
183359,
},
["Teletransporte: Dalaran"] = {
223352,
239570,
240913,
},
["Orbe de destrucción"] = {
225133,
},
["Infusión elemental"] = {
218295,
},
["Atrayendo al Alafunesta alfa"] = {
183546,
},
["Pergamino rúnico"] = {
183614,
},
["Ira de eredar"] = {
183617,
},
["Resguardo de Sargeras"] = {
183650,
},
["Efectos de Imbuir energía vil"] = {
183659,
},
["Insignia de Sombraluna profanada"] = {
183775,
},
["Mecazancudo de guerra sañoso"] = {
183889,
},
["¡Desafiando a los Colmillo Negro!"] = {
183918,
183973,
183975,
},
["Incensario malicioso"] = {
183927,
},
["Intuición repentina"] = {
183929,
},
["Pluma maldita de Anzu"] = {
183932,
},
["Mirada penetrante de Sethe"] = {
183951,
},
["Vial de agualuna"] = {
183959,
},
["Destruir tótem"] = {
211828,
},
["Profecía de miedo"] = {
184066,
},
["Locura aullante"] = {
184249,
},
["Pulverizador de sangre del Señor del foso"] = {
184257,
},
["Espejo ardiente"] = {
184270,
},
["Condensador de almas"] = {
184291,
},
["Barra de acero demoníaco"] = {
184442,
},
["Depósito de piedra ley"] = {
184454,
184456,
184457,
},
["Cachorro abisal perdido"] = {
184481,
},
["Cachorro de cenizas"] = {
184482,
},
["Veta de piedra ley"] = {
184484,
184485,
184486,
},
["Piedra ley viva"] = {
184488,
184489,
184490,
},
["Depósito de laja vil"] = {
184492,
184493,
184494,
},
["Veta de laja vil"] = {
184496,
184497,
184498,
},
["Laja vil viva"] = {
184500,
184501,
184502,
},
["Azufre infernal"] = {
184504,
184505,
},
["Escudo vil"] = {
253277,
256055,
},
["Plantando"] = {
430927,
},
["Espíritus de fusión"] = {
184618,
},
["Emisión de Sombra vil"] = {
184670,
},
["Vial de purificación vil"] = {
184727,
},
["Ojo muerto de Kilrogg"] = {
184762,
},
["Decreto del tirano"] = {
184767,
},
["Celeridad de gato salvaje"] = {
184877,
},
["Guardián inquebrantable"] = {
184878,
},
["Espiral Profana"] = {
184897,
},
["Desintegración congelada"] = {
184898,
},
["Señor de las bestias"] = {
184900,
},
["Vista larga"] = {
184901,
},
["Arcanista salvaje"] = {
184903,
},
["Oleada de fuego"] = {
184904,
},
["Trizalanza"] = {
184905,
},
["Movimientos elusivos"] = {
184906,
},
["Sol furioso"] = {
184908,
},
["Luz Amplificadora"] = {
184909,
},
["Bendición del salvador"] = {
184910,
},
["Enfoque de venganza"] = {
184911,
},
["Disciplina de Naaru"] = {
184912,
},
["Fatiga mental"] = {
184915,
},
["Mutilador tóxico"] = {
184916,
},
["Espada eviscerante"] = {
184917,
},
["Marea baja"] = {
184921,
},
["Epidemia"] = {
184922,
},
["Enjambre de Gul'dan"] = {
184923,
},
["Oleada táctica"] = {
184925,
},
["Furia del Rabioso"] = {
184926,
},
["Kodo de guerra sañoso"] = {
185052,
},
["Campana pesadilla"] = {
185055,
},
["Antorcha encendida"] = {
185109,
1281488,
1281490,
1281518,
1299520,
1299521,
},
["Crear Hombro"] = {
185215,
187905,
187917,
187925,
187933,
189834,
},
["Vial carmesí"] = {
212198,
224557,
},
["Aventurero de la Luna Negra"] = {
185381,
},
["Negrura tintórea"] = {
185394,
},
["Impacto nitroeléctrico"] = {
185443,
},
["Jarabe de Supremacía"] = {
185464,
},
["Tintura de Supremacía"] = {
185470,
},
["Jarabe de Flexibilidad"] = {
185471,
},
["Tintura de Flexibilidad"] = {
185472,
},
["Jarabe de Desvío"] = {
185474,
},
["Tintura de Desvío"] = {
185475,
},
["Tintura de Destreza"] = {
185476,
},
["Jarabe de Destreza"] = {
185477,
},
["Jarabe de Defensa"] = {
185478,
},
["Tintura de Defensa"] = {
185479,
},
["Jarabe de Divergencia"] = {
185480,
},
["Tintura de Divergencia"] = {
185481,
},
["Jarabe de Prontitud"] = {
185482,
},
["Tintura de Prontitud"] = {
185483,
},
["Jarabe de Precisión"] = {
185484,
},
["Tintura de Precisión"] = {
185485,
},
["Tónico sanador Luna Negra"] = {
185490,
},
["Poción de sanación de Gladiador"] = {
185491,
},
["Rosquilla de la Luna Negra de ayer"] = {
185587,
},
["Cangrejo caparazón fantasmal"] = {
185591,
},
["Blorp"] = {
185601,
},
["Construir destructor"] = {
185603,
189658,
},
["Bomba de sentina"] = {
185606,
},
["Gran cohete rojo"] = {
185696,
},
["Filete de hierba de limón"] = {
185703,
185704,
},
["Elegante festín de la Luna Negra"] = {
185705,
185706,
},
["Festín de pescado dulce"] = {
185708,
185709,
},
["Flauta del navegante"] = {
185712,
},
["Tesoros de Val'sharah"] = {
185719,
},
["Construir submarino"] = {
185842,
189660,
},
["Misión completada"] = {
185907,
186143,
186169,
187300,
187316,
187317,
188386,
188490,
188753,
191660,
191692,
191693,
191694,
192238,
192693,
192697,
192698,
192700,
192704,
192707,
192712,
198172,
200877,
201170,
202733,
203855,
204553,
},
["Brazales de filoseda"] = {
185934,
185942,
},
["Cincha de filoseda"] = {
185935,
185943,
},
["Hombreras de filoseda"] = {
185936,
185944,
},
["Bombachos de filoseda"] = {
185937,
208353,
},
["Capucha de filoseda"] = {
185938,
208351,
},
["Guantes de filoseda"] = {
185939,
208350,
},
["Zapatillas de filoseda"] = {
185940,
208352,
},
["Toga de filoseda"] = {
185941,
185945,
},
["Brazales de filoseda imbuidos"] = {
185946,
185954,
},
["Cincha de filoseda imbuida"] = {
185927,
185947,
185955,
},
["Hombreras de filoseda imbuidas"] = {
185928,
185948,
185956,
},
["Bombachos de filoseda imbuidos"] = {
185929,
185949,
185957,
},
["Caperuza de filoseda imbuida"] = {
185930,
185950,
185958,
},
["Guantes de filoseda imbuidos"] = {
185931,
185951,
185959,
},
["Zapatillas de filoseda imbuidas"] = {
185932,
185952,
185960,
},
["Toga de filoseda imbuida"] = {
185933,
185953,
185961,
},
["Marcando objetivo"] = {
186052,
300618,
416112,
},
["Sombra de filoseda"] = {
186091,
},
["Floritura de filoseda"] = {
186094,
},
["Cubierta de filoseda"] = {
186097,
},
["Tela de filoseda"] = {
186100,
},
["Sombra de filoseda imbuida"] = {
186106,
186107,
186108,
},
["Floritura de filoseda imbuida"] = {
186109,
186110,
186111,
},
["Cubierta de filoseda imbuida"] = {
186112,
186113,
186114,
},
["Tela de filoseda imbuida"] = {
186115,
186116,
186117,
},
["Las Espadas del Príncipe Caído"] = {
190435,
},
["Construir acorazado"] = {
186222,
189659,
},
["Construir transportador"] = {
186223,
},
["Construir portanaves"] = {
186225,
},
["Aprendizaje"] = {
186228,
186230,
186231,
186232,
186233,
469627,
1295508,
},
["Gruñón"] = {
186299,
},
["Lobo temible infernal"] = {
186305,
},
["Gran maestro de arena"] = {
186318,
},
["Entereza del campeón"] = {
186323,
},
["Diligencia del campeón"] = {
186325,
},
["Bolsón de filoseda"] = {
186388,
},
["Reparación"] = {
239187,
239189,
316364,
316372,
316373,
316374,
316375,
333306,
},
["Set de filoseda"] = {
186514,
},
["Planeador mal hecho"] = {
186530,
},
["Alijo de plaga ardiente"] = {
186745,
},
["Conversación"] = {
363492,
},
["Gronnito Sangre vil del Gladiador primigenio"] = {
186828,
},
["Sacar"] = {
186839,
},
["Cristal de refinamiento"] = {
186840,
},
["Disfraz de vainita"] = {
186842,
},
["Marcar objetivo"] = {
186851,
252103,
},
["Poderío Sagrado"] = {
186987,
},
["Luces para niebla de alta intensidad"] = {
187001,
},
["Tanque de tiburones entrenados"] = {
187002,
},
["Tomo de secretos"] = {
187146,
},
["Joya de Fuego infernal"] = {
187150,
},
["Sudario de espíritu"] = {
187349,
},
["Dando la señal a los cañones"] = {
187352,
},
["Imagen mística"] = {
187356,
},
["Esporiélago brillante"] = {
187376,
},
["Cuerno de Odyn - \"Derrota al Guardián de la puerta: despierta al Guardián\""] = {
187378,
},
["Esporala polvorienta"] = {
187383,
},
["Prole de espinosangriento"] = {
187384,
},
["Hueso indestructible"] = {
187399,
},
["Calavera del Jefe loco"] = {
187451,
},
["Esencia pulida poderosa"] = {
187489,
},
["Esencia de forja de acero poderosa"] = {
187490,
},
["Esencia de acero puro poderosa"] = {
187491,
},
["Esencia tejemaleficios poderosa"] = {
187492,
},
["Amplificador de taladita poderoso"] = {
187493,
},
["Cristal de arma poderoso"] = {
187494,
},
["Tarot hechizado poderoso"] = {
187495,
},
["Bocapiñón avanzado"] = {
187496,
},
["Reductor de siseo bidireccional"] = {
187497,
},
["Esencia pulida salvaje"] = {
187513,
},
["Esencia de forja de acero salvaje"] = {
187514,
},
["Esencia de acero puro salvaje"] = {
187515,
},
["Esencia tejemaleficios salvaje"] = {
187516,
},
["Amplificador de taladita salvaje"] = {
187517,
},
["Cristal de arma salvaje"] = {
187518,
},
["Tarot hechizado salvaje"] = {
187519,
},
["Aguja percutora de taladita"] = {
187520,
},
["Lentes de bloqueo de infrazul"] = {
187521,
},
["Descubrimiento"] = {
205253,
216767,
319244,
319246,
319247,
},
["Guardián del nido corrupto"] = {
187532,
},
["6.2 Pet Battles - Pet Supplies (Fel-Touched)"] = {
187534,
},
["Colocando explosivos"] = {
187547,
},
["Cría de piralúpido"] = {
187555,
},
["Piedra de entrenamiento de batalla tocada por la vileza"] = {
187567,
},
["Maalus"] = {
187605,
187615,
},
["Nithramus"] = {
187607,
187611,
},
["Thorasus"] = {
187608,
187614,
},
["Sanctus"] = {
187609,
187613,
},
["Etheralus"] = {
187610,
187612,
},
["Taladita de golpe crítico inmaculada"] = {
187750,
},
["Taladita de celeridad inmaculada"] = {
187754,
},
["Taladita de maestría inmaculada"] = {
187755,
},
["Taladita de aguante inmaculada"] = {
187757,
},
["Bomb Collected Credit"] = {
187657,
},
["La flor perfecta"] = {
187676,
},
["Pétalo vil"] = {
187681,
},
["Blandón del Despertar"] = {
187748,
},
["Caída lenta."] = {
220485,
},
["Rayo despampanante"] = {
187892,
},
["Vara despampanante"] = {
187935,
},
["Dummy"] = {
279418,
},
["Poción de sanación ancestral"] = {
188016,
188297,
188299,
188300,
},
["Poción de maná ancestral"] = {
188017,
188301,
188302,
188303,
},
["Poción de rejuvenecimiento ancestral"] = {
188018,
188304,
188305,
188306,
},
["Jarabe de magia pura"] = {
188019,
188307,
188308,
188309,
},
["Elixir Sylvan"] = {
188020,
188310,
188311,
188312,
},
["Elixir de avalancha"] = {
188021,
188313,
188314,
188315,
},
["Poción de soplo aéreo"] = {
188024,
188319,
188320,
188321,
},
["Piedra de alquimista infernal"] = {
188026,
188322,
188323,
188324,
},
["Poción de gracia letal"] = {
188027,
188325,
188326,
188327,
},
["Poción de la guerra antigua"] = {
188028,
188328,
188329,
188330,
},
["Poción inalterable"] = {
188029,
188331,
188332,
188333,
},
["Poción de torrente ley"] = {
188030,
188334,
188335,
188336,
},
["Frasco del pacto susurrado"] = {
188031,
188337,
188338,
188339,
},
["Frasco del séptimo demonio"] = {
188033,
188340,
188341,
188342,
},
["Frasco de los ejércitos interminables"] = {
188034,
188343,
188344,
188345,
},
["Frasco de las diez mil cicatrices"] = {
188035,
188346,
188347,
188348,
},
["Caldero de espíritus"] = {
188036,
188349,
188350,
188351,
},
["Tiburón abandonado"] = {
188084,
},
["Frasco de espíritu"] = {
188116,
},
["Foco personal"] = {
188172,
},
["Pista 3"] = {
188193,
},
["Silla de champiñón de cueva"] = {
188194,
},
["Un casco vikingo pequeño"] = {
188226,
},
["Gorro de Barbaférrea"] = {
188228,
},
["Un sudario ninja pequeño"] = {
188230,
},
["Espada de la verdad"] = {
188232,
},
["Un yelmo de placas pequeño"] = {
188239,
},
["Un sombrero pirata pequeño"] = {
188241,
},
["Reservas de munición"] = {
188250,
},
["Escáner aéreo automatizado"] = {
188251,
},
["Cuarteles adicionales"] = {
188253,
},
["Lanzador de humo vil"] = {
188254,
},
["Almacén de comida"] = {
188255,
},
["Catalejo fantasmal"] = {
188256,
},
["Estabilizador interno giroscópico"] = {
188257,
},
["Cortador de hielo"] = {
188258,
},
["Tanques de combustible nitro"] = {
188259,
},
["Minas ruidosas Q-43"] = {
188260,
},
["Tripulación salada"] = {
188261,
},
["Campo de amplificación sónica"] = {
188262,
},
["Timón de hierro genuino"] = {
188263,
},
["Red de pesca Tuskarr"] = {
188264,
},
["Inhundible"] = {
188265,
},
["Módulo de recuperación de restos"] = {
188266,
},
["Brebajeskaggl"] = {
188316,
188317,
188318,
},
["Fogata llama vil"] = {
188401,
},
["Pechera de Fuego infernal"] = {
188421,
},
["Guantes de Fuego infernal"] = {
188422,
},
["Yelmo de Fuego infernal"] = {
188423,
},
["Piernas de Fuego infernal"] = {
188425,
},
["Sobrehombros de Fuego infernal"] = {
188426,
},
["Distintivo de Fuego infernal"] = {
188427,
},
["11º aniversario de WoW"] = {
188454,
},
["Rociador de insectos"] = {
188466,
201854,
},
["Fauce rancia"] = {
215404,
},
["Consistencia"] = {
194286,
},
["Hambre eterna"] = {
208985,
},
["Almizcle de murciélago"] = {
188696,
},
["Sombras mortales"] = {
340092,
},
["Invocando diablillo"] = {
188728,
},
["Tesoros de Altamontaña"] = {
188741,
},
["Esencia destilada de Zanzil"] = {
188756,
},
["Tomador de vela"] = {
188769,
},
["Transmutación salvaje"] = {
188800,
188801,
188802,
},
["Buscatesoros"] = {
188843,
},
["Objeto potenciador"] = {
188845,
},
["Adaptar"] = {
274072,
},
["Carnada de pez Furia bocavil"] = {
188904,
},
["El secreto del moco"] = {
189016,
},
["Gronnito Sangre vil del Gladiador salvaje"] = {
189043,
},
["Gronnito Sangre vil del Gladiador belicista"] = {
189044,
},
["Espadas cristalinas"] = {
214838,
},
["Acuerdo comercial: Desterrados Arakkoa"] = {
189205,
},
["Cuerno de Havi"] = {
189244,
},
["Obelisco primigenio corrupto"] = {
189269,
},
["Fragmento de Cyrukh"] = {
189357,
},
["Burning Blade"] = {
189363,
},
["Gronnito Puño de carbón"] = {
189364,
},
["Medallón de la Legión"] = {
189389,
},
["Convertir en petróleo"] = {
189419,
},
["Invocar esquife del capitán"] = {
189439,
},
["Las Espadas Gemelas del Falsario"] = {
189916,
},
["Bolsa de comida para ardillas de Skolleador"] = {
189561,
},
["Quemador de llama vil"] = {
189624,
},
["Bellota mágica"] = {
189664,
334348,
},
["Te llevaste la vela"] = {
189807,
},
["Teletransporte al astillero"] = {
189838,
},
["Recuerdo del Árbol Madre"] = {
339064,
},
["Pedido urgente: astillero"] = {
189962,
},
["Acechador vil Illidari"] = {
189998,
},
["Celador de arboleda"] = {
189999,
},
["Mordiscos"] = {
190020,
},
["Invocar a Pata brillante"] = {
190035,
},
["Invocar a Murkidan"] = {
190036,
},
["Adquirir mapa del tesoro: Jungla Tanaan"] = {
190180,
},
["Invocar prole rescatada"] = {
190288,
},
["Especial de Helbrim"] = {
190337,
},
["Moler hierbaescarcha en masa"] = {
190381,
},
["Moler epilobio en masa"] = {
190382,
},
["Moler atrapamoscas de Gorgrond en masa"] = {
190383,
},
["Moler borraja en masa"] = {
190384,
},
["Moler florflechada de Nagrand en masa"] = {
190385,
},
["Moler orquídeas de Talador en masa"] = {
190386,
},
["Poción de pústulas burbujeantes"] = {
190532,
},
["Pallas"] = {
190583,
},
["Dowser Buenhacer"] = {
190584,
},
["Sacerdote solar Vayx"] = {
190585,
},
["Construir plataforma petrolífera"] = {
190606,
},
["Purificando"] = {
190608,
},
["Creando montón"] = {
190626,
},
["Dowser Chispa grande"] = {
190631,
},
["Pionero"] = {
441348,
441355,
441357,
},
["Enseñanzas saberon: Pionero"] = {
190633,
},
["Confalón de batalla de Rebanacabezas de Vol'jin"] = {
190634,
},
["Confalón de batalla de Mano del Profeta"] = {
190639,
},
["Confalón de batalla de Acechadores de sable"] = {
190640,
},
["Confalón de batalla de La orden de los despertados"] = {
190641,
},
["Traje ceremonial de Karabor"] = {
190653,
},
["Equipo de batalla de Bruto Lobo Gélido"] = {
190655,
},
["Halcón de fuego llameante"] = {
190681,
},
["Cachorro salvaje"] = {
190682,
},
["Jabainferno Barba crecida"] = {
190690,
},
["Crédito de Crematoria"] = {
190777,
},
["Huevos viles con jamón"] = {
190788,
190829,
},
["Buscar presa"] = {
190809,
190810,
299843,
},
["Trampa abisal"] = {
435475,
440771,
},
["Disfraz de gnoll"] = {
190826,
},
["Trueno Furioso inflable"] = {
190831,
},
["Disfraz bellísimo de VanCleef"] = {
190837,
},
["Palabra de golpe crítico"] = {
190866,
190992,
191009,
},
["Palabra de celeridad"] = {
190867,
190993,
191010,
},
["Palabra de maestría"] = {
190868,
190994,
191011,
},
["Palabra de versatilidad"] = {
190869,
190995,
191012,
211546,
},
["Vínculo de golpe crítico"] = {
190870,
190996,
191013,
},
["Vínculo de celeridad"] = {
190871,
190997,
191014,
},
["Vínculo de maestría"] = {
190872,
190998,
191015,
},
["Vínculo de versatilidad"] = {
190873,
190999,
191016,
},
["Palabra de fuerza"] = {
190874,
191000,
191017,
},
["Palabra de agilidad"] = {
190875,
191001,
191018,
},
["Palabra de intelecto"] = {
190876,
191002,
191019,
},
["Vínculo de fuerza"] = {
190877,
191003,
191020,
},
["Vínculo de agilidad"] = {
190878,
191004,
191021,
},
["Vínculo de intelecto"] = {
190879,
191005,
191022,
},
["Marca de la Zarpa"] = {
190892,
191006,
191023,
},
["Marca del ejército distante"] = {
190893,
191007,
191024,
},
["Marca del sátiro oculto"] = {
190894,
191008,
191025,
},
["Favor del carroñero"] = {
190954,
},
["Favor del Buscagemas"] = {
190955,
},
["Favor del Cosechador"] = {
190956,
},
["Favor del Carnicero"] = {
190957,
},
["Cerveza misteriosa"] = {
190968,
},
["Jabalí vil Colmillo de la muerte"] = {
190977,
},
["Herboristería de Legion"] = {
190988,
},
["Minería de Legion"] = {
190989,
},
["Desuello de Legion"] = {
190990,
},
["Topografía de Legion"] = {
190991,
},
["Llamada del cazador"] = {
210642,
},
["Caldero encantado"] = {
191071,
191074,
},
["Antorcha encantada"] = {
191072,
191075,
},
["Lápiz encantado"] = {
191073,
191076,
},
["Brasero de luz ley"] = {
191078,
223297,
},
["Bola de nieve salvaje"] = {
191135,
},
["Cañón endotérmico"] = {
191176,
},
["Disfraz bellísimo de Alamuerte"] = {
191194,
},
["Disfraz de gárgola"] = {
191204,
},
["Disfraz de nerubiano"] = {
191205,
},
["Disfraz de ente"] = {
191206,
},
["Sidra de manzana burbujeante"] = {
191212,
},
["Bola de nieve amarilla"] = {
191214,
},
["Ilusión: agarre del invierno"] = {
217452,
},
["\"Pequeño feliz\""] = {
191219,
},
["Activar Combatientes festivos"] = {
191300,
},
["Activar Destello de Halloween"] = {
191301,
},
["Activar Invitados espantosos"] = {
191302,
},
["Activar Cerveza de la bruja"] = {
191303,
},
["Activa Reptadores espeluznantes"] = {
191304,
},
["Paquete de fiesta \"A encenderlo\""] = {
191305,
},
["Árboles y obsequios"] = {
191306,
},
["Trineo y combatientes de nieve"] = {
191307,
},
["Guardias y Criswold"] = {
191308,
},
["Muérdago y calcetines"] = {
191309,
},
["Esbirro de Gruñus"] = {
191314,
},
["Citación real"] = {
191405,
191467,
},
["Espiral letal"] = {
334949,
},
["Osezno fauceniza"] = {
191425,
},
["Runa Vantus: Ursoc"] = {
191464,
192808,
192860,
192891,
},
["Baraja de Dominio"] = {
191563,
191654,
},
["Baraja de Fuego infernal"] = {
191611,
191655,
},
["Baraja de Promesas"] = {
191623,
191656,
},
["Baraja de Inmortalidad"] = {
191632,
191657,
},
["Aterracielos volador"] = {
191633,
},
["Guardatormentas"] = {
214864,
},
["Abrecaminos de Draenor"] = {
191645,
},
["Naipe de la Luna Negra de la Legión"] = {
192859,
192890,
},
["Aura de mezcla"] = {
191661,
},
["Flor conmemorativa"] = {
191846,
},
["Selección de Ronos"] = {
191910,
},
["Cara Melo"] = {
191920,
},
["Golpes siniestros"] = {
215658,
},
["Gruñoncitos"] = {
191967,
},
["Espíritu restituido"] = {
191993,
},
["Expulsar Luz"] = {
214198,
},
["Comer raciones"] = {
192119,
},
["Golpe de relámpago"] = {
193883,
},
["Saco de arañas"] = {
192165,
},
["Saco de arañas espectrales"] = {
192166,
},
["Moneda de muchas caras"] = {
192225,
},
["Poción de protección vil"] = {
192233,
},
["Marca del acechador"] = {
195696,
},
["Un diminuto disfraz de espantapájaros"] = {
192472,
},
["Flanco descompuesto"] = {
192475,
},
["Pútrido"] = {
433649,
},
["Arreglando"] = {
333725,
},
["Aguas turbulentas"] = {
289885,
},
["Pergamino de conocimiento olvidado"] = {
192729,
192802,
},
["Disfraz de alimaña convincente"] = {
195427,
},
["Perdición de Reyes"] = {
214320,
},
["Runa Vantus: Nythendra"] = {
192761,
192809,
192861,
192892,
},
["Runa Vantus: Il'gynoth, el Corazón de la Corrupción"] = {
192762,
192810,
192862,
192893,
},
["Runa Vantus: Dragones de Pesadilla"] = {
192763,
192811,
192863,
192894,
},
["Runa Vantus: Xavius"] = {
192764,
192812,
192864,
192895,
},
["Runa Vantus: Elerethe Renferal"] = {
192765,
192813,
192865,
192896,
},
["Runa Vantus: Cenarius"] = {
192766,
192814,
192866,
192897,
},
["Runa Vantus: Skorpyron"] = {
192767,
192815,
192867,
192898,
},
["Runa Vantus: Anomalía cronomática"] = {
192768,
192816,
192868,
192899,
},
["Runa Vantus: Trilliax"] = {
192769,
192817,
192869,
192900,
},
["Runa Vantus: Hoja de Hechizo Aluriel"] = {
192770,
192818,
192870,
192901,
},
["Runa Vantus: Tichondrius"] = {
192771,
192819,
192871,
192902,
},
["Runa Vantus: Alto botanista Tel'arn"] = {
192772,
192820,
192872,
192903,
},
["Runa Vantus: Krosus"] = {
192773,
192821,
192873,
192904,
},
["Runa Vantus: Estrella Augur Etraeus"] = {
192774,
192822,
192874,
192905,
},
["Runa Vantus: gran magistrix Elisande"] = {
192775,
192823,
192875,
192906,
},
["Runa Vantus: Gul'dan"] = {
192776,
192824,
192876,
192907,
},
["Kit de novela de romance tórrida"] = {
211981,
},
["Glifo de desvanecimiento fantasmal"] = {
192838,
},
["Grimorio del diablillo vil"] = {
192839,
219425,
},
["Glifo de chispas"] = {
192840,
},
["Glifo de Apagón"] = {
192841,
},
["Glifo del centinela"] = {
192842,
},
["Glifo de Relámpago de grulla crepitante"] = {
192843,
},
["Glifo del Raptor espectral"] = {
192844,
},
["Glifo de Bengala Estelar"] = {
192845,
},
["Glifo de la Reina"] = {
192846,
},
["Glifo de las almas tocadas por la vileza"] = {
192849,
},
["Glifo de llamas chisporroteantes"] = {
192850,
},
["Glifo de alas fangosas"] = {
192851,
},
["Glifo de alas rasgadas"] = {
192852,
},
["Tarot de profecía"] = {
192855,
192856,
},
["10 de maná ancestral"] = {
192922,
},
["Firma el contrato"] = {
192924,
},
["Lanzar disco"] = {
192968,
},
["Disfraz de cuervoso de Shwayder"] = {
192999,
},
["Rapiñador de arboleda"] = {
193007,
},
["Colocando gasas en las heridas"] = {
193077,
},
["30 de maná ancestral"] = {
193080,
},
["70 de maná ancestral"] = {
193081,
},
["Marcador de cronoviaje TBC"] = {
196969,
},
["Marcador de cronoviaje WLK"] = {
196970,
},
["Objeto 7.0 - Viñeta - Stormheim - Proc de manada de lobos"] = {
193179,
},
["Credit - Shard Collected"] = {
193253,
},
["Hijo de Cocosangre"] = {
193279,
},
["Rostro de los vrykul"] = {
193287,
},
["7.0 Stormheim - Recompensa de viñeta - Calamar principal - BJI"] = {
193291,
},
["Lanzar barco de juguete vrykul"] = {
193310,
},
["Invocar a Vethir"] = {
193327,
},
["Memoria del espíritu de Helheim"] = {
193333,
},
["Mordedura de Fenri"] = {
193339,
},
["Gema incrustada de percebe"] = {
193345,
},
["Absorbiendo"] = {
280636,
290822,
291566,
},
["Crispin"] = {
193368,
},
["Emmigosa"] = {
193388,
},
["Player Tether"] = {
193407,
},
["Gelatina de aguaturbia"] = {
193434,
},
["Mirada de la Legión"] = {
193456,
230150,
},
["Llamado eterno del Vacío"] = {
336214,
},
["Bombardeo vil"] = {
337775,
},
["Vástago natormento"] = {
193514,
},
["Infusión de cristal vil"] = {
193547,
},
["Maligno de maná energizado"] = {
193572,
},
["Maligno de maná potenciado"] = {
193588,
},
["Maligno de maná empíreo"] = {
193589,
},
["Viajes dimensionales básicos"] = {
193669,
},
["Tsunami de Aguablanca"] = {
193679,
},
["Polluelo Cuerno del Cielo"] = {
193680,
},
["Invocar escolopácido"] = {
193687,
},
["Corcel de guerra prestigioso"] = {
193695,
},
["Recuperando el Martillo maldito"] = {
193749,
},
["Teletransporte: Salón del Guardián"] = {
193759,
},
["Extrayendo muestras"] = {
201044,
},
["Plantar aethril"] = {
193795,
},
["Plantar frondasueño"] = {
193797,
},
["Plantar vulpinia"] = {
193798,
},
["Plantar fjarnskaggl"] = {
193799,
},
["Plantar rosa luz estelar"] = {
193800,
},
["Plantar hierba vil"] = {
193801,
},
["Botarang con punta de pinchos"] = {
193832,
},
["Sensación rara"] = {
193841,
},
["Broot"] = {
193943,
},
["Crear trampa de campo estático"] = {
193945,
},
["Trampa para osos kvaldir"] = {
193958,
},
["Poción de huida cobarde"] = {
194076,
},
["Diente intacto"] = {
194170,
},
["Garra intacta"] = {
194171,
},
["Carnicería de Legion"] = {
194173,
},
["Destripamiento de Legion"] = {
194203,
},
["Pinchos viles"] = {
238524,
},
["Espejo perdido en el tiempo"] = {
194812,
},
["Cochinito vil"] = {
194294,
},
["Gelatina rellena"] = {
194330,
},
["Pisáurido"] = {
194357,
},
["Imbuyendo"] = {
417962,
},
["Picada guardia nocturna"] = {
194393,
},
["Infusión de Saylanna"] = {
194418,
},
["¡Babeado!"] = {
433647,
},
["Dracohalcón eclipse"] = {
194464,
},
["Marca de los Lengua de ceniza"] = {
194481,
},
["Voluntad de Rasganorte"] = {
194544,
},
["Mención del Kirin Tor"] = {
194553,
},
["Mención de la Espada de Ébano"] = {
194558,
},
["Mención de la Cruzada Argenta"] = {
194559,
},
["Mención de los Hijos de Hodir"] = {
194561,
},
["Mención del Acuerdo del Reposo del Dragón"] = {
194562,
},
["Asiento del amor"] = {
194623,
},
["Mención del Consorcio"] = {
194568,
},
["Mención de los Sha'tar"] = {
194569,
},
["Mención de Thrallmar"] = {
194570,
},
["Mención del Bastión del Honor"] = {
194574,
},
["Mención de la Expedición Cenarion"] = {
194575,
},
["Mención de los Vigilantes del Tiempo"] = {
194576,
},
["Mención del Bajo Arrabal"] = {
194578,
},
["Objeto - Invocación del Reloj de arena de la eternidad"] = {
194579,
},
["Mancha del Mar"] = {
215670,
},
["Lanza de angustia"] = {
242605,
},
["Mención de la Expedición de la Horda"] = {
194609,
},
["Mención de la Vanguardia de la Alianza"] = {
194613,
},
["Viaje espiritual"] = {
214147,
256697,
},
["Ataduras de pellejo de guerra"] = {
194703,
194711,
},
["Cinturón de pellejo de guerra"] = {
194704,
194716,
},
["Guardahombros de pellejo de guerra"] = {
194705,
194717,
},
["Pantalones de pellejo de guerra"] = {
194706,
194712,
},
["Máscara de pellejo de guerra"] = {
194707,
194713,
},
["Guantes de pellejo de guerra"] = {
194708,
194714,
},
["Escarpines de pellejo de guerra"] = {
194709,
194715,
},
["Jubón de pellejo de guerra"] = {
194710,
194718,
},
["Brazales de terrocuero"] = {
194719,
194727,
194787,
},
["Cinturón de terrocuero"] = {
194720,
194728,
194788,
},
["Guardahombros de terrocuero"] = {
194721,
194729,
194789,
},
["Pantalones de terrocuero"] = {
194722,
194730,
194786,
},
["Máscara de terrocuero"] = {
194723,
194731,
194784,
},
["Guantes de terrocuero"] = {
194724,
194732,
194790,
},
["Escarpines de terrocuero"] = {
194725,
194733,
194785,
},
["Jubón de terrocuero"] = {
194726,
194734,
194791,
},
["Bandas de batalla"] = {
194743,
194751,
},
["Faja de batalla"] = {
194744,
194756,
},
["Bufas de batalla"] = {
194745,
194757,
},
["Leotardos de batalla"] = {
194746,
194752,
},
["Yelmo de guerra de batalla"] = {
194739,
194747,
194753,
},
["Mandiletes de batalla"] = {
194748,
194754,
},
["Botines de batalla"] = {
194741,
194749,
194755,
},
["Camisote de batalla"] = {
194750,
194758,
},
["Bandas de escama grabada"] = {
194759,
194767,
194796,
},
["Faja de escama grabada"] = {
194760,
194768,
194797,
},
["Bufas de escama grabada"] = {
194761,
194769,
194798,
},
["Leotardos de escama grabada"] = {
194762,
194770,
194792,
},
["Yelmo de guerra de escama grabada"] = {
194763,
194771,
194794,
},
["Mandiletes de escama grabada"] = {
194764,
194772,
194799,
},
["Botines de escama grabada"] = {
194765,
194773,
194793,
},
["Camisote de escama grabada"] = {
194766,
194774,
194795,
},
["Aro ígneo"] = {
194775,
213325,
},
["Cama de cuero para mascota"] = {
194776,
},
["Correa de cuero para mascotas"] = {
194778,
213314,
},
["Asiento del amor de cuero"] = {
194779,
},
["Arnés para montar vetecuerno"] = {
194780,
},
["Colmillo de Hocicogris"] = {
194807,
},
["Vientos cortantes"] = {
433082,
433184,
433185,
433186,
},
["Crear receta de peletería"] = {
195093,
},
["Reparando núcleo"] = {
195130,
},
["Empujar objeto - Pellejo de Aullahielo"] = {
195157,
},
["Empujar objeto - Pellejo de Occu'thar"] = {
195158,
},
["Empujar objeto - Pellejo de Horridonte"] = {
195159,
},
["Empujar objeto - Pellejo de Fenryr"] = {
195160,
},
["Empujar objeto - Escama de Drakol'nir"] = {
195161,
},
["Empujar objeto - Escama de Rencor abisal"] = {
195162,
},
["Empujar objeto - Escama de Sartharion"] = {
195163,
},
["Empujar objeto - Escama de Garalon"] = {
195164,
},
["Empujar objeto - Escama de Serpentrix"] = {
195165,
},
["Empujar objeto - Escama de hipogrifo enorme"] = {
195166,
},
["Hablar con náufrago capturado"] = {
195183,
},
["Cuchillo de desuello de mamá"] = {
195258,
},
["Invocaciones de la archimaga Modera"] = {
195264,
},
["Armadura reforzada"] = {
253084,
},
["Energía de la Fuente de la Noche"] = {
214571,
214577,
},
["Cabrilla fétida"] = {
195368,
},
["Aventurero hojacardo"] = {
195369,
},
["Gatito sable resucitado"] = {
195370,
},
["Vinculador de luz ley"] = {
195379,
},
["Favor del torneo"] = {
195386,
},
["Abalorio JCJ de mercenario"] = {
195405,
},
["Efectos de la vara Syxsehnz"] = {
195461,
},
["Desplegar cofre atrapado"] = {
195470,
},
["Broche de plata gilneano"] = {
195498,
},
["Disfraz de Cardohoja"] = {
195509,
},
["Tótem pesadilla miniatura"] = {
195545,
},
["Abrir portal de la Legión"] = {
195604,
},
["Implementar Tesoro interminable"] = {
195692,
},
["Visión del Aspecto Verde"] = {
195708,
},
["Invocar muñeca desgastada"] = {
195753,
},
["Invocar estatua de plumalunar"] = {
195782,
},
["Bendición del oteador"] = {
195806,
},
["Ganzúa con joyas"] = {
195809,
},
["Ámbar intenso mortal"] = {
195848,
},
["Azsunita rápida"] = {
195849,
},
["Ópalo de reina magistral"] = {
195851,
},
["Ojo de profecía mortal"] = {
195852,
},
["Albaluz rápida"] = {
195853,
},
["Rubí sombrío magistral"] = {
195855,
},
["Anillo de ámbar intenso"] = {
195856,
195902,
195923,
},
["Aro de piedra celestial"] = {
195857,
195903,
195924,
},
["Aro de azsunita"] = {
195858,
195904,
195925,
},
["Colgante de ámbar intenso"] = {
195859,
195905,
195926,
},
["Colgante de piedra celestial"] = {
195860,
195906,
195927,
},
["Colgante de azsunita"] = {
195861,
195907,
195928,
},
["Sortija profética"] = {
195862,
195908,
195929,
},
["Sortija de La Vorágine"] = {
195863,
195909,
195930,
},
["Sortija de albaluz"] = {
195864,
195910,
195931,
},
["Colgante de rubí sombrío hechicero"] = {
195865,
195911,
195932,
},
["Medallón de albaluz bendito"] = {
195866,
195912,
195933,
},
["Gargantilla de pandemonita retorcida"] = {
195867,
195913,
195934,
},
["Colgante de rubí sombrío sutil"] = {
195868,
195914,
195935,
},
["Collar tranquilo de profecía"] = {
195869,
195915,
195936,
},
["Gargantilla de pandemonita vengativa"] = {
195870,
195916,
195937,
},
["Amuleto de Sylvan de la Vorágine"] = {
195871,
195917,
195938,
},
["Collar intrépido de profecía"] = {
195872,
195918,
195939,
},
["Amuleto de La Vorágine antiguo"] = {
195873,
195919,
195940,
},
["Medallón de albaluz recto"] = {
195874,
195920,
195941,
},
["Gorjal de piedra furia rabiosa"] = {
195875,
195921,
195942,
},
["Gorjal de piedra furia macabro"] = {
195876,
195922,
195943,
},
["Ojo del sable"] = {
195877,
},
["Ojo del sable de fuerza"] = {
195878,
},
["Ojo del sable de agilidad"] = {
195879,
},
["Ojo del sable de Intelecto"] = {
195880,
},
["Camino de Elothir"] = {
195949,
},
["Amigo de bolsillo"] = {
195991,
},
["Amigo en el bolsillo"] = {
195994,
},
["Pícaro verdadero"] = {
196000,
},
["Felo'melorn"] = {
196023,
},
["Enviar evento"] = {
222304,
222429,
222435,
225475,
225490,
228544,
234832,
},
["Purificar alma"] = {
323436,
},
["Tomando el control"] = {
196184,
},
["Vigor profano"] = {
428921,
},
["Tormenta agitada"] = {
278719,
},
["Abrazo de Zanzil"] = {
196342,
},
["Gualdrapa de cuero de petrapiel"] = {
196648,
208705,
},
["Milagro divino"] = {
226277,
},
["Luz en la oscuridad"] = {
196415,
},
["Eliminar rastreo"] = {
196417,
},
["Caminando por el sol"] = {
196420,
},
["Sacrificio eterno"] = {
196423,
},
["Eliminar libros"] = {
196431,
196433,
196435,
196436,
},
["Garrafilada"] = {
196446,
341495,
},
["Cuerno de escudero de plata"] = {
196454,
},
["Perforar burbuja de Sashj'tar"] = {
196494,
},
["Baliza de luz estelar"] = {
196535,
},
["Magia volátil"] = {
215857,
},
["Ojo cristalino de Undravius"] = {
196583,
},
["Falla dimensional"] = {
214869,
},
["Tromba de las sombras"] = {
395758,
397673,
397675,
397677,
},
["Eliminando corrupción"] = {
196669,
},
["Desplumar"] = {
370150,
},
["Espíritu de Eche'ro"] = {
196681,
},
["Imagen divina"] = {
336400,
},
["Crear cometa Cuerno del Cielo"] = {
196757,
},
["Cometa Cuerno del Cielo descuidada"] = {
196759,
},
["Cometa Cuerno del Cielo de plumas de roc"] = {
196768,
},
["Generador de diablillos"] = {
196777,
},
["Colocar carpa"] = {
196792,
},
["Alma destrozada"] = {
218886,
},
["Esplendor del vetecuerno"] = {
196847,
},
["Aura de piedra demoníaca"] = {
196904,
},
["Disparo de alimañas"] = {
196974,
},
["Iniciar gesta Mardum"] = {
197118,
},
["Enviar evento de juego de runa y destruir"] = {
197136,
},
["Arrancatripas"] = {
266937,
},
["Palanqueta"] = {
197257,
},
["Vínculo de Hati"] = {
197344,
},
["Especial de trueno"] = {
197373,
},
["Armamento perfeccionado"] = {
197382,
},
["Sobredosis de poder"] = {
329831,
},
["Fuerza del alma"] = {
309525,
},
["Derrumbe"] = {
214396,
},
["Orador del Sino"] = {
205755,
},
["Gancho brutal"] = {
214168,
},
["Bombardeo arcano"] = {
332892,
},
["Soplido de cuerno"] = {
197828,
},
["7.0 Artefactos - Todas las armas - Pasiva equipada con armas generales (CSA)"] = {
197886,
},
["Estilo de la montaña"] = {
214423,
},
["Gran festín de Valhallas"] = {
198643,
},
["Armatesta de activación por parpadeo"] = {
198991,
199005,
},
["Armatesta táctica"] = {
198992,
199006,
},
["Armatesta de cerrojo"] = {
198993,
199007,
},
["Armatesta reforzada"] = {
198994,
199008,
},
["Cañón craneal semiautomágico"] = {
198968,
198995,
199009,
},
["Cañón craneal recortado"] = {
198969,
198996,
199010,
},
["Cañón craneal de doble barril"] = {
198970,
198997,
199011,
},
["Cañón craneal con vistaferro"] = {
198971,
198998,
199012,
},
["Dispensador de balas desplegable"] = {
198999,
199013,
200271,
},
["Carga de pólvora"] = {
199000,
199014,
200285,
202039,
},
["Pistola de venda de bombeo"] = {
199001,
199015,
200287,
},
["Mochila de munición"] = {
199002,
199016,
199059,
},
["Martillo automático"] = {
199003,
199017,
199109,
},
["Pilón detector de errores"] = {
199004,
199018,
199115,
},
["Pistobotas"] = {
202844,
},
["Generador de agujeros de gusano dentro de Dalaran"] = {
198979,
},
["Tutorial de diseño de circuitos de Joyatrón"] = {
198980,
200015,
},
["Módulo de Atraquito: modo de generación de agujero de gusano"] = {
198983,
200149,
},
["Módulo de Atraquito: modo reparación"] = {
198984,
200087,
},
["Módulo de Atraquito: modo falla de detección"] = {
198985,
200106,
},
["Módulo de Atraquito: modo distribución de bocadillos"] = {
200145,
},
["Módulo de Atraquito: modo accesorios"] = {
198989,
200146,
},
["Módulo de Atraquito: modo de combate piloteado"] = {
200148,
},
["Golpeado por el trueno"] = {
376238,
},
["Cetro de Toryl"] = {
199200,
},
["Piedra lunar grande"] = {
199296,
},
["Crear Piedra portal de la Legión superior"] = {
199300,
},
["Activar Portal superior"] = {
222032,
},
["Invocar Torbellino"] = {
199307,
},
["Absorber carga"] = {
199404,
},
["Tesoros de Suramar"] = {
199416,
},
["Cólera de consumo"] = {
337128,
},
["Al'burq"] = {
199502,
},
["Negociar"] = {
404583,
},
["[DNT] Literally Jurassic Ping"] = {
199763,
},
["Recuperando las Armas de la tormenta"] = {
199859,
},
["Recuperando las Garras de Ursoc"] = {
199963,
},
["Agujero de gusano dentro de Dalaran"] = {
199978,
},
["Prueba"] = {
210215,
},
["Ojo de Azzorok"] = {
200060,
},
["Invocar a Atraquito"] = {
200061,
},
["Sangre"] = {
1245001,
1245053,
1253221,
},
["Modulo de Atraquito: modo visualización de fuegos artificiales"] = {
200144,
},
["Fauce de los Malditos"] = {
200152,
},
["Ficha de Primera Arcanista"] = {
200170,
},
["Icor de Pesadilla"] = {
222015,
},
["Alimentarse de los débiles"] = {
214224,
},
["Thas'dorah"] = {
200279,
},
["Protección de la Luz"] = {
220058,
},
["Piedra de salud de la Legión"] = {
200452,
},
["Destripar liebre"] = {
200454,
},
["Potenciador de ambiente sónico"] = {
200466,
210563,
},
["Recalibrando"] = {
303521,
},
["Liberación de Tyr"] = {
200652,
214855,
},
["Mención de los Vengadores de Hyjal"] = {
200706,
},
["Mención del clan Faucedraco"] = {
200708,
},
["Mención de los Guardianes de Hyjal"] = {
200709,
},
["Mención de los Ramkahen"] = {
200711,
},
["Mención del Anillo de la Tierra"] = {
200712,
},
["Mención de Therazane"] = {
200713,
},
["Mención del clan Martillo Salvaje"] = {
200714,
},
["Cata Timewalking Marker"] = {
200812,
},
["Fuego lunar gemelo"] = {
200818,
},
["Ira de los Valarjar"] = {
200845,
},
["Ira del Durmiente"] = {
214844,
},
["Sobrecargar escudo"] = {
200858,
},
["Locura de sangre"] = {
273420,
},
["Piedra de muerte"] = {
324346,
324365,
},
["Lanza de Luz"] = {
214203,
},
["Adorno resplandeciente de Guraturdido"] = {
201072,
},
["Atracador del Tiempo Infinito"] = {
201098,
},
["Seguidor: Ritssyn Llamafruncida"] = {
201163,
},
["Seguidora: Lulubelle Chispobang"] = {
201166,
},
["Simulador de Alamuerte"] = {
201179,
},
["Carta lacrada"] = {
201253,
},
["Digna"] = {
201314,
},
["Punta de la espada de Brutarg"] = {
201348,
},
["Festín suculento"] = {
201351,
201515,
201542,
201562,
},
["Festín copioso de Suramar"] = {
201352,
201516,
201543,
201563,
},
["Plantando semilla"] = {
201353,
},
["Sentencia divina"] = {
201371,
},
["Demonicidio"] = {
201404,
201407,
},
["Mirada del vacío"] = {
201409,
},
["Pata con sal y pimienta"] = {
201413,
201524,
201544,
},
["Baluarte de pureza"] = {
201414,
},
["Demonios internos"] = {
337548,
},
["Branquiamusgo frito"] = {
201496,
201525,
201545,
},
["Rayatormenta al escabeche"] = {
201497,
201526,
201546,
},
["Faronaar efervescente"] = {
201498,
201527,
201547,
},
["Asado de costilla condimentado"] = {
201499,
201528,
201548,
},
["Costillas a la barbacoa ley"] = {
201500,
201529,
201549,
},
["Cocido de Suramar"] = {
201501,
201530,
201550,
},
["Barracuda Mrglgagh"] = {
201502,
201531,
201551,
},
["Rayatormenta con aroma de koi"] = {
201503,
201532,
201552,
},
["Salmón al estilo drogbar"] = {
201504,
201533,
201553,
},
["El magister hambriento"] = {
201505,
201534,
201554,
},
["Ensalada azshari"] = {
201506,
201535,
201555,
},
["Plato de delicia nato nocturno"] = {
201507,
201536,
201556,
},
["Plato de pescado rebosado en semillas"] = {
201508,
201537,
201557,
},
["Pezbrul especial"] = {
201511,
201538,
201558,
},
["Tiras de caballa seca"] = {
201512,
201539,
201559,
},
["Tartar de oso"] = {
201513,
201540,
201560,
},
["Aplicando el bálsamo de viento de las hojas"] = {
201583,
},
["Tocino"] = {
201676,
},
["Tocino crujiente"] = {
201683,
201684,
201685,
},
["Volver a aprender misiones de minería"] = {
201696,
280519,
},
["Arqueología de Legion"] = {
201709,
},
["Llaves de la Academia"] = {
201712,
},
["Equipamiento de explorador submarino"] = {
201721,
},
["Boya remolcadora"] = {
201741,
231338,
},
["Daga del Imperio Negro"] = {
201780,
},
["Champiñón de tallo corto"] = {
201798,
},
["Champiñón de sombrero gigante"] = {
201799,
},
["Hongo pétreo"] = {
201800,
},
["Hongo tallo de gusano"] = {
201801,
},
["Hongo flotante"] = {
201803,
},
["Uña del pie de Skrog"] = {
201804,
},
["Baba aromática de múrloc"] = {
201805,
},
["Caracola perlada"] = {
201806,
},
["Broche de pez reina oxidado"] = {
201807,
},
["Espina podrida"] = {
201808,
},
["El maullido del gato"] = {
201809,
},
["Pesadilla reptanoche"] = {
201810,
},
["Cardohoja ahogado"] = {
201811,
},
["Caracol de mar fétido"] = {
201812,
},
["Cebo de salmón"] = {
201813,
},
["Huevo de múrloc hinchado"] = {
201814,
},
["Gusano de escarcha"] = {
201815,
},
["Anzuelo de cuerno de alce"] = {
201816,
},
["Sardinilla escamas de plata"] = {
201817,
},
["Anillo vrykul antiguo"] = {
201818,
},
["Escama de draco empapada"] = {
201819,
},
["Cebo encantado"] = {
201820,
},
["Golpea a un múrloc dormido"] = {
201821,
},
["Detritus demoníaco"] = {
201822,
},
["Cebo de pez hacha"] = {
201823,
},
["Tiburón aturdido y enojado"] = {
201824,
},
["Grasa de ballena podrida"] = {
201825,
},
["Alma oscurecida"] = {
222207,
},
["Llamado de las profundidades"] = {
290183,
},
["Tensión en la superficie"] = {
1303626,
},
["Montículo de carne fresca"] = {
201958,
},
["Prototipo de armatesta de Cierrasílex"] = {
201963,
},
["Reactivación"] = {
201976,
},
["Habilidad de pesca"] = {
456078,
1258847,
1258989,
1290196,
},
["Los Filos del Terror"] = {
232684,
},
["Desgarre vil"] = {
202610,
},
["Pesca con mosca voraz"] = {
202131,
},
["Metamorfosis aterradora"] = {
202135,
},
["Intrépido"] = {
222040,
},
["Fervor de batalla"] = {
1243871,
},
["Bengala estelar"] = {
212463,
},
["Poderosa Patada del Buey"] = {
361618,
397248,
397249,
397250,
},
["Comer palomitas de maíz"] = {
202432,
},
["Recuperando a Sheilun, Bastón de la Niebla"] = {
202435,
},
["Mascarada"] = {
202477,
1298957,
},
["Baliza de telemancia"] = {
202489,
230914,
298713,
},
["Invocar a Nomi"] = {
202510,
},
["Mapa del tesoro"] = {
202554,
277457,
277460,
277506,
277513,
286788,
286792,
286793,
286794,
286795,
286796,
286797,
286798,
286830,
291150,
},
["Jaula del Carcelero"] = {
357363,
},
["Beso del vampiro"] = {
215206,
},
["Maldición de los Filos del Terror"] = {
214862,
},
["Prototipo de pistola de venda de bombeo - Refugio"] = {
202686,
},
["Fortaleza maldita"] = {
202745,
},
["Añublo de Alma en pena"] = {
202762,
},
["Miko Kakador"] = {
202811,
},
["Red cadáver de terciopelo"] = {
202838,
},
["Aliento de Stellagosa"] = {
202840,
},
["Impulso del draco abisal"] = {
202847,
},
["Prototipo de Pistobotas"] = {
202851,
},
["Invocar tiestocólera"] = {
202868,
},
["Oleada ley"] = {
202874,
},
["Baluarte del Rompetormentas"] = {
202889,
},
["Bendición de Uriah"] = {
202898,
},
["Guía de Navarrogg"] = {
202904,
},
["Purificación Crin de Río"] = {
202909,
},
["Suelo infestado"] = {
221803,
},
["Destruir fragmentos"] = {
203051,
},
["Invocar Lenguavermis coleccionista"] = {
203101,
},
["Lanzar vial"] = {
203104,
},
["Furia del águila"] = {
214848,
},
["Drog pesado"] = {
203441,
},
["Leche de mamut"] = {
203443,
},
["Crear disfraz"] = {
203449,
},
["Drog azul"] = {
203451,
},
["Invocar colega de tragos"] = {
203472,
},
["Llave recogida"] = {
203475,
},
["Drog bajo en calorías"] = {
203491,
},
["Jarra de drog"] = {
203501,
},
["Furia de Neltharion"] = {
214872,
},
["Brillo helado negro"] = {
203533,
},
["Corazón del enjambre"] = {
364152,
},
["Energía caótica"] = {
214829,
},
["Joya de Sello de elementium de noble"] = {
203657,
},
["Hombre cohete"] = {
203711,
},
["Disipar ilusiones"] = {
230392,
},
["Grímpola honorable"] = {
203808,
},
["Un conejo en el sombrero"] = {
239560,
},
["Anillo de diamante negro eterno"] = {
203820,
},
["Grímpola prestigioso"] = {
203843,
},
["Grímpola de élite"] = {
203844,
},
["Grímpola estimada"] = {
203845,
},
["Prototipo F"] = {
383668,
},
["Conductor de perjuicio de Garfa Corva"] = {
203919,
},
["Martillo bendito"] = {
362914,
397661,
397663,
397665,
},
["Winston bebé"] = {
204148,
},
["Lobo de guerra prestigioso"] = {
204166,
},
["Invocar trampa rúnica"] = {
204192,
},
["Armonía elemental"] = {
374553,
},
["Seguidor: Mog'dorg el Marchito"] = {
204547,
},
["Seguidor: El gran Akazamzarak"] = {
204570,
},
["Fragmentos chisporroteantes"] = {
217611,
},
["Ulthalesh"] = {
204819,
},
["Combinar páginas"] = {
204888,
},
["Combinar capítulos"] = {
204890,
},
["Vientos de perdición"] = {
214284,
335902,
},
["Torrente del vacío"] = {
214860,
},
["Eliminar control"] = {
205072,
},
["Pasiva de arma de DW equipada"] = {
205075,
},
["Pasiva de arma de 2 manos equipada"] = {
205076,
},
["Pasiva de arma de 1 mano equipada"] = {
205077,
},
["Mano pesada de Archavon"] = {
205144,
},
["Matriz grabada de vínculo mecanizado"] = {
205154,
209646,
},
["Vigía"] = {
382416,
},
["Recolectando"] = {
262151,
301161,
1315312,
1315317,
1315318,
1315319,
},
["Despertar de las cenizas"] = {
209122,
214083,
},
["Golpe del Señor del viento"] = {
214854,
},
["Escama del Guardián de la Tierra"] = {
208571,
},
["Invocar guardián: Luron"] = {
205381,
},
["Guadaña de Elune"] = {
205387,
},
["Don de Sheilun"] = {
214483,
},
["Espadas de guerra del valor"] = {
205443,
},
["Volver a aprender misiones de desuello"] = {
205500,
280520,
},
["Volver a aprender misiones de herboristería"] = {
205501,
280517,
},
["Volver a aprender misiones de alquimia"] = {
205502,
},
["Volver a aprender misiones de herrería"] = {
205503,
},
["Volver a aprender misiones de encantamiento"] = {
205504,
},
["Volver a aprender misiones de ingeniería"] = {
205505,
},
["Volver a aprender misiones de inscripción"] = {
205507,
},
["Volver a aprender misiones de joyería"] = {
205508,
},
["Volver a aprender misiones de peletería"] = {
205509,
},
["Volver a aprender misiones de sastrería"] = {
205510,
},
["Vendaje de campo"] = {
205522,
},
["Furia de Odyn"] = {
214871,
},
["Garfa Corva"] = {
208602,
},
["Ataduras de tormenta de nieve de Toravon"] = {
205658,
},
["Pirogénica de Alythess"] = {
205678,
},
["Relicario de almas"] = {
205702,
},
["Ritual recurrente"] = {
205721,
},
["\"Sir Pugsington\""] = {
205751,
},
["Cordón de poder de Lethtendris"] = {
205753,
},
["Capucha de desdén eterno"] = {
205797,
},
["Barra de energía ultra densa"] = {
205798,
},
["Quijotes de hueso de Traquesangre"] = {
205816,
},
["Bien beneficiado"] = {
205929,
},
["El llamado de la selva"] = {
206332,
336742,
},
["Cadena de Thrayn"] = {
206338,
},
["Mano de fe de Tyr"] = {
206380,
},
["Viaje de Zann'esu"] = {
206397,
},
["La Belicista"] = {
206429,
},
["Ampolla de gas anestésico"] = {
206494,
},
["Corte de esencia"] = {
278501,
},
["Despojar a G'Hanir corrupto"] = {
206859,
},
["Zuecos de nieve ligeros como una pluma de Ullr"] = {
206889,
},
["Petrichor Lagniappe"] = {
206902,
},
["TEST - Color Grading Aura"] = {
206926,
},
["Al'maiesh, la cuerda de la esperanza"] = {
211435,
},
["El consejo del titán oscuro"] = {
207271,
},
["La batalla final de Belo'vir"] = {
207277,
},
["Rugido de los Siete leones"] = {
207280,
},
["Alteración temporal"] = {
225138,
},
["Piedra de hechizo de Kel'danath"] = {
207862,
},
["Tallador de alma"] = {
214740,
},
["Ópera prima de Xavaric"] = {
207428,
},
["Zancada de Aggramar"] = {
207438,
1221407,
},
["Protección ancestral"] = {
429271,
},
["Sello de Chatoyant"] = {
207523,
},
["Diadema de fuego de dragón Darckli"] = {
207547,
},
["Trance de An'juna"] = {
207555,
},
["Guardia de Uther"] = {
207558,
},
["G'Hanir, el Árbol Madre"] = {
207560,
},
["Aumenta el conocimiento de artefactos"] = {
207586,
236302,
},
["Ilterendi, la joya de la corona de Lunargenta"] = {
207587,
},
["Inmortalidad del rico del páramo"] = {
207599,
},
["Fuerza de Ferren Marcus"] = {
207614,
},
["Don de la Val'kyr dorada"] = {
207628,
},
["Susurro de los Nathrezim"] = {
207633,
},
["Último aliento de Anund"] = {
215209,
},
["Cinidaria, el parásito"] = {
207692,
},
["Corcho de lata de gusanos"] = {
207695,
231291,
},
["Corcho de cabeza de gato de juguete"] = {
207696,
231319,
},
["Corcho de pato"] = {
207698,
231341,
},
["Corcho de múrloc"] = {
207699,
231349,
},
["Corcho muy grande"] = {
207700,
},
["Locura de Mangaza"] = {
207701,
},
["Sangrita"] = {
207757,
209984,
1218128,
},
["Aumentar nivel de objeto"] = {
208142,
211996,
211997,
240855,
240857,
240858,
},
["El toque doloroso de los gemelos"] = {
207721,
},
["Llave de Kalyndras"] = {
207745,
},
["Corazón de piedra de Ayala"] = {
207767,
},
["La furia de Fujieda"] = {
207775,
},
["Cólera Ceann-Ar"] = {
207779,
},
["Ritual de los vientos"] = {
207781,
},
["Frasco de la noche solemne"] = {
215224,
},
["Guanteletes de Escama tormentosa de Kakushan"] = {
207841,
},
["Intensidad ardiente"] = {
215813,
},
["Piedra de lágrima de Elune"] = {
207932,
},
["Edraith, vínculos de Aglaya"] = {
207943,
},
["Controlando"] = {
251385,
263791,
272689,
},
["Golpe oscuro de Sacrolátigo"] = {
207952,
337111,
},
["Esquirla del Exodar"] = {
207970,
},
["Ojo del Vacío Abisal"] = {
207994,
},
["Andar del sátiro de las sombras"] = {
208436,
},
["Eclipse de Katsuo"] = {
208045,
},
["Secreto de Sephuz"] = {
208051,
},
["Brazaletes de asalto de Rhonin"] = {
208080,
},
["Estratagema atemporal"] = {
208091,
},
["Imagen de Kalec"] = {
208097,
},
["Toque ardiente de Koralon"] = {
208099,
},
["Agarre de Lady Vashj"] = {
208146,
},
["Draugr, Faja del Rey Eterno"] = {
208161,
},
["Peso de la tierra"] = {
208177,
},
["El atrapasueños esmeralda"] = {
208190,
},
["Esencia de infusión"] = {
208191,
},
["Energía vil manipulada"] = {
208199,
},
["Muda de Nazjatar intacta"] = {
208207,
},
["Protectores de Ailuro"] = {
208209,
},
["Previsión de Norgannon"] = {
236373,
1221409,
},
["Paso firme de Skysec"] = {
208219,
},
["Sabiduría de Aman'Thul"] = {
208220,
},
["Determinación doble"] = {
208228,
},
["Esencia de G'Hanir"] = {
214845,
},
["Promesa de Elune, la diosa luna"] = {
208283,
},
["Las Hojas de Guerra Aldrachi"] = {
225107,
},
["El Encierro del Formaferal"] = {
208319,
},
["Claustro eterno de Elize"] = {
208342,
},
["Voluntad de Valeera"] = {
208402,
},
["Furia desatada de Liadrin"] = {
208408,
},
["Invocar barco"] = {
258829,
},
["Empujar objeto - Pellejo de Dresaron"] = {
208677,
},
["Envolturas de lufa"] = {
208681,
},
["Medallón de Gladiador"] = {
277179,
336126,
},
["El engaño del Señor del Terror"] = {
208692,
},
["Acritud de Al'Akir"] = {
208699,
},
["Servicio de Sanguino"] = {
208706,
},
["Lección de Razuvious"] = {
208713,
},
["Ecos del Gran Cataclismo"] = {
208722,
},
["Núcleo cargado de Emalon"] = {
208741,
},
["Redención de Nobundo"] = {
208763,
},
["Balanzas elementales"] = {
208776,
},
["Nueva voluntad de Koltira"] = {
208782,
},
["Uvanimor, el horrible"] = {
208786,
},
["Máscara de fiesta encantada"] = {
208824,
},
["Demencia de Streten"] = {
208821,
},
["Estabilizadores biónicos de Mo'arg"] = {
208826,
},
["Ira de los semigigantes"] = {
208827,
},
["Brebaje imperial de Gai Plin"] = {
208837,
},
["Leer"] = {
278436,
},
["Cenedril, Reflector del odio"] = {
208842,
},
["Maldad de los Sin'dorei"] = {
208868,
},
["Observación fundamental"] = {
208878,
},
["Regalo de Veri'thas"] = {
208881,
},
["Limpiar petrificación"] = {
208883,
},
["Máscara de vudú del Cazador de las Sombras"] = {
208884,
},
["Crear Polvo de traición"] = {
208889,
},
["Negación de los semigigantes"] = {
208892,
},
["Escarpines pisaalba"] = {
208895,
},
["Esposas de flebotomía de Mannoroth"] = {
208908,
},
["Visión del centinela"] = {
208912,
},
["Raíces de Shaladrassil"] = {
233665,
},
["Sacrificio de Loramus Thalimedes"] = {
209002,
},
["Insignia de Ravenholdt"] = {
209041,
},
["Consumo de Thal'kiel"] = {
209046,
},
["Tiempo rápido"] = {
361428,
},
["Ojo de Tyr"] = {
209202,
214856,
},
["Cervecería antigua de los Caminantes de Piedra de fuego"] = {
224489,
},
["Grilletes de Bryndaor"] = {
209228,
},
["Cubierta de cuerno de beber"] = {
209256,
},
["Falda mística del Maestro de Runas"] = {
209280,
},
["Cinturón de infinidad"] = {
209311,
281263,
},
["Comprar el Crédito de libro"] = {
209321,
},
["Delirios de grandeza"] = {
209354,
},
["Intuición de Oneth"] = {
209405,
},
["Remedio de Crin de Río"] = {
209418,
},
["Esposas caladas de Verdetez"] = {
209420,
},
["Ataduras de marquesina del Rey del Sol"] = {
209450,
},
["Pico del terror"] = {
209496,
},
["Pico de hierro resplandeciente"] = {
209497,
},
["Pico consagrado"] = {
209498,
},
["Pico de llamas"] = {
209499,
},
["\"El Vílico\""] = {
209501,
},
["Shockinator"] = {
209502,
},
["Fibrilla de alma"] = {
209507,
},
["Fibrilla inmaculada"] = {
209509,
},
["Marca de agua"] = {
209510,
},
["Marca de Strasza"] = {
209511,
},
["Estribos de acero demoníaco"] = {
209563,
},
["Estribos de acero demoniaco"] = {
209564,
},
["Belicista"] = {
214870,
},
["Aro de ópalo de la reina"] = {
209603,
209606,
209609,
},
["Colgante de ópalo de la reina"] = {
209604,
209607,
209610,
},
["Anillo de rubí sombrío"] = {
209605,
209608,
209611,
},
["Boya de piedra ley"] = {
209645,
},
["Vorágine cortante"] = {
214980,
},
["Sharas'dal, el Cetro de las Mareas"] = {
209684,
},
["Colmillos del Devorador"] = {
209816,
},
["Llave de la puerta de la celda"] = {
210097,
},
["Veraguardia"] = {
210132,
},
["Desvanecer glifo"] = {
210212,
},
["Mezclando pigmento"] = {
210267,
},
["Pólvora de ramabloqueo"] = {
210276,
},
["Glifo del camaleón salvaje"] = {
225532,
},
["El camaleón salvaje"] = {
210334,
},
["Brote otoñal"] = {
210343,
},
["Sígueme, pequeña criaturita"] = {
210390,
},
["Jarabe onírico de Ysera"] = {
210427,
},
["Tratado temporal de paladín sagrado pasivo"] = {
210510,
},
["Energizar guardián"] = {
210523,
},
["Clamamareas pretorianas"] = {
210604,
},
["Concentrador de Jonat, el Ancestro"] = {
210606,
},
["Canciones de batalla"] = {
210608,
210653,
},
["Canciones de paz"] = {
210626,
210654,
},
["Canciones de la Legión"] = {
210628,
210656,
},
["Voluntad inquebrantable de Muze"] = {
210632,
},
["Lechuza gavilana del norte"] = {
210665,
},
["Ekowraith, creador de mundos"] = {
210667,
},
["Búho celador volantón"] = {
210669,
},
["Ojo extinto"] = {
210671,
},
["Ojo lleno de odio"] = {
210672,
},
["Ojo de inquisición"] = {
210673,
},
["Críañuela de sueño"] = {
210674,
},
["Vástago de la Pesadilla"] = {
210675,
},
["Gelatina de Tubería de cloaca"] = {
210677,
},
["Cerdito lomoalto"] = {
210678,
},
["Lechón marrón"] = {
210679,
},
["Lechón negro"] = {
210680,
},
["Cerdito taumatúrgico"] = {
210681,
},
["Roboalarma"] = {
210682,
},
["Imitación de Joyatrón"] = {
210683,
},
["Cría roja"] = {
210690,
},
["Cría de Línea ley"] = {
210691,
},
["Bebé Vetecuerno"] = {
210694,
},
["Val'kyr nacida del Sol"] = {
210695,
},
["Activador"] = {
210696,
},
["Pequevermis tunkins"] = {
210697,
},
["Cría celestial"] = {
210698,
},
["Cría de murciélago vil"] = {
210699,
},
["Cachorro de corgi"] = {
210701,
},
["Frenesí de Ashamane"] = {
214843,
},
["Marca de Aluneth"] = {
214849,
},
["T'uure"] = {
210733,
},
["Vaina de pesadilla"] = {
210766,
},
["Profanación de Razelikh"] = {
210840,
337544,
},
["Mantón de Acherus"] = {
210852,
},
["Guardián serpiente de Vol'jin"] = {
210858,
},
["Espaldares de maestro de las runas"] = {
210867,
},
["Kirel Narak"] = {
210970,
},
["Bufas de piedra obsidiana"] = {
210992,
},
["Máscara de Reflejo exacto"] = {
211006,
},
["50 de maná ancestral"] = {
211161,
222929,
},
["Vaso de arcavino"] = {
211171,
},
["Restitución de Arzobispo Benedictus"] = {
211317,
},
["Soledad"] = {
221837,
},
["Mirada justiciera"] = {
211557,
},
["Petardos bajo encantamiento"] = {
211613,
},
["Recuperando el Cráneo de los Man'ari"] = {
211766,
},
["Hojas de caos"] = {
214796,
},
["Mezclando tinta"] = {
211808,
},
["Glifo del Salvador llameante"] = {
225560,
},
["Salvador llamenate"] = {
211830,
},
["Mano de plata"] = {
211838,
},
["Glifo del Ojo del Inquisidor"] = {
225554,
},
["Ojo del Inquisidor"] = {
211900,
},
["Aluneth"] = {
211954,
},
["Kit del cervecero"] = {
211972,
},
["Lanzar pastel"] = {
370616,
},
["Titánica"] = {
212009,
},
["Simultáneo"] = {
212123,
},
["La marcha de la Legión"] = {
212132,
},
["Odr, chal Ymirjar"] = {
212172,
337163,
},
["Sello de Necrofantasia"] = {
212216,
},
["Incubando"] = {
318542,
},
["Qa'pla, Orden de guerra Eredun"] = {
212278,
336830,
},
["La garra del superpredador"] = {
212329,
},
["Glifo del tridente"] = {
225543,
},
["Tridente"] = {
212343,
},
["Glifo del gancho"] = {
225541,
},
["Brebaje de Hiro"] = {
212400,
},
["Glifo de Aracnofobia"] = {
225535,
},
["Aracnofobia"] = {
212408,
},
["Glifo del némesis de Nesingwary"] = {
225536,
},
["Némesis de Nesingwary"] = {
212411,
},
["Glifo de la llama de antigravedad goblin"] = {
225539,
},
["Bengala antigravedad goblin"] = {
212452,
},
["Crear runa vil empírea"] = {
212510,
},
["Hielo agrietado"] = {
212525,
},
["Hielo seco"] = {
212527,
},
["Botines astutos de Thraxi"] = {
212539,
},
["Botines atrapadores de Nesingwary"] = {
212574,
},
["Raptor espectral"] = {
212633,
},
["Piedritas"] = {
212634,
},
["Glifo de Piedritas"] = {
225552,
},
["Glifo de Chisporroteo"] = {
225551,
},
["Reina"] = {
212643,
},
["Luminosidad de Dalaran"] = {
212660,
292849,
},
["Zoom"] = {
212749,
},
["Mata al mensajero"] = {
212750,
},
["Ofrecer vino"] = {
212781,
},
["Granada clon"] = {
212849,
},
["Piedra de batalla de alimaña inmaculada"] = {
212856,
},
["Piedra de batalla elemental inmaculada"] = {
212857,
},
["Piedra de batalla mágica inmaculada"] = {
212858,
},
["Piedra de batalla del dragonante inmaculada"] = {
212859,
},
["Piedra de batalla del vuelo inmaculada"] = {
212860,
},
["Piedra de batalla mecánica inmaculada"] = {
212861,
},
["Piedra de batalla de bestia inmaculada"] = {
212862,
},
["Piedra de batalla acuática inmaculada"] = {
212863,
},
["Piedra de batalla de no muerto inmaculada"] = {
212864,
},
["Piedra de batalla del humanoide inmaculada"] = {
212866,
},
["Amputadores feroces rojos"] = {
212875,
},
["Centelleo esparcido"] = {
212908,
},
["Fuerza de Sal'salabim"] = {
212935,
},
["Marca de asesinato"] = {
212952,
},
["Lamento de Lanathel"] = {
212974,
},
["Recuperar los Colmillos de Ashamane"] = {
212994,
},
["Atadura de Varo'then"] = {
213014,
},
["Cajón de ropa: Ciudadanos de Dalaran"] = {
213031,
213035,
},
["Cajón de ropa: Núcleo de Magma"] = {
213032,
213037,
},
["Cajón de ropa: Casa de la ópera de Karazhan"] = {
213033,
213036,
},
["Toque prohibido del Maestro oculto"] = {
213112,
},
["Viuda Colmillo de sangre"] = {
213115,
},
["Infernal llamarada vil"] = {
213134,
},
["Mar maldito, cuerda del acechador de la niebla"] = {
213154,
},
["Observasangre depredador"] = {
213158,
},
["Cazador plumanívea"] = {
213163,
},
["Picotemible brillante"] = {
213164,
},
["Garfafilada veridiana"] = {
213165,
},
["Devorador vinculacero"] = {
213209,
},
["Recluta de Sociedad Empírea"] = {
213226,
},
["Piedra de la falla inestable"] = {
213258,
},
["Cama para mascotas"] = {
213337,
},
["Gran Vetecuerno del norte"] = {
213339,
},
["Infernal bengala del Núcleo"] = {
213349,
},
["Infernal trocescarcha"] = {
213350,
},
["Justicia absoluta de Akainu"] = {
213359,
},
["Intoxicación"] = {
213416,
217846,
},
["Tirar glándula de telaraña"] = {
213481,
},
["Crear ganzúas"] = {
213485,
},
["Piedra de batalla inmaculada"] = {
213521,
},
["Apagón"] = {
219694,
},
["Brebaje avezado"] = {
213664,
224551,
},
["Golpe cauto"] = {
213712,
},
["Crear gigante azul"] = {
213792,
},
["Crear gigante verde azulado"] = {
213799,
},
["Crear gigante verde"] = {
213800,
},
["Crear gigante gris"] = {
213802,
},
["Invocar gigante azul"] = {
213810,
},
["Invocar gigante verde"] = {
213812,
},
["Invocar gigante verde azulado"] = {
213813,
},
["Invocar gigante gris"] = {
213814,
},
["Arnés de can del núcleo vil"] = {
213916,
},
["Ofrenda de sangre"] = {
213918,
},
["Desbloquear portal"] = {
214008,
214009,
214010,
214011,
214012,
214013,
},
["Comando demoníaco"] = {
214038,
},
["Bomba no-más-peste"] = {
214066,
},
["Mensaje codificado"] = {
214079,
218892,
},
["El pacto de sangre del falsario"] = {
214131,
},
["Antitoxina abismal"] = {
214140,
},
["Incendio"] = {
220280,
},
["Bomba del vórtice"] = {
224158,
},
["Maldición final de Kazaak"] = {
214225,
},
["Tempestades tormentosas"] = {
214260,
},
["Conjurando"] = {
221628,
},
["Invocación del Sello de los Grandes de Wilfred"] = {
214345,
337020,
},
["Esencia de la Pesadilla"] = {
214349,
},
["Cuerpo cristalino"] = {
214366,
},
["Inspeccionando cajón"] = {
1253043,
},
["Fuerza de Magtheridon"] = {
214403,
},
["Llamas asfixiantes"] = {
214449,
},
["Cristal ley radiante"] = {
214482,
},
["Cuerda de Maiev, Sacerdotisa de la Luna"] = {
214484,
},
["Grilletes de entrenamiento de la familia Zodyck"] = {
214569,
},
["Skjoldr, Santuario de Ivagont"] = {
214576,
},
["Xalan, la presa del temido"] = {
214620,
},
["Entereza del señor de la guerra"] = {
214622,
},
["Inspiración de Dejahna"] = {
214633,
281456,
},
["Descarga de Ébano"] = {
214851,
},
["Venda bendecida"] = {
214689,
},
["Abrazo de Phyrix"] = {
234689,
},
["Frío del ébano"] = {
214775,
},
["Alimentador de salmuera de las profundidades"] = {
214791,
},
["Brillaponi XL"] = {
214814,
},
["Barril llameante"] = {
214852,
},
["Descripción de muñeco y pasivo general"] = {
214859,
214863,
214866,
214867,
},
["Rito de desvinculación"] = {
214953,
},
["Recubierto en hielo"] = {
214962,
},
["Burbuja gaseosa"] = {
214971,
},
["Restos mágicos"] = {
215043,
},
["Los muros cayeron"] = {
215057,
},
["Orden de Tak'theritrix"] = {
215068,
},
["Conductor del destino"] = {
215090,
},
["Vértebra de Naj'entus"] = {
215096,
},
["Las Matarreyes"] = {
215112,
},
["Pringue coagulado"] = {
215120,
},
["Regurgitación fétida"] = {
215127,
},
["Cascada de ojos de Raddon"] = {
215149,
},
["Hipogrifo olvidado"] = {
215159,
},
["Vigor del Dios del trueno"] = {
215176,
},
["Gema extraña"] = {
215193,
},
["Red en fase"] = {
215196,
},
["Reuniendo agua Arcana"] = {
215207,
},
["Sudario de los Naglfar"] = {
215247,
},
["Seducción de la Madre Shahraz"] = {
236523,
},
["Ecos frágiles"] = {
215266,
},
["Tormenta iracunda"] = {
215293,
215296,
},
["Aplicando"] = {
298668,
},
["Cajón inadvertido"] = {
215329,
},
["Cavar"] = {
370349,
},
["Barriga llena"] = {
377087,
},
["Sombra en colapso"] = {
215467,
},
["Conjunto: armadura de placas de Gladiador brutal"] = {
215490,
},
["Armamentos del desafiante de Draenor"] = {
215536,
},
["Alatumba obra maestra"] = {
215545,
},
["Rata semental"] = {
215558,
},
["Búho pigmeo"] = {
215560,
},
["Crear amplificador Arcano"] = {
215740,
},
["Engendro de Serpentrix"] = {
215745,
},
["Succionando"] = {
363374,
1244510,
1245248,
},
["Organizador de partículas"] = {
215751,
},
["Petey"] = {
215757,
},
["Flamascama"] = {
215767,
},
["Olas crecientes"] = {
242458,
},
["Matrona de los diablillos - Armar diablillo aleatorio"] = {
215892,
},
["Energía volátil"] = {
230236,
},
["Piedra de salud de Almaíra"] = {
215909,
},
["Varita de Khadgar v2"] = {
215910,
},
["Botas de eficiencia"] = {
215915,
},
["Traje de pirata de emergencia"] = {
215916,
},
["Libro de insultos levemente mordido"] = {
215935,
},
["Extracción de alma"] = {
215936,
},
["El camino de Valarjar"] = {
215956,
},
["Curiosidad de Xavier"] = {
215957,
},
["Aura de objeto"] = {
216042,
},
["Conjunto: Cadena de la Cruzada Escarlata"] = {
216045,
},
["Conjunto: Escama de la Cruzada Escarlata"] = {
216046,
},
["Perseverancia del Mártir de Ébano"] = {
216059,
},
["Ardilla de bomba mecánica"] = {
216085,
},
["Enfoque ritual"] = {
346447,
},
["La Mano de plata"] = {
216318,
},
["Estofado de patata"] = {
216333,
},
["Costillar"] = {
216347,
},
["\"Tercer viento\""] = {
216431,
},
["Poción de agua salada"] = {
216468,
},
["La apuesta de la Llama Negra"] = {
216506,
},
["Gafas birratizadoras XL"] = {
216526,
},
["Conjunto: conjunto de placas de Gladiador belicista."] = {
216541,
216542,
},
["Conjunto: conjunto de placas de tinieblas de Gladiador belicista."] = {
216543,
216544,
},
["Conjunto: conjunto escamado de Gladiador belicista."] = {
216545,
216546,
},
["Conjunto: Armadura de cota guarnecida de gladiador belicista"] = {
216547,
216548,
},
["Conjunto: Armadura de anillas de gladiador belicista"] = {
216549,
216550,
},
["Conjunto: Armadura de pellejo de dragón de gladiador belicista"] = {
216551,
216552,
},
["Conjunto: Armadura de piel de hierro de gladiador belicista"] = {
216553,
216554,
},
["Conjunto: Armadura de cuero de gladiador belicista"] = {
216555,
216556,
},
["Conjunto: Armadura de seda de gladiador belicista"] = {
216557,
216558,
},
["Conjunto: Armadura de satén de gladiador belicista"] = {
216559,
216560,
},
["Conjunto: Armadura de tejido vil de gladiador belicista"] = {
216561,
216562,
},
["Conjunto: Armadura de anillas de combatiente primigenio"] = {
216565,
216566,
},
["Conjunto: Armadura de pellejo de dragón de combatiente primigenio"] = {
216567,
216568,
},
["Conjunto: conjunto de placas de tinieblas de Combatiente primigenio."] = {
216569,
216570,
},
["Conjunto: Armadura de tejido vil de combatiente primigenio"] = {
216571,
216572,
},
["Conjunto: Armadura de piel de hierro de combatiente primigenio"] = {
216573,
216574,
},
["Conjunto: Armadura de cuero de combatiente primigenio"] = {
216575,
216576,
},
["Conjunto: conjunto de placas de Combatiente primigenio"] = {
216577,
216578,
},
["Conjunto: Armadura de cota guarnecida de combatiente primigenio"] = {
216579,
216580,
},
["Conjunto: Armadura de satén de combatiente primigenio"] = {
216581,
216582,
},
["Conjunto: conjunto escamado de Combatiente primigenio"] = {
216583,
216584,
},
["Conjunto: Armadura de seda de combatiente primigenio"] = {
216585,
216586,
},
["Conjunto: Armadura de anillas de gladiador primigenio"] = {
216587,
216588,
},
["Conjunto: Armadura de pellejo de dragón de gladiador primigenio"] = {
216589,
216590,
},
["Conjunto: conjunto de placas de tinieblas de Gladiador primigenio"] = {
216591,
216592,
},
["Conjunto: Armadura de tejido vil de gladiador primigenio"] = {
216593,
216594,
},
["Conjunto: Armadura de piel de hierro de gladiador primigenio"] = {
216595,
216596,
},
["Conjunto: Armadura de cuero de gladiador primigenio"] = {
216597,
216598,
},
["Conjunto: conjunto de placas de Gladiador primigenio."] = {
216599,
216600,
},
["Conjunto: Armadura de cota guarnecida de gladiador primigenio"] = {
216601,
216602,
},
["Conjunto: Armadura de satén de gladiador primigenio"] = {
216603,
216604,
},
["Conjunto: conjunto escamado de Gladiador primigenio"] = {
216605,
216606,
},
["Conjunto: Armadura de seda de gladiador primigenio"] = {
216607,
216608,
},
["Conjunto: Armadura de anillas de combatiente belicista"] = {
216610,
216611,
},
["Conjunto: Armadura de pellejo de dragón de combatiente belicista"] = {
216612,
216613,
},
["Conjunto: conjunto de placas de tinieblas de Combatiente belicista."] = {
216614,
216615,
},
["Conjunto: Armadura de tejido vil de combatiente belicista"] = {
216616,
216617,
},
["Conjunto: Armadura de piel de hierro de combatiente belicista"] = {
216618,
216619,
},
["Conjunto: Armadura de cuero de combatiente belicista"] = {
216620,
216621,
},
["Conjunto: conjunto de placas de Combatiente belicista"] = {
216622,
216623,
},
["Conjunto: Armadura de cota guarnecida de combatiente belicista"] = {
216624,
216625,
},
["Conjunto: Armadura de satén de combatiente belicista"] = {
216626,
216627,
},
["Conjunto: conjunto escamado de Combatiente belicista"] = {
216628,
216629,
},
["Conjunto: Armadura de seda de combatiente belicista"] = {
216630,
216631,
},
["Conjunto: Armadura de anillas de combatiente salvaje"] = {
216632,
216633,
},
["Conjunto: Armadura de pellejo de dragón de combatiente salvaje"] = {
216634,
216635,
},
["Conjunto: conjunto de placas de tinieblas de Combatiente salvaje."] = {
216636,
216637,
},
["Conjunto: Armadura de tejido vil de combatiente salvaje"] = {
216638,
216639,
},
["Conjunto: Armadura de piel de hierro de combatiente salvaje"] = {
216640,
216641,
},
["Conjunto: Armadura de cuero de combatiente salvaje"] = {
216642,
216643,
},
["Conjunto: conjunto de placas de Combatiente salvaje"] = {
216644,
216645,
},
["Conjunto: Armadura de cota guarnecida de combatiente salvaje"] = {
216646,
216647,
},
["Conjunto: Armadura de satén de combatiente salvaje"] = {
216648,
216649,
},
["Conjunto: conjunto escamado de Combatiente salvaje"] = {
216650,
216651,
},
["Conjunto: Armadura de seda de combatiente salvaje"] = {
216652,
216653,
},
["Conjunto: Armadura de anillas de gladiador salvaje"] = {
216654,
216655,
},
["Conjunto: Armadura de pellejo de dragón de gladiador salvaje"] = {
216656,
216657,
},
["Conjunto: conjunto de placas de tinieblas de Gladiador salvaje"] = {
216658,
216659,
},
["Conjunto: Armadura de tejido vil de gladiador salvaje"] = {
216660,
216661,
},
["Conjunto: Armadura de piel de hierro de gladiador salvaje"] = {
216662,
216663,
},
["Conjunto: Armadura de cuero de gladiador salvaje"] = {
216664,
216665,
},
["Conjunto: conjunto de placas de Gladiador salvaje."] = {
216666,
216667,
},
["Conjunto: Armadura de cota guarnecida de gladiador salvaje"] = {
216668,
216669,
},
["Conjunto: Armadura de satén de gladiador salvaje"] = {
216670,
216671,
},
["Conjunto: conjunto escamado de Gladiador salvaje"] = {
216672,
216673,
},
["Conjunto: Armadura de seda de gladiador salvaje"] = {
216674,
216675,
},
["Arsenal: Armas de combatiente primigenio"] = {
216729,
216730,
},
["Arsenal: Armas de combatiente belicista"] = {
216731,
216732,
},
["Arsenal: Armas de combatiente salvaje"] = {
216733,
216734,
},
["Arsenal: Armas de gladiador primigenio"] = {
216735,
216736,
},
["Arsenal: Armas de gladiador salvaje"] = {
216738,
216739,
},
["Arsenal: Armas de gladiador belicista"] = {
216740,
216741,
},
["Poción de desafío"] = {
216802,
},
["Poción de invisibilidad trivial"] = {
216805,
},
["Poción de sentidos acentuados"] = {
216810,
},
["Canasta de manzanas"] = {
216827,
},
["Sedante temporal"] = {
216867,
},
["Frasco de maná de Kel'danath"] = {
216918,
},
["Internal Only - Create Warlock Troops"] = {
216989,
},
["Tomo de ilusiones: Azeroth"] = {
217151,
},
["Deslizamiento lunar"] = {
217153,
281521,
},
["Desenredar"] = {
217165,
},
["Tomo de ilusiones: Terrallende"] = {
217171,
},
["Tomo de ilusiones: Rasganorte"] = {
217172,
},
["Tomo de ilusiones: Cataclismo"] = {
217173,
},
["Tomo de ilusiones: Señores Elementales"] = {
217174,
},
["Tomo de ilusiones: Pandaria"] = {
217175,
},
["Tomo de ilusiones: Secretos del Shadopan"] = {
217177,
},
["Tomo de ilusiones: Draenor"] = {
217180,
217655,
},
["Cachorro de raya"] = {
217218,
},
["Ilusión: Fuego solar"] = {
217257,
},
["Ilusión: Escarcha de alma"] = {
217258,
},
["Ilusión: Amparo de hojas"] = {
217261,
},
["Ilusión: Coloso"] = {
217265,
},
["Ilusión: Marca de Sombraluna"] = {
217267,
},
["Ilusión: Marca de la Mano Destrozada"] = {
217269,
},
["Ilusión: Marca del Foso Sangrante"] = {
217270,
},
["Ilusión: Marca de Roca Negra"] = {
217271,
},
["Ilusión: Pesadilla"] = {
217435,
},
["Ilusión: Chronos"] = {
217440,
},
["Ilusión: Escarcha letal"] = {
217453,
},
["Licores del espíritu"] = {
217461,
},
["Mirada de Collidus el Vigía"] = {
217473,
},
["Cerveza clara de la tormenta"] = {
217481,
},
["Cerveza negra de Gordok"] = {
217489,
},
["Fragmento de la prisión del traidor"] = {
217496,
},
["Cerveza Sangrerroja de Mannoroth"] = {
217504,
},
["Pilares del Portal Oscuro"] = {
217519,
337065,
},
["Sombrero de novato místico"] = {
217597,
},
["Molienda de cristales"] = {
217613,
},
["Envoltura de invierno de Ovyd"] = {
217634,
},
["Tomo de ilusiones: Secretos de Shadopan"] = {
217651,
},
["Solicita el llamado del maestro"] = {
217668,
},
["Lanzar salchicha"] = {
217685,
},
["Refrigerio conjurado de Meryl"] = {
217687,
},
["Famoso sombrero de salchicha de Gravil trenza de oro"] = {
217708,
},
["Capa de llamas viles"] = {
217735,
},
["Matainsectos"] = {
269305,
},
["Ilusión: Runa de cuchilla de hielo"] = {
217776,
},
["Recuperando a Fu Zan"] = {
217814,
},
["Señuelo hipermagnético"] = {
217835,
},
["Sardina aurífaga"] = {
217836,
},
["Gota de pegamento muy pegajoso"] = {
217837,
},
["Generador de microvórtices"] = {
217838,
},
["Cristal del deseo"] = {
217839,
},
["Agente enlazante alquímico"] = {
217840,
},
["Varita de succión"] = {
217841,
},
["Estrella de mar encordada"] = {
217842,
},
["Aparatito agarrador"] = {
217844,
},
["Disfraz Grommash exquisito"] = {
217917,
},
["Portal portátil para mascotas"] = {
218078,
},
["Disfraz de Alma en pena"] = {
218131,
},
["Colapso solar"] = {
225134,
},
["Desbloquear marchito rabioso"] = {
218195,
},
["Drenar energía"] = {
293024,
},
["Fragmento de piedra ley reconfortante"] = {
218252,
},
["Sortija de susurros calmantes"] = {
218254,
},
["Desbloquear furibundo de maná"] = {
218259,
},
["Desbloquear adivino"] = {
218270,
},
["Desbloquear Llamaestrellas"] = {
218271,
},
["Golosina para mascotas de mal agüero"] = {
218279,
},
["Enganchar boya"] = {
218377,
},
["Contenido"] = {
406069,
},
["Golpes recursivos"] = {
225135,
},
["Espíritu del Águila"] = {
218513,
},
["Golpe de yunque"] = {
401306,
},
["¡Tengo una pinza!"] = {
218538,
},
["¡Tengo un caparazón!"] = {
218540,
},
["¡Tengo aceite!"] = {
218541,
},
["¡Tengo arena!"] = {
218542,
},
["Conjunto: armadura de placas de forjado vil"] = {
218766,
},
["Conjunto: armadura de malla vil"] = {
218767,
},
["Conjunto: armadura de cuero de sayo vil"] = {
218768,
},
["Conjunto: armadura de paño de infusión vil"] = {
218769,
},
["Forjadura vil"] = {
218772,
},
["Vigilia de Lanza Estelar"] = {
218844,
},
["Cebo arcano"] = {
218861,
},
["Barril giratorio"] = {
431883,
},
["Glifo del caparazón carmesí"] = {
225525,
},
["Caparazón carmesí"] = {
218983,
},
["Glifo del caparazón enfriado"] = {
225524,
},
["Caparazón enfriado"] = {
218991,
},
["Marca del Centinela"] = {
219064,
},
["Glifo del camino boscoso"] = {
225533,
},
["El camino boscoso"] = {
219094,
},
["12º aniversario de WoW"] = {
219159,
},
["Glifo del establo temible"] = {
225538,
},
["Establo temible"] = {
219184,
},
["Glifo del maleficio de alimaña"] = {
225550,
},
["Maleficio de alimaña"] = {
219214,
},
["Águila en picado"] = {
390241,
},
["Grimorio de las shivarra"] = {
219437,
225556,
},
["Grimorio del señor del vacío"] = {
219446,
225558,
},
["Grimorio del abisal"] = {
219460,
225553,
},
["Grimorio del guardia de cólera"] = {
219468,
225559,
},
["Relámpago crepitante de buey"] = {
219511,
},
["Glifo de relámpago crepitante de buey"] = {
232274,
},
["Relámpago crepitante de grulla"] = {
219514,
},
["Insignia Valarjar"] = {
219527,
1249738,
},
["Insignia Tejesueños"] = {
219528,
228614,
240033,
241223,
1249744,
},
["Insignia de la Corte de Farondis"] = {
219529,
228613,
240034,
241222,
1249745,
},
["Insignia de la tribu Altamontaña"] = {
219530,
228615,
241224,
1249742,
},
["Insignia de las celadoras"] = {
219531,
},
["Insignia del ocaso"] = {
219532,
},
["Glifo de la gracia de Yu'lon"] = {
225547,
},
["Gracia de Yu'lon"] = {
219558,
},
["Glifo de Abrasar"] = {
225546,
},
["Glifo de proporciones polimórficas"] = {
225545,
},
["Proporciones de Polimorfia"] = {
219632,
},
["Desaparición fantasmal"] = {
219670,
},
["Glifo de destello cegador"] = {
225549,
},
["Cráneo del demonio"] = {
219708,
},
["Almas tocadas por la vileza"] = {
219714,
},
["Glifo de almas tocadas por maná"] = {
225529,
},
["Almas tocadas por maná"] = {
219746,
},
["Hechizo de refugio Rama cristalizada"] = {
219773,
},
["Cetro de Sargeras"] = {
219839,
},
["Luz de A'dals"] = {
219840,
},
["Cristal de enfoque vil"] = {
219871,
},
["Planta la semilla del sueño"] = {
224471,
},
["Armonía arcana"] = {
332769,
},
["Festín de los Bajos Fondos"] = {
220021,
},
["Arnés de rata semental"] = {
220123,
},
["Alas fangosas"] = {
220158,
},
["Bananas doradas"] = {
220181,
},
["Invocar Engendro de luz"] = {
220193,
},
["Plan maestro"] = {
220195,
},
["Arneses de ratas sementales"] = {
220229,
},
["Glifo de alas viles"] = {
225527,
},
["Alas viles"] = {
220230,
},
["Alas raídas"] = {
220231,
},
["Tortugas de guerra mutantes jóvenes"] = {
220236,
},
["Cebo vil"] = {
220237,
},
["Glifo de enemigos viles"] = {
225528,
},
["Enemigos viles"] = {
220241,
},
["Glifo de enemigos de las sombras"] = {
225530,
},
["Enemigos de las sombras"] = {
220245,
},
["Lanza crocoliscos"] = {
220253,
},
["Silbato de estridador"] = {
220260,
},
["Contrato vinculador de diablillos"] = {
220265,
},
["Contrato de viuda hermana"] = {
220266,
},
["Varita de maná salvaje"] = {
220273,
},
["Glifo de Incendio"] = {
225548,
},
["Invocar Ignoto"] = {
220287,
},
["Atraer a Jorhuttam"] = {
220497,
},
["7.0 DK Order Hall Mount Dummy"] = {
220499,
},
["7.0 Paladin Order Hall Mount Dummy"] = {
220508,
},
["Manta de montura de tótem de sangre"] = {
220510,
220511,
},
["Emanación de los vientos"] = {
220584,
},
["Ánima tortuosa de las almas"] = {
220645,
},
["Runas del oscurecer"] = {
220651,
},
["El anzuelo del segahuesos"] = {
220655,
},
["Disfraz del Caminamuerte"] = {
220658,
},
["Baluarte de la Celadora de hierro"] = {
220662,
},
["El brotesol"] = {
220663,
},
["Zapatos resbaladizos"] = {
220664,
},
["Polvo de humo"] = {
220665,
},
["Pluma del espíritu lunar"] = {
220670,
},
["Marca del guardián del claro"] = {
220676,
},
["Bellota de la Eternidad"] = {
220679,
},
["Diseños del gran arquitecto"] = {
220681,
},
["Cuchillos debilitantes"] = {
220682,
},
["Notas de Syriel Lunabaja: Guardia cuervo"] = {
220683,
},
["Último aliento del bosque"] = {
220684,
},
["Carga del lanomante"] = {
220688,
},
["El diseño de las estrellas"] = {
220690,
},
["Cristal siempreardiente"] = {
220691,
},
["Leyenda del Rey Mono"] = {
220692,
},
["Aliento de la serpiente indestructible"] = {
220693,
},
["El puño de tormenta"] = {
220694,
},
["Secretos perdidos del Vigía"] = {
220696,
},
["Centella del exarca caído"] = {
220699,
},
["Corazón de la Corrupción"] = {
220701,
},
["Escrituras del fin"] = {
220703,
},
["Bastón del natoluz"] = {
220705,
224310,
},
["Zarpa de N'Zoth"] = {
220706,
},
["La clave del hueso roto"] = {
220708,
},
["Tomo de los venenos sobrenaturales"] = {
220709,
},
["Códice perdido de los Amani"] = {
220710,
},
["La maza de guerra de Shirvallah"] = {
220712,
},
["Espiral de la reina ahogada"] = {
220715,
},
["Ritual del verdugo"] = {
220718,
},
["Semblante del primer heraldo"] = {
220724,
},
["Página del diario de Aponi"] = {
220726,
},
["La joya ardiente de Sargeras"] = {
220729,
},
["Strom'kar, el Rompehojas"] = {
220731,
},
["Los matadragones "] = {
220732,
228132,
},
["Sangre ardiente del Rompemundos"] = {
220734,
},
["Pergamino de teletransportación: Ravenholdt"] = {
220746,
},
["Teletransportación: Niskara"] = {
220767,
},
["Cajón sospechoso"] = {
220856,
},
["Corte"] = {
272502,
},
["Marcar misión despojada de bóveda de pícaro"] = {
220965,
221763,
221765,
},
["Invocar a Timolain"] = {
221259,
},
["Unas gafas diminutas"] = {
221346,
},
["¡A la carga!"] = {
1259633,
},
["Sondaluz"] = {
221477,
},
["Alarido de los muertos - Construir tropa aleatoria"] = {
221518,
},
["Brebaje de transporte rápido"] = {
221526,
},
["Brebaje de cantante celeste"] = {
221543,
},
["Brebaje de la determinación"] = {
221544,
},
["Brebaje vientreburbuja"] = {
221545,
},
["Brebaje Llenapulmones"] = {
221547,
},
["Brebaje de zancudo marino"] = {
221548,
},
["Brebaje de Paso Veloz"] = {
221549,
},
["Brebaje del paso mareado"] = {
221550,
},
["Brebaje de nutria encantadora"] = {
221558,
},
["Vientos esmeralda"] = {
221585,
},
["Fanático de la Horda"] = {
221683,
},
["Entusiasta de la Alianza"] = {
221684,
},
["Bálsamo plateado"] = {
221690,
},
["Furia del Dios salvaje"] = {
221695,
},
["Drenaje de esencia"] = {
1224458,
},
["Escribiendo una leyenda"] = {
221777,
},
["Instinto sanguinario"] = {
221786,
},
["Enjambre plagado"] = {
221811,
},
["Ciclón de tormento"] = {
221845,
},
["Fuego fatuo purificador"] = {
221992,
},
["Transmutante"] = {
221906,
},
["Vermizo sin ataduras"] = {
221907,
},
["Búho gato acechante"] = {
221908,
},
["7.0 Follower Equipment - All - Green - Order Hall Resources"] = {
221914,
},
["7.0 Follower Equipment - All - Blue - Order Hall Resources"] = {
221915,
},
["7.0 Follower Equipment - All - Purple - Order Hall Resources"] = {
221916,
},
["7.0 Follower Equipment - All - Green - World Quest Gold"] = {
221917,
},
["7.0 Follower Equipment - All - Blue - World Quest Gold"] = {
221918,
},
["7.0 Follower Equipment - All - Purple - World Quest Gold"] = {
221919,
},
["7.0 Follower Equipment - All - Green - Mission Duration"] = {
221920,
},
["7.0 Follower Equipment - All - Blue - Mission Duration"] = {
221921,
},
["7.0 Follower Equipment - All - Purple - Mission Duration"] = {
221922,
},
["7.0 Follower Equipment - All - Green - Success Chance"] = {
221923,
},
["7.0 Follower Equipment - All - Blue - Success Chance"] = {
221924,
},
["7.0 Follower Equipment - All - Purple - Success Chance"] = {
221925,
},
["7.0 Follower Equipment - All - Legendary - Order Hall Resources World Quest Gold"] = {
221926,
},
["7.0 Follower Equipment - All - Legendary - Order Hall Resources Mission Duration"] = {
221927,
},
["7.0 Follower Equipment - All - Legendary - Order Hall Resources Success Chance"] = {
221928,
},
["7.0 Follower Equipment - All - Legendary - World Quest Gold Order Hall Resources"] = {
221929,
},
["7.0 Follower Equipment - All - Legendary - World Quest Gold Mission Duration"] = {
221930,
},
["7.0 Follower Equipment - All - Legendary - World Quest Gold Success Chance"] = {
221931,
},
["7.0 Follower Equipment - All - Legendary - Mission Duration Order Hall Resources"] = {
221932,
},
["7.0 Follower Equipment - All - Legendary - Mission Duration World Quest Gold"] = {
221933,
},
["7.0 Follower Equipment - All - Legendary - Mission Duration Success Chance"] = {
221934,
},
["7.0 Follower Equipment - All - Legendary - Success Chance Order Hall Resources"] = {
221935,
},
["7.0 Follower Equipment - All - Legendary - Success Chance World Quest Gold"] = {
221936,
},
["7.0 Follower Equipment - All - Legendary - Success Chance Mission Duration"] = {
221937,
},
["7.0 Follower Equipment - Rogue - Green - Troop Affinity A"] = {
221938,
},
["7.0 Follower Equipment - Rogue - Purple - Troop Affinity A"] = {
221939,
},
["7.0 Follower Equipment - Rogue - Blue - Troop Affinity B"] = {
221940,
},
["7.0 Follower Equipment - Rogue - Purple - Troop Affinity B"] = {
221941,
},
["7.0 Follower Equipment - Demon Hunter - Green - Troop Affinity A"] = {
221942,
},
["7.0 Follower Equipment - Demon Hunter - Purple - Troop Affinity A"] = {
221943,
},
["7.0 Follower Equipment - Demon Hunter - Blue - Troop Affinity B"] = {
221944,
},
["7.0 Follower Equipment - Demon Hunter - Purple - Troop Affinity B"] = {
221945,
},
["7.0 Follower Equipment - Shaman - Green - Troop Affinity A"] = {
221946,
},
["7.0 Follower Equipment - Shaman - Purple - Troop Affinity A"] = {
221947,
},
["7.0 Follower Equipment - Shaman - Blue - Troop Affinity B"] = {
221948,
},
["7.0 Follower Equipment - Shaman - Purple - Troop Affinity B"] = {
221949,
},
["7.0 Follower Equipment - Mage - Green - Troop Affinity A"] = {
221950,
},
["7.0 Follower Equipment - Mage - Purple - Troop Affinity A"] = {
221951,
},
["7.0 Follower Equipment - Mage - Blue - Troop Affinity B"] = {
221952,
},
["7.0 Follower Equipment - Mage - Purple - Troop Affinity B"] = {
221953,
},
["7.0 Follower Equipment - Hunter - Green - Troop Affinity A"] = {
221954,
},
["7.0 Follower Equipment - Hunter - Purple - Troop Affinity A"] = {
221955,
},
["7.0 Follower Equipment - Hunter - Blue - Troop Affinity B"] = {
221956,
},
["7.0 Follower Equipment - Hunter - Purple - Troop Affinity B"] = {
221957,
},
["7.0 Follower Equipment - Warrior - Green - Troop Affinity A"] = {
221958,
},
["7.0 Follower Equipment - Warrior - Purple - Troop Affinity A"] = {
221959,
},
["7.0 Follower Equipment - Warrior - Blue - Troop Affinity B"] = {
221960,
},
["7.0 Follower Equipment - Warrior - Purple - Troop Affinity B"] = {
221961,
},
["7.0 Follower Equipment - Warlock - Green - Troop Affinity A"] = {
221962,
},
["7.0 Follower Equipment - Warlock - Purple - Troop Affinity A"] = {
221963,
},
["7.0 Follower Equipment - Warlock - Blue - Troop Affinity B"] = {
221964,
},
["7.0 Follower Equipment - Warlock - Purple - Troop Affinity B"] = {
221965,
},
["7.0 Follower Equipment - Monk - Green - Troop Affinity A"] = {
221966,
},
["7.0 Follower Equipment - Monk - Purple - Troop Affinity A"] = {
221968,
},
["7.0 Follower Equipment - Monk - Blue - Troop Affinity B"] = {
221969,
},
["7.0 Follower Equipment - Monk - Purple - Troop Affinity B"] = {
221970,
},
["7.0 Follower Equipment - Druid - Green - Troop Affinity A"] = {
221971,
},
["7.0 Follower Equipment - Druid - Purple - Troop Affinity A"] = {
221972,
},
["7.0 Follower Equipment - Druid - Blue - Troop Affinity B"] = {
221973,
},
["7.0 Follower Equipment - Druid - Purple - Troop Affinity B"] = {
221974,
},
["7.0 Follower Equipment - Paladin - Green - Troop Affinity A"] = {
221975,
},
["7.0 Follower Equipment - Paladin - Purple - Troop Affinity A"] = {
221976,
},
["7.0 Follower Equipment - Paladin - Blue - Troop Affinity B"] = {
221977,
},
["7.0 Follower Equipment - Paladin - Purple - Troop Affinity B"] = {
221978,
},
["7.0 Follower Equipment - Priest - Green - Troop Affinity A"] = {
221979,
},
["7.0 Follower Equipment - Priest - Purple - Troop Affinity A"] = {
221981,
},
["7.0 Follower Equipment - Priest - Blue - Troop Affinity B"] = {
221982,
},
["7.0 Follower Equipment - Priest - Purple - Troop Affinity B"] = {
221983,
},
["7.0 Follower Equipment - Death Knight - Green - Troop Affinity A"] = {
221984,
},
["7.0 Follower Equipment - Death Knight - Purple - Troop Affinity A"] = {
221985,
},
["7.0 Follower Equipment - Death Knight - Blue - Troop Affinity B"] = {
221986,
},
["7.0 Follower Equipment - Death Knight - Purple - Troop Affinity B"] = {
221987,
},
["Bufante"] = {
280333,
},
["Extremidades horrorosas"] = {
222167,
},
["Icor volátil"] = {
222187,
},
["Trotador de bronce prestigioso"] = {
222202,
},
["Jugando con cerillos"] = {
222206,
},
["Trotador real prestigioso"] = {
222236,
},
["Trotador de bosques prestigioso"] = {
222237,
},
["Trotador de marfil prestigioso"] = {
222238,
},
["Trotador azur prestigioso"] = {
222240,
},
["Trotador de medianoche prestigioso"] = {
222241,
},
["Resolución lúgubre"] = {
222267,
},
["Rectitud albaluz"] = {
222268,
},
["Guía de la vorágine"] = {
222269,
},
["Caminante Sylvan"] = {
222270,
},
["Vindicatividad"] = {
222271,
},
["Presencia tranquila"] = {
222272,
},
["Ventaja sutil"] = {
222273,
},
["Totalmente retorcido"] = {
222274,
},
["Bendición"] = {
222275,
},
["Brujería de Wanton"] = {
222276,
},
["Cristal de maná ancestral"] = {
222333,
233126,
},
["Fragmentos de maná ancestral"] = {
222334,
},
["Gema de maná ancestral"] = {
222335,
222336,
},
["Cofre de ropa: Conjuntos de vacaciones desechables"] = {
222367,
},
["Leyenda no escrita"] = {
222408,
},
["Reflejo sombrío"] = {
222478,
},
["Aliados de la naturaleza"] = {
222512,
},
["7.0 - Class Hall - Monk - Troop Unlock - Ox Initiate - Destroy Item Creator"] = {
222539,
},
["7.0 - Class Hall - Rogue - Troop Unlock - Lonika Stillblade - Destroy Item Creator"] = {
222551,
},
["7.0 - Class Hall - Demon Hunter - Tech Tree Unlock - Destroy Item Creator"] = {
222553,
},
["7.0 - Class Hall - Shaman - Troop Unlock - Elementals - Destroy Item Creator"] = {
222555,
},
["7.0 - Class Hall - Shaman - Tech Tree Unlock - Destroy Item Creator"] = {
222556,
},
["7.0 - Class Hall - Mage - Troop Unlock - Archmage Omniara - Destroy Item Creator"] = {
222557,
},
["7.0 - Class Hall - Mage - Tech Tree Unlock - Destroy Item Creator"] = {
222558,
},
["7.0 - Class Hall - Hunter - Troop Unlock - Troop A - Destroy Item Creator"] = {
222559,
},
["7.0 - Class Hall - Warrior - Troop Unlock - Troop A - Destroy Item Creator"] = {
222560,
},
["7.0 - Class Hall - Warrior - Tech Tree Unlock - Destroy Item Creator"] = {
222561,
},
["7.0 - Class Hall - Druid - Troop Unlock - Troop A - Destroy Item Creator"] = {
222562,
},
["7.0 - Class Hall - Druid - Tech Tree Unlock - Destroy Item Creator"] = {
222563,
},
["7.0 - Class Hall - Paladin - Troop Unlock - Troop A - Destroy Item Creator"] = {
222564,
},
["7.0 - Class Hall - Paladin - Tech Tree Unlock - Destroy Item Creator"] = {
222565,
},
["7.0 - Class Hall - Priest - Troop Unlock - Troop A - Destroy Item Creator"] = {
222566,
},
["7.0 - Class Hall - Priest - Tech Tree Unlock - Destroy Item Creator"] = {
222567,
},
["7.0 - Class Hall - Death Knight - Troop Unlock - Troop A - Destroy Item Creator"] = {
222568,
},
["7.0 - Class Hall - Death Knight - Tech Tree Unlock - Destroy Item Creator"] = {
222569,
},
["Bendición de la orden"] = {
222578,
},
["Cuerno vrykul tronaforjado"] = {
222630,
},
["Thal'kiel Main Area Talk Buff"] = {
222649,
},
["Tonel explosivo"] = {
222667,
},
["Piedra de hogar de Dalaran"] = {
222695,
450410,
1245828,
},
["Sueños envenenados"] = {
222705,
},
["Hay que alcanzarlos"] = {
222898,
},
["Favor del recuperador"] = {
222851,
},
["Favor del Buscamaná"] = {
222852,
},
["Favor del Cazador de sangre"] = {
222853,
},
["Espejo de Narcissa"] = {
222907,
},
["Danza de la muerte"] = {
274441,
},
["100 de maná ancestral"] = {
222942,
},
["300 de maná ancestral"] = {
222945,
},
["150 de maná ancestral"] = {
222947,
},
["200 de maná ancestral"] = {
222950,
},
["Baliza de telemancia avanzada"] = {
222978,
},
["Morador de las profundidades"] = {
223018,
},
["Garra voraz"] = {
223027,
},
["Remanente Arcano de Falanaar"] = {
223041,
},
["Cría de río"] = {
223110,
},
["Baratija prismática"] = {
223143,
},
["7.0 - Class Hall - Warrior - Loyalty of the Valarjar Troop Grant"] = {
223224,
},
["Pata de cangrejo"] = {
223303,
},
["Cría de murciélago de fuego"] = {
223339,
},
["Caballo de guerra gilneano feroz"] = {
223341,
},
["Triciclo de guerra feroz"] = {
223354,
},
["Corgnelius"] = {
223359,
},
["Zancudo de guerra feroz"] = {
223363,
},
["Lagan"] = {
223409,
},
["Devolución de la baliza de telemancia móvil"] = {
223444,
},
["Máscara de fiesta casera"] = {
223446,
},
["Tótem Viento Caído"] = {
223493,
},
["Arnés de guerra de Cuerno del Cielo"] = {
223497,
},
["Arnés de guerra de Crin de Río"] = {
223498,
},
["Arnés de guerra de Tótem de Sangre"] = {
223499,
},
["Arnés de guerra de Altamontaña"] = {
223500,
},
["Ídolo puñobrul"] = {
223594,
},
["Lanzar arcafuego"] = {
223549,
},
["Bayas espirituales"] = {
223573,
},
["Elekk de guerra feroz"] = {
223578,
},
["Fruta del sol"] = {
223595,
},
["Bayas oníricas"] = {
223602,
},
["Propagador vil de bolsillo"] = {
223639,
},
["Gafas de espía elegantes"] = {
223665,
},
["Tallospino"] = {
223667,
},
["Flor de G'Hanir"] = {
223670,
},
["Flor de miera perfecta"] = {
223676,
},
["75 de maná ancestral"] = {
223677,
},
["Polen de Flor de Sol"] = {
223722,
},
["Rama antigua"] = {
223733,
},
["Aumentar daño"] = {
223740,
},
["Blasón de heroísmo"] = {
223753,
223756,
},
["Blasón de carnicería"] = {
223754,
223757,
},
["Blasón de devastación"] = {
223755,
223758,
},
["Viajes dimensionales avanzados"] = {
223805,
},
["Extractor de madera mecanizado"] = {
223814,
},
["Roca mascota"] = {
223839,
},
["Llamar a los asesinos"] = {
223874,
},
["Canciones de la Horda"] = {
223937,
223940,
},
["Canciones de la Alianza"] = {
223938,
223941,
},
["7.0 Follower Equipment - All - Blue - Short Duration"] = {
223959,
},
["7.0 Follower Equipment - All - Green - Short Duration"] = {
223960,
},
["7.0 Follower Equipment - All - Purple - Short Duration"] = {
223961,
},
["7.0 Follower Equipment - All - Green - Long Duration"] = {
223978,
},
["7.0 Follower Equipment - All - Blue - Long Duration"] = {
223979,
},
["7.0 Follower Equipment - All - Purple - Long Duration"] = {
223980,
},
["Aumento profanado"] = {
224001,
284307,
},
["7.0 - Class Hall - Hunter - Tech Tree Unlock - Destroy Item Creator"] = {
224034,
},
["7.0 - Class Hall - Warlock - Tech Tree Unlock - Destroy Item Creator"] = {
224038,
},
["Estampida de Demosaurio"] = {
224059,
},
["Luz de vela"] = {
441994,
},
["Mordedura de Demosaurio"] = {
224073,
},
["Correa eléctrica de Demosaurio"] = {
224076,
},
["Marca de la cierva"] = {
224123,
},
["Mole de Ettin"] = {
224164,
},
["Infusión del Maestro de la Caza"] = {
224169,
},
["Medusa"] = {
1272858,
},
["Destrozar ley"] = {
224199,
},
["Prueba de Owen"] = {
224300,
},
["Brotesol"] = {
224301,
},
["Empujar objeto: cuero pestilente de Nythendra"] = {
224308,
},
["Tótem sin terminar"] = {
224309,
},
["Urna funeraria encantada"] = {
224379,
},
["Notas de investigación de Krytos."] = {
224380,
},
["Cristal de línea ley volátil"] = {
224381,
},
["Piedra infinita"] = {
224382,
},
["Peluche de elekk de recuerdo"] = {
224397,
},
["Peluche de raptor de recuerdo"] = {
224401,
},
["Escriba de la corte"] = {
224403,
},
["Almuerzo del Demosaurio"] = {
224412,
},
["1 de maná ancestral"] = {
224531,
224533,
},
["3 de maná ancestral"] = {
224534,
},
["5 de maná ancestral"] = {
224535,
},
["Azotador de pesadilla"] = {
224536,
},
["Crear armamentos"] = {
224540,
},
["Hambre de Zevrim"] = {
224550,
},
["Fuente de lava"] = {
224702,
},
["Analizar"] = {
370874,
},
["¡El mar!"] = {
224753,
},
["+15 de pesca"] = {
224781,
},
["Antárbol de la Pesadilla"] = {
224786,
},
["Tratado sobre Verdad"] = {
224791,
},
["Montón de huesos y partes - construir aberración"] = {
224813,
},
["Faja de protoescama prístina"] = {
224837,
},
["Credit - Essence of the Executioner"] = {
224875,
},
["Eco de Falanaar"] = {
224989,
},
["Proyección de un futuro fal'dorei"] = {
224992,
},
["Potenciación de Iridi"] = {
224999,
},
["Lanzamiento de araña"] = {
225000,
},
["Ve lo que quieras"] = {
225021,
},
["Limpieza de bichos"] = {
225022,
},
["Caparazón viviente"] = {
225033,
},
["Égidajalmur, los guardabrazos de admiración"] = {
225036,
},
["Ola de choque cristalina"] = {
225123,
},
["Acelerando"] = {
225125,
},
["¡Un pastel delicioso!"] = {
225126,
},
["Flagelo arcano"] = {
225127,
},
["Tranquilidad de la Fuente de la Noche"] = {
225128,
229670,
},
["Triunvirato"] = {
225129,
},
["Constelaciones"] = {
225136,
},
["Puerta estelar"] = {
225137,
},
["Presagio"] = {
225139,
},
["Contrato infernal"] = {
225140,
},
["Ira enloquecida vil"] = {
225141,
},
["Pacto nefario"] = {
225142,
},
["Ve lo que no quieras"] = {
225151,
},
["Dedotrampa de Frizzo"] = {
225155,
281262,
},
["Pacto del diablillo"] = {
225167,
},
["Lápida de necrófago"] = {
225173,
},
["Baliza de lengua de ceniza"] = {
225179,
},
["Corteza encantada"] = {
225181,
},
["Órdenes de los arqueros"] = {
225182,
},
["Promesa de los iniciados del buey"] = {
225185,
},
["Juramento del escudero"] = {
225186,
},
["Votos del acólito"] = {
225187,
},
["Cartel de Se busca del bandido"] = {
225188,
},
["Marca terránea"] = {
225189,
},
["Sortija del aspirante rúnico"] = {
225190,
},
["Benax"] = {
225200,
},
["Fusión de comida"] = {
225405,
225406,
},
["Portal al pueblo: Shala'nir"] = {
225428,
},
["Portal al pueblo: Sashj'tar"] = {
225434,
},
["Portal al pueblo: Kal'delar"] = {
225435,
},
["Portal al pueblo: Faronaar"] = {
225436,
},
["Portal al pueblo: Lian'tril"] = {
225440,
},
["Extraer sangre de Sargeras"] = {
225443,
},
["Cargar bomba de hechizo"] = {
225513,
},
["Glifo de hielo trizado"] = {
225522,
},
["Glifo de la cierva"] = {
225531,
},
["Glifo de Brote otoñal"] = {
225534,
},
["Distintivo de honor"] = {
225567,
},
["Castañeta de Thal'kiel - Invocación de calavera"] = {
225633,
225634,
225636,
225639,
225640,
225641,
},
["Quejidos"] = {
225663,
1294165,
},
["Calidad mejorada"] = {
225669,
},
["Promesas de N'ero"] = {
225683,
},
["Recuerdo múrloc relleno"] = {
225688,
},
["Hipogrifo de pluma ley"] = {
225765,
},
["Mojo extra grueso"] = {
225798,
},
["Crear cuenca de maná"] = {
225819,
},
["Crear ducha arcana"] = {
225821,
},
["Desplegar globo de luz"] = {
225824,
},
["Abriendo polvera"] = {
225828,
},
["Fuego fatuo de resplandor nocturno"] = {
225832,
},
["Sueño lúcido"] = {
278513,
378935,
},
["Prospección en masa de piedra ley"] = {
225902,
},
["Prospección en masa de laja vil"] = {
225904,
},
["Códice de la mente tranquila"] = {
226241,
226248,
227239,
227240,
},
["Mensaje enojado"] = {
226040,
},
["Simetría Shivarra"] = {
226045,
},
["Mensaje feliz"] = {
226047,
},
["Mensaje pensativo"] = {
226048,
},
["Vial de masa verde"] = {
226175,
},
["Removedor de desastres poderoso"] = {
226267,
},
["Notas de investigación perdidas"] = {
226297,
},
["Módulo potenciado"] = {
226310,
},
["Llama de alma de fortificación"] = {
226322,
},
["Llama de alma de prontitud"] = {
226325,
},
["Llama de alma de perspicacia"] = {
226326,
},
["Llama de alma de rejuvenecimiento"] = {
226327,
},
["Llama de alma de castigo"] = {
226329,
},
["Dominando"] = {
326260,
345180,
},
["Bola de sabiduría maravillosa"] = {
226682,
},
["Bengala de pedida de ayuda"] = {
226748,
},
["El Hundimiento"] = {
226812,
},
["Cervato rescatado"] = {
226813,
},
["Lanzador de setas explosivas magnetizadas"] = {
226841,
},
["Objeto - Proc Agilidad"] = {
226990,
},
["Chispa ley"] = {
231941,
},
["Neutralizar energías anómalas"] = {
227039,
},
["Tomo de la mente tranquila"] = {
227043,
},
["Murky legionario"] = {
227051,
},
["Capitán caballero Murky"] = {
227052,
},
["Bomba de hechizo cargada"] = {
227092,
},
["Colmillo de nieve"] = {
227093,
},
["Silbato del maestro de vuelo"] = {
248906,
253937,
},
["Primera mano"] = {
227388,
233428,
},
["Nuevo crecimiento"] = {
227409,
},
["Poción de amor n.° 13"] = {
227412,
},
["Vendaval de llamas"] = {
231952,
},
["Escudo ablativo"] = {
271540,
},
["Escrito de la mente clara"] = {
227561,
},
["Códice de la mente clara"] = {
227562,
227564,
},
["Sello"] = {
259527,
},
["Piedra de adivinación de maná"] = {
227723,
},
["Cúmulo de maná ancestral resplandeciente"] = {
227729,
},
["Ritual del trueno"] = {
230222,
},
["7.0 - Sala de la orden - Chamán - Árbol mecánico desbloqueado - Destruir creador de objetos"] = {
227784,
},
["Venda bendita"] = {
259483,
},
["Abanico de seis plumas"] = {
227868,
},
["Cuerno de Gjallar"] = {
227953,
},
["Tortuga de guerra arcadiana"] = {
227956,
},
["Cría de llamas ígnea"] = {
227964,
},
["Dragón de tormenta del Gladiador vindicativo"] = {
227986,
},
["Dragón de tormenta del Gladiador audaz"] = {
227988,
},
["Dragón de tormenta del Gladiador cruel"] = {
227989,
},
["Dragón de tormenta del Gladiador feroz"] = {
227991,
},
["Dragón de tormenta del Gladiador fiero"] = {
227994,
},
["Dragón de tormenta del Gladiador dominante"] = {
227995,
},
["El secreto de Sephuz"] = {
234867,
},
["Favor del vacío"] = {
228139,
},
["Observando el cosmos"] = {
228140,
},
["Incensario gigante de Marfisi"] = {
228141,
},
["Tablilla arcana de Falanaar"] = {
228211,
241228,
},
["Solucionando un acertijo"] = {
228214,
},
["Recolección de muestras"] = {
228271,
},
["Huevo personal"] = {
228290,
},
["Escudo de Krota"] = {
228323,
},
["Glifo del Trueno descendente"] = {
228381,
},
["Trueno descendente"] = {
228379,
},
["Marca del pellejo pesado"] = {
228402,
228403,
228404,
},
["Marca de la sacerdotisa ancestral"] = {
228408,
228409,
228410,
},
["Marca del soldado entrenado"] = {
228405,
228406,
228407,
},
["Acceso a las Ruinas de Falanaar."] = {
228411,
},
["Energía estabilizada"] = {
228450,
},
["El sabor del maná"] = {
228461,
},
["Sello de Melandrus"] = {
228462,
},
["Brysngamen, Torc de Helheim"] = {
228463,
},
["Fragmentos de poder"] = {
228467,
228468,
},
["Corazón de demonio flameante"] = {
228483,
},
["Corazón de demonio sombrío"] = {
228484,
},
["Corazón de demonio coactivo"] = {
228485,
},
["Corazón de demonio susurrante"] = {
228486,
},
["Corazón de demonio inmenso"] = {
228487,
},
["Insignia de los Caídos de la noche"] = {
228616,
240037,
241225,
1249739,
},
["Insignia de los Valarjar"] = {
228617,
240032,
241226,
},
["Insignia de las Celadoras"] = {
228618,
240036,
241221,
1249736,
},
["Mostrar sigilo"] = {
228886,
},
["Patineta de aguaoscura"] = {
228919,
},
["Cabeza parlante de Aargoss"] = {
229016,
},
["Bolsa de filoseda imbuida"] = {
229041,
229043,
229045,
},
["Fauces Temibles"] = {
229090,
},
["Cachorro snóbold"] = {
229091,
},
["Enjambrador Nerubiano"] = {
229092,
},
["Cría de ira de magma"] = {
229093,
},
["Protocría vinculahierro"] = {
229094,
},
["Sirviente runaforjado"] = {
229095,
},
["Cachorro de Sanctus"] = {
229096,
},
["Cría de ira invernal"] = {
229097,
},
["Quiebrazotador"] = {
229098,
},
["G0-R41-0N Ultratonk"] = {
229099,
},
["Tentáculo trepador"] = {
229100,
},
["Fragmento de hueso"] = {
229101,
},
["Aliente pestilente"] = {
229103,
},
["Vástago Almarrota"] = {
229104,
},
["Bracero necrófago"] = {
229105,
},
["Alma malvada"] = {
229106,
},
["Invocar a Resbaladizo"] = {
401118,
},
["A la hora señalada"] = {
278505,
},
["Instalando resguardo"] = {
229170,
},
["Runa Vantus: Odyn"] = {
229174,
229177,
229180,
229183,
},
["Runa Vantus: Guarm"] = {
229175,
229178,
229181,
229184,
},
["Runa Vantus: Helya"] = {
229176,
229179,
229182,
229185,
},
["Poción de poder prolongado"] = {
229206,
229217,
229218,
229220,
},
["Lanzar Orbe de telemancia"] = {
229213,
230839,
231094,
},
["Conceder recursos de la orden (200)"] = {
229238,
},
["Disfraz lenguavermis"] = {
229332,
231046,
},
["7.1 - Class Hall - Build Troop - Moroes - Random Dinner Guest"] = {
229338,
},
["Ban-Lu, compañero del Gran maestro"] = {
229385,
},
["Lobohalcón leal del Maestro de caza"] = {
229386,
},
["Vencedor vilretama del Señor de la muerte"] = {
229387,
},
["Vermis de guerra sanguinario del Señor de la batalla"] = {
229388,
},
["Ciudadano rebelde armado"] = {
233234,
},
["Lobohalcón feroz del Maestro de caza"] = {
229438,
},
["Lobohalcón temible del Maestro de caza"] = {
229439,
},
["Crédito de muerte"] = {
319926,
},
["Oso de guerra feroz"] = {
229486,
229487,
},
["Realeza"] = {
303348,
},
["Medianoche"] = {
229499,
},
["León de guerra feroz"] = {
229512,
},
["Extend Hatchling Duration"] = {
229709,
},
["Anulación Arcana"] = {
229751,
},
["Activar Aracnodron"] = {
229833,
},
["Manchado con aceite"] = {
229868,
},
["Fluido de bracero"] = {
229836,
},
["Grandes rayos rojos"] = {
229837,
},
["Conjunto: Armadura ennegrecida Defias"] = {
229863,
},
["Carta de reyerta: Guardián de las penas"] = {
229936,
},
["Carta de reyerta: Estampida de pingüinos"] = {
229955,
},
["Carta de reyerta: Batalla de la cerveza"] = {
229956,
},
["Carta de reyerta: Senya"] = {
229957,
},
["Carta de reyerta: reyerta 05"] = {
229959,
},
["Carta de reyerta: reyerta 06"] = {
229960,
},
["Carta de reyerta: reyerta 07"] = {
229962,
},
["Carta de reyerta: reyerta 08"] = {
229963,
},
["Cuerno de Helya"] = {
229991,
},
["Garrote cruel"] = {
230011,
},
["Tónico sanador de camorrista"] = {
230038,
},
["Poción de poder prolongado de camorrista"] = {
230039,
},
["Tortilla especiada de falcosaurio"] = {
230046,
},
["Lufa emplumada"] = {
230047,
},
["Exfoliación de lufa"] = {
230048,
},
["Frenesí del Falcosaurio"] = {
230400,
},
["Campanilla de la cena"] = {
230101,
239990,
},
["Familiar del guardián"] = {
230121,
},
["Sorpresa"] = {
472725,
},
["Iniciando prueba"] = {
230193,
230492,
},
["Crear rubí de Roca Negra"] = {
230264,
},
["Piel de lava"] = {
230286,
},
["Accesorio de ascua llameante"] = {
230295,
},
["Garfa de marfil"] = {
230357,
},
["Marca de la presa"] = {
230381,
},
["Cazado"] = {
1235030,
},
["Construir nido"] = {
230387,
},
["Hoja regurgitada"] = {
230396,
},
["Pluma de márfil"] = {
230398,
},
["Zancudo de marfil"] = {
230401,
},
["Escudero obediente"] = {
230443,
},
["Brutito obediente"] = {
230444,
},
["Rompe la Lanza Negra"] = {
230467,
},
["Basilisco fornido de luchador"] = {
230844,
},
["Tambores de la montaña"] = {
230935,
230936,
230954,
230955,
},
["Sable de maná del arcanista"] = {
230987,
},
["Escorpión de guerra feroz"] = {
230988,
},
["Gafas de visión ley"] = {
230998,
},
["Saco de suministros de mascota rasgado"] = {
231015,
},
["Águila ratonera albina"] = {
231017,
},
["Flor púrpura"] = {
231129,
},
["Paquete pequeño"] = {
231142,
},
["Cuchara sucia"] = {
231143,
},
["Dientes falsos"] = {
231144,
},
["Comandar marchitos"] = {
231207,
},
["Prole de dracosolar"] = {
231215,
},
["Invocar Cubo de memoria"] = {
231375,
},
["Talismán pequeño de vida"] = {
231415,
1239923,
},
["Talismán pequeño de inercia"] = {
231422,
1239918,
},
["Talismán de fuerza"] = {
231423,
1239916,
},
["Talismán de maña"] = {
231424,
1239914,
},
["Vermis de ascuas humeantes"] = {
231428,
},
["Augurio mortífero de la Hoja de las sombras"] = {
231434,
},
["Destrero dorado del Alto señor"] = {
231435,
},
["Forma alalunar del Archidruida"] = {
231437,
},
["Tempestad iracunda del Clarividente"] = {
231442,
},
["Sala de clase - Camorristas - Lucha 01 - Crédito de recompensa por encima del máximo"] = {
231494,
},
["Desbloqueo"] = {
231495,
},
["Gran talismán de serpiente"] = {
231502,
1239911,
},
["Gran talismán de adepto"] = {
231503,
1239905,
},
["Portal al pueblo"] = {
231504,
231505,
350944,
471236,
1277185,
},
["Talismán de veneno"] = {
231510,
},
["Augurio letal de la Hoja de las sombras"] = {
231523,
},
["Augurio aterrador de la Hoja de las sombras"] = {
231524,
},
["Augurio carmesí de la Hoja de las sombras"] = {
231525,
},
["Destrero vengativo del Alto señor"] = {
231587,
},
["Destrero vigilante del Alto señor"] = {
231588,
},
["Destrero valeroso del Alto señor"] = {
231589,
},
["Bonificación de peto"] = {
231626,
},
["Cuerno del vermis de escarcha"] = {
363344,
},
["Conjunto: vestiduras del Muerto Elegido"] = {
231638,
231671,
231672,
231673,
},
["Simular vida"] = {
231649,
},
["Conjunto: traje del Muerto Elegido"] = {
231674,
231675,
231676,
231677,
},
["Conjunto: cadenas del Muerto Elegido"] = {
231678,
231679,
231680,
231681,
},
["Conjunto: placa funeraria del Muerto Elegido"] = {
231683,
231684,
231685,
231686,
},
["Tónico \"Kura todo\" de La Corona, S.L."] = {
231784,
},
["Bomba arcana"] = {
376600,
},
["Centella de maná"] = {
231939,
},
["Capacitador del Arco oscilante"] = {
231943,
},
["Cofre de los pronosticados"] = {
231953,
},
["Guantes de los pronosticados"] = {
231954,
},
["Yelmo de los pronosticados"] = {
231955,
},
["Leotardos de los pronosticados"] = {
231956,
},
["Sobrehombros de los pronosticados"] = {
231957,
},
["Capa de los pronosticados"] = {
231958,
},
["Sala de clase - Camorristas - Lucha 02 - Crédito de recompensa por encima del máximo"] = {
231979,
},
["Sala de clase - Camorristas - Lucha 03 - Crédito de recompensa por encima del máximo"] = {
231991,
},
["Glifo de corcel leal"] = {
232275,
},
["Corcel leal"] = {
231997,
},
["Sala de clase - Camorristas - Lucha 04 - Crédito de recompensa por encima del máximo"] = {
232002,
},
["Sala de clase - Camorristas - Introducción - Crédito de recompensa"] = {
232010,
},
["Dar fruta"] = {
232112,
},
["Bola de energía extraña"] = {
232195,
},
["Guitarra de doce cuerdas"] = {
232592,
},
["Tomo diabólico vinculante"] = {
232323,
},
["Sablellama primigenio"] = {
232405,
},
["Suena el Mrgrglhjorn"] = {
232454,
},
["Oleada temporal"] = {
232491,
},
["Absorción de llamas"] = {
232498,
},
["Absorción de escarcha"] = {
232499,
},
["Amortiguación arcana"] = {
232500,
},
["Gusano abisal"] = {
232519,
},
["Tortuga de guerra feroz"] = {
232523,
232525,
},
["Prisma de almas de los Illidari"] = {
232607,
},
["Boya de pepe de madera"] = {
232613,
},
["Roedor de tamaño normal"] = {
232648,
},
["Galleta"] = {
232867,
},
["Meñique afuera"] = {
233027,
},
["Contención de cadáver"] = {
233029,
},
["Saludo de Campeón"] = {
233069,
},
["Recordatorio incierto"] = {
234814,
},
["Koi de escamas ley"] = {
233232,
},
["Glifo de Brote crepuscular"] = {
233278,
},
["Brote crepuscular"] = {
233277,
},
["Suministros para mascotas mojados"] = {
233325,
},
["Espora eterna"] = {
233331,
},
["Mocasín cavernoso"] = {
233333,
},
["Venolmillo joven"] = {
233335,
},
["Estabilización"] = {
247414,
435393,
},
["Alfombra voladora con entramado Ley"] = {
233364,
},
["Aplicar antídoto"] = {
233438,
},
["Marcador de cronoviaje de las brumas"] = {
233495,
},
["Conjunto: Armadura de anillas de Gladiador infame"] = {
233578,
},
["Conjunto: Armadura de pellejo de dragón de Gladiador infame"] = {
233580,
},
["Conjunto: Equipo de placas de tinieblas de Gladiador infame"] = {
233588,
},
["Disfraz de cabeza de dragón rojo"] = {
233594,
},
["Piedra de alma de Natonocturno"] = {
233621,
},
["Disfraz de cuerpo de dragón rojo"] = {
233598,
},
["Disfraz de cola de dragón rojo"] = {
233599,
},
["Conjunto: Armadura de tejido vil de Gladiador infame"] = {
233602,
},
["Conjunto: Armadura de piel de hierro de Gladiador infame"] = {
233603,
},
["Conjunto: Armadura de cuero de Gladiador infame"] = {
233604,
345851,
345852,
},
["Conjunto: Equipo de placas de Gladiador infame"] = {
233605,
},
["Conjunto: Armadura de cota guarnecida de Gladiador infame"] = {
233606,
},
["Conjunto: Armadura de satén de Gladiador infame"] = {
233607,
},
["Conjunto: equipo escamado de Gladiador infame"] = {
233608,
},
["Conjunto: Armadura de seda de Gladiador infame"] = {
233609,
},
["Conjunto: Armadura de anillas de Gladiador severo"] = {
233610,
233611,
},
["Conjunto: Armadura de pellejo de dragón de Gladiador severo"] = {
233612,
233651,
},
["Conjunto: placas de tinieblas de Gladiador severo"] = {
233613,
233653,
},
["Conjunto: Armadura de tejido vil de Gladiador severo"] = {
233615,
233654,
},
["Conjunto: Armadura de piel de hierro de Gladiador severo"] = {
233617,
233655,
},
["Conjunto: Armadura de cuero de Gladiador severo"] = {
233618,
233656,
},
["Conjunto: Equipo de placas de Gladiador severo"] = {
233624,
233657,
},
["Conjunto: Armadura de cota guarnecida de Gladiador severo"] = {
233625,
233658,
},
["Conjunto: Armadura de satén de Gladiador severo"] = {
233628,
233659,
},
["Conjunto: equipo escamado de Gladiador severo"] = {
233630,
233660,
},
["Conjunto: Armadura de seda de Gladiador severo"] = {
233632,
233662,
},
["Excavador"] = {
233647,
},
["Naxxy"] = {
233649,
},
["Petrhogar"] = {
233650,
},
["Desastroso"] = {
233805,
},
["Horde War Effort Credit"] = {
233814,
},
["Protocolo de purificación"] = {
299316,
299317,
299318,
299320,
},
["Bruto Cicatriz espiral - Construir tropa"] = {
233865,
},
["Guerrero tótem siniestro - Construir tropa"] = {
233875,
},
["Pata de conejo de la suerte"] = {
233893,
},
["Kam Xi'raff"] = {
233978,
281457,
},
["Expulsión vil"] = {
234003,
},
["Lanzar blasón abisal"] = {
234024,
},
["Caos desatado"] = {
275144,
},
["Reprimenda espinosa"] = {
234106,
},
["Vergüenza"] = {
234109,
},
["Toga de cultor Crepuscular"] = {
234182,
},
["Capucha de cultor Crepuscular"] = {
234184,
},
["Manto de cultor Crepuscular"] = {
234185,
},
["Visión oscura"] = {
310195,
},
["Abrir jaula de Legión"] = {
234410,
},
["Navegando"] = {
234449,
},
["Mención de los Klaxxi"] = {
234502,
},
["Mención del Shadopan"] = {
234503,
},
["Mención del Loto Dorado"] = {
234504,
},
["Mención de los Augustos Celestiales"] = {
234505,
},
["Mención del Embate de los Atracasol"] = {
234506,
},
["Mención de la Ofensiva del Kirin Tor"] = {
234507,
},
["Mención de los Labradores"] = {
234509,
},
["Mención de la Orden del Dragón Nimbo"] = {
234510,
},
["Mención de la Ofensiva de Dominancia"] = {
234511,
},
["Mención de la Operación: Muro de escudos"] = {
234512,
},
["Mención del Asalto del Shadopan"] = {
234513,
},
["Mención de los Pescadores"] = {
234514,
},
["Mención del Emperador Shaohao"] = {
234515,
},
["Prole infinita"] = {
234555,
},
["Espíritu de paradoja"] = {
234556,
},
["Carpintería naval"] = {
234647,
},
["Resolución de Saruan"] = {
234653,
},
["Motivos ocultos de Rammal"] = {
234710,
},
["Conjunto: Armadura de anillas de gladiador orgulloso"] = {
234729,
234753,
},
["Conjunto: Armadura de pellejo de dragón de gladiador orgulloso"] = {
234732,
234754,
},
["Conjunto: conjunto de placas de tinieblas de Gladiador orgulloso"] = {
234733,
234757,
},
["Conjunto: Armadura de tejido vil de gladiador orgulloso"] = {
234735,
234759,
},
["Conjunto: Armadura de piel de hierro de gladiador orgulloso"] = {
234738,
234760,
},
["Conjunto: Armadura de cuero de gladiador orgulloso"] = {
234739,
234766,
},
["Conjunto: conjunto de placas de Gladiador orgulloso"] = {
234748,
234767,
},
["Conjunto: Armadura de cota guarnecida de gladiador orgulloso"] = {
234749,
234768,
},
["Conjunto: Armadura de satén de Gladiador orgulloso"] = {
234750,
234769,
},
["Conjunto: Conjunto escamado de Gladiador orgulloso"] = {
234751,
234770,
},
["Conjunto: Armadura de seda de gladiador orgulloso"] = {
234752,
234771,
},
["Dinomojo"] = {
234781,
},
["Aliento moribundo de Maraad"] = {
234848,
340458,
},
["Abrazo de la muerte"] = {
334728,
},
["Conjunto: Armadura de anillas de gladiador tiránico"] = {
234883,
234924,
},
["Conjunto: Armadura de pellejo de dragón de gladiador tiránico"] = {
234887,
234925,
},
["Conjunto: Conjunto de placas de tinieblas de Gladiador tiránico"] = {
234907,
234926,
},
["Conjunto: Armadura de tejido vil de gladiador tiránico"] = {
234909,
234927,
},
["Conjunto: Armadura de satén de gladiador tiránico"] = {
234910,
234934,
},
["Conjunto: Armadura de piel de hierro de gladiador tiránico"] = {
234911,
234928,
},
["Conjunto: Armadura de cuero de gladiador tiránico"] = {
234912,
234930,
},
["Conjunto: Conjunto de placas de Gladiador tiránico"] = {
234918,
234932,
},
["Conjunto: Armadura de cota guarnecida de gladiador tiránico"] = {
234919,
234933,
},
["Conjunto: Conjunto escamado de Gladiador tiránico"] = {
234921,
234935,
},
["Conjunto: Armadura de seda de gladiador tiránico"] = {
234923,
234936,
},
["Conjunto: Armadura de seda de gladiador malévolo"] = {
234940,
},
["Conjunto: Conjunto escamado de Gladiador malévolo"] = {
234942,
},
["Conjunto: Conjunto de placas de Gladiador malévolo"] = {
234943,
},
["Conjunto: Armadura de piel de hierro de gladiador malévolo"] = {
234945,
},
["Conjunto: Armadura de cuero de gladiador malévolo"] = {
234948,
},
["Conjunto: Armadura de pellejo de dragón de gladiador malévolo"] = {
234949,
},
["Conjunto: Armadura de satén de gladiador malévolo"] = {
234950,
},
["Conjunto: Armadura de tejido vil de gladiador malévolo"] = {
234951,
},
["Conjunto: Armadura de cota guarnecida de gladiador malévolo"] = {
234952,
},
["Conjunto: Conjunto de placas de tinieblas de Gladiador malévolo"] = {
234953,
},
["Conjunto: Armadura de anillas de gladiador malévolo"] = {
234954,
},
["Varita disipadora"] = {
234966,
},
["Infusión umbría"] = {
363497,
},
["Protección férrea"] = {
235003,
},
["Precio del progreso"] = {
235011,
},
["Melon-colía"] = {
235015,
},
["Forúnculo en fermentación"] = {
235017,
},
["Iniciativa del maestro asesino"] = {
235022,
},
["Caricia de X'oni"] = {
235039,
},
["Condensador del emperador"] = {
235053,
},
["Potenciamiento"] = {
278427,
},
["Arsenal: Armas de Gladiador malévolo"] = {
235129,
},
["Arsenal: Armas de Gladiador tiránico"] = {
235134,
235135,
},
["Arsenal: Armas de Gladiador orgulloso"] = {
235137,
235141,
},
["Arsenal: Armas de Gladiador severo"] = {
235142,
235144,
},
["Odio resurgido de Archimonde"] = {
235169,
},
["La hora del hielo"] = {
235227,
},
["Esporagio"] = {
235258,
},
["Trufa acre"] = {
235260,
1232260,
},
["Acechavidas fúngico"] = {
235265,
},
["Hongo escarchado"] = {
235269,
},
["Espiral de gravedad"] = {
235273,
},
["Saco de esporas sanadoras"] = {
235292,
},
["Yunque y Bastón"] = {
235300,
},
["Espíritu de la Llama de la Oscuridad"] = {
235524,
337541,
},
["Marcha mortal"] = {
235556,
},
["Hemostasia de flor de cráneo"] = {
235558,
},
["Montar Bruto"] = {
235570,
},
["Núcleo frío del consorte"] = {
235605,
},
["Llave"] = {
235627,
},
["Esporas explosivas"] = {
1245662,
},
["Estabilizador giroscópico MKII"] = {
235691,
},
["Marca del maestro"] = {
235695,
235699,
235703,
},
["Marca del versátil"] = {
235696,
235700,
235704,
},
["Marca del rápido"] = {
235697,
235701,
235705,
},
["Marca del mortal"] = {
235698,
235702,
235706,
},
["Protección de Rin"] = {
235719,
281301,
},
["El manto de comando"] = {
235721,
},
["Favor del constructor"] = {
235731,
},
["Revientacráneos a la medida"] = {
235753,
},
["Revientacráneos resistentes"] = {
235754,
},
["Revientacráneos en cadena"] = {
235755,
},
["Revientacráneos pesados"] = {
235756,
},
["Loco de amor robusto"] = {
235759,
},
["Manarraya espora sombría"] = {
235764,
},
["Batería de Atraquito recargable"] = {
235775,
},
["Favor del cuidador de zoológico"] = {
235794,
},
["Paño de ignición de Pyrotex"] = {
235940,
},
["Visión del futuro de Velen"] = {
235966,
},
["Anhelo ardiente de Kil’Jaeden"] = {
235991,
236062,
},
["Cenizas al polvo"] = {
236106,
},
["Cosechar y sembrar"] = {
236114,
281494,
},
["Lecciones sobre lo espaciotemporal"] = {
236174,
281496,
},
["Lealtad del heraldo"] = {
236199,
281495,
},
["Podredumbre de alma"] = {
440348,
},
["Lavadero de yaks portable"] = {
236284,
},
["Tylarr Gronnden"] = {
236285,
},
["Delantal de huesos de carnicero"] = {
236447,
},
["Quods patéticos de Roblezón"] = {
236478,
},
["Descubrir una historia de Odyn"] = {
236495,
},
["Descubrir una historia de Valarjar"] = {
236508,
},
["Exterminatus de Zek"] = {
236545,
},
["Hojas de las sombras"] = {
253263,
},
["7.2 Sala de clase - Maximillian - Adquisición - Inicio - Recoger objeto"] = {
236779,
},
["Tormenta de fuego"] = {
333097,
},
["Regresando"] = {
292764,
},
["Vástago sangretama"] = {
237250,
},
["Vástago razaescarcha"] = {
237251,
},
["Vástago vilretama"] = {
237252,
},
["Carroñero de las dunas"] = {
237286,
},
["Hiena de alabastro"] = {
237287,
},
["Riendas de la hiena de guerra ónice"] = {
237288,
},
["Conjunto: Armadura de seda de Combatiente vindicativo"] = {
237402,
237404,
},
["Conjunto: Conjunto escamado de Combatiente vindicativo"] = {
237405,
237406,
},
["Conjunto: Armadura de satén de Combatiente vindicativo"] = {
237407,
237408,
},
["Conjunto: Armadura de cota guarnecida de Combatiente vindicativo"] = {
237409,
237410,
},
["Conjunto: Conjunto de placas de Combatiente vindicativo"] = {
237411,
237412,
},
["Conjunto: Armadura de cuero de Combatiente vindicativo"] = {
237413,
237414,
},
["Conjunto: Armadura de piel de hierro de Combatiente vindicativo"] = {
237415,
237416,
},
["Conjunto: Armadura de tejido vil de Combatiente vindicativo"] = {
237417,
237418,
},
["Conjunto: Conjunto de placas de tinieblas de Combatiente vindicativo"] = {
237419,
237420,
},
["Conjunto: Armadura de pellejo de dragón de Combatiente vindicativo"] = {
237421,
237422,
},
["Conjunto: Armadura de anillas de Combatiente vindicativo"] = {
237423,
237424,
},
["Conjunto: Armadura de tejido vil de Gladiador vindicativo"] = {
237425,
237426,
},
["Conjunto: Armadura de satén de Gladiador vindicativo"] = {
237427,
237428,
},
["Conjunto: Armadura de seda de Gladiador vindicativo"] = {
237429,
237430,
},
["Conjunto: Armadura de cuero de Gladiador vindicativo"] = {
237431,
237432,
},
["Conjunto: Armadura de piel de hierro de Gladiador vindicativo"] = {
237433,
237434,
},
["Conjunto: Armadura de pellejo de dragón de Gladiador vindicativo"] = {
237435,
237436,
},
["Conjunto: Armadura de anillas de Gladiador vindicativo"] = {
237437,
237438,
},
["Conjunto: Armadura de cota guarnecida de Gladiador vindicativo"] = {
237439,
237440,
},
["Conjunto: Conjunto escamado de Gladiador vindicativo"] = {
237441,
237442,
},
["Conjunto: Conjunto de placas de tinieblas de Gladiador vindicativo"] = {
237443,
237444,
},
["Conjunto: Conjunto de placas de Gladiador vindicativo"] = {
237445,
237446,
},
["Conjunto: Armadura de tela de Combatiente audaz"] = {
237451,
237452,
},
["Conjunto: Conjunto de placas de Combatiente audaz"] = {
237455,
237456,
},
["Conjunto: Armadura de cuero de Combatiente audaz"] = {
237457,
237458,
},
["Conjunto: Armadura de malla de Combatiente audaz"] = {
237467,
237468,
},
["Conjunto: Armadura de tejido vil de Gladiador audaz"] = {
237469,
237470,
},
["Conjunto: Armadura de satén de Gladiador audaz"] = {
237471,
237472,
},
["Conjunto: Armadura de seda de Gladiador audaz"] = {
237473,
237474,
},
["Conjunto: Armadura de cuero de Gladiador audaz"] = {
237475,
237476,
},
["Conjunto: Armadura de piel de hierro de Gladiador audaz"] = {
237477,
237478,
},
["Conjunto: Armadura de pellejo de dragón de Gladiador audaz"] = {
237479,
237480,
},
["Conjunto: Armadura de anillas de Gladiador audaz"] = {
237481,
237482,
},
["Conjunto: Armadura de cota guarnecida de Gladiador audaz"] = {
237483,
237484,
},
["Conjunto: Conjunto escamado de Gladiador audaz"] = {
237485,
237486,
},
["Conjunto: Conjunto de placas de tinieblas de Gladiador audaz"] = {
237487,
237488,
},
["Conjunto: Conjunto de placas de Gladiador audaz"] = {
237489,
237490,
},
["Conjunto: Armadura de tejido vil de Gladiador audaz de élite"] = {
237491,
237492,
},
["Conjunto: Armadura de satén de Gladiador audaz de élite"] = {
237493,
237494,
},
["Conjunto: Armadura de seda de Gladiador audaz de élite"] = {
237495,
237496,
},
["Conjunto: Armadura de cuero de Gladiador audaz de élite"] = {
237497,
237498,
},
["Conjunto: Armadura de piel de hierro de Gladiador audaz de élite"] = {
237499,
237500,
},
["Conjunto: Armadura de pellejo de dragón de Gladiador audaz de élite"] = {
237501,
237502,
},
["Conjunto: Armadura de anillas de Gladiador audaz de élite"] = {
237503,
237504,
},
["Conjunto: Armadura de cota guarnecida de Gladiador audaz de élite"] = {
237505,
237506,
},
["Conjunto: Conjunto escamado de Gladiador audaz de élite"] = {
237507,
237508,
},
["Conjunto: Conjunto de placas de tinieblas de Gladiador audaz de élite"] = {
237509,
237510,
},
["Conjunto: Conjunto de placas de Gladiador audaz de élite"] = {
237511,
237512,
},
["Conjunto: Armadura de piel vil de Gladiador audaz de élite"] = {
237513,
237514,
},
["Conjunto: Armadura de tejido vil de Gladiador vindicativo de élite"] = {
237515,
237516,
},
["Conjunto: Armadura de satén de Gladiador vindicativo de élite"] = {
237517,
237518,
},
["Conjunto: Armadura de seda de Gladiador vindicativo de élite"] = {
237519,
237520,
},
["Conjunto: Armadura de cuero de Gladiador vindicativo de élite"] = {
237521,
237522,
},
["Conjunto: Armadura de piel de hierro de Gladiador vindicativo de élite"] = {
237523,
237524,
},
["Conjunto: Armadura de pellejo de dragón de Gladiador vindicativo de élite"] = {
237525,
237526,
},
["Conjunto: Armadura de anillas de Gladiador vindicativo de élite"] = {
237527,
237528,
},
["Conjunto: Armadura de cota guarnecida de Gladiador vindicativo de élite"] = {
237529,
237530,
},
["Conjunto: Conjunto escamado de Gladiador vindicativo de élite"] = {
237531,
237532,
},
["Conjunto: Conjunto de placas de tinieblas de Gladiador vindicativo de élite"] = {
237533,
237534,
},
["Conjunto: Conjunto de placas de Gladiador vindicativo de élite"] = {
237535,
237536,
},
["Conjunto: Armadura de piel vil de Gladiador vindicativo de élite"] = {
237537,
237538,
},
["Conjunto: Armadura de piel vil de Combatiente vindicativo"] = {
237539,
237540,
},
["Conjunto: Armadura de piel vil de Gladiador vindicativo"] = {
237541,
237542,
},
["Conjunto: Armadura de piel vil de Gladiador audaz"] = {
237545,
237546,
},
["Runa vantus: Avatar caído"] = {
237820,
},
["Runa vantus: Goroth"] = {
237821,
},
["Runa vantus: Hermanas de la Luna"] = {
237822,
},
["Runa vantus: Doncella de vigilancia"] = {
237823,
},
["Runa vantus: Harjatan"] = {
237824,
},
["Runa vantus: Kil'jaeden"] = {
237825,
},
["Runa vantus: Maestra Sassz'ine"] = {
237826,
},
["Runa vantus: La Hueste desolada"] = {
237827,
},
["Runa vantus: Inquisición demoníaca"] = {
237828,
},
["Poción de sanación valerosa"] = {
237875,
},
["Poción de armadura valerosa"] = {
237876,
},
["Precalentamiento"] = {
273331,
},
["Frenesí voraz"] = {
278529,
},
["Precisión de verdugo"] = {
272866,
},
["Crear objeto"] = {
238151,
238153,
238154,
238155,
238156,
238157,
238158,
238159,
238160,
238161,
238162,
238163,
238164,
238165,
238166,
238167,
238168,
238169,
238170,
238171,
238172,
238173,
238174,
238175,
238176,
238177,
238178,
238179,
238180,
238181,
238182,
238183,
238184,
238185,
238186,
238187,
238188,
238189,
238190,
238191,
238192,
238193,
238194,
238195,
238196,
238197,
238198,
238199,
238200,
238201,
238202,
238203,
238204,
238205,
238206,
238207,
238208,
238209,
238210,
238211,
238212,
238213,
238214,
238219,
238220,
238221,
238222,
238227,
238228,
238229,
238230,
238231,
238232,
238236,
238237,
238238,
238239,
238242,
238243,
238254,
238255,
238256,
238257,
238258,
238259,
238260,
238261,
238262,
238263,
238264,
238265,
238266,
238267,
238268,
238269,
238270,
238271,
238272,
238273,
238274,
238275,
238276,
238277,
238279,
238281,
238282,
238283,
238284,
238285,
238286,
238287,
238288,
238289,
238292,
238296,
238297,
238298,
239581,
239583,
239584,
239586,
239587,
239589,
239590,
239591,
239592,
239596,
239597,
239598,
239599,
239600,
239601,
239602,
239603,
239604,
239605,
239606,
239607,
239608,
239609,
239610,
239611,
239612,
239613,
239614,
239615,
239616,
239617,
239618,
239619,
239620,
239621,
239622,
243727,
243728,
243729,
243730,
243731,
243732,
243733,
243734,
243735,
243736,
243738,
243740,
243741,
243742,
243743,
243744,
243745,
243746,
244352,
244353,
244354,
244355,
244356,
244357,
244358,
244359,
244360,
244363,
244365,
244367,
244369,
244370,
244372,
244374,
244375,
244376,
244377,
244378,
244379,
244423,
244424,
244425,
244426,
244427,
244428,
244429,
244430,
244431,
244432,
244434,
244435,
244436,
244437,
244438,
449788,
},
["Insignia de prueba"] = {
238308,
},
["Corcel iracundo de azufre del Señor abisal"] = {
238452,
},
["Corcel iracundo detestable del Señor abisal"] = {
238454,
},
["Piedra de terror"] = {
238498,
},
["Golpe de las sombras"] = {
253323,
},
["Lubricar engranajes"] = {
238534,
},
["Runa vantus: Tumba de Sargeras"] = {
238555,
238577,
238578,
238579,
},
["IAQ - Botín"] = {
238640,
},
["Conjunto: Armadura de tejido vil de Gladiador cataclísmico"] = {
238704,
},
["Conjunto: Armadura de satén de Gladiador cataclísmico"] = {
238706,
},
["Conjunto: Armadura de seda de Gladiador cataclísmico"] = {
238708,
},
["Conjunto: Armadura de cuero de Gladiador cataclísmico"] = {
238710,
},
["Conjunto: Armadura de pellejo de dragón de Gladiador cataclísmico"] = {
238712,
},
["Conjunto: Armadura de anillas de Gladiador cataclísmico"] = {
238714,
},
["Conjunto: Armadura de cota guarnecida de Gladiador cataclísmico"] = {
238716,
},
["Conjunto: Conjunto escamado de Gladiador cataclísmico"] = {
238718,
},
["Conjunto: Conjunto de placas de tinieblas de Gladiador cataclísmico"] = {
238720,
},
["Conjunto: Conjunto de placas de Gladiador cataclísmico"] = {
238722,
},
["Conjunto: Armadura de tejido vil de Gladiador cataclísmico de élite"] = {
238724,
},
["Conjunto: Armadura de satén de Gladiador cataclísmico de élite"] = {
238726,
},
["Conjunto: Armadura de seda de Gladiador cataclísmico de élite"] = {
238728,
},
["Conjunto: Armadura de cuero de Gladiador cataclísmico de élite"] = {
238730,
},
["Conjunto: Armadura de pellejo de dragón de Gladiador cataclísmico de élite"] = {
238732,
},
["Conjunto: Armadura de anillas de Gladiador cataclísmico de élite"] = {
238734,
},
["Conjunto: Armadura de cota guarnecida de Gladiador cataclísmico de élite"] = {
238736,
},
["Conjunto: Conjunto escamado de Gladiador cataclísmico de élite"] = {
238738,
},
["Conjunto: Conjunto de placas de tinieblas de Gladiador cataclísmico de élite"] = {
238740,
},
["Conjunto: Conjunto de placas de Gladiador cataclísmico de élite"] = {
238742,
},
["Conjunto: Armadura de tejido vil de Gladiador implacable"] = {
238744,
},
["Conjunto: Armadura de satén de Gladiador implacable"] = {
238746,
},
["Conjunto: Armadura de seda de Gladiador implacable"] = {
238748,
},
["Conjunto: Armadura de cuero de Gladiador implacable"] = {
238750,
},
["Conjunto: Armadura de pellejo de dragón de Gladiador implacable"] = {
238752,
},
["Conjunto: Armadura de anillas de Gladiador implacable"] = {
238754,
},
["Conjunto: Armadura de cota guarnecida de Gladiador implacable"] = {
238756,
},
["Conjunto: Conjunto escamado de Gladiador implacable"] = {
238758,
},
["Conjunto: Conjunto de placas de tinieblas de Gladiador implacable"] = {
238760,
},
["Conjunto: Conjunto de placas de Gladiador implacable"] = {
238762,
},
["Conjunto: Armadura de tejido vil de Gladiador implacable de élite"] = {
238764,
},
["Conjunto: Armadura de satén de Gladiador implacable de élite"] = {
238766,
},
["Conjunto: Armadura de seda de Gladiador implacable de élite"] = {
238768,
},
["Conjunto: Armadura de cuero de Gladiador implacable de élite"] = {
238770,
},
["Conjunto: Armadura de pellejo de dragón de Gladiador implacable de élite"] = {
238772,
},
["Conjunto: Armadura de anillas de Gladiador implacable de élite"] = {
238774,
},
["Conjunto: Armadura de cota guarnecida de Gladiador implacable de élite"] = {
238776,
},
["Conjunto: Conjunto escamado de Gladiador implacable de élite"] = {
238778,
},
["Conjunto: Conjunto de placas de tinieblas de Gladiador implacable de élite"] = {
238780,
},
["Conjunto: Conjunto de placas de Gladiador implacable de élite"] = {
238782,
},
["Conjunto: Armadura de tejido vil de Gladiador sañoso"] = {
238784,
},
["Conjunto: Armadura de satén de Gladiador sañoso"] = {
238786,
},
["Conjunto: Armadura de seda de Gladiador sañoso"] = {
238788,
},
["Conjunto: Armadura de cuero de Gladiador sañoso"] = {
238790,
},
["Conjunto: Armadura de pellejo de dragón de Gladiador sañoso"] = {
238792,
},
["Conjunto: Armadura de anillas de Gladiador sañoso"] = {
238794,
},
["Conjunto: Armadura de cota guarnecida de Gladiador sañoso"] = {
238796,
},
["Conjunto: Conjunto escamado de Gladiador sañoso"] = {
238798,
},
["Conjunto: Conjunto de placas de tinieblas de Gladiador sañoso"] = {
238800,
},
["Conjunto: Conjunto de placas de Gladiador sañoso"] = {
238802,
},
["Conjunto: Armadura de tejido vil de Gladiador sanguinario"] = {
238804,
},
["Conjunto: Armadura de satén de Gladiador sanguinario"] = {
238806,
},
["Conjunto: Armadura de seda de Gladiador sanguinario"] = {
238808,
},
["Conjunto: Armadura de cuero de Gladiador sanguinario"] = {
238810,
},
["Conjunto: Armadura de pellejo de dragón de Gladiador sanguinario"] = {
238812,
},
["Conjunto: Armadura de anillas de Gladiador sanguinario"] = {
238814,
},
["Conjunto: Armadura de cota guarnecida de Gladiador sanguinario"] = {
238816,
},
["Conjunto: Conjunto escamado de Gladiador sanguinario"] = {
238818,
},
["Conjunto: Conjunto de placas de tinieblas de Gladiador sanguinario"] = {
238820,
},
["Conjunto: Conjunto de placas de Gladiador sanguinario"] = {
238822,
},
["Conjunto: Armadura de tejido vil de Gladiador colérico"] = {
238824,
},
["Conjunto: Armadura de satén de Gladiador colérico"] = {
238826,
},
["Conjunto: Armadura de seda de Gladiador colérico"] = {
238828,
},
["Conjunto: Armadura de cuero de Gladiador colérico"] = {
238830,
},
["Conjunto: Armadura de pellejo de dragón de Gladiador colérico"] = {
238832,
},
["Conjunto: Armadura de anillas de Gladiador colérico"] = {
238834,
},
["Conjunto: Armadura de cota guarnecida de Gladiador colérico"] = {
238836,
},
["Conjunto: Armadura escamada de Gladiador colérico"] = {
238838,
},
["Conjunto: Armadura de placas de tinieblas de Gladiador colérico"] = {
238840,
},
["Conjunto: Armadura de placas de Gladiador colérico"] = {
238842,
},
["Conjunto: Armadura de tejido vil de Gladiador incansable"] = {
238844,
},
["Conjunto: Armadura de satén de Gladiador incansable"] = {
238846,
},
["Conjunto: Armadura de seda de Gladiador incansable"] = {
238848,
},
["Conjunto: Armadura de cuero de Gladiador incansable"] = {
238850,
},
["Conjunto: Armadura de pellejo de dragón de Gladiador incansable"] = {
238852,
},
["Conjunto: Armadura de anillas de Gladiador incansable"] = {
238854,
},
["Conjunto: Armadura de cota guarnecida de Gladiador incansable"] = {
238856,
},
["Conjunto: Armadura escamada de Gladiador incansable"] = {
238858,
},
["Conjunto: Armadura de placas de tinieblas de Gladiador incansable"] = {
238860,
},
["Conjunto: Armadura de placas de Gladiador incansable"] = {
238862,
},
["Conjunto: Armadura de tejido vil de Gladiador furioso"] = {
238864,
},
["Conjunto: Armadura de satén de Gladiador furioso"] = {
238866,
},
["Conjunto: Armadura de seda de Gladiador furioso"] = {
238868,
},
["Conjunto: Armadura de cuero de Gladiador furioso"] = {
238870,
},
["Conjunto: Armadura de pellejo de dragón de Gladiador furioso"] = {
238872,
},
["Conjunto: Armadura de anillas de Gladiador furioso"] = {
238874,
},
["Conjunto: Armadura de cota guarnecida de Gladiador furioso"] = {
238876,
},
["Conjunto: Armadura escamada de Gladiador furioso"] = {
238878,
},
["Conjunto: Armadura de placas de tinieblas de Gladiador furioso"] = {
238880,
},
["Conjunto: Armadura de placas de Gladiador furioso"] = {
238882,
},
["Conjunto: Armadura de tejido vil de Gladiador mortal"] = {
238884,
},
["Conjunto: Armadura de satén de Gladiador mortal"] = {
238886,
},
["Conjunto: Armadura de seda de Gladiador mortal"] = {
238888,
},
["Conjunto: Armadura de cuero de Gladiador mortal"] = {
238890,
},
["Conjunto: Armadura de pellejo de dragón de Gladiador mortal"] = {
238892,
},
["Conjunto: Armadura de anillas de Gladiador mortal"] = {
238894,
},
["Conjunto: Armadura de cota guarnecida de Gladiador mortal"] = {
238896,
},
["Conjunto: Armadura escamada de Gladiador mortal"] = {
238898,
},
["Conjunto: Armadura de placas de tinieblas de Gladiador mortal"] = {
238900,
},
["Conjunto: Armadura de placas de Gladiador mortal"] = {
238902,
},
["Conjunto: Armadura de tejido vil de Gladiador odioso"] = {
238904,
},
["Conjunto: Armadura de satén de Gladiador odioso"] = {
238906,
},
["Conjunto: Armadura de seda de Gladiador odioso"] = {
238908,
},
["Conjunto: Armadura de cuero de Gladiador odioso"] = {
238910,
},
["Conjunto: Armadura de pellejo de dragón de Gladiador odioso"] = {
238912,
},
["Conjunto: Armadura de anillas de Gladiador odioso"] = {
238914,
},
["Conjunto: Armadura de cota guarnecida de Gladiador odioso"] = {
238916,
},
["Conjunto: Armadura escamada de Gladiador odioso"] = {
238918,
},
["Conjunto: Armadura de placas de tinieblas de Gladiador odioso"] = {
238920,
},
["Conjunto: Armadura de placas de Gladiador odioso"] = {
238922,
},
["Conjunto: Armadura de tejido vil de Gladiador indómito"] = {
238924,
},
["Conjunto: Armadura de satén de Gladiador indómito"] = {
238926,
},
["Conjunto: Armadura de seda de Gladiador indómito"] = {
238928,
},
["Conjunto: Armadura de cuero de Gladiador indómito"] = {
238930,
},
["Conjunto: Armadura de pellejo de dragón de Gladiador indómito"] = {
238932,
},
["Conjunto: Armadura de anillas de Gladiador indómito"] = {
238934,
},
["Conjunto: Armadura de cota guarnecida de Gladiador indómito"] = {
238936,
},
["Conjunto: Armadura escamada de Gladiador indómito"] = {
238938,
},
["Conjunto: Armadura de placas de tinieblas de Gladiador indómito"] = {
238940,
},
["Conjunto: Armadura de placas de Gladiador indómito"] = {
238942,
},
["Conjunto: Armadura de tejido vil de Gladiador brutal"] = {
238944,
},
["Conjunto: Armadura de satén de Gladiador brutal"] = {
238945,
},
["Conjunto: Armadura de seda de Gladiador brutal"] = {
238946,
},
["Conjunto: Armadura de cuero de Gladiador brutal"] = {
238947,
},
["Conjunto: Armadura de pellejo de dragón de Gladiador brutal"] = {
238948,
},
["Conjunto: Armadura de anillas de Gladiador brutal"] = {
238949,
},
["Conjunto: Armadura de cota guarnecida de Gladiador brutal"] = {
238950,
},
["Conjunto: Armadura escamada de Gladiador brutal"] = {
238951,
},
["Conjunto: Armadura de placas de tinieblas de Gladiador brutal"] = {
238952,
},
["Conjunto: Armadura de placas de Gladiador brutal"] = {
238953,
},
["Conjunto: Armadura de tejido vil de Gladiador vengativo"] = {
238954,
},
["Conjunto: Armadura de satén de Gladiador vengativo"] = {
238955,
},
["Conjunto: Armadura de seda de Gladiador vengativo"] = {
238956,
},
["Conjunto: Armadura de cuero de Gladiador vengativo"] = {
238957,
},
["Conjunto: Armadura de pellejo de dragón de Gladiador vengativo"] = {
238958,
},
["Conjunto: Armadura de anillas de Gladiador vengativo"] = {
238959,
},
["Conjunto: Armadura de cota guarnecida de Gladiador vengativo"] = {
238960,
},
["Conjunto: Armadura escamada de Gladiador vengativo"] = {
238961,
},
["Conjunto: Armadura de placas de tinieblas de Gladiador vengativo"] = {
238962,
},
["Conjunto: Armadura de placas de Gladiador vengativo"] = {
238963,
},
["Conjunto: Armadura de tejido vil de Gladiador despiadado"] = {
238964,
},
["Conjunto: Armadura de satén de Gladiador despiadado"] = {
238965,
},
["Conjunto: Armadura de seda de Gladiador despiadado"] = {
238966,
},
["Conjunto: Armadura de cuero de Gladiador despiadado"] = {
238967,
},
["Conjunto: Armadura de pellejo de dragón de Gladiador despiadado"] = {
238968,
},
["Conjunto: Armadura de anillas de Gladiador despiadado"] = {
238969,
},
["Conjunto: Armadura de cota guarnecida de Gladiador despiadado"] = {
238970,
},
["Conjunto: Armadura escamada de Gladiador despiadado"] = {
238971,
},
["Conjunto: Armadura de placas de tinieblas de Gladiador despiadado"] = {
238972,
},
["Conjunto: Armadura de placas de Gladiador despiadado"] = {
238973,
},
["Conjunto: Armadura de tejido vil de Gladiador"] = {
238974,
},
["Conjunto: Armadura de satén de Gladiador"] = {
238975,
},
["Conjunto: Armadura de seda de Gladiador"] = {
238976,
},
["Conjunto: Armadura de cuero de Gladiador"] = {
238977,
},
["Conjunto: Armadura de pellejo de dragón de Gladiador"] = {
238978,
},
["Conjunto: Armadura de anillas de Gladiador"] = {
238979,
},
["Armadura de cota guarnecida de Gladiador"] = {
238980,
},
["Conjunto: Armadura escamada de Gladiador"] = {
238981,
},
["Conjunto: Armadura de placas de tinieblas de Gladiador"] = {
238982,
},
["Conjunto: Armadura de placas de Gladiador"] = {
238983,
},
["Engranaje bélico templeluz"] = {
239013,
},
["Arsenal: Armas de Gladiador"] = {
239038,
},
["Arsenal: Armas de Gladiador despiadado"] = {
239039,
},
["Arsenal: Armas de Gladiador vengativo"] = {
239040,
},
["Arsenal: Armas de Gladiador brutal"] = {
239041,
},
["Arsenal: Armas de Gladiador salvaje"] = {
239043,
},
["Krolusko de obsidiana"] = {
239049,
},
["Extracción"] = {
239181,
239183,
239195,
407051,
407054,
},
["Descoser"] = {
239184,
239186,
},
["Teñir"] = {
239185,
},
["Pulido"] = {
239188,
},
["Desensamblaje"] = {
239190,
239194,
303378,
304000,
},
["Forja de martillos"] = {
239191,
239192,
239193,
},
["Aceitado"] = {
239196,
},
["Volver a coser"] = {
239197,
},
["Refugio eterno de la centinela"] = {
241331,
},
["Percha de la vigilancia"] = {
241332,
},
["Valor inalterable de Rethu"] = {
241330,
},
["Invocar Guía de visión"] = {
239466,
},
["Libera tu espíritu"] = {
239475,
},
["Ingredientes preparados"] = {
239550,
},
["Tanque de guerra qiraji azul"] = {
239766,
},
["Tanque de guerra qiraji rojo"] = {
239767,
},
["Alas de murciélago vil raídas"] = {
239826,
},
["Garrocha hozen"] = {
239905,
},
["Aliento de escarcha"] = {
261558,
},
["Insignia de la Tribu de Altamontaña"] = {
240035,
},
["Insignia de Legión caída"] = {
240039,
1249740,
},
["Huesos"] = {
240064,
},
["Crear tejido de estrellas y paño de las sombras."] = {
240094,
},
["Portal de dominación"] = {
240123,
},
["Curación de heridas"] = {
240165,
},
["Ping"] = {
294447,
},
["Crear Pellejoanciano tocado por fuego fatuo"] = {
240220,
},
["Capturar búho"] = {
240257,
},
["Orbe de la tentadora vil"] = {
240268,
},
["Grimorio del súcubo sombrío"] = {
240271,
240272,
},
["Espíritu capturado del Patriarca de los búhos"] = {
240284,
},
["Portal de dominación mayor"] = {
240297,
},
["Invocar Than'otalion"] = {
240298,
},
["Portal de Tormenta de fuego"] = {
240299,
},
["Portal de Tormenta de fuego mayor"] = {
240300,
},
["Invocar a Skulguloth"] = {
240301,
},
["Portal de Carnicería"] = {
240302,
},
["Portal de Carnicería mayor"] = {
240303,
},
["Invocar al General Xillious"] = {
240304,
},
["Portal de Bestia de guerra"] = {
240305,
},
["Portal de Bestia de guerra mayor"] = {
240306,
},
["Invocar a An'thyna"] = {
240307,
},
["Portal de Ingeniería"] = {
240308,
},
["Portal de Ingeniería mayor"] = {
240309,
},
["Invocar Desintegrador vil"] = {
240310,
},
["Portal de Tormento"] = {
240311,
},
["Portal de Tormento mayor"] = {
240312,
},
["Invocar a Illisthyndria"] = {
240313,
},
["Crear Martillo de los héroes olvidados"] = {
240353,
},
["Crear escamadora primordial"] = {
240386,
},
["Puro brillo"] = {
245987,
},
["Crear hombreras"] = {
240416,
242863,
252893,
254637,
254638,
254639,
254773,
469456,
},
["Crear collar"] = {
240419,
242861,
252894,
254784,
400690,
421772,
},
["Identificar legendario"] = {
240485,
240487,
240508,
240509,
240510,
240511,
240512,
240513,
240514,
240515,
240516,
240518,
},
["Explosión de escarcha"] = {
304640,
308690,
},
["Grisgrís de Maloliente"] = {
240713,
},
["Pechera del ineludible"] = {
240716,
},
["Guantes del ineludible"] = {
240717,
},
["Yelmo del ineludible"] = {
240718,
},
["Leotardos del ineludible"] = {
240719,
},
["Sobrehombros del ineludible"] = {
240720,
},
["Capa del ineludible"] = {
240721,
},
["Ban-Fu, vástago de Ban-Lu"] = {
240794,
},
["Corcho encantado"] = {
240800,
},
["Testa demoníaca"] = {
240801,
},
["Tótem flotante"] = {
240802,
},
["Yelmo de madera tallado"] = {
240803,
},
["Réplica de góndola"] = {
240804,
},
["Rostro del bosque"] = {
240806,
},
["Aplicador de mayal"] = {
240856,
240863,
},
["Crear mejora de armadura"] = {
240860,
},
["Crecimiento vil"] = {
240924,
},
["Remanente arcano de Falanaar"] = {
241232,
},
["La Dicotomía nocturna"] = {
241334,
},
["7.2 Broken Shore - Buildings - Command Center - Buff - Follower Token - Tracking Quest"] = {
241421,
},
["¡Hacia Argus!"] = {
241454,
},
["Arsenal: Armas de Gladiador cataclísmico"] = {
241527,
},
["Arsenal: Armas de Gladiador mortal"] = {
241528,
},
["Arsenal: Armas de Gladiador furioso"] = {
241529,
},
["Arsenal: Armas de Gladiador odioso"] = {
241530,
},
["Arsenal: Armas de Gladiador incansable"] = {
241531,
},
["Arsenal: Armas de Gladiador implacable"] = {
241532,
},
["Arsenal: Armas de Gladiador sañoso"] = {
241533,
},
["Arsenal: Armas de Gladiador colérico"] = {
241534,
},
["Absorber conocimiento antiguo"] = {
241567,
},
["Piedra de agua"] = {
241710,
},
["Bendición de la luz"] = {
241712,
},
["Usando simulador de invasión de la Legión"] = {
241968,
},
["Antorcha de cremación"] = {
241992,
250353,
},
["Hijo de Skum"] = {
242047,
},
["Apertura"] = {
242317,
242318,
242319,
242320,
242321,
242322,
243126,
243127,
243128,
243131,
243132,
243133,
243134,
243135,
246755,
246756,
246757,
246758,
246759,
246760,
246761,
246762,
249084,
249085,
249086,
249087,
249088,
249090,
249091,
252080,
253747,
253748,
254385,
254386,
257630,
257631,
257632,
257633,
257634,
257635,
257636,
257637,
257638,
257639,
},
["7.2 Follower Equipment - All - Legendary - Order Hall Resources Artifact Power"] = {
242121,
},
["7.2 Follower Equipment - All - Legendary - Success Chance Bonus vs Hazard"] = {
242122,
},
["7.2 Follower Equipment - All - Legendary - Success Chance Bonus vs Minions"] = {
242123,
},
["7.2 Follower Equipment - All - Legendary - Success Chance Bonus vs Spells"] = {
242124,
},
["7.2 Follower Equipment - All - Legendary - Success Chance Mission Duration"] = {
242125,
},
["7.2 Follower Equipment - All - Legendary - World Quest Gold Artifact Power"] = {
242126,
},
["7.2 Follower Equipment - All - Legendary - World Quest Gold Order Hall Resources"] = {
242128,
},
["7.2 Follower Equipment - Warrior - Purple - Troop Affinity C"] = {
242131,
},
["7.2 Follower Equipment - Warlock - Purple - Troop Affinity C"] = {
242132,
},
["7.2 Follower Equipment - Shaman - Purple - Troop Affinity C"] = {
242133,
},
["7.2 Follower Equipment - Rogue - Purple - Troop Affinity C"] = {
242134,
},
["7.2 Follower Equipment - Priest - Purple - Troop Affinity C"] = {
242135,
},
["7.2 Follower Equipment - Paladin - Purple - Troop Affinity C"] = {
242136,
},
["7.2 Follower Equipment - Monk - Purple - Troop Affinity C"] = {
242137,
},
["7.2 Follower Equipment - Mage - Purple - Troop Affinity C"] = {
242138,
},
["7.2 Follower Equipment - Hunter - Purple - Troop Affinity C"] = {
242139,
},
["7.2 Follower Equipment - Druid - Purple - Troop Affinity C"] = {
242140,
},
["7.2 Follower Equipment - Demon Hunter - Purple - Troop Affinity C"] = {
242141,
},
["7.2 Follower Equipment - Death Knight - Purple - Troop Affinity C"] = {
242142,
},
["_JKL - Prueba de movimiento - Vigía"] = {
242150,
},
["Afinidad híbrida"] = {
242155,
},
["Piel infernal"] = {
242207,
},
["Cenizas infernales"] = {
242215,
},
["Zancarruinas azabache"] = {
242305,
},
["Conciencia culpable"] = {
242325,
},
["Conjunto: Conjunto de placas de tinieblas de Gladiador cruel de élite"] = {
242408,
242409,
},
["Conjunto: Conjunto de placas de tinieblas de Gladiador cruel"] = {
242410,
242411,
},
["Conjunto: Armadura de piel vil de Gladiador cruel de élite"] = {
242412,
242413,
},
["Conjunto: Armadura de piel vil de Gladiador cruel"] = {
242414,
242415,
},
["Conjunto: Armadura de pellejo de dragón de Gladiador cruel de élite"] = {
242416,
242417,
},
["Conjunto: Armadura de pellejo de dragón de Gladiador cruel"] = {
242418,
242419,
},
["Conjunto: Armadura de anillas de Gladiador cruel de élite"] = {
242420,
242421,
},
["Conjunto: Armadura de anillas de Gladiador cruel"] = {
242422,
242423,
},
["Conjunto: Armadura de seda de Gladiador cruel de élite"] = {
242424,
242425,
},
["Conjunto: Armadura de seda de Gladiador cruel"] = {
242426,
242427,
},
["Conjunto: Armadura de piel de hierro de Gladiador cruel de élite"] = {
242428,
242429,
},
["Conjunto: Armadura de piel de hierro de Gladiador cruel"] = {
242430,
242431,
},
["Conjunto: Conjunto escamado de Gladiador cruel de élite"] = {
242432,
242433,
},
["Conjunto: Conjunto escamado de Gladiador cruel"] = {
242434,
242435,
},
["Conjunto: Armadura de satén de Gladiador cruel de élite"] = {
242436,
242437,
},
["Conjunto: Armadura de satén de Gladiador cruel"] = {
242438,
242439,
},
["Conjunto: Armadura de cuero de Gladiador cruel de élite"] = {
242440,
242441,
},
["Conjunto: Armadura de cuero de Gladiador cruel"] = {
242442,
242443,
},
["Conjunto: Armadura de cota guarnecida de Gladiador cruel de élite"] = {
242444,
242445,
},
["Conjunto: Armadura de cota guarnecida de Gladiador cruel"] = {
242446,
242447,
},
["Conjunto: Armadura de tejido vil de Gladiador cruel de élite"] = {
242448,
242449,
},
["Conjunto: Armadura de tejido vil de Gladiador cruel"] = {
242450,
242451,
},
["Conjunto: Conjunto de placas de Gladiador cruel de élite"] = {
242452,
242453,
},
["Conjunto: Conjunto de placas de Gladiador cruel"] = {
242454,
242455,
},
["Abrazo del océano"] = {
242459,
},
["Galleta de animal"] = {
242473,
},
["Toxina incesante"] = {
242497,
},
["Conjunto: Conjunto de placas de tinieblas de Combatiente cruel"] = {
242498,
242499,
},
["Conjunto: Armadura de piel vil de Combatiente cruel"] = {
242500,
242501,
},
["Conjunto: Armadura de pellejo de dragón de Combatiente cruel"] = {
242502,
242503,
},
["Conjunto: Armadura de anillas de Combatiente cruel"] = {
242504,
242505,
},
["Conjunto: Armadura de seda de Combatiente cruel"] = {
242506,
242507,
},
["Conjunto: Armadura de piel de hierro de Combatiente cruel"] = {
242508,
242509,
},
["Conjunto: Conjunto escamado de Combatiente cruel"] = {
242510,
242511,
},
["Conjunto: Armadura de satén de Combatiente cruel"] = {
242512,
242513,
},
["Conjunto: Armadura de cuero de Combatiente cruel"] = {
242514,
242515,
},
["Conjunto: Armadura de cota guarnecida de Combatiente cruel"] = {
242516,
242517,
},
["Conjunto: Armadura de tejido vil de Combatiente cruel"] = {
242518,
242519,
},
["Conjunto: Conjunto de placas de Combatiente cruel"] = {
242520,
242521,
},
["Terror de las profundidades"] = {
242524,
1234398,
1234399,
1234400,
1234401,
},
["Rescatar cachorros"] = {
242727,
},
["Hambre interminable"] = {
242536,
},
["Mezcla del vacío"] = {
242538,
},
["Cáliz de luz de luna"] = {
242541,
},
["Foco vil"] = {
242551,
},
["Tormenta de guja umbría"] = {
242553,
242561,
364271,
},
["Trasmutación de mundo parcial"] = {
242569,
},
["Búho espectral"] = {
242570,
},
["Escupefuego"] = {
373272,
397625,
397626,
397627,
},
["Cúmulo del vacío"] = {
242598,
242627,
},
["Insignia superior de Legión caída"] = {
242603,
},
["Vigor demoníaco"] = {
242611,
},
["Gracia de los creadores"] = {
242616,
},
["Matriz purificadora"] = {
242619,
},
["Mano guía"] = {
242622,
248747,
},
["Astucia del falsario"] = {
242628,
242629,
},
["Disipación de manifestación"] = {
242689,
},
["Ilusión: Tiranía demoníaca"] = {
242806,
},
["Vetecuerno de Altamontaña"] = {
242874,
},
["Corresueños salvaje"] = {
242875,
},
["Hipogrifo alanube"] = {
242881,
},
["Alatormenta valarjar"] = {
242882,
},
["Zorro de guerra feroz"] = {
242896,
242897,
},
["Esporas descarriadas"] = {
242916,
},
["Disfrazado"] = {
397488,
},
["Plato volador mágico"] = {
242975,
},
["Gusano mental del acertijo"] = {
243025,
},
["Caparazón endurecido por la sal"] = {
243055,
},
["Murciélago vil huérfano"] = {
243136,
},
["Disfraz de Celadora"] = {
243139,
},
["Dragón de tormenta del Gladiador demoníaco"] = {
243201,
},
["Piedra lunar creciente"] = {
243208,
},
["Barredor saqueado"] = {
243209,
},
["Elixir de matanza de demonios eximia"] = {
243227,
},
["Estandarte de Legión caída"] = {
243240,
},
["Fragmento dimensional extraño"] = {
243246,
},
["Invocar barril de parches de ojo"] = {
243248,
},
["Piedra de fatalidad"] = {
243265,
},
["13.º aniversario de WoW"] = {
243305,
},
["Disfraz de trogg"] = {
243317,
281298,
},
["Disfraz de Jabaespín"] = {
243319,
},
["Disfraz de yeti mecánico tranquilo"] = {
243321,
},
["Afilar arma"] = {
322749,
322762,
},
["Arrojar ficha"] = {
243325,
},
["Arenga de guerra"] = {
243327,
},
["Portal: Mando de Vanguardia"] = {
243338,
},
["Faro de ataque"] = {
243345,
243350,
243351,
243352,
243353,
},
["Arsenal: Armamentos de la Espada de ébano"] = {
243366,
},
["Arsenal: Armamentos de la Mano de plata"] = {
243367,
},
["Hechizo de prueba 1"] = {
243394,
},
["Invocar prole de cuernoatroz"] = {
274348,
},
["Cazaestrellas radiante"] = {
243512,
},
["Ur'zul encadenado"] = {
243651,
},
["Maligno vil"] = {
243652,
},
["Ángeles"] = {
243677,
},
["Entender lechúcico lunar"] = {
243697,
},
["Arsenal: Las gujas de guerra de Azzinoth"] = {
243721,
},
["Buscavenas saltador"] = {
243795,
},
["Resistencia a la naturaleza"] = {
243815,
},
["Alimentando..."] = {
243833,
},
["Sabiduría de las eras"] = {
243877,
},
["Larva de espantácaro"] = {
243902,
},
["REUSE ME"] = {
307198,
},
["Corrupción artera"] = {
243941,
},
["Tomo de cordura quebrantada"] = {
243952,
250998,
},
["Un pirata temible"] = {
243955,
},
["Medallón Furia abrasadora"] = {
243988,
},
["Demoledor empíreo"] = {
243994,
},
["Calming Wave Override"] = {
243997,
},
["Varas de baile verdes"] = {
244014,
},
["Varas de baile púrpuras"] = {
244015,
},
["Guiapétrea del Profeta"] = {
244018,
},
["Colmillo oscuro esmeralda"] = {
244034,
},
["Crear equipo"] = {
244052,
285433,
},
["Locura del Traidor"] = {
244066,
},
["Recuerdo de Tyrande"] = {
244134,
},
["Incursión aérea"] = {
244174,
},
["Alimentar a prole de lechúcico lunar"] = {
244188,
},
["Conjunto: Armadura de placas de tinieblas de Gladiador fiero de élite"] = {
244210,
244211,
},
["Conjunto: Armadura de placas de tinieblas de Combatiente fiero"] = {
244212,
244213,
},
["Conjunto: Armadura de placas de tinieblas de Gladiador fiero"] = {
244214,
244215,
},
["Conjunto: Armadura de piel vil de Gladiador fiero de élite"] = {
244216,
244217,
},
["Conjunto: Armadura de piel vil de Combatiente fiero"] = {
244218,
244219,
},
["Conjunto: Armadura de piel vil de Gladiador fiero"] = {
244220,
244221,
},
["Conjunto: Armadura de pellejo de dragón de Gladiador fiero de élite"] = {
244222,
244223,
},
["Conjunto: Armadura de pellejo de dragón de Combatiente fiero"] = {
244224,
244225,
},
["Conjunto: Armadura de pellejo de dragón de Gladiador fiero"] = {
244226,
244227,
},
["Conjunto: Armadura de anillas de Gladiador fiero de élite"] = {
244228,
244229,
},
["Conjunto: Armadura de anillas de Combatiente fiero"] = {
244230,
244231,
},
["Conjunto: Armadura de anillas de Gladiador fiero"] = {
244232,
244233,
},
["Conjunto: Armadura de seda de Gladiador fiero de élite"] = {
244234,
244235,
},
["Conjunto: Armadura de seda de Combatiente fiero"] = {
244236,
244237,
},
["Conjunto: Armadura de seda de Gladiador fiero"] = {
244238,
244239,
},
["Conjunto: Armadura de piel de hierro de Gladiador fiero de élite"] = {
244240,
244241,
},
["Conjunto: Armadura de piel de hierro de Combatiente fiero"] = {
244242,
244243,
},
["Conjunto: Armadura de piel de hierro de Gladiador fiero"] = {
244244,
244245,
},
["Conjunto: Armadura escamada de Gladiador fiero de élite"] = {
244246,
244247,
},
["Conjunto: Armadura escamada de Combatiente fiero"] = {
244248,
244249,
},
["Conjunto: Armadura escamada de Gladiador fiero"] = {
244250,
244251,
},
["Conjunto: Armadura de satén de Gladiador fiero de élite"] = {
244252,
244253,
},
["Conjunto: Armadura de satén de Combatiente fiero"] = {
244254,
244255,
},
["Conjunto: Armadura de satén de Gladiador fiero"] = {
244256,
244257,
},
["Conjunto: Armadura de cuero de Combatiente fiero"] = {
244258,
244259,
},
["Conjunto: Armadura de cuero de Gladiador fiero de élite"] = {
244260,
244261,
},
["Conjunto: Armadura de cuero de Gladiador fiero"] = {
244262,
244263,
},
["Conjunto: Armadura de cota guarnecida de Gladiador fiero de élite"] = {
244264,
244265,
},
["Conjunto: Armadura de cota guarnecida de Combatiente fiero"] = {
244266,
244267,
},
["Conjunto: Armadura de cota guarnecida de Gladiador fiero"] = {
244268,
244269,
},
["Conjunto: Armadura de tejido vil de Gladiador fiero de élite"] = {
244270,
244271,
},
["Conjunto: Armadura de tejido vil de Combatiente fiero"] = {
244272,
244273,
},
["Conjunto: Armadura de tejido vil de Gladiador fiero"] = {
244274,
244275,
},
["Conjunto: Armadura de placas de Combatiente fiero"] = {
244276,
244279,
},
["Conjunto: Armadura de placas de Gladiador fiero de élite"] = {
244277,
244278,
},
["Conjunto: Armadura de placas de Gladiador fiero"] = {
244280,
244281,
},
["Inquebrantable"] = {
244292,
},
["Conceder recursos de la orden (4000)"] = {
244301,
},
["Inspeccionar"] = {
1245439,
1246358,
},
["Arrojar juguete"] = {
296983,
},
["Minicañón"] = {
244345,
},
["Bendición de Karabor"] = {
244381,
},
["Tricorno"] = {
244440,
},
["Segamascotas 50"] = {
244466,
},
["Antídoto de beso de luna"] = {
244493,
244495,
244496,
},
["Q: 47248 Chipped Urn"] = {
244566,
},
["Q: 47248 Weathered"] = {
244567,
},
["Aplicar bálsamo"] = {
244636,
1226636,
},
["P'terrorala espectral"] = {
244712,
},
["TBC Timewalking RAID Marker"] = {
244735,
},
["Cáscara resbalosa"] = {
245012,
},
["Alma de la Hoja de las sombras"] = {
245011,
247509,
},
["Fuego fulminante"] = {
353513,
},
["Llamado de las sombras"] = {
331993,
},
["Portal: Templo Oscuro"] = {
245173,
},
["Liberación de espíritu"] = {
245096,
},
["Q: 47248 Battered"] = {
245214,
},
["Q: 47248 Broken Urn"] = {
245217,
},
["Q: 47248 Dusty Urn"] = {
245220,
},
["Q: 47248 Waterlogged"] = {
245223,
},
["Ligar al alma - Gee'dae"] = {
245233,
},
["Q: 47248 Ancient Urn"] = {
245313,
},
["Bomba de fuego"] = {
314806,
},
["Desesperación creciente"] = {
336182,
},
["Recoger alebrilla"] = {
246096,
},
["Señal de nave"] = {
245437,
},
["Máscara espiritual"] = {
245469,
},
["Forjar cristal de almas"] = {
245537,
},
["Monedas de aire"] = {
245616,
},
["Conjunto: Atavío grabado con maná"] = {
245680,
},
["Conjunto: Atuendo del merodeador obsidiana"] = {
245683,
},
["Conjunto: Armadura de Der'izu"] = {
245684,
},
["Conjunto: Placa de batalla recta"] = {
245685,
},
["¡A la moda!"] = {
245686,
},
["Barrera arcana"] = {
378019,
},
["Cazacielos de Ventormenta"] = {
245723,
},
["Interceptor de Orgrimmar"] = {
245725,
},
["Emergencia de moda."] = {
245730,
},
["Tentempiés de Nomi"] = {
245760,
},
["Pergamino del clamavacío"] = {
245805,
},
["Atrapapesadillas"] = {
245863,
245865,
},
["Disipar ilusión"] = {
351205,
},
["Brillo resplandeciente"] = {
245988,
},
["Aplicando bálsamo"] = {
246085,
376906,
},
["Ancla de laja vil"] = {
246098,
247700,
},
["Visiones de los Colmilloáureo"] = {
263442,
},
["Notas mortales resonantes"] = {
246193,
},
["Eco de presentación"] = {
246216,
},
["Barritas luminosas púrpuras"] = {
246228,
},
["Barritas luminosas verdes"] = {
246229,
},
["Disfraz exquisito de Xavius"] = {
246237,
},
["Disfraz de cola de caballo"] = {
246241,
},
["Disfraz de cabeza de caballo"] = {
246242,
},
["Acercar grog"] = {
246282,
},
["Hearthstación"] = {
246289,
246351,
},
["Barritas luminosas eternas"] = {
246327,
},
["Página del diario de Rakera"] = {
246378,
},
["Conjunto de armas de juguete"] = {
246407,
246413,
},
["Vínculo de corazón vil"] = {
248011,
},
["El regalo perfecto"] = {
246422,
},
["Lanzar palillo"] = {
246438,
},
["Invocar Reflejo aterrador"] = {
246461,
},
["Reflejos aterradores"] = {
246466,
},
["Música"] = {
246479,
246750,
246767,
},
["Componente de alquimia experimental"] = {
246551,
},
["Cápsula de absorción de electricidad"] = {
246554,
},
["Explosivos militares"] = {
246556,
},
["Sentencia de la Luz"] = {
247427,
},
["Un trago fuerte"] = {
246710,
},
["Paquete propulsor de Cora"] = {
246716,
},
["Lanzamiento de esfera"] = {
246809,
363403,
},
["Reputación con Cromi"] = {
246819,
246827,
246828,
},
["Colmillos del vuelo bronce"] = {
246830,
},
["Pellejo del vuelo bronce"] = {
246831,
},
["Alas del vuelo bronce"] = {
246832,
},
["Robo de tiempo"] = {
246834,
247006,
247007,
},
["Favor del vuelo bronce"] = {
246835,
},
["Glifo de fragmentos levitantes"] = {
246984,
},
["Glifo de fragmentos ardientes"] = {
246982,
},
["Fragmentos ardientes"] = {
246981,
},
["Fragmentos levitantes"] = {
246983,
},
["Glifo de fragmentos tocados por energía vil"] = {
246999,
},
["Fragmentos tocados por energía vil"] = {
246998,
},
["Faro de azufre"] = {
247063,
},
["Marmota escurridiza"] = {
247123,
},
["Obtener llave"] = {
247151,
},
["Obtener faro"] = {
247152,
},
["Obtener piedra lunar"] = {
247153,
},
["Obtener documentos"] = {
247154,
},
["Máscara de mandíbula partida de Testañublo"] = {
247219,
},
["Máscara punk de Testañublo"] = {
247220,
},
["Máscara de Romero de Testañublo"] = {
247221,
},
["Máscara eléctrica de apicultor de Testañublo"] = {
247222,
},
["Máscara de sonrisa siniestra de Testañublo"] = {
247223,
},
["Máscara de heridas infestadas de Testañublo"] = {
247224,
},
["Máscara de Devlynn Estigia"] = {
247225,
},
["Punto de presión"] = {
278577,
},
["Abriendo..."] = {
382212,
},
["Pesadilla en vigilia"] = {
247402,
},
["Dirigible de la Luna Negra"] = {
247448,
},
["Mono minero"] = {
247452,
},
["Rata de madriguera"] = {
247474,
},
["Alma del Archidruida"] = {
247503,
247505,
247506,
247507,
247508,
},
["Alma del Señor de la muerte"] = {
247518,
247523,
247524,
247525,
},
["Alma del Destripador"] = {
247520,
247521,
247786,
},
["Alma del Maestro de caza"] = {
247529,
247530,
247531,
247533,
},
["Alma del Archimago"] = {
247553,
247554,
247555,
247556,
},
["Alma del Gran maestro"] = {
247558,
247559,
247560,
247561,
},
["Alma del Alto señor"] = {
247566,
247578,
247579,
247580,
},
["Alma del Sumo sacerdote"] = {
247591,
247593,
247594,
247595,
},
["Alma del Clarividente"] = {
247598,
247600,
247601,
247602,
},
["Alma del Señor abisal"] = {
247603,
247605,
247607,
247608,
},
["Alma del Señor de la batalla"] = {
247610,
247611,
247612,
247618,
},
["Runa vantus: Antorus, el Trono ardiente"] = {
247614,
247615,
247616,
247617,
},
["Elixir sangreluz"] = {
247619,
247620,
247622,
247625,
},
["Conjunto: Galas del cronoaugur"] = {
247627,
},
["Conjunto: Vestimentas de falla temporal"] = {
247628,
},
["Conjunto: Malla del centinela de Época"] = {
247629,
},
["Conjunto: Placa del celador del tiempo"] = {
247630,
},
["Disfraz de Aspafresno"] = {
247642,
247648,
},
["Lágrimas de los Naaru"] = {
247686,
247688,
247690,
247691,
},
["Piedra de alquimista astral"] = {
247694,
247695,
247696,
},
["Transmutar: Sargerita primigenia"] = {
247701,
},
["Coraza de empírium"] = {
247710,
247713,
247714,
},
["Zapatillas de reducción gravitacional"] = {
247717,
247732,
},
["Generador de agujero de gusano: Argus"] = {
247744,
},
["Corona cósmica de empírium"] = {
247751,
247754,
247755,
},
["Corona de las profundidades de empírium"] = {
247756,
247757,
247758,
},
["Prospección en masa de empírium"] = {
247761,
},
["Corona elemental de empírium"] = {
247762,
247763,
247764,
},
["Corona titánica de empírium"] = {
247765,
247766,
247767,
},
["Quemirina intensa mortal"] = {
247771,
},
["Luzfena de aceleración"] = {
247772,
},
["Argulita magistral"] = {
247773,
},
["Labradorita versátil"] = {
247774,
},
["Guardahombros malignos"] = {
247800,
247801,
247802,
},
["Bufas malignas"] = {
247803,
247804,
247805,
},
["Calzones de tejido de luz"] = {
247807,
247808,
247809,
},
["Moler gloria astral en masa"] = {
247861,
},
["Armar receta de cocina"] = {
247875,
},
["Trampa de cangrejo"] = {
247876,
},
["Gargantilla revestida con maná"] = {
248012,
},
["Cadena de maná destellante"] = {
248013,
},
["Cadena de preocupaciones forjada en maná"] = {
248014,
},
["Trenza de maná elegante"] = {
248015,
},
["Guardapelo de recuerdos mágicos"] = {
248016,
},
["Cronómetro sutil"] = {
248017,
},
["Carta managráfica"] = {
248018,
},
["Invocar protocría de bronce"] = {
248025,
},
["Corazón abrasador"] = {
248029,
},
["Canción camaleónica"] = {
248034,
},
["Portal sin destino"] = {
248035,
},
["Fuego en las profundidades"] = {
248036,
},
["Halo interior"] = {
248037,
},
["Último suspiro de Cerveza de trueno"] = {
248044,
},
["Corrupción del Cazador de almas"] = {
248066,
},
["Teoría del caos"] = {
248072,
337551,
},
["Abrazo del olvido"] = {
248074,
},
["Ornato de behemoth"] = {
248081,
},
["Lengua pársel"] = {
248084,
},
["Celeridad de los Brisaveloz"] = {
248087,
281297,
},
["Capa del depredador invisible"] = {
248089,
},
["Tromba arcana activa Orbe arcano"] = {
248098,
},
["Núcleo infernal contenido"] = {
248099,
},
["Fragmentos rotos de Sindragosa"] = {
248100,
},
["Viento incesante"] = {
248101,
281452,
},
["Pilares de la luz recóndita"] = {
248102,
281291,
},
["Expurgación del Inquisidor Escarlata"] = {
248103,
},
["La corona vacía"] = {
248106,
281492,
},
["Maldición de la inquietud"] = {
248107,
281493,
},
["El muerto primigenio"] = {
248110,
},
["Cosechador maestro"] = {
248113,
},
["Espejos de sangre de Ararat"] = {
248117,
},
["El ojo de la gran tormenta"] = {
248118,
},
["Rabiosos valarjar"] = {
248120,
},
["Invocar acechacrestas"] = {
248136,
},
["Luz de luna radiante"] = {
248163,
},
["Fuerza de magma"] = {
248168,
470647,
},
["Garra humeante"] = {
248171,
},
["Cuchillo carnicero de colmillo de draco"] = {
248173,
},
["Pergamino de Inferno"] = {
248193,
},
["Destripapiedras"] = {
248198,
},
["Embate demoníaco"] = {
248199,
},
["Anillo de gran poder"] = {
248200,
470627,
},
["Armas del maestro de canes"] = {
248218,
470629,
},
["Corazón del vacío"] = {
248296,
},
["Plataforma de salto"] = {
361937,
},
["Invocar Draco bronce eterno"] = {
248240,
},
["Tragafuego"] = {
248256,
},
["Puñosangre"] = {
248257,
470637,
},
["Casco de camarero"] = {
248260,
470631,
},
["Espetadora forjacráneos"] = {
248262,
},
["Kris de Zul'Serak"] = {
248264,
},
["La mano cruel de Timmy"] = {
248265,
},
["Puño de los malditos"] = {
248266,
},
["Guadaña espectral"] = {
248267,
345739,
},
["Hoja de los desdichados"] = {
248269,
},
["Invocar engranaje bélico templeluz"] = {
250436,
},
["Martillo de fuego de Galgann"] = {
248274,
},
["Escupeveneno"] = {
248276,
},
["Faca gancho"] = {
248277,
},
["La dama de alabastro"] = {
248295,
},
["Talismán del profeta"] = {
248345,
252295,
},
["Establecer nivel de objeto"] = {
248384,
248385,
248386,
248387,
254483,
},
["Fuegos artificiales festivos"] = {
308211,
},
["Pergamino de ilusión"] = {
248495,
},
["Forma de Gral"] = {
248527,
},
["Canción de los mares"] = {
289971,
1249457,
},
["Embozo de ecos arcanos"] = {
248779,
},
["Invocar la Luz"] = {
248851,
},
["Prototipo de zapatillas de reducción gravitacional - Cubierta"] = {
248872,
},
["Poción de potenciación"] = {
248921,
},
["Aceite para curtido de Enstraa"] = {
248914,
},
["Tropa de Argus - Reclutar quiebrevil"] = {
248970,
},
["Tropa de Argus - Reclutar vaciotábido"] = {
248972,
},
["Tropa de Argus - Reclutar Ejército de la Luz"] = {
248974,
},
["Disipación débil"] = {
249115,
},
["Mícronax"] = {
249870,
},
["Embeleso contrahechizo"] = {
250023,
},
["Arsenal: Armas de los Templeluz"] = {
250032,
},
["Corredor de bala de cañón"] = {
250091,
},
["Libro de los Muertos"] = {
250092,
},
["Toque de Krag'wa"] = {
250127,
},
["Granada de azerita"] = {
282553,
282894,
383675,
},
["Reparando"] = {
250209,
333690,
363809,
404322,
},
["Pergamino de ilusión: Bribón"] = {
250337,
},
["Marcar misión"] = {
431124,
431126,
431127,
},
["7.3 Follower Equipment - Argus - Felbroken - More Than 16"] = {
250401,
},
["7.3 Follower Equipment - Argus - Felbroken - All Missions"] = {
250402,
},
["7.3 Follower Equipment - Argus - Felbroken - Hazards"] = {
250403,
},
["7.3 Follower Equipment - Argus - Voidscarred - Less Than 16"] = {
250405,
},
["7.3 Follower Equipment - Argus - Voidscarred - Mission Duration"] = {
250406,
},
["7.3 Follower Equipment - Argus - Voidscarred - Spells"] = {
250407,
},
["7.3 Follower Equipment - Argus - Lightforged - Less Than 16"] = {
250408,
},
["7.3 Follower Equipment - Argus - Lightforged - More Than 16"] = {
250409,
},
["7.3 Follower Equipment - Argus - Lightforged - All Missions"] = {
250410,
},
["7.3 Follower Equipment - Argus - Lightforged - Mission Duration"] = {
250413,
},
["7.3 Follower Equipment - Argus - Lightforged - Minions"] = {
250414,
},
["7.3 Follower Equipment - Argus - Legendary - Success/Duration"] = {
250415,
},
["7.3 Follower Equipment - Argus - Legendary - Less Than 16/Minion"] = {
250416,
},
["7.3 Follower Equipment - Argus - Legendary - Less Than 16/Spell"] = {
250417,
},
["7.3 Follower Equipment - Argus - Legendary - More Than 16/Minion"] = {
250418,
},
["7.3 Follower Equipment - Argus - Legendary - More Than 16/Hazard"] = {
250419,
},
["7.3 Follower Equipment - Argus - Legendary - All Missions/Spell"] = {
250420,
},
["7.3 Follower Equipment - Argus - Legendary - All Missions/Hazard"] = {
250421,
},
["Rompetierras"] = {
375685,
397639,
397641,
397643,
435018,
435021,
435023,
435025,
},
["Invocar a los Templeluz"] = {
250531,
},
["Bálsamo de jefe"] = {
250647,
},
["Esfera animada"] = {
255732,
},
["Nova de escarcha"] = {
363355,
397236,
397237,
397238,
},
["Exploración geográfica"] = {
250734,
},
["Crustájeo brotasangre"] = {
250735,
},
["Aplicar Bálsamo de lapidaria"] = {
250736,
},
["Vacío succionante"] = {
250765,
250896,
},
["Susurros de L'ura"] = {
250768,
},
["Uso de vínculo con la matriz"] = {
250779,
},
["Teletransporte de agujero de gusano"] = {
250796,
299083,
299084,
324031,
},
["Tentáculo del vacío"] = {
250846,
},
["Poción de sanación costera"] = {
250870,
252384,
},
["Poción de maná costera"] = {
250871,
252387,
},
["Poción de rejuvenecimiento costera"] = {
250872,
252390,
},
["Poción de pies ligeros"] = {
250878,
252396,
},
["Llamado del Acechador del Vacío"] = {
250908,
250966,
},
["Poción de ocultamiento"] = {
250956,
252402,
},
["Capa antoriana"] = {
251104,
},
["Pechera antoriana"] = {
251105,
},
["Sobrehombros antorianos"] = {
251107,
},
["Yelmo antoriano"] = {
251108,
},
["Leotardos antorianos"] = {
251109,
},
["Guantes antorianos"] = {
251110,
},
["Poción de niebla marina"] = {
251143,
252399,
},
["Tiburón fantasma"] = {
251191,
},
["Tótem de pesca de arrastre"] = {
251211,
},
["Poción de piel de acero"] = {
251231,
252336,
},
["Silbato de alimentación de alpaca"] = {
251267,
},
["Arco de buitre confiable de Sezahjin"] = {
251288,
},
["Invocar a Corbyn"] = {
251291,
},
["Esmeralda sondaluz"] = {
251315,
},
["Poción de sangre explosiva"] = {
251316,
252343,
},
["Bastón del morador de cuevas gélido"] = {
253085,
},
["Conjunto: Armadura del Triunvirato bruñida"] = {
251449,
},
["Conjunto: Atavío del Triunvirato ligero"] = {
251451,
},
["Conjunto: Malla de anillas del Triunvirato de plata fina"] = {
251453,
},
["Conjunto: Placa de batalla del Triunvirato venerada"] = {
251454,
},
["Absorbiendo fuerza de vida"] = {
268180,
},
["Gancho de agarre de Sur'jan"] = {
251559,
},
["Bomba de ánima"] = {
329037,
},
["Quemar tótem"] = {
251584,
},
["Infundir sombras"] = {
251587,
},
["Poción de sanación astral"] = {
251645,
251646,
251651,
251658,
},
["Tótem de Loti"] = {
251685,
},
["Insignia del Gran ejército"] = {
251977,
},
["Disfraz de trol de sangre"] = {
251811,
},
["Frasco de las mareas"] = {
251836,
252350,
},
["Frasco de las profundidades insondables"] = {
251837,
252353,
},
["Frasco del horizonte vasto"] = {
251838,
252356,
},
["Frasco de la resaca"] = {
251839,
252359,
},
["Lanzar boleadora"] = {
251902,
},
["Portales inestables"] = {
251925,
},
["Nova helada"] = {
251940,
},
["Baluarte de llamas"] = {
251946,
255587,
},
["Forjado a martillo"] = {
251949,
251952,
},
["Ojo de los canes"] = {
251963,
255768,
255769,
},
["Transporte de bala de cañón de azerita"] = {
251982,
},
["Intercambio de canes"] = {
252075,
255770,
255771,
},
["Fuego purificador"] = {
252066,
},
["Fabricar quinteto"] = {
252089,
},
["Fragmentación del caos"] = {
252106,
},
["Aturdimiento"] = {
308811,
},
["Crear disfraz de trol de sangre"] = {
252296,
},
["Poción de reposición"] = {
252340,
252753,
},
["Poción de muerte resucitada"] = {
252346,
269853,
},
["Tintura infinita del combate renovado"] = {
252363,
265477,
},
["Piedra de alquimista de la sirena"] = {
252370,
},
["Tintura de poder fraccionario infinita"] = {
252378,
},
["Piedra de alquimista rebosante"] = {
252381,
},
["Jarabe de engaño de Demitri"] = {
252393,
},
["Llenando cantimplora"] = {
252541,
276940,
},
["Talando"] = {
258657,
289597,
},
["Quemar montón de esqueletos"] = {
252718,
},
["Tótem de Sumber"] = {
252754,
},
["Debilitación de vudú"] = {
252804,
},
["Enfoque radiante"] = {
454558,
463108,
},
["Zancarruinas amatista"] = {
253004,
},
["Zancarruinas berilo"] = {
253005,
},
["Zancarruinas rojizo"] = {
253006,
},
["Zancarruinas cerúleo"] = {
253007,
},
["Zancarruinas umbrío"] = {
253008,
},
["Profanar sagrario"] = {
253029,
},
["Abrasador"] = {
335099,
},
["Trotacaos enajenado"] = {
253058,
},
["Can de las penumbras antoriano"] = {
253087,
},
["Can carbonizado antoriano"] = {
253088,
},
["Manarraya vibrante"] = {
253106,
},
["Manarraya luminiscente"] = {
253107,
},
["Manarraya auravil"] = {
253108,
},
["Manarraya centelleante"] = {
253109,
},
["Placas para pezuñas reforzadas con monel"] = {
267558,
286016,
},
["Estribos reforzados con monel"] = {
267560,
},
["Escudo de aceromenta"] = {
253118,
},
["Faja reforzada"] = {
253119,
332618,
},
["Hoja de hechizo de Combatiente honorable"] = {
253144,
253149,
},
["Martillo de herrería khaz'goriano"] = {
253145,
},
["Moldeador de actitud de precisión"] = {
253152,
},
["Daga de aceromenta"] = {
253158,
},
["Lanza de aceromenta"] = {
253161,
},
["Musleras de aceromenta imbuidas"] = {
253187,
},
["Musleras de aceromenta ornamentadas"] = {
253188,
},
["Faja de aceromenta imbuida"] = {
253191,
},
["Faja de aceromenta ornamentada"] = {
253192,
},
["Telebomba gnómica"] = {
253200,
},
["Martillo khaz'goriano - Reparar"] = {
253201,
},
["Khaz'gorian Hammer - Aura (DNT)"] = {
253205,
},
["Prototipo de exterminador de personal"] = {
253242,
},
["Bombardeo de la Legión"] = {
255724,
256325,
},
["Vitalidad resonante"] = {
253258,
},
["Ciclo de la Legión"] = {
253259,
},
["Bucle de retroalimentación"] = {
253268,
},
["Piedra angular de Tarratus"] = {
255924,
},
["Agonía refrescante"] = {
253284,
255980,
},
["Coyuntura del Gran Padre"] = {
253285,
255932,
},
["Corrupción de Shatug"] = {
253304,
},
["Llamas de F'harg"] = {
253305,
},
["Sacudida eléctrica"] = {
256067,
},
["Minas de fuego"] = {
253310,
253322,
},
["Eco de Gorshalach"] = {
253326,
},
["Construir presa piedrarroja"] = {
253373,
},
["Alahechizo violeta"] = {
253639,
},
["Rechinador dientebílico"] = {
253660,
},
["Faucesclava carmesí"] = {
253661,
},
["Eructador de ácido"] = {
253662,
},
["Medusa de estanque"] = {
253711,
},
["Disfraz de Lenguavermis coleccionista"] = {
253784,
},
["Minitrón"] = {
253788,
},
["Experimento descartado"] = {
253790,
},
["Garra del Vacío"] = {
253793,
},
["Fracturito"] = {
253799,
},
["Cazador del Vacío"] = {
253802,
},
["Garfasoror crepuscular"] = {
253805,
},
["Abrazo del Vacío"] = {
253807,
},
["Arroyo encantado"] = {
253809,
},
["Esbirro ignoto"] = {
253813,
},
["Príncipe cefiriano"] = {
253816,
},
["Ventolín"] = {
253818,
},
["Mutación umbría"] = {
1290152,
},
["Azote abrasador"] = {
269891,
},
["7.3 Follower Equipment - Argus - Felbroken - Less Than 16"] = {
253837,
},
["7.3 Follower Equipment - Argus - Felbroken - Minions"] = {
253838,
},
["7.3 Follower Equipment - Argus - Felbroken - Mission Duration"] = {
253839,
},
["7.3 Follower Equipment - Argus - Felbroken - Spell"] = {
253840,
},
["7.3 Follower Equipment - Argus - Lightforged - Hazards"] = {
253841,
},
["7.3 Follower Equipment - Argus - Lightforged - Spells"] = {
253842,
},
["7.3 Follower Equipment - Argus - Voidscarred - All Missions"] = {
253843,
},
["7.3 Follower Equipment - Argus - Voidscarred - Hazards"] = {
253844,
},
["7.3 Follower Equipment - Argus - Voidscarred - Minions"] = {
253845,
},
["7.3 Follower Equipment - Argus - Voidscarred - More Than 16"] = {
253846,
},
["Cuerno de batalla de la montaña"] = {
253855,
},
["Reparar generador del portal"] = {
253871,
},
["Insignia del Dominio argusiano"] = {
253894,
253895,
1249746,
},
["Insignia del Ejército de la Luz"] = {
253896,
253897,
1249734,
},
["Canígneo"] = {
253916,
},
["Ermitaña telaceniza"] = {
253918,
},
["Marea"] = {
253924,
},
["Pirogarra infernal"] = {
253925,
},
["Azotamentes ignoto"] = {
253926,
},
["Tentáculo inestable"] = {
253928,
},
["Amalgama de destrucción"] = {
253929,
},
["Señal de krokul argusiano"] = {
253938,
},
["Emisor de portal inestable"] = {
253977,
},
["Alimenta al rey Ñami-Ñami"] = {
253998,
},
["Fascinado"] = {
374906,
},
["Puñalada envenenada"] = {
254011,
},
["Tallar barco de juguete vrykul"] = {
254050,
},
["Triturador vil glorioso"] = {
254069,
},
["Frasco de mojo envenenado"] = {
254104,
},
["Crear festín asqueroso"] = {
254105,
},
["Caja de entidades corruptas por el Vacío"] = {
254107,
},
["Preparar festín asqueroso"] = {
254108,
},
["Agente del omnividente"] = {
254174,
},
["Pergamino de combustión"] = {
254180,
},
["Pergamino de purga"] = {
254185,
},
["Observador enfurecido"] = {
254196,
},
["Marsuul huérfano"] = {
254197,
},
["Engendro de luz"] = {
254226,
},
["Glifo del engendro de luz"] = {
254227,
},
["Ser del Vacío"] = {
254230,
254234,
},
["Glifo del ser del Vacío"] = {
254231,
},
["Glifo de absolución oscura"] = {
254238,
},
["Absolución oscura"] = {
254237,
},
["Hoguera cristalina"] = {
254240,
},
["Marsuul garra vil"] = {
254255,
},
["Triturador vil bendecido"] = {
254258,
},
["Triturador vil vengador"] = {
254259,
},
["Zancarruinas pezuñaumbría"] = {
254260,
},
["Azotador vil"] = {
254271,
},
["Aletacélica dócil"] = {
254295,
},
["Aletacélica envilecida"] = {
254296,
},
["Manifestación sujetadora"] = {
254297,
},
["Larva de bilis subterránea"] = {
254298,
},
["Piedra de alma de demonio"] = {
254344,
},
["Tomo de manipulación nathrezim"] = {
254346,
},
["Gema de control de Radinax resquebrajada"] = {
254365,
},
["Aguja de rencor"] = {
254376,
},
["Pergamino del regreso eterno"] = {
254396,
},
["Ráfaga vil de microartillería"] = {
254397,
},
["Cubo de descubrimiento"] = {
254405,
},
["Amuleto de entrenamiento man'ari"] = {
254409,
},
["Brida de destrero valeroso"] = {
254466,
},
["Brida de destrero vengativo"] = {
254468,
},
["Brida de destrero vigilante"] = {
254470,
},
["Brida de destrero dorado"] = {
254476,
},
["Runa de poder roja"] = {
254481,
},
["Runa de poder azul"] = {
254485,
},
["Runa de poder amarilla"] = {
254486,
},
["Arrojar luz esférica"] = {
254503,
},
["Generador de barreras"] = {
254513,
},
["Visión del Omnividente"] = {
254533,
},
["Venda bendita superior"] = {
254535,
},
["Espada lumínica destrozada"] = {
254537,
},
["Alboris"] = {
254544,
},
["Turbo-talbuk"] = {
254545,
},
["Favor del imperturbable"] = {
254584,
},
["Sedal de pesca antiguo"] = {
254607,
},
["Portal a la Guarida del Observador"] = {
254667,
},
["Ojo demoníaco aplastado"] = {
254670,
},
["Favor del Portador de la Luz"] = {
254706,
},
["Armonización"] = {
254714,
373966,
},
["Carne fresca de talbuk"] = {
254742,
},
["Diablillo rebelde"] = {
254749,
},
["Interceptor S.F.E."] = {
254752,
},
["Orbe de comunicación de la Legión"] = {
254756,
},
["Uuna"] = {
254763,
},
["Pico de minería krokul"] = {
254767,
},
["Graznidos"] = {
254811,
},
["Plumarino real"] = {
254812,
},
["Invocar Ceburón"] = {
254813,
},
["Recluta mareaférrea"] = {
254873,
},
["Quema de efigie"] = {
255030,
},
["Herboristería kultirana"] = {
255035,
},
["Minería kultirana"] = {
255040,
},
["Desuello kultirano"] = {
255065,
},
["Topografía kultirana"] = {
255066,
},
["Regreso presto"] = {
255068,
267495,
},
["Creación kultirana"] = {
255070,
},
["Sello de golpe crítico"] = {
255071,
255094,
},
["Sello de celeridad"] = {
255072,
255095,
},
["Sello de maestría"] = {
255073,
255096,
},
["Sello de versatilidad"] = {
255074,
255097,
},
["Pacto de golpe crítico"] = {
255075,
255098,
309612,
},
["Pacto de celeridad"] = {
255076,
255099,
309613,
},
["Pacto de maestría"] = {
255077,
255100,
309614,
},
["Pacto de versatilidad"] = {
255078,
255101,
309615,
},
["Fuerza de la costa"] = {
255103,
255105,
},
["Succión"] = {
255110,
255112,
},
["Torrente de elementos"] = {
255129,
255131,
},
["Azote de vendaval"] = {
255141,
255143,
},
["Don de la reina"] = {
374546,
},
["F.R.I.T.O."] = {
255252,
255394,
},
["Propagador de peste acelerado"] = {
255319,
},
["Paquete propulsor de Ferriny"] = {
255388,
},
["Propagador de peste termoacelerado"] = {
255397,
},
["Granada de descombobulación orgánica"] = {
255409,
},
["Destructor de aceromenta bien calibrado"] = {
255459,
},
["Repositorio de compañeros interdimensional"] = {
255473,
256084,
},
["Sondeasuperficies XA-1000"] = {
255491,
256075,
},
["Administrar tónico"] = {
255525,
},
["Silbato calavérico rastari"] = {
255588,
},
["Trueno condensado"] = {
255631,
},
["Semental trenzamarina"] = {
255695,
},
["Ravasaurio ornamentado"] = {
255696,
},
["Tortu"] = {
255702,
},
["Visión elemental"] = {
255825,
},
["Tótem de anulación"] = {
255876,
},
["Desterrar vacío"] = {
255879,
},
["Encadenando"] = {
255898,
},
["Usar antídoto"] = {
255911,
},
["Encantamiento de cinturón: Proyector de horrores holográficos"] = {
255936,
},
["Encantamiento de cinturón: Amplificador de espacio personal"] = {
255940,
},
["Veneno de Cazador de sangre"] = {
256003,
},
["Motivador de monturas de electrochoque"] = {
256008,
256072,
},
["VTT Xiwyllag"] = {
256123,
},
["Motor supercargado"] = {
256132,
},
["Poción de presteza espectral"] = {
307501,
},
["Poción de pureza de alma"] = {
307199,
},
["Reorganizador de atuendos desplegable"] = {
256153,
256156,
},
["Licor del muerto"] = {
256190,
},
["Leche de cabra"] = {
256192,
},
["Leche de cabra en taza de calavera"] = {
256195,
},
["Códice de la mente calma"] = {
256230,
256234,
},
["Tomo de la mente calma"] = {
256237,
},
["Naipe de la Luna Negra de guerra"] = {
256246,
},
["Vasija de misticismo con inscripciones"] = {
256249,
},
["Bastón de la prontitud de laríbola"] = {
256257,
},
["Bastón de la intuición de diamante escarlata"] = {
256260,
},
["Contrato: Almirantazgo Valiente"] = {
256276,
256277,
256434,
},
["Contrato: Orden de las Ascuas"] = {
256279,
256280,
256451,
},
["Contrato: Estela de la Tormenta"] = {
256282,
256283,
256452,
},
["Contrato: Imperio zandalari"] = {
256285,
256286,
256453,
},
["Contrato: Expedición de Talanji"] = {
256288,
256289,
256455,
},
["Contrato: Voldunai"] = {
256291,
256293,
256456,
},
["Contrato: Buscadores tortollanos"] = {
256295,
256296,
256459,
},
["Contrato: Campeones de Azeroth"] = {
256298,
256299,
256460,
},
["Runa vantus: Uldir"] = {
256302,
256303,
256304,
256305,
},
["Pergamino de aflicción"] = {
256310,
},
["Afeitando"] = {
256323,
},
["Muestra de sangre"] = {
256411,
},
["Disparo atrapador"] = {
256465,
262101,
},
["Aro de flagrámbar"] = {
256515,
},
["Aro de buhojo"] = {
256517,
},
["Aro de mareamatista"] = {
256519,
},
["Aro de cuarzo real"] = {
256521,
},
["Tótem atrapador de almas"] = {
256659,
},
["Focalización de Mazagema"] = {
256703,
},
["Golpecitos"] = {
256738,
279508,
},
["Gualdrapa de cuero burdo"] = {
256739,
286019,
286021,
},
["Tambores de la Vorágine"] = {
256740,
},
["Traje de buceo de brilloescama"] = {
256742,
},
["Escafandra de brilloescama"] = {
256745,
},
["Botas de la tempestad imbuidas"] = {
256766,
},
["Botas de la tempestad ornamentadas"] = {
256767,
},
["Leotardos de la tempestad imbuidos"] = {
256769,
},
["Leotardos de la tempestad ornamentados"] = {
256770,
},
["Botas de brumaescama imbuidas"] = {
256772,
},
["Botas de brumaescama ornamentadas"] = {
256773,
},
["Leotardos de brumaescama imbuidos"] = {
256775,
},
["Leotardos de brumaescama ornamentados"] = {
256776,
},
["Nudillos de brumaescama"] = {
256781,
},
["Nudillos de la tempestad endurecidos"] = {
256784,
},
["Arco corvo de las costas"] = {
256789,
},
["Marca del Panteón"] = {
256814,
},
["Marca de Aggramar"] = {
256815,
},
["Marca de Aman'thul"] = {
256817,
},
["Marca de Golganneth"] = {
256819,
},
["Marca de Eonar"] = {
256822,
},
["Marca de Khaz'goroth"] = {
256825,
},
["Saeta ruin"] = {
273150,
},
["Pergamino de los perdidos"] = {
256886,
},
["Tomando nota"] = {
314224,
},
["Alimentar krolusko"] = {
256943,
},
["Extraer estómago"] = {
257035,
},
["Capa de las profundidades bordada"] = {
257116,
},
["Guantes de las profundidades imbuidos"] = {
257120,
},
["Guantes de las profundidades ornamentados"] = {
257121,
},
["Calzones de las profundidades imbuidos"] = {
257123,
},
["Calzones de las profundidades ornamentados"] = {
257124,
},
["Bolsa de las profundidades"] = {
257127,
},
["Bolsa de las profundidades bordada"] = {
257128,
257129,
257130,
},
["Bandera de batalla: Espíritu de libertad"] = {
274827,
},
["Bandera de batalla: Espíritu de la libertad"] = {
257133,
},
["Bandera de batalla: Defensa de falange"] = {
257136,
274836,
},
["Bandera de batalla: Presteza de convocación"] = {
257139,
},
["Alimentar papagayo"] = {
257294,
},
["Esencia despierta"] = {
257327,
},
["Guardián de alma"] = {
274458,
},
["Lanzamiento de lanza cargada"] = {
257490,
},
["Perico peculiar de Perculia"] = {
257603,
},
["Cámara S.E.L.F.I.E. prestada"] = {
257750,
262333,
},
["Cántico"] = {
257795,
},
["Hidratación"] = {
1280336,
},
["Triturador vil templeluz"] = {
258022,
},
["Engalanado"] = {
258053,
},
["Pezuña Trueno de Altamontaña"] = {
258060,
},
["Dardo de púa somnífera"] = {
258235,
},
["¡Por aquí!"] = {
258242,
},
["Bombaespín"] = {
258257,
},
["Repelente de púas viscosas"] = {
258278,
},
["Invocar a Tikita"] = {
274202,
},
["Kill Credit (DNT)"] = {
1227765,
1238464,
1243907,
1243954,
},
["Bola de nieve gélida"] = {
258342,
},
["_JKL - SQL - Difficulty"] = {
258407,
},
["Llave de primordio"] = {
258417,
},
["Recuerdo"] = {
279486,
},
["Puliendo"] = {
258630,
},
["Mareaqua imbuida"] = {
258638,
},
["Silbato militar"] = {
258737,
},
["Sable de maná natonocturno"] = {
258845,
},
["Colmillo de Gahz'rilla"] = {
258885,
},
["Mordisco de Serra'kis"] = {
258896,
},
["Huevito"] = {
258904,
},
["La mano de Antu'sul"] = {
258942,
},
["Talwar Aguaoscura"] = {
258954,
},
["Cuchilla de glotón"] = {
258969,
},
["Víbora hiriente"] = {
258972,
},
["Picador diabólico"] = {
258976,
},
["Hoja mácula Sangre Maldita"] = {
258981,
},
["Comisión especial"] = {
258982,
259025,
259077,
259079,
},
["Guanteletes navaja"] = {
258984,
},
["Hacha Bocaimán"] = {
258989,
},
["Garra de Celebras"] = {
259003,
},
["Cetro de la princesa Theradras"] = {
259004,
},
["Hoja de oscuridad eterna"] = {
259005,
},
["Daga Ira helada"] = {
259007,
},
["Látigo de sátiro"] = {
259008,
},
["Golpe de la hidra"] = {
259009,
},
["Colocar tótem vudú de Jangalar"] = {
259041,
},
["Repique desolado"] = {
259044,
259575,
270149,
279223,
},
["Encendiéndose..."] = {
275677,
},
["Encogiéndose..."] = {
259144,
},
["Absorbiendo mojo de fuego"] = {
259194,
},
["Zancavacío astromaldito"] = {
259202,
},
["Semental del almirantazgo"] = {
259213,
},
["Actualizar auras de zona"] = {
305124,
},
["Estandarte de batalla Valiente"] = {
259357,
},
["Pluma sanguinaria de Lana'thel - Mejora de inventario"] = {
259358,
},
["Garras derrotadas de Yogg-Saron"] = {
259384,
282121,
},
["Shu-Zen, el Centinela divino"] = {
259395,
},
["Banquete magistral"] = {
259409,
259420,
},
["Festín abundante del capitán"] = {
259410,
259422,
259423,
},
["Kul Tiramisú"] = {
259413,
},
["Ancas glaseadas con miel"] = {
259416,
},
["Tartas de ñipa"] = {
259426,
},
["Pescado del pantano con papas"] = {
259429,
},
["Siluro grillado"] = {
259432,
},
["Lomo condimentado"] = {
259435,
},
["Hogaza de loa"] = {
259438,
},
["Tarta de marinero"] = {
259441,
},
["Mon'Dazi"] = {
259444,
},
["Sacudidor especiado"] = {
259447,
},
["Kris marino"] = {
265333,
},
["Faro del abismo"] = {
264859,
},
["Presentar atavío"] = {
259502,
278549,
},
["Ofrendando..."] = {
259546,
},
["Escrito de sacrificio"] = {
259612,
},
["Avatar de sacrificio"] = {
259664,
},
["Lanzar fruta"] = {
356403,
},
["Pergamino de portal al pueblo"] = {
259731,
278212,
1263901,
},
["Brincador de marisma verde"] = {
259740,
},
["Cosechadora mielomo"] = {
259741,
},
["Buena fortuna"] = {
389402,
},
["Frasco de llamas vulpera"] = {
259806,
},
["Invocar barredor"] = {
263033,
},
["Mezclando"] = {
259929,
},
["Invocar a Winston"] = {
259937,
},
["Informe de inteligencia de la IV:7"] = {
260012,
},
["Gas antiespantácaros"] = {
260060,
},
["Tordo moteado"] = {
260172,
},
["Destrero ahumado"] = {
260173,
},
["Mula de carga aterrorizada"] = {
260174,
},
["Crináurea"] = {
260175,
},
["Locura M.O.J.O."] = {
260277,
},
["Punta de la lanza"] = {
381653,
},
["Disparo destructor"] = {
289391,
},
["Silas' Sphere of Transmutation (DNT)"] = {
260385,
},
["Esfera de transmutación de Silas"] = {
260403,
},
["Instintos primigenios"] = {
279806,
},
["Invocar tótem de invulnerabilidad"] = {
260482,
},
["Invocar resguardo contra sáuridos"] = {
260485,
},
["Invocar llama eterna"] = {
260486,
},
["Invocar espíritus susurrantes"] = {
260487,
},
["¡Eso no es azerita!"] = {
260490,
},
["Amuleto de efigie zandalari"] = {
260593,
},
["Lanzar fuego líquido"] = {
260728,
},
["Desaparición de globo"] = {
260774,
},
["Ocultar arbusto"] = {
260776,
},
["Enjambre de abejas"] = {
260787,
},
["Rocío - Hechizo de refugio"] = {
260851,
},
["Elemental postal"] = {
260887,
},
["Regresar"] = {
262100,
},
["Credit - Chest Looted"] = {
267259,
},
["La mente de la colmena"] = {
261395,
},
["Bolsa de piedras de transmutación"] = {
261416,
261594,
},
["Poción de rejuvenecimiento espiritual"] = {
307194,
354568,
},
["Basilisco de guerra feroz"] = {
261433,
261434,
},
["Meca-Mogul Mk2"] = {
261437,
274621,
},
["Matabrujas"] = {
261479,
},
["Recolección de baba"] = {
335123,
},
["Activación de recolección de baba"] = {
261546,
},
["Esencia fusionada"] = {
278224,
},
["Estampisilbato"] = {
261602,
},
["Sobredosis de miel"] = {
261620,
},
["Lanzar granada de humo"] = {
261695,
},
["Minitanque silítido"] = {
261755,
},
["Arrojar trampa"] = {
377852,
},
["Enfureciendo con vudú..."] = {
261926,
},
["Pista de baile del Desafío de estilos"] = {
261935,
},
["Foco del Desafío de estilos"] = {
261938,
},
["Llamas del Desafío de estilos"] = {
261939,
},
["Veneno de crustájeo"] = {
261951,
},
["Spitzy"] = {
261981,
},
["Protodraco de Gladiador siniestro"] = {
262022,
},
["Protodraco de Gladiador atroz"] = {
262023,
},
["Protodraco de Gladiador infame"] = {
262024,
},
["Protodraco de gladiador pálido"] = {
262025,
},
["Protodraco de gladiador verde"] = {
262026,
},
["Protodraco de Gladiador corrupto"] = {
262027,
},
["Protodraco de gladiador dorado"] = {
262028,
},
["Credit - Gun Looted"] = {
262037,
},
["Polvo de ilusión intenso"] = {
262119,
},
["Polvo de ilusión suave"] = {
262120,
},
["Pergamino de sanación"] = {
262194,
},
["Botas de velocidad"] = {
262195,
},
["Misión de seguimiento"] = {
1221476,
},
["Teletransporte a Avanzada del Buscador"] = {
262312,
},
["Clamatormentas a tiempo parcial"] = {
262324,
},
["Sacudidor terrestre"] = {
262420,
},
["Conjunto: Vestiduras arruinamentes"] = {
262431,
},
["Conjunto: Armadura tundrálica"] = {
262432,
},
["Conjunto: Atuendo de centinela carmesí"] = {
262433,
},
["Conjunto: Placas espináurea"] = {
262434,
},
["Purgar corrupción"] = {
262558,
},
["Sintetizar legendario"] = {
262946,
},
["Beso de alabilis"] = {
262960,
},
["Barrera de sangre"] = {
329840,
329852,
},
["Dinamita insuflada con azerita"] = {
262990,
},
["Antorcha ardiente"] = {
268808,
},
["Manipulador de titanes"] = {
263088,
},
["Cetrería"] = {
263343,
},
["Vara de fuego"] = {
263401,
},
["Recolectar tinta"] = {
263538,
},
["Restaurando gema clamacielos"] = {
263619,
},
["Cuernoatroz zandalari"] = {
263707,
},
["Dardo de inoculación"] = {
263762,
},
["Presencia intimidatoria"] = {
288641,
},
["Piel de obsidiana"] = {
316651,
},
["Cuchilla pulida con azerita"] = {
263909,
},
["Remolino elemental"] = {
263984,
},
["Responde mi llamado"] = {
263987,
},
["Francois"] = {
264001,
},
["Estabilizar Elemental de magma"] = {
264046,
},
["Brutosaurio de la caravana poderoso"] = {
264058,
},
["Pergamino misterioso"] = {
265708,
},
["Gafas para corgi superlujosas"] = {
264091,
},
["Pergamino de registro"] = {
264149,
},
["A todo ritmo"] = {
264198,
},
["Poción debilitante"] = {
264217,
},
["Poción de sagacidad de combate"] = {
264276,
},
["Dardo venenoso"] = {
264402,
},
["Alimentar bebé"] = {
264559,
},
["Consumo indiscriminado"] = {
295440,
295962,
},
["Pergamino bélico de intelecto"] = {
264760,
},
["Pergamino bélico de grito de batalla"] = {
264761,
},
["Pergamino bélico de entereza"] = {
264764,
},
["Conjunto: Placa de defensor Sha'tari"] = {
264826,
},
["Conjunto: Equipo de batalla de los Lobo Gélido"] = {
264835,
},
["Conjunto: Galas ceremoniales de Karabor"] = {
264837,
},
["Mira de Nido del Cuervo"] = {
264877,
264962,
},
["Recolector de monedas magnético"] = {
264894,
},
["Trigger Raimond Conversation"] = {
264914,
},
["Mojo de visión de Talanji"] = {
264922,
},
["Mira de prontitud de monalita"] = {
264959,
264967,
},
["Hacha de guerra ígnea"] = {
265000,
},
["Bastón de Bosque del Ocaso"] = {
265003,
},
["Archeus"] = {
265025,
},
["Fitohoja"] = {
265027,
},
["Hoja oscura rúnica"] = {
265034,
},
["Garra del sombramántico"] = {
265036,
},
["Hacha curva sangrante"] = {
265057,
},
["Zarpadura"] = {
265066,
},
["Amenaza negra"] = {
265071,
},
["El Cachetero"] = {
265072,
},
["Destripador de silítido"] = {
265073,
},
["Herramienta de desarme de Shoni"] = {
265078,
},
["Martillo de tormenta de jinete de grifos"] = {
265079,
},
["Espada de maestría de Linken"] = {
265082,
},
["Munición escarchada"] = {
265095,
265102,
},
["Cetro de hechicería del encantador"] = {
265112,
},
["Mutacronías temporal inestable"] = {
265116,
283915,
283916,
},
["Modo investigación de Madrug-A"] = {
265141,
},
["Portador de fatalidad"] = {
265162,
},
["Pico Darrow"] = {
265174,
},
["Martillo hielahuesos"] = {
265176,
},
["Invocar Trituradora"] = {
265293,
},
["Usar remedio"] = {
265199,
},
["Martillo de guerra de platino fulgurante"] = {
265230,
},
["Desgarrantrañas"] = {
265233,
},
["Destripador de Hameya"] = {
265234,
},
["Escupeícor"] = {
265238,
},
["Quel'Serrar"] = {
265255,
},
["Espada de esprínter"] = {
265266,
},
["Hoja de infinidad"] = {
265285,
},
["Vis'kag el Flebotomista chamuscado"] = {
265310,
},
["Quel'Serrar reluciente"] = {
265317,
},
["Quel'Serrar bruñido"] = {
265327,
},
["Vis'kag el Flebotomista templado"] = {
265331,
},
["Sacrificio ritual"] = {
279966,
},
["Sauce petrificado"] = {
292824,
},
["Cortador de la perdición Puño Negro"] = {
292975,
},
["Sierra de fatalidad de Puño Negro"] = {
265416,
},
["Hoja sombría de Shahram"] = {
292991,
},
["Sauce goteante"] = {
265421,
},
["Tintura de poder fraccionario"] = {
265440,
},
["Encantamiento de serpientes"] = {
265447,
},
["Credit - Ring Looted"] = {
265457,
},
["Vapores de ira cáustica"] = {
265508,
},
["Marcador de objetivos"] = {
265593,
},
["Desbloqueando"] = {
265685,
},
["Abrir jaula improvisada"] = {
265784,
},
["Herboristería zandalari"] = {
267458,
},
["Minería zandalari"] = {
267482,
},
["Desuello zandalari"] = {
267486,
},
["Crear VTT Xiwyllag"] = {
265935,
},
["Chasis reforzado con monalita"] = {
265937,
},
["Sobrevestes rituales"] = {
265946,
},
["Toque áureo"] = {
265954,
},
["Toque del vudú"] = {
266018,
},
["Aullido motivador"] = {
266047,
},
["Acechador de tumbas"] = {
266058,
},
["Poder rebosante"] = {
300835,
},
["Raptor zombificado estrafalario"] = {
266229,
},
["Lanzallamas patentado de Pantoque"] = {
266310,
},
["Albatros alacieno"] = {
266925,
},
["Glóbulos de azerita"] = {
266936,
},
["Vial de aroma"] = {
266966,
},
["Mazo de las mareas"] = {
267081,
276135,
},
["Mazo de borrascas"] = {
267083,
276123,
},
["Mazo de profundidades"] = {
267085,
276176,
},
["Baraja de bloqueo"] = {
267087,
276202,
},
["Elemental diminuto en un tarro"] = {
267177,
},
["Barril rojo explosivo"] = {
267193,
},
["Encantamiento de calma"] = {
267224,
},
["Energía del Vacío"] = {
1225836,
},
["Kua'fon"] = {
267270,
},
["Susurro de Jani"] = {
267272,
},
["Lobo temible mag'har"] = {
267274,
},
["El fantástico dado de Sweete"] = {
274835,
},
["Piedra de hogar de Zuldazar"] = {
267381,
},
["Glándula de veneno ponzoñoso"] = {
267402,
},
["Topografía zandalari"] = {
267490,
},
["Creación zandalari"] = {
267498,
},
["Teletransporte: Silithus"] = {
267619,
},
["Velocidad vital"] = {
267665,
},
["Vientos de guerra"] = {
267671,
},
["Venas de azerita"] = {
267683,
},
["Establecer mapa de piedra angular: Matorral Corazón Oscuro"] = {
267835,
},
["Establecer mapa de piedra angular: Fuerte Torre Oscura"] = {
267846,
},
["Establecer mapa de piedra angular: Catedral de la Noche eterna"] = {
267847,
},
["Establecer mapa de piedra angular: Corte de Estrellas"] = {
267848,
},
["Establecer mapa de piedra angular: Ojo de Azshara"] = {
267849,
},
["Establecer mapa de piedra angular: Salones del Valor"] = {
267850,
},
["Establecer mapa de piedra angular: Fauces de Almas"] = {
267851,
},
["Establecer mapa de piedra angular: Karazhan inferior"] = {
267852,
},
["Establecer mapa de piedra angular: Karazhan superior"] = {
267853,
},
["Establecer mapa de piedra angular: Trono del Triunvirato"] = {
267854,
},
["Establecer mapa de piedra angular: El Arco"] = {
267855,
},
["Establecer mapa de piedra angular: Bóveda de las Celadoras"] = {
267856,
},
["Establecer nivel de piedra angular: 15"] = {
267857,
},
["Establecer nivel de piedra angular: 16"] = {
267858,
},
["Establecer nivel de piedra angular: 17"] = {
267860,
},
["Establecer nivel de piedra angular: 18"] = {
267861,
},
["Establecer nivel de piedra angular: 19"] = {
267862,
},
["Establecer nivel de piedra angular: 20"] = {
267863,
},
["Establecer nivel de piedra angular: 21"] = {
267864,
},
["Establecer nivel de piedra angular: 22"] = {
267865,
},
["Establecer nivel de piedra angular: 23"] = {
267866,
},
["Establecer nivel de piedra angular: 24"] = {
267867,
},
["Establecer nivel de piedra angular: 25"] = {
267868,
},
["Establecer nivel de piedra angular: 26"] = {
267869,
},
["Establecer nivel de piedra angular: 27"] = {
267870,
},
["Establecer nivel de piedra angular: 28"] = {
267871,
},
["Establecer nivel de piedra angular: 29"] = {
267872,
},
["Establecer nivel de piedra angular: 30"] = {
267873,
},
["En camino"] = {
267879,
},
["Sanaheridas"] = {
267880,
},
["Alivio concentrado"] = {
267882,
},
["Salvador"] = {
267883,
441150,
441151,
},
["Calma vigorizante"] = {
267884,
},
["Recuperación efímera"] = {
267886,
},
["Portentos benditos"] = {
267889,
},
["Crecimiento sinérgico"] = {
267892,
},
["Arrojar dinamita"] = {
267895,
273385,
},
["Corazón de Azeroth"] = {
267913,
268338,
277253,
301991,
302908,
},
["Vainas de esporas persistentes"] = {
268035,
},
["Agregar afijo de piedra angular: Tiránico"] = {
268036,
},
["Agregar afijo de piedra angular: Reforzado"] = {
268037,
},
["Agregar afijo de piedra angular: Prolífico"] = {
268038,
},
["Agregar afijo de piedra angular: Volcánico"] = {
268039,
},
["Agregar afijo de piedra angular: Asustadizo"] = {
268040,
},
["Agregar afijo de piedra angular: Enfurecido"] = {
268041,
},
["Agregar afijo de piedra angular: Necrótico"] = {
268042,
},
["Agregar afijo de piedra angular: Reforzando"] = {
268049,
},
["Agregar afijo de piedra angular: Grave"] = {
268051,
},
["Agregar afijo de piedra angular: Sanguina"] = {
268052,
},
["Agregar afijo de piedra angular: Tembloroso"] = {
268053,
},
["Agregar afijo de piedra angular: Explosivo"] = {
268055,
},
["Agregar afijo de piedra angular: Llameante"] = {
268056,
},
["X-P1051V0"] = {
268128,
},
["Percebe salobre"] = {
268191,
},
["Presenciar una visión del pasado"] = {
268209,
268370,
},
["Favor del clamavendavales"] = {
268314,
281651,
},
["Pesca en arena"] = {
268395,
},
["Gancho de agarre"] = {
268431,
291506,
458201,
},
["Corazón elemental resonante"] = {
268441,
},
["Poción volátil"] = {
284059,
},
["Semilla de tormenta del ancestro"] = {
268503,
},
["¡Hora del té!"] = {
268504,
},
["Campanilla de vendavales"] = {
268506,
},
["Negociación de poder"] = {
268507,
},
["Reliquia de los creadores"] = {
268508,
},
["Zambullida en el lodo"] = {
268526,
},
["Melodía de la sirena"] = {
268512,
},
["Defensor del pueblo"] = {
268514,
},
["Espora temible"] = {
268516,
},
["Kelpling del primalista"] = {
325687,
},
["Barrera de sonido"] = {
268531,
},
["Falta de anhelo"] = {
268533,
},
["La estrella del espectáculo"] = {
268535,
},
["Relámpago embotellado"] = {
268544,
},
["Exposición"] = {
268546,
},
["Orgullo de grifo"] = {
268550,
},
["Bote de aceite vivo"] = {
268553,
},
["Jarrón de miel luminoso"] = {
268557,
},
["Cuentas de ritual de Rikal"] = {
268566,
},
["Baluarte de las masas"] = {
268595,
},
["Visión del maestro"] = {
268603,
},
["PH Crit Buff - Nazmir"] = {
268608,
},
["Manipulador de potencia"] = {
268610,
},
["Marejada de vudú"] = {
268617,
},
["Frenesí de diemetradón"] = {
268620,
},
["PH Verse Buff - Zuldazar"] = {
268621,
},
["Enemigo a la vista"] = {
268758,
},
["Catalejo de la Capitana siniestra"] = {
268771,
},
["Sangre de mis enemigos"] = {
268828,
},
["Consiguiendo leche"] = {
268830,
},
["Navegación versátil"] = {
268852,
268879,
},
["Navegación célere"] = {
268894,
268897,
},
["Navegación maestra"] = {
268901,
268903,
},
["Navegación letal"] = {
268907,
268909,
},
["Navegación robusta"] = {
268913,
268915,
},
["Salto sísmico"] = {
435454,
435510,
435729,
435757,
},
["Red de lino de pulverización marina"] = {
268965,
},
["Red de las profundidades con garfios"] = {
268966,
},
["Poción de carnificación"] = {
268985,
},
["Alma iluminada"] = {
309608,
},
["Rama del fuego fardo"] = {
268999,
},
["Llave maestra de monalita"] = {
269062,
},
["Pergamino de la llave maestra"] = {
280493,
},
["Bomba de mojo bomba-sandi"] = {
269068,
},
["Encantamiento de cinturón: Escudo de plasma miniaturizado"] = {
269123,
},
["Musgo estelar humeante"] = {
269229,
271196,
},
["Guanteletes de placas de Combatiente honorable"] = {
269422,
269423,
},
["Botas de placas de Combatiente honorable"] = {
269425,
269426,
},
["Grebas de placas de Combatiente honorable."] = {
269446,
269447,
},
["Guardarrenes de placas de Combatiente honorable"] = {
269449,
269450,
},
["Guardabrazos de placas de Combatiente honorable"] = {
269452,
269453,
},
["Escudo de Combatiente honorable"] = {
269459,
269460,
},
["Alfanje de Combatiente honorable"] = {
269465,
269466,
},
["Azotacubiertas de Combatiente honorable"] = {
269471,
269472,
},
["Faca de Combatiente honorable"] = {
269477,
269478,
},
["Arma de asta de Combatiente honorable"] = {
269480,
269481,
},
["Cazador de mapirosas"] = {
277396,
},
["Polimorfia: Planta"] = {
269485,
271013,
},
["Botines de cuero de Combatiente honorable"] = {
269517,
269518,
},
["Guanteletes de cuero de Combatiente honorable"] = {
269520,
269521,
},
["Leotardos de cuero de Combatiente honorable"] = {
269523,
269524,
},
["Guardarrenes de cuero de Combatiente honorable"] = {
269526,
269527,
},
["Guardabrazos de cuero de Combatiente honorable"] = {
269529,
269530,
},
["Botines de malla de Combatiente honorable"] = {
269532,
269533,
},
["Guanteletes de malla de Combatiente honorable."] = {
269535,
269536,
},
["Leotardos de malla de Combatiente honorable."] = {
269538,
269539,
},
["Guardarrenes de malla de Combatiente honorable"] = {
269541,
269542,
},
["Guardabrazos de malla de Combatiente honorable"] = {
269544,
269545,
},
["Arco de Combatiente honorable"] = {
269553,
269554,
},
["Hilo de hechizo emplumado"] = {
269558,
},
["Capa de satén de Combatiente honorable"] = {
269597,
269598,
},
["Botas de satén de Combatiente honorable"] = {
269600,
269601,
},
["Mitones de satén de Combatiente honorable"] = {
269603,
269604,
},
["Pantalones de satén de Combatiente honorable"] = {
269606,
269607,
},
["Cinturón de satén de Combatiente honorable"] = {
269609,
269610,
},
["Brazales de satén de Combatiente honorable"] = {
269612,
269613,
},
["Brebaje vigorizante"] = {
269621,
},
["Ping Golems"] = {
269705,
},
["Cetro de hechicería de Combatiente honorable"] = {
269716,
269719,
},
["PH Crit Buff - Zuldazar 2"] = {
269718,
},
["Descombobulador de Combatiente honorable"] = {
269725,
269726,
},
["Destructor de aceromenta de Combatiente honorable"] = {
269728,
269729,
},
["Bastón intuitivo de Combatiente honorable"] = {
269735,
269736,
},
["Vasija grabada de Combatiente honorable"] = {
269741,
269742,
},
["Modify Keystone: Time Trial 3"] = {
269873,
},
["Modify Keystone: Time Trial 2"] = {
269874,
},
["Modify Keystone: Time Trial 1"] = {
269875,
},
["Establecer mapa de piedra angular: Guarida de Neltharion"] = {
269876,
},
["Poder desatado de Zem'lan"] = {
269884,
},
["Saña residual"] = {
269886,
},
["Tiempo abrasador"] = {
269888,
},
["Hut C Credit"] = {
269962,
},
["Montar telescopio"] = {
269971,
},
["Bomba de harina"] = {
270020,
},
["Aumento con cicatrices de batalla"] = {
270058,
317065,
},
["Desempacar ratas"] = {
270163,
},
["Miniaturizador"] = {
428792,
},
["Pizza de piñas"] = {
270372,
},
["Zarzafruta"] = {
270395,
},
["Espejo oscuro"] = {
270413,
},
["Espejo arcano"] = {
270417,
},
["Uñagrieta de guerra feroz"] = {
270560,
},
["Campeón de Azeroth"] = {
280710,
},
["Plantar retoño de Mordedura de Akunda"] = {
270585,
},
["Mordedura de las sombras"] = {
272944,
},
["Estela de la Tormenta"] = {
289354,
},
["Aporreo arcano"] = {
270669,
},
["Teletransporte a Xibala"] = {
270721,
},
["Gema de alma de Tejesombras"] = {
270809,
},
["Nautilo de Hadal"] = {
270921,
},
["R.A.D.A.R."] = {
270949,
},
["Bomba dispersiva robot"] = {
271011,
},
["Muerte rápida de Clamañublo"] = {
271012,
279403,
},
["Caracola de susurros oscuros"] = {
271072,
},
["Ojo del Carnicero"] = {
271104,
},
["Lustre dorado"] = {
271107,
},
["Mecha del mago de ignición"] = {
271117,
},
["Corredor de bala de cañón kultirano"] = {
271190,
},
["Maleficio maestro"] = {
271249,
},
["Regreso seguro"] = {
271366,
},
["Gran botón rojo de Razdunk"] = {
271374,
286603,
358833,
},
["Regreso sereno"] = {
271433,
},
["Muñeco de vudú de corteza podrida"] = {
271462,
},
["Disparar cañón de mano"] = {
271480,
},
["Caparazón cristalino"] = {
271536,
},
["¡Que vengan!"] = {
271546,
},
["Amparo resplandeciente"] = {
271557,
},
["Caja de música de Lady Tarjasenda"] = {
271631,
271683,
},
["Can del núcleo Hierro Negro"] = {
271646,
},
["Guja de Vol'jin"] = {
271795,
275713,
},
["Fundir plata de tormenta"] = {
271802,
},
["Piezas sintéticas de AZ3-R1-T4"] = {
272057,
272058,
},
["Gafas girapiñones de AZ3-R1-T4"] = {
272060,
272061,
},
["Bifocales biónicos de AZ3-R1-T4"] = {
272063,
272064,
},
["Ópticas ortogonales de AZ3-R1-T4"] = {
272066,
272067,
},
["Rugido de Rezan"] = {
272071,
},
["Atenuador de intromisiones mágicas"] = {
272126,
},
["Esfera del olvido"] = {
435313,
435854,
436724,
},
["Cabeza de Tongo"] = {
272310,
},
["Sello del destino implacable"] = {
363804,
},
["Vesania de Zul"] = {
363806,
},
["Arrojar cebolla"] = {
272442,
},
["Evasivo"] = {
315607,
315608,
315609,
},
["Murcipeste de Entrañas"] = {
272472,
},
["Pergamino de expiación"] = {
272476,
},
["Bestia de río de guerra feroz"] = {
272481,
},
["Cortes profundos"] = {
272684,
},
["Mandíbulas serradas"] = {
272717,
},
["Ciudadela gélida"] = {
272718,
},
["Fatalidad purulenta"] = {
272738,
},
["Cúmulo de fuego salvaje"] = {
272742,
336895,
},
["Medrana"] = {
272770,
},
["Invocar a Tropecín"] = {
272771,
},
["Invocar a Capitán Galleta."] = {
272772,
},
["Momento de reposo"] = {
272775,
},
["Destello impregnado"] = {
272780,
},
["Diálogo abrasador"] = {
272788,
},
["Brebaje ardiente"] = {
272792,
},
["Esencia fúngica"] = {
272802,
},
["Puños de hierro"] = {
272804,
},
["Colisión ensordecedora"] = {
272824,
},
["Aplastar a los débiles"] = {
272836,
},
["Estrellas en caída"] = {
272871,
},
["Luminosidad desgarradora"] = {
272891,
},
["Fuerza vengativa"] = {
272898,
},
["Blob Deployer (DNT)"] = {
272920,
},
["Ping Slain Hunter"] = {
272926,
},
["Llamas de prontitud"] = {
272932,
},
["Acelerante"] = {
272955,
},
["Hielo filoso"] = {
272968,
},
["Baluarte de luz"] = {
272976,
},
["Relámpago volcánico"] = {
272978,
},
["Regocijo en el dolor"] = {
272983,
},
["Aguas calmantes"] = {
272989,
},
["Piro primigenio"] = {
272992,
},
["Dosis doble"] = {
273007,
},
["Aliento del mártir"] = {
273027,
},
["Caminata espiritual"] = {
289849,
441577,
441578,
},
["Escalofrío latente"] = {
273093,
},
["Experimentación horrorosa"] = {
273095,
},
["Furia de Rezan"] = {
273790,
429228,
},
["Invocar engendro de Merektha"] = {
273159,
},
["Invocar babosa mugrienta"] = {
273184,
},
["Invocar a Poda"] = {
273195,
},
["Invocar a Besitos"] = {
273215,
},
["Mirada furiosa"] = {
273231,
},
["Armadura infernal"] = {
273236,
},
["Tótem burbujeante"] = {
273256,
},
["Analizando"] = {
1288474,
},
["Cuerno de val'kyr"] = {
273258,
},
["Neblina de ira"] = {
273262,
},
["Aluvión arcano"] = {
273265,
},
["Veneno latente"] = {
273283,
},
["Técnica del amanecer"] = {
273291,
},
["Aceite de pescado aromático"] = {
273293,
},
["Bienestar e infortunio"] = {
273307,
},
["Santuario bendito"] = {
273313,
},
["Cosechador de pensamientos"] = {
273319,
288340,
},
["Tormenta cerebral"] = {
273326,
},
["Nieblas rebosantes"] = {
273328,
},
["Ferocidad indómita"] = {
273338,
},
["Instintos maestros"] = {
273344,
},
["Alcance del invierno"] = {
273346,
},
["Poder lunar"] = {
273367,
},
["La tormenta se cierne"] = {
273409,
},
["Venganza de la noche"] = {
273418,
},
["Tormenta de acero"] = {
273452,
},
["Golpes impactantes"] = {
273464,
},
["Expurgación"] = {
273473,
},
["Invocar sapos"] = {
273478,
},
["Torcer la daga"] = {
273488,
},
["Invocar bruja bailarina"] = {
273491,
},
["Momento de compasión"] = {
273513,
},
["Óbito inevitable"] = {
273521,
},
["Llamarada umbría"] = {
273523,
},
["Crustájeo de Bardoma"] = {
273541,
},
["Divinidad intrépida"] = {
273553,
},
["Flujo y reflujo"] = {
273597,
},
["Cadáver"] = {
388370,
},
["Invocar crustájeo"] = {
274790,
},
["Confabulación meticulosa"] = {
273682,
},
["Teletransporte: Boralus"] = {
289284,
},
["Tallado de Maokka"] = {
273799,
},
["Infusión de Vástago de añublo"] = {
273823,
},
["Secretos de lo profundo"] = {
273829,
},
["Transfusión inmunda"] = {
273834,
},
["Invocar Prole de cobra guardiana"] = {
273839,
},
["Invocar Pollito vengativo"] = {
273869,
},
["Norte verdadero"] = {
273935,
},
["Espíritus reforzados"] = {
273942,
},
["Visión de catalejo"] = {
273955,
},
["Voluntad de los loa"] = {
273975,
},
["Velocidad de los espíritus"] = {
273991,
},
["Sangremédula"] = {
274057,
},
["Contagio glacial"] = {
274070,
},
["Pestefuerte"] = {
274081,
},
["Anillo de Bocagrande"] = {
274086,
},
["Consumir por completo"] = {
274106,
},
["Invocar picodulce"] = {
274145,
},
["Cinturón con tachuelas de cuernoatroz"] = {
274155,
},
["Invocar a Taptaf"] = {
274353,
},
["Galletas recién horneadas de Marie"] = {
276214,
},
["Invocar aparecido restaurado"] = {
274380,
},
["Llamarada solar"] = {
274397,
},
["Furia selvática"] = {
274424,
},
["Reloj incesante"] = {
274429,
},
["Hojas otoñales"] = {
274432,
},
["Visión infalible"] = {
274444,
},
["Frenesí de rabioso"] = {
274472,
},
["Invocar raptor esquelético"] = {
274477,
},
["Plátano kajaficado"] = {
274484,
},
["Arrojar red"] = {
298559,
343565,
385850,
},
["Lanzamiento de misión"] = {
274509,
275199,
275431,
275648,
275697,
276227,
276927,
277228,
277455,
277684,
277998,
278264,
278481,
278945,
279019,
279026,
279179,
279248,
279477,
279521,
286356,
286414,
286670,
286757,
287033,
287115,
},
["Presión arcana"] = {
274594,
},
["Maestría en explosiones"] = {
274596,
},
["Hipogrifo de Teldrassil"] = {
274610,
},
["Inspiraingenieros"] = {
274644,
},
["Bomba rompebarriles"] = {
274754,
},
["Invocar máscara tiki encantada"] = {
274760,
},
["Invocar momia"] = {
274776,
},
["Presteza de convocación"] = {
274847,
},
["Hilo de hechizo resistente"] = {
274973,
},
["Lanzamareas zeth'jir"] = {
275042,
},
["Lazo de alpaca electrificado ultraseguro"] = {
275066,
},
["Gema de consentimiento"] = {
275089,
},
["Combinar fragmentos abisales"] = {
275121,
},
["Frasco de invisibilidad"] = {
275122,
},
["Lanzar al vacío"] = {
275265,
},
["Caparazón rígido"] = {
275350,
},
["Máscara vudú diminuta"] = {
275369,
},
["Calamidad torrencial"] = {
275372,
},
["Eco de los elementales"] = {
275381,
},
["Potencial explosivo"] = {
275395,
},
["Catálisis"] = {
275425,
},
["Escafandra diminuta"] = {
275446,
},
["Revelaciones divinas"] = {
275463,
},
["Luz interna"] = {
275477,
},
["Torrente creciente"] = {
275488,
},
["Justicia indomable"] = {
275496,
},
["Profundidad de las sombras"] = {
275541,
},
["Letanía piadosa"] = {
275602,
},
["Serpiente sangrienta de Nazjatar"] = {
275623,
},
["Golpes pulverizantes"] = {
275632,
},
["Susurros de los condenados"] = {
275722,
},
["Ocular revelador portátil"] = {
275755,
},
["Pterrordáctilo de cobalto"] = {
275837,
},
["Acechapantanos capturado"] = {
275838,
},
["Raspadunas voldunai"] = {
275840,
},
["Enjambrista de sangre expedicionario"] = {
275841,
},
["Grifo de Tarjasenda oscuro"] = {
275859,
},
["Blindaje reforzado"] = {
275860,
},
["Vigía costero de Canto Tormenta"] = {
275866,
},
["Explorador marino Valiente"] = {
275868,
},
["Filo en las sombras"] = {
275896,
},
["Hocico de cerdo"] = {
275903,
},
["Zarpas retorcidas"] = {
275906,
},
["Pacto de Bwonsamdi"] = {
364915,
},
["Aullido resonante"] = {
275917,
},
["Abrazo del Caído oscuro"] = {
275924,
},
["Descomposición desgarradora"] = {
275929,
},
["Poder bullente"] = {
275934,
},
["Cumbres brumosas"] = {
275975,
},
["Mandíbulas férreas"] = {
276021,
},
["Trufa violeta"] = {
276024,
},
["Trufa deliciosa"] = {
276041,
},
["Marca del delfín"] = {
276058,
},
["Glifo del delfín"] = {
276059,
},
["Cable envenenado"] = {
276072,
},
["Marca del saltamareas"] = {
276087,
},
["Glifo del saltamareas"] = {
276088,
},
["Marca del volador humilde"] = {
276120,
},
["Glifo del volador humilde"] = {
276121,
},
["Sol del alba"] = {
276152,
},
["Corteza escarpada"] = {
276155,
},
["Aplicar equipo"] = {
276177,
276178,
276179,
276180,
276181,
276182,
276183,
276184,
276185,
276186,
276228,
276230,
285840,
},
["Bendición de las aguas"] = {
276226,
},
["Poción de restauración"] = {
276263,
},
["Botas de salto de Kelsey"] = {
276421,
},
["Botas para caminar sobre el agua de Kelsey"] = {
276442,
},
["Quitar residuo abisal"] = {
276654,
},
["Concentrar tormenta"] = {
276674,
},
["8.0 Missions - Troop Unlock - Destroy item Creator - Alliance"] = {
276681,
},
["8.0 Missions - Troop Unlock - Destroy item Creator - Horde"] = {
276682,
},
["Creando falla del Vacío"] = {
276689,
},
["Demoler barrera"] = {
276769,
},
["Frasco místico"] = {
276970,
},
["Caldero místico"] = {
276972,
276976,
276977,
},
["Ofrenda de esencia aberrante"] = {
277122,
},
["Informe de exploración"] = {
277149,
277151,
277152,
277153,
277154,
277157,
277158,
278587,
278589,
278591,
278607,
278610,
278612,
},
["Insignia de Gladiador"] = {
277182,
345229,
},
["Distintivo de Gladiador"] = {
277185,
345228,
},
["Emblema de Gladiador"] = {
277187,
345231,
357596,
},
["Ancla personal"] = {
277425,
},
["Baa'l"] = {
277461,
},
["Administrar remedio"] = {
277546,
},
["Conjunto: Vestimentas de los maresabios"] = {
277554,
311272,
},
["Chili de Haw'li"] = {
277572,
},
["Prepárate para el impacto"] = {
277636,
},
["Furia infinita"] = {
277638,
},
["Oleada sísmica"] = {
277639,
},
["Caos aplastante"] = {
277644,
},
["Puntería firme"] = {
277651,
},
["Remolino de garfas"] = {
277653,
},
["Ascuas persistentes"] = {
277656,
},
["Costas rebosantes"] = {
277658,
},
["Túnel gélido"] = {
277663,
},
["Bendición de Niuzao"] = {
277665,
},
["Resonancia ancestral"] = {
277666,
},
["Patada circular presta"] = {
277669,
},
["Choque sináptico"] = {
277671,
},
["Incandescencia radiante"] = {
277674,
},
["Defensa prudente"] = {
277675,
},
["Ataque relámpago de salteador"] = {
277676,
},
["Derecho divino"] = {
277678,
},
["Obsequio del perdón"] = {
277680,
},
["Luz eterna"] = {
277681,
},
["Apariciones maliciosas"] = {
277682,
},
["Tocado por el Vacío"] = {
1264426,
},
["14. º aniversario de WoW"] = {
277952,
},
["Conjunto de armadura de juguete"] = {
277955,
277956,
},
["Sosteniendo un arpón"] = {
277962,
},
["Misión de rastreo de bandera"] = {
346867,
},
["Molde de sangre"] = {
278053,
},
["Botas cohete"] = {
456028,
},
["Ímpetu titánico"] = {
278067,
},
["Sobrecarga titánica"] = {
382822,
},
["Inoculación de anticuerpos mutantes"] = {
278081,
},
["Destreza crítica"] = {
278109,
},
["Jeringa de la dolencia natosangre"] = {
278112,
},
["Sable de aceromenta"] = {
278133,
},
["Corpúsculo frenético"] = {
278140,
},
["Regresión sistemática"] = {
278152,
},
["Poder persistente"] = {
278154,
},
["Mirada de Xalzaix"] = {
278158,
},
["Tentáculo de G'huun desterrado"] = {
278161,
},
["Espinas de corteza"] = {
278227,
},
["Furia del señor del bosque"] = {
278231,
},
["La manzana mordida"] = {
278234,
},
["Piedra de hogar de Gran Padre Invierno"] = {
278244,
},
["Tempestad hojafaca"] = {
278248,
},
["Tempestad aviar"] = {
278251,
},
["Vibromejora"] = {
278260,
},
["Sabiduría del señor del bosque"] = {
278267,
},
["Fuerza de Kraulok"] = {
278287,
},
["Manzana podrida"] = {
317252,
},
["Estela de fatalidad"] = {
278317,
},
["Odio por la sangre"] = {
278356,
},
["Furia rebosante"] = {
278364,
},
["Antorcha empapada en brea"] = {
278367,
},
["Reafilado"] = {
278376,
},
["Crueldad aumentada"] = {
278831,
},
["Intensidad oscura"] = {
278378,
},
["Tempestad del marenato"] = {
278382,
},
["Tempestad creciente"] = {
278383,
},
["Llamado del vendaval"] = {
278385,
},
["Instintos desalmados"] = {
278389,
},
["Detector de azerita improvisado"] = {
278411,
},
["Arma de runa eterna"] = {
278479,
},
["Escarcha asesina"] = {
278480,
},
["Heridas ulcerosas"] = {
278482,
},
["Huesos del condenado"] = {
278484,
},
["Última sorpresa"] = {
278489,
},
["Hojas sedientas"] = {
278493,
},
["Deslizador tormentoso"] = {
278499,
},
["Ojos de ira"] = {
278500,
},
["Ciclo de vinculación"] = {
278502,
},
["Metralla lunar"] = {
278507,
},
["Laceraciones sangrantes"] = {
278509,
},
["Regeneración cruenta"] = {
278510,
},
["Cólera del guardián"] = {
278511,
},
["Salmón de medianoche"] = {
278512,
},
["Alfa de la manada"] = {
278528,
},
["Recarga rápida"] = {
278530,
},
["Supervivencia en la jungla"] = {
278532,
},
["Frente a frente"] = {
278533,
},
["Chispa galvanizada"] = {
278536,
},
["Eco explosivo"] = {
278537,
},
["Incineración duplicada"] = {
278538,
},
["Mente ígnea"] = {
278539,
},
["Piedra de hogar del Jinete decapitado"] = {
278559,
},
["Entrenamiento de Niuzao"] = {
278569,
},
["Pies esquivos"] = {
278571,
},
["Espíritus animados"] = {
278576,
},
["Golpes meridionales"] = {
278580,
},
["Gracia del justicar"] = {
278593,
},
["Alba incipiente"] = {
278594,
},
["Escudo planeador"] = {
278605,
},
["Vanguardia inspiradora"] = {
278609,
},
["Inquisidor incansable"] = {
278617,
337297,
},
["Homilía despectiva"] = {
278629,
},
["Luminiscencia duradera"] = {
278643,
},
["Mensaje de alivio"] = {
278645,
},
["Llama sagrada"] = {
278655,
},
["Fénix espectral"] = {
278656,
},
["Coro demencial"] = {
278661,
},
["Sofocación camuflada"] = {
278666,
},
["Paraíso perdido"] = {
278675,
},
["As bajo la manga"] = {
278676,
},
["La primera danza"] = {
278681,
},
["Armonía natural"] = {
278697,
},
["Temblores resonadores"] = {
278709,
},
["Llamado de Wa'mundi"] = {
278712,
},
["Espíritus benéficos"] = {
278715,
},
["Inicio repentino"] = {
278721,
},
["Llamado perturbador"] = {
278727,
},
["Meteoro demoníaco"] = {
278737,
},
["Conocimiento prohibido"] = {
278738,
},
["Estragos desoladores"] = {
278747,
},
["Infierno caótico"] = {
278748,
},
["Señor de la guerra"] = {
278752,
},
["Ira hirviente"] = {
278757,
},
["Aluvión temerario"] = {
278758,
},
["Represalia despiadada"] = {
278760,
},
["Fortaleza férrea"] = {
278765,
},
["Raya de Mare Magnum"] = {
278803,
},
["Sagacidad del León"] = {
278806,
},
["Gracia del León"] = {
278815,
},
["Fuerza del León"] = {
278819,
},
["Escalofrío de las runas"] = {
278859,
},
["Turbocargado"] = {
278864,
},
["Pilón de utilidad a cuerda"] = {
278869,
},
["Arrojar vaso tiki"] = {
278872,
278879,
},
["Velo espectral"] = {
278873,
},
["Antenas conductivas"] = {
278874,
},
["Tentáculo venenoso"] = {
278876,
},
["Rocío resonante"] = {
278878,
},
["Pétalo espinoso"] = {
278880,
},
["Borrasca embotellada"] = {
278897,
},
["Abdomen de alebrilla"] = {
278903,
},
["Escama de Rompepiedras"] = {
278907,
},
["Remates certeros"] = {
278908,
},
["Diente finamente aserrado"] = {
278911,
},
["Arrojar pez globo brillante"] = {
278913,
291110,
291112,
291114,
291117,
291119,
},
["Polvo resplandeciente"] = {
278917,
},
["Desarmando"] = {
278927,
},
["Pegaso ardiente"] = {
278966,
},
["Medusa navegante"] = {
278979,
},
["Visión maldita"] = {
279058,
},
["Barril de práctica gnoll"] = {
279063,
},
["Galleta de mascota fantasmal"] = {
279065,
},
["Weary Spirit Binding Return"] = {
279066,
},
["Invocar tótem festivo"] = {
279072,
},
["Medusa disco"] = {
279073,
},
["Pozo ígneo de Akunda"] = {
279076,
},
["Blandido purificador"] = {
279078,
},
["Calavera del viajero"] = {
279083,
},
["Combustión de alimañas"] = {
279092,
},
["Arrojar dispositivo explosivo"] = {
279100,
},
["Comerraíces"] = {
279129,
},
["Poción de batalla de intelecto"] = {
279151,
279164,
},
["Poción de batalla de agilidad"] = {
279152,
279161,
},
["Poción de batalla de fuerza"] = {
279153,
279170,
},
["Poción de batalla de aguante"] = {
279154,
279167,
},
["Brutus"] = {
279171,
},
["Contacto sangriento"] = {
279172,
},
["Anguila abisal"] = {
279205,
},
["Abejorro brisamarina"] = {
279206,
},
["Halcón de Corlain"] = {
279207,
},
["Cochinillo de Drustvar"] = {
279208,
},
["Cola de algodón demente"] = {
279209,
},
["Arácnido dentebilis"] = {
279210,
},
["Papagayo alamagna"] = {
279211,
},
["Perro de pradera mecánico"] = {
279212,
},
["Cachorro de mimbre"] = {
279213,
},
["Cuernoatroz diminuto"] = {
279214,
},
["Muerdespinillas zandalari"] = {
279215,
},
["Larva tragasangre"] = {
279216,
},
["Tragg el Curioso"] = {
279217,
},
["Pequeño Ben'fon"] = {
279218,
},
["Cachorro ranishu"] = {
279219,
},
["Cría de Jani"] = {
279220,
},
["Sapo de pantano"] = {
279221,
},
["Aojador maldito"] = {
279224,
},
["Cría de saurolisco"] = {
279225,
},
["Aleteador azul"] = {
279226,
},
["Punzador de agua fresca"] = {
279227,
},
["Rana carmesí"] = {
279228,
},
["Cangrejo ermitaño con percebes"] = {
279230,
},
["Avispa aguijarénica"] = {
279231,
},
["Cou'pa"] = {
279232,
},
["Azotador carnívoro"] = {
279233,
},
["Azeriti"] = {
279234,
},
["Laterales plateados"] = {
279266,
},
["Entre mandíbulas"] = {
279268,
},
["Encantador"] = {
279270,
},
["[DNT] Kill Credit"] = {
315139,
320384,
321418,
321730,
321733,
385080,
432324,
432325,
433943,
446511,
459811,
460383,
460413,
463245,
463261,
464466,
464625,
464689,
464958,
465088,
465090,
465092,
465132,
465135,
465141,
465146,
468705,
474280,
1246148,
1273041,
1311702,
},
["[DNT] Cancel Aura"] = {
1235598,
},
["Torta de frutas para brutosaurio"] = {
279312,
},
["+20 de ingeniería kultirana"] = {
279347,
},
["Asistente digitalizado"] = {
279359,
},
["Guantelete ornamentado"] = {
279361,
},
["Bomba esporonita"] = {
279367,
},
["Gota de azerita"] = {
279365,
},
["Cautivador"] = {
279366,
},
["Tragón mecanizado"] = {
279368,
},
["Tarántula gigan"] = {
279371,
},
["Cobra reina"] = {
279372,
},
["Armadura de peleón vulpera"] = {
279407,
},
["Estandarte de batalla voldunai"] = {
279408,
},
["Corte de carnicero"] = {
279426,
},
["Ornitosaurio perdido"] = {
279433,
},
["Crustájeo bebé"] = {
279435,
},
["Quest Launch"] = {
279445,
279446,
279497,
285877,
285965,
},
["Faucegador de conquistador"] = {
279454,
},
["Caballo mesteño de las Tierras Altas"] = {
279456,
},
["Caballo mesteño corrupto de las Tierras Altas"] = {
279457,
},
["Vengador crepuscular"] = {
279466,
},
["Cornarrisco brincabismos"] = {
279467,
},
["Sabueso eterno de Qinsho"] = {
279469,
},
["Cuernoatroz cueropálido"] = {
279474,
},
["Redemática 5000"] = {
279490,
},
["Bruma sangrienta"] = {
279524,
},
["Desgarramiento de carne salvaje"] = {
279527,
},
["Melena escalonada"] = {
279552,
},
["Raptor albino presto"] = {
279569,
},
["Parasitador espantácaro"] = {
279576,
},
["Hojas arremolinadas"] = {
279581,
},
["Burrito"] = {
279608,
},
["Partecráneos"] = {
279611,
},
["Reptezno rizado"] = {
279631,
},
["Retoño aldrusiano"] = {
279638,
},
["Espíritu alegre"] = {
279642,
},
["Lombriz del Vacío"] = {
279643,
},
["Orbe joven titán"] = {
279657,
},
["Costrita"] = {
279686,
},
["Puntero láser"] = {
279704,
},
["Furiave"] = {
279723,
},
["Nefastala"] = {
279724,
},
["Esencia de invocación"] = {
279740,
279758,
279764,
279792,
},
["Pergamino de regreso de lujo"] = {
279741,
},
["Verdad interior"] = {
279742,
},
["Ratón robótico"] = {
279765,
},
["Cuidado de la arboleda"] = {
279778,
},
["Lanzamiento óseo"] = {
279786,
},
["Potencial ígneo"] = {
279829,
},
["Haciéndose la muerta"] = {
279843,
},
["Impacto anómalo"] = {
279867,
},
["Alanefasta secacorteza"] = {
279868,
},
["Comandante supremo"] = {
279878,
},
["Presteza de Torga"] = {
279882,
},
["Llamarada explosiva"] = {
279909,
},
["Golpes de palma abierta"] = {
279918,
},
["Vínculo térreo"] = {
279926,
},
["Fozín"] = {
279929,
},
["Cruaquiz"] = {
279930,
},
["Gorro de brasero"] = {
279934,
},
["Estómago hediondo"] = {
279963,
},
["Semblante espectral"] = {
279977,
},
["Máscara de la Hermandad"] = {
279983,
},
["Lanzar roca mágica divertida"] = {
279989,
},
["Maldición de Hiel de corazón"] = {
279997,
},
["Atrapador de almas drust"] = {
280007,
},
["Alimenta al brutosaurio con una sandía primitiva"] = {
280050,
},
["Alimenta al brutosaurio con una brocheta de serpiente"] = {
280051,
},
["Frescura de Ira Helada"] = {
280053,
},
["Blindaje de Forjahonda"] = {
280058,
},
["Blindaje de Roca Negra"] = {
280059,
},
["Grisgrís de bigote de rata"] = {
280064,
},
["Talismán de conejo"] = {
280065,
},
["Cola brincosaltos"] = {
280070,
},
["Barra de granoforte"] = {
280071,
},
["Goma de mascar mentolanza"] = {
280073,
},
["Papas \"saludables\""] = {
280074,
},
["Armadura sin forjar"] = {
280080,
},
["Gong secacorteza"] = {
280084,
},
["Catalejo de ingeniería"] = {
280091,
},
["Bandera de rastreo"] = {
280114,
},
["Disfraz de Kovork"] = {
280121,
},
["Morrión de Molok"] = {
280133,
},
["Brebaje de fuego rápido"] = {
280134,
},
["Aguijón"] = {
280157,
},
["Torrecita de asedio"] = {
280185,
},
["Maquinita de guerra"] = {
280188,
},
["Torre de asedio de juguete"] = {
280190,
},
["Máquina de guerra de juguete"] = {
280196,
},
["Salchicha aojada"] = {
280276,
},
["Salchicha aojada de Hiel de corazón"] = {
280282,
},
["Daga por la espalda"] = {
280284,
},
["Tambor de ritual omgut"] = {
280308,
},
["Fabricar cachorro de mimbre"] = {
280310,
},
["Cría solescama"] = {
280331,
},
["Tunelador sangrita"] = {
280332,
},
["Cría almizclera"] = {
280334,
},
["Caparasal joven"] = {
280335,
},
["Prole de kunchong"] = {
280336,
},
["Correolas luz fría"] = {
280337,
},
["Parasitador voru'kar"] = {
280338,
},
["Explosión atronante"] = {
280380,
},
["Rito sangriento"] = {
280407,
},
["Incitar a la manada"] = {
280410,
},
["Arenas Arremolinadas"] = {
280429,
},
["Archivo de los titanes"] = {
280555,
},
["Matriz láser"] = {
280559,
},
["Gloria en la batalla"] = {
280577,
},
["Furia vengativa"] = {
280579,
},
["Fuerza combinada"] = {
280580,
},
["Voluntad colectiva"] = {
280581,
},
["Enfoque bélico"] = {
280582,
},
["Determinación de Sylvanas"] = {
280598,
},
["Comprobar originalidad"] = {
280608,
352230,
},
["Saltarín mecánico"] = {
280617,
},
["Tragasangre hinchado"] = {
280618,
},
["Fuerza del libertador"] = {
280623,
},
["Último regalo"] = {
280624,
},
["La unión hace la fuerza"] = {
280625,
},
["Resistimos unidos"] = {
280626,
},
["Precisión bélica"] = {
280627,
},
["Dedicación de Anduin"] = {
280628,
},
["Vela de cera para bigotes"] = {
280632,
},
["Caparacubo"] = {
280727,
},
["Sr. Tijeras"] = {
280728,
},
["Garfa vil frenética"] = {
280729,
},
["Corcel corazón noble"] = {
280730,
},
["Legion Legendary - Increase Damage Done"] = {
280737,
},
["Legion Legendary - Increase Healing Done and Damage Done"] = {
280740,
},
["Estandarte de guerra de héroe de Orgrimmar"] = {
280827,
},
["Estandarte de guerra de campeón de Ventormenta"] = {
280828,
},
["Trotador forjado con sangre prestigioso"] = {
281044,
},
["Grímpola gloriosa"] = {
281194,
},
["Ogro embajador"] = {
281266,
},
["Hozenizador"] = {
281302,
},
["Máscara de mono esquelética"] = {
281303,
},
["Admirador"] = {
281372,
},
["Teletransporte: Dazar'alor"] = {
289283,
},
["Vinculación"] = {
281423,
},
["Mejora de procesos"] = {
281543,
281797,
},
["Escrutinio de Landoi"] = {
281544,
},
["Gran compilación de trauma Ley"] = {
281547,
},
["Carro de despojos"] = {
281554,
},
["Agregando"] = {
456535,
456550,
456551,
456552,
456553,
456554,
456555,
456556,
456557,
456558,
456559,
456560,
456561,
456957,
456958,
456959,
456960,
456962,
456963,
456965,
456966,
456967,
456969,
456970,
456971,
456972,
456979,
456980,
456981,
456982,
456983,
456984,
456987,
456988,
456989,
456990,
456991,
456993,
456994,
456995,
456996,
456997,
456998,
456999,
457001,
457002,
457003,
457004,
457005,
457006,
457007,
457008,
464659,
464725,
464726,
464727,
474559,
474561,
474562,
474563,
474572,
474573,
474574,
474576,
474577,
474578,
474579,
474580,
474581,
474582,
474583,
474584,
474585,
474586,
474587,
474588,
474589,
474590,
474591,
474592,
474593,
474594,
474595,
474596,
474599,
474600,
474601,
474605,
474606,
474607,
474608,
474609,
474610,
474611,
474612,
474613,
474614,
474615,
474616,
474617,
474618,
474619,
474620,
474621,
474622,
474623,
474624,
474625,
474626,
474627,
474628,
474629,
1224959,
1224961,
1224962,
1224963,
1224964,
1224965,
1224967,
1224968,
1224970,
1224972,
1224973,
1224974,
1224978,
1224979,
1224981,
1224982,
1224983,
1224985,
1224988,
1224989,
1224990,
1224991,
1224993,
1224994,
1224995,
1224996,
1224998,
1225000,
1225001,
1225061,
1225062,
1225063,
1225064,
1225065,
1225066,
1225067,
1225068,
1225069,
1225070,
1225072,
1225073,
1225076,
1225077,
1225079,
1225080,
1225081,
1225082,
1225083,
1225084,
1225085,
1225087,
1225088,
1225089,
1225090,
1225091,
1225092,
1225093,
1248523,
1248525,
1248526,
1248527,
1248529,
1248531,
1248532,
1248551,
1248552,
1248553,
1248554,
1248555,
1248556,
1248557,
1248558,
1248559,
1248560,
1248561,
1248562,
1248564,
1248565,
1248566,
1248577,
1248578,
1248579,
1248580,
1248581,
1248582,
1248583,
1248584,
1248585,
1248586,
1248587,
1248588,
1248589,
1248590,
1248591,
1248592,
1248593,
1248594,
1261812,
1261816,
1261817,
1261818,
1262069,
1262070,
1262071,
1262072,
1262113,
1262186,
1262188,
1262189,
1262268,
1262270,
1262271,
1262272,
1288603,
1288604,
1288605,
1288606,
1288609,
1288610,
1288611,
1288612,
1288613,
1288614,
1288615,
1288616,
1288617,
1288618,
1288619,
1288620,
1315161,
1315163,
1315173,
1315184,
1315186,
1315188,
},
["La torre sin fin"] = {
281613,
},
["Tajo Mortal"] = {
281712,
},
["Bilis repugnante"] = {
281720,
},
["Brisamarina"] = {
281723,
},
["Buscapolvos del capitán"] = {
281725,
},
["Faja de cadena de ancla"] = {
281726,
},
["Inquietud"] = {
281735,
},
["Vientos alisios"] = {
281841,
},
["Test Pet"] = {
281878,
},
["Sable de guerra negro sañoso"] = {
281887,
},
["Sable de guerra blanco sañoso"] = {
281888,
},
["Corcel óseo blanco sañoso"] = {
281889,
},
["Corcel óseo negro sañoso"] = {
281890,
},
["Pez secreto"] = {
281910,
},
["BUMOMÁTICO 9000"] = {
377680,
},
["Dádiva del viento"] = {
288304,
},
["Infiltrándose"] = {
282119,
},
["Brazales de satén de Combatiente atroz"] = {
282165,
282166,
},
["Cinturón de satén de Combatiente atroz"] = {
282169,
282170,
},
["Pantalones de satén de Combatiente atroz"] = {
282176,
282177,
},
["Mitones de satén de Combatiente atroz"] = {
282192,
282193,
},
["Botas de satén de Combatiente atroz"] = {
282195,
282196,
},
["Capa de satén de Combatiente atroz"] = {
282275,
282276,
},
["Arco de Combatiente atroz"] = {
282278,
282281,
},
["Guardabrazos de malla de Combatiente atroz"] = {
282288,
282289,
},
["Guardarrenes de malla de Combatiente atroz"] = {
282291,
282292,
},
["Leotardos de malla de Combatiente atroz"] = {
282303,
282305,
},
["Guanteletes de malla de Combatiente atroz"] = {
282307,
282308,
},
["Botines de malla de Combatiente atroz"] = {
282310,
282311,
},
["Guardabrazos de cuero de Combatiente atroz"] = {
282313,
282314,
},
["Guardarrenes de cuero de Combatiente atroz"] = {
282319,
282320,
},
["Leotardos de cuero de Combatiente atroz"] = {
282322,
282323,
},
["Guanteletes de cuero de Combatiente atroz"] = {
282325,
282326,
},
["Botines de cuero de Combatiente atroz"] = {
282328,
282329,
},
["Bastón intuitivo de Combatiente atroz"] = {
282344,
282345,
},
["Invocar bombabots de mecha corta"] = {
282460,
},
["Synchronous Thread - Aura"] = {
282465,
},
["Reparación del tiempo"] = {
282473,
},
["Muñeco de práctica Ub3r-mejorado"] = {
282485,
},
["Invocar Ub3r C3ntinela MK X8.0"] = {
282519,
},
["¡Invención!"] = {
298196,
298221,
},
["Destrero kultirano"] = {
282682,
},
["Armadura de escarcha"] = {
433214,
436528,
},
["Coraza umbría"] = {
295271,
},
["Vara de encantamiento de Iwen"] = {
282748,
287494,
},
["Custodia de las profundidades"] = {
292650,
},
["Abrazo oceánico"] = {
282788,
},
["Pellejo de naga"] = {
298441,
298442,
300789,
},
["Blindaje de platino"] = {
299869,
},
["Vasija grabada de Combatiente atroz"] = {
282804,
282805,
},
["Descombobulador de Combatiente atroz"] = {
282807,
282808,
},
["Destructor de aceromenta de Combatiente atroz"] = {
282810,
282811,
},
["Cetro de hechicería de Combatiente atroz"] = {
282855,
282857,
},
["Arma de asta de Combatiente atroz"] = {
282860,
282861,
},
["Faca de Combatiente atroz"] = {
282863,
282864,
},
["Hoja de hechizo de Combatiente atroz"] = {
282866,
282867,
},
["Azotacubiertas de Combatiente atroz"] = {
282869,
282870,
},
["Alfanje de Combatiente atroz"] = {
282872,
282873,
},
["Escudo de Combatiente atroz"] = {
282878,
282879,
},
["Guardabrazos de placas de Combatiente atroz"] = {
283237,
283238,
},
["Ejemplo"] = {
282930,
},
["Ub3r-Módulo: Muñeco de entrenamiento"] = {
283094,
},
["Ub3r-Módulo: Bombabots de mecha corta"] = {
283098,
},
["Ub3r-Módulo: C3ntinela MK X8.0"] = {
283100,
},
["Cabeza de tridente"] = {
283101,
},
["Asta de tridente"] = {
283102,
},
["Leyendo pergamino"] = {
430024,
},
["Guardarrenes de placas de Combatiente atroz"] = {
283240,
283241,
},
["Grebas de placas de Combatiente atroz"] = {
283243,
283244,
},
["Guanteletes de placas de Combatiente atroz"] = {
283247,
283248,
},
["Botas de placas de Combatiente atroz"] = {
283250,
283251,
},
["Vendando"] = {
354656,
},
["Visión de las sombras"] = {
283372,
},
["Invocar cartel"] = {
283455,
291486,
},
["Arrojar bollo de grano ámbar."] = {
283511,
},
["Guadaña de escarcha"] = {
372331,
},
["Globo de caballo"] = {
283740,
},
["Globo de múrloc"] = {
283741,
},
["Globo de lobo"] = {
283744,
},
["Plan de escape de Rhan'ka"] = {
283910,
},
["Copa de vino"] = {
1264653,
},
["Trato de Bwonsamdi"] = {
288186,
},
["Contrato: La Séptima Legión"] = {
284275,
284293,
284294,
},
["Contrato: Los Honorables"] = {
284277,
284296,
284297,
},
["Palabras de Akunda"] = {
284357,
},
["Bundle of Hard Wood Trap (DNT)"] = {
284729,
},
["Reclamar puesto de avanzada"] = {
284919,
284920,
284921,
284922,
284923,
284924,
284925,
284926,
284927,
284928,
284929,
284930,
284932,
},
["Don de N'Zoth"] = {
295689,
},
["Calzones de las profundidades fortalecidos"] = {
285085,
},
["Guantes de las profundidades fortalecidos"] = {
285086,
},
["Botas de brumaescama fortalecidas"] = {
285087,
},
["Grebas de brumaescama fortalecidas"] = {
285088,
},
["Faja de aceromenta fortalecida"] = {
285089,
},
["Musleras de aceromenta fortalecidas"] = {
285090,
},
["Botas de la tempestad fortalecidas"] = {
285091,
},
["Leotardos de la tempestad fortalecidos"] = {
285092,
},
["Calzones de las profundidades templados"] = {
285093,
},
["Guantes de las profundidades templados"] = {
285094,
},
["Botas de brumaescama templadas"] = {
285095,
},
["Grebas de brumaescama templadas"] = {
285096,
},
["Faja de aceromenta templada"] = {
285097,
},
["Musleras de aceromenta templadas"] = {
285098,
},
["Botas de la tempestad templadas"] = {
285099,
},
["Leotardos de la tempestad templados"] = {
285100,
},
["Poción humanizadora"] = {
285343,
},
["Entusiasta de camisetas"] = {
285357,
},
["Piedra de hogar de ancestro lunar"] = {
285362,
},
["Piedra de hogar encantadora de Pies rápidos"] = {
285424,
},
["Electrosacudida"] = {
285469,
},
["Fluir congelado"] = {
285471,
},
["Oleada de kaja'mita"] = {
285475,
},
["Ferocidad de los skrog"] = {
285482,
},
["Poderío de los Faucenegra"] = {
285489,
},
["Seleno"] = {
285495,
},
["Orgullo gurubashi"] = {
285499,
},
["Disfraz de cabeza de dragón azul"] = {
285519,
},
["Disfraz de cabeza de dragón verde"] = {
285520,
},
["Disfraz de cuerpo de dragón azul"] = {
285521,
},
["Disfraz de cuerpo de dragón verde"] = {
285522,
},
["Disfraz de cola de dragón azul"] = {
285523,
},
["Disfraz de cola de dragón verde"] = {
285524,
},
["Bilis corrosiva"] = {
1292185,
},
["Runa vantus: Batalla por Dazar'alor"] = {
285591,
285639,
285640,
285641,
},
["_JKL - Item Targeting Test"] = {
285631,
},
["Máscara tiki encantada"] = {
285644,
},
["Cebo de arenque escarlata"] = {
285706,
},
["Fragmento de Vesara"] = {
285730,
},
["Revelando"] = {
331998,
},
["Apply Equipment"] = {
285842,
},
["Tarántula de Crestagrana"] = {
285843,
},
["Mejora de avanzada"] = {
285881,
285962,
286355,
286412,
286668,
286756,
},
["Runa vantus: Crisol de Tormentas"] = {
285902,
285925,
285926,
285927,
},
["Puro, sin aditivos"] = {
285958,
},
["Piedra de hogar del jardinero noble"] = {
286031,
},
["Festín sanguíneo"] = {
286050,
287110,
287112,
},
["Sombras replicantes"] = {
286121,
},
["Calibrando"] = {
286178,
},
["Decreto de la Luz"] = {
286229,
},
["Capa gastada"] = {
286277,
},
["Piedra de hogar del tragafuegos"] = {
286331,
},
["Salvaguarda de Gladiador"] = {
286341,
},
["Imprecación de Gladiador"] = {
286349,
305251,
305252,
},
["Piedra de hogar del juerguista de la Fiesta de la Cerveza"] = {
286353,
},
["Poder empíreo"] = {
286390,
},
["Portal para mascotas interdimensional"] = {
286438,
},
["Mecántula"] = {
286472,
286478,
286514,
},
["Cachorro de truenagarto"] = {
286482,
},
["Cría de Pa'ku"] = {
286483,
},
["Engendro de Krag'wa"] = {
286484,
},
["Invoca a La Camarera Negra"] = {
286542,
},
["Engrandeciendo"] = {
286559,
},
["Nada personal"] = {
286573,
},
["Cucaracha mecánica"] = {
286574,
},
["Rata leprosa"] = {
286576,
},
["Invoca a La Camarera"] = {
286577,
},
["Perr-O-Alarma"] = {
286582,
},
["Danza de Chi-Ji"] = {
286585,
},
["Tanque miniaraña"] = {
286790,
},
["Cadenas infernales"] = {
286832,
},
["Ánima de mimbre"] = {
286837,
},
["Enfoque resonante"] = {
374543,
},
["Bifocales biónicos 4N1-M4-D0S"] = {
286865,
},
["Bifocales biónicos 4N1-M4-D0S cargados"] = {
286866,
},
["Gafas girapiñones 4N1-M4-D4S"] = {
286868,
},
["Gafas girapiñones 4N1-M4-D4S cargadas"] = {
286869,
},
["Ópticas ortogonales 4N1-M4-D4S"] = {
286871,
},
["Ópticas ortogonales 4N1-M4-D4S cargadas"] = {
286872,
},
["Anteojos sintéticos 4N1-M4-D0S"] = {
286874,
},
["Anteojos sintéticos 4N1-M4-D0S cargados"] = {
286875,
},
["Vial de llamas"] = {
401470,
},
["Piedra de alquimista animada"] = {
286922,
},
["Piedra de alquimista eterna"] = {
286923,
},
["Trueno tectónico"] = {
286949,
},
["Contrabandista"] = {
287028,
287113,
},
["Re-descombobulador"] = {
287052,
},
["Furia de Xuen"] = {
287055,
440837,
},
["Invocación torva"] = {
287059,
},
["Silbato de la brigada de ciudadanos"] = {
287080,
},
["Consecuencias temibles"] = {
287093,
},
["Reparaciones de emergencia"] = {
291077,
},
["Convicción de rectitud"] = {
287126,
},
["Cosecha temprana"] = {
287251,
},
["Resplandor de Luz"] = {
287268,
},
["Indignación de criafría"] = {
287283,
},
["Cristal de maná recogido"] = {
287287,
},
["Cambio de mareas"] = {
287300,
},
["Promesa de liberación"] = {
287336,
},
["Revelación repentina"] = {
287355,
},
["Poción del ojo revelador"] = {
287443,
287448,
287449,
},
["Sombra de Elune"] = {
287467,
},
["Paquete de explosivos"] = {
290190,
},
["Protección envolvente"] = {
287568,
287603,
},
["Baluarte de los ancianos"] = {
287604,
},
["Aspiradora de azerita"] = {
287634,
},
["Brebajes del boticario"] = {
287631,
},
["Fragmentos de caos"] = {
287637,
},
["Hojas resonantes"] = {
287649,
},
["Hambre sin fin"] = {
287662,
},
["¡Por el dio' de la sangre!"] = {
287688,
},
["Estratagema superior"] = {
287699,
},
["Disparos a mansalva"] = {
287707,
336867,
},
["Muerte negada"] = {
287717,
},
["Resguardo empíreo"] = {
287729,
},
["Furia de Thunderaan"] = {
287768,
},
["Púlsar arcano"] = {
287773,
},
["Talismán ankh antiguo"] = {
287774,
},
["Ambidextro"] = {
287803,
},
["Usar cañón de mano improvisado"] = {
287816,
},
["Lucha o fuga"] = {
287818,
},
["Terror de la mente"] = {
287822,
},
["Infusión secreta"] = {
287829,
},
["V.I.G.O.R. activado"] = {
287915,
},
["Sobrecarga oscilante"] = {
287917,
},
["Bálsamo de la naturaleza"] = {
287938,
},
["Corredor"] = {
287997,
},
["Espejo de destino entrelazado"] = {
287999,
},
["Trecker"] = {
288006,
},
["Tanzil"] = {
288009,
},
["Barrera diamantina"] = {
288034,
},
["Pan de bayas silvestres"] = {
288029,
},
["Filete y patatas condimentados"] = {
288033,
},
["Elemental impetuoso"] = {
288046,
},
["Loro de ley"] = {
288054,
},
["Ferocidad desbocada"] = {
288056,
},
["Al acecho"] = {
288079,
},
["Acero frío, sangre caliente"] = {
288080,
},
["Pensamiento raudo"] = {
288121,
},
["F.U.R.I.A."] = {
288173,
},
["Establecer nivel de piedra angular: 14"] = {
288227,
},
["Establecer nivel de piedra angular: 13"] = {
288228,
},
["Establecer nivel de piedra angular: 12"] = {
288229,
},
["Establecer nivel de piedra angular: 11"] = {
288230,
},
["Establecer nivel de piedra angular: 10"] = {
288231,
},
["Establecer mapa de piedra angular: Atal'Dazar"] = {
288235,
},
["Establecer mapa de piedra angular: Puerto Libre"] = {
288237,
},
["Establecer mapa de piedra angular: Reposo de los Reyes"] = {
288239,
},
["Establecer mapa de piedra angular: Santuario de la Tormenta"] = {
288241,
},
["Establecer mapa de piedra angular: Asedio de Boralus"] = {
288242,
},
["Establecer mapa de piedra angular: Templo de Sethraliss"] = {
288243,
},
["Establecer mapa de piedra angular: ¡¡El FILÓN!!"] = {
288244,
},
["Establecer mapa de piedra angular: Bardoma"] = {
288246,
},
["Establecer mapa de piedra angular: Tol Dagor"] = {
288247,
},
["Establecer mapa de piedra angular: Mansión Tarjasenda"] = {
288248,
},
["Agregar afijo de piedra angular: Infestado"] = {
288250,
},
["Invocación de Yu'lon"] = {
289521,
},
["Zarpa afilada de Kimbul"] = {
288328,
},
["Mago de los muertos"] = {
288417,
},
["Zarpabruna"] = {
288438,
},
["Yunque y martillo"] = {
288452,
},
["Centinela de Costa Oscura"] = {
288486,
},
["Quimera de Vallefresno"] = {
288495,
},
["Kodo aterrorizado"] = {
288499,
},
["Sable de la noche umbrío"] = {
288503,
},
["Sable de la noche kaldorei"] = {
288505,
},
["Sable de la noche arenoso"] = {
288506,
},
["Comida de ravasaurio"] = {
288515,
},
["Vida mágica"] = {
288555,
},
["Intuición primitiva"] = {
288570,
},
["Ráfaga de Cyclarus"] = {
288582,
},
["Brincador de marisma azul"] = {
288587,
},
["Brincador de marisma amarillo"] = {
288589,
},
["Detective Ray"] = {
288592,
},
["Gota de agua de Hydrath"] = {
288595,
},
["Antárbol siempreardiente"] = {
288597,
},
["Medusa del Vacío"] = {
288598,
},
["Zur'aj el Agotado"] = {
288600,
},
["Mapa de exploración de la Séptima Legión"] = {
288601,
},
["Mapa de exploración de los Honorables"] = {
288602,
},
["Gloria del alba"] = {
288634,
},
["Caballito de mar de agua salada"] = {
288711,
},
["Vetecuerno petrapiel"] = {
288712,
},
["Alatemible sanguinario"] = {
288714,
},
["Cazador brotasangre"] = {
288720,
},
["Tronaescamas isleño"] = {
288721,
},
["Yegua resucitada"] = {
288722,
},
["Krolusko caparazón de rubíes"] = {
288735,
},
["Krolusko caparazón azur"] = {
288736,
},
["Sable de la luna de la sacerdotisa"] = {
288740,
},
["Poder seductor"] = {
288749,
},
["Transformación caótica"] = {
288754,
},
["Tabla de maderatorcida"] = {
288758,
},
["Almas vinculadas"] = {
288802,
},
["Hojarruna sangrienta"] = {
289339,
},
["Rocola de Meerah"] = {
288851,
},
["Petrapiel bebé"] = {
288867,
},
["Estridador alacuero"] = {
288868,
},
["Necrófago en podredumbre"] = {
288870,
},
["Cachorro lomopincho"] = {
288875,
},
["Hora de segar"] = {
288878,
},
["Cría de plumisombra"] = {
288889,
},
["Vigilaalba albino"] = {
288890,
},
["Zumbador aguijígneo"] = {
288895,
},
["Lord Canington"] = {
288901,
},
["Lenguazote"] = {
288910,
},
["Cariñitos"] = {
288914,
},
["Vástago tronaescamas"] = {
288916,
},
["Octópodo carmesí"] = {
288919,
},
["Pacto traicionero"] = {
288953,
},
["Tomo empapado de sangre de susurros oscuros"] = {
288956,
},
["Prosperar en el caos"] = {
288973,
},
["Sentidos en alerta"] = {
288979,
},
["M.I.D.A.S.-G"] = {
289083,
},
["Atracavientos de Dazar'alor"] = {
289101,
},
["Aro de ojo de kraken infundido"] = {
289174,
},
["Aro de ojo de kraken ornamentado"] = {
289175,
},
["Aro de ojo de kraken enérgico"] = {
289180,
},
["Aro de ojo de kraken eterno"] = {
289181,
},
["Capucha de sobra de forestal oscuro"] = {
291148,
},
["Gas de Kelp'thar"] = {
289209,
},
["Ángel de la resurrección: Brynja"] = {
289277,
},
["RPPM Debug 1"] = {
289281,
},
["RPPM Debug 2"] = {
289285,
},
["RPPM Debug 3"] = {
289287,
},
["RPPM Debug 4"] = {
289289,
},
["Glifo de las mareas"] = {
289312,
289313,
},
["Ráfaga de salvajismo"] = {
289314,
},
["Estrategia de salida"] = {
289322,
},
["Cangrejo gruñón"] = {
289330,
},
["Ancla de mano"] = {
289337,
},
["Glifo de Estela de la Tormenta"] = {
289356,
},
["Vigía velonoche"] = {
289359,
},
["Invocación pandémica"] = {
289364,
},
["Raid Buff and Debuff applications [DNT]"] = {
289369,
},
["Eco de Elune"] = {
289474,
},
["Lustre incandescente"] = {
289522,
},
["Escalofrío perpetuo"] = {
289525,
},
["Caja de música Valiente"] = {
289531,
},
["Bufet de desayuno Colmilloáureo"] = {
289533,
},
["Cuenco de pez globo resplandeciente"] = {
289536,
},
["Mareatormenta glacial"] = {
289555,
},
["Gorilabot reconstruido"] = {
289604,
},
["Araña mecánica reconstruida"] = {
289605,
},
["Cría de albatros"] = {
289606,
},
["Cría de murciélago carmesí"] = {
289622,
},
["Cuervo de cobalto"] = {
289629,
},
["Anguila abisal violeta"] = {
289633,
},
["Bruce"] = {
289639,
},
["Crear araña mecánica"] = {
289815,
},
["Crear gorila mecánico"] = {
289816,
},
["Bombardero de añublo"] = {
289887,
},
["Avientagujas"] = {
289888,
},
["Jarabe de las diez tierras"] = {
289982,
},
["Encantamiento primigenio"] = {
290028,
},
["Pólvora crepuscular"] = {
290031,
},
["Himno de fervor"] = {
290032,
},
["Bramido fortalecedor"] = {
290033,
},
["Succión de tinta"] = {
290118,
},
["Extraer joya"] = {
290119,
},
["Proyectar luz"] = {
290120,
},
["Ub3r-Ensamblaje"] = {
290121,
},
["Soñador silvano"] = {
290132,
},
["Familiar vulpino"] = {
290133,
},
["Hogrus, puerco de la buena suerte"] = {
290134,
},
["Fuegos artificiales del poderío de la Horda"] = {
290151,
},
["Fuegos artificiales de Orgullo de León"] = {
290152,
},
["Transmorfador etéreo"] = {
290154,
},
["Capturando alma"] = {
290219,
},
["Granada de añublo desintoxicado"] = {
290225,
},
["Sello de moneda"] = {
290234,
},
["Pericia del manitas mayor"] = {
290240,
},
["Camino áureo"] = {
290243,
},
["Giratorio"] = {
290247,
290267,
308596,
},
["Luz del Mar"] = {
290249,
},
["Meca-Jockey"] = {
290255,
},
["Recuerdo de altonato"] = {
290280,
},
["Maravilla alada 2.0"] = {
290328,
},
["Examinar gema"] = {
290333,
},
["Sabor de la victoria"] = {
292137,
},
["Ámbar de ocaso"] = {
290364,
},
["Zafiro de luminosidad"] = {
290365,
},
["Esmeralda de vigor"] = {
290367,
},
["Diamante de sustento"] = {
290370,
},
["Topacio estelar"] = {
290371,
},
["Turmalina crepitante"] = {
290372,
},
["Morcilla de Boralus"] = {
290472,
290473,
},
["Juego de té cautivador"] = {
290483,
},
["Juego de caparazones maestro"] = {
290618,
},
["Lanzador de fuegos artificiales de azerita"] = {
290627,
},
["Recibir espada"] = {
292237,
},
["Estandarte de guerra de convocación"] = {
290636,
},
["Resplandor dorado"] = {
455486,
},
["Unidad aérea R-21/X"] = {
290718,
},
["Tallando"] = {
296625,
},
["Piedra de alquimista infundida"] = {
291085,
},
["Piedra de alquimista ornamentada"] = {
291086,
},
["Anteojos sintéticos ornamentados"] = {
291090,
},
["Gafas girapiñones ornamentadas"] = {
291092,
},
["Bifocales biónicos ornamentados"] = {
291094,
},
["Ópticas ortogonales ornamentadas"] = {
291096,
},
["Don Cangrejo"] = {
291203,
},
["Caparaberto"] = {
291214,
},
["Ranita"] = {
291215,
},
["Escamoso"] = {
291223,
},
["Trigger Event: Quest \"Tooling Around Vol'dun\""] = {
291242,
},
["Petrosalmuera ígnea"] = {
291301,
},
["Petrosalmuera ámbar"] = {
291304,
},
["Petrosalmuera de jade"] = {
291305,
},
["Petrosalmuera azur"] = {
291309,
},
["Petrosalmuera violeta"] = {
291310,
},
["Vasija sacra de caminaespíritus"] = {
291371,
},
["Iluminación"] = {
291372,
},
["Extrayendo..."] = {
291485,
},
["Mecarreptador oxidado"] = {
291492,
},
["Garrapétrea"] = {
291513,
},
["Arrojando"] = {
291514,
291624,
298979,
324357,
},
["Espíritu díscolo"] = {
291515,
},
["Cometa"] = {
291517,
},
["Trampa de chatarra"] = {
291552,
378041,
},
["Baoh-Xi"] = {
291533,
},
["Hijo del viento azur"] = {
291537,
},
["Mantarraya de ondas desencadenada"] = {
291538,
},
["Espíritu del manantial"] = {
291547,
},
["Cría del enjambre kor'thik"] = {
291548,
},
["Aguijonero del Resplandor Ámbar"] = {
291549,
},
["Engendro de Garalon"] = {
291553,
},
["Lechigado voraz"] = {
291560,
},
["Reencantando"] = {
291620,
},
["Kill Credit to Player Only"] = {
345526,
},
["Recalibrar"] = {
363152,
},
["Abrir grilletes"] = {
291851,
},
["Lanzar mecanobocado"] = {
291863,
},
["Explosión PEM"] = {
291961,
},
["Transportador ultraseguro: Mecalópolis"] = {
291981,
},
["Trampa de grasa"] = {
292061,
},
["Alga tigre"] = {
292187,
},
["Mantarraya de ondas ankoana"] = {
292407,
},
["Rocaflor"] = {
292408,
},
["Beso de serpiente"] = {
292409,
},
["Regiflor"] = {
292410,
},
["Rayo entumecido azshari"] = {
292419,
},
["Raíz de fango"] = {
292423,
},
["Hoja marina"] = {
292424,
},
["Flor de las mareas"] = {
292425,
},
["Kill Credit: Find a Recipe"] = {
292440,
},
["Nimbo de tormenta"] = {
295812,
},
["Mazo de pieles atronadoras"] = {
292677,
292686,
293076,
},
["Una puntada a tiempo - Hilo síncrono de Delormi"] = {
292767,
},
["Hilo síncrono"] = {
292946,
},
["Pavor"] = {
341492,
},
["Teletransporte: Orgrimmar"] = {
1221356,
1221357,
},
["Dádiva imperecedera de Azeroth"] = {
294951,
298278,
298279,
298280,
},
["Robustez de Obleron"] = {
293025,
298370,
298383,
},
["Robustez de Obleron x2"] = {
293026,
},
["Resguardo inquebrantable"] = {
299538,
299539,
299540,
299541,
},
["Invocación de la Protectora"] = {
299510,
299511,
299512,
299513,
},
["Sentencia de Mecalo"] = {
301013,
},
["Hipnosis prismática"] = {
293404,
},
["Hedor a pescado"] = {
293511,
},
["Piedra de transporte de Silas"] = {
293642,
},
["Gafas de peces secretos"] = {
293671,
},
["Mejorar"] = {
293779,
293780,
361234,
361235,
404501,
404504,
},
["Vial de curación continua de Silas"] = {
293795,
},
["Glifo de luminosidad de Dalaran"] = {
293801,
},
["Poción de prosperidad de Silas"] = {
293945,
293946,
},
["Usando un disfraz"] = {
294043,
306920,
},
["Caja de música del buscador"] = {
294001,
},
["Boca de dragón real"] = {
294038,
},
["Hundidor veloz"] = {
294039,
},
["Piedra de los elementos"] = {
294117,
},
["Mecanogato X-995"] = {
294143,
},
["Rompemundos de obsidiana"] = {
294197,
},
["Vial desintoxicante"] = {
294202,
},
["Mini Nefarian"] = {
294206,
},
["Cascabeles"] = {
294211,
},
["Doti"] = {
294231,
},
["Cecina eléctrica"] = {
294253,
},
["Chispiedra cargada"] = {
294254,
},
["Protocolo Dorsacerado"] = {
294255,
},
["Balón de goma"] = {
294256,
},
["Fez voltejido"] = {
294257,
},
["Babosa marina limosa"] = {
294274,
},
["Nutria limosa"] = {
294275,
},
["Octópodo limoso"] = {
294276,
},
["Colmillo limoso"] = {
294277,
},
["Anguila limosa"] = {
294278,
},
["Cazasombras limoso"] = {
294279,
},
["Cangrejo ermitaño limoso"] = {
294280,
},
["Especias secretas"] = {
295694,
298397,
},
["Sumergir esquirlas"] = {
294350,
},
["Talismán tauren ancestral"] = {
294378,
},
["Parapente de la Alianza"] = {
294383,
},
["Parapente de la Horda"] = {
294384,
},
["Terraburón G99.99"] = {
302861,
},
["Pienso ensanchador"] = {
294422,
298372,
},
["Deterioro de buceo"] = {
294462,
},
["Hoja de sierra equipada"] = {
294703,
},
["Conjunto: Atuendo de luchador"] = {
294522,
294523,
},
["Colmihierro del señor de las bestias"] = {
294568,
},
["Lobo de guerra del señor de las bestias"] = {
294569,
},
["Púas de Obleron"] = {
294578,
298363,
298379,
},
["Púas de Obleron x2"] = {
294587,
},
["Púas de Obleron x3"] = {
294588,
},
["Vientos de Obleron"] = {
294592,
298368,
298381,
},
["Vientos de Obleron x2"] = {
294593,
},
["Vientos de Obleron x3"] = {
294594,
},
["Dije de Obleron"] = {
294597,
298369,
298382,
},
["Dije de Obleron x2"] = {
294600,
},
["Dije de Obleron x3"] = {
294601,
},
["Efimeria de Obleron"] = {
294602,
298371,
298384,
},
["Efimeria de Obleron x2"] = {
294603,
},
["Veneno de Obleron"] = {
294609,
298365,
298380,
},
["Veneno de Obleron x2"] = {
294610,
},
["Poción de sanación costera de luchador"] = {
294622,
},
["Poción de batalla de agilidad de luchador"] = {
294625,
},
["Poción de batalla de fuerza de luchador"] = {
294626,
},
["Poción de batalla de intelecto de luchador"] = {
294627,
},
["Avatar de masacre"] = {
294632,
},
["Avatar de olvido"] = {
294633,
},
["Avatar del guardia de sangre"] = {
294634,
},
["Mención de los Desterrados Arakkoa"] = {
294666,
},
["Mención de la Orden de los despertados"] = {
294671,
},
["Mención de la Sociedad de preservación de Bonvapor"] = {
294675,
},
["Mención de los Acechadores de sable"] = {
294678,
},
["Mención de los Orcos Lobo Gélido"] = {
294680,
},
["Limpiar calcetín de múrloc"] = {
294692,
},
["Mención del Consejo de Exarcas"] = {
294702,
},
["Mención de los Riecráneos"] = {
294704,
},
["Mención de la Defensa Sha'tari"] = {
294705,
},
["Flatulencia"] = {
294717,
},
["Infundir Corazón de Azeroth"] = {
300948,
},
["Botas de placas de Combatiente infame"] = {
294749,
294750,
},
["Guanteletes de placas de Combatiente infame"] = {
294752,
294753,
},
["Grebas de placas de Combatiente infame"] = {
294755,
294756,
},
["Escudo de Combatiente infame"] = {
294758,
294759,
},
["Guardarrenes de placas de Combatiente infame"] = {
294761,
294762,
},
["Guardabrazos de placas de Combatiente infame"] = {
294764,
294765,
},
["Alfanje de Combatiente infame"] = {
294767,
294768,
},
["Azotacubiertas de Combatiente infame"] = {
294770,
294771,
},
["Hoja de hechizo de Combatiente infame"] = {
294773,
294774,
},
["Faca de Combatiente infame"] = {
294776,
294777,
},
["Arma de asta de Combatiente infame"] = {
294779,
294780,
},
["Cetro de hechicería de Combatiente infame"] = {
294782,
294783,
},
["Descombobulador de Combatiente infame"] = {
294785,
294786,
},
["Destructor de aceromenta de Combatiente infame"] = {
294788,
294789,
},
["Vasija grabada de Combatiente infame"] = {
294791,
294792,
},
["Bastón intuitivo de Combatiente infame"] = {
294794,
294795,
},
["Botines de cuero de Combatiente infame"] = {
294797,
294798,
},
["Guanteletes de cuero de Combatiente infame"] = {
294800,
294801,
},
["Leotardos de cuero de Combatiente infame"] = {
294803,
294804,
},
["Guardarrenes de cuero de Combatiente infame"] = {
294806,
294807,
},
["Guardabrazos de cuero de Combatiente infame"] = {
294809,
294810,
},
["Botines de malla de Combatiente infame"] = {
294812,
294813,
},
["Guanteletes de malla de Combatiente infame"] = {
294815,
294816,
},
["Leotardos de malla de Combatiente infame"] = {
294818,
294819,
},
["Guardarrenes de malla de Combatiente infame"] = {
294821,
294822,
},
["Guardabrazos de malla de Combatiente infame"] = {
294824,
294825,
},
["Arco de Combatiente infame"] = {
294827,
294828,
},
["Capa de satén de Combatiente infame"] = {
294830,
294831,
},
["Botas de satén de Combatiente infame"] = {
294833,
294834,
},
["Mitones de satén de Combatiente infame"] = {
294836,
294837,
},
["Pantalones de satén de Combatiente infame"] = {
294839,
294840,
},
["Cinturón de satén de Combatiente infame"] = {
294842,
294843,
},
["Brazales de satén de Combatiente infame"] = {
294845,
294846,
},
["Esfera de supresión"] = {
298292,
298418,
298419,
298420,
},
["Perla de maná inestable"] = {
294930,
},
["Dispositivo de propulsión sumergible"] = {
294985,
},
["Mermelada de medusa"] = {
294994,
},
["Fragmento de enfoque de ápices"] = {
295017,
},
["Estandarte de los Filo Ardiente"] = {
295037,
},
["Recipiente contaminado de vileza"] = {
295042,
},
["Invocar Océano hipercomprimido"] = {
295044,
},
["Toque de la eternidad"] = {
298412,
298414,
298415,
298416,
},
["Phantasma aumentado"] = {
295070,
},
["Phantasma considerable"] = {
295071,
},
["Mención de los Rebanacabezas de Vol'jin"] = {
295101,
},
["Mención de la Mano del Profeta"] = {
295102,
},
["Vitalidad dragada"] = {
295131,
},
["Estela asoladora"] = {
295133,
},
["Zancos"] = {
295154,
},
["Resonancia de veta del mundo"] = {
295160,
295186,
295208,
295209,
298606,
298607,
298609,
298611,
},
["Yugo del Vacío"] = {
295174,
},
["Vinculación maliciosa"] = {
295175,
},
["Arnés de faucerrata"] = {
342780,
},
["Pacto eterno"] = {
295193,
295198,
},
["Esencia de Iris de enfoque"] = {
298618,
298620,
298621,
298623,
},
["Marea ahogante"] = {
295254,
},
["Granada de chatarra"] = {
295294,
},
["Mente devastada"] = {
344662,
},
["Moliendo"] = {
295356,
},
["Garrascarcha acorazado"] = {
295386,
},
["Destrero sangrario"] = {
295387,
},
["Lanza del olvido"] = {
295391,
},
["Brocheta de unagi"] = {
295402,
303788,
},
["Don insidioso"] = {
295501,
295508,
295513,
},
["Resguardo del marinero"] = {
295411,
296456,
},
["Vigor efímero"] = {
295430,
},
["Dolor fantasma"] = {
295446,
},
["Conjunto: Armadura del sendero amarantino"] = {
295447,
},
["Conjunto: Malla de anillas de la cacería atemporal"] = {
295464,
},
["Conjunto: Equipo de batalla onírico inquieto"] = {
295471,
},
["Relearn Engineering Quests - Tool of the Trade (DNT)"] = {
295515,
},
["Relearn Inscription Quests - Tool of the Trade (DNT)"] = {
295516,
},
["Limpieza de Hati"] = {
295523,
},
["Conjunto: Atavío de espíritu sosegado"] = {
295589,
},
["Vaina de hondocoral"] = {
295610,
},
["Equipar escudo"] = {
295646,
},
["Equipar guantes"] = {
295662,
},
["Ídolo dorado"] = {
295732,
},
["Fuerza vital condensada"] = {
299312,
299313,
299314,
299315,
},
["Caparazón decolorado"] = {
295858,
},
["Lección del clarividente"] = {
295948,
},
["Marcador de cronoviaje de Warlords"] = {
295950,
},
["Égida derruida"] = {
295963,
298391,
},
["Miasma curioso"] = {
295965,
298393,
},
["Eco de Azeroth"] = {
295978,
},
["Kill Credit: Chum collected"] = {
295996,
},
["La marea eternamente creciente"] = {
299514,
299515,
299516,
299517,
},
["Artificio del tiempo"] = {
299506,
299507,
299508,
299509,
},
["Poderío esmeralda"] = {
296126,
},
["Pozo de la existencia"] = {
299524,
299526,
299527,
299528,
},
["Recolector de metales raros"] = {
296137,
},
["Veta de osmenita"] = {
296144,
},
["Depósito de osmenita"] = {
296148,
},
["Arrojar baya"] = {
1249627,
},
["Resplandor de escamas angelicales"] = {
296206,
},
["Conducto de vitalidad"] = {
299550,
299551,
299552,
299554,
},
["Fragmento prismático"] = {
296307,
},
["Alma prismática"] = {
296309,
},
["Celda de ánima saqueada"] = {
296316,
},
["Visión de perfección"] = {
298084,
299296,
299297,
299298,
299299,
},
["Legado del sumo sacerdote"] = {
296485,
},
["Erupción del Vacío"] = {
1310208,
},
["Legado de la Hoja de las Sombras"] = {
296499,
},
["Legado del alto señor"] = {
296502,
},
["Legado del señor de la batalla"] = {
296503,
},
["Legado del destripador"] = {
296504,
},
["Legado del señor de la muerte"] = {
296507,
},
["DUCAB-371"] = {
296597,
},
["Llave maestra"] = {
1237238,
},
["Update Phases - The Stuff Dreams Are Made Of"] = {
297205,
},
["Anzuelo sondeador"] = {
296623,
},
["Ensamblando"] = {
296635,
298060,
299619,
307281,
359607,
359716,
366956,
370298,
401085,
},
["Desarmar pescado"] = {
296750,
},
["Halcón Toquesol"] = {
296759,
},
["Summon Mechaspider - Test Drive"] = {
296787,
},
["Mecaciclo modelo W"] = {
296788,
},
["Zapatos para montura inflables"] = {
299971,
},
["Confalón de batalla ramkahen"] = {
296806,
},
["Gualdrapa de jinete cómoda"] = {
300027,
},
["Arcana latente"] = {
296971,
305190,
},
["Tinta conductora"] = {
296963,
},
["Teletransporte a Silithus"] = {
460271,
},
["Cadena de sufrimiento"] = {
297104,
305188,
},
["Festín Especial Sabroso con Todos los Ingredientes Nutritivos"] = {
297048,
297106,
297107,
},
["Ojo de Theras"] = {
297061,
},
["Kakavia fragante"] = {
297074,
},
["\"Gran meca\" de Meca-Dowel"] = {
297080,
},
["Papa portuaria horneada"] = {
297083,
},
["Rissole abisal frito"] = {
297086,
},
["Bil'tong"] = {
297089,
},
["Paracantura"] = {
300031,
},
["Sangre del enemigo"] = {
297969,
297970,
297971,
299039,
},
["Surcabasurales"] = {
297157,
},
["Ánima de vida y muerte"] = {
297365,
298286,
298287,
298288,
},
["Espíritu de preservación"] = {
297961,
297964,
297965,
299149,
},
["Dínamo de anulación"] = {
297384,
298281,
298282,
298284,
},
["Cría de Torcali"] = {
297560,
},
["Sentencia suspendida"] = {
302645,
},
["Placas para pezuñas de paso ligero"] = {
299712,
},
["Mochila cohete de Pernoxidado"] = {
1299345,
},
["Zancos acuáticos de pescador"] = {
299583,
},
["Orbes de cristalium"] = {
297849,
},
["Explotador de Apaleanalgas"] = {
297860,
},
["Propulsor de nado"] = {
297891,
},
["Lanzamiento de esponja"] = {
297894,
},
["Varita de inundación"] = {
297977,
},
["Acuerdo de celeridad"] = {
297989,
298016,
},
["Acuerdo de versatilidad"] = {
297993,
297999,
},
["Acuerdo de maestría"] = {
297995,
298002,
},
["Acuerdo de golpe crítico"] = {
298009,
298011,
},
["8.2 Missions - Horde - Troops Unlocked"] = {
298041,
},
["8.2 Missions - Alliance - Troops Unlocked"] = {
298042,
},
["Piedra de hogar de digitalización holográfica"] = {
298068,
},
["Sellador bentónico"] = {
298109,
},
["Gallina cohete de emergencia"] = {
299099,
},
["Insignia de la Resistencia de Pernoxidado"] = {
298151,
420222,
},
["Zin'antida"] = {
298143,
},
["Poción de batalla de agilidad superior"] = {
298146,
298731,
},
["Poción de batalla de intelecto superior"] = {
298152,
298743,
},
["Poción de batalla de aguante superior"] = {
298153,
298749,
},
["Poción de batalla de fuerza superior"] = {
298154,
298752,
},
["Poción de piel de acero superior"] = {
298155,
298736,
},
["Poción de reconstitución"] = {
298157,
298740,
},
["Égida de las profundidades"] = {
299237,
299238,
299239,
299240,
},
["Ub3r-Módulo: P.O.G.O."] = {
298188,
298255,
},
["Ub3r-Módulo: Ub3r-Espiral"] = {
298189,
298257,
},
["Ub3r-Módulo: Cañón de chatarra"] = {
298191,
298256,
},
["Protocolo de transferencia"] = {
298208,
},
["Arrojar veneno"] = {
298209,
},
["Comprimir veneno"] = {
298210,
},
["Poción de proximidad potenciada"] = {
298225,
298728,
},
["Poción de determinación focalizada"] = {
298317,
298746,
},
["Recuerdos de sueños lúcidos"] = {
299300,
299302,
299304,
299305,
},
["Luz bioluminiscente"] = {
298358,
},
["Mollie"] = {
298367,
},
["Agregar afijo de piedra angular: Segador"] = {
298378,
},
["Savia viva"] = {
298429,
},
["Genialidad del maquinista"] = {
298431,
298433,
300770,
},
["Restauración oceánica"] = {
298438,
298515,
},
["Multiplicador de fuerzas"] = {
298439,
298440,
300788,
},
["Fuerza desatada"] = {
299321,
299322,
299323,
299324,
},
["Reverberaciones persistentes"] = {
298561,
},
["Fisura rajante"] = {
298562,
},
["Temblores violentos"] = {
298563,
},
["Poder del dividemundos"] = {
298564,
},
["El Crisol de Llamas"] = {
298601,
298603,
298604,
298605,
},
["Runa vantus: El Palacio Eterno"] = {
298625,
298639,
298647,
298648,
},
["Bramido vigorizante"] = {
298719,
},
["Polvo crepuscular"] = {
298721,
},
["Encantamiento de las mareas"] = {
298722,
},
["Frasco de las mareas superior"] = {
298836,
298845,
},
["Frasco de las profundidades insondables superior"] = {
298837,
298848,
},
["Frasco del horizonte vasto superior"] = {
298839,
298852,
},
["Frasco de la resaca superior"] = {
298841,
298855,
},
["Frasco místico superior"] = {
298859,
},
["Caldero místico superior"] = {
298861,
298864,
},
["Simulador oceánico"] = {
298869,
},
["Regalo del clarividente"] = {
298884,
},
["Llamarada consumidora"] = {
298891,
},
["Aspecto necrótico"] = {
306095,
},
["Joyatrón 7000"] = {
298926,
298930,
},
["Disfraz de K'thir económico"] = {
298948,
},
["Oblación ígnea"] = {
298952,
},
["Buceador de fallas"] = {
298955,
},
["Piedra de alquimista aplastante"] = {
298996,
},
["Piedra de alquimista ascendido"] = {
298997,
},
["Musleras de osmenita reforzadas"] = {
298999,
},
["Musleras de osmenita a rayas"] = {
299000,
},
["Faja de osmenita reforzada"] = {
299002,
},
["Faja de osmenita a rayas"] = {
299003,
},
["Anteojos sintéticos A5C-3N-D1D0"] = {
299005,
},
["Anteojos sintéticos A5C-3N-D1D0 cargados"] = {
299006,
},
["Gafas girapiñones A5C-3N-D1D0"] = {
299008,
},
["Gafas girapiñones A5C-3N-D1D0 cargadas"] = {
299009,
},
["Bifocales biónicos A5C-3N-D1D0"] = {
299011,
},
["Bifocales biónicos A5C-3N-D1D0 cargados"] = {
299012,
},
["Ópticas ortogonales A5C-3N-D1D0"] = {
299014,
},
["Ópticas ortogonales A5C-3N-D1D0 cargadas"] = {
299015,
},
["Aro de ojo de leviatán aplastante"] = {
299017,
},
["Aro de ojo de leviatán ascendido"] = {
299018,
},
["Botas dragadas reforzadas."] = {
299020,
},
["Botas dragadas a rayas"] = {
299021,
},
["Leotardos dragados reforzados."] = {
299023,
},
["Leotardos dragados a rayas"] = {
299024,
},
["Botas de petrascamas reforzadas"] = {
299026,
},
["Botas de petrascamas a rayas"] = {
299027,
},
["Grebas de petrascamas reforzadas"] = {
299029,
},
["Grebas de petrascamas a rayas"] = {
299030,
},
["Guantes de tejido marino reforzados"] = {
299032,
},
["Guantes de tejido marino a rayas"] = {
299033,
},
["Calzones de tejido marino reforzados"] = {
299035,
},
["Calzones de tejido marino a rayas"] = {
299036,
},
["A rodar"] = {
337294,
},
["Sorprendentemente efectivo"] = {
299087,
},
["Llamar"] = {
1223627,
},
["Varita de absorción"] = {
299101,
},
["Radio del mercado negro encriptada"] = {
299127,
},
["Escanear bancos de datos"] = {
299140,
},
["Pacificador de Mecalópolis"] = {
299158,
},
["Mecanoaraña chataforjada"] = {
299159,
},
["Resistor de Pernoxidado"] = {
299170,
},
["Desgarro espacial."] = {
299306,
299307,
299309,
299310,
},
["Nimbo galvanizado"] = {
299388,
},
["Llamado del fuego"] = {
299391,
},
["Llamado de los relámpagos"] = {
299392,
},
["Llamado de la tierra"] = {
299393,
},
["Gafas de ezzzpectador"] = {
299445,
},
["Pergamino de poder rebosante"] = {
300366,
300384,
},
["Contrato: Ankoanos"] = {
299661,
299665,
},
["Contrato: Los Desencadenados"] = {
299662,
299668,
},
["Contrato: Resistencia de Pernoxidado"] = {
299664,
299671,
},
["Contrato: Rajani"] = {
299672,
308188,
},
["Contrato: Acuerdo de Uldum"] = {
299673,
308189,
},
["Estandarte de Pernoxidado"] = {
299846,
},
["Imán de jalea"] = {
299858,
},
["Quemadura de fusión"] = {
299906,
},
["Bucle lógico de mantenimiento"] = {
299909,
},
["Sortija de bits reiniciadora"] = {
299910,
},
["Cambiar"] = {
299945,
},
["Vejiga llena de aire"] = {
303326,
},
["Resistencia al ácido"] = {
300025,
},
["Capa colorida de Charlatán"] = {
300047,
},
["Estandarte de guerra de la Alianza"] = {
300104,
},
["Confalón de guerra de la Alianza"] = {
300108,
},
["Bucle lógico de sinergia"] = {
300123,
},
["Bucle lógico de división"] = {
300124,
},
["Bucle lógico de recursión"] = {
300125,
},
["Sortija de bits revolucionada"] = {
300126,
},
["Sortija de bits interruptora"] = {
300127,
},
["Sortija de bits protectora"] = {
300128,
},
["Amo de la basura"] = {
300134,
},
["Piedra de detección"] = {
300539,
},
["Deflectores anodizados"] = {
300140,
},
["Confalón de guerra de la Horda"] = {
300141,
},
["Cubremuñecas de hiperhilo"] = {
300142,
301564,
},
["Superconductores bañados en oro"] = {
300143,
},
["Estandarte de guerra de la Horda"] = {
300144,
},
["Inducción electroestática"] = {
300145,
},
["Acechalgas boca de dragón"] = {
300146,
},
["Boca de dragón hondocoral"] = {
300147,
},
["Deslizador silencioso"] = {
300149,
},
["Fabius"] = {
300150,
},
["Buscaprofundo tintescamas"] = {
300151,
},
["Semental de las mareas carmesí"] = {
300153,
},
["Semental de las mareas plateado"] = {
300154,
},
["Mecanogarra de utilidad"] = {
301054,
},
["Microbot XD"] = {
301055,
},
["Mochila antigravedad"] = {
302677,
},
["Torreta de bolsillo de Pernoxidado"] = {
302841,
},
["Pandilla de molestrones"] = {
302882,
378032,
},
["Vástago fantasmal"] = {
300367,
},
["Viaje a Tiragarde"] = {
300372,
},
["Minimante"] = {
300387,
},
["Rejuvenecedor"] = {
330615,
},
["Sudario de determinación"] = {
300470,
317388,
317389,
317407,
317408,
317409,
317410,
317411,
317412,
317413,
317414,
317415,
317416,
317417,
317418,
317419,
},
["Mejorar sinapsis"] = {
300612,
},
["Crear gloria creciente"] = {
300692,
},
["Alma resistente"] = {
300695,
},
["Poción de furia desbocada"] = {
300714,
300751,
},
["Puerta de sombras"] = {
441570,
441571,
},
["Poción de alivio salvaje"] = {
300741,
300754,
},
["Crear corraíz"] = {
300798,
},
["Mareas arremolinadas"] = {
300805,
},
["Baluarte místico"] = {
300813,
},
["Compendio altonato del Gran Cataclismo"] = {
300830,
},
["Compendio altonato de tormentas"] = {
300913,
},
["Brinquito aventurero"] = {
300934,
},
["Batería de maná ingeniosa"] = {
300969,
},
["Hincador zanj'ir"] = {
301015,
},
["Algaleta"] = {
301020,
},
["Caparazón diamantino reluciente"] = {
301021,
},
["Buscanidos garrarena"] = {
301022,
},
["Caparazón titilante perlalescente"] = {
301023,
},
["Caparazón titilante lustroso"] = {
301024,
},
["Caparazón titilante brillante"] = {
301025,
},
["Aguijoneador cantaespín"] = {
301026,
},
["Pesadilla cuevaoscura"] = {
301027,
},
["Devorador cantaespín"] = {
301028,
},
["Emboscador apagado"] = {
301029,
},
["Engendro de Nalaada"] = {
301030,
},
["Ansiasangre demente"] = {
301031,
},
["Frenesí faucedaga"] = {
301032,
},
["Octópodo sin nombre"] = {
301033,
},
["Caparazón blando de amatista"] = {
301034,
},
["Caparazón blando primástico"] = {
301035,
},
["Babosa marina luzúmida"] = {
301036,
},
["Serpentino"] = {
301037,
},
["Furia marina"] = {
301038,
},
["Tormentira"] = {
301039,
},
["Fortaleza de arena"] = {
301040,
},
["Hidra de escamas"] = {
301041,
},
["Murgle"] = {
301042,
},
["Renacuajo necroaleta"] = {
301043,
},
["Algan petrosalmuera"] = {
301044,
},
["Algan en ciernes"] = {
301045,
},
["Azotezno de coral"] = {
301046,
},
["Anguila sigilosa"] = {
301047,
},
["Cría ahogada"] = {
301048,
},
["Snorf dorado"] = {
301049,
},
["Mordisqueador nievesuave"] = {
301050,
},
["Hocicote pelorrancio"] = {
301051,
},
["OOX-35/MG"] = {
301052,
},
["Robomano perdida"] = {
301053,
},
["Microbot 8D"] = {
301056,
},
["Masticahuesos"] = {
301136,
},
["Rondabot aracnoide"] = {
301137,
},
["Céfiro de la cima"] = {
301157,
},
["Moquito resonante"] = {
301162,
},
["XP - Hunter Akana"] = {
301205,
},
["XP - Farseer Ori"] = {
301206,
},
["XP - Bladesman Inowari"] = {
301207,
},
["Llenar"] = {
301275,
},
["Poción de sanación abisal"] = {
301308,
301312,
},
["Rueda dentada metalcrispy"] = {
301358,
},
["Manta de montura de brisamarina"] = {
301367,
},
["Mecabocados"] = {
301392,
},
["Púa perforadora"] = {
379983,
},
["Obtener escama cargada"] = {
301522,
},
["Escalofrío venenoso"] = {
301576,
},
["Poción de sanación espiritual"] = {
307192,
},
["Reliquia del Imperio Negro"] = {
301628,
},
["Ecos de Gladiador"] = {
301641,
},
["Vínculo esencial"] = {
444666,
444667,
},
["Poción de maná espiritual"] = {
307193,
},
["Relámpago teselado"] = {
301753,
},
["Temblores venenosos"] = {
301834,
},
["Pintabot naranja"] = {
301892,
},
["Pintabot azul"] = {
301893,
},
["Pintabot verde"] = {
301894,
},
["Poción de claridad mental"] = {
301981,
},
["Vejiga llena de agua"] = {
301984,
},
["Eructador truculento"] = {
301985,
},
["Ziggy"] = {
301992,
},
["Maligno de cripta"] = {
301996,
},
["Rellenar"] = {
339799,
},
["Aullador"] = {
302003,
},
["Cuero dragado"] = {
302010,
},
["Petrascamas"] = {
302015,
},
["BUM-TÁSTICO 3000"] = {
302021,
},
["Alavacío incorrupto"] = {
302143,
},
["Mapa del tesoro perdido de Zem'lan"] = {
302150,
302933,
},
["Compendio altonato de mareas arremolinadas"] = {
302187,
},
["Blindaje de mecaciclo recuperado"] = {
302258,
},
["Corazón de campeón"] = {
302273,
},
["Dispositivo de guía remoto"] = {
302307,
302308,
},
["Caja de cambios mejoradora de perfección"] = {
302348,
},
["Resistencia a la escarcha"] = {
302357,
},
["Cebovil de peces"] = {
302358,
},
["Acrobacias en el fondo marino"] = {
302359,
},
["Navegación interoceánica"] = {
302360,
},
["Garfatormenta de alabastro"] = {
302361,
},
["Alatrueno de alabastro"] = {
302362,
},
["Ánima de vida concentrada"] = {
343816,
},
["Suministros de comerciante"] = {
302380,
},
["Instintos elementales"] = {
302381,
},
["Daño a aberraciones"] = {
302382,
},
["Corredor del fondo del mar"] = {
302383,
},
["Resucitar salud"] = {
302385,
},
["Mini Azeroth: Izira Juratuercas"] = {
303052,
},
["Mini Azeroth: Bondo Bloquezote"] = {
303058,
},
["Mini Azeroth: Tuercabot"] = {
303144,
},
["Mini Azeroth: Roadtrogg"] = {
303035,
},
["Base de Mini Azeroth: Mecalópolis"] = {
302445,
},
["Mini Azeroth: Sobrechispa"] = {
303054,
},
["Mini Azeroth: Gazlowe"] = {
303053,
},
["Mini Azeroth: HK-8"] = {
303057,
},
["Mini Azeroth: Rey Mecalo"] = {
303055,
},
["Mini Azeroth: Erazmin"] = {
303056,
},
["Mini Azeroth: Cork Stuttguard"] = {
303060,
},
["Mini Azeroth: Astroengranaje"] = {
303062,
},
["Piernas de nadador"] = {
302459,
},
["Navegación intraoceánica"] = {
302467,
},
["Escáner cuasi-facético"] = {
302476,
},
["Kill Credit: Scrying Stone used"] = {
302481,
},
["Relicario acuoso"] = {
304545,
},
["Sangre aglomerada de los aniquilados"] = {
302498,
},
["Ambientalista bentónico"] = {
302502,
},
["Mini Azeroth: Naeno Megaaplaste"] = {
303059,
},
["Inundación creciente"] = {
302579,
306146,
},
["Mini Azeroth: Explositrón"] = {
303061,
},
["Negociación del Vacío"] = {
302696,
},
["Trofeo de la Panzada cervecera de la Fiesta de la Cerveza"] = {
362988,
},
["Dentellada de Leviatán"] = {
302773,
},
["Tempestad arcana"] = {
304471,
},
["Algas luminosas"] = {
302776,
},
["Mini Azeroth: Saffroneta"] = {
303063,
},
["Flor seductora"] = {
302906,
},
["Invocar zoatroide"] = {
302918,
},
["Succionar"] = {
324003,
},
["Potencia prodigiosa"] = {
302986,
302988,
},
["Regeneración inestable"] = {
302987,
},
["Pintura irradiada"] = {
303003,
},
["Corazón arcano"] = {
303006,
},
["Leal hasta el final"] = {
303007,
},
["Mareas ondulantes"] = {
303008,
},
["Acercar"] = {
303011,
},
["Hondocoral florecido"] = {
303020,
},
["Rociabot 0D"] = {
303023,
},
["Declarar edicto"] = {
303028,
},
["Edictos de los Infieles"] = {
303036,
},
["Expandir piezas de repuesto"] = {
303112,
},
["Pez globo en explosión"] = {
303133,
},
["Cazador de pesadillas"] = {
303134,
},
["Resource Proc Spell (DNT)"] = {
303137,
},
["Mini Azeroth: Pascal-R3Y"] = {
303169,
},
["Mini Azeroth: Bestiabot"] = {
303172,
},
["Visión de muerte"] = {
303277,
303455,
},
["Vaina ceremonial ankoana"] = {
303325,
},
["Flor marina vibrante"] = {
303334,
},
["Espinas paralizantes"] = {
303350,
305191,
},
["Fez"] = {
303352,
},
["Carga bioelétrica"] = {
303353,
},
["Frenesí delirante"] = {
303356,
},
["Saeta venenosa"] = {
303358,
},
["Lanza temblorosa"] = {
303361,
},
["Experiencia de guardianes desencadenados"] = {
303362,
},
["Experiencia de guardianes ankoanos"] = {
303426,
},
["Máscara ignota del temerario"] = {
303459,
},
["Coral sanguinario"] = {
303499,
444435,
444455,
},
["Desenredando"] = {
303515,
428913,
428974,
428977,
428979,
},
["Reconociendo"] = {
303522,
},
["Acechado"] = {
1305858,
1306258,
1306275,
},
["Cangrejo ermitaño inusualmente sabio"] = {
303541,
},
["Coral afilado"] = {
303564,
303573,
304877,
},
["Máscara ignota del agonizante"] = {
303600,
},
["Elementalezno irradiado"] = {
303608,
},
["Rellenando…"] = {
303688,
},
["Herbadusa luminosa"] = {
303696,
},
["Tormenta de la Eterna"] = {
303718,
303732,
303733,
303734,
303735,
},
["Obrera mielomo"] = {
303766,
},
["Madre de la colmena mielomo"] = {
303767,
},
["Robobóveda blindada"] = {
303784,
},
["Conflicto y discordia"] = {
303834,
303835,
303836,
303837,
},
["Anillo de amante maldito"] = {
303854,
304922,
},
["Caracola abisal"] = {
303856,
303857,
},
["Odio por su corte"] = {
303872,
},
["Recompensa rara comprada"] = {
303882,
},
["Flag Tracking Quest [DNT]"] = {
455457,
455458,
455459,
455460,
455462,
455463,
1255976,
1305952,
},
["Carnívoro de las profundidades"] = {
303893,
},
["Defensas anguilectrificadas"] = {
303919,
},
["Influencia del encantador"] = {
303937,
},
["Electromordido"] = {
303953,
},
["Mapa de la última veta del mundo"] = {
303988,
303989,
},
["Una pequeña llave de relojería"] = {
303990,
},
["Iluminando"] = {
303992,
},
["Lectura"] = {
303993,
343890,
353824,
354222,
356203,
356208,
356214,
356215,
356216,
356258,
356373,
356615,
359657,
359658,
359706,
366983,
383901,
383902,
383903,
383904,
383905,
383906,
383907,
383908,
383909,
383910,
383911,
450934,
450935,
450936,
450937,
450938,
450940,
450942,
450943,
450944,
450945,
450947,
470494,
1259300,
1259301,
1259302,
1259303,
1259305,
1259306,
1259307,
1259308,
1259309,
1259310,
1259313,
},
["Libro de los Desencadenados"] = {
303994,
},
["Talismán tallado ankoano"] = {
303995,
},
["Tamizando"] = {
303998,
},
["Glifo de profundidades oscuras"] = {
304029,
304030,
},
["Glifo de furia humeante"] = {
304032,
304033,
},
["Glifo de olas frías"] = {
304035,
304036,
},
["Pez descarriado fermentado"] = {
304037,
},
["Glifo de abejas temibles"] = {
304042,
},
["Abejas temibles"] = {
304041,
},
["Vejiga llena de pintura"] = {
304102,
},
["Terror del mar"] = {
304108,
},
["Vigor belicoso"] = {
304109,
},
["Chatarra oxidada"] = {
304110,
},
["Chispa de los elementos"] = {
304112,
},
["Esporas gangrenosas"] = {
304114,
},
["Vaporización a músculo"] = {
304115,
},
["Pelear o volar"] = {
304116,
},
["Piedra de afilar envenenada"] = {
304117,
},
["Taladro de minería mejorado"] = {
304118,
},
["Bracero"] = {
304119,
},
["Velocidad líquida"] = {
304120,
},
["Matanza natural"] = {
304122,
},
["Equilibrio natural"] = {
304124,
},
["Medicina de hierbas"] = {
304126,
},
["Defensor de Pandaria"] = {
304134,
},
["Descanso de la naturaleza"] = {
304139,
},
["Distintivo del cazador de magos"] = {
304146,
},
["Conversión de hechizos"] = {
304151,
},
["Recuerdo de las profundidades"] = {
304550,
},
["Botas de placas de Combatiente sobrenatural"] = {
306086,
306087,
},
["Guanteletes de placas de Combatiente sobrenatural"] = {
306084,
306085,
},
["Grebas de placas de Combatiente sobrenatural"] = {
306082,
306083,
},
["Escudo de Combatiente sobrenatural"] = {
306310,
306312,
},
["Guardarrenes de placas de Combatiente sobrenatural"] = {
306080,
306081,
},
["Guardabrazos de placas de Combatiente sobrenatural"] = {
306078,
306079,
},
["Alfanje de Combatiente sobrenatural"] = {
305852,
305853,
},
["Azotacubiertas de Combatiente sobrenatural"] = {
305850,
305851,
},
["Hoja de hechizo de Combatiente sobrenatural"] = {
305848,
305849,
},
["Faca de Combatiente sobrenatural"] = {
305846,
305847,
},
["Arma de asta de Combatiente sobrenatural"] = {
305844,
305845,
},
["Arena cálida"] = {
304369,
},
["Sombrescama"] = {
304370,
},
["Símbolo de Gral"] = {
304372,
},
["Juego de cena del Palacio Eterno"] = {
304373,
},
["Botines de cuero de Combatiente sobrenatural"] = {
304413,
304414,
},
["Guanteletes de cuero de Combatiente sobrenatural"] = {
304416,
304417,
},
["Leotardos de cuero de Combatiente sobrenatural"] = {
304419,
304420,
},
["Guardarrenes de cuero de Combatiente sobrenatural"] = {
304422,
304423,
},
["Guardabrazos de cuero de Combatiente sobrenatural"] = {
304425,
304426,
},
["Botines de malla de Combatiente sobrenatural"] = {
304428,
304429,
},
["Guanteletes de malla de Combatiente sobrenatural"] = {
304431,
304432,
},
["Leotardos de malla de Combatiente sobrenatural"] = {
304434,
304435,
},
["Guardarrenes de malla de Combatiente sobrenatural"] = {
304437,
304438,
},
["Guardabrazos de malla de Combatiente sobrenatural"] = {
304440,
304441,
},
["Arco de Combatiente sobrenatural"] = {
304443,
304444,
},
["Pez saltarín"] = {
304502,
},
["Expositor de armas zanj'ir"] = {
304504,
},
["Señal de advertencia shirakess"] = {
304505,
},
["Kill Credit: Third Page Found"] = {
304518,
},
["Kill Credit: Second Page Found"] = {
304519,
},
["Kill Credit: First Page Found"] = {
304520,
},
["Guantes de tejido marino perturbadores"] = {
304559,
},
["Guantes de tejido marino enloquecedores"] = {
304560,
},
["Guantes de tejido marino siniestros"] = {
304561,
},
["Calzones de tejido marino perturbadores"] = {
304562,
},
["Calzones de tejido marino enloquecedores"] = {
304563,
},
["Calzones de tejido marino siniestros"] = {
304564,
},
["Capa de satén de Combatiente sobrenatural"] = {
304566,
304567,
},
["Botas de satén de Combatiente sobrenatural"] = {
304569,
304570,
},
["Mitones de satén de Combatiente sobrenatural"] = {
304572,
304573,
},
["Pantalones de satén de Combatiente sobrenatural"] = {
304575,
304576,
},
["Cinturón de satén de Combatiente sobrenatural"] = {
304578,
304579,
},
["Brazales de satén de Combatiente sobrenatural"] = {
304581,
304582,
},
["Lámpara marina sondaluz"] = {
304620,
},
["Disciplina de la Cuchilla marina"] = {
304628,
},
["Cazador de profundidades"] = {
304637,
},
["Usar elevador: Piso 05"] = {
304641,
},
["Llave del elevador: Piso 10"] = {
304642,
},
["Llave del elevador: Piso 15"] = {
304643,
},
["Llave del elevador: Piso 20"] = {
304644,
},
["Caparazón brillaspina"] = {
304660,
},
["Cobertura de fango"] = {
304662,
},
["Baba fangosa"] = {
304663,
},
["Escudo de Scamavolt"] = {
304665,
},
["Guardia de mareas"] = {
304668,
},
["Tótem de mar"] = {
304672,
},
["Tótem de tormenta marina"] = {
304675,
},
["Glándula secretora de olor de boca de dragón"] = {
304692,
},
["Aleta alfa"] = {
304696,
},
["Golpe de caparazón"] = {
304697,
},
["Perla abisal"] = {
304699,
},
["Conchafilada"] = {
304701,
},
["Aletas afiladas"] = {
304711,
},
["Gota de las mareas"] = {
304715,
305271,
},
["Celda de ánima voraz"] = {
304898,
},
["Arnés de sabueso almamuerta"] = {
343635,
},
["Tañido divino"] = {
440337,
},
["Transmogurador"] = {
305123,
},
["Orbe de restauración de cordura"] = {
307870,
},
["Bastón intuitivo de Combatiente sobrenatural"] = {
305170,
305171,
},
["Serpiente negra de N'Zoth"] = {
305182,
},
["Rastrear alma"] = {
305453,
},
["Crear viudalia"] = {
305580,
},
["Mecazancudo de Mecalópolis"] = {
305592,
},
["Redimensionamiento"] = {
305716,
325346,
},
["Crear antorcha de la vigilia"] = {
305761,
},
["Crear estrella mortal"] = {
305764,
},
["Botas de cuero dragado enloquecedoras"] = {
305795,
},
["Botas de cuero dragado perturbadoras"] = {
305796,
},
["Leotardos de cuero dragado enloquecedores"] = {
305798,
},
["Leotardos de cuero dragado siniestros"] = {
305799,
},
["Grebas de petrascamas perturbadoras"] = {
305800,
},
["Botas de petrascamas siniestras"] = {
305801,
},
["Botas de petrascamas enloquecedoras"] = {
305802,
},
["Botas de petrascamas perturbadoras"] = {
305803,
},
["Leotardos de cuero dragado perturbadores"] = {
305804,
},
["Botas de cuero dragado siniestras"] = {
305805,
},
["Grebas de petrascamas enloquecedoras"] = {
305806,
},
["Grebas de petrascamas siniestras"] = {
305807,
},
["Resguardo de la muerte necrótico"] = {
305824,
306200,
},
["Faja de osmenita siniestra"] = {
305838,
},
["Faja de osmenita enloquecedora"] = {
305839,
},
["Faja de osmenita perturbadora"] = {
305840,
},
["Musleras de osmenita siniestras"] = {
305841,
},
["Musleras de osmenita enloquecedoras"] = {
305842,
},
["Musleras de osmenita perturbadoras"] = {
305843,
},
["Destructor de aceromenta de Combatiente sobrenatural"] = {
305858,
305859,
},
["Descombobulador de Combatiente sobrenatural"] = {
305861,
305862,
},
["Cetro de hechicería de Combatiente sobrenatural"] = {
305937,
305938,
},
["Gafas girapiñones primordiales"] = {
305940,
},
["Gafas girapiñones superiores"] = {
305941,
},
["Gafas girapiñones A-N0M-A-L1A"] = {
305942,
},
["Anteojos sintéticos primordiales"] = {
305943,
},
["Anteojos sintéticos superiores"] = {
305944,
},
["Anteojos sintéticos A-N0M-A-L1A"] = {
305945,
},
["Ópticas ortogonales primordiales"] = {
305946,
},
["Ópticas ortogonales superiores"] = {
305947,
},
["Ópticas ortogonales A-N0M-A-L1A"] = {
305948,
},
["Bifocales biónicos primordiales"] = {
305949,
},
["Bifocales biónicos superiores"] = {
305950,
},
["Bifocales biónicos A-N0M-A-L1A"] = {
305951,
},
["Vasija grabada de Combatiente sobrenatural"] = {
305953,
305954,
},
["Aro de ojo de leviatán incomparable"] = {
305980,
},
["Aro de ojo de leviatán activado"] = {
305981,
},
["Aro de ojo de leviatán desatado"] = {
305982,
},
["Piedra de alquimista incomparable"] = {
305992,
},
["Piedra de alquimista activada"] = {
305993,
},
["Piedra de alquimista desatada"] = {
305994,
},
["Leyendo piedra de pecados"] = {
306069,
},
["Armadura de personal X-52"] = {
306131,
313633,
},
["Orbe de animateria"] = {
306318,
},
["Gruñidor Lobo Gélido"] = {
306421,
},
["Hiena de caravana"] = {
306423,
},
["[DNT] Start Conversation"] = {
331128,
331135,
331137,
331139,
},
["Dulce etéreo"] = {
306426,
},
["Elixir de Miko Kakador"] = {
306464,
},
["Runa vantus: Ny'alotha, la Ciudad Despierta"] = {
306481,
306482,
306483,
306506,
},
["Frenesí espumoso"] = {
306548,
},
["[DNT] Dark Sermon Cover"] = {
306619,
},
["Decreto elíseo"] = {
440341,
},
["Drenar ánima"] = {
310984,
},
["Potenciar Ashjra'kamas"] = {
307026,
},
["Caldero eterno"] = {
307087,
307151,
307153,
307154,
307157,
},
["Poción de agilidad espectral"] = {
307159,
},
["Poción de sombras endurecidas"] = {
307160,
},
["Poción de claridad espiritual"] = {
307161,
},
["Poción de intelecto espectral"] = {
307162,
},
["Poción de aguante espectral"] = {
307163,
},
["Poción de fuerza espectral"] = {
307164,
},
["Contraveneno espiritual"] = {
307165,
},
["Frasco de poder espectral"] = {
307185,
},
["Aceite de núcleo sombrío"] = {
320798,
},
["Aceite de embalsamador"] = {
321389,
},
["Aprendiendo los secretos de N'Zoth"] = {
315104,
},
["Piedra sombría"] = {
307143,
},
["Piedras a mena"] = {
307144,
},
["Frasco eterno"] = {
307166,
},
["Frasco espectral de aguante"] = {
307187,
},
["Poción de visión de las sombras"] = {
307196,
},
["Vacío resonante"] = {
318280,
318485,
318486,
1225880,
},
["Saltajunglas de expedicionario"] = {
307256,
},
["Surcadunas de expedicionario"] = {
307263,
},
["Rikki"] = {
307264,
},
["Tótem magnificador"] = {
307378,
},
["Poción de exorcismos potenciados"] = {
307494,
},
["Poción de fuego fantasma"] = {
307495,
},
["Poción de despertar divino"] = {
307496,
},
["Poción de fijación letal"] = {
307497,
},
["Ensamblar mazo tonal"] = {
307426,
},
["Chispa radiante"] = {
440336,
},
["Limpiar campanilla"] = {
307486,
},
["Sylbranquias"] = {
307654,
},
["Aletanduin"] = {
307655,
},
["Llave maestra de lestrita"] = {
346245,
},
["Sirviente de N'Zoth"] = {
313172,
},
["EotJ: Add Points (200)"] = {
307836,
},
["EotJ: Add Points (300)"] = {
307838,
},
["Lanza de Bastión"] = {
440331,
},
["Permavermis embrujado"] = {
307932,
},
["Conjunto: Equipo de batalla de valor"] = {
308006,
},
["Conjunto: Vestiduras Calígine"] = {
308007,
},
["Conjunto: Los elementos"] = {
308008,
},
["Conjunto: Armadura de arte sombrío"] = {
308009,
},
["Conjunto: Vestimentas del devoto"] = {
308010,
},
["Conjunto: Armadura Forjaluz"] = {
308011,
},
["Conjunto: Atavío de magister"] = {
308012,
},
["Conjunto: Armadura de acechabestias"] = {
308013,
},
["Conjunto: Vestiduras de Corazón Salvaje"] = {
308014,
},
["Documentos capturados"] = {
308022,
},
["Localizador de resonancia"] = {
308023,
},
["Vermizo de ánima"] = {
308067,
},
["Esparcimiento de esporas"] = {
308071,
},
["Ruiditos, la chillona"] = {
308078,
},
["Yun, el Suertudo"] = {
308087,
},
["15.º aniversario de WoW"] = {
308212,
},
["Globos de aniversario rojos"] = {
308217,
},
["Globos de aniversario azules"] = {
308218,
},
["Broche afilado"] = {
308219,
},
["Margarita"] = {
308369,
},
["Festín sorprendentemente sabroso"] = {
308458,
},
["Festín de hedonismo glotón"] = {
308403,
308462,
},
["Kill Credit: Fragment Collected"] = {
308551,
319846,
319847,
},
["Ilusión: Arenas punzantes"] = {
308594,
},
["Ilusión: Escalofrío de ánima"] = {
308706,
},
["Piedra de hogar del viajero eterno"] = {
308742,
},
["Omnividente de Ny'alotha"] = {
308814,
},
["Abeja en una botella"] = {
308817,
},
["Piedra de hogar a Tranquillien"] = {
308841,
},
["Agregar afijo de piedra angular: Cautivador"] = {
308844,
},
["Ensamblaje en construcción"] = {
308879,
},
["Cuero calloso pesado"] = {
308897,
},
["[DNT]"] = {
1271534,
1271535,
},
["Toque de Therazane"] = {
308911,
},
["Toque del Señor del Hielo"] = {
308912,
},
["Arcana ígnea"] = {
308913,
},
["Toque arcano"] = {
308915,
},
["Lei del Vivificador"] = {
308917,
},
["Coloso naval chocón"] = {
308921,
},
["Acorazado chocón"] = {
308922,
},
["Acebo silvestre"] = {
308923,
},
["Tambores de ferocidad mortal"] = {
309658,
},
["Cinturón flojo"] = {
309222,
},
["Aplicando arcilla"] = {
309343,
},
["Dedos pegajosos"] = {
309429,
},
["Glifo de porciones generosas"] = {
309443,
},
["Porciones generosas"] = {
309441,
},
["Popi"] = {
309516,
},
["Aleteadora soldorada"] = {
309519,
},
["Hespérido carmesí"] = {
309522,
},
["Recolección de Shadowlands"] = {
309524,
},
["Fuerza eterna"] = {
309526,
},
["Velocidad fortificada"] = {
309528,
},
["Evasión fortificada"] = {
309530,
},
["Robo de vida fortificado"] = {
309531,
},
["Caminante de almas ágil"] = {
309532,
},
["Agilidad eterna"] = {
309534,
},
["Baluarte eterno"] = {
309535,
},
["Cardenal negro"] = {
309563,
},
["Intelecto eterno"] = {
309609,
},
["Regreso velado"] = {
309610,
},
["Principio de golpe crítico"] = {
309616,
},
["Principio de celeridad"] = {
309617,
},
["Principio de maestría"] = {
309618,
},
["Principio de versatilidad"] = {
309619,
},
["Fuerza lóbrega"] = {
309620,
},
["Gracia eterna"] = {
309621,
},
["Vigor ascendido"] = {
309622,
},
["Revelación pecadora"] = {
309623,
},
["Guía celestial"] = {
309627,
},
["Barra de eletio encantado"] = {
309636,
},
["Fragmento sagrado"] = {
309644,
},
["Habilitar elección adicional"] = {
309670,
},
["Tocando flautas"] = {
309678,
},
["Máscara ignota sin retorno"] = {
310007,
},
["Máscara ignota de la noche larga"] = {
310008,
},
["Máscara ignota de la imaginación oscura"] = {
310010,
},
["Erupción de espinas"] = {
313113,
},
["Sacar una ganancia: más 200"] = {
310089,
},
["Vara domagorms"] = {
310105,
311721,
},
["Caparazón psíquico"] = {
314585,
314621,
},
["Forma de alma"] = {
441764,
441765,
},
["Kill Credit - Codex Looted"] = {
310223,
},
["Sacar una ganancia: más 100"] = {
310242,
},
["Sacar una ganancia: más 50"] = {
310243,
},
["Conversación - Lentes decodificadores"] = {
310313,
},
["Conversation - Make Connections"] = {
310316,
},
["Conversation - Get Notcied"] = {
310318,
},
["Disfraz D'yet"] = {
310339,
},
["Armas de orden"] = {
440345,
},
["Granada cascanueces"] = {
321271,
},
["Mina terrestre de las sombras"] = {
321283,
},
["Botas de redistribución de velocidad"] = {
330914,
},
["TR4MP4-D3-4LM4"] = {
330338,
},
["Microcapacitador necroestático"] = {
332979,
332992,
},
["Agrandecedor de objetivo óptico"] = {
321536,
},
["Mira réflex infraverde"] = {
321535,
},
["Generador de agujeros de gusano: Tierras de las Sombras"] = {
310535,
},
["Carnada para lenguado perdido"] = {
331688,
},
["Carnada para seriola iridiscente"] = {
331692,
},
["Carnada para lucio branquiplateado"] = {
331690,
},
["Carnada para macabí moteado"] = {
331695,
},
["Carnada para piraña espinosa"] = {
331699,
},
["Carnada para bagre elíseo"] = {
331698,
},
["Caña de pescar de los negociantes - Aura de cebo"] = {
310674,
},
["Espolvorear polvo de feeris"] = {
310677,
},
["Despojar ánima"] = {
310724,
},
["Vial de baba cáustica"] = {
310763,
},
["Vestimentas de ritual kyrianas"] = {
310863,
314669,
},
["Capa sombralazo"] = {
310898,
},
["Faltriquera de artesano"] = {
332684,
},
["Alas de Twigin"] = {
341685,
},
["Tocar arpa"] = {
346012,
},
["Aliento de los moribundos"] = {
311185,
311186,
311187,
311188,
},
["Alimentación"] = {
359936,
367764,
377990,
},
["Poderío elíseo"] = {
357996,
364930,
},
["Chispa de inspiración"] = {
311214,
311215,
311216,
311217,
},
["Vial de autopreservación"] = {
311248,
},
["Certificado de expedicionario"] = {
311270,
},
["Fuerza del celador"] = {
311308,
311309,
311310,
311311,
},
["Kill Credit: Calibrated Mawstone Used"] = {
311381,
},
["Lanzar polvo suavepétalo"] = {
311385,
},
["Contrato: Los Ascendidos"] = {
311409,
311458,
},
["Contrato: Los Cazadores salvajes"] = {
311410,
311459,
},
["Contrato: El Ejército Inmortal"] = {
311411,
311460,
},
["Contrato: Corte de Cosechadores"] = {
311412,
311457,
},
["Escrito del asalto de tumbas"] = {
311649,
},
["Códice de la mente serena"] = {
311424,
324029,
},
["Mazo indómito"] = {
311444,
},
["Runa vantus: Castillo Nathria"] = {
311453,
311685,
},
["Escrito de entereza sobrenatural"] = {
311461,
},
["Escrito de gritos de batalla sobrenaturales"] = {
311462,
},
["Visiones coalescentes"] = {
311600,
},
["Kill Credit -Latchpick Looted"] = {
311607,
},
["Kill Credit - Lens Looted"] = {
311608,
},
["Mazo de reposo"] = {
311625,
},
["Crear mazo indómito"] = {
311626,
},
["Crear mazo de voracidad"] = {
311628,
},
["Mazo de podredumbre"] = {
311629,
},
["Piedra de hogar a Tumba de Faol"] = {
311643,
},
["Insignia rajani"] = {
311646,
},
["Insignia del Acuerdo de Uldum"] = {
311647,
},
["Piedra de purificación"] = {
311651,
},
["Babosa pestenato"] = {
312833,
},
["Pergamino de teletransporte al Nexo"] = {
311678,
},
["Pergamino de campamento de Tirisfal"] = {
311681,
},
["Pergamino de Castel Darrow"] = {
311703,
},
["Pergamino de Bosque del Ocaso"] = {
311704,
311709,
},
["Piedra de hogar a Bahía del Botín"] = {
311705,
},
["Pergamino de las Tierras Devastadas"] = {
311711,
311800,
},
["Pergamino del Bosque de Elwynn"] = {
311712,
},
["Mención de batalla"] = {
311724,
},
["Piedra de hogar a Tumba de Uther"] = {
311749,
},
["Arrojando cresas"] = {
311786,
},
["Pergamino de Karazhan"] = {
311798,
},
["Jarra de pureza"] = {
311850,
},
["Jarra del granero"] = {
311857,
},
["Jarra de jade"] = {
311861,
},
["Jubón de joyas revitalizante"] = {
311870,
},
["Piedra de hogar a Claro de la Luna"] = {
311897,
},
["Sapo marcado por el Vacío"] = {
312029,
},
["Cachorro marcado por el Vacío"] = {
312030,
},
["Cosecha de Nomi"] = {
312049,
},
["Cancel Aura [DNT]"] = {
454716,
},
["Mecanismo Alterno"] = {
312169,
},
["Transformación maléfica"] = {
312455,
},
["Regocijo en la violencia"] = {
312643,
},
["Enjambre voraz"] = {
444301,
},
["Descarga necrótica"] = {
329041,
},
["El Vacío amorfo"] = {
312793,
312794,
312795,
312796,
},
["Yugo de Ha-Li"] = {
312751,
},
["Gargon aplastaesperanzas"] = {
312753,
},
["Gargon de batalla Vrednic"] = {
312754,
},
["Venado rúnico luz onírica"] = {
312759,
},
["Venado rúnico luz onírica encantado"] = {
312761,
},
["Cazador de almas jurafauces"] = {
312762,
},
["Durazón madriscura"] = {
312763,
},
["Helios"] = {
312765,
},
["Pezuñumbra presto"] = {
312767,
},
["Merodeador dorado"] = {
342334,
},
["Animácaro estridente"] = {
312776,
},
["Alatemible colargenta"] = {
312777,
},
["Sacrificio abnegado"] = {
312813,
},
["Reprimenda resonante"] = {
440333,
},
["Recolectar"] = {
358165,
},
["Alas de feeris"] = {
331311,
},
["Atracción de ánima"] = {
313058,
},
["Tormento en un jarrón"] = {
313087,
},
["Garra de obsidiana"] = {
313148,
313194,
},
["Caracola abisal reluciente"] = {
313157,
313158,
},
["Furia espontánea"] = {
313168,
},
["Masoquismo"] = {
313211,
},
["Confianza excesiva"] = {
313216,
},
["Último toque"] = {
313246,
},
["Cosa del más allá"] = {
313301,
},
["Enfrentar la verdad"] = {
313377,
},
["Jarabe purificador"] = {
313397,
},
["Inmunidad a Triza de Escarcha"] = {
317426,
},
["Campanada"] = {
313480,
},
["Lumnipolvo"] = {
313483,
},
["Campanilla de celeridad"] = {
313506,
},
["Cadenas de arrepentimiento"] = {
313512,
},
["Hipnotizante"] = {
313532,
},
["Vuelo de dragón - Cobertura"] = {
313568,
},
["Triturador de psiquis"] = {
313640,
},
["Polvo alintio esparcido"] = {
313712,
},
["[DNT] Dummy"] = {
1256799,
},
["Manifiesto de la locura: Capítulo uno"] = {
313948,
},
["Drenando"] = {
352909,
365614,
},
["Manifiesto de la locura"] = {
314042,
},
["Send Event [DNT]"] = {
403036,
},
["Coágulo purulento"] = {
314070,
},
["Destrozar filacteria"] = {
314080,
},
["Bandera de desarme"] = {
314081,
},
["Campana del recuerdo"] = {
315988,
},
["Polvo de loto de la muerte"] = {
314360,
315150,
},
["Pacto de los acechadores de almas"] = {
356262,
364739,
},
["Detritus de alma languideciente"] = {
356254,
364937,
},
["Protección de la avaricia"] = {
314359,
},
["Cancel Scene Auras"] = {
314407,
},
["Hueso delicioso"] = {
314497,
},
["Brecha de gladiador"] = {
314572,
314576,
},
["Provocar brillaveloz"] = {
314605,
},
["Ritual del Vacío ny'alothiano"] = {
314631,
},
["Chispa de fuerza inquebrantable"] = {
314671,
},
["Aliento de espíritu eterno"] = {
314689,
},
["Engendro del Vacío"] = {
1250138,
},
["Campanillas armoniosas"] = {
314737,
},
["Enigmático"] = {
316646,
},
["Poder cambiante"] = {
440344,
},
["Drenar núcleo de ánima"] = {
314924,
},
["Armonizando corazón"] = {
314940,
},
["Eco de eones"] = {
314988,
},
["Tunelador aqir"] = {
315360,
},
["Dragón nimbo de marfil"] = {
315014,
},
["Grrloc colosal"] = {
315132,
},
["Infundir la Llama eterna"] = {
315152,
},
["Ojo de corrupción"] = {
315270,
},
["Muar"] = {
315221,
},
["Anubisath marcado por el Vacío"] = {
315225,
},
["Engendro de la colmena aqir"] = {
315229,
},
["Ra'kim"] = {
315231,
},
["Viscosidad"] = {
315285,
},
["Agregar afijo de piedra angular: Despierto"] = {
315287,
},
["C'thufar"] = {
315290,
},
["Liebre marcada por el Vacío"] = {
315297,
},
["Gato marcado por el Vacío"] = {
315298,
},
["Rata marcada por el Vacío"] = {
315301,
},
["Anomalus"] = {
315302,
},
["Alfazaque marcado por el Vacío"] = {
315303,
},
["Brida espectral"] = {
315315,
},
["Aku'rrucón"] = {
315339,
},
["Tentáculo corrupto"] = {
315353,
},
["Halitosis"] = {
315355,
},
["Maldad de Gladiador"] = {
315362,
316008,
},
["Camello pigmeo"] = {
315363,
},
["Miradunas maldito"] = {
315367,
},
["Acechador malicioso"] = {
315370,
},
["Defensor de jade"] = {
315371,
},
["Cría de Pluma de Viento"] = {
315372,
},
["Dragón bélico rajani"] = {
315427,
},
["Tomo de delicias inimaginables"] = {
316389,
},
["Extremidad de abominación"] = {
440346,
},
["Infundiendo"] = {
329328,
329337,
},
["Maestro experto"] = {
315529,
315530,
315531,
},
["Expeditivo"] = {
315544,
315545,
315546,
},
["Versátil"] = {
315549,
315552,
315553,
},
["Severidad"] = {
315554,
315557,
315558,
},
["Atisbo de claridad"] = {
315574,
318239,
},
["Cargado de Vita"] = {
315586,
},
["Succionador"] = {
315590,
315591,
315592,
},
["Lágrima de Azeroth"] = {
315613,
315629,
},
["Joyas voldunai ornamentadas"] = {
315616,
},
["Zanahoria con condimentos exóticos"] = {
315623,
},
["Medalla de guerra de los Valientes"] = {
315627,
},
["Tomo del hablamarea"] = {
315628,
},
["Insignia del soldado caído"] = {
315638,
315649,
},
["Figurilla de Jani"] = {
315663,
},
["Fragmento resplandeciente"] = {
442136,
},
["Colinas glaucas de Parrahogo"] = {
315682,
},
["Cargado de Vacío"] = {
315736,
},
["Transmutar cristal"] = {
315756,
},
["Draco de los Cuatro Vientos"] = {
315847,
},
["Comecorreo"] = {
315987,
},
["Establecer mapa de piedra angular Operación: Mecalópolis - Chatarrería"] = {
316052,
},
["Establecer mapa de piedra angular Operación: Mecalópolis - Taller"] = {
316053,
},
["Merodeador de residuos"] = {
316275,
},
["Aterracielos vagayermos"] = {
316276,
},
["Colgar mordisqueador jugoso"] = {
316317,
},
["Obrero malévolo"] = {
316337,
},
["Obrero puasombra"] = {
316339,
},
["Enjambrista siniestra"] = {
316340,
},
["Parásito ondulante"] = {
316343,
},
["Pezuñaraz elusiva"] = {
316493,
},
["Devorar vitalidad"] = {
318294,
},
["Azotador quejumbroso"] = {
316627,
},
["Zarpita"] = {
316628,
},
["Experimento 13"] = {
316629,
},
["Taladramentes despierto"] = {
316637,
},
["Núcleo de fusión colapsado"] = {
316706,
},
["Destello de sabiduría"] = {
318299,
},
["Sabueso inquebrantable de Ren"] = {
316722,
},
["Xinlao"] = {
316723,
},
["R'frsco"] = {
316736,
316738,
316739,
316740,
316741,
},
["Verdades susurradas"] = {
316780,
},
["Verdad inefable"] = {
318303,
318484,
},
["Alpaca brincadora"] = {
316802,
},
["Extremidad retorcida"] = {
318481,
318482,
318483,
1227297,
},
["Toca el cuerno"] = {
316914,
},
["Moldeador mental tumultuoso"] = {
316937,
},
["Un pequeño sombrero invernal"] = {
316934,
},
["Descenso dracónico"] = {
316944,
},
["Ojo cercenado de N'Zoth"] = {
316985,
},
["Obelisco del Sol"] = {
316991,
},
["Reclutar lanceros ramkahen veteranos"] = {
317057,
},
["Reclutar clamachispas rajani veteranos"] = {
317059,
},
["8.3 Misiones - Acuerdo de Uldum - Tropas desbloqueadas"] = {
317063,
},
["8.3 Misiones - Rajani - Tropas desbloqueadas"] = {
317064,
},
["Devastación crepuscular"] = {
318276,
318477,
318478,
1225045,
},
["Ronroneante buscasol"] = {
317177,
},
["Kit de afeitado al ras de Ricitos"] = {
317204,
},
["Calavera tocada por el Vacío"] = {
317210,
318407,
},
["Elixir de Pantanoscuro"] = {
317216,
},
["Tótem de recuerdo tocado por el Vacío"] = {
317938,
},
["Correa de mascota de tentáculo del Vacío"] = {
317219,
},
["Anteojos del Vacío de sensibilidad extrema"] = {
317222,
},
["Estrellas infinitas"] = {
318274,
318487,
318488,
1227211,
},
["Ilusión: Filo del Vacío"] = {
317273,
},
["Invocando abisario"] = {
317536,
},
["Lanzar poción"] = {
333213,
},
["Veneno insidioso"] = {
1302568,
},
["Calma floral"] = {
317741,
},
["Jugoasaz madura"] = {
317742,
},
["Hoja radiante"] = {
1253359,
},
["Poderío dracónico"] = {
317860,
},
["Tocar flauta"] = {
346059,
},
["Clave de liberación"] = {
317978,
},
["Polibrilla sedosa"] = {
318051,
},
["Alaflagelada de libramorte"] = {
318052,
},
["Carillón de Velohuida"] = {
318107,
},
["Disolvente de insectos"] = {
318164,
331009,
331015,
},
["[DNT] Credit - Chunk of Meat"] = {
318170,
},
["[DNT] Credit - Bug Meat"] = {
318173,
},
["[DNT] Credit - Void Meat"] = {
318180,
},
["Vitalidad impetuosa"] = {
318270,
318495,
318499,
},
["Mente aguda"] = {
318269,
318494,
318498,
},
["Ímpetu mortal"] = {
318268,
318493,
318497,
},
["Aceleración de pulso"] = {
318266,
318492,
318496,
},
["Cría puasombra"] = {
318300,
318321,
318333,
},
["Determinación imperturbable"] = {
318378,
},
["Reclutar tropa cuerpo a cuerpo veterana"] = {
318427,
},
["Reclutar tropa de largo alcance veterana"] = {
318428,
},
["Reclutar tropa montada veterana"] = {
318429,
},
["Reclutar tropa acuática veterana"] = {
318430,
},
["Grupo de huevos aqir"] = {
318453,
},
["Función privada"] = {
318593,
},
["Ojos que todo lo ven"] = {
318571,
},
["Renny"] = {
318876,
},
["Crea un pergamino sellado de podredumbre de alma."] = {
319035,
},
["Combinando"] = {
319109,
1254539,
1255825,
1255826,
1255827,
1255828,
},
["Campo de flores"] = {
319191,
},
["Polvo de feeris"] = {
323695,
},
["Cristal de ánima fracturado"] = {
319892,
},
["Buenos modales del páramo"] = {
319983,
},
["Sifón de baba"] = {
320616,
},
["Herramientas de Niya: Torno"] = {
320659,
},
["Herramientas de Niya: Veneno"] = {
320660,
},
["Agitar con vigor"] = {
320669,
},
["Salmo doloroso"] = {
336165,
},
["Carámbano macabro"] = {
333393,
},
["Resguardo de trinidad"] = {
333373,
},
["Zarpa de Endereth"] = {
337038,
},
["Tinta serena"] = {
383788,
},
["Bómbola"] = {
321295,
},
["Confirmación: Baronesa Vashj"] = {
321317,
321546,
},
["Segadera"] = {
330485,
},
["Libro de planificación de fiestas de Temel"] = {
321443,
},
["Player Choice Window: Guests [DNT]"] = {
321451,
},
["Confirmación: Lady Baya Lunar"] = {
321484,
321551,
},
["Confirmación: La condesa"] = {
321485,
321584,
},
["Confirmación: Mikanikos"] = {
321486,
321555,
},
["Confirmación: Honor 5"] = {
321487,
},
["Confirmación: Honor 6"] = {
321488,
},
["Visión de tramposo"] = {
321578,
},
["Confirmación: Alexandros Mograine"] = {
321586,
},
["Confirmación: Capitana de los Cazadores Korayn"] = {
321589,
},
["Confirmación: Polemarca Adrestes"] = {
321591,
},
["Confirmación: Rendle y Garrotero"] = {
321593,
},
["Confirmación: Chufa"] = {
321597,
},
["Confirmación: Guardián de criptas Kassir"] = {
321599,
},
["Confirmación: Droman Aliothe"] = {
321601,
},
["Confirmación: Gran maestro Vole"] = {
321603,
},
["Confirmación: Kleia y Pelagos"] = {
321605,
},
["Confirmación: Maestro de plagas Marileth"] = {
321607,
},
["Confirmación: Sika"] = {
321609,
},
["Contrato: Decoraciones tradicionales"] = {
321611,
},
["Contrato: Espejos misteriosos"] = {
321613,
},
["Contrato: Recordatorios mortales"] = {
321615,
},
["Contrato: Decoración 4"] = {
321617,
},
["Contrato: Rituales expiatorios"] = {
321619,
},
["Contrato: Maravillas de la naturaleza"] = {
321621,
},
["[DNT] First Letter"] = {
321623,
},
["[DNT] Second Letter"] = {
321624,
},
["[DNT] Third Letter"] = {
321625,
},
["[DNT] Fourth Letter"] = {
321626,
},
["Contrato: Banda del Cáliz Perdido"] = {
321637,
},
["Contrato: Entretenimiento 4"] = {
321639,
},
["Contrato: Fiesta del té de Tubín"] = {
321641,
},
["Contrato: Postres divinos"] = {
321643,
},
["Contrato: ¡Sorpresa de champiñones!"] = {
321645,
},
["Contrato: Refrigerio 4"] = {
321647,
},
["Contrato: Voluntarios venthyrianos"] = {
321649,
},
["Contrato: Reservas de los petronato"] = {
321651,
},
["Contrato: Ejército maldraxxi"] = {
321656,
},
["Contrato: Seguridad 4"] = {
321658,
},
["Estaca de ánima"] = {
326980,
},
["Poción de esencia oscurecedora"] = {
321899,
},
["Artillería empírea"] = {
345539,
345542,
345543,
},
["Humo cegador"] = {
321985,
},
["Disfraz: Faucerrata"] = {
322006,
},
["Frenesí fugaz"] = {
322013,
},
["Restaurar"] = {
399324,
},
["Poción de ánima sacrificial"] = {
322302,
},
["Colocando de flor de ánima"] = {
322325,
},
["Yelmo sombracero"] = {
322590,
},
["Espaldares sombracero"] = {
322593,
},
["Vigorización de la arboleda"] = {
322721,
},
["Estratagema cobarde"] = {
336747,
},
["Infundir catalizador"] = {
323169,
},
["Ventaja: Agua infundida con ánima"] = {
323208,
},
["Ventaja: Corona del honor"] = {
323289,
},
["Ventaja: Guardarropas embrujado"] = {
323290,
},
["Ventaja: Seta saltarina"] = {
323291,
},
["Ventaja: Campanilla convocadora"] = {
323293,
},
["Ventaja: Tetera de la suerte de Tubín"] = {
323294,
},
["Ventaja: Hueso de Huesos"] = {
323295,
},
["Ventaja: Fiesta de la poza de dragadores"] = {
323296,
},
["Ventaja: Ventaja 9"] = {
323297,
},
["Ventaja: Permiso de carreras"] = {
323298,
},
["Ventaja: Ventaja 11"] = {
323299,
},
["Ventaja: Ventaja 14"] = {
323300,
},
["Ventaja: Ventaja 13"] = {
323301,
},
["Ventaja: Ventaja 12"] = {
323302,
},
["Ventaja: Ventaja 15"] = {
323303,
},
["Ensamblar"] = {
471342,
1213755,
1213756,
1214328,
1214329,
1272083,
},
["Llave del piso 6"] = {
323596,
},
["Llave del piso 11"] = {
323598,
},
["Llave del piso 16"] = {
323600,
},
["Llave del piso 21"] = {
323601,
},
["Limpieza de manos"] = {
323602,
},
["Botines de alma"] = {
323609,
},
["Infundir espíritu"] = {
323617,
},
["La cacería"] = {
440340,
},
["Flagelación"] = {
440334,
},
["Vitalidad de alma"] = {
323755,
},
["Refriega eterna"] = {
323760,
},
["Límites eternos"] = {
323761,
},
["Estadísticas sagradas"] = {
323762,
},
["Convocar los espíritus"] = {
440335,
},
["Baba voraz"] = {
323826,
},
["Propagación de polvo"] = {
323836,
},
["Jabalina perforaalas"] = {
323925,
},
["Comenzar conversación"] = {
323934,
},
["Cortar cabeza"] = {
323959,
},
["Frasco de buenos amigos"] = {
324038,
},
["Refuerzo para armadura desolada pesado"] = {
324088,
},
["Llave del piso 26"] = {
324179,
},
["Llave del piso 31"] = {
324180,
},
["Llave del piso 36"] = {
324181,
},
["Llave del piso 41"] = {
324182,
},
["Recoge la llama eterna"] = {
324280,
},
["Kill Credit [DNT]"] = {
345283,
345284,
371173,
379042,
382910,
383711,
383720,
383721,
398425,
401143,
404863,
404886,
453108,
463341,
1237190,
1270789,
1286182,
},
["Longevidad alquímica"] = {
324375,
},
["Longevidad culinaria"] = {
324376,
},
["Gualdrapa de cuero desolado"] = {
324454,
},
["Brillaveloces en hilos"] = {
343958,
},
["Corrupción - Ímpetu mortal 1"] = {
324680,
},
["Parpadeo"] = {
1272852,
},
["Invocar auxiliar"] = {
345837,
},
["Estadísticas eternas"] = {
324773,
},
["Dismiss [DNT]"] = {
358933,
},
["Chakram de la muerte"] = {
440343,
},
["Tácticas de los Cazadores salvajes"] = {
325066,
},
["Campanilla de unción"] = {
325142,
},
["Curando heridas"] = {
342600,
},
["250 de estigia"] = {
325275,
},
["3 almas liberadas"] = {
325318,
},
["Kill Credit - Construct Parts"] = {
325387,
},
["Extraer recuerdo"] = {
339388,
339569,
339821,
340373,
340386,
},
["Clave de reubicación"] = {
325624,
},
["Resonador arcóntico"] = {
325651,
},
["Zancasedas suave"] = {
325722,
326008,
},
["Enjambre adaptable"] = {
440342,
},
["Insignia del Ejército de la Oscuridad"] = {
325776,
},
["Dejar ofrenda"] = {
325786,
},
["Gloria"] = {
353577,
364934,
},
["Ola primordial"] = {
440347,
},
["Piedra de hogar de Ardenweald"] = {
326064,
},
["Cuerno de guerra del barón"] = {
326315,
},
["Incinerador metalescama"] = {
326390,
},
["16.º aniversario de WoW"] = {
326396,
},
["Pastel sorpresa cosido"] = {
326411,
},
["Ping Stoneborn [DNT]"] = {
326442,
},
["Arrojar corona"] = {
326457,
},
["Llamar a Coqui"] = {
326525,
},
["Arsenal de Heirmir: Gema con tuétano"] = {
326572,
},
["Hojarruna de Kein"] = {
326741,
},
["Bolsa de criaturas reptantes"] = {
326750,
},
["Armamentos kyrianos"] = {
326813,
},
["Armamentos maldraxxi"] = {
326814,
},
["Armamentos feéricos"] = {
326815,
},
["Armamentos venthyrianos"] = {
326816,
},
["Tejido de arboleda feérico intrincado"] = {
326818,
},
["Defensor kyriano venerable"] = {
326819,
},
["Filohueso maldraxxi legendario"] = {
326820,
},
["Reliquia venthyriana antigua"] = {
326821,
},
["Aro espinoso"] = {
338388,
},
["Llamar a Atrapamoscas"] = {
327002,
},
["Restaurar ensamblaje"] = {
329065,
},
["Refuerzos abominables"] = {
331389,
},
["Pisotón de línea feérica"] = {
440196,
},
["Atrapando sueños"] = {
327166,
},
["Llamar a Atticus"] = {
327203,
},
["Arrojar gormulino"] = {
327259,
339634,
346010,
},
["Trampa de ánima"] = {
327271,
},
["Redirección elemental"] = {
327273,
},
["Frente frío"] = {
327284,
436573,
436577,
},
["Confirmación: Cefalopétreo"] = {
327299,
},
["Confirmación: VIP 17"] = {
327303,
},
["Confirmación: VIP 18"] = {
327308,
},
["Confirmación: VIP 19"] = {
327313,
},
["Confirmación: VIP 20"] = {
327318,
},
["Distorsión cronológica"] = {
327351,
},
["Invocar can cadavérico"] = {
327360,
},
["Orden disciplinaria"] = {
327365,
},
["Trinary Efflux"] = {
327372,
},
["Star Shower"] = {
327374,
},
["Chase the Sun"] = {
327376,
},
["Dark Star"] = {
327377,
},
["Steel Leaves"] = {
327378,
},
["Ethereal Shape"] = {
327379,
},
["Personal Growth"] = {
327380,
},
["Master of Shapes"] = {
327381,
},
["Continuing Stampede"] = {
327382,
},
["Controlled Affinity"] = {
327383,
},
["High Winds"] = {
327384,
},
["Garrasacre colosal"] = {
327405,
},
["Araña de guerra sañosa"] = {
327407,
327408,
},
["Potencial expandido"] = {
327489,
},
["Fragmentos glaciales"] = {
327492,
},
["Llamar a Marz"] = {
327556,
},
["Llamar a Hervoria"] = {
327580,
},
["Decreto: Favor de la baronesa Vashj"] = {
327766,
},
["Decreto: Estima de la baronesa Vashj"] = {
327767,
},
["Decreto: Bendición de la baronesa Vashj"] = {
327769,
},
["Determinación inquebrantable"] = {
327782,
327783,
327785,
},
["Retoño de antárbol"] = {
327824,
},
["Descomposición de pimiento mortal"] = {
327829,
},
["Ramita rejuvenecedora"] = {
343656,
},
["Mefiles enredado"] = {
327923,
},
["Visión invidente"] = {
328141,
},
["Cuerno de terrorciélago ahuecado"] = {
328192,
},
["[PH] Potency Conduit - Class - Spec - Potency Trait 1"] = {
328242,
},
["Pasado, pisado"] = {
328257,
},
["Meditación de combate"] = {
328266,
},
["Restauración sagrada"] = {
328301,
},
["Sepsis"] = {
440332,
},
["Venolmillo"] = {
402124,
1291718,
},
["Ofrecer piedra de pecados"] = {
328524,
},
["Robo de vida del Pantano del fin"] = {
328603,
},
["Cubierto de baba"] = {
378423,
379011,
},
["Baraja de la Luna Negra: Indómito"] = {
328741,
},
["Hambre áurea"] = {
328891,
},
["Ambición floreciente"] = {
328902,
},
["Resplandor envidiable"] = {
328906,
},
["Invocar flor de spriggan 02"] = {
328939,
},
["Summon Spriggan [DNT]"] = {
328942,
342036,
},
["Pecados de orgullo"] = {
329012,
},
["Extrayendo memoria"] = {
336571,
336679,
337132,
337365,
337487,
},
["Telarañas extrapegajosas"] = {
329023,
},
["Resistencia sagrada limitada"] = {
329028,
},
["Pluma lujosa"] = {
329049,
},
["Pata de conejo sombrío"] = {
329058,
},
["Destripamiento de hidra"] = {
329074,
},
["Acelerador hidrodinámico"] = {
329169,
},
["¡Arañitas!"] = {
329177,
},
["Espejo deforme"] = {
335253,
},
["Música de Bastión"] = {
329289,
344873,
344912,
},
["Sello de reyes atormentados"] = {
335266,
},
["Baraja de la Luna Negra: Voracidad"] = {
329446,
},
["Sortija de madera aletargada"] = {
329490,
},
["Brote de zarzapútrida"] = {
329536,
},
["Arrojar fragmento"] = {
329582,
},
["Brewfest Pretzel Bowl"] = {
329585,
},
["Pretzel de cerveza de la Fiesta de la Cerveza"] = {
329593,
},
["Combinar motas"] = {
329634,
},
["[DNT] Kill Credit: Throwin Skull"] = {
329660,
},
["Cuerno de batalla de Draka"] = {
329690,
350532,
},
["Interferencia gravimétrica"] = {
330744,
},
["Coro carmesí"] = {
344806,
},
["Líquido cáustico"] = {
329756,
},
["Cadenas de devastación"] = {
336735,
},
["Coraje puntiagudo"] = {
329778,
},
["Piedra de temblores profundos"] = {
336739,
},
["Tótem de agarre de las sombras"] = {
329878,
331523,
},
["Brilli"] = {
329900,
},
["+20 Ingeniería de Shadowlands"] = {
329998,
},
["Ocarina de clamaneblina"] = {
330067,
332299,
332300,
332301,
332304,
332305,
332306,
332307,
},
["Morfo desatado"] = {
330080,
330733,
330734,
330747,
330765,
},
["Ojo izquierdo"] = {
330127,
},
["Ojo derecho"] = {
330128,
},
["Pastel de arroz lunar"] = {
330129,
},
["Dispositivo cuántico inescrutable"] = {
330323,
348098,
},
["Colocar ecualizador de ánima"] = {
330548,
},
["Máscara del dios de la muerte"] = {
330596,
},
["Oribocorcho"] = {
330634,
},
["Conjunto: Armadura de tela de Aspirante siniestro"] = {
330794,
330798,
},
["Conjunto: Armadura de cuero de Aspirante siniestro"] = {
330801,
330802,
},
["Conjunto: Armadura de malla de Aspirante siniestro"] = {
330803,
330805,
},
["Conjunto: Armadura de placas de Aspirante siniestro"] = {
330806,
330807,
},
["Conjunto: Armadura de placas de Aspirante atroz"] = {
330823,
330824,
},
["Conjunto: Armadura de malla de Aspirante atroz"] = {
330825,
330826,
},
["Conjunto: Armadura de cuero de Aspirante atroz"] = {
330827,
330828,
},
["Conjunto: Armadura de tela de Aspirante atroz"] = {
330829,
330830,
},
["Conjunto: Armadura de placas de Aspirante infame"] = {
330835,
330836,
},
["Conjunto: Armadura de malla de Aspirante infame"] = {
330837,
330838,
},
["Conjunto: Armadura de cuero de Aspirante infame"] = {
330839,
330840,
},
["Conjunto: Armadura de tela de Aspirante infame"] = {
330841,
330842,
},
["Activar guardaalmas"] = {
330929,
},
["Conjunto: Armadura de placas de Gladiador corrupto"] = {
330932,
},
["Conjunto: Armadura de malla de Gladiador corrupto"] = {
330933,
},
["Conjunto: Armadura de cuero de Gladiador corrupto"] = {
330934,
},
["Conjunto: Armadura de tela de Gladiador corrupto"] = {
330935,
},
["FA7-INC3"] = {
330997,
331007,
},
["Virulenta"] = {
331011,
},
["Bomba de raíces"] = {
331150,
},
["Ascuas almaforjadas"] = {
336745,
},
["Rastreador de maligno de piedra"] = {
331263,
},
["Reserva de la embajadora"] = {
331354,
},
["Pequeño Eddie"] = {
331427,
},
["Disfraz de ensamblaje"] = {
331630,
},
["La hora más oscura"] = {
337539,
},
["Menjunje riguroso"] = {
331580,
},
["Duelista intrépido"] = {
331584,
},
["Amante de la adrenalina"] = {
331586,
},
["Destruir núcleo forjaalma"] = {
331674,
},
["Teach Legendary Powers (DNT)"] = {
331736,
},
["Insignia de los noctifeéricos"] = {
331869,
},
["Supercepa"] = {
334974,
},
["Amalgama de pecado"] = {
331938,
331940,
331941,
331943,
331944,
331945,
331948,
331949,
331950,
332085,
332086,
332087,
332088,
332089,
332090,
332091,
332092,
332093,
332103,
332104,
332105,
332106,
332107,
332108,
332109,
332110,
332111,
332122,
},
["Poción de sanación conmovedora"] = {
331974,
},
["Poción de maná conmovedora"] = {
331978,
},
["Bloqueo sagrado"] = {
332121,
},
["Piedra de pecados deteriorada"] = {
332134,
},
["Equipo de Isla del Exilio"] = {
332194,
},
["Cadena para gargones oxidada"] = {
332211,
},
["Crema facial resplandeciente"] = {
332214,
},
["¡Iiiiic!"] = {
332235,
},
["Venado rúnico sombrahoja"] = {
332243,
},
["Venado rúnico del heraldo"] = {
332244,
},
["Venado rúnico invernato"] = {
332245,
},
["Venado rúnico sombrahoja encantado"] = {
332246,
},
["Venado rúnico del heraldo encantado"] = {
332247,
},
["Venado rúnico invernato encantado"] = {
332248,
},
["Corredor brillobruma"] = {
332252,
},
["Polilla polumbría de Ardenweald"] = {
332256,
},
["Planeador zancacielos"] = {
332308,
},
["Devorador de almas de Gladiador pecaminoso"] = {
332400,
},
["Tauralus criado para guerra"] = {
332455,
},
["Tauralus pestilente"] = {
332456,
},
["Tauralus pezuñaósea"] = {
332457,
},
["Tauralus de los Elegidos"] = {
332460,
},
["Tauralus criado para guerra acorazado"] = {
332462,
},
["Tauralus pestilente acorazado"] = {
332464,
},
["Tauralus pezuñaósea acorazado"] = {
332466,
},
["Tauralus de los Elegidos acorazado"] = {
332467,
},
["Colmisangre lomoabrasado"] = {
332478,
},
["Espinazo"] = {
332480,
},
["Calaverón de la Rajahuesos"] = {
332482,
},
["Colmisangre escabroso"] = {
332484,
},
["El momento de Bron"] = {
333950,
},
["Piedras de pecados"] = {
332563,
},
["Cofre alterado"] = {
437334,
},
["Limpieza poderosa"] = {
332770,
},
["Resonar"] = {
351340,
},
["Alatemible horroroso"] = {
332882,
},
["Estridador fortificado"] = {
332903,
},
["Alatemible de Cosechador"] = {
332904,
},
["Volador del Pantano del Fin"] = {
332905,
},
["Gargon de la inquisición"] = {
332923,
},
["Gargon de Caída del Pecado"] = {
332927,
},
["Tormenta succionante"] = {
332928,
},
["Gargon de la cripta"] = {
332932,
},
["Gargon de batalla del deseo"] = {
332949,
},
["Fire Proc (DNT)"] = {
332950,
},
["Gargon de batalla lapidario"] = {
333021,
},
["Gargon de batalla Silessa"] = {
333023,
},
["Atiborrador leal"] = {
333027,
},
["Encantamiento febril"] = {
333030,
},
["Explosión perpetua contenida"] = {
356259,
364938,
},
["Del crepúsculo y el amanecer"] = {
337746,
},
["Rompecielos fundido"] = {
333167,
},
["Talismán de entereza"] = {
337260,
},
["Ira imperecedera"] = {
355297,
},
["Aprender plano"] = {
335623,
},
["Bendición del Rey del Sol"] = {
333313,
},
["Semillas de crecimiento desenfrenado"] = {
356218,
364735,
},
["Conducto elemental"] = {
356250,
364734,
},
["Disfraz de la Casa Cólera"] = {
333367,
},
["Polvo de sombras vigorizante"] = {
340080,
},
["Disfraz poseído"] = {
333625,
},
["TEST - Optional Reagent Messaging (DNT)"] = {
333658,
333659,
333660,
},
["Baraja de la Luna Negra: Reposo"] = {
333721,
},
["Red de reposo"] = {
333734,
},
["Arañuelo ruborizado"] = {
333794,
},
["Colerezno"] = {
333795,
},
["Engendro de luz vinculado"] = {
333796,
},
["Tomo animado"] = {
333797,
},
["Ciénago primordial"] = {
333799,
},
["Alma apesumbrada"] = {
333800,
},
["Petromaligno atrapado"] = {
333803,
},
["Mensajero de la corte"] = {
333804,
},
["Dal"] = {
333819,
},
["Cachorro de alatemible carmesí"] = {
333865,
},
["Cachorro de alatemible violeta"] = {
333868,
},
["Baraja de la Luna Negra: Podredumbre"] = {
333885,
},
["Ráfaga pútrida"] = {
347047,
},
["Una canción oscura"] = {
334080,
},
["9.0 PvP Power"] = {
334108,
},
["Vadeadora tranquila"] = {
334138,
},
["Garza alaperlas"] = {
334139,
},
["Animácaro devorador"] = {
334141,
},
["Aguilucho gorm"] = {
334142,
},
["Aguijoneador gorm"] = {
334143,
},
["Punzarraíz gorm"] = {
334144,
},
["Larvín"] = {
334145,
},
["Gloober, como G'huun"] = {
334146,
},
["Excavador hambriento"] = {
334149,
},
["Saucebrisa"] = {
334150,
},
["Potrillo onírico estelar"] = {
334151,
},
["Polibrilla peluda"] = {
334153,
},
["Esporeadora polvorienta"] = {
334154,
},
["Alabrillo ámbar"] = {
334155,
},
["Flufa"] = {
334156,
},
["Volantón plumanube"] = {
334157,
},
["Chillavalles alegre"] = {
334158,
},
["Rocky"] = {
334159,
},
["Dodger"] = {
334160,
},
["Construir atrapasueños feérico"] = {
334176,
},
["Icor cristalizado"] = {
334271,
},
["Luz marchitante"] = {
334292,
},
["Polimorfia imperfecta"] = {
334307,
},
["Aflicción infame"] = {
334311,
},
["¡Ejem!"] = {
334340,
},
["Confiado"] = {
334341,
},
["Proeza guerrera limitada"] = {
334343,
},
["Gran proeza guerrera"] = {
334345,
},
["Diario de lectura"] = {
334349,
336076,
336077,
336078,
336079,
336080,
336082,
336083,
336084,
336085,
336086,
336087,
336088,
},
["Cuna de semilla silvestre"] = {
334352,
},
["Mascaclaros espinafauces"] = {
334364,
},
["Fauceácida pálido"] = {
334365,
},
["Merodeador lumipelaje salvaje"] = {
334366,
},
["Falince de la lealtad"] = {
334382,
},
["Falince de la humildad"] = {
334386,
},
["Falince del valor"] = {
334391,
},
["Combinar herramientas"] = {
334397,
},
["Falince de la pureza"] = {
334398,
},
["Falince eterno de la pureza"] = {
334403,
},
["Falince eterno del valor"] = {
334406,
},
["Comportamiento noble"] = {
334407,
},
["Falince eterno de la lealtad"] = {
334408,
},
["Falince eterno de la humildad"] = {
334409,
},
["Vela de testa roja"] = {
334413,
},
["Barrera del guardián"] = {
334428,
},
["Barrera de centinela"] = {
334431,
},
["Esquirla de alma"] = {
334432,
},
["Lerión alargenta"] = {
334433,
},
["Poción de fuerza inusual"] = {
334436,
},
["Piedra de alma \"prestada\""] = {
334438,
},
["Residuo de ánima"] = {
334443,
},
["Bálsamo del Pantano del Fin"] = {
334448,
},
["Alarido desatado"] = {
334452,
},
["Reparación de campo"] = {
334453,
},
["Ascuas de bolsillo"] = {
334458,
},
["Caminamuerte de restauración"] = {
334482,
},
["Sombrero de fiesta rosa"] = {
334499,
},
["Poder de Bryndaor"] = {
334501,
},
["Lazo del montero"] = {
344384,
344400,
},
["Órgano consumidor limoso"] = {
334512,
},
["Arma de runas carmesí"] = {
334525,
},
["Máscara del regocijo feérica"] = {
334537,
},
["Corona del honrado"] = {
334548,
},
["Dominación de Sanguino"] = {
334580,
},
["Favor de Koltira"] = {
334583,
},
["Nubarrón de cenizas"] = {
334647,
},
["Cenizas oscurecedoras"] = {
334667,
},
["Arrojar trampa de acechador de almas"] = {
334670,
},
["Crónicas ciclónicas"] = {
334680,
},
["Yugo de la eternidad"] = {
334724,
},
["Tomo de poder"] = {
334768,
386859,
},
["Cohesión de ala"] = {
334776,
},
["Arrojar calavera"] = {
334786,
},
["Plumanube dorado"] = {
334789,
},
["Invocar terogarra plateado"] = {
334793,
},
["Sable"] = {
334796,
},
["Cría de escamas brillantes"] = {
334798,
},
["Presencia inspirala"] = {
334802,
},
["Fibra enriquecida"] = {
334833,
},
["Arrastrapiés reanimado"] = {
334836,
},
["Entrenamiento de gargon"] = {
334850,
},
["Fango cáustico"] = {
334863,
},
["Mugre pegajosa"] = {
347411,
},
["Llamado de guerra"] = {
334885,
},
["Reflejo de desesperación"] = {
334886,
},
["Monstruosidad frenética"] = {
334888,
},
["Certeza de la muerte"] = {
334898,
},
["Rebosante de ira"] = {
334935,
},
["Llamas del valor"] = {
334962,
},
["Invocar brillaveloz azul"] = {
334982,
},
["Invocar vermis de éter azul"] = {
334985,
},
["Brillaveloz servicial"] = {
334987,
},
["Invocar brillaveloz rosa"] = {
334989,
},
["Invocar tortuga dragón oliva"] = {
334991,
},
["Invocar mordedor de caparazón plateado"] = {
335050,
},
["Cachorro de patadorada"] = {
335053,
},
["Invocar vulpino naranja"] = {
335060,
},
["Invocar vulpino rojo"] = {
335062,
},
["Limícola dorado"] = {
335076,
},
["Invocar grulla plateada"] = {
335080,
},
["Limícola devorado"] = {
335083,
},
["Índigo"] = {
335085,
},
["Potrillo celestial vivaz"] = {
335087,
},
["Atiborrador impresionable"] = {
335102,
},
["Saltador"] = {
335214,
},
["Gancho de montar"] = {
335216,
},
["Señor del trueno"] = {
335229,
},
["El muro"] = {
335239,
},
["Señor de la batalla"] = {
335274,
},
["Recolector de diezmo"] = {
335276,
},
["Lira eterna"] = {
335437,
},
["Ventajero"] = {
335451,
},
["Golpe persistente"] = {
335458,
},
["Cabeza de murciélago"] = {
335484,
},
["Cadencia de Fujieda"] = {
335555,
},
["Bolsa de municiones"] = {
356264,
364741,
},
["Matador"] = {
335567,
},
["Carillón de la claridad"] = {
356503,
},
["Defensa temeraria"] = {
335582,
},
["Talismán de prontitud"] = {
338127,
1239929,
},
["Voluntad del rabioso"] = {
335594,
},
["Talismán de discordia"] = {
338130,
},
["Charm of Buff 5"] = {
335624,
},
["Talismán de enfoque"] = {
335845,
},
["Pergamino de teletransportación: Teatro del Dolor"] = {
335671,
},
["Brazo de Oonar"] = {
335698,
},
["Sigilo de recuerdos inolvidables"] = {
335700,
},
["Convergencia armónica"] = {
335714,
},
["Represalia"] = {
335718,
},
["Colmillo de hueso corpulento"] = {
335753,
},
["Colmillo de hueso pernicioso"] = {
335755,
},
["Reverberación sísmica"] = {
335758,
},
["Tejerred luminosa"] = {
335762,
},
["Cría de tejehuesos"] = {
335764,
},
["Escupeveneno arácnido"] = {
335765,
},
["Busca a Darion"] = {
335785,
},
["Aterrangustias"] = {
335840,
},
["Charm of Buff 7"] = {
335852,
},
["Aceite de fuerza etérea"] = {
335861,
},
["Destruir piedra de pecados"] = {
335862,
},
["Armonía terránea"] = {
335886,
},
["Núcleo de marea primigenio"] = {
335889,
},
["Tótem de las mareas de caminaespíritus"] = {
335891,
},
["Concentración natural de Jonat"] = {
335893,
},
["Accionadores de lava primigenios"] = {
335895,
},
["Huesos de lobo de médico brujo"] = {
335897,
},
["Legado de la bruja de Escarcha"] = {
335899,
},
["Disolviendo"] = {
335910,
},
["Dedos"] = {
335962,
},
["Pústula burbujeante"] = {
335966,
},
["Melvin el tímido"] = {
335969,
},
["Larva de piojo de la plaga"] = {
335972,
},
["Larva de piojo de cadáver"] = {
335974,
},
["Larva atiborrada"] = {
335977,
},
["Espina dorsal en pena"] = {
335979,
},
["Vértebrus"] = {
335980,
},
["En penitencia"] = {
336011,
},
["Micromante"] = {
336020,
},
["Aceite invertebrado"] = {
336021,
},
["Antena de fango"] = {
336022,
},
["Uña del pie"] = {
336024,
},
["Mu'dud"] = {
336030,
},
["Zumbador terralado"] = {
336031,
},
["Colmituétano"] = {
336036,
},
["Alaflagelada inmaduro"] = {
336038,
},
["Alaflagelada horripilante"] = {
336039,
},
["Roc de carne cosido al hueso"] = {
336041,
},
["Roc de muerte descomunal"] = {
336042,
},
["Roc de plaga depredador"] = {
336045,
},
["Habilidades de supervivencia"] = {
336055,
},
["Resurgimiento de lava del hablavientos"] = {
336063,
},
["Trotaocasos intrépido"] = {
336064,
},
["Claridad mental"] = {
336067,
},
["Nube reflectante"] = {
336069,
},
["Prisma de pirosombra"] = {
336143,
},
["Transporte veloz"] = {
336159,
},
["Togas de colaborador"] = {
336178,
},
["Ecos del gran Cataclismo"] = {
336215,
},
["Postura de duelo"] = {
336219,
},
["Chismoseando"] = {
336238,
},
["Sombra reconfortante"] = {
336239,
},
["Paladar refinado"] = {
336243,
},
["Arrojar baba"] = {
336253,
},
["Concentración relámpago"] = {
336266,
},
["Arañuelo tragasangre"] = {
336311,
},
["Aparato armonioso"] = {
336314,
},
["Depositar ánima"] = {
336327,
336456,
345706,
347555,
},
["Sombras cauterizantes"] = {
336370,
},
["Resistencia a golpes críticos"] = {
336371,
},
["Escudo de luz pulsante"] = {
336465,
},
["Bóveda celestial"] = {
336470,
},
["Llenando"] = {
336506,
},
["Reflejo cristalino"] = {
336507,
},
["Ventaja: Espejo de vanidad"] = {
336527,
},
["Ventaja: Muñecos de práctica"] = {
336528,
},
["Ventaja: Ventaja 18"] = {
336529,
},
["Ventaja: Ventaja 19"] = {
336530,
},
["Ventaja: Deslices"] = {
336531,
},
["Ventaja: Ventaja 21"] = {
336532,
},
["Visiones de sir Denathrius"] = {
336533,
},
["Ventaja: Sombrero de fiesta del heraldo de la fiesta"] = {
336534,
},
["Ventaja: Ventaja 24"] = {
336535,
},
["Ventaja: Ventaja 25"] = {
336536,
},
["Ventaja: Ventaja 26"] = {
336537,
},
["Ventaja: Ventaja 27"] = {
336538,
},
["Ventaja: Ventaja 28"] = {
336539,
},
["Ventaja: Ventaja 29"] = {
336540,
},
["Ventaja: Ventaja 30"] = {
336541,
},
["Fragmentizo marchitante"] = {
336586,
},
["Fronda del heraldo"] = {
336588,
},
["Vigilia de la guardia de la reina"] = {
336592,
},
["Raíz tamizaalmas"] = {
336606,
},
["Equilibrio elemental"] = {
336730,
},
["Muerte ardiente del rompecielos"] = {
336734,
},
["Elementos profundamente arraigados"] = {
336738,
},
["Recordatorio ancestral"] = {
336741,
},
["Aparato trampero de Nesingwary"] = {
336743,
},
["Llave de portavoz de la muerte"] = {
336784,
},
["Orden temible"] = {
336819,
},
["Picadura de cobra de despiertallamas"] = {
336822,
},
["Llama de batalla"] = {
336841,
346746,
},
["Colmillos penetrantes de acecharylak"] = {
336844,
},
["Enfoque certero de Garra de Águila"] = {
336849,
},
["Núcleo de abominación palpitante"] = {
336865,
},
["Enfoque de ascuas"] = {
336866,
},
["Artimaña de acechaserpientes"] = {
336870,
},
["Secretos de la vigilia insomne"] = {
336878,
},
["Mellizos de la sacerdotisa del sol"] = {
336897,
},
["Golpes desorientadores de acecharylak"] = {
336901,
},
["Inyectores de veneno latente"] = {
336902,
},
["Fragmentos de hueso de carnicero"] = {
336907,
},
["Edificación: Poza de dragadores"] = {
336912,
},
["Edificación: Caseta de seguridad"] = {
336913,
347294,
},
["Personal: Decoradores dragadores"] = {
336914,
},
["Personal: Escenógrafos"] = {
336916,
},
["Personal: Embajador"] = {
336918,
336937,
339146,
339147,
},
["Personal: Meseros"] = {
336925,
},
["Personal: Seguridad"] = {
336932,
},
["Ventaja: Recepcionistas"] = {
336980,
},
["Ventaja: Aperitivos"] = {
336981,
},
["Ventaja: Degustación de ánima"] = {
336982,
},
["Ventaja: Asientos cómodos"] = {
336983,
},
["Mejora: Lista de invitados"] = {
336986,
336987,
336988,
},
["Corazón pecaminoso"] = {
337031,
},
["Obteniendo conocimiento"] = {
337039,
},
["Reliquia de sinergia demoníaca"] = {
337057,
},
["Decreto: Bendición de Mikanikos"] = {
337086,
},
["Decreto: Estima de Mikanikos"] = {
337088,
},
["Decreto: Favor de Mikanikos"] = {
337089,
},
["Decreto: Bendición de Baya Lunar"] = {
337103,
},
["Decreto: Estima de Baya Lunar"] = {
337104,
},
["Decreto: Favor de Baya Lunar"] = {
337105,
},
["Agonía perpetua de Azj'Aqir"] = {
337106,
},
["Cólera maléfica"] = {
337122,
},
["Potencial implosivo"] = {
337135,
},
["Llamada aterradora de inquisidor siniestro"] = {
337141,
},
["Fuerzas de la pesadilla astada"] = {
337146,
},
["Decreto: Bendición de la Condesa"] = {
337151,
},
["Decreto: Estima de la Condesa"] = {
337152,
},
["Decreto: Favor de la Condesa"] = {
337153,
},
["Núcleo de araña corpulenta"] = {
337159,
},
["Cenizas de Azj'Aqir"] = {
337166,
},
["Locura de Azj'Aqir"] = {
337169,
},
["Susurro de Yu'lon"] = {
337225,
},
["Tempestad del iluminado"] = {
337257,
},
["Ascuas de vestiduras diabólicas"] = {
337272,
},
["Último barril de Cerveza de trueno"] = {
337288,
},
["Trago poderoso"] = {
337290,
},
["Condensador del último emperador"] = {
337292,
},
["Toque fatal"] = {
337296,
},
["Delicia del invocador"] = {
337298,
},
["Subidón de proteína de gorm"] = {
337317,
},
["Plato con quiche de gorm"] = {
337319,
},
["Tácticas expertas"] = {
337322,
337323,
337324,
},
["Fluorescencia"] = {
337327,
},
["Babosa irradiada"] = {
337328,
},
["Baba hiperreactiva"] = {
337329,
},
["Trecho Celestial de Keefer"] = {
337334,
},
["Enfoque nublado"] = {
337343,
},
["Despuntar del alba"] = {
337473,
},
["X'anshi, regreso del Arzobispo Benedictus"] = {
337477,
},
["Equipo de batalla de Xuen"] = {
337481,
},
["Ignición jade"] = {
337483,
},
["Canto fúnebre orofeico"] = {
337486,
},
["Angustia colectiva"] = {
337504,
},
["Farol permaardor"] = {
435473,
},
["Poderío de medio gigante"] = {
337532,
},
["Favor de Mirada oscura"] = {
337534,
},
["Fortificación de llama vil"] = {
337545,
},
["Poder de Shaohao"] = {
337570,
},
["El Dechado demente"] = {
337594,
},
["Devoción de Uther"] = {
337600,
},
["Impulso de la vanguardia"] = {
337638,
},
["La sentencia del magistrado"] = {
337681,
},
["Núcleo Vil errático"] = {
337685,
},
["Contrato de mayordomo"] = {
337694,
},
["Azufre ardiente"] = {
345154,
},
["Talismán de presura"] = {
337766,
},
["Inflorescencia de la Fuente del Sol"] = {
337777,
},
["Quiebrasombras, primera alborada"] = {
337812,
},
["Sigilo grabado del vengador sagrado"] = {
337831,
},
["Establecer mapa de piedra angular: La Destrucción Necrótica"] = {
337836,
},
["El sagrario del protector ardiente"] = {
337838,
},
["Establecer mapa de piedra angular: Plaga Abrumadora"] = {
337839,
},
["Establecer mapa de piedra angular: Nieblas de Tirna Scithe"] = {
337840,
},
["Establecer mapa de piedra angular: Salones de Expiación"] = {
337841,
},
["Establecer mapa de piedra angular: Torres de Ascensión"] = {
337843,
},
["Establecer mapa de piedra angular: Teatro del Dolor"] = {
337844,
},
["Establecer mapa de piedra angular: El Otro Lado"] = {
337845,
},
["Establecer mapa de piedra angular: Profundidades Sanguíneas"] = {
337846,
},
["Baluarte de furia recta"] = {
337847,
},
["Reinado de reyes eternos"] = {
337850,
},
["Andanzas de matanza"] = {
337921,
},
["Talismán de persistencia"] = {
338075,
},
["Pasiones calcinadas"] = {
338138,
},
["Poción de salud"] = {
388620,
},
["Fuerza de la sangre"] = {
338385,
},
["Servicio de auxiliares: Depósito de componentes"] = {
338386,
},
["Tocar la flauta"] = {
338397,
339737,
},
["Espejo de vanidad"] = {
338414,
338585,
},
["Refrigerio del alma"] = {
338447,
358523,
},
["Eco de Eonar"] = {
338477,
},
["Llamarada embotellada de Chispabrillante"] = {
338502,
},
["Relación simbiótica"] = {
338506,
338507,
},
["Ilusión: Cólera del pecado"] = {
338542,
},
["Ilusión: Filo del pecado"] = {
338554,
},
["Juramento del druida anciano"] = {
338608,
},
["Círculo de la vida y la muerte"] = {
338657,
},
["Jarabe de concentración profunda"] = {
338658,
},
["Visión clara de Oneth"] = {
338661,
},
["Púlsar arcano primordial"] = {
338668,
},
["Carta especial, del organizador de fiestas \"premium\""] = {
338674,
},
["¡Kaja'mente!"] = {
338715,
},
["Trago de especias espumante"] = {
338736,
},
["Promociona la banda local"] = {
338740,
},
["Sacrificio de vitalidad"] = {
338743,
},
["Capa de alma de asesino"] = {
338784,
},
["Infusión glauca"] = {
338829,
},
["La lección del titán oscuro"] = {
338831,
},
["Visión de crecimiento eterno"] = {
338832,
},
["Crear Llamada de la dominación"] = {
339047,
},
["Furia de Ursoc recordada"] = {
339056,
},
["Tercer ojo del Carcelero"] = {
339058,
},
["Abrazo infundido con lufa"] = {
339060,
},
["Legado del durmiente"] = {
339062,
},
["Voluntad del orden natural"] = {
339063,
},
["Ansia del superpredador"] = {
339139,
},
["Ojo de simetría temible"] = {
339141,
},
["Curiosidad de ojo de gato"] = {
339144,
},
["Frasco de resistencia vil"] = {
339227,
},
["[DNT] Combine Scrolls"] = {
339296,
},
["Zarzas de escalofrío perpetuo"] = {
339303,
},
["Restaurando"] = {
353590,
353650,
357775,
},
["Sagacidad de Norgannon"] = {
339340,
},
["Murmullos en la oscuridad"] = {
339343,
},
["Sentencia de la Árbitra"] = {
339344,
},
["Proclamación de Sephuz"] = {
339348,
},
["Cebo de phantasma estable"] = {
339351,
},
["Llamada a Sabrina"] = {
339451,
},
["Polvo centelleante"] = {
339517,
346438,
},
["Llamada del dominio"] = {
339536,
},
["Correpecados Blanchy"] = {
339588,
},
["Cachorro de alatemible piel de piedra"] = {
339590,
},
["Pluma perdida"] = {
339593,
},
["Tragón arbóreo"] = {
339632,
},
["El conde"] = {
339668,
},
["Estridador de Caída del Pecado"] = {
339670,
},
["Vampi"] = {
339671,
},
["Pétreo"] = {
339674,
},
["Larva de piojo sangriento"] = {
339677,
},
["Luz centelleante"] = {
339700,
},
["Farol estelar"] = {
339723,
},
["Sueño reparador"] = {
339735,
},
["Equilibrio de todas las cosas"] = {
339942,
},
["Vinculasueños desgastado"] = {
339949,
},
["Bocadillo para lerión"] = {
339950,
},
["Destrero jurafauces"] = {
339956,
},
["Mano de Hrestimorak"] = {
339957,
},
["Rugido dominante"] = {
339960,
},
["Hon-gus"] = {
339976,
},
["Ratón de biblioteca"] = {
339979,
},
["Hojalaria"] = {
339981,
},
["Raigambre"] = {
339982,
},
["Destallonte"] = {
339983,
},
["Saltadora runaluz"] = {
339997,
},
["Saltadora brumosa"] = {
339998,
},
["Acaparadora de Resplandario"] = {
339999,
},
["Sir Reginald"] = {
340002,
},
["Clave de ofuscación"] = {
340046,
},
["Sortija frenética"] = {
340053,
},
["Atisbo fugaz de Lycara"] = {
340059,
},
["¡Pío!"] = {
340067,
},
["Caminamuerte tocado por el pecado"] = {
340068,
},
["Marca del maestro asesino"] = {
340076,
},
["Pluma de dragón reconfortante"] = {
340077,
},
["Pequeña cuchilla tóxica"] = {
340078,
},
["Esencia de colmillo de sangre"] = {
340079,
},
["Ladronzuelo presto"] = {
340081,
},
["Espada apocalíptica"] = {
340082,
},
["Insignia de Zoldyck"] = {
340083,
},
["Parche del crepusculante"] = {
340084,
},
["Varas de mimbre verdes"] = {
340085,
},
["Talismán de sagacidad"] = {
340086,
},
["Trabuco oculto"] = {
340088,
},
["Fragmento de alma de Akaari"] = {
340090,
},
["La podredumbre"] = {
340091,
},
["El necronom-i-ñom"] = {
340110,
},
["[DNT] Credit: Domination Blade"] = {
340131,
},
["Kit de reparación de cinturones"] = {
340145,
344041,
},
["Alas kyrianas regurgitadas"] = {
340153,
},
["Examinando herida"] = {
340190,
},
["Repiqueteo de las Fauces"] = {
340197,
},
["Piedra de hogar de necroseñor"] = {
340200,
},
["Claridad resonante"] = {
354837,
364925,
},
["Olla de charco de fango"] = {
340241,
},
["Recitado rápido"] = {
340276,
},
["Clave de atenuación"] = {
340284,
},
["Llamada a Felipe Férreo"] = {
340340,
},
["Llamada a Mondadientes"] = {
340465,
},
["Apaciguando"] = {
340484,
},
["Cornaguadaña umbrío"] = {
340503,
},
["Vara del atormentador"] = {
340554,
},
["Carbonis"] = {
340710,
},
["Dame una mano"] = {
340714,
},
["Carpal"] = {
340717,
},
["Mortiracha de torre"] = {
340721,
},
["Mortiracha silbante"] = {
340722,
},
["Cercenada"] = {
340723,
},
["Capa de la muerte"] = {
340766,
},
["Pergamino de teletransportación de Cromi"] = {
341154,
341259,
},
["Tomo sencillo de manipulación ósea"] = {
340825,
},
["Cómo entrenar a tu dragón"] = {
340826,
},
["Llamada a Guillotina"] = {
340839,
},
["Llamada a Naxx"] = {
340841,
},
["Arpeo de estigia"] = {
340845,
},
["Ilusión: Favor del cazador"] = {
340881,
},
["Llamada a Bolsa de gases"] = {
340882,
},
["Invocar a los caídos"] = {
340883,
},
["Faucerrata incendiaria"] = {
341081,
},
["Estabilizador de flujo de ánima"] = {
341097,
},
["Magma de estigia"] = {
341155,
},
["Grimorio descartado"] = {
341169,
},
["Aspecto de acólito"] = {
341175,
},
["Llamada al profesor"] = {
341181,
},
["Ballesta jurafauces"] = {
341220,
},
["Nidore Ocularis"] = {
341228,
},
["Encantamiento del hilasombras"] = {
341267,
},
["Ilusión: Espíritu eterno"] = {
341276,
},
["Clave de Oublion"] = {
341286,
},
["Reptador de las Fauces"] = {
341289,
},
["Masticador cinéreo"] = {
341292,
},
["Faucerrata frenética"] = {
341293,
},
["Acechador de las Fauces"] = {
341295,
},
["Rondador de Torghast"] = {
341298,
},
["Mordisqueador lavanda"] = {
341301,
},
["Voluntad de Remornia"] = {
341302,
},
["Cuchilla de hechicero"] = {
341420,
},
["Almas hermanadas"] = {
341423,
},
["Manto de ritualista"] = {
341424,
},
["Tinte de amatista"] = {
341428,
},
["Mortiracha imperecedera"] = {
341493,
},
["Faucerrata en descomposición"] = {
341494,
},
["Conjunto: Autoridad cosida de Maldraxxus"] = {
341496,
},
["Buscador de muerte"] = {
341497,
},
["Conjunto: Prontitud cosida de Maldraxxus"] = {
341499,
},
["Conjunto: Astucia cosida de Maldraxxus"] = {
341501,
},
["Conjunto: Lógica cosida de Maldraxxus"] = {
341503,
},
["Un par reunido"] = {
341505,
341506,
341507,
341508,
},
["Gelatinoso"] = {
341516,
},
["Gormulino espinafauces"] = {
341519,
},
["Ilusión: Voluntad inquebrantable"] = {
341598,
},
["El parasol de la Condesa"] = {
341624,
},
["Moco iridiscente"] = {
341635,
},
["Correpecados de la corte"] = {
341639,
},
["Página 76 de El necronom-i-ñom"] = {
341641,
},
["Infundir semilla de catalizador"] = {
341670,
},
["Filacteria en miniatura"] = {
341674,
},
["Parasol negro elegante"] = {
341678,
},
["Parasol morado desgastado"] = {
341682,
},
["Cabeza arrojadiza"] = {
341698,
},
["Ira del campeón congelado"] = {
341724,
},
["Can oscuro belicosido"] = {
341766,
},
["Mensaje ancestral"] = {
341773,
},
["Melenaoscura altoviento"] = {
341776,
},
["Contemplación mesurada"] = {
341804,
},
["Geist pútrido"] = {
341825,
},
["Ilusión: Alma trascendente"] = {
341842,
},
["Ilusión: Alma salvaje"] = {
341849,
},
["Tinta cinérea"] = {
341908,
},
["Pigmento mucoso"] = {
341909,
},
["Sierrahuesos dentada"] = {
341911,
},
["Máscara de médico de la peste"] = {
341912,
},
["Lente espectral"] = {
342032,
},
["Restaurando recuerdo"] = {
342040,
367716,
},
["Piedra de pecados venthyriana"] = {
342122,
},
["Dar el ejemplo"] = {
342156,
},
["Pegote de gorm extrapegajoso"] = {
342216,
},
["Arrojar néctar"] = {
342279,
},
["Extraer estigia"] = {
342285,
347666,
347667,
347669,
},
["Introspección eterna"] = {
342316,
},
["Cielocrín ascendido"] = {
342335,
},
["Forraje fúngico"] = {
342337,
},
["Estratagema de Talbadar"] = {
342415,
},
["Ráfaga de viento cargado de ánima"] = {
342427,
},
["Mota de sol persistente"] = {
342432,
342433,
},
["Atenuante de estigia"] = {
342478,
},
["Maestro de alimentos Stue"] = {
342487,
},
["Refrigerio empíreo"] = {
342520,
},
["Catalizador mutante"] = {
342634,
},
["Polilla de Ardenweald ambarina"] = {
342666,
},
["Revoloteadora vibrante"] = {
342667,
},
["Cazador aladesértica"] = {
342668,
},
["Cérvido majestuoso pálido"] = {
342671,
},
["Aleteadora avespoide"] = {
342678,
},
["Aurélida astrohonda"] = {
342680,
},
["Agregar afijo de piedra angular: Orgulloso"] = {
342699,
},
["Coerción estigia"] = {
342725,
},
["Tributo del margrave Krexus"] = {
342785,
},
["Mini Tierras de las Sombras: Gran maestro Vole"] = {
342791,
},
["El mejor amigo de un ensamblaje"] = {
342811,
},
["Matriz de posibilidades"] = {
342815,
},
["Movimiento libre"] = {
342890,
},
["Bengala de emergencia"] = {
342909,
},
["Marcar misión - Gran grisgrís encontrado"] = {
343042,
},
["Marca del artesano III"] = {
343102,
343186,
343192,
343201,
343677,
},
["Fuerza del fuego"] = {
343191,
},
["Escape de la realidad"] = {
343250,
},
["Dictando una carta"] = {
343305,
},
["Jaula de ánima desbordante"] = {
343385,
343387,
},
["Desgarrar ánima"] = {
343393,
343397,
},
["Corazón de una gárgola"] = {
343399,
343401,
},
["Juego de té de sinvyr"] = {
343403,
},
["Desatar la tormenta de huesos"] = {
343411,
},
["Semilla apenas reluciente"] = {
343441,
},
["Aquilón aguerrido"] = {
343550,
},
["Agua bendita embotellada con cuidado"] = {
343562,
},
["Los Declarados"] = {
343563,
},
["Recolectar agua prístina"] = {
343579,
},
["Arnés de buscafauces"] = {
343632,
},
["Agregar afijo de piedra angular: Tormentoso"] = {
343700,
},
["Agregar afijo de piedra angular: Rencoroso"] = {
343701,
},
["Agregar afijo de piedra angular: Inspirador"] = {
343702,
},
["[DNT] Kill Credit: Words have Power"] = {
343717,
},
["Mejor colega de Cefalopétreo"] = {
343719,
},
["Invitación: Chufa"] = {
343780,
},
["Invitación: Gran maestro Vole"] = {
343781,
},
["Talismán de invierno eterno"] = {
343817,
},
["Jalea olorosa"] = {
343827,
},
["Lazo de piedra de pecados"] = {
343960,
},
["Lazo de Val'kyr"] = {
343963,
},
["Púa glotona"] = {
344063,
},
["Retroalimentación sináptica"] = {
344117,
},
["Grisgrís falsificado"] = {
344177,
},
["Infusión consumidora"] = {
344221,
},
["Can de guerra combativo"] = {
344228,
},
["Añejo sanguino"] = {
344231,
},
["Espejo lazomaná"] = {
344243,
344245,
},
["Poción de velocidad de psicopompa"] = {
344314,
},
["[DNT] Animacones Collected"] = {
344326,
},
["Glifo del camaleón presto"] = {
344335,
},
["El camaleón presto"] = {
344337,
},
["Glifo del camaleón acuático"] = {
344340,
},
["El camaleón acuático"] = {
344339,
},
["Glifo del camaleón aéreo"] = {
344341,
},
["El camaleón aéreo"] = {
344343,
},
["Corazón de sobra"] = {
344508,
},
["Cerebro de sobra"] = {
344509,
},
["Ojo de sobra"] = {
344511,
},
["Pie de sobra"] = {
344512,
},
["Estómago de sobra"] = {
344513,
},
["Conjunto: Corteza de guerra invernato"] = {
344518,
},
["Conjunto: Aspecto invernato"] = {
344519,
},
["Conjunto: Vestiduras invernato"] = {
344520,
},
["Conjunto: Atavío invernato"] = {
344521,
},
["Conjunto: Corteza de guerra del conservador"] = {
344522,
},
["Conjunto: Aspecto del conservador"] = {
344523,
},
["Conjunto: Vestiduras del conservador"] = {
344524,
},
["Conjunto: Atavío del conservador"] = {
344525,
},
["Arsenal: Armas invernato"] = {
344526,
},
["Poliedro de polimorfia"] = {
344531,
},
["Necrorraya protuberante"] = {
344574,
},
["Necrorraya pestilente"] = {
344575,
},
["Necrorraya infestada"] = {
344576,
},
["Sabueso sombrío sometido"] = {
344577,
},
["Espantajo de corredor"] = {
344578,
},
["Carretilla de carrera"] = {
344646,
},
["Engullidor voraz"] = {
344659,
},
["Legionario pétreo"] = {
344686,
},
["Vasija de fuego aterrador"] = {
349857,
},
["Cría abisal tocada por la luna"] = {
344755,
},
["Árbitro de vulgaridad"] = {
344785,
},
["Adquisición de piedra de pecados"] = {
344791,
},
["Pluma del archivista"] = {
344792,
},
["Subcontratación de piedra de pecados"] = {
344793,
},
["Yelmo de los dominados"] = {
344795,
},
["Astucia angelical"] = {
344802,
},
["Corazón de Al'ar astillado"] = {
344900,
},
["Penacho de plumaje humeante"] = {
344915,
344916,
},
["Depredador husmeador"] = {
345019,
345113,
},
["Lanzar una moneda"] = {
345053,
},
["Arsenal: Armas de los maestros de puntadas"] = {
345098,
},
["Reanimador espectrofásico desechable"] = {
345130,
},
["Ignición de alma"] = {
345214,
345251,
423611,
},
["Tributo a Krexus"] = {
345256,
},
["Cruce a La Bodega Raíz"] = {
345294,
},
["Cruce a La Gruta Distante"] = {
345295,
},
["Cruce a Los Estanques Lejanos"] = {
345296,
},
["Cruce a Calma de Arkelios"] = {
345297,
},
["Cruce al Retiro Olvidado"] = {
345298,
},
["Cruce a la Baja Foresta"] = {
345299,
345300,
345301,
},
["Glifo de asimilación"] = {
345319,
345500,
},
["Cadena de odio"] = {
345357,
},
["Ilusión: Espíritu devoto"] = {
345392,
},
["Piedra de hogar kyriana"] = {
345393,
},
["Vals sanguinario"] = {
345431,
345432,
},
["Ampolla de putrefacción"] = {
345465,
},
["Favor de la Arconte"] = {
345474,
345502,
},
["Realidad infinita"] = {
345482,
},
["Aparato de realineamiento espacial"] = {
345487,
},
["Moco de división infinita"] = {
345490,
},
["Batería de ánima sobrecargada"] = {
345530,
},
["Emisor de campo de ánima"] = {
345533,
},
["Toxina de alaflagelada"] = {
345545,
345547,
},
["Gancho para carne de sobra"] = {
345548,
},
["Filacteria cargada"] = {
345549,
},
["Filacteria agitada"] = {
345551,
},
["Escudo estigio"] = {
413760,
},
["Cartera de esbirros despreciables"] = {
345567,
},
["Voracidad"] = {
345595,
},
["Chasquido"] = {
345669,
},
["Vial de esencia espectral"] = {
345695,
},
["Vísceras de odio fusionado"] = {
345697,
},
["Plumoso auxiliar"] = {
345740,
},
["Plumoso perdido"] = {
345741,
},
["Saltarín lerión"] = {
345742,
},
["Cachorro de lerión"] = {
345744,
},
["Hogar siempre abundante"] = {
345745,
},
["Desplegar camilla"] = {
345753,
},
["Mirando"] = {
345780,
},
["Conjunto: Armadura de tela de Gladiador siniestro"] = {
345794,
345796,
},
["Conjunto: Armadura de cuero de Gladiador siniestro"] = {
345797,
345798,
},
["[DNT] Summon Soothing Vesper"] = {
345799,
},
["Conjunto: Armadura de malla de Gladiador siniestro"] = {
345800,
345831,
},
["Rubí de almapunción"] = {
345801,
},
["Códice lúgubre"] = {
345877,
},
["Conjunto: Armadura de placas de Gladiador siniestro"] = {
345833,
345835,
},
["Conjunto: Armadura de placas de Gladiador atroz"] = {
345836,
345838,
},
["Conjunto: Armadura de malla de Gladiador atroz"] = {
345840,
345841,
},
["Conjunto: Armadura de cuero de Gladiador atroz"] = {
345842,
345843,
},
["Conjunto: Armadura de tela de Gladiador atroz"] = {
345844,
345845,
},
["Conjunto: Armadura de placas de Gladiador infame"] = {
345846,
345847,
},
["Conjunto: Armadura de malla de Gladiador infame"] = {
345849,
345850,
},
["Conjunto: Armadura de tela de Gladiador infame"] = {
345853,
345854,
},
["Marca de pureza"] = {
345863,
},
["Juguete favorito de Gelatinoso"] = {
345897,
},
["Suministros para fiestas de Kevin"] = {
345899,
},
["Carillón de llamamiento"] = {
345912,
},
["Vial de regeneración de baba"] = {
345939,
},
["Arsenal: Alijo de armas de la duda"] = {
345956,
},
["Arsenal: Alijo de armas de la sabiduría"] = {
345958,
},
["Extractor de esencia"] = {
345981,
},
["Armas fauceforjadas"] = {
354538,
},
["[DNT] Place Egg"] = {
346120,
},
["Conjunto: Vestimentas del discordante"] = {
346126,
},
["Conjunto: Atuendo del discordante"] = {
346128,
},
["Conjunto: Anillas del discordante"] = {
346129,
},
["Conjunto: Placa de guerra del discordante"] = {
346131,
},
["Cazador de fase veridiano"] = {
346136,
},
["Portal portátil del asistente: Bastión"] = {
346167,
},
["Portal portátil del asistente: Oribos"] = {
346168,
},
["Portal portátil del asistente: Ardenweald"] = {
346170,
},
["Portal portátil del asistente: Maldraxxus"] = {
346171,
},
["Portal portátil del asistente: Revendreth"] = {
346173,
},
["\"Ascendido adorable\""] = {
346181,
},
["\"Feeris volador\""] = {
346182,
},
["Lucy"] = {
346192,
},
["Correa de mascota jurafauces"] = {
346226,
},
["Tramposo spriggan"] = {
346236,
},
["Spriggan hoja invernal"] = {
346260,
},
["Naturaleza más oscura"] = {
346264,
},
["Dummy (DNT)"] = {
347299,
},
["Orbe de contención"] = {
346276,
},
["Planeador de Tazavesh"] = {
346554,
},
["Travesuras mágicas"] = {
452533,
1236603,
},
["PH Wolf Serpent"] = {
346718,
},
["Serenata"] = {
346719,
},
["Colocar cadenas del cielo"] = {
346772,
},
["Talismán estabilizador de alma"] = {
346917,
},
["Sigilo de lo desconocido"] = {
347020,
},
["Costuras ajustadas"] = {
347050,
},
["Esencia de caminafallas encerrada"] = {
347080,
},
["Palabra de regreso"] = {
355318,
357919,
},
["Bolsillos extradimensionales"] = {
347107,
},
["Pulsera de antigüedad"] = {
347108,
},
["Lupa de encanto inusual"] = {
347109,
},
["Insignia de rango: Coleccionista certificado"] = {
347110,
},
["Vasija de espíritus desafortunados"] = {
347111,
},
["Prisma de ritual de fortuna"] = {
347113,
},
["Festín de pescado extraazucarado"] = {
347175,
347176,
},
["Canto festivo"] = {
347182,
},
["Sacrificio del ancestro"] = {
347193,
},
["Faucerrata de velocidad inusual"] = {
347231,
},
["Miasma de las Fauces"] = {
347232,
},
["Infusor fantasmal"] = {
347233,
},
["Cadena levitante animada"] = {
347241,
},
["Señor de las moscas cadavéricas"] = {
347250,
},
["Alatajo surcacielos"] = {
347251,
},
["Croador de guerra feroz"] = {
347255,
347256,
},
["Mano esquelética con dedos pegajosos"] = {
347378,
},
["Buscar recuerdos perdidos"] = {
347413,
},
["Arsenal: Armas de Gladiador siniestro"] = {
347437,
347438,
},
["Arsenal: Armas de Aspirante siniestro"] = {
347439,
347440,
},
["Arsenal: Armas de Aspirante atroz"] = {
347441,
347442,
},
["Arsenal: Armas de Gladiador atroz"] = {
347443,
347444,
},
["Arsenal: Armas de Aspirante infame"] = {
347445,
347446,
},
["Arsenal: Armas de Gladiador infame"] = {
347447,
347448,
},
["Arsenal: Arsenal de Aspirante corrupto"] = {
347449,
347450,
},
["Arsenal: Armas de Gladiador corrupto"] = {
347451,
347452,
},
["Filete de hierba con mucho limón"] = {
347455,
347457,
},
["Festín extraelegante de la Luna Negra"] = {
347509,
347510,
},
["Magullador domado"] = {
347536,
},
["Neutralizador de centinela"] = {
347596,
},
["Rastreo de rubíes infundidos"] = {
347600,
347601,
},
["Privilegio de Denathrius"] = {
347649,
},
["Reliquia de los Primeros"] = {
347760,
},
["Cueroesquirla de berilo"] = {
347810,
},
["Ardecielos de zafiro"] = {
347812,
},
["Aumento velado"] = {
347901,
},
["Cantoral de la Senda"] = {
348135,
},
["Lira del propósito sagrado"] = {
348136,
348137,
},
["Campana divina del instructor"] = {
367896,
},
["Anciano errante"] = {
348162,
},
["Condensador de ira"] = {
348249,
},
["Escudo sagrado"] = {
433380,
433472,
433473,
433474,
},
["Faltriquera de grúmel"] = {
348560,
},
["Pericop"] = {
348561,
},
["Detección de estigia"] = {
348628,
},
["Succionar estigia"] = {
348633,
},
["Soul Ignition (Test)"] = {
348718,
},
["Gorm de guerra sañoso"] = {
348769,
348770,
},
["Cohesión necrótica"] = {
348867,
},
["Looted Antonement Crypt Key [DNT]"] = {
348982,
},
["Confirmation Check [DNT]"] = {
348992,
349002,
349003,
349005,
349006,
349007,
349008,
349009,
349010,
349011,
},
["Potenciador de viaje de negociante"] = {
349397,
},
["Acechaguerras feroz"] = {
349823,
349824,
},
["Brúfalo noble"] = {
349935,
},
["Libélula escurridiza ámbar"] = {
349943,
},
["Insertar página"] = {
349982,
349983,
349984,
},
["Precognición"] = {
377360,
},
["Devolución de phantasma"] = {
350266,
},
["Caparamagma"] = {
350219,
},
["Babosa de magma líquido caliente"] = {
350220,
},
["Poción de putrefacción"] = {
350233,
},
["Invocar sabueso sombrío feral"] = {
350274,
},
["Detectar engaño"] = {
350591,
},
["Cadenas potenciadas"] = {
350702,
},
["Códice de vigor renovado"] = {
351138,
},
["Lanza de corazón fiel"] = {
351170,
356552,
},
["¡Enfurecido!"] = {
351211,
},
["Primera técnica"] = {
351308,
},
["Líder de manada truenoespín concedido"] = {
351408,
},
["17.º aniversario de WoW"] = {
351490,
},
["Carga preternatural"] = {
351527,
},
["Truco de Baya Lunar"] = {
352729,
},
["[DNT] Use Item"] = {
351627,
351882,
351883,
351884,
351885,
351886,
351887,
351888,
351889,
},
["Esferilombriz de amatista perfecta"] = {
351636,
},
["Bolsa volátil"] = {
351679,
367901,
},
["Matrix Beacon (DNT)"] = {
387759,
},
["Dinarratas de cola larga"] = {
351847,
},
["Púas de hierro"] = {
351867,
},
["Golpes absorbentes"] = {
351871,
},
["Lanza de Korayn"] = {
351878,
},
["Prisa temporal"] = {
351896,
},
["Piel claveteada"] = {
351897,
},
["Técnica secreta de So'leah"] = {
351926,
351927,
368509,
368513,
},
["Credenciales fraudulentas"] = {
351986,
},
["Push Cash"] = {
352058,
},
["Credenciales aceptables"] = {
352081,
},
["Disfraz precario"] = {
352115,
},
["Vuelo en las Tierras de las Sombras"] = {
352177,
},
["Sanación de primera clase"] = {
352270,
},
["Llamado de Chufa"] = {
352289,
},
["Mano de Bahmethra"] = {
352309,
},
["Eslabones de Bahmet"] = {
352310,
},
["Luto"] = {
352426,
},
["Elemental postal miniatura en un sobre"] = {
352429,
},
["Partepiernas de los Cazadores salvajes"] = {
352441,
},
["Bastón de Niya"] = {
352583,
},
["Siphon Fury (DNT)"] = {
352626,
},
["Carga la hojarruna"] = {
352696,
},
["Can oscuro imperecedero"] = {
352742,
},
["Piedra de falla desequilibrada"] = {
352795,
352915,
},
["Zancacuernos dermacielo"] = {
352926,
},
["Summon Hostile"] = {
353031,
},
["Devorador de almas de Gladiador desencadenado"] = {
353036,
},
["Esferarcana"] = {
361382,
397622,
397623,
397624,
},
["Ratero"] = {
353208,
},
["Abominito"] = {
353204,
353206,
},
["Vermis de éter infundido"] = {
353230,
},
["Planeador de maestro de cártel"] = {
353263,
},
["Planeador de consejero de Xy"] = {
353264,
},
["Planeador de vándalo"] = {
353265,
},
["El té del Duque demente"] = {
353266,
354016,
354017,
354018,
},
["Truco de Baya Lunar: Caracol"] = {
353333,
},
["Astuto"] = {
353450,
408161,
},
["Dragonizo mecánico atemporal"] = {
353442,
},
["Frenesí de la abominación"] = {
353447,
364754,
},
["Vermis de éter lomoplateado"] = {
353451,
},
["Esferilombriz rubí"] = {
353456,
},
["Esferilombriz turquesa"] = {
353457,
},
["Esferilombriz topacio"] = {
353458,
},
["Gurgl"] = {
353460,
},
["Regocijo sádico"] = {
359168,
},
["Tomo nigromántico prohibido"] = {
353492,
356351,
},
["Lamento del alma en pena"] = {
353511,
},
["Gizmo"] = {
353525,
386356,
},
["Insólita"] = {
353528,
},
["Carroña"] = {
353529,
},
["Zumbador invasivo"] = {
353569,
},
["Aguijonero de amarantina"] = {
353570,
},
["Guantelete constrictor"] = {
353638,
},
["Ferrogarra"] = {
353639,
},
["Ojo dorado"] = {
353644,
},
["Mordisquero"] = {
353645,
},
["Ojo de omnividencia"] = {
353648,
},
["Ojo de exterminación"] = {
353649,
},
["Caballero oscuro dorado"] = {
353656,
},
["Esbirro jurafauces"] = {
353658,
},
["Mord'al Lucero de la Noche"] = {
353659,
},
["Rook"] = {
353661,
},
["Espécimen korthiano"] = {
353663,
},
["Gromit cubierto de musgo"] = {
353664,
},
["Aunian doméstico"] = {
353665,
},
["Rechinadientes"] = {
353666,
},
["Reforjando"] = {
354232,
},
["Motas de lava"] = {
353713,
},
["Rastreo de bóveda de ánima"] = {
353737,
},
["Sentencia final"] = {
353822,
364748,
},
["Retazos de recuerdos"] = {
353852,
},
["Un pequeño bastón invernal"] = {
353855,
},
["Salvajezno de Ardenweald"] = {
353856,
},
["Salvajezno otoñal"] = {
353857,
},
["Salvajezno invernal"] = {
353858,
},
["Salvajezno estival"] = {
353859,
},
["Salvajezno primaveral"] = {
353860,
},
["Alatumba de obsidiana"] = {
353866,
},
["Alatumba de Caída del Pecado"] = {
353872,
},
["Alatumba pálido"] = {
353873,
},
["Aquilón elíseo"] = {
353875,
},
["Aquilón de los Rechazados"] = {
353877,
},
["Aquilón de ascendiente"] = {
353880,
},
["Transferencia desenfrenada"] = {
353882,
364755,
},
["Mosca cadavérica maldraxxi"] = {
353883,
},
["Mosca cadavérica regia"] = {
353884,
},
["Enjambrista de batalla"] = {
353885,
},
["Conjunto: Atuendo de espíritu puro"] = {
353899,
},
["Conjunto: Atuendo de Arboleda del Crepúsculo"] = {
353901,
},
["Conjunto: Atuendo de promesa otoñal"] = {
353902,
},
["Conjunto: Atuendo del crepúsculo azur"] = {
353903,
},
["Base de trofeo de Caminante del Destino"] = {
353904,
},
["Conjunto: Vestimentas de asistente de Marileth"] = {
353907,
},
["Conjunto: Vestimentas de nigromanto de iniciado"] = {
353909,
},
["Conjunto: Vestimentas de nigromante de vanguardia"] = {
353910,
},
["Conjunto: Vestimentas de nigromante rebelde"] = {
353912,
},
["Conjunto: Ropajes de corte de cosechador"] = {
353914,
},
["Conjunto: Vestimentas del inquisidor cortesano"] = {
353915,
},
["Conjunto: Ropajes de venthyr pecaminoso"] = {
353916,
},
["Conjunto: Vestimentas del inquisidor pecaminoso"] = {
353917,
},
["Conjunto: Ropajes de campo de batalla de Renathal"] = {
353918,
},
["Conjunto: Vestimentas de inquisidor de campo de Renathal"] = {
353920,
},
["Conjunto: Ropajes de corte radiante"] = {
353921,
},
["Conjunto: Vestimentas del inquisidor redimido"] = {
353922,
},
["Conjunto: Atavío de aspirante preascensión"] = {
353923,
},
["Conjunto: Atavío de aspirante devoto"] = {
353924,
},
["Ensemble: Atavío del mensajero de campo de batalla"] = {
353925,
},
["Conjunto: Atavío de aspirante Rechazado"] = {
353926,
},
["Crear cosas esenciales"] = {
353944,
442459,
},
["Otorgar reconocimiento"] = {
353960,
},
["Otorgar conductos"] = {
353962,
},
["Contrato: Avanzada de la Muerte"] = {
353999,
354000,
},
["Un pequeño vial de baba"] = {
354019,
},
["Recuerdos de la fiesta"] = {
359040,
},
["Indulgencia pecaminosa"] = {
364816,
},
["Afinidad de almas"] = {
364815,
},
["Espíritus celestiales"] = {
364819,
},
["Enjambre desbocado"] = {
364818,
},
["Oleada pecaminosa"] = {
354131,
364933,
},
["Nido de aguijoneador furioso"] = {
354171,
},
["Eco armónico"] = {
354186,
364853,
},
["Una pequeña piedra de pecados"] = {
354188,
},
["Un par de alas pequeñas"] = {
354214,
},
["Liberar espectro"] = {
354282,
},
["Escrutinio de la muerte"] = {
354294,
364855,
},
["Conjurar gemelo"] = {
354305,
},
["Placer pecaminoso"] = {
354333,
364854,
},
["Colonia de faucerratas"] = {
354336,
},
["Destrero penumbroso de sagrario"] = {
354351,
},
["Destrero penumbroso ligado al alma"] = {
354352,
},
["Destrero caído"] = {
354353,
},
["Mano de Nilganihmaht"] = {
354354,
},
["Mano de Salaranga"] = {
354355,
},
["Cueroesquirla ámbar"] = {
354356,
},
["Cueroesquirla carmesí"] = {
354357,
},
["Umbragarra"] = {
354358,
},
["Alatajo feroz"] = {
354359,
},
["Alatajo granate"] = {
354360,
},
["Alatajo luxocaso"] = {
354361,
},
["Cierva errante de Arden "] = {
354362,
},
["Runa vantus: Sagrario de Dominación"] = {
354383,
354394,
},
["Alas efímeras"] = {
354411,
},
["Embate tóxico"] = {
354473,
364928,
},
["Runa de dominación"] = {
354544,
},
["Cúmulo de ánima"] = {
354965,
},
["Recuerdos de tiempos más felices"] = {
354583,
},
["Consultar los huesos"] = {
354603,
},
["Escisión elemental"] = {
354647,
364736,
},
["Lluvia floral"] = {
354681,
354885,
},
["Flauta de hueso pálido"] = {
354692,
354800,
},
["Obediencia"] = {
354703,
364927,
},
["Púa mortal"] = {
354731,
364926,
},
["Blinky"] = {
354743,
},
["Dulce de roca porosa"] = {
354759,
354768,
},
["Té crepuscular"] = {
354764,
},
["Pan de harina de hueso"] = {
354766,
},
["Cazador de reliquias de las Tierras de las Sombras"] = {
354790,
},
["Ojo de ánima"] = {
354792,
},
["Piedra de falla reparada"] = {
354795,
},
["Huesos oráculo pálidos"] = {
354797,
},
["Lluvia de antorcha"] = {
354872,
354884,
},
["Lluvia de viudalia"] = {
354873,
354882,
},
["Lluvia de gloria"] = {
354875,
354881,
},
["Lluvia de corraíz"] = {
354877,
354880,
},
["Correa de ánima"] = {
354888,
355184,
},
["Chispa de conocimiento"] = {
355023,
},
["Supresión auditiva"] = {
355065,
},
["Pluma fina de alatajo"] = {
355085,
},
["Resonancia divina"] = {
364724,
},
["Mazo de lealtad"] = {
364719,
},
["Estaciones de abundancia"] = {
364715,
},
["Estatua de piedra porosa"] = {
355159,
355187,
},
["Estatua de piedra sombreada"] = {
355175,
355189,
},
["Toalla de mano velada"] = {
355183,
},
["Chuchería de mascota esquiva"] = {
355215,
355354,
},
["Deber infinito"] = {
355298,
},
["Reliquia de los Baldíos Helados"] = {
355301,
},
["Llamado del Señor de la Escarcha"] = {
355303,
},
["Felino espectral"] = {
355304,
},
["Previsión invasiva"] = {
355305,
},
["Deshacer el destino"] = {
368205,
},
["Nigromancia prohibida"] = {
356212,
},
["Glándula ocular titánica"] = {
355313,
},
["Égida de Annhylde"] = {
358712,
359152,
},
["Una voz en la oscuridad"] = {
355319,
},
["Introspección atormentada"] = {
355321,
356334,
},
["Decantador del aullido sin fin"] = {
355323,
},
["Fragmento de potro del atormentador"] = {
355324,
},
["Torno de alma de ébano"] = {
355327,
357558,
},
["Matriz de defensa reactiva"] = {
355329,
},
["Amplificador de fusión rescatado"] = {
355333,
},
["Grilletes de jurafauces"] = {
355441,
},
["Ascuas radiantes"] = {
364722,
},
["Pluma olvidada"] = {
355582,
},
["Caja de cadenas ruidosas"] = {
355760,
},
["Mirada de agonía"] = {
355886,
364827,
},
["Matanza abrasadora"] = {
355890,
364825,
},
["Grillete con bola personal"] = {
355953,
},
["Juramento demoníaco"] = {
355996,
364826,
},
["Encuentra un espía"] = {
356054,
},
["Absorción de energía"] = {
381319,
},
["Portal de la Falla"] = {
356497,
},
["Anillo de duplicidad"] = {
356199,
},
["Carroñero estigio"] = {
356226,
},
["Runas korthianas antiguas"] = {
356229,
},
["DNT - Shards of Domination - Tuning Buff"] = {
356245,
},
["Vínculo del más allá"] = {
356248,
},
["Disfraz de morfo"] = {
356284,
},
["Mostrar champifauces sabroso"] = {
356287,
},
["Fragmento de aniquilación"] = {
356344,
364936,
},
["Kill Credit: Key [DNT]"] = {
356348,
},
["Sentidos sincronizados"] = {
356354,
},
["Espada cercenante"] = {
356360,
},
["Cartera de alma decadente"] = {
356362,
364935,
},
["Fragmentos de las astas antiguas"] = {
356375,
364742,
},
["Orden cadavérica"] = {
364916,
},
["Palabra de las sombras: manipulación"] = {
364914,
},
["Armonía esférica"] = {
364913,
},
["Juzgar alma"] = {
356419,
},
["Lanzar tentáculo"] = {
356439,
},
["Carillón de la armonía"] = {
356451,
},
["Lanzar juguete"] = {
356487,
},
["La historia de Serge"] = {
356488,
},
["Lanzar palo brillante"] = {
356496,
},
["Magullador desenfrenado"] = {
356501,
},
["Carillón de fe"] = {
356505,
},
["Impostura"] = {
356516,
},
["Grilletes de imprecación"] = {
356565,
356566,
},
["Mostrando"] = {
1266346,
},
["Brebaje abundante"] = {
356592,
364860,
},
["Energía desbocada"] = {
356593,
},
["Engarzador transaleación"] = {
356613,
},
["Faltriquera de fragmentos filosos"] = {
356618,
364740,
},
["Otorgar poder: Asalto calculado"] = {
356628,
},
["Otorgar poder: Escudo refractivo"] = {
356672,
},
["Jarrón oscuro de Zovaal"] = {
356688,
},
["Armonía de línea feérica"] = {
356705,
364861,
},
["Champifauces dudosos"] = {
356708,
},
["Cambiar posición de arma"] = {
356750,
},
["Vórtice de carillón resonante"] = {
356789,
364733,
},
["Enseñanzas siniestras"] = {
356818,
364859,
},
["Corazón de los feéricos"] = {
356877,
364856,
},
["Entregar reliquia"] = {
356933,
356934,
356936,
356938,
356939,
356940,
},
["Silbato agudo"] = {
357012,
},
["Preparar kit de ofrenda"] = {
357020,
},
["Corazón aliviado"] = {
357044,
},
["Derramar el té"] = {
357079,
},
["[DNT] Kill Credit: Tea"] = {
357088,
},
["Tomo de construcciones monstruosas"] = {
357169,
},
["Cartera de seguridad"] = {
357287,
},
["Espíritu de Ka-Sha"] = {
357293,
},
["Celda de lujo del Carcelero"] = {
357381,
},
["Champifauces evolucionados"] = {
357433,
},
["Primera pluma de auxiliar"] = {
357437,
},
["Proyección de las Fauces"] = {
357459,
},
["Linimento cinéreo"] = {
357489,
},
["Personalizador de Racer 19.9.3"] = {
357546,
},
["Rendir tributo"] = {
357585,
358607,
358617,
358618,
358620,
358621,
},
["Carga de divinidad"] = {
357773,
359003,
},
["Armamentos dormidos"] = {
357590,
},
["Añublo de alma en pena"] = {
357595,
359180,
},
["Poderío tortuoso"] = {
357672,
},
["Gromit huelebotín"] = {
357998,
},
["Ventisca esclavizada"] = {
358072,
},
["Tomo de pecados pequeños"] = {
358092,
},
["Té favorito de Theotar"] = {
358111,
},
["Agregar afijo de piedra angular: Atormentado"] = {
358284,
},
["Caminamuerte almatorturada"] = {
358319,
},
["Iluminado"] = {
1236652,
},
["Extraer fragmento"] = {
358498,
},
["Tutelaje severo"] = {
358562,
358565,
358567,
358569,
358571,
},
["[DNT] Update Interactions (Self) (Aura Applied/Removed)"] = {
358675,
},
["Jaithys, la Espada de la prisión"] = {
358682,
},
["Autorreplicación"] = {
358714,
},
["Vigilancia de la guardia de los Natonocturno"] = {
358927,
},
["Pulverización"] = {
379492,
},
["Tendón de voluta de ánima"] = {
358958,
},
["Emplumado de flecha etéreo"] = {
358959,
},
["Hipogrifo de Val'sharah"] = {
359013,
},
["Motivador de Firim"] = {
359037,
359089,
},
["Legion Timewalking Marker"] = {
359069,
363386,
},
["Vombata cuoreluz"] = {
359229,
},
["Huelecristales curioso"] = {
359230,
},
["Vombata oscurecido"] = {
359231,
},
["Vombata ornamentado"] = {
359232,
},
["Protovenado consagrado"] = {
359276,
},
["Corcel de Zereth hendido"] = {
359277,
},
["Trotamuertes"] = {
359278,
},
["Mochila de Navarro"] = {
359307,
},
["Wen Lo, el colmillo del río"] = {
359317,
},
["Tomo de hechizos volador"] = {
359318,
},
["Caldera vacía de sopa de piedra"] = {
359333,
},
["Preparar caldera de sopa de piedra"] = {
359336,
},
["Avespoide alabronce"] = {
359364,
},
["Zumbido"] = {
359366,
},
["Rencoria forjada"] = {
359367,
},
["Raptora fauceliente"] = {
359372,
},
["Zambullidor raptora"] = {
359373,
},
["Helícido de bronce"] = {
359376,
},
["Prototipo de fugazópodo fallido"] = {
359377,
},
["Helícido escarlata"] = {
359378,
},
["Aurélida brillante"] = {
359379,
},
["Acechaabismos"] = {
359380,
},
["Aurélida críptica"] = {
359381,
},
["Reptador genesíaco"] = {
359401,
},
["Trepador tarácnido"] = {
359402,
},
["Arácnido inefable"] = {
359403,
},
["Caminamuerte necrodistorsionado"] = {
359407,
},
["Beso divino de Ohn'ahra"] = {
359408,
},
["Nutruk de comerciante de Iskaara"] = {
359409,
},
["Bufónido placaáurea"] = {
359413,
},
["Trampa de contención"] = {
359426,
359717,
1218997,
},
["Conquista la pista"] = {
359464,
},
["Vinculación estigia"] = {
359493,
},
["Desocultador"] = {
359507,
},
["18.º aniversario de WoW"] = {
359530,
},
["Corcel de Zereth carcinado"] = {
359545,
},
["Cebo de placodermo precursor"] = {
359558,
},
["Invocar arquetipo de enfoque"] = {
359559,
},
["Invocar eco resonante"] = {
359604,
},
["Invocar núcleo omnipotencial"] = {
359605,
},
["Invocar a Geordy"] = {
359606,
},
["Dracovulpis liberado"] = {
359622,
},
["Contrato: Los Iluminados"] = {
359731,
},
["[DNT] Kill Credit to Player"] = {
466468,
},
["Invocar arquetipo de descubrimiento"] = {
359760,
},
["Contrato: Negociantes Iluminados"] = {
359786,
},
["Murkastrasza"] = {
359805,
},
["Invocar vombata excavador"] = {
359813,
},
["Tejesueños enmarañado"] = {
359843,
},
["Drakks"] = {
359855,
},
["Invocar arquetipo de movimiento"] = {
359863,
},
["Poción de sanación cósmica"] = {
359867,
},
["Runa vantus: Sepulcro de los Primeros"] = {
359889,
359890,
},
["Invocar arquetipo de animación"] = {
359898,
},
["Revelar la verdad"] = {
359944,
},
["Machaque integrador"] = {
359977,
},
["Núcleo de automa regulado mágicamente"] = {
360007,
360072,
},
["Protoentramado cósmico"] = {
360013,
361020,
},
["Infusión: Purificación de cadáver"] = {
360014,
360046,
},
["Piedra armonizadora laélica"] = {
360016,
},
["Extensiones de vela de aire puro"] = {
360088,
360367,
360975,
},
["Estandarte atormentado del oportuno"] = {
360123,
},
["Matriz genesíaca errática"] = {
360126,
360370,
361287,
},
["Alas relucientes"] = {
360184,
},
["Piedra de esencia de devorador"] = {
360317,
360980,
368212,
},
["Lustre para armadura resistente"] = {
360318,
361118,
},
["Invocar arquetipo de serenidad"] = {
360389,
},
["Transportador mortis"] = {
360463,
},
["Semillas mágicas"] = {
360464,
},
["Protorred con pinchos"] = {
360508,
},
["Tendones de aceleración"] = {
360511,
},
["Exomucus evolucionado"] = {
360514,
},
["Mapa de exploración de las Tierras de las Sombras"] = {
360518,
},
["Mapa de exploración de las Islas Quebradas"] = {
360532,
},
["Marca del venado rúnico crepuscular"] = {
360539,
360541,
},
["Marca del terrorciélago acechapenumbra"] = {
360542,
360543,
},
["Marca de la polilla de Ardenweald resplandeciente"] = {
360547,
},
["Mapa de exploración de Draenor"] = {
360578,
},
["Mapa de exploración de Pandaria"] = {
360579,
},
["Mapa de exploración del Cataclismo"] = {
360581,
},
["Mapa de exploración de Rasganorte"] = {
360582,
},
["Mapa de exploración de Terrallende"] = {
360583,
},
["Mapa de exploración de Zandalar y Kul Tiras"] = {
360593,
},
["Mapa de exploración de Kalimdor"] = {
360598,
},
["Mapa de exploración de los Reinos del Este"] = {
360599,
},
["Botas de babamántico aprendiz"] = {
360686,
},
["Invocar arquetipo de multiplicidad"] = {
360691,
},
["[DNT] Fishing AI Cast"] = {
360718,
},
["Invocar arquetipo de metamorfosis"] = {
360800,
},
["Marca del terrorciélago regio"] = {
360880,
360881,
},
["Marca del cuervo alaocaso"] = {
360882,
360883,
},
["Marca del venado rúnico nocturno"] = {
360885,
360895,
},
["Marca de la polilla de Ardenweald sable"] = {
360899,
360900,
},
["Usar red feérica"] = {
360936,
},
["Draco de las Tierras Altas"] = {
360954,
},
["Invocar arquetipo de depredación"] = {
360986,
},
["Estandarte encriptado del oportuno"] = {
361085,
},
["Estandarte velado del oportuno"] = {
361090,
},
["PH - Banner of the Opportune"] = {
361091,
},
["Invocar arquetipo de supervivencia"] = {
361157,
},
["Invocar bufónido saltarín"] = {
361171,
},
["Mina del castigador"] = {
367999,
},
["Portal de pesca"] = {
361264,
},
["Percepciálico"] = {
361356,
},
["Rigiálico"] = {
361357,
},
["Celeriálico"] = {
361358,
},
["Invocar arquetipo de astucia"] = {
361400,
},
["Invocar arquetipo de malicia"] = {
361572,
},
["[DNT] Summon Beetles"] = {
361612,
},
["Puños de furia terránea"] = {
361622,
398378,
398383,
398389,
},
["Kill Credit: E'rnee"] = {
361725,
},
["Infusión de reconocimiento"] = {
361734,
370359,
},
["Halo de desintegración"] = {
367236,
368794,
368943,
369322,
},
["Iniciador de portal"] = {
361754,
},
["10 ofrendas de agradecimiento"] = {
361886,
},
["1000 de ánima"] = {
361952,
},
["Conjunto: Placa de batalla de Cresta Cuervo"] = {
362169,
},
["Poción de escudo"] = {
372010,
},
["pscar test trinket"] = {
362332,
},
["Espada magna de visiones melancólicas"] = {
362616,
},
["Jefe de mundo"] = {
1298539,
1298541,
},
["Desfacedor"] = {
362629,
},
["Invocar arquetipo de satisfacción"] = {
362640,
},
["[DNT] Use Lure AI Cast"] = {
362793,
},
["Brillo místico"] = {
362867,
},
["Compresión temporal"] = {
377781,
},
["Atormentador lóbrego"] = {
363086,
},
["Determinación meticulosa de Gladiador"] = {
363117,
},
["Determinación resonante de Gladiador"] = {
363121,
},
["Faucerrata de garras de ébano colosal"] = {
363136,
},
["Faucerrata cuero umbrío colosal"] = {
363178,
},
["Faucerrata trituraalmas colosal"] = {
363297,
},
["Arreo"] = {
365846,
},
["Traductores dimensionales"] = {
363327,
363328,
},
["Velocidad pura"] = {
363329,
},
["Autorrecreación"] = {
363330,
},
["Pocopoc elegante"] = {
366698,
},
["Ataque ártico"] = {
363411,
364383,
},
["Sombra viviente"] = {
363469,
},
["Resonador de Gladiador"] = {
363481,
},
["Hasta el amanecer"] = {
363494,
},
["Encarnación efímera"] = {
363495,
},
["Alineador de arquitecto"] = {
363496,
},
["Hoz del león"] = {
363498,
},
["Acometida ígnea"] = {
363500,
364476,
},
["Égida eterna de Gladiador"] = {
363522,
},
["Imprecación devoradora de Gladiador"] = {
363532,
},
["El Rugido del León"] = {
363557,
363572,
},
["Hora de cosechar"] = {
363560,
364392,
},
["Vals rúnico eterno"] = {
363590,
364399,
},
["Ajuste de cuentas"] = {
363591,
364667,
},
["Gatillo tornado"] = {
363592,
364555,
},
["Ajuste de códigos"] = {
363655,
},
["Frenesí asesino"] = {
363665,
364492,
},
["Artimaña enfocada"] = {
363666,
364491,
},
["Bombardero loco"] = {
363667,
364490,
},
["Espíritu de tormenta"] = {
363668,
364473,
},
["Cuorefuego"] = {
363671,
364472,
},
["Sanación del alma"] = {
363672,
364470,
},
["Se avecina el alba"] = {
363674,
364468,
},
["Propósito glorioso"] = {
363675,
364304,
},
["Lucidez arcana"] = {
363682,
364539,
},
["Bufónido paciente"] = {
363701,
},
["Prototipo de saltador"] = {
363703,
},
["Bufónido rojizo"] = {
363706,
},
["Té de la surgencia magna"] = {
363733,
},
["Potencial primordial"] = {
363734,
},
["Danza mortífera"] = {
363736,
364438,
},
["Hambre implacable"] = {
363737,
},
["Destrucción frenética"] = {
363738,
364554,
},
["Piedra de hogar dominada"] = {
363799,
},
["Cizaña"] = {
363913,
364553,
},
["Técnica inmortal"] = {
363949,
364557,
},
["Avatar de la destrucción"] = {
363950,
},
["Impacto malicioso"] = {
363951,
},
["Crescendo calamitoso"] = {
363953,
},
["Anular ventaja"] = {
364086,
},
["Explosión cósmica"] = {
364087,
},
["Invocar dardo ambystano"] = {
364174,
},
["Invocar escarábido feroz"] = {
364176,
},
["Invocar gallináceo violento"] = {
364178,
},
["Invocar multigallina"] = {
364181,
},
["Invocar geomental estabilizado"] = {
364182,
},
["Invocar medusa aterradora"] = {
364184,
},
["[DNT] Kill Credit: Orb Picked Up"] = {
364186,
},
["Invocar protocosquillas"] = {
364193,
},
["Invocar lepórido saltarín"] = {
364251,
},
["Invocar microlícido"] = {
364252,
},
["Invocar arquetipo de vigilancia"] = {
364254,
},
["Invocar a Don Urgencio"] = {
364255,
},
["Invocar amenaza vipérida"] = {
364256,
},
["Invocar arquetipo de renovación"] = {
364259,
},
["Ritual de ruina"] = {
364433,
},
["Diseño de arquitecto"] = {
364362,
},
["Floración renovadora"] = {
364365,
},
["Aliento del cosmos"] = {
364415,
},
["Corazón del león"] = {
364416,
},
["Fuente grandiosa"] = {
364417,
},
["Puños de primordio"] = {
364418,
},
["Pilar celestial"] = {
364423,
},
["Mente oscurecida"] = {
364424,
},
["Conocimiento"] = {
364427,
},
["Desde el crepúsculo"] = {
364428,
},
["Arrancado del portal"] = {
364436,
},
["Malicia deliberada"] = {
364437,
},
["Gnomelia Tuercorazón"] = {
364451,
},
["Resonancia de Pocopoc"] = {
364477,
},
["Buscador de tesoros"] = {
364478,
},
["Visión de Zereth"] = {
364480,
},
["Kill Credit: Find a Schematic"] = {
364521,
},
["Unidad"] = {
364642,
364738,
364743,
364758,
364814,
364824,
364852,
364857,
364911,
364922,
364929,
364939,
387431,
},
["Lanzamiento"] = {
364685,
},
["Revelar anomalía"] = {
364871,
},
["Cristalización"] = {
364999,
453250,
},
["Chef Pocopoc"] = {
366694,
},
["Almirante Pocopoc"] = {
366699,
},
["Invocar a E'rnee"] = {
366069,
},
["Piedra armonizadora de efimeria"] = {
365457,
},
["Osmosiálico"] = {
365522,
},
["Flexiálico"] = {
365524,
},
["Concentrálico"] = {
365527,
},
["Velociálico"] = {
365528,
},
["Oscuriálico"] = {
365539,
},
["Potenciálico"] = {
365540,
},
["Constiálico"] = {
365541,
},
["Sanariálico"] = {
365542,
},
["Toxiciálico"] = {
365543,
},
["Desviálico"] = {
365544,
},
["Absorciálico"] = {
365545,
},
["Reflexiálico"] = {
365546,
},
["Extracciálico"] = {
365547,
},
["Fortiálico"] = {
365548,
},
["Robustiálico"] = {
365549,
},
["Reliálico"] = {
365550,
},
["Eficálico"] = {
365551,
},
["Devorador de almas de Gladiador cósmico"] = {
365559,
},
["Establecer nivel de piedra angular: 31"] = {
365654,
},
["Establecer nivel de piedra angular: 32"] = {
365656,
},
["Establecer nivel de piedra angular: 33"] = {
365658,
},
["Establecer nivel de piedra angular: 34"] = {
365659,
},
["Establecer nivel de piedra angular: 35"] = {
365660,
},
["Agregar afijo de piedra angular: Infernal"] = {
365664,
},
["Guja de guerra fundida primigenia"] = {
365729,
},
["Hoja corta fundida primigenia"] = {
365730,
},
["Hoja de hechizo fundida primigenia"] = {
365731,
},
["Gran hacha fundida primigenia"] = {
365734,
},
["Pocopoc pirata"] = {
366696,
},
["Pocopoc aventurero"] = {
366697,
},
["Domesticar supremo: Orixal"] = {
365881,
},
["Domesticar supremo: Hadeon, el Rompepiedras"] = {
365941,
},
["Domesticar supremo: Garudeon"] = {
365956,
},
["Salvador del Sepulcro"] = {
366057,
366061,
},
["Pocopoc maligno"] = {
366700,
},
["Descifrado"] = {
373854,
380552,
380553,
380554,
380555,
380556,
380558,
380559,
380560,
380561,
380562,
380563,
380564,
380565,
380566,
380567,
380568,
380569,
380570,
380571,
380572,
380573,
380574,
380575,
380576,
380577,
380578,
380579,
380580,
380581,
380582,
380583,
380584,
380585,
380586,
380587,
380588,
380589,
380590,
380591,
380592,
380593,
380594,
380595,
380596,
380597,
380598,
380599,
380600,
380601,
380602,
380603,
380604,
380605,
380606,
380607,
380608,
380609,
380610,
380611,
380612,
380613,
380614,
380615,
380683,
380684,
380686,
380687,
380688,
380689,
380690,
380691,
380692,
380693,
380694,
380695,
380696,
380697,
380698,
380699,
380700,
380701,
380702,
380703,
380704,
380705,
380706,
380707,
380708,
380709,
380710,
380711,
380712,
380713,
380714,
380715,
380716,
380718,
380719,
380720,
380721,
380722,
380723,
380724,
380725,
380726,
380727,
380728,
380729,
380731,
380732,
380733,
380734,
380735,
380736,
380737,
380738,
380739,
380740,
380741,
380742,
380743,
380744,
380745,
380746,
380747,
380748,
380749,
380750,
380752,
380943,
380944,
380945,
380946,
380947,
380948,
380949,
380950,
380951,
380952,
380953,
380954,
380955,
380956,
380957,
380958,
380959,
380960,
380961,
380962,
380963,
380964,
380965,
380966,
380967,
380968,
380969,
380970,
380971,
380972,
380973,
380974,
380975,
380976,
380977,
380978,
380979,
380980,
380981,
380982,
380983,
380984,
380985,
380986,
380987,
380988,
380989,
380990,
380991,
380992,
380993,
380994,
380995,
380996,
380997,
380998,
380999,
381000,
381001,
381002,
381003,
381004,
381005,
381176,
381177,
381178,
381179,
381180,
381181,
381182,
381183,
381184,
381185,
381186,
381187,
381188,
381189,
381190,
381191,
381192,
381193,
381194,
381195,
381196,
381197,
381198,
381199,
381200,
381201,
381202,
381203,
381204,
381205,
381206,
381207,
381208,
381209,
381210,
381211,
381212,
381213,
381214,
381215,
381216,
381217,
381218,
381219,
381220,
381221,
381222,
381223,
381224,
381225,
381226,
381227,
381228,
381229,
381233,
381234,
381235,
394780,
394789,
398365,
398368,
398369,
398371,
398372,
398374,
398375,
399865,
399866,
399867,
399868,
399869,
399870,
399871,
399872,
399873,
399874,
399875,
399876,
399877,
399878,
399879,
399880,
399881,
399882,
399883,
399884,
399885,
399886,
399887,
399888,
399889,
399890,
399891,
399892,
399893,
399894,
399895,
399896,
399897,
399898,
399899,
399900,
399901,
399902,
399903,
399904,
399905,
399906,
399907,
399908,
399909,
399910,
399911,
399912,
399913,
399914,
399915,
399916,
399917,
399918,
399919,
399920,
399921,
399922,
399924,
399925,
399926,
399927,
399928,
399929,
399930,
399931,
399932,
409482,
410722,
410775,
417096,
417097,
417098,
417099,
417100,
417101,
417102,
417103,
417104,
417105,
417106,
417107,
417108,
417110,
417111,
417112,
417113,
417114,
417115,
417116,
417117,
417118,
417119,
417877,
417879,
417880,
417882,
417883,
418518,
419941,
420460,
420708,
421623,
421628,
425647,
425815,
425817,
425835,
425844,
425845,
425862,
425863,
425865,
425866,
425868,
425869,
425870,
426085,
426087,
429005,
429027,
430348,
434849,
437075,
451741,
},
["Pocopoc pacífico"] = {
366695,
},
["Purify (Cast)"] = {
366386,
},
["Cuerpo de bronce y oro de Pocopoc"] = {
366270,
},
["Cuerpo de berilio y plata de Pocopoc"] = {
366280,
},
["Cuerpo de cobre y cobalto de Pocopoc"] = {
366281,
},
["Cuerpo de rubí y platino de Pocopoc"] = {
366282,
},
["Componentes de oro y rubí de Pocopoc"] = {
366283,
},
["Cámara de la catalogadora"] = {
372822,
406237,
},
["Componentes de plata y berilio de Pocopoc"] = {
366291,
},
["Componentes de cobre y cobalto de Pocopoc"] = {
366292,
},
["Avambrazos de diamante de Pocopoc"] = {
366293,
},
["Decoración facial de Pocopoc"] = {
366298,
},
["Núcleo con escudo de Pocopoc"] = {
366299,
},
["Núcleo mejorado de Pocopoc"] = {
366300,
},
["Componentes de platino y esmeralda de Pocopoc"] = {
366301,
},
["Sayaad aleatorio"] = {
366330,
},
["[DNT] Consume Enhancement"] = {
366333,
},
["Torno genesíaco"] = {
366436,
},
["Agregar afijo de piedra angular: Velado"] = {
366563,
},
["Conjunto: Exoplacas de autómata vil"] = {
366626,
},
["Dragón nimbo magenta"] = {
366647,
},
["Asistente prefabricado"] = {
366656,
},
["Pocobold"] = {
366718,
},
["Conjunto: Vestimentas del valarjar honorífico"] = {
366715,
},
["Pepepec"] = {
366735,
},
["Arsenal: Armamentos Hierro Negro"] = {
366756,
},
["Arsenal: Cuchillas de Elune"] = {
366786,
},
["Conjunto: Atavíos de arcanum maligno"] = {
366787,
},
["Conjunto: Ropas de medianoche de vagabundo"] = {
366788,
},
["Cangrejo cascarudo"] = {
366789,
},
["Plumarraco"] = {
366790,
},
["Valdemar Padre"] = {
366791,
},
["Barril celestial"] = {
366792,
},
["Mini Maka'jin"] = {
366833,
},
["Pippin"] = {
366841,
},
["Drazka'zet, el Colérico"] = {
366842,
},
["Esfera de meditación iluminada"] = {
366861,
},
["Pocopoc majestuoso encantador"] = {
366883,
},
["Incienso del infinito"] = {
366882,
},
["Piedra de hogar iluminada"] = {
366945,
},
["Ash'adar, Presagista del amanecer"] = {
366962,
},
["Matriz de traslado de negociante"] = {
367013,
},
["Alijo con trampas de Xy'rath"] = {
367021,
},
["Traje extra de Xy'rath"] = {
367036,
},
["Manjar de terciopelo rojo"] = {
367052,
},
["Crear tierra despierta"] = {
367152,
},
["¡Percepción!"] = {
367155,
},
["¡Inventivo!"] = {
367158,
},
["Crear fuego despierto"] = {
367161,
},
["Usando dispositivo"] = {
367162,
},
["Crear orden despierto"] = {
367163,
},
["Crear aire despierto"] = {
367165,
},
["Crear escarcha despierta"] = {
367166,
},
["Crear descomposición despierta"] = {
367167,
},
["Robot de taller útil"] = {
367189,
},
["Sable insignia de Xy'rath"] = {
367191,
},
["Círculo musical jiro"] = {
367202,
},
["El primer sigilo"] = {
367241,
},
["Elegía de los Eternos"] = {
367246,
},
["Ofrenda a los Primeros"] = {
367293,
},
["Ingenio del arquitecto"] = {
367307,
368203,
},
["Luminosidad prismática"] = {
367325,
},
["Protoforja de bolsillo"] = {
367333,
},
["Enjambre de festín interminable"] = {
367336,
},
["Conjunto: Ajuar de medianoche de errante"] = {
367350,
},
["Pocopoc"] = {
367376,
},
["Glifo del lupino espectral"] = {
367389,
},
["Lupino espectral"] = {
367388,
},
["Glifo del vulpino espectral"] = {
367393,
},
["Vulpino espectral"] = {
367392,
},
["Aumento eterno"] = {
367405,
},
["Conductos gratis"] = {
367421,
},
["Tiro de la suerte"] = {
367464,
},
["Instrumento de difusión del protector"] = {
367470,
},
["Crear ira despierta"] = {
367567,
},
["Transformación protopológica"] = {
367568,
},
["Conjunto: Cascabeles de arlequín de la Luna Negra"] = {
367579,
},
["Conjunto: Ropas violetas de vagabundo"] = {
367582,
},
["Conjunto: Ajuar violeta de errante"] = {
367583,
},
["Tizona fundida primigenia"] = {
367585,
},
["Maza fundida primigenia"] = {
367586,
},
["Espada maléfica abrasada obsidiana"] = {
367587,
},
["Alabarda abrasada obsidiana"] = {
367588,
},
["Aplastacaras abrasado obsidiana"] = {
367589,
},
["Mandoble abrasado obsidiana"] = {
367590,
},
["Triturador abrasado obsidiana"] = {
367591,
},
["Invocador abrasado obsidiana"] = {
367592,
},
["Rebanador abrasado obsidiana"] = {
367593,
},
["Hacha de runas abrasada obsidiana"] = {
367594,
},
["Avambrazos fundidos primigenios"] = {
367601,
},
["Gran cinturón fundido primigenio"] = {
367602,
},
["Espaldares fundidos primigenios"] = {
367603,
},
["Quijotes fundidos primigenios"] = {
367604,
},
["Yelmo fundido primigenio"] = {
367605,
},
["Guanteletes fundidos primigenios"] = {
367606,
},
["Escarpes fundidos primigenios"] = {
367607,
},
["Coraza fundida primigenia"] = {
367608,
},
["Muñequeras aliadas de compañerismo"] = {
367614,
},
["Peto aliado de generosidad"] = {
367615,
},
["Botas de guerra furibundas de impunidad"] = {
367616,
},
["Yelmo furibundo de venganza"] = {
367617,
},
["Cinturón de pirofrío inestable"] = {
367618,
},
["Musleras de pirofrío de preparación"] = {
367619,
},
["Mantarraya de ondas acechacoral"] = {
367620,
},
["Defensor fundido primigenio"] = {
367622,
},
["Escudo del hogar"] = {
367623,
372031,
},
["Conjunto: Municiones de trampero"] = {
367627,
},
["Conjunto: Cadenas del valarjar honorífico"] = {
367633,
},
["Conjunto: Ajuar azur de errante"] = {
367637,
},
["Conjunto: Ropas azures de vagabundo"] = {
367638,
},
["Lupino devoto"] = {
367673,
},
["Gran vermis atiborrado abisal"] = {
367676,
},
["Cabezazo de vombata"] = {
367682,
},
["Ichabod"] = {
367696,
},
["Establecer mapa de piedra angular: Tazavesh: Gambito de So'leah"] = {
367697,
},
["Establecer mapa de piedra angular: Tazavesh: Calles de Maravillas"] = {
367698,
},
["Mini Ursoc"] = {
367702,
},
["Aleación abrasada obsidiana"] = {
367713,
},
["Aleación furibunda"] = {
367714,
},
["Desgarro de lupino"] = {
367722,
},
["Egbob"] = {
367732,
},
["Sabiduría del raptora"] = {
367733,
},
["Zumbadora"] = {
367748,
},
["Garrlok"] = {
367768,
},
["Pezuñaplastante"] = {
367778,
},
["Vigía de la cazadora"] = {
367800,
},
["Fragmento de falla pulsante"] = {
367802,
368775,
},
["Alijo de tesoros adquiridos"] = {
367804,
367805,
},
["Impacto de rompetierras"] = {
367808,
},
["Tortuga de batalla verde salvaje"] = {
367826,
},
["Núcleo de intensidad del recolector"] = {
367835,
368894,
},
["Kodo de asedio acorazado"] = {
367875,
},
["Jaula mental intrusiva"] = {
367885,
},
["Invixyble"] = {
367891,
},
["Fuente de poder efimerial"] = {
367894,
},
["Receptáculo de posibilidades profundas"] = {
367898,
},
["Ira resonante"] = {
367937,
},
["Telaraña resonante"] = {
367938,
},
["Caparazón resonante"] = {
367939,
},
["Mucosa resonante"] = {
367940,
},
["Recrecimiento resonante"] = {
367941,
},
["Eclipse sombrío"] = {
367924,
},
["Cicatrices de conflicto fraternal"] = {
367929,
367930,
},
["Cadenas de Dominación"] = {
367931,
},
["Esperanza del león"] = {
367950,
},
["Desesperación de los restos"] = {
367951,
},
["Singularidad suprema"] = {
367952,
},
["Sentencia retorcida"] = {
367953,
369238,
},
["Conjunto: Envolturas de batalla del valarjar honorífico"] = {
367967,
},
["Arena prodigiosa"] = {
367973,
},
["Anular seguridad"] = {
367983,
},
["Bufónido saltarín"] = {
368029,
},
["Cera de Provis"] = {
368038,
},
["Ilusión de automa"] = {
368050,
},
["Contenedor de especímenes de Firim"] = {
368121,
},
["Faucerrata escupeplaga colosal"] = {
368105,
},
["Pterrordáctilo dorado acorazado"] = {
368126,
},
["Faucerrata espectral colosal"] = {
368128,
},
["Sobrestante de Zereth"] = {
368158,
},
["Conjunto: Ataduras de corteza de pesadilla de archidruida"] = {
368236,
},
["Conjunto: Atavíos de caldera durmiente"] = {
368248,
},
["Conjunto: Huesos del cazador de sangre"] = {
368249,
},
["Conjunto: Ropaje de bucanero aventurero"] = {
368250,
},
["Conjunto: Ajuar carmesí de errante"] = {
368270,
},
["Conjunto: Ropas carmesí de vagabundo"] = {
368272,
},
["Canasta de fruta misteriosa"] = {
368278,
},
["Conjunto: Placa de batalla del valarjar honorífico"] = {
368301,
},
["Conjunto: Ajuar nevado de errante"] = {
368305,
},
["Conjunto: Ropas nevadas de vagabundo"] = {
368306,
},
["Conjunto: Ropaje de bucanero elegante"] = {
368307,
},
["Arsenal: Armamentos de fuego vil rubí"] = {
368312,
},
["Rosadín"] = {
368314,
},
["Núcleo de automa infestado"] = {
368316,
},
["Agregar afijo de piedra angular: Encriptado"] = {
368328,
},
["Enseñanzas de los antiguos."] = {
368389,
},
["Decantador de potencial sin explotar"] = {
368491,
},
["Módulo de hombros del Sepulcro"] = {
368663,
},
["Módulo de pecho del Sepulcro"] = {
368664,
},
["Módulo de yelmo del Sepulcro"] = {
368665,
},
["Módulo de piernas del Sepulcro"] = {
368666,
},
["Módulo de manos del Sepulcro"] = {
368667,
},
["Disfraz de gritovuelo av-ALADO"] = {
368743,
},
["Piedra de hogar a Rémol"] = {
368788,
},
["Dracorreptante sinuoso"] = {
368893,
},
["Protodraco renovado"] = {
368896,
},
["Velocidraco vendaval"] = {
368899,
},
["Draco salvaje de risco"] = {
368901,
},
["Difusión de infusión"] = {
369106,
},
["Crear mapa del tesoro"] = {
369177,
375917,
375923,
375927,
},
["Esencia del despertar"] = {
369277,
},
["Llamar alasombría obsidiana"] = {
369293,
},
["Vientos de Ohn'ahra"] = {
381996,
},
["Resguardo terráneo"] = {
375270,
},
["Mapa del tesoro: Llanuras de Ohn'ahra"] = {
369403,
378946,
},
["Jade, el Vidente dichoso"] = {
369451,
},
["Amalgama de ira"] = {
369476,
},
["Brincador de marisma cerúleo"] = {
369480,
},
["Gritosombrío"] = {
369666,
},
["Poción de experiencia"] = {
369707,
},
["Vástago ónice con joyas"] = {
369723,
374514,
},
["Red grande versátil"] = {
369814,
},
["Medicina ornitológica"] = {
369991,
},
["Reiniciar carrera"] = {
370007,
},
["Búsqueda de tesoros"] = {
370090,
370304,
},
["Combinar partes"] = {
370098,
},
["[Daon Test]Ultimate Battle-Training"] = {
370183,
},
["Arrojando paracaídas"] = {
374817,
},
["[Daon Test]Beast Battle-Training Stone"] = {
370240,
},
["[Daon Test]Immaculate Elemental Battle-Stone"] = {
370241,
},
["Paneo de fuego"] = {
370274,
},
["Devorador de almas de Gladiador eterno"] = {
370346,
},
["Tributo para los Iluminados"] = {
370356,
},
["Herramientas"] = {
370384,
},
["Compañerismo"] = {
370433,
},
["Ampolla del ojo de la tormenta"] = {
370438,
371354,
},
["Ampolla de aire calmo"] = {
370453,
371204,
},
["Ampolla de preservación gélida"] = {
370456,
370653,
370661,
370662,
},
["Ampolla congelada de ira corruptora"] = {
370457,
374000,
},
["Ampolla de aislamiento cargado"] = {
370460,
371386,
},
["Ampolla de furia glacial"] = {
370462,
373257,
},
["Ampolla de potenciamiento estático"] = {
370463,
370652,
},
["Ampolla de versatilidad templada"] = {
370465,
371172,
},
["Ampolla de destreza gasificada"] = {
370472,
371458,
393712,
393713,
},
["Ampolla de delicadeza humeante"] = {
370473,
371457,
393719,
393721,
},
["Ampolla de prontitud cargada"] = {
370476,
371186,
},
["Poción de fatalidad congelada"] = {
370478,
371646,
371651,
371653,
},
["Ampolla de percepción cristalina"] = {
370483,
371454,
393715,
393716,
},
["Ampolla de caos elemental"] = {
370504,
371339,
},
["Poción de sanación refrescante"] = {
370511,
370539,
},
["Podredumbre embotellada"] = {
370521,
372046,
},
["Poción de enfoque congelado"] = {
370524,
371033,
},
["Poción de claridad helada"] = {
370525,
371149,
371151,
371152,
},
["Poción de vitalidad marchitante"] = {
370528,
371039,
},
["Agente canalizador neural residual"] = {
370533,
371622,
},
["Suspensión delicada de esporas"] = {
370536,
371055,
},
["Poción elemental de máximo poder"] = {
370543,
371028,
},
["Forzar"] = {
370545,
},
["Poción de maná gasificada"] = {
370547,
370607,
},
["Poción elemental de poder"] = {
370551,
371024,
},
["Poción del céfiro aplacado"] = {
370556,
371125,
371133,
371134,
},
["Poción de ráfagas"] = {
370558,
371164,
371166,
371167,
},
["Poción de revelación estática"] = {
370561,
},
["Auriculares de concentración pacífica"] = {
370568,
},
["Halcón zancudo esmeralda elusivo"] = {
370620,
},
["Caldero para pociones de poder"] = {
370668,
371515,
371519,
371521,
},
["Caldero para pociones de máximo poder"] = {
370672,
},
["Caldero de los poká"] = {
370673,
},
["Piedra de alquimista resistente"] = {
370676,
375844,
},
["Piedra de alquimista de prontitud"] = {
370677,
375626,
},
["Conjunto: Dedicación de Caballero de sangre"] = {
370686,
},
["Detector de metales de expedición"] = {
370687,
},
["Transmutar: Fuego despierto"] = {
370707,
},
["Transmutar: Escarcha despierta"] = {
370708,
},
["Transmutar: Tierra despierta"] = {
370710,
},
["Transmutar: Aire despierto"] = {
370711,
},
["Transmutar: Descomposición a elementos"] = {
370714,
},
["Transmutar: Orden a elementos"] = {
370715,
},
["Convergente primigenio"] = {
370717,
},
["Omniodraconis"] = {
370722,
},
["Incienso sagaz"] = {
370723,
371233,
371282,
371283,
},
["Incienso somnífero"] = {
370724,
371239,
371299,
371301,
},
["Incienso exultante"] = {
370725,
371467,
371493,
371494,
371497,
371500,
},
["Incienso ferviente"] = {
370728,
},
["Draconio fluido estable"] = {
370729,
},
["Sal de cría"] = {
370730,
},
["Aceite crispafuego"] = {
370731,
},
["Aumento de poción agitadora"] = {
370732,
},
["Ornamento de ampolla reactiva"] = {
370733,
},
["Introspección ilustre"] = {
370735,
},
["Inhibidor de absorción de pociones"] = {
370738,
371700,
},
["Experimentación con pociones básica"] = {
370743,
},
["Experimentación con pociones avanzada"] = {
370745,
},
["Experimentación con ampollas básica"] = {
370746,
},
["Experimentación con ampollas avanzada"] = {
370747,
},
["Surcacostas colmillarr"] = {
370770,
},
["Pirofrío inestable"] = {
370788,
},
["Revelación estática"] = {
370816,
},
["Conjunto: Ropajes de Forestal oscuro"] = {
370822,
},
["¡Pescado!"] = {
370823,
424061,
},
["Arrojar pastel"] = {
370937,
},
["Antídoto de toxinas"] = {
371045,
407187,
},
["Elíxir mágico del peón con cinetosis"] = {
371050,
},
["Disfraz de gritovuelo av-ALADO v2"] = {
371103,
},
["Rastreo de bandera"] = {
1298345,
1320592,
},
["Magmamut subterráneo"] = {
371176,
},
["Derretir draconio"] = {
371224,
},
["Derretir serevita"] = {
371225,
},
["Botella de agua de mar salada"] = {
371279,
371323,
},
["Tanque recolector automático Trinosagaz"] = {
371300,
},
["Atar cuerda"] = {
371303,
},
["Puntas para armadura"] = {
371349,
372528,
396581,
},
["Hoz de khaz'gorita"] = {
371365,
},
["Piqueta de khaz'gorita"] = {
371366,
},
["Cuchillo para desollar de khaz'gorita"] = {
371367,
},
["Conjunto de agujas de khaz'gorita"] = {
371368,
},
["Cuchillo de peletero de khaz'gorita"] = {
371369,
},
["Conjunto de herramientas de peletero de khaz'gorita"] = {
371371,
},
["Martillo tocado de dragón negro"] = {
371372,
},
["Caja de herramientas de herrero de khaz'gorita"] = {
371374,
},
["Llave maestra de serevita"] = {
371394,
371811,
},
["Martillo reparador de serevita"] = {
371768,
},
["Yunqui, el Yunque"] = {
371403,
378738,
},
["Martillo de herrero de khaz'gorita"] = {
371412,
},
["Disfraz de arpía av-ALADO de la profesora Trinosagaz"] = {
371470,
},
["Descifrando códigos antiguos"] = {
371525,
371574,
},
["Mechas"] = {
371534,
},
["Bebida sospechosamente peluda"] = {
371541,
371546,
371547,
},
["[DNT] Summon Brena's Totem"] = {
371593,
},
["Albores"] = {
371594,
},
["Martillo y clavo"] = {
371603,
},
["Invocar a Violencia violeta"] = {
371621,
},
["Invocar patosapo misterioso"] = {
371636,
},
["D.A.R."] = {
371637,
470055,
},
["Herramienta primigenia potenciada"] = {
371641,
371680,
371681,
},
["Piedra de afilar primigenia"] = {
371650,
},
["Invocar minimonstruo cristalino"] = {
371655,
},
["Private Conversation [DNT]"] = {
411154,
},
["Contrapeso primigenio"] = {
371674,
},
["Invocar al Señor Almizbuey"] = {
371675,
},
["Arma pesada primigenia"] = {
371676,
371677,
371678,
},
["Filopiedra primigenia"] = {
371682,
},
["Cetro ley"] = {
371689,
},
["Buscando en la bolsa"] = {
371831,
},
["Cave In Clear [DNT]"] = {
371707,
},
["Preparar caldero de los poká"] = {
371723,
371724,
371725,
},
["Venganza furibunda"] = {
371886,
},
["Invocar a Aullín"] = {
371925,
},
["Dracovulpis perdido en el tiempo"] = {
371930,
},
["D.A.R.D.O."] = {
372084,
},
["Protodraco renovado: Escamas rojas"] = {
372091,
},
["Lanzaestrellas"] = {
372092,
},
["Sobre saborizante alquímico"] = {
372120,
},
["Lanzar red de pesca"] = {
393734,
},
["Embate estelar 2"] = {
372282,
},
["Estandarte del torneo"] = {
372403,
},
["Retirada rápida"] = {
372409,
},
["Rayo desestabilizador temporal"] = {
372959,
373029,
},
["Lanza de rubí"] = {
372533,
},
["Casco de cohete imbuido de energía elemental"] = {
372573,
382371,
},
["Pezespina azur"] = {
372585,
},
["Cargar cebo"] = {
372666,
390568,
},
["Invocar pez de la suerte de Jean"] = {
372750,
},
["Usar cristal azur agotado"] = {
372762,
},
["Rastreador de tótem de objeto equipado"] = {
372848,
},
["Potenciando defensores azures"] = {
373031,
},
["D.A.R.D.O.S."] = {
373061,
},
["Latigazo de cuerda"] = {
373112,
},
["[PH] Primalist Keystone"] = {
373127,
},
["Absorber elementos"] = {
373160,
},
["Dispositivo de sabiduría almacenada"] = {
373230,
},
["Puñetazo de dragón sagrado"] = {
373235,
397648,
397650,
397652,
},
["Amarre de hielo"] = {
373239,
397258,
397261,
397262,
},
["Potencial predestinado"] = {
373264,
},
["Fortuna predestinada"] = {
373266,
},
["Black Dragon Touched Hammer Bonus (DNT)"] = {
373288,
},
["Hombre sigiloso 54 descompuesto"] = {
373351,
},
["Esencia de agua concentrada"] = {
373463,
},
["Fusión de fragmentos de llama"] = {
373564,
},
["Drenar mota temporal"] = {
373569,
},
["Aliento prestado"] = {
373629,
},
["Magmamut fiel"] = {
373859,
},
["Bendición de Tyr"] = {
394716,
},
["Libélula escurridiza domada"] = {
374032,
},
["Libélula escurridiza azur"] = {
374034,
},
["Libélula escurridiza glauca"] = {
374048,
},
["Arenero concedido"] = {
374071,
},
["Salamantra antigua"] = {
374090,
},
["Salamantra escamacoralina"] = {
374097,
},
["Salamantra tormentera"] = {
374098,
},
["Babosa hirviente"] = {
374138,
},
["Caparazonte"] = {
374155,
},
["Caracolental pegajoso"] = {
374157,
},
["Caracol de mundo peleón"] = {
374162,
},
["Mamut de tiro concedido"] = {
374172,
},
["Mamut musgoso"] = {
374194,
},
["Portador llanero"] = {
374196,
},
["Jarabe rejuvenecedor"] = {
374203,
375881,
},
["Bestia de carga petrapiel de expedicionario"] = {
374204,
},
["Escalofrío de las profundidades"] = {
374233,
},
["Purificación de Tyr"] = {
374243,
},
["Trueni, trampera truenoespín"] = {
374247,
},
["Zancacuernos inquieto"] = {
374263,
},
["Magmamut enfurecido"] = {
374275,
},
["Magmamut renovado"] = {
374278,
},
["Rubí de la reina artesano"] = {
374437,
},
["Zafiro místico zen"] = {
374438,
},
["Esmeralda vibrante energizada"] = {
374439,
},
["Ónice hendido de sensei"] = {
374440,
},
["Ámbar de eternidad sólido"] = {
374441,
},
["Alexstracita artesana"] = {
374442,
},
["Alexstracita de sensei"] = {
374443,
},
["Alexstracita radiante"] = {
374444,
},
["Alexstracita letal"] = {
374445,
},
["Maliquita radiante"] = {
374446,
},
["Maliquita energizada"] = {
374447,
},
["Maliquita zen"] = {
374448,
},
["Maliquita tormentosa"] = {
374449,
},
["Ysesmeralda artesana"] = {
374450,
},
["Ysesmeralda cortante"] = {
374453,
},
["Ysesmeralda energizada"] = {
374454,
},
["Ysesmeralda veloz"] = {
374455,
},
["Neltharita de sensei"] = {
374456,
},
["Neltharita cortante"] = {
374457,
},
["Neltharita zen"] = {
374458,
},
["Neltharita fracturada"] = {
374459,
},
["Nozdorita dentada"] = {
374460,
},
["Nozdorita fuerte"] = {
374461,
},
["Nozdorita enjundiosa"] = {
374462,
},
["Nozdorita resistente"] = {
374463,
},
["Diamante ilimitado con inscripciones"] = {
374465,
},
["Diamante ilimitado feroz"] = {
374467,
},
["Diamante ilimitado habilidoso"] = {
374468,
},
["Prueba el orbe de piedra primigenia"] = {
374469,
},
["Diamante ilimitado resplandeciente"] = {
374470,
},
["Engarce de medallón con niveles"] = {
374472,
},
["Broche resplandeciente"] = {
374475,
},
["Vial dracónico"] = {
374477,
},
["Lente sin marco"] = {
374478,
},
["Piedra reluciente"] = {
374480,
},
["Arena secante"] = {
374483,
},
["Polvillo secante"] = {
374484,
},
["Ídolo de la Protectora"] = {
374486,
376642,
},
["Ídolo del Tejehechizos"] = {
374488,
376640,
},
["Ídolo de la Soñadora"] = {
374490,
376638,
},
["Ídolo del Guardián de la Tierra"] = {
374493,
376636,
},
["Colgante de peligros inminentes"] = {
374494,
},
["Amuleto enjoyado de Combatiente carmesí"] = {
374495,
},
["Sello enjoyado de Combatiente carmesí"] = {
374496,
},
["Sello de perspicacia titánica"] = {
374497,
},
["Anillo de reloj de arena"] = {
374498,
376300,
},
["Lazo elemental"] = {
374499,
375323,
},
["Gargantilla de protección"] = {
374501,
375218,
},
["Escultura de narcisista"] = {
374502,
376585,
},
["Tallado rojo revitalizante"] = {
374506,
376020,
},
["Estatua de heraldo de Tyr"] = {
374508,
376955,
},
["\"Piñata\" djaradin"] = {
374509,
376953,
377084,
377085,
},
["Vástago rubí con joyas"] = {
374510,
375711,
},
["Vástago esmeralda con joyas"] = {
374511,
375712,
},
["Vástago zafiro con joyas"] = {
374512,
375709,
},
["Vástago ámbar con joyas"] = {
374516,
375710,
},
["Prisma de proyección"] = {
374518,
374957,
},
["Ofrenda de joyas"] = {
374522,
},
["Prisma convergente"] = {
374525,
376088,
},
["Bifocales para leer letras grandes"] = {
374530,
},
["Lupa para zurdos"] = {
374531,
},
["Lupa de ónice hendido"] = {
374532,
},
["Enfoque cromático"] = {
374537,
},
["Trifocales para letra chica"] = {
374538,
},
["Magnificador de márgenes magnífico"] = {
374540,
},
["Lupas de alexstracita"] = {
374542,
},
["Visión de la Soñadora"] = {
374547,
},
["Gloria del guardián"] = {
374548,
},
["Premio del celador de la tierra"] = {
374549,
},
["Paciencia del vigía del tiempo"] = {
374550,
},
["Corazón de dragón enjoyado"] = {
374551,
},
["Castaña"] = {
374600,
},
["Difusor de humo"] = {
374604,
},
["Crear calco"] = {
374629,
},
["Saltaárboles perdido en el tiempo"] = {
374710,
},
["Pistacho"] = {
374734,
},
["Espíritu de marea"] = {
374751,
},
["Espíritu de polvo"] = {
374755,
},
["Espíritu de llamarada"] = {
374840,
},
["Espíritu de vendaval"] = {
374883,
},
["Pequeñosito"] = {
374887,
},
["Bigotuk"] = {
374889,
},
["Posesión más preciada"] = {
374893,
},
["Luvvy"] = {
374895,
},
["Establecer mapa de piedra angular: Muelles de Hierro"] = {
374925,
},
["Establecer mapa de piedra angular: Depósito Riel siniestro"] = {
374926,
},
["Tormenta de forja"] = {
381698,
},
["Señor Trombón"] = {
374998,
},
["Llama fantasma"] = {
375035,
},
["Tomo en apuros"] = {
375036,
},
["Carmín"] = {
375043,
},
["Bunbo"] = {
375045,
},
["Lanudo"] = {
375047,
},
["Gafas de sol con “bisutería”"] = {
375063,
},
["Alanhelo fénix"] = {
375084,
},
["Cenialas"] = {
375085,
},
["Gerald"] = {
375089,
},
["Iggy"] = {
375090,
},
["Máscara resistente de Combatiente carmesí"] = {
375126,
},
["Pechera resistente de Combatiente carmesí"] = {
375127,
},
["Calzas resistentes de Combatiente carmesí"] = {
375128,
},
["Hombreras resistentes de Combatiente carmesí"] = {
375129,
},
["Guantes resistentes de Combatiente carmesí"] = {
375130,
},
["Botas resistentes de Combatiente carmesí"] = {
375131,
},
["Cubremuñecas resistentes de Combatiente carmesí"] = {
375132,
},
["Cinturón resistente de Combatiente carmesí"] = {
375133,
},
["Capucha adamantina de Combatiente carmesí"] = {
375134,
},
["Malla de anillas adamantina de Combatiente carmesí"] = {
375135,
},
["Leotardos adamantinos de Combatiente carmesí"] = {
375136,
},
["Cubrehombros adamantinos de Combatiente carmesí"] = {
375137,
},
["Guanteletes adamantinos de Combatiente carmesí"] = {
375138,
},
["Botines adamantinos de Combatiente carmesí"] = {
375139,
},
["Puños adamantinos de Combatiente carmesí"] = {
375140,
},
["Faja adamantina de Combatiente carmesí"] = {
375141,
},
["Botas de expulsión babosa"] = {
375142,
},
["Borceguíes de espinas tóxicas"] = {
375143,
},
["Abrigo de piel acogedor aliado"] = {
375144,
},
["Cubremuñecas de espíritu viejo"] = {
375145,
},
["Guantes para guerras de bolas de nieve"] = {
375146,
},
["Hilo de cachivaches espirituales"] = {
375147,
},
["Caperuza furibunda de espíritu"] = {
375148,
},
["Borceguíes furibundos de indemnidad"] = {
375149,
},
["Apisonadoras empapadas en veneno"] = {
375150,
},
["Botines de granizo ácido"] = {
375151,
},
["Lazo del espíritu de viento"] = {
375152,
},
["Rociadoras a dos aguas ancestrales"] = {
375153,
},
["Mandiletes de riendas para escamosos"] = {
375154,
},
["Botas furibundas de indulto"] = {
375155,
},
["Yelmo de anillas furibundo protector"] = {
375156,
},
["Musleras aliadas de Sansok Khan"] = {
375157,
},
["Colmillos decorativos"] = {
377708,
},
["Refuerzo para armadura escarchado"] = {
375161,
},
["Refuerzo para armadura feroz"] = {
375162,
},
["Tienda gnoll"] = {
375171,
},
["Puf colmillarr"] = {
375172,
376751,
},
["Pellejo furibundo"] = {
375176,
},
["Escamas furibundas"] = {
375180,
},
["Mochila rebosante de flores"] = {
375189,
},
["Mochila reforzada"] = {
375190,
},
["Gorro de experto desollador"] = {
375191,
},
["Cobertor resplandeciente"] = {
375192,
},
["Guantes a prueba de descargas"] = {
375193,
},
["Guardapolvo maestro"] = {
375194,
},
["Delantal a prueba de quemaduras"] = {
375195,
},
["Sombrero de experto alquimista"] = {
375196,
},
["Capucha flamígera"] = {
381424,
},
["Pétalo"] = {
375223,
},
["Salamantra perdida en el tiempo"] = {
375235,
},
["Salamantra rosada"] = {
375242,
},
["Piloto"] = {
375266,
},
["Filo grabado"] = {
375293,
},
["Frasco de agua"] = {
375295,
},
["Mochila alada garranegra"] = {
375298,
},
["Cría de ánade real"] = {
375312,
},
["Cuac-E"] = {
375321,
382332,
},
["Pato viridescente"] = {
375344,
},
["Pato perdido en el tiempo"] = {
375355,
},
["Piedra de hogar de caminante del tiempo"] = {
375357,
},
["Muevetierra"] = {
375366,
},
["Anillo de ánimo deslumbrante"] = {
375369,
},
["Ayudapezuña"] = {
375378,
},
["Kit de medicina"] = {
375381,
},
["Anidador plumanegra"] = {
375413,
},
["Plumabrillante"] = {
375448,
},
["Dienteleño nadalomo"] = {
375473,
},
["Somnius"] = {
414994,
},
["Vientos encantados"] = {
375497,
},
["Buckie"] = {
375499,
},
["Emmah"] = {
375511,
},
["Fatos"] = {
375536,
},
["Melenilio"] = {
375553,
},
["Potrillo vorquin perdido en el tiempo"] = {
375567,
},
["Lanzar rastrillo"] = {
375570,
},
["Palibro"] = {
414979,
},
["Magia azul bullente"] = {
375607,
},
["Kobalino"] = {
375642,
},
["Spyragos"] = {
375707,
},
["Tormentilla primigenia"] = {
375713,
},
["Cebo de macarela panzaescamosa"] = {
375779,
},
["Cebo de piraña milmordiscos"] = {
375781,
},
["Cebo de cabeza dracónica temporal"] = {
375784,
},
["Cebo de pez espinoso cerúleo"] = {
375785,
},
["Lapis cristalino"] = {
375845,
},
["Frasco de insectos de Keshki"] = {
375855,
},
["Mapa del tesoro: Las Costas del Despertar"] = {
375918,
},
["Mapa del tesoro: Thaldraszus"] = {
375920,
},
["Mapa del tesoro: El Trecho Azur"] = {
375926,
},
["Feromonas embotelladas"] = {
375935,
},
["Sortija de nuevos comienzos"] = {
376233,
},
["Invocar al señor Basilton"] = {
376302,
},
["Cuerno de cazador poderoso"] = {
376438,
},
["Open Garrision Tree [DNT]"] = {
376443,
378853,
},
["Caperuza de oleada temporal"] = {
376492,
},
["Amito de los azules"] = {
376493,
387144,
},
["Atadura furibunda de gesticulación"] = {
376494,
},
["Cubrepiernas furibundo de posibilidad"] = {
376495,
387307,
},
["Suelas de dragón azul"] = {
376496,
383200,
},
["Guardamuñecas aliados de dilatación temporal"] = {
376497,
},
["Zapatillas de entramado azur"] = {
376501,
},
["Fajín de cronotela"] = {
376505,
},
["Capa de tela salvaje de Combatiente carmesí"] = {
376519,
},
["Túnica de tela salvaje de Combatiente carmesí"] = {
376520,
},
["Botines de tela salvaje de Combatiente carmesí"] = {
376521,
},
["Guantes de tela salvaje de Combatiente carmesí"] = {
376522,
},
["Caperuza de tela salvaje de Combatiente carmesí"] = {
376523,
},
["Leotardos de tela salvaje de Combatiente carmesí"] = {
376524,
},
["Hombreras de tela salvaje de Combatiente carmesí"] = {
376525,
},
["Fajín de tela salvaje de Combatiente carmesí"] = {
376526,
},
["Braciles de tela salvaje de Combatiente carmesí"] = {
376527,
},
["Mochila de expedición de entramado azur"] = {
376529,
},
["Estandarte de herbología de explorador"] = {
376531,
387218,
387255,
387257,
},
["Estandarte de geología de explorador"] = {
376532,
387911,
387935,
387937,
},
["Paño para pulir vibrante"] = {
376534,
},
["Hilo de bordado cromático"] = {
376536,
},
["Hilo de bordado resplandeciente"] = {
376537,
},
["Hilo de hechizo vibrante"] = {
387284,
387285,
387286,
},
["Hilo de hechizo congelado"] = {
376539,
387291,
387293,
387294,
},
["Hilo de hechizo temporal"] = {
376540,
387295,
387296,
387298,
},
["Forro de seda azul"] = {
376541,
387335,
},
["Envolturas de agarre de bronce"] = {
376542,
396442,
},
["Toga de alquimista de tela salvaje de maestro"] = {
376544,
},
["Gorro de cocinero de tela salvaje de maestro"] = {
376548,
},
["Sombrero de encantador de tela salvaje de maestro"] = {
376550,
},
["Gorro de pesca de tela salvaje de maestro"] = {
376552,
},
["Sombrero de jardinería de tela salvaje de maestro"] = {
376554,
},
["Madeja de tela salvaje furibunda"] = {
376559,
},
["Bolsa de componentes de cronotela"] = {
376561,
},
["Jugar con cortadoras de tela de draconio"] = {
376563,
},
["Jugar con cortadoras de tela de khaz'gorita"] = {
376564,
},
["Patito de peluche Amoroso"] = {
376565,
},
["Sudario funerario melancólico"] = {
376566,
383503,
},
["Cojín de viajes en el tiempo"] = {
376567,
387288,
},
["Cojín frío"] = {
376568,
387381,
},
["Tienda de la Expedición Dragontina"] = {
376570,
},
["Diamante ilimitado abarcador"] = {
376582,
},
["Guardabrazos de draconio de Combatiente carmesí"] = {
376617,
},
["Coraza de draconio de Combatiente carmesí"] = {
376618,
},
["Guanteletes de draconio de Combatiente carmesí"] = {
376619,
},
["Grebas de draconio de Combatiente carmesí"] = {
376620,
},
["Yelmo de draconio de Combatiente carmesí"] = {
376621,
},
["Espaldares de draconio de Combatiente carmesí"] = {
376622,
},
["Escarpes de draconio de Combatiente carmesí"] = {
376623,
},
["Guardarrenes de draconio de Combatiente carmesí"] = {
376624,
},
["Manzana ácida"] = {
376662,
},
["Pedestal ohuna"] = {
376664,
},
["Escudo de magma"] = {
379420,
},
["Colmillo colorido de Ekrazathal"] = {
376801,
},
["Valentía líquida"] = {
376814,
},
["Aplicar refuerzo para armadura escarchado"] = {
376819,
376845,
376847,
},
["Aplicar refuerzo para armadura feroz"] = {
376822,
376844,
376848,
},
["Aplicar refuerzo para armadura blindado"] = {
376839,
376843,
376849,
},
["Remover tierra"] = {
376868,
},
["Otto"] = {
376873,
},
["Nutruk explorador marrón"] = {
376875,
},
["Jaula de alma elemental"] = {
376878,
},
["Nutruk de comerciante ebúrneo"] = {
376879,
},
["Nutruk explorador amarillo"] = {
376880,
},
["Nutruk de vanguardia concedido"] = {
376898,
},
["Nutruk de guerra marrón"] = {
376910,
},
["Transportador nutruk sobrenutrial"] = {
376912,
},
["Nutruk de guerra amarillo"] = {
376913,
},
["Bola de nieve mágica"] = {
393620,
},
["Lanzar elemental de agua embotellado"] = {
376948,
},
["Activar mapa: Copas de la Cumbre"] = {
376949,
},
["Draco de Gladiador carmesí"] = {
377071,
},
["Presteza del zancahorizontes"] = {
393762,
},
["Viaje en dragón"] = {
377178,
421948,
},
["Descanso restaurado"] = {
377229,
},
["Prototipo de diseño de gualdrapa regia"] = {
377280,
},
["Prototipo de diseño de gualdrapa de expedicionario"] = {
377281,
},
["Notas de armero nokhud"] = {
377327,
},
["Cachorro garranívea"] = {
377361,
},
["Tortuga entomófaga"] = {
377392,
},
["Cangrejo de zafiro"] = {
377407,
},
["Comeserpientes rayado"] = {
377417,
},
["Saltarín róseo"] = {
377423,
},
["Decoración de llamas"] = {
377449,
394393,
},
["Globo gélido conjurado"] = {
377450,
396391,
},
["Ícono de susurro encarnado"] = {
377452,
},
["Favor de la Devoratormentas"] = {
377453,
382092,
},
["Rubí estruendoso"] = {
377454,
},
["Trampa mortal de sangrehielo"] = {
377455,
},
["El arte de las corrientes controladas"] = {
377456,
},
["Tótem total del maestro"] = {
377457,
},
["Promesa de la vigilante del linaje"] = {
377462,
382280,
},
["Antorcha ruinosa maníaca"] = {
377463,
394954,
},
["Invocación desesperada"] = {
377464,
377465,
},
["Tormenta rencorosa"] = {
377466,
},
["Aro de la fortuna ridículamente lujoso"] = {
377638,
},
["Colocar trampa para patos"] = {
377679,
},
["Mina reptante reciclada"] = {
377690,
},
["Construir trampa"] = {
377752,
},
["Alimentar con una arbustina silvestre"] = {
377869,
},
["Recién alimentado"] = {
1282987,
},
["Figurilla de Kalu'ak"] = {
377804,
377823,
378091,
378092,
},
["Carnada"] = {
377850,
},
["Congelar lava"] = {
377892,
},
["Puntero de Gulchak"] = {
377953,
},
["Gafas de medialuna"] = {
377960,
},
["Gancho arcano"] = {
378061,
},
["Micropropulsor GG-117"] = {
378090,
},
["Chocolate de bolsillo"] = {
378093,
},
["Fortaleza victoriosa"] = {
378134,
},
["Salto a propulsión robado"] = {
378171,
},
["Tóxico"] = {
378758,
},
["Ayuda del espíritu antiguo"] = {
378225,
},
["Tenacidad de Basran"] = {
378233,
398064,
},
["Reintentar"] = {
378452,
},
["Chocolate pegajoso"] = {
378302,
},
["Inspiración salvaje"] = {
378315,
},
["Podredumbre bibloforjada"] = {
378391,
},
["Bendición del Rompemundos"] = {
378461,
},
["Descarga titánica"] = {
378733,
},
["Enlazar protodraco"] = {
378778,
},
["Brebaje dracónico finamente añejado"] = {
379076,
},
["Espinas pujantes"] = {
379396,
379422,
},
["Veneno potente"] = {
379985,
380148,
},
["Summon Massive Lunker (cap)"] = {
380168,
},
["Piedra de forja para hombros de la Bóveda"] = {
380183,
},
["Piedra de forja para pecho de la Bóveda"] = {
380184,
},
["Piedra de forja para manos de la Bóveda"] = {
380185,
},
["Piedra de forja para piernas de la Bóveda"] = {
380186,
},
["Piedra de forja para yelmos de la Bóveda"] = {
380187,
},
["Escalofrío intenso"] = {
380717,
381064,
},
["Pergamino de ventas"] = {
381258,
384486,
384487,
385197,
},
["Cartel de artesano"] = {
381262,
381547,
},
["Ampolla de manos rápidas gasificada"] = {
381264,
381270,
393689,
393692,
},
["Garra enroscada de Garramorte"] = {
381274,
},
["Tambores de cuero feral"] = {
381301,
},
["Aguas de las cascadas"] = {
381304,
},
["Guijarros de sal de roca"] = {
381363,
},
["Surtido de especias exóticas"] = {
381364,
},
["Papa doblemente cocida"] = {
381365,
},
["Pam y Queso"] = {
381367,
},
["Macarela bocadela"] = {
381368,
},
["Probablemente proteína"] = {
381369,
},
["Sopa de almejas agridulce"] = {
381370,
},
["Desayuno de campeones dracónicos"] = {
381371,
},
["Guarnición de ensalada"] = {
381373,
},
["Cuchillo para rebanar increíblemente afilado"] = {
381375,
},
["Cono helado"] = {
381376,
382729,
},
["Pastelito grasoso"] = {
381377,
382761,
},
["Pastel de celebración"] = {
381378,
382880,
},
["Bocadillo sabroso para crías"] = {
381380,
382909,
},
["Agua ácida"] = {
381381,
},
["Baba de dragón deliciosa"] = {
381382,
},
["Té nauseabundo"] = {
381383,
},
["Filetes de croacuerno calcinados"] = {
381385,
},
["Huevos de basilisco revueltos"] = {
381386,
},
["Kebab de mamut con tres especias"] = {
381388,
},
["Sano en apariencia"] = {
381389,
},
["Muerte oportuna"] = {
381391,
},
["Filete de colmillos"] = {
381392,
},
["Sorpresa de pez dragón"] = {
381393,
},
["Croqueta de pescado a la sal"] = {
381395,
},
["Palitos de pescado sabrosos"] = {
381396,
},
["Plato de mariscos aromáticos"] = {
381397,
},
["Mezcla de mariscos candente"] = {
381398,
},
["Plato frío de venganza"] = {
381399,
},
["Milhuesos cortalenguas"] = {
381400,
},
["Mare magnum cerúleo"] = {
381402,
},
["Falda de brúfalo estofada"] = {
381403,
},
["Picnic de la ribera"] = {
381404,
},
["Delicia de pato asado"] = {
381407,
},
["Carne picada salada"] = {
381411,
},
["Galleta de la fortuna predestinada"] = {
381412,
},
["Estofado abundante de Yusa"] = {
381413,
382423,
},
["Reverencia de Gral"] = {
381415,
},
["Veneración de Gral"] = {
381417,
},
["Devoción de Gral"] = {
381418,
},
["Banquete de delicias dracónicas"] = {
381420,
},
["Fragmento de lanza en erupción"] = {
381471,
381484,
},
["Telix, el Cuernotormenta"] = {
381529,
},
["Aceleración de reloj de bolsillo"] = {
381609,
},
["Dragon Orb Tracker (DNT)"] = {
381643,
},
["Escama de magmamut mutada"] = {
381705,
},
["Dragon Orb Tracker 2H (DNT)"] = {
381712,
},
["Sombrero con onda"] = {
381716,
},
["Piedra de protector ancestral"] = {
381734,
},
["Vástagos en hilos"] = {
381736,
},
["Despojos de Neltharus"] = {
381766,
381768,
},
["Prototipo de gualdrapa regia terminado"] = {
381848,
},
["Prototipo terminado de gualdrapa de expedicionario"] = {
381849,
},
["Murgafas"] = {
381856,
},
["Pérdida de inhibición"] = {
381879,
},
["Repartidor de bocadillos"] = {
381902,
},
["TDY Test Spell (DNT)"] = {
381912,
},
["Inhalador de almas zapacelerador"] = {
381924,
387246,
},
["Fumigador de plagas"] = {
392625,
},
["Cápsula vital rebosante"] = {
382108,
},
["Ídolo de descomposición pura"] = {
388603,
},
["Bengala de segnollización frenética"] = {
382119,
},
["Trampa mortal de diamante"] = {
382132,
},
["Carnada para criatura esquiva"] = {
382134,
},
["Cuerno de ataque patriota"] = {
382139,
387777,
},
["Baraja de infierno"] = {
382147,
},
["Invocar alimaña agradecida"] = {
382159,
},
["Reloj de cuidador"] = {
382161,
},
["Arcanocristalizado"] = {
382307,
},
["Extensores de manga de supercomplejidad"] = {
382317,
},
["Guardamuñecas de complejidad innecesaria"] = {
382318,
},
["Puños complejos"] = {
382319,
},
["Protectores de muñecas complicados"] = {
382320,
},
["La veloz humeante"] = {
382321,
},
["Carga de deconstrucción primigenia"] = {
382322,
384382,
},
["Granada de grasa"] = {
382323,
384141,
392612,
392613,
},
["Artilugio: Aliento de Neltharion"] = {
382324,
},
["Piñón de propulsión de proyectiles"] = {
382325,
385775,
},
["Escáner térmico de alta intensidad"] = {
382326,
386152,
386153,
386154,
},
["Fardo de fuegos artificiales"] = {
382327,
},
["S.A.L.V.A.D.O.R."] = {
382328,
},
["Compadre de pesca de khaz'gorita"] = {
382329,
},
["Lata de combustión de criaturas"] = {
382330,
386690,
386835,
386837,
},
["P.A.T.O.Ñ.U.E.L.O."] = {
382331,
386279,
},
["Granada de distorsión pegajosa"] = {
382333,
384534,
384607,
384608,
},
["Artilugio: Torreta de alarma"] = {
382334,
},
["Vuelos artificiales verdes"] = {
382335,
383731,
},
["A.Y.U.D.A."] = {
382336,
},
["Banco de trabajo de artilugios portátil"] = {
382337,
384908,
},
["Banco de laboratorio de alquimista portátil"] = {
382338,
384907,
},
["Cartera de mena cienaverde sin fondo"] = {
382339,
},
["Cortadoras de tela de khaz'gorita con resorte"] = {
382340,
},
["Casco de tunelero de khaz'gorita"] = {
382341,
},
["Tenazas de khaz'gorita de lapidario"] = {
382342,
},
["Desplazador gravitacional"] = {
382343,
384495,
384515,
384518,
},
["Artilugio: Circuito con descarga a tierra"] = {
382344,
},
["Cables enlazados peligrosamente"] = {
382346,
},
["Revolucionador sobrecargado"] = {
382348,
},
["Unidad de prevención contra fallo crítico"] = {
382349,
384341,
},
["Interruptor de seguridad calibrado"] = {
382350,
},
["Cargador de dardos sanadores"] = {
382351,
415446,
},
["Botón Y.O.G.A.N.O. Mk10"] = {
382353,
384068,
},
["Cajón sospechosamente ruidoso"] = {
382354,
},
["Lata de combustión de criaturas para tontos"] = {
382355,
386839,
386841,
386843,
},
["Desplazador gravitacional para tontos"] = {
382356,
386582,
386585,
386588,
},
["Carga de deconstrucción primigenia para tontos"] = {
382357,
386521,
},
["Cajón sospechosamente silencioso"] = {
382358,
},
["Artilugio: Supercolision-A-Trón"] = {
382359,
},
["Engranaje afilado"] = {
382361,
},
["Engranaje de pulsos veloces"] = {
382362,
},
["Engranaje encastrado meticulosamente"] = {
382363,
},
["Engranaje multimedida"] = {
382364,
},
["Cohetes absolutamente seguros"] = {
382365,
386243,
386245,
386246,
},
["Pila de agujas interminable"] = {
382366,
386252,
386254,
386255,
},
["Generador de agujero de vermis: Islas Dragón"] = {
382367,
},
["Emisor de precipitaciones centralizadas"] = {
382368,
},
["Emulador ambiental"] = {
382369,
},
["Gafas graciosas"] = {
382370,
384585,
},
["Ópticas con calidad garantizada"] = {
382383,
},
["Lupas del linde"] = {
382384,
},
["Ojos muertos malhadados"] = {
382385,
},
["Gafas estabilizadas de centinela"] = {
382386,
},
["P.I.U.M. x2"] = {
382387,
},
["Lentes oculares ligeros"] = {
382388,
},
["Proyectores de visión periférica"] = {
382389,
},
["Ópticas de la naturaleza oscilantes"] = {
382390,
},
["Binoculares listos para la batalla"] = {
382391,
},
["Casco de tunelero de draconio"] = {
382392,
},
["Cartera de mena costrapétrea sin fondo"] = {
382393,
},
["Compadre de pesca de draconio"] = {
382394,
},
["Abrazaderas de draconio de lapidario"] = {
382395,
},
["Cortadoras de tela de draconio con resorte"] = {
382396,
},
["Churumbele revestido de draconio"] = {
382397,
},
["Amplificador de ondas cerebrales de draconio"] = {
382398,
},
["Churumbele revestido de khaz'gorita"] = {
382399,
},
["Amplificador de ondas cerebrales de khaz'gorita"] = {
382400,
},
["Artilugio: Desplazador de planos"] = {
382401,
},
["Caleidoscopio giroscópico"] = {
382402,
},
["Vuelos artificiales azules"] = {
382403,
383728,
},
["Vuelos artificiales rojos"] = {
382404,
383730,
},
["Pistobotas dracónicas"] = {
382405,
},
["Silenciador neural Mk3"] = {
382407,
384129,
},
["Recalibrador atómico"] = {
382408,
384911,
},
["Despertar helado"] = {
382414,
},
["Baile refrescante"] = {
382415,
384615,
},
["Tentempié"] = {
473166,
},
["Gran banquete de los kalu'ak"] = {
382427,
},
["Frasco de baba extra"] = {
382452,
},
["Infierno llameante"] = {
382455,
},
["[DNT] Kill Credit Artisan's Flyer 1"] = {
382724,
},
["[DNT] Kill Credit Artisan's Flyer 2"] = {
382725,
},
["[DNT] Kill Credit Artisan's Flyer 3"] = {
382726,
},
["Energía de fruta dragón"] = {
392721,
},
["Cría telafrío"] = {
382811,
},
["Portabaraja escamas bronce"] = {
382913,
},
["Baraja de la Luna Negra: Inferno"] = {
382957,
},
["Dragonflight Darkmoon Deck Shuffler (DNT)"] = {
382958,
},
["Almeja con espinas blandas"] = {
383026,
},
["Paquete de naipes de la Luna Negra"] = {
383058,
},
["Cocinar banquete de delicias dracónicas en preparación"] = {
383063,
},
["Siesta con patito"] = {
383065,
},
["Otorgar habilidades de fila"] = {
383077,
},
["Olla de cocina maruuk"] = {
383081,
},
["Cebo de pez dragón alerón"] = {
383093,
},
["Cebo de dorado de aleta insular"] = {
383095,
},
["Amplificación arcana azur"] = {
383166,
},
["Herradura de la suerte"] = {
383169,
},
["Caparazón personal"] = {
383188,
},
["\"Refrigerio\""] = {
383213,
},
["Barca colmillarr"] = {
383268,
},
["Portabaraja de la Luna Negra: Inferno"] = {
383325,
},
["Portabaraja escamas de ascuas"] = {
383333,
},
["Portabaraja escamazur"] = {
383336,
},
["Portabaraja escamas céleres"] = {
383337,
},
["Portabaraja escamas sabias"] = {
383339,
},
["Encogedor de Pananotl"] = {
383416,
},
["Arachnophobia Accessibility Test (DNT)"] = {
383463,
},
["Trufa silvestre"] = {
392749,
},
["Manojo de naipes: Islas Dragón"] = {
383512,
},
["Tratado dracónico sobre herboristería"] = {
383515,
},
["Tratado dracónico sobre minería"] = {
383516,
},
["Tratado dracónico sobre herrería"] = {
383517,
},
["Tratado dracónico sobre peletería"] = {
383519,
},
["Tratado dracónico sobre sastrería"] = {
383520,
},
["Tratado dracónico sobre alquimia"] = {
383522,
},
["Tratado dracónico sobre encantamiento"] = {
383523,
},
["Tratado dracónico sobre joyería"] = {
383524,
},
["Runa chirriante"] = {
383525,
385330,
396147,
396148,
},
["Runa zumbante"] = {
383527,
385325,
385326,
385327,
},
["Runa aullante"] = {
383529,
385575,
385576,
385577,
},
["Crispacorteza rúnica"] = {
383530,
},
["Runa helada"] = {
383531,
},
["Sigilo escamazur"] = {
383533,
},
["Sigilo escamas sabias"] = {
383534,
},
["Sigilo escamas de ascuas"] = {
383535,
},
["Sigilo escamas bronce"] = {
383536,
},
["Sigilo escamas céleres"] = {
383538,
},
["Compendio del expedicionario esencial"] = {
383539,
},
["Códice de las Islas crepitante"] = {
383540,
},
["Columna de las Islas iluminadora"] = {
383541,
},
["Columna de las Islas cinética"] = {
383542,
},
["Báculo de crispacorteza del sobrestante"] = {
383543,
},
["Báculo de crispacorteza del pionero"] = {
383544,
},
["Báculo del expedicionario desgastado"] = {
383545,
},
["Runa vantus: Bóveda de las Encarnaciones"] = {
383546,
384154,
384248,
384306,
},
["Pluma atada del escriba"] = {
383547,
},
["Pluma resplandeciente del escriba"] = {
383548,
},
["Vara mezcladora robusta del alquimista"] = {
383549,
},
["Vara mezcladora brillante del alquimista"] = {
383550,
},
["Rodillo suave del chef"] = {
383551,
},
["Rodillo espléndido del chef"] = {
383552,
},
["Misiva dracónica de la aurora"] = {
383554,
},
["Misiva dracónica de la llama febril"] = {
383555,
},
["Misiva dracónica del fuego rápido"] = {
383556,
},
["Misiva dracónica del armónico"] = {
383560,
},
["Misiva dracónica del incomparable"] = {
383561,
},
["Misiva dracónica de la hoja rauda"] = {
383562,
},
["Fortuna abrasadora"] = {
383563,
},
["Papiro ilusorio: Proyectil de magma"] = {
383565,
},
["Papiro ilusorio: Torrente acuático"] = {
383567,
},
["Papiro ilusorio: Brisa torbellino"] = {
383569,
},
["Papiro ilusorio: Ráfaga arcana"] = {
383570,
},
["Papiro ilusorio: Viento espeluznante"] = {
383571,
},
["Papiro ilusorio: Escudo contra hechizos"] = {
383572,
},
["Papiro ilusorio: Orbe de las sombras"] = {
383573,
},
["Draco salvaje de risco: Cabeza cónica"] = {
383574,
},
["Draco salvaje de risco: Pelo rojo"] = {
383575,
},
["Draco salvaje de risco: Cabeza con cuernos triples"] = {
383576,
},
["Draco de las Tierras Altas: Pelo negro"] = {
383577,
},
["Draco de las Tierras Altas: Cabeza con pinchos"] = {
383578,
},
["Draco de las Tierras Altas: Cuello con pinchos"] = {
383579,
},
["Protodraco renovado: Patrón de depredador"] = {
383580,
},
["Protodraco renovado: Cuernos bovinos"] = {
383581,
},
["Protodraco renovado: Cresta con pinchos"] = {
383582,
},
["Velocidraco vendaval: Pelaje negro"] = {
383583,
},
["Velocidraco vendaval: Cabeza con pinchos"] = {
383584,
},
["Velocidraco vendaval: Patrón despeinado"] = {
383585,
},
["Protodraco renovado: Armadura plata y azul"] = {
383586,
},
["Protodraco renovado: Armadura acero y amarilla"] = {
383587,
},
["Contrato: Colmillarr de Iskaara"] = {
383588,
},
["Contrato: Acuerdo de Valdrakken"] = {
383590,
},
["Contrato: Centauros Maruuk"] = {
383591,
},
["Contrato: Sociedad de Artesanos"] = {
383592,
384317,
384320,
384321,
},
["Contrato: Expedición Dragontina"] = {
383593,
384468,
384469,
384470,
},
["DESTRIPAR VÉRTEBRA"] = {
383611,
},
["Caballete de artista"] = {
384131,
},
["Botella de vientos espiralados"] = {
383751,
},
["Tratado dracónico sobre inscripción"] = {
383759,
},
["Llamavida destapada"] = {
383761,
},
["Portabaraja de la Luna Negra: Helada"] = {
383767,
},
["Portabaraja de la Luna Negra: Baile"] = {
383770,
},
["Portabaraja de la Luna Negra: Vigía"] = {
383772,
},
["Acertijo de Algeth'ar"] = {
383781,
},
["Tinta ardiente"] = {
383786,
},
["Tinta floreciente"] = {
383787,
},
["Planeador ventoscama"] = {
383789,
},
["Tinta cósmica"] = {
383790,
},
["Tinta bruñida"] = {
383791,
},
["Silbato de entrenador esmeralda"] = {
383798,
398396,
},
["Caparazón de cría rubí"] = {
383812,
389843,
},
["Prisma onírico"] = {
383815,
},
["Brújula de Matagolpe"] = {
383817,
},
["Tratado dracónico sobre ingeniería"] = {
383844,
},
["Plumira furiosa"] = {
383920,
},
["Vinculación con el fuego y la llamarada"] = {
383926,
},
["Antorcha de hierro del caminante"] = {
383929,
},
["Globo de hielo serrado"] = {
383931,
388931,
433824,
},
["Corazón palpitante de agua"] = {
383934,
432692,
},
["Poder derruido"] = {
383941,
},
["Equipamiento de juegos dracónicos"] = {
383950,
386692,
},
["Pimientos zandali crudos"] = {
384009,
},
["Supercolision-A-Trón"] = {
384044,
454749,
},
["Desplazador de planos"] = {
384081,
454748,
},
["Torreta de alarma"] = {
384098,
454747,
},
["Compás del cartógrafo"] = {
384112,
},
["Tajotempestuoso"] = {
384113,
},
["Doble ataque"] = {
384157,
},
["Aliento de las llanuras"] = {
384163,
},
["Punta de flecha de cazadora shikaar"] = {
384191,
},
["Pena esmeralda"] = {
384270,
},
["Vuelos artificiales negros"] = {
384310,
384313,
},
["Vuelos artificiales bronce"] = {
384311,
384314,
},
["Fusibles de seguridad para artilugios"] = {
384338,
},
["Contrato: Colmillarr"] = {
384459,
384460,
384461,
},
["Contrato: Valdrakken"] = {
384462,
384463,
384464,
},
["Contrato: Centauros"] = {
384465,
384466,
384467,
},
["Revestimiento de capacitador con resorte"] = {
384489,
384491,
},
["Bendición del vigía"] = {
384532,
},
["Trompeta de Taivan"] = {
384539,
},
["Ráfagas letales"] = {
384580,
},
["Sangre de guardia de khanes"] = {
384594,
},
["Estatua de dragón ornamentada"] = {
384614,
},
["Consumir cápsulas"] = {
384636,
},
["Ascuas abrasadoras de Kyrakka"] = {
384649,
},
["Escama resistente de Granyth"] = {
384661,
433000,
434064,
},
["Escudo contra hechizos ilusorios"] = {
384710,
},
["Pergamino de hechizos ilusorios: Proyectil de magma"] = {
384711,
},
["Arrojar hierba para gatos"] = {
384825,
},
["Cartera del Relicario sin fondo"] = {
384849,
},
["Desempolvar"] = {
384855,
},
["Papiro ilusorio: Talismán de amor"] = {
384869,
},
["Almohada púrpura suave"] = {
384870,
},
["Almohada del Relicario fina"] = {
384871,
},
["Almohada triangular pequeña"] = {
384872,
},
["Tití bebé gris"] = {
384874,
},
["Estandarte de la Liga de Expedicionarios"] = {
384875,
},
["Estandarte del Relicario"] = {
384876,
},
["Conjunto: Armadura de tela de expedicionario reconocido"] = {
384877,
},
["Conjunto: Armadura de cuero de expedicionario reconocido"] = {
384878,
},
["Conjunto: Armadura de malla de expedicionario reconocido"] = {
384879,
},
["Conjunto: Armadura de placas de expedicionario reconocido"] = {
384880,
},
["Pagaré"] = {
384890,
},
["Cables de arranque convincentemente realistas"] = {
384895,
384902,
384903,
},
["Fortuna floreciente"] = {
384948,
},
["Fortuna serena"] = {
384949,
},
["Vorquin guardián"] = {
384963,
},
["Lección de campo"] = {
385071,
},
["Invocar emulador ambiental"] = {
385085,
},
["Vorquin majestuoso blindado"] = {
385115,
},
["Vorquin zancaley blindado"] = {
385131,
},
["Vorquin veloz blindado"] = {
385134,
},
["Susurro de las profundidades"] = {
458863,
},
["Ohuna avizora concedida"] = {
385260,
},
["Ohuna alaocaso"] = {
385262,
},
["Prole zenet"] = {
385266,
},
["Trineo de nieve mágico"] = {
385297,
},
["Lugar para el postre"] = {
385336,
},
["Correctores vitales de Arcoluz"] = {
385404,
},
["Frenesí del destructor"] = {
385420,
},
["Crear mapa: Llanuras de Ohn'ahra"] = {
385500,
},
["Aliento de Neltharion"] = {
385520,
},
["Pergamino de hechizos ilusorios: Viento espeluznante"] = {
385584,
},
["Pergamino de hechizos ilusorios: Ráfaga arcana"] = {
385585,
},
["Disparar bengala de señalización"] = {
385602,
},
["Pergamino de hechizo ilusorio: Brisa torbellino"] = {
385615,
},
["Crear mapa: Thaldraszus"] = {
385708,
386308,
386311,
},
["Garracielo temperamental"] = {
385738,
},
["Crear mapa: Costas del Despertar"] = {
385763,
386262,
386268,
391957,
},
["Aplicar caleidoscopio giroscópico"] = {
385766,
385768,
385770,
},
["Aplicar engranaje de propulsión de proyectiles"] = {
385772,
385773,
},
["Invocar emisor de precipitaciones centralizadas"] = {
385792,
},
["Arco de caza"] = {
385804,
},
["Invocar S.A.L.V.A.D.O.R."] = {
385809,
385968,
385969,
},
["Pergamino de hechizos ilusorios: Talismán de amor"] = {
385822,
},
["Pergamino de hechizos ilusorios: Orbe de las sombras"] = {
385823,
},
["Garfa de alteración temporal"] = {
385884,
},
["Corazón fracturado de Umbrelskul"] = {
385902,
432699,
},
["Escolta de Patito Suertudo"] = {
385941,
},
["Ojo de dragón revelador"] = {
385996,
},
["Resonancia inexorable"] = {
386000,
},
["Resonador inexorable"] = {
432995,
},
["Ídolo de pezuñas arrolladoras"] = {
386175,
},
["Incienso molido"] = {
386212,
},
["Sobras de pescado salado"] = {
386267,
},
["Cohete absolutamente seguro"] = {
401538,
},
["Crear mapa: El Trecho Azur"] = {
386300,
386303,
386307,
},
["Bendición de Merithra"] = {
394704,
},
["Generar agujero de vermis"] = {
386379,
},
["Pescados picantes"] = {
386413,
},
["Surtido de algas"] = {
386414,
},
["Trozo de grasa"] = {
386415,
},
["Té famoso de Nappa"] = {
386416,
},
["Leche de orca hirviente"] = {
386417,
},
["Anchovas"] = {
386418,
},
["Hueso de leviatán diminuto"] = {
386419,
},
["Protovermis razaescarcha"] = {
386452,
},
["Baraja del destino"] = {
386497,
},
["Pato director de orquesta mecánico"] = {
386508,
},
["Orquestrión de pato director de orquesta"] = {
386522,
},
["Fractalizador de materia predestinado"] = {
386528,
},
["Activación de báculo del expedicionario desgastado"] = {
386572,
},
["Lubín"] = {
386575,
},
["Amuleto de plumas de ceniza"] = {
386599,
},
["Helada del despertar"] = {
386624,
},
["Pergamino de hechizo ilusorio: Torrente acuático"] = {
386638,
},
["Artilugio: Amplificador de polaridad"] = {
386667,
},
["Granada de grasa para tontos"] = {
386670,
387903,
392614,
392615,
},
["Puntas de acero penitente"] = {
388400,
},
["Almavidente fracturado"] = {
388403,
},
["Mandilete de la reina condenada"] = {
388408,
},
["Membresía de rompemundos"] = {
386848,
},
["Sorbemaná"] = {
386886,
},
["Pez escorpión lomogélido"] = {
386888,
},
["Anodín"] = {
386889,
},
["Pez garrote"] = {
386890,
},
["Blénido lakkamuk"] = {
386891,
},
["Vaciar la caja"] = {
386906,
},
["Chip"] = {
386985,
},
["Bolsa de vientos furiosos"] = {
387068,
},
["Tormenta arcana"] = {
387111,
397654,
397656,
397658,
},
["Atún escarchaleta podrido"] = {
387136,
},
["Cronotela hilada"] = {
393818,
},
["Armaduronte granizotormenta"] = {
387231,
},
["Recolector de telas dracónicas de las Islas Dragón"] = {
387313,
},
["S.I.L.L.A."] = {
387447,
},
["Cebo de tormenta versátil"] = {
387459,
},
["Capa de muchas caras"] = {
387661,
},
["Insignia de cazador de tormentas"] = {
387671,
},
["Entusiasta de las carreras bronce"] = {
387685,
},
["Hechizo de oscuridad de Steria"] = {
387686,
},
["Confluencia elemental inestable"] = {
387690,
388242,
},
["Ping sheep and summon dog - player uses whistle [DNT]"] = {
387745,
},
["Destroy Item if Item Cast [DND]"] = {
387829,
},
["Vestimentas de entramado azur"] = {
393768,
},
["Conjunto: Ropas de Valdrakken carmesí"] = {
388075,
},
["Conjunto: Ropas de Valdrakken azur"] = {
388076,
},
["Conjunto: Ropas de Valdrakken negras"] = {
388077,
},
["Conjunto: Ropas de Valdrakken verdes"] = {
388079,
},
["Conjunto: Ropas de Valdrakken bronce"] = {
388080,
},
["Mordisqueador mágico"] = {
388085,
},
["Protocría carmesí"] = {
388086,
},
["Estandarte de dragón rojo"] = {
388088,
},
["Estandarte de dragón negro"] = {
388089,
},
["Estandarte de dragón azul"] = {
388090,
},
["Estandarte de dragón bronce"] = {
388091,
},
["Estandarte de dragón verde"] = {
388092,
},
["[DNT] Start Conversation Page 1"] = {
388124,
},
["[DNT] Start Conversation Page 2"] = {
388130,
},
["[DNT] Start Conversation Page 3"] = {
388136,
},
["[DNT] Start Conversation Page 4"] = {
388138,
},
["[DNT] Start Conversation Page 5"] = {
388139,
},
["[DNT] Start Conversation Page 6"] = {
388140,
},
["[DNT] Start Conversation Page 7"] = {
388141,
},
["Arbusto de ocultamiento"] = {
388214,
},
["Muñeco de entrenamiento colmillarr"] = {
388229,
},
["Conjunto: Armadura de cuero de comerciante colmillarr"] = {
388257,
},
["Olla para sopa de viaje colmillarr"] = {
388258,
},
["Disparate de pescador"] = {
388259,
},
["Cabeza de pescado gomosa"] = {
388261,
},
["Puf con cobertor azul"] = {
388262,
},
["Herramientas de peritaje de segunda mano"] = {
388267,
},
["Insecto escurridizo negro"] = {
388268,
},
["Brújula del orientador"] = {
388275,
},
["Pala de expedición robusta"] = {
388279,
},
["Caja de yesca"] = {
388319,
},
["Antorcha lanzallamas"] = {
388465,
},
["Astilla infecciosa de Faucefronda"] = {
395175,
},
["Tomo de poder inestable"] = {
388559,
391290,
432777,
},
["Lanzar \"bocadillo\" de acertijo"] = {
388590,
},
["Mezclar \"bocadillo\" de acertijo"] = {
388591,
},
["Atún escarchaleta congelado"] = {
388640,
},
["Gran Mrgrglhjorn"] = {
396963,
},
["Miniatura de piedra cantora"] = {
388881,
396588,
},
["Kill Credit: Water Vial [DNT]"] = {
388892,
},
["Cleanup: Coneflower [DNT]"] = {
388907,
},
["Cleanup: Shallowlily [DNT]"] = {
388908,
},
["Tormenti"] = {
388913,
},
["Escrito de golpe crítico"] = {
388930,
},
["Cuerno de nadomagma eterno"] = {
388966,
},
["Kill Credit: Stone With Hole [DND]"] = {
389026,
},
["Kill Credit: Strong Sea Kelp [DND]"] = {
389027,
},
["Suerte de principiante"] = {
389051,
},
["Una colección de mi persona"] = {
389072,
},
["Granada de goblin generoso"] = {
389074,
},
["Zombificado"] = {
389075,
},
["Olor insoportable"] = {
389090,
},
["Talismán del Ventajo"] = {
389116,
},
["Esquilando"] = {
389123,
},
["Escrito de celeridad"] = {
389135,
},
["Escrito de maestría"] = {
389136,
},
["Prisión primalista"] = {
389140,
},
["Eco de la cueva"] = {
389143,
},
["Tormento llameante"] = {
389144,
},
["Escrito de versatilidad"] = {
389151,
},
["Crear equipo de batalla nokhud"] = {
389162,
397802,
397803,
},
["Marcial nokhud"] = {
389168,
},
["Capucha del Soplafuegos"] = {
389171,
},
["Esencia llameante"] = {
389175,
},
["Cristales górloc"] = {
389199,
},
["Pigmento de campanula blanca"] = {
389200,
},
["Llaves de meca-jarly"] = {
389290,
},
["Devoción de golpe crítico"] = {
389292,
},
["Devoción de celeridad"] = {
389293,
},
["Devoción de maestría"] = {
389294,
},
["Devoción de versatilidad"] = {
389295,
},
["Escrito de evasión"] = {
389297,
389397,
},
["Escrito de robo de vida"] = {
389298,
389398,
},
["Escrito de velocidad"] = {
389300,
389400,
},
["Devoción de evasión"] = {
389301,
},
["Recuerdo de Nulitheria"] = {
389302,
},
["Devoción de robo de vida"] = {
389303,
},
["Devoción de velocidad"] = {
389304,
},
["Eco del infierno"] = {
389363,
},
["Eco de las profundidades"] = {
389378,
},
["Eco de las alturas"] = {
389384,
},
["Evasión grácil"] = {
389403,
},
["Robo de vida regenerativo"] = {
389404,
},
["Velocidad hogareña"] = {
389405,
},
["Estadísticas reanimadas"] = {
389410,
},
["Agilidad acelerada"] = {
389416,
},
["Reserva de intelecto"] = {
389417,
},
["Fuerza sostenida"] = {
389419,
},
["Compañera ohuna"] = {
389429,
},
["Crear chispa de ingenio"] = {
391331,
},
["Armonizando el núcleo de poder"] = {
389437,
},
["Brisa de correllanuras"] = {
389479,
},
["Aval de jinete"] = {
389480,
},
["Marga de vigía"] = {
389484,
},
["Chispa de los primigenios"] = {
389498,
},
["Insignia de la Expedición Dragontina"] = {
389500,
389664,
395658,
396830,
},
["Insignia de los Colmillarr de Iskaara"] = {
389502,
389667,
395659,
396832,
},
["Compañero bakar"] = {
389503,
},
["Insignia de los Centauros Maruuk"] = {
389504,
389668,
395660,
396835,
},
["Insignia del Acuerdo de Valdrakken"] = {
389506,
389669,
395661,
396834,
},
["Destreza dracónica"] = {
389508,
},
["Delicadeza dracónica"] = {
389513,
},
["Ingenio dracónico"] = {
389519,
},
["Percepción dracónica"] = {
389525,
},
["Inventiva dracónica"] = {
389530,
},
["Escrito ardiente"] = {
389537,
},
["Escrito terráneo"] = {
389540,
},
["Escrito sapiencial"] = {
389542,
},
["Escrito congelado"] = {
389543,
},
["Escrito flotante"] = {
389546,
},
["Devoción ardiente"] = {
389547,
},
["Devoción terránea"] = {
389549,
},
["Devoción sapiencial"] = {
389550,
},
["Devoción congelada"] = {
389551,
},
["Devoción flotante"] = {
389558,
},
["Relajación"] = {
415842,
},
["[DNT] Allow Shikaar Enabler"] = {
389712,
},
["[DNT] Flag Quest"] = {
389746,
389747,
389749,
389750,
389751,
389752,
389753,
389754,
389755,
},
["Ilusión: Maestría primigenia"] = {
389768,
390839,
},
["Desencantar jugador"] = {
389769,
},
["Adorno ilusorio: Fuego"] = {
390951,
},
["Evento privado"] = {
389793,
},
["Amalgama sapiencial"] = {
389801,
},
["Poder primigenio"] = {
389987,
},
["+4 en herrería"] = {
390067,
},
["Cetro de espectáculo: Fuego"] = {
390124,
},
["Cetro de espectáculo: Hielo"] = {
390235,
},
["Entrenamiento de águila"] = {
390240,
},
["Descansando con tu águila"] = {
390282,
},
["Brisa compañera"] = {
390363,
},
["Artefacto titánico restaurado"] = {
390420,
},
["Piel muy cómoda"] = {
390444,
},
["Pilón de pieles cómodas"] = {
390453,
},
["Domatorrentes"] = {
390458,
},
["Néctar de panthis"] = {
390466,
},
["Cabeza de hongo caído aceitoso"] = {
390467,
},
["Semillas infernales"] = {
390468,
},
["Piedra de ritual de monarca"] = {
390643,
390764,
},
["Tallo carnoso"] = {
390703,
},
["Hidrosemilla vital"] = {
390704,
},
["Misiva dracónica de ingenio"] = {
390847,
},
["Misiva dracónica de inventiva"] = {
390848,
},
["Misiva dracónica de fabricación múltiple"] = {
390849,
},
["Misiva dracónica de velocidad de fabricación"] = {
390850,
},
["Misiva dracónica de delicadeza"] = {
390851,
},
["Misiva dracónica de percepción"] = {
390852,
},
["Misiva dracónica de destreza"] = {
390853,
},
["Abriendo cartera"] = {
390875,
},
["Arrojar ramo"] = {
390907,
427700,
},
["Invocación primigenia"] = {
390975,
391075,
391076,
391122,
},
["Arcana algo estabilizada"] = {
391023,
},
["Piedra de hogar de sabio de los vientos ohn'ir"] = {
391042,
},
["Fiesta colmillar dichosa"] = {
391048,
},
["Nidada de huevos obsidiana"] = {
391148,
},
["Zarpa de alteración temporal"] = {
391293,
},
["Establecer nivel de piedra angular: 36"] = {
391388,
},
["Establecer nivel de piedra angular: 37"] = {
391390,
},
["Establecer nivel de piedra angular: 38"] = {
391391,
},
["Establecer nivel de piedra angular: 39"] = {
391392,
},
["Establecer nivel de piedra angular: 40"] = {
391393,
},
["Loreweaver's Shield TBD"] = {
391420,
},
["Fauce enorme de Algeti"] = {
391525,
},
["Costillar al carbón"] = {
391589,
},
["Porter asada"] = {
391590,
},
["Té de hojaplata y limón"] = {
391594,
},
["Té de flor de ceniza y canela"] = {
391596,
},
["Tarta de bayas de Aruunem"] = {
391603,
},
["Crear infusión primigenia concentrada"] = {
391609,
},
["Estática acumulada"] = {
391612,
},
["Brocheta de cosecha del Espolón"] = {
391615,
},
["Ensalada soñada druídica"] = {
391618,
},
["Ponche de fruta del dragón"] = {
391619,
},
["Langosta escalfada a la azsuniana"] = {
391620,
},
["Nube de veneno antiguo"] = {
391621,
},
["Arcavino añejo raro"] = {
391624,
},
["Siluro caramelizado del capitán"] = {
391626,
},
["Cóctel de gamba mantis"] = {
391628,
},
["Leche de cabra de Venrik"] = {
391635,
},
["Esencia de la sombra de Solethus"] = {
391637,
},
["Fideos de niebla marina asados"] = {
391641,
},
["Burrito de emperador frito"] = {
391643,
},
["Pimientos rellenos con queso roquefort"] = {
391645,
},
["Pastel de poma picante"] = {
391653,
},
["Delicia de panna cotta de ñipa"] = {
391657,
},
["Espresso especial de Moira"] = {
391664,
},
["Brújula embrujada"] = {
391679,
},
["Crear Infusión primigenia"] = {
391682,
},
["Bandeja de quesos taladorianos finos"] = {
391693,
},
["Pétalos de ritherem"] = {
391747,
},
["Espinas de cardo de garra"] = {
391748,
},
["Dádiva de la arboleda"] = {
391749,
},
["Hojas de terata"] = {
391750,
},
["Bulbos de campana de río"] = {
391751,
},
["Pétalos de colmillo"] = {
391752,
},
["Bayas de invierno"] = {
391753,
},
["Lumiñón"] = {
391754,
},
["Orbe Ley"] = {
391756,
},
["Fibras de asclepia"] = {
391758,
},
["Bayas de ciprés"] = {
391759,
},
["Extracto titánico"] = {
391763,
},
["Extracto titánico magenta"] = {
391764,
},
["Fibras de flor de vid"] = {
391766,
},
["Semilla de gratona"] = {
391767,
},
["Raíz de Thaldraszus"] = {
391768,
},
["Ropero de capas infinitas"] = {
391776,
},
["Cetro de espectáculo: Aire"] = {
393356,
},
["Cetro de espectáculo: Tierra"] = {
393370,
},
["Cetro de espectáculo: Orden"] = {
393375,
},
["Adorno ilusorio: Escarcha"] = {
391809,
},
["Adorno ilusorio: Aire"] = {
391810,
},
["Adorno ilusorio: Tierra"] = {
391811,
},
["Adorno ilusorio: Orden"] = {
391812,
},
["Ilusión: Aire primigenio"] = {
391813,
392448,
},
["Ilusión: Tierra primigenia"] = {
391814,
392469,
},
["Ilusión: Fuego primigenio"] = {
391815,
392473,
},
["Ilusión: Escarcha primigenia"] = {
391816,
392475,
},
["Velocidraco vendaval: Armadura plata y azul"] = {
391832,
},
["Draco de las Tierras Altas: Armadura plata y azul"] = {
391834,
},
["Draco salvaje de risco: Armadura plata y azul"] = {
391836,
},
["Draco de las Tierras Altas: Armadura acero y amarilla"] = {
391845,
},
["Draco salvaje de risco: Armadura acero y amarilla"] = {
391846,
},
["Velocidraco vendaval: Armadura naranja de acero"] = {
391848,
},
["Flor feérica mágicamente mágica"] = {
391949,
},
["Arrojar trampa de agua"] = {
392244,
},
["Colgante célebre custodio de Chispita"] = {
391968,
},
["Cuerno dentado de Bronquillo"] = {
392008,
},
["Celda arcana inestable"] = {
392090,
},
["Anca extrasazonada"] = {
392123,
},
["Talismán de Sargha"] = {
392210,
},
["Pluma del olvidado"] = {
392208,
},
["[DNT] Duckling"] = {
392219,
},
["Trofeo de cazador experto"] = {
392237,
},
["En busca de añoñadores"] = {
392270,
},
["Tirando del trineo"] = {
392311,
},
["Puñetazo cataclísmico"] = {
392359,
},
["Beber Ohn Light"] = {
392343,
},
["Máscara de lodo viva"] = {
392351,
},
["Lady Plúmaz"] = {
392380,
},
["Cápsula de maná sellada con viento"] = {
392409,
},
["Controlador de bote flotador con ruedas"] = {
392427,
},
["Conjunto: Cota de malla de dracoequitador glorioso"] = {
392450,
},
["Conjunto: Atavío del señor de las runas corrupto"] = {
392499,
},
["Conjunto: Placa de batalla de protector de Val'sharah"] = {
392500,
},
["Conjunto: Cueros del acechador silvano"] = {
392502,
},
["Conjunto: Malla de anillas del clamamareas"] = {
392522,
},
["Conjunto: Vestiduras del Vacío"] = {
392526,
},
["Conjunto: Equipo de batalla del Vacío"] = {
392551,
},
["Conjunto: Atuendo del velador solemne"] = {
392601,
},
["Compendio de amor"] = {
392603,
},
["Néctar de brilloeterno"] = {
392647,
},
["Máscara trofeo de djaradin"] = {
392690,
},
["Semilla de almas renovadas"] = {
392700,
},
["Conjunto: Armadura de malla de equipo de batalla dracthyr obsidiana"] = {
392707,
},
["Conjunto: Armadura de tela Vestimentas de Sabellian"] = {
392747,
},
["Fragmentación elemental: Aire"] = {
392761,
},
["Fragmentación elemental: Tierra"] = {
392812,
},
["Fragmentación elemental: Fuego"] = {
392819,
},
["Fragmentación elemental: Escarcha"] = {
392820,
},
["Fragmentación elemental: Orden"] = {
392821,
},
["Pandilla supercaparakhan"] = {
392825,
},
["Conjunto: Cadenas del Vacío"] = {
392850,
},
["Conjunto: Placa de guerra del Vacío"] = {
392868,
},
["Tratado dracónico sobre desuello"] = {
392944,
},
["[DNT] Spawn Enkine"] = {
392974,
},
["Cebo picante"] = {
392978,
},
["Provisiones arcanoestabilizadas"] = {
392998,
},
["Conjunto: Cueros de explorador kvaldir"] = {
393028,
},
["Conjunto: Placa de guerra de rabioso Helarjar"] = {
393032,
},
["Mejorar equipo JcJ"] = {
393073,
},
["Protocría obsidiana"] = {
393330,
},
["Aumento dracónico"] = {
393438,
},
["Ensoñación esmeralda"] = {
393455,
},
["Establecer mapa de piedra angular: Cumbre de Roca Negra superior"] = {
393481,
},
["Establecer mapa de piedra angular: El Sempibrote"] = {
393482,
},
["Establecer mapa de piedra angular: Cementerios de Sombraluna"] = {
393483,
},
["Establecer mapa de piedra angular: Auchindoun"] = {
393484,
},
["Establecer mapa de piedra angular: Minas de Escoria Machacasangre"] = {
393485,
},
["Establecer mapa de piedra angular: Trecho Celestial"] = {
393486,
},
["Establecer mapa de piedra angular: Templo del Dragón de Jade"] = {
393487,
},
["Establecer mapa de piedra angular: Cervecería del Trueno"] = {
393488,
},
["Establecer mapa de piedra angular: Puerta del Sol Poniente"] = {
393489,
},
["Establecer mapa de piedra angular: Monasterio del Shadopan"] = {
393490,
},
["Establecer mapa de piedra angular: Asedio del Templo de Niuzao"] = {
393491,
},
["Establecer mapa de piedra angular: Palacio Mogu'shan"] = {
393492,
},
["Establecer mapa de piedra angular: Scholomance"] = {
393493,
},
["Establecer mapa de piedra angular: Cámaras Escarlata"] = {
393494,
},
["Establecer mapa de piedra angular: Monasterio Escarlata"] = {
393495,
},
["Establecer mapa de piedra angular: Academia Algeth'ar"] = {
393496,
},
["Establecer mapa de piedra angular: Salas de Infusión"] = {
393497,
},
["Establecer mapa de piedra angular: Hondonada Frondacuero"] = {
393498,
},
["Establecer mapa de piedra angular: La Bóveda Azur"] = {
393499,
},
["Establecer mapa de piedra angular: El Ataque Nokhud"] = {
393500,
},
["Establecer mapa de piedra angular: Neltharus"] = {
393501,
},
["Establecer mapa de piedra angular: Estanques de Vida Rubí"] = {
393502,
},
["Establecer mapa de piedra angular: Uldaman: Legado de Tyr"] = {
393503,
},
["Magma volcado"] = {
409091,
},
["Inspiración primigenia"] = {
393549,
},
["Martillo de maestro"] = {
393583,
455533,
1224093,
},
["Death Knight Blood Class Set 2pc"] = {
393621,
},
["Death Knight Blood Class Set 4pc"] = {
393622,
},
["Death Knight Frost Class Set 2pc"] = {
393623,
},
["Death Knight Frost Class Set 4pc"] = {
393624,
},
["Death Knight Unholy Class Set 2pc"] = {
393626,
},
["Death Knight Unholy Class Set 4pc"] = {
393627,
},
["Demon Hunter Havoc Class Set 2pc"] = {
393628,
},
["Demon Hunter Havoc Class Set 4pc"] = {
393629,
},
["Demon Hunter Vengeance Class Set 2pc"] = {
393630,
},
["Demon Hunter Vengeance Class Set 4pc"] = {
393631,
},
["Druid Balance Class Set 2pc"] = {
393632,
},
["Druid Balance Class Set 4pc"] = {
393633,
},
["Druid Feral Class Set 2pc"] = {
393635,
},
["Druid Feral Class Set 4pc"] = {
393636,
},
["Druid Guardian Class Set 2pc"] = {
393637,
},
["Druid Guardian Class Set 4pc"] = {
393638,
},
["Druid Restoration Class Set 2pc"] = {
393639,
},
["Druid Restoration Class Set 4pc"] = {
393641,
},
["Evoker Devastation Class Set 2pc"] = {
393642,
},
["Evoker Devastation Class Set 4pc"] = {
393643,
},
["Evoker Preservation Class Set 2pc"] = {
393644,
},
["Evoker Preservation Class Set 4pc"] = {
393645,
},
["Hunter Beast Mastery Class Set 2pc"] = {
393646,
},
["Hunter Beast Mastery Class Set 4pc"] = {
393647,
},
["Hunter Marksmanship Class Set 2pc"] = {
393648,
},
["Hunter Marksmanship Class Set 4pc"] = {
393649,
},
["Hunter Survival Class Set 2pc"] = {
393650,
},
["Hunter Survival Class Set 4pc"] = {
393652,
},
["Mage Arcane Class Set 2pc"] = {
393653,
},
["Mage Arcane Class Set 4pc"] = {
393654,
},
["Mage Fire Class Set 2pc"] = {
393655,
},
["Mage Fire Class Set 4pc"] = {
393656,
},
["Mage Frost Class Set 2pc"] = {
393657,
},
["Mage Frost Class Set 4pc"] = {
393658,
},
["Monk Brewmaster Class Set 2pc"] = {
393659,
},
["Monk Brewmaster Class Set 4pc"] = {
393660,
},
["Monk Mistweaver Class Set 2pc"] = {
393661,
},
["Monk Mistweaver Class Set 4pc"] = {
393663,
},
["Monk Windwalker Class Set 2pc"] = {
393666,
},
["Monk Windwalker Class Set 4pc"] = {
393668,
},
["Paladin Holy Class Set 2pc"] = {
393670,
},
["Paladin Holy Class Set 4pc"] = {
393672,
},
["Paladin Protection Class Set 2pc"] = {
393673,
},
["Paladin Protection Class Set 4pc"] = {
393674,
},
["Paladin Retribution Class Set 2pc"] = {
393675,
},
["Paladin Retribution Class Set 4pc"] = {
393677,
},
["Priest Discipline Class Set 2pc"] = {
393679,
},
["Priest Discipline Class Set 4pc"] = {
393681,
},
["Priest Holy Class Set 2pc"] = {
393682,
},
["Priest Holy Class Set 4pc"] = {
393683,
},
["Priest Shadow Class Set 2pc"] = {
393684,
},
["Priest Shadow Class Set 4pc"] = {
393685,
},
["Shaman Elemental Class Set 2pc"] = {
393688,
},
["Shaman Elemental Class Set 4pc"] = {
393690,
},
["Shaman Enhancement Class Set 2pc"] = {
393691,
},
["Shaman Enhancement Class Set 4pc"] = {
393693,
},
["Shaman Restoration Class Set 2pc"] = {
393695,
},
["Shaman Restoration Class Set 4pc"] = {
393697,
},
["Warlock Affliction Class Set 2pc"] = {
393698,
},
["Warlock Affliction Class Set 4pc"] = {
393699,
},
["Warlock Demonology Class Set 2pc"] = {
393701,
},
["Warlock Demonology Class Set 4pc"] = {
393702,
},
["Warlock Destruction Class Set 2pc"] = {
393703,
},
["Warlock Destruction Class Set 4pc"] = {
393704,
},
["Warrior Arms Set 2pc"] = {
393705,
},
["Warrior Fury Set 2pc"] = {
393708,
},
["Warrior Fury Set 4pc"] = {
393709,
},
["Warrior Protection Class Set 2pc"] = {
393710,
},
["Warrior Protection Class Set 4pc"] = {
393711,
},
["Rogue Assassination Class Set 2pc"] = {
393724,
},
["Rogue Assassination Class Set 4pc"] = {
393725,
},
["Rogue Outlaw Class Set 2pc"] = {
393727,
},
["Rogue Outlaw Class Set 4pc"] = {
393728,
},
["Rogue Subtlety Class Set 2pc"] = {
393729,
},
["Rogue Subtlety Class Set 4pc"] = {
393730,
},
["Trituraalas qalashi"] = {
393839,
},
["Orbe de la escama obsidiana"] = {
393866,
},
["Yelmo sacralizado"] = {
393900,
},
["Arenas efímeras"] = {
393977,
},
["Arenas mercuriales"] = {
393979,
},
["Arenas de encierro temporal"] = {
393989,
},
["Arenas agotadoras"] = {
393994,
},
["Paracaídas de carroña"] = {
394041,
},
["[DNT] Kill Credit - Cirrus Flower"] = {
394064,
},
["Plantar semilla de las Islas Dragón"] = {
394170,
},
["Morcilla de Bivigosa"] = {
394174,
},
["Botellón de nidal artesanal"] = {
394197,
},
["Plantar semilla en descomposición de las Islas Dragón"] = {
394188,
},
["Plantar semilla propagadora de las Islas Dragón"] = {
394208,
},
["Vorquin carmesí"] = {
394216,
},
["Vorquin zafiro"] = {
394218,
},
["Vorquin bronce"] = {
394219,
},
["Vorquin obsidiana"] = {
394220,
},
["Plantar semilla agitada de las Islas Dragón"] = {
394273,
},
["Crear tierra inquieta"] = {
394276,
},
["Crear fuego inquieto"] = {
394277,
},
["Crear aire inquieto"] = {
394278,
},
["Crear orden inquieto"] = {
394280,
},
["Crear escarcha inquieta"] = {
394284,
},
["Crear descomposición inquieta"] = {
394285,
},
["Crear ira inquieta"] = {
394286,
},
["Juego de té de hueso de ballena"] = {
394317,
},
["Juego de té de dragón"] = {
394318,
},
["Explosivos de la expedición"] = {
394322,
},
["Llamarada de la vigilante del linaje"] = {
394452,
},
["Barrera de la vigilante del linaje"] = {
394455,
},
["Códice elemental de máximo poder"] = {
394505,
},
["Recuerdo de Tyr"] = {
394713,
},
["Mención de Tutaqan"] = {
394718,
},
["Dientes de sable sañoso"] = {
394737,
394738,
},
["Cómo entrenar a tu dragonante"] = {
394788,
},
["Mining Tool Equipped (DNT)"] = {
394872,
},
["Mining Gear Equipped (DNT)"] = {
394914,
},
["Luz de la creación"] = {
394927,
},
["Némesis del cielo"] = {
394928,
},
["QA Combat Test Trinket 2 (On Use Effect)"] = {
394995,
},
["Espada de vanguardia"] = {
395014,
},
["Herbalism Tool Equipped (DNT)"] = {
395185,
},
["Set All Profession Skills to 100"] = {
395235,
},
["Orbe atronador"] = {
436789,
436794,
},
["Skinning Tool Equipped (DNT)"] = {
395335,
},
["Fishing Tool Equipped (DNT)"] = {
395369,
},
["Agregar afijo de piedra angular: Atronador"] = {
395388,
},
["Blacksmithing Tool Equipped (DNT)"] = {
395392,
},
["Leatherworking Tool Equipped (DNT)"] = {
395393,
},
["Alchemy Tool Equipped (DNT)"] = {
395394,
},
["Cooking Tool Equipped (DNT)"] = {
395395,
},
["Tailoring Tool Equipped (DNT)"] = {
395396,
},
["Engineering Tool Equipped (DNT)"] = {
395397,
},
["Enchanting Tool Equipped (DNT)"] = {
395398,
},
["Jewelcrafting Tool Equipped (DNT)"] = {
395399,
},
["Inscription Tool Equipped (DNT)"] = {
395400,
},
["El gran ladrón de mamuts"] = {
395425,
},
["Inscription Gear Equipped (DNT)"] = {
395467,
},
["Jewelcrafting Gear Equipped (DNT)"] = {
395468,
},
["Enchanting Gear Equipped (DNT)"] = {
395469,
},
["Engineering Gear Equipped (DNT)"] = {
395470,
},
["Tailoring Gear Equipped (DNT)"] = {
395471,
},
["Cooking Gear Equipped (DNT)"] = {
395472,
},
["Alchemy Gear Equipped (DNT)"] = {
395473,
},
["Leatherworking Gear Equipped (DNT)"] = {
395474,
},
["Blacksmithing Gear Equipped (DNT)"] = {
395475,
},
["Fishing Gear Equipped (DNT)"] = {
395476,
},
["Skinning Gear Equipped (DNT)"] = {
395477,
},
["Herbalism Gear Equipped (DNT)"] = {
395478,
},
["Conjunto: Armadura de placas de Aspirante cósmico"] = {
395515,
},
["Conjunto: Armadura de malla de Aspirante cósmico"] = {
395520,
},
["Conjunto: Armadura de cuero de Aspirante cósmico"] = {
395522,
},
["Conjunto: Armadura de tela de Aspirante cósmico"] = {
395523,
},
["Conjunto: Armadura para guerreros de Gladiador cósmico"] = {
395524,
},
["Conjunto: Armadura para brujos de Gladiador cósmico"] = {
395525,
},
["Conjunto: Armadura para chamanes de Gladiador cósmico"] = {
395526,
},
["Conjunto: Armadura para pícaros de Gladiador cósmico"] = {
395527,
},
["Conjunto: Armadura para sacerdotes de Gladiador cósmico"] = {
395528,
},
["Conjunto: Armadura para paladines de Gladiador cósmico"] = {
395529,
},
["Conjunto: Armadura para monjes de Gladiador cósmico"] = {
395530,
},
["Conjunto: Armadura para magos de Gladiador cósmico"] = {
395533,
},
["Conjunto: Armadura para cazadores de Gladiador cósmico"] = {
395534,
},
["Conjunto: Armadura para druidas de Gladiador cósmico"] = {
395536,
},
["Conjunto: Armadura para cazadores de demonios de Gladiador cósmico"] = {
395537,
},
["Conjunto: Armadura para caballeros de la muerte de Gladiador cósmico"] = {
395538,
},
["Conjunto: Armadura de placas de Aspirante desencadenado"] = {
395539,
},
["Conjunto: Armadura de malla de Aspirante desencadenado"] = {
395575,
},
["Conjunto: Armadura de cuero de Aspirante desencadenado"] = {
395576,
},
["Conjunto: Armadura de tela de Aspirante desencadenado"] = {
395577,
},
["Conjunto: Armadura de placas de Gladiador desencadenado"] = {
395579,
},
["Conjunto: Armadura de malla de Gladiador desencadenado"] = {
395580,
},
["Conjunto: Armadura de cuero de Gladiador desencadenado"] = {
395581,
},
["Conjunto: Armadura de tela de Gladiador desencadenado"] = {
395583,
},
["Conjunto: Armadura de placas de Aspirante pecaminoso"] = {
395585,
},
["Conjunto: Armadura de malla de Aspirante pecaminoso"] = {
395587,
},
["Conjunto: Armadura de cuero de Aspirante pecaminoso"] = {
395588,
},
["Conjunto: Armadura de tela de Aspirante pecaminoso"] = {
395589,
},
["Conjunto: Armadura de placas de Gladiador pecaminoso"] = {
395590,
},
["Conjunto: Armadura de malla de Gladiador pecaminoso"] = {
395591,
},
["Conjunto: Armadura de cuero de Gladiador pecaminoso"] = {
395592,
},
["Conjunto: Armadura de tela de Gladiador pecaminoso"] = {
395593,
},
["Arsenal: Armas de Gladiador cósmico"] = {
395595,
},
["Tiempo preparado"] = {
395601,
},
["Arsenal: Armas de Aspirante cósmico"] = {
395614,
},
["Arsenal: Armas de Gladiador desencadenado"] = {
395615,
},
["Arsenal: Armas de Aspirante desencadenado"] = {
395616,
},
["Arsenal: Armas de Aspirante pecaminoso"] = {
395617,
},
["Arsenal: Armas de Revendreth de Gladiador pecaminoso"] = {
395618,
},
["Arsenal: Armas de Maldraxxus de Gladiador pecaminoso"] = {
395619,
},
["Arsenal: Armas de Bastión de Gladiador pecaminoso"] = {
395620,
},
["Arsenal: Armas de Ardenweald de Gladiador pecaminoso"] = {
395621,
},
["Shatter Illustrious Insight (DNT)"] = {
395662,
},
["Combine Lesser Illustrious Insight (DNT)"] = {
395663,
},
["Arcanocristales surtidos"] = {
395705,
},
["Cañón arcoluz"] = {
395724,
},
["Anim Replacement Set"] = {
395731,
395733,
395748,
},
["Black Dragon's Challenge Dummy"] = {
395752,
},
["Equipo arcoluz"] = {
395770,
},
["Prospectar núcleo rúnico"] = {
395772,
},
["Piedra de hogar de Thrall"] = {
395792,
},
["Guardamuñecas aliadas de compañerismo"] = {
395959,
},
["Corazón retorcido"] = {
396046,
},
["Bandera de victoria de destructor"] = {
396058,
},
["Raciones de calefacción personal"] = {
396133,
},
["Arma afilada primigenia"] = {
396155,
396156,
396157,
},
["Todo lo que brilla es oro"] = {
396172,
},
["Arenas de perfección temporal"] = {
396176,
},
["Tormenta acechadora"] = {
396219,
},
["Cometa de Yennu"] = {
396236,
},
["Fábrica de bolsillo"] = {
1216352,
},
["Más en onda que tú"] = {
396358,
},
["Salmón escurridizo"] = {
396381,
},
["Poción de velocidad absurda"] = {
396457,
},
["Trozo de venda primordial"] = {
396481,
},
["Experiencia desoxigenada"] = {
396509,
},
["Bolsa de monedas perdida"] = {
396543,
},
["Estandarte de guerra de ira"] = {
396555,
},
["Teletransporte: Costa Enjoyada"] = {
396591,
},
["Ecos de la tormenta"] = {
396597,
},
["Tilapia retozante"] = {
396621,
},
["Revisar bolsa de bienes útiles"] = {
396627,
},
["Cápsula de prontitud ofensiva"] = {
396700,
},
["Ofrecer barril"] = {
396703,
},
["Desacoplar artilugio"] = {
396767,
},
["Frasco de renovación poderosa"] = {
396776,
},
["Motor de transposición plena"] = {
396781,
},
["Manantial congelado"] = {
432775,
},
["Armamentos de la escama devastadores"] = {
396896,
},
["Lubina saltarina"] = {
397012,
},
["Alineación de materia"] = {
397035,
},
["Burbuja arcana"] = {
397038,
},
["Desgarro corpóreo"] = {
397040,
},
["Conjunto: Ajuar rosado de errante"] = {
397368,
},
["Conjunto: Ropas rosadas de vagabundo"] = {
397371,
},
["Gema de las Sombras del Aliviador del Vacío"] = {
397399,
},
["Dedo gordo de Quijahueso"] = {
397400,
},
["Bagre batiolas"] = {
397406,
},
["Conjunto: Ajuar anaranjado de errante"] = {
397413,
},
["Conjunto: Ropas anaranjadas de vagabundo"] = {
397414,
},
["Rociar ácido"] = {
397455,
},
["Transocular celestial"] = {
397719,
},
["Rastreo"] = {
474095,
},
["Manipulador cargado con tormenta"] = {
397767,
},
["Corchos muy grandes"] = {
397827,
},
["Esencia de forja de acero impresionante"] = {
397853,
},
["Esencia de forja de acero notable"] = {
397855,
},
["Esencia de acero puro impresionante"] = {
397856,
},
["Esencia de acero puro notable"] = {
397857,
},
["Piñón de bloqueo Grasenlace impresionante"] = {
397858,
},
["Piñón de bloqueo Grasenlace notable"] = {
397859,
},
["Activador de hierro genuino impresionante"] = {
397860,
},
["Activador de hierro genuino notable"] = {
397861,
},
["Esencia pulida impresionante"] = {
397862,
},
["Esencia pulida notable"] = {
397863,
},
["Esencia tejemaleficios impresionante"] = {
397864,
},
["Esencia tejemaleficios notable"] = {
397865,
},
["Cristal de arma impresionante"] = {
397866,
},
["Cristal de arma notable"] = {
397867,
},
["Mote Conversation [DNT]"] = {
397877,
},
["Tecnoráculos"] = {
398013,
417726,
},
["Forma de fúrbolg pielnevada"] = {
398168,
},
["Colocar tienda gnoll"] = {
398159,
},
["Derivezno"] = {
398170,
},
["Summon Convo NPC [DNT]"] = {
398405,
},
["Defensor de los pielnevada"] = {
398250,
},
["Tótem de Pielnevada"] = {
398292,
398322,
},
["Colocar tienda de mercado"] = {
398329,
},
["Colocar tienda de la Expedición Dragontina"] = {
398334,
},
["Arrojar monedas de oro"] = {
398341,
},
["Azote totémico reparador"] = {
398393,
},
["Corrección innecesaria"] = {
398404,
},
["+10 en desuello clásico"] = {
398413,
},
["+10 en desuello de Cataclysm"] = {
398414,
},
["+10 en desuello de Draenor"] = {
398416,
},
["+5 en minería clásica"] = {
398424,
},
["+4 en minería de Pandaria"] = {
398426,
},
["+10 en recolección de Rasganorte"] = {
398432,
},
["+10 en recolección de Draenor"] = {
398434,
},
["+5 en herboristería clásica"] = {
398436,
},
["Sorbete de aguardiente"] = {
398438,
},
["Throw Toy 01 T1"] = {
398485,
},
["Throw Toy 01 T2"] = {
398489,
},
["Throw Toy 01 T3"] = {
398490,
},
["Throw Toy 02 T1"] = {
398491,
},
["Throw Toy 02 T2"] = {
398492,
},
["Throw Toy 02 T3"] = {
398493,
},
["Rusziona está cerca"] = {
398502,
},
["Dispositivo apocalíptico defectuoso"] = {
398572,
},
["Arrojar dispositivo apocalíptico"] = {
398573,
},
["Cargando un dispositivo apocalíptico"] = {
398576,
},
["Ecolocalizador"] = {
398593,
},
["Obtener nuevo juguete"] = {
398642,
},
["\"Pesca\""] = {
398703,
},
["Dispositivo de arco"] = {
398714,
},
["+15 en pesca de las Islas Dragón"] = {
398763,
},
["Comida..."] = {
398851,
},
["Zalethgos está cerca"] = {
398866,
},
["Dados de la Luna Negra"] = {
398932,
},
["Líquido corruptor aberrante"] = {
398948,
},
["Líquido refrigerante aberrante"] = {
398949,
},
["Líquido fundido aberrante"] = {
398950,
},
["Líquido de mezcla aberrante"] = {
398951,
},
["Líquido de ventilación aberrante"] = {
398952,
},
["Zhusadormu está cerca"] = {
398967,
},
["Posidriss está cerca"] = {
398993,
},
["Belastrasza está cerca"] = {
398995,
},
["Brújula perdida"] = {
399041,
},
["Pet Toy - Rubber Fish - Throw Ball"] = {
399046,
},
["Carga desintoxicante"] = {
399084,
},
["Throw Toy 03 T1"] = {
399232,
},
["Throw Toy 03 T2"] = {
399235,
},
["Throw Toy 03 T3"] = {
399236,
},
["Throw Toy 04 T1"] = {
399247,
},
["Throw Toy 04 T2"] = {
399260,
},
["Throw Toy 04 T3"] = {
399261,
},
["Throw Toy 05 T1"] = {
399262,
},
["Throw Toy 05 T2"] = {
399263,
},
["Throw Toy 05 T3"] = {
399264,
},
["Throw Toy 06 T1"] = {
399265,
},
["Throw Toy 06 T2"] = {
399266,
},
["Throw Toy 06 T3"] = {
399267,
},
["Throw Toy 07 T1"] = {
399268,
},
["Throw Toy 07 T2"] = {
399269,
},
["Throw Toy 07 T3"] = {
399270,
},
["Señal de ensalmador"] = {
399300,
},
["Enlazar caracol"] = {
399344,
},
["Aspiración profunda"] = {
399500,
},
["Lanzar comida para peces"] = {
399695,
},
["Salamantra tronaforjada"] = {
399708,
},
["Legado del león"] = {
399729,
399730,
399731,
},
["Legado de Draenor"] = {
399732,
399734,
399735,
},
["Medallón de Combatiente carmesí"] = {
400026,
},
["Insignia de prontitud de Combatiente carmesí"] = {
400027,
},
["Emblema de Combatiente carmesí"] = {
400028,
},
["Negociación diplomática"] = {
400115,
},
["Polvo de supresión dracónica"] = {
400270,
},
["Diapasón armonizador para cristales"] = {
400812,
},
["Faltriquera de especias resplandeciente"] = {
400807,
},
["Marcador de cristal resplandeciente"] = {
400809,
},
["Cuero prístino reforzado"] = {
400814,
},
["Runa disipadora arcana"] = {
400811,
},
["Tridente ceremonial antiguo"] = {
400808,
},
["Caja de voz gnómica"] = {
400810,
},
["Raciones repartidas cronológicamente"] = {
400379,
},
["Cometa morqut tradicional"] = {
400815,
},
["Romper sello de pergamino"] = {
400399,
400401,
400402,
400403,
},
["Horno de fundición"] = {
469813,
},
["Plantar estandartes"] = {
407453,
},
["Poción purificadora"] = {
400537,
},
["Fuente de calor"] = {
400568,
},
["Crear bufas"] = {
400673,
421765,
},
["Crear brazales"] = {
400674,
421760,
},
["Polvo multiuso para ornamentar de Griftah"] = {
400698,
463429,
},
["[DNT] Grab Heat Source"] = {
400705,
},
["Armamentos de la escama"] = {
400722,
},
["Trituradora cohete 9001"] = {
400733,
},
["[DNT] Refresh Antidote"] = {
400755,
},
["Fricción temporal"] = {
400813,
},
["Reloj de plata"] = {
400913,
},
["Poción de invisibilidad prestada"] = {
400915,
},
["Arpeo caótico de zaqali"] = {
400955,
},
["Arpeo empalador"] = {
400956,
},
["Placas de tinieblas duraderas"] = {
400962,
},
["Bestia lunar resplandeciente"] = {
400976,
},
["Blindaje de aceroinfernal"] = {
400986,
},
["Conjunto: Armadura de diablo de polvo"] = {
401039,
},
["Conjunto: Equipo de batalla ciclónico"] = {
401041,
},
["Conjunto: Atavío de ráfaga de nubes"] = {
401042,
},
["Conjunto: Armadura de tormenta de fuego"] = {
401044,
},
["Disolvente de piedras"] = {
401093,
},
["Sobrecarga de tormenta"] = {
401100,
443772,
443834,
},
["Corazón fundido de Rashok"] = {
401183,
},
["Dispensador de bombas fuego de dragón"] = {
408667,
408671,
},
["Resguardo agónico"] = {
401238,
},
["Resguardo de ira ignota"] = {
401239,
},
["Oro supurante"] = {
401246,
},
["Estandarte atronador de los Aspectos"] = {
401253,
},
["Yunque de bolsillo de elementium"] = {
401303,
},
["Revólver de disparo relámpago"] = {
401321,
},
["Propulsor dracónico experimental"] = {
401375,
},
["Vasija de sombra abrasadora"] = {
401395,
},
["Vuelo aullante"] = {
401468,
},
["Red para caracoles"] = {
401485,
},
["Orbe cromático brillante"] = {
401513,
},
["Resonancia cromática"] = {
401515,
},
["Restaurar presea hakkari"] = {
401544,
},
["Llaves del girocóptero"] = {
401654,
},
["Blandón de la Locura"] = {
401672,
},
["Piedra esculpida por el viento"] = {
401678,
},
["Glifo de la Guja elegida"] = {
408277,
},
["Guja elegida"] = {
401758,
},
["Glifo del Armamento pesado"] = {
408273,
},
["Morrión gurubashi"] = {
402118,
},
["Trinchante gurubashi"] = {
402123,
},
["Sacaojos gurubashi"] = {
402125,
},
["Moledora gurubashi"] = {
402126,
},
["Aojadora gurubashi"] = {
402128,
},
["Cetro de aojamiento"] = {
402129,
},
["Trituradora gurubashi"] = {
402130,
},
["Horqueta de locura de mojo"] = {
402131,
},
["Toxiatracador"] = {
402133,
},
["Heralda de sangre"] = {
402134,
},
["Atracadora del señor sangriento"] = {
402135,
},
["Venganza ígnea"] = {
402136,
},
["Hojas de guerra de los hakkari, renacida"] = {
402137,
},
["Rebanadora gurubashi"] = {
402138,
},
["Cayado de esclavo mental"] = {
402139,
},
["Palo hudú gurubashi"] = {
402140,
},
["Sentencia de los gurubashi"] = {
402141,
},
["Bastón ceremonial gurubashi"] = {
402142,
},
["Borceguíes de animista"] = {
402143,
},
["Musleras de animista"] = {
402144,
},
["Guantes del atormentador"] = {
402146,
},
["Guanteletes furiajungla"] = {
402147,
},
["Leotardos furiajungla"] = {
402148,
},
["Empuñadura gurubashi"] = {
402150,
},
["Abrazo del señor sangriento"] = {
402151,
},
["Capa de pellejo de tigre gurubashi"] = {
402152,
},
["Ornato gurubashi"] = {
402155,
},
["Calentadores ritualistas"] = {
402156,
},
["Pepita de mena de oro"] = {
402218,
},
["Urna de conocimiento"] = {
402238,
},
["An'shuul, el Errante cósmico"] = {
402574,
402583,
},
["Cordón de cabezas reducidas"] = {
402615,
},
["Conjunto: Haruspex de Zandalar"] = {
402640,
},
["Esencia esporífera"] = {
402642,
},
["Conjunto: Depredador de Zandalar"] = {
402650,
},
["Conjunto: Ilusionista de Zandalar"] = {
402651,
},
["Conjunto: Librepensador de Zandalar"] = {
402652,
},
["Conjunto: Confesor de Zandalar"] = {
402653,
},
["Conjunto: Sinconcierto de Zandalar"] = {
402654,
},
["Conjunto: Augur de Zandalar"] = {
402655,
},
["Conjunto: Endemoniado Zandalar"] = {
402656,
},
["Conjunto: Vindicador de Zandalar"] = {
402657,
},
["Conjunto: Tela tintada de sangre"] = {
402658,
},
["Conjunto: Cuero empapado de sangre"] = {
402659,
},
["Conjunto: Malla manchada de sangre"] = {
402660,
},
["Conjunto: Placas ensangrentadas"] = {
402661,
},
["Pez globo de lava humeante"] = {
402666,
},
["Acidez volcánica"] = {
402685,
},
["Maretista ígnea"] = {
402813,
},
["Foco de cristal"] = {
403011,
},
["Huevos endiabladamente endiablados"] = {
403018,
},
["Mecarrana dorada"] = {
403072,
},
["Estandarte de clan"] = {
403127,
},
["Amuleto enjoyado de Combatiente obsidiana"] = {
403131,
},
["Sello enjoyado de Combatiente obsidiana"] = {
403132,
},
["Máscara resistente de Combatiente obsidiana"] = {
403133,
},
["Pechera resistente de Combatiente obsidiana"] = {
403134,
},
["Calzas resistentes de Combatiente obsidiana"] = {
403135,
},
["Hombreras resistentes de Combatiente obsidiana"] = {
403136,
},
["Guantes resistentes de Combatiente obsidiana"] = {
403137,
},
["Botas resistentes de Combatiente obsidiana"] = {
403138,
},
["Cubremuñecas resistentes de Combatiente obsidiana"] = {
403139,
},
["Cinturón resistente de Combatiente obsidiana"] = {
403140,
},
["Capucha adamantina de Combatiente obsidiana"] = {
403141,
},
["Malla de anillas adamantina de Combatiente obsidiana"] = {
403142,
},
["Leotardos adamantinos de Combatiente obsidiana"] = {
403143,
},
["Cubrehombros adamantinos de Combatiente obsidiana"] = {
403144,
},
["Guanteletes adamantinos de Combatiente obsidiana"] = {
403145,
},
["Botines adamantinos de Combatiente obsidiana"] = {
403146,
},
["Puños adamantinos de Combatiente obsidiana"] = {
403147,
},
["Faja adamantina de Combatiente obsidiana"] = {
403148,
},
["Capa de tela salvaje de Combatiente obsidiana"] = {
403149,
},
["Túnica de tela salvaje de Combatiente obsidiana"] = {
403150,
},
["Botines de tela salvaje de Combatiente obsidiana"] = {
403151,
},
["Guantes de tela salvaje de Combatiente obsidiana"] = {
403152,
},
["Caperuza de tela salvaje de Combatiente obsidiana"] = {
403153,
},
["Leotardos de tela salvaje de Combatiente obsidiana"] = {
403154,
},
["Hombreras de tela salvaje de Combatiente obsidiana"] = {
403155,
},
["Fajín de tela salvaje de Combatiente obsidiana"] = {
403156,
},
["Braciles de tela salvaje de Combatiente obsidiana"] = {
403157,
},
["Guardabrazos de draconio de Combatiente obsidiana"] = {
403158,
},
["Coraza de draconio de Combatiente obsidiana"] = {
403159,
},
["Guanteletes de draconio de Combatiente obsidiana"] = {
403160,
},
["Grebas de draconio de Combatiente obsidiana"] = {
403161,
},
["Yelmo de draconio de Combatiente obsidiana"] = {
403162,
},
["Espaldares de draconio de Combatiente obsidiana"] = {
403163,
},
["Escarpes de draconio de Combatiente obsidiana"] = {
403164,
},
["Guardarrenes de draconio de Combatiente obsidiana"] = {
403165,
},
["Medallón de Combatiente obsidiana"] = {
403166,
},
["Insignia de prontitud de Combatiente obsidiana"] = {
403167,
},
["Emblema de Combatiente obsidiana"] = {
403168,
},
["Caja de herramientas automática volátil"] = {
403243,
},
["Summon Monster [DNT]"] = {
403294,
},
["[DNT] 10.1 UG - Ch01 - C3 - A - Earth Key"] = {
403317,
},
["[DNT] 10.1 UG - Ch01 - C3 - A - Fire Key"] = {
403320,
},
["Llamado al caos de Neltharion"] = {
403366,
},
["Llamado al dominio de Neltharion"] = {
403368,
},
["Llamado al sufrimiento de Neltharion"] = {
403385,
},
["Colección de pergaminos"] = {
403400,
},
["Pulverización primordial"] = {
403464,
},
["Introspección de Nasz'uro"] = {
405061,
},
["Elementium inestable"] = {
403483,
},
["Voluntad inquebrantable de Hraxian"] = {
403491,
},
["Tarjeta perforada centelleante"] = {
403541,
},
["Tomar glifos"] = {
403610,
},
["Preparar caldero de vial dracónico"] = {
403613,
406000,
406001,
},
["Invocar Azshara a cuerda"] = {
403635,
},
["Magia de las sombras de tomaalmas"] = {
403620,
},
["Magia espiritual de tomaalmas"] = {
403637,
},
["Magia de ferocidad de tomaalmas"] = {
403638,
},
["La reina escarlata"] = {
403711,
},
["La señora de los sueños"] = {
403733,
},
["El Atemporal"] = {
403770,
},
["Darkmoon Deck Dance - Passive Aura (DNT)"] = {
403777,
},
["Napalm garranegra"] = {
403906,
},
["Tiempo acelerado"] = {
415089,
},
["Bocadillo de cría rubí"] = {
404012,
},
["Bakar de pelaje negro"] = {
404018,
},
["Medallón de piraña milmordiscos"] = {
404089,
},
["Trozos de añoñador"] = {
404090,
},
["Aceite de hígado de skrog"] = {
404091,
},
["Polvo de pescado \"multiuso\" de Norukk"] = {
404092,
},
["Pasta de caballa fermentada"] = {
404093,
},
["Tinta de calamismal"] = {
404094,
},
["Cecina de cangrejo de isla"] = {
404095,
},
["Ojo de lubina"] = {
404096,
},
["Brúfalo de siete especias"] = {
404097,
},
["Argali a la dracollama"] = {
404098,
},
["Costillas de mamut con triple calcinado"] = {
404099,
},
["Pato al volcán"] = {
404100,
},
["Bayas verdes"] = {
404101,
},
["Fruta dragón fresca"] = {
404102,
},
["Arbustina jugosa"] = {
404103,
},
["Congelia sagital seca"] = {
404104,
},
["Papa de Ohn'ahra exquisita"] = {
404105,
},
["Masa de pastelería hojaldrada"] = {
404106,
},
["Polvo de cacao thaldrasziano oscuro"] = {
404107,
},
["Mezcla cuatro quesos"] = {
404108,
},
["Raciones: sorpresa de escórpido"] = {
404109,
},
["Raciones: sopa de almejas de Minahonda"] = {
404110,
},
["Raciones: estofado de los Páramos de Poniente"] = {
404111,
},
["Raciones: ají aliento de dragón"] = {
404112,
},
["Arma básica"] = {
404459,
},
["Piedras primordiales"] = {
404518,
404864,
404865,
404866,
404867,
404868,
404869,
404870,
404871,
404872,
404873,
404874,
404875,
404876,
404877,
404878,
404879,
404880,
404881,
404882,
404883,
404884,
404885,
},
["Cecina cuestionable"] = {
404578,
},
["Combinar fragmentos de receta"] = {
404592,
407373,
},
["Despojar lámina, exterior"] = {
404641,
},
["Succionar poder elemental"] = {
404696,
},
["Desenrollar lámina de plata"] = {
404670,
},
["Combinar baba"] = {
404680,
},
["Destroy [DNT]"] = {
1213650,
1235837,
1235838,
1235839,
},
["Poción brillante apestosa"] = {
404840,
405832,
},
["Cuidador de esporas"] = {
404859,
},
["Núcleo elemental oscurecido"] = {
405064,
},
["Núcleo de orbe zumbante"] = {
405066,
},
["Rompepiedras"] = {
405075,
},
["Corona de llama de las sombras"] = {
405076,
},
["Núcleo elemental de bolsillo"] = {
405165,
},
["Oso disecado"] = {
405203,
},
["Marco cuadrado"] = {
405205,
},
["Adaptabilidad esporádica"] = {
405226,
},
["Potenciar piedra primordial"] = {
405335,
},
["Bastón de Azuregos"] = {
405346,
},
["Infusión esmeralda"] = {
405351,
},
["Vestimentas del Vuelo Negro"] = {
405356,
},
["Infusión carmesí"] = {
405420,
},
["Succionar elementos"] = {
405424,
},
["Infusión temporal"] = {
405444,
},
["Infusión prismática"] = {
405449,
},
["Infusión primordial"] = {
405452,
},
["Infusión de piedra"] = {
405454,
},
["Death Knight Blood 10.1 Class Set 2pc"] = {
405499,
},
["Death Knight Blood 10.1 Class Set 4pc"] = {
405500,
},
["Death Knight Frost 10.1 Class Set 2pc"] = {
405501,
},
["Death Knight Frost 10.1 Class Set 4pc"] = {
405502,
},
["Death Knight Unholy 10.1 Class Set 2pc"] = {
405503,
},
["Death Knight Unholy 10.1 Class Set 4pc"] = {
405504,
},
["Demon Hunter Havoc 10.1 Class Set 2pc"] = {
405505,
},
["Demon Hunter Havoc 10.1 Class Set 4pc"] = {
405507,
},
["Demon Hunter Vengeance 10.1 Class Set 2pc"] = {
405508,
},
["Demon Hunter Vengeance 10.1 Class Set 4pc"] = {
405509,
},
["Druid Balance 10.1 Class Set 2pc"] = {
405510,
},
["Druid Balance 10.1 Class Set 4pc"] = {
405511,
},
["Druid Feral 10.1 Class Set 2pc"] = {
405512,
},
["Druid Feral 10.1 Class Set 4pc"] = {
405513,
},
["Druid Guardian 10.1 Class Set 2pc"] = {
405514,
},
["Druid Guardian 10.1 Class Set 4pc"] = {
405515,
},
["Druid Restoration 10.1 Class Set 2pc"] = {
405516,
},
["Druid Restoration 10.1 Class Set 4pc"] = {
405517,
},
["Evoker Devastation 10.1 Class Set 2pc"] = {
405518,
},
["Evoker Devastation 10.1 Class Set 4pc"] = {
405519,
},
["Evoker Preservation 10.1 Class Set 2pc"] = {
405520,
},
["Tótem de hoguera morqut"] = {
405521,
},
["Evoker Preservation 10.1 Class Set 4pc"] = {
405522,
},
["Hunter Beast Mastery 10.1 Class Set 2pc"] = {
405524,
},
["Hunter Beast Mastery 10.1 Class Set 4pc"] = {
405525,
},
["Hunter Marksmanship 10.1 Class Set 2pc"] = {
405526,
},
["Hunter Marksmanship 10.1 Class Set 4pc"] = {
405527,
},
["Hunter Survival 10.1 Class Set 2pc"] = {
405528,
},
["Hunter Survival 10.1 Class Set 4pc"] = {
405530,
},
["Mage Arcane 10.1 Class Set 2pc"] = {
405532,
},
["Mage Arcane 10.1 Class Set 4pc"] = {
405533,
},
["Mage Fire 10.1 Class Set 2pc"] = {
405534,
},
["Mage Fire 10.1 Class Set 4pc"] = {
405535,
},
["Mage Frost 10.1 Class Set 2pc"] = {
405536,
},
["Mage Frost 10.1 Class Set 4pc"] = {
405538,
},
["Monk Brewmaster 10.1 Class Set 2pc"] = {
405539,
},
["Monk Brewmaster 10.1 Class Set 4pc"] = {
405540,
},
["Monk Mistweaver 10.1 Class Set 2pc"] = {
405541,
},
["Monk Mistweaver 10.1 Class Set 4pc"] = {
405542,
},
["Monk Windwalker 10.1 Class Set 2pc"] = {
405543,
},
["Monk Windwalker 10.1 Class Set 4pc"] = {
411375,
},
["Paladin Holy 10.1 Class Set 2pc"] = {
405545,
},
["Paladin Holy 10.1 Class Set 4pc"] = {
405546,
},
["Paladin Protection 10.1 Class Set 2pc"] = {
405547,
},
["Paladin Protection 10.1 Class Set 4pc"] = {
405548,
},
["Reprensión de paladín 10.1 Conjunto de clase 2pc"] = {
405549,
},
["Reprensión de paladín 10.1 Conjunto de clase 4pc"] = {
405550,
},
["Priest Discipline 10.1 Class Set 2pc"] = {
405551,
},
["Priest Discipline 10.1 Class Set 4pc"] = {
405553,
},
["Priest Holy 10.1 Class Set 2pc"] = {
405554,
},
["Priest Holy 10.1 Class Set 4pc"] = {
405556,
},
["Priest Shadow 10.1 Class Set 2pc"] = {
405557,
},
["Priest Shadow 10.1 Class Set 4pc"] = {
405558,
},
["Rogue Assassination 10.1 Class Set 2pc"] = {
405559,
},
["Rogue Assassination 10.1 Class Set 4pc"] = {
405560,
},
["Rogue Outlaw 10.1 Class Set 2pc"] = {
405561,
},
["Rogue Outlaw 10.1 Class Set 4pc"] = {
405562,
},
["Rogue Subtlety 10.1 Class Set 2pc"] = {
405563,
},
["Rogue Subtlety 10.1 Class Set 4pc"] = {
405564,
},
["Shaman Elemental 10.1 Class Set 2pc"] = {
405565,
},
["Shaman Elemental 10.1 Class Set 4pc"] = {
405566,
},
["Shaman Enhancement 10.1 Class Set 2pc"] = {
405567,
},
["Shaman Enhancement 10.1 Class Set 4pc"] = {
405568,
},
["Shaman Restoration 10.1 Class Set 2pc"] = {
405569,
},
["Shaman Restoration 10.1 Class Set 4pc"] = {
405570,
},
["Warlock Affliction 10.1 Class Set 2pc"] = {
405571,
},
["Warlock Affliction 10.1 Class Set 4pc"] = {
405572,
},
["Warlock Demonology 10.1 Class Set 2pc"] = {
405573,
},
["Warlock Demonology 10.1 Class Set 4pc"] = {
405574,
},
["Warlock Destruction 10.1 Class Set 2pc"] = {
405575,
},
["Warlock Destruction 10.1 Class Set 4pc"] = {
405576,
},
["Warrior Arms 10.1 Class Set 2pc"] = {
405577,
},
["Warrior Arms 10.1 Class Set 4pc"] = {
405578,
},
["Warrior Fury 10.1 Class Set 2pc"] = {
405579,
},
["Warrior Fury 10.1 Class Set 4pc"] = {
405580,
},
["Protección de guerrero 10.1 Conjunto de clase 2pc"] = {
405581,
},
["Protección de guerrero 10.1 Conjunto de clase 4pc"] = {
405582,
},
["Dracoequitación huevombrosa"] = {
405634,
},
["Pergamino de percepción del Relicario"] = {
405637,
},
["Esencia de adivinación"] = {
405638,
},
["Cristal de visión azur"] = {
405639,
},
["Adorno ilusorio: Esporas"] = {
405650,
},
["Create Test Ring Test"] = {
405667,
},
["Revertir petrificación"] = {
405737,
},
["Encantamiento de huevo"] = {
405747,
},
["Eclosión de huevo"] = {
405750,
},
["Añejo acelerado"] = {
405783,
},
["Despertar mamut"] = {
405795,
},
["Bordón de guardián de esporas"] = {
405803,
},
["Transmutar: dracotista"] = {
405847,
},
["Obtener primera lámina"] = {
405852,
},
["Caldero de extracto de podredumbre"] = {
405879,
405892,
},
["Matriz de entrenamiento titánica V"] = {
405937,
},
["Descenso iracundo"] = {
405940,
},
["Bolsa de componentes hecha con zarpas de pielnevada"] = {
405974,
},
["Cuerno de batalla obsidiana"] = {
406077,
},
["[DNT] Consume Buff"] = {
406099,
},
["Caldero de vial dracónico"] = {
406106,
},
["Emblema de llama de las sombras de vástago encantado"] = {
406108,
},
["Refuerzo para armadura luminiscente"] = {
406214,
},
["Escamas de piedras adaptativas"] = {
406219,
406928,
},
["Arfus"] = {
406225,
},
["Esporas de descomposición eterna"] = {
406244,
},
["Llama de las sombras agitada"] = {
406254,
},
["Guardahombros de colonia de esporas"] = {
406266,
},
["Guardabrazos adaptables de dracotista"] = {
406267,
},
["Parche de armadura templado con llama de las sombras"] = {
406275,
},
["Aplicar refuerzo para armadura luminiscente"] = {
406295,
406298,
406299,
},
["Crear chispa de llama de las sombras"] = {
406381,
},
["Public Objective Reward Tracker"] = {
406397,
406443,
406444,
406445,
406446,
406447,
},
["Emblema de llama de las sombras de vermis encantado"] = {
406413,
},
["Emblema de llama de las sombras de aspecto encantado"] = {
406418,
},
["Cartera de esporas sanadoras"] = {
406448,
406823,
},
["Incensando amistad"] = {
406459,
},
["Incensario amistoso"] = {
406477,
},
["Tabletas de alarde djaradin"] = {
406610,
},
["Armaduronte infernal"] = {
406637,
},
["Pergamino de teletransportación: Bóvedas de Zskera"] = {
406714,
},
["Gotícula sulfúrica suspendida"] = {
406743,
},
["Mortero de ánade real"] = {
406870,
408230,
},
["Bomba de polaridad"] = {
406905,
407005,
},
["Preparar caldero para pociones de máximo poder"] = {
406963,
406964,
406965,
},
["Bomba de polaridad para tontos"] = {
407019,
},
["Arrojar ingrediente"] = {
1276072,
},
["Rocas en las rocas"] = {
407063,
407066,
},
["Cheddar caritativo"] = {
407089,
407100,
},
["Arrodillarse"] = {
407366,
},
["Conjunto: Atavío de diplomático olanato"] = {
407401,
},
["Herramienta de minería titánica"] = {
407410,
},
["Tarjeta de control titánica"] = {
407418,
},
["Descomposición de rocas"] = {
407422,
},
["Cascarascuas inestable"] = {
407431,
},
["Atenuación de fuego"] = {
407434,
},
["Anillos de vinculación"] = {
407440,
},
["Cascarascuas templada"] = {
407446,
},
["Roland"] = {
407492,
},
["Liberación de calor"] = {
407512,
},
["Enfoque de clamafuegos"] = {
407523,
},
["[DNT] Aggro Sporemoths"] = {
407773,
},
["Cámara de Eric"] = {
407886,
},
["Rocas de drogbar"] = {
407895,
},
["Piedras de drogbar"] = {
407903,
},
["Poderío de los drogbar"] = {
407939,
},
["Liama"] = {
407918,
},
["Ambare"] = {
407921,
},
["Croacito azur"] = {
407926,
},
["Croacito esmeralda"] = {
407930,
},
["Annuna"] = {
407932,
},
["Croacito carmesí"] = {
407933,
},
["Croacito bronce"] = {
407935,
},
["Lechuga"] = {
407946,
},
["Cohetes de llama de las sombras"] = {
407949,
454750,
},
["Byrn"] = {
407955,
},
["Insecto escurridizo de jade"] = {
408023,
},
["Lord Stantley"] = {
408027,
},
["Langostrok salvaje"] = {
408032,
},
["Cheddar"] = {
408036,
},
["Langostrok devorador"] = {
408039,
},
["Rondador abismal"] = {
408048,
},
["Artilugio: Cohetes de llama de las sombras"] = {
408052,
},
["[DNT] Update Interactions"] = {
408061,
429044,
},
["Rondador quijaforte"] = {
408062,
},
["Puño de mejores bruls para siempre"] = {
408067,
408231,
},
["Paulie"] = {
408081,
},
["Rango"] = {
408088,
},
["Miloh"] = {
408100,
},
["Oxi"] = {
408106,
},
["Amador"] = {
408108,
},
["Brul"] = {
408110,
},
["Jerrie"] = {
408130,
},
["Diamaracol"] = {
408150,
},
["Timidín"] = {
408153,
},
["Timador"] = {
408158,
},
["Rosaracol"] = {
408163,
},
["Brulee"] = {
408165,
},
["Dracorreptante sinuoso: Armadura azul y plata"] = {
408218,
},
["Dracorreptante sinuoso: Armadura amarilla y plata"] = {
408220,
},
["Dracorreptante sinuoso: Pelo blanco"] = {
408221,
},
["Dracorreptante sinuoso: Cuerno de barbilla curvo"] = {
408222,
},
["Dracorreptante sinuoso: Garganta con aleta pequeña"] = {
408223,
},
["Otorgar piedra weyrn"] = {
410504,
},
["Activar piedra weyrn"] = {
408234,
},
["Alaesquisto arrugado"] = {
408251,
},
["Alaesquisto con hollín"] = {
408252,
},
["Alaesquisto voraz"] = {
408253,
},
["Devorador alaesquisto"] = {
408254,
},
["Salverun"] = {
408257,
},
["Skaarn"] = {
408264,
},
["Petrovíbora de jade"] = {
408265,
},
["Runa silbante"] = {
408271,
409654,
409659,
409660,
},
["Runa vantus: Aberrus, el Crisol Penumbroso"] = {
408272,
409611,
410290,
410291,
},
["Contrato: Olfatopos de Loamm"] = {
408278,
409664,
409665,
409666,
},
["Aleación ensombrecida"] = {
408282,
},
["Aniquilador arrasador ensombrecido"] = {
408283,
408711,
},
["Broche de acero ensombrecido"] = {
408288,
},
["Anillo de rescate ignífugo"] = {
408299,
},
["Paracaídas de repuesto"] = {
408304,
409838,
},
["Aquapo"] = {
408308,
},
["Polilla buscacorazones"] = {
408311,
},
["Resbaladizo, el Escurridizo"] = {
408313,
},
["Bajopolilla"] = {
408314,
},
["Polilla lagrimal"] = {
408317,
},
["Esporicapa ondulante"] = {
408318,
410230,
},
["Rithro"] = {
408323,
},
["Nelthara"] = {
408325,
},
["Rodela de impacto ensombrecida"] = {
408326,
408392,
},
["Senega"] = {
408328,
},
["Axel"] = {
408330,
},
["Kromos"] = {
408332,
},
["Estatuilla del poder presagiado"] = {
408397,
},
["Figurilla de la tormenta inminente"] = {
408398,
},
["Ladronzuelo olfatopo"] = {
408467,
},
["Anillo de rescate"] = {
409286,
},
["Combina fragmentos de dracotista"] = {
408595,
},
["Globo sondaluz"] = {
408607,
},
["Fragmento de cristal volátil"] = {
408609,
},
["Placa de rocaazote sólida"] = {
408612,
},
["Péndola de cristalespín fracturada"] = {
408625,
},
["Alaesquisto ígneo"] = {
408627,
},
["Talismán de magma dracoforjado"] = {
408631,
},
["Brasa del crepúsculo agitada"] = {
408641,
408644,
},
["Alaesquisto de cobalto"] = {
408647,
},
["Alaesquisto incandescente"] = {
408648,
},
["Alaesquisto de la llama de las sombras"] = {
408649,
},
["Alaesquisto catalogado"] = {
408651,
},
["Aullido humeante"] = {
408652,
},
["Transportista de piedras"] = {
408653,
},
["Alaesquisto arenoso"] = {
408654,
},
["Rastreador de bocados"] = {
408655,
},
["Ashkandur, Caída de la Hermandad"] = {
408790,
},
["Cebo de magma ancestral"] = {
408913,
},
["Cebo de magma"] = {
408915,
},
["Roggy"] = {
408949,
},
["Dracorreptante de Gladiador obsidiana"] = {
408977,
},
["Caracol de guerra sañoso"] = {
409032,
409034,
},
["Objeto valioso de  los Olfatopos de Loamm"] = {
409074,
},
["Recuerdo de vínculos recuperados"] = {
409092,
},
["Brújula del expedicionario honorario"] = {
409125,
},
["Mitones para excavar de olfatopo"] = {
409147,
},
["Conferir recuerdos antiguos"] = {
409218,
},
["Cebo de garramagma"] = {
409265,
409269,
},
["Cebo de rocaazote"] = {
409308,
409309,
},
["Gafas de tela de Combatiente obsidiana"] = {
409351,
},
["Gafas de cuero de Combatiente obsidiana"] = {
409353,
},
["Gafas de malla de Combatiente obsidiana"] = {
409355,
},
["Gafas de placas de Combatiente obsidiana"] = {
409356,
},
["La estrella silenciosa"] = {
409434,
},
["Alma afligida"] = {
1306913,
},
["Convo [DNT]"] = {
409484,
409485,
},
["Insignia de los Olfatopos de Loamm"] = {
409490,
409643,
411580,
425591,
},
["Conjunto: Ropa de laboratorio de dragón negro ornamentada"] = {
409603,
},
["Equipo de vendajes médicos"] = {
409839,
409923,
},
["Ceniza de llama de las sombras ardiente"] = {
409891,
},
["Tambor de Dinn"] = {
410127,
},
["Carretilla del investigador"] = {
410132,
},
["Escama de dragón perdida"] = {
410137,
410148,
},
["Ritual de magma"] = {
410172,
},
["Refrigerio atroz"] = {
410267,
},
["Zarpa ruidosa"] = {
410288,
},
["Pegote de brillaescama glutinoso"] = {
410322,
},
["Paquete de lava fundida"] = {
410610,
},
["Temblores de la Tierra"] = {
410792,
},
["Zarpa ruidosa vibrante"] = {
410931,
},
["Piedra de alma de Señora Sombra"] = {
412234,
},
["Invoca la sabiduría de Senegos"] = {
410944,
},
["Agregar afijo de piedra angular: Estrangulación"] = {
411013,
},
["Agregar afijo de piedra angular: Aflicción"] = {
411014,
},
["Agregar afijo de piedra angular: Incorpóreo"] = {
411015,
},
["Nuevo tónico \"Olfatopo, no me olfatees\""] = {
411060,
},
["Primicia"] = {
411110,
},
["Examinar dispositivo"] = {
411137,
},
["Conjunto: Galas de renovación azur"] = {
411139,
},
["Burbujas"] = {
437600,
},
["Sales de olor"] = {
411211,
},
["Ysergle"] = {
411448,
},
["Desactivar elementos"] = {
411472,
},
["Desechar guijarro"] = {
411474,
},
["Entrégale el mapa a Myrrit"] = {
411553,
414403,
},
["Escorpión de cristal vil"] = {
411565,
},
["Símbolo de amistad"] = {
411602,
},
["Establecer mapa de piedra angular: La Cumbre del Vórtice"] = {
411613,
},
["Escultor volcánico"] = {
411634,
},
["Estandarte de pesadilla"] = {
411653,
},
["Recuperar bocetos"] = {
411656,
411662,
411663,
411665,
},
["Baa'lial"] = {
411791,
},
["Formar a Salverun"] = {
411706,
},
["Conjunto: Capa y caperuza de animosidad"] = {
411727,
},
["Combinar fragmentos"] = {
411729,
450842,
},
["Visión total"] = {
420845,
},
["[DNT] Wrathion Tome - Player Has"] = {
411772,
},
["Cancel Fire Charge [DNT]"] = {
411781,
},
["Cancel Frost Charge [DNT]"] = {
411782,
},
["Anillo llameante de alarde"] = {
411794,
},
["Mota de Nasz'uro"] = {
411800,
},
["Frenesí de Fyrakk"] = {
411812,
},
["Aplica hebilla de acero ensombrecida"] = {
411897,
411898,
411899,
},
["Grímpola de obsidiana"] = {
412015,
},
["Draco ala abisal de gruta"] = {
412088,
},
["Agregar afijo de piedra angular: Con escudo"] = {
412150,
},
["Gasa temporal potenciada"] = {
412350,
},
["Glup"] = {
412389,
},
["Grímpola de Leyenda obsidiana"] = {
412530,
},
["Senda de los Naaru"] = {
412555,
},
["Transfigurador etéreo"] = {
412643,
},
["Cinco emblemas de llama de las sombras de vástago"] = {
412767,
},
["Diez emblemas de llama de las sombras de vástago"] = {
412773,
},
["Quince emblemas de llama de las sombras de vástago"] = {
412776,
},
["Diez emblemas de llama de las sombras de draco"] = {
412779,
},
["Cinco emblemas de llama de las sombras de draco"] = {
412780,
},
["Quince emblemas de llama de las sombras de draco"] = {
412786,
},
["Talismán de inteligencia"] = {
412909,
1239890,
},
["Grímpola de leyenda carmesí"] = {
412912,
},
["Conjunto: Ropas asoleadas de vagabundo"] = {
412949,
},
["Conjunto: Ropas acuáticas de vagabundo"] = {
412950,
},
["Conjunto: Ropas ciruela de vagabundo"] = {
412951,
},
["Conjunto: Ropas descoloridas de vagabundo"] = {
412952,
},
["Conjunto: Ropas terracota de vagabundo"] = {
412953,
},
["Conjunto: Ropas camufladas de vagabundo"] = {
412954,
},
["Conjunto: Ropas profundas de vagabundo"] = {
412955,
},
["Conjunto: Ropas nubladas de vagabundo"] = {
412956,
},
["Conjunto: Ropas gramíneas de vagabundo"] = {
412957,
},
["Conjunto: Ropas vivaces de vagabundo"] = {
412958,
},
["Conjunto: Ropas sepia de vagabundo"] = {
412960,
},
["Conjunto: Ajuar asoleado de errante"] = {
412966,
},
["Conjunto: Ajuar acuático de errante"] = {
412967,
},
["Conjunto: Ajuar ciruela de errante"] = {
412968,
},
["Conjunto: Ajuar descolorido de errante"] = {
412969,
},
["Conjunto: Ajuar terracota de errante"] = {
412970,
},
["Conjunto: Ajuar camuflado de errante"] = {
412971,
},
["Conjunto: Ajuar profundo de errante"] = {
412973,
},
["Conjunto: Ajuar nublado de errante"] = {
412974,
},
["Conjunto: Ajuar gramíneo de errante"] = {
412975,
},
["Conjunto: Ajuar vivaz de errante"] = {
412976,
},
["Conjunto: Ajuar sepia de errante"] = {
412977,
},
["Talismán de maniquí"] = {
413025,
},
["Combinar llamas"] = {
413033,
},
["Silbato de centinela"] = {
413061,
},
["Esencia espectral potenciada"] = {
413086,
},
["¡Trampa del tiempo!"] = {
413111,
},
["Realizando un ritual"] = {
413113,
417799,
},
["Reparar la comisión de El Alba Argenta"] = {
413253,
},
["Destruir el resguardo de Naxxramas"] = {
413328,
},
["[DNT] Say to Player"] = {
413359,
},
["Glifo de los Shath'Yar"] = {
416125,
416137,
},
["Corazón de trueno"] = {
413419,
},
["Sombrero glacial"] = {
413490,
},
["Cubrehombros glacial"] = {
413491,
},
["Atadura glacial"] = {
413492,
},
["Leotardos glaciales"] = {
413494,
},
["Calzado glacial"] = {
413495,
},
["Yelmo polar"] = {
413496,
},
["Bufas polares"] = {
413497,
},
["Cinturón polar"] = {
413498,
},
["Leotardos polares"] = {
413499,
},
["Calientapiés polar"] = {
413500,
},
["Corona de escamas heladas"] = {
413501,
},
["Hombreras de escamas heladas"] = {
413502,
},
["Ajustador de escamas heladas"] = {
413503,
},
["Leotardos de escamas heladas"] = {
413504,
},
["Apisonadoras de escamas heladas"] = {
413505,
},
["Almófar deliriohelado"] = {
413506,
},
["Manto deliriohelado"] = {
413507,
},
["Guardarrenes deliriohelado"] = {
413508,
},
["Leotardos deliriohelado"] = {
413509,
},
["Chapines deliriohelado"] = {
413510,
},
["Espada de guerra de Castel Darrow"] = {
413511,
},
["Puñal Darrow"] = {
413512,
},
["Protector de villa Darrow"] = {
413513,
},
["Arrullo de Mirah"] = {
413514,
},
["Tajada cambiante"] = {
413515,
},
["Yelmo del poder persistente"] = {
413516,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
